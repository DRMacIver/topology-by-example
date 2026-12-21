//! A subset of Python-Markdown (3.11), byte for byte: `markdown.Markdown(...).convert(text)` for
//! documents made of paragraphs, ATX headings and tight bulleted or numbered lists whose inline
//! content is text, code spans, emphasis that does not nest and (for [`convert_links`]) links.
//!
//! Anything outside that subset (loose or nested lists, nested emphasis, raw HTML, entities,
//! backslash escapes, tables, fenced or indented code, block quotes, rules, setext headings, line
//! breaks, unusual white space) makes [`convert`] return `None`, and the caller runs
//! Python-Markdown itself. The subset is checked conservatively: a document is refused whenever
//! one of those constructs could be present, never only when it certainly is.

/// Python's `str.isspace` for a character outside ASCII (a fixed list in every Python 3 since
/// Unicode 6.3).
fn non_ascii_space(c: char) -> bool {
    matches!(
        c,
        '\u{85}' | '\u{a0}' | '\u{1680}' | '\u{2000}'
            ..='\u{200a}' | '\u{2028}' | '\u{2029}' | '\u{202f}' | '\u{205f}' | '\u{3000}'
    )
}

/// Python-Markdown's `NormalizeWhitespace` (with the trailing blank lines it adds), or `None` for
/// text with white space this module does not handle.
fn normalise(src: &str) -> Option<String> {
    let b = src.as_bytes();
    let mut returns = false;
    for (i, &c) in b.iter().enumerate() {
        if c >= 0x80 {
            // (the white space outside ASCII starts with one of these bytes in UTF-8)
            if matches!(c, 0xc2 | 0xe1 | 0xe2 | 0xe3) && src[i..].chars().next().is_some_and(non_ascii_space) {
                return None;
            }
        } else if c < 0x20 && c != b'\n' {
            if c != b'\r' {
                if matches!(c, 0 | 2 | 3 | 0xb | 0xc | 0x1c..=0x1f | b'\t') {
                    return None;
                }
            } else {
                returns = true;
            }
        }
    }
    let mut s = if returns {
        src.replace("\r\n", "\n").replace('\r', "\n")
    } else {
        let mut s = String::with_capacity(src.len() + 2);
        s.push_str(src);
        s
    };
    s.push_str("\n\n");
    if !s.contains(" \n") {
        return Some(s); // no line of spaces
    }
    // `re.sub(r'(?<=\n) +\n', '\n', source)`: a line of spaces after the first becomes empty
    let mut out = String::with_capacity(s.len());
    let mut first = true;
    for line in s.split('\n') {
        if !first {
            out.push('\n');
        }
        if first || !line.bytes().all(|b| b == b' ') {
            out.push_str(line);
        }
        first = false;
    }
    Some(out)
}

