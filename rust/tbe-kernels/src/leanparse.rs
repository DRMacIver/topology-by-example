//! Fast parallel Lean 4 reading-page module parser (`site/lean_pages.py`).
//!
//! Exact port of `lean_pages.parse_module` (chunking outside comments/strings, namespace/section/
//! open scope tracking, declaration classification, statement/proof splitting, anchors, docstrings,
//! and ContentCheck labels) plus parallel file loading with SHA-256 hashing over `rayon`.

use rustc_hash::{FxHashMap, FxHashSet};
use std::fs;
use std::path::Path;
use std::sync::Arc;

const CONTENT_CHECK: &str = "TopologyByExample.Generated.ContentCheck";

fn is_content_check_module(name: &str) -> bool {
    name == CONTENT_CHECK || name.starts_with("TopologyByExample.Generated.ContentCheck.")
}

pub fn module_role(name: &str) -> &'static str {
    let sub = name.split('.').nth(1).unwrap_or("");
    match sub {
        "Spaces" => "spaces",
        "Theorems" => "theorems",
        "Operators" => "operators",
        "Slices" => "slices",
        "Forcing" => "forcing",
        "Cardinals" => "cardinals",
        "Axioms" => "axioms",
        "OpenProblems" => "open-problems",
        "Generated" | "Crosswalk" => "checks",
        _ => "other",
    }
}

fn is_decl_kind(kw: &str) -> bool {
    matches!(
        kw,
        "theorem"
            | "lemma"
            | "def"
            | "abbrev"
            | "instance"
            | "structure"
            | "class"
            | "inductive"
            | "opaque"
            | "axiom"
            | "example"
    )
}

fn is_whole_kind(kw: &str) -> bool {
    matches!(kw, "structure" | "class" | "inductive")
}

fn is_modifier(kw: &str) -> bool {
    matches!(
        kw,
        "private"
            | "protected"
            | "noncomputable"
            | "public"
            | "scoped"
            | "local"
            | "partial"
            | "unsafe"
            | "nonrec"
            | "meta"
    )
}

fn is_preamble_kw(kw: &str) -> bool {
    is_decl_kind(kw)
        || matches!(
            kw,
            "open" | "set_option" | "namespace" | "section" | "end" | "universe" | "variable"
        )
}

fn is_context_kw(kw: &str) -> bool {
    matches!(
        kw,
        "variable"
            | "notation"
            | "infix"
            | "infixl"
            | "infixr"
            | "prefix"
            | "postfix"
            | "macro"
            | "syntax"
            | "elab"
            | "macro_rules"
            | "attribute"
    )
}

