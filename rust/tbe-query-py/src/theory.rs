//! Python bindings for `tbe_kernels::theory`: the grounding of a content's theorems and the rows
//! derived from them (`content._combine`).

use std::sync::atomic::{AtomicU64, Ordering};
use std::sync::Arc;

use pyo3::exceptions::{PyKeyError, PyValueError};
use pyo3::prelude::*;
use pyo3::types::{PyDict, PyString, PyTuple};
use rustc_hash::FxHashMap;
use tbe_kernels::theory::{
    GroundRequest, Grounding, Implication, PresentRequest, Theory, Transfer, TransferClause,
};

type Conditions = Vec<(Option<String>, String)>;
type ImplicationArgs = (String, Vec<String>, i8, Conditions, Vec<(u32, bool)>);
type InducedArgs = (String, Vec<String>, i8, Conditions, Vec<(u32, bool)>, Vec<String>);
type TransferArgs = (
    String,
    String,
    Vec<String>,
    i8,
    Conditions,
    Vec<(bool, Vec<(u32, u32, bool)>)>,
);

/// The Python strings of the property and theorem ids, shared by the groundings of a table.
struct Names {
    props: Vec<Py<PyString>>,
    tids: Vec<Py<PyString>>,
}

/// The theorems of a content, numbered once (see `tbe_kernels::theory::Theory`).
#[pyclass(name = "TheoryTable", module = "topology_by_example._query")]
pub struct PyTheoryTable {
    inner: Theory,
    tid_index: FxHashMap<String, u32>,
    names: Arc<Names>,
}

impl PyTheoryTable {
    fn tid(&mut self, py: Python<'_>, id: &str) -> u32 {
        if let Some(&i) = self.tid_index.get(id) {
            return i;
        }
        let i = self.inner.tids.len() as u32;
        self.inner.tids.push(id.to_string());
        self.inner.tid_deferred.push(false);
        self.tid_index.insert(id.to_string(), i);
        let names = Arc::get_mut(&mut self.names).expect("ids are added before any grounding");
        names.tids.push(PyString::new(py, id).unbind());
        i
    }

    fn implication(&mut self, py: Python<'_>, t: ImplicationArgs, spaces: Vec<String>) -> PyResult<Implication> {
        let (id, axioms, status, conditions, lits) = t;
        if lits.iter().any(|&(p, _)| p as usize >= self.inner.n_props) {
            return Err(PyValueError::new_err("a literal names a property out of range"));
        }
        Ok(Implication { tid: self.tid(py, &id), axioms, status, conditions, lits, spaces })
    }
}

#[pymethods]
impl PyTheoryTable {
    /// ``props`` are the property ids (a literal names one by its index), with whether each is
    /// secondary and its position in the canonical order; ``implications`` are ``(id, axioms,
    /// status rank, conditions, literals)`` and ``transfers`` ``(id, operator, axioms, status
    /// rank, conditions, clauses)`` with each clause ``(needs conditions, literals)`` and a
    /// literal ``(role, property, value)``, role 0 the result and ``k`` the ``k``-th argument;
    /// ``deferred`` are the ids of the characterisations.
    #[new]
    fn new(
        py: Python<'_>,
        props: Vec<String>,
        secondary: Vec<bool>,
        position: Vec<u32>,
        implications: Vec<ImplicationArgs>,
        transfers: Vec<TransferArgs>,
        deferred: Vec<String>,
    ) -> PyResult<Self> {
        if secondary.len() != props.len() || position.len() != props.len() {
            return Err(PyValueError::new_err("property lists have different lengths"));
        }
        let mut table = Self {
            inner: Theory {
                n_props: props.len(),
                prop_secondary: secondary,
                prop_pos: position,
                prop_rank: Theory::rank(&props),
                has_deferred: !deferred.is_empty(),
                ..Theory::default()
            },
            tid_index: FxHashMap::default(),
            names: Arc::new(Names {
                props: props.iter().map(|p| PyString::new(py, p).unbind()).collect(),
                tids: Vec::new(),
            }),
        };
        for t in implications {
            let t = table.implication(py, t, Vec::new())?;
            table.inner.implications.push(t);
        }
        for (id, operator, axioms, status, conditions, clauses) in transfers {
            let tid = table.tid(py, &id);
            let mut out = Vec::with_capacity(clauses.len());
            for (needs_conditions, lits) in clauses {
                if lits.iter().any(|&(_, p, _)| p as usize >= table.inner.n_props) {
                    return Err(PyValueError::new_err("a literal names a property out of range"));
                }
                out.push(TransferClause { needs_conditions, lits });
            }
            table.inner.transfers.push(Transfer { tid, operator, axioms, status, conditions, clauses: out });
        }
        for id in deferred {
            let i = table.tid(py, &id);
            table.inner.tid_deferred[i as usize] = true;
        }
        table.inner.tid_rank = Theory::rank(&table.inner.tids);
        Ok(table)
    }

