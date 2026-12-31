//! Binding of the native page renderer (`tbe_site`): the Python builder hands over a page type's
//! data as JSON and a host object that answers what the native code leaves to Python.

use std::path::PathBuf;
use std::sync::{Arc, Mutex};

use std::collections::BTreeMap;

use tbe_site::minijinja::{self, Value};
use pyo3::prelude::*;
use pyo3::types::{PyBool, PyDict, PyFloat, PyInt, PyList, PyString, PyTuple};
use tbe_site::{Host, RenderError};

use crate::kernels::learn_chars;
use crate::site_check::PackedScan;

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
    fn content_body(
        &self,
        text: &str,
        path: &str,
        root: &str,
        shift: usize,
    ) -> Result<(String, Vec<(String, String)>), String> {
        self.call(|o| o.call_method1("content_body", (text, path, root, shift)))
    }
}

enum PrePackedIds {
    Str(String),
    List(Vec<String>),
}

enum PrePackedLinks {
    Str(String),
    List(Vec<(String, u32)>),
}

struct PrePackedScan {
    ids: PrePackedIds,
    links: PrePackedLinks,
    problems: Vec<tbe_kernels::htmlscan::Problem>,
    landmarks: Vec<(String, Option<String>, Option<String>, Option<String>)>,
    unrendered: bool,
    resources: Vec<tbe_kernels::htmlscan::Resource>,
}

fn pack_links_str(links: &[(String, u32)]) -> PrePackedLinks {
    if links.iter().any(|(h, _)| h.contains('\0')) {
        return PrePackedLinks::List(links.to_vec());
    }
    let mut packed = String::with_capacity(links.iter().map(|(h, _)| h.len() + 6).sum());
    let mut buf = [0u8; 10];
    for (k, (href, line)) in links.iter().enumerate() {
        if k > 0 {
            packed.push('\0');
        }
        let mut n = *line;
        let mut pos = buf.len();
        if n == 0 {
            pos -= 1;
            buf[pos] = b'0';
        } else {
            while n > 0 {
                pos -= 1;
                buf[pos] = b'0' + (n % 10) as u8;
                n /= 10;
            }
        }
        // SAFETY: buf[pos..] contains only ASCII digits '0'..='9'.
        packed.push_str(unsafe { std::str::from_utf8_unchecked(&buf[pos..]) });
        packed.push('\0');
        packed.push_str(href);
    }
    PrePackedLinks::Str(packed)
}

fn pack_ids_str(ids: Vec<String>) -> PrePackedIds {
    if ids.iter().any(|i| i.is_empty() || i.contains('\0')) {
        PrePackedIds::List(ids)
    } else {
        PrePackedIds::Str(ids.join("\0"))
    }
}

