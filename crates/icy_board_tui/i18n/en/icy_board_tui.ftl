# Typed hotkey action labels. Keys/symbols belong to the Rust registry.
# Legacy whole-footer messages below stay available during caller migration.
hotkey_help = Help
hotkey_back = Back
hotkey_exit = Exit
hotkey_edit = Edit
hotkey_new = New
hotkey_delete = Delete
hotkey_select = Select
hotkey_up = Up
hotkey_down = Down
hotkey_move = Move
hotkey_browse = Browse
hotkey_search = Search
hotkey_filter = Filter
hotkey_restore = Restore
hotkey_save = Save
hotkey_apply = Apply
hotkey_cancel = Cancel
hotkey_confirm = Confirm
hotkey_close = Close
hotkey_continue = Continue
hotkey_scroll = Scroll
hotkey_page = Page
hotkey_first = First
hotkey_last = Last
hotkey_import = Import
hotkey_load = Load
hotkey_copy = Copy
hotkey_history = History
hotkey_refresh = Refresh
hotkey_field = Field
hotkey_next_field_or_choice = Next field/open choice
hotkey_run = Run
hotkey_preview = Preview
hotkey_sort = Sort
hotkey_reverse_order = Reverse order
hotkey_keep_filter = Keep filter
hotkey_clear_filter = Clear filter
hotkey_jump = Jump
hotkey_next_style = Next style
hotkey_previous_style = Previous style
hotkey_new_door = New door
hotkey_edit_doors = Edit doors
hotkey_edit_bbslink = Edit BBSLINK
hotkey_edit_events = Edit events
hotkey_areas = Areas
hotkey_monitor = Monitor
hotkey_reset_stats = Reset statistics
hotkey_source = Source
hotkey_follow = Follow
hotkey_warnings_errors = Warnings/errors only
hotkey_pan = Pan
hotkey_filter_context = Filter/context
hotkey_next_match = Next match (wrap)
hotkey_previous_match = Previous match (wrap)
hotkey_request_run = Request run
hotkey_refresh_history = Refresh history
hotkey_older = Older
hotkey_newer = Newer
hotkey_scroll_details = Scroll details
hotkey_output = Output

# Application chrome and shared about panel
app_icbsetup = IcyBoard Setup Utility
app_icbsm = IcyBoard System Manager
app_mkicbtxt = ICBTEXT File Generator/Editor
app_mkicbmnu = MNU File Editor
app_file_title = { $application } ({ $path })
tui_tab_main = Main
tui_tab_about = About
tui_tab_general = General
tui_tab_commands = Commands
about_version = { $application } v{ $version }
about_author = written { $year } by { $author } as part of the icy_board project
about_website = visit { $url }
about_updates = for the latest version & discussions

# Menu editor
mnu_editor_title = Title
mnu_editor_title_status = Enter the title of the menu.
mnu_editor_display_file = Display File
mnu_editor_display_file_status = The menu background file to display.
mnu_editor_help_file = Help File
mnu_editor_help_file_status = The help file to display.
mnu_editor_menu_type = Menu Type
mnu_editor_menu_type_status = The type of the menu.
mnu_editor_prompt = Prompt
mnu_editor_prompt_status = The prompt for the menu.
mnu_editor_type_hotkey = Hotkey
mnu_editor_type_lightbar = Lightbar
mnu_editor_type_command = Command
mnu_editor_display = Display
mnu_editor_display_text = Display Text
mnu_editor_display_text_status = Text displayed.
mnu_editor_highlighted_text = Highlighted Text
mnu_editor_highlighted_text_status = Text displayed when highlighted.
mnu_editor_position = Position
mnu_editor_position_status = Where the entry is drawn on the menu screen.
mnu_editor_keyword_status = The keyword that selects this entry.
mnu_editor_autorun = Autorun
mnu_editor_autorun_status = When the entry runs automatically.
mnu_editor_autorun_disabled = Disabled
mnu_editor_autorun_first = On First Load
mnu_editor_autorun_every = Before Display
mnu_editor_autorun_after = After Display
mnu_editor_autorun_loop = Repeatedly
mnu_editor_time = Time
mnu_editor_time_status = Autorun after a specific amount of time.
mnu_editor_security_status = The security level required to use this entry.
mnu_editor_parameter_status = The argument passed to the command.
mnu_editor_run_on_selection = Run on Selection
mnu_editor_run_on_selection_status = Run when the entry is highlighted instead of when it is chosen.
mnu_editor_command_title = Command ID { $id }
mnu_editor_edit_action = Edit Action

error_cmd_line_label = error:
error_board_config_not_found = IcyBoard configuration not found: { $path }
error_board_config_help =
    An explicit file or directory is used as given. Without one, IcyBoard looks
    for icboard.toml in the current directory and then at ICB_PATH.

    Usage: { $program } [options] [FILE|DIRECTORY]
    Create a board: icbsetup create mybbs
    Then start it: icboard mybbs
    Command help: { $program } --help
    Guide: https://github.com/mkrueger/icy_board/blob/main/docs/gettingstarted.md
error_input_file_not_found = Input file not found: { $path }
error_input_file_help =
    Usage: { $program } [options] FILE
    Create it: { $program } --create { $path }
    Command help: { $program } --help
error_parent_board_config_not_found = No icboard.toml found for: { $path }
error_parent_board_config_help =
    { $program } looks for icboard.toml in the file's directory and its parents.

    Create a board: icbsetup create mybbs
    Command help: { $program } --help
    Guide: https://github.com/mkrueger/icy_board/blob/main/docs/gettingstarted.md
run_ppe_completed = Run completed - press any key to exit
pcboard_local_status_bar = PCBoard local status bar
pcboard_local_status_bar-status = Use two PCBoard status lines instead of one IcyBoard line
pcboard_local_status_bar-help = The default leaves 24 rows for local callers. Enable this to use the classic 23-row screen.
local_connected = Connected
local_no_caller = Not logged in
local_caller_title = Caller information
local_caller_close = Esc: Close
local_caller_scroll = ↑↓ Scroll · Esc: Close
local_caller_session = Session
local_caller_contact = Contact
local_caller_statistics = Statistics
local_caller_duration = Connected
local_caller_remaining = Time left
local_caller_unlimited = Unlimited
local_caller_name = Name
local_caller_city = Location
local_caller_home_phone = Home phone
local_caller_business_phone = Business phone
local_caller_security = Security
local_caller_conference = Conference
local_caller_calls = Calls
local_caller_last_login = Last login
local_caller_uploads = Uploads
local_caller_downloads = Downloads
local_caller_messages_read = Messages read
local_caller_messages_written = Messages written
local_caller_email = Email
local_caller_comment = Comment
local_caller_sysop_comment = SysOp comment

# Shown for an option the board does not read yet
option_not_read_yet = the board does not act on this yet
option_imported_only = kept from the PCBoard import, the board does not act on it

exit_icy_board_msg = Thank you for using { $name } Professional BBS Software!

# Call wait screen
call_wait_screen_user_button=User
call_wait_screen_user_button_descr=Open a local user login. Network services keep running.
call_wait_screen_sysop_button=Sysop
call_wait_screen_sysop_button_descr=Log in locally as Sysop. Network services keep running.
call_wait_screen_exit_button=Exit
call_wait_screen_exit_button_descr=Exit IcyBoard and stop its services; does not open a shell.
call_wait_screen_log_button=Log Viewer
call_wait_screen_log_button_descr=Read application and caller logs with follow and search filters.
call_wait_screen_status_button=System Status
call_wait_screen_status_button_descr=Show uptime, actual local listeners and free disk space.
call_wait_screen_event_monitor_button=Event Monitor
call_wait_screen_event_monitor_button_descr=Show timed events, their history and run one now.

call_wait_screen_call_log_on=Call Log - On
call_wait_screen_call_log_off=Call Log - Off
call_wait_screen_call_log_descr=When on, callers will be logged.

call_wait_screen_page_bell_on=Page Bell is On
call_wait_screen_page_bell_off=Page Bell is Off
call_wait_screen_page_bell_descr=System will BEEP when caller pages you.

call_wait_screen_alarm_on=Alarm is On
call_wait_screen_alarm_off=Alarm is Off
call_wait_screen_alarm_descr=System BEEPs as caller logs on, etc.

call_wait_screen_monitor_button_not_busy=ICBMoni
call_wait_screen_monitor_button_not_busy_descr=Run ICBMoni to monitor NODE activity

call_wait_screen_system_manager=ICBSM
call_wait_screen_system_manager_descr=Run IcyBoard System Manager for User File maintenance.

call_wait_screen_setup=ICBSetup
call_wait_screen_setup_descr=Run ICBSetup to change Icy Board configuration.

call_wait_screen_icb_text=ICBText
call_wait_screen_icb_text_descr=Changes the ICBText files on the system.

call_wait_screen_total_statistics=ALL TIME Statistics
call_wait_screen_today_statistics=TODAY Statistics
call_wait_screen_statistics_descr=Choose between All Time or Today Statistics Display

call_wait_screen_show_statistics=Show Statistics
call_wait_screen_show_statistics_descr=Shows all Statistics for the system

call_wait_screen_sys_ready = System is Ready For Callers
event_runtime_title = Event maintenance — OFFLINE
event_runtime_waiting = Sessions drained. Waiting for scheduled start: { $time }.
event_runtime_draining = Waiting for { $count } session(s) to finish and save. Fixed events request disconnect; sliding events wait for callers to leave.
event_runtime_stopping = Stopping listeners and waiting for active admin requests / transports to finish.
event_runtime_running = Running event command. Waiting for it to exit; a blocked command keeps the board offline.
event_runtime_reloading = Command finished. Reacquiring the board lock and reloading configuration and data.
event_runtime_reload_failed = Reload blocked — automatic retry; the command will NOT run again.
    { $error }
event_runtime_listener_failed = Listener start failed — automatically retrying preparation every 2 seconds; the event will NOT run again.
    { $error }
event_runtime_listener_failed_hint = Admission stays closed and the board lock is retained. Release the occupied port, or correct the configuration and restart the process. Retries prepare listeners only; they do not reload configuration or rerun the event.
event_runtime_restarting = Reload succeeded. Restarting services; admission stays closed until the scheduler rechecks pending events.
event_runtime_offline_hint = New callers are blocked. Progress refreshes automatically; operator keys are not read. Check the log / blocked session or process if this stage does not finish. No timeout reopens the board.
event_runtime_repair_hint = Keep this process running. In another terminal, repair the reported configuration/data or resolve the board-lock owner; check the log for details. Reload retries automatically. Do not force the board online with stale data.
call_wait_screen_sysop_page = SYSOP PAGE: Node { $node } - { $user } ({ $count } active)
call_wait_screen_unknown_caller = Unknown caller
call_wait_screen_last_caller = Last Caller:
call_wait_screen_last_caller_none = None
call_wait_screen_num_calls = Calls:
call_wait_screen_num_msgs = Msgs:
call_wait_screen_num_dls = D/Ls:
call_wait_screen_num_uls = U/Ls:

# Read-only log viewer
log_view_title = Log Viewer
log_view_app = Application
log_view_caller = Caller Log
log_view_file = Event output (UTF-8)
log_view_keys = Tab Source  F Follow  E Warn/Error  / Filter  Esc Back
log_view_caller_keys = Tab Source  F Follow  / Search  Esc Back
log_view_file_keys = F Follow  / Search  Esc Back
log_view_navigation = ↑↓ Scroll  PgUp/Dn Page  Home/End First/Last  ←→ Pan
log_view_search_keys = Enter Apply  Esc Cancel
log_view_follow = Follow on
log_view_paused = Paused (frozen snapshot)
log_view_warnings = Warnings/errors only
log_view_all = All levels
log_view_search = Filter
log_view_search_edit = Edit search
log_view_context = Context
log_view_matches = Matches
log_view_mode_keys = T Filter/context  n Next match  N Previous match (wrap)
log_view_tail = Read-only: 256 KiB / 2000 lines / 2048 chars per line; follow every 1s
log_view_size = Size
log_view_mtime = Modified (UTC)
log_view_unknown = Unknown
log_view_metadata_unavailable = File metadata unavailable
log_view_rotated = File replaced/rotated
log_view_truncated = File truncated
log_view_read_error = Cannot read log
log_view_unconfigured = No log path configured.
log_view_regular_only = Only regular files are supported; no symlinks or special files.
log_view_empty = No lines to display with the current filters.
log_view_loading = Loading log…
log_view_redacted = [Web admin token entry hidden]

# Read-only system status; running means local listener state, not reachability
system_status_title = System Status
system_status_keys = ↑↓ Scroll  PgUp/Dn Page  Home/End First/Last  Esc Back
system_status_uptime = Uptime (days hh:mm:ss)
system_status_admission = New logins
system_status_admission_open = Allowed
system_status_admission_closed = Blocked
system_status_nodes = Nodes (active/total)
system_status_root = Board root
system_status_disk = Disk (available/total GiB; % available)
system_status_disk_low = Low disk space
system_status_maintenance = Maintenance
system_status_failure = Runtime error
system_status_request_error = Request error
system_status_online_event = Online event
system_status_listeners = Actual local listeners (not a public reachability check)
system_status_telnet = Telnet
system_status_ssh = SSH
system_status_websocket = Secure WebSocket
system_status_admin = Web admin
system_status_configured = Configured
system_status_running = Running locally
system_status_running_closed = Bound; logins blocked
system_status_state_age = State age
system_status_stopped = Stopped
system_status_not_started = Not started
system_status_enabled = Enabled
system_status_disabled = Disabled
system_status_unavailable = Unavailable
system_status_none = None
system_status_waiting = Waiting
system_status_draining = Waiting for sessions to finish
system_status_stopping = Stopping services
system_status_executing = Running command
system_status_reloading = Reloading board
system_status_reload_failed = Reload failed
system_status_listener_failed = Listener start failed
system_status_restarting = Restarting services
system_status_redacted = [Sensitive details hidden]
system_status_config_sample = Configuration sample
system_status_runtime_sample = Runtime sample
system_status_nodes_sample = Nodes sample
system_status_disk_sample = Disk sample
system_status_fresh = Fresh
system_status_stale = Stale
system_status_busy = Busy
system_status_read_failed = Read failed
system_status_pending = Pending
system_status_never = No successful sample yet

# System Statistics
icb_system_statistics_title = [ IcyBoard System Statistics ]
icb_system_statistics_footer = [ (↑), (↓), (Del) Reset Stats, (Esc) to End ]
icb_system_statistics_confirm_reset = [ Reset ALL statistics, including the caller number? (Y) to confirm ]
icb_system_statistics_header = Statistic

icb_system_statistics_total_calls = All Time Calls
icb_system_statistics_total_messages = All Time Messages
icb_system_statistics_total_uploads = All Time Uploads
icb_system_statistics_total_uploads_kb = All Time KB Uploaded
icb_system_statistics_total_downloads = All Time Downloads
icb_system_statistics_total_downloads_kb = All Time KB Downloaded

icb_system_statistics_today_calls = Today Calls
icb_system_statistics_today_messages = Today Messages
icb_system_statistics_today_uploads = Today Uploads
icb_system_statistics_today_uploads_kb = Today KB Uploaded
icb_system_statistics_today_downloads = Today Downloads
icb_system_statistics_today_downloads_kb = Today KB Downloaded

# Node Monitioring Utility
icbmoni_title = [ IcyBoard Node Monitoring Utility ]
icbmoni_footer = [ (↑), (↓), (Esc) to End ]
icbmoni_on_note_footer = [ (↑), (↓), (Return) to Monitor, (Esc) to End ]
icbmoni_no_caller = No Caller this Node
icbmoni_user_log_in = Logging Into System
icbmoni_user_browse_menu = Browsing Menus
icbmoni_user_enter_message = Enter Message
icbmoni_comment_to_sysop = Comment to Sysop
icbmoni_user_browse_files = Browsing Files
icbmoni_user_read_messages = Read Messages
icbmoni_user_read_bulletins = Read Bulletins
icbmoni_user_take_survey = Take Survey
icbmoni_user_upload = Upload Files
icbmoni_user_download = Download
icbmoni_user_logoff = Logging off
icbmoni_user_door = Running Door
icbmoni_user_chat_with_sysop = Chat with Sysop
icbmoni_user_group_chat = Group Chat
icbmoni_user_page_sysop = Page Sysop
icbmoni_user_read_broadcast = Read Broadcast

icbmoni_status_header = Status
icbmoni_user_header = User
icbmoni_protocol_header = Protocol

icbmoni_log_in=User logging in…
icbmoni_web_admin_url = Web Admin: { $url }
icbmoni_web_admin_token = Token: { $token }

yes=Yes
no=No
quick_save=Quick

icbtext_save_changes=Save changes?
icbtext_edit_title=Edit Record #{ $number }
icbtext_edit_original_text_title=Original Text:
icbtext_edit_preview_text_title=Preview:
icbtext_edit_edit_text_title=Edit Text:
icbtext_edit_hard_space_info=Use the tilde (~) character to add hard-spaces to the end of a string.
icbtext_edit_justify_left=Left
icbtext_edit_justify_right=Right
icbtext_edit_justify_center=Center
icbtext_edit_justify_title=Justification: { $justify }
icbtext_edit_record_length_title=Record Length: { $number } chars
icbtext_edit_style=Style:

icbtext_filter_title=Filter
icbtext_filter_text=Show filtered entries: { $filter }
icbtext_no_entries=No entries found

icbtext_jump_to_title=Jump to Record #

icbtext_style_plain = Plain
icbtext_style_red = Red
icbtext_style_green = Green
icbtext_style_yellow = Yellow
icbtext_style_blue = Blue
icbtext_style_purple = Purple
icbtext_style_cyan = Cyan
icbtext_style_white = White

icbtext_tab_record=Records
icbtext_tab_about=About

key_desc_quit=Quit
key_desc_back=Back
key_desc_next_prev_style=Next/Prev Style
key_desc_restore=Restore
key_desc_accept=Accept
key_desc_cancel=Cancel
key_desc_filter=Filter
key_desc_jump=Jump
key_desc_edit=Edit

# ICBSetup

icb_setup_key_main_help=↑ Up  ↓ Down  F1 Help  ␛ Quit
icb_setup_key_menu_help=↑ Up  ↓ Down  F1 Help  ␛ Back
icb_setup_key_menu_edit_help=↑ Up  ↓ Down  F1 Help  F2 Edit  F4 Browse  ␛ Back
icb_setup_key_menu_create_help=↑ Up  ↓ Down  F1 Help  F3 Create  F4 Browse  ␛ Back
icb_setup_key_menu_browse_help=↑ Up  ↓ Down  F1 Help  F4 Browse  ␛ Back
path_browser_shortcut=F4 Browse
path_browser_title=Select configuration path
path_browser_keys=Enter: file/open dir | Ctrl-S: use current dir
    Arrows/PgUp/PgDn: browse | Backspace: parent
    Esc: cancel | .: show/hide hidden files
path_browser_missing=Select an existing file or directory.
path_browser_empty=Empty directory
icb_setup_key_conf_list_help=↑ Up  ↓ Down  INS New  ␡ Delete  PgUp/Dn Move ␛ Back

icb_setup_main_title=Main Menu
icb_setup_main_use_label=Use /w ICB { $version }
icb_setup_save_failed=Can't save: { $error }
icb_setup_main_sysop_info=Sysop Information
icb_setup_main_sysop_info-help=
    # Sysop Information
    
    The Sysop Information screen contains such items as the sysop's name,
    local logon password, graphics default, etc.
    
    These are items that are about the sysop which are not stored in the
    sysop record of the sysop users file.

icb_setup_main_file_locs=File Locations
icb_setup_main_file_locs-help=
    # File Locations

    File Locations is a menu that splits Icy Board's system paths and
    file names into several input screens.

icb_setup_main_con_info=Connection Information
icb_setup_main_con_info-help=
    # Connection Information

    Connection Information is a menu for a few screens of information
    relating to how users to connect to Icy Board.

icb_setup_main_board_cfg=Board Configuration
icb_setup_main_board_cfg-help=
    # Board Configuration

    The Board Configuration screen stores information about the board itself.

icb_setup_main_evt_setup=Event Setup
icb_setup_main_evt_setup-help=
    # Event Setup

    The Event Setup screen provides general information for running events.
    The F2 key on the EVENT.DAT file takes you into the full event config.

icb_setup_main_subscription=Subscription
icb_setup_main_subscription-help=
    # Subscription

    The Subscription screen contains information pertaining to the setup
    and operation of a subscription system where new callers are provided
    a set number of days in their subscription and then security levels 
    are modified according to the information provided.

icb_setup_main_conf_opt=Configuration Options
icb_setup_main_conf_opt-help=
    # Configuration Options

    Configuration Options leads to another menu for several screens 
    worth of information used to customize the behavior of a Icy Board system.

icb_setup_main_sec_levels=Security Levels
icb_setup_main_sec_levels-help=
    # Security Levels

    Security Levels leads to a menu of more choices for setting 
    up security levels for sysop functions, sysop commands and user
    commands.

icbsm_define_editors=Define Text & Graphics Editors
icbsm_customize_colors=Customize Colors
icbsm_text_editor=Text Editor
icbsm_graphics_editor=Graphics Editor
icbsm_color_title=Color Customization
icbsm_color_default_1=Default Color Set #1
icbsm_color_default_2=Default Color Set #2
icbsm_color_bw=Default B&W Colors
icbsm_color_customize=Customize Colors
icbsm_color_polished=Classic Polished

icb_setup_main_acc_cfg=Accounting Configuration
icb_setup_main_acc_cfg-help=
    # Accounting Configuration

    Accounting Configuration is an optional component of a Icy Board system.

    The accounting configuration screens allow you to define 
    the costs or rewards for various activities on your BBS and to
    also define Peak Usage times as well as holidays.

icb_setup_main_new_user=New User Options
icb_setup_main_new_user-help=
    # New User Options

    New User Options is a menu for setting up the default settings
    and questions for new users.

    This includes the default security level, the default groups, and the
    default questions to ask new users.

icb_setup_msg_networking=Messaging & Networking
icb_setup_msg_networking-help=
    # Messaging & Networking

    Messaging & Networking is a menu for setting up the QWK/FTN etc. settings
    for Icy Board.

icb_setup_mb_conf=Main Board Configuration
icb_setup_mb_conf-help=
    # Main Board Configuration

    The Main Board Configuration screen contains the definitions
    required for the main board including download paths, bulletins,
    scripts and menus.

icb_setup_conferences=Conferences
icb_setup_conferences-help=
    # Conferences

    The Conferences selection brings up a list of conferences that
    can be selected for editing.

    Conferences can be added, deleted, rearranged or edited.

board_config_title=Board Configuration

board_name=Board Name
board_name-status=Board name is shown on login to the caller
board_name-help=
    # Board Name

    Enter here the name of your bulletin board system. This name is displayed
    at connect to the caller.

allow_iemsi=Allow IEMSI
allow_iemsi-status=Allow IEMSI login
allow_iemsi-help=
    # Allow IEMSI

    IEMSI is an automatic login/capability exchange used by advanced BBS clients. 
    The caller sends name, terminal features (ANSI/color, size), 
    and preferred protocols so IcyBoard can skip most prompts and tailor output immediately. 

    If no IEMSI data arrives, normal interactive login is used. 
    Because classic IEMSI isn’t encrypted, prefer it on trusted or secured connections.

board_iemsi_location=Location
board_iemsi_location-status=Board location used in IEMSI
board_iemsi_location-help=
    # Location

    Human-readable board location (city/region) advertised in the IEMSI handshake.

board_iemsi_operator=Operator
board_iemsi_operator-status=Board operator used in IEMSI
board_iemsi_operator-help=
    # Operator

    Name or handle of the board operator/sysop sent to the client.

board_iemsi_notice=Notice
board_iemsi_notice-status=Board notice used in IEMSI
board_iemsi_notice-help=
    # Notice

    Short welcome / status blurb shown by capable IEMSI clients after login.

board_iemsi_caps=Capabilities
board_iemsi_caps-status=Board capabilities used in IEMSI
board_iemsi_caps-help=
    # Capabilities

    Capability flags string (e.g. ANSI,COLOR,RIP,DOORS,MAIL) describing supported features.
    Used in IEMSI handshake.

board_node_num=# Nodes
board_node_num-status=Number of maximum active nodes
board_node_num-help=
    # Nodes

    Maximum number of nodes allowed. Prevents DDoS attacks.

who_include_city=Include City Field in WHO Display
who_include_city-status=Include City Field in WHO Display
who_include_city-help=
    # Include City Field in WHO Display

    When a user types WHO at the command prompt in IcyBoard, this 
    setting will determine if the city field of each user online is
    included in the list.

web_admin_enabled=Enable Web Administration
web_admin_enabled-status=Start the web administration server with IcyBoard
web_admin_enabled-help=
    # Enable Web Administration

    Starts the web administration interface when IcyBoard is running.
    It is disabled by default and does not replace icbsetup or icbsm.

web_admin_address=Web Admin Address
web_admin_address-status=Address used by the web administration server
web_admin_address-help=
    # Web Admin Address

    Network address on which the web administration server listens.
    Keep this at 127.0.0.1 unless remote access is explicitly required.

web_admin_port=Web Admin Port
web_admin_port-status=TCP port used by the web administration server
web_admin_port-help=
    # Web Admin Port

    TCP port on which the web administration server listens.
    The default port is 8787.

web_admin_allow_remote=Allow Remote Web Admin
web_admin_allow_remote-status=Permit the web administration server to listen outside localhost
web_admin_allow_remote-help=
    # Allow Remote Web Administration

    Allows the administration server to bind to a non-loopback address.
    This exposes board administration to the network. Only enable it behind
    an authenticated TLS reverse proxy and with a strong access token.

who_show_alias=Show ALIAS Name in WHO Display
who_show_alias-status=Show ALIAS Name in WHO Display
who_show_alias-help=
    # Show ALIAS Name in WHO Display

    Switch to display ALIAS instead of names in the WHO display.

date_format=Date Format
date_format-status=Date format used in the system
date_format-help=
    # Date Format

    The default Date Format used by IcyBoard.

new_user_options_title=New User Options

new_user_options_ask_label=Ask New Users for:

new_user_security_level=Security Level
new_user_security_level-status=Default security level for new users
new_user_security_level-help=
    # Security Level

    The security level a caller receives when they agree to register.
    It decides which commands, conferences and file areas are open to them.
    A level of 0 locks the caller out of the board.

