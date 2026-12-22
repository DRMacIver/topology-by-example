//! Python bindings for `tbe_kernels::theory`: the grounding of a content's theorems and the rows
//! derived from them (`content._combine`).

use std::sync::atomic::{AtomicU64, Ordering};
use std::sync::Arc;

use pyo3::exceptions::{PyKeyError, PyValueError};
use pyo3::ffi;
use pyo3::prelude::*;
use pyo3::types::{PyBool, PyBytes, PyDict, PyList, PyString, PyTuple};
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
    /// Cached base groundings (`operator = None, n_roles = 1`) for `induced = false` (0) and
    /// `induced = true` (1), paired with the `Theory::generation` they were built for.
    base_cache: std::sync::Mutex<[Option<(u64, Arc<Grounding>)>; 2]>,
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
            base_cache: std::sync::Mutex::new([None, None]),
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
            let idx = table.inner.transfers.len();
            table.inner.transfers_by_op.entry(operator.clone()).or_default().push(idx);
            table.inner.transfers.push(Transfer { tid, operator, axioms, status, conditions, clauses: out });
        }
        for id in deferred {
            let i = table.tid(py, &id);
            table.inner.tid_deferred[i as usize] = true;
        }
        table.inner.tid_rank = Theory::rank(&table.inner.tids);
        Ok(table)
    }

    /// Clone this table's base theorems (with empty `induced`), sharing the interned `Names`.
    fn clone_base(&self) -> Self {
        let mut inner = self.inner.clone();
        inner.induced.clear();
        inner.generation = 0;
        let base0 = self
            .base_cache
            .lock()
            .unwrap()[0]
            .as_ref()
            .map(|(_, g)| {
                let mut g0 = (**g).clone();
                g0.generation = 0;
                (0u64, Arc::new(g0))
            });
        Self {
            inner,
            tid_index: self.tid_index.clone(),
            names: self.names.clone(),
            base_cache: std::sync::Mutex::new([base0, None]),
        }
    }

    /// Clone this table including any installed `induced` clauses, sharing the interned `Names`.
    fn clone_full(&self) -> Self {
        let cache_clone = self.base_cache.lock().unwrap().clone();
        Self {
            inner: self.inner.clone(),
            tid_index: self.tid_index.clone(),
            names: self.names.clone(),
            base_cache: std::sync::Mutex::new(cache_clone),
        }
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
        *self.base_cache.lock().unwrap() = [None, None];
        Ok(())
    }

    /// The ids of the theorems of a set of bits (``RowResult.theorem_bits``), sorted; a theorem
    /// whose id is empty is left out.
    fn theorem_ids<'py>(&self, py: Python<'py>, bits: &[u8]) -> PyResult<Bound<'py, pyo3::types::PyTuple>> {
        let n_tids = self.inner.tids.len();
        if bits.len() != n_tids.div_ceil(8) {
            return Err(PyValueError::new_err("the bits are not of this table's theorems"));
        }
        let mut tids: Vec<usize> = Vec::new();
        let mut base = 0usize;
        let chunks = bits.chunks_exact(8);
        let rem = chunks.remainder();
        for chunk in chunks {
            let mut w = u64::from_le_bytes(chunk.try_into().unwrap());
            while w != 0 {
                let bit = w.trailing_zeros() as usize;
                let t = base + bit;
                if t < n_tids && !self.inner.tids[t].is_empty() {
                    tids.push(t);
                }
                w &= w - 1;
            }
            base += 64;
        }
        for &byte in rem {
            let mut b = byte;
            while b != 0 {
                let bit = b.trailing_zeros() as usize;
                let t = base + bit;
                if t < n_tids && !self.inner.tids[t].is_empty() {
                    tids.push(t);
                }
                b &= b - 1;
            }
            base += 8;
        }
        tids.sort_unstable_by_key(|&t| self.inner.tid_rank[t]);
        pyo3::types::PyTuple::new(py, tids.into_iter().map(|t| self.names.tids[t].bind(py)))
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
        let slot = induced as usize;
        let gen = self.inner.generation;
        let base_arc = {
            let guard = self.base_cache.lock().unwrap();
            match &guard[slot] {
                Some((g, arc)) if *g == gen => Some(arc.clone()),
                _ => None,
            }
        };
        let base = match base_arc {
            Some(arc) => arc,
            None => {
                let built = Arc::new(self.inner.ground(&GroundRequest {
                    operator: None,
                    arg_roles: &[],
                    n_roles: 1,
                    induced,
                }));
                let mut guard = self.base_cache.lock().unwrap();
                guard[slot] = Some((gen, built.clone()));
                built
            }
        };
        let inner = self.inner.ground_from_base(
            &base,
            &GroundRequest {
                operator: operator.as_deref(),
                arg_roles: &arg_roles,
                n_roles,
                induced,
            },
        );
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
        let (n, present) = self
            .inner
            .present_fast(
                &grounding.inner,
                &PresentRequest { axioms: &axioms, established: &established, base: base.as_deref() },
            )
            .map_err(|e| PyKeyError::new_err(format!("theorem {} has a status outside content.STATUSES", e.0)))?;
        Ok(PyPresent { n, present, grounding: grounding.id })
    }
}

/// The conditional clauses that apply to one subject (`TheoryTable.present`).
#[pyclass(name = "Present", module = "topology_by_example._query", frozen)]
pub struct PyPresent {
    /// how many conditional clauses apply
    n: usize,
    /// the grounding's clauses with those: what a propagation starts from
    present: tbe_kernels::propagate::Present,
    /// the grounding whose clauses these are
    grounding: u64,
}

#[pymethods]
impl PyPresent {
    fn __len__(&self) -> usize {
        self.n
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
        self.inner.num_clauses()
    }

    /// How many of the clauses are conditional.
    #[getter]
    fn n_conditional(&self) -> usize {
        self.inner.conditional.len()
    }

    /// Derive the row of the result from facts given as parallel lists (role, property, value,
    /// status rank); ``subjects`` names each role's subject. The result's derived values are
    /// added to the dict ``into`` by property id, in the order unit propagation assigns them,
    /// each a derivation ``make(value, statuses[rank], theorem, premises)``. Returns the
    /// violated clauses as ``(theorem, literals)`` in the order found.
    ///
    /// With ``fields`` (the names of all the fields of the class ``make``, those four first, and
    /// the values of the others), each derivation is made without calling ``make``: a new
    /// instance with its fields set, which is what its constructor does, several times faster
    /// (a row has hundreds of derivations, and a build derives thousands of rows). Where the
    /// class keeps its fields in slots, they are written and read in place.
    ///
    /// ``arg_rows`` gives further facts as whole rows: ``(role, derivations)`` with the
    /// derivations by property id, read with ``prop_index`` (property id to index) and
    /// ``status_rank`` (status to rank; a status it lacks has rank -1), or ``(role, result)``
    /// with the :class:`RowResult` of a row of the same table, which stands for the row's
    /// derivations. A fact about a role and property that an earlier fact is about is ignored,
    /// as ``dict.setdefault`` would.
    ///
    /// ``present`` (``TheoryTable.present`` of this grounding) says which conditional clauses
    /// are there; without it, none is.
    #[pyo3(signature = (subjects, fact_roles, fact_props, fact_vals, fact_status, into, make, statuses, fields=None,
                        arg_rows=None, prop_index=None, status_rank=None, present=None))]
    #[allow(clippy::too_many_arguments)]
    fn row<'py>(
        slf: &Bound<'py, Self>,
        py: Python<'py>,
        subjects: Vec<Bound<'py, PyAny>>,
        fact_roles: Vec<u32>,
        fact_props: Vec<u32>,
        fact_vals: Vec<bool>,
        fact_status: Vec<i8>,
        into: Bound<'py, PyDict>,
        make: Bound<'py, PyAny>,
        statuses: Vec<Bound<'py, PyAny>>,
        fields: Option<DerivationFields<'py>>,
        arg_rows: Option<Vec<(usize, Bound<'py, PyAny>)>>,
        prop_index: Option<Bound<'py, PyDict>>,
        status_rank: Option<Bound<'py, PyDict>>,
        present: Option<PyRef<'py, PyPresent>>,
    ) -> PyResult<Vec<Violation>> {
        let this = slf.get();
        let slots = fields.as_ref().and_then(|(names, _)| Slots::of(&make, names));
        let facts = Facts { roles: fact_roles, props: fact_props, vals: fact_vals, status: fact_status };
        let rows = ArgRows { rows: arg_rows, prop_index, status_rank, statuses: &statuses, slots: slots.as_ref() };
        let (res, _) = this.derive(py, &subjects, &facts, &rows, present.as_deref())?;
        let derived = this.of_result(&res, statuses.len())?;
        this.fill(py, &subjects, &derived, &into, &make, &statuses, fields.as_ref(), slots.as_ref(), None)?;
        Ok(this.violations(py, &subjects, &res.violations))
    }

    /// As :meth:`row`, but the derived values are kept in the :class:`RowResult` returned with
    /// the violations rather than made into derivations: ``RowResult.fill`` adds them to a
    /// dict when they are wanted. ``derivation`` is the class of the derivations of
    /// ``arg_rows`` given as dicts and ``fields`` the names of its fields, for reading them in
    /// place.
    #[pyo3(signature = (subjects, fact_roles, fact_props, fact_vals, fact_status, statuses, derivation=None,
                        fields=None, arg_rows=None, prop_index=None, status_rank=None, present=None))]
    #[allow(clippy::too_many_arguments)]
    fn row_result<'py>(
        slf: &Bound<'py, Self>,
        py: Python<'py>,
        subjects: Vec<Bound<'py, PyAny>>,
        fact_roles: Vec<u32>,
        fact_props: Vec<u32>,
        fact_vals: Vec<bool>,
        fact_status: Vec<i8>,
        statuses: Vec<Bound<'py, PyAny>>,
        derivation: Option<Bound<'py, PyAny>>,
        fields: Option<DerivationFields<'py>>,
        arg_rows: Option<Vec<(usize, Bound<'py, PyAny>)>>,
        prop_index: Option<Bound<'py, PyDict>>,
        status_rank: Option<Bound<'py, PyDict>>,
        present: Option<PyRef<'py, PyPresent>>,
    ) -> PyResult<(Vec<Violation>, PyRowResult)> {
        let this = slf.get();
        let slots = match (&derivation, &fields) {
            (Some(class), Some((names, _))) => Slots::of(class, names),
            _ => None,
        };
        let facts = Facts { roles: fact_roles, props: fact_props, vals: fact_vals, status: fact_status };
        let rows = ArgRows { rows: arg_rows, prop_index, status_rank, statuses: &statuses, slots: slots.as_ref() };
        let (res, given) = this.derive(py, &subjects, &facts, &rows, present.as_deref())?;
        Self::result_of(slf, subjects, &res, given, statuses.len())
    }
}

