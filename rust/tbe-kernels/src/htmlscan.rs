//! The scan of a built page for the site check (`site/check.py`, `_Page` and `_Resources`).
//!
//! The reference is Python's `html.parser.HTMLParser` driving those handlers. This scanner
//! tokenizes the HTML the site generator writes the same way and reports the same events. It
//! handles a conservative subset of HTML: wherever HTMLParser's behaviour is subtle or differs
//! between Python versions (processing instructions, CDATA sections, bogus comments, unusual
//! characters in tag or attribute names, malformed tags, unterminated constructs, ...), it gives
//! up and returns `None`, and the caller parses the page with HTMLParser instead.
//!
//! Character references are decoded by the caller's functions (Python's own), so they are
//! decoded exactly as HTMLParser decodes them.

/// A problem the page has, in the order HTMLParser's handlers find them (messages are formatted
/// by the caller).
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum Problem {
    /// `line N: duplicate id 'x'`
    DuplicateId { line: u32, id: String },
    /// `line N: </tag> with nothing open`
    NothingOpen { line: u32, tag: String },
    /// `line N: </tag> closes <top> opened at line M`
    Mismatch {
        line: u32,
        tag: String,
        top: String,
        top_line: u32,
    },
    /// `line N: <tag> is never closed`
    NeverClosed { line: u32, tag: String },
}

/// What the external-resource scan must look at, in order (`_Resources`).
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum Resource {
    /// A URL from an attribute that loads something: (line, URL, what).
    Url {
        line: u32,
        url: String,
        what: String,
    },
    /// CSS to search for `url(...)` and `@import` (a `style` attribute or element): (line, CSS, what).
    Css {
        line: u32,
        css: String,
        what: String,
    },
    /// The text of an inline script, to search for URLs.
    Script { line: u32, text: String },
}

/// The scan of one page.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct Scan {
    /// Every non-empty id, in order (duplicates included).
    pub ids: Vec<String>,
    /// Every `href` and `src`, with its line.
    pub links: Vec<(String, u32)>,
    pub problems: Vec<Problem>,
    /// (tag, id, aria-label, class) of each `<nav>`, `<main>` and `<a href="#main">`.
    pub landmarks: Vec<(String, Option<String>, Option<String>, Option<String>)>,
    /// Whether the text outside scripts and code, joined, has template syntax left in it:
    /// `{{` (and any white space) before a letter or `_`, `{%`, or `%}`
    /// (`check._UNRENDERED`).
    pub unrendered: bool,
    /// Only when resources were asked for.
    pub resources: Vec<Resource>,
}

/// A stretch of a page that its renderer vouches for: highlighted code (`leanhl`), which is
/// text, `<span class="l?">` tokens and links, every element closed, whose links the renderer
/// noted as it wrote them. Inside code (a `<pre>` or `<code>`) the scan of such a stretch finds
/// its links and nothing else, so there [`scan_with`] takes them from here and passes over the
/// stretch; anywhere else it reads the stretch like the rest of the page, unless the stretch is
/// vouched for `whole`: markup that was scanned once on its own ([`vouch`]) and is printed in
/// many pages, which is passed over wherever a scan of it would find what the scan of it alone
/// found.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct Region {
    /// where the stretch begins and ends in the page
    pub start: usize,
    pub end: usize,
    /// each link's address (as a scan decodes it) and the offset of its tag in the stretch, in
    /// order
    pub links: Vec<(String, u32)>,
    /// each non-empty `id` attribute value and the offset of its tag in the stretch, in order
    pub ids: Vec<(String, u32)>,
    /// each landmark `(tag, id, aria-label, class)` in the stretch, in order
    pub landmarks: Vec<(String, Option<String>, Option<String>, Option<String>)>,
    /// optional resources `(resource, offset_in_stretch)` when the vouched stretch includes
    /// `<link>`, `<script>`, or `<style>` tags (such as `<head>...</head>`)
    pub resources: Vec<(Resource, u32)>,
    /// whether the stretch is one that [`vouch`] answered for (or several, one after another)
    pub whole: bool,
}

/// A vouched balanced HTML block (such as `_nav.html`) that may contain links, ids, and landmarks,
/// but no resources, problems, or template-syntax boundaries.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct VouchedBlock {
    pub links: Vec<(String, u32)>,
    pub ids: Vec<(String, u32)>,
    pub landmarks: Vec<(String, Option<String>, Option<String>, Option<String>)>,
}

/// Vouch a balanced HTML block (like `<nav>...</nav>`) that begins and ends with a tag, has no
/// problems, no resources, no unrendered template syntax, and no `{`, `%`, `\r`, or `&#`.
pub fn vouch_block(fragment: &str) -> Option<VouchedBlock> {
    let b = fragment.as_bytes();
    if b.first() != Some(&b'<') || b.last() != Some(&b'>') || memchr::memchr3(b'{', b'%', b'\r', b).is_some() {
        return None;
    }
    if memchr::memmem::find(b, b"&#").is_some() {
        return None;
    }
    let odd = std::cell::Cell::new(false);
    let un = |raw: &str| {
        fast_unescape(raw).unwrap_or_else(|| {
            odd.set(true);
            String::new()
        })
    };
    let scan = scan(fragment, true, un, un)?;
    if odd.get() || scan.unrendered || !scan.problems.is_empty() || !scan.resources.is_empty() {
        return None;
    }
    let mut starts = vec![0u32];
    starts.extend(memchr::memchr_iter(b'\n', b).map(|i| i as u32 + 1));
    let links = scan
        .links
        .into_iter()
        .map(|(href, line)| (href, starts[line as usize - 1]))
        .collect();
    let mut ids = Vec::with_capacity(scan.ids.len());
    let mut cursor = 0usize;
    for id in scan.ids {
        let needle = format!("id=\"{id}\"");
        let pos = fragment[cursor..].find(&needle)?;
        let abs = cursor + pos;
        ids.push((id, abs as u32));
        cursor = abs + needle.len();
    }
    Some(VouchedBlock {
        links,
        ids,
        landmarks: scan.landmarks,
    })
}

/// The links of `fragment` (as [`Region::links`] has them) where it may be a [`Region`] that is
/// `whole`: markup that begins and ends with a tag, in which every element is closed and
/// nothing but links is found (no id, no landmark, no resource, no problem), and whose text can
/// neither begin nor be part of an unrendered template expression. `None` for any other.
pub fn vouch(fragment: &str) -> Option<Vec<(String, u32)>> {
    let b = fragment.as_bytes();
    if b.first() != Some(&b'<') || b.last() != Some(&b'>') || memchr::memchr3(b'{', b'%', b'\r', b).is_some() {
        return None;
    }
    // (no numeric character reference, which may stand for `{` or `%`; a named one that is
    // not among the common ones is refused below)
    if memchr::memmem::find(b, b"&#").is_some() {
        return None;
    }
    let odd = std::cell::Cell::new(false);
    let un = |raw: &str| {
        fast_unescape(raw).unwrap_or_else(|| {
            odd.set(true);
            String::new()
        })
    };
    let scan = scan(fragment, true, un, un)?;
    if odd.get()
        || scan.unrendered
        || !(scan.ids.is_empty()
            && scan.problems.is_empty()
            && scan.landmarks.is_empty()
            && scan.resources.is_empty())
    {
        return None;
    }
    // a link's line, as the offset the line begins at (the lines before it are the same)
    let mut starts = vec![0u32];
    starts.extend(memchr::memchr_iter(b'\n', b).map(|i| i as u32 + 1));
    Some(scan.links.into_iter().map(|(href, line)| (href, starts[line as usize - 1])).collect())
}

