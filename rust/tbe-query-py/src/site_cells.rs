//! Binding of the cell table of a site build (`tbe_site::cells`): the builder hands over its
//! cells once (`CellTable`), read here from its own objects, and asks for the markup of the
//! parts of its pages that have an item for every cell (`CellMarkup`, which a view holds and the
//! native renderer writes where the page prints it). What the markup needs of the model's words
//! is asked of the builder (`host`) the first time a page needs it, where the markup is asked for.

use std::sync::{Arc, Mutex, OnceLock};

use pyo3::exceptions::{PyKeyError, PyValueError};
use pyo3::intern;
use pyo3::prelude::*;
use pyo3::types::{PyDict, PyString, PyTuple};
use rustc_hash::FxHashMap;
use tbe_site::cells::{self, Cell, Missing, Premise, Spec, Table};
use tbe_site::examples;
use tbe_site::reasons;
use tbe_site::minijinja::Value;

/// `CellTable(spaces, properties, main, space_order, cells, listed, shown, theorems, values,
/// draft, witness_only, hows, drafts, host)`: `spaces` are `(id, whether a member of a family)`;
/// `properties` those of the tables in their order (the first `main`) and then the others;
/// `cells` the builder's cells by `(space, property)`; `listed` and `shown` the cells of each
/// space's facts; `theorems` gives each theorem 1 if the reason of a step by it about the space
/// alone reads the same for every space, plus 2 if it has side conditions; `values` the markup
/// of true, false, independent and unknown; `hows` the ways a value without a reason is known
/// (inside a sentence, and with a capital), in the order of `tbe_site::cells::HOW_*`. `host`
/// answers `supply(kind, a, b, flag, root)` (the string of a slot: `tbe_site::cells`) and
/// `reason(space, property)` (the reason of a derived value: inside a sentence, with a capital).
#[pyclass(name = "CellTable")]
pub struct PyCellTable {
    table: Arc<Table>,
    host: Py<PyAny>,
    spaces: Vec<String>,
    properties: Vec<String>,
    theorems: Vec<String>,
    space_index: FxHashMap<String, u32>,
    property_index: FxHashMap<String, u32>,
    theorem_index: FxHashMap<String, u32>,
    /// the roots of the pages that have asked for markup
    roots: Mutex<Vec<String>>,
    /// what the reasons of the derived values read of the model (`reason_model`): without it
    /// the builder words every reason
    reasons: OnceLock<ReasonModel>,
    /// the builder's words the reasons are made of, each asked for once
    lexicon: Mutex<Lexicon>,
}

/// The model of the reasons (`tbe_site::reasons`), and the ids of what it numbers.
struct ReasonModel {
    model: reasons::Model,
    conditions: Vec<String>,
    /// the spaces that are arguments and none of the table's: subjects from its count on
    others: Vec<String>,
}

#[derive(Default)]
struct Lexicon {
    words: FxHashMap<(bool, u32), reasons::Words>,
    subjects: FxHashMap<u32, String>,
    theorems: FxHashMap<u32, String>,
}

impl reasons::Lexicon for Lexicon {
    fn words(&self, condition: bool, id: u32) -> &reasons::Words {
        &self.words[&(condition, id)]
    }
    fn subject(&self, subject: u32) -> &str {
        &self.subjects[&subject]
    }
}

/// Markup of a part of a page, made of the cell table (or of the table of the studies' examples)
/// where it is printed.
#[pyclass(name = "CellMarkup")]
pub struct PyCellMarkup {
    pub value: Value,
}

#[pymethods]
impl PyCellMarkup {
    fn __html__(&self) -> PyResult<String> {
        if let Some(markup) = self.value.downcast_object_ref::<examples::Markup>() {
            let mut out = String::new();
            markup
                .table
                .write(markup.study, markup.root, &markup.list, &mut out)
                .map_err(|_| PyValueError::new_err("the markup of examples could not be written"))?;
            return Ok(out);
        }
        let markup = self.value.downcast_object_ref::<cells::Markup>().expect("markup of cells");
        let mut out = String::new();
        markup
            .table
            .write(&markup.spec, markup.root, &mut out)
            .map_err(|_| PyValueError::new_err("the markup of cells could not be written"))?;
        Ok(out)
    }

    fn __str__(&self) -> PyResult<String> {
        self.__html__()
    }

    fn __bool__(&self) -> bool {
        self.value.is_true()
    }
}

fn text<'a>(x: &'a Bound<'_, PyAny>) -> PyResult<&'a str> {
    x.cast::<PyString>()?.to_str()
}

impl PyCellTable {
    fn space(&self, id: &str) -> PyResult<u32> {
        self.space_index.get(id).copied().ok_or_else(|| PyKeyError::new_err(format!("space {id}")))
    }

    fn property(&self, id: &str) -> PyResult<u32> {
        self.property_index.get(id).copied().ok_or_else(|| PyKeyError::new_err(format!("property {id}")))
    }

    fn root(&self, root: &str) -> PyResult<u8> {
        let mut roots = self.roots.lock().unwrap();
        if let Some(k) = roots.iter().position(|r| r == root) {
            return Ok(k as u8);
        }
        if roots.len() == 255 {
            return Err(PyValueError::new_err("too many depths of pages"));
        }
        roots.push(root.to_owned());
        Ok(roots.len() as u8 - 1)
    }

    /// The reason of the derived value of `cell`, inside a sentence and with a capital, made
    /// here of the builder's words (`tbe_site::reasons`); `None` where the builder words it.
    fn native_reason_locked(
        &self,
        host: &Bound<'_, PyAny>,
        cell: u32,
        lexicon: &mut Lexicon,
    ) -> PyResult<Option<(String, String)>> {
        let Some(held) = self.reasons.get() else {
            return Ok(None);
        };
        let Some(groups) = held.model.groups(&self.table, cell) else {
            return Ok(None);
        };
        let py = host.py();
        let (space, _) = self.table.cell_of(cell);
        let theorem = self.table.cells[cell as usize].theorem;
        if !lexicon.theorems.contains_key(&theorem) {
            let name = host.call_method1(intern!(py, "theorem_name"), (&self.theorems[theorem as usize],))?;
            lexicon.theorems.insert(theorem, text(&name)?.to_owned());
        }
        for (subject, items) in &groups {
            if *subject != space && !lexicon.subjects.contains_key(subject) {
                let id = match self.spaces.get(*subject as usize) {
                    Some(id) => id,
                    None => &held.others[*subject as usize - self.spaces.len()],
                };
                let name = host.call_method1(intern!(py, "subject"), (id,))?;
                lexicon.subjects.insert(*subject, text(&name)?.to_owned());
            }
            for item in items {
                let key = (item.condition, item.id);
                if lexicon.words.contains_key(&key) {
                    continue;
                }
                let id = if item.condition { &held.conditions[item.id as usize] } else { &self.properties[item.id as usize] };
                type Forms = (String, bool, bool, String, String, String, String, bool, bool);
                let (adjective, lacks, has, not_one, not_many, one, many, negative_one, negative_many): Forms =
                    host.call_method1(intern!(py, "words"), (item.condition, id))?.extract()?;
                lexicon.words.insert(
                    key,
                    reasons::Words {
                        adjective,
                        copular: [lacks, has],
                        verb: [[not_one, not_many], [one, many]],
                        negative: [negative_one, negative_many],
                    },
                );
            }
        }
        let plain = reasons::reason(&groups, space, &lexicon.theorems[&theorem], &*lexicon);
        let capital = reasons::cap_html(&plain);
        Ok(Some((plain, capital)))
    }

    fn native_reason(&self, host: &Bound<'_, PyAny>, cell: u32) -> PyResult<Option<(String, String)>> {
        let mut lexicon = self.lexicon.lock().unwrap();
        self.native_reason_locked(host, cell, &mut lexicon)
    }

