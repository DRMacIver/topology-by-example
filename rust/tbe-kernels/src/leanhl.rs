//! The site's fast Lean highlighter: a port of `lean_pages.highlight`'s regex fast path.
//!
//! Python's fast path tokenises a code block with one alternation (`_FAST_TOKEN_RE`) and falls
//! back to Pygments for anything it cannot handle exactly. This module reproduces the fast path
//! byte for byte, and for the commonest reasons Python falls back (block comments, docstrings,
//! strings and attributes) follows Pygments' Lean 4 lexer itself. It returns `None` wherever it
//! does neither (keyword-prefixed identifiers, constructs never closed, keywords that Pygments
//! would not read as keywords), so the caller runs the Python highlighter.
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

pub(crate) fn name_first_no_us(c: char) -> bool {
    matches!(c,
        'a'..='z' | 'A'..='Z' | '\u{3b1}'..='\u{3ba}' | '\u{3bc}'..='\u{3c9}' | '\u{391}'..='\u{39f}'
        | '\u{3a1}' | '\u{3a4}'..='\u{3a9}' | '\u{3ca}'..='\u{3fb}' | '\u{1f00}'..='\u{1ffe}'
        | '\u{2100}'..='\u{214f}' | '\u{1d49c}'..='\u{1d59f}')
}

pub(crate) fn name_first(c: char) -> bool {
    c == '_' || name_first_no_us(c)
}

pub(crate) fn name_rest(c: char) -> bool {
    name_first(c)
        || matches!(c, '0'..='9' | '\'' | '!' | '?' | '\u{207f}'..='\u{2089}' | '\u{2090}'..='\u{209c}'
            | '\u{1d62}'..='\u{1d6a}')
}

/// Find the first byte in `b` that needs HTML escaping (`&`, `<`, `>`, `"`, `'`), using 16-byte
/// SIMD on aarch64 (NEON) and x86_64 (baseline SSE2).
#[inline]
pub fn find_escape_byte(b: &[u8]) -> Option<usize> {
    let len = b.len();
    let mut pos = 0usize;

    #[cfg(target_arch = "aarch64")]
    if len >= 16 {
        unsafe {
            use std::arch::aarch64::*;
            let ptr = b.as_ptr();
            let v_amp = vdupq_n_u8(b'&');
            let v_lt = vdupq_n_u8(b'<');
            let v_gt = vdupq_n_u8(b'>');
            let v_dq = vdupq_n_u8(b'"');
            let v_sq = vdupq_n_u8(b'\'');
            const WEIGHTS: [u8; 16] = [1, 2, 4, 8, 16, 32, 64, 128, 1, 2, 4, 8, 16, 32, 64, 128];
            let weights = vld1q_u8(WEIGHTS.as_ptr());
            while pos + 16 <= len {
                let v = vld1q_u8(ptr.add(pos));
                let m = vorrq_u8(
                    vorrq_u8(vceqq_u8(v, v_amp), vceqq_u8(v, v_lt)),
                    vorrq_u8(
                        vorrq_u8(vceqq_u8(v, v_gt), vceqq_u8(v, v_dq)),
                        vceqq_u8(v, v_sq),
                    ),
                );
                if vmaxvq_u8(m) != 0 {
                    let masked = vandq_u8(m, weights);
                    let lo = vaddv_u8(vget_low_u8(masked)) as u32;
                    let hi = vaddv_u8(vget_high_u8(masked)) as u32;
                    let mask = lo | (hi << 8);
                    return Some(pos + mask.trailing_zeros() as usize);
                }
                pos += 16;
            }
        }
    }

    #[cfg(target_arch = "x86_64")]
    if len >= 16 {
        unsafe {
            use std::arch::x86_64::*;
            let ptr = b.as_ptr();
            let v_amp = _mm_set1_epi8(b'&' as i8);
            let v_lt = _mm_set1_epi8(b'<' as i8);
            let v_gt = _mm_set1_epi8(b'>' as i8);
            let v_dq = _mm_set1_epi8(b'"' as i8);
            let v_sq = _mm_set1_epi8(b'\'' as i8);
            while pos + 16 <= len {
                let v = _mm_loadu_si128(ptr.add(pos) as *const __m128i);
                let m = _mm_or_si128(
                    _mm_or_si128(_mm_cmpeq_epi8(v, v_amp), _mm_cmpeq_epi8(v, v_lt)),
                    _mm_or_si128(
                        _mm_or_si128(_mm_cmpeq_epi8(v, v_gt), _mm_cmpeq_epi8(v, v_dq)),
                        _mm_cmpeq_epi8(v, v_sq),
                    ),
                );
                let mask = _mm_movemask_epi8(m) as u32;
                if mask != 0 {
                    return Some(pos + mask.trailing_zeros() as usize);
                }
                pos += 16;
            }
        }
    }

    while pos < len {
        if matches!(b[pos], b'&' | b'<' | b'>' | b'"' | b'\'') {
            return Some(pos);
        }
        pos += 1;
    }
    None
}

/// markupsafe's escaping (`&<>"'`).
#[inline]
pub fn escape_into(out: &mut String, s: &str) {
    let b = s.as_bytes();
    if b.len() < 16 {
        let mut from = 0;
        for (i, &x) in b.iter().enumerate() {
            let rep = match x {
                b'&' => "&amp;",
                b'<' => "&lt;",
                b'>' => "&gt;",
                b'"' => "&#34;",
                b'\'' => "&#39;",
                _ => continue,
            };
            out.push_str(&s[from..i]);
            out.push_str(rep);
            from = i + 1;
        }
        out.push_str(&s[from..]);
        return;
    }
    let mut from = 0;
    while let Some(rel) = find_escape_byte(&b[from..]) {
        let i = from + rel;
        if i > from {
            out.push_str(&s[from..i]);
        }
        let rep = match b[i] {
            b'&' => "&amp;",
            b'<' => "&lt;",
            b'>' => "&gt;",
            b'"' => "&#34;",
            _ => "&#39;",
        };
        out.push_str(rep);
        from = i + 1;
    }
    out.push_str(&s[from..]);
}

/// Append the URL fragment for an anchor (`urllib.parse.quote(anchor, safe="._-'~")`) into `out`.
pub fn fragment_into(out: &mut String, anchor: &str) {
    const HEX: &[u8; 16] = b"0123456789ABCDEF";
    out.reserve(anchor.len());
    for &b in anchor.as_bytes() {
        if b.is_ascii_alphanumeric() || matches!(b, b'.' | b'_' | b'-' | b'\'' | b'~') {
            out.push(b as char);
        } else {
            out.push('%');
            out.push(HEX[(b >> 4) as usize] as char);
            out.push(HEX[(b & 0xF) as usize] as char);
        }
    }
}

/// The URL fragment for an anchor: `urllib.parse.quote(anchor, safe="._-'~")`.
pub fn fragment(anchor: &str) -> String {
    let mut out = String::with_capacity(anchor.len());
    fragment_into(&mut out, anchor);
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

    /// The first of the scope's names for `ident` that `table` has.
    fn lookup_in<'r>(&self, table: &'r HashMap<String, String>, ident: &str, buf: &mut String) -> Option<&'r str> {
        for p in &self.prefixes {
            buf.clear();
            buf.push_str(p);
            buf.push_str(ident);
            if let Some(t) = table.get(buf.as_str()) {
                return Some(t);
            }
        }
        None
    }

    pub(crate) fn lookup<'r>(&self, r: &'r Resolver, ident: &str, buf: &mut String) -> Option<Target<'r>> {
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

/// A resolved identifier as a code block prints it.
struct Href {
    /// the address (below the page's root, or absolute)
    raw: Box<str>,
    /// `<a href="...">`, escaped
    open: Box<str>,
    /// whether a scan of the page reads the address off the tag as it is here (printable ASCII,
    /// and not the address of a page's landmark)
    plain: bool,
    /// generation of `Session::dedup_gen` when `raw` was already recorded in `dedup_seen`
    noted_gen: u32,
}

/// The links of a highlighted block, noted as they are written: what a scan of the block for
/// the site check would find in it (`htmlscan`), without the scan.
#[derive(Default)]
pub struct Links {
    /// each link's address and the offset of its tag in the block
    pub at: Vec<(String, u32)>,
    /// whether a scan may be spared the block: none of its addresses is unusual
    pub plain: bool,
}

