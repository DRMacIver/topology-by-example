//! `render.notation_html`: the open-problems catalogue's informal notation (`X_i`, `2^{aleph_0}`,
//! `omega_1`, `<=`) as HTML, exactly as the Python builder writes it. The tables (words,
//! operators, single-symbol arguments) and Python's classification of the non-ASCII characters
//! come from the builder, so that there is one definition of each.

use rustc_hash::FxHashMap;
use serde::Deserialize;

use crate::mathtext::{extract_math, py_space, restore_math, TexLint};
use crate::{Host, RenderError};

/// `str.isalnum` of a character, as Python answers.
const ALNUM: u8 = 1;

/// The builder's tables (`render._NOTATION_WORDS`, `_NOTATION_OPS`, `_NOTATION_SINGLE`) and, for
/// each non-ASCII character of the texts, Python's `isalnum` (1) and `isalpha` (2).
#[derive(Deserialize, Default)]
pub struct Tables {
    pub words: FxHashMap<String, String>,
    pub ops: Vec<(String, String)>,
    pub single: String,
    /// grows as the builder hands over pages with characters not seen before
    #[serde(default)]
    pub chars: std::sync::RwLock<FxHashMap<char, u8>>,
    /// ASCII first-byte mask for `ops`, computed lazily on first use.
    #[serde(skip)]
    op_ascii: std::sync::OnceLock<(u128, bool)>,
    /// Bitmask of word lengths (<64) per ASCII first byte in `words`, computed lazily.
    #[serde(skip)]
    word_lengths: std::sync::OnceLock<[u64; 128]>,
    /// Bitmask of ASCII bytes in `single`, computed lazily.
    #[serde(skip)]
    single_ascii: std::sync::OnceLock<u128>,
}

impl Tables {
    #[inline]
    fn may_match_word_ascii(&self, first: u8, len: usize) -> bool {
        let table = self.word_lengths.get_or_init(|| {
            let mut m = [0u64; 128];
            for w in self.words.keys() {
                if let Some(&b) = w.as_bytes().first() {
                    if b < 128 {
                        if w.len() < 64 {
                            m[b as usize] |= 1u64 << w.len();
                        } else {
                            m[b as usize] = u64::MAX;
                        }
                    }
                }
            }
            m
        });
        len >= 64 || (table[first as usize] & (1u64 << len)) != 0
    }

    #[inline]
    fn is_single_ascii(&self, b: u8) -> bool {
        let mask = *self.single_ascii.get_or_init(|| {
            let mut m = 0u128;
            for c in self.single.chars() {
                if c.is_ascii() {
                    m |= 1u128 << (c as u8);
                }
            }
            m
        });
        (mask & (1u128 << b)) != 0
    }
    #[inline]
    fn may_start_op(&self, ch: char) -> bool {
        let &(mask, has_non_ascii) = self.op_ascii.get_or_init(|| {
            let mut m = 0u128;
            let mut non_ascii = false;
            for (op, _) in &self.ops {
                if let Some(c) = op.chars().next() {
                    if c.is_ascii() {
                        m |= 1u128 << (c as u8);
                    } else {
                        non_ascii = true;
                    }
                }
            }
            (m, non_ascii)
        });
        if ch.is_ascii() {
            (mask & (1u128 << (ch as u8))) != 0
        } else {
            has_non_ascii
        }
    }
    #[inline]
    fn alnum_with(&self, c: char, chars: &FxHashMap<char, u8>) -> bool {
        if c.is_ascii() {
            c.is_ascii_alphanumeric()
        } else {
            match chars.get(&c) {
                Some(f) => f & ALNUM != 0,
                None => c.is_alphanumeric(),
            }
        }
    }

    #[inline]
    fn word_with(&self, c: char, chars: &FxHashMap<char, u8>) -> bool {
        c == '_' || self.alnum_with(c, chars)
    }
}