/// Like [`vouch`], for inline HTML/text slots composed inside a balanced tag structure (e.g.
/// `cells::Table`): permits MathJax `{...}` and `&#39;`/`&#34;` entities while verifying the slot
/// itself has balanced tags, no id, no landmark, no resource, no problem, no unrendered template
/// syntax, no `\r`, and no decoded `{`/`%`/`}` from entities or boundary text that could combine
/// across tags to form `{{`, `{%`, or `%}`.
pub fn vouch_inline(fragment: &str) -> Option<Vec<(String, u32)>> {
    let b = fragment.as_bytes();
    if memchr::memchr(b'\r', b).is_some() {
        return None;
    }
    if b.first().is_some_and(|&c| matches!(c, b'{' | b'%' | b'}'))
        || b.last().is_some_and(|&c| matches!(c, b'{' | b'%' | b'}'))
    {
        return None;
    }
    // Fast path for plain text without tags or entities.
    if memchr::memchr3(b'<', b'>', b'&', b).is_none() {
        if memchr::memmem::find(b, b"{{").is_some()
            || memchr::memmem::find(b, b"{%").is_some()
            || memchr::memmem::find(b, b"%}").is_some()
        {
            return None;
        }
        return Some(Vec::new());
    }
    let odd = std::cell::Cell::new(false);
    let un = |raw: &str| {
        fast_unescape(raw)
            .filter(|dec| !dec.bytes().any(|c| matches!(c, b'{' | b'%' | b'}')))
            .unwrap_or_else(|| {
                odd.set(true);
                String::new()
            })
    };
    let scan = scan(fragment, true, un, un)?;
    if odd.get()
        || scan.unrendered
        || !(scan.ids.is_empty()
            && scan.problems.is_empty()
            && scan.landmarks.is_empty()
            && scan.resources.is_empty())
    {
        return None;
    }
    // Reject template syntax and boundary `{`/`%`/`}` across tags so `vouch_inline` is sound
    // both for inline slots and for `whole: true` balanced blocks.
    if memchr::memmem::find(b, b"{{").is_some()
        || memchr::memmem::find(b, b"{%").is_some()
        || memchr::memmem::find(b, b"%}").is_some()
        || memchr::memmem::find(b, b"{<").is_some()
        || memchr::memmem::find(b, b"%<").is_some()
        || memchr::memmem::find(b, b">{").is_some()
        || memchr::memmem::find(b, b">%").is_some()
        || memchr::memmem::find(b, b">}").is_some()
    {
        return None;
    }
    let mut starts = vec![0u32];
    starts.extend(memchr::memchr_iter(b'\n', b).map(|i| i as u32 + 1));
    Some(scan.links.into_iter().map(|(href, line)| (href, starts[line as usize - 1])).collect())
}

/// The void elements.
#[inline]
fn is_void(tag: &str) -> bool {
    matches!(
        tag,
        "area" | "base" | "br" | "col" | "embed" | "hr" | "img" | "input" | "link" | "meta" | "source" | "track"
            | "wbr"
    )
}
/// Raw-text elements. Python 3.14 reads all of these as raw text; earlier versions only
/// `script` and `style`, so the others are scanned only when their content has no `<`.
#[inline]
fn is_cdata(tag: &str) -> bool {
    matches!(tag, "script" | "style" | "xmp" | "iframe" | "noembed" | "noframes")
}
#[inline]
fn is_rcdata(tag: &str) -> bool {
    matches!(tag, "textarea" | "title")
}
/// The attributes of an element that load something.
#[inline]
fn resource_attrs(tag: &str) -> Option<&'static [&'static str]> {
    // (a tag of the table begins with one of these letters: most tags do not)
    if !matches!(tag.as_bytes().first(), Some(b's' | b'l' | b'i' | b'e' | b'v' | b'a' | b't' | b'o' | b'u')) {
        return None;
    }
    RESOURCE_ATTRS.iter().find(|(t, _)| *t == tag).map(|(_, k)| *k)
}
const RESOURCE_ATTRS: &[(&str, &[&str])] = &[
    ("script", &["src"]),
    ("link", &["href"]),
    ("img", &["src", "srcset"]),
    ("source", &["src", "srcset"]),
    ("iframe", &["src"]),
    ("embed", &["src"]),
    ("video", &["src", "poster"]),
    ("audio", &["src"]),
    ("track", &["src"]),
    ("object", &["data"]),
    ("input", &["src"]),
    ("image", &["href", "xlink:href"]),
    ("use", &["href", "xlink:href"]),
];
const LINK_RELS_NOT_LOADED: &[&str] = &[
    "canonical",
    "alternate",
    "author",
    "license",
    "help",
    "next",
    "prev",
    "search",
];

/// HTMLParser's whitespace inside tags (`[\t\n\r\f ]`).
#[inline]
fn is_tag_space(b: u8) -> bool {
    matches!(b, b'\t' | b'\n' | b'\r' | b'\x0c' | b' ')
}

/// Characters whose handling inside a tag differs between Python versions (`\s` against
/// `[\t\n\r\f ]`, and NUL): a tag containing one outside a quoted value is left to HTMLParser.
#[inline]
fn is_awkward(c: char) -> bool {
    c == '\0'
        || (c.is_whitespace() && !matches!(c, '\t' | '\n' | '\r' | '\x0c' | ' '))
        || matches!(c, '\x1c'..='\x1f')
}

/// Whether `s` has a character [`is_awkward`] rejects: in one pass over its bytes, decoding
/// only where a character could be one of Unicode's spaces (their UTF-8 begins C2, E1, E2 or E3).
fn has_awkward(s: &str) -> bool {
    let b = s.as_bytes();
    let mut i = 0;
    while i < b.len() {
        // eight bytes at once where none is a control character or beyond ASCII
        if let Some(chunk) = b.get(i..i + 8) {
            let w = u64::from_le_bytes(chunk.try_into().unwrap());
            const HIGH: u64 = 0x8080_8080_8080_8080;
            if (w | w.wrapping_sub(0x2020_2020_2020_2020)) & HIGH == 0 {
                i += 8;
                continue;
            }
        }
        let x = b[i];
        if x < 0x80 {
            if matches!(x, b'\0' | b'\x0b' | b'\x1c'..=b'\x1f') {
                return true;
            }
        } else if matches!(x, 0xc2 | 0xe1 | 0xe2 | 0xe3) {
            if s[i..].chars().next().is_some_and(is_awkward) {
                return true;
            }
        }
        i += 1;
    }
    false
}

use std::borrow::Cow;

type Attrs<'s> = Vec<(Cow<'s, str>, Option<Cow<'s, str>>)>;

fn attr<'a, 's>(attrs: &'a Attrs<'s>, name: &str) -> Option<&'a Option<Cow<'s, str>>> {
    // the last one wins, as in a dict made from the list
    attrs.iter().rev().find(|(k, _)| k == name).map(|(_, v)| v)
}

