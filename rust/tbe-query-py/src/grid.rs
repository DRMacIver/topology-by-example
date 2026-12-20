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
