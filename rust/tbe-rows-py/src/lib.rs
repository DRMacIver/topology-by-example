//! PyO3 bindings exposing `tbe-rows` as `topology_by_example._rows_rs`.

use std::collections::BTreeMap;
use std::path::Path;
use std::sync::Arc;

use pyo3::exceptions::{PyKeyError, PyRuntimeError, PyValueError};
use pyo3::prelude::*;
use pyo3::types::{PyDict, PyList};

use tbe_rows::bitset::BitSet;
use tbe_rows::expr::{eval_expr, eval_status_spec};
use tbe_rows::project::{count_projected, project_study};
use tbe_rows::queries::{
    best_splits, forced_literals, group_by, list_rows, marginals, minimal_gaps, pairs,
    project_onto, StatusCounts,
};
use tbe_rows::snapshot::{fingerprint_content, Snapshot, SpaceProfile, TheoryData};
use tbe_rows::table::{RowInput, RowStatus, StudyTable};

fn to_val_err(msg: String) -> PyErr {
    PyValueError::new_err(msg)
}

fn status_counts_to_py<'py>(py: Python<'py>, c: StatusCounts) -> PyResult<Bound<'py, PyDict>> {
    let d = PyDict::new(py);
    d.set_item("total", c.total)?;
    d.set_item("zfc_witness", c.zfc_witness)?;
    d.set_item("independent", c.independent)?;
    d.set_item("cond_witness_only", c.cond_witness_only)?;
    d.set_item("cond_refuted_only", c.cond_refuted_only)?;
    d.set_item("unresolved", c.unresolved)?;
    d.set_item("open_problem", c.open_problem)?;
    Ok(d)
}

fn study_summary_to_py<'py>(py: Python<'py>, t: &StudyTable) -> PyResult<Bound<'py, PyDict>> {
    let counts = StatusCounts::from_mask(t, &t.all_mask());
    let d = PyDict::new(py);
    d.set_item("id", &t.id)?;
    d.set_item("name", &t.name)?;
    d.set_item("mode", &t.mode)?;
    d.set_item("num_properties", t.num_props())?;
    d.set_item("properties", &t.properties)?;
    d.set_item("ambient", &t.ambient)?;
    d.set_item("order", t.order)?;
    d.set_item("in_progress", t.in_progress)?;
    d.set_item("allow_unresolved", t.allow_unresolved)?;
    d.set_item("candidates", counts.total)?;
    d.set_item("zfc_witness", counts.zfc_witness)?;
    d.set_item("independent", counts.independent)?;
    d.set_item("cond_witness_only", counts.cond_witness_only)?;
    d.set_item("cond_refuted_only", counts.cond_refuted_only)?;
    d.set_item("unresolved", counts.unresolved)?;
    d.set_item("open_problem", counts.open_problem)?;
    d.set_item("zfc_open", counts.unresolved + counts.cond_witness_only + counts.cond_refuted_only)?;
    d.set_item("checked_resolved", counts.total - counts.unresolved)?;
    Ok(d)
}

