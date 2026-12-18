//! The site's fast Lean highlighter: a port of `lean_pages.highlight`'s regex fast path.
//!
//! Python's fast path tokenises a code block with one alternation (`_FAST_TOKEN_RE`) and falls
//! back to Pygments for anything it cannot handle exactly (attributes, block comments, strings,
//! keyword-prefixed identifiers). This module reproduces the fast path byte for byte and returns
//! `None` wherever Python would fall back, so the caller runs the Python fallback.
//!
//! Character classes that depend on Unicode (`\w`, `\d`, `\s`, `str.isidentifier`) follow
//! Python's definitions: ASCII is decided here, other characters by the caller's [`CharInfo`]
//! (the Python binding asks Python itself), so no Unicode table can drift from the interpreter's.

use rustc_hash::{FxHashMap as HashMap, FxHashSet as HashSet};

/// Python's `ch.isspace()`.
pub const SPACE: u8 = 1;
/// Python's `\w` (`ch.isalnum() or ch == "_"`).
pub const WORD: u8 = 2;
/// Python's `\d` (`ch.isdecimal()`).
pub const DECIMAL: u8 = 4;
/// May start a Python identifier (XID_Start or `_`).
pub const ID_START: u8 = 8;
/// May continue a Python identifier (XID_Continue).
pub const ID_CONTINUE: u8 = 16;

/// The flags above for a character.
pub trait CharInfo {
    fn flags(&self, c: char) -> u8;
}

/// ASCII flags; `None` for a character outside ASCII.
pub fn ascii_flags(c: char) -> Option<u8> {
    if !c.is_ascii() {
        return None;
    }
    let b = c as u8;
    let mut f = 0;
    if matches!(b, b'\t'..=b'\r' | 0x1c..=0x1f | b' ') {
        f |= SPACE;
    }
    if b.is_ascii_alphanumeric() || b == b'_' {
        f |= WORD | ID_CONTINUE;
    }
    if b.is_ascii_digit() {
        f |= DECIMAL;
    }
    if b.is_ascii_alphabetic() || b == b'_' {
        f |= ID_START;
    }
    Some(f)
}

/// A table of flags for non-ASCII characters, filled by the caller.
#[derive(Default, Clone)]
pub struct CharTable(pub HashMap<char, u8>);

impl CharInfo for CharTable {
    fn flags(&self, c: char) -> u8 {
        match ascii_flags(c) {
            Some(f) => f,
            None => *self
                .0
                .get(&c)
                .unwrap_or_else(|| panic!("no flags for {c:?}")),
        }
    }
}

fn name_first_no_us(c: char) -> bool {
    matches!(c,
        'a'..='z' | 'A'..='Z' | '\u{3b1}'..='\u{3ba}' | '\u{3bc}'..='\u{3c9}' | '\u{391}'..='\u{39f}'
        | '\u{3a1}' | '\u{3a4}'..='\u{3a9}' | '\u{3ca}'..='\u{3fb}' | '\u{1f00}'..='\u{1ffe}'
        | '\u{2100}'..='\u{214f}' | '\u{1d49c}'..='\u{1d59f}')
}

fn name_first(c: char) -> bool {
    c == '_' || name_first_no_us(c)
}

fn name_rest(c: char) -> bool {
    name_first(c)
        || matches!(c, '0'..='9' | '\'' | '!' | '?' | '\u{207f}'..='\u{2089}' | '\u{2090}'..='\u{209c}'
            | '\u{1d62}'..='\u{1d6a}')
}

/// markupsafe's escaping (`&<>"'`).
pub fn escape_into(out: &mut String, s: &str) {
    for c in s.chars() {
        match c {
            '&' => out.push_str("&amp;"),
            '<' => out.push_str("&lt;"),
            '>' => out.push_str("&gt;"),
            '"' => out.push_str("&#34;"),
            '\'' => out.push_str("&#39;"),
            _ => out.push(c),
        }
    }
}

/// The URL fragment for an anchor: `urllib.parse.quote(anchor, safe="._-'~")`.
pub fn fragment(anchor: &str) -> String {
    let mut out = String::with_capacity(anchor.len());
    for &b in anchor.as_bytes() {
        if b.is_ascii_alphanumeric() || b"._-'~".contains(&b) {
            out.push(b as char);
        } else {
            out.push_str(&format!("%{b:02X}"));
        }
    }
    out
}

/// Where identifiers go: our declarations (page and fragment, relative to the site root) and
/// Mathlib's (absolute URLs).
#[derive(Default)]
pub struct Resolver {
    pub decls: HashMap<String, String>,
    pub mathlib: HashMap<String, String>,
}

