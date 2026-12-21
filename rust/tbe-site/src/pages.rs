//! Pages rendered from data alone: the Python builder gives, for each page, the template and a
//! JSON context holding everything the template reads (a *view* of the page: plain values, with
//! markup marked as such), and the pages are rendered here in parallel, written and scanned.
//!
//! A template rendered this way calls nothing of the builder: it reads its view, `root`,
//! `page_path` and the few parts of `site` every page shows (`site.config.title`, `site.drafts`,
//! `site.nav_groups`), and uses the filters defined here.

use std::collections::BTreeMap;
use std::path::Path;
use std::sync::{Arc, Mutex};

use minijinja::value::Value;
use minijinja::{Error, ErrorKind};
use serde::Deserialize;

use crate::engine::{ensure_parent_dirs, write_and_scan_in_dir, MathJax, NavCache, Written};
use crate::mathtext::TexLint;
use crate::notation::{notation_html, Tables};
use crate::{Host, RenderError};

/// The key of a one-entry object that stands for markup (a `Markup` of the builder).
pub const HTML_KEY: &str = "\u{1}h";
/// The key of a one-entry object that stands for markup made of the view strings with the
/// given numbers (`Renderer::add_strings`) and of the strings given as themselves, joined: the
/// long lists of a page.
pub const PIECES_KEY: &str = "\u{1}c";

#[derive(Deserialize)]
pub struct MathJaxData {
    pub config_script: String,
    pub src: String,
    pub vendored: bool,
    pub sri: String,
}

pub struct Page {
    pub path: String,
    pub template: String,
    /// the template's variables
    pub context: BTreeMap<String, Value>,
}

/// What every page shares (`native.view_renderer`).
#[derive(Deserialize)]
pub struct Head {
    /// the parts of `site` the templates read
    pub site: serde_json::Value,
    pub mathjax: MathJaxData,
    pub notation: Tables,
}

/// Pages to render, and Python's classification (`notation::Tables::chars`) of the characters
/// beyond ASCII in them.
pub struct Batch {
    pub chars: rustc_hash::FxHashMap<char, u8>,
    pub pages: Vec<Page>,
}

/// The view strings of a build (`Renderer::add_strings`), which its pages' [`Pieces`] join.
pub type Strings = Arc<std::sync::RwLock<Vec<String>>>;

/// One of the strings a [`Pieces`] joins.
pub enum Piece {
    /// the view string with this number (one that is not gives nothing: the builder made them)
    Shared(usize),
    /// a string of the page's own
    Own(String),
}

/// Markup made of view strings and of strings of the page's own, joined where it is printed: the
/// long lists of a page (a `views.Pieces` of the builder). True where it has a piece.
pub struct Pieces {
    pub strings: Strings,
    pub pieces: Vec<Piece>,
}

impl std::fmt::Debug for Pieces {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        write!(f, "<{} pieces>", self.pieces.len())
    }
}

impl Pieces {
    /// The pieces joined, onto `out`.
    pub fn write(&self, out: &mut String) {
        let strings = self.strings.read().unwrap();
        fn piece<'a>(strings: &'a [String], p: &'a Piece) -> &'a str {
            match p {
                Piece::Shared(i) => strings.get(*i).map_or("", String::as_str),
                Piece::Own(s) => s.as_str(),
            }
        }
        out.reserve(self.pieces.iter().map(|p| piece(&strings, p).len()).sum());
        self.pieces.iter().for_each(|p| out.push_str(piece(&strings, p)));
    }
}

impl minijinja::value::Object for Pieces {
    fn is_true(self: &Arc<Self>) -> bool {
        !self.pieces.is_empty()
    }

    fn render(self: &Arc<Self>, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        let mut html = String::new();
        self.write(&mut html);
        f.write_str(&html)
    }
}

/// A dictionary of a view: its keys in order, each key's text kept once for all the dictionaries
/// that have it.
#[derive(Debug)]
pub struct ViewMap {
    items: Vec<(Arc<str>, Value)>,
}

impl ViewMap {
    pub fn new(mut items: Vec<(Arc<str>, Value)>) -> ViewMap {
        items.sort_by(|a, b| a.0.cmp(&b.0));
        ViewMap { items }
    }
}