fn esc_into(out: &mut String, s: &[char]) {
    for &c in s {
        match c {
            '&' => out.push_str("&amp;"),
            '<' => out.push_str("&lt;"),
            '>' => out.push_str("&gt;"),
            '"' => out.push_str("&quot;"),
            c => out.push(c),
        }
    }
}

fn find(s: &[char], c: char, from: usize) -> Option<usize> {
    (from..s.len()).find(|&j| s[j] == c)
}

fn starts_with(s: &[char], i: usize, pat: &str) -> bool {
    let mut j = i;
    for c in pat.chars() {
        if s.get(j) != Some(&c) {
            return false;
        }
        j += 1;
    }
    true
}

/// `_notation_arg(s, i)`: the argument (as a range of `s`) and the index after it.
fn arg(t: &Tables, chars: &FxHashMap<char, u8>, s: &[char], i: usize) -> Option<((usize, usize), usize)> {
    let ch = *s.get(i)?;
    if ch == '{' || ch == '(' {
        let close = if ch == '{' { '}' } else { ')' };
        let mut depth = 0i32;
        for j in i..s.len() {
            depth += (s[j] == ch) as i32 - (s[j] == close) as i32;
            if depth == 0 {
                return Some((if ch == '{' { (i + 1, j) } else { (i, j + 1) }, j + 1));
            }
        }
        return None;
    }
    if ch == '|' {
        let j = find(s, '|', i + 1)?;
        return (j > i + 1 && !s[i..j].contains(&' ')).then_some(((i, j + 1), j + 1));
    }
    // [-+−]?[^\W_]+
    let mut j = i;
    if matches!(ch, '-' | '+' | '−') {
        j += 1;
    }
    let start = j;
    while j < s.len() && t.alnum_with(s[j], chars) {
        j += 1;
    }
    if j > start {
        return Some(((i, j), j));
    }
    if t.single.contains(ch) {
        return Some(((i, i + 1), i + 1));
    }
    None
}

/// The end of a match of `_NOTATION_PROTECT` at `i`, if any.
fn protect(t: &Tables, chars: &FxHashMap<char, u8>, s: &[char], i: usize) -> Option<usize> {
    let n = s.len();
    // https?://\S+
    if s[i] == 'h' {
        for scheme in ["http://", "https://"] {
            if starts_with(s, i, scheme) {
                let start = i + scheme.len();
                let mut j = start;
                while j < n && !py_space(s[j]) {
                    j += 1;
                }
                if j > start {
                    return Some(j);
                }
            }
        }
    }
    // [A-Za-z]\w*(?:\.[A-Za-z_]\w*)+\b
    if s[i].is_ascii_alphabetic() {
        let mut j = i + 1;
        while j < n && t.word_with(s[j], chars) {
            j += 1;
        }
        let mut groups = 0;
        while j + 1 < n && s[j] == '.' && (s[j + 1].is_ascii_alphabetic() || s[j + 1] == '_') {
            j += 2;
            while j < n && t.word_with(s[j], chars) {
                j += 1;
            }
            groups += 1;
        }
        if groups > 0 {
            return Some(j);
        }
    }
    // (?<![^\W_])[a-z][a-z0-9]*(?:_[a-z][a-z0-9]*)+(?![^\W_])
    if s[i].is_ascii_lowercase() && !(i > 0 && t.alnum_with(s[i - 1], chars)) {
        let run = |mut j: usize| {
            while j < n && (s[j].is_ascii_lowercase() || s[j].is_ascii_digit()) {
                j += 1;
            }
            j
        };
        let mut j = run(i + 1);
        let mut best: Option<usize> = None;
        while j + 1 < n && s[j] == '_' && s[j + 1].is_ascii_lowercase() {
            j = run(j + 2);
            if !(j < n && t.alnum_with(s[j], chars)) {
                best = Some(j);
            }
        }
        if let Some(e) = best {
            return Some(e);
        }
    }
    None
}

