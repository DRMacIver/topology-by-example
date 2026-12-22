//! Unified, timeout-bounded, parallel Rust discovery kernels bridging `tbe-rows` and `tbe-query-core`.
//!
//! Provides:
//! - `discover_study_witnesses`: rayon-parallel, multi-round bitset witness discovery (deduplicated
//!   seeds + existing study witnesses + all Lean unary ops + prioritized binary ops + goal-directed
//!   backward search), strictly bounded by `timeout_ms`.
//! - `near_misses_study`: 0-contradiction partial-match scanner aggregating missing Lean facts
//!   by how many unresolved rows they unlock, strictly bounded by `timeout_ms`.
//! - `eval_recipe_for_study`: instant recipe evaluation against a study + Hamming diff to the
//!   nearest row in a target selection.

use std::collections::{BTreeMap, HashMap, HashSet};
use std::sync::atomic::{AtomicBool, AtomicUsize, Ordering};
use std::time::Instant;

use pyo3::exceptions::PyValueError;
use pyo3::prelude::*;
use pyo3::types::{PyDict, PyList};
use rayon::prelude::*;

use tbe_query_core::research::{
    backward_search_constructions, eval_operator_bits, eval_recipe_bits, space_bits_under_axioms,
    Recipe,
};
use tbe_query_core::search::{Deadline, SearchBudget};

use crate::rows::{PyRowSet, PyStudy};
use crate::PyEngine;

#[inline]
fn has_bit(bits: &[u64], idx: usize) -> bool {
    (bits[idx / 64] & (1u64 << (idx % 64))) != 0
}

#[inline]
fn set_bit(bits: &mut [u64], idx: usize) {
    bits[idx / 64] |= 1u64 << (idx % 64);
}

/// Parse a recipe string like `"space-id"` or `"product(a, sum(b, c))"` into `Recipe`.
pub(crate) fn parse_recipe_str(text: &str) -> Result<Recipe, String> {
    let s = text.trim();
    if s.is_empty() {
        return Err("empty recipe".into());
    }
    let Some(lparen) = s.find('(') else {
        return Ok(Recipe::Named(s.to_string()));
    };
    if !s.ends_with(')') {
        return Err(format!("unbalanced parentheses in recipe `{text}`"));
    }
    let op = s[..lparen].trim().to_string();
    let inner = s[lparen + 1..s.len() - 1].trim();
    if inner.is_empty() {
        return Ok(Recipe::Op {
            op,
            args: Vec::new(),
        });
    }
    let mut args = Vec::new();
    let mut depth: i32 = 0;
    let mut start = 0usize;
    for (i, ch) in inner.char_indices() {
        match ch {
            '(' => depth += 1,
            ')' => {
                depth -= 1;
                if depth < 0 {
                    return Err(format!("unbalanced parentheses in recipe `{text}`"));
                }
            }
            ',' if depth == 0 => {
                args.push(parse_recipe_str(&inner[start..i])?);
                start = i + 1;
            }
            _ => {}
        }
    }
    if depth != 0 {
        return Err(format!("unbalanced parentheses in recipe `{text}`"));
    }
    args.push(parse_recipe_str(&inner[start..])?);
    Ok(Recipe::Op { op, args })
}

#[derive(Clone)]
struct SeedEntry {
    recipe: String,
    depth: usize,
    pos: Vec<u64>,
    neg: Vec<u64>,
    conds: u64,
    matches_ambient: bool,
    from_study: bool,
}

fn check_ambient(pos: &[u64], amb_ids: &[usize]) -> bool {
    amb_ids.iter().all(|&pid| has_bit(pos, pid))
}

fn extract_complete_pattern(pos: &[u64], neg: &[u64], prop_ids: &[usize]) -> Option<u64> {
    let mut pat = 0u64;
    for (i, &pid) in prop_ids.iter().enumerate() {
        let t = has_bit(pos, pid);
        let f = has_bit(neg, pid);
        if t == f {
            return None;
        }
        if t {
            pat |= 1u64 << i;
        }
    }
    Some(pat)
}

fn bits_to_pattern_str(pat: u64, n: usize) -> String {
    (0..n)
        .map(|i| if (pat >> i) & 1 == 1 { '1' } else { '0' })
        .collect()
}

fn row_bits_u64(table: &tbe_rows::table::StudyTable, row_idx: usize) -> u64 {
    let mut pat = 0u64;
    for p in 0..table.num_props() {
        if table.row_prop(row_idx, p) {
            pat |= 1u64 << p;
        }
    }
    pat
}

fn is_symmetric_op(op_id: &str) -> bool {
    matches!(op_id, "product" | "sum" | "wedge")
}

struct HitInfo {
    pattern: String,
    row_index: usize,
    recipe: String,
    depth: usize,
    source: &'static str,
}

struct ParallelHit {
    pat: u64,
    recipe: String,
    depth: usize,
    pos: Vec<u64>,
    neg: Vec<u64>,
    conds: u64,
    is_target: bool,
}

