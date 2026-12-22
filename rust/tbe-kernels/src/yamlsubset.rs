//! A parser for the plain part of YAML that the content's front matter is written in.
//!
//! It reads a document only when every construct in it is one of a short list whose meaning
//! is beyond doubt, and gives exactly what `yaml.safe_load` gives for it; anything else (a
//! comment, a scalar over several lines, a tag, an anchor, a tab, a number that is not a plain
//! decimal integer, ...) makes it decline, and the caller parses the text with PyYAML. So it can
//! only ever be a faster way to the same value. `tests/test_yaml_load.py` compares the two on
//! every front matter of the content and on mutations of them.
//!
//! What it reads:
//!
//! * block mappings whose keys are plain words, and block sequences (also at the indentation of
//!   the key they belong to, and of mappings begun on the line of their dash);
//! * scalars on one line: plain, single-quoted, double-quoted (with the common escapes);
//! * flow sequences and flow mappings on one line, of such scalars and of each other;
//! * literal and folded block scalars (`|`, `|-`, `>`, `>-`) of evenly indented lines.
//!
//! Plain scalars resolve as in YAML 1.1 as PyYAML implements it: the words for booleans and
//! null, decimal integers, and strings; one that might be a float, a timestamp, an integer in
//! another form, a merge key or `=` is declined.

/// A parsed value.
#[derive(Debug, Clone, PartialEq)]
pub enum Node {
    Null,
    Bool(bool),
    Int(i64),
    BigInt(String),
    Float(f64),
    Str(String),
    Seq(Vec<Node>),
    /// The entries in order, as written (the caller decides what a repeated key means: in a
    /// Python ``dict``, the later value at the earlier key's place).
    Map(Vec<(Node, Node)>),
}

/// Why the parser declined (for tests and diagnosis only; the caller just parses otherwise).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Declined(pub &'static str);

type R<T> = Result<T, Declined>;

fn no<T>(why: &'static str) -> R<T> {
    Err(Declined(why))
}

struct Line<'a> {
    indent: usize,
    /// The line without its indentation (empty for a blank line).
    text: &'a str,
    /// Whether a line break follows the line in the input.
    broken: bool,
}

/// Parse `text`; `Ok(Node::Null)` for a text of blank lines only.
pub fn parse(text: &str) -> R<Node> {
    for c in text.chars() {
        let ok = c == '\n'
            || (' '..='~').contains(&c)
            || ('\u{a0}'..='\u{d7ff}').contains(&c) && c != '\u{2028}' && c != '\u{2029}'
            || ('\u{e000}'..='\u{fffd}').contains(&c) && c != '\u{feff}'
            || c >= '\u{10000}';
        if !ok {
            return no("character");
        }
    }
    let mut lines = Vec::new();
    let mut rest = text;
    loop {
        let (line, broken, next) = match rest.find('\n') {
            Some(i) => (&rest[..i], true, &rest[i + 1..]),
            None => (rest, false, ""),
        };
        if line.ends_with(' ') {
            return no("trailing space");
        }
        if line.starts_with("---") || line.starts_with("...") {
            return no("document marker");
        }
        let indent = line.len() - line.trim_start_matches(' ').len();
        lines.push(Line { indent, text: &line[indent..], broken });
        if !broken {
            break;
        }
        rest = next;
    }
    let mut p = Parser { lines, i: 0 };
    p.skip_blank_and_comments();
    if p.i == p.lines.len() {
        return Ok(Node::Null);
    }
    if p.lines[p.i].indent != 0 {
        return no("indented document");
    }
    let node = p.block(0)?;
    p.skip_blank_and_comments();
    if p.i != p.lines.len() {
        return no("text after the document");
    }
    Ok(node)
}

struct Parser<'a> {
    lines: Vec<Line<'a>>,
    i: usize,
}

fn key_char(c: u8) -> bool {
    c.is_ascii_alphanumeric() || matches!(c, b'_' | b'-' | b'.' | b'/')
}

/// The length of the key that starts `s`, if `s` is `key:` or begins `key: `.
fn key_of(s: &str) -> Option<usize> {
    let b = s.as_bytes();
    let n = b.iter().take_while(|&&c| key_char(c)).count();
    if n == 0 || !(b[0].is_ascii_alphanumeric() || b[0] == b'_') || b.get(n) != Some(&b':') {
        return None;
    }
    match b.get(n + 1) {
        None | Some(b' ') => Some(n),
        _ => None,
    }
}

impl<'a> Parser<'a> {
    fn skip_blank_and_comments(&mut self) {
        while self.i < self.lines.len()
            && (self.lines[self.i].text.is_empty() || self.lines[self.i].text.starts_with('#'))
        {
            self.i += 1;
        }
    }

    /// Whether a non-blank, non-comment line more indented than `indent` follows immediately.
    fn has_continuation(&self, indent: usize) -> bool {
        let mut j = self.i;
        while j < self.lines.len() && self.lines[j].text.is_empty() {
            j += 1;
        }
        j < self.lines.len() && !self.lines[j].text.starts_with('#') && self.lines[j].indent > indent
    }

    /// After a value that ends its line: nothing more indented than the collection may follow
    /// (it would continue the scalar, or be an error). Full-line comments may sit at any column.
    fn no_continuation(&mut self, indent: usize) -> R<()> {
        self.skip_blank_and_comments();
        if self.i < self.lines.len() && self.lines[self.i].indent > indent {
            return no("continuation line");
        }
        Ok(())
    }

