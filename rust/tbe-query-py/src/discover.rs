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

use tbe_query_core::env::close_axioms;
use tbe_query_core::kb::KbIndex;
use tbe_query_core::research::{
    backward_search_constructions, eval_operator_bits, eval_recipe_bits,
    propagate_single_space_bits, space_bits_under_axioms, Recipe,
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

/// Whether `recipe`, under the axiom literals `lits` (closed here) and with the `missing` facts
/// added, is known to have every one of the `wanted` facts, with nothing contradictory.
fn facts_complete_row(
    kb: &KbIndex,
    recipe: &Recipe,
    lits: &[String],
    missing: &[(usize, bool)],
    wanted: &[(usize, bool)],
) -> bool {
    let Ok(axioms) = close_axioms(kb, lits) else {
        return false;
    };
    let Ok(ev) = eval_recipe_bits(kb, recipe, &axioms) else {
        return false;
    };
    if !ev.consistent {
        return false;
    }
    let (mut pos, mut neg, mut conds) = (ev.verified_pos, ev.verified_neg, ev.conds);
    for &(pid, want) in missing {
        set_bit(if want { &mut pos } else { &mut neg }, pid);
    }
    propagate_single_space_bits(kb, &mut pos, &mut neg, &mut conds, &axioms)
        && wanted.iter().all(|&(pid, want)| has_bit(if want { &pos } else { &neg }, pid))
}

/// The axiom literals that a near-miss uses: a subset of `order` that still works and from which
/// no literal can be left out. Literals are tried for removal in the order given.
fn needed_axioms(
    kb: &KbIndex,
    order: &[String],
    recipe: &str,
    missing: &[(usize, bool)],
    wanted: &[(usize, bool)],
) -> Result<Vec<String>, String> {
    let parsed = parse_recipe_str(recipe)?;
    if facts_complete_row(kb, &parsed, &[], missing, wanted) {
        return Ok(Vec::new());
    }
    let mut lits = order.to_vec();
    if !facts_complete_row(kb, &parsed, &lits, missing, wanted) {
        return Err(format!("`{recipe}` does not give its row again under the active axioms"));
    }
    let mut i = 0;
    while i < lits.len() {
        let x = lits.remove(i);
        if !facts_complete_row(kb, &parsed, &lits, missing, wanted) {
            lits.insert(i, x);
            i += 1;
        }
    }
    lits.sort();
    Ok(lits)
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
                let known_study_count = |si: usize| -> u32 {
                    let s = &seeds[si];
                    prop_kb_ids
                        .iter()
                        .filter(|&&pid| has_bit(&s.pos, pid) || has_bit(&s.neg, pid))
                        .count() as u32
                };
                let study_sig = |si: usize| -> (u64, u64, u64) {
                    let s = &seeds[si];
                    let mut pm = 0u64;
                    let mut nm = 0u64;
                    for (pi, &pid) in prop_kb_ids.iter().enumerate() {
                        if pi >= 64 {
                            break;
                        }
                        if has_bit(&s.pos, pid) {
                            pm |= 1u64 << pi;
                        }
                        if has_bit(&s.neg, pid) {
                            nm |= 1u64 << pi;
                        }
                    }
                    (pm, nm, s.conds)
                };
                bin_pool.sort_by(|&a, &b| {
                    // On round > 0, put freshly discovered seeds first so they pair immediately!
                    let a_new = a >= binary_tested_up_to;
                    let b_new = b >= binary_tested_up_to;
                    b_new
                        .cmp(&a_new)
                        .then_with(|| seeds[b].from_study.cmp(&seeds[a].from_study))
                        .then_with(|| known_study_count(b).cmp(&known_study_count(a)))
                        .then_with(|| seeds[a].depth.cmp(&seeds[b].depth))
                        .then_with(|| seeds[a].recipe.len().cmp(&seeds[b].recipe.len()))
                        .then_with(|| seeds[a].recipe.cmp(&seeds[b].recipe))
                });
                // Diversity-first ordering: place one representative per distinct
                // (study_pos, study_neg, conds) ahead of duplicates so binary pairs
                // cover distinct topological profiles before timing out.
                {
                    let mut seen_sig: HashSet<(u64, u64, u64)> =
                        HashSet::with_capacity(bin_pool.len());
                    let mut primary = Vec::with_capacity(bin_pool.len());
                    let mut secondary = Vec::new();
                    for si in bin_pool {
                        if seen_sig.insert(study_sig(si)) {
                            primary.push(si);
                        } else {
                            secondary.push(si);
                        }
                    }
                    primary.extend(secondary);
                    bin_pool = primary;
                }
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
/// facts by how many unresolved rows proving them would close, for each recipe and (`transfer_gaps`)
/// for each operator. A match is not refuted by what is known; its missing facts may be false, and
/// a transfer gap is a list of open cases, not a law. `requires` names axioms that the match uses,
/// none of which can be left out. Strictly bounded by `timeout_ms`. `max_rows = 0` scans all selected rows up to `timeout_ms`.
#[allow(clippy::too_many_arguments)]
#[pyfunction]
#[pyo3(signature = (qe, rowset, *, max_unknown=2, max_rows=0, per_row_limit=5, include_constructions=false, include_binary=false, binary_seed_limit=200, binary_operators=None, axioms=None, timeout_ms=5000))]
pub fn near_misses_study<'py>(
    py: Python<'py>,
    qe: &PyEngine,
    rowset: &PyRowSet,
    max_unknown: usize,
    max_rows: usize,
    per_row_limit: usize,
    include_constructions: bool,
    include_binary: bool,
    binary_seed_limit: usize,
    binary_operators: Option<Vec<String>>,
    axioms: Option<Vec<String>>,
    timeout_ms: u64,
) -> PyResult<Bound<'py, PyDict>> {
    let table = &rowset.table;
    let target_mask = &rowset.mask;

    #[derive(Clone)]
    struct RowNear {
        row: usize,
        listed: bool,
        pattern: String,
        row_bits: u64,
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
            let n_props = table.num_props();
            let kb = &qe.inner.index;

            // Build bitmask -> status lookup for instant `flip_status` classification.
            let mut pat_status: HashMap<u64, &'static str> = HashMap::with_capacity(table.num_rows);
            for r in 0..table.num_rows {
                if n_props <= 64 {
                    pat_status.insert(row_bits_u64(table, r), table.row_statuses[r].as_str());
                }
            }

            let row_limit = if per_row_limit == 0 {
                usize::MAX
            } else {
                per_row_limit
            };
            let active_axioms: HashSet<String> = close_axioms(kb, axioms.as_deref().unwrap_or(&[]))?;
            let mut row_matches: Vec<RowNear> = Vec::new();
            let (scanned, mut timed_out, binary_seeds_used, binary_seed_pool, binary_evaluated) = if n_props <= 64 {
                // Fast pre-bitpacked path: evaluate each eligible named space (and, when
                // `include_constructions` is set, each Lean unary image of deduplicated spaces)
                // ONCE, discarding anything that fails ambient or has > max_unknown unknowns
                // before touching any target row.
                let prop_kb_ids: Vec<usize> = table
                    .properties
                    .iter()
                    .map(|p| {
                        kb.prop_idx
                            .get(p)
                            .copied()
                            .ok_or_else(|| format!("unknown study property `{p}`"))
                    })
                    .collect::<Result<Vec<_>, _>>()?;
                let amb_kb_ids: Vec<usize> = table
                    .ambient
                    .iter()
                    .map(|p| {
                        kb.prop_idx
                            .get(p)
                            .copied()
                            .ok_or_else(|| format!("unknown ambient property `{p}`"))
                    })
                    .collect::<Result<Vec<_>, _>>()?;
                struct PackedSpace {
                    id: String,
                    is_construction: bool,
                    requires: Vec<String>,
                    /// Whether matches are listed, and not only counted in the transfer gaps.
                    listed: bool,
                    pos: Vec<u64>,
                    neg: Vec<u64>,
                    conds: u64,
                    pos_mask: u64,
                    neg_mask: u64,
                    amb_unk: Vec<(usize, String)>,
                    prop_unk: Vec<(usize, usize, String)>, // (study_idx, kb_pid, prop_name)
                }

                let pack_profile = |id: String,
                                    is_construction: bool,
                                    requires: Vec<String>,
                                    pos: Vec<u64>,
                                    neg: Vec<u64>,
                                    conds: u64|
                 -> Option<PackedSpace> {
                    let mut amb_unk = Vec::new();
                    for (ai, &aid) in amb_kb_ids.iter().enumerate() {
                        if has_bit(&neg, aid) {
                            return None; // contradicts ambient
                        }
                        if !has_bit(&pos, aid) {
                            amb_unk.push((aid, table.ambient[ai].clone()));
                        }
                    }
                    let mut pos_mask = 0u64;
                    let mut neg_mask = 0u64;
                    let mut prop_unk = Vec::new();
                    for (pi, &pid) in prop_kb_ids.iter().enumerate() {
                        let is_t = has_bit(&pos, pid);
                        let is_f = has_bit(&neg, pid);
                        if is_t && !is_f {
                            pos_mask |= 1u64 << pi;
                        } else if is_f && !is_t {
                            neg_mask |= 1u64 << pi;
                        } else if !is_t && !is_f {
                            prop_unk.push((pi, pid, table.properties[pi].clone()));
                        } else {
                            return None; // contradictory space
                        }
                    }
                    let total_unk = amb_unk.len() + prop_unk.len();
                    if total_unk == 0 || total_unk > max_unknown {
                        return None;
                    }
                    Some(PackedSpace {
                        id,
                        is_construction,
                        requires,
                        listed: true,
                        pos,
                        neg,
                        conds,
                        pos_mask,
                        neg_mask,
                        amb_unk,
                        prop_unk,
                    })
                };

                let mut base_evals: Vec<(String, Vec<String>, Vec<u64>, Vec<u64>, u64)> = (0..kb
                    .kb
                    .spaces
                    .len())
                    .into_par_iter()
                    .filter_map(|si| {
                        let sp = &kb.kb.spaces[si];
                        if !sp.requires.iter().all(|r| active_axioms.contains(r)) {
                            return None;
                        }
                        let mut reqs = sp.requires.clone();
                        reqs.sort();
                        reqs.dedup();
                        let (pos, neg, conds) = space_bits_under_axioms(kb, si, &active_axioms);
                        Some((sp.id.clone(), reqs, pos, neg, conds))
                    })
                    .collect();
                // (of spaces with the same known facts, the first below stands for the others in
                // constructions: prefer one whose facts here need no axiom)
                let given = |id: &str, pos: &[u64], neg: &[u64]| -> bool {
                    kb.space_idx.get(id).is_some_and(|&si| {
                        prop_kb_ids.iter().chain(&amb_kb_ids).all(|&pid| {
                            has_bit(&kb.space_pos_bits[si], pid) == has_bit(pos, pid)
                                && has_bit(&kb.space_neg_bits[si], pid) == has_bit(neg, pid)
                        })
                    })
                };
                base_evals.sort_by_cached_key(|(id, reqs, pos, neg, _)| {
                    (reqs.len(), !given(id, pos, neg), id.len(), id.clone())
                });

                let mut packed_spaces: Vec<PackedSpace> = base_evals
                    .par_iter()
                    .filter_map(|(id, reqs, pos, neg, conds)| {
                        pack_profile(
                            id.clone(),
                            false,
                            reqs.clone(),
                            pos.clone(),
                            neg.clone(),
                            *conds,
                        )
                    })
                    .collect();

                let timed_out_atomic = AtomicBool::new(
                    (include_constructions || include_binary) && deadline.is_expired(),
                );
                let mut uniq_base: Vec<(&str, &[String], &Vec<u64>, &Vec<u64>, u64)> = Vec::new();
                if (include_constructions || include_binary) && !deadline.is_expired() {
                    // (spaces that exist under different axioms are kept apart)
                    let mut seen_base: HashSet<(&[String], &[u64], &[u64], u64)> = HashSet::new();
                    for (id, reqs, pos, neg, conds) in &base_evals {
                        if seen_base.insert((reqs, pos, neg, *conds)) {
                            uniq_base.push((id.as_str(), reqs.as_slice(), pos, neg, *conds));
                        }
                    }
                }
                if include_constructions && !deadline.is_expired() {
                    let unary_ops: Vec<&str> = kb
                        .kb
                        .operators
                        .iter()
                        .filter(|op| !op.stub && op.arity == 1 && op.lean.is_some())
                        .map(|op| op.id.as_str())
                        .collect();
                    let unary_packed: Vec<PackedSpace> = uniq_base
                        .par_iter()
                        .flat_map_iter(|&(sid, reqs, pos, neg, conds)| {
                            let mut out = Vec::new();
                            for &op_id in &unary_ops {
                                if deadline.is_expired() {
                                    timed_out_atomic.store(true, Ordering::Relaxed);
                                    break;
                                }
                                let ev = eval_operator_bits(
                                    kb,
                                    op_id,
                                    &[(pos.as_slice(), neg.as_slice(), conds)],
                                    &active_axioms,
                                );
                                if !ev.consistent {
                                    continue;
                                }
                                let rec = format!("{op_id}({sid})");
                                if let Some(ps) = pack_profile(
                                    rec,
                                    true,
                                    reqs.to_vec(),
                                    ev.verified_pos,
                                    ev.verified_neg,
                                    ev.conds,
                                ) {
                                    out.push(ps);
                                }
                            }
                            out
                        })
                        .collect();
                    packed_spaces.extend(unary_packed);
                }

                let mut binary_seeds_used = 0usize;
                let mut binary_seed_pool = 0usize;
                let binary_eval_counter = AtomicUsize::new(0);
                if include_binary && deadline.is_expired() {
                    timed_out_atomic.store(true, Ordering::Relaxed);
                } else if include_binary {
                    let available_bin_ops: HashSet<&str> = kb
                        .kb
                        .operators
                        .iter()
                        .filter(|op| !op.stub && op.arity == 2 && op.lean.is_some())
                        .map(|op| op.id.as_str())
                        .collect();
                    let bin_ops: Vec<String> = match binary_operators.as_ref() {
                        Some(req) if !req.is_empty() => {
                            for op_id in req {
                                if op_id != "all" && !available_bin_ops.contains(op_id.as_str()) {
                                    return Err(format!(
                                        "unknown or non-Lean binary operator `{op_id}`"
                                    ));
                                }
                            }
                            if req.iter().any(|s| s == "all") {
                                let mut all_ops: Vec<String> =
                                    available_bin_ops.iter().map(|s| (*s).to_string()).collect();
                                let priority = ["product", "sum", "wedge"];
                                all_ops.sort_by(|a, b| {
                                    let pa = priority
                                        .iter()
                                        .position(|x| x == a)
                                        .unwrap_or(priority.len());
                                    let pb = priority
                                        .iter()
                                        .position(|x| x == b)
                                        .unwrap_or(priority.len());
                                    pa.cmp(&pb).then_with(|| a.cmp(b))
                                });
                                all_ops
                            } else {
                                req.clone()
                            }
                        }
                        _ => ["product", "sum"]
                            .into_iter()
                            .filter(|op_id| available_bin_ops.contains(*op_id))
                            .map(str::to_string)
                            .collect(),
                    };

                    // Rank deduplicated base spaces by study relevance and pick a diverse shortlist.
                    let has_active_axioms = !active_axioms.is_empty();
                    struct BinSeedMeta {
                        idx: usize,
                        cond_boost: bool,
                        amb_ok: bool,
                        amb_compat: bool,
                        known_study: u32,
                        sig: (u64, u64, u64, u64, u64),
                        id_len: usize,
                    }
                    let mut metas: Vec<BinSeedMeta> = uniq_base
                        .iter()
                        .enumerate()
                        .map(|(idx, &(sid, reqs, pos, neg, conds))| {
                            let mut amb_ok = true;
                            let mut amb_compat = true;
                            let mut amb_pm = 0u64;
                            let mut amb_nm = 0u64;
                            for (ai, &aid) in amb_kb_ids.iter().enumerate() {
                                let t = has_bit(pos, aid);
                                let f = has_bit(neg, aid);
                                if !t {
                                    amb_ok = false;
                                }
                                if f {
                                    amb_compat = false;
                                }
                                if ai < 64 {
                                    if t {
                                        amb_pm |= 1u64 << ai;
                                    }
                                    if f {
                                        amb_nm |= 1u64 << ai;
                                    }
                                }
                            }
                            let mut sp_pm = 0u64;
                            let mut sp_nm = 0u64;
                            let mut known_study = 0u32;
                            for (pi, &pid) in prop_kb_ids.iter().enumerate() {
                                let t = has_bit(pos, pid);
                                let f = has_bit(neg, pid);
                                if t || f {
                                    known_study += 1;
                                }
                                if t {
                                    sp_pm |= 1u64 << pi;
                                }
                                if f {
                                    sp_nm |= 1u64 << pi;
                                }
                            }
                            BinSeedMeta {
                                idx,
                                cond_boost: has_active_axioms && !reqs.is_empty(),
                                amb_ok,
                                amb_compat,
                                known_study,
                                sig: (sp_pm, sp_nm, amb_pm, amb_nm, conds),
                                id_len: sid.len(),
                            }
                        })
                        .collect();
                    metas.sort_by(|a, b| {
                        b.amb_ok
                            .cmp(&a.amb_ok)
                            .then_with(|| b.amb_compat.cmp(&a.amb_compat))
                            .then_with(|| b.cond_boost.cmp(&a.cond_boost))
                            .then_with(|| b.known_study.cmp(&a.known_study))
                            .then_with(|| a.id_len.cmp(&b.id_len))
                            .then_with(|| uniq_base[a.idx].0.cmp(uniq_base[b.idx].0))
                    });

                    let cap = if binary_seed_limit == 0 {
                        metas.len()
                    } else {
                        binary_seed_limit.min(metas.len())
                    };
                    let mut seen_sig: HashSet<(u64, u64, u64, u64, u64)> =
                        HashSet::with_capacity(cap);
                    let mut shortlist: Vec<usize> = Vec::with_capacity(cap);
                    let mut overflow: Vec<usize> = Vec::new();
                    for m in &metas {
                        if shortlist.len() >= cap {
                            break;
                        }
                        if seen_sig.insert(m.sig) {
                            shortlist.push(m.idx);
                        } else {
                            overflow.push(m.idx);
                        }
                    }
                    for idx in overflow {
                        if shortlist.len() >= cap {
                            break;
                        }
                        shortlist.push(idx);
                    }
                    binary_seeds_used = shortlist.len();
                    binary_seed_pool = metas.len();

                    // Leave a quarter of the remaining time for the rows, so that a long list of
                    // pairs cannot hide the matches among the candidates already evaluated.
                    let binary_deadline = if timeout_ms == 0 {
                        Deadline::from_ms(0)
                    } else {
                        let left = timeout_ms.saturating_sub(t0.elapsed().as_millis() as u64);
                        Deadline::from_ms((left - left / 4).max(1))
                    };

                    // List one recipe for each exact KB state, and only if no named space or unary
                    // construction has that state. Those are always kept. Candidates that exist
                    // under different axioms are kept apart. The transfer gaps are reported for
                    // each operator, so they count one recipe of each operator for a state.
                    type State = (Vec<String>, Vec<u64>, Vec<u64>, u64);
                    let state = |ps: &PackedSpace| -> State {
                        (ps.requires.clone(), ps.pos.clone(), ps.neg.clone(), ps.conds)
                    };
                    let mut seen_packed: HashSet<State> = packed_spaces.iter().map(state).collect();
                    let mut seen_by_op: HashSet<(String, State)> = HashSet::new();
                    let mut binary_packed: Vec<PackedSpace> = Vec::new();

                    // Evaluate binary pairs in shell batches of 16 so deadline checks remain tight.
                    // Both orders are needed even for `product` and `sum`: a transfer law may be
                    // recorded for one order only, and a recipe must evaluate as it is written.
                    let n_short = shortlist.len();
                    for op_id in &bin_ops {
                        if binary_deadline.is_expired() {
                            timed_out_atomic.store(true, Ordering::Relaxed);
                            break;
                        }
                        let mut shell_start = 0usize;
                        let shell_batch = 16usize;
                        while shell_start < n_short {
                            if binary_deadline.is_expired() {
                                timed_out_atomic.store(true, Ordering::Relaxed);
                                break;
                            }
                            let shell_end = (shell_start + shell_batch).min(n_short);
                            let mut pairs: Vec<(usize, usize)> = Vec::new();
                            for i_pos in shell_start..shell_end {
                                let ia = shortlist[i_pos];
                                for &ib in &shortlist[..i_pos] {
                                    pairs.push((ia, ib));
                                    pairs.push((ib, ia));
                                }
                                pairs.push((ia, ia));
                            }
                            let batch_packed: Vec<PackedSpace> = pairs
                                .par_chunks(64)
                                .flat_map_iter(|chunk| {
                                    let mut out = Vec::new();
                                    if binary_deadline.is_expired() {
                                        timed_out_atomic.store(true, Ordering::Relaxed);
                                        return out;
                                    }
                                    let mut local_evals = 0usize;
                                    for &(ia, ib) in chunk {
                                        if binary_deadline.is_expired() {
                                            timed_out_atomic.store(true, Ordering::Relaxed);
                                            break;
                                        }
                                        let (aid, areqs, apos, aneg, aconds) = uniq_base[ia];
                                        let (bid, breqs, bpos, bneg, bconds) = uniq_base[ib];
                                        let ev = eval_operator_bits(
                                            kb,
                                            op_id.as_str(),
                                            &[
                                                (apos.as_slice(), aneg.as_slice(), aconds),
                                                (bpos.as_slice(), bneg.as_slice(), bconds),
                                            ],
                                            &active_axioms,
                                        );
                                        local_evals += 1;
                                        if !ev.consistent {
                                            continue;
                                        }
                                        let mut merged_reqs: Vec<String> =
                                            Vec::with_capacity(areqs.len() + breqs.len());
                                        merged_reqs.extend_from_slice(areqs);
                                        merged_reqs.extend_from_slice(breqs);
                                        merged_reqs.sort();
                                        merged_reqs.dedup();
                                        let rec = format!("{op_id}({aid}, {bid})");
                                        if let Some(ps) = pack_profile(
                                            rec,
                                            true,
                                            merged_reqs,
                                            ev.verified_pos,
                                            ev.verified_neg,
                                            ev.conds,
                                        ) {
                                            out.push(ps);
                                        }
                                    }
                                    binary_eval_counter.fetch_add(local_evals, Ordering::Relaxed);
                                    out
                                })
                                .collect();
                            binary_packed.extend(batch_packed);
                            shell_start = shell_end;
                        }
                    }
                    binary_packed.sort_by(|a, b| {
                        a.id.len().cmp(&b.id.len()).then_with(|| a.id.cmp(&b.id))
                    });
                    binary_packed.retain_mut(|ps| {
                        let st = state(ps);
                        let op = ps.id.split('(').next().unwrap_or_default().to_string();
                        ps.listed = seen_packed.insert(st.clone());
                        seen_by_op.insert((op, st))
                    });
                    packed_spaces.extend(binary_packed);
                }

                let binary_evaluated = binary_eval_counter.load(Ordering::Relaxed);

                let target_packed: Vec<(usize, u64)> = target_rows
                    .iter()
                    .map(|&r| (r, row_bits_u64(table, r)))
                    .collect();

                let scan_cut = AtomicBool::new(false);
                let per_space_hits: Vec<Vec<RowNear>> = packed_spaces
                    .par_iter()
                    .map(|sp| {
                        let mut local = Vec::new();
                        for &(ridx, rb) in &target_packed {
                            if deadline.is_expired() {
                                scan_cut.store(true, Ordering::Relaxed);
                                break;
                            }
                            if (sp.pos_mask & !rb) != 0 || (sp.neg_mask & rb) != 0 {
                                continue;
                            }
                            let mut unk: Vec<(usize, bool, String)> =
                                Vec::with_capacity(sp.amb_unk.len() + sp.prop_unk.len());
                            for (aid, aname) in &sp.amb_unk {
                                unk.push((*aid, true, aname.clone()));
                            }
                            for (si, pid, pname) in &sp.prop_unk {
                                let want = (rb >> *si) & 1 == 1;
                                let lbl = if want {
                                    pname.clone()
                                } else {
                                    format!("~{pname}")
                                };
                                unk.push((*pid, want, lbl));
                            }
                            let mut tp = sp.pos.clone();
                            let mut tn = sp.neg.clone();
                            let mut tc = sp.conds;
                            for &(pid, want, _) in &unk {
                                if want {
                                    set_bit(&mut tp, pid);
                                } else {
                                    set_bit(&mut tn, pid);
                                }
                            }
                            if !propagate_single_space_bits(
                                kb,
                                &mut tp,
                                &mut tn,
                                &mut tc,
                                &active_axioms,
                            ) {
                                continue;
                            }
                            // Greedy reduction to minimal missing facts under active Horn closure.
                            let mut kept = unk.clone();
                            let mut i = 0;
                            while i < kept.len() {
                                let mut rp = sp.pos.clone();
                                let mut rn = sp.neg.clone();
                                let mut rc = sp.conds;
                                for (j, &(pid, want, _)) in kept.iter().enumerate() {
                                    if j == i {
                                        continue;
                                    }
                                    if want {
                                        set_bit(&mut rp, pid);
                                    } else {
                                        set_bit(&mut rn, pid);
                                    }
                                }
                                let _ = propagate_single_space_bits(
                                    kb,
                                    &mut rp,
                                    &mut rn,
                                    &mut rc,
                                    &active_axioms,
                                );
                                let (pid, want, _) = &kept[i];
                                let implied = if *want {
                                    has_bit(&rp, *pid)
                                } else {
                                    has_bit(&rn, *pid)
                                };
                                if implied {
                                    kept.remove(i);
                                } else {
                                    i += 1;
                                }
                            }
                            let mut min_miss: Vec<String> =
                                kept.into_iter().map(|(_, _, s)| s).collect();
                            min_miss.sort();
                            let raw_unk: Vec<String> =
                                unk.into_iter().map(|(_, _, s)| s).collect();
                            local.push(RowNear {
                                row: ridx,
                                listed: sp.listed,
                                pattern: bits_to_pattern_str(rb, n_props),
                                row_bits: rb,
                                recipe: sp.id.clone(),
                                is_construction: sp.is_construction,
                                unknown: raw_unk,
                                minimal_missing: min_miss,
                                requires: sp.requires.clone(),
                            });
                        }
                        local
                    })
                    .collect();

                // The limit may stop the pairs while every row is still compared with the candidates.
                let cut = scan_cut.load(Ordering::Relaxed);
                let to = cut || timed_out_atomic.load(Ordering::Relaxed);
                let sc = if cut { 0 } else { target_rows.len() };
                for part in per_space_hits {
                    row_matches.extend(part);
                }
                (sc, to, binary_seeds_used, binary_seed_pool, binary_evaluated)
            } else {
                let active_axioms_vec: Vec<String> = axioms.unwrap_or_default();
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
                            let rb = if n_props <= 64 {
                                row_bits_u64(table, r)
                            } else {
                                0
                            };
                            let mut targets: Vec<String> =
                                Vec::with_capacity(table.ambient.len() + n_props);
                            for a in &table.ambient {
                                targets.push(a.clone());
                            }
                            for p in 0..n_props {
                                if table.row_prop(r, p) {
                                    targets.push(table.properties[p].clone());
                                } else {
                                    targets.push(format!("~{}", table.properties[p]));
                                }
                            }
                            let rep = qe.inner.partial_matches_within(
                                &targets,
                                &active_axioms_vec,
                                0,
                                Some(max_unknown),
                                usize::MAX,
                                include_constructions,
                                deadline,
                            )?;
                            if include_constructions && deadline.is_expired() {
                                timed_out_atomic.store(true, Ordering::Relaxed);
                            }
                            for m in rep.matches {
                                if m.contradicted_count > 0
                                    || m.unknown_count == 0
                                    || m.unknown_count > max_unknown
                                    || !m.consistent_with_unknowns
                                {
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
                                    row: r,
                                    listed: true,
                                    pattern: pat.clone(),
                                    row_bits: rb,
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

                for part in chunk_results? {
                    row_matches.extend(part);
                }
                (
                    scanned_atomic.load(Ordering::Relaxed),
                    timed_out_atomic.load(Ordering::Relaxed),
                    0usize,
                    0usize,
                    0usize,
                )
            };

            // Keep the best matches of each row, in the order `find_partial_matches` ranks them.
            // Transfer gaps count rows, so they use every construction that matches.
            row_matches.sort_by(|a, b| {
                a.pattern
                    .cmp(&b.pattern)
                    .then_with(|| a.unknown.len().cmp(&b.unknown.len()))
                    .then_with(|| a.is_construction.cmp(&b.is_construction))
                    .then_with(|| a.recipe.len().cmp(&b.recipe.len()))
                    .then_with(|| a.recipe.cmp(&b.recipe))
            });
            let mut built: Vec<RowNear> =
                row_matches.iter().filter(|m| m.is_construction).cloned().collect();
            row_matches.retain(|m| m.listed);
            let mut previous: Option<usize> = None;
            let mut kept = 0usize;
            row_matches.retain(|m| {
                if previous != Some(m.row) {
                    previous = Some(m.row);
                    kept = 0;
                }
                kept += 1;
                kept <= row_limit
            });

            // Name the axioms that each match uses. A match is left out if the limit comes first.
            if !active_axioms.is_empty() {
                // the literals that imply most of the others are given up first
                let mut order: Vec<(usize, String)> = active_axioms
                    .iter()
                    .map(|x| Ok((close_axioms(kb, std::slice::from_ref(x))?.len(), x.clone())))
                    .collect::<Result<_, String>>()?;
                order.sort_by(|a, b| b.0.cmp(&a.0).then_with(|| a.1.cmp(&b.1)));
                let order: Vec<String> = order.into_iter().map(|(_, x)| x).collect();
                let id_of = |label: &str| -> Result<(usize, bool), String> {
                    let name = label.strip_prefix('~').unwrap_or(label);
                    let &pid = kb
                        .prop_idx
                        .get(name)
                        .ok_or_else(|| format!("unknown property `{name}`"))?;
                    Ok((pid, name.len() == label.len()))
                };
                let name_axioms = |ms: &mut Vec<RowNear>| -> Result<bool, String> {
                    let named: Vec<Option<RowNear>> = std::mem::take(ms)
                        .into_par_iter()
                        .map(|mut m| {
                            if deadline.is_expired() {
                                return Ok(None);
                            }
                            let missing = m
                                .minimal_missing
                                .iter()
                                .map(|x| id_of(x))
                                .collect::<Result<Vec<_>, _>>()?;
                            let mut wanted = table
                                .ambient
                                .iter()
                                .map(|x| id_of(x))
                                .collect::<Result<Vec<_>, _>>()?;
                            for (p, name) in table.properties.iter().enumerate() {
                                wanted.push((id_of(name)?.0, table.row_prop(m.row, p)));
                            }
                            m.requires = needed_axioms(kb, &order, &m.recipe, &missing, &wanted)?;
                            Ok(Some(m))
                        })
                        .collect::<Result<_, String>>()?;
                    let all = named.iter().all(Option::is_some);
                    ms.extend(named.into_iter().flatten());
                    Ok(all)
                };
                let rows_named = name_axioms(&mut row_matches)?;
                let built_named = name_axioms(&mut built)?;
                timed_out |= !rows_named || !built_named;
            }

            // Aggregate by (recipe, minimal_missing, requires), tracking min raw_unknown_count
            // and exact bit patterns so `flip_status` is ONLY reported when raw_unknown_count == 1.
            type Obligations = BTreeMap<(String, Vec<String>, Vec<String>), (usize, Vec<(String, u64)>)>;
            let by_obligation = |matches: &[RowNear]| -> Obligations {
                let mut by_obligation = Obligations::new();
                for rm in matches {
                    let entry = by_obligation
                        .entry((
                            rm.recipe.clone(),
                            rm.minimal_missing.clone(),
                            rm.requires.clone(),
                        ))
                        .or_insert_with(|| (usize::MAX, Vec::new()));
                    entry.0 = entry.0.min(rm.unknown.len());
                    entry.1.push((rm.pattern.clone(), rm.row_bits));
                }
                by_obligation
            };

            let compute_flip_status = |miss: &[String],
                                       raw_unk_count: usize,
                                       pats: &[(String, u64)]|
             -> Option<&'static str> {
                if raw_unk_count != 1 || miss.len() != 1 || pats.is_empty() || n_props > 64 {
                    return None;
                }
                let raw = miss[0].as_str();
                let pname = raw.strip_prefix('~').unwrap_or(raw);
                let &pidx = table.prop_index.get(pname)?;
                let flipped_bits = pats[0].1 ^ (1u64 << pidx);
                Some(pat_status.get(&flipped_bits).copied().unwrap_or("refuted"))
            };

            type Obligation =
                (String, Vec<String>, Vec<String>, Vec<String>, Option<&'static str>, usize);
            let aggregate = |matches: &[RowNear]| -> Vec<Obligation> {
                by_obligation(matches)
                    .into_iter()
                    .map(|((rec, miss, reqs), (raw_unk_cnt, mut pat_pairs))| {
                        pat_pairs.sort_by(|a, b| a.0.cmp(&b.0));
                        pat_pairs.dedup_by(|a, b| a.0 == b.0);
                        let fs = compute_flip_status(&miss, raw_unk_cnt, &pat_pairs);
                        let pats = pat_pairs.into_iter().map(|(p, _)| p).collect();
                        (rec, miss, reqs, pats, fs, raw_unk_cnt)
                    })
                    .collect()
            };
            let mut aggregated = aggregate(&row_matches);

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
                    .then_with(|| a.5.cmp(&b.5))
                    .then_with(|| flip_priority(a.4).cmp(&flip_priority(b.4)))
                    .then_with(|| a.2.len().cmp(&b.2.len()))
                    .then_with(|| a.0.cmp(&b.0))
            });

            // Group the constructions by (operator, minimal_missing, requires): which facts, unknown
            // for the recipes of an operator, would give the most rows.
            struct TransferGap {
                patterns: HashSet<String>,
                recipes: HashSet<String>,
                dual_open: HashSet<String>,
            }
            let mut by_transfer: BTreeMap<(String, Vec<String>, Vec<String>), TransferGap> =
                BTreeMap::new();
            for (rec, miss, reqs, pats, flip_st, _raw_unk) in aggregate(&built) {
                let Some((op_name, _)) = rec.split_once('(') else {
                    continue;
                };
                let gap = by_transfer
                    .entry((op_name.to_string(), miss, reqs))
                    .or_insert_with(|| TransferGap {
                        patterns: HashSet::new(),
                        recipes: HashSet::new(),
                        dual_open: HashSet::new(),
                    });
                gap.patterns.extend(pats);
                if matches!(
                    flip_st,
                    Some("unresolved") | Some("cond_refuted_only") | Some("cond_witness_only")
                ) {
                    gap.dual_open.insert(rec.clone());
                }
                gap.recipes.insert(rec);
            }
            let mut transfer_gaps: Vec<_> = by_transfer
                .into_iter()
                .map(|((op, miss, reqs), gap)| {
                    let mut pats: Vec<String> = gap.patterns.into_iter().collect();
                    pats.sort();
                    let mut recs: Vec<String> = gap.recipes.into_iter().collect();
                    recs.sort_by(|a, b| a.len().cmp(&b.len()).then_with(|| a.cmp(b)));
                    let recipe_count = recs.len();
                    recs.truncate(5);
                    (op, miss, reqs, pats, recipe_count, gap.dual_open.len(), recs)
                })
                .collect();
            transfer_gaps.sort_by(|a, b| {
                b.3.len()
                    .cmp(&a.3.len())
                    .then_with(|| a.1.len().cmp(&b.1.len()))
                    .then_with(|| b.5.cmp(&a.5))
                    .then_with(|| b.4.cmp(&a.4))
                    .then_with(|| a.2.len().cmp(&b.2.len()))
                    .then_with(|| (&a.0, &a.1, &a.2).cmp(&(&b.0, &b.1, &b.2)))
            });

            let elapsed_ms = t0.elapsed().as_millis() as u64;
            Ok((
                scanned,
                timed_out,
                elapsed_ms,
                binary_seeds_used,
                binary_seed_pool,
                binary_evaluated,
                aggregated,
                transfer_gaps,
                row_matches,
            ))
        })
        .map_err(PyValueError::new_err)?;

    let (
        scanned,
        timed_out,
        elapsed_ms,
        binary_seeds_used,
        binary_seed_pool,
        binary_evaluated,
        aggregated,
        transfer_gaps,
        row_matches,
    ) = result;
    let d = PyDict::new(py);
    d.set_item("study", &table.id)?;
    d.set_item("total_targets", target_mask.count())?;
    d.set_item("scanned", scanned)?;
    d.set_item("timed_out", timed_out)?;
    d.set_item("elapsed_ms", elapsed_ms)?;
    d.set_item("binary_seeds", binary_seeds_used)?;
    d.set_item("binary_seed_pool", binary_seed_pool)?;
    d.set_item("binary_evaluated", binary_evaluated)?;

    let agg_list = PyList::empty(py);
    for (rec, miss, reqs, pats, flip_st, raw_unk_cnt) in aggregated {
        let ad = PyDict::new(py);
        ad.set_item("recipe", rec)?;
        ad.set_item("missing_facts", miss)?;
        ad.set_item("requires", reqs)?;
        ad.set_item("unlock_count", pats.len())?;
        ad.set_item("flip_status", flip_st)?;
        ad.set_item("raw_unknown_count", raw_unk_cnt)?;
        ad.set_item("patterns", pats)?;
        agg_list.append(ad)?;
    }
    d.set_item("obligations", agg_list)?;

    let tg_list = PyList::empty(py);
    for (op, miss, reqs, pats, rec_cnt, dual_cnt, samples) in transfer_gaps {
        let td = PyDict::new(py);
        td.set_item("operator", op)?;
        td.set_item("missing_facts", miss)?;
        td.set_item("requires", reqs)?;
        td.set_item("unlock_count", pats.len())?;
        td.set_item("recipe_count", rec_cnt)?;
        td.set_item("dual_open_count", dual_cnt)?;
        td.set_item("sample_recipes", samples)?;
        td.set_item("patterns", pats)?;
        tg_list.append(td)?;
    }
    d.set_item("transfer_gaps", tg_list)?;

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

    // For incomplete recipes with 1..=4 unknowns (and no ambient failure), enumerate all 2^k
    // candidate completions and their study status (~10 us) so callers never need ad-hoc scripts.
    let mut completions: Vec<(Vec<(String, bool)>, String, &'static str)> = Vec::new();
    if !complete
        && ev.consistent
        && amb_failed.is_empty()
        && amb_unknown.is_empty()
        && !unknown_props.is_empty()
        && unknown_props.len() <= 4
        && table.num_props() <= 64
    {
        let mut pat_status: HashMap<u64, &'static str> = HashMap::with_capacity(table.num_rows);
        for r in 0..table.num_rows {
            pat_status.insert(row_bits_u64(table, r), table.row_statuses[r].as_str());
        }
        let mut base_bits = 0u64;
        let mut unk_indices: Vec<usize> = Vec::with_capacity(unknown_props.len());
        for (i, ch) in pat_chars.iter().enumerate() {
            match ch {
                '1' => base_bits |= 1u64 << i,
                '?' => unk_indices.push(i),
                _ => {}
            }
        }
        let k = unk_indices.len();
        for mask in 0..(1usize << k) {
            let mut bits = base_bits;
            let mut assign = Vec::with_capacity(k);
            for (j, &pidx) in unk_indices.iter().enumerate() {
                let val = (mask >> j) & 1 == 1;
                if val {
                    bits |= 1u64 << pidx;
                }
                assign.push((table.properties[pidx].clone(), val));
            }
            let st_str = pat_status.get(&bits).copied().unwrap_or("refuted");
            completions.push((assign, bits_to_pattern_str(bits, table.num_props()), st_str));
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
    let comp_list = PyList::empty(py);
    for (assign, pat_s, st_s) in completions {
        let cd = PyDict::new(py);
        cd.set_item("assignment", assign)?;
        cd.set_item("pattern", pat_s)?;
        cd.set_item("status", st_s)?;
        comp_list.append(cd)?;
    }
    d.set_item("completions", comp_list)?;
    Ok(d)
}

pub fn register(m: &Bound<'_, PyModule>) -> PyResult<()> {
    m.add_function(wrap_pyfunction!(discover_study_witnesses, m)?)?;
    m.add_function(wrap_pyfunction!(near_misses_study, m)?)?;
    m.add_function(wrap_pyfunction!(eval_recipe_for_study, m)?)?;
    Ok(())
}
