//! Direct Rust HTML renderers for the highest-volume view templates (`theorem.html` and
//! `catalogue_problem.html`), matching the Jinja templates byte-for-byte without MiniJinja
//! interpreter overhead.

use std::fmt::Write as _;

use minijinja::value::{Value, ValueKind};

use tbe_kernels::htmlscan::Region;

use crate::engine::{escape_into, format_value, needs_escape};
use crate::examples::THEOREM_LIMIT;
use crate::mathtext::TexLint;
use crate::notation::{notation_html_into, notation_html_into_with, Tables};
use crate::pages::Pieces;
use crate::{Host, RenderError};

fn get(obj: &Value, key: &str) -> Value {
    obj.get_attr(key).unwrap_or(Value::UNDEFINED)
}

fn is_not_none(v: &Value) -> bool {
    !v.is_none() && !v.is_undefined()
}

fn as_str(v: &Value) -> &str {
    v.as_str().unwrap_or("")
}

pub(crate) fn is_clean_attr(s: &str) -> bool {
    !s.bytes()
        .any(|b| matches!(b, b'&' | b'<' | b'>' | b'"' | b'\r' | b'\n' | b'{' | b'%'))
}

pub(crate) fn is_clean_plain_html(s: &str) -> bool {
    !s.bytes()
        .any(|b| matches!(b, b'<' | b'&' | b'{' | b'%' | b'\r'))
}

/// True when a self-emitted balanced HTML region (containing only our own balanced tags plus
/// `write_notation_with` output) cannot contain `\r`, unusual character references, or template
/// syntax (`{{`, `{%`, `%}`), including across tag boundaries (`{<`, `%<`, `>{`, `>%`, `>}`).
pub(crate) fn is_clean_vouch_html(s: &str) -> bool {
    let b = s.as_bytes();
    if memchr::memchr(b'\r', b).is_some() {
        return false;
    }
    if !has_usual_references(s) {
        return false;
    }
    if memchr::memchr2(b'{', b'%', b).is_some()
        && (memchr::memmem::find(b, b"{{").is_some()
            || memchr::memmem::find(b, b"{%").is_some()
            || memchr::memmem::find(b, b"%}").is_some()
            || memchr::memmem::find(b, b"{<").is_some()
            || memchr::memmem::find(b, b"%<").is_some()
            || memchr::memmem::find(b, b">{").is_some()
            || memchr::memmem::find(b, b">%").is_some())
    {
        return false;
    }
    if memchr::memchr(b'}', b).is_some() && memchr::memmem::find(b, b">}").is_some() {
        return false;
    }
    true
}

/// Whether every `&` of `html` begins one of the references that our own escaping writes: any
/// other (an author's `&#123;` or `&lbrace;`) may stand for a brace.
pub(crate) fn has_usual_references(html: &str) -> bool {
    memchr::memchr_iter(b'&', html.as_bytes()).all(|i| {
        ["&amp;", "&lt;", "&gt;", "&quot;", "&#34;", "&#39;"].iter().any(|r| html[i..].starts_with(r))
    })
}

/// Fast single-pass voucher for a balanced HTML block `[start..end]` inside `buf` containing only
/// standard safe markup tags (`p`, `div`, `section`, `ul`, `ol`, `li`, `dl`, `dt`, `dd`, `em`,
/// `strong`, `code`, `span`, `h2`..`h6`, `blockquote`, `pre`, `details`, `summary`, `a`, `br`,
/// `sub`, `sup`, `b`, `i`, `small`, and those of tables), no resources/landmarks/comments, no template-syntax hazards,
/// and double-quoted ASCII-clean `href="..."` / `id="..."` attributes.
///
/// Extracts all `href` links (filtering through `dedup_want_href`) and `id` values with exact
/// tag-start offsets relative to `start`, and returns `Some(Region { resources: Vec::new(), whole: true, .. })` if the
/// block is completely clean and balanced, or `None` to fall back to the full HTML scanner.
pub(crate) fn vouch_safe_html(buf: &str, start: usize, end: usize) -> Option<Region> {
    let s = &buf[start..end];
    let b = s.as_bytes();
    if b.len() < 2 || b[0] != b'<' || b[b.len() - 1] != b'>' {
        return None;
    }
    if !is_clean_vouch_html(s) {
        return None;
    }
    // Reject boundary `{`, `%`, `}` outside tags (impossible here since s begins `<` and ends `>`),
    // and check tags in one linear pass.
    let mut raw_links: Vec<(&str, u32)> = Vec::new();
    let mut raw_ids: Vec<(&str, u32)> = Vec::new();
    let mut stack: Vec<&[u8]> = Vec::with_capacity(8);
    let mut k = 0usize;
    let mut in_code = 0u32;
    while let Some(rel) = memchr::memchr(b'<', &b[k..]) {
        let p = k + rel;
        let gt_rel = memchr::memchr(b'>', &b[p + 1..])?;
        let tag_end = p + 1 + gt_rel;
        let tag_body = &b[p + 1..tag_end];
        if tag_body.is_empty() || tag_body[0] == b'!' || tag_body[0] == b'?' {
            return None;
        }
        // Reject any `<` inside the tag body (malformed tag).
        if memchr::memchr(b'<', tag_body).is_some() {
            return None;
        }
        if let Some(name) = tag_body.strip_prefix(b"/") {
            if stack.pop() != Some(name) {
                return None;
            }
            if name == b"code" || name == b"pre" {
                in_code = in_code.saturating_sub(1);
            }
            k = tag_end + 1;
            continue;
        }
        if tag_body.ends_with(b"/") {
            return None;
        }
        let name_end = tag_body
            .iter()
            .position(|&c| c == b' ' || c == b'\t' || c == b'\n')
            .unwrap_or(tag_body.len());
        let name = &tag_body[..name_end];
        let is_void_br = name == b"br";
        let ok_tag = is_void_br
            || matches!(
                name,
                b"p" | b"div" | b"section" | b"ul" | b"ol" | b"li" | b"dl" | b"dt" | b"dd"
                    | b"em" | b"strong" | b"code" | b"span" | b"h2" | b"h3" | b"h4" | b"h5"
                    | b"h6" | b"blockquote" | b"pre" | b"details" | b"summary" | b"a" | b"sub"
                    | b"sup" | b"b" | b"i" | b"small" | b"table" | b"thead" | b"tbody"
                    | b"caption" | b"tr" | b"th" | b"td"
            );
        if !ok_tag {
            return None;
        }
        // Scan attributes if present.
        if name_end < tag_body.len() {
            let attr_bytes = &tag_body[name_end..];
            let mut ai = 0usize;
            let mut seen_href = false;
            let mut seen_id = false;
            while ai < attr_bytes.len() {
                while ai < attr_bytes.len()
                    && matches!(attr_bytes[ai], b' ' | b'\t' | b'\n')
                {
                    ai += 1;
                }
                if ai >= attr_bytes.len() {
                    break;
                }
                let astart = ai;
                while ai < attr_bytes.len()
                    && (attr_bytes[ai].is_ascii_lowercase()
                        || attr_bytes[ai].is_ascii_digit()
                        || attr_bytes[ai] == b'-')
                {
                    ai += 1;
                }
                if ai == astart {
                    return None;
                }
                let aname = &attr_bytes[astart..ai];
                // Reject resource/style/src attributes.
                if matches!(aname, b"style" | b"src" | b"srcset") {
                    return None;
                }
                if ai < attr_bytes.len() && attr_bytes[ai] == b'=' {
                    ai += 1;
                    if ai >= attr_bytes.len() || attr_bytes[ai] != b'"' {
                        return None;
                    }
                    ai += 1;
                    let vstart = ai;
                    let qrel = memchr::memchr(b'"', &attr_bytes[vstart..])?;
                    let vend = vstart + qrel;
                    let val_bytes = &attr_bytes[vstart..vend];
                    ai = vend + 1;
                    if ai < attr_bytes.len() && !matches!(attr_bytes[ai], b' ' | b'\t' | b'\n') {
                        return None;
                    }
                    if aname == b"href" {
                        if seen_href || memchr::memchr2(b'&', b'\n', val_bytes).is_some() {
                            return None;
                        }
                        seen_href = true;
                        let href_str = std::str::from_utf8(val_bytes).ok()?;
                        // `<a href="#main">` is a landmark: leave to full scanner.
                        if name == b"a" && href_str == "#main" {
                            return None;
                        }
                        raw_links.push((href_str, p as u32));
                    } else if aname == b"id" {
                        if seen_id || memchr::memchr2(b'&', b'\n', val_bytes).is_some() {
                            return None;
                        }
                        seen_id = true;
                        let id_str = std::str::from_utf8(val_bytes).ok()?;
                        if !id_str.is_empty() {
                            raw_ids.push((id_str, p as u32));
                        }
                    }
                } else if aname == b"href" || aname == b"id" {
                    return None;
                }
            }
        }
        if !is_void_br {
            if name == b"code" || name == b"pre" {
                in_code += 1;
            }
            stack.push(name);
        }
        k = tag_end + 1;
    }
    if !stack.is_empty() || in_code != 0 {
        return None;
    }
    let links: Vec<(String, u32)> = if raw_links.is_empty() {
        Vec::new()
    } else {
        crate::engine::with_active_dedup(|mut dedup| {
            let mut out = Vec::with_capacity(raw_links.len());
            for (h, off) in raw_links {
                let keep = match dedup.as_deref_mut() {
                    Some(d) => d.want_href(h),
                    None => true,
                };
                if keep {
                    out.push((h.to_string(), off));
                }
            }
            out
        })
    };
    let ids: Vec<(String, u32)> = raw_ids
        .into_iter()
        .map(|(id, off)| (id.to_string(), off))
        .collect();
    Some(Region {
        start,
        end,
        links,
        ids,
        landmarks: Vec::new(),
        resources: Vec::new(),
        whole: true,
    })
}

pub(crate) fn write_escaped(out: &mut String, s: &str) {
    if needs_escape(s) {
        escape_into(out, s);
    } else {
        out.push_str(s);
    }
}

thread_local! {
    static SKIP_MATH: std::cell::RefCell<Vec<(usize, usize)>> = const { std::cell::RefCell::new(Vec::new()) };
    static DIRECT_HAS_MATH: std::cell::Cell<bool> = const { std::cell::Cell::new(false) };
}

pub(crate) fn clear_skip_math() {
    SKIP_MATH.with_borrow_mut(|v| v.clear());
    DIRECT_HAS_MATH.set(false);
}

pub(crate) fn mark_direct_has_math() {
    DIRECT_HAS_MATH.set(true);
}

pub(crate) fn push_skip_math(start: usize, end: usize) {
    if end > start {
        SKIP_MATH.with_borrow_mut(|v| v.push((start, end)));
    }
}

fn write_val(out: &mut String, regions: &mut Vec<Region>, v: &Value) -> Result<(), RenderError> {
    if v.is_safe() {
        if let Some(s) = v.as_str() {
            out.push_str(s);
            return Ok(());
        }
    }
    if v.kind() == ValueKind::String {
        if let Some(s) = v.as_str() {
            write_escaped(out, s);
            return Ok(());
        }
    }
    if let Some(pieces) = v.downcast_object_ref::<Pieces>() {
        pieces.write(out);
        return Ok(());
    }
    if let Some(markup) = v.downcast_object_ref::<crate::examples::Markup>() {
        let before = out.len();
        let mut runs = Vec::new();
        let wrote_math = crate::engine::with_active_dedup(|dedup| {
            markup
                .table
                .write_noting_dedup(markup.study, markup.root, &markup.list, out, &mut runs, dedup)
        })
        .map_err(|e| RenderError::Site(e.to_string()))?;
        if wrote_math {
            mark_direct_has_math();
        } else {
            push_skip_math(before, out.len());
        }
        regions.extend(runs.into_iter().map(|(start, end, links)| Region {
            start,
            end,
            links,
            ids: Vec::new(),
            landmarks: Vec::new(),
            resources: Vec::new(),
            whole: true,
        }));
        return Ok(());
    }
    if let Some(markup) = v.downcast_object_ref::<crate::cells::Markup>() {
        let before = out.len();
        if matches!(markup.spec, crate::cells::Spec::Proofs { .. }) {
            let wrote_math = markup
                .table
                .write_returning_math(&markup.spec, markup.root, out)
                .map_err(|e| RenderError::Site(e.to_string()))?;
            if wrote_math {
                mark_direct_has_math();
            } else {
                push_skip_math(before, out.len());
            }
        } else {
            let wrote_math = crate::engine::with_active_dedup(|dedup| {
                markup
                    .table
                    .write_noting_dedup(&markup.spec, markup.root, out, regions, dedup)
            })
            .map_err(|e| RenderError::Site(e.to_string()))?;
            if wrote_math {
                mark_direct_has_math();
            } else {
                push_skip_math(before, out.len());
            }
        }
        return Ok(());
    }
    let mut tmp = String::new();
    format_value(&mut tmp, v).map_err(|e| RenderError::Site(e.to_string()))?;
    out.push_str(&tmp);
    Ok(())
}

pub(crate) fn write_notation(
    out: &mut String,
    text: &str,
    tables: &Tables,
    lint: &TexLint,
    host: &dyn Host,
) -> Result<(), RenderError> {
    if text.is_empty() {
        return Ok(());
    }
    if text.len() <= 512 {
        thread_local! {
            static NOTATION_TLS: std::cell::RefCell<rustc_hash::FxHashMap<String, String>> = Default::default();
        }
        let found = NOTATION_TLS.with_borrow(|m| {
            if let Some(s) = m.get(text) {
                out.push_str(s);
                true
            } else {
                false
            }
        });
        if found {
            return Ok(());
        }
        let start = out.len();
        notation_html_into(tables, text, "text", lint, host, out)?;
        let rendered = &out[start..];
        NOTATION_TLS.with_borrow_mut(|m| {
            if m.len() < 8192 {
                m.insert(text.to_string(), rendered.to_string());
            }
        });
        return Ok(());
    }
    notation_html_into(tables, text, "text", lint, host, out)
}