fn parse_study_from_py(obj: &Bound<'_, PyDict>) -> PyResult<StudyTable> {
    let id: String = obj.get_item("id")?.ok_or_else(|| PyValueError::new_err("missing id"))?.extract()?;
    let name: String = obj.get_item("name")?.ok_or_else(|| PyValueError::new_err("missing name"))?.extract()?;
    let mode: String = obj.get_item("mode")?.ok_or_else(|| PyValueError::new_err("missing mode"))?.extract()?;
    let properties: Vec<String> = obj.get_item("properties")?.ok_or_else(|| PyValueError::new_err("missing properties"))?.extract()?;
    let ambient: Vec<String> = obj.get_item("ambient")?.map(|x| x.extract()).transpose()?.unwrap_or_default();
    let order: i32 = obj.get_item("order")?.map(|x| x.extract()).transpose()?.unwrap_or(0);
    let in_progress: bool = obj.get_item("in_progress")?.map(|x| x.extract()).transpose()?.unwrap_or(false);
    let allow_unresolved: bool = obj.get_item("allow_unresolved")?.map(|x| x.extract()).transpose()?.unwrap_or(false);
    let axiom_contexts: Vec<Vec<String>> = obj
        .get_item("axiom_contexts")?
        .map(|x| x.extract())
        .transpose()?
        .unwrap_or_default();

    let raw_rows_obj = obj
        .get_item("rows")?
        .ok_or_else(|| PyValueError::new_err("missing rows"))?;
    let raw_rows = raw_rows_obj.cast::<PyList>()?;
    let mut rows = Vec::with_capacity(raw_rows.len());
    for item in raw_rows.iter() {
        let rd = item.cast::<PyDict>()?;
        let pattern: String = rd.get_item("pattern")?.ok_or_else(|| PyValueError::new_err("row missing pattern"))?.extract()?;
        let st_code: u8 = rd.get_item("status")?.ok_or_else(|| PyValueError::new_err("row missing status"))?.extract()?;
        let status = RowStatus::from_u8(st_code)
            .ok_or_else(|| PyValueError::new_err(format!("invalid status code {st_code}")))?;
        let open_problems: Vec<String> = rd.get_item("open_problems")?.map(|x| x.extract()).transpose()?.unwrap_or_default();
        let witness_ctx_ids: Vec<u32> = rd.get_item("witness_ctx_ids")?.map(|x| x.extract()).transpose()?.unwrap_or_default();
        let refute_ctx_ids: Vec<u32> = rd.get_item("refute_ctx_ids")?.map(|x| x.extract()).transpose()?.unwrap_or_default();
        let zfc_recipe: Option<String> = rd.get_item("zfc_recipe")?.map(|x| x.extract()).transpose()?.flatten();
        let cond_witnesses: Vec<(u32, String)> = rd.get_item("cond_witnesses")?.map(|x| x.extract()).transpose()?.unwrap_or_default();
        let cond_refutations: Vec<(u32, String)> = rd.get_item("cond_refutations")?.map(|x| x.extract()).transpose()?.unwrap_or_default();
        rows.push(RowInput {
            pattern,
            status,
            open_problems,
            witness_ctx_ids,
            refute_ctx_ids,
            zfc_recipe,
            cond_witnesses,
            cond_refutations,
        });
    }

    StudyTable::build(
        id,
        name,
        mode,
        properties,
        ambient,
        order,
        in_progress,
        allow_unresolved,
        axiom_contexts,
        rows,
    )
    .map_err(to_val_err)
}

fn parse_theory_from_py(obj: &Bound<'_, PyDict>) -> PyResult<TheoryData> {
    let properties: Vec<String> = obj.get_item("properties")?.map(|x| x.extract()).transpose()?.unwrap_or_default();
    let conditions: Vec<String> = obj.get_item("conditions")?.map(|x| x.extract()).transpose()?.unwrap_or_default();
    let zfc_clauses: Vec<Vec<i32>> = obj.get_item("zfc_clauses")?.map(|x| x.extract()).transpose()?.unwrap_or_default();
    let axiom_contexts: Vec<Vec<String>> = obj.get_item("axiom_contexts")?.map(|x| x.extract()).transpose()?.unwrap_or_default();
    let cond_clauses: Vec<(u32, String, Vec<i32>)> = obj.get_item("cond_clauses")?.map(|x| x.extract()).transpose()?.unwrap_or_default();

    let mut zfc_spaces = Vec::new();
    if let Some(sp_obj) = obj.get_item("zfc_spaces")? {
        for item in sp_obj.cast::<PyList>()?.iter() {
            let (name, pos_props, neg_props): (String, Vec<u32>, Vec<u32>) = item.extract()?;
            zfc_spaces.push(SpaceProfile {
                name,
                pos_props,
                neg_props,
            });
        }
    }

    let mut cond_spaces = Vec::new();
    if let Some(sp_obj) = obj.get_item("cond_spaces")? {
        for item in sp_obj.cast::<PyList>()?.iter() {
            let (cid, name, pos_props, neg_props): (u32, String, Vec<u32>, Vec<u32>) = item.extract()?;
            cond_spaces.push((
                cid,
                SpaceProfile {
                    name,
                    pos_props,
                    neg_props,
                },
            ));
        }
    }

    Ok(TheoryData {
        properties,
        conditions,
        zfc_clauses,
        axiom_contexts,
        cond_clauses,
        zfc_spaces,
        cond_spaces,
    })
}

#[pyclass(name = "RsRowSet")]
#[derive(Clone)]
pub struct PyRowSet {
    table: Arc<StudyTable>,
    mask: BitSet,
}

#[pymethods]
impl PyRowSet {
    fn __len__(&self) -> usize {
        self.mask.count()
    }

    fn count(&self) -> usize {
        self.mask.count()
    }