allow_one_name_users=Allow One Name Users
allow_one_name_users-status=Allow single name users
allow_one_name_users-help=
    # Allow One Name Users

    Whether a caller may register with a single name instead of a first and
    a last name. Turn it off to keep the user list to real, full names.

auto_register_conferences=Register New Users in Public Conferences
auto_register_conferences-status=A new caller starts out registered in every public conference
auto_register_conferences-help=Conferences that carry a security requirement of their own are left out.

new_user_groups=New User Default Groups
new_user_groups-status=Default groups for new users
new_user_groups-help=
    # New User Default Groups

    The groups a new caller is put into, separated by commas.
    Groups are what security expressions in menus, conferences and file areas
    test against, so this is how a new caller gets access that is not tied to
    a plain security level.

ask_city_or_state=City or State
ask_city_or_state-status=Ask for city or state
ask_city_or_state-help=
    # City or State

    Ask a new caller where they are calling from, and let them change it later
    with the W command. The answer is shown in the WHO listing when the board
    is set to include the city.

ask_address=Address
ask_address-status=Ask for address
ask_address-help=
    # Address

    Ask a new caller for a postal address, and let them change it later with
    the W command. Leave it off unless the board really needs the address,
    a mail-in subscription for instance.

ask_verification=Verification
ask_verification-status=Ask for verification
ask_verification-help=
    # Verification

    Ask a new caller for an answer only they would know, a mother's maiden name
    for instance. The sysop can ask for it again later to confirm that somebody
    calling for their account back really is that caller.

ask_bus_data_phone=Business Phone
ask_bus_data_phone-status=Ask for business data phone
ask_bus_data_phone-help=
    # Business Phone

    Ask a new caller for a business or data phone number, and let them change it
    later with the W command.

ask_home_phone=Home Phone
ask_home_phone-status=Ask for home phone
ask_home_phone-help=
    # Home Phone

    Ask a new caller for a home or voice phone number, and let them change it
    later with the W command.

ask_comment=Comment
ask_comment-status=Ask for comment
ask_comment-help=
    # Comment

    Ask a new caller for a line about themselves. It is kept in the user record
    and the sysop sees it in the user editor.

ask_clr_msg=Clear Message
ask_clr_msg-status=Ask for clear message
ask_clr_msg-help=
    # Clear Message

    Ask a new caller whether the screen should be cleared between messages.
    Callers on a slow or scrollback-keeping terminal usually say no.

ask_fse=Full Screen Editor
ask_fse-status=Ask for full screen editor
ask_fse-help=
    # Full Screen Editor

    Ask a new caller whether they want to write messages in the full screen
    editor instead of the line editor.

ask_xfer_protocol=Protocols
ask_xfer_protocol-status=Ask for transfer protocol
ask_xfer_protocol-help=
    # Protocols

    Ask a new caller which transfer protocol to use by default, taken from the
    protocol list. Leave it off to start everybody on the board default and let
    them pick one later with the T command.

ask_date_format=Date Format
ask_date_format-status=Ask for date format
ask_date_format-help=
    # Date Format

    Ask a new caller which date format they want to see, chosen from the formats
    the board offers. Without it every caller starts on the board default.

ask_alias=Alias
ask_alias-status=Ask for alias
ask_alias-help=
    # Alias

    Ask a new caller for a handle to appear under. An alias is only used in
    conferences that allow aliases, and whether it can be changed afterwards
    is decided by 'Allow Alias Change'.

ask_gender=Gender
ask_gender-status=Ask for Gender
ask_gender-help=
    # Gender

    Ask a new caller for their gender. It is kept in the user record and can be
    read from PPE programs.

ask_birthdate=Birthdate
ask_birthdate-status=Ask for birthdate
ask_birthdate-help=
    # Birthdate

    Ask a new caller for their date of birth. It is kept in the user record and
    is what an age check in a PPE or a birthday greeting can read.

ask_email=Email
ask_email-status=Ask for email
ask_email-help=
    # Email

    Ask a new caller for an e-mail address, and let them change it later with
    the W command.

ask_web_address=Web Address
ask_web_address-status=Ask for web address
ask_web_address-help=
    # Web Address

    Ask a new caller for the address of their home page, and let them change it
    later with the W command.

ask_use_short_descr=Short Description
ask_use_short_descr-status=Ask for short description
ask_use_short_descr-help=
    # Short Description

    Ask a new caller whether file listings should show only the first line of
    each description. It keeps a listing short on a small screen; the caller can
    change it later with the W command.

subscription_information_title=Subscription Information

subscription_is_enabled=Enable Subscription Mode
subscription_is_enabled-status=Enables account expiration support.
subscription_is_enabled-help=
    # Enable Subscription Mode

    Whether the board looks at the expiration date in each user record at login.
    While it is off an expiration date is ignored, however old it is. While it is
    on, a caller past their date is put on the expired security level.

subscription_length=Default Subscription Length in Days
subscription_length-status=Number of days before account expiration.
subscription_length-help=
    # Default Subscription Length in Days

    How many days a new caller's subscription runs, counted from the day they
    register. 365 gives a year; 0 leaves the account without an expiration date,
    so it never expires.

default_expired_level=Default 'Expired' Security Level
default_expired_level-status=Security level for expired accounts.
default_expired_level-help=
    # Default 'Expired' Security Level

    The security level a new caller falls back to once their subscription runs
    out. It starts out the same as the new user level, so set it lower to leave
    an expired caller with less than a paying one, or to 0 to lock them out.

warning_days=Warning Days Prior to Expiration
warning_days-status=Displays WARNING file to the caller prior to expiration.
warning_days-help=
    # Warning Days Prior to Expiration

    How many days before the expiration date the WARNING file is shown at login,
    so a caller has time to renew. 0 turns the warning off.

sysop_information_title=Sysop Information

sysop_name=Sysop's Name
sysop_name-status=When NOT using the real name.
sysop_name-help=
    # Sysop Name

    Enter the first name of the sysop.
    
    NOTE: Do NOT use your full name.
    This is just the sysop's first name.
    Your FULL NAME should be entered in record #1 of the USERS file via `icbsm`.

local_password=Local Password
local_password-status=Call waiting screen password.
local_password-help=
    # Local Password

    Enter the password that the sysop will enter at the LOCAL station
    to get into Icy Board (at the call waiting screen).

require_password_to_exit=Require Password to Exit
require_password_to_exit-status=IcyBoard requires pw to exit the call waiting screen.
require_password_to_exit-help=
    # Require Password to Exit

    If this is set to YES, the sysop will be required to enter the
    local password to exit the call waiting screen.

sys_info_external_editor=External Editor
sys_info_external_editor-status=External editor for sysop messages.
sys_info_external_editor-help=
    # External Editor

    Enter the name of the external editor that the sysop will use
    to edit general text files in `icbsetup`.

sys_info_graphics_editor=Graphics Editor
sys_info_graphics_editor-status=Editor for ANSI and graphics files.
sys_info_graphics_editor-help=
    # Graphics Editor

    Enter the name of the editor used for ANSI and graphics files.

sys_info_theme=Color Theme
sys_info_theme-status=Color Theme
sys_info_theme-help=
    # Color Theme

    Enter the color theme that the `icbsetup` is using.

use_real_name=Use Real Name
use_real_name-status=Use the real name of the sysop.
use_real_name-help=
    # Use Real Name

    If you answer 'N' to this question then, when leaving messages
    the system will record the message as having been left by the
    SYSOP.
    
    Answering 'Y' will cause it to use the sysop name that is found
    in record #1 of the users file.

sec_level_menu_title=Security Levels
sec_level_menu_sysop_funcs=Sysop Functions
sec_level_menu_sysop_commands=Sysop Commands
sec_level_menu_user_commands=User Commands

sysop_commands_title=Sysop Commands

sysop_sec_level=Sysop Level
sysop_sec_level-status=For Sysop Menu and F1-Temp-Sysop Upgrade
sysop_sec_level-help=
    # Sysop Level

    The level from which a caller counts as a sysop. They see the sysop menu
    instead of the user menu, and this is the level handed out by a temporary
    upgrade or by the conference sysop flag. It does not by itself grant the
    individual sysop commands below, those keep their own levels.

sysop_sec_read_all_comments=Level Needed to Read All Comments
sysop_sec_read_all_comments-status=Level Needed to Read All Comments
sysop_sec_read_all_comments-help=
    # Level Needed to Read All Comments

    Comments left with the C command are the most private mail on the board,
    so whoever may read them may read every other message as well.

sysop_sec_read_all_mail=Level Needed to Read All Mail Except Comments
sysop_sec_read_all_mail-status=Level Needed to Read All Mail Except Comments
sysop_sec_read_all_mail-help=
    # Level Needed to Read All Mail

    Reading private mail that is neither from nor to the caller. Comments to the
    sysop stay behind the level above.

sysop_sec_copy_move_messages=Level Needed to Copy or Move Messages Between Areas
sysop_sec_copy_move_messages-status=Level Needed to Copy or Move Messages Between Areas
sysop_sec_copy_move_messages-help=
    # Level Needed to Copy or Move Messages

    Copying or moving a message into another conference from the end of message
    prompt.

sysop_sec_enter_color_codes_in_messages=Level Needed to Enter @-Variables in Message Base
sysop_sec_enter_color_codes_in_messages-status=Level Needed to Enter @-Variables in Message Base
sysop_sec_enter_color_codes_in_messages-help=
    # Level Needed to Enter @-Variables in Messages

    Writing @ macros such as @USER@ or @MORE@ into a message, which are expanded
    when the message is read. @X colour codes are open to everybody.

sysop_sec_edit_any_message=Level Needed to Edit Any Message in the Message Base
sysop_sec_edit_any_message-status=Level Needed to Edit Any Message in the Message Base
sysop_sec_edit_any_message-help=
    # Level Needed to Edit Any Message

    Editing any message the caller can read, not only their own. Keep it above
    the user level for editing one's own messages: whoever has it can make
    somebody else appear to have written something.

sysop_sec_not_update_msg_read=Level Needed to NOT Update Msg Read Status
sysop_sec_not_update_msg_read-status=R O cmd
sysop_sec_not_update_msg_read-help=
    # Level Needed to NOT Update Msg Read Status

    Reading with R O, which leaves the last read pointer where it was. A caller
    who has it can read mail without the board recording that they did.

sysop_sec_use_broadcast_command=Level Needed to Use the BROADCAST Command
sysop_sec_use_broadcast_command-status=BR command
sysop_sec_use_broadcast_command-help=
    # Level Needed to Use the BROADCAST Command

    Sending a one line message with BR to a caller on another node, or to every
    node at once.

sysop_sec_view_private_uploads=Level Needed to View the Private Upload Directory
sysop_sec_view_private_uploads-status=Level Needed to View the Private Upload Directory
sysop_sec_view_private_uploads-help=
    # Level Needed to View the Private Upload Directory

    Listing the private upload directory of the current conference, where new
    uploads wait until they are moved into a public directory.

sysop_sec_enter_generic_messages=Level Needed to Enter Generic Messages
sysop_sec_enter_generic_messages-status=Messages to @USER@
sysop_sec_enter_generic_messages-help=
    # Level Needed to Enter Generic Messages

    Addressing a message to @USER@ or to a security range, so that one message
    reaches many callers and looks personal to each of them.

sysop_sec_edit_message_headers=Level Needed to Edit Message Headers
sysop_sec_edit_message_headers-status=Level Needed to Edit Message Headers
sysop_sec_edit_message_headers-help=
    # Level Needed to Edit Message Headers

    Changing the header of a message: who it is from, who it is addressed to and
    how it is protected.

sysop_sec_protect_unprotect_messages=Level Needed to Protect/Unprotect a Message
sysop_sec_protect_unprotect_messages-status=Level Needed to Protect/Unprotect a Message
sysop_sec_protect_unprotect_messages-help=
    # Level Needed to Protect/Unprotect a Message

    Turning a message private or public again at the end of message prompt.

sysop_sec_overwrite_files_on_uploads=Level Needed to Overwrite Files on Uploads
sysop_sec_overwrite_files_on_uploads-status=Level Needed to Overwrite Files on Uploads
sysop_sec_overwrite_files_on_uploads-help=
    # Level Needed to Overwrite Files on Uploads

    Uploading a file the board already has: the caller may replace the old file,
    keep both, or abandon the upload instead of simply being refused.

sysop_sec_set_pack_out_date_on_messages=Level Needed to Set the Pack-Out Date on Messages
sysop_sec_set_pack_out_date_on_messages-status=Level Needed to Set the Pack-Out Date on Messages
sysop_sec_set_pack_out_date_on_messages-help=
    # Level Needed to Set the Pack-Out Date

    Giving a message a date on which it is thrown away by itself, which suits an
    announcement that stops being true on a known day.

sysop_sec_see_all_return_receipts=Level Needed to See All Return Receipt Messages
sysop_sec_see_all_return_receipts-status=Level Needed to See All Return Receipt Messages
sysop_sec_see_all_return_receipts-help=
    # Level Needed to See All Return Receipts

    A return receipt is normally shown only to the caller who asked for one.
    This level lets somebody see the receipts that belong to others.

sysop_functions_title=Sysop Functions

sysop_sec_1_view_caller_log=(1) View/Print Caller Log
sysop_sec_1_view_caller_log-status=View/Print Caller Log
sysop_sec_1_view_caller_log-help=
    # (1) View Caller Log

    Reading the caller log, which records who called and what they did.
    Sysop levels are usually 100 or higher.

sysop_sec_2_view_usr_list=(2) View/Print User List
sysop_sec_2_view_usr_list-status=View/Print User List
sysop_sec_2_view_usr_list-help=
    # (2) View User List

    Listing the user file with the sysop command, which shows more than the
    caller-visible user search.

sysop_sec_3_pack_renumber_msg=(3) Pack Renumber Messages
sysop_sec_3_pack_renumber_msg-status=Pack Renumber Messages
sysop_sec_3_pack_renumber_msg-help=
    # (3) Pack/Renumber Messages

    Packing and renumbering a message base, which drops killed messages and
    rewrites the numbering. It rewrites the base, so keep it high.

sysop_sec_4_recover_deleted_msg=(4) Recover Killed Message
sysop_sec_4_recover_deleted_msg-status=Recover Killed Message
sysop_sec_4_recover_deleted_msg-help=
    # (4) Recover Deleted Message

    Bringing a killed message back, as long as the base has not been packed
    since it was killed.

sysop_sec_5_list_message_hdr=(5) List Message Headers
sysop_sec_5_list_message_hdr-status=List Message Headers
sysop_sec_5_list_message_hdr-help=
    # (5) List Message Headers

    Listing message headers only, which is the quick way to look over a base
    without reading the messages themselves.

sysop_sec_6_view_any_file=(6) View Any File
sysop_sec_6_view_any_file-status=View Any File
sysop_sec_6_view_any_file-help=
    # (6) View Any File

    Viewing any file on the system, wherever it is and whether or not it sits in
    a file directory the caller may list.

sysop_sec_7_user_maint=(7) User Maintenance
sysop_sec_7_user_maint-status=User Maintenance
sysop_sec_7_user_maint-help=
    # (7) User Maintenance

    Editing user records from the board: security level, flags, expiration date
    and the rest of the record.

sysop_sec_8_pack_usr_file=(8) Pack User File
sysop_sec_8_pack_usr_file-status=Pack User File
sysop_sec_8_pack_usr_file-help=
    # (8) Pack User File

    Packing the user file, which removes the records that match the criteria
    given and rewrites the file.

sysop_sec_9_exit_to_dos=(9) Exit to Shell remote
sysop_sec_9_exit_to_dos-status=Exit to Shell remote
sysop_sec_9_exit_to_dos-help=
    # (9) Exit to the Shell

    In PCBoard this was the level needed to drop the board to DOS from remote.

sysop_sec_10_shelled_dos_func=(10) Run PPE
sysop_sec_10_shelled_dos_func-status=Security required to run a PPE from the command prompt
sysop_sec_10_shelled_dos_func-help=PCBoard used this level for command 10 and its DOS shell. IcyBoard has no DOS shell; the level protects the PPE command instead.

sysop_sec_11_view_other_nodes=(11) View Other Nodes
sysop_sec_11_view_other_nodes-status=View Other Nodes
sysop_sec_11_view_other_nodes-help=
    # (11) View Other Nodes

    Seeing who is online on the other nodes.

sysop_sec_12_logoff_alt_node=(12) Logoff Alternate Node
sysop_sec_12_logoff_alt_node-status=Logoff Alternate Node
sysop_sec_12_logoff_alt_node-help=
    # (12) Log Off Alternate Node

    Logging off a caller who is online on another node.

sysop_sec_13_view_alt_node_callers=(13) View Alt Node Callers
sysop_sec_13_view_alt_node_callers-status=View Alt Node Callers
sysop_sec_13_view_alt_node_callers-help=
    # (13) View Alternate Node Callers

    Reading the caller log of another node, not only of this one.

sysop_sec_14_drop_alt_node_to_dos=(14) Drop Alt Node to DOS
sysop_sec_14_drop_alt_node_to_dos-status=Drop Alt Node to DOS
sysop_sec_14_drop_alt_node_to_dos-help=
    # (14) Drop Alternate Node to the Shell

    In PCBoard this was the level needed to force another node out to DOS.

user_commands_title=User Commands

user_sec_cmd_a=A) Abandon Conference
user_sec_cmd_a-status=Level required to leave a conference
user_sec_cmd_a-help=
    # A) Abandon Conference

    Leaving the current conference and returning to the main board.
    A caller who was auto-joined into a conference and cannot abandon it is
    stuck there, so keep this within reach of everybody.

user_sec_cmd_b=B) Bulletin Listings
user_sec_cmd_b-status=Level required to read bulletins
user_sec_cmd_b-help=
    # B) Bulletin Listings

    Listing and reading the bulletins of the current conference.

user_sec_cmd_c=C) Comment to Sysop
user_sec_cmd_c-status=Level required to comment to the sysop
user_sec_cmd_c-help=
    # C) Comment to Sysop

    Leaving a comment for the sysop. It is an ordinary message, but addressed to
    the sysop and protected by the level for reading all comments.

user_sec_cmd_d=D) Download a File
user_sec_cmd_d-status=Level required to download files
user_sec_cmd_d-help=
    # D) Download a File

    Downloading a file and flagging files for download. More than one file at a
    time also needs the batch transfer level, and the file directory itself can
    require a level of its own.

user_sec_cmd_e=E) Enter a Message
user_sec_cmd_e-status=Level required to write messages
user_sec_cmd_e-help=
    # E) Enter a Message

    Writing a message. A conference can demand a higher level of its own, and a
    read-only conference refuses messages whatever this says.

user_sec_cmd_f=F) File Directory
user_sec_cmd_f-status=Level required to list file directories
user_sec_cmd_f-help=
    # F) File Directory

    Listing the file directories of the current conference. A single directory
    can still be closed off by its own list security.

user_sec_cmd_h=H) Help Functions
user_sec_cmd_h-status=Level required to read help files
user_sec_cmd_h-help=
    # H) Help Functions

    Reading the help files. Keep it low enough that a brand new caller can read
    the help before they have earned anything else.

user_sec_cmd_i=I) Initial Welcome
user_sec_cmd_i-status=Level required to see the welcome screen again
user_sec_cmd_i-help=
    # I) Initial Welcome

    Showing the welcome screen again after login.

user_sec_cmd_j=J) Join a Conference
user_sec_cmd_j-status=Level required to join conferences
user_sec_cmd_j-help=
    # J) Join a Conference

    Joining another conference. A private conference additionally requires the
    caller to be registered in it, and a conference may demand its own level.

user_sec_cmd_k=K) Kill a Message
user_sec_cmd_k-status=Level required to kill messages
user_sec_cmd_k-help=
    # K) Kill a Message

    Killing a message. A message that the caller cannot read cannot be killed
    either, and callers may only kill their own mail.

user_sec_cmd_l=L) Locate File Name
user_sec_cmd_l-status=Level required to search for file names
user_sec_cmd_l-help=
    # L) Locate File Name

    Searching the file listings for a name or a wildcard, across the directories
    the caller may list.

user_sec_cmd_m=M) Graphics Mode
user_sec_cmd_m-status=Level required to switch graphics mode
user_sec_cmd_m-help=
    # M) Graphics Mode

    Switching between plain text and graphics, which also covers the M CTTY and
    M ANSI forms of the command.

user_sec_cmd_n=N) New File Scan
user_sec_cmd_n-status=Level required to scan for new files
user_sec_cmd_n-help=
    # N) New File Scan

    Scanning the file directories for everything uploaded since the caller last
    looked.

user_sec_cmd_o=O) Operator Page
user_sec_cmd_o-status=Level required to page the sysop
user_sec_cmd_o-help=
    # O) Operator Page

    Paging the sysop for a chat. The page only rings while the page bell is on
    and the call falls inside the sysop's hours.

user_sec_cmd_p=P) Page Length
user_sec_cmd_p-status=Level required to set the page length
user_sec_cmd_p-help=
    # P) Page Length

    Setting how many lines are printed before the board pauses.

user_sec_cmd_q=Q) Quick Message Scan
user_sec_cmd_q-status=Level required to scan message headers
user_sec_cmd_q-help=
    # Q) Quick Message Scan

    Scanning message headers without reading the messages. It usually carries
    the same level as reading messages.

user_sec_cmd_r=R) Read Messages
user_sec_cmd_r-status=Level required to read messages
user_sec_cmd_r-help=
    # R) Read Messages

    Reading messages. Private mail that is neither from nor to the caller stays
    behind the sysop level for reading all mail.

user_sec_cmd_s=S) Surveys
user_sec_cmd_s-status=Level required to answer surveys
user_sec_cmd_s-help=
    # S) Surveys

    Answering a survey. Each survey can also carry a security level of its own.

user_sec_cmd_t=T) Transfer Protocol
user_sec_cmd_t-status=Level required to change the transfer protocol
user_sec_cmd_t-help=
    # T) Transfer Protocol

    Choosing the default transfer protocol from the protocol list.

user_sec_cmd_u=U) Upload a File
user_sec_cmd_u-status=Level required to upload files
user_sec_cmd_u-help=
    # U) Upload a File

    Uploading a file. More than one file at a time also needs the batch transfer
    level, and uploads land in the upload directory of the conference.

user_sec_cmd_v=V) View Settings
user_sec_cmd_v-status=Level required to view own settings
user_sec_cmd_v-help=
    # V) View Settings

    Showing the caller their own record: security, time used, transfer counts
    and the settings they chose.

user_sec_cmd_w=W) Write User Info
user_sec_cmd_w-status=Level required to change own user information
user_sec_cmd_w-help=
    # W) Write User Info

    Changing their own record: password, location, phone numbers and the
    preferences the new user questions asked for.

user_sec_cmd_x=X) Expert Mode Toggle
user_sec_cmd_x-status=Level required to toggle expert mode
user_sec_cmd_x-help=
    # X) Expert Mode Toggle

    Switching between the short expert prompts and the full menus.

user_sec_cmd_y=Y) Your Personal Mail
user_sec_cmd_y-status=Level required to scan for own mail
user_sec_cmd_y-help=
    # Y) Your Personal Mail

    Scanning for mail addressed to the caller. It usually carries the same level
    as reading messages.

user_sec_cmd_z=Z) Zippy DIR Scan
user_sec_cmd_z-status=Level required to search file descriptions
user_sec_cmd_z-help=
    # Z) Zippy DIR Scan

    Searching the text of the file descriptions, which finds a file by what it
    does rather than by its name.

user_sec_cmd_chat=Group CHAT
user_sec_cmd_chat-status=Level required to join group chat
user_sec_cmd_chat-help=
    # Group CHAT

    Joining the group chat between nodes, and with it the commands that make a
    caller available or unavailable for chat.

user_sec_cmd_open_door=OPEN a DOOR
user_sec_cmd_open_door-status=Level required to run doors
user_sec_cmd_open_door-help=
    # OPEN a DOOR

    Running a door program. A single door can require a higher level or a
    password of its own.

user_sec_cmd_test_file=TEST a File
user_sec_cmd_test_file-status=Level required to test files
user_sec_cmd_test_file-help=
    # TEST a File

    Testing whether an archive on the board is intact before spending download
    time on it.

user_sec_cmd_show_user_list=USER Search/Display
user_sec_cmd_show_user_list-status=Level required to search the user list
user_sec_cmd_show_user_list-help=
    # USER Search/Display

    Listing or searching the callers registered in the current conference.
    A conference can forbid this outright with its own setting.

user_sec_cmd_who=WHO is on Another Node
user_sec_cmd_who-status=Level required to see other nodes
user_sec_cmd_who-help=
    # WHO is on Another Node

    Showing who is connected on the other nodes. It has nothing to show on a
    board that runs a single node.

user_sec_batch_file_transfer=Level Required for BATCH File Transfers
user_sec_batch_file_transfer-status=Level required for batch transfers
user_sec_batch_file_transfer-help=
    # Level Required for BATCH File Transfers

    Transferring more than one file per turn, upwards and downwards. The caller
    still needs the plain upload or download level as well.

user_sec_edit_own_messages=Level Required to EDIT Your Own Messages
user_sec_edit_own_messages-status=Level required to edit own messages
user_sec_edit_own_messages-help=
    # Level Required to EDIT Your Own Messages

    Editing a message the caller wrote themselves after it was saved, which
    repairs a typo or a message cut short by a lost connection.

configuration_options_title=Configuration Options
configuration_options_messages=Messages
external_editor_title = External Message Editor
external_editor_mode = Editor
external_editor_mode-status = Select the full-screen message editor
external_editor_mode-help = Internal preserves the built-in editor. Program runs an executable, Script runs a shell script, DOS runs a DOS editor, and PPE runs a compiled PPL editor. The user's line/full-screen preference still applies.
external_editor_mode_internal = Internal
external_editor_mode_program = Program
external_editor_mode_script = Shell script
external_editor_mode_dos = DOS
external_editor_mode_ppe = PPE
external_editor_path = Program or DOS directory
external_editor_path-status = Executable/script/PPE path, or DOS installation directory
external_editor_path-help = DOS uses a copy of this directory for each invocation. Configure the editor and a FOSSIL startup batch inside it first. Other modes use the specified file.
external_editor_arguments = Arguments / DOS command
external_editor_arguments-status = Arguments; DOS requires the complete command
external_editor_arguments-help = Supported placeholders: { "{work}" } exchange directory, { "{node}" } node, { "{baud}" } speed, { "{time}" } minutes. Quote arguments containing spaces. PPE receives the exchange directory as its first GETTOKEN argument.
external_editor_dropfile = User dropfile
external_editor_dropfile-status = User/session file for the external editor
external_editor_dropfile-help = MSGINF and MSGTMP are always generated. EXITINFO.BBS also supplies DORINFO1.DEF for RA editors. PPE does not need a user dropfile. RESULT.ED is an optional output file.
external_editor_timeout = Maximum runtime (seconds)
external_editor_timeout-status = Maximum editor runtime; limited by remaining session time
external_editor_timeout-help = A timeout or disconnect never sends the draft automatically. Set ICE Edit's Errorlevels option to Yes so abort and save can be distinguished.
external_editor_memory = DOS memory (MB)
external_editor_memory-status = Memory allocated to the DOS editor
external_editor_memory-help = Only used by DOS editors. Native DOS assets must first be prepared with icbsetup dos-image.
configuration_options_file_transfer=File Transfers
configuration_options_system_control=System Control
configuration_options_config_switches=Configuration Switches
configuration_options_limits=Limits
configuration_options_colors=Colors
configuration_options_func_keys=Function Keys
configuration_options_ppl_http=PPL HTTP
configuration_options_upload_processing=Upload Processing

