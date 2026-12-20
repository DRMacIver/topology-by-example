//! The Lean library's module pages (`lean_module.html`), with the helpers of `Site` that the
//! template calls (`lean_doc`, `lean_code`, `decl_heading`, ...) ported from Python.

use std::collections::{BTreeMap, HashMap};
use std::path::Path;
use std::sync::Arc;

use minijinja::value::{Enumerator, Object, ObjectRepr, Value};
use minijinja::{context, Environment, Error, ErrorKind, State};
use rustc_hash::{FxHashMap, FxHashSet};
use serde::Deserialize;
use tbe_kernels::leanhl::{self, CharTable, Highlighter, Resolver, Target};

use crate::engine::{ensure_parent_dirs, escape, escape_into, recycle, render_page, write_and_scan_in_dir, Code, MathJax, NavCache, Written};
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
    pub uses: Vec<((String, String), Vec<(Text, String)>)>,
    /// module title -> its plain text (`Site.lean_doc_plain`)
    pub title_plain: HashMap<String, String>,
    pub modules: Vec<ModuleData>,
}

// ----- template objects

/// A declaration as the template reads it: each text a value made once (reading one copies
/// nothing).
#[derive(Debug)]
struct Decl {
    kind: Value,
    name: Value,
    anchor: Value,
    line: i64,
    namespace: Value,
    opens: Value,
    doc: Value,
    statement: Value,
    proof: Value,
    label: Value,
    heading: Option<String>,
}

fn text(s: String) -> Value {
    Value::from(s)
}

fn opt(s: Option<String>) -> Value {
    match s {
        Some(s) => Value::from(s),
        None => Value::from(()),
    }
}

fn opt_ref(s: &Option<String>) -> Value {
    match s {
        Some(s) => Value::from(s.as_str()),
        None => Value::from(()),
    }
}

fn strs(v: &[String]) -> Value {
    Value::from(
        v.iter()
            .map(|s| Value::from(s.as_str()))
            .collect::<Vec<_>>(),
    )
}

/// The opens of a declaration or an item: a list of names to the template, and to the helpers
/// that are given it back the names themselves.
#[derive(Debug)]
struct Opens(Vec<String>);

impl Object for Opens {
    fn repr(self: &Arc<Self>) -> ObjectRepr {
        ObjectRepr::Seq
    }

    fn get_value(self: &Arc<Self>, key: &Value) -> Option<Value> {
        self.0.get(key.as_usize()?).map(|s| Value::from(s.as_str()))
    }

    fn enumerate(self: &Arc<Self>) -> Enumerator {
        Enumerator::Seq(self.0.len())
    }
}

impl Decl {
    fn str<'a>(v: &'a Value) -> &'a str {
        v.as_str().unwrap_or("")
    }
}

impl Object for Decl {
    fn get_value_by_str(self: &Arc<Self>, key: &str) -> Option<Value> {
        Some(match key {
            "kind" => self.kind.clone(),
            "name" => self.name.clone(),
            "anchor" => self.anchor.clone(),
            "line" => Value::from(self.line),
            "namespace" => self.namespace.clone(),
            "opens" => self.opens.clone(),
            "doc" => self.doc.clone(),
            "statement" => self.statement.clone(),
            "proof" => self.proof.clone(),
            "label" => self.label.clone(),
            _ => return None,
        })
    }
}

#[derive(Debug)]
struct Item {
    kind: Value,
    text: Value,
    namespace: Value,
    opens: Value,
    decl: Option<Value>,
}

impl Object for Item {
    fn get_value_by_str(self: &Arc<Self>, key: &str) -> Option<Value> {
        Some(match key {
            "kind" => self.kind.clone(),
            "text" => self.text.clone(),
            "namespace" => self.namespace.clone(),
            "opens" => self.opens.clone(),
            "decl" => self.decl.clone().unwrap_or(Value::from(())),
            _ => return None,
        })
    }
}

