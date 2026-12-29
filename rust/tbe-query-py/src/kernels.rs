//! Python bindings for `tbe-kernels`.

use pyo3::exceptions::{PyKeyError, PyValueError};
use pyo3::prelude::*;
use pyo3::types::PyTuple;
use tbe_kernels::{leanhl, propagate};

/// A prepared set of ground clauses (`content._combine`): see `tbe_kernels::propagate`.
#[pyclass(name = "ClauseSet", module = "topology_by_example._query", frozen)]
pub struct PyClauseSet {
    inner: propagate::ClauseSet,
}

#[pymethods]
impl PyClauseSet {
    #[new]
    #[allow(clippy::too_many_arguments)]
    fn new(
        n_keys: usize,
        key_secondary: Vec<bool>,
        key_pos: Vec<u32>,
        key_prop_rank: Vec<u32>,
        key_role: Vec<u32>,
        clause_start: Vec<u32>,
        lit_key: Vec<u32>,
        lit_val: Vec<bool>,
        clause_status: Vec<i8>,
        clause_tid_rank: Vec<u32>,
        clause_deferred: Vec<bool>,
        has_deferred: bool,
    ) -> PyResult<Self> {
        let inner = propagate::ClauseSet::new(
            n_keys,
            key_secondary,
            key_pos,
            key_prop_rank,
            key_role,
            clause_start,
            lit_key,
            lit_val,
            clause_status,
            clause_tid_rank,
            clause_deferred,
            has_deferred,
        )
        .map_err(PyValueError::new_err)?;
        Ok(Self { inner })
    }

    /// Propagate from facts given as parallel lists (key, value, status rank). Returns
    /// ``(derived, violations)``: each derived value as ``(key, value, status rank, clause)`` in
    /// the order unit propagation assigns it, and the violated clauses in the order found.
    fn propagate(
        &self,
        py: Python<'_>,
        fact_keys: Vec<u32>,
        fact_vals: Vec<bool>,
        fact_status: Vec<i8>,
        role_rank: Vec<u32>,
    ) -> PyResult<(Vec<(u32, bool, i8, u32)>, Vec<u32>)> {
        if fact_keys.len() != fact_vals.len() || fact_keys.len() != fact_status.len() {
            return Err(PyValueError::new_err("fact lists have different lengths"));
        }
        if fact_keys.iter().any(|&k| k as usize >= self.inner.n_keys()) {
            return Err(PyValueError::new_err("a fact names a key out of range"));
        }
        let facts: Vec<(u32, bool, i8)> = fact_keys
            .into_iter()
            .zip(fact_vals)
            .zip(fact_status)
            .map(|((k, v), s)| (k, v, s))
            .collect();
        let res = py
            .detach(|| self.inner.propagate(&facts, &role_rank))
            .map_err(|_| {
                PyKeyError::new_err("a derivation uses a status outside content.STATUSES")
            })?;
        Ok((res.derived, res.violations))
    }

    #[getter]
    fn n_clauses(&self) -> usize {
        self.inner.n_clauses()
    }

    fn __reduce__<'py>(
        slf: &Bound<'py, Self>,
    ) -> PyResult<(Bound<'py, PyAny>, Bound<'py, PyTuple>)> {
        let py = slf.py();
        let cls = py.get_type::<PyClauseSet>().into_any();
        let args = slf.get().inner.parts().into_pyobject(py)?;
        Ok((cls, args))
    }
}

pub type ScanTuple = (
    Vec<String>,
    Py<PyAny>,
    Vec<Py<PyAny>>,
    Vec<(String, Option<String>, Option<String>, Option<String>)>,
    bool,
    Vec<Py<PyAny>>,
);

/// Scan a built page for the site check (see `tbe_kernels::htmlscan`). Returns ``None`` when the
/// page should be parsed by ``html.parser`` instead, otherwise ``(ids, links, problems,
/// landmarks, unrendered, resources)`` with problems and resources as tagged tuples.
#[pyfunction]
pub fn scan_html(
    py: Python<'_>,
    text: &str,
    resources: bool,
    unescape: Bound<'_, PyAny>,
    unescape_attr: Bound<'_, PyAny>,
) -> PyResult<Option<ScanTuple>> {
    use tbe_kernels::htmlscan::scan;
    let error: std::cell::RefCell<Option<PyErr>> = std::cell::RefCell::new(None);
    let call = |f: &Bound<'_, PyAny>, s: &str| -> String {
        match f.call1((s,)).and_then(|r| r.extract::<String>()) {
            Ok(v) => v,
            Err(e) => {
                error.borrow_mut().get_or_insert(e);
                String::new()
            }
        }
    };
    let result = scan(
        text,
        resources,
        |s| call(&unescape, s),
        |s| call(&unescape_attr, s),
    );
    if let Some(e) = error.into_inner() {
        return Err(e);
    }
    let Some(sc) = result else { return Ok(None) };
    scan_to_py(py, sc).map(Some)
}

/// `tbe_kernels::htmlscan::fast_unescape`, for the tests that compare it with ``html.unescape``.
#[pyfunction]
pub fn fast_unescape(text: &str) -> Option<String> {
    tbe_kernels::htmlscan::fast_unescape(text)
}

/// A native page scan as the tuple `check` takes.
pub fn scan_to_py(py: Python<'_>, sc: tbe_kernels::htmlscan::Scan) -> PyResult<ScanTuple> {
    use tbe_kernels::htmlscan::{Problem, Resource};
    let problems = sc
        .problems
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
        .collect::<PyResult<Vec<_>>>()?;
    let res = sc
        .resources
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
        .collect::<PyResult<Vec<_>>>()?;
    // the links packed as `site.check.Links` keeps them, unless a URL has the separator in it
    let links = if sc.links.iter().any(|(h, _)| h.contains('\0')) {
        sc.links.into_pyobject(py)?.into_any().unbind()
    } else {
        let mut packed = String::with_capacity(sc.links.iter().map(|(h, _)| h.len() + 6).sum());
        let mut buf = [0u8; 10];
        for (k, (href, line)) in sc.links.iter().enumerate() {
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
        packed.into_pyobject(py)?.into_any().unbind()
    };
    Ok((sc.ids, links, problems, sc.landmarks, sc.unrendered, res))
}

/// Fills a character table with Python's own answers for the non-ASCII characters of `texts`
/// that it does not hold yet (see `tbe_kernels::leanhl::CharInfo`).
pub fn learn_chars<'a>(
    py: Python<'_>,
    table: &std::sync::RwLock<leanhl::CharTable>,
    texts: impl IntoIterator<Item = &'a str>,
) -> PyResult<()> {
    // Both locks are waited for without the GIL: a thread that renders may hold the table while it
    // waits for the GIL (to ask Python for a block that the fast highlighter hands back).
    let texts: Vec<&str> = texts.into_iter().filter(|s| !s.is_ascii()).collect();
    let missing: Vec<char> = py.detach(|| {
        let t = table.read().unwrap();
        let mut missing = Vec::new();
        for c in texts.iter().flat_map(|s| s.chars()) {
            if !c.is_ascii() && !t.0.contains_key(&c) && !missing.contains(&c) {
                missing.push(c);
            }
        }
        missing
    });
    if missing.is_empty() {
        return Ok(());
    }
    let mut learnt: Vec<(char, u8)> = Vec::with_capacity(missing.len());
    for c in missing {
        let s = pyo3::types::PyString::new(py, &c.to_string());
        let ask = |m: &str| -> PyResult<bool> { s.call_method0(m)?.extract() };
        let mut f = 0u8;
        if ask("isspace")? {
            f |= leanhl::SPACE;
        }
        if ask("isalnum")? {
            f |= leanhl::WORD;
        }
        if ask("isdecimal")? {
            f |= leanhl::DECIMAL;
        }
        if ask("isidentifier")? {
            f |= leanhl::ID_START;
        }
        let cont = pyo3::types::PyString::new(py, &format!("a{c}"));
        if cont.call_method0("isidentifier")?.extract::<bool>()? {
            f |= leanhl::ID_CONTINUE;
        }
        learnt.push((c, f));
    }
    py.detach(|| table.write().unwrap().0.extend(learnt));
    Ok(())
}

/// The site's fast Lean highlighter (`lean_pages.highlight`): see `tbe_kernels::leanhl`.
#[pyclass(name = "LeanHighlighter", module = "topology_by_example._query", frozen)]
pub struct PyLeanHighlighter {
    pub(crate) inner: std::sync::Arc<leanhl::Highlighter>,
    pub(crate) chars: std::sync::Arc<std::sync::RwLock<leanhl::CharTable>>,
}

#[pymethods]
impl PyLeanHighlighter {
    /// ``decls``: declaration name -> page and fragment below the site root; ``mathlib``:
    /// declaration name -> absolute URL.
    #[new]
    fn new(
        py: Python<'_>,
        word_kws: Vec<String>,
        err_kws: Vec<String>,
        ops: Vec<String>,
        decls: &Bound<'_, PyAny>,
        mathlib: std::collections::HashMap<String, String>,
    ) -> PyResult<Self> {
        let decls_fx: rustc_hash::FxHashMap<String, String> =
            if let Ok((lib_obj, pages)) = decls.extract::<(Py<PyLeanLibrary>, Vec<String>)>() {
                let lib = lib_obj.borrow(py);
                lib.build_decl_hrefs_fx(&pages)
                    .map_err(PyValueError::new_err)?
            } else {
                let map: std::collections::HashMap<String, String> = decls.extract()?;
                map.into_iter().collect()
            };
        let resolver = leanhl::Resolver {
            decls: decls_fx,
            mathlib: mathlib.into_iter().collect(),
        };
        Ok(Self {
            inner: std::sync::Arc::new(leanhl::Highlighter::new(word_kws, err_kws, ops, resolver)),
            chars: Default::default(),
        })
    }

    /// Highlighted HTML for ``code``, or None where Python's fast path falls back to Pygments.
    #[pyo3(signature = (code, root, namespace, opens, self_href=None))]
    fn highlight(
        &self,
        py: Python<'_>,
        code: &str,
        root: &str,
        namespace: &str,
        opens: Vec<String>,
        self_href: Option<&str>,
    ) -> PyResult<Option<String>> {
        learn_chars(py, &self.chars, [code])?;
        let chars = self.chars.read().unwrap();
        Ok(self.inner.highlight(code, root, namespace, &opens, self_href, &*chars))
    }

    /// Resolve a single Lean identifier at `(root, namespace, opens)` using the Rust resolver
    /// (used by Pygments fallback blocks without building Python's 550k-string tail sets).
    fn lookup(
        &self,
        ident: &str,
        root: &str,
        namespace: &str,
        opens: Vec<String>,
    ) -> Option<String> {
        let scope = leanhl::Scope::new(namespace, &opens);
        let mut buf = String::new();
        self.inner
            .lookup_in_scope(&scope, ident, &mut buf)
            .map(|t| match t {
                leanhl::Target::Local(p) => {
                    let mut out = String::with_capacity(root.len() + p.len());
                    out.push_str(root);
                    out.push_str(p);
                    out
                }
                leanhl::Target::Url(u) => u.to_string(),
            })
    }
}

/// For each row of a table of small codes, the later and earlier rows that differ from it in
/// at most ``max_diff`` columns: ``[(other row, number of differences), ...]`` in row order
/// (the row itself left out). Rows given as ``None`` are compared with nothing.
#[pyfunction]
pub fn near_rows(py: Python<'_>, rows: Vec<Option<Vec<u8>>>, max_diff: usize) -> Vec<Vec<(usize, usize)>> {
    py.detach(|| {
        let rows_ref = &rows;
        let indices: Vec<usize> = (0..rows.len()).collect();
        tbe_kernels::par::map_indexed(&indices, 128, 8, |&i| {
            let Some(a) = rows_ref[i].as_ref() else {
                return Vec::new();
            };
            let a_len = a.len();
            rows_ref
                .iter()
                .enumerate()
                .filter_map(|(j, b)| {
                    let b = b.as_ref()?;
                    if i == j || a_len != b.len() {
                        return None;
                    }
                    let mut d = 0;
                    for (x, y) in a.iter().zip(b) {
                        if x != y {
                            d += 1;
                            if d > max_diff {
                                return None;
                            }
                        }
                    }
                    Some((j, d))
                })
                .collect()
        })
    })
}

/// Python-Markdown's ``convert`` for the subset of `tbe_kernels::md`, with headings moved down
/// ``shift`` levels and inline links written for the caller to resolve
/// (`tbe_kernels::md::LINK_OPEN`); None for a document outside the subset.
#[pyfunction]
#[pyo3(signature = (text, shift=0))]
pub fn markdown_links(text: &str, shift: usize) -> Option<String> {
    tbe_kernels::md::convert_links(text, shift)
}

/// Python-Markdown's ``convert`` for the subset of `tbe_kernels::md`, with headings moved down
/// ``shift`` levels; None for a document outside the subset.
#[pyfunction]
#[pyo3(signature = (text, shift=0))]
pub fn markdown(text: &str, shift: usize) -> Option<String> {
    tbe_kernels::md::convert(text, shift)
}

/// Fast stat-based fingerprint over a list of files and directories.
#[pyfunction]
pub fn stat_fingerprint(py: Python<'_>, prefix: &str, roots: Vec<String>) -> PyResult<String> {
    py.detach(|| tbe_kernels::leanscan::stat_fingerprint(prefix, &roots))
        .map_err(PyValueError::new_err)
}

pub type LeanIndexTuple = (
    Vec<(String, Vec<String>)>,
    Vec<(String, Vec<String>)>,
    Vec<String>,
    Vec<(String, String, String)>,
);

/// Index hand-written Lean modules in one pass (declarations, imports, instances, and theorem/lemma signatures).
#[pyfunction]
pub fn index_lean_modules(
    py: Python<'_>,
    lean_dir: &str,
    modules: Vec<String>,
) -> PyResult<LeanIndexTuple> {
    let out = py
        .detach(|| tbe_kernels::leanscan::index_lean_modules(lean_dir, &modules))
        .map_err(PyValueError::new_err)?;
    Ok((
        out.decl_to_mods,
        out.mod_imports,
        out.has_instance,
        out.decl_sigs,
    ))
}

/// Content digests of directory trees (see `tbe_kernels::fingerprint`): one per root, each root
/// ``(path, excluded directory names, extensions)``. ``stat_cache`` is the file remembering the
/// content hash of each file by its size and modification time.
#[pyfunction]
#[pyo3(signature = (roots, stat_cache=None))]
pub fn tree_digests(
    py: Python<'_>,
    roots: Vec<(String, Vec<String>, Vec<String>)>,
    stat_cache: Option<String>,
) -> PyResult<Vec<String>> {
    use tbe_kernels::fingerprint::{tree_digest, Filter, StatCache};
    py.detach(|| {
        let mut cache = match &stat_cache {
            Some(p) => StatCache::load(std::path::Path::new(p)),
            None => StatCache::default(),
        };
        let mut out = Vec::with_capacity(roots.len());
        for (root, exclude_dirs, extensions) in roots {
            let filter = Filter { exclude_dirs, extensions };
            out.push(tree_digest(std::path::Path::new(&root), &filter, &mut cache)?);
        }
        if let Some(p) = &stat_cache {
            cache.save(std::path::Path::new(p));
        }
        Ok::<_, String>(out)
    })
    .map_err(PyValueError::new_err)
}

/// Pre-compiled name set for `reader_page_findings`, reusable across forked workers without
/// re-transferring or rehashing ~100k Lean identifier names per chunk.
#[pyclass(name = "ReaderNames", module = "topology_by_example._query", frozen)]
pub struct PyReaderNames {
    inner: tbe_kernels::readertext::PreparedNames,
}

#[pymethods]
impl PyReaderNames {
    #[new]
    fn new(py: Python<'_>, names: Vec<String>) -> Self {
        let inner = py.detach(|| {
            let set: rustc_hash::FxHashSet<String> = names.into_iter().collect();
            tbe_kernels::readertext::PreparedNames::new(set)
        });
        Self { inner }
    }

    /// :func:`reader_page_findings` of these files with the names given.
    #[pyo3(signature = (paths, threads=0))]
    #[allow(clippy::type_complexity)]
    fn findings_of_files(
        &self,
        py: Python<'_>,
        paths: Vec<String>,
        threads: usize,
    ) -> PyResult<Vec<Option<(bool, Option<String>, Vec<String>)>>> {
        py.detach(|| tbe_kernels::readertext::findings_of_files_prepared(&paths, &self.inner, threads))
            .map(|v| v.into_iter().map(|f| f.map(|f| (f.code, f.rule, f.names))).collect())
            .map_err(PyValueError::new_err)
    }
}

/// What each built page (a file) shows of Lean in the visible text of its main content, read in
/// parallel: ``(has a <code> element, the text around a library namespace or Lean-only symbol or
/// None, the words that are among names)``, or None for a page without the main element.
#[pyfunction]
#[pyo3(signature = (paths, names, threads=0))]
#[allow(clippy::type_complexity)]
pub fn reader_page_findings(
    py: Python<'_>,
    paths: Vec<String>,
    names: Vec<String>,
    threads: usize,
) -> PyResult<Vec<Option<(bool, Option<String>, Vec<String>)>>> {
    let names: rustc_hash::FxHashSet<String> = names.into_iter().collect();
    py.detach(|| tbe_kernels::readertext::findings_of_files_with_threads(&paths, &names, threads))
        .map(|v| v.into_iter().map(|f| f.map(|f| (f.code, f.rule, f.names))).collect())
        .map_err(PyValueError::new_err)
}

/// Read files in parallel and return `(index, missing_terms)` for any file that does not
/// directly contain all of its required substrings as raw UTF-8 bytes.
#[pyfunction]
#[pyo3(signature = (items, threads=0))]
pub fn check_pages_contain_terms(
    py: Python<'_>,
    items: Vec<(String, Vec<String>)>,
    threads: usize,
) -> PyResult<Vec<(usize, Vec<String>)>> {
    py.detach(|| tbe_kernels::readertext::check_pages_contain_terms_with_threads(&items, threads))
        .map_err(PyValueError::new_err)
}

/// What a path names on disk: a directory, anything else, or nothing.
#[derive(Clone, Copy, PartialEq)]
enum Kind {
    Dir,
    File,
    Missing,
}

fn kind_of(cache: &mut rustc_hash::FxHashMap<String, Kind>, path: &str) -> Kind {
    if let Some(k) = cache.get(path) {
        return *k;
    }
    let k = match std::fs::metadata(path) {
        Ok(m) if m.is_dir() => Kind::Dir,
        Ok(_) => Kind::File,
        Err(_) => Kind::Missing,
    };
    cache.insert(path.to_string(), k);
    k
}

fn is_html(path: &str) -> bool {
    let name = path.rsplit('/').next().unwrap_or(path);
    name.ends_with(".html") && name != ".html"
}

/// `os.path.normpath(os.path.join(here, rel))` for an absolute normal `here` and a relative `rel`.
fn join_norm(here: &str, rel: &str) -> String {
    let mut parts: Vec<&str> = here.split('/').filter(|s| !s.is_empty()).collect();
    for seg in rel.split('/') {
        match seg {
            "" | "." => {}
            ".." => {
                parts.pop();
            }
            s => parts.push(s),
        }
    }
    let mut out = String::with_capacity(here.len() + rel.len() + 1);
    for p in &parts {
        out.push('/');
        out.push_str(p);
    }
    if out.is_empty() {
        out.push('/');
    }
    out
}

/// The state of [`check_links`].
struct LinkCheck<'a, 'py> {
    pages: &'a [(String, Bound<'py, PyAny>, Bound<'py, PyAny>)],
    index: rustc_hash::FxHashMap<&'a str, usize>,
    kinds: rustc_hash::FxHashMap<String, Kind>,
    /// what a path of a link names, by the directory of the page: (target, kind, page index)
    targets: rustc_hash::FxHashMap<(usize, String), (String, Kind, Option<usize>)>,
    by_dir: Vec<rustc_hash::FxHashMap<String, bool>>,
    within: rustc_hash::FxHashMap<String, bool>,
    hard: &'a Bound<'py, PyAny>,
}

impl LinkCheck<'_, '_> {
    /// Whether the link `href` of page `at` (in directory `here`, number `dir`) is wrong.
    fn wrong(&mut self, at: usize, dir: usize, here: &str, href: &str) -> PyResult<bool> {
        let own = matches!(href.as_bytes().first(), None | Some(b'#') | Some(b'?'));
        let known = if own { &self.within } else { &self.by_dir[dir] };
        if let Some(v) = known.get(href) {
            return Ok(*v);
        }
        let spath = self.pages[at].0.as_str();
        let simple = !href.contains([':', '?', '%']) && !href.starts_with('/');
        let v = if !simple {
            self.hard.call1((spath, here, href))?.is_truthy()?
        } else {
            let (upath, fragment) = href.split_once('#').unwrap_or((href, ""));
            let (kind, checked, page) = if upath.is_empty() {
                let k = kind_of(&mut self.kinds, spath);
                (k, k == Kind::File && is_html(spath), Some(at))
            } else {
                let key = (dir, upath.to_string());
                if !self.targets.contains_key(&key) {
                    let mut target = join_norm(here, upath);
                    if !self.index.contains_key(target.as_str())
                        && kind_of(&mut self.kinds, &target) == Kind::File
                    {
                        if let Ok(real) = std::fs::canonicalize(&target) {
                            target = real
                                .to_str()
                                .ok_or_else(|| PyValueError::new_err("check_links: a path is not UTF-8"))?
                                .to_string();
                        }
                    }
                    let k = kind_of(&mut self.kinds, &target);
                    let page = self.index.get(target.as_str()).copied();
                    self.targets.insert(key.clone(), (target, k, page));
                }
                let (target, k, page) = &self.targets[&key];
                (*k, *k == Kind::File && is_html(target), *page)
            };
            match kind {
                Kind::Missing | Kind::Dir => true,
                Kind::File if fragment.is_empty() || !checked => false,
                Kind::File => match page {
                    Some(p) => !self.pages[p].1.contains(fragment)?,
                    // the ids of an HTML file that is not a page: Python reads it
                    None => self.hard.call1((spath, here, href))?.is_truthy()?,
                },
            }
        };
        let known = if own { &mut self.within } else { &mut self.by_dir[dir] };
        known.insert(href.to_string(), v);
        Ok(v)
    }
}

/// The links of a built site that are wrong (`site.check._check_site`): `(page index, line,
/// href)` in order. `pages` is a list of `(path, ids, links)` with absolute normal paths and the
/// links either a list of `(href, line)` or packed in a string (`site.check.Links`); a link
/// this does not judge itself (one with a scheme, a query, an escape or an absolute path, or to
/// an HTML file that is not a page) is judged by `hard(path, directory, href)`, true when wrong.
#[pyfunction]
pub fn check_links(
    pages: Vec<(String, Bound<'_, PyAny>, Bound<'_, PyAny>)>,
    hard: Bound<'_, PyAny>,
) -> PyResult<Vec<(usize, u32, String)>> {
    let mut check = LinkCheck {
        pages: &pages,
        index: pages.iter().enumerate().map(|(i, (p, _, _))| (p.as_str(), i)).collect(),
        kinds: Default::default(),
        targets: Default::default(),
        by_dir: Vec::new(),
        within: Default::default(),
        hard: &hard,
    };
    let mut dirs: rustc_hash::FxHashMap<&str, usize> = Default::default();
    let mut bad = Vec::new();
    for (at, (spath, _, links)) in pages.iter().enumerate() {
        if !spath.starts_with('/') {
            return Err(PyValueError::new_err("check_links: page paths must be absolute"));
        }
        let here = match spath.rfind('/') {
            Some(0) | None => "/",
            Some(k) => &spath[..k],
        };
        let next = check.by_dir.len();
        let dir = *dirs.entry(here).or_insert(next);
        if dir == next {
            check.by_dir.push(Default::default());
        }
        check.within.clear();
        if let Ok(packed) = links.cast::<pyo3::types::PyString>() {
            // line, href, line, href, ... separated by NULs
            let packed = packed.to_str()?;
            let mut parts = packed.split('\0');
            while let Some(line) = parts.next() {
                if packed.is_empty() {
                    break;
                }
                let malformed = || PyValueError::new_err("check_links: malformed packed links");
                let href = parts.next().ok_or_else(malformed)?;
                if check.wrong(at, dir, here, href)? {
                    bad.push((at, line.parse::<u32>().map_err(|_| malformed())?, href.to_string()));
                }
            }
        } else {
            for item in links.try_iter()? {
                let (href, line): (pyo3::pybacked::PyBackedStr, u32) = item?.extract()?;
                if check.wrong(at, dir, here, &href)? {
                    bad.push((at, line, href.to_string()));
                }
            }
        }
    }
    Ok(bad)
}

/// What a template writes for a value under autoescaping, for the site's templates
/// (``site/build.py``): the text with ``& < > ' "`` replaced as ``markupsafe.escape`` replaces
/// them for a plain ``str``, and a ``markupsafe.Markup`` as it is. Anything else (a number, an
/// undefined value, an object with ``__html__``) goes to ``markupsafe.escape`` itself. Unlike
/// ``markupsafe.escape`` the answer is not wrapped in a new ``Markup``: a template only joins
/// what it writes.
#[pyfunction]
pub fn escape_out<'py>(py: Python<'py>, value: Bound<'py, PyAny>) -> PyResult<Bound<'py, PyAny>> {
    use pyo3::sync::PyOnceLock;
    use pyo3::types::{PyString, PyType};
    static MARKUP: PyOnceLock<Py<PyType>> = PyOnceLock::new();
    static ESCAPE: PyOnceLock<Py<PyAny>> = PyOnceLock::new();
    if value.is_exact_instance_of::<PyString>() {
        let text = value.cast::<PyString>()?.to_str()?;
        let Some(first) = text.bytes().position(|b| matches!(b, b'&' | b'<' | b'>' | b'\'' | b'"')) else {
            return Ok(value);
        };
        let mut out = String::with_capacity(text.len() + 16);
        out.push_str(&text[..first]);
        let mut from = first;
        for (i, b) in text.bytes().enumerate().skip(first) {
            let to = match b {
                b'&' => "&amp;",
                b'<' => "&lt;",
                b'>' => "&gt;",
                b'\'' => "&#39;",
                b'"' => "&#34;",
                _ => continue,
            };
            out.push_str(&text[from..i]);
            out.push_str(to);
            from = i + 1;
        }
        out.push_str(&text[from..]);
        return Ok(PyString::new(py, &out).into_any());
    }
    let markup = MARKUP.get_or_try_init(py, || -> PyResult<_> {
        Ok(py.import("markupsafe")?.getattr("Markup")?.cast_into::<PyType>()?.unbind())
    })?;
    if value.get_type().is(markup.bind(py)) {
        return Ok(value);
    }
    let escape = ESCAPE.get_or_try_init(py, || -> PyResult<_> {
        Ok(py.import("markupsafe")?.getattr("escape")?.unbind())
    })?;
    escape.bind(py).call1((value,))
}

/// `tbe_kernels::texlint::plain_tex`: is the formula in the small grammar the TeX lint accepts
/// without asking its reference parser?
#[pyfunction]
pub fn plain_tex(latex: &str) -> bool {
    tbe_kernels::texlint::plain_tex(latex)
}

/// The tables of `tbe_kernels::texlint`: the symbol commands, the commands with one and with two
/// arguments, the punctuation that is an atom and the punctuation that may be a bare script.
#[pyfunction]
pub fn plain_tex_tables() -> (Vec<&'static str>, Vec<&'static str>, Vec<&'static str>, String, String) {
    use tbe_kernels::texlint::{MARKS, ONE, SCRIPT_MARKS, SYMBOLS, TWO};
    (
        SYMBOLS.to_vec(),
        ONE.to_vec(),
        TWO.to_vec(),
        String::from_utf8_lossy(MARKS).into_owned(),
        String::from_utf8_lossy(SCRIPT_MARKS).into_owned(),
    )
}

/// `tbe_kernels::notation::Notation`: the catalogue's informal notation as HTML.
#[pyclass(name = "Notation", module = "topology_by_example._query", frozen)]
pub struct PyNotation {
    inner: tbe_kernels::notation::Notation,
}

#[pymethods]
impl PyNotation {
    #[new]
    fn new(words: std::collections::HashMap<String, String>) -> Self {
        PyNotation { inner: tbe_kernels::notation::Notation::new(words) }
    }

    /// The HTML of `text`; `classes` has, for each character, a character whose code has bit 0
    /// set for `str.isalnum` and bit 2 for `str.isspace`.
    fn html(&self, text: &str, classes: &str) -> PyResult<String> {
        let s: Vec<char> = text.chars().collect();
        let c: Vec<u8> = classes.bytes().collect();
        if s.len() != c.len() {
            return Err(pyo3::exceptions::PyValueError::new_err("one class for each character"));
        }
        Ok(self.inner.html(&s, &c))
    }
}

/// What became of a page given to a [`PySink`].
enum Sunk {
    /// Written and scanned.
    Scan(Box<tbe_kernels::htmlscan::Scan>),
    /// Written; the scan is left to Python (a carriage return, a character reference the
    /// scanner does not decode itself, or a page it leaves to `html.parser`).
    Python,
    /// Not written.
    Failed(String),
}

/// Writes and scans rendered pages on a thread of its own, without the interpreter lock, while
/// Python renders the next ones (`Site.build_pages` of a build in one process).
#[pyclass(name = "PageSink", module = "topology_by_example._query")]
pub struct PySink {
    tx: Option<std::sync::mpsc::SyncSender<(String, String)>>,
    worker: Option<std::thread::JoinHandle<Vec<Sunk>>>,
}