upload_processing_title=Upload Processing
upload_processing_group_publication=Publication and quarantine
upload_processing_group_advertising=Advertisement removal and own file
upload_processing_group_zip=ZIP output
upload_processing_group_scanner=Virus scanner
upload_processing_group_limits=Resource and security limits
upload_processing_publish_policy=Publication policy
upload_processing_publish_policy-status=Choose when processed uploads become visible.
upload_processing_publish_policy-help=Immediate publishes uploads without this processing. After successful processing publishes files automatically. Manual SysOp approval keeps processed files in quarantine until approved.
upload_processing_policy_immediate=Immediate
upload_processing_policy_after_processing=After successful processing
upload_processing_policy_manual_approval=Manual SysOp approval
upload_processing_notify_sysop=Notify SysOp by mail
upload_processing_notify_sysop-status=Send a private local message for every accepted upload.
upload_processing_notify_sysop-help=The message names the file, uploader, processing status and description. Notification failures are logged but do not reject the upload.
upload_processing_remove_advertisements=Remove advertisements
upload_processing_remove_advertisements-status=Check ad members and description blocks using the selected rules; ZIP comments are independent.
upload_processing_remove_advertisements-help=
    One switch enables byte fingerprints, whole-member text rules and bounded advertising
    blocks in canonical description files. Text rules with report_only only report;
    auto_clean removes the complete matched member, while review requires inspection.
    Description cleanup is internally limited to 8 passes; any remaining matches then require review.
    ZIP comments follow only the independent archive comment mode.
    Comments in other archive formats are not exposed and are not transferred during ZIP conversion.
upload_processing_repack_zip=Repack as ZIP
upload_processing_repack_zip-status=Rewrite accepted archives as ZIP files.
upload_processing_repack_zip-help=Readable archive formats are converted to ZIP using the adjacent compression level. Comments from non-ZIP formats are not exposed and are not transferred during conversion.
upload_processing_file_rules=Ad file rules
upload_processing_file_rules-status=TOML rules for advertising members; empty disables this category.
upload_processing_file_rules-help=
    Select a TOML file with [[fingerprint]] and/or [[text_member_rule]] sections (default: upload_ad_files.toml).
    Leave empty to disable member removal. Relative paths start at the board root;
    spaces and semicolons are literal path characters. Remove advertisements must be enabled.
    Read, parse or selected-pattern errors require upload review, not silent skipping.
    Fingerprints still match hashes and sizes or filename patterns with raw keywords, and remove first.
    Text rules compare complete CP437/UTF-8 texts using literal/regex lines; their default action is report_only.
    Inspect new text rules in upload reports before selecting action = "auto_clean".
    Ambiguous text matches require review. A combined TOML file may be selected for both rule paths.
upload_processing_description_rules=Description ad rules
upload_processing_description_rules-status=TOML rules for description blocks; empty disables this category.
upload_processing_description_rules-help=
    Select a TOML file with [[description_rule]] sections (default: upload_ad_descriptions.toml).
    Leave empty to disable description cleanup. Relative paths start at the board root;
    spaces and semicolons are literal path characters. Remove advertisements must be enabled.
    Read, parse or selected-pattern errors require upload review, not silent skipping.
    Use regex lines or plain-text literal_lines. Test new rules with action = "report_only" before enabling "auto_clean".
    A combined TOML file may be selected for both paths; each uses only its own category.
upload_processing_comment_mode=ZIP comment mode
upload_processing_comment_mode-status=Preserve, remove or replace the ZIP comment independently of advertisement rules.
upload_processing_comment_mode-help=
    Preserve keeps the original ZIP comment bytes. Remove clears the comment.
    Replacement comment uses the following text field; empty text removes the comment.
    Stored replacement text is only used in that mode. Comment changes do not require unconditional ZIP recompression.
    Comments in other formats are not exposed. There is no comment rule file.
upload_processing_comment_preserve=Preserve
upload_processing_comment_remove=Remove
upload_processing_comment_replace=Replacement comment
upload_processing_quarantine=Quarantine directory
upload_processing_quarantine-status=Private staging directory for uploads awaiting processing or approval.
upload_processing_quarantine-help=Keep this directory outside every public file area.
upload_processing_advertisement_file=Own advertisement file
upload_processing_advertisement_file-status=One static file or trusted PPE generator; leave empty to disable insertion.
upload_processing_advertisement_file-help=
    Leave empty to disable insertion. A normal path adds one static file under its basename.
    Spaces and semicolons are literal parts of this single path, not list separators.
    A .ppe extension (case insensitive) runs a generator that may create zero or one file
    in the supplied temporary output directory (parameter 1). Parameter 2 is the original
    archive basename. Read these arguments with GETTOKEN; they are supplied literally.
    No unpack directory is available, and there is no logged-in caller context.
    Only use trusted SysOp PPE programs: execution is not sandboxed.
    Generator runtime is limited to 30 seconds; output size is limited to the smaller
    of max_member_size and 16 MiB. Existing members with the output basename require review.
    Description files (FILE_ID.DIZ, FILE_ID.ANS, FILE_ID.PCB, DESC.SDI) cannot be added or replaced.
    The configured virus scanner runs after insertion and archive processing.
upload_processing_replacement_comment=Replacement ZIP comment
upload_processing_replacement_comment-status=Board text used only in Replacement comment mode.
upload_processing_replacement_comment-help=In Replacement comment mode this text completely replaces the ZIP comment; empty text clears it. Other modes retain the stored text but do not use it.
upload_processing_compression=ZIP compression level
upload_processing_compression-status=Deflate compression level from 0 through 9.
upload_processing_compression-help=Higher values can reduce size but require more CPU time.
upload_processing_max_members=Maximum archive members
upload_processing_max_members-status=Mark archives containing more entries than this limit for review.
upload_processing_max_members-help=Limits CPU and metadata work caused by archives with excessive entry counts.
upload_processing_max_member_size=Maximum member bytes
upload_processing_max_member_size-status=Largest permitted expanded size of one archive member.
upload_processing_max_member_size-help=The value is specified in bytes.
upload_processing_max_expanded_size=Maximum expanded bytes
upload_processing_max_expanded_size-status=Largest permitted combined expanded size of an archive.
upload_processing_max_expanded_size-help=The value is specified in bytes and protects against archive bombs.
upload_processing_max_ratio=Maximum compression ratio
upload_processing_max_ratio-status=Largest permitted expanded-to-compressed ratio.
upload_processing_max_ratio-help=Members exceeding this ratio are sent to review before extraction.
upload_processing_scanner_enabled=Enable virus scanner
upload_processing_scanner_enabled-status=Run an external scanner after archive processing.
upload_processing_scanner_enabled-help=The executable is started directly without a command shell.
upload_processing_scanner_executable=Scanner executable
upload_processing_scanner_executable-status=Executable name or absolute path, for example clamscan.
upload_processing_scanner_executable-help=PATH lookup is used for a bare command name.
upload_processing_scanner_arguments=Scanner arguments
upload_processing_scanner_arguments-status=Semicolon-separated process arguments containing one standalone { "{file}" }.
upload_processing_scanner_arguments-help=No shell expansion occurs. The exact { "{file}" } argument is replaced with the quarantined path.
upload_processing_scanner_arguments-invalid=Scanner arguments must contain exactly one standalone { "{file}" } argument.
upload_processing_scanner_timeout=Scanner timeout seconds
upload_processing_scanner_timeout-status=Maximum runtime allowed for one scanner process.
upload_processing_scanner_timeout-help=A timeout is treated as a technical failure and requires review.
upload_processing_scanner_clean_code=Scanner clean exit code
upload_processing_scanner_clean_code-status=Exit code returned when no malware was found.
upload_processing_scanner_clean_code-help=ClamAV uses exit code 0 for a clean file.
upload_processing_scanner_infected_code=Scanner infected exit code
upload_processing_scanner_infected_code-status=Exit code returned when malware was found.
upload_processing_scanner_infected_code-help=ClamAV uses exit code 1 for an infected file. Other codes are technical failures.

ppl_http_title=PPL HTTP Policy
ppl_http_policy=Destination policy
ppl_http_policy-status=Choose which outbound destinations PPL programs may contact.
ppl_http_policy-help=
    # Destination policy

    Public is the default: PPEs may use HTTP and HTTPS hosts whose resolved addresses
    are all publicly routable. Allowlist restricts access to the exact origins
    below. Disabled rejects every PPL HTTP request. Every redirect is checked.
ppl_http_policy_disabled=Disabled
ppl_http_policy_allowlist=Exact origin allowlist
ppl_http_policy_public=Public destinations (default)

ppl_http_allowed_origins=Allowed origins
ppl_http_allowed_origins-status=Comma-separated origins used by allowlist mode.
ppl_http_allowed_origins-help=
    # Allowed origins

    Exact origins separated by commas, for example
    https://api.example.com, https://files.example.com:8443

    Scheme, host and port must all match. Paths do not belong here. An
    allowlisted origin may deliberately resolve to a private service.

ppl_http_allow_http=Allow plain HTTP
ppl_http_allow_http-status=Permit unencrypted http:// destinations (enabled by default).
ppl_http_allow_http-help=
    # Allow plain HTTP

    Off permits HTTPS only. Turn this on only for origins that cannot use TLS;
    request headers and bodies sent over HTTP can be read or changed in transit.

ppl_http_max_response_bytes=Maximum response bytes
ppl_http_max_response_bytes-status=Largest response body a PPL request may receive.
ppl_http_max_response_bytes-help=
    # Maximum response bytes

    The transfer stops when the decoded response body crosses this limit.
    Downloads keep their previous destination file when that happens.

ppl_http_max_request_bytes=Maximum request bytes
ppl_http_max_request_bytes-status=Largest POST body a PPL request may send.
ppl_http_max_request_bytes-help=
    # Maximum request bytes

    Requests larger than this limit are rejected before a connection is made.

ppl_http_max_headers=Maximum headers
ppl_http_max_headers-status=Maximum number of request or response headers.
ppl_http_max_headers-help=
    # Maximum headers

    Applies to both headers supplied by a PPL program and headers returned by a
    server.

ppl_http_max_header_bytes=Maximum header bytes
ppl_http_max_header_bytes-status=Combined byte limit for request or response headers.
ppl_http_max_header_bytes-help=
    # Maximum header bytes

    Applies independently to each request and response header block.

ppl_http_connect_timeout=Connect timeout seconds
ppl_http_connect_timeout-status=Maximum time allowed to establish one connection.
ppl_http_connect_timeout-help=
    # Connect timeout

    Bounds one connection attempt. The total request timeout still covers DNS,
    queueing, redirects and the response body.

ppl_http_request_timeout=Total timeout seconds
ppl_http_request_timeout-status=Total deadline for one PPL HTTP operation.
ppl_http_request_timeout-help=
    # Total request timeout

    Includes waiting for concurrency capacity, DNS, every redirect, connection
    setup and the complete response body.

ppl_http_max_redirects=Maximum redirects
ppl_http_max_redirects-status=Maximum redirect hops followed by one request.
ppl_http_max_redirects-help=
    # Maximum redirects

    Zero rejects redirects. Each permitted hop must pass the destination policy.

ppl_http_max_concurrent=Board concurrent requests
ppl_http_max_concurrent-status=Maximum PPL HTTP operations across the whole board.
ppl_http_max_concurrent-help=
    # Board concurrent requests

    Requests beyond this number wait within their total timeout.

ppl_http_max_concurrent_node=Node concurrent requests
ppl_http_max_concurrent_node-status=Maximum PPL HTTP operations from one node.
ppl_http_max_concurrent_node-help=
    # Node concurrent requests

    Prevents one caller or PPE from consuming all of the board-wide capacity.

system_control_title=System Control

disable_ns_logon=Disable NS Logon Feature
disable_ns_logon-status=Allow to skip reading the WELCOME file.
disable_ns_logon-help=
    # Disable NS Logon Feature

    A caller can normally answer the graphics question with a ;Q to skip the
    welcome screen, and add ;NS to skip the news as well. Turn this on to take
    the non-stop shortcut away, so everybody sees the news at least once.

is_multi_lingual=Multi-Lingual Operation
is_multi_lingual-status=Enable Multi-Lingual Operation
is_multi_lingual-help=
    # Multi-Lingual Operation

    Offers the caller a choice of language at login, so prompts and display files
    are taken from the language they picked.

allow_alias_change=Allow Alias Change after Chosen
allow_alias_change-status=Preventing that avoids problems when leaving messages.
allow_alias_change-help=
    # Allow Alias Change after Chosen

    Whether a caller may change their alias once they have one. Leaving it off
    keeps somebody from appearing under a new name every few days, which is what
    makes an alias worth anything to the other callers.

is_closed_board=Run System as a Closed Board
is_closed_board-status=Disallow new users on the board.
is_closed_board-help=
    # Run System as a Closed Board

    Stops the board from taking new callers. A new name is no longer turned into
    a user record, so only the callers already in the user file get in.

enforce_daily_time_limit=Enforce Daily Time Limit
enforce_daily_time_limit-status=Switch between session and daily time limits.
enforce_daily_time_limit-help=
    # Enforce Daily Time Limit

    Counts the minutes a caller already used today against their allowance, so
    calling back does not hand out the session limit again. With it off, each
    call starts with a full session.
enforce_transfer_limits=Enforce Transfer Limits
enforce_transfer_limits-status=Apply PWRD byte, file and ratio limits to downloads
enforce_transfer_limits-help=Off by default so imported boards do not begin refusing downloads until the limits have been reviewed.

allow_password_failure_comment=Allow Password Failure Comment
allow_password_failure_comment-status=On PW failures message to sysop can be entered.
allow_password_failure_comment-help=
    # Allow Password Failure Comment

    Lets a caller who has run out of password attempts leave a comment for the
    sysop instead of only being disconnected, which is how somebody who lost
    their password asks for it back.

password_storage_method=Password Storage Method
password_storage_method-status=Turn on/off plaintext storage
password_storage_method-help=
    # Password Storage Method

    How passwords are kept in the user file. Plain text is what PCBoard did and
    is readable by anybody who can read the file; bcrypt and Argon2 store a hash
    instead, so a stolen user file does not hand over the passwords.
    Existing passwords are converted as each caller logs in.
password_storage_method_plain_text=Plain text
password_storage_method_bcrypt=BCrypt hash
password_storage_method_argon2=Argon 2 hash

guard_logoff=Warning on Logoff Command
guard_logoff-status=Show Warning on 'g' command.
guard_logoff-help=
    # Warning on Logoff Command

    Asks the caller to confirm the G command before hanging up, which saves the
    caller who typed G by accident. BYE logs off without the question.

confirm_caller_name=Confirm the Caller Name
confirm_caller_name-status=Show the matched record and let the caller correct a typo
confirm_caller_name-help=Catches the mistyped name that would otherwise create a second account.

reread_sec_level_on_join=Re-read Security Levels on Join
reread_sec_level_on_join-status=Apply the level limits again when a conference changes the level
reread_sec_level_on_join-help=Conferences may raise or lower the security level of the caller.


max_msg_lines=Maximum Lines in the Message Editor
max_msg_lines-status=Maximum number of lines the user is able to edit in the message editor.
max_msg_lines-help=
    # Maximum Lines in the Message Editor

    How many lines a caller may write in one message, between 17 and 400.
    The limit also applies to messages that arrive in an uploaded mail packet.

disable_message_scan_prompt=Disable Message Scan Prompt
disable_message_scan_prompt-status=Scans for messages on sign on or switch conference.
disable_message_scan_prompt-help=
    # Disable Message Scan Prompt

    Stops the board from asking whether to scan for messages at login and when
    joining a conference that has not been scanned yet.

allow_esc_codes=Allow ESC Codes in Messages
allow_esc_codes-status=Allow @X-color codes in messages.
allow_esc_codes-help=
    # Allow ESC Codes in Messages

    Lets a caller put raw escape sequences into a message. @X colour codes are
    shorter and are allowed either way, and a caller reading in plain text sees
    the escape codes as rubbish, so most boards leave this off.

allow_carbon_copy=Allow Carbon-Copy Messages
allow_carbon_copy-status=Allows the SC command to send messages to multiple users.
allow_carbon_copy-help=
    # Allow Carbon-Copy Messages

    Lets a caller save one message to several recipients with the SC command.
    It is worth telling callers to use it for private mail only, a public
    message is read by everyone anyway.

validate_to_name=Valiadate TO: Name in Messages
validate_to_name-status=Validate the TO: name in messages.
validate_to_name-help=
    # Validate TO: Name in Messages

    Checks the name at the TO: prompt against the user file and lets the caller
    correct a typo instead of writing a message nobody will ever receive.
    Mail for an echoed conference is not checked this way.

default_quick_personal_scan=Default to (Q)uick on Personal Mail Scan
default_quick_personal_scan-status=Default to (Q)uick on Personal Mail Scan
default_quick_personal_scan-help=
    # Default to (Q)uick on Personal Mail Scan

    Makes the short header listing the default when a caller scans for their own
    mail, instead of reading the messages straight away.

default_scan_all_selected_confs_at_login=Default to Scan ALL Conferences at Login
default_scan_all_selected_confs_at_login-status=On first login scan current or all conferences.
default_scan_all_selected_confs_at_login-help=
    # Default to Scan ALL Conferences at Login

    Makes the login scan cover every conference the caller selected rather than
    just the current one. It goes well with the quick scan default.

prompt_to_read_mail=Prompt to Read Mail when Mail Waiting
prompt_to_read_mail-status=Prompt to read a new message addressed to the user.
prompt_to_read_mail-help=
    # Prompt to Read Mail when Mail Waiting

    After telling the caller which conferences hold new mail for them, ask
    whether to read it now instead of leaving them to find it.

force_comments_to_main=Force Comments to the Main Board
force_comments_to_main-status=Comments to the sysop are always entered in the main board
force_comments_to_main-help=Keeps comments from scattering over the conferences.

update_last_read_pointer=Reading Moves the Last Read Pointer
update_last_read_pointer-status=Reading a message moves the last read pointer along
update_last_read_pointer-help=Decides what the next new message scan will show.

keyboard_timeout=Keyboard Timeout (in min)
keyboard_timeout-status=0=disable
keyboard_timeout-help=
    # Keyboard Timeout

    How many minutes of silence from the caller end the call, which frees the
    node when somebody walks away. Three to five minutes suits most boards,
    0 turns it off and lets a caller sit until their time runs out.

max_number_upload_descr_lines=Max Number of Upload Description Lines
max_number_upload_descr_lines-status=0=disable
max_number_upload_descr_lines-help=
    # Max Number of Upload Description Lines

    How many lines a caller may write to describe an upload.

password_expire_days=Number Days Before FORCES Password Change
password_expire_days-status=0=disable
password_expire_days-help=
    # Number Days Before FORCED Password Change

    After this many days a caller has to choose a new password before they can
    carry on. 0 lets a password stand forever.

password_expire_warn_days=Number Days to Warn Prior to FORCED Change
password_expire_warn_days-status=0=disable
password_expire_warn_days-help=
    # Number Days to Warn Prior to FORCED Change

    How many days ahead of the forced change the caller is warned, so the new
    password does not have to be invented on the spot. 0 turns the warning off.

min_pwd_length=Minimum Password Length
min_pwd_length-status=Shortest password a caller may choose
min_pwd_length-help=
    # Minimum Password Length

    The shortest password the board accepts when a caller sets one. It is checked
    when a caller registers or changes their password, not against passwords that
    are already in the user file.


disallow_batch_uploads=Disallow BATCH Uploads
disallow_batch_uploads-status=Disallow BATCH uploads should be avoided.
disallow_batch_uploads-help=
    # Disallow BATCH Uploads

    Refuses uploads of more than one file per turn. It mainly helps against
    callers whose file names do not survive the transfer, and it does discourage
    uploading, so most boards leave batch uploads on.

promote_to_batch_transfers=Promote to Batch Transfer
promote_to_batch_transfers-status=Auto promote to batch when batch protocol is selected.
promote_to_batch_transfers-help=
    # Promote to Batch Transfer

    Turns a plain U or D into the batch form when the caller has a batch protocol
    selected, so they can name several files at once instead of one per command.


upload_credit_time=Upload Credit for Time
upload_credit_time-status=Default is 1.0 which means 'stop the clock'.
upload_credit_time-help=
    # Upload Credit for Time

    How much of the time spent uploading is given back. 1.0 stops the clock, so
    the caller has as much time left as before the upload; 2.5 pays back two and
    a half minutes for every minute spent uploading.

upload_credit_bytes=Upload Credit for Bytes
upload_credit_bytes-status=Default is 1.0 which means 'stop the clock'.
upload_credit_bytes-help=
    # Upload Credit for Bytes

    How much download allowance an uploaded byte earns. 1.0 gives a byte back for
    every byte uploaded, higher values reward uploading more. The credit counts
    against the daily download limit, so it is gone at the end of the day.

display_uploader=Include 'Uploaded By' in Desc.
display_uploader-status=Include 'Uploaded By' in Description.
display_uploader-help=
    # Include 'Uploaded By' in Desc.

    Adds a line naming the uploader to the description of every uploaded file,
    which makes it easy to see later who brought a file in.

strip_colors_in_descriptions=Strip Colors in Descriptions
strip_colors_in_descriptions-status=Drop the colors a FILE_ID.DIZ brings with it.
strip_colors_in_descriptions-help=A FILE_ID.DIZ carries whatever colors its author chose, and a reset in one of them puts the caller back to the terminal default rather than the color this board lists files in. Turn this on to keep a listing in the board's own colors. Spacing and line art are left alone either way.

verify_files_uploaded=Verify Files Uploaded
verify_files_uploaded-status=Verify files uploaded after upload.
verify_files_uploaded-help=
    # Verify Files Uploaded

    Checks an upload before it is offered to anybody, which is where PCBoard ran
    a virus scanner or an archive test.

disable_drive_size_check=Disable Drive Size Check
disable_drive_size_check-status=That disables the message as well.
disable_drive_size_check-help=
    # Disable Drive Size Check

    Stops the board from looking at the free space before an upload, and with it
    the message about the space left. Only worth turning on where the free space
    cannot be measured sensibly.

stop_uploads_free_space=Stop Uploads when Free Space is less than
stop_uploads_free_space-status=Minimum kb left on drive to allow uploads.
stop_uploads_free_space-help=
    # Stop Uploads when Free Space is less than

    Uploads are refused once the upload drive has less than this many kilobytes
    free, which keeps a full disk from taking the board down with it. 0 turns the
    limit off.

disable_registration_edits=Disable Registration Edits
disable_registration_edits-status=Disable logon prompt filtering
disable_registration_edits-help=
    # Disable Registration Edits

    Turns off the filtering of what a caller types at the login prompts. The
    filtering guards against line noise, so only turn it off where callers need
    to enter characters the filter would throw away.

disable_high_ascii_filter=Disable High-ASCII Filter
disable_high_ascii_filter-status=Disable filtering of high ASCII chars.
disable_high_ascii_filter-help=
    # Disable High-ASCII Filter

    Lets characters above plain ASCII through, which callers writing in a
    language with accents need. The filter otherwise drops them as line noise.

default_graphics_at_login=Default to Graphics At Login
default_graphics_at_login-status=Set default answer to 'Do you want graphics?' question
default_graphics_at_login-help=
    # Default to Graphics At Login

    Makes yes the default answer to the graphics question, so a caller who just
    presses return gets colour.

non_graphics=Use Non-Graphics Mode Only
non_graphics-status=Disables all graphics
non_graphics-help=
    # Use Non-Graphics Mode Only

    Runs the board in plain text for everybody and stops asking about graphics.
    Colour and block characters are never sent, which suits a board reached from
    terminals that cannot show them.

exclude_local_calls_stats=Exclude Local Logins from Stats
exclude_local_calls_stats-status=Disables counting local logins from stats
exclude_local_calls_stats-help=
    # Exclude Local Logins from Stats

    Keeps local logins, and the transfers and messages made in them, out of the
    statistics, so the sysop's own testing does not flatter the numbers.

display_news_behavior=Display NEWS Only if Changed
display_news_behavior-status=Y (Always New), N (Once per Day), A (Always), X (Never)
display_news_behavior-help=
    # Display NEWS Only if Changed

    When the news is shown at login:

    - Y shows it when the file is newer than the caller's last call
    - N shows it once a day
    - A shows it on every call
    - X never shows it


display_userinfo_at_login=Display User Info at Login
display_userinfo_at_login-status=Display (V)iew Stats on login.
display_userinfo_at_login-help=
    # Display User Info at Login

    Shows the caller their own statistics right after login, the same thing the
    V command prints: last call, number of calls and transfer counts.

force_intro_on_join=Force INTRO Display on Join
force_intro_on_join-status=Force INTRO display on join.
force_intro_on_join-help=
    # Force INTRO Display on Join

    A caller can normally skip the intro of a conference by stacking a Q onto the
    join command. This forces the intro to be shown, which is what a conference
    with rules in its intro needs.

scan_new_blt=Scan for New Bulletins
scan_new_blt-status=Scan for new blt on login.
scan_new_blt-help=
    # Scan for New Bulletins

    Looks for bulletins the caller has not seen yet at login and says so.
    Turning it off makes login quicker on a board with many bulletins, at the
    price of callers missing new ones.

capture_grp_chat_session=Capture GROUP CHAT Session to Disk
capture_grp_chat_session-status=CaptLogs GROUP CHAT session
capture_grp_chat_session-help=
    # Capture GROUP CHAT Session to Disk

    Writes what is typed in group chat to a file, so the sysop can read a session
    afterwards.

