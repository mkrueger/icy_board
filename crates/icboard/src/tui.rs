use std::{
    cell::Cell,
    collections::HashMap,
    io::{self, Stdout, stdout},
    sync::{
        Arc,
        atomic::{AtomicU64, Ordering},
    },
    time::{Duration, Instant},
};

use crate::{
    Res,
    bbs::{LoginOptions, handle_client},
    terminal_thread::SendData,
};
use chrono::Utc;
use crossterm::{
    ExecutableCommand,
    cursor::MoveTo,
    event::{self, DisableMouseCapture, EnableMouseCapture, Event, KeyCode, KeyEventKind, KeyModifiers, MouseEvent as CrosstermMouseEvent, MouseEventKind},
    execute,
    terminal::Clear,
};
use icy_board_engine::icy_board::{
    IcyBoard, IcyBoardError,
    bbs::{BBS, BBSMessage, SysopCommand},
    state::{GraphicsMode, NodeState, PPEExecute},
};
use icy_board_tui::{
    get_text, get_text_args,
    theme::{DOS_BLACK, DOS_BLUE, DOS_LIGHT_CYAN, DOS_LIGHT_GRAY, DOS_LIGHT_GREEN, DOS_RED, DOS_WHITE, DOS_YELLOW},
};
use icy_engine::{BufferType, EditableScreen, ExtMouseMode, MouseMode, Screen, Sixel, TextPane, TextScreen};
use icy_net::{ConnectionType, channel::ChannelConnection};
use ratatui::{
    prelude::*,
    widgets::{Paragraph, Wrap},
};
use ratatui_image::{Image as RatatuiImage, Resize, picker::Picker, protocol::Protocol};
use tokio::sync::{Mutex, mpsc};

mod local_file_picker;
use icy_board_engine::icy_board::state::local_transfer::LocalFilePickerRequest;
use local_file_picker::LocalFilePicker;

const STATUS_HELP: &str = "ALT-H=Help ALT-X=Exit";

fn status_rows(pcboard: bool) -> u16 {
    if pcboard { 2 } else { 1 }
}

pub(crate) fn local_screen_size(pcboard: bool) -> (u16, u16) {
    (80, 25 - status_rows(pcboard))
}

#[derive(Debug, PartialEq)]
enum SysopHotkey {
    Chat,
    FunctionKey(usize),
    Command(SysopCommand),
    ToggleDisplay,
}

fn sysop_hotkey(key: crossterm::event::KeyEvent, sysop_mode: bool) -> Option<SysopHotkey> {
    if let KeyCode::F(number) = key.code
        && key.modifiers.contains(KeyModifiers::SHIFT)
        && (1..=10).contains(&number)
    {
        return Some(SysopHotkey::FunctionKey(usize::from(number - 1)));
    }
    if !sysop_mode {
        return None;
    }
    if key.modifiers.intersects(KeyModifiers::CONTROL | KeyModifiers::ALT) {
        return match key.code {
            KeyCode::F(1) => Some(SysopHotkey::Command(SysopCommand::DecreaseTime)),
            KeyCode::F(2) => Some(SysopHotkey::Command(SysopCommand::IncreaseTime)),
            KeyCode::F(9) => Some(SysopHotkey::Command(SysopCommand::DecreaseSecurity)),
            KeyCode::F(10) => Some(SysopHotkey::Command(SysopCommand::IncreaseSecurity)),
            _ => None,
        };
    }
    match key.code {
        KeyCode::F(1) => Some(SysopHotkey::Command(SysopCommand::TogglePrivileges)),
        KeyCode::F(2) => Some(SysopHotkey::Command(SysopCommand::LockCaller)),
        KeyCode::F(4) => Some(SysopHotkey::Command(SysopCommand::TogglePageBell)),
        KeyCode::F(7) => Some(SysopHotkey::Command(SysopCommand::ToggleAlarm)),
        KeyCode::F(8) => Some(SysopHotkey::Command(SysopCommand::DisconnectCaller)),
        KeyCode::F(9) => Some(SysopHotkey::ToggleDisplay),
        KeyCode::F(10) => Some(SysopHotkey::Chat),
        _ => None,
    }
}

fn confirmation_prompt(command: SysopCommand) -> Option<&'static str> {
    match command {
        SysopCommand::TogglePrivileges => Some("Grant or remove SysOp privileges? Y/N"),
        SysopCommand::LockCaller => Some("Lock out and disconnect caller? Y/N"),
        SysopCommand::DisconnectCaller => Some("Disconnect caller? Y/N"),
        _ => None,
    }
}

pub struct Tui {
    sysop_mode: bool,
    screen: Arc<std::sync::Mutex<TextScreen>>,
    tx: mpsc::Sender<SendData>,
    screen_generation: Arc<AtomicU64>,
    status_bar: usize,
    pcboard_bar: bool,
    show_user_info: bool,
    user_info_scroll: Cell<u16>,
    handle: Arc<Mutex<Vec<Option<NodeState>>>>,
    node: usize,
    /// The caller this view belongs to. A node index alone is reused by the next call.
    session_id: Option<u64>,
    node_state: Arc<Mutex<Vec<Option<NodeState>>>>,
    rendered_sixels: Vec<Sixel>,
    image_picker: Option<Picker>,
    rendered_images: Vec<RenderedImage>,
    rendered_image_context: Option<(ratatui::layout::Size, bool, icy_engine::Size)>,
    host_mouse_capture: bool,
    host_pixel_mouse: bool,
    display_visible: bool,
    pending_confirmation: Option<SysopCommand>,
    local_picker_requests: Option<mpsc::Receiver<LocalFilePickerRequest>>,
    local_picker: Option<LocalFilePicker>,
}

struct RenderedImage {
    position: icy_engine::Position,
    protocol: Protocol,
    source_size: (u32, u32),
    scaled_to_viewport: bool,
}

fn new_terminal_screen(pcboard_bar: bool) -> TextScreen {
    let mut screen = TextScreen::new(local_screen_size(pcboard_bar));
    screen.buffer.buffer_type = BufferType::Unicode;
    screen.set_unicode_width(true);
    screen
}

fn new_monitor_screen() -> TextScreen {
    let mut screen = TextScreen::new((80, 25));
    screen.buffer.buffer_type = BufferType::CP437;
    screen
}

/// Places the screen and the status bar below it, clamped to the terminal. The bar keeps
/// its rows, so a screen too tall for the terminal loses rows before the bar does.
fn terminal_layout(frame_area: Rect, view_size: (u16, u16), pcboard_bar: bool) -> (Rect, Option<Rect>) {
    let (view_width, view_height) = view_size;
    let width = frame_area.width.min(view_width);
    let status_height = status_rows(pcboard_bar).min(frame_area.height);
    let height = view_height.min(frame_area.height - status_height);
    let total_height = height + status_height;
    let x = frame_area.x + (frame_area.width - width) / 2;
    let y = frame_area.y + (frame_area.height - total_height) / 2;
    let status = (status_height > 0).then(|| Rect::new(x, y + height, width, status_height));
    (Rect::new(x, y, width, height), status)
}

impl Tui {
    pub async fn local_mode(
        board: &Arc<tokio::sync::Mutex<IcyBoard>>,
        bbs: &Arc<Mutex<BBS>>,
        login_sysop: bool,
        ppe: Option<PPEExecute>,
        stuffed_chars: String,
    ) -> Res<Self> {
        let board = board.clone();
        let bbs2 = bbs.clone();

        let pcboard_bar = board.lock().await.config.options.pcboard_local_status_bar;
        let mut admission = bbs.lock().await;
        let node_state = admission.open_connections.clone();
        let screen = Arc::new(std::sync::Mutex::new(new_terminal_screen(pcboard_bar)));
        let (ui_connection, connection) = ChannelConnection::create_pair();
        let node_state2 = node_state.clone();

        // Install the capability before login can run (also for non-SysOp local users).
        let (picker_sender, picker_receiver) = mpsc::channel(1);
        let options = LoginOptions { login_sysop, ppe, local: true };
        let node = admission
            .spawn_node(ConnectionType::Channel, move |node, state| {
                state.local_file_picker = Some(picker_sender);
                std::thread::Builder::new().name("Local mode handle".to_string()).spawn(move || {
                    tokio::runtime::Builder::new_current_thread()
                        .enable_all()
                        .build()
                        .unwrap()
                        .block_on(async { handle_client(bbs2, board, node_state2, node, Box::new(connection), Some(options), &stuffed_chars).await })
                })
            })
            .await?
            .ok_or("Board is in maintenance or all nodes are occupied")?;
        drop(admission);
        let screen_generation = Arc::new(AtomicU64::new(0));
        let (_handle2, tx) = crate::terminal_thread::start_update_thread(Box::new(ui_connection), screen.clone(), screen_generation.clone());

        Ok(Self {
            sysop_mode: false,
            screen,
            tx,
            screen_generation,
            status_bar: 0,
            pcboard_bar,
            show_user_info: false,
            user_info_scroll: Cell::default(),
            node,
            session_id: None,
            node_state,
            handle: bbs.lock().await.get_open_connections().clone(),
            rendered_sixels: Vec::new(),
            image_picker: None,
            rendered_images: Vec::new(),
            rendered_image_context: None,
            host_mouse_capture: false,
            host_pixel_mouse: false,
            display_visible: true,
            pending_confirmation: None,
            local_picker_requests: Some(picker_receiver),
            local_picker: None,
        })
    }

    async fn logoff_sysop(&self, bbs: &mut Arc<Mutex<BBS>>) -> Res<()> {
        if self.sysop_mode {
            let channel = self.session_channel(bbs).await;
            if let Some(channel) = channel {
                let _ = channel.try_send(BBSMessage::SysopLogout);
            }
        }
        Ok(())
    }

    async fn disconnect_local_session(&self) -> Res<()> {
        let _ = self.tx.send(SendData::Disconnect).await;
        Ok(())
    }

    /// The node's channel, but only while it still carries the caller this view
    /// was opened for.
    async fn session_channel(&self, bbs: &Arc<Mutex<BBS>>) -> Option<tokio::sync::mpsc::Sender<BBSMessage>> {
        let bbs = bbs.lock().await;
        if let Some(session_id) = self.session_id {
            let connections = bbs.open_connections.lock().await;
            if !matches!(connections.get(self.node), Some(Some(state)) if state.session_id == session_id) {
                return None;
            }
        }
        bbs.bbs_channels.get(self.node).and_then(Clone::clone)
    }

    async fn send_bbs_message(&self, bbs: &Arc<Mutex<BBS>>, message: BBSMessage) {
        if let Some(channel) = self.session_channel(bbs).await {
            let _ = channel.send(message).await;
        }
    }