    fn counts<'py>(&self, py: Python<'py>) -> PyResult<Bound<'py, PyDict>> {
        status_counts_to_py(py, StatusCounts::from_mask(&self.table, &self.mask))
    }

    fn where_expr(&self, expr: &str) -> PyResult<Self> {
        let m = eval_expr(&self.table, expr).map_err(to_val_err)?;
        Ok(Self {
            table: Arc::clone(&self.table),
            mask: self.mask.and(&m),
        })
    }

    fn with_status(&self, spec: &str) -> PyResult<Self> {
        let m = eval_status_spec(&self.table, spec).map_err(to_val_err)?;
        Ok(Self {
            table: Arc::clone(&self.table),
            mask: self.mask.and(&m),
        })
    }

    fn intersect(&self, other: &Self) -> PyResult<Self> {
        if !Arc::ptr_eq(&self.table, &other.table) {
            return Err(PyValueError::new_err("cannot combine RowSets from different studies"));
        }
        Ok(Self {
            table: Arc::clone(&self.table),
            mask: self.mask.and(&other.mask),
        })
    }

    fn union(&self, other: &Self) -> PyResult<Self> {
        if !Arc::ptr_eq(&self.table, &other.table) {
            return Err(PyValueError::new_err("cannot combine RowSets from different studies"));
        }
        Ok(Self {
            table: Arc::clone(&self.table),
            mask: self.mask.or(&other.mask),
        })
    }

    fn difference(&self, other: &Self) -> PyResult<Self> {
        if !Arc::ptr_eq(&self.table, &other.table) {
            return Err(PyValueError::new_err("cannot combine RowSets from different studies"));
        }
        Ok(Self {
            table: Arc::clone(&self.table),
            mask: self.mask.and_not(&other.mask),
        })
    }

    fn invert(&self) -> Self {
        Self {
            table: Arc::clone(&self.table),
            mask: self.mask.not(),
        }
    }

    #[pyo3(signature = (sort="index", ref_status=None))]
    fn marginals<'py>(
        &self,
        py: Python<'py>,
        sort: &str,
        ref_status: Option<&str>,
    ) -> PyResult<Bound<'py, PyList>> {
        let ref_mask = match ref_status {
            Some(s) => Some(eval_status_spec(&self.table, s).map_err(to_val_err)?),
            None => None,
        };
        let rows = marginals(&self.table, &self.mask, ref_mask.as_ref(), sort).map_err(to_val_err)?;
        let out = PyList::empty(py);
        for r in rows {
            let d = PyDict::new(py);
            d.set_item("property", r.property)?;
            d.set_item("index", r.index)?;
            d.set_item("true_count", r.true_count)?;
            d.set_item("false_count", r.false_count)?;
            d.set_item("total", r.total)?;
            d.set_item("true_frac", r.true_frac)?;
            d.set_item("false_frac", r.false_frac)?;
            d.set_item("entropy", r.entropy)?;
            d.set_item("forced", r.forced)?;
            d.set_item("ref_true_count", r.ref_true_count)?;
            d.set_item("ref_total", r.ref_total)?;
            d.set_item("ref_true_frac", r.ref_true_frac)?;
            out.append(d)?;
        }
        Ok(out)
    }

    #[pyo3(signature = (props=None, sort="index", only_missing_witness=false, top=None, ref_status=None))]
    fn pairs<'py>(
        &self,
        py: Python<'py>,
        props: Option<Vec<String>>,
        sort: &str,
        only_missing_witness: bool,
        top: Option<usize>,
        ref_status: Option<&str>,
    ) -> PyResult<Bound<'py, PyList>> {
        let ref_mask = match ref_status {
            Some(s) => Some(eval_status_spec(&self.table, s).map_err(to_val_err)?),
            None => None,
        };
        let prop_indices = match props {
            Some(list) => {
                let mut idx = Vec::with_capacity(list.len());
                for p in list {
                    idx.push(self.table.prop_idx(&p).map_err(to_val_err)?);
                }
                Some(idx)
            }
            None => None,
        };
        let rows = pairs(
            &self.table,
            &self.mask,
            ref_mask.as_ref(),
            prop_indices.as_deref(),
            sort,
            only_missing_witness,
            top,
        )
        .map_err(to_val_err)?;
        let out = PyList::empty(py);
        for r in rows {
            let d = PyDict::new(py);
            d.set_item("prop_a", r.prop_a)?;
            d.set_item("prop_b", r.prop_b)?;
            d.set_item("idx_a", r.idx_a)?;
            d.set_item("idx_b", r.idx_b)?;
            d.set_item("total", r.total)?;
            d.set_item("tt", r.tt)?;
            d.set_item("tf", r.tf)?;
            d.set_item("ft", r.ft)?;
            d.set_item("ff", r.ff)?;
            d.set_item("tt_frac", r.tt_frac)?;
            d.set_item("tf_frac", r.tf_frac)?;
            d.set_item("ft_frac", r.ft_frac)?;
            d.set_item("ff_frac", r.ff_frac)?;
            d.set_item("ref_tt", r.ref_tt)?;
            d.set_item("ref_tf", r.ref_tf)?;
            d.set_item("ref_ft", r.ref_ft)?;
            d.set_item("ref_ff", r.ref_ff)?;
            d.set_item("entropy", r.entropy)?;
            d.set_item("mutual_info", r.mutual_info)?;
            d.set_item("zero_cells", r.zero_cells)?;
            d.set_item("max_missing_witness_count", r.max_missing_witness_count)?;
            d.set_item("max_missing_witness_cell", r.max_missing_witness_cell)?;
            out.append(d)?;
        }
        Ok(out)
    }

    #[pyo3(signature = (props, scope_status="candidates"))]
    fn group_by<'py>(
        &self,
        py: Python<'py>,
        props: Vec<String>,
        scope_status: &str,
    ) -> PyResult<Bound<'py, PyList>> {
        let mut indices = Vec::with_capacity(props.len());
        for p in &props {
            indices.push(self.table.prop_idx(p).map_err(to_val_err)?);
        }
        let scope = eval_status_spec(&self.table, scope_status).map_err(to_val_err)?;
        let rows = group_by(&self.table, &self.mask, &scope, &indices);
        let out = PyList::empty(py);
        for r in rows {
            let d = PyDict::new(py);
            d.set_item("assignment", r.assignment)?;
            d.set_item("selected_count", r.selected_count)?;
            d.set_item("selected_frac", r.selected_frac)?;
            d.set_item("breakdown", status_counts_to_py(py, r.breakdown)?)?;
            out.append(d)?;
        }
        Ok(out)
    }

    fn forced_literals(&self) -> Vec<(String, bool)> {
        forced_literals(&self.table, &self.mask)
    }

    #[pyo3(signature = (k=1, metric="entropy", top=20))]
    fn best_splits<'py>(
        &self,
        py: Python<'py>,
        k: usize,
        metric: &str,
        top: usize,
    ) -> PyResult<Bound<'py, PyList>> {
        let rows = best_splits(&self.table, &self.mask, k, metric, top).map_err(to_val_err)?;
        let out = PyList::empty(py);
        for r in rows {
            let d = PyDict::new(py);
            d.set_item("properties", r.properties)?;
            d.set_item("branch_counts", r.branch_counts)?;
            d.set_item("forced_gain", r.forced_gain)?;
            d.set_item("entropy", r.entropy)?;
            d.set_item("max_branch", r.max_branch)?;
            d.set_item("score", r.score)?;
            out.append(d)?;
        }
        Ok(out)
    }

    #[pyo3(signature = (max_size=3, witness_status="witnessed", rank_by_impact=false, top=None))]
    fn minimal_gaps<'py>(
        &self,
        py: Python<'py>,
        max_size: usize,
        witness_status: &str,
        rank_by_impact: bool,
        top: Option<usize>,
    ) -> PyResult<Bound<'py, PyList>> {
        let wmask = eval_status_spec(&self.table, witness_status).map_err(to_val_err)?;
        let rows = minimal_gaps(&self.table, &self.mask, &wmask, max_size, rank_by_impact, top);
        let out = PyList::empty(py);
        for r in rows {
            let d = PyDict::new(py);
            d.set_item("literals", r.literals)?;
            d.set_item("target_count", r.target_count)?;
            d.set_item("target_frac", r.target_frac)?;
            d.set_item("size", r.size)?;
            d.set_item("zfc_safe", r.zfc_safe)?;
            d.set_item("all_witnesses_safe", r.all_witnesses_safe)?;
            out.append(d)?;
        }
        Ok(out)
    }

    #[pyo3(signature = (props, witness_status="witnessed"))]
    fn project_onto<'py>(
        &self,
        py: Python<'py>,
        props: Vec<String>,
        witness_status: &str,
    ) -> PyResult<Bound<'py, PyList>> {
        let mut indices = Vec::with_capacity(props.len());
        for p in &props {
            indices.push(self.table.prop_idx(p).map_err(to_val_err)?);
        }
        let wmask = eval_status_spec(&self.table, witness_status).map_err(to_val_err)?;
        let rows = project_onto(&self.table, &self.mask, &wmask, &indices);
        let out = PyList::empty(py);
        for r in rows {
            let d = PyDict::new(py);
            d.set_item("assignment", r.assignment)?;
            d.set_item("target_count", r.target_count)?;
            d.set_item("witness_count", r.witness_count)?;
            d.set_item("all_candidates_count", r.all_candidates_count)?;
            out.append(d)?;
        }
        Ok(out)
    }

    #[pyo3(signature = (limit=None, offset=0))]
    fn list_rows<'py>(
        &self,
        py: Python<'py>,
        limit: Option<usize>,
        offset: usize,
    ) -> PyResult<Bound<'py, PyList>> {
        let rows = list_rows(&self.table, &self.mask, limit, offset);
        let out = PyList::empty(py);
        for r in rows {
            let d = PyDict::new(py);
            d.set_item("index", r.index)?;
            d.set_item("pattern", r.pattern)?;
            d.set_item("status", r.status)?;
            d.set_item("open_problems", r.open_problems)?;
            d.set_item("zfc_recipe", r.zfc_recipe)?;
            d.set_item("cond_witnesses", r.cond_witnesses)?;
            d.set_item("cond_refutations", r.cond_refutations)?;
            out.append(d)?;
        }
        Ok(out)
    }

    #[pyo3(signature = (limit=None, offset=0))]
    fn patterns(&self, limit: Option<usize>, offset: usize) -> Vec<String> {
        let iter = self.mask.iter_ones().skip(offset);
        match limit {
            Some(l) => iter.take(l).map(|r| self.table.row_pattern(r)).collect(),
            None => iter.map(|r| self.table.row_pattern(r)).collect(),
        }
    }
}