allow_handle_in_grpchat=Allow Handles in GROUP CHAT
allow_handle_in_grpchat-status=Allow handles in GROUP CHAT
allow_handle_in_grpchat-help=
    # Allow Handles in GROUP CHAT

    Lets a caller pick the name they appear under in group chat instead of using
    their first name.

call_log=Write a Caller Log
call_log-status=Record every logon in the caller log
call_log-help=The file is named under File Locations - System Files.

page_notification_command=Page Notification Command
page_notification_command-status=Shell command run once when a caller pages the Sysop
page_notification_command-help=
    # Page Notification Command

    Optional trusted shell command run once when a caller begins paging. Leave
    this empty to disable external notifications. The command receives the node
    number in ICB_PAGE_NODE and the caller name in ICB_PAGE_USER.

    For example, a Linux desktop may use:
    notify-send "Icy Board" "Sysop page from $ICB_PAGE_USER on node $ICB_PAGE_NODE"

log_caller_number=Log the Caller Number
log_caller_number-status=Write the caller number of the session to the caller log
log_caller_number-help=
    # Log the Caller Number

    Writes the running number of the call into the caller log, which is what ties
    a line in the log to one particular session.

log_connect_string=Log the Connection
log_connect_string-status=Write how the caller reached the board to the caller log
log_connect_string-help=
    # Log the Connection

    Writes down how the caller reached the board, so a complaint about a slow or
    broken session can be traced to the way they connected.

log_security_level=Log the Security Level
log_security_level-status=Write the security level of the caller to the caller log
log_security_level-help=
    # Log the Security Level

    Writes the caller's security level at login into the caller log. Remember it
    can change again when they join a conference.

# ICBSETUP -> Configuration Options > Colors
default_color=Default Color
default_color-status=Default color for text prompts.
default_color-help=
    # Default Color

    The colour the board returns to after a prompt or a display file has finished
    with a colour of its own. Everything that does not set its own colour is
    printed in this one.

msg_hdr_date=Header DATE Line
msg_hdr_date-status=Color for Message Header DATE Line
msg_hdr_date-help=
    # Header DATE Line

    Colour of the date line in the header shown above a message.

msg_hdr_to=Header TO Line
msg_hdr_to-status=Color for Message Header TO Line
msg_hdr_to-help=
    # Header TO Line

    Colour of the recipient line in the header shown above a message.


msg_hdr_from=Header FROM Line
msg_hdr_from-status=Color for Message Header FROM Line
msg_hdr_from-help=
    # Header FROM Line

    Colour of the sender line in the header shown above a message.

msg_hdr_subj=Header SUBJ Line
msg_hdr_subj-status=Color for Message Header SUBJ Line
msg_hdr_subj-help=
    # Header SUBJ Line

    Colour of the subject line in the header shown above a message.

msg_hdr_read=Header READ Line
msg_hdr_read-status=Color for Message Header READ Line
msg_hdr_read-help=
    # Header READ Line

    Colour of the line that says whether a message has been read.

msg_hdr_conf=Header CONF Line
msg_hdr_conf-status=Color for Message Header CONF Line
msg_hdr_conf-help=
    # Header CONF Line

    Colour of the conference line in the header shown above a message.


file_head=File HEAD Color
file_head-status=Color for File Header
file_head-help=
    # File HEAD Color

    Colour of the heading printed above a file listing.

file_name=File NAME Color
file_name-status=Color for File Name
file_name-help=
    # File NAME Color

    Colour of the file name column in a file listing.

file_size=File SIZE Color
file_size-status=Color for File Size
file_size-help=
    # File SIZE Color

    Colour of the size column in a file listing.

file_date=File DATE Color
file_date-status=Color for File Date
file_date-help=
    # File DATE Color

    Colour of the date column in a file listing.

file_description=File DESCR1 Color
file_description-status=Color for File first line of Description
file_description-help=
    # File DESCR1 Color

    Colour of the first line of a file description, the line that carries the
    short description in a listing.

file_duplicate=Duplicate File Color
file_duplicate-status=Color used when reporting duplicate files
file_duplicate-help=
    # Duplicate File Color

    Colour used for duplicate-file information in a directory listing.

file_text=File Text Color
file_text-status=Color for Text in Files
file_text-help=
    # File Text Color

    Colour of plain text printed between the entries of a file listing.

file_deleted=File Deleted Color
file_deleted-status=Color for 'Deleted' in Files
file_deleted-help=
    # File Deleted Color

    Colour of the word that marks an entry whose file is no longer on the board.

# ICBSETUP -> File Locations

file_locations_title=File Locations
file_locations_files_dirs=System Files & Directories
file_locations_config_files=Configuration Files
file_locations_display_files=Display Files
file_locations_surveys=New User/Logon/off Surveys

# ICBSETUP -> File Locations -> System Files & Directories

paths_conferences=Name/Loc of Conference Data
paths_conferences-status=Name/Loc of Conference Data
paths_conferences-help=
    # Name/Loc of Conference Data

    The file that lists the conferences of the board and everything configured
    for each of them. Without it the board has nothing but the main board.

paths_users_file=Name/Loc of User File
paths_users_file-status=Name/Loc of User File
paths_users_file-help=
    # Name/Loc of User File

    The file holding every user record: names, passwords, security levels,
    statistics and conference registrations. It is the one file a board must not
    lose, so it belongs in the backup.

paths_group_file=Name/Loc of Group File
paths_group_file-status=Name/Loc of Group File
paths_group_file-help=
    # Name/Loc of Group File

    The file that defines the groups callers can belong to. Groups are what
    security expressions test when access should not depend on a plain level.

paths_caller_log=Name/Loc of Caller Log
paths_caller_log-status=Name/Loc of Caller Log
paths_caller_log-help=
    # Name/Loc of Caller Log

    Where the board writes what happened on each call. It is the first place to
    look when a caller reports something odd.

paths_transfer_log=Name/Loc of Transfer Log
paths_transfer_log-status=Name/Location of the log every completed transfer is written to
paths_transfer_log-help=
    # Name/Loc of Transfer Log

    Where every completed upload and download is recorded, with the caller and
    the file. It answers who took what and when.

paths_statistic_file=Name/Loc of Statistics File
paths_statistic_file-status=Name/Loc of Statistics File
paths_statistic_file-help=
    # Name/Loc of Statistics File

    Where the running totals behind the call waiting screen are kept: calls,
    messages and transfers.

paths_icbtext=Location of ICBTEXT File
paths_icbtext-status=Name/Loc of ICBTEXT file
paths_icbtext-help=
    # Location of ICBTEXT File

    The file holding every prompt and message the board says to a caller.
    Edit it with mkicbtxt to reword the board or to translate it.

paths_tmp_files=Location of Temporary Work Files
paths_tmp_files-status=Location of Temporary Work Files
paths_tmp_files-help=
    # Location of Temporary Work Files

    The directory for files the board only needs while a caller is online, a
    mail packet being built for instance. It should be on a fast disk with room
    to spare.

paths_help_path=Location of Help Files
paths_help_path-status=Location of Help Files
paths_help_path-help=
    # Location of Help Files

    The directory holding the help files a caller reaches with the H command.
    Each file is named after the command it explains.

paths_security_file_path=Location of Login Security Files
paths_security_file_path-status=Location of Login Login Security Files
paths_security_file_path-help=
    # Location of Login Security Files

    The directory holding the screens shown when a caller is refused something
    on security grounds, so the board can explain rather than just say no.

paths_email_msg_base=Location of Email Message Base
paths_email_msg_base-status=Location of Email Message Base
paths_email_msg_base-help=
    # Location of Email Message Base

    The message base that carries private mail between callers, which is what
    the personal mail commands read and write.

paths_command_display_path=Location of Command Display Files
paths_command_display_path-status=Location of Command Display Files
paths_command_display_path-help=
    # Location of Command Display Files

    The directory holding the screens a command shows before it does its work.
    A file is found by the name of the command.

# ICBSETUP -> File Locations -> New User/Logon/off Surveys

paths_newask_survey=Name/Loc of New Reg Survey
paths_newask_survey-status=Name/Location of NEWASK Survey File
paths_newask_survey-help=
    # Name/Loc of New Reg Survey

    The questions a new caller is asked while registering, on top of the standard
    ones. This is where a board asks what it needs before handing out access.

paths_newask_answer=Name/Loc of New Reg Answers
paths_newask_answer-status=Name/Location of NEWASK Survey Answers
paths_newask_answer-help=
    # Name/Loc of New Reg Answers

    Where the answers to the registration questions are collected for the sysop
    to read.

paths_logon_survey=Name/Loc of Logon Survey
paths_logon_survey-status=Name/Location of Logon Survey File
paths_logon_survey-help=
    # Name/Loc of Logon Survey

    Questions put to a caller when they log in. Leave it empty unless the board
    really needs to ask something on every call.

paths_logon_answer=Name/Loc of Logon Answers
paths_logon_answer-status=Name/Location of Logon Survey Answers
paths_logon_answer-help=
    # Name/Loc of Logon Answers

    Where the answers to the logon questions are written.

paths_logoff_survey=Name/Loc of Logoff Survey
paths_logoff_survey-status=Name/Location of Logoff Survey File
paths_logoff_survey-help=
    # Name/Loc of Logoff Survey

    Questions put to a caller as they log off, which is where a board asks what
    somebody thought of the visit.

paths_logoff_answer=Name/Loc of Logoff Answers
paths_logoff_answer-status=Name/Location of Logoff Survey Answers
paths_logoff_answer-help=
    # Name/Loc of Logoff Answers

    Where the answers to the logoff questions are written.

# ICBSETUP -> File Locations -> Display Files

paths_welcome=Name/Loc of WELCOME File
paths_welcome-status=Name/Location of WELCOME File
paths_welcome-help=
    # Name/Loc of WELCOME File

    The first screen a caller sees after connecting, before they identify
    themselves. It is the board's front door.

paths_newuser=Name/Loc of NEWUSER File
paths_newuser-status=Name/Location of NEWUSER File
paths_newuser-help=
    # Name/Loc of NEWUSER File

    Shown to somebody the board does not know yet, before they are asked whether
    they want to register. This is where the rules and what registering gets
    them belong.

paths_closed=Name/Loc of CLOSED File
paths_closed-status=Name/Location of CLOSED File
paths_closed-help=
    # Name/Loc of CLOSED File

    Shown to a new caller while the board is closed, so they learn why they
    cannot register and how to ask for an account.

paths_expire_warning=Name/Loc of WARNING File
paths_expire_warning-status=Name/Location of WARNING File
paths_expire_warning-help=
    # Name/Loc of WARNING File

    Shown during the warning days before a subscription runs out, and the place
    to say how to renew.

paths_expired=Name/Loc of EXPIRED File
paths_expired-status=Name/Location of EXPIRED File
paths_expired-help=
    # Name/Loc of EXPIRED File

    Shown to a caller whose subscription has run out, once they have dropped to
    the expired security level.

paths_conf_join_menu=Name/Loc of Conference Join Menu
paths_conf_join_menu-status=Name/Location of Conference Join Menu File
paths_conf_join_menu-help=
    # Name/Loc of Conference Join Menu

    The list of conferences shown when a caller asks which ones there are.

paths_conf_chat_intro_file=Name/Loc of Group Chat Intro File
paths_conf_chat_intro_file-status=Name/Location of Group Chat Intro File
paths_conf_chat_intro_file-help=
    # Name/Loc of Group Chat Intro File

    Shown when a caller enters group chat, the place for the house rules and a
    reminder of how to leave again.

paths_conf_chat_menu=Name/Loc of Group Chat Menu
paths_conf_chat_menu-status=Name/Location of Group Chat Menu File
paths_conf_chat_menu-help=
    # Name/Loc of Group Chat Menu

    The list of commands available inside group chat.

paths_conf_chat_actions_menu=Name/Loc of Chat Actions Menu
paths_conf_chat_actions_menu-status=Name/Location of Chat Actions Menu File
paths_conf_chat_actions_menu-help=
    # Name/Loc of Chat Actions Menu

    The list of actions a caller can perform in group chat, the wave and grin
    kind of command.

paths_no_ansi=Name/Loc of NOANSI Warning
paths_no_ansi-status=Name/Location of NOANSI Warning File
paths_no_ansi-help=
    # Name/Loc of NOANSI Warning

    Shown to a caller whose terminal cannot do ANSI when they ask for something
    that needs it.

# ICBSETUP -> File Locations -> Configuration Files

paths_pwrd_sec_level_file=Name/Loc of PWRD/Security File
paths_pwrd_sec_level_file-status=Name/Location of PWRD/Security File
paths_pwrd_sec_level_file-help=
    # Name/Loc of PWRD/Security File

    Defines what each security level is worth: time per day, download allowance,
    ratios and the password for the level. It is where limits are set, rather
    than on each user record.

paths_trashcan_user=Name/Loc of User Trashcan File
paths_trashcan_user-status=Name/Location of User Trashcan File
paths_trashcan_user-help=
    # Name/Loc of User Trashcan File

    Names that may not be registered, one per line. It keeps callers from taking
    an offensive name, or one that pretends to be the sysop.

paths_trashcan_upload_files=Name/Loc of Upload File Trashcan
paths_trashcan_upload_files-status=Name/Location of Upload File Trashcan
paths_trashcan_upload_files-help=
    # Name/Loc of Upload File Trashcan

    File names that may not be uploaded, wildcards allowed. A caller offering a
    matching name is told the file is not wanted here.

paths_trashcan_passwords=Name/Loc of PWD Trashcan File
paths_trashcan_passwords-status=Name/Location of Password Trashcan File
paths_trashcan_passwords-help=
    # Name/Loc of PWD Trashcan File

    Passwords nobody may choose, one per line. This is where the obvious ones
    belong, so that a guessed password does not open an account.

paths_trashcan_email=Name/Loc of Email Trashcan File
paths_trashcan_email-status=Name/Location of Email Trashcan File
paths_trashcan_email-help=
    # Name/Loc of Email Trashcan File

    E-mail addresses the board refuses to accept from a caller.

paths_vip_users=Name/Loc of VIP Users File
paths_vip_users-status=Name/Location of VIP Users File
paths_vip_users-help=
    # Name/Loc of VIP Users File

    Names the sysop wants to be told about. When one of them logs in the board
    says so, so an important caller is not missed.

paths_protocol_data_file=Name/Loc of Protocol Data File
paths_protocol_data_file-status=Name/Location of Protocol Data File
paths_protocol_data_file-help=
    # Name/Loc of Protocol Data File

    The list of transfer protocols a caller can choose from. Press F2 on this
    line to edit it.

paths_language_file=Name/Loc of Multi-Lang. Data File
paths_language_file-status=Name/Location of Multi-Lang. Data File
paths_language_file-help=
    # Name/Loc of Multi-Lang. Data File

    The table of languages the board offers, each with the extension its display
    files and prompts carry.

paths_command_file=Name/Loc of CMD.LST File
paths_command_file-status=Name/Location of CMD.LST File
paths_command_file-help=
    # Name/Loc of CMD.LST File

    Commands of your own, added to the ones the board already knows. It is how a
    PPE or a door is given a name callers can type at the prompt.


connection_info_title=Connection Information
connection_info_telnet=Telnet
connection_info_ssh=SSH
connection_info_websockets=Websockets
connection_info_secure_websockets=Secure Websockets

connection_info_enabled=Enabled
connection_info_enabled-status=Whether callers may reach the board this way
connection_info_enabled-help=
    # Enabled

    Whether the board listens for this kind of connection at all. Turning off a
    service the board does not need is the cheapest way to close a door.

connection_info_port=Port
connection_info_port-status=TCP port callers connect to
connection_info_port-help=
    # Port

    The TCP port this service listens on. Telnet is normally 23 and SSH 22; a
    port below 1024 needs the board to be allowed to use it.

connection_info_address=Address
connection_info_address-status=Local address the service listens on
connection_info_address-help=
    # Address

    The local address the service binds to. Leave it at the address that covers
    every interface to accept calls from anywhere, or name a single address to
    keep the service on one network.

connection_info_display_file=Display File
connection_info_display_file-status=Screen shown to callers of this service
connection_info_display_file-help=
    # Display File

    A screen shown to callers who arrive through this service, before the usual
    login. It is the place for a notice that only concerns this way in.

# ICBSETUP -> Event Information

event_setup_title=Event Information
event_editor_title=Event Editor
event_editor_detail_title=Edit Event
event_editor_keys=↑ Up  ↓ Down  ⏎ Edit  INS New  ␡ Delete  PgUp/Dn Move
event_editor_keys_more=F5 Copy  F6 History  ␛ Back
event_editor_detail_keys=F1 Help  ␛ Close
event_editor_setup_keys=F1 Help  F2 Edit events  F4 Browse  Esc Back
event_editor_file_status=F2 edits/creates the event list; F4 browses relative to the board root.
event_editor_status=F1 Help | F5 copies with a new ID. F6 read-only history. Esc asks whether to save.
event_editor_empty=No events
event_editor_header_enabled=Act
event_editor_header_mode=Mod
event_editor_header_time=Time
event_editor_header_days=SMTWTFS
event_editor_header_description=Description
event_editor_header_command=Command
event_editor_mode_fixed=Fixed
event_editor_mode_slide=Slide
event_editor_mode_idle=Idle
event_editor_mode_fixed_letter=F
event_editor_mode_slide_letter=S
event_editor_mode_idle_letter=I
event_editor_mode_legend=Modes: F = Fixed  S = Sliding  I = Idle
event_editor_description=Description
event_editor_description-status=Description shown in the event list; long text scrolls horizontally.
event_editor_description-help=
    # Description

    A name for this event, shown in the list and in the history view.

    Esc closes the form and stores the record in the list. The list itself is
    only written when leaving the editor.
event_editor_enabled=Enabled
event_editor_enabled-status=Space or Left/Right toggles this event. New events start disabled.
event_editor_enabled-help=
    # Enabled

    Space or Left/Right toggles this event.

    - The global event switch must be enabled as well.
    - New events start disabled until they are configured.
    - A disabled event can still be started manually from the board.
event_editor_time=Start time
event_editor_time-status=24-hour local time: HH:MM or HH:MM:SS. Seconds are preserved.
event_editor_time-help=
    # Start time

    Local 24-hour time from 00:00 to 23:59, optionally with seconds.

    Invalid input is rejected when closing the form instead of silently using midnight.
event_editor_days=Days (Sun-Sat)
event_editor_days-status=Seven Y/N flags, Sunday first and Saturday last; YYYYYYY means every day.
event_editor_days-help=
    # Days

    Seven Y/N flags, Sunday first and Saturday last.

    - YYYYYYY runs every day
    - NYYYYYN runs on weekdays
    - NNNNNNN schedules no day at all

    Lowercase is accepted.
event_editor_mode=Mode
event_editor_mode-status=Enter opens the list, Up/Down selects, Enter confirms. F1 explains caller handling.
event_editor_mode-help=
    # Mode

    How callers are treated when the event is due.

    - Fixed: maintenance disconnects callers on time; online runs while they stay
    - Slide: maintenance closes admission and waits for callers to leave;
      online waits for an empty board without closing admission
    - Idle: skips the occurrence while callers are online, in both execution types

    Enter opens the list, Up/Down selects, Enter confirms.
event_editor_command=Shell command
event_editor_command-status=Full shell command including arguments and quoting; not a browser path.
event_editor_command-help=
    # Shell command

    The runtime passes this text to the shell, with arguments and quoting preserved.

    - An empty command runs nothing
    - F4 is deliberately unavailable: a shell command is not a filename
    - This editor never executes commands
event_editor_invalid_time=Invalid time. Use HH:MM or HH:MM:SS, with hours 00-23 and minutes/seconds 00-59. The form has not been applied.
event_editor_invalid_days=Invalid days. Enter exactly seven Y/N flags, Sunday through Saturday. The form has not been applied.
event_editor_end_time=Latest start
event_editor_end_time-status=Inclusive same-day latest start, HH:MM[:SS]; blank means no end limit.
event_editor_end_time-help=
    # Latest start

    Optional inclusive latest start on the selected day. It bounds starting,
    never the running time of a command.

    - Use HH:MM or HH:MM:SS at or after the start time
    - Overnight windows are not supported
    - Blank disables this bound

    With an interval, starts stop here or at the end of the selected day.
event_editor_interval=Interval (min)
event_editor_interval-status=Positive whole minutes, 1-4294967295; blank schedules once per day.
event_editor_interval-help=
    # Interval

    Optional positive whole minutes between scheduled starts, measured from the
    start time and not from the previous completion.

    - Starts stay within the selected day and the latest-start bound
    - Blank schedules one start per selected day
    - Zero is invalid

    On backlog, keep only the newest due, unclaimed scheduled run per stable ID.
    Older due runs become Superseded without execution. Future slots, manual
    starts and claimed/running jobs stay unchanged. Expiry and busy Idle skips
    take precedence. No interval means no coalescing; no downtime catch-up.
event_editor_warning=Warning (min)
event_editor_warning-status=Positive whole minutes; blank disables the running-long warning. Never kills.
event_editor_warning-help=
    # Running-long warning

    Optional positive whole minutes before the runtime reports that a command
    is running long.

    This is only a warning, never a timeout: it does not kill the shell or its
    descendants. Blank disables it; zero is invalid.
event_editor_execution=Execution
event_editor_execution_maintenance=Maintenance
event_editor_execution_online=Online
event_editor_execution-status=Enter opens the list, Up/Down selects, Enter confirms. F1: safety restrictions.
event_editor_execution-help=
    # Execution

    Maintenance is the default: the board goes offline, the command runs and the
    board reloads afterwards.

    Online keeps the board LIVE while an administrator-supplied shell command runs.

    ## Online safety rules

    - Online commands MUST NOT change board configuration, users, mail or filebases
    - There is no sandbox, and no tool including icbmailer is verified as online-safe
    - Commands must stay in the foreground, need no input and leave no background work

    Use Maintenance for anything that changes live board data.
event_editor_online_warning=ONLINE: Board stays LIVE. Do NOT change config, users, mail or filebases!
event_editor_invalid_end_time=Invalid latest start. Use HH:MM[:SS] at or after start on the SAME day, or blank. Overnight windows are not supported. Draft retained.
event_editor_invalid_minutes=Enter positive whole minutes (1-4294967295), or blank to disable. Draft retained.
event_editor_history_title=Event history (read-only)
event_editor_history_keys=↑ Up  ↓ Down  PgUp/Dn Scroll  F6 Refresh  F1 Help  ␛ Back
event_editor_history_status=Read-only snapshot from the board root. No execution, recovery or history changes.
event_editor_history_empty=No recorded history for this event.
event_editor_history_failed=Cannot read event history: { $error }
event_editor_history_latest=Latest
event_editor_history_scheduled=Scheduled
event_editor_history_start=Attempted start
event_editor_history_finish=Finished
event_editor_history_result=Result
event_editor_history_exit=Exit code
event_editor_history_log=Log file
event_editor_history_log_time=Log modified (UTC)
event_editor_history_unavailable=Unavailable / no log
event_editor_history_detail=Details
event_editor_result_pending=Pending
event_editor_result_success=Success
event_editor_result_nonzero_exit=Nonzero exit
event_editor_result_spawn_error=Spawn error
event_editor_result_wait_error=Wait error
event_editor_result_interrupted=Interrupted
event_editor_result_skipped_busy=Skipped (busy)
event_editor_result_expired=Expired
event_editor_result_superseded=Superseded
event_editor_history_help=
    # Event history

    Read-only history of the selected event ID, newest attempted start first.
    It shows the result, exit code, UTC timestamps and the log path relative to
    the board root.

    Up/Down or Home/End selects an entry, PgUp/PgDn scrolls long text,
    F6 refreshes and Esc returns.

    ## Notes

    - An attempted start is not proof that a command ran
    - A planned log file may not exist
    - Missing history is empty; read errors are reported and change nothing
    - This view never runs commands, recovers entries or clears history

    Rotate logs separately: deleting the journal would allow a repeated run.
event_editor_load_failed=Cannot open event list { $path }: { $error }
event_editor_help=
    # Timed event list

    Enter edits the selected record. Insert adds a disabled record after it.
    Delete removes the selected record. PgUp/PgDn move it up/down; order breaks scheduling ties.
    F5 copies the selected record after itself, including settings, but assigns a NEW stable ID.
    Editing preserves its ID. Insert also creates a new ID. Interval minutes enable same-day repeats.
    Latest start is inclusive and must not precede start; blank optional fields disable them.
    F6 shows read-only history for this event from the board root, not the event file's directory.

    Maintenance is default. Online keeps the board LIVE: commands MUST NOT change board
    configuration, users, mail or filebases. No tool (including icbmailer) is guaranteed safe online.
    Commands must be foreground, noninteractive and leave no background descendants.

    In a record: Up/Down or Enter moves between fields, Left/Right changes mode or enabled state.
    F2 applies the record; Esc cancels its edits. Invalid time/day text stays available for correction.
    Long descriptions and shell commands scroll horizontally without being truncated in storage.

    In the list: F2 saves and closes. Esc asks whether to save changes; choose No to discard,
    or Esc to return to the list. Files and parent directories are created only when saving.
    A save error leaves the working list open for retry. Commands are never run by this editor.

    Global event settings and the event list are saved separately. Saving this list does not
    save the global event-file path or enable events. Reload the board to activate saved events.

event_enabled_for_expedited_label=For EXPEDITED Events:

event_enabled=Is a Timed Event Active
event_enabled-status=Is a Timed Event Active
event_enabled-help=
    # Is a Timed Event Active

    Whether the board runs a timed event at all. With it off the settings below
    are kept but nothing is scheduled.

event_file=Name/Location of Event File
event_file-status=Name/Location of the timed event list
event_file-help=The TOML file that lists the timed events. Press F2 to edit it - the file is created when it does not exist yet.

event_suspend_minutes=Minutes Prior to Suspend All Activity
event_suspend_minutes-status=Minutes Prior to Suspend All Activity
event_suspend_minutes-help=
    # Minutes Prior to Suspend All Activity

    How long before the event the board stops letting callers do anything that
    would still be running when the event starts. A caller's time is cut short
    so that the event is not kept waiting.

event_disallow_uploads=Disallow Uploads Prior to Event
event_disallow_uploads-status=Disallow Uploads Prior to Event
event_disallow_uploads-help=
    # Disallow Uploads Prior to Event

    Turns uploads off shortly before the event, so no transfer is still running
    when the board has to go down.