/// A piece of inline content.
enum Inline<'a> {
    Text(&'a str),
    Code(&'a str),
    /// an emphasis tag
    Tag(&'static str),
    /// an inline link `[text](href)`: its text (text and code spans) and its target as written
    Link(Vec<Inline<'a>>, &'a str),
}

/// `BacktickInlineProcessor.find_code_spans`, on bytes (backticks are ASCII).
fn find_code_span(t: &[u8], begin: usize) -> (usize, Option<usize>) {
    let last = t.len();
    let mut start = begin;
    let mut max_ticks = 0;
    while start < last && t[start] == b'`' {
        max_ticks += 1;
        start += 1;
    }
    let mut longest = 0;
    let mut end = 0;
    let mut i = start;
    while i < last {
        let mut span = 0;
        while i < last && t[i] == b'`' {
            span += 1;
            i += 1;
        }
        if span == 0 {
            i += 1;
            continue;
        }
        if span == max_ticks {
            return (start, Some(i - span));
        }
        if span > longest {
            longest = span;
            end = i;
        }
    }
    if 0 < longest && longest < max_ticks {
        return (start - (max_ticks - longest), Some(end - longest));
    }
    // Python-Markdown resumes its search as many characters again past the run (it adds the
    // number of ticks to a position already past them)
    let mut resume = start;
    for _ in 0..max_ticks {
        if resume >= last {
            break;
        }
        resume += 1;
        while resume < last && (t[resume] & 0xC0) == 0x80 {
            resume += 1;
        }
    }
    (resume, None)
}

/// Text and code spans of `text` (`BacktickInlineProcessor`, which runs before every other
/// inline pattern).
fn split_code(text: &str) -> Vec<Inline<'_>> {
    let t = text.as_bytes();
    let mut out = Vec::new();
    let mut plain_from = 0;
    let mut i = 0;
    while i < t.len() {
        if t[i] == b'`' {
            let (start, end) = find_code_span(t, i);
            match end {
                Some(end) => {
                    out.push(Inline::Text(&text[plain_from..i]));
                    out.push(Inline::Code(&text[start..end]));
                    i = end + (start - i);
                    plain_from = i;
                }
                None => i = start,
            }
            continue;
        }
        i += 1;
    }
    out.push(Inline::Text(&text[plain_from..]));
    out
}

/// The characters of a link target this port models (no white space, brackets, quotes, angle
/// brackets, backslashes or `&`: Python-Markdown copies such a target as written).
fn href_byte(c: u8) -> bool {
    c.is_ascii_alphanumeric() || matches!(c, b'_' | b'.' | b'/' | b'#' | b':' | b'~' | b'%' | b'+' | b'=' | b',' | b'@' | b'-')
}

/// The inline links of `text`: (start of `[`, end of the text, end of the link), for a text whose
/// brackets outside code spans are all of pairs without nesting, each either `[text](target)`
/// with a plain target or not followed by `(` or `[` (literal: no reference is defined); `None`
/// for any other use of brackets.
fn find_links(text: &str) -> Option<Vec<(usize, usize, usize)>> {
    let t = text.as_bytes();
    // the bytes of code spans, delimiters included
    let mut code = vec![false; t.len()];
    let mut i = 0;
    while i < t.len() {
        if t[i] == b'`' {
            let (start, end) = find_code_span(t, i);
            if let Some(end) = end {
                let stop = end + (start - i);
                code[i..stop].fill(true);
                i = stop;
            } else {
                i = start;
            }
            continue;
        }
        i += 1;
    }
    let mut links = Vec::new();
    let mut i = 0;
    while i < t.len() {
        if code[i] {
            i += 1;
            continue;
        }
        match t[i] {
            b']' => return None,
            b'[' => {
                let mut j = i + 1;
                loop {
                    match t.get(j) {
                        None => return None,
                        Some(b'[') if !code[j] => return None,
                        Some(b']') if !code[j] => break,
                        _ => j += 1,
                    }
                }
                match t.get(j + 1) {
                    Some(b'[') => return None,
                    Some(b'(') => {
                        if j == i + 1 || (i > 0 && t[i - 1] == b'!') {
                            return None;
                        }
                        let mut k = j + 2;
                        while k < t.len() && href_byte(t[k]) {
                            k += 1;
                        }
                        if k == j + 2 || t.get(k) != Some(&b')') {
                            return None;
                        }
                        links.push((i, j, k + 1));
                        i = k + 1;
                    }
                    _ => i = j + 1,
                }
            }
            _ => i += 1,
        }
    }
    Some(links)
}

/// Splits inline text into text and code spans (and links, with `links`), or `None` if the text
/// outside code spans holds anything but plain text.
fn inlines(text: &str, links: bool) -> Option<Vec<Inline<'_>>> {
    // most paragraphs are plain text: nothing to split, to pair or to refuse
    if !text
        .bytes()
        .any(|c| matches!(c, b'`' | b'*' | b'_' | b'\\' | b'&' | b'<' | b']'))
        && !text.contains("  \n")
    {
        return Some(vec![Inline::Text(text)]);
    }
    let out = if links && text.contains("](") {
        // Code spans are found first, in the whole text; a link's brackets lie outside them, so
        // the pieces between and inside the links split into the same spans on their own.
        let mut out = Vec::new();
        let mut from = 0;
        for (open, close, end) in find_links(text)? {
            out.extend(split_code(&text[from..open]));
            let inner = split_code(&text[open + 1..close]);
            // the link's text is left to the later patterns: only plain text is modelled
            for x in &inner {
                if let Inline::Text(s) = x {
                    if !plain(s, false) || s.contains(['*', '_']) {
                        return None;
                    }
                }
            }
            out.push(Inline::Link(inner, &text[close + 2..end - 1]));
            from = end;
        }
        out.extend(split_code(&text[from..]));
        out
    } else {
        split_code(text)
    };
    let n = out.len();
    for (k, x) in out.iter().enumerate() {
        if let Inline::Text(s) = x {
            if !plain(s, k + 1 == n) {
                return None;
            }
        }
    }
    emphasis(out)
}

