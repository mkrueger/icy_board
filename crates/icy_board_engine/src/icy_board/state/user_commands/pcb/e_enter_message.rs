use crate::datetime::IcbDate;
use crate::icy_board::conferences::ConferenceType;
use crate::icy_board::state::ppl_message::MessageHeader;
use crate::icy_board::state::user_commands::mods::messagereader::message_security::set_security_kind;
use crate::{Res, icy_board::state::IcyBoardState};

use crate::icy_board::{
    icb_text::IceText,
    state::{
        NodeStatus,
        functions::{MASK_ALPHA, MASK_ASCII, MASK_PWD, display_flags},
    },
    user_base::ConferenceFlags,
};
use bstr::BString;
use chrono::{DateTime, Utc};
use jamjam::jam::{
    attributes,
    msg_header::{MessageSubfield, SubfieldType},
};

/// `PCBoard` treats conference types 3 and 4 as "internet" for the routing,
/// newsgroup and follow-up questions.
fn is_usenet(conference_type: &ConferenceType) -> bool {
    matches!(conference_type, ConferenceType::UsnetModeratedNewsgroup | ConferenceType::UsnetPublicNewsgroup)
}

/// Message options gathered from the security/return-receipt/echo prompts.
pub(super) struct MessageOptions {
    pub(super) attributes: u32,
    pub(super) password: Option<String>,
    pub(super) packout_date: Option<DateTime<Utc>>,
    pub(super) sub_fields: Vec<MessageSubfield>,
}

// Match each word, not an entire multiword name as one Soundex token.
fn soundex_name(name: &str) -> Vec<String> {
    name.split_whitespace()
        .map(|word| {
            let mut letters = word.chars().filter(char::is_ascii_alphabetic).map(|ch| ch.to_ascii_uppercase());
            let Some(first) = letters.next() else { return String::new() };
            let code = |ch| match ch {
                'B' | 'F' | 'P' | 'V' => '1',
                'C' | 'G' | 'J' | 'K' | 'Q' | 'S' | 'X' | 'Z' => '2',
                'D' | 'T' => '3',
                'L' => '4',
                'M' | 'N' => '5',
                'R' => '6',
                _ => '0',
            };
            let mut result = first.to_string();
            let mut previous = code(first);
            for ch in letters {
                if ch == 'H' || ch == 'W' {
                    continue;
                }
                let digit = code(ch);
                if digit != '0' && digit != previous {
                    result.push(digit);
                }
                previous = digit;
                if result.len() == 4 {
                    break;
                }
            }
            while result.len() < 4 {
                result.push('0');
            }
            result
        })
        .collect()
}

impl IcyBoardState {
    pub async fn enter_message(&mut self) -> Res<()> {
        if let Err(error) = self.enter_message_with_defaults(None, "", false, &mut None).await {
            if error.is::<super::message_attachment::MessageCreditDenied>() {
                return Ok(());
            }
            if error.is::<super::message_attachment::MessagePersistedError>() {
                return Err(error);
            }
            self.press_enter().await?;
            return Err(error);
        }
        Ok(())
    }