event_minutes_uploads_disallowed=Minutes Prior to Disallow Uploads
event_minutes_uploads_disallowed-status=Minutes Prior to Disallow Uploads
event_minutes_uploads_disallowed-help=
    # Minutes Prior to Disallow Uploads

    How many minutes before the event uploads stop being accepted. It should be
    long enough for the largest upload the board usually sees.

# ICBSETUP -> Accounting Configuration
accounting_config_title=Accounting Configuration

accounting_enabled=Enable Accounting Features
accounting_enabled-status=Enable Accounting Features
accounting_enabled-help=
    # Enable Accounting Features

    Turns on the credit account each caller carries. Charges and rewards come
    from the rates file. The matching PWRD entry selects enforced accounting
    (Y) or tracking-only (T); T takes precedence and requires a tracking path.
    A global enable alone does not enable accounting for every level.

accounting_use_money=Display Money instead of Credits
accounting_use_money-status=Display Money instead of Credits
accounting_use_money-help=
    # Display Money instead of Credits

    Shows deterministic US-dollar-style amounts ($1,234.50), not the host
    locale's currency. This changes display only, not rates or stored balances.

accounting_concurrent_tracking=Highest Debit Category Only
accounting_concurrent_tracking-status=Yes: maximum debit category; No: sum of debits
accounting_concurrent_tracking-help=
    # Highest Debit Category Only

    Yes subtracts only the largest accumulated debit category; No subtracts
    their sum. Pending online time belongs to the time category before taking
    the maximum. Positive upload/special credits increase the balance in both
    modes. This does not mean multiple simultaneous callers or live tracking.

accounting_ignore_empty_sec_level=Ignore Empty Security Level
accounting_ignore_empty_sec_level-status=Ignore Empty Security Level
accounting_ignore_empty_sec_level-help=
    # Ignore Empty Security Level

    A caller whose account runs empty normally drops to the security level their
    record names for that case, for this session only. This keeps them on their
    usual level instead; it does not disable affordability checks or time caps.

accounting_peak_usage_start=Peak Usage Start Time
accounting_peak_usage_start-status=Peak Usage Start Time
accounting_peak_usage_start-help=
    # Peak Usage Start Time

    When peak hours begin, in 24-hour time. Minutes inside the peak range are
    charged at the peak rate instead of the normal one.

accounting_peak_usage_end=Peak Usage End Time
accounting_peak_usage_end-status=Peak Usage End Time
accounting_peak_usage_end-help=
    # Peak Usage End Time

    Local 24-hour time; both endpoints are inclusive. An earlier end crosses
    midnight; identical start/end times cover the whole selected day.

accounting_peak_days_of_week=Peak Days of the Week
accounting_peak_days_of_week-status=Peak Days of the Week
accounting_peak_days_of_week-help=
    # Peak Days of the Week

    The days on which peak rates apply at all. Selecting no day switches peak
    charging off entirely.

accounting_peak_holiday_list_file=Name/Loc of Peak Holidays List File
accounting_peak_holiday_list_file-status=Name/Loc of Peak Holidays List File
accounting_peak_holiday_list_file-help=
    # Name/Loc of Peak Holidays List File

    Plain text, one MM-DD-YY date per line. Uppercase X matches one digit:
    12-25-XX disables peak on Christmas every year. The normal rate applies
    for that whole local date, even in a peak window. Empty path: no holidays.

accounting_cfg_file=Name/Loc of Account Configuration File
accounting_cfg_file-status=Name/Loc of Accounting Configuration File
accounting_cfg_file-help=
    # Name/Loc of Account Configuration File

    The file holding the charges and rewards for the things a caller does:
    time online, messages, uploads and downloads. Press F2 to edit the rates.
    Use a separate TOML root record with all 15 rates, not an [accounting]
    table. Rates are required for active accounting; zero means no charge.

accounting_tracking_file=Name/Loc of Account Tracking File
accounting_tracking_file-status=Name/Loc of Accounting Tracking File
accounting_tracking_file-help=
    # Name/Loc of Account Tracking File

    The .DBF extension selects dBase III; other extensions select fixed-width ASCII.
    Tracking-only levels require a nonempty path. Keep the parent writable.
    A sibling .lock coordinates cooperating writers; do not remove it live.
    Audit write failures are logged but do not undo charges. No atomic ledger.

accounting_info_file=Name/Loc of Accounting Info File
accounting_info_file-status=Name/Loc of Accounting Info File
accounting_info_file-help=
    # Name/Loc of Accounting Info File

    Shown at login to tell the caller where their account stands.

accounting_warning_file=Name/Loc of Accounting Warning File
accounting_warning_file-status=Name/Loc of Accounting Warning File
accounting_warning_file-help=
    # Name/Loc of Accounting Warning File

    Shown in enforced mode at or below the warning balance during login and
    later balance checks. Re-arms after the balance rises above the threshold.

accounting_logoff_file=Name/Loc of Accounting Logoff File
accounting_logoff_file-status=Name/Loc of Accounting Logoff File
accounting_logoff_file-help=
    # Name/Loc of Accounting Logoff File

    Shown as the caller logs off, the place to report what the call cost and
    what is left.


# Conference Editor

conf_name=Name (#{ $number })

conf_public_conf=Public Conference
conf_public_conf-status=Public Conference
conf_public_conf-help=
    # Public Conference

    A public conference can be joined by anybody who meets the security below.
    A private one is open only to callers registered in it, whatever their level.

conf_req_sec_if_pub=Req. Security if Public
conf_req_sec_if_pub-status=Req. Security if Public
conf_req_sec_if_pub-help=
    # Req. Security if Public

    The security a caller needs to join while the conference is public. It can be
    a plain level or an expression, so a group can be admitted as well.

conf_pw_join_priv=Password to Join if Private
conf_pw_join_priv-status=Password to Join if Private
conf_pw_join_priv-help=
    # Password to Join if Private

    A password that opens the private conference to anyone who knows it, which
    saves registering each caller by hand.

conf_user_menu=Name/Loc of User's Menu
conf_user_menu-status=Name/Loc of User's Menu
conf_user_menu-help=
    # Name/Loc of User's Menu

    The menu shown to ordinary callers in this conference. Leave it empty to use
    the board's menu.

conf_sysop_menu=Name/Loc of Sysop's Menu
conf_sysop_menu-status=Name/Loc of Sysop's Menu
conf_sysop_menu-help=
    # Name/Loc of Sysop's Menu

    The menu shown here to a caller who passes the sysop level, normally the user
    menu plus the sysop commands.

conf_news_file=Name/Loc of NEWS File
conf_news_file-status=Name/Loc of NEWS File
conf_news_file-help=
    # Name/Loc of NEWS File

    News for this conference, shown by the news command and at join time
    according to the board's news setting.

conf_intro_file=Name/Loc of Conf INTRO File
conf_intro_file-status=Name/Loc of Conf INTRO File
conf_intro_file-help=
    # Name/Loc of Conf INTRO File

    Shown when a caller joins the conference, the place to say what it is for and
    what is expected here.

conf_attach_loc=Location for Attachments
conf_attach_loc-status=Location for Attachments
conf_attach_loc-help=
    # Location for Attachments

    The directory where files attached to messages in this conference are kept.

conf_cmd_lst_file=Conf. CMD.LST File
conf_cmd_lst_file-status=Conf. CMD.LST File
conf_cmd_lst_file-help=
    # Conf. CMD.LST File

    Extra commands that exist only in this conference, on top of the board wide
    command list.

conf_sort_loc_label={"              "}Sort  Name/Loc METADATA             Location of Uploads
conf_upload_sort_header=Sort.
conf_upload_metadata_header=Name/Loc METADATA
conf_upload_location_header=Upload Location
conf_menu_display_header=Menu Display
conf_menu_list_header=Path/Name of List File

conf_pub_upld=Public  Upld
conf_pub_upld-status=Public Upld
conf_pub_upld-help=
    # Public Upload

    Where uploads land once they are visible to everybody, and the directory the
    listing of new files is built from.

conf_priv_upld=Private Upld
conf_priv_upld-status=Private Upld
conf_priv_upld-help=
    # Private Upload

    Where uploads wait while only the sysop may see them. Viewing them needs the
    sysop level for private uploads.

conf_menu_path_label={"              "}Menu Listing                   Path/Name List File

conf_doors=Doors
conf_doors-status=Doors
conf_doors-help=
    # Doors

    The list of door programs offered in this conference. Press F2 to edit it.

conf_bulletins=Bulletins
conf_bulletins-status=Bulletins
conf_bulletins-help=
    # Bulletins

    The list of bulletins offered in this conference. Press F2 to edit it.

conf_surveys=Surveys
conf_surveys-status=Surveys
conf_surveys-help=
    # Surveys

    The list of surveys callers can answer here. Press F2 to edit it.

conf_directories=Directories
conf_directories-status=Directories
conf_directories-help=
    # Directories

    The file directories of this conference, which is what the F command lists.
    Press F2 to edit them.

conf_areas=Areas
conf_areas-status=Areas
conf_areas-help=
    # Areas

    The message areas of this conference. Unlike PCBoard, a conference can carry
    several message areas rather than a single base. Press F2 to edit them.

conf_auto_rejon=Auto-Rejoin into this Conf.
conf_auto_rejon-status=Auto-Rejoin into this Conf.
conf_auto_rejon-help=
    # Auto-Rejoin into this Conf.

    Puts a caller straight into this conference when they log in, instead of
    leaving them on the main board.

conf_add_conf_sec=Additional Conference Security
conf_add_conf_sec-status=Additional Conference Security
conf_add_conf_sec-help=
    # Additional Conference Security

    Added to the caller's security level while they are in this conference, so a
    trusted area can grant access it would not grant elsewhere.

conf_allow_view_conf_members=Allow Viewing Conf. Members
conf_allow_view_conf_members-status=Allow Viewing Conf. Members
conf_allow_view_conf_members-help=
    # Allow Viewing Conf. Members

    Whether a caller may list who else is registered here. Turn it off where the
    membership itself should stay private.

conf_add_conference_time=Additional Conference Time
conf_add_conference_time-status=Additional Conference Time
conf_add_conference_time-help=
    # Additional Conference Time

    Extra minutes granted while the caller is in this conference, which lets a
    support area stay open longer than the rest of the board.

conf_private_uploads=Make All Uploads Private
conf_private_uploads-status=Make All Uploads Private
conf_private_uploads-help=
    # Make All Uploads Private

    Keeps every upload in the private directory until the sysop moves it, so
    nothing reaches the other callers unseen.

conf_private_messages=Make All Messages Private
conf_private_messages-status=Make All Messages Private
conf_private_messages-help=
    # Make All Messages Private

    Every message written here is addressed privately, so only sender and
    recipient can read it.

conf_disallow_private_msgs=Disallow Private Messages
conf_disallow_private_msgs-status=Disallow Private Messages
conf_disallow_private_msgs-help=
    # Disallow Private Messages

    Forces every message here to be public, which is what an echoed conference
    that carries no private mail wants.

conf_sec_attachments=Level to Save File Attachment
conf_sec_attachments-status=Level to Save File Attachment
conf_sec_attachments-help=
    # Level to Save File Attachment

    The security a caller needs to attach a file to a message here.

conf_show_intro_in_scan=Show INTRO in 'R A' Scan
conf_show_intro_in_scan-status=Show INTRO in 'R A' Scan
conf_show_intro_in_scan-help=
    # Show INTRO in 'R A' Scan

    Prints the conference intro while a caller reads through all conferences, so
    they can tell where the messages are coming from.

conf_sec_write_message=Level to Enter a Message
conf_sec_write_message-status=Level to Enter a Message
conf_sec_write_message-help=
    # Level to Enter a Message

    The security needed to write a message here, on top of the board wide level
    for the E command.

conf_sec_carbon_copy=Level to Enter Carbon List Msgs
conf_sec_carbon_copy-status=Level to Enter Carbon List Msgs
conf_sec_carbon_copy-help=
    # Level to Enter Carbon List Msgs

    The security needed to send one message to a list of recipients here.

conf_carbon_list_limit=Carbon Copy List Limit
conf_carbon_list_limit-status=Carbon Copy List Limit
conf_carbon_list_limit-help=
    # Carbon Copy List Limit

    How many recipients one carbon copy message may name, which keeps a single
    message from being posted to the whole board at once.

conf_allow_aliases=Allow Aliases to be used
conf_allow_aliases-status=Allow Aliases to be used
conf_allow_aliases-help=
    # Allow Aliases to be used

    Whether callers appear under their alias here. Turn it off where messages
    should carry real names, a support conference for instance.

conf_charge_time=Charge Per Minute
conf_charge_time-status=Charge Per Minute
conf_charge_time-help=
    # Charge Per Minute

    Charged for every minute spent in this conference, on top of the board rate.
    It only does anything while accounting is switched on.

conf_charge_msg_read=Charge Per Message Read
conf_charge_msg_read-status=Charge Per Message Read
conf_charge_msg_read-help=
    # Charge Per Message Read

    Charged for each message read in this conference, which lets an expensive
    area cost more than the rest of the board.

conf_charge_msg_write=Charge Per Message Written
conf_charge_msg_write-status=Charge Per Message Written
conf_charge_msg_write-help=
    # Charge Per Message Written

    Charged for each message written in this conference. A negative value pays
    the caller and rewards contributions here.

conf_is_read_only=Make Conference Read-Only
conf_is_read_only-status=Make Conference Read-Only
conf_is_read_only-help=
    # Make Conference Read-Only

    Callers may read here but not write, which suits an announcement area fed
    from elsewhere.

conf_echo_mail_in_conference=Echo Mail in Conference
conf_echo_mail_in_conference-status=Echo Mail in Conference
conf_echo_mail_in_conference-help=
    # Echo Mail in Conference

    Marks the conference as carrying network mail, so messages written here are
    packed for the other systems instead of staying local.

conf_list_title=Conferences Menu

# Accounting Editor

accounting_title=Accounting Rates Configuration

accounting_start_balance=New User Starting Balance
accounting_start_balance-status=New User Starting Balance
accounting_start_balance-help=
    # New User Starting Balance

    One-time grant for newly registered users only. It does not fund existing
    users, even if they have no account record. Use an operator-controlled PPE
    adjustment to fund an existing account. Amounts use credits or money units.

accounting_warning_level=Balance Warning Level
accounting_warning_level-status=Balance Warning Level
accounting_warning_level-help=
    # Balance Warning Level

    In enforced mode, warn at or below this balance during login and subsequent
    checks. Amounts use the same units as the rates, not a percentage.

accounting_charges_label=Charges:

accounting_per_logon=Per Logon
accounting_per_logon-status=Per Logon
accounting_per_logon-help=
    # Per Logon

    Charged once for each successful login. A negative value pays the caller
    instead, which turns it into a reward for calling.

accounting_per_minute=Per Minute Online
accounting_per_minute-status=Per Minute Online
accounting_per_minute-help=
    # Per Minute Online

    Charged for every minute spent online outside the peak hours.

accounting_per_minute_peak=Per Minute Online Peak Time
accounting_per_minute_peak-status=Per Minute Online Peak Time
accounting_per_minute_peak-help=
    # Per Minute Online Peak Time

    Charged for every minute spent online inside the peak hours, on the days
    marked as peak days.

accounting_per_minute_grpChat=Per Minute in Group Chat (Added)
accounting_per_minute_grpChat-status=Per Minute in Group Chat (Added)
accounting_per_minute_grpChat-help=
    # Per Minute in Group Chat

    Charged for every minute in group chat. It is added on top of the ordinary
    per minute charge rather than replacing it.

accounting_per_message_read=Per Message Read
accounting_per_message_read-status=Per Message Read
accounting_per_message_read-help=
    # Per Message Read

    Charged for each message read online. Messages taken away in a mail packet
    are charged by the capture rate instead.

accounting_per_message_captured=Per Message Captured (QWK/c/d/z)
accounting_per_message_captured-status=Per Message Captured (QWK/c/d/z)
accounting_per_message_captured-help=
    # Per Message Captured

    Charged for each message a caller takes with them in a capture or a QWK
    packet rather than reading online.

accounting_per_message_written=Per Message Written
accounting_per_message_written-status=Per Message Written
accounting_per_message_written-help=
    # Per Message Written

    Charged for each public message written locally. A negative value rewards
    writing, which is one way to encourage traffic.

accounting_per_message_written_echoed=Per Message Written (Echoed)
accounting_per_message_written_echoed-status=Per Message Written (Echoed)
accounting_per_message_written_echoed-help=
    # Per Message Written (Echoed)

    Charged for a message that leaves the board for a network. It is kept apart
    from the local rate because echoed mail costs the board something.

accounting_per_message_written_private=Per Message Written (Private)
accounting_per_message_written_private-status=Per Message Written (Private)
accounting_per_message_written_private-help=
    # Per Message Written (Private)

    Charged for each private message written, which can differ from the rate for
    public messages that everybody gets to read.

accounting_per_file_downloaded=Per File Downloaded
accounting_per_file_downloaded-status=Per File Downloaded
accounting_per_file_downloaded-help=
    # Per File Downloaded

    Charged for each file downloaded, whatever its size.

accounting_per_file_bytes_downloaded=Per KiB Downloaded
accounting_per_file_bytes_downloaded-status=Charge per 1024 bytes, rounded down per completed file
accounting_per_file_bytes_downloaded-help=
    # Per KiB Downloaded

    One KiB is 1024 bytes. Posting uses whole KiB rounded down separately for
    each completed non-free file. Admission estimates use fractional KiB and
    estimated online time, so they can be higher than the eventual file debit.

accounting_payback_label=Pay Back:

accounting_payback_per_file=Per File Uploaded
accounting_payback_per_file-status=Per File Uploaded
accounting_payback_per_file-help=
    # Per File Uploaded

    Positive values increase the balance for each accepted upload; do not
    negate a reward. Rejected/unpublished files earn nothing.

accounting_payback_per_file_bytes=Per KiB Uploaded
accounting_payback_per_file_bytes-status=Positive credit per whole KiB of each accepted upload
accounting_payback_per_file_bytes-help=
    # Per KiB Uploaded

    One KiB is 1024 bytes, rounded down separately per accepted file.
    Positive values increase the balance; negative values remove credit.

accounting_level_mode=Accounting Mode
accounting_level_mode_disabled=Disabled
accounting_level_mode_tracking=Tracking
accounting_level_mode_enforce=Enforce
accounting_level_mode-status=Disabled (N), tracking only (T), or balance enforcement (Y)
accounting_level_mode-help=
    # Accounting mode (PWRD N/T/Y)

    Disabled: no automatic accounting for this level. Tracking: record usage
    without balance enforcement; requires a nonempty tracking file path.
    Enforce: charge callers and check their available balance. Global
    accounting must be on and valid rates loaded for Tracking or Enforce.
    The stored enabled flag controls enforcement, not access to this level.
    The accounting_tracking flag takes precedence if both stored flags are set;
    this is shown as Tracking and is off if the tracking path is empty.

accounting_activity_per_use=Charge per Use
accounting_activity_per_use-status=Non-negative credits or money per invocation; zero is free
accounting_activity_per_use-help=
    # Charge per use

    One charge per command invocation, not per action; a door is charged only
    after launch/connect succeeds. Door and invoking-command charges may both
    apply. Global online and conference time continue. Requires active accounting.
    Enter a finite, non-negative amount; zero disables this charge.

accounting_activity_per_minute=Charge per Minute
accounting_activity_per_minute-status=Elapsed minutes round at 30 seconds; added to other rates
accounting_activity_per_minute-help=
    # Charge per minute

    Credits or money per elapsed minute, rounded up at 30 seconds. Posted when
    the invocation returns, including errors after it started. Admission checks
    the use charge plus one minute; this is not a minimum bill or a reservation.
    Global/conference time continues. Use a finite, non-negative rate.

accounting_activity_invalid=Command/door rates must be finite and non-negative (zero is free).

# ICBord System Manager

icbsm_main_menu_title=Main Menu
icb_sysmanager_main_title=Users File Maintenance
icbsm_main_users=Users File Maintenance
icbsm_main_directory=Directory Maintenance
icbsm_dir_colors=Customize DIR File Colors
icb_sysmanager_main_edit_users=Edit Users File
icb_sysmanager_main_edit_groups=Edit Groups

icbsm_menu_edit_users=Edit Users File
icbsm_menu_sort=Sort Users File
icbsm_menu_pack=Pack Users File
icbsm_menu_adjust_security=Adjust Security Levels
icbsm_menu_insert_conf=Insert Group Conference
icbsm_menu_remove_conf=Remove Group Conference
icbsm_menu_move_conf=Move Users BETWEEN Conferences
icbsm_menu_expiration=Adjust Expiration Dates
icbsm_menu_phones=Standardize Phone Formats
icbsm_menu_undo=Undo (restore backup file)
icbsm_menu_groups=Edit Groups

icbsm_pack_title=Pack Users File
icbsm_adjust_security_title=Adjust Security Levels
icbsm_phones_title=Standardize Phone Formats
icbsm_undo_title=Undo (restore backup file)

icbsm_sec_by_ranges=Adjust by Ranges
icbsm_sec_by_ranges_title=Adjust Security by Range
icbsm_sec_by_ranges_expired_title=Adjust Expired Security by Range
icbsm_sec_by_ranges_expired=Adjust by Ranges (Expired)
icbsm_sec_by_file_ratio=Adjust by Up/Dn File Ratio
icbsm_sec_by_byte_ratio=Adjust by Up/Dn Byte Ratio
icbsm_sec_by_uploads=Adjust by Number of Uploads
icbsm_sec_by_downloads=Adjust by Number of Downloads
icbsm_sec_table_file_ratio=Create Up/Dn File Ratio Table
icbsm_sec_table_byte_ratio=Create Up/Dn Byte Ratio Table
icbsm_sec_table_uploads=Create Upload Table
icbsm_sec_table_downloads=Create Download Table
icbsm_sec_copy_expired=Change Security to Expired Level
icbsm_sec_init_counters=Initialize Upld/Dnld Counters

icbsm_table_title_file_ratio=Edit Upload/Download FILE Ratio Table
icbsm_table_title_byte_ratio=Edit Upload/Download BYTE Ratio Table
icbsm_table_title_uploads=Edit Upload Table
icbsm_table_title_downloads=Edit Download Table

icbsm_table_column_file_ratio=Ratio
icbsm_table_column_byte_ratio=Ratio
icbsm_table_column_uploads=Uploads
icbsm_table_column_downloads=Downloads
icbsm_table_security=Security

icbsm_table_help_title_file_ratio=Adjust Securities by Upload/Download Ratio
icbsm_table_help_title_byte_ratio=Adjust Securities by Upload/Download Ratio
icbsm_table_help_title_uploads=Adjust Securities by Number of Uploads
icbsm_table_help_title_downloads=Adjust Securities by Number of Downloads

icbsm_table_help_file_ratio =
    Define each of the upload/download ratios desired and attach a security level to each. A ratio is uploads divided by downloads.
    {" "}
    Examples:
    {" "}
      0.1  means   1 up for every 10 down
      1.0  means   uploads equal downloads
      5.0  means   5 up for every 1 down
    {" "}
    NOTE: A caller below the lowest step in the table keeps the security level they have.
icbsm_table_help_byte_ratio =
    Define each of the upload/download byte ratios desired and attach a security level to each. A ratio is bytes uploaded divided by bytes downloaded.
    {" "}
    Examples:
    {" "}
      0.1  means   1 byte up for every 10 down
      1.0  means   bytes up equal bytes down
      5.0  means   5 bytes up for every 1 down
    {" "}
    NOTE: A caller below the lowest step in the table keeps the security level they have.
icbsm_table_help_uploads =
    Define each of the upload counts desired and attach a security level to each. A caller who reaches a count gets that level, whether it raises or lowers the one they have.
    {" "}
    Example:      Uploads   Security
    {" "}
      assuming        0        10
      this table     10        25
      is used        20        30
                     30        35
    {" "}
    A caller with 10 to 19 uploads and a level of 20 would be raised to 25. Below the lowest step the level stays as it is.
icbsm_table_help_downloads =
    Define each of the download counts desired and attach a security level to each. A caller who reaches a count gets that level, whether it raises or lowers the one they have.
    {" "}
    Example:    Downloads   Security
    {" "}
      assuming        0        35
      this table     10        25
      is used        20        20
                     30        15
    {" "}
    A caller with 20 to 29 downloads and a level of 15 would be raised to 20. Below the lowest step the level stays as it is.

icbsm_table_empty=This table has no steps yet. Build it first.
icbsm_table_hint=A step with security 0 is left out of the table
icbsm_table_keys=ESC=Exit   PGDN=Save the table   Arrows=Move
icbsm_table_saved=The table was saved.

icbsm_counters_title=Initialize Upload/Download Counters
icbsm_counters_option1=1) Make fields EQUAL (based on download field)
icbsm_counters_option2=2) Make fields EQUAL (based on upload field)
icbsm_counters_option3=3) Initialize both upload & download fields to ZERO
icbsm_counters_option4=4) Initialize both BYTE counters (based on Up:Down FILE ratio)
icbsm_counters_choose=Choose Option (1, 2, 3 or 4 from above)
icbsm_counters_files=Adjust Upload / Download FILE Counters
icbsm_counters_bytes=Adjust Upload / Download BYTE Counters

icbsm_apply_table_question=Adjust securities from the { $count } step(s) in the table?
icbsm_question_keys=PGDN=Yes   ESC=Abort
icbsm_are_you_sure=Are you sure?

icbsm_sort_options_title=Sort Options
icbsm_sort_single_title=Single Field Sorts
icbsm_sort_multiple_title=Multiple Field Sorts
icbsm_sort_run_title=Sort Users File

icbsm_sort_name=Name
icbsm_sort_password=Password
icbsm_sort_bus_phone=Business / Data Phone
icbsm_sort_home_phone=Home / Voice Phone
icbsm_sort_registration=Registration Expiration
icbsm_sort_comment1=Comment Number 1
icbsm_sort_comment2=Comment Number 2
icbsm_sort_city=User City

icbsm_sort_security_name=Security Level then Name
icbsm_sort_times_on_name=Num Times On then Name
icbsm_sort_dnld_name=Num Files Downloaded then Name
icbsm_sort_upld_name=Num Files Uploaded then Name
icbsm_sort_file_ratio_name=Files Upld:Dnld Ratio then Name
icbsm_sort_dnld_bytes_name=Num Bytes Downloaded then Name
icbsm_sort_upld_bytes_name=Num Bytes Uploaded then Name
icbsm_sort_byte_ratio_name=Bytes Upld:Dnld Ratio then Name