/// Cached resolutions for identifiers that do not depend on the current `namespace` (all
/// Mathlib-only identifiers and non-library names when `namespace` has no prefix in Mathlib),
/// keyed by `(root, opens)` so switching between 6,500+ module namespaces keeps the cache hot.
struct OpensCache {
    root: String,
    opens: Vec<String>,
    scope: Scope,
    seen: HashMap<Box<str>, u32>,
}

/// What a thread remembers between code blocks: the identifiers resolved at the last scope (a
/// page root, a namespace and its opens), plus a small multi-scope cache keyed by `(root, opens)`
/// for namespace-independent identifiers so module-to-module switches stay warm. A session is for
/// one [`Highlighter`]: it forgets everything when given to another.
#[derive(Default)]
pub struct Session {
    highlighter: usize,
    root: String,
    namespace: String,
    opens: Vec<String>,
    scope: Option<Scope>,
    ns_in_mathlib: bool,
    opens_caches: Vec<OpensCache>,
    active_opens: usize,
    buf: String,
    /// the identifiers asked about at the current full scope, each with its index in `hrefs`
    /// (or `u32::MAX` for none)
    seen: HashMap<Box<str>, u32>,
    hrefs: Vec<Href>,
    dots: Vec<usize>,
    /// optional per-directory link deduplication (`compact_links == 2 && !check_scan`)
    dedup_active: bool,
    dedup_dir: String,
    dedup_gen: u32,
    dedup_seen: HashSet<Box<str>>,
}

/// Maximum number of `(root, opens)` caches kept per session.
const MAX_OPENS_CACHES: usize = 16;

/// More identifiers than this at one scope and the session starts again (a bound on its memory).
const SESSION_LIMIT: usize = 1 << 16;

impl Session {
    /// Enable per-directory link deduplication for `dir`, or disable it with `None`.
    pub fn set_dedup_dir(&mut self, dir: Option<&str>) {
        match dir {
            Some(d) => {
                if !self.dedup_active || self.dedup_dir != d {
                    self.dedup_dir.clear();
                    self.dedup_dir.push_str(d);
                    self.dedup_seen.clear();
                    self.dedup_gen = self.dedup_gen.wrapping_add(1);
                    if self.dedup_gen == 0 {
                        self.dedup_gen = 1;
                        for h in self.hrefs.iter_mut() {
                            h.noted_gen = 0;
                        }
                    }
                    self.dedup_active = true;
                }
            }
            None => {
                self.dedup_active = false;
            }
        }
    }

    fn enter(&mut self, highlighter: usize, tails: &Tails, root: &str, namespace: &str, opens: &[String]) {
        if self.highlighter != highlighter || self.hrefs.len() > SESSION_LIMIT {
            self.highlighter = highlighter;
            self.scope = None;
            self.seen.clear();
            self.hrefs.clear();
            self.opens_caches.clear();
            self.active_opens = 0;
        }
        if self.scope.is_some()
            && self.root == root
            && self.namespace == namespace
            && self.opens == opens
        {
            if self.seen.len() > SESSION_LIMIT {
                self.seen.clear();
            }
            return;
        }
        let same_root_opens = self.scope.is_some() && self.root == root && self.opens == opens;
        self.root.clear();
        self.root.push_str(root);
        self.namespace.clear();
        self.namespace.push_str(namespace);
        self.opens.clear();
        self.opens.extend(opens.iter().cloned());
        let scope = Scope::new(namespace, opens);
        // Does any prefix of `namespace` exist as a prefix in Mathlib? (Almost always false for
        // `TopologyByExample.*` namespaces, letting non-library identifiers hit `opens_caches`.)
        let n_ns = if namespace.is_empty() {
            0
        } else {
            namespace.bytes().filter(|&b| b == b'.').count() + 1
        };
        self.ns_in_mathlib = scope.prefixes[..n_ns]
            .iter()
            .any(|p| tails.mathlib_prefixes.contains(p.as_str()));
        self.scope = Some(scope);
        self.seen.clear();
        if !same_root_opens {
            if let Some(pos) = self
                .opens_caches
                .iter()
                .position(|c| c.root == root && c.opens == opens)
            {
                self.active_opens = pos;
            } else {
                if self.opens_caches.len() >= MAX_OPENS_CACHES {
                    self.opens_caches.remove(0);
                }
                self.opens_caches.push(OpensCache {
                    root: root.to_owned(),
                    opens: opens.to_vec(),
                    scope: Scope::new("", opens),
                    seen: HashMap::default(),
                });
                self.active_opens = self.opens_caches.len() - 1;
            }
        }
    }

    /// Push a resolved [`Target`] into `self.hrefs`, returning its index.
    fn push_target(&mut self, t: Target<'_>) -> u32 {
        let raw: Box<str> = match t {
            Target::Local(p) => {
                let mut s = String::with_capacity(self.root.len() + p.len());
                s.push_str(&self.root);
                s.push_str(p);
                s.into()
            }
            Target::Url(u) => u.into(),
        };
        let mut open = String::with_capacity(raw.len() + 11);
        open.push_str("<a href=\"");
        escape_into(&mut open, &raw);
        open.push_str("\">");
        let plain = raw.bytes().all(|b| (0x20..0x7f).contains(&b)) && &*raw != "#main";
        let k = self.hrefs.len() as u32;
        self.hrefs.push(Href { raw, open: open.into(), plain, noted_gen: 0 });
        k
    }

    /// Where `ident` goes at the session's scope, returning its index into `self.hrefs` if any.
    #[inline]
    fn href_idx(&mut self, hl: &Highlighter, tails: &Tails, ident: &str) -> Option<usize> {
        let root_pref = ident.starts_with("_root_.");
        if !root_pref {
            let h = hash_of(ident);
            let (may_ours, may_math) = tails.may_contain_split(h);
            if !may_ours && !may_math {
                return None;
            }
            if !self.ns_in_mathlib {
                if !may_ours {
                    // Guaranteed not in `ours`: resolve directly from the persistent `(root, opens)` cache
                    // without ever touching the multi-MB `tails.ours` HashSet.
                    let oc_idx = self.active_opens;
                    if let Some(&k) = self.opens_caches[oc_idx].seen.get(ident) {
                        return (k != u32::MAX).then_some(k as usize);
                    }
                    let target = if tails.mathlib.contains(&h) {
                        self.opens_caches[oc_idx]
                            .scope
                            .lookup_in(&hl.resolver.mathlib, ident, &mut self.buf)
                            .map(Target::Url)
                    } else {
                        None
                    };
                    let k = match target {
                        Some(t) => self.push_target(t),
                        None => u32::MAX,
                    };
                    let seen = &mut self.opens_caches[oc_idx].seen;
                    if seen.len() < SESSION_LIMIT {
                        seen.insert(ident.into(), k);
                    }
                    return (k != u32::MAX).then_some(k as usize);
                }
                // Check the hot per-module `self.seen` cache BEFORE touching `tails.ours` or `tails.mathlib`.
                if let Some(&k) = self.seen.get(ident) {
                    return (k != u32::MAX).then_some(k as usize);
                }
                let in_ours = tails.ours.contains(&h);
                if !in_ours {
                    // Bloom false positive for `ours`: share Mathlib lookup across modules via `opens_caches`,
                    // and also memoize in `self.seen` so repeat occurrences in this module never re-probe `tails.ours`.
                    let oc_idx = self.active_opens;
                    let k = if let Some(&k) = self.opens_caches[oc_idx].seen.get(ident) {
                        k
                    } else {
                        let target = if may_math && tails.mathlib.contains(&h) {
                            self.opens_caches[oc_idx]
                                .scope
                                .lookup_in(&hl.resolver.mathlib, ident, &mut self.buf)
                                .map(Target::Url)
                        } else {
                            None
                        };
                        let k = match target {
                            Some(t) => self.push_target(t),
                            None => u32::MAX,
                        };
                        let seen = &mut self.opens_caches[oc_idx].seen;
                        if seen.len() < SESSION_LIMIT {
                            seen.insert(ident.into(), k);
                        }
                        k
                    };
                    self.seen.insert(ident.into(), k);
                    return (k != u32::MAX).then_some(k as usize);
                }
                let scope = self.scope.as_ref().expect("a session is entered before it is asked");
                let r = &hl.resolver;
                let target = if let Some(hit) = scope.lookup_in(&r.decls, ident, &mut self.buf) {
                    Some(Target::Local(hit))
                } else if may_math && tails.mathlib.contains(&h) {
                    scope.lookup_in(&r.mathlib, ident, &mut self.buf).map(Target::Url)
                } else {
                    None
                };
                let k = match target {
                    Some(t) => self.push_target(t),
                    None => u32::MAX,
                };
                self.seen.insert(ident.into(), k);
                return (k != u32::MAX).then_some(k as usize);
            }
            if let Some(&k) = self.seen.get(ident) {
                return (k != u32::MAX).then_some(k as usize);
            }
            let in_ours = may_ours && tails.ours.contains(&h);
            let in_mathlib = may_math && tails.mathlib.contains(&h);
            if !in_ours && !in_mathlib {
                self.seen.insert(ident.into(), u32::MAX);
                return None;
            }
            let scope = self.scope.as_ref().expect("a session is entered before it is asked");
            let r = &hl.resolver;
            let target = if in_ours {
                if let Some(hit) = scope.lookup_in(&r.decls, ident, &mut self.buf) {
                    Some(Target::Local(hit))
                } else if in_mathlib {
                    scope.lookup_in(&r.mathlib, ident, &mut self.buf).map(Target::Url)
                } else {
                    None
                }
            } else {
                scope.lookup_in(&r.mathlib, ident, &mut self.buf).map(Target::Url)
            };
            let k = match target {
                Some(t) => self.push_target(t),
                None => u32::MAX,
            };
            self.seen.insert(ident.into(), k);
            return (k != u32::MAX).then_some(k as usize);
        }
        if let Some(&k) = self.seen.get(ident) {
            return (k != u32::MAX).then_some(k as usize);
        }
        let scope = self.scope.as_ref().expect("a session is entered before it is asked");
        let target = scope.lookup(&hl.resolver, ident, &mut self.buf);
        let k = match target {
            Some(t) => self.push_target(t),
            None => u32::MAX,
        };
        self.seen.insert(ident.into(), k);
        (k != u32::MAX).then_some(k as usize)
    }