#[pymethods]
impl PySink {
    /// A sink whose scans include what the pages load if `resources`.
    #[new]
    fn new(resources: bool) -> Self {
        // (a short queue: the pages waiting are held in memory twice)
        let (tx, rx) = std::sync::mpsc::sync_channel::<(String, String)>(32);
        let worker = std::thread::Builder::new()
            .name("page-sink".into())
            .spawn(move || {
                let mut out = Vec::new();
                for (file, html) in rx {
                    if let Err(e) = std::fs::write(&file, html.as_bytes()) {
                        out.push(Sunk::Failed(format!("{file}: {e}")));
                        continue;
                    }
                    if html.contains('\r') {
                        out.push(Sunk::Python);
                        continue;
                    }
                    let asked = std::cell::Cell::new(false);
                    let ask = |_: &str| {
                        asked.set(true);
                        String::new()
                    };
                    let scan = tbe_kernels::htmlscan::scan(&html, resources, ask, ask);
                    out.push(match scan {
                        Some(sc) if !asked.get() => Sunk::Scan(Box::new(sc)),
                        _ => Sunk::Python,
                    });
                }
                out
            })
            .expect("a thread for the page sink");
        PySink { tx: Some(tx), worker: Some(worker) }
    }

    /// Give a page (the file to write and its HTML) to the sink.
    fn submit(&mut self, py: Python<'_>, file: String, html: String) -> PyResult<()> {
        let tx = self.tx.as_ref().ok_or_else(|| pyo3::exceptions::PyRuntimeError::new_err("the sink is finished"))?;
        py.detach(|| tx.send((file, html)))
            .map_err(|_| pyo3::exceptions::PyRuntimeError::new_err("the page sink has stopped"))
    }

    /// Wait for the pages to be written: for each, in the order given, its scan as
    /// `scan_html` returns it, or `None` where the scan is left to Python.
    fn finish(&mut self, py: Python<'_>) -> PyResult<Vec<Option<ScanTuple>>> {
        self.tx = None;
        let Some(worker) = self.worker.take() else { return Ok(Vec::new()) };
        let sunk = py
            .detach(|| worker.join())
            .map_err(|_| pyo3::exceptions::PyRuntimeError::new_err("the page sink failed"))?;
        sunk.into_iter()
            .map(|s| match s {
                Sunk::Scan(sc) => scan_to_py(py, *sc).map(Some),
                Sunk::Python => Ok(None),
                Sunk::Failed(e) => Err(pyo3::exceptions::PyOSError::new_err(e)),
            })
            .collect()
    }
}

fn yaml_node_interned<'a, 'py>(
    py: Python<'py>,
    node: &'a tbe_kernels::yamlsubset::Node,
    keys: &mut rustc_hash::FxHashMap<&'a str, Py<pyo3::types::PyString>>,
    vals: &mut rustc_hash::FxHashMap<&'a str, Py<pyo3::types::PyString>>,
    common_vals: &rustc_hash::FxHashMap<&'static str, Py<pyo3::types::PyString>>,
    is_key: bool,
) -> PyResult<Bound<'py, PyAny>> {
    use tbe_kernels::yamlsubset::Node;
    Ok(match node {
        Node::Null => py.None().into_bound(py),
        Node::Bool(b) => pyo3::types::PyBool::new(py, *b).to_owned().into_any(),
        Node::Int(n) => n.into_pyobject(py)?.into_any(),
        Node::BigInt(s) => {
            let int_ty = py.get_type::<pyo3::types::PyInt>();
            int_ty.call1((s.as_str(),))?
        }
        Node::Float(f) => f.into_pyobject(py)?.into_any(),
        Node::Str(s) => {
            let slice = s.as_str();
            if is_key {
                if let Some(cached) = keys.get(slice) {
                    return Ok(cached.bind(py).clone().into_any());
                }
                let ps = pyo3::types::PyString::intern(py, slice);
                keys.insert(slice, ps.clone().unbind());
                return Ok(ps.into_any());
            }
            if slice.len() <= 20 {
                if let Some(cached) = common_vals.get(slice) {
                    return Ok(cached.bind(py).clone().into_any());
                }
            }
            if slice.len() <= 40 && slice.is_ascii() {
                if let Some(cached) = vals.get(slice) {
                    return Ok(cached.bind(py).clone().into_any());
                }
                let ps = pyo3::types::PyString::new(py, slice);
                if vals.len() < 4096 {
                    vals.insert(slice, ps.clone().unbind());
                }
                return Ok(ps.into_any());
            }
            pyo3::types::PyString::new(py, slice).into_any()
        }
        Node::Seq(items) => unsafe {
            let ptr = pyo3::ffi::PyList_New(items.len() as pyo3::ffi::Py_ssize_t);
            if ptr.is_null() {
                return Err(PyErr::fetch(py));
            }
            let list = Bound::from_owned_ptr(py, ptr);
            for (i, item) in items.iter().enumerate() {
                let obj = yaml_node_interned(py, item, keys, vals, common_vals, false)?;
                pyo3::ffi::PyList_SET_ITEM(ptr, i as pyo3::ffi::Py_ssize_t, obj.into_ptr());
            }
            list
        },
        Node::Map(entries) => {
            let dict = pyo3::types::PyDict::new(py);
            let dptr = dict.as_ptr();
            for (k, v) in entries {
                let pk = yaml_node_interned(py, k, keys, vals, common_vals, true)?;
                let pv = yaml_node_interned(py, v, keys, vals, common_vals, false)?;
                let rc = unsafe { pyo3::ffi::PyDict_SetItem(dptr, pk.as_ptr(), pv.as_ptr()) };
                if rc < 0 {
                    return Err(PyErr::fetch(py));
                }
            }
            dict.into_any()
        }
    })
}

fn common_yaml_vals(py: Python<'_>) -> &'static rustc_hash::FxHashMap<&'static str, Py<pyo3::types::PyString>> {
    use pyo3::sync::PyOnceLock;
    static COMMON_MAP: PyOnceLock<rustc_hash::FxHashMap<&'static str, Py<pyo3::types::PyString>>> =
        PyOnceLock::new();
    COMMON_MAP.get_or_init(py, || {
        const COMMON: &[&str] = &[
            "", "lean", "proved", "claimed", "implication", "transfer", "general",
            "characterisation", "true", "false", "unknown", "independent", "result",
            "main", "secondary", "base", "arg1", "arg2", "nonempty", "product", "sum",
        ];
        let mut m = rustc_hash::FxHashMap::with_capacity_and_hasher(COMMON.len(), Default::default());
        for &s in COMMON {
            m.insert(s, pyo3::types::PyString::intern(py, s).unbind());
        }
        m
    })
}

fn yaml_node_simple<'py>(
    py: Python<'py>,
    node: &tbe_kernels::yamlsubset::Node,
    common_vals: &rustc_hash::FxHashMap<&'static str, Py<pyo3::types::PyString>>,
    is_key: bool,
) -> PyResult<Bound<'py, PyAny>> {
    use tbe_kernels::yamlsubset::Node;
    Ok(match node {
        Node::Null => py.None().into_bound(py),
        Node::Bool(b) => pyo3::types::PyBool::new(py, *b).to_owned().into_any(),
        Node::Int(n) => n.into_pyobject(py)?.into_any(),
        Node::BigInt(s) => {
            let int_ty = py.get_type::<pyo3::types::PyInt>();
            int_ty.call1((s.as_str(),))?
        }
        Node::Float(f) => f.into_pyobject(py)?.into_any(),
        Node::Str(s) => {
            let slice = s.as_str();
            if is_key {
                return Ok(pyo3::types::PyString::intern(py, slice).into_any());
            }
            if slice.len() <= 20 {
                if let Some(cached) = common_vals.get(slice) {
                    return Ok(cached.bind(py).clone().into_any());
                }
            }
            pyo3::types::PyString::new(py, slice).into_any()
        }
        Node::Seq(items) => unsafe {
            let ptr = pyo3::ffi::PyList_New(items.len() as pyo3::ffi::Py_ssize_t);
            if ptr.is_null() {
                return Err(PyErr::fetch(py));
            }
            let list = Bound::from_owned_ptr(py, ptr);
            for (i, item) in items.iter().enumerate() {
                let obj = yaml_node_simple(py, item, common_vals, false)?;
                pyo3::ffi::PyList_SET_ITEM(ptr, i as pyo3::ffi::Py_ssize_t, obj.into_ptr());
            }
            list
        },
        Node::Map(entries) => {
            let dict = pyo3::types::PyDict::new(py);
            let dptr = dict.as_ptr();
            for (k, v) in entries {
                let pk = yaml_node_simple(py, k, common_vals, true)?;
                let pv = yaml_node_simple(py, v, common_vals, false)?;
                let rc = unsafe { pyo3::ffi::PyDict_SetItem(dptr, pk.as_ptr(), pv.as_ptr()) };
                if rc < 0 {
                    return Err(PyErr::fetch(py));
                }
            }
            dict.into_any()
        }
    })
}

fn yaml_node<'py>(py: Python<'py>, node: &tbe_kernels::yamlsubset::Node) -> PyResult<Bound<'py, PyAny>> {
    yaml_node_simple(py, node, common_yaml_vals(py), false)
}

/// The value of a YAML document written in the plain subset `tbe_kernels::yamlsubset` reads
/// (exactly what ``yaml.safe_load`` gives), or ``NotImplemented`` for any other text.
#[pyfunction]
pub fn yaml_subset<'py>(py: Python<'py>, text: &str) -> PyResult<Bound<'py, PyAny>> {
    match tbe_kernels::yamlsubset::parse(text) {
        Ok(node) => yaml_node(py, &node),
        Err(_) => Ok(py.NotImplemented().into_bound(py)),
    }
}

/// Every ``*.md`` file under ``root`` whose front matter and body are beyond doubt (see
/// `tbe_kernels::frontmatter`), read and parsed in parallel: ``{path: (front matter, body)}``
/// with what ``content.split_front_matter`` gives for the file's text. A file that is not in
/// the result is read by the caller.
#[pyfunction]
pub fn front_matter_tree<'py>(py: Python<'py>, root: &str) -> PyResult<Bound<'py, pyo3::types::PyDict>> {
    let files = py.detach(|| tbe_kernels::frontmatter::read_tree(root));
    build_front_matter_dict(py, &files)
}

fn build_front_matter_dict<'py>(
    py: Python<'py>,
    files: &[(String, tbe_kernels::yamlsubset::Node, String)],
) -> PyResult<Bound<'py, pyo3::types::PyDict>> {
    let out = pyo3::types::PyDict::new(py);
    let out_ptr = out.as_ptr();
    let empty_body = pyo3::types::PyString::intern(py, "\n");
    let blank_body = pyo3::types::PyString::intern(py, "");
    let mut keys = rustc_hash::FxHashMap::with_capacity_and_hasher(64, Default::default());
    let mut vals = rustc_hash::FxHashMap::with_capacity_and_hasher(2048, Default::default());
    let common_vals = common_yaml_vals(py);
    for (path, node, body) in files {
        let py_node = yaml_node_interned(py, node, &mut keys, &mut vals, &common_vals, false)?;
        let py_body = if body == "\n" {
            empty_body.clone()
        } else if body.is_empty() {
            blank_body.clone()
        } else {
            pyo3::types::PyString::new(py, body)
        };
        let py_path = pyo3::types::PyString::new(py, path);
        unsafe {
            let tptr = pyo3::ffi::PyTuple_New(2);
            if tptr.is_null() {
                return Err(PyErr::fetch(py));
            }
            pyo3::ffi::PyTuple_SET_ITEM(tptr, 0, py_node.into_ptr());
            pyo3::ffi::PyTuple_SET_ITEM(tptr, 1, py_body.into_ptr());
            let pair = Bound::from_owned_ptr(py, tptr);
            let rc = pyo3::ffi::PyDict_SetItem(out_ptr, py_path.as_ptr(), pair.as_ptr());
            if rc < 0 {
                return Err(PyErr::fetch(py));
            }
        }
    }
    Ok(out)
}

/// Like [`front_matter_tree`], also returning ``{dir_path: (sorted_names, sorted_dirs)}`` and
/// whether any symbolic link was seen under ``root``.
#[pyfunction]
pub fn front_matter_tree_with_dirs<'py>(
    py: Python<'py>,
    root: &str,
) -> PyResult<(
    Bound<'py, pyo3::types::PyDict>,
    Bound<'py, pyo3::types::PyDict>,
    bool,
)> {
    let tree = py.detach(|| tbe_kernels::frontmatter::read_tree_with_dirs(root));
    let out = build_front_matter_dict(py, &tree.files)?;
    let dirs = pyo3::types::PyDict::new(py);
    let dirs_ptr = dirs.as_ptr();
    let mut intern: rustc_hash::FxHashMap<&str, Py<pyo3::types::PyString>> =
        rustc_hash::FxHashMap::with_capacity_and_hasher(512, Default::default());
    for (dpath, all_names, dir_names) in &tree.dirs {
        unsafe {
            let l_all = pyo3::ffi::PyList_New(all_names.len() as pyo3::ffi::Py_ssize_t);
            if l_all.is_null() {
                return Err(PyErr::fetch(py));
            }
            let py_all = Bound::from_owned_ptr(py, l_all);
            for (i, s) in all_names.iter().enumerate() {
                let ps = if s.len() <= 32 && s.is_ascii() {
                    if let Some(c) = intern.get(s.as_str()) {
                        c.bind(py).clone()
                    } else if intern.len() < 512 {
                        let ps = pyo3::types::PyString::new(py, s);
                        intern.insert(s.as_str(), ps.clone().unbind());
                        ps
                    } else {
                        pyo3::types::PyString::new(py, s)
                    }
                } else {
                    pyo3::types::PyString::new(py, s)
                };
                pyo3::ffi::PyList_SET_ITEM(l_all, i as pyo3::ffi::Py_ssize_t, ps.into_ptr());
            }
            let l_dirs = pyo3::ffi::PyList_New(dir_names.len() as pyo3::ffi::Py_ssize_t);
            if l_dirs.is_null() {
                return Err(PyErr::fetch(py));
            }
            let py_dirs = Bound::from_owned_ptr(py, l_dirs);
            for (i, s) in dir_names.iter().enumerate() {
                let ps = if let Some(c) = intern.get(s.as_str()) {
                    c.bind(py).clone()
                } else {
                    pyo3::types::PyString::new(py, s)
                };
                pyo3::ffi::PyList_SET_ITEM(l_dirs, i as pyo3::ffi::Py_ssize_t, ps.into_ptr());
            }
            let tptr = pyo3::ffi::PyTuple_New(2);
            if tptr.is_null() {
                return Err(PyErr::fetch(py));
            }
            pyo3::ffi::PyTuple_SET_ITEM(tptr, 0, py_all.into_ptr());
            pyo3::ffi::PyTuple_SET_ITEM(tptr, 1, py_dirs.into_ptr());
            let pair = Bound::from_owned_ptr(py, tptr);
            let py_dpath = pyo3::types::PyString::new(py, dpath);
            let rc = pyo3::ffi::PyDict_SetItem(dirs_ptr, py_dpath.as_ptr(), pair.as_ptr());
            if rc < 0 {
                return Err(PyErr::fetch(py));
            }
        }
    }
    Ok((out, dirs, tree.has_symlinks))
}

/// Whether ``str.strip`` removes the character, as `tbe_kernels::frontmatter` has it (for the
/// test that compares it with ``str.isspace``).
#[pyfunction]
pub fn python_space(c: char) -> bool {
    tbe_kernels::frontmatter::python_space(c)
}

/// Every Unicode scalar value for which [`python_space`] holds, in ascending order.
#[pyfunction]
pub fn python_spaces_all() -> Vec<u32> {
    (0u32..0x110000)
        .filter_map(char::from_u32)
        .filter(|&c| tbe_kernels::frontmatter::python_space(c))
        .map(|c| c as u32)
        .collect()
}

/// A clause set prepared for `tbe_kernels::satproject`: the projections of its models onto some
/// of its variables (`sparse_studies.enumerate_candidates`).
#[pyclass(name = "Projector", module = "topology_by_example._query", frozen)]
pub struct PyProjector {
    inner: tbe_kernels::satproject::Projector,
}

#[pymethods]
impl PyProjector {
    /// ``clauses``: lists of literals ``±v`` for the variables ``1..=n_vars``.
    #[new]
    fn new(py: Python<'_>, n_vars: usize, clauses: Vec<Vec<i32>>) -> PyResult<Self> {
        py.detach(|| tbe_kernels::satproject::Projector::new(n_vars, &clauses))
            .map(|inner| PyProjector { inner })
            .ok_or_else(|| PyValueError::new_err("a literal is zero or of a variable out of range"))
    }

    /// The projections onto the variables ``coords`` of the models in which the variables
    /// ``units`` are true, as strings of ``0`` and ``1``, each once, in no particular order;
    /// ``"limit"`` if there are more than ``limit`` of them, ``"budget"`` if the search took
    /// more than ``budget`` steps (the caller then asks a SAT solver).
    fn project<'py>(
        &self,
        py: Python<'py>,
        coords: Vec<u32>,
        units: Vec<u32>,
        limit: usize,
        budget: u64,
    ) -> PyResult<Bound<'py, PyAny>> {
        use tbe_kernels::satproject::Stop;
        if coords.iter().chain(&units).any(|&v| v == 0 || v > u32::MAX / 4) {
            return Err(PyValueError::new_err("variables are numbered from 1"));
        }
        match py.detach(|| self.inner.project(&coords, &units, limit, budget)) {
            Ok(patterns) => Ok(patterns.into_pyobject(py)?.into_any()),
            Err(Stop::Limit) => Ok(pyo3::types::PyString::new(py, "limit").into_any()),
            Err(Stop::Budget) => Ok(pyo3::types::PyString::new(py, "budget").into_any()),
        }
    }

    /// Like ``project``, accepting signed literals ``±v`` for both ``coords`` and ``units``.
    fn project_signed<'py>(
        &self,
        py: Python<'py>,
        coords: Vec<i32>,
        units: Vec<i32>,
        limit: usize,
        budget: u64,
    ) -> PyResult<Bound<'py, PyAny>> {
        use tbe_kernels::satproject::Stop;
        if coords
            .iter()
            .chain(&units)
            .any(|&l| l == 0 || l.unsigned_abs() > (i32::MAX / 4) as u32)
        {
            return Err(PyValueError::new_err("literals must be nonzero variables"));
        }
        match py.detach(|| self.inner.project_signed(&coords, &units, limit, budget)) {
            Ok(patterns) => Ok(patterns.into_pyobject(py)?.into_any()),
            Err(Stop::Limit) => Ok(pyo3::types::PyString::new(py, "limit").into_any()),
            Err(Stop::Budget) => Ok(pyo3::types::PyString::new(py, "budget").into_any()),
        }
    }

    /// Indices of inconsistent rows per context, or None to fall back to individual solves.
    fn inconsistent_rows(
        &self,
        py: Python<'_>,
        rows: Vec<Vec<i32>>,
        contexts: Vec<Vec<i32>>,
        budget: u64,
    ) -> Option<Vec<Vec<usize>>> {
        py.detach(|| self.inner.inconsistent_rows(&rows, &contexts, budget))
    }

    /// Run multiple ``(coords, units, limit, budget)`` projections in parallel across threads.
    fn project_many<'py>(
        &self,
        py: Python<'py>,
        jobs: Vec<(Vec<u32>, Vec<u32>, usize, u64)>,
    ) -> PyResult<Vec<Bound<'py, PyAny>>> {
        use tbe_kernels::satproject::Stop;
        for (coords, units, _, _) in &jobs {
            if coords.iter().chain(units).any(|&v| v == 0 || v > u32::MAX / 4) {
                return Err(PyValueError::new_err("variables are numbered from 1"));
            }
        }
        let results = py.detach(|| {
            tbe_kernels::par::map_indexed(&jobs, 0, 1, |(coords, units, limit, budget)| {
                self.inner.project(coords, units, *limit, *budget)
            })
        });
        let mut out = Vec::with_capacity(results.len());
        for res in results {
            match res {
                Ok(patterns) => out.push(patterns.into_pyobject(py)?.into_any()),
                Err(Stop::Limit) => out.push(pyo3::types::PyString::new(py, "limit").into_any()),
                Err(Stop::Budget) => out.push(pyo3::types::PyString::new(py, "budget").into_any()),
            }
        }
        Ok(out)
    }
}

/// A clause set prepared for `tbe_kernels::unitprop`: unit propagation of assumptions, as
/// PySAT's ``Solver.propagate`` does it on a solver that was only given the clauses
/// (`profile_dag.OperatorEngine`).
#[pyclass(name = "UnitPropagator", module = "topology_by_example._query")]
pub struct PyUnitPropagator {
    inner: tbe_kernels::unitprop::UnitPropagator,
}

#[pymethods]
impl PyUnitPropagator {
    /// ``clauses``: sequences of literals ``±v`` for variables ``v ≥ 1``.
    #[new]
    fn new(py: Python<'_>, clauses: Vec<Vec<i32>>) -> PyResult<Self> {
        py.detach(|| tbe_kernels::unitprop::UnitPropagator::new(&clauses))
            .map(|inner| PyUnitPropagator { inner })
            .ok_or_else(|| PyValueError::new_err("a literal is zero or of a variable out of range"))
    }

    /// ``(True, literals)`` with the literals the assumptions set and propagate, in no particular
    /// order, or ``(False, [])`` on a conflict. Not among them: the literals the clauses give on
    /// their own, and those that ``given`` sets and propagates (the propagation is that of the
    /// clauses with the literals of ``given`` as further unit clauses).
    #[pyo3(signature = (assumptions, given=Vec::new()))]
    fn propagate(&mut self, assumptions: Vec<i32>, given: Vec<i32>) -> PyResult<(bool, Vec<i32>)> {
        match self.inner.propagate(&given, &assumptions) {
            Ok(Some(lits)) => Ok((true, lits)),
            Ok(None) => Ok((false, Vec::new())),
            Err(()) => Err(PyValueError::new_err("an assumption is zero or of a variable out of range")),
        }
    }

    /// The distinct ``(signs, flag)`` over all pairs of a member of ``outer`` and one of
    /// ``inner``, each an ``(assumptions, flag)``: a result is flagged if either argument is.
    /// Character ``i`` of ``signs`` describes ``propagate(given + assumptions)`` at
    /// ``columns[i] = (variable, zero, preset)``: ``0`` if the variable has
    /// the value ``zero``, ``1`` if it has the other one, and else ``?``, or the ``0`` or ``1``
    /// belonging to the value ``preset`` unless that is ``None``. Variable 0 has no value.
    /// ``None`` if a pair is inconsistent.
    #[allow(clippy::type_complexity)]
    fn sign_rows(
        &mut self,
        py: Python<'_>,
        given: Vec<i32>,
        outer: Vec<(Vec<i32>, bool)>,
        inner: Vec<(Vec<i32>, bool)>,
        columns: Vec<(u32, bool, Option<bool>)>,
    ) -> PyResult<Option<Vec<(String, bool)>>> {
        let columns: Vec<_> = columns
            .into_iter()
            .map(|(var, zero, preset)| tbe_kernels::unitprop::SignColumn {
                var,
                zero,
                absent: preset.map_or(b'?', |value| b'0' + u8::from(value != zero)),
            })
            .collect();
        let inner_self = &mut self.inner;
        let rows = py
            .detach(|| inner_self.sign_rows(&given, &outer, &inner, &columns))
            .map_err(|()| PyValueError::new_err("an assumption is zero or of a variable out of range"))?;
        Ok(rows.map(|rows| {
            rows.into_iter()
                .map(|(signs, flag)| (signs.into_iter().map(char::from).collect(), flag))
                .collect()
        }))
    }

    /// What ``OperatorEngine.evaluate_edge_literals`` reads off a propagation of
    /// ``assumptions`` with ``given`` (as in ``propagate``): ``None`` on a conflict, or if a
    /// literal of ``ambient`` shifted by ``offset`` is not propagated, or a variable of
    /// ``targets`` shifted by ``offset`` is propagated with neither sign; otherwise the integer
    /// with bit ``i`` set where ``targets[i]`` is propagated true.
    fn edge_bits<'py>(
        &mut self,
        py: Python<'py>,
        given: Vec<i32>,
        assumptions: Vec<i32>,
        offset: i64,
        ambient: Vec<i64>,
        targets: Vec<i64>,
    ) -> PyResult<Option<Bound<'py, PyAny>>> {
        match self.inner.edge_bits(&given, &assumptions, offset, &ambient, &targets) {
            Ok(Some(bytes)) => {
                let int = py.get_type::<pyo3::types::PyInt>();
                let raw = pyo3::types::PyBytes::new(py, &bytes);
                Ok(Some(int.call_method1("from_bytes", (raw, "little"))?))
            }
            Ok(None) => Ok(None),
            Err(()) => Err(PyValueError::new_err("an assumption is zero or of a variable out of range")),
        }
    }

    /// ``[edge_bits(given, shared + assumptions, offset, ambient, targets) for assumptions in
    /// each]``, with the propagation of ``shared`` done once.
    fn edge_bits_each<'py>(
        &mut self,
        py: Python<'py>,
        given: Vec<i32>,
        shared: Vec<i32>,
        each: Vec<Vec<i32>>,
        offset: i64,
        ambient: Vec<i64>,
        targets: Vec<i64>,
    ) -> PyResult<Vec<Option<Bound<'py, PyAny>>>> {
        let answers = self
            .inner
            .edge_bits_each(&given, &shared, &each, offset, &ambient, &targets)
            .map_err(|()| PyValueError::new_err("an assumption is zero or of a variable out of range"))?;
        let int = py.get_type::<pyo3::types::PyInt>();
        answers
            .into_iter()
            .map(|answer| match answer {
                Some(bytes) => {
                    let raw = pyo3::types::PyBytes::new(py, &bytes);
                    Ok(Some(int.call_method1("from_bytes", (raw, "little"))?))
                }
                None => Ok(None),
            })
            .collect()
    }

    /// Parallel matrix evaluation over `shared_list × each`, returning unique non-None ints.
    fn edge_bits_matrix_unique<'py>(
        &mut self,
        py: Python<'py>,
        given: Vec<i32>,
        shared_list: Vec<Vec<i32>>,
        each: Vec<Vec<i32>>,
        offset: i64,
        ambient: Vec<i64>,
        targets: Vec<i64>,
    ) -> PyResult<Vec<Bound<'py, PyAny>>> {
        let inner = &mut self.inner;
        let answers = py
            .detach(|| inner.edge_bits_matrix_unique(&given, &shared_list, &each, offset, &ambient, &targets))
            .map_err(|()| PyValueError::new_err("an assumption is zero or of a variable out of range"))?;
        let int = py.get_type::<pyo3::types::PyInt>();
        answers
            .into_iter()
            .map(|bytes| {
                let raw = pyo3::types::PyBytes::new(py, &bytes);
                int.call_method1("from_bytes", (raw, "little"))
            })
            .collect()
    }

    /// Parallel evaluation over multiple `given` sets × `each`, returning unique non-None ints.
    fn edge_bits_multi_given_unique<'py>(
        &mut self,
        py: Python<'py>,
        givens: Vec<Vec<i32>>,
        each: Vec<Vec<i32>>,
        offset: i64,
        ambient: Vec<i64>,
        targets: Vec<i64>,
    ) -> PyResult<Vec<Bound<'py, PyAny>>> {
        let inner = &mut self.inner;
        let answers = py
            .detach(|| inner.edge_bits_multi_given_unique(&givens, &each, offset, &ambient, &targets))
            .map_err(|()| PyValueError::new_err("an assumption is zero or of a variable out of range"))?;
        let int = py.get_type::<pyo3::types::PyInt>();
        answers
            .into_iter()
            .map(|bytes| {
                let raw = pyo3::types::PyBytes::new(py, &bytes);
                int.call_method1("from_bytes", (raw, "little"))
            })
            .collect()
    }

    /// Parallel matrix evaluation over `shared_list × each`, returning indexed `list[list[int | None]]`.
    fn edge_bits_matrix_indexed<'py>(
        &mut self,
        py: Python<'py>,
        given: Vec<i32>,
        shared_list: Vec<Vec<i32>>,
        each: Vec<Vec<i32>>,
        offset: i64,
        ambient: Vec<i64>,
        targets: Vec<i64>,
    ) -> PyResult<Vec<Vec<Option<Bound<'py, PyAny>>>>> {
        let inner = &mut self.inner;
        let matrix = py
            .detach(|| inner.edge_bits_matrix_indexed(&given, &shared_list, &each, offset, &ambient, &targets))
            .map_err(|()| PyValueError::new_err("an assumption is zero or of a variable out of range"))?;
        let int = py.get_type::<pyo3::types::PyInt>();
        matrix
            .into_iter()
            .map(|row| {
                row.into_iter()
                    .map(|item| {
                        item.map(|bytes| {
                            let raw = pyo3::types::PyBytes::new(py, &bytes);
                            int.call_method1("from_bytes", (raw, "little"))
                        })
                        .transpose()
                    })
                    .collect::<PyResult<Vec<_>>>()
            })
            .collect()
    }
}

/// The rules of a string rewriting system, for normal forms (`tbe_kernels::rewrite`; the
/// Python reference is ``KnuthBendix.normal_form_reference`` in
/// ``tools/finite_t0_group_certificates.py``). Letters are ``0..alphabet``.
#[pyclass(name = "RewriteTrie", module = "topology_by_example._query")]
pub struct PyRewriteTrie {
    inner: tbe_kernels::rewrite::RewriteTrie,
}

fn rewrite_refused(why: tbe_kernels::rewrite::Refused) -> PyErr {
    use tbe_kernels::rewrite::Refused;
    match why {
        Refused::Letter => pyo3::exceptions::PyIndexError::new_err("a letter outside the alphabet"),
        Refused::Overlap => PyValueError::new_err("a left-hand side inside another"),
        Refused::Missing => pyo3::exceptions::PyKeyError::new_err("no rule with that left-hand side"),
    }
}

#[pymethods]
impl PyRewriteTrie {
    #[new]
    fn new(alphabet: usize) -> Self {
        PyRewriteTrie { inner: tbe_kernels::rewrite::RewriteTrie::new(alphabet) }
    }

    /// Add the rule ``lhs -> rhs``, or give the rule ``lhs`` the right-hand side ``rhs``.
    fn set(&mut self, lhs: Vec<u32>, rhs: Vec<u32>) -> PyResult<()> {
        self.inner.set(&lhs, &rhs).map_err(rewrite_refused)
    }