    /// Set the implications the characterisations induce: ``(id, axioms, status rank,
    /// conditions, literals, listed spaces)``, each id that of a characterisation.
    fn set_induced(&mut self, py: Python<'_>, induced: Vec<InducedArgs>) -> PyResult<()> {
        let mut out = Vec::with_capacity(induced.len());
        for (id, axioms, status, conditions, lits, spaces) in induced {
            if !self.tid_index.contains_key(&id) {
                return Err(PyValueError::new_err(format!("{id} is not a theorem of the table")));
            }
            out.push(self.implication(py, (id, axioms, status, conditions, lits), spaces)?);
        }
        self.inner.induced = out;
        self.inner.generation += 1;
        Ok(())
    }

    /// The clauses there can be for one kind of subject (see
    /// `tbe_kernels::theory::GroundRequest`): ``n_roles`` roles, the result first, and the role
    /// of each argument. Those of theorems with axioms or side conditions are there for a row
    /// when it is given what :meth:`present` says.
    #[pyo3(signature = (operator, arg_roles, n_roles, induced))]
    fn ground(
        &self,
        operator: Option<String>,
        arg_roles: Vec<u32>,
        n_roles: usize,
        induced: bool,
    ) -> PyResult<PyGrounding> {
        if n_roles == 0 || arg_roles.iter().any(|&r| r as usize >= n_roles) {
            return Err(PyValueError::new_err("an argument names a role out of range"));
        }
        let inner = self.inner.ground(&GroundRequest {
            operator: operator.as_deref(),
            arg_roles: &arg_roles,
            n_roles,
            induced,
        });
        Ok(PyGrounding { inner, n_roles, names: self.names.clone(), id: GROUNDINGS.fetch_add(1, Ordering::Relaxed) })
    }

    /// The conditional clauses of ``grounding`` that apply to a subject, for its rows
    /// (:meth:`Grounding.row`): under the axiom literals ``axioms``, with, per role, the side
    /// conditions established with their status ranks; ``base`` is the subject when it is a
    /// space (the induced implications that list it do not apply to it).
    #[pyo3(signature = (grounding, axioms, established, base))]
    fn present(
        &self,
        grounding: &PyGrounding,
        axioms: Vec<String>,
        established: Vec<Option<FxHashMap<String, i8>>>,
        base: Option<String>,
    ) -> PyResult<PyPresent> {
        if grounding.inner.generation != self.inner.generation || !Arc::ptr_eq(&grounding.names, &self.names) {
            return Err(PyValueError::new_err("the grounding is not of this table as it is now"));
        }
        if established.len() != grounding.n_roles {
            return Err(PyValueError::new_err("one set of established conditions is needed per role"));
        }
        let clauses = self
            .inner
            .present(&grounding.inner, &PresentRequest { axioms: &axioms, established: &established, base: base.as_deref() })
            .map_err(|e| PyKeyError::new_err(format!("theorem {} has a status outside content.STATUSES", e.0)))?;
        Ok(PyPresent { clauses, grounding: grounding.id })
    }
}

/// The conditional clauses that apply to one subject (`TheoryTable.present`).
#[pyclass(name = "Present", module = "topology_by_example._query", frozen)]
pub struct PyPresent {
    clauses: Vec<(u32, i8)>,
    /// the grounding whose clauses these are
    grounding: u64,
}

#[pymethods]
impl PyPresent {
    fn __len__(&self) -> usize {
        self.clauses.len()
    }
}