fn attr_str<'a>(attrs: &'a Attrs<'_>, name: &str) -> Option<&'a str> {
    attr(attrs, name).and_then(|v| v.as_deref())
}

fn attr_owned(attrs: &Attrs<'_>, name: &str) -> Option<String> {
    attr_str(attrs, name).map(str::to_string)
}

/// A name in lower case, borrowed when it already is.
fn lower(name: &str) -> Cow<'_, str> {
    if name.bytes().any(|b| b.is_ascii_uppercase()) {
        Cow::Owned(name.to_ascii_lowercase())
    } else {
        Cow::Borrowed(name)
    }
}

/// [`lower`] of a name of ASCII letters, digits and `-_:.`; `None` for any other.
#[inline]
fn plain_lower(name: &str) -> Option<Cow<'_, str>> {
    let mut upper = false;
    for b in name.bytes() {
        if !(b.is_ascii_lowercase() || b.is_ascii_digit() || matches!(b, b'-' | b'_' | b':' | b'.')) {
            if !b.is_ascii_uppercase() {
                return None;
            }
            upper = true;
        }
    }
    Some(if upper { Cow::Owned(name.to_ascii_lowercase()) } else { Cow::Borrowed(name) })
}

/// `html.unescape` of text whose every `&` either begins one of the common character references,
/// ended by its semicolon, or stands before a space (or ends the text) and so is no reference;
/// `None` for anything else, which Python decodes. `html.parser` decodes attribute values the
/// same way in these cases.
pub fn fast_unescape(raw: &str) -> Option<String> {
    let mut out = String::with_capacity(raw.len());
    let mut rest = raw;
    while let Some(at) = rest.find('&') {
        out.push_str(&rest[..at]);
        let tail = &rest[at + 1..];
        if tail.is_empty() || tail.starts_with(' ') {
            out.push('&');
            rest = tail;
            continue;
        }
        let end = tail.as_bytes().iter().take(10).position(|&b| b == b';')?;
        let name = &tail[..end];
        let ch = match name {
            "amp" => '&',
            "lt" => '<',
            "gt" => '>',
            "quot" => '"',
            "apos" => '\'',
            "nbsp" => '\u{a0}',
            _ => {
                let digits = name.strip_prefix('#')?;
                let num = match digits.strip_prefix(['x', 'X']) {
                    Some(hex) if !hex.is_empty() && hex.bytes().all(|b| b.is_ascii_hexdigit()) => {
                        u32::from_str_radix(hex, 16).ok()?
                    }
                    Some(_) => return None,
                    None if !digits.is_empty() && digits.bytes().all(|b| b.is_ascii_digit()) => {
                        digits.parse::<u32>().ok()?
                    }
                    None => return None,
                };
                // the code points Python maps to themselves
                if !matches!(num, 0x20..=0x7e | 0xa0..=0xd7ff | 0xe000..=0xfdcf | 0xfdf0..=0xfffd) {
                    return None;
                }
                char::from_u32(num)?
            }
        };
        out.push(ch);
        rest = &tail[end + 1..];
    }
    out.push_str(rest);
    Some(out)
}

/// Count `b'\n'` bytes in `bytes` using 64-byte SIMD accumulators on aarch64 (NEON) and x86_64
/// (baseline SSE2 `_mm_sad_epu8`), with a portable fallback on other architectures.
#[inline]
pub fn count_newlines(bytes: &[u8]) -> usize {
    let len = bytes.len();
    if len < 16 {
        let mut n = 0usize;
        for &b in bytes {
            n += (b == b'\n') as usize;
        }
        return n;
    }

    #[cfg(target_arch = "aarch64")]
    unsafe {
        use std::arch::aarch64::*;
        let mut ptr = bytes.as_ptr();
        let end = ptr.add(len);
        let nl = vdupq_n_u8(b'\n');
        let mut total = 0usize;

        while (end as usize) - (ptr as usize) >= 64 {
            // Up to 63 iterations of 4x16 bytes: each lane accumulates at most 63*4 = 252 <= 255.
            let iters = (((end as usize) - (ptr as usize)) / 64).min(63);
            let mut acc = vdupq_n_u8(0);
            for _ in 0..iters {
                let c0 = vceqq_u8(vld1q_u8(ptr), nl);
                let c1 = vceqq_u8(vld1q_u8(ptr.add(16)), nl);
                let c2 = vceqq_u8(vld1q_u8(ptr.add(32)), nl);
                let c3 = vceqq_u8(vld1q_u8(ptr.add(48)), nl);
                // Matching lanes are 0xFF (-1 in wrapping u8), so subtracting adds 1 per match.
                let s = vaddq_u8(vaddq_u8(c0, c1), vaddq_u8(c2, c3));
                acc = vsubq_u8(acc, s);
                ptr = ptr.add(64);
            }
            let sum16 = vpaddlq_u8(acc);
            let sum32 = vpaddlq_u16(sum16);
            let sum64 = vpaddlq_u32(sum32);
            total += (vgetq_lane_u64(sum64, 0) + vgetq_lane_u64(sum64, 1)) as usize;
        }
        while (end as usize) - (ptr as usize) >= 16 {
            let c = vceqq_u8(vld1q_u8(ptr), nl);
            let acc = vsubq_u8(vdupq_n_u8(0), c);
            let sum16 = vpaddlq_u8(acc);
            let sum32 = vpaddlq_u16(sum16);
            let sum64 = vpaddlq_u32(sum32);
            total += (vgetq_lane_u64(sum64, 0) + vgetq_lane_u64(sum64, 1)) as usize;
            ptr = ptr.add(16);
        }
        while ptr < end {
            total += (*ptr == b'\n') as usize;
            ptr = ptr.add(1);
        }
        total
    }

    #[cfg(target_arch = "x86_64")]
    unsafe {
        use std::arch::x86_64::*;
        let mut ptr = bytes.as_ptr();
        let end = ptr.add(len);
        let nl = _mm_set1_epi8(b'\n' as i8);
        let zero = _mm_setzero_si128();
        let mut total = 0usize;

        while (end as usize) - (ptr as usize) >= 64 {
            // Up to 63 iterations of 4x16 bytes: each unsigned byte lane <= 63*4 = 252 <= 255.
            let iters = (((end as usize) - (ptr as usize)) / 64).min(63);
            let mut acc = zero;
            for _ in 0..iters {
                let c0 = _mm_cmpeq_epi8(_mm_loadu_si128(ptr as *const __m128i), nl);
                let c1 = _mm_cmpeq_epi8(_mm_loadu_si128(ptr.add(16) as *const __m128i), nl);
                let c2 = _mm_cmpeq_epi8(_mm_loadu_si128(ptr.add(32) as *const __m128i), nl);
                let c3 = _mm_cmpeq_epi8(_mm_loadu_si128(ptr.add(48) as *const __m128i), nl);
                let s = _mm_add_epi8(_mm_add_epi8(c0, c1), _mm_add_epi8(c2, c3));
                acc = _mm_sub_epi8(acc, s);
                ptr = ptr.add(64);
            }
            let sad = _mm_sad_epu8(acc, zero);
            let lo = _mm_cvtsi128_si64(sad) as u64;
            let hi = _mm_cvtsi128_si64(_mm_srli_si128(sad, 8)) as u64;
            total += (lo + hi) as usize;
        }
        while (end as usize) - (ptr as usize) >= 16 {
            let c = _mm_cmpeq_epi8(_mm_loadu_si128(ptr as *const __m128i), nl);
            total += (_mm_movemask_epi8(c) as u32).count_ones() as usize;
            ptr = ptr.add(16);
        }
        while ptr < end {
            total += (*ptr == b'\n') as usize;
            ptr = ptr.add(1);
        }
        total
    }

    #[cfg(not(any(target_arch = "aarch64", target_arch = "x86_64")))]
    {
        memchr::memchr_iter(b'\n', bytes).count()
    }
}