pub(crate) fn write_notation_with(
    out: &mut String,
    text: &str,
    tables: &Tables,
    chars: &rustc_hash::FxHashMap<char, u8>,
    lint: &TexLint,
    host: &dyn Host,
) -> Result<(), RenderError> {
    if text.is_empty() {
        return Ok(());
    }
    if text.len() <= 512 {
        thread_local! {
            static NOTATION_TLS_W: std::cell::RefCell<rustc_hash::FxHashMap<String, String>> = Default::default();
        }
        let found = NOTATION_TLS_W.with_borrow(|m| {
            if let Some(s) = m.get(text) {
                out.push_str(s);
                true
            } else {
                false
            }
        });
        if found {
            return Ok(());
        }
        let start = out.len();
        notation_html_into_with(tables, chars, text, "text", lint, host, out)?;
        let rendered = &out[start..];
        NOTATION_TLS_W.with_borrow_mut(|m| {
            if m.len() < 8192 {
                m.insert(text.to_string(), rendered.to_string());
            }
        });
        return Ok(());
    }
    notation_html_into_with(tables, chars, text, "text", lint, host, out)
}

pub(crate) fn take_body_buffer(min_body: usize, nav: &crate::engine::VouchedNav, site_title: &str) -> (String, usize) {
    let body_start = nav.html.len() + site_title.len() * 2 + 2048;
    let mut out = crate::engine::take_buffer(body_start + min_body);
    // Reserve leading ASCII spaces so `assemble_page` can write the prefix right before `body_start`
    // without allocating a second buffer or copying the body.
    // Safety: 0x20 is valid single-byte UTF-8.
    unsafe {
        out.as_mut_vec().resize(body_start, b' ');
    }
    push_skip_math(0, body_start);
    (out, body_start)
}

#[allow(clippy::too_many_arguments)]
pub(crate) fn assemble_page(
    mut body: String,
    body_start: usize,
    mut body_regions: Vec<Region>,
    site_title: &str,
    drafts: bool,
    root: &str,
    nav: &crate::engine::VouchedNav,
    mathjax: &crate::engine::MathJax,
    write_title: impl FnOnce(&mut String),
) -> (String, usize, Vec<Region>) {
    let mut title = String::with_capacity(64);
    write_title(&mut title);
    let has = nav.has_math
        || DIRECT_HAS_MATH.replace(false)
        || crate::engine::has_math(&title)
        || SKIP_MATH.with_borrow_mut(|skip| {
            let h = crate::engine::has_math_skipping(&body, skip);
            skip.clear();
            h
        });
    SKIP_MATH.with_borrow_mut(|skip| skip.clear());
    let (mj_head, mj_note) = mathjax.head_and_note(root, has);

    thread_local! {
        static PREFIX_BUF: std::cell::RefCell<String> = std::cell::RefCell::new(String::with_capacity(4096));
    }

    PREFIX_BUF.with_borrow_mut(|prefix| {
        prefix.clear();
        let mut regions = Vec::with_capacity(body_regions.len() + 4);
        prefix.push_str("<!DOCTYPE html>\n<html lang=\"en\">\n");
        let head_start = prefix.len();
        prefix.push_str("<head>\n<meta charset=\"utf-8\">\n");
        prefix.push_str("<meta name=\"viewport\" content=\"width=device-width, initial-scale=1\">\n");
        prefix.push_str("<meta name=\"color-scheme\" content=\"light dark\">\n<title>");
        let title_start_h = prefix.len();
        prefix.push_str(&title);
        prefix.push_str(" · ");
        write_escaped(prefix, site_title);
        let title_end_h = prefix.len();
        prefix.push_str("</title>\n<script>");
        let js_data_off = (prefix.len() - head_start) as u32;
        prefix.push_str("document.documentElement.classList.add(\"js\");</script>\n");
        let css_off = (prefix.len() - head_start) as u32;
        prefix.push_str("<link rel=\"stylesheet\" href=\"");
        prefix.push_str(root);
        prefix.push_str("static/style.css\">\n");
        let js_off = (prefix.len() - head_start) as u32;
        prefix.push_str("<script src=\"");
        prefix.push_str(root);
        prefix.push_str("static/site.js\" defer></script>\n");
        let mj_off = (prefix.len() - head_start) as u32;
        prefix.push_str(&mj_head);
        prefix.push_str("\n</head>");
        let head_end = prefix.len();
        let root_clean = !root.bytes().any(|b| {
            matches!(b, b'&' | b'<' | b'>' | b'"' | b'\'' | b'\r' | b'\n' | b'{' | b'%')
        });
        let title_bytes = &prefix.as_bytes()[title_start_h..title_end_h];
        let mut title_ok = !title_bytes.iter().any(|&b| matches!(b, b'<' | b'{' | b'%' | b'\r'))
            && !site_title.ends_with('{')
            && !site_title.ends_with('%');
        if title_ok && memchr::memchr(b'&', title_bytes).is_some() {
            let mut pos = 0;
            while let Some(rel) = memchr::memchr(b'&', &title_bytes[pos..]) {
                let tail = &title_bytes[pos + rel..];
                let ok_ent = tail.starts_with(b"&amp;")
                    || tail.starts_with(b"&lt;")
                    || tail.starts_with(b"&gt;")
                    || tail.starts_with(b"&quot;")
                    || tail.starts_with(b"&#34;")
                    || tail.starts_with(b"&#39;");
                if !ok_ent {
                    title_ok = false;
                    break;
                }
                pos += rel + 1;
            }
        }
        let mj_clean = if !has {
            true
        } else {
            let mj_src_clean = !mathjax.src.bytes().any(|b| {
                matches!(b, b'&' | b'<' | b'>' | b'"' | b'\'' | b'\r' | b'\n' | b'{' | b'%')
            });
            let cfg_clean = !mathjax.config_script.contains('\r')
                && !mathjax
                    .config_script
                    .as_bytes()
                    .windows(8)
                    .any(|w| w.eq_ignore_ascii_case(b"</script"));
            let sri = mathjax.sri.as_str();
            let sri_clean = sri.is_empty()
                || (!sri.contains(['<', '>', '\r', '\n', '\''])
                    && !sri.contains("src")
                    && !sri.contains("style")
                    && !sri.contains("href"));
            mj_src_clean && cfg_clean && sri_clean
        };
        if root_clean && title_ok && mj_clean {
            use tbe_kernels::htmlscan::Resource;
            let mut css_href = String::with_capacity(root.len() + 16);
            css_href.push_str(root);
            css_href.push_str("static/style.css");
            let mut js_href = String::with_capacity(root.len() + 14);
            js_href.push_str(root);
            js_href.push_str("static/site.js");
            let mut head_links = Vec::with_capacity(if has { 3 } else { 2 });
            let mut head_res = Vec::with_capacity(if has { 5 } else { 3 });
            head_res.push((
                Resource::Script {
                    line: 0,
                    text: "document.documentElement.classList.add(\"js\");".to_owned(),
                },
                js_data_off,
            ));
            if crate::engine::dedup_want_href(&css_href) {
                head_links.push((css_href.clone(), css_off));
            }
            head_res.push((
                Resource::Url {
                    line: 0,
                    url: css_href,
                    what: "<link href>".to_owned(),
                },
                css_off,
            ));
            if crate::engine::dedup_want_href(&js_href) {
                head_links.push((js_href.clone(), js_off));
            }
            head_res.push((
                Resource::Url {
                    line: 0,
                    url: js_href,
                    what: "<script src>".to_owned(),
                },
                js_off,
            ));
            if has {
                let cfg_off = mj_off + 8; // after "<script>"
                let mj_src_off = cfg_off + mathjax.config_script.len() as u32 + 10; // after "</script>\n"
                head_res.push((
                    Resource::Script {
                        line: 0,
                        text: mathjax.config_script.clone(),
                    },
                    cfg_off,
                ));
                let mj_src = if mathjax.vendored {
                    let mut s = String::with_capacity(root.len() + mathjax.src.len());
                    s.push_str(root);
                    s.push_str(&mathjax.src);
                    s
                } else {
                    mathjax.src.clone()
                };
                if crate::engine::dedup_want_href(&mj_src) {
                    head_links.push((mj_src.clone(), mj_src_off));
                }
                head_res.push((
                    Resource::Url {
                        line: 0,
                        url: mj_src,
                        what: "<script src>".to_owned(),
                    },
                    mj_src_off,
                ));
            }
            regions.push(Region {
                start: head_start,
                end: head_end,
                links: head_links,
                ids: Vec::new(),
                landmarks: Vec::new(),
                resources: head_res,
                whole: true,
            });
        }
        prefix.push('\n');
        prefix.push_str("<body class=\"tex-ignore\">\n<a class=\"skip\" href=\"#main\">Skip to content</a>\n");
        let hdr_start = prefix.len();
        prefix.push_str("<header class=\"site-header\">\n  ");
        let brand_off = (prefix.len() - hdr_start) as u32;
        prefix.push_str("<a class=\"brand\" href=\"");
        prefix.push_str(root);
        prefix.push_str("index.html\">");
        let title_start = prefix.len();
        write_escaped(prefix, site_title);
        let title_clean = !prefix[title_start..].bytes().any(|b| matches!(b, b'{' | b'%' | b'\r'));
        prefix.push_str("</a>\n  <button type=\"button\" class=\"menu-button js-only\" aria-expanded=\"false\" aria-controls=\"site-nav\"><span class=\"menu-icon\" aria-hidden=\"true\"></span>Menu</button>\n  ");
        let menu_off = (prefix.len() - hdr_start) as u32;
        prefix.push_str("<a class=\"menu-link no-js-only\" href=\"#site-nav\"><span class=\"menu-icon\" aria-hidden=\"true\"></span>Menu</a>\n</header>");
        let hdr_end = prefix.len();
        if title_clean && root_clean {
            let mut links = Vec::with_capacity(2);
            let mut brand_href = String::with_capacity(root.len() + 10);
            brand_href.push_str(root);
            brand_href.push_str("index.html");
            if crate::engine::dedup_want_href(&brand_href) {
                links.push((brand_href, brand_off));
            }
            links.push(("#site-nav".to_string(), menu_off));
            regions.push(Region {
                start: hdr_start,
                end: hdr_end,
                links,
                ids: Vec::new(),
                landmarks: Vec::new(),
                resources: Vec::new(),
                whole: true,
            });
        }
        prefix.push('\n');
        if drafts {
            prefix.push_str("<div class=\"drafts-banner\" role=\"alert\"><strong>Draft build.</strong> This build contains results not yet verified in Lean, labelled “not yet formalised”. It is for review only and must not be published.</div>\n");
        }
        prefix.push_str("<div class=\"layout\">\n");
        crate::engine::with_active_dedup(|dedup| nav.write_into_dedup(prefix, &mut regions, dedup));
        prefix.push_str("<div class=\"page\">\n<main id=\"main\" tabindex=\"-1\">\n");
        prefix.push_str(mj_note);
        prefix.push('\n');

        let prefix_len = prefix.len();
        if prefix_len <= body_start {
            let start = body_start - prefix_len;
            // Safety: `prefix` is valid UTF-8 and `[0..body_start]` consists of ASCII spaces.
            unsafe {
                body.as_mut_vec()[start..body_start].copy_from_slice(prefix.as_bytes());
            }
            for r in &mut body_regions {
                r.start -= start;
                r.end -= start;
            }
            regions.extend(body_regions);
            (body, start, regions)
        } else {
            let body_len = body.len() - body_start;
            let mut out = crate::engine::take_buffer(prefix_len + body_len);
            out.push_str(prefix);
            out.push_str(&body[body_start..]);
            for r in &mut body_regions {
                r.start = r.start - body_start + prefix_len;
                r.end = r.end - body_start + prefix_len;
            }
            regions.extend(body_regions);
            crate::engine::recycle(body);
            (out, 0, regions)
        }
    })
}

#[allow(clippy::too_many_arguments)]
pub(crate) fn write_direct_lean_code_locked(
    out: &mut String,
    regions: &mut Vec<Region>,
    code: &str,
    root: &str,
    namespace: &str,
    opens: &[String],
    self_href: Option<&str>,
    hl: &tbe_kernels::leanhl::Highlighter,
    chars: &tbe_kernels::leanhl::CharTable,
    host: &dyn Host,
) -> Result<(), RenderError> {
    thread_local! {
        static SESSION: std::cell::RefCell<tbe_kernels::leanhl::Session> = Default::default();
    }
    let got = SESSION.with_borrow_mut(|session| {
        crate::engine::with_active_dedup_dir(|d| session.set_dedup_dir(d));
        hl.highlight_links(
            crate::engine::Code::buffer(),
            session,
            code,
            root,
            namespace,
            opens,
            self_href,
            chars,
        )
    });
    let (html, links) = match got {
        Ok((html, links)) => (html, links.plain.then_some(links.at)),
        Err(buffer) => {
            drop(crate::engine::Code::new(buffer, None));
            let html = host
                .highlight(code, root, namespace, opens, self_href)
                .map_err(RenderError::Host)?;
            (html, None)
        }
    };
    let start = out.len();
    out.push_str(&html);
    if !html.is_empty() {
        if let Some(links) = links {
            regions.push(Region {
                start,
                end: out.len(),
                links,
                ids: Vec::new(),
                landmarks: Vec::new(),
                resources: Vec::new(),
                whole: false,
            });
        }
    }
    drop(crate::engine::Code::new(html, None));
    Ok(())
}

#[allow(clippy::too_many_arguments)]
pub(crate) fn write_direct_lean_code_parts(
    out: &mut String,
    regions: &mut Vec<Region>,
    code: &str,
    root: &str,
    namespace: &str,
    opens: &[String],
    self_href: Option<&str>,
    hl: &tbe_kernels::leanhl::Highlighter,
    chars: &std::sync::RwLock<tbe_kernels::leanhl::CharTable>,
    host: &dyn Host,
) -> Result<(), RenderError> {
    let chars_guard = chars.read().unwrap();
    write_direct_lean_code_locked(out, regions, code, root, namespace, opens, self_href, hl, &chars_guard, host)
}