icbsm_sort_field=Sort the user file by { $field }
icbsm_sort_reverse=Sort in Reverse Order : { $value }
icbsm_sort_done={ $count } record(s) moved.
icbsm_yes=Yes
icbsm_no=No
icbsm_sort_keys=R reverse order, PGDN to begin, ESC to abort
icbsm_menu_keys=Use arrow keys to move bar, press ENTER to select, ESC to exit

icbsm_min_security=Change users whose security is greater than or equal to
icbsm_max_security=and whose security level is less than or equal to
icbsm_use_expired_level=Base Security Level Criteria on the EXPIRED Level

icbsm_pack_removal_group=Criteria for User Record Removal
icbsm_pack_keep_group=Criteria for Keeping User Record

icbsm_remove_deleted_or_locked=Remove Users that are Deleted or `LOCKED OUT'
icbsm_inactive_days=Remove Users who have not been on for XXXX days
icbsm_inactive_days-status=9999 leaves the last call out of it
icbsm_last_on_since=Remove Users who have not been on since
icbsm_expired_before=Remove Users whose Reg. Exp. Date is older than
icbsm_date_off-status=01-01-80 switches this criterion off
icbsm_keep_security=Keep Users with security greater than or equal to
icbsm_keep_security-status=0 keeps nobody for their security level
icbsm_keep_locked_out=Keep Users that are `LOCKED OUT'

icbsm_new_level=To a new security level of
icbsm_write_expired_level=Change the Expired Security Level instead
icbsm_copy_expired_level=Change Security to Expired Level
icbsm_copy_expired_level-status=Takes the new level from each record instead

icbsm_expiration_title=Change Expiration Date
icbsm_expiration_range_group=Security Level Range
icbsm_expiration_change_group=Change Expiration Date To:
icbsm_exp_min_security=Adjust Expiration Date if level is Greater than or equal to
icbsm_exp_max_security=Adjust Expiration Date if level is Less than or equal to
icbsm_expiration_date=New Expiration Date (01-01-80 is ignored)
icbsm_add_days=Current Date in record plus XXXX days

icbsm_conf_insert_title=Insert Group Conference Registrations
icbsm_conf_remove_title=Remove Group Conference Registrations
icbsm_conf_move_title=Move User(s) Between Conferences

icbsm_conf_first_insert=First number of conferences to be inserted in registrations
icbsm_conf_last_insert=Last  number of conferences to be inserted in registrations
icbsm_conf_first_remove=First number of conferences to be removed from registrations
icbsm_conf_last_remove=Last  number of conferences to be removed from registrations
icbsm_conf_min_security=Adjust users with a security level greater than or equal to
icbsm_conf_max_security=and less than or equal to

icbsm_conf_from=REMOVE user(s) from which conference
icbsm_conf_to=ADD to which conference
icbsm_move_min_security=Include users with security levels GREATER THAN or EQUAL TO
icbsm_move_max_security=Include users with security levels  LESS THAN   or EQUAL TO

icbsm_flag_registered=Adjust conferences user is normally allowed to join
icbsm_flag_expired=Adjust conferences user can join with expired subscription
icbsm_flag_selected=Adjust the user selected conferences for scanning
icbsm_flag_sysop=Adjust conferences where user becomes a sysop when joining
icbsm_reset_lastread=Reset user's last message read to zero in these conferences
icbsm_flag_net_status=Adjust conferences where user has Net Status

icbsm_move_flag_registered=Adjust conferences user is allowed in (at all times)
icbsm_move_flag_expired=Adjust conferences user is allowed in (expired subscription)
icbsm_move_flag_selected=Adjust conferences user-scan preference list
icbsm_move_flag_sysop=Adjust conferences where user becomes a sysop upon joining
icbsm_move_lastread=Move the 'Last Message Read' pointer to the new conference
icbsm_move_last_conference=Set the 'Last Conference In' flag

icbsm_criteria_keys=Press PGDN to begin, or press ESC to abort
icbsm_preview_keys=ENTER Run, ESC Back
icbsm_done_keys=Press A Key
icbsm_undo_keys=ENTER Restore, ESC Cancel

icbsm_preview_count={ $count } user(s) selected
icbsm_preview_more=... and { $count } more
icbsm_preview_pack_warning=These records will be removed. A backup is written first.
icbsm_done_count={ $changed } of { $matched } user(s) changed
icbsm_done_backup_hint=The previous user file was kept, undo it from the main menu.
icbsm_backup_failed=Could not write the backup, nothing was changed: { $error }
icbsm_save_failed=Could not save the user file: { $error }

icbsm_undo_prompt=Restore Users File from backup taken { $date }?
icbsm_undo_no_backup=There is no backup to restore.
icbsm_undo_done=The user file was restored.
icbsm_undo_failed=Could not restore the user file: { $error }

icbsm_board_in_use=Another tool is working on this board. Close it and start again.
icbsm_record_one_protected=Record #1 is the sysop record and cannot be removed.

icbsm_list_sort_record=Record
icbsm_list_sort_name=Name
icbsm_list_sort_security=Security
icbsm_list_sort_last_on=Last On

icbsm_user_list_keys=F2 Save, F3 Find, F4 Sort ({ $sort }), INS Add, DEL Remove
icbsm_user_list_search=Find: { $search }_ (ENTER Keep, ESC Clear)
icbsm_user_list_filtered=Find "{ $search }": { $count } shown, sorted by { $sort } - F3 Find, F4 Sort

user_editor_name=Name
user_editor_name-status=Name
user_editor_name-help=
    # Name

    The name the caller logs in with. Changing it changes how they log in, so it
    has to stay unique in the user file.

user_editor_alias=Alias
user_editor_alias-status=Alias
user_editor_alias-help=
    # Alias

    The handle the caller appears under in conferences that allow aliases.

user_editor_password=Password
user_editor_password-status=Password
user_editor_password-help=
    # Password

    The caller's login password. It is stored the way the board's password
    storage method says, so with hashing turned on it cannot be read back here.

user_editor_security=Security
user_editor_security-status=Security
user_editor_security-help=
    # Security

    The caller's security level, which decides which commands, conferences and
    files are open to them. 0 locks the account.

user_editor_city=City
user_editor_city-status=City
user_editor_city-help=
    # City

    Where the caller says they are calling from. It appears in the WHO listing
    when the board is set to show the city.

user_editor_bus_phone=B/D Phone
user_editor_bus_phone-status=B/D Phone
user_editor_bus_phone-help=
    # B/D Phone

    The caller's business or data phone number.

user_editor_home_phone=H/V Phone
user_editor_home_phone-status=H/V Phone
user_editor_home_phone-help=
    # H/V Phone

    The caller's home or voice phone number.

user_editor_verify_answer=Verify Answer
user_editor_verify_answer-status=Verify Answer
user_editor_verify_answer-help=
    # Verify Answer

    The answer the caller gave to the verification question. Ask for it when
    somebody wants their account back to confirm who they are.

user_editor_protocol=Protocol
user_editor_protocol-status=Protocol
user_editor_protocol-help=
    # Protocol

    The transfer protocol used for this caller's uploads and downloads.

user_editor_page_len=Page Len
user_editor_page_len-status=Page Len
user_editor_page_len-help=
    # Page Len

    How many lines are printed before the board pauses for this caller.
    0 turns the pause off and lets everything scroll past.

user_editor_reg_ex_date=Reg Ex Date
user_editor_reg_ex_date-status=Reg Ex Date
user_editor_reg_ex_date-help=
    # Reg Ex Date

    The day this caller's subscription runs out. It is only looked at while
    subscription mode is on; an empty date never expires.

user_editor_exp_sec=Expired Sec
user_editor_exp_sec-status=Expired Sec
user_editor_exp_sec-help=
    # Expired Sec

    The security level this caller drops to once the expiration date has passed.

user_editor_msg_clear=Msg clear
user_editor_msg_clear-status=Msg clear
user_editor_msg_clear-help=
    # Msg clear

    Whether the screen is cleared between messages for this caller.

user_editor_scroll_msg=Scroll msg
user_editor_scroll_msg-status=Scroll msg
user_editor_scroll_msg-help=
    # Scroll msg

    Whether message bodies scroll past instead of stopping page by page.

user_editor_fse_mode=Full Scrn editor
user_editor_fse_mode-status=Full Scrn editor
user_editor_fse_mode-help=
    # Full Scrn editor

    Whether this caller writes messages in the full screen editor rather than
    line by line.

user_editor_use_short_filedescr=Short Desc
user_editor_use_short_filedescr-status=Short Desc
user_editor_use_short_filedescr-help=
    # Short Desc

    Whether file listings show only the first line of each description for this
    caller.

user_editor_wide_editor=79-Column Editor
user_editor_wide_editor-status=79-Column Editor
user_editor_wide_editor-help=
    # 79-Column Editor

    Lets this caller write across the full 79 columns instead of the narrower
    default width.

user_editor_last_conference=Last in
user_editor_last_conference-status=Last Conference the user was in
user_editor_last_conference-help=
    # Last Conference

    The conference the caller was in when they last logged off, which is where
    an automatic rejoin puts them again.

user_editor_long_msg_header=Long Headers
user_editor_long_msg_header-status=Long Headers
user_editor_long_msg_header-help=
    # Long Headers

    Whether the caller sees the full message header with every line, or the
    shortened form.

user_editor_delete_user=Delete User
user_editor_delete_user-status=Delete User
user_editor_delete_user-help=
    # Delete User

    Marks the record for deletion. The account stays until the user file is
    packed, so the mark can still be taken back before then.


user_editor_chat_status=Chat Status
user_editor_chat_status-status=Chat Status
user_editor_chat_status-help=
    # Chat Status

    Whether this caller is available for chat with other nodes or wants to be
    left alone.

user_editor_expert_mode=Expert
user_editor_expert_mode-status=Expert
user_editor_expert_mode-help=
    # Expert

    Whether the caller gets the short prompts instead of the full menus.

user_editor_comment1=Comment1
user_editor_comment1-status=User Comment
user_editor_comment1-help=
    # Comment1

    The line the caller wrote about themselves when registering.

user_editor_comment2=Comment2
user_editor_comment2-status=Sysop Comment
user_editor_comment2-help=
    # Comment2

    A note only the sysop sees, the place to record why an account was upgraded
    or is being watched.

user_editor_adr1=Address #1
user_editor_adr1-status=Address #1
user_editor_adr1-help=
    # Address #1

    First line of the caller's postal address.

user_editor_adr2=Address #2
user_editor_adr2-status=Address #2
user_editor_adr2-help=
    # Address #2

    Second line of the caller's postal address.

user_editor_state=State
user_editor_state-status=State
user_editor_state-help=
    # State

    State or region of the caller's postal address.

user_editor_zip=Zip Code
user_editor_zip-status=Zip Code
user_editor_zip-help=
    # Zip Code

    Postal code of the caller's address.


user_editor_country=Country
user_editor_country-status=Country
user_editor_country-help=
    # Country

    Country of the caller's address.

user_editor_cmt_line1=Line 1
user_editor_cmt_line1-status=Custom Comment Line 1
user_editor_cmt_line1-help=
    # Custom Comment Line 1

    A free line of your own about this caller, shown wherever the board prints
    the custom comment lines.

user_editor_cmt_line2=Line 2
user_editor_cmt_line2-status=Custom Comment Line 2
user_editor_cmt_line2-help=
    # Custom Comment Line 2

    A further free line of your own about this caller.

user_editor_cmt_line3=Line 3
user_editor_cmt_line3-status=Custom Comment Line 3
user_editor_cmt_line3-help=
    # Custom Comment Line 3

    A further free line of your own about this caller.

user_editor_cmt_line4=Line 4
user_editor_cmt_line4-status=Custom Comment Line 4
user_editor_cmt_line4-help=
    # Custom Comment Line 4

    A further free line of your own about this caller.

user_editor_cmt_line5=Line 5
user_editor_cmt_line5-status=Custom Comment Line 5
user_editor_cmt_line5-help=
    # Custom Comment Line 5

    The last free line of your own about this caller.

user_editor_gender=Gender
user_editor_gender-status=Note: Could be stored in a bit
user_editor_gender-help=
    # Gender

    The gender the caller gave, if the board asks for it.

user_editor_birthdate=Birthdate
user_editor_birthdate-status=Birthdate
user_editor_birthdate-help=
    # Birthdate

    The caller's date of birth, which is what an age check in a PPE reads.

user_editor_email=Email Address
user_editor_email-status=Email
user_editor_email-help=
    # Email Address

    The caller's e-mail address.

user_editor_web=Web Address
user_editor_web-status=Web
user_editor_web-help=
    # Web Address

    The address of the caller's home page.

# ICBSETUP -> Conferences > Edit DIRS.TOML

dirs_editor_title=DIR.LST Editor { $conference }
dirs_table_name_header=Name
dirs_table_path_header=Path
dirs_edit_directory_title=Edit Directory

dirs_edit_name=Name
dirs_edit_name-status=Name
dirs_edit_name-help=
    # Name

    The name of the file directory as callers see it in the file menu.

dirs_edit_path=Path
dirs_edit_path-status=Path
dirs_edit_path-help=
    # Path

    The directory on disk holding the files that are offered here.

dirs_metadata_path=Metadata Path
dirs_metadata_path-status=Stores additional info about the files
dirs_metadata_path-help=
    # Metadata Path

    Where the board keeps what it knows about the files beyond the files
    themselves: descriptions, uploader and download counts.

dirs_edit_password=Password
dirs_edit_password-status=Password
dirs_edit_password-help=
    # Password

    A password callers must give before this directory opens, which protects it
    without giving anybody a higher security level.

dirs_edit_fido_tag=Fido Area Tag
dirs_edit_fido_tag-status=The file echo tag this directory carries (BLANK=local directory)
dirs_edit_fido_tag-help=
    # Fido Area Tag

    The name this file directory has in the Fido technology network, such as
    R24NODEL. A file arriving with a TIC that names this tag is put here. Leave
    it blank for a directory that takes part in no file echo; a directory whose
    name is the tag itself is found by that name.

dirs_edit_sort=Sort
dirs_edit_sort-status=Sort
dirs_edit_sort-help=
    # Sort

    What the listing is ordered by, the file name or its date.

dirs_edit_sort_asc=Sort ascending
dirs_edit_sort_asc-status=Sort ascending
dirs_edit_sort_asc-help=
    # Sort ascending

    Whether the order runs upwards or downwards. Sorting by date downwards puts
    the newest files at the top.

dirs_edit_has_new_files=Has New Files
dirs_edit_has_new_files-status=Has New Files
dirs_edit_has_new_files-help=
    # Has New Files

    Whether a scan for new files looks in this directory. Turn it off for a
    directory whose contents never change.

dirs_edit_is_free=Is Free
dirs_edit_is_free-status=Is Free
dirs_edit_is_free-help=
    # Is Free

    Downloads from here do not count against the caller's byte limit or ratio,
    which suits your own utilities and documentation.

dirs_edit_list_sec=List Security
dirs_edit_list_sec-status=List Security
dirs_edit_list_sec-help=
    # List Security

    The security needed to see this directory at all. A caller without it is not
    shown that the directory exists.

dirs_download_sec=Download Security
dirs_download_sec-status=Download Security
dirs_download_sec-help=
    # Download Security

    The security needed to take a file out of this directory, which can be higher
    than the security needed to look at the listing.

area_editor_title=AREA.LST Editor - { $conference }
area_editor_edit_title=Edit Area
area_editor_key_help=↑ Up  ↓ Down  INS New  F2 Import  ⌫ Delete  PgUp/Dn Move  ␛ Back

area_import_title=Import Area List
area_import_file=Area List File
area_import_file-status=FIDONET.NA or another network's .NA area list
area_import_file-help=
    # Area List File

    A text file whose non-comment lines start with an echomail tag followed by
    the name callers should see. FIDONET.NA and network-specific .NA files use
    this form.

area_import_directory=Base Directory
area_import_directory-status=Where the imported JAM message bases will live
area_import_directory-help=
    # Base Directory

    Every selected tag gets a safe, lower-case path below this directory.
    Existing paths and tags are never overwritten.

area_import_load_help=F2 Load  ␛ Back
area_import_preview_title=Select Areas to Import
area_import_preview_help=↑/↓ Move  Space Select  Enter Import  ␛ Back
area_import_empty=The file contains no valid area entries.
area_import_failed=The area list could not be read: { $error }
area_import_done=Imported { $count } message area(s). Save the AREA.LST editor to keep them.

area_editor_name=Name
area_editor_name-status=Name
area_editor_name-help=
    # Name

    The name of the message area as callers see it.

area_editor_qwk_name=QWK Name
area_editor_qwk_name-status=QWK Name (BLANK=Use Name)
area_editor_qwk_name-help=
    Area name as it appears in QWK packets.

area_editor_fido_tag=Fido Area Tag
area_editor_fido_tag-status=The echomail tag this area carries (BLANK=local area)
area_editor_fido_tag-help=
    # Fido Area Tag

    The name this area has in the Fido technology network, such as FSX_GEN.
    Leave it blank for an area that is kept local to this board.

area_editor_fido_origin=Fido Origin
area_editor_fido_origin-status=Origin for this area (BLANK=use the board-wide origin)
area_editor_fido_origin-help=
    # Fido Origin

    The origin line used for echomail written in this area. Leave it blank to
    use the board-wide origin from Fido Configuration.

area_editor_file=File
area_editor_file-status=File
area_editor_file-help=
    # File

    The message base on disk that holds the messages of this area.

area_editor_is_readonly=Is Read-Only
area_editor_is_readonly-status=Is Read-Only
area_editor_is_readonly-help=
    # Is Read-Only

    Callers may read this area but not write to it.

area_editor_allow_aliases=Allow Aliases
area_editor_allow_aliases-status=Allow Aliases
area_editor_allow_aliases-help=
    # Allow Aliases

    Whether messages here may be written under an alias instead of the caller's
    real name.

area_editor_list_sec=List Security
area_editor_list_sec-status=List Security
area_editor_list_sec-help=
    # List Security

    The security needed to see and read this area.

area_editor_enter_sec=Enter Security
area_editor_enter_sec-status=Enter Security
area_editor_enter_sec-help=
    # Enter Security

    The security needed to write a message in this area.

area_editor_attach_sec=Attach Security
area_editor_attach_sec-status=Attach Security
area_editor_attach_sec-help=
    # Attach Security

    The security needed to hang a file on a message here.

area_editor_qwk_number=QWK Number
area_editor_qwk_number-status=QWK Number (=0 automatic)
area_editor_qwk_number-help=
    Area number as it appears in QWK packets. This allows to use fixed numbers for QWK packets.
    This is useful for beeing able to add/remove areas without changing the QWK numbers.

doors_editor_title=DOORS File Editor { $conference }
doors_editor_edit_title=Edit Door
doors_editor_key_help=↑ Up  ↓ Down  F2 New Door  Tab Edit Doors  ␛ Back
doors_editor_key_help_door=↑ Up  ↓ Down  F2/INS New  ␡ Delete  Tab Edit BBSLINK  ␛ Back

doors_editor_header_door=Door
doors_editor_header_description=Description
doors_editor_header_type=Type
doors_editor_bbslink_credentials=BBSLink credentials
doors_editor_system_code=System Code
doors_editor_auth_code=Auth Code
doors_editor_scheme_code=Scheme Code
door_editor_unused_for_type=not used by the selected door type

door_editor_dos_command=Command
door_editor_dos_command-status=Command run inside the DOS machine
door_editor_dos_command-help=
    # Command

    The command run inside the DOS machine, such as GAME.EXE or START.BAT. The
    door directory is C:\DOOR there, and the command is called from it.

    Arguments may follow the program name, and the arguments field is appended
    to it. A plain .exe, .com or .bat name is checked against the door directory
    before the machine starts.

door_editor_dos_memory=DOS memory MB
door_editor_dos_memory-status=Memory given to the DOS machine
door_editor_dos_memory-help=
    # DOS memory MB

    How much memory the DOS machine is given. Doors of the era need very little;
    raise it only when a door asks for more.

door_editor_dos_max_seconds=DOS max seconds
door_editor_dos_max_seconds-status=Time after which the DOS machine is stopped
door_editor_dos_max_seconds-help=
    # DOS max seconds

    Stops the DOS machine after this many seconds, so a door that hangs cannot
    hold the node. Zero uses the default of one hour. The caller's own time
    limit still applies and can end the call earlier.

door_editor_name=Name
door_editor_name-status=Name
door_editor_name-help=
    # Name

    The name callers type to start this door.

door_editor_description=Description
door_editor_description-status=Description
door_editor_description-help=
    # Description

    The line describing the door in the door listing.

door_editor_password=Password
door_editor_password-status=Password
door_editor_password-help=
    # Password

    A password callers must give before this door starts.

door_editor_path_local=Command
door_editor_path_local-status=Program or PPE started for this door
door_editor_path_local-help=
    # Command

    The program started for this door. A .ppe file is run by the board itself
    rather than started as a separate process.

    Only the program belongs here; its arguments belong in the arguments field.

door_editor_path_ppe=PPE File
door_editor_path_ppe-status=PPE executed within the board
door_editor_path_ppe-help=
    # PPE File

    The board runs this PPE itself. External process settings, including the
    arguments field, are not used for this launch.
door_editor_unused_for_ppe=not used when running a PPE internally

door_editor_path_dos=Door directory
door_editor_path_dos-status=Directory holding the installed DOS door
door_editor_path_dos-help=
    # Door directory

    The directory holding the installed DOS door. Its contents become C:\DOOR
    inside the DOS machine, and the command is run from there.

door_editor_path_bbslink=Door code
door_editor_path_bbslink-status=Code BBSLink knows this game by
door_editor_path_bbslink-help=
    # Door code

    The code BBSLink knows this game by. It is sent together with the BBSLink
    credentials when the caller is handed over, and is not a program or a
    directory on this machine.

door_editor_door_type=Door Type
door_editor_door_type-status=Door Type
door_editor_door_type-help=
    # Door Type

    What kind of program this is and how the door is handed the caller's session.

door_editor_security=Security
door_editor_security-status=Required security expression
door_editor_security-help=
    # Security

    The security expression a caller must satisfy before the door can start.

door_editor_drop_file=Drop File
door_editor_drop_file-status=Drop file generated before the door starts
door_editor_drop_file-help=
    # Drop File

    The BBS session file is generated in a private temporary directory for
    each call. Pass its path through {"{"}dropFilePath{"}"} in the arguments.
    This directory is removed after the door exits.
    The file type and connection are independent settings.

door_editor_drop_file_dos-status=Drop file for the DOS machine
door_editor_drop_file_dos-help=
    # Drop File

    DOS doors receive the session file in C:\DOOR and C:\ICB.
    {"{"}dropFile{"}"} in the command or arguments expands to its file name.

door_editor_use_shell_execute=Use Shell Execute
door_editor_use_shell_execute-status=Use Shell Execute
door_editor_use_shell_execute-help=
    # Use Shell Execute

    Advanced launch option: starts the program through sh. The program and
    arguments stay separate; redirection, pipes and variables are not
    interpreted as a shell command line.
    Executable scripts with an interpreter line do not need this option.

door_editor_args=Arguments
door_editor_args-status=Command line arguments passed to the door
door_editor_args-help=
    # Arguments

    Arguments handed to the door, quoted like a command line. Each argument is
    passed on its own, so a value containing spaces stays one argument.

    These placeholders are replaced for every call:

    - {"{"}dropFilePath{"}"}: full path of the drop file written for this call
    - {"{"}dropFile{"}"}: its file name on its own
    - {"{"}dropFileDir{"}"}: the directory holding it
    - {"{"}socketHandle{"}"}: the inherited socket, with the socket connection
    - {"{"}node{"}"}: the node number, starting at 1
    - {"{"}userId{"}"}: the caller's user number
    - {"{"}userName{"}"}: the caller's name
    - {"{"}timeLeftSeconds{"}"}: the caller's remaining seconds
    - {"{"}termWidth{"}"} and {"{"}termHeight{"}"}: the terminal size

door_editor_args_dos-status=Separate arguments appended to the DOS command
door_editor_args_dos-help=
    # Arguments

    These arguments are appended to the DOS command. Input follows shell
    quoting rules; enclose DOS paths in single quotes, such as
    'C:\DOOR\GAME DATA'. Each value stays one argument.

    Supported placeholders in the command and arguments:

    - {"{"}dropFile{"}"} or {"{"}dropfile{"}"}: the drop file name
    - {"{"}node{"}"}: the historical DOS node number, starting at 0
    - {"{"}baud{"}"}: 57600

    Other local-program placeholders do not apply here.
    Line breaks, double quotes within argument values and percent signs are
    not allowed. Batch syntax belongs in the command or a .BAT file.
door_editor_args_invalid_quotes=Arguments: unclosed quote or escape sequence.
door_editor_args_invalid_dos=Arguments: line breaks, double quotes within values and percent signs are not allowed.
door_editor_args_invalid=Invalid arguments: { $error }

door_editor_working_directory=Work Directory
door_editor_working_directory-status=Directory the door runs in
door_editor_working_directory-help=
    # Work Directory

    The directory the door runs in. Empty uses the directory holding the
    program. The drop file is always written to a private directory of its own,
    so give the door its path through the arguments.

door_editor_connection_stdio=Standard I/O
door_editor_connection_socket=Socket
door_editor_provide_socket=Connection
door_editor_provide_socket-status=Input and output of the local door program
door_editor_provide_socket-help=
    # Connection

    Standard I/O uses standard input and output, through a raw PTY on Unix.
    Socket passes an already connected local TCP connection instead; the
    door must support this mode.

    The socket is recorded in DOOR32.SYS when selected and is available through
    {"{"}socketHandle{"}"}. It is not the caller's own connection.
    Socket mode is currently implemented only on Unix.

door_editor_max_parallel=Max Parallel
door_editor_max_parallel-status=Callers allowed in this door at once
door_editor_max_parallel-help=
    # Max Parallel

    How many callers may be in this door at the same time. Zero does not limit
    it. A door that cannot serve several callers at once belongs at one.

lang_editor_title=Language Table

lang_editor_header_language=Language
lang_editor_header_ext=Extension
lang_editor_header_locale=Locale
lang_editor_header_yes=Yes
lang_editor_header_no=No
lang_editor_edit_lang=Edit Language

lang_editor_edit_lang_label=Language
lang_editor_edit_lang_label-status=Language
lang_editor_edit_lang_label-help=
    # Language

    The name of the language as the caller is offered it at login.

