//! Lexer and recursive-descent parser for the Topological Space Query Language.
//!
//! Uses explicit quantified variables and predicate-call syntax:
//! - `exists(x, connected(x) & compact(x))`
//! - `exists(x, y, ~connected(x) & biconnected(y) & embeds(x, y))`
//! - `forall(x, compact(x) & t2(x) -> normal(x))`
//! - `exists(x, contains(dense, x, R) & embeds(closed, x, beta-nat))`
//! - `embeds(open ~closed proper, one-point-space, sierpinski-space)`
//! - `assuming ch: exists(x, compact(x) & t2(x) & ~metrizable(x) & ~contains(x, beta-nat))`

use crate::ast::*;
use crate::kb::KbIndex;
use std::collections::HashMap;
use thiserror::Error;

#[derive(Debug, Error, Clone, PartialEq, Eq)]
pub enum ParseError {
    #[error("{rendered}")]
    Syntax {
        pos: usize,
        end: usize,
        message: String,
        help: Option<String>,
        rendered: String,
    },
    #[error("{rendered}")]
    UnknownSymbol {
        pos: usize,
        end: usize,
        name: String,
        hint: String,
        rendered: String,
    },
    #[error("{rendered}")]
    Scope {
        pos: usize,
        end: usize,
        message: String,
        help: Option<String>,
        rendered: String,
    },
}

impl ParseError {
    fn syntax(pos: usize, end: usize, message: impl Into<String>, help: Option<String>) -> Self {
        let message = message.into();
        let rendered = match &help {
            Some(h) => format!("Syntax error: {message}\n  help: {h}"),
            None => format!("Syntax error: {message}"),
        };
        ParseError::Syntax {
            pos,
            end,
            message,
            help,
            rendered,
        }
    }

    fn unknown(pos: usize, end: usize, name: impl Into<String>, hint: impl Into<String>) -> Self {
        let name = name.into();
        let hint = hint.into();
        let rendered = format!("Unknown symbol `{name}`\n  help: {hint}");
        ParseError::UnknownSymbol {
            pos,
            end,
            name,
            hint,
            rendered,
        }
    }

    fn scope(pos: usize, end: usize, message: impl Into<String>, help: Option<String>) -> Self {
        let message = message.into();
        let rendered = match &help {
            Some(h) => format!("Scope error: {message}\n  help: {h}"),
            None => format!("Scope error: {message}"),
        };
        ParseError::Scope {
            pos,
            end,
            message,
            help,
            rendered,
        }
    }

    /// Attach line/column numbers and a source excerpt with caret underline to this error.
    fn with_source(self, input: &str) -> Self {
        match self {
            ParseError::Syntax {
                pos,
                end,
                message,
                help,
                ..
            } => {
                let rendered = format_diagnostic(
                    input,
                    pos,
                    end,
                    "Syntax error",
                    &message,
                    help.as_deref(),
                );
                ParseError::Syntax {
                    pos,
                    end,
                    message,
                    help,
                    rendered,
                }
            }
            ParseError::UnknownSymbol {
                pos,
                end,
                name,
                hint,
                ..
            } => {
                let msg = format!("unknown symbol `{name}`");
                let rendered = format_diagnostic(
                    input,
                    pos,
                    end,
                    "Unknown symbol",
                    &msg,
                    Some(&hint),
                );
                ParseError::UnknownSymbol {
                    pos,
                    end,
                    name,
                    hint,
                    rendered,
                }
            }
            ParseError::Scope {
                pos,
                end,
                message,
                help,
                ..
            } => {
                let rendered = format_diagnostic(
                    input,
                    pos,
                    end,
                    "Scope error",
                    &message,
                    help.as_deref(),
                );
                ParseError::Scope {
                    pos,
                    end,
                    message,
                    help,
                    rendered,
                }
            }
        }
    }
}

fn format_diagnostic(
    input: &str,
    pos: usize,
    end: usize,
    kind: &str,
    message: &str,
    help: Option<&str>,
) -> String {
    let clamped_pos = pos.min(input.len());
    let clamped_end = end.max(clamped_pos).min(input.len());

    // Find 1-indexed line & column (in Unicode scalar values) and the containing source line.
    let prefix = &input[..clamped_pos];
    let line_num = prefix.bytes().filter(|&b| b == b'\n').count() + 1;
    let line_start = prefix.rfind('\n').map_or(0, |idx| idx + 1);
    let line_end = input[clamped_pos..]
        .find('\n')
        .map_or(input.len(), |rel| clamped_pos + rel);
    let line_text = &input[line_start..line_end];
    let col_chars = input[line_start..clamped_pos].chars().count();
    let col_num = col_chars + 1;

    let span_end_on_line = clamped_end.min(line_end);
    let span_chars = input[clamped_pos..span_end_on_line].chars().count().max(1);
    let gutter = line_num.to_string();
    let pad = " ".repeat(gutter.len());
    let caret_pad = " ".repeat(col_chars);
    let carets = if span_chars <= 1 {
        "^".to_string()
    } else {
        format!("^{}", "~".repeat(span_chars - 1))
    };

    let mut out = format!("{kind} at line {line_num}, column {col_num}: {message}\n");
    out.push_str(&format!("  {pad} |\n"));
    out.push_str(&format!("  {gutter} | {line_text}\n"));
    out.push_str(&format!("  {pad} | {caret_pad}{carets}"));
    if let Some(h) = help {
        out.push_str(&format!("\n  help: {h}"));
    }
    out
}

fn edit_distance(a: &str, b: &str) -> usize {
    let ac: Vec<char> = a.chars().collect();
    let bc: Vec<char> = b.chars().collect();
    let m = ac.len();
    let n = bc.len();
    let mut prev: Vec<usize> = (0..=n).collect();
    let mut curr = vec![0usize; n + 1];
    for i in 1..=m {
        curr[0] = i;
        for j in 1..=n {
            let cost = usize::from(ac[i - 1] != bc[j - 1]);
            curr[j] = (prev[j] + 1).min(curr[j - 1] + 1).min(prev[j - 1] + cost);
        }
        std::mem::swap(&mut prev, &mut curr);
    }
    prev[n]
}

fn suggest_closest<'a, I>(raw: &str, candidates: I, max_results: usize) -> Vec<String>
where
    I: IntoIterator<Item = &'a str>,
{
    let needle = raw.to_ascii_lowercase();
    let max_dist = match needle.len() {
        0..=2 => 1,
        3..=5 => 2,
        6..=10 => 3,
        _ => 4,
    };
    let mut scored: Vec<(usize, usize, String)> = Vec::new();
    let mut seen: std::collections::HashSet<String> = std::collections::HashSet::new();
    for cand in candidates {
        let cl = cand.to_ascii_lowercase();
        if !seen.insert(cl.clone()) {
            continue;
        }
        let d = edit_distance(&needle, &cl);
        let prefix_bonus = if cl.starts_with(&needle) || needle.starts_with(&cl) {
            0
        } else {
            1
        };
        if d <= max_dist || (needle.len() >= 3 && (cl.contains(&needle) || needle.contains(&cl))) {
            scored.push((d, prefix_bonus, cand.to_string()));
        }
    }
    scored.sort_by(|a, b| a.0.cmp(&b.0).then(a.1.cmp(&b.1)).then(a.2.cmp(&b.2)));
    scored
        .into_iter()
        .take(max_results)
        .map(|(_, _, s)| s)
        .collect()
}

fn format_suggestions(sugg: &[String]) -> String {
    match sugg.len() {
        0 => String::new(),
        1 => format!("Did you mean `{}`? ", sugg[0]),
        _ => format!(
            "Did you mean {}? ",
            sugg.iter()
                .map(|s| format!("`{s}`"))
                .collect::<Vec<_>>()
                .join(", ")
        ),
    }
}

#[derive(Debug, Clone, PartialEq, Eq)]
enum TokKind {
    Ident(String),
    Number(u64),
    LParen,
    RParen,
    Comma,
    Colon,
    Amp,      // & or ∧
    Pipe,     // | or ∨
    Tilde,    // ~, !, or ¬
    Caret,    // ^
    Star,     // * or ×
    Plus,     // + or ⊔
    Eq,       // =
    Ne,       // != or ≠
    Lt,       // <
    Le,       // <= or ≤
    Gt,       // >
    Ge,       // >= or ≥
    Arrow,    // -> or →
    Iff,      // <-> or ↔
    Homeo,    // ~= or ≅
    EmbedSym, // ↪
    SurjSym,  // ↠
    Eof,
}

impl TokKind {
    fn is_ident_ci(&self, kw: &str) -> bool {
        matches!(self, TokKind::Ident(s) if s.eq_ignore_ascii_case(kw))
    }

    fn describe(&self) -> String {
        match self {
            TokKind::Ident(s) => format!("`{s}`"),
            TokKind::Number(n) => format!("`{n}`"),
            TokKind::LParen => "`(`".to_string(),
            TokKind::RParen => "`)`".to_string(),
            TokKind::Comma => "`,`".to_string(),
            TokKind::Colon => "`:`".to_string(),
            TokKind::Amp => "`&`".to_string(),
            TokKind::Pipe => "`|`".to_string(),
            TokKind::Tilde => "`~`".to_string(),
            TokKind::Caret => "`^`".to_string(),
            TokKind::Star => "`*`".to_string(),
            TokKind::Plus => "`+`".to_string(),
            TokKind::Eq => "`=`".to_string(),
            TokKind::Ne => "`!=`".to_string(),
            TokKind::Lt => "`<`".to_string(),
            TokKind::Le => "`<=`".to_string(),
            TokKind::Gt => "`>`".to_string(),
            TokKind::Ge => "`>=`".to_string(),
            TokKind::Arrow => "`->`".to_string(),
            TokKind::Iff => "`<->`".to_string(),
            TokKind::Homeo => "`~=`".to_string(),
            TokKind::EmbedSym => "`↪`".to_string(),
            TokKind::SurjSym => "`↠`".to_string(),
            TokKind::Eof => "end of input".to_string(),
        }
    }
}

#[derive(Debug, Clone)]
struct Token {
    kind: TokKind,
    pos: usize,
    end: usize,
}

fn is_ident_start(c: char) -> bool {
    c.is_alphabetic()
        || c == '_'
        || matches!(c, 'ℵ' | '𝔠' | '𝔡' | '𝔟' | '𝔰' | '𝔱' | '𝔭' | 'ℝ' | 'ℚ' | 'ℕ' | 'ℤ')
}

fn is_ident_cont(c: char) -> bool {
    c.is_alphanumeric()
        || matches!(
            c,
            '_' | '₀' | '₁' | '₂' | '₃' | '₄' | '₅' | '₆' | '₇' | '₈' | '₉' | '⁺' | '\''
        )
}

fn tokenize(input: &str) -> Result<Vec<Token>, ParseError> {
    let mut tokens = Vec::new();
    let chars: Vec<(usize, char)> = input.char_indices().collect();
    let mut i = 0;

    while i < chars.len() {
        let (pos, c) = chars[i];
        if c.is_whitespace() {
            i += 1;
            continue;
        }
        if c == '#' {
            while i < chars.len() && chars[i].1 != '\n' {
                i += 1;
            }
            continue;
        }
        let next = chars.get(i + 1).map(|&(_, ch)| ch);
        let next2 = chars.get(i + 2).map(|&(_, ch)| ch);

        match (c, next, next2) {
            ('<', Some('-'), Some('>')) => {
                tokens.push(Token { kind: TokKind::Iff, pos, end: pos + 3 });
                i += 3;
                continue;
            }
            ('<', Some('='), Some('>')) => {
                return Err(ParseError::syntax(
                    pos,
                    pos + 3,
                    "unexpected operator `<=>`".to_string(),
                    Some("Use `<->` or `iff` for biconditional (not `<=>`).".to_string()),
                ));
            }
            ('=', Some('>'), _) => {
                return Err(ParseError::syntax(
                    pos,
                    pos + 2,
                    "unexpected operator `=>`".to_string(),
                    Some("Use `->` or `implies` for logical implication (not `=>`).".to_string()),
                ));
            }
            ('=', Some('='), _) => {
                return Err(ParseError::syntax(
                    pos,
                    pos + 2,
                    "unexpected operator `==`".to_string(),
                    Some("Use single `=` for cardinal/dimension equality, or `~=` (or `is homeomorphic to`) for homeomorphism between spaces.".to_string()),
                ));
            }
            ('&', Some('&'), _) => {
                return Err(ParseError::syntax(
                    pos,
                    pos + 2,
                    "unexpected operator `&&`".to_string(),
                    Some("Use single `&` or `and` for logical conjunction (not `&&`).".to_string()),
                ));
            }
            ('|', Some('|'), _) => {
                return Err(ParseError::syntax(
                    pos,
                    pos + 2,
                    "unexpected operator `||`".to_string(),
                    Some("Use single `|` or `or` for logical disjunction (not `||`).".to_string()),
                ));
            }
            ('-', Some('>'), _) => {
                tokens.push(Token { kind: TokKind::Arrow, pos, end: pos + 2 });
                i += 2;
                continue;
            }
            ('!', Some('='), _) => {
                tokens.push(Token { kind: TokKind::Ne, pos, end: pos + 2 });
                i += 2;
                continue;
            }
            ('<', Some('='), _) => {
                tokens.push(Token { kind: TokKind::Le, pos, end: pos + 2 });
                i += 2;
                continue;
            }
            ('>', Some('='), _) => {
                tokens.push(Token { kind: TokKind::Ge, pos, end: pos + 2 });
                i += 2;
                continue;
            }
            ('~', Some('='), _) => {
                tokens.push(Token { kind: TokKind::Homeo, pos, end: pos + 2 });
                i += 2;
                continue;
            }
            _ => {}
        }

        let single = match c {
            '(' => Some(TokKind::LParen),
            ')' => Some(TokKind::RParen),
            ',' => Some(TokKind::Comma),
            ':' => Some(TokKind::Colon),
            '&' | '∧' => Some(TokKind::Amp),
            '|' | '∨' => Some(TokKind::Pipe),
            '~' | '¬' | '!' => Some(TokKind::Tilde),
            '^' => Some(TokKind::Caret),
            '*' | '×' => Some(TokKind::Star),
            '+' | '⊔' => Some(TokKind::Plus),
            '=' => Some(TokKind::Eq),
            '≠' => Some(TokKind::Ne),
            '<' => Some(TokKind::Lt),
            '≤' => Some(TokKind::Le),
            '>' => Some(TokKind::Gt),
            '≥' => Some(TokKind::Ge),
            '→' => Some(TokKind::Arrow),
            '↔' => Some(TokKind::Iff),
            '≅' | '≃' => Some(TokKind::Homeo),
            '↪' => Some(TokKind::EmbedSym),
            '↠' => Some(TokKind::SurjSym),
            '∃' => Some(TokKind::Ident("exists".to_string())),
            '∀' => Some(TokKind::Ident("forall".to_string())),
            _ => None,
        };
        if let Some(kind) = single {
            tokens.push(Token { kind, pos, end: pos + c.len_utf8() });
            i += 1;
            continue;
        }

        if c.is_ascii_digit() {
            let start = pos;
            let mut end = pos + c.len_utf8();
            i += 1;
            while i < chars.len() && chars[i].1.is_ascii_digit() {
                end = chars[i].0 + chars[i].1.len_utf8();
                i += 1;
            }
            // Allow digit-prefixed identifiers like `2-markov-menger`.
            let starts_ident = if i < chars.len() {
                let ch = chars[i].1;
                if ch.is_alphabetic() || ch == '_' {
                    true
                } else if ch == '-' {
                    chars
                        .get(i + 1)
                        .map(|&(_, after)| after.is_alphanumeric())
                        .unwrap_or(false)
                } else {
                    false
                }
            } else {
                false
            };
            if starts_ident {
                while i < chars.len() {
                    let ch = chars[i].1;
                    if is_ident_cont(ch) {
                        end = chars[i].0 + ch.len_utf8();
                        i += 1;
                    } else if ch == '-' {
                        if let Some(&(_, after)) = chars.get(i + 1) {
                            if after.is_alphanumeric() {
                                end = chars[i].0 + 1;
                                i += 1;
                                continue;
                            }
                        }
                        break;
                    } else {
                        break;
                    }
                }
                tokens.push(Token {
                    kind: TokKind::Ident(input[start..end].to_string()),
                    pos: start,
                    end,
                });
                continue;
            }
            let num: u64 = input[start..end].parse().map_err(|_| {
                ParseError::syntax(
                    start,
                    end,
                    format!("invalid integer `{}`", &input[start..end]),
                    Some("Use a non-negative 64-bit integer.".to_string()),
                )
            })?;
            tokens.push(Token {
                kind: TokKind::Number(num),
                pos: start,
                end,
            });
            continue;
        }

        if is_ident_start(c) {
            let start = pos;
            let mut end = pos + c.len_utf8();
            i += 1;
            while i < chars.len() {
                let ch = chars[i].1;
                if is_ident_cont(ch) {
                    end = chars[i].0 + ch.len_utf8();
                    i += 1;
                } else if ch == '-' {
                    if let Some(&(_, after)) = chars.get(i + 1) {
                        if after.is_alphanumeric() {
                            end = chars[i].0 + 1;
                            i += 1;
                            continue;
                        }
                    }
                    break;
                } else {
                    break;
                }
            }
            let ident = input[start..end].to_string();
            tokens.push(Token {
                kind: TokKind::Ident(ident),
                pos: start,
                end,
            });
            continue;
        }

        let help = match c {
            ';' => Some("Separate conjuncts with `&` (`and`), not `;`.".to_string()),
            '.' => Some("Use `:` after colon-style quantifier binders (e.g. `exists x, y: ...`), or parentheses `exists(x, y, ...)`.".to_string()),
            '"' | '\'' => Some("Identifiers and space names do not use quotes (e.g. `real-line`, `compact(x)`).".to_string()),
            _ => None,
        };
        return Err(ParseError::syntax(
            pos,
            pos + c.len_utf8(),
            format!("unexpected character `{c}`"),
            help,
        ));
    }

    tokens.push(Token {
        kind: TokKind::Eof,
        pos: input.len(),
        end: input.len(),
    });
    Ok(tokens)
}

