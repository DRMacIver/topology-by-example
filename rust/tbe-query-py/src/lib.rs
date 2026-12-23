//! PyO3 Python bindings (`topology_by_example._query`) for `tbe-query-core`.

mod cardinals;
mod discover;
mod grid;
mod kbdata;
mod kernels;
mod links;
mod piprover;
mod rows;
mod site;
mod site_cells;
mod site_check;
mod theory;

use pyo3::exceptions::{PyTimeoutError, PyValueError};
use pyo3::prelude::*;
use tbe_query_core::{HypotheticalTransferSpec, QueryEngine, Recipe, SearchBudget};

#[pyclass(name = "Engine", frozen)]
pub(crate) struct PyEngine {
    pub(crate) inner: QueryEngine,
}

#[pymethods]
impl PyEngine {
    /// Load a compiled Knowledge Base from its JSON string representation.
    #[staticmethod]
    fn from_json(py: Python<'_>, kb_json: &str) -> PyResult<Self> {
        let inner = py
            .detach(|| QueryEngine::from_json(kb_json))
            .map_err(|e| PyValueError::new_err(format!("invalid KB JSON: {e}")))?;
        Ok(Self { inner })
    }

    /// True if this engine carries temporary hypothetical transfer laws.
    fn has_hypothetical_transfers(&self) -> bool {
        self.inner.has_hypothetical_transfers()
    }

    /// Return a forked Engine with temporary hypothetical transfer laws (base Engine untouched).
    fn with_hypothetical_transfers_json(&self, specs_json: &str) -> PyResult<Self> {
        let specs: Vec<HypotheticalTransferSpec> = serde_json::from_str(specs_json)
            .map_err(|e| PyValueError::new_err(format!("invalid hypothetical transfers JSON: {e}")))?;
        let inner = self
            .inner
            .with_hypothetical_transfers(&specs)
            .map_err(PyValueError::new_err)?;
        Ok(Self { inner })
    }

    /// Return canonical property ids (optionally filtered by role, e.g. `"main"`).
    #[pyo3(signature = (role=None))]
    fn properties(&self, role: Option<&str>) -> Vec<String> {
        self.inner
            .index
            .kb
            .properties
            .iter()
            .filter(|p| role.map_or(true, |r| p.role == r))
            .map(|p| p.id.clone())
            .collect()
    }

    /// Return canonical non-stub operator metadata `(id, arity, transfer_count)` as JSON.
    fn operators_json(&self) -> PyResult<String> {
        let ops: Vec<serde_json::Value> = self
            .inner
            .index
            .kb
            .operators
            .iter()
            .filter(|op| !op.stub)
            .map(|op| {
                let n_transfers = self
                    .inner
                    .index
                    .kb
                    .transfers
                    .iter()
                    .filter(|t| t.operator == op.id)
                    .count();
                serde_json::json!({
                    "id": op.id,
                    "name": op.name,
                    "arity": op.arity,
                    "transfer_count": n_transfers,
                    "has_lean": op.lean.is_some(),
                })
            })
            .collect();
        serde_json::to_string(&ops).map_err(|e| PyValueError::new_err(e.to_string()))
    }

    /// Parse a query string and return its canonical formatted form (or raise ValueError).
    fn parse(&self, query: &str) -> PyResult<String> {
        let q = self
            .inner
            .parse(query)
            .map_err(|e| PyValueError::new_err(e.to_string()))?;
        Ok(q.to_string())
    }

    /// Parse a query string and return its AST as JSON.
    fn parse_json(&self, query: &str) -> PyResult<String> {
        let q = self
            .inner
            .parse(query)
            .map_err(|e| PyValueError::new_err(e.to_string()))?;
        serde_json::to_string(&q).map_err(|e| PyValueError::new_err(e.to_string()))
    }