    /// Record link `k` (if not self_href) into `links` (respecting `dedup_active`) and emit `<a href="...">`.
    #[inline]
    fn emit_link_open(
        &mut self,
        k: usize,
        self_href: Option<&str>,
        out: &mut String,
        links: &mut Option<&mut Links>,
        block: usize,
        allow_dedup: bool,
    ) -> bool {
        let h = &mut self.hrefs[k];
        if Some(&*h.raw) == self_href {
            return false;
        }
        if let Some(links) = links {
            links.plain &= h.plain;
            let skip = allow_dedup
                && self.dedup_active
                && !h.raw.is_empty()
                && !h.raw.starts_with('#')
                && !h.raw.starts_with('?')
                && (h.noted_gen == self.dedup_gen || {
                    h.noted_gen = self.dedup_gen;
                    !self.dedup_seen.insert(h.raw.clone())
                });
            if !skip {
                links.at.push((h.raw.to_string(), (out.len() - block) as u32));
            }
        }
        out.push_str(&h.open);
        true
    }
}

/// What the highlighter knows of an ASCII character.
const A_NAME_FIRST: u8 = 1; // a letter
const A_NAME_REST: u8 = 2; // a letter, `_`, a digit, `'`, `!`, `?`
const A_SIMPLE_OP: u8 = 4;
const A_COMPLEX_FIRST: u8 = 8;
const A_SPACE: u8 = 16;
const A_WORD: u8 = 32;
const A_DIGIT: u8 = 64;

/// Hash sets of every declaration tail in our library and Mathlib, fronted by a compact
/// cache-line-interleaved 2-bit split Bloom filter `(ours_word, mathlib_word)` so both
/// unresolved local variables and Mathlib-only names are classified in one L2-cached read without
/// touching either multi-MB `HashSet`.
struct Tails {
    bloom: Box<[(u64, u64)]>,
    mask: usize,
    ours: HashSet<u64>,
    mathlib: HashSet<u64>,
    /// Dot-terminated prefixes (e.g. `"Set."`, `"Filter."`) of all keys in `Resolver::mathlib`.
    mathlib_prefixes: HashSet<Box<str>>,
}

impl Tails {
    fn build(r: &Resolver) -> Self {
        let ours = tails(r.decls.keys());
        let mathlib = tails(r.mathlib.keys());
        let mut mathlib_prefixes: HashSet<Box<str>> = HashSet::default();
        for name in r.mathlib.keys() {
            for (k, _) in name.match_indices('.') {
                let p = &name[..=k];
                if !mathlib_prefixes.contains(p) {
                    mathlib_prefixes.insert(p.into());
                }
            }
        }
        let max_side = ours.len().max(mathlib.len());
        // ~16 bits per tail per side, capped at 2M bits/side (512 KB total for L2 fit).
        let bits = (max_side.saturating_mul(16)).clamp(1024, 1 << 21).next_power_of_two();
        let mut bloom = vec![(0u64, 0u64); bits >> 6].into_boxed_slice();
        let mask = bits - 1;
        for &h in &ours {
            let b1 = (h as usize) & mask;
            let b2 = ((h >> 24) as usize) & mask;
            bloom[b1 >> 6].0 |= 1u64 << (b1 & 63);
            bloom[b2 >> 6].0 |= 1u64 << (b2 & 63);
        }
        for &h in &mathlib {
            let b1 = (h as usize) & mask;
            let b2 = ((h >> 24) as usize) & mask;
            bloom[b1 >> 6].1 |= 1u64 << (b1 & 63);
            bloom[b2 >> 6].1 |= 1u64 << (b2 & 63);
        }
        Self { bloom, mask, ours, mathlib, mathlib_prefixes }
    }

    #[inline]
    fn may_contain_split(&self, h: u64) -> (bool, bool) {
        let b1 = (h as usize) & self.mask;
        let m1 = 1u64 << (b1 & 63);
        let (o1, x1) = self.bloom[b1 >> 6];
        let o_ok = (o1 & m1) != 0;
        let x_ok = (x1 & m1) != 0;
        if !o_ok && !x_ok {
            return (false, false);
        }
        let b2 = ((h >> 24) as usize) & self.mask;
        let m2 = 1u64 << (b2 & 63);
        let (o2, x2) = self.bloom[b2 >> 6];
        (o_ok && (o2 & m2) != 0, x_ok && (x2 & m2) != 0)
    }

    #[inline]
    fn may_contain(&self, h: u64) -> bool {
        let (o, m) = self.may_contain_split(h);
        o || m
    }
}

/// The highlighter's fixed tables, from Pygments' Lean 4 lexer (supplied by the caller).
pub struct Highlighter {
    /// which highlighter this is, for a [`Session`]
    id: usize,
    /// the keywords: 1 for a word keyword, 2 for one Pygments marks as an error
    kws: HashMap<Box<str>, u8>,
    /// for each ASCII first character of a keyword, the lengths (under 64) keywords that begin
    /// with it have, one bit each; all of them if a keyword is longer, none if none begins so
    kw_lengths: [u64; 128],
    /// what each ASCII character is (the `A_` flags)
    ascii: [u8; 128],
    /// operators and punctuation of more than one character, or whose first character starts a
    /// longer one: longest first, by their first character where it is ASCII, paired with pre-escaped HTML
    complex_ascii: Vec<Vec<(Box<str>, Box<str>)>>,
    complex_other: HashMap<char, Vec<(Box<str>, Box<str>)>>,
    simple_other_html: HashMap<char, Box<str>>,
    /// `<span class="lo">c</span>` for each ASCII character `c`
    lo_html: Vec<Box<str>>,
    /// a hash of every name that a declaration's name ends with after a dot (or is), and the
    /// same of Mathlib's: an identifier that is none of them resolves to nothing at any scope
    tails: std::sync::OnceLock<Tails>,
    pub resolver: Resolver,
}

fn hash_of(s: &str) -> u64 {
    use std::hash::{Hash, Hasher};
    let mut h = rustc_hash::FxHasher::default();
    s.hash(&mut h);
    h.finish()
}