/// A resolved identifier: a path below the site root, or an absolute URL.
pub enum Target<'a> {
    Local(&'a str),
    Url(&'a str),
}

impl Resolver {
    /// `Site._lean_lookup`.
    pub fn lookup(&self, ident: &str, namespace: &str, opens: &[String]) -> Option<Target<'_>> {
        Scope::new(namespace, opens).lookup(self, ident, &mut String::new())
    }
}

/// The name prefixes under which an identifier is looked up at a namespace with opens: the
/// namespace and its parents (longest first), then the opens (last first), then none.
pub struct Scope {
    prefixes: Vec<String>,
}

impl Scope {
    pub fn new(namespace: &str, opens: &[String]) -> Self {
        let mut prefixes = Vec::new();
        if !namespace.is_empty() {
            let ns: Vec<&str> = namespace.split('.').collect();
            for k in (1..=ns.len()).rev() {
                prefixes.push(ns[..k].join(".") + ".");
            }
        }
        for o in opens.iter().rev() {
            prefixes.push(format!("{o}."));
        }
        prefixes.push(String::new());
        Scope { prefixes }
    }

    fn lookup<'r>(&self, r: &'r Resolver, ident: &str, buf: &mut String) -> Option<Target<'r>> {
        if let Some(rest) = ident.strip_prefix("_root_.") {
            if let Some(p) = r.decls.get(rest) {
                return Some(Target::Local(p));
            }
            return r.mathlib.get(rest).map(|u| Target::Url(u));
        }
        for p in &self.prefixes {
            buf.clear();
            buf.push_str(p);
            buf.push_str(ident);
            if let Some(t) = r.decls.get(buf.as_str()) {
                return Some(Target::Local(t));
            }
        }
        if r.mathlib.is_empty() {
            return None;
        }
        for p in &self.prefixes {
            buf.clear();
            buf.push_str(p);
            buf.push_str(ident);
            if let Some(u) = r.mathlib.get(buf.as_str()) {
                return Some(Target::Url(u));
            }
        }
        None
    }
}

/// Resolution within one code block: the scope's prefixes, and the identifiers seen so far.
struct Lookup<'a> {
    r: &'a Resolver,
    root: &'a str,
    scope: Scope,
    buf: String,
    seen: HashMap<String, Option<String>>,
}

impl<'a> Lookup<'a> {
    fn href(&mut self, ident: &str) -> Option<String> {
        if let Some(h) = self.seen.get(ident) {
            return h.clone();
        }
        let h = self
            .scope
            .lookup(self.r, ident, &mut self.buf)
            .map(|t| match t {
                Target::Local(p) => format!("{}{p}", self.root),
                Target::Url(u) => u.to_string(),
            });
        self.seen.insert(ident.to_string(), h.clone());
        h
    }
}

/// The highlighter's fixed tables, from Pygments' Lean 4 lexer (supplied by the caller).
pub struct Highlighter {
    word_kws: HashSet<String>,
    err_kws: HashSet<String>,
    /// operators and punctuation of more than one character, or whose first character starts a
    /// longer one: longest first
    complex_ops: Vec<String>,
    complex_first: HashSet<char>,
    simple_ops: HashSet<char>,
    pub resolver: Resolver,
}

impl Highlighter {
    pub fn new(
        word_kws: Vec<String>,
        err_kws: Vec<String>,
        ops: Vec<String>,
        resolver: Resolver,
    ) -> Self {
        let mut ops: Vec<String> = ops
            .into_iter()
            .collect::<HashSet<_>>()
            .into_iter()
            .collect();
        ops.sort_by(|a, b| b.chars().count().cmp(&a.chars().count()).then(a.cmp(b)));
        let prefix: HashSet<char> = ops
            .iter()
            .filter(|w| w.chars().count() > 1)
            .map(|w| w.chars().next().unwrap())
            .collect();
        let mut complex_ops = Vec::new();
        let mut simple_ops = HashSet::default();
        for w in ops {
            let mut cs = w.chars();
            let c = cs.next().unwrap();
            if cs.next().is_none() && !prefix.contains(&c) {
                simple_ops.insert(c);
            } else {
                complex_ops.push(w);
            }
        }
        let complex_first = complex_ops
            .iter()
            .map(|w| w.chars().next().unwrap())
            .collect();
        Highlighter {
            complex_first,
            word_kws: word_kws.into_iter().collect(),
            err_kws: err_kws.into_iter().collect(),
            complex_ops,
            simple_ops,
            resolver,
        }
    }

    fn is_kw(&self, w: &str) -> bool {
        self.word_kws.contains(w) || self.err_kws.contains(w)
    }