    pub async fn sysop_mode(bbs: &Arc<Mutex<BBS>>, node: usize, session_id: u64) -> Res<Option<Self>> {
        let (ui_connection, connection) = ChannelConnection::create_pair();
        let mut bbs = bbs.lock().await;
        log::info!("Creating sysop mode");
        let node_state = bbs.open_connections.clone();

        let open_connections = bbs.get_open_connections().clone();
        let mut connections = open_connections.lock().await;
        let Some(Some(connection_state)) = connections.get_mut(node) else {
            return Ok(None);
        };
        // The caller may have hung up while the operator was deciding.
        if connection_state.session_id != session_id {
            return Ok(None);
        }
        connection_state.sysop_connection = Some(connection);
        drop(connections);

        let Some(channel) = bbs.bbs_channels.get(node).and_then(Option::as_ref) else {
            return Ok(None);
        };
        if channel.try_send(BBSMessage::SysopLogin).is_err() {
            return Ok(None);
        }

        let screen = Arc::new(std::sync::Mutex::new(new_monitor_screen()));
        log::info!("Run terminal thread");
        let screen_generation = Arc::new(AtomicU64::new(0));
        let (_handle2, tx) = crate::terminal_thread::start_update_thread(Box::new(ui_connection), screen.clone(), screen_generation.clone());

        Ok(Some(Self {
            sysop_mode: true,
            screen,
            tx,
            screen_generation,
            status_bar: 0,
            pcboard_bar: true,
            show_user_info: false,
            user_info_scroll: Cell::default(),
            node,
            session_id: Some(session_id),
            node_state,
            handle: bbs.get_open_connections().clone(),
            rendered_sixels: Vec::new(),
            image_picker: None,
            rendered_images: Vec::new(),
            rendered_image_context: None,
            host_mouse_capture: false,
            host_pixel_mouse: false,
            display_visible: true,
            pending_confirmation: None,
            local_picker_requests: None,
            local_picker: None,
        }))
    }

    pub async fn run(&mut self, bbs: &mut Arc<Mutex<BBS>>, board: &Arc<tokio::sync::Mutex<IcyBoard>>) -> Res<()> {
        let result = self.run_session(bbs, board).await;
        // Close the receiver even when run fails and the Tui itself is retained.
        // Pending/queued oneshots then complete; no engine lock is needed.
        self.local_picker_requests.take();
        self.local_picker.take();
        result
    }

    async fn run_session(&mut self, bbs: &mut Arc<Mutex<BBS>>, board: &Arc<tokio::sync::Mutex<IcyBoard>>) -> Res<()> {
        let mut terminal = init_terminal()?;
        let mut last_tick = Instant::now();
        let mut last_status = Instant::now();
        let tick_rate = Duration::from_millis(20);
        let status_rate = Duration::from_secs(1);
        let screen_session = std::env::var_os("STY").is_some();
        let mut rendered_generation = u64::MAX;
        let mut redraw = true;
        terminal.clear()?;
        let _mouse_capture = MouseCaptureGuard;
        self.image_picker = Some(Picker::from_query_stdio().unwrap_or_else(|err| {
            log::warn!("Terminal image capability query failed, using half-block rendering: {err}");
            Picker::halfblocks()
        }));
        //   let mut redraw = true;
        loop {
            if self.local_picker.is_some() && self.tx.is_closed() {
                return Ok(());
            }
            let mut nodes = self.handle.lock().await;
            if let Some(session_id) = self.session_id
                && !matches!(nodes.get(self.node), Some(Some(state)) if state.session_id == session_id)
            {
                // The caller is gone; its node may already serve the next call.
                return Ok(());
            }
            if let Some(Some(node_state)) = nodes.get_mut(self.node) {
                if let Some(handle) = node_state.handle.as_ref() {
                    if handle.is_finished() {
                        let handle = node_state.handle.take().unwrap();
                        nodes[self.node] = None;
                        match handle.join() {
                            Ok(res) => {
                                return res;
                            }
                            Err(_err) => return Err(Box::new(IcyBoardError::ThreadCrashed)),
                        }
                    }
                } else {
                    // thread has gone
                    return Ok(());
                }
            } else {
                return Ok(());
            }
            drop(nodes);
            if self.local_picker.as_ref().is_some_and(LocalFilePicker::is_closed) {
                self.local_picker.take();
                self.restore_after_picker(&mut terminal)?;
                redraw = true;
            }
            if self.local_picker.is_none()
                && let Some(receiver) = &mut self.local_picker_requests
                && let Ok(request) = receiver.try_recv()
                && !request.response.is_closed()
            {
                self.local_picker = Some(LocalFilePicker::new(request));
                execute!(stdout(), event::EnableBracketedPaste)?;
                terminal.clear()?;
                redraw = true;
            }
            let timeout = tick_rate.saturating_sub(last_tick.elapsed());
            self.sync_host_mouse_mode()?;
            if event::poll(timeout)? {
                redraw = true;
                match event::read()? {
                    event if self.local_picker.is_some() => {
                        if self.local_picker.as_mut().unwrap().handle(event) {
                            self.local_picker.take();
                            self.restore_after_picker(&mut terminal)?;
                        }
                    }
                    event if self.show_user_info => {
                        if let Event::Key(key) = event {
                            let scroll = self.user_info_scroll.get();
                            match key.code {
                                KeyCode::Up if key.kind != KeyEventKind::Release => self.user_info_scroll.set(scroll.saturating_sub(1)),
                                KeyCode::Down if key.kind != KeyEventKind::Release => self.user_info_scroll.set(scroll.saturating_add(1)),
                                KeyCode::Esc | KeyCode::Enter if key.kind == KeyEventKind::Press => {
                                    self.show_user_info = false;
                                    terminal.clear()?;
                                }
                                KeyCode::Char('i') if key.kind == KeyEventKind::Press && key.modifiers == KeyModifiers::ALT => {
                                    self.show_user_info = false;
                                    terminal.clear()?;
                                }
                                _ => {}
                            }
                        }
                    }
                    Event::Key(key) if key.kind == KeyEventKind::Press => {
                        if !self.display_visible
                            && !(key.code == KeyCode::F(9) && !key.modifiers.intersects(KeyModifiers::SHIFT | KeyModifiers::CONTROL | KeyModifiers::ALT))
                        {
                            self.display_visible = true;
                        }
                        if let Some(command) = self.pending_confirmation {
                            match key.code {
                                KeyCode::Char('y' | 'Y') => {
                                    self.pending_confirmation = None;
                                    self.send_bbs_message(bbs, BBSMessage::RunSysopCommand(command)).await;
                                }
                                KeyCode::Char('n' | 'N') | KeyCode::Esc => self.pending_confirmation = None,
                                _ => {}
                            }
                        } else if let Some(hotkey) = sysop_hotkey(key, self.sysop_mode) {
                            match hotkey {
                                SysopHotkey::FunctionKey(index) => {
                                    self.send_bbs_message(bbs, BBSMessage::RunSysopFunctionKey(index)).await;
                                }
                                SysopHotkey::Command(command) => {
                                    if confirmation_prompt(command).is_some() {
                                        self.pending_confirmation = Some(command);
                                    } else {
                                        self.send_bbs_message(bbs, BBSMessage::RunSysopCommand(command)).await;
                                    }
                                }
                                SysopHotkey::ToggleDisplay => {
                                    self.display_visible = !self.display_visible;
                                }
                                SysopHotkey::Chat => self.send_bbs_message(bbs, BBSMessage::StartSysopChat).await,
                            }
                        } else if key.modifiers.contains(KeyModifiers::ALT) {
                            match key.code {
                                KeyCode::Char('i') if !self.sysop_mode => {
                                    self.show_user_info = true;
                                    self.user_info_scroll.set(0);
                                    terminal.clear()?;
                                }
                                KeyCode::Char('h') if self.pcboard_bar => {
                                    self.status_bar = (self.status_bar + 1) % 4;
                                }
                                KeyCode::Char('x') => {
                                    if self.sysop_mode {
                                        self.logoff_sysop(bbs).await?;
                                        return Ok(());
                                    }
                                    self.disconnect_local_session().await?;
                                }
                                _ => {}
                            }
                        } else if key.modifiers.contains(KeyModifiers::CONTROL) {
                            match key.code {
                                KeyCode::Char(c) => {
                                    if c == 'x' || c == 'c' {
                                        if self.sysop_mode {
                                            self.logoff_sysop(bbs).await?;
                                            return Ok(());
                                        }
                                        self.disconnect_local_session().await?;
                                    } else if c.is_ascii_lowercase() {
                                        self.add_input(((c as u8 - b'a' + 1) as char).to_string().chars()).await?;
                                    }
                                }

                                KeyCode::Left => self.add_input("\x01".chars()).await?,
                                KeyCode::Right => self.add_input("\x06".chars()).await?,
                                KeyCode::End => self.add_input("\x0B".chars()).await?,
                                _ => {}
                            }
                        } else {
                            match key.code {
                                KeyCode::Char(c) => self.add_input(c.to_string().chars()).await?,
                                KeyCode::Enter => self.add_input("\r".chars()).await?,
                                KeyCode::Backspace => self.add_input("\x08".chars()).await?,
                                KeyCode::Esc => self.add_input("\x1B".chars()).await?,
                                KeyCode::Tab => self.add_input("\x09".chars()).await?,
                                KeyCode::Delete => self.add_input("\x7F".chars()).await?,
                                KeyCode::Insert => self.add_input("\x1B[2~".chars()).await?,
                                KeyCode::Home => self.add_input("\x1B[H".chars()).await?,
                                KeyCode::End => self.add_input("\x1B[F".chars()).await?,
                                KeyCode::Up => self.add_input("\x1B[A".chars()).await?,
                                KeyCode::Down => self.add_input("\x1B[B".chars()).await?,
                                KeyCode::Right => self.add_input("\x1B[C".chars()).await?,
                                KeyCode::Left => self.add_input("\x1B[D".chars()).await?,
                                KeyCode::PageUp => self.add_input("\x1B[V".chars()).await?,
                                KeyCode::PageDown => self.add_input("\x1B[U".chars()).await?,
                                _ => {}
                            }
                        }
                    }
                    Event::Mouse(mouse) => self.add_mouse_input(mouse, terminal.size()?).await?,
                    _ => {}
                }
            }

            if let Some(picker) = &self.local_picker {
                terminal.draw(|frame| picker.render(frame))?;
                last_tick = Instant::now();
                continue;
            }
            // Progressive image updates can be expensive; input must be serviced first.
            if !self.rendered_sixels.is_empty() && self.current_sixels().is_empty() {
                terminal.clear()?;
                self.rendered_sixels.clear();
                self.rendered_images.clear();
                self.rendered_image_context = None;
                redraw = true;
            }
            let generation = self.screen_generation.load(Ordering::Acquire);
            if !screen_session || redraw || generation != rendered_generation || last_status.elapsed() >= status_rate {
                self.refresh_images(terminal.size()?)?;
                let status_bar_info = StatusBarInfo::get_info(board, &self.node_state, self.node).await;
                let _ = terminal.draw(|frame| {
                    self.ui(frame, status_bar_info);
                });
                rendered_generation = generation;
                redraw = false;
                last_status = Instant::now();
            }

            if last_tick.elapsed() >= tick_rate {
                last_tick = Instant::now();
            }
        }
    }