    pub(crate) async fn enter_message_with_defaults(
        &mut self,
        header: Option<&MessageHeader>,
        initial_text: &str,
        skip_header_prompts: bool,
        saved: &mut Option<crate::icy_board::state::ppl_message::PplMessage>,
    ) -> Res<()> {
        if self.session.current_conference.is_read_only {
            self.display_text(
                IceText::ConferenceIsReadOnly,
                display_flags::NEWLINE | display_flags::LFBEFORE | display_flags::BELL,
            )
            .await?;
            return Ok(());
        }
        // Per-conference security level required to enter a message (ReqLevelToEnter).
        let write_sec = self.session.current_conference.sec_write_message.clone();
        if !self.check_sec("E", &write_sec).await? {
            return Ok(());
        }
        if let Some(area) = self
            .session
            .current_conference
            .areas
            .as_ref()
            .and_then(|areas| areas.get(self.session.current_message_area))
            .cloned()
        {
            if area.is_read_only {
                self.display_text(IceText::ConferenceIsReadOnly, display_flags::NEWLINE).await?;
                return Ok(());
            }
            if !self.check_sec("E", &area.req_level_to_enter).await? {
                return Ok(());
            }
        }
        self.set_activity(NodeStatus::EnterMessage).await;
        let (from, to, subject, options) = if skip_header_prompts {
            let header = header.ok_or_else(|| std::io::Error::new(std::io::ErrorKind::InvalidInput, "Missing message header"))?;
            let to = header.to.trim();
            let conf = &self.session.current_conference;
            if to.is_empty() || to.eq_ignore_ascii_case("@LIST@") || to.chars().count() > if conf.long_to_names { 120 } else { 25 } {
                return Err(std::io::Error::new(std::io::ErrorKind::InvalidInput, "Expected a single message recipient").into());
            }
            if header.from.chars().count() > 25 || header.subject.chars().count() > 54 || (header.subject.is_empty() && !conf.long_to_names) {
                return Err(std::io::Error::new(std::io::ErrorKind::InvalidInput, "Invalid sender or subject").into());
            }
            if self.recipient_problem(to).await.is_some() {
                return Err(std::io::Error::new(std::io::ErrorKind::InvalidInput, "Unknown or unregistered message recipient").into());
            }
            let private = header.is_private;
            if (private && (to.eq_ignore_ascii_case("ALL") || conf.disallow_private_msgs))
                || (!private && (conf.private_msgs || conf.conference_type == ConferenceType::InternetEmail))
            {
                return Err(std::io::Error::new(std::io::ErrorKind::PermissionDenied, "Message privacy conflicts with the target area").into());
            }
            let mut options = MessageOptions {
                attributes: if private { attributes::MSG_PRIVATE } else { 0 },
                password: None,
                packout_date: None,
                sub_fields: Vec::new(),
            };
            if conf.echo_mail_in_conference {
                options.attributes |= attributes::MSG_TYPEECHO;
                if !private && is_usenet(&conf.conference_type) && !conf.name.is_empty() {
                    options.sub_fields.push(MessageSubfield::new(
                        SubfieldType::FTSKludge,
                        BString::from(format!("NEWSGROUPS: {}", conf.name)),
                    ));
                }
            } else {
                options.attributes |= attributes::MSG_TYPELOCAL;
            }
            (header.from.clone(), to.to_string(), header.subject.clone(), options)
        } else if let Some(fields) = self.prompt_message_header(header).await? {
            fields
        } else {
            return Ok(());
        };

        let mut message = jamjam::jam::JamMessage::default()
            .with_from(from.into())
            .with_to(to.clone().into())
            .with_subject(subject.into())
            .with_text(initial_text.into())
            .with_date_time(Utc::now())
            .with_attributes(options.attributes | attributes::MSG_LOCAL);
        if let Some(password) = options.password {
            message = message.with_password(&password.into());
        }
        if let Some(date) = options.packout_date {
            message = message.with_packout_date(date);
        }
        for field in options.sub_fields {
            message = message.with_sub_field(field);
        }
        if to.contains('@')
            && !to.eq_ignore_ascii_case("@LIST@")
            && !message.header().sub_fields.iter().any(|field| field.field_type() == SubfieldType::AddressD)
        {
            message = message.with_sub_field(MessageSubfield::new(SubfieldType::AddressD, to.into()));
        }
        self.write_message_with_result(
            self.session.current_conference_number as i32,
            self.session.current_message_area as i32,
            message,
            Vec::new(),
            IceText::SavingMessage,
            true,
            !initial_text.is_empty(),
            saved,
        )
        .await?;
        Ok(())
    }