    /// The collection that starts at the current line, which is at `indent`.
    fn block(&mut self, indent: usize) -> R<Node> {
        let t = self.lines[self.i].text;
        if t == "-" || t.starts_with("- ") {
            self.seq(indent)
        } else {
            self.map(indent)
        }
    }

    fn map(&mut self, indent: usize) -> R<Node> {
        let mut entries: Vec<(Node, Node)> = Vec::new();
        loop {
            self.skip_blank_and_comments();
            if self.i == self.lines.len() || self.lines[self.i].indent < indent {
                break;
            }
            let (line_indent, t) = (self.lines[self.i].indent, self.lines[self.i].text);
            if line_indent > indent {
                return no("unexpected indentation");
            }
            let Some(n) = key_of(t) else { return no("not a plain key") };
            let key = plain(&t[..n], false)?;
            let value = t[n + 1..].trim_start_matches(' ');
            self.i += 1;
            let value = if value.is_empty() {
                self.skip_blank_and_comments();
                match self.lines.get(self.i) {
                    Some(l) if l.indent > indent => {
                        let at = l.indent;
                        self.block(at)?
                    }
                    Some(l) if l.indent == indent && (l.text == "-" || l.text.starts_with("- ")) => {
                        self.seq(indent)?
                    }
                    _ => Node::Null,
                }
            } else if matches!(value, "|" | "|-" | ">" | ">-") {
                self.block_scalar(indent, value)?
            } else if value.starts_with('\'') && inline(value).is_err() {
                self.multiline_single_quoted(indent, value)?
            } else if value.starts_with('"') && inline(value).is_err() {
                self.multiline_double_quoted(indent, value)?
            } else if !matches!(value.as_bytes()[0], b'"' | b'\'' | b'[' | b'{')
                && self.has_continuation(indent)
            {
                self.multiline_plain(indent, value)?
            } else {
                let v = inline(value)?;
                self.no_continuation(indent)?;
                v
            };
            entries.push((key, value));
        }
        Ok(Node::Map(entries))
    }

    fn seq(&mut self, indent: usize) -> R<Node> {
        let mut items = Vec::new();
        loop {
            self.skip_blank_and_comments();
            if self.i == self.lines.len() || self.lines[self.i].indent < indent {
                break;
            }
            let (line_indent, t) = (self.lines[self.i].indent, self.lines[self.i].text);
            if line_indent > indent {
                return no("unexpected indentation");
            }
            if !t.starts_with("- ") {
                if t == "-" {
                    return no("empty item");
                }
                break; // the mapping the sequence belongs to goes on
            }
            let rest = &t[2..];
            if rest.starts_with(' ') || rest.starts_with("- ") || rest == "-" {
                return no("item layout");
            }
            if key_of(rest).is_some() {
                // a mapping begun on the line of the dash: its keys stand two columns further in
                let line = &mut self.lines[self.i];
                line.indent = indent + 2;
                line.text = rest;
                items.push(self.map(indent + 2)?);
            } else {
                if matches!(rest.as_bytes()[0], b'|' | b'>') {
                    return no("block scalar item");
                }
                self.i += 1;
                items.push(inline(rest)?);
                self.no_continuation(indent)?;
            }
        }
        Ok(Node::Seq(items))
    }

    /// The block scalar whose header (`|`, `|-`, `>` or `>-`) ends the line before the current
    /// one, as the value of a key at `indent`.
    fn block_scalar(&mut self, indent: usize, header: &str) -> R<Node> {
        let start = self.i;
        let mut end = start; // one past the last line with text
        let mut j = start;
        while j < self.lines.len() && (self.lines[j].text.is_empty() || self.lines[j].indent > indent) {
            if !self.lines[j].text.is_empty() {
                end = j + 1;
            }
            j += 1;
        }
        if end == start {
            return no("empty block scalar");
        }
        if self.lines[start].text.is_empty() {
            return no("block scalar starting with a blank line");
        }
        let at = self.lines[start].indent;
        let folded = header.starts_with('>');
        let mut out = String::new();
        let mut blank = 0usize;
        let mut prev_more = false;
        for (n, line) in self.lines[start..end].iter().enumerate() {
            if line.text.is_empty() {
                blank += 1;
                continue;
            }
            if line.indent < at {
                return no("block scalar indentation");
            }
            let more = line.indent > at;
            if n > 0 {
                if folded && !prev_more && !more && blank == 0 {
                    out.push(' ');
                } else {
                    let nl = if folded && !prev_more && !more { blank } else { blank + 1 };
                    for _ in 0..nl {
                        out.push('\n');
                    }
                }
            }
            for _ in at..line.indent {
                out.push(' ');
            }
            out.push_str(line.text);
            blank = 0;
            prev_more = more;
        }
        if !header.ends_with('-') && self.lines[end - 1].broken {
            out.push('\n');
        }
        self.i = j;
        Ok(Node::Str(out))
    }

