//! `render.extract_math` and `render.restore_math`: mathematics cut out of a Markdown text before
//! conversion and put back, linted, as MathJax spans.

use crate::{Host, RenderError};

/// Python's `str.isspace`.
pub fn py_space(c: char) -> bool {
    matches!(c, '\t'..='\r' | '\u{1c}'..='\u{20}' | '\u{85}' | '\u{a0}' | '\u{1680}' | '\u{2000}'..='\u{200a}'
        | '\u{2028}' | '\u{2029}' | '\u{202f}' | '\u{205f}' | '\u{3000}')
}

/// Python's `str.strip()`.
pub fn py_strip(s: &str) -> &str {
    s.trim_matches(py_space)
}

/// The number of characters before byte offset `i` (Python's offset in an error message).
fn char_offset(text: &str, i: usize) -> usize {
    text[..i].chars().count()
}

/// The formulas cut out of a text: (TeX, display).
pub type Spans = Vec<(String, bool)>;

/// `extract_math(text, where)`: the text with each formula replaced by `@@TBXMATH<k>@@`, and the
/// formulas; an error (the build's) for an unterminated or empty formula.
pub fn extract_math(text: &str, place: &str) -> Result<(String, Spans), RenderError> {
    let b = text.as_bytes();
    let n = b.len();
    let mut out = String::with_capacity(n);
    let mut spans: Spans = Vec::new();
    let mut i = 0;
    let mut at_line_start = true;
    while i < n {
        // (text that is neither a backtick, a dollar sign nor a backslash is copied as it is)
        let run = memchr::memchr3(b'`', b'$', b'\\', &b[i..]).unwrap_or(n - i);
        if run > 0 {
            out.push_str(&text[i..i + run]);
            i += run;
            at_line_start = b[i - 1] == b'\n';
            continue;
        }
        let ch = b[i];
        if at_line_start && text[i..].starts_with("```") {
            let mut end = match text[i + 3..].find("\n```") {
                None => n,
                Some(k) => i + 3 + k,
            };
            if end < n {
                end = match text.get(end + 4..).and_then(|s| s.find('\n')) {
                    None => n,
                    Some(k) => end + 4 + k,
                };
            }
            out.push_str(&text[i..end]);
            i = end;
            continue;
        }
        if ch == b'`' {
            let run = b[i..].iter().take_while(|&&c| c == b'`').count();
            let fence = &text[i..i + run];
            match text[i + run..].find(fence) {
                None => {
                    out.push_str(fence);
                    i += run;
                }
                Some(k) => {
                    let end = i + run + k;
                    out.push_str(&text[i..end + run]);
                    i = end + run;
                    at_line_start = false;
                }
            }
            continue;
        }
        if ch == b'\\' && i + 1 < n && b[i + 1] == b'$' {
            out.push('$');
            i += 2;
            continue;
        }
        if ch == b'$' {
            let display = text[i..].starts_with("$$");
            let delim = if display { "$$" } else { "$" };
            let start = i + delim.len();
            let end = text[start..].find(delim).map(|k| start + k);
            if !display {
                // (unterminated, or a blank line before its end)
                let bad = match end {
                    None => true,
                    Some(e) => text[start..e].contains("\n\n"),
                };
                if bad {
                    return Err(RenderError::Site(format!(
                        "{place}: unterminated $...$ math at offset {}",
                        char_offset(text, i)
                    )));
                }
            } else if end.is_none() {
                return Err(RenderError::Site(format!(
                    "{place}: unterminated $$...$$ math at offset {}",
                    char_offset(text, i)
                )));
            }
            let end = end.unwrap();
            let latex = py_strip(&text[start..end]);
            if latex.is_empty() {
                return Err(RenderError::Site(format!(
                    "{place}: empty math span at offset {}",
                    char_offset(text, i)
                )));
            }
            {
                use std::fmt::Write;
                let _ = write!(out, "@@TBXMATH{}@@", spans.len());
            }
            spans.push((latex.to_string(), display));
            i = end + delim.len();
            at_line_start = false;
            continue;
        }
        // a backslash before anything but a dollar sign
        out.push('\\');
        at_line_start = false;
        i += 1;
    }
    Ok((out, spans))
}

/// A lint cache shared by the pages being rendered: each formula is linted once.
#[derive(Default)]
pub struct TexLint(std::sync::RwLock<rustc_hash::FxHashSet<String>>);

