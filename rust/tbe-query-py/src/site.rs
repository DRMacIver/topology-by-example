//! Binding of the native page renderer (`tbe_site`): the Python builder hands over a page type's
//! data as JSON and a host object that answers what the native code leaves to Python.

use std::path::PathBuf;
use std::sync::{Arc, Mutex};

use std::collections::BTreeMap;

use tbe_site::minijinja::{self, Value};
use pyo3::prelude::*;
use pyo3::types::{PyBool, PyDict, PyFloat, PyInt, PyList, PyString, PyTuple};
use tbe_site::{Host, RenderError};

use crate::kernels::{learn_chars, scan_to_py};
use crate::site_check::{pack_ids, PackedScan};

#[path = "site_live.rs"]
mod live;

/// The Python host: an object with `markdown`, `highlight`, `lint_tex`, `unescape` and
/// `unescape_attr`. The first Python error is kept, and raised once rendering stops.
struct PyHost {
    obj: Py<PyAny>,
    /// Python's objects (the Markdown converter above all) are not used by two threads at once:
    /// the GIL alone would interleave them. Taken before the GIL, which the rendering threads
    /// take only here (and the calling thread has let go of).
    lock: Mutex<()>,
    error: Mutex<Option<PyErr>>,
}

impl PyHost {
    fn call<T: for<'a, 'py> FromPyObjectOwned<'py>>(
        &self,
        f: impl for<'py> FnOnce(&Bound<'py, PyAny>) -> PyResult<Bound<'py, PyAny>>,
    ) -> Result<T, String> {
        let _serial = self.lock.lock().unwrap_or_else(|e| e.into_inner());
        Python::attach(|py| {
            let r = f(self.obj.bind(py)).and_then(|v| v.extract::<T>().map_err(Into::into));
            r.map_err(|e| {
                let msg = e.to_string();
                self.error.lock().unwrap().get_or_insert(e);
                msg
            })
        })
    }
}

impl Host for PyHost {
    fn markdown(&self, text: &str) -> Result<String, String> {
        self.call(|o| o.call_method1("markdown", (text,)))
    }
    fn highlight(
        &self,
        code: &str,
        root: &str,
        namespace: &str,
        opens: &[String],
        self_href: Option<&str>,
    ) -> Result<String, String> {
        self.call(|o| {
            o.call_method1(
                "highlight",
                (code, root, namespace, opens.to_vec(), self_href),
            )
        })
    }
    fn lint_tex(&self, latex: &str, place: &str) -> Result<(), String> {
        self.call::<Option<bool>>(|o| o.call_method1("lint_tex", (latex, place)))
            .map(|_| ())
    }
    fn lean_doc(
        &self,
        text: &str,
        root: &str,
        namespace: &str,
        opens: &[String],
        top: bool,
    ) -> Result<String, String> {
        self.call(|o| o.call_method1("lean_doc", (text, root, namespace, opens.to_vec(), top)))
    }
    fn unescape(&self, s: &str, attr: bool) -> Result<String, String> {
        self.call(|o| o.call_method1(if attr { "unescape_attr" } else { "unescape" }, (s,)))
    }
}

/// Compact `written`'s links in Rust before converting to Python strings:
/// - `mode == 1`: per-page unique href deduplication (incremental-cache safe).
/// - `mode == 2`: per-directory deduplication across pages rendered by this worker + inline
///   verification of pure `#fragment` self-links against each page's own `ids` (keeping broken
///   self-links for `check_output`, and keeping per-page unique hrefs on `implications/index.html`
///   and `properties/*.html`).
fn compact_written_links(
    written: &mut [tbe_site::engine::Written],
    mode: u8,
    seen_by_dir: &mut rustc_hash::FxHashMap<String, rustc_hash::FxHashSet<String>>,
) {
    use rustc_hash::FxHashSet;
    if mode == 0 {
        return;
    }
    for w in written.iter_mut() {
        let Some(scan) = w.scan.as_mut() else { continue };
        if scan.links.is_empty() {
            continue;
        }
        let preserve_page = mode == 1
            || w.path == "implications/index.html"
            || (w.path.starts_with("properties/") && !w.path.ends_with("/index.html"));
        if preserve_page {
            let mut page_seen: FxHashSet<String> = FxHashSet::default();
            scan.links.retain(|(href, _)| {
                if page_seen.contains(href.as_str()) {
                    false
                } else {
                    page_seen.insert(href.clone());
                    true
                }
            });
            continue;
        }
        let dir = match w.path.rfind('/') {
            Some(k) => &w.path[..k],
            None => "",
        };
        let dir_set = match seen_by_dir.get_mut(dir) {
            Some(s) => s,
            None => seen_by_dir.entry(dir.to_owned()).or_default(),
        };
        let mut own_ids: Option<FxHashSet<&str>> = None;
        let ids_ref = &scan.ids;
        scan.links.retain(|(href, _)| {
            if let Some(frag) = href.strip_prefix('#') {
                if !frag.is_empty() && !frag.contains([':', '?', '%']) {
                    let set = own_ids
                        .get_or_insert_with(|| ids_ref.iter().map(String::as_str).collect());
                    return !set.contains(frag);
                }
                return true;
            }
            if href.is_empty() || href.starts_with('?') {
                return true;
            }
            if dir_set.contains(href.as_str()) {
                false
            } else {
                dir_set.insert(href.clone());
                true
            }
        });
    }
}

/// The Lean module pages' data (`LeanPages(data, modules, proofs, decls, heading)`): the
/// builder's JSON of the small parts, and the large ones read from its objects (each module's
/// declarations and items, with `proofs` the declarations' proofs, module by module; `decls`,
/// each declaration's page and fragment by its name; `heading(module, declaration)`, the heading
/// of a declaration of the generated content check). Rendered by `render`, once.
#[pyclass(name = "LeanPages")]
pub struct PyLeanPages {
    site: Mutex<Option<tbe_site::lean::LeanSite>>,
}

