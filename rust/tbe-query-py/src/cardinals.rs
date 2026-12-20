//! Python bindings for `tbe_kernels::cardinals`: the order calculus of the cardinal functions
//! (`cardinals.deduce`).

use pyo3::exceptions::PyValueError;
use pyo3::prelude::*;
use pyo3::types::{PyBytes, PyTuple};
use tbe_kernels::cardinals::{BoundOut, Calculus, Closure, EdgeIn, Special, TodoIn, TrailIn};

type Pairs = Vec<(u16, u16)>;
type Values = Vec<(Option<BoundOut>, Option<BoundOut>)>;

/// The calculus with its base order (see `tbe_kernels::cardinals::Calculus`).
#[pyclass(name = "CardinalCalculus", module = "topology_by_example._query", frozen)]
pub struct PyCardinalCalculus {
    inner: Calculus,
}

#[pymethods]
impl PyCardinalCalculus {
    /// ``named`` is the symbols (zero, aleph0, c, size, card, uniformCharacter, uniformWeight)
    /// and ``results`` the names cited by the infinite floor, the monotonicity of powers and the
    /// two successor steps.
    #[new]
    #[allow(clippy::too_many_arguments)]
    fn new(
        n_symbols: usize,
        n_constants: usize,
        base_edges: Vec<EdgeIn>,
        named: [u16; 7],
        powers: Pairs,
        successors: Pairs,
        small_steps: Pairs,
        results: [String; 4],
    ) -> PyResult<Self> {
        let [zero, aleph0, c, size, card, uniform_character, uniform_weight] = named;
        let [card_result, power_result, succ_le_result, lt_succ_result] = results;
        let special = Special {
            zero,
            aleph0,
            c,
            size,
            card,
            uniform_character,
            uniform_weight,
            powers,
            successors,
            small_steps,
            card_result,
            power_result,
            succ_le_result,
            lt_succ_result,
        };
        let inner = Calculus::new(n_symbols, n_constants, &base_edges, special)
            .map_err(PyValueError::new_err)?;
        Ok(Self { inner })
    }

    /// Add ``edges`` to the base order, close under the rules and read off the values of
    /// ``keys``. ``None`` where the reference raises (it is then run for its error).
    fn close(
        &self,
        py: Python<'_>,
        edges: Vec<EdgeIn>,
        unequal: Vec<(u16, u16, TrailIn)>,
        todo: Vec<TodoIn>,
        keys: Vec<u16>,
    ) -> Option<PyCardinalClosure> {
        py.detach(|| self.inner.close(&edges, &unequal, &todo, &keys))
            .ok()
            .map(|inner| PyCardinalClosure { inner })
    }

    /// Parallel batch version of ``close`` over a list of ``(edges, unequal, todo)`` jobs.
    fn close_many(
        &self,
        py: Python<'_>,
        jobs: Vec<(Vec<EdgeIn>, Vec<(u16, u16, TrailIn)>, Vec<TodoIn>)>,
        keys: Vec<u16>,
    ) -> Vec<Option<PyCardinalClosure>> {
        let results = py.detach(|| {
            tbe_kernels::par::map_indexed(&jobs, 0, 8, |(edges, unequal, todo)| {
                self.inner.close(edges, unequal, todo, &keys).ok()
            })
        });
        results
            .into_iter()
            .map(|r| r.map(|inner| PyCardinalClosure { inner }))
            .collect()
    }

    #[getter]
    fn n_symbols(&self) -> usize {
        self.inner.n_symbols()
    }
}

/// A closed order, read on demand (see `tbe_kernels::cardinals::Closure`).
#[pyclass(name = "CardinalClosure", module = "topology_by_example._query", frozen)]
pub struct PyCardinalClosure {
    inner: Closure,
}

#[pymethods]
impl PyCardinalClosure {
    #[new]
    #[allow(clippy::too_many_arguments)]
    fn new(
        n: usize,
        cells: Vec<u32>,
        before: Vec<Vec<u16>>,
        after: Vec<Vec<u16>>,
        order: Pairs,
        trail_start: Vec<u32>,
        items: Vec<u32>,
        strings: Vec<String>,
        values: Values,
    ) -> PyResult<Self> {
        let inner = Closure { n, cells, before, after, order, trail_start, items, strings, values };
        if !inner.valid() {
            return Err(PyValueError::new_err("not the parts of a cardinal closure"));
        }
        Ok(Self { inner })
    }

    /// Row-major ``Order.compare`` of every pair of symbols, as indices into ``?<≤>≥=``.
    fn codes<'py>(&self, py: Python<'py>) -> Bound<'py, PyBytes> {
        PyBytes::new(py, &self.inner.codes())
    }

    /// Row-major ``Order.compare`` string over the given symbol indices (``< 0`` yields ``'?'``).
    fn comparison_matrix(&self, indices: Vec<i32>) -> String {
        const REL: [char; 6] = ['?', '<', '\u{2264}', '>', '\u{2265}', '='];
        let codes = self.inner.codes();
        let n = self.inner.n;
        let k = indices.len();
        let mut out = String::with_capacity(k * k * 2);
        for &ia in &indices {
            if ia < 0 || (ia as usize) >= n {
                for _ in 0..k {
                    out.push('?');
                }
            } else {
                let row = &codes[(ia as usize) * n..(ia as usize) * n + n];
                for &ib in &indices {
                    if ib < 0 || (ib as usize) >= n {
                        out.push('?');
                    } else {
                        out.push(REL[row[ib as usize] as usize]);
                    }
                }
            }
        }
        out
    }

    /// Per requested key, the lower and upper bounds as ``(constant, strict, trail)``.
    fn values(&self) -> Values {
        self.inner.values.clone()
    }

    /// Every path as ``(a, b, strict, trail)``, in the order the pairs were first related.
    fn paths(&self) -> Vec<(u16, u16, bool, u32)> {
        let c = &self.inner;
        c.order
            .iter()
            .filter_map(|&(a, b)| c.get(a, b).map(|(s, t)| (a, b, s, t)))
            .collect()
    }

    fn before(&self) -> Vec<Vec<u16>> {
        self.inner.before.clone()
    }

    fn after(&self) -> Vec<Vec<u16>> {
        self.inner.after.clone()
    }

    #[getter]
    fn n_trails(&self) -> usize {
        self.inner.trail_start.len() / 3
    }

    /// Trail ``t`` as ``(facts, results, axioms)``.
    fn trail<'py>(&self, py: Python<'py>, t: u32) -> PyResult<Bound<'py, PyTuple>> {
        if t as usize >= self.n_trails() {
            return Err(PyValueError::new_err("a trail out of range"));
        }
        let parts = [0, 1, 2].map(|p| PyTuple::new(py, self.inner.part(t, p)));
        let [facts, results, axioms] = parts;
        PyTuple::new(py, [facts?, results?, axioms?])
    }

    fn __reduce__<'py>(slf: &Bound<'py, Self>) -> PyResult<(Bound<'py, PyAny>, Bound<'py, PyTuple>)> {
        let py = slf.py();
        let c = &slf.get().inner;
        let args = (
            c.n,
            c.cells.clone(),
            c.before.clone(),
            c.after.clone(),
            c.order.clone(),
            c.trail_start.clone(),
            c.items.clone(),
            c.strings.clone(),
            c.values.clone(),
        )
            .into_pyobject(py)?;
        Ok((py.get_type::<PyCardinalClosure>().into_any(), args))
    }
}