    fn remove(&mut self, lhs: Vec<u32>) -> PyResult<()> {
        self.inner.remove(&lhs).map_err(rewrite_refused)
    }

    fn __len__(&self) -> usize {
        self.inner.len()
    }

    /// The normal form of ``after + word`` as a tuple, for ``after`` with no left-hand side in it.
    #[pyo3(signature = (word, after=Vec::new()))]
    fn normal_form<'py>(
        &self,
        py: Python<'py>,
        word: Vec<u32>,
        after: Vec<u32>,
    ) -> PyResult<Bound<'py, pyo3::types::PyTuple>> {
        let out = self.inner.normal_form(&word, &after).map_err(rewrite_refused)?;
        pyo3::types::PyTuple::new(py, out)
    }

    /// Enumerate short words and find all `(word, n)` with `nf(word) != ()` and `nf(word^n) == ()`.
    fn find_torsion_candidates<'py>(
        &self,
        py: Python<'py>,
        gens: usize,
        max_len: usize,
        max_power: usize,
    ) -> PyResult<Vec<(Bound<'py, pyo3::types::PyTuple>, usize)>> {
        let hits = self
            .inner
            .find_torsion_candidates(gens, max_len, max_power)
            .map_err(rewrite_refused)?;
        hits.into_iter()
            .map(|(w, n)| Ok((pyo3::types::PyTuple::new(py, w)?, n)))
            .collect()
    }
}

/// Fast Rust bitset matcher for `conditional_row_witnesses.match_rows`.
///
/// Takes `rows: list[list[(prop, bool)]]` (one literal list per row) and an iterable of
/// `(name, values_dict, requires)` candidates. Returns `(row_idx, name, requires)` for each
/// first match of `(row_idx, name)`.
#[pyfunction]
pub fn match_row_bitsets(
    py: Python<'_>,
    rows: Vec<Vec<(String, bool)>>,
    candidates: &Bound<'_, PyAny>,
) -> PyResult<Vec<(usize, String, Py<PyAny>)>> {
    use pyo3::types::{PyDict, PyString};
    use rustc_hash::{FxHashMap, FxHashSet};

    let mut prop_index: FxHashMap<String, usize> = FxHashMap::default();
    let mut prop_names: Vec<String> = Vec::new();
    let mut lit_freq: FxHashMap<(usize, bool), usize> = FxHashMap::default();
    let mut row_lits: Vec<Vec<(usize, bool)>> = Vec::with_capacity(rows.len());

    for lits in &rows {
        let mut parsed = Vec::with_capacity(lits.len());
        for (p, v) in lits {
            let pi = match prop_index.get(p) {
                Some(&idx) => idx,
                None => {
                    let idx = prop_names.len();
                    prop_index.insert(p.clone(), idx);
                    prop_names.push(p.clone());
                    idx
                }
            };
            *lit_freq.entry((pi, *v)).or_insert(0) += 1;
            parsed.push((pi, *v));
        }
        row_lits.push(parsed);
    }

    let n_props = prop_names.len();
    let words = n_props.div_ceil(64);
    let mut row_masks: Vec<(Vec<u64>, Vec<u64>)> = Vec::with_capacity(rows.len());
    let mut always_rows: Vec<usize> = Vec::new();
    let mut buckets: Vec<Vec<usize>> = vec![Vec::new(); n_props * 2];

    for (ri, lits) in row_lits.iter().enumerate() {
        let mut tmask = vec![0u64; words];
        let mut fmask = vec![0u64; words];
        for &(pi, v) in lits {
            let w = pi / 64;
            let bit = 1u64 << (pi % 64);
            if v {
                tmask[w] |= bit;
            } else {
                fmask[w] |= bit;
            }
        }
        row_masks.push((tmask, fmask));
        if lits.is_empty() {
            always_rows.push(ri);
        } else {
            let best = *lits
                .iter()
                .min_by_key(|lit| lit_freq[*lit])
                .expect("non-empty lits");
            let bidx = best.0 * 2 + (best.1 as usize);
            buckets[bidx].push(ri);
        }
    }

    let py_prop_keys: Vec<Py<PyString>> = prop_names
        .iter()
        .map(|s| PyString::new(py, s).unbind())
        .collect();

    let mut seen: FxHashSet<(usize, String)> = FxHashSet::default();
    let mut out: Vec<(usize, String, Py<PyAny>)> = Vec::new();
    let mut cand_t = vec![0u64; words];
    let mut cand_f = vec![0u64; words];
    let mut active_buckets: Vec<usize> = Vec::with_capacity(n_props);

    for item in candidates.try_iter()? {
        let item = item?;
        let name: String = item.get_item(0)?.extract()?;
        let values = item.get_item(1)?;
        let requires = item.get_item(2)?.unbind();

        cand_t.fill(0);
        cand_f.fill(0);
        active_buckets.clear();

        if let Ok(dict) = values.cast::<PyDict>() {
            if dict.len() > n_props {
                for (pi, key) in py_prop_keys.iter().enumerate() {
                    if let Some(val) = dict.get_item(key.bind(py))? {
                        let flag = if let Ok(b) = val.extract::<bool>() {
                            Some(b)
                        } else if let Ok(i) = val.extract::<i64>() {
                            if i == 1 { Some(true) } else if i == 0 { Some(false) } else { None }
                        } else {
                            None
                        };
                        if let Some(v) = flag {
                            let w = pi / 64;
                            let bit = 1u64 << (pi % 64);
                            if v {
                                cand_t[w] |= bit;
                            } else {
                                cand_f[w] |= bit;
                            }
                            let bidx = pi * 2 + (v as usize);
                            if !buckets[bidx].is_empty() {
                                active_buckets.push(bidx);
                            }
                        }
                    }
                }
            } else {
                for (k, val) in dict.iter() {
                    let Ok(ks) = k.cast::<PyString>() else { continue };
                    let Ok(kstr) = ks.to_str() else { continue };
                    let Some(&pi) = prop_index.get(kstr) else { continue };
                    let flag = if let Ok(b) = val.extract::<bool>() {
                        Some(b)
                    } else if let Ok(i) = val.extract::<i64>() {
                        if i == 1 { Some(true) } else if i == 0 { Some(false) } else { None }
                    } else {
                        None
                    };
                    if let Some(v) = flag {
                        let w = pi / 64;
                        let bit = 1u64 << (pi % 64);
                        if v {
                            cand_t[w] |= bit;
                        } else {
                            cand_f[w] |= bit;
                        }
                        let bidx = pi * 2 + (v as usize);
                        if !buckets[bidx].is_empty() {
                            active_buckets.push(bidx);
                        }
                    }
                }
            }
        } else {
            // Generic Mapping fallback
            for (pi, key) in py_prop_keys.iter().enumerate() {
                if let Ok(val) = values.call_method1("get", (key.bind(py),)) {
                    if !val.is_none() {
                        let flag = if let Ok(b) = val.extract::<bool>() {
                            Some(b)
                        } else if let Ok(i) = val.extract::<i64>() {
                            if i == 1 { Some(true) } else if i == 0 { Some(false) } else { None }
                        } else {
                            None
                        };
                        if let Some(v) = flag {
                            let w = pi / 64;
                            let bit = 1u64 << (pi % 64);
                            if v {
                                cand_t[w] |= bit;
                            } else {
                                cand_f[w] |= bit;
                            }
                            let bidx = pi * 2 + (v as usize);
                            if !buckets[bidx].is_empty() {
                                active_buckets.push(bidx);
                            }
                        }
                    }
                }
            }
        }

        for &bidx in &active_buckets {
            for &ri in &buckets[bidx] {
                let (ref need_t, ref need_f) = row_masks[ri];
                let ok = (0..words)
                    .all(|w| (need_t[w] & cand_t[w]) == need_t[w] && (need_f[w] & cand_f[w]) == need_f[w]);
                if ok && seen.insert((ri, name.clone())) {
                    out.push((ri, name.clone(), requires.clone_ref(py)));
                }
            }
        }
        for &ri in &always_rows {
            if seen.insert((ri, name.clone())) {
                out.push((ri, name.clone(), requires.clone_ref(py)));
            }
        }
    }

    Ok(out)
}

/// Todd–Coxeter enumeration of the cosets of the subgroup generated by the words ``subgens``
/// (`tbe_kernels::cosets`; the Python references are ``todd_coxeter_reference`` in
/// ``tools/finite_t0_reduce.py`` and ``coset_enumerate_reference`` in
/// ``tools/finite_t0_rules_groups.py``): the table, or ``None`` past ``limit`` cosets.
#[pyfunction]
#[pyo3(signature = (gens, rels, limit, subgens=Vec::new()))]
pub fn todd_coxeter(
    py: Python<'_>,
    gens: usize,
    rels: Vec<Vec<u32>>,
    limit: usize,
    subgens: Vec<Vec<u32>>,
) -> PyResult<Option<Vec<Vec<u32>>>> {
    py.detach(|| tbe_kernels::cosets::coset_table(gens, &rels, &subgens, limit))
        .map_err(|()| pyo3::exceptions::PyIndexError::new_err("a letter of a word outside the generators"))
}

/// What `mathematical_json` knows of a class of records: its fields in the order of their
/// names, each with the name as a JSON string.
type RecordFields = Option<std::rc::Rc<Vec<(Vec<u8>, Py<pyo3::types::PyString>)>>>;

struct MathematicalJson<'a, 'py> {
    py: Python<'py>,
    out: Vec<u8>,
    fields_of: &'a Bound<'py, PyAny>,
    /// by the address of a type (the values hold their types for the length of the call)
    records: rustc_hash::FxHashMap<usize, RecordFields>,
    scratch: Vec<(*const u8, usize, *mut pyo3::ffi::PyObject)>,
}

/// A string as ``json.dumps(..., ensure_ascii=False)`` writes it.
fn json_string(text: &str, out: &mut Vec<u8>) {
    out.push(b'"');
    let bytes = text.as_bytes();
    let mut from = 0;
    for (i, &b) in bytes.iter().enumerate() {
        if b >= 0x20 && b != b'"' && b != b'\\' {
            continue;
        }
        out.extend_from_slice(&bytes[from..i]);
        from = i + 1;
        match b {
            b'"' => out.extend_from_slice(b"\\\""),
            b'\\' => out.extend_from_slice(b"\\\\"),
            b'\n' => out.extend_from_slice(b"\\n"),
            b'\r' => out.extend_from_slice(b"\\r"),
            b'\t' => out.extend_from_slice(b"\\t"),
            0x08 => out.extend_from_slice(b"\\b"),
            0x0c => out.extend_from_slice(b"\\f"),
            _ => out.extend_from_slice(format!("\\u{b:04x}").as_bytes()),
        }
    }
    out.extend_from_slice(&bytes[from..]);
    out.push(b'"');
}

#[inline]
fn push_i64_dec(out: &mut Vec<u8>, n: i64) {
    let mut buf = [0u8; 24];
    let neg = n < 0;
    let mut v = n.unsigned_abs();
    let mut i = buf.len();
    loop {
        i -= 1;
        buf[i] = b'0' + (v % 10) as u8;
        v /= 10;
        if v == 0 {
            break;
        }
    }
    if neg {
        i -= 1;
        buf[i] = b'-';
    }
    out.extend_from_slice(&buf[i..]);
}

impl MathematicalJson<'_, '_> {
    /// Write the value; false for one that is left to the reference.
    fn write_ptr(&mut self, ptr: *mut pyo3::ffi::PyObject, depth: usize) -> PyResult<bool> {
        use pyo3::ffi;
        use pyo3::types::PyString;
        if depth > 64 {
            return Ok(false);
        }
        if ptr == unsafe { ffi::Py_None() } {
            self.out.extend_from_slice(b"null");
            return Ok(true);
        }
        let ty = unsafe { ffi::Py_TYPE(ptr) };
        if ty == &raw mut ffi::PyUnicode_Type {
            let mut len: ffi::Py_ssize_t = 0;
            let data = unsafe { ffi::PyUnicode_AsUTF8AndSize(ptr, &mut len) };
            if data.is_null() {
                unsafe { ffi::PyErr_Clear() };
                return Ok(false);
            }
            let text = unsafe {
                std::str::from_utf8_unchecked(std::slice::from_raw_parts(data as *const u8, len as usize))
            };
            json_string(text, &mut self.out);
            return Ok(true);
        }
        if ty == &raw mut ffi::PyBool_Type {
            self.out.extend_from_slice(if ptr == unsafe { ffi::Py_True() } { b"true" } else { b"false" });
            return Ok(true);
        }
        if ty == &raw mut ffi::PyLong_Type {
            let mut overflow: std::ffi::c_int = 0;
            let v = unsafe { ffi::PyLong_AsLongLongAndOverflow(ptr, &mut overflow) };
            if overflow == 0 && !(v == -1 && unsafe { !ffi::PyErr_Occurred().is_null() }) {
                push_i64_dec(&mut self.out, v);
            } else {
                unsafe {
                    if !ffi::PyErr_Occurred().is_null() {
                        return Err(PyErr::fetch(self.py));
                    }
                    let s = ffi::PyObject_Str(ptr);
                    if s.is_null() {
                        return Err(PyErr::fetch(self.py));
                    }
                    let mut len: ffi::Py_ssize_t = 0;
                    let data = ffi::PyUnicode_AsUTF8AndSize(s, &mut len);
                    if data.is_null() {
                        ffi::Py_DECREF(s);
                        return Err(PyErr::fetch(self.py));
                    }
                    self.out.extend_from_slice(std::slice::from_raw_parts(data as *const u8, len as usize));
                    ffi::Py_DECREF(s);
                }
            }
            return Ok(true);
        }
        if ty == &raw mut ffi::PyList_Type {
            self.out.push(b'[');
            let n = unsafe { ffi::PyList_GET_SIZE(ptr) };
            for i in 0..n {
                if i > 0 {
                    self.out.push(b',');
                }
                let item = unsafe { ffi::PyList_GET_ITEM(ptr, i) };
                if !self.write_ptr(item, depth + 1)? {
                    return Ok(false);
                }
            }
            self.out.push(b']');
            return Ok(true);
        }
        if ty == &raw mut ffi::PyTuple_Type {
            self.out.push(b'[');
            let n = unsafe { ffi::PyTuple_GET_SIZE(ptr) };
            for i in 0..n {
                if i > 0 {
                    self.out.push(b',');
                }
                let item = unsafe { ffi::PyTuple_GET_ITEM(ptr, i) };
                if !self.write_ptr(item, depth + 1)? {
                    return Ok(false);
                }
            }
            self.out.push(b']');
            return Ok(true);
        }
        if ty == &raw mut ffi::PyDict_Type {
            let base = self.scratch.len();
            let mut pos: ffi::Py_ssize_t = 0;
            let mut key: *mut ffi::PyObject = std::ptr::null_mut();
            let mut val: *mut ffi::PyObject = std::ptr::null_mut();
            let mut sorted = true;
            let mut prev: Option<&[u8]> = None;
            while unsafe { ffi::PyDict_Next(ptr, &mut pos, &mut key, &mut val) } != 0 {
                if unsafe { ffi::Py_TYPE(key) } != &raw mut ffi::PyUnicode_Type {
                    self.scratch.truncate(base);
                    return Ok(false);
                }
                let mut len: ffi::Py_ssize_t = 0;
                let data = unsafe { ffi::PyUnicode_AsUTF8AndSize(key, &mut len) };
                if data.is_null() {
                    unsafe { ffi::PyErr_Clear() };
                    self.scratch.truncate(base);
                    return Ok(false);
                }
                let kb = unsafe { std::slice::from_raw_parts(data as *const u8, len as usize) };
                if let Some(p) = prev {
                    if kb < p {
                        sorted = false;
                    }
                }
                prev = Some(kb);
                self.scratch.push((kb.as_ptr(), kb.len(), val));
            }
            let end = self.scratch.len();
            if !sorted && end - base > 1 {
                self.scratch[base..end].sort_unstable_by(|a, b| {
                    let sa = unsafe { std::slice::from_raw_parts(a.0, a.1) };
                    let sb = unsafe { std::slice::from_raw_parts(b.0, b.1) };
                    sa.cmp(sb)
                });
            }
            self.out.push(b'{');
            for idx in base..end {
                if idx > base {
                    self.out.push(b',');
                }
                let (kp, kl, vp) = self.scratch[idx];
                let ks = unsafe { std::str::from_utf8_unchecked(std::slice::from_raw_parts(kp, kl)) };
                json_string(ks, &mut self.out);
                self.out.push(b':');
                if !self.write_ptr(vp, depth + 1)? {
                    self.scratch.truncate(base);
                    return Ok(false);
                }
            }
            self.scratch.truncate(base);
            self.out.push(b'}');
            return Ok(true);
        }
        let known = match self.records.get(&(ty as usize)) {
            Some(known) => known.clone(),
            None => {
                let value = unsafe { Bound::from_borrowed_ptr(self.py, ptr) };
                let names = self.fields_of.call1((&value,))?;
                let known = if names.is_none() {
                    None
                } else {
                    let mut fields = Vec::new();
                    for name in names.try_iter()? {
                        let name = name?.cast_into::<PyString>()?;
                        let Ok(text) = name.to_str() else { return Ok(false) };
                        let mut key = Vec::new();
                        json_string(text, &mut key);
                        fields.push((text.to_owned(), key, name.unbind()));
                    }
                    fields.sort_by(|a, b| a.0.cmp(&b.0));
                    if fields.windows(2).any(|w| w[0].0 == w[1].0) {
                        return Ok(false);
                    }
                    Some(std::rc::Rc::new(fields.into_iter().map(|(_, key, name)| (key, name)).collect()))
                };
                self.records.insert(ty as usize, known.clone());
                known
            }
        };
        let Some(fields) = known else { return Ok(false) };
        self.out.push(b'{');
        for (i, (key, name)) in fields.iter().enumerate() {
            if i > 0 {
                self.out.push(b',');
            }
            self.out.extend_from_slice(key);
            self.out.push(b':');
            let attr = unsafe { ffi::PyObject_GetAttr(ptr, name.as_ptr()) };
            if attr.is_null() {
                return Err(PyErr::fetch(self.py));
            }
            let res = self.write_ptr(attr, depth + 1);
            unsafe { ffi::Py_DECREF(attr) };
            if !res? {
                return Ok(false);
            }
        }
        self.out.push(b'}');
        Ok(true)
    }
}

/// The JSON text, in UTF-8, that `sparse_studies.input_digest` hashes: ``json.dumps`` (sorted
/// keys, no spaces, not only ASCII) of ``sparse_studies._mathematical(value)``, written in one
/// pass over the records. ``fields_of(record)`` gives the names of the mathematical fields of
/// a record's class, or ``None`` for a value that is not a record. ``None`` for a value with
/// anything in it but strings, integers, booleans, ``None``, lists, tuples, dictionaries with
/// strings for keys (all of exactly those types) and such records: the reference handles it.
#[pyfunction]
pub fn mathematical_json<'py>(
    py: Python<'py>,
    value: &Bound<'py, PyAny>,
    fields_of: &Bound<'py, PyAny>,
) -> PyResult<Option<Bound<'py, pyo3::types::PyBytes>>> {
    let mut writer = MathematicalJson {
        py,
        out: Vec::with_capacity(1 << 18),
        fields_of,
        records: Default::default(),
        scratch: Vec::with_capacity(64),
    };
    Ok(if writer.write_ptr(value.as_ptr(), 0)? { Some(pyo3::types::PyBytes::new(py, &writer.out)) } else { None })
}

fn biguint_to_py(py: Python<'_>, n: &tbe_kernels::modelcount::BigUint) -> PyResult<Py<PyAny>> {
    if let Some(u) = n.to_u64() {
        return Ok(u.into_pyobject(py)?.into_any().unbind());
    }
    let bytes = n.to_le_bytes();
    let py_int = py.get_type::<pyo3::types::PyInt>();
    let obj = py_int.call_method1("from_bytes", (pyo3::types::PyBytes::new(py, &bytes), "little"))?;
    Ok(obj.unbind())
}

/// Prepared CNF base for repeated exact (projected) `#SAT` queries (`profile_dag.TheoryCNF`).
#[pyclass(name = "ModelCounter", module = "topology_by_example._query", frozen)]
pub struct PyModelCounter {
    inner: tbe_kernels::modelcount::ClauseBase,
}

#[pymethods]
impl PyModelCounter {
    #[new]
    fn new(nvars: usize, clauses: Vec<Vec<i32>>) -> PyResult<Self> {
        let inner = tbe_kernels::modelcount::ClauseBase::new(nvars, &clauses)
            .map_err(PyValueError::new_err)?;
        Ok(Self { inner })
    }

    #[pyo3(signature = (extra_clauses=vec![], project=None, nvars=None))]
    fn count(
        &self,
        py: Python<'_>,
        extra_clauses: Vec<Vec<i32>>,
        project: Option<Vec<i32>>,
        nvars: Option<usize>,
    ) -> PyResult<(Py<PyAny>, usize, usize, usize)> {
        let (n, st) = py
            .detach(|| self.inner.count(nvars, &extra_clauses, project.as_deref()))
            .map_err(PyValueError::new_err)?;
        Ok((biguint_to_py(py, &n)?, st.nodes, st.cache_hits, st.sat_calls))
    }
}

/// Exact (projected) `#SAT` model counter (`modelcount.count_models`).
#[pyfunction]
#[pyo3(signature = (clauses, nvars, project=None))]
pub fn count_models(
    py: Python<'_>,
    clauses: Vec<Vec<i32>>,
    nvars: usize,
    project: Option<Vec<i32>>,
) -> PyResult<(Py<PyAny>, usize, usize, usize)> {
    let (n, st) = py
        .detach(|| tbe_kernels::modelcount::count_models(nvars, &clauses, project.as_deref()))
        .map_err(PyValueError::new_err)?;
    Ok((biguint_to_py(py, &n)?, st.nodes, st.cache_hits, st.sat_calls))
}

fn parsed_module_to_py(
    py: Python<'_>,
    m: tbe_kernels::leanparse::ParsedModule,
) -> PyResult<Py<PyAny>> {
    use pyo3::types::{PyList, PyString};
    use tbe_kernels::leanparse::ParsedItem;

    let empty_opens = PyTuple::empty(py);
    let items = PyList::empty(py);
    for it in m.items {
        match it {
            ParsedItem::Doc { text, line } => {
                items.append((0u8, text, line))?;
            }
            ParsedItem::Context {
                text,
                line,
                namespace,
                opens,
            } => {
                let ns = PyString::intern(py, &namespace);
                let opens_t = if opens.is_empty() {
                    empty_opens.clone()
                } else {
                    PyTuple::new(py, opens.iter())?
                };
                items.append((1u8, text, line, ns, opens_t))?;
            }
            ParsedItem::Decl(d) => {
                let kind = PyString::intern(py, &d.kind);
                let ns = PyString::intern(py, &d.namespace);
                let opens_t = if d.opens.is_empty() {
                    empty_opens.clone()
                } else {
                    PyTuple::new(py, d.opens.iter())?
                };
                items.append((
                    2u8,
                    kind,
                    d.name,
                    d.anchor,
                    d.line,
                    ns,
                    opens_t,
                    d.doc,
                    d.statement,
                    d.proof,
                    d.label,
                    d.subject,
                ))?;
            }
        }
    }
    let out = (
        m.name,
        m.path,
        m.imports,
        items,
        m.role,
        m.certificate_mode,
        m.endpoints,
        m.source_sha256,
    );
    Ok(out.into_pyobject(py)?.into_any().unbind())
}

/// Rust-owned collection of parsed Lean modules (`parse_lean_library`), passed directly
/// into `LeanPages` without round-tripping 200k declarations/items back through Python.
#[pyclass(name = "LeanLibrary")]
pub struct PyLeanLibrary {
    pub modules: std::sync::Arc<Vec<tbe_kernels::leanparse::ParsedModule>>,
    /// `decl_name -> (mod_idx, item_idx)` in module order (first-wins, matching `setdefault`).
    pub(crate) decl_index: rustc_hash::FxHashMap<String, (usize, usize)>,
    /// `(subject_kind, subject_key, mod_idx, anchor)` for content-check modules.
    check_anchors: Vec<(String, String, usize, String)>,
    /// Unique non-ASCII characters across all parsed modules (for pre-learning `CharTable`).
    pub(crate) non_ascii_chars: String,
}

fn parsed_decl_to_py(
    py: Python<'_>,
    d: &tbe_kernels::leanparse::ParsedDecl,
    release: bool,
    empty_opens: &Bound<'_, PyTuple>,
) -> PyResult<Py<PyAny>> {
    use pyo3::types::PyString;

    let kind = PyString::intern(py, &d.kind);
    let ns = PyString::intern(py, &d.namespace);
    let opens_t = if d.opens.is_empty() {
        empty_opens.clone()
    } else {
        PyTuple::new(py, d.opens.iter())?
    };
    let is_def = matches!(d.kind.as_str(), "def" | "abbrev" | "opaque");
    let proof_obj: Py<PyAny> = if release && !is_def {
        // Boolean marker: True -> RELEASED, False -> None (avoids allocating
        // ~190k Python strings that Site immediately releases).
        d.proof.is_some().into_pyobject(py)?.to_owned().into_any().unbind()
    } else {
        d.proof.as_deref().into_pyobject(py)?.into_any().unbind()
    };
    let subject_obj: Py<PyAny> = match &d.subject {
        Some((a, b)) => (a.as_str(), b.as_str()).into_pyobject(py)?.into_any().unbind(),
        None => py.None(),
    };
    Ok((
        2u8,
        kind,
        d.name.as_deref(),
        d.anchor.as_str(),
        d.line,
        ns,
        opens_t,
        d.doc.as_deref(),
        d.statement.as_str(),
        proof_obj,
        d.label.as_deref(),
        subject_obj,
    )
        .into_pyobject(py)?
        .into_any()
        .unbind())
}

fn parsed_items_to_py(
    py: Python<'_>,
    m: &tbe_kernels::leanparse::ParsedModule,
    release_nondef_proofs: bool,
) -> PyResult<Py<PyAny>> {
    use pyo3::types::{PyList, PyString};
    use tbe_kernels::leanparse::ParsedItem;

    let empty_opens = PyTuple::empty(py);
    let items = PyList::empty(py);
    let release = release_nondef_proofs && !m.certificate_mode;
    for it in &m.items {
        match it {
            ParsedItem::Doc { text, line } => {
                items.append((0u8, text.as_str(), *line))?;
            }
            ParsedItem::Context {
                text,
                line,
                namespace,
                opens,
            } => {
                let ns = PyString::intern(py, namespace);
                let opens_t = if opens.is_empty() {
                    empty_opens.clone()
                } else {
                    PyTuple::new(py, opens.iter())?
                };
                items.append((1u8, text.as_str(), *line, ns, opens_t))?;
            }
            ParsedItem::Decl(d) => {
                items.append(parsed_decl_to_py(py, d, release, &empty_opens)?)?;
            }
        }
    }
    Ok(items.into_any().unbind())
}

#[pymethods]
impl PyLeanLibrary {
    fn module_items(
        &self,
        py: Python<'_>,
        mod_idx: usize,
        release_nondef_proofs: bool,
    ) -> PyResult<Py<PyAny>> {
        let m = self
            .modules
            .get(mod_idx)
            .ok_or_else(|| PyValueError::new_err("module index out of range"))?;
        parsed_items_to_py(py, m, release_nondef_proofs)
    }

    fn decl_at(
        &self,
        py: Python<'_>,
        mod_idx: usize,
        item_idx: usize,
        release_nondef_proofs: bool,
    ) -> PyResult<Py<PyAny>> {
        let m = self
            .modules
            .get(mod_idx)
            .ok_or_else(|| PyValueError::new_err("module index out of range"))?;
        let item = m
            .items
            .get(item_idx)
            .ok_or_else(|| PyValueError::new_err("item index out of range"))?;
        match item {
            tbe_kernels::leanparse::ParsedItem::Decl(d) => {
                let empty_opens = PyTuple::empty(py);
                let release = release_nondef_proofs && !m.certificate_mode;
                parsed_decl_to_py(py, d, release, &empty_opens)
            }
            _ => Err(PyValueError::new_err("item is not a declaration")),
        }
    }

    fn contains_decl(&self, name: &str) -> bool {
        self.decl_index.contains_key(name)
    }

    fn lookup_decl(&self, name: &str) -> Option<(usize, usize)> {
        self.decl_index.get(name).copied()
    }

    fn lookup_anchor(&self, name: &str) -> Option<(usize, &str)> {
        let &(mod_idx, item_idx) = self.decl_index.get(name)?;
        if let tbe_kernels::leanparse::ParsedItem::Decl(d) = &self.modules[mod_idx].items[item_idx] {
            Some((mod_idx, d.anchor.as_str()))
        } else {
            None
        }
    }

    fn lookup_anchors_dict(
        &self,
        py: Python<'_>,
        names: Vec<String>,
        module_pages: Vec<Py<pyo3::types::PyString>>,
    ) -> PyResult<Py<pyo3::types::PyDict>> {
        let out = pyo3::types::PyDict::new(py);
        for name in names {
            if let Some(&(mod_idx, item_idx)) = self.decl_index.get(&name) {
                if let tbe_kernels::leanparse::ParsedItem::Decl(d) =
                    &self.modules[mod_idx].items[item_idx]
                {
                    let page = module_pages[mod_idx].bind(py);
                    let pair = (page, d.anchor.as_str());
                    out.set_item(&name, pair)?;
                }
            }
        }
        Ok(out.unbind())
    }

    fn decl_count(&self) -> usize {
        self.decl_index.len()
    }

    fn decl_names(&self) -> Vec<&str> {
        self.decl_index.keys().map(String::as_str).collect()
    }