fn write_direct_lean_code(
    out: &mut String,
    regions: &mut Vec<Region>,
    lc: &crate::pages::LeanCode,
    hl: &tbe_kernels::leanhl::Highlighter,
    chars: &std::sync::RwLock<tbe_kernels::leanhl::CharTable>,
    host: &dyn Host,
) -> Result<(), RenderError> {
    write_direct_lean_code_parts(
        out,
        regions,
        &lc.code,
        &lc.root,
        &lc.namespace,
        &lc.opens,
        lc.self_href.as_deref(),
        hl,
        chars,
        host,
    )
}

pub(crate) fn write_base_footer(out: &mut String, regions: &mut Vec<Region>, root: &str) {
    out.push_str("</main>\n");
    let f_start = out.len();
    out.push_str("<footer class=\"site-footer\">\n  <p>Primarily AI-authored (Claude, Codex and Gemini), directed and maintained by David R. MacIver. ");
    let a1 = (out.len() - f_start) as u32;
    out.push_str("<a href=\"");
    out.push_str(root);
    out.push_str("about.html\">About the project, verification boundaries, and sources</a>.</p>\n  <p>Prose CC BY 4.0; data Apache-2.0 or CC BY 4.0; code Apache-2.0. Builds on ");
    let a2 = (out.len() - f_start) as u32;
    out.push_str("<a href=\"");
    out.push_str(root);
    out.push_str("about.html#pi-base-credit\">π-Base</a>, a community database of topological spaces, and includes material from it under ");
    let a3 = (out.len() - f_start) as u32;
    out.push_str("<a href=\"");
    out.push_str(root);
    out.push_str("about.html#pi-base\">CC BY 4.0</a>.</p>\n</footer>");
    let f_end = out.len();
    if !root.bytes().any(|b| matches!(b, b'&' | b'<' | b'>' | b'"' | b'\r' | b'\n' | b'{' | b'%')) {
        let mut links = Vec::with_capacity(3);
        for (suffix, off) in [
            ("about.html", a1),
            ("about.html#pi-base-credit", a2),
            ("about.html#pi-base", a3),
        ] {
            let mut h = String::with_capacity(root.len() + suffix.len());
            h.push_str(root);
            h.push_str(suffix);
            if crate::engine::dedup_want_href(&h) {
                links.push((h, off));
            }
        }
        regions.push(Region {
            start: f_start,
            end: f_end,
            links,
            ids: Vec::new(),
            landmarks: Vec::new(),
            resources: Vec::new(),
            whole: true,
        });
    }
    out.push_str("\n</div>\n</div>\n</body>\n</html>");
    push_skip_math(f_start, out.len());
}

/// Direct renderer for `theorem.html`.
pub fn render_theorem(
    view: &Value,
    site_title: &str,
    drafts: bool,
    root: &str,
    nav: &crate::engine::VouchedNav,
    mathjax: &crate::engine::MathJax,
) -> Result<(String, usize, Vec<Region>), RenderError> {
    clear_skip_math();
    let (mut out, body_start) = take_body_buffer(4096, nav, site_title);
    let mut regions = Vec::new();
    let title_text = get(view, "title_text");

    let crumb_start = out.len();
    out.push_str("<nav class=\"crumbs\" aria-label=\"Breadcrumb\">");
    let a1 = (out.len() - crumb_start) as u32;
    out.push_str("<a href=\"");
    out.push_str(root);
    out.push_str("index.html\">Home</a><span class=\"crumb-sep\" aria-hidden=\"true\"> › </span>");
    let a2 = (out.len() - crumb_start) as u32;
    out.push_str("<a href=\"");
    out.push_str(root);
    out.push_str("theorems/index.html\">Theorems</a></nav>");
    if is_clean_attr(root) {
        let mut h1 = String::with_capacity(root.len() + 10);
        h1.push_str(root);
        h1.push_str("index.html");
        let mut h2 = String::with_capacity(root.len() + 19);
        h2.push_str(root);
        h2.push_str("theorems/index.html");
        regions.push(Region {
            start: crumb_start,
            end: out.len(),
            links: vec![(h1, a1), (h2, a2)],
            ids: Vec::new(),
            landmarks: vec![(
                "nav".to_string(),
                None,
                Some("Breadcrumb".to_string()),
                Some("crumbs".to_string()),
            )],
            resources: Vec::new(),
            whole: true,
        });
    }
    out.push_str("\n\n<h1>");
    write_val(&mut out, &mut regions, &get(view, "name"))?;
    out.push_str("</h1>\n\n");

    let statement = get(view, "statement");
    if is_not_none(&statement) {
        out.push_str("<p class=\"statement\">");
        write_val(&mut out, &mut regions, &statement)?;
        out.push_str("</p>");
    }
    let see_lean = get(view, "see_lean");
    if is_not_none(&see_lean) {
        out.push_str("<p class=\"see-lean-line\">");
        write_val(&mut out, &mut regions, &see_lean)?;
        out.push_str("</p>");
    }
    out.push_str("\n<dl class=\"facts\">\n");
    let status = get(view, "status");
    if is_not_none(&status) {
        out.push_str("<div><dt>Status</dt><dd>");
        write_val(&mut out, &mut regions, &status)?;
        out.push_str("</dd></div>");
    }
    out.push_str("  <div><dt>Axioms</dt><dd>");
    let axioms = get(view, "axioms");
    if axioms.is_true() {
        out.push_str("assumes ");
        if let Ok(iter) = axioms.try_iter() {
            let items: Vec<Value> = iter.collect();
            for (i, a) in items.iter().enumerate() {
                if i > 0 {
                    out.push_str(", ");
                }
                write_val(&mut out, &mut regions, a)?;
            }
        }
        out.push_str(" beyond ZFC");
    } else {
        out.push_str("ZFC only");
    }
    out.push_str("</dd></div>\n");
    let construction = get(view, "construction");
    if is_not_none(&construction) {
        out.push_str("<div><dt>Construction</dt><dd>");
        write_val(&mut out, &mut regions, &construction)?;
        out.push_str("</dd></div>");
    }
    let concerns = get(view, "concerns");
    if is_not_none(&concerns) {
        out.push_str("<div><dt>Concerns</dt><dd>");
        write_val(&mut out, &mut regions, &concerns)?;
        out.push_str("</dd></div>");
    }
    out.push_str("</dl>\n\n<div class=\"prose\">\n");
    write_val(&mut out, &mut regions, &get(view, "body"))?;
    out.push_str("\n</div>\n\n");

    let consequences = get(view, "consequences");
    if is_not_none(&consequences) {
        out.push_str("<section aria-labelledby=\"consequences-h\">\n  <h2 id=\"consequences-h\">Consequences</h2>\n  ");
        write_val(&mut out, &mut regions, &consequences)?;
        out.push_str("\n</section>\n");
    }
    out.push('\n');

    let impossible = get(view, "impossible");
    let derived = get(view, "derived");
    let witnessed = get(view, "witnessed");
    let cited = get(view, "cited");
    if impossible.is_true() || is_not_none(&derived) || witnessed.is_true() || cited.is_true() {
        out.push_str("<section aria-labelledby=\"uses-h\">\n  <h2 id=\"uses-h\">Where it is used</h2>\n");
        if let Ok(iter) = impossible.try_iter() {
            for u in iter {
                out.push_str("  <h3>Combinations it rules out</h3>\n  <p>In ");
                write_val(&mut out, &mut regions, &get(&u, "slice"))?;
                out.push_str(", no space is:</p>\n  <ul>");
                if let Ok(entries) = get(&u, "entries").try_iter() {
                    for x in entries {
                        out.push_str("<li>");
                        write_val(&mut out, &mut regions, &x)?;
                        out.push_str("</li>");
                    }
                }
                out.push_str("</ul>\n");
            }
        }
        if let Ok(iter) = witnessed.try_iter() {
            for u in iter {
                let count = get(&u, "count").as_i64().unwrap_or(0);
                out.push_str("  <h3>Examples it describes</h3>\n  <p>Used to work out the properties of the example for ");
                let _ = write!(out, "{count}");
                out.push_str(" of the combinations that occur in ");
                write_val(&mut out, &mut regions, &get(&u, "slice"))?;
                out.push_str(":</p>\n  <details class=\"uses-list\"><summary>The ");
                if count > THEOREM_LIMIT as i64 {
                    let _ = write!(out, "first {THEOREM_LIMIT} of the ");
                }
                let _ = write!(out, "{count}");
                out.push_str(" example");
                if count != 1 {
                    out.push('s');
                }
                out.push_str("</summary>\n  <ul>");
                write_val(&mut out, &mut regions, &get(&u, "examples"))?;
                out.push_str("</ul>\n  </details>\n");
            }
        }
        if is_not_none(&derived) {
            out.push_str("  <h3>Properties of spaces it gives</h3>\n  <ul>\n");
            write_val(&mut out, &mut regions, &derived)?;
            out.push_str("  </ul>\n");
        }
        out.push_str("  ");
        if let Ok(iter) = cited.try_iter() {
            for g in iter {
                out.push_str("<h3>");
                write_val(&mut out, &mut regions, &get(&g, "heading"))?;
                out.push_str("</h3>\n<ul class=\"citations\">");
                if let Ok(places) = get(&g, "places").try_iter() {
                    for x in places {
                        out.push_str("<li><a href=\"");
                        out.push_str(root);
                        write_val(&mut out, &mut regions, &get(&x, "href"))?;
                        out.push_str("\">");
                        write_val(&mut out, &mut regions, &get(&x, "label"))?;
                        out.push_str("</a></li>");
                    }
                }
                out.push_str("</ul>\n");
            }
        }
        out.push_str("\n</section>\n");
    }

    let references = get(view, "references");
    if references.is_true() {
        out.push_str("<section class=\"references\" aria-labelledby=\"refs-h\">\n  <h2 id=\"refs-h\">References</h2>\n  <ul class=\"refs\">");
        if let Ok(iter) = references.try_iter() {
            for r in iter {
                out.push_str("<li>");
                write_val(&mut out, &mut regions, &r)?;
                out.push_str("</li>");
            }
        }
        out.push_str("</ul>\n</section>\n");
    }
    out.push('\n');
    write_base_footer(&mut out, &mut regions, root);
    Ok(assemble_page(out, body_start, regions, site_title, drafts, root, nav, mathjax, |o| {
        let _ = write_val(o, &mut Vec::new(), &title_text);
    }))
}

fn write_award_credit(out: &mut String, a: &Value) {
    out.push_str("by <strong>");
    write_escaped(out, as_str(&get(a, "contributor")));
    out.push_str("</strong>");
    let github = get(a, "github");
    if github.is_true() {
        out.push_str(" (<code>@");
        write_escaped(out, as_str(&github));
        out.push_str("</code>)");
    }
    if get(a, "agent").is_true() || get(a, "model").is_true() {
        out.push_str(" using <strong>");
        write_escaped(out, as_str(&get(a, "agent_label")));
        out.push_str("</strong>");
    }
}

fn write_award_lean(out: &mut String, a: &Value) {
    out.push_str("Lean theorem: ");
    let a_lean = get(a, "lean_href");
    let decl_val = get(a, "lean_declaration");
    let decl = as_str(&decl_val);
    if a_lean.is_true() {
        out.push_str("<a href=\"");
        write_escaped(out, as_str(&a_lean));
        out.push_str("\"><code>");
        write_escaped(out, decl);
        out.push_str("</code></a>");
    } else {
        out.push_str("<code>");
        write_escaped(out, decl);
        out.push_str("</code>");
    }
    let forcing = get(a, "forcing_declaration");
    if forcing.is_true() {
        out.push_str(" · ");
        if get(a, "is_half").is_true() {
            out.push_str("Consistency certificate");
        } else {
            out.push_str("Forcing notion");
        }
        out.push_str(": <code>");
        write_escaped(out, as_str(&forcing));
        out.push_str("</code>");
    }
    let pr_url = get(a, "pr_url");
    if pr_url.is_true() {
        out.push_str(" · <a href=\"");
        write_escaped(out, as_str(&pr_url));
        out.push_str("\">Pull request</a>");
    }
}

fn write_award_points(out: &mut String, a: &Value) {
    if get(a, "points_waived").is_true() {
        out.push_str("points waived");
    } else {
        let pts = get(a, "award_points");
        let _ = format_value(out, &pts);
        out.push_str(" points");
    }
}