/// What a row is propagated from (`PyGrounding::gather`).
struct Gathered<'a> {
    /// (key, value, status rank), a key once
    facts: Vec<(u32, bool, i8)>,
    /// the facts given about the result that name a property of the table: (property, value,
    /// status rank), in the order given
    own: Vec<(u32, bool, i8)>,
    /// the subjects' ranks, as their names sort
    role_rank: Vec<u32>,
    present: Option<&'a tbe_kernels::propagate::Present>,
}

impl Gathered<'_> {
    fn propagate(
        &self,
        set: &tbe_kernels::propagate::ClauseSet,
    ) -> Result<tbe_kernels::propagate::Propagation, tbe_kernels::propagate::UnknownStatus> {
        thread_local! {
            static SCRATCH: std::cell::RefCell<tbe_kernels::propagate::PropagateScratch> =
                std::cell::RefCell::new(tbe_kernels::propagate::PropagateScratch::default());
        }
        SCRATCH.with(|cell| {
            let mut scratch = cell.borrow_mut();
            self.propagate_with_scratch(set, &mut scratch)
        })
    }

    fn propagate_with_scratch(
        &self,
        set: &tbe_kernels::propagate::ClauseSet,
        scratch: &mut tbe_kernels::propagate::PropagateScratch,
    ) -> Result<tbe_kernels::propagate::Propagation, tbe_kernels::propagate::UnknownStatus> {
        match self.present {
            Some(present) => set.propagate_present_with_scratch(&self.facts, &self.role_rank, present, scratch),
            None => set.propagate_with_scratch(&self.facts, &self.role_rank, scratch),
        }
    }
}

/// The facts a row is given, as the parallel lists of `Grounding.row_result`: the role and the
/// property of each, its value and the rank of its status.
type FactLists = (Vec<u32>, Vec<u32>, Vec<bool>, Vec<i8>);

/// A row to derive (`derive_rows`): its grounding, the subject of each role, the rows of its
/// arguments as (role, result), the conditional clauses that apply and the facts it is given,
/// if any.
type RowJob<'py> = (
    Bound<'py, PyGrounding>,
    Vec<Bound<'py, PyAny>>,
    Vec<(usize, Bound<'py, PyAny>)>,
    Option<Bound<'py, PyPresent>>,
    Option<FactLists>,
);

/// Derive many rows at once, each as ``Grounding.row_result`` derives it from the rows of its
/// arguments and the facts it is given (``jobs``: ``(grounding, subjects, arg_rows, present,
/// facts)``, the rows results of rows of the same table, the facts None or the four lists
/// ``fact_roles``, ``fact_props``, ``fact_vals`` and ``fact_status``): ``(violations, result)``
/// for each, in order, or None for a row whose derivation uses a status outside the
/// ``n_statuses`` known ones.
///
/// The rows are gathered, propagated, and indexed on ``threads`` threads (at most one per row),
/// which live for the call only, without the interpreter's lock: a build derives thousands of rows
/// that do not depend on one another, the examples of a study.
#[pyfunction]
pub fn derive_rows<'py>(
    py: Python<'py>,
    mut jobs: Vec<RowJob<'py>>,
    n_statuses: usize,
    threads: usize,
) -> PyResult<Vec<Option<(Vec<Violation>, PyRowResult)>>> {
    let n = jobs.len();
    if n == 0 {
        return Ok(Vec::new());
    }
    struct PreparedJob<'a> {
        grounding: &'a PyGrounding,
        arg_rows: Vec<(usize, &'a PyRowResult)>,
        present: Option<&'a tbe_kernels::propagate::Present>,
        facts: Option<Facts>,
        role_rank: Vec<u32>,
    }

    let mut prepared: Vec<PreparedJob<'_>> = Vec::with_capacity(n);
    for (grounding_b, names, rows, present_b, facts_opt) in &mut jobs {
        let grounding = grounding_b.get();
        let g = &grounding.inner;
        let present = match present_b.as_ref() {
            Some(p_b) => {
                let p = p_b.get();
                if p.grounding != grounding.id {
                    return Err(PyValueError::new_err("present is not of this grounding"));
                }
                Some(&p.present)
            }
            None => None,
        };
        if names.len() != grounding.n_roles {
            return Err(PyValueError::new_err("one subject is needed per role"));
        }
        let facts = match facts_opt.take() {
            Some((roles, props, vals, status)) => {
                let fn_len = roles.len();
                if props.len() != fn_len || vals.len() != fn_len || status.len() != fn_len {
                    return Err(PyValueError::new_err("fact lists have different lengths"));
                }
                for i in 0..fn_len {
                    if roles[i] as usize >= grounding.n_roles || props[i] as usize >= g.n_props {
                        return Err(PyValueError::new_err("a fact names a role or property out of range"));
                    }
                }
                Some(Facts { roles, props, vals, status })
            }
            None => None,
        };
        let mut arg_rows: Vec<(usize, &PyRowResult)> = Vec::with_capacity(rows.len());
        for (role, row) in rows.iter() {
            let Ok(r_b) = row.cast::<PyRowResult>() else {
                return Err(PyValueError::new_err("the rows of the arguments are to be results"));
            };
            if *role >= grounding.n_roles {
                return Err(PyValueError::new_err("a row names a role out of range"));
            }
            let r = r_b.get();
            if !Arc::ptr_eq(&r.grounding.get().names, &grounding.names) {
                return Err(PyValueError::new_err("a row is of another table"));
            }
            arg_rows.push((*role, r));
        }
        let role_rank = match names.len() {
            0 => Vec::new(),
            1 => vec![0],
            2 => {
                let ord = if let (Ok(sa), Ok(sb)) = (names[0].cast::<PyString>(), names[1].cast::<PyString>()) {
                    sa.to_str()?.cmp(sb.to_str()?)
                } else {
                    let a: String = names[0].extract()?;
                    let b: String = names[1].extract()?;
                    a.cmp(&b)
                };
                match ord {
                    std::cmp::Ordering::Less => vec![0, 1],
                    std::cmp::Ordering::Equal => vec![0, 0],
                    std::cmp::Ordering::Greater => vec![1, 0],
                }
            }
            _ => {
                let s_names: Vec<String> = names.iter().map(|s| s.extract()).collect::<PyResult<_>>()?;
                Theory::rank(&s_names)
            }
        };
        prepared.push(PreparedJob {
            grounding,
            arg_rows,
            present,
            facts,
            role_rank,
        });
    }

    struct DoneRow {
        own: Vec<(u32, bool, i8)>,
        derived: Vec<(u32, bool, i8, u32)>,
        at: Vec<i8>,
        violations: Vec<u32>,
    }

    let run_one = |job: &PreparedJob<'_>,
                   scratch: &mut tbe_kernels::propagate::PropagateScratch,
                   facts_buf: &mut Vec<(u32, bool, i8)>,
                   seen_buf: &mut Vec<bool>|
     -> Option<DoneRow> {
        let grounding = job.grounding;
        let g = &grounding.inner;
        facts_buf.clear();
        let mut own = Vec::new();
        if let Some(ref given) = job.facts {
            facts_buf.reserve(given.roles.len());
            for i in 0..given.roles.len() {
                let (role, prop) = (given.roles[i] as usize, given.props[i] as usize);
                if role == 0 {
                    own.push((prop as u32, given.vals[i], given.status[i]));
                }
                let k = g.key_of[role * g.n_props + prop];
                if k != u32::MAX {
                    facts_buf.push((k, given.vals[i], given.status[i]));
                }
            }
        }
        let disjoint_native = facts_buf.is_empty()
            && (job.arg_rows.len() <= 1
                || (job.arg_rows.len() == 2 && job.arg_rows[0].0 != job.arg_rows[1].0));
        if disjoint_native {
            for &(role, result) in &job.arg_rows {
                let base = role * g.n_props;
                facts_buf.reserve(result.given.len() + result.derived.len());
                for &(prop, value, rank) in &result.given {
                    let k = g.key_of[base + prop as usize];
                    if k != u32::MAX {
                        facts_buf.push((k, value, rank));
                    }
                }
                for &(prop, value, rank, _) in &result.derived {
                    let k = g.key_of[base + prop as usize];
                    if k != u32::MAX {
                        facts_buf.push((k, value, rank));
                    }
                }
            }
        } else if !job.arg_rows.is_empty() {
            seen_buf.clear();
            seen_buf.resize(g.keys.len(), false);
            for &(k, _, _) in facts_buf.iter() {
                seen_buf[k as usize] = true;
            }
            for &(role, result) in &job.arg_rows {
                let base = role * g.n_props;
                for &(prop, value, rank) in &result.given {
                    let k = g.key_of[base + prop as usize];
                    if k != u32::MAX && !seen_buf[k as usize] {
                        seen_buf[k as usize] = true;
                        facts_buf.push((k, value, rank));
                    }
                }
                for &(prop, value, rank, _) in &result.derived {
                    let k = g.key_of[base + prop as usize];
                    if k != u32::MAX && !seen_buf[k as usize] {
                        seen_buf[k as usize] = true;
                        facts_buf.push((k, value, rank));
                    }
                }
            }
        }
        let res = match job.present {
            Some(present) => g.clause_set.propagate_present_with_scratch(facts_buf, &job.role_rank, present, scratch),
            None => g.clause_set.propagate_with_scratch(facts_buf, &job.role_rank, scratch),
        }
        .ok()?;
        let mut derived = Vec::with_capacity(res.derived.len());
        let mut at = vec![NO_VALUE; g.n_props];
        for &(k, value, status, j) in &res.derived {
            let (role, prop) = g.keys[k as usize];
            if role != 0 {
                continue;
            }
            if status < 0 || status as usize >= n_statuses || status > i8::MAX >> 1 {
                return None;
            }
            derived.push((prop, value, status, j));
            at[prop as usize] = (status << 1) | value as i8;
        }
        Some(DoneRow {
            own,
            derived,
            at,
            violations: res.violations,
        })
    };

    let threads = threads.clamp(1, n.max(1));
    let done_rows: Vec<Option<DoneRow>> = py.detach(|| {
        if threads == 1 {
            let mut scratch = tbe_kernels::propagate::PropagateScratch::default();
            let mut facts_buf = Vec::new();
            let mut seen_buf = Vec::new();
            return prepared
                .iter()
                .map(|job| run_one(job, &mut scratch, &mut facts_buf, &mut seen_buf))
                .collect();
        }
        let next = std::sync::atomic::AtomicUsize::new(0);
        let mut parts: Vec<Vec<(usize, Option<DoneRow>)>> = std::thread::scope(|scope| {
            let handles: Vec<_> = (0..threads)
                .map(|_| {
                    scope.spawn(|| {
                        let mut scratch = tbe_kernels::propagate::PropagateScratch::default();
                        let mut facts_buf = Vec::new();
                        let mut seen_buf = Vec::new();
                        let mut out = Vec::new();
                        loop {
                            let i = next.fetch_add(1, Ordering::Relaxed);
                            if i >= n {
                                return out;
                            }
                            out.push((i, run_one(&prepared[i], &mut scratch, &mut facts_buf, &mut seen_buf)));
                        }
                    })
                })
                .collect();
            handles.into_iter().map(|h| h.join().expect("a row's propagation panicked")).collect()
        });
        let mut all: Vec<Option<DoneRow>> = (0..n).map(|_| None).collect();
        for (i, res) in parts.drain(..).flatten() {
            all[i] = res;
        }
        all
    });

    let mut out = Vec::with_capacity(n);
    for ((grounding_b, names, _, _, _), done_opt) in jobs.into_iter().zip(done_rows) {
        out.push(done_opt.map(|done| {
            let violations = if done.violations.is_empty() {
                Vec::new()
            } else {
                grounding_b.get().violations(py, &names, &done.violations)
            };
            let result = PyRowResult {
                grounding: grounding_b.unbind(),
                subjects: names.into_iter().map(Bound::unbind).collect(),
                given: done.own,
                derived: done.derived,
                at: done.at,
            };
            (violations, result)
        }));
    }
    Ok(out)
}

