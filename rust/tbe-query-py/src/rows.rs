//! PyO3 bindings exposing `tbe-rows` inside `topology_by_example._query`.

use std::collections::BTreeMap;
use std::path::Path;
use std::sync::Arc;

use pyo3::exceptions::{PyKeyError, PyRuntimeError, PyValueError};
use pyo3::prelude::*;
use pyo3::types::{PyDict, PyList};

use tbe_rows::bitset::BitSet;
use tbe_rows::expr::{eval_expr, eval_status_spec, expr_properties};
use tbe_rows::project::{count_projected, project_study};
use tbe_rows::queries::{
    axiom_breakdown, best_splits, check_clause, forced_literals, generators, group_by, list_rows,
    marginals, minimal_gaps, neighbors, pairs, pockets, project_onto, witness_targets,
    CheckClauseReport, RowDetail, StatusCounts,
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
    d.set_item("pending", c.pending)?;
    d.set_item("open_problem", c.open_problem)?;
    Ok(d)
}

fn row_detail_to_py<'py>(py: Python<'py>, r: RowDetail) -> PyResult<Bound<'py, PyDict>> {
    let d = PyDict::new(py);
    d.set_item("index", r.index)?;
    d.set_item("pattern", r.pattern)?;
    d.set_item("status", r.status)?;
    d.set_item("true_props", r.true_props)?;
    d.set_item("diff_props", r.diff_props)?;
    d.set_item("open_problems", r.open_problems)?;
    d.set_item("zfc_recipe", r.zfc_recipe)?;
    d.set_item("cond_witnesses", r.cond_witnesses)?;
    d.set_item("cond_refutations", r.cond_refutations)?;
    d.set_item("pending_on", r.pending_on)?;
    d.set_item("nearest_witness_dist", r.nearest_witness_dist)?;
    d.set_item("nearest_witness_recipe", r.nearest_witness_recipe)?;
    d.set_item("nearest_witness_flips", r.nearest_witness_flips)?;
    Ok(d)
}