    /// A single-quoted scalar that spans multiple lines (`'foo\n  bar'`), with YAML 1.1 folding:
    /// `''` unescapes to `'`, trailing spaces before a line break and leading indentation on the
    /// next line are stripped, a single line break becomes `' '`, and `k >= 2` line breaks become
    /// `k - 1` newlines. Every continuation line must be indented more than `indent`.
    fn multiline_single_quoted(&mut self, indent: usize, first: &str) -> R<Node> {
        // Parse the unclosed portion on the opening line (starts with `'`).
        let mut out = String::new();
        let parse_segment = |seg: &str, out: &mut String| -> R<bool> {
            let b = seg.as_bytes();
            let mut k = 0;
            while k < b.len() {
                if b[k] == b'\'' {
                    if b.get(k + 1) == Some(&b'\'') {
                        out.push('\'');
                        k += 2;
                    } else if k + 1 == b.len() {
                        return Ok(true);
                    } else {
                        return no("text after single-quoted scalar");
                    }
                } else {
                    let s = k;
                    while k < b.len() && b[k] != b'\'' {
                        k += 1;
                    }
                    out.push_str(&seg[s..k]);
                }
            }
            Ok(false)
        };
        if parse_segment(&first[1..], &mut out)? {
            // Closed on the first line — shouldn't happen since `inline` already tried.
            return no("single-line single-quoted");
        }
        // Strip trailing spaces from the opening line before the fold break.
        let trimmed_len = out.trim_end_matches(' ').len();
        out.truncate(trimmed_len);
        let mut blank = 0usize;
        while self.i < self.lines.len() {
            let (line_indent, line_text) = (self.lines[self.i].indent, self.lines[self.i].text);
            if line_text.is_empty() {
                blank += 1;
                self.i += 1;
                continue;
            }
            if line_indent <= indent {
                return no("unclosed single-quoted scalar");
            }
            if blank == 0 {
                out.push(' ');
            } else {
                for _ in 0..blank {
                    out.push('\n');
                }
            }
            blank = 0;
            self.i += 1;
            let closed = parse_segment(line_text, &mut out)?;
            if closed {
                self.no_continuation(indent)?;
                return Ok(Node::Str(out));
            }
            let trimmed_len = out.trim_end_matches(' ').len();
            out.truncate(trimmed_len);
        }
        no("unclosed single-quoted scalar")
    }

    /// A double-quoted scalar spanning multiple lines (such as `yaml.safe_dump` output with
    /// `\` line-continuation escapes and standard YAML 1.1 folding).
    fn multiline_double_quoted(&mut self, indent: usize, first: &str) -> R<Node> {
        enum SegEnd {
            Closed,
            EscapedBreak,
            FoldBreak,
        }
        fn parse_dq_segment(seg: &str, out: &mut String) -> R<SegEnd> {
            let mut chars = seg.char_indices();
            // Track the index of the last non-space output byte from unescaped characters
            // vs escaped characters: trailing unescaped spaces before a fold break are stripped,
            // while escaped spaces (`\ `) or spaces before `\` are preserved.
            let mut trim_floor = out.len();
            while let Some((i, c)) = chars.next() {
                match c {
                    '"' => {
                        if i + 1 == seg.len() {
                            return Ok(SegEnd::Closed);
                        }
                        return no("text after double-quoted scalar");
                    }
                    '\\' => match chars.next() {
                        None => return Ok(SegEnd::EscapedBreak),
                        Some((_, '\\')) => {
                            out.push('\\');
                            trim_floor = out.len();
                        }
                        Some((_, '"')) => {
                            out.push('"');
                            trim_floor = out.len();
                        }
                        Some((_, '/')) => {
                            out.push('/');
                            trim_floor = out.len();
                        }
                        Some((_, 'n')) => {
                            out.push('\n');
                            trim_floor = out.len();
                        }
                        Some((_, 'r')) => {
                            out.push('\r');
                            trim_floor = out.len();
                        }
                        Some((_, 't')) => {
                            out.push('\t');
                            trim_floor = out.len();
                        }
                        Some((_, ' ')) => {
                            out.push(' ');
                            trim_floor = out.len();
                        }
                        Some((_, 'u')) => {
                            let mut code: u32 = 0;
                            for _ in 0..4 {
                                let Some((_, h)) = chars.next() else { return no("escape") };
                                let Some(d) = h.to_digit(16) else { return no("escape") };
                                code = (code << 4) | d;
                            }
                            let Some(ch) = char::from_u32(code) else { return no("escape") };
                            out.push(ch);
                            trim_floor = out.len();
                        }
                        _ => return no("escape"),
                    },
                    _ => {
                        out.push(c);
                        if c != ' ' {
                            trim_floor = out.len();
                        }
                    }
                }
            }
            // Fold break: strip trailing unescaped spaces (above trim_floor).
            while out.len() > trim_floor && out.ends_with(' ') {
                out.pop();
            }
            Ok(SegEnd::FoldBreak)
        }

        let mut out = String::new();
        let mut prev_escaped = match parse_dq_segment(&first[1..], &mut out)? {
            SegEnd::Closed => return no("single-line double-quoted"),
            SegEnd::EscapedBreak => true,
            SegEnd::FoldBreak => false,
        };
        let mut blank = 0usize;
        while self.i < self.lines.len() {
            let (line_indent, line_text) = (self.lines[self.i].indent, self.lines[self.i].text);
            if line_text.is_empty() {
                if prev_escaped {
                    return no("blank line after escaped newline");
                }
                blank += 1;
                self.i += 1;
                continue;
            }
            if line_indent <= indent {
                return no("unclosed double-quoted scalar");
            }
            if !prev_escaped {
                if blank == 0 {
                    out.push(' ');
                } else {
                    for _ in 0..blank {
                        out.push('\n');
                    }
                }
            }
            blank = 0;
            self.i += 1;
            match parse_dq_segment(line_text, &mut out)? {
                SegEnd::Closed => {
                    self.no_continuation(indent)?;
                    return Ok(Node::Str(out));
                }
                SegEnd::EscapedBreak => prev_escaped = true,
                SegEnd::FoldBreak => prev_escaped = false,
            }
        }
        no("unclosed double-quoted scalar")
    }