/// Extract bitmasks `(int | None)` for a batch of `PyRowResult`s over `(prop_indices, amb_indices)`
/// (<= 64 properties, checking every ambient property is `true`, and every study property is known
/// at any status). Used by `slices._rows_over`.
#[pyfunction]
pub fn row_bits_batch(
    results: Vec<PyRef<'_, PyRowResult>>,
    prop_indices: Vec<Option<usize>>,
    amb_indices: Vec<Option<usize>>,
) -> Vec<Option<u64>> {
    if prop_indices.len() > 64 {
        return vec![None; results.len()];
    }
    let mut out = Vec::with_capacity(results.len());
    'rows: for r in &results {
        let lookup = |idx: usize| -> Option<bool> {
            let code = *r.at.get(idx)?;
            if code != NO_VALUE {
                return Some((code & 1) != 0);
            }
            for &(p, val, _) in &r.given {
                if p as usize == idx {
                    return Some(val);
                }
            }
            None
        };
        for &ap in &amb_indices {
            let Some(idx) = ap else {
                out.push(None);
                continue 'rows;
            };
            if lookup(idx) != Some(true) {
                out.push(None);
                continue 'rows;
            }
        }
        let mut bits = 0u64;
        for (i, &pp) in prop_indices.iter().enumerate() {
            let Some(idx) = pp else {
                out.push(None);
                continue 'rows;
            };
            match lookup(idx) {
                Some(true) => bits |= 1u64 << i,
                Some(false) => {}
                None => {
                    out.push(None);
                    continue 'rows;
                }
            }
        }
        out.push(Some(bits));
    }
    out
}

/// The names of the fields of the class of the derivations, and the values of those after the
/// first four (`Grounding.row`).
type DerivationFields<'py> = (Vec<Bound<'py, PyString>>, Vec<Bound<'py, PyAny>>);

/// The facts of a row, as parallel lists.
struct Facts {
    roles: Vec<u32>,
    props: Vec<u32>,
    vals: Vec<bool>,
    status: Vec<i8>,
}

/// The rows of the arguments, where they are given whole, with what reads them.
struct ArgRows<'a, 'py> {
    rows: Option<Vec<(usize, Bound<'py, PyAny>)>>,
    prop_index: Option<Bound<'py, PyDict>>,
    status_rank: Option<Bound<'py, PyDict>>,
    statuses: &'a [Bound<'py, PyAny>],
    slots: Option<&'a Slots>,
}

/// In `PyRowResult::at`: the property has no derived value.
const NO_VALUE: i8 = -1;

impl PyGrounding {
    /// The propagation of a row from its facts, with the facts about the result that name a
    /// property of the table, as (property, value, status rank), in the order given.
    fn derive<'py>(
        &self,
        py: Python<'py>,
        subjects: &[Bound<'py, PyAny>],
        given: &Facts,
        rows: &ArgRows<'_, 'py>,
        present: Option<&PyPresent>,
    ) -> PyResult<(tbe_kernels::propagate::Propagation, Vec<(u32, bool, i8)>)> {
        let gathered = self.gather(py, subjects, given, rows, present)?;
        let set = &self.inner.clause_set;
        let res = py
            .detach(|| gathered.propagate(set))
            .map_err(|_| PyKeyError::new_err("a derivation uses a status outside content.STATUSES"))?;
        Ok((res, gathered.own))
    }