struct Scanner<'s, 'r, U, A> {
    src: &'s str,
    bytes: &'s [u8],
    /// the line of `pos_line_at` (lines are counted only where one is reported: at a link, a
    /// problem or a resource)
    line: u32,
    pos_line_at: usize,
    unescape: U,
    unescape_attr: A,
    resources: bool,
    scan: Scan,
    /// the stretches the renderer vouches for that are still ahead, in order
    regions: &'r mut [Region],
    /// how many of them are behind
    behind: usize,
    /// the last character of the text so far, for [`Scan::unrendered`]
    text_last: char,
    /// whether the text so far ends with `{{` and any white space
    text_open: bool,
    // _Page state
    /// the open elements, each with the offset of its tag
    stack: Vec<(Cow<'s, str>, usize)>,
    /// Zero-clone duplicate-id index: `hash(id) -> first index in self.scan.ids`, plus rare
    /// hash-collision overflow `(hash, index)`.
    seen_ids: rustc_hash::FxHashMap<u64, u32>,
    seen_ids_overflow: Vec<(u64, u32)>,
    in_script: bool,
    in_code: u32,
    // _Resources state
    res_style: bool,
    res_script: bool,
}

impl<'s, U: FnMut(&str) -> String, A: FnMut(&str) -> String> Scanner<'s, '_, U, A> {
    /// Record `id` in `self.seen_ids`, returning `true` if newly inserted or `false` if already
    /// present. Avoids cloning `id` by indexing into `self.scan.ids` (the caller must push `id`
    /// onto `self.scan.ids` immediately afterwards).
    #[inline]
    fn note_seen_id(&mut self, id: &str) -> bool {
        use std::hash::{Hash, Hasher};
        let mut h = rustc_hash::FxHasher::default();
        id.hash(&mut h);
        let hash = h.finish();
        let next_idx = self.scan.ids.len() as u32;
        match self.seen_ids.entry(hash) {
            std::collections::hash_map::Entry::Vacant(e) => {
                e.insert(next_idx);
                true
            }
            std::collections::hash_map::Entry::Occupied(e) => {
                let first = *e.get() as usize;
                if self.scan.ids[first] == id {
                    return false;
                }
                for &(oh, oidx) in &self.seen_ids_overflow {
                    if oh == hash && self.scan.ids[oidx as usize] == id {
                        return false;
                    }
                }
                self.seen_ids_overflow.push((hash, next_idx));
                true
            }
        }
    }

    /// The line of byte offset `i` (offsets only move forward).
    fn line_at(&mut self, i: usize) -> u32 {
        debug_assert!(i >= self.pos_line_at);
        self.line += count_newlines(&self.bytes[self.pos_line_at..i]) as u32;
        self.pos_line_at = i;
        self.line
    }

    /// The line of byte offset `i`, wherever it is (of an element opened earlier).
    fn line_of(&self, i: usize) -> u32 {
        1 + count_newlines(&self.bytes[..i]) as u32
    }

    /// Carry the search for template syntax ([`Scan::unrendered`]) over the next piece of text.
    fn unrendered(&mut self, text: &str) {
        let Some(last) = text.chars().next_back() else {
            return;
        };
        let quiet = !self.text_open && self.text_last != '{' && self.text_last != '%';
        if quiet && memchr::memchr2(b'{', b'%', text.as_bytes()).is_none() {
            self.text_last = last;
            return;
        }
        let (mut prev, mut open) = (self.text_last, self.text_open);
        for c in text.chars() {
            if (prev == '{' && c == '%')
                || (prev == '%' && c == '}')
                || (open && (c.is_ascii_alphabetic() || c == '_'))
            {
                self.scan.unrendered = true;
                return;
            }
            // (Python's `\s`: Unicode white space and the separators U+001C to U+001F)
            open = (prev == '{' && c == '{')
                || (open && (c.is_whitespace() || ('\u{1c}'..='\u{1f}').contains(&c)));
            prev = c;
        }
        self.text_last = prev;
        self.text_open = open;
    }

    /// The text `raw` at offset `at`.
    fn data(&mut self, raw: &str, at: usize, escapable: bool) {
        if raw.is_empty() {
            return;
        }
        let tracked = !self.in_script && self.in_code == 0 && !self.scan.unrendered;
        let loads = self.resources && (self.res_style || self.res_script);
        if !tracked && !loads {
            return; // (nothing reads it)
        }
        let owned;
        let text: &str = if escapable && memchr::memchr(b'&', raw.as_bytes()).is_some() {
            owned = match fast_unescape(raw) {
                Some(v) => v,
                None => (self.unescape)(raw),
            };
            &owned
        } else {
            raw
        };
        if tracked {
            self.unrendered(text);
        }
        if loads {
            let line = self.line_at(at);
            if self.res_style {
                self.scan.resources.push(Resource::Css {
                    line,
                    css: text.to_string(),
                    what: "<style>".into(),
                });
            }
            if self.res_script {
                self.scan.resources.push(Resource::Script {
                    line,
                    text: text.to_string(),
                });
            }
        }
    }

    /// Parse the tag starting at `i` (just after `<`, or after `</`): its name, attributes and
    /// the offset after it, and whether it ends with `/>`. `None`: give up on the page.
    fn tag(&mut self, i: usize, attrs: &mut Attrs<'s>) -> Option<(Cow<'s, str>, usize, bool)> {
        attrs.clear();
        let src: &'s str = self.src;
        let b = self.bytes;
        let n = b.len();
        let mut k = i;
        if k >= n || !b[k].is_ascii_alphabetic() {
            return None;
        }
        while k < n && !is_tag_space(b[k]) && b[k] != b'/' && b[k] != b'>' {
            k += 1;
        }
        let tag = plain_lower(&src[i..k])?;
        loop {
            // separators: [\t\n\r\f ] or a slash not followed by '>'
            while k < n && (is_tag_space(b[k]) || (b[k] == b'/' && k + 1 < n && b[k + 1] != b'>')) {
                k += 1;
            }
            if k >= n {
                return None;
            }
            if b[k] == b'>' {
                return Some((tag, k + 1, false));
            }
            if b[k] == b'/' {
                // the separators stop at a slash only when '>' follows it, or at the end of input
                if k + 1 < n && b[k + 1] == b'>' {
                    return Some((tag, k + 2, true));
                }
                return None;
            }
            // an attribute: it must follow a quote, whitespace or a slash
            if !matches!(b[k - 1], b'\'' | b'"' | b'/') && !is_tag_space(b[k - 1]) {
                return None;
            }
            let start = k;
            while k < n && !is_tag_space(b[k]) && !matches!(b[k], b'/' | b'=' | b'>') {
                k += 1;
            }
            let aname = &src[start..k];
            if aname.is_empty() {
                return None;
            }
            let aname = plain_lower(aname)?;
            let mut j = k;
            while j < n && is_tag_space(b[j]) {
                j += 1;
            }
            let mut value = None;
            if j < n && b[j] == b'=' {
                j += 1;
                while j < n && is_tag_space(b[j]) {
                    j += 1;
                }
                if j >= n {
                    return None;
                }
                let raw = match b[j] {
                    q @ (b'"' | b'\'') => {
                        let close = memchr::memchr(q, &b[j + 1..])? + j + 1;
                        let v = &src[j + 1..close];
                        k = close + 1;
                        v
                    }
                    // `a==b` and `a=>`: versions differ, or the tag is odd
                    b'=' | b'>' => return None,
                    _ => {
                        let s = j;
                        while j < n && b[j] != b'>' && !is_tag_space(b[j]) {
                            j += 1;
                        }
                        let v = &src[s..j];
                        // a bare value that looks quoted would be unquoted by HTMLParser
                        if has_awkward(v) || v.ends_with(['"', '\'']) {
                            return None;
                        }
                        k = j;
                        v
                    }
                };
                value = Some(if memchr::memchr(b'&', raw.as_bytes()).is_some() {
                    Cow::Owned(match fast_unescape(raw) {
                        Some(v) => v,
                        None => (self.unescape_attr)(raw),
                    })
                } else {
                    Cow::Borrowed(raw)
                });
            }
            attrs.push((aname, value));
            if k < n && !is_tag_space(b[k]) && !matches!(b[k], b'/' | b'>') {
                // e.g. a quoted value followed at once by another attribute: allowed (the
                // lookbehind above accepts a quote), so carry on
                if !matches!(b[k - 1], b'\'' | b'"') {
                    return None;
                }
            }
        }
    }