lang_editor_edit_extension=Extension
lang_editor_edit_extension-status=Extension
lang_editor_edit_extension-help=
    # Extension

    The extension the display files and prompt files of this language carry, so
    the board can find the right version of a screen.

lang_editor_edit_locale=Locale
lang_editor_edit_locale-status=Locale
lang_editor_edit_locale-help=
    # Locale

    The locale for this language, which decides how dates and numbers are
    written for the caller.

lang_editor_edit_yes_char=Yes Char
lang_editor_edit_yes_char-status=Yes Char
lang_editor_edit_yes_char-help=
    # Yes Char

    The key that means yes in this language, so a caller can answer in their own
    language rather than with Y.

lang_editor_edit_no_char=No Char
lang_editor_edit_no_char-status=No Char
lang_editor_edit_no_char-help=
    # No Char

    The key that means no in this language.

surveys_editor_title=Surveys { $conference }
survey_editor_editor=Edit Survey

survey_editor_editor_header_question=Question
survey_editor_editor_header_answer=Answer

survey_editor_editor_file=Survey File
survey_editor_editor_file-status=Survey File
survey_editor_editor_file-help=
    # Survey File

    The file holding the questions of this survey, one per line.

survey_editor_editor_answer_file=Answer File
survey_editor_editor_answer_file-status=Answer File
survey_editor_editor_answer_file-help=
    # Answer File

    Where the answers are collected. Every caller's answers are appended, so the
    file grows as the survey is taken.

survey_editor_editor_security=Security
survey_editor_editor_security-status=Security
survey_editor_editor_security-help=
    # Security

    The security a caller needs to be offered this survey.

sec_level_editor_title=Edit Security Levels
sec_level_editor_editor=Edit Security Level

sec_level_header_security=Security
sec_level_header_description=Description
sec_level_header_time=Time

sec_level_editor_security=Security
sec_level_editor_security-status=Security
sec_level_editor_security-help=
    # Security

    The security level this entry describes. Everything below applies to callers
    on this level.

sec_level_editor_description=Description
sec_level_editor_description-status=Description
sec_level_editor_description-help=
    # Description

    A note saying what this level is for. It is only for the sysop's benefit.

sec_level_editor_password=Password
sec_level_editor_password-status=Password
sec_level_editor_password-help=
    # Password

    A password that raises a caller to this level when they give it, which is how
    somebody is upgraded without the sysop editing their record.

sec_level_editor_time_per_day=Time
sec_level_editor_time_per_day-status=Time
sec_level_editor_time_per_day-help=
    # Time

    How many minutes a caller on this level may spend online per day.

sec_level_editor_daily_bytes=Daily KBytes
sec_level_editor_daily_bytes-status=Daily KBytes
sec_level_editor_daily_bytes-help=
    # Daily KBytes

    How many kilobytes a caller on this level may download per day.

sec_level_editor_file_ratio=File Ratio
sec_level_editor_file_ratio-status=File Ratio
sec_level_editor_file_ratio-help=
    # File Ratio

    How many files may be downloaded for each file uploaded. It only bites once
    the free file limit below is used up.

sec_level_editor_byte_ratio=Byte Ratio
sec_level_editor_byte_ratio-status=Byte Ratio
sec_level_editor_byte_ratio-help=
    # Byte Ratio

    How many bytes may be downloaded for each byte uploaded, measured the same
    way as the file ratio.

sec_level_editor_file_limit=File Limit
sec_level_editor_file_limit-status=File Limit
sec_level_editor_file_limit-help=
    # File Limit

    How many files a caller may download before the ratio starts to apply, which
    gives a new caller something to fetch before they have uploaded anything.

sec_level_editor_kb_limit=KByte Limit
sec_level_editor_kb_limit-status=KByte Limit
sec_level_editor_kb_limit-help=
    # KByte Limit

    How many kilobytes may be downloaded before the byte ratio starts to apply.


sec_level_editor_file_credit=File Credit
sec_level_editor_file_credit-status=File Credit
sec_level_editor_file_credit-help=
    # File Credit

    Files granted on top of the ratio, a starting credit for callers on this
    level.


sec_level_editor_kb_credit=KByte Credit
sec_level_editor_kb_credit-status=KByte Credit
sec_level_editor_kb_credit-help=
    # KByte Credit

    Kilobytes granted on top of the byte ratio.

sec_level_editor_enforce_time=Enforce Time Limit
sec_level_editor_enforce_time-status=Enforce Time Limit
sec_level_editor_enforce_time-help=
    # Enforce Time Limit

    Whether the daily time limit is applied to this level at all. Together with
    the board setting of the same name it decides if time is counted per day.


sec_level_editor_allow_alias=Allow Alias
sec_level_editor_allow_alias-status=Allow Alias
sec_level_editor_allow_alias-help=
    # Allow Alias

    Whether callers on this level may appear under an alias.

sec_level_force_read_mail=Force Read Mail
sec_level_force_read_mail-status=Force Read Mail
sec_level_force_read_mail-help=
    # Force Read Mail

    Makes callers on this level read the mail waiting for them before they can
    do anything else, which is how an important notice is made unavoidable.

sec_level_demo_acc=Demo Account
sec_level_demo_acc-status=Demo Account
sec_level_demo_acc-help=
    # Demo Account

    Marks this level as a look-around account, so a visitor can see the board
    without it counting as a real registration.

protocol_editor_title=Transfer Protocols
protocol_editor_editor=Edit Protocol

protocol_editor_header_char_code=Use
protocol_editor_header_description=Description

protocol_editor_is_enabled=Enabled
protocol_editor_is_enabled-status=Enabled
protocol_editor_is_enabled-help=
    # Enabled

    Whether this protocol is offered to callers. Turning one off hides it from
    the protocol list without deleting the entry.

protocol_editor_is_batch=Batch
protocol_editor_is_batch-status=Batch
protocol_editor_is_batch-help=
    # Batch

    Whether this protocol can carry more than one file per transfer, which is
    what lets a caller flag several files and take them in one go.

protocol_editor_bidirectional=Bidirectional
protocol_editor_bidirectional-status=Bidirectional
protocol_editor_bidirectional-help=
    # Bidirectional

    Whether this protocol can send and receive at the same time.

protocol_editor_char_code=Use
protocol_editor_char_code-status=Use
protocol_editor_char_code-help=
    # Use

    The key a caller presses to choose this protocol.

protocol_editor_description=Description
protocol_editor_description-status=Description
protocol_editor_description-help=
    # Description

    The line describing this protocol in the list callers choose from.

protocol_editor_send_cmd=Send Command
protocol_editor_send_cmd-status=Send Command
protocol_editor_send_cmd-help=
    # Send Command

    The command run to send files with an external protocol. Leave it empty for
    a protocol the board implements itself.

protocol_editor_recv_cmd=Receive Command
protocol_editor_recv_cmd-status=Receive Command
protocol_editor_recv_cmd-help=
    # Receive Command

    The command run to receive files with an external protocol.

command_editor_title=CMD.LST Editor
command_editor_header_command=Command
command_editor_header_action=Action
command_editor_header_parameter=Parameter

command_editor_editor=Edit Command
command_editor_keyword=Keyword
command_editor_help=Help
command_editor_security=Security
command_editor_action=Action
command_editor_parameter=Parameter
command_editor_command_type=Command Type

msg_networking_title=Message Networking
msg_networking_qwk=QWK Settings
msg_networking_ftn=Fido Configuration
msg_networking_zconnect=ZCONNECT Configuration
zconnect_menu-help=Configure the separate ZCONNECT network, its links and JAM area mappings. This is not a Fido transport.
zconnect_general=General settings
zconnect_general-help=Set your ZCONNECT identity and spool directories. The first change selects zconnect.toml if no configuration file is set. Changes are kept in memory; save the board settings to write them to disk.
zconnect_links=Links
zconnect_links-status=Ins: add; Enter: edit; Del: delete; F2: area mappings; F1: help.
zconnect_links-help=Each link describes a remote system and its login credentials. Insert adds a link and opens its editor; Enter edits the selected link; Delete removes it and all its mappings. F2 opens area mappings from the list or link editor. Esc returns; changes remain in memory until you save board settings.
zconnect_areas=Area mappings
zconnect_areas-status=Map remote board names to local JAM bases; read-only receives only.
zconnect_areas-help=Insert adds a mapping; Enter edits it; Delete removes it. Map the exact remote board name to a local JAM message base path (without .jhr/.jdt extensions). Read-only mappings receive messages but do not export local posts. Esc returns to the link. Save board settings to persist changes.
zconnect_link_editor=ZCONNECT link
zconnect_area_editor=ZCONNECT area mapping
zconnect_form_keys=Up/Down: field  Left/Right: choice  F1: help  Esc: back
zconnect_link_keys=Up/Down: field  Enter: profile  F2: areas  F1: help  Esc: back
zconnect_links_keys=Ins: add  Enter: edit  Del: delete  F2: areas  F1: help  Esc: back
zconnect_areas_keys=Ins: add  Enter: edit  Del: delete  F1: help  Esc: back
zconnect_yes=Yes
zconnect_no=No
zconnect_enabled=Enabled
zconnect_enabled-status=Enable or disable the separate ZCONNECT network.
zconnect_enabled-help=Use Space or Left/Right to toggle. Set a fully qualified local system name and configure links before using the mailer. Enabling also selects zconnect.toml if the configuration path is empty.
zconnect_local_system=Local system (FQDN)
zconnect_local_system-status=Fully qualified local system name, e.g. bbs.example.org.
zconnect_local_system-help=Enter your own system's fully qualified domain name, as agreed with your peer. This identifies your board in ZCONNECT exchanges; it is not an FTN address or a URL.
zconnect_local_user=Local user
zconnect_local_user-status=Local ZCONNECT user identity (default: sysop).
zconnect_local_user-help=Enter the local user name used to identify this system in ZCONNECT exchanges. The default is sysop; remote login credentials are configured separately per link.
zconnect_config_file=Configuration file
zconnect_config_file-status=Separate settings file; an empty value defaults to zconnect.toml.
zconnect_config_file-help=Choose where ZCONNECT settings will be saved. Relative paths are relative to the board root. Clearing this field restores zconnect.toml on edit; it does not discard settings. Save board settings to write the file.
zconnect_inbound=Inbound directory
zconnect_inbound-status=Directory for received ZCONNECT packets.
zconnect_inbound-help=Choose the inbound packet spool. Relative paths are resolved against the board root. Keep it separate from outbound packets and local JAM message bases.
zconnect_outbound=Outbound directory
zconnect_outbound-status=Directory for outgoing ZCONNECT packets.
zconnect_outbound-help=Choose the outbound packet spool. Relative paths are resolved against the board root. Keep it separate from inbound packets and local JAM message bases.
zconnect_id=Link ID
zconnect_id-status=Unique identifier for this remote system.
zconnect_id-help=Enter a unique, nonempty link identifier. Use a stable name to select this peer in the mailer. This is separate from the TCP host and remote login name.
zconnect_host=Host
zconnect_host-status=Remote TCP hostname or IP address, without a URL scheme.
zconnect_host-help=Enter the dial hostname, DNS alias or IP address, without telnet:// or a port. It need not match the peer's SYS display name. Leave empty for offline exchange only.
zconnect_remote_system=Expected peer SYS
zconnect_remote_system-status=Optional expected peer display name; empty disables the name check.
zconnect_remote_system-help=Optionally enter the expected peer SYS display name (up to 255 printable ASCII characters, no line breaks). Matching ignores ASCII case. Empty accepts any nonempty peer SYS. This is not the dial host or cryptographic authentication; use a trusted network or secure tunnel.
zconnect_port=TCP port
zconnect_port-status=Remote TCP port, 1–65535 (default: 23).
zconnect_port-help=Set the peer's TCP listening port. The default is 23. Only values from 1 to 65535 are accepted.
zconnect_username=Username
zconnect_username-status=Remote login account for this link.
zconnect_username-help=Our system/account name assigned by the peer, sent as SYS during negotiation and as JANUS Systemname. Empty uses the local fully qualified system name. This does not change outgoing message addresses.
zconnect_password=Password
zconnect_password-status=Remote login password; masked on screen.
zconnect_password-help=Enter the remote account password. It is masked in the editor but stored in cleartext in the configuration and sent in cleartext over Telnet. Protect the file permissions and use a trusted network or secure tunnel.
zconnect_login=Login profile
zconnect_login-status=Enter: choose zconnect, janus or direct (default: zconnect).
zconnect_login-help=Press Enter, use Up/Down and confirm with Enter to select the profile agreed with your peer: zconnect, janus or direct. Esc cancels the choice. Direct is for a peer that starts the protocol without an interactive login. This is a login profile, not an FTN transport.
zconnect_timeout=Timeout (seconds)
zconnect_timeout-status=Connection/protocol timeout in seconds (1-3600; default: 60).
zconnect_timeout-help=Set the connection/protocol timeout from 1 to 3600 seconds (default: 60). The configured value is used without a 30-second cap. Separate finite login/transfer deadlines and retry limits still apply.
zconnect_remote_board=Remote board
zconnect_remote_board-status=Exact remote board/area name used by this peer.
zconnect_remote_board-help=Enter the remote ZCONNECT board name for this mapping. Use the name agreed with the peer, not a local conference number. Map each remote board only once per link.
zconnect_local_area=Local JAM base
zconnect_local_area-status=Local JAM message base path, without file extensions.
zconnect_local_area-help=Enter the local JAM base path, for example messages/general (not messages/general.jhr). Relative paths are resolved against the board root. This must refer to the intended local message area.
zconnect_read_only=Read-only
zconnect_read_only-status=Receive only; do not export local messages for this mapping.
zconnect_read_only-help=Use Space or Left/Right to toggle. When enabled, messages can be imported from the remote board, but local messages will not be exported to it.

fido_config_title=Fido Configuration

fido_menu_processing=Fido Configuration
fido_menu_tosser=Tosser Configuration
fido_menu_nodes=Node Configuration
fido_menu_addresses=System Address
fido_menu_directories=File & Directory Configuration
fido_menu_routing=Routing Configuration
fido_menu_freq_paths=FREQ Path List
fido_menu_freq_restrictions=FREQ Restrictions
fido_menu_freq_magic=FREQ Magic Names
fido_menu_freq_deny=FREQ Deny Nodelist

fido_freq_title=Fido FREQ restrictions
fido_freq_enabled=Answer File Requests
fido_freq_enabled-status=Whether a node may ask this board for files
fido_freq_enabled-help=
    # Answer File Requests

    A file request names files instead of downloading them through the board.
    While this is off, requests are left where they are and nothing is sent.

fido_freq_session_kbytes=Session Max Bytes
fido_freq_session_kbytes-status=How much one request may take away, in kilobytes (0=unlimited)
fido_freq_session_kbytes-help=
    # Session Max Bytes

    A request stops once the files it asked for reach this size. PCBoard named
    the field bytes but counted it in kilobytes, and so does this one, so the
    figure a board was set to keeps its meaning after an import.

fido_freq_daily_kbytes=Daily Max Bytes
fido_freq_daily_kbytes-status=How much one node may take away each day, in kilobytes (0=unlimited)
fido_freq_daily_kbytes-help=
    # Daily Max Bytes

    All requests from one node count toward this limit until the date changes.
    Like the session figure it is counted in kilobytes.

fido_freq_path_title=FREQ Path Configuration
fido_freq_path_editor=FREQ Path
fido_freq_header_path=Path
fido_freq_header_password=Password
fido_freq_header_file=File
fido_freq_header_magic=Magic Name
fido_freq_header_node=Node

fido_freq_path=Path
fido_freq_path-status=A directory requests may be answered from
fido_freq_path-help=
    # Path

    Only what lies directly in one of these directories can be asked for. A
    request naming anything else, or trying to reach out of them, is refused.

fido_freq_password=Password
fido_freq_password-status=Password a node must give to reach this (BLANK=open to all)
fido_freq_password-help=
    # Password

    While this is set, only a request carrying the same password is answered
    from here. A node writes it after the file name.

fido_freq_magic_title=Fidonet Magic Names Editor
fido_freq_magic_editor=FREQ Magic Name
fido_freq_magic=Magic Name
fido_freq_magic-status=The name a node asks for
fido_freq_magic-help=
    # Magic Name

    A name that stands for a file of your choosing, so the asking side never
    has to know what the file is really called. FILES and NODEDIFF are the
    names fidonet expects.

fido_freq_file=File
fido_freq_file-status=The file the magic name hands out

fido_freq_deny_title=FREQ Deny Nodelist Configuration
fido_freq_deny_editor=Denied Node
fido_freq_node=Node
fido_freq_node-status=A node that gets nothing it asks for
fido_freq_node-help=
    # Node

    The address of a node whose requests are always refused, whatever it asks
    for and whatever password it brings.


fido_processing_title=Fido Processing Configuration

fido_enabled=Enable Fido Processing
fido_enabled-status=Take this board on or off the Fido network
fido_enabled-help=
    # Enable Fido Processing

    Turns polling, importing and exporting on or off without losing the system
    addresses, node configuration or paths.

fido_import_after_xfer=Import Immediately After File Transfers
fido_import_after_xfer-status=Toss the inbound when a call has ended
fido_import_after_xfer-help=What the link handed over is read into the message bases straight away instead of waiting for the next toss.

fido_process_in=Allow Node to Process Incoming Packets
fido_process_in-status=Read the mail waiting in the inbound
fido_process_in-help=When this is off nothing is read out of the inbound, which is how a board is taken out of the network without losing what arrives.

fido_process_out=Allow Node to Export Mail
fido_process_out-status=Pack what was written here for the links
fido_process_out-help=When this is off nothing written on this board leaves it.

fido_dial_out=Allow Node to Dial Out
fido_dial_out-status=Allow this board to call the links
fido_dial_out-help=A board that is only ever called leaves this off.

fido_process_orphan=Process Orphan Packets
fido_process_orphan-status=Read packets addressed to another system
fido_process_orphan-help=A hub reads mail that is not addressed to it, a leaf node has no business doing so. Packets for somebody else are left in the inbound while this is off.

fido_log_level=Fido Logging Level
fido_log_level-status=How much of the mailer's operation is reported
fido_log_level-help=
    # Fido Logging Level

    Normal reports warnings and errors. Detailed also reports regular mailer
    activity. Debug includes protocol details and is useful while diagnosing a
    new or failing node.

fido_log_level_normal=Normal
fido_log_level_detailed=Detailed
fido_log_level_debug=Debug

fido_default_zone=Default Zone
fido_default_zone-status=The zone a two dimensional packet is completed with
fido_default_zone-help=An old packet leaves the zone at zero and only the sysop knows which network it meant.

fido_default_net=Default Net
fido_default_net-status=The net a two dimensional packet is completed with
fido_default_net-help=
    # Default Net

    The net number used to complete an address that arrives without one, which
    older two dimensional packets do.

fido_tosser_title=Fido Tosser Configuration

fido_enable_routing=Enable Inbound Routing
fido_enable_routing-status=Route packets addressed to another system
fido_enable_routing-help=Uses Routing Configuration to place a packet in its next-hop node's outbound instead of importing it here.

fido_check_dupe_path=Check for Dupes using Message Path
fido_check_dupe_path-status=Drop a message whose path already names this board
fido_check_dupe_path-help=A message that has been here before has come back the long way around, which the id check misses when the message carries no id.

fido_check_dupe_msg_id=Check for Dupes using MSGID
fido_check_dupe_msg_id-status=Drop a message whose id was seen in the area before
fido_check_dupe_msg_id-help=A message travels several ways through a network and arrives more than once. The message id is what tells the copies apart.

fido_msgs_to_track=Number of Messages to Track for Dupes
fido_msgs_to_track-status=How far back the duplicate check looks, 0 for the whole area
fido_msgs_to_track-help=A busy area holds a long list of message ids, and reading all of them costs time on every run.

fido_auto_add_files=Auto Add File Areas
fido_auto_add_files-status=Create file directories for unknown TIC area tags
fido_auto_add_files-help=After checking the source, password, size and checksum, create a file directory in the selected conference. Disabled by default; unknown TICs and payloads then remain in inbound. Use Secure Netmail and link TIC passwords to restrict incoming file echoes. New directories use default access permissions.
fido_auto_add_file_conference=Add File Areas To Conference
fido_auto_add_file_conference-status=Conference number for new file areas, starting at 0
fido_auto_add_file_conference-help=The conference must exist and have a directory-list file configured. Its file directories are saved before an incoming file is moved. This setting is independent of message area auto-add.
fido_new_file_areas=New File Areas
fido_new_file_areas-status=Root directory for automatically created file echoes
fido_new_file_areas-help=Defaults to ftn/files relative to the board root. Each tag gets a separate subdirectory. Used only when Auto Add File Areas is enabled.

fido_auto_add=Auto Add Fido Areas
fido_auto_add-status=Make an area out of a tag no area carries
fido_auto_add-help=Without this a message for an unknown tag is counted and dropped.

fido_auto_add_conference=Add To Conference
fido_auto_add_conference-status=The conference an area added that way belongs to
fido_auto_add_conference-help=
    # Add To Conference

    The conference that receives areas the tosser adds by itself, so newly
    offered areas end up somewhere known instead of at random.

fido_pass_thru=Enable PassThru's
fido_pass_thru-status=Hand an area on without storing it here
fido_pass_thru-help=A hub feeds its downlinks areas it does not read itself. The message is offered to every link that asked for the tag and has not seen it yet.

fido_make_response=Generate Response Messages
fido_make_response-status=Send AreaFix results and failures back by netmail
fido_make_response-help=AreaFix commands are still processed while this is off, but no result netmail is generated.

fido_area_fix_forwarding=Enable AreaFix Forwarding
fido_area_fix_forwarding-status=Forward unknown AreaFix subscriptions to an upstream node
fido_area_fix_forwarding-help=The first other configured node receives the forwarded request. Put the uplink before downlinks in Node Configuration.

fido_auto_add_passthru=Auto Add Fido Areas as PassThru's
fido_auto_add_passthru-status=Create a passthru subscription for an unknown AreaFix tag
fido_auto_add_passthru-help=Requires Enable PassThru's. The tag is added to the requesting node without creating a local message base.

fido_re_address=Re-Address Routed Packets
fido_re_address-status=Address a routed packet to its next-hop node
fido_re_address-help=Without this the original final destination remains in the packet header. The bundle is still queued for the next hop.

fido_route_echo_mail=Route Echo Mail
fido_route_echo_mail-status=Use Routing Configuration for outbound echo packets
fido_route_echo_mail-help=When a destination node has a route, its echomail bundle is placed in the next-hop node's outbound.

fido_secure=Secure Netmail
fido_secure-status=Keep netmail from an unconfigured node apart
fido_secure-help=
    Netmail from a packet whose originating FTN address does not match a
    configured node goes to the Secure Netmail base. This mirrors PCBoard's
    ~FIDO~ node records: the sender's node is checked, not the recipient name.
    An address is only what the packet claims, so give a node that matters a
    packet password under Node Configuration.

fido_sysop_change=Change SYSOP to FIDO_SYSOP on Import
fido_sysop_change-status=Keep generic SYSOP mail from setting the board sysop's waiting flag
fido_sysop_change-help=
    # Change SYSOP to FIDO_SYSOP

    Fido mail often comes in generically addressed to SYSOP. Re-addressing it to
    FIDO_SYSOP avoids setting the board sysop's mail-waiting flag in echo areas.

fido_directory_title=Fido Directory Configuration

fido_inbound=Incoming Packets
fido_inbound-status=Where a call drops what it received
fido_inbound-help=
    # Incoming Packets

    The directory where a call leaves what it brought, until the tosser reads it
    into the message bases.

fido_outbound=Outgoing Packets
fido_outbound-status=Where mail waits for the next call
fido_outbound-help=
    # Outgoing Packets

    The directory where mail waits for the next call to a node. Anything sitting
    here has not been delivered yet.

fido_netmail=Netmail Base
fido_netmail-status=The message base arriving netmail is written to
fido_netmail-help=
    # Netmail Base

    The message base that arriving netmail is written to, the private mail
    between systems rather than the echoed conferences.

fido_bad_netmail=Secure Netmail Base
fido_bad_netmail-status=Where netmail from an unconfigured node goes
fido_bad_netmail-help=Only used while Secure Netmail is on.

fido_bad_packets=Dir to store Bad Packets
fido_bad_packets-status=Where a packet that could not be read is put aside
fido_bad_packets-help=
    # Dir to store Bad Packets

    A packet the tosser cannot read is moved here and named in the report. It
    would otherwise stay in the inbound and be retried, and complained about,
    on every run. A wrong packet password and a damaged file are the usual
    reasons for one to land here.

fido_new_areas=New Areas
fido_new_areas-status=Where the base of an added area is created
fido_new_areas-help=Only used while Auto Add Fido Areas is on.

fido_nodelist=Nodelist
fido_nodelist-status=The nodelist this board looks systems up in (BLANK=none)
fido_nodelist-help=
    # Nodelist

    The list every fidonet network publishes of the systems in it. A node that
    is configured without a host of its own is looked up here, so its host and
    port do not have to be copied by hand.

    Point it at the list itself, not at a compiled index; it is read as it
    stands. Leave it empty and every node has to name its own host.

fido_address_title=Fidonet Address Configuration
fido_address_editor=Address
fido_address_header_node=Node
fido_address_header_primary=Default
fido_address_header_domain=Domain

fido_address_node=Node
fido_address_node-status=One address this board answers to, as zone:net/node[.point]
fido_address_invalid=Enter a complete address with a non-zero zone, net and node

fido_address_domain=Domain
fido_address_domain-status=The network the address belongs to, sent after an '@' in binkp

fido_node_title=Fidonet Node Configuration
fido_node_editor=Node
fido_node_header_node=Node
fido_node_header_host=Host
fido_node_header_areas=Areas

fido_node_node=Node
fido_node_node-status=The address of the system to exchange mail with

fido_node_domain=Domain
fido_node_domain-status=The network this node belongs to

fido_node_host=Host
fido_node_host-status=Where to call the node

fido_node_port=Port
fido_node_port-status=The binkp port, 24554 unless the node says otherwise

fido_node_password=Session Password
fido_node_password-status=What the node expects to hear when a call is made

fido_node_packet_password=Packet Password
fido_node_packet_password-status=The eight characters a packet from this node has to carry
fido_node_packet_password-help=
    # Packet Password

    The eight characters a packet from this node has to carry, and the ones
    packets sent to it are stamped with. A packet claiming this node's address
    without them is left in the inbound. Leave it empty and packets are taken as
    they come, which is what PCBoard did when the ~FIDO~ record had no password.