#[pyclass(name = "RsStudy")]
#[derive(Clone)]
pub struct PyStudy {
    table: Arc<StudyTable>,
}

#[pymethods]
impl PyStudy {
    #[getter]
    fn id(&self) -> &str {
        &self.table.id
    }

    #[getter]
    fn name(&self) -> &str {
        &self.table.name
    }

    #[getter]
    fn mode(&self) -> &str {
        &self.table.mode
    }

    #[getter]
    fn properties(&self) -> Vec<String> {
        self.table.properties.clone()
    }

    #[getter]
    fn ambient(&self) -> Vec<String> {
        self.table.ambient.clone()
    }

    #[getter]
    fn order(&self) -> i32 {
        self.table.order
    }

    #[getter]
    fn in_progress(&self) -> bool {
        self.table.in_progress
    }

    #[getter]
    fn allow_unresolved(&self) -> bool {
        self.table.allow_unresolved
    }

    #[getter]
    fn num_rows(&self) -> usize {
        self.table.num_rows
    }

    #[getter]
    fn axiom_contexts(&self) -> Vec<Vec<String>> {
        self.table.axiom_contexts.clone()
    }

    fn summary<'py>(&self, py: Python<'py>) -> PyResult<Bound<'py, PyDict>> {
        study_summary_to_py(py, &self.table)
    }

    fn counts<'py>(&self, py: Python<'py>) -> PyResult<Bound<'py, PyDict>> {
        status_counts_to_py(py, StatusCounts::from_mask(&self.table, &self.table.all_mask()))
    }

    #[pyo3(signature = (status="unresolved"))]
    fn rows(&self, status: &str) -> PyResult<PyRowSet> {
        let mask = eval_status_spec(&self.table, status).map_err(to_val_err)?;
        Ok(PyRowSet {
            table: Arc::clone(&self.table),
            mask,
        })
    }

    #[pyo3(signature = (expr, status="candidates"))]
    fn where_expr(&self, expr: &str, status: &str) -> PyResult<PyRowSet> {
        let base = eval_status_spec(&self.table, status).map_err(to_val_err)?;
        let pred = eval_expr(&self.table, expr).map_err(to_val_err)?;
        Ok(PyRowSet {
            table: Arc::clone(&self.table),
            mask: base.and(&pred),
        })
    }
}