fn opt_string(x: &Bound<'_, PyAny>) -> PyResult<Option<String>> {
    if x.is_none() {
        Ok(None)
    } else {
        Ok(Some(x.cast::<PyString>()?.to_str()?.to_owned()))
    }
}

fn strings(x: &Bound<'_, PyAny>) -> PyResult<Vec<String>> {
    x.try_iter()?.map(|s| Ok(s?.cast::<PyString>()?.to_str()?.to_owned())).collect()
}

#[pymethods]
impl PyLeanPages {
    #[new]
    fn new(
        py: Python<'_>,
        data: &str,
        modules: &Bound<'_, PyList>,
        proofs: Option<&Bound<'_, PyList>>,
        decls: std::collections::HashMap<String, String>,
        heading: &Bound<'_, PyAny>,
    ) -> PyResult<Self> {
        use pyo3::intern;
        use tbe_kernels::leanparse::ParsedItem;
        let mut site: tbe_site::lean::LeanSite = serde_json::from_str(data)
            .map_err(|e| pyo3::exceptions::PyValueError::new_err(format!("Lean page data: {e}")))?;
        site.decls = decls;
        let text = |x: &Bound<'_, PyAny>, name: &Bound<'_, PyString>| -> PyResult<String> {
            Ok(x.getattr(name)?.cast::<PyString>()?.to_str()?.to_owned())
        };
        // Fast path: collect `(site_idx, Arc<Vec<ParsedModule>>, mod_idx, headings)` for modules
        // whose data is already held in Rust by `PyLeanLibrary` (and unmodified by compact/cert).
        #[allow(clippy::type_complexity)]
        let mut native_fill: Vec<(
            usize,
            Arc<Vec<tbe_kernels::leanparse::ParsedModule>>,
            usize,
            Vec<(usize, String)>,
        )> = Vec::new();
        for (site_idx, (out, m)) in site.modules.iter_mut().zip(modules.iter()).enumerate() {
            let certificate = out.certificate_mode;
            if !certificate && !out.compact {
                if let Ok(nref) = m.getattr(intern!(py, "_native_lib")) {
                    if let Ok((lib_obj, mod_idx)) = nref.extract::<(Py<crate::kernels::PyLeanLibrary>, usize)>() {
                        let arc = lib_obj.borrow(py).modules.clone();
                        let pm = &arc[mod_idx];
                        let mut headings = Vec::new();
                        let mut decl_idx = 0usize;
                        let mut mdecls_opt = None;
                        for it in &pm.items {
                            if let ParsedItem::Decl(d) = it {
                                if d.subject.is_some() {
                                    let mdecls = match &mdecls_opt {
                                        Some(v) => v,
                                        None => {
                                            mdecls_opt = Some(m.getattr(intern!(py, "decls"))?);
                                            mdecls_opt.as_ref().unwrap()
                                        }
                                    };
                                    let py_d = mdecls.get_item(decl_idx)?;
                                    let h = heading.call1((&m, &py_d))?.str()?.to_str()?.to_owned();
                                    headings.push((decl_idx, h));
                                }
                                decl_idx += 1;
                            }
                        }
                        native_fill.push((site_idx, arc, mod_idx, headings));
                        continue;
                    }
                }
            }
            let mproofs = proofs
                .ok_or_else(|| pyo3::exceptions::PyValueError::new_err("missing proofs for non-native module"))?
                .get_item(site_idx)?;
            let mdecls = m.getattr(intern!(py, "decls"))?;
            let mut index = rustc_hash::FxHashMap::default();
            for (k, (d, proof)) in mdecls.try_iter()?.zip(mproofs.try_iter()?).enumerate() {
                let (d, proof) = (d?, proof?);
                index.insert(d.as_ptr() as usize, k);
                // a certificate's page lists the declarations it does not show by name, kind and line
                let shown = !certificate || m.call_method1(intern!(py, "is_endpoint"), (&d,))?.is_truthy()?;
                out.decls.push(tbe_site::lean::DeclData {
                    kind: text(&d, intern!(py, "kind"))?,
                    name: opt_string(&d.getattr(intern!(py, "name"))?)?,
                    anchor: text(&d, intern!(py, "anchor"))?,
                    line: d.getattr(intern!(py, "line"))?.extract()?,
                    namespace: text(&d, intern!(py, "namespace"))?,
                    opens: strings(&d.getattr(intern!(py, "opens"))?)?,
                    doc: if shown { opt_string(&d.getattr(intern!(py, "doc"))?)? } else { None },
                    statement: if shown { text(&d, intern!(py, "statement"))? } else { String::new() },
                    proof: if shown { opt_string(&proof)? } else { None },
                    label: opt_string(&d.getattr(intern!(py, "label"))?)?,
                    heading: if d.getattr(intern!(py, "subject"))?.is_none() {
                        None
                    } else {
                        Some(heading.call1((&m, &d))?.str()?.to_str()?.to_owned())
                    },
                });
            }
            for i in m.getattr(intern!(py, "items"))?.try_iter()? {
                let i = i?;
                let decl = i.getattr(intern!(py, "decl"))?;
                out.items.push(tbe_site::lean::ItemData {
                    kind: text(&i, intern!(py, "kind"))?,
                    text: text(&i, intern!(py, "text"))?,
                    namespace: text(&i, intern!(py, "namespace"))?,
                    opens: strings(&i.getattr(intern!(py, "opens"))?)?,
                    decl: if decl.is_none() {
                        None
                    } else {
                        Some(*index.get(&(decl.as_ptr() as usize)).ok_or_else(|| {
                            pyo3::exceptions::PyValueError::new_err("an item's declaration is not its module's")
                        })?)
                    },
                });
            }
        }
        if !native_fill.is_empty() {
            py.detach(|| {
                let built: Vec<(usize, Vec<tbe_site::lean::DeclData>, Vec<tbe_site::lean::ItemData>)> =
                    tbe_kernels::par::map_indexed(&native_fill, 0, 64, |(site_idx, arc, mod_idx, headings)| {
                        let pm = &arc[*mod_idx];
                        let mut out_decls = Vec::new();
                        let mut out_items = Vec::with_capacity(pm.items.len());
                        let mut h_iter = headings.iter().peekable();
                        for it in &pm.items {
                            match it {
                                ParsedItem::Doc { text, .. } => {
                                    out_items.push(tbe_site::lean::ItemData {
                                        kind: "doc".to_owned(),
                                        text: text.clone(),
                                        namespace: String::new(),
                                        opens: Vec::new(),
                                        decl: None,
                                    });
                                }
                                ParsedItem::Context { text, namespace, opens, .. } => {
                                    out_items.push(tbe_site::lean::ItemData {
                                        kind: "context".to_owned(),
                                        text: text.clone(),
                                        namespace: namespace.clone(),
                                        opens: opens.clone(),
                                        decl: None,
                                    });
                                }
                                ParsedItem::Decl(d) => {
                                    let k = out_decls.len();
                                    let h = match h_iter.peek() {
                                        Some((idx, s)) if *idx == k => {
                                            h_iter.next();
                                            Some(s.clone())
                                        }
                                        _ => None,
                                    };
                                    out_decls.push(tbe_site::lean::DeclData {
                                        kind: d.kind.clone(),
                                        name: d.name.clone(),
                                        anchor: d.anchor.clone(),
                                        line: d.line as i64,
                                        namespace: d.namespace.clone(),
                                        opens: d.opens.clone(),
                                        doc: d.doc.clone(),
                                        statement: d.statement.clone(),
                                        proof: d.proof.clone(),
                                        label: d.label.clone(),
                                        heading: h,
                                    });
                                    out_items.push(tbe_site::lean::ItemData {
                                        kind: "decl".to_owned(),
                                        text: String::new(),
                                        namespace: d.namespace.clone(),
                                        opens: d.opens.clone(),
                                        decl: Some(k),
                                    });
                                }
                            }
                        }
                        (*site_idx, out_decls, out_items)
                    });
                for (site_idx, out_decls, out_items) in built {
                    site.modules[site_idx].decls = out_decls;
                    site.modules[site_idx].items = out_items;
                }
            });
        }
        Ok(PyLeanPages {
            site: Mutex::new(Some(site)),
        })
    }