    fn restore_after_picker(&mut self, terminal: &mut LocalTerminal) -> io::Result<()> {
        execute!(stdout(), event::DisableBracketedPaste)?;
        terminal.clear()?;
        self.rendered_sixels.clear();
        self.rendered_images.clear();
        self.rendered_image_context = None;
        self.sync_host_mouse_mode()
    }

    fn ui(&self, frame: &mut Frame, status_bar_info: StatusBarInfo) {
        let screen = &self.screen.lock().unwrap();
        let view_width = screen.buffer.terminal_state.width().max(0) as u16;
        let view_height = screen.buffer.terminal_state.height().max(0) as u16;
        let (area, status_area) = terminal_layout(frame.area(), (view_width, view_height), self.pcboard_bar);

        if self.display_visible {
            for y in 0..area.height as i32 {
                for x in 0..area.width as i32 {
                    let position = (x, y + screen.first_visible_line()).into();
                    if screen.is_grapheme_continuation(position) {
                        continue;
                    }
                    let c = screen.char_at(position);
                    let mut fg = c.attribute.foreground();
                    if c.attribute.is_bold() {
                        fg += 8;
                    }
                    let fg = screen.palette().rgb(fg);
                    let bg = screen.palette().rgb(c.attribute.background());
                    let mut s: Style = Style::new().bg(Color::Rgb(bg.0, bg.1, bg.2)).fg(Color::Rgb(fg.0, fg.1, fg.2));
                    if c.attribute.is_blinking() {
                        s = s.slow_blink();
                    }
                    let (text, cell_width) = if let Some((text, cell_width)) = screen.grapheme_at(position) {
                        (text.to_owned(), cell_width as u16)
                    } else {
                        (screen.buffer.buffer_type.convert_to_unicode(c.ch).to_string(), 1)
                    };
                    let remaining = area.width - x as u16;
                    let (text, cell_width) = if cell_width > remaining {
                        (" ".repeat(remaining as usize), remaining)
                    } else {
                        (text, cell_width)
                    };
                    let span = Span::from(text).style(s);
                    frame.buffer_mut().set_span(area.x + x as u16, area.y + y as u16, &span, cell_width);
                }
            }
        }
        let pos: icy_engine::Position = screen.caret.position();
        let cursor_y = pos.y - screen.first_visible_line();
        // A local caller sees the console cursor, so DECTCEM has to reach it too.
        if !self.show_user_info
            && self.display_visible
            && screen.caret.visible
            && pos.x >= 0
            && pos.x < i32::from(area.width)
            && cursor_y >= 0
            && cursor_y < i32::from(area.height)
        {
            frame.set_cursor_position((area.x + pos.x as u16, area.y + cursor_y as u16));
        }

        for image in self.rendered_images.iter().filter(|_| self.display_visible && !self.show_user_info) {
            let image_y = i32::from(area.y) + image.position.y - screen.first_visible_line();
            if image_y < i32::from(area.y) || image.position.x < 0 {
                continue;
            }
            let size = image.protocol.size();
            let image_area = Rect::new(
                area.x.saturating_add(image.position.x as u16),
                image_y as u16,
                size.width.min(area.width.saturating_sub(image.position.x as u16)),
                size.height.min(area.bottom().saturating_sub(image_y as u16)),
            );
            frame.render_widget(RatatuiImage::new(&image.protocol).allow_clipping(true), image_area);
        }
        if self.show_user_info {
            status_bar_info.draw_dialog(frame, area, &self.user_info_scroll);
        }
        if let Some(status_area) = status_area {
            self.draw_statusbar(frame, status_area, status_bar_info);
        }
    }

    fn refresh_images(&mut self, terminal_area: ratatui::layout::Size) -> Res<()> {
        let screen = self.screen.lock().unwrap();
        let sixels = current_sixels(&screen);
        let fullscreen = screen.buffer.terminal_state.sixel_shared_palette;
        // The parser placed these images using the screen's font, so the same one has to
        // undo that placement - the local terminal's cell size is a different metric.
        let font = screen.font_dimensions();
        let viewport_size = ratatui::layout::Size::new(
            terminal_area.width.min(screen.buffer.terminal_state.width().max(0) as u16),
            terminal_area.height.min(screen.buffer.terminal_state.height().max(0) as u16),
        );
        let render_context = (viewport_size, fullscreen, font);
        if sixels == self.rendered_sixels && self.rendered_image_context == Some(render_context) {
            return Ok(());
        }
        drop(screen);

        let Some(picker) = &self.image_picker else {
            return Ok(());
        };
        let composited = composite_sixels(&sixels, font);
        let mut rendered = Vec::with_capacity(composited.len());
        for (position, rgba) in composited {
            let scale_to_viewport = fullscreen && position == icy_engine::Position::default();
            let target_size = image_target_size(rgba.width() as i32, rgba.height() as i32, font, viewport_size, scale_to_viewport);
            if target_size.width == 0 || target_size.height == 0 {
                continue;
            }
            let source_size = rgba.dimensions();
            // The cell rect is the area the image covers on the BBS screen, so it gets filled:
            // fitting it would letterbox the image and reopen the gaps between updates.
            let protocol = picker.new_protocol(image::DynamicImage::ImageRgba8(rgba), target_size, Resize::Scale(None))?;
            rendered.push(RenderedImage {
                position,
                protocol,
                source_size,
                scaled_to_viewport: scale_to_viewport,
            });
        }
        self.rendered_images = rendered;
        self.rendered_sixels = sixels;
        self.rendered_image_context = Some(render_context);
        Ok(())
    }

    fn current_sixels(&self) -> Vec<Sixel> {
        current_sixels(&self.screen.lock().unwrap())
    }

    fn draw_statusbar(&self, frame: &mut Frame, area: Rect, status_bar_info: StatusBarInfo) {
        if area.is_empty() {
            return;
        }
        if !self.pcboard_bar {
            status_bar_info.draw_compact_bar(frame, area);
            return;
        }
        frame.buffer_mut().set_style(area, Style::new().bg(DOS_LIGHT_GRAY));

        if let Some(prompt) = self.pending_confirmation.and_then(confirmation_prompt) {
            frame.render_widget(
                Paragraph::new(prompt)
                    .alignment(Alignment::Center)
                    .style(Style::new().fg(DOS_WHITE).bg(DOS_RED)),
                area,
            );
            return;
        }

        let mut draw_line = |column: u16, row: u16, line: &Line<'_>, width: u16| {
            if column < area.width && row < area.height {
                frame.buffer_mut().set_line(area.x + column, area.y + row, line, width.min(area.width - column));
            }
        };
        match self.status_bar {
            0 => {
                let connection = "Local";
                let min_on = (Utc::now() - status_bar_info.logon_time).num_minutes();
                let elapsed = format!("{:<3} {}", min_on, status_bar_info.logon_time.format("%H:%M"));
                let clock = Utc::now().format("%H:%M").to_string();
                let elapsed_column = area.width.checked_sub(elapsed.len() as u16 + 2).filter(|column| *column > 0);
                let clock_column = area.width.checked_sub(clock.len() as u16 + 2).filter(|column| *column > 0);
                let first_line_width = elapsed_column.unwrap_or(area.width);
                let second_line_width = clock_column.unwrap_or(area.width);

                let line = Line::from(vec![
                    Span::from(format!("{}", self.node + 1)).style(Style::new().fg(DOS_YELLOW).bg(DOS_RED)),
                    Span::from(format!("({}) {} - {}", connection, status_bar_info.user_name, status_bar_info.city,))
                        .style(Style::new().fg(DOS_BLACK).bg(DOS_LIGHT_GRAY)),
                ]);
                draw_line(0, 0, &line, first_line_width.min(45));

                let graphics = match status_bar_info.graphics_mode {
                    GraphicsMode::Ctty => "N",
                    GraphicsMode::Ansi => "A",
                    GraphicsMode::Graphics => "G",
                    GraphicsMode::Avatar => "V",
                    GraphicsMode::Rip => "R",
                };

                let line = Line::from(vec![
                    Span::from(format!(
                        "{} ({})  Sec({})={}  Times On={}  Up:Dn={}:{}",
                        graphics,
                        status_bar_info.last_on.format(&status_bar_info.date_format),
                        status_bar_info.current_conf,
                        status_bar_info.cur_security,
                        status_bar_info.times_on,
                        status_bar_info.up,
                        status_bar_info.dn
                    ))
                    .style(Style::new().fg(DOS_BLACK).bg(DOS_LIGHT_GRAY)),
                ]);
                draw_line(0, 1, &line, second_line_width);
                draw_line(
                    45,
                    0,
                    &Line::from(STATUS_HELP).style(Style::new().fg(DOS_BLACK).bg(DOS_LIGHT_GRAY)),
                    first_line_width.saturating_sub(45),
                );

                for (row, column, time) in [(0, elapsed_column, elapsed), (1, clock_column, clock)] {
                    if let Some(column) = column {
                        draw_line(column, row, &Line::from(time).style(Style::new().fg(DOS_BLACK).bg(DOS_LIGHT_GRAY)), area.width);
                    }
                }
            }
            1 => {
                let line = Line::from(vec![
                    Span::from(format!("{}", self.node + 1)).style(Style::new().fg(DOS_YELLOW).bg(DOS_RED)),
                    Span::from(" Alt-> X=OS".to_string()).style(Style::new().fg(DOS_BLACK).bg(DOS_LIGHT_GRAY)),
                ]);
                draw_line(0, 0, &line, area.width);
            }
            2 => {
                let line = Line::from(vec![
                    Span::from(format!("{}", self.node + 1)).style(Style::new().fg(DOS_YELLOW).bg(DOS_RED)),
                    Span::from(format!(
                        "{} / {} mail: {}",
                        status_bar_info.bus_phone, status_bar_info.home_phone, status_bar_info.email
                    ))
                    .style(Style::new().fg(DOS_BLACK).bg(DOS_LIGHT_GRAY)),
                ]);
                draw_line(0, 0, &line, area.width);

                let line = Line::from(vec![
                    Span::from(format!("  C1: {:40} C2: {:40}", status_bar_info.cmt1, status_bar_info.cmt2))
                        .style(Style::new().fg(DOS_BLACK).bg(DOS_LIGHT_GRAY)),
                ]);
                draw_line(0, 1, &line, area.width);
            }
            3 => {
                let line = Line::from(vec![
                    Span::from(format!("{}", self.node + 1)).style(Style::new().fg(DOS_YELLOW).bg(DOS_RED)),
                    Span::from(format!(
                        " Msgs Left: {:7}  Files U/L: {:7}  Bytes U/L: {:7}",
                        status_bar_info.msg_left, status_bar_info.up, status_bar_info.upbytes,
                    ))
                    .style(Style::new().fg(DOS_BLACK).bg(DOS_LIGHT_GRAY)),
                ]);
                draw_line(0, 0, &line, area.width);

                let line = Line::from(vec![
                    Span::from(format!(
                        "  Msgs Read: {:7}  Files D/L: {:7}  Bytes D/L: {:7}  Today: {:7}",
                        status_bar_info.msg_read,
                        status_bar_info.dn,
                        status_bar_info.dnbytes,
                        status_bar_info.today_dn + status_bar_info.today_ul as i64,
                    ))
                    .style(Style::new().fg(DOS_BLACK).bg(DOS_LIGHT_GRAY)),
                ]);
                draw_line(0, 1, &line, area.width);
            }
            _ => {}
        }

