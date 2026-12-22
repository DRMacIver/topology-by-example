//! The visible text of a built page's main content, and the Lean identifiers in it: the check that
//! reader-facing pages name no Lean declaration (`tests/test_site_data.py`), over every page.

use rustc_hash::FxHashSet;

const MAIN: &str = "<main id=\"main\" tabindex=\"-1\">";

/// What a page shows that a reader-facing page should not.
#[derive(Debug, Clone, Default, PartialEq)]
pub struct Findings {
    /// a `<code>` element after the start of the main content
    pub code: bool,
    /// the text around a namespace of the library or a Lean-only symbol
    pub rule: Option<String>,
    /// the words of the text that are among the names, sorted
    pub names: Vec<String>,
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

fn reader_text_into(main: &str, out: &mut String) {
    out.clear();
    out.reserve(main.len() / 2);
    let mut rest = main;
    while let Some(i) = memchr::memchr2(b'<', b'&', rest.as_bytes()) {
        out.push_str(&rest[..i]);
        rest = &rest[i..];
        if rest.as_bytes()[0] == b'<' {
            let rb = rest.as_bytes();
            if rb.starts_with(b"<script") {
                if let Some(j) = memchr::memmem::find(&rb[7..], b"</script>") {
                    rest = &rest[7 + j + 9..];
                    continue;
                }
            } else if rb.starts_with(b"<noscript>") {
                if let Some(j) = memchr::memmem::find(&rb[10..], b"</noscript>") {
                    rest = &rest[10 + j + 11..];
                    continue;
                }
            } else if rb.starts_with(b"<section class=\"references\"") {
                if let Some(j) = memchr::memmem::find(&rb[27..], b"</section>") {
                    rest = &rest[27 + j + 10..];
                    continue;
                }
            } else if rb.starts_with(b"<div class=\"proof-refs\">") {
                if let Some(j) = memchr::memmem::find(&rb[24..], b"</div>") {
                    rest = &rest[24 + j + 6..];
                    continue;
                }
            }
            // a tag: `<`, at least one character that is not `>`, then `>`
            match memchr::memchr(b'>', &rb[1..]) {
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
}

/// The visible text of the page's main content, without its scripts and its References
/// sections: tags become spaces and character references their characters. None for a page
/// without the main element. Single-pass SIMD scan with zero intermediate full-HTML copies.
pub fn reader_text(html: &str) -> Option<String> {
    let main_pos = memchr::memmem::find(html.as_bytes(), MAIN.as_bytes())?;
    let after = &html[main_pos + MAIN.len()..];
    let main = match memchr::memmem::find(after.as_bytes(), b"</main>") {
        Some(end) => &after[..end],
        None => after,
    };
    let mut out = String::new();
    reader_text_into(main, &mut out);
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
    let tb = text.as_bytes();
    for (needle, upper_next) in [(b"TopologyByExample.".as_slice(), false), (b"Counterexamples.".as_slice(), true)] {
        let mut from = 0;
        while let Some(i) = memchr::memmem::find(&tb[from..], needle) {
            let (at, end) = (from + i, from + i + needle.len());
            let boundary = text[..at].chars().next_back().is_none_or(|c| !(c.is_alphanumeric() || c == '_'));
            let next = !upper_next || text[end..].chars().next().is_some_and(|c| c.is_ascii_uppercase());
            if boundary && next {
                return Some(context(text, at, end));
            }
            from = end;
        }
    }
    memchr::memmem::find(tb, "×ₗ".as_bytes()).map(|i| context(text, i, i + "×ₗ".len()))
}

#[inline]
fn has_ident_trigger(w: &str) -> bool {
    let b = w.as_bytes();
    if memchr::memchr(b'.', b).is_some() {
        return true;
    }
    for pair in b.windows(2) {
        let (x, y) = (pair[0], pair[1]);
        if (x.is_ascii_lowercase() && y.is_ascii_uppercase())
            || (x.is_ascii_uppercase() && y.is_ascii_digit())
        {
            return true;
        }
    }
    false
}

#[inline]
fn is_ascii_word_byte(b: u8) -> bool {
    const TABLE: [bool; 128] = {
        let mut t = [false; 128];
        let mut i = 0;
        while i < 128 {
            let b = i as u8;
            t[i] = b.is_ascii_alphanumeric() || b == b'_' || b == b'.' || b == b'\'';
            i += 1;
        }
        t
    };
    b < 128 && TABLE[b as usize]
}

fn decode_entities_into(seg: &str, out: &mut String) {
    out.clear();
    let mut rest = seg;
    while let Some(i) = memchr::memchr(b'&', rest.as_bytes()) {
        out.push_str(&rest[..i]);
        rest = &rest[i..];
        if let Some((ch, n)) = entity(rest) {
            out.push(ch);
            rest = &rest[n..];
        } else {
            out.push('&');
            rest = &rest[1..];
        }
    }
    out.push_str(rest);
}

struct Finders {
    main: memchr::memmem::Finder<'static>,
    end_main_rev: memchr::memmem::FinderRev<'static>,
    code: memchr::memmem::Finder<'static>,
    end_script: memchr::memmem::Finder<'static>,
    end_noscript: memchr::memmem::Finder<'static>,
    end_section: memchr::memmem::Finder<'static>,
    end_div: memchr::memmem::Finder<'static>,
    tbe: memchr::memmem::Finder<'static>,
    ce: memchr::memmem::Finder<'static>,
    lex: memchr::memmem::Finder<'static>,
}

impl Finders {
    fn new() -> Self {
        Self {
            main: memchr::memmem::Finder::new(MAIN.as_bytes()),
            end_main_rev: memchr::memmem::FinderRev::new(b"</main>"),
            code: memchr::memmem::Finder::new(b"<code>"),
            end_script: memchr::memmem::Finder::new(b"</script>"),
            end_noscript: memchr::memmem::Finder::new(b"</noscript>"),
            end_section: memchr::memmem::Finder::new(b"</section>"),
            end_div: memchr::memmem::Finder::new(b"</div>"),
            tbe: memchr::memmem::Finder::new(b"TopologyByExample."),
            ce: memchr::memmem::Finder::new(b"Counterexamples."),
            lex: memchr::memmem::Finder::new("×ₗ".as_bytes()),
        }
    }
}

#[inline]
fn is_ascii_word_non_dot(b: u8) -> bool {
    is_ascii_word_byte(b) && b != b'.'
}

struct NonAsciiFilter {
    any: bool,
    lead_mask: [bool; 128],
    chars: FxHashSet<char>,
}

impl NonAsciiFilter {
    fn from_names(names: &FxHashSet<String>) -> Self {
        let mut lead_mask = [false; 128];
        let mut chars = FxHashSet::default();
        for n in names {
            // Only names made entirely of `word_char` can ever be matched by `scan_segment`.
            if !n.is_ascii() && n.chars().all(word_char) {
                for ch in n.chars() {
                    if !ch.is_ascii() {
                        let mut buf = [0u8; 4];
                        let s = ch.encode_utf8(&mut buf);
                        lead_mask[(s.as_bytes()[0] - 0x80) as usize] = true;
                        chars.insert(ch);
                    }
                }
            }
        }
        Self {
            any: !chars.is_empty(),
            lead_mask,
            chars,
        }
    }

    #[inline]
    fn matches_at(&self, bytes: &[u8]) -> Option<usize> {
        let b0 = bytes[0];
        if !self.lead_mask[(b0 - 0x80) as usize] {
            return None;
        }
        let s = std::str::from_utf8(bytes).ok()?;
        let ch = s.chars().next()?;
        if self.chars.contains(&ch) {
            Some(ch.len_utf8())
        } else {
            None
        }
    }
}

#[inline]
fn seg_has_any_trigger_or_non_ascii(tb: &[u8], naf: &NonAsciiFilter, eff_min_len: usize) -> bool {
    let len = tb.len();
    let mut prev = 0u8;
    let mut word_len = 0usize;
    let mut word_trig = false;
    let mut i = 0;
    while i < len {
        // 8-byte SWAR fast-skip: when `!word_trig`, any 8-byte chunk with all bytes ASCII
        // (`(w & 0x80..) == 0`) and NO byte in `0x2E..=0x5A` (which covers `.`, `0..9`, `A..Z`)
        // cannot trigger `aA`, `A0`, `x.y`, `×ₗ`, or any non-ASCII char.
        if !word_trig && i + 8 <= len {
            let mut skipped = false;
            while i + 8 <= len {
                let w = u64::from_ne_bytes([
                    tb[i], tb[i + 1], tb[i + 2], tb[i + 3], tb[i + 4], tb[i + 5], tb[i + 6], tb[i + 7],
                ]);
                if (w & 0x8080_8080_8080_8080) != 0 {
                    break;
                }
                // For ASCII bytes (0x00..=0x7F), adding 0x52 or 0x25 never overflows 0xFF (no cross-lane carry).
                let lo = w.wrapping_add(0x5252_5252_5252_5252);
                let hi = w.wrapping_add(0x2525_2525_2525_2525);
                if ((lo & !hi) & 0x8080_8080_8080_8080) != 0 {
                    break;
                }
                i += 8;
                skipped = true;
            }
            if skipped {
                let last = tb[i - 1];
                if is_ascii_word_byte(last) {
                    prev = last;
                    // Count trailing word length only if needed for a trigger right after this chunk.
                    let mut k = i - 1;
                    while k > 0 && is_ascii_word_byte(tb[k - 1]) {
                        k -= 1;
                    }
                    word_len = i - k;
                } else {
                    prev = 0;
                    word_len = 0;
                }
                if i >= len {
                    break;
                }
            }
        }
        let b = tb[i];
        // Ultra-fast path for lowercase ASCII letters and spaces (>85% of reader text).
        if b.wrapping_sub(b'a') < 26 {
            word_len += 1;
            if word_trig && word_len >= eff_min_len {
                return true;
            }
            prev = b;
            i += 1;
            continue;
        }
        if b == b' ' {
            prev = 0;
            word_len = 0;
            word_trig = false;
            i += 1;
            continue;
        }
        if b >= 0x80 {
            if b == 0xC3
                && i + 5 <= len
                && tb[i + 1] == 0x97
                && tb[i + 2] == 0xE2
                && tb[i + 3] == 0x82
                && tb[i + 4] == 0x97
            {
                return true;
            }
            if naf.any && naf.matches_at(&tb[i..]).is_some() {
                return true;
            }
            prev = 0;
            word_len = 0;
            word_trig = false;
            // Advance past this UTF-8 char
            let step = if b < 0xE0 { 2 } else if b < 0xF0 { 3 } else { 4 };
            i = (i + step).min(len);
            continue;
        }
        if is_ascii_word_byte(b) {
            word_len += 1;
            if !word_trig
                && ((prev.is_ascii_lowercase() && b.is_ascii_uppercase())
                    || (prev.is_ascii_uppercase() && b.is_ascii_digit())
                    || (b == b'.'
                        && is_ascii_word_non_dot(prev)
                        && i + 1 < len
                        && (if naf.any {
                            tb[i + 1] >= 0x80 || is_ascii_word_non_dot(tb[i + 1])
                        } else {
                            is_ascii_word_non_dot(tb[i + 1])
                        })))
            {
                word_trig = true;
            }
            if word_trig && word_len >= eff_min_len {
                return true;
            }
            prev = b;
        } else {
            prev = 0;
            word_len = 0;
            word_trig = false;
        }
        i += 1;
    }
    false
}

#[inline]
#[allow(clippy::too_many_arguments)]
fn scan_segment(
    seg: &str,
    names: &FxHashSet<String>,
    all_triggered: bool,
    naf: &NonAsciiFilter,
    min_len: usize,
    finders: &Finders,
    found: &mut Vec<String>,
    rule_hit: &mut bool,
    already_checked: bool,
) {
    let tb = seg.as_bytes();
    let len = tb.len();
    if names.is_empty() {
        if !*rule_hit
            && len >= 5
            && (finders.tbe.find(tb).is_some()
                || finders.ce.find(tb).is_some()
                || finders.lex.find(tb).is_some())
        {
            *rule_hit = true;
        }
        return;
    }
    if !already_checked && all_triggered && !seg_has_any_trigger_or_non_ascii(tb, naf, min_len.min(16)) {
        return;
    }
    let mut i = 0;
    while i < len {
        while i < len {
            let b = tb[i];
            if b < 128 {
                if is_ascii_word_byte(b) {
                    break;
                }
                i += 1;
            } else {
                if !*rule_hit && b == 0xC3 && seg[i..].starts_with("×ₗ") {
                    *rule_hit = true;
                }
                let c = seg[i..].chars().next().unwrap();
                if word_char(c) {
                    break;
                }
                i += c.len_utf8();
            }
        }
        let start = i;
        let mut has_non_ascii = false;
        let mut has_dot = false;
        let mut has_trigger = false;
        let mut prev = 0u8;
        while i < len {
            let b = tb[i];
            if b < 128 {
                if !is_ascii_word_byte(b) {
                    break;
                }
                if b == b'.' {
                    has_dot = true;
                } else if (prev.is_ascii_lowercase() && b.is_ascii_uppercase())
                    || (prev.is_ascii_uppercase() && b.is_ascii_digit())
                {
                    has_trigger = true;
                }
                prev = b;
                i += 1;
            } else {
                if !*rule_hit && b == 0xC3 && seg[i..].starts_with("×ₗ") {
                    *rule_hit = true;
                }
                let c = seg[i..].chars().next().unwrap();
                if !word_char(c) {
                    break;
                }
                has_non_ascii = true;
                prev = 0;
                i += c.len_utf8();
            }
        }
        if i > start {
            if has_dot && !*rule_hit && i - start >= 16 {
                let wb = &tb[start..i];
                if finders.tbe.find(wb).is_some() || finders.ce.find(wb).is_some() {
                    *rule_hit = true;
                }
            }
            if i - start >= min_len && (!has_non_ascii || naf.any) {
                if !all_triggered || has_trigger || has_dot {
                    let w = if has_dot {
                        seg[start..i].trim_matches('.')
                    } else {
                        &seg[start..i]
                    };
                    if w.len() >= min_len
                        && (!all_triggered || has_trigger || memchr::memchr(b'.', w.as_bytes()).is_some())
                        && names.contains(w)
                    {
                        found.push(w.to_string());
                    }
                }
            }
        }
    }
}

#[allow(clippy::too_many_arguments)]
fn findings_slow(
    main: &str,
    after: &str,
    names: &FxHashSet<String>,
    all_triggered: bool,
    naf: &NonAsciiFilter,
    min_len: usize,
    finders: &Finders,
    text: &mut String,
) -> Findings {
    reader_text_into(main, text);
    let mut found: Vec<String> = Vec::new();
    let mut _rule_hit = false;
    scan_segment(text, names, all_triggered, naf, min_len, finders, &mut found, &mut _rule_hit, false);
    found.sort();
    found.dedup();
    Findings {
        code: finders.code.find(after.as_bytes()).is_some(),
        rule: rule(text),
        names: found,
    }
}

#[allow(clippy::too_many_arguments)]
fn findings_bytes_with_buf(
    raw: &[u8],
    path: &str,
    names: &FxHashSet<String>,
    all_triggered: bool,
    naf: &NonAsciiFilter,
    min_len: usize,
    finders: &Finders,
    text: &mut String,
) -> Result<Option<Findings>, String> {
    let Some(main_pos) = finders.main.find(raw) else {
        return Ok(None);
    };
    let after_bytes = &raw[main_pos + MAIN.len()..];
    let main_bytes = match finders.end_main_rev.rfind(after_bytes) {
        Some(end) => &after_bytes[..end],
        None => after_bytes,
    };
    Ok(Some(findings_in_main_bytes(
        main_bytes,
        after_bytes,
        path,
        names,
        all_triggered,
        naf,
        min_len,
        finders,
        text,
    )?))
}

#[allow(clippy::too_many_arguments)]
fn scan_segment_bytes(
    seg: &[u8],
    path: &str,
    names: &FxHashSet<String>,
    all_triggered: bool,
    naf: &NonAsciiFilter,
    min_len: usize,
    finders: &Finders,
    text: &mut String,
    found: &mut Vec<String>,
    rule_hit: &mut bool,
) -> Result<(), String> {
    if names.is_empty() {
        if !*rule_hit
            && seg.len() >= 5
            && (finders.tbe.find(seg).is_some()
                || finders.ce.find(seg).is_some()
                || finders.lex.find(seg).is_some())
        {
            *rule_hit = true;
        }
        return Ok(());
    }
    if memchr::memchr(b'&', seg).is_none() {
        if all_triggered && !seg_has_any_trigger_or_non_ascii(seg, naf, min_len.min(16)) {
            return Ok(());
        }
        let s = std::str::from_utf8(seg).map_err(|e| format!("{path}: {e}"))?;
        scan_segment(s, names, all_triggered, naf, min_len, finders, found, rule_hit, true);
    } else {
        let s = std::str::from_utf8(seg).map_err(|e| format!("{path}: {e}"))?;
        decode_entities_into(s, text);
        scan_segment(text, names, all_triggered, naf, min_len, finders, found, rule_hit, false);
    }
    Ok(())
}

/// Fast 16-byte SIMD search for `b'>'` starting at the beginning of `bytes`.
/// Optimized for short HTML tags (2..64 bytes) where avoiding `memchr` call setup pays off.
#[cfg(any(target_arch = "aarch64", target_arch = "x86_64"))]
#[inline(always)]
fn find_gt_fast(bytes: &[u8]) -> Option<usize> {
    let len = bytes.len();
    let mut pos = 0usize;
    #[cfg(target_arch = "aarch64")]
    unsafe {
        use std::arch::aarch64::*;
        let ptr = bytes.as_ptr();
        let v_gt = vdupq_n_u8(b'>');
        const WEIGHTS: [u8; 16] = [1, 2, 4, 8, 16, 32, 64, 128, 1, 2, 4, 8, 16, 32, 64, 128];
        let weights = vld1q_u8(WEIGHTS.as_ptr());
        while pos + 16 <= len {
            let v = vld1q_u8(ptr.add(pos));
            let eq = vceqq_u8(v, v_gt);
            if vmaxvq_u8(eq) != 0 {
                let masked = vandq_u8(eq, weights);
                let lo = vaddv_u8(vget_low_u8(masked)) as u32;
                let hi = vaddv_u8(vget_high_u8(masked)) as u32;
                let mask = lo | (hi << 8);
                return Some(pos + mask.trailing_zeros() as usize);
            }
            pos += 16;
        }
    }
    #[cfg(target_arch = "x86_64")]
    unsafe {
        use std::arch::x86_64::*;
        let ptr = bytes.as_ptr();
        let v_gt = _mm_set1_epi8(b'>' as i8);
        while pos + 16 <= len {
            let v = _mm_loadu_si128(ptr.add(pos) as *const __m128i);
            let mask = _mm_movemask_epi8(_mm_cmpeq_epi8(v, v_gt)) as u32;
            if mask != 0 {
                return Some(pos + mask.trailing_zeros() as usize);
            }
            pos += 16;
        }
    }
    while pos < len {
        if bytes[pos] == b'>' {
            return Some(pos);
        }
        pos += 1;
    }
    None
}

/// (The vectors above are part of every machine of those two kinds; others search with `memchr`.)
#[cfg(not(any(target_arch = "aarch64", target_arch = "x86_64")))]
#[inline(always)]
fn find_gt_fast(bytes: &[u8]) -> Option<usize> {
    memchr::memchr(b'>', bytes)
}

/// Scan `bytes` from 0 to the first `b'<'` (or `bytes.len()`), simultaneously checking whether
/// any byte before `<` can trigger an `all_triggered` name or `rule`:
/// - `b'&'` (HTML character reference)
/// - `b'.'` (qualified name / namespace rule)
/// - `0x82` followed by `0x97` (tail of `×ₗ` = `C3 97 E2 82 97`)
/// - `a..=z` followed by `A..=Z` (`aA` camelCase trigger)
/// - `A..=Z` followed by `0..=9` (`A0` upper+digit trigger)
///
/// When `all_triggered` holds, every name in `names` (including non-ASCII ones such as `IsGδ`)
/// contains `.`, `aA`, or `A0`, so ordinary UTF-8 prose/math characters (`×`, `⊔`, `–`, `Č`, `✓`,
/// `“`, `’`) never cause false triggers.
/// Returns `(lt_offset, has_trigger)`.
#[inline(always)]
fn scan_text_to_lt_triggered(bytes: &[u8]) -> (usize, bool) {
    #[cfg(any(target_arch = "aarch64", target_arch = "x86_64"))]
    let len = bytes.len();
    #[cfg_attr(not(any(target_arch = "aarch64", target_arch = "x86_64")), allow(unused_mut))]
    let mut pos = 0usize;

    #[cfg(target_arch = "aarch64")]
    unsafe {
        use std::arch::aarch64::*;
        let ptr = bytes.as_ptr();
        let v_lt = vdupq_n_u8(b'<');
        let v_amp = vdupq_n_u8(b'&');
        let v_dot = vdupq_n_u8(b'.');
        let v_82 = vdupq_n_u8(0x82);
        let v_97 = vdupq_n_u8(0x97);
        let v_a = vdupq_n_u8(b'a');
        let v_cap_a = vdupq_n_u8(b'A');
        let v_0 = vdupq_n_u8(b'0');
        let v_26 = vdupq_n_u8(26);
        let v_10 = vdupq_n_u8(10);
        const WEIGHTS: [u8; 16] = [1, 2, 4, 8, 16, 32, 64, 128, 1, 2, 4, 8, 16, 32, 64, 128];
        let weights = vld1q_u8(WEIGHTS.as_ptr());
        let mut prev_lower = vdupq_n_u8(0);
        let mut prev_upper = vdupq_n_u8(0);
        let mut prev_82 = vdupq_n_u8(0);

        while pos + 16 <= len {
            let v = vld1q_u8(ptr.add(pos));
            let lt = vceqq_u8(v, v_lt);
            let special = vorrq_u8(vceqq_u8(v, v_amp), vceqq_u8(v, v_dot));
            let is_82 = vceqq_u8(v, v_82);
            let is_97 = vceqq_u8(v, v_97);
            let lex_pair = vandq_u8(vextq_u8(prev_82, is_82, 15), is_97);
            let lower = vcltq_u8(vsubq_u8(v, v_a), v_26);
            let upper = vcltq_u8(vsubq_u8(v, v_cap_a), v_26);
            let digit = vcltq_u8(vsubq_u8(v, v_0), v_10);
            let shifted_lower = vextq_u8(prev_lower, lower, 15);
            let shifted_upper = vextq_u8(prev_upper, upper, 15);
            let trig = vorrq_u8(
                vorrq_u8(special, lex_pair),
                vorrq_u8(vandq_u8(shifted_lower, upper), vandq_u8(shifted_upper, digit)),
            );

            if vmaxvq_u8(lt) != 0 {
                let lt_masked = vandq_u8(lt, weights);
                let lt_mask = (vaddv_u8(vget_low_u8(lt_masked)) as u32)
                    | ((vaddv_u8(vget_high_u8(lt_masked)) as u32) << 8);
                let tz = lt_mask.trailing_zeros() as usize;
                let has_trig = if tz == 0 || vmaxvq_u8(trig) == 0 {
                    false
                } else {
                    let t_masked = vandq_u8(trig, weights);
                    let t_mask = (vaddv_u8(vget_low_u8(t_masked)) as u32)
                        | ((vaddv_u8(vget_high_u8(t_masked)) as u32) << 8);
                    (t_mask & ((1u32 << tz) - 1)) != 0
                };
                return (pos + tz, has_trig);
            }
            if vmaxvq_u8(trig) != 0 {
                let rest_lt = memchr::memchr(b'<', &bytes[pos + 16..]).map_or(len, |j| pos + 16 + j);
                return (rest_lt, true);
            }
            prev_lower = lower;
            prev_upper = upper;
            prev_82 = is_82;
            pos += 16;
        }
    }

    #[cfg(target_arch = "x86_64")]
    unsafe {
        use std::arch::x86_64::*;
        let ptr = bytes.as_ptr();
        let v_lt = _mm_set1_epi8(b'<' as i8);
        let v_amp = _mm_set1_epi8(b'&' as i8);
        let v_dot = _mm_set1_epi8(b'.' as i8);
        let v_82 = _mm_set1_epi8(0x82u8 as i8);
        let v_97 = _mm_set1_epi8(0x97u8 as i8);
        // Unsigned range check via signed `_mm_cmpgt_epi8`:
        // `v in lo..=lo+w-1` iff `((v - (lo + 128)) as i8) < (-128 + w) as i8`.
        let v_a_off = _mm_set1_epi8(b'a'.wrapping_add(128) as i8);
        let v_cap_a_off = _mm_set1_epi8(b'A'.wrapping_add(128) as i8);
        let v_0_off = _mm_set1_epi8(b'0'.wrapping_add(128) as i8);
        let v_lim26 = _mm_set1_epi8((-128i8).wrapping_add(26));
        let v_lim10 = _mm_set1_epi8((-128i8).wrapping_add(10));
        let mut prev_lower = _mm_setzero_si128();
        let mut prev_upper = _mm_setzero_si128();
        let mut prev_82 = _mm_setzero_si128();

        while pos + 16 <= len {
            let v = _mm_loadu_si128(ptr.add(pos) as *const __m128i);
            let lt_mask = _mm_movemask_epi8(_mm_cmpeq_epi8(v, v_lt)) as u32;
            let amp_dot = _mm_or_si128(_mm_cmpeq_epi8(v, v_amp), _mm_cmpeq_epi8(v, v_dot));
            let is_82 = _mm_cmpeq_epi8(v, v_82);
            let is_97 = _mm_cmpeq_epi8(v, v_97);
            let shifted_82 = _mm_or_si128(_mm_slli_si128(is_82, 1), prev_82);
            let lex_pair = _mm_and_si128(shifted_82, is_97);
            let lower = _mm_cmpgt_epi8(v_lim26, _mm_sub_epi8(v, v_a_off));
            let upper = _mm_cmpgt_epi8(v_lim26, _mm_sub_epi8(v, v_cap_a_off));
            let digit = _mm_cmpgt_epi8(v_lim10, _mm_sub_epi8(v, v_0_off));
            let shifted_lower = _mm_or_si128(_mm_slli_si128(lower, 1), prev_lower);
            let shifted_upper = _mm_or_si128(_mm_slli_si128(upper, 1), prev_upper);
            let trig_vec = _mm_or_si128(
                _mm_or_si128(amp_dot, lex_pair),
                _mm_or_si128(_mm_and_si128(shifted_lower, upper), _mm_and_si128(shifted_upper, digit)),
            );
            let trig_mask = _mm_movemask_epi8(trig_vec) as u32;

            if lt_mask != 0 {
                let tz = lt_mask.trailing_zeros() as usize;
                let has_trig = tz > 0 && (trig_mask & ((1u32 << tz) - 1)) != 0;
                return (pos + tz, has_trig);
            }
            if trig_mask != 0 {
                let rest_lt = memchr::memchr(b'<', &bytes[pos + 16..]).map_or(len, |j| pos + 16 + j);
                return (rest_lt, true);
            }
            prev_lower = _mm_srli_si128(lower, 15);
            prev_upper = _mm_srli_si128(upper, 15);
            prev_82 = _mm_srli_si128(is_82, 15);
            pos += 16;
        }
    }

    scan_text_to_lt_from(bytes, pos)
}

/// [`scan_text_to_lt_triggered`] a byte at a time from `pos`, before which there is no `<` and
/// nothing that triggers: what is left after the vectors, and all of it on other machines.
fn scan_text_to_lt_from(bytes: &[u8], mut pos: usize) -> (usize, bool) {
    let len = bytes.len();
    let mut prev = if pos > 0 { bytes[pos - 1] } else { 0 };
    while pos < len {
        let b = bytes[pos];
        if b == b'<' {
            return (pos, false);
        }
        if b == b'&'
            || b == b'.'
            || (prev == 0x82 && b == 0x97)
            || (prev.is_ascii_lowercase() && b.is_ascii_uppercase())
            || (prev.is_ascii_uppercase() && b.is_ascii_digit())
        {
            let rest_lt = memchr::memchr(b'<', &bytes[pos + 1..]).map_or(len, |j| pos + 1 + j);
            return (rest_lt, true);
        }
        prev = b;
        pos += 1;
    }
    (len, false)
}

#[allow(clippy::too_many_arguments)]
fn findings_in_main_bytes(
    main: &[u8],
    after: &[u8],
    path: &str,
    names: &FxHashSet<String>,
    all_triggered: bool,
    naf: &NonAsciiFilter,
    min_len: usize,
    finders: &Finders,
    text: &mut String,
) -> Result<Findings, String> {
    let mut found: Vec<String> = Vec::new();
    let mut has_code = false;
    let mut rule_hit = false;
    let mut pos = 0usize;
    let len = main.len();
    let seg_min = min_len.min(5);
    let fast_text = all_triggered && !names.is_empty();
    // whether text ends where a skipped block, or several, began
    let mut joins = false;

    while pos < len {
        let seg_start = pos;
        let seg_needs_scan = if main[pos] == b'<' {
            false
        } else if fast_text {
            let (lt_off, trig) = scan_text_to_lt_triggered(&main[pos..]);
            pos += lt_off;
            trig
        } else {
            match memchr::memchr(b'<', &main[pos..]) {
                Some(i) => {
                    pos += i;
                    true
                }
                None => {
                    pos = len;
                    true
                }
            }
        };
        let seg = &main[seg_start..pos];
        if seg_needs_scan && seg.len() >= seg_min {
            scan_segment_bytes(
                seg, path, names, all_triggered, naf, min_len, finders, text, &mut found, &mut rule_hit,
            )?;
        }
        if pos >= len {
            break;
        }
        // `main[pos] == b'<'`
        let rb = &main[pos..];
        let b1 = match rb.get(1) {
            Some(&b) => b,
            None => break,
        };
        if matches!(b1, b's' | b'n' | b'd' | b'c') {
            if !(b1 == b's' && rb.get(2) == Some(&b'p')) {
                let skipped = match b1 {
                    b's' => {
                        if rb.starts_with(b"<script") {
                            finders.end_script.find(&rb[7..]).map(|j| 7 + j + 9)
                        } else if rb.starts_with(b"<section class=\"references\"") {
                            finders.end_section.find(&rb[27..]).map(|j| 27 + j + 10)
                        } else {
                            None
                        }
                    }
                    b'n' => {
                        if rb.starts_with(b"<noscript>") {
                            finders.end_noscript.find(&rb[10..]).map(|j| 10 + j + 11)
                        } else {
                            None
                        }
                    }
                    b'd' => {
                        if rb.starts_with(b"<div class=\"proof-refs\">") {
                            finders.end_div.find(&rb[24..]).map(|j| 24 + j + 6)
                        } else {
                            None
                        }
                    }
                    _ => None,
                };
                if let Some(skip_len) = skipped {
                    if !has_code && finders.code.find(&rb[..skip_len]).is_some() {
                        has_code = true;
                    }
                    pos += skip_len;
                    let rest = &main[pos..];
                    // (the text on its two sides may make one word, or one symbol)
                    joins = seg.last().map_or(joins, |b| !b.is_ascii_whitespace());
                    if joins {
                        let starts_text = rest.first().is_some_and(|b| *b != b'<' && !b.is_ascii_whitespace());
                        if starts_text {
                            let main_s = std::str::from_utf8(main).map_err(|e| format!("{path}: {e}"))?;
                            let after_s = std::str::from_utf8(after).map_err(|e| format!("{path}: {e}"))?;
                            return Ok(findings_slow(
                                main_s, after_s, names, all_triggered, naf, min_len, finders, text,
                            ));
                        }
                    }
                    continue;
                }
                if !has_code && b1 == b'c' && rb.starts_with(b"<code>") {
                    has_code = true;
                }
            }
        }
        joins = false;
        match find_gt_fast(&rb[1..]) {
            Some(j) if j > 0 => {
                pos += j + 2;
            }
            _ => {
                pos += 1;
            }
        }
    }
    if !has_code && after.len() > main.len() {
        has_code = finders.code.find(&after[main.len()..]).is_some();
    }
    let rule_res = if rule_hit {
        let main_s = std::str::from_utf8(main).map_err(|e| format!("{path}: {e}"))?;
        reader_text_into(main_s, text);
        rule(text)
    } else {
        None
    };
    found.sort();
    found.dedup();
    Ok(Findings {
        code: has_code,
        rule: rule_res,
        names: found,
    })
}

#[allow(clippy::too_many_arguments)]
fn findings_with_buf(
    html: &str,
    names: &FxHashSet<String>,
    all_triggered: bool,
    naf: &NonAsciiFilter,
    min_len: usize,
    finders: &Finders,
    text: &mut String,
) -> Option<Findings> {
    let main_pos = finders.main.find(html.as_bytes())?;
    let after = &html[main_pos + MAIN.len()..];
    let main = match finders.end_main_rev.rfind(after.as_bytes()) {
        Some(end) => &after[..end],
        None => after,
    };
    Some(
        findings_in_main_bytes(
            main.as_bytes(),
            after.as_bytes(),
            "<str>",
            names,
            all_triggered,
            naf,
            min_len,
            finders,
            text,
        )
        .expect("valid UTF-8 str"),
    )
}

/// What the page shows of Lean: None for a page without the main element.
pub fn findings(html: &str, names: &FxHashSet<String>) -> Option<Findings> {
    let all_triggered = names.iter().all(|n| has_ident_trigger(n));
    let naf = NonAsciiFilter::from_names(names);
    let min_len = names.iter().map(String::len).min().unwrap_or(1).max(1);
    let finders = Finders::new();
    let mut buf = String::new();
    findings_with_buf(html, names, all_triggered, &naf, min_len, &finders, &mut buf)
}

/// Pre-compiled name table for [`findings_of_files_prepared`], so multiple forked workers or
/// batches can reuse the `FxHashSet` and `NonAsciiFilter` without rebuilding them per call.
pub struct PreparedNames {
    names: FxHashSet<String>,
    all_triggered: bool,
    naf: NonAsciiFilter,
    min_len: usize,
}

impl PreparedNames {
    pub fn new(names: FxHashSet<String>) -> Self {
        let all_triggered = names.iter().all(|n| has_ident_trigger(n));
        let naf = NonAsciiFilter::from_names(&names);
        let min_len = names.iter().map(String::len).min().unwrap_or(1).max(1);
        Self {
            names,
            all_triggered,
            naf,
            min_len,
        }
    }
}

/// [`findings`] of each file, read in parallel (fork-safe scoped threads with dynamic
/// work-stealing so large space pages balance evenly with small theorem pages).
pub fn findings_of_files(paths: &[String], names: &FxHashSet<String>) -> Result<Vec<Option<Findings>>, String> {
    findings_of_files_with_threads(paths, names, 0)
}

pub fn findings_of_files_with_threads(
    paths: &[String],
    names: &FxHashSet<String>,
    max_threads: usize,
) -> Result<Vec<Option<Findings>>, String> {
    let all_triggered = names.iter().all(|n| has_ident_trigger(n));
    let naf = NonAsciiFilter::from_names(names);
    let min_len = names.iter().map(String::len).min().unwrap_or(1).max(1);
    findings_of_files_inner(paths, names, all_triggered, &naf, min_len, max_threads)
}

pub fn findings_of_files_prepared(
    paths: &[String],
    prepared: &PreparedNames,
    max_threads: usize,
) -> Result<Vec<Option<Findings>>, String> {
    findings_of_files_inner(
        paths,
        &prepared.names,
        prepared.all_triggered,
        &prepared.naf,
        prepared.min_len,
        max_threads,
    )
}

fn findings_of_files_inner(
    paths: &[String],
    names: &FxHashSet<String>,
    all_triggered: bool,
    naf: &NonAsciiFilter,
    min_len: usize,
    max_threads: usize,
) -> Result<Vec<Option<Findings>>, String> {
    let finders = Finders::new();
    let nthreads = crate::par::thread_count(paths.len(), max_threads, 16);
    if nthreads <= 1 {
        let mut buf = String::new();
        let mut html_buf = Vec::new();
        let mut out = Vec::with_capacity(paths.len());
        for p in paths {
            html_buf.clear();
            let mut f = std::fs::File::open(p).map_err(|e| format!("{p}: {e}"))?;
            std::io::Read::read_to_end(&mut f, &mut html_buf).map_err(|e| format!("{p}: {e}"))?;
            out.push(findings_bytes_with_buf(
                &html_buf, p, names, all_triggered, naf, min_len, &finders, &mut buf,
            )?);
        }
        return Ok(out);
    }
    let next = std::sync::atomic::AtomicUsize::new(0);
    let batch = 8usize;
    let finders_ref = &finders;
    let naf_ref = naf;
    let per_thread: Vec<Result<Vec<(usize, Option<Findings>)>, String>> = std::thread::scope(|scope| {
        let next_ref = &next;
        let handles: Vec<_> = (0..nthreads)
            .map(|_| {
                scope.spawn(move || {
                    let mut buf = String::new();
                    let mut html_buf = Vec::new();
                    let mut local = Vec::with_capacity(paths.len() / nthreads + batch);
                    loop {
                        let start = next_ref.fetch_add(batch, std::sync::atomic::Ordering::Relaxed);
                        if start >= paths.len() {
                            break;
                        }
                        let end = (start + batch).min(paths.len());
                        for (idx, p) in paths[start..end].iter().enumerate() {
                            html_buf.clear();
                            let mut f = std::fs::File::open(p).map_err(|e| format!("{p}: {e}"))?;
                            std::io::Read::read_to_end(&mut f, &mut html_buf)
                                .map_err(|e| format!("{p}: {e}"))?;
                            local.push((
                                start + idx,
                                findings_bytes_with_buf(
                                    &html_buf, p, names, all_triggered, naf_ref, min_len, finders_ref, &mut buf,
                                )?,
                            ));
                        }
                    }
                    Ok(local)
                })
            })
            .collect();
        handles
            .into_iter()
            .map(|h| h.join().expect("readertext worker panicked"))
            .collect()
    });
    let mut out: Vec<Option<Findings>> = vec![None; paths.len()];
    for part in per_thread {
        for (idx, val) in part? {
            out[idx] = val;
        }
    }
    Ok(out)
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
fn references_inspect_with_open(
    html: &str,
    refs_open: &str,
    check_sections: &[String],
) -> (Option<Vec<String>>, Vec<Option<usize>>) {
    let items = if let Some(start) = html.find(refs_open) {
        let after = &html[start + refs_open.len()..];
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
    } else if check_sections.len() >= 4 {
        // Single-pass index of all `<section class="cell-detail" id="..."` and
        // `<section class="result-detail" id="..."` sections in `html`, avoiding O(|sections| * |html|).
        let mut by_opening: rustc_hash::FxHashMap<&str, usize> =
            rustc_hash::FxHashMap::with_capacity_and_hasher(check_sections.len(), Default::default());
        let hb = html.as_bytes();
        let sec_finder = memchr::memmem::Finder::new(b"<section class=\"");
        let end_finder = memchr::memmem::Finder::new(b"</section>");
        let proof_finder = memchr::memmem::Finder::new(b"<div class=\"proof-refs\">");
        let mut pos = 0usize;
        while let Some(rel) = sec_finder.find(&hb[pos..]) {
            let start = pos + rel;
            let after_cls = &hb[start + 16..];
            let matched_prefix = if after_cls.starts_with(b"cell-detail\" id=\"") {
                Some(16 + 17)
            } else if after_cls.starts_with(b"result-detail\" id=\"") {
                Some(16 + 19)
            } else {
                None
            };
            if let Some(id_off) = matched_prefix {
                let id_start = start + id_off;
                if let Some(q_rel) = memchr::memchr(b'"', &hb[id_start..]) {
                    let opening_end = id_start + q_rel + 1;
                    let opening = &html[start..opening_end];
                    if let Some(end_rel) = end_finder.find(&hb[opening_end..]) {
                        let sec_end = opening_end + end_rel + 10;
                        let count = proof_finder.find_iter(&hb[start..sec_end]).count();
                        by_opening.entry(opening).or_insert(count);
                        pos = sec_end;
                        continue;
                    }
                }
            }
            pos = start + 16;
        }
        check_sections
            .iter()
            .map(|opening| {
                if let Some(&c) = by_opening.get(opening.as_str()) {
                    Some(c)
                } else {
                    let start = memchr::memmem::find(hb, opening.as_bytes())?;
                    let after = &hb[start + opening.len()..];
                    let end = end_finder.find(after)?;
                    Some(proof_finder.find_iter(&hb[start..start + opening.len() + end + 10]).count())
                }
            })
            .collect()
    } else {
        let hb = html.as_bytes();
        let end_finder = memchr::memmem::Finder::new(b"</section>");
        let proof_finder = memchr::memmem::Finder::new(b"<div class=\"proof-refs\">");
        check_sections
            .iter()
            .map(|opening| {
                let start = memchr::memmem::find(hb, opening.as_bytes())?;
                let after = &hb[start + opening.len()..];
                let end = end_finder.find(after)?;
                Some(proof_finder.find_iter(&hb[start..start + opening.len() + end + 10]).count())
            })
            .collect()
    };
    (items, counts)
}

pub fn references_inspect(
    html: &str,
    check_sections: &[String],
) -> (Option<Vec<String>>, Vec<Option<usize>>) {
    references_inspect_with_open(
        html,
        "<section class=\"references\" aria-labelledby=\"refs-h\">",
        check_sections,
    )
}

/// Index all `<section class="member" id="m-{sid}"...` sections in a family HTML page in a single pass.
fn index_member_sections<'a>(html: &'a str) -> rustc_hash::FxHashMap<&'a str, &'a str> {
    let hb = html.as_bytes();
    let finder = memchr::memmem::Finder::new(b"<section class=\"member\" id=\"m-");
    let mut starts: Vec<(&'a str, usize)> = Vec::new();
    let mut pos = 0usize;
    while let Some(rel) = finder.find(&hb[pos..]) {
        let start = pos + rel;
        let id_start = start + 30; // len of `<section class="member" id="m-`
        if let Some(q) = memchr::memchr(b'"', &hb[id_start..]) {
            let sid = &html[id_start..id_start + q];
            starts.push((sid, start));
            pos = id_start + q + 1;
        } else {
            pos = id_start;
        }
    }
    let tail_end = {
        let mut e = html.len();
        if let Some(last_start) = starts.last().map(|&(_, s)| s) {
            let rest = &hb[last_start + 1..];
            for pat in [
                b"<section class=\"references\" aria-labelledby=\"refs-h\">".as_slice(),
                b"</main>".as_slice(),
            ] {
                if let Some(rel) = memchr::memmem::find(rest, pat) {
                    let p = last_start + 1 + rel;
                    if p < e {
                        e = p;
                    }
                }
            }
        }
        e
    };
    let mut map = rustc_hash::FxHashMap::with_capacity_and_hasher(starts.len(), Default::default());
    for (i, &(sid, start)) in starts.iter().enumerate() {
        let end = if i + 1 < starts.len() { starts[i + 1].1 } else { tail_end };
        map.entry(sid).or_insert(&html[start..end]);
    }
    map
}

/// Extract `href="#m-{sid}-p-([a-z0-9-]+)"` entries from a family member section's facts-list.
fn facts_listed_with_prefix(html: &str, href_prefix: &str) -> Vec<String> {
    const OPEN: &str = "<ul class=\"facts-list\">";
    const CLOSE: &str = "</ul>";
    let Some(start) = html.find(OPEN) else { return Vec::new() };
    let after = &html[start + OPEN.len()..];
    let Some(end) = after.find(CLOSE) else { return Vec::new() };
    let mut block = &after[..end];
    let mut out = Vec::new();
    while let Some(i) = block.find(href_prefix) {
        let rest = &block[i + href_prefix.len()..];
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

/// Parallel facts-listed extraction for family pages: each job is `(family_html_path, member_sids)`.
pub fn family_facts_listed_of_files(
    jobs: &[(String, Vec<String>)],
) -> Result<Vec<Vec<Vec<String>>>, String> {
    crate::par::try_map_indexed(jobs, 0, 1, |(path, sids)| {
        let html = std::fs::read_to_string(path).map_err(|e| format!("{path}: {e}"))?;
        let sections = index_member_sections(&html);
        let mut out = Vec::with_capacity(sids.len());
        for sid in sids {
            let sec = sections
                .get(sid.as_str())
                .copied()
                .ok_or_else(|| format!("{path}: missing member section m-{sid}"))?;
            let href = format!("href=\"#m-{sid}-p-");
            out.push(facts_listed_with_prefix(sec, &href));
        }
        Ok(out)
    })
}

/// Parallel references inspection for family pages: each job is
/// `(family_html_path, vec![(sid, section_openings_with_m_prefix)])`.
pub fn family_references_of_files(
    jobs: &[(String, Vec<(String, Vec<String>)>)],
) -> Result<Vec<Vec<(Option<Vec<String>>, Vec<Option<usize>>)>>, String> {
    crate::par::try_map_indexed(jobs, 0, 1, |(path, members)| {
        let html = std::fs::read_to_string(path).map_err(|e| format!("{path}: {e}"))?;
        let sections = index_member_sections(&html);
        let mut out = Vec::with_capacity(members.len());
        for (sid, openings) in members {
            let sec = sections
                .get(sid.as_str())
                .copied()
                .ok_or_else(|| format!("{path}: missing member section m-{sid}"))?;
            let refs_open = format!("<section class=\"references\" aria-labelledby=\"m-{sid}-refs-h\">");
            out.push(references_inspect_with_open(sec, &refs_open, openings));
        }
        Ok(out)
    })
}

struct RefFinders {
    refs_open_rev: memchr::memmem::FinderRev<'static>,
    ul_end_sec: memchr::memmem::Finder<'static>,
    refs_h: memchr::memmem::Finder<'static>,
    sec_open: memchr::memmem::Finder<'static>,
    end_sec: memchr::memmem::Finder<'static>,
    proof_refs: memchr::memmem::Finder<'static>,
    li_open: memchr::memmem::Finder<'static>,
    li_close: memchr::memmem::Finder<'static>,
}

impl RefFinders {
    fn new() -> Self {
        Self {
            refs_open_rev: memchr::memmem::FinderRev::new(
                b"<section class=\"references\" aria-labelledby=\"refs-h\">",
            ),
            ul_end_sec: memchr::memmem::Finder::new(b"</ul>\n</section>"),
            refs_h: memchr::memmem::Finder::new(b"refs-h"),
            sec_open: memchr::memmem::Finder::new(b"<section class=\""),
            end_sec: memchr::memmem::Finder::new(b"</section>"),
            proof_refs: memchr::memmem::Finder::new(b"<div class=\"proof-refs\">"),
            li_open: memchr::memmem::Finder::new(b"<li>"),
            li_close: memchr::memmem::Finder::new(b"</li>"),
        }
    }
}

fn references_inspect_bytes(
    hb: &[u8],
    path: &str,
    check_sections: &[String],
    rf: &RefFinders,
) -> Result<(Option<Vec<String>>, Vec<Option<usize>>), String> {
    const REFS_OPEN_LEN: usize = "<section class=\"references\" aria-labelledby=\"refs-h\">".len();
    let items = if let Some(start) = rf.refs_open_rev.rfind(hb) {
        let after = &hb[start + REFS_OPEN_LEN..];
        if let Some(end) = rf.end_sec.find(after) {
            let mut body = &after[..end];
            let mut list = Vec::new();
            while let Some(li_start) = rf.li_open.find(body) {
                let inner = &body[li_start + 4..];
                let Some(li_end) = rf.li_close.find(inner) else { break };
                let s = std::str::from_utf8(&inner[..li_end]).map_err(|e| format!("{path}: {e}"))?;
                list.push(strip_tags_unescape(s));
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
    } else if check_sections.len() >= 4 {
        let mut wanted: rustc_hash::FxHashSet<&[u8]> =
            rustc_hash::FxHashSet::with_capacity_and_hasher(check_sections.len(), Default::default());
        for opening in check_sections {
            wanted.insert(opening.as_bytes());
        }
        let mut by_opening: rustc_hash::FxHashMap<&[u8], usize> =
            rustc_hash::FxHashMap::with_capacity_and_hasher(wanted.len(), Default::default());
        // Skip everything before the first `<section class="cell-detail"` or `result-detail`
        // (avoids scanning <nav>, <table class="detail">, and cardinals tables on space pages).
        let mut pos = 0usize;
        let mut first_detail: Option<usize> = None;
        while let Some(rel) = rf.sec_open.find(&hb[pos..]) {
            let start = pos + rel;
            let after_cls = &hb[start + 16..];
            if after_cls.starts_with(b"cell-detail\" id=\"")
                || after_cls.starts_with(b"result-detail\" id=\"")
            {
                first_detail = Some(start);
                break;
            }
            pos = start + 16;
        }
        if let Some(scan_start) = first_detail {
            let has_any_proof_refs = rf.proof_refs.find(&hb[scan_start..]).is_some();
            pos = scan_start;
            while by_opening.len() < wanted.len() {
                let Some(rel) = rf.sec_open.find(&hb[pos..]) else {
                    break;
                };
                let start = pos + rel;
                let after_cls = &hb[start + 16..];
                let matched_prefix = if after_cls.starts_with(b"cell-detail\" id=\"") {
                    Some(16 + 17)
                } else if after_cls.starts_with(b"result-detail\" id=\"") {
                    Some(16 + 19)
                } else {
                    None
                };
                if let Some(id_off) = matched_prefix {
                    let id_start = start + id_off;
                    if let Some(q_rel) = memchr::memchr(b'"', &hb[id_start..]) {
                        let opening_end = id_start + q_rel + 1;
                        let opening = &hb[start..opening_end];
                        if wanted.contains(opening) && !by_opening.contains_key(opening) {
                            if !has_any_proof_refs {
                                // Verify the section actually closes (matching original semantics).
                                if let Some(end_rel) = rf.end_sec.find(&hb[opening_end..]) {
                                    by_opening.insert(opening, 0);
                                    pos = opening_end + end_rel + 10;
                                    continue;
                                }
                            } else if let Some(end_rel) = rf.end_sec.find(&hb[opening_end..]) {
                                let sec_end = opening_end + end_rel + 10;
                                let count = rf.proof_refs.find_iter(&hb[start..sec_end]).count();
                                by_opening.insert(opening, count);
                                pos = sec_end;
                                continue;
                            }
                        }
                        pos = opening_end;
                        continue;
                    }
                }
                pos = start + 16;
            }
        }
        check_sections
            .iter()
            .map(|opening| {
                if let Some(&c) = by_opening.get(opening.as_bytes()) {
                    Some(c)
                } else {
                    let start = memchr::memmem::find(hb, opening.as_bytes())?;
                    let after = &hb[start + opening.len()..];
                    let end = rf.end_sec.find(after)?;
                    Some(rf.proof_refs.find_iter(&hb[start..start + opening.len() + end + 10]).count())
                }
            })
            .collect()
    } else {
        check_sections
            .iter()
            .map(|opening| {
                let start = memchr::memmem::find(hb, opening.as_bytes())?;
                let after = &hb[start + opening.len()..];
                let end = rf.end_sec.find(after)?;
                Some(rf.proof_refs.find_iter(&hb[start..start + opening.len() + end + 10]).count())
            })
            .collect()
    };
    Ok((items, counts))
}

fn read_and_inspect_references(
    p: &str,
    openings: &[String],
    rf: &RefFinders,
    html_buf: &mut Vec<u8>,
) -> Result<(Option<Vec<String>>, Vec<Option<usize>>), String> {
    use std::io::{Read, Seek, SeekFrom};
    const FAST_TAIL: usize = 4096;
    const TAIL_LEN: u64 = 16384;
    html_buf.clear();
    let mut f = std::fs::File::open(p).map_err(|e| format!("{p}: {e}"))?;
    let file_len = f.metadata().ok().map(|m| m.len());
    if openings.is_empty() {
        if let Some(len) = file_len {
            if len > FAST_TAIL as u64 {
                let mut stack_buf = [0u8; FAST_TAIL];
                f.seek(SeekFrom::End(-(FAST_TAIL as i64)))
                    .map_err(|e| format!("{p}: {e}"))?;
                f.read_exact(&mut stack_buf)
                    .map_err(|e| format!("{p}: {e}"))?;
                if rf.refs_open_rev.rfind(&stack_buf).is_some() {
                    return references_inspect_bytes(&stack_buf, p, openings, rf);
                }
                if rf.refs_h.find(&stack_buf).is_none() {
                    let ul_pos = rf.ul_end_sec.find(&stack_buf);
                    let no_refs = match ul_pos {
                        None => true,
                        Some(pos) => {
                            memchr::memmem::find(&stack_buf[..pos], b"<section ").is_some()
                                || memchr::memmem::rfind(&stack_buf, b"</details>\n</section>")
                                    .is_some()
                        }
                    };
                    if no_refs {
                        return Ok((None, Vec::new()));
                    }
                }
                if len > TAIL_LEN {
                    f.seek(SeekFrom::End(-(TAIL_LEN as i64)))
                        .map_err(|e| format!("{p}: {e}"))?;
                    html_buf.resize(TAIL_LEN as usize, 0);
                    f.read_exact(html_buf).map_err(|e| format!("{p}: {e}"))?;
                    if rf.refs_open_rev.rfind(html_buf.as_slice()).is_some() {
                        return references_inspect_bytes(html_buf.as_slice(), p, openings, rf);
                    }
                    let tail = html_buf.as_slice();
                    if rf.refs_h.find(tail).is_none() {
                        let ul_pos = rf.ul_end_sec.find(tail);
                        let no_refs = match ul_pos {
                            None => true,
                            Some(pos) => {
                                memchr::memmem::find(&tail[..pos], b"<section ").is_some()
                                    || memchr::memmem::rfind(tail, b"</details>\n</section>")
                                        .is_some()
                            }
                        };
                        if no_refs {
                            return Ok((None, Vec::new()));
                        }
                    }
                }
                f.seek(SeekFrom::Start(0)).map_err(|e| format!("{p}: {e}"))?;
            }
        }
    }
    if let Some(len) = file_len {
        let len_usize = len as usize;
        html_buf.resize(len_usize, 0);
        if f.read_exact(html_buf).is_err() {
            html_buf.clear();
            f.seek(SeekFrom::Start(0)).map_err(|e| format!("{p}: {e}"))?;
            f.read_to_end(html_buf).map_err(|e| format!("{p}: {e}"))?;
        }
    } else {
        f.read_to_end(html_buf).map_err(|e| format!("{p}: {e}"))?;
    }
    references_inspect_bytes(html_buf, p, openings, rf)
}

/// Parallel [`references_inspect`] over `(path, section_openings)` pairs with work-stealing.
pub fn references_of_files(
    jobs: &[(String, Vec<String>)],
) -> Result<Vec<(Option<Vec<String>>, Vec<Option<usize>>)>, String> {
    references_of_files_with_threads(jobs, 0)
}

pub fn references_of_files_with_threads(
    jobs: &[(String, Vec<String>)],
    max_threads: usize,
) -> Result<Vec<(Option<Vec<String>>, Vec<Option<usize>>)>, String> {
    let rf = RefFinders::new();
    let nthreads = crate::par::thread_count(jobs.len(), max_threads, 16);
    if nthreads <= 1 {
        let mut html_buf = Vec::new();
        let mut out = Vec::with_capacity(jobs.len());
        for (p, openings) in jobs {
            out.push(read_and_inspect_references(p, openings, &rf, &mut html_buf)?);
        }
        return Ok(out);
    }
    let next = std::sync::atomic::AtomicUsize::new(0);
    let batch = 8usize;
    let rf_ref = &rf;
    let per_thread: Vec<Result<Vec<(usize, (Option<Vec<String>>, Vec<Option<usize>>))>, String>> =
        std::thread::scope(|scope| {
            let next_ref = &next;
            let handles: Vec<_> = (0..nthreads)
                .map(|_| {
                    scope.spawn(move || {
                        let mut html_buf = Vec::new();
                        let mut local = Vec::with_capacity(jobs.len() / nthreads + batch);
                        loop {
                            let start = next_ref.fetch_add(batch, std::sync::atomic::Ordering::Relaxed);
                            if start >= jobs.len() {
                                break;
                            }
                            let end = (start + batch).min(jobs.len());
                            for (idx, (p, openings)) in jobs[start..end].iter().enumerate() {
                                local.push((
                                    start + idx,
                                    read_and_inspect_references(p, openings, rf_ref, &mut html_buf)?,
                                ));
                            }
                        }
                        Ok(local)
                    })
                })
                .collect();
            handles
                .into_iter()
                .map(|h| h.join().expect("references_of_files worker panicked"))
                .collect()
        });
    let mut out: Vec<(Option<Vec<String>>, Vec<Option<usize>>)> = vec![(None, Vec::new()); jobs.len()];
    for part in per_thread {
        for (idx, val) in part? {
            out[idx] = val;
        }
    }
    Ok(out)
}

/// Read files in parallel and return `(index, missing_terms)` for any file that does not
/// directly contain all of its required substrings as raw UTF-8 bytes.
pub fn check_pages_contain_terms(
    items: &[(String, Vec<String>)],
) -> Result<Vec<(usize, Vec<String>)>, String> {
    check_pages_contain_terms_with_threads(items, 0)
}

pub fn check_pages_contain_terms_with_threads(
    items: &[(String, Vec<String>)],
    max_threads: usize,
) -> Result<Vec<(usize, Vec<String>)>, String> {
    let nthreads = crate::par::thread_count(items.len(), max_threads, 32);
    let check_one = |(path, terms): &(String, Vec<String>), raw: &mut Vec<u8>| -> Result<Option<Vec<String>>, String> {
        raw.clear();
        let mut f = std::fs::File::open(path).map_err(|e| format!("{path}: {e}"))?;
        std::io::Read::read_to_end(&mut f, raw).map_err(|e| format!("{path}: {e}"))?;
        let mut missing = Vec::new();
        for term in terms {
            if memchr::memmem::find(raw, term.as_bytes()).is_none() {
                missing.push(term.clone());
            }
        }
        Ok(if missing.is_empty() { None } else { Some(missing) })
    };
    if nthreads <= 1 {
        let mut raw = Vec::new();
        let mut out = Vec::new();
        for (idx, item) in items.iter().enumerate() {
            if let Some(miss) = check_one(item, &mut raw)? {
                out.push((idx, miss));
            }
        }
        return Ok(out);
    }
    let next = std::sync::atomic::AtomicUsize::new(0);
    let batch = 8usize;
    let parts: Vec<Result<Vec<(usize, Vec<String>)>, String>> = std::thread::scope(|scope| {
        let next_ref = &next;
        let handles: Vec<_> = (0..nthreads)
            .map(|_| {
                scope.spawn(move || {
                    let mut raw = Vec::new();
                    let mut local = Vec::new();
                    loop {
                        let start = next_ref.fetch_add(batch, std::sync::atomic::Ordering::Relaxed);
                        if start >= items.len() {
                            break;
                        }
                        let end = (start + batch).min(items.len());
                        for (off, item) in items[start..end].iter().enumerate() {
                            if let Some(miss) = check_one(item, &mut raw)? {
                                local.push((start + off, miss));
                            }
                        }
                    }
                    Ok(local)
                })
            })
            .collect();
        handles
            .into_iter()
            .map(|h| h.join().expect("check_pages_contain_terms worker panicked"))
            .collect()
    });
    let mut out = Vec::new();
    for part in parts {
        out.extend(part?);
    }
    out.sort_unstable_by_key(|(i, _)| *i);
    Ok(out)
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

    /// The scan by vectors finds what the definitions say, and what the scan a byte at a time
    /// finds: at every length about the width of a vector, from every alignment, with the pairs
    /// that trigger across the vectors' edges.
    #[test]
    fn vectors_agree_with_bytes() {
        const PIECES: &[&[u8]] = &[
            b" ", b"  ", b"a", b"z", b"A", b"Z", b"0", b"9", b"aA", b"zZ", b"A0", b"Z9", b"0A", b"Aa", b".", b"&",
            b"<", b">", b"`", b"{", b"@", b"[", b"/", b":", b"plain words ", b"Capital ", b"\x82", b"\x97",
            b"\x82\x97", b"\x97\x82", b"\xff", b"\x80", b"\xe1", b"\xc1", b"\xb0",
            "×ₗ".as_bytes(), "×".as_bytes(), "δ".as_bytes(), "Č".as_bytes(), "𝒜".as_bytes(), "–".as_bytes(),
        ];
        let mut state = 0x1234_5678_9abc_def1u64;
        let mut next = |n: usize| {
            state ^= state << 13;
            state ^= state >> 7;
            state ^= state << 17;
            (state % n as u64) as usize
        };
        let (mut hits, mut late) = (0, 0);
        for _ in 0..60_000 {
            // (mostly a single thing that matters, somewhere in quiet text)
            let mut buf: Vec<u8> = Vec::new();
            let start = next(17);
            let quiet = next(4) > 0;
            let want = start + next(70);
            while buf.len() < want {
                if quiet && next(12) > 0 {
                    buf.push([b' ', b'b', 0xc3, 0x82, b'-'][next(5)]);
                } else {
                    buf.extend_from_slice(PIECES[next(PIECES.len())]);
                }
            }
            buf.truncate(want);
            let bytes = &buf[start.min(want)..];
            assert_eq!(find_gt_fast(bytes), bytes.iter().position(|&b| b == b'>'), "{bytes:x?}");
            let lt = bytes.iter().position(|&b| b == b'<').unwrap_or(bytes.len());
            let text = &bytes[..lt];
            let triggers = text.iter().any(|b| matches!(b, b'&' | b'.'))
                || text.windows(2).any(|w| {
                    matches!(w, [0x82, 0x97] | [b'a'..=b'z', b'A'..=b'Z'] | [b'A'..=b'Z', b'0'..=b'9'])
                });
            assert_eq!(scan_text_to_lt_triggered(bytes), (lt, triggers), "{bytes:x?}");
            assert_eq!(scan_text_to_lt_from(bytes, 0), (lt, triggers), "{bytes:x?}");
            hits += usize::from(triggers);
            late += usize::from(lt >= 16 && !triggers);
        }
        assert!(hits > 10_000 && late > 5_000, "{hits} {late}");
    }

    /// On random pages the scan of the bytes tells what reading the whole text first tells.
    #[test]
    fn scan_agrees_with_the_whole_text() {
        const PIECES: &[&str] = &[
            " ", "a", "word ", "Compact ", "isOpen", "is", "Open", "Foo.bar", "Foo", ".", "bar", "T0Space", "T0",
            "IsGδ", "δ", "Is", "×ₗ", "×", "ₗ", "–", "𝒜", "Č", "&amp;", "&lt;", "&#79;pen", "is&#79;pen", "&",
            "<p>", "</p>", "<b>", "<a href=\"isOpen.html\">", "</a>", "<code>", "</code>", "<", ">", "<>", "< ",
            "<span class=\"x\">", "<script>isOpen</script>", "<script>", "<noscript>Foo.bar</noscript>",
            "<section class=\"references\">T0Space</section>", "<div class=\"proof-refs\">IsGδ</div>",
            "TopologyByExample.X", "Counterexamples.X", "Counterexamples.", "'", "_", "0", "A", "αBeta",
        ];
        let sets: Vec<FxHashSet<String>> = [
            &["isOpen", "Foo.bar", "T0Space", "IsGδ"][..],
            &["isOpen", "αBeta", "word"],
            &["isOpen", "is.Open", "a×B"],
        ]
        .iter()
        .map(|v| v.iter().map(|s| s.to_string()).collect())
        .collect();
        let mut state = 0xfeed_beef_cafe_1235u64;
        let mut next = |n: usize| {
            state ^= state << 13;
            state ^= state >> 7;
            state ^= state << 17;
            (state % n as u64) as usize
        };
        let (mut named, mut ruled) = (0, 0);
        for round in 0..40_000 {
            let names = &sets[round % sets.len()];
            let pieces: Vec<&str> = (0..1 + next(14)).map(|_| PIECES[next(PIECES.len())]).collect();
            let main = pieces.concat();
            let html = page(&main);
            let got = findings(&html, names).unwrap();
            let text = reader_text(&html).unwrap();
            let mut want: Vec<String> = text
                .split(|c| !word_char(c))
                .map(|w| w.trim_matches('.'))
                .filter(|w| names.contains(*w))
                .map(str::to_string)
                .collect();
            want.sort();
            want.dedup();
            assert_eq!(got.names, want, "{main:?}");
            assert_eq!(got.rule, rule(&text), "{main:?}");
            // (a `<` on its own makes a tag of all up to the next `>`, a `<code>` too)
            if !pieces.iter().any(|p| matches!(*p, "<" | "< ")) {
                assert_eq!(got.code, main.contains("<code>"), "{main:?}");
            }
            named += usize::from(!want.is_empty());
            ruled += usize::from(got.rule.is_some());
        }
        assert!(named > 5_000 && ruled > 2_000, "{named} {ruled}");
    }

    #[test]
    fn simd_boundary_alignments() {
        // Case 1: all_triggered == true (exercises the SIMD fast path including non-ASCII triggered names & ×ₗ).
        let trig_names: FxHashSet<String> = ["isOpen", "Foo.bar", "T0Space", "IsGδ"]
            .iter()
            .map(|s| s.to_string())
            .collect();
        for pad in 0..48 {
            let prefix = " ".repeat(pad);
            // Capitalized English words + UTF-8 math/punctuation (×, ⊔, –, Č, ✓) must never false-positive
            let clean = page(&format!("<p>{prefix}Stone–Čech × Compact Hausdorff ⊔ ✓ Regular Space</p>"));
            let f = findings(&clean, &trig_names).unwrap();
            assert!(f.names.is_empty() && !f.code && f.rule.is_none(), "clean pad={pad}");
            let camel = page(&format!("<p>{prefix}alpha isOpen beta</p>"));
            assert_eq!(findings(&camel, &trig_names).unwrap().names, vec!["isOpen".to_string()], "camel pad={pad}");
            let up_dig = page(&format!("<p>{prefix}T0Space here</p>"));
            assert_eq!(findings(&up_dig, &trig_names).unwrap().names, vec!["T0Space".to_string()], "A0 pad={pad}");
            let dotted = page(&format!("<p>{prefix}see Foo.bar end</p>"));
            assert_eq!(findings(&dotted, &trig_names).unwrap().names, vec!["Foo.bar".to_string()], "dot pad={pad}");
            let ent = page(&format!("<p>{prefix}is&#79;pen</p>"));
            assert_eq!(findings(&ent, &trig_names).unwrap().names, vec!["isOpen".to_string()], "ent pad={pad}");
            let gd = page(&format!("<p>{prefix}a IsGδ b</p>"));
            assert_eq!(findings(&gd, &trig_names).unwrap().names, vec!["IsGδ".to_string()], "IsGδ pad={pad}");
            let lex = page(&format!("<p>{prefix}a ×ₗ b</p>"));
            assert!(findings(&lex, &trig_names).unwrap().rule.is_some(), "lex pad={pad}");
            let long_tag = page(&format!("<a href=\"{}\">Compact</a><><span>isOpen</span>", "x".repeat(pad + 1)));
            assert_eq!(findings(&long_tag, &trig_names).unwrap().names, vec!["isOpen".to_string()], "tag pad={pad}");
        }
        // Case 2: all_triggered == false (non-ASCII untriggered name).
        let mixed_names: FxHashSet<String> = ["isOpen", "αBeta"].iter().map(|s| s.to_string()).collect();
        for pad in 0..32 {
            let prefix = " ".repeat(pad);
            let non_ascii = page(&format!("<p>{prefix}x αBeta y</p>"));
            assert_eq!(findings(&non_ascii, &mixed_names).unwrap().names, vec!["αBeta".to_string()], "na pad={pad}");
        }
    }
}