    /// A plain scalar that spans multiple lines (`key: foo\n  bar`), with YAML 1.1 folding:
    /// a single line break becomes `' '`, `k >= 2` line breaks become `k - 1` newlines. Every
    /// continuation line must be indented more than `indent` and free of YAML indicators.
    fn multiline_plain(&mut self, indent: usize, first: &str) -> R<Node> {
        if first.ends_with(':') || first.contains(": ") || first.contains(" #") {
            return no("plain scalar with an indicator");
        }
        // Validate the opening token is a valid plain scalar start (no leading indicator).
        let _ = plain(first, false)?;
        let mut out = String::from(first);
        let mut blank = 0usize;
        while self.i < self.lines.len() {
            let (line_indent, line_text) = (self.lines[self.i].indent, self.lines[self.i].text);
            if line_text.is_empty() {
                blank += 1;
                self.i += 1;
                continue;
            }
            if line_indent <= indent {
                break;
            }
            if line_text.starts_with('#')
                || line_text.ends_with(':')
                || line_text.contains(": ")
                || line_text.contains(" #")
            {
                return no("plain continuation with an indicator");
            }
            if blank == 0 {
                out.push(' ');
            } else {
                for _ in 0..blank {
                    out.push('\n');
                }
            }
            blank = 0;
            out.push_str(line_text);
            self.i += 1;
        }
        // Re-check combined text as plain scalar (always Str unless malformed).
        match plain(&out, false)? {
            Node::Str(s) => Ok(Node::Str(s)),
            _ => no("multiline plain resolved to non-string"),
        }
    }
}

/// A value that takes the rest of its line, in a block collection.
fn inline(s: &str) -> R<Node> {
    let b = s.as_bytes();
    match b[0] {
        b'"' | b'\'' | b'[' | b'{' => {
            let (node, n) = flow_value(s)?;
            if n != s.len() {
                return no("text after a value");
            }
            Ok(node)
        }
        _ => {
            if s.ends_with(':') || s.contains(": ") || s.contains(" #") {
                return no("plain scalar with an indicator");
            }
            plain(s, false)
        }
    }
}

/// A quoted scalar or flow collection at the start of `s`, and its length.
fn flow_value(s: &str) -> R<(Node, usize)> {
    let b = s.as_bytes();
    match b.first() {
        Some(b'"') => double_quoted(s),
        Some(b'\'') => single_quoted(s),
        Some(b'[') => {
            let mut items = Vec::new();
            let mut i = skip_spaces(b, 1);
            if b.get(i) == Some(&b']') {
                return Ok((Node::Seq(items), i + 1));
            }
            loop {
                let (item, n) = flow_item(&s[i..], false)?;
                items.push(item);
                i = skip_spaces(b, i + n);
                match b.get(i) {
                    Some(b',') => i = skip_spaces(b, i + 1),
                    Some(b']') => return Ok((Node::Seq(items), i + 1)),
                    _ => return no("flow sequence"),
                }
            }
        }
        Some(b'{') => {
            let mut entries: Vec<(Node, Node)> = Vec::new();
            let mut i = skip_spaces(b, 1);
            if b.get(i) == Some(&b'}') {
                return Ok((Node::Map(entries), i + 1));
            }
            loop {
                let (key, n) = flow_item(&s[i..], true)?;
                i += n;
                if b.get(i) != Some(&b':') || b.get(i + 1) != Some(&b' ') {
                    return no("flow mapping key");
                }
                i = skip_spaces(b, i + 1);
                let (value, n) = flow_item(&s[i..], false)?;
                entries.push((key, value));
                i = skip_spaces(b, i + n);
                match b.get(i) {
                    Some(b',') => i = skip_spaces(b, i + 1),
                    Some(b'}') => return Ok((Node::Map(entries), i + 1)),
                    _ => return no("flow mapping"),
                }
            }
        }
        _ => no("flow value"),
    }
}

fn skip_spaces(b: &[u8], mut i: usize) -> usize {
    while b.get(i) == Some(&b' ') {
        i += 1;
    }
    i
}

/// An item of a flow collection at the start of `s`, and its length (a key stops before its
/// colon; trailing spaces of a plain scalar are not part of it but are counted).
fn flow_item(s: &str, key: bool) -> R<(Node, usize)> {
    let b = s.as_bytes();
    match b.first() {
        None => no("flow item"),
        Some(b'"' | b'\'' | b'[' | b'{') => {
            if key {
                return no("flow mapping key");
            }
            flow_value(s)
        }
        _ => {
            let n = b.iter().take_while(|&&c| !matches!(c, b',' | b'[' | b']' | b'{' | b'}' | b':')).count();
            if b.get(n) == Some(&b':') && !key {
                return no("colon in a flow scalar");
            }
            let text = s[..n].trim_end_matches(' ');
            if key && text.len() != n {
                return no("flow mapping key");
            }
            if text.is_empty() || text.contains(['?', '#', '"', '\'']) {
                return no("flow scalar");
            }
            Ok((plain(text, true)?, n))
        }
    }
}