/// A run of `*` or `_` in a text segment, as Python-Markdown's `DelimiterProcessor` classifies
/// it (the text it sees has each code span as a placeholder: a character that is neither white
/// space, a word character nor a delimiter).
#[derive(Clone, Copy, PartialEq)]
enum Run {
    Inert,
    Start,
    End,
    /// a run of `*` that could open or close (`*word*,`: text on both sides)
    Ambiguous,
}

fn classify(token: u8, prev: Option<char>, next: Option<char>, at_end: bool) -> Option<Run> {
    let space = |c: char| c.is_ascii_whitespace() || c == '\x0b';
    let next_ok = matches!(next, Some(c) if !space(c) && c != token as char) && !at_end;
    let prev_nonspace = matches!(prev, Some(c) if !space(c));
    if token == b'*' {
        // dumb: `ambiguous`, then `end`, then `start`
        if prev_nonspace && next_ok {
            return Some(Run::Ambiguous);
        }
        if prev_nonspace {
            return Some(Run::End);
        }
        return Some(if next_ok { Run::Start } else { Run::Inert });
    }
    // `_`, smart: no run may open next to a word character (including Unicode alphanumerics)
    let word = |c: char| c.is_alphanumeric() || c == '_';
    let xstart = !prev.is_some_and(word);
    let xend = !next.is_some_and(word);
    if (prev_nonspace && xstart && xend && next_ok) || (xstart && next_ok) {
        return None; // could open
    }
    Some(if prev_nonspace && xend {
        Run::End
    } else {
        Run::Inert
    })
}