        /*
        Canvas::default()
            .paint(move |ctx| match self.status_bar {
                0 => {
                    let now = Local::now();
                    ctx.print(
                        0.0,
                        0.0,
                        Line::from(format!("(Local) {} Sec({})= {} Times On={}", user_name, current_conf, cur_security, times_on))
                            .style(Style::new().fg(DOS_BLACK)),
                    );
                    ctx.print(56.0, 0.0, Line::from("ALT-H=Help".to_string()).style(Style::new().fg(DOS_BLACK)));

                    let t = now.time();
                    let d = now.date_naive();

                    ctx.print(
                        67.0,
                        0.0,
                        Line::from(format!(
                            "{:02}/{:02}/{:02} {}:{}",
                            d.month0() + 1,
                            d.day(),
                            d.year_ce().1 % 100,
                            t.hour(),
                            t.minute()
                        ))
                        .style(Style::new().fg(DOS_BLACK)),
                    );
                }
                1 => {
                    ctx.print(
                        0.0,
                        0.0,
                        Line::from(format!("U/L:{} ({}kb) D/L{} ({}kb) ", up, upbytes / 1024, dn, dnbytes / 1024)).style(Style::new().fg(DOS_BLACK)),
                    );
                }
                _ => {}
            })
            .background_color(DOS_LIGHT_GRAY)
            .x_bounds([0.0, 80.0])*/
    }

    async fn add_input(&mut self, c_seq: std::str::Chars<'_>) -> Res<()> {
        let mut s = Vec::new();
        for c in c_seq {
            let mut buf = [0; 4];
            s.extend_from_slice(c.encode_utf8(&mut buf).as_bytes());
        }
        let _res = self.tx.send(SendData::Data(s)).await;
        Ok(())
    }

    fn sync_host_mouse_mode(&mut self) -> io::Result<()> {
        let (enabled, pixel) = if self.local_picker.is_some() {
            // Consume host clicks without forwarding BBS mouse reports.
            (true, false)
        } else {
            let screen = self.screen.lock().unwrap();
            let mouse = &screen.buffer.terminal_state.mouse_state;
            (mouse.mouse_mode != MouseMode::OFF, mouse.extended_mode == ExtMouseMode::PixelPosition)
        };
        if enabled != self.host_mouse_capture {
            if enabled {
                execute!(stdout(), EnableMouseCapture)?;
            } else {
                execute!(stdout(), DisableMouseCapture)?;
            }
            self.host_mouse_capture = enabled;
        }
        if pixel != self.host_pixel_mouse {
            if pixel {
                execute!(stdout(), crossterm::style::Print("\x1b[?1016h"))?;
            } else {
                execute!(stdout(), crossterm::style::Print("\x1b[?1016l"))?;
            }
            self.host_pixel_mouse = pixel;
        }
        Ok(())
    }

    async fn add_mouse_input(&mut self, event: CrosstermMouseEvent, terminal_size: ratatui::layout::Size) -> Res<()> {
        let (state, origin_x, origin_y) = {
            let screen = self.screen.lock().unwrap();
            let state = screen.buffer.terminal_state.mouse_state.clone();
            let view = (
                screen.buffer.terminal_state.width().max(0) as u16,
                screen.buffer.terminal_state.height().max(0) as u16,
            );
            // Reported through the same layout that drew it, or the two drift apart.
            let (area, _) = terminal_layout(Rect::new(0, 0, terminal_size.width, terminal_size.height), view, self.pcboard_bar);
            (state, area.x, area.y)
        };
        if state.mouse_mode == MouseMode::OFF {
            return Ok(());
        }
        let (x, y) = if state.extended_mode == ExtMouseMode::PixelPosition {
            let font = self.image_picker.as_ref().map_or((10, 20), |picker| {
                let font = picker.font_size();
                (font.width, font.height)
            });
            let local_x = i32::from(event.column).saturating_sub(i32::from(origin_x) * i32::from(font.0));
            let local_y = i32::from(event.row).saturating_sub(i32::from(origin_y) * i32::from(font.1));
            if let Some(image) = self
                .rendered_images
                .iter()
                .rev()
                .find(|image| image.scaled_to_viewport && image.position == icy_engine::Position::default())
            {
                let display_size = image.protocol.size();
                (
                    scale_mouse_coordinate(local_x, display_size.width, font.0, image.source_size.0),
                    scale_mouse_coordinate(local_y, display_size.height, font.1, image.source_size.1),
                )
            } else {
                (local_x, local_y)
            }
        } else {
            (i32::from(event.column.saturating_sub(origin_x)), i32::from(event.row.saturating_sub(origin_y)))
        };
        let sequence = sgr_mouse_report(event, x, y);
        let _ = self.tx.send(SendData::Data(sequence.into_bytes())).await;
        Ok(())
    }
}

fn sgr_mouse_report(event: CrosstermMouseEvent, x: i32, y: i32) -> String {
    let mut code = match event.kind {
        MouseEventKind::Down(button) | MouseEventKind::Up(button) | MouseEventKind::Drag(button) => match button {
            event::MouseButton::Left => 0,
            event::MouseButton::Middle => 1,
            event::MouseButton::Right => 2,
        },
        MouseEventKind::ScrollUp => 64,
        MouseEventKind::ScrollDown => 65,
        MouseEventKind::ScrollLeft => 66,
        MouseEventKind::ScrollRight => 67,
        MouseEventKind::Moved => 3,
    };
    if matches!(event.kind, MouseEventKind::Drag(_) | MouseEventKind::Moved) {
        code |= 32;
    }
    if event.modifiers.contains(KeyModifiers::SHIFT) {
        code |= 4;
    }
    if event.modifiers.intersects(KeyModifiers::ALT | KeyModifiers::META) {
        code |= 8;
    }
    if event.modifiers.contains(KeyModifiers::CONTROL) {
        code |= 16;
    }
    let final_byte = if matches!(event.kind, MouseEventKind::Up(_)) { 'm' } else { 'M' };
    format!("\x1b[<{code};{};{}{final_byte}", x.max(0) + 1, y.max(0) + 1)
}

struct MouseCaptureGuard;

impl Drop for MouseCaptureGuard {
    fn drop(&mut self) {
        let _ = execute!(
            stdout(),
            crossterm::style::Print("\x1b[?1016l"),
            DisableMouseCapture,
            event::DisableBracketedPaste
        );
    }
}

fn current_sixels(screen: &TextScreen) -> Vec<Sixel> {
    screen.buffer.layers.iter().flat_map(|layer| layer.sixels.iter().cloned()).collect()
}

struct CompositedImage {
    x: i32,
    y: i32,
    rgba: image::RgbaImage,
}

fn composite_sixels(sixels: &[Sixel], font: icy_engine::Size) -> Vec<(icy_engine::Position, image::RgbaImage)> {
    let font_width = font.width.max(1);
    let font_height = font.height.max(1);
    let mut composited: Vec<CompositedImage> = Vec::new();
    for sixel in sixels {
        let Some(update) = image::RgbaImage::from_raw(sixel.width() as u32, sixel.height() as u32, sixel.picture_data.clone()) else {
            continue;
        };
        let x = sixel.position.x * font_width + sixel.pixel_offset.x;
        let y = sixel.position.y * font_height + sixel.pixel_offset.y;
        let Some(canvas) = composited.iter_mut().find(|canvas| images_touch(canvas, x, y, &update)) else {
            composited.push(CompositedImage { x, y, rgba: update });
            continue;
        };
        overlay_image(canvas, x, y, &update);
    }
    composited
        .into_iter()
        .map(|image| {
            let position = icy_engine::Position::new(image.x / font_width, image.y / font_height);
            let offset_x = (image.x % font_width) as u32;
            let offset_y = (image.y % font_height) as u32;
            if offset_x == 0 && offset_y == 0 {
                return (position, image.rgba);
            }
            let mut aligned = image::RgbaImage::new(offset_x + image.rgba.width(), offset_y + image.rgba.height());
            image::imageops::overlay(&mut aligned, &image.rgba, i64::from(offset_x), i64::from(offset_y));
            (position, aligned)
        })
        .collect()
}

fn images_touch(canvas: &CompositedImage, x: i32, y: i32, update: &image::RgbaImage) -> bool {
    let canvas_right = canvas.x + canvas.rgba.width() as i32;
    let canvas_bottom = canvas.y + canvas.rgba.height() as i32;
    let update_right = x + update.width() as i32;
    let update_bottom = y + update.height() as i32;
    canvas.x <= update_right && x <= canvas_right && canvas.y <= update_bottom && y <= canvas_bottom
}

fn overlay_image(canvas: &mut CompositedImage, x: i32, y: i32, update: &image::RgbaImage) {
    let left = canvas.x.min(x);
    let top = canvas.y.min(y);
    let right = (canvas.x + canvas.rgba.width() as i32).max(x + update.width() as i32);
    let bottom = (canvas.y + canvas.rgba.height() as i32).max(y + update.height() as i32);
    let mut expanded = image::RgbaImage::new((right - left) as u32, (bottom - top) as u32);
    image::imageops::overlay(&mut expanded, &canvas.rgba, i64::from(canvas.x - left), i64::from(canvas.y - top));
    image::imageops::overlay(&mut expanded, update, i64::from(x - left), i64::from(y - top));
    canvas.x = left;
    canvas.y = top;
    canvas.rgba = expanded;
}

fn image_target_size(
    pixel_width: i32,
    pixel_height: i32,
    font: icy_engine::Size,
    viewport: ratatui::layout::Size,
    scale_to_viewport: bool,
) -> ratatui::layout::Size {
    if scale_to_viewport {
        return viewport;
    }
    ratatui::layout::Size::new(
        (pixel_width.max(0) as u32).div_ceil(font.width.max(1) as u32).min(u32::from(viewport.width)) as u16,
        (pixel_height.max(0) as u32).div_ceil(font.height.max(1) as u32).min(u32::from(viewport.height)) as u16,
    )
}