/// `_protected(token)`.
fn protected(t: &Tables, token: &[char]) -> bool {
    let tok: String = token.iter().collect();
    if tok.starts_with("http://") || tok.starts_with("https://") {
        return true;
    }
    if tok.contains('.') {
        return tok.contains('_') || tok.matches('.').count() >= 2;
    }
    tok.split('_').all(|p| p.chars().count() >= 2 && !t.words.contains_key(p))
}

/// `_notation(s, html=True)`.
fn notation_into(t: &Tables, chars: &FxHashMap<char, u8>, s: &[char], out: &mut String) {
    let n = s.len();
    let mut i = 0;
    while i < n {
        let ch = s[i];
        let prev = if i > 0 { s[i - 1] } else { ' ' };
        if ch == '`' {
            if let Some(j) = find(s, '`', i + 1) {
                if j > i + 1 {
                    notation_into(t, chars, &s[i + 1..j], out);
                    i = j + 1;
                    continue;
                }
            }
        }
        if (ch == '_' || ch == '^') && !py_space(prev) {
            if let Some(((a, b), next)) = arg(t, chars, s, i + 1) {
                let tag = if ch == '_' { "sub" } else { "sup" };
                out.push('<');
                out.push_str(tag);
                out.push('>');
                notation_into(t, chars, &s[a..b], out);
                out.push_str("</");
                out.push_str(tag);
                out.push('>');
                i = next;
                continue;
            }
        }
        if !(t.alnum_with(prev, chars) || prev == '_' || prev == '.') {
            if let Some(end) = protect(t, chars, s, i) {
                if protected(t, &s[i..end]) {
                    esc_into(out, &s[i..end]);
                    i = end;
                    continue;
                }
            }
        }
        if t.may_start_op(ch) {
            if let Some((op, sym)) = t.ops.iter().find(|(op, _)| starts_with(s, i, op)) {
                out.push_str(sym);
                i += op.chars().count();
                continue;
            }
        }
        if ch.is_ascii_alphabetic() && !t.alnum_with(prev, chars) {
            let mut end = i + 1;
            while end < n && s[end].is_ascii_alphabetic() {
                end += 1;
            }
            let next = if end < n { s[end] } else { ' ' };
            let len = end - i;
            let hit = if !t.alnum_with(next, chars) && t.may_match_word_ascii(ch as u8, len) {
                if len <= 64 {
                    let mut buf = [0u8; 64];
                    for (k, &c) in s[i..end].iter().enumerate() {
                        buf[k] = c as u8;
                    }
                    // SAFETY: all bytes are ASCII alphabetic
                    let w = unsafe { std::str::from_utf8_unchecked(&buf[..len]) };
                    t.words.get(w)
                } else {
                    let word: String = s[i..end].iter().collect();
                    t.words.get(&word)
                }
            } else {
                None
            };
            match hit {
                Some(sym) => out.push_str(sym),
                None => esc_into(out, &s[i..end]),
            }
            i = end;
            continue;
        }
        esc_into(out, &s[i..i + 1]);
        i += 1;
    }
}

/// The tables of the plain-text form (`render._SUB`, `_SUP`): the characters that have a
/// subscript or a superscript form.
#[derive(Default)]
#[derive(Deserialize)]
pub struct Scripts {
    pub sub: FxHashMap<char, char>,
    pub sup: FxHashMap<char, char>,
}

