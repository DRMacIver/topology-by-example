//! The cells of a space's row (`content.grid`, `content.facts`): what the Python loops over the
//! properties make, one `Cell` for each, from the space's value files, the derivations of its
//! row and its derived cases.

use pyo3::exceptions::PyValueError;
use pyo3::ffi;
use pyo3::prelude::*;
use pyo3::types::{PyBool, PyDict, PyList, PySet, PyString, PyTuple};
use rustc_hash::{FxHashMap, FxHashSet};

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
#[pyo3(signature = (cell, fields, space, pids, values, derivations, cases, only, member, facts, names, shared_empty=false))]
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
    shared_empty: bool,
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
    let shared_sources = if shared_empty { Some(PyDict::new(py).into_any()) } else { None };
    let shared_flags = if shared_empty { Some(PyList::empty(py).into_any()) } else { None };
    let any_values = !values.is_empty();
    let any_only = only.len()? != 0;
    let any_cases = !cases.is_empty();
    let mut val_slots: Option<Option<Slots>> = None;
    let mut deriv_slots: Option<Option<Slots>> = None;
    let read_slot = |slots_opt: &mut Option<Option<Slots>>,
                     obj: &Bound<'py, PyAny>,
                     attr_names: &[Bound<'py, PyString>],
                     idx: usize|
     -> PyResult<Bound<'py, PyAny>> {
        let slots = slots_opt.get_or_insert_with(|| {
            let tp = unsafe { Bound::from_borrowed_ptr(py, ffi::Py_TYPE(obj.as_ptr()) as *mut ffi::PyObject) };
            Slots::of_read(&tp, attr_names)
        });
        if let Some(s) = slots {
            if s.matches_ptr(obj.as_ptr()) {
                let ptr = unsafe { s.read_ptr_unchecked(obj.as_ptr(), idx) };
                if !ptr.is_null() {
                    return Ok(unsafe { Bound::from_borrowed_ptr(py, ptr) });
                }
            }
        }
        obj.getattr(&attr_names[idx])
    };
    let val_attrs = [value_attr.clone(), status_attr.clone(), problem_attr.clone()];
    let deriv_attrs = [value_attr.clone(), status_attr.clone()];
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
            let value = read_slot(&mut val_slots, v, &val_attrs, 0)?;
            independent = value.as_ptr() == name_independent.as_ptr() || value.eq(name_independent)?;
            recorded_unknown = !independent
                && (value.as_ptr() == name_unknown.as_ptr() || value.eq(name_unknown)?);
        }
        let derived = if v.is_none() && d.is_none() && any_cases { cases.get_item(&pid)? } else { None };
        let derived: Option<(Bound<'py, PyAny>, Bound<'py, PyAny>)> = match derived {
            Some(x) => Some(x.extract()?),
            None => None,
        };
        let in_only = |pid: &Bound<'py, PyAny>| -> PyResult<bool> { Ok(any_only && only.contains(pid)?) };
        let d_any = d.as_ref().unwrap_or(&none);
        if facts {
            if !independent && d.is_none() && derived.is_none() && !recorded_unknown {
                continue;
            }
            let owned_sources;
            let empty_sources = match &shared_sources {
                Some(s) => s,
                None => {
                    owned_sources = PyDict::new(py).into_any();
                    &owned_sources
                }
            };
            let owned_flags;
            let empty_flags = match &shared_flags {
                Some(f) => f,
                None => {
                    owned_flags = PyList::empty(py).into_any();
                    &owned_flags
                }
            };
            let (group, made) = if independent {
                let status = read_slot(&mut val_slots, v.as_ref().unwrap(), &val_attrs, 1)?;
                (2, make([&space, &pid, name_independent, &status, d_any, &no, empty_sources, empty_flags, &none,
                          flag(member), &no_cases])?)
            } else if let Some(d) = &d {
                let truth = read_slot(&mut deriv_slots, d, &deriv_attrs, 0)?.is_truthy()?;
                let status = read_slot(&mut deriv_slots, d, &deriv_attrs, 1)?;
                (if truth { 0 } else { 1 },
                 make([&space, &pid, if truth { name_true } else { name_false }, &status, d, &no, empty_sources,
                       empty_flags, &none, flag(in_only(&pid)?), &no_cases])?)
            } else if let Some((derived, status)) = &derived {
                (2, make([&space, &pid, name_independent, status, &none, &no, empty_sources, empty_flags, &none,
                          flag(member), derived])?)
            } else {
                let problem = read_slot(&mut val_slots, v.as_ref().unwrap(), &val_attrs, 2)?;
                (3, make([&space, &pid, name_unknown, &none, &none, &yes, empty_sources, empty_flags, &problem, &no,
                          &no_cases])?)
            };
            groups[group].push(made);
            continue;
        }
        let owned_sources;
        let empty_sources = match &shared_sources {
            Some(s) => s,
            None => {
                owned_sources = PyDict::new(py).into_any();
                &owned_sources
            }
        };
        let owned_flags;
        let empty_flags = match &shared_flags {
            Some(f) => f,
            None => {
                owned_flags = PyList::empty(py).into_any();
                &owned_flags
            }
        };
        let (value, status, known) = if independent {
            (name_independent, read_slot(&mut val_slots, v.as_ref().unwrap(), &val_attrs, 1)?, true)
        } else if let Some((_, status)) = &derived {
            (name_independent, status.clone(), true)
        } else if let Some(d) = &d {
            let truth = read_slot(&mut deriv_slots, d, &deriv_attrs, 0)?.is_truthy()?;
            (if truth { name_true } else { name_false }, read_slot(&mut deriv_slots, d, &deriv_attrs, 1)?, true)
        } else {
            (name_unknown, none.clone(), false)
        };
        let problem = if recorded_unknown {
            read_slot(&mut val_slots, v.as_ref().unwrap(), &val_attrs, 2)?
        } else {
            none.clone()
        };
        let witness_only = member && known && (d.is_none() || in_only(&pid)?);
        let derived = derived.as_ref().map_or(&no_cases, |x| &x.0);
        out.push(make([&space, &pid, value, &status, d_any, flag(recorded_unknown), empty_sources, empty_flags,
                       &problem, flag(witness_only), derived])?);
    }
    if facts {
        out = groups.into_iter().flatten().collect();
    }
    PyList::new(py, out)
}