struct Parser<'a> {
    tokens: Vec<Token>,
    cursor: usize,
    kb: &'a KbIndex,
    vars: HashMap<String, Sort>,
}

impl<'a> Parser<'a> {
    fn new(tokens: Vec<Token>, kb: &'a KbIndex) -> Self {
        Self {
            tokens,
            cursor: 0,
            kb,
            vars: HashMap::new(),
        }
    }

    fn peek(&self) -> &Token {
        &self.tokens[self.cursor]
    }

    fn peek_at(&self, offset: usize) -> &Token {
        let idx = (self.cursor + offset).min(self.tokens.len() - 1);
        &self.tokens[idx]
    }

    fn bump(&mut self) -> Token {
        let tok = self.tokens[self.cursor].clone();
        if self.cursor + 1 < self.tokens.len() {
            self.cursor += 1;
        }
        tok
    }

    fn is_kw(&self, kw: &str) -> bool {
        matches!(&self.peek().kind, TokKind::Ident(s) if s.eq_ignore_ascii_case(kw))
    }

    fn eat_kw(&mut self, kw: &str) -> bool {
        if self.is_kw(kw) {
            self.bump();
            true
        } else {
            false
        }
    }

    fn expect(&mut self, kind: &TokKind, label: &str) -> Result<Token, ParseError> {
        if &self.peek().kind == kind {
            Ok(self.bump())
        } else {
            let tok = self.peek().clone();
            let help = if matches!(kind, TokKind::Comma) {
                Some("Quantifiers separate variables and the body with commas, e.g. `exists(x, y, compact(x) & embeds(x, y))`.".to_string())
            } else if matches!(kind, TokKind::RParen) {
                if tok.kind == TokKind::Eof {
                    Some("An opening `(` was never closed before the end of the query.".to_string())
                } else if matches!(tok.kind, TokKind::Ident(_) | TokKind::Tilde | TokKind::LParen) {
                    Some(format!(
                        "Did you forget a connective such as `&` (`and`), `|` (`or`), or `->` before {}, or miss a closing `)`?",
                        tok.kind.describe()
                    ))
                } else {
                    None
                }
            } else if matches!(kind, TokKind::Colon) {
                Some("Follow `assuming ...` or colon-style quantifiers with `:`, e.g. `assuming ch: exists(x, ...)`.".to_string())
            } else {
                None
            };
            Err(ParseError::syntax(
                tok.pos,
                tok.end,
                format!("expected {label}, found {}", tok.kind.describe()),
                help,
            ))
        }
    }

    fn expect_ident(&mut self, label: &str) -> Result<(String, usize, usize), ParseError> {
        let tok = self.peek().clone();
        if let TokKind::Ident(s) = tok.kind {
            self.bump();
            Ok((s, tok.pos, tok.end))
        } else {
            Err(ParseError::syntax(
                tok.pos,
                tok.end,
                format!("expected {label}, found {}", tok.kind.describe()),
                None,
            ))
        }
    }

    fn suggest_axioms(&self, raw: &str) -> Vec<String> {
        let iter = self
            .kb
            .kb
            .axioms
            .iter()
            .map(|a| a.id.as_str())
            .chain(self.kb.axiom_aliases.keys().map(|k| k.as_str()));
        suggest_closest(raw, iter, 3)
    }

    fn suggest_families(&self, raw: &str) -> Vec<String> {
        let iter = self
            .kb
            .kb
            .families
            .iter()
            .map(|f| f.id.as_str())
            .chain(self.kb.family_aliases.keys().map(|k| k.as_str()));
        suggest_closest(raw, iter, 3)
    }

    fn suggest_properties_and_relations(&self, raw: &str) -> Vec<String> {
        let rels = [
            "embeds",
            "closed_embeds",
            "open_embeds",
            "dense_embeds",
            "clopen_embeds",
            "contains",
            "surjects",
            "open_surjects",
            "closed_surjects",
            "quotient",
            "perfect_surjects",
            "proper_surjects",
            "monotone_surjects",
            "continuous_image",
            "homeo",
            "in_family",
        ];
        let iter = self
            .kb
            .kb
            .properties
            .iter()
            .map(|p| p.id.as_str())
            .chain(self.kb.kb.conditions.iter().map(|c| c.id.as_str()))
            .chain(rels.into_iter());
        suggest_closest(raw, iter, 3)
    }

    fn suggest_spaces_and_ops(&self, raw: &str) -> Vec<String> {
        let iter = self
            .kb
            .kb
            .spaces
            .iter()
            .map(|s| s.id.as_str())
            .chain(self.kb.kb.operators.iter().map(|o| o.id.as_str()))
            .chain(self.kb.kb.families.iter().map(|f| f.id.as_str()))
            .chain(["R", "Q", "N", "I", "S1", "omega_1", "beta-nat", "cantor-set"]);
        suggest_closest(raw, iter, 3)
    }

    fn suggest_card_symbols(&self, raw: &str) -> Vec<String> {
        let cands = [
            "aleph_0", "aleph_1", "aleph_2", "aleph_omega", "c", "b", "d", "s", "t", "p",
            "weight", "w", "density", "d", "character", "chi", "cellularity", "lindelof",
            "spread", "tightness", "extent", "pi-weight", "network-weight", "size", "card",
            "max", "min",
        ];
        suggest_closest(raw, cands.into_iter(), 3)
    }

    fn parse_query(&mut self) -> Result<Query, ParseError> {
        let mut axioms = Vec::new();
        let mut card_assumptions = Vec::new();
        if self.eat_kw("assuming") {
            let paren = self.peek().kind == TokKind::LParen;
            if paren {
                self.bump();
            }
            loop {
                if self.looks_like_card_atom() {
                    let left = self.parse_card_expr()?;
                    let op = self.parse_cmp_op()?;
                    let right = self.parse_card_expr()?;
                    if let Some(ax) = canonicalize_card_assumption(&left, op, &right, self.kb) {
                        axioms.push(ax);
                    } else {
                        card_assumptions.push((left, op, right));
                    }
                } else {
                    let positive = if self.peek().kind == TokKind::Tilde || self.is_kw("not") {
                        self.bump();
                        false
                    } else {
                        true
                    };
                    if !positive && self.peek().kind == TokKind::LParen {
                        self.bump();
                        let left = self.parse_card_expr()?;
                        let op = self.parse_cmp_op()?.negate();
                        let right = self.parse_card_expr()?;
                        self.expect(&TokKind::RParen, "`)` after negated cardinal assumption")?;
                        if let Some(ax) = canonicalize_card_assumption(&left, op, &right, self.kb) {
                            axioms.push(ax);
                        } else {
                            card_assumptions.push((left, op, right));
                        }
                    } else if !positive && self.looks_like_card_atom() {
                        let left = self.parse_card_expr()?;
                        let op = self.parse_cmp_op()?.negate();
                        let right = self.parse_card_expr()?;
                        if let Some(ax) = canonicalize_card_assumption(&left, op, &right, self.kb) {
                            axioms.push(ax);
                        } else {
                            card_assumptions.push((left, op, right));
                        }
                    } else {
                        let (raw, pos, end) = self.expect_ident("axiom identifier or cardinal constraint")?;
                        let id = self.kb.resolve_axiom(&raw).ok_or_else(|| {
                            let sugg = format_suggestions(&self.suggest_axioms(&raw));
                            ParseError::unknown(
                                pos,
                                end,
                                raw,
                                format!("{sugg}Expected a known axiom (e.g. `ch`, `pfa`, `diamond`, `ma`) or a cardinal constraint (e.g. `c = aleph_2`, `t = c`, `b < d`)."),
                            )
                        })?;
                        axioms.push(AxiomLit { id, positive });
                    }
                }
                if self.peek().kind == TokKind::Comma {
                    self.bump();
                } else {
                    break;
                }
            }
            if paren {
                self.expect(&TokKind::RParen, "`)` after `assuming(...)`")?;
                if self.peek().kind == TokKind::Colon {
                    self.bump();
                }
            } else {
                self.expect(&TokKind::Colon, "`:` after `assuming` axioms")?;
            }
        }

        let formula = self.parse_formula()?;
        if self.peek().kind != TokKind::Eof {
            let tok = self.peek().clone();
            let help = if tok.kind == TokKind::RParen {
                Some("There is an unmatched closing `)` here.".to_string())
            } else {
                Some("Did you forget a logical connective such as `&` (`and`), `|` (`or`), `->`, or `<->`?".to_string())
            };
            return Err(ParseError::syntax(
                tok.pos,
                tok.end,
                format!("unexpected trailing token {}", tok.kind.describe()),
                help,
            ));
        }
        Ok(Query {
            axioms,
            card_assumptions,
            formula,
        })
    }

    fn parse_formula(&mut self) -> Result<Formula, ParseError> {
        self.parse_implies()
    }

    fn parse_implies(&mut self) -> Result<Formula, ParseError> {
        let lhs = self.parse_or()?;
        if self.peek().kind == TokKind::Arrow || self.is_kw("implies") {
            self.bump();
            let rhs = self.parse_implies()?;
            Ok(Formula::Implies(Box::new(lhs), Box::new(rhs)))
        } else if self.peek().kind == TokKind::Iff || self.is_kw("iff") {
            self.bump();
            let rhs = self.parse_implies()?;
            Ok(Formula::Iff(Box::new(lhs), Box::new(rhs)))
        } else {
            Ok(lhs)
        }
    }

    fn parse_or(&mut self) -> Result<Formula, ParseError> {
        let mut items = vec![self.parse_and()?];
        while self.peek().kind == TokKind::Pipe || self.is_kw("or") {
            self.bump();
            items.push(self.parse_and()?);
        }
        Ok(Formula::or(items))
    }

    fn parse_and(&mut self) -> Result<Formula, ParseError> {
        let mut items = vec![self.parse_prefix()?];
        while self.peek().kind == TokKind::Amp || self.is_kw("and") {
            self.bump();
            items.push(self.parse_prefix()?);
        }
        Ok(Formula::and(items))
    }

    fn parse_prefix(&mut self) -> Result<Formula, ParseError> {
        if self.peek().kind == TokKind::Tilde || self.is_kw("not") {
            self.bump();
            let inner = self.parse_prefix()?;
            return Ok(Formula::Not(Box::new(inner)));
        }

        if self.is_kw("exists") || self.is_kw("forall") {
            let quant = if self.eat_kw("exists") {
                Quantifier::Exists
            } else {
                self.bump();
                Quantifier::Forall
            };
            return self.parse_quant(quant);
        }

        if self.eat_kw("true") {
            return Ok(Formula::True);
        }
        if self.eat_kw("false") {
            return Ok(Formula::False);
        }

        if self.peek().kind == TokKind::LParen {
            let saved = self.cursor;
            self.bump();
            if let Ok(inner) = self.parse_formula() {
                if self.peek().kind == TokKind::RParen {
                    self.bump();
                    if !self.next_starts_atom_continuation() {
                        return Ok(inner);
                    }
                }
            }
            self.cursor = saved;
        }

        self.parse_atom()
    }