    /// The start tag at offset `at`.
    fn start_tag(&mut self, tag: Cow<'s, str>, attrs: &Attrs<'s>, at: usize, selfclosing: bool) {
        // _Page
        if !attrs.is_empty() {
            let id_val = attr_str(attrs, "id")
                .filter(|s| !s.is_empty())
                .map(str::to_string);
            let href = attr_owned(attrs, "href");
            let src = attr_owned(attrs, "src");
            if !selfclosing
                && (tag == "nav"
                    || tag == "main"
                    || (tag == "a" && href.as_deref() == Some("#main")))
            {
                self.scan.landmarks.push((
                    tag.to_string(),
                    attr_owned(attrs, "id"),
                    attr_owned(attrs, "aria-label"),
                    attr_owned(attrs, "class"),
                ));
            }
            if let Some(id) = id_val {
                let inserted = self.note_seen_id(&id);
                if !selfclosing && !inserted {
                    let line = self.line_at(at);
                    self.scan.problems.push(Problem::DuplicateId {
                        line,
                        id: id.clone(),
                    });
                }
                self.scan.ids.push(id);
            }
            if let Some(h) = href {
                let line = self.line_at(at);
                self.scan.links.push((h, line));
            }
            if let Some(s) = src {
                let line = self.line_at(at);
                self.scan.links.push((s, line));
            }
        } else if !selfclosing && (tag == "nav" || tag == "main") {
            self.scan
                .landmarks
                .push((tag.to_string(), None, None, None));
        }
        if !selfclosing {
            if tag == "script" {
                self.in_script = true;
            } else if tag == "pre" || tag == "code" {
                self.in_code += 1;
            }
        }
        // _Resources (the same for a self-closing tag)
        if self.resources {
            self.resource_tag(&tag, attrs, at);
        }
        if !selfclosing && !is_void(&tag) {
            self.stack.push((tag, at));
        }
    }

    fn resource_tag(&mut self, tag: &str, attrs: &Attrs<'_>, at: usize) {
        if !attrs.is_empty() {
            let res_keys = resource_attrs(tag);
            if res_keys.is_some() || tag == "script" {
                if let Some(keys) = res_keys {
                    let rels_not_loaded = if tag == "link" {
                        let rel = attr_str(attrs, "rel").unwrap_or("");
                        let rels: Vec<&str> = rel.split_ascii_whitespace().collect();
                        // non-ASCII rels are left to HTMLParser by the caller's check below
                        !rels.is_empty()
                            && rels.iter().all(|r| {
                                LINK_RELS_NOT_LOADED.contains(&r.to_ascii_lowercase().as_str())
                            })
                    } else {
                        false
                    };
                    for k in keys {
                        if let Some(v) = attr_str(attrs, k) {
                            if !v.is_empty() && !rels_not_loaded {
                                let line = self.line_at(at);
                                self.scan.resources.push(Resource::Url {
                                    line,
                                    url: v.to_string(),
                                    what: format!("<{tag} {k}>"),
                                });
                            }
                        }
                    }
                }
                if let Some(style) = attr_str(attrs, "style").filter(|s| !s.is_empty()) {
                    let line = self.line_at(at);
                    self.scan.resources.push(Resource::Css {
                        line,
                        css: style.to_string(),
                        what: format!("<{tag} style>"),
                    });
                }
                self.res_style = tag == "style";
                let has_src = attr_str(attrs, "src").is_some_and(|s| !s.is_empty());
                let type_ok = match attr(attrs, "type") {
                    None | Some(None) => true,
                    Some(Some(t)) => matches!(t.as_ref(), "" | "text/javascript" | "module"),
                };
                self.res_script = tag == "script" && !has_src && type_ok;
                return;
            }
            if let Some(style) = attr_str(attrs, "style").filter(|s| !s.is_empty()) {
                let line = self.line_at(at);
                self.scan.resources.push(Resource::Css {
                    line,
                    css: style.to_string(),
                    what: format!("<{tag} style>"),
                });
            }
        }
        self.res_style = tag == "style";
        self.res_script = tag == "script";
    }

    /// The end tag at offset `at`.
    fn end_tag(&mut self, tag: Cow<'s, str>, at: usize) {
        if (tag == "pre" || tag == "code") && self.in_code > 0 {
            self.in_code -= 1;
        }
        if tag == "script" {
            self.in_script = false;
        }
        self.res_style = false;
        self.res_script = false;
        if is_void(&tag) {
            return;
        }
        match self.stack.last() {
            None => {
                let line = self.line_at(at);
                self.scan.problems.push(Problem::NothingOpen {
                    line,
                    tag: tag.into_owned(),
                })
            }
            Some((top, top_at)) if *top != tag => {
                let (top, top_line) = (top.to_string(), self.line_of(*top_at));
                let line = self.line_at(at);
                self.scan.problems.push(Problem::Mismatch {
                    line,
                    tag: tag.to_string(),
                    top,
                    top_line,
                });
                if let Some(at) = self.stack.iter().rposition(|(t, _)| *t == tag) {
                    self.stack.truncate(at);
                }
            }
            Some(_) => {
                self.stack.pop();
            }
        }
    }