#[derive(Debug)]
struct Module {
    name: String,
    path: String,
    page: String,
    raw_page: Option<String>,
    title: String,
    compact: bool,
    certificate_mode: bool,
    endpoint_names: FxHashSet<String>,
    endpoint_anchors: FxHashSet<String>,
    imports: Vec<String>,
    items: Value,
    decls: Value,
    endpoints: Value,
}

impl Module {
    fn is_endpoint(&self, d: &Decl) -> bool {
        d.name
            .as_str()
            .is_some_and(|n| self.endpoint_names.contains(n))
            || self.endpoint_anchors.contains(Decl::str(&d.anchor))
    }
}

impl Object for Module {
    fn get_value_by_str(self: &Arc<Self>, key: &str) -> Option<Value> {
        Some(match key {
            "name" => Value::from(self.name.as_str()),
            "path" => Value::from(self.path.as_str()),
            "page" => Value::from(self.page.as_str()),
            "raw_page" => opt_ref(&self.raw_page),
            "title" => Value::from(self.title.as_str()),
            "compact" => Value::from(self.compact),
            "certificate_mode" => Value::from(self.certificate_mode),
            "imports" => strs(&self.imports),
            "items" => self.items.clone(),
            "decls" => self.decls.clone(),
            "endpoints" => self.endpoints.clone(),
            _ => return None,
        })
    }

    fn call_method(
        self: &Arc<Self>,
        _state: &mut State<'_, '_>,
        method: &str,
        args: &[Value],
    ) -> Result<Value, Error> {
        match method {
            "is_endpoint" => {
                let d = decl_arg(args.first())?;
                Ok(Value::from(self.is_endpoint(d)))
            }
            _ => Err(Error::from(ErrorKind::UnknownMethod)),
        }
    }
}

fn decl_arg(v: Option<&Value>) -> Result<&Decl, Error> {
    v.and_then(|v| v.downcast_object_ref::<Decl>())
        .ok_or_else(|| Error::new(ErrorKind::InvalidOperation, "expected a declaration"))
}

fn str_arg<'a>(args: &'a [Value], i: usize, what: &str) -> Result<&'a str, Error> {
    args.get(i)
        .and_then(|v| v.as_str())
        .ok_or_else(|| Error::new(ErrorKind::InvalidOperation, format!("expected {what}")))
}

fn strs_arg(v: Option<&Value>) -> Result<std::borrow::Cow<'_, [String]>, Error> {
    use std::borrow::Cow;
    match v {
        None => Ok(Cow::Borrowed(&[])),
        Some(v) => match v.downcast_object_ref::<Opens>() {
            Some(opens) => Ok(Cow::Borrowed(&opens.0)),
            None => v
                .try_iter()?
                .map(|x| {
                    x.as_str()
                        .map(str::to_string)
                        .ok_or_else(|| Error::new(ErrorKind::InvalidOperation, "expected strings"))
                })
                .collect::<Result<Vec<_>, _>>()
                .map(Cow::Owned),
        },
    }
}

/// `site.decl_uses`: only its `get`.
#[derive(Debug)]
struct DeclUses(FxHashMap<(String, String), Value>);

impl Object for DeclUses {
    fn call_method(
        self: &Arc<Self>,
        _state: &mut State<'_, '_>,
        method: &str,
        args: &[Value],
    ) -> Result<Value, Error> {
        if method != "get" || args.len() != 2 {
            return Err(Error::from(ErrorKind::UnknownMethod));
        }
        let key = strs_arg(args.first())?;
        if key.len() != 2 {
            return Err(Error::new(
                ErrorKind::InvalidOperation,
                "decl_uses key is (page, anchor)",
            ));
        }
        Ok(self
            .0
            .get(&(key[0].clone(), key[1].clone()))
            .cloned()
            .unwrap_or_else(|| args[1].clone()))
    }
}

