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
    Vec<(String, u32)>,
    Vec<Py<PyAny>>,
    Vec<(String, Option<String>, Option<String>, Option<String>)>,
    String,
    Vec<Py<PyAny>>,
);

/// Scan a built page for the site check (see `tbe_kernels::htmlscan`). Returns ``None`` when the
/// page should be parsed by ``html.parser`` instead, otherwise ``(ids, links, problems,
/// landmarks, text, resources)`` with problems and resources as tagged tuples.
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
    Ok((sc.ids, sc.links, problems, sc.landmarks, sc.text, res))
}

/// Fills a character table with Python's own answers for the non-ASCII characters of `texts`
/// that it does not hold yet (see `tbe_kernels::leanhl::CharInfo`).
pub fn learn_chars<'a>(
    py: Python<'_>,
    table: &std::sync::RwLock<leanhl::CharTable>,
    texts: impl IntoIterator<Item = &'a str>,
) -> PyResult<()> {
    let mut missing: Vec<char> = Vec::new();
    {
        let t = table.read().unwrap();
        for s in texts {
            if s.is_ascii() {
                continue;
            }
            for c in s.chars() {
                if !c.is_ascii() && !t.0.contains_key(&c) && !missing.contains(&c) {
                    missing.push(c);
                }
            }
        }
    }
    if missing.is_empty() {
        return Ok(());
    }
    let mut t = table.write().unwrap();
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
        t.0.insert(c, f);
    }
    Ok(())
}

/// The site's fast Lean highlighter (`lean_pages.highlight`): see `tbe_kernels::leanhl`.
#[pyclass(name = "LeanHighlighter", module = "topology_by_example._query", frozen)]
pub struct PyLeanHighlighter {
    inner: leanhl::Highlighter,
    chars: std::sync::RwLock<leanhl::CharTable>,
}

#[pymethods]
impl PyLeanHighlighter {
    /// ``decls``: declaration name -> page and fragment below the site root; ``mathlib``:
    /// declaration name -> absolute URL.
    #[new]
    fn new(
        word_kws: Vec<String>,
        err_kws: Vec<String>,
        ops: Vec<String>,
        decls: std::collections::HashMap<String, String>,
        mathlib: std::collections::HashMap<String, String>,
    ) -> Self {
        let resolver = leanhl::Resolver {
            decls: decls.into_iter().collect(),
            mathlib: mathlib.into_iter().collect(),
        };
        Self {
            inner: leanhl::Highlighter::new(word_kws, err_kws, ops, resolver),
            chars: Default::default(),
        }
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
}

/// For each row of a table of small codes, the later and earlier rows that differ from it in
/// at most ``max_diff`` columns: ``[(other row, number of differences), ...]`` in row order
/// (the row itself left out). Rows given as ``None`` are compared with nothing.
#[pyfunction]
pub fn near_rows(py: Python<'_>, rows: Vec<Option<Vec<u8>>>, max_diff: usize) -> Vec<Vec<(usize, usize)>> {
    py.detach(|| {
        rows.iter()
            .enumerate()
            .map(|(i, a)| {
                let Some(a) = a else { return Vec::new() };
                rows.iter()
                    .enumerate()
                    .filter_map(|(j, b)| {
                        let b = b.as_ref()?;
                        if i == j || a.len() != b.len() {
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
            .collect()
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

/// What each built page (a file) shows of Lean in the visible text of its main content, read in
/// parallel: ``(has a <code> element, the text around a library namespace or Lean-only symbol or
/// None, the words that are among names)``, or None for a page without the main element.
#[pyfunction]
#[allow(clippy::type_complexity)]
pub fn reader_page_findings(
    py: Python<'_>,
    paths: Vec<String>,
    names: Vec<String>,
) -> PyResult<Vec<Option<(bool, Option<String>, Vec<String>)>>> {
    let names: rustc_hash::FxHashSet<String> = names.into_iter().collect();
    py.detach(|| tbe_kernels::readertext::findings_of_files(&paths, &names))
        .map(|v| v.into_iter().map(|f| f.map(|f| (f.code, f.rule, f.names))).collect())
        .map_err(PyValueError::new_err)
}