impl minijinja::value::Object for ViewMap {
    fn get_value(self: &Arc<Self>, key: &Value) -> Option<Value> {
        self.get_value_by_str(key.as_str()?)
    }

    fn get_value_by_str(self: &Arc<Self>, key: &str) -> Option<Value> {
        let items = &self.items;
        if items.len() <= 8 {
            items.iter().find(|(k, _)| &**k == key).map(|(_, v)| v.clone())
        } else {
            items.binary_search_by(|(k, _)| (**k).cmp(key)).ok().map(|i| items[i].1.clone())
        }
    }

    fn enumerate(self: &Arc<Self>) -> minijinja::value::Enumerator {
        minijinja::value::Enumerator::Values(self.items.iter().map(|(k, _)| Value::from(k.clone())).collect())
    }

    fn enumerator_len(self: &Arc<Self>) -> Option<usize> {
        Some(self.items.len())
    }
}

/// A JSON value as a template value; `strings` are the view strings.
pub fn value(v: &serde_json::Value, strings: &Strings) -> Value {
    use serde_json::Value as J;
    match v {
        J::Null => Value::from(()),
        J::Bool(b) => Value::from(*b),
        J::Number(n) => match n.as_i64() {
            Some(i) => Value::from(i),
            None => Value::from(n.as_f64().unwrap_or(f64::NAN)),
        },
        J::String(s) => Value::from(s.as_str()),
        J::Array(xs) => Value::from(xs.iter().map(|x| value(x, strings)).collect::<Vec<_>>()),
        J::Object(m) => {
            if m.len() == 1 {
                if let Some(J::String(h)) = m.get(HTML_KEY) {
                    return Value::from_safe_string(h.clone());
                }
                if let Some(J::Array(ids)) = m.get(PIECES_KEY) {
                    // a number is a view string's; a string is the page's own
                    let pieces = ids
                        .iter()
                        .filter_map(|i| match i {
                            J::String(s) => Some(Piece::Own(s.clone())),
                            _ => Some(Piece::Shared(i.as_u64()? as usize)),
                        })
                        .collect();
                    return Value::from_object(Pieces { strings: strings.clone(), pieces });
                }
            }
            Value::from(
                m.iter().map(|(k, x)| (k.clone(), value(x, strings))).collect::<BTreeMap<String, Value>>(),
            )
        }
    }
}

/// Lazy Lean syntax-highlighted code spec (`views.LeanCode`), highlighted directly in Rust
/// with a vouched HTML scan region instead of per-page Python highlighter calls.
#[derive(Debug)]
pub struct LeanCode {
    pub code: String,
    pub root: String,
    pub namespace: String,
    pub opens: Vec<String>,
    pub self_href: Option<String>,
}

impl minijinja::value::Object for LeanCode {
    fn is_true(self: &Arc<Self>) -> bool {
        !self.code.is_empty()
    }

    fn render(self: &Arc<Self>, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        f.write_str(&self.code)
    }
}

/// Shared native Lean highlighter and its character classification table.
pub type SharedHighlighter = (
    Arc<tbe_kernels::leanhl::Highlighter>,
    Arc<std::sync::RwLock<tbe_kernels::leanhl::CharTable>>,
);

struct Shared {
    tables: Tables,
    lint: TexLint,
    host: Arc<dyn Host>,
    /// the view strings (`PIECES_KEY`)
    strings: Strings,
    /// optional native Lean highlighter shared with the Python builder
    highlighter: Option<SharedHighlighter>,
    /// the first failure of a filter (the template engine sees only that one failed)
    failure: Mutex<Option<RenderError>>,
}

/// The renderer of the pages of one build: the template environment and what the pages share.
pub struct Renderer {
    env: minijinja::Environment<'static>,
    shared: Arc<Shared>,
    mathjax: MathJax,
    site: Value,
    site_title: String,
    drafts: bool,
    nav_cache: NavCache,
}

impl Renderer {
    pub fn new(head: Head, templates: &Path, host: Arc<dyn Host>) -> Renderer {
        Self::new_with_highlighter(head, templates, host, None)
    }

