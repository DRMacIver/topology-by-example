//! The open-problems catalogue's informal notation as HTML (`site/render.py`, `_notation`):
//! subscripts and superscripts become `<sub>`/`<sup>`, spelled-out Greek letters and a few ASCII
//! operators become their symbols, backticks are dropped, and URLs, dotted names and snake_case
//! identifiers are copied through.
//!
//! The text is given as its characters together with a class for each, computed by the caller
//! (Python's `str.isalnum`, `str.isalpha` and `str.isspace`), so that the result is exactly the
//! Python one whatever the Unicode tables of the two languages say.

use std::collections::HashMap;

/// `str.isalnum` of the character.
pub const ALNUM: u8 = 1;
/// `str.isspace` of the character.
pub const SPACE: u8 = 4;

const OPS: [(&str, &str); 6] =
    [("|->", "↦"), ("<=", "≤"), (">=", "≥"), ("->", "→"), ("=>", "⇒"), ("!=", "≠")];
const SINGLE: &str = "*+•∞#∘′'";

/// The renderer: the words that stand for symbols.
pub struct Notation {
    words: HashMap<String, String>,
}

struct Text<'a> {
    s: &'a [char],
    c: &'a [u8],
}

impl Text<'_> {
    fn alnum(&self, i: usize) -> bool {
        self.c[i] & ALNUM != 0
    }
    /// `\w` of Python's `re`.
    fn word(&self, i: usize) -> bool {
        self.alnum(i) || self.s[i] == '_'
    }
    fn space(&self, i: usize) -> bool {
        self.c[i] & SPACE != 0
    }
    fn starts(&self, i: usize, lit: &str) -> bool {
        let mut j = i;
        for ch in lit.chars() {
            if j >= self.s.len() || self.s[j] != ch {
                return false;
            }
            j += 1;
        }
        true
    }
}

fn esc(out: &mut String, ch: char) {
    match ch {
        '&' => out.push_str("&amp;"),
        '<' => out.push_str("&lt;"),
        '>' => out.push_str("&gt;"),
        '"' => out.push_str("&quot;"),
        _ => out.push(ch),
    }
}

impl Notation {
    /// A renderer for the given words.
    pub fn new(words: HashMap<String, String>) -> Self {
        Notation { words }
    }

    /// The HTML of the text; `classes` has one entry for each character.
    pub fn html(&self, s: &[char], classes: &[u8]) -> String {
        assert_eq!(s.len(), classes.len());
        let mut out = String::with_capacity(s.len() + 16);
        self.run(&Text { s, c: classes }, 0, s.len(), &mut out);
        out
    }

    /// The argument of a `_` or `^` starting at `i` (before `end`): the range to render and the
    /// position after the argument.
    fn arg(&self, t: &Text, i: usize, end: usize) -> Option<((usize, usize), usize)> {
        if i >= end {
            return None;
        }
        let ch = t.s[i];
        if ch == '{' || ch == '(' {
            let close = if ch == '{' { '}' } else { ')' };
            let mut depth = 0i64;
            for j in i..end {
                depth += (t.s[j] == ch) as i64 - (t.s[j] == close) as i64;
                if depth == 0 {
                    return Some((if ch == '{' { (i + 1, j) } else { (i, j + 1) }, j + 1));
                }
            }
            return None;
        }
        if ch == '|' {
            return match (i + 1..end).find(|&j| t.s[j] == '|') {
                Some(j) if j > i + 1 && !t.s[i..j].contains(&' ') => Some(((i, j + 1), j + 1)),
                _ => None,
            };
        }
        let start = if matches!(ch, '-' | '+' | '−') { i + 1 } else { i };
        let mut j = start;
        while j < end && t.alnum(j) {
            j += 1;
        }
        if j > start {
            return Some(((i, j), j));
        }
        if SINGLE.contains(ch) {
            return Some(((i, i + 1), i + 1));
        }
        None
    }