/// Direct renderer for `catalogue_problem.html`.
#[allow(clippy::too_many_arguments)]
pub fn render_catalogue_problem(
    p: &Value,
    site_title: &str,
    drafts: bool,
    root: &str,
    nav: &crate::engine::VouchedNav,
    mathjax: &crate::engine::MathJax,
    tables: &Tables,
    lint: &TexLint,
    host: &dyn Host,
    highlighter: Option<&crate::pages::SharedHighlighter>,
) -> Result<(String, usize, Vec<Region>), RenderError> {
    clear_skip_math();
    let (mut out, body_start) = take_body_buffer(8192, nav, site_title);
    let mut regions = Vec::new();
    let id_val = get(p, "id");
    let id = as_str(&id_val);
    let title_text_val = get(p, "title_text");
    let title_text = as_str(&title_text_val);

    let domain_val = get(p, "domain");
    let domain = as_str(&domain_val);
    let domain_label_val = get(p, "domain_label");
    let domain_label = as_str(&domain_label_val);
    let mut domain_label_html = String::new();
    write_notation(&mut domain_label_html, domain_label, tables, lint, host)?;

    let crumb_start = out.len();
    out.push_str("<nav class=\"crumb\" aria-label=\"Breadcrumb\">\n  ");
    let c_a1 = (out.len() - crumb_start) as u32;
    out.push_str("<a href=\"");
    out.push_str(root);
    out.push_str("problems/index.html\">Open problems</a>\n  <span aria-hidden=\"true\"> / </span>\n  ");
    let c_a2 = (out.len() - crumb_start) as u32;
    out.push_str("<a href=\"");
    out.push_str(root);
    out.push_str("problems/domain/");
    write_escaped(&mut out, domain);
    out.push_str(".html\">");
    out.push_str(&domain_label_html);
    out.push_str("</a>\n  <span aria-hidden=\"true\"> / </span>\n  <span>");
    write_escaped(&mut out, id);
    out.push_str("</span>\n</nav>");
    let root_clean = is_clean_attr(root);
    if root_clean && is_clean_attr(domain) && is_clean_attr(id) && is_clean_plain_html(&domain_label_html) {
        let mut h1 = String::with_capacity(root.len() + 19);
        h1.push_str(root);
        h1.push_str("problems/index.html");
        let mut h2 = String::with_capacity(root.len() + 21 + domain.len());
        h2.push_str(root);
        h2.push_str("problems/domain/");
        h2.push_str(domain);
        h2.push_str(".html");
        regions.push(Region {
            start: crumb_start,
            end: out.len(),
            links: vec![(h1, c_a1), (h2, c_a2)],
            ids: Vec::new(),
            landmarks: vec![(
                "nav".to_string(),
                None,
                Some("Breadcrumb".to_string()),
                Some("crumb".to_string()),
            )],
            resources: Vec::new(),
            whole: true,
        });
    }
    out.push_str("\n\n");
    let hdr_start = out.len();
    out.push_str("<header class=\"op-problem-header\">\n  <div class=\"op-badges\">\n    <span class=\"op-pill op-pill-id\">");
    write_escaped(&mut out, id);
    out.push_str("</span>\n    <span class=\"op-pill op-pill-status op-status-");
    let status_val = get(p, "status");
    let status_s = as_str(&status_val);
    write_escaped(&mut out, status_s);
    out.push_str("\">");
    write_escaped(&mut out, as_str(&get(p, "status_label")));
    out.push_str("</span>\n    <span class=\"op-pill op-pill-tier op-tier-");
    let tier_val = get(p, "tier");
    let tier = as_str(&tier_val);
    write_escaped(&mut out, &tier.to_lowercase());
    out.push_str("\">Importance ");
    write_escaped(&mut out, tier);
    out.push_str("</span>\n    <span class=\"op-pill\">Difficulty ");
    let diff_val = get(p, "difficulty");
    let diff = as_str(&diff_val);
    if diff != "unknown" {
        write_escaped(&mut out, diff);
    } else {
        out.push_str("unrated");
    }
    out.push_str("</span>\n    ");
    let hdr_bounty_off = (out.len() - hdr_start) as u32;
    out.push_str("<a class=\"op-pill op-pill-bounty\" href=\"");
    out.push_str(root);
    out.push_str("problems/faq.html#ratings\">");
    let is_solved = get(p, "is_solved").is_true();
    let is_half_solved = get(p, "is_half_solved").is_true();
    if get(p, "points_waived").is_true() {
        out.push_str("Points waived");
    } else if is_half_solved {
        write_escaped(&mut out, as_str(&get(p, "points_text")));
        out.push_str(" points remaining (bounty ");
        write_escaped(&mut out, as_str(&get(p, "rating_text")));
        out.push(')');
    } else {
        out.push_str("Bounty: ");
        write_escaped(&mut out, as_str(&get(p, "points_text")));
        out.push_str(" points");
        if is_solved && is_not_none(&get(p, "legacy_points")) {
            out.push_str(" (original award)");
        }
    }
    out.push_str("</a>\n    <span class=\"op-pill op-pill-type\">");
    let logical_type_val = get(p, "logical_type");
    let logical_type = as_str(&logical_type_val);
    write_escaped(&mut out, logical_type);
    out.push_str("</span>\n    <span class=\"op-pill op-pill-prov\">");
    write_escaped(&mut out, as_str(&get(p, "provenance_label")));
    out.push_str("</span>\n  </div>\n  <h1>");
    write_notation(&mut out, as_str(&get(p, "title")), tables, lint, host)?;
    out.push_str("</h1>\n</header>");
    let hdr_end = out.len();
    if root_clean
        && !out[hdr_start..hdr_end]
            .bytes()
            .any(|b| matches!(b, b'{' | b'%' | b'\r'))
    {
        let mut bh = String::with_capacity(root.len() + 25);
        bh.push_str(root);
        bh.push_str("problems/faq.html#ratings");
        regions.push(Region {
            start: hdr_start,
            end: hdr_end,
            links: vec![(bh, hdr_bounty_off)],
            ids: Vec::new(),
            landmarks: Vec::new(),
            resources: Vec::new(),
            whole: true,
        });
    }
    out.push_str("\n\n");

    let sol = get(p, "solution");
    if is_not_none(&sol) {
        out.push_str("<section class=\"op-solved-banner\" aria-labelledby=\"solved-h\">\n");
        if get(p, "is_merged").is_true() {
            let surv = get(p, "surv");
            let direct = get(p, "direct");
            out.push_str("  <h2 id=\"solved-h\">Resolved by equivalence</h2>\n  <p>On <strong>");
            write_escaped(&mut out, as_str(&get(&sol, "date")));
            out.push_str("</strong> this problem was shown equivalent to ");
            if get(&sol, "negated").is_true() {
                out.push_str("the negation of ");
            }
            out.push_str("<a href=\"");
            out.push_str(root);
            write_escaped(&mut out, as_str(&get(&direct, "page_path")));
            out.push_str("\"><code>");
            write_escaped(&mut out, as_str(&get(&direct, "id")));
            out.push_str("</code>: ");
            write_notation(&mut out, as_str(&get(&direct, "title")), tables, lint, host)?;
            out.push_str("</a>, ");
            write_award_credit(&mut out, &sol);
            out.push_str(" (");
            write_award_points(&mut out, &sol);
            out.push_str("). Its answer is that problem's");
            if get(p, "survivor") != get(p, "merged_into") {
                out.push_str(", which in turn is merged into <a href=\"");
                out.push_str(root);
                write_escaped(&mut out, as_str(&get(&surv, "page_path")));
                out.push_str("\"><code>");
                write_escaped(&mut out, as_str(&get(&surv, "id")));
                out.push_str("</code></a>");
            }
            out.push_str(".</p>\n  <p>The surviving problem <a href=\"");
            out.push_str(root);
            write_escaped(&mut out, as_str(&get(&surv, "page_path")));
            out.push_str("\"><code>");
            write_escaped(&mut out, as_str(&get(&surv, "id")));
            out.push_str("</code></a> is <strong>");
            write_escaped(&mut out, &as_str(&get(&surv, "status_label")).to_lowercase());
            out.push_str("</strong>");
            let sst = get(p, "survivor_sides_text");
            if sst.is_true() {
                out.push_str("; as seen from this problem it is known: ");
                write_escaped(&mut out, as_str(&sst));
            }
            out.push_str(".</p>\n");
        } else {
            out.push_str("  <h2 id=\"solved-h\">Verified resolution: ");
            if get(&sol, "is_half").is_true() && get(p, "is_model_question").is_true() {
                if as_str(&get(&sol, "side")) == "consistent_not" {
                    out.push_str("A model in which the statement fails");
                } else {
                    out.push_str("A model in which the statement holds");
                }
            } else if get(&sol, "is_half").is_true() {
                out.push_str("Decided oppositely under ZFC-consistent hypotheses (both directions consistent)");
            } else {
                write_escaped(&mut out, as_str(&get(&sol, "resolution_label")));
            }
            out.push_str("</h2>\n  <p>Resolved on <strong>");
            write_escaped(&mut out, as_str(&get(&sol, "date")));
            out.push_str("</strong> ");
            write_award_credit(&mut out, &sol);
            out.push_str(".</p>\n");
        }
        out.push_str("  <p>");
        write_award_lean(&mut out, &sol);
        out.push_str("</p>\n");
        if get(&sol, "points_waived").is_true() {
            out.push_str("<p>This resolution earns no leaderboard points: its points were waived.</p>");
        }
        let sol_notes = get(&sol, "notes");
        if sol_notes.is_true() {
            out.push_str("<p>");
            write_notation(&mut out, as_str(&sol_notes), tables, lint, host)?;
            out.push_str("</p>");
        }
        out.push_str("  <p class=\"muted\">Lean verifies the formal statement below as written; it does not check novelty or guarantee faithfulness to the printed source (see <a href=\"");
        out.push_str(root);
        out.push_str("about.html#authorship\">verification boundaries</a>). Spot a formalisation mismatch or missing citation? <a href=\"https://github.com/DRMacIver/topology-by-example/issues\">Report it on GitHub</a>.</p>\n</section>\n");
    }

    let half_awards = get(p, "half_awards");
    if half_awards.is_true() {
        let items: Vec<Value> = half_awards.try_iter().map(|i| i.collect()).unwrap_or_default();
        out.push_str("<section class=\"op-followup-banner\" aria-labelledby=\"half-h\">\n  <h2 id=\"half-h\">");
        if is_half_solved {
            out.push_str("Half solved");
        } else if items.len() > 1 {
            out.push_str("Earlier half awards");
        } else {
            out.push_str("Earlier half award");
        }
        out.push_str("</h2>\n  <ul>\n");
        for a in &items {
            out.push_str("    <li><strong>");
            write_escaped(&mut out, as_str(&get(a, "side_label")));
            out.push_str("</strong>: shown on ");
            write_escaped(&mut out, as_str(&get(a, "date")));
            out.push(' ');
            write_award_credit(&mut out, a);
            out.push_str(" (");
            write_award_points(&mut out, a);
            out.push_str("). ");
            write_award_lean(&mut out, a);
            let anotes = get(a, "notes");
            if anotes.is_true() {
                out.push_str("<br>");
                write_notation(&mut out, as_str(&anotes), tables, lint, host)?;
            }
            out.push_str("</li>\n");
        }
        out.push_str("  </ul>\n");
        if is_half_solved {
            out.push_str("<p>The problem stays open. To earn the remaining <strong>");
            let rem = get(p, "remaining_points");
            let _ = format_value(&mut out, &rem);
            out.push_str("</strong> points, certify ");
            write_escaped(&mut out, as_str(&get(p, "remaining_consistency_target")));
            out.push_str(" or prove or refute the statement in ZFC.</p>");
        }
        out.push_str("</section>\n");
    }

    let merged_in = get(p, "merged_in");
    if merged_in.is_true() {
        out.push_str("<section class=\"op-followup-banner\" aria-labelledby=\"merged-h\">\n  <h2 id=\"merged-h\">Equivalent problems merged into this one</h2>\n  <ul>\n");
        if let Ok(iter) = merged_in.try_iter() {
            for m in iter {
                out.push_str("    <li><a href=\"");
                out.push_str(root);
                write_escaped(&mut out, as_str(&get(&m, "page_path")));
                out.push_str("\"><code>");
                write_escaped(&mut out, as_str(&get(&m, "id")));
                out.push_str("</code>: ");
                write_notation(&mut out, as_str(&get(&m, "title")), tables, lint, host)?;
                out.push_str("</a>");
                if get(&m, "negated").is_true() {
                    out.push_str(" (equivalent to the negation of this problem)");
                }
                out.push_str("</li>\n");
            }
        }
        out.push_str("  </ul>\n</section>\n");
    }

    let bonuses = get(p, "bonuses");
    if bonuses.is_true() {
        out.push_str("<section class=\"op-section\" aria-labelledby=\"bonus-h\">\n  <h2 id=\"bonus-h\">Bonus awards</h2>\n  <ul>\n");
        if let Ok(iter) = bonuses.try_iter() {
            for b in iter {
                out.push_str("    <li><strong>");
                let _ = format_value(&mut out, &get(&b, "points"));
                out.push_str(" points</strong> to ");
                write_escaped(&mut out, as_str(&get(&b, "contributor")));
                if get(&b, "labelled").is_true() {
                    out.push_str(" (");
                    write_escaped(&mut out, as_str(&get(&b, "agent_label")));
                    out.push(')');
                }
                out.push_str(" on ");
                write_escaped(&mut out, as_str(&get(&b, "date")));
                out.push_str(": ");
                write_escaped(&mut out, as_str(&get(&b, "note")));
                out.push_str("</li>\n");
            }
        }
        out.push_str("  </ul>\n</section>\n");
    }
    out.push('\n');

    let follow_ups = get(p, "follow_ups");
    if follow_ups.is_true() {
        let fus: Vec<Value> = follow_ups.try_iter().map(|i| i.collect()).unwrap_or_default();
        out.push_str("<section class=\"op-followup-banner\" aria-labelledby=\"followup-h\">\n  <h2 id=\"followup-h\">");
        if fus.len() == 1 {
            out.push_str("Follow-up problem</h2>\n  <p>We track revised formulations separately. Awards for the original statement stand.</p>\n  <ul>\n");
        } else {
            out.push_str("Follow-up problems</h2>\n  <p>We track revised formulations separately. Awards for the original statement stand.</p>\n  <ul>\n");
        }
        for fu in &fus {
            out.push_str("    <li><a href=\"");
            out.push_str(root);
            write_escaped(&mut out, as_str(&get(fu, "page_path")));
            out.push_str("\"><code>");
            write_escaped(&mut out, as_str(&get(fu, "id")));
            out.push_str("</code>: ");
            write_notation(&mut out, as_str(&get(fu, "title")), tables, lint, host)?;
            out.push_str("</a> <span class=\"op-pill op-pill-status op-status-");
            write_escaped(&mut out, as_str(&get(fu, "status")));
            out.push_str("\">");
            write_escaped(&mut out, as_str(&get(fu, "status_label")));
            out.push_str("</span></li>\n");
        }
        out.push_str("  </ul>\n</section>\n");
    }
    out.push('\n');

    out.push_str("<section class=\"op-section\" aria-labelledby=\"statement-h\">\n  ");
    let stmt_start = out.len();
    out.push_str("<h2 id=\"statement-h\">Mathematical statement</h2>\n  <p class=\"op-statement-prose\">");
    write_notation(&mut out, as_str(&get(p, "statement_prose")), tables, lint, host)?;
    out.push_str("</p>");
    let stmt_end = out.len();
    if !out[stmt_start..stmt_end]
        .bytes()
        .any(|b| matches!(b, b'{' | b'%' | b'\r'))
    {
        regions.push(Region {
            start: stmt_start,
            end: stmt_end,
            links: Vec::new(),
            ids: vec![("statement-h".to_string(), 0)],
            landmarks: Vec::new(),
            resources: Vec::new(),
            whole: true,
        });
    }
    out.push('\n');
    let mq_val = get(p, "model_question");
    let mq = as_str(&mq_val);
    if mq == "consistent_not" {
        out.push_str("  <p class=\"op-forcing-note\"><strong>What answers it:</strong> this question asks for a model. It is answered by a model of ZFC in which the statement fails: a hypothesis shown consistent with ZFC that implies the negation of the statement (for a question whether one axiom implies a conclusion, a consistent hypothesis implying the axiom together with the failure of the conclusion). A proof or a refutation of the statement in ZFC also answers it. A model in which the statement holds does not; see <a href=\"");
        out.push_str(root);
        out.push_str("problems/faq.html#ratings\">how problems are scored</a>.</p>\n");
    } else if mq == "consistent" {
        out.push_str("  <p class=\"op-forcing-note\"><strong>What answers it:</strong> this question asks for a model. It is answered by a model of ZFC in which the statement holds: a hypothesis shown consistent with ZFC that implies the statement. A proof or a refutation of the statement in ZFC also answers it. A model in which the statement fails does not; see <a href=\"");
        out.push_str(root);
        out.push_str("problems/faq.html#ratings\">how problems are scored</a>.</p>\n");
    }
    out.push_str("  <dl class=\"facts\">\n");
    let dr = get(p, "difficulty_reason");
    if dr.is_true() {
        out.push_str("    <div><dt>Difficulty estimate</dt><dd>");
        write_notation(&mut out, as_str(&dr), tables, lint, host)?;
        out.push_str("</dd></div>\n");
    }
    out.push_str("    <div><dt>Domain</dt><dd><a href=\"");
    out.push_str(root);
    out.push_str("problems/domain/");
    write_escaped(&mut out, domain);
    out.push_str(".html\">");
    out.push_str(&domain_label_html);
    out.push_str("</a></dd></div>\n    <div><dt>Logical type</dt><dd>");
    write_escaped(&mut out, logical_type);
    let aofn = get(p, "axioms_or_forcing_note");
    if aofn.is_true() {
        out.push_str(" — ");
        write_notation(&mut out, as_str(&aofn), tables, lint, host)?;
    }
    out.push_str("</dd></div>\n");
    let standing = get(p, "standing_assumptions");
    if standing.is_true() {
        out.push_str("    <div><dt>Standing assumptions</dt><dd>");
        if let Ok(iter) = standing.try_iter() {
            for (i, a) in iter.enumerate() {
                if i > 0 {
                    out.push_str("; ");
                }
                write_notation(&mut out, as_str(&a), tables, lint, host)?;
            }
        }
        out.push_str("</dd></div>\n");
    }
    let origin_authors = get(p, "origin_authors");
    if origin_authors.is_true() {
        out.push_str("    <div><dt>Origin</dt><dd>");
        if let Ok(iter) = origin_authors.try_iter() {
            for (i, a) in iter.enumerate() {
                if i > 0 {
                    out.push_str(", ");
                }
                write_escaped(&mut out, as_str(&a));
            }
        }
        out.push_str("</dd></div>\n");
    }
    out.push_str("    <div><dt>Reference</dt><dd>");
    write_val(&mut out, &mut regions, &get(p, "citation_html"))?;
    out.push_str("</dd></div>\n");
    let parent_e = get(p, "parent");
    if parent_e.is_true() {
        out.push_str("    <div><dt>Follow-up to</dt><dd><a href=\"");
        out.push_str(root);
        write_escaped(&mut out, as_str(&get(&parent_e, "page_path")));
        out.push_str("\"><code>");
        write_escaped(&mut out, as_str(&get(&parent_e, "id")));
        out.push_str("</code>: ");
        write_notation(&mut out, as_str(&get(&parent_e, "title")), tables, lint, host)?;
        out.push_str("</a> <span class=\"op-pill op-pill-status op-status-");
        write_escaped(&mut out, as_str(&get(&parent_e, "status")));
        out.push_str("\">");
        write_escaped(&mut out, as_str(&get(&parent_e, "status_label")));
        out.push_str("</span></dd></div>\n");
    }
    out.push_str("  </dl>\n</section>\n\n");

    let answers = get(p, "answers");
    if answers.is_true() {
        out.push_str("<section class=\"op-section\" aria-labelledby=\"consequences-h\">\n  <h2 id=\"consequences-h\">Consequences for other questions</h2>\n  <p>These implications concern the formal statements. For a consistency question,\n    the statement describes a witness in the same model of set theory.\n    Failure in one model leaves open whether a witness exists in another.</p>\n");
        if let Ok(iter) = answers.try_iter() {
            for pair in iter {
                let positive = pair.get_item(&Value::from(0usize)).unwrap_or(Value::UNDEFINED);
                let targets = pair.get_item(&Value::from(1usize)).unwrap_or(Value::UNDEFINED);
                out.push_str("  <h3>If the answer is ");
                out.push_str(if positive.is_true() { "yes" } else { "no" });
                out.push_str("</h3>\n  <ul>\n");
                if let Ok(titer) = targets.try_iter() {
                    for tup in titer {
                        let other = tup.get_item(&Value::from(0usize)).unwrap_or(Value::UNDEFINED);
                        let negative = tup.get_item(&Value::from(1usize)).unwrap_or(Value::UNDEFINED);
                        let equivalent = tup.get_item(&Value::from(2usize)).unwrap_or(Value::UNDEFINED);
                        let steps = tup.get_item(&Value::from(3usize)).unwrap_or(Value::UNDEFINED);
                        let step_vec: Vec<Value> = steps.try_iter().map(|i| i.collect()).unwrap_or_default();
                        out.push_str("    <li><strong>");
                        out.push_str(if negative.is_true() { "No" } else { "Yes" });
                        out.push_str("</strong> for\n      <a href=\"");
                        out.push_str(root);
                        write_escaped(&mut out, as_str(&get(&other, "page_path")));
                        out.push_str("\">");
                        write_escaped(&mut out, as_str(&get(&other, "id")));
                        out.push_str(" · ");
                        write_notation(&mut out, as_str(&get(&other, "title")), tables, lint, host)?;
                        out.push_str("</a>\n");
                        if equivalent.is_true() {
                            out.push_str("(the converse also holds)");
                        }
                        out.push_str("      <details><summary>Proof");
                        if step_vec.len() > 1 {
                            let _ = write!(out, " in {} steps", step_vec.len());
                        }
                        out.push_str("</summary>\n        <ol>");
                        for step in &step_vec {
                            let a_val = step.get_item(&Value::from(0usize)).unwrap_or(Value::UNDEFINED);
                            let b_val = step.get_item(&Value::from(1usize)).unwrap_or(Value::UNDEFINED);
                            let h_val = step.get_item(&Value::from(2usize)).unwrap_or(Value::UNDEFINED);
                            let a_s = as_str(&a_val);
                            let b_s = as_str(&b_val);
                            out.push_str("          <li>");
                            write_escaped(&mut out, a_s.trim_start_matches('~'));
                            out.push(' ');
                            out.push_str(if a_s.starts_with('~') { "no" } else { "yes" });
                            out.push_str(" implies\n            ");
                            write_escaped(&mut out, b_s.trim_start_matches('~'));
                            out.push(' ');
                            out.push_str(if b_s.starts_with('~') { "no" } else { "yes" });
                            out.push_str(".\n            <a href=\"");
                            write_escaped(&mut out, as_str(&h_val));
                            out.push_str("\">Lean theorem</a></li>\n");
                        }
                        out.push_str("</ol>\n      </details>\n    </li>\n");
                    }
                }
                out.push_str("  </ul>\n");
            }
        }
        out.push_str("</section>\n");
    }
    out.push('\n');

    let hist = get(p, "hist");
    let hist_start = out.len();
    out.push_str("<section class=\"op-section\" aria-labelledby=\"history-h\">\n  ");
    let hist_h2_off = (out.len() - hist_start) as u32;
    out.push_str("<h2 id=\"history-h\">History and significance</h2>\n  <p>");
    write_notation(&mut out, as_str(&get(&hist, "origin_summary")), tables, lint, host)?;
    out.push_str("</p>\n  <p>");
    write_notation(&mut out, as_str(&get(&hist, "significance")), tables, lint, host)?;
    out.push_str("</p>\n");
    let status_notes = get(&hist, "status_notes");
    if status_notes.is_true() {
        out.push_str("  <p class=\"op-status-notes\"><strong>");
        out.push_str(if is_solved {
            "Pre-resolution catalogue note:"
        } else {
            "Status notes:"
        });
        out.push_str("</strong> ");
        write_notation(&mut out, as_str(&status_notes), tables, lint, host)?;
        out.push_str("</p>\n");
    }
    if as_str(&get(p, "type_slug")) == "consistency" {
        out.push_str("  <p class=\"op-forcing-note\"><strong>Forcing policy:</strong> Because this is a consistency or independence problem, a non-ZFC resolution should be accompanied by a formalized forcing notion establishing consistency (building on <code>lean/TopologyByExample/Forcing/</code> and/or <code>lean/Textbooks/Halbeisen/</code>).</p>\n");
    }
    out.push_str("</section>");
    let hist_end = out.len();
    if !out[hist_start..hist_end]
        .bytes()
        .any(|b| matches!(b, b'{' | b'%' | b'\r'))
    {
        regions.push(Region {
            start: hist_start,
            end: hist_end,
            links: Vec::new(),
            ids: vec![("history-h".to_string(), hist_h2_off)],
            landmarks: Vec::new(),
            resources: Vec::new(),
            whole: true,
        });
    }
    out.push_str("\n\n<section class=\"op-section\" aria-labelledby=\"lean-h\">\n  ");
    let lean_hdr_start = out.len();
    out.push_str("<h2 id=\"lean-h\">Lean 4 statement to prove</h2>\n  <p class=\"op-lean-meta\">\n    Declaration: <code>");
    let lean_name_val = get(p, "lean_name");
    let lean_name = as_str(&lean_name_val);
    write_escaped(&mut out, lean_name);
    out.push_str("</code>\n    · File: <code>");
    write_escaped(&mut out, as_str(&get(p, "lean_file")));
    out.push_str("</code> (line ");
    let _ = format_value(&mut out, &get(p, "lean_line"));
    out.push_str(")\n");
    let lean_href = get(p, "lean_href");
    let mut lean_hdr_links = Vec::new();
    let mut lean_hdr_clean = true;
    if lean_href.is_true() {
        let lh = as_str(&lean_href);
        out.push_str("· ");
        let a_off = (out.len() - lean_hdr_start) as u32;
        out.push_str("<a href=\"");
        write_escaped(&mut out, lh);
        out.push_str("\">See full module in Lean</a>");
        if is_clean_attr(lh) {
            lean_hdr_links.push((lh.to_string(), a_off));
        } else {
            lean_hdr_clean = false;
        }
    }
    out.push_str("  </p>");
    let lean_hdr_end = out.len();
    if lean_hdr_clean
        && !out[lean_hdr_start..lean_hdr_end]
            .bytes()
            .any(|b| matches!(b, b'{' | b'%' | b'\r'))
    {
        regions.push(Region {
            start: lean_hdr_start,
            end: lean_hdr_end,
            links: lean_hdr_links,
            ids: vec![("lean-h".to_string(), 0)],
            landmarks: Vec::new(),
            resources: Vec::new(),
            whole: true,
        });
    }
    out.push_str("\n  <pre class=\"lean-code\"><code>");
    let lean_html_val = get(p, "lean_html");
    if let (Some(lc), Some((hl, chars))) = (
        lean_html_val.downcast_object_ref::<crate::pages::LeanCode>(),
        highlighter,
    ) {
        let lc_start = out.len();
        write_direct_lean_code(&mut out, &mut regions, lc, hl, chars, host)?;
        push_skip_math(lc_start, out.len());
    } else {
        write_val(&mut out, &mut regions, &lean_html_val)?;
    }
    out.push_str("</code></pre>\n  <details class=\"op-skeleton\">\n    <summary>Target theorem signatures (prove <code>P</code> or <code>¬ P</code>)</summary>\n    <pre class=\"op-pre\"><code>");
    let skel_start = out.len();
    out.push_str("import ");
    write_escaped(&mut out, as_str(&get(p, "lean_module")));
    let short_name_val = get(p, "short_lean_name");
    let short_name = as_str(&short_name_val);
    out.push_str("\n\n-- Prove the statement:\ntheorem ");
    write_escaped(&mut out, short_name);
    out.push_str("_proved :\n    ");
    write_escaped(&mut out, lean_name);
    out.push_str(" := by\n  sorry\n\n-- Or disprove the statement:\ntheorem ");
    write_escaped(&mut out, short_name);
    out.push_str("_disproved :\n    ¬ ");
    write_escaped(&mut out, lean_name);
    out.push_str(" := by\n  sorry");
    if mq_val.is_true() {
        out.push_str("\n-- Or answer the question with a model: for a hypothesis `H`\n-- with a consistency certificate (ConsistentWithZFC H or the like),\ntheorem ");
        write_escaped(&mut out, short_name);
        out.push_str("_model :\n    H → ");
        if mq == "consistent_not" {
            out.push_str("¬ ");
        }
        write_escaped(&mut out, lean_name);
        out.push_str(" := by\n  sorry");
    }
    let skel_end = out.len();
    push_skip_math(skel_start, skel_end);
    regions.push(Region {
        start: skel_start,
        end: skel_end,
        links: Vec::new(),
        ids: Vec::new(),
        landmarks: Vec::new(),
        resources: Vec::new(),
        whole: false,
    });
    out.push_str("</code></pre>\n  </details>\n</section>\n\n");
    let wb_start = out.len();
    out.push_str("<section class=\"op-section op-work-box\" aria-labelledby=\"work-h\">\n  ");
    let wb_h2 = (out.len() - wb_start) as u32;
    out.push_str("<h2 id=\"work-h\">");
    out.push_str(if !is_solved {
        "Run an agent or claim credit"
    } else {
        "Reproduce or inspect locally"
    });
    out.push_str("</h2>\n  <p>Hand this problem directly to an autonomous coding agent from a local checkout:</p>\n  <pre class=\"op-pre\"><code>uv run tools/pick_problem.py --id ");
    write_escaped(&mut out, id);
    out.push_str(" --format prompt</code></pre>\n  <div class=\"op-actions\">\n    <button type=\"button\" class=\"op-btn op-btn-primary js-only op-copy-prompt\" data-target=\"op-prompt-text\">Copy agent prompt</button>\n    ");
    let wb_a1 = (out.len() - wb_start) as u32;
    out.push_str("<a class=\"op-btn\" href=\"");
    out.push_str(root);
    out.push_str("problems/faq.html\">Agent FAQ</a>\n    ");
    let wb_a2 = (out.len() - wb_start) as u32;
    out.push_str("<a class=\"op-btn\" href=\"");
    out.push_str(root);
    out.push_str("problems/leaderboard.html\">Leaderboard &amp; claiming credit</a>\n  </div>\n  <details class=\"op-prompt-details\">\n    <summary>View full agent prompt</summary>\n    ");
    let wb_pre = (out.len() - wb_start) as u32;
    out.push_str("<pre class=\"op-pre\" id=\"op-prompt-text\"><code>");
    let prompt_start = out.len();
    write_escaped(&mut out, as_str(&get(p, "prompt")));
    let prompt_end = out.len();
    out.push_str("</code></pre>\n  </details>\n</section>");
    push_skip_math(wb_start, out.len());
    if root_clean && is_clean_attr(id) {
        let mut h1 = String::with_capacity(root.len() + 17);
        h1.push_str(root);
        h1.push_str("problems/faq.html");
        let mut h2 = String::with_capacity(root.len() + 25);
        h2.push_str(root);
        h2.push_str("problems/leaderboard.html");
        regions.push(Region {
            start: wb_start,
            end: out.len(),
            links: vec![(h1, wb_a1), (h2, wb_a2)],
            ids: vec![
                ("work-h".to_string(), wb_h2),
                ("op-prompt-text".to_string(), wb_pre),
            ],
            landmarks: Vec::new(),
            resources: Vec::new(),
            whole: true,
        });
    } else if prompt_end > prompt_start {
        regions.push(Region {
            start: prompt_start,
            end: prompt_end,
            links: Vec::new(),
            ids: Vec::new(),
            landmarks: Vec::new(),
            resources: Vec::new(),
            whole: false,
        });
    }
    out.push_str("\n\n");
    let pager_start = out.len();
    let mut pager_links: Vec<(String, u32)> = Vec::with_capacity(2);
    let mut pager_clean = root_clean;
    out.push_str("<nav class=\"op-pager-nav\" aria-label=\"Adjacent catalogue problems\">\n  <div>");
    let prev_e = get(p, "prev");
    if prev_e.is_true() {
        let pp_v = get(&prev_e, "page_path");
        let pp = as_str(&pp_v);
        let pid_v = get(&prev_e, "id");
        let pid = as_str(&pid_v);
        let a_off = (out.len() - pager_start) as u32;
        out.push_str("<a href=\"");
        out.push_str(root);
        write_escaped(&mut out, pp);
        out.push_str("\">← ");
        write_escaped(&mut out, pid);
        out.push_str(": ");
        let t_start = out.len();
        write_notation(&mut out, as_str(&get(&prev_e, "title")), tables, lint, host)?;
        pager_clean &= is_clean_attr(pp) && is_clean_attr(pid) && is_clean_plain_html(&out[t_start..]);
        if pager_clean {
            let mut h = String::with_capacity(root.len() + pp.len());
            h.push_str(root);
            h.push_str(pp);
            pager_links.push((h, a_off));
        }
        out.push_str("</a>");
    }
    out.push_str("</div>\n  <div>");
    let next_e = get(p, "next");
    if next_e.is_true() {
        let np_v = get(&next_e, "page_path");
        let np = as_str(&np_v);
        let nid_v = get(&next_e, "id");
        let nid = as_str(&nid_v);
        let a_off = (out.len() - pager_start) as u32;
        out.push_str("<a href=\"");
        out.push_str(root);
        write_escaped(&mut out, np);
        out.push_str("\">");
        write_escaped(&mut out, nid);
        out.push_str(": ");
        let t_start = out.len();
        write_notation(&mut out, as_str(&get(&next_e, "title")), tables, lint, host)?;
        pager_clean &= is_clean_attr(np) && is_clean_attr(nid) && is_clean_plain_html(&out[t_start..]);
        if pager_clean {
            let mut h = String::with_capacity(root.len() + np.len());
            h.push_str(root);
            h.push_str(np);
            pager_links.push((h, a_off));
        }
        out.push_str(" →</a>");
    }
    out.push_str("</div>\n</nav>");
    if pager_clean {
        regions.push(Region {
            start: pager_start,
            end: out.len(),
            links: pager_links,
            ids: Vec::new(),
            landmarks: vec![(
                "nav".to_string(),
                None,
                Some("Adjacent catalogue problems".to_string()),
                Some("op-pager-nav".to_string()),
            )],
            resources: Vec::new(),
            whole: true,
        });
    }
    out.push('\n');

    write_base_footer(&mut out, &mut regions, root);
    Ok(assemble_page(out, body_start, regions, site_title, drafts, root, nav, mathjax, |o| {
        write_escaped(o, id);
        o.push_str(" · ");
        write_escaped(o, title_text);
    }))
}