fn scale_mouse_coordinate(coordinate: i32, display_cells: u16, cell_pixels: u16, source_pixels: u32) -> i32 {
    let display_pixels = u64::from(display_cells) * u64::from(cell_pixels);
    if display_pixels == 0 {
        return coordinate;
    }
    ((u64::try_from(coordinate.max(0)).unwrap_or(0) * u64::from(source_pixels)) / display_pixels) as i32
}

#[cfg(test)]
mod sixel_tests {
    use super::*;
    use crossterm::event::{KeyModifiers, MouseButton, MouseEvent, MouseEventKind};
    use icy_parser_core::{AnsiParser, CommandParser};

    fn test_tui() -> Tui {
        let (tx, _receiver) = mpsc::channel(1);
        Tui {
            sysop_mode: false,
            screen: Arc::new(std::sync::Mutex::new(new_terminal_screen(true))),
            tx,
            screen_generation: Arc::new(AtomicU64::new(0)),
            status_bar: 0,
            pcboard_bar: true,
            show_user_info: false,
            user_info_scroll: Cell::default(),
            handle: Arc::new(Mutex::new(Vec::new())),
            node: 0,
            session_id: None,
            node_state: Arc::new(Mutex::new(Vec::new())),
            rendered_sixels: Vec::new(),
            image_picker: None,
            rendered_images: Vec::new(),
            rendered_image_context: None,
            host_mouse_capture: false,
            host_pixel_mouse: false,
            display_visible: true,
            pending_confirmation: None,
            local_picker_requests: None,
            local_picker: None,
        }
    }

    #[test]
    fn a5_statusbar_stays_inside_small_and_offset_rectangles() {
        let mut tui = test_tui();
        for label in ["User", "Benutzer"] {
            for width in [0, 1, 2, 3, 7, 8, 11, 12, 44, 45, 46, 60, 79, 80, 132] {
                for height in [0, 1, 2] {
                    for mode in 0..4 {
                        tui.status_bar = mode;
                        let area = Rect::new(2, 1, width, height);
                        let mut terminal = Terminal::new(ratatui::backend::TestBackend::new(width + 4, height + 2)).unwrap();
                        terminal
                            .draw(|frame| {
                                for cell in &mut frame.buffer_mut().content {
                                    cell.set_symbol(".");
                                }
                                tui.draw_statusbar(
                                    frame,
                                    area,
                                    StatusBarInfo {
                                        user_name: label.repeat(30),
                                        city: label.repeat(30),
                                        logon_time: Utc::now(),
                                        ..Default::default()
                                    },
                                );
                            })
                            .unwrap();
                        let buffer = terminal.backend().buffer();
                        let context = format!("{label}/{width}x{height}/mode={mode}");
                        for row in 0..height + 2 {
                            for column in 0..width + 4 {
                                if !area.contains((column, row).into()) {
                                    assert_eq!(buffer[(column, row)].symbol(), ".", "{context}/{column},{row}");
                                }
                            }
                        }
                        if width > 0 && height > 0 {
                            assert_eq!(buffer[(area.x, area.y)].symbol(), "1", "{context}");
                        }
                        if mode == 0 && width == 3 && height > 0 {
                            let row = (0..width).map(|column| buffer[(area.x + column, area.y)].symbol()).collect::<String>();
                            assert_eq!(row, "1(L", "{context}");
                        }
                        if mode == 0 && width >= 80 && height > 0 {
                            let help = (45..45 + STATUS_HELP.len() as u16)
                                .map(|column| buffer[(area.x + column, area.y)].symbol())
                                .collect::<String>();
                            assert_eq!(help, STATUS_HELP, "{context}");
                            for row in 0..height {
                                assert_eq!(buffer[(area.right() - 5, area.y + row)].symbol(), ":", "{context}");
                            }
                        }
                    }
                }
            }
        }
    }

    #[tokio::test]
    async fn a5_local_tui_unicode_cells() {
        use icy_board_engine::{
            compiler::{PPECompiler, workspace::Workspace},
            executable::Executable,
            icy_board::{IcyBoard, bbs::BBS, state::IcyBoardState, user_base::User},
            parser::{Encoding, ErrorReporter, UserTypeRegistry, parse_ast},
            vm::{DiskIO, run},
        };
        use icy_net::{Connection, ConnectionType, channel::ChannelConnection};

        let root = tempfile::tempdir().unwrap();
        let bbs = Arc::new(Mutex::new(BBS::new(1)));
        let mut board = IcyBoard::new();
        board.root_path = root.path().into();
        board.default_display_text = icy_board_engine::icy_board::icb_text::DEFAULT_DISPLAY_TEXT.clone();
        board.users.new_user(User {
            name: "WIDTH".into(),
            ..Default::default()
        });
        let user = board.users[0].clone();
        let node = bbs.lock().await.create_new_node(ConnectionType::Channel).await;
        let nodes = bbs.lock().await.open_connections.clone();
        let (mut peer, connection) = ChannelConnection::create_pair();
        let mut state = IcyBoardState::new(bbs, Arc::new(Mutex::new(board)), nodes, node, Box::new(connection)).await;
        state.session.current_user = Some(user);
        state.session.cur_user_id = 0;
        state.session.time_limit = 30;
        state.session.page_len = 0;
        state.session.term_caps.is_utf8 = true;
        let mut io = DiskIO::new(root.path().to_str().unwrap(), None);
        let tui = test_tui();

        for label in ["Width", "Breite"] {
            for (width, height) in [(80, 25), (132, 43)] {
                for (text, rendered, edge, tail, cells) in [
                    ("AB", "AB", "A", "B|", 2),
                    ("\u{e4}\u{f6}", "\u{e4}\u{f6}", "\u{e4}", "\u{f6}|", 2),
                    ("\u{e4}", "\u{e4}", "\u{e4}", "|", 1),
                    ("a\u{308}", "a\u{308}", "a\u{308}", "|", 1),
                    ("\u{754c}\u{96ea}", "\u{754c} \u{96ea} ", " ", "\u{754c} \u{96ea} |", 4),
                    (
                        "\u{1f469}\u{200d}\u{1f4bb}",
                        "\u{1f469}\u{200d}\u{1f4bb} ",
                        " ",
                        "\u{1f469}\u{200d}\u{1f4bb} |",
                        2,
                    ),
                    ("\u{308}", "\u{25cc}\u{308}", "\u{25cc}\u{308}", "|", 1),
                    ("\u{b7}", "\u{b7}", "\u{b7}", "|", 1),
                ] {
                    let first = text.chars().next().unwrap();
                    let rest = text.chars().skip(1).collect::<String>();
                    let source = format!(
                        r#"
STARTDISP FNS
PRINT CHR(27), "[8;{height};{width}t"
CLS
ANSIPOS 1, 1
PRINT "{label}"
ANSIPOS 3, 4
PRINT "{first}"
PRINT "{rest}", "|"
ANSIPOS {width}, {last_row}
PRINT "{first}"
PRINT "{rest}", "|"
EXIT
"#,
                        last_row = height - 1
                    );
                    let registry = UserTypeRegistry::icy_board_registry();
                    let errors = Arc::new(std::sync::Mutex::new(ErrorReporter::default()));
                    let mut workspace = Workspace::default();
                    workspace.package.runtime = Some(400);
                    workspace.set_default_language_version(Some(400));
                    let ast = parse_ast(root.path().join("width.pps"), errors.clone(), &source, &registry, Encoding::Utf8, &workspace);
                    let mut compiler = PPECompiler::new(&workspace, registry, errors.clone());
                    compiler.compile(&[&ast]);
                    assert!(errors.lock().unwrap().errors.is_empty());
                    let path = root.path().join("width.ppe");
                    std::fs::write(&path, compiler.create_executable().unwrap().to_buffer().unwrap()).unwrap();
                    let executable = Executable::read_file(&path, false).unwrap();
                    assert!(run(&path, &executable, &mut io, &mut state).await.unwrap());
                    let mut parser = AnsiParser::default();
                    loop {
                        let mut packet = [0; 4096];
                        let count = peer.try_read(&mut packet).await.unwrap();
                        if count == 0 {
                            break;
                        }
                        for byte in &packet[..count] {
                            icy_board_engine::icy_board::state::virtual_screen::parse_into_screen(&mut parser, &mut tui.screen.lock().unwrap(), &[*byte]);
                        }
                    }
                    let backend = ratatui::backend::TestBackend::new(width, height + status_rows(tui.pcboard_bar));
                    let mut terminal = Terminal::new(backend).unwrap();
                    terminal.draw(|frame| tui.ui(frame, StatusBarInfo::default())).unwrap();

                    let buffer = terminal.backend().buffer();
                    let context = format!("{label}, {width}x{height}, {text:?}");
                    let row = |row| (0..width).map(|column| buffer[(column, row)].symbol()).collect::<String>();
                    assert_eq!(row(0).trim_end(), label, "{context}");
                    assert_eq!(row(3).trim_end(), format!("  {rendered}|"), "{context}");
                    assert_eq!(buffer[(2 + cells, 3)].symbol(), "|", "{context}");
                    assert_eq!(buffer[(width - 1, height - 2)].symbol(), edge, "{context}");
                    assert_eq!(row(height - 1).trim_end(), tail, "{context}");
                    let screen = tui.screen.lock().unwrap();
                    assert_eq!(screen.caret.position(), state.display_screen().buffer.caret.position(), "{context}");
                    for row in 0..i32::from(height) {
                        for column in 0..i32::from(width) {
                            let position = icy_engine::Position::new(column, row);
                            assert_eq!(
                                screen.grapheme_at(position),
                                state.display_screen().buffer.grapheme_at(position),
                                "{context}/{position:?}"
                            );
                            assert_eq!(
                                screen.char_at(position),
                                state.display_screen().buffer.char_at(position),
                                "{context}/{position:?}"
                            );
                        }
                    }
                    drop(screen);
                    if cells > 1 && edge == " " {
                        let mut clipped = Terminal::new(ratatui::backend::TestBackend::new(3, height + status_rows(tui.pcboard_bar))).unwrap();
                        clipped.draw(|frame| tui.ui(frame, StatusBarInfo::default())).unwrap();
                        assert_eq!(clipped.backend().buffer()[(2, 3)].symbol(), " ", "clipped {context}");
                    }
                }
            }
        }
    }

    #[test]
    fn monitor_screen_renders_cp437_box_drawing_as_unicode() {
        let mut screen = new_monitor_screen();
        AnsiParser::default().parse(&[0xCD, b'\r'], &mut icy_engine::ScreenSink::new(&mut screen));

        let cell = screen.char_at(icy_engine::Position::default());
        assert_eq!(screen.buffer.buffer_type.convert_to_unicode(cell.ch), '═');
    }

