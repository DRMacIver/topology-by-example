//! Binding of the cell table of a site build (`tbe_site::cells`): the builder hands over its
//! cells once (`CellTable`), read here from its own objects, and asks for the markup of the
//! parts of its pages that have an item for every cell (`CellMarkup`, which a view holds and the
//! native renderer writes where the page prints it). What the markup needs of the model's words
//! is asked of the builder (`host`) the first time a page needs it, where the markup is asked for.

use std::sync::{Arc, Mutex};

use pyo3::exceptions::{PyKeyError, PyValueError};
use pyo3::intern;
use pyo3::prelude::*;
use pyo3::types::{PyDict, PyString, PyTuple};
use rustc_hash::FxHashMap;
use tbe_site::cells::{self, Cell, Missing, Premise, Spec, Table};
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
}

/// Markup of a part of a page, made of the cell table where it is printed.
#[pyclass(name = "CellMarkup")]
pub struct PyCellMarkup {
    pub value: Value,
}

#[pymethods]
impl PyCellMarkup {
    fn __html__(&self) -> PyResult<String> {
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
        true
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

    /// Ask the builder for what `spec` needs and has not been supplied, and give its markup.
    fn markup(&self, py: Python<'_>, spec: Spec, root: &str) -> PyResult<PyCellMarkup> {
        let root_number = self.root(root)?;
        let missing = self.table.missing(&spec, root_number);
        if !missing.is_empty() {
            let host = self.host.bind(py);
            let mut slots = Vec::new();
            let mut reasons = Vec::new();
            // (the reasons this call has asked for, by what names them for other spaces)
            let mut asked: FxHashMap<Box<[u32]>, usize> = FxHashMap::default();
            for m in missing {
                match m {
                    Missing::Slot(slot) => {
                        let (a, b) = (slot.a() as usize, slot.b());
                        let (first, second, flag): (&str, &str, bool) = match slot.kind() {
                            cells::SPACE_NAME | cells::SPACE_FILTER | cells::SPACE_LINK | cells::SPACE_PROOFS
                            | cells::ARG_LINK => (&self.spaces[a], "", false),
                            cells::ASKED | cells::CONDITIONS => (&self.spaces[a], &self.properties[b as usize], false),
                            cells::STEP_HEAD => (&self.theorems[a], "", false),
                            _ => (&self.properties[a], "", b != 0),
                        };
                        let s = host.call_method1(
                            intern!(py, "supply"),
                            (slot.kind(), first, second, flag, root),
                        )?;
                        slots.push((slot, text(&s)?.to_owned()));
                    }
                    Missing::Reason(cell) => {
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
                            if let Some(n) = self.table.known_reason(key) {
                                reasons.push((cell, Ok(n)));
                                continue;
                            }
                            if let Some(&k) = asked.get(key) {
                                let (_, first): &(u32, Result<u32, ([String; 2], Option<Box<[u32]>>)>) = &reasons[k];
                                let words = match first {
                                    Err((words, _)) => words.clone(),
                                    Ok(_) => unreachable!("a reason asked for in this call"),
                                };
                                reasons.push((cell, Err((words, None))));
                                continue;
                            }
                            asked.insert(key.clone(), reasons.len());
                        }
                        let r = host.call_method1(
                            intern!(py, "reason"),
                            (&self.spaces[s as usize], &self.properties[p as usize]),
                        )?;
                        let (plain, capital): (String, String) = r.extract()?;
                        reasons.push((cell, Err(([plain, capital], key))));
                    }
                }
            }
            self.table.supply(slots, reasons);
        }
        Ok(PyCellMarkup {
            value: Value::from_object(cells::Markup { table: self.table.clone(), spec, root: root_number }),
        })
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
            theorem_conditions.push(flags & 2 != 0);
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
        for x in cells.values() {
            let space = x.getattr(intern!(py, "space"))?;
            let property = x.getattr(intern!(py, "property"))?;
            let (Some(&s), Some(&p)) = (space_index.get(text(&space)?), property_index.get(text(&property)?)) else {
                continue; // (no page shows it)
            };
            let index = s as usize * n + p as usize;
            let value = x.getattr(intern!(py, "value"))?;
            let value = match text(&value)? {
                "true" => cells::TRUE,
                "false" => cells::FALSE,
                "independent" => cells::INDEPENDENT,
                "unknown" => cells::UNKNOWN,
                other => return Err(PyValueError::new_err(format!("a cell's value {other:?}"))),
            };
            let mut flags = cells::PRESENT;
            let status = x.getattr(intern!(py, "status"))?;
            if !status.is_none() && text(&status)? == "lean" {
                flags |= cells::LEAN;
            }
            let explained = value == cells::UNKNOWN
                && x.getattr(intern!(py, "recorded_unknown"))?.is_truthy()?
                && !x.getattr(intern!(py, "problem"))?.is_none();
            if explained {
                flags |= cells::EXPLAINED;
            }
            if x.getattr(intern!(py, "witness_only"))?.is_truthy()? {
                flags |= cells::WITNESS_ONLY;
            }
            if x.getattr(intern!(py, "cases"))?.is_truthy()? {
                flags |= cells::CASES;
            }
            let mut theorem = cells::NONE;
            let mut range = (0u32, 0u32);
            let mut how = if explained { cells::HOW_OPEN } else { cells::HOW_UNKNOWN };
            let d = x.getattr(intern!(py, "derivation"))?;
            if !d.is_none() {
                flags |= cells::DERIVATION;
                let t = d.getattr(intern!(py, "theorem"))?;
                if t.is_none() {
                    flags |= cells::ASSERTED;
                    how = if d.getattr(intern!(py, "family"))?.is_none() { cells::HOW_DIRECT } else { cells::HOW_FAMILY };
                } else {
                    let t = text(&t)?;
                    theorem = *theorem_index
                        .get(t)
                        .ok_or_else(|| PyKeyError::new_err(format!("theorem {t}")))?;
                    how = cells::NONE;
                    let start = premises.len();
                    let ps = d.getattr(intern!(py, "premises"))?;
                    let mut whole = true;
                    for premise in ps.try_iter()? {
                        let premise = premise?;
                        let premise = premise.cast::<PyTuple>()?;
                        let (ps, pp) = (premise.get_item(0)?, premise.get_item(1)?);
                        match (space_index.get(text(&ps)?), property_index.get(text(&pp)?)) {
                            (Some(&ps), Some(&pp)) => premises.push(Premise {
                                space: ps,
                                property: pp,
                                value: premise.get_item(2)?.is_truthy()?,
                            }),
                            _ => whole = false,
                        }
                    }
                    if !whole {
                        if sectioned[index] {
                            return Err(PyKeyError::new_err(format!(
                                "a premise of {} for {} is no value of a listed space",
                                properties[p as usize], spaces[s as usize].0
                            )));
                        }
                        // (no page shows its step, nor its reason)
                        premises.truncate(start);
                    }
                    range = (start as u32, (premises.len() - start) as u32);
                }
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
        })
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

    /// How many reasons the builder has been asked for, and how many slots (for measuring).
    fn asked(&self) -> (usize, usize) {
        let supplied = self.table.supplied.read().unwrap();
        supplied.counts()
    }
}