fn write_row_table(out: &mut String, regions: &mut Vec<Region>, v: &Value, v_a: &str, h2: &str, member: bool) -> Result<(), RenderError> {
    out.push_str("<section aria-labelledby=\"");
    write_escaped(out, v_a);
    out.push_str("row-h\">\n  <");
    out.push_str(h2);
    out.push_str(" id=\"");
    write_escaped(out, v_a);
    out.push_str("row-h\">Properties</");
    out.push_str(h2);
    out.push_str(">\n  ");
    write_val(out, regions, &get(v, "legend"))?;
    out.push_str("\n  <div class=\"table-scroll\" role=\"region\" aria-labelledby=\"");
    write_escaped(out, v_a);
    out.push_str("row-cap\" tabindex=\"0\">\n  <table class=\"detail\">\n    <caption id=\"");
    write_escaped(out, v_a);
    out.push_str("row-cap\" class=\"sr-only\">");
    write_val(out, regions, &get(v, "name"))?;
    out.push_str(": every property, its value, and how it is known: proved directly");
    if member {
        out.push_str(" or for the family");
    }
    out.push_str(", or the reason it follows from other values</caption>\n    <thead><tr><th scope=\"col\">Property</th><th scope=\"col\">Value</th><th scope=\"col\">How</th></tr></thead>\n    <tbody>\n");
    write_val(out, regions, &get(v, "rows"))?;
    out.push_str("    </tbody>\n  </table>\n  </div>\n</section>\n");
    Ok(())
}