    /// A local session writes on twenty-three rows and the bar sits under them, which
    /// fills an eighty by twenty-five console exactly.
    #[test]
    fn a_local_screen_and_the_bar_fill_a_25_row_console() {
        let (screen, status) = terminal_layout(Rect::new(0, 0, 80, 25), local_screen_size(true), true);

        assert_eq!(screen, Rect::new(0, 0, 80, 23));
        assert_eq!(status, Some(Rect::new(0, 23, 80, 2)));
    }

    /// PCBoard's own local screen ends one row above its two status lines, so the last row
    /// a login display may use has to stay visible.
    #[test]
    fn the_last_local_row_is_rendered_above_the_status_bar() {
        for label in ["Username:", "Benutzername:"] {
            let tui = test_tui();
            let display = format!("\x1b[2J\x1b[HLOGIN\x1b[23;1H{label}");
            AnsiParser::default().parse(display.as_bytes(), &mut icy_engine::ScreenSink::new(&mut *tui.screen.lock().unwrap()));
            let mut terminal = Terminal::new(ratatui::backend::TestBackend::new(80, 25)).unwrap();
            terminal.draw(|frame| tui.ui(frame, StatusBarInfo::default())).unwrap();
            let buffer = terminal.backend().buffer();
            let row = |row| (0..80).map(|column| buffer[(column, row)].symbol()).collect::<String>();
            assert_eq!(row(0).trim_end(), "LOGIN");
            assert_eq!(row(22).trim_end(), label);
            assert!(row(23).starts_with("1(Local)"));
            assert_eq!(terminal.get_cursor_position().unwrap(), (label.len() as u16, 22).into());
        }
    }

    #[test]
    fn icyboard_local_console_preserves_row_24_and_shows_caller_details() {
        let mut tui = test_tui();
        tui.pcboard_bar = false;
        tui.screen = Arc::new(std::sync::Mutex::new(new_terminal_screen(false)));
        AnsiParser::default().parse(b"\x1b[24;1HLast ANSI row", &mut icy_engine::ScreenSink::new(&mut *tui.screen.lock().unwrap()));
        let mut terminal = Terminal::new(ratatui::backend::TestBackend::new(80, 25)).unwrap();
        for open in [false, true, false] {
            tui.show_user_info = open;
            terminal
                .draw(|frame| {
                    tui.ui(
                        frame,
                        StatusBarInfo {
                            user_name: "Alex".repeat(30),
                            cur_security: 42,
                            email: "alex@example.test".into(),
                            logon_time: Utc::now() - chrono::Duration::minutes(67),
                            ..Default::default()
                        },
                    )
                })
                .unwrap();
            let buffer = terminal.backend().buffer();
            let row = |y| (0..80).map(|x| buffer[(x, y)].symbol()).collect::<String>();
            assert!(row(23).starts_with("Last ANSI row"));
            let bar = row(24);
            assert!(bar.starts_with(" Alex"));
            assert!(bar.contains("Sec 42"));
            assert!(bar.contains(&format!("{} 01:07:", get_text("local_connected"))));
            assert!(bar.contains('\u{2026}'));
            assert!(bar.ends_with("Alt+I Info "));
            assert!((0..80).all(|x| buffer[(x, 24)].fg == DOS_YELLOW && buffer[(x, 24)].bg == DOS_BLUE));
            assert_eq!((0..23).any(|y| row(y).contains("alex@example.test")), open);
            if open {
                let colons = |y: u16| row(y).chars().enumerate().filter(|(_, c)| *c == ':').map(|(i, _)| i).collect::<Vec<_>>();
                let table: Vec<_> = (0..23).map(colons).filter(|colons| colons.len() == 2).collect();
                assert!(table.len() >= 5, "{table:?}");
                assert!(table.iter().all(|colons| *colons == table[0]), "colons are not aligned: {table:?}");
                let wide = (0..23).find(|&y| row(y).contains("alex@example.test")).unwrap();
                assert_eq!(colons(wide)[0], table[0][0]);
                assert_eq!(buffer[(2, 12)].bg, DOS_BLUE);
            }
            assert_eq!(terminal.backend().cursor_visible(), !open);
        }
    }

    #[test]
    fn narrow_local_caller_dialog_stacks_fields_without_losing_values() {
        let mut tui = test_tui();
        tui.pcboard_bar = false;
        tui.screen = Arc::new(std::sync::Mutex::new(new_terminal_screen(false)));
        tui.show_user_info = true;
        let mut terminal = Terminal::new(ratatui::backend::TestBackend::new(40, 25)).unwrap();
        terminal
            .draw(|frame| {
                tui.ui(
                    frame,
                    StatusBarInfo {
                        user_name: "Alex".into(),
                        cur_security: 110,
                        date_format: "%Y-%m-%d".into(),
                        email: "alex@example.test".into(),
                        logon_time: Utc::now(),
                        ..Default::default()
                    },
                );
            })
            .unwrap();
        let buffer = terminal.backend().buffer();
        let rows: Vec<_> = (0..24).map(|y| (0..40).map(|x| buffer[(x, y)].symbol()).collect::<String>()).collect();
        let colon_column = |key, value| {
            let label = get_text(key);
            let row = rows.iter().find(|row| row.contains(&label) && row.contains(value)).expect(&label);
            row.chars().position(|ch| ch == ':').unwrap()
        };
        let name_column = colon_column("local_caller_name", "Alex");
        assert_eq!(colon_column("local_caller_security", "110"), name_column);
        assert_eq!(colon_column("local_caller_last_login", "1970-01-01"), name_column);
        assert_eq!(colon_column("local_caller_email", "alex@example.test"), name_column);
        assert_eq!(buffer[(0, 24)].bg, DOS_BLUE);
    }

    #[test]
    fn caller_dialog_wraps_and_scrolls_comments_and_shows_remaining_time() {
        let info = StatusBarInfo {
            user_name: "Alex".into(),
            logon_time: Utc::now() - chrono::Duration::minutes(7),
            local_session_clock: Some((Utc::now() - chrono::Duration::minutes(5), 35)),
            cmt1: format!("Comment starts {} comment ends.", "more words ".repeat(120)),
            ..Default::default()
        };
        let scroll = Cell::new(0);
        let mut terminal = Terminal::new(ratatui::backend::TestBackend::new(80, 24)).unwrap();
        let mut draw = || {
            terminal.draw(|frame| info.draw_dialog(frame, frame.area(), &scroll)).unwrap();
            (0..24)
                .map(|y| (0..80).map(|x| terminal.backend().buffer()[(x, y)].symbol()).collect::<String>())
                .collect::<Vec<_>>()
        };
        let top = draw();
        assert!(top.iter().any(|row| row.contains(&get_text("local_caller_session"))));
        assert!(top.iter().any(|row| row.contains("00:07:") && row.contains("30 min")));
        assert!(top.iter().any(|row| row.contains("Comment starts")));
        let wrapped = top.iter().filter(|row| row.contains("more words")).count();
        assert!(wrapped > 1, "{top:?}");
        assert!(!top.iter().any(|row| row.contains("comment ends.")));
        scroll.set(u16::MAX);
        let bottom = draw();
        assert!(scroll.get() < u16::MAX);
        assert!(bottom.iter().any(|row| row.contains("comment ends.")));
        assert!(bottom.iter().any(|row| row.contains(&get_text("local_caller_statistics"))));
    }

    #[test]
    fn compact_bar_hides_the_hint_before_security_and_omits_security_before_login() {
        let mut terminal = Terminal::new(ratatui::backend::TestBackend::new(40, 1)).unwrap();
        let mut info = StatusBarInfo {
            user_name: "Alex".repeat(30),
            cur_security: 110,
            logon_time: Utc::now(),
            ..Default::default()
        };
        let mut draw = |info: &StatusBarInfo| {
            terminal.draw(|frame| info.draw_compact_bar(frame, frame.area())).unwrap();
            (0..40).map(|x| terminal.backend().buffer()[(x, 0)].symbol()).collect::<String>()
        };
        let bar = draw(&info);
        assert!(bar.contains("Sec 110") && bar.contains('\u{2026}') && !bar.contains("Alt+I"), "{bar:?}");
        info.user_name.clear();
        let bar = draw(&info);
        assert!(bar.contains(&get_text("local_no_caller")) && !bar.contains("Sec"), "{bar:?}");
    }

    /// A PPE that hides the cursor with DECTCEM means it for the local console too.
    #[test]
    fn the_local_console_hides_the_cursor_on_request() {
        let tui = test_tui();
        let mut parser = AnsiParser::default();
        let draw = || {
            let mut terminal = Terminal::new(ratatui::backend::TestBackend::new(80, 25)).unwrap();
            terminal.draw(|frame| tui.ui(frame, StatusBarInfo::default())).unwrap();
            terminal
        };

        parser.parse(
            b"\x1b[2J\x1b[HLIST\x1b[?25l",
            &mut icy_engine::ScreenSink::new(&mut *tui.screen.lock().unwrap()),
        );
        assert!(!draw().backend().cursor_visible());

        parser.parse(b"\x1b[?25h", &mut icy_engine::ScreenSink::new(&mut *tui.screen.lock().unwrap()));
        let terminal = draw();
        assert!(terminal.backend().cursor_visible());
        assert_eq!(terminal.backend().cursor_position(), (4, 0).into());
    }

    /// The console measures the screen, not the terminal it happens to be shown in.
    #[test]
    fn the_terminal_around_it_does_not_size_the_console() {
        for height in 25..=40 {
            let (screen, status) = terminal_layout(Rect::new(0, 0, 100, height), local_screen_size(true), true);

            assert_eq!((screen.width, screen.height), (80, 23), "the board area moved at {height} rows");
            assert_eq!(status.map(|bar| bar.height), Some(2), "the bar moved at {height} rows");
        }
    }

    /// Watching a caller whose screen does not leave room for the bar costs screen rows,
    /// because a monitor without its bar is what issue 24 reported.
    #[test]
    fn a_monitor_keeps_its_bar_when_the_callers_screen_is_too_tall() {
        let (screen, status) = terminal_layout(Rect::new(0, 0, 80, 25), (80, 25), true);

        assert_eq!(screen, Rect::new(0, 0, 80, 23));
        assert_eq!(status, Some(Rect::new(0, 23, 80, 2)));
    }

    /// A screen an ANSI sequence made bigger is shown at that size, bar included.
    #[test]
    fn a_screen_resized_by_ansi_is_shown_at_its_own_size() {
        let (screen, status) = terminal_layout(Rect::new(0, 0, 120, 45), (120, 40), true);

        assert_eq!(screen, Rect::new(0, 1, 120, 40));
        assert_eq!(status, Some(Rect::new(0, 41, 120, 2)));
    }