    /// Supply all items in `missing` for `root` by querying `self.host`.
    fn supply_missing(&self, py: Python<'_>, missing: Vec<Missing>, root: &str) -> PyResult<()> {
        if missing.is_empty() {
            return Ok(());
        }
        let host = self.host.bind(py);
        let supply_attr = intern!(py, "supply");
        let reason_attr = intern!(py, "reason");
        let mut slot_reqs: Vec<cells::Slot> = Vec::new();
        let mut reason_cells: Vec<u32> = Vec::new();
        for m in missing {
            match m {
                Missing::Slot(slot) => slot_reqs.push(slot),
                Missing::Reason(cell) => reason_cells.push(cell),
            }
        }

        let mut slots = Vec::with_capacity(slot_reqs.len());
        if slot_reqs.len() >= 16 && host.hasattr(intern!(py, "supply_batch"))? {
            let args: Vec<(u8, &str, &str, bool)> = slot_reqs
                .iter()
                .map(|slot| {
                    let (a, b) = (slot.a() as usize, slot.b());
                    let (first, second, flag): (&str, &str, bool) = match slot.kind() {
                        cells::SPACE_NAME | cells::SPACE_FILTER | cells::SPACE_LINK | cells::SPACE_PROOFS
                        | cells::ARG_LINK => (&self.spaces[a], "", false),
                        cells::ASKED | cells::CONDITIONS => (&self.spaces[a], &self.properties[b as usize], false),
                        cells::CONDITIONS_THM => (&self.spaces[a], &self.theorems[b as usize], false),
                        cells::STEP_HEAD => (&self.theorems[a], "", false),
                        _ => (&self.properties[a], "", b != 0),
                    };
                    (slot.kind(), first, second, flag)
                })
                .collect();
            let batch_out: Vec<String> = host
                .call_method1(intern!(py, "supply_batch"), (args, root))?
                .extract()?;
            for (slot, s) in slot_reqs.into_iter().zip(batch_out) {
                slots.push((slot, s));
            }
        } else {
            for slot in slot_reqs {
                let (a, b) = (slot.a() as usize, slot.b());
                let (first, second, flag): (&str, &str, bool) = match slot.kind() {
                    cells::SPACE_NAME | cells::SPACE_FILTER | cells::SPACE_LINK | cells::SPACE_PROOFS
                    | cells::ARG_LINK => (&self.spaces[a], "", false),
                    cells::ASKED | cells::CONDITIONS => (&self.spaces[a], &self.properties[b as usize], false),
                    cells::CONDITIONS_THM => (&self.spaces[a], &self.theorems[b as usize], false),
                    cells::STEP_HEAD => (&self.theorems[a], "", false),
                    _ => (&self.properties[a], "", b != 0),
                };
                let s = host.call_method1(supply_attr, (slot.kind(), first, second, flag, root))?;
                slots.push((slot, text(&s)?.to_owned()));
            }
        }

        let mut reasons: Vec<(u32, cells::ReasonSupply)> = Vec::with_capacity(reason_cells.len());
        // (the reasons this call has asked for, by what names them for other spaces)
        let mut asked: FxHashMap<Box<[u32]>, usize> = FxHashMap::default();
        if let Some(held) = self.reasons.get().filter(|_| reason_cells.len() >= 128) {
            enum Plan {
                Alias(u32, usize),
                Known(u32, u32),
                Native(u32, usize, Option<Box<[u32]>>),
                Py(u32, [String; 2], Option<Box<[u32]>>),
            }
            let mut plans: Vec<Plan> = Vec::with_capacity(reason_cells.len());
            let mut native_jobs: Vec<(u32, u32, Vec<(u32, Vec<reasons::Item>)>)> = Vec::new();
            let mut lexicon = self.lexicon.lock().unwrap();
            for cell in reason_cells {
                let (s, p) = self.table.cell_of(cell);
                let c = self.table.cells[cell as usize];
                if c.flags & cells::PRESENT == 0 || c.theorem == cells::NONE {
                    return Err(PyKeyError::new_err(format!(
                        "no derived value of {} for {}",
                        self.properties[p as usize], self.spaces[s as usize]
                    )));
                }
                let key = self.table.reason_key(cell);
                if let Some(key) = &key {
                    if let Some(&k) = asked.get(key) {
                        plans.push(Plan::Alias(cell, k));
                        continue;
                    }
                    if let Some(n) = self.table.known_reason(key) {
                        plans.push(Plan::Known(cell, n));
                        continue;
                    }
                    asked.insert(key.clone(), plans.len());
                }
                if let Some(groups) = held.model.groups(&self.table, cell) {
                    let theorem = c.theorem;
                    if !lexicon.theorems.contains_key(&theorem) {
                        let name = host.call_method1(intern!(py, "theorem_name"), (&self.theorems[theorem as usize],))?;
                        lexicon.theorems.insert(theorem, text(&name)?.to_owned());
                    }
                    for (subject, items) in &groups {
                        if *subject != s && !lexicon.subjects.contains_key(subject) {
                            let id = match self.spaces.get(*subject as usize) {
                                Some(id) => id,
                                None => &held.others[*subject as usize - self.spaces.len()],
                            };
                            let name = host.call_method1(intern!(py, "subject"), (id,))?;
                            lexicon.subjects.insert(*subject, text(&name)?.to_owned());
                        }
                        for item in items {
                            let wkey = (item.condition, item.id);
                            if lexicon.words.contains_key(&wkey) {
                                continue;
                            }
                            let id = if item.condition {
                                &held.conditions[item.id as usize]
                            } else {
                                &self.properties[item.id as usize]
                            };
                            type Forms = (String, bool, bool, String, String, String, String, bool, bool);
                            let (adjective, lacks, has, not_one, not_many, one, many, negative_one, negative_many): Forms =
                                host.call_method1(intern!(py, "words"), (item.condition, id))?.extract()?;
                            lexicon.words.insert(
                                wkey,
                                reasons::Words {
                                    adjective,
                                    copular: [lacks, has],
                                    verb: [[not_one, not_many], [one, many]],
                                    negative: [negative_one, negative_many],
                                },
                            );
                        }
                    }
                    let job_idx = native_jobs.len();
                    native_jobs.push((s, theorem, groups));
                    plans.push(Plan::Native(cell, job_idx, key));
                } else {
                    let (plain, capital): (String, String) = host
                        .call_method1(
                            reason_attr,
                            (&self.spaces[s as usize], &self.properties[p as usize]),
                        )?
                        .extract()?;
                    plans.push(Plan::Py(cell, [plain, capital], key));
                }
            }
            let lex_ref: &Lexicon = &lexicon;
            let mut rendered: Vec<Option<[String; 2]>> = py.detach(|| {
                tbe_kernels::par::map_indexed(&native_jobs, 0, 256, |(space, theorem, groups)| {
                    let plain = reasons::reason(groups, *space, &lex_ref.theorems[theorem], lex_ref);
                    let capital = reasons::cap_html(&plain);
                    Some([plain, capital])
                })
            });
            drop(lexicon);
            for plan in plans {
                match plan {
                    Plan::Alias(cell, k) => reasons.push((cell, cells::ReasonSupply::Alias(k))),
                    Plan::Known(cell, n) => reasons.push((cell, cells::ReasonSupply::Known(n))),
                    Plan::Native(cell, idx, key) => {
                        let pair = rendered[idx].take().unwrap();
                        reasons.push((cell, cells::ReasonSupply::New(pair, key)));
                    }
                    Plan::Py(cell, pair, key) => {
                        reasons.push((cell, cells::ReasonSupply::New(pair, key)));
                    }
                }
            }
        } else {
            let mut lexicon = self.lexicon.lock().unwrap();
            for cell in reason_cells {
                let (s, p) = self.table.cell_of(cell);
                let c = self.table.cells[cell as usize];
                if c.flags & cells::PRESENT == 0 || c.theorem == cells::NONE {
                    return Err(PyKeyError::new_err(format!(
                        "no derived value of {} for {}",
                        self.properties[p as usize], self.spaces[s as usize]
                    )));
                }
                let key = self.table.reason_key(cell);
                if let Some(key) = &key {
                    if let Some(&k) = asked.get(key) {
                        reasons.push((cell, cells::ReasonSupply::Alias(k)));
                        continue;
                    }
                    if let Some(n) = self.table.known_reason(key) {
                        reasons.push((cell, cells::ReasonSupply::Known(n)));
                        continue;
                    }
                    asked.insert(key.clone(), reasons.len());
                }
                let (plain, capital): (String, String) = match self.native_reason_locked(host, cell, &mut lexicon)? {
                    Some(words) => words,
                    None => host
                        .call_method1(
                            reason_attr,
                            (&self.spaces[s as usize], &self.properties[p as usize]),
                        )?
                        .extract()?,
                };
                reasons.push((cell, cells::ReasonSupply::New([plain, capital], key)));
            }
            drop(lexicon);
        }
        py.detach(|| self.table.supply_with_aliases(slots, reasons));
        Ok(())
    }