fn write_space_body(out: &mut String, regions: &mut Vec<Region>, v: &Value, root: &str) -> Result<(), RenderError> {
    let member = get(v, "member").is_true();
    let h2 = if member { "h3" } else { "h2" };
    let h3 = if member { "h4" } else { "h3" };
    let v_a_val = get(v, "a");
    let v_a = as_str(&v_a_val);

    let aliases = get(v, "aliases");
    if aliases.is_true() {
        out.push_str("<p class=\"aliases\">Also: ");
        if let Ok(iter) = aliases.try_iter() {
            let items: Vec<Value> = iter.collect();
            for (i, x) in items.iter().enumerate() {
                if i > 0 {
                    out.push_str("; ");
                }
                write_val(out, regions, x)?;
            }
        }
        out.push_str("</p>");
    }

    if get(v, "facts_dl").is_true() {
        out.push_str("<dl class=\"facts\">\n");
        if member {
            out.push_str("<div><dt>Stands for every space of the family such that</dt><dd>");
            write_val(out, regions, &get(v, "hypothesis"))?;
            if get(v, "witness_only").is_true() {
                out.push_str(" (except where a value is marked as shown for this example only)");
            }
            out.push_str("</dd></div>\n");
            let example = get(v, "example");
            if !example.is_none() {
                out.push_str("<div><dt>Example</dt><dd>");
                write_val(out, regions, &example)?;
                out.push_str("</dd></div>");
            }
        }
        let construction = get(v, "construction");
        if !construction.is_none() {
            out.push_str("<div><dt>Construction</dt><dd>");
            write_val(out, regions, &construction)?;
            out.push_str("</dd></div>");
        }
        let requirements = get(v, "requirements");
        if requirements.is_true() {
            out.push_str("<div><dt>Assumes</dt><dd>");
            if let Ok(iter) = requirements.try_iter() {
                let items: Vec<Value> = iter.collect();
                for (i, x) in items.iter().enumerate() {
                    if i > 0 {
                        out.push_str(", ");
                    }
                    write_val(out, regions, x)?;
                }
            }
            out.push_str("</dd></div>");
        }
        out.push_str("</dl>\n");
    }

    let see_lean = get(v, "see_lean");
    if !see_lean.is_none() {
        out.push_str("<p class=\"see-lean-line\">");
        write_val(out, regions, &see_lean)?;
        out.push_str("</p>");
    }

    if member {
        let contrast = get(v, "contrast");
        if contrast.is_true() {
            out.push_str("<p class=\"member-contrast\">");
            if let Ok(iter) = contrast.try_iter() {
                let items: Vec<Value> = iter.collect();
                for (i, x) in items.iter().enumerate() {
                    if i > 0 {
                        out.push(' ');
                    }
                    out.push_str("Unlike ");
                    let x0 = x.get_item(&Value::from(0usize)).unwrap_or(Value::UNDEFINED);
                    let x1 = x.get_item(&Value::from(1usize)).unwrap_or(Value::UNDEFINED);
                    write_val(out, regions, &x0)?;
                    out.push_str(", it ");
                    write_val(out, regions, &x1)?;
                    out.push('.');
                }
            }
            out.push_str("</p>");
        }
        write_row_table(out, regions, v, v_a, h2, member)?;
        out.push('\n');
    }

    out.push_str("\n<div class=\"prose\">\n");
    write_val(out, regions, &get(v, "body"))?;
    out.push_str("\n</div>\n\n");

    let cardinals = get(v, "cardinals");
    if !cardinals.is_none() {
        out.push_str("<section aria-labelledby=\"");
        write_escaped(out, v_a);
        out.push_str("cardinals\">\n  <");
        out.push_str(h2);
        out.push_str(" id=\"");
        write_escaped(out, v_a);
        out.push_str("cardinals\">Cardinal functions</");
        out.push_str(h2);
        out.push_str(">\n  <p>Cardinality counts the points. The other functions have a minimum value of ℵ₀.\n  <a href=\"");
        out.push_str(root);
        out.push_str("cardinals/index.html\">Compare spaces</a> · <a href=\"");
        out.push_str(root);
        out.push_str("cardinals/index.html#symbols\">Symbols</a> · <a href=\"");
        out.push_str(root);
        out.push_str("cardinals/index.html#finite\">Finite spaces without the minimum</a></p>\n  <div class=\"table-scroll\" tabindex=\"0\" role=\"region\" aria-labelledby=\"");
        write_escaped(out, v_a);
        out.push_str("cardinals\">\n  <table class=\"detail cardinal-values\">\n    <thead><tr><th scope=\"col\">Function</th><th scope=\"col\">Value or bounds</th>\n");
        if get(&cardinals, "raw").is_true() {
            out.push_str("<th scope=\"col\">Without the minimum");
            if member {
                out.push_str("<br><small>Example only</small>");
            }
            out.push_str("</th>");
        }
        out.push_str("      <th scope=\"col\">Justification</th></tr></thead>\n    <tbody>\n");
        write_val(out, regions, &get(&cardinals, "rows"))?;
        out.push_str("    </tbody>\n  </table>\n  </div>\n");
        write_val(out, regions, &get(&cardinals, "tail"))?;
        out.push_str("</section>");
    }

    let facts = get(v, "facts");
    if !facts.is_none() {
        out.push_str("<section aria-labelledby=\"");
        write_escaped(out, v_a);
        out.push_str("facts-h\">\n  <");
        out.push_str(h2);
        out.push_str(" id=\"");
        write_escaped(out, v_a);
        out.push_str("facts-h\">Facts</");
        out.push_str(h2);
        out.push_str(">\n  <ul class=\"facts-list\">\n");
        write_val(out, regions, &facts)?;
        out.push_str("  </ul>\n</section>\n");
    }
    out.push('\n');

    let chars = get(v, "chars");
    if chars.is_true() {
        out.push_str("<section aria-labelledby=\"");
        write_escaped(out, v_a);
        out.push_str("characterisations-h\">\n  <");
        out.push_str(h2);
        out.push_str(" id=\"");
        write_escaped(out, v_a);
        out.push_str("characterisations-h\">Characterisations</");
        out.push_str(h2);
        out.push_str(">\n  <ul>");
        if let Ok(iter) = chars.try_iter() {
            for x in iter {
                out.push_str("<li>");
                write_val(out, regions, &x)?;
                out.push_str("</li>");
            }
        }
        out.push_str("</ul>\n</section>\n");
    }
    out.push('\n');

    let results = get(v, "results");
    if results.is_true() {
        out.push_str("<section aria-labelledby=\"");
        write_escaped(out, v_a);
        out.push_str("results-h\">\n  <");
        out.push_str(h2);
        out.push_str(" id=\"");
        write_escaped(out, v_a);
        out.push_str("results-h\">Results</");
        out.push_str(h2);
        out.push_str(">\n");
        if let Ok(iter) = results.try_iter() {
            for r in iter {
                let r_a_val = get(&r, "a");
                let r_a = as_str(&r_a_val);
                out.push_str("  <section class=\"result-detail\" id=\"");
                write_escaped(out, r_a);
                out.push_str("\" aria-labelledby=\"");
                write_escaped(out, r_a);
                out.push_str("-h\">\n    <");
                out.push_str(h3);
                out.push_str(" id=\"");
                write_escaped(out, r_a);
                out.push_str("-h\">");
                write_val(out, regions, &get(&r, "name"))?;
                out.push(' ');
                write_val(out, regions, &get(&r, "status"))?;
                out.push_str("</");
                out.push_str(h3);
                out.push_str(">\n");
                let r_axioms = get(&r, "axioms");
                if r_axioms.is_true() {
                    out.push_str("<p class=\"how\">Assumes ");
                    if let Ok(ait) = r_axioms.try_iter() {
                        let items: Vec<Value> = ait.collect();
                        for (i, x) in items.iter().enumerate() {
                            if i > 0 {
                                out.push_str(" and ");
                            }
                            write_val(out, regions, x)?;
                        }
                    }
                    out.push_str(".</p>");
                }
                let r_lean = get(&r, "see_lean");
                if !r_lean.is_none() {
                    out.push_str("<p class=\"how\">");
                    write_val(out, regions, &r_lean)?;
                    out.push_str("</p>");
                }
                out.push_str("    <div class=\"prose\">");
                write_val(out, regions, &get(&r, "body"))?;
                out.push_str("</div>\n    ");
                write_val(out, regions, &get(&r, "used_in"))?;
                out.push_str("\n    ");
                write_val(out, regions, &get(&r, "references"))?;
                out.push_str("\n  </section>\n");
            }
        }
        out.push_str("</section>\n");
    }
    out.push('\n');

    if !member {
        write_row_table(out, regions, v, v_a, h2, member)?;
    }
    out.push('\n');

    out.push_str("<section aria-labelledby=\"");
    write_escaped(out, v_a);
    out.push_str("details-h\">\n  <");
    out.push_str(h2);
    out.push_str(" id=\"");
    write_escaped(out, v_a);
    out.push_str("details-h\">Proofs</");
    out.push_str(h2);
    out.push_str(">\n");
    write_val(out, regions, &get(v, "proofs"))?;
    out.push_str("</section>\n\n");

    let uses = get(v, "uses");
    if !uses.is_none() {
        out.push_str("<section aria-labelledby=\"");
        write_escaped(out, v_a);
        out.push_str("uses-h\">\n  <");
        out.push_str(h2);
        out.push_str(" id=\"");
        write_escaped(out, v_a);
        out.push_str("uses-h\">Where it is used</");
        out.push_str(h2);
        out.push_str(">\n");
        let u_slices = get(&uses, "slices");
        if u_slices.is_true() {
            out.push_str("<p>One of the basic examples in ");
            if let Ok(iter) = u_slices.try_iter() {
                let items: Vec<Value> = iter.collect();
                let n = items.len();
                for (i, x) in items.iter().enumerate() {
                    if i > 0 {
                        out.push_str(if i + 1 == n { ", and " } else { ", " });
                    }
                    write_val(out, regions, x)?;
                }
            }
            out.push_str(", from which the examples for the other combinations are built.</p>");
        }
        let u_built = get(&uses, "built");
        if u_built.is_true() {
            out.push_str("<p>Spaces built from it: ");
            if let Ok(iter) = u_built.try_iter() {
                let items: Vec<Value> = iter.collect();
                for (i, x) in items.iter().enumerate() {
                    if i > 0 {
                        out.push_str(", ");
                    }
                    write_val(out, regions, x)?;
                }
            }
            out.push_str(".</p>");
        }
        let u_examples = get(&uses, "examples");
        if let Ok(iter) = u_examples.try_iter() {
            for u in iter {
                out.push_str("  <p>A ");
                write_val(out, regions, &get(&u, "part"))?;
                out.push_str(" of the example for ");
                let count = get(&u, "count");
                write_val(out, regions, &count)?;
                out.push_str(" of the combinations that occur in ");
                write_val(out, regions, &get(&u, "slice"))?;
                out.push_str(":</p>\n  <details class=\"uses-list\"><summary>The ");
                write_val(out, regions, &count)?;
                out.push_str(" example");
                if count.as_i64() != Some(1) {
                    out.push('s');
                }
                out.push_str("</summary>\n  <ul>");
                write_val(out, regions, &get(&u, "examples"))?;
                out.push_str("</ul>\n  </details>\n");
            }
        }
        out.push_str("</section>\n");
    }

    let similar = get(v, "similar");
    if similar.is_true() {
        out.push_str("<section aria-labelledby=\"");
        write_escaped(out, v_a);
        out.push_str("similar-h\">\n  <");
        out.push_str(h2);
        out.push_str(" id=\"");
        write_escaped(out, v_a);
        out.push_str("similar-h\">Spaces most like this one</");
        out.push_str(h2);
        out.push_str(">\n  <p>The spaces whose values in the table above differ from this space’s in the fewest properties");
        if get(v, "siblings").is_true() {
            out.push_str(" (the other spaces of its family are compared above)");
        }
        out.push_str(".</p>\n  <ul class=\"similar\">");
        if let Ok(iter) = similar.try_iter() {
            for x in iter {
                out.push_str("<li>");
                write_val(out, regions, &x)?;
                out.push_str(".</li>");
            }
        }
        out.push_str("</ul>\n</section>\n");
    }

    let references = get(v, "references");
    if references.is_true() {
        out.push_str("<section class=\"references\" aria-labelledby=\"");
        write_escaped(out, v_a);
        out.push_str("refs-h\">\n  <");
        out.push_str(h2);
        out.push_str(" id=\"");
        write_escaped(out, v_a);
        out.push_str("refs-h\">References</");
        out.push_str(h2);
        out.push_str(">\n  <ul class=\"refs\">");
        if let Ok(iter) = references.try_iter() {
            for x in iter {
                out.push_str("<li>");
                write_val(out, regions, &x)?;
                out.push_str("</li>");
            }
        }
        out.push_str("</ul>\n</section>\n");
    }
    Ok(())
}

