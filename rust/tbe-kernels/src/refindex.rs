//! Parallel file scanner for `tools/reference_index.py::check_index`.
//!
//! For each file in the tracked reference index:
//! - lowercases its UTF-8 text (lossy, matching Python `errors="replace"`),
//! - replaces every longest matching known source id with `" "` (matching
//!   `longest_literal_pattern(known).sub(" ", text)`),
//! - checks whether any local file name / distinctive stem leaks into the raw text
//!   (if it has a file extension) or the stripped text (otherwise),
//! - optionally checks the 5 telltale patterns (`\.pdf\b`, `\.djvu?\b`, `\.epub\b`,
//!   `anna.s archive`, `\b[0-9a-f]{32}\b`) on the stripped text.

use crate::par::try_map_indexed;
use std::fs;

struct TrieNode {
    /// Byte transitions (sorted by byte for binary search, or small linear scan).
    children: Vec<(u8, usize)>,
    is_end: bool,
}

struct LiteralTrie {
    nodes: Vec<TrieNode>,
    first_byte: [bool; 256],
}

impl LiteralTrie {
    fn build(literals: &[String]) -> Self {
        let mut nodes = vec![TrieNode {
            children: Vec::new(),
            is_end: false,
        }];
        let mut first_byte = [false; 256];
        for lit in literals {
            let bytes = lit.as_bytes();
            if bytes.is_empty() {
                continue;
            }
            first_byte[bytes[0] as usize] = true;
            let mut cur = 0usize;
            for &b in bytes {
                let next = match nodes[cur].children.iter().find(|&&(c, _)| c == b) {
                    Some(&(_, idx)) => idx,
                    None => {
                        let idx = nodes.len();
                        nodes[cur].children.push((b, idx));
                        nodes.push(TrieNode {
                            children: Vec::new(),
                            is_end: false,
                        });
                        idx
                    }
                };
                cur = next;
            }
            nodes[cur].is_end = true;
        }
        Self { nodes, first_byte }
    }

    /// Replace every non-overlapping longest match (left-to-right) with a single space `" "`.
    fn strip(&self, text: &str) -> String {
        let bytes = text.as_bytes();
        let n = bytes.len();
        let mut out: Vec<u8> = Vec::with_capacity(n);
        let mut i = 0usize;
        while i < n {
            if self.first_byte[bytes[i] as usize] {
                let mut cur = 0usize;
                let mut j = i;
                let mut best_end: Option<usize> = None;
                while j < n {
                    let b = bytes[j];
                    let mut found = None;
                    for &(c, idx) in &self.nodes[cur].children {
                        if c == b {
                            found = Some(idx);
                            break;
                        }
                    }
                    let Some(next) = found else {
                        break;
                    };
                    cur = next;
                    j += 1;
                    if self.nodes[cur].is_end {
                        best_end = Some(j);
                    }
                }
                if let Some(end) = best_end {
                    out.push(b' ');
                    i = end;
                    continue;
                }
            }
            out.push(bytes[i]);
            i += 1;
        }
        // SAFETY: `text` is valid UTF-8 and every matched literal is valid UTF-8 (char-boundary
        // aligned), replaced with ASCII space `b' '`.
        String::from_utf8(out).expect("valid utf8 after stripping")
    }
}

#[inline]
fn is_word_byte(b: u8) -> bool {
    b.is_ascii_alphanumeric() || b == b'_'
}

#[inline]
fn is_word_boundary_after(bytes: &[u8], pos: usize) -> bool {
    if pos >= bytes.len() {
        return true;
    }
    let b = bytes[pos];
    if b < 128 {
        !is_word_byte(b)
    } else {
        // Check unicode alphanumeric on non-ASCII char boundary
        let s = std::str::from_utf8(&bytes[pos..]).unwrap_or("");
        s.chars().next().is_none_or(|c| !c.is_alphanumeric() && c != '_')
    }
}

#[inline]
fn is_word_boundary_before(bytes: &[u8], pos: usize) -> bool {
    if pos == 0 {
        return true;
    }
    let b = bytes[pos - 1];
    if b < 128 {
        !is_word_byte(b)
    } else {
        let s = std::str::from_utf8(&bytes[..pos]).unwrap_or("");
        s.chars().next_back().is_none_or(|c| !c.is_alphanumeric() && c != '_')
    }
}