    /// Render, write and scan every Lean module page; returns `(path, scan)` for each, in the
    /// order of the modules. `site_error` is the build's error class, raised with the native
    /// message. With `check_scan`, each page is scanned twice, from what the renderer noted of
    /// its code as it wrote it and whole, and it is an error for the two scans to differ.
    #[pyo3(signature = (templates, out, resources, host, site_error, check_scan=false, compact_links=0))]
    #[allow(clippy::too_many_arguments)]
    fn render(
        &self,
        py: Python<'_>,
        templates: PathBuf,
        out: PathBuf,
        resources: bool,
        host: Py<PyAny>,
        site_error: Bound<'_, PyAny>,
        check_scan: bool,
        compact_links: u8,
    ) -> PyResult<Vec<(String, Option<PackedScan>)>> {
        let site = self.site.lock().unwrap().take().ok_or_else(|| {
            pyo3::exceptions::PyRuntimeError::new_err("the Lean pages were rendered already")
        })?;
        let table = std::sync::RwLock::new(tbe_kernels::leanhl::CharTable::default());
        let chars: String = tbe_site::lean::non_ascii_chars(&site).into_iter().collect();
        learn_chars(py, &table, [chars.as_str()])?;
        let chars = table.into_inner().unwrap();
        let host = Arc::new(PyHost {
            obj: host,
            lock: Mutex::new(()),
            error: Mutex::new(None),
        });
        let h: Arc<dyn Host> = host.clone();
        let result = py.detach(|| {
            let mut res = tbe_site::lean::render_with_compact(
                site,
                &templates,
                &out,
                resources,
                chars,
                h,
                check_scan,
                compact_links,
            );
            if compact_links > 0 {
                if let Ok(ref mut written) = res {
                    let mut seen = rustc_hash::FxHashMap::default();
                    compact_written_links(written, compact_links, &mut seen);
                }
            }
            res
        });
        if let Some(e) = host.error.lock().unwrap().take() {
            return Err(e);
        }
        match result {
            Ok(written) => written
                .into_iter()
                .map(|w| Ok((w.path, w.scan.map(|s| pack_ids(py, scan_to_py(py, s)?)).transpose()?)))
                .collect(),
            Err(RenderError::Host(m)) => Err(pyo3::exceptions::PyRuntimeError::new_err(m)),
            Err(RenderError::Site(m)) => Err(PyErr::from_value(site_error.call1((m,))?)),
        }
    }
}

/// Pages ready for the native renderer (`PageRenderer.prepare`): their views as template values.
#[pyclass(name = "ViewBatch")]
pub struct PyViewBatch {
    batch: Mutex<Option<tbe_site::pages::Batch>>,
}

/// The characters beyond ASCII met in the strings of a batch of views: a bit for each (a view
/// has long texts, and the same few characters over and over).
struct CharSet {
    bits: Vec<u64>,
    found: Vec<char>,
}

impl Default for CharSet {
    fn default() -> Self {
        CharSet { bits: vec![0; 0x110000 / 64], found: Vec::new() }
    }
}

