//! The Lean library's module pages (`lean_module.html`), with the helpers of `Site` that the
//! template calls (`lean_doc`, `lean_code`, `decl_heading`, ...) ported from Python.

use std::borrow::Cow;
use std::collections::{BTreeMap, HashMap};
use std::fmt::Write as _;
use std::path::Path;
use std::sync::Arc;

use minijinja::value::{Enumerator, Object, ObjectRepr, Value};
use rustc_hash::{FxHashMap, FxHashSet};
use serde::Deserialize;
use tbe_kernels::htmlscan::Region;
use tbe_kernels::leanhl::{self, CharTable, Highlighter, Resolver, Target};
use tbe_kernels::leanparse::{ParsedItem, ParsedModule};

use crate::direct::{has_usual_references, vouch_safe_html, write_base_footer};
use crate::engine::{
    can_dedup_dir, ensure_parent_dirs_fds, escape_into, has_math, page_dir, recycle,
    with_active_dedup, with_active_dedup_dir, with_dir_dedup, write_and_scan_in_dir_fd, MathJax,
    NavCache, VouchedNav, Written,
};
use crate::mathtext::{extract_math, py_space, py_strip, restore_math, TexLint};
use crate::{Host, RenderError};

/// The root of the site, in fragments the Python builder renders for the native one, where the
/// page's relative root goes.
pub const ROOT_SENTINEL: char = '\u{1}';

#[derive(Deserialize)]
pub struct DeclData {
    pub kind: String,
    pub name: Option<String>,
    pub anchor: String,
    pub line: i64,
    pub namespace: String,
    pub opens: Vec<String>,
    pub doc: Option<String>,
    pub statement: String,
    pub proof: Option<String>,
    pub label: Option<String>,
    /// for a declaration of the generated content check, its heading (rendered by Python, with
    /// [`ROOT_SENTINEL`] for the root)
    pub heading: Option<String>,
}

#[derive(Deserialize)]
pub struct ItemData {
    pub kind: String,
    pub text: String,
    pub namespace: String,
    pub opens: Vec<String>,
    pub decl: Option<usize>,
}

fn write_uses_noting(
    out: &mut String,
    root: &str,
    uses: &[(Text, String)],
    page_has_math: &mut bool,
    base_start: usize,
    links_out: Option<&mut Vec<(String, u32)>>,
) -> bool {
    let start = out.len();
    let is_clean_attr = |s: &str| {
        !s.is_empty()
            && !s.bytes().any(|b| {
                matches!(b, b'&' | b'<' | b'>' | b'"' | b'\'' | b'\r' | b'\n' | b'{' | b'%')
            })
    };
    let is_clean_plain = |s: &str| !s.bytes().any(|b| matches!(b, b'{' | b'%' | b'\r'));
    let is_clean_html = |s: &str| {
        !s.bytes().any(|b| matches!(b, b'<' | b'>' | b'{' | b'%' | b'\r')) && has_usual_references(s)
    };
    let mut clean = links_out.is_some() && !root.bytes().any(|b| {
        matches!(b, b'&' | b'<' | b'>' | b'"' | b'\'' | b'\r' | b'\n' | b'{' | b'%')
    });
    let mut links_out = links_out;
    out.push_str("<p class=\"decl-uses\">On this site: ");
    for (idx, (label, href)) in uses.iter().enumerate() {
        let a_off = (out.len() - base_start) as u32;
        out.push_str("<a href=\"");
        out.push_str(root);
        escape_into(out, href);
        out.push_str("\">");
        match label {
            Text::Plain(s) => {
                if clean && !is_clean_plain(s) {
                    clean = false;
                }
                escape_into(out, s);
            }
            Text::Html(h) => {
                if clean && !is_clean_html(h) {
                    clean = false;
                }
                out.push_str(h);
            }
        }
        out.push_str("</a>");
        if clean {
            if is_clean_attr(href) {
                let mut full = String::with_capacity(root.len() + href.len());
                full.push_str(root);
                full.push_str(href);
                if crate::engine::dedup_want_href(&full) {
                    if let Some(lo) = links_out.as_deref_mut() {
                        lo.push((full, a_off));
                    }
                }
            } else {
                clean = false;
            }
        }
        if idx + 1 < uses.len() {
            out.push_str("; ");
        }
    }
    out.push_str("</p>");
    if !*page_has_math && has_math(&out[start..]) {
        *page_has_math = true;
    }
    clean
}

fn write_uses(out: &mut String, root: &str, uses: &[(Text, String)], page_has_math: &mut bool) {
    let _ = write_uses_noting(out, root, uses, page_has_math, 0, None);
}

/// Borrowed view over either an owned `DeclData` or a `tbe_kernels::leanparse::ParsedDecl`,
/// letting `render_module_direct` render directly from `Arc<Vec<ParsedModule>>` with zero cloning.
#[derive(Clone, Copy)]
struct DeclRef<'a> {
    kind: &'a str,
    name: Option<&'a str>,
    anchor: &'a str,
    line: i64,
    namespace: &'a str,
    opens: &'a [String],
    doc: Option<&'a str>,
    statement: &'a str,
    proof: Option<&'a str>,
    label: Option<&'a str>,
    heading: Option<&'a str>,
}

impl<'a> DeclRef<'a> {
    fn from_data(d: &'a DeclData) -> Self {
        Self {
            kind: &d.kind,
            name: d.name.as_deref(),
            anchor: &d.anchor,
            line: d.line,
            namespace: &d.namespace,
            opens: &d.opens,
            doc: d.doc.as_deref(),
            statement: &d.statement,
            proof: d.proof.as_deref(),
            label: d.label.as_deref(),
            heading: d.heading.as_deref(),
        }
    }

    fn from_parsed(d: &'a tbe_kernels::leanparse::ParsedDecl, heading: Option<&'a str>) -> Self {
        Self {
            kind: &d.kind,
            name: d.name.as_deref(),
            anchor: &d.anchor,
            line: d.line as i64,
            namespace: &d.namespace,
            opens: &d.opens,
            doc: d.doc.as_deref(),
            statement: &d.statement,
            proof: d.proof.as_deref(),
            label: d.label.as_deref(),
            heading,
        }
    }
}

/// Zero-copy backing for a normal (non-compact, non-certificate) Lean module whose items and
/// declarations already live in `Arc<Vec<ParsedModule>>`.
pub struct NativeModule {
    pub modules: Arc<Vec<ParsedModule>>,
    pub mod_idx: usize,
    pub headings: Vec<(usize, String)>,
}

#[derive(Deserialize)]
pub struct ModuleData {
    pub name: String,
    pub path: String,
    pub page: String,
    pub raw_page: Option<String>,
    pub title: String,
    pub compact: bool,
    pub certificate_mode: bool,
    pub endpoint_names: Vec<String>,
    pub endpoint_anchors: Vec<String>,
    pub imports: Vec<String>,
    /// (left out of the builder's JSON: the binding reads them from the builder's objects)
    #[serde(default)]
    pub items: Vec<ItemData>,
    #[serde(default)]
    pub decls: Vec<DeclData>,
    /// Zero-copy source from `PyLeanLibrary` when `!compact && !certificate_mode`.
    #[serde(skip)]
    pub native: Option<NativeModule>,
}

/// A string as the Python builder holds it: plain text (`s`) or markup (`h`).
#[derive(Deserialize)]
pub enum Text {
    #[serde(rename = "s")]
    Plain(String),
    #[serde(rename = "h")]
    Html(String),
}

impl Text {
    fn value(&self) -> Value {
        match self {
            Text::Plain(s) => Value::from(s.as_str()),
            Text::Html(s) => Value::from_safe_string(s.clone()),
        }
    }
}

#[derive(Deserialize)]
pub struct NavItem {
    pub path: String,
    pub label: Text,
    pub section: String,
    pub count: Option<i64>,
    pub children: Vec<(String, Text)>,
}