fn check_report_to_py<'py>(
    py: Python<'py>,
    rep: CheckClauseReport,
) -> PyResult<Bound<'py, PyDict>> {
    let d = PyDict::new(py);
    d.set_item("study", rep.study)?;
    d.set_item("study_unresolved", rep.study_unresolved)?;
    d.set_item("counts", status_counts_to_py(py, rep.counts)?)?;
    d.set_item("unresolved_frac", rep.unresolved_frac)?;
    d.set_item("zfc_safe", rep.zfc_safe)?;
    d.set_item("all_witnesses_safe", rep.all_witnesses_safe)?;
    let zfc_list = PyList::empty(py);
    for r in rep.zfc_counterexamples {
        zfc_list.append(row_detail_to_py(py, r)?)?;
    }
    d.set_item("zfc_counterexamples", zfc_list)?;
    let cond_list = PyList::empty(py);
    for r in rep.cond_counterexamples {
        cond_list.append(row_detail_to_py(py, r)?)?;
    }
    d.set_item("cond_counterexamples", cond_list)?;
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
    d.set_item("pending", counts.pending)?;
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
            pending_on: rd.get_item("pending_on")?.map(|x| x.extract()).transpose()?.unwrap_or_default(),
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
    pub(crate) table: Arc<StudyTable>,
    pub(crate) mask: BitSet,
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

    #[pyo3(signature = (props=None, with_props=None, sort="index", only_missing_witness=false, max_cell_count=None, top=None, ref_status=None))]
    fn pairs<'py>(
        &self,
        py: Python<'py>,
        props: Option<Vec<String>>,
        with_props: Option<Vec<String>>,
        sort: &str,
        only_missing_witness: bool,
        max_cell_count: Option<usize>,
        top: Option<usize>,
        ref_status: Option<&str>,
    ) -> PyResult<(Bound<'py, PyList>, usize)> {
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
        let with_indices = match with_props {
            Some(list) => {
                let mut idx = Vec::with_capacity(list.len());
                for p in list {
                    idx.push(self.table.prop_idx(&p).map_err(to_val_err)?);
                }
                Some(idx)
            }
            None => None,
        };
        let (rows, total_matching) = pairs(
            &self.table,
            &self.mask,
            ref_mask.as_ref(),
            prop_indices.as_deref(),
            with_indices.as_deref(),
            sort,
            only_missing_witness,
            max_cell_count,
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
            d.set_item("min_nonzero_count", r.min_nonzero_count)?;
            d.set_item("min_nonzero_cell", r.min_nonzero_cell)?;
            d.set_item("min_nonzero_ratio", r.min_nonzero_ratio)?;
            out.append(d)?;
        }
        Ok((out, total_matching))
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

    #[pyo3(signature = (max_size=3, witness_status="witnessed", rank_by_impact=false, dedup=true, cover=false, auto_size=false, top=None))]
    fn minimal_gaps<'py>(
        &self,
        py: Python<'py>,
        max_size: usize,
        witness_status: &str,
        rank_by_impact: bool,
        dedup: bool,
        cover: bool,
        auto_size: bool,
        top: Option<usize>,
    ) -> PyResult<(Bound<'py, PyList>, usize, usize)> {
        let wmask = eval_status_spec(&self.table, witness_status).map_err(to_val_err)?;
        let (rows, eff_size, total_before) = minimal_gaps(
            &self.table,
            &self.mask,
            &wmask,
            max_size,
            rank_by_impact,
            dedup,
            cover,
            auto_size,
            top,
        );
        let out = PyList::empty(py);
        for r in rows {
            let d = PyDict::new(py);
            d.set_item("literals", r.literals)?;
            d.set_item("aliases", r.aliases)?;
            d.set_item("target_count", r.target_count)?;
            d.set_item("target_frac", r.target_frac)?;
            d.set_item("marginal_count", r.marginal_count)?;
            d.set_item("cumulative_count", r.cumulative_count)?;
            d.set_item("cumulative_frac", r.cumulative_frac)?;
            d.set_item("size", r.size)?;
            d.set_item("zfc_safe", r.zfc_safe)?;
            d.set_item("all_witnesses_safe", r.all_witnesses_safe)?;
            out.append(d)?;
        }
        Ok((out, eff_size, total_before))
    }

    #[pyo3(signature = (max_size=2, max_rows=15, max_ratio=0.35, ref_status="zfc_witness", sort="score", top=None))]
    fn pockets<'py>(
        &self,
        py: Python<'py>,
        max_size: usize,
        max_rows: usize,
        max_ratio: f64,
        ref_status: &str,
        sort: &str,
        top: Option<usize>,
    ) -> PyResult<(Bound<'py, PyList>, usize)> {
        let rmask = eval_status_spec(&self.table, ref_status).map_err(to_val_err)?;
        let (rows, total_matching) = pockets(
            &self.table,
            &self.mask,
            &rmask,
            max_size,
            max_rows,
            max_ratio,
            sort,
            top,
        )
        .map_err(to_val_err)?;
        let out = PyList::empty(py);
        for r in rows {
            let d = PyDict::new(py);
            d.set_item("study", r.study)?;
            d.set_item("study_target_total", r.study_target_total)?;
            d.set_item("literals", r.literals)?;
            d.set_item("aliases", r.aliases)?;
            d.set_item("size", r.size)?;
            d.set_item("target_count", r.target_count)?;
            d.set_item("target_frac", r.target_frac)?;
            d.set_item("min_marginal", r.min_marginal)?;
            d.set_item("new_forced", r.new_forced)?;
            d.set_item("new_zero_pairs", r.new_zero_pairs)?;
            d.set_item("d1_count", r.d1_count)?;
            d.set_item("open_problem_count", r.open_problem_count)?;
            d.set_item("zfc_witness_count", r.zfc_witness_count)?;
            d.set_item("all_witness_count", r.all_witness_count)?;
            d.set_item("zfc_safe", r.zfc_safe)?;
            d.set_item("all_witnesses_safe", r.all_witnesses_safe)?;
            d.set_item("score", r.score)?;
            out.append(d)?;
        }
        Ok((out, total_matching))
    }

    fn axioms<'py>(&self, py: Python<'py>) -> PyResult<Bound<'py, PyList>> {
        let rows = axiom_breakdown(&self.table, &self.mask);
        let out = PyList::empty(py);
        for r in rows {
            let d = PyDict::new(py);
            d.set_item("axioms", r.axioms)?;
            d.set_item("witness_total", r.witness_total)?;
            d.set_item("witness_only", r.witness_only)?;
            d.set_item("witness_independent", r.witness_independent)?;
            d.set_item("witness_exclusive", r.witness_exclusive)?;
            d.set_item("refute_total", r.refute_total)?;
            d.set_item("refute_only", r.refute_only)?;
            d.set_item("refute_independent", r.refute_independent)?;
            d.set_item("refute_exclusive", r.refute_exclusive)?;
            out.append(d)?;
        }
        Ok(out)
    }

    #[pyo3(signature = (ref_status="zfc_witness", max_dist=1, top_flips=20, examples_per_flip=3))]
    fn neighbors<'py>(
        &self,
        py: Python<'py>,
        ref_status: &str,
        max_dist: usize,
        top_flips: usize,
        examples_per_flip: usize,
    ) -> PyResult<Bound<'py, PyDict>> {
        let rmask = eval_status_spec(&self.table, ref_status).map_err(to_val_err)?;
        let rep = neighbors(&self.table, &self.mask, &rmask, max_dist, top_flips, examples_per_flip);
        let d = PyDict::new(py);
        d.set_item("total_target", rep.total_target)?;
        d.set_item("total_ref", rep.total_ref)?;
        d.set_item("within_max_dist", rep.within_max_dist)?;
        d.set_item("distance_histogram", rep.distance_histogram)?;
        let flips = PyList::empty(py);
        for f in rep.by_flip {
            let fd = PyDict::new(py);
            fd.set_item("property", f.property)?;
            fd.set_item("target_value", f.target_value)?;
            fd.set_item("target_rows", f.target_rows)?;
            fd.set_item("edges", f.edges)?;
            let exs = PyList::empty(py);
            for ex in f.examples {
                let ed = PyDict::new(py);
                ed.set_item("target_pattern", ex.target_pattern)?;
                ed.set_item("witness_pattern", ex.witness_pattern)?;
                ed.set_item("witness_recipe", ex.witness_recipe)?;
                exs.append(ed)?;
            }
            fd.set_item("examples", exs)?;
            flips.append(fd)?;
        }
        d.set_item("by_flip", flips)?;
        Ok(d)
    }

    #[pyo3(signature = (max_gap_size=3, witness_status="witnessed", cover=true, top=20))]
    fn witness_targets<'py>(
        &self,
        py: Python<'py>,
        max_gap_size: usize,
        witness_status: &str,
        cover: bool,
        top: usize,
    ) -> PyResult<(Bound<'py, PyList>, usize, usize)> {
        let wmask = eval_status_spec(&self.table, witness_status).map_err(to_val_err)?;
        let (rows, eff_size, total_gaps) =
            witness_targets(&self.table, &self.mask, &wmask, max_gap_size, cover, top);
        let out = PyList::empty(py);
        for r in rows {
            let d = PyDict::new(py);
            d.set_item("index", r.index)?;
            d.set_item("pattern", r.pattern)?;
            d.set_item("true_props", r.true_props)?;
            d.set_item("diff_props", r.diff_props)?;
            d.set_item("gaps_closed", r.gaps_closed)?;
            d.set_item("marginal_gaps_closed", r.marginal_gaps_closed)?;
            d.set_item("cumulative_gaps_closed", r.cumulative_gaps_closed)?;
            d.set_item("total_gaps", r.total_gaps)?;
            d.set_item("nearest_witness_dist", r.nearest_witness_dist)?;
            d.set_item("nearest_witness_recipe", r.nearest_witness_recipe)?;
            d.set_item("nearest_witness_flips", r.nearest_witness_flips)?;
            out.append(d)?;
        }
        Ok((out, eff_size, total_gaps))
    }

    #[pyo3(signature = (base_status="zfc_witness", op="and", cover=true, top=20))]
    fn generators<'py>(
        &self,
        py: Python<'py>,
        base_status: &str,
        op: &str,
        cover: bool,
        top: usize,
    ) -> PyResult<Bound<'py, PyDict>> {
        let bmask = eval_status_spec(&self.table, base_status).map_err(to_val_err)?;
        let rep = generators(&self.table, &self.mask, &bmask, op, cover, top).map_err(to_val_err)?;
        let d = PyDict::new(py);
        d.set_item("op", rep.op)?;
        d.set_item("total_target", rep.total_target)?;
        d.set_item("total_base", rep.total_base)?;
        d.set_item("irreducible_count", rep.irreducible_count)?;
        let rows = PyList::empty(py);
        for r in rep.rows {
            let rd = PyDict::new(py);
            rd.set_item("index", r.index)?;
            rd.set_item("pattern", r.pattern)?;
            rd.set_item("true_props", r.true_props)?;
            rd.set_item("diff_props", r.diff_props)?;
            rd.set_item("irreducible", r.irreducible)?;
            rd.set_item("direct_unlock", r.direct_unlock)?;
            rd.set_item("marginal_unlock", r.marginal_unlock)?;
            rd.set_item("cumulative_unlock", r.cumulative_unlock)?;
            rd.set_item("cumulative_frac", r.cumulative_frac)?;
            rows.append(rd)?;
        }
        d.set_item("rows", rows)?;
        Ok(d)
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

    #[pyo3(signature = (limit=None, offset=0, nearest_status=None))]
    fn list_rows<'py>(
        &self,
        py: Python<'py>,
        limit: Option<usize>,
        offset: usize,
        nearest_status: Option<&str>,
    ) -> PyResult<Bound<'py, PyList>> {
        let nmask = match nearest_status {
            Some(s) => Some(eval_status_spec(&self.table, s).map_err(to_val_err)?),
            None => None,
        };
        let rows = list_rows(&self.table, &self.mask, limit, offset, nmask.as_ref());
        let out = PyList::empty(py);
        for r in rows {
            out.append(row_detail_to_py(py, r)?)?;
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
    pub(crate) table: Arc<StudyTable>,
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

    #[pyo3(signature = (expr, witness_limit=5))]
    fn check<'py>(
        &self,
        py: Python<'py>,
        expr: &str,
        witness_limit: usize,
    ) -> PyResult<Bound<'py, PyDict>> {
        let m = eval_expr(&self.table, expr).map_err(to_val_err)?;
        check_report_to_py(py, check_clause(&self.table, &m, witness_limit))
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

    #[pyo3(signature = (expr, witness_limit=5))]
    fn check_all<'py>(
        &self,
        py: Python<'py>,
        expr: &str,
        witness_limit: usize,
    ) -> PyResult<Bound<'py, PyList>> {
        let needed_props = expr_properties(expr).map_err(to_val_err)?;
        let out = PyList::empty(py);
        let mut matched_any_study = false;
        for sid in self.study_ids() {
            let t = &self.studies[&sid];
            let all_known = needed_props
                .iter()
                .all(|p| t.prop_index.contains_key(p) || t.ambient.iter().any(|a| a == p));
            let any_non_ambient = needed_props.is_empty()
                || needed_props.iter().any(|p| t.prop_index.contains_key(p));
            if !all_known || !any_non_ambient {
                continue;
            }
            matched_any_study = true;
            let m = eval_expr(t, expr).map_err(to_val_err)?;
            out.append(check_report_to_py(py, check_clause(t, &m, witness_limit))?)?;
        }
        if !matched_any_study {
            return Err(PyValueError::new_err(format!(
                "no canonical study contains all properties referenced by {expr:?}: {}",
                needed_props.join(", ")
            )));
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

pub fn register(m: &Bound<'_, PyModule>) -> PyResult<()> {
    m.add_class::<PyEngine>()?;
    m.add_class::<PyStudy>()?;
    m.add_class::<PyRowSet>()?;
    m.add_function(wrap_pyfunction!(py_fingerprint_content, m)?)?;
    Ok(())
}