impl CharSet {
    fn note(&mut self, text: &str) {
        let bytes = text.as_bytes();
        let mut i = 0;
        while i < bytes.len() {
            // (eight ASCII characters at a time: most of a long text)
            while let Some(word) = bytes.get(i..i + 8) {
                if u64::from_ne_bytes(word.try_into().expect("eight bytes")) & 0x8080_8080_8080_8080 != 0 {
                    break;
                }
                i += 8;
            }
            let Some(&b) = bytes.get(i) else { break };
            if b < 0x80 {
                i += 1;
                continue;
            }
            let n = if b >= 0xF0 { 4 } else if b >= 0xE0 { 3 } else { 2 };
            let c = text[i..i + n].chars().next().expect("a character starts here");
            let (word, bit) = (c as usize / 64, 1u64 << (c as usize % 64));
            if self.bits[word] & bit == 0 {
                self.bits[word] |= bit;
                self.found.push(c);
            }
            i += n;
        }
    }
}

/// What the conversion of views needs of Python: the classes it tells apart.
struct ViewTypes<'py> {
    markup: Bound<'py, PyAny>,
    pieces: Bound<'py, PyAny>,
    lean_code: Option<Bound<'py, PyAny>>,
    lean_chars: Option<Arc<std::sync::RwLock<tbe_kernels::leanhl::CharTable>>>,
    ids: Bound<'py, PyString>,
    strings: tbe_site::pages::Strings,
    /// the characters beyond ASCII in the strings
    chars: CharSet,
    /// the keys of the dictionaries, by the address of their string (which is kept, so that the
    /// address stays its own for as long as this is used)
    keys: rustc_hash::FxHashMap<usize, (Arc<str>, Py<PyAny>)>,
}

impl ViewTypes<'_> {
    fn string<'a>(&mut self, s: &'a Bound<'_, PyString>) -> PyResult<&'a str> {
        let text = s.to_str()?;
        self.chars.note(text);
        Ok(text)
    }

    /// A key of a dictionary (the same string object is the key of many: its text is kept once).
    fn key(&mut self, k: &Bound<'_, PyAny>) -> PyResult<Arc<str>> {
        let id = k.as_ptr() as usize;
        if let Some((known, _)) = self.keys.get(&id) {
            return Ok(known.clone());
        }
        let text: Arc<str> = match k.cast::<PyString>() {
            Ok(k) => Arc::from(self.string(k)?),
            Err(_) => Arc::from(k.str()?.to_str()?),
        };
        // (the keys of the views are the few names their makers write; a view with keys of its
        // own, by the thousand, has them converted each time)
        if self.keys.len() < 4096 {
            self.keys.insert(id, (text.clone(), k.clone().unbind()));
        }
        Ok(text)
    }

    /// A view as a template value (`native._jsonable`, which the JSON hand-over made of it):
    /// markup as safe strings, a `views.Pieces` as the pieces it joins, anything that is not
    /// plain data as the text a template would print for it.
    fn value(&mut self, x: &Bound<'_, PyAny>) -> PyResult<Value> {
        if x.is_none() {
            return Ok(Value::from(()));
        }
        if let Ok(s) = x.cast_exact::<PyString>() {
            return Ok(Value::from(self.string(s)?));
        }
        if let Ok(b) = x.cast_exact::<PyBool>() {
            return Ok(Value::from(b.is_true()));
        }
        if x.is_exact_instance_of::<PyInt>() {
            return Ok(match x.extract::<i64>() {
                Ok(i) => Value::from(i),
                Err(_) => Value::from(x.extract::<f64>()?),
            });
        }
        if let Ok(d) = x.cast::<PyDict>() {
            let mut items = Vec::with_capacity(d.len());
            for (k, v) in d.iter() {
                items.push((self.key(&k)?, self.value(&v)?));
            }
            return Ok(Value::from_object(tbe_site::pages::ViewMap::new(items)));
        }
        if let Ok(l) = x.cast::<PyList>() {
            let mut items = Vec::with_capacity(l.len());
            for v in l.iter() {
                items.push(self.value(&v)?);
            }
            return Ok(Value::from(items));
        }
        if let Ok(t) = x.cast::<PyTuple>() {
            let mut items = Vec::with_capacity(t.len());
            for v in t.iter() {
                items.push(self.value(&v)?);
            }
            return Ok(Value::from(items));
        }
        if let Ok(m) = x.cast_exact::<crate::site_cells::PyCellMarkup>() {
            // markup the renderer makes of the build's cell table where the page prints it
            return Ok(m.borrow().value.clone());
        }
        if x.is_instance(&self.markup)? {
            let s = x.cast::<PyString>()?;
            return Ok(Value::from_safe_string(self.string(s)?.to_owned()));
        }
        if x.is_instance(&self.pieces)? {
            let ids = x.getattr(&self.ids)?;
            let ids = ids.cast::<PyList>()?;
            let mut pieces = Vec::with_capacity(ids.len());
            for i in ids.iter() {
                pieces.push(match i.cast::<PyString>() {
                    Ok(s) => tbe_site::pages::Piece::Own(self.string(s)?.to_owned()),
                    Err(_) => tbe_site::pages::Piece::Shared(i.extract()?),
                });
            }
            return Ok(Value::from_object(tbe_site::pages::Pieces {
                strings: self.strings.clone(),
                pieces,
            }));
        }
        if let Some(ref lc_cls) = self.lean_code {
            if x.is_instance(lc_cls)? {
                let py = x.py();
                let code: String = x.getattr(pyo3::intern!(py, "code"))?.extract()?;
                if let Some(ref ct) = self.lean_chars {
                    learn_chars(py, ct, [code.as_str()])?;
                }
                let root: String = x.getattr(pyo3::intern!(py, "root"))?.extract()?;
                let namespace: String = x.getattr(pyo3::intern!(py, "namespace"))?.extract()?;
                let opens: Vec<String> = x.getattr(pyo3::intern!(py, "opens"))?.extract()?;
                let self_href: Option<String> = x.getattr(pyo3::intern!(py, "self_href"))?.extract()?;
                return Ok(Value::from_object(tbe_site::pages::LeanCode {
                    code,
                    root,
                    namespace,
                    opens,
                    self_href,
                }));
            }
        }
        if let Ok(s) = x.cast::<PyString>() {
            return Ok(Value::from(self.string(s)?));
        }
        if x.is_instance_of::<PyInt>() {
            return Ok(Value::from(x.extract::<i64>()?));
        }
        if let Ok(f) = x.cast::<PyFloat>() {
            return Ok(Value::from(f.value()));
        }
        let text = x.str()?;
        Ok(Value::from(self.string(&text)?))
    }
}