    fn next_starts_atom_continuation(&self) -> bool {
        matches!(
            self.peek().kind,
            TokKind::Star
                | TokKind::Plus
                | TokKind::Caret
                | TokKind::Eq
                | TokKind::Ne
                | TokKind::Lt
                | TokKind::Le
                | TokKind::Gt
                | TokKind::Ge
                | TokKind::Homeo
                | TokKind::EmbedSym
                | TokKind::SurjSym
        ) || self.is_kw("is")
            || self.is_kw("in")
            || self.is_kw("embeds")
            || self.is_kw("contains")
            || self.is_kw("surjects")
            || self.is_kw("homeomorphic")
    }

    /// Parse either:
    /// - Canonical call form: `exists(x, y, body)` / `forall(card k, x, body)`
    /// - Colon form (also accepted): `exists x, y: body`
    fn parse_quant(&mut self, quant: Quantifier) -> Result<Formula, ParseError> {
        let saved_vars = self.vars.clone();
        let mut binders: Vec<(String, Sort)> = Vec::new();

        if self.peek().kind == TokKind::LParen {
            self.bump();
            // Check for bounded family member quantifier: `forall(x in f, body)` / `exists(x in f, body)`
            if let (TokKind::Ident(_), TokKind::Ident(in_kw), TokKind::Ident(_)) = (
                &self.peek().kind,
                &self.peek_at(1).kind,
                &self.peek_at(2).kind,
            ) {
                if in_kw.eq_ignore_ascii_case("in") && self.peek_at(3).kind == TokKind::Comma {
                    let (member_var, _, _) = self.expect_ident("member space variable")?;
                    self.bump(); // `in`
                    let (fam_var, fam_pos, fam_end) = self.expect_ident("bound family variable")?;
                    if !matches!(self.vars.get(&fam_var), Some(Sort::Family)) {
                        return Err(ParseError::scope(
                            fam_pos,
                            fam_end,
                            format!("`{fam_var}` is not a bound `family` variable"),
                            Some(format!("Bind `{fam_var}` first with `forall({fam_var} : family, ...)` or `exists({fam_var} : family, ...)`.")),
                        ));
                    }
                    self.expect(&TokKind::Comma, "`,` after family member binder")?;
                    self.vars.insert(member_var.clone(), Sort::Space);
                    let body = self.parse_formula()?;
                    self.expect(&TokKind::RParen, "`)` closing quantifier")?;
                    self.vars = saved_vars;
                    return Ok(Formula::MemberQuant {
                        quant,
                        var: member_var,
                        family: fam_var,
                        body: Box::new(body),
                    });
                }
            }
            // Parse one or more binders separated by `,`, followed by `,` and the body formula before `)`.
            loop {
                let (name, sort) = self.parse_binder_ident()?;
                self.vars.insert(name.clone(), sort);
                binders.push((name, sort));
                self.expect(&TokKind::Comma, "`,` after quantified variable")?;
                // Look ahead: is the next item another binder (`[sort] ident ,` or `ident : sort ,`) or the body formula?
                if !self.looks_like_next_binder() {
                    break;
                }
            }
            let body = self.parse_formula()?;
            self.expect(&TokKind::RParen, "`)` closing quantifier")?;
            self.vars = saved_vars;
            return Ok(wrap_quants(quant, binders, body));
        }

        // Colon form: `exists x, y: body`
        loop {
            let (name, sort) = self.parse_binder_ident()?;
            self.vars.insert(name.clone(), sort);
            binders.push((name, sort));
            if self.peek().kind == TokKind::Comma {
                self.bump();
            } else {
                break;
            }
        }
        if self.peek().kind != TokKind::Colon {
            let tok = self.peek().clone();
            let qword = match quant {
                Quantifier::Exists => "exists",
                Quantifier::Forall => "forall",
            };
            let help = if self.is_kw("such") {
                format!(
                    "Use `:` instead of `such that` (e.g. `{qword} x, y: ...`), or parenthesize as `{qword}(x, y, ...)`."
                )
            } else if tok.kind == TokKind::LParen {
                format!(
                    "Did you mix unparenthesized `{qword} x, ...` with a predicate call? Use parentheses `{qword}(x, ...)` or a colon `{qword} x: ...`."
                )
            } else {
                format!(
                    "Use `:` after colon-style quantifier binders (`{qword} x, y: ...`), or parenthesize as `{qword}(x, y, ...)`."
                )
            };
            return Err(ParseError::syntax(
                tok.pos,
                tok.end,
                format!(
                    "expected `:` after quantifier binders, found {}",
                    tok.kind.describe()
                ),
                Some(help),
            ));
        }
        self.bump();
        let body = self.parse_formula()?;
        self.vars = saved_vars;
        Ok(wrap_quants(quant, binders, body))
    }

    fn parse_sort_kw(&mut self) -> Option<Sort> {
        if self.eat_kw("space") {
            Some(Sort::Space)
        } else if self.eat_kw("card") || self.eat_kw("cardinal") {
            Some(Sort::Card)
        } else if self.eat_kw("ord") || self.eat_kw("ordinal") {
            Some(Sort::Ord)
        } else if self.eat_kw("nat") || self.eat_kw("int") {
            Some(Sort::Nat)
        } else if self.eat_kw("family") {
            Some(Sort::Family)
        } else {
            None
        }
    }

    fn is_sort_word(s: &str) -> bool {
        matches!(
            s.to_ascii_lowercase().as_str(),
            "space" | "card" | "cardinal" | "ord" | "ordinal" | "nat" | "int" | "family"
        )
    }

    fn parse_binder_ident(&mut self) -> Result<(String, Sort), ParseError> {
        // Accept both `[sort] name` (`nat n`, `family f`) and `name : sort` (`n : nat`, `f : family`)!
        if let Some(sort) = self.parse_sort_kw() {
            let (name, _, _) = self.expect_ident("bound variable name")?;
            return Ok((name, sort));
        }
        let (name, _, _) = self.expect_ident("bound variable name")?;
        if self.peek().kind == TokKind::Colon {
            if let TokKind::Ident(ref s) = self.peek_at(1).kind {
                if Self::is_sort_word(s) {
                    self.bump(); // `:`
                    let sort = self.parse_sort_kw().unwrap();
                    return Ok((name, sort));
                }
            }
        }
        Ok((name, Sort::Space))
    }

    fn looks_like_next_binder(&self) -> bool {
        // `[sort] Ident ,` OR `Ident : sort ,` OR `Ident ,`
        if let TokKind::Ident(ref s) = self.peek().kind {
            if Self::is_sort_word(s) {
                return matches!(self.peek_at(1).kind, TokKind::Ident(_))
                    && self.peek_at(2).kind == TokKind::Comma;
            }
            if !matches!(
                s.to_ascii_lowercase().as_str(),
                "true" | "false" | "not" | "exists" | "forall"
            ) {
                if self.peek_at(1).kind == TokKind::Colon {
                    if let TokKind::Ident(ref sort_w) = self.peek_at(2).kind {
                        if Self::is_sort_word(sort_w) && self.peek_at(3).kind == TokKind::Comma {
                            return true;
                        }
                    }
                }
                return self.peek_at(1).kind == TokKind::Comma;
            }
        }
        false
    }

    fn parse_atom(&mut self) -> Result<Formula, ParseError> {
        let pos = self.peek().pos;
        let tok_end = self.peek().end;

        // Friendly error for missing formula after a trailing connective (`compact(x) & )`, `~)`, etc.)
        // Note: `TokKind::Pipe` is excluded because `|x|` starts a cardinality atom!
        if matches!(
            self.peek().kind,
            TokKind::RParen
                | TokKind::Eof
                | TokKind::Comma
                | TokKind::Colon
                | TokKind::Amp
                | TokKind::Arrow
                | TokKind::Iff
        ) {
            let tok = self.peek().clone();
            return Err(ParseError::syntax(
                tok.pos,
                tok.end,
                format!("expected a formula, found {}", tok.kind.describe()),
                Some("Check for a trailing connective (`&`, `|`, `->`, `~`) or an empty quantifier body.".to_string()),
            ));
        }

        // Friendly errors for common English starter phrases (`there exists`, `for all`, `given ...`).
        if let TokKind::Ident(ref raw) = self.peek().kind {
            if raw.eq_ignore_ascii_case("there") && self.peek_at(1).kind.is_ident_ci("exists") {
                return Err(ParseError::syntax(
                    pos,
                    self.peek_at(1).end,
                    "unexpected `there exists`".to_string(),
                    Some("Use `exists(x, ...)` or `exists x: ...` instead of `there exists`.".to_string()),
                ));
            }
            if raw.eq_ignore_ascii_case("for") && self.peek_at(1).kind.is_ident_ci("all") {
                return Err(ParseError::syntax(
                    pos,
                    self.peek_at(1).end,
                    "unexpected `for all`".to_string(),
                    Some("Use `forall(x, ...)` or `forall x: ...` instead of `for all`.".to_string()),
                ));
            }
            if raw.eq_ignore_ascii_case("given") {
                return Err(ParseError::syntax(
                    pos,
                    tok_end,
                    "unexpected `given`".to_string(),
                    Some("Use `assuming <axioms> : <formula>` instead of `given` (e.g. `assuming ch: ...`).".to_string()),
                ));
            }
        }

        // 0. Natural-number / dimension / sequential-order comparison (`dim(x) <= 2`, `dim(x*y) <= dim(x) + dim(y)`, `so(x) <= n`, `dim(x) < inf`).
        if self.looks_like_nat_atom() {
            let left = self.parse_nat_expr()?;
            let op = self.parse_cmp_op()?;
            let right = self.parse_nat_expr()?;
            return Ok(Formula::Atom(Atom::NatCmp { left, op, right }));
        }

        // 1. Cardinal comparison (`|x| = c`, `w(x) <= aleph_1`, `k > aleph_0`, `2^aleph_0 = c`).
        if self.looks_like_card_atom() {
            let left = self.parse_card_expr()?;
            let op = self.parse_cmp_op()?;
            let right = self.parse_card_expr()?;
            return Ok(Formula::Atom(Atom::CardCmp { left, op, right }));
        }

        // 2. Predicate-call forms for relations, family membership, properties, and conditions!
        if let TokKind::Ident(ref raw) = self.peek().kind.clone() {
            let lower = raw.to_ascii_lowercase();
            let next_is_lparen = self.peek_at(1).kind == TokKind::LParen;

            if next_is_lparen {
                // Relational predicate calls:
                //   embeds(x, y), embeds(closed, x, y), closed_embeds(x, y), open_embeds(x, y),
                //   dense_embeds(x, y), clopen_embeds(x, y)
                //   contains(y, x), contains(dense, y, x), closed_contains(y, x), dense_contains(y, x)
                //   surjects(x, y), surjects(open, x, y), continuous_image(y, x), quotient(x, y)
                //   homeo(x, y), homeomorphic(x, y)
                //   in_family(x, discrete)
                if let Some(atom) = self.try_parse_relation_call(&lower)? {
                    return Ok(Formula::Atom(atom));
                }

                // Property predicate `prop(SpaceExpr)`
                let is_bound_space = matches!(self.vars.get(raw), Some(Sort::Space));
                let is_known_family = self.kb.resolve_family(raw).is_some();
                let is_known_op = self.kb.resolve_operator(raw).is_some();

                if !is_bound_space {
                    // Disambiguate `discrete(aleph_1)` (SpaceTerm starting a relation) from `discrete(x)` (PropAtom):
                    // If followed after `)` by a relation continuation (`embeds`, `in`, `~=`, `*`, `+`, `^`), parse as SpaceTerm!
                    if let Some((prop_id, prop_pos)) = self.kb.resolve_property(raw) {
                        if !(is_known_family || is_known_op) {
                            // Unambiguously a property predicate call: propagate inner errors directly
                            // (e.g. `compact(z)` reports `z` as unbound instead of backtracking).
                            self.bump();
                            self.bump(); // `(`
                            let space = self.parse_space_expr()?;
                            self.expect(&TokKind::RParen, &format!("`)` after `{raw}(...)`"))?;
                            let atom = Formula::Atom(Atom::Prop { prop: prop_id, space });
                            return Ok(if prop_pos {
                                atom
                            } else {
                                Formula::Not(Box::new(atom))
                            });
                        } else if !self.call_followed_by_space_op() {
                            let saved = self.cursor;
                            self.bump();
                            self.bump(); // `(`
                            if let Ok(space) = self.parse_space_expr() {
                                if self.peek().kind == TokKind::RParen {
                                    self.bump();
                                    if !self.next_starts_atom_continuation() {
                                        let atom = Formula::Atom(Atom::Prop { prop: prop_id, space });
                                        return Ok(if prop_pos {
                                            atom
                                        } else {
                                            Formula::Not(Box::new(atom))
                                        });
                                    }
                                }
                            }
                            self.cursor = saved;
                        }
                    }
                    if let Some(cond_id) = self.kb.resolve_condition(raw) {
                        self.bump();
                        self.expect(&TokKind::LParen, "`(` after condition")?;
                        let space = self.parse_space_expr()?;
                        self.expect(&TokKind::RParen, "`)` after condition argument")?;
                        return Ok(Formula::Atom(Atom::Cond {
                            cond: cond_id,
                            space,
                        }));
                    }
                    // If `raw(...)` is NOT a known operator, family, or `prod(f)`, give a targeted
                    // unknown-predicate error (with fuzzy property/relation suggestions) instead of
                    // falling through to space-expression parsing!
                    if !is_known_family
                        && !is_known_op
                        && !raw.eq_ignore_ascii_case("prod")
                        && !raw.eq_ignore_ascii_case("pi")
                    {
                        let sugg = format_suggestions(&self.suggest_properties_and_relations(raw));
                        return Err(ParseError::unknown(
                            pos,
                            tok_end,
                            raw.clone(),
                            format!("{sugg}Expected a topological property (e.g. `compact(x)`, `t2(x)`), relation (`embeds(x, y)`, `surjects(x, y)`), operator, or family."),
                        ));
                    }
                }
            } else {
                // Bare 0-ary model axiom proposition inside a formula (e.g. `ch -> ...`, `diamond & exists(...)`).
                if !self.vars.contains_key(raw) && !self.next_starts_atom_continuation() {
                    if let Some(ax_id) = self.kb.resolve_axiom(raw) {
                        self.bump();
                        return Ok(Formula::Atom(Atom::Axiom { id: ax_id }));
                    }
                }
                // Helpful error if user wrote a bare property without `(x)`!
                if !self.vars.contains_key(raw)
                    && self.kb.resolve_space(raw).is_none()
                    && self.kb.resolve_property(raw).is_some()
                {
                    return Err(ParseError::syntax(
                        pos,
                        tok_end,
                        format!("property `{raw}` requires an explicit space argument"),
                        Some(format!("Apply `{raw}` to a quantified space variable, e.g. `exists(x, {raw}(x))` or `{raw}(R)`.")),
                    ));
                }
            }
        }

        // 3. Infix space-subject atom:
        //    `x embeds [qual*] in y` | `x ↪ y`
        //    `x contains [qual*] y`
        //    `x surjects [qual*] onto y` | `x ↠ y`
        //    `x is [qual*] image of y` | `x is [not] prop`
        //    `x in family`
        //    `x ~= y` | `x homeomorphic to y`
        let subj = self.parse_space_expr()?;
        if self.is_kw("embeds") || self.peek().kind == TokKind::EmbedSym {
            self.parse_embeds_rest(subj)
        } else if self.is_kw("contains") {
            self.parse_contains_rest(subj)
        } else if self.is_kw("surjects") || self.peek().kind == TokKind::SurjSym {
            self.parse_surjects_rest(subj)
        } else if self.peek().kind == TokKind::Homeo || self.is_kw("homeomorphic") {
            self.parse_homeo_rest(subj)
        } else if self.is_kw("in") {
            self.parse_in_family_rest(subj)
        } else if self.is_kw("is") {
            self.parse_is_rest(subj)
        } else {
            let tok = self.peek().clone();
            let subj_s = subj.to_string();
            let other = if subj_s == "y" { "z" } else { "y" };
            if tok.kind == TokKind::Eq {
                let extra_bind = if let SpaceExpr::Var { ref name } = subj {
                    format!(" If `{name}` was meant to be a cardinal variable, bind it as `{name} : card`.")
                } else {
                    String::new()
                };
                return Err(ParseError::scope(
                    tok.pos,
                    tok.end,
                    format!("cannot use `=` to compare space `{subj}`"),
                    Some(format!(
                        "For homeomorphism between spaces, write `{subj} ~= {other}` or `{subj} is homeomorphic to {other}`. To compare cardinalities, write `|{subj}| = ...`.{extra_bind}"
                    )),
                ));
            }
            if matches!(
                tok.kind,
                TokKind::Ne | TokKind::Lt | TokKind::Le | TokKind::Gt | TokKind::Ge
            ) {
                if let SpaceExpr::Var { ref name } = subj {
                    return Err(ParseError::scope(
                        tok.pos,
                        tok.end,
                        format!(
                            "cannot compare space variable `{name}` with {}",
                            tok.kind.describe()
                        ),
                        Some(format!(
                            "Bare quantifier variables default to spaces. To bind `{name}` as a cardinal or natural number, write `{name} : card` (or `{name} : nat`), e.g. `exists(..., {name} : card, ...)`. Or write `|{name}|` to compare its cardinality, or `{name} ~= {other}` for homeomorphism."
                        )),
                    ));
                }
                return Err(ParseError::syntax(
                    tok.pos,
                    tok.end,
                    format!(
                        "cannot compare space `{subj}` with {}",
                        tok.kind.describe()
                    ),
                    Some(format!(
                        "Use `{subj} ~= {other}` (or `{subj} is homeomorphic to {other}`) for homeomorphism, or `|{subj}|` to compare cardinalities."
                    )),
                ));
            }
            if tok.kind == TokKind::Tilde {
                return Err(ParseError::syntax(
                    tok.pos,
                    tok.end,
                    format!("expected a relation after space `{subj}`, found `~`"),
                    Some(format!(
                        "For homeomorphism, write `{subj} ~= {other}` or `{subj} is homeomorphic to {other}` (single `~` is logical negation)."
                    )),
                ));
            }
            if tok.kind == TokKind::Arrow {
                return Err(ParseError::syntax(
                    tok.pos,
                    tok.end,
                    format!("expected a relation after space `{subj}`, found `->`"),
                    Some(format!(
                        "`->` is logical implication between formulas, not a map between spaces. For a continuous surjection, write `{subj} surjects onto {other}` (or `surjects({subj}, {other})`)."
                    )),
                ));
            }
            if tok.kind.is_ident_ci("maps") {
                return Err(ParseError::syntax(
                    tok.pos,
                    tok.end,
                    format!("expected a relation after space `{subj}`, found `maps`"),
                    Some(format!(
                        "Use `{subj} surjects onto {other}` (or `{other} is a continuous image of {subj}`) instead of `maps onto`."
                    )),
                ));
            }
            Err(ParseError::syntax(
                tok.pos,
                tok.end,
                format!(
                    "expected a relation after space `{subj}`, found {}",
                    tok.kind.describe()
                ),
                Some(format!(
                    "Write a relation such as `{subj} embeds in {other}`, `{subj} surjects onto {other}`, `{subj} is compact`, `{subj} in discrete`, or `{subj} is homeomorphic to {other}` (`~=`)."
                )),
            ))
        }
    }