fn double_quoted(s: &str) -> R<(Node, usize)> {
    let mut out = String::new();
    let mut chars = s.char_indices().skip(1);
    while let Some((i, c)) = chars.next() {
        match c {
            '"' => return Ok((Node::Str(out), i + 1)),
            '\\' => match chars.next() {
                Some((_, '\\')) => out.push('\\'),
                Some((_, '"')) => out.push('"'),
                Some((_, '/')) => out.push('/'),
                Some((_, 'n')) => out.push('\n'),
                Some((_, 't')) => out.push('\t'),
                Some((_, ' ')) => out.push(' '),
                Some((_, 'u')) => {
                    let mut code: u32 = 0;
                    for _ in 0..4 {
                        let Some((_, h)) = chars.next() else { return no("escape") };
                        let Some(d) = h.to_digit(16) else { return no("escape") };
                        code = (code << 4) | d;
                    }
                    let Some(ch) = char::from_u32(code) else { return no("escape") };
                    out.push(ch);
                }
                _ => return no("escape"),
            },
            _ => out.push(c),
        }
    }
    no("unclosed quote")
}

fn single_quoted(s: &str) -> R<(Node, usize)> {
    let mut out = String::new();
    let mut chars = s.char_indices().skip(1).peekable();
    while let Some((i, c)) = chars.next() {
        if c == '\'' {
            if matches!(chars.peek(), Some((_, '\''))) {
                chars.next();
                out.push('\'');
            } else {
                return Ok((Node::Str(out), i + 1));
            }
        } else {
            out.push(c);
        }
    }
    no("unclosed quote")
}

/// The value of the plain scalar `s` (not empty, no space at either end).
fn plain(s: &str, flow: bool) -> R<Node> {
    let b = s.as_bytes();
    let first = b[0];
    if matches!(first, b'?' | b':' | b',' | b'[' | b']' | b'{' | b'}' | b'#' | b'&' | b'*' | b'!' | b'|' | b'>'
        | b'\'' | b'"' | b'%' | b'@' | b'`')
    {
        return no("indicator");
    }
    if first == b'-' && (b.len() == 1 || b[1] == b' ') {
        return no("dash");
    }
    if flow && s.contains(':') {
        return no("colon in a flow scalar");
    }
    match s {
        "yes" | "Yes" | "YES" | "true" | "True" | "TRUE" | "on" | "On" | "ON" => return Ok(Node::Bool(true)),
        "no" | "No" | "NO" | "false" | "False" | "FALSE" | "off" | "Off" | "OFF" => return Ok(Node::Bool(false)),
        "~" | "null" | "Null" | "NULL" => return Ok(Node::Null),
        "<<" | "=" => return no("merge or value"),
        _ => {}
    }
    if matches!(first, b'0'..=b'9' | b'+' | b'-' | b'.') {
        let digits = s.strip_prefix(['+', '-']).unwrap_or(s);
        let d = digits.as_bytes();
        if !d.is_empty() && d.iter().all(u8::is_ascii_digit) && (d[0] != b'0' || d.len() == 1) {
            if d.len() <= 18 {
                let n: i64 = digits.parse().map_err(|_| Declined("integer"))?;
                return Ok(Node::Int(if first == b'-' { -n } else { n }));
            }
            // Arbitrary-precision decimal integer (canonical Python int(s)).
            return Ok(Node::BigInt(if first == b'+' {
                digits.to_string()
            } else {
                s.to_string()
            }));
        }
        // Unambiguous plain decimal float: optional sign, (0 | [1-9][0-9]*), '.', [0-9]+
        if let Some(dot) = digits.find('.') {
            let int_part = &digits[..dot];
            let frac_part = &digits[dot + 1..];
            if !int_part.is_empty()
                && !frac_part.is_empty()
                && int_part.bytes().all(|b| b.is_ascii_digit())
                && frac_part.bytes().all(|b| b.is_ascii_digit())
                && (int_part.len() == 1 || int_part.as_bytes()[0] != b'0')
            {
                if let Ok(f) = s.parse::<f64>() {
                    if f.is_finite() {
                        return Ok(Node::Float(f));
                    }
                }
            }
        }
        // Only decline strings that could match a YAML 1.1 int, float, or timestamp in PyYAML.
        // Plain strings like ISBNs (`0-486-68735-X`) or git short hashes (`0a1b2c3d`) are
        // safe strings unless they match one of PyYAML's non-string prefixes/shapes.
        if could_be_yaml11_special(s) {
            return no("number");
        }
    }
    Ok(Node::Str(s.to_string()))
}