    /// Execute a query and return the structured `QueryResult` serialized as JSON.
    /// Three flags are true when `timeout_ms` cut a part of the answer short: `matches_incomplete`
    /// for the lists of examples and, for an `unknown` answer, `conditional_incomplete` for the
    /// sweep of axioms and `impact.incomplete` for the list of affected open problems.
    #[pyo3(signature = (query, *, max_depth=2, max_nodes=256, max_candidates=120, max_prover_nodes=2000, timeout_ms=1000, sweep_axioms=true, max_witnesses=None, include_partial=false))]
    #[allow(clippy::too_many_arguments)]
    fn run_json(
        &self,
        py: Python<'_>,
        query: &str,
        max_depth: usize,
        max_nodes: usize,
        max_candidates: usize,
        max_prover_nodes: usize,
        timeout_ms: u64,
        sweep_axioms: bool,
        max_witnesses: Option<usize>,
        include_partial: bool,
    ) -> PyResult<String> {
        let budget = SearchBudget {
            max_construction_depth: max_depth,
            max_construction_nodes: max_nodes,
            max_candidates_per_var: max_candidates,
            max_prover_nodes,
            timeout_ms,
            max_witnesses,
            include_partial,
        };
        let res = py
            .detach(|| self.inner.run(query, budget, sweep_axioms))
            .map_err(|e| {
                if e.starts_with("query timed out") {
                    PyTimeoutError::new_err(e)
                } else {
                    PyValueError::new_err(e)
                }
            })?;
        serde_json::to_string(&res).map_err(|e| PyValueError::new_err(e.to_string()))
    }

    /// Direct signed property profile of a named space without parsing a textual query.
    #[pyo3(signature = (space_id, *, axioms=vec![], properties=None))]
    fn space_profile_json(
        &self,
        py: Python<'_>,
        space_id: &str,
        axioms: Vec<String>,
        properties: Option<Vec<String>>,
    ) -> PyResult<String> {
        let prof = py
            .detach(|| self.inner.space_profile(space_id, &axioms, properties.as_deref()))
            .map_err(PyValueError::new_err)?;
        serde_json::to_string(&prof).map_err(|e| PyValueError::new_err(e.to_string()))
    }

    /// Evaluate a single construction recipe JSON (`"space-id"` or `{"op": "...", "args": [...]}`).
    #[pyo3(signature = (recipe_json, *, axioms=vec![], properties=None))]
    fn eval_recipe_json(
        &self,
        py: Python<'_>,
        recipe_json: &str,
        axioms: Vec<String>,
        properties: Option<Vec<String>>,
    ) -> PyResult<String> {
        let recipe: Recipe = serde_json::from_str(recipe_json)
            .map_err(|e| PyValueError::new_err(format!("invalid recipe JSON: {e}")))?;
        let prof = py
            .detach(|| self.inner.eval_recipe(&recipe, &axioms, properties.as_deref()))
            .map_err(PyValueError::new_err)?;
        serde_json::to_string(&prof).map_err(|e| PyValueError::new_err(e.to_string()))
    }

    /// Batch-evaluate a JSON list of construction recipes.
    #[pyo3(signature = (recipes_json, *, axioms=vec![], properties=None))]
    fn eval_recipes_batch_json(
        &self,
        py: Python<'_>,
        recipes_json: &str,
        axioms: Vec<String>,
        properties: Option<Vec<String>>,
    ) -> PyResult<String> {
        let recipes: Vec<Recipe> = serde_json::from_str(recipes_json)
            .map_err(|e| PyValueError::new_err(format!("invalid recipes JSON: {e}")))?;
        let profs = py
            .detach(|| self.inner.eval_recipes_batch(&recipes, &axioms, properties.as_deref()))
            .map_err(PyValueError::new_err)?;
        serde_json::to_string(&profs).map_err(|e| PyValueError::new_err(e.to_string()))
    }

    /// Compute incomparable minimal sufficient conditions on `operator`'s argument(s).
    #[pyo3(signature = (operator, targets, *, axioms=vec![], max_witnesses=5))]
    fn sufficient_conditions_json(
        &self,
        py: Python<'_>,
        operator: &str,
        targets: Vec<String>,
        axioms: Vec<String>,
        max_witnesses: usize,
    ) -> PyResult<String> {
        let rep = py
            .detach(|| self.inner.sufficient_conditions(operator, &targets, &axioms, max_witnesses))
            .map_err(PyValueError::new_err)?;
        serde_json::to_string(&rep).map_err(|e| PyValueError::new_err(e.to_string()))
    }