#[derive(Deserialize)]
pub struct MathJaxData {
    pub config_script: String,
    pub src: String,
    pub vendored: bool,
    pub sri: String,
}

/// Everything the Lean pages need from the Python builder.
#[derive(Deserialize)]
pub struct LeanSite {
    pub title: String,
    pub source_base_url: Option<String>,
    /// without a source base URL: each module's source path relative to the output
    pub source_rel: HashMap<String, String>,
    pub drafts: bool,
    pub nav_groups: Vec<(String, Vec<NavItem>)>,
    pub mathjax: MathJaxData,
    pub kind_word: HashMap<String, String>,
    pub mathlib_repo: String,
    pub mathlib_commit: Option<String>,
    /// every module's page, by module name (for imports)
    pub module_pages: HashMap<String, String>,
    pub word_kws: Vec<String>,
    pub err_kws: Vec<String>,
    pub ops: Vec<String>,
    /// declaration name -> page and fragment below the root (left out of the builder's JSON,
    /// as the modules' declarations are)
    #[serde(default)]
    pub decls: HashMap<String, String>,
    /// Mathlib declaration name -> URL
    pub mathlib_decls: HashMap<String, String>,
    /// (page, anchor) -> [(label HTML, href below the root)]: `Site.decl_uses`
    #[serde(default)]
    pub uses: Vec<((String, String), Vec<(Text, String)>)>,
    /// module title -> its plain text (`Site.lean_doc_plain`)
    pub title_plain: HashMap<String, String>,
    pub modules: Vec<ModuleData>,
    /// Optional pre-built shared `Highlighter` (reusing `Site._native_highlighter` instead of
    /// cloning all ~150k declarations and recomputing `tails`).
    #[serde(skip)]
    pub shared_highlighter: Option<crate::pages::SharedHighlighter>,
}

fn opt_ref(s: &Option<String>) -> Value {
    match s {
        Some(s) => Value::from(s.as_str()),
        None => Value::from(()),
    }
}

/// The parts of `Site` the Lean pages use.
pub struct Ctx {
    title: String,
    source_base_url: Option<String>,
    drafts: bool,
    nav_groups: Value,
    kind_word: HashMap<String, String>,
    mathlib_repo: String,
    mathlib_commit: Option<String>,
    module_pages: HashMap<String, String>,
    title_plain: HashMap<String, String>,
    highlighter: Arc<Highlighter>,
    pub chars: CharTable,
    lint: TexLint,
    host: Arc<dyn Host>,
}

impl std::fmt::Debug for Ctx {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        f.write_str("Site")
    }
}

impl Ctx {
    fn href(&self, root: &str, t: Target<'_>) -> String {
        match t {
            Target::Local(p) => format!("{root}{p}"),
            Target::Url(u) => u.to_string(),
        }
    }

    /// Write highlighted code directly into `out`; returns `Some(links)` (offsets relative to the
    /// start of the code block) when native highlighting succeeded and `links.plain` is true.
    fn write_lean_code_links(
        &self,
        out: &mut String,
        code: &str,
        root: &str,
        ns: &str,
        opens: &[String],
        self_href: Option<&str>,
    ) -> Result<Option<Vec<(String, u32)>>, RenderError> {
        thread_local! {
            static SESSION: std::cell::RefCell<leanhl::Session> = Default::default();
        }
        let start = out.len();
        let mut links = leanhl::Links {
            at: Vec::new(),
            plain: true,
        };
        let ok = SESSION.with_borrow_mut(|session| {
            with_active_dedup_dir(|d| session.set_dedup_dir(d));
            self.highlighter.highlight_into(
                out,
                session,
                code,
                root,
                ns,
                opens,
                self_href,
                &self.chars,
                Some(&mut links),
            )
        });
        if ok {
            let end = out.len();
            if end > start && links.plain {
                return Ok(Some(links.at));
            }
            return Ok(None);
        }
        let html = self
            .host
            .highlight(code, root, ns, opens, self_href)
            .map_err(RenderError::Host)?;
        out.push_str(&html);
        Ok(None)
    }

    fn decl_heading_ref(&self, out: &mut String, d: DeclRef<'_>, root: &str) {
        if let Some(h) = d.heading {
            if h.contains(ROOT_SENTINEL) {
                out.push_str(&h.replace(ROOT_SENTINEL, root));
            } else {
                out.push_str(h);
            }
            return;
        }
        let kind = d.kind;
        let word = self.kind_word.get(kind).map_or(kind, |w| w.as_str());
        out.push_str("<span class=\"decl-kind\">");
        escape_into(out, word);
        out.push_str("</span>");
        if let Some(name) = d.name {
            let short = if d.namespace.is_empty() {
                name
            } else {
                name.rsplit('.').next().unwrap()
            };
            out.push_str(" <code>");
            escape_into(out, short);
            out.push_str("</code>");
        } else if let Some(label) = d.label.filter(|l| !l.is_empty()) {
            out.push_str(" <span class=\"muted\">");
            let rest: String = label.chars().skip(3).collect();
            escape_into(out, &rest);
            out.push_str("</span>");
        }
    }