    /// The end of a protected token starting at `i`, if there is one and it is to be copied.
    fn protect(&self, t: &Text, i: usize, end: usize) -> Option<usize> {
        let s = t.s;
        // the first alternative that matches decides
        let m = (|| {
            // a URL
            for scheme in ["http://", "https://"] {
                if i + scheme.len() <= end && t.starts(i, scheme) {
                    let mut j = i + scheme.len();
                    while j < end && !t.space(j) {
                        j += 1;
                    }
                    if j > i + scheme.len() {
                        return Some(j);
                    }
                }
            }
            // a dotted name
            if s[i].is_ascii_alphabetic() {
                let mut j = i + 1;
                while j < end && t.word(j) {
                    j += 1;
                }
                let mut parts = 0;
                while j + 1 < end && s[j] == '.' && (s[j + 1].is_ascii_alphabetic() || s[j + 1] == '_') {
                    j += 2;
                    while j < end && t.word(j) {
                        j += 1;
                    }
                    parts += 1;
                }
                if parts > 0 {
                    return Some(j);
                }
            }
            // a snake_case identifier
            let lower = |j: usize| s[j].is_ascii_lowercase();
            let lower_digit = |j: usize| s[j].is_ascii_lowercase() || s[j].is_ascii_digit();
            if lower(i) && !(i > 0 && t.alnum(i - 1)) {
                let mut j = i + 1;
                while j < end && lower_digit(j) {
                    j += 1;
                }
                let mut ends = Vec::new();
                while j + 1 < end && s[j] == '_' && lower(j + 1) {
                    j += 2;
                    while j < end && lower_digit(j) {
                        j += 1;
                    }
                    ends.push(j);
                }
                // the longest that is not followed by a letter or digit
                match ends.len() {
                    0 => {}
                    n => {
                        if !(j < end && t.alnum(j)) {
                            return Some(j);
                        }
                        if n >= 2 {
                            return Some(ends[n - 2]);
                        }
                    }
                }
            }
            None
        })()?;
        let token = &s[i..m];
        let begins = |lit: &str| token.len() >= lit.len() && t.starts(i, lit);
        let protected = if begins("http://") || begins("https://") {
            true
        } else if token.contains(&'.') {
            token.contains(&'_') || token.iter().filter(|&&c| c == '.').count() >= 2
        } else {
            token.split(|&c| c == '_').all(|p| {
                p.len() >= 2 && !self.words.contains_key(&p.iter().collect::<String>())
            })
        };
        protected.then_some(m)
    }

    fn run(&self, t: &Text, begin: usize, end: usize, out: &mut String) {
        let s = t.s;
        let mut i = begin;
        while i < end {
            let ch = s[i];
            // (within an argument, the character before its first is a space, as in a new string)
            let first = i == begin;
            if ch == '`' {
                if let Some(j) = (i + 1..end).find(|&j| s[j] == '`') {
                    if j > i + 1 {
                        self.run(t, i + 1, j, out);
                        i = j + 1;
                        continue;
                    }
                }
            }
            if (ch == '_' || ch == '^') && !first && !t.space(i - 1) {
                if let Some(((a, b), next)) = self.arg(t, i + 1, end) {
                    let tag = if ch == '_' { "sub" } else { "sup" };
                    out.push('<');
                    out.push_str(tag);
                    out.push('>');
                    self.run(t, a, b, out);
                    out.push_str("</");
                    out.push_str(tag);
                    out.push('>');
                    i = next;
                    continue;
                }
            }
            let prev_alnum = !first && t.alnum(i - 1);
            if first || !(prev_alnum || s[i - 1] == '_' || s[i - 1] == '.') {
                if let Some(m) = self.protect_in(t, i, begin, end) {
                    for &c in &s[i..m] {
                        esc(out, c);
                    }
                    i = m;
                    continue;
                }
            }
            if let Some((lit, sym)) = OPS.iter().find(|(lit, _)| {
                i + lit.len() <= end && t.starts(i, lit)
            }) {
                out.push_str(sym);
                i += lit.len();
                continue;
            }
            if ch.is_ascii_alphabetic() && !prev_alnum {
                let mut j = i + 1;
                while j < end && s[j].is_ascii_alphabetic() {
                    j += 1;
                }
                let word: String = s[i..j].iter().collect();
                match self.words.get(&word) {
                    Some(sym) if !(j < end && t.alnum(j)) => out.push_str(sym),
                    _ => out.push_str(&word),
                }
                i = j;
                continue;
            }
            esc(out, ch);
            i += 1;
        }
    }

    /// `protect` for a piece that is rendered as a string of its own: nothing before `begin` is
    /// seen.
    fn protect_in(&self, t: &Text, i: usize, begin: usize, end: usize) -> Option<usize> {
        if i == begin && begin > 0 {
            // the lookbehind of the snake_case alternative must not see the enclosing text
            let piece = Text { s: &t.s[begin..end], c: &t.c[begin..end] };
            return self.protect(&piece, 0, end - begin).map(|m| m + begin);
        }
        self.protect(t, i, end)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn render(text: &str) -> String {
        let s: Vec<char> = text.chars().collect();
        let c: Vec<u8> = s
            .iter()
            .map(|ch| (ch.is_alphanumeric() as u8) * ALNUM | (ch.is_whitespace() as u8) * SPACE)
            .collect();
        let words = [("omega", "ω"), ("aleph", "ℵ")].iter().map(|(a, b)| (a.to_string(), b.to_string()));
        Notation::new(words.collect()).html(&s, &c)
    }

    #[test]
    fn scripts_words_and_names() {
        assert_eq!(render("2^{aleph_0} <= omega_1"), "2<sup>ℵ<sub>0</sub></sup> ≤ ω<sub>1</sub>");
        assert_eq!(render("`C_p(X)` & x_(a)"), "C<sub>p</sub>(X) &amp; x<sub>(a)</sub>");
        assert_eq!(render("Foo.bar_baz and snake_case_name"), "Foo.bar_baz and snake_case_name");
        assert_eq!(render("a_b_cD"), "a<sub>b</sub><sub>cD</sub>");
    }
}