    fn call_followed_by_space_op(&self) -> bool {
        // Scan balanced parens starting at cursor + 1 to see what token follows `)`.
        let mut depth = 0usize;
        let mut i = self.cursor + 1;
        while i < self.tokens.len() {
            match self.tokens[i].kind {
                TokKind::LParen => depth += 1,
                TokKind::RParen => {
                    depth = depth.saturating_sub(1);
                    if depth == 0 {
                        let next = self.tokens.get(i + 1);
                        return next.is_some_and(|t| {
                            matches!(
                                t.kind,
                                TokKind::Star
                                    | TokKind::Plus
                                    | TokKind::Caret
                                    | TokKind::Homeo
                                    | TokKind::EmbedSym
                                    | TokKind::SurjSym
                            ) || matches!(
                                &t.kind,
                                TokKind::Ident(s)
                                    if matches!(
                                        s.to_ascii_lowercase().as_str(),
                                        "embeds" | "contains" | "surjects" | "in" | "is" | "homeomorphic"
                                    )
                            )
                        });
                    }
                }
                _ => {}
            }
            i += 1;
        }
        false
    }

    fn try_parse_relation_call(&mut self, lower: &str) -> Result<Option<Atom>, ParseError> {
        let preset_embed = match lower {
            "embeds" => Some(EmbedQuals::BARE),
            "closed_embeds" | "closed-embeds" => Some(EmbedQuals::CLOSED),
            "open_embeds" | "open-embeds" => Some(EmbedQuals::OPEN),
            "dense_embeds" | "dense-embeds" => Some(EmbedQuals::DENSE),
            "clopen_embeds" | "clopen-embeds" => Some(EmbedQuals::CLOPEN),
            _ => None,
        };
        if let Some(mut quals) = preset_embed {
            self.bump();
            self.expect(&TokKind::LParen, "`(`")?;
            // Optional qualifier keyword arguments before the two space arguments: e.g. `embeds(closed, x, y)` or `embeds(dense open, x, y)`
            let extra = self.parse_embed_quals();
            if !extra.is_bare() {
                quals = quals.union(extra);
                self.expect(&TokKind::Comma, "`,` after embedding qualifier")?;
            }
            let source = self.parse_space_expr()?;
            self.expect(&TokKind::Comma, "`,` between source and target spaces")?;
            let target = self.parse_space_expr()?;
            self.expect(&TokKind::RParen, "`)`")?;
            return Ok(Some(Atom::Embeds {
                source,
                target,
                quals,
            }));
        }

        let preset_contains = match lower {
            "contains" => Some(EmbedQuals::BARE),
            "closed_contains" | "closed-contains" => Some(EmbedQuals::CLOSED),
            "open_contains" | "open-contains" => Some(EmbedQuals::OPEN),
            "dense_contains" | "dense-contains" => Some(EmbedQuals::DENSE),
            "clopen_contains" | "clopen-contains" => Some(EmbedQuals::CLOPEN),
            _ => None,
        };
        if let Some(mut quals) = preset_contains {
            self.bump();
            self.expect(&TokKind::LParen, "`(`")?;
            let extra = self.parse_embed_quals();
            if !extra.is_bare() {
                quals = quals.union(extra);
                self.expect(&TokKind::Comma, "`,` after subspace qualifier")?;
            }
            let target = self.parse_space_expr()?;
            self.expect(&TokKind::Comma, "`,` between ambient space and subspace")?;
            let source = self.parse_space_expr()?;
            self.expect(&TokKind::RParen, "`)`")?;
            return Ok(Some(Atom::Embeds {
                source,
                target,
                quals,
            }));
        }

        let preset_surj = match lower {
            "surjects" => Some((MapQuals::CONTINUOUS, false)),
            "open_surjects" | "open-surjects" => Some((MapQuals { open: true, ..MapQuals::CONTINUOUS }.close(), false)),
            "closed_surjects" | "closed-surjects" => Some((MapQuals { closed: true, ..MapQuals::CONTINUOUS }.close(), false)),
            "quotient" | "quotient_map" | "quotient-map" => Some((MapQuals { quotient: true, ..MapQuals::CONTINUOUS }.close(), false)),
            "perfect_surjects" | "perfect-surjects" => Some((MapQuals { perfect: true, ..MapQuals::CONTINUOUS }.close(), false)),
            "proper_surjects" | "proper-surjects" => Some((MapQuals { proper: true, ..MapQuals::CONTINUOUS }.close(), false)),
            "monotone_surjects" | "monotone-surjects" => Some((MapQuals { monotone: true, ..MapQuals::CONTINUOUS }.close(), false)),
            "cell_like_surjects" | "cell-like-surjects" => Some((MapQuals { cell_like: true, ..MapQuals::CONTINUOUS }.close(), false)),
            "light_surjects" | "light-surjects" => Some((MapQuals { light: true, ..MapQuals::CONTINUOUS }.close(), false)),
            "finite_to_one_surjects" | "finite-to-one-surjects" => Some((MapQuals { finite_to_one: true, ..MapQuals::CONTINUOUS }.close(), false)),
            "continuous_image" | "continuous-image" | "image_of" | "image-of" => Some((MapQuals::CONTINUOUS, true)),
            _ => None,
        };
        if let Some((mut quals, reversed)) = preset_surj {
            self.bump();
            self.expect(&TokKind::LParen, "`(`")?;
            let saved = self.cursor;
            let extra = self.parse_map_quals();
            if self.cursor != saved && self.peek().kind == TokKind::Comma {
                self.bump();
                quals = quals.union(extra);
            } else {
                self.cursor = saved;
            }
            let a = self.parse_space_expr()?;
            self.expect(&TokKind::Comma, "`,`")?;
            let b = self.parse_space_expr()?;
            self.expect(&TokKind::RParen, "`)`")?;
            let (source, target) = if reversed { (b, a) } else { (a, b) };
            return Ok(Some(Atom::Surjects {
                source,
                target,
                quals,
            }));
        }

        if matches!(lower, "homeo" | "homeomorphic") {
            self.bump();
            self.expect(&TokKind::LParen, "`(`")?;
            let left = self.parse_space_expr()?;
            self.expect(&TokKind::Comma, "`,`")?;
            let right = self.parse_space_expr()?;
            self.expect(&TokKind::RParen, "`)`")?;
            return Ok(Some(Atom::Homeo { left, right }));
        }

        if matches!(lower, "in_family" | "in-family" | "member") {
            self.bump();
            self.expect(&TokKind::LParen, "`(`")?;
            let space = self.parse_space_expr()?;
            self.expect(&TokKind::Comma, "`,`")?;
            let (raw, pos, end) = self.expect_ident("family name")?;
            let family = self.kb.resolve_family(&raw).ok_or_else(|| {
                let sugg = format_suggestions(&self.suggest_families(&raw));
                ParseError::unknown(
                    pos,
                    end,
                    raw,
                    format!("{sugg}Expected a known space family (e.g. `discrete`, `indiscrete`, `cofinite`, `ordinal`)."),
                )
            })?;
            let mut conditions = Vec::new();
            while self.peek().kind == TokKind::Comma {
                self.bump();
                let (c, _, _) = self.expect_ident("family condition")?;
                conditions.push(c);
            }
            self.expect(&TokKind::RParen, "`)`")?;
            return Ok(Some(Atom::InFamily {
                space,
                family,
                conditions,
            }));
        }

        Ok(None)
    }