    /// What a row is propagated from: the facts given and those of the arguments' rows, checked
    /// and numbered for the clause set.
    fn gather<'a, 'py>(
        &self,
        py: Python<'py>,
        subjects: &[Bound<'py, PyAny>],
        given: &Facts,
        rows: &ArgRows<'_, 'py>,
        present: Option<&'a PyPresent>,
    ) -> PyResult<Gathered<'a>> {
        let g = &self.inner;
        let present = match present {
            Some(p) if p.grounding != self.id => {
                return Err(PyValueError::new_err("present is not of this grounding"));
            }
            Some(p) => Some(&p.present),
            None => None,
        };
        if subjects.len() != self.n_roles {
            return Err(PyValueError::new_err("one subject is needed per role"));
        }
        let n = given.roles.len();
        if given.props.len() != n || given.vals.len() != n || given.status.len() != n {
            return Err(PyValueError::new_err("fact lists have different lengths"));
        }
        let mut facts = Vec::with_capacity(n);
        let mut own = Vec::new();
        for i in 0..n {
            let (role, prop) = (given.roles[i] as usize, given.props[i] as usize);
            if role >= self.n_roles || prop >= g.n_props {
                return Err(PyValueError::new_err("a fact names a role or property out of range"));
            }
            if role == 0 {
                own.push((prop as u32, given.vals[i], given.status[i]));
            }
            let k = g.key_of[role * g.n_props + prop];
            if k != u32::MAX {
                facts.push((k, given.vals[i], given.status[i]));
            }
        }
        if let Some(arg_rows) = &rows.rows {
            // Fast path: when there are no explicit facts and all arg_rows have distinct roles
            // and are PyRowResult objects, (role, prop) keys are guaranteed unique across all inputs
            // (a PyRowResult's `given` and `derived` are disjoint per property).
            let disjoint_native = facts.is_empty()
                && arg_rows.iter().all(|(_, d)| d.is_instance_of::<PyRowResult>())
                && (arg_rows.len() <= 1
                    || (arg_rows.len() == 2 && arg_rows[0].0 != arg_rows[1].0));
            if disjoint_native {
                for (role, derivations) in arg_rows {
                    if *role >= self.n_roles {
                        return Err(PyValueError::new_err("a row names a role out of range"));
                    }
                    let result = derivations.cast::<PyRowResult>()?.get();
                    if !Arc::ptr_eq(&result.grounding.get().names, &self.names) {
                        return Err(PyValueError::new_err("a row is of another table"));
                    }
                    let base = role * g.n_props;
                    facts.reserve(result.given.len() + result.derived.len());
                    for &(prop, value, rank) in &result.given {
                        let k = g.key_of[base + prop as usize];
                        if k != u32::MAX {
                            facts.push((k, value, rank));
                        }
                    }
                    for &(prop, value, rank, _) in &result.derived {
                        let k = g.key_of[base + prop as usize];
                        if k != u32::MAX {
                            facts.push((k, value, rank));
                        }
                    }
                }
            } else {
            let mut seen = vec![false; g.keys.len()];
            for &(k, _, _) in &facts {
                seen[k as usize] = true;
            }
            let (value_name, status_name) = (pyo3::intern!(py, "value"), pyo3::intern!(py, "status"));
            for (role, derivations) in arg_rows {
                if *role >= self.n_roles {
                    return Err(PyValueError::new_err("a row names a role out of range"));
                }
                if let Ok(result) = derivations.cast::<PyRowResult>() {
                    let result = result.get();
                    if !Arc::ptr_eq(&result.grounding.get().names, &self.names) {
                        return Err(PyValueError::new_err("a row is of another table"));
                    }
                    let derived = result.derived.iter().map(|&(prop, value, status, _)| (prop, value, status));
                    for (prop, value, rank) in result.given.iter().copied().chain(derived) {
                        let k = g.key_of[role * g.n_props + prop as usize];
                        if k == u32::MAX || seen[k as usize] {
                            continue;
                        }
                        seen[k as usize] = true;
                        facts.push((k, value, rank));
                    }
                    continue;
                }
                let (Some(prop_index), Some(status_rank)) = (&rows.prop_index, &rows.status_rank) else {
                    return Err(PyValueError::new_err("arg_rows needs prop_index and status_rank"));
                };
                let derivations = derivations.cast::<PyDict>()?;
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
                    // (the value and the status of a derivation of the class, read in place:
                    // nearly always `True` or `False`, and one of `statuses` itself)
                    let (value, status) = match rows.slots.and_then(|s| s.read(&d)) {
                        Some(x) => x,
                        None => (d.getattr(value_name)?, d.getattr(status_name)?),
                    };
                    let rank = match rows.statuses.iter().position(|s| s.is(&status)) {
                        Some(r) => r as i8,
                        None => match status_rank.get_item(status)? {
                            Some(r) => r.extract()?,
                            None => -1,
                        },
                    };
                    facts.push((k, value.is_truthy()?, rank));
                }
            }
            }
        }
        // the subjects' ranks, as their names sort
        let role_rank = match subjects.len() {
            0 => Vec::new(),
            1 => vec![0],
            2 => {
                let ord = if let (Ok(sa), Ok(sb)) = (subjects[0].cast::<PyString>(), subjects[1].cast::<PyString>()) {
                    sa.to_str()?.cmp(sb.to_str()?)
                } else {
                    let a: String = subjects[0].extract()?;
                    let b: String = subjects[1].extract()?;
                    a.cmp(&b)
                };
                match ord {
                    std::cmp::Ordering::Less => vec![0, 1],
                    std::cmp::Ordering::Equal => vec![0, 0],
                    std::cmp::Ordering::Greater => vec![1, 0],
                }
            }
            _ => {
                let names: Vec<String> = subjects.iter().map(|s| s.extract()).collect::<PyResult<_>>()?;
                Theory::rank(&names)
            }
        };
        Ok(Gathered { facts, own, role_rank, present })
    }

    /// The row's result, from its propagation and the facts it was given about the result.
    fn result_of<'py>(
        slf: &Bound<'py, Self>,
        subjects: Vec<Bound<'py, PyAny>>,
        res: &tbe_kernels::propagate::Propagation,
        given: Vec<(u32, bool, i8)>,
        n_statuses: usize,
    ) -> PyResult<(Vec<Violation>, PyRowResult)> {
        let this = slf.get();
        let derived = this.of_result(res, n_statuses)?;
        let mut at = vec![NO_VALUE; this.inner.n_props];
        for &(prop, value, status, _) in &derived {
            at[prop as usize] = (status << 1) | value as i8;
        }
        let violations = this.violations(slf.py(), &subjects, &res.violations);
        let result = PyRowResult {
            grounding: slf.clone().unbind(),
            subjects: subjects.into_iter().map(Bound::unbind).collect(),
            given,
            derived,
            at,
        };
        Ok((violations, result))
    }

    /// The derived values of the result, in order: (property, value, status rank, clause).
    fn of_result(
        &self,
        res: &tbe_kernels::propagate::Propagation,
        n_statuses: usize,
    ) -> PyResult<Vec<(u32, bool, i8, u32)>> {
        let mut out = Vec::with_capacity(res.derived.len());
        for &(k, value, status, j) in &res.derived {
            let (role, prop) = self.inner.keys[k as usize];
            if role != 0 {
                continue;
            }
            if status < 0 || status as usize >= n_statuses || status > i8::MAX >> 1 {
                return Err(PyKeyError::new_err("a derivation uses a status outside content.STATUSES"));
            }
            out.push((prop, value, status, j));
        }
        Ok(out)
    }

    /// Add the derived values to the dict ``into`` by property id, in order, each a derivation.
    /// If ``keep`` is given, only properties ``p`` with ``keep[p] == true`` are materialized.
    #[allow(clippy::too_many_arguments)]
    fn fill<'py>(
        &self,
        py: Python<'py>,
        subjects: &[Bound<'py, PyAny>],
        derived: &[(u32, bool, i8, u32)],
        into: &Bound<'py, PyDict>,
        make: &Bound<'py, PyAny>,
        statuses: &[Bound<'py, PyAny>],
        fields: Option<&DerivationFields<'py>>,
        slots: Option<&Slots>,
        keep: Option<&[bool]>,
    ) -> PyResult<()> {
        let g = &self.inner;
        let blank = match fields {
            Some((names, rest)) if names.len() == 4 + rest.len() => Some(make.getattr(pyo3::intern!(py, "__new__"))?),
            Some(_) => return Err(PyValueError::new_err("fields: four names and one for each other value")),
            None => None,
        };
        // a premise (subject, property, value) is made once for the row, however many
        // derivations have it; track touched slots so drop only frees created tuples.
        let lit_cap = 2 * self.n_roles * g.n_props;
        let mut literals: Vec<*mut pyo3::ffi::PyObject> = vec![std::ptr::null_mut(); lit_cap];
        let mut touched: Vec<usize> = Vec::with_capacity(derived.len().min(lit_cap));
        let py_true = pyo3::types::PyBool::new(py, true).as_ptr();
        let py_false = pyo3::types::PyBool::new(py, false).as_ptr();
        let mut prem_ptrs: Vec<*mut pyo3::ffi::PyObject> = Vec::with_capacity(16);

        let res: PyResult<()> = (|| {
            for &(prop, value, status, j) in derived {
                if let Some(mask) = keep {
                    if !mask.get(prop as usize).copied().unwrap_or(false) {
                        continue;
                    }
                }
                let clause_lits = g.clause_lits(j as usize);
                prem_ptrs.clear();
                for (a, b, w) in clause_lits {
                    if a == 0 && b == prop && w == value {
                        continue;
                    }
                    let at = 2 * (a as usize * g.n_props + b as usize) + w as usize;
                    let mut lit_ptr = literals[at];
                    if lit_ptr.is_null() {
                        unsafe {
                            let tptr = pyo3::ffi::PyTuple_New(3);
                            if tptr.is_null() {
                                return Err(PyErr::fetch(py));
                            }
                            let subj_ptr = subjects[a as usize].as_ptr();
                            let prop_ptr = self.names.props[b as usize].as_ptr();
                            let bool_ptr = if !w { py_true } else { py_false };
                            pyo3::ffi::Py_INCREF(subj_ptr);
                            pyo3::ffi::Py_INCREF(prop_ptr);
                            pyo3::ffi::Py_INCREF(bool_ptr);
                            pyo3::ffi::PyTuple_SET_ITEM(tptr, 0, subj_ptr);
                            pyo3::ffi::PyTuple_SET_ITEM(tptr, 1, prop_ptr);
                            pyo3::ffi::PyTuple_SET_ITEM(tptr, 2, bool_ptr);
                            literals[at] = tptr;
                            touched.push(at);
                            lit_ptr = tptr;
                        }
                    }
                    prem_ptrs.push(lit_ptr);
                }
                let premises_ptr = unsafe {
                    let tptr = pyo3::ffi::PyTuple_New(prem_ptrs.len() as pyo3::ffi::Py_ssize_t);
                    if tptr.is_null() {
                        return Err(PyErr::fetch(py));
                    }
                    for (idx, &lp) in prem_ptrs.iter().enumerate() {
                        pyo3::ffi::Py_INCREF(lp);
                        pyo3::ffi::PyTuple_SET_ITEM(tptr, idx as pyo3::ffi::Py_ssize_t, lp);
                    }
                    tptr
                };
                let premises: Bound<'py, PyAny> = unsafe { Bound::from_owned_ptr(py, premises_ptr) };
                let status = statuses
                    .get(status as usize)
                    .ok_or_else(|| PyKeyError::new_err("a derivation uses a status outside content.STATUSES"))?;
                let tid = self.names.tids[g.clause_tid[j as usize] as usize].bind(py);
                let d = match (&blank, fields) {
                    (Some(new), Some((names, rest))) => {
                        let val_bound = pyo3::types::PyBool::new(py, value);
                        let first: [&Bound<'py, PyAny>; 4] = [val_bound.as_any(), status, tid.as_any(), &premises];
                        let values = first.into_iter().chain(rest.iter());
                        match slots {
                            Some(slots) => slots.make(py, values)?,
                            None => {
                                let d = new.call1((make,))?;
                                for (name, x) in names.iter().zip(values) {
                                    // object.__setattr__: the class may refuse assignment (a frozen
                                    // dataclass)
                                    let ok = unsafe {
                                        pyo3::ffi::PyObject_GenericSetAttr(d.as_ptr(), name.as_ptr(), x.as_ptr())
                                    };
                                    if ok != 0 {
                                        return Err(PyErr::fetch(py));
                                    }
                                }
                                d
                            }
                        }
                    }
                    _ => make.call1((value, status, tid, &premises))?,
                };
                let rc = unsafe {
                    pyo3::ffi::PyDict_SetItem(
                        into.as_ptr(),
                        self.names.props[prop as usize].as_ptr(),
                        d.as_ptr(),
                    )
                };
                if rc != 0 {
                    return Err(PyErr::fetch(py));
                }
            }
            Ok(())
        })();

        for at in touched {
            unsafe {
                pyo3::ffi::Py_DECREF(literals[at]);
            }
        }
        res
    }

    fn violations(&self, py: Python<'_>, subjects: &[Bound<'_, PyAny>], violated: &[u32]) -> Vec<Violation> {
        violated
            .iter()
            .map(|&j| {
                let tid = self.inner.clause_tid[j as usize] as usize;
                (
                    self.names.tids[tid].clone_ref(py),
                    self.inner
                        .clause_lits(j as usize)
                        .map(|(a, b, w)| {
                            (subjects[a as usize].clone().unbind(), self.names.props[b as usize].clone_ref(py), w)
                        })
                        .collect(),
                )
            })
            .collect()
    }
}

/// The derived values of a row (`Grounding.row_result`), from which its derivations are made
/// when they are wanted: most rows are asked a few values, or are premises of another row.
#[pyclass(name = "RowResult", module = "topology_by_example._query", frozen)]
pub struct PyRowResult {
    grounding: Py<PyGrounding>,
    subjects: Vec<Py<PyAny>>,
    /// the facts about the result the row was given, in order: (property, value, status rank)
    given: Vec<(u32, bool, i8)>,
    /// the derived values of the result, in order: (property, value, status rank, clause)
    derived: Vec<(u32, bool, i8, u32)>,
    /// per property: `NO_VALUE`, or twice the status rank of its derived value plus the value
    at: Vec<i8>,
}

#[pymethods]
impl PyRowResult {
    /// How many derived values the row has.
    fn __len__(&self) -> usize {
        self.derived.len()
    }