/// [`hash_of`] every name that a name of `names` ends with after a dot, or is.
fn tails<'a>(names: impl Iterator<Item = &'a String>) -> HashSet<u64> {
    let mut out = HashSet::default();
    for name in names {
        out.insert(hash_of(name));
        for (k, _) in name.match_indices('.') {
            out.insert(hash_of(&name[k + 1..]));
        }
    }
    out
}

#[inline]
fn char_at(code: &str, i: usize) -> (char, usize) {
    let b = code.as_bytes()[i];
    if b < 0x80 {
        (b as char, 1)
    } else {
        let c = code[i..].chars().next().unwrap();
        (c, c.len_utf8())
    }
}

#[inline]
fn push_name_pure(out: &mut String, v: &str, pure: bool) {
    if pure || memchr::memchr(b'\'', v.as_bytes()).is_none() {
        out.push_str(v);
    } else {
        escape_into(out, v);
    }
}

#[allow(clippy::too_many_arguments)]
#[inline]
fn push_link_idx(
    session: &mut Session,
    out: &mut String,
    idx: Option<usize>,
    self_href: Option<&str>,
    v: &str,
    pure: bool,
    links: &mut Option<&mut Links>,
    start: usize,
    allow_dedup: bool,
) {
    if let Some(k) = idx {
        if session.emit_link_open(k, self_href, out, links, start, allow_dedup) {
            push_name_pure(out, v, pure);
            out.push_str("</a>");
            return;
        }
    }
    push_name_pure(out, v, pure);
}