    fn run(mut self) -> Option<Scan> {
        let b = self.bytes;
        let n = b.len();
        let mut i = 0;
        // the element whose raw text is being read (script, style, title, ...), and whether its
        // character references are decoded
        let mut cdata: Option<(Cow<'s, str>, bool)> = None;
        let mut attrs: Attrs<'s> = Vec::new();
        let src: &'s str = self.src;
        while i < n {
            // a stretch that is behind (it was read with the text around it) is forgotten
            while self.regions.get(self.behind).is_some_and(|r| r.start < i) {
                self.behind += 1;
            }
            // text that nothing reads: inside code, where no script or style sheet is open
            let unread = cdata.is_none() && self.in_code > 0 && !self.in_script && !self.res_style && !self.res_script;
            if self.regions.get(self.behind).is_some_and(|r| r.start == i) {
                let k = self.behind;
                self.behind += 1;
                let end = self.regions[k].end;
                // (a stretch vouched for whole: as a scan of it alone began, between tags with
                // no template expression half open, or where its text is not looked at; vouched
                // stretches have zero resources so they are safe with `self.resources` too)
                let whole = self.regions[k].whole
                    && cdata.is_none()
                    && (self.in_script
                        || self.in_code > 0
                        || self.scan.unrendered
                        || (!self.text_open && self.text_last != '{' && self.text_last != '%'));
                if ((unread && !self.regions[k].whole) || whole) && end > i && end <= n && src.is_char_boundary(end) {
                    // its ids, landmarks and links, each at its line; lines are counted lazily
                    if !self.regions[k].ids.is_empty() {
                        let reg_ids = std::mem::take(&mut self.regions[k].ids);
                        let extra = reg_ids.len();
                        self.scan.ids.reserve(extra);
                        self.seen_ids.reserve(extra);
                        for (id, offset) in reg_ids {
                            if !self.note_seen_id(&id) {
                                let id_line = 1 + count_newlines(&b[..i + offset as usize]) as u32;
                                self.scan.problems.push(Problem::DuplicateId {
                                    line: id_line,
                                    id: id.clone(),
                                });
                            }
                            self.scan.ids.push(id);
                        }
                    }
                    if !self.regions[k].landmarks.is_empty() {
                        self.scan.landmarks.extend(self.regions[k].landmarks.drain(..));
                    }
                    if self.resources && !self.regions[k].resources.is_empty() {
                        let mut r_line = self.line_at(i);
                        let mut r_at = i;
                        for (mut res, offset) in self.regions[k].resources.drain(..) {
                            let tag = i + offset as usize;
                            r_line += count_newlines(&b[r_at..tag]) as u32;
                            r_at = tag;
                            match &mut res {
                                Resource::Url { line, .. }
                                | Resource::Css { line, .. }
                                | Resource::Script { line, .. } => *line = r_line,
                            }
                            self.scan.resources.push(res);
                        }
                    }
                    if !self.regions[k].links.is_empty() {
                        let mut line = self.line_at(i);
                        let mut at = i;
                        for (href, offset) in self.regions[k].links.drain(..) {
                            let tag = i + offset as usize;
                            line += count_newlines(&b[at..tag]) as u32;
                            at = tag;
                            self.scan.links.push((href, line));
                        }
                        self.line = line;
                        self.pos_line_at = at;
                    }
                    i = end;
                    continue;
                }
            }
            if let Some((elem, escapable)) = cdata.take() {
                // up to `</elem` followed by [\t\n\r\f />], case-insensitively
                let mut j = i;
                let found = loop {
                    let Some(at) = self.src[j..].find("</") else {
                        break None;
                    };
                    let at = j + at;
                    let after = at + 2 + elem.len();
                    if after < n
                        && self.src.is_char_boundary(after)
                        && self.src[at + 2..after].eq_ignore_ascii_case(&elem)
                        && (is_tag_space(b[after]) || b[after] == b'/' || b[after] == b'>')
                    {
                        break Some(at);
                    }
                    j = at + 2;
                };
                let j = found?;
                if elem != "script" && elem != "style" && self.src[i..j].contains('<') {
                    return None;
                }
                let raw = &self.src[i..j];
                self.data(raw, i, escapable);
                i = j;
                // the end tag itself is read below
            }
            let mut j = match memchr::memchr(b'<', &b[i..]) {
                Some(at) => i + at,
                None => n,
            };
            // (unread text stops where a stretch begins, which is then taken whole)
            let stretch = self
                .regions
                .get(self.behind)
                .filter(|r| unread && r.start < j && src.is_char_boundary(r.start))
                .map(|r| r.start);
            if let Some(start) = stretch {
                j = start;
            }
            if i < j {
                let raw = &self.src[i..j];
                self.data(raw, i, true);
            }
            i = j;
            if i >= n {
                break;
            }
            // (a stretch that begins here, after text, is looked at above)
            if stretch.is_some() || self.regions.get(self.behind).is_some_and(|r| r.start == i) {
                continue;
            }
            let rest = &b[i..];
            // A token of highlighted code, `<span class="lk">text</span>` (most of the tags of
            // a page of the Lean library): an element with nothing the scan records, opened and
            // closed, so only its text is read.
            if rest.len() > 17
                && rest.starts_with(b"<span class=\"l")
                && matches!(rest[14], b'c' | b'k' | b'n' | b'o' | b's')
                && rest[15] == b'"'
                && rest[16] == b'>'
            {
                let from = i + 17;
                if let Some(to) = memchr::memchr(b'<', &b[from..]).map(|k| from + k) {
                    if b[to..].starts_with(b"</span>") {
                        self.res_style = false;
                        self.res_script = false;
                        self.data(&src[from..to], from, true);
                        i = to + 7;
                        continue;
                    }
                }
            }
            if rest.len() > 1 && rest[1].is_ascii_alphabetic() {
                let (tag, end, selfclosing) = self.tag(i + 1, &mut attrs)?;
                if tag == "plaintext" {
                    return None;
                }
                if has_awkward(&self.src[i..end]) {
                    // outside quoted values this matters; inside them it would not, but such
                    // pages are rare enough to leave to HTMLParser
                    return None;
                }
                if tag == "link" {
                    if let Some(rel) = attr_str(&attrs, "rel") {
                        if !rel.is_ascii() {
                            return None;
                        }
                    }
                }
                let enters = !selfclosing
                    && (is_cdata(&tag) || is_rcdata(&tag));
                if enters {
                    cdata = Some((tag.clone(), is_rcdata(&tag)));
                }
                self.start_tag(tag, &attrs, i, selfclosing);
                i = end;
            } else if rest.starts_with(b"</") {
                // `</` name [\t\n\r\f ]* `>`, the name of HTML's usual characters
                let mut k = i + 2;
                if k >= n || !b[k].is_ascii_alphabetic() {
                    return None;
                }
                while k < n
                    && (b[k].is_ascii_alphanumeric() || matches!(b[k], b'-' | b'.' | b':' | b'_'))
                {
                    k += 1;
                }
                let tag = lower(&src[i + 2..k]);
                while k < n && is_tag_space(b[k]) {
                    k += 1;
                }
                if k >= n || b[k] != b'>' {
                    return None;
                }
                self.end_tag(tag, i);
                i = k + 1;
            } else if rest.starts_with(b"<!--") {
                let body_start = i + 4;
                let close = self.src[body_start..].find("-->")? + body_start;
                // `--!>` closes a comment in some versions, and `<!-->`, `<!--->` abruptly
                if self.src[body_start..close].contains("--!>")
                    || self.src[body_start..].starts_with('>')
                    || self.src[body_start..].starts_with("->")
                {
                    return None;
                }
                i = close + 3;
            } else if rest.len() >= 9 && rest[..9].eq_ignore_ascii_case(b"<!doctype") {
                let gt = self.src[i + 9..].find('>')? + i + 9;
                i = gt + 1;
            } else if rest.len() > 1 && !matches!(rest[1], b'!' | b'?' | b'/') {
                // a lone '<' is text
                self.data("<", i, false);
                i += 1;
            } else {
                return None;
            }
        }
        if cdata.is_some() {
            return None;
        }
        for (tag, at) in std::mem::take(&mut self.stack) {
            let line = self.line_of(at);
            self.scan.problems.push(Problem::NeverClosed {
                line,
                tag: tag.into_owned(),
            });
        }
        Some(self.scan)
    }
}

/// Scan a page (whose line ends are `\n`). `unescape` decodes the character references of text
/// and `unescape_attr` those of attribute values; `None` means the page should be parsed by
/// HTMLParser instead.
pub fn scan<U: FnMut(&str) -> String, A: FnMut(&str) -> String>(
    src: &str,
    resources: bool,
    unescape: U,
    unescape_attr: A,
) -> Option<Scan> {
    scan_with(src, resources, unescape, unescape_attr, &mut [])
}

/// [`scan`] of a page whose renderer vouches for `regions` (in order, none inside another): the
/// same scan, made without reading them (and with their links, which it takes).
pub fn scan_with<U: FnMut(&str) -> String, A: FnMut(&str) -> String>(
    src: &str,
    resources: bool,
    unescape: U,
    unescape_attr: A,
    regions: &mut [Region],
) -> Option<Scan> {
    if memchr::memchr(b'\r', src.as_bytes()).is_some() {
        return None;
    }
    scan_with_no_cr(src, resources, unescape, unescape_attr, regions)
}

/// Like [`scan_with`], when the caller has already guaranteed `src` contains no `\r`.
pub fn scan_with_no_cr<U: FnMut(&str) -> String, A: FnMut(&str) -> String>(
    src: &str,
    resources: bool,
    unescape: U,
    unescape_attr: A,
    regions: &mut [Region],
) -> Option<Scan> {
    debug_assert!(memchr::memchr(b'\r', src.as_bytes()).is_none());
    Scanner {
        src,
        bytes: src.as_bytes(),
        line: 1,
        pos_line_at: 0,
        unescape,
        unescape_attr,
        resources,
        scan: Scan::default(),
        regions,
        behind: 0,
        text_last: '\0',
        text_open: false,
        stack: Vec::new(),
        seen_ids: Default::default(),
        seen_ids_overflow: Vec::new(),
        in_script: false,
        in_code: 0,
        res_style: false,
        res_script: false,
    }
    .run()
}

#[cfg(test)]
mod awkward_tests {
    use super::*;