    /// The derived value of the property numbered ``prop``: None, or twice its status rank
    /// plus the value.
    fn at(&self, prop: usize) -> Option<i8> {
        self.at.get(prop).copied().filter(|&x| x != NO_VALUE)
    }

    /// :meth:`at` of each of ``props`` (None for a property that is None).
    fn at_each(&self, props: Vec<Option<usize>>) -> Vec<Option<i8>> {
        props.into_iter().map(|p| p.and_then(|p| self.at(p))).collect()
    }

    /// Pack derived values for ``props`` into little-endian bitmask bytes matching
    /// ``frontier._Bits.of`` / ``_CandidateEvaluator._input``: bit ``2*i + (0 if val else 1)``
    /// is set for every property with status rank >= ``min_rank``. If ``reject_below`` is true
    /// and any property has a value with status rank < ``min_rank``, returns ``None``.
    fn frontier_mask<'py>(
        &self,
        py: Python<'py>,
        props: Vec<Option<usize>>,
        min_rank: i8,
        reject_below: bool,
    ) -> Option<Bound<'py, PyBytes>> {
        let mut bytes = vec![0u8; (2 * props.len()).div_ceil(8).max(1)];
        for (i, p) in props.into_iter().enumerate() {
            if let Some(code) = p.and_then(|p| self.at(p)) {
                let rank = code >> 1;
                if rank < min_rank {
                    if reject_below {
                        return None;
                    }
                    continue;
                }
                let bit = 2 * i + usize::from((code & 1) == 0);
                bytes[bit / 8] |= 1 << (bit % 8);
            }
        }
        Some(PyBytes::new(py, &bytes))
    }

    /// Return `(pos_bytes, neg_bytes)` little-endian bitsets over `prop_map[table_prop] -> out_idx`
    /// for all derived (and non-overridden given) facts with `status >= min_rank`.
    fn frontier_pos_neg<'py>(
        &self,
        py: Python<'py>,
        prop_map: Vec<Option<usize>>,
        n_out: usize,
        min_rank: i8,
    ) -> (Bound<'py, PyBytes>, Bound<'py, PyBytes>) {
        let nbytes = n_out.div_ceil(8).max(1);
        let mut pos = vec![0u8; nbytes];
        let mut neg = vec![0u8; nbytes];
        for (p, &x) in self.at.iter().enumerate() {
            if x != NO_VALUE && (x >> 1) >= min_rank {
                if let Some(Some(out_i)) = prop_map.get(p) {
                    if (x & 1) != 0 {
                        pos[out_i >> 3] |= 1u8 << (out_i & 7);
                    } else {
                        neg[out_i >> 3] |= 1u8 << (out_i & 7);
                    }
                }
            }
        }
        for &(prop, value, status) in &self.given {
            let p = prop as usize;
            if self.at.get(p).copied().unwrap_or(NO_VALUE) == NO_VALUE && status >= min_rank {
                if let Some(Some(out_i)) = prop_map.get(p) {
                    if value {
                        pos[out_i >> 3] |= 1u8 << (out_i & 7);
                    } else {
                        neg[out_i >> 3] |= 1u8 << (out_i & 7);
                    }
                }
            }
        }
        (PyBytes::new(py, &pos), PyBytes::new(py, &neg))
    }

    /// How many of the facts the row was given are kept here (those about a property of the
    /// table).
    #[getter]
    fn n_given(&self) -> usize {
        self.given.len()
    }

    /// The theorems of the derived values of this row and of ``others``, rows of the same
    /// table: a set of bits, one per theorem of the table (``TheoryTable.theorem_ids`` names
    /// them). The same theorems give the same bytes.
    fn theorem_bits<'py>(&self, py: Python<'py>, others: Vec<PyRef<'py, PyRowResult>>) -> PyResult<Bound<'py, PyBytes>> {
        let names = &self.grounding.get().names;
        let mut bits = vec![0u8; names.tids.len().div_ceil(8)];
        for row in std::iter::once(self).chain(others.iter().map(|r| &**r)) {
            let grounding = row.grounding.get();
            if !Arc::ptr_eq(names, &grounding.names) {
                return Err(PyValueError::new_err("the rows are of different tables"));
            }
            for &(.., j) in &row.derived {
                let tid = grounding.inner.clause_tid[j as usize] as usize;
                bits[tid / 8] |= 1 << (tid % 8);
            }
        }
        Ok(PyBytes::new(py, &bits))
    }

    /// The ids of the properties to which this row and ``other``, a row of the same table, both
    /// give a value (derived, or among the facts they were given), and not the same one: in the
    /// order of the table's properties.
    fn differs<'py>(&self, py: Python<'py>, other: PyRef<'py, PyRowResult>) -> PyResult<Vec<Bound<'py, PyString>>> {
        let names = &self.grounding.get().names;
        if !Arc::ptr_eq(names, &other.grounding.get().names) {
            return Err(PyValueError::new_err("the rows are of different tables"));
        }
        let (mine, theirs) = (self.truth(), other.truth());
        Ok(tbe_kernels::theory::differing(&mine, &theirs)
            .into_iter()
            .map(|prop| names.props[prop as usize].bind(py).clone())
            .collect())
    }

    /// Return `True` iff this row and `other` (with the same table properties in order) agree on
    /// the exact set of known properties and their boolean values, without building Python dicts.
    fn same_values(&self, py: Python<'_>, other: PyRef<'_, PyRowResult>) -> PyResult<bool> {
        let a_names = &self.grounding.get().names;
        let b_names = &other.grounding.get().names;
        if !Arc::ptr_eq(a_names, b_names) {
            if a_names.props.len() != b_names.props.len() {
                return Err(PyValueError::new_err("the rows are of different tables"));
            }
            for (pa, pb) in a_names.props.iter().zip(&b_names.props) {
                if pa.as_ptr() != pb.as_ptr() && pa.bind(py).to_str()? != pb.bind(py).to_str()? {
                    return Err(PyValueError::new_err("the rows are of different tables"));
                }
            }
        }
        Ok(self.truth() == other.truth())
    }

    /// The ids of the properties with a derived value, in order.
    fn properties<'py>(&self, py: Python<'py>) -> Vec<Bound<'py, PyString>> {
        let names = &self.grounding.get().names;
        self.derived.iter().map(|&(prop, ..)| names.props[prop as usize].bind(py).clone()).collect()
    }

    /// The ids of the theorems of the derived values, each once, in order of first use.
    fn theorems<'py>(&self, py: Python<'py>) -> Vec<Bound<'py, PyString>> {
        let grounding = self.grounding.get();
        let mut seen = vec![false; grounding.names.tids.len()];
        let mut out = Vec::new();
        for &(.., j) in &self.derived {
            let tid = grounding.inner.clause_tid[j as usize] as usize;
            if !std::mem::replace(&mut seen[tid], true) {
                out.push(grounding.names.tids[tid].bind(py).clone());
            }
        }
        out
    }

    /// Return `{prop_id: bool}` for all facts (derived, plus given facts not overridden by
    /// derived) whose status rank is at least `min_rank`, without constructing Python `Derivation`
    /// objects.
    fn min_status_values<'py>(&self, py: Python<'py>, min_rank: i8) -> PyResult<Bound<'py, PyDict>> {
        let names = &self.grounding.get().names;
        let dict = PyDict::new(py);
        for &(prop, value, status, _) in &self.derived {
            if status >= min_rank {
                dict.set_item(names.props[prop as usize].bind(py), value)?;
            }
        }
        for &(prop, value, status) in &self.given {
            if self.at[prop as usize] == NO_VALUE && status >= min_rank {
                dict.set_item(names.props[prop as usize].bind(py), value)?;
            }
        }
        Ok(dict)
    }

    /// Return `{prop_id: bool}` for all facts (given and derived) whose status rank equals
    /// `exact_rank` (or `>= 0` when `exact_rank < 0`), without constructing Python `Derivation` objects.
    /// Fast bitmask extraction for `sparse_studies.recipe_pattern` on compound rows with no
    /// role-0 `given` facts: verifies every `ambient` property is true at `exact_rank`, and packs
    /// `props` (<= 64) truth bits at `exact_rank` into a `u64`. Returns `None` if `self.given` is
    /// non-empty, `props.len() > 64`, or any required property is missing/wrong-rank/false-ambient
    /// (caller falls back to exact Python error reporting).
    fn verified_pattern_bits(
        &self,
        props: Vec<Option<usize>>,
        ambient: Vec<Option<usize>>,
        exact_rank: i8,
    ) -> Option<u64> {
        if !self.given.is_empty() || props.len() > 64 {
            return None;
        }
        let true_code = (exact_rank << 1) | 1;
        for ap in ambient {
            let idx = ap?;
            if *self.at.get(idx)? != true_code {
                return None;
            }
        }
        let mut bits = 0u64;
        for (i, p) in props.into_iter().enumerate() {
            let idx = p?;
            let code = *self.at.get(idx)?;
            if code == NO_VALUE || (code >> 1) != exact_rank {
                return None;
            }
            if (code & 1) != 0 {
                bits |= 1u64 << i;
            }
        }
        Some(bits)
    }

    #[pyo3(signature = (exact_rank=-1))]
    fn status_values<'py>(&self, py: Python<'py>, exact_rank: i8) -> PyResult<Bound<'py, PyDict>> {
        let names = &self.grounding.get().names;
        let dict = PyDict::new(py);
        // Derived values match `Row.derivations` (where asserted/given facts are also in `derived`
        // or already present; mirror exact semantics: `derived` has all derived entries, and
        // `given` has asserted facts on role 0).
        for &(prop, value, status, _) in &self.derived {
            if exact_rank < 0 || status == exact_rank {
                dict.set_item(names.props[prop as usize].bind(py), value)?;
            }
        }
        for &(prop, value, status) in &self.given {
            let key = names.props[prop as usize].bind(py);
            if !dict.contains(key)? && (exact_rank < 0 || status == exact_rank) {
                dict.set_item(key, value)?;
            }
        }
        Ok(dict)
    }

    /// Return `(pos_props, neg_props)` for derived facts whose status rank is in `allowed_mask`
    /// (bit `rank`), mapped through `prop_map[table_prop_idx] -> Option<kb_prop_idx>`, preserving
    /// exact `derived` insertion order without materializing Python `Derivation` objects.
    fn kb_derived_props(&self, prop_map: Vec<Option<usize>>, allowed_mask: u8) -> (Vec<usize>, Vec<usize>) {
        let mut pos = Vec::new();
        let mut neg = Vec::new();
        for &(prop, value, status, _) in &self.derived {
            if status >= 0 && (allowed_mask & (1u8 << (status as u8))) != 0 {
                if let Some(Some(pi)) = prop_map.get(prop as usize) {
                    if value {
                        pos.push(*pi);
                    } else {
                        neg.push(*pi);
                    }
                }
            }
        }
        (pos, neg)
    }

    /// Construct the single derived `Derivation` for property number ``prop`` without filling the
    /// whole row, or None if ``prop`` was not derived in this row.
    #[pyo3(signature = (prop, make, statuses, fields=None))]
    fn derivation_at<'py>(
        &self,
        py: Python<'py>,
        prop: usize,
        make: Bound<'py, PyAny>,
        statuses: Vec<Bound<'py, PyAny>>,
        fields: Option<DerivationFields<'py>>,
    ) -> PyResult<Option<Bound<'py, PyAny>>> {
        if self.at.get(prop).copied().unwrap_or(NO_VALUE) == NO_VALUE {
            return Ok(None);
        }
        let Some(&entry) = self.derived.iter().rev().find(|&&(p, _, _, _)| p as usize == prop) else {
            return Ok(None);
        };
        let into = PyDict::new(py);
        let slots = fields.as_ref().and_then(|(names, _)| Slots::of(&make, names));
        let subjects: Vec<Bound<'py, PyAny>> = self.subjects.iter().map(|s| s.bind(py).clone()).collect();
        self.grounding.get().fill(
            py,
            &subjects,
            &[entry],
            &into,
            &make,
            &statuses,
            fields.as_ref(),
            slots.as_ref(),
            None,
        )?;
        Ok(into.get_item(self.grounding.get().names.props[prop].bind(py))?)
    }

    /// Return True if every clause in ``clauses`` (each a list of ``(prop_idx, value)``) is
    /// satisfied by this row or has at least two undecided literals (used by ``_plain_branch``).
    fn clauses_quiet(&self, clauses: Vec<Vec<(usize, bool)>>) -> bool {
        for clause in &clauses {
            let mut open = 0usize;
            let mut sat = false;
            for &(p, v) in clause {
                let tv = self.truth_at(p);
                if tv < 0 {
                    open += 1;
                    if open >= 2 {
                        sat = true;
                        break;
                    }
                } else if tv == v as i8 {
                    sat = true;
                    break;
                }
            }
            if !sat {
                return false;
            }
        }
        true
    }

    /// Like [`Self::clauses_quiet`], taking a pre-compiled [`PyQuietClauses`] object.
    fn clauses_quiet_compiled(&self, compiled: &PyQuietClauses) -> bool {
        for w in compiled.starts.windows(2) {
            let mut open = 0usize;
            let mut sat = false;
            for &(p, v) in &compiled.lits[w[0] as usize..w[1] as usize] {
                let tv = self.truth_at(p as usize);
                if tv < 0 {
                    open += 1;
                    if open >= 2 {
                        sat = true;
                        break;
                    }
                } else if tv == v as i8 {
                    sat = true;
                    break;
                }
            }
            if !sat {
                return false;
            }
        }
        true
    }

    /// Add the derived values to the dict ``into`` by property id, in order, each a derivation
    /// (as `Grounding.row` does: see there for ``make``, ``statuses`` and ``fields``).
    #[pyo3(signature = (into, make, statuses, fields=None))]
    fn fill<'py>(
        &self,
        py: Python<'py>,
        into: Bound<'py, PyDict>,
        make: Bound<'py, PyAny>,
        statuses: Vec<Bound<'py, PyAny>>,
        fields: Option<DerivationFields<'py>>,
    ) -> PyResult<()> {
        let slots = fields.as_ref().and_then(|(names, _)| Slots::of(&make, names));
        let subjects: Vec<Bound<'py, PyAny>> = self.subjects.iter().map(|s| s.bind(py).clone()).collect();
        self.grounding.get().fill(
            py,
            &subjects,
            &self.derived,
            &into,
            &make,
            &statuses,
            fields.as_ref(),
            slots.as_ref(),
            None,
        )
    }

    /// Like [`Self::fill`], but only materializes derived entries whose property index has
    /// ``keep[idx] == True`` (used by `content.grid` to avoid building secondary-property
    /// `Derivation` objects when only main properties are requested).
    #[pyo3(signature = (into, keep, make, statuses, fields=None))]
    fn fill_only<'py>(
        &self,
        py: Python<'py>,
        into: Bound<'py, PyDict>,
        keep: Vec<bool>,
        make: Bound<'py, PyAny>,
        statuses: Vec<Bound<'py, PyAny>>,
        fields: Option<DerivationFields<'py>>,
    ) -> PyResult<()> {
        let slots = fields.as_ref().and_then(|(names, _)| Slots::of(&make, names));
        let subjects: Vec<Bound<'py, PyAny>> = self.subjects.iter().map(|s| s.bind(py).clone()).collect();
        self.grounding.get().fill(
            py,
            &subjects,
            &self.derived,
            &into,
            &make,
            &statuses,
            fields.as_ref(),
            slots.as_ref(),
            Some(&keep),
        )
    }

    /// Directly build the `Cell` list for `pids` from this `RowResult` and `given` asserted
    /// derivations without constructing an intermediate Python `derivations` dict.
    #[pyo3(signature = (cell, cell_fields, deriv_make, deriv_statuses, deriv_fields, space, pids, prop_indices, given, values, cases, only, member, facts, names, shared_empty=false))]
    #[allow(clippy::too_many_arguments)]
    fn row_cells<'py>(
        &self,
        py: Python<'py>,
        cell: Bound<'py, PyAny>,
        cell_fields: Vec<Bound<'py, PyString>>,
        deriv_make: Bound<'py, PyAny>,
        deriv_statuses: Vec<Bound<'py, PyAny>>,
        deriv_fields: Option<DerivationFields<'py>>,
        space: Bound<'py, PyAny>,
        pids: Bound<'py, PyList>,
        prop_indices: Vec<Option<usize>>,
        given: Bound<'py, PyDict>,
        values: Bound<'py, PyDict>,
        cases: Bound<'py, PyDict>,
        only: Bound<'py, PyAny>,
        member: bool,
        facts: bool,
        names: (Bound<'py, PyAny>, Bound<'py, PyAny>, Bound<'py, PyAny>, Bound<'py, PyAny>),
        shared_empty: bool,
    ) -> PyResult<Bound<'py, PyList>> {
        if cell_fields.len() != 11 {
            return Err(PyValueError::new_err("a cell has eleven fields"));
        }
        if pids.len() != prop_indices.len() {
            return Err(PyValueError::new_err("pids and prop_indices must have the same length"));
        }
        let cell_slots = Slots::of(&cell, &cell_fields);
        let deriv_slots = deriv_fields.as_ref().and_then(|(fnames, _)| Slots::of(&deriv_make, fnames));
        let deriv_blank = match &deriv_fields {
            Some((fnames, rest)) if fnames.len() == 4 + rest.len() => {
                Some(deriv_make.getattr(pyo3::intern!(py, "__new__"))?)
            }
            Some(_) => return Err(PyValueError::new_err("fields: four names and one for each other value")),
            None => None,
        };
        let grounding = self.grounding.get();
        let g = &grounding.inner;
        let subjects: Vec<Bound<'py, PyAny>> = self.subjects.iter().map(|s| s.bind(py).clone()).collect();

        // Map property index -> last index in `self.derived` (matching dict overwrite semantics).
        let mut derived_at: Vec<u32> = vec![u32::MAX; g.n_props];
        for (idx, &(prop, ..)) in self.derived.iter().enumerate() {
            if let Some(slot) = derived_at.get_mut(prop as usize) {
                *slot = idx as u32;
            }
        }

        let (name_true, name_false, name_independent, name_unknown) = &names;
        let (value_attr, status_attr, problem_attr) =
            (pyo3::intern!(py, "value"), pyo3::intern!(py, "status"), pyo3::intern!(py, "problem"));
        let none = py.None().into_bound(py);
        let no_cases = PyTuple::empty(py).into_any();
        let (yes, no) = (PyBool::new(py, true).to_owned().into_any(), PyBool::new(py, false).to_owned().into_any());
        let shared_sources = if shared_empty { Some(PyDict::new(py).into_any()) } else { None };
        let shared_flags = if shared_empty { Some(PyList::empty(py).into_any()) } else { None };
        let any_given = !given.is_empty();
        let any_values = !values.is_empty();
        let any_only = only.len()? != 0;
        let any_cases = !cases.is_empty();
        let mut val_slots: Option<Option<Slots>> = None;
        let mut given_deriv_slots: Option<Option<Slots>> = None;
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
        let make_cell = |parts: [&Bound<'py, PyAny>; 11]| -> PyResult<Bound<'py, PyAny>> {
            match &cell_slots {
                Some(slots) => slots.make(py, parts.into_iter()),
                None => cell.call1(PyTuple::new(py, parts)?),
            }
        };
        let flag = |x: bool| if x { &yes } else { &no };

        let lit_cap = 2 * grounding.n_roles * g.n_props;
        let mut literals: Vec<*mut ffi::PyObject> = vec![std::ptr::null_mut(); lit_cap];
        let mut touched: Vec<usize> = Vec::with_capacity(self.derived.len().min(lit_cap));
        let py_true = PyBool::new(py, true).as_ptr();
        let py_false = PyBool::new(py, false).as_ptr();
        let mut prem_ptrs: Vec<*mut ffi::PyObject> = Vec::with_capacity(16);

        let build_result: PyResult<Vec<Bound<'py, PyAny>>> = (|| {
            let mut groups: [Vec<Bound<'py, PyAny>>; 4] = Default::default();
            let mut out: Vec<Bound<'py, PyAny>> = Vec::with_capacity(if facts { 0 } else { pids.len() });

            for (pid, p_idx_opt) in pids.iter().zip(prop_indices.iter().copied()) {
                let v = if any_values { values.get_item(&pid)? } else { None };
                let (mut independent, mut recorded_unknown) = (false, false);
                if let Some(v) = &v {
                    let value = read_slot(&mut val_slots, v, &val_attrs, 0)?;
                    independent = value.as_ptr() == name_independent.as_ptr() || value.eq(name_independent)?;
                    recorded_unknown = !independent
                        && (value.as_ptr() == name_unknown.as_ptr() || value.eq(name_unknown)?);
                }

                let di = p_idx_opt
                    .and_then(|pi| derived_at.get(pi).copied())
                    .filter(|&x| x != u32::MAX);
                let given_d = if di.is_none() && any_given {
                    given.get_item(&pid)?
                } else {
                    None
                };
                let has_d = di.is_some() || given_d.is_some();

                let derived_cases = if v.is_none() && !has_d && any_cases {
                    cases.get_item(&pid)?
                } else {
                    None
                };
                let derived_cases: Option<(Bound<'py, PyAny>, Bound<'py, PyAny>)> = match derived_cases {
                    Some(x) => Some(x.extract()?),
                    None => None,
                };

                if facts && !independent && !has_d && derived_cases.is_none() && !recorded_unknown {
                    continue;
                }

                // Materialize Derivation only if present for this cell.
                let (d_obj, d_truth, d_status): (Option<Bound<'py, PyAny>>, bool, Option<Bound<'py, PyAny>>) =
                    if let Some(di) = di {
                        let (prop, value, status, j) = self.derived[di as usize];
                        let clause_lits = g.clause_lits(j as usize);
                        prem_ptrs.clear();
                        for (a, b, w) in clause_lits {
                            if a == 0 && b == prop && w == value {
                                continue;
                            }
                            let at = 2 * (a as usize * g.n_props + b as usize) + w as usize;
                            let mut lit_ptr = literals[at];
                            if lit_ptr.is_null() {
                                unsafe {
                                    let tptr = ffi::PyTuple_New(3);
                                    if tptr.is_null() {
                                        return Err(PyErr::fetch(py));
                                    }
                                    let subj_ptr = subjects[a as usize].as_ptr();
                                    let prop_ptr = grounding.names.props[b as usize].as_ptr();
                                    let bool_ptr = if !w { py_true } else { py_false };
                                    ffi::Py_INCREF(subj_ptr);
                                    ffi::Py_INCREF(prop_ptr);
                                    ffi::Py_INCREF(bool_ptr);
                                    ffi::PyTuple_SET_ITEM(tptr, 0, subj_ptr);
                                    ffi::PyTuple_SET_ITEM(tptr, 1, prop_ptr);
                                    ffi::PyTuple_SET_ITEM(tptr, 2, bool_ptr);
                                    literals[at] = tptr;
                                    touched.push(at);
                                    lit_ptr = tptr;
                                }
                            }
                            prem_ptrs.push(lit_ptr);
                        }
                        let premises_ptr = unsafe {
                            let tptr = ffi::PyTuple_New(prem_ptrs.len() as ffi::Py_ssize_t);
                            if tptr.is_null() {
                                return Err(PyErr::fetch(py));
                            }
                            for (idx, &lp) in prem_ptrs.iter().enumerate() {
                                ffi::Py_INCREF(lp);
                                ffi::PyTuple_SET_ITEM(tptr, idx as ffi::Py_ssize_t, lp);
                            }
                            tptr
                        };
                        let premises: Bound<'py, PyAny> = unsafe { Bound::from_owned_ptr(py, premises_ptr) };
                        let status_obj = deriv_statuses
                            .get(status as usize)
                            .ok_or_else(|| PyKeyError::new_err("a derivation uses a status outside content.STATUSES"))?;
                        let tid = grounding.names.tids[g.clause_tid[j as usize] as usize].bind(py);
                        let d = match (&deriv_blank, &deriv_fields) {
                            (Some(new), Some((fnames, rest))) => {
                                let val_bound = PyBool::new(py, value);
                                let first: [&Bound<'py, PyAny>; 4] =
                                    [val_bound.as_any(), status_obj, tid.as_any(), &premises];
                                let fvals = first.into_iter().chain(rest.iter());
                                match &deriv_slots {
                                    Some(slots) => slots.make(py, fvals)?,
                                    None => {
                                        let d = new.call1((&deriv_make,))?;
                                        for (name, x) in fnames.iter().zip(fvals) {
                                            let ok = unsafe {
                                                ffi::PyObject_GenericSetAttr(d.as_ptr(), name.as_ptr(), x.as_ptr())
                                            };
                                            if ok != 0 {
                                                return Err(PyErr::fetch(py));
                                            }
                                        }
                                        d
                                    }
                                }
                            }
                            _ => deriv_make.call1((value, status_obj, tid, &premises))?,
                        };
                        (Some(d), value, Some(status_obj.clone()))
                    } else if let Some(gd) = given_d {
                        let truth = read_slot(&mut given_deriv_slots, &gd, &deriv_attrs, 0)?.is_truthy()?;
                        let st = read_slot(&mut given_deriv_slots, &gd, &deriv_attrs, 1)?;
                        (Some(gd), truth, Some(st))
                    } else {
                        (None, false, None)
                    };

                let d_any = d_obj.as_ref().unwrap_or(&none);
                let in_only = |pid: &Bound<'py, PyAny>| -> PyResult<bool> { Ok(any_only && only.contains(pid)?) };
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

                if facts {
                    let (group, made) = if independent {
                        let status = read_slot(&mut val_slots, v.as_ref().unwrap(), &val_attrs, 1)?;
                        (
                            2,
                            make_cell([
                                &space,
                                &pid,
                                name_independent,
                                &status,
                                d_any,
                                &no,
                                empty_sources,
                                empty_flags,
                                &none,
                                flag(member),
                                &no_cases,
                            ])?,
                        )
                    } else if let Some(d) = &d_obj {
                        let st = d_status.as_ref().unwrap();
                        (
                            if d_truth { 0 } else { 1 },
                            make_cell([
                                &space,
                                &pid,
                                if d_truth { name_true } else { name_false },
                                st,
                                d,
                                &no,
                                empty_sources,
                                empty_flags,
                                &none,
                                flag(in_only(&pid)?),
                                &no_cases,
                            ])?,
                        )
                    } else if let Some((derived, status)) = &derived_cases {
                        (
                            2,
                            make_cell([
                                &space,
                                &pid,
                                name_independent,
                                status,
                                &none,
                                &no,
                                empty_sources,
                                empty_flags,
                                &none,
                                flag(member),
                                derived,
                            ])?,
                        )
                    } else {
                        let problem = read_slot(&mut val_slots, v.as_ref().unwrap(), &val_attrs, 2)?;
                        (
                            3,
                            make_cell([
                                &space,
                                &pid,
                                name_unknown,
                                &none,
                                &none,
                                &yes,
                                empty_sources,
                                empty_flags,
                                &problem,
                                &no,
                                &no_cases,
                            ])?,
                        )
                    };
                    groups[group].push(made);
                    continue;
                }

                let (value, status, known) = if independent {
                    (name_independent, read_slot(&mut val_slots, v.as_ref().unwrap(), &val_attrs, 1)?, true)
                } else if let Some((_, status)) = &derived_cases {
                    (name_independent, status.clone(), true)
                } else if d_obj.is_some() {
                    (if d_truth { name_true } else { name_false }, d_status.unwrap(), true)
                } else {
                    (name_unknown, none.clone(), false)
                };
                let problem = if recorded_unknown {
                    read_slot(&mut val_slots, v.as_ref().unwrap(), &val_attrs, 2)?
                } else {
                    none.clone()
                };
                let witness_only = member && known && (d_obj.is_none() || in_only(&pid)?);
                let cases_any = derived_cases.as_ref().map_or(&no_cases, |x| &x.0);
                out.push(make_cell([
                    &space,
                    &pid,
                    value,
                    &status,
                    d_any,
                    flag(recorded_unknown),
                    empty_sources,
                    empty_flags,
                    &problem,
                    flag(witness_only),
                    cases_any,
                ])?);
            }
            if facts {
                out = groups.into_iter().flatten().collect();
            }
            Ok(out)
        })();

        for at in touched {
            unsafe {
                ffi::Py_DECREF(literals[at]);
            }
        }
        PyList::new(py, build_result?)
    }
}