/// `_notation(s, html=False)`, added to `out`; `None` where Python raises (an empty
/// superscript). `chars` must hold Python's answer for every character outside ASCII of `s`
/// and of the tables.
fn text_into(t: &Tables, chars: &FxHashMap<char, u8>, x: &Scripts, s: &[char], out: &mut Vec<char>) -> Option<()> {
    let n = s.len();
    let mut i = 0;
    while i < n {
        let ch = s[i];
        let prev = if i > 0 { s[i - 1] } else { ' ' };
        if ch == '`' {
            if let Some(j) = find(s, '`', i + 1) {
                if j > i + 1 {
                    text_into(t, chars, x, &s[i + 1..j], out)?;
                    i = j + 1;
                    continue;
                }
            }
        }
        if (ch == '_' || ch == '^') && !py_space(prev) {
            if let Some(((a, b), next)) = arg(t, chars, s, i + 1) {
                let mut inner = Vec::with_capacity(b - a);
                text_into(t, chars, x, &s[a..b], &mut inner)?;
                let table = if ch == '_' { &x.sub } else { &x.sup };
                if !inner.is_empty() && inner.iter().all(|c| table.contains_key(c)) {
                    out.extend(inner.iter().map(|c| table[c]));
                } else if ch == '_' {
                    if inner.len() == 1 || (!inner.is_empty() && inner.iter().all(|&c| t.alnum_with(c, chars))) {
                        out.extend(inner);
                    } else {
                        out.extend(['_', '(']);
                        out.extend(inner);
                        out.push(')');
                    }
                } else {
                    let (first, last) = (*inner.first()?, *inner.last()?);
                    out.push('^');
                    if inner.len() == 1 || (first == '(' && last == ')') || (first == '|' && last == '|') {
                        out.extend(inner);
                    } else {
                        out.push('(');
                        out.extend(inner);
                        out.push(')');
                    }
                }
                i = next;
                continue;
            }
        }
        if !(t.alnum_with(prev, chars) || prev == '_' || prev == '.') {
            if let Some(end) = protect(t, chars, s, i) {
                if protected(t, &s[i..end]) {
                    out.extend_from_slice(&s[i..end]);
                    i = end;
                    continue;
                }
            }
        }
        if t.may_start_op(ch) {
            if let Some((op, sym)) = t.ops.iter().find(|(op, _)| starts_with(s, i, op)) {
                out.extend(sym.chars());
                i += op.chars().count();
                continue;
            }
        }
        if ch.is_ascii_alphabetic() && !t.alnum_with(prev, chars) {
            let mut end = i + 1;
            while end < n && s[end].is_ascii_alphabetic() {
                end += 1;
            }
            let next = if end < n { s[end] } else { ' ' };
            let len = end - i;
            let hit = if !t.alnum_with(next, chars) && t.may_match_word_ascii(ch as u8, len) {
                if len <= 64 {
                    let mut buf = [0u8; 64];
                    for (k, &c) in s[i..end].iter().enumerate() {
                        buf[k] = c as u8;
                    }
                    // SAFETY: all bytes are ASCII alphabetic
                    let w = unsafe { std::str::from_utf8_unchecked(&buf[..len]) };
                    t.words.get(w)
                } else {
                    let word: String = s[i..end].iter().collect();
                    t.words.get(&word)
                }
            } else {
                None
            };
            match hit {
                Some(sym) => out.extend(sym.chars()),
                None => out.extend_from_slice(&s[i..end]),
            }
            i = end;
            continue;
        }
        out.push(ch);
        i += 1;
    }
    Some(())
}