    /// Unique final dot-separated segments of every declaration name in this library, as a Python
    /// `frozenset[str]`, for O(1) rejection of unresolved local identifiers in `Site.lean_resolver`.
    fn decl_tails<'py>(&self, py: Python<'py>) -> PyResult<Bound<'py, pyo3::types::PyFrozenSet>> {
        let mut tails: rustc_hash::FxHashSet<&str> = rustc_hash::FxHashSet::default();
        tails.reserve(self.decl_index.len() / 2 + 16);
        for name in self.decl_index.keys() {
            let tail = match name.rsplit_once('.') {
                Some((_, t)) => t,
                None => name.as_str(),
            };
            tails.insert(tail);
        }
        pyo3::types::PyFrozenSet::new(py, tails)
    }

    fn non_tbe_decl_names(&self) -> Vec<&str> {
        self.decl_index
            .keys()
            .map(String::as_str)
            .filter(|n| !n.starts_with("TopologyByExample."))
            .collect()
    }

    fn check_anchors(&self) -> Vec<(&str, &str, usize, &str)> {
        self.check_anchors
            .iter()
            .map(|(a, b, idx, anc)| (a.as_str(), b.as_str(), *idx, anc.as_str()))
            .collect()
    }

    fn decl_hrefs<'py>(
        &self,
        py: Python<'py>,
        pages: Vec<String>,
    ) -> PyResult<Bound<'py, pyo3::types::PyDict>> {
        use pyo3::types::{PyDict, PyString};
        let out = PyDict::new(py);
        let mut buf = String::with_capacity(128);
        for (name, &(mod_idx, item_idx)) in &self.decl_index {
            let page = pages
                .get(mod_idx)
                .ok_or_else(|| PyValueError::new_err("pages length mismatch"))?;
            if let tbe_kernels::leanparse::ParsedItem::Decl(d) =
                &self.modules[mod_idx].items[item_idx]
            {
                buf.clear();
                buf.push_str(page);
                buf.push('#');
                let frag = tbe_kernels::leanhl::fragment(&d.anchor);
                buf.push_str(&frag);
                out.set_item(name.as_str(), PyString::new(py, &buf))?;
            }
        }
        Ok(out)
    }
}

impl PyLeanLibrary {
    pub(crate) fn build_decl_hrefs_fx(
        &self,
        pages: &[String],
    ) -> Result<rustc_hash::FxHashMap<String, String>, String> {
        let mut out = rustc_hash::FxHashMap::default();
        out.reserve(self.decl_index.len());
        for (name, &(mod_idx, item_idx)) in &self.decl_index {
            let page = pages
                .get(mod_idx)
                .ok_or_else(|| "pages length mismatch".to_string())?;
            if let tbe_kernels::leanparse::ParsedItem::Decl(d) =
                &self.modules[mod_idx].items[item_idx]
            {
                let frag = tbe_kernels::leanhl::fragment(&d.anchor);
                let mut href = String::with_capacity(page.len() + 1 + frag.len());
                href.push_str(page);
                href.push('#');
                href.push_str(&frag);
                out.insert(name.clone(), href);
            }
        }
        Ok(out)
    }

    pub(crate) fn build_decl_hrefs_std(
        &self,
        pages: &[String],
    ) -> Result<std::collections::HashMap<String, String>, String> {
        let mut out = std::collections::HashMap::with_capacity(self.decl_index.len());
        for (name, &(mod_idx, item_idx)) in &self.decl_index {
            let page = pages
                .get(mod_idx)
                .ok_or_else(|| "pages length mismatch".to_string())?;
            if let tbe_kernels::leanparse::ParsedItem::Decl(d) =
                &self.modules[mod_idx].items[item_idx]
            {
                let frag = tbe_kernels::leanhl::fragment(&d.anchor);
                let mut href = String::with_capacity(page.len() + 1 + frag.len());
                href.push_str(page);
                href.push('#');
                href.push_str(&frag);
                out.insert(name.clone(), href);
            }
        }
        Ok(out)
    }
}

/// Read, SHA-256 hash, and parse Lean modules in parallel, returning `(LeanLibrary, module_metas)`.
///
/// Each metadata tuple is `(name, path, imports, role, certificate_mode, endpoints, source_sha256, first_doc)`.
/// Individual module `items` and `decls` are materialized lazily via `LeanLibrary`.
#[pyfunction]
#[pyo3(signature = (jobs, release_nondef_proofs=false))]
pub fn parse_lean_library(
    py: Python<'_>,
    jobs: Vec<(String, String, String, Option<Vec<String>>)>,
    release_nondef_proofs: bool,
) -> PyResult<(Py<PyLeanLibrary>, Vec<Py<PyAny>>)> {
    let _ = release_nondef_proofs;
    let rust_jobs: Vec<tbe_kernels::leanparse::FileJob> = jobs
        .into_iter()
        .map(|(file_path, name, repo_rel, endpoints)| tbe_kernels::leanparse::FileJob {
            file_path,
            name,
            repo_rel,
            endpoints,
        })
        .collect();
    let (arc, decl_index, check_anchors, non_ascii_chars) = py
        .detach(|| -> Result<_, String> {
            let parsed = tbe_kernels::leanparse::parse_files_parallel(&rust_jobs)?;
            let mut decl_index: rustc_hash::FxHashMap<String, (usize, usize)> =
                rustc_hash::FxHashMap::default();
            decl_index.reserve(parsed.len() * 24);
            let mut check_anchors: Vec<(String, String, usize, String)> = Vec::new();
            let mut seen_non_ascii: rustc_hash::FxHashSet<char> = rustc_hash::FxHashSet::default();
            for (mod_idx, m) in parsed.iter().enumerate() {
                for &c in &m.non_ascii_chars {
                    seen_non_ascii.insert(c);
                }
                let is_cc = m.name == "TopologyByExample.Generated.ContentCheck"
                    || m.name.starts_with("TopologyByExample.Generated.ContentCheck.");
                for (item_idx, it) in m.items.iter().enumerate() {
                    if let tbe_kernels::leanparse::ParsedItem::Decl(d) = it {
                        if let Some(ref dname) = d.name {
                            decl_index.entry(dname.clone()).or_insert((mod_idx, item_idx));
                        }
                        if is_cc {
                            if let Some((ref skind, ref skey)) = d.subject {
                                check_anchors.push((
                                    skind.clone(),
                                    skey.clone(),
                                    mod_idx,
                                    d.anchor.clone(),
                                ));
                            }
                        }
                    }
                }
            }
            let mut chars_vec: Vec<char> = seen_non_ascii.into_iter().collect();
            chars_vec.sort_unstable();
            let non_ascii_chars: String = chars_vec.into_iter().collect();
            Ok((std::sync::Arc::new(parsed), decl_index, check_anchors, non_ascii_chars))
        })
        .map_err(PyValueError::new_err)?;
    let mut out = Vec::with_capacity(arc.len());
    for m in arc.iter() {
        let first_doc: Option<&str> = m.items.iter().find_map(|it| match it {
            tbe_kernels::leanparse::ParsedItem::Doc { text, .. } => Some(text.as_str()),
            _ => None,
        });
        let meta = (
            m.name.as_str(),
            m.path.as_str(),
            &m.imports,
            m.role,
            m.certificate_mode,
            &m.endpoints,
            m.source_sha256.as_str(),
            first_doc,
        );
        out.push(meta.into_pyobject(py)?.into_any().unbind());
    }
    let lib = Py::new(
        py,
        PyLeanLibrary {
            modules: arc,
            decl_index,
            check_anchors,
            non_ascii_chars,
        },
    )?;
    Ok((lib, out))
}

/// Walk `lean_dir/TopologyByExample/`, resolve `repo_rel`, and parse all Lean modules in parallel
/// completely outside the Python GIL (`lean_pages.load_library`).
#[pyfunction]
#[pyo3(signature = (lean_dir, repo_root, certificates=None, release_nondef_proofs=false))]
pub fn load_lean_library(
    py: Python<'_>,
    lean_dir: &str,
    repo_root: &str,
    certificates: Option<rustc_hash::FxHashMap<String, Vec<String>>>,
    release_nondef_proofs: bool,
) -> PyResult<(Py<PyLeanLibrary>, Vec<Py<PyAny>>, Vec<String>, bool)> {
    let _ = release_nondef_proofs;
    let certs = certificates.unwrap_or_default();
    let lean_dir_path = std::path::PathBuf::from(lean_dir);
    let repo_root_path = std::path::PathBuf::from(repo_root);
    let (arc, decl_index, check_anchors, non_ascii_chars, file_paths, has_compact) = py
        .detach(|| -> Result<_, String> {
            let jobs = tbe_kernels::leanparse::discover_library_jobs(
                &lean_dir_path,
                &repo_root_path,
                &certs,
            )?;
            let has_compact = jobs
                .iter()
                .any(|j| j.name.starts_with("TopologyByExample.Generated."));
            let file_paths: Vec<String> = jobs.iter().map(|j| j.file_path.clone()).collect();
            let parsed = tbe_kernels::leanparse::parse_files_parallel(&jobs)?;
            let mut decl_index: rustc_hash::FxHashMap<String, (usize, usize)> =
                rustc_hash::FxHashMap::default();
            decl_index.reserve(parsed.len() * 24);
            let mut check_anchors: Vec<(String, String, usize, String)> = Vec::new();
            let mut seen_non_ascii: rustc_hash::FxHashSet<char> = rustc_hash::FxHashSet::default();
            for (mod_idx, m) in parsed.iter().enumerate() {
                for &c in &m.non_ascii_chars {
                    seen_non_ascii.insert(c);
                }
                let is_cc = m.name == "TopologyByExample.Generated.ContentCheck"
                    || m.name.starts_with("TopologyByExample.Generated.ContentCheck.");
                for (item_idx, it) in m.items.iter().enumerate() {
                    if let tbe_kernels::leanparse::ParsedItem::Decl(d) = it {
                        if let Some(ref dname) = d.name {
                            decl_index.entry(dname.clone()).or_insert((mod_idx, item_idx));
                        }
                        if is_cc {
                            if let Some((ref skind, ref skey)) = d.subject {
                                check_anchors.push((
                                    skind.clone(),
                                    skey.clone(),
                                    mod_idx,
                                    d.anchor.clone(),
                                ));
                            }
                        }
                    }
                }
            }
            let mut chars_vec: Vec<char> = seen_non_ascii.into_iter().collect();
            chars_vec.sort_unstable();
            let non_ascii_chars: String = chars_vec.into_iter().collect();
            Ok((
                std::sync::Arc::new(parsed),
                decl_index,
                check_anchors,
                non_ascii_chars,
                file_paths,
                has_compact,
            ))
        })
        .map_err(PyValueError::new_err)?;
    let mut out = Vec::with_capacity(arc.len());
    for m in arc.iter() {
        let first_doc: Option<&str> = m.items.iter().find_map(|it| match it {
            tbe_kernels::leanparse::ParsedItem::Doc { text, .. } => Some(text.as_str()),
            _ => None,
        });
        let meta = (
            m.name.as_str(),
            m.path.as_str(),
            &m.imports,
            m.role,
            m.certificate_mode,
            &m.endpoints,
            m.source_sha256.as_str(),
            first_doc,
        );
        out.push(meta.into_pyobject(py)?.into_any().unbind());
    }
    let lib = Py::new(
        py,
        PyLeanLibrary {
            modules: arc,
            decl_index,
            check_anchors,
            non_ascii_chars,
        },
    )?;
    Ok((lib, out, file_paths, has_compact))
}

/// Parse a single Lean module string (`lean_pages.parse_module`).
#[pyfunction]
#[pyo3(signature = (text, name, path, endpoints=None))]
pub fn parse_lean_module(
    py: Python<'_>,
    text: &str,
    name: &str,
    path: &str,
    endpoints: Option<Vec<String>>,
) -> PyResult<Py<PyAny>> {
    let parsed = py
        .detach(|| {
            tbe_kernels::leanparse::parse_module(
                text,
                name,
                path,
                endpoints.as_deref(),
                String::new(),
            )
        })
        .map_err(PyValueError::new_err)?;
    parsed_module_to_py(py, parsed)
}

/// Read, SHA-256 hash, and parse Lean modules in parallel via rayon (`lean_pages.load_library`).
#[pyfunction]
pub fn parse_lean_files(
    py: Python<'_>,
    jobs: Vec<(String, String, String, Option<Vec<String>>)>,
) -> PyResult<Vec<Py<PyAny>>> {
    let rust_jobs: Vec<tbe_kernels::leanparse::FileJob> = jobs
        .into_iter()
        .map(|(file_path, name, repo_rel, endpoints)| tbe_kernels::leanparse::FileJob {
            file_path,
            name,
            repo_rel,
            endpoints,
        })
        .collect();
    let parsed = py
        .detach(|| tbe_kernels::leanparse::parse_files_parallel(&rust_jobs))
        .map_err(PyValueError::new_err)?;
    let mut out = Vec::with_capacity(parsed.len());
    for m in parsed {
        out.push(parsed_module_to_py(py, m)?);
    }
    Ok(out)
}

/// Map each wanted Lean declaration name to the module(s) declaring it under ``lean_dir/roots``
/// (parallel Rust port of ``tools/check_awards.py::resolve_modules``).
#[pyfunction]
#[pyo3(signature = (lean_dir, roots, wanted, exclude_dir=None))]
pub fn resolve_lean_decl_modules<'py>(
    py: Python<'py>,
    lean_dir: &str,
    roots: Vec<String>,
    wanted: Vec<String>,
    exclude_dir: Option<&str>,
) -> PyResult<Bound<'py, pyo3::types::PyDict>> {
    let wanted_set: rustc_hash::FxHashSet<String> = wanted.into_iter().collect();
    let lean_path = std::path::PathBuf::from(lean_dir);
    let exclude_path = exclude_dir.map(std::path::PathBuf::from);
    let pairs = py
        .detach(|| {
            tbe_kernels::leanparse::resolve_decl_modules(
                &lean_path,
                &roots,
                exclude_path.as_deref(),
                &wanted_set,
            )
        })
        .map_err(PyValueError::new_err)?;
    let out = pyo3::types::PyDict::new(py);
    for (name, mods) in pairs {
        out.set_item(name, mods)?;
    }
    Ok(out)
}

/// Parallel Lean header scanner (`tools/lean_ci_shards.py::_build_graph`).
#[pyfunction]
#[pyo3(signature = (paths, need_lines=None))]
pub fn scan_lean_headers(
    py: Python<'_>,
    paths: Vec<String>,
    need_lines: Option<Vec<bool>>,
) -> PyResult<Vec<(Vec<String>, usize)>> {
    if let Some(ref nl) = need_lines {
        if nl.len() != paths.len() {
            return Err(PyValueError::new_err("need_lines length mismatch"));
        }
    }
    py.detach(|| tbe_kernels::ci_shards::scan_lean_headers(&paths, need_lines.as_deref()))
        .map_err(PyValueError::new_err)
}

/// Native multi-budget wave planner (`tools/lean_ci_shards.py::_plan_remaining_waves`).
#[pyfunction]
#[allow(clippy::too_many_arguments, clippy::type_complexity)]
pub fn plan_ci_waves(
    py: Python<'_>,
    deps: Vec<Vec<u32>>,
    rdeps: Vec<Vec<u32>>,
    cpu: Vec<f64>,
    rcp: Vec<f64>,
    rem0: Vec<u32>,
    done0: Vec<u32>,
    base_merge: Vec<u32>,
    worker_ids: Vec<String>,
    speeds: Vec<f64>,
    start_wave: usize,
    max_waves: usize,
    budgets: Vec<f64>,
    fallback_budget: f64,
    silo_rejoin_candidates: Vec<(String, f64, f64)>,
    elapsed_before_start: f64,
) -> PyResult<(
    Vec<(Vec<Vec<u32>>, Vec<u32>)>,
    Vec<u32>,
    String,
    f64,
    f64,
    f64,
    Option<f64>,
    Vec<(String, usize)>,
    Vec<(Vec<String>, Vec<f64>)>,
)> {
    let graph = tbe_kernels::ci_shards::ShardGraph {
        n: cpu.len(),
        deps,
        rdeps,
        cpu,
        rcp,
    };
    let res = py
        .detach(|| {
            graph.plan_remaining_waves(
                &rem0,
                &done0,
                &base_merge,
                &worker_ids,
                &speeds,
                start_wave,
                max_waves,
                &budgets,
                fallback_budget,
                &silo_rejoin_candidates,
                elapsed_before_start,
            )
        })
        .map_err(PyValueError::new_err)?;
    Ok((
        res.waves,
        res.extra_merge,
        res.mode.to_string(),
        res.budget_s,
        res.md1,
        res.md,
        res.est_rem_score_s,
        res.silo_rejoin,
        res.wave_rosters,
    ))
}

/// Native 4-CPU simulator (`tools/lean_ci_shards.py::_sim_4cpu`).
#[pyfunction]
pub fn sim_ci_4cpu(
    py: Python<'_>,
    deps: Vec<Vec<u32>>,
    cpu: Vec<f64>,
    nodes: Vec<u32>,
) -> PyResult<(f64, f64, f64)> {
    let n = cpu.len();
    let graph = tbe_kernels::ci_shards::ShardGraph {
        n,
        deps,
        rdeps: vec![Vec::new(); n],
        cpu,
        rcp: vec![0.0; n],
    };
    py.detach(|| graph.sim_4cpu(&nodes, None))
        .map_err(PyValueError::new_err)
}

/// Native single-wave CP-first packer (`tools/lean_ci_shards.py::_pack_wave_cp_first`).
#[pyfunction]
#[allow(clippy::too_many_arguments, clippy::type_complexity)]
pub fn pack_ci_wave(
    py: Python<'_>,
    deps: Vec<Vec<u32>>,
    rdeps: Vec<Vec<u32>>,
    cpu: Vec<f64>,
    rcp: Vec<f64>,
    rem: Vec<u32>,
    done: Vec<u32>,
    speeds: Vec<f64>,
    budget: f64,
    max_dup: f64,
) -> PyResult<(Vec<Vec<u32>>, Vec<u32>)> {
    let n = cpu.len();
    let mut rem_mask = vec![false; n];
    for &u in &rem {
        rem_mask[u as usize] = true;
    }
    let mut done_mask = vec![false; n];
    for &u in &done {
        done_mask[u as usize] = true;
    }
    let graph = tbe_kernels::ci_shards::ShardGraph { n, deps, rdeps, cpu, rcp };
    py.detach(|| graph.pack_wave_cp_first(&rem_mask, &done_mask, &speeds, budget, max_dup, None))
        .map_err(PyValueError::new_err)
}

/// Native lexicographic topological order (`tools/lean_ci_shards.py::_topo_order`).
#[pyfunction]
pub fn topo_order_ci(
    py: Python<'_>,
    deps: Vec<Vec<u32>>,
    nodes: Vec<u32>,
) -> PyResult<Vec<u32>> {
    let n = deps.len();
    let mut mask = vec![false; n];
    for &u in &nodes {
        mask[u as usize] = true;
    }
    let graph = tbe_kernels::ci_shards::ShardGraph {
        n,
        deps,
        rdeps: vec![Vec::new(); n],
        cpu: vec![0.0; n],
        rcp: vec![0.0; n],
    };
    py.detach(|| graph.topo_order_lex(&mask))
        .map_err(PyValueError::new_err)
}

/// Batch compute `(ordered_targets, tot, mcp, wall)` for all shards in a wave
/// (`tools/lean_ci_shards.py::_make_wave_records`).
#[pyfunction]
#[allow(clippy::type_complexity)]
pub fn wave_records_ci(
    py: Python<'_>,
    deps: Vec<Vec<u32>>,
    cpu: Vec<f64>,
    shards: Vec<Vec<u32>>,
) -> PyResult<Vec<(Vec<u32>, f64, f64, f64)>> {
    let n = cpu.len();
    let graph = tbe_kernels::ci_shards::ShardGraph {
        n,
        deps,
        rdeps: vec![Vec::new(); n],
        cpu,
        rcp: vec![0.0; n],
    };
    py.detach(|| graph.wave_records(&shards))
        .map_err(PyValueError::new_err)
}

/// Read and parse every `*.yaml` / `*.yml` file directly in `dir` in parallel (fork-safe).
///
/// `known` maps filename -> 32-byte BLAKE3 digest of previously cached file contents.
/// Returns a list of `(name, mtime_ns, size, hash_bytes, closes, cached, parsed_obj, raw_text)`.
#[pyfunction]
#[pyo3(signature = (dir, known=None))]
pub fn read_yaml_dir<'py>(
    py: Python<'py>,
    dir: &str,
    known: Option<Bound<'py, pyo3::types::PyDict>>,
) -> PyResult<Vec<Py<PyAny>>> {
    use pyo3::types::PyBytes;
    let mut known_map = rustc_hash::FxHashMap::default();
    if let Some(d) = known {
        for (k, v) in d.iter() {
            let name: String = k.extract()?;
            let bytes: &[u8] = v.cast::<PyBytes>()?.as_bytes();
            if bytes.len() == 32 {
                let mut h = [0u8; 32];
                h.copy_from_slice(bytes);
                known_map.insert(name, h);
            }
        }
    }
    let dir_path = std::path::PathBuf::from(dir);
    let entries = py
        .detach(|| tbe_kernels::yamlsubset::read_yaml_dir(&dir_path, &known_map))
        .map_err(PyValueError::new_err)?;
    let mut out = Vec::with_capacity(entries.len());
    let mut keys = rustc_hash::FxHashMap::default();
    let mut vals = rustc_hash::FxHashMap::default();
    let common_vals = common_yaml_vals(py);
    for e in &entries {
        let hash_py = PyBytes::new(py, &e.hash);
        let obj: Py<PyAny> = match &e.node {
            Some(n) => yaml_node_interned(py, n, &mut keys, &mut vals, common_vals, false)?.unbind(),
            None => py.None(),
        };
        let tup = (
            e.name.as_str(),
            e.mtime_ns,
            e.size,
            hash_py,
            e.closes,
            e.cached,
            obj,
            e.raw_text.as_deref(),
        );
        out.push(tup.into_pyobject(py)?.into_any().unbind());
    }
    Ok(out)
}

struct ParsedSolution {
    problem_id: String,
    resolution: String,
    date: String,
    contributor: String,
    lean_declaration: String,
    github: String,
    agent: String,
    model: String,
    forcing_declaration: String,
    pr_url: String,
    notes: String,
    points_waived: bool,
    points: Option<i64>,
    side: String,
    equivalent_to: String,
    negated: bool,
}

fn node_to_trimmed_str(n: &tbe_kernels::yamlsubset::Node) -> Option<String> {
    use tbe_kernels::yamlsubset::Node;
    match n {
        Node::Null => Some(String::new()),
        Node::Str(s) => Some(s.trim().to_string()),
        Node::Int(i) => Some(i.to_string()),
        Node::BigInt(s) => Some(s.trim().to_string()),
        Node::Float(f) => Some(f.to_string()),
        Node::Bool(b) => Some(if *b { "True".into() } else { "False".into() }),
        _ => None,
    }
}

fn extract_solution_entry(
    node: &tbe_kernels::yamlsubset::Node,
    expected_pid: &str,
) -> Option<ParsedSolution> {
    use tbe_kernels::yamlsubset::Node;
    let Node::Map(pairs) = node else { return None };
    let mut pid = String::new();
    let mut res = String::new();
    let mut date = String::new();
    let mut contrib = String::new();
    let mut decl = String::new();
    let mut github = String::new();
    let mut agent = String::new();
    let mut model = String::new();
    let mut forcing_decl = String::new();
    let mut pr_url = String::new();
    let mut notes = String::new();
    let mut waived = false;
    let mut points: Option<i64> = None;
    let mut side = String::new();
    let mut target = String::new();
    let mut negated = false;
    for (k, v) in pairs {
        let Node::Str(ks) = k else { return None };
        match ks.as_str() {
            "problem_id" => pid = node_to_trimmed_str(v)?,
            "resolution" => res = node_to_trimmed_str(v)?,
            "date" => date = node_to_trimmed_str(v)?,
            "contributor" => contrib = node_to_trimmed_str(v)?,
            "lean_declaration" => decl = node_to_trimmed_str(v)?,
            "github" => github = node_to_trimmed_str(v)?,
            "agent" => agent = node_to_trimmed_str(v)?,
            "model" => model = node_to_trimmed_str(v)?,
            "forcing_declaration" => forcing_decl = node_to_trimmed_str(v)?,
            "pr_url" => pr_url = node_to_trimmed_str(v)?,
            "notes" => notes = node_to_trimmed_str(v)?,
            "points_waived" => match v {
                Node::Bool(b) => waived = *b,
                _ => return None,
            },
            "points" => match v {
                Node::Null => points = None,
                Node::Int(i) if *i >= 0 => points = Some(*i),
                _ => return None,
            },
            "side" => side = node_to_trimmed_str(v)?,
            "equivalent_to" => target = node_to_trimmed_str(v)?,
            "negated" => match v {
                Node::Bool(b) => negated = *b,
                _ => return None,
            },
            "resolved" | "answer" | "lean_file" | "references" => {}
            _ => return None,
        }
    }
    if pid.is_empty() {
        pid = expected_pid.to_string();
    }
    if pid.is_empty() || pid != expected_pid || contrib.is_empty() || decl.is_empty() {
        return None;
    }
    if waived && points.is_some_and(|p| p != 0) {
        return None;
    }
    if side.is_empty() {
        side = match res.as_str() {
            "proved" => "proved",
            "disproved" => "disproved",
            "independent" => "independent",
            "literature_resolution" => "resolved",
            "equivalent" => "equivalent",
            _ => return None,
        }
        .to_string();
    }
    let allowed = match res.as_str() {
        "proved" => side == "proved",
        "disproved" => side == "disproved",
        "independent" => side == "independent",
        "consistent" => matches!(side.as_str(), "consistent" | "consistent_not"),
        "equivalent" => side == "equivalent",
        "literature_resolution" => matches!(
            side.as_str(),
            "proved" | "disproved" | "independent" | "resolved" | "consistent" | "consistent_not"
        ),
        _ => false,
    };
    if !allowed {
        return None;
    }
    if side == "equivalent" {
        if target.is_empty() || target == pid {
            return None;
        }
    } else if !target.is_empty() || negated {
        return None;
    }
    Some(ParsedSolution {
        problem_id: pid,
        resolution: res,
        date,
        contributor: contrib,
        lean_declaration: decl,
        github,
        agent,
        model,
        forcing_declaration: forcing_decl,
        pr_url,
        notes,
        points_waived: waived,
        points,
        side,
        equivalent_to: target,
        negated,
    })
}

fn extract_solution_file(
    node: &tbe_kernels::yamlsubset::Node,
    expected_pid: &str,
) -> Option<Vec<ParsedSolution>> {
    use tbe_kernels::yamlsubset::Node;
    let Node::Map(pairs) = node else { return None };
    let has_awards = pairs.iter().any(|(k, _)| matches!(k, Node::Str(s) if s == "awards"));
    if has_awards {
        let mut pid = String::new();
        let mut items: Option<&[Node]> = None;
        for (k, v) in pairs {
            let Node::Str(ks) = k else { return None };
            match ks.as_str() {
                "problem_id" => pid = node_to_trimmed_str(v)?,
                "awards" => match v {
                    Node::Seq(xs) if !xs.is_empty() => items = Some(xs),
                    _ => return None,
                },
                _ => return None,
            }
        }
        if pid != expected_pid {
            return None;
        }
        let items = items?;
        let mut out = Vec::with_capacity(items.len());
        for item in items {
            out.push(extract_solution_entry(item, expected_pid)?);
        }
        Some(out)
    } else {
        Some(vec![extract_solution_entry(node, expected_pid)?])
    }
}