    /// Ask the builder for what `spec` needs and has not been supplied, and give its markup.
    fn markup(&self, py: Python<'_>, spec: Spec, root: &str) -> PyResult<PyCellMarkup> {
        let root_number = self.root(root)?;
        let missing = self.table.missing(&spec, root_number);
        self.supply_missing(py, missing, root)?;
        Ok(PyCellMarkup {
            value: Value::from_object(cells::Markup { table: self.table.clone(), spec, root: root_number }),
        })
    }

    pub(crate) fn table(&self) -> Arc<Table> {
        self.table.clone()
    }

    pub(crate) fn space_idx(&self, space: &str) -> Option<u32> {
        self.space_index.get(space).copied()
    }

    pub(crate) fn property_name(&self, p: u32) -> &str {
        &self.properties[p as usize]
    }

    pub(crate) fn property_idx(&self, prop: &str) -> Option<u32> {
        self.property_index.get(prop).copied()
    }

    pub(crate) fn warm_spaces_root(
        &self,
        py: Python<'_>,
        root: &str,
        space_specs: &[(u32, Vec<u32>)],
    ) -> PyResult<u8> {
        let root_number = self.root(root)?;
        let mut specs = Vec::with_capacity(space_specs.len() * 3);
        for (s, how_places) in space_specs {
            specs.push(Spec::Rows { space: *s });
            if !self.table.listed[*s as usize].is_empty() {
                specs.push(Spec::Facts { space: *s });
            }
            let own: Vec<(u32, Option<String>, Option<String>)> = how_places
                .iter()
                .map(|&pl| (pl, Some(String::new()), None))
                .collect();
            specs.push(Spec::Proofs { space: *s, own });
        }
        let missing = py.detach(|| self.table.missing_batch(&specs, root_number));
        self.supply_missing(py, missing, root)?;
        Ok(root_number)
    }

    pub(crate) fn warm_properties_root(
        &self,
        py: Python<'_>,
        root: &str,
        props: &[(u32, bool, bool, bool)],
    ) -> PyResult<u8> {
        let root_number = self.root(root)?;
        let mut specs = Vec::with_capacity(props.len() * 2);
        for &(p, is_main, has_t, has_f) in props {
            if is_main {
                specs.push(Spec::Column { property: p });
            } else {
                if has_t {
                    specs.push(Spec::FactSpaces { property: p, value: true });
                }
                if has_f {
                    specs.push(Spec::FactSpaces { property: p, value: false });
                }
            }
        }
        let missing = py.detach(|| self.table.missing_batch(&specs, root_number));
        self.supply_missing(py, missing, root)?;
        Ok(root_number)
    }

    pub(crate) fn derived_theorem_idx(&self, theorem: &str) -> Option<u32> {
        match self.theorem_index.get(theorem) {
            Some(&t) if !self.table.derived[t as usize].is_empty() => Some(t),
            _ => None,
        }
    }

    pub(crate) fn warm_derived_root(&self, py: Python<'_>, root: &str) -> PyResult<u8> {
        let root_number = self.root(root)?;
        let specs: Vec<Spec> = (0..self.table.derived.len())
            .filter(|&t| !self.table.derived[t].is_empty())
            .map(|t| Spec::Derived { theorem: t as u32 })
            .collect();
        let missing = py.detach(|| self.table.missing_batch(&specs, root_number));
        self.supply_missing(py, missing, root)?;
        Ok(root_number)
    }
}