/// Compact links (in parallel per-page for self-links/mode 1, then directory dedup for mode 2)
/// and pack `ids` and `links` strings in parallel outside the GIL.
fn compact_and_pack_written(
    mut written: Vec<tbe_site::engine::Written>,
    mode: u8,
    seen_by_dir: Option<&mut rustc_hash::FxHashMap<String, rustc_hash::FxHashSet<String>>>,
    skip_cell_anchor_dir_dedup: bool,
) -> Vec<(String, Option<PrePackedScan>)> {
    use rustc_hash::FxHashSet;
    let n = written.len();
    // Phase 1 (parallel): per-page self-link verification (mode 2) or per-page dedup (mode 1),
    // and pack `ids` while each page's `ids` vector is hot in cache.
    let mut packed_ids_all: Vec<Option<PrePackedIds>> = if n >= 128 {
        let mut out: Vec<Option<PrePackedIds>> = (0..n).map(|_| None).collect();
        let threads = tbe_kernels::par::thread_count(n, 0, 64);
        let chunk = n.div_ceil(threads);
        std::thread::scope(|scope| {
            let mut w_chunks = written.chunks_mut(chunk);
            let mut o_chunks = out.chunks_mut(chunk);
            let mut handles = Vec::with_capacity(threads);
            while let (Some(wc), Some(oc)) = (w_chunks.next(), o_chunks.next()) {
                handles.push(scope.spawn(move || {
                    for (w, slot) in wc.iter_mut().zip(oc.iter_mut()) {
                        let Some(scan) = w.scan.as_mut() else { continue };
                        if mode > 0 && !scan.links.is_empty() {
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
                            } else if scan.links.iter().any(|(h, _)| h.starts_with('#')) {
                                let mut own_ids: Option<FxHashSet<&str>> = None;
                                let ids_ref = &scan.ids;
                                scan.links.retain(|(href, _)| {
                                    if let Some(frag) = href.strip_prefix('#') {
                                        if !frag.is_empty() && !frag.contains([':', '?', '%']) {
                                            let set = own_ids.get_or_insert_with(|| {
                                                ids_ref.iter().map(String::as_str).collect()
                                            });
                                            return !set.contains(frag);
                                        }
                                    }
                                    true
                                });
                            }
                        }
                        *slot = Some(pack_ids_str(std::mem::take(&mut scan.ids)));
                    }
                }));
            }
            for h in handles {
                h.join().expect("pack worker does not panic");
            }
        });
        out
    } else {
        written
            .iter_mut()
            .map(|w| {
                let scan = w.scan.as_mut()?;
                if mode > 0 && !scan.links.is_empty() {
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
                    } else if scan.links.iter().any(|(h, _)| h.starts_with('#')) {
                        let mut own_ids: Option<FxHashSet<&str>> = None;
                        let ids_ref = &scan.ids;
                        scan.links.retain(|(href, _)| {
                            if let Some(frag) = href.strip_prefix('#') {
                                if !frag.is_empty() && !frag.contains([':', '?', '%']) {
                                    let set = own_ids.get_or_insert_with(|| {
                                        ids_ref.iter().map(String::as_str).collect()
                                    });
                                    return !set.contains(frag);
                                }
                            }
                            true
                        });
                    }
                }
                Some(pack_ids_str(std::mem::take(&mut scan.ids)))
            })
            .collect()
    };

    // Phase 2 (serial, fast): cross-page per-directory link deduplication for mode 2.
    if mode == 2 {
        let mut local_seen = rustc_hash::FxHashMap::default();
        let seen_by_dir = seen_by_dir.unwrap_or(&mut local_seen);
        for w in written.iter_mut() {
            let Some(scan) = w.scan.as_mut() else { continue };
            if scan.links.is_empty() {
                continue;
            }
            if w.path == "implications/index.html"
                || (w.path.starts_with("properties/") && !w.path.ends_with("/index.html"))
            {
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
            scan.links.retain(|(href, _)| {
                if href.is_empty() || href.starts_with('#') || href.starts_with('?') {
                    return true;
                }
                if skip_cell_anchor_dir_dedup
                    && ((href.starts_with("../spaces/") && href.contains("#p-"))
                        || (href.starts_with("../families/") && href.contains("#m-")))
                {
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

    // Phase 3 (parallel when large): pack remaining links into NUL-delimited strings.
    let mut packed_links_all: Vec<Option<PrePackedLinks>> = if n >= 128 {
        tbe_kernels::par::map_indexed(&written, 0, 64, |w| {
            w.scan.as_ref().map(|s| pack_links_str(&s.links))
        })
    } else {
        written
            .iter()
            .map(|w| w.scan.as_ref().map(|s| pack_links_str(&s.links)))
            .collect()
    };

    written
        .into_iter()
        .zip(packed_ids_all.drain(..))
        .zip(packed_links_all.drain(..))
        .map(|((w, pids), plinks)| {
            let scan = w.scan.map(|s| PrePackedScan {
                ids: pids.unwrap_or(PrePackedIds::Str(String::new())),
                links: plinks.unwrap_or(PrePackedLinks::Str(String::new())),
                problems: s.problems,
                landmarks: s.landmarks,
                unrendered: s.unrendered,
                resources: s.resources,
            });
            (w.path, scan)
        })
        .collect()
}

fn prepacked_to_py(py: Python<'_>, sc: PrePackedScan) -> PyResult<PackedScan> {
    use tbe_kernels::htmlscan::{Problem, Resource};
    let ids = match sc.ids {
        PrePackedIds::Str(s) => PyString::new(py, &s).into_any().unbind(),
        PrePackedIds::List(v) => v.into_pyobject(py)?.into_any().unbind(),
    };
    let links = match sc.links {
        PrePackedLinks::Str(s) => PyString::new(py, &s).into_any().unbind(),
        PrePackedLinks::List(v) => v.into_pyobject(py)?.into_any().unbind(),
    };
    let problems = if sc.problems.is_empty() {
        Vec::new()
    } else {
        sc.problems
            .into_iter()
            .map(|p| -> PyResult<Py<PyAny>> {
                Ok(match p {
                    Problem::DuplicateId { line, id } => ("duplicate", line, id)
                        .into_pyobject(py)?
                        .into_any()
                        .unbind(),
                    Problem::NothingOpen { line, tag } => ("nothing-open", line, tag)
                        .into_pyobject(py)?
                        .into_any()
                        .unbind(),
                    Problem::Mismatch {
                        line,
                        tag,
                        top,
                        top_line,
                    } => ("mismatch", line, tag, top, top_line)
                        .into_pyobject(py)?
                        .into_any()
                        .unbind(),
                    Problem::NeverClosed { line, tag } => ("never-closed", line, tag)
                        .into_pyobject(py)?
                        .into_any()
                        .unbind(),
                })
            })
            .collect::<PyResult<Vec<_>>>()?
    };
    let resources = if sc.resources.is_empty() {
        Vec::new()
    } else {
        sc.resources
            .into_iter()
            .map(|r| -> PyResult<Py<PyAny>> {
                Ok(match r {
                    Resource::Url { line, url, what } => ("url", line, url, what)
                        .into_pyobject(py)?
                        .into_any()
                        .unbind(),
                    Resource::Css { line, css, what } => ("css", line, css, what)
                        .into_pyobject(py)?
                        .into_any()
                        .unbind(),
                    Resource::Script { line, text } => ("script", line, text)
                        .into_pyobject(py)?
                        .into_any()
                        .unbind(),
                })
            })
            .collect::<PyResult<Vec<_>>>()?
    };
    Ok((ids, links, problems, sc.landmarks, sc.unrendered, resources))
}

fn landmarks_ok(lm: &[(String, Option<String>, Option<String>, Option<String>)]) -> bool {
    if lm.first().is_none_or(|(t, ..)| t != "a") {
        return false;
    }
    if !lm.iter().any(|(t, i, lbl, _)| {
        t == "nav" && i.as_deref() == Some("site-nav") && lbl.as_deref() == Some("Site")
    }) {
        return false;
    }
    let mut main_count = 0usize;
    let mut main_ok = false;
    for (t, i, _, _) in lm {
        if t == "main" {
            main_count += 1;
            main_ok = i.as_deref() == Some("main");
        }
    }
    main_count == 1 && main_ok
}

fn simple_local_resources(resources: &[tbe_kernels::htmlscan::Resource]) -> Option<Vec<&str>> {
    let mut out = Vec::with_capacity(resources.len());
    for r in resources {
        match r {
            tbe_kernels::htmlscan::Resource::Url { url, what, .. } => {
                if what.contains("srcset")
                    || url.contains(':')
                    || url.trim().starts_with("//")
                    || url.starts_with('#')
                {
                    return None;
                }
                out.push(url.as_str());
            }
            tbe_kernels::htmlscan::Resource::Script { text, .. } => {
                // `_SCRIPT_URL` requires `//`, so an inline script without `//`
                // (e.g. `window.MathJax = {...};`) never records any external URL.
                if text.contains("//") {
                    return None;
                }
            }
            _ => return None,
        }
    }
    Some(out)
}

type ScanFactory = (Py<PyAny>, Py<PyAny>, Py<PyAny>, Py<PyAny>);

fn prepacked_pages_to_scans<'py>(
    py: Python<'py>,
    pages: Vec<(String, Option<PrePackedScan>)>,
    factory: Option<&ScanFactory>,
) -> PyResult<Py<PyAny>> {
    use pyo3::ffi;
    use pyo3::intern;

    let Some((page_scan_cls, ids_cls, links_cls, fallback_fn)) = factory else {
        let out = prepacked_pages_to_py(py, pages)?;
        return Ok(out.into_pyobject(py)?.into_any().unbind());
    };

    let ps_cls = page_scan_cls.bind(py);
    let ids_cls = ids_cls.bind(py);
    let links_cls = links_cls.bind(py);
    let fallback = fallback_fn.bind(py);

    let ps_slots = crate::theory::Slots::of(
        ps_cls,
        &[
            intern!(py, "ids").clone(),
            intern!(py, "links").clone(),
            intern!(py, "problems").clone(),
            intern!(py, "found").clone(),
            intern!(py, "local").clone(),
        ],
    );
    let ids_slots = crate::theory::Slots::of(
        ids_cls,
        &[intern!(py, "packed").clone(), intern!(py, "_set").clone()],
    );
    let links_slots = crate::theory::Slots::of(links_cls, &[intern!(py, "packed").clone()]);

    let none_obj = py.None().into_bound(py);
    let empty_str = PyString::intern(py, "");
    let mut url_intern: rustc_hash::FxHashMap<String, Py<PyString>> =
        rustc_hash::FxHashMap::with_capacity_and_hasher(16, Default::default());

    let out_list_ptr = unsafe { ffi::PyList_New(pages.len() as ffi::Py_ssize_t) };
    if out_list_ptr.is_null() {
        return Err(PyErr::fetch(py));
    }
    let out_list = unsafe { Bound::from_owned_ptr(py, out_list_ptr) };

    for (idx, (path, scan_opt)) in pages.into_iter().enumerate() {
        let py_path = PyString::new(py, &path);
        let py_scan: Bound<'py, PyAny> = match scan_opt {
            None => none_obj.clone(),
            Some(sc) => {
                let can_fast = sc.problems.is_empty()
                    && !sc.unrendered
                    && matches!(sc.ids, PrePackedIds::Str(_))
                    && matches!(sc.links, PrePackedLinks::Str(_))
                    && landmarks_ok(&sc.landmarks);
                let simple_urls = if can_fast {
                    simple_local_resources(&sc.resources)
                } else {
                    None
                };
                if let Some(urls) = simple_urls {
                    let ids_str = match &sc.ids {
                        PrePackedIds::Str(s) => {
                            if s.is_empty() {
                                empty_str.clone()
                            } else {
                                PyString::new(py, s)
                            }
                        }
                        PrePackedIds::List(_) => unreachable!(),
                    };
                    let links_str = match &sc.links {
                        PrePackedLinks::Str(s) => {
                            if s.is_empty() {
                                empty_str.clone()
                            } else {
                                PyString::new(py, s)
                            }
                        }
                        PrePackedLinks::List(_) => unreachable!(),
                    };
                    let py_ids = if let Some(ref sl) = ids_slots {
                        let a0 = ids_str.as_any();
                        sl.make(py, [a0, &none_obj].into_iter())?
                    } else {
                        ids_cls.call1((&ids_str,))?
                    };
                    let py_links = if let Some(ref sl) = links_slots {
                        sl.make(py, [links_str.as_any()].into_iter())?
                    } else {
                        links_cls.call1((&links_str,))?
                    };
                    let py_problems = unsafe {
                        let p = ffi::PyList_New(0);
                        if p.is_null() {
                            return Err(PyErr::fetch(py));
                        }
                        Bound::from_owned_ptr(py, p)
                    };
                    let py_found = unsafe {
                        let p = ffi::PyList_New(0);
                        if p.is_null() {
                            return Err(PyErr::fetch(py));
                        }
                        Bound::from_owned_ptr(py, p)
                    };
                    let py_local = unsafe {
                        let p = ffi::PyList_New(urls.len() as ffi::Py_ssize_t);
                        if p.is_null() {
                            return Err(PyErr::fetch(py));
                        }
                        let lst = Bound::from_owned_ptr(py, p);
                        for (ui, u) in urls.iter().enumerate() {
                            let ps = if let Some(cached) = url_intern.get(*u) {
                                cached.bind(py).clone()
                            } else if url_intern.len() < 128 {
                                let ps = PyString::new(py, u);
                                url_intern.insert((*u).to_owned(), ps.clone().unbind());
                                ps
                            } else {
                                PyString::new(py, u)
                            };
                            ffi::PyList_SET_ITEM(p, ui as ffi::Py_ssize_t, ps.into_ptr());
                        }
                        lst
                    };
                    if let Some(ref sl) = ps_slots {
                        sl.make(
                            py,
                            [&py_ids, &py_links, &py_problems, &py_found, &py_local].into_iter(),
                        )?
                    } else {
                        ps_cls.call1((&py_ids, &py_links, &py_problems, &py_found, &py_local))?
                    }
                } else {
                    let packed = prepacked_to_py(py, sc)?;
                    fallback.call1((packed,))?
                }
            }
        };
        unsafe {
            let tup = ffi::PyTuple_New(2);
            if tup.is_null() {
                return Err(PyErr::fetch(py));
            }
            ffi::PyTuple_SET_ITEM(tup, 0, py_path.into_ptr());
            ffi::PyTuple_SET_ITEM(tup, 1, py_scan.into_ptr());
            ffi::PyList_SET_ITEM(out_list_ptr, idx as ffi::Py_ssize_t, tup);
        }
    }
    Ok(out_list.unbind())
}

fn prepacked_pages_to_py(
    py: Python<'_>,
    pages: Vec<(String, Option<PrePackedScan>)>,
) -> PyResult<Vec<(String, Option<PackedScan>)>> {
    pages
        .into_iter()
        .map(|(path, scan)| Ok((path, scan.map(|s| prepacked_to_py(py, s)).transpose()?)))
        .collect()
}

/// Shared immutable `content_url` map (`content-relative .md path -> output page URL or None`)
/// passed across `TheoremPages`, `SpacePages`, `PropertyPages`, and `FamilyPages` without
/// serializing or parsing the 4 MB mapping four times.
#[pyclass(name = "ContentUrlMap", module = "topology_by_example._query", frozen)]
pub struct PyContentUrlMap {
    map: Arc<rustc_hash::FxHashMap<String, Option<String>>>,
}

#[pymethods]
impl PyContentUrlMap {
    #[new]
    fn new(py: Python<'_>, mapping: &Bound<'_, PyDict>) -> PyResult<Self> {
        let mut map: rustc_hash::FxHashMap<String, Option<String>> =
            rustc_hash::FxHashMap::with_capacity_and_hasher(mapping.len(), Default::default());
        let py_none = unsafe { pyo3::ffi::Py_None() };
        let mut pos: pyo3::ffi::Py_ssize_t = 0;
        let mut kptr: *mut pyo3::ffi::PyObject = std::ptr::null_mut();
        let mut vptr: *mut pyo3::ffi::PyObject = std::ptr::null_mut();
        unsafe {
            while pyo3::ffi::PyDict_Next(mapping.as_ptr(), &mut pos, &mut kptr, &mut vptr) != 0 {
                let mut klen: pyo3::ffi::Py_ssize_t = 0;
                let ks = pyo3::ffi::PyUnicode_AsUTF8AndSize(kptr, &mut klen);
                if ks.is_null() {
                    return Err(PyErr::fetch(py));
                }
                let kstr = std::str::from_utf8_unchecked(std::slice::from_raw_parts(
                    ks as *const u8,
                    klen as usize,
                ));
                let val = if vptr == py_none {
                    None
                } else {
                    let mut vlen: pyo3::ffi::Py_ssize_t = 0;
                    let vs = pyo3::ffi::PyUnicode_AsUTF8AndSize(vptr, &mut vlen);
                    if vs.is_null() {
                        return Err(PyErr::fetch(py));
                    }
                    let vstr = std::str::from_utf8_unchecked(std::slice::from_raw_parts(
                        vs as *const u8,
                        vlen as usize,
                    ));
                    Some(vstr.to_owned())
                };
                map.insert(kstr.to_owned(), val);
            }
        }
        Ok(Self { map: Arc::new(map) })
    }
}

/// The Lean module pages' data (`LeanPages(data, modules, proofs, decls, heading)`): the
/// builder's JSON of the small parts, and the large ones read from its objects (each module's
/// declarations and items, with `proofs` the declarations' proofs, module by module; `decls`,
/// each declaration's page and fragment by its name; `heading(module, declaration)`, the heading
/// of a declaration of the generated content check). Rendered by `render`, once.
#[pyclass(name = "LeanPages")]
pub struct PyLeanPages {
    site: Mutex<Option<(tbe_site::lean::LeanSite, Option<tbe_kernels::leanhl::CharTable>)>>,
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
    #[pyo3(signature = (data, modules, proofs, decls, heading, uses=None, markup_cls=None, highlighter=None))]
    #[allow(clippy::too_many_arguments)]
    fn new(
        py: Python<'_>,
        data: &str,
        modules: &Bound<'_, PyList>,
        proofs: Option<&Bound<'_, PyList>>,
        decls: &Bound<'_, PyAny>,
        heading: &Bound<'_, PyAny>,
        uses: Option<&Bound<'_, PyDict>>,
        markup_cls: Option<&Bound<'_, PyAny>>,
        highlighter: Option<&crate::kernels::PyLeanHighlighter>,
    ) -> PyResult<Self> {
        use pyo3::intern;
        use tbe_kernels::leanparse::ParsedItem;
        let mut site: tbe_site::lean::LeanSite = serde_json::from_str(data)
            .map_err(|e| pyo3::exceptions::PyValueError::new_err(format!("Lean page data: {e}")))?;
        if let Some(uses_dict) = uses {
            let markup_ptr = markup_cls.map(|m| m.as_ptr());
            let mut out_uses: Vec<((String, String), Vec<(tbe_site::lean::Text, String)>)> =
                Vec::with_capacity(uses_dict.len());
            let mut pos: pyo3::ffi::Py_ssize_t = 0;
            let mut kptr: *mut pyo3::ffi::PyObject = std::ptr::null_mut();
            let mut vptr: *mut pyo3::ffi::PyObject = std::ptr::null_mut();
            unsafe {
                while pyo3::ffi::PyDict_Next(uses_dict.as_ptr(), &mut pos, &mut kptr, &mut vptr) != 0 {
                    if pyo3::ffi::PyTuple_Check(kptr) == 0 || pyo3::ffi::PyTuple_GET_SIZE(kptr) != 2 {
                        return Err(pyo3::exceptions::PyValueError::new_err("decl_uses key must be a 2-tuple"));
                    }
                    let mut p_len: pyo3::ffi::Py_ssize_t = 0;
                    let p_s = pyo3::ffi::PyUnicode_AsUTF8AndSize(pyo3::ffi::PyTuple_GET_ITEM(kptr, 0), &mut p_len);
                    let mut a_len: pyo3::ffi::Py_ssize_t = 0;
                    let a_s = pyo3::ffi::PyUnicode_AsUTF8AndSize(pyo3::ffi::PyTuple_GET_ITEM(kptr, 1), &mut a_len);
                    if p_s.is_null() || a_s.is_null() {
                        return Err(PyErr::fetch(py));
                    }
                    let page = std::str::from_utf8_unchecked(std::slice::from_raw_parts(p_s as *const u8, p_len as usize)).to_owned();
                    let anchor = std::str::from_utf8_unchecked(std::slice::from_raw_parts(a_s as *const u8, a_len as usize)).to_owned();
                    let list_bound = Bound::from_borrowed_ptr(py, vptr);
                    let list_seq = list_bound.cast::<PyList>()?;
                    let n_items = list_seq.len();
                    let mut items = Vec::with_capacity(n_items);
                    for i in 0..n_items {
                        let pair_ptr = pyo3::ffi::PyList_GET_ITEM(list_seq.as_ptr(), i as pyo3::ffi::Py_ssize_t);
                        if pyo3::ffi::PyTuple_Check(pair_ptr) == 0 || pyo3::ffi::PyTuple_GET_SIZE(pair_ptr) != 2 {
                            return Err(pyo3::exceptions::PyValueError::new_err("decl_uses entry must be a 2-tuple"));
                        }
                        let lbl_ptr = pyo3::ffi::PyTuple_GET_ITEM(pair_ptr, 0);
                        let href_ptr = pyo3::ffi::PyTuple_GET_ITEM(pair_ptr, 1);
                        let mut l_len: pyo3::ffi::Py_ssize_t = 0;
                        let l_s = pyo3::ffi::PyUnicode_AsUTF8AndSize(lbl_ptr, &mut l_len);
                        let mut h_len: pyo3::ffi::Py_ssize_t = 0;
                        let h_s = pyo3::ffi::PyUnicode_AsUTF8AndSize(href_ptr, &mut h_len);
                        if l_s.is_null() || h_s.is_null() {
                            return Err(PyErr::fetch(py));
                        }
                        let lbl_str = std::str::from_utf8_unchecked(std::slice::from_raw_parts(l_s as *const u8, l_len as usize)).to_owned();
                        let href_str = std::str::from_utf8_unchecked(std::slice::from_raw_parts(h_s as *const u8, h_len as usize)).to_owned();
                        let is_html = match markup_ptr {
                            Some(mp) => {
                                let rc = pyo3::ffi::PyObject_IsInstance(lbl_ptr, mp);
                                if rc < 0 {
                                    return Err(PyErr::fetch(py));
                                }
                                rc != 0
                            }
                            None => false,
                        };
                        let text = if is_html {
                            tbe_site::lean::Text::Html(lbl_str)
                        } else {
                            tbe_site::lean::Text::Plain(lbl_str)
                        };
                        items.push((text, href_str));
                    }
                    out_uses.push(((page, anchor), items));
                }
            }
            site.uses = out_uses;
        }
        if let Some(hl) = highlighter {
            site.shared_highlighter = Some((hl.inner.clone(), hl.chars.clone()));
        } else {
            site.decls = if let Ok((lib_obj, pages)) =
                decls.extract::<(Py<crate::kernels::PyLeanLibrary>, Vec<String>)>()
            {
                let lib = lib_obj.borrow(py);
                lib.build_decl_hrefs_std(&pages)
                    .map_err(pyo3::exceptions::PyValueError::new_err)?
            } else {
                decls.extract()?
            };
        }
        let text = |x: &Bound<'_, PyAny>, name: &Bound<'_, PyString>| -> PyResult<String> {
            Ok(x.getattr(name)?.cast::<PyString>()?.to_str()?.to_owned())
        };
        // Fast path: attach `Arc<Vec<ParsedModule>>` zero-copy for modules whose data already
        // lives in Rust (`PyLeanLibrary`) and is unmodified by compact/certificate mode.
        let mut seen_libs: rustc_hash::FxHashSet<usize> = rustc_hash::FxHashSet::default();
        let mut pre_chars = String::new();
        let mut all_chars_known = true;
        for (site_idx, (out, m)) in site.modules.iter_mut().zip(modules.iter()).enumerate() {
            let certificate = out.certificate_mode;
            if !certificate && !out.compact {
                if let Ok(nref) = m.getattr(intern!(py, "_native_lib")) {
                    if let Ok((lib_obj, mod_idx)) = nref.extract::<(Py<crate::kernels::PyLeanLibrary>, usize)>() {
                        let lib_ref = lib_obj.borrow(py);
                        if seen_libs.insert(lib_obj.as_ptr() as usize) {
                            pre_chars.push_str(&lib_ref.non_ascii_chars);
                        }
                        let arc = lib_ref.modules.clone();
                        drop(lib_ref);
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
                        out.native = Some(tbe_site::lean::NativeModule {
                            modules: arc,
                            mod_idx,
                            headings,
                        });
                        continue;
                    }
                }
            }
            all_chars_known = false;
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
        // Pre-learn all non-ASCII characters on the calling thread (while we already hold the GIL
        // with zero contention) so `render()` does not scan ~80 MB of Lean text or contend for the
        // GIL while other native page groups prepare.
        let prelearned_chars = if all_chars_known {
            if let Some((_, ref shared_chars)) = site.shared_highlighter {
                learn_chars(py, shared_chars, [pre_chars.as_str()])?;
                Some(shared_chars.read().unwrap().clone())
            } else {
                let table = std::sync::RwLock::new(tbe_kernels::leanhl::CharTable::default());
                learn_chars(py, &table, [pre_chars.as_str()])?;
                Some(table.into_inner().unwrap())
            }
        } else {
            // Also scan any small non-native modules (e.g. compact/certificate modules) here.
            for out in &site.modules {
                if out.native.is_none() {
                    for i in &out.items {
                        if !i.text.is_ascii() {
                            pre_chars.push_str(&i.text);
                        }
                    }
                    for d in &out.decls {
                        if !d.statement.is_ascii() {
                            pre_chars.push_str(&d.statement);
                        }
                        if let Some(p) = d.proof.as_deref() {
                            if !p.is_ascii() {
                                pre_chars.push_str(p);
                            }
                        }
                    }
                }
            }
            if let Some((_, ref shared_chars)) = site.shared_highlighter {
                learn_chars(py, shared_chars, [pre_chars.as_str()])?;
                Some(shared_chars.read().unwrap().clone())
            } else {
                let table = std::sync::RwLock::new(tbe_kernels::leanhl::CharTable::default());
                learn_chars(py, &table, [pre_chars.as_str()])?;
                Some(table.into_inner().unwrap())
            }
        };
        Ok(PyLeanPages {
            site: Mutex::new(Some((site, prelearned_chars))),
        })
    }

    /// Render, write and scan every Lean module page; returns `(path, scan)` for each, in the
    /// order of the modules. `site_error` is the build's error class, raised with the native
    /// message. With `check_scan`, each page is scanned twice, from what the renderer noted of
    /// its code as it wrote it and whole, and it is an error for the two scans to differ.
    #[pyo3(signature = (templates, out, resources, host, site_error, check_scan=false, compact_links=0, max_threads=0, scan_factory=None))]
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
        max_threads: usize,
        scan_factory: Option<ScanFactory>,
    ) -> PyResult<Py<PyAny>> {
        let (site, prelearned_chars) = self.site.lock().unwrap().take().ok_or_else(|| {
            pyo3::exceptions::PyRuntimeError::new_err("the Lean pages were rendered already")
        })?;
        let prof = tbe_site::engine::rust_profile_enabled();
        let tp0 = std::time::Instant::now();
        let chars = if let Some(c) = prelearned_chars {
            c
        } else if let Some((_, ref shared_chars)) = site.shared_highlighter {
            let missing_chars: String = py.detach(|| tbe_site::lean::non_ascii_chars(&site).into_iter().collect());
            learn_chars(py, shared_chars, [missing_chars.as_str()])?;
            shared_chars.read().unwrap().clone()
        } else {
            let table = std::sync::RwLock::new(tbe_kernels::leanhl::CharTable::default());
            let chars: String = py.detach(|| tbe_site::lean::non_ascii_chars(&site).into_iter().collect());
            learn_chars(py, &table, [chars.as_str()])?;
            table.into_inner().unwrap()
        };
        let tp1 = std::time::Instant::now();
        if prof {
            let _ = tbe_site::engine::take_io_scan_profile_ns();
        }
        let host = Arc::new(PyHost {
            obj: host,
            lock: Mutex::new(()),
            error: Mutex::new(None),
        });
        let h: Arc<dyn Host> = host.clone();
        let mut t_render = 0.0f64;
        let mut t_compact = 0.0f64;
        let result = py.detach(|| {
            let tr0 = std::time::Instant::now();
            let written = tbe_site::lean::render_with_opts(
                site,
                &templates,
                &out,
                resources,
                chars,
                h,
                check_scan,
                compact_links,
                max_threads,
            )?;
            let tr1 = std::time::Instant::now();
            t_render = (tr1 - tr0).as_secs_f64();
            let packed = compact_and_pack_written(written, compact_links, None, false);
            t_compact = tr1.elapsed().as_secs_f64();
            Ok::<_, RenderError>(packed)
        });
        if let Some(e) = host.error.lock().unwrap().take() {
            return Err(e);
        }
        let tp2 = std::time::Instant::now();
        let res = match result {
            Ok(pages) => prepacked_pages_to_scans(py, pages, scan_factory.as_ref()),
            Err(RenderError::Host(m)) => Err(pyo3::exceptions::PyRuntimeError::new_err(m)),
            Err(RenderError::Site(m)) => Err(PyErr::from_value(site_error.call1((m,))?)),
        };
        if prof {
            let (w_ns, s_ns) = tbe_site::engine::take_io_scan_profile_ns();
            eprintln!(
                "[rust-prof] lean: chars={:.3}s render_wall={:.3}s (write_cpu={:.3}s scan_cpu={:.3}s) compact={:.3}s py_scans={:.3}s",
                (tp1 - tp0).as_secs_f64(), t_render, w_ns as f64 / 1e9, s_ns as f64 / 1e9, t_compact, tp2.elapsed().as_secs_f64()
            );
        }
        res
    }
}

/// Native parallel renderer for the open-problems catalogue pages (`catalogue_problem.html`).
#[pyclass(name = "CataloguePages")]
pub struct PyCataloguePages {
    site: Mutex<Option<tbe_site::catalogue::CatalogueSite>>,
}

#[pymethods]
impl PyCataloguePages {
    #[new]
    #[pyo3(signature = (head, problems, bonuses_by_id, consequences_by_id, lean_lib, module_pages, lean_decl_lookup, sol_href_lookup, fallback_lean_src, title_text_fn, highlighter=None))]
    #[allow(clippy::too_many_arguments)]
    fn new(
        py: Python<'_>,
        head: &str,
        problems: &Bound<'_, PyAny>,
        bonuses_by_id: &Bound<'_, PyDict>,
        consequences_by_id: &Bound<'_, PyDict>,
        lean_lib: Option<&crate::kernels::PyLeanLibrary>,
        module_pages: Option<Vec<String>>,
        lean_decl_lookup: &Bound<'_, PyAny>,
        sol_href_lookup: &Bound<'_, PyAny>,
        fallback_lean_src: &Bound<'_, PyAny>,
        title_text_fn: &Bound<'_, PyAny>,
        highlighter: Option<&crate::kernels::PyLeanHighlighter>,
    ) -> PyResult<Self> {
        use pyo3::intern;
        use tbe_kernels::leanparse::ParsedItem;
        use tbe_site::catalogue::{
            CatAnswerGroup, CatAnswerTarget, CatAward, CatBonus, CatHead, CatProblem, CatalogueSite,
        };

        let parsed_head: CatHead = serde_json::from_str(head)
            .map_err(|e| pyo3::exceptions::PyValueError::new_err(format!("catalogue head data: {e}")))?;

        let site_title = parsed_head
            .site
            .get("config")
            .and_then(|c| c.get("title"))
            .and_then(|t| t.as_str())
            .unwrap_or("")
            .to_string();
        let drafts = parsed_head
            .site
            .get("drafts")
            .and_then(|d| d.as_bool())
            .unwrap_or(false);

        let mut chars = CharSet::default();
        let mut lean_non_ascii = CharSet::default();
        for src in parsed_head.sources.values() {
            chars.note(&src.base_plain);
            chars.note(&src.head_html);
        }

        let shared_hl: Option<tbe_site::pages::SharedHighlighter> =
            highlighter.map(|hl| (hl.inner.clone(), hl.chars.clone()));
        let lean_chars = highlighter.map(|hl| hl.chars.clone());

        let py_problems: Vec<Bound<'_, PyAny>> = problems.try_iter()?.collect::<PyResult<_>>()?;
        let n = py_problems.len();

        let mut id_to_idx: rustc_hash::FxHashMap<String, usize> =
            rustc_hash::FxHashMap::with_capacity_and_hasher(n, Default::default());
        let mut ids: Vec<String> = Vec::with_capacity(n);
        let mut ranks: Vec<i64> = Vec::with_capacity(n);
        for (i, obj) in py_problems.iter().enumerate() {
            let pid: String = obj.getattr(intern!(py, "id"))?.extract()?;
            let rank: i64 = obj.getattr(intern!(py, "rank"))?.extract()?;
            id_to_idx.insert(pid.clone(), i);
            ids.push(pid);
            ranks.push(rank);
        }

        let extract_award = |a: &Bound<'_, PyAny>,
                             p_obj: &Bound<'_, PyAny>,
                             root: &str,
                             chars: &mut CharSet|
         -> PyResult<CatAward> {
            let contributor: String = a.getattr(intern!(py, "contributor"))?.extract()?;
            let github: String = a.getattr(intern!(py, "github"))?.extract()?;
            let agent: String = a.getattr(intern!(py, "agent"))?.extract()?;
            let model: String = a.getattr(intern!(py, "model"))?.extract()?;
            let agent_label: String = a.getattr(intern!(py, "agent_label"))?.extract()?;
            let lean_declaration: String = a.getattr(intern!(py, "lean_declaration"))?.extract()?;
            let forcing_declaration: String = a.getattr(intern!(py, "forcing_declaration"))?.extract()?;
            let is_half: bool = a.getattr(intern!(py, "is_half"))?.extract()?;
            let pr_url: String = a.getattr(intern!(py, "pr_url"))?.extract()?;
            let points_waived: bool = a.getattr(intern!(py, "points_waived"))?.extract()?;
            let date: String = a.getattr(intern!(py, "date"))?.extract()?;
            let notes: String = a.getattr(intern!(py, "notes"))?.extract()?;
            let negated: bool = a.getattr(intern!(py, "negated"))?.extract()?;
            let side: String = a.getattr(intern!(py, "side"))?.extract()?;
            let side_label: String = a.getattr(intern!(py, "side_label"))?.extract()?;
            let resolution_label: String = a.getattr(intern!(py, "resolution_label"))?.extract()?;
            chars.note(&notes);
            let lean_href: Option<String> = if let (Some(lib), Some(mpages)) = (lean_lib, &module_pages) {
                lib.decl_index.get(&lean_declaration).and_then(|&(mi, ii)| {
                    if let ParsedItem::Decl(d) = &lib.modules[mi].items[ii] {
                        Some(format!("{}{}#{}", root, mpages[mi], tbe_kernels::leanhl::fragment(&d.anchor)))
                    } else {
                        None
                    }
                })
            } else {
                sol_href_lookup.call1((a, root))?.extract()?
            };
            let award_points: Option<i64> = if points_waived {
                None
            } else {
                Some(p_obj.call_method1(intern!(py, "award_points"), (a,))?.extract()?)
            };
            Ok(CatAward {
                contributor,
                github,
                agent,
                model,
                agent_label,
                lean_declaration,
                lean_href,
                forcing_declaration,
                is_half,
                pr_url,
                points_waived,
                award_points,
                date,
                notes,
                negated,
                side,
                side_label,
                resolution_label,
            })
        };

        let mut cat_problems: Vec<CatProblem> = Vec::with_capacity(n);
        let mut follow_ups: rustc_hash::FxHashMap<usize, Vec<usize>> = Default::default();
        let mut merged_from: rustc_hash::FxHashMap<usize, Vec<(usize, bool)>> = Default::default();

        for (idx, p_obj) in py_problems.iter().enumerate() {
            let id = ids[idx].clone();
            let slug: String = p_obj.getattr(intern!(py, "slug"))?.extract()?;
            let page_path = format!("problems/{slug}.html");
            let root = "../".repeat(page_path.bytes().filter(|&b| b == b'/').count());
            let title: String = p_obj.getattr(intern!(py, "title"))?.extract()?;
            let domain: String = p_obj.getattr(intern!(py, "domain"))?.extract()?;
            let domain_label: String = p_obj.getattr(intern!(py, "domain_label"))?.extract()?;
            let provenance: String = p_obj.getattr(intern!(py, "provenance"))?.extract()?;
            let logical_type: String = p_obj.getattr(intern!(py, "logical_type"))?.extract()?;
            let tier: String = p_obj.getattr(intern!(py, "tier"))?.extract()?;
            let difficulty: String = p_obj.getattr(intern!(py, "difficulty"))?.extract()?;
            let difficulty_reason: String = p_obj.getattr(intern!(py, "difficulty_reason"))?.extract()?;
            let statement_prose: String = p_obj.getattr(intern!(py, "statement_prose"))?.extract()?;
            let standing_assumptions: Vec<String> =
                strings(&p_obj.getattr(intern!(py, "standing_assumptions"))?)?;
            let origin_authors: Vec<String> =
                strings(&p_obj.getattr(intern!(py, "origin_authors"))?)?;
            let source_id: String = p_obj.getattr(intern!(py, "source_id"))?.extract()?;
            let locator: String = p_obj.getattr(intern!(py, "locator"))?.extract()?;
            let axioms_or_forcing_note: String =
                p_obj.getattr(intern!(py, "axioms_or_forcing_note"))?.extract()?;
            let status_notes: String = p_obj.getattr(intern!(py, "status_notes"))?.extract()?;
            let literature_search: String = p_obj.getattr(intern!(py, "literature_search"))?.extract()?;
            let follow_up_to: String = p_obj.getattr(intern!(py, "follow_up_to"))?.extract()?;
            let lean_name: String = p_obj.getattr(intern!(py, "lean_name"))?.extract()?;
            let lean_module: String = p_obj.getattr(intern!(py, "lean_module"))?.extract()?;
            let lean_file: String = p_obj.getattr(intern!(py, "lean_file"))?.extract()?;
            let lean_line: i64 = p_obj.getattr(intern!(py, "lean_line"))?.extract()?;
            let state: String = p_obj.getattr(intern!(py, "state"))?.extract()?;
            let model_question: String = p_obj.getattr(intern!(py, "model_question"))?.extract()?;
            let points: i64 = p_obj.getattr(intern!(py, "points"))?.extract()?;
            let rating: i64 = p_obj.getattr(intern!(py, "rating"))?.extract()?;
            let paid: i64 = p_obj.getattr(intern!(py, "paid"))?.extract()?;
            let remaining_points: i64 = p_obj.getattr(intern!(py, "remaining_points"))?.extract()?;
            let points_waived: bool = p_obj.getattr(intern!(py, "points_waived"))?.extract()?;
            let legacy_points: Option<i64> = p_obj.getattr(intern!(py, "legacy_points"))?.extract()?;
            let merged_into_s: String = p_obj.getattr(intern!(py, "merged_into"))?.extract()?;
            let survivor_s: String = p_obj.getattr(intern!(py, "survivor"))?.extract()?;
            let survivor_sides: Vec<String> = strings(&p_obj.getattr(intern!(py, "survivor_sides"))?)?;

            chars.note(&title);
            chars.note(&domain_label);
            chars.note(&difficulty_reason);
            chars.note(&statement_prose);
            for a in &standing_assumptions {
                chars.note(a);
            }
            chars.note(&locator);
            chars.note(&axioms_or_forcing_note);
            chars.note(&status_notes);
            chars.note(&literature_search);

            let title_text_override = if title.contains('$') {
                Some(title_text_fn.call1((&title,))?.extract::<String>()?)
            } else {
                None
            };

            let parent_idx = if follow_up_to.is_empty() {
                None
            } else {
                let pi = id_to_idx.get(&follow_up_to).copied();
                if let Some(pidx) = pi {
                    follow_ups.entry(pidx).or_default().push(idx);
                }
                pi
            };
            let merged_into_idx = if merged_into_s.is_empty() {
                None
            } else {
                id_to_idx.get(&merged_into_s).copied()
            };
            let survivor_idx = if survivor_s.is_empty() {
                None
            } else {
                id_to_idx.get(&survivor_s).copied()
            };

            let awards_obj = p_obj.getattr(intern!(py, "awards"))?;
            let mut has_consistent_side = false;
            let mut award_objs: Vec<Bound<'_, PyAny>> = Vec::new();
            for a in awards_obj.try_iter()? {
                let a = a?;
                let is_eq: bool = a.getattr(intern!(py, "is_equivalence"))?.extract()?;
                if !is_eq {
                    let side: String = a.getattr(intern!(py, "side"))?.extract()?;
                    if side == "consistent" {
                        has_consistent_side = true;
                    }
                }
                award_objs.push(a);
            }
            let is_solved = state == "solved" || state == "merged";
            let solution = if is_solved && !award_objs.is_empty() {
                let last = award_objs.last().unwrap();
                let sol = extract_award(last, p_obj, &root, &mut chars)?;
                if let Some(midx) = merged_into_idx {
                    merged_from.entry(midx).or_default().push((idx, sol.negated));
                }
                Some(sol)
            } else {
                None
            };
            let mut half_awards = Vec::new();
            if model_question.is_empty() && !award_objs.is_empty() {
                for a in &award_objs {
                    let is_h: bool = a.getattr(intern!(py, "is_half"))?.extract()?;
                    if is_h {
                        half_awards.push(extract_award(a, p_obj, &root, &mut chars)?);
                    }
                }
            }

            let (lean_code, lean_namespace, lean_opens, lean_href) =
                if let (Some(lib), Some(mpages)) = (lean_lib, &module_pages) {
                    if let Some(&(mi, ii)) = lib.decl_index.get(&lean_name) {
                        if let ParsedItem::Decl(d) = &lib.modules[mi].items[ii] {
                            let mut code = d.statement.clone();
                            if let Some(ref prf) = d.proof {
                                code.push_str(prf);
                            }
                            let href = format!(
                                "{}{}#{}",
                                root,
                                mpages[mi],
                                tbe_kernels::leanhl::fragment(&d.anchor)
                            );
                            (code, d.namespace.clone(), d.opens.to_vec(), Some(href))
                        } else {
                            let raw: String = fallback_lean_src.call1((p_obj,))?.extract()?;
                            (raw, lean_module.clone(), Vec::new(), None)
                        }
                    } else {
                        let raw: String = fallback_lean_src.call1((p_obj,))?.extract()?;
                        (raw, lean_module.clone(), Vec::new(), None)
                    }
                } else {
                    let got = lean_decl_lookup.call1((&lean_name, &root))?;
                    if got.is_none() {
                        let raw: String = fallback_lean_src.call1((p_obj,))?.extract()?;
                        (raw, lean_module.clone(), Vec::new(), None)
                    } else {
                        let (code, ns, opens, href): (String, String, Vec<String>, String) =
                            got.extract()?;
                        (code, ns, opens, Some(href))
                    }
                };
            lean_non_ascii.note(&lean_code);

            cat_problems.push(CatProblem {
                id,
                page_path,
                title,
                title_text_override,
                domain,
                domain_label,
                provenance,
                logical_type,
                tier,
                difficulty,
                difficulty_reason,
                statement_prose,
                standing_assumptions,
                origin_authors,
                source_id,
                locator,
                axioms_or_forcing_note,
                status_notes,
                literature_search,
                follow_up_to,
                lean_name,
                lean_module,
                lean_file,
                lean_line,
                state,
                model_question,
                points,
                rating,
                paid,
                remaining_points,
                points_waived,
                legacy_points,
                has_consistent_side,
                merged_into_idx,
                survivor_idx,
                survivor_sides,
                parent_idx,
                solution,
                half_awards,
                lean_code,
                lean_namespace,
                lean_opens,
                lean_href,
            });
        }

        if let Some(ref lc) = lean_chars {
            if !lean_non_ascii.found.is_empty() {
                let s: String = lean_non_ascii.found.iter().copied().collect();
                learn_chars(py, lc, [s.as_str()])?;
            }
        }

        for children in follow_ups.values_mut() {
            children.sort_by(|&a, &b| (ranks[a], ids[a].as_str()).cmp(&(ranks[b], ids[b].as_str())));
        }

        let mut bonuses: rustc_hash::FxHashMap<usize, Vec<CatBonus>> = Default::default();
        for (k, v) in bonuses_by_id.iter() {
            let pid: String = k.extract()?;
            if let Some(&pidx) = id_to_idx.get(&pid) {
                let mut list = Vec::new();
                for b in v.try_iter()? {
                    let b = b?;
                    let points: i64 = b.getattr(intern!(py, "points"))?.extract()?;
                    let contributor: String = b.getattr(intern!(py, "contributor"))?.extract()?;
                    let model_s: String = b.getattr(intern!(py, "model"))?.extract()?;
                    let agent_s: String = b.getattr(intern!(py, "agent"))?.extract()?;
                    let labelled = !model_s.is_empty() || !agent_s.is_empty();
                    let agent_label: String = b.getattr(intern!(py, "agent_label"))?.extract()?;
                    let date: String = b.getattr(intern!(py, "date"))?.extract()?;
                    let note: String = b.getattr(intern!(py, "note"))?.extract()?;
                    list.push(CatBonus {
                        points,
                        contributor,
                        labelled,
                        agent_label,
                        date,
                        note,
                    });
                }
                if !list.is_empty() {
                    bonuses.insert(pidx, list);
                }
            }
        }

        let mut consequences: rustc_hash::FxHashMap<usize, Vec<CatAnswerGroup>> = Default::default();
        for (k, v) in consequences_by_id.iter() {
            let pid: String = k.extract()?;
            if let Some(&pidx) = id_to_idx.get(&pid) {
                let mut groups = Vec::new();
                for g in v.try_iter()? {
                    let (positive, tgts): (bool, Bound<'_, PyAny>) = g?.extract()?;
                    let mut targets = Vec::new();
                    for t in tgts.try_iter()? {
                        let (other_id, negative, equivalent, steps): (
                            String,
                            bool,
                            bool,
                            Vec<(String, String, String)>,
                        ) = t?.extract()?;
                        if let Some(&oidx) = id_to_idx.get(&other_id) {
                            targets.push(CatAnswerTarget {
                                other_idx: oidx,
                                negative,
                                equivalent,
                                steps,
                            });
                        }
                    }
                    if !targets.is_empty() {
                        groups.push(CatAnswerGroup { positive, targets });
                    }
                }
                if !groups.is_empty() {
                    consequences.insert(pidx, groups);
                }
            }
        }

        {
            let mut table_chars = parsed_head.notation.chars.write().unwrap();
            let mut buf = [0u8; 4];
            for c in chars.found {
                if table_chars.contains_key(&c) {
                    continue;
                }
                let s = PyString::new(py, c.encode_utf8(&mut buf));
                let alnum: bool = s.call_method0("isalnum")?.extract()?;
                let alpha: bool = s.call_method0("isalpha")?.extract()?;
                table_chars.insert(c, alnum as u8 + 2 * alpha as u8);
            }
        }

        for p in &mut cat_problems {
            if p.title_text_override.is_none()
                && p.title.contains('^')
                && tbe_site::notation::notation_text(
                    &parsed_head.notation,
                    &parsed_head.scripts,
                    &p.title,
                )
                .is_none()
            {
                p.title_text_override = Some(title_text_fn.call1((&p.title,))?.extract::<String>()?);
            }
        }

        let site = CatalogueSite {
            site_title,
            drafts,
            site_json: parsed_head.site,
            mathjax: tbe_site::engine::MathJax {
                config_script: parsed_head.mathjax.config_script,
                src: parsed_head.mathjax.src,
                vendored: parsed_head.mathjax.vendored,
                sri: parsed_head.mathjax.sri,
            },
            tables: parsed_head.notation,
            scripts: parsed_head.scripts,
            points_per_bit: parsed_head.points_per_bit,
            tier_descriptions: parsed_head.tier_descriptions,
            side_labels: parsed_head.side_labels,
            state_labels: parsed_head.state_labels,
            type_slugs: parsed_head.type_slugs,
            provenance_labels: parsed_head.provenance_labels,
            sources: parsed_head.sources,
            problems: cat_problems,
            follow_ups,
            merged_from,
            bonuses,
            consequences,
            highlighter: shared_hl,
        };

        Ok(PyCataloguePages {
            site: Mutex::new(Some(site)),
        })
    }

    #[pyo3(signature = (templates, out, resources, host, site_error, check_scan=false, compact_links=0, max_threads=0, scan_factory=None))]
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
        max_threads: usize,
        scan_factory: Option<ScanFactory>,
    ) -> PyResult<Py<PyAny>> {
        let site = self.site.lock().unwrap().take().ok_or_else(|| {
            pyo3::exceptions::PyRuntimeError::new_err("the catalogue pages were rendered already")
        })?;
        let prof = tbe_site::engine::rust_profile_enabled();
        if prof {
            let _ = tbe_site::engine::take_io_scan_profile_ns();
        }
        let host = PyHost {
            obj: host,
            lock: Mutex::new(()),
            error: Mutex::new(None),
        };
        let mut t_render = 0.0f64;
        let mut t_compact = 0.0f64;
        let result = py.detach(|| {
            let tr0 = std::time::Instant::now();
            let written = site.render(&templates, &out, resources, &host, check_scan, compact_links, max_threads)?;
            let tr1 = std::time::Instant::now();
            t_render = (tr1 - tr0).as_secs_f64();
            let packed = compact_and_pack_written(written, compact_links, None, false);
            t_compact = tr1.elapsed().as_secs_f64();
            Ok::<_, RenderError>(packed)
        });
        if let Some(e) = host.error.lock().unwrap().take() {
            return Err(e);
        }
        let tp2 = std::time::Instant::now();
        let res = match result {
            Ok(pages) => prepacked_pages_to_scans(py, pages, scan_factory.as_ref()),
            Err(RenderError::Host(m)) => Err(pyo3::exceptions::PyRuntimeError::new_err(m)),
            Err(RenderError::Site(m)) => Err(PyErr::from_value(site_error.call1((m,))?)),
        };
        if prof {
            let (w_ns, s_ns) = tbe_site::engine::take_io_scan_profile_ns();
            eprintln!(
                "[rust-prof] catalogue: render_wall={:.3}s (write_cpu={:.3}s scan_cpu={:.3}s) compact={:.3}s py_scans={:.3}s",
                t_render, w_ns as f64 / 1e9, s_ns as f64 / 1e9, t_compact, tp2.elapsed().as_secs_f64()
            );
        }
        res
    }
}

/// Native parallel renderer for all theorem pages (`tbe_site::theorem::TheoremSite`).
#[pyclass(name = "TheoremPages", module = "topology_by_example._query")]
pub struct PyTheoremPages {
    site: Mutex<Option<tbe_site::theorem::TheoremSite>>,
}

#[pymethods]
impl PyTheoremPages {
    #[new]
    #[pyo3(signature = (head, theorems, content_root, listed_ops, see_lean_hrefs, title_overrides, statement_overrides, consequences_by_id, impossible_by_id, cited_by_id, references_by_id, cell_table, example_table, content_url_map=None))]
    #[allow(clippy::too_many_arguments)]
    fn new(
        py: Python<'_>,
        head: &str,
        theorems: &Bound<'_, PyAny>,
        content_root: &str,
        listed_ops: &Bound<'_, pyo3::types::PySet>,
        see_lean_hrefs: &Bound<'_, PyDict>,
        title_overrides: &Bound<'_, PyDict>,
        statement_overrides: &Bound<'_, PyDict>,
        consequences_by_id: &Bound<'_, PyDict>,
        impossible_by_id: &Bound<'_, PyDict>,
        cited_by_id: &Bound<'_, PyDict>,
        references_by_id: &Bound<'_, PyDict>,
        cell_table: Option<PyRef<'_, crate::site_cells::PyCellTable>>,
        example_table: Option<PyRef<'_, crate::site_cells::PyExampleTable>>,
        content_url_map: Option<PyRef<'_, PyContentUrlMap>>,
    ) -> PyResult<Self> {
        use pyo3::exceptions::PyValueError;
        use pyo3::intern;
        use rustc_hash::{FxHashMap, FxHashSet};
        use tbe_site::theorem::{
            TheoremSite, ThmCitedGroup, ThmHead, ThmImpossible, ThmKind, ThmRecord,
        };

        let parsed_head: ThmHead = serde_json::from_str(head)
            .map_err(|e| PyValueError::new_err(format!("invalid TheoremPages head JSON: {e}")))?;

        let site_title = parsed_head
            .site
            .get("config")
            .and_then(|c| c.get("title"))
            .and_then(|t| t.as_str())
            .unwrap_or("")
            .to_string();
        let drafts = parsed_head
            .site
            .get("drafts")
            .and_then(|v| v.as_bool())
            .unwrap_or(false);

        let mut prop_index: FxHashMap<String, u32> = FxHashMap::default();
        let mut prop_links: FxHashMap<String, String> = FxHashMap::default();
        let mut prop_words_linked = Vec::with_capacity(parsed_head.properties.len());
        let mut prop_words_plain = Vec::with_capacity(parsed_head.properties.len());
        for (i, p) in parsed_head.properties.into_iter().enumerate() {
            prop_index.insert(p.id.clone(), i as u32);
            prop_links.insert(p.id, p.link_html);
            prop_words_linked.push(p.words_linked.into());
            prop_words_plain.push(p.words_plain.into());
        }

        let mut cond_index: FxHashMap<String, u32> = FxHashMap::default();
        let mut cond_words = Vec::with_capacity(parsed_head.conditions.len());
        for (i, c) in parsed_head.conditions.into_iter().enumerate() {
            cond_index.insert(c.id, i as u32);
            cond_words.push(c.words.into());
        }

        let (ct_arc, ct_root) = match &cell_table {
            Some(ct) => {
                let root_num = ct.warm_derived_root(py, "../")?;
                (Some(ct.table()), root_num)
            }
            None => (None, 0),
        };
        let (et_arc, et_studies, et_root) = match &example_table {
            Some(et) => {
                let root_num = et.warm_root(py, "../")?;
                (Some(et.table()), et.studies(), root_num)
            }
            None => (None, Vec::new(), 0),
        };

        let parse_role = |r: Option<&str>| -> PyResult<u8> {
            match r {
                None | Some("result") => Ok(0),
                Some(s) if s.starts_with("arg") => s[3..]
                    .parse::<u8>()
                    .map_err(|e| PyValueError::new_err(format!("bad role {s}: {e}"))),
                Some(s) => Err(PyValueError::new_err(format!("bad role {s}"))),
            }
        };

        let root_prefix = format!("{}/", content_root.trim_end_matches('/'));
        let mut records: Vec<ThmRecord> = Vec::with_capacity(theorems.len().unwrap_or(0));
        let content_url = match content_url_map {
            Some(m) => m.map.clone(),
            None => Arc::new(parsed_head.content_url),
        };

        let id_attr = intern!(py, "id");
        let kind_attr = intern!(py, "kind");
        let path_attr = intern!(py, "path");
        let name_attr = intern!(py, "name");
        let body_attr = intern!(py, "body");
        let status_attr = intern!(py, "status");
        let axioms_attr = intern!(py, "axioms");
        let operator_attr = intern!(py, "operator");
        let concerns_attr = intern!(py, "concerns");
        let properties_attr = intern!(py, "properties");
        let operators_attr = intern!(py, "operators");
        let conditions_attr = intern!(py, "conditions");
        let hypotheses_attr = intern!(py, "hypotheses");
        let conclusion_attr = intern!(py, "conclusion");
        let rule_attr = intern!(py, "rule");
        let rule_property_attr = intern!(py, "rule_property");
        let clauses_attr = intern!(py, "clauses");

        let has_see_lean = !see_lean_hrefs.is_empty();
        let has_title_ov = !title_overrides.is_empty();
        let has_stmt_ov = !statement_overrides.is_empty();
        let has_conseq = !consequences_by_id.is_empty();
        let has_imp = !impossible_by_id.is_empty();
        let has_cited = !cited_by_id.is_empty();
        let has_refs = !references_by_id.is_empty();

        for item in theorems.try_iter()? {
            let t = item?;
            let id_obj = t.getattr(id_attr)?;
            let id_str = id_obj.cast::<PyString>()?.to_str()?;
            let id = id_str.to_owned();
            let kind_obj = t.getattr(kind_attr)?;
            let kind = match kind_obj.cast::<PyString>()?.to_str()? {
                "implication" => ThmKind::Implication,
                "transfer" => ThmKind::Transfer,
                "characterisation" => ThmKind::Characterisation,
                _ => ThmKind::General,
            };
            let page_path = format!("theorems/{id}.html");

            let path_obj = t.getattr(path_attr)?;
            let path: String = path_obj.str()?.extract()?;
            let (body_name, base_rel) = if let Some(rest) = path.strip_prefix(&root_prefix) {
                let base = match rest.rfind('/') {
                    Some(k) => rest[..k].to_string(),
                    None => String::new(),
                };
                (rest.to_string(), base)
            } else {
                (path.clone(), "theorems".to_string())
            };

            let name_raw: String = t.getattr(name_attr)?.cast::<PyString>()?.to_str()?.to_owned();
            let body: String = t.getattr(body_attr)?.cast::<PyString>()?.to_str()?.to_owned();
            let status: String = t.getattr(status_attr)?.cast::<PyString>()?.to_str()?.to_owned();
            let axioms: Vec<String> = t.getattr(axioms_attr)?.extract()?;
            let operator: Option<String> = t.getattr(operator_attr)?.extract()?;

            let mut concerns_props = Vec::new();
            let mut concerns_ops = Vec::new();
            let mut has_concerns_ops_raw = false;
            if kind == ThmKind::General {
                let concerns_obj = t.getattr(concerns_attr)?;
                if let Ok(d) = concerns_obj.cast::<PyDict>() {
                    if let Some(ps) = d.get_item(properties_attr)? {
                        concerns_props = ps.extract()?;
                    }
                    if let Some(ops) = d.get_item(operators_attr)? {
                        let raw_ops: Vec<String> = ops.extract()?;
                        has_concerns_ops_raw = !raw_ops.is_empty();
                        for o in raw_ops {
                            if listed_ops.contains(&o)? {
                                concerns_ops.push(o);
                            }
                        }
                    }
                }
            }

            let see_lean_href: Option<String> = if has_see_lean {
                see_lean_hrefs.get_item(&id_obj)?.map(|v| v.extract()).transpose()?
            } else {
                None
            };
            let title_text_override: Option<String> = if has_title_ov {
                title_overrides.get_item(&id_obj)?.map(|v| v.extract()).transpose()?
            } else {
                None
            };
            let mut statement_override: Option<String> = if has_stmt_ov {
                statement_overrides.get_item(&id_obj)?.map(|v| v.extract()).transpose()?
            } else {
                None
            };
            let consequences_html: Option<String> = if has_conseq {
                consequences_by_id.get_item(&id_obj)?.map(|v| v.extract()).transpose()?
            } else {
                None
            };

            let mut hypotheses = Vec::new();
            let mut conditions = Vec::new();
            let mut conclusion = None;
            let mut rule: Option<String> = None;
            let mut rule_property: Option<u32> = None;
            let mut clauses = Vec::new();

            if statement_override.is_none() {
                match kind {
                    ThmKind::Implication => {
                        let conds_obj = t.getattr(conditions_attr)?;
                        if conds_obj.len().unwrap_or(0) > 0 {
                            let raw_conds: Vec<(Option<String>, String)> = conds_obj.extract()?;
                            for (r, cid) in raw_conds {
                                let role = parse_role(r.as_deref())?;
                                let &cidx = cond_index.get(&cid).ok_or_else(|| {
                                    PyValueError::new_err(format!("unknown condition {cid}"))
                                })?;
                                conditions.push((role, cidx));
                            }
                        }
                        let hyps_obj = t.getattr(hypotheses_attr)?;
                        if let Ok(htup) = hyps_obj.cast::<PyTuple>() {
                            hypotheses.reserve(htup.len());
                            for h_item in htup.iter() {
                                let pair = h_item.cast::<PyTuple>()?;
                                let pid = pair.get_item(0)?;
                                let pid_s = pid.cast::<PyString>()?.to_str()?;
                                let val: bool = pair.get_item(1)?.extract()?;
                                let &pidx = prop_index.get(pid_s).ok_or_else(|| {
                                    PyValueError::new_err(format!("unknown property {pid_s}"))
                                })?;
                                hypotheses.push((pidx, val));
                            }
                        } else {
                            let raw_hyps: Vec<(String, bool)> = hyps_obj.extract()?;
                            for (pid, val) in raw_hyps {
                                let &pidx = prop_index.get(&pid).ok_or_else(|| {
                                    PyValueError::new_err(format!("unknown property {pid}"))
                                })?;
                                hypotheses.push((pidx, val));
                            }
                        }
                        let concl_obj = t.getattr(conclusion_attr)?;
                        if !concl_obj.is_none() {
                            if let Ok(pair) = concl_obj.cast::<PyTuple>() {
                                let pid_obj = pair.get_item(0)?;
                                let pid_s = pid_obj.cast::<PyString>()?.to_str()?;
                                let val: bool = pair.get_item(1)?.extract()?;
                                let &pidx = prop_index.get(pid_s).ok_or_else(|| {
                                    PyValueError::new_err(format!("unknown property {pid_s}"))
                                })?;
                                conclusion = Some((pidx, val));
                            } else {
                                let (pid, val): (String, bool) = concl_obj.extract()?;
                                let &pidx = prop_index.get(&pid).ok_or_else(|| {
                                    PyValueError::new_err(format!("unknown property {pid}"))
                                })?;
                                conclusion = Some((pidx, val));
                            }
                        }
                    }
                    ThmKind::Transfer => {
                        let conds_obj = t.getattr(conditions_attr)?;
                        if conds_obj.len().unwrap_or(0) > 0 {
                            let raw_conds: Vec<(Option<String>, String)> = conds_obj.extract()?;
                            for (r, cid) in raw_conds {
                                let role = parse_role(r.as_deref())?;
                                let &cidx = cond_index.get(&cid).ok_or_else(|| {
                                    PyValueError::new_err(format!("unknown condition {cid}"))
                                })?;
                                conditions.push((role, cidx));
                            }
                        }
                        rule = t.getattr(rule_attr)?.extract()?;
                        if rule.is_some() {
                            let rp_obj = t.getattr(rule_property_attr)?;
                            let rp = rp_obj.cast::<PyString>()?.to_str()?;
                            let &pidx = prop_index.get(rp).ok_or_else(|| {
                                PyValueError::new_err(format!("unknown property {rp}"))
                            })?;
                            rule_property = Some(pidx);
                        } else {
                            let raw_clauses: Vec<Vec<(Option<String>, String, bool)>> =
                                t.getattr(clauses_attr)?.extract()?;
                            for cl in raw_clauses {
                                let mut out_cl = Vec::with_capacity(cl.len());
                                for (r, pid, val) in cl {
                                    let role = parse_role(r.as_deref())?;
                                    let &pidx = prop_index.get(&pid).ok_or_else(|| {
                                        PyValueError::new_err(format!("unknown property {pid}"))
                                    })?;
                                    out_cl.push((role, pidx, val));
                                }
                                clauses.push(out_cl);
                            }
                        }
                    }
                    ThmKind::Characterisation => {
                        statement_override = statement_override.take();
                    }
                    ThmKind::General => {}
                }
            }

            let impossible: Vec<ThmImpossible> = if has_imp {
                match impossible_by_id.get_item(&id_obj)? {
                    Some(v) => {
                        let raw: Vec<(String, Vec<String>)> = v.extract()?;
                        raw.into_iter()
                            .map(|(slice_link, entries)| ThmImpossible { slice_link, entries })
                            .collect()
                    }
                    None => Vec::new(),
                }
            } else {
                Vec::new()
            };
            let cited: Vec<ThmCitedGroup> = if has_cited {
                match cited_by_id.get_item(&id_obj)? {
                    Some(v) => {
                        let raw: Vec<(String, Vec<(String, String)>)> = v.extract()?;
                        raw.into_iter()
                            .map(|(heading, places)| ThmCitedGroup { heading, places })
                            .collect()
                    }
                    None => Vec::new(),
                }
            } else {
                Vec::new()
            };
            let references: Vec<String> = if has_refs {
                match references_by_id.get_item(&id_obj)? {
                    Some(v) => v.extract()?,
                    None => Vec::new(),
                }
            } else {
                Vec::new()
            };

            let derived_thm_idx = cell_table.as_ref().and_then(|ct| ct.derived_theorem_idx(&id));
            let example_thm_idx = example_table.as_ref().and_then(|et| et.theorem_idx(&id));

            records.push(ThmRecord {
                id,
                page_path,
                kind,
                path,
                body_name,
                base_rel,
                name_raw,
                title_text_override,
                name_html_override: None,
                body,
                status,
                axioms,
                operator,
                concerns_props,
                concerns_ops,
                has_concerns_ops_raw,
                see_lean_href,
                hypotheses,
                conditions,
                conclusion,
                rule,
                rule_property,
                clauses,
                statement_override,
                consequences_html,
                impossible,
                cited,
                references,
                derived_thm_idx,
                example_thm_idx,
            });
        }

        let valid_tex: FxHashSet<String> = parsed_head.valid_tex.into_iter().collect();
        let site = TheoremSite {
            site_title,
            drafts,
            site_json: parsed_head.site,
            mathjax: tbe_site::engine::MathJax {
                config_script: parsed_head.mathjax.config_script,
                src: parsed_head.mathjax.src,
                vendored: parsed_head.mathjax.vendored,
                sri: parsed_head.mathjax.sri,
            },
            axioms: parsed_head.axioms,
            operators: parsed_head.operators,
            prop_links,
            prop_words_linked,
            prop_words_plain,
            cond_words,
            slices: parsed_head.slices,
            draft_html: parsed_head.draft_html,
            content_url,
            valid_tex,
            theorems: records,
            cell_table: ct_arc,
            cell_root: ct_root,
            example_table: et_arc,
            example_studies: et_studies,
            example_root: et_root,
        };

        Ok(PyTheoremPages {
            site: Mutex::new(Some(site)),
        })
    }

    #[pyo3(signature = (templates, out, resources, host, site_error, check_scan=false, compact_links=0, max_threads=0, scan_factory=None))]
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
        max_threads: usize,
        scan_factory: Option<ScanFactory>,
    ) -> PyResult<(Py<PyAny>, Vec<(String, String)>)> {
        let site = self.site.lock().unwrap().take().ok_or_else(|| {
            pyo3::exceptions::PyRuntimeError::new_err("the theorem pages were rendered already")
        })?;
        let prof = tbe_site::engine::rust_profile_enabled();
        if prof {
            let _ = tbe_site::engine::take_io_scan_profile_ns();
        }
        let host = PyHost {
            obj: host,
            lock: Mutex::new(()),
            error: Mutex::new(None),
        };
        let mut t_render = 0.0f64;
        let mut t_compact = 0.0f64;
        let result = py.detach(|| {
            let tr0 = std::time::Instant::now();
            let (written, excluded) = site.render(&templates, &out, resources, &host, check_scan, compact_links, max_threads)?;
            let tr1 = std::time::Instant::now();
            t_render = (tr1 - tr0).as_secs_f64();
            let packed = compact_and_pack_written(written, compact_links, None, compact_links == 2 && !check_scan);
            t_compact = tr1.elapsed().as_secs_f64();
            Ok::<_, RenderError>((packed, excluded))
        });
        if let Some(e) = host.error.lock().unwrap().take() {
            return Err(e);
        }
        let tp2 = std::time::Instant::now();
        let res = match result {
            Ok((pages, excluded)) => Ok((prepacked_pages_to_scans(py, pages, scan_factory.as_ref())?, excluded)),
            Err(RenderError::Host(m)) => Err(pyo3::exceptions::PyRuntimeError::new_err(m)),
            Err(RenderError::Site(m)) => Err(PyErr::from_value(site_error.call1((m,))?)),
        };
        if prof {
            let (w_ns, s_ns) = tbe_site::engine::take_io_scan_profile_ns();
            eprintln!(
                "[rust-prof] theorem: render_wall={:.3}s (write_cpu={:.3}s scan_cpu={:.3}s) compact={:.3}s py_scans={:.3}s",
                t_render, w_ns as f64 / 1e9, s_ns as f64 / 1e9, t_compact, tp2.elapsed().as_secs_f64()
            );
        }
        res
    }
}

/// Native parallel renderer for standalone space pages (`tbe_site::space::SpaceSite`).
#[pyclass(name = "SpacePages", module = "topology_by_example._query")]
pub struct PySpacePages {
    site: Mutex<Option<tbe_site::space::SpaceSite>>,
}

#[pymethods]
impl PySpacePages {
    #[new]
    #[pyo3(signature = (head, spaces, space_meta, cardinal_rows, value_lean_hrefs, content_root, cell_table, example_table, content_url_map=None))]
    #[allow(clippy::too_many_arguments)]
    fn new(
        py: Python<'_>,
        head: &str,
        spaces: &Bound<'_, PyAny>,
        space_meta: &Bound<'_, PyList>,
        cardinal_rows: Vec<String>,
        value_lean_hrefs: &Bound<'_, PyDict>,
        content_root: &str,
        cell_table: PyRef<'_, crate::site_cells::PyCellTable>,
        example_table: Option<PyRef<'_, crate::site_cells::PyExampleTable>>,
        content_url_map: Option<PyRef<'_, PyContentUrlMap>>,
    ) -> PyResult<Self> {
        use pyo3::exceptions::PyValueError;
        use pyo3::intern;
        use rustc_hash::FxHashSet;
        use tbe_site::cells;
        use tbe_site::space::{
            SpaceCardinals, SpaceHead, SpaceHow, SpaceOwnEntry, SpaceRecord, SpaceResult,
            SpaceSite, SpaceUseExample, SpaceUses, SpaceValueBody,
        };

        let parsed_head: SpaceHead = serde_json::from_str(head)
            .map_err(|e| PyValueError::new_err(format!("invalid SpacePages head JSON: {e}")))?;

        let site_title = parsed_head
            .site
            .get("config")
            .and_then(|c| c.get("title"))
            .and_then(|t| t.as_str())
            .unwrap_or("")
            .to_string();
        let drafts = parsed_head
            .site
            .get("drafts")
            .and_then(|v| v.as_bool())
            .unwrap_or(false);

        let ct_arc = cell_table.table();
        let (et_arc, et_root) = match &example_table {
            Some(et) => {
                let root_num = et.warm_root(py, "../")?;
                (Some(et.table()), root_num)
            }
            None => (None, 0),
        };

        let root_prefix = format!("{}/", content_root.trim_end_matches('/'));
        let rel_paths = |path: &str, fallback_base: &str| -> (String, String) {
            if let Some(rest) = path.strip_prefix(&root_prefix) {
                let base = match rest.rfind('/') {
                    Some(k) => rest[..k].to_string(),
                    None => String::new(),
                };
                (rest.to_string(), base)
            } else {
                (path.to_string(), fallback_base.to_string())
            }
        };

        let content_url = match content_url_map {
            Some(m) => m.map.clone(),
            None => Arc::new(parsed_head.content_url),
        };
        let count = space_meta.len();
        let mut records: Vec<SpaceRecord> = Vec::with_capacity(count);
        let mut warm_specs: Vec<(u32, Vec<u32>)> = Vec::with_capacity(count);

        let id_attr = intern!(py, "id");
        let path_attr = intern!(py, "path");
        let body_attr = intern!(py, "body");
        let values_attr = intern!(py, "values");
        let results_attr = intern!(py, "results");

        // Pre-extract value_lean_hrefs into a pure-Rust FxHashMap once so the inner loop
        // does zero PyString allocations or Python dict lookups.
        let mut vlh_map: rustc_hash::FxHashMap<String, String> =
            rustc_hash::FxHashMap::with_capacity_and_hasher(value_lean_hrefs.len(), Default::default());
        {
            let mut pos: pyo3::ffi::Py_ssize_t = 0;
            let mut kptr: *mut pyo3::ffi::PyObject = std::ptr::null_mut();
            let mut vptr: *mut pyo3::ffi::PyObject = std::ptr::null_mut();
            let dptr = value_lean_hrefs.as_ptr();
            unsafe {
                while pyo3::ffi::PyDict_Next(dptr, &mut pos, &mut kptr, &mut vptr) != 0 {
                    let mut klen: pyo3::ffi::Py_ssize_t = 0;
                    let ks = pyo3::ffi::PyUnicode_AsUTF8AndSize(kptr, &mut klen);
                    let mut vlen: pyo3::ffi::Py_ssize_t = 0;
                    let vs = pyo3::ffi::PyUnicode_AsUTF8AndSize(vptr, &mut vlen);
                    if !ks.is_null() && !vs.is_null() {
                        let kstr = std::str::from_utf8_unchecked(std::slice::from_raw_parts(ks as *const u8, klen as usize));
                        let vstr = std::str::from_utf8_unchecked(std::slice::from_raw_parts(vs as *const u8, vlen as usize));
                        vlh_map.insert(kstr.to_owned(), vstr.to_owned());
                    }
                }
            }
        }

        let mut key_buf = String::with_capacity(96);
        let mut sp_val_map: rustc_hash::FxHashMap<u32, SpaceValueBody> = Default::default();
        let mut sh_map: rustc_hash::FxHashMap<u32, String> = Default::default();
        let mut vr_map: rustc_hash::FxHashMap<u32, String> = Default::default();
        let mut path_cache: rustc_hash::FxHashMap<usize, (String, String, String)> =
            rustc_hash::FxHashMap::with_capacity_and_hasher(count, Default::default());
        let mut extract_space_path = |obj: &Bound<'_, PyAny>| -> PyResult<(String, String, String)> {
            let p_obj = obj.getattr(path_attr)?;
            let ptr = p_obj.as_ptr() as usize;
            if let Some(cached) = path_cache.get(&ptr) {
                return Ok(cached.clone());
            }
            let p: String = p_obj.str()?.extract()?;
            let (bn, br) = rel_paths(&p, "spaces");
            let entry = (p, bn, br);
            path_cache.insert(ptr, entry.clone());
            Ok(entry)
        };

        for (sp_obj, meta_obj) in spaces.try_iter()?.zip(space_meta.iter()) {
            let sp = sp_obj?;
            let meta = meta_obj.cast::<PyTuple>()?;

            let id: String = sp.getattr(id_attr)?.extract()?;
            let page_path = format!("spaces/{id}.html");

            let space_idx = cell_table
                .space_idx(&id)
                .ok_or_else(|| PyValueError::new_err(format!("space {id} not in CellTable")))?;

            let sp_body: String = sp.getattr(body_attr)?.cast::<PyString>()?.to_str()?.to_owned();
            let (sp_path, sp_body_name, sp_base_rel) = if sp_body.trim().is_empty() {
                (String::new(), String::new(), String::new())
            } else {
                extract_space_path(&sp)?
            };

            let title_text: String = meta.get_item(0)?.extract()?;
            let name_html: String = meta.get_item(1)?.extract()?;
            let aliases_html: Vec<String> = meta.get_item(2)?.extract()?;
            let construction_html: Option<String> = meta.get_item(3)?.extract()?;
            let requirements: Vec<String> = meta.get_item(4)?.extract()?;
            let see_lean_html: Option<String> = meta.get_item(5)?.extract()?;

            let cardinals: Option<SpaceCardinals> = {
                let c_obj = meta.get_item(6)?;
                if c_obj.is_none() {
                    None
                } else {
                    let (raw, row_ids, tail): (bool, Vec<u32>, Option<String>) = c_obj.extract()?;
                    Some(SpaceCardinals { raw, row_ids, tail })
                }
            };

            let chars_html: Vec<String> = meta.get_item(7)?.extract()?;

            // Results
            let sp_results_obj = sp.getattr(results_attr)?;
            let sp_results_dict = sp_results_obj.cast::<PyDict>()?;
            let results_meta_obj = meta.get_item(8)?;
            let results_meta_list = results_meta_obj.cast::<PyList>()?;
            let mut results: Vec<SpaceResult> = Vec::with_capacity(results_meta_list.len());
            if !results_meta_list.is_empty() {
                for ((_rk, rv), rm) in sp_results_dict.iter().zip(results_meta_list.iter()) {
                    let (anchor, r_name, r_status, r_axioms, r_lean, r_used, r_refs): (
                        String,
                        String,
                        String,
                        Vec<String>,
                        Option<String>,
                        String,
                        String,
                    ) = rm.extract()?;
                    let r_body: String = rv.getattr(body_attr)?.cast::<PyString>()?.to_str()?.to_owned();
                    let (r_path, r_body_name, r_base_rel) = if r_body.trim().is_empty() {
                        (String::new(), String::new(), String::new())
                    } else {
                        extract_space_path(&rv)?
                    };
                    results.push(SpaceResult {
                        anchor,
                        name_html: r_name,
                        status_html: r_status,
                        axioms: r_axioms,
                        see_lean_html: r_lean,
                        body: r_body,
                        path: r_path,
                        body_name: r_body_name,
                        base_rel: r_base_rel,
                        used_in_html: r_used,
                        references_html: r_refs,
                    });
                }
            }

            // Values + own proof sections
            let sp_values_obj = sp.getattr(values_attr)?;
            let sp_values_dict = sp_values_obj.cast::<PyDict>()?;

            let special_hows_obj = meta.get_item(9)?;
            sh_map.clear();
            if !special_hows_obj.is_none() {
                let sh_dict = special_hows_obj.cast::<PyDict>()?;
                let mut pos: pyo3::ffi::Py_ssize_t = 0;
                let mut kptr: *mut pyo3::ffi::PyObject = std::ptr::null_mut();
                let mut vptr: *mut pyo3::ffi::PyObject = std::ptr::null_mut();
                unsafe {
                    while pyo3::ffi::PyDict_Next(sh_dict.as_ptr(), &mut pos, &mut kptr, &mut vptr) != 0 {
                        let mut klen: pyo3::ffi::Py_ssize_t = 0;
                        let ks = pyo3::ffi::PyUnicode_AsUTF8AndSize(kptr, &mut klen);
                        let mut vlen: pyo3::ffi::Py_ssize_t = 0;
                        let vs = pyo3::ffi::PyUnicode_AsUTF8AndSize(vptr, &mut vlen);
                        if !ks.is_null() && !vs.is_null() {
                            let kstr = std::str::from_utf8_unchecked(std::slice::from_raw_parts(ks as *const u8, klen as usize));
                            if let Some(pidx) = cell_table.property_idx(kstr) {
                                let vstr = std::str::from_utf8_unchecked(std::slice::from_raw_parts(vs as *const u8, vlen as usize));
                                sh_map.insert(pidx, vstr.to_owned());
                            }
                        }
                    }
                }
            }

            let value_refs_obj = meta.get_item(10)?;
            vr_map.clear();
            if !value_refs_obj.is_none() {
                let vr_dict = value_refs_obj.cast::<PyDict>()?;
                let mut pos: pyo3::ffi::Py_ssize_t = 0;
                let mut kptr: *mut pyo3::ffi::PyObject = std::ptr::null_mut();
                let mut vptr: *mut pyo3::ffi::PyObject = std::ptr::null_mut();
                unsafe {
                    while pyo3::ffi::PyDict_Next(vr_dict.as_ptr(), &mut pos, &mut kptr, &mut vptr) != 0 {
                        let mut klen: pyo3::ffi::Py_ssize_t = 0;
                        let ks = pyo3::ffi::PyUnicode_AsUTF8AndSize(kptr, &mut klen);
                        let mut vlen: pyo3::ffi::Py_ssize_t = 0;
                        let vs = pyo3::ffi::PyUnicode_AsUTF8AndSize(vptr, &mut vlen);
                        if !ks.is_null() && !vs.is_null() {
                            let kstr = std::str::from_utf8_unchecked(std::slice::from_raw_parts(ks as *const u8, klen as usize));
                            if let Some(pidx) = cell_table.property_idx(kstr) {
                                let vstr = std::str::from_utf8_unchecked(std::slice::from_raw_parts(vs as *const u8, vlen as usize));
                                vr_map.insert(pidx, vstr.to_owned());
                            }
                        }
                    }
                }
            }

            // Iterate sp.values ONCE (~10 entries per space instead of 312 lookups per space).
            sp_val_map.clear();
            if !sp_values_dict.is_empty() {
                for (vk, v_obj) in sp_values_dict.iter() {
                    let pid = vk.cast::<PyString>()?.to_str()?;
                    if let Some(pidx) = cell_table.property_idx(pid) {
                        let v_body: String = v_obj.getattr(body_attr)?.cast::<PyString>()?.to_str()?.to_owned();
                        let (v_path, v_body_name, v_base_rel) = if v_body.trim().is_empty() {
                            (String::new(), String::new(), String::new())
                        } else {
                            extract_space_path(&v_obj)?
                        };
                        let refs_html = vr_map.remove(&pidx).unwrap_or_default();
                        sp_val_map.insert(
                            pidx,
                            SpaceValueBody {
                                body: v_body,
                                path: v_path,
                                body_name: v_body_name,
                                base_rel: v_base_rel,
                                refs_html,
                            },
                        );
                    }
                }
            }

            let mut own: Vec<SpaceOwnEntry> = Vec::new();
            let mut how_places: Vec<u32> = Vec::new();
            let has_sh = !sh_map.is_empty();
            let has_vals = !sp_val_map.is_empty();
            for (place, p) in ct_arc.sections(space_idx).enumerate() {
                let cell = ct_arc.cell(space_idx, p);
                let how = if has_sh {
                    if let Some(html) = sh_map.remove(&p) {
                        SpaceHow::Custom(html)
                    } else if cell.flags & cells::ASSERTED != 0 {
                        key_buf.clear();
                        key_buf.push_str(&id);
                        key_buf.push('/');
                        key_buf.push_str(cell_table.property_name(p));
                        SpaceHow::Direct {
                            lean_href: vlh_map.get(&key_buf).cloned(),
                        }
                    } else {
                        SpaceHow::None
                    }
                } else if cell.flags & cells::ASSERTED != 0 {
                    key_buf.clear();
                    key_buf.push_str(&id);
                    key_buf.push('/');
                    key_buf.push_str(cell_table.property_name(p));
                    SpaceHow::Direct {
                        lean_href: vlh_map.get(&key_buf).cloned(),
                    }
                } else {
                    SpaceHow::None
                };

                let value_body = if has_vals { sp_val_map.remove(&p) } else { None };

                if !matches!(how, SpaceHow::None) {
                    how_places.push(place as u32);
                }
                if !matches!(how, SpaceHow::None) || value_body.is_some() {
                    own.push(SpaceOwnEntry {
                        place: place as u32,
                        how,
                        value_body,
                    });
                }
            }
            warm_specs.push((space_idx, how_places));

            // Uses
            let uses: Option<SpaceUses> = {
                let u_obj = meta.get_item(11)?;
                if u_obj.is_none() {
                    None
                } else {
                    let (slices, built, ex_raw): (
                        Vec<String>,
                        Vec<String>,
                        Vec<(String, usize, String, String, Vec<u32>)>,
                    ) = u_obj.extract()?;
                    let mut examples = Vec::with_capacity(ex_raw.len());
                    for (part_html, cnt, slice_html, study_id, ex_ids) in ex_raw {
                        let study_idx = example_table
                            .as_ref()
                            .and_then(|et| et.study_idx(&study_id))
                            .ok_or_else(|| {
                                PyValueError::new_err(format!("study {study_id} not in ExampleTable"))
                            })?;
                        examples.push(SpaceUseExample {
                            part_html,
                            count: cnt,
                            slice_html,
                            study_idx,
                            examples: ex_ids,
                        });
                    }
                    Some(SpaceUses {
                        slices,
                        built,
                        examples,
                    })
                }
            };

            let similar_html: Vec<String> = meta.get_item(12)?.extract()?;
            let references_html: Vec<String> = meta.get_item(13)?.extract()?;
            let has_facts = !ct_arc.listed[space_idx as usize].is_empty();

            records.push(SpaceRecord {
                id,
                page_path,
                space_idx,
                title_text,
                name_html,
                aliases_html,
                construction_html,
                requirements,
                see_lean_html,
                body: sp_body,
                path: sp_path,
                body_name: sp_body_name,
                base_rel: sp_base_rel,
                cardinals,
                has_facts,
                chars_html,
                results,
                own,
                uses,
                similar_html,
                references_html,
            });
        }

        let ct_root = cell_table.warm_spaces_root(py, "../", &warm_specs)?;
        let valid_tex: FxHashSet<String> = parsed_head.valid_tex.into_iter().collect();

        let site = SpaceSite {
            site_title,
            drafts,
            site_json: parsed_head.site,
            mathjax: tbe_site::engine::MathJax {
                config_script: parsed_head.mathjax.config_script,
                src: parsed_head.mathjax.src,
                vendored: parsed_head.mathjax.vendored,
                sri: parsed_head.mathjax.sri,
            },
            legend_html: parsed_head.legend_html,
            default_cardinal_tail: parsed_head.default_cardinal_tail,
            cardinal_rows,
            axioms: parsed_head.axioms,
            content_url,
            valid_tex,
            cell_table: ct_arc,
            cell_root: ct_root,
            example_table: et_arc,
            example_root: et_root,
            spaces: records,
        };

        Ok(PySpacePages {
            site: Mutex::new(Some(site)),
        })
    }

    #[pyo3(signature = (templates, out, resources, host, site_error, check_scan=false, compact_links=0, max_threads=0, scan_factory=None))]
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
        max_threads: usize,
        scan_factory: Option<ScanFactory>,
    ) -> PyResult<(Py<PyAny>, Vec<(String, String)>)> {
        let site = self.site.lock().unwrap().take().ok_or_else(|| {
            pyo3::exceptions::PyRuntimeError::new_err("the space pages were rendered already")
        })?;
        let host = PyHost {
            obj: host,
            lock: Mutex::new(()),
            error: Mutex::new(None),
        };
        let result = py.detach(|| {
            site.render(&templates, &out, resources, &host, check_scan, compact_links, max_threads)
                .map(|(written, excluded)| {
                    (compact_and_pack_written(written, compact_links, None, false), excluded)
                })
        });
        if let Some(e) = host.error.lock().unwrap().take() {
            return Err(e);
        }
        match result {
            Ok((pages, excluded)) => Ok((prepacked_pages_to_scans(py, pages, scan_factory.as_ref())?, excluded)),
            Err(RenderError::Host(m)) => Err(pyo3::exceptions::PyRuntimeError::new_err(m)),
            Err(RenderError::Site(m)) => Err(PyErr::from_value(site_error.call1((m,))?)),
        }
    }
}

