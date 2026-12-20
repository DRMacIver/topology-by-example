//! The content files a Markdown body links to: the fast path of `Renderer.content_links`
//! (`src/topology_by_example/site/render.py`), which is the reference.
//!
//! The reference takes the targets of the inline links of a text whose mathematics is cut out,
//! with a regular expression, where the text has no reference link, no escaped bracket and no
//! code (it then needs no parse), and makes each relative to the content root. This module does
//! the same on such a text and gives nothing for any other, which the reference then reads.

/// The targets of the inline links of `text` (its mathematics cut out), in order, as the
/// reference's `_INLINE_LINK_RE` finds them; `None` where the reference does not take them with
/// that expression alone (a reference link, an escaped bracket, an indented line) or removes
/// code first (any backquote, a fence of tildes). `is_space` is Python's `str.isspace`.
pub fn inline_links(text: &str, is_space: fn(char) -> bool) -> Option<Vec<&str>> {
    if text.contains("]:") || text.contains("\\[") || text.contains("\\]") {
        return None;
    }
    if text.contains('`') || text.contains("~~~") {
        return None;
    }
    if text.starts_with("    ") || text.starts_with('\t') || text.contains("\n    ") || text.contains("\n\t") {
        return None;
    }
    let b = text.as_bytes();
    let mut out = Vec::new();
    let mut i = 0;
    while i < b.len() {
        if b[i] != b'[' {
            i += 1;
            continue;
        }
        match link_at(text, i, is_space) {
            Some((target, end)) => {
                out.push(target);
                i = end;
            }
            None => i += 1,
        }
    }
    Some(out)
}

/// The white space at `i`, skipped.
fn skip_space(text: &str, mut i: usize, is_space: fn(char) -> bool) -> usize {
    while let Some(c) = text[i..].chars().next() {
        if !is_space(c) {
            break;
        }
        i += c.len_utf8();
    }
    i
}

/// The link whose text opens at the bracket at `start`: its target and where it ends.
///
/// `\[(?:[^\[\]]|\[[^\[\]]*\])*\]\(\s*(?:<([^>\n]+)>|([^)\s]+))(?:\s+(?:"[^"]*"|'[^']*'))?\s*\)`:
/// no part of it has a second way to match that another part could then accept, except the
/// target in angle brackets (read as a bare target if what follows it does not close the link)
/// and the title (left out if what follows it does not).
fn link_at(text: &str, start: usize, is_space: fn(char) -> bool) -> Option<(&str, usize)> {
    let b = text.as_bytes();
    let mut i = start + 1;
    // the text: characters that are no brackets, and pairs of brackets with none inside
    loop {
        match *b.get(i)? {
            b']' => break,
            b'[' => {
                let close = i + 1 + b[i + 1..].iter().position(|&c| c == b'[' || c == b']')?;
                if b[close] != b']' {
                    return None;
                }
                i = close + 1;
            }
            _ => i += 1,
        }
    }
    if b.get(i + 1) != Some(&b'(') {
        return None;
    }
    let at = skip_space(text, i + 2, is_space);
    // what follows a target: a title, if the link closes after it, and the closing bracket
    let close = |after: usize| -> Option<usize> {
        let spaced = skip_space(text, after, is_space);
        if spaced > after {
            if let Some(&q) = b.get(spaced).filter(|&&q| q == b'"' || q == b'\'') {
                if let Some(n) = b[spaced + 1..].iter().position(|&c| c == q) {
                    let end = skip_space(text, spaced + 1 + n + 1, is_space);
                    if b.get(end) == Some(&b')') {
                        return Some(end + 1);
                    }
                }
            }
        }
        (b.get(spaced) == Some(&b')')).then_some(spaced + 1)
    };
    if b.get(at) == Some(&b'<') {
        if let Some(n) = b[at + 1..].iter().position(|&c| c == b'>' || c == b'\n') {
            if n > 0 && b[at + 1 + n] == b'>' {
                if let Some(end) = close(at + 1 + n + 1) {
                    return Some((&text[at + 1..at + 1 + n], end));
                }
            }
        }
    }
    let mut end = at;
    while let Some(c) = text[end..].chars().next() {
        if c == ')' || is_space(c) {
            break;
        }
        end += c.len_utf8();
    }
    if end == at {
        return None;
    }
    close(end).map(|done| (&text[at..end], done))
}

/// Whether a link's target is no file of the site: it has a scheme (`^[a-z][a-z0-9+.-]*:`),
/// names a host or is a fragment of its own page.
pub fn is_external(href: &str) -> bool {
    if href.starts_with("//") || href.starts_with('#') {
        return true;
    }
    let b = href.as_bytes();
    if !b.first().is_some_and(|c| c.is_ascii_lowercase()) {
        return false;
    }
    let n = b.iter().position(|&c| !(c.is_ascii_lowercase() || c.is_ascii_digit() || matches!(c, b'+' | b'.' | b'-')));
    n.is_some_and(|n| b[n] == b':')
}