#[allow(clippy::too_many_arguments)]
#[pyfunction]
#[pyo3(signature = (qe, rowset, *, operators=None, axioms=None, seed_study_witnesses=true, expand_unary_seeds=true, run_unary=true, run_binary=true, rounds=2, backward_limit=12, max_depth=2, timeout_ms=5000))]
pub fn discover_study_witnesses<'py>(
    py: Python<'py>,
    qe: &PyEngine,
    rowset: &PyRowSet,
    operators: Option<Vec<String>>,
    axioms: Option<Vec<String>>,
    seed_study_witnesses: bool,
    expand_unary_seeds: bool,
    run_unary: bool,
    run_binary: bool,
    rounds: usize,
    backward_limit: usize,
    max_depth: usize,
    timeout_ms: u64,
) -> PyResult<Bound<'py, PyDict>> {
    let table = &rowset.table;
    let target_mask = &rowset.mask;
    if table.num_props() > 64 {
        return Err(PyValueError::new_err(
            "discover_study_witnesses supports studies with at most 64 properties",
        ));
    }

    let kb = &qe.inner.index;
    let mut prop_kb_ids = Vec::with_capacity(table.num_props());
    for p in &table.properties {
        let &pid = kb.prop_idx.get(p).ok_or_else(|| {
            PyValueError::new_err(format!("property `{p}` not found in QueryEngine KB"))
        })?;
        prop_kb_ids.push(pid);
    }
    let mut amb_kb_ids = Vec::with_capacity(table.ambient.len());
    for a in &table.ambient {
        let &aid = kb.prop_idx.get(a).ok_or_else(|| {
            PyValueError::new_err(format!("ambient property `{a}` not found in QueryEngine KB"))
        })?;
        amb_kb_ids.push(aid);
    }

    let op_filter: Option<HashSet<String>> = operators.map(|v| v.into_iter().collect());
    let active_axioms: HashSet<String> = axioms.unwrap_or_default().into_iter().collect();
    let num_rounds = rounds.max(1);

    let result = py.detach(|| {
        let t0 = Instant::now();
        let overall_deadline = Deadline::from_ms(timeout_ms);
        let n_props = table.num_props();

        let mut remaining: HashMap<u64, usize> = HashMap::with_capacity(target_mask.count());
        let mut target_order: Vec<(u64, usize)> = Vec::with_capacity(target_mask.count());
        for r in target_mask.iter_ones() {
            let pat = row_bits_u64(table, r);
            remaining.insert(pat, r);
            target_order.push((pat, r));
        }
        if remaining.is_empty() {
            return (Vec::new(), 0usize, 0usize, false, 0usize, 0u64);
        }

        let mut hits: Vec<HitInfo> = Vec::new();
        let mut evaluated = 0usize;
        let mut timed_out = false;

        let try_record_hit = |pos: &[u64],
                              neg: &[u64],
                              recipe: &str,
                              depth: usize,
                              source: &'static str,
                              rem: &mut HashMap<u64, usize>,
                              hits_out: &mut Vec<HitInfo>| {
            if !check_ambient(pos, &amb_kb_ids) {
                return;
            }
            if let Some(pat) = extract_complete_pattern(pos, neg, &prop_kb_ids) {
                if let Some(ridx) = rem.remove(&pat) {
                    hits_out.push(HitInfo {
                        pattern: bits_to_pattern_str(pat, n_props),
                        row_index: ridx,
                        recipe: recipe.to_string(),
                        depth,
                        source,
                    });
                }
            }
        };

        // Pass 0: Collect deduplicated seeds (all eligible named spaces under `active_axioms` + existing study ZFC witnesses).
        let mut seen_states: HashMap<(Vec<u64>, Vec<u64>, u64), usize> = HashMap::new();
        let mut seeds: Vec<SeedEntry> = Vec::new();

        if active_axioms.is_empty() {
            for &si in &kb.zfc_sorted_spaces {
                let sp = &kb.kb.spaces[si];
                let pos = kb.space_pos_bits[si].clone();
                let neg = kb.space_neg_bits[si].clone();
                let conds = kb.space_cond_bits[si];
                evaluated += 1;
                try_record_hit(&pos, &neg, &sp.id, 0, "named", &mut remaining, &mut hits);
                let key = (pos.clone(), neg.clone(), conds);
                if !seen_states.contains_key(&key) {
                    let matches_ambient = check_ambient(&pos, &amb_kb_ids);
                    let idx = seeds.len();
                    seen_states.insert(key, idx);
                    seeds.push(SeedEntry {
                        recipe: sp.id.clone(),
                        depth: 0,
                        pos,
                        neg,
                        conds,
                        matches_ambient,
                        from_study: false,
                    });
                }
            }
        } else {
            let mut eligible: Vec<usize> = (0..kb.kb.spaces.len())
                .filter(|&si| kb.kb.spaces[si].requires.iter().all(|r| active_axioms.contains(r)))
                .collect();
            eligible.sort_by(|&a, &b| {
                // Prioritize conditional spaces (requires non-empty) first when axioms are active!
                kb.kb.spaces[b]
                    .requires
                    .is_empty()
                    .cmp(&kb.kb.spaces[a].requires.is_empty())
                    .then_with(|| kb.kb.spaces[a].id.cmp(&kb.kb.spaces[b].id))
            });
            for si in eligible {
                if overall_deadline.is_expired() {
                    timed_out = true;
                    break;
                }
                let sp = &kb.kb.spaces[si];
                let (pos, neg, conds) = space_bits_under_axioms(kb, si, &active_axioms);
                evaluated += 1;
                try_record_hit(&pos, &neg, &sp.id, 0, "named", &mut remaining, &mut hits);
                let key = (pos.clone(), neg.clone(), conds);
                if !seen_states.contains_key(&key) {
                    let matches_ambient = check_ambient(&pos, &amb_kb_ids);
                    let idx = seeds.len();
                    seen_states.insert(key, idx);
                    seeds.push(SeedEntry {
                        recipe: sp.id.clone(),
                        depth: 0,
                        pos,
                        neg,
                        conds,
                        matches_ambient,
                        from_study: !sp.requires.is_empty(),
                    });
                }
            }
        }

        if seed_study_witnesses && !overall_deadline.is_expired() {
            let mut wit_recipes: Vec<&String> = table
                .zfc_recipes
                .values()
                .filter(|r| !r.starts_with("solution("))
                .collect();
            wit_recipes.sort_by(|a, b| a.len().cmp(&b.len()).then_with(|| a.cmp(b)));
            wit_recipes.dedup();
            // Parallel-evaluate study witness recipes in chunks!
            let eval_results: Vec<Option<(String, usize, Vec<u64>, Vec<u64>, u64)>> = wit_recipes
                .par_iter()
                .map(|rec_str| {
                    if overall_deadline.is_expired() {
                        return None;
                    }
                    let parsed = parse_recipe_str(rec_str).ok()?;
                    let depth = parsed.depth();
                    let ev = eval_recipe_bits(kb, &parsed, &active_axioms).ok()?;
                    if !ev.consistent {
                        return None;
                    }
                    Some((
                        (*rec_str).clone(),
                        depth,
                        ev.verified_pos,
                        ev.verified_neg,
                        ev.conds,
                    ))
                })
                .collect();
            for item in eval_results {
                let Some((rec_str, depth, pos, neg, conds)) = item else {
                    continue;
                };
                evaluated += 1;
                try_record_hit(
                    &pos,
                    &neg,
                    &rec_str,
                    depth,
                    "study_witness",
                    &mut remaining,
                    &mut hits,
                );
                let key = (pos.clone(), neg.clone(), conds);
                if let Some(&existing_idx) = seen_states.get(&key) {
                    seeds[existing_idx].from_study = true;
                } else {
                    let matches_ambient = check_ambient(&pos, &amb_kb_ids);
                    let idx = seeds.len();
                    seen_states.insert(key, idx);
                    seeds.push(SeedEntry {
                        recipe: rec_str,
                        depth,
                        pos,
                        neg,
                        conds,
                        matches_ambient,
                        from_study: true,
                    });
                }
            }
            if overall_deadline.is_expired() {
                timed_out = true;
            }
        }

        // Prepare unary and binary operator lists (highest-yield first).
        let mut unary_ops: Vec<String> = kb
            .kb
            .operators
            .iter()
            .filter(|op| !op.stub && op.arity == 1 && op.lean.is_some())
            .filter(|op| op_filter.as_ref().map_or(true, |f| f.contains(&op.id)))
            .map(|op| op.id.clone())
            .collect();
        let priority_unary = [
            "closed-extension",
            "open-extension",
            "uniform-cone",
            "indiscrete-loop-blowup",
            "indiscrete-double",
            "kolmogorov-quotient",
            "countable-power",
            "one-point-compactification",
            "alexandroff-duplicate",
        ];
        unary_ops.sort_by(|a, b| {
            let pa = priority_unary
                .iter()
                .position(|x| x == a)
                .unwrap_or(priority_unary.len());
            let pb = priority_unary
                .iter()
                .position(|x| x == b)
                .unwrap_or(priority_unary.len());
            pa.cmp(&pb).then_with(|| a.cmp(b))
        });

        let mut binary_ops: Vec<String> = kb
            .kb
            .operators
            .iter()
            .filter(|op| !op.stub && op.arity == 2 && op.lean.is_some())
            .filter(|op| op_filter.as_ref().map_or(true, |f| f.contains(&op.id)))
            .map(|op| op.id.clone())
            .collect();
        let priority_bin = ["product", "sum", "wedge"];
        binary_ops.sort_by(|a, b| {
            let pa = priority_bin
                .iter()
                .position(|x| x == a)
                .unwrap_or(priority_bin.len());
            let pb = priority_bin
                .iter()
                .position(|x| x == b)
                .unwrap_or(priority_bin.len());
            pa.cmp(&pb).then_with(|| a.cmp(b))
        });

        let total_seeds_initial = seeds.len();
        let mut unary_tested_up_to = 0usize;
        let mut binary_tested_up_to = 0usize;

        for round_idx in 0..num_rounds {
            if remaining.is_empty() || overall_deadline.is_expired() {
                if overall_deadline.is_expired() {
                    timed_out = true;
                }
                break;
            }
            let elapsed_ms = t0.elapsed().as_millis() as u64;
            let rem_total_ms = if timeout_ms == 0 {
                0
            } else {
                timeout_ms.saturating_sub(elapsed_ms)
            };
            if timeout_ms > 0 && rem_total_ms < 25 {
                timed_out = true;
                break;
            }
            // Reserve 15% of initial timeout for backward search on the final round.
            let back_reserve = if backward_limit > 0 && timeout_ms > 0 {
                (timeout_ms * 15) / 100
            } else {
                0
            };
            let forward_rem_ms = rem_total_ms.saturating_sub(back_reserve);
            let rounds_left = (num_rounds - round_idx) as u64;
            let round_budget_ms = if timeout_ms == 0 {
                0
            } else {
                (forward_rem_ms / rounds_left).max(50)
            };

            // Build prioritized seed order for newly added seeds in this round.
            let mut new_indices: Vec<usize> = (unary_tested_up_to..seeds.len()).collect();
            new_indices.sort_by(|&a, &b| {
                seeds[b]
                    .matches_ambient
                    .cmp(&seeds[a].matches_ambient)
                    .then_with(|| seeds[b].from_study.cmp(&seeds[a].from_study))
                    .then_with(|| seeds[a].depth.cmp(&seeds[b].depth))
                    .then_with(|| seeds[a].recipe.len().cmp(&seeds[b].recipe.len()))
                    .then_with(|| seeds[a].recipe.cmp(&seeds[b].recipe))
            });
            unary_tested_up_to = seeds.len();

            let hits_before_round = hits.len();
            let mut newly_added_seeds = 0usize;

            // Pass 1 (parallel): Lean unary operators over new seeds.
            if run_unary && !new_indices.is_empty() && !remaining.is_empty() && !overall_deadline.is_expired() {
                let u_ms = if round_budget_ms == 0 {
                    0
                } else if run_binary {
                    (round_budget_ms * 40) / 100
                } else {
                    round_budget_ms
                };
                let unary_deadline = if u_ms > 0 {
                    Deadline::from_ms(u_ms)
                } else {
                    overall_deadline
                };

                let rem_keys: HashSet<u64> = remaining.keys().copied().collect();
                let stop_flag = AtomicBool::new(false);
                let eval_counter = AtomicUsize::new(0);

                let keep_extra_unary = expand_unary_seeds && round_idx == 0;
                // Process unary ops in order; parallelize across seeds per op!
                let mut collected: Vec<ParallelHit> = Vec::new();
                for op_id in &unary_ops {
                    if unary_deadline.is_expired() || overall_deadline.is_expired() {
                        timed_out = true;
                        break;
                    }
                    let op_hits: Vec<ParallelHit> = new_indices
                        .par_chunks(128)
                        .flat_map_iter(|chunk| {
                            let mut local = Vec::new();
                            if stop_flag.load(Ordering::Relaxed)
                                || unary_deadline.is_expired()
                                || overall_deadline.is_expired()
                            {
                                stop_flag.store(true, Ordering::Relaxed);
                                return local;
                            }
                            let mut local_evals = 0usize;
                            for &si in chunk {
                                let s = &seeds[si];
                                let ev = eval_operator_bits(
                                    kb,
                                    op_id,
                                    &[(&s.pos, &s.neg, s.conds)],
                                    &active_axioms,
                                );
                                local_evals += 1;
                                if !ev.consistent {
                                    continue;
                                }
                                if !check_ambient(&ev.verified_pos, &amb_kb_ids) {
                                    continue;
                                }
                                if let Some(pat) = extract_complete_pattern(
                                    &ev.verified_pos,
                                    &ev.verified_neg,
                                    &prop_kb_ids,
                                ) {
                                    let is_target = rem_keys.contains(&pat);
                                    if is_target || (keep_extra_unary && s.depth == 0) {
                                        local.push(ParallelHit {
                                            pat,
                                            recipe: format!("{op_id}({})", s.recipe),
                                            depth: s.depth + 1,
                                            pos: ev.verified_pos,
                                            neg: ev.verified_neg,
                                            conds: ev.conds,
                                            is_target,
                                        });
                                    }
                                }
                            }
                            eval_counter.fetch_add(local_evals, Ordering::Relaxed);
                            local
                        })
                        .collect();
                    collected.extend(op_hits);
                    if stop_flag.load(Ordering::Relaxed) {
                        timed_out = true;
                        break;
                    }
                }
                evaluated += eval_counter.load(Ordering::Relaxed);
                collected.sort_by(|a, b| {
                    b.is_target
                        .cmp(&a.is_target)
                        .then_with(|| a.depth.cmp(&b.depth))
                        .then_with(|| a.recipe.len().cmp(&b.recipe.len()))
                        .then_with(|| a.recipe.cmp(&b.recipe))
                });
                let mut extra_unary_added = 0usize;
                for h in collected {
                    if h.is_target {
                        if let Some(ridx) = remaining.remove(&h.pat) {
                            hits.push(HitInfo {
                                pattern: bits_to_pattern_str(h.pat, n_props),
                                row_index: ridx,
                                recipe: h.recipe.clone(),
                                depth: h.depth,
                                source: "unary",
                            });
                            let key = (h.pos.clone(), h.neg.clone(), h.conds);
                            if !seen_states.contains_key(&key) {
                                let idx = seeds.len();
                                seen_states.insert(key, idx);
                                seeds.push(SeedEntry {
                                    recipe: h.recipe,
                                    depth: h.depth,
                                    pos: h.pos,
                                    neg: h.neg,
                                    conds: h.conds,
                                    matches_ambient: true,
                                    from_study: true,
                                });
                                newly_added_seeds += 1;
                            }
                        }
                    } else if keep_extra_unary && extra_unary_added < 1500 {
                        let key = (h.pos.clone(), h.neg.clone(), h.conds);
                        if !seen_states.contains_key(&key) {
                            let idx = seeds.len();
                            seen_states.insert(key, idx);
                            seeds.push(SeedEntry {
                                recipe: h.recipe,
                                depth: h.depth,
                                pos: h.pos,
                                neg: h.neg,
                                conds: h.conds,
                                matches_ambient: true,
                                from_study: false,
                            });
                            extra_unary_added += 1;
                        }
                    }
                }
            }

            // Pass 2 (parallel): Binary operators over prioritized ambient/study seeds.
            if run_binary && !remaining.is_empty() && !overall_deadline.is_expired() {
                let b_ms = if round_budget_ms == 0 {
                    0
                } else {
                    (round_budget_ms * 60) / 100
                };
                let binary_deadline = if b_ms > 0 {
                    Deadline::from_ms(b_ms)
                } else {
                    overall_deadline
                };

                let mut bin_pool: Vec<usize> = (0..seeds.len())
                    .filter(|&i| seeds[i].matches_ambient)
                    .collect();
                if bin_pool.len() < 10 {
                    bin_pool = (0..seeds.len()).collect();
                }
                bin_pool.sort_by(|&a, &b| {
                    // On round > 0, put freshly discovered seeds first so they pair immediately!
                    let a_new = a >= binary_tested_up_to;
                    let b_new = b >= binary_tested_up_to;
                    b_new
                        .cmp(&a_new)
                        .then_with(|| seeds[b].from_study.cmp(&seeds[a].from_study))
                        .then_with(|| seeds[a].depth.cmp(&seeds[b].depth))
                        .then_with(|| seeds[a].recipe.len().cmp(&seeds[b].recipe.len()))
                        .then_with(|| seeds[a].recipe.cmp(&seeds[b].recipe))
                });
                let old_bin_cutoff = binary_tested_up_to;
                binary_tested_up_to = seeds.len();

                let rem_keys: HashSet<u64> = remaining.keys().copied().collect();
                let n_pool = bin_pool.len();
                let cut_short = AtomicBool::new(false);
                let eval_counter = AtomicUsize::new(0);
                let mut collected: Vec<ParallelHit> = Vec::new();

                // Process outer shell indices in batches of 32 so deadline checks stay tight (~10ms).
                let shell_batch = 32usize;
                let mut shell_start = 0usize;
                while shell_start < n_pool
                    && !binary_deadline.is_expired()
                    && !overall_deadline.is_expired()
                {
                    let shell_end = (shell_start + shell_batch).min(n_pool);
                    // Build pair list for this shell batch (skip already-tested old×old on round > 0).
                    let mut pairs_batch: Vec<(usize, usize)> = Vec::new();
                    for i_pos in shell_start..shell_end {
                        let ia = bin_pool[i_pos];
                        for j_pos in 0..=i_pos {
                            let ib = bin_pool[j_pos];
                            if round_idx > 0 && ia < old_bin_cutoff && ib < old_bin_cutoff {
                                continue;
                            }
                            pairs_batch.push((ia, ib));
                        }
                    }
                    shell_start = shell_end;
                    if pairs_batch.is_empty() {
                        continue;
                    }

                    let batch_hits: Vec<ParallelHit> = pairs_batch
                        .par_chunks(64)
                        .flat_map_iter(|chunk| {
                            let mut local = Vec::new();
                            if binary_deadline.is_expired() || overall_deadline.is_expired() {
                                cut_short.store(true, Ordering::Relaxed);
                                return local;
                            }
                            let mut local_evals = 0usize;
                            for &(ia, ib) in chunk {
                                for op_id in &binary_ops {
                                    let sym = is_symmetric_op(op_id);
                                    let orientations: &[(usize, usize)] = if sym || ia == ib {
                                        &[(ia, ib)]
                                    } else {
                                        &[(ia, ib), (ib, ia)]
                                    };
                                    for &(xa, xb) in orientations {
                                        let a = &seeds[xa];
                                        let b = &seeds[xb];
                                        let ev = eval_operator_bits(
                                            kb,
                                            op_id,
                                            &[
                                                (&a.pos, &a.neg, a.conds),
                                                (&b.pos, &b.neg, b.conds),
                                            ],
                                            &active_axioms,
                                        );
                                        local_evals += 1;
                                        if !ev.consistent {
                                            continue;
                                        }
                                        if !check_ambient(&ev.verified_pos, &amb_kb_ids) {
                                            continue;
                                        }
                                        if let Some(pat) = extract_complete_pattern(
                                            &ev.verified_pos,
                                            &ev.verified_neg,
                                            &prop_kb_ids,
                                        ) {
                                            if rem_keys.contains(&pat) {
                                                local.push(ParallelHit {
                                                    pat,
                                                    recipe: format!(
                                                        "{op_id}({}, {})",
                                                        a.recipe, b.recipe
                                                    ),
                                                    depth: a.depth.max(b.depth) + 1,
                                                    pos: ev.verified_pos,
                                                    neg: ev.verified_neg,
                                                    conds: ev.conds,
                                                    is_target: true,
                                                });
                                            }
                                        }
                                    }
                                }
                            }
                            eval_counter.fetch_add(local_evals, Ordering::Relaxed);
                            local
                        })
                        .collect();
                    collected.extend(batch_hits);
                }
                if shell_start < n_pool || cut_short.load(Ordering::Relaxed) {
                    timed_out = true;
                }
                evaluated += eval_counter.load(Ordering::Relaxed);
                collected.sort_by(|a, b| {
                    a.depth
                        .cmp(&b.depth)
                        .then_with(|| a.recipe.len().cmp(&b.recipe.len()))
                        .then_with(|| a.recipe.cmp(&b.recipe))
                });
                for h in collected {
                    if let Some(ridx) = remaining.remove(&h.pat) {
                        hits.push(HitInfo {
                            pattern: bits_to_pattern_str(h.pat, n_props),
                            row_index: ridx,
                            recipe: h.recipe.clone(),
                            depth: h.depth,
                            source: "binary",
                        });
                        let key = (h.pos.clone(), h.neg.clone(), h.conds);
                        if !seen_states.contains_key(&key) {
                            let idx = seeds.len();
                            seen_states.insert(key, idx);
                            seeds.push(SeedEntry {
                                recipe: h.recipe,
                                depth: h.depth,
                                pos: h.pos,
                                neg: h.neg,
                                conds: h.conds,
                                matches_ambient: true,
                                from_study: true,
                            });
                            newly_added_seeds += 1;
                        }
                    }
                }
            }

            if hits.len() == hits_before_round && newly_added_seeds == 0 {
                // No new hits or seeds to expand in another round.
                break;
            }
        }

        // Pass 3: Goal-directed backward construction search on up to `backward_limit` remaining targets.
        if backward_limit > 0 && !remaining.is_empty() && !overall_deadline.is_expired() {
            let todo: Vec<(u64, usize)> = target_order
                .iter()
                .copied()
                .filter(|(pat, _)| remaining.contains_key(pat))
                .take(backward_limit)
                .collect();
            let todo_len = todo.len().max(1);
            for (k, (pat, ridx)) in todo.into_iter().enumerate() {
                if overall_deadline.is_expired() {
                    timed_out = true;
                    break;
                }
                let elapsed_so_far = t0.elapsed().as_millis() as u64;
                let per_row_ms = if timeout_ms == 0 {
                    500
                } else {
                    let rem_ms = timeout_ms.saturating_sub(elapsed_so_far);
                    if rem_ms < 20 {
                        timed_out = true;
                        break;
                    }
                    (rem_ms / (todo_len - k) as u64).clamp(25, 400)
                };
                let mut req_pos = vec![0u64; kb.prop_words];
                let mut req_neg = vec![0u64; kb.prop_words];
                for &aid in &amb_kb_ids {
                    set_bit(&mut req_pos, aid);
                }
                for (i, &pid) in prop_kb_ids.iter().enumerate() {
                    if (pat >> i) & 1 == 1 {
                        set_bit(&mut req_pos, pid);
                    } else {
                        set_bit(&mut req_neg, pid);
                    }
                }
                let budget = SearchBudget {
                    max_construction_depth: max_depth,
                    max_construction_nodes: 256,
                    max_candidates_per_var: 80,
                    max_prover_nodes: 500,
                    timeout_ms: per_row_ms,
                    max_witnesses: Some(1),
                    include_partial: false,
                };
                let row_deadline = Deadline::from_ms(per_row_ms);
                if let Ok(found_exprs) = backward_search_constructions(
                    kb,
                    &req_pos,
                    &req_neg,
                    &active_axioms,
                    budget,
                    row_deadline,
                ) {
                    for expr in found_exprs {
                        let rec_str = expr.to_string();
                        if let Ok(parsed) = parse_recipe_str(&rec_str) {
                            if let Ok(ev) = eval_recipe_bits(kb, &parsed, &active_axioms) {
                                evaluated += 1;
                                if ev.consistent && check_ambient(&ev.verified_pos, &amb_kb_ids) {
                                    if extract_complete_pattern(
                                        &ev.verified_pos,
                                        &ev.verified_neg,
                                        &prop_kb_ids,
                                    ) == Some(pat)
                                    {
                                        remaining.remove(&pat);
                                        hits.push(HitInfo {
                                            pattern: bits_to_pattern_str(pat, n_props),
                                            row_index: ridx,
                                            recipe: rec_str,
                                            depth: parsed.depth(),
                                            source: "backward",
                                        });
                                        break;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }

        let elapsed_ms = t0.elapsed().as_millis() as u64;
        (
            hits,
            evaluated,
            total_seeds_initial,
            timed_out,
            remaining.len(),
            elapsed_ms,
        )
    });

    let (hits, evaluated, total_seeds, timed_out, remaining_targets, elapsed_ms) = result;
    let d = PyDict::new(py);
    d.set_item("study", &table.id)?;
    d.set_item("initial_targets", target_mask.count())?;
    d.set_item("remaining_targets", remaining_targets)?;
    d.set_item("seeds", total_seeds)?;
    d.set_item("evaluated", evaluated)?;
    d.set_item("elapsed_ms", elapsed_ms)?;
    d.set_item("timed_out", timed_out)?;
    let hits_list = PyList::empty(py);
    for h in hits {
        let hd = PyDict::new(py);
        hd.set_item("pattern", h.pattern)?;
        hd.set_item("row_index", h.row_index)?;
        hd.set_item("recipe", h.recipe)?;
        hd.set_item("depth", h.depth)?;
        hd.set_item("source", h.source)?;
        hits_list.append(hd)?;
    }
    d.set_item("hits", hits_list)?;
    Ok(d)
}

/// Scan selected unresolved rows for 0-contradiction partial matches, aggregating missing Lean
/// facts by how many unresolved rows proving them would close. Strictly bounded by `timeout_ms`.
/// `max_rows = 0` scans all selected rows up to `timeout_ms`.
#[pyfunction]
#[pyo3(signature = (qe, rowset, *, max_unknown=2, max_rows=0, per_row_limit=5, include_constructions=false, timeout_ms=5000))]
pub fn near_misses_study<'py>(
    py: Python<'py>,
    qe: &PyEngine,
    rowset: &PyRowSet,
    max_unknown: usize,
    max_rows: usize,
    per_row_limit: usize,
    include_constructions: bool,
    timeout_ms: u64,
) -> PyResult<Bound<'py, PyDict>> {
    let table = &rowset.table;
    let target_mask = &rowset.mask;

    struct RowNear {
        pattern: String,
        recipe: String,
        is_construction: bool,
        unknown: Vec<String>,
        minimal_missing: Vec<String>,
        requires: Vec<String>,
    }

    let result = py
        .detach(|| -> Result<_, String> {
            let t0 = Instant::now();
            let deadline = Deadline::from_ms(timeout_ms);
            let limit = if max_rows == 0 {
                target_mask.count()
            } else {
                max_rows
            };
            let target_rows: Vec<usize> = target_mask.iter_ones().take(limit).collect();

            // Build pattern -> status lookup for instant `flip_status` classification on 1-fact obligations.
            let mut pat_status: HashMap<String, &'static str> =
                HashMap::with_capacity(table.num_rows);
            for r in 0..table.num_rows {
                pat_status.insert(table.row_pattern(r), table.row_statuses[r].as_str());
            }

            let scanned_atomic = AtomicUsize::new(0);
            let timed_out_atomic = AtomicBool::new(false);

            let chunk_results: Result<Vec<Vec<RowNear>>, String> = target_rows
                .par_chunks(16)
                .map(|chunk| -> Result<Vec<RowNear>, String> {
                    let mut local = Vec::new();
                    for &r in chunk {
                        if deadline.is_expired() {
                            timed_out_atomic.store(true, Ordering::Relaxed);
                            break;
                        }
                        scanned_atomic.fetch_add(1, Ordering::Relaxed);
                        let pat = table.row_pattern(r);
                        let mut targets: Vec<String> =
                            Vec::with_capacity(table.ambient.len() + table.num_props());
                        for a in &table.ambient {
                            targets.push(a.clone());
                        }
                        for p in 0..table.num_props() {
                            if table.row_prop(r, p) {
                                targets.push(table.properties[p].clone());
                            } else {
                                targets.push(format!("~{}", table.properties[p]));
                            }
                        }
                        let rep = qe.inner.partial_matches_within(
                            &targets,
                            &[],
                            0,
                            Some(max_unknown),
                            per_row_limit,
                            include_constructions,
                            deadline,
                        )?;
                        if include_constructions && deadline.is_expired() {
                            // Some constructions may not have been tried.
                            timed_out_atomic.store(true, Ordering::Relaxed);
                        }
                        for m in rep.matches {
                            if m.contradicted_count > 0 || m.unknown_count > max_unknown {
                                continue;
                            }
                            let mut min_miss = m.minimal_missing_facts.clone();
                            if min_miss.is_empty() {
                                min_miss = m.unknown.clone();
                            }
                            min_miss.sort();
                            let mut reqs = m.requires.clone();
                            reqs.sort();
                            local.push(RowNear {
                                pattern: pat.clone(),
                                recipe: m.recipe,
                                is_construction: m.is_construction,
                                unknown: m.unknown,
                                minimal_missing: min_miss,
                                requires: reqs,
                            });
                        }
                    }
                    Ok(local)
                })
                .collect();

            let mut row_matches: Vec<RowNear> = Vec::new();
            for part in chunk_results? {
                row_matches.extend(part);
            }
            let scanned = scanned_atomic.load(Ordering::Relaxed);
            let timed_out = timed_out_atomic.load(Ordering::Relaxed);

            let mut by_obligation: BTreeMap<(String, Vec<String>, Vec<String>), Vec<String>> =
                BTreeMap::new();
            // One bit gives the opposite row only when the missing fact is the row's only unknown:
            // other unknowns may follow from it, and nothing fixes them if it fails.
            let mut several_unknown: HashSet<(String, Vec<String>, Vec<String>)> = HashSet::new();
            for rm in &row_matches {
                if rm.unknown.len() > 1 {
                    several_unknown.insert((
                        rm.recipe.clone(),
                        rm.minimal_missing.clone(),
                        rm.requires.clone(),
                    ));
                }
                by_obligation
                    .entry((
                        rm.recipe.clone(),
                        rm.minimal_missing.clone(),
                        rm.requires.clone(),
                    ))
                    .or_default()
                    .push(rm.pattern.clone());
            }

            let compute_flip_status = |miss: &[String], pats: &[String]| -> Option<&'static str> {
                if miss.len() != 1 || pats.is_empty() {
                    return None;
                }
                let raw = miss[0].as_str();
                let pname = raw.strip_prefix('~').unwrap_or(raw);
                let &pidx = table.prop_index.get(pname)?;
                let mut bytes = pats[0].as_bytes().to_vec();
                if pidx >= bytes.len() {
                    return None;
                }
                bytes[pidx] = if bytes[pidx] == b'1' { b'0' } else { b'1' };
                let flipped = String::from_utf8(bytes).ok()?;
                Some(pat_status.get(&flipped).copied().unwrap_or("refuted"))
            };

            let mut aggregated: Vec<(
                String,
                Vec<String>,
                Vec<String>,
                Vec<String>,
                Option<&'static str>,
            )> = by_obligation
                .into_iter()
                .map(|((rec, miss, reqs), mut pats)| {
                    pats.sort();
                    pats.dedup();
                    let key = (rec, miss, reqs);
                    let fs = if several_unknown.contains(&key) {
                        None
                    } else {
                        compute_flip_status(&key.1, &pats)
                    };
                    let (rec, miss, reqs) = key;
                    (rec, miss, reqs, pats, fs)
                })
                .collect();

            let flip_priority = |fs: Option<&'static str>| -> u8 {
                match fs {
                    Some("unresolved") => 0,
                    Some("cond_refuted_only") | Some("cond_witness_only") => 1,
                    Some("refuted") => 2,
                    None => 2,
                    Some("independent") | Some("zfc_witness") => 3,
                    _ => 2,
                }
            };
            aggregated.sort_by(|a, b| {
                b.3.len()
                    .cmp(&a.3.len())
                    .then_with(|| a.1.len().cmp(&b.1.len()))
                    .then_with(|| flip_priority(a.4).cmp(&flip_priority(b.4)))
                    .then_with(|| a.2.len().cmp(&b.2.len()))
                    .then_with(|| a.0.cmp(&b.0))
            });

            let elapsed_ms = t0.elapsed().as_millis() as u64;
            Ok((scanned, timed_out, elapsed_ms, aggregated, row_matches))
        })
        .map_err(PyValueError::new_err)?;

    let (scanned, timed_out, elapsed_ms, aggregated, row_matches) = result;
    let d = PyDict::new(py);
    d.set_item("study", &table.id)?;
    d.set_item("total_targets", target_mask.count())?;
    d.set_item("scanned", scanned)?;
    d.set_item("timed_out", timed_out)?;
    d.set_item("elapsed_ms", elapsed_ms)?;

    let agg_list = PyList::empty(py);
    for (rec, miss, reqs, pats, flip_st) in aggregated {
        let ad = PyDict::new(py);
        ad.set_item("recipe", rec)?;
        ad.set_item("missing_facts", miss)?;
        ad.set_item("requires", reqs)?;
        ad.set_item("unlock_count", pats.len())?;
        ad.set_item("flip_status", flip_st)?;
        ad.set_item("patterns", pats)?;
        agg_list.append(ad)?;
    }
    d.set_item("obligations", agg_list)?;

    let rm_list = PyList::empty(py);
    for rm in row_matches {
        let rd = PyDict::new(py);
        rd.set_item("pattern", rm.pattern)?;
        rd.set_item("recipe", rm.recipe)?;
        rd.set_item("is_construction", rm.is_construction)?;
        rd.set_item("unknown", rm.unknown)?;
        rd.set_item("minimal_missing", rm.minimal_missing)?;
        rd.set_item("requires", rm.requires)?;
        rm_list.append(rd)?;
    }
    d.set_item("row_matches", rm_list)?;
    Ok(d)
}

/// Evaluate a candidate recipe string against a study and diff it against the nearest row in
/// `target_rowset`.
#[pyfunction]
#[pyo3(signature = (qe, study, target_rowset, recipe, *, axioms=vec![]))]
pub fn eval_recipe_for_study<'py>(
    py: Python<'py>,
    qe: &PyEngine,
    study: &PyStudy,
    target_rowset: &PyRowSet,
    recipe: &str,
    axioms: Vec<String>,
) -> PyResult<Bound<'py, PyDict>> {
    let parsed = parse_recipe_str(recipe).map_err(PyValueError::new_err)?;
    let kb = &qe.inner.index;
    let ax_set: HashSet<String> = axioms.into_iter().collect();
    let ev = eval_recipe_bits(kb, &parsed, &ax_set).map_err(PyValueError::new_err)?;

    let table = &study.table;
    let mut amb_failed = Vec::new();
    let mut amb_unknown = Vec::new();
    for a in &table.ambient {
        if let Some(&aid) = kb.prop_idx.get(a) {
            let t = has_bit(&ev.verified_pos, aid);
            let f = has_bit(&ev.verified_neg, aid);
            if f {
                amb_failed.push(a.clone());
            } else if !t {
                amb_unknown.push(a.clone());
            }
        } else {
            amb_unknown.push(a.clone());
        }
    }

    let mut true_props = Vec::new();
    let mut false_props = Vec::new();
    let mut unknown_props = Vec::new();
    let mut pat_chars = Vec::with_capacity(table.num_props());
    for p in &table.properties {
        if let Some(&pid) = kb.prop_idx.get(p) {
            let t = has_bit(&ev.verified_pos, pid);
            let f = has_bit(&ev.verified_neg, pid);
            if t && !f {
                true_props.push(p.clone());
                pat_chars.push('1');
            } else if f && !t {
                false_props.push(p.clone());
                pat_chars.push('0');
            } else {
                unknown_props.push(p.clone());
                pat_chars.push('?');
            }
        } else {
            unknown_props.push(p.clone());
            pat_chars.push('?');
        }
    }

    let complete = amb_failed.is_empty() && amb_unknown.is_empty() && unknown_props.is_empty();
    let pat_str: String = pat_chars.iter().collect();
    let mut study_status = if !ev.consistent {
        "contradictory".to_string()
    } else if !amb_failed.is_empty() {
        "fails_ambient".to_string()
    } else if !complete {
        "incomplete".to_string()
    } else {
        "outside_candidates".to_string()
    };
    let mut matched_row_idx: Option<usize> = None;
    let mut hits_selection = false;
    if complete && ev.consistent {
        for r in 0..table.num_rows {
            if table.row_pattern(r) == pat_str {
                matched_row_idx = Some(r);
                study_status = table.row_statuses[r].as_str().to_string();
                hits_selection = target_rowset.mask.get(r);
                break;
            }
        }
    }

    let mut best_dist = usize::MAX;
    let mut best_row: Option<usize> = None;
    let mut best_flips: Vec<(String, String)> = Vec::new();
    if !hits_selection && ev.consistent {
        for r in target_rowset.mask.iter_ones() {
            let mut dist = 0usize;
            for (i, ch) in pat_chars.iter().enumerate() {
                let want = table.row_prop(r, i);
                match ch {
                    '1' if !want => dist += 1,
                    '0' if want => dist += 1,
                    '?' => dist += 1,
                    _ => {}
                }
            }
            if dist < best_dist {
                best_dist = dist;
                best_row = Some(r);
                if dist == 1 {
                    break;
                }
            }
        }
        if let Some(br) = best_row {
            for (i, ch) in pat_chars.iter().enumerate() {
                let want = table.row_prop(br, i);
                let pname = &table.properties[i];
                match ch {
                    '1' if !want => best_flips.push((pname.clone(), "T->F".into())),
                    '0' if want => best_flips.push((pname.clone(), "F->T".into())),
                    '?' => {
                        best_flips.push((pname.clone(), if want { "?->T" } else { "?->F" }.into()))
                    }
                    _ => {}
                }
            }
        }
    }

    let d = PyDict::new(py);
    d.set_item("study", &table.id)?;
    d.set_item("recipe", recipe)?;
    d.set_item("consistent", ev.consistent)?;
    d.set_item("complete", complete)?;
    d.set_item("pattern", pat_str)?;
    d.set_item("study_status", study_status)?;
    d.set_item("row_index", matched_row_idx)?;
    d.set_item("hits_selection", hits_selection)?;
    d.set_item("ambient_failed", amb_failed)?;
    d.set_item("ambient_unknown", amb_unknown)?;
    d.set_item("true_props", true_props)?;
    d.set_item("false_props", false_props)?;
    d.set_item("unknown_props", unknown_props)?;
    d.set_item(
        "nearest_target_dist",
        if best_row.is_some() {
            Some(best_dist)
        } else {
            None
        },
    )?;
    d.set_item(
        "nearest_target_pattern",
        best_row.map(|r| table.row_pattern(r)),
    )?;
    d.set_item("nearest_target_flips", best_flips)?;
    Ok(d)
}

pub fn register(m: &Bound<'_, PyModule>) -> PyResult<()> {
    m.add_function(wrap_pyfunction!(discover_study_witnesses, m)?)?;
    m.add_function(wrap_pyfunction!(near_misses_study, m)?)?;
    m.add_function(wrap_pyfunction!(eval_recipe_for_study, m)?)?;
    Ok(())
}