    /// Python's `_FAST_FALLBACK_RE.search(code)`:
    /// `@\[|/-|"|\w#|\?[a-z][\w']*:\.|\.\?[a-z][\w']*:`.
    fn needs_fallback(&self, code: &str, info: &impl CharInfo) -> bool {
        if code.contains("@[") || code.contains("/-") || code.contains('"') {
            return true;
        }
        let cs: Vec<char> = code.chars().collect();
        let word = |c: char| info.flags(c) & WORD != 0;
        for (i, &c) in cs.iter().enumerate() {
            if c == '#' && i > 0 && word(cs[i - 1]) {
                return true;
            }
            if c == '?' && i + 1 < cs.len() && cs[i + 1].is_ascii_lowercase() {
                let mut j = i + 2;
                while j < cs.len() && (word(cs[j]) || cs[j] == '\'') {
                    j += 1;
                }
                if j < cs.len() && cs[j] == ':' {
                    // `\?[a-z][\w']*:\.`, backtracking over the run cannot find another ':'
                    if j + 1 < cs.len() && cs[j + 1] == '.' {
                        return true;
                    }
                    if i > 0 && cs[i - 1] == '.' {
                        return true;
                    }
                }
            }
        }
        false
    }

    /// Python's `str.isidentifier()`.
    fn is_identifier(s: &str, info: &impl CharInfo) -> bool {
        let mut cs = s.chars();
        match cs.next() {
            None => false,
            Some(c) => {
                info.flags(c) & ID_START != 0 && cs.all(|c| info.flags(c) & ID_CONTINUE != 0)
            }
        }
    }

    /// Does a name segment that is not an identifier start with a keyword (`_FAST_KW_PREFIX_RE`)?
    fn kw_prefixed(&self, seg: &str) -> bool {
        let end = seg
            .bytes()
            .position(|b| !(b.is_ascii_alphabetic() || b == b'_'))
            .unwrap_or(seg.len());
        end > 0 && self.is_kw(&seg[..end])
    }

    fn push_name(out: &mut String, v: &str) {
        if v.contains('\'') {
            escape_into(out, v)
        } else {
            out.push_str(v)
        }
    }

    fn push_link(&self, out: &mut String, href: Option<String>, self_href: Option<&str>, v: &str) {
        match href {
            Some(h) if Some(h.as_str()) != self_href => {
                out.push_str("<a href=\"");
                escape_into(out, &h);
                out.push_str("\">");
                Self::push_name(out, v);
                out.push_str("</a>");
            }
            _ => Self::push_name(out, v),
        }
    }