    pub fn new_with_highlighter(
        head: Head,
        templates: &Path,
        host: Arc<dyn Host>,
        highlighter: Option<SharedHighlighter>,
    ) -> Renderer {
        let shared = Arc::new(Shared {
            tables: head.notation,
            lint: TexLint::default(),
            host,
            strings: Default::default(),
            highlighter,
            failure: Mutex::new(None),
        });
        let mut env = crate::engine::environment(templates.to_path_buf());
        let sh = shared.clone();
        env.add_filter("notation", move |text: &str| -> Result<Value, Error> {
            match notation_html(&sh.tables, text, "text", &sh.lint, &*sh.host) {
                Ok(html) => Ok(Value::from_safe_string(html)),
                Err(e) => {
                    let msg = e.to_string();
                    sh.failure.lock().unwrap().get_or_insert(e);
                    Err(Error::new(ErrorKind::InvalidOperation, msg))
                }
            }
        });
        let nav_items: Vec<(&str, &str, bool, Vec<&str>)> = head
            .site
            .get("nav_groups")
            .and_then(|v| v.as_array())
            .into_iter()
            .flatten()
            .filter_map(|g| g.as_array()?.get(1)?.as_array())
            .flatten()
            .filter_map(|item| {
                let path = item.get("path")?.as_str()?;
                let section = item.get("section")?.as_str()?;
                let children: Vec<&str> = item
                    .get("children")
                    .and_then(|c| c.as_array())
                    .into_iter()
                    .flatten()
                    .filter_map(|pair| pair.as_array()?.first()?.as_str())
                    .collect();
                Some((path, section, !children.is_empty(), children))
            })
            .collect();
        let nav_cache = NavCache::from_items(nav_items.into_iter());
        let site_title = head
            .site
            .get("config")
            .and_then(|c| c.get("title"))
            .and_then(|t| t.as_str())
            .unwrap_or("")
            .to_string();
        let drafts = head
            .site
            .get("drafts")
            .and_then(|d| d.as_bool())
            .unwrap_or(false);
        Renderer {
            env,
            shared,
            mathjax: MathJax {
                config_script: head.mathjax.config_script,
                src: head.mathjax.src,
                vendored: head.mathjax.vendored,
                sri: head.mathjax.sri,
            },
            site: value(&head.site, &Default::default()),
            site_title,
            drafts,
            nav_cache,
        }
    }

    fn page(
        &self,
        page: &Page,
        out: &Path,
        resources: bool,
        check: bool,
        compact_links: u8,
    ) -> Result<Written, RenderError> {
        let dedup_dir = crate::engine::can_dedup_dir(&page.path, compact_links, check)
            .then(|| crate::engine::page_dir(&page.path));
        crate::engine::with_dir_dedup(dedup_dir, || {
            let root = "../".repeat(page.path.matches('/').count());
            let (nav, nav_val) = self.nav_cache.get_or_render_arc(&self.env, &self.site, &root, &page.path)?;
            let (html, html_start, mut regions, mathjax_done) = if page.template == "theorem.html" {
                if let Some(view) = page.context.get("view") {
                    let (h, s, r) = crate::direct::render_theorem(
                        view,
                        &self.site_title,
                        self.drafts,
                        &root,
                        &nav,
                        &self.mathjax,
                    )?;
                    (h, s, r, true)
                } else {
                    let (h, r) = self.render_minijinja(page, &root, nav_val)?;
                    (h, 0, r, false)
                }
            } else if page.template == "catalogue_problem.html" {
                if let Some(view) = page.context.get("view") {
                    let (h, s, r) = crate::direct::render_catalogue_problem(
                        view,
                        &self.site_title,
                        self.drafts,
                        &root,
                        &nav,
                        &self.mathjax,
                        &self.shared.tables,
                        &self.shared.lint,
                        &*self.shared.host,
                        self.shared.highlighter.as_ref(),
                    )?;
                    (h, s, r, true)
                } else {
                    let (h, r) = self.render_minijinja(page, &root, nav_val)?;
                    (h, 0, r, false)
                }
            } else if page.template == "space.html" {
                if let Some(v) = page.context.get("v") {
                    let (h, s, r) = crate::direct::render_space(
                        v,
                        &self.site_title,
                        self.drafts,
                        &root,
                        &nav,
                        &self.mathjax,
                    )?;
                    (h, s, r, true)
                } else {
                    let (h, r) = self.render_minijinja(page, &root, nav_val)?;
                    (h, 0, r, false)
                }
            } else if page.template == "family.html" {
                if let Some(view) = page.context.get("view") {
                    let (h, s, r) = crate::direct::render_family(
                        view,
                        &self.site_title,
                        self.drafts,
                        &root,
                        &nav,
                        &self.mathjax,
                    )?;
                    (h, s, r, true)
                } else {
                    let (h, r) = self.render_minijinja(page, &root, nav_val)?;
                    (h, 0, r, false)
                }
            } else if page.template == "property.html" {
                if let Some(view) = page.context.get("view") {
                    let (h, s, r) = crate::direct::render_property(
                        view,
                        &self.site_title,
                        self.drafts,
                        &root,
                        &nav,
                        &self.mathjax,
                    )?;
                    (h, s, r, true)
                } else {
                    let (h, r) = self.render_minijinja(page, &root, nav_val)?;
                    (h, 0, r, false)
                }
            } else {
                let (h, r) = self.render_minijinja(page, &root, nav_val)?;
                (h, 0, r, false)
            };
            let (html, html_start) = if mathjax_done {
                (html, html_start)
            } else {
                (self.mathjax.apply_to(html, &root, false, &mut regions)?, 0)
            };
            let written = write_and_scan_in_dir(
                out,
                &page.path,
                &html[html_start..],
                resources,
                &*self.shared.host,
                &mut regions,
                check,
            );
            crate::engine::recycle(html);
            written
        })
    }

