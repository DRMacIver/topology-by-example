//! Python bindings for `tbe_kernels::cardinals`: the order calculus of the cardinal functions
//! (`cardinals.deduce`).

use pyo3::exceptions::PyValueError;
use pyo3::prelude::*;
use pyo3::types::{PyBytes, PyTuple};
use tbe_kernels::cardinals::{BoundOut, Calculus, Closure, EdgeIn, Failure, Special, TodoIn, TrailIn};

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

    /// Like ``close``, returning ``(closure, None)`` on success, ``(None, (a, b, proof, rev_strict,
    /// rev_trail))`` on a strict-cycle inconsistency, or ``(None, None)`` on missing paths.
    #[allow(clippy::type_complexity)]
    fn close_or_err(
        &self,
        py: Python<'_>,
        edges: Vec<EdgeIn>,
        unequal: Vec<(u16, u16, TrailIn)>,
        todo: Vec<TodoIn>,
        keys: Vec<u16>,
    ) -> PyResult<(
        Option<PyCardinalClosure>,
        Option<(u16, u16, (Vec<String>, Vec<String>, Vec<String>), bool, (Vec<String>, Vec<String>, Vec<String>))>,
    )> {
        match py.detach(|| self.inner.close(&edges, &unequal, &todo, &keys)) {
            Ok(inner) => Ok((Some(PyCardinalClosure { inner }), None)),
            Err(Failure::Inconsistent(inc)) => {
                let [pf, pr, pa] = inc.proof;
                let [rf, rr, ra] = inc.rev_trail;
                Ok((None, Some((inc.a, inc.b, (pf, pr, pa), inc.rev_strict, (rf, rr, ra)))))
            }
            Err(Failure::Missing) => Ok((None, None)),
        }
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

    /// Best constant indices ``(lo, hi)`` bounding symbol ``key`` (`NativeOrder.value`).
    fn value_const_pair(&self, key: u16, n_constants: u16, floor: u16) -> (Option<u16>, Option<u16>) {
        self.inner.value_const_pair(key, n_constants, floor)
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

    /// Materialize ``(paths, before, after)`` in one boundary call for ``NativeOrder.__getattr__``.
    fn materialize<'py>(
        &self,
        py: Python<'py>,
        trail_cls: &Bound<'py, PyAny>,
        names: &Bound<'py, PyTuple>,
        pairs: &Bound<'py, PyTuple>,
    ) -> PyResult<(
        Bound<'py, pyo3::types::PyDict>,
        Bound<'py, pyo3::types::PyDict>,
        Bound<'py, pyo3::types::PyDict>,
    )> {
        use pyo3::intern;
        use pyo3::types::{PyBool, PyDict, PyString};
        let c = &self.inner;
        let n = c.n;
        let trail_slots = crate::theory::Slots::of(
            trail_cls,
            &[
                intern!(py, "facts").clone(),
                intern!(py, "results").clone(),
                intern!(py, "axioms").clone(),
            ],
        );
        // Pre-convert all interned strings once.
        let py_strings: Vec<Bound<'py, PyString>> = c
            .strings
            .iter()
            .map(|s| PyString::new(py, s))
            .collect();
        let empty_tuple = PyTuple::empty(py);
        let n_trails = self.n_trails();
        let mut trails: Vec<Bound<'py, PyAny>> = Vec::with_capacity(n_trails);
        for t in 0..n_trails {
            let base = t * 3;
            let mut part_objs: [Bound<'py, PyTuple>; 3] = [
                empty_tuple.clone(),
                empty_tuple.clone(),
                empty_tuple.clone(),
            ];
            for p in 0..3 {
                let s = c.trail_start[base + p] as usize;
                let e = if base + p + 1 < c.trail_start.len() {
                    c.trail_start[base + p + 1] as usize
                } else {
                    c.items.len()
                };
                if e > s {
                    unsafe {
                        let tp = pyo3::ffi::PyTuple_New((e - s) as pyo3::ffi::Py_ssize_t);
                        if tp.is_null() {
                            return Err(PyErr::fetch(py));
                        }
                        for (idx, &si) in c.items[s..e].iter().enumerate() {
                            let obj = py_strings[si as usize].as_ptr();
                            pyo3::ffi::Py_INCREF(obj);
                            pyo3::ffi::PyTuple_SET_ITEM(tp, idx as pyo3::ffi::Py_ssize_t, obj);
                        }
                        part_objs[p] = Bound::from_owned_ptr(py, tp).cast_into_unchecked();
                    }
                }
            }
            let tr = if let Some(ref sl) = trail_slots {
                sl.make(
                    py,
                    [part_objs[0].as_any(), part_objs[1].as_any(), part_objs[2].as_any()].into_iter(),
                )?
            } else {
                trail_cls.call1((&part_objs[0], &part_objs[1], &part_objs[2]))?
            };
            trails.push(tr);
        }

        let paths = PyDict::new(py);
        let paths_ptr = paths.as_ptr();
        let pairs_ptr = pairs.as_ptr();
        let py_true = PyBool::new(py, true).as_ptr();
        let py_false = PyBool::new(py, false).as_ptr();
        // Lazily cache `(False, trail[t])` and `(True, trail[t])` tuples once per trail instead
        // of allocating ~900 duplicate 2-tuples per order closure.
        let mut pair_false: Vec<Option<Bound<'py, PyAny>>> = vec![None; n_trails];
        let mut pair_true: Vec<Option<Bound<'py, PyAny>>> = vec![None; n_trails];
        for &(a, b) in &c.order {
            if let Some((strict, t)) = c.get(a, b) {
                let ti = t as usize;
                let slot = if strict { &mut pair_true[ti] } else { &mut pair_false[ti] };
                let val_ptr = if let Some(ref existing) = *slot {
                    existing.as_ptr()
                } else {
                    unsafe {
                        let vp = pyo3::ffi::PyTuple_New(2);
                        if vp.is_null() {
                            return Err(PyErr::fetch(py));
                        }
                        let bptr = if strict { py_true } else { py_false };
                        pyo3::ffi::Py_INCREF(bptr);
                        pyo3::ffi::PyTuple_SET_ITEM(vp, 0, bptr);
                        let tptr = trails[ti].as_ptr();
                        pyo3::ffi::Py_INCREF(tptr);
                        pyo3::ffi::PyTuple_SET_ITEM(vp, 1, tptr);
                        let obj = Bound::from_owned_ptr(py, vp);
                        let p = obj.as_ptr();
                        *slot = Some(obj);
                        p
                    }
                };
                unsafe {
                    let key_ptr = pyo3::ffi::PyTuple_GET_ITEM(
                        pairs_ptr,
                        (a as usize * n + b as usize) as pyo3::ffi::Py_ssize_t,
                    );
                    let rc = pyo3::ffi::PyDict_SetItem(paths_ptr, key_ptr, val_ptr);
                    if rc < 0 {
                        return Err(PyErr::fetch(py));
                    }
                }
            }
        }

        let names_ptr = names.as_ptr();
        let make_adj = |rows: &[Vec<u16>]| -> PyResult<Bound<'py, PyDict>> {
            let d = PyDict::new(py);
            let dptr = d.as_ptr();
            for (k, row) in rows.iter().enumerate() {
                unsafe {
                    let kptr = pyo3::ffi::PyTuple_GET_ITEM(names_ptr, k as pyo3::ffi::Py_ssize_t);
                    let lptr = pyo3::ffi::PyList_New(row.len() as pyo3::ffi::Py_ssize_t);
                    if lptr.is_null() {
                        return Err(PyErr::fetch(py));
                    }
                    for (i, &x) in row.iter().enumerate() {
                        let xptr = pyo3::ffi::PyTuple_GET_ITEM(names_ptr, x as pyo3::ffi::Py_ssize_t);
                        pyo3::ffi::Py_INCREF(xptr);
                        pyo3::ffi::PyList_SET_ITEM(lptr, i as pyo3::ffi::Py_ssize_t, xptr);
                    }
                    let rc = pyo3::ffi::PyDict_SetItem(dptr, kptr, lptr);
                    pyo3::ffi::Py_DECREF(lptr);
                    if rc < 0 {
                        return Err(PyErr::fetch(py));
                    }
                }
            }
            Ok(d)
        };
        let before = make_adj(&c.before)?;
        let after = make_adj(&c.after)?;
        Ok((paths, before, after))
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