/// The native renderer of the pages whose templates read only a view (`tbe_site::pages`):
/// `PageRenderer(head, templates, host, markup, pieces)`, with `head` the JSON of what every page
/// shares and the classes of markup and of the pieces of a view (`views.Pieces`).
#[pyclass(name = "PageRenderer")]
pub struct PyPageRenderer {
    renderer: tbe_site::pages::Renderer,
    host: Arc<PyHost>,
    markup: Py<PyAny>,
    pieces: Py<PyAny>,
    lean_code: Option<Py<PyAny>>,
    lean_chars: Option<Arc<std::sync::RwLock<tbe_kernels::leanhl::CharTable>>>,
    /// the environment of the pages that read the builder itself (`live`)
    live: std::sync::OnceLock<minijinja::Environment<'static>>,
    templates: PathBuf,
    compact_seen: Mutex<rustc_hash::FxHashMap<String, rustc_hash::FxHashSet<String>>>,
}

#[pymethods]
impl PyPageRenderer {
    #[new]
    #[pyo3(signature = (head, templates, host, markup, pieces, lean_code=None, highlighter=None))]
    #[allow(clippy::too_many_arguments)]
    fn new(
        head: &str,
        templates: PathBuf,
        host: Py<PyAny>,
        markup: Py<PyAny>,
        pieces: Py<PyAny>,
        lean_code: Option<Py<PyAny>>,
        highlighter: Option<&crate::kernels::PyLeanHighlighter>,
    ) -> PyResult<Self> {
        let head: tbe_site::pages::Head = serde_json::from_str(head)
            .map_err(|e| pyo3::exceptions::PyValueError::new_err(format!("page data: {e}")))?;
        let host = Arc::new(PyHost {
            obj: host,
            lock: Mutex::new(()),
            error: Mutex::new(None),
        });
        let h: Arc<dyn Host> = host.clone();
        let (shared_hl, lean_chars) = match highlighter {
            Some(hl) => (Some((hl.inner.clone(), hl.chars.clone())), Some(hl.chars.clone())),
            None => (None, None),
        };
        Ok(PyPageRenderer {
            renderer: tbe_site::pages::Renderer::new_with_highlighter(head, &templates, h, shared_hl),
            host,
            markup,
            pieces,
            lean_code,
            lean_chars,
            live: std::sync::OnceLock::new(),
            templates,
            compact_seen: Mutex::new(rustc_hash::FxHashMap::default()),
        })
    }

    /// Add to the view strings (`tbe_site::pages::Pieces`): the next numbers are theirs.
    fn add_strings(&self, strings: Vec<String>) {
        self.renderer.add_strings(strings);
    }