    fn resolve_nat_func(raw: &str) -> Option<&'static str> {
        match raw {
            "dim" | "covering_dim" | "covering-dim" => Some("dim"),
            "ind" | "small_inductive_dim" | "small-inductive-dim" => Some("ind"),
            "Ind" | "large_inductive_dim" | "large-inductive-dim" => Some("Ind"),
            "so" | "sequential_order" | "sequential-order" => Some("so"),
            _ => None,
        }
    }

    fn looks_like_nat_atom(&self) -> bool {
        match &self.peek().kind {
            TokKind::Ident(raw) => {
                if matches!(self.vars.get(raw), Some(Sort::Nat)) {
                    return true;
                }
                if raw.eq_ignore_ascii_case("inf") || raw.eq_ignore_ascii_case("infty") {
                    return true;
                }
                if Self::resolve_nat_func(raw).is_some() && self.peek_at(1).kind == TokKind::LParen
                {
                    return true;
                }
                false
            }
            TokKind::Number(_) => {
                // `0 <= dim(x)` or `2 = dim(x)` or `n + 1 <= dim(x)`: peek past `Number` and cmp op.
                let is_cmp = |k: &TokKind| {
                    matches!(
                        k,
                        TokKind::Eq | TokKind::Ne | TokKind::Lt | TokKind::Le | TokKind::Gt | TokKind::Ge
                    )
                };
                if is_cmp(&self.peek_at(1).kind) {
                    if let TokKind::Ident(ref rhs) = self.peek_at(2).kind {
                        if matches!(self.vars.get(rhs), Some(Sort::Nat))
                            || rhs.eq_ignore_ascii_case("inf")
                            || rhs.eq_ignore_ascii_case("infty")
                            || (Self::resolve_nat_func(rhs).is_some()
                                && self.peek_at(3).kind == TokKind::LParen)
                        {
                            return true;
                        }
                    }
                }
                false
            }
            _ => false,
        }
    }

    fn parse_nat_expr(&mut self) -> Result<NatExpr, ParseError> {
        let mut left = self.parse_nat_atom()?;
        while self.peek().kind == TokKind::Plus {
            self.bump();
            let right = self.parse_nat_atom()?;
            left = NatExpr::Add {
                left: Box::new(left),
                right: Box::new(right),
            };
        }
        Ok(left)
    }

    fn parse_nat_atom(&mut self) -> Result<NatExpr, ParseError> {
        if self.peek().kind == TokKind::LParen {
            self.bump();
            let inner = self.parse_nat_expr()?;
            self.expect(&TokKind::RParen, "`)` after natural-number expression")?;
            return Ok(inner);
        }
        if let TokKind::Number(n) = self.peek().kind {
            self.bump();
            return Ok(NatExpr::Lit { value: n });
        }
        let (raw, pos, end) = self.expect_ident("dimension or natural-number expression")?;
        if let Some(sort) = self.vars.get(&raw) {
            if *sort == Sort::Nat {
                return Ok(NatExpr::Var { name: raw });
            }
            let extra = if *sort == Sort::Space {
                format!(
                    "Bare quantifier variables default to spaces. To bind `{raw}` as a natural number, write `{raw} : nat` (e.g. `exists(..., {raw} : nat, ...)`)."
                )
            } else {
                format!("`{raw}` was bound as `{sort}`; to use it as a natural number, bind it as `{raw} : nat`.")
            };
            return Err(ParseError::scope(
                pos,
                end,
                format!("variable `{raw}` is a {sort}, expected a natural number"),
                Some(extra),
            ));
        }
        if raw.eq_ignore_ascii_case("inf") || raw.eq_ignore_ascii_case("infty") {
            return Ok(NatExpr::Inf);
        }
        if (raw.eq_ignore_ascii_case("max") || raw.eq_ignore_ascii_case("min"))
            && self.peek().kind == TokKind::LParen
        {
            self.bump();
            let a = self.parse_nat_expr()?;
            self.expect(&TokKind::Comma, "`,` in max/min")?;
            let b = self.parse_nat_expr()?;
            self.expect(&TokKind::RParen, "`)` after max/min")?;
            return Ok(if raw.eq_ignore_ascii_case("max") {
                NatExpr::Max {
                    left: Box::new(a),
                    right: Box::new(b),
                }
            } else {
                NatExpr::Min {
                    left: Box::new(a),
                    right: Box::new(b),
                }
            });
        }
        if let Some(func) = Self::resolve_nat_func(&raw) {
            self.expect(&TokKind::LParen, "`(` after dimension/order invariant")?;
            let space = self.parse_space_expr()?;
            self.expect(&TokKind::RParen, "`)` after space argument")?;
            return Ok(NatExpr::Func {
                func: func.to_string(),
                space: Box::new(space),
            });
        }
        let looks_like_nat_var = raw.len() <= 2 && raw.chars().all(|c| c.is_ascii_alphabetic() || c.is_ascii_digit());
        if looks_like_nat_var {
            return Err(ParseError::unknown(
                pos,
                end,
                raw.clone(),
                format!(
                    "`{raw}` is not a bound natural-number variable. To bind `{raw}` as a natural number, write `{raw} : nat` (e.g. `exists(..., {raw} : nat, ...)`). Expected a natural number, `inf`, a `nat` variable, or `dim(x)`/`ind(x)`/`Ind(x)`/`so(x)`."
                ),
            ));
        }
        let sugg = format_suggestions(&suggest_closest(
            &raw,
            ["dim", "ind", "Ind", "so", "inf", "max", "min"].into_iter(),
            3,
        ));
        Err(ParseError::unknown(
            pos,
            end,
            raw,
            format!("{sugg}Expected a natural number, `inf`, a bound `nat` variable, or `dim(x)`/`ind(x)`/`Ind(x)`/`so(x)`."),
        ))
    }

    fn looks_like_card_atom(&self) -> bool {
        match &self.peek().kind {
            TokKind::Pipe | TokKind::Number(_) => true,
            TokKind::Ident(raw) => {
                if matches!(
                    self.vars.get(raw),
                    Some(Sort::Space | Sort::Nat | Sort::Family)
                ) {
                    return false;
                }
                if matches!(self.vars.get(raw), Some(Sort::Card | Sort::Ord)) {
                    return true;
                }
                if raw.eq_ignore_ascii_case("max") || raw.eq_ignore_ascii_case("min") {
                    return self.peek_at(1).kind == TokKind::LParen;
                }
                if KbIndex::resolve_card_func(raw).is_some()
                    && self.peek_at(1).kind == TokKind::LParen
                {
                    return true;
                }
                if KbIndex::resolve_card_const(raw).is_some()
                    && self.kb.resolve_space(raw).is_none()
                    && self.kb.resolve_property(raw).is_none()
                {
                    return true;
                }
                if KbIndex::resolve_card_const(raw).is_some()
                    && matches!(
                        self.peek_at(1).kind,
                        TokKind::Eq
                            | TokKind::Ne
                            | TokKind::Lt
                            | TokKind::Le
                            | TokKind::Gt
                            | TokKind::Ge
                            | TokKind::Caret
                            | TokKind::Plus
                    )
                {
                    return true;
                }
                false
            }
            _ => false,
        }
    }

    fn parse_embed_quals(&mut self) -> EmbedQuals {
        let mut q = EmbedQuals::BARE;
        loop {
            // Inside the list a tilde negates ONE image predicate. In contrast, a tilde
            // before `embeds(...)` negates the existence of an embedding.
            if self.eat_kw("clopen") {
                q = q.union(EmbedQuals::CLOPEN);
                continue;
            }
            let negative = self.peek().kind == TokKind::Tilde;
            let TokKind::Ident(name) = &self.peek_at(usize::from(negative)).kind else {
                break;
            };
            let Some(pred) = crate::image::Image::parse(name, negative) else {
                break;
            };
            if negative {
                self.bump();
            }
            self.bump();
            q.insert(pred);
        }
        q
    }

    fn parse_map_quals(&mut self) -> MapQuals {
        let mut q = MapQuals::CONTINUOUS;
        loop {
            if self.eat_kw("continuous") {
                // default
            } else if self.eat_kw("open") {
                q.open = true;
            } else if self.eat_kw("closed") {
                q.closed = true;
            } else if self.eat_kw("quotient") {
                q.quotient = true;
            } else if self.eat_kw("perfect") {
                q.perfect = true;
            } else if self.eat_kw("proper") {
                q.proper = true;
            } else if self.eat_kw("monotone") {
                q.monotone = true;
            } else if self.eat_kw("cell-like") || self.eat_kw("cell_like") {
                q.cell_like = true;
            } else if self.eat_kw("light") {
                q.light = true;
            } else if self.eat_kw("finite-to-one") || self.eat_kw("finite_to_one") {
                q.finite_to_one = true;
            } else {
                break;
            }
        }
        q.close()
    }

    fn parse_embeds_rest(&mut self, source: SpaceExpr) -> Result<Formula, ParseError> {
        let quals = if self.peek().kind == TokKind::EmbedSym {
            self.bump();
            self.parse_embed_quals()
        } else {
            self.bump();
            let q = self.parse_embed_quals();
            if !(self.eat_kw("in") || self.eat_kw("into")) {
                let tok = self.peek().clone();
                return Err(ParseError::syntax(
                    tok.pos,
                    tok.end,
                    format!(
                        "expected `in` or `into` after `embeds`, found {}",
                        tok.kind.describe()
                    ),
                    Some(format!(
                        "Write `{source} embeds in y` (or `{source} embeds closed in y`), or use call form `embeds({source}, y)`."
                    )),
                ));
            }
            q
        };
        let target = self.parse_space_expr()?;
        Ok(Formula::Atom(Atom::Embeds {
            source,
            target,
            quals,
        }))
    }

    fn parse_contains_rest(&mut self, target: SpaceExpr) -> Result<Formula, ParseError> {
        self.bump();
        let quals = self.parse_embed_quals();
        let source = self.parse_space_expr()?;
        Ok(Formula::Atom(Atom::Embeds {
            source,
            target,
            quals,
        }))
    }

    fn parse_surjects_rest(&mut self, source: SpaceExpr) -> Result<Formula, ParseError> {
        let quals = if self.peek().kind == TokKind::SurjSym {
            self.bump();
            self.parse_map_quals()
        } else {
            self.bump();
            let q = self.parse_map_quals();
            if !self.eat_kw("onto") {
                let tok = self.peek().clone();
                return Err(ParseError::syntax(
                    tok.pos,
                    tok.end,
                    format!(
                        "expected `onto` after `surjects`, found {}",
                        tok.kind.describe()
                    ),
                    Some(format!(
                        "Write `{source} surjects onto y` (with optional qualifiers like `{source} surjects open onto y`), or use call form `surjects({source}, y)`."
                    )),
                ));
            }
            q
        };
        let target = self.parse_space_expr()?;
        Ok(Formula::Atom(Atom::Surjects {
            source,
            target,
            quals,
        }))
    }

    fn parse_homeo_rest(&mut self, left: SpaceExpr) -> Result<Formula, ParseError> {
        if self.peek().kind == TokKind::Homeo {
            self.bump();
        } else {
            self.bump();
            if !self.eat_kw("to") {
                let tok = self.peek().clone();
                return Err(ParseError::syntax(
                    tok.pos,
                    tok.end,
                    format!(
                        "expected `to` after `homeomorphic`, found {}",
                        tok.kind.describe()
                    ),
                    Some(format!(
                        "Write `{left} homeomorphic to y`, `{left} ~= y`, or `homeo({left}, y)`."
                    )),
                ));
            }
        }
        let right = self.parse_space_expr()?;
        Ok(Formula::Atom(Atom::Homeo { left, right }))
    }

    fn parse_in_family_rest(&mut self, space: SpaceExpr) -> Result<Formula, ParseError> {
        self.bump();
        let (raw, pos, end) = self.expect_ident("family name")?;
        let family = self.kb.resolve_family(&raw).ok_or_else(|| {
            let sugg = format_suggestions(&self.suggest_families(&raw));
            ParseError::unknown(
                pos,
                end,
                raw,
                format!("{sugg}Expected a known space family (e.g. `discrete`, `indiscrete`, `cofinite`, `ordinal`)."),
            )
        })?;
        let mut conditions = Vec::new();
        if self.peek().kind == TokKind::LParen {
            self.bump();
            loop {
                let (c, _, _) = self.expect_ident("family condition")?;
                conditions.push(c);
                if self.peek().kind == TokKind::Comma {
                    self.bump();
                } else {
                    break;
                }
            }
            self.expect(&TokKind::RParen, "`)` after family conditions")?;
        }
        Ok(Formula::Atom(Atom::InFamily {
            space,
            family,
            conditions,
        }))
    }

    fn parse_is_rest(&mut self, space: SpaceExpr) -> Result<Formula, ParseError> {
        self.bump();
        let negated = self.eat_kw("not");
        // `x is [not] homeomorphic to y` / `x is [not] homeo to y`
        if self.is_kw("homeomorphic") || self.is_kw("homeo") {
            let atom = self.parse_homeo_rest(space)?;
            return Ok(if negated { Formula::Not(Box::new(atom)) } else { atom });
        }
        // Optional article `a` / `an` before `image of` or `[closed|open|dense|clopen] subspace/subset of`
        let had_article = self.eat_kw("a") || self.eat_kw("an");
        let saved = self.cursor;
        let mut quals = self.parse_map_quals();
        if self.eat_kw("image") {
            if !self.eat_kw("of") {
                let tok = self.peek().clone();
                return Err(ParseError::syntax(
                    tok.pos,
                    tok.end,
                    format!("expected `of` after `image`, found {}", tok.kind.describe()),
                    Some(format!("Write `{space} is a continuous image of y`, or `surjects(y, {space})`." )),
                ));
            }
            let source = self.parse_space_expr()?;
            let atom = Formula::Atom(Atom::Surjects {
                source,
                target: space,
                quals,
            });
            return Ok(if negated { Formula::Not(Box::new(atom)) } else { atom });
        }
        if quals.quotient && self.eat_kw("of") {
            quals = quals.close();
            let source = self.parse_space_expr()?;
            let atom = Formula::Atom(Atom::Surjects {
                source,
                target: space,
                quals,
            });
            return Ok(if negated { Formula::Not(Box::new(atom)) } else { atom });
        }
        // `x is [not] [a] [closed|open|dense|clopen] subspace/subset of y`
        self.cursor = saved;
        let emb_quals = self.parse_embed_quals();
        if self.eat_kw("subspace") || self.eat_kw("subset") {
            if !self.eat_kw("of") {
                let tok = self.peek().clone();
                return Err(ParseError::syntax(
                    tok.pos,
                    tok.end,
                    format!("expected `of` after `subspace`/`subset`, found {}", tok.kind.describe()),
                    Some(format!("Write `{space} is a subspace of y` (or `{space} embeds in y`).")),
                ));
            }
            let target = self.parse_space_expr()?;
            let atom = Formula::Atom(Atom::Embeds {
                source: space,
                target,
                quals: emb_quals,
            });
            return Ok(if negated { Formula::Not(Box::new(atom)) } else { atom });
        }
        self.cursor = saved;
        let (raw, pos, end) = self.expect_ident("property or condition name")?;
        if had_article && self.is_kw("space") {
            if let Some((prop_id, prop_pos)) = self.kb.resolve_property(&raw) {
                self.bump(); // `space`
                let atom = Formula::Atom(Atom::Prop {
                    prop: prop_id,
                    space,
                });
                let eff_pos = prop_pos ^ negated;
                return Ok(if eff_pos {
                    atom
                } else {
                    Formula::Not(Box::new(atom))
                });
            }
            if let Some(fam_id) = self.kb.resolve_family(&raw) {
                self.bump(); // `space`
                let atom = Formula::Atom(Atom::InFamily {
                    space,
                    family: fam_id,
                    conditions: Vec::new(),
                });
                return Ok(if negated { Formula::Not(Box::new(atom)) } else { atom });
            }
        }
        if let Some((prop_id, prop_pos)) = self.kb.resolve_property(&raw) {
            let atom = Formula::Atom(Atom::Prop {
                prop: prop_id,
                space,
            });
            let eff_pos = prop_pos ^ negated;
            return Ok(if eff_pos {
                atom
            } else {
                Formula::Not(Box::new(atom))
            });
        }
        if let Some(cond_id) = self.kb.resolve_condition(&raw) {
            let atom = Formula::Atom(Atom::Cond {
                cond: cond_id,
                space,
            });
            return Ok(if negated { Formula::Not(Box::new(atom)) } else { atom });
        }
        let sugg = format_suggestions(&self.suggest_properties_and_relations(&raw));
        Err(ParseError::unknown(
            pos,
            end,
            raw,
            format!("{sugg}Expected a topological property (e.g. `compact`, `t2`), condition, `homeomorphic to`, `a subspace of`, or `a continuous image of`."),
        ))
    }

    fn parse_space_expr(&mut self) -> Result<SpaceExpr, ParseError> {
        self.parse_space_sum()
    }

    fn parse_space_sum(&mut self) -> Result<SpaceExpr, ParseError> {
        let mut left = self.parse_space_prod()?;
        while self.peek().kind == TokKind::Plus {
            self.bump();
            let right = self.parse_space_prod()?;
            left = SpaceExpr::Op {
                op: "sum".to_string(),
                args: vec![left, right],
            };
        }
        Ok(left)
    }

    fn parse_space_prod(&mut self) -> Result<SpaceExpr, ParseError> {
        let mut left = self.parse_space_pow()?;
        while self.peek().kind == TokKind::Star {
            self.bump();
            let right = self.parse_space_pow()?;
            left = SpaceExpr::Op {
                op: "product".to_string(),
                args: vec![left, right],
            };
        }
        Ok(left)
    }

    fn parse_space_pow(&mut self) -> Result<SpaceExpr, ParseError> {
        let base = self.parse_space_atom()?;
        if self.peek().kind == TokKind::Caret {
            self.bump();
            let exp = self.parse_card_atom()?;
            Ok(SpaceExpr::Power {
                base: Box::new(base),
                exp: Box::new(exp),
            })
        } else {
            Ok(base)
        }
    }

    fn parse_space_atom(&mut self) -> Result<SpaceExpr, ParseError> {
        if self.peek().kind == TokKind::LParen {
            self.bump();
            let inner = self.parse_space_expr()?;
            self.expect(&TokKind::RParen, "`)` after space expression")?;
            return Ok(inner);
        }

        let (raw, pos, end) = self.expect_ident("space expression")?;

        if let Some(sort) = self.vars.get(&raw) {
            if *sort == Sort::Space {
                return Ok(SpaceExpr::Var { name: raw });
            } else if self.peek().kind == TokKind::Caret && matches!(sort, Sort::Card | Sort::Ord) {
                return Err(ParseError::scope(
                    pos,
                    end,
                    format!("variable `{raw}` has sort {sort}, expected a space as the base of `{raw}^...`"),
                    Some(format!(
                        "A space power `x^{raw}` takes a space variable (or named space) as its base and a cardinal (`{raw} : card`) as its exponent."
                    )),
                ));
            } else {
                return Err(ParseError::scope(
                    pos,
                    end,
                    format!("variable `{raw}` has sort {sort}, expected a space"),
                    Some(format!("`{raw}` was bound as `{sort}`; use a space variable or named space here.")),
                ));
            }
        }

        if self.peek().kind == TokKind::LParen {
            // Arbitrary indexed product `prod(f)` where `f` is a bound `family` variable!
            if raw.eq_ignore_ascii_case("prod") || raw.eq_ignore_ascii_case("pi") {
                if let TokKind::Ident(ref fam_name) = self.peek_at(1).kind {
                    if matches!(self.vars.get(fam_name), Some(Sort::Family))
                        && self.peek_at(2).kind == TokKind::RParen
                    {
                        let family = fam_name.clone();
                        self.bump(); // `(`
                        self.bump(); // `fam_name`
                        self.bump(); // `)`
                        return Ok(SpaceExpr::IndexedProd { family });
                    }
                }
            }
            if let Some(op_id) = self.kb.resolve_operator(&raw) {
                self.bump();
                let mut args = Vec::new();
                if self.peek().kind != TokKind::RParen {
                    loop {
                        args.push(self.parse_space_expr()?);
                        if self.peek().kind == TokKind::Comma {
                            self.bump();
                        } else {
                            break;
                        }
                    }
                }
                self.expect(&TokKind::RParen, "`)` after operator arguments")?;
                // Unary shorthand `cp(x)` / `c_p(x)` -> `pointwise-function-space(x, real-line)`.
                if op_id == "pointwise-function-space"
                    && args.len() == 1
                    && self.kb.space_idx.contains_key("real-line")
                {
                    args.push(SpaceExpr::Named {
                        id: "real-line".to_string(),
                    });
                }
                return Ok(SpaceExpr::Op { op: op_id, args });
            }
            if let Some(fam_id) = self.kb.resolve_family(&raw) {
                self.bump();
                let mut args = Vec::new();
                if self.peek().kind != TokKind::RParen {
                    loop {
                        args.push(self.parse_card_expr()?);
                        if self.peek().kind == TokKind::Comma {
                            self.bump();
                        } else {
                            break;
                        }
                    }
                }
                self.expect(&TokKind::RParen, "`)` after family arguments")?;
                return Ok(SpaceExpr::Family {
                    family: fam_id,
                    args,
                });
            }
            let sugg = format_suggestions(&self.suggest_spaces_and_ops(&raw));
            return Err(ParseError::unknown(
                pos,
                end,
                raw,
                format!("{sugg}Expected a known space operator (e.g. `vietoris(x)`, `cp(x)`, `ck(x)`) or parametrized family (e.g. `discrete(aleph_1)`)."),
            ));
        }

        if let Some(space_id) = self.kb.resolve_space(&raw) {
            return Ok(SpaceExpr::Named { id: space_id });
        }

        let looks_like_var = raw.len() <= 2 && raw.chars().all(|c| c.is_ascii_alphabetic() || c.is_ascii_digit());
        if looks_like_var {
            if self.peek().kind == TokKind::Caret {
                if matches!(&self.peek_at(1).kind, TokKind::Ident(rhs) if rhs == &raw) {
                    return Err(ParseError::scope(
                        pos,
                        self.peek_at(1).end,
                        format!("unbound variable `{raw}` used as both base and exponent in `{raw}^{raw}`"),
                        Some(format!(
                            "In a space power `x^k`, the base must be a space (e.g. `x`) and the exponent must be a cardinal (`k : card`), so the same variable `{raw}` cannot be both. Try `exists(x, y, {raw} : card, y homeomorphic to x^{raw})`."
                        )),
                    ));
                }
                return Err(ParseError::unknown(
                    pos,
                    end,
                    raw.clone(),
                    format!(
                        "`{raw}` is not a bound space variable or named space. In a space power `{raw}^k`, bind the base as a space (`exists({raw}, ...)`) and the exponent as a cardinal (`k : card`)."
                    ),
                ));
            }
            return Err(ParseError::unknown(
                pos,
                end,
                raw.clone(),
                format!("`{raw}` is not a bound variable or named space. Did you forget to bind it with `exists({raw}, ...)` or `forall({raw}, ...)`?"),
            ));
        }
        let sugg = format_suggestions(&self.suggest_spaces_and_ops(&raw));
        Err(ParseError::unknown(
            pos,
            end,
            raw,
            format!("{sugg}Expected a bound space variable, named space (e.g. `R`, `I`, `omega_1`, `beta-nat`), operator, or family."),
        ))
    }

    fn parse_cmp_op(&mut self) -> Result<CmpOp, ParseError> {
        let tok = self.peek().clone();
        let op = match tok.kind {
            TokKind::Eq => CmpOp::Eq,
            TokKind::Ne => CmpOp::Ne,
            TokKind::Lt => CmpOp::Lt,
            TokKind::Le => CmpOp::Le,
            TokKind::Gt => CmpOp::Gt,
            TokKind::Ge => CmpOp::Ge,
            _ => {
                return Err(ParseError::syntax(
                    tok.pos,
                    tok.end,
                    format!(
                        "expected comparison operator (`=`, `!=`, `<`, `<=`, `>`, `>=`), found {}",
                        tok.kind.describe()
                    ),
                    Some("Compare cardinals or dimensions using `=`, `!=`, `<`, `<=`, `>`, or `>=`.".to_string()),
                ));
            }
        };
        self.bump();
        Ok(op)
    }

    fn parse_card_expr(&mut self) -> Result<CardExpr, ParseError> {
        let mut left = self.parse_card_pow()?;
        while self.peek().kind == TokKind::Star {
            self.bump();
            let right = self.parse_card_pow()?;
            left = CardExpr::Mul {
                left: Box::new(left),
                right: Box::new(right),
            };
        }
        Ok(left)
    }

    fn parse_card_pow(&mut self) -> Result<CardExpr, ParseError> {
        let mut base = self.parse_card_atom()?;
        while self.peek().kind == TokKind::Plus {
            let plus_pos = self.peek().pos;
            self.bump();
            if matches!(
                self.peek().kind,
                TokKind::Number(_) | TokKind::Ident(_) | TokKind::LParen | TokKind::Pipe
            ) {
                let rhs = self.peek().clone();
                return Err(ParseError::syntax(
                    plus_pos,
                    rhs.end,
                    format!(
                        "binary `+` is not supported on cardinals (found `+ {}`)",
                        rhs.kind.describe()
                    ),
                    Some(format!(
                        "Use postfix `+` for the cardinal successor (e.g. `{base}+` or `aleph_0+`), not binary `+ 1`. For natural-number addition, bind a `nat` variable (`n : nat`)."
                    )),
                ));
            }
            base = CardExpr::Succ {
                inner: Box::new(base),
            };
        }
        if self.peek().kind == TokKind::Caret {
            self.bump();
            let exp = self.parse_card_pow()?;
            let folded = match (&base, &exp) {
                (CardExpr::Nat { value: 2 }, CardExpr::Const { id }) if id == "aleph0" => {
                    Some(CardExpr::Const { id: "c".to_string() })
                }
                (CardExpr::Nat { value: 2 }, CardExpr::Const { id }) if id == "aleph1" => {
                    Some(CardExpr::Const { id: "powerOne".to_string() })
                }
                (CardExpr::Nat { value: 2 }, CardExpr::Const { id }) if id == "c" => {
                    Some(CardExpr::Const { id: "power".to_string() })
                }
                (CardExpr::Nat { value: 2 }, CardExpr::Const { id }) if id == "powerOne" => {
                    Some(CardExpr::Const { id: "doublePowerOne".to_string() })
                }
                (CardExpr::Nat { value: 2 }, CardExpr::Const { id }) if id == "power" => {
                    Some(CardExpr::Const { id: "doublePower".to_string() })
                }
                _ => None,
            };
            Ok(folded.unwrap_or(CardExpr::Pow {
                base: Box::new(base),
                exp: Box::new(exp),
            }))
        } else {
            Ok(base)
        }
    }

    fn parse_card_atom(&mut self) -> Result<CardExpr, ParseError> {
        if self.peek().kind == TokKind::LParen {
            self.bump();
            let inner = self.parse_card_expr()?;
            self.expect(&TokKind::RParen, "`)` after cardinal expression")?;
            return Ok(inner);
        }
        if self.peek().kind == TokKind::Pipe {
            self.bump();
            let space = self.parse_space_expr()?;
            self.expect(&TokKind::Pipe, "closing `|` for cardinality `|x|`")?;
            return Ok(CardExpr::Func {
                func: "size".to_string(),
                space: Box::new(space),
            });
        }
        if let TokKind::Number(n) = self.peek().kind {
            self.bump();
            return Ok(CardExpr::Nat { value: n });
        }

        let (raw, pos, end) = self.expect_ident("cardinal expression")?;

        if raw.eq_ignore_ascii_case("max") || raw.eq_ignore_ascii_case("min") {
            let is_max = raw.eq_ignore_ascii_case("max");
            self.expect(&TokKind::LParen, "`(` after max/min")?;
            let left = self.parse_card_expr()?;
            self.expect(&TokKind::Comma, "`,` in max/min")?;
            let right = self.parse_card_expr()?;
            self.expect(&TokKind::RParen, "`)` after max/min")?;
            return Ok(if is_max {
                CardExpr::Max {
                    left: Box::new(left),
                    right: Box::new(right),
                }
            } else {
                CardExpr::Min {
                    left: Box::new(left),
                    right: Box::new(right),
                }
            });
        }

        if let Some(sort) = self.vars.get(&raw) {
            if matches!(sort, Sort::Card | Sort::Ord) {
                return Ok(CardExpr::Var { name: raw });
            }
            let help = if *sort == Sort::Space {
                format!(
                    "Bare quantifier variables default to spaces. To bind `{raw}` as a cardinal (for exponents like `x^{raw}` or cardinal comparisons), write `{raw} : card` (e.g. `exists(..., {raw} : card, ...)`), or write `|{raw}|` for the cardinality of the space `{raw}`."
                )
            } else {
                format!(
                    "`{raw}` was bound as `{sort}`; to use it as a cardinal exponent or value, bind it as `{raw} : card`."
                )
            };
            return Err(ParseError::scope(
                pos,
                end,
                format!("variable `{raw}` is a {sort}, expected a cardinal"),
                Some(help),
            ));
        }

        if self.peek().kind == TokKind::LParen {
            if let Some(func) = KbIndex::resolve_card_func(&raw) {
                self.bump();
                let space = self.parse_space_expr()?;
                self.expect(&TokKind::RParen, "`)` after cardinal function argument")?;
                return Ok(CardExpr::Func {
                    func: func.to_string(),
                    space: Box::new(space),
                });
            }
        }

        if let Some(c) = KbIndex::resolve_card_const(&raw) {
            return Ok(CardExpr::Const { id: c.to_string() });
        }

        let looks_like_card_var = (raw.len() <= 2
            && raw.chars().all(|c| c.is_ascii_alphabetic() || c.is_ascii_digit()))
            || matches!(
                raw.to_ascii_lowercase().as_str(),
                "kappa" | "lambda" | "mu" | "nu" | "alpha" | "beta" | "gamma" | "card"
            );
        if looks_like_card_var {
            return Err(ParseError::unknown(
                pos,
                end,
                raw.clone(),
                format!(
                    "`{raw}` is not a bound cardinal variable or cardinal constant. To quantify over a cardinal (e.g. as an exponent in `x^{raw}`), bind it with `: card` — e.g. `exists(..., {raw} : card, ...)` or `exists({raw} : card, ...)`. Built-in cardinals include `0`, `1`, `2`, `aleph_0`, `aleph_1`, `c`, and `|x|`."
                ),
            ));
        }
        let sugg = format_suggestions(&self.suggest_card_symbols(&raw));
        Err(ParseError::unknown(
            pos,
            end,
            raw,
            format!("{sugg}Expected a cardinal constant (`aleph_0`, `aleph_1`, `c`, `b`, `d`), bound cardinal variable (`k : card`), or cardinal function (`w(x)`, `d(x)`, `|x|`)."),
        ))
    }
}