/// Fast parallel loader for `open_problems.load_solutions`: parses and validates solution YAML
/// files directly in Rust without creating intermediate Python dicts.
/// Returns a list of `(name, mtime_ns, size, hash_bytes, closes, cached, records_tuples, fallback_obj, raw_text)`.
#[pyfunction]
#[pyo3(signature = (dir, known=None, record_cls=None, record_fields=None, fp_prefix=None))]
pub fn load_solutions_dir<'py>(
    py: Python<'py>,
    dir: &str,
    known: Option<Bound<'py, pyo3::types::PyDict>>,
    record_cls: Option<Bound<'py, PyAny>>,
    record_fields: Option<Vec<Bound<'py, pyo3::types::PyString>>>,
    fp_prefix: Option<&str>,
) -> PyResult<Py<PyAny>> {
    use pyo3::types::{PyBytes, PyString, PyTuple};
    let mut known_map = rustc_hash::FxHashMap::default();
    if let Some(d) = known {
        for (k, v) in d.iter() {
            let name: String = k.extract()?;
            let bytes: &[u8] = v.cast::<PyBytes>()?.as_bytes();
            if bytes.len() == 32 {
                let mut h = [0u8; 32];
                h.copy_from_slice(bytes);
                known_map.insert(name, h);
            }
        }
    }
    let dir_path = std::path::PathBuf::from(dir);
    let fp_prefix_owned = fp_prefix.map(str::to_owned);
    let (processed, dir_fp) = py
        .detach(|| {
            let res = tbe_kernels::yamlsubset::read_yaml_dir_mapped(&dir_path, &known_map, |n, stem| {
                extract_solution_file(n, stem)
            })?;
            let fp = if let Some(ref pfx) = fp_prefix_owned {
                let mut known_stats: rustc_hash::FxHashMap<&str, (u128, u64)> =
                    rustc_hash::FxHashMap::with_capacity_and_hasher(res.len(), Default::default());
                for (e, _) in &res {
                    known_stats.insert(e.name.as_str(), (e.mtime_ns.max(0) as u128, e.size));
                }
                tbe_kernels::leanscan::stat_fingerprint_dir_with_known(pfx, &dir_path, &known_stats).ok()
            } else {
                None
            };
            Ok::<_, String>((res, fp))
        })
        .map_err(PyValueError::new_err)?;

    let slots = match (&record_cls, &record_fields) {
        (Some(cls), Some(fields)) if fields.len() == 16 => crate::theory::Slots::of(cls, fields),
        _ => None,
    };

    let mut interned: rustc_hash::FxHashMap<String, Py<PyString>> = rustc_hash::FxHashMap::default();
    let mut keys = rustc_hash::FxHashMap::default();
    let mut vals = rustc_hash::FxHashMap::default();
    let empty_str = PyString::intern(py, "").unbind();
    let py_true = pyo3::types::PyBool::new(py, true).to_owned().into_any().unbind();
    let py_false = pyo3::types::PyBool::new(py, false).to_owned().into_any().unbind();
    let intern = |py: Python<'py>, map: &mut rustc_hash::FxHashMap<String, Py<PyString>>, s: &str| -> Py<PyString> {
        if s.is_empty() {
            return empty_str.clone_ref(py);
        }
        if let Some(existing) = map.get(s) {
            return existing.clone_ref(py);
        }
        let pystr = PyString::new(py, s).unbind();
        if map.len() < 4096 {
            map.insert(s.to_string(), pystr.clone_ref(py));
        }
        pystr
    };
    let str_or_empty = |py: Python<'py>, s: &str| -> Py<PyAny> {
        if s.is_empty() {
            empty_str.clone_ref(py).into_any()
        } else {
            PyString::new(py, s).into_any().unbind()
        }
    };

    let out_list_ptr = unsafe { pyo3::ffi::PyList_New(processed.len() as pyo3::ffi::Py_ssize_t) };
    if out_list_ptr.is_null() {
        return Err(PyErr::fetch(py));
    }
    let out_list: Bound<'py, pyo3::types::PyList> =
        unsafe { Bound::from_owned_ptr(py, out_list_ptr).cast_into_unchecked() };

    for (idx, (e, parsed)) in processed.iter().enumerate() {
        let hash_py = PyBytes::new(py, &e.hash).into_any().unbind();
        let (recs_py, fallback_py): (Py<PyAny>, Py<PyAny>) = if e.cached {
            (py.None(), py.None())
        } else if let Some(recs) = parsed {
            let rlist_ptr = unsafe { pyo3::ffi::PyTuple_New(recs.len() as pyo3::ffi::Py_ssize_t) };
            if rlist_ptr.is_null() {
                return Err(PyErr::fetch(py));
            }
            for (ri, r) in recs.iter().enumerate() {
                let pts_obj: Py<PyAny> = match r.points {
                    Some(v) => v.into_pyobject(py)?.into_any().unbind(),
                    None => py.None(),
                };
                let elems: [Py<PyAny>; 16] = [
                    PyString::new(py, &r.problem_id).into_any().unbind(),
                    intern(py, &mut interned, &r.resolution).into_any(),
                    intern(py, &mut interned, &r.date).into_any(),
                    intern(py, &mut interned, &r.contributor).into_any(),
                    str_or_empty(py, &r.lean_declaration),
                    intern(py, &mut interned, &r.github).into_any(),
                    intern(py, &mut interned, &r.agent).into_any(),
                    intern(py, &mut interned, &r.model).into_any(),
                    str_or_empty(py, &r.forcing_declaration),
                    str_or_empty(py, &r.pr_url),
                    str_or_empty(py, &r.notes),
                    if r.points_waived { py_true.clone_ref(py) } else { py_false.clone_ref(py) },
                    pts_obj,
                    intern(py, &mut interned, &r.side).into_any(),
                    str_or_empty(py, &r.equivalent_to),
                    if r.negated { py_true.clone_ref(py) } else { py_false.clone_ref(py) },
                ];
                let item_ptr = if let Some(ref s) = slots {
                    let bound_elems: [Bound<'py, PyAny>; 16] = elems.map(|e| e.into_bound(py));
                    match s.make(py, bound_elems.iter()) {
                        Ok(obj) => obj.unbind().into_ptr(),
                        Err(err) => {
                            unsafe { pyo3::ffi::Py_DECREF(rlist_ptr) };
                            return Err(err);
                        }
                    }
                } else {
                    let tptr = unsafe { pyo3::ffi::PyTuple_New(16) };
                    if tptr.is_null() {
                        unsafe { pyo3::ffi::Py_DECREF(rlist_ptr) };
                        return Err(PyErr::fetch(py));
                    }
                    unsafe {
                        for (ei, elem) in elems.into_iter().enumerate() {
                            pyo3::ffi::PyTuple_SET_ITEM(tptr, ei as pyo3::ffi::Py_ssize_t, elem.into_ptr());
                        }
                    }
                    tptr
                };
                unsafe {
                    pyo3::ffi::PyTuple_SET_ITEM(rlist_ptr, ri as pyo3::ffi::Py_ssize_t, item_ptr);
                }
            }
            let rlist_obj = unsafe { Bound::from_owned_ptr(py, rlist_ptr).unbind() };
            (rlist_obj, py.None())
        } else {
            let common_vals = common_yaml_vals(py);
            let fb = match &e.node {
                Some(n) => yaml_node_interned(py, n, &mut keys, &mut vals, common_vals, false)?.unbind(),
                None => py.None(),
            };
            (py.None(), fb)
        };
        let tptr = unsafe { pyo3::ffi::PyTuple_New(9) };
        if tptr.is_null() {
            return Err(PyErr::fetch(py));
        }
        let raw_py: Py<PyAny> = match e.raw_text.as_deref() {
            Some(s) => PyString::new(py, s).into_any().unbind(),
            None => py.None(),
        };
        let tup_elems: [Py<PyAny>; 9] = [
            PyString::new(py, &e.name).into_any().unbind(),
            e.mtime_ns.into_pyobject(py)?.into_any().unbind(),
            e.size.into_pyobject(py)?.into_any().unbind(),
            hash_py,
            if e.closes { py_true.clone_ref(py) } else { py_false.clone_ref(py) },
            if e.cached { py_true.clone_ref(py) } else { py_false.clone_ref(py) },
            recs_py,
            fallback_py,
            raw_py,
        ];
        unsafe {
            for (ti, elem) in tup_elems.into_iter().enumerate() {
                pyo3::ffi::PyTuple_SET_ITEM(tptr, ti as pyo3::ffi::Py_ssize_t, elem.into_ptr());
            }
            pyo3::ffi::PyList_SET_ITEM(out_list.as_ptr(), idx as pyo3::ffi::Py_ssize_t, tptr);
        }
    }
    if fp_prefix.is_some() {
        let fp_obj: Py<PyAny> = match dir_fp {
            Some(s) => PyString::new(py, &s).into_any().unbind(),
            None => py.None(),
        };
        Ok(PyTuple::new(py, [out_list.into_any().unbind(), fp_obj])?.into_any().unbind())
    } else {
        Ok(out_list.into_any().unbind())
    }
}

/// Convert a ``{prop: bool}`` mapping and ``{prop: var_idx}`` dict into signed SAT literals
/// ``[(offset + idx) if v else -(offset + idx) for p, v in vals.items() if p in var_map]``.
#[pyfunction]
pub fn arg_literals<'py>(
    py: Python<'py>,
    vals: Bound<'py, pyo3::types::PyDict>,
    var_map: Bound<'py, pyo3::types::PyDict>,
    offset: i64,
) -> PyResult<Bound<'py, pyo3::types::PyList>> {
    let vals_ptr = vals.as_ptr();
    let map_ptr = var_map.as_ptr();
    let mut lits: Vec<i64> = Vec::with_capacity(vals.len());
    unsafe {
        let mut pos: pyo3::ffi::Py_ssize_t = 0;
        let mut key: *mut pyo3::ffi::PyObject = std::ptr::null_mut();
        let mut val: *mut pyo3::ffi::PyObject = std::ptr::null_mut();
        while pyo3::ffi::PyDict_Next(vals_ptr, &mut pos, &mut key, &mut val) != 0 {
            let idx_obj = pyo3::ffi::PyDict_GetItemWithError(map_ptr, key);
            if idx_obj.is_null() {
                if !pyo3::ffi::PyErr_Occurred().is_null() {
                    return Err(PyErr::fetch(py));
                }
                continue;
            }
            let idx = pyo3::ffi::PyLong_AsLongLong(idx_obj);
            if idx == -1 && !pyo3::ffi::PyErr_Occurred().is_null() {
                return Err(PyErr::fetch(py));
            }
            let truth = pyo3::ffi::PyObject_IsTrue(val);
            if truth < 0 {
                return Err(PyErr::fetch(py));
            }
            let mag = offset + idx;
            lits.push(if truth != 0 { mag } else { -mag });
        }
        let lptr = pyo3::ffi::PyList_New(lits.len() as pyo3::ffi::Py_ssize_t);
        if lptr.is_null() {
            return Err(PyErr::fetch(py));
        }
        let list: Bound<'py, pyo3::types::PyList> =
            Bound::from_owned_ptr(py, lptr).cast_into_unchecked();
        for (i, &lit) in lits.iter().enumerate() {
            let obj = pyo3::ffi::PyLong_FromLongLong(lit);
            if obj.is_null() {
                return Err(PyErr::fetch(py));
            }
            pyo3::ffi::PyList_SET_ITEM(lptr, i as pyo3::ffi::Py_ssize_t, obj);
        }
        Ok(list)
    }
}

/// Shift every literal in `clauses` by `offset` for each copy `1..=copies`, returning the
/// original `clauses` followed by the shifted copies as a list of Python tuples.
#[pyfunction]
pub fn shift_clauses<'py>(
    py: Python<'py>,
    clauses: Vec<Vec<i32>>,
    offset: i32,
    copies: usize,
) -> PyResult<Bound<'py, pyo3::types::PyList>> {
    let total = clauses.len() * (1 + copies);
    let mut out: Vec<Bound<'py, PyTuple>> = Vec::with_capacity(total);
    for cl in &clauses {
        out.push(PyTuple::new(py, cl.iter().copied())?);
    }
    let mut buf: Vec<i32> = Vec::with_capacity(8);
    for c in 1..=copies {
        let off = offset * (c as i32);
        for cl in &clauses {
            buf.clear();
            buf.extend(cl.iter().map(|&l| if l > 0 { l + off } else { l - off }));
            out.push(PyTuple::new(py, buf.iter().copied())?);
        }
    }
    pyo3::types::PyList::new(py, out)
}

/// Fast fork-safe parallel directory copy (`site.build.write_data`, test fixtures).
#[pyfunction]
pub fn copy_tree(py: Python<'_>, src: &str, dst: &str) -> PyResult<()> {
    let s = std::path::PathBuf::from(src);
    let d = std::path::PathBuf::from(dst);
    py.detach(|| tbe_kernels::par::copy_tree(&s, &d))
        .map_err(PyValueError::new_err)
}

/// Fast fork-safe parallel batch file copy for `(src, dst)` pairs (creates parent directories).
#[pyfunction]
pub fn copy_files(py: Python<'_>, pairs: Vec<(String, String)>) -> PyResult<()> {
    py.detach(|| -> Result<(), String> {
        if pairs.is_empty() {
            return Ok(());
        }
        let mut parents: rustc_hash::FxHashSet<&std::path::Path> = rustc_hash::FxHashSet::default();
        for (_, dst) in &pairs {
            if let Some(p) = std::path::Path::new(dst).parent() {
                if parents.insert(p) {
                    std::fs::create_dir_all(p)
                        .map_err(|e| format!("create_dir_all({}): {e}", p.display()))?;
                }
            }
        }
        let threads = if pairs.len() < 16 {
            1
        } else {
            std::thread::available_parallelism()
                .map_or(1, |n| n.get())
                .min(4)
                .min(pairs.len())
        };
        if threads <= 1 {
            for (src, dst) in &pairs {
                std::fs::copy(src, dst)
                    .map_err(|e| format!("copy({src} -> {dst}): {e}"))?;
            }
            return Ok(());
        }
        let next = std::sync::atomic::AtomicUsize::new(0);
        let err: std::sync::Mutex<Option<String>> = std::sync::Mutex::new(None);
        std::thread::scope(|s| {
            for _ in 0..threads {
                s.spawn(|| loop {
                    if err.lock().unwrap().is_some() {
                        return;
                    }
                    let i = next.fetch_add(1, std::sync::atomic::Ordering::Relaxed);
                    if i >= pairs.len() {
                        return;
                    }
                    let (ref src, ref dst) = pairs[i];
                    if let Err(e) = std::fs::copy(src, dst) {
                        err.lock()
                            .unwrap()
                            .get_or_insert_with(|| format!("copy({src} -> {dst}): {e}"));
                        return;
                    }
                });
            }
        });
        if let Some(e) = err.into_inner().unwrap() {
            return Err(e);
        }
        Ok(())
    })
    .map_err(PyValueError::new_err)
}

/// Fast fork-safe parallel validation of `sources/*.items.jsonl` files for `tools/reference_index.py`.
///
/// `specs` is `[(sid, items_path, max_pages), ...]` in sorted file order.
/// Returns `(errors, quote_checks)` where `quote_checks` is `[(where, quote), ...]` for the rare
/// quotes that contain a potential sentence split so Python runs its exact `sentences(quote)` regex.
#[pyfunction]
pub fn check_reference_index_jsonl(
    py: Python<'_>,
    specs: Vec<(String, String, i64)>,
    item_kinds: Vec<String>,
    quote_words: usize,
    summary_words: usize,
) -> PyResult<(Vec<String>, Vec<(String, String)>)> {
    py.detach(move || {
        use rustc_hash::FxHashSet;
        let kinds: FxHashSet<String> = item_kinds.into_iter().collect();

        fn may_have_sentence_split(s: &str) -> bool {
            let trimmed = s.trim();
            if trimmed.is_empty() {
                return false;
            }
            let bytes = trimmed.as_bytes();
            for (i, &b) in bytes.iter().enumerate() {
                if matches!(b, b'.' | b'!' | b'?') {
                    let mut j = i + 1;
                    while j < bytes.len() && matches!(bytes[j], b'"' | b'\'' | b')' | b']') {
                        j += 1;
                    }
                    if j < bytes.len() && (bytes[j].is_ascii_whitespace() || bytes[j] >= 0x80) {
                        return true;
                    }
                }
            }
            false
        }

        fn valid_iid(sid: &str, iid: &str) -> bool {
            let Some(rest) = iid.strip_prefix(sid) else {
                return false;
            };
            let Some(rest) = rest.strip_prefix(':') else {
                return false;
            };
            let Some((a, b)) = rest.split_once(':') else {
                return false;
            };
            !a.is_empty()
                && !b.is_empty()
                && a.bytes().all(|c| c.is_ascii_digit())
                && b.bytes().all(|c| c.is_ascii_digit())
        }

        #[derive(Default)]
        struct FileOut {
            /// `(line_no, err_or_dup)`: `Ok(msg)` is a direct error; `Err((where, iid))` is an id registration
            events: Vec<(usize, Result<String, (String, String)>)>,
            quote_checks: Vec<(String, String)>,
        }

        let check_one = |(sid, path_str, pages): &(String, String, i64)| -> Result<FileOut, String> {
            let text = std::fs::read_to_string(path_str)
                .map_err(|e| format!("{path_str}: {e}"))?;
            let fname = std::path::Path::new(path_str)
                .file_name()
                .and_then(|s| s.to_str())
                .unwrap_or(path_str.as_str());
            let mut out = FileOut::default();
            for (idx0, line) in text.lines().enumerate() {
                let n = idx0 + 1;
                let where_s = format!("{fname}:{n}");
                let val: serde_json::Value = match serde_json::from_str(line) {
                    Ok(v) => v,
                    Err(_) => {
                        out.events.push((n, Ok(format!("{where_s}: invalid JSON"))));
                        continue;
                    }
                };
                let Some(obj) = val.as_object() else {
                    out.events.push((n, Ok(format!("{where_s}: invalid JSON"))));
                    continue;
                };
                let iid_str = match obj.get("id") {
                    Some(serde_json::Value::String(s)) => s.as_str(),
                    None => "",
                    Some(_) => {
                        out.events.push((n, Ok(format!("{where_s}: id must be {sid}:<pdf_page>:<n> and source_id {sid}"))));
                        ""
                    }
                };
                out.events.push((n, Err((where_s.clone(), iid_str.to_string()))));
                let src_ok = obj
                    .get("source_id")
                    .and_then(serde_json::Value::as_str)
                    .is_some_and(|s| s == sid.as_str());
                if !valid_iid(sid, iid_str) || !src_ok {
                    out.events.push((
                        n,
                        Ok(format!(
                            "{where_s}: id must be {sid}:<pdf_page>:<n> and source_id {sid}"
                        )),
                    ));
                }
                let kind_ok = obj
                    .get("kind")
                    .and_then(serde_json::Value::as_str)
                    .is_some_and(|k| kinds.contains(k));
                if !kind_ok {
                    let kind_repr = match obj.get("kind") {
                        None | Some(serde_json::Value::Null) => "None".to_string(),
                        Some(serde_json::Value::String(s)) => format!("'{s}'"),
                        Some(other) => other.to_string(),
                    };
                    out.events
                        .push((n, Ok(format!("{where_s}: invalid kind {kind_repr}"))));
                }
                let page_val = obj.get("pdf_page");
                let page_ok = match page_val {
                    Some(serde_json::Value::Number(num)) => {
                        num.as_i64().is_some_and(|p| p >= 1 && p <= *pages)
                    }
                    _ => false,
                };
                if !page_ok {
                    let page_repr = match page_val {
                        None | Some(serde_json::Value::Null) => "None".to_string(),
                        Some(serde_json::Value::String(s)) => format!("'{s}'"),
                        Some(serde_json::Value::Bool(b)) => {
                            if *b { "True" } else { "False" }.to_string()
                        }
                        Some(other) => other.to_string(),
                    };
                    out.events.push((
                        n,
                        Ok(format!("{where_s}: pdf_page {page_repr} outside 1-{pages}")),
                    ));
                }
                match obj.get("quote") {
                    None => {}
                    Some(serde_json::Value::String(q)) => {
                        if q.split_whitespace().count() > quote_words {
                            out.events.push((
                                n,
                                Ok(format!(
                                    "{where_s}: quote must be one sentence of at most {quote_words} words"
                                )),
                            ));
                        } else if may_have_sentence_split(q) {
                            out.quote_checks.push((where_s.clone(), q.clone()));
                        }
                    }
                    Some(_) => {
                        out.events.push((
                            n,
                            Ok(format!(
                                "{where_s}: quote must be one sentence of at most {quote_words} words"
                            )),
                        ));
                    }
                }
                let sum_ok = match obj.get("summary") {
                    Some(serde_json::Value::String(s)) => {
                        !s.trim().is_empty() && s.split_whitespace().count() <= summary_words
                    }
                    _ => false,
                };
                if !sum_ok {
                    out.events.push((
                        n,
                        Ok(format!(
                            "{where_s}: summary must be non-empty, at most {summary_words} words"
                        )),
                    ));
                }
            }
            Ok(out)
        };

        let n = specs.len();
        let threads = if n < 4 {
            1
        } else {
            std::thread::available_parallelism()
                .map_or(1, |k| k.get())
                .min(4)
                .min(n)
        };
        let per_file: Vec<FileOut> = if threads <= 1 {
            let mut v = Vec::with_capacity(n);
            for s in &specs {
                v.push(check_one(s)?);
            }
            v
        } else {
            let next = std::sync::atomic::AtomicUsize::new(0);
            let err: std::sync::Mutex<Option<String>> = std::sync::Mutex::new(None);
            let mut results: Vec<Option<FileOut>> = (0..n).map(|_| None).collect();
            let parts: Vec<Vec<(usize, FileOut)>> = std::thread::scope(|scope| {
                let handles: Vec<_> = (0..threads)
                    .map(|_| {
                        scope.spawn(|| {
                            let mut local = Vec::new();
                            loop {
                                if err.lock().unwrap().is_some() {
                                    return local;
                                }
                                let i = next.fetch_add(1, std::sync::atomic::Ordering::Relaxed);
                                if i >= n {
                                    return local;
                                }
                                match check_one(&specs[i]) {
                                    Ok(fo) => local.push((i, fo)),
                                    Err(e) => {
                                        err.lock().unwrap().get_or_insert(e);
                                        return local;
                                    }
                                }
                            }
                        })
                    })
                    .collect();
                handles
                    .into_iter()
                    .map(|h| h.join().expect("refindex jsonl worker does not panic"))
                    .collect()
            });
            if let Some(e) = err.into_inner().unwrap() {
                return Err(e);
            }
            for chunk in parts {
                for (i, fo) in chunk {
                    results[i] = Some(fo);
                }
            }
            results.into_iter().map(|o| o.unwrap()).collect()
        };

        let mut ids: FxHashSet<String> = FxHashSet::default();
        let mut errors: Vec<String> = Vec::new();
        let mut quote_checks: Vec<(String, String)> = Vec::new();
        for fo in per_file {
            for (_, ev) in fo.events {
                match ev {
                    Ok(msg) => errors.push(msg),
                    Err((where_s, iid)) => {
                        if !ids.insert(iid.clone()) {
                            errors.push(format!("{where_s}: duplicate id {iid}"));
                        }
                    }
                }
            }
            quote_checks.extend(fo.quote_checks);
        }
        Ok((errors, quote_checks))
    })
    .map_err(PyValueError::new_err)
}

/// Parallel extraction of `<ul class="facts-list">` links from built space HTML pages.
#[pyfunction]
pub fn site_facts_listed(py: Python<'_>, paths: Vec<String>) -> PyResult<Vec<Vec<String>>> {
    py.detach(|| tbe_kernels::readertext::facts_listed_of_files(&paths))
        .map_err(PyValueError::new_err)
}

/// Parallel extraction of reference-section items and proof-refs section counts from built HTML pages.
#[pyfunction]
#[pyo3(signature = (jobs, threads=0))]
pub fn site_references_inspect(
    py: Python<'_>,
    jobs: Vec<(String, Vec<String>)>,
    threads: usize,
) -> PyResult<Vec<(Option<Vec<String>>, Vec<Option<usize>>)>> {
    py.detach(|| tbe_kernels::readertext::references_of_files_with_threads(&jobs, threads))
        .map_err(PyValueError::new_err)
}

/// Parallel extraction of `<ul class="facts-list">` links for family members grouped by family HTML.
#[pyfunction]
pub fn site_family_facts_listed(
    py: Python<'_>,
    jobs: Vec<(String, Vec<String>)>,
) -> PyResult<Vec<Vec<Vec<String>>>> {
    py.detach(|| tbe_kernels::readertext::family_facts_listed_of_files(&jobs))
        .map_err(PyValueError::new_err)
}

/// Parallel reference/proof-refs inspection for family members grouped by family HTML.
#[pyfunction]
pub fn site_family_references_inspect(
    py: Python<'_>,
    jobs: Vec<(String, Vec<(String, Vec<String>)>)>,
) -> PyResult<Vec<Vec<(Option<Vec<String>>, Vec<Option<usize>>)>>> {
    py.detach(|| tbe_kernels::readertext::family_references_of_files(&jobs))
        .map_err(PyValueError::new_err)
}

/// Exact Rust equivalent of `finite_sums._compact(rows)`: reduces a ternary matrix
/// (`'0'`, `'1'`, `'?'`) while preserving every certified output.
#[pyfunction]
pub fn compact_ternary_rows(py: Python<'_>, rows: Vec<String>) -> Vec<String> {
    if rows.is_empty() {
        return Vec::new();
    }
    py.detach(|| {
        let width = rows[0].len();
        if width <= 128 {
            let mut grouped: rustc_hash::FxHashMap<u128, u128> =
                rustc_hash::FxHashMap::with_capacity_and_hasher(rows.len(), Default::default());
            for row in &rows {
                let mut sup = 0u128;
                let mut giv = 0u128;
                for &b in row.as_bytes() {
                    sup <<= 1;
                    giv <<= 1;
                    if b == b'1' {
                        sup |= 1;
                        giv |= 1;
                    } else if b == b'?' {
                        sup |= 1;
                    }
                }
                *grouped.entry(sup).or_insert(0) |= giv;
            }
            let mut items: Vec<(u32, u128, u128)> = grouped
                .into_iter()
                .map(|(sup, giv)| (sup.count_ones(), sup, giv))
                .collect();
            items.sort_unstable_by_key(|&(pc, _, _)| pc);
            let mut kept: Vec<(u128, u128)> = Vec::with_capacity(items.len());
            for (_, sup, mut giv) in items {
                for &(req, kgiv) in &kept {
                    if (req & sup) == req {
                        giv &= !kgiv;
                        if giv == 0 {
                            break;
                        }
                    }
                }
                if giv != 0 || sup == 0 {
                    kept.push((sup, giv));
                }
            }
            let mut out = Vec::with_capacity(kept.len());
            let mut buf = vec![b'0'; width];
            for (sup, giv) in kept {
                for (i, dst) in buf.iter_mut().enumerate() {
                    let shift = width - 1 - i;
                    let bit = 1u128 << shift;
                    *dst = if (giv & bit) != 0 {
                        b'1'
                    } else if (sup & bit) != 0 {
                        b'?'
                    } else {
                        b'0'
                    };
                }
                out.push(unsafe { String::from_utf8_unchecked(buf.clone()) });
            }
            return out;
        }
        // Arbitrary-width fallback (`width > 128`).
        let nwords = width.div_ceil(64);
        let mut grouped: rustc_hash::FxHashMap<Vec<u64>, Vec<u64>> =
            rustc_hash::FxHashMap::with_capacity_and_hasher(rows.len(), Default::default());
        for row in &rows {
            let mut sup = vec![0u64; nwords];
            let mut giv = vec![0u64; nwords];
            for (i, &b) in row.as_bytes().iter().enumerate() {
                let pos = width - 1 - i;
                let w = pos / 64;
                let bit = 1u64 << (pos % 64);
                if b == b'1' {
                    sup[w] |= bit;
                    giv[w] |= bit;
                } else if b == b'?' {
                    sup[w] |= bit;
                }
            }
            let entry = grouped.entry(sup).or_insert_with(|| vec![0u64; nwords]);
            for (dst, g) in entry.iter_mut().zip(giv) {
                *dst |= g;
            }
        }
        let mut items: Vec<(u32, Vec<u64>, Vec<u64>)> = grouped
            .into_iter()
            .map(|(sup, giv)| {
                let pc: u32 = sup.iter().map(|w| w.count_ones()).sum();
                (pc, sup, giv)
            })
            .collect();
        items.sort_unstable_by_key(|(pc, _, _)| *pc);
        let mut kept: Vec<(Vec<u64>, Vec<u64>)> = Vec::with_capacity(items.len());
        for (pc, sup, mut giv) in items {
            for (req, kgiv) in &kept {
                if req.iter().zip(&sup).all(|(&r, &s)| (r & s) == r) {
                    let mut any = false;
                    for (g, &kg) in giv.iter_mut().zip(kgiv) {
                        *g &= !kg;
                        any |= *g != 0;
                    }
                    if !any {
                        break;
                    }
                }
            }
            if pc == 0 || giv.iter().any(|&w| w != 0) {
                kept.push((sup, giv));
            }
        }
        let mut out = Vec::with_capacity(kept.len());
        let mut buf = vec![b'0'; width];
        for (sup, giv) in kept {
            for (i, dst) in buf.iter_mut().enumerate() {
                let pos = width - 1 - i;
                let w = pos / 64;
                let bit = 1u64 << (pos % 64);
                *dst = if (giv[w] & bit) != 0 {
                    b'1'
                } else if (sup[w] & bit) != 0 {
                    b'?'
                } else {
                    b'0'
                };
            }
            out.push(unsafe { String::from_utf8_unchecked(buf.clone()) });
        }
        out
    })
}

/// Proof-free Knuth-Bendix completion (`tools/finite_t0_group_certificates.py`).
#[pyfunction]
pub fn kb_complete(
    py: Python<'_>,
    gens: usize,
    rels: Vec<Vec<u32>>,
    max_rules: usize,
) -> PyResult<(Vec<(Vec<u32>, Vec<u32>)>, usize)> {
    py.detach(|| tbe_kernels::rewrite::kb_complete(gens, &rels, max_rules))
        .map_err(pyo3::exceptions::PyRuntimeError::new_err)
}

/// Exhaustive transitive permutation representations (`tools/finite_t0_rules_finite.py`).
#[pyfunction]
pub fn transitive_reps(
    py: Python<'_>,
    gens: usize,
    rels: Vec<Vec<u32>>,
    degrees: Vec<usize>,
    max_checks: usize,
) -> Vec<Vec<Vec<u8>>> {
    py.detach(|| tbe_kernels::cosets::transitive_reps(gens, &rels, &degrees, max_checks))
}

fn py_ints_to_words(
    py: Python<'_>,
    ints: &Bound<'_, pyo3::types::PyAny>,
    w: usize,
) -> PyResult<Vec<u64>> {
    use pyo3::types::PyBytes;
    let nbytes = w * 8;
    let mut out = Vec::new();
    for item in ints.try_iter()? {
        let obj = item?;
        let b_obj = obj.call_method1("to_bytes", (nbytes, "little"))?;
        let raw = b_obj.cast::<PyBytes>()?.as_bytes();
        for chunk in raw.chunks_exact(8) {
            out.push(u64::from_le_bytes(chunk.try_into().unwrap()));
        }
    }
    let _ = py;
    Ok(out)
}

fn words_to_py_int<'py>(py: Python<'py>, words: &[u64]) -> PyResult<Bound<'py, PyAny>> {
    use pyo3::types::PyBytes;
    let mut raw = Vec::with_capacity(words.len() * 8);
    for &x in words {
        raw.extend_from_slice(&x.to_le_bytes());
    }
    let int_type = py.get_type::<pyo3::types::PyInt>();
    int_type.call_method1("from_bytes", (PyBytes::new(py, &raw), "little"))
}

/// Fast bitset beat-point dismantling (`tools/gen_finite_t0_witnesses.py::dismantle`).
#[pyfunction]
pub fn poset_dismantle<'py>(
    py: Python<'py>,
    n: usize,
    downs: Bound<'py, PyAny>,
) -> PyResult<(Vec<(usize, usize)>, Bound<'py, PyAny>)> {
    let w = n.div_ceil(64);
    let flat = py_ints_to_words(py, &downs, w)?;
    if flat.len() != n * w {
        return Err(PyValueError::new_err("downs length does not match n"));
    }
    let (steps, rem) = py.detach(|| tbe_kernels::poset::dismantle(n, &flat));
    Ok((steps, words_to_py_int(py, &rem)?))
}