    #[test]
    fn has_awkward_agrees_with_the_definition_for_every_character() {
        for c in (0..=0x10ffffu32).filter_map(char::from_u32) {
            let s = format!("a{c}é");
            assert_eq!(has_awkward(&s), is_awkward(c), "{:?}", c);
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn s(src: &str) -> Option<Scan> {
        scan(
            src,
            true,
            |t| t.replace("&amp;", "&"),
            |t| t.replace("&amp;", "&"),
        )
    }

    #[test]
    fn ids_links_and_lines() {
        let sc = s("<!DOCTYPE html>\n<a href=\"#main\">x</a>\n<p id=a>y<img src='i.png'/></p>\n<p id=\"a\"></p>").unwrap();
        assert_eq!(sc.ids, vec!["a", "a"]);
        assert_eq!(
            sc.links,
            vec![("#main".to_string(), 2), ("i.png".to_string(), 3)]
        );
        assert_eq!(
            sc.problems,
            vec![Problem::DuplicateId {
                line: 4,
                id: "a".into()
            }]
        );
        assert!(!sc.unrendered);
    }

    #[test]
    fn code_tokens_are_elements_like_any_other() {
        // (the short way through a token of highlighted code gives what the long way gives)
        for page in [
            "<pre><span class=\"lk\">theorem</span> <span class=\"ln\">a\nb</span></pre>",
            "<span class=\"lk\">{{</span><span class=\"lc\"> x</span>",
            "<span class=\"lk\">{</span>%<span class=\"lo\">&amp;</span>",
            "<style>a{}</style><span class=\"ls\">url(a)</span><script>1</script><span class=\"ls\">http://a</span>",
            "<span class=\"lk\"><b>x</b></span><span class=\"lk\">x</b>\n</span>",
            "<span class=\"lk\">never closed",
        ] {
            let long = page.replace("<span class=\"l", "<span  class=\"l");
            assert_eq!(s(page), s(&long), "{page}");
        }
    }

    #[test]
    fn a_vouched_stretch_is_scanned_as_if_read() {
        let code = "<span class=\"lk\">theorem</span> <a href=\"../a.html#x&#39;\">x&#39;</a>\n  <a href=\"b.html\">y</a> z\n";
        let links = |code: &str| -> Vec<(String, u32)> {
            code.match_indices("<a href=\"")
                .map(|(k, _)| {
                    let rest = &code[k + 9..];
                    (rest[..rest.find('"').unwrap()].replace("&#39;", "'"), k as u32)
                })
                .collect()
        };
        for (before, after) in [
            ("<p id=\"a\">t</p>\n<pre><code>", "</code></pre>\n<a href=\"c\">c</a>"),
            ("<pre><code>some text ", " more</code></pre><a href=\"c\">c</a>"),
            // outside code the stretch is read like any text
            ("<p>{{ ", "</p>"),
            ("<p>", "</p>"),
            ("<style>", "</style>"),
            ("<pre><script>", "</script></pre>"),
            ("<pre><style>a{}</style>", "</pre>"),
            ("<pre><b ", ">x</b></pre>"),
            ("<pre><!-- ", " --></pre>"),
        ] {
            let page = format!("{before}{code}{after}{before}{code}{after}");
            let mut regions: Vec<Region> = [before.len(), before.len() * 2 + code.len() + after.len()]
                .iter()
                .map(|&start| Region { start, end: start + code.len(), links: links(code), ids: Vec::new(), landmarks: Vec::new(), resources: Vec::new(), whole: false })
                .collect();
            let un = |t: &str| t.replace("&#39;", "'").replace("&amp;", "&");
            let plain = scan(&page, true, un, un);
            let vouched = scan_with(&page, true, un, un, &mut regions);
            assert_eq!(plain, vouched, "{page}");
        }
        // a stretch that begins where no text is read, is empty or runs past the page's end
        // is not taken
        let page = format!("<pre><code>{code}</code></pre>");
        let plain = scan(&page, true, |t| t.to_string(), |t| t.to_string());
        for (start, end) in [(0, 5), (3, 9), (11, 10_000), (11, 11)] {
            let mut regions = vec![Region { start, end, links: vec![("nowhere".into(), 0)], ids: Vec::new(), landmarks: Vec::new(), resources: Vec::new(), whole: false }];
            let got = scan_with(&page, true, |t| t.to_string(), |t| t.to_string(), &mut regions);
            assert_eq!(got, plain, "{start} {end}");
        }
    }

    #[test]
    fn markup_vouched_for_whole_is_scanned_as_if_read() {
        let items = [
            "<li><a href=\"../s.html#c-1\">A &amp; B ⊔ C</a></li>",
            "<li><a href=\"x?a=1&amp;b=2\">one</a>\n<a href=\"y\">two</a>\n</li>",
            "<li><code>x</code><br><span class=\"x\">y</span></li>",
        ];
        let un = |t: &str| t.replace("&amp;", "&");
        // what may not be passed over is refused: text at either end, an element left open or
        // closed twice, an id, a landmark, a resource, and what could be (part of) a template expression
        for refused in [
            "a<li>b</li>", "<li>b</li>c", "<li><b>x</li>", "<li>x</li></ul>", "<li id=\"a\">x</li>",
            "<nav>x</nav>", "<li><img src=\"i.png\"></li>", "<li>{</li>", "<li>50%</li>", "<li>&#123;</li>", "<li>&lbrace;</li>", "<li>x\r\n</li>", "",
        ] {
            assert_eq!(vouch(refused), None, "{refused}");
        }
        assert_eq!(vouch(items[1]), Some(vec![("x?a=1&b=2".to_string(), 0), ("y".to_string(), items[1].find('\n').unwrap() as u32 + 1)]));
        for (before, after) in [
            ("<ul id=\"a\">\n", "</ul><a href=\"c\">c</a>"),
            ("<p>text</p><ul>", "</ul>{{ x }}"),
            ("<ul>text\n", "</ul>"),
            ("<ul>{", "</ul>"),
            ("<ul>{{ ", "</ul>"),
            ("<ul>%", "</ul>"),
            // (where an expression is half open, or the text is not looked at)
            ("<p>{{ </p><ul>", "</ul>"),
            ("<p>{</p><ul>", "</ul><p>%</p>"),
            ("<p>%</p><ul>", "</ul><p>}</p>"),
            ("<p>{% x %}</p><ul>", "</ul>"),
            ("<pre><ul>", "</ul></pre>"),
            ("<title>", "</title>"),
            ("<script>", "</script>"),
            ("<b title='", "'>x</b>"),
            ("<!-- ", " -->"),
        ] {
            for resources in [false, true] {
                let mut page = before.to_string();
                let mut regions = Vec::new();
                for round in 0..3 {
                    for item in &items[round..] {
                        let links = vouch(item).unwrap();
                        regions.push(Region { start: page.len(), end: page.len() + item.len(), links, ids: Vec::new(), landmarks: Vec::new(), resources: Vec::new(), whole: true });
                        page.push_str(item);
                    }
                    page.push_str("<li>{\n</li>");
                }
                page.push_str(after);
                let plain = scan(&page, resources, un, un);
                assert_eq!(scan_with(&page, resources, un, un, &mut regions), plain, "{page}");
            }
        }
    }

    #[test]
    fn a_stretch_after_text_is_taken() {
        let item = "<p><a href=\"x\">x</a></p>";
        for (before, taken) in [("<div>", true), ("<div>\n\n", true), ("<div>text", true), ("<div>{", false), ("<div>{{ ", false)] {
            let page = format!("{before}{item}\n</div>");
            let start = before.len();
            let mut regions = vec![Region { start, end: start + item.len(), links: vec![("noted".into(), 3)], ids: Vec::new(), landmarks: Vec::new(), resources: Vec::new(), whole: true }];
            let got = scan_with(&page, true, |t| t.to_string(), |t| t.to_string(), &mut regions).unwrap();
            let line = 1 + before.matches('\n').count() as u32;
            assert_eq!(got.links, vec![((if taken { "noted" } else { "x" }).to_string(), line)], "{page}");
        }
    }

    #[test]
    fn nesting_problems() {
        let sc = s("<div><span></div>\n</p><b>").unwrap();
        assert_eq!(
            sc.problems,
            vec![
                Problem::Mismatch {
                    line: 1,
                    tag: "div".into(),
                    top: "span".into(),
                    top_line: 1
                },
                Problem::NothingOpen {
                    line: 2,
                    tag: "p".into()
                },
                Problem::NeverClosed {
                    line: 2,
                    tag: "b".into()
                },
            ]
        );
    }

    #[test]
    fn script_text_is_raw_and_not_text() {
        let sc = s("<script>if (a<b) x = '<p>';</script><code>{{c}}</code>{%").unwrap();
        assert!(sc.unrendered);
        for (page, left) in [
            ("{<b></b>%", true),
            ("%<i>}</i>", true),
            ("{{ <b>\n</b>\u{a0}x", true),
            ("{{ <b>1</b>x", false),
            ("{ {x} % }", false),
            ("<code>{%</code><script>{{a}}</script>", false),
            ("{{{_", true),
            ("{{}}", false),
        ] {
            assert_eq!(s(page).unwrap().unrendered, left, "{page}");
        }
        assert_eq!(
            sc.resources,
            vec![Resource::Script {
                line: 1,
                text: "if (a<b) x = '<p>';".into()
            }]
        );
    }

    #[test]
    fn gives_up_on_unusual_markup() {
        assert_eq!(s("<?xml?>"), None);
        assert_eq!(s("<![CDATA[x]]>"), None);
        assert_eq!(s("<a href=\"x"), None);
        assert_eq!(s("<script>never closed"), None);
    }

    #[test]
    fn simd_count_newlines_matches_scalar() {
        // Test all lengths up to 300, around the 63*64=4032 flush boundary, and all-newlines.
        let mut state = 0x9e37_79b9_7f4a_7c15u64;
        let mut buf = Vec::with_capacity(9000);
        for _ in 0..9000 {
            state ^= state << 13;
            state ^= state >> 7;
            state ^= state << 17;
            buf.push(if state % 7 == 0 { b'\n' } else { b'a' + (state % 26) as u8 });
        }
        for len in (0..300).chain(4000..4120).chain([8192, 9000]) {
            let slice = &buf[..len];
            let expected = slice.iter().filter(|&&b| b == b'\n').count();
            assert_eq!(count_newlines(slice), expected, "len={len}");
        }
        for off in 0..32 {
            let slice = &buf[off..4100 + off];
            let expected = slice.iter().filter(|&&b| b == b'\n').count();
            assert_eq!(count_newlines(slice), expected, "off={off}");
        }
        let all_nl = vec![b'\n'; 8500];
        assert_eq!(count_newlines(&all_nl), 8500);
        let no_nl = vec![b'x'; 8500];
        assert_eq!(count_newlines(&no_nl), 0);
    }

    #[test]
    fn whole_region_after_whitespace_is_taken_and_matches_full_scan() {
        let un = |raw: &str| fast_unescape(raw).unwrap();
        let frag = "<li><a href=\"../s.html\"><span class=\"math\">\\(\\mathbb{R}\\)</span></a></li>";
        let links = vouch_inline(frag).unwrap();
        let mut page = String::from("<!DOCTYPE html>\n<html lang=\"en\">\n<body>\n  ");
        let start = page.len();
        page.push_str(frag);
        let end = page.len();
        page.push_str("\n</body></html>");
        let mut regions = vec![Region {
            start,
            end,
            links,
            ids: Vec::new(),
            landmarks: Vec::new(),
            resources: Vec::new(),
            whole: true,
        }];
        let plain = scan(&page, true, un, un);
        let got = scan_with(&page, true, un, un, &mut regions);
        assert_eq!(got, plain);
        // Verify the region's links were actually consumed (not skipped and re-parsed).
        assert!(regions[0].links.is_empty());
    }
}