/// The parts of `Site` the Lean pages use.
pub struct Ctx {
    title: String,
    source_base_url: Option<String>,
    source_rel: HashMap<String, String>,
    drafts: bool,
    nav_groups: Value,
    kind_word: HashMap<String, String>,
    mathlib_repo: String,
    mathlib_commit: Option<String>,
    module_pages: HashMap<String, String>,
    title_plain: HashMap<String, String>,
    decl_uses: Value,
    highlighter: Highlighter,
    pub chars: CharTable,
    lint: TexLint,
    host: Arc<dyn Host>,
    /// the first failure of a helper (the template engine sees only that one failed)
    failure: std::sync::Mutex<Option<RenderError>>,
}

impl std::fmt::Debug for Ctx {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        f.write_str("Site")
    }
}

impl Ctx {
    fn fail(&self, e: RenderError) -> Error {
        let msg = e.to_string();
        self.failure.lock().unwrap().get_or_insert(e);
        Error::new(ErrorKind::InvalidOperation, msg)
    }

    fn href(&self, root: &str, t: Target<'_>) -> String {
        match t {
            Target::Local(p) => format!("{root}{p}"),
            Target::Url(u) => u.to_string(),
        }
    }

    /// `Site.lean_code`.
    fn lean_code(
        &self,
        code: &str,
        root: &str,
        ns: &str,
        opens: &[String],
        self_href: Option<&str>,
    ) -> Result<Code, RenderError> {
        thread_local! {
            static SESSION: std::cell::RefCell<leanhl::Session> = Default::default();
        }
        let got = SESSION.with_borrow_mut(|session| {
            self.highlighter
                .highlight_links(Code::buffer(), session, code, root, ns, opens, self_href, &self.chars)
        });
        match got {
            Ok((html, links)) => Ok(Code::new(html, links.plain.then_some(links.at))),
            Err(buffer) => {
                drop(Code::new(buffer, None)); // (kept for the next)
                self.host
                    .highlight(code, root, ns, opens, self_href)
                    .map(|html| Code::new(html, None))
                    .map_err(RenderError::Host)
            }
        }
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
        let mut text = match strip_bibkeys(text) {
            Some(t) => t,
            None => return Ok(None),
        };
        if top {
            text = match strip_title(&text) {
                Some(t) => t,
                None => return Ok(None),
            };
        }
        let place = format!(
            "Lean docstring ({})",
            if ns.is_empty() { "root" } else { ns }
        );
        let (stripped, spans) = extract_math(&text, &place)?;
        let html = match tbe_kernels::md::convert(&stripped, 0) {
            Some(h) => h,
            None => self.host.markdown(&stripped).map_err(RenderError::Host)?,
        };
        let mut html = restore_math(&html, &spans, &place, &self.lint, &*self.host)?;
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
                        self.highlighter.resolver.lookup(&ident, ns, scope_opens)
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

    fn decl_heading(&self, d: &Decl, root: &str) -> String {
        if let Some(h) = &d.heading {
            return h.replace(ROOT_SENTINEL, root);
        }
        let kind = Decl::str(&d.kind);
        let word = self.kind_word.get(kind).map_or(kind, |w| w.as_str());
        let mut out = String::from("<span class=\"decl-kind\">");
        escape_into(&mut out, word);
        out.push_str("</span>");
        if let Some(name) = d.name.as_str() {
            let short = if Decl::str(&d.namespace).is_empty() {
                name
            } else {
                name.rsplit('.').next().unwrap()
            };
            out.push_str(" <code>");
            escape_into(&mut out, short);
            out.push_str("</code>");
        } else if let Some(label) = d.label.as_str().filter(|l| !l.is_empty()) {
            out.push_str(" <span class=\"muted\">");
            escape_into(&mut out, &label.chars().skip(3).collect::<String>());
            out.push_str("</span>");
        }
        out
    }

    fn module_import(&self, name: &str, root: &str) -> String {
        let href = match self.module_pages.get(name) {
            Some(p) => Some(format!("{root}{p}")),
            None => match &self.mathlib_commit {
                Some(c) if !c.is_empty() && name.starts_with("Mathlib") => Some(format!(
                    "{}/blob/{c}/{}.lean",
                    self.mathlib_repo,
                    name.replace('.', "/")
                )),
                _ => None,
            },
        };
        match href {
            Some(h) => format!("<a href=\"{}\">{}</a>", escape(&h), escape(name)),
            None => escape(name),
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
fn strip_bibkeys(text: &str) -> Option<String> {
    if memchr::memmem::find(text.as_bytes(), b"][").is_none() {
        return Some(text.to_string());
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
    out.push_str(&text[copied..]);
    Some(out)
}

/// `re.sub(r"^\s*#\s+.+\n?", "", text, count=1)`, or `None` for a case this port leaves to
/// Python (white space after the `#` running to the end).
fn strip_title(text: &str) -> Option<String> {
    let lead = text.len() - text.trim_start_matches(py_space).len();
    let rest = &text[lead..];
    let Some(after_hash) = rest.strip_prefix('#') else {
        return Some(text.to_string());
    };
    let ws = after_hash.len() - after_hash.trim_start_matches(py_space).len();
    if ws == 0 {
        return Some(text.to_string());
    }
    let line = &after_hash[ws..];
    if line.is_empty() {
        return None;
    }
    // `.+` runs to the end of the line; then an optional newline
    let end = line.find('\n').map(|k| k + 1).unwrap_or(line.len());
    Some(line[end..].to_string())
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
            "decl_uses" => c.decl_uses.clone(),
            _ => return None,
        })
    }

    fn enumerate(self: &Arc<Self>) -> Enumerator {
        Enumerator::NonEnumerable
    }

    fn repr(self: &Arc<Self>) -> ObjectRepr {
        ObjectRepr::Plain
    }

    fn call_method(
        self: &Arc<Self>,
        _state: &mut State<'_, '_>,
        method: &str,
        args: &[Value],
    ) -> Result<Value, Error> {
        let c = &self.0;
        let (pos, kwargs): (Vec<&Value>, Option<&Value>) = match args.last() {
            Some(l) if l.is_kwargs() => (args[..args.len() - 1].iter().collect(), Some(l)),
            _ => (args.iter().collect(), None),
        };
        let pos: Vec<Value> = pos.into_iter().cloned().collect();
        match method {
            "lean_doc_plain" => {
                let t = str_arg(&pos, 0, "a title")?;
                c.title_plain
                    .get(t)
                    .map(|s| Value::from(s.as_str()))
                    .ok_or_else(|| {
                        Error::new(
                            ErrorKind::InvalidOperation,
                            "lean_doc_plain of an unknown title",
                        )
                    })
            }
            "lean_doc_inline" => {
                let t = str_arg(&pos, 0, "a title")?;
                let root = str_arg(&pos, 1, "the root")?;
                let html = c.lean_doc(t, root, "", &[], false).map_err(|e| c.fail(e))?;
                let h = py_strip(&html);
                let inner = if h.len() >= 7 && h.starts_with("<p>") && h.ends_with("</p>") {
                    &h[3..h.len() - 4]
                } else {
                    h
                };
                Ok(Value::from_safe_string(inner.to_string()))
            }
            "source_url" => {
                let path = str_arg(&pos, 0, "a path")?;
                if pos.len() > 2 && !pos[2].is_none() && pos[2].is_true() {
                    return Err(Error::new(
                        ErrorKind::InvalidOperation,
                        "source_url with a line is not native",
                    ));
                }
                match &c.source_base_url {
                    Some(base) if !base.is_empty() => Ok(Value::from(format!(
                        "{}/{path}",
                        base.trim_end_matches('/')
                    ))),
                    _ => {
                        let root = str_arg(&pos, 1, "the root")?;
                        let rel = c.source_rel.get(path).ok_or_else(|| {
                            Error::new(
                                ErrorKind::InvalidOperation,
                                format!("source_url of an unknown path {path}"),
                            )
                        })?;
                        Ok(Value::from(format!("{root}{rel}")))
                    }
                }
            }
            "lean_doc" => {
                let text = str_arg(&pos, 0, "a docstring")?;
                let root = str_arg(&pos, 1, "the root")?;
                let ns = if pos.len() > 2 {
                    str_arg(&pos, 2, "a namespace")?
                } else {
                    ""
                };
                let opens = strs_arg(pos.get(3))?;
                let top = match kwargs {
                    Some(k) => k.get_attr("top").map(|v| v.is_true()).unwrap_or(false),
                    None => false,
                };
                let html = c
                    .lean_doc(text, root, ns, &opens, top)
                    .map_err(|e| c.fail(e))?;
                Ok(Value::from_safe_string(html))
            }
            "lean_code" => {
                let code = str_arg(&pos, 0, "code")?;
                let root = str_arg(&pos, 1, "the root")?;
                let ns = str_arg(&pos, 2, "a namespace")?;
                let opens = strs_arg(pos.get(3))?;
                let self_href = pos.get(4).and_then(|v| v.as_str());
                let html = c
                    .lean_code(code, root, ns, &opens, self_href)
                    .map_err(|e| c.fail(e))?;
                Ok(Value::from_object(html))
            }
            "fragment" => Ok(Value::from(leanhl::fragment(str_arg(
                &pos,
                0,
                "an anchor",
            )?))),
            "decl_heading" => {
                let d = decl_arg(pos.get(1))?;
                let root = str_arg(&pos, 2, "the root")?;
                Ok(Value::from_safe_string(c.decl_heading(d, root)))
            }
            "show_body_inline" => {
                let d = decl_arg(pos.first())?;
                let short = matches!(Decl::str(&d.kind), "def" | "abbrev" | "opaque")
                    && memchr::memchr_iter(b'\n', Decl::str(&d.proof).as_bytes()).count() <= 3;
                Ok(Value::from(short))
            }
            "module_import" => {
                let name = str_arg(&pos, 0, "a module")?;
                let root = str_arg(&pos, 1, "the root")?;
                Ok(Value::from_safe_string(c.module_import(name, root)))
            }
            _ => Err(Error::new(
                ErrorKind::UnknownMethod,
                format!("site.{method} is not native"),
            )),
        }
    }
}

fn module_value(m: ModuleData) -> Value {
    let decls: Vec<Arc<Decl>> = m
        .decls
        .into_iter()
        .map(|d| {
            Arc::new(Decl {
                kind: text(d.kind),
                name: opt(d.name),
                anchor: text(d.anchor),
                line: d.line,
                namespace: text(d.namespace),
                opens: Value::from_object(Opens(d.opens)),
                doc: opt(d.doc),
                statement: text(d.statement),
                proof: opt(d.proof),
                label: opt(d.label),
                heading: d.heading,
            })
        })
        .collect();
    let decl_values: Vec<Value> = decls
        .iter()
        .map(|d| Value::from_dyn_object(d.clone()))
        .collect();
    let items: Vec<Value> = m
        .items
        .into_iter()
        .map(|i| {
            Value::from_object(Item {
                kind: text(i.kind),
                text: text(i.text),
                namespace: text(i.namespace),
                opens: Value::from_object(Opens(i.opens)),
                decl: i.decl.map(|k| decl_values[k].clone()),
            })
        })
        .collect();
    let mut module = Module {
        name: m.name,
        path: m.path,
        page: m.page,
        raw_page: m.raw_page,
        title: m.title,
        compact: m.compact,
        certificate_mode: m.certificate_mode,
        endpoint_names: m.endpoint_names.into_iter().collect(),
        endpoint_anchors: m.endpoint_anchors.into_iter().collect(),
        imports: m.imports,
        items: Value::from(items),
        decls: Value::from(decl_values.clone()),
        endpoints: Value::from(()),
    };
    let endpoints: Vec<Value> = decls
        .iter()
        .zip(&decl_values)
        .filter(|(d, _)| module.is_endpoint(d))
        .map(|(_, v)| v.clone())
        .collect();
    module.endpoints = Value::from(endpoints);
    Value::from_object(module)
}

/// Every character outside ASCII in the code and docstrings of the modules (for the host to
/// classify before rendering starts).
pub fn non_ascii_chars(site: &LeanSite) -> Vec<char> {
    let mut seen: FxHashSet<char> = FxHashSet::default();
    for m in &site.modules {
        let texts = m.items.iter().map(|i| i.text.as_str()).chain(
            m.decls
                .iter()
                .flat_map(|d| [d.statement.as_str(), d.proof.as_deref().unwrap_or("")]),
        );
        for t in texts {
            if !t.is_ascii() {
                seen.extend(t.chars().filter(|c| !c.is_ascii()));
            }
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
    let resolver = Resolver {
        decls: site.decls.into_iter().collect(),
        mathlib: site.mathlib_decls.into_iter().collect(),
    };
    let highlighter = Highlighter::new(site.word_kws, site.err_kws, site.ops, resolver);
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
    let uses: FxHashMap<(String, String), Value> = site
        .uses
        .into_iter()
        .map(|(k, v)| {
            let v = Value::from(
                v.into_iter()
                    .map(|(label, href)| Value::from(vec![label.value(), Value::from(href)]))
                    .collect::<Vec<_>>(),
            );
            (k, v)
        })
        .collect();
    let mathjax = MathJax {
        config_script: site.mathjax.config_script,
        src: site.mathjax.src,
        vendored: site.mathjax.vendored,
        sri: site.mathjax.sri,
    };
    let ctx = Arc::new(Ctx {
        title: site.title,
        source_base_url: site.source_base_url,
        source_rel: site.source_rel,
        drafts: site.drafts,
        nav_groups,
        kind_word: site.kind_word,
        mathlib_repo: site.mathlib_repo,
        mathlib_commit: site.mathlib_commit,
        module_pages: site.module_pages,
        title_plain: site.title_plain,
        decl_uses: Value::from_object(DeclUses(uses)),
        highlighter,
        chars,
        lint: TexLint::default(),
        host,
        failure: std::sync::Mutex::new(None),
    });
    let env: Environment<'static> = crate::engine::environment(templates.to_path_buf());
    let tmpl = env
        .get_template("lean_module.html")
        .map_err(|e| RenderError::Site(format!("lean_module.html: {e:#}")))?;
    let site_value = Value::from_object(SiteObj(ctx.clone()));
    ensure_parent_dirs(out, site.modules.iter().map(|m| m.page.as_str()))?;
    tbe_kernels::par::try_map_owned(site.modules, 0, 8, |m| {
        // (the module's values are made, and dropped, by the thread that renders its page)
        let page = &m.page.clone();
        let module = &module_value(m);
        let root = "../".repeat(page.matches('/').count());
        let nav_html = nav_cache.get_or_render(&env, &site_value, &root, page)?;
        let (html, mut regions) = render_page(&tmpl, context! { site => site_value.clone(), root => root.as_str(), page_path => page.as_str(), module => module.clone(), _nav_html => nav_html })
            .map_err(|e| {
                ctx.failure
                    .lock()
                    .unwrap()
                    .take()
                    .unwrap_or_else(|| RenderError::Site(format!("{page}: template lean_module.html: {e:#}")))
            })?;
        let html = mathjax.apply_to(html, &root, false, &mut regions)?;
        let written = write_and_scan_in_dir(out, page, &html, resources, &*ctx.host, &mut regions, check_scan);
        recycle(html);
        written
    })
}