/// Fast bitset domain propagation (`tools/finite_t0_certificates.py::propagate`).
#[pyfunction]
#[allow(clippy::too_many_arguments)]
pub fn poset_propagate<'py>(
    py: Python<'py>,
    n: usize,
    downs: Bound<'py, PyAny>,
    ups: Bound<'py, PyAny>,
    domains: Bound<'py, PyAny>,
    strict: bool,
    fuel: usize,
    stop_on_empty: bool,
) -> PyResult<(Vec<Py<PyAny>>, usize, usize)> {
    let w = n.div_ceil(64);
    let d_flat = py_ints_to_words(py, &downs, w)?;
    let u_flat = py_ints_to_words(py, &ups, w)?;
    let dom_flat = py_ints_to_words(py, &domains, w)?;
    if d_flat.len() != n * w || u_flat.len() != n * w || dom_flat.len() != n * w {
        return Err(PyValueError::new_err("poset bitset lengths do not match n"));
    }
    let (res, sweeps, ops) = py.detach(|| {
        tbe_kernels::poset::propagate(n, &d_flat, &u_flat, &dom_flat, strict, fuel, stop_on_empty)
    });
    let mut out = Vec::with_capacity(n);
    for i in 0..n {
        out.push(words_to_py_int(py, &res[i * w..(i + 1) * w])?.unbind());
    }
    Ok((out, sweeps, ops))
}

/// Bounded poset automorphism group check (`tools/finite_poset_search.py::automorphism_group`).
#[pyfunction]
pub fn poset_aut_group<'py>(
    py: Python<'py>,
    n: usize,
    downs: Bound<'py, PyAny>,
    ups: Bound<'py, PyAny>,
    init_domains: Bound<'py, PyAny>,
    limit: usize,
) -> PyResult<Py<PyAny>> {
    use tbe_kernels::poset::AutGroupOutcome;
    let w = n.div_ceil(64);
    let d_flat = py_ints_to_words(py, &downs, w)?;
    let u_flat = py_ints_to_words(py, &ups, w)?;
    let dom_flat = py_ints_to_words(py, &init_domains, w)?;
    let outcome = py.detach(|| {
        tbe_kernels::poset::automorphism_group_bounded(n, &d_flat, &u_flat, &dom_flat, limit)
    });
    let obj = match outcome {
        AutGroupOutcome::Rigid => ("rigid", py.None(), py.None()).into_pyobject(py)?.into_any(),
        AutGroupOutcome::Abelian => ("abelian", py.None(), py.None()).into_pyobject(py)?.into_any(),
        AutGroupOutcome::LimitReached => ("limit", py.None(), py.None()).into_pyobject(py)?.into_any(),
        AutGroupOutcome::NonAbelian(g, p) => ("nonabelian", g, p).into_pyobject(py)?.into_any(),
    };
    Ok(obj.unbind())
}

/// First poset automorphism matching `init_domains` (`fixed_point_free=True`).
#[pyfunction]
pub fn poset_find_first_aut<'py>(
    py: Python<'py>,
    n: usize,
    downs: Bound<'py, PyAny>,
    ups: Bound<'py, PyAny>,
    init_domains: Bound<'py, PyAny>,
) -> PyResult<Option<Vec<usize>>> {
    let w = n.div_ceil(64);
    let d_flat = py_ints_to_words(py, &downs, w)?;
    let u_flat = py_ints_to_words(py, &ups, w)?;
    let dom_flat = py_ints_to_words(py, &init_domains, w)?;
    Ok(py.detach(|| tbe_kernels::poset::find_first_automorphism(n, &d_flat, &u_flat, &dom_flat)))
}

/// Euler characteristic of a finite poset's order complex (`tools/gen_finite_t0_witnesses.py::euler`).
#[pyfunction]
pub fn poset_euler<'py>(py: Python<'py>, n: usize, downs: Bound<'py, PyAny>) -> PyResult<i64> {
    let w = n.div_ceil(64);
    let d_flat = py_ints_to_words(py, &downs, w)?;
    if d_flat.len() != n * w {
        return Err(PyValueError::new_err("downs length does not match n"));
    }
    Ok(py.detach(|| tbe_kernels::poset::euler_characteristic(n, &d_flat)))
}

/// Unimodular Euclidean diagonalization over ℤ (`tools/finite_poset_search.py::boundary_rank_and_torsion`).
/// Returns `None` on `i128` overflow so caller falls back to arbitrary-precision Python ints.
#[pyfunction]
pub fn boundary_rank_and_torsion(
    py: Python<'_>,
    rows: Vec<Vec<i128>>,
    width: usize,
) -> PyResult<Option<(usize, bool)>> {
    let height = rows.len();
    let mut flat = Vec::with_capacity(height * width);
    for row in rows {
        if row.len() != width {
            return Err(PyValueError::new_err("matrix row width mismatch"));
        }
        flat.extend(row);
    }
    Ok(py.detach(|| tbe_kernels::poset::boundary_rank_and_torsion(flat, height, width)))
}

/// Sparse unit-pivot + Euclidean diagonal reduced homology of a simplicial complex (`u128` bitmasks).
#[pyfunction]
pub fn simplices_reduced_homology(
    py: Python<'_>,
    simplices: Vec<u128>,
) -> Option<Vec<(usize, Vec<i128>)>> {
    py.detach(|| tbe_kernels::poset::reduced_homology_simplices(&simplices))
}

/// Sparse reduced homology of the order complex of the subposet `mask` of `downs` (`n <= 128`).
#[pyfunction]
pub fn poset_reduced_homology(
    py: Python<'_>,
    downs: Vec<u128>,
    mask: u128,
) -> Option<Vec<(usize, Vec<i128>)>> {
    py.detach(|| tbe_kernels::poset::reduced_homology_poset(&downs, mask))
}

/// Sparse reduced homology of the order complex of an arbitrary-size poset given by strict-lower adjacency lists.
#[pyfunction]
pub fn poset_reduced_homology_adj(
    py: Python<'_>,
    strict_down: Vec<Vec<u32>>,
) -> Option<Vec<(usize, Vec<i128>)>> {
    py.detach(|| tbe_kernels::poset::reduced_homology_adj(&strict_down))
}

/// Choose a smallest eligible pair per word (`tools/gen_finite_t0_unions.py::candidates`).
#[pyfunction]
pub fn unions_candidates(
    py: Python<'_>,
    items: Vec<(u32, u32, i32)>,
    both_mask: u32,
    either_mask: u32,
) -> Vec<(u32, u32, u32, u32)> {
    py.detach(|| tbe_kernels::poset::unions_candidates(&items, both_mask, either_mask))
}

/// Stateful distinct-sum partner matcher (`tools/gen_finite_t0_catalogue.py::smaller_plan`).
#[pyclass(name = "DistinctSumIndex")]
pub struct PyDistinctSumIndex {
    inner: tbe_kernels::poset::DistinctSumIndex,
}

#[pymethods]
impl PyDistinctSumIndex {
    #[new]
    fn new(relevant: u32, retract_mask: u32, both_mask: u32, either_mask: u32, limit: u32) -> Self {
        Self {
            inner: tbe_kernels::poset::DistinctSumIndex::new(
                relevant,
                retract_mask,
                both_mask,
                either_mask,
                limit,
            ),
        }
    }

    fn update(&mut self, x: u32, n: u32, m: u32) -> Vec<(u32, u32, u32, u32, u32)> {
        self.inner.update(x, n, m)
    }

    fn note_cost(&mut self, w: u32, n: u32, m: u32) {
        self.inner.note_cost(w, n, m);
    }
}

/// Batch pair gains + compact closure (`tools/gen_finite_t0_compact.py::_plan`).
#[pyfunction]
pub fn unions_pair_gains_closed(
    py: Python<'_>,
    w_items: Vec<(u32, i32, i32)>,
    primary_items: Vec<(u32, i32, i32)>,
    both_mask: u32,
    either_mask: u32,
) -> Vec<Vec<u32>> {
    py.detach(|| {
        tbe_kernels::poset::unions_pair_gains_closed(&w_items, &primary_items, both_mask, either_mask)
    })
}

/// One round of weighted lazy greedy cover + reverse delete (`tools/gen_finite_t0_upper_bound_full.py::lazy_cover`).
#[pyfunction]
pub fn lazy_cover_round(
    py: Python<'_>,
    rows: Vec<u32>,
    candidates: Vec<Vec<(u8, bool)>>,
    costs: Vec<f64>,
    n_coords: usize,
) -> PyResult<Vec<usize>> {
    py.detach(|| tbe_kernels::poset::lazy_cover_round(&rows, &candidates, &costs, n_coords))
        .map_err(PyValueError::new_err)
}

/// Fast Rust rigidity check for a finite poset (`tools/finite_poset_constructions.py::is_rigid`).
#[pyfunction]
pub fn poset_is_rigid<'py>(
    py: Python<'py>,
    n: usize,
    downs: Bound<'py, PyAny>,
    ups: Bound<'py, PyAny>,
) -> PyResult<bool> {
    let w = n.div_ceil(64);
    let d_flat = py_ints_to_words(py, &downs, w)?;
    let u_flat = py_ints_to_words(py, &ups, w)?;
    if d_flat.len() != n * w || u_flat.len() != n * w {
        return Err(PyValueError::new_err("poset bitset lengths do not match n"));
    }
    Ok(py.detach(|| tbe_kernels::poset::poset_is_rigid(n, &d_flat, &u_flat)))
}

/// Fast Rust non-automorphism decoration flags for a finite poset (`tools/finite_poset_search.py::decoration_values`).
#[pyfunction]
pub fn poset_decoration_flags<'py>(
    py: Python<'py>,
    n: usize,
    downs: Bound<'py, PyAny>,
    ups: Bound<'py, PyAny>,
) -> PyResult<Vec<bool>> {
    let w = n.div_ceil(64);
    let d_flat = py_ints_to_words(py, &downs, w)?;
    let u_flat = py_ints_to_words(py, &ups, w)?;
    if d_flat.len() != n * w || u_flat.len() != n * w {
        return Err(PyValueError::new_err("poset bitset lengths do not match n"));
    }
    let f = py.detach(|| tbe_kernels::poset::poset_decoration_flags(n, &d_flat, &u_flat));
    Ok(f.to_vec())
}

/// Random transitive permutation representations (`tools/finite_t0_rules_finite.py::transitive_reps`).
#[pyfunction]
pub fn random_transitive_reps(
    py: Python<'_>,
    gens: usize,
    rels: Vec<Vec<u32>>,
    degrees: Vec<usize>,
    tries: usize,
    seed: u64,
) -> Vec<Vec<Vec<u8>>> {
    py.detach(|| tbe_kernels::cosets::random_transitive_reps(gens, &rels, &degrees, tries, seed))
}

/// Tietze elimination with derivation lemmas (`tools/finite_t0_pi1_certificates.py::simplify`).
#[pyfunction]
#[allow(clippy::type_complexity)]
pub fn simplify_presentation(
    py: Python<'_>,
    gens: usize,
    rels: Vec<Vec<u32>>,
) -> (
    Vec<Vec<u32>>,
    Vec<Vec<(Vec<u32>, usize, bool)>>,
    Vec<usize>,
    Vec<(usize, Vec<u32>)>,
    Vec<(usize, usize)>,
    Vec<Vec<u32>>,
) {
    let s = py.detach(|| tbe_kernels::rewrite::simplify_presentation(gens, &rels));
    (
        s.lemma_targets,
        s.lemma_factors,
        s.kept,
        s.full,
        s.full_lemma,
        s.final_rels,
    )
}

/// Certified finite-sum counter (`src/topology_by_example/finite_sums.py::count_matrices`).
/// Returns `None` for any matrix whose count overflows `u64` (caller falls back to exact CNF).
#[pyfunction]
pub fn count_finite_sums(
    py: Python<'_>,
    cases: Vec<(Vec<String>, usize)>,
    adaptive: bool,
) -> PyResult<Vec<Option<u64>>> {
    py.detach(|| {
        tbe_kernels::finitesums::count_matrices(&cases, adaptive, 0)
    })
    .map_err(PyValueError::new_err)
}

/// Projected certified finite-sum counter (`src/topology_by_example/finite_sums.py::count_cnf`).
/// Returns `None` if the count overflows `u64` (caller falls back to exact CNF).
#[pyfunction]
pub fn count_finite_sums_projected(
    py: Python<'_>,
    rows: Vec<String>,
    mandatory: usize,
    project: Vec<usize>,
) -> PyResult<Option<u64>> {
    py.detach(|| tbe_kernels::finitesums::count_matrix_projected(&rows, mandatory, &project))
        .map_err(PyValueError::new_err)
}

/// Close complete profiles under sums with fixed generators
/// (`src/topology_by_example/profile_dag.py::fast_global_closure`). The rules are the constant,
/// AND and OR masks and the `(bit, deps, values)` tables of `CompiledBitwiseSum`.
#[pyfunction]
pub fn sum_closure(
    py: Python<'_>,
    pool: Vec<u128>,
    frontier: Vec<u128>,
    generators: Vec<u128>,
    masks: (u128, u128, u128),
    tables: Vec<(u32, Vec<u32>, Vec<bool>)>,
    rounds: usize,
    cap: usize,
) -> PyResult<Vec<u128>> {
    use tbe_kernels::sumclosure::{sum_closure, SumRules, TableRule};
    let tables = tables.into_iter().map(|(bit, deps, values)| TableRule { bit, deps, values }).collect();
    let rules = SumRules { ones: masks.0, and: masks.1, or: masks.2, tables };
    py.detach(|| sum_closure(pool, frontier, &generators, &rules, rounds, cap)).map_err(PyValueError::new_err)
}

/// Exact two-phase rational simplex (`tools/finite_t0_rules_groups.py::lp_feasible`).
/// Returns `"overflow"` on `i128` overflow, `None` if infeasible, or `list[(num, den)]` if feasible.
#[pyfunction]
pub fn lp_feasible<'py>(
    py: Python<'py>,
    a_le: Vec<Vec<(i128, i128)>>,
    b_le: Vec<(i128, i128)>,
    a_ge: Vec<Vec<(i128, i128)>>,
    b_ge: Vec<(i128, i128)>,
    m: usize,
) -> PyResult<Py<PyAny>> {
    use tbe_kernels::lp::LpOutcome;
    let outcome = py.detach(|| tbe_kernels::lp::lp_feasible(&a_le, &b_le, &a_ge, &b_ge, m));
    match outcome {
        LpOutcome::Feasible(x) => Ok(x.into_pyobject(py)?.into_any().unbind()),
        LpOutcome::Infeasible => Ok(py.None()),
        LpOutcome::Overflow => Ok("overflow".into_pyobject(py)?.into_any().unbind()),
    }
}

/// Walk a Lean directory in Rust and extract header imports in parallel.
#[pyfunction]
#[pyo3(signature = (root, exclude_top=Vec::new(), exclude_any=Vec::new()))]
pub fn scan_lean_dir_imports(
    py: Python<'_>,
    root: String,
    exclude_top: Vec<String>,
    exclude_any: Vec<String>,
) -> PyResult<Vec<(String, Vec<String>)>> {
    py.detach(|| tbe_kernels::ci_shards::scan_lean_dir_imports(&root, &exclude_top, &exclude_any))
        .map_err(PyValueError::new_err)
}

/// Sieve `[0, 2^n_bits)` keeping all `x` such that `x & mask != value` for every `(mask, value)`.
#[pyfunction]
pub fn sieve_cube(py: Python<'_>, n_bits: u32, rules: Vec<(u32, u32)>) -> Vec<u32> {
    py.detach(|| tbe_kernels::poset::sieve_cube(n_bits, &rules))
}

/// Unary construction closure (`tools/gen_finite_t0_compact.py::closure`).
#[pyfunction]
pub fn compact_closure(
    py: Python<'_>,
    words: Vec<u32>,
    connected_only: bool,
    rigidify: bool,
) -> Vec<u32> {
    py.detach(|| tbe_kernels::poset::compact_closure(&words, connected_only, rigidify))
}

/// Parallel reference-index leak and telltale file scanner (`tools/reference_index.py::check_index`).
#[pyfunction]
pub fn scan_reference_index_files(
    py: Python<'_>,
    paths: Vec<String>,
    known_ids: Vec<String>,
    names: Vec<String>,
    check_telltales: Vec<bool>,
) -> PyResult<Vec<(usize, usize, Vec<String>)>> {
    py.detach(|| {
        tbe_kernels::refindex::scan_reference_index_files(&paths, &known_ids, &names, &check_telltales)
    })
    .map_err(PyValueError::new_err)
}

/// Bitset transitive closure + long-clause sat/wake masks (`frontier._CandidateEvaluator._compile`).
#[pyfunction]
pub fn compile_frontier_closure<'py>(
    py: Python<'py>,
    n_lits: usize,
    unit_lits: Vec<u32>,
    bin_edges: Vec<(u32, u32)>,
    long_starts: Vec<u32>,
    long_lits: Vec<u32>,
) -> PyResult<(
    usize,
    usize,
    Bound<'py, pyo3::types::PyBytes>,
    Bound<'py, pyo3::types::PyBytes>,
    Bound<'py, pyo3::types::PyBytes>,
    Bound<'py, pyo3::types::PyBytes>,
    Bound<'py, pyo3::types::PyBytes>,
    Bound<'py, pyo3::types::PyBytes>,
)> {
    let fc = py.detach(|| {
        tbe_kernels::unitprop::compile_frontier_closure(
            n_lits,
            &unit_lits,
            &bin_edges,
            &long_starts,
            &long_lits,
        )
    });
    Ok((
        fc.lit_bytes,
        fc.clause_bytes,
        pyo3::types::PyBytes::new(py, &fc.unit_closed),
        pyo3::types::PyBytes::new(py, &fc.unit_sat),
        pyo3::types::PyBytes::new(py, &fc.unit_wake),
        pyo3::types::PyBytes::new(py, &fc.bin_closure),
        pyo3::types::PyBytes::new(py, &fc.sat_closure),
        pyo3::types::PyBytes::new(py, &fc.wake_closure),
    ))
}

/// Compiled native bitset propagation program for `frontier._CandidateEvaluator`.
/// Pre-stored shared implication prefix for `FrontierProgram`, avoiding repeated Python-to-Rust
/// extraction of 20k+ shared edges across operator programs.
#[pyclass(name = "FrontierPrefix", module = "topology_by_example._query", frozen)]
pub struct PyFrontierPrefix {
    inner: tbe_kernels::unitprop::FrontierPrefix,
}

#[pymethods]
impl PyFrontierPrefix {
    #[new]
    fn new(
        unit_lits: Vec<u32>,
        bin_edges: Vec<(u32, u32)>,
        long_starts: Vec<u32>,
        long_lits: Vec<u32>,
    ) -> Self {
        Self {
            inner: tbe_kernels::unitprop::FrontierPrefix {
                unit_lits,
                bin_edges,
                long_starts,
                long_lits,
            },
        }
    }

    fn compile(
        &self,
        py: Python<'_>,
        n_lits: usize,
        extra_units: Vec<u32>,
        extra_bin_edges: Vec<(u32, u32)>,
        extra_long_starts: Vec<u32>,
        extra_long_lits: Vec<u32>,
    ) -> PyFrontierProgram {
        let prefix = &self.inner;
        let inner = py.detach(|| {
            tbe_kernels::unitprop::FrontierProgram::compile_with_prefix(
                n_lits,
                prefix,
                &extra_units,
                &extra_bin_edges,
                &extra_long_starts,
                &extra_long_lits,
            )
        });
        PyFrontierProgram {
            inner: std::sync::Arc::new(inner),
        }
    }

    /// Compile multiple programs sharing this prefix in parallel across threads.
    fn compile_batch(
        &self,
        py: Python<'_>,
        items: Vec<(usize, Vec<u32>, Vec<(u32, u32)>, Vec<u32>, Vec<u32>)>,
    ) -> Vec<PyFrontierProgram> {
        let prefix = &self.inner;
        let compiled = py.detach(|| {
            tbe_kernels::par::map_indexed(&items, 0, 1, |(n_lits, eu, eb, els, ell)| {
                std::sync::Arc::new(
                    tbe_kernels::unitprop::FrontierProgram::compile_with_prefix(
                        *n_lits, prefix, eu, eb, els, ell,
                    ),
                )
            })
        });
        compiled
            .into_iter()
            .map(|inner| PyFrontierProgram { inner })
            .collect()
    }
}

#[pyclass(name = "FrontierProgram", module = "topology_by_example._query", frozen)]
pub struct PyFrontierProgram {
    inner: std::sync::Arc<tbe_kernels::unitprop::FrontierProgram>,
}

#[pymethods]
impl PyFrontierProgram {
    #[new]
    fn new(
        py: Python<'_>,
        n_lits: usize,
        unit_lits: Vec<u32>,
        bin_edges: Vec<(u32, u32)>,
        long_starts: Vec<u32>,
        long_lits: Vec<u32>,
    ) -> Self {
        let inner = py.detach(|| {
            tbe_kernels::unitprop::FrontierProgram::compile(
                n_lits,
                &unit_lits,
                &bin_edges,
                &long_starts,
                &long_lits,
            )
        });
        Self {
            inner: std::sync::Arc::new(inner),
        }
    }

    /// Execute the program on argument little-endian byte masks; returns result bytes or None.
    fn apply<'py>(
        &self,
        py: Python<'py>,
        width: usize,
        args: Vec<Vec<u8>>,
    ) -> Option<Bound<'py, pyo3::types::PyBytes>> {
        let inner = &self.inner;
        let out = py.detach(|| {
            let refs: Vec<&[u8]> = args.iter().map(Vec::as_slice).collect();
            inner.apply(width, &refs)
        });
        out.map(|o| pyo3::types::PyBytes::new(py, &o))
    }

    #[getter]
    fn n_long(&self) -> usize {
        self.inner.n_long
    }

    /// Raw little-endian bytes of all long-clause bitsets (`n_long * lw * 8` bytes).
    fn long_clauses_bytes<'py>(&self, py: Python<'py>) -> Bound<'py, pyo3::types::PyBytes> {
        let mut out = Vec::with_capacity(self.inner.long_clauses.len() * 8);
        for &w in &self.inner.long_clauses {
            out.extend_from_slice(&w.to_le_bytes());
        }
        pyo3::types::PyBytes::new(py, &out)
    }

    /// Export raw little-endian closure byte buffers for `export_closure_data`.
    fn raw_buffers<'py>(
        &self,
        py: Python<'py>,
    ) -> (
        usize,
        usize,
        Bound<'py, pyo3::types::PyBytes>,
        Bound<'py, pyo3::types::PyBytes>,
        Bound<'py, pyo3::types::PyBytes>,
        Bound<'py, pyo3::types::PyBytes>,
        Bound<'py, pyo3::types::PyBytes>,
        Bound<'py, pyo3::types::PyBytes>,
    ) {
        let fc = self.inner.to_closure();
        (
            fc.lit_bytes,
            fc.clause_bytes,
            pyo3::types::PyBytes::new(py, &fc.unit_closed),
            pyo3::types::PyBytes::new(py, &fc.unit_sat),
            pyo3::types::PyBytes::new(py, &fc.unit_wake),
            pyo3::types::PyBytes::new(py, &fc.bin_closure),
            pyo3::types::PyBytes::new(py, &fc.sat_closure),
            pyo3::types::PyBytes::new(py, &fc.wake_closure),
        )
    }
}

/// Evaluate a batch of `(program_idx, arg_indices)` samples against `programs` and `arg_bytes`
/// in parallel across threads.
#[pyfunction]
pub fn eval_frontier_samples<'py>(
    py: Python<'py>,
    programs: Vec<PyRef<'_, PyFrontierProgram>>,
    arg_bytes: Vec<Vec<u8>>,
    width: usize,
    samples: Vec<(usize, Vec<usize>)>,
) -> Vec<Option<Bound<'py, pyo3::types::PyBytes>>> {
    let progs: Vec<std::sync::Arc<tbe_kernels::unitprop::FrontierProgram>> =
        programs.iter().map(|p| std::sync::Arc::clone(&p.inner)).collect();
    let results = py.detach(|| {
        tbe_kernels::par::map_indexed(&samples, 0, 8, |(prog_idx, arg_idxs)| {
            let mut refs: Vec<&[u8]> = Vec::with_capacity(arg_idxs.len());
            for &ai in arg_idxs {
                refs.push(arg_bytes[ai].as_slice());
            }
            progs[*prog_idx].apply(width, &refs)
        })
    });
    results
        .into_iter()
        .map(|opt| opt.map(|o| pyo3::types::PyBytes::new(py, &o)))
        .collect()
}

#[inline]
fn dimacs_to_lit(l: i32) -> tbe_query_core::sat::Lit {
    if l > 0 {
        tbe_query_core::sat::Lit::pos((l - 1) as usize)
    } else {
        tbe_query_core::sat::Lit::neg(((-l) - 1) as usize)
    }
}

#[inline]
fn lit_to_dimacs(lit: tbe_query_core::sat::Lit) -> i32 {
    let v = (lit.var() + 1) as i32;
    if lit.is_neg() { -v } else { v }
}

#[inline]
fn shift_dimacs(l: i32, offset: i32) -> i32 {
    if l > 0 {
        l + offset
    } else {
        l - offset
    }
}

/// Incremental pure-Rust CDCL SAT solver wrapping `tbe_query_core::sat::SatSolver` for
/// `profile_dag.py` (`verify_symbolic_reduction`, `_check_conditional_exclusions`).
fn read_dimacs_clauses(py: Python<'_>, obj: &Bound<'_, PyAny>) -> PyResult<Vec<Vec<i32>>> {
    use pyo3::ffi;
    let ptr = obj.as_ptr();
    unsafe {
        let is_list = ffi::PyList_CheckExact(ptr) != 0;
        let is_tuple = !is_list && ffi::PyTuple_CheckExact(ptr) != 0;
        if is_list || is_tuple {
            let n = if is_list {
                ffi::PyList_GET_SIZE(ptr)
            } else {
                ffi::PyTuple_GET_SIZE(ptr)
            };
            let mut out = Vec::with_capacity(n as usize);
            for i in 0..n {
                let item = if is_list {
                    ffi::PyList_GET_ITEM(ptr, i)
                } else {
                    ffi::PyTuple_GET_ITEM(ptr, i)
                };
                let c_list = ffi::PyList_CheckExact(item) != 0;
                let c_tuple = !c_list && ffi::PyTuple_CheckExact(item) != 0;
                if c_list || c_tuple {
                    let m = if c_list {
                        ffi::PyList_GET_SIZE(item)
                    } else {
                        ffi::PyTuple_GET_SIZE(item)
                    };
                    let mut cl = Vec::with_capacity(m as usize);
                    for j in 0..m {
                        let lit_obj = if c_list {
                            ffi::PyList_GET_ITEM(item, j)
                        } else {
                            ffi::PyTuple_GET_ITEM(item, j)
                        };
                        let val = ffi::PyLong_AsLong(lit_obj);
                        if val == -1 && !ffi::PyErr_Occurred().is_null() {
                            return Err(PyErr::fetch(py));
                        }
                        cl.push(i32::try_from(val).map_err(|_| {
                            pyo3::exceptions::PyOverflowError::new_err("literal out of range")
                        })?);
                    }
                    out.push(cl);
                } else {
                    let b = Bound::from_borrowed_ptr(py, item);
                    out.push(b.extract::<Vec<i32>>()?);
                }
            }
            return Ok(out);
        }
    }
    obj.extract::<Vec<Vec<i32>>>()
}

#[pyclass(name = "SatSolver", module = "topology_by_example._query", dict)]
pub struct PySatSolver {
    inner: tbe_query_core::sat::SatSolver,
    last_core: Option<Vec<i32>>,
    last_sat: bool,
}

#[pymethods]
impl PySatSolver {
    #[new]
    #[pyo3(signature = (clauses=None, shift=0, guard_lit=0))]
    fn new(
        py: Python<'_>,
        clauses: Option<&Bound<'_, PyAny>>,
        shift: i32,
        guard_lit: i32,
    ) -> PyResult<Self> {
        let mut inner = tbe_query_core::sat::SatSolver::new();
        if let Some(cls_obj) = clauses {
            let cls = read_dimacs_clauses(py, cls_obj)?;
            py.detach(|| {
                for cl in cls {
                    let mut v = Vec::with_capacity(cl.len() + usize::from(guard_lit != 0));
                    for l in cl {
                        v.push(dimacs_to_lit(shift_dimacs(l, shift)));
                    }
                    if guard_lit != 0 {
                        v.push(dimacs_to_lit(guard_lit));
                    }
                    inner.add_clause(v);
                }
            });
        }
        Ok(Self { inner, last_core: None, last_sat: false })
    }

    /// Clone this solver's clauses and learned state.
    fn clone_solver(&self) -> Self {
        Self {
            inner: self.inner.clone(),
            last_core: None,
            last_sat: false,
        }
    }

    #[pyo3(signature = (clauses, shift=0, guard_lit=0))]
    fn add_clauses(
        &mut self,
        py: Python<'_>,
        clauses: &Bound<'_, PyAny>,
        shift: i32,
        guard_lit: i32,
    ) -> PyResult<()> {
        let cls = read_dimacs_clauses(py, clauses)?;
        let inner = &mut self.inner;
        py.detach(|| {
            for cl in cls {
                let mut v = Vec::with_capacity(cl.len() + usize::from(guard_lit != 0));
                for l in cl {
                    v.push(dimacs_to_lit(shift_dimacs(l, shift)));
                }
                if guard_lit != 0 {
                    v.push(dimacs_to_lit(guard_lit));
                }
                inner.add_clause(v);
            }
        });
        Ok(())
    }