/// Python-Markdown's emphasis on the text segments, for the cases this port models: runs of `_`
/// that cannot open, and runs of `*` that pair up one after another without nesting (`*a*`,
/// `**a**`); `None` for anything else.
fn emphasis(segs: Vec<Inline<'_>>) -> Option<Vec<Inline<'_>>> {
    if !segs
        .iter()
        .any(|x| matches!(x, Inline::Text(s) if s.contains(['*', '_'])))
    {
        return Some(segs);
    }
    // (segment, start, end, run length, kind) of the runs of `*` that open or close
    let n = segs.len();
    let mut events: Vec<(usize, usize, usize, Run)> = Vec::new();
    for (k, x) in segs.iter().enumerate() {
        let Inline::Text(s) = x else { continue };
        let b = s.as_bytes();
        let mut i = 0;
        while i < b.len() {
            let c = b[i];
            if c != b'*' && c != b'_' {
                i += 1;
                continue;
            }
            let mut e = i;
            while e < b.len() && b[e] == c {
                e += 1;
            }
            // a code span stands next to a segment's ends (the first and last excepted)
            let prev = if i > 0 {
                s[..i].chars().next_back()
            } else if k > 0 {
                Some('\x02')
            } else {
                None
            };
            let next = if e < b.len() {
                s[e..].chars().next()
            } else if k + 1 < n {
                Some('\x02')
            } else {
                None
            };
            let at_end = k + 1 == n && (e == b.len() || (e + 1 == b.len() && b[e] == b'\n'));
            let run = classify(c, prev, next, at_end)?;
            if c == b'*' && run != Run::Inert {
                events.push((k, i, e, run));
            }
            i = e;
        }
    }
    // pair them: an end with nothing open is literal; an opener is closed by the next run, of
    // its own length (1 or 2)
    let mut pairs: Vec<((usize, usize, usize), (usize, usize, usize))> = Vec::new();
    let mut open: Option<(usize, usize, usize)> = None;
    // (a run that could do either closes what is open, if of its length, and else opens: the
    // rule of three does not apply between runs of one length)
    for (k, s, e, run) in events {
        match (run, open) {
            (Run::End, None) => {}
            (Run::Start | Run::Ambiguous, None) => {
                if e - s > 2 {
                    return None;
                }
                open = Some((k, s, e));
            }
            (Run::End | Run::Ambiguous, Some(o)) if e - s == o.2 - o.1 => {
                pairs.push((o, (k, s, e)));
                open = None;
            }
            _ => return None,
        }
    }
    // Any remaining unclosed run of `*` had no following `*` run at all, so Python-Markdown leaves
    // it literal.
    if pairs.is_empty() {
        return Some(segs);
    }
    // cut the segments at the runs that pair
    let mut cuts: Vec<(usize, usize, usize, &'static str)> = Vec::new();
    for (o, c) in pairs {
        let (open_tag, close_tag) = if o.2 - o.1 == 2 {
            ("<strong>", "</strong>")
        } else {
            ("<em>", "</em>")
        };
        cuts.push((o.0, o.1, o.2, open_tag));
        cuts.push((c.0, c.1, c.2, close_tag));
    }
    let mut out = Vec::with_capacity(segs.len() + cuts.len() * 2);
    let mut cut = cuts.iter().peekable();
    for (k, x) in segs.into_iter().enumerate() {
        match x {
            Inline::Text(s) => {
                let mut from = 0;
                while let Some(&&(ck, cs, ce, tag)) = cut.peek() {
                    if ck != k {
                        break;
                    }
                    out.push(Inline::Text(&s[from..cs]));
                    out.push(Inline::Tag(tag));
                    from = ce;
                    cut.next();
                }
                out.push(Inline::Text(&s[from..]));
            }
            other => out.push(other),
        }
    }
    Some(out)
}

/// Is text outside code spans free of every inline construct but plain characters and
/// emphasis delimiters? (No backslash escapes, raw HTML, autolinks, entities or line breaks.)
/// ``last``: the text ends the paragraph or heading (no code span follows it).
fn plain(s: &str, last: bool) -> bool {
    let b = s.as_bytes();
    for (i, &c) in b.iter().enumerate() {
        match c {
            b'\\' => {
                // Python-Markdown only escapes its 16 ESCAPED_CHARS; any other following byte
                // (e.g. space in `βℕ \ ℕ` or `"` in `Erd\"os`) leaves the backslash literal.
                let ok = match b.get(i + 1) {
                    None => last,
                    Some(&next) => !matches!(
                        next,
                        b'\\'
                            | b'`'
                            | b'*'
                            | b'_'
                            | b'{'
                            | b'}'
                            | b'['
                            | b']'
                            | b'('
                            | b')'
                            | b'>'
                            | b'#'
                            | b'+'
                            | b'-'
                            | b'.'
                            | b'!'
                            | b'\n'
                            | b'\r'
                    ),
                };
                if !ok {
                    return false;
                }
            }
            b'&' => {
                // Bare `&` followed by space/newline (or end of paragraph) is never an entity.
                let ok = match b.get(i + 1) {
                    None => last,
                    Some(b' ' | b'\n') => true,
                    _ => false,
                };
                if !ok {
                    return false;
                }
            }
            b'<' => {
                // raw HTML, an autolink or an automail (`<([^<> !]+@[^@<> ]+)>`, which may span
                // code spans and mathematics) could start here unless a space or the end follows
                let ok = match b.get(i + 1) {
                    None => last,
                    Some(b' ') => true,
                    Some(b'=') => match b.get(i + 2) {
                        None => last,
                        Some(c) => *c == b' ',
                    },
                    _ => false,
                };
                if !ok {
                    return false;
                }
            }
            b' ' if b.get(i + 1) == Some(&b' ') && b.get(i + 2) == Some(&b'\n') => return false,
            _ => {}
        }
    }
    true
}

/// Python's `str.strip()` on text known to hold only ASCII white space.
fn py_strip(s: &str) -> &str {
    s.trim_matches(|c: char| {
        matches!(
            c,
            ' ' | '\t' | '\n' | '\r' | '\u{b}' | '\u{c}' | '\u{1c}'..='\u{1f}'
        )
    })
}

fn escape_text(out: &mut String, s: &str) {
    let mut from = 0;
    for (i, c) in s.bytes().enumerate() {
        let to = match c {
            b'<' => "&lt;",
            b'>' => "&gt;",
            b'&' => "&amp;",
            _ => continue,
        };
        out.push_str(&s[from..i]);
        out.push_str(to);
        from = i + 1;
    }
    out.push_str(&s[from..]);
}

fn render_inlines(out: &mut String, xs: &[Inline<'_>]) {
    for x in xs {
        match x {
            Inline::Text(s) => escape_text(out, s),
            Inline::Tag(t) => out.push_str(t),
            Inline::Code(s) => {
                out.push_str("<code>");
                escape_text(out, py_strip(s));
                out.push_str("</code>");
            }
            Inline::Link(inner, href) => {
                out.push(LINK_OPEN);
                out.push_str(href);
                out.push(LINK_SEP);
                render_inlines(out, inner);
                out.push(LINK_OPEN);
                out.push(LINK_SEP);
            }
        }
    }
}

/// A block-level element of the subset.
enum Block<'a> {
    Para(&'a str),
    Heading(usize, &'a str),
    /// a tight bulleted list (or, with the flag, numbered list): the text of each item
    List(Vec<String>, bool),
}

/// A bulleted item's line: the text after `[ ]{0,3}[*+-][ ]+`.
fn bullet(line: &str) -> Option<&str> {
    let t = line.trim_start_matches(' ');
    if line.len() - t.len() > 3 {
        return None;
    }
    let b = t.as_bytes();
    if matches!(b.first(), Some(b'*' | b'+' | b'-')) && b.get(1) == Some(&b' ') {
        Some(t[1..].trim_start_matches(' '))
    } else {
        None
    }
}

/// A numbered item's start: digits, a full stop, a space. (Python's `\d` takes the digits of
/// every script; only ASCII ones are modelled, so the others count here and are refused.)
fn numbered(t: &str) -> bool {
    let digits: usize = t
        .chars()
        .take_while(|c| c.is_ascii_digit() || (!c.is_ascii() && c.is_numeric()))
        .map(char::len_utf8)
        .sum();
    let b = t.as_bytes();
    digits > 0 && b.get(digits) == Some(&b'.') && b.get(digits + 1) == Some(&b' ')
}

/// A numbered item's line: its number and the text after `[ ]{0,3}\d+\.[ ]+`, for ASCII digits.
fn number(line: &str) -> Option<(&str, &str)> {
    let t = line.trim_start_matches(' ');
    if line.len() - t.len() > 3 {
        return None;
    }
    let b = t.as_bytes();
    let digits = b.iter().take_while(|c| c.is_ascii_digit()).count();
    if digits > 0 && b.get(digits) == Some(&b'.') && b.get(digits + 1) == Some(&b' ') {
        Some((&t[..digits], t[digits + 1..].trim_start_matches(' ')))
    } else {
        None
    }
}

/// An item's text that the subset leaves out: empty, or starting a block of its own.
fn item_outside(text: &str) -> bool {
    text.is_empty()
        || bullet(text).is_some()
        || numbered(text)
        || text.starts_with(['#', '>', '<'])
        // a rule, as an item's whole text
        || text.bytes().all(|b| matches!(b, b'|' | b':' | b'-' | b' ' | b'=' | b'*' | b'_'))
}

/// The items of a block that starts a bulleted list (`UListProcessor`): `None` if it does not
/// start one, `Some(None)` if it is a list outside the subset (an item that is empty or starts a
/// block of its own, a nested or indented line, a heading inside).
fn bullets(block: &str) -> Option<Option<Vec<String>>> {
    bullet(block.split('\n').next().unwrap_or(""))?;
    let mut items: Vec<String> = Vec::new();
    for line in block.split('\n') {
        if let Some(text) = bullet(line) {
            if item_outside(text) {
                return Some(None);
            }
            items.push(text.to_string());
            continue;
        }
        let t = line.trim_start_matches(' ');
        if line.len() - t.len() > 3 || t.is_empty() || numbered(t) || t.starts_with(['#', '>', '<']) {
            return Some(None);
        }
        let last = items.last_mut()?;
        last.push('\n');
        last.push_str(line);
    }
    Some(Some(items))
}

/// The items of a block that starts a numbered list (`OListProcessor`, as `sane_lists` and the
/// plain converter both read it): as [`bullets`], and outside the subset too if it does not start
/// at `1.` (the one gives the list a `start`, the other does not) or has a bulleted line (an
/// item of the list for the one, not for the other).
fn numbers(block: &str) -> Option<Option<Vec<String>>> {
    let first = block.split('\n').next().unwrap_or("");
    let Some((start, _)) = number(first) else {
        // (a number in another script's digits starts a list this port does not model)
        let t = first.trim_start_matches(' ');
        return if first.len() - t.len() <= 3 && numbered(t) { Some(None) } else { None };
    };
    if start != "1" {
        return Some(None);
    }
    let mut items: Vec<String> = Vec::new();
    for line in block.split('\n') {
        if let Some((_, text)) = number(line) {
            if item_outside(text) {
                return Some(None);
            }
            items.push(text.to_string());
            continue;
        }
        let t = line.trim_start_matches(' ');
        if line.len() - t.len() > 3
            || t.is_empty()
            || numbered(t)
            || bullet(t).is_some()
            || t.starts_with(['#', '>', '<'])
        {
            return Some(None);
        }
        let last = items.last_mut()?;
        last.push('\n');
        last.push_str(line);
    }
    Some(Some(items))
}

/// Does any line of the document hold a block construct outside the subset?
fn block_constructs(doc: &str) -> bool {
    // (a table needs its divider row, which the last test below finds; a `|` elsewhere is text)
    for line in doc.split('\n') {
        let t = line.trim_start_matches(' ');
        // (each of them starts with one of these characters, after spaces)
        if !matches!(t.as_bytes().first(), Some(b'>' | b'`' | b'~' | b':' | b'-' | b'=' | b'*' | b'_' | b'|')) {
            continue;
        }
        let indent = line.len() - t.len();
        if indent <= 3 && t.starts_with('>') {
            return true; // a block quote (found anywhere in a block)
        }
        if line.starts_with("```")
            || line.starts_with("~~~")
            || t.starts_with("```")
            || t.starts_with("~~~")
        {
            return true; // a fence
        }
        let body = t.trim_end_matches(' ');
        if !body.is_empty()
            && body
                .bytes()
                .all(|b| matches!(b, b'|' | b':' | b'-' | b' ' | b'=' | b'*' | b'_'))
        {
            return true; // a rule, a setext underline or a table's divider
        }
    }
    false
}

/// A block's list or code start, which the subset leaves to Python.
fn special_block_start(block: &str) -> bool {
    if block.starts_with("    ") {
        return true;
    }
    let t = block.trim_start_matches(' ');
    if block.len() - t.len() > 3 {
        return true;
    }
    let b = t.as_bytes();
    if matches!(b.first(), Some(b'*' | b'+' | b'-')) && b.get(1) == Some(&b' ') {
        return true;
    }
    let digits = b.iter().take_while(|c| c.is_ascii_digit()).count();
    digits > 0 && b.get(digits) == Some(&b'.') && b.get(digits + 1) == Some(&b' ')
}

/// The blocks of a document, as Python-Markdown's paragraph and hash-header processors split it.
fn blocks(doc: &str) -> Option<Vec<Block<'_>>> {
    let mut out = Vec::new();
    let mut pending: Vec<&str> = doc.split("\n\n").collect();
    pending.reverse();
    while let Some(mut block) = pending.pop() {
        // `EmptyBlockProcessor`: a block starting with a newline is that newline, then the rest
        while let Some(rest) = block.strip_prefix('\n') {
            block = rest;
        }
        if block.is_empty() {
            continue;
        }
        let list = match bullets(block) {
            Some(items) => Some((items, false)),
            None => numbers(block).map(|items| (items, true)),
        };
        if let Some((items, ordered)) = list {
            // a list after a list is one loose list, which the subset leaves out
            if block.contains("\n#") || matches!(out.last(), Some(Block::List(..))) {
                return None;
            }
            out.push(Block::List(items?, ordered));
            continue;
        }
        if special_block_start(block) || matches!(out.last(), Some(Block::List(..))) && block.starts_with(' ') {
            return None;
        }
        // `HashHeaderProcessor`: the first line starting with '#'
        let heading_at = if block.starts_with('#') {
            Some(0)
        } else {
            block.find("\n#").map(|k| k + 1)
        };
        if let Some(h) = heading_at {
            let line_end = block[h..].find('\n').map(|k| h + k).unwrap_or(block.len());
            let line = &block[h..line_end];
            let level = line.bytes().take_while(|&b| b == b'#').count().min(6);
            let header = line[level..].trim_end_matches('#');
            let before = &block[..h.saturating_sub(1)];
            if h > 0 && !before.is_empty() {
                if special_block_start(before) {
                    return None;
                }
                push_para(&mut out, before);
            }
            out.push(Block::Heading(level, py_strip(header)));
            let after = if line_end < block.len() {
                &block[line_end + 1..]
            } else {
                ""
            };
            if !after.is_empty() {
                pending.push(after);
            }
            continue;
        }
        push_para(&mut out, block);
    }
    Some(out)
}

fn push_para<'a>(out: &mut Vec<Block<'a>>, block: &'a str) {
    if !py_strip(block).is_empty() {
        out.push(Block::Para(
            block.trim_start_matches(|c: char| c.is_ascii_whitespace()),
        ));
    }
}

/// A line that could start a Python-Markdown reference definition
/// (`^[ ]{0,3}\[([^\[\]]*)\]:[ ]*(?:\n[ ]*)?([^\s]+)[ ]*(?:\n[ ]*)?((["'])(.*)\4[ ]*|\((.*)\)[ ]*)?$`).
fn has_reference_colon(src: &str) -> bool {
    for line in src.split('\n') {
        let trimmed = line.trim_start_matches(' ');
        if line.len() - trimmed.len() <= 3 && trimmed.starts_with('[') {
            if let Some(close) = trimmed[1..].find(']') {
                let after = trimmed[1 + close + 1..].trim_start_matches(' ');
                if let Some(rest) = after.strip_prefix(':') {
                    // Python-Markdown only accepts `[id]: url` with optional `"title"`, `'title'`,
                    // or `(title)`. Ordinary prose `[ref, p. 52]: if a space ...` has a second
                    // unquoted non-parenthesized word on the same line and never matches.
                    let rest = rest.trim_start_matches(' ');
                    if rest.is_empty() {
                        return true;
                    }
                    let after_url = rest
                        .trim_start_matches(|c: char| !c.is_ascii_whitespace())
                        .trim_start_matches(' ');
                    if after_url.is_empty()
                        || matches!(after_url.as_bytes()[0], b'"' | b'\'' | b'(')
                    {
                        return true;
                    }
                }
            }
        }
    }
    false
}

/// How [`convert_links`] writes a link: `LINK_OPEN target LINK_SEP text LINK_OPEN LINK_SEP` (a
/// document with either character is outside the subset), for the caller to resolve the target.
pub const LINK_OPEN: char = '\u{2}';
pub const LINK_SEP: char = '\u{3}';

/// [`convert`] for the subset with inline links `[text](target)` as well (plain text and code
/// spans as the text, a target without white space or punctuation that needs escaping), each
/// written as described at [`LINK_OPEN`].
pub fn convert_links(src: &str, shift: usize) -> Option<String> {
    convert_with(src, shift, true)
}

/// `markdown.Markdown(extensions=["tables", "fenced_code", "sane_lists"]).convert(text)` (also
/// the plain `markdown.Markdown()`, which agrees with it on the subset), with headings moved down
/// `shift` levels (at most to h6) as the site's body renderer does; `None` outside the subset.
pub fn convert(src: &str, shift: usize) -> Option<String> {
    convert_with(src, shift, false)
}

fn convert_with(src: &str, shift: usize, links: bool) -> Option<String> {
    if py_strip(src).is_empty() && src.chars().all(|c| c.is_ascii_whitespace()) {
        return Some(String::new());
    }
    // raw HTML, which Python-Markdown's HTML block preprocessor looks for even inside code spans
    let raw = src.as_bytes();
    if raw
        .windows(2)
        .any(|w| w[0] == b'<' && (w[1].is_ascii_alphabetic() || matches!(w[1], b'/' | b'!' | b'?')))
    {
        return None;
    }
    // links and reference definitions; with neither, brackets are literal text
    if (!links && raw.windows(2).any(|w| w == b"](")) || has_reference_colon(src) {
        return None;
    }
    let doc = normalise(src)?;
    if block_constructs(&doc) {
        return None;
    }
    let bs = blocks(&doc)?;
    let mut out = String::with_capacity(src.len() + 16);
    for (k, b) in bs.iter().enumerate() {
        if k > 0 {
            out.push('\n');
        }
        match b {
            Block::Para(text) => {
                let xs = inlines(text, links)?;
                out.push_str("<p>");
                render_inlines(&mut out, &xs);
                out.push_str("</p>");
            }
            Block::List(items, ordered) => {
                out.push_str(if *ordered { "<ol>" } else { "<ul>" });
                for item in items {
                    let xs = inlines(item, links)?;
                    out.push_str("\n<li>");
                    render_inlines(&mut out, &xs);
                    out.push_str("</li>");
                }
                out.push_str(if *ordered { "\n</ol>" } else { "\n</ul>" });
            }
            Block::Heading(level, text) => {
                let xs = inlines(text, links)?;
                let n = (level + shift).min(6);
                out.push_str(&format!("<h{n}>"));
                render_inlines(&mut out, &xs);
                out.push_str(&format!("</h{n}>"));
            }
        }
    }
    Some(py_strip(&out).to_string())
}

#[cfg(test)]
mod tests {
    use super::convert;

    #[test]
    fn paragraphs_headings_and_code() {
        assert_eq!(
            convert("Hello `a < b` world.\n\n# Title #\nmore", 0).unwrap(),
            "<p>Hello <code>a &lt; b</code> world.</p>\n<h1>Title</h1>\n<p>more</p>"
        );
        assert_eq!(
            convert("x\n#check y", 1).unwrap(),
            "<p>x</p>\n<h2>check y</h2>"
        );
        assert_eq!(
            convert("``a ` b`` `c", 0).unwrap(),
            "<p><code>a ` b</code> `c</p>"
        );
        assert_eq!(
            convert("*a* and **b `c`**", 0).unwrap(),
            "<p><em>a</em> and <strong>b <code>c</code></strong></p>"
        );
        assert_eq!(convert("[a] x_y * z", 0).unwrap(), "<p>[a] x_y * z</p>");
        assert_eq!(
            convert("[ref, p. 52]: if a space is compact", 0).unwrap(),
            "<p>[ref, p. 52]: if a space is compact</p>"
        );
        assert!(convert("[ref]: https://example.com", 0).is_none());
        assert!(convert("[ref]: https://example.com \"title\"", 0).is_none());
        assert!(convert("[ref]:\n  https://example.com", 0).is_none());
        assert!(convert("*a **b** c*", 0).is_none());
        assert!(convert("[a](b)", 0).is_none());
        assert_eq!(convert("- a\n- b `c`", 0).unwrap(), "<ul>\n<li>a</li>\n<li>b <code>c</code></li>\n</ul>");
        assert!(convert("- a\n\n- b", 0).is_none());
        assert!(convert("- a\n    - b", 0).is_none());
        assert_eq!(convert("1. a\n2. *b*,\nc", 0).unwrap(), "<ol>\n<li>a</li>\n<li><em>b</em>,\nc</li>\n</ol>");
        assert!(convert("2. a", 0).is_none());
        assert!(convert("1. a\n- b", 0).is_none());
        assert_eq!(convert("*a*, b*c*d", 0).unwrap(), "<p><em>a</em>, b<em>c</em>d</p>");
        assert_eq!(convert("a*b", 0).unwrap(), "<p>a*b</p>");
        assert_eq!(convert("βℕ \\ ℕ and Erd\\\"os", 0).unwrap(), "<p>βℕ \\ ℕ and Erd\\\"os</p>");
        assert!(convert("a\\*b", 0).is_none());
        assert_eq!(
            super::convert_links("see [the `x` line](../a/b.md), *ok* [0,1]", 0).unwrap(),
            "<p>see \u{2}../a/b.md\u{3}the <code>x</code> line\u{2}\u{3}, <em>ok</em> [0,1]</p>"
        );
        assert!(super::convert_links("[a](b \"t\")", 0).is_none());
        assert!(super::convert_links("![a](b) [c](d)", 0).is_none());
        assert!(super::convert_links("[a [b](c)](d)", 0).is_none());
    }
}
