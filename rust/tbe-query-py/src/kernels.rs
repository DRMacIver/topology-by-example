//! Python bindings for `tbe-kernels`.

use pyo3::exceptions::{PyKeyError, PyValueError};
use pyo3::prelude::*;
use pyo3::types::PyTuple;
use tbe_kernels::propagate;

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

type ScanTuple = (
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
    use tbe_kernels::htmlscan::{scan, Problem, Resource};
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
    Ok(Some((
        sc.ids,
        sc.links,
        problems,
        sc.landmarks,
        sc.text,
        res,
    )))
}