#[pymethods]
impl PyCellTable {
    #[new]
    #[allow(clippy::too_many_arguments)]
    fn new(
        py: Python<'_>,
        spaces: Vec<(String, bool)>,
        properties: Vec<String>,
        main: usize,
        space_order: Vec<String>,
        cells: &Bound<'_, PyDict>,
        listed: &Bound<'_, PyDict>,
        shown: &Bound<'_, PyDict>,
        theorems: &Bound<'_, PyDict>,
        values: [String; 4],
        draft: String,
        witness_only: String,
        hows: Vec<(String, String)>,
        drafts: bool,
        host: Py<PyAny>,
    ) -> PyResult<Self> {
        if hows.len() != cells::HOW_FIXED || main > properties.len() {
            return Err(PyValueError::new_err("the cell table's fixed parts"));
        }
        let space_index: FxHashMap<String, u32> =
            spaces.iter().enumerate().map(|(k, (id, _))| (id.clone(), k as u32)).collect();
        let property_index: FxHashMap<String, u32> =
            properties.iter().enumerate().map(|(k, id)| (id.clone(), k as u32)).collect();
        let mut theorem_ids = Vec::with_capacity(theorems.len());
        let mut theorem_index = FxHashMap::default();
        let (mut theorem_own, mut theorem_conditions) = (Vec::new(), Vec::new());
        for (id, flags) in theorems.iter() {
            let id = text(&id)?.to_owned();
            let flags: u8 = flags.extract()?;
            theorem_index.insert(id.clone(), theorem_ids.len() as u32);
            theorem_ids.push(id);
            theorem_own.push(flags & 1 != 0);
            theorem_conditions.push(if flags & 2 == 0 {
                0
            } else if flags & 4 != 0 {
                2
            } else {
                1
            });
        }
        let n = properties.len();
        let name = |k: &Bound<'_, PyAny>| -> PyResult<u32> {
            let id = text(k)?;
            space_index.get(id).copied().ok_or_else(|| PyKeyError::new_err(format!("space {id}")))
        };
        let order = space_order
            .iter()
            .map(|id| space_index.get(id).copied().ok_or_else(|| PyKeyError::new_err(format!("space {id}"))))
            .collect::<PyResult<Vec<u32>>>()?;
        // the facts of each space, as the numbers of their properties
        let facts = |by_space: &Bound<'_, PyDict>| -> PyResult<Vec<Vec<u32>>> {
            let mut out = vec![Vec::new(); spaces.len()];
            for (sid, xs) in by_space.iter() {
                let s = name(&sid)? as usize;
                for x in xs.try_iter()? {
                    let p = x?.getattr(intern!(py, "property"))?;
                    let p = text(&p)?;
                    out[s].push(
                        *property_index.get(p).ok_or_else(|| PyKeyError::new_err(format!("property {p}")))?,
                    );
                }
            }
            Ok(out)
        };
        let (listed, shown) = (facts(listed)?, facts(shown)?);
        // which cells a page shows a section for (their premises must be cells too)
        let mut sectioned = vec![false; spaces.len() * n];
        for s in 0..spaces.len() {
            for p in (0..main as u32).chain(shown[s].iter().copied()) {
                sectioned[s * n + p as usize] = true;
            }
        }
        let mut table_cells = vec![Cell { theorem: cells::NONE, ..Default::default() }; spaces.len() * n];
        let mut cell_how = vec![cells::NONE; spaces.len() * n];
        let mut premises: Vec<Premise> = Vec::new();
        let value_attr = intern!(py, "value");
        let status_attr = intern!(py, "status");
        let rec_unk_attr = intern!(py, "recorded_unknown");
        let problem_attr = intern!(py, "problem");
        let witness_only_attr = intern!(py, "witness_only");
        let cases_attr = intern!(py, "cases");
        let derivation_attr = intern!(py, "derivation");
        let theorem_attr = intern!(py, "theorem");
        let family_attr = intern!(py, "family");
        let premises_attr = intern!(py, "premises");
        let s_true_ptr = intern!(py, "true").as_ptr();
        let s_false_ptr = intern!(py, "false").as_ptr();
        let s_ind_ptr = intern!(py, "independent").as_ptr();
        let s_unk_ptr = intern!(py, "unknown").as_ptr();
        let s_lean_ptr = intern!(py, "lean").as_ptr();
        let py_none = unsafe { pyo3::ffi::Py_None() };
        let py_true = unsafe { pyo3::ffi::Py_True() };
        let py_false = unsafe { pyo3::ffi::Py_False() };
        let value_ptr = value_attr.as_ptr();
        let status_ptr = status_attr.as_ptr();
        let rec_unk_ptr = rec_unk_attr.as_ptr();
        let problem_ptr = problem_attr.as_ptr();
        let witness_only_ptr = witness_only_attr.as_ptr();
        let cases_ptr = cases_attr.as_ptr();
        let derivation_ptr = derivation_attr.as_ptr();
        let theorem_ptr = theorem_attr.as_ptr();
        let family_ptr = family_attr.as_ptr();
        let premises_ptr = premises_attr.as_ptr();

        #[inline]
        unsafe fn fast_str<'a>(py: Python<'a>, ptr: *mut pyo3::ffi::PyObject) -> PyResult<&'a str> {
            let mut len: pyo3::ffi::Py_ssize_t = 0;
            let data = unsafe { pyo3::ffi::PyUnicode_AsUTF8AndSize(ptr, &mut len) };
            if data.is_null() {
                return Err(PyErr::fetch(py));
            }
            Ok(unsafe { std::str::from_utf8_unchecked(std::slice::from_raw_parts(data as *const u8, len as usize)) })
        }

        #[inline]
        unsafe fn fast_truthy(py: Python<'_>, ptr: *mut pyo3::ffi::PyObject, py_true: *mut pyo3::ffi::PyObject, py_false: *mut pyo3::ffi::PyObject, py_none: *mut pyo3::ffi::PyObject) -> PyResult<bool> {
            if ptr == py_true {
                return Ok(true);
            }
            if ptr == py_false || ptr == py_none {
                return Ok(false);
            }
            let r = unsafe { pyo3::ffi::PyObject_IsTrue(ptr) };
            if r < 0 {
                Err(PyErr::fetch(py))
            } else {
                Ok(r != 0)
            }
        }

        #[inline]
        unsafe fn fast_getattr(py: Python<'_>, obj: *mut pyo3::ffi::PyObject, attr: *mut pyo3::ffi::PyObject) -> PyResult<*mut pyo3::ffi::PyObject> {
            let p = unsafe { pyo3::ffi::PyObject_GetAttr(obj, attr) };
            if p.is_null() {
                Err(PyErr::fetch(py))
            } else {
                Ok(p)
            }
        }

        let cells_ptr = cells.as_ptr();
        let mut pos: pyo3::ffi::Py_ssize_t = 0;
        let mut k_ptr: *mut pyo3::ffi::PyObject = std::ptr::null_mut();
        let mut x_ptr: *mut pyo3::ffi::PyObject = std::ptr::null_mut();
        while unsafe { pyo3::ffi::PyDict_Next(cells_ptr, &mut pos, &mut k_ptr, &mut x_ptr) } != 0 {
            if unsafe { pyo3::ffi::PyTuple_Check(k_ptr) } == 0 || unsafe { pyo3::ffi::PyTuple_GET_SIZE(k_ptr) } < 2 {
                return Err(PyValueError::new_err("cell key must be a 2-tuple"));
            }
            let s_str = unsafe { fast_str(py, pyo3::ffi::PyTuple_GET_ITEM(k_ptr, 0))? };
            let p_str = unsafe { fast_str(py, pyo3::ffi::PyTuple_GET_ITEM(k_ptr, 1))? };
            let (Some(&s), Some(&p)) = (space_index.get(s_str), property_index.get(p_str)) else {
                continue; // (no page shows it)
            };
            let index = s as usize * n + p as usize;
            if !sectioned[index] {
                continue; // (unsectioned secondary cell: never shown in rows, facts, proofs, or derived)
            }
            let value_obj = unsafe { fast_getattr(py, x_ptr, value_ptr)? };
            let value = if value_obj == s_true_ptr {
                cells::TRUE
            } else if value_obj == s_false_ptr {
                cells::FALSE
            } else if value_obj == s_unk_ptr {
                cells::UNKNOWN
            } else if value_obj == s_ind_ptr {
                cells::INDEPENDENT
            } else {
                let res = unsafe { fast_str(py, value_obj) };
                let parsed = match res {
                    Ok("true") => Ok(cells::TRUE),
                    Ok("false") => Ok(cells::FALSE),
                    Ok("independent") => Ok(cells::INDEPENDENT),
                    Ok("unknown") => Ok(cells::UNKNOWN),
                    Ok(other) => Err(PyValueError::new_err(format!("a cell's value {other:?}"))),
                    Err(e) => Err(e),
                };
                unsafe { pyo3::ffi::Py_DECREF(value_obj) };
                parsed?
            };
            if value_obj == s_true_ptr || value_obj == s_false_ptr || value_obj == s_unk_ptr || value_obj == s_ind_ptr {
                unsafe { pyo3::ffi::Py_DECREF(value_obj) };
            }
            let mut flags = cells::PRESENT;
            let status_obj = unsafe { fast_getattr(py, x_ptr, status_ptr)? };
            if status_obj == s_lean_ptr {
                flags |= cells::LEAN;
                unsafe { pyo3::ffi::Py_DECREF(status_obj) };
            } else if status_obj != py_none {
                let is_lean = unsafe { fast_str(py, status_obj) }.map(|s| s == "lean");
                unsafe { pyo3::ffi::Py_DECREF(status_obj) };
                if is_lean? {
                    flags |= cells::LEAN;
                }
            } else {
                unsafe { pyo3::ffi::Py_DECREF(status_obj) };
            }
            let explained = if value == cells::UNKNOWN {
                let ru = unsafe { fast_getattr(py, x_ptr, rec_unk_ptr)? };
                let ru_t = unsafe { fast_truthy(py, ru, py_true, py_false, py_none) };
                unsafe { pyo3::ffi::Py_DECREF(ru) };
                if ru_t? {
                    let pr = unsafe { fast_getattr(py, x_ptr, problem_ptr)? };
                    let has_pr = pr != py_none;
                    unsafe { pyo3::ffi::Py_DECREF(pr) };
                    has_pr
                } else {
                    false
                }
            } else {
                false
            };
            if explained {
                flags |= cells::EXPLAINED;
            }
            let wo = unsafe { fast_getattr(py, x_ptr, witness_only_ptr)? };
            let wo_t = unsafe { fast_truthy(py, wo, py_true, py_false, py_none) };
            unsafe { pyo3::ffi::Py_DECREF(wo) };
            if wo_t? {
                flags |= cells::WITNESS_ONLY;
            }
            let ca = unsafe { fast_getattr(py, x_ptr, cases_ptr)? };
            let ca_t = unsafe { fast_truthy(py, ca, py_true, py_false, py_none) };
            unsafe { pyo3::ffi::Py_DECREF(ca) };
            if ca_t? {
                flags |= cells::CASES;
            }
            let mut theorem = cells::NONE;
            let mut range = (0u32, 0u32);
            let mut how = if explained { cells::HOW_OPEN } else { cells::HOW_UNKNOWN };
            let d_obj = unsafe { fast_getattr(py, x_ptr, derivation_ptr)? };
            if d_obj != py_none {
                flags |= cells::DERIVATION;
                let t_obj = unsafe { fast_getattr(py, d_obj, theorem_ptr) };
                let t_obj = match t_obj {
                    Ok(v) => v,
                    Err(e) => {
                        unsafe { pyo3::ffi::Py_DECREF(d_obj) };
                        return Err(e);
                    }
                };
                if t_obj == py_none {
                    unsafe { pyo3::ffi::Py_DECREF(t_obj) };
                    flags |= cells::ASSERTED;
                    let f_obj = unsafe { fast_getattr(py, d_obj, family_ptr) };
                    unsafe { pyo3::ffi::Py_DECREF(d_obj) };
                    let f_obj = f_obj?;
                    how = if f_obj == py_none { cells::HOW_DIRECT } else { cells::HOW_FAMILY };
                    unsafe { pyo3::ffi::Py_DECREF(f_obj) };
                } else {
                    let t_res = unsafe { fast_str(py, t_obj) }.and_then(|ts| {
                        theorem_index
                            .get(ts)
                            .copied()
                            .ok_or_else(|| PyKeyError::new_err(format!("theorem {ts}")))
                    });
                    unsafe { pyo3::ffi::Py_DECREF(t_obj) };
                    theorem = match t_res {
                        Ok(tid) => tid,
                        Err(e) => {
                            unsafe { pyo3::ffi::Py_DECREF(d_obj) };
                            return Err(e);
                        }
                    };
                    how = cells::NONE;
                    let start = premises.len();
                    let ps_obj = unsafe { fast_getattr(py, d_obj, premises_ptr) };
                    unsafe { pyo3::ffi::Py_DECREF(d_obj) };
                    let ps_obj = ps_obj?;
                    let mut whole = true;
                    if unsafe { pyo3::ffi::PyTuple_Check(ps_obj) } != 0 {
                        let pn = unsafe { pyo3::ffi::PyTuple_GET_SIZE(ps_obj) };
                        for i in 0..pn {
                            let pr = unsafe { pyo3::ffi::PyTuple_GET_ITEM(ps_obj, i) };
                            let pr_res: PyResult<bool> = (|| {
                                if unsafe { pyo3::ffi::PyTuple_Check(pr) } == 0 || unsafe { pyo3::ffi::PyTuple_GET_SIZE(pr) } < 3 {
                                    return Err(PyValueError::new_err("premise must be a 3-tuple"));
                                }
                                let ps_s = unsafe { fast_str(py, pyo3::ffi::PyTuple_GET_ITEM(pr, 0))? };
                                let pp_s = unsafe { fast_str(py, pyo3::ffi::PyTuple_GET_ITEM(pr, 1))? };
                                let pv = unsafe { fast_truthy(py, pyo3::ffi::PyTuple_GET_ITEM(pr, 2), py_true, py_false, py_none)? };
                                match (space_index.get(ps_s), property_index.get(pp_s)) {
                                    (Some(&ps_i), Some(&pp_i)) => {
                                        premises.push(Premise { space: ps_i, property: pp_i, value: pv });
                                        Ok(true)
                                    }
                                    _ => Ok(false),
                                }
                            })();
                            match pr_res {
                                Ok(ok) => whole &= ok,
                                Err(e) => {
                                    unsafe { pyo3::ffi::Py_DECREF(ps_obj) };
                                    return Err(e);
                                }
                            }
                        }
                        unsafe { pyo3::ffi::Py_DECREF(ps_obj) };
                    } else if unsafe { pyo3::ffi::PyList_Check(ps_obj) } != 0 {
                        let pn = unsafe { pyo3::ffi::PyList_GET_SIZE(ps_obj) };
                        for i in 0..pn {
                            let pr = unsafe { pyo3::ffi::PyList_GET_ITEM(ps_obj, i) };
                            let pr_res: PyResult<bool> = (|| {
                                if unsafe { pyo3::ffi::PyTuple_Check(pr) } == 0 || unsafe { pyo3::ffi::PyTuple_GET_SIZE(pr) } < 3 {
                                    return Err(PyValueError::new_err("premise must be a 3-tuple"));
                                }
                                let ps_s = unsafe { fast_str(py, pyo3::ffi::PyTuple_GET_ITEM(pr, 0))? };
                                let pp_s = unsafe { fast_str(py, pyo3::ffi::PyTuple_GET_ITEM(pr, 1))? };
                                let pv = unsafe { fast_truthy(py, pyo3::ffi::PyTuple_GET_ITEM(pr, 2), py_true, py_false, py_none)? };
                                match (space_index.get(ps_s), property_index.get(pp_s)) {
                                    (Some(&ps_i), Some(&pp_i)) => {
                                        premises.push(Premise { space: ps_i, property: pp_i, value: pv });
                                        Ok(true)
                                    }
                                    _ => Ok(false),
                                }
                            })();
                            match pr_res {
                                Ok(ok) => whole &= ok,
                                Err(e) => {
                                    unsafe { pyo3::ffi::Py_DECREF(ps_obj) };
                                    return Err(e);
                                }
                            }
                        }
                        unsafe { pyo3::ffi::Py_DECREF(ps_obj) };
                    } else {
                        let ps_bound = unsafe { Bound::from_owned_ptr(py, ps_obj) };
                        for premise in ps_bound.try_iter()? {
                            let premise = premise?;
                            let premise = premise.cast::<PyTuple>()?;
                            let (ps_b, pp_b) = (premise.get_item(0)?, premise.get_item(1)?);
                            match (space_index.get(text(&ps_b)?), property_index.get(text(&pp_b)?)) {
                                (Some(&ps_i), Some(&pp_i)) => premises.push(Premise {
                                    space: ps_i,
                                    property: pp_i,
                                    value: premise.get_item(2)?.is_truthy()?,
                                }),
                                _ => whole = false,
                            }
                        }
                    }
                    if !whole {
                        return Err(PyKeyError::new_err(format!(
                            "a premise of {} for {} is no value of a listed space",
                            properties[p as usize], spaces[s as usize].0
                        )));
                    }
                    range = (start as u32, (premises.len() - start) as u32);
                }
            } else {
                unsafe { pyo3::ffi::Py_DECREF(d_obj) };
            }
            if value == cells::INDEPENDENT {
                how = cells::HOW_CASES;
            }
            table_cells[index] = Cell { value, flags, theorem, premises: range };
            cell_how[index] = how;
        }
        let mut table = Table {
            spaces: spaces.iter().map(|(id, member)| cells::Space { id: cells::escape(id), member: *member }).collect(),
            properties: properties.iter().map(|id| cells::escape(id)).collect(),
            main,
            space_order: order,
            cells: table_cells,
            premises,
            listed,
            shown,
            theorem_own,
            theorem_conditions,
            derived: Vec::new(),
            fact_spaces: [Vec::new(), Vec::new()],
            fixed: cells::Fixed { values, draft, witness_only },
            drafts,
            supplied: Default::default(),
        };
        table.index_derived(theorem_ids.len());
        table.start(hows.into_iter().map(|(a, b)| [a, b]).collect(), cell_how);
        Ok(PyCellTable {
            table: Arc::new(table),
            host,
            spaces: spaces.into_iter().map(|(id, _)| id).collect(),
            properties,
            theorems: theorem_ids,
            space_index,
            property_index,
            theorem_index,
            roots: Mutex::new(Vec::new()),
            reasons: OnceLock::new(),
            lexicon: Default::default(),
        })
    }

    /// Hand over what the reasons of the derived values read of the model, so that they are
    /// worded here (`tbe_site::reasons`) of the forms `host.words(is a side condition, id)`
    /// gives, the subjects `host.subject(space)` and the names `host.theorem_name(theorem)`.
    /// `conditions`: each side condition with the literals that imply it; `theorems`: for each
    /// theorem its side conditions as `(role, condition)` (role 0: the space itself; k: its
    /// k-th argument) and, where its forward clause needs none, `(operator, that clause as
    /// (role, property, value))`; `spaces`: for each space of the table its operator and its
    /// arguments.
    fn reason_model(
        &self,
        conditions: Vec<(String, Vec<(String, bool)>)>,
        theorems: &Bound<'_, PyDict>,
        spaces: &Bound<'_, PyDict>,
    ) -> PyResult<()> {
        type Clause = Vec<(u8, String, bool)>;
        type TheoremIn = (Vec<(u8, String)>, Option<(String, Clause)>);
        let condition_index: FxHashMap<&str, u32> =
            conditions.iter().enumerate().map(|(k, (id, _))| (id.as_str(), k as u32)).collect();
        let mut operators: FxHashMap<String, u32> = FxHashMap::default();
        let mut operator = |id: String| -> u32 {
            let next = operators.len() as u32;
            *operators.entry(id).or_insert(next)
        };
        let mut model_theorems: Vec<Option<reasons::Theorem>> = (0..self.theorems.len()).map(|_| None).collect();
        for (tid, given) in theorems.iter() {
            let Some(&t) = self.theorem_index.get(text(&tid)?) else {
                continue;
            };
            let (conds, forward): TheoremIn = given.extract()?;
            let conds = conds
                .into_iter()
                .map(|(role, cid)| {
                    let c = condition_index
                        .get(cid.as_str())
                        .ok_or_else(|| PyKeyError::new_err(format!("condition {cid}")))?;
                    Ok((role, *c))
                })
                .collect::<PyResult<Vec<_>>>()?;
            let forward = forward.map(|(op, clause)| {
                let clause = clause
                    .into_iter()
                    .map(|(role, q, v)| (role, self.property_index.get(&q).copied().unwrap_or(cells::NONE), v))
                    .collect();
                (operator(op), clause)
            });
            model_theorems[t as usize] = Some(reasons::Theorem { conditions: conds, forward });
        }
        let Some(model_theorems) = model_theorems.into_iter().collect::<Option<Vec<_>>>() else {
            return Err(PyKeyError::new_err("reason_model: a theorem of the table is not given"));
        };
        let mut others: Vec<String> = Vec::new();
        let mut other_index: FxHashMap<String, u32> = FxHashMap::default();
        let mut model_spaces: Vec<reasons::Space> =
            (0..self.spaces.len()).map(|_| reasons::Space { operator: cells::NONE, args: Vec::new() }).collect();
        for (sid, given) in spaces.iter() {
            let Some(&s) = self.space_index.get(text(&sid)?) else {
                continue;
            };
            let (op, args): (Option<String>, Vec<String>) = given.extract()?;
            let args = args
                .into_iter()
                .map(|a| match self.space_index.get(&a) {
                    Some(&k) => k,
                    None => *other_index.entry(a.clone()).or_insert_with(|| {
                        others.push(a);
                        (self.spaces.len() + others.len() - 1) as u32
                    }),
                })
                .collect();
            model_spaces[s as usize] = reasons::Space { operator: op.map_or(cells::NONE, &mut operator), args };
        }
        let implied_by = conditions
            .iter()
            .map(|(_, lits)| lits.iter().filter_map(|(q, v)| Some((*self.property_index.get(q)?, *v))).collect())
            .collect();
        let held = ReasonModel {
            model: reasons::Model { theorems: model_theorems, spaces: model_spaces, implied_by },
            conditions: conditions.into_iter().map(|(id, _)| id).collect(),
            others,
        };
        self.reasons
            .set(held)
            .map_err(|_| PyValueError::new_err("reason_model: the table has its model already"))
    }

    /// The reason of the derived value of a property on a space as it is worded here (inside a
    /// sentence, and with a capital), or None where the builder words it: for the tests.
    fn native_reason_of(&self, py: Python<'_>, space: &str, property: &str) -> PyResult<Option<(String, String)>> {
        let cell = self.table.cell_index(self.space(space)?, self.property(property)?);
        self.native_reason(self.host.bind(py), cell)
    }

    /// Compute native reasons for every derived cell of `spaces` (filtered to `properties` when
    /// provided) in one batch call, returning `(unique_reasons, [(space, property, reason_idx)])`.
    /// Each cell is worded directly by `native_reason_locked` with zero shortcutting.
    #[pyo3(signature = (spaces, properties=None, threads=None))]
    fn native_reasons_for_spaces(
        &self,
        py: Python<'_>,
        spaces: Vec<String>,
        properties: Option<Vec<String>>,
        threads: Option<usize>,
    ) -> PyResult<Py<PyAny>> {
        let Some(held) = self.reasons.get() else {
            let empty_u = pyo3::types::PyList::empty(py);
            let empty_e = pyo3::types::PyList::empty(py);
            return Ok(PyTuple::new(py, [empty_u.as_any(), empty_e.as_any()])?.into_any().unbind());
        };
        let host = self.host.bind(py);
        let prop_indices: Vec<u32> = match properties {
            Some(ps) => ps
                .iter()
                .filter_map(|p| self.property_index.get(p).copied())
                .collect(),
            None => (0..self.properties.len() as u32).collect(),
        };
        let space_indices: Vec<u32> = spaces
            .iter()
            .filter_map(|s| self.space_index.get(s).copied())
            .collect();
        let mut lexicon = self.lexicon.lock().unwrap();
        // Deduplicate by `reason_key(cell)` first so ~330k own-space duplicates skip group
        // construction and string formatting entirely; warm lexicon entries under the GIL, then
        // render all remaining unique jobs in parallel outside the GIL.
        let mut key_to_job: FxHashMap<Box<[u32]>, usize> = FxHashMap::default();
        let mut jobs: Vec<(u32, u32, Vec<(u32, Vec<reasons::Item>)>)> = Vec::new();
        let mut cell_jobs: Vec<(u32, u32, usize)> = Vec::new();
        for &s in &space_indices {
            for &p in &prop_indices {
                let cell = self.table.cell_index(s, p);
                let c = self.table.cells[cell as usize];
                if c.flags & cells::PRESENT == 0
                    || c.flags & cells::DERIVATION == 0
                    || c.flags & cells::ASSERTED != 0
                    || c.value == cells::INDEPENDENT
                {
                    continue;
                }
                let rkey = self.table.reason_key(cell);
                if let Some(ref k) = rkey {
                    if let Some(&jidx) = key_to_job.get(k) {
                        cell_jobs.push((s, p, jidx));
                        continue;
                    }
                }
                let Some(groups) = held.model.groups(&self.table, cell) else {
                    continue;
                };
                let theorem = c.theorem;
                if !lexicon.theorems.contains_key(&theorem) {
                    let name = host.call_method1(intern!(py, "theorem_name"), (&self.theorems[theorem as usize],))?;
                    lexicon.theorems.insert(theorem, text(&name)?.to_owned());
                }
                for (subject, items) in &groups {
                    if *subject != s && !lexicon.subjects.contains_key(subject) {
                        let id = match self.spaces.get(*subject as usize) {
                            Some(id) => id,
                            None => &held.others[*subject as usize - self.spaces.len()],
                        };
                        let name = host.call_method1(intern!(py, "subject"), (id,))?;
                        lexicon.subjects.insert(*subject, text(&name)?.to_owned());
                    }
                    for item in items {
                        let key = (item.condition, item.id);
                        if lexicon.words.contains_key(&key) {
                            continue;
                        }
                        let id = if item.condition {
                            &held.conditions[item.id as usize]
                        } else {
                            &self.properties[item.id as usize]
                        };
                        type Forms = (String, bool, bool, String, String, String, String, bool, bool);
                        let (adjective, lacks, has, not_one, not_many, one, many, negative_one, negative_many): Forms =
                            host.call_method1(intern!(py, "words"), (item.condition, id))?.extract()?;
                        lexicon.words.insert(
                            key,
                            reasons::Words {
                                adjective,
                                copular: [lacks, has],
                                verb: [[not_one, not_many], [one, many]],
                                negative: [negative_one, negative_many],
                            },
                        );
                    }
                }
                let jidx = jobs.len();
                jobs.push((s, theorem, groups));
                if let Some(k) = rkey {
                    key_to_job.insert(k, jidx);
                }
                cell_jobs.push((s, p, jidx));
            }
        }
        let lex_ref: &Lexicon = &lexicon;
        let max_threads = threads.unwrap_or(0);
        let rendered_plains: Vec<String> = py.detach(|| {
            if max_threads == 1 {
                jobs.iter()
                    .map(|(space, theorem, groups)| {
                        reasons::reason(groups, *space, &lex_ref.theorems[theorem], lex_ref)
                    })
                    .collect()
            } else {
                tbe_kernels::par::map_indexed(&jobs, max_threads, 256, |(space, theorem, groups)| {
                    reasons::reason(groups, *space, &lex_ref.theorems[theorem], lex_ref)
                })
            }
        });
        drop(lexicon);
        let mut unique: Vec<(String, String)> = Vec::new();
        let mut unique_map: FxHashMap<String, u32> = FxHashMap::default();
        let mut job_to_unique: Vec<u32> = Vec::with_capacity(rendered_plains.len());
        for plain in rendered_plains {
            let idx = match unique_map.get(&plain) {
                Some(&i) => i,
                None => {
                    let capital = reasons::cap_html(&plain);
                    let i = unique.len() as u32;
                    unique.push((plain.clone(), capital));
                    unique_map.insert(plain, i);
                    i
                }
            };
            job_to_unique.push(idx);
        }
        let py_unique = pyo3::types::PyList::empty(py);
        for (plain, capital) in &unique {
            let tup = PyTuple::new(py, [PyString::new(py, plain), PyString::new(py, capital)])?;
            py_unique.append(tup)?;
        }
        let mut py_spaces: Vec<Option<Bound<'_, PyString>>> = vec![None; self.spaces.len()];
        for &s in &space_indices {
            py_spaces[s as usize] = Some(PyString::new(py, &self.spaces[s as usize]));
        }
        let mut py_props: Vec<Option<Bound<'_, PyString>>> = vec![None; self.properties.len()];
        for &p in &prop_indices {
            py_props[p as usize] = Some(PyString::new(py, &self.properties[p as usize]));
        }
        // Build entries list directly via CPython C-API to reuse interned space/property PyStrings.
        let py_entries = unsafe {
            let list_ptr = pyo3::ffi::PyList_New(cell_jobs.len() as pyo3::ffi::Py_ssize_t);
            if list_ptr.is_null() {
                return Err(PyErr::fetch(py));
            }
            for (k, &(s, p, jidx)) in cell_jobs.iter().enumerate() {
                let idx = job_to_unique[jidx];
                let tup = pyo3::ffi::PyTuple_New(3);
                if tup.is_null() {
                    pyo3::ffi::Py_DECREF(list_ptr);
                    return Err(PyErr::fetch(py));
                }
                let s_ptr = py_spaces[s as usize].as_ref().unwrap().as_ptr();
                let p_ptr = py_props[p as usize].as_ref().unwrap().as_ptr();
                let i_ptr = pyo3::ffi::PyLong_FromUnsignedLong(idx as std::os::raw::c_ulong);
                if i_ptr.is_null() {
                    pyo3::ffi::Py_DECREF(tup);
                    pyo3::ffi::Py_DECREF(list_ptr);
                    return Err(PyErr::fetch(py));
                }
                pyo3::ffi::Py_INCREF(s_ptr);
                pyo3::ffi::Py_INCREF(p_ptr);
                pyo3::ffi::PyTuple_SET_ITEM(tup, 0, s_ptr);
                pyo3::ffi::PyTuple_SET_ITEM(tup, 1, p_ptr);
                pyo3::ffi::PyTuple_SET_ITEM(tup, 2, i_ptr);
                pyo3::ffi::PyList_SET_ITEM(list_ptr, k as pyo3::ffi::Py_ssize_t, tup);
            }
            Bound::from_owned_ptr(py, list_ptr)
        };
        Ok(PyTuple::new(py, [py_unique.as_any(), py_entries.as_any()])?.into_any().unbind())
    }

    /// The rows of the table of a space's properties (`views._SpaceCells.rows`).
    fn rows(&self, py: Python<'_>, space: &str, root: &str) -> PyResult<PyCellMarkup> {
        self.markup(py, Spec::Rows { space: self.space(space)? }, root)
    }

    /// The items of the list of a space's facts (`views._SpaceCells.facts`).
    fn facts(&self, py: Python<'_>, space: &str, root: &str) -> PyResult<PyCellMarkup> {
        self.markup(py, Spec::Facts { space: self.space(space)? }, root)
    }

    /// The sections of a space's proofs that the builder writes part of: `(place, property)`
    /// for each whose value is proved directly, has cases, or is one of `recorded` (the
    /// properties whose values the space records).
    fn own_sections(&self, space: &str, recorded: Vec<String>) -> PyResult<Vec<(u32, String)>> {
        let s = self.space(space)?;
        let recorded: rustc_hash::FxHashSet<u32> =
            recorded.iter().filter_map(|p| self.property_index.get(p).copied()).collect();
        Ok(self
            .table
            .sections(s)
            .enumerate()
            .filter(|&(_, p)| {
                let c = self.table.cell(s, p);
                c.flags & (cells::CASES | cells::ASSERTED) != 0 || recorded.contains(&p)
            })
            .map(|(place, p)| (place as u32, self.properties[p as usize].clone()))
            .collect())
    }

    /// The sections of a space's proofs (`views._SpaceCells.proofs`); `own`: for the sections
    /// of `own_sections` that need it, `(place, how the value is known or None, the recorded
    /// proof or None)`, in order.
    fn proofs(
        &self,
        py: Python<'_>,
        space: &str,
        root: &str,
        own: Vec<(u32, Option<String>, Option<String>)>,
    ) -> PyResult<PyCellMarkup> {
        self.markup(py, Spec::Proofs { space: self.space(space)?, own }, root)
    }

    /// The rows of the table of a property's value on every space (`views._column_rows`).
    fn column(&self, py: Python<'_>, property: &str, root: &str) -> PyResult<PyCellMarkup> {
        self.markup(py, Spec::Column { property: self.property(property)? }, root)
    }

    /// Up to `limit` listed spaces with `value` of `property` (directly proved first), and
    /// the total count (`Site.property_examples`).
    fn property_examples(&self, property: &str, value: bool, limit: usize) -> PyResult<(Vec<String>, usize)> {
        let p = self.property(property)?;
        let (spaces, total) = self.table.property_examples(p, value, limit);
        Ok((spaces.into_iter().map(|s| self.spaces[s as usize].clone()).collect(), total))
    }

    /// The spaces whose facts give a secondary property the value (`views._fact_spaces`), or
    /// None where there is none.
    fn fact_spaces(&self, py: Python<'_>, property: &str, value: bool, root: &str) -> PyResult<Option<PyCellMarkup>> {
        let Some(&p) = self.property_index.get(property) else {
            return Ok(None);
        };
        if self.table.spaces_with_fact(p, value).next().is_none() {
            return Ok(None);
        }
        self.markup(py, Spec::FactSpaces { property: p, value }, root).map(Some)
    }

    /// The values a theorem gives (the `derived` of `views.theorem_view`), or None where it
    /// gives none.
    fn derived(&self, py: Python<'_>, theorem: &str, root: &str) -> PyResult<Option<PyCellMarkup>> {
        match self.theorem_index.get(theorem) {
            Some(&t) if !self.table.derived[t as usize].is_empty() => {
                self.markup(py, Spec::Derived { theorem: t }, root).map(Some)
            }
            _ => Ok(None),
        }
    }

    /// Number of derived cells attributed to `theorem` (O(1) lookup).
    fn derived_count(&self, theorem: &str) -> usize {
        self.theorem_index
            .get(theorem)
            .map_or(0, |&t| self.table.derived[t as usize].len())
    }

    /// The values a theorem gives, as `(space, property)`, in the order of the list of them.
    fn derived_places(&self, theorem: &str) -> Vec<(&str, &str)> {
        let Some(&t) = self.theorem_index.get(theorem) else {
            return Vec::new();
        };
        self.table.derived[t as usize]
            .iter()
            .map(|&cell| {
                let (s, p) = self.table.cell_of(cell);
                (self.spaces[s as usize].as_str(), self.properties[p as usize].as_str())
            })
            .collect()
    }

    /// Return `(space_id, property_id)` for every sectioned cell of `spaces` that has cases or
    /// is independent (where `SpacePages` needs Python's `_how` HTML).
    fn special_how_cells(&self, spaces: Vec<String>) -> Vec<(String, String)> {
        let mut out = Vec::new();
        for sid in spaces {
            let Some(&s) = self.space_index.get(&sid) else {
                continue;
            };
            for p in self.table.sections(s) {
                let c = self.table.cell(s, p);
                if c.flags & cells::CASES != 0 || c.value == cells::INDEPENDENT {
                    out.push((sid.clone(), self.properties[p as usize].clone()));
                }
            }
        }
        out
    }

    /// Compute `Site.similar_spaces` for all requested `space_ids` in parallel Rust.
    fn similar_spaces_batch(
        &self,
        py: Python<'_>,
        space_families: Vec<(String, Option<String>)>,
        max_diff: usize,
        max_results: usize,
    ) -> PyResult<Py<PyDict>> {
        let mut fam_ids: FxHashMap<String, u32> = FxHashMap::default();
        let mut fams = vec![0u32; self.spaces.len()];
        for (sid, fam) in space_families {
            if let (Some(&sidx), Some(f)) = (self.space_index.get(&sid), fam) {
                let next = fam_ids.len() as u32 + 1;
                let fid = *fam_ids.entry(f).or_insert(next);
                fams[sidx as usize] = fid;
            }
        }
        let all = py.detach(|| self.table.similar_spaces_all(max_diff, max_results, &fams));
        let val_strs = [
            PyString::intern(py, "true"),
            PyString::intern(py, "false"),
            PyString::intern(py, "independent"),
            PyString::intern(py, "unknown"),
        ];
        let py_spaces: Vec<Bound<'_, PyString>> = self
            .spaces
            .iter()
            .map(|s| PyString::new(py, s))
            .collect();
        let py_props: Vec<Bound<'_, PyString>> = self
            .properties
            .iter()
            .map(|p| PyString::new(py, p))
            .collect();
        let dict = PyDict::new(py);
        for (si, picked) in all.into_iter().enumerate() {
            let items: Vec<Bound<'_, PyTuple>> = picked
                .into_iter()
                .map(|(sj, diffs)| {
                    let py_diffs: Vec<Bound<'_, PyTuple>> = diffs
                        .into_iter()
                        .map(|(p, v)| {
                            PyTuple::new(py, [py_props[p as usize].as_any(), val_strs[v as usize].as_any()])
                        })
                        .collect::<PyResult<_>>()?;
                    let py_diffs_list = pyo3::types::PyList::new(py, py_diffs)?;
                    PyTuple::new(py, [py_spaces[sj as usize].as_any(), py_diffs_list.as_any()])
                })
                .collect::<PyResult<_>>()?;
            let py_list = pyo3::types::PyList::new(py, items)?;
            dict.set_item(&py_spaces[si], py_list)?;
        }
        Ok(dict.unbind())
    }

    /// How many reasons the builder has been asked for, and how many slots (for measuring).
    fn asked(&self) -> (usize, usize) {
        let supplied = self.table.supplied.read().unwrap();
        supplied.counts()
    }
}

