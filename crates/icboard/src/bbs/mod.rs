use std::{future::Future, sync::Arc, thread, time::Duration};

use crate::Res;
use async_recursion::async_recursion;
use icy_board_engine::{
    icy_board::{
        IcyBoard,
        bbs::{BBS, NodeAdmission},
        icb_text::IceText,
        login_server::{SecureWebsocket, Telnet, Websocket},
        state::{
            IcyBoardState, NodeState, NodeStatus, PPEExecute,
            functions::{MASK_COMMAND, display_flags},
        },
    },
    vm::TerminalTarget,
};
use icy_net::{
    Connection, ConnectionType,
    telnet::TelnetConnection,
    termcap_detect::TerminalCaps,
    websocket::{accept_sec_websocket, accept_websocket},
};
use tokio::{net::TcpListener, sync::Mutex};

use crate::menu_runner::PcbBoardCommand;

pub mod ssh;

/// A refused caller must not occupy an accept slot while it completes its
/// handshake and reads the notice.
const REJECT_TIMEOUT: Duration = Duration::from_secs(10);

/// PCBoard told a caller who found every node taken instead of dropping the line.
async fn busy_notice(board: &Arc<tokio::sync::Mutex<IcyBoard>>) -> String {
    let text = board
        .lock()
        .await
        .default_display_text
        .get_display_text(IceText::NodesBusy)
        .map(|entry| entry.text.trim().to_string())
        .unwrap_or_default();
    format!("\r\n{text}\r\n")
}