    #[allow(clippy::too_many_arguments)]
    fn render_decl_ref(
        &self,
        m: &ModuleData,
        d: DeclRef<'_>,
        root: &str,
        page_uses: Option<&FxHashMap<String, Vec<(Text, String)>>>,
        is_ep: bool,
        first_endpoint: &mut bool,
        page_has_math: &mut bool,
        self_href_buf: &mut String,
        combined_buf: &mut String,
        out: &mut String,
        body_regions: &mut Vec<Region>,
    ) -> Result<(), RenderError> {
        if m.certificate_mode && !is_ep {
            return Ok(());
        }
        if m.certificate_mode && !*first_endpoint {
            out.push_str("<h2 id=\"certificate-endpoints\">");
            out.push_str(if m.compact {
                "Statements referred to on this site"
            } else {
                "Endpoint statements"
            });
            out.push_str("</h2>");
            *first_endpoint = true;
        }
        self_href_buf.clear();
        self_href_buf.push_str(root);
        self_href_buf.push_str(&m.page);
        self_href_buf.push('#');
        leanhl::fragment_into(self_href_buf, d.anchor);

        let full = !m.certificate_mode || m.compact;
        let uses_opt = page_uses.and_then(|u| u.get(d.anchor)).filter(|u| !u.is_empty());
        let is_clean_attr = |s: &str| {
            !s.is_empty()
                && !s.bytes().any(|b| {
                    matches!(b, b'&' | b'<' | b'>' | b'"' | b'\'' | b'\r' | b'\n' | b'{' | b'%')
                })
        };
        let is_clean_text = |s: &str| !s.bytes().any(|b| matches!(b, b'{' | b'%' | b'\r'));
        let mut can_vouch_decl = d.heading.is_none()
            && full
            && is_clean_attr(d.anchor);
        let mut doc_region: Option<Region> = None;
        let sec_start = out.len();
        out.push_str("<section class=\"lean-decl\" id=\"");
        escape_into(out, d.anchor);
        out.push_str("\" aria-labelledby=\"");
        escape_into(out, d.anchor);
        out.push_str("-h\">\n  ");
        let h3_off = (out.len() - sec_start) as u32;
        out.push_str("<h3 id=\"");
        escape_into(out, d.anchor);
        out.push_str("-h\" class=\"decl-head\">");
        let h_start = out.len();
        self.decl_heading_ref(out, d, root);
        if can_vouch_decl && !is_clean_text(&out[h_start..]) {
            can_vouch_decl = false;
        }
        if !*page_has_math && d.heading.is_some() && has_math(&out[h_start..]) {
            *page_has_math = true;
        }
        out.push_str("</h3>\n");
        if let Some(name) = d.name.filter(|n| !n.is_empty()) {
            if !d.namespace.is_empty() {
                out.push_str("<p class=\"decl-fullname\">");
                let fn_start = out.len();
                escape_into(out, name);
                if can_vouch_decl && !is_clean_text(&out[fn_start..]) {
                    can_vouch_decl = false;
                }
                out.push_str("</p>");
            }
        }
        if let Some(doc) = d.doc.filter(|s| !s.is_empty()) {
            let doc_start = out.len();
            out.push_str("<div class=\"prose decl-doc\">");
            let doc_html = self.lean_doc(doc, root, d.namespace, d.opens, false)?;
            if !*page_has_math && has_math(&doc_html) {
                *page_has_math = true;
            }
            out.push_str(&doc_html);
            out.push_str("</div>");
            let doc_end = out.len();
            if can_vouch_decl {
                if let Some(reg) = vouch_safe_html(out, doc_start, doc_end) {
                    doc_region = Some(reg);
                } else {
                    can_vouch_decl = false;
                }
            }
        }
        let has_proof = d.proof.is_some_and(|p| !p.is_empty());
        let inline = full
            && has_proof
            && matches!(d.kind, "def" | "abbrev" | "opaque")
            && memchr::memchr_iter(b'\n', d.proof.unwrap_or("").as_bytes()).take(4).count() <= 3;

        out.push_str("  ");
        let pre_start = out.len();
        out.push_str("<pre class=\"lean lean-statement\"><code>");
        let stmt_start = out.len();
        let stmt_links = if inline {
            combined_buf.clear();
            combined_buf.push_str(d.statement);
            combined_buf.push_str(d.proof.unwrap_or(""));
            self.write_lean_code_links(
                out,
                combined_buf,
                root,
                d.namespace,
                d.opens,
                Some(self_href_buf),
            )?
        } else {
            self.write_lean_code_links(
                out,
                d.statement,
                root,
                d.namespace,
                d.opens,
                Some(self_href_buf),
            )?
        };
        out.push_str("</code></pre>");
        let pre_end = out.len();
        out.push('\n');
        let mut proof_span: Option<(usize, usize, usize, Option<Vec<(String, u32)>>)> = None;
        if !full {
            let raw_page = m.raw_page.as_deref().unwrap_or("");
            let _ = write!(out, "  <p class=\"decl-uses\">Source line {} · <a href=\"{}", d.line, root);
            escape_into(out, raw_page);
            out.push_str("\">Full definition and proof</a></p>\n");
        } else if has_proof && !inline {
            let proof = d.proof.unwrap_or("");
            out.push_str("  ");
            let det_start = out.len();
            out.push_str("<details class=\"lean-proof\"><summary>");
            out.push_str(if matches!(d.kind, "def" | "abbrev" | "opaque") {
                "Definition"
            } else {
                "Proof"
            });
            out.push_str("</summary>\n  <pre class=\"lean\"><code>");
            let p_start = out.len();
            let p_links = self.write_lean_code_links(
                out,
                proof,
                root,
                d.namespace,
                d.opens,
                Some(self_href_buf),
            )?;
            out.push_str("</code></pre>\n  </details>");
            let det_end = out.len();
            proof_span = Some((det_start, p_start, det_end, p_links));
            out.push('\n');
        }
        let mut uses_links: Vec<(String, u32)> = Vec::new();
        if let Some(uses) = uses_opt {
            if can_vouch_decl {
                if !write_uses_noting(out, root, uses, page_has_math, sec_start, Some(&mut uses_links)) {
                    can_vouch_decl = false;
                }
            } else {
                write_uses(out, root, uses, page_has_math);
            }
        }
        out.push_str("</section>");
        let sec_end = out.len();
        out.push('\n');

        let proof_plain = proof_span.as_ref().map_or(true, |(_, _, _, pl)| pl.is_some());
        if can_vouch_decl && stmt_links.is_some() && proof_plain {
            let mut decl_links = Vec::new();
            let mut h3_id = String::with_capacity(d.anchor.len() + 2);
            h3_id.push_str(d.anchor);
            h3_id.push_str("-h");
            let mut decl_ids = vec![(d.anchor.to_owned(), 0), (h3_id, h3_off)];
            if let Some(mut dreg) = doc_region {
                let d_delta = (dreg.start - sec_start) as u32;
                for (h, off) in dreg.links.drain(..) {
                    decl_links.push((h, off + d_delta));
                }
                for (id, off) in dreg.ids.drain(..) {
                    decl_ids.push((id, off + d_delta));
                }
            }
            let stmt_delta = (stmt_start - sec_start) as u32;
            let mut sl = stmt_links.unwrap();
            decl_links.reserve(sl.len());
            for (h, off) in sl.drain(..) {
                decl_links.push((h, off + stmt_delta));
            }
            if let Some((_, p_start, _, Some(mut pl))) = proof_span {
                let p_delta = (p_start - sec_start) as u32;
                decl_links.reserve(pl.len());
                for (h, off) in pl.drain(..) {
                    decl_links.push((h, off + p_delta));
                }
            }
            if !uses_links.is_empty() {
                decl_links.extend(uses_links);
            }
            body_regions.push(Region {
                start: sec_start,
                end: sec_end,
                links: decl_links,
                ids: decl_ids,
                landmarks: Vec::new(),
                resources: Vec::new(),
                whole: true,
            });
        } else {
            if let Some(dreg) = doc_region {
                body_regions.push(dreg);
            }
            if let Some(mut sl) = stmt_links {
                let delta = (stmt_start - pre_start) as u32;
                for (_, off) in &mut sl {
                    *off += delta;
                }
                body_regions.push(Region {
                    start: pre_start,
                    end: pre_end,
                    links: sl,
                    ids: Vec::new(),
                    landmarks: Vec::new(),
                    resources: Vec::new(),
                    whole: true,
                });
            }
            if let Some((det_start, p_start, det_end, Some(mut pl))) = proof_span {
                let delta = (p_start - det_start) as u32;
                for (_, off) in &mut pl {
                    *off += delta;
                }
                body_regions.push(Region {
                    start: det_start,
                    end: det_end,
                    links: pl,
                    ids: Vec::new(),
                    landmarks: Vec::new(),
                    resources: Vec::new(),
                    whole: true,
                });
            }
        }
        Ok(())
    }