/// Fast ASCII-only implementation of `text_into`: zero `Vec<char>` allocation.
fn text_into_ascii(t: &Tables, chars: &FxHashMap<char, u8>, x: &Scripts, s: &str, out: &mut String) -> Option<()> {
    let b = s.as_bytes();
    let n = b.len();
    let mut i = 0;
    while i < n {
        let ch = b[i];
        let prev = if i > 0 { b[i - 1] } else { b' ' };
        if ch == b'`' {
            if let Some(off) = memchr::memchr(b'`', &b[i + 1..]) {
                let j = i + 1 + off;
                if j > i + 1 {
                    text_into_ascii(t, chars, x, &s[i + 1..j], out)?;
                    i = j + 1;
                    continue;
                }
            }
        }
        if (ch == b'_' || ch == b'^') && !py_space_ascii(prev) {
            if let Some(((a, e), next)) = arg_ascii(t, b, i + 1) {
                let mut inner = String::with_capacity(e - a);
                text_into_ascii(t, chars, x, &s[a..e], &mut inner)?;
                let table = if ch == b'_' { &x.sub } else { &x.sup };
                if !inner.is_empty() && inner.chars().all(|c| table.contains_key(&c)) {
                    for c in inner.chars() {
                        out.push(table[&c]);
                    }
                } else if ch == b'_' {
                    let mut it = inner.chars();
                    let is_single = it.next().is_some() && it.next().is_none();
                    if is_single || (!inner.is_empty() && inner.chars().all(|c| t.alnum_with(c, chars))) {
                        out.push_str(&inner);
                    } else {
                        out.push_str("_(");
                        out.push_str(&inner);
                        out.push(')');
                    }
                } else {
                    let first = inner.chars().next()?;
                    let last = inner.chars().next_back()?;
                    let mut it = inner.chars();
                    let is_single = it.next().is_some() && it.next().is_none();
                    out.push('^');
                    if is_single || (first == '(' && last == ')') || (first == '|' && last == '|') {
                        out.push_str(&inner);
                    } else {
                        out.push('(');
                        out.push_str(&inner);
                        out.push(')');
                    }
                }
                i = next;
                continue;
            }
        }
        if !(prev.is_ascii_alphanumeric() || prev == b'_' || prev == b'.') {
            if let Some(end) = protect_ascii(s, b, i) {
                if protected_ascii(t, &s[i..end]) {
                    out.push_str(&s[i..end]);
                    i = end;
                    continue;
                }
            }
        }
        if t.may_start_op(ch as char) {
            let rest = &s[i..];
            if let Some((op, sym)) = t.ops.iter().find(|(op, _)| rest.starts_with(op.as_str())) {
                out.push_str(sym);
                i += op.len();
                continue;
            }
        }
        if ch.is_ascii_alphabetic() && !prev.is_ascii_alphanumeric() {
            let mut end = i + 1;
            while end < n && b[end].is_ascii_alphabetic() {
                end += 1;
            }
            let next = if end < n { b[end] } else { b' ' };
            let word = &s[i..end];
            let hit = if !next.is_ascii_alphanumeric() && t.may_match_word_ascii(ch, word.len()) {
                t.words.get(word)
            } else {
                None
            };
            match hit {
                Some(sym) => out.push_str(sym),
                None => out.push_str(word),
            }
            i = end;
            continue;
        }
        out.push(ch as char);
        i += 1;
    }
    Some(())
}

/// `notation_text(text)` with a pre-acquired `chars` map.
pub fn notation_text_with(t: &Tables, chars: &FxHashMap<char, u8>, x: &Scripts, text: &str) -> Option<String> {
    if text.is_ascii() {
        let mut raw = String::with_capacity(text.len() + 8);
        text_into_ascii(t, chars, x, text, &mut raw)?;
        let mut s = String::with_capacity(raw.len());
        let mut blank = false;
        for c in raw.chars() {
            if c == ' ' || c == '\t' {
                blank = true;
                continue;
            }
            if blank {
                s.push(' ');
                blank = false;
            }
            s.push(c);
        }
        if blank {
            s.push(' ');
        }
        return Some(crate::mathtext::py_strip(&s).to_string());
    }
    let chs: Vec<char> = text.chars().collect();
    let mut out = Vec::with_capacity(chs.len());
    text_into(t, chars, x, &chs, &mut out)?;
    let mut s = String::with_capacity(text.len());
    let mut blank = false;
    for c in out {
        if c == ' ' || c == '\t' {
            blank = true;
            continue;
        }
        if blank {
            s.push(' ');
            blank = false;
        }
        s.push(c);
    }
    if blank {
        s.push(' ');
    }
    Some(crate::mathtext::py_strip(&s).to_string())
}

