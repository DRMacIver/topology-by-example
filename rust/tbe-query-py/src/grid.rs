//! The cells of a space's row (`content.grid`, `content.facts`): what the Python loops over the
//! properties make, one `Cell` for each, from the space's value files, the derivations of its
//! row and its derived cases.

use pyo3::exceptions::PyValueError;
use pyo3::prelude::*;
use pyo3::types::{PyBool, PyDict, PyList, PyString, PyTuple};

use crate::theory::Slots;

/// The names of the values of a cell: true, false, independent, unknown.
type ValueNames<'py> = (Bound<'py, PyAny>, Bound<'py, PyAny>, Bound<'py, PyAny>, Bound<'py, PyAny>);

/// The cells of the space ``space`` for the properties ``pids``, as instances of ``cell`` (whose
/// fields are named ``fields``, in order: space, property, value, status, derivation,
/// recorded_unknown, sources, flags, problem, witness_only, cases).
///
/// ``values`` are the space's recorded values by property (each with ``value``, ``status`` and
/// ``problem``), ``derivations`` those of its row (each with ``value`` and ``status``), ``cases``
/// the derived cases of the properties that have some, as ``(cases, weakest status)``, ``only``
/// the properties whose value is the witness's alone and ``member`` whether the space is a member
/// of a family. ``names`` are the values a cell can have.
///
/// Without ``facts``: one cell for each property, in order, as `content.grid` makes it, with new
/// empty ``sources`` and ``flags``. With ``facts``: as `content.facts`, the properties with
/// something to show only, the true ones first, then the false, the independent and the unknown.
#[pyfunction]
#[pyo3(signature = (cell, fields, space, pids, values, derivations, cases, only, member, facts, names))]
#[allow(clippy::too_many_arguments)]
pub fn row_cells<'py>(
    py: Python<'py>,
    cell: Bound<'py, PyAny>,
    fields: Vec<Bound<'py, PyString>>,
    space: Bound<'py, PyAny>,
    pids: Bound<'py, PyList>,
    values: Bound<'py, PyDict>,
    derivations: Bound<'py, PyDict>,
    cases: Bound<'py, PyDict>,
    only: Bound<'py, PyAny>,
    member: bool,
    facts: bool,
    names: ValueNames<'py>,
) -> PyResult<Bound<'py, PyList>> {
    if fields.len() != 11 {
        return Err(PyValueError::new_err("a cell has eleven fields"));
    }
    let slots = Slots::of(&cell, &fields);
    let (name_true, name_false, name_independent, name_unknown) = &names;
    let (value_attr, status_attr, problem_attr) =
        (pyo3::intern!(py, "value"), pyo3::intern!(py, "status"), pyo3::intern!(py, "problem"));
    let none = py.None().into_bound(py);
    let no_cases = PyTuple::empty(py).into_any();
    let (yes, no) = (PyBool::new(py, true).to_owned().into_any(), PyBool::new(py, false).to_owned().into_any());
    let any_values = !values.is_empty();
    let any_only = only.len()? != 0;
    let any_cases = !cases.is_empty();
    let make = |parts: [&Bound<'py, PyAny>; 11]| -> PyResult<Bound<'py, PyAny>> {
        match &slots {
            Some(slots) => slots.make(py, parts.into_iter()),
            None => cell.call1(PyTuple::new(py, parts)?),
        }
    };
    let flag = |x: bool| if x { &yes } else { &no };
    // (for the facts: the cells by value, in the order of `names`)
    let mut groups: [Vec<Bound<'py, PyAny>>; 4] = Default::default();
    let mut out: Vec<Bound<'py, PyAny>> = Vec::with_capacity(if facts { 0 } else { pids.len() });
    for pid in pids.iter() {
        let v = if any_values { values.get_item(&pid)? } else { None };
        let d = derivations.get_item(&pid)?;
        // what the value file says: independent, unknown, or a value the row has
        let (mut independent, mut recorded_unknown) = (false, false);
        if let Some(v) = &v {
            let value = v.getattr(value_attr)?;
            independent = value.eq(name_independent)?;
            recorded_unknown = !independent && value.eq(name_unknown)?;
        }
        let derived = if v.is_none() && d.is_none() && any_cases { cases.get_item(&pid)? } else { None };
        let derived: Option<(Bound<'py, PyAny>, Bound<'py, PyAny>)> = match derived {
            Some(x) => Some(x.extract()?),
            None => None,
        };
        let in_only = |pid: &Bound<'py, PyAny>| -> PyResult<bool> { Ok(any_only && only.contains(pid)?) };
        let d_any = d.as_ref().unwrap_or(&none);
        let empty_sources = PyDict::new(py).into_any();
        let empty_flags = PyList::empty(py).into_any();
        if facts {
            let (group, made) = if independent {
                let status = v.as_ref().unwrap().getattr(status_attr)?;
                (2, make([&space, &pid, name_independent, &status, d_any, &no, &empty_sources, &empty_flags, &none,
                          flag(member), &no_cases])?)
            } else if let Some(d) = &d {
                let truth = d.getattr(value_attr)?.is_truthy()?;
                let status = d.getattr(status_attr)?;
                (if truth { 0 } else { 1 },
                 make([&space, &pid, if truth { name_true } else { name_false }, &status, d, &no, &empty_sources,
                       &empty_flags, &none, flag(in_only(&pid)?), &no_cases])?)
            } else if let Some((derived, status)) = &derived {
                (2, make([&space, &pid, name_independent, status, &none, &no, &empty_sources, &empty_flags, &none,
                          flag(member), derived])?)
            } else if recorded_unknown {
                let problem = v.as_ref().unwrap().getattr(problem_attr)?;
                (3, make([&space, &pid, name_unknown, &none, &none, &yes, &empty_sources, &empty_flags, &problem, &no,
                          &no_cases])?)
            } else {
                continue;
            };
            groups[group].push(made);
            continue;
        }
        let (value, status, known) = if independent {
            (name_independent, v.as_ref().unwrap().getattr(status_attr)?, true)
        } else if let Some((_, status)) = &derived {
            (name_independent, status.clone(), true)
        } else if let Some(d) = &d {
            let truth = d.getattr(value_attr)?.is_truthy()?;
            (if truth { name_true } else { name_false }, d.getattr(status_attr)?, true)
        } else {
            (name_unknown, none.clone(), false)
        };
        let problem = if recorded_unknown { v.as_ref().unwrap().getattr(problem_attr)? } else { none.clone() };
        let witness_only = member && known && (d.is_none() || in_only(&pid)?);
        let derived = derived.as_ref().map_or(&no_cases, |x| &x.0);
        out.push(make([&space, &pid, value, &status, d_any, flag(recorded_unknown), &empty_sources, &empty_flags,
                       &problem, flag(witness_only), derived])?);
    }
    if facts {
        out = groups.into_iter().flatten().collect();
    }
    PyList::new(py, out)
}

/// Add to ``shown`` (a set of ``(space, property)``) every fact that a derivation of the cells
/// ``todo`` uses as a premise, and those their derivations use in turn: a premise counts when
/// its property is in ``secondary`` and ``cell`` has a cell for it. The cells are taken from the
/// end of ``todo``, a cell found being added there, as the Python loop of
/// ``Site._compute_facts`` does.
#[pyfunction]
pub fn fact_closure<'py>(
    py: Python<'py>,
    todo: Vec<Bound<'py, PyAny>>,
    shown: Bound<'py, pyo3::types::PySet>,
    cell: Bound<'py, PyDict>,
    secondary: Bound<'py, PyAny>,
) -> PyResult<()> {
    let (derivation, theorem, premises) =
        (pyo3::intern!(py, "derivation"), pyo3::intern!(py, "theorem"), pyo3::intern!(py, "premises"));
    let mut todo = todo;
    while let Some(x) = todo.pop() {
        let d = x.getattr(derivation)?;
        if d.is_none() || d.getattr(theorem)?.is_none() {
            continue; // (no derivation, or asserted)
        }
        for premise in d.getattr(premises)?.try_iter()? {
            let premise = premise?.cast_into::<PyTuple>()?;
            // (most premises are main properties, which are not facts)
            if !secondary.contains(premise.get_item(1)?)? {
                continue;
            }
            let key = premise.get_slice(0, 2);
            if !shown.contains(&key)? {
                if let Some(found) = cell.get_item(&key)? {
                    shown.add(&key)?;
                    todo.push(found);
                }
            }
        }
    }
    Ok(())
}