    fn render_module_direct(
        &self,
        m: &ModuleData,
        root: &str,
        nav: &crate::engine::VouchedNav,
        mathjax: &MathJax,
        uses_map: &FxHashMap<String, FxHashMap<String, Vec<(Text, String)>>>,
    ) -> Result<(String, usize, Vec<Region>), RenderError> {
        let title_plain = self.title_plain.get(&m.title).ok_or_else(|| {
            RenderError::Site(format!("{}: lean_doc_plain of an unknown title", m.page))
        })?;
        let title_is_plain = !m.title.is_empty()
            && !m.title.starts_with(py_space)
            && !m.title.ends_with(py_space)
            && !m.title.bytes().any(|b| {
                matches!(
                    b,
                    b'$' | b'\\' | b'[' | b']' | b'`' | b'*' | b'_' | b'&' | b'<' | b'>' | b'#'
                        | b'\n' | b'\r' | b'~' | b'^' | b'"' | b'\'' | b'!' | b'@'
                )
            });
        let title_inline_owned;
        let title_inline: &str = if title_is_plain {
            m.title.as_str()
        } else {
            title_inline_owned = self.lean_doc(&m.title, root, "", &[], false)?;
            let h_stripped = py_strip(&title_inline_owned);
            if h_stripped.len() >= 7
                && h_stripped.starts_with("<p>")
                && h_stripped.ends_with("</p>")
            {
                &h_stripped[3..h_stripped.len() - 4]
            } else {
                h_stripped
            }
        };
        let mut page_has_math = nav.has_math || has_math(title_plain) || has_math(title_inline);

        let ep_names: FxHashSet<&str> = m.endpoint_names.iter().map(String::as_str).collect();
        let ep_anchors: FxHashSet<&str> = m.endpoint_anchors.iter().map(String::as_str).collect();
        let is_endpoint = |d: &DeclData| -> bool {
            d.name.as_deref().is_some_and(|n| ep_names.contains(n))
                || ep_anchors.contains(d.anchor.as_str())
        };
        let has_endpoints = m.compact && m.decls.iter().any(&is_endpoint);

        let decl_count = match &m.native {
            Some(nat) => nat.modules[nat.mod_idx]
                .items
                .iter()
                .filter(|it| matches!(it, ParsedItem::Decl(_)))
                .count(),
            None => m.decls.len(),
        };
        let body_start = nav.html.len() + self.title.len() * 2 + 2048;
        let mut out = crate::engine::take_buffer(body_start + 8192 + decl_count * 512);
        // Reserve leading ASCII spaces for zero-copy prefix prepending.
        // Safety: 0x20 is valid single-byte UTF-8.
        unsafe {
            out.as_mut_vec().resize(body_start, b' ');
        }
        let mut body_regions: Vec<Region> = Vec::new();
        let page_uses = uses_map.get(&m.page);

        // lean_module.html main block
        let kind_start = out.len();
        out.push_str("<p class=\"kind\">");
        let kind_a_off = (out.len() - kind_start) as u32;
        out.push_str("<a href=\"");
        out.push_str(root);
        out.push_str("lean/index.html\">Lean library</a> · module <span class=\"lean-modname\">");
        escape_into(&mut out, &m.name);
        out.push_str("</span></p>\n<h1>");
        out.push_str(title_inline);
        out.push_str("</h1>");
        let kind_end = out.len();
        if !root.bytes().any(|b| matches!(b, b'&' | b'<' | b'>' | b'"' | b'\'' | b'\r' | b'\n' | b'{' | b'%'))
            && !m.name.bytes().any(|b| matches!(b, b'{' | b'%' | b'\r'))
            && !title_inline.bytes().any(|b| matches!(b, b'<' | b'>' | b'{' | b'%' | b'\r'))
            && has_usual_references(title_inline)
        {
            let mut kh = String::with_capacity(root.len() + 15);
            kh.push_str(root);
            kh.push_str("lean/index.html");
            let mut klinks = Vec::with_capacity(1);
            if crate::engine::dedup_want_href(&kh) {
                klinks.push((kh, kind_a_off));
            }
            body_regions.push(Region {
                start: kind_start,
                end: kind_end,
                links: klinks,
                ids: Vec::new(),
                landmarks: Vec::new(),
                resources: Vec::new(),
                whole: true,
            });
        }
        out.push('\n');
        if let Some(base) = self.source_base_url.as_deref().filter(|s| !s.is_empty()) {
            let src_start = out.len();
            out.push_str("<p class=\"decl-uses\"><a href=\"");
            escape_into(&mut out, base.trim_end_matches('/'));
            out.push('/');
            escape_into(&mut out, &m.path);
            out.push_str("\">Source file</a></p>");
            if let Some(reg) = vouch_safe_html(&out, src_start, out.len()) {
                body_regions.push(reg);
            }
        }
        if m.compact {
            let raw_page = m.raw_page.as_deref().unwrap_or("");
            let _ = write!(out, "<p class=\"lean-certificate-note\">This generated module has {} declarations", m.decls.len());
            if has_endpoints {
                out.push_str(";\nthe statements this site refers to are shown below");
            }
            out.push_str(". Every declaration is listed in the\nindex");
            if has_endpoints {
                out.push_str(" after them");
            }
            out.push_str("; the complete statements and proofs are in the\n<a href=\"");
            out.push_str(root);
            escape_into(&mut out, raw_page);
            out.push_str("\">Lean source file</a>\n(<a href=\"");
            out.push_str(root);
            escape_into(&mut out, raw_page);
            out.push_str("\" download>download exact source</a>).</p>\n");
        } else if m.certificate_mode {
            let raw_page = m.raw_page.as_deref().unwrap_or("");
            let _ = write!(
                out,
                "<p class=\"lean-certificate-note\">This generated certificate has {} declarations.\n\
                 The endpoint statements are shown below; the complete definitions and proofs are in the\n\
                 <a href=\"{}",
                m.decls.len(),
                root
            );
            escape_into(&mut out, raw_page);
            out.push_str("\">Lean source file</a>\n(<a href=\"");
            out.push_str(root);
            escape_into(&mut out, raw_page);
            out.push_str("\" download>download exact source</a>).</p>\n");
        }

        let mut first_done = false;
        let mut first_endpoint = false;
        let mut self_href_buf = String::with_capacity(128);
        let mut combined_buf = String::new();

        if let Some(nat) = &m.native {
            let pm = &nat.modules[nat.mod_idx];
            let mut decl_idx = 0usize;
            let mut h_pos = 0usize;
            for item in &pm.items {
                match item {
                    ParsedItem::Doc { text, .. } if !first_done => {
                        first_done = true;
                        let doc_start = out.len();
                        out.push_str("<div class=\"prose lean-doc\">");
                        let doc_html = self.lean_doc(text, root, "", &[], true)?;
                        if !page_has_math && has_math(&doc_html) {
                            page_has_math = true;
                        }
                        out.push_str(&doc_html);
                        out.push_str("</div>");
                        if let Some(reg) = vouch_safe_html(&out, doc_start, out.len()) {
                            body_regions.push(reg);
                        }
                        out.push('\n');
                        if !m.imports.is_empty() {
                            self.write_imports(&mut out, &mut body_regions, &m.imports, root);
                        }
                    }
                    ParsedItem::Doc { text, .. } => {
                        let doc_start = out.len();
                        out.push_str("<div class=\"prose lean-doc lean-section\">");
                        let doc_html = self.lean_doc(text, root, "", &[], false)?;
                        if !page_has_math && has_math(&doc_html) {
                            page_has_math = true;
                        }
                        out.push_str(&doc_html);
                        out.push_str("</div>");
                        if let Some(reg) = vouch_safe_html(&out, doc_start, out.len()) {
                            body_regions.push(reg);
                        }
                        out.push('\n');
                    }
                    ParsedItem::Context { text, namespace, opens, .. } => {
                        let ctx_start = out.len();
                        out.push_str("<pre class=\"lean lean-context\"><code>");
                        let code_start = out.len();
                        let clinks = self.write_lean_code_links(&mut out, text, root, namespace, opens, None)?;
                        out.push_str("</code></pre>");
                        let ctx_end = out.len();
                        if let Some(mut links) = clinks {
                            let delta = (code_start - ctx_start) as u32;
                            for (_, off) in &mut links {
                                *off += delta;
                            }
                            body_regions.push(Region {
                                start: ctx_start,
                                end: ctx_end,
                                links,
                                ids: Vec::new(),
                                landmarks: Vec::new(),
                                resources: Vec::new(),
                                whole: true,
                            });
                        }
                        out.push('\n');
                    }
                    ParsedItem::Decl(pd) => {
                        let heading = match nat.headings.get(h_pos) {
                            Some((idx, s)) if *idx == decl_idx => {
                                h_pos += 1;
                                Some(s.as_str())
                            }
                            _ => None,
                        };
                        decl_idx += 1;
                        let dref = DeclRef::from_parsed(pd, heading);
                        self.render_decl_ref(
                            m,
                            dref,
                            root,
                            page_uses,
                            false,
                            &mut first_endpoint,
                            &mut page_has_math,
                            &mut self_href_buf,
                            &mut combined_buf,
                            &mut out,
                            &mut body_regions,
                        )?;
                    }
                }
            }
        } else {
            for item in &m.items {
                if item.kind == "doc" && !first_done {
                    first_done = true;
                    let doc_start = out.len();
                    out.push_str("<div class=\"prose lean-doc\">");
                    let doc_html = self.lean_doc(&item.text, root, "", &[], true)?;
                    if !page_has_math && has_math(&doc_html) {
                        page_has_math = true;
                    }
                    out.push_str(&doc_html);
                    out.push_str("</div>");
                    if let Some(reg) = vouch_safe_html(&out, doc_start, out.len()) {
                        body_regions.push(reg);
                    }
                    out.push('\n');
                    if !m.imports.is_empty() {
                        self.write_imports(&mut out, &mut body_regions, &m.imports, root);
                    }
                } else if item.kind == "doc" {
                    let doc_start = out.len();
                    out.push_str("<div class=\"prose lean-doc lean-section\">");
                    let doc_html = self.lean_doc(&item.text, root, &item.namespace, &item.opens, false)?;
                    if !page_has_math && has_math(&doc_html) {
                        page_has_math = true;
                    }
                    out.push_str(&doc_html);
                    out.push_str("</div>");
                    if let Some(reg) = vouch_safe_html(&out, doc_start, out.len()) {
                        body_regions.push(reg);
                    }
                    out.push('\n');
                } else if item.kind == "context" && !m.certificate_mode {
                    let ctx_start = out.len();
                    out.push_str("<pre class=\"lean lean-context\"><code>");
                    let code_start = out.len();
                    let clinks = self.write_lean_code_links(&mut out, &item.text, root, &item.namespace, &item.opens, None)?;
                    out.push_str("</code></pre>");
                    let ctx_end = out.len();
                    if let Some(mut links) = clinks {
                        let delta = (code_start - ctx_start) as u32;
                        for (_, off) in &mut links {
                            *off += delta;
                        }
                        body_regions.push(Region {
                            start: ctx_start,
                            end: ctx_end,
                            links,
                            ids: Vec::new(),
                            landmarks: Vec::new(),
                            resources: Vec::new(),
                            whole: true,
                        });
                    }
                    out.push('\n');
                } else if item.kind == "decl" {
                    let Some(di) = item.decl else { continue };
                    let d = &m.decls[di];
                    self.render_decl_ref(
                        m,
                        DeclRef::from_data(d),
                        root,
                        page_uses,
                        is_endpoint(d),
                        &mut first_endpoint,
                        &mut page_has_math,
                        &mut self_href_buf,
                        &mut combined_buf,
                        &mut out,
                        &mut body_regions,
                    )?;
                }
            }
        }

        if m.certificate_mode {
            let raw_page = m.raw_page.as_deref().unwrap_or("");
            out.push_str("<h2 id=\"declaration-index\">All declarations</h2>\n<p>Names and line numbers refer to the <a href=\"");
            out.push_str(root);
            escape_into(&mut out, raw_page);
            out.push_str("\">complete source file</a>.</p>\n<div class=\"table-scroll\" role=\"region\" aria-label=\"Declaration index\" tabindex=\"0\">\n<table class=\"lean lean-declaration-index\">\n<thead><tr><th scope=\"col\">Declaration</th><th scope=\"col\">Kind</th><th scope=\"col\">Source line</th></tr></thead>\n<tbody>\n");
            let tbody_start = out.len();
            let mut tbl_links: Vec<(String, u32)> = Vec::new();
            let mut tbl_ids: Vec<(String, u32)> = Vec::new();
            let mut tbl_clean = true;
            let is_clean = |s: &str| {
                !s.bytes()
                    .any(|b| matches!(b, b'&' | b'<' | b'>' | b'"' | b'\r' | b'\n' | b'{' | b'%'))
            };
            for d in &m.decls {
                let shown = is_endpoint(d);
                let tr_off = (out.len() - tbody_start) as u32;
                out.push_str("<tr");
                if !shown {
                    out.push_str(" id=\"");
                    escape_into(&mut out, &d.anchor);
                    out.push('"');
                    if tbl_clean {
                        if is_clean(&d.anchor) {
                            tbl_ids.push((d.anchor.clone(), tr_off));
                        } else {
                            tbl_clean = false;
                        }
                    }
                }
                out.push_str("><th scope=\"row\">");
                if shown {
                    let a_off = (out.len() - tbody_start) as u32;
                    let frag = leanhl::fragment(&d.anchor);
                    out.push_str("<a href=\"#");
                    escape_into(&mut out, &frag);
                    out.push_str("\">");
                    if tbl_clean {
                        if is_clean(&frag) {
                            let mut h = String::with_capacity(frag.len() + 1);
                            h.push('#');
                            h.push_str(&frag);
                            tbl_links.push((h, a_off));
                        } else {
                            tbl_clean = false;
                        }
                    }
                }
                out.push_str("<code>");
                let disp = d
                    .name
                    .as_deref()
                    .filter(|s| !s.is_empty())
                    .or_else(|| d.label.as_deref().filter(|s| !s.is_empty()))
                    .unwrap_or(&d.anchor);
                escape_into(&mut out, disp);
                if tbl_clean && !is_clean(disp) {
                    tbl_clean = false;
                }
                out.push_str("</code>");
                if shown {
                    out.push_str("</a>");
                }
                out.push_str("</th><td>");
                escape_into(&mut out, &d.kind);
                if tbl_clean && !is_clean(&d.kind) {
                    tbl_clean = false;
                }
                let _ = write!(out, "</td><td>{}</td></tr>\n", d.line);
            }
            let tbody_end = out.len().saturating_sub(1); // ends at `>` before trailing `\n`
            if tbl_clean && tbody_end > tbody_start {
                body_regions.push(Region {
                    start: tbody_start,
                    end: tbody_end,
                    links: tbl_links,
                    ids: tbl_ids,
                    landmarks: Vec::new(),
                    resources: Vec::new(),
                    whole: true,
                });
            }
            out.push_str("</tbody>\n</table>\n</div>\n");
        }
        if let Some(uses) = page_uses.and_then(|u| u.get("")).filter(|u| !u.is_empty()) {
            write_uses(&mut out, root, uses, &mut page_has_math);
        }

        // base.html footer (vouched)
        write_base_footer(&mut out, &mut body_regions, root);

        // Prepend <head>, header, and nav into the reserved leading bytes of `out` (zero-copy!).
        let (mj_head, mj_note) = mathjax.head_and_note(root, page_has_math);
        let root_clean = !root
            .bytes()
            .any(|b| matches!(b, b'&' | b'<' | b'>' | b'"' | b'\r' | b'\n' | b'{' | b'%'));
        thread_local! {
            static LEAN_PREFIX_BUF: std::cell::RefCell<String> =
                std::cell::RefCell::new(String::with_capacity(4096));
        }
        let (buf, start, regions) = LEAN_PREFIX_BUF.with_borrow_mut(|prefix| {
            prefix.clear();
            let mut regions = Vec::with_capacity(body_regions.len() + 4);
            prefix.push_str("<!DOCTYPE html>\n<html lang=\"en\">\n");
            let head_start = prefix.len();
            prefix.push_str("<head>\n<meta charset=\"utf-8\">\n");
            prefix.push_str("<meta name=\"viewport\" content=\"width=device-width, initial-scale=1\">\n");
            prefix.push_str("<meta name=\"color-scheme\" content=\"light dark\">\n<title>");
            let title_start_h = prefix.len();
            escape_into(prefix, title_plain);
            prefix.push_str(" (Lean) · ");
            escape_into(prefix, &self.title);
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
            let title_bytes = &prefix.as_bytes()[title_start_h..title_end_h];
            let mut title_ok = !title_bytes.iter().any(|&b| matches!(b, b'<' | b'{' | b'%' | b'\r'))
                && !self.title.ends_with('{')
                && !self.title.ends_with('%');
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
            let mj_clean = if !page_has_math {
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
                let mut head_links = Vec::with_capacity(if page_has_math { 3 } else { 2 });
                let mut head_res = Vec::with_capacity(if page_has_math { 5 } else { 3 });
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
                if page_has_math {
                    let cfg_off = mj_off + 8;
                    let mj_src_off = cfg_off + mathjax.config_script.len() as u32 + 10;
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
            prefix.push_str("\n<body class=\"tex-ignore\">\n<a class=\"skip\" href=\"#main\">Skip to content</a>\n");
            let hdr_start = prefix.len();
            prefix.push_str("<header class=\"site-header\">\n  ");
            let brand_off = (prefix.len() - hdr_start) as u32;
            prefix.push_str("<a class=\"brand\" href=\"");
            prefix.push_str(root);
            prefix.push_str("index.html\">");
            let title_start = prefix.len();
            escape_into(prefix, &self.title);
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
            if self.drafts {
                prefix.push_str("<div class=\"drafts-banner\" role=\"alert\"><strong>Draft build.</strong> This build contains results not yet verified in Lean, labelled “not yet formalised”. It is for review only and must not be published.</div>\n");
            }
            prefix.push_str("<div class=\"layout\">\n");
            with_active_dedup(|dedup| nav.write_into_dedup(prefix, &mut regions, dedup));
            prefix.push_str("<div class=\"page\">\n<main id=\"main\" tabindex=\"-1\">\n");
            prefix.push_str(mj_note);
            prefix.push('\n');

            let prefix_len = prefix.len();
            if prefix_len <= body_start {
                let start = body_start - prefix_len;
                // Safety: `prefix` is valid UTF-8 and `[0..body_start]` consists of ASCII spaces.
                unsafe {
                    out.as_mut_vec()[start..body_start].copy_from_slice(prefix.as_bytes());
                }
                for r in &mut body_regions {
                    r.start -= start;
                    r.end -= start;
                }
                regions.extend(body_regions);
                (out, start, regions)
            } else {
                let body_len = out.len() - body_start;
                let mut full = crate::engine::take_buffer(prefix_len + body_len);
                full.push_str(prefix);
                full.push_str(&out[body_start..]);
                for r in &mut body_regions {
                    r.start = r.start - body_start + prefix_len;
                    r.end = r.end - body_start + prefix_len;
                }
                regions.extend(body_regions);
                recycle(out);
                (full, 0, regions)
            }
        });

        Ok((buf, start, regions))
    }

    /// `Site.lean_doc`; `None` where the native port leaves the docstring to Python.
    fn lean_doc_native(
        &self,
        text: &str,
        root: &str,
        ns: &str,
        opens: &[String],
        top: bool,
    ) -> Result<Option<String>, RenderError> {
        if memchr::memmem::find(text.as_bytes(), b"@@TBXMATH").is_some() {
            return Ok(None);
        }
        // [text][bibkey] -> text
        let text_cow = match strip_bibkeys(text) {
            Some(t) => t,
            None => return Ok(None),
        };
        let text_ref: &str = if top {
            match strip_title(&text_cow) {
                Some(t) => t,
                None => return Ok(None),
            }
        } else {
            &text_cow
        };
        let has_dollar = memchr::memchr(b'$', text_ref.as_bytes()).is_some();
        let mut html = if !has_dollar {
            match tbe_kernels::md::convert(text_ref, 0) {
                Some(h) => h,
                None => self.host.markdown(text_ref).map_err(RenderError::Host)?,
            }
        } else {
            let place = format!(
                "Lean docstring ({})",
                if ns.is_empty() { "root" } else { ns }
            );
            let (stripped, spans) = extract_math(text_ref, &place)?;
            let h = match tbe_kernels::md::convert(&stripped, 0) {
                Some(h) => h,
                None => self.host.markdown(&stripped).map_err(RenderError::Host)?,
            };
            restore_math(&h, &spans, &place, &self.lint, &*self.host)?
        };
        // (a docstring with no heading has none to move down)
        if memchr::memmem::find(html.as_bytes(), b"<h").is_some() {
            html = html.replace("<h1>", "<h2>").replace("</h1>", "</h2>");
            if !top {
                for n in 4..=6 {
                    html = html
                        .replace(&format!("<h{n}>"), "<h3>")
                        .replace(&format!("</h{n}>"), "</h3>");
                }
            }
        }
        // identifiers in code: `<code>([^<]*)</code>` -> a link where one resolves
        let scope_opens = opens;
        let mut scope_opt: Option<leanhl::Scope> = None;
        let mut lookup_buf = String::new();
        let mut out = String::with_capacity(html.len() + 64);
        let mut i = 0;
        let code_tag = memchr::memmem::Finder::new("<code>");
        while let Some(k) = code_tag.find(&html.as_bytes()[i..]) {
            let at = i + k;
            let inner_start = at + 6;
            let rest = &html[inner_start..];
            let lt = memchr::memchr(b'<', rest.as_bytes());
            match lt {
                Some(l) if rest[l..].starts_with("</code>") => {
                    let inner = &rest[..l];
                    let ident = match unescape_code(inner) {
                        Some(s) => s,
                        None => return Ok(None),
                    };
                    let linkable = !ident.is_empty()
                        && !ident.chars().any(|c| py_space(c) || "()[]{}:,".contains(c));
                    let target = if linkable {
                        let scope = scope_opt.get_or_insert_with(|| leanhl::Scope::new(ns, scope_opens));
                        self.highlighter.lookup_in_scope(scope, &ident, &mut lookup_buf)
                    } else {
                        None
                    };
                    out.push_str(&html[i..at]);
                    match target {
                        Some(t) => {
                            out.push_str("<a href=\"");
                            escape_into(&mut out, &self.href(root, t));
                            out.push_str("\"><code>");
                            out.push_str(inner);
                            out.push_str("</code></a>");
                        }
                        None => {
                            out.push_str("<code>");
                            out.push_str(inner);
                            out.push_str("</code>");
                        }
                    }
                    i = inner_start + l + 7;
                }
                _ => {
                    out.push_str(&html[i..inner_start]);
                    i = inner_start;
                }
            }
        }
        out.push_str(&html[i..]);
        Ok(Some(out))
    }

    fn lean_doc(
        &self,
        text: &str,
        root: &str,
        ns: &str,
        opens: &[String],
        top: bool,
    ) -> Result<String, RenderError> {
        match self.lean_doc_native(text, root, ns, opens, top)? {
            Some(s) => Ok(s),
            None => self
                .host
                .lean_doc(text, root, ns, opens, top)
                .map_err(RenderError::Host),
        }
    }

    fn write_imports(&self, out: &mut String, regions: &mut Vec<Region>, imports: &[String], root: &str) {
        let start = out.len();
        out.push_str("<details class=\"lean-imports\"><summary>Imports</summary>\n<ul>");
        let mut links: Vec<(String, u32)> = Vec::new();
        let mut clean = true;
        let is_clean_attr = |s: &str| {
            !s.bytes().any(|b| matches!(b, b'&' | b'<' | b'>' | b'"' | b'\'' | b'\r' | b'\n' | b'{' | b'%'))
        };
        let is_clean_text = |s: &str| {
            !s.bytes().any(|b| matches!(b, b'&' | b'<' | b'>' | b'"' | b'\'' | b'\r' | b'{' | b'%'))
        };
        for imp in imports {
            out.push_str("<li>");
            let href = match self.module_pages.get(imp.as_str()) {
                Some(p) => Some(format!("{root}{p}")),
                None => match &self.mathlib_commit {
                    Some(c) if !c.is_empty() && imp.starts_with("Mathlib") => Some(format!(
                        "{}/blob/{c}/{}.lean",
                        self.mathlib_repo,
                        imp.replace('.', "/")
                    )),
                    _ => None,
                },
            };
            match href {
                Some(h) => {
                    let a_off = (out.len() - start) as u32;
                    out.push_str("<a href=\"");
                    escape_into(out, &h);
                    out.push_str("\">");
                    escape_into(out, imp);
                    out.push_str("</a>");
                    if clean {
                        if is_clean_attr(&h) && is_clean_text(imp) {
                            if crate::engine::dedup_want_href(&h) {
                                links.push((h, a_off));
                            }
                        } else {
                            clean = false;
                        }
                    }
                }
                None => {
                    escape_into(out, imp);
                    if clean && !is_clean_text(imp) {
                        clean = false;
                    }
                }
            }
            out.push_str("</li>");
        }
        out.push_str("</ul>\n</details>");
        let end = out.len();
        out.push('\n');
        if clean {
            regions.push(Region {
                start,
                end,
                links,
                ids: Vec::new(),
                landmarks: Vec::new(),
                resources: Vec::new(),
                whole: true,
            });
        }
    }
}

/// `html.unescape` of the inside of a code span that Markdown produced (only `&amp;`, `&lt;`,
/// `&gt;` and quotes); `None` for anything else.
fn unescape_code(s: &str) -> Option<String> {
    if !s.contains('&') {
        return Some(s.to_string());
    }
    let mut out = String::with_capacity(s.len());
    let mut rest = s;
    while let Some(k) = rest.find('&') {
        out.push_str(&rest[..k]);
        let r = &rest[k..];
        let (c, n) = [
            ("&amp;", '&'),
            ("&lt;", '<'),
            ("&gt;", '>'),
            ("&quot;", '"'),
            ("&#34;", '"'),
            ("&#39;", '\''),
        ]
        .iter()
        .find(|(e, _)| r.starts_with(e))
        .map(|(e, c)| (*c, e.len()))?;
        out.push(c);
        rest = &r[n..];
    }
    out.push_str(rest);
    Some(out)
}

/// `re.sub(r"\[([^\]\[]+)\]\[[\w-]+\]", r"\1", text)`, or `None` where a key holds a character
/// outside ASCII (whose `\w` this port does not decide).
fn strip_bibkeys(text: &str) -> Option<Cow<'_, str>> {
    if memchr::memmem::find(text.as_bytes(), b"][").is_none() {
        return Some(Cow::Borrowed(text));
    }
    let b = text.as_bytes();
    let mut out = String::with_capacity(text.len());
    let mut i = 0;
    let mut copied = 0;
    while i < b.len() {
        if b[i] == b'[' {
            let s = i + 1;
            let mut j = s;
            while j < b.len() && b[j] != b'[' && b[j] != b']' {
                j += 1;
            }
            if j > s && j + 1 < b.len() && b[j] == b']' && b[j + 1] == b'[' {
                let ks = j + 2;
                let mut k = ks;
                while k < b.len() && (b[k].is_ascii_alphanumeric() || b[k] == b'_' || b[k] == b'-')
                {
                    k += 1;
                }
                if k < b.len() && b[k] >= 0x80 {
                    return None;
                }
                if k > ks && k < b.len() && b[k] == b']' {
                    out.push_str(&text[copied..i]);
                    out.push_str(&text[s..j]);
                    i = k + 1;
                    copied = i;
                    continue;
                }
            }
        }
        i += 1;
    }
    if copied == 0 {
        return Some(Cow::Borrowed(text));
    }
    out.push_str(&text[copied..]);
    Some(Cow::Owned(out))
}

/// `re.sub(r"^\s*#\s+.+\n?", "", text, count=1)`, or `None` for a case this port leaves to
/// Python (white space after the `#` running to the end).
fn strip_title(text: &str) -> Option<&str> {
    let lead = text.len() - text.trim_start_matches(py_space).len();
    let rest = &text[lead..];
    let Some(after_hash) = rest.strip_prefix('#') else {
        return Some(text);
    };
    let ws = after_hash.len() - after_hash.trim_start_matches(py_space).len();
    if ws == 0 {
        return Some(text);
    }
    let line = &after_hash[ws..];
    if line.is_empty() {
        return None;
    }
    // `.+` runs to the end of the line; then an optional newline
    let end = line.find('\n').map(|k| k + 1).unwrap_or(line.len());
    Some(&line[end..])
}

#[derive(Debug)]
struct SiteObj(Arc<Ctx>);

impl Object for SiteObj {
    fn get_value_by_str(self: &Arc<Self>, key: &str) -> Option<Value> {
        let c = &self.0;
        Some(match key {
            "config" => {
                let mut m = BTreeMap::new();
                m.insert("title".to_string(), Value::from(c.title.as_str()));
                m.insert("source_base_url".to_string(), opt_ref(&c.source_base_url));
                Value::from(m)
            }
            "drafts" => Value::from(c.drafts),
            "nav_groups" => c.nav_groups.clone(),
            _ => return None,
        })
    }