/// Conservative check for whether a plain scalar starting with `[0-9+-.]` could resolve to
/// anything other than `str` in PyYAML's YAML 1.1 resolver (octal/hex/binary/sexagesimal int,
/// underscored/exponent/inf/nan float, or ISO timestamp).
fn could_be_yaml11_special(s: &str) -> bool {
    let b = s.as_bytes();
    // Timestamp: YYYY-M[M]-D[D] followed by end or [Tt ] (so `2026-11-29-bf209a8` is a plain str).
    if b.len() >= 8
        && b[0].is_ascii_digit()
        && b[1].is_ascii_digit()
        && b[2].is_ascii_digit()
        && b[3].is_ascii_digit()
        && b[4] == b'-'
    {
        let mut p = 5;
        let m0 = p;
        while p < b.len() && b[p].is_ascii_digit() {
            p += 1;
        }
        if (1..=2).contains(&(p - m0)) && b.get(p) == Some(&b'-') {
            p += 1;
            let d0 = p;
            while p < b.len() && b[p].is_ascii_digit() {
                p += 1;
            }
            if (1..=2).contains(&(p - d0))
                && (p == b.len()
                    || (matches!(b[p], b'T' | b't' | b' ')
                        && b[p..].iter().all(|c| {
                            c.is_ascii_digit()
                                || matches!(c, b'T' | b't' | b'Z' | b'z' | b':' | b'.' | b'+' | b'-' | b' ')
                        })))
            {
                return true;
            }
        }
    }
    let digits = s.strip_prefix(['+', '-']).unwrap_or(s);
    let d = digits.as_bytes();
    if d.is_empty() {
        return false;
    }
    // .inf / .nan / .5
    if d[0] == b'.' {
        return true;
    }
    if !d[0].is_ascii_digit() {
        return false;
    }
    // 0x... / 0b... / 0o... (PyYAML 1.1 hex/binary; 0o is not PyYAML 1.1 int, decline conservatively)
    if d[0] == b'0' && d.len() >= 2 {
        if matches!(d[1], b'x' | b'X' | b'b' | b'B' | b'o' | b'O') {
            return true;
        }
        // Octal int: 0[0-7_]+ (e.g. `010`, whereas `0478168` contains '8' so PyYAML treats it as str)
        if d[1..].iter().all(|&c| matches!(c, b'0'..=b'7' | b'_')) {
            return true;
        }
    }
    // Float / underscored int / sexagesimal: every char is in [0-9_.:eE+-]
    if d.iter().all(|c| c.is_ascii_digit() || matches!(c, b'_' | b'.' | b':' | b'e' | b'E' | b'+' | b'-')) {
        // An ISBN-like `0-486-68735` has '-' not preceded by e/E.
        for (idx, &ch) in d.iter().enumerate() {
            if (ch == b'-' || ch == b'+') && (idx == 0 || !matches!(d[idx - 1], b'e' | b'E')) {
                return false;
            }
        }
        // Multi-dot version/zbmath numbers like `47.0176.01` are never YAML 1.1 floats.
        let dots = d.iter().filter(|&&c| c == b'.').count();
        if dots >= 2 {
            return false;
        }
        // PyYAML 1.1 scientific notation floats require BOTH `.` and `[eE][+-]`,
        // so bare `623e86531` (git short hash) or `1e3` is always a plain str.
        if dots == 0 && !d.iter().any(|&c| matches!(c, b':' | b'_')) {
            return false;
        }
        return true;
    }
    false
}

/// Entry produced by [`read_yaml_dir`].
pub struct YamlDirEntry {
    pub name: String,
    pub mtime_ns: i128,
    pub size: u64,
    pub hash: [u8; 32],
    /// Whether the file text is NOT a single-award `side: consistent` record
    /// (`not ("side: consistent" in text and "awards:" not in text)`).
    pub closes: bool,
    /// `true` when `(name, hash)` matched `known`, so parsing was skipped.
    pub cached: bool,
    /// Parsed YAML node if `yamlsubset::parse` accepted the text and `!cached`.
    pub node: Option<Node>,
    /// Raw UTF-8 text when `!cached` and `yamlsubset::parse` declined (for Python fallback).
    pub raw_text: Option<String>,
}