fido_node_areafix_password=AreaFix Password
fido_node_areafix_password-status=Password expected in AreaFix request subjects from this node
fido_node_areafix_password-help=Leave empty to accept an empty AreaFix subject. This is separate from the binkp session and packet passwords.

fido_node_areas=Areas
fido_node_areas-status=The echo tags this node carries, separated by spaces
fido_node_areas-help=
    # Areas

    The echo tags this node carries. Mail written here is offered to a node only
    for the areas it asked for, and to every node that asked. Leave it empty and
    the node gets no echomail.

fido_origin=Origin
fido_origin-status=The line appended to echomail written in an area that names no origin of its own
fido_origin-help=
    # Origin

    The line appended to every echomail message written on this board. Custom in
    fidonet is the board name and how to reach it, and some networks insist on
    one, so set it before scanning for the first time.

    PCBoard listed an origin per range of conferences here. An area carries its
    own instead, as Fido Origin in the area editor, and this is the line every
    area that names none of its own uses.

fido_route_title=Fidonet Routing Configuration
fido_route_editor=Route
fido_route_header_destination=Destination
fido_route_header_via=Via
fido_route_destination=Destination
fido_route_destination-status=Final FTN address matched by this route
fido_route_via=Via Node
fido_route_via-status=Configured node which receives the packet as its next hop
fido_route_via-help=The address must also exist in Node Configuration.

qwk_settings_title=QWK Settings

qwk_bbs_label=BBS Information
qwk_bbs_name=Name
qwk_bbs_name-status=BBS Name
qwk_bbs_name-help=
    # Name

    The board name written into the QWK packets callers download, which is how
    their offline reader labels this board.

qwk_bbs_city_and_state=City and State
qwk_bbs_city_and_state-status=BBS City and State
qwk_bbs_city_and_state-help=
    # City and State

    Where the board is, as written into the QWK packet.

qwk_bbs_phone_number=Phone
qwk_bbs_phone_number-status=BBS Phone
qwk_bbs_phone_number-help=
    # Phone

    The phone number written into the QWK packet. Leave it empty on a board that
    is only reached over the network.

qwk_bbs_sysop_name=Sysop
qwk_bbs_sysop_name-status=BBS Sysop
qwk_bbs_sysop_name-help=
    # Sysop

    The sysop name written into the QWK packet.

qwk_bbs_id=ID
qwk_bbs_id-status=BBS ID
qwk_bbs_id-help=
    # ID

    The short identifier of the board, up to eight characters. It becomes the
    name of the packet, so it should be unique among the boards a caller reads.

qwk_files_label=QWK Files

qwk_welcome_screen=Welcome Screen
qwk_welcome_screen-status=QWK Welcome Screen
qwk_welcome_screen-help=
    # Welcome Screen

    The screen packed into the QWK packet as its welcome, shown by the caller's
    offline reader.

qwk_goodbye_screen=Goodbye Screen
qwk_goodbye_screen-status=QWK Goodbye Screen
qwk_goodbye_screen-help=
    # Goodbye Screen

    The screen packed into the QWK packet as its goodbye.

qwk_news_sceen=News Screen
qwk_news_sceen-status=QWK News Screen
qwk_news_sceen-help=
    # News Screen

    The news packed into the QWK packet, so a caller who only reads offline still
    sees what is going on.

message_box_info_title= Information 
message_box_warning_title= Warning 
message_box_error_title= Error 
message_box_dismiss= Press ENTER 
no_file_name_given=No file name has been configured for this entry.

event_runtime_picker_title = Event Monitor
event_runtime_picker_keys = ↑↓ Select  Enter Run now  F5/R Refresh history  Esc Back
event_runtime_event = Event
event_runtime_enabled_column = Enabled
event_runtime_mode_column = Execution / mode
event_runtime_next_column = Candidate
event_runtime_candidate = Next schedule candidate
event_runtime_schedule_off = Automatic scheduling is off.
event_runtime_event_off = This event is disabled for automatic scheduling.
event_runtime_invalid = Invalid event settings
event_runtime_no_days = No weekdays selected.
event_runtime_wrong_day = Today is not a selected weekday.
event_runtime_window_ended = Today's latest-start window has ended.
event_runtime_window_waiting = Due maintenance window; waiting (runtime snapshot).
event_runtime_unnamed = Event
event_runtime_result_column = Last result
event_runtime_enabled = Yes
event_runtime_disabled = No
event_runtime_maintenance = Maintenance
event_runtime_online = Online
event_runtime_fixed = Fixed
event_runtime_slide = Slide
event_runtime_idle = Idle
event_runtime_long = Running long
event_runtime_pending = Pending
event_runtime_success = Success
event_runtime_nonzero = Nonzero exit
event_runtime_spawn_error = Spawn error
event_runtime_wait_error = Wait error
event_runtime_interrupted = Interrupted
event_runtime_skipped_busy = Skipped: busy
event_runtime_expired = Expired
event_runtime_superseded = Superseded
event_runtime_queued_active = Queued / active
event_runtime_history_title = Runs
event_runtime_detail_keys = PgUp Older  PgDn Newer  ←→ Scroll details  L Output
event_runtime_history_error = Cannot read event history
event_runtime_no_history = No recorded runs for this event.
event_runtime_duration = Duration
event_runtime_elapsed = Elapsed
event_runtime_exit_code = Exit code
event_runtime_timing_hint = Timing starts at the journal's attempted start, not proof of process runtime.
    Pending: elapsed; interrupted/wait error or missing times: unknown.
event_runtime_candidate_hint = Candidate is a future schedule slot, not a guaranteed start or backlog.
    Weekdays and daily start windows apply; no calendar date-range settings exist.
event_runtime_manual = Manual
event_runtime_scheduled = Scheduled
event_runtime_log = Log
event_runtime_log_none = No output log recorded for the selected run.
event_runtime_log_missing = Output log or event_logs directory is missing or unreadable.
event_runtime_log_invalid = Invalid output path; only regular files directly under event_logs are allowed.
event_runtime_empty = No events configured.
event_runtime_confirm_title = Confirm Run Event Now
event_runtime_yes = Queue now
event_runtime_no = Cancel
event_runtime_confirm_keys = ←/→/Tab Choose  Enter Confirm  Esc Cancel
event_runtime_manual_help = Manual overrides enabled, global scheduling, days and start/end times.
    Maintenance: Fixed gates/drains immediately; Slide gates and waits.
    Online: Fixed allows callers; Slide waits without closing admission.
    Idle skips if callers are busy. Mode/execution are preserved by the queue.
event_runtime_online_warning = Online shell commands must NOT write live board data, start background
    work or need input. Offline tools and Exit stay blocked until work ends.
event_runtime_queued = Request queued, not yet executed. F5/R refreshes history.
event_runtime_duplicate = This event is already queued or active.
event_runtime_unavailable = Events unavailable: maintenance or scheduler repair required.
event_runtime_changed = Event changed or removed. Refresh and confirm again.
event_runtime_gate_closed = Admission is closed. Offline operator/event work is pending.
event_runtime_failed_hint = Scheduler stopped: repair and restart required; no automatic retry.
    Keep this process running while a command may still be active.
event_runtime_tools_blocked = Offline tools cannot start: callers, queued/active events or maintenance.
event_runtime_exit_blocked = Exit refused: queued/active events or maintenance. Wait for completion; force Exit is not safe either.
event_runtime_scheduler_stopped = Event scheduler terminated unexpectedly. Repair and restart required.

# Menu editor: command and action drafts
mnu_work_actions = Actions
mnu_work_arguments = Arguments
mnu_work_ppe_help = F4 selects only the file. Arguments include their separators; ;; preserves empty arguments. A space is added if no leading separator is supplied. Warning: spaces and ; split tokens; quotes offer no protection. Such paths remain unsafe even in raw mode (F2).
mnu_work_ppe_path_error = The PPE path contains a space or ;. Choose a path without these separators. Quotes do not help. F2 allows raw editing at your own risk.
mnu_work_activation = Activate
mnu_work_selection = Select
mnu_work_trigger = Trigger
mnu_work_apply = Apply
mnu_work_cancel = Discard
mnu_work_new = New
mnu_work_edit = Edit
mnu_work_delete = Delete
mnu_work_duplicate = Duplicate
mnu_work_search = Search
mnu_work_move = Reorder
mnu_work_clear_filter = Clear filter
mnu_work_fields_actions = Fields/actions
mnu_work_raw = Raw/assisted
mnu_work_normal = Normal
mnu_work_highlight = Highlight
mnu_work_empty = No entries. Insert opens a new draft.
mnu_work_list_help = Insert: new draft; Enter: edit; Delete: remove; Ctrl-D: duplicate; /: search; PgUp/PgDn: reorder.
mnu_work_filter_help = Type to filter; arrows select; Enter edits; Esc clears the filter. Reordering is disabled while filtering.
mnu_work_action_keys = Ins: add  Enter: edit  Del: delete  1/2: move  Ctrl-D: copy
    m: menu  p: PPE  d: door  q: quit-menu draft
mnu_work_cat_files = Files
mnu_work_cat_navigation = Navigation
mnu_work_cat_board = Board
mnu_work_cat_text = Text
mnu_work_cat_commands = Commands
mnu_work_type_help = Enter opens types; type to search names/categories; arrows select; Enter confirms; Esc closes.
mnu_work_path_help = Path relative to the board root. F4 opens the file browser.
mnu_work_conference_help = Conference number (starting at 0) or name. Enter opens known conferences; F2 allows raw input.
mnu_work_context_help = Door/directory IDs start at 1 in the runtime conference. Choices require one unambiguous conference; F2 allows raw input.
mnu_work_script_help = Script/survey number, starting at 1, in the runtime conference; not a file path.
mnu_work_text_help = Literal text, including supported PCBoard codes. StuffText variants send this text to the keyboard buffer.
mnu_work_no_parameter_help = This action needs no parameter. Existing raw text is preserved.
mnu_work_raw_help = Raw action parameter. Its meaning depends on the command; F2 switches between raw and assisted input.
mnu_work_trigger_help = Selection runs when highlighted; activation runs when chosen. F10 applies this action; Esc discards it.
mnu_work_charge_use = Charge/use
mnu_work_charge_minute = Charge/minute
mnu_work_charge_help = Nonnegative finite charge; use a decimal point. Zero disables this surcharge.
mnu_work_charge_error = Enter a finite, nonnegative charge using a decimal point.
mnu_work_position_field_help = Zero-based x,y coordinates. Enter or F4 opens the position preview.
mnu_work_position_help = Zero-based x,y coordinates, for example 10,5.
mnu_work_position_error = Enter x,y with both coordinates between 0 and 65535.
mnu_work_preview_error = Display file unavailable; using a blank preview
mnu_work_time_error = Enter a whole number of seconds between 0 and 18446744073709551615.
mnu_work_security_error = Invalid security expression. Correct it before applying.
mnu_work_small_screen = Enlarge the editor area to at least 72x18. F10 applies the draft; Esc discards it.

# Menu editor: general fields, including dynamically requested _status IDs
mnu_general_tab = General
mnu_general_title = Title
mnu_general_title_status = Enter the title of the menu.
mnu_general_display_file = Display file
mnu_general_display_file_status = Menu background path relative to the board root. F4 opens the file browser.
mnu_general_help_file = Help file
mnu_general_help_file_status = Menu help path relative to the board root. F4 opens the file browser.
mnu_general_menu_type = Menu type
mnu_general_menu_type_status = Hotkey submits a single key immediately; Command and Lightbar submit input with Enter. Enter opens the type selection; Esc cancels it.
mnu_general_prompt = Main prompt
mnu_general_prompt_status = Main menu input prompt used by the runtime. Additional language prompts are stored separately but currently ignored at runtime.
mnu_general_force_display = Force display
mnu_general_force_display_status = The force_display flag is saved but ignored by the current menu runtime. Space toggles the stored value; it does not force display at runtime.
mnu_general_pass_through = Pass through
mnu_general_pass_through_status = The pass_through flag is saved but ignored by the current menu runtime. Space toggles the stored value; it does not enable runtime pass-through.
mnu_general_type_hotkey = Hotkey
mnu_general_type_lightbar = Lightbar
mnu_general_type_command = Command
mnu_general_select = Select
mnu_general_cancel = Cancel
mnu_general_move = Fields
mnu_general_browse = Browse
mnu_general_toggle = Toggle
mnu_general_help = Help
mnu_general_runtime_note = Flags force_display/pass_through are saved but ignored at runtime.

# Menu editor: language-specific prompt overrides
mnu_prompts_tab = Additional prompts
mnu_prompts_extension = Language suffix (with dot)
mnu_prompts_text = Prompt text
mnu_prompts_language = Language
mnu_prompts_language_status = Language whose file suffix selects this prompt. F3 accepts a suffix that is not in the board's language list.
mnu_prompts_text_status = Prompt shown instead of the main prompt for that language, including color codes.
mnu_prompts_default = Main prompt (no language, edited on the General page)
mnu_prompts_default_empty = Empty: the menu asks without a prompt of its own.
mnu_prompts_raw = Free suffix
mnu_prompts_delete_entry = { $language }: { $prompt }
mnu_prompts_apply = Apply
mnu_prompts_discard = Discard
mnu_prompts_cancel = Cancel
mnu_prompts_move = Select
mnu_prompts_edit = Edit
mnu_prompts_new = New
mnu_prompts_delete = Delete
mnu_prompts_help = Help
mnu_prompts_edit_title = Edit additional prompt
mnu_prompts_edit_status = Choose the language and the prompt text. Up/Down switches fields, F3 allows a free suffix, F2 or F10 applies, Esc discards. Not used at runtime.
mnu_prompts_status = A language prompt replaces the main prompt for one language, so every entry needs its language. Saved but ignored at runtime.
mnu_prompts_runtime_note = Additional language prompts (e.g. .DEU) are saved but ignored at runtime. Only the main prompt is used; these are not follow-up questions.
mnu_prompts_empty = No additional prompts. Insert opens a new draft.
mnu_prompts_delete_title = Delete additional prompt
mnu_prompts_delete_question = Delete this additional prompt? Enter confirms; Esc cancels.
mnu_prompts_conflict = Additional prompts changed while this dialog was open. Nothing was applied. Cancel and reopen the dialog to use the current data.
mnu_prompts_invalid_extension = Enter a language suffix without whitespace, control characters, commas or slashes; a leading dot is optional.
mnu_prompts_duplicate = This language already has a prompt; a leading dot and letter case do not make it a different one.

# Menu editor: validation
mnu_check_action_position = GotoXY coordinates are malformed or outside the 80x25 preview
mnu_check_display_missing = No regular display/help file found for Graphics, security 0, no language
mnu_check_duplicate = Duplicate ASCII-case-insensitive keyword; the first matching entry wins
mnu_check_empty_action = Empty text/command parameter; the effect may depend on caller tokens
mnu_check_empty_keyword = Empty keyword without autorun or highlighted Enter activation
mnu_check_empty_menu = No commands: the menu runtime cannot safely select an entry
mnu_check_error = Error
mnu_check_fees = Charges must be finite and non-negative
mnu_check_file_missing = Referenced action file is missing or not a regular file
mnu_check_hotkey = A multi-character keyword cannot be typed in Hotkey mode
mnu_check_loop_zero = Loop autorun has a zero interval and can run on every timer check
mnu_check_menu = Menu
mnu_check_no_actions = No actions configured
mnu_check_no_activation = No enabled Activation action; only Selection actions or disabled actions
mnu_check_ok = No issues found by these checks; this is not a runtime guarantee
mnu_check_overlap = Display strings overlap an earlier entry on the same row
mnu_check_parameter = This file action requires a non-empty parameter
mnu_check_position = Position or display width exceeds the 80x25 preview
mnu_check_security_context = Security depends on caller/session data not simulated here
mnu_check_security_invalid = Security expression cannot be safely evaluated as an access condition
mnu_check_survey_number = Script requires a positive, one-based conference survey number, not a filename
mnu_check_untypable = Keyword cannot be entered as one token using the runtime's 13-character input
mnu_check_unused_options = Secondary prompts, force_display or pass_through are configured but not evaluated by the current menu runner
mnu_check_warning = Warning

# Menu editor: read-only preview
mnu_preview_activation = Activation
mnu_preview_allowed = Command security allows
mnu_preview_autorun = Autorun / interval in seconds
mnu_preview_background = Background
mnu_preview_denied = Command security denies
mnu_preview_details = Inspector
mnu_preview_disabled = Disabled; no operation
mnu_preview_entry = Entry
mnu_preview_fees = Charges per use / per minute; not charged
mnu_preview_file_limit = Background exceeds the 1 MiB preview limit
mnu_preview_format = Executable, animation, binary or graphical format is not previewed
mnu_preview_help =
    This preview never executes actions, starts programs, stuffs input or charges an account.
    Arrows use the runtime's positional navigation. Ctrl+arrows cycle all entries; Home/End select the first/last entry. Alt+arrows pan the background outside the issues panel.
    Command/Lightbar input is submitted with Enter; Hotkey input is submitted immediately. Local keywords use the first ASCII-case-insensitive exact match, not abbreviations.
    Enter shows the selected command's static action plan. Without typed input, runtime activation requires a non-empty highlighted string.
    F2 opens/closes issues. Up/Down select an issue; Enter selects its command. PgUp/PgDn scroll complete text, including long individual issues.
    F3 opens the inspector. F4 switches normal/highlight display. F5 reloads the background and checks.
    F6/F7 decrease/increase security; Ctrl changes it by 10. Tab/Shift+Tab switch tabs. Escape remains an application command.
mnu_preview_highlight = Highlight text
mnu_preview_invalid = Invalid security expression
mnu_preview_issues = Issues
mnu_preview_reload = Reload
mnu_app_back = Back
mnu_app_save_anyway = Save anyway
mnu_app_scroll = Scroll
mnu_prompts_field = Field
mnu_preview_load_error = Background could not be loaded
mnu_preview_lock_error = Shared menu or board data is unavailable; no plan can be generated
mnu_preview_no_match = No local exact match. Global commands, doors and remembered-command expansion are not simulated.
mnu_preview_normal = Normal text
mnu_preview_not_activated = Inspection only; no runtime Enter activation
mnu_preview_prompt = Main prompt
mnu_preview_read_only = READ ONLY - no execution
mnu_preview_regular_file = Background must be a regular file
mnu_preview_render_note = Static ANSI/PCB/Avatar text import with CP437 conversion. The 80x25 canvas is cropped, not scaled. Menu strings use PCB @X colors; inline ANSI controls are shown inertly. Runtime macros, mixed ANSI/PCB semantics, fonts and graphics are not fully emulated. The prompt uses a separate row; secondary prompts are inspector-only.
mnu_preview_scope = Limited: Graphics, no language; caller/session context is not simulated.
mnu_preview_secondary = Additional prompt, not evaluated
mnu_preview_security = Security
mnu_preview_selection = Selection
mnu_preview_selection_note = The runtime invokes Selection actions on lightbar selection, including initial selection, without the command-level admission check. Individual action checks may still apply. This preview only describes them.
mnu_preview_selection_only = Selection event only; not an Activation action
mnu_preview_title = Preview / Test
mnu_preview_trace = Read-only trace
mnu_preview_trace_empty = Press Enter to inspect actions. Nothing is executed.
mnu_preview_trace_note = This is a configured action list, not a simulated execution result. Action-specific permissions, conference state, billing, nested commands, logoff and other control flow are not evaluated. Autoruns are listed but never scheduled.
mnu_preview_type = Menu type
mnu_preview_unknown = Unknown; caller/session context required

# Menu editor: application actions and save protection
mnu_app_save = Save
mnu_app_undo = Undo
mnu_app_redo = Redo
mnu_app_tabs = Tabs
mnu_app_quit = Quit
mnu_app_saved = Menu saved
mnu_app_save_error = Could not save menu; your changes remain open
mnu_app_issues = Review issues before saving. F8 saves anyway, Esc returns to editing.
mnu_app_new = New menu; not saved yet
mnu_app_help =
    # Menu editor

    Ctrl-S saves without closing, Ctrl-Z and Ctrl-Y undo and redo completed
    edits, F9 opens Preview / Test, Tab changes tabs and Esc quits.

    Dialogs own their apply and cancel keys: commands and actions apply with
    F10, language prompts with F2 or F10, and Esc discards the current draft.
    Apply a draft before saving the file; while a draft, choice list or file
    browser is open, Ctrl-S does not reach the editor.

    Saving checks the menu first. Issues are advisory: F8 saves anyway, Esc
    returns to editing. A save is refused if the file changed on disk.

    Up and Down scroll this help, Esc closes it.
mnu_app_confirm_title = Save menu
mnu_app_external_change = The destination changed outside this editor. Save refused; changes remain open.
mnu_app_exists = The destination already exists; --create will not overwrite it.

recovery_title = Email password recovery
board_config_general = General Settings
board_config_recovery = Password Recovery
recovery_enabled = Enable password recovery
recovery_enabled-status = Default OFF; changes failed-login dialogue
recovery_enabled-help =
    # Email password recovery

    OFF by default. After three wrong normal login passwords, recovery is
    offered only to eligible users with a valid saved email address.

    - Sends a temporary password only to that saved address
    - Excludes sysops, disabled/deleted accounts and unhashed passwords
    - Requires Argon2/BCrypt passwords and configured TLS SMTP
    - Changes login PPE/KBDSTUF dialogue; direct PPEs are unchanged

    The temporary password requires a password change, then a fresh login.
    The old password stays valid until the new password is saved.

    Saving recovery as OFF revokes pending temporary passwords.
    Recovery does not unlock accounts. Use SSH or TLS for login.
recovery_smtp_host = SMTP host
recovery_smtp_host-help =
    # SMTP host

    Enter the mail server used to send recovery messages.
    SMTP configuration is required when recovery is enabled.

    - Use the hostname supplied by your mail provider
    - The server must support verified TLS; no plaintext fallback
    - Set its port and TLS mode in the separate fields

    SMTP failures do not prevent normal login.
recovery_smtp_port = SMTP port
recovery_smtp_port-help =
    # SMTP port

    Enter the port supplied by your mail provider.
    The port must match the selected TLS mode.

    - 587: normally mandatory STARTTLS
    - 465: normally implicit TLS from connection start

    Changing the port does not change the TLS mode automatically.
recovery_implicit_tls = Implicit TLS (otherwise STARTTLS)
recovery_implicit_tls-status = Both modes require verified TLS
recovery_implicit_tls-help =
    # SMTP transport security

    Both settings require TLS with certificate verification.

    - Yes: implicit TLS from connection start, normally port 465
    - No: mandatory STARTTLS, normally port 587
    - Plaintext fallback is never allowed

    Match the mode and port to your provider's settings.
    SMTP TLS is not end-to-end email encryption.
recovery_sender = Sender email address
recovery_sender-help =
    # Sender email address

    Enter one valid email address as the recovery message sender.
    Use an address your SMTP provider permits you to send from.

    - Required when recovery is enabled
    - This is the sender, not the recovery recipient

    Recovery mail goes only to the user's valid saved email address.
recovery_smtp_username = SMTP username
recovery_smtp_username-help =
    # SMTP username

    Enter the username supplied by your SMTP provider.

    - Empty: use an unauthenticated relay
    - Non-empty: authenticate with this username and an SMTP password
    - TLS remains mandatory even without authentication

    The relay must permit sending from this BBS.
recovery_smtp_password = SMTP password
recovery_smtp_password-help =
    # SMTP password

    Enter the SMTP credential directly when authentication is used.

    - Masked on screen, but stored as plaintext in the TOML configuration
    - Protect the configuration file and its backups from other users
    - This is a mail server credential, not a BBS login password

    The legacy environment-variable fallback works only when this direct
    password is empty. Editing this field clears that fallback setting.
recovery_mail_template = Email template file
recovery_mail_template-help =
    # Recovery email template

    Optional UTF-8 plain-text body, at most 64 KiB. Use an absolute path
    or a path relative to the BBS root directory.

    - Empty: automatic English/German text matching the user's locale
    - Configured: the same body for all languages; subject stays automatic
    - F2 edits; F4 browses for a file
    - F3 creates the English default if absent; never overwrites a file

    # Placeholders

    - Optional: { "{{board_name}}" } and { "{{user_name}}" }
    - Required: { "{{password}}" } and { "{{ttl_minutes}}" }

    Explain the mandatory password change and subsequent normal login.
    Invalid template files prevent sending.
recovery_advanced = Advanced
recovery_ttl = Lifetime (minutes)
recovery_ttl-help =
    # Temporary password lifetime

    How long a temporary recovery password remains valid, in minutes.

    - Default: 30 minutes
    - Allowed range: 1–60 minutes
    - An expired temporary password cannot be used

    The old normal password remains valid until a new password is saved.
recovery_cooldown = Request cooldown (minutes)
recovery_cooldown-help =
    # Request cooldown

    Minimum wait between recovery requests for the same account.

    - Default: 10 minutes
    - Allowed range: 1–60 minutes
    - Limits recovery requests only; this is not an account lock

    Normal password login remains available during the wait.
recovery_account_limit = Account sends per hour
recovery_account_limit-help =
    # Account sends per hour

    Limits recovery mail for one account over a rolling hour.

    - Default: 3 sends
    - Allowed range: 1–10 sends
    - Usage is persisted; restarting does not reset the limit

    The request cooldown and board-wide limit also apply.
recovery_board_limit = Board sends per hour
recovery_board_limit-help =
    # Board sends per hour

    Limits recovery mail across all accounts over a rolling hour.

    - Default: 50 sends
    - Allowed range: 1–500 sends
    - Usage is persisted; restarting does not reset the limit

    This shared limit applies in addition to each account's limits.
recovery_attempts = Verification attempts
recovery_attempts-help =
    # Temporary password attempts

    Limits attempts to verify a temporary recovery password.

    - Default: 5 attempts
    - Allowed range: 1–10 attempts
    - Applies only to temporary passwords, not normal login passwords

    Exhausting these attempts does not lock normal password login.
recovery_timeout = SMTP timeout (seconds)
recovery_timeout-help =
    # SMTP timeout

    Maximum time allowed for the SMTP send operation.

    - Default: 15 seconds; allowed range: 1–30 seconds
    - No automatic retries or retry queue
    - An ambiguous SMTP result is recorded as unknown, not success

    Each request produces exactly one sanitized outcome log entry.
    SMTP failures or timeouts do not prevent normal login.
recovery_invalid = Recovery needs Argon2/BCrypt, valid SMTP sender/host/port, a password for SMTP authentication, and limits within the displayed ranges. Correct the settings or turn recovery off.