impl PyRowResult {
    /// Truth value of property `p` in this row (1 true, 0 false, or -1 unknown) without allocating.
    #[inline]
    fn truth_at(&self, p: usize) -> i8 {
        if let Some(&x) = self.at.get(p) {
            if x != NO_VALUE {
                return x & 1;
            }
        }
        for &(prop, value, _) in &self.given {
            if prop as usize == p {
                return value as i8;
            }
        }
        -1
    }

    /// Per property: its value in the row (1 true, 0 false), derived or given, or -1.
    fn truth(&self) -> Vec<i8> {
        let mut out: Vec<i8> = self.at.iter().map(|&x| if x == NO_VALUE { -1 } else { x & 1 }).collect();
        for &(prop, value, _) in &self.given {
            if out[prop as usize] < 0 {
                out[prop as usize] = value as i8;
            }
        }
        out
    }
}

/// Where a class keeps the fields of its instances, when it keeps them in slots and makes an
/// instance as `object` does: a new instance is then allocated and its fields written in place,
/// which is what `object.__new__` and `object.__setattr__` for each field come to.
pub(crate) struct Slots {
    class: *mut pyo3::ffi::PyTypeObject,
    /// per field, in the order given: the offset of its slot in an instance
    offsets: Vec<isize>,
}

impl Slots {
    /// The slots of the fields `names` of `class`, if every one is a slot holding an object, of
    /// this class itself, and the class does not make its instances in a way of its own.
    pub(crate) fn of(class: &Bound<'_, PyAny>, names: &[Bound<'_, PyString>]) -> Option<Self> {
        use pyo3::ffi;
        let class = class.cast::<pyo3::types::PyType>().ok()?;
        let tp = class.as_type_ptr();
        // SAFETY: `tp` is a live type object, and so is `object`; reading their fields needs
        // the GIL, which a `Bound` shows is held.
        let plain = unsafe {
            (*tp).tp_new.map(|f| f as usize) == (*(&raw mut ffi::PyBaseObject_Type)).tp_new.map(|f| f as usize)
                && (*tp).tp_alloc.is_some()
                && (*tp).tp_itemsize == 0
                && ffi::PyType_HasFeature(tp, ffi::Py_TPFLAGS_IS_ABSTRACT) == 0
        };
        if !plain {
            return None;
        }
        let mut offsets = Vec::with_capacity(names.len());
        for name in names {
            let member = class.getattr(name).ok()?;
            // SAFETY: an object whose type is `member_descriptor` is a `PyMemberDescrObject`,
            // whose `d_member` points to the member's definition, alive as long as the class.
            let offset = unsafe {
                if ffi::Py_TYPE(member.as_ptr()) != &raw mut ffi::PyMemberDescr_Type {
                    return None;
                }
                let member = member.as_ptr() as *mut ffi::PyMemberDescrObject;
                let def = (*member).d_member;
                if (*member).d_common.d_type != tp || (*def).type_code != ffi::Py_T_OBJECT_EX {
                    return None;
                }
                (*def).offset
            };
            if offset < std::mem::size_of::<ffi::PyObject>() as isize
                || offset as usize + std::mem::size_of::<*mut ffi::PyObject>() > unsafe { (*tp).tp_basicsize } as usize
            {
                return None;
            }
            offsets.push(offset);
        }
        Some(Self { class: tp, offsets })
    }

    /// A new instance with its fields set to `values`, one per field.
    pub(crate) fn make<'a, 'py: 'a>(
        &self,
        py: Python<'py>,
        values: impl Iterator<Item = &'a Bound<'py, PyAny>>,
    ) -> PyResult<Bound<'py, PyAny>> {
        use pyo3::ffi;
        // SAFETY: the class allocates instances with `tp_alloc` (checked in `of`), which
        // returns one with every slot null; each slot is at its offset within the instance
        // and takes an owned reference.
        unsafe {
            let d = (*self.class).tp_alloc.unwrap()(self.class, 0);
            if d.is_null() {
                return Err(PyErr::fetch(py));
            }
            let d = Bound::from_owned_ptr(py, d);
            let mut n = 0;
            for (&offset, x) in self.offsets.iter().zip(values) {
                let slot = (d.as_ptr() as *mut u8).offset(offset) as *mut *mut ffi::PyObject;
                debug_assert!((*slot).is_null());
                *slot = x.clone().into_ptr();
                n += 1;
            }
            debug_assert_eq!(n, self.offsets.len());
            Ok(d)
        }
    }

    /// A new instance with its fields set from borrowed raw `PyObject*` pointers (`INCREF`d
    /// directly into each slot). Caller must ensure `ptrs.len() == self.offsets.len()` and
    /// every pointer is a valid non-null `PyObject*`.
    pub(crate) unsafe fn make_borrowed<'py>(
        &self,
        py: Python<'py>,
        ptrs: &[*mut pyo3::ffi::PyObject],
    ) -> PyResult<Bound<'py, PyAny>> {
        use pyo3::ffi;
        debug_assert_eq!(ptrs.len(), self.offsets.len());
        unsafe {
            let d = (*self.class).tp_alloc.unwrap()(self.class, 0);
            if d.is_null() {
                return Err(PyErr::fetch(py));
            }
            let d = Bound::from_owned_ptr(py, d);
            for (&offset, &p) in self.offsets.iter().zip(ptrs.iter()) {
                let slot = (d.as_ptr() as *mut u8).offset(offset) as *mut *mut ffi::PyObject;
                debug_assert!((*slot).is_null());
                ffi::Py_INCREF(p);
                *slot = p;
            }
            Ok(d)
        }
    }

    /// The slots of the fields `names` of `class` for reading only, if every one is a
    /// `Py_T_OBJECT_EX` member descriptor of this class and the class uses default attribute lookup.
    pub(crate) fn of_read(class: &Bound<'_, PyAny>, names: &[Bound<'_, PyString>]) -> Option<Self> {
        use pyo3::ffi;
        let class = class.cast::<pyo3::types::PyType>().ok()?;
        let tp = class.as_type_ptr();
        // SAFETY: `tp` is a live type object, and so is `object`; reading their fields needs
        // the GIL, which a `Bound` shows is held.
        let plain_get = unsafe {
            (*tp).tp_getattro.map(|f| f as usize)
                == (*(&raw mut ffi::PyBaseObject_Type)).tp_getattro.map(|f| f as usize)
        };
        if !plain_get {
            return None;
        }
        let mut offsets = Vec::with_capacity(names.len());
        for name in names {
            let member = class.getattr(name).ok()?;
            // SAFETY: an object whose type is `member_descriptor` is a `PyMemberDescrObject`,
            // whose `d_member` points to the member's definition, alive as long as the class.
            let offset = unsafe {
                if ffi::Py_TYPE(member.as_ptr()) != &raw mut ffi::PyMemberDescr_Type {
                    return None;
                }
                let member = member.as_ptr() as *mut ffi::PyMemberDescrObject;
                let def = (*member).d_member;
                if (*member).d_common.d_type != tp || (*def).type_code != ffi::Py_T_OBJECT_EX {
                    return None;
                }
                (*def).offset
            };
            if offset < std::mem::size_of::<ffi::PyObject>() as isize
                || offset as usize + std::mem::size_of::<*mut ffi::PyObject>()
                    > unsafe { (*tp).tp_basicsize } as usize
            {
                return None;
            }
            offsets.push(offset);
        }
        Some(Self { class: tp, offsets })
    }

    #[inline(always)]
    pub(crate) fn matches_ptr(&self, obj: *mut pyo3::ffi::PyObject) -> bool {
        // SAFETY: `obj` is a live Python object and the GIL is held.
        unsafe { pyo3::ffi::Py_TYPE(obj) == self.class }
    }

    /// Borrow the raw `PyObject*` in slot `i` of `obj`. Caller must verify `matches_ptr(obj)`.
    /// Returns null if the slot is unset.
    #[inline(always)]
    pub(crate) unsafe fn read_ptr_unchecked(
        &self,
        obj: *mut pyo3::ffi::PyObject,
        i: usize,
    ) -> *mut pyo3::ffi::PyObject {
        *((obj as *mut u8).offset(self.offsets[i]) as *mut *mut pyo3::ffi::PyObject)
    }

    /// The first two fields of `d` (the value and the status of a derivation), if it is an
    /// instance of the class itself and has both.
    fn read<'py>(&self, d: &Bound<'py, PyAny>) -> Option<(Bound<'py, PyAny>, Bound<'py, PyAny>)> {
        use pyo3::ffi;
        // SAFETY: an instance of the class itself has the class's slots at their offsets, each
        // null or a reference the instance owns.
        unsafe {
            if ffi::Py_TYPE(d.as_ptr()) != self.class {
                return None;
            }
            let slot = |i: usize| {
                let x = *((d.as_ptr() as *mut u8).offset(self.offsets[i]) as *mut *mut ffi::PyObject);
                Bound::from_borrowed_ptr_or_opt(d.py(), x)
            };
            Some((slot(0)?, slot(1)?))
        }
    }
}