/// Read and parse every `*.yaml` / `*.yml` regular file directly inside `dir` in parallel
/// (fork-safe scoped threads), sorted by filename.
///
/// Entries whose `(name, blake3_hash)` is present in `known` skip YAML parsing and Python
/// object construction (`cached = true`). Any file that is not valid UTF-8 or fails to read
/// returns an `Err` so the caller can let Python raise the standard error.
/// Like [`read_yaml_dir`], but reuses per-thread read buffers and runs `extract` inside the
/// worker threads so parsed `Node` trees are dropped immediately when `extract` succeeds.
pub fn read_yaml_dir_mapped<T, F>(
    dir: &std::path::Path,
    known: &rustc_hash::FxHashMap<String, [u8; 32]>,
    extract: F,
) -> Result<Vec<(YamlDirEntry, Option<T>)>, String>
where
    T: Send,
    F: Fn(&Node, &str) -> Option<T> + Sync,
{
    use std::io::Read;
    let entries = std::fs::read_dir(dir).map_err(|e| format!("{}: {e}", dir.display()))?;
    let mut names: Vec<String> = Vec::new();
    for entry in entries {
        let entry = entry.map_err(|e| format!("{}: {e}", dir.display()))?;
        let fname = entry.file_name();
        let Some(name) = fname.to_str() else { continue };
        if !(name.ends_with(".yaml") || name.ends_with(".yml")) {
            continue;
        }
        let Ok(ty) = entry.file_type() else { continue };
        let is_file = if ty.is_symlink() {
            entry.path().is_file()
        } else {
            ty.is_file()
        };
        if is_file {
            names.push(name.to_string());
        }
    }
    names.sort();
    let n = names.len();
    let nthreads = crate::par::thread_count(n, 0, 32);
    let read_one = |name: &String, buf: &mut Vec<u8>| -> Result<(YamlDirEntry, Option<T>), String> {
        let path = dir.join(name);
        let mut file = std::fs::File::open(&path).map_err(|e| format!("{}: {e}", path.display()))?;
        let meta = file.metadata().map_err(|e| format!("{}: {e}", path.display()))?;
        let size = meta.len();
        let mtime_ns = meta
            .modified()
            .ok()
            .and_then(|t| t.duration_since(std::time::UNIX_EPOCH).ok())
            .map_or(0, |d| d.as_nanos() as i128);
        buf.resize(size as usize, 0);
        if file.read_exact(buf).is_err() {
            use std::io::{Seek, SeekFrom};
            buf.clear();
            let _ = file.seek(SeekFrom::Start(0));
            file.read_to_end(buf).map_err(|e| format!("{}: {e}", path.display()))?;
        }
        let text = std::str::from_utf8(buf)
            .map_err(|e| format!("{}: invalid UTF-8: {e}", path.display()))?;
        let hash = *blake3::hash(text.as_bytes()).as_bytes();
        let closes = !(text.contains("side: consistent") && !text.contains("awards:"));
        if known.get(name).is_some_and(|h| *h == hash) {
            return Ok((
                YamlDirEntry {
                    name: name.clone(),
                    mtime_ns,
                    size,
                    hash,
                    closes,
                    cached: true,
                    node: None,
                    raw_text: None,
                },
                None,
            ));
        }
        match parse(text) {
            Ok(node) => {
                let stem = std::path::Path::new(name)
                    .file_stem()
                    .and_then(|s| s.to_str())
                    .unwrap_or("");
                if let Some(parsed) = extract(&node, stem) {
                    Ok((
                        YamlDirEntry {
                            name: name.clone(),
                            mtime_ns,
                            size,
                            hash,
                            closes,
                            cached: false,
                            node: None,
                            raw_text: None,
                        },
                        Some(parsed),
                    ))
                } else {
                    Ok((
                        YamlDirEntry {
                            name: name.clone(),
                            mtime_ns,
                            size,
                            hash,
                            closes,
                            cached: false,
                            node: Some(node),
                            raw_text: None,
                        },
                        None,
                    ))
                }
            }
            Err(_) => Ok((
                YamlDirEntry {
                    name: name.clone(),
                    mtime_ns,
                    size,
                    hash,
                    closes,
                    cached: false,
                    node: None,
                    raw_text: Some(text.to_string()),
                },
                None,
            )),
        }
    };
    if nthreads <= 1 {
        let mut buf = Vec::with_capacity(4096);
        let mut out = Vec::with_capacity(n);
        for name in &names {
            out.push(read_one(name, &mut buf)?);
        }
        return Ok(out);
    }
    let next = std::sync::atomic::AtomicUsize::new(0);
    let batch = 32usize;
    let names_ref = &names;
    let extract_ref = &extract;
    let read_ref = &read_one;
    let _ = extract_ref;
    let per_thread: Vec<Result<Vec<(usize, (YamlDirEntry, Option<T>))>, String>> =
        std::thread::scope(|scope| {
            let next_ref = &next;
            let handles: Vec<_> = (0..nthreads)
                .map(|_| {
                    scope.spawn(move || {
                        let mut buf = Vec::with_capacity(4096);
                        let mut local = Vec::with_capacity(n / nthreads + batch);
                        loop {
                            let start = next_ref.fetch_add(batch, std::sync::atomic::Ordering::Relaxed);
                            if start >= n {
                                break;
                            }
                            let end = (start + batch).min(n);
                            for i in start..end {
                                local.push((i, read_ref(&names_ref[i], &mut buf)?));
                            }
                        }
                        Ok(local)
                    })
                })
                .collect();
            handles.into_iter().map(|h| h.join().expect("read_yaml_dir_mapped panicked")).collect()
        });
    let mut out: Vec<Option<(YamlDirEntry, Option<T>)>> = (0..n).map(|_| None).collect();
    for part in per_thread {
        for (i, item) in part? {
            out[i] = Some(item);
        }
    }
    Ok(out.into_iter().map(|v| v.expect("missing yaml dir entry")).collect())
}