    /// `pages` (path, template, the template's arguments: views) as template values, with
    /// Python's classification of the characters beyond ASCII in them.
    fn prepare(&self, py: Python<'_>, pages: &Bound<'_, PyList>) -> PyResult<PyViewBatch> {
        let mut types = ViewTypes {
            markup: self.markup.bind(py).clone(),
            pieces: self.pieces.bind(py).clone(),
            lean_code: self.lean_code.as_ref().map(|c| c.bind(py).clone()),
            lean_chars: self.lean_chars.clone(),
            ids: pyo3::intern!(py, "ids").clone(),
            strings: self.renderer.strings(),
            chars: Default::default(),
            keys: Default::default(),
        };
        let mut out = Vec::with_capacity(pages.len());
        for page in pages.iter() {
            let (path, template, context): (String, String, Bound<'_, PyDict>) = page.extract()?;
            types.chars.note(&path);
            let mut ctx = BTreeMap::new();
            for (k, v) in context.iter() {
                ctx.insert(k.extract::<String>()?, types.value(&v)?);
            }
            out.push(tbe_site::pages::Page { path, template, context: ctx });
        }
        let mut chars = rustc_hash::FxHashMap::default();
        let mut buf = [0u8; 4];
        for c in types.chars.found {
            if self.renderer.knows_char(c) {
                continue;
            }
            let s = PyString::new(py, c.encode_utf8(&mut buf));
            let alnum: bool = s.call_method0("isalnum")?.extract()?;
            let alpha: bool = s.call_method0("isalpha")?.extract()?;
            chars.insert(c, alnum as u8 + 2 * alpha as u8);
        }
        Ok(PyViewBatch {
            batch: Mutex::new(Some(tbe_site::pages::Batch { chars, pages: out })),
        })
    }

    /// Render, write (below `out`) and scan the pages of `batch` (`prepare`); returns
    /// `(path, scan)` for each, in order. `site_error` is the build's error class, raised with
    /// the native message. `check_scan`: as for the Lean module pages.
    #[pyo3(signature = (batch, out, resources, parallel, site_error, check_scan=false, compact_links=0))]
    #[allow(clippy::too_many_arguments)]
    fn render(
        &self,
        py: Python<'_>,
        batch: &PyViewBatch,
        out: PathBuf,
        resources: bool,
        parallel: bool,
        site_error: Bound<'_, PyAny>,
        check_scan: bool,
        compact_links: u8,
    ) -> PyResult<Vec<(String, Option<PackedScan>)>> {
        let renderer = &self.renderer;
        let batch = batch.batch.lock().unwrap().take().ok_or_else(|| {
            pyo3::exceptions::PyRuntimeError::new_err("the batch was rendered already")
        })?;
        let result = py.detach(|| {
            let mut res = renderer.render_with_compact(batch, &out, resources, parallel, check_scan, compact_links);
            if compact_links > 0 {
                if let Ok(ref mut written) = res {
                    let mut seen = self.compact_seen.lock().unwrap();
                    compact_written_links(written, compact_links, &mut seen);
                }
            }
            res
        });
        if let Some(e) = self.host.error.lock().unwrap().take() {
            return Err(e);
        }
        match result {
            Ok(written) => written
                .into_iter()
                .map(|w| Ok((w.path, w.scan.map(|s| pack_ids(py, scan_to_py(py, s)?)).transpose()?)))
                .collect(),
            Err(RenderError::Host(m)) => Err(pyo3::exceptions::PyRuntimeError::new_err(m)),
            Err(RenderError::Site(m)) => Err(PyErr::from_value(site_error.call1((m,))?)),
        }
    }

    /// Make the environment of the pages that read the builder itself (`render_live`):
    /// `globals` are the variables every template has (`site` among them) as Python's own
    /// objects; `filters` is called with a filter's name, its value, its arguments and its
    /// keyword arguments for each filter of `filter_names` that is Jinja's own or the builder's.
    fn start_live(&self, filters: Py<PyAny>, filter_names: Vec<String>, globals: &Bound<'_, PyDict>) -> PyResult<()> {
        let env = live::environment(self.templates.clone(), filters, filter_names, globals)?;
        self.live
            .set(env)
            .map_err(|_| pyo3::exceptions::PyRuntimeError::new_err("the environment was made already"))
    }

    /// What the macro `name` of `template` gives for `args` and `kwargs` (Python's own objects)
    /// on a page whose root is `root` (after `start_live`): a fragment of a page, as markup.
    #[pyo3(signature = (template, root, name, args, site_error, kwargs=None))]
    fn call_macro(
        &self,
        _py: Python<'_>,
        template: &str,
        root: &str,
        name: &str,
        args: &Bound<'_, PyTuple>,
        site_error: Bound<'_, PyAny>,
        kwargs: Option<&Bound<'_, PyDict>>,
    ) -> PyResult<String> {
        let env = self
            .live
            .get()
            .ok_or_else(|| pyo3::exceptions::PyRuntimeError::new_err("start_live comes first"))?;
        let mut values: Vec<Value> = args.iter().map(|a| live::value(&a)).collect();
        if let Some(kwargs) = kwargs {
            let mut named = Vec::with_capacity(kwargs.len());
            for (k, v) in kwargs.iter() {
                named.push((k.extract::<String>()?, live::value(&v)));
            }
            values.push(Value::from(minijinja::value::Kwargs::from_iter(named)));
        }
        let saved = live::take_error(); // (the macro may be called for a page that is being rendered)
        let result = env.get_template(template).and_then(|t| {
            let mut module = t.render_captured(minijinja::context! { root => root })?;
            module.with_state_mut(|state| state.call_macro(name, &values))
        });
        let failed = live::take_error();
        if let Some(e) = saved {
            live::keep_error(e);
        }
        if let Some(e) = failed {
            return Err(e);
        }
            result.map_err(|e| {
            PyErr::from_value(
                site_error
                    .call1((format!("template {template}: macro {name}: {e:#}"),))
                    .expect("the build's error"),
            )
        })
    }

    /// The page at `path` of `template`, which reads the builder itself (after `start_live`):
    /// `context` holds the template's variables as Python's own objects, which the template
    /// reads, and whose methods it calls, as Jinja would (`live`). Before MathJax's markers are
    /// replaced.
    fn render_live(
        &self,
        path: &str,
        template: &str,
        context: &Bound<'_, PyDict>,
        site_error: Bound<'_, PyAny>,
    ) -> PyResult<String> {
        let env = self
            .live
            .get()
            .ok_or_else(|| pyo3::exceptions::PyRuntimeError::new_err("start_live comes first"))?;
        let mut ctx = BTreeMap::new();
        for (k, v) in context.iter() {
            ctx.insert(k.extract::<String>()?, live::value(&v));
        }
        live::take_error();
        let result = env
            .get_template(template)
            .and_then(|t| t.render(Value::from(ctx)));
        if let Some(e) = live::take_error() {
            return Err(e);
        }
        result.map_err(|e| {
            PyErr::from_value(
                site_error
                    .call1((format!("{path}: template {template}: {e:#}"),))
                    .expect("the build's error"),
            )
        })
    }

    /// Render a live template, apply MathJax, write to ``out / path`` and scan HTML in one Rust
    /// call without roundtripping the HTML string through Python. Returns ``None`` when the native
    /// scanner defers the page to ``html.parser``.
    #[allow(clippy::too_many_arguments)]
    fn write_live(
        &self,
        py: Python<'_>,
        path: &str,
        template: &str,
        context: &Bound<'_, PyDict>,
        out: PathBuf,
        resources: bool,
        force_math: bool,
        site_error: Bound<'_, PyAny>,
    ) -> PyResult<Option<crate::site_check::PackedScan>> {
        let env = self
            .live
            .get()
            .ok_or_else(|| pyo3::exceptions::PyRuntimeError::new_err("start_live comes first"))?;
        let mut ctx = BTreeMap::new();
        for (k, v) in context.iter() {
            ctx.insert(k.extract::<String>()?, live::value(&v));
        }
        live::take_error();
        let html = env
            .get_template(template)
            .and_then(|t| t.render(Value::from(ctx)));
        if let Some(e) = live::take_error() {
            return Err(e);
        }
        let html = html.map_err(|e| {
            PyErr::from_value(
                site_error
                    .call1((format!("{path}: template {template}: {e:#}"),))
                    .expect("the build's error"),
            )
        })?;
        let root = "../".repeat(path.matches('/').count());
        let map_err = |e: RenderError| -> PyErr {
            if let Some(he) = self.host.error.lock().unwrap().take() {
                return he;
            }
            match e {
                RenderError::Host(m) => pyo3::exceptions::PyRuntimeError::new_err(m),
                RenderError::Site(m) => match site_error.call1((m,)) {
                    Ok(v) => PyErr::from_value(v),
                    Err(err) => err,
                },
            }
        };
        let html = self
            .renderer
            .mathjax()
            .apply_to(html, &root, force_math, &mut [])
            .map_err(&map_err)?;
        let h: &dyn Host = &*self.host;
        let written = tbe_site::engine::write_and_scan_with(
            &out,
            path,
            &html,
            resources,
            h,
            &mut [],
            false,
        )
        .map_err(&map_err)?;
        match written.scan {
            Some(s) => Ok(Some(crate::site_check::pack_ids(py, crate::kernels::scan_to_py(py, s)?)?)),
            None => Ok(None),
        }
    }
}

/// `render.extract_math(text, where)`: the text with each formula replaced by a token, and the
/// formulas `(TeX, display)`; `site_error` (the build's error class) for an unterminated or
/// empty formula.
#[pyfunction]
pub fn extract_math(
    text: &str,
    place: &str,
    site_error: Bound<'_, PyAny>,
) -> PyResult<(String, Vec<(String, bool)>)> {
    match tbe_site::mathtext::extract_math(text, place) {
        Ok(r) => Ok(r),
        Err(e) => Err(PyErr::from_value(site_error.call1((e.to_string(),))?)),
    }
}

/// `Renderer.body` for a text in the subset of `tbe_kernels::md`: the mathematics cut out, the
/// Markdown converted, each link resolved and the mathematics put back. `None` for a text outside
/// the subset (the caller converts it with Python-Markdown); else the HTML and `None`, or, where a
/// formula is neither among `valid` (those linted already) nor of the small grammar that needs
/// no parser, or a token is not plainly one, the HTML before the mathematics is put back and the
/// formulas, for the caller to lint and restore.
///
/// A link is resolved only by the caller: `links(source, root, place)`, asked once for a body
/// that has a link, gives a dictionary of the targets already resolved for bodies of that
/// directory at that depth (target as written to the start of its `<a>` tag) and a function
/// that resolves any other, in the order of the text (it gives the start of the tag, or `None`
/// for a link to what the build does not list, and raises for one that leads nowhere).
/// The links of the bodies of a build that lead to content pages, resolved already
/// (`render.Renderer._links`): the directory the links of this body start from, the content
/// root with its closing `/`, and the start of the `<a>` tag of each content file that a body
/// on a page at this depth has linked to, by the file's path below the content root.
struct Pages<'py> {
    base: String,
    inside: String,
    starts: Bound<'py, PyDict>,
}