    /// Add `clauses` once for each variable offset in `shifts`, optionally guarded by `guard_lit`.
    #[pyo3(signature = (clauses, shifts, guard_lit=0))]
    fn add_shifted_copies(
        &mut self,
        py: Python<'_>,
        clauses: &Bound<'_, PyAny>,
        shifts: Vec<i32>,
        guard_lit: i32,
    ) -> PyResult<()> {
        let cls = read_dimacs_clauses(py, clauses)?;
        let inner = &mut self.inner;
        py.detach(|| {
            let guard = (guard_lit != 0).then(|| dimacs_to_lit(guard_lit));
            for shift in shifts {
                for cl in &cls {
                    let mut v = Vec::with_capacity(cl.len() + usize::from(guard.is_some()));
                    for &l in cl {
                        v.push(dimacs_to_lit(shift_dimacs(l, shift)));
                    }
                    if let Some(g) = guard {
                        v.push(g);
                    }
                    inner.add_clause(v);
                }
            }
        });
        Ok(())
    }

    /// Add one clause directly.
    fn add_clause(&mut self, clause: Vec<i32>) {
        let v: Vec<_> = clause.into_iter().map(dimacs_to_lit).collect();
        self.inner.add_clause(v);
    }

    /// PySAT-compatible alias for `add_clauses(clauses, 0, 0)`.
    fn append_formula(&mut self, py: Python<'_>, clauses: &Bound<'_, PyAny>) -> PyResult<()> {
        self.add_clauses(py, clauses, 0, 0)
    }

    /// PySAT-compatible unit propagation under DIMACS assumptions: returns `(ok, lits)`.
    #[pyo3(signature = (assumptions=vec![]))]
    fn propagate(&mut self, py: Python<'_>, assumptions: Vec<i32>) -> (bool, Vec<i32>) {
        let lits: Vec<_> = assumptions.into_iter().map(dimacs_to_lit).collect();
        let inner = &mut self.inner;
        py.detach(|| match inner.unit_propagate_above_root(&lits) {
            Ok(trail) => (
                true,
                trail
                    .into_iter()
                    .map(|(v, pos)| {
                        let d = (v + 1) as i32;
                        if pos { d } else { -d }
                    })
                    .collect(),
            ),
            Err(()) => (false, Vec::new()),
        })
    }

    /// Solve under DIMACS assumption literals; returns True if SAT, False if UNSAT.
    #[pyo3(signature = (assumptions=vec![]))]
    fn solve(&mut self, py: Python<'_>, assumptions: Vec<i32>) -> bool {
        let lits: Vec<_> = assumptions.into_iter().map(dimacs_to_lit).collect();
        let inner = &mut self.inner;
        let res = py.detach(|| inner.solve(&lits));
        match res {
            tbe_query_core::sat::SolveResult::Sat => {
                self.last_sat = true;
                self.last_core = None;
                true
            }
            tbe_query_core::sat::SolveResult::Unsat(core) => {
                self.last_sat = false;
                self.last_core = Some(core.into_iter().map(lit_to_dimacs).collect());
                false
            }
        }
    }

    /// Return the UNSAT assumption core from the last UNSAT `solve()` call (DIMACS literals).
    fn get_core(&self) -> Option<Vec<i32>> {
        self.last_core.clone()
    }

    /// Return the satisfying model from the last SAT `solve()` call as DIMACS literals `[1, -2, ...]`.
    fn get_model(&self) -> Option<Vec<i32>> {
        if !self.last_sat {
            return None;
        }
        let n = self.inner.num_vars();
        let mut out = Vec::with_capacity(n);
        for v in 0..n {
            let dimacs = (v + 1) as i32;
            let val = self.inner.model_value(v).unwrap_or(false);
            out.push(if val { dimacs } else { -dimacs });
        }
        Some(out)
    }

    /// Solve a batch of assumption lists sequentially on the same incremental solver.
    fn solve_batch(&mut self, py: Python<'_>, assumptions_list: Vec<Vec<i32>>) -> Vec<bool> {
        let inner = &mut self.inner;
        py.detach(|| {
            assumptions_list
                .into_iter()
                .map(|a| {
                    let lits: Vec<_> = a.into_iter().map(dimacs_to_lit).collect();
                    matches!(inner.solve(&lits), tbe_query_core::sat::SolveResult::Sat)
                })
                .collect()
        })
    }

    /// Compute the exact SAT backbone among `probe_vars` (1-based DIMACS variable ids) under
    /// `assumptions` (signed DIMACS literals). Returns `None` if UNSAT, else signed DIMACS
    /// literals for every forced variable in `probe_vars`.
    fn forced_literals(
        &mut self,
        py: Python<'_>,
        assumptions: Vec<i32>,
        probe_vars: Vec<i32>,
    ) -> Option<Vec<i32>> {
        let assumps: Vec<_> = assumptions.into_iter().map(dimacs_to_lit).collect();
        let vars: Vec<usize> = probe_vars.into_iter().map(|v| (v - 1) as usize).collect();
        let inner = &mut self.inner;
        py.detach(|| match inner.forced_literals(&assumps, &vars) {
            Ok(forced) => Some(
                forced
                    .into_iter()
                    .map(|(v, pos)| {
                        let d = (v + 1) as i32;
                        if pos { d } else { -d }
                    })
                    .collect(),
            ),
            Err(_) => None,
        })
    }

    /// Compute exact SAT backbones for a batch of assumption lists over the same `probe_vars`,
    /// running across up to 4 threads via scoped solver clones for larger batches.
    fn forced_literals_batch(
        &mut self,
        py: Python<'_>,
        assumptions_list: Vec<Vec<i32>>,
        probe_vars: Vec<i32>,
    ) -> Vec<Option<Vec<i32>>> {
        let vars: Vec<usize> = probe_vars.into_iter().map(|v| (v - 1) as usize).collect();
        let inner = &mut self.inner;
        py.detach(|| {
            let n = assumptions_list.len();
            let threads = if n < 4 {
                1
            } else {
                std::thread::available_parallelism()
                    .map_or(1, |k| k.get())
                    .min(4)
                    .min(n / 2)
                    .max(1)
            };
            if threads <= 1 {
                return assumptions_list
                    .into_iter()
                    .map(|a| {
                        let assumps: Vec<_> = a.into_iter().map(dimacs_to_lit).collect();
                        match inner.forced_literals(&assumps, &vars) {
                            Ok(forced) => Some(
                                forced
                                    .into_iter()
                                    .map(|(v, pos)| {
                                        let d = (v + 1) as i32;
                                        if pos { d } else { -d }
                                    })
                                    .collect(),
                            ),
                            Err(_) => None,
                        }
                    })
                    .collect();
            }
            let base: &tbe_query_core::sat::SatSolver = inner;
            let vars_ref = &vars;
            let list_ref = &assumptions_list;
            let next_idx = std::sync::atomic::AtomicUsize::new(0);
            let parts: Vec<Vec<(usize, Option<Vec<i32>>)>> = std::thread::scope(|s| {
                let next_ref = &next_idx;
                let handles: Vec<_> = (0..threads)
                    .map(|_| {
                        s.spawn(move || {
                            let mut local_solver = base.clone();
                            let mut local_out: Vec<(usize, Option<Vec<i32>>)> = Vec::new();
                            loop {
                                let i = next_ref.fetch_add(1, std::sync::atomic::Ordering::Relaxed);
                                if i >= n {
                                    break;
                                }
                                let assumps: Vec<_> = list_ref[i].iter().copied().map(dimacs_to_lit).collect();
                                let res = match local_solver.forced_literals(&assumps, vars_ref) {
                                    Ok(forced) => Some(
                                        forced
                                            .into_iter()
                                            .map(|(v, pos)| {
                                                let d = (v + 1) as i32;
                                                if pos { d } else { -d }
                                            })
                                            .collect(),
                                    ),
                                    Err(_) => None,
                                };
                                local_out.push((i, res));
                            }
                            local_out
                        })
                    })
                    .collect();
                handles
                    .into_iter()
                    .map(|h| h.join().expect("sat batch worker does not panic"))
                    .collect()
            });
            let mut out: Vec<Option<Vec<i32>>> = vec![None; n];
            for part in parts {
                for (i, res) in part {
                    out[i] = res;
                }
            }
            out
        })
    }

    /// Parallel batch evaluation of `finite_sums.sum_laws` for `(a, b, z)` variable triples
    /// under `guard` assumptions. Returns `Some(true)` (AND), `Some(false)` (OR), or `None` per triple.
    fn sum_laws_batch(
        &mut self,
        py: Python<'_>,
        guard: Vec<i32>,
        triples: Vec<(i32, i32, i32)>,
    ) -> Vec<Option<bool>> {
        let guard_lits: Vec<_> = guard.into_iter().map(dimacs_to_lit).collect();
        let inner = &mut self.inner;
        let eval_one = |solver: &mut tbe_query_core::sat::SatSolver,
                        g: &[tbe_query_core::sat::Lit],
                        a: i32,
                        b: i32,
                        z: i32|
         -> Option<bool> {
            let mut buf = Vec::with_capacity(g.len() + 3);
            let mut possible = |extra: &[i32]| -> bool {
                buf.clear();
                buf.extend_from_slice(g);
                for &x in extra {
                    buf.push(dimacs_to_lit(x));
                }
                matches!(solver.solve(&buf), tbe_query_core::sat::SolveResult::Sat)
            };
            if !(possible(&[z]) && possible(&[-z])) {
                return None;
            }
            for d in [1i32, -1i32] {
                if !possible(&[d * a, d * b, -d * z])
                    && !possible(&[-d * a, d * z])
                    && !possible(&[-d * b, d * z])
                {
                    return Some(d == 1);
                }
            }
            None
        };
        py.detach(|| {
            let n = triples.len();
            let threads = if n < 8 {
                1
            } else {
                std::thread::available_parallelism()
                    .map_or(1, |k| k.get())
                    .min(4)
                    .min(n / 4)
                    .max(1)
            };
            if threads <= 1 {
                return triples
                    .iter()
                    .map(|&(a, b, z)| eval_one(inner, &guard_lits, a, b, z))
                    .collect();
            }
            let base: &tbe_query_core::sat::SatSolver = inner;
            let g_ref = &guard_lits;
            let t_ref = &triples;
            let next_idx = std::sync::atomic::AtomicUsize::new(0);
            let parts: Vec<Vec<(usize, Option<bool>)>> = std::thread::scope(|s| {
                let next_ref = &next_idx;
                let handles: Vec<_> = (0..threads)
                    .map(|_| {
                        s.spawn(move || {
                            let mut local = base.clone();
                            let mut local_out: Vec<(usize, Option<bool>)> = Vec::new();
                            loop {
                                let i = next_ref.fetch_add(1, std::sync::atomic::Ordering::Relaxed);
                                if i >= n {
                                    break;
                                }
                                let (a, b, z) = t_ref[i];
                                local_out.push((i, eval_one(&mut local, g_ref, a, b, z)));
                            }
                            local_out
                        })
                    })
                    .collect();
                handles
                    .into_iter()
                    .map(|h| h.join().expect("sum_laws batch worker does not panic"))
                    .collect()
            });
            let mut out = vec![None; n];
            for part in parts {
                for (i, v) in part {
                    out[i] = v;
                }
            }
            out
        })
    }

    /// Enumerate all satisfying projected bitmasks over `target_vars` (at most 64 1-based DIMACS
    /// variable ids), up to optional `limit`. Returns `(profiles, truncated)`.
    #[pyo3(signature = (target_vars, limit=None))]
    fn enumerate_projected_u64(
        &mut self,
        py: Python<'_>,
        target_vars: Vec<i32>,
        limit: Option<usize>,
    ) -> PyResult<(Vec<u64>, bool)> {
        if target_vars.len() > 64 {
            return Err(pyo3::exceptions::PyValueError::new_err(
                "enumerate_projected_u64 supports at most 64 target variables",
            ));
        }
        let vars: Vec<usize> = target_vars.into_iter().map(|v| (v - 1) as usize).collect();
        let inner = &mut self.inner;
        Ok(py.detach(|| {
            let mut profiles: Vec<u64> = Vec::new();
            let mut truncated = false;
            let mut block: Vec<tbe_query_core::sat::Lit> = Vec::with_capacity(vars.len());
            loop {
                match inner.solve(&[]) {
                    tbe_query_core::sat::SolveResult::Unsat(_) => break,
                    tbe_query_core::sat::SolveResult::Sat => {
                        let mut bits: u64 = 0;
                        block.clear();
                        for (i, &v) in vars.iter().enumerate() {
                            if inner.model_value(v).unwrap_or(false) {
                                bits |= 1u64 << i;
                                block.push(tbe_query_core::sat::Lit::neg(v));
                            } else {
                                block.push(tbe_query_core::sat::Lit::pos(v));
                            }
                        }
                        profiles.push(bits);
                        inner.add_clause(block.clone());
                        if let Some(lim) = limit {
                            if profiles.len() >= lim {
                                if matches!(inner.solve(&[]), tbe_query_core::sat::SolveResult::Sat) {
                                    truncated = true;
                                }
                                break;
                            }
                        }
                    }
                }
            }
            (profiles, truncated)
        }))
    }

    /// Number of variables currently allocated in the solver (PySAT-compatible).
    fn nof_vars(&self) -> usize {
        self.inner.num_vars()
    }

    fn delete(&mut self) {}

    fn __enter__(slf: PyRef<'_, Self>) -> PyRef<'_, Self> {
        slf
    }

    #[pyo3(signature = (_exc_type=None, _exc_val=None, _exc_tb=None))]
    fn __exit__(
        &mut self,
        _exc_type: Option<Bound<'_, PyAny>>,
        _exc_val: Option<Bound<'_, PyAny>>,
        _exc_tb: Option<Bound<'_, PyAny>>,
    ) -> bool {
        false
    }
}

/// Color-refinement partition for a finite poset of arbitrary size (`tools/finite_poset_search.py::refinement`).
#[pyfunction]
pub fn poset_refinement<'py>(
    py: Python<'py>,
    order: Bound<'py, PyAny>,
    upper: Bound<'py, PyAny>,
) -> PyResult<Vec<Vec<usize>>> {
    let n = order.len()?;
    if n == 0 {
        return Ok(Vec::new());
    }
    let w = n.div_ceil(64);
    let downs = py_ints_to_words(py, &order, w)?;
    let ups = py_ints_to_words(py, &upper, w)?;
    if downs.len() != n * w || ups.len() != n * w {
        return Err(PyValueError::new_err("order/upper lengths do not match"));
    }
    Ok(py.detach(|| tbe_kernels::poset::poset_refinement_words(n, &downs, &ups)))
}

/// Upper-set bitmasks from lower-set bitmasks for arbitrary `n` (`tools/finite_poset_search.py::upper_sets`).
#[pyfunction]
pub fn poset_upper_sets<'py>(py: Python<'py>, order: Bound<'py, PyAny>) -> PyResult<Vec<Bound<'py, PyAny>>> {
    let n = order.len()?;
    if n == 0 {
        return Ok(Vec::new());
    }
    let w = n.div_ceil(64);
    let downs = py_ints_to_words(py, &order, w)?;
    if downs.len() != n * w {
        return Err(PyValueError::new_err("order length mismatch"));
    }
    let ups = py.detach(|| tbe_kernels::poset::poset_upper_sets_words(n, &downs));
    let mut out = Vec::with_capacity(n);
    for i in 0..n {
        out.push(words_to_py_int(py, &ups[i * w..(i + 1) * w])?);
    }
    Ok(out)
}

/// Canonical relabelling of a finite poset (`tools/finite_t0_reduce.py::canonical`).
#[pyfunction]
pub fn poset_canonical<'py>(
    py: Python<'py>,
    n: usize,
    downs: Bound<'py, PyAny>,
    budget: usize,
) -> PyResult<(Vec<usize>, Vec<(usize, usize)>, bool)> {
    if n == 0 {
        return Ok((Vec::new(), Vec::new(), true));
    }
    let w = n.div_ceil(64);
    let flat = py_ints_to_words(py, &downs, w)?;
    if flat.len() != n * w {
        return Err(PyValueError::new_err("downs length does not match n"));
    }
    Ok(py.detach(|| tbe_kernels::poset::poset_canonical(n, &flat, budget)))
}

/// Order complex -> exact elementary-collapse `simplicial_core` -> integral homology
/// `(betti, torsion_divisors)` -> `fundamental_presentation` `(n_generators, relators)` for
/// a subposet `points` of `downs` (arbitrary poset size `n`).
#[pyfunction]
pub fn poset_component_algebra<'py>(
    py: Python<'py>,
    n: usize,
    downs: Bound<'py, PyAny>,
    points: Bound<'py, PyAny>,
) -> PyResult<Option<(Vec<usize>, Vec<Vec<i128>>, usize, Vec<Vec<i32>>)>> {
    if n == 0 {
        return Ok(None);
    }
    let w = n.div_ceil(64);
    let flat = py_ints_to_words(py, &downs, w)?;
    if flat.len() != n * w {
        return Err(PyValueError::new_err("downs length does not match n"));
    }
    let pts_list = pyo3::types::PyList::new(py, [points])?;
    let pts_words = py_ints_to_words(py, pts_list.as_any(), w)?;
    Ok(py.detach(|| tbe_kernels::poset::poset_component_algebra(n, &flat, &pts_words)))
}

/// Parallel conditional exclusion checker for `profile_dag._check_conditional_exclusions`.
/// Returns sorted indices into `rows_bytes` that are UNSAT in at least one conditional context.
#[pyfunction]
pub fn check_conditional_exclusions(
    py: Python<'_>,
    zfc_clauses: Vec<Vec<i32>>,
    amb_units: Vec<Vec<i32>>,
    ctx_clauses_list: Vec<Vec<Vec<i32>>>,
    target_vars: Vec<i32>,
    rows_bytes: Vec<Vec<u8>>,
) -> Vec<usize> {
    py.detach(|| {
        let mut base = tbe_query_core::sat::SatSolver::new();
        for cl in &zfc_clauses {
            base.add_clause(cl.iter().map(|&l| dimacs_to_lit(l)).collect());
        }
        for cl in &amb_units {
            base.add_clause(cl.iter().map(|&l| dimacs_to_lit(l)).collect());
        }
        let n_rows = rows_bytes.len();
        let n_vars = target_vars.len();
        let row_assumps: Vec<Vec<tbe_query_core::sat::Lit>> = rows_bytes
            .iter()
            .map(|bytes| {
                (0..n_vars)
                    .map(|i| {
                        let bit = bytes.get(i / 8).copied().unwrap_or(0) >> (i % 8) & 1;
                        let v = target_vars[i];
                        dimacs_to_lit(if bit != 0 { v } else { -v })
                    })
                    .collect()
            })
            .collect();
        let per_ctx: Vec<Vec<usize>> = tbe_kernels::par::map_indexed(&ctx_clauses_list, 0, 1, |extra| {
            let mut solver = base.clone();
            for cl in extra {
                solver.add_clause(cl.iter().map(|&l| dimacs_to_lit(l)).collect());
            }
            let mut bad = Vec::new();
            for (idx, assumps) in row_assumps.iter().enumerate() {
                if !matches!(solver.solve(assumps), tbe_query_core::sat::SolveResult::Sat) {
                    bad.push(idx);
                }
            }
            bad
        });
        let mut mask = vec![false; n_rows];
        for bad in per_ctx {
            for idx in bad {
                mask[idx] = true;
            }
        }
        (0..n_rows).filter(|&i| mask[i]).collect()
    })
}

/// Fast batch builder for `Site.lean_decl_hrefs`: maps `(name, page_prefix, anchor)` triples
/// to `{name: page_prefix + fragment(anchor)}` using Rust `leanhl::fragment`.
#[pyfunction]
pub fn lean_decl_hrefs<'py>(
    py: Python<'py>,
    items: &Bound<'py, pyo3::types::PyList>,
) -> PyResult<Bound<'py, pyo3::types::PyDict>> {
    use pyo3::types::{PyDict, PyString, PyTuple};
    let out = PyDict::new(py);
    let mut buf = String::with_capacity(128);
    for item in items.iter() {
        let tup = item.cast::<PyTuple>()?;
        let name = tup.get_item(0)?;
        let p1 = tup.get_item(1)?;
        let p2 = tup.get_item(2)?;
        let page_prefix = p1.cast::<PyString>()?.to_str()?;
        let anchor = p2.cast::<PyString>()?.to_str()?;
        buf.clear();
        buf.push_str(page_prefix);
        let frag = tbe_kernels::leanhl::fragment(anchor);
        buf.push_str(&frag);
        out.set_item(name, PyString::new(py, &buf))?;
    }
    Ok(out)
}

/// Transposed `u64`-word bitset dominance index for `frontier.py::closure`.
///
/// Tracks a growing set of undominated bitsets of width `total_bits`, supporting O(popcount)
/// refinement checks (`admissible`) and subsumption retirement (`add`).
#[pyclass(name = "BitsetFrontier", module = "topology_by_example._query")]
pub struct PyBitsetFrontier {
    n_words: usize,
    /// Per bit `j < total_bits`, bitset of alive slot indices having bit `j` set.
    has_bit: Vec<Vec<u64>>,
    /// Per slot index, its list of set bit positions.
    slot_bits: Vec<Vec<u16>>,
    alive: Vec<u64>,
    alive_count: usize,
    all_seen: Vec<u64>,
}

impl PyBitsetFrontier {
    fn bytes_to_words(&self, bytes: &[u8], out: &mut Vec<u64>) {
        out.clear();
        out.resize(self.n_words, 0);
        for (i, chunk) in bytes.chunks(8).enumerate() {
            if i >= self.n_words {
                break;
            }
            let mut buf = [0u8; 8];
            buf[..chunk.len()].copy_from_slice(chunk);
            out[i] = u64::from_le_bytes(buf);
        }
    }
}

#[pymethods]
impl PyBitsetFrontier {
    #[new]
    fn new(total_bits: usize) -> Self {
        let n_words = total_bits.div_ceil(64).max(1);
        Self {
            n_words,
            has_bit: vec![Vec::new(); total_bits],
            slot_bits: Vec::new(),
            alive: Vec::new(),
            alive_count: 0,
            all_seen: vec![0u64; n_words],
        }
    }

    /// Return True if no alive slot refines `bits` (i.e. has every bit of `bits` set).
    fn admissible(&self, bits: &[u8]) -> bool {
        if self.alive_count == 0 {
            return true;
        }
        let mut words = Vec::with_capacity(self.n_words);
        self.bytes_to_words(bits, &mut words);
        let mut any_bit = false;
        for w in 0..self.n_words {
            if words[w] != 0 {
                any_bit = true;
                if (words[w] & !self.all_seen[w]) != 0 {
                    return true;
                }
            }
        }
        if !any_bit {
            return false;
        }
        let mut cand = self.alive.clone();
        let sw = cand.len();
        for (w, &word) in words.iter().enumerate() {
            let mut x = word;
            while x != 0 {
                let b = w * 64 + x.trailing_zeros() as usize;
                x &= x - 1;
                let hb = &self.has_bit[b];
                let mut nonempty = false;
                let lim = sw.min(hb.len());
                for i in 0..lim {
                    cand[i] &= hb[i];
                    nonempty |= cand[i] != 0;
                }
                for c in &mut cand[lim..sw] {
                    *c = 0;
                }
                if !nonempty {
                    return true;
                }
            }
        }
        false
    }

    /// Insert `bits`, retiring all alive slots whose bits are a subset of `bits`.
    /// Returns `(new_slot, retired_slots)`.
    fn add(&mut self, bits: &[u8]) -> (usize, Vec<usize>) {
        let mut words = Vec::with_capacity(self.n_words);
        self.bytes_to_words(bits, &mut words);
        let sw = self.alive.len();
        let mut retired = Vec::new();
        if self.alive_count > 0 {
            let mut sub = self.alive.clone();
            let mut nonempty = true;
            for w in 0..self.n_words {
                let mut rem = self.all_seen[w] & !words[w];
                while rem != 0 && nonempty {
                    let b = w * 64 + rem.trailing_zeros() as usize;
                    rem &= rem - 1;
                    let hb = &self.has_bit[b];
                    let lim = sw.min(hb.len());
                    nonempty = false;
                    for i in 0..lim {
                        sub[i] &= !hb[i];
                        nonempty |= sub[i] != 0;
                    }
                    for &c in &sub[lim..sw] {
                        nonempty |= c != 0;
                    }
                }
                if !nonempty {
                    break;
                }
            }
            if nonempty {
                for (wi, &word) in sub.iter().enumerate() {
                    let mut x = word;
                    while x != 0 {
                        let sbit_i = x.trailing_zeros() as usize;
                        x &= x - 1;
                        let slot = wi * 64 + sbit_i;
                        let mask = 1u64 << sbit_i;
                        self.alive[wi] &= !mask;
                        self.alive_count -= 1;
                        for &b in &self.slot_bits[slot] {
                            self.has_bit[b as usize][wi] &= !mask;
                        }
                        retired.push(slot);
                    }
                }
            }
        }
        let slot = self.slot_bits.len();
        let wi = slot / 64;
        let mask = 1u64 << (slot % 64);
        if self.alive.len() <= wi {
            self.alive.resize(wi + 1, 0);
        }
        self.alive[wi] |= mask;
        self.alive_count += 1;
        let mut set_bits = Vec::new();
        for (w, &word) in words.iter().enumerate() {
            self.all_seen[w] |= word;
            let mut x = word;
            while x != 0 {
                let b = w * 64 + x.trailing_zeros() as usize;
                x &= x - 1;
                let hb = &mut self.has_bit[b];
                if hb.len() <= wi {
                    hb.resize(wi + 1, 0);
                }
                hb[wi] |= mask;
                set_bits.push(b as u16);
            }
        }
        self.slot_bits.push(set_bits);
        (slot, retired)
    }
}

#[derive(serde::Deserialize)]
struct RawCatProblem {
    id: String,
    rank: i64,
    title: String,
    domain: String,
    #[serde(default)]
    domain_label: Option<String>,
    #[serde(default)]
    wave: Option<String>,
    #[serde(default)]
    provenance: Option<String>,
    #[serde(default)]
    logical_type: Option<String>,
    importance_score: i64,
    #[serde(default)]
    tier: Option<String>,
    #[serde(default)]
    statement_prose: Option<String>,
    #[serde(default)]
    standing_assumptions: Option<Vec<String>>,
    #[serde(default)]
    origin_authors: Option<Vec<String>>,
    #[serde(default)]
    source_id: Option<String>,
    #[serde(default)]
    locator: Option<String>,
    #[serde(default)]
    axioms_or_forcing_note: Option<String>,
    #[serde(default)]
    status_notes: Option<String>,
    lean_name: String,
    lean_module: String,
    lean_file: String,
    lean_line: i64,
    #[serde(default)]
    literature_search: Option<String>,
    #[serde(default)]
    follow_up_to: Option<String>,
    #[serde(default)]
    difficulty: Option<String>,
    #[serde(default)]
    difficulty_reason: Option<String>,
    #[serde(default)]
    bounty: Option<i64>,
    #[serde(default)]
    model_question: Option<String>,
}

#[derive(serde::Deserialize)]
struct RawCatalogueDoc {
    #[serde(default)]
    legacy_points: rustc_hash::FxHashMap<String, i64>,
    #[serde(default)]
    problems: Vec<RawCatProblem>,
    #[serde(default)]
    coverage_ledger: Option<serde_json::Value>,
    #[serde(default)]
    total_new_definitions: Option<i64>,
    #[serde(default)]
    total_modules: Option<i64>,
    #[serde(default)]
    generated: Option<String>,
}