/// Python's `posixpath.normpath`.
pub fn normpath(path: &str) -> String {
    if path.is_empty() {
        return ".".into();
    }
    let slashes = if !path.starts_with('/') {
        0
    } else if path.starts_with("//") && !path.starts_with("///") {
        2
    } else {
        1
    };
    let mut parts: Vec<&str> = Vec::new();
    for part in path.split('/') {
        if part.is_empty() || part == "." {
            continue;
        }
        if part != ".." || (slashes == 0 && parts.is_empty()) || parts.last() == Some(&"..") {
            parts.push(part);
        } else if !parts.is_empty() {
            parts.pop();
        }
    }
    let joined = parts.join("/");
    let out = format!("{}{}", &"//"[..slashes], joined);
    if out.is_empty() {
        ".".into()
    } else {
        out
    }
}

/// A link's target relative to the content root `root` (normalised, absolute), from a file in
/// the directory `base` (absolute): `None` for one outside the root.
pub fn relative(href: &str, base: &str, root: &str) -> Option<String> {
    let path = href.split('#').next().unwrap_or("");
    let mut target = if path.starts_with('/') { normpath(path) } else { normpath(&format!("{base}/{path}")) };
    if target.starts_with("//") {
        target = format!("/{}", target.trim_start_matches('/'));
    }
    if target == root {
        return Some(".".into());
    }
    let inside = format!("{}/", root.trim_end_matches('/'));
    target.strip_prefix(&inside).map(str::to_string)
}

/// `Renderer.content_links` of a text whose mathematics is cut out: the content files it links
/// to, relative to the root, in order and each once; `None` where the reference is to read it.
pub fn content_links(text: &str, base: &str, root: &str, is_space: fn(char) -> bool) -> Option<Vec<String>> {
    let mut out: Vec<String> = Vec::new();
    for href in inline_links(text, is_space)? {
        if is_external(href) {
            continue;
        }
        if let Some(rel) = relative(href, base, root) {
            if !out.contains(&rel) {
                out.push(rel);
            }
        }
    }
    Some(out)
}

#[cfg(test)]
mod tests {
    use super::*;

    fn space(c: char) -> bool {
        c.is_whitespace()
    }

    #[test]
    fn links_are_found_in_order() {
        let text = "See [a](../x/a.md), ![b [c] d]( <b c.md> \"t\" ) and [e](e.md#f 't')[g](h.md";
        assert_eq!(inline_links(text, space), Some(vec!["../x/a.md", "b c.md", "e.md#f"]));
        // an angle-bracket target that does not close the link is a bare one
        assert_eq!(inline_links("[a](<b>c)", space), Some(vec!["<b>c"]));
        assert_eq!(inline_links("[a](<b c)", space), Some(vec![]));
        // a title that does not close the link: no link
        assert_eq!(inline_links("[a](b \"t\" x)", space), Some(vec![]));
        assert_eq!(inline_links("[a [b [c]]](d)", space), Some(vec![]));
        assert_eq!(inline_links("[a [b] c](d)", space), Some(vec!["d"]));
        assert_eq!(inline_links("[a]()", space), Some(vec![]));
    }

    #[test]
    fn other_texts_are_left() {
        for text in ["[a]: b", "\\[a](b)", "    code", "x\n\tcode", "`[a](b)`", "~~~\n[a](b)\n~~~"] {
            assert_eq!(inline_links(text, space), None, "{text}");
        }
    }

    #[test]
    fn paths_are_normalised_as_posixpath_does() {
        for (path, want) in [
            ("", "."),
            ("/", "/"),
            ("//", "//"),
            ("///a", "/a"),
            ("//a/./b/../c/", "//a/c"),
            ("a/../..", ".."),
            ("/../a", "/a"),
            ("../../a/..", "../.."),
            ("a/b/../../", "."),
        ] {
            assert_eq!(normpath(path), want, "{path}");
        }
    }

    #[test]
    fn targets_are_relative_to_the_root() {
        let (base, root) = ("/r/content/spaces/x", "/r/content");
        assert_eq!(relative("../../theorems/t.md#f", base, root).as_deref(), Some("theorems/t.md"));
        assert_eq!(relative("../..", base, root).as_deref(), Some("."));
        assert_eq!(relative("../../../lean/A.lean", base, root), None);
        assert_eq!(relative("/r/content/a.md", base, root).as_deref(), Some("a.md"));
        assert!(is_external("https://x") && is_external("mailto:a") && is_external("#a") && is_external("//h/x"));
        assert!(!is_external("a.md") && !is_external("A:b") && !is_external("a/b:c"));
        assert_eq!(
            content_links("[a](a.md) [b](https://x) [c](a.md#x) [d](../y/d.md)", base, root, space),
            Some(vec!["spaces/x/a.md".to_string(), "spaces/y/d.md".to_string()])
        );
    }
}