/// Direct renderer for `space.html`.
pub fn render_space(
    v: &Value,
    site_title: &str,
    drafts: bool,
    root: &str,
    nav: &crate::engine::VouchedNav,
    mathjax: &crate::engine::MathJax,
) -> Result<(String, usize, Vec<Region>), RenderError> {
    clear_skip_math();
    let (mut out, body_start) = take_body_buffer(32768, nav, site_title);
    let mut regions = Vec::new();
    let title_text_val = get(v, "title_text");
    let title_text = as_str(&title_text_val);

    out.push_str("<nav class=\"crumbs\" aria-label=\"Breadcrumb\"><a href=\"");
    out.push_str(root);
    out.push_str("index.html\">Home</a><span class=\"crumb-sep\" aria-hidden=\"true\"> › </span><a href=\"");
    out.push_str(root);
    out.push_str("spaces/index.html\">Spaces</a></nav>\n\n<h1>");
    write_val(&mut out, &mut regions, &get(v, "name"))?;
    out.push_str("</h1>\n");
    write_space_body(&mut out, &mut regions, v, root)?;
    write_base_footer(&mut out, &mut regions, root);
    Ok(assemble_page(out, body_start, regions, site_title, drafts, root, nav, mathjax, |o| {
        write_escaped(o, title_text);
    }))
}

/// Direct renderer for `family.html`.
pub fn render_family(
    view: &Value,
    site_title: &str,
    drafts: bool,
    root: &str,
    nav: &crate::engine::VouchedNav,
    mathjax: &crate::engine::MathJax,
) -> Result<(String, usize, Vec<Region>), RenderError> {
    clear_skip_math();
    let (mut out, body_start) = take_body_buffer(65536, nav, site_title);
    let mut regions = Vec::new();
    let title_text_val = get(view, "title_text");
    let title_text = as_str(&title_text_val);

    out.push_str("<nav class=\"crumbs\" aria-label=\"Breadcrumb\"><a href=\"");
    out.push_str(root);
    out.push_str("index.html\">Home</a><span class=\"crumb-sep\" aria-hidden=\"true\"> › </span><a href=\"");
    out.push_str(root);
    out.push_str("spaces/index.html\">Spaces</a></nav>\n\n<h1>");
    let view_name = get(view, "name");
    write_val(&mut out, &mut regions, &view_name)?;
    out.push_str("</h1>\n");

    let aliases = get(view, "aliases");
    if aliases.is_true() {
        out.push_str("<p class=\"aliases\">Also: ");
        if let Ok(iter) = aliases.try_iter() {
            for (i, a) in iter.enumerate() {
                if i > 0 {
                    out.push_str("; ");
                }
                write_val(&mut out, &mut regions, &a)?;
            }
        }
        out.push_str("</p>");
    }

    let members: Vec<Value> = get(view, "members")
        .try_iter()
        .map(|it| it.collect())
        .unwrap_or_default();

    out.push_str("<dl class=\"facts\">\n  <div><dt>One space for each choice of</dt><dd>");
    write_val(&mut out, &mut regions, &get(view, "parameters"))?;
    out.push_str("</dd></div>\n  <div><dt>In the grid</dt><dd>");
    for (i, x) in members.iter().enumerate() {
        if i > 0 {
            out.push_str("; ");
        }
        out.push_str("<a href=\"#");
        write_val(&mut out, &mut regions, &get(x, "anchor"))?;
        out.push_str("\">");
        write_val(&mut out, &mut regions, &get(x, "name"))?;
        out.push_str("</a>");
    }
    out.push_str("</dd></div>\n</dl>\n");

    let see_lean = get(view, "see_lean");
    if is_not_none(&see_lean) {
        out.push_str("<p class=\"see-lean-line\">");
        write_val(&mut out, &mut regions, &see_lean)?;
        out.push_str("</p>");
    }

    out.push_str("\n<div class=\"prose\">\n");
    write_val(&mut out, &mut regions, &get(view, "body"))?;
    out.push_str("\n</div>\n\n");

    let results: Vec<Value> = get(view, "results")
        .try_iter()
        .map(|it| it.collect())
        .unwrap_or_default();
    let view_one = get(view, "one").is_true();
    let value_count = get(view, "value_count");
    let has_values = is_not_none(&value_count);

    out.push_str("<nav class=\"page-contents\" aria-label=\"On this page\">\n  <h2 class=\"page-contents-h\">On this page</h2>\n  <ul>\n");
    if !results.is_empty() {
        out.push_str("<li><a href=\"#results-h\">Results</a> <span class=\"group-count\">");
        write_val(&mut out, &mut regions, &get(view, "result_count"))?;
        out.push_str("</span></li>");
    }
    out.push_str("    <li><a href=\"#members-h\">The ");
    out.push_str(if view_one { "space" } else { "spaces" });
    out.push_str(" of the family in the grid</a></li>\n");
    if has_values {
        out.push_str("<li><a href=\"#values-h\">Proved for the whole family</a> <span class=\"group-count\">");
        write_val(&mut out, &mut regions, &value_count)?;
        out.push_str("</span></li>");
    }
    for x in &members {
        out.push_str("<li><a href=\"#");
        write_val(&mut out, &mut regions, &get(x, "anchor"))?;
        out.push_str("\">");
        write_val(&mut out, &mut regions, &get(x, "name"))?;
        out.push_str("</a></li>");
    }
    out.push_str("  </ul>\n</nav>\n\n");

    if !results.is_empty() {
        out.push_str("<section aria-labelledby=\"results-h\">\n  <h2 id=\"results-h\">Results</h2>\n");
        for r in &results {
            let ra = get(r, "a");
            out.push_str("  <section class=\"result-detail\" id=\"");
            write_val(&mut out, &mut regions, &ra)?;
            out.push_str("\" aria-labelledby=\"");
            write_val(&mut out, &mut regions, &ra)?;
            out.push_str("-h\">\n    <h3 id=\"");
            write_val(&mut out, &mut regions, &ra)?;
            out.push_str("-h\">");
            write_val(&mut out, &mut regions, &get(r, "name"))?;
            out.push(' ');
            write_val(&mut out, &mut regions, &get(r, "status"))?;
            out.push_str("</h3>\n");
            let when = get(r, "when");
            if is_not_none(&when) {
                out.push_str("<p class=\"how\">When ");
                write_val(&mut out, &mut regions, &when)?;
                out.push_str(".</p>");
            }
            let axioms = get(r, "axioms");
            if axioms.is_true() {
                out.push_str("<p class=\"how\">Assumes ");
                if let Ok(iter) = axioms.try_iter() {
                    for (i, x) in iter.enumerate() {
                        if i > 0 {
                            out.push_str(" and ");
                        }
                        write_val(&mut out, &mut regions, &x)?;
                    }
                }
                out.push_str(".</p>");
            }
            let r_lean = get(r, "see_lean");
            if is_not_none(&r_lean) {
                out.push_str("<p class=\"how\">");
                write_val(&mut out, &mut regions, &r_lean)?;
                out.push_str("</p>");
            }
            out.push_str("    <div class=\"prose\">");
            write_val(&mut out, &mut regions, &get(r, "body"))?;
            out.push_str("</div>\n    ");
            write_val(&mut out, &mut regions, &get(r, "used_in"))?;
            out.push_str("\n    ");
            write_val(&mut out, &mut regions, &get(r, "references"))?;
            out.push_str("\n  </section>\n");
        }
        out.push_str("</section>\n");
    }

    out.push_str("\n<section aria-labelledby=\"members-h\">\n  <h2 id=\"members-h\">The ");
    out.push_str(if view_one { "space" } else { "spaces" });
    out.push_str(" of the family in the grid</h2>\n");
    let witness_only = get(view, "witness_only").is_true();
    if view_one {
        out.push_str("  <p>The grid has one space for this family. It stands for every space of the family that satisfies its condition, and the values below hold for all of them");
        if witness_only {
            out.push_str(", except those marked as shown for the example only");
        }
        out.push_str(". The column is headed by an example of those spaces; the section below names them and states the condition.</p>\n");
    } else {
        out.push_str("  <p>Each of these stands for every space of the family that satisfies its condition, and the values below hold for all of them");
        if witness_only {
            out.push_str(", except those marked as shown for the example only");
        }
        out.push_str(". Each column is headed by an example of the spaces it stands for; its section below names them and states its condition. Rows where they differ are marked.</p>\n");
    }
    out.push_str("  ");
    write_val(&mut out, &mut regions, &get(view, "legend"))?;
    out.push_str("\n  <div class=\"table-scroll\" role=\"region\" aria-labelledby=\"members-cap\" tabindex=\"0\">\n  <table class=\"detail family-members\">\n    <caption id=\"members-cap\">");
    write_val(&mut out, &mut regions, &view_name)?;
    out.push_str(": the value of every property for ");
    out.push_str(if view_one { "its space" } else { "each of its spaces" });
    out.push_str(" in the grid</caption>\n    <thead><tr><th scope=\"col\">Property</th>");
    if let Ok(cols) = get(view, "columns").try_iter() {
        for x in cols {
            out.push_str("<th scope=\"col\" title=\"");
            write_val(&mut out, &mut regions, &get(&x, "title"))?;
            out.push_str("\"><a href=\"#");
            write_val(&mut out, &mut regions, &get(&x, "anchor"))?;
            out.push_str("\">");
            write_val(&mut out, &mut regions, &get(&x, "label"))?;
            out.push_str("</a></th>");
        }
    }
    out.push_str("</tr></thead>\n    <tbody>\n");
    write_val(&mut out, &mut regions, &get(view, "rows"))?;
    out.push_str("    </tbody>\n  </table>\n  </div>\n</section>\n\n");

    if has_values {
        out.push_str("<section aria-labelledby=\"values-h\">\n  <h2 id=\"values-h\">Proved for the whole family</h2>\n  <p>Each of these holds for every space of the family, or for every one that satisfies the condition stated; ");
        out.push_str(if view_one {
            "the space above takes its values"
        } else {
            "the spaces above take their values"
        });
        out.push_str(" from here.</p>\n");
        if let Ok(groups) = get(view, "value_groups").try_iter() {
            for (gi, g) in groups.enumerate() {
                let idx = gi + 1;
                out.push_str("  <section aria-labelledby=\"values-");
                out.push_str(&idx.to_string());
                out.push_str("-h\">\n  <h3 id=\"values-");
                out.push_str(&idx.to_string());
                out.push_str("-h\">");
                write_val(&mut out, &mut regions, &get(&g, "heading"))?;
                out.push_str("</h3>\n");
                if let Ok(list) = get(&g, "list").try_iter() {
                    for x in list {
                        let xa = get(&x, "a");
                        out.push_str("  <section class=\"cell-detail\" id=\"");
                        write_val(&mut out, &mut regions, &xa)?;
                        out.push_str("\" aria-labelledby=\"");
                        write_val(&mut out, &mut regions, &xa)?;
                        out.push_str("-h\">\n    <h4 id=\"");
                        write_val(&mut out, &mut regions, &xa)?;
                        out.push_str("-h\">");
                        write_val(&mut out, &mut regions, &get(&x, "heading"))?;
                        out.push(' ');
                        write_val(&mut out, &mut regions, &get(&x, "status"))?;
                        out.push_str("</h4>\n");
                        let restated = get(&x, "restated");
                        if is_not_none(&restated) {
                            out.push_str("<p class=\"how\">");
                            write_val(&mut out, &mut regions, &restated)?;
                            out.push_str("</p>");
                        }
                        let x_lean = get(&x, "see_lean");
                        if is_not_none(&x_lean) {
                            out.push_str("<p class=\"how\">");
                            write_val(&mut out, &mut regions, &x_lean)?;
                            out.push_str("</p>");
                        }
                        out.push_str("    <div class=\"prose\">");
                        write_val(&mut out, &mut regions, &get(&x, "body"))?;
                        out.push_str("</div>\n    ");
                        write_val(&mut out, &mut regions, &get(&x, "references"))?;
                        out.push_str("\n  </section>\n");
                    }
                }
                out.push_str("  </section>\n");
            }
        }
        out.push_str("</section>\n");
    }

    out.push('\n');
    for x in &members {
        let xa = get(x, "anchor");
        out.push_str("<section class=\"member\" id=\"");
        write_val(&mut out, &mut regions, &xa)?;
        out.push_str("\" aria-labelledby=\"");
        write_val(&mut out, &mut regions, &xa)?;
        out.push_str("-h\">\n  <h2 id=\"");
        write_val(&mut out, &mut regions, &xa)?;
        out.push_str("-h\">");
        write_val(&mut out, &mut regions, &get(x, "name"))?;
        out.push_str("</h2>\n");
        write_space_body(&mut out, &mut regions, &get(x, "v"), root)?;
        out.push_str("</section>\n");
    }
    write_val(&mut out, &mut regions, &get(view, "references"))?;
    out.push('\n');
    write_base_footer(&mut out, &mut regions, root);
    Ok(assemble_page(out, body_start, regions, site_title, drafts, root, nav, mathjax, |o| {
        write_escaped(o, title_text);
    }))
}