    fn enumerate(self: &Arc<Self>) -> Enumerator {
        Enumerator::NonEnumerable
    }

    fn repr(self: &Arc<Self>) -> ObjectRepr {
        ObjectRepr::Plain
    }
}

/// Every character outside ASCII in the code and docstrings of the modules (for the host to
/// classify before rendering starts).
pub fn non_ascii_chars(site: &LeanSite) -> Vec<char> {
    let scan_module = |m: &ModuleData, seen: &mut FxHashSet<char>| {
        let mut scan = |t: &str| {
            if !t.is_ascii() {
                for c in t.chars() {
                    if !c.is_ascii() {
                        seen.insert(c);
                    }
                }
            }
        };
        if let Some(nat) = &m.native {
            for it in &nat.modules[nat.mod_idx].items {
                match it {
                    ParsedItem::Doc { text, .. } | ParsedItem::Context { text, .. } => scan(text),
                    ParsedItem::Decl(d) => {
                        scan(&d.statement);
                        if let Some(p) = d.proof.as_deref() {
                            scan(p);
                        }
                    }
                }
            }
        } else {
            for i in &m.items {
                scan(&i.text);
            }
            for d in &m.decls {
                scan(&d.statement);
                if let Some(p) = d.proof.as_deref() {
                    scan(p);
                }
            }
        }
    };
    let n = site.modules.len();
    let threads = tbe_kernels::par::thread_count(n, 4, 64);
    let mut seen: FxHashSet<char> = FxHashSet::default();
    if threads <= 1 {
        for m in &site.modules {
            scan_module(m, &mut seen);
        }
    } else {
        let chunk = n.div_ceil(threads);
        let sets: Vec<FxHashSet<char>> = std::thread::scope(|scope| {
            let handles: Vec<_> = site
                .modules
                .chunks(chunk)
                .map(|slice| {
                    scope.spawn(move || {
                        let mut local = FxHashSet::default();
                        for m in slice {
                            scan_module(m, &mut local);
                        }
                        local
                    })
                })
                .collect();
            handles
                .into_iter()
                .map(|h| h.join().expect("non_ascii_chars worker does not panic"))
                .collect()
        });
        for s in sets {
            seen.extend(s);
        }
    }
    let mut v: Vec<char> = seen.into_iter().collect();
    v.sort();
    v
}

/// Render, write (below `out`) and scan every module page. `check_scan`: each page is scanned
/// both as its renderer noted it and whole, and it is an error for the two to differ.
pub fn render(
    site: LeanSite,
    templates: &Path,
    out: &Path,
    resources: bool,
    chars: CharTable,
    host: Arc<dyn Host>,
    check_scan: bool,
) -> Result<Vec<Written>, RenderError> {
    render_with_compact(site, templates, out, resources, chars, host, check_scan, 0)
}

#[allow(clippy::too_many_arguments)]
pub fn render_with_compact(
    site: LeanSite,
    templates: &Path,
    out: &Path,
    resources: bool,
    chars: CharTable,
    host: Arc<dyn Host>,
    check_scan: bool,
    compact_links: u8,
) -> Result<Vec<Written>, RenderError> {
    render_with_opts(site, templates, out, resources, chars, host, check_scan, compact_links, 0)
}

#[allow(clippy::too_many_arguments)]
pub fn render_with_opts(
    site: LeanSite,
    templates: &Path,
    out: &Path,
    resources: bool,
    chars: CharTable,
    host: Arc<dyn Host>,
    check_scan: bool,
    compact_links: u8,
    max_threads: usize,
) -> Result<Vec<Written>, RenderError> {
    let highlighter = match site.shared_highlighter {
        Some((hl, _)) => hl,
        None => {
            let resolver = Resolver {
                decls: site.decls.into_iter().collect(),
                mathlib: site.mathlib_decls.into_iter().collect(),
            };
            Arc::new(Highlighter::new(site.word_kws, site.err_kws, site.ops, resolver))
        }
    };
    let nav_cache = NavCache::from_items(site.nav_groups.iter().flat_map(|(_, items)| {
        items.iter().map(|x| {
            let children: Vec<&str> = x.children.iter().map(|(h, _)| h.as_str()).collect();
            (x.path.as_str(), x.section.as_str(), !children.is_empty(), children)
        })
    }));
    let nav_groups = Value::from(
        site.nav_groups
            .iter()
            .map(|(heading, items)| {
                let xs: Vec<Value> = items
                    .iter()
                    .map(|x| {
                        let mut m = BTreeMap::new();
                        m.insert("path".to_string(), Value::from(x.path.as_str()));
                        m.insert("label".to_string(), x.label.value());
                        m.insert("section".to_string(), Value::from(x.section.as_str()));
                        m.insert(
                            "count".to_string(),
                            x.count.map(Value::from).unwrap_or(Value::from(())),
                        );
                        m.insert(
                            "children".to_string(),
                            Value::from(
                                x.children
                                    .iter()
                                    .map(|(h, n)| {
                                        Value::from(vec![Value::from(h.as_str()), n.value()])
                                    })
                                    .collect::<Vec<_>>(),
                            ),
                        );
                        Value::from(m)
                    })
                    .collect();
                Value::from(vec![Value::from(heading.as_str()), Value::from(xs)])
            })
            .collect::<Vec<_>>(),
    );
    let mut uses_map: FxHashMap<String, FxHashMap<String, Vec<(Text, String)>>> = FxHashMap::default();
    for ((page, anchor), list) in site.uses {
        uses_map.entry(page).or_default().insert(anchor, list);
    }
    let mathjax = MathJax {
        config_script: site.mathjax.config_script,
        src: site.mathjax.src,
        vendored: site.mathjax.vendored,
        sri: site.mathjax.sri,
    };
    let ctx = Arc::new(Ctx {
        title: site.title,
        source_base_url: site.source_base_url,
        drafts: site.drafts,
        nav_groups,
        kind_word: site.kind_word,
        mathlib_repo: site.mathlib_repo,
        mathlib_commit: site.mathlib_commit,
        module_pages: site.module_pages,
        title_plain: site.title_plain,
        highlighter,
        chars,
        lint: TexLint::default(),
        host,
    });
    let env = crate::engine::environment_arc(templates.to_path_buf());
    let site_value = Value::from_object(SiteObj(ctx.clone()));
    let dir_fds = ensure_parent_dirs_fds(out, site.modules.iter().map(|m| m.page.as_str()))?;
    // Pre-render the shared Lean nav for every `lean/...` depth seen so threads do zero NavCache locking.
    let mut lean_nav_by_depth: [Option<(String, Arc<VouchedNav>)>; 8] = Default::default();
    for m in &site.modules {
        if m.page.starts_with("lean/") {
            let depth = m.page.bytes().filter(|&b| b == b'/').count();
            if depth < lean_nav_by_depth.len() && lean_nav_by_depth[depth].is_none() {
                let root = "../".repeat(depth);
                let (nav, _) = nav_cache.get_or_render_arc(&env, &site_value, &root, &m.page)?;
                lean_nav_by_depth[depth] = Some((root, nav));
            }
        }
    }
    let lean_nav_ref = &lean_nav_by_depth;
    let total = site.modules.len();
    let max_t = if max_threads == 0 { 8 } else { max_threads };
    let threads = tbe_kernels::par::thread_count(total, max_t, 2);
    let render_one = |m: ModuleData| -> Result<Written, RenderError> {
        let page = &m.page;
        let dedup_dir = can_dedup_dir(page, compact_links, check_scan).then(|| page_dir(page));
        with_dir_dedup(dedup_dir, || {
            let depth = page.bytes().filter(|&b| b == b'/').count();
            let (root_owned, nav_owned);
            let (root, nav): (&str, &VouchedNav) = if page.starts_with("lean/")
                && depth < lean_nav_ref.len()
            {
                if let Some((ref r, ref n)) = lean_nav_ref[depth] {
                    (r.as_str(), n.as_ref())
                } else {
                    root_owned = "../".repeat(depth);
                    nav_owned = nav_cache.get_or_render_arc(&env, &site_value, &root_owned, page)?.0;
                    (root_owned.as_str(), nav_owned.as_ref())
                }
            } else {
                root_owned = "../".repeat(depth);
                nav_owned = nav_cache.get_or_render_arc(&env, &site_value, &root_owned, page)?.0;
                (root_owned.as_str(), nav_owned.as_ref())
            };
            let (html, start, mut regions) =
                ctx.render_module_direct(&m, root, nav, &mathjax, &uses_map)?;
            let written = write_and_scan_in_dir_fd(
                &dir_fds,
                out,
                page,
                &html[start..],
                resources,
                &*ctx.host,
                &mut regions,
                check_scan,
            );
            recycle(html);
            written
        })
    };
    if threads <= 1 {
        return site.modules.into_iter().map(render_one).collect();
    }
    // Schedule heaviest Lean modules first with chunk=1 so large modules never stall the tail.
    let mut order: Vec<usize> = (0..total).collect();
    order.sort_unstable_by_key(|&i| {
        let m = &site.modules[i];
        let weight = if let Some(nat) = &m.native {
            let mut total_w = 0usize;
            for it in &nat.modules[nat.mod_idx].items {
                match it {
                    ParsedItem::Doc { text, .. } | ParsedItem::Context { text, .. } => {
                        total_w += text.len();
                    }
                    ParsedItem::Decl(d) => {
                        total_w += d.statement.len() + d.proof.as_deref().map_or(0, str::len) + 64;
                    }
                }
            }
            total_w
        } else {
            let item_bytes: usize = m.items.iter().map(|it| it.text.len()).sum();
            let decl_bytes: usize = m
                .decls
                .iter()
                .map(|d| d.statement.len() + d.proof.as_deref().map_or(0, str::len))
                .sum();
            item_bytes + decl_bytes + m.decls.len() * 64
        };
        std::cmp::Reverse(weight)
    });
    let wrapped: Vec<std::sync::Mutex<Option<ModuleData>>> = site
        .modules
        .into_iter()
        .map(|m| std::sync::Mutex::new(Some(m)))
        .collect();
    let wrapped_ref = &wrapped;
    let order_ref = &order;
    let next = std::sync::atomic::AtomicUsize::new(0);
    let error: std::sync::Mutex<Option<RenderError>> = std::sync::Mutex::new(None);
    let parts: Vec<Vec<(usize, Written)>> = std::thread::scope(|s| {
        let handles: Vec<_> = (0..threads)
            .map(|_| {
                s.spawn(|| {
                    let mut local = Vec::new();
                    loop {
                        if error.lock().unwrap().is_some() {
                            return local;
                        }
                        let cur = next.load(std::sync::atomic::Ordering::Relaxed);
                        let chunk = if cur < 64 { 1usize } else { 8usize };
                        let start = next.fetch_add(chunk, std::sync::atomic::Ordering::Relaxed);
                        if start >= total {
                            return local;
                        }
                        let end = (start + chunk).min(total);
                        for pos in start..end {
                            if error.lock().unwrap().is_some() {
                                return local;
                            }
                            let idx = order_ref[pos];
                            let m = wrapped_ref[idx].lock().unwrap().take().unwrap();
                            match render_one(m) {
                                Ok(w) => local.push((idx, w)),
                                Err(e) => {
                                    error.lock().unwrap().get_or_insert(e);
                                    return local;
                                }
                            }
                        }
                    }
                })
            })
            .collect();
        handles
            .into_iter()
            .map(|h| h.join().expect("lean worker does not panic"))
            .collect()
    });
    if let Some(e) = error.into_inner().unwrap() {
        return Err(e);
    }
    let mut slots: Vec<Option<Written>> = (0..total).map(|_| None).collect();
    for part in parts {
        for (idx, w) in part {
            slots[idx] = Some(w);
        }
    }
    Ok(slots.into_iter().map(Option::unwrap).collect())
}