impl<'py> Pages<'py> {
    /// The start of the tag of the link `href`, if it leads (as `Renderer._resolver` works it
    /// out) to a content file whose link is resolved already; `None` leaves it to the builder.
    fn start(&self, href: &str) -> PyResult<Option<Bound<'py, PyAny>>> {
        let bytes = href.as_bytes();
        if href.is_empty() || href.contains('#') || href.starts_with('/') || href.contains("@@TBXMATH") {
            return Ok(None);
        }
        // (an absolute URL: `^[a-z][a-z0-9+.-]*:`)
        if bytes[0].is_ascii_lowercase() {
            let scheme = bytes
                .iter()
                .position(|b| !(b.is_ascii_lowercase() || b.is_ascii_digit() || matches!(b, b'+' | b'.' | b'-')));
            if scheme.is_some_and(|i| bytes[i] == b':') {
                return Ok(None);
            }
        }
        if !self.base.starts_with('/') || self.base.starts_with("//") {
            return Ok(None);
        }
        // `posixpath.normpath(posixpath.join(base, href))`
        let mut parts: Vec<&str> = Vec::new();
        for part in self.base.split('/').chain(href.split('/')) {
            match part {
                "" | "." => {}
                ".." => {
                    parts.pop();
                }
                _ => parts.push(part),
            }
        }
        let mut name = String::with_capacity(self.base.len() + href.len() + 1);
        for part in &parts {
            name.push('/');
            name.push_str(part);
        }
        match name.strip_prefix(self.inside.as_str()) {
            Some(rel) => self.starts.get_item(rel),
            None => Ok(None),
        }
    }
}