fn is_skip_kw(kw: &str) -> bool {
    matches!(kw, "universe" | "set_option")
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ParsedDecl {
    pub kind: String,
    pub name: Option<String>,
    pub anchor: String,
    pub line: usize,
    pub namespace: String,
    /// shared by the consecutive items of a module with the same open namespaces
    pub opens: Arc<[String]>,
    pub doc: Option<String>,
    pub statement: String,
    pub proof: Option<String>,
    pub label: Option<String>,
    pub subject: Option<(String, String)>,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub enum ParsedItem {
    Doc {
        text: String,
        line: usize,
    },
    Context {
        text: String,
        line: usize,
        namespace: String,
        opens: Arc<[String]>,
    },
    Decl(ParsedDecl),
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ParsedModule {
    pub name: String,
    pub path: String,
    pub imports: Vec<String>,
    pub items: Vec<ParsedItem>,
    pub role: &'static str,
    pub certificate_mode: bool,
    pub endpoints: Vec<String>,
    pub source_sha256: String,
    pub non_ascii_chars: Vec<char>,
}

/// Pure-Rust SHA-256 (FIPS 180-4) returning lowercase 64-char hex.
pub fn sha256_hex(data: &[u8]) -> String {
    const K: [u32; 64] = [
        0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4,
        0xab1c5ed5, 0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe,
        0x9bdc06a7, 0xc19bf174, 0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc, 0x2de92c6f,
        0x4a7484aa, 0x5cb0a9dc, 0x76f988da, 0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7,
        0xc6e00bf3, 0xd5a79147, 0x06ca6351, 0x14292967, 0x27b70a85, 0x2e1b2138, 0x4d2c6dfc,
        0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85, 0xa2bfe8a1, 0xa81a664b,
        0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070, 0x19a4c116,
        0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3,
        0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, 0x90befffa, 0xa4506ceb, 0xbef9a3f7,
        0xc67178f2,
    ];
    let mut h: [u32; 8] = [
        0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a, 0x510e527f, 0x9b05688c, 0x1f83d9ab,
        0x5be0cd19,
    ];
    let bit_len = (data.len() as u64).wrapping_mul(8);
    let mut process_block = |block: &[u8; 64]| {
        let mut w = [0u32; 64];
        for i in 0..16 {
            w[i] = u32::from_be_bytes([
                block[4 * i],
                block[4 * i + 1],
                block[4 * i + 2],
                block[4 * i + 3],
            ]);
        }
        for i in 16..64 {
            let s0 = w[i - 15].rotate_right(7) ^ w[i - 15].rotate_right(18) ^ (w[i - 15] >> 3);
            let s1 = w[i - 2].rotate_right(17) ^ w[i - 2].rotate_right(19) ^ (w[i - 2] >> 10);
            w[i] = w[i - 16]
                .wrapping_add(s0)
                .wrapping_add(w[i - 7])
                .wrapping_add(s1);
        }
        let [mut a, mut b, mut c, mut d, mut e, mut f, mut g, mut hh] = h;
        for i in 0..64 {
            let s1 = e.rotate_right(6) ^ e.rotate_right(11) ^ e.rotate_right(25);
            let ch = (e & f) ^ ((!e) & g);
            let t1 = hh
                .wrapping_add(s1)
                .wrapping_add(ch)
                .wrapping_add(K[i])
                .wrapping_add(w[i]);
            let s0 = a.rotate_right(2) ^ a.rotate_right(13) ^ a.rotate_right(22);
            let maj = (a & b) ^ (a & c) ^ (b & c);
            let t2 = s0.wrapping_add(maj);
            hh = g;
            g = f;
            f = e;
            e = d.wrapping_add(t1);
            d = c;
            c = b;
            b = a;
            a = t1.wrapping_add(t2);
        }
        h[0] = h[0].wrapping_add(a);
        h[1] = h[1].wrapping_add(b);
        h[2] = h[2].wrapping_add(c);
        h[3] = h[3].wrapping_add(d);
        h[4] = h[4].wrapping_add(e);
        h[5] = h[5].wrapping_add(f);
        h[6] = h[6].wrapping_add(g);
        h[7] = h[7].wrapping_add(hh);
    };

    let mut chunks = data.chunks_exact(64);
    for chunk in &mut chunks {
        let arr: &[u8; 64] = chunk.try_into().unwrap();
        process_block(arr);
    }
    let rem = chunks.remainder();
    let mut tail = [0u8; 128];
    tail[..rem.len()].copy_from_slice(rem);
    tail[rem.len()] = 0x80;
    let total_tail = if rem.len() + 1 + 8 <= 64 { 64 } else { 128 };
    tail[total_tail - 8..total_tail].copy_from_slice(&bit_len.to_be_bytes());
    process_block(tail[..64].try_into().unwrap());
    if total_tail == 128 {
        process_block(tail[64..128].try_into().unwrap());
    }

    const HEX: &[u8; 16] = b"0123456789abcdef";
    let mut out = String::with_capacity(64);
    for word in h {
        for byte in word.to_be_bytes() {
            out.push(HEX[(byte >> 4) as usize] as char);
            out.push(HEX[(byte & 0xf) as usize] as char);
        }
    }
    out
}

/// Byte-level code mask: 1 for code bytes, 0 for bytes inside comments or string literals.
fn code_mask(text: &str) -> Vec<u8> {
    let b = text.as_bytes();
    let n = b.len();
    let mut mask = vec![1u8; n];
    let mut i = 0usize;
    while i < n {
        match b[i] {
            b'-' if i + 1 < n && b[i + 1] == b'-' => {
                let j = memchr::memchr(b'\n', &b[i..]).map_or(n, |k| i + k);
                mask[i..j].fill(0);
                i = j;
            }
            b'/' if i + 1 < n && b[i + 1] == b'-' => {
                let mut depth = 1usize;
                let mut j = i + 2;
                while depth > 0 && j < n {
                    if j + 1 < n && b[j] == b'/' && b[j + 1] == b'-' {
                        depth += 1;
                        j += 2;
                    } else if j + 1 < n && b[j] == b'-' && b[j + 1] == b'/' {
                        depth -= 1;
                        j += 2;
                    } else {
                        j += 1;
                    }
                }
                mask[i..j].fill(0);
                i = j;
            }
            b'"' => {
                let mut j = i + 1;
                while j < n {
                    if b[j] == b'"' {
                        j += 1;
                        break;
                    }
                    if b[j] == b'\\' {
                        j += 1;
                        if j < n {
                            // Advance one full UTF-8 character after backslash (matching Python's +2 chars)
                            let ch_len = text[j..].chars().next().map_or(1, |c| c.len_utf8());
                            j += ch_len;
                        }
                    } else {
                        j += 1;
                    }
                }
                let end = j.min(n);
                mask[i..end].fill(0);
                i = end;
            }
            _ => i += 1,
        }
    }
    mask
}

/// Split lines with keepends=True matching Python's `str.splitlines(keepends=True)`.
fn splitlines_keepends(text: &str) -> Vec<(usize, &str)> {
    let mut out = Vec::new();
    let b = text.as_bytes();
    let n = b.len();
    let mut start = 0usize;
    let mut i = 0usize;
    while i < n {
        let byte = b[i];
        if byte == b'\n' {
            out.push((start, &text[start..i + 1]));
            i += 1;
            start = i;
        } else if byte == b'\r' {
            if i + 1 < n && b[i + 1] == b'\n' {
                out.push((start, &text[start..i + 2]));
                i += 2;
            } else {
                out.push((start, &text[start..i + 1]));
                i += 1;
            }
            start = i;
        } else if matches!(byte, 0x0b | 0x0c | 0x1c | 0x1d | 0x1e) {
            out.push((start, &text[start..i + 1]));
            i += 1;
            start = i;
        } else if byte >= 0x80 {
            let ch = text[i..].chars().next().unwrap();
            let clen = ch.len_utf8();
            if matches!(ch, '\u{0085}' | '\u{2028}' | '\u{2029}') {
                out.push((start, &text[start..i + clen]));
                i += clen;
                start = i;
            } else {
                i += clen;
            }
        } else {
            i += 1;
        }
    }
    if start < n {
        out.push((start, &text[start..n]));
    }
    out
}

/// Split lines without keepends matching Python's `str.splitlines()`.
fn splitlines_noends(text: &str) -> Vec<&str> {
    let mut out = Vec::new();
    let b = text.as_bytes();
    let n = b.len();
    let mut start = 0usize;
    let mut i = 0usize;
    while i < n {
        let byte = b[i];
        if byte == b'\n' {
            out.push(&text[start..i]);
            i += 1;
            start = i;
        } else if byte == b'\r' {
            out.push(&text[start..i]);
            if i + 1 < n && b[i + 1] == b'\n' {
                i += 2;
            } else {
                i += 1;
            }
            start = i;
        } else if matches!(byte, 0x0b | 0x0c | 0x1c | 0x1d | 0x1e) {
            out.push(&text[start..i]);
            i += 1;
            start = i;
        } else if byte >= 0x80 {
            let ch = text[i..].chars().next().unwrap();
            let clen = ch.len_utf8();
            if matches!(ch, '\u{0085}' | '\u{2028}' | '\u{2029}') {
                out.push(&text[start..i]);
                i += clen;
                start = i;
            } else {
                i += clen;
            }
        } else {
            i += 1;
        }
    }
    if start < n {
        out.push(&text[start..n]);
    }
    out
}

fn is_word_char(ch: char) -> bool {
    ch.is_alphanumeric() || ch == '_'
}

/// Match `^(?:\||deriving\b|where\b|termination_by\b|decreasing_by\b|\)|\]|\})`
fn is_continuation(line: &str) -> bool {
    let b = line.as_bytes();
    if b.is_empty() {
        return false;
    }
    if matches!(b[0], b'|' | b')' | b']' | b'}') {
        return true;
    }
    for kw in ["deriving", "where", "termination_by", "decreasing_by"] {
        if let Some(rest) = line.strip_prefix(kw) {
            if rest.chars().next().map_or(true, |c| !is_word_char(c)) {
                return true;
            }
        }
    }
    false
}

/// Match `@\[(?:[^\[\]]|\[[^\[\]]*\])*\]\s*` at start of `s`, returning end byte offset.
fn match_attr(s: &str) -> Option<usize> {
    let b = s.as_bytes();
    if b.len() < 3 || b[0] != b'@' || b[1] != b'[' {
        return None;
    }
    let mut i = 2usize;
    while i < b.len() {
        match b[i] {
            b']' => {
                i += 1;
                let rest = &s[i..];
                let trimmed = rest.trim_start();
                return Some(i + (rest.len() - trimmed.len()));
            }
            b'[' => {
                i += 1;
                while i < b.len() && b[i] != b']' && b[i] != b'[' {
                    i += 1;
                }
                if i < b.len() && b[i] == b']' {
                    i += 1;
                } else {
                    return None;
                }
            }
            _ => i += 1,
        }
    }
    None
}

fn fullmatch_attr_line(s: &str) -> bool {
    let mut rest = s;
    let mut count = 0usize;
    while let Some(end) = match_attr(rest) {
        count += 1;
        rest = &rest[end..];
    }
    count > 0 && rest.is_empty()
}

/// Match `(?:scoped|local)\[[^\]]*\]\s*` at start of `s`.
fn match_scoped_attr(s: &str) -> Option<usize> {
    let after = s
        .strip_prefix("scoped[")
        .or_else(|| s.strip_prefix("local["))?;
    let prefix_len = s.len() - after.len();
    let close = after.find(']')?;
    let after_close = &after[close + 1..];
    let trimmed = after_close.trim_start();
    Some(prefix_len + close + 1 + (after_close.len() - trimmed.len()))
}

fn match_kw_word(s: &str) -> &str {
    let b = s.as_bytes();
    let mut i = 0;
    while i < b.len() && (b[i].is_ascii_alphabetic() || b[i] == b'_') {
        i += 1;
    }
    &s[..i]
}

/// Match `(?:private|protected|...)\b\s*` (when not `scoped[` or `local[`).
fn match_modifier(s: &str) -> Option<usize> {
    if s.starts_with("scoped[") || s.starts_with("local[") {
        return None;
    }
    let kw = match_kw_word(s);
    if !is_modifier(kw) {
        return None;
    }
    let after = &s[kw.len()..];
    // Word boundary check: next char must not be a word char (alphanumeric or _)
    if after.chars().next().is_some_and(is_word_char) {
        return None;
    }
    let trimmed = after.trim_start();
    Some(kw.len() + (after.len() - trimmed.len()))
}

fn strip_prefix(text: &str) -> (&str, &str) {
    let rest_start = text.len() - text.trim_start().len();
    let mut pos = rest_start;
    loop {
        let rest = &text[pos..];
        if let Some(n) = match_attr(rest).or_else(|| match_scoped_attr(rest)) {
            pos += n;
            continue;
        }
        if let Some(n) = match_modifier(rest) {
            pos += n;
            continue;
        }
        return (&text[..pos], rest);
    }
}

fn chunks(text: &str, indented_preamble: bool) -> Vec<(usize, String)> {
    let mask = code_mask(text);
    let mut starts: Vec<(usize, usize)> = vec![(0, 1)];
    let mut line_number = 1usize;
    let mut declarations_started = false;
    let lines = splitlines_keepends(text);
    for (pos, line) in lines {
        let mut preamble_start = false;
        let line_not_blank = !line.trim().is_empty();
        if indented_preamble && !declarations_started && line_not_blank {
            let stripped = line.trim_start();
            let code_pos = pos + (line.len() - stripped.len());
            if mask[code_pos] != 0 {
                let (_, rest) = strip_prefix(stripped);
                let kw = match_kw_word(rest);
                preamble_start = is_preamble_kw(kw);
                if is_decl_kind(kw) {
                    declarations_started = true;
                }
            }
        }
        if pos > 0
            && line_not_blank
            && (preamble_start
                || (!line.chars().next().unwrap().is_whitespace() && !is_continuation(line)))
        {
            if mask[pos] != 0
                || (mask[pos - 1] != 0
                    && (text[pos..].starts_with("/-") || text[pos..].starts_with("--")))
            {
                starts.push((pos, line_number));
            }
        }
        line_number += memchr::memchr_iter(b'\n', line.as_bytes()).count();
    }
    let mut out = Vec::with_capacity(starts.len());
    for i in 0..starts.len() {
        let (a, ln) = starts[i];
        let b = if i + 1 < starts.len() {
            starts[i + 1].0
        } else {
            text.len()
        };
        let chunk = &text[a..b];
        if !chunk.trim().is_empty() {
            let mut s = chunk.trim_end().to_string();
            s.push('\n');
            out.push((ln, s));
        }
    }
    out
}

fn split_proof(text: &str, start: usize) -> Option<usize> {
    let has_noncode = text.contains("--") || text.contains("/-") || text.contains('"');
    let mask = if has_noncode {
        Some(code_mask(text))
    } else {
        None
    };
    let b = text.as_bytes();
    let n = b.len();
    let mut depth = 0usize;
    let mut pending_let = false;
    let mut i = start;

    let prev_char_before = |idx: usize| -> Option<char> {
        if idx == 0 {
            None
        } else {
            text[..idx].chars().next_back()
        }
    };
    let is_prev_bad = |idx: usize| -> bool {
        prev_char_before(idx).is_some_and(|c| c.is_alphanumeric() || matches!(c, '_' | '.' | '\''))
    };
    let is_next_bad = |end: usize| -> bool {
        text[end..]
            .chars()
            .next()
            .is_some_and(|c| c.is_alphanumeric() || matches!(c, '_' | '\''))
    };

    while i < n {
        if mask.as_ref().is_some_and(|m| m[i] == 0) {
            i += 1;
            continue;
        }
        let ch = b[i];
        match ch {
            b'(' | b'[' | b'{' => {
                depth += 1;
                i += 1;
            }
            b')' | b']' | b'}' => {
                depth = depth.saturating_sub(1);
                i += 1;
            }
            0xe2 if i + 2 < n => {
                // ⟨ (E2 9F A8), ⟩ (E2 9F A9), ⦃ (E2 A6 83), ⦄ (E2 A6 84)
                let slice = &b[i..i + 3];
                if slice == [0xe2, 0x9f, 0xa8] || slice == [0xe2, 0xa6, 0x83] {
                    depth += 1;
                    i += 3;
                } else if slice == [0xe2, 0x9f, 0xa9] || slice == [0xe2, 0xa6, 0x84] {
                    depth = depth.saturating_sub(1);
                    i += 3;
                } else {
                    i += 1;
                }
            }
            b'|' if depth == 0 => {
                let line_start = memchr::memrchr(b'\n', &b[..i]).map_or(0, |p| p + 1);
                if text[line_start..i].trim().is_empty() {
                    return Some(line_start);
                }
                i += 1;
            }
            b':' if depth == 0 && i + 1 < n && b[i + 1] == b'=' => {
                if pending_let {
                    pending_let = false;
                } else {
                    return Some(i);
                }
                i += 2;
            }
            b'w' if depth == 0 && text[i..].starts_with("where") => {
                let end = i + 5;
                if !is_prev_bad(i) && !is_next_bad(end) {
                    return Some(i);
                }
                i += 1;
            }
            b'l' | b'h' | b's' if depth == 0 => {
                let mut matched_len = 0usize;
                for kw in ["letI", "let", "haveI", "have", "set"] {
                    if text[i..].starts_with(kw) {
                        let end = i + kw.len();
                        // Note Python regex `\b` checks word char boundary, then explicit checks
                        let prev_word = prev_char_before(i).is_some_and(is_word_char);
                        let next_word = text[end..].chars().next().is_some_and(is_word_char);
                        if !prev_word && !next_word {
                            if !is_prev_bad(i) && !is_next_bad(end) {
                                pending_let = true;
                            }
                            matched_len = kw.len();
                            break;
                        }
                    }
                }
                i += matched_len.max(1);
            }
            _ => i += 1,
        }
    }
    None
}

fn comment_end(s: &str) -> usize {
    let b = s.as_bytes();
    let n = b.len();
    let mut depth = 0usize;
    let mut j = 0usize;
    while j < n {
        if j + 1 < n && b[j] == b'/' && b[j + 1] == b'-' {
            depth += 1;
            j += 2;
        } else if j + 1 < n && b[j] == b'-' && b[j + 1] == b'/' {
            depth = depth.saturating_sub(1);
            j += 2;
            if depth == 0 {
                return j;
            }
        } else {
            j += 1;
        }
    }
    n
}

fn doc_text(s: &str, opener: &str) -> String {
    let body = &s[opener.len()..];
    let body = match body.rfind("-/") {
        Some(pos) => &body[..pos],
        None => body,
    };
    let body = body.trim_matches('\n');
    let lines = splitlines_noends(body);
    if lines.is_empty() {
        return String::new();
    }
    let indent = lines[1..]
        .iter()
        .filter(|x| !x.trim().is_empty())
        .map(|x| x.len() - x.trim_start().len())
        .min()
        .unwrap_or(0);
    let mut out = String::new();
    out.push_str(lines[0].trim());
    for line in &lines[1..] {
        out.push('\n');
        if indent <= line.len() {
            // Note: indent is a byte offset of ASCII whitespace? Could be Unicode whitespace,
            // so count characters if non-ASCII!
            if line.is_ascii() {
                out.push_str(&line[indent..]);
            } else {
                // Match Python character-based `len(x) - len(x.lstrip())`
                let char_indent = lines[1..]
                    .iter()
                    .filter(|x| !x.trim().is_empty())
                    .map(|x| x.chars().count() - x.trim_start().chars().count())
                    .min()
                    .unwrap_or(0);
                let byte_off = line
                    .char_indices()
                    .nth(char_indent)
                    .map_or(line.len(), |(idx, _)| idx);
                out.push_str(&line[byte_off..]);
            }
        }
    }
    out.trim().to_string()
}

struct Scope {
    stack: Vec<(bool, String)>, // true = namespace, false = section
    opens: Vec<Vec<String>>,
    /// what `all_opens` gave last: most declarations of a module have the same open namespaces
    last_opens: Arc<[String]>,
}

impl Scope {
    fn new() -> Self {
        Self {
            stack: Vec::new(),
            opens: vec![Vec::new()],
            last_opens: Arc::from([]),
        }
    }

    fn namespace(&self) -> String {
        let mut out = String::new();
        for (is_ns, n) in &self.stack {
            if *is_ns {
                if !out.is_empty() {
                    out.push('.');
                }
                out.push_str(n);
            }
        }
        out
    }

    fn push(&mut self, is_ns: bool, name: &str) {
        if is_ns {
            for part in name.split('.') {
                self.stack.push((true, part.to_string()));
                self.opens.push(Vec::new());
            }
        } else {
            self.stack.push((false, name.to_string()));
            self.opens.push(Vec::new());
        }
    }

    fn end(&mut self, name: &str) {
        let parts: Vec<&str> = if name.is_empty() {
            Vec::new()
        } else {
            name.split('.').collect()
        };
        for i in (0..self.stack.len()).rev() {
            let (is_ns, ref n) = self.stack[i];
            let ns_match = !parts.is_empty()
                && i + parts.len() <= self.stack.len()
                && self.stack[i..i + parts.len()]
                    .iter()
                    .zip(parts.iter())
                    .all(|((k, nm), p)| *k && nm == p);
            if ns_match
                || (!name.is_empty() && !is_ns && n == name)
                || (name.is_empty() && !is_ns && n.is_empty())
            {
                self.stack.truncate(i);
                self.opens.truncate(i + 1);
                return;
            }
        }
    }

    fn all_opens(&mut self) -> Arc<[String]> {
        if !self.opens.iter().flatten().eq(self.last_opens.iter()) {
            self.last_opens = self.opens.iter().flatten().cloned().collect();
        }
        self.last_opens.clone()
    }
}

/// `s` without the white space at its end, and a line feed, in a buffer of exactly that size
/// (pushing onto an exact copy would double it, for hundreds of thousands of kept texts).
fn trimmed_line(s: &str) -> String {
    let s = s.trim_end();
    let mut out = String::with_capacity(s.len() + 1);
    out.push_str(s);
    out.push('\n');
    out
}

fn is_import_line(s: &str) -> bool {
    let mut rest = s;
    loop {
        if let Some(r) = rest.strip_prefix("public") {
            let t = r.trim_start();
            if t.len() < r.len() {
                rest = t;
                continue;
            }
        }
        if let Some(r) = rest.strip_prefix("meta") {
            let t = r.trim_start();
            if t.len() < r.len() {
                rest = t;
                continue;
            }
        }
        break;
    }
    if let Some(after) = rest.strip_prefix("import") {
        after.chars().next().map_or(true, |c| !is_word_char(c))
    } else {
        false
    }
}

fn find_import_names(s: &str, out: &mut Vec<String>) {
    let mut i = 0;
    while let Some(pos) = s[i..].find("import") {
        let abs = i + pos;
        let after = &s[abs + 6..];
        let trimmed = after.trim_start();
        if trimmed.len() < after.len() {
            if let Some(tok) = trimmed.split_whitespace().next() {
                out.push(tok.to_string());
                i = abs + 6 + (after.len() - trimmed.len()) + tok.len();
                continue;
            }
        }
        i = abs + 6;
    }
}

/// Remove `\bin\b.*` (DOTALL) from `s`.
fn strip_open_in(s: &str) -> &str {
    let mut i = 0;
    while let Some(pos) = s[i..].find("in") {
        let abs = i + pos;
        let prev_ok = abs == 0 || !s[..abs].chars().next_back().unwrap().is_alphanumeric() && s.as_bytes()[abs - 1] != b'_';
        let end = abs + 2;
        let next_ok = end == s.len() || !s[end..].chars().next().unwrap().is_alphanumeric() && s.as_bytes()[end] != b'_';
        if prev_ok && next_ok {
            return &s[..abs];
        }
        i = abs + 2;
    }
    s
}

/// Match `\s*(?:\(priority\s*:=[^)]*\)\s*)?` at start of `s`.
fn skip_priority(s: &str) -> &str {
    let mut rest = s.trim_start();
    if let Some(after_lp) = rest.strip_prefix("(priority") {
        let after_ws = after_lp.trim_start();
        if let Some(after_col) = after_ws.strip_prefix(":=") {
            if let Some(close) = after_col.find(')') {
                rest = after_col[close + 1..].trim_start();
            }
        }
    }
    rest
}

fn match_decl_name(tail: &str) -> Option<&str> {
    let first = tail.chars().next()?;
    if first.is_whitespace() || matches!(first, ':' | '(' | '{' | '[' | '⦃') {
        return None;
    }
    let mut end = 0usize;
    for (idx, ch) in tail.char_indices() {
        if ch.is_whitespace() || matches!(ch, ':' | '(' | '{' | '[' | '⦃') {
            break;
        }
        end = idx + ch.len_utf8();
    }
    if end == 0 {
        None
    } else {
        Some(&tail[..end])
    }
}

fn is_slug(s: &str) -> bool {
    if s.is_empty() {
        return false;
    }
    for part in s.split('-') {
        if part.is_empty() || !part.bytes().all(|b| b.is_ascii_lowercase() || b.is_ascii_digit()) {
            return false;
        }
    }
    true
}

fn is_slug_pair(s: &str) -> bool {
    let Some((a, b)) = s.split_once('/') else {
        return false;
    };
    is_slug(a) && is_slug(b)
}

fn parse_subject(label: &str) -> Option<(String, String)> {
    if let Some(rest) = label.strip_prefix("-- Family value ") {
        let pair = rest.split(": ").next().unwrap_or(rest);
        if is_slug_pair(pair) && (rest.len() == pair.len() || rest[pair.len()..].starts_with(": ")) {
            return Some(("family-value".to_string(), pair.to_string()));
        }
    }
    if let Some(rest) = label.strip_prefix("-- Derived case of ") {
        if let Some((pair, tail)) = rest.split_once(" under ") {
            if let Some((ax, _)) = tail.split_once(':') {
                let ax_body = ax.strip_prefix('~').unwrap_or(ax);
                let pair_ok = pair
                    .split_once('/')
                    .is_some_and(|(a, b)| !a.is_empty() && !b.is_empty() && a.bytes().all(|c| c.is_ascii_lowercase() || c.is_ascii_digit() || c == b'-') && b.bytes().all(|c| c.is_ascii_lowercase() || c.is_ascii_digit() || c == b'-'));
                let ax_ok = !ax_body.is_empty()
                    && ax_body.bytes().all(|c| c.is_ascii_lowercase() || c.is_ascii_digit() || c == b'-');
                if pair_ok && ax_ok {
                    return Some(("derived-case".to_string(), format!("{pair}/{ax}")));
                }
            }
        }
    }
    if let Some(rest) = label.strip_prefix("-- Case ") {
        if let Some((num, after_of)) = rest.split_once(" of ") {
            if !num.is_empty() && num.bytes().all(|c| c.is_ascii_digit()) {
                let pair = after_of.split(": ").next().unwrap_or(after_of);
                if is_slug_pair(pair)
                    && (after_of.len() == pair.len() || after_of[pair.len()..].starts_with(": "))
                {
                    return Some(("case".to_string(), format!("{pair}/{num}")));
                }
            }
        }
    }
    if let Some(rest) = label.strip_prefix("-- Result ") {
        let pair = rest.split(": ").next().unwrap_or(rest);
        if is_slug_pair(pair) && (rest.len() == pair.len() || rest[pair.len()..].starts_with(": ")) {
            return Some(("result".to_string(), pair.to_string()));
        }
    }
    if let Some(rest) = label.strip_prefix("-- ") {
        let (slug, extra) = match rest.split_once(": ") {
            Some((a, b)) => (a, Some(b)),
            None => (rest, None),
        };
        if is_slug(slug) {
            if let Some(ex) = extra {
                if let Some((prop, _)) = ex.split_once(" = ") {
                    if is_slug(prop) {
                        return Some(("value".to_string(), format!("{slug}/{prop}")));
                    }
                }
            }
            return Some(("item".to_string(), slug.to_string()));
        }
    }
    None
}

/// Parse a Lean module matching `lean_pages.parse_module` exactly.
pub fn parse_module(
    text: &str,
    name: &str,
    path: &str,
    certificate_endpoints: Option<&[String]>,
    source_sha256: String,
) -> Result<ParsedModule, String> {
    let certificate_mode = certificate_endpoints.is_some();
    let endpoint_vec: Vec<String> = certificate_endpoints.map_or_else(Vec::new, |s| s.to_vec());
    let endpoint_set: FxHashSet<&str> = endpoint_vec.iter().map(|s| s.as_str()).collect();
    for ep in &endpoint_vec {
        if ep.is_empty() {
            return Err("certificate endpoint names must be nonempty strings".to_string());
        }
    }

    let mut items: Vec<ParsedItem> = Vec::new();
    let mut imports: Vec<String> = Vec::new();
    let mut scope = Scope::new();
    let mut pending_doc: Option<String> = None;
    let mut pending_label: Option<String> = None;
    let mut pending_attrs = String::new();
    let mut used_anchors: FxHashSet<String> = FxHashSet::default();
    let is_cc = is_content_check_module(name);

    let mut anchor_for = |base: &str, line: usize| -> String {
        let a = if !used_anchors.contains(base) {
            base.to_string()
        } else {
            format!("{base}-l{line}")
        };
        used_anchors.insert(a.clone());
        a
    };

    for (line, mut chunk) in chunks(text, certificate_mode) {
        let mut s_owned: String;
        let mut s: &str = chunk.trim();
        if s.starts_with("/-!") {
            items.push(ParsedItem::Doc {
                text: doc_text(s, "/-!"),
                line,
            });
            pending_label = None;
            continue;
        }
        if s.starts_with("/--") {
            let end = comment_end(s);
            pending_doc = Some(doc_text(&s[..end], "/--"));
            let rest = s[end..].trim();
            if rest.is_empty() {
                continue;
            }
            s_owned = rest.to_string();
            chunk = format!("{rest}\n");
            s = &s_owned;
        }
        if s.starts_with("/-") {
            if line == 1 || s.contains("Copyright") {
                continue;
            }
            pending_label = None;
            continue;
        }
        if s.starts_with("--") {
            let lines = splitlines_noends(s);
            pending_label = if lines.len() == 1 {
                Some(lines[0].to_string())
            } else {
                None
            };
            continue;
        }
        if s.starts_with("@[") && fullmatch_attr_line(s) {
            pending_attrs.push_str(&chunk);
            continue;
        }
        if !pending_attrs.is_empty() {
            let mut combined = std::mem::take(&mut pending_attrs);
            combined.push_str(&chunk);
            chunk = combined;
            s_owned = chunk.trim().to_string();
            s = &s_owned;
        }
        let (head, rest) = strip_prefix(s);
        let kw = match_kw_word(rest);
        if kw == "module" && head.is_empty() {
            continue;
        }
        if kw == "import"
            || ((s.starts_with("public") || s.starts_with("meta") || s.starts_with("import"))
                && is_import_line(s))
        {
            find_import_names(s, &mut imports);
            continue;
        }
        if kw == "namespace" {
            if let Some(ns) = rest.split_whitespace().nth(1) {
                scope.push(true, ns);
            }
            continue;
        }
        if kw == "section" {
            let sec = rest.split_whitespace().nth(1).unwrap_or("");
            scope.push(false, sec);
            continue;
        }
        if kw == "end" {
            let nm = rest.split_whitespace().nth(1).unwrap_or("");
            scope.end(nm);
            continue;
        }
        if kw == "open" && head.trim().is_empty() {
            let body = strip_open_in(&rest[4..]);
            for w in body.split_whitespace() {
                if !matches!(w, "scoped" | "hiding" | "renaming") && !w.starts_with('(') {
                    scope.opens.last_mut().unwrap().push(w.to_string());
                }
            }
            continue;
        }
        if is_decl_kind(kw) {
            let after = &rest[kw.len()..];
            let tail = skip_priority(after);
            let mut dname: Option<&str> = None;
            if kw != "example" {
                if let Some(nm) = match_decl_name(tail) {
                    if !(kw == "instance"
                        && (tail.starts_with('[')
                            || tail.starts_with('(')
                            || tail.starts_with('{')))
                    {
                        dname = Some(nm);
                    }
                }
            }
            let cur_ns = scope.namespace();
            let full: Option<String> = dname.map(|dn| {
                if let Some(r) = dn.strip_prefix("_root_.") {
                    r.to_string()
                } else if cur_ns.is_empty() {
                    dn.to_string()
                } else {
                    format!("{cur_ns}.{dn}")
                }
            });
            let is_evidence = kw == "theorem"
                && dname.unwrap_or("").starts_with("cert")
                && is_cc;
            let label = if kw == "example" || is_evidence {
                pending_label.clone()
            } else {
                None
            };
            let subject = if is_cc {
                label.as_deref().and_then(parse_subject)
            } else {
                None
            };
            let anchor = if let (Some(ref f), None) = (&full, &subject) {
                anchor_for(f, line)
            } else if let Some((ref skind, ref sval)) = subject {
                let prefix = match skind.as_str() {
                    "result" => "check-result-",
                    "case" => "check-case-",
                    "family-value" => "check-family-value-",
                    _ => "check-",
                };
                let base = format!("{prefix}{}", sval.replace('/', "--"));
                anchor_for(&base, line)
            } else {
                anchor_for(&format!("l{line}"), line)
            };
            let show_statement = !certificate_mode
                || full
                    .as_deref()
                    .is_some_and(|f| endpoint_set.contains(f));
            let mut statement = String::new();
            let mut proof: Option<String> = None;
            if show_statement {
                let chunk_ws = chunk.len() - chunk.trim_start().len();
                let body_start = chunk_ws + head.len() + kw.len();
                let split = if is_whole_kind(kw) {
                    None
                } else {
                    split_proof(&chunk, body_start)
                };
                let raw_stmt = match split {
                    None => chunk.as_str(),
                    Some(sp) => &chunk[..sp],
                };
                if !raw_stmt.is_empty() {
                    statement = trimmed_line(raw_stmt);
                }
                if !certificate_mode {
                    if let Some(sp) = split {
                        let raw_pf = &chunk[sp..];
                        if !raw_pf.is_empty() {
                            proof = Some(trimmed_line(raw_pf));
                        }
                    }
                }
            }
            let opens = scope.all_opens();
            items.push(ParsedItem::Decl(ParsedDecl {
                kind: kw.to_string(),
                name: full,
                anchor,
                line,
                namespace: cur_ns,
                opens,
                doc: if show_statement { pending_doc.clone() } else { None },
                statement,
                proof,
                label,
                subject,
            }));
        } else if is_context_kw(kw) {
            if !certificate_mode {
                let cur_ns = scope.namespace();
                let opens = scope.all_opens();
                if let Some(ParsedItem::Context { text: prev, .. }) = items.last_mut() {
                    prev.push_str(&chunk);
                } else {
                    items.push(ParsedItem::Context {
                        text: chunk,
                        line,
                        namespace: cur_ns,
                        opens,
                    });
                }
            }
        } else if is_skip_kw(kw) {
            // skipped
        } else if !certificate_mode {
            let cur_ns = scope.namespace();
            let opens = scope.all_opens();
            if let Some(ParsedItem::Context { text: prev, .. }) = items.last_mut() {
                prev.push_str(&chunk);
            } else {
                items.push(ParsedItem::Context {
                    text: chunk,
                    line,
                    namespace: cur_ns,
                    opens,
                });
            }
        }
        pending_doc = None;
        pending_label = None;
    }

    if !endpoint_set.is_empty() {
        let found: FxHashSet<&str> = items
            .iter()
            .filter_map(|it| match it {
                ParsedItem::Decl(d) => d.name.as_deref(),
                _ => None,
            })
            .collect();
        let mut missing: Vec<&str> = endpoint_set
            .iter()
            .copied()
            .filter(|ep| !found.contains(ep))
            .collect();
        if !missing.is_empty() {
            missing.sort_unstable();
            return Err(format!(
                "{name}: registered certificate endpoints not found: {}",
                missing.join(", ")
            ));
        }
    }

    let non_ascii_chars: Vec<char> = if text.is_ascii() {
        Vec::new()
    } else {
        let mut seen: FxHashSet<char> = FxHashSet::default();
        for c in text.chars() {
            if !c.is_ascii() {
                seen.insert(c);
            }
        }
        seen.into_iter().collect()
    };

    // (the library keeps every module: no room to grow)
    items.shrink_to_fit();
    Ok(ParsedModule {
        name: name.to_string(),
        path: path.to_string(),
        imports,
        items,
        role: module_role(name),
        certificate_mode,
        endpoints: endpoint_vec,
        source_sha256,
        non_ascii_chars,
    })
}

/// Job specification for `parse_lean_files`.
pub struct FileJob {
    pub file_path: String,
    pub name: String,
    pub repo_rel: String,
    pub endpoints: Option<Vec<String>>,
}

/// Walk `lean_dir/TopologyByExample/` in Rust (matching `lean_pages.load_library`),
/// resolve `repo_rel` paths relative to `repo_root`, check `certificates` keys, and return
/// `FileJob`s sorted by module name.
pub fn discover_library_jobs(
    lean_dir: &std::path::Path,
    repo_root: &std::path::Path,
    certificates: &rustc_hash::FxHashMap<String, Vec<String>>,
) -> Result<Vec<FileJob>, String> {
    use rustc_hash::FxHashMap;
    use std::path::{Path, PathBuf};

    const LIBRARY: &str = "TopologyByExample";
    let root = lean_dir.join(LIBRARY);
    if !root.is_dir() {
        if !certificates.is_empty() {
            return Err("registered certificate modules have no Lean library".to_string());
        }
        return Ok(Vec::new());
    }
    let repo_resolved = fs::canonicalize(repo_root).unwrap_or_else(|_| repo_root.to_path_buf());
    let path_to_posix = |p: &Path| -> String {
        let s = p.to_string_lossy();
        if std::path::MAIN_SEPARATOR == '/' {
            s.into_owned()
        } else {
            s.replace(std::path::MAIN_SEPARATOR, "/")
        }
    };
    let repo_relative = |path: &Path, resolved: &Path| -> String {
        match resolved.strip_prefix(&repo_resolved) {
            Ok(rel) => path_to_posix(rel),
            Err(_) => path_to_posix(path),
        }
    };

    let mut lean_files: Vec<(String, PathBuf, String, bool)> = Vec::new();
    fn walk(
        dir_path: &Path,
        rel_prefix: &str,
        depth: usize,
        out: &mut Vec<(String, PathBuf, String, bool)>,
    ) -> Result<(), String> {
        let rd = fs::read_dir(dir_path).map_err(|e| format!("{}: {e}", dir_path.display()))?;
        let mut entries: Vec<(String, PathBuf, fs::FileType)> = Vec::new();
        for ent in rd {
            let ent = ent.map_err(|e| format!("{}: {e}", dir_path.display()))?;
            let fname = ent.file_name();
            let Some(ename) = fname.to_str() else { continue };
            if ename == ".lake" {
                continue;
            }
            let ft = ent.file_type().map_err(|e| format!("{}: {e}", ent.path().display()))?;
            entries.push((ename.to_string(), ent.path(), ft));
        }
        entries.sort_unstable_by(|a, b| a.0.cmp(&b.0));
        for (ename, epath, ft) in entries {
            let is_sym = ft.is_symlink();
            let is_dir = if is_sym {
                fs::metadata(&epath).is_ok_and(|m| m.is_dir())
            } else {
                ft.is_dir()
            };
            if is_dir {
                if depth == 1 && ename == "Wip" {
                    continue;
                }
                if depth == 2 && rel_prefix == "TopologyByExample/Generated" && ename == "Recipes" {
                    continue;
                }
                let next_prefix = format!("{rel_prefix}/{ename}");
                walk(&epath, &next_prefix, depth + 1, out)?;
            } else if ename.ends_with(".lean") {
                let rel = format!("{rel_prefix}/{ename}");
                out.push((rel, epath, ename, is_sym));
            }
        }
        Ok(())
    }

    walk(&root, LIBRARY, 1, &mut lean_files)?;

    let mut dir_cache: FxHashMap<PathBuf, Option<String>> = FxHashMap::default();
    let mut found_certs: FxHashSet<String> = FxHashSet::default();
    let mut jobs: Vec<FileJob> = Vec::with_capacity(lean_files.len());
    for (rel, path, ename, is_sym) in lean_files {
        let stem_rel = &rel[..rel.len() - 5];
        let name = stem_rel.replace('/', ".");
        let repo_rel = if is_sym {
            let resolved = fs::canonicalize(&path).unwrap_or_else(|_| path.clone());
            repo_relative(&path, &resolved)
        } else if let Some(parent) = path.parent() {
            let inside = if let Some(hit) = dir_cache.get(parent) {
                hit.as_deref()
            } else {
                let resolved = fs::canonicalize(parent).unwrap_or_else(|_| parent.to_path_buf());
                let rel_opt = resolved
                    .strip_prefix(&repo_resolved)
                    .ok()
                    .map(|r| {
                        let s = path_to_posix(r);
                        if s.is_empty() { ".".to_string() } else { s }
                    });
                dir_cache.insert(parent.to_path_buf(), rel_opt);
                dir_cache.get(parent).unwrap().as_deref()
            };
            match inside {
                None => path_to_posix(&path),
                Some(".") => ename,
                Some(prefix) => format!("{prefix}/{ename}"),
            }
        } else {
            path_to_posix(&path)
        };
        let endpoints = if let Some(eps) = certificates.get(&rel) {
            found_certs.insert(rel);
            Some(eps.clone())
        } else {
            None
        };
        jobs.push(FileJob {
            file_path: path.to_string_lossy().into_owned(),
            name,
            repo_rel,
            endpoints,
        });
    }
    if found_certs.len() != certificates.len() {
        let mut missing: Vec<&str> = certificates
            .keys()
            .filter(|k| !found_certs.contains(*k))
            .map(String::as_str)
            .collect();
        missing.sort_unstable();
        return Err(format!(
            "registered certificate modules not found: {}",
            missing.join(", ")
        ));
    }
    jobs.sort_unstable_by(|a, b| a.name.cmp(&b.name));
    Ok(jobs)
}

/// Fast SIMD BLAKE3 hex digest of raw bytes.
pub fn blake3_hex(data: &[u8]) -> String {
    blake3::hash(data).to_hex().to_string()
}

/// Fast SIMD BLAKE3 digest prefixed with `"b3:"` for tamper detection when reading `.lean` files.
pub fn blake3_tagged_hex(data: &[u8]) -> String {
    let hex = blake3::hash(data).to_hex();
    let mut out = String::with_capacity(3 + 64);
    out.push_str("b3:");
    out.push_str(hex.as_str());
    out
}

/// Strip Lean nested block comments (`/- ... -/`) and line comments (`-- ...`), keeping line breaks.
/// Matches `tools/check_awards.py::_strip_comments`.
fn strip_lean_comments_raw(text: &str) -> String {
    let b = text.as_bytes();
    let n = b.len();
    let mut out = Vec::with_capacity(n);
    let mut i = 0usize;
    let mut depth = 0usize;
    while i < n {
        if i + 1 < n && b[i] == b'/' && b[i + 1] == b'-' {
            depth += 1;
            i += 2;
        } else if depth > 0 && i + 1 < n && b[i] == b'-' && b[i + 1] == b'/' {
            depth -= 1;
            i += 2;
        } else if depth > 0 {
            if b[i] == b'\n' {
                out.push(b'\n');
            }
            i += 1;
        } else if i + 1 < n && b[i] == b'-' && b[i + 1] == b'-' {
            i = memchr::memchr(b'\n', &b[i..]).map_or(n, |k| i + k);
        } else {
            out.push(b[i]);
            i += 1;
        }
    }
    // SAFETY: input was valid UTF-8 and we only skipped ASCII sequences `/-`, `-/` and ASCII
    // comment bytes (non-ASCII bytes inside comments are skipped whole; outside comments copied whole).
    unsafe { String::from_utf8_unchecked(out) }
}

const DECL_KEYWORDS: &[&str] = &[
    "theorem",
    "lemma",
    "def",
    "abbrev",
    "structure",
    "class",
    "inductive",
    "instance",
    "axiom",
    "opaque",
    "irreducible_def",
];

const DECL_MODIFIERS: &[&str] = &[
    "private",
    "protected",
    "public",
    "noncomputable",
    "nonrec",
    "unsafe",
    "partial",
    "scoped",
    "local",
    "meta",
];

const SECTION_MODIFIERS: &[&str] = &["public", "noncomputable", "private"];

#[inline]
fn is_ident_word_byte(b: u8) -> bool {
    b.is_ascii_alphanumeric() || b == b'_'
}

#[inline]
fn is_decl_name_stop(c: char) -> bool {
    c.is_whitespace() || matches!(c, ':' | '(' | '{' | '[' | '\u{2983}')
}

fn skip_attrs<'a>(mut s: &'a str) -> &'a str {
    while let Some(rest) = s.strip_prefix("@[") {
        let Some(end) = rest.find(']') else { break };
        s = rest[end + 1..].trim_start();
    }
    s
}

fn quick_has_wanted_short(text: &str, shorts: &FxHashSet<&str>) -> bool {
    let bytes = text.as_bytes();
    let n = bytes.len();
    for line in text.split('\n') {
        let lb = line.as_bytes();
        let ln = lb.len();
        let mut i = 0usize;
        while i < ln {
            // Find word start
            if !is_ident_word_byte(lb[i]) {
                i += 1;
                continue;
            }
            let start = i;
            while i < ln && is_ident_word_byte(lb[i]) {
                i += 1;
            }
            let word = &line[start..i];
            if matches!(
                word,
                "theorem"
                    | "lemma"
                    | "def"
                    | "abbrev"
                    | "structure"
                    | "class"
                    | "inductive"
                    | "instance"
                    | "axiom"
                    | "opaque"
                    | "irreducible_def"
            ) && i < ln
                && lb[i].is_ascii_whitespace()
            {
                let after = line[i..].trim_start();
                let end = after.find(is_decl_name_stop).unwrap_or(after.len());
                if end > 0 {
                    let name = &after[..end];
                    let short = name.rsplit('.').next().unwrap_or(name);
                    if shorts.contains(short) {
                        return true;
                    }
                }
            }
        }
    }
    let _ = n;
    false
}

/// Extract top-level declared full names from a Lean source file, matching
/// `tools/check_awards.py::_declared_names`.
pub fn declared_names_for_awards(text: &str) -> Vec<String> {
    let stripped = strip_lean_comments_raw(text);
    let raw_lines: Vec<&str> = stripped.lines().collect();
    // Collapse wrapped `namespace[ \t]*\n\s*(?=\S)` onto one line.
    let mut lines: Vec<String> = Vec::with_capacity(raw_lines.len());
    let mut idx = 0usize;
    while idx < raw_lines.len() {
        let line = raw_lines[idx];
        if let Some(after_ns) = line.strip_prefix("namespace") {
            if after_ns.bytes().all(|b| b == b' ' || b == b'\t') {
                // Find next line starting with non-whitespace after optional whitespace.
                let mut j = idx + 1;
                while j < raw_lines.len() && raw_lines[j].trim().is_empty() {
                    j += 1;
                }
                if j < raw_lines.len() {
                    let trimmed = raw_lines[j].trim_start();
                    let mut joined = String::with_capacity(10 + trimmed.len());
                    joined.push_str("namespace ");
                    joined.push_str(trimmed);
                    lines.push(joined);
                    idx = j + 1;
                    continue;
                }
            }
        }
        lines.push(line.trim_end().to_string());
        idx += 1;
    }

    enum Scope {
        Namespace(Vec<String>),
        Section,
    }
    let mut scopes: Vec<Scope> = Vec::new();
    let mut names: Vec<String> = Vec::new();
    for line in &lines {
        let line = line.trim_end();
        if let Some(rest) = line.strip_prefix("namespace") {
            if rest.starts_with(char::is_whitespace) {
                let target = rest.trim_start();
                if let Some(tok) = target.split_whitespace().next() {
                    scopes.push(Scope::Namespace(tok.split('.').map(str::to_string).collect()));
                    continue;
                }
            }
        }
        if line == "mutual"
            || line
                .strip_prefix("mutual")
                .is_some_and(|r| r.as_bytes().first().is_none_or(|b| !is_ident_word_byte(*b)))
        {
            scopes.push(Scope::Section);
            continue;
        }
        // Check `^end(?:\s+(\S+))?\s*$`
        if line == "end"
            || line.strip_prefix("end").is_some_and(|r| {
                r.starts_with(char::is_whitespace) && r.split_whitespace().count() <= 1
            })
        {
            scopes.pop();
            continue;
        }
        let mut s = skip_attrs(line);
        // Check section after optional modifiers
        let mut sec_s = s;
        loop {
            let mut matched = false;
            for &m in SECTION_MODIFIERS {
                if let Some(rest) = sec_s.strip_prefix(m) {
                    if rest.starts_with(char::is_whitespace) {
                        sec_s = rest.trim_start();
                        matched = true;
                        break;
                    }
                }
            }
            if !matched {
                break;
            }
        }
        if sec_s == "section"
            || sec_s
                .strip_prefix("section")
                .is_some_and(|r| r.as_bytes().first().is_none_or(|b| !is_ident_word_byte(*b)))
        {
            scopes.push(Scope::Section);
            continue;
        }
        // Check declaration modifiers + keyword
        loop {
            let mut matched = false;
            for &m in DECL_MODIFIERS {
                if let Some(rest) = s.strip_prefix(m) {
                    if rest.starts_with(char::is_whitespace) {
                        s = rest.trim_start();
                        matched = true;
                        break;
                    }
                }
            }
            if !matched {
                break;
            }
        }
        for &kw in DECL_KEYWORDS {
            if let Some(rest) = s.strip_prefix(kw) {
                if rest.starts_with(char::is_whitespace) {
                    let after = rest.trim_start();
                    let end = after.find(is_decl_name_stop).unwrap_or(after.len());
                    if end > 0 {
                        let name = &after[..end];
                        if let Some(stripped_root) = name.strip_prefix("_root_.") {
                            names.push(stripped_root.to_string());
                        } else {
                            let mut full = String::new();
                            for sc in &scopes {
                                if let Scope::Namespace(parts) = sc {
                                    for part in parts {
                                        full.push_str(part);
                                        full.push('.');
                                    }
                                }
                            }
                            full.push_str(name);
                            names.push(full);
                        }
                    }
                    break;
                }
            }
        }
    }
    names
}

fn collect_lean_files(
    dir: &Path,
    exclude_prefix: Option<&Path>,
    out: &mut Vec<std::path::PathBuf>,
) {
    let Ok(entries) = fs::read_dir(dir) else { return };
    for entry in entries.flatten() {
        let path = entry.path();
        let name = entry.file_name();
        let Some(name_str) = name.to_str() else { continue };
        if name_str == ".lake" || name_str == "Generated" {
            continue;
        }
        if let Some(ex) = exclude_prefix {
            if path.starts_with(ex) {
                continue;
            }
        }
        let Ok(ty) = entry.file_type() else { continue };
        if ty.is_dir() {
            collect_lean_files(&path, exclude_prefix, out);
        } else if name_str.ends_with(".lean") {
            out.push(path);
        }
    }
}

/// Map each wanted declaration name to the module(s) whose source declares it, in deterministic
/// sorted-path order across `roots` (matching `tools/check_awards.py::resolve_modules`).
pub fn resolve_decl_modules(
    lean_dir: &Path,
    roots: &[String],
    exclude_prefix: Option<&Path>,
    wanted: &FxHashSet<String>,
) -> Result<Vec<(String, Vec<String>)>, String> {
    if wanted.is_empty() {
        return Ok(Vec::new());
    }
    let shorts: FxHashSet<&str> = wanted
        .iter()
        .map(|n| n.rsplit('.').next().unwrap_or(n.as_str()))
        .collect();
    let mut all_paths: Vec<std::path::PathBuf> = Vec::new();
    for sub in roots {
        let root = lean_dir.join(sub);
        if !root.is_dir() {
            continue;
        }
        let start = all_paths.len();
        collect_lean_files(&root, exclude_prefix, &mut all_paths);
        all_paths[start..].sort();
    }
    let module_of = |path: &Path| -> String {
        let rel = path.strip_prefix(lean_dir).unwrap_or(path);
        let rel_no_ext = rel.with_extension("");
        let mut parts: Vec<&str> = rel_no_ext
            .components()
            .filter_map(|c| c.as_os_str().to_str())
            .collect();
        if matches!(parts.first().copied(), Some("Vaught" | "HilbertSmith")) {
            parts.remove(0);
        }
        parts.join(".")
    };
    let per_file: Vec<Vec<(String, String)>> =
        crate::par::map_indexed(&all_paths, 0, 16, |path| {
            let Ok(bytes) = fs::read(path) else {
                return Vec::new();
            };
            let text = String::from_utf8_lossy(&bytes);
            if !quick_has_wanted_short(&text, &shorts) {
                return Vec::new();
            }
            let module = module_of(path);
            let mut hits = Vec::new();
            for name in declared_names_for_awards(&text) {
                if wanted.contains(&name) {
                    hits.push((name, module.clone()));
                }
            }
            hits
        });
    let mut found: FxHashMap<String, Vec<String>> = FxHashMap::default();
    for hits in per_file {
        for (name, module) in hits {
            found.entry(name).or_default().push(module);
        }
    }
    Ok(found.into_iter().collect())
}

/// Read, BLAKE3-hash, and parse all Lean files in parallel (fork-safe scoped threads).
pub fn parse_files_parallel(jobs: &[FileJob]) -> Result<Vec<ParsedModule>, String> {
    crate::par::try_map_indexed(jobs, 0, 16, |job| {
        let data = fs::read(&job.file_path)
            .map_err(|e| format!("{}: {e}", job.file_path))?;
        let sha = blake3_tagged_hex(&data);
        let text = String::from_utf8(data)
            .map_err(|e| format!("{}: invalid UTF-8: {e}", job.file_path))?;
        parse_module(
            &text,
            &job.name,
            &job.repo_rel,
            job.endpoints.as_deref(),
            sha,
        )
    })
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn sha256_known_vectors() {
        assert_eq!(
            sha256_hex(b""),
            "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
        );
        assert_eq!(
            sha256_hex(b"abc"),
            "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad"
        );
    }

    #[test]
    fn blake3_tagged_known_vector() {
        assert_eq!(
            blake3_tagged_hex(b""),
            "b3:af1349b9f5f9a1a6a0404dea36dcc9499bcb25c9adc112b7cc9a93cae41f3262"
        );
    }

    #[test]
    fn parses_basic_module() {
        let src = "/-!\n# Demo\nSummary.\n-/\nimport Mathlib\nnamespace Foo\n/-- Doc -/\ntheorem bar (x : Nat) : x = x := by\n  rfl\nend Foo\n";
        let m = parse_module(src, "TopologyByExample.Demo", "lean/Demo.lean", None, String::new()).unwrap();
        assert_eq!(m.imports, vec!["Mathlib"]);
        assert_eq!(m.items.len(), 2);
        match &m.items[1] {
            ParsedItem::Decl(d) => {
                assert_eq!(d.kind, "theorem");
                assert_eq!(d.name.as_deref(), Some("Foo.bar"));
                assert_eq!(d.anchor, "Foo.bar");
                assert_eq!(d.doc.as_deref(), Some("Doc"));
                assert_eq!(d.statement, "theorem bar (x : Nat) : x = x\n");
                assert_eq!(d.proof.as_deref(), Some(":= by\n  rfl\n"));
            }
            other => panic!("unexpected: {other:?}"),
        }
    }
}