pub fn read_yaml_dir(
    dir: &std::path::Path,
    known: &rustc_hash::FxHashMap<String, [u8; 32]>,
) -> Result<Vec<YamlDirEntry>, String> {
    let entries = std::fs::read_dir(dir).map_err(|e| format!("{}: {e}", dir.display()))?;
    let mut names: Vec<String> = Vec::new();
    for entry in entries {
        let entry = entry.map_err(|e| format!("{}: {e}", dir.display()))?;
        let fname = entry.file_name();
        let Some(name) = fname.to_str() else { continue };
        if !(name.ends_with(".yaml") || name.ends_with(".yml")) {
            continue;
        }
        let Ok(ty) = entry.file_type() else { continue };
        let is_file = if ty.is_symlink() {
            entry.path().is_file()
        } else {
            ty.is_file()
        };
        if is_file {
            names.push(name.to_string());
        }
    }
    names.sort();
    crate::par::try_map_indexed(&names, 0, 32, |name| {
        use std::io::Read;
        let path = dir.join(name);
        let mut file = std::fs::File::open(&path).map_err(|e| format!("{}: {e}", path.display()))?;
        let meta = file.metadata().map_err(|e| format!("{}: {e}", path.display()))?;
        let size = meta.len();
        let mtime_ns = meta
            .modified()
            .ok()
            .and_then(|t| t.duration_since(std::time::UNIX_EPOCH).ok())
            .map_or(0, |d| d.as_nanos() as i128);
        let mut data = Vec::with_capacity(size as usize + 1);
        file.read_to_end(&mut data).map_err(|e| format!("{}: {e}", path.display()))?;
        let text = String::from_utf8(data).map_err(|e| format!("{}: invalid UTF-8: {e}", path.display()))?;
        let hash = *blake3::hash(text.as_bytes()).as_bytes();
        let closes = !(text.contains("side: consistent") && !text.contains("awards:"));
        if known.get(name).is_some_and(|h| *h == hash) {
            return Ok(YamlDirEntry {
                name: name.clone(),
                mtime_ns,
                size,
                hash,
                closes,
                cached: true,
                node: None,
                raw_text: None,
            });
        }
        match parse(&text) {
            Ok(node) => Ok(YamlDirEntry {
                name: name.clone(),
                mtime_ns,
                size,
                hash,
                closes,
                cached: false,
                node: Some(node),
                raw_text: None,
            }),
            Err(_) => Ok(YamlDirEntry {
                name: name.clone(),
                mtime_ns,
                size,
                hash,
                closes,
                cached: false,
                node: None,
                raw_text: Some(text),
            }),
        }
    })
}

#[cfg(test)]
mod tests {
    use super::*;

    fn s(x: &str) -> Node {
        Node::Str(x.to_string())
    }

    #[test]
    fn reads_the_usual_front_matter() {
        let text = "name: \"A: b\"\nprops: [t0, t1]\nrefs:\n  - {source: w, locator: \"19.2\"}\n  - link: a/b.md\n    n: 3\nnote: >-\n  one\n  two\n\n  three\nflag: yes\nnone:\nlast: 'it''s'";
        let Node::Map(m) = parse(text).unwrap() else { panic!() };
        assert_eq!(m[0], (s("name"), s("A: b")));
        assert_eq!(m[1].1, Node::Seq(vec![s("t0"), s("t1")]));
        assert_eq!(
            m[2].1,
            Node::Seq(vec![
                Node::Map(vec![(s("source"), s("w")), (s("locator"), s("19.2"))]),
                Node::Map(vec![(s("link"), s("a/b.md")), (s("n"), Node::Int(3))]),
            ])
        );
        assert_eq!(m[3].1, s("one two\nthree"));
        assert_eq!(m[4].1, Node::Bool(true));
        assert_eq!(m[5].1, Node::Null);
        assert_eq!(m[6].1, s("it's"));
    }

    #[test]
    fn declines_what_it_does_not_know() {
        for text in ["a: 1.0e+5", "a: .inf", "a: b # c", "a: &x b", "a:\tb", "a: 2001-01-01", "a: [b,\n  c]",
                     "a: 0x10", "a: 010", "a b: c", "a: |+\n  x", "a: \"\\U000000e9\"", "- - a", "a: {b: c: d}", "a: [b?]"] {
            assert!(parse(text).is_err(), "{text}");
        }
    }

    #[test]
    fn comments_floats_bigints_and_multiline_double_quoted() {
        let doc = "# header\na: 1.5\n# mid\nb: 5977008163217153974820971479040\nisbn: 0-486-68735-X\n\
                   desc: \"hello \\\n  \\ world\\nnext\"\n";
        let Node::Map(m) = parse(doc).unwrap() else { panic!() };
        assert_eq!(m[0], (s("a"), Node::Float(1.5)));
        assert_eq!(m[1], (s("b"), Node::BigInt("5977008163217153974820971479040".to_string())));
        assert_eq!(m[2], (s("isbn"), s("0-486-68735-X")));
        assert_eq!(m[3], (s("desc"), s("hello  world\nnext")));
    }

    #[test]
    fn unicode_escape_and_indented_folded_scalar() {
        assert_eq!(parse("a: \"T\\u2080\"").unwrap(), Node::Map(vec![(s("a"), s("T\u{2080}"))]));
        assert_eq!(
            parse("a: >-\n  foo\n    bar\n\n  baz\n").unwrap(),
            Node::Map(vec![(s("a"), s("foo\n  bar\n\nbaz"))])
        );
        assert_eq!(
            parse("notes: 'hello ''world''\n  second line\n\n  third'\nb: 1\n").unwrap(),
            Node::Map(vec![
                (s("notes"), s("hello 'world' second line\nthird")),
                (s("b"), Node::Int(1)),
            ])
        );
        assert_eq!(
            parse("a: hello\n  world\n\n  again\nb: 2\n").unwrap(),
            Node::Map(vec![
                (s("a"), s("hello world\nagain")),
                (s("b"), Node::Int(2)),
            ])
        );
    }

    #[test]
    fn literal_scalar_keeps_lines_and_the_last_break() {
        assert_eq!(parse("a: |\n  x\n   y\n\n  z\nb: 1").unwrap(),
                   Node::Map(vec![(s("a"), s("x\n y\n\nz\n")), (s("b"), Node::Int(1))]));
        assert_eq!(parse("a: |\n  x").unwrap(), Node::Map(vec![(s("a"), s("x"))]));
    }
}