/// Native parallel renderer for property pages (`tbe_site::property::PropertySite`).
#[pyclass(name = "PropertyPages", module = "topology_by_example._query")]
pub struct PyPropertyPages {
    site: Mutex<Option<tbe_site::property::PropertySite>>,
}

#[pymethods]
impl PyPropertyPages {
    #[new]
    #[pyo3(signature = (head, props, prop_meta, theorem_items, content_root, cell_table, content_url_map=None))]
    #[allow(clippy::too_many_arguments)]
    fn new(
        py: Python<'_>,
        head: &str,
        props: &Bound<'_, PyAny>,
        prop_meta: &Bound<'_, PyList>,
        theorem_items: Vec<String>,
        content_root: &str,
        cell_table: PyRef<'_, crate::site_cells::PyCellTable>,
        content_url_map: Option<PyRef<'_, PyContentUrlMap>>,
    ) -> PyResult<Self> {
        use pyo3::exceptions::PyValueError;
        use pyo3::intern;
        use rustc_hash::FxHashSet;
        use tbe_site::property::{
            PropertyDiagram, PropertyExample, PropertyHead, PropertyRecord, PropertySite,
            PropertyTheorems, TheoremGroupPiece,
        };

        let parsed_head: PropertyHead = serde_json::from_str(head)
            .map_err(|e| PyValueError::new_err(format!("invalid PropertyPages head JSON: {e}")))?;

        let site_title = parsed_head
            .site
            .get("config")
            .and_then(|c| c.get("title"))
            .and_then(|t| t.as_str())
            .unwrap_or("")
            .to_string();
        let drafts = parsed_head
            .site
            .get("drafts")
            .and_then(|v| v.as_bool())
            .unwrap_or(false);

        let ct_arc = cell_table.table();
        let root_prefix = format!("{}/", content_root.trim_end_matches('/'));
        let rel_paths = |path: &str, fallback_base: &str| -> (String, String) {
            if let Some(rest) = path.strip_prefix(&root_prefix) {
                let base = match rest.rfind('/') {
                    Some(k) => rest[..k].to_string(),
                    None => String::new(),
                };
                (rest.to_string(), base)
            } else {
                (path.to_string(), fallback_base.to_string())
            }
        };

        let count = prop_meta.len();
        let mut records: Vec<PropertyRecord> = Vec::with_capacity(count);
        let mut warm_props: Vec<(u32, bool, bool, bool)> = Vec::with_capacity(count);

        let id_attr = intern!(py, "id");
        let path_attr = intern!(py, "path");
        let body_attr = intern!(py, "body");
        let main_attr = intern!(py, "main");

        for (p_obj, meta_obj) in props.try_iter()?.zip(prop_meta.iter()) {
            let p = p_obj?;
            let meta = meta_obj.cast::<PyTuple>()?;

            let id: String = p.getattr(id_attr)?.extract()?;
            let is_main: bool = p.getattr(main_attr)?.is_truthy()?;
            let page_path = format!("properties/{id}.html");

            let prop_idx = cell_table
                .property_idx(&id)
                .ok_or_else(|| PyValueError::new_err(format!("property {id} not in CellTable")))?;

            let p_body: String = p.getattr(body_attr)?.cast::<PyString>()?.to_str()?.to_owned();
            let (p_path, p_body_name, p_base_rel) = if p_body.trim().is_empty() {
                (String::new(), String::new(), String::new())
            } else {
                let path_s: String = p.getattr(path_attr)?.str()?.extract()?;
                let (bn, br) = rel_paths(&path_s, "properties");
                (path_s, bn, br)
            };

            let title_text: String = meta.get_item(0)?.extract()?;
            let name_html: String = meta.get_item(1)?.extract()?;
            let diagrams_raw: Vec<(String, String, String)> = meta.get_item(2)?.extract()?;
            let diagrams = diagrams_raw
                .into_iter()
                .map(|(key, node, label)| PropertyDiagram { key, node, label })
                .collect();
            let aliases_html: Vec<String> = meta.get_item(3)?.extract()?;
            let see_lean_html: Option<String> = meta.get_item(4)?.extract()?;

            let examples_raw: Vec<(String, usize, Vec<String>, usize)> =
                meta.get_item(5)?.extract()?;
            let examples = examples_raw
                .into_iter()
                .map(|(predicate_html, total, spaces_html, more)| PropertyExample {
                    predicate_html,
                    total,
                    spaces_html,
                    more,
                })
                .collect();

            let theorems: Option<PropertyTheorems> = {
                let thm_obj = meta.get_item(6)?;
                if thm_obj.is_none() {
                    None
                } else {
                    let thm_tup = thm_obj.cast::<PyTuple>()?;
                    let thm_count: usize = thm_tup.get_item(0)?.extract()?;
                    let pieces_list = thm_tup.get_item(1)?.cast_into::<PyList>()?;
                    let mut pieces = Vec::with_capacity(pieces_list.len());
                    for item in pieces_list.iter() {
                        if let Ok(idx) = item.extract::<u32>() {
                            pieces.push(TheoremGroupPiece::Item(idx));
                        } else {
                            let s: String = item.cast::<PyString>()?.to_str()?.to_owned();
                            pieces.push(TheoremGroupPiece::Raw(s));
                        }
                    }
                    Some(PropertyTheorems {
                        count: thm_count,
                        pieces,
                    })
                }
            };

            let slices_html: Vec<String> = meta.get_item(7)?.extract()?;
            let has_predicate_html: Option<String> = meta.get_item(8)?.extract()?;
            let lacks_predicate_html: Option<String> = meta.get_item(9)?.extract()?;
            let references_html: Vec<String> = meta.get_item(10)?.extract()?;
            let (has_true, has_false) = if is_main {
                (false, false)
            } else {
                (
                    ct_arc.spaces_with_fact(prop_idx, true).next().is_some(),
                    ct_arc.spaces_with_fact(prop_idx, false).next().is_some(),
                )
            };

            warm_props.push((prop_idx, is_main, has_true, has_false));

            records.push(PropertyRecord {
                id,
                page_path,
                prop_idx,
                is_main,
                title_text,
                name_html,
                diagrams,
                aliases_html,
                see_lean_html,
                body: p_body,
                path: p_path,
                body_name: p_body_name,
                base_rel: p_base_rel,
                examples,
                theorems,
                slices_html,
                has_true,
                has_predicate_html,
                has_false,
                lacks_predicate_html,
                references_html,
            });
        }

        let ct_root = cell_table.warm_properties_root(py, "../", &warm_props)?;
        let valid_tex: FxHashSet<String> = parsed_head.valid_tex.into_iter().collect();

        let site = PropertySite {
            site_title,
            drafts,
            site_json: parsed_head.site,
            mathjax: tbe_site::engine::MathJax {
                config_script: parsed_head.mathjax.config_script,
                src: parsed_head.mathjax.src,
                vendored: parsed_head.mathjax.vendored,
                sri: parsed_head.mathjax.sri,
            },
            filter_theorems_html: parsed_head.filter_theorems_html,
            filter_col_html: parsed_head.filter_col_html,
            theorem_items,
            content_url: match content_url_map {
                Some(m) => m.map.clone(),
                None => Arc::new(parsed_head.content_url),
            },
            valid_tex,
            cell_table: ct_arc,
            cell_root: ct_root,
            properties: records,
        };

        Ok(PyPropertyPages {
            site: Mutex::new(Some(site)),
        })
    }