impl TexLint {
    pub fn check(&self, latex: &str, place: &str, host: &dyn Host) -> Result<(), RenderError> {
        if tbe_kernels::texlint::plain_tex(latex) || self.0.read().unwrap().contains(latex) {
            return Ok(());
        }
        host.lint_tex(latex, place).map_err(RenderError::Host)?;
        self.0.write().unwrap().insert(latex.to_string());
        Ok(())
    }
}

/// A token `@@TBXMATH<digits>@@` at the start of `s`: (span index, length).
fn token_at(s: &str) -> Option<(usize, usize)> {
    let rest = s.strip_prefix("@@TBXMATH")?;
    let digits = rest.bytes().take_while(|b| b.is_ascii_digit()).count();
    if digits == 0 || !rest[digits..].starts_with("@@") {
        return None;
    }
    Some((rest[..digits].parse().ok()?, 9 + digits + 2))
}

/// `restore_math(html, spans, where)`.
pub fn restore_math(
    html: &str,
    spans: &Spans,
    place: &str,
    lint: &TexLint,
    host: &dyn Host,
) -> Result<String, RenderError> {
    if spans.is_empty() && memchr::memmem::find(html.as_bytes(), b"@@TBXMATH").is_none() {
        return Ok(html.to_string());
    }
    restore_math_with(html, spans, place, &mut |latex| lint.check(latex, place, host))
}

/// Are the tokens of `html` all ones [`restore_math_with`] reads as Python does: `@@TBXMATH`,
/// ASCII digits that number one of `count` formulas, `@@`? (Python's `\d` takes the digits of
/// every script, and a number with no formula is an error of its own there.)
pub fn plain_tokens(html: &str, count: usize) -> bool {
    let mut i = 0;
    while let Some(k) = html[i..].find("@@TBXMATH") {
        let at = i + k;
        match token_at(&html[at..]) {
            Some((idx, tlen)) if idx < count => i = at + tlen,
            _ => return false,
        }
    }
    true
}

/// [`restore_math`] with the lint given as a function of the formula.
pub fn restore_math_with(
    html: &str,
    spans: &Spans,
    place: &str,
    lint: &mut dyn FnMut(&str) -> Result<(), RenderError>,
) -> Result<String, RenderError> {
    // a display formula alone in a paragraph: `<p>\s*(@@TBXMATH\d+@@)\s*</p>` -> the token
    let mut s = String::with_capacity(html.len());
    let mut i = 0;
    let paragraph = memchr::memmem::Finder::new("<p>");
    while let Some(k) = paragraph.find(&html.as_bytes()[i..]) {
        let at = i + k;
        let inner = &html[at + 3..];
        let lead = inner.len() - inner.trim_start_matches(py_space).len();
        let after_lead = &inner[lead..];
        if let Some((_, tlen)) = token_at(after_lead) {
            let rest = &after_lead[tlen..];
            let trail = rest.len() - rest.trim_start_matches(py_space).len();
            if rest[trail..].starts_with("</p>") {
                s.push_str(&html[i..at]);
                s.push_str(&after_lead[..tlen]);
                i = at + 3 + lead + tlen + trail + 4;
                continue;
            }
        }
        s.push_str(&html[i..at + 3]);
        i = at + 3;
    }
    s.push_str(&html[i..]);
    // every token -> its formula
    let mut out = String::with_capacity(s.len() + 64);
    let mut i = 0;
    let token = memchr::memmem::Finder::new("@@TBXMATH");
    while let Some(k) = token.find(&s.as_bytes()[i..]) {
        let at = i + k;
        out.push_str(&s[i..at]);
        match token_at(&s[at..]) {
            Some((idx, tlen)) => {
                let (latex, display) = spans
                    .get(idx)
                    .ok_or_else(|| RenderError::Site(format!("{place}: stray math token")))?;
                lint(latex)?;
                out.push_str(if *display {
                    "<span class=\"math math-display\">\\["
                } else {
                    "<span class=\"math\">\\("
                });
                let mut from = 0;
                for (k, c) in latex.bytes().enumerate() {
                    let to = match c {
                        b'&' => "&amp;",
                        b'<' => "&lt;",
                        b'>' => "&gt;",
                        _ => continue,
                    };
                    out.push_str(&latex[from..k]);
                    out.push_str(to);
                    from = k + 1;
                }
                out.push_str(&latex[from..]);
                out.push_str(if *display { "\\]</span>" } else { "\\)</span>" });
                i = at + tlen;
            }
            None => {
                out.push_str("@@TBXMATH");
                i = at + 9;
            }
        }
    }
    out.push_str(&s[i..]);
    Ok(out)
}