/// Runs detached so the listener keeps accepting. No BBS node exists for this
/// connection; it is closed once the notice was sent.
fn reject_busy_caller<F>(board: Arc<tokio::sync::Mutex<IcyBoard>>, name: &'static str, accept: F)
where
    F: Future<Output = Option<Box<dyn Connection>>> + Send + 'static,
{
    tokio::spawn(async move {
        let notice = busy_notice(&board).await;
        let refused = async move {
            let Some(mut connection) = accept.await else {
                return;
            };
            if let Err(err) = connection.send(notice.as_bytes()).await {
                log::debug!("{name}: could not send the busy notice: {err}");
            }
            let _ = connection.shutdown().await;
        };
        if tokio::time::timeout(REJECT_TIMEOUT, refused).await.is_err() {
            log::debug!("{name}: refused caller did not finish reading the busy notice");
        }
    });
}

pub async fn await_telnet_connections(con: Telnet, board: Arc<tokio::sync::Mutex<IcyBoard>>, bbs: Arc<Mutex<BBS>>) -> Res<()> {
    let addr = if con.address.is_empty() {
        format!("0.0.0.0:{}", con.port)
    } else {
        format!("{}:{}", con.address, con.port)
    };
    let listener = TcpListener::bind(addr).await?;
    serve_telnet_connections(listener, board, bbs).await
}

/// Accept Telnet connections on an already-bound listener.
pub async fn serve_telnet_connections(listener: TcpListener, board: Arc<tokio::sync::Mutex<IcyBoard>>, bbs: Arc<Mutex<BBS>>) -> Res<()> {
    loop {
        let (stream, _addr) = listener.accept().await?;
        let bbs2 = bbs.clone();
        let mut admission = bbs.lock().await;
        let node_list = admission.open_connections.clone();
        let board = board.clone();
        let reject_board = board.clone();
        let admitted = admission
            .spawn_node_with(ConnectionType::Telnet, stream, move |node, _, stream| {
                std::thread::Builder::new().name("Telnet handle".to_string()).spawn(move || {
                    tokio::runtime::Builder::new_current_thread().enable_all().build().unwrap().block_on(async {
                        let orig_hook = std::panic::take_hook();
                        std::panic::set_hook(Box::new(move |panic_info| {
                            log::error!("IcyBoard thread crashed at {:?}", panic_info.location());
                            log::error!("full info: {:?}", panic_info);
                            orig_hook(panic_info);
                        }));

                        match TelnetConnection::accept(stream) {
                            Ok(connection) => {
                                // connection succeeded
                                if let Err(err) = handle_client(bbs2, board, node_list, node, Box::new(connection), None, "").await {
                                    log::error!("Error running background client: {}", err);
                                }
                            }
                            Err(e) => {
                                log::error!("telnet connection failed {}", e);
                            }
                        }
                    });
                    Ok(())
                })
            })
            .await?;
        drop(admission);
        if let NodeAdmission::Busy(stream) = admitted {
            reject_busy_caller(reject_board, "Telnet", async move {
                TelnetConnection::accept(stream)
                    .ok()
                    .map(|connection| Box::new(connection) as Box<dyn Connection>)
            });
        }
    }
}

pub async fn await_websocket_connections(con: Websocket, board: Arc<tokio::sync::Mutex<IcyBoard>>, bbs: Arc<Mutex<BBS>>) -> Res<()> {
    let addr = if con.address.is_empty() {
        format!("0.0.0.0:{}", con.port)
    } else {
        format!("{}:{}", con.address, con.port)
    };
    let listener = TcpListener::bind(&addr).await?;
    loop {
        let (stream, _addr) = listener.accept().await?;
        let bbs2 = bbs.clone();
        let mut admission = bbs.lock().await;
        let node_list = admission.open_connections.clone();
        let board = board.clone();
        let reject_board = board.clone();
        let admitted = admission
            .spawn_node_with(ConnectionType::Telnet, stream, move |node, _, stream| {
                std::thread::Builder::new().name("Websocket handle".to_string()).spawn(move || {
                    tokio::runtime::Builder::new_current_thread().enable_all().build().unwrap().block_on(async {
                        let orig_hook: Box<dyn Fn(&std::panic::PanicHookInfo<'_>) + Send + Sync> = std::panic::take_hook();
                        std::panic::set_hook(Box::new(move |panic_info| {
                            log::error!("IcyBoard thread crashed at {:?}", panic_info.location());
                            log::error!("full info: {:?}", panic_info);
                            orig_hook(panic_info);
                        }));

                        match tokio::time::timeout(Duration::from_secs(30), accept_websocket(stream)).await {
                            Ok(Ok(connection)) => {
                                // connection succeeded
                                if let Err(err) = handle_client(bbs2, board, node_list, node, Box::new(connection), None, "").await {
                                    log::error!("Error running background client: {}", err);
                                }
                            }
                            Ok(Err(e)) => {
                                log::error!("telnet connection failed {}", e);
                            }
                            Err(_) => log::warn!("WebSocket handshake timed out"),
                        }
                    });
                    Ok(())
                })
            })
            .await?;
        drop(admission);
        if let NodeAdmission::Busy(stream) = admitted {
            reject_busy_caller(reject_board, "WebSocket", async move {
                accept_websocket(stream)
                    .await
                    .ok()
                    .map(|connection| Box::new(connection) as Box<dyn Connection>)
            });
        }
    }
}

pub async fn await_securewebsocket_connections(con: SecureWebsocket, board: Arc<tokio::sync::Mutex<IcyBoard>>, bbs: Arc<Mutex<BBS>>) -> Res<()> {
    let addr = if con.address.is_empty() {
        format!("0.0.0.0:{}", con.port)
    } else {
        format!("{}:{}", con.address, con.port)
    };
    let listener = TcpListener::bind(&addr).await?;
    serve_securewebsocket_connections(listener, board, bbs).await
}

/// Accept secure WebSocket connections on an already-bound listener.
pub async fn serve_securewebsocket_connections(listener: TcpListener, board: Arc<tokio::sync::Mutex<IcyBoard>>, bbs: Arc<Mutex<BBS>>) -> Res<()> {
    loop {
        let (stream, _addr) = listener.accept().await?;
        let bbs2 = bbs.clone();
        let mut admission = bbs.lock().await;
        let node_list = admission.open_connections.clone();
        let board = board.clone();
        let reject_board = board.clone();
        let admitted = admission
            .spawn_node_with(ConnectionType::Telnet, stream, move |node, _, stream| {
                std::thread::Builder::new().name("Secure Websocket handle".to_string()).spawn(move || {
                    tokio::runtime::Builder::new_current_thread().enable_all().build().unwrap().block_on(async {
                        let orig_hook = std::panic::take_hook();
                        std::panic::set_hook(Box::new(move |panic_info| {
                            log::error!("IcyBoard thread crashed at {:?}", panic_info.location());
                            log::error!("full info: {:?}", panic_info);
                            orig_hook(panic_info);
                        }));

                        match tokio::time::timeout(Duration::from_secs(30), accept_sec_websocket(stream)).await {
                            Ok(Ok(connection)) => {
                                // connection succeeded
                                if let Err(err) = handle_client(bbs2, board, node_list, node, Box::new(connection), None, "").await {
                                    log::error!("Error running background client: {}", err);
                                }
                            }
                            Ok(Err(e)) => {
                                log::error!("telnet connection failed {}", e);
                            }
                            Err(_) => log::warn!("Secure WebSocket handshake timed out"),
                        }
                    });
                    Ok(())
                })
            })
            .await?;
        drop(admission);
        if let NodeAdmission::Busy(stream) = admitted {
            reject_busy_caller(reject_board, "Secure WebSocket", async move {
                accept_sec_websocket(stream)
                    .await
                    .ok()
                    .map(|connection| Box::new(connection) as Box<dyn Connection>)
            });
        }
    }
}

pub async fn handle_client(
    bbs: Arc<tokio::sync::Mutex<BBS>>,
    board: Arc<tokio::sync::Mutex<IcyBoard>>,
    node_state: Arc<Mutex<Vec<Option<NodeState>>>>,
    node: usize,
    connection: Box<dyn Connection>,
    login_options: Option<LoginOptions>,
    stuffed_chars: &str,
) -> Res<()> {
    let state = IcyBoardState::new(bbs, board, node_state, node, connection).await;
    internal_handle_client(state, login_options, stuffed_chars).await
}

#[async_recursion(?Send)]
pub async fn internal_handle_client(state: IcyBoardState, login_options: Option<LoginOptions>, stuffed_chars: &str) -> Res<()> {
    let mut cmd = PcbBoardCommand::new(state);
    let result = run_client_session(&mut cmd, login_options, stuffed_chars).await;
    // Cleanup is independent of socket shutdown. Accounting remains a
    // no-op until accounting_start authenticated the caller, even when login
    // loaded a user record before a failed password. Finish is retry-safe when
    // normal logoff/save already settled the account.
    let finalized = cmd.state.finish_session().await;
    match (result, finalized) {
        (Err(error), cleanup) => {
            if let Err(cleanup) = cleanup {
                log::error!("Accounting finalization also failed: {cleanup}");
            }
            Err(error)
        }
        (Ok(()), finalized) => finalized,
    }
}

// Finalization retries failed persistence independently of the disconnected socket.
async fn save_at_logoff(cmd: &mut PcbBoardCommand) {
    if let Err(error) = cmd.state.save_current_user().await {
        log::error!("Could not save '{}' at logoff: {error}", cmd.state.session.user_name);
    }
}

async fn run_client_session(cmd: &mut PcbBoardCommand, login_options: Option<LoginOptions>, stuffed_chars: &str) -> Res<()> {
    let state = &mut cmd.state;
    let mut logged_in = false;
    let mut local = false;

    let mut num_tries = 0;
    if !stuffed_chars.is_empty() {
        state.stuff_keyboard_buffer(stuffed_chars, true)?;
    }

    if let Some(login_options) = &login_options {
        if login_options.login_sysop {
            logged_in = true;
            state.session.is_sysop = true;
            // Defer conference presentation until accounting has begun, and
            // never show it for /PPE (even with the local-sysop shortcut).
            state.set_current_user(0, false).await?;
        }

        if let Some(ppe) = &login_options.ppe {
            logged_in = true;

            // PCBoard handled /PPE before normal login; load the caller context
            // without welcome, NEWS, conference scans or other presentation.

            if let (Some(user_name), Some(password)) = (&ppe.user_name, &ppe.password) {
                // Try to find and authenticate the user
                let user_opt = state.board.lock().await.users.find_by_name(user_name);
                if let Some(user_record) = user_opt {
                    // Verify password
                    if state.board.lock().await.users[user_record].password.password.is_valid(password) {
                        // Set the authenticated user
                        state.set_current_user(user_record, false).await?;
                        logged_in = true;
                        state.session.is_sysop = false;
                    } else {
                        return Err("Error in Password".into());
                    }
                } else {
                    return Err("User Name not found".into());
                }
            } else if !state.board.lock().await.users.is_empty() {
                // No explicit login: run the PPE as the first user.
                state.set_current_user(0, false).await?;
            }
            let conference = state.session.current_user.as_ref().map_or(0, |user| user.last_conference);
            if !state.set_current_conference(conference).await? {
                state.set_current_conference(0).await?;
            }
            for arg in &ppe.args {
                state.session.push_tokens(arg);
            }
        }

        local = login_options.local;
    }

    cmd.state.session.disp_options.force_count_lines();
    cmd.state.session.is_local = local;
    if local {
        cmd.state.session.term_caps = TerminalCaps::LOCAL;
        let (width, height) = crate::tui::local_screen_size(cmd.state.board.lock().await.config.options.pcboard_local_status_bar);
        cmd.state.set_terminal_size(width, height);
    } else if let Err(err) = cmd.state.detect_terminal().await {
        log::warn!("Terminal detection failed: {err}");
    }

    if let Some(login_options) = &login_options
        && let Some(ppe) = &login_options.ppe
    {
        if let Err(err) = cmd.state.run_ppe_direct(&ppe.ppe, None).await {
            log::error!("error running PPE: {}", err);
        };
        cmd.state.new_line().await?;
        if local {
            cmd.state.println(TerminalTarget::Both, &icy_board_tui::get_text("run_ppe_completed")).await?;
            while !cmd.state.session.is_logoff_requested() && cmd.state.get_char(TerminalTarget::Both).await?.is_none() {}
        }
        return Ok(());
    }
    if !logged_in {
        match cmd.login(local).await {
            Ok(true) => {}
            Ok(false) => {
                return Ok(());
            }
            Err(err) => {
                return Err(err);
            }
        }
    } else {
        cmd.start_login_accounting().await?;
        let conference = cmd.state.session.current_user.as_ref().map_or(0, |user| user.last_conference);
        let conference = if cmd.state.subscription_can_access_conference(conference) {
            conference
        } else {
            0
        };
        cmd.state.join_conference(conference, false, false).await?;
    }

    let mut press_enter = cmd.state.session.disp_options.num_lines_printed > 3;
    cmd.state.session.disp_options.count_lines = false;
    loop {
        if num_tries > 15 {
            cmd.state
                .display_text(
                    IceText::ExcessiveErrors,
                    display_flags::NEWLINE | display_flags::BELL | display_flags::LFBEFORE | display_flags::LOGIT,
                )
                .await?;
            cmd.state.logoff_user(icy_board_engine::icy_board::state::Logoff::Abnormal).await?;
            return Ok(());
        }

        if cmd.state.session.disp_options.abort_printout {
            cmd.state.session.disp_options.check_display_status();
        }
        if num_tries == 0 && !cmd.state.session.expert_mode() {
            if press_enter && cmd.state.session.disp_options.num_lines_printed > 0 {
                cmd.state.new_line().await?;
                cmd.state.press_enter().await?;
                cmd.state.session.disp_options.check_display_status();
            }
            cmd.state.display_current_menu().await?;
            num_tries = 1;
        }
        cmd.state.session.disp_options.num_lines_printed = 0;
        cmd.state.fresh_line().await?;
        if num_tries == 0 {
            cmd.state.new_line().await?;
        }

        /* TODO: Check for mail.
                if let Some(user) = cmd.state.session.current_user {
                    if cmd.state.board.lock().await.config.message.prompt_to_read_mail && cmd.state.session.has_mail {

                    }
                }
        */
        cmd.state.set_activity(NodeStatus::Available).await;
        let typed_ahead = cmd.state.ppl_typeahead();
        let command = cmd
            .state
            .input_field(
                IceText::CommandPrompt,
                40,
                MASK_COMMAND,
                "",
                None,
                display_flags::NEWLINE | display_flags::STACKED | display_flags::UPCASE | display_flags::HIGHASCII,
            )
            .await?;

        if cmd.state.session.is_logoff_requested() {
            cmd.state.connection.shutdown().await?;
            save_at_logoff(cmd).await;
            return Ok(());
        }

        if command.starts_with('!') {
            if command.len() == 1 && !cmd.state.saved_cmd.is_empty() {
                let str = cmd.state.saved_cmd.clone();
                cmd.state.stuff_keyboard_buffer(&str, true)?;
            }
            continue;
        }
        if command.len() >= 5 {
            cmd.state.saved_cmd = command.clone();
        }

        let num_tokens = cmd.state.session.push_tokens(&command);
        if num_tokens == 0 {
            press_enter = false;
            num_tries += 1;
            continue;
        }
        press_enter = true;

        match cmd.state.run_single_command(!typed_ahead).await {
            Ok(cmd_run) => {
                if cmd_run {
                    num_tries = 0;
                } else {
                    num_tries += 1;
                }
            }
            Err(err) => {
                cmd.state.session.disp_options.force_count_lines();
                // print error message to user, if possible
                if cmd.state.set_color(TerminalTarget::Both, 4.into()).await.is_ok() {
                    cmd.state
                        .print(icy_board_engine::vm::TerminalTarget::Both, &format!("\r\nError: {}\r\n\r\n", err))
                        .await?;
                    cmd.state.reset_color(TerminalTarget::Both).await?;
                }
            }
        }

        if cmd.state.session.is_logoff_requested() {
            cmd.state.connection.shutdown().await?;
            save_at_logoff(cmd).await;
            return Ok(());
        }
        thread::sleep(Duration::from_millis(10));
    }
}

pub struct LoginOptions {
    pub login_sysop: bool,
    pub ppe: Option<PPEExecute>,
    pub local: bool,
}