/// Pre-compiled flat clause list for [`PyRowResult::clauses_quiet_compiled`].
#[pyclass(name = "QuietClauses", module = "topology_by_example._query", frozen)]
pub struct PyQuietClauses {
    starts: Vec<u32>,
    lits: Vec<(u32, bool)>,
}

#[pymethods]
impl PyQuietClauses {
    #[new]
    fn new(clauses: Vec<Vec<(usize, bool)>>) -> Self {
        let mut starts = Vec::with_capacity(clauses.len() + 1);
        let mut lits = Vec::new();
        starts.push(0);
        for cl in clauses {
            for (p, v) in cl {
                lits.push((p as u32, v));
            }
            starts.push(lits.len() as u32);
        }
        PyQuietClauses { starts, lits }
    }

    fn __bool__(&self) -> bool {
        self.starts.len() > 1
    }
}

/// Pre-compiled flat transfer clause list for `_plain_branch`: each literal is `(role_idx, prop_idx, value)`,
/// where `role_idx == 0` is `result`, `1..=k` is `arg1..argk`, and `u8::MAX` is an unknown role.
#[pyclass(name = "QuietTransferClauses", module = "topology_by_example._query", frozen)]
pub struct PyQuietTransferClauses {
    starts: Vec<u32>,
    lits: Vec<(u8, u32, bool)>,
}