/// `ExampleTable(studies, host)`: the lists of the studies' examples that a theorem or a space is
/// used in (`tbe_site::examples`). `studies` are `(id, the theorems each example uses)`, in the
/// order the pages list the studies and each study its examples. `host` answers
/// `example_items(study, root, examples)`: the items of those examples (by their places in the
/// study) on a page at depth `root`.
#[pyclass(name = "ExampleTable")]
pub struct PyExampleTable {
    table: Arc<examples::Table>,
    host: Py<PyAny>,
    studies: Vec<String>,
    study_index: FxHashMap<String, u32>,
    theorem_index: FxHashMap<String, u32>,
    roots: Mutex<Vec<String>>,
}

impl PyExampleTable {
    fn root(&self, root: &str) -> PyResult<u8> {
        let mut roots = self.roots.lock().unwrap();
        if let Some(k) = roots.iter().position(|r| r == root) {
            return Ok(k as u8);
        }
        if roots.len() == 255 {
            return Err(PyValueError::new_err("too many depths of pages"));
        }
        roots.push(root.to_owned());
        Ok(roots.len() as u8 - 1)
    }

    /// Ask the builder for the items the list needs and has not supplied, and give its markup.
    fn markup(&self, py: Python<'_>, study: u32, root: &str, list: examples::List) -> PyResult<PyCellMarkup> {
        let root_number = self.root(root)?;
        let missing = self.table.missing(study, root_number, &list);
        if !missing.is_empty() {
            let items: Vec<String> = self
                .host
                .bind(py)
                .call_method1(intern!(py, "example_items"), (&self.studies[study as usize], root, missing.clone()))?
                .extract()?;
            if items.len() != missing.len() {
                return Err(PyValueError::new_err("one item for each example"));
            }
            self.table.supply(study, root_number, missing.into_iter().zip(items));
        }
        Ok(PyCellMarkup {
            value: Value::from_object(examples::Markup { table: self.table.clone(), study, root: root_number, list }),
        })
    }