    #[pyo3(signature = (templates, out, resources, host, site_error, check_scan=false, compact_links=0, max_threads=0, scan_factory=None))]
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
        max_threads: usize,
        scan_factory: Option<ScanFactory>,
    ) -> PyResult<(Py<PyAny>, Vec<(String, String)>)> {
        let site = self.site.lock().unwrap().take().ok_or_else(|| {
            pyo3::exceptions::PyRuntimeError::new_err("the property pages were rendered already")
        })?;
        let host = PyHost {
            obj: host,
            lock: Mutex::new(()),
            error: Mutex::new(None),
        };
        let result = py.detach(|| {
            site.render(&templates, &out, resources, &host, check_scan, compact_links, max_threads)
                .map(|(written, excluded)| {
                    (compact_and_pack_written(written, compact_links, None, false), excluded)
                })
        });
        if let Some(e) = host.error.lock().unwrap().take() {
            return Err(e);
        }
        match result {
            Ok((pages, excluded)) => Ok((prepacked_pages_to_scans(py, pages, scan_factory.as_ref())?, excluded)),
            Err(RenderError::Host(m)) => Err(pyo3::exceptions::PyRuntimeError::new_err(m)),
            Err(RenderError::Site(m)) => Err(PyErr::from_value(site_error.call1((m,))?)),
        }
    }
}