    async fn prompt_message_header(&mut self, header: Option<&MessageHeader>) -> Res<Option<(String, String, String, MessageOptions)>> {
        let from = if let Some(header) = header {
            self.get_message_sender(&header.from).await?
        } else {
            self.session.get_username_or_alias()
        };
        if self.session.is_logoff_requested() {
            return Ok(None);
        }

        // PCBoard joins the arguments into the recipient field and then still
        // asks the question with that name pre-filled. Consuming the token
        // silently would swallow one answer of a PPE that stuffs the whole E
        // sequence.
        let mut to = String::new();
        while let Some(token) = self.session.tokens.pop_front() {
            if !to.is_empty() {
                to.push(' ');
            }
            to.push_str(&token);
        }
        to = to.chars().take(25).collect();
        if let Some(header) = header {
            to = header.to.clone();
        }
        let default_to = if to.trim().is_empty() { "ALL".to_string() } else { to.trim().to_string() };

        let Some(mut to) = self.get_message_recipient(IceText::MessageTo, default_to, false).await? else {
            return Ok(None);
        };

        let mut carbon_fields = Vec::new();
        if to.eq_ignore_ascii_case("@LIST@") {
            let limit = self.session.current_conference.carbon_list_limit;
            if limit > 1 && self.session.current_conference.sec_carbon_copy.session_can_access(&self.session) {
                for _ in 0..limit {
                    let Some(recipient) = self.get_message_recipient(IceText::CarbonList, String::new(), true).await? else {
                        break;
                    };
                    carbon_fields.push(MessageSubfield::new(
                        SubfieldType::FTSKludge,
                        BString::from(format!("ICYBOARD-CARBON-TO: {recipient}")),
                    ));
                }
                if carbon_fields.len() == limit as usize {
                    self.display_text(IceText::CarbonLimitReached, display_flags::NEWLINE).await?;
                }
            }
            if carbon_fields.is_empty() {
                to = "ALL".to_string();
            }
        }

        let subject = self
            .input_field(
                IceText::MessageSubject,
                54,
                &MASK_ASCII,
                "",
                header.map(|header| header.subject.clone()),
                display_flags::NEWLINE | display_flags::LFBEFORE | display_flags::FIELDLEN | display_flags::HIGHASCII,
            )
            .await?;

        if self.session.is_logoff_requested() || (subject.is_empty() && !self.session.current_conference.long_to_names) {
            return Ok(None);
        }

        let to_all = to.eq_ignore_ascii_case("ALL");
        let mut options = if let Some(header) = header {
            self.get_message_options_with_default(to_all, !carbon_fields.is_empty(), Some(header.is_private))
                .await?
        } else {
            self.get_message_options(to_all, !carbon_fields.is_empty()).await?
        };
        options.sub_fields.extend(carbon_fields);
        Ok(Some((from, to, subject, options)))
    }

    pub(crate) async fn get_message_sender(&mut self, default: &str) -> Res<String> {
        let mut from = if default.is_empty() {
            self.session.get_username_or_alias()
        } else {
            default.to_string()
        };
        if self
            .get_board()
            .await
            .config
            .sysop_command_level
            .edit_message_headers
            .session_can_access(&self.session)
        {
            // EDIT HEADER shows the current sender before asking for its replacement.
            self.display_text(IceText::From, display_flags::LFBEFORE).await?;
            self.println(crate::vm::TerminalTarget::Both, &from).await?;
            from = self
                .input_field(
                    IceText::NewInfo,
                    25,
                    &MASK_ASCII,
                    "",
                    Some(from),
                    display_flags::FIELDLEN | display_flags::HIGHASCII | display_flags::NEWLINE,
                )
                .await?;
            if from.is_empty() {
                from = self.session.get_username_or_alias();
            }
        }
        if from.to_ascii_uppercase().contains("@USER@") || from.chars().any(char::is_control) {
            return Err(std::io::Error::new(std::io::ErrorKind::InvalidInput, "Invalid message sender").into());
        }
        Ok(from)
    }

    async fn recipient_problem(&self, to: &str) -> Option<IceText> {
        let board = self.get_board().await;
        let conf = &self.session.current_conference;
        if !board.config.message.validate_to_name
            || conf.echo_mail_in_conference
            || (conf.long_to_names && to.chars().count() > 25)
            || to.eq_ignore_ascii_case("ALL")
            || to.eq_ignore_ascii_case("SYSOP")
        {
            return None;
        }
        let Some(index) = board.users.find_by_name(to) else {
            return Some(IceText::CouldntFindInUsers);
        };
        let conference = self.session.current_conference_number as usize;
        let user = &board.users[index];
        let registered = (conf.allow_aliases || user.name.eq_ignore_ascii_case(to))
            && (conference == 0
                || user
                    .conference_flags
                    .get(&conference)
                    .is_some_and(|flags| flags.contains(ConferenceFlags::Registered)));
        (!registered).then_some(IceText::UserNotRegisteredInConference)
    }