/// Check the 5 telltale patterns on already-lowercased text, returning matched pattern strings
/// (matching Python `TELLTALES` order).
fn find_telltales(text: &str) -> Vec<&'static str> {
    let mut hits = Vec::new();
    let bytes = text.as_bytes();
    let n = bytes.len();

    // 1. `\.pdf\b`
    if let Some(pos) = find_dot_ext(bytes, b".pdf") {
        let _ = pos;
        hits.push(r"\.pdf\b");
    }
    // 2. `\.djvu?\b`
    if find_dot_ext(bytes, b".djvu").is_some() || find_dot_ext(bytes, b".djv").is_some() {
        hits.push(r"\.djvu?\b");
    }
    // 3. `\.epub\b`
    if find_dot_ext(bytes, b".epub").is_some() {
        hits.push(r"\.epub\b");
    }
    // 4. `anna.s archive` (`.` matches any non-newline char in Python regex without DOTALL)
    {
        let mut i = 0;
        let mut matched = false;
        while i + 14 <= n {
            if let Some(rel) = find_bytes(&bytes[i..], b"anna") {
                let start = i + rel;
                let after = start + 4;
                if after < n {
                    // Decode one char after "anna"
                    if let Ok(rest) = std::str::from_utf8(&bytes[after..]) {
                        if let Some(ch) = rest.chars().next() {
                            if ch != '\n' {
                                let next = after + ch.len_utf8();
                                if bytes[next..].starts_with(b"s archive") {
                                    matched = true;
                                    break;
                                }
                            }
                        }
                    }
                }
                i = start + 1;
            } else {
                break;
            }
        }
        if matched {
            hits.push("anna.s archive");
        }
    }
    // 5. `\b[0-9a-f]{32}\b`
    {
        let mut i = 0;
        let mut matched = false;
        while i + 32 <= n {
            if bytes[i].is_ascii_hexdigit() && !bytes[i].is_ascii_uppercase() {
                let start = i;
                while i < n && (bytes[i].is_ascii_digit() || (b'a'..=b'f').contains(&bytes[i])) {
                    i += 1;
                }
                if i - start == 32
                    && is_word_boundary_before(bytes, start)
                    && is_word_boundary_after(bytes, i)
                {
                    matched = true;
                    break;
                }
            } else {
                i += 1;
            }
        }
        if matched {
            hits.push(r"\b[0-9a-f]{32}\b");
        }
    }
    hits
}

fn find_bytes(haystack: &[u8], needle: &[u8]) -> Option<usize> {
    if needle.is_empty() {
        return Some(0);
    }
    if needle.len() > haystack.len() {
        return None;
    }
    let first = needle[0];
    let limit = haystack.len() - needle.len();
    let mut i = 0;
    while i <= limit {
        if haystack[i] == first && &haystack[i..i + needle.len()] == needle {
            return Some(i);
        }
        i += 1;
    }
    None
}

fn find_dot_ext(bytes: &[u8], ext: &[u8]) -> Option<usize> {
    let mut i = 0;
    while i + ext.len() <= bytes.len() {
        if let Some(rel) = find_bytes(&bytes[i..], ext) {
            let pos = i + rel;
            if is_word_boundary_after(bytes, pos + ext.len()) {
                return Some(pos);
            }
            i = pos + 1;
        } else {
            break;
        }
    }
    None
}

fn has_file_extension(name: &str) -> bool {
    const EXTS: &[&str] = &[
        ".pdf", ".epub", ".djvu", ".djv", ".txt", ".zip", ".ps", ".mobi", ".html", ".htm", ".tex",
        ".gz",
    ];
    EXTS.iter().any(|ext| name.ends_with(ext))
}

/// Scan files in parallel for leaked local names and telltale patterns.
/// Returns for each file `(file_index, leaked_name_count, matched_telltales)` (only when non-empty).
pub fn scan_reference_index_files(
    paths: &[String],
    known_ids: &[String],
    names: &[String],
    check_telltales: &[bool],
) -> Result<Vec<(usize, usize, Vec<String>)>, String> {
    let trie = if known_ids.is_empty() {
        None
    } else {
        Some(LiteralTrie::build(known_ids))
    };
    let name_specs: Vec<(&str, bool)> = names
        .iter()
        .map(|s| (s.as_str(), has_file_extension(s)))
        .collect();

    let jobs: Vec<usize> = (0..paths.len()).collect();
    let results = try_map_indexed(&jobs, 0, 8, |&idx| -> Result<Option<(usize, usize, Vec<String>)>, String> {
        let raw_bytes = fs::read(&paths[idx]).map_err(|e| format!("{}: {e}", paths[idx]))?;
        let text = String::from_utf8_lossy(&raw_bytes).to_lowercase();
        let stripped = match &trie {
            Some(t) => t.strip(&text),
            None => text.clone(),
        };
        let mut leaks = 0usize;
        for &(name, check_raw) in &name_specs {
            let hay = if check_raw { &text } else { &stripped };
            if hay.contains(name) {
                leaks += 1;
            }
        }
        let telltales = if check_telltales[idx] {
            find_telltales(&stripped)
                .into_iter()
                .map(|s| s.to_string())
                .collect()
        } else {
            Vec::new()
        };
        if leaks > 0 || !telltales.is_empty() {
            Ok(Some((idx, leaks, telltales)))
        } else {
            Ok(None)
        }
    })?;
    Ok(results.into_iter().flatten().collect())
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn trie_strips_longest_match_and_telltales_detect() {
        let trie = LiteralTrie::build(&[
            "engelking-1989".to_string(),
            "engelking-1989-general-topology".to_string(),
        ]);
        assert_eq!(
            trie.strip("see engelking-1989-general-topology and engelking-1989."),
            "see   and  ."
        );
        assert_eq!(find_telltales("foo.pdf bar"), vec![r"\.pdf\b"]);
        assert_eq!(find_telltales("foo.pdfs bar"), Vec::<&str>::new());
        assert_eq!(find_telltales("anna's archive"), vec!["anna.s archive"]);
        assert_eq!(
            find_telltales("md5 0123456789abcdef0123456789abcdef!"),
            vec![r"\b[0-9a-f]{32}\b"]
        );
        assert_eq!(
            find_telltales("0123456789abcdef0123456789abcdef0"),
            Vec::<&str>::new()
        );
    }
}
