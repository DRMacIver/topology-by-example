//! The visible text of a built page's main content, and the Lean identifiers in it: the check that
//! reader-facing pages name no Lean declaration (`tests/test_site_data.py`), over every page.

use rustc_hash::FxHashSet;

const MAIN: &str = "<main id=\"main\" tabindex=\"-1\">";

/// What a page shows that a reader-facing page should not.
#[derive(Debug, Default, PartialEq)]
pub struct Findings {
    /// a `<code>` element after the start of the main content
    pub code: bool,
    /// the text around a namespace of the library or a Lean-only symbol
    pub rule: Option<String>,
    /// the words of the text that are among the names, sorted
    pub names: Vec<String>,
}

/// Remove every `open ... close` (the shortest; an `open` without a `close` stays).
fn cut(text: &str, open: &str, close: &str) -> String {
    let mut out = String::with_capacity(text.len());
    let mut rest = text;
    while let Some(i) = rest.find(open) {
        match rest[i + open.len()..].find(close) {
            Some(j) => {
                out.push_str(&rest[..i]);
                rest = &rest[i + open.len() + j + close.len()..];
            }
            None => break,
        }
    }
    out.push_str(rest);
    out
}

/// A character reference at the start of `s` (which starts with `&`): the character and the
/// length of the reference. The numeric ones and the few named ones the generator writes.
fn entity(s: &str) -> Option<(char, usize)> {
    for (name, ch) in [("&amp;", '&'), ("&lt;", '<'), ("&gt;", '>'), ("&quot;", '"'), ("&#x27;", '\''),
                       ("&apos;", '\''), ("&nbsp;", '\u{a0}')] {
        if s.starts_with(name) {
            return Some((ch, name.len()));
        }
    }
    let body = s.strip_prefix("&#")?;
    let end = body.find(';')?;
    let digits = &body[..end];
    let code = match digits.strip_prefix(['x', 'X']) {
        Some(hex) => u32::from_str_radix(hex, 16).ok()?,
        None => digits.parse().ok()?,
    };
    Some((char::from_u32(code)?, 2 + end + 1))
}

/// The visible text of the page's main content, without its scripts and its References
/// sections: tags become spaces and character references their characters. None for a page
/// without the main element.
pub fn reader_text(html: &str) -> Option<String> {
    let after = &html[html.find(MAIN)? + MAIN.len()..];
    let main = &after[..after.find("</main>").unwrap_or(after.len())];
    let main = cut(main, "<script", "</script>");
    let main = cut(&main, "<noscript>", "</noscript>");
    let main = cut(&main, "<section class=\"references\"", "</section>");
    let main = cut(&main, "<div class=\"proof-refs\">", "</div>");
    let mut out = String::with_capacity(main.len());
    let mut rest = main.as_str();
    while let Some(i) = rest.find(['<', '&']) {
        out.push_str(&rest[..i]);
        rest = &rest[i..];
        if rest.starts_with('<') {
            // a tag: `<`, at least one character that is not `>`, then `>`
            match rest[1..].find('>') {
                Some(j) if j > 0 => {
                    out.push(' ');
                    rest = &rest[j + 2..];
                }
                _ => {
                    out.push('<');
                    rest = &rest[1..];
                }
            }
        } else if let Some((ch, n)) = entity(rest) {
            out.push(ch);
            rest = &rest[n..];
        } else {
            out.push('&');
            rest = &rest[1..];
        }
    }
    out.push_str(rest);
    Some(out)
}

fn word_char(c: char) -> bool {
    c.is_alphanumeric() || matches!(c, '_' | '.' | '\'' | '«' | '»')
}

fn context(text: &str, start: usize, end: usize) -> String {
    let mut a = start.saturating_sub(60);
    while !text.is_char_boundary(a) {
        a -= 1;
    }
    let mut b = (end + 60).min(text.len());
    while !text.is_char_boundary(b) {
        b += 1;
    }
    text[a..b].to_string()
}