/// Native parallel renderer for family pages (`tbe_site::family::FamilySite`).
#[pyclass(name = "FamilyPages", module = "topology_by_example._query")]
pub struct PyFamilyPages {
    site: Mutex<Option<tbe_site::family::FamilySite>>,
}

#[pymethods]
impl PyFamilyPages {
    #[new]
    #[pyo3(signature = (head, families, family_meta, cardinal_rows, content_root, cell_table, example_table, content_url_map=None))]
    #[allow(clippy::too_many_arguments)]
    fn new(
        py: Python<'_>,
        head: &str,
        families: &Bound<'_, PyAny>,
        family_meta: &Bound<'_, PyList>,
        cardinal_rows: Vec<String>,
        content_root: &str,
        cell_table: PyRef<'_, crate::site_cells::PyCellTable>,
        example_table: Option<PyRef<'_, crate::site_cells::PyExampleTable>>,
        content_url_map: Option<PyRef<'_, PyContentUrlMap>>,
    ) -> PyResult<Self> {
        use pyo3::exceptions::PyValueError;
        use pyo3::intern;
        use rustc_hash::FxHashSet;
        use tbe_site::family::{
            FamilyColumn, FamilyHead, FamilyMember, FamilyRecord, FamilyResult, FamilySite,
            FamilyValueGroup, FamilyValueItem,
        };
        use tbe_site::space::{
            MemberExtra, SpaceCardinals, SpaceHow, SpaceOwnEntry, SpaceRecord, SpaceResult,
            SpaceUseExample, SpaceUses, SpaceValueBody,
        };

        let parsed_head: FamilyHead = serde_json::from_str(head)
            .map_err(|e| PyValueError::new_err(format!("invalid FamilyPages head JSON: {e}")))?;

        let site_title = parsed_head
            .site
            .get("config")
            .and_then(|c| c.get("title"))
            .and_then(|t| t.as_str())
            .unwrap_or("")
            .to_string();
        let drafts = parsed_head
            .site
            .get("drafts")
            .and_then(|v| v.as_bool())
            .unwrap_or(false);

        let ct_arc = cell_table.table();
        let et_arc = example_table.as_ref().map(|e| e.table());
        let root_prefix = format!("{}/", content_root.trim_end_matches('/'));
        let rel_paths = |path: &str, fallback_base: &str| -> (String, String) {
            if let Some(rest) = path.strip_prefix(&root_prefix) {
                let base = match rest.rfind('/') {
                    Some(k) => rest[..k].to_string(),
                    None => String::new(),
                };
                (rest.to_string(), base)
            } else {
                (path.to_string(), fallback_base.to_string())
            }
        };

        let id_attr = intern!(py, "id");
        let path_attr = intern!(py, "path");
        let body_attr = intern!(py, "body");
        let results_attr = intern!(py, "results");
        let values_attr = intern!(py, "values");

        let count = family_meta.len();
        let mut records: Vec<FamilyRecord> = Vec::with_capacity(count);
        let mut warm_specs: Vec<(u32, Vec<u32>)> = Vec::new();
        let mut sp_val_map: rustc_hash::FxHashMap<u32, SpaceValueBody> = Default::default();
        let mut sh_map: rustc_hash::FxHashMap<u32, String> = Default::default();
        let mut vr_map: rustc_hash::FxHashMap<u32, String> = Default::default();
        let mut fam_path_cache: rustc_hash::FxHashMap<(usize, bool), (String, String, String)> =
            Default::default();
        let mut extract_fam_path =
            |obj: &Bound<'_, PyAny>, is_space: bool| -> PyResult<(String, String, String)> {
                let p_obj = obj.getattr(path_attr)?;
                let key = (p_obj.as_ptr() as usize, is_space);
                if let Some(cached) = fam_path_cache.get(&key) {
                    return Ok(cached.clone());
                }
                let p: String = p_obj.str()?.extract()?;
                let (bn, br) = rel_paths(&p, if is_space { "spaces" } else { "families" });
                let entry = (p, bn, br);
                fam_path_cache.insert(key, entry.clone());
                Ok(entry)
            };