    /// `lean_pages.highlight`'s fast path; `None` where Python falls back to Pygments.
    pub fn highlight(
        &self,
        code: &str,
        root: &str,
        namespace: &str,
        opens: &[String],
        self_href: Option<&str>,
        info: &impl CharInfo,
    ) -> Option<String> {
        if self.needs_fallback(code, info) {
            return None;
        }
        let normalised;
        let code = if code.contains('\r') {
            normalised = code.replace("\r\n", "\n").replace('\r', "\n");
            normalised.as_str()
        } else {
            code
        };
        let mut lk = Lookup {
            r: &self.resolver,
            root,
            scope: Scope::new(namespace, opens),
            buf: String::new(),
            seen: HashMap::default(),
        };
        let cs: Vec<(usize, char)> = code.char_indices().collect();
        let n = cs.len();
        let byte = |k: usize| if k < n { cs[k].0 } else { code.len() };
        let mut out = String::with_capacity(code.len() * 2);
        let mut i = 0;
        while i < n {
            let c = cs[i].1;
            // 1: a dotted name
            if name_first_no_us(c) {
                let mut j = i + 1;
                loop {
                    while j < n && name_rest(cs[j].1) {
                        j += 1;
                    }
                    if j + 1 < n && cs[j].1 == '.' && name_first_no_us(cs[j + 1].1) {
                        j += 2;
                    } else {
                        break;
                    }
                }
                let v = &code[byte(i)..byte(j)];
                i = j;
                if !v.contains('.') {
                    if self.word_kws.contains(v) {
                        out.push_str("<span class=\"lk\">");
                        out.push_str(v);
                        out.push_str("</span>");
                        continue;
                    }
                    if self.err_kws.contains(v) {
                        out.push_str(v);
                        continue;
                    }
                    if !Self::is_identifier(v, info) && self.kw_prefixed(v) {
                        return None;
                    }
                    let href = lk.href(v);
                    self.push_link(&mut out, href, self_href, v);
                    continue;
                }
                let segs: Vec<&str> = v.split('.').collect();
                for seg in &segs {
                    if self.is_kw(seg) || (!Self::is_identifier(seg, info) && self.kw_prefixed(seg))
                    {
                        return None;
                    }
                }
                let mut found = None;
                let mut head_len = v.len();
                for k in (1..=segs.len()).rev() {
                    let head = segs[..k].join(".");
                    head_len = head.len();
                    if let Some(h) = lk.href(&head) {
                        found = Some(h);
                        break;
                    }
                }
                match found {
                    Some(h) if Some(h.as_str()) != self_href => {
                        out.push_str("<a href=\"");
                        escape_into(&mut out, &h);
                        out.push_str("\">");
                        Self::push_name(&mut out, &v[..head_len]);
                        out.push_str("</a>");
                        Self::push_name(&mut out, &v[head_len..]);
                    }
                    _ => Self::push_name(&mut out, v),
                }
                continue;
            }
            // 2: an operator of one character that starts no longer one
            if self.simple_ops.contains(&c) {
                out.push_str("<span class=\"lo\">");
                escape_into(&mut out, &code[byte(i)..byte(i + 1)]);
                out.push_str("</span>");
                i += 1;
                continue;
            }
            let rest = &code[byte(i)..];
            // 3: a line comment
            if rest.starts_with("--") {
                let end = rest.find('\n').unwrap_or(rest.len());
                out.push_str("<span class=\"lc\">");
                escape_into(&mut out, &rest[..end]);
                out.push_str("</span>");
                i += rest[..end].chars().count();
                continue;
            }
            // 4: the longest operator here
            if self.complex_first.contains(&c) {
                if let Some(op) = self
                    .complex_ops
                    .iter()
                    .find(|w| rest.starts_with(w.as_str()))
                {
                    out.push_str("<span class=\"lo\">");
                    escape_into(&mut out, op);
                    out.push_str("</span>");
                    i += op.chars().count();
                    continue;
                }
            }
            // 5: a number
            let dec = |k: usize| k < n && info.flags(cs[k].1) & DECIMAL != 0;
            if dec(i) {
                let mut j = i;
                while dec(j) {
                    j += 1;
                }
                let after_dot = i > 0 && cs[i - 1].1 == '.';
                if !after_dot && j < n && cs[j].1 == '.' {
                    j += 1;
                    while dec(j) {
                        j += 1;
                    }
                    if j < n && (cs[j].1 == 'e' || cs[j].1 == 'E') {
                        let mut k = j + 1;
                        if k < n && (cs[k].1 == '+' || cs[k].1 == '-') {
                            k += 1;
                        }
                        if dec(k) {
                            while dec(k) {
                                k += 1;
                            }
                            j = k;
                        }
                    }
                }
                out.push_str("<span class=\"ln\">");
                out.push_str(&code[byte(i)..byte(j)]);
                out.push_str("</span>");
                i = j;
                continue;
            }
            // 6: a quoted name
            if c == '`' {
                let s = if i + 1 < n && cs[i + 1].1 == '`' && i + 2 < n && name_first(cs[i + 2].1) {
                    Some(i + 2)
                } else if i + 1 < n && name_first(cs[i + 1].1) {
                    Some(i + 1)
                } else {
                    None
                };
                if let Some(s) = s {
                    let mut j = s + 1;
                    loop {
                        while j < n && name_rest(cs[j].1) {
                            j += 1;
                        }
                        if j + 1 < n && cs[j].1 == '.' && name_first(cs[j + 1].1) {
                            j += 2;
                        } else {
                            break;
                        }
                    }
                    out.push_str("<span class=\"ls\">");
                    escape_into(&mut out, &code[byte(i)..byte(j)]);
                    out.push_str("</span>");
                    i = j;
                    continue;
                }
            }
            // 7: `?x:` (a named argument)
            if c == '?' && i + 1 < n && cs[i + 1].1.is_ascii_lowercase() {
                let mut j = i + 2;
                while j < n && (info.flags(cs[j].1) & WORD != 0 || cs[j].1 == '\'') {
                    j += 1;
                }
                if j < n && cs[j].1 == ':' {
                    let v = &code[byte(i)..byte(j + 1)];
                    let href = lk.href(v);
                    self.push_link(&mut out, href, self_href, v);
                    i = j + 1;
                    continue;
                }
            }
            // 8: any other character but white space
            if info.flags(c) & SPACE == 0 {
                out.push_str("<span class=\"lo\">");
                escape_into(&mut out, &code[byte(i)..byte(i + 1)]);
                out.push_str("</span>");
            } else {
                out.push(c);
            }
            i += 1;
        }
        let trimmed = out.trim_end_matches('\n').len();
        out.truncate(trimmed);
        Some(out)
    }
}