    /// Find closest named spaces (and optionally unary constructions) with missing proof obligations.
    #[pyo3(signature = (targets, *, axioms=vec![], max_contradicted=1, max_unknown=None, limit=20, include_constructions=false))]
    fn partial_matches_json(
        &self,
        targets: Vec<String>,
        axioms: Vec<String>,
        max_contradicted: usize,
        max_unknown: Option<usize>,
        limit: usize,
        include_constructions: bool,
    ) -> PyResult<String> {
        let rep = self
            .inner
            .partial_matches(
                &targets,
                &axioms,
                max_contradicted,
                max_unknown,
                limit,
                include_constructions,
            )
            .map_err(PyValueError::new_err)?;
        serde_json::to_string(&rep).map_err(|e| PyValueError::new_err(e.to_string()))
    }

    /// Enumerate witnessed (verified + strictly separated hypothetical) and unwitnessed consistent profiles.
    #[pyo3(signature = (properties, *, axioms=vec![], operators=None, max_depth=1, exclude_masks=vec![], exclude_open_problems=false, enumerate_unwitnessed=true, max_unwitnessed=100000, timeout_ms=5000))]
    #[allow(clippy::too_many_arguments)]
    fn enumerate_profiles_json(
        &self,
        properties: Vec<String>,
        axioms: Vec<String>,
        operators: Option<Vec<String>>,
        max_depth: usize,
        exclude_masks: Vec<(String, String)>,
        exclude_open_problems: bool,
        enumerate_unwitnessed: bool,
        max_unwitnessed: usize,
        timeout_ms: u64,
    ) -> PyResult<String> {
        let rep = self
            .inner
            .enumerate_profiles(
                &properties,
                &axioms,
                operators.as_deref(),
                max_depth,
                &exclude_masks,
                exclude_open_problems,
                enumerate_unwitnessed,
                max_unwitnessed,
                timeout_ms,
            )
            .map_err(PyValueError::new_err)?;
        serde_json::to_string(&rep).map_err(|e| PyValueError::new_err(e.to_string()))
    }

    /// Inspect a property, space, axiom, family, or operator by id or alias.
    fn describe_json(&self, name: &str) -> PyResult<String> {
        let val = self
            .inner
            .describe(name)
            .map_err(PyValueError::new_err)?;
        serde_json::to_string(&val).map_err(|e| PyValueError::new_err(e.to_string()))
    }

    /// Substring search across properties, spaces, axioms, families, and operators.
    #[pyo3(signature = (query, *, limit=20))]
    fn search_json(&self, query: &str, limit: usize) -> PyResult<String> {
        let val = self.inner.search_symbols(query, limit);
        serde_json::to_string(&val).map_err(|e| PyValueError::new_err(e.to_string()))
    }

    /// Return basic KB statistics as JSON.
    fn stats_json(&self) -> PyResult<String> {
        let kb = &self.inner.index.kb;
        let obj = serde_json::json!({
            "version": kb.version,
            "fingerprint": kb.fingerprint,
            "properties": kb.properties.len(),
            "spaces": kb.spaces.len(),
            "families": kb.families.len(),
            "operators": kb.operators.len(),
            "implications": kb.implications.len(),
            "transfers": kb.transfers.len(),
            "hypothetical_transfers": kb.transfers.iter().filter(|t| t.hypothetical).count(),
            "relational_transfers": kb.relational_transfers.len(),
            "concrete_relations": kb.concrete_relations.len(),
            "open_problems": kb.open_problems.len(),
            "problem_links": kb.problem_links.len(),
        });
        serde_json::to_string(&obj).map_err(|e| PyValueError::new_err(e.to_string()))
    }
}

/// Compute the irredundant prefix of `clauses` (sorted by `(len, clause)`), omitting any
/// clause already implied by earlier retained clauses (`profile_clauses.irredundant_prefix`).
#[pyfunction]
fn irredundant_prefix(py: Python<'_>, clauses: Vec<Vec<i32>>) -> Vec<Vec<i32>> {
    py.detach(|| tbe_query_core::sat::SatSolver::irredundant_prefix(clauses))
}