        for (fam_obj, meta_obj) in families.try_iter()?.zip(family_meta.iter()) {
            let fam = fam_obj?;
            let meta = meta_obj.cast::<PyTuple>()?;

            let id: String = fam.getattr(id_attr)?.extract()?;
            let page_path = format!("families/{id}.html");

            let fam_body: String = fam.getattr(body_attr)?.cast::<PyString>()?.to_str()?.to_owned();
            let (fam_path, fam_body_name, fam_base_rel) = if fam_body.trim().is_empty() {
                (String::new(), String::new(), String::new())
            } else {
                extract_fam_path(&fam, false)?
            };

            let title_text: String = meta.get_item(0)?.extract()?;
            let name_html: String = meta.get_item(1)?.extract()?;
            let aliases_html: Vec<String> = meta.get_item(2)?.extract()?;
            let parameters_html: String = meta.get_item(3)?.extract()?;
            let see_lean_html: Option<String> = meta.get_item(4)?.extract()?;

            // Family results
            let fam_results_obj = fam.getattr(results_attr)?;
            let fam_results_dict = fam_results_obj.cast::<PyDict>()?;
            let results_meta_obj = meta.get_item(5)?;
            let results_meta_list = results_meta_obj.cast::<PyList>()?;
            let mut results: Vec<FamilyResult> = Vec::with_capacity(results_meta_list.len());
            if !results_meta_list.is_empty() {
                for ((_rk, rv), rm) in fam_results_dict.iter().zip(results_meta_list.iter()) {
                    let (anchor, r_name, r_status, r_when, r_axioms, r_lean, r_used, r_refs): (
                        String,
                        String,
                        String,
                        Option<String>,
                        Vec<String>,
                        Option<String>,
                        String,
                        String,
                    ) = rm.extract()?;
                    let r_body: String = rv.getattr(body_attr)?.cast::<PyString>()?.to_str()?.to_owned();
                    let (r_path, r_body_name, r_base_rel) = if r_body.trim().is_empty() {
                        (String::new(), String::new(), String::new())
                    } else {
                        extract_fam_path(&rv, false)?
                    };
                    results.push(FamilyResult {
                        anchor,
                        name_html: r_name,
                        status_html: r_status,
                        when_html: r_when,
                        axioms: r_axioms,
                        see_lean_html: r_lean,
                        body: r_body,
                        path: r_path,
                        body_name: r_body_name,
                        base_rel: r_base_rel,
                        used_in_html: r_used,
                        references_html: r_refs,
                    });
                }
            }

            let witness_only: bool = meta.get_item(6)?.is_truthy()?;
            let cols_raw: Vec<(String, String, String)> = meta.get_item(7)?.extract()?;
            let columns = cols_raw
                .into_iter()
                .map(|(title, anchor, label_html)| FamilyColumn {
                    title,
                    anchor,
                    label_html,
                })
                .collect();
            let rows_html: String = meta.get_item(8)?.extract()?;
            let value_count: Option<usize> = meta.get_item(9)?.extract()?;

            // Value groups: list[(heading_html, list[(v_obj, anchor, heading_html, status_html, restated, see_lean, refs_html)])]
            let vg_list_obj = meta.get_item(10)?;
            let vg_list = vg_list_obj.cast::<PyList>()?;
            let mut value_groups: Vec<FamilyValueGroup> = Vec::with_capacity(vg_list.len());
            for g_obj in vg_list.iter() {
                let g_tup = g_obj.cast::<PyTuple>()?;
                let g_heading: String = g_tup.get_item(0)?.extract()?;
                let items_obj = g_tup.get_item(1)?;
                let items_list = items_obj.cast::<PyList>()?;
                let mut items = Vec::with_capacity(items_list.len());
                for item_obj in items_list.iter() {
                    let it = item_obj.cast::<PyTuple>()?;
                    let v_obj = it.get_item(0)?;
                    let anchor: String = it.get_item(1)?.extract()?;
                    let heading_html: String = it.get_item(2)?.extract()?;
                    let status_html: String = it.get_item(3)?.extract()?;
                    let restated_html: Option<String> = it.get_item(4)?.extract()?;
                    let see_lean_html: Option<String> = it.get_item(5)?.extract()?;
                    let references_html: String = it.get_item(6)?.extract()?;
                    let v_body: String = v_obj.getattr(body_attr)?.cast::<PyString>()?.to_str()?.to_owned();
                    let (v_path, v_body_name, v_base_rel) = if v_body.trim().is_empty() {
                        (String::new(), String::new(), String::new())
                    } else {
                        extract_fam_path(&v_obj, false)?
                    };
                    items.push(FamilyValueItem {
                        anchor,
                        heading_html,
                        status_html,
                        restated_html,
                        see_lean_html,
                        body: v_body,
                        path: v_path,
                        body_name: v_body_name,
                        base_rel: v_base_rel,
                        references_html,
                    });
                }
                value_groups.push(FamilyValueGroup {
                    heading_html: g_heading,
                    items,
                });
            }

            // Members: list[(sp_obj, anchor, a_prefix, hypothesis, witness_only, example, contrast, siblings, sp_meta_tuple)]
            let members_obj = meta.get_item(11)?;
            let members_list = members_obj.cast::<PyList>()?;
            let mut members: Vec<FamilyMember> = Vec::with_capacity(members_list.len());
            for m_obj in members_list.iter() {
                let mt = m_obj.cast::<PyTuple>()?;
                let sp = mt.get_item(0)?;
                let m_anchor: String = mt.get_item(1)?.extract()?;
                let a_prefix: String = mt.get_item(2)?.extract()?;
                let hypothesis_html: String = mt.get_item(3)?.extract()?;
                let m_witness_only: bool = mt.get_item(4)?.is_truthy()?;
                let example_html: Option<String> = mt.get_item(5)?.extract()?;
                let contrast: Vec<(String, String)> = mt.get_item(6)?.extract()?;
                let siblings: bool = mt.get_item(7)?.is_truthy()?;
                let sp_meta_obj = mt.get_item(8)?;
                let sp_meta = sp_meta_obj.cast::<PyTuple>()?;

                let sp_id: String = sp.getattr(id_attr)?.extract()?;
                let space_idx = cell_table
                    .space_idx(&sp_id)
                    .ok_or_else(|| PyValueError::new_err(format!("space {sp_id} not in CellTable")))?;

                let sp_body: String = sp.getattr(body_attr)?.cast::<PyString>()?.to_str()?.to_owned();
                let (sp_path, sp_body_name, sp_base_rel) = if sp_body.trim().is_empty() {
                    (String::new(), String::new(), String::new())
                } else {
                    extract_fam_path(&sp, true)?
                };

                let sp_title_text: String = sp_meta.get_item(0)?.extract()?;
                let sp_name_html: String = sp_meta.get_item(1)?.extract()?;
                let sp_aliases_html: Vec<String> = sp_meta.get_item(2)?.extract()?;
                let sp_construction_html: Option<String> = sp_meta.get_item(3)?.extract()?;
                let sp_requirements: Vec<String> = sp_meta.get_item(4)?.extract()?;
                let sp_see_lean_html: Option<String> = sp_meta.get_item(5)?.extract()?;

                let cardinals: Option<SpaceCardinals> = {
                    let c_obj = sp_meta.get_item(6)?;
                    if c_obj.is_none() {
                        None
                    } else {
                        let (raw, row_ids, tail): (bool, Vec<u32>, Option<String>) = c_obj.extract()?;
                        Some(SpaceCardinals { raw, row_ids, tail })
                    }
                };
                let chars_html: Vec<String> = sp_meta.get_item(7)?.extract()?;

                let sp_results_obj = sp.getattr(results_attr)?;
                let sp_results_dict = sp_results_obj.cast::<PyDict>()?;
                let sp_res_meta_obj = sp_meta.get_item(8)?;
                let sp_res_meta_list = sp_res_meta_obj.cast::<PyList>()?;
                let mut sp_results: Vec<SpaceResult> = Vec::with_capacity(sp_res_meta_list.len());
                if !sp_res_meta_list.is_empty() {
                    for ((_rk, rv), rm) in sp_results_dict.iter().zip(sp_res_meta_list.iter()) {
                        let (anchor, r_name, r_status, r_axioms, r_lean, r_used, r_refs): (
                            String,
                            String,
                            String,
                            Vec<String>,
                            Option<String>,
                            String,
                            String,
                        ) = rm.extract()?;
                        let r_body: String = rv.getattr(body_attr)?.cast::<PyString>()?.to_str()?.to_owned();
                        let (r_path, r_body_name, r_base_rel) = if r_body.trim().is_empty() {
                            (String::new(), String::new(), String::new())
                        } else {
                            extract_fam_path(&rv, true)?
                        };
                        sp_results.push(SpaceResult {
                            anchor,
                            name_html: r_name,
                            status_html: r_status,
                            axioms: r_axioms,
                            see_lean_html: r_lean,
                            body: r_body,
                            path: r_path,
                            body_name: r_body_name,
                            base_rel: r_base_rel,
                            used_in_html: r_used,
                            references_html: r_refs,
                        });
                    }
                }

                // Member own proof sections: custom how map (covers family/witness-only/direct/case) + value bodies
                sh_map.clear();
                let hows_obj = sp_meta.get_item(9)?;
                if !hows_obj.is_none() {
                    let sh_dict = hows_obj.cast::<PyDict>()?;
                    for (k, v) in sh_dict.iter() {
                        let pid = k.cast::<PyString>()?.to_str()?;
                        if let Some(pidx) = cell_table.property_idx(pid) {
                            sh_map.insert(pidx, v.cast::<PyString>()?.to_str()?.to_owned());
                        }
                    }
                }
                vr_map.clear();
                let vrefs_obj = sp_meta.get_item(10)?;
                if !vrefs_obj.is_none() {
                    let vr_dict = vrefs_obj.cast::<PyDict>()?;
                    for (k, v) in vr_dict.iter() {
                        let pid = k.cast::<PyString>()?.to_str()?;
                        if let Some(pidx) = cell_table.property_idx(pid) {
                            vr_map.insert(pidx, v.cast::<PyString>()?.to_str()?.to_owned());
                        }
                    }
                }
                sp_val_map.clear();
                let sp_values_obj = sp.getattr(values_attr)?;
                let sp_values_dict = sp_values_obj.cast::<PyDict>()?;
                if !sp_values_dict.is_empty() {
                    for (vk, v_obj) in sp_values_dict.iter() {
                        let pid = vk.cast::<PyString>()?.to_str()?;
                        if let Some(pidx) = cell_table.property_idx(pid) {
                            let v_body: String = v_obj.getattr(body_attr)?.cast::<PyString>()?.to_str()?.to_owned();
                            let (v_path, v_body_name, v_base_rel) = if v_body.trim().is_empty() {
                                (String::new(), String::new(), String::new())
                            } else {
                                extract_fam_path(&v_obj, true)?
                            };
                            let refs_html = vr_map.remove(&pidx).unwrap_or_default();
                            sp_val_map.insert(
                                pidx,
                                SpaceValueBody {
                                    body: v_body,
                                    path: v_path,
                                    body_name: v_body_name,
                                    base_rel: v_base_rel,
                                    refs_html,
                                },
                            );
                        }
                    }
                }

                let mut own: Vec<SpaceOwnEntry> = Vec::new();
                let mut how_places: Vec<u32> = Vec::new();
                for (place, p) in ct_arc.sections(space_idx).enumerate() {
                    let how = match sh_map.remove(&p) {
                        Some(html) => SpaceHow::Custom(html),
                        None => SpaceHow::None,
                    };
                    let value_body = sp_val_map.remove(&p);
                    if !matches!(how, SpaceHow::None) {
                        how_places.push(place as u32);
                    }
                    if !matches!(how, SpaceHow::None) || value_body.is_some() {
                        own.push(SpaceOwnEntry {
                            place: place as u32,
                            how,
                            value_body,
                        });
                    }
                }
                warm_specs.push((space_idx, how_places));

                let uses: Option<SpaceUses> = {
                    let u_obj = sp_meta.get_item(11)?;
                    if u_obj.is_none() {
                        None
                    } else {
                        let (slices, built, ex_raw): (
                            Vec<String>,
                            Vec<String>,
                            Vec<(String, usize, String, String, Vec<u32>)>,
                        ) = u_obj.extract()?;
                        let mut examples = Vec::with_capacity(ex_raw.len());
                        for (part_html, cnt, slice_html, study_id, ex_ids) in ex_raw {
                            let study_idx = example_table
                                .as_ref()
                                .and_then(|et| et.study_idx(&study_id))
                                .ok_or_else(|| {
                                    PyValueError::new_err(format!("study {study_id} not in ExampleTable"))
                                })?;
                            examples.push(SpaceUseExample {
                                part_html,
                                count: cnt,
                                slice_html,
                                study_idx,
                                examples: ex_ids,
                            });
                        }
                        Some(SpaceUses {
                            slices,
                            built,
                            examples,
                        })
                    }
                };
                let similar_html: Vec<String> = sp_meta.get_item(12)?.extract()?;
                let sp_refs_html: Vec<String> = sp_meta.get_item(13)?.extract()?;
                let has_facts: bool = sp_meta.get_item(14)?.is_truthy()?;

                let space = SpaceRecord {
                    id: sp_id,
                    page_path: page_path.clone(),
                    space_idx,
                    title_text: sp_title_text,
                    name_html: sp_name_html.clone(),
                    aliases_html: sp_aliases_html,
                    construction_html: sp_construction_html,
                    requirements: sp_requirements,
                    see_lean_html: sp_see_lean_html,
                    body: sp_body,
                    path: sp_path,
                    body_name: sp_body_name,
                    base_rel: sp_base_rel,
                    cardinals,
                    has_facts,
                    chars_html,
                    results: sp_results,
                    own,
                    uses,
                    similar_html,
                    references_html: sp_refs_html,
                };
                members.push(FamilyMember {
                    anchor: m_anchor,
                    name_html: sp_name_html,
                    space,
                    extra: MemberExtra {
                        a_prefix,
                        hypothesis_html,
                        witness_only: m_witness_only,
                        example_html,
                        contrast,
                        siblings,
                    },
                });
            }

            let references_html: Vec<String> = meta.get_item(12)?.extract()?;
            records.push(FamilyRecord {
                id,
                page_path,
                title_text,
                name_html,
                aliases_html,
                parameters_html,
                see_lean_html,
                body: fam_body,
                path: fam_path,
                body_name: fam_body_name,
                base_rel: fam_base_rel,
                results,
                witness_only,
                columns,
                rows_html,
                value_count,
                value_groups,
                members,
                references_html,
            });
        }