    pub(crate) async fn get_message_recipient(&mut self, prompt: IceText, mut default_to: String, empty_ends: bool) -> Res<Option<String>> {
        'recipient: loop {
            let answer = self
                .input_field(
                    prompt,
                    if self.session.current_conference.long_to_names { 120 } else { 25 },
                    &MASK_ASCII,
                    "",
                    Some(default_to.clone()),
                    display_flags::NEWLINE | display_flags::LFBEFORE | display_flags::FIELDLEN,
                )
                .await?;
            if self.session.is_logoff_requested() || (empty_ends && answer.is_empty()) {
                return Ok(None);
            }
            let mut to = if answer.is_empty() { default_to.clone() } else { answer.trim().to_string() };
            if to.trim().is_empty() {
                if empty_ends {
                    return Ok(None);
                }
                to = "ALL".to_string();
            }
            if to.eq_ignore_ascii_case("@LIST@") {
                if matches!(prompt, IceText::MessageTo) {
                    return Ok(Some("@LIST@".to_string()));
                }
                self.display_text(IceText::InvalidEntry, display_flags::NEWLINE).await?;
                continue;
            }

            let Some(problem) = self.recipient_problem(&to).await else {
                return Ok(Some(to));
            };
            let found = matches!(problem, IceText::UserNotRegisteredInConference);
            self.session.op_text.clone_from(&to);
            self.display_text(problem, display_flags::NEWLINE | display_flags::LFBEFORE).await?;
            let retry = self
                .input_field(
                    if found { IceText::ReEnterUsersName } else { IceText::DoSoundexSearch },
                    1,
                    if found { "CR" } else { "CRS" },
                    "",
                    Some(if found { "R" } else { "S" }.to_string()),
                    display_flags::NEWLINE | display_flags::UPCASE | display_flags::FIELDLEN,
                )
                .await?;
            if retry.eq_ignore_ascii_case("C") {
                return Ok(Some(to));
            }
            if self.session.is_logoff_requested() {
                return Ok(None);
            }
            if !found && (retry.is_empty() || retry.eq_ignore_ascii_case("S")) {
                let conference = self.session.current_conference_number as usize;
                let candidates = {
                    let board = self.get_board().await;
                    let key = soundex_name(&to);
                    board
                        .users
                        .iter()
                        .filter(|user| {
                            conference == 0
                                || user
                                    .conference_flags
                                    .get(&conference)
                                    .is_some_and(|flags| flags.contains(ConferenceFlags::Registered))
                        })
                        .flat_map(|user| {
                            let mut names = vec![user.name.clone()];
                            if self.session.current_conference.allow_aliases && !user.alias.is_empty() {
                                names.push(user.alias.clone());
                            }
                            names
                        })
                        .filter(|name| soundex_name(name) == key)
                        .collect::<Vec<_>>()
                };
                for candidate in candidates {
                    self.session.op_text.clone_from(&candidate);
                    self.display_text(IceText::FoundName, display_flags::NEWLINE | display_flags::LFBEFORE).await?;
                    let choice = self
                        .input_field(
                            IceText::UseFoundName,
                            1,
                            "CRSU",
                            "",
                            Some("U".to_string()),
                            display_flags::NEWLINE | display_flags::UPCASE | display_flags::FIELDLEN,
                        )
                        .await?;
                    if self.session.is_logoff_requested() {
                        return Ok(None);
                    }
                    match choice.as_str() {
                        "C" => return Ok(Some(to)),
                        "R" => {
                            default_to = to;
                            continue 'recipient;
                        }
                        "S" => continue,
                        _ => return Ok(Some(candidate)),
                    }
                }
                let choice = self
                    .input_field(
                        IceText::ReEnterUsersName,
                        1,
                        "CR",
                        "",
                        Some("R".to_string()),
                        display_flags::NEWLINE | display_flags::UPCASE | display_flags::FIELDLEN,
                    )
                    .await?;
                if choice == "C" {
                    return Ok(Some(to));
                }
            }
            default_to = to;
        }
    }

    /// Prompts for message security, return receipt and echo flag, mirroring the
    /// original `PCBoard` flow.
    pub(super) async fn get_message_options(&mut self, to_all: bool, force_private: bool) -> Res<MessageOptions> {
        self.get_message_options_with_default(to_all, force_private, None).await
    }

    pub(super) async fn get_message_options_with_default(&mut self, to_all: bool, force_private: bool, default_private: Option<bool>) -> Res<MessageOptions> {
        let mut options = MessageOptions {
            attributes: 0,
            password: None,
            packout_date: None,
            sub_fields: Vec::new(),
        };

        // Security (getsecurity). Only "receiver only" messages are marked private;
        // password protected messages carry a password but stay public.
        let is_email = self.session.current_conference.conference_type == ConferenceType::InternetEmail;
        let receiver_only = if force_private || self.session.current_conference.private_msgs || is_email {
            true
        } else if self.session.current_conference.disallow_private_msgs {
            false
        } else {
            self.get_message_security(to_all, &mut options, default_private).await?
        };

        if receiver_only {
            options.attributes |= attributes::MSG_PRIVATE;
        }

        self.get_message_delivery_options(to_all, receiver_only, &mut options).await?;
        Ok(options)
    }

    pub(super) async fn get_message_delivery_options(&mut self, to_all: bool, receiver_only: bool, options: &mut MessageOptions) -> Res<()> {
        // Return receipt (getretreceipt) - only for receiver-only messages not addressed
        // to ALL and only if the user's security level allows requesting one.
        if receiver_only && !to_all && self.session.current_conference.sec_request_rr.session_can_access(&self.session) && self.get_ret_receipt().await? {
            options.attributes |= attributes::MSG_RECEIPTREQ;
        }

        // Echo flag (getechoflag) - only asked in conferences that echo mail and don't force it.
        let mut echoed = self.session.current_conference.echo_mail_in_conference;
        if echoed && !self.session.current_conference.force_echomail {
            echoed = self.get_echo_flag().await?;
        }

        if echoed {
            options.attributes |= attributes::MSG_TYPEECHO;
            self.get_routing_info(receiver_only, options).await?;
            self.get_newsgroups(receiver_only, options).await?;
        } else {
            options.attributes |= attributes::MSG_TYPELOCAL;
        }

        Ok(())
    }

    /// Public messages are routed in usenet
    /// style conferences, private ones everywhere else.
    async fn get_routing_info(&mut self, receiver_only: bool, options: &mut MessageOptions) -> Res<()> {
        if !self.session.current_conference.prompt_for_routing {
            return Ok(());
        }
        let wanted = if is_usenet(&self.session.current_conference.conference_type) {
            !receiver_only
        } else {
            receiver_only
        };
        if !wanted {
            return Ok(());
        }
        let route_to = self
            .input_field(IceText::RoutedTo, 60, &MASK_ASCII, "", None, display_flags::NEWLINE | display_flags::FIELDLEN)
            .await?;
        if !route_to.is_empty() {
            options.sub_fields.push(MessageSubfield::new(SubfieldType::AddressD, BString::from(route_to)));
        }
        Ok(())
    }

    /// The newsgroup and follow-up questions only
    /// apply to public messages in a usenet style conference.
    async fn get_newsgroups(&mut self, receiver_only: bool, options: &mut MessageOptions) -> Res<()> {
        if receiver_only || !is_usenet(&self.session.current_conference.conference_type) {
            return Ok(());
        }
        let newsgroup = self
            .input_field(
                IceText::DestNewsGroup,
                60,
                &MASK_ASCII,
                "",
                Some(self.session.current_conference.name.clone()),
                display_flags::NEWLINE | display_flags::FIELDLEN | display_flags::GUIDE,
            )
            .await?;
        if !newsgroup.is_empty() {
            options
                .sub_fields
                .push(MessageSubfield::new(SubfieldType::FTSKludge, BString::from(format!("NEWSGROUPS: {newsgroup}"))));
        }

        let followup = self
            .input_field(
                IceText::FollowupNewsGroup,
                60,
                &MASK_ASCII,
                "",
                None,
                display_flags::NEWLINE | display_flags::FIELDLEN,
            )
            .await?;
        if !followup.is_empty() {
            options
                .sub_fields
                .push(MessageSubfield::new(SubfieldType::FTSKludge, BString::from(format!("FOLLOWUP-TO: {followup}"))));
        }
        Ok(())
    }

    /// Returns `true` when the message is "receiver only" (private).
    async fn get_message_security(&mut self, to_all: bool, options: &mut MessageOptions, default_private: Option<bool>) -> Res<bool> {
        let may_set_date = self
            .get_board()
            .await
            .config
            .sysop_command_level
            .set_pack_out_date_on_messages
            .session_can_access(&self.session);
        loop {
            let input = self
                .input_field(
                    IceText::MessageSecurity,
                    1,
                    if may_set_date { "GNRSDgnrsd" } else { "GNRSgnrs" },
                    "",
                    default_private.map(|private| if private && !to_all { "R" } else { "N" }.to_string()),
                    display_flags::NEWLINE | display_flags::UPCASE | display_flags::LFBEFORE | display_flags::FIELDLEN,
                )
                .await?;

            if self.session.is_logoff_requested() {
                return Ok(false);
            }

            match input.to_ascii_uppercase().chars().next().unwrap_or('N') {
                // Public message
                'N' => return Ok(false),
                // Receiver only (private)
                'R' => {
                    if to_all {
                        self.display_text(
                            IceText::CantProtectMessageToAll,
                            display_flags::NEWLINE | display_flags::LFBEFORE | display_flags::BELL,
                        )
                        .await?;
                        continue;
                    }
                    if self.session.current_conference.disallow_private_msgs {
                        self.display_text(IceText::NoPrivateMessages, display_flags::NEWLINE | display_flags::BELL)
                            .await?;
                        continue;
                    }
                    return Ok(true);
                }
                // Sender password protects modification, not public reading.
                'S' => {
                    let password = self.input_security_password().await?;
                    options.password = Some(password);
                    let mut header = jamjam::jam::msg_header::JamMessageHeader::default();
                    set_security_kind(&mut header, true);
                    options.sub_fields.extend(header.sub_fields);
                    return Ok(false);
                }
                // Group password protected
                'G' => {
                    let confirm = self
                        .input_field(
                            IceText::CallerMustKnowPassword,
                            1,
                            &MASK_ALPHA,
                            "",
                            Some(self.session.no_char.to_string()),
                            display_flags::NEWLINE | display_flags::UPCASE | display_flags::LFBEFORE | display_flags::FIELDLEN | display_flags::YESNO,
                        )
                        .await?;
                    if confirm != self.session.yes_char.to_uppercase().to_string() {
                        continue;
                    }
                    let password = self.input_security_password().await?;
                    if password.is_empty() {
                        continue;
                    }
                    options.password = Some(password);
                    return Ok(false);
                }
                // Set pack-out date
                'D' if may_set_date => {
                    // PCBoard keeps asking until the date parses or the caller
                    // just presses Enter.
                    loop {
                        let date = self
                            .input_field(
                                IceText::EnterPackDate,
                                8,
                                "0123456789-/",
                                "",
                                None,
                                display_flags::NEWLINE | display_flags::LFBEFORE | display_flags::FIELDLEN | display_flags::GUIDE,
                            )
                            .await?;
                        if date.is_empty() {
                            break;
                        }
                        let parsed = IcbDate::parse(&date);
                        if parsed.year() != 0 {
                            options.packout_date = Some(parsed.to_utc_date_time());
                            break;
                        }
                    }
                    return Ok(false);
                }
                _ => {}
            }
        }
    }

    async fn input_security_password(&mut self) -> Res<String> {
        self.input_field(
            IceText::SecurityPassword,
            12,
            &MASK_PWD,
            "",
            None,
            display_flags::NEWLINE | display_flags::UPCASE | display_flags::LFBEFORE | display_flags::FIELDLEN,
        )
        .await
    }

    async fn get_echo_flag(&mut self) -> Res<bool> {
        let input = self
            .input_field(
                IceText::EchoMessage,
                1,
                &MASK_ALPHA,
                "",
                Some(self.session.yes_char.to_string()),
                display_flags::NEWLINE | display_flags::UPCASE | display_flags::LFBEFORE | display_flags::FIELDLEN | display_flags::YESNO,
            )
            .await?;
        Ok(input.is_empty() || input == self.session.yes_char.to_uppercase().to_string())
    }
}

#[cfg(test)]
mod tests {
    use super::soundex_name;

    #[test]
    fn soundex_matches_each_name_word_and_handles_separators() {
        assert_eq!(soundex_name("Robert Smith"), soundex_name("Rupert Smyth"));
        assert_eq!(soundex_name("Ashcraft"), vec!["A261"]);
        assert_eq!(soundex_name("Tymczak"), vec!["T522"]);
        assert_ne!(soundex_name("Robert Smith"), soundex_name("Robert Jones"));
        assert!(soundex_name("").is_empty());
    }
}