/// A namespace of the library at the start of a word (`TopologyByExample.`, `Counterexamples.X`)
/// or the Lean-only symbol `×ₗ`.
fn rule(text: &str) -> Option<String> {
    for (needle, upper_next) in [("TopologyByExample.", false), ("Counterexamples.", true)] {
        let mut from = 0;
        while let Some(i) = text[from..].find(needle) {
            let (at, end) = (from + i, from + i + needle.len());
            let boundary = text[..at].chars().next_back().is_none_or(|c| !(c.is_alphanumeric() || c == '_'));
            let next = !upper_next || text[end..].chars().next().is_some_and(|c| c.is_ascii_uppercase());
            if boundary && next {
                return Some(context(text, at, end));
            }
            from = end;
        }
    }
    text.find("×ₗ").map(|i| context(text, i, i + "×ₗ".len()))
}

/// What the page shows of Lean: None for a page without the main element.
pub fn findings(html: &str, names: &FxHashSet<String>) -> Option<Findings> {
    let text = reader_text(html)?;
    let after = &html[html.find(MAIN)? + MAIN.len()..];
    let mut found: Vec<String> = text
        .split(|c| !word_char(c))
        .map(|w| w.trim_matches('.'))
        .filter(|w| !w.is_empty() && names.contains(*w))
        .map(str::to_string)
        .collect();
    found.sort();
    found.dedup();
    Some(Findings { code: after.contains("<code>"), rule: rule(&text), names: found })
}

/// [`findings`] of each file, read in parallel (fork-safe scoped threads); an error names the file that cannot be read.
pub fn findings_of_files(paths: &[String], names: &FxHashSet<String>) -> Result<Vec<Option<Findings>>, String> {
    crate::par::try_map_indexed(paths, 0, 16, |p| {
        let html = std::fs::read_to_string(p).map_err(|e| format!("{p}: {e}"))?;
        Ok(findings(&html, names))
    })
}

/// Extract `href="#p-([a-z0-9-]+)"` entries from the first `<ul class="facts-list">...</ul>`.
pub fn facts_listed(html: &str) -> Vec<String> {
    const OPEN: &str = "<ul class=\"facts-list\">";
    const CLOSE: &str = "</ul>";
    const HREF: &str = "href=\"#p-";
    let Some(start) = html.find(OPEN) else { return Vec::new() };
    let after = &html[start + OPEN.len()..];
    let Some(end) = after.find(CLOSE) else { return Vec::new() };
    let mut block = &after[..end];
    let mut out = Vec::new();
    while let Some(i) = block.find(HREF) {
        let rest = &block[i + HREF.len()..];
        let len = rest
            .bytes()
            .take_while(|&b| b.is_ascii_lowercase() || b.is_ascii_digit() || b == b'-')
            .count();
        if len > 0 && rest.as_bytes().get(len) == Some(&b'"') {
            out.push(rest[..len].to_string());
        }
        block = &rest[len..];
    }
    out
}

/// Parallel [`facts_listed`] over a slice of file paths.
pub fn facts_listed_of_files(paths: &[String]) -> Result<Vec<Vec<String>>, String> {
    crate::par::try_map_indexed(paths, 0, 16, |p| {
        let html = std::fs::read_to_string(p).map_err(|e| format!("{p}: {e}"))?;
        Ok(facts_listed(&html))
    })
}

/// Strip HTML tags (replacing with empty string, matching `re.sub(r"<[^>]+>", "", s)`) and unescape
/// basic HTML character references.
fn strip_tags_unescape(s: &str) -> String {
    let mut out = String::with_capacity(s.len());
    let mut rest = s;
    while let Some(i) = rest.find(['<', '&']) {
        out.push_str(&rest[..i]);
        rest = &rest[i..];
        if rest.starts_with('<') {
            match rest[1..].find('>') {
                Some(j) if j > 0 => rest = &rest[j + 2..],
                _ => {
                    out.push('<');
                    rest = &rest[1..];
                }
            }
        } else if let Some((ch, len)) = entity(rest) {
            out.push(ch);
            rest = &rest[len..];
        } else {
            out.push('&');
            rest = &rest[1..];
        }
    }
    out.push_str(rest);
    out
}