    #[test]
    fn parsed_sixel_is_available_to_the_local_renderer() {
        let encoded = icy_sixel::sixel_encode(&[255, 0, 0, 255], 1, 1, &icy_sixel::EncodeOptions::default()).unwrap();
        let mut screen = TextScreen::new((80, 25));
        AnsiParser::default().parse(encoded.as_bytes(), &mut icy_engine::ScreenSink::new(&mut screen));

        let sixels = current_sixels(&screen);
        assert_eq!(sixels.len(), 1);
        assert_eq!(sixels[0].position, icy_engine::Position::default());
        assert_eq!(sixels[0].width(), 1);
        assert!(sixels[0].height() >= 1);
        assert_eq!(sixels[0].picture_data.len(), (sixels[0].width() * sixels[0].height() * 4) as usize);
    }

    #[test]
    fn touching_pixel_offset_bands_are_composited_without_gaps() {
        let first = Sixel::from_data((1, 10), 1, 1, vec![255, 0, 0, 255].repeat(10));
        let mut second = Sixel::from_data((1, 10), 1, 1, vec![0, 255, 0, 255].repeat(10));
        second.pixel_offset.y = 10;

        let composited = composite_sixels(&[first, second], icy_engine::Size::new(8, 20));
        assert_eq!(composited.len(), 1);
        assert_eq!(composited[0].1.dimensions(), (1, 20));
        assert_eq!(composited[0].1.get_pixel(0, 9).0, [255, 0, 0, 255]);
        assert_eq!(composited[0].1.get_pixel(0, 10).0, [0, 255, 0, 255]);
    }

    /// The screen font splits a band into a cell position plus a pixel offset, so the
    /// renderer has to rebuild it with that same font to land where the band belongs.
    #[test]
    fn bands_are_placed_with_the_screen_font_not_the_terminal_cell_size() {
        let font = icy_engine::Size::new(8, 16);
        let mut bands = Vec::new();
        for index in 0..4 {
            let mut band = Sixel::from_data((640, 40), 1, 1, vec![0, 0, 255, 255].repeat(640 * 40));
            let top = index * 40;
            band.position = icy_engine::Position::new(0, top / font.height);
            band.pixel_offset = icy_engine::Position::new(0, top % font.height);
            bands.push(band);
        }

        let composited = composite_sixels(&bands, font);
        assert_eq!(composited.len(), 1);
        assert_eq!(composited[0].0, icy_engine::Position::default());
        assert_eq!(composited[0].1.dimensions(), (640, 160));

        // 640x160 screen pixels is the full 80 columns and 10 rows it covers on the board.
        assert_eq!(
            image_target_size(640, 160, font, ratatui::layout::Size::new(80, 25), false),
            ratatui::layout::Size::new(80, 10)
        );
    }

    #[test]
    fn fullscreen_image_targets_the_complete_terminal_viewport() {
        let viewport = ratatui::layout::Size::new(80, 25);

        assert_eq!(image_target_size(640, 400, icy_engine::Size::new(8, 16), viewport, true), viewport);
    }

    #[test]
    fn inline_image_keeps_its_natural_cell_size() {
        assert_eq!(
            image_target_size(320, 200, icy_engine::Size::new(10, 20), ratatui::layout::Size::new(80, 25), false,),
            ratatui::layout::Size::new(32, 10)
        );
    }

    #[test]
    fn fullscreen_mouse_coordinates_map_back_to_source_pixels() {
        assert_eq!(scale_mouse_coordinate(480, 80, 12, 640), 320);
        assert_eq!(scale_mouse_coordinate(325, 25, 26, 400), 200);
    }

    #[test]
    fn local_mouse_events_are_forwarded_as_sgr() {
        let press = MouseEvent {
            kind: MouseEventKind::Down(MouseButton::Left),
            column: 10,
            row: 5,
            modifiers: KeyModifiers::CONTROL,
        };
        assert_eq!(sgr_mouse_report(press, 10, 5), "\x1b[<16;11;6M");

        let wheel = MouseEvent {
            kind: MouseEventKind::ScrollDown,
            column: 3,
            row: 2,
            modifiers: KeyModifiers::NONE,
        };
        assert_eq!(sgr_mouse_report(wheel, 3, 2), "\x1b[<65;4;3M");
    }

    #[test]
    fn local_status_help_uses_alt_x_and_leaves_escape_to_the_session() {
        assert!(STATUS_HELP.contains("ALT-X=Exit"));
        assert!(!STATUS_HELP.contains("ESC"));
    }

    #[test]
    fn pcboard_function_keys_map_to_nodespy_actions() {
        let plain = [
            Some(SysopHotkey::Command(SysopCommand::TogglePrivileges)),
            Some(SysopHotkey::Command(SysopCommand::LockCaller)),
            None,
            Some(SysopHotkey::Command(SysopCommand::TogglePageBell)),
            None,
            None,
            Some(SysopHotkey::Command(SysopCommand::ToggleAlarm)),
            Some(SysopHotkey::Command(SysopCommand::DisconnectCaller)),
            Some(SysopHotkey::ToggleDisplay),
            Some(SysopHotkey::Chat),
        ];
        for (index, expected) in plain.into_iter().enumerate() {
            let key = crossterm::event::KeyEvent::new(KeyCode::F((index + 1) as u8), KeyModifiers::NONE);
            assert_eq!(sysop_hotkey(key, true), expected);
        }

        for number in 1..=10 {
            let key = crossterm::event::KeyEvent::new(KeyCode::F(number), KeyModifiers::SHIFT);
            assert_eq!(sysop_hotkey(key, true), Some(SysopHotkey::FunctionKey(usize::from(number - 1))));
        }
    }

    #[test]
    fn pcboard_control_and_alt_function_keys_adjust_time_and_security() {
        let commands = [
            (1, SysopCommand::DecreaseTime),
            (2, SysopCommand::IncreaseTime),
            (9, SysopCommand::DecreaseSecurity),
            (10, SysopCommand::IncreaseSecurity),
        ];
        for modifiers in [KeyModifiers::CONTROL, KeyModifiers::ALT] {
            for (number, command) in commands {
                let key = crossterm::event::KeyEvent::new(KeyCode::F(number), modifiers);
                assert_eq!(sysop_hotkey(key, true), Some(SysopHotkey::Command(command)));
            }
        }

        let f10 = crossterm::event::KeyEvent::new(KeyCode::F(10), KeyModifiers::NONE);
        assert_eq!(sysop_hotkey(f10, false), None);
    }

    #[tokio::test]
    async fn entering_a_disconnected_node_returns_to_the_monitor() {
        let bbs = Arc::new(Mutex::new(BBS::new(1)));

        let tui = Tui::sysop_mode(&bbs, 0, 1).await.unwrap();

        assert!(tui.is_none());
    }

    #[tokio::test]
    async fn a_view_never_attaches_to_the_caller_that_reused_the_node() {
        let bbs = Arc::new(Mutex::new(BBS::new(1)));
        let node = bbs.lock().await.try_create_new_node(ConnectionType::Telnet).await.unwrap();
        let gone = bbs.lock().await.open_connections.lock().await[node].as_ref().unwrap().session_id;

        // The caller hangs up and the next call takes the same node.
        bbs.lock().await.open_connections.lock().await[node] = None;
        bbs.lock().await.try_create_new_node(ConnectionType::Telnet).await.unwrap();
        let current = bbs.lock().await.open_connections.lock().await[node].as_ref().unwrap().session_id;

        assert_ne!(gone, current);
        assert!(Tui::sysop_mode(&bbs, node, gone).await.unwrap().is_none());
        assert!(
            bbs.lock().await.open_connections.lock().await[node]
                .as_ref()
                .unwrap()
                .sysop_connection
                .is_none()
        );
    }
}

type LocalTerminal = Terminal<icy_board_tui::term::IcyBoardBackend<Stdout>>;

fn init_terminal() -> io::Result<LocalTerminal> {
    // Don't call ratatui::init() here - the main terminal is already initialized
    // (raw mode enabled, alternate screen entered) by main.rs. We just need a
    // Terminal struct for drawing.
    // The backend maps DOS colour slots to VGA RGB, as on the call-waiting screen.
    Terminal::new(icy_board_tui::term::IcyBoardBackend::new(stdout()))
}

pub fn print_exit_screen() {
    let mut terminal = Terminal::new(icy_board_tui::term::IcyBoardBackend::new(stdout())).unwrap();
    stdout().execute(Clear(crossterm::terminal::ClearType::All)).unwrap();
    terminal
        .draw(|frame| {
            let mut r = frame.area();
            r.height = 1;
            let white = Style::default().fg(DOS_WHITE);
            let green = Style::default().fg(DOS_LIGHT_GREEN);
            let mut map = HashMap::new();
            map.insert("name".to_string(), "@".to_string());
            let txt = get_text_args("exit_icy_board_msg", map);
            let p1 = txt[0..txt.as_bytes().iter().position(|c| *c == b'@').unwrap()].to_string();
            let p2 = txt[txt.as_bytes().iter().position(|c| *c == b'@').unwrap() + 1..].to_string();
            let text = vec![Span::styled(p1, green), Span::styled("IcyBoard", white), Span::styled(p2, green)];
            frame.render_widget(Paragraph::new(Line::from(text)).alignment(Alignment::Center).bg(DOS_BLUE), r)
        })
        .unwrap();
    stdout().execute(MoveTo(0, 1)).unwrap();
}

fn format_bytes(bytes: u64) -> String {
    const UNITS: [&str; 4] = ["KB", "MB", "GB", "TB"];
    if bytes < 1024 {
        return format!("{bytes} B");
    }
    let mut value = bytes as f64 / 1024.0;
    let mut unit = 0;
    while value >= 1024.0 && unit + 1 < UNITS.len() {
        value /= 1024.0;
        unit += 1;
    }
    format!("{value:.1} {}", UNITS[unit])
}

fn fit_status_text(text: &str, width: usize) -> String {
    if Line::raw(text).width() <= width {
        return text.to_owned();
    }
    if width == 0 {
        return String::new();
    }
    let span = Span::raw(text);
    let mut clipped = String::new();
    let mut used = 0;
    for grapheme in span.styled_graphemes(Style::default()) {
        used += Line::raw(grapheme.symbol).width();
        if used >= width {
            break;
        }
        clipped.push_str(grapheme.symbol);
    }
    clipped.push('\u{2026}');
    clipped
}