#[pyfunction]
#[allow(clippy::too_many_arguments)]
fn cube_pool_grow(
    py: Python<'_>,
    n_rows: usize,
    root_witnesses: Vec<Vec<u8>>,
    neutral: Vec<Vec<u8>>,
    changes: Vec<Vec<u8>>,
    init_best_extra: usize,
    layer_extra: Option<usize>,
    collect_ties: bool,
) -> (Option<Vec<usize>>, Vec<Vec<usize>>, usize) {
    py.detach(move || {
        let rw: Vec<&[u8]> = root_witnesses.iter().map(Vec::as_slice).collect();
        let nu: Vec<&[u8]> = neutral.iter().map(Vec::as_slice).collect();
        let ch: Vec<&[u8]> = changes.iter().map(Vec::as_slice).collect();
        let res = tbe_query_core::cube_pool::grow_exhaustive(
            n_rows,
            &rw,
            &nu,
            &ch,
            init_best_extra,
            layer_extra,
            collect_ties,
        );
        (res.best, res.ties, res.visited)
    })
}

#[pymodule]
fn _query(m: &Bound<'_, PyModule>) -> PyResult<()> {
    m.add_class::<PyEngine>()?;
    m.add_function(wrap_pyfunction!(irredundant_prefix, m)?)?;
    m.add_function(wrap_pyfunction!(cube_pool_grow, m)?)?;
    m.add_class::<kernels::PyClauseSet>()?;
    m.add_class::<theory::PyTheoryTable>()?;
    m.add_class::<theory::PyGrounding>()?;
    m.add_class::<theory::PyPresent>()?;
    m.add_class::<theory::PyRowResult>()?;
    m.add_class::<theory::PyQuietClauses>()?;
    m.add_class::<theory::PyQuietTransferClauses>()?;
    m.add_function(wrap_pyfunction!(grid::row_cells, m)?)?;
    m.add_function(wrap_pyfunction!(grid::fact_closure, m)?)?;
    m.add_function(wrap_pyfunction!(grid::compute_facts, m)?)?;
    m.add_function(wrap_pyfunction!(theory::derive_rows, m)?)?;
    m.add_function(wrap_pyfunction!(theory::row_bits_batch, m)?)?;
    m.add_class::<cardinals::PyCardinalCalculus>()?;
    m.add_class::<cardinals::PyCardinalClosure>()?;
    m.add_class::<piprover::PyPiProver>()?;
    m.add_function(wrap_pyfunction!(kernels::scan_html, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::fast_unescape, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::escape_out, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::plain_tex, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::plain_tex_tables, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::check_links, m)?)?;
    m.add_class::<kernels::PyLeanHighlighter>()?;
    m.add_class::<kernels::PyNotation>()?;
    m.add_function(wrap_pyfunction!(kernels::yaml_subset, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::read_yaml_dir, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::load_solutions_dir, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::parse_catalogue_json_bytes, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::build_catalogue_entries, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::parse_lean_def_bodies, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::parse_frontier_lean_defs, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::extract_catalogue_bodies, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::extract_catalogue_shapes, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::copy_tree, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::copy_files, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::arg_literals, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::shift_clauses, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::front_matter_tree, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::front_matter_tree_with_dirs, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::python_space, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::python_spaces_all, m)?)?;
    m.add_class::<kernels::PyProjector>()?;
    m.add_class::<kernels::PyModelCounter>()?;
    m.add_function(wrap_pyfunction!(kernels::count_models, m)?)?;
    m.add_class::<kernels::PyUnitPropagator>()?;
    m.add_class::<kernels::PyRewriteTrie>()?;
    m.add_function(wrap_pyfunction!(kernels::compact_ternary_rows, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::kb_complete, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::todd_coxeter, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::transitive_reps, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::poset_dismantle, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::poset_propagate, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::poset_aut_group, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::poset_find_first_aut, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::poset_euler, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::boundary_rank_and_torsion, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::simplices_reduced_homology, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::poset_reduced_homology, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::poset_reduced_homology_adj, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::unions_candidates, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::unions_pair_gains_closed, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::lazy_cover_round, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::poset_is_rigid, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::poset_decoration_flags, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::poset_refinement, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::poset_upper_sets, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::poset_canonical, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::poset_component_algebra, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::random_transitive_reps, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::simplify_presentation, m)?)?;
    m.add_class::<kernels::PyDistinctSumIndex>()?;
    m.add_function(wrap_pyfunction!(kernels::count_finite_sums, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::count_finite_sums_projected, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::sum_closure, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::lp_feasible, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::scan_lean_dir_imports, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::sieve_cube, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::compact_closure, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::scan_reference_index_files, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::check_reference_index_jsonl, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::compile_frontier_closure, m)?)?;
    m.add_class::<kernels::PyFrontierPrefix>()?;
    m.add_class::<kernels::PyFrontierProgram>()?;
    m.add_function(wrap_pyfunction!(kernels::eval_frontier_samples, m)?)?;
    m.add_class::<kernels::PySatSolver>()?;
    m.add_function(wrap_pyfunction!(kernels::check_conditional_exclusions, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::match_row_bitsets, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::lean_decl_hrefs, m)?)?;
    m.add_class::<kernels::PyBitsetFrontier>()?;
    m.add_function(wrap_pyfunction!(kernels::mathematical_json, m)?)?;
    m.add_class::<kernels::PySink>()?;
    m.add_function(wrap_pyfunction!(kernels::near_rows, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::markdown, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::markdown_links, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::stat_fingerprint, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::tree_digests, m)?)?;
    m.add_class::<kernels::PyReaderNames>()?;
    m.add_function(wrap_pyfunction!(kernels::reader_page_findings, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::check_pages_contain_terms, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::site_facts_listed, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::site_references_inspect, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::site_family_facts_listed, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::site_family_references_inspect, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::index_lean_modules, m)?)?;
    m.add_class::<kernels::PyLeanLibrary>()?;
    m.add_function(wrap_pyfunction!(kernels::parse_lean_module, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::parse_lean_files, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::parse_lean_library, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::load_lean_library, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::resolve_lean_decl_modules, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::scan_lean_headers, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::plan_ci_waves, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::sim_ci_4cpu, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::pack_ci_wave, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::topo_order_ci, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::wave_records_ci, m)?)?;
    m.add_class::<kbdata::PyLeanIndex>()?;
    m.add_function(wrap_pyfunction!(kbdata::grid_rows, m)?)?;
    m.add_function(wrap_pyfunction!(kbdata::kb_row_props, m)?)?;
    m.add_function(wrap_pyfunction!(kbdata::json_dumps, m)?)?;
    m.add_function(wrap_pyfunction!(kbdata::json_sha256, m)?)?;
    m.add_function(wrap_pyfunction!(kbdata::json_dumps_fingerprinted, m)?)?;
    m.add_class::<site::PyContentUrlMap>()?;
    m.add_class::<site::PyLeanPages>()?;
    m.add_class::<site::PyCataloguePages>()?;
    m.add_class::<site::PyTheoremPages>()?;
    m.add_class::<site::PySpacePages>()?;
    m.add_class::<site::PyPropertyPages>()?;
    m.add_class::<site::PyFamilyPages>()?;
    m.add_class::<site::PyPageRenderer>()?;
    m.add_class::<site_cells::PyCellTable>()?;
    m.add_class::<site_cells::PyCellMarkup>()?;
    m.add_class::<site_cells::PyExampleTable>()?;
    m.add_function(wrap_pyfunction!(site::extract_math, m)?)?;
    m.add_function(wrap_pyfunction!(site::extract_real_formulas, m)?)?;
    m.add_function(wrap_pyfunction!(links::content_links, m)?)?;
    m.add_function(wrap_pyfunction!(links::content_citation_keys, m)?)?;
    m.add_function(wrap_pyfunction!(site::body_html, m)?)?;
    m.add_class::<site::PyNotationText>()?;
    m.add_function(wrap_pyfunction!(site_check::check_links_threads, m)?)?;
    m.add_function(wrap_pyfunction!(kernels::blake3_hex, m)?)?;
    m.add("KB_VERSION", tbe_query_core::KB_VERSION)?;
    rows::register(m)?;
    discover::register(m)?;
    Ok(())
}