/// The clauses of one kind of subject, ready to derive rows from.
#[pyclass(name = "Grounding", module = "topology_by_example._query", frozen)]
pub struct PyGrounding {
    inner: Grounding,
    n_roles: usize,
    names: Arc<Names>,
    id: u64,
}

/// How many groundings were made (each has its number: a `Present` is of one of them).
static GROUNDINGS: AtomicU64 = AtomicU64::new(0);

type Violation = (Py<PyString>, Vec<(Py<PyAny>, Py<PyString>, bool)>);

#[pymethods]
impl PyGrounding {
    /// How many clauses there can be (the conditional ones included).
    #[getter]
    fn n_clauses(&self) -> usize {
        self.inner.clauses.len()
    }

    /// How many of the clauses are conditional.
    #[getter]
    fn n_conditional(&self) -> usize {
        self.inner.conditional.len()
    }

    /// Derive the row of the result from facts given as parallel lists (role, property, value,
    /// status rank); ``subjects`` names each role's subject. Returns ``(derived, violations)``:
    /// the result's derived values as ``(property, derivation)`` in the order unit propagation
    /// assigns them, each derivation ``make(value, statuses[rank], theorem, premises)``, and the
    /// violated clauses as ``(theorem, literals)`` in the order found.
    ///
    /// With ``fields`` (the names of all the fields of the class ``make``, those four first, and
    /// the values of the others), each derivation is made without calling ``make``: a new
    /// instance with its fields set, which is what its constructor does, several times faster
    /// (a row has hundreds of derivations, and a build derives thousands of rows).
    ///
    /// ``arg_rows`` gives further facts as whole rows: ``(role, derivations)`` with the
    /// derivations by property id, read with ``prop_index`` (property id to index) and
    /// ``status_rank`` (status to rank; a status it lacks has rank -1). A fact about a role and
    /// property that an earlier fact is about is ignored, as ``dict.setdefault`` would.
    ///
    /// ``present`` (``TheoryTable.present`` of this grounding) says which conditional clauses
    /// are there; without it, none is.
    #[pyo3(signature = (subjects, fact_roles, fact_props, fact_vals, fact_status, make, statuses, fields=None,
                        arg_rows=None, prop_index=None, status_rank=None, present=None))]
    #[allow(clippy::too_many_arguments)]
    fn row<'py>(
        &self,
        py: Python<'py>,
        subjects: Vec<Bound<'py, PyAny>>,
        fact_roles: Vec<u32>,
        fact_props: Vec<u32>,
        fact_vals: Vec<bool>,
        fact_status: Vec<i8>,
        make: Bound<'py, PyAny>,
        statuses: Vec<Bound<'py, PyAny>>,
        fields: Option<(Vec<Bound<'py, PyString>>, Vec<Bound<'py, PyAny>>)>,
        arg_rows: Option<Vec<(usize, Bound<'py, PyDict>)>>,
        prop_index: Option<Bound<'py, PyDict>>,
        status_rank: Option<Bound<'py, PyDict>>,
        present: Option<PyRef<'py, PyPresent>>,
    ) -> PyResult<(Vec<(Py<PyString>, Bound<'py, PyAny>)>, Vec<Violation>)> {
        let g = &self.inner;
        let present: &[(u32, i8)] = match &present {
            Some(p) if p.grounding != self.id => {
                return Err(PyValueError::new_err("present is not of this grounding"));
            }
            Some(p) => &p.clauses,
            None => &[],
        };
        let blank = match &fields {
            Some((names, rest)) if names.len() == 4 + rest.len() => {
                Some(make.getattr(pyo3::intern!(py, "__new__"))?)
            }
            Some(_) => return Err(PyValueError::new_err("fields: four names and one for each other value")),
            None => None,
        };
        if subjects.len() != self.n_roles {
            return Err(PyValueError::new_err("one subject is needed per role"));
        }
        let n = fact_roles.len();
        if fact_props.len() != n || fact_vals.len() != n || fact_status.len() != n {
            return Err(PyValueError::new_err("fact lists have different lengths"));
        }
        let mut facts = Vec::with_capacity(n);
        for i in 0..n {
            let (role, prop) = (fact_roles[i] as usize, fact_props[i] as usize);
            if role >= self.n_roles || prop >= g.n_props {
                return Err(PyValueError::new_err("a fact names a role or property out of range"));
            }
            let k = g.key_of[role * g.n_props + prop];
            if k != u32::MAX {
                facts.push((k, fact_vals[i], fact_status[i]));
            }
        }
        if let Some(rows) = &arg_rows {
            let (Some(prop_index), Some(status_rank)) = (&prop_index, &status_rank) else {
                return Err(PyValueError::new_err("arg_rows needs prop_index and status_rank"));
            };
            let mut seen = vec![false; g.keys.len()];
            for &(k, _, _) in &facts {
                seen[k as usize] = true;
            }
            let (value_name, status_name) = (pyo3::intern!(py, "value"), pyo3::intern!(py, "status"));
            for (role, derivations) in rows {
                if *role >= self.n_roles {
                    return Err(PyValueError::new_err("a row names a role out of range"));
                }
                for (p, d) in derivations.iter() {
                    let Some(prop) = prop_index.get_item(&p)? else { continue };
                    let prop: usize = prop.extract()?;
                    if prop >= g.n_props {
                        return Err(PyValueError::new_err("prop_index names a property out of range"));
                    }
                    let k = g.key_of[role * g.n_props + prop];
                    if k == u32::MAX || seen[k as usize] {
                        continue;
                    }
                    seen[k as usize] = true;
                    let rank: i8 = match status_rank.get_item(d.getattr(status_name)?)? {
                        Some(r) => r.extract()?,
                        None => -1,
                    };
                    facts.push((k, d.getattr(value_name)?.is_truthy()?, rank));
                }
            }
        }
        // the subjects' ranks, as their names sort
        let names: Vec<String> = subjects.iter().map(|s| s.extract()).collect::<PyResult<_>>()?;
        let role_rank = Theory::rank(&names);
        let res = py
            .detach(|| g.clause_set.propagate_with(&facts, &role_rank, present))
            .map_err(|_| PyKeyError::new_err("a derivation uses a status outside content.STATUSES"))?;
        let mut derived = Vec::new();
        for &(k, value, status, j) in &res.derived {
            let (role, prop) = g.keys[k as usize];
            if role != 0 {
                continue;
            }
            let clause = &g.clauses[j as usize];
            let premises: Vec<_> = clause
                .lits
                .iter()
                .filter(|&&(a, b, w)| a != 0 || b != prop || w != value)
                .map(|&(a, b, w)| {
                    (subjects[a as usize].clone(), self.names.props[b as usize].bind(py).clone(), !w)
                })
                .collect();
            let premises = PyTuple::new(py, premises)?;
            let status = statuses
                .get(status as usize)
                .ok_or_else(|| PyKeyError::new_err("a derivation uses a status outside content.STATUSES"))?;
            let tid = self.names.tids[clause.tid as usize].bind(py);
            let d = match (&blank, &fields) {
                (Some(new), Some((names, rest))) => {
                    let d = new.call1((&make,))?;
                    let value = pyo3::types::PyBool::new(py, value);
                    let first: [&Bound<'py, PyAny>; 4] = [value.as_any(), status, tid.as_any(), premises.as_any()];
                    for (name, x) in names.iter().zip(first.into_iter().chain(rest.iter())) {
                        // object.__setattr__: the class may refuse assignment (a frozen dataclass)
                        let ok = unsafe {
                            pyo3::ffi::PyObject_GenericSetAttr(d.as_ptr(), name.as_ptr(), x.as_ptr())
                        };
                        if ok != 0 {
                            return Err(PyErr::fetch(py));
                        }
                    }
                    d
                }
                _ => make.call1((value, status, tid, premises))?,
            };
            derived.push((self.names.props[prop as usize].clone_ref(py), d));
        }
        let violations = res
            .violations
            .iter()
            .map(|&j| {
                let clause = &g.clauses[j as usize];
                (
                    self.names.tids[clause.tid as usize].clone_ref(py),
                    clause
                        .lits
                        .iter()
                        .map(|&(a, b, w)| {
                            (subjects[a as usize].clone().unbind(), self.names.props[b as usize].clone_ref(py), w)
                        })
                        .collect(),
                )
            })
            .collect();
        Ok((derived, violations))
    }
}