#[pyclass(name = "RsEngine")]
pub struct PyEngine {
    content_fingerprint: String,
    studies: BTreeMap<String, Arc<StudyTable>>,
    theory: TheoryData,
}

#[pymethods]
impl PyEngine {
    #[staticmethod]
    fn load_file(path: &str) -> PyResult<Self> {
        let snap = Snapshot::load_file(Path::new(path)).map_err(PyRuntimeError::new_err)?;
        let studies = snap
            .studies
            .into_iter()
            .map(|(k, v)| (k, Arc::new(v)))
            .collect();
        Ok(Self {
            content_fingerprint: snap.content_fingerprint,
            studies,
            theory: snap.theory,
        })
    }

    #[staticmethod]
    fn build(
        content_fingerprint: String,
        studies_list: &Bound<'_, PyList>,
        theory_dict: &Bound<'_, PyDict>,
    ) -> PyResult<Self> {
        let mut studies = BTreeMap::new();
        for item in studies_list.iter() {
            let d = item.cast::<PyDict>()?;
            let tbl = parse_study_from_py(d)?;
            studies.insert(tbl.id.clone(), Arc::new(tbl));
        }
        let theory = parse_theory_from_py(theory_dict)?;
        Ok(Self {
            content_fingerprint,
            studies,
            theory,
        })
    }