/// `notation_text(text)` for a text without mathematics (no `$`): the notation as plain text,
/// runs of spaces and tabs as one space, stripped. `None` where Python raises.
pub fn notation_text(t: &Tables, x: &Scripts, text: &str) -> Option<String> {
    let chars = t.chars.read().unwrap();
    notation_text_with(t, &chars, x, text)
}

/// Fast ASCII-only implementation of `notation_into`: zero `Vec<char>` allocation and
/// slice-based escaping.
#[inline]
fn py_space_ascii(b: u8) -> bool {
    matches!(b, b' ' | b'\t' | b'\n' | b'\r' | 0x0b | 0x0c | 0x1c..=0x1f)
}

fn esc_str_into(out: &mut String, s: &str) {
    let b = s.as_bytes();
    let mut from = 0;
    for (i, &x) in b.iter().enumerate() {
        let rep = match x {
            b'&' => "&amp;",
            b'<' => "&lt;",
            b'>' => "&gt;",
            b'"' => "&quot;",
            _ => continue,
        };
        out.push_str(&s[from..i]);
        out.push_str(rep);
        from = i + 1;
    }
    out.push_str(&s[from..]);
}

fn arg_ascii(t: &Tables, b: &[u8], i: usize) -> Option<((usize, usize), usize)> {
    let ch = *b.get(i)?;
    if ch == b'{' || ch == b'(' {
        let close = if ch == b'{' { b'}' } else { b')' };
        let mut depth = 0i32;
        for j in i..b.len() {
            depth += (b[j] == ch) as i32 - (b[j] == close) as i32;
            if depth == 0 {
                return Some((if ch == b'{' { (i + 1, j) } else { (i, j + 1) }, j + 1));
            }
        }
        return None;
    }
    if ch == b'|' {
        let j = memchr::memchr(b'|', &b[i + 1..]).map(|k| i + 1 + k)?;
        return (j > i + 1 && memchr::memchr(b' ', &b[i..j]).is_none()).then_some(((i, j + 1), j + 1));
    }
    let mut j = i;
    if ch == b'-' || ch == b'+' {
        j += 1;
    }
    let start = j;
    while j < b.len() && b[j].is_ascii_alphanumeric() {
        j += 1;
    }
    if j > start {
        return Some(((i, j), j));
    }
    if t.is_single_ascii(ch) {
        return Some(((i, i + 1), i + 1));
    }
    None
}

fn protect_ascii(s: &str, b: &[u8], i: usize) -> Option<usize> {
    let n = b.len();
    let ch = b[i];
    if ch == b'h' {
        let rest = &s[i..];
        let scheme_len = if rest.starts_with("https://") {
            8
        } else if rest.starts_with("http://") {
            7
        } else {
            0
        };
        if scheme_len > 0 {
            let start = i + scheme_len;
            let mut j = start;
            while j < n && !py_space_ascii(b[j]) {
                j += 1;
            }
            if j > start {
                return Some(j);
            }
        }
    }
    if ch.is_ascii_alphabetic() {
        let mut j = i + 1;
        while j < n && (b[j].is_ascii_alphanumeric() || b[j] == b'_') {
            j += 1;
        }
        let mut groups = 0;
        while j + 1 < n && b[j] == b'.' && (b[j + 1].is_ascii_alphabetic() || b[j + 1] == b'_') {
            j += 2;
            while j < n && (b[j].is_ascii_alphanumeric() || b[j] == b'_') {
                j += 1;
            }
            groups += 1;
        }
        if groups > 0 {
            return Some(j);
        }
    }
    if ch.is_ascii_lowercase() && !(i > 0 && b[i - 1].is_ascii_alphanumeric()) {
        let mut j = i + 1;
        while j < n && (b[j].is_ascii_lowercase() || b[j].is_ascii_digit()) {
            j += 1;
        }
        let mut best: Option<usize> = None;
        while j + 1 < n && b[j] == b'_' && b[j + 1].is_ascii_lowercase() {
            j += 2;
            while j < n && (b[j].is_ascii_lowercase() || b[j].is_ascii_digit()) {
                j += 1;
            }
            if !(j < n && b[j].is_ascii_alphanumeric()) {
                best = Some(j);
            }
        }
        if let Some(e) = best {
            return Some(e);
        }
    }
    None
}