/// Fast Rust parser for `notes/open-problems-survey/catalogue.json`.
/// Returns `None` on any unexpected/invalid structure so Python's reference validator produces
/// the exact error message.
#[pyfunction]
pub fn parse_catalogue_json_bytes<'py>(
    py: Python<'py>,
    content: &[u8],
) -> PyResult<Option<Py<PyAny>>> {
    use pyo3::types::{PyDict, PyList, PyString, PyTuple};

    let parsed: Option<(RawCatalogueDoc, String)> = py.detach(|| {
        let doc: RawCatalogueDoc = serde_json::from_slice(content).ok()?;
        for &n in doc.legacy_points.values() {
            if !(55..=99).contains(&n) {
                return None;
            }
        }
        let mut seen_ids = rustc_hash::FxHashSet::with_capacity_and_hasher(doc.problems.len(), Default::default());
        for p in &doc.problems {
            let pid = p.id.trim();
            if !seen_ids.insert(pid) {
                return None;
            }
            if let Some(mq) = p.model_question.as_deref() {
                let mqt = mq.trim();
                if !mqt.is_empty() && mqt != "consistent" && mqt != "consistent_not" {
                    return None;
                }
            }
            let level = p.difficulty.as_deref().unwrap_or("unknown");
            if !matches!(level, "D1" | "D2" | "D3" | "D4" | "D5" | "unknown") {
                return None;
            }
            let reason_s = p.difficulty_reason.as_deref().unwrap_or("").trim();
            let notes_s = p.status_notes.as_deref().unwrap_or("").trim();
            if level != "unknown" && reason_s.is_empty() && notes_s.is_empty() {
                return None;
            }
        }
        let ledger_json = match &doc.coverage_ledger {
            Some(v) if !v.is_null() => serde_json::to_string(v).ok()?,
            _ => "[]".to_string(),
        };
        Some((doc, ledger_json))
    });

    let Some((doc, ledger_json)) = parsed else {
        return Ok(None);
    };

    let legacy_dict = PyDict::new(py);
    for (k, v) in &doc.legacy_points {
        legacy_dict.set_item(k, *v)?;
    }

    let empty_str = PyString::intern(py, "").unbind();
    let empty_tup = PyTuple::empty(py).unbind();
    let mut interned: rustc_hash::FxHashMap<String, Py<PyString>> = rustc_hash::FxHashMap::default();
    let intern = |py: Python<'py>, map: &mut rustc_hash::FxHashMap<String, Py<PyString>>, s: &str| -> Py<PyString> {
        if s.is_empty() {
            return empty_str.clone_ref(py);
        }
        if let Some(hit) = map.get(s) {
            return hit.clone_ref(py);
        }
        let ps = PyString::new(py, s).unbind();
        if map.len() < 4096 {
            map.insert(s.to_owned(), ps.clone_ref(py));
        }
        ps
    };
    let str_or_empty = |py: Python<'py>, s: &str| -> Py<PyAny> {
        if s.is_empty() {
            empty_str.clone_ref(py).into_any()
        } else {
            PyString::new(py, s).into_any().unbind()
        }
    };
    let mut tuple_cache: rustc_hash::FxHashMap<Vec<String>, Py<PyTuple>> = rustc_hash::FxHashMap::default();
    let str_tuple = |py: Python<'py>,
                     tmap: &mut rustc_hash::FxHashMap<Vec<String>, Py<PyTuple>>,
                     imap: &mut rustc_hash::FxHashMap<String, Py<PyString>>,
                     opt: &Option<Vec<String>>|
     -> PyResult<Py<PyAny>> {
        let Some(xs) = opt else {
            return Ok(empty_tup.clone_ref(py).into_any());
        };
        if xs.is_empty() {
            return Ok(empty_tup.clone_ref(py).into_any());
        }
        if let Some(hit) = tmap.get(xs) {
            return Ok(hit.clone_ref(py).into_any());
        }
        let tptr = unsafe { pyo3::ffi::PyTuple_New(xs.len() as pyo3::ffi::Py_ssize_t) };
        if tptr.is_null() {
            return Err(PyErr::fetch(py));
        }
        for (i, s) in xs.iter().enumerate() {
            let elem = intern(py, imap, s).into_any();
            unsafe { pyo3::ffi::PyTuple_SET_ITEM(tptr, i as pyo3::ffi::Py_ssize_t, elem.into_ptr()) };
        }
        let tup: Py<PyTuple> = unsafe { Bound::from_owned_ptr(py, tptr).cast_into_unchecked().unbind() };
        if tmap.len() < 4096 {
            tmap.insert(xs.clone(), tup.clone_ref(py));
        }
        Ok(tup.into_any())
    };

    let n = doc.problems.len();
    let plist_ptr = unsafe { pyo3::ffi::PyList_New(n as pyo3::ffi::Py_ssize_t) };
    if plist_ptr.is_null() {
        return Err(PyErr::fetch(py));
    }
    let plist: Bound<'py, PyList> = unsafe { Bound::from_owned_ptr(py, plist_ptr).cast_into_unchecked() };

    for (idx, p) in doc.problems.iter().enumerate() {
        let pid = p.id.trim();
        let slug = pid.to_lowercase();
        let dom = p.domain.trim();
        let dom_label = match p.domain_label.as_deref().map(str::trim) {
            Some(s) if !s.is_empty() => s,
            _ => dom,
        };
        let wave = p.wave.as_deref().map(str::trim).unwrap_or("");
        let prov = match p.provenance.as_deref().map(str::trim) {
            Some(s) if !s.is_empty() => s,
            _ => "literature",
        };
        let ltype = match p.logical_type.as_deref().map(str::trim) {
            Some(s) if !s.is_empty() => s,
            _ => "Type A (ZFC)",
        };
        let tier = match p.tier.as_deref().map(str::trim) {
            Some(s) if !s.is_empty() => s,
            _ => "B",
        };
        let level = p.difficulty.as_deref().unwrap_or("unknown");
        let reason_s = p.difficulty_reason.as_deref().map(str::trim).unwrap_or("");
        let notes_s = p.status_notes.as_deref().map(str::trim).unwrap_or("");
        let mq = p.model_question.as_deref().map(str::trim).unwrap_or("");
        let sa = str_tuple(py, &mut tuple_cache, &mut interned, &p.standing_assumptions)?;
        let oa = str_tuple(py, &mut tuple_cache, &mut interned, &p.origin_authors)?;
        let bounty_py: Py<PyAny> = match p.bounty {
            Some(b) => b.into_pyobject(py)?.into_any().unbind(),
            None => py.None(),
        };

        let elems: [Py<PyAny>; 28] = [
            PyString::new(py, pid).into_any().unbind(),
            p.rank.into_pyobject(py)?.into_any().unbind(),
            PyString::new(py, &slug).into_any().unbind(),
            str_or_empty(py, p.title.trim()),
            intern(py, &mut interned, dom).into_any(),
            intern(py, &mut interned, dom_label).into_any(),
            intern(py, &mut interned, wave).into_any(),
            intern(py, &mut interned, prov).into_any(),
            intern(py, &mut interned, ltype).into_any(),
            p.importance_score.into_pyobject(py)?.into_any().unbind(),
            intern(py, &mut interned, tier).into_any(),
            str_or_empty(py, p.statement_prose.as_deref().map(str::trim).unwrap_or("")),
            sa,
            oa,
            intern(py, &mut interned, p.source_id.as_deref().map(str::trim).unwrap_or("")).into_any(),
            str_or_empty(py, p.locator.as_deref().map(str::trim).unwrap_or("")),
            str_or_empty(py, p.axioms_or_forcing_note.as_deref().map(str::trim).unwrap_or("")),
            str_or_empty(py, notes_s),
            str_or_empty(py, p.lean_name.trim()),
            intern(py, &mut interned, p.lean_module.trim()).into_any(),
            intern(py, &mut interned, p.lean_file.trim()).into_any(),
            p.lean_line.into_pyobject(py)?.into_any().unbind(),
            str_or_empty(py, p.literature_search.as_deref().map(str::trim).unwrap_or("")),
            str_or_empty(py, p.follow_up_to.as_deref().map(str::trim).unwrap_or("")),
            intern(py, &mut interned, level).into_any(),
            str_or_empty(py, reason_s),
            bounty_py,
            intern(py, &mut interned, mq).into_any(),
        ];
        let tptr = unsafe { pyo3::ffi::PyTuple_New(28) };
        if tptr.is_null() {
            return Err(PyErr::fetch(py));
        }
        unsafe {
            for (ei, elem) in elems.into_iter().enumerate() {
                pyo3::ffi::PyTuple_SET_ITEM(tptr, ei as pyo3::ffi::Py_ssize_t, elem.into_ptr());
            }
            pyo3::ffi::PyList_SET_ITEM(plist_ptr, idx as pyo3::ffi::Py_ssize_t, tptr);
        }
    }

    let out = (
        legacy_dict,
        ledger_json,
        doc.total_new_definitions.unwrap_or(0),
        doc.total_modules.unwrap_or(0),
        doc.generated.unwrap_or_default(),
        plist,
    )
        .into_pyobject(py)?
        .into_any()
        .unbind();
    Ok(Some(out))
}

fn parse_lean_def_bodies_text(src: &str) -> Vec<(String, String)> {
    let mut out = Vec::new();
    let lines: Vec<&str> = src.split('\n').collect();
    let n = lines.len();
    let mut i = 0usize;
    while i < n {
        let line = lines[i];
        if let Some(rest) = line.strip_prefix("def ") {
            let name_len = rest
                .char_indices()
                .take_while(|&(_, c)| c.is_alphanumeric() || c == '_')
                .last()
                .map_or(0, |(idx, c)| idx + c.len_utf8());
            if name_len > 0 {
                let after_name = &rest[name_len..];
                if let Some(first_body) = after_name.strip_prefix(" : Prop :=") {
                    let name = &rest[..name_len];
                    let mut body = String::with_capacity(first_body.len() + 64);
                    for tok in first_body.split_whitespace() {
                        if !body.is_empty() {
                            body.push(' ');
                        }
                        body.push_str(tok);
                    }
                    let mut j = i + 1;
                    while j < n {
                        let nl = lines[j];
                        if nl.chars().all(|c| c.is_whitespace()) {
                            break;
                        }
                        for tok in nl.split_whitespace() {
                            if !body.is_empty() {
                                body.push(' ');
                            }
                            body.push_str(tok);
                        }
                        j += 1;
                    }
                    out.push((name.to_owned(), body));
                    i = j;
                    continue;
                }
            }
        }
        i += 1;
    }
    out
}

/// Parallel extractor for `^def (\w+) : Prop := ...` compacted bodies across Lean files
/// (matching `reconstruction._parse_bodies`).
#[pyfunction]
pub fn parse_lean_def_bodies(
    py: Python<'_>,
    paths: Vec<String>,
) -> PyResult<Vec<Vec<(String, String)>>> {
    py.detach(|| {
        tbe_kernels::par::try_map_indexed(&paths, 0, 2, |p| -> Result<Vec<(String, String)>, String> {
            let text = std::fs::read_to_string(p).map_err(|e| format!("{p}: {e}"))?;
            Ok(parse_lean_def_bodies_text(&text))
        })
    })
    .map_err(pyo3::exceptions::PyOSError::new_err)
}

fn parse_frontier_lean_defs_text(src: &str) -> Vec<(String, String)> {
    let mut out = Vec::new();
    let lines: Vec<&str> = src.lines().collect();
    let n = lines.len();
    let mut i = 0usize;
    while i < n {
        let line = lines[i];
        if !line.starts_with("def ") {
            i += 1;
            continue;
        }
        let rest = line[3..].trim_start();
        let bytes = rest.as_bytes();
        if bytes.is_empty() || !(bytes[0].is_ascii_alphabetic() || bytes[0] == b'_') {
            i += 1;
            continue;
        }
        let mut name_end = 1usize;
        while name_end < bytes.len()
            && (bytes[name_end].is_ascii_alphanumeric() || bytes[name_end] == b'_' || bytes[name_end] == b'\'')
        {
            name_end += 1;
        }
        let name = &rest[..name_end];
        let after_name = rest[name_end..].trim_start();
        let Some(after_colon) = after_name.strip_prefix(':') else {
            i += 1;
            continue;
        };
        let after_colon = after_colon.trim_start();
        let Some(after_prop) = after_colon.strip_prefix("Prop") else {
            i += 1;
            continue;
        };
        if after_prop.as_bytes().first().is_some_and(|c| c.is_ascii_alphanumeric() || *c == b'_') {
            i += 1;
            continue;
        }
        let after_prop = after_prop.trim_start();
        let Some(first_body) = after_prop.strip_prefix(":=") else {
            i += 1;
            continue;
        };
        let mut body = String::from(first_body);
        let mut j = i + 1;
        while j < n {
            let s = lines[j];
            if s.starts_with("/--")
                || s.starts_with("/-!")
                || s.starts_with("def ")
                || s.starts_with("end ")
                || s.starts_with("theorem ")
                || s.starts_with("abbrev ")
            {
                break;
            }
            body.push('\n');
            body.push_str(s);
            j += 1;
        }
        out.push((name.to_owned(), body.trim().to_owned()));
        i = j;
    }
    out
}

/// Parallel extractor matching `expand_open_problems._parse_frontier_lean_defs`.
#[pyfunction]
pub fn parse_frontier_lean_defs(
    py: Python<'_>,
    paths: Vec<String>,
) -> PyResult<Vec<Vec<(String, String)>>> {
    py.detach(|| {
        tbe_kernels::par::try_map_indexed(&paths, 0, 2, |p| -> Result<Vec<(String, String)>, String> {
            let text = std::fs::read_to_string(p).map_err(|e| format!("{p}: {e}"))?;
            Ok(parse_frontier_lean_defs_text(&text))
        })
    })
    .map_err(pyo3::exceptions::PyOSError::new_err)
}

/// Parallel extractor for `query_kb._catalogue_bodies`: given `repo_root` and a list of
/// `(rel_path, [(qid, lean_line), ...])`, reads each file in parallel and returns `(qid, body)`
/// pairs matching Python's `:=` slice and whitespace compaction.
#[pyfunction]
pub fn extract_catalogue_bodies(
    py: Python<'_>,
    repo_root: String,
    file_jobs: Vec<(String, Vec<(String, usize)>)>,
) -> PyResult<Vec<(String, String)>> {
    let root = std::path::PathBuf::from(repo_root);
    py.detach(|| tbe_kernels::catshape::extract_catalogue_bodies_par(&root, &file_jobs))
        .map_err(PyValueError::new_err)
}

/// Fast Rust builder for `open_problems._build_catalogue_fast`: constructs all `OpenProblemEntry`
/// slot instances directly via `Slots::make_borrowed`, populates presized `problems`, `by_id`,
/// `index_by_id`, `by_slug`, `by_domain`, and `domain_labels`, and collects `half_entries` and
/// `follow_up_entries` in a single pass. Returns `None` if slot introspection fails so Python can
/// fall back cleanly.
#[pyfunction]
#[allow(clippy::too_many_arguments)]
pub fn build_catalogue_entries<'py>(
    py: Python<'py>,
    entry_cls: Bound<'py, PyAny>,
    entry_fields: Vec<Bound<'py, pyo3::types::PyString>>,
    raw_tuples: Bound<'py, pyo3::types::PyList>,
    own_state: Bound<'py, pyo3::types::PyDict>,
    awards_by_id: Bound<'py, pyo3::types::PyDict>,
    legacy: Bound<'py, pyo3::types::PyDict>,
    merged_info: Bound<'py, pyo3::types::PyDict>,
) -> PyResult<Option<Py<PyAny>>> {
    use pyo3::ffi;
    use pyo3::types::{PyBool, PyDict, PyList, PyString, PyTuple};

    if entry_fields.len() != 36 {
        return Ok(None);
    }
    let Some(slots) = crate::theory::Slots::of(&entry_cls, &entry_fields) else {
        return Ok(None);
    };

    let n = raw_tuples.len();
    let problems_ptr = unsafe { ffi::PyTuple_New(n as ffi::Py_ssize_t) };
    if problems_ptr.is_null() {
        return Err(PyErr::fetch(py));
    }
    let problems: Bound<'py, PyTuple> =
        unsafe { Bound::from_owned_ptr(py, problems_ptr).cast_into_unchecked() };
    let by_id = PyDict::new(py);
    let index_by_id = PyDict::new(py);
    let by_slug = PyDict::new(py);
    let domain_labels = PyDict::new(py);
    let domain_lists = PyDict::new(py);
    let half_entries = PyList::empty(py);
    let follow_up_entries = PyList::empty(py);

    let py_open = PyString::intern(py, "open");
    let py_empty = PyString::intern(py, "");
    let py_empty_tup = PyTuple::empty(py);
    let py_false = PyBool::new(py, false);
    let py_none = py.None();

    let raw_list_ptr = raw_tuples.as_ptr();
    let own_state_ptr = own_state.as_ptr();
    let awards_ptr = awards_by_id.as_ptr();
    let legacy_ptr = legacy.as_ptr();
    let merged_ptr = merged_info.as_ptr();
    let by_id_ptr = by_id.as_ptr();
    let idx_by_id_ptr = index_by_id.as_ptr();
    let by_slug_ptr = by_slug.as_ptr();
    let dom_labels_ptr = domain_labels.as_ptr();
    let dom_lists_ptr = domain_lists.as_ptr();
    let half_ptr = half_entries.as_ptr();
    let fu_ptr = follow_up_entries.as_ptr();

    for i in 0..n {
        unsafe {
            let raw_item = ffi::PyList_GET_ITEM(raw_list_ptr, i as ffi::Py_ssize_t);
            if ffi::PyTuple_Check(raw_item) == 0 || ffi::PyTuple_GET_SIZE(raw_item) != 28 {
                return Ok(None);
            }
            let pid = ffi::PyTuple_GET_ITEM(raw_item, 0);
            let slug = ffi::PyTuple_GET_ITEM(raw_item, 2);
            let dom = ffi::PyTuple_GET_ITEM(raw_item, 4);
            let dom_label = ffi::PyTuple_GET_ITEM(raw_item, 5);
            let lit = ffi::PyTuple_GET_ITEM(raw_item, 22);
            let fu = ffi::PyTuple_GET_ITEM(raw_item, 23);

            if ffi::PyDict_SetItem(dom_labels_ptr, dom, dom_label) < 0 {
                return Err(PyErr::fetch(py));
            }

            let state_raw = ffi::PyDict_GetItemWithError(own_state_ptr, pid);
            let state_p = if !state_raw.is_null() {
                state_raw
            } else {
                if !ffi::PyErr_Occurred().is_null() {
                    return Err(PyErr::fetch(py));
                }
                py_open.as_ptr()
            };

            let aw_raw = ffi::PyDict_GetItemWithError(awards_ptr, pid);
            let owned_aw: Option<Bound<'py, PyAny>>;
            let aw_p = if !aw_raw.is_null() {
                if ffi::PyTuple_Check(aw_raw) != 0 {
                    owned_aw = None;
                    aw_raw
                } else if ffi::PyList_Check(aw_raw) != 0 {
                    let tp = ffi::PyList_AsTuple(aw_raw);
                    if tp.is_null() {
                        return Err(PyErr::fetch(py));
                    }
                    let b = Bound::from_owned_ptr(py, tp);
                    let p = b.as_ptr();
                    owned_aw = Some(b);
                    p
                } else {
                    let tp = ffi::PySequence_Tuple(aw_raw);
                    if tp.is_null() {
                        return Err(PyErr::fetch(py));
                    }
                    let b = Bound::from_owned_ptr(py, tp);
                    let p = b.as_ptr();
                    owned_aw = Some(b);
                    p
                }
            } else {
                if !ffi::PyErr_Occurred().is_null() {
                    return Err(PyErr::fetch(py));
                }
                owned_aw = None;
                py_empty_tup.as_ptr()
            };

            let leg_raw = ffi::PyDict_GetItemWithError(legacy_ptr, pid);
            let leg_p = if !leg_raw.is_null() {
                leg_raw
            } else {
                if !ffi::PyErr_Occurred().is_null() {
                    return Err(PyErr::fetch(py));
                }
                py_none.as_ptr()
            };

            let m_raw = ffi::PyDict_GetItemWithError(merged_ptr, pid);
            let (m_into, m_surv, m_neg, m_sstate, m_ssides) = if !m_raw.is_null() {
                if ffi::PyTuple_Check(m_raw) == 0 || ffi::PyTuple_GET_SIZE(m_raw) != 5 {
                    return Ok(None);
                }
                (
                    ffi::PyTuple_GET_ITEM(m_raw, 0),
                    ffi::PyTuple_GET_ITEM(m_raw, 1),
                    ffi::PyTuple_GET_ITEM(m_raw, 2),
                    ffi::PyTuple_GET_ITEM(m_raw, 3),
                    ffi::PyTuple_GET_ITEM(m_raw, 4),
                )
            } else {
                if !ffi::PyErr_Occurred().is_null() {
                    return Err(PyErr::fetch(py));
                }
                (
                    py_empty.as_ptr(),
                    py_empty.as_ptr(),
                    py_false.as_ptr(),
                    py_empty.as_ptr(),
                    py_empty_tup.as_ptr(),
                )
            };

            let ptrs: [*mut ffi::PyObject; 36] = [
                pid,
                ffi::PyTuple_GET_ITEM(raw_item, 1),
                slug,
                ffi::PyTuple_GET_ITEM(raw_item, 3),
                dom,
                dom_label,
                ffi::PyTuple_GET_ITEM(raw_item, 6),
                ffi::PyTuple_GET_ITEM(raw_item, 7),
                ffi::PyTuple_GET_ITEM(raw_item, 8),
                ffi::PyTuple_GET_ITEM(raw_item, 9),
                ffi::PyTuple_GET_ITEM(raw_item, 10),
                ffi::PyTuple_GET_ITEM(raw_item, 11),
                ffi::PyTuple_GET_ITEM(raw_item, 12),
                ffi::PyTuple_GET_ITEM(raw_item, 13),
                ffi::PyTuple_GET_ITEM(raw_item, 14),
                ffi::PyTuple_GET_ITEM(raw_item, 15),
                ffi::PyTuple_GET_ITEM(raw_item, 16),
                ffi::PyTuple_GET_ITEM(raw_item, 17),
                ffi::PyTuple_GET_ITEM(raw_item, 18),
                ffi::PyTuple_GET_ITEM(raw_item, 19),
                ffi::PyTuple_GET_ITEM(raw_item, 20),
                ffi::PyTuple_GET_ITEM(raw_item, 21),
                fu,
                lit,
                aw_p,
                ffi::PyTuple_GET_ITEM(raw_item, 24),
                ffi::PyTuple_GET_ITEM(raw_item, 25),
                ffi::PyTuple_GET_ITEM(raw_item, 26),
                leg_p,
                state_p,
                ffi::PyTuple_GET_ITEM(raw_item, 27),
                m_into,
                m_surv,
                m_neg,
                m_sstate,
                m_ssides,
            ];

            let entry = slots.make_borrowed(py, &ptrs)?;
            drop(owned_aw);
            let entry_ptr = entry.as_ptr();

            if ffi::PyDict_SetItem(by_id_ptr, pid, entry_ptr) < 0 {
                return Err(PyErr::fetch(py));
            }
            let py_idx = ffi::PyLong_FromSsize_t(i as ffi::Py_ssize_t);
            if py_idx.is_null() {
                return Err(PyErr::fetch(py));
            }
            let rc_idx = ffi::PyDict_SetItem(idx_by_id_ptr, pid, py_idx);
            ffi::Py_DECREF(py_idx);
            if rc_idx < 0 {
                return Err(PyErr::fetch(py));
            }
            if ffi::PyDict_SetItem(by_slug_ptr, slug, entry_ptr) < 0 {
                return Err(PyErr::fetch(py));
            }

            let bkt = ffi::PyDict_GetItemWithError(dom_lists_ptr, dom);
            if !bkt.is_null() {
                if ffi::PyList_Append(bkt, entry_ptr) < 0 {
                    return Err(PyErr::fetch(py));
                }
            } else {
                if !ffi::PyErr_Occurred().is_null() {
                    return Err(PyErr::fetch(py));
                }
                let nl = ffi::PyList_New(1);
                if nl.is_null() {
                    return Err(PyErr::fetch(py));
                }
                ffi::Py_INCREF(entry_ptr);
                ffi::PyList_SET_ITEM(nl, 0, entry_ptr);
                let rc = ffi::PyDict_SetItem(dom_lists_ptr, dom, nl);
                ffi::Py_DECREF(nl);
                if rc < 0 {
                    return Err(PyErr::fetch(py));
                }
            }

            if ffi::PyUnicode_Check(state_p) != 0
                && ffi::PyUnicode_CompareWithASCIIString(state_p, c"half".as_ptr()) == 0
                && ffi::PyList_Append(half_ptr, entry_ptr) < 0
            {
                return Err(PyErr::fetch(py));
            }
            if ffi::PyObject_IsTrue(fu) > 0 && ffi::PyList_Append(fu_ptr, entry_ptr) < 0 {
                return Err(PyErr::fetch(py));
            }

            // Steal `entry` ownership into `problems` tuple.
            ffi::PyTuple_SET_ITEM(problems_ptr, i as ffi::Py_ssize_t, entry.into_ptr());
        }
    }

    let by_domain = PyDict::new(py);
    for (dom, lst) in domain_lists.iter() {
        let tup_ptr = unsafe { pyo3::ffi::PyList_AsTuple(lst.as_ptr()) };
        if tup_ptr.is_null() {
            return Err(PyErr::fetch(py));
        }
        let tup = unsafe { Bound::from_owned_ptr(py, tup_ptr) };
        by_domain.set_item(dom, tup)?;
    }

    let out = (
        problems,
        by_id,
        index_by_id,
        by_slug,
        by_domain,
        domain_labels,
        half_entries,
        follow_up_entries,
    )
        .into_pyobject(py)?
        .into_any()
        .unbind();
    Ok(Some(out))
}

/// Parallel extractor for `query_kb._catalogue_shapes`: reads each Lean file in parallel,
/// parses `exists`, `forall`, and `cell` statement shapes directly in Rust, and returns
/// `(qid, kind, ...)` tuples sorted by `qid`.
#[pyfunction]
pub fn extract_catalogue_shapes<'py>(
    py: Python<'py>,
    repo_root: String,
    file_jobs: Vec<(String, Vec<(String, usize)>)>,
) -> PyResult<Bound<'py, pyo3::types::PyList>> {
    use pyo3::ffi;
    use pyo3::types::{PyBool, PyList, PyString};
    use tbe_kernels::catshape::CatShape;

    let root = std::path::PathBuf::from(repo_root);
    let parsed = py
        .detach(|| tbe_kernels::catshape::extract_catalogue_shapes_par(&root, &file_jobs))
        .map_err(PyValueError::new_err)?;

    let s_exists = PyString::intern(py, "exists");
    let s_forall = PyString::intern(py, "forall");
    let s_cell = PyString::intern(py, "cell");
    let py_true = PyBool::new(py, true);
    let py_false = PyBool::new(py, false);
    let py_none = py.None();
    let mut atom_intern: rustc_hash::FxHashMap<String, Py<PyString>> =
        rustc_hash::FxHashMap::with_capacity_and_hasher(2048, Default::default());

    let intern_str = |py: Python<'py>,
                      map: &mut rustc_hash::FxHashMap<String, Py<PyString>>,
                      s: &str|
     -> Py<PyString> {
        if let Some(hit) = map.get(s) {
            return hit.clone_ref(py);
        }
        let ps = PyString::new(py, s).unbind();
        if map.len() < 8192 {
            map.insert(s.to_owned(), ps.clone_ref(py));
        }
        ps
    };

    let build_atoms = |py: Python<'py>,
                       map: &mut rustc_hash::FxHashMap<String, Py<PyString>>,
                       atoms: &[(String, Option<String>)]|
     -> PyResult<*mut ffi::PyObject> {
        unsafe {
            let lptr = ffi::PyList_New(atoms.len() as ffi::Py_ssize_t);
            if lptr.is_null() {
                return Err(PyErr::fetch(py));
            }
            for (ai, (sx, inner)) in atoms.iter().enumerate() {
                let tptr = ffi::PyTuple_New(2);
                if tptr.is_null() {
                    ffi::Py_DECREF(lptr);
                    return Err(PyErr::fetch(py));
                }
                let p_sx = intern_str(py, map, sx).into_ptr();
                let p_in = match inner {
                    Some(s) => intern_str(py, map, s).into_ptr(),
                    None => {
                        ffi::Py_INCREF(py_none.as_ptr());
                        py_none.as_ptr()
                    }
                };
                ffi::PyTuple_SET_ITEM(tptr, 0, p_sx);
                ffi::PyTuple_SET_ITEM(tptr, 1, p_in);
                ffi::PyList_SET_ITEM(lptr, ai as ffi::Py_ssize_t, tptr);
            }
            Ok(lptr)
        }
    };

    let out_ptr = unsafe { ffi::PyList_New(parsed.len() as ffi::Py_ssize_t) };
    if out_ptr.is_null() {
        return Err(PyErr::fetch(py));
    }
    let out: Bound<'py, PyList> = unsafe { Bound::from_owned_ptr(py, out_ptr).cast_into_unchecked() };

    for (i, (qid, shape)) in parsed.iter().enumerate() {
        let p_qid = PyString::new(py, qid).into_ptr();
        unsafe {
            let tup = match shape {
                CatShape::Exists(atoms) => {
                    let a_ptr = match build_atoms(py, &mut atom_intern, atoms) {
                        Ok(p) => p,
                        Err(e) => {
                            ffi::Py_DECREF(p_qid);
                            return Err(e);
                        }
                    };
                    let t = ffi::PyTuple_New(3);
                    if t.is_null() {
                        ffi::Py_DECREF(p_qid);
                        ffi::Py_DECREF(a_ptr);
                        return Err(PyErr::fetch(py));
                    }
                    ffi::PyTuple_SET_ITEM(t, 0, p_qid);
                    ffi::Py_INCREF(s_exists.as_ptr());
                    ffi::PyTuple_SET_ITEM(t, 1, s_exists.as_ptr());
                    ffi::PyTuple_SET_ITEM(t, 2, a_ptr);
                    t
                }
                CatShape::Forall(hyps, concs) => {
                    let h_ptr = match build_atoms(py, &mut atom_intern, hyps) {
                        Ok(p) => p,
                        Err(e) => {
                            ffi::Py_DECREF(p_qid);
                            return Err(e);
                        }
                    };
                    let c_ptr = match build_atoms(py, &mut atom_intern, concs) {
                        Ok(p) => p,
                        Err(e) => {
                            ffi::Py_DECREF(p_qid);
                            ffi::Py_DECREF(h_ptr);
                            return Err(e);
                        }
                    };
                    let t = ffi::PyTuple_New(4);
                    if t.is_null() {
                        ffi::Py_DECREF(p_qid);
                        ffi::Py_DECREF(h_ptr);
                        ffi::Py_DECREF(c_ptr);
                        return Err(PyErr::fetch(py));
                    }
                    ffi::PyTuple_SET_ITEM(t, 0, p_qid);
                    ffi::Py_INCREF(s_forall.as_ptr());
                    ffi::PyTuple_SET_ITEM(t, 1, s_forall.as_ptr());
                    ffi::PyTuple_SET_ITEM(t, 2, h_ptr);
                    ffi::PyTuple_SET_ITEM(t, 3, c_ptr);
                    t
                }
                CatShape::Cell { negated, head, space } => {
                    let t = ffi::PyTuple_New(5);
                    if t.is_null() {
                        ffi::Py_DECREF(p_qid);
                        return Err(PyErr::fetch(py));
                    }
                    ffi::PyTuple_SET_ITEM(t, 0, p_qid);
                    ffi::Py_INCREF(s_cell.as_ptr());
                    ffi::PyTuple_SET_ITEM(t, 1, s_cell.as_ptr());
                    let b_ptr = if *negated { py_true.as_ptr() } else { py_false.as_ptr() };
                    ffi::Py_INCREF(b_ptr);
                    ffi::PyTuple_SET_ITEM(t, 2, b_ptr);
                    ffi::PyTuple_SET_ITEM(t, 3, intern_str(py, &mut atom_intern, head).into_ptr());
                    ffi::PyTuple_SET_ITEM(t, 4, intern_str(py, &mut atom_intern, space).into_ptr());
                    t
                }
            };
            ffi::PyList_SET_ITEM(out_ptr, i as ffi::Py_ssize_t, tup);
        }
    }
    Ok(out)
}

/// Fast SIMD BLAKE3 hex digest of raw bytes (used by `site.lean_pages.Module.raw_bytes`).
#[pyfunction]
pub fn blake3_hex(data: &[u8]) -> String {
    tbe_kernels::leanparse::blake3_hex(data)
}