#[inline]
fn make_pair<'py>(py: Python<'py>, a: *mut ffi::PyObject, b: *mut ffi::PyObject) -> PyResult<Bound<'py, PyTuple>> {
    unsafe {
        let tup = ffi::PyTuple_New(2);
        if tup.is_null() {
            return Err(PyErr::fetch(py));
        }
        ffi::Py_INCREF(a);
        ffi::Py_INCREF(b);
        ffi::PyTuple_SET_ITEM(tup, 0, a);
        ffi::PyTuple_SET_ITEM(tup, 1, b);
        Ok(Bound::from_owned_ptr(py, tup).cast_into_unchecked::<PyTuple>())
    }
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
    shown: Bound<'py, PySet>,
    cell: Bound<'py, PyDict>,
    secondary: Bound<'py, PyAny>,
) -> PyResult<()> {
    let (derivation, theorem, premises) =
        (pyo3::intern!(py, "derivation"), pyo3::intern!(py, "theorem"), pyo3::intern!(py, "premises"));
    let cell_attrs = [derivation.clone()];
    let deriv_attrs = [theorem.clone(), premises.clone()];
    let mut cell_slots: Option<Option<Slots>> = None;
    let mut deriv_slots: Option<Option<Slots>> = None;
    let ptr_none = unsafe { ffi::Py_None() };
    let mut sec_ptrs: FxHashSet<usize> = FxHashSet::default();
    let mut non_sec_ptrs: FxHashSet<usize> = FxHashSet::default();
    if let Ok(sec_set) = secondary.cast::<PySet>() {
        sec_ptrs.reserve(sec_set.len());
        for item in sec_set.iter() {
            sec_ptrs.insert(item.as_ptr() as usize);
        }
    }
    let mut todo = todo;
    while let Some(x) = todo.pop() {
        let x_ptr = x.as_ptr();
        let cs = cell_slots.get_or_insert_with(|| {
            let tp = unsafe { Bound::from_borrowed_ptr(py, ffi::Py_TYPE(x_ptr) as *mut ffi::PyObject) };
            Slots::of_read(&tp, &cell_attrs)
        });
        let (d_owned, d_ptr, used_cell_slots);
        if let Some(s) = cs {
            if s.matches_ptr(x_ptr) {
                let p = unsafe { s.read_ptr_unchecked(x_ptr, 0) };
                if !p.is_null() {
                    d_ptr = p;
                    d_owned = None;
                    used_cell_slots = true;
                } else {
                    let obj = x.getattr(derivation)?;
                    d_ptr = obj.as_ptr();
                    d_owned = Some(obj);
                    used_cell_slots = false;
                }
            } else {
                let obj = x.getattr(derivation)?;
                d_ptr = obj.as_ptr();
                d_owned = Some(obj);
                used_cell_slots = false;
            }
        } else {
            let obj = x.getattr(derivation)?;
            d_ptr = obj.as_ptr();
            d_owned = Some(obj);
            used_cell_slots = false;
        }
        if d_ptr == ptr_none {
            continue;
        }
        let ds = deriv_slots.get_or_insert_with(|| {
            let tp = unsafe { Bound::from_borrowed_ptr(py, ffi::Py_TYPE(d_ptr) as *mut ffi::PyObject) };
            Slots::of_read(&tp, &deriv_attrs)
        });
        let (thm_owned, thm_ptr, prem_owned, prem_ptr, used_slots);
        if let Some(s) = ds {
            if s.matches_ptr(d_ptr) {
                let tp = unsafe { s.read_ptr_unchecked(d_ptr, 0) };
                let pp = unsafe { s.read_ptr_unchecked(d_ptr, 1) };
                if !tp.is_null() && !pp.is_null() {
                    thm_ptr = tp;
                    prem_ptr = pp;
                    thm_owned = None;
                    prem_owned = None;
                    used_slots = used_cell_slots;
                } else {
                    let d_ref = match &d_owned {
                        Some(o) => o.clone(),
                        None => unsafe { Bound::from_borrowed_ptr(py, d_ptr) },
                    };
                    let t_obj = d_ref.getattr(theorem)?;
                    let p_obj = d_ref.getattr(premises)?;
                    thm_ptr = t_obj.as_ptr();
                    prem_ptr = p_obj.as_ptr();
                    thm_owned = Some(t_obj);
                    prem_owned = Some(p_obj);
                    used_slots = false;
                }
            } else {
                let d_ref = match &d_owned {
                    Some(o) => o.clone(),
                    None => unsafe { Bound::from_borrowed_ptr(py, d_ptr) },
                };
                let t_obj = d_ref.getattr(theorem)?;
                let p_obj = d_ref.getattr(premises)?;
                thm_ptr = t_obj.as_ptr();
                prem_ptr = p_obj.as_ptr();
                thm_owned = Some(t_obj);
                prem_owned = Some(p_obj);
                used_slots = false;
            }
        } else {
            let d_ref = match &d_owned {
                Some(o) => o.clone(),
                None => unsafe { Bound::from_borrowed_ptr(py, d_ptr) },
            };
            let t_obj = d_ref.getattr(theorem)?;
            let p_obj = d_ref.getattr(premises)?;
            thm_ptr = t_obj.as_ptr();
            prem_ptr = p_obj.as_ptr();
            thm_owned = Some(t_obj);
            prem_owned = Some(p_obj);
            used_slots = false;
        }
        let _ = thm_owned;
        if thm_ptr == ptr_none {
            continue;
        }
        if unsafe { ffi::PyTuple_CheckExact(prem_ptr) != 0 } {
            let plen = unsafe { ffi::PyTuple_GET_SIZE(prem_ptr) };
            for j in 0..plen {
                let item = unsafe { ffi::PyTuple_GET_ITEM(prem_ptr, j) };
                if unsafe { ffi::PyTuple_CheckExact(item) != 0 && ffi::PyTuple_GET_SIZE(item) >= 2 } {
                    let pid_ptr = unsafe { ffi::PyTuple_GET_ITEM(item, 1) };
                    let p_addr = pid_ptr as usize;
                    if !sec_ptrs.contains(&p_addr) {
                        if non_sec_ptrs.contains(&p_addr) {
                            continue;
                        }
                        let pid_ref = unsafe { Bound::from_borrowed_ptr(py, pid_ptr) };
                        if !secondary.contains(&pid_ref)? {
                            if used_slots {
                                non_sec_ptrs.insert(p_addr);
                            }
                            continue;
                        }
                        if used_slots {
                            sec_ptrs.insert(p_addr);
                        }
                    }
                    let sid_ptr = unsafe { ffi::PyTuple_GET_ITEM(item, 0) };
                    let key = make_pair(py, sid_ptr, pid_ptr)?;
                    if !shown.contains(&key)? {
                        if let Some(found) = cell.get_item(&key)? {
                            shown.add(&key)?;
                            todo.push(found);
                        }
                    }
                } else {
                    let premise = unsafe { Bound::from_borrowed_ptr(py, item) }.cast_into::<PyTuple>()?;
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
        } else {
            let prem_ref = match &prem_owned {
                Some(o) => o.clone(),
                None => unsafe { Bound::from_borrowed_ptr(py, prem_ptr) },
            };
            for premise in prem_ref.try_iter()? {
                let premise = premise?.cast_into::<PyTuple>()?;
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
    secondary: Bound<'py, PySet>,
    extra_keys: Bound<'py, PyList>,
) -> PyResult<(Bound<'py, PyDict>, Bound<'py, PyDict>, Bound<'py, PySet>)> {
    let space_attr = pyo3::intern!(py, "space");
    let prop_attr = pyo3::intern!(py, "property");
    let value_attr = pyo3::intern!(py, "value");
    let rec_unk_attr = pyo3::intern!(py, "recorded_unknown");
    let problem_attr = pyo3::intern!(py, "problem");
    let derivation_attr = pyo3::intern!(py, "derivation");
    let theorem_attr = pyo3::intern!(py, "theorem");
    let premises_attr = pyo3::intern!(py, "premises");

    let ptr_true = pyo3::intern!(py, "true").as_ptr();
    let ptr_false = pyo3::intern!(py, "false").as_ptr();
    let ptr_indep = pyo3::intern!(py, "independent").as_ptr();
    let ptr_unknown = pyo3::intern!(py, "unknown").as_ptr();
    let ptr_none = unsafe { ffi::Py_None() };
    let ptr_py_true = unsafe { ffi::Py_True() };
    let ptr_py_false = unsafe { ffi::Py_False() };

    let cell_attrs = [
        space_attr.clone(),
        prop_attr.clone(),
        value_attr.clone(),
        rec_unk_attr.clone(),
        problem_attr.clone(),
        derivation_attr.clone(),
    ];
    let deriv_attrs = [theorem_attr.clone(), premises_attr.clone()];

    // Inspect the Cell class once from the first available cell.
    let cell_slots: Option<Slots> = {
        let sample = if !fact_cells.is_empty() {
            Some(unsafe { ffi::PyList_GET_ITEM(fact_cells.as_ptr(), 0) })
        } else if !cells.is_empty() {
            Some(unsafe { ffi::PyList_GET_ITEM(cells.as_ptr(), 0) })
        } else {
            None
        };
        sample.and_then(|p| {
            let tp = unsafe { Bound::from_borrowed_ptr(py, ffi::Py_TYPE(p) as *mut ffi::PyObject) };
            Slots::of_read(&tp, &cell_attrs)
        })
    };
    let mut deriv_slots: Option<Option<Slots>> = None;

    let listed_facts = PyDict::new(py);
    let shown_fact_keys = PySet::empty(py)?;
    let shown_fallback = PySet::empty(py)?;
    let n_spaces = spaces.len();
    let mut listed_lists: Vec<*mut ffi::PyObject> = Vec::with_capacity(n_spaces);
    let mut listed_by_ptr: FxHashMap<usize, *mut ffi::PyObject> =
        FxHashMap::with_capacity_and_hasher(n_spaces, Default::default());
    let mut space_idx_by_ptr: FxHashMap<usize, usize> =
        FxHashMap::with_capacity_and_hasher(n_spaces, Default::default());
    let mut space_idx_by_str: FxHashMap<String, usize> =
        FxHashMap::with_capacity_and_hasher(n_spaces, Default::default());
    for (idx, sid) in spaces.iter().enumerate() {
        let lst = PyList::empty(py);
        let lst_ptr = lst.as_ptr();
        listed_facts.set_item(&sid, &lst)?;
        listed_lists.push(lst_ptr);
        listed_by_ptr.insert(sid.as_ptr() as usize, lst_ptr);
        space_idx_by_ptr.insert(sid.as_ptr() as usize, idx);
        if let Ok(s) = sid.cast::<PyString>() {
            if let Ok(st) = s.to_str() {
                space_idx_by_str.insert(st.to_owned(), idx);
            }
        }
    }

    let n_sec = secondary.len();
    let mut sec_ptrs: FxHashSet<usize> = FxHashSet::with_capacity_and_hasher(n_sec * 2, Default::default());
    let mut non_sec_ptrs: FxHashSet<usize> = FxHashSet::with_capacity_and_hasher(512, Default::default());
    for item in secondary.iter() {
        sec_ptrs.insert(item.as_ptr() as usize);
    }

    let mut shown_ptrs: FxHashSet<(usize, usize)> = FxHashSet::default();
    let mut worklist: Vec<Bound<'py, PyAny>> = Vec::new();
    let mut extra_shown: Vec<(Bound<'py, PyAny>, Bound<'py, PyAny>)> = Vec::new();

    // Helper: read theorem ptr of a derivation object (fast slot path + getattr fallback).
    let read_deriv_thm_none = |d_ptr: *mut ffi::PyObject,
                               deriv_slots: &mut Option<Option<Slots>>|
     -> PyResult<bool> {
        let ds = deriv_slots.get_or_insert_with(|| {
            let tp = unsafe { Bound::from_borrowed_ptr(py, ffi::Py_TYPE(d_ptr) as *mut ffi::PyObject) };
            Slots::of_read(&tp, &deriv_attrs)
        });
        if let Some(s) = ds {
            if s.matches_ptr(d_ptr) {
                let tp = unsafe { s.read_ptr_unchecked(d_ptr, 0) };
                if !tp.is_null() {
                    return Ok(tp == ptr_none);
                }
            }
        }
        let d_ref = unsafe { Bound::from_borrowed_ptr(py, d_ptr) };
        Ok(d_ref.getattr(theorem_attr)?.is_none())
    };

    // Step 1: filter `fact_cells` into `listed_facts` and populate `shown_fact_keys` + `shown_ptrs`.
    let n_fact_cells = unsafe { ffi::PyList_GET_SIZE(fact_cells.as_ptr()) };
    for i in 0..n_fact_cells {
        let x_ptr = unsafe { ffi::PyList_GET_ITEM(fact_cells.as_ptr(), i) };
        let used_cs = cell_slots.as_ref().is_some_and(|s| s.matches_ptr(x_ptr));
        let is_listed = if used_cs {
            let cs = cell_slots.as_ref().unwrap();
            let val_ptr = unsafe { cs.read_ptr_unchecked(x_ptr, 2) };
            if val_ptr == ptr_true || val_ptr == ptr_indep {
                true
            } else if val_ptr == ptr_false {
                let d_ptr = unsafe { cs.read_ptr_unchecked(x_ptr, 5) };
                if d_ptr.is_null() || d_ptr == ptr_none {
                    false
                } else {
                    read_deriv_thm_none(d_ptr, &mut deriv_slots)?
                }
            } else if val_ptr == ptr_unknown {
                let rec_ptr = unsafe { cs.read_ptr_unchecked(x_ptr, 3) };
                let rec_truth = if rec_ptr == ptr_py_true {
                    true
                } else if rec_ptr == ptr_py_false || rec_ptr == ptr_none {
                    false
                } else if !rec_ptr.is_null() {
                    unsafe { Bound::from_borrowed_ptr(py, rec_ptr) }.is_truthy()?
                } else {
                    unsafe { Bound::from_borrowed_ptr(py, x_ptr) }.getattr(rec_unk_attr)?.is_truthy()?
                };
                if rec_truth {
                    let prob_ptr = unsafe { cs.read_ptr_unchecked(x_ptr, 4) };
                    if !prob_ptr.is_null() {
                        prob_ptr != ptr_none
                    } else {
                        !unsafe { Bound::from_borrowed_ptr(py, x_ptr) }.getattr(problem_attr)?.is_none()
                    }
                } else {
                    false
                }
            } else {
                let x = unsafe { Bound::from_borrowed_ptr(py, x_ptr) };
                let val = if !val_ptr.is_null() {
                    unsafe { Bound::from_borrowed_ptr(py, val_ptr) }
                } else {
                    x.getattr(value_attr)?
                };
                match val.cast::<PyString>().ok().and_then(|s| s.to_str().ok()) {
                    Some("true" | "independent") => true,
                    Some("unknown") => x.getattr(rec_unk_attr)?.is_truthy()? && !x.getattr(problem_attr)?.is_none(),
                    Some("false") => {
                        let d = x.getattr(derivation_attr)?;
                        !d.is_none() && d.getattr(theorem_attr)?.is_none()
                    }
                    _ => false,
                }
            }
        } else {
            let x = unsafe { Bound::from_borrowed_ptr(py, x_ptr) };
            let val = x.getattr(value_attr)?;
            match val.cast::<PyString>().ok().and_then(|s| s.to_str().ok()) {
                Some("true" | "independent") => true,
                Some("unknown") => x.getattr(rec_unk_attr)?.is_truthy()? && !x.getattr(problem_attr)?.is_none(),
                Some("false") => {
                    let d = x.getattr(derivation_attr)?;
                    !d.is_none() && d.getattr(theorem_attr)?.is_none()
                }
                _ => false,
            }
        };

        if is_listed {
            let (sid_owned, sid_ptr, pid_owned, pid_ptr);
            if used_cs {
                let cs = cell_slots.as_ref().unwrap();
                let sp = unsafe { cs.read_ptr_unchecked(x_ptr, 0) };
                let pp = unsafe { cs.read_ptr_unchecked(x_ptr, 1) };
                if !sp.is_null() && !pp.is_null() {
                    sid_ptr = sp;
                    pid_ptr = pp;
                    sid_owned = None;
                    pid_owned = None;
                } else {
                    let x = unsafe { Bound::from_borrowed_ptr(py, x_ptr) };
                    let s = x.getattr(space_attr)?;
                    let p = x.getattr(prop_attr)?;
                    sid_ptr = s.as_ptr();
                    pid_ptr = p.as_ptr();
                    sid_owned = Some(s);
                    pid_owned = Some(p);
                }
            } else {
                let x = unsafe { Bound::from_borrowed_ptr(py, x_ptr) };
                let s = x.getattr(space_attr)?;
                let p = x.getattr(prop_attr)?;
                sid_ptr = s.as_ptr();
                pid_ptr = p.as_ptr();
                sid_owned = Some(s);
                pid_owned = Some(p);
            }
            let _ = (&sid_owned, &pid_owned);
            let mut in_spaces = false;
            if let Some(&lst_ptr) = listed_by_ptr.get(&(sid_ptr as usize)) {
                if unsafe { ffi::PyList_Append(lst_ptr, x_ptr) } < 0 {
                    return Err(PyErr::fetch(py));
                }
                in_spaces = true;
            } else {
                let sid_ref = unsafe { Bound::from_borrowed_ptr(py, sid_ptr) };
                if let Some(lst) = listed_facts.get_item(&sid_ref)? {
                    if unsafe { ffi::PyList_Append(lst.as_ptr(), x_ptr) } < 0 {
                        return Err(PyErr::fetch(py));
                    }
                    in_spaces = true;
                } else {
                    worklist.push(unsafe { Bound::from_borrowed_ptr(py, x_ptr) });
                }
            }
            shown_ptrs.insert((sid_ptr as usize, pid_ptr as usize));
            let key = make_pair(py, sid_ptr, pid_ptr)?;
            if in_spaces {
                if unsafe { ffi::PySet_Add(shown_fact_keys.as_ptr(), key.as_ptr()) } < 0 {
                    return Err(PyErr::fetch(py));
                }
            } else {
                shown_fallback.add(&key)?;
            }
        }
    }

    // Step 2: seed `extra_keys`.
    for key in extra_keys.iter() {
        let mut already = false;
        let k_ptr = key.as_ptr();
        let mut pair_ptrs: Option<(usize, usize)> = None;
        if unsafe { ffi::PyTuple_CheckExact(k_ptr) != 0 && ffi::PyTuple_GET_SIZE(k_ptr) == 2 } {
            let s_addr = unsafe { ffi::PyTuple_GET_ITEM(k_ptr, 0) } as usize;
            let p_addr = unsafe { ffi::PyTuple_GET_ITEM(k_ptr, 1) } as usize;
            pair_ptrs = Some((s_addr, p_addr));
            if shown_ptrs.contains(&(s_addr, p_addr)) {
                already = true;
            }
        }
        if !already && !shown_fact_keys.contains(&key)? && !shown_fallback.contains(&key)? {
            if let Some(found) = cell.get_item(&key)? {
                if let Some(pp) = pair_ptrs {
                    shown_ptrs.insert(pp);
                }
                shown_fallback.add(&key)?;
                let tup = key.cast::<PyTuple>()?;
                extra_shown.push((tup.get_item(0)?, tup.get_item(1)?));
                worklist.push(found);
            }
        }
    }

    // Step 3: closure across `cells`, every listed cell, and newly discovered `worklist` cells.
    let mut visit_cell = |x_ptr: *mut ffi::PyObject,
                          worklist: &mut Vec<Bound<'py, PyAny>>|
     -> PyResult<()> {
        let used_cs = cell_slots.as_ref().is_some_and(|s| s.matches_ptr(x_ptr));
        let (d_owned, d_ptr);
        if used_cs {
            let p = unsafe { cell_slots.as_ref().unwrap().read_ptr_unchecked(x_ptr, 5) };
            if !p.is_null() {
                d_ptr = p;
                d_owned = None;
            } else {
                let obj = unsafe { Bound::from_borrowed_ptr(py, x_ptr) }.getattr(derivation_attr)?;
                d_ptr = obj.as_ptr();
                d_owned = Some(obj);
            }
        } else {
            let obj = unsafe { Bound::from_borrowed_ptr(py, x_ptr) }.getattr(derivation_attr)?;
            d_ptr = obj.as_ptr();
            d_owned = Some(obj);
        }
        if d_ptr == ptr_none {
            return Ok(());
        }
        let ds = deriv_slots.get_or_insert_with(|| {
            let tp = unsafe { Bound::from_borrowed_ptr(py, ffi::Py_TYPE(d_ptr) as *mut ffi::PyObject) };
            Slots::of_read(&tp, &deriv_attrs)
        });
        let (thm_owned, thm_ptr, prem_owned, prem_ptr, used_slots);
        if let Some(s) = ds {
            if s.matches_ptr(d_ptr) {
                let tp = unsafe { s.read_ptr_unchecked(d_ptr, 0) };
                let pp = unsafe { s.read_ptr_unchecked(d_ptr, 1) };
                if !tp.is_null() && !pp.is_null() {
                    thm_ptr = tp;
                    prem_ptr = pp;
                    thm_owned = None;
                    prem_owned = None;
                    used_slots = used_cs;
                } else {
                    let d_ref = match &d_owned {
                        Some(o) => o.clone(),
                        None => unsafe { Bound::from_borrowed_ptr(py, d_ptr) },
                    };
                    let t_obj = d_ref.getattr(theorem_attr)?;
                    let p_obj = d_ref.getattr(premises_attr)?;
                    thm_ptr = t_obj.as_ptr();
                    prem_ptr = p_obj.as_ptr();
                    thm_owned = Some(t_obj);
                    prem_owned = Some(p_obj);
                    used_slots = false;
                }
            } else {
                let d_ref = match &d_owned {
                    Some(o) => o.clone(),
                    None => unsafe { Bound::from_borrowed_ptr(py, d_ptr) },
                };
                let t_obj = d_ref.getattr(theorem_attr)?;
                let p_obj = d_ref.getattr(premises_attr)?;
                thm_ptr = t_obj.as_ptr();
                prem_ptr = p_obj.as_ptr();
                thm_owned = Some(t_obj);
                prem_owned = Some(p_obj);
                used_slots = false;
            }
        } else {
            let d_ref = match &d_owned {
                Some(o) => o.clone(),
                None => unsafe { Bound::from_borrowed_ptr(py, d_ptr) },
            };
            let t_obj = d_ref.getattr(theorem_attr)?;
            let p_obj = d_ref.getattr(premises_attr)?;
            thm_ptr = t_obj.as_ptr();
            prem_ptr = p_obj.as_ptr();
            thm_owned = Some(t_obj);
            prem_owned = Some(p_obj);
            used_slots = false;
        }
        let _ = thm_owned;
        if thm_ptr == ptr_none {
            return Ok(());
        }
        if unsafe { ffi::PyTuple_CheckExact(prem_ptr) != 0 } {
            let plen = unsafe { ffi::PyTuple_GET_SIZE(prem_ptr) };
            for j in 0..plen {
                let item = unsafe { ffi::PyTuple_GET_ITEM(prem_ptr, j) };
                if unsafe { ffi::PyTuple_CheckExact(item) != 0 && ffi::PyTuple_GET_SIZE(item) >= 2 } {
                    let pid_ptr = unsafe { ffi::PyTuple_GET_ITEM(item, 1) };
                    let p_addr = pid_ptr as usize;
                    if !sec_ptrs.contains(&p_addr) {
                        if non_sec_ptrs.contains(&p_addr) {
                            continue;
                        }
                        let pid_ref = unsafe { Bound::from_borrowed_ptr(py, pid_ptr) };
                        if !secondary.contains(&pid_ref)? {
                            if used_slots {
                                non_sec_ptrs.insert(p_addr);
                            }
                            continue;
                        }
                        if used_slots {
                            sec_ptrs.insert(p_addr);
                        }
                    }
                    let sid_ptr = unsafe { ffi::PyTuple_GET_ITEM(item, 0) };
                    let s_addr = sid_ptr as usize;
                    if shown_ptrs.contains(&(s_addr, p_addr)) {
                        continue;
                    }
                    let key = make_pair(py, sid_ptr, pid_ptr)?;
                    if !shown_fact_keys.contains(&key)? && !shown_fallback.contains(&key)? {
                        if let Some(found) = cell.get_item(&key)? {
                            shown_ptrs.insert((s_addr, p_addr));
                            shown_fallback.add(&key)?;
                            extra_shown.push((
                                unsafe { Bound::from_borrowed_ptr(py, sid_ptr) },
                                unsafe { Bound::from_borrowed_ptr(py, pid_ptr) },
                            ));
                            worklist.push(found);
                        }
                    } else if used_slots {
                        shown_ptrs.insert((s_addr, p_addr));
                    }
                } else {
                    let premise = unsafe { Bound::from_borrowed_ptr(py, item) }.cast_into::<PyTuple>()?;
                    if !secondary.contains(premise.get_item(1)?)? {
                        continue;
                    }
                    let key = premise.get_slice(0, 2);
                    if !shown_fact_keys.contains(&key)? && !shown_fallback.contains(&key)? {
                        if let Some(found) = cell.get_item(&key)? {
                            shown_fallback.add(&key)?;
                            extra_shown.push((key.get_item(0)?, key.get_item(1)?));
                            worklist.push(found);
                        }
                    }
                }
            }
        } else {
            let prem_ref = match &prem_owned {
                Some(o) => o.clone(),
                None => unsafe { Bound::from_borrowed_ptr(py, prem_ptr) },
            };
            for premise in prem_ref.try_iter()? {
                let premise = premise?.cast_into::<PyTuple>()?;
                if !secondary.contains(premise.get_item(1)?)? {
                    continue;
                }
                let key = premise.get_slice(0, 2);
                if !shown_fact_keys.contains(&key)? && !shown_fallback.contains(&key)? {
                    if let Some(found) = cell.get_item(&key)? {
                        shown_fallback.add(&key)?;
                        extra_shown.push((key.get_item(0)?, key.get_item(1)?));
                        worklist.push(found);
                    }
                }
            }
        }
        Ok(())
    };

    let n_cells = unsafe { ffi::PyList_GET_SIZE(cells.as_ptr()) };
    for i in 0..n_cells {
        let x_ptr = unsafe { ffi::PyList_GET_ITEM(cells.as_ptr(), i) };
        visit_cell(x_ptr, &mut worklist)?;
    }
    for &lst_ptr in &listed_lists {
        let llen = unsafe { ffi::PyList_GET_SIZE(lst_ptr) };
        for i in 0..llen {
            let x_ptr = unsafe { ffi::PyList_GET_ITEM(lst_ptr, i) };
            visit_cell(x_ptr, &mut worklist)?;
        }
    }
    while let Some(found) = worklist.pop() {
        visit_cell(found.as_ptr(), &mut worklist)?;
    }

    // Step 4: locate non-listed shown facts (`extra_shown`) in `fact_cells` in original order.
    let more = PyDict::new(py);
    let rest = PyDict::new(py);
    let mut has_more = false;
    let mut more_sids: Vec<Bound<'py, PyAny>> = Vec::new();
    for (sid, pid) in extra_shown {
        match more.get_item(&sid)? {
            Some(set) => set.cast_into::<PySet>()?.add(&pid)?,
            None => {
                let set = PySet::empty(py)?;
                set.add(&pid)?;
                more.set_item(&sid, set)?;
                rest.set_item(&sid, PyList::empty(py))?;
                more_sids.push(sid);
                has_more = true;
            }
        }
    }

    let read_cell_sp = |x_ptr: *mut ffi::PyObject| -> PyResult<(Bound<'py, PyAny>, Bound<'py, PyAny>)> {
        if let Some(cs) = &cell_slots {
            if cs.matches_ptr(x_ptr) {
                let sp = unsafe { cs.read_ptr_unchecked(x_ptr, 0) };
                let pp = unsafe { cs.read_ptr_unchecked(x_ptr, 1) };
                if !sp.is_null() && !pp.is_null() {
                    return Ok((
                        unsafe { Bound::from_borrowed_ptr(py, sp) },
                        unsafe { Bound::from_borrowed_ptr(py, pp) },
                    ));
                }
            }
        }
        let x = unsafe { Bound::from_borrowed_ptr(py, x_ptr) };
        Ok((x.getattr(space_attr)?, x.getattr(prop_attr)?))
    };

    if has_more {
        let mut fast_ok = n_sec > 0 && (n_fact_cells as usize) == n_spaces * n_sec;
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
                let (first_s, _) = read_cell_sp(unsafe { ffi::PyList_GET_ITEM(fact_cells.as_ptr(), start as isize) })?;
                let (last_s, _) = read_cell_sp(unsafe { ffi::PyList_GET_ITEM(fact_cells.as_ptr(), (end - 1) as isize) })?;
                if (!first_s.is(sid) && !first_s.eq(sid)?) || (!last_s.is(sid) && !last_s.eq(sid)?) {
                    fast_ok = false;
                    break;
                }
                let pids = more.get_item(sid)?.unwrap().cast_into::<PySet>()?;
                let lst = rest.get_item(sid)?.unwrap().cast_into::<PyList>()?;
                let mut found_in_block = 0usize;
                let want = pids.len();
                for i in start..end {
                    let x_ptr = unsafe { ffi::PyList_GET_ITEM(fact_cells.as_ptr(), i as isize) };
                    let (x_sid, x_pid) = read_cell_sp(x_ptr)?;
                    if !x_sid.is(sid) && !x_sid.eq(sid)? {
                        fast_ok = false;
                        break;
                    }
                    if pids.contains(&x_pid)? {
                        if unsafe { ffi::PyList_Append(lst.as_ptr(), x_ptr) } < 0 {
                            return Err(PyErr::fetch(py));
                        }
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
            for i in 0..n_fact_cells {
                let x_ptr = unsafe { ffi::PyList_GET_ITEM(fact_cells.as_ptr(), i) };
                let (sid, pid) = read_cell_sp(x_ptr)?;
                if let Some(pids) = more.get_item(&sid)? {
                    if pids.cast_into::<PySet>()?.contains(&pid)? {
                        if let Some(lst) = rest.get_item(&sid)? {
                            if unsafe { ffi::PyList_Append(lst.as_ptr(), x_ptr) } < 0 {
                                return Err(PyErr::fetch(py));
                            }
                        }
                    }
                }
            }
        }
    }

    // Step 5: assemble `shown_facts` (shallow C copy for spaces without extra premises).
    let shown_facts = PyDict::new(py);
    for (idx, sid) in spaces.iter().enumerate() {
        let listed_ptr = listed_lists[idx];
        if has_more {
            if let Some(rest_lst) = rest.get_item(&sid)? {
                let llen = unsafe { ffi::PyList_GET_SIZE(listed_ptr) };
                let mut ids: FxHashSet<usize> =
                    FxHashSet::with_capacity_and_hasher(llen as usize, Default::default());
                let combined_ptr = unsafe { ffi::PyList_GetSlice(listed_ptr, 0, llen) };
                if combined_ptr.is_null() {
                    return Err(PyErr::fetch(py));
                }
                let combined = unsafe { Bound::from_owned_ptr(py, combined_ptr) };
                for i in 0..llen {
                    ids.insert(unsafe { ffi::PyList_GET_ITEM(listed_ptr, i) } as usize);
                }
                let rest_py = rest_lst.cast_into::<PyList>()?;
                let rlen = unsafe { ffi::PyList_GET_SIZE(rest_py.as_ptr()) };
                for i in 0..rlen {
                    let x_ptr = unsafe { ffi::PyList_GET_ITEM(rest_py.as_ptr(), i) };
                    if !ids.contains(&(x_ptr as usize)) {
                        if unsafe { ffi::PyList_Append(combined.as_ptr(), x_ptr) } < 0 {
                            return Err(PyErr::fetch(py));
                        }
                        let (_, pid) = read_cell_sp(x_ptr)?;
                        let key = make_pair(py, sid.as_ptr(), pid.as_ptr())?;
                        if unsafe { ffi::PySet_Add(shown_fact_keys.as_ptr(), key.as_ptr()) } < 0 {
                            return Err(PyErr::fetch(py));
                        }
                    }
                }
                shown_facts.set_item(&sid, combined)?;
                continue;
            }
        }
        let llen = unsafe { ffi::PyList_GET_SIZE(listed_ptr) };
        let copied_ptr = unsafe { ffi::PyList_GetSlice(listed_ptr, 0, llen) };
        if copied_ptr.is_null() {
            return Err(PyErr::fetch(py));
        }
        let copied = unsafe { Bound::from_owned_ptr(py, copied_ptr) };
        shown_facts.set_item(&sid, copied)?;
    }

    Ok((listed_facts, shown_facts, shown_fact_keys))
}