fn protected_ascii(t: &Tables, tok: &str) -> bool {
    if tok.starts_with("http://") || tok.starts_with("https://") {
        return true;
    }
    if tok.contains('.') {
        return tok.contains('_') || tok.matches('.').count() >= 2;
    }
    tok.split('_').all(|p| p.len() >= 2 && !t.words.contains_key(p))
}

fn notation_into_ascii(t: &Tables, s: &str, out: &mut String) {
    let b = s.as_bytes();
    let n = b.len();
    let mut i = 0;
    while i < n {
        let ch = b[i];
        let prev = if i > 0 { b[i - 1] } else { b' ' };
        if ch == b'`' {
            if let Some(off) = memchr::memchr(b'`', &b[i + 1..]) {
                let j = i + 1 + off;
                if j > i + 1 {
                    notation_into_ascii(t, &s[i + 1..j], out);
                    i = j + 1;
                    continue;
                }
            }
        }
        if (ch == b'_' || ch == b'^') && !py_space_ascii(prev) {
            if let Some(((a, e), next)) = arg_ascii(t, b, i + 1) {
                let tag = if ch == b'_' { "sub" } else { "sup" };
                out.push('<');
                out.push_str(tag);
                out.push('>');
                notation_into_ascii(t, &s[a..e], out);
                out.push_str("</");
                out.push_str(tag);
                out.push('>');
                i = next;
                continue;
            }
        }
        if !(prev.is_ascii_alphanumeric() || prev == b'_' || prev == b'.') {
            if let Some(end) = protect_ascii(s, b, i) {
                if protected_ascii(t, &s[i..end]) {
                    esc_str_into(out, &s[i..end]);
                    i = end;
                    continue;
                }
            }
        }
        if t.may_start_op(ch as char) {
            let rest = &s[i..];
            if let Some((op, sym)) = t.ops.iter().find(|(op, _)| rest.starts_with(op.as_str())) {
                out.push_str(sym);
                i += op.len();
                continue;
            }
        }
        if ch.is_ascii_alphabetic() && !prev.is_ascii_alphanumeric() {
            let mut end = i + 1;
            while end < n && b[end].is_ascii_alphabetic() {
                end += 1;
            }
            let next = if end < n { b[end] } else { b' ' };
            let word = &s[i..end];
            let hit = if !next.is_ascii_alphanumeric() && t.may_match_word_ascii(ch, word.len()) {
                t.words.get(word)
            } else {
                None
            };
            match hit {
                Some(sym) => out.push_str(sym),
                None => out.push_str(word),
            }
            i = end;
            continue;
        }
        match ch {
            b'&' => out.push_str("&amp;"),
            b'<' => out.push_str("&lt;"),
            b'>' => out.push_str("&gt;"),
            b'"' => out.push_str("&quot;"),
            _ => out.push(ch as char),
        }
        i += 1;
    }
}

/// `notation_html(text, where)` with a pre-acquired `chars` map, appending directly into `out`.
pub fn notation_html_into_with(
    t: &Tables,
    chars: &FxHashMap<char, u8>,
    text: &str,
    place: &str,
    lint: &TexLint,
    host: &dyn Host,
    out: &mut String,
) -> Result<(), RenderError> {
    if !text.contains('$') {
        if text.is_ascii() {
            notation_into_ascii(t, text, out);
        } else {
            let chs: Vec<char> = text.chars().collect();
            notation_into(t, chars, &chs, out);
        }
        return Ok(());
    }
    let (stripped, spans) = extract_math(text, place)?;
    if spans.is_empty() {
        if stripped.is_ascii() {
            notation_into_ascii(t, &stripped, out);
        } else {
            let chs: Vec<char> = stripped.chars().collect();
            notation_into(t, chars, &chs, out);
        }
        Ok(())
    } else {
        let mut html = String::with_capacity(stripped.len() + 16);
        if stripped.is_ascii() {
            notation_into_ascii(t, &stripped, &mut html);
        } else {
            let chs: Vec<char> = stripped.chars().collect();
            notation_into(t, chars, &chs, &mut html);
        }
        let restored = restore_math(&html, &spans, place, lint, host)?;
        out.push_str(&restored);
        Ok(())
    }
}