#[derive(Default)]
pub struct StatusBarInfo {
    pub user_name: String,
    pub city: String,
    pub current_conf: u16,
    pub cur_security: u8,
    pub times_on: u64,
    pub up: u64,
    pub dn: u64,
    pub upbytes: u64,
    pub dnbytes: u64,
    pub graphics_mode: GraphicsMode,
    pub last_on: chrono::DateTime<Utc>,
    pub logon_time: chrono::DateTime<Utc>,
    pub local_session_clock: Option<(chrono::DateTime<Utc>, i32)>,
    pub msg_left: u64,
    pub msg_read: u64,
    pub today_ul: u64,
    pub today_dn: i64,
    pub bus_phone: String,
    pub home_phone: String,
    pub email: String,
    pub cmt1: String,
    pub cmt2: String,
    pub date_format: String,
}

impl StatusBarInfo {
    fn connected_time(&self) -> String {
        let seconds = (Utc::now() - self.logon_time).num_seconds().max(0);
        format!("{:02}:{:02}:{:02}", seconds / 3600, seconds / 60 % 60, seconds % 60)
    }

    fn draw_compact_bar(&self, frame: &mut Frame, area: Rect) {
        let clock = self.connected_time();
        let connected = format!("{} {clock}", get_text("local_connected"));
        let (name, full, short) = if self.user_name.is_empty() {
            (get_text("local_no_caller"), format!(" │ {connected} "), format!(" │ {clock} "))
        } else {
            let security = format!("Sec {}", self.cur_security);
            (
                self.user_name.clone(),
                format!(" │ {security} │ {connected} "),
                format!(" │ {security} │ {clock} "),
            )
        };
        let with_hint = format!("{full}│ Alt+I Info ");
        let available = usize::from(area.width).saturating_sub(12);
        let suffix = [with_hint, full, short, format!(" │ {clock} ")]
            .into_iter()
            .find(|suffix| Line::raw(suffix).width() <= available)
            .unwrap_or_default();
        let style = Style::new().fg(DOS_YELLOW).bg(DOS_BLUE);
        let suffix_width = Line::raw(&suffix).width() as u16;
        let [caller, details] = Layout::horizontal([Constraint::Fill(1), Constraint::Length(suffix_width)]).areas(area);
        frame.render_widget(
            Paragraph::new(fit_status_text(&format!(" {name}"), usize::from(caller.width))).style(style),
            caller,
        );
        frame.render_widget(Paragraph::new(suffix).style(style), details);
    }

    fn draw_dialog(&self, frame: &mut Frame, area: Rect, scroll: &Cell<u16>) {
        let theme = crate::cws_chrome::theme();
        let footer = |key| Line::styled(format!(" {} ", get_text(key)), theme.dialog_box).centered();
        let mut block = crate::cws_chrome::panel(&get_text("local_caller_title"));
        if self.user_name.is_empty() {
            let dialog = area.centered(Constraint::Length(area.width.min(44)), Constraint::Length(5));
            frame.render_widget(ratatui::widgets::Clear, dialog);
            let text = Paragraph::new(get_text("local_no_caller")).centered().style(Style::new().fg(DOS_WHITE));
            frame.render_widget(
                text.block(block.title_bottom(footer("local_caller_close")).padding(ratatui::widgets::Padding::vertical(1))),
                dialog,
            );
            return;
        }

        let remaining = match self.local_session_clock {
            Some((_, 0)) => get_text("local_caller_unlimited"),
            Some((start, limit)) => {
                let minutes = (i64::from(limit) - (Utc::now() - start).num_minutes()).max(0);
                format!("{minutes} min")
            }
            None => "\u{2014}".into(),
        };
        let files = |count: u64, bytes: u64| format!("{count} ({})", format_bytes(bytes));
        let mut sections = [
            (
                "local_caller_session",
                vec![
                    vec![
                        ("local_caller_name", self.user_name.clone()),
                        ("local_caller_security", self.cur_security.to_string()),
                    ],
                    vec![
                        ("local_caller_conference", self.current_conf.to_string()),
                        ("local_caller_last_login", self.last_on.format(&self.date_format).to_string()),
                    ],
                    vec![("local_caller_duration", self.connected_time()), ("local_caller_remaining", remaining)],
                ],
            ),
            (
                "local_caller_contact",
                vec![
                    vec![("local_caller_city", self.city.clone()), ("local_caller_home_phone", self.home_phone.clone())],
                    vec![("local_caller_business_phone", self.bus_phone.clone())],
                    vec![("local_caller_email", self.email.clone())],
                    vec![("local_caller_comment", self.cmt1.clone())],
                    vec![("local_caller_sysop_comment", self.cmt2.clone())],
                ],
            ),
            (
                "local_caller_statistics",
                vec![
                    vec![
                        ("local_caller_uploads", files(self.up, self.upbytes)),
                        ("local_caller_messages_read", self.msg_read.to_string()),
                    ],
                    vec![
                        ("local_caller_downloads", files(self.dn, self.dnbytes)),
                        ("local_caller_messages_written", self.msg_left.to_string()),
                    ],
                    vec![("local_caller_calls", self.times_on.to_string())],
                ],
            ),
        ]
        .map(|(section, rows)| {
            (
                section,
                rows.into_iter()
                    .map(|row| {
                        row.into_iter()
                            .map(|(key, value)| {
                                let value = if value.trim().is_empty() { "\u{2014}".into() } else { value };
                                (get_text(key), value)
                            })
                            .collect::<Vec<_>>()
                    })
                    .collect::<Vec<_>>(),
            )
        });

        let width = |text: &str| Line::raw(text).width();
        let rows = || sections.iter().flat_map(|(_, rows)| rows);
        let column_width =
            |column: usize, of: fn(&(String, String)) -> &String| rows().filter_map(|row| row.get(column)).map(|cell| width(of(cell))).max().unwrap_or(0);
        let mut left_label = column_width(0, |cell| &cell.0);
        let right_label = column_width(1, |cell| &cell.0);
        let right_value = column_width(1, |cell| &cell.1).min(12);

        const GAP: usize = 3;
        let dialog_width = area.width.min(80);
        let right_width = right_label + 3 + right_value;
        let left_width = usize::from(dialog_width).saturating_sub(4 + right_width + GAP);
        let stacked = left_width < left_label + 3 + 8;
        let padding = u16::from(!stacked);
        let inner_width = dialog_width.saturating_sub(2 + 2 * padding);
        if stacked {
            left_label = left_label.max(right_label);
        }
        let field = |label: &str, label_width: usize, value: String| {
            let padding = " ".repeat(label_width.saturating_sub(width(label)));
            [
                Span::styled(format!("{label}{padding} : "), Style::new().fg(DOS_LIGHT_CYAN)),
                Span::styled(value, Style::new().fg(DOS_WHITE)),
            ]
        };
        let mut lines = Vec::new();
        for (section, rows) in &mut sections {
            lines.push(Line::styled(format!("\u{2500} {}", get_text(section)), theme.dialog_box.bold()));
            for row in rows {
                if let [(left, left_text), (right, right_text)] = row.as_slice()
                    && !stacked
                {
                    let left = field(left, left_label, fit_status_text(left_text, left_width - left_label - 3));
                    let used = left.iter().map(Span::width).sum::<usize>();
                    let right = field(right, right_label, fit_status_text(right_text, right_value));
                    lines.push(Line::from(
                        left.into_iter()
                            .chain([Span::raw(" ".repeat(left_width + GAP - used))])
                            .chain(right)
                            .collect::<Vec<_>>(),
                    ));
                } else {
                    for (label, value) in row {
                        let mut paragraphs = value.lines();
                        lines.push(Line::from(field(label, left_label, paragraphs.next().unwrap_or_default().to_owned()).to_vec()));
                        lines.extend(paragraphs.map(|text| Line::styled(text.to_owned(), Style::new().fg(DOS_WHITE))));
                    }
                }
            }
        }
        let paragraph = Paragraph::new(lines).wrap(Wrap { trim: true });
        let line_count = paragraph.line_count(inner_width);
        let height = line_count.saturating_add(2).min(usize::from(area.height)) as u16;
        let dialog = area.centered(Constraint::Length(dialog_width), Constraint::Length(height));
        let max_scroll = line_count.saturating_sub(usize::from(height.saturating_sub(2))).min(usize::from(u16::MAX)) as u16;
        scroll.set(scroll.get().min(max_scroll));
        block = block
            .padding(ratatui::widgets::Padding::horizontal(padding))
            .title_bottom(footer(if max_scroll > 0 { "local_caller_scroll" } else { "local_caller_close" }));
        frame.render_widget(ratatui::widgets::Clear, dialog);
        frame.render_widget(paragraph.block(block).scroll((scroll.get(), 0)), dialog);
    }

    pub async fn get_info(board: &Arc<tokio::sync::Mutex<IcyBoard>>, node_state: &Arc<Mutex<Vec<Option<NodeState>>>>, node: usize) -> Self {
        // Read node_state fields and drop the lock before acquiring the board lock,
        // to avoid holding both locks simultaneously (which can deadlock with the
        // BBS thread that acquires them in the opposite order).
        let (current_conf, graphics_mode, logon_time, cur_user, local_session_clock) = {
            let l = node_state.lock().await;
            let ns = l[node].as_ref().unwrap();
            (ns.cur_conference, ns.graphics_mode, ns.logon_time, ns.cur_user as usize, ns.local_session_clock)
        };
        let board = board.lock().await;
        if cur_user >= board.users.len() {
            return Self {
                logon_time,
                local_session_clock,
                current_conf,
                graphics_mode,
                ..Default::default()
            };
        }

        let cur_security = board.users[cur_user].security_level;
        let user_name = board.users[cur_user].get_name().clone();
        let city = board.users[cur_user].city_or_state.clone();
        let times_on = board.users[cur_user].stats.num_times_on;
        let upbytes = board.users[cur_user].stats.total_upld_bytes;
        let up = board.users[cur_user].stats.num_uploads;
        let dnbytes = board.users[cur_user].stats.total_dnld_bytes;
        let dn = board.users[cur_user].stats.num_downloads;
        let today_dn = board.users[cur_user].stats.today_dnld_bytes;
        let today_ul = board.users[cur_user].stats.today_upld_bytes;
        let last_on = board.users[cur_user].stats.last_on;
        let msg_left = board.users[cur_user].stats.messages_left;
        let msg_read = board.users[cur_user].stats.messages_read;
        let bus_phone = board.users[cur_user].bus_data_phone.clone();
        let home_phone = board.users[cur_user].home_voice_phone.clone();
        let email = board.users[cur_user].email.clone();
        let cmt1 = board.users[cur_user].user_comment.clone();
        let cmt2 = board.users[cur_user].sysop_comment.clone();
        let date_format = board.config.board.date_format.clone();
        Self {
            user_name,
            city,
            current_conf,
            cur_security,
            times_on,
            up,
            dn,
            upbytes,
            dnbytes,
            graphics_mode,
            last_on,
            logon_time,
            local_session_clock,
            msg_left,
            msg_read,
            today_ul,
            today_dn,
            bus_phone,
            home_phone,
            email,
            cmt1,
            cmt2,
            date_format,
        }
    }
}