fn wrap_quants(quant: Quantifier, binders: Vec<(String, Sort)>, mut body: Formula) -> Formula {
    for (var, sort) in binders.into_iter().rev() {
        body = Formula::Quant {
            quant,
            var,
            sort,
            body: Box::new(body),
        };
    }
    body
}

/// Substitute a space variable `var` with a `SpaceExpr` throughout a formula.
pub fn subst_space_formula(formula: &Formula, var: &str, replacement: &SpaceExpr) -> Formula {
    match formula {
        Formula::True => Formula::True,
        Formula::False => Formula::False,
        Formula::Not(f) => Formula::Not(Box::new(subst_space_formula(f, var, replacement))),
        Formula::And(fs) => Formula::And(
            fs.iter()
                .map(|f| subst_space_formula(f, var, replacement))
                .collect(),
        ),
        Formula::Or(fs) => Formula::Or(
            fs.iter()
                .map(|f| subst_space_formula(f, var, replacement))
                .collect(),
        ),
        Formula::Implies(a, b) => Formula::Implies(
            Box::new(subst_space_formula(a, var, replacement)),
            Box::new(subst_space_formula(b, var, replacement)),
        ),
        Formula::Iff(a, b) => Formula::Iff(
            Box::new(subst_space_formula(a, var, replacement)),
            Box::new(subst_space_formula(b, var, replacement)),
        ),
        Formula::Quant {
            quant,
            var: bv,
            sort,
            body,
        } => {
            if bv == var && *sort == Sort::Space {
                formula.clone()
            } else {
                Formula::Quant {
                    quant: *quant,
                    var: bv.clone(),
                    sort: *sort,
                    body: Box::new(subst_space_formula(body, var, replacement)),
                }
            }
        }
        Formula::MemberQuant {
            quant,
            var: bv,
            family,
            body,
        } => {
            if bv == var {
                formula.clone()
            } else {
                Formula::MemberQuant {
                    quant: *quant,
                    var: bv.clone(),
                    family: family.clone(),
                    body: Box::new(subst_space_formula(body, var, replacement)),
                }
            }
        }
        Formula::Atom(a) => Formula::Atom(subst_space_atom(a, var, replacement)),
    }
}