/// `notation_html(text, where)`, appending directly into `out`.
pub fn notation_html_into(
    t: &Tables,
    text: &str,
    place: &str,
    lint: &TexLint,
    host: &dyn Host,
    out: &mut String,
) -> Result<(), RenderError> {
    if !text.contains('$') && text.is_ascii() {
        notation_into_ascii(t, text, out);
        return Ok(());
    }
    let chars = t.chars.read().unwrap();
    notation_html_into_with(t, &chars, text, place, lint, host, out)
}

/// `notation_html(text, where)`.
pub fn notation_html(
    t: &Tables,
    text: &str,
    place: &str,
    lint: &TexLint,
    host: &dyn Host,
) -> Result<String, RenderError> {
    let mut html = String::with_capacity(text.len() + 16);
    notation_html_into(t, text, place, lint, host, &mut html)?;
    Ok(html)
}

#[cfg(test)]
mod tests {
    use super::*;

    fn tables() -> Tables {
        let mut t = Tables::default();
        for (k, v) in [("omega", "ω"), ("aleph", "ℵ")] {
            t.words.insert(k.into(), v.into());
        }
        t.ops = vec![("<=".into(), "≤".into()), ("->".into(), "→".into())];
        t.single = "*+".into();
        t
    }

    fn n(s: &str) -> String {
        let chars: Vec<char> = s.chars().collect();
        let mut out = String::new();
        let t = tables();
        let empty = FxHashMap::default();
        notation_into(&t, &empty, &chars, &mut out);
        out
    }

    #[test]
    fn notation() {
        let t = tables();
        for (inp, exp) in [
            ("2^{aleph_0} <= omega_1", "2<sup>ℵ<sub>0</sub></sup> ≤ ω<sub>1</sub>"),
            ("C_p(X) & `X^*`", "C<sub>p</sub>(X) &amp; X<sup>*</sup>"),
            ("see foo_bar and Foo.bar.baz_q", "see foo_bar and Foo.bar.baz_q"),
            ("omega_x1 omegas", "ω<sub>x1</sub> omegas"),
            ("https://a.b/c_d x", "https://a.b/c_d x"),
            ("a_b^c -> X_{i+1} |X|^(n) \"q\" <y>", "a<sub>b</sub><sup>c</sup> → X<sub>i+1</sub> |X|<sup>(n)</sup> &quot;q&quot; &lt;y&gt;"),
        ] {
            assert_eq!(n(inp), exp, "chars path: {inp}");
            let mut ascii_out = String::new();
            notation_into_ascii(&t, inp, &mut ascii_out);
            assert_eq!(ascii_out, exp, "ascii path: {inp}");
        }
    }

    #[test]
    fn text() {
        let mut x = Scripts::default();
        x.sub.extend([('0', '₀'), ('1', '₁')]);
        x.sup.extend([('2', '²')]);
        let t = |s: &str| notation_text(&tables(), &x, s);
        assert_eq!(t(" 2^{aleph_0}  <= omega_1\t").unwrap(), "2^(ℵ₀) ≤ ω₁");
        assert_eq!(t("X^2 C_p(X) x_{a b} `y^*` z^(k)").unwrap(), "X² Cp(X) x_(a b) y^* z^(k)");
        assert!(t("x^{}").is_none());
    }
}