enum RunResult {
    Done,
    Fallback,
    RetryPygments,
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
        let mut ascii = [0u8; 128];
        for (b, f) in ascii.iter_mut().enumerate() {
            let c = b as u8 as char;
            if name_first_no_us(c) {
                *f |= A_NAME_FIRST;
            }
            if name_rest(c) {
                *f |= A_NAME_REST;
            }
            let flags = ascii_flags(c).unwrap();
            if flags & SPACE != 0 {
                *f |= A_SPACE;
            }
            if flags & WORD != 0 {
                *f |= A_WORD;
            }
            if flags & DECIMAL != 0 {
                *f |= A_DIGIT;
            }
        }
        let make_lo_html = |op: &str| -> Box<str> {
            let mut s = String::with_capacity(op.len() + 26);
            s.push_str("<span class=\"lo\">");
            escape_into(&mut s, op);
            s.push_str("</span>");
            s.into()
        };
        let mut complex_ascii: Vec<Vec<(Box<str>, Box<str>)>> = vec![Vec::new(); 128];
        let mut complex_other: HashMap<char, Vec<(Box<str>, Box<str>)>> = HashMap::default();
        let mut simple_other_html: HashMap<char, Box<str>> = HashMap::default();
        for ch in ['«', '»'] {
            let mut b = [0u8; 4];
            simple_other_html.insert(ch, make_lo_html(ch.encode_utf8(&mut b)));
        }
        for w in ops {
            let mut cs = w.chars();
            let c = cs.next().unwrap();
            if cs.next().is_none() && !prefix.contains(&c) {
                if c.is_ascii() {
                    ascii[c as usize] |= A_SIMPLE_OP;
                } else {
                    simple_other_html.insert(c, make_lo_html(&w));
                }
            } else if c.is_ascii() {
                ascii[c as usize] |= A_COMPLEX_FIRST;
                let html = make_lo_html(&w);
                complex_ascii[c as usize].push((w.into(), html));
            } else {
                let html = make_lo_html(&w);
                complex_other.entry(c).or_default().push((w.into(), html));
            }
        }
        let mut kws: HashMap<Box<str>, u8> = HashMap::default();
        // (a word of both lists is a word keyword first, as below)
        for w in err_kws {
            kws.insert(w.into(), 2);
        }
        for w in word_kws {
            kws.insert(w.into(), 1);
        }
        static NEXT: std::sync::atomic::AtomicUsize = std::sync::atomic::AtomicUsize::new(1);
        Highlighter {
            id: NEXT.fetch_add(1, std::sync::atomic::Ordering::Relaxed),
            kw_lengths: {
                let mut lengths = [0u64; 128];
                for w in kws.keys() {
                    match w.as_bytes().first() {
                        Some(&x) if x < 0x80 && w.len() < 64 => lengths[x as usize] |= 1 << w.len(),
                        _ => lengths = [u64::MAX; 128],
                    }
                }
                lengths
            },
            kws,
            ascii,
            complex_ascii,
            complex_other,
            simple_other_html,
            lo_html: (0..128u8)
                .map(|b| {
                    let mut s = String::from("<span class=\"lo\">");
                    escape_into(&mut s, (b as char).encode_utf8(&mut [0; 4]));
                    s.push_str("</span>");
                    s.into()
                })
                .collect(),
            tails: Default::default(),
            resolver,
        }
    }

    #[inline]
    fn get_tails(&self) -> &Tails {
        self.tails.get_or_init(|| Tails::build(&self.resolver))
    }

    /// Fast lookup of `ident` in `scope`, pre-filtered by `Tails` bloom + hash sets.
    pub fn lookup_in_scope<'a>(
        &'a self,
        scope: &Scope,
        ident: &str,
        buf: &mut String,
    ) -> Option<Target<'a>> {
        if ident.starts_with("_root_.") {
            return scope.lookup(&self.resolver, ident, buf);
        }
        let h = hash_of(ident);
        let t = self.get_tails();
        if !t.may_contain(h) {
            return None;
        }
        if t.ours.contains(&h) {
            if let Some(hit) = scope.lookup_in(&self.resolver.decls, ident, buf) {
                return Some(Target::Local(hit));
            }
        }
        if t.mathlib.contains(&h) {
            if let Some(hit) = scope.lookup_in(&self.resolver.mathlib, ident, buf) {
                return Some(Target::Url(hit));
            }
        }
        None
    }

    /// The end of the run of [`name_rest`] characters from `j`, plus whether every character in
    /// the run is an ASCII word character (`[A-Za-z0-9_]`, so a segment starting with an ASCII
    /// letter is guaranteed to satisfy `str.isidentifier()`).
    #[inline]
    fn name_run_pure(&self, code: &str, mut j: usize) -> (usize, bool) {
        let b = code.as_bytes();
        let mut pure = true;
        while j < b.len() {
            let x = b[j];
            if x < 0x80 {
                let fl = self.ascii[x as usize];
                if fl & A_NAME_REST == 0 {
                    break;
                }
                if fl & A_WORD == 0 {
                    pure = false;
                }
                j += 1;
            } else {
                let c = code[j..].chars().next().unwrap();
                if !name_rest(c) {
                    break;
                }
                pure = false;
                j += c.len_utf8();
            }
        }
        (j, pure)
    }

    /// 1 for a word keyword, 2 for an error keyword, 0 for any other word.
    #[inline]
    fn kw(&self, w: &str) -> u8 {
        // (most words begin and are as long as no keyword)
        match w.as_bytes().first() {
            Some(&x) if x < 0x80 && self.kw_lengths[x as usize] >> w.len().min(63) & 1 == 0 => 0,
            _ => self.kws.get(w).copied().unwrap_or(0),
        }
    }

    #[inline]
    fn is_kw(&self, w: &str) -> bool {
        self.kw(w) != 0
    }

    #[inline]
    fn name_first_no_us(&self, c: char) -> bool {
        if c.is_ascii() {
            self.ascii[c as usize] & A_NAME_FIRST != 0
        } else {
            name_first_no_us(c)
        }
    }

    #[inline]
    fn name_first(&self, c: char) -> bool {
        c == '_' || self.name_first_no_us(c)
    }

    /// The end of the run of [`name_rest`] characters from `j`.
    #[inline]
    fn name_run(&self, code: &str, mut j: usize) -> usize {
        let b = code.as_bytes();
        while j < b.len() {
            let x = b[j];
            if x < 0x80 {
                if self.ascii[x as usize] & A_NAME_REST == 0 {
                    break;
                }
                j += 1;
            } else {
                let c = code[j..].chars().next().unwrap();
                if !name_rest(c) {
                    break;
                }
                j += c.len_utf8();
            }
        }
        j
    }

    /// Python's `\w` of the character at `i`, and its length.
    #[inline]
    fn word_at(&self, code: &str, i: usize, info: &impl CharInfo) -> (bool, usize) {
        let x = code.as_bytes()[i];
        if x < 0x80 {
            (self.ascii[x as usize] & A_WORD != 0, 1)
        } else {
            let c = code[i..].chars().next().unwrap();
            (info.flags(c) & WORD != 0, c.len_utf8())
        }
    }

    /// Python's `\w` of the character before `i` (`i > 0`).
    #[inline]
    fn word_before(&self, code: &str, i: usize, info: &impl CharInfo) -> bool {
        let x = code.as_bytes()[i - 1];
        if x < 0x80 {
            self.ascii[x as usize] & A_WORD != 0
        } else {
            info.flags(code[..i].chars().next_back().unwrap()) & WORD != 0
        }
    }

    /// The length of the decimal digit (Python's `\d`) at `i`, or 0.
    #[inline]
    fn dec(&self, code: &str, i: usize, info: &impl CharInfo) -> usize {
        let b = code.as_bytes();
        if i >= b.len() {
            return 0;
        }
        let x = b[i];
        if x < 0x80 {
            (self.ascii[x as usize] & A_DIGIT != 0) as usize
        } else {
            let c = code[i..].chars().next().unwrap();
            if info.flags(c) & DECIMAL != 0 {
                c.len_utf8()
            } else {
                0
            }
        }
    }

    /// The end of the run of `[\w']` from `j`.
    fn word_quote_run(&self, code: &str, mut j: usize, info: &impl CharInfo) -> usize {
        let b = code.as_bytes();
        while j < b.len() {
            if b[j] == b'\'' {
                j += 1;
                continue;
            }
            let (w, len) = self.word_at(code, j, info);
            if !w {
                break;
            }
            j += len;
        }
        j
    }

    /// Combined single-pass scan for Python's `_FAST_FALLBACK_RE` (`\w#|\?[a-z][\w']*:\.|\.\?[a-z][\w']*:`)
    /// and `\r` presence: returns `(needs_fallback, has_cr)`.
    fn scan_fallback_and_cr(&self, code: &str, info: &impl CharInfo) -> (bool, bool) {
        let b = code.as_bytes();
        let mut has_cr = false;
        for i in memchr::memchr3_iter(b'#', b'?', b'\r', b) {
            match b[i] {
                b'\r' => has_cr = true,
                b'#' => {
                    if i > 0 && self.word_before(code, i, info) {
                        return (true, has_cr);
                    }
                }
                _ => {
                    if i + 1 < b.len() && b[i + 1].is_ascii_lowercase() {
                        let j = self.word_quote_run(code, i + 2, info);
                        if j < b.len() && b[j] == b':' {
                            if (j + 1 < b.len() && b[j + 1] == b'.') || (i > 0 && b[i - 1] == b'.') {
                                return (true, has_cr);
                            }
                        }
                    }
                }
            }
        }
        (false, has_cr)
    }

    /// Single-pass scan for Pygments-mode triggers (`"`, `@[`, `/-`).
    fn has_pygments_triggers(b: &[u8]) -> bool {
        for i in memchr::memchr3_iter(b'"', b'@', b'/', b) {
            match b[i] {
                b'"' => return true,
                b'@' => {
                    if i + 1 < b.len() && b[i + 1] == b'[' {
                        return true;
                    }
                }
                _ => {
                    if i + 1 < b.len() && b[i + 1] == b'-' {
                        return true;
                    }
                }
            }
        }
        false
    }

    /// Python's `str.isidentifier()`.
    fn is_identifier(s: &str, info: &impl CharInfo) -> bool {
        let b = s.as_bytes();
        let mut ascii = true;
        for &x in b {
            if x >= 0x80 {
                ascii = false;
                break;
            }
            if !(x.is_ascii_alphanumeric() || x == b'_') {
                return false; // (which no identifier has)
            }
        }
        if ascii {
            return b.first().is_some_and(|x| !x.is_ascii_digit());
        }
        let mut cs = s.chars();
        match cs.next() {
            None => false,
            Some(c) => {
                info.flags(c) & ID_START != 0 && cs.all(|c| info.flags(c) & ID_CONTINUE != 0)
            }
        }
    }

    /// Is a name segment no identifier, and begins with a keyword (`_FAST_KW_PREFIX_RE`)? Then
    /// Pygments would read the keyword unless the next character is `\w` (so `\b` does not match).
    /// Returns `0` if not keyword-prefixed, `1` if Pygments matches the whole segment as a plain
    /// Name (so Python falls back to Pygments), `2` if must fall back.
    #[inline]
    fn kw_prefix_kind(&self, seg: &str, info: &impl CharInfo) -> u8 {
        let end = seg
            .bytes()
            .position(|b| !(b.is_ascii_alphabetic() || b == b'_'))
            .unwrap_or(seg.len());
        // (a segment of letters and `_` alone is an identifier)
        if !(end > 0 && end < seg.len() && self.is_kw(&seg[..end]) && !Self::is_identifier(seg, info)) {
            return 0;
        }
        // If the char right after the keyword is a Python `\w` char (e.g. `forall₂_congr`) and
        // the rest has no `'` / `!` / `?`, Pygments matches the whole segment as one Name token.
        if self.word_at(seg, end, info).0 && !seg[end..].contains(['\'', '!', '?']) {
            return 1;
        }
        2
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
        self.highlight_in(&mut Session::default(), code, root, namespace, opens, self_href, info)
    }

    /// [`Highlighter::highlight`], with what `session` remembers of the blocks before.
    #[allow(clippy::too_many_arguments)]
    pub fn highlight_in(
        &self,
        session: &mut Session,
        code: &str,
        root: &str,
        namespace: &str,
        opens: &[String],
        self_href: Option<&str>,
        info: &impl CharInfo,
    ) -> Option<String> {
        let mut out = String::new();
        self.highlight_into(&mut out, session, code, root, namespace, opens, self_href, info, None)
            .then_some(out)
    }

    /// [`Highlighter::highlight_in`], written in `out` (which is empty, and is handed back
    /// where Python falls back), with the block's links.
    #[allow(clippy::too_many_arguments)]
    pub fn highlight_links(
        &self,
        mut out: String,
        session: &mut Session,
        code: &str,
        root: &str,
        namespace: &str,
        opens: &[String],
        self_href: Option<&str>,
        info: &impl CharInfo,
    ) -> Result<(String, Links), String> {
        let mut links = Links { at: Vec::new(), plain: true };
        if self.highlight_into(&mut out, session, code, root, namespace, opens, self_href, info, Some(&mut links)) {
            Ok((out, links))
        } else {
            Err(out)
        }
    }

    /// [`Highlighter::highlight_in`], appended to `out`; false (with `out` as it was) where
    /// Python falls back to Pygments. `links` is given the links written (and is of no use
    /// where the answer is false).
    #[allow(clippy::too_many_arguments)]
    pub fn highlight_into(
        &self,
        out: &mut String,
        session: &mut Session,
        code: &str,
        root: &str,
        namespace: &str,
        opens: &[String],
        self_href: Option<&str>,
        info: &impl CharInfo,
        mut links: Option<&mut Links>,
    ) -> bool {
        let start = out.len();
        let links_start = links.as_ref().map(|l| l.at.len()).unwrap_or(0);
        let links_plain = links.as_ref().map(|l| l.plain).unwrap_or(true);
        let done = match self.run(out, session, code, root, namespace, opens, self_href, info, &mut links, false) {
            RunResult::Done => true,
            RunResult::Fallback => false,
            RunResult::RetryPygments => {
                out.truncate(start);
                if let Some(l) = links.as_mut() {
                    l.at.truncate(links_start);
                    l.plain = links_plain;
                }
                matches!(
                    self.run(out, session, code, root, namespace, opens, self_href, info, &mut links, true),
                    RunResult::Done
                )
            }
        };
        if !done {
            out.truncate(start);
            return false;
        }
        let trimmed = start + out[start..].trim_end_matches('\n').len();
        out.truncate(trimmed);
        true
    }

    #[allow(clippy::too_many_arguments)]
    fn run(
        &self,
        out: &mut String,
        session: &mut Session,
        code: &str,
        root: &str,
        namespace: &str,
        opens: &[String],
        self_href: Option<&str>,
        info: &impl CharInfo,
        links: &mut Option<&mut Links>,
        force_pygments: bool,
    ) -> RunResult {
        let block = out.len();
        let (fallback, has_cr) = self.scan_fallback_and_cr(code, info);
        if fallback {
            return RunResult::Fallback;
        }
        // Block comments, strings and attributes send Python to Pygments, whose lexer this
        // follows for them (below); it also strips a block's leading newlines and a byte order
        // mark, which the fast path does not.
        let pygments = force_pygments || Self::has_pygments_triggers(code.as_bytes());
        if pygments && code.starts_with(['\n', '\r', '\u{feff}']) {
            return RunResult::Fallback;
        }
        // inside `@[ ... ]`, where Pygments reads the declaration keywords as names
        let mut attribute = false;
        let normalised;
        let code = if has_cr {
            normalised = code.replace("\r\n", "\n").replace('\r', "\n");
            normalised.as_str()
        } else {
            code
        };
        let tails = self.get_tails();
        session.enter(self.id, tails, root, namespace, opens);
        let b = code.as_bytes();
        let n = b.len();
        out.reserve(code.len() * 6 + 16);
        let mut i = 0;
        while i < n {
            let x = b[i];
            let class = if x < 0x80 { self.ascii[x as usize] } else { 0 };
            // Fast path: emit contiguous ASCII whitespace runs in one slice copy.
            if class & A_SPACE != 0 {
                let mut j = i + 1;
                while j < n && b[j] < 0x80 && (self.ascii[b[j] as usize] & A_SPACE) != 0 {
                    j += 1;
                }
                out.push_str(&code[i..j]);
                i = j;
                continue;
            }
            let (c, clen) = if x < 0x80 {
                (x as char, 1)
            } else {
                char_at(code, i)
            };
            if pygments {
                let rest = &code[i..];
                if x == b'/' && rest.starts_with("/-") {
                    // a docstring (`/--`, which does not nest) or a block comment
                    let doc = rest.starts_with("/--");
                    let open = if doc { 3 } else { 2 };
                    let piece = |out: &mut String, text: &str| {
                        out.push_str("<span class=\"lc\">");
                        escape_into(out, text);
                        out.push_str("</span>");
                    };
                    piece(out, &rest[..open]);
                    let rb = rest.as_bytes();
                    let mut k = open;
                    let mut depth = 1;
                    while depth > 0 {
                        if k >= rb.len() {
                            return RunResult::Fallback; // never closed: Pygments' added newline is inside it
                        }
                        if rb[k] != b'/' && rb[k] != b'-' {
                            let end = memchr::memchr2(b'/', b'-', &rb[k..]).map_or(rb.len(), |e| k + e);
                            piece(out, &rest[k..end]);
                            k = end;
                        } else if !doc && rb[k..].starts_with(b"/-") {
                            piece(out, "/-");
                            depth += 1;
                            k += 2;
                        } else if rb[k..].starts_with(b"-/") {
                            piece(out, "-/");
                            depth -= 1;
                            k += 2;
                        } else {
                            piece(out, &rest[k..k + 1]);
                            k += 1;
                        }
                    }
                    i += k;
                    continue;
                }
                if x == b'"' {
                    let piece = |out: &mut String, text: &str| {
                        out.push_str("<span class=\"ls\">");
                        escape_into(out, text);
                        out.push_str("</span>");
                    };
                    piece(out, "\"");
                    let rb = rest.as_bytes();
                    let mut k = 1;
                    loop {
                        if k >= rb.len() {
                            return RunResult::Fallback; // never closed
                        }
                        match rb[k] {
                            b'"' => {
                                piece(out, "\"");
                                k += 1;
                                break;
                            }
                            b'\\' => {
                                if k + 1 < rb.len() && matches!(rb[k + 1], b'n' | b'"' | b'\\' | b'\n') {
                                    piece(out, &rest[k..k + 2]);
                                    k += 2;
                                } else {
                                    return RunResult::Fallback; // an escape Pygments marks as an error
                                }
                            }
                            _ => {
                                let end = memchr::memchr2(b'"', b'\\', &rb[k..]).map_or(rb.len(), |e| k + e);
                                piece(out, &rest[k..end]);
                                k = end;
                            }
                        }
                    }
                    i += k;
                    continue;
                }
                if x == b'@' && rest.starts_with("@[") {
                    if attribute {
                        return RunResult::Fallback;
                    }
                    attribute = true;
                    out.push_str("<span class=\"lk\">@[</span>");
                    i += 2;
                    continue;
                }
                if attribute && x == b']' {
                    attribute = false;
                    out.push_str("<span class=\"lk\">]</span>");
                    i += 1;
                    continue;
                }
            }
            // 1: a dotted name
            if class & A_NAME_FIRST != 0 || (x >= 0x80 && name_first_no_us(c)) {
                let dots = &mut session.dots;
                dots.clear();
                let mut j = i + clen;
                let mut all_pure = x < 0x80;
                loop {
                    let (next_j, seg_pure) = self.name_run_pure(code, j);
                    j = next_j;
                    all_pure &= seg_pure;
                    if j + 1 < n && b[j] == b'.' {
                        let nb = b[j + 1];
                        let (next_ok, next_len) = if nb < 0x80 {
                            (self.ascii[nb as usize] & A_NAME_FIRST != 0, 1)
                        } else {
                            let (nc, ncl) = char_at(code, j + 1);
                            (name_first_no_us(nc), ncl)
                        };
                        if next_ok {
                            dots.push(j - i);
                            all_pure &= nb < 0x80;
                            j += 1 + next_len;
                            continue;
                        }
                    }
                    break;
                }
                let v = &code[i..j];
                let start = i;
                i = j;
                if dots.is_empty() {
                    let kw = self.kw(v);
                    if pygments && kw != 0 {
                        // Pygments wants a word boundary on both sides of a keyword, and reads
                        // the declaration keywords as names inside an attribute
                        if attribute
                            || (start > 0 && self.word_before(code, start, info))
                            || (j < n && self.word_at(code, j, info).0)
                        {
                            return RunResult::Fallback;
                        }
                    }
                    if kw == 1 {
                        out.push_str("<span class=\"lk\">");
                        out.push_str(v);
                        out.push_str("</span>");
                        continue;
                    }
                    if kw == 2 {
                        out.push_str(v);
                        continue;
                    }
                    if !all_pure {
                        match self.kw_prefix_kind(v, info) {
                            0 => {}
                            1 => {
                                if !pygments {
                                    return RunResult::RetryPygments;
                                }
                            }
                            _ => {
                                // Common Lean tactic/keyword with trailing `!` (e.g. `using!`):
                                // Pygments lexes the keyword then `!` as operator.
                                if !attribute && v.ends_with('!') && v.len() > 1 {
                                    let kw_part = &v[..v.len() - 1];
                                    let k = self.kw(kw_part);
                                    if k == 1 && !(pygments && start > 0 && self.word_before(code, start, info)) {
                                        if !pygments {
                                            return RunResult::RetryPygments;
                                        }
                                        out.push_str("<span class=\"lk\">");
                                        out.push_str(kw_part);
                                        out.push_str("</span><span class=\"lo\">!</span>");
                                        continue;
                                    }
                                }
                                return RunResult::Fallback;
                            }
                        }
                    }
                    let idx = session.href_idx(self, tails, v);
                    push_link_idx(session, out, idx, self_href, v, all_pure, links, block, !force_pygments);
                    continue;
                }
                // Check if any segment in the dotted name is a keyword or kw_prefixed.
                let mut cut_at: Option<usize> = None;
                let mut need_pygments = false;
                let mut from = 0;
                for &end in dots.iter().chain(std::iter::once(&v.len())) {
                    let seg = &v[from..end];
                    if self.is_kw(seg) {
                        if attribute {
                            return RunResult::Fallback;
                        }
                        cut_at = Some(from);
                        need_pygments = true;
                        break;
                    }
                    if !all_pure {
                        match self.kw_prefix_kind(seg, info) {
                            0 => {}
                            1 => need_pygments = true,
                            _ => return RunResult::Fallback,
                        }
                    }
                    from = end + 1;
                }
                if need_pygments && !pygments {
                    return RunResult::RetryPygments;
                }
                if let Some(seg_start) = cut_at {
                    if seg_start == 0 {
                        // First segment is a keyword followed by `.`: emit just the keyword,
                        // leaving `.` and the rest for the next loop iteration.
                        let end0 = dots[0];
                        let seg0 = &v[..end0];
                        let k = self.kw(seg0);
                        if pygments && start > 0 && self.word_before(code, start, info) {
                            return RunResult::Fallback;
                        }
                        if k == 1 {
                            out.push_str("<span class=\"lk\">");
                            out.push_str(seg0);
                            out.push_str("</span>");
                        } else {
                            out.push_str(seg0);
                        }
                        i = start + end0;
                        continue;
                    }
                    // Truncate dotted name before `.keyword` (leave `.keyword...` for next iteration).
                    let dot_pos = seg_start - 1;
                    i = start + dot_pos;
                    let prefix_v = &v[..dot_pos];
                    dots.retain(|&d| d < dot_pos);
                    if dots.is_empty() {
                        let idx = session.href_idx(self, tails, prefix_v);
                        push_link_idx(session, out, idx, self_href, prefix_v, all_pure, links, block, !force_pygments);
                        continue;
                    }
                    let mut head_len = prefix_v.len();
                    let mut k = session.dots.len() + 1;
                    let mut found: Option<usize> = None;
                    while k >= 1 {
                        head_len = if k > session.dots.len() {
                            prefix_v.len()
                        } else {
                            session.dots[k - 1]
                        };
                        if let Some(idx) = session.href_idx(self, tails, &prefix_v[..head_len]) {
                            found = Some(idx);
                            break;
                        }
                        k -= 1;
                    }
                    if let Some(idx) = found {
                        if session.emit_link_open(idx, self_href, out, links, block, !force_pygments) {
                            push_name_pure(out, &prefix_v[..head_len], all_pure);
                            out.push_str("</a>");
                            push_name_pure(out, &prefix_v[head_len..], all_pure);
                        } else {
                            push_name_pure(out, prefix_v, all_pure);
                        }
                    } else {
                        push_name_pure(out, prefix_v, all_pure);
                    }
                    continue;
                }
                // the longest head of the name that resolves
                let mut head_len = v.len();
                let mut k = session.dots.len() + 1;
                let mut found: Option<usize> = None;
                while k >= 1 {
                    head_len = if k > session.dots.len() { v.len() } else { session.dots[k - 1] };
                    if let Some(idx) = session.href_idx(self, tails, &v[..head_len]) {
                        found = Some(idx);
                        break;
                    }
                    k -= 1;
                }
                if let Some(idx) = found {
                    if session.emit_link_open(idx, self_href, out, links, block, !force_pygments) {
                        push_name_pure(out, &v[..head_len], all_pure);
                        out.push_str("</a>");
                        push_name_pure(out, &v[head_len..], all_pure);
                    } else {
                        push_name_pure(out, v, all_pure);
                    }
                } else {
                    push_name_pure(out, v, all_pure);
                }
                continue;
            }
            // 2: an operator of one character that starts no longer one
            if class & A_SIMPLE_OP != 0 {
                out.push_str(&self.lo_html[x as usize]);
                i += 1;
                continue;
            }
            if x >= 0x80 {
                if let Some(html) = self.simple_other_html.get(&c) {
                    out.push_str(html);
                    i += clen;
                    continue;
                }
            }
            let rest = &code[i..];
            // 3: a line comment
            if x == b'-' && rest.starts_with("--") {
                let end = memchr::memchr(b'\n', rest.as_bytes()).unwrap_or(rest.len());
                out.push_str("<span class=\"lc\">");
                escape_into(out, &rest[..end]);
                out.push_str("</span>");
                i += end;
                continue;
            }
            // 4: the longest operator here
            let complex = if x < 0x80 {
                (class & A_COMPLEX_FIRST != 0).then(|| &self.complex_ascii[x as usize])
            } else {
                self.complex_other.get(&c)
            };
            if let Some((op, html)) = complex.and_then(|ops| ops.iter().find(|(w, _)| rest.starts_with(&**w))) {
                out.push_str(html);
                i += op.len();
                continue;
            }
            // 5: a number
            let d = self.dec(code, i, info);
            if d > 0 {
                let mut j = i;
                let digits = |mut j: usize| {
                    loop {
                        let d = self.dec(code, j, info);
                        if d == 0 {
                            return j;
                        }
                        j += d;
                    }
                };
                j = digits(j);
                let after_dot = i > 0 && b[i - 1] == b'.';
                if !after_dot && j < n && b[j] == b'.' {
                    j = digits(j + 1);
                    if j < n && (b[j] == b'e' || b[j] == b'E') {
                        let mut k = j + 1;
                        if k < n && (b[k] == b'+' || b[k] == b'-') {
                            k += 1;
                        }
                        if self.dec(code, k, info) > 0 {
                            j = digits(k);
                        }
                    }
                }
                let number = &code[i..j];
                if pygments && !number.is_ascii() && number.contains(['e', 'E']) {
                    return RunResult::Fallback; // Pygments takes only ASCII digits in an exponent
                }
                out.push_str("<span class=\"ln\">");
                out.push_str(number);
                out.push_str("</span>");
                i = j;
                continue;
            }
            // 6: a quoted name
            if x == b'`' {
                let s = if i + 2 < n && b[i + 1] == b'`' && self.name_first(char_at(code, i + 2).0) {
                    Some(i + 2)
                } else if i + 1 < n && self.name_first(char_at(code, i + 1).0) {
                    Some(i + 1)
                } else {
                    None
                };
                if let Some(s) = s {
                    let mut j = s + char_at(code, s).1;
                    loop {
                        j = self.name_run(code, j);
                        if j + 1 < n && b[j] == b'.' && self.name_first(char_at(code, j + 1).0) {
                            j += 1 + char_at(code, j + 1).1;
                        } else {
                            break;
                        }
                    }
                    out.push_str("<span class=\"ls\">");
                    escape_into(out, &code[i..j]);
                    out.push_str("</span>");
                    i = j;
                    continue;
                }
            }
            // 7: `?x:` (a named argument)
            if x == b'?' && i + 1 < n && b[i + 1].is_ascii_lowercase() {
                let j = self.word_quote_run(code, i + 2, info);
                if j < n && b[j] == b':' {
                    let v = &code[i..j + 1];
                    let idx = session.href_idx(self, tails, v);
                    push_link_idx(session, out, idx, self_href, v, false, links, block, !force_pygments);
                    i = j + 1;
                    continue;
                }
            }
            // 8: any other character but white space
            let space = if x < 0x80 { class & A_SPACE != 0 } else { info.flags(c) & SPACE != 0 };
            if space {
                out.push_str(&code[i..i + clen]);
            } else if x < 0x80 {
                out.push_str(&self.lo_html[x as usize]);
            } else {
                out.push_str("<span class=\"lo\">");
                out.push_str(&code[i..i + clen]);
                out.push_str("</span>");
            }
            i += clen;
        }
        RunResult::Done
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::leanhl_ref;

    const PIECES: &[&str] = &[
        "theorem", "lemma", "def", "by", "sorry", "fun", "at", "import", "Foo", "Foo.bar", "bar", "baz'",
        "Nat.succ", "Sum.forall", "x.1", "h₁", "α", "β", "→", "↔", "∀", "λ", ":=", "::", ":", "(", ")", "{",
        "}", "[", "]", "⟨", "⟩", "<", ">", "&", "\"", "\"a \\\" b\"", "'c'", "0x1F", "12", "3.5", "1e3",
        " ", "  ", "\n", "\t", "--", "-- a < b & c\n", "/-", "-/", "/- x -/", "/-- doc -/", "@[simp]",
        "#check", "«a b»", ".", "..", "_", "·", "+", "-", "*", "/", "=", "≠", "|", "|>.", "$", "%", "!",
        "?", "`", "é", "T2Space", "Topology.T2Space", "Set.univ", "end", "namespace", "open",
    ];

    fn table() -> CharTable {
        let mut t = CharTable::default();
        for c in PIECES.iter().flat_map(|p| p.chars()).filter(|c| !c.is_ascii()) {
            t.0.insert(c, 0);
        }
        for c in "αβλé₁".chars() {
            t.0.insert(c, WORD | ID_CONTINUE | if c == '₁' { 0 } else { ID_START });
        }
        t
    }

    fn resolver() -> Resolver {
        let mut r = Resolver::default();
        for (name, page) in [
            ("Foo", "lean/Foo.html#Foo"),
            ("Foo.bar", "lean/Foo.html#Foo.bar"),
            ("Topology.T2Space", "lean/T.html#a&b"),
            ("Topology.baz'", "lean/T.html#baz'"),
        ] {
            r.decls.insert(name.into(), page.into());
        }
        for (name, url) in [("Nat.succ", "https://example.org/Nat.html#Nat.succ"), ("Set.univ", "https://example.org/S.html#x")] {
            r.mathlib.insert(name.into(), url.into());
        }
        r
    }

    fn tables() -> (Vec<String>, Vec<String>, Vec<String>) {
        let strs = |v: &[&str]| v.iter().map(|s| s.to_string()).collect::<Vec<_>>();
        (
            strs(&["theorem", "lemma", "def", "by", "fun", "at", "import", "end", "namespace", "open", "forall"]),
            strs(&["sorry"]),
            strs(&[":=", "::", ":", "(", ")", "{", "}", "[", "]", "⟨", "⟩", "<", ">", "→", "↔", "∀", "λ", ".", "..", "+", "-", "*", "/", "=", "≠", "|", "|>.", "$", "%", "!", "?", "·", "@[", "&"]),
        )
    }

    /// One session taken through many scopes, more than it keeps caches for, links what the
    /// reference (which looks each name up afresh) links at each: namespaces with the same page root and opens, among them ones that
    /// Mathlib's names begin with, which the caches kept by root and opens must not be used for.
    #[test]
    fn a_session_kept_across_scopes_agrees_with_the_reference() {
        let (mut r, mut again) = (resolver(), resolver());
        for name in ["Nat.Foo.bar", "Set.succ", "Set.Nat.succ", "bar", "succ", "Topology.univ"] {
            for r in [&mut r, &mut again] {
                r.mathlib.insert(name.into(), format!("https://example.org/#{name}").into());
            }
        }
        let (w, e, o) = tables();
        let hl = Highlighter::new(w.clone(), e.clone(), o.clone(), r);
        let old = leanhl_ref::Highlighter::new(w, e, o, again);
        let chars = table();
        let idents = [
            "succ", "Nat.succ", "univ", "Set.univ", "bar", "Foo.bar", "Foo", "T2Space", "baz'", "nothing",
            "_root_.Nat.succ", "_root_.bar", "bar.succ",
        ];
        let roots = ["", "../", "../../"];
        let namespaces = ["", "Topology", "Foo", "Nat", "Set", "Set.Nat", "Foo.Set", "Other.Deep"];
        let opens: Vec<Vec<String>> = [&[][..], &["Set"], &["Nat"], &["Topology"], &["Set", "Nat"], &["Nat", "Set"], &["Foo", "Set"]]
            .iter()
            .map(|v| v.iter().map(|s| s.to_string()).collect())
            .collect();
        assert!(roots.len() * opens.len() > MAX_OPENS_CACHES);
        let mut kept = Session::default();
        let mut state = 0x9e37_79b9_7f4a_7c15u64;
        let mut next = |n: usize| {
            state ^= state << 13;
            state ^= state >> 7;
            state ^= state << 17;
            (state % n as u64) as usize
        };
        let (mut root, mut open, mut linked) = (0, 0, 0);
        for _ in 0..6000 {
            // (mostly another namespace alone)
            if next(4) == 0 {
                (root, open) = (next(roots.len()), next(opens.len()));
            }
            let ns = namespaces[next(namespaces.len())];
            let code = (0..4).map(|_| idents[next(idents.len())]).collect::<Vec<_>>().join(" ");
            let (got, links) = hl
                .highlight_links(String::new(), &mut kept, &code, roots[root], ns, &opens[open], None, &chars)
                .expect("plain names are highlighted");
            let want = old.highlight(&code, roots[root], ns, &opens[open], None, &chars);
            assert_eq!(Some(got), want, "{code:?} in {ns:?} with {:?}", opens[open]);
            linked += links.at.len();
        }
        assert!(linked > 6000, "{linked}");
    }

    /// The highlighter writes what the reference (its first, character-at-a-time form) writes,
    /// with or without a session kept across blocks and scopes, and the links it notes are the
    /// `<a href>` tags of what it wrote.
    #[test]
    fn it_agrees_with_the_reference() {
        let (w, e, o) = tables();
        let new = Highlighter::new(w.clone(), e.clone(), o.clone(), resolver());
        let old = leanhl_ref::Highlighter::new(w, e, o, resolver());
        let chars = table();
        let scopes: [(&str, &str, Vec<String>); 4] = [
            ("", "", vec![]),
            ("../", "Topology", vec![]),
            ("../../", "Foo", vec!["Topology".to_string(), "Nat".to_string()]),
            ("", "", vec!["Set".to_string()]),
        ];
        let mut session = Session::default();
        let mut state = 0x2545_f491_4f6c_dd1du64;
        let mut next = |n: usize| {
            state ^= state << 13;
            state ^= state >> 7;
            state ^= state << 17;
            (state % n as u64) as usize
        };
        let (mut answered, mut linked) = (0, 0);
        for round in 0..4000 {
            let mut code = String::new();
            for _ in 0..1 + next(12) {
                code.push_str(PIECES[next(PIECES.len())]);
                if next(3) == 0 {
                    code.push(' ');
                }
            }
            let (root, ns, opens) = &scopes[(round / 7) % scopes.len()];
            let own = (next(4) == 0).then_some("#Foo.bar");
            let want = old.highlight(&code, root, ns, opens, own, &chars);
            let got = new.highlight(&code, root, ns, opens, own, &chars);
            if want.is_some() {
                assert_eq!(got, want, "{code:?}");
            }
            match new.highlight_links(String::new(), &mut session, &code, root, ns, opens, own, &chars) {
                Err(left) => {
                    assert!(want.is_none() && left.is_empty(), "{code:?}");
                }
                Ok((html, links)) => {
                    assert_eq!(Some(&html), got.as_ref(), "{code:?}");
                    if want.is_some() {
                        assert_eq!(Some(&html), want.as_ref(), "{code:?}");
                    }
                    answered += 1;
                    let at: Vec<usize> = html.match_indices("<a href=\"").map(|(i, _)| i).collect();
                    assert_eq!(links.at.iter().map(|(_, i)| *i as usize).collect::<Vec<_>>(), at, "{code:?}");
                    for (href, i) in &links.at {
                        let rest = &html[*i as usize + 9..];
                        let raw = &rest[..rest.find('"').unwrap()];
                        // (the address is noted as a scan would read it: unescaped)
                        let mut escaped = String::new();
                        escape_into(&mut escaped, href);
                        assert!(!links.plain || raw == escaped, "{code:?}");
                    }
                    linked += links.at.len();
                }
            }
        }
        assert!(answered > 1000 && linked > 500, "{answered} {linked}");
    }

    #[test]
    fn simd_escape_into_matches_scalar() {
        let specials = ["&", "<", ">", "\"", "'", "abc", "0123456789abcdef", "αβγ"];
        let mut state = 0x1234_5678_9abc_def0u64;
        for len in 0..160 {
            let mut s = String::new();
            while s.len() < len {
                state ^= state << 13;
                state ^= state >> 7;
                state ^= state << 17;
                if state % 11 == 0 {
                    s.push_str(specials[(state as usize) % specials.len()]);
                } else {
                    s.push((b'a' + (state % 26) as u8) as char);
                }
            }
            let mut got = String::new();
            escape_into(&mut got, &s);
            let mut expected = String::new();
            for ch in s.chars() {
                match ch {
                    '&' => expected.push_str("&amp;"),
                    '<' => expected.push_str("&lt;"),
                    '>' => expected.push_str("&gt;"),
                    '"' => expected.push_str("&#34;"),
                    '\'' => expected.push_str("&#39;"),
                    c => expected.push(c),
                }
            }
            assert_eq!(got, expected, "{s:?}");
        }
    }
}