        let ct_root = cell_table.warm_spaces_root(py, "../", &warm_specs)?;
        let et_root = match example_table.as_ref() {
            Some(et) => et.warm_root(py, "../")?,
            None => 0,
        };
        let valid_tex: FxHashSet<String> = parsed_head.valid_tex.into_iter().collect();

        let site = FamilySite {
            site_title,
            drafts,
            site_json: parsed_head.site,
            mathjax: tbe_site::engine::MathJax {
                config_script: parsed_head.mathjax.config_script,
                src: parsed_head.mathjax.src,
                vendored: parsed_head.mathjax.vendored,
                sri: parsed_head.mathjax.sri,
            },
            legend_one_html: parsed_head.legend_one_html,
            legend_many_html: parsed_head.legend_many_html,
            default_cardinal_tail: parsed_head.default_cardinal_tail,
            cardinal_rows,
            axioms: parsed_head.axioms,
            content_url: match content_url_map {
                Some(m) => m.map.clone(),
                None => Arc::new(parsed_head.content_url),
            },
            valid_tex,
            cell_table: ct_arc,
            cell_root: ct_root,
            example_table: et_arc,
            example_root: et_root,
            families: records,
        };

        Ok(PyFamilyPages {
            site: Mutex::new(Some(site)),
        })
    }

    #[pyo3(signature = (templates, out, resources, host, site_error, check_scan=false, compact_links=0, max_threads=0, scan_factory=None))]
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
        max_threads: usize,
        scan_factory: Option<ScanFactory>,
    ) -> PyResult<(Py<PyAny>, Vec<(String, String)>)> {
        let site = self.site.lock().unwrap().take().ok_or_else(|| {
            pyo3::exceptions::PyRuntimeError::new_err("the family pages were rendered already")
        })?;
        let host = PyHost {
            obj: host,
            lock: Mutex::new(()),
            error: Mutex::new(None),
        };
        let result = py.detach(|| {
            site.render(&templates, &out, resources, &host, check_scan, compact_links, max_threads)
                .map(|(written, excluded)| {
                    (compact_and_pack_written(written, compact_links, None, false), excluded)
                })
        });
        if let Some(e) = host.error.lock().unwrap().take() {
            return Err(e);
        }
        match result {
            Ok((pages, excluded)) => Ok((prepacked_pages_to_scans(py, pages, scan_factory.as_ref())?, excluded)),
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

/// The characters beyond ASCII met in the strings of a batch of views.
#[derive(Default)]
struct CharSet {
    seen: rustc_hash::FxHashSet<char>,
    found: Vec<char>,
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
            if self.seen.insert(c) {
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
            renderer
                .render_with_compact(batch, &out, resources, parallel, check_scan, compact_links)
                .map(|written| {
                    if compact_links == 2 {
                        let mut seen = self.compact_seen.lock().unwrap();
                        compact_and_pack_written(written, compact_links, Some(&mut seen), false)
                    } else {
                        compact_and_pack_written(written, compact_links, None, false)
                    }
                })
        });
        if let Some(e) = self.host.error.lock().unwrap().take() {
            return Err(e);
        }
        match result {
            Ok(pages) => prepacked_pages_to_py(py, pages),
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

/// Extract all unique valid TeX math formulas across `bodies` in parallel (skipping bodies with
/// unterminated/empty math spans), returning `(sorted_unique_formulas, plain_tex_accepted)`.
#[pyfunction]
pub fn extract_real_formulas(py: Python<'_>, bodies: Vec<String>) -> (Vec<String>, Vec<String>) {
    py.detach(|| {
        let per_body: Vec<Vec<String>> = tbe_kernels::par::map_indexed(&bodies, 0, 64, |body| {
            if !body.contains('$') {
                return Vec::new();
            }
            match tbe_site::mathtext::extract_math(body, "test") {
                Ok((_, spans)) => spans.into_iter().map(|(latex, _)| latex).collect(),
                Err(_) => Vec::new(),
            }
        });
        let mut set: rustc_hash::FxHashSet<String> = rustc_hash::FxHashSet::default();
        for v in per_body {
            for s in v {
                set.insert(s);
            }
        }
        let mut all: Vec<String> = set.into_iter().collect();
        all.sort();
        let plain: Vec<String> = all
            .iter()
            .filter(|f| tbe_kernels::texlint::plain_tex(f))
            .cloned()
            .collect();
        (all, plain)
    })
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