#[pymethods]
impl PyQuietTransferClauses {
    #[new]
    fn new(clauses: Vec<Vec<(u8, usize, bool)>>) -> Self {
        let mut starts = Vec::with_capacity(clauses.len() + 1);
        let mut lits = Vec::new();
        starts.push(0);
        for cl in clauses {
            for (r, p, v) in cl {
                lits.push((r, p as u32, v));
            }
            starts.push(lits.len() as u32);
        }
        PyQuietTransferClauses { starts, lits }
    }

    fn __bool__(&self) -> bool {
        self.starts.len() > 1
    }

    /// Return True iff every transfer clause is satisfied or has at least two distinct undecided
    /// `(subject_id, prop_idx, value)` literals across `rows` (indexed by `role_idx`).
    fn is_quiet(&self, rows: Vec<PyRef<'_, PyRowResult>>, subj_ids: Vec<u32>) -> bool {
        let n_rows = rows.len();
        if subj_ids.len() != n_rows {
            return false;
        }
        for w in self.starts.windows(2) {
            let mut first_open: Option<(u32, u32, bool)> = None;
            let mut sat = false;
            for &(role, p, v) in &self.lits[w[0] as usize..w[1] as usize] {
                let r_idx = role as usize;
                if r_idx >= n_rows {
                    return false;
                }
                let tv = rows[r_idx].truth_at(p as usize);
                if tv < 0 {
                    let item = (subj_ids[r_idx], p, v);
                    if let Some(first) = first_open {
                        if first != item {
                            sat = true;
                            break;
                        }
                    } else {
                        first_open = Some(item);
                    }
                } else if tv == v as i8 {
                    sat = true;
                    break;
                }
            }
            if !sat {
                return false;
            }
        }
        true
    }
}