fn subst_space_atom(atom: &Atom, var: &str, replacement: &SpaceExpr) -> Atom {
    match atom {
        Atom::Prop { prop, space } => Atom::Prop {
            prop: prop.clone(),
            space: subst_space_expr(space, var, replacement),
        },
        Atom::Cond { cond, space } => Atom::Cond {
            cond: cond.clone(),
            space: subst_space_expr(space, var, replacement),
        },
        Atom::InFamily {
            space,
            family,
            conditions,
        } => Atom::InFamily {
            space: subst_space_expr(space, var, replacement),
            family: family.clone(),
            conditions: conditions.clone(),
        },
        Atom::Embeds {
            source,
            target,
            quals,
        } => Atom::Embeds {
            source: subst_space_expr(source, var, replacement),
            target: subst_space_expr(target, var, replacement),
            quals: *quals,
        },
        Atom::Surjects {
            source,
            target,
            quals,
        } => Atom::Surjects {
            source: subst_space_expr(source, var, replacement),
            target: subst_space_expr(target, var, replacement),
            quals: *quals,
        },
        Atom::Homeo { left, right } => Atom::Homeo {
            left: subst_space_expr(left, var, replacement),
            right: subst_space_expr(right, var, replacement),
        },
        Atom::CardCmp { left, op, right } => Atom::CardCmp {
            left: subst_space_card(left, var, replacement),
            op: *op,
            right: subst_space_card(right, var, replacement),
        },
        Atom::NatCmp { left, op, right } => Atom::NatCmp {
            left: subst_space_nat(left, var, replacement),
            op: *op,
            right: subst_space_nat(right, var, replacement),
        },
        Atom::Axiom { id } => Atom::Axiom { id: id.clone() },
    }
}

fn subst_space_nat(n: &NatExpr, var: &str, replacement: &SpaceExpr) -> NatExpr {
    match n {
        NatExpr::Var { .. } | NatExpr::Lit { .. } | NatExpr::Inf => n.clone(),
        NatExpr::Func { func, space } => NatExpr::Func {
            func: func.clone(),
            space: Box::new(subst_space_expr(space, var, replacement)),
        },
        NatExpr::Add { left, right } => NatExpr::Add {
            left: Box::new(subst_space_nat(left, var, replacement)),
            right: Box::new(subst_space_nat(right, var, replacement)),
        },
        NatExpr::Max { left, right } => NatExpr::Max {
            left: Box::new(subst_space_nat(left, var, replacement)),
            right: Box::new(subst_space_nat(right, var, replacement)),
        },
        NatExpr::Min { left, right } => NatExpr::Min {
            left: Box::new(subst_space_nat(left, var, replacement)),
            right: Box::new(subst_space_nat(right, var, replacement)),
        },
    }
}

pub fn subst_space_expr(space: &SpaceExpr, var: &str, replacement: &SpaceExpr) -> SpaceExpr {
    match space {
        SpaceExpr::Var { name } if name == var => replacement.clone(),
        SpaceExpr::Var { .. } | SpaceExpr::Named { .. } | SpaceExpr::IndexedProd { .. } => {
            space.clone()
        }
        SpaceExpr::Family { family, args } => SpaceExpr::Family {
            family: family.clone(),
            args: args
                .iter()
                .map(|a| subst_space_card(a, var, replacement))
                .collect(),
        },
        SpaceExpr::Op { op, args } => SpaceExpr::Op {
            op: op.clone(),
            args: args
                .iter()
                .map(|a| subst_space_expr(a, var, replacement))
                .collect(),
        },
        SpaceExpr::Power { base, exp } => SpaceExpr::Power {
            base: Box::new(subst_space_expr(base, var, replacement)),
            exp: Box::new(subst_space_card(exp, var, replacement)),
        },
    }
}

fn subst_space_card(card: &CardExpr, var: &str, replacement: &SpaceExpr) -> CardExpr {
    match card {
        CardExpr::Const { .. } | CardExpr::Nat { .. } | CardExpr::Var { .. } => card.clone(),
        CardExpr::Func { func, space } => CardExpr::Func {
            func: func.clone(),
            space: Box::new(subst_space_expr(space, var, replacement)),
        },
        CardExpr::Succ { inner } => CardExpr::Succ {
            inner: Box::new(subst_space_card(inner, var, replacement)),
        },
        CardExpr::Pow { base, exp } => CardExpr::Pow {
            base: Box::new(subst_space_card(base, var, replacement)),
            exp: Box::new(subst_space_card(exp, var, replacement)),
        },
        CardExpr::Max { left, right } => CardExpr::Max {
            left: Box::new(subst_space_card(left, var, replacement)),
            right: Box::new(subst_space_card(right, var, replacement)),
        },
        CardExpr::Min { left, right } => CardExpr::Min {
            left: Box::new(subst_space_card(left, var, replacement)),
            right: Box::new(subst_space_card(right, var, replacement)),
        },
        CardExpr::Mul { left, right } => CardExpr::Mul {
            left: Box::new(subst_space_card(left, var, replacement)),
            right: Box::new(subst_space_card(right, var, replacement)),
        },
    }
}

/// Substitute a cardinal/ordinal variable `var` with a `CardExpr` throughout a formula.
pub fn subst_card_formula(formula: &Formula, var: &str, replacement: &CardExpr) -> Formula {
    match formula {
        Formula::True => Formula::True,
        Formula::False => Formula::False,
        Formula::Not(f) => Formula::Not(Box::new(subst_card_formula(f, var, replacement))),
        Formula::And(fs) => Formula::And(
            fs.iter()
                .map(|f| subst_card_formula(f, var, replacement))
                .collect(),
        ),
        Formula::Or(fs) => Formula::Or(
            fs.iter()
                .map(|f| subst_card_formula(f, var, replacement))
                .collect(),
        ),
        Formula::Implies(a, b) => Formula::Implies(
            Box::new(subst_card_formula(a, var, replacement)),
            Box::new(subst_card_formula(b, var, replacement)),
        ),
        Formula::Iff(a, b) => Formula::Iff(
            Box::new(subst_card_formula(a, var, replacement)),
            Box::new(subst_card_formula(b, var, replacement)),
        ),
        Formula::Quant {
            quant,
            var: bv,
            sort,
            body,
        } => {
            if bv == var && matches!(sort, Sort::Card | Sort::Ord) {
                formula.clone()
            } else {
                Formula::Quant {
                    quant: *quant,
                    var: bv.clone(),
                    sort: *sort,
                    body: Box::new(subst_card_formula(body, var, replacement)),
                }
            }
        }
        Formula::MemberQuant {
            quant,
            var: bv,
            family,
            body,
        } => Formula::MemberQuant {
            quant: *quant,
            var: bv.clone(),
            family: family.clone(),
            body: Box::new(subst_card_formula(body, var, replacement)),
        },
        Formula::Atom(a) => Formula::Atom(subst_card_atom(a, var, replacement)),
    }
}

fn subst_card_atom(atom: &Atom, var: &str, replacement: &CardExpr) -> Atom {
    match atom {
        Atom::Prop { prop, space } => Atom::Prop {
            prop: prop.clone(),
            space: subst_card_in_space(space, var, replacement),
        },
        Atom::Cond { cond, space } => Atom::Cond {
            cond: cond.clone(),
            space: subst_card_in_space(space, var, replacement),
        },
        Atom::InFamily {
            space,
            family,
            conditions,
        } => Atom::InFamily {
            space: subst_card_in_space(space, var, replacement),
            family: family.clone(),
            conditions: conditions.clone(),
        },
        Atom::Embeds {
            source,
            target,
            quals,
        } => Atom::Embeds {
            source: subst_card_in_space(source, var, replacement),
            target: subst_card_in_space(target, var, replacement),
            quals: *quals,
        },
        Atom::Surjects {
            source,
            target,
            quals,
        } => Atom::Surjects {
            source: subst_card_in_space(source, var, replacement),
            target: subst_card_in_space(target, var, replacement),
            quals: *quals,
        },
        Atom::Homeo { left, right } => Atom::Homeo {
            left: subst_card_in_space(left, var, replacement),
            right: subst_card_in_space(right, var, replacement),
        },
        Atom::CardCmp { left, op, right } => Atom::CardCmp {
            left: subst_card_expr(left, var, replacement),
            op: *op,
            right: subst_card_expr(right, var, replacement),
        },
        Atom::NatCmp { left, op, right } => Atom::NatCmp {
            left: subst_card_in_nat(left, var, replacement),
            op: *op,
            right: subst_card_in_nat(right, var, replacement),
        },
        Atom::Axiom { id } => Atom::Axiom { id: id.clone() },
    }
}

fn subst_card_in_nat(n: &NatExpr, var: &str, replacement: &CardExpr) -> NatExpr {
    match n {
        NatExpr::Var { .. } | NatExpr::Lit { .. } | NatExpr::Inf => n.clone(),
        NatExpr::Func { func, space } => NatExpr::Func {
            func: func.clone(),
            space: Box::new(subst_card_in_space(space, var, replacement)),
        },
        NatExpr::Add { left, right } => NatExpr::Add {
            left: Box::new(subst_card_in_nat(left, var, replacement)),
            right: Box::new(subst_card_in_nat(right, var, replacement)),
        },
        NatExpr::Max { left, right } => NatExpr::Max {
            left: Box::new(subst_card_in_nat(left, var, replacement)),
            right: Box::new(subst_card_in_nat(right, var, replacement)),
        },
        NatExpr::Min { left, right } => NatExpr::Min {
            left: Box::new(subst_card_in_nat(left, var, replacement)),
            right: Box::new(subst_card_in_nat(right, var, replacement)),
        },
    }
}

fn subst_card_in_space(space: &SpaceExpr, var: &str, replacement: &CardExpr) -> SpaceExpr {
    match space {
        SpaceExpr::Var { .. } | SpaceExpr::Named { .. } | SpaceExpr::IndexedProd { .. } => {
            space.clone()
        }
        SpaceExpr::Family { family, args } => SpaceExpr::Family {
            family: family.clone(),
            args: args
                .iter()
                .map(|a| subst_card_expr(a, var, replacement))
                .collect(),
        },
        SpaceExpr::Op { op, args } => SpaceExpr::Op {
            op: op.clone(),
            args: args
                .iter()
                .map(|a| subst_card_in_space(a, var, replacement))
                .collect(),
        },
        SpaceExpr::Power { base, exp } => SpaceExpr::Power {
            base: Box::new(subst_card_in_space(base, var, replacement)),
            exp: Box::new(subst_card_expr(exp, var, replacement)),
        },
    }
}

fn subst_card_expr(card: &CardExpr, var: &str, replacement: &CardExpr) -> CardExpr {
    match card {
        CardExpr::Var { name } if name == var => replacement.clone(),
        CardExpr::Const { .. } | CardExpr::Nat { .. } | CardExpr::Var { .. } => card.clone(),
        CardExpr::Func { func, space } => CardExpr::Func {
            func: func.clone(),
            space: Box::new(subst_card_in_space(space, var, replacement)),
        },
        CardExpr::Succ { inner } => CardExpr::Succ {
            inner: Box::new(subst_card_expr(inner, var, replacement)),
        },
        CardExpr::Pow { base, exp } => CardExpr::Pow {
            base: Box::new(subst_card_expr(base, var, replacement)),
            exp: Box::new(subst_card_expr(exp, var, replacement)),
        },
        CardExpr::Max { left, right } => CardExpr::Max {
            left: Box::new(subst_card_expr(left, var, replacement)),
            right: Box::new(subst_card_expr(right, var, replacement)),
        },
        CardExpr::Min { left, right } => CardExpr::Min {
            left: Box::new(subst_card_expr(left, var, replacement)),
            right: Box::new(subst_card_expr(right, var, replacement)),
        },
        CardExpr::Mul { left, right } => CardExpr::Mul {
            left: Box::new(subst_card_expr(left, var, replacement)),
            right: Box::new(subst_card_expr(right, var, replacement)),
        },
    }
}

