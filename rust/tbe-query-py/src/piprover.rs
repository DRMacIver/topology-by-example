//! Python bindings for `tbe_kernels::piprover`: forward chaining over π-Base's theorems
//! (`pibase.Prover`).

use pyo3::exceptions::PyValueError;
use pyo3::prelude::*;
use pyo3::types::{PyList, PyTuple};
use tbe_kernels::piprover::{Formula, Prover, Step};

/// A formula as Python gives it: an atom ``(property, value)``, or ``("and", [formulas])`` or
/// ``("or", [formulas])``.
fn formula(ob: &Bound<'_, PyAny>) -> PyResult<Formula> {
    let pair = ob.cast::<PyTuple>().map_err(|_| PyValueError::new_err("a formula is a pair"))?;
    if pair.len() != 2 {
        return Err(PyValueError::new_err("a formula is a pair"));
    }
    let (head, rest) = (pair.get_item(0)?, pair.get_item(1)?);
    if let Ok(op) = head.extract::<String>() {
        let subs = rest
            .cast::<PyList>()
            .map_err(|_| PyValueError::new_err("a conjunction or disjunction holds a list"))?
            .iter()
            .map(|s| formula(&s))
            .collect::<PyResult<Vec<_>>>()?;
        return match op.as_str() {
            "and" => Ok(Formula::And(subs)),
            "or" => Ok(Formula::Or(subs)),
            _ => Err(PyValueError::new_err("a compound formula is an and or an or")),
        };
    }
    Ok(Formula::Atom(head.extract()?, rest.extract()?))
}

/// The theorems of a π-Base snapshot, ready to deduce from (see `tbe_kernels::piprover`).
#[pyclass(name = "PiProver", module = "topology_by_example._query", frozen)]
pub struct PyPiProver {
    inner: Prover,
}

#[pymethods]
impl PyPiProver {
    /// ``theorems`` are ``(when, then)`` in the order they are applied, each side a formula:
    /// an atom ``(property, value)`` with the property a number, or ``("and", [formulas])`` or
    /// ``("or", [formulas])``.
    #[new]
    fn new(theorems: Vec<(Bound<'_, PyAny>, Bound<'_, PyAny>)>) -> PyResult<Self> {
        let theorems = theorems
            .iter()
            .map(|(when, then)| Ok((formula(when)?, formula(then)?)))
            .collect::<PyResult<Vec<_>>>()?;
        Ok(Self { inner: Prover::new(theorems) })
    }

    /// Deduce from the given values ``(property, value)``, each property once. Returns
    /// ``(derived, contradiction)``: the values derived in order, each ``(property, value,
    /// theorem, the properties it was applied to)`` with the theorem's index, and the
    /// contradiction that stopped the deduction as ``(theorem, properties)``, or ``None``.
    #[allow(clippy::type_complexity)]
    fn run(&self, py: Python<'_>, given: Vec<(u32, bool)>) -> PyResult<(Vec<Step>, Option<(u32, Vec<u32>)>)> {
        let mut seen = std::collections::HashSet::new();
        if !given.iter().all(|&(p, _)| seen.insert(p)) {
            return Err(PyValueError::new_err("a property is given twice"));
        }
        let d = py.detach(|| self.inner.run(&given));
        Ok((d.derived, d.contradiction))
    }

    /// Deduce only the derived ``(property, value)`` pairs for a batch of spaces in parallel
    /// (skipping proof-step allocation when the caller only needs the truth values).
    fn run_values_batch(
        &self,
        py: Python<'_>,
        givens: Vec<Vec<(u32, bool)>>,
    ) -> PyResult<Vec<Vec<(u32, bool)>>> {
        for given in &givens {
            let mut seen = std::collections::HashSet::with_capacity(given.len());
            if !given.iter().all(|&(p, _)| seen.insert(p)) {
                return Err(PyValueError::new_err("a property is given twice"));
            }
        }
        let out = py.detach(|| {
            tbe_kernels::par::map_indexed(&givens, 0, 8, |given| {
                let d = self.inner.run(given);
                d.derived.into_iter().map(|(k, v, _, _)| (k, v)).collect::<Vec<(u32, bool)>>()
            })
        });
        Ok(out)
    }
}
