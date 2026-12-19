//! Pages rendered from data alone: the Python builder gives, for each page, the template and a
//! JSON context holding everything the template reads (a *view* of the page: plain values, with
//! markup marked as such), and the pages are rendered here in parallel, written and scanned.
//!
//! A template rendered this way calls nothing of the builder: it reads its view, `root`,
//! `page_path` and the few parts of `site` every page shows (`site.config.title`, `site.drafts`,
//! `site.nav_groups`), and uses the filters defined here.

use std::collections::BTreeMap;
use std::path::Path;
use std::sync::{Arc, Mutex, OnceLock};

use minijinja::value::Value;
use minijinja::{Error, ErrorKind};
use rayon::prelude::*;
use serde::Deserialize;

use crate::engine::{write_and_scan, MathJax, Written};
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

#[derive(Deserialize)]
pub struct Page {
    pub path: String,
    pub template: String,
    /// the template's variables
    pub context: serde_json::Map<String, serde_json::Value>,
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
#[derive(Deserialize)]
pub struct Batch {
    pub chars: rustc_hash::FxHashMap<char, u8>,
    pub pages: Vec<Page>,
}

/// A JSON value as a template value; `strings` are the view strings.
pub fn value(v: &serde_json::Value, strings: &[String]) -> Value {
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
                    // a number is a view string's (one that is not gives nothing: the builder
                    // made them); a string is the page's own
                    let pieces = || {
                        ids.iter().filter_map(|i| match i {
                            J::String(s) => Some(s.as_str()),
                            _ => strings.get(i.as_u64()? as usize).map(String::as_str),
                        })
                    };
                    let mut html = String::with_capacity(pieces().map(str::len).sum());
                    pieces().for_each(|s| html.push_str(s));
                    return Value::from_safe_string(html);
                }
            }
            Value::from(
                m.iter().map(|(k, x)| (k.clone(), value(x, strings))).collect::<BTreeMap<String, Value>>(),
            )
        }
    }
}

struct Shared {
    tables: Tables,
    lint: TexLint,
    host: Arc<dyn Host>,
    /// the view strings (`PIECES_KEY`)
    strings: std::sync::RwLock<Vec<String>>,
    /// the first failure of a filter (the template engine sees only that one failed)
    failure: Mutex<Option<RenderError>>,
}

/// The renderer of the pages of one build: the template environment and what the pages share.
pub struct Renderer {
    env: minijinja::Environment<'static>,
    shared: Arc<Shared>,
    mathjax: MathJax,
    site: Value,
    /// The threads that render the batches: the renderer's own, for the pool every parallel
    /// loop shares takes work given to it from outside only when it has none of its own, and
    /// the Lean library's pages, which wait on the builder for much of their time, are in it
    /// for as long as the builder makes the views.
    pool: OnceLock<rayon::ThreadPool>,
}

impl Renderer {
    pub fn new(head: Head, templates: &Path, host: Arc<dyn Host>) -> Renderer {
        let shared = Arc::new(Shared {
            tables: head.notation,
            lint: TexLint::default(),
            host,
            strings: Default::default(),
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
        Renderer {
            env,
            shared,
            mathjax: MathJax {
                config_script: head.mathjax.config_script,
                src: head.mathjax.src,
                vendored: head.mathjax.vendored,
                sri: head.mathjax.sri,
            },
            site: value(&head.site, &[]),
            pool: OnceLock::new(),
        }
    }

    fn page(&self, page: &Page, out: &Path, resources: bool) -> Result<Written, RenderError> {
        let root = "../".repeat(page.path.matches('/').count());
        let strings = self.shared.strings.read().unwrap();
        let mut ctx: BTreeMap<String, Value> =
            page.context.iter().map(|(k, v)| (k.clone(), value(v, &strings))).collect();
        drop(strings);
        ctx.insert("site".into(), self.site.clone());
        ctx.insert("root".into(), Value::from(root.as_str()));
        ctx.insert("page_path".into(), Value::from(page.path.as_str()));
        let tmpl = self
            .env
            .get_template(&page.template)
            .map_err(|e| RenderError::Site(format!("{}: {e:#}", page.template)))?;
        let html = tmpl.render(Value::from(ctx)).map_err(|e| {
            self.shared.failure.lock().unwrap().take().unwrap_or_else(|| {
                RenderError::Site(format!("{}: template {}: {e:#}", page.path, page.template))
            })
        })?;
        let html = self.mathjax.apply(&html, &root, false)?;
        write_and_scan(out, &page.path, &html, resources, &*self.shared.host)
    }

    /// Add to the view strings: the next numbers are theirs.
    pub fn add_strings(&self, strings: Vec<String>) {
        self.shared.strings.write().unwrap().extend(strings);
    }

    /// Render, write (below `out`) and scan every page of `batch`, in order; in threads if
    /// `parallel` (not in a forked process, whose thread pool did not survive the fork).
    pub fn render(
        &self,
        batch: Batch,
        out: &Path,
        resources: bool,
        parallel: bool,
    ) -> Result<Vec<Written>, RenderError> {
        self.shared.tables.chars.write().unwrap().extend(batch.chars);
        if parallel {
            // every template is compiled before the threads start
            for page in &batch.pages {
                self.env
                    .get_template(&page.template)
                    .map_err(|e| RenderError::Site(format!("{}: {e:#}", page.template)))?;
            }
            let pool = self.pool.get_or_init(|| {
                rayon::ThreadPoolBuilder::new()
                    .thread_name(|i| format!("view-pages-{i}"))
                    .build()
                    .expect("the threads that render the view pages")
            });
            pool.install(|| batch.pages.par_iter().map(|page| self.page(page, out, resources)).collect())
        } else {
            batch.pages.iter().map(|page| self.page(page, out, resources)).collect()
        }
    }
}