/// Complete `Site._compute_facts` in Rust: filters `fact_cells` into `listed_facts` by space,
/// runs premise closure across `cells`, `listed_facts`, and `extra_keys`, and builds
/// `shown_facts` and `_shown_fact_keys` with exact order parity.
#[pyfunction]
#[allow(clippy::too_many_arguments)]
pub fn compute_facts<'py>(
    py: Python<'py>,
    fact_cells: Bound<'py, PyList>,
    cells: Bound<'py, PyList>,
    cell: Bound<'py, PyDict>,
    spaces: Bound<'py, PyList>,
    secondary: Bound<'py, pyo3::types::PySet>,
    extra_keys: Bound<'py, PyList>,
) -> PyResult<(Bound<'py, PyDict>, Bound<'py, PyDict>, Bound<'py, pyo3::types::PySet>)> {
    let space_attr = pyo3::intern!(py, "space");
    let prop_attr = pyo3::intern!(py, "property");
    let value_attr = pyo3::intern!(py, "value");
    let rec_unk_attr = pyo3::intern!(py, "recorded_unknown");
    let problem_attr = pyo3::intern!(py, "problem");
    let derivation_attr = pyo3::intern!(py, "derivation");
    let theorem_attr = pyo3::intern!(py, "theorem");
    let premises_attr = pyo3::intern!(py, "premises");

    let s_true = pyo3::intern!(py, "true");
    let s_false = pyo3::intern!(py, "false");
    let s_ind = pyo3::intern!(py, "independent");
    let s_unk = pyo3::intern!(py, "unknown");

    let listed_facts = PyDict::new(py);
    let shown = pyo3::types::PySet::empty(py)?;
    let listed_keys = pyo3::types::PySet::empty(py)?;
    let n_spaces = spaces.len();
    let mut listed_by_ptr: rustc_hash::FxHashMap<usize, Bound<'py, PyList>> =
        rustc_hash::FxHashMap::with_capacity_and_hasher(n_spaces, Default::default());
    let mut space_idx_by_ptr: rustc_hash::FxHashMap<usize, usize> =
        rustc_hash::FxHashMap::with_capacity_and_hasher(n_spaces, Default::default());
    let mut space_idx_by_str: rustc_hash::FxHashMap<String, usize> =
        rustc_hash::FxHashMap::with_capacity_and_hasher(n_spaces, Default::default());
    for (idx, sid) in spaces.iter().enumerate() {
        let lst = PyList::empty(py);
        listed_facts.set_item(&sid, &lst)?;
        listed_by_ptr.insert(sid.as_ptr() as usize, lst);
        space_idx_by_ptr.insert(sid.as_ptr() as usize, idx);
        if let Ok(s) = sid.cast::<PyString>() {
            if let Ok(st) = s.to_str() {
                space_idx_by_str.insert(st.to_owned(), idx);
            }
        }
    }

    let n_sec = secondary.len();
    let mut sec_ptrs: rustc_hash::FxHashSet<usize> =
        rustc_hash::FxHashSet::with_capacity_and_hasher(n_sec, Default::default());
    let mut non_sec_ptrs: rustc_hash::FxHashSet<usize> =
        rustc_hash::FxHashSet::with_capacity_and_hasher(128, Default::default());
    let mut sec_strs: rustc_hash::FxHashSet<String> =
        rustc_hash::FxHashSet::with_capacity_and_hasher(n_sec, Default::default());
    for p in secondary.iter() {
        sec_ptrs.insert(p.as_ptr() as usize);
        if let Ok(s) = p.cast::<PyString>() {
            if let Ok(st) = s.to_str() {
                sec_strs.insert(st.to_owned());
            }
        }
    }

    let mut todo: Vec<*mut pyo3::ffi::PyObject> = Vec::with_capacity(cells.len() + fact_cells.len() / 8);
    let mut shown_ptrs: rustc_hash::FxHashSet<(usize, usize)> =
        rustc_hash::FxHashSet::with_capacity_and_hasher(fact_cells.len() / 2, Default::default());
    // Owned refs for items not kept alive by `cells` / `fact_cells` (only those fetched from `cell`).
    let mut owned_todo: Vec<Bound<'py, PyAny>> = Vec::new();
    let cells_ptr = cells.as_ptr();
    let n_cells = cells.len();
    for i in 0..n_cells {
        todo.push(unsafe { pyo3::ffi::PyList_GET_ITEM(cells_ptr, i as pyo3::ffi::Py_ssize_t) });
    }

    let value_ap = value_attr.as_ptr();
    let rec_unk_ap = rec_unk_attr.as_ptr();
    let problem_ap = problem_attr.as_ptr();
    let deriv_ap = derivation_attr.as_ptr();
    let thm_ap = theorem_attr.as_ptr();
    let prem_ap = premises_attr.as_ptr();
    let none_ptr = py.None().as_ptr();
    let s_true_p = s_true.as_ptr();
    let s_false_p = s_false.as_ptr();
    let s_ind_p = s_ind.as_ptr();
    let s_unk_p = s_unk.as_ptr();

    let fact_ptr = fact_cells.as_ptr();
    let n_facts = fact_cells.len();
    for i in 0..n_facts {
        let xptr = unsafe { pyo3::ffi::PyList_GET_ITEM(fact_ptr, i as pyo3::ffi::Py_ssize_t) };
        let val_p = unsafe { pyo3::ffi::PyObject_GetAttr(xptr, value_ap) };
        if val_p.is_null() {
            return Err(PyErr::fetch(py));
        }
        let is_listed = if val_p == s_unk_p {
            unsafe { pyo3::ffi::Py_DECREF(val_p) };
            let ru = unsafe { pyo3::ffi::PyObject_GetAttr(xptr, rec_unk_ap) };
            if ru.is_null() {
                return Err(PyErr::fetch(py));
            }
            let truth = unsafe { pyo3::ffi::PyObject_IsTrue(ru) };
            unsafe { pyo3::ffi::Py_DECREF(ru) };
            if truth < 0 {
                return Err(PyErr::fetch(py));
            }
            if truth != 0 {
                let pr = unsafe { pyo3::ffi::PyObject_GetAttr(xptr, problem_ap) };
                if pr.is_null() {
                    return Err(PyErr::fetch(py));
                }
                let ok = pr != none_ptr;
                unsafe { pyo3::ffi::Py_DECREF(pr) };
                ok
            } else {
                false
            }
        } else if val_p == s_true_p || val_p == s_ind_p {
            unsafe { pyo3::ffi::Py_DECREF(val_p) };
            true
        } else if val_p == s_false_p {
            unsafe { pyo3::ffi::Py_DECREF(val_p) };
            let d = unsafe { pyo3::ffi::PyObject_GetAttr(xptr, deriv_ap) };
            if d.is_null() {
                return Err(PyErr::fetch(py));
            }
            let ok = if d != none_ptr {
                let t = unsafe { pyo3::ffi::PyObject_GetAttr(d, thm_ap) };
                if t.is_null() {
                    unsafe { pyo3::ffi::Py_DECREF(d) };
                    return Err(PyErr::fetch(py));
                }
                let is_none = t == none_ptr;
                unsafe { pyo3::ffi::Py_DECREF(t) };
                is_none
            } else {
                false
            };
            unsafe { pyo3::ffi::Py_DECREF(d) };
            ok
        } else {
            let val = unsafe { Bound::from_owned_ptr(py, val_p) };
            let vs = val.cast::<PyString>().ok().and_then(|s| s.to_str().ok());
            match vs {
                Some("true" | "independent") => true,
                Some("unknown") => {
                    let x = unsafe { Bound::from_borrowed_ptr(py, xptr) };
                    x.getattr(rec_unk_attr)?.is_truthy()? && !x.getattr(problem_attr)?.is_none()
                }
                Some("false") => {
                    let x = unsafe { Bound::from_borrowed_ptr(py, xptr) };
                    let d = x.getattr(derivation_attr)?;
                    !d.is_none() && d.getattr(theorem_attr)?.is_none()
                }
                _ => false,
            }
        };
        if is_listed {
            let x = unsafe { Bound::from_borrowed_ptr(py, xptr) };
            let sid = x.getattr(space_attr)?;
            let pid = x.getattr(prop_attr)?;
            if let Some(lst) = listed_by_ptr.get(&(sid.as_ptr() as usize)) {
                lst.append(&x)?;
            } else if let Some(lst) = listed_facts.get_item(&sid)? {
                lst.cast_into::<PyList>()?.append(&x)?;
            }
            let key = PyTuple::new(py, [&sid, &pid])?;
            shown.add(&key)?;
            listed_keys.add(&key)?;
            shown_ptrs.insert((sid.as_ptr() as usize, pid.as_ptr() as usize));
            todo.push(xptr);
        }
    }

    for key in extra_keys.iter() {
        if !shown.contains(&key)? {
            if let Some(found) = cell.get_item(&key)? {
                shown.add(&key)?;
                todo.push(found.as_ptr());
                owned_todo.push(found);
            }
        }
    }

    let shown_ptr = shown.as_ptr();
    let cell_ptr = cell.as_ptr();
    while let Some(xptr) = todo.pop() {
        let d = unsafe { pyo3::ffi::PyObject_GetAttr(xptr, deriv_ap) };
        if d.is_null() {
            return Err(PyErr::fetch(py));
        }
        if d == none_ptr {
            unsafe { pyo3::ffi::Py_DECREF(d) };
            continue;
        }
        let t = unsafe { pyo3::ffi::PyObject_GetAttr(d, thm_ap) };
        if t.is_null() {
            unsafe { pyo3::ffi::Py_DECREF(d) };
            return Err(PyErr::fetch(py));
        }
        let t_is_none = t == none_ptr;
        unsafe { pyo3::ffi::Py_DECREF(t) };
        if t_is_none {
            unsafe { pyo3::ffi::Py_DECREF(d) };
            continue;
        }
        let prems = unsafe { pyo3::ffi::PyObject_GetAttr(d, prem_ap) };
        unsafe { pyo3::ffi::Py_DECREF(d) };
        if prems.is_null() {
            return Err(PyErr::fetch(py));
        }
        let prems_bound = unsafe { Bound::from_owned_ptr(py, prems) };
        if unsafe { pyo3::ffi::PyTuple_CheckExact(prems) != 0 } {
            let n_prems = unsafe { pyo3::ffi::PyTuple_GET_SIZE(prems) };
            for pi in 0..n_prems {
                let prem_p = unsafe { pyo3::ffi::PyTuple_GET_ITEM(prems, pi) };
                let p_ptr = unsafe { pyo3::ffi::PyTuple_GET_ITEM(prem_p, 1) };
                let is_sec = if sec_ptrs.contains(&(p_ptr as usize)) {
                    true
                } else if non_sec_ptrs.contains(&(p_ptr as usize)) {
                    false
                } else {
                    let p_obj = unsafe { Bound::from_borrowed_ptr(py, p_ptr) };
                    let yes = if let Ok(ps) = p_obj.cast::<PyString>() {
                        ps.to_str().is_ok_and(|s| sec_strs.contains(s))
                    } else {
                        secondary.contains(&p_obj)?
                    };
                    if yes {
                        sec_ptrs.insert(p_ptr as usize);
                    } else {
                        non_sec_ptrs.insert(p_ptr as usize);
                    }
                    yes
                };
                if !is_sec {
                    continue;
                }
                let s_ptr = unsafe { pyo3::ffi::PyTuple_GET_ITEM(prem_p, 0) };
                let pair_ptr = (s_ptr as usize, p_ptr as usize);
                if shown_ptrs.contains(&pair_ptr) {
                    continue;
                }
                let key_p = unsafe {
                    let kp = pyo3::ffi::PyTuple_New(2);
                    if kp.is_null() {
                        return Err(PyErr::fetch(py));
                    }
                    pyo3::ffi::Py_INCREF(s_ptr);
                    pyo3::ffi::Py_INCREF(p_ptr);
                    pyo3::ffi::PyTuple_SET_ITEM(kp, 0, s_ptr);
                    pyo3::ffi::PyTuple_SET_ITEM(kp, 1, p_ptr);
                    kp
                };
                let contains = unsafe { pyo3::ffi::PySet_Contains(shown_ptr, key_p) };
                if contains < 0 {
                    unsafe { pyo3::ffi::Py_DECREF(key_p) };
                    return Err(PyErr::fetch(py));
                }
                if contains == 0 {
                    let found_p = unsafe { pyo3::ffi::PyDict_GetItemWithError(cell_ptr, key_p) };
                    if !found_p.is_null() {
                        let rc = unsafe { pyo3::ffi::PySet_Add(shown_ptr, key_p) };
                        unsafe { pyo3::ffi::Py_DECREF(key_p) };
                        if rc < 0 {
                            return Err(PyErr::fetch(py));
                        }
                        shown_ptrs.insert(pair_ptr);
                        let found = unsafe { Bound::from_borrowed_ptr(py, found_p) }.to_owned();
                        todo.push(found.as_ptr());
                        owned_todo.push(found);
                    } else {
                        let err = unsafe { !pyo3::ffi::PyErr_Occurred().is_null() };
                        unsafe { pyo3::ffi::Py_DECREF(key_p) };
                        if err {
                            return Err(PyErr::fetch(py));
                        }
                    }
                } else {
                    shown_ptrs.insert(pair_ptr);
                    unsafe { pyo3::ffi::Py_DECREF(key_p) };
                }
            }
        } else {
            for premise in prems_bound.try_iter()? {
                let premise = premise?.cast_into::<PyTuple>()?;
                let p_obj = premise.get_item(1)?;
                let is_sec = if sec_ptrs.contains(&(p_obj.as_ptr() as usize)) {
                    true
                } else if let Ok(ps) = p_obj.cast::<PyString>() {
                    ps.to_str().is_ok_and(|s| sec_strs.contains(s))
                } else {
                    secondary.contains(&p_obj)?
                };
                if !is_sec {
                    continue;
                }
                let key = premise.get_slice(0, 2);
                if !shown.contains(&key)? {
                    if let Some(found) = cell.get_item(&key)? {
                        shown.add(&key)?;
                        todo.push(found.as_ptr());
                        owned_todo.push(found);
                    }
                }
            }
        }
    }
    drop(owned_todo);

    let more = PyDict::new(py);
    let rest = PyDict::new(py);
    let mut has_more = false;
    let mut more_sids: Vec<Bound<'py, PyAny>> = Vec::new();
    for key in shown.iter() {
        if !listed_keys.contains(&key)? {
            let tup = key.cast_into::<PyTuple>()?;
            let sid = tup.get_item(0)?;
            let pid = tup.get_item(1)?;
            match more.get_item(&sid)? {
                Some(set) => set.cast_into::<pyo3::types::PySet>()?.add(&pid)?,
                None => {
                    let set = pyo3::types::PySet::empty(py)?;
                    set.add(&pid)?;
                    more.set_item(&sid, set)?;
                    rest.set_item(&sid, PyList::empty(py))?;
                    more_sids.push(sid);
                    has_more = true;
                }
            }
        }
    }

    if has_more {
        // Fast path: `all_facts(c)` lays out `fact_cells` as `n_spaces` contiguous blocks of
        // `n_sec` cells in `spaces` order. Verify each needed space's block boundaries; fall back
        // to scanning all `fact_cells` if the layout differs.
        let mut fast_ok = n_sec > 0 && fact_cells.len() == n_spaces * n_sec;
        if fast_ok {
            for sid in &more_sids {
                let s_idx = space_idx_by_ptr.get(&(sid.as_ptr() as usize)).copied().or_else(|| {
                    sid.cast::<PyString>()
                        .ok()
                        .and_then(|s| s.to_str().ok())
                        .and_then(|st| space_idx_by_str.get(st).copied())
                });
                let Some(s_idx) = s_idx else {
                    fast_ok = false;
                    break;
                };
                let start = s_idx * n_sec;
                let end = start + n_sec;
                let first_s = fact_cells.get_item(start)?.getattr(space_attr)?;
                let last_s = fact_cells.get_item(end - 1)?.getattr(space_attr)?;
                if !first_s.eq(sid)? || !last_s.eq(sid)? {
                    fast_ok = false;
                    break;
                }
                let pids = more.get_item(sid)?.unwrap().cast_into::<pyo3::types::PySet>()?;
                let lst = rest.get_item(sid)?.unwrap().cast_into::<PyList>()?;
                let mut found_in_block = 0usize;
                let want = pids.len();
                for i in start..end {
                    let x = fact_cells.get_item(i)?;
                    let x_sid = x.getattr(space_attr)?;
                    if !x_sid.is(sid) && !x_sid.eq(sid)? {
                        fast_ok = false;
                        break;
                    }
                    if pids.contains(x.getattr(prop_attr)?)? {
                        lst.append(&x)?;
                        found_in_block += 1;
                    }
                }
                if !fast_ok || found_in_block != want {
                    fast_ok = false;
                    break;
                }
            }
        }
        if !fast_ok {
            for sid in &more_sids {
                rest.set_item(sid, PyList::empty(py))?;
            }
            for x in fact_cells.iter() {
                let sid = x.getattr(space_attr)?;
                if let Some(pids) = more.get_item(&sid)? {
                    if pids.cast_into::<pyo3::types::PySet>()?.contains(x.getattr(prop_attr)?)? {
                        if let Some(lst) = rest.get_item(&sid)? {
                            lst.cast_into::<PyList>()?.append(&x)?;
                        }
                    }
                }
            }
        }
    }

    let shown_facts = PyDict::new(py);
    let shown_fact_keys = pyo3::types::PySet::empty(py)?;
    for sid in spaces.iter() {
        let listed = listed_facts
            .get_item(&sid)?
            .unwrap()
            .cast_into::<PyList>()?;
        if let Some(rest_lst) = rest.get_item(&sid)? {
            let mut ids: rustc_hash::FxHashSet<usize> =
                rustc_hash::FxHashSet::with_capacity_and_hasher(listed.len(), Default::default());
            let combined = PyList::empty(py);
            for x in listed.iter() {
                ids.insert(x.as_ptr() as usize);
                combined.append(&x)?;
                shown_fact_keys.add(PyTuple::new(py, [&sid, &x.getattr(prop_attr)?])?)?;
            }
            for x in rest_lst.cast_into::<PyList>()?.iter() {
                if !ids.contains(&(x.as_ptr() as usize)) {
                    combined.append(&x)?;
                    shown_fact_keys.add(PyTuple::new(py, [&sid, &x.getattr(prop_attr)?])?)?;
                }
            }
            shown_facts.set_item(&sid, combined)?;
        } else {
            let copied = PyList::empty(py);
            for x in listed.iter() {
                copied.append(&x)?;
                shown_fact_keys.add(PyTuple::new(py, [&sid, &x.getattr(prop_attr)?])?)?;
            }
            shown_facts.set_item(&sid, copied)?;
        }
    }

    Ok((listed_facts, shown_facts, shown_fact_keys))
}