    pub(crate) fn table(&self) -> Arc<examples::Table> {
        self.table.clone()
    }

    pub(crate) fn studies(&self) -> Vec<String> {
        self.studies.clone()
    }

    pub(crate) fn theorem_idx(&self, theorem: &str) -> Option<u32> {
        self.theorem_index.get(theorem).copied()
    }

    pub(crate) fn study_idx(&self, study: &str) -> Option<u32> {
        self.study_index.get(study).copied()
    }

    pub(crate) fn warm_root(&self, py: Python<'_>, root: &str) -> PyResult<u8> {
        let root_number = self.root(root)?;
        let host = self.host.bind(py);
        for study in 0..self.table.studies.len() {
            let len = self.table.studies[study].len;
            if len == 0 {
                continue;
            }
            let list = examples::List::Own((0..len as u32).collect());
            let missing = self.table.missing(study as u32, root_number, &list);
            if !missing.is_empty() {
                let items: Vec<String> = host
                    .call_method1(intern!(py, "example_items"), (&self.studies[study], root, missing.clone()))?
                    .extract()?;
                if items.len() != missing.len() {
                    return Err(PyValueError::new_err("one item for each example"));
                }
                self.table.supply(study as u32, root_number, missing.into_iter().zip(items));
            }
        }
        Ok(root_number)
    }
}