/// Reference section items and (optionally) per-section `proof-refs` counts for a built page.
pub fn references_inspect(
    html: &str,
    check_sections: &[String],
) -> (Option<Vec<String>>, Vec<Option<usize>>) {
    const REFS_OPEN: &str = "<section class=\"references\" aria-labelledby=\"refs-h\">";
    let items = if let Some(start) = html.find(REFS_OPEN) {
        let after = &html[start + REFS_OPEN.len()..];
        if let Some(end) = after.find("</section>") {
            let mut body = &after[..end];
            let mut list = Vec::new();
            while let Some(li_start) = body.find("<li>") {
                let inner = &body[li_start + 4..];
                let Some(li_end) = inner.find("</li>") else { break };
                list.push(strip_tags_unescape(&inner[..li_end]));
                body = &inner[li_end + 5..];
            }
            Some(list)
        } else {
            None
        }
    } else {
        None
    };

    let counts = if check_sections.is_empty() {
        Vec::new()
    } else {
        check_sections
            .iter()
            .map(|opening| {
                let start = html.find(opening.as_str())?;
                let after = &html[start + opening.len()..];
                let end = after.find("</section>")?;
                let sec = &html[start..start + opening.len() + end + "</section>".len()];
                Some(sec.matches("<div class=\"proof-refs\">").count())
            })
            .collect()
    };
    (items, counts)
}

/// Parallel [`references_inspect`] over `(path, section_openings)` pairs.
pub fn references_of_files(
    jobs: &[(String, Vec<String>)],
) -> Result<Vec<(Option<Vec<String>>, Vec<Option<usize>>)>, String> {
    crate::par::try_map_indexed(jobs, 0, 16, |(p, openings)| {
        let html = std::fs::read_to_string(p).map_err(|e| format!("{p}: {e}"))?;
        Ok(references_inspect(&html, openings))
    })
}

#[cfg(test)]
mod tests {
    use super::*;

    fn page(main: &str) -> String {
        format!("<html><body><nav><code>x</code> Foo.bar</nav>{MAIN}{main}</main><footer>Foo.bar</footer></body></html>")
    }

    #[test]
    fn text_and_names() {
        let names: FxHashSet<String> = ["Foo.bar", "isOpen"].iter().map(|s| s.to_string()).collect();
        let html = page("<p>See Foo.bar. And <b>is</b>Open &amp; isOpen&#39;s x&lt;y</p><script>Foo.bar</script>\
                         <section class=\"references\" id=\"r\"><p>isOpen</p></section><div class=\"proof-refs\">Foo.bar</div>");
        assert_eq!(reader_text(&html).unwrap(), " See Foo.bar. And  is Open & isOpen's x<y ");
        let f = findings(&html, &names).unwrap();
        assert_eq!(f.names, vec!["Foo.bar".to_string()]);
        assert!(!f.code && f.rule.is_none());
        assert!(findings("<p>no main</p>", &names).is_none());
    }

    #[test]
    fn rules_and_code() {
        let names = FxHashSet::default();
        assert!(findings(&page("<code>a</code>"), &names).unwrap().code);
        assert!(findings(&page("in TopologyByExample.Foo"), &names).unwrap().rule.is_some());
        assert!(findings(&page("in XTopologyByExample.Foo"), &names).unwrap().rule.is_none());
        assert!(findings(&page("Counterexamples.Bar"), &names).unwrap().rule.is_some());
        assert!(findings(&page("Counterexamples. In"), &names).unwrap().rule.is_none());
        assert!(findings(&page("a ×ₗ b"), &names).unwrap().rule.is_some());
    }
}
