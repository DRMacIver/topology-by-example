//! Rank shadow-theory rules and spaces by collateral impact on the reserve and DAG.

use crate::bitset::lit_code;
use crate::dag::ReachabilityDag;
use crate::ops::OperatorBank;
use crate::pool::{solver_from_clauses, BuiltPool};
use crate::screen::ScreenedReserve;
use crate::shadow::{validate_overlay, ShadowOverlay};
use rayon::prelude::*;
use serde::{Deserialize, Serialize};
use tbe_query_core::kb::{KbIndex, KnowledgeBase};
use tbe_query_core::sat::{Lit, SolveResult};

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct ShadowEntryImpact {
    /// `"rule"` or `"space"`
    pub kind: String,
    pub id: String,
    pub group: String,
    pub name: String,
    pub status: String,
    pub valid_new: bool,
    pub already_covered: bool,
    pub direct_reserve_kills: usize,
    pub operator_reserve_kills: usize,
    pub total_reserve_kills: usize,
    pub sccs_killed: usize,
    pub antichain_kills: usize,
    pub note: String,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct ShadowImpactReport {
    pub kb_fingerprint: String,
    pub reserve_size: usize,
    pub entries: Vec<ShadowEntryImpact>,
}

/// Evaluate every individual rule and space in `overlay` against `pool`, `reserve`, and optional `dag`.
/// Ranks theorems (`rule`) ahead of `space`s, descending by total reserve/antichain impact.
pub fn compute_shadow_impact(
    kb: &KnowledgeBase,
    pool: &BuiltPool,
    reserve: &ScreenedReserve,
    dag: Option<&ReachabilityDag>,
    overlay: &ShadowOverlay,
    include_extra: bool,
    fixed_base_spaces: &[String],
) -> ShadowImpactReport {
    let kb_index = KbIndex::build(kb.clone());
    let validation = validate_overlay(&kb_index, &pool.profiles, overlay, include_extra);
    let op_bank = OperatorBank::build(&kb_index, pool, fixed_base_spaces);
    let n_props = pool.prop_ids.len();
    let n_lits = 2 * n_props;

    let mut freqs = vec![0usize; n_lits];
    for t in &reserve.triples {
        for &l in &t.lits {
            freqs[l as usize] += 1;
        }
    }
    let triples_raw: Vec<Vec<u16>> = reserve.triples.iter().map(|t| t.lits.clone()).collect();
    let tidx = OperatorBank::index_tuples(n_lits, &triples_raw, &freqs);
    let named_profiles: Vec<usize> = pool
        .profiles
        .iter()
        .enumerate()
        .filter_map(|(i, p)| p.is_named.then_some(i))
        .collect();
    let ac_set: rustc_hash::FxHashSet<u32> = dag
        .map(|d| d.full_sink_cert.antichain.iter().copied().collect())
        .unwrap_or_default();

    let count_graph = |killed: &[bool]| -> (usize, usize) {
        let Some(d) = dag else {
            return (0, 0);
        };
        let mut sccs = rustc_hash::FxHashSet::default();
        let mut ac = rustc_hash::FxHashSet::default();
        for (i, &k) in killed.iter().enumerate() {
            if k && !d.excluded[i] {
                let c = d.comp_of[i];
                sccs.insert(c);
                if ac_set.contains(&c) {
                    ac.insert(c);
                }
            }
        }
        (sccs.len(), ac.len())
    };

    // Rule impacts.
    let rule_impacts: Vec<ShadowEntryImpact> = overlay
        .rules
        .par_iter()
        .zip(validation.rules.par_iter())
        .map(|(r, rv)| {
            if !rv.unknown_properties.is_empty() {
                return ShadowEntryImpact {
                    kind: "rule".into(),
                    id: r.id.clone(),
                    group: r.group.clone(),
                    name: r.name.clone(),
                    status: r.status.clone(),
                    valid_new: false,
                    already_covered: false,
                    direct_reserve_kills: 0,
                    operator_reserve_kills: 0,
                    total_reserve_kills: 0,
                    sccs_killed: 0,
                    antichain_kills: 0,
                    note: format!("unknown properties: {:?}", rv.unknown_properties),
                };
            }
            if rv.already_implied {
                return ShadowEntryImpact {
                    kind: "rule".into(),
                    id: r.id.clone(),
                    group: r.group.clone(),
                    name: r.name.clone(),
                    status: r.status.clone(),
                    valid_new: false,
                    already_covered: true,
                    direct_reserve_kills: 0,
                    operator_reserve_kills: 0,
                    total_reserve_kills: 0,
                    sccs_killed: 0,
                    antichain_kills: 0,
                    note: "already implied by verified ZFC theory".into(),
                };
            }
            if !rv.consistent_with_verified {
                return ShadowEntryImpact {
                    kind: "rule".into(),
                    id: r.id.clone(),
                    group: r.group.clone(),
                    name: r.name.clone(),
                    status: r.status.clone(),
                    valid_new: false,
                    already_covered: false,
                    direct_reserve_kills: 0,
                    operator_reserve_kills: 0,
                    total_reserve_kills: 0,
                    sccs_killed: 0,
                    antichain_kills: 0,
                    note: format!(
                        "CONTRADICTED by verified profile(s): {:?}",
                        &rv.contradicting_profiles[..rv.contradicting_profiles.len().min(5)]
                    ),
                };
            }

            let mut sat = solver_from_clauses(n_props, &pool.zfc_clauses);
            let mut clause: Vec<Lit> = r
                .hypotheses
                .iter()
                .map(|(p, pos)| Lit::from_signed(kb_index.prop_idx[p], !*pos))
                .collect();
            clause.push(Lit::from_signed(
                kb_index.prop_idx[&r.conclusion.0],
                r.conclusion.1,
            ));
            sat.add_clause(clause);

            let mut killed = vec![false; reserve.triples.len()];
            let mut direct = 0usize;
            for (i, t) in reserve.triples.iter().enumerate() {
                let assump: Vec<Lit> = t.lits.iter().map(|&l| Lit(l as u32)).collect();
                if matches!(sat.solve(&assump), SolveResult::Unsat(_)) {
                    killed[i] = true;
                    direct += 1;
                }
            }
            let (sccs, ac) = count_graph(&killed);
            ShadowEntryImpact {
                kind: "rule".into(),
                id: r.id.clone(),
                group: r.group.clone(),
                name: r.name.clone(),
                status: r.status.clone(),
                valid_new: true,
                already_covered: false,
                direct_reserve_kills: direct,
                operator_reserve_kills: 0,
                total_reserve_kills: direct,
                sccs_killed: sccs,
                antichain_kills: ac,
                note: r.rationale.clone(),
            }
        })
        .collect();

    // Space impacts.
    let space_impacts: Vec<ShadowEntryImpact> = overlay
        .spaces
        .par_iter()
        .zip(validation.spaces.par_iter())
        .map(|(sp, sv)| {
            if !sv.unknown_properties.is_empty() {
                return ShadowEntryImpact {
                    kind: "space".into(),
                    id: sp.id.clone(),
                    group: "space".into(),
                    name: sp.name.clone(),
                    status: sp.status.clone(),
                    valid_new: false,
                    already_covered: false,
                    direct_reserve_kills: 0,
                    operator_reserve_kills: 0,
                    total_reserve_kills: 0,
                    sccs_killed: 0,
                    antichain_kills: 0,
                    note: format!("unknown properties: {:?}", sv.unknown_properties),
                };
            }
            if !sv.consistent_with_verified_zfc {
                return ShadowEntryImpact {
                    kind: "space".into(),
                    id: sp.id.clone(),
                    group: "space".into(),
                    name: sp.name.clone(),
                    status: sp.status.clone(),
                    valid_new: false,
                    already_covered: false,
                    direct_reserve_kills: 0,
                    operator_reserve_kills: 0,
                    total_reserve_kills: 0,
                    sccs_killed: 0,
                    antichain_kills: 0,
                    note: format!(
                        "INCONSISTENT with verified ZFC: {:?}",
                        sv.verified_unsat_core
                    ),
                };
            }
            if let Some(ref w) = sv.already_witnessed_by {
                return ShadowEntryImpact {
                    kind: "space".into(),
                    id: sp.id.clone(),
                    group: "space".into(),
                    name: sp.name.clone(),
                    status: sp.status.clone(),
                    valid_new: false,
                    already_covered: true,
                    direct_reserve_kills: 0,
                    operator_reserve_kills: 0,
                    total_reserve_kills: 0,
                    sccs_killed: 0,
                    antichain_kills: 0,
                    note: format!("already witnessed by {w}"),
                };
            }

            let mut seed = Vec::new();
            let iter = sp.facts.iter().chain(if include_extra {
                sp.extra.iter()
            } else {
                [].iter()
            });
            for (p, pos) in iter {
                seed.push(lit_code(kb_index.prop_idx[p], *pos));
            }
            let mut sat = solver_from_clauses(n_props, &pool.zfc_clauses);
            let Some(bits) = crate::pool::exact_closure(&mut sat, n_props, &seed) else {
                return ShadowEntryImpact {
                    kind: "space".into(),
                    id: sp.id.clone(),
                    group: "space".into(),
                    name: sp.name.clone(),
                    status: sp.status.clone(),
                    valid_new: false,
                    already_covered: false,
                    direct_reserve_kills: 0,
                    operator_reserve_kills: 0,
                    total_reserve_kills: 0,
                    sccs_killed: 0,
                    antichain_kills: 0,
                    note: "inconsistent closure".into(),
                };
            };
            let cond_bits = crate::pool::close_cond_bits(
                &bits,
                0,
                &pool.cond_triggers,
                pool.nontrivial_cond_idx,
                pool.nonempty_cond_idx,
            );
            let mut killed = vec![false; reserve.triples.len()];
            let mut hits = Vec::new();
            tidx.lookup(&bits, &mut hits);
            let mut direct = 0usize;
            for &h in &hits {
                if !killed[h as usize] {
                    killed[h as usize] = true;
                    direct += 1;
                }
            }
            let mut op_kills = 0usize;
            for op in &op_bank.ops {
                if op.arity == 1 {
                    if let Some((out, _)) = op_bank.forward_unit(op, &bits, cond_bits, None, 0) {
                        hits.clear();
                        tidx.lookup(&out, &mut hits);
                        for &h in &hits {
                            if !killed[h as usize] {
                                killed[h as usize] = true;
                                op_kills += 1;
                            }
                        }
                    }
                } else if op.arity == 2 {
                    for &bi in &named_profiles {
                        let bp = &pool.profiles[bi];
                        if let Some((out, _)) =
                            op_bank.forward_unit(op, &bits, cond_bits, Some(&bp.bits), bp.cond_bits)
                        {
                            hits.clear();
                            tidx.lookup(&out, &mut hits);
                            for &h in &hits {
                                if !killed[h as usize] {
                                    killed[h as usize] = true;
                                    op_kills += 1;
                                }
                            }
                        }
                        if let Some((out, _)) =
                            op_bank.forward_unit(op, &bp.bits, bp.cond_bits, Some(&bits), cond_bits)
                        {
                            hits.clear();
                            tidx.lookup(&out, &mut hits);
                            for &h in &hits {
                                if !killed[h as usize] {
                                    killed[h as usize] = true;
                                    op_kills += 1;
                                }
                            }
                        }
                    }
                }
            }
            let (sccs, ac) = count_graph(&killed);
            ShadowEntryImpact {
                kind: "space".into(),
                id: sp.id.clone(),
                group: "space".into(),
                name: sp.name.clone(),
                status: sp.status.clone(),
                valid_new: true,
                already_covered: false,
                direct_reserve_kills: direct,
                operator_reserve_kills: op_kills,
                total_reserve_kills: direct + op_kills,
                sccs_killed: sccs,
                antichain_kills: ac,
                note: sp.rationale.clone(),
            }
        })
        .collect();

    let mut entries = Vec::with_capacity(rule_impacts.len() + space_impacts.len());
    entries.extend(rule_impacts);
    entries.extend(space_impacts);
    // Theorems first, then spaces; within each, descending by total_reserve_kills, antichain_kills.
    entries.sort_by(|a, b| {
        a.kind
            .cmp(&b.kind)
            .then_with(|| b.valid_new.cmp(&a.valid_new))
            .then_with(|| b.total_reserve_kills.cmp(&a.total_reserve_kills))
            .then_with(|| b.antichain_kills.cmp(&a.antichain_kills))
            .then_with(|| a.id.cmp(&b.id))
    });

    ShadowImpactReport {
        kb_fingerprint: pool.kb_fingerprint.clone(),
        reserve_size: reserve.triples.len(),
        entries,
    }
}