#[pymethods]
impl PyExampleTable {
    #[new]
    fn new(studies: Vec<(String, Bound<'_, PyAny>)>, host: Py<PyAny>) -> PyResult<Self> {
        let mut theorem_index: FxHashMap<String, u32> = FxHashMap::default();
        // (the ids are the model's own strings, the same object wherever a theorem is used, and
        // live as long as the model, whatever becomes of the tuples)
        let mut by_object: FxHashMap<usize, u32> = FxHashMap::default();
        let mut table = Vec::with_capacity(studies.len());
        let mut numbers = Vec::new();
        for (_, examples) in &studies {
            let mut study = examples::Study::default();
            for used in examples.try_iter()? {
                let used = used?;
                let used = used.cast::<PyTuple>()?;
                numbers.clear();
                for t in used.iter() {
                    let at = t.as_ptr() as usize;
                    let n = match by_object.get(&at) {
                        Some(&n) => n,
                        None => {
                            let id = text(&t)?;
                            let next = theorem_index.len() as u32;
                            let n = *theorem_index.entry(id.to_owned()).or_insert(next);
                            by_object.insert(at, n);
                            n
                        }
                    };
                    numbers.push(n);
                }
                study.push(numbers.iter().copied());
            }
            table.push(study);
        }
        let ids: Vec<String> = studies.into_iter().map(|(id, _)| id).collect();
        Ok(PyExampleTable {
            table: Arc::new(examples::Table::new(table)),
            host,
            study_index: ids.iter().enumerate().map(|(k, id)| (id.clone(), k as u32)).collect(),
            studies: ids,
            theorem_index,
            roots: Mutex::new(Vec::new()),
        })
    }

    /// The studies with examples a theorem is used in, in order: `(study, how many, the list)`.
    fn witnessed(&self, py: Python<'_>, theorem: &str, root: &str) -> PyResult<Vec<(String, usize, PyCellMarkup)>> {
        let Some(&t) = self.theorem_index.get(theorem) else {
            return Ok(Vec::new());
        };
        let mut out = Vec::new();
        for (k, study) in self.table.studies.iter().enumerate() {
            if let Some(uses) = study.by_theorem.get(&t) {
                let markup = self.markup(py, k as u32, root, examples::List::Theorem(t))?;
                out.push((self.studies[k].clone(), uses.count, markup));
            }
        }
        Ok(out)
    }

    /// The list of the given examples of a study (by their places in it).
    fn items(&self, py: Python<'_>, study: &str, root: &str, examples: Vec<u32>) -> PyResult<PyCellMarkup> {
        let &k = self.study_index.get(study).ok_or_else(|| PyKeyError::new_err(format!("study {study}")))?;
        let len = self.table.studies[k as usize].len;
        if examples.iter().any(|&x| x as usize >= len) {
            return Err(PyKeyError::new_err(format!("an example of study {study}")));
        }
        self.markup(py, k, root, examples::List::Own(examples))
    }
}