#[pyfunction]
#[allow(clippy::too_many_arguments)]
pub fn body_html<'py>(
    text: &str,
    place: &str,
    shift: usize,
    valid: &Bound<'py, pyo3::types::PySet>,
    links: &Bound<'py, PyAny>,
    source: &Bound<'py, PyAny>,
    root: &Bound<'py, PyAny>,
    site_error: &Bound<'py, PyAny>,
) -> PyResult<Option<(String, Option<Vec<(String, bool)>>)>> {
    use tbe_kernels::md::{LINK_OPEN, LINK_SEP};
    let (stripped, spans) = if text.contains('$') {
        match tbe_site::mathtext::extract_math(text, place) {
            Ok(r) => r,
            Err(e) => return Err(PyErr::from_value(site_error.call1((e.to_string(),))?)),
        }
    } else {
        (text.to_string(), Vec::new())
    };
    let Some(mut html) = tbe_kernels::md::convert_links(&stripped, shift) else {
        return Ok(None);
    };
    if html.contains(LINK_OPEN) {
        // LINK_OPEN target LINK_SEP text LINK_OPEN LINK_SEP, one after another
        let mut out = String::with_capacity(html.len() + 64);
        let mut held: Option<(Bound<'py, PyDict>, Bound<'py, PyAny>, Option<Pages<'py>>)> = None;
        let mut rest = html.as_str();
        while let Some(at) = rest.find(LINK_OPEN) {
            out.push_str(&rest[..at]);
            let link = &rest[at + 1..];
            let (Some(sep), Some(end)) = (link.find(LINK_SEP), link.find(LINK_OPEN)) else {
                return Ok(None);
            };
            if sep == 0 || end < sep || !link[end + 1..].starts_with(LINK_SEP) {
                return Ok(None);
            }
            let (target, inner) = (&link[..sep], &link[sep + 1..end]);
            if held.is_none() {
                let pair = links.call1((source, root, place))?;
                let pages = match pair.len()? {
                    5 => Some(Pages {
                        base: pair.get_item(2)?.extract()?,
                        inside: pair.get_item(3)?.extract()?,
                        starts: pair.get_item(4)?.cast_into()?,
                    }),
                    _ => None,
                };
                held = Some((pair.get_item(0)?.cast_into()?, pair.get_item(1)?, pages));
            }
            let (known, resolve, pages) = held.as_ref().expect("asked above");
            let start = match known.get_item(target)? {
                Some(start) => start,
                None => match pages.as_ref().map(|p| p.start(target)).transpose()?.flatten() {
                    Some(start) => {
                        known.set_item(target, &start)?;
                        start
                    }
                    None => resolve.call1((target,))?,
                },
            };
            if start.is_none() {
                out.push_str("<span class=\"excluded-ref\">");
                out.push_str(inner);
                out.push_str("</span>");
            } else {
                out.push_str(start.cast::<PyString>()?.to_str()?);
                out.push_str(inner);
                out.push_str("</a>");
            }
            rest = &link[end + 2..];
        }
        out.push_str(rest);
        html = out;
    }
    if spans.is_empty() && !html.contains("@@TBXMATH") {
        return Ok(Some((html, None)));
    }
    if !tbe_site::mathtext::plain_tokens(&html, spans.len()) {
        return Ok(Some((html, Some(spans))));
    }
    // (a formula not linted yet is the caller's, with its error; the formulas of a text are in
    // the page in the order they were cut out, and all are asked here whether shown or not)
    // (one of the small grammar is linted here, as `render.lint_tex` lints it)
    for (latex, _) in &spans {
        if !valid.contains(latex.as_str())? {
            if !tbe_kernels::texlint::plain_tex(latex) {
                return Ok(Some((html, Some(spans))));
            }
            valid.add(latex.as_str())?;
        }
    }
    match tbe_site::mathtext::restore_math_with(&html, &spans, place, &mut |_| Ok(())) {
        Ok(out) => Ok(Some((out, None))),
        Err(_) => Ok(Some((html, Some(spans)))),
    }
}

/// `render.notation_text` for a text without mathematics: the catalogue's informal notation as
/// plain text (`tbe_site::notation::notation_text`). Python's `render._notation` is the
/// reference; what a character outside ASCII is (`str.isalnum`, `str.isalpha`) is asked of
/// Python the first time the character is met.
#[pyclass(name = "NotationText", module = "topology_by_example._query", frozen)]
pub struct PyNotationText {
    tables: tbe_site::notation::Tables,
    scripts: tbe_site::notation::Scripts,
}

impl PyNotationText {
    fn learn<'a>(&self, py: Python<'_>, texts: impl IntoIterator<Item = &'a str>) -> PyResult<()> {
        let mut missing: Vec<char> = Vec::new();
        {
            let known = self.tables.chars.read().unwrap();
            for s in texts {
                if s.is_ascii() {
                    continue;
                }
                for c in s.chars() {
                    if !c.is_ascii() && !known.contains_key(&c) && !missing.contains(&c) {
                        missing.push(c);
                    }
                }
            }
        }
        if missing.is_empty() {
            return Ok(());
        }
        let mut known = self.tables.chars.write().unwrap();
        for c in missing {
            let s = PyString::new(py, &c.to_string());
            let alnum: bool = s.call_method0("isalnum")?.extract()?;
            let alpha: bool = s.call_method0("isalpha")?.extract()?;
            known.insert(c, alnum as u8 + 2 * alpha as u8);
        }
        Ok(())
    }
}

#[pymethods]
impl PyNotationText {
    /// The builder's tables: `_NOTATION_WORDS`, `_NOTATION_OPS`, `_NOTATION_SINGLE`, `_SUB`, `_SUP`.
    #[new]
    fn new(
        py: Python<'_>,
        words: std::collections::HashMap<String, String>,
        ops: Vec<(String, String)>,
        single: String,
        sub: std::collections::HashMap<char, char>,
        sup: std::collections::HashMap<char, char>,
    ) -> PyResult<Self> {
        let mut tables = tbe_site::notation::Tables::default();
        tables.words.extend(words);
        tables.ops = ops;
        tables.single = single;
        let mut scripts = tbe_site::notation::Scripts::default();
        scripts.sub.extend(sub);
        scripts.sup.extend(sup);
        let out = PyNotationText { tables, scripts };
        // (what the notation writes is read again, as the argument of a script)
        let mut written = String::new();
        written.extend(out.tables.words.values().flat_map(|v| v.chars()));
        written.extend(out.tables.ops.iter().flat_map(|(_, v)| v.chars()));
        written.extend(out.scripts.sub.values());
        written.extend(out.scripts.sup.values());
        out.learn(py, [written.as_str()])?;
        Ok(out)
    }

    /// The plain text of `text` (which has no `$`), or `None` where Python's function raises.
    fn text(&self, py: Python<'_>, text: &str) -> PyResult<Option<String>> {
        self.learn(py, [text])?;
        Ok(tbe_site::notation::notation_text(&self.tables, &self.scripts, text))
    }
}