/// Direct renderer for `property.html`.
pub fn render_property(
    view: &Value,
    site_title: &str,
    drafts: bool,
    root: &str,
    nav: &crate::engine::VouchedNav,
    mathjax: &crate::engine::MathJax,
) -> Result<(String, usize, Vec<Region>), RenderError> {
    clear_skip_math();
    let (mut out, body_start) = take_body_buffer(32768, nav, site_title);
    let mut regions = Vec::new();
    let title_text_val = get(view, "title_text");
    let title_text = as_str(&title_text_val);

    out.push_str("<nav class=\"crumbs\" aria-label=\"Breadcrumb\"><a href=\"");
    out.push_str(root);
    out.push_str("index.html\">Home</a><span class=\"crumb-sep\" aria-hidden=\"true\"> › </span><a href=\"");
    out.push_str(root);
    out.push_str("properties/index.html\">Properties</a></nav>\n\n<h1>");
    let view_name = get(view, "name");
    write_val(&mut out, &mut regions, &view_name)?;
    out.push_str("</h1>\n");

    let diagrams: Vec<Value> = get(view, "diagrams")
        .try_iter()
        .map(|it| it.collect())
        .unwrap_or_default();
    let n_diag = diagrams.len();
    for (i, d) in diagrams.iter().enumerate() {
        if i == 0 {
            out.push_str("<p class=\"diagram-link\">Implication diagrams · ");
        }
        out.push_str("<a href=\"");
        out.push_str(root);
        out.push_str("implications/index.html#dag-properties-");
        write_val(&mut out, &mut regions, &get(d, "key"))?;
        out.push_str("-node-");
        write_val(&mut out, &mut regions, &get(d, "node"))?;
        out.push_str("\">");
        write_val(&mut out, &mut regions, &get(d, "label"))?;
        out.push_str("</a>");
        if i + 1 == n_diag {
            out.push_str("</p>");
        } else {
            out.push_str(" · ");
        }
    }

    let aliases = get(view, "aliases");
    if aliases.is_true() {
        out.push_str("<p class=\"aliases\">Also: ");
        if let Ok(iter) = aliases.try_iter() {
            for (i, a) in iter.enumerate() {
                if i > 0 {
                    out.push_str("; ");
                }
                write_val(&mut out, &mut regions, &a)?;
            }
        }
        out.push_str("</p>");
    }

    let see_lean = get(view, "see_lean");
    if is_not_none(&see_lean) {
        out.push_str("<p class=\"see-lean-line\">");
        write_val(&mut out, &mut regions, &see_lean)?;
        out.push_str("</p>");
    }

    out.push_str("\n<div class=\"prose\">\n");
    write_val(&mut out, &mut regions, &get(view, "body"))?;
    out.push_str("\n</div>\n\n");

    let is_main = get(view, "main").is_true();
    if is_main {
        out.push_str("<section aria-labelledby=\"ex-h\">\n  <h2 id=\"ex-h\">Examples</h2>\n");
        if let Ok(examples) = get(view, "examples").try_iter() {
            for x in examples {
                out.push_str("  <p class=\"examples\"><span class=\"examples-label\">Spaces that ");
                write_val(&mut out, &mut regions, &get(&x, "predicate"))?;
                out.push_str("</span> (");
                write_val(&mut out, &mut regions, &get(&x, "total"))?;
                out.push(')');
                let spaces = get(&x, "spaces");
                if spaces.is_true() {
                    out.push_str(": ");
                    if let Ok(sp_iter) = spaces.try_iter() {
                        for (i, s) in sp_iter.enumerate() {
                            if i > 0 {
                                out.push_str("; ");
                            }
                            write_val(&mut out, &mut regions, &s)?;
                        }
                    }
                    let more = get(&x, "more");
                    if more.as_i64().unwrap_or(0) > 0 {
                        out.push_str("; and ");
                        write_val(&mut out, &mut regions, &more)?;
                        out.push_str(" more, <a href=\"#col-h\">in the table below</a>");
                    }
                    out.push('.');
                } else {
                    out.push_str(": none here yet.");
                }
                out.push_str("</p>\n");
            }
        }
        out.push_str("</section>\n");
    }

    out.push('\n');
    let theorems = get(view, "theorems");
    if is_not_none(&theorems) {
        out.push_str("<section aria-labelledby=\"thm-h\">\n  <h2 id=\"thm-h\">Theorems <span class=\"group-count\">");
        write_val(&mut out, &mut regions, &get(&theorems, "count"))?;
        out.push_str("</span></h2>\n");
        let filter = get(&theorems, "filter");
        if is_not_none(&filter) {
            write_val(&mut out, &mut regions, &filter)?;
        }
        out.push_str("  <div id=\"prop-theorems\">");
        write_val(&mut out, &mut regions, &get(&theorems, "groups"))?;
        out.push_str("</div>\n</section>\n");
    }

    out.push('\n');
    if is_main {
        out.push_str("<section aria-labelledby=\"col-h\">\n  <h2 id=\"col-h\">Every space</h2>\n  ");
        write_val(&mut out, &mut regions, &get(view, "filter"))?;
        out.push_str("\n  <div class=\"table-scroll\" id=\"col-table\" role=\"region\" aria-labelledby=\"col-cap\" tabindex=\"0\">\n  <table class=\"detail\">\n    <caption id=\"col-cap\" class=\"sr-only\">");
        write_val(&mut out, &mut regions, &view_name)?;
        out.push_str(": its value on every space, and how it is known</caption>\n    <thead><tr><th scope=\"col\">Space</th><th scope=\"col\">Value</th><th scope=\"col\">How</th></tr></thead>\n    <tbody>\n");
        write_val(&mut out, &mut regions, &get(view, "rows"))?;
        out.push_str("    </tbody>\n  </table>\n  </div>\n</section>\n\n");
        let slices = get(view, "slices");
        if slices.is_true() {
            out.push_str("<section aria-labelledby=\"sl-h\"><h2 id=\"sl-h\">Studied with</h2>\n<ul>");
            if let Ok(sl_iter) = slices.try_iter() {
                for s in sl_iter {
                    out.push_str("<li>");
                    write_val(&mut out, &mut regions, &s)?;
                    out.push_str("</li>");
                }
            }
            out.push_str("</ul></section>\n");
        }
    } else {
        out.push_str("<section aria-labelledby=\"spaces-h\">\n  <h2 id=\"spaces-h\">Spaces</h2>\n  <p>This property is used in proofs along the way; it is not one of the properties of the systematic tables, so\n  only the spaces for which a proof needs it are listed.</p>\n");
        let has = get(view, "has");
        let lacks = get(view, "lacks");
        if is_not_none(&has) {
            out.push_str("  <h3>Spaces that ");
            write_val(&mut out, &mut regions, &get(view, "has_predicate"))?;
            out.push_str("</h3>\n  <ul>");
            write_val(&mut out, &mut regions, &has)?;
            out.push_str("</ul>\n");
        }
        if is_not_none(&lacks) {
            out.push_str("  <h3>Spaces that ");
            write_val(&mut out, &mut regions, &get(view, "lacks_predicate"))?;
            out.push_str("</h3>\n  <ul>");
            write_val(&mut out, &mut regions, &lacks)?;
            out.push_str("</ul>\n");
        }
        if !is_not_none(&has) && !is_not_none(&lacks) {
            out.push_str("<p>None yet.</p>");
        }
        out.push_str("</section>\n");
    }
    write_val(&mut out, &mut regions, &get(view, "references"))?;
    out.push('\n');
    write_base_footer(&mut out, &mut regions, root);
    Ok(assemble_page(out, body_start, regions, site_title, drafts, root, nav, mathjax, |o| {
        write_escaped(o, title_text);
    }))
}

#[cfg(test)]
mod tests {
    use super::*;

    /// What [`vouch_safe_html`] says of a block, if anything, is what a scan of it finds.
    #[test]
    fn vouched_blocks_scan_as_noted() {
        let pieces = [
            "text ",
            "a &amp; b &lt; c",
            "{",
            "%",
            "}",
            "{ ",
            "&#123;",
            "&lbrace;",
            "&nbsp;",
            "<br>",
            "<em>x</em>",
            "<em>x",
            "</em>",
            "<code>{{r}}</code>",
            "<code>x</code>",
            "<span class=\"math\">\\(x\\)</span>",
            "<span id=\"one\">x</span>",
            "<span ID=\"one\">x</span>",
            "<span id=\"two\" class=\"a\">x</span>",
            "<a href=\"there.html#p\">x</a>",
            "<a class=\"a\"\n href=\"x.html\">x</a>",
            "<a href=\"a&amp;b.html\">x</a>",
            "<a href=\"#main\">x</a>",
            "<span href=\"nowhere.html\">x</span>",
            "<span src=\"nowhere.png\">x</span>",
            "<img src=\"http://example.org/x.png\">",
            "<p style=\"background:url(http://example.org/x.png)\">x</p>",
            "<style>p {}</style>",
            "<!-- x -->",
            "<nav>x</nav>",
            "<table><caption>x</caption><tr><th id=\"r\">{</th><td><a href=\"y.html\">x</a></td></tr></table>",
            "<tr><td>%</td>",
        ];
        let (mut vouched, mut left) = (0, 0);
        for a in pieces {
            for b in pieces {
                for c in pieces {
                    let html = format!("<div>{a}{b}{c}</div>");
                    let Some(region) = vouch_safe_html(&html, 0, html.len()) else {
                        left += 1;
                        continue;
                    };
                    vouched += 1;
                    let un = |s: &str| s.to_string();
                    let scan = tbe_kernels::htmlscan::scan(&html, true, un, un).expect("it can be scanned");
                    assert!(!scan.unrendered && scan.resources.is_empty() && scan.landmarks.is_empty(), "{html}");
                    let links: Vec<_> = scan.links.iter().map(|(h, _)| h).collect();
                    assert_eq!(region.links.iter().map(|(h, _)| h).collect::<Vec<_>>(), links, "{html}");
                    assert_eq!(region.ids.iter().map(|(id, _)| id).collect::<Vec<_>>(), scan.ids.iter().collect::<Vec<_>>(), "{html}");
                }
            }
        }
        assert!(vouched > 500 && left > 500, "{vouched} {left}");
    }
}