    fn save_file(&self, path: &str) -> PyResult<()> {
        let snap = Snapshot {
            content_fingerprint: self.content_fingerprint.clone(),
            studies: self
                .studies
                .iter()
                .map(|(k, v)| (k.clone(), (**v).clone()))
                .collect(),
            theory: self.theory.clone(),
        };
        snap.save_file(Path::new(path)).map_err(PyRuntimeError::new_err)
    }

    #[getter]
    fn content_fingerprint(&self) -> &str {
        &self.content_fingerprint
    }

    fn study_ids(&self) -> Vec<String> {
        let mut list: Vec<(&String, i32)> = self
            .studies
            .iter()
            .map(|(k, v)| (k, v.order))
            .collect();
        list.sort_by(|a, b| a.1.cmp(&b.1).then_with(|| a.0.cmp(b.0)));
        list.into_iter().map(|(k, _)| k.clone()).collect()
    }

    fn study(&self, id: &str) -> PyResult<PyStudy> {
        self.studies
            .get(id)
            .map(|t| PyStudy {
                table: Arc::clone(t),
            })
            .ok_or_else(|| {
                PyKeyError::new_err(format!(
                    "unknown study {id:?}; available: {}",
                    self.study_ids().join(", ")
                ))
            })
    }

    fn all_summaries<'py>(&self, py: Python<'py>) -> PyResult<Bound<'py, PyList>> {
        let out = PyList::empty(py);
        for sid in self.study_ids() {
            out.append(study_summary_to_py(py, &self.studies[&sid])?)?;
        }
        Ok(out)
    }

    #[pyo3(signature = (properties, ambient=vec![], candidate_limit=100000))]
    fn project(
        &self,
        properties: Vec<String>,
        ambient: Vec<String>,
        candidate_limit: usize,
    ) -> PyResult<PyStudy> {
        let tbl = project_study(&self.theory, &properties, &ambient, candidate_limit)
            .map_err(to_val_err)?;
        Ok(PyStudy {
            table: Arc::new(tbl),
        })
    }

    #[pyo3(signature = (properties, ambient=vec![], assumptions=vec![]))]
    fn count_projected<'py>(
        &self,
        py: Python<'py>,
        properties: Vec<String>,
        ambient: Vec<String>,
        assumptions: Vec<(String, bool)>,
    ) -> PyResult<Bound<'py, PyDict>> {
        let (count, nodes, cache_hits, sat_calls) =
            count_projected(&self.theory, &properties, &ambient, &assumptions)
                .map_err(to_val_err)?;
        let d = PyDict::new(py);
        d.set_item("count", count)?;
        d.set_item("nodes", nodes)?;
        d.set_item("cache_hits", cache_hits)?;
        d.set_item("sat_calls", sat_calls)?;
        Ok(d)
    }
}

#[pyfunction]
fn py_fingerprint_content(content_dir: &str) -> PyResult<String> {
    fingerprint_content(Path::new(content_dir)).map_err(PyRuntimeError::new_err)
}

#[pymodule]
fn _rows_rs(m: &Bound<'_, PyModule>) -> PyResult<()> {
    m.add_class::<PyEngine>()?;
    m.add_class::<PyStudy>()?;
    m.add_class::<PyRowSet>()?;
    m.add_function(wrap_pyfunction!(py_fingerprint_content, m)?)?;
    Ok(())
}