/// Substitute a `nat` variable `var` with a `NatExpr` throughout a formula.
pub fn subst_nat_formula(formula: &Formula, var: &str, replacement: &NatExpr) -> Formula {
    match formula {
        Formula::True => Formula::True,
        Formula::False => Formula::False,
        Formula::Not(f) => Formula::Not(Box::new(subst_nat_formula(f, var, replacement))),
        Formula::And(fs) => Formula::And(
            fs.iter()
                .map(|f| subst_nat_formula(f, var, replacement))
                .collect(),
        ),
        Formula::Or(fs) => Formula::Or(
            fs.iter()
                .map(|f| subst_nat_formula(f, var, replacement))
                .collect(),
        ),
        Formula::Implies(a, b) => Formula::Implies(
            Box::new(subst_nat_formula(a, var, replacement)),
            Box::new(subst_nat_formula(b, var, replacement)),
        ),
        Formula::Iff(a, b) => Formula::Iff(
            Box::new(subst_nat_formula(a, var, replacement)),
            Box::new(subst_nat_formula(b, var, replacement)),
        ),
        Formula::Quant {
            quant,
            var: bv,
            sort,
            body,
        } => {
            if bv == var && *sort == Sort::Nat {
                formula.clone()
            } else {
                Formula::Quant {
                    quant: *quant,
                    var: bv.clone(),
                    sort: *sort,
                    body: Box::new(subst_nat_formula(body, var, replacement)),
                }
            }
        }
        Formula::MemberQuant {
            quant,
            var: bv,
            family,
            body,
        } => Formula::MemberQuant {
            quant: *quant,
            var: bv.clone(),
            family: family.clone(),
            body: Box::new(subst_nat_formula(body, var, replacement)),
        },
        Formula::Atom(Atom::NatCmp { left, op, right }) => Formula::Atom(Atom::NatCmp {
            left: subst_nat_expr(left, var, replacement),
            op: *op,
            right: subst_nat_expr(right, var, replacement),
        }),
        Formula::Atom(_) => formula.clone(),
    }
}

fn subst_nat_expr(n: &NatExpr, var: &str, replacement: &NatExpr) -> NatExpr {
    match n {
        NatExpr::Var { name } if name == var => replacement.clone(),
        NatExpr::Var { .. } | NatExpr::Lit { .. } | NatExpr::Inf | NatExpr::Func { .. } => {
            n.clone()
        }
        NatExpr::Add { left, right } => NatExpr::Add {
            left: Box::new(subst_nat_expr(left, var, replacement)),
            right: Box::new(subst_nat_expr(right, var, replacement)),
        },
        NatExpr::Max { left, right } => NatExpr::Max {
            left: Box::new(subst_nat_expr(left, var, replacement)),
            right: Box::new(subst_nat_expr(right, var, replacement)),
        },
        NatExpr::Min { left, right } => NatExpr::Min {
            left: Box::new(subst_nat_expr(left, var, replacement)),
            right: Box::new(subst_nat_expr(right, var, replacement)),
        },
    }
}

/// Instantiate a `family` variable `fam` with a concrete constant family whose every factor is
/// `member_space` and whose Tychonoff product is `prod_space` (e.g. `Fin 2 → X` has `prod = X × X`,
/// or `ℕ → X` has `prod = countable-power(X)`).
pub fn subst_family_const_formula(
    formula: &Formula,
    fam: &str,
    member_space: &SpaceExpr,
    prod_space: &SpaceExpr,
) -> Formula {
    match formula {
        Formula::True => Formula::True,
        Formula::False => Formula::False,
        Formula::Not(f) => Formula::Not(Box::new(subst_family_const_formula(
            f,
            fam,
            member_space,
            prod_space,
        ))),
        Formula::And(fs) => Formula::And(
            fs.iter()
                .map(|f| subst_family_const_formula(f, fam, member_space, prod_space))
                .collect(),
        ),
        Formula::Or(fs) => Formula::Or(
            fs.iter()
                .map(|f| subst_family_const_formula(f, fam, member_space, prod_space))
                .collect(),
        ),
        Formula::Implies(a, b) => Formula::Implies(
            Box::new(subst_family_const_formula(a, fam, member_space, prod_space)),
            Box::new(subst_family_const_formula(b, fam, member_space, prod_space)),
        ),
        Formula::Iff(a, b) => Formula::Iff(
            Box::new(subst_family_const_formula(a, fam, member_space, prod_space)),
            Box::new(subst_family_const_formula(b, fam, member_space, prod_space)),
        ),
        Formula::Quant {
            quant,
            var,
            sort,
            body,
        } => {
            if var == fam && *sort == Sort::Family {
                formula.clone()
            } else {
                Formula::Quant {
                    quant: *quant,
                    var: var.clone(),
                    sort: *sort,
                    body: Box::new(subst_family_const_formula(
                        body,
                        fam,
                        member_space,
                        prod_space,
                    )),
                }
            }
        }
        Formula::MemberQuant {
            quant,
            var,
            family,
            body,
        } => {
            let sub_body = subst_family_const_formula(body, fam, member_space, prod_space);
            if family == fam {
                // On a nonempty constant family, both `∀ i, P(X)` and `∃ i, P(X)` collapse to `P(X)`!
                subst_space_formula(&sub_body, var, member_space)
            } else {
                Formula::MemberQuant {
                    quant: *quant,
                    var: var.clone(),
                    family: family.clone(),
                    body: Box::new(sub_body),
                }
            }
        }
        Formula::Atom(a) => Formula::Atom(subst_family_atom(a, fam, prod_space)),
    }
}

fn subst_family_atom(atom: &Atom, fam: &str, prod_space: &SpaceExpr) -> Atom {
    let s = |sp: &SpaceExpr| subst_family_space(sp, fam, prod_space);
    match atom {
        Atom::Prop { prop, space } => Atom::Prop {
            prop: prop.clone(),
            space: s(space),
        },
        Atom::Cond { cond, space } => Atom::Cond {
            cond: cond.clone(),
            space: s(space),
        },
        Atom::InFamily {
            space,
            family,
            conditions,
        } => Atom::InFamily {
            space: s(space),
            family: family.clone(),
            conditions: conditions.clone(),
        },
        Atom::Embeds {
            source,
            target,
            quals,
        } => Atom::Embeds {
            source: s(source),
            target: s(target),
            quals: *quals,
        },
        Atom::Surjects {
            source,
            target,
            quals,
        } => Atom::Surjects {
            source: s(source),
            target: s(target),
            quals: *quals,
        },
        Atom::Homeo { left, right } => Atom::Homeo {
            left: s(left),
            right: s(right),
        },
        Atom::CardCmp { left, op, right } => Atom::CardCmp {
            left: subst_family_card(left, fam, prod_space),
            op: *op,
            right: subst_family_card(right, fam, prod_space),
        },
        Atom::NatCmp { left, op, right } => Atom::NatCmp {
            left: subst_family_nat(left, fam, prod_space),
            op: *op,
            right: subst_family_nat(right, fam, prod_space),
        },
        Atom::Axiom { id } => Atom::Axiom { id: id.clone() },
    }
}

fn subst_family_space(space: &SpaceExpr, fam: &str, prod_space: &SpaceExpr) -> SpaceExpr {
    match space {
        SpaceExpr::IndexedProd { family } if family == fam => prod_space.clone(),
        SpaceExpr::Var { .. } | SpaceExpr::Named { .. } | SpaceExpr::IndexedProd { .. } => {
            space.clone()
        }
        SpaceExpr::Family { family, args } => SpaceExpr::Family {
            family: family.clone(),
            args: args
                .iter()
                .map(|a| subst_family_card(a, fam, prod_space))
                .collect(),
        },
        SpaceExpr::Op { op, args } => SpaceExpr::Op {
            op: op.clone(),
            args: args
                .iter()
                .map(|a| subst_family_space(a, fam, prod_space))
                .collect(),
        },
        SpaceExpr::Power { base, exp } => SpaceExpr::Power {
            base: Box::new(subst_family_space(base, fam, prod_space)),
            exp: Box::new(subst_family_card(exp, fam, prod_space)),
        },
    }
}

fn subst_family_card(card: &CardExpr, fam: &str, prod_space: &SpaceExpr) -> CardExpr {
    match card {
        CardExpr::Const { .. } | CardExpr::Nat { .. } | CardExpr::Var { .. } => card.clone(),
        CardExpr::Func { func, space } => CardExpr::Func {
            func: func.clone(),
            space: Box::new(subst_family_space(space, fam, prod_space)),
        },
        CardExpr::Succ { inner } => CardExpr::Succ {
            inner: Box::new(subst_family_card(inner, fam, prod_space)),
        },
        CardExpr::Pow { base, exp } => CardExpr::Pow {
            base: Box::new(subst_family_card(base, fam, prod_space)),
            exp: Box::new(subst_family_card(exp, fam, prod_space)),
        },
        CardExpr::Max { left, right } => CardExpr::Max {
            left: Box::new(subst_family_card(left, fam, prod_space)),
            right: Box::new(subst_family_card(right, fam, prod_space)),
        },
        CardExpr::Min { left, right } => CardExpr::Min {
            left: Box::new(subst_family_card(left, fam, prod_space)),
            right: Box::new(subst_family_card(right, fam, prod_space)),
        },
        CardExpr::Mul { left, right } => CardExpr::Mul {
            left: Box::new(subst_family_card(left, fam, prod_space)),
            right: Box::new(subst_family_card(right, fam, prod_space)),
        },
    }
}

fn subst_family_nat(n: &NatExpr, fam: &str, prod_space: &SpaceExpr) -> NatExpr {
    match n {
        NatExpr::Var { .. } | NatExpr::Lit { .. } | NatExpr::Inf => n.clone(),
        NatExpr::Func { func, space } => NatExpr::Func {
            func: func.clone(),
            space: Box::new(subst_family_space(space, fam, prod_space)),
        },
        NatExpr::Add { left, right } => NatExpr::Add {
            left: Box::new(subst_family_nat(left, fam, prod_space)),
            right: Box::new(subst_family_nat(right, fam, prod_space)),
        },
        NatExpr::Max { left, right } => NatExpr::Max {
            left: Box::new(subst_family_nat(left, fam, prod_space)),
            right: Box::new(subst_family_nat(right, fam, prod_space)),
        },
        NatExpr::Min { left, right } => NatExpr::Min {
            left: Box::new(subst_family_nat(left, fam, prod_space)),
            right: Box::new(subst_family_nat(right, fam, prod_space)),
        },
    }
}

fn norm_model_card_const(c: &CardExpr) -> Option<&str> {
    match c {
        CardExpr::Const { id } => Some(id.as_str()),
        CardExpr::Pow { base, exp } if matches!(base.as_ref(), CardExpr::Nat { value: 2 }) => {
            match norm_model_card_const(exp)? {
                "aleph0" => Some("c"),
                "aleph1" => Some("powerOne"),
                "c" => Some("power"),
                _ => None,
            }
        }
        _ => None,
    }
}

/// If a model-level cardinal comparison `left op right` is equivalent to a canonical KB axiom
/// (or its negation), map it to that `AxiomLit` so axiom-gated theorems/spaces and consistency
/// certificates activate automatically!
fn canonicalize_card_assumption(
    left: &CardExpr,
    op: CmpOp,
    right: &CardExpr,
    kb: &KbIndex,
) -> Option<AxiomLit> {
    let l = norm_model_card_const(left)?;
    let r = norm_model_card_const(right)?;
    let (a, op, b) = match op {
        CmpOp::Gt => (r, CmpOp::Lt, l),
        CmpOp::Ge => (r, CmpOp::Le, l),
        other => (l, other, r),
    };
    let check = |id: &str, positive: bool| -> Option<AxiomLit> {
        if kb.axiom_idx.contains_key(id) {
            Some(AxiomLit {
                id: id.to_string(),
                positive,
            })
        } else {
            None
        }
    };
    match (a, op, b) {
        ("c", CmpOp::Eq, "aleph1")
        | ("aleph1", CmpOp::Eq, "c")
        | ("c", CmpOp::Le, "aleph1") => check("ch", true),
        ("c", CmpOp::Ne, "aleph1")
        | ("aleph1", CmpOp::Ne, "c")
        | ("aleph1", CmpOp::Lt, "c") => check("ch", false),
        ("c", CmpOp::Eq, "aleph2") | ("aleph2", CmpOp::Eq, "c") => {
            check("continuum-aleph-two", true)
        }
        ("aleph2", CmpOp::Lt, "c") => check("continuum-above-aleph-two", true),
        ("alephOmega", CmpOp::Le, "c") => check("continuum-at-least-aleph-omega", true),
        ("c", CmpOp::Lt, "alephOmega") => check("continuum-at-least-aleph-omega", false),
        ("powerOne", CmpOp::Eq, "c") | ("c", CmpOp::Eq, "powerOne") => {
            check("continuum-power-aleph-one", true)
        }
        ("alephOmega", CmpOp::Le, "power") => check("power-continuum-at-least-aleph-omega", true),
        ("bounding", CmpOp::Eq, "aleph1")
        | ("aleph1", CmpOp::Eq, "bounding")
        | ("bounding", CmpOp::Le, "aleph1") => check("bounding-number-aleph-one", true),
        ("bounding", CmpOp::Ne, "aleph1")
        | ("aleph1", CmpOp::Ne, "bounding")
        | ("aleph1", CmpOp::Lt, "bounding") => check("bounding-number-aleph-one", false),
        ("splitting", CmpOp::Eq, "aleph1")
        | ("aleph1", CmpOp::Eq, "splitting")
        | ("splitting", CmpOp::Le, "aleph1") => check("splitting-number-aleph-one", true),
        ("splitting", CmpOp::Ne, "aleph1")
        | ("aleph1", CmpOp::Ne, "splitting")
        | ("aleph1", CmpOp::Lt, "splitting") => check("splitting-number-aleph-one", false),
        ("tower", CmpOp::Eq, "aleph1")
        | ("aleph1", CmpOp::Eq, "tower")
        | ("tower", CmpOp::Le, "aleph1") => check("tower-number-aleph-one", true),
        ("tower", CmpOp::Ne, "aleph1")
        | ("aleph1", CmpOp::Ne, "tower")
        | ("aleph1", CmpOp::Lt, "tower") => check("tower-number-aleph-one", false),
        ("tower", CmpOp::Eq, "c")
        | ("c", CmpOp::Eq, "tower")
        | ("c", CmpOp::Le, "tower") => check("tower-number-continuum", true),
        ("tower", CmpOp::Ne, "c")
        | ("c", CmpOp::Ne, "tower")
        | ("tower", CmpOp::Lt, "c") => check("tower-number-continuum", false),
        ("pseudoIntersection", CmpOp::Eq, "c")
        | ("c", CmpOp::Eq, "pseudoIntersection")
        | ("c", CmpOp::Le, "pseudoIntersection") => check("pseudo-intersection-number-continuum", true),
        ("pseudoIntersection", CmpOp::Ne, "c")
        | ("c", CmpOp::Ne, "pseudoIntersection")
        | ("pseudoIntersection", CmpOp::Lt, "c") => check("pseudo-intersection-number-continuum", false),
        _ => None,
    }
}

/// Parse a surface query string into a canonical `Query`.
pub fn parse_query(input: &str, kb: &KbIndex) -> Result<Query, ParseError> {
    let tokens = tokenize(input).map_err(|e| e.with_source(input))?;
    let mut parser = Parser::new(tokens, kb);
    parser.parse_query().map_err(|e| e.with_source(input))
}