    fn render_minijinja(
        &self,
        page: &Page,
        root: &str,
        nav_html: Value,
    ) -> Result<(String, Vec<tbe_kernels::htmlscan::Region>), RenderError> {
        let mut ctx = page.context.clone();
        ctx.insert("site".into(), self.site.clone());
        ctx.insert("root".into(), Value::from(root));
        ctx.insert("page_path".into(), Value::from(page.path.as_str()));
        ctx.insert("_nav_html".into(), nav_html);
        let tmpl = self
            .env
            .get_template(&page.template)
            .map_err(|e| RenderError::Site(format!("{}: {e:#}", page.template)))?;
        crate::engine::render_page(&tmpl, Value::from(ctx)).map_err(|e| {
            self.shared.failure.lock().unwrap().take().unwrap_or_else(|| {
                RenderError::Site(format!("{}: template {}: {e:#}", page.path, page.template))
            })
        })
    }

    /// The view strings, for the [`Pieces`] of this renderer's pages.
    pub fn strings(&self) -> Strings {
        self.shared.strings.clone()
    }

    /// The characters beyond ASCII whose classification (`Batch::chars`) is known.
    pub fn knows_char(&self, c: char) -> bool {
        self.shared.tables.chars.read().unwrap().contains_key(&c)
    }

    /// The MathJax configuration for this build.
    pub fn mathjax(&self) -> &MathJax {
        &self.mathjax
    }

    /// Add to the view strings: the next numbers are theirs.
    pub fn add_strings(&self, strings: Vec<String>) {
        self.shared.strings.write().unwrap().extend(strings);
    }

    /// Render, write (below `out`) and scan every page of `batch`, in order; in threads if
    /// `parallel` (not in a forked process, whose thread pool did not survive the fork). With
    /// `check`, as for the Lean module pages (`lean::render`).
    pub fn render(
        &self,
        batch: Batch,
        out: &Path,
        resources: bool,
        parallel: bool,
        check: bool,
    ) -> Result<Vec<Written>, RenderError> {
        self.render_with_compact(batch, out, resources, parallel, check, 0)
    }

    pub fn render_with_compact(
        &self,
        batch: Batch,
        out: &Path,
        resources: bool,
        parallel: bool,
        check: bool,
        compact_links: u8,
    ) -> Result<Vec<Written>, RenderError> {
        self.shared.tables.chars.write().unwrap().extend(batch.chars);
        ensure_parent_dirs(out, batch.pages.iter().map(|p| p.path.as_str()))?;
        if parallel {
            // every template is compiled before the threads start
            for page in &batch.pages {
                self.env
                    .get_template(&page.template)
                    .map_err(|e| RenderError::Site(format!("{}: {e:#}", page.template)))?;
            }
            tbe_kernels::par::try_map_indexed(&batch.pages, 0, 8, |page| {
                self.page(page, out, resources, check, compact_links)
            })
        } else {
            batch
                .pages
                .iter()
                .map(|page| self.page(page, out, resources, check, compact_links))
                .collect()
        }
    }
}
