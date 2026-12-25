//! Baseline profile pool construction, exact SAT closure, and deduplication.

use crate::bitset::{lit_code, lit_neg, LitBits};
use crate::shadow::ShadowOverlay;
use rayon::prelude::*;
use rustc_hash::{FxHashMap, FxHashSet};
use serde::{Deserialize, Serialize};
use tbe_query_core::kb::{KbIndex, KnowledgeBase};
use tbe_query_core::sat::{Lit, SatSolver, SolveResult};

#[derive(Debug, Clone, Default, Serialize, Deserialize)]
pub struct ExtraProfile {
    pub id: String,
    #[serde(default)]
    pub is_named: bool,
    pub lits: Vec<(String, bool)>,
    #[serde(default)]
    pub conds: Vec<String>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct ConditionTransferInput {
    pub operator: String,
    pub condition: String,
    pub rule: String,
}

/// Optional supplemental pool data exported by Python (`pair_coverage`, catalogue exclusions).
#[derive(Debug, Clone, Default, Serialize, Deserialize)]
pub struct ExtraPoolInput {
    #[serde(default)]
    pub extra_profiles: Vec<ExtraProfile>,
    #[serde(default)]
    pub extra_clauses: Vec<Vec<(String, bool)>>,
    #[serde(default)]
    pub excluded_queries: Vec<Vec<(String, bool)>>,
    #[serde(default)]
    pub condition_transfers: Vec<ConditionTransferInput>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct ClosedProfile {
    pub id: String,
    pub is_named: bool,
    pub is_shadow: bool,
    pub bits: LitBits,
    pub cond_bits: u64,
    pub coverage: u16,
}

/// Compiled ZFC baseline pool used by mining, screening, DAG, and shadow impact.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct BuiltPool {
    pub prop_ids: Vec<String>,
    pub cond_ids: Vec<String>,
    pub kb_fingerprint: String,
    pub zero_shadow: bool,
    pub shadow_rule_ids: Vec<String>,
    pub shadow_space_ids: Vec<String>,
    /// Unconditional ZFC clauses over `0..prop_ids.len()` encoded as `lit_code(prop, positive)`.
    pub zfc_clauses: Vec<Vec<u16>>,
    /// Deduplicated closed profiles (sorted by descending coverage, then named first, then id).
    pub profiles: Vec<ClosedProfile>,
    /// Exact already-catalogued triples to exclude during mining (sorted literal codes).
    pub excluded_triples: Vec<[u16; 3]>,
    /// Exact already-catalogued pairs to exclude during mining (sorted literal codes).
    pub excluded_pairs: Vec<[u16; 2]>,
    /// Pre-compiled `(cond_idx, lit_code)` triggers for side-condition closure.
    pub cond_triggers: Vec<(usize, u16)>,
    /// Sound operator condition-preservation rules `(op_id, cond_idx, mode)` where `0=always, 1=all, 2=any`.
    #[serde(default)]
    pub op_cond_transfers: Vec<(String, usize, u8)>,
    pub nontrivial_cond_idx: Option<usize>,
    pub nonempty_cond_idx: Option<usize>,
    /// Count of raw profiles before deduplication.
    pub raw_profile_count: usize,
    /// Count of named profiles skipped as inconsistent (should be 0 on verified KB).
    pub inconsistent_skipped: Vec<String>,
}

/// Build an unconditional ZFC `SatSolver` from serialized `zfc_clauses`.
pub fn solver_from_clauses(n_props: usize, zfc_clauses: &[Vec<u16>]) -> SatSolver {
    let mut sat = SatSolver::new();
    sat.ensure_vars(n_props);
    for clause in zfc_clauses {
        let lits: Vec<Lit> = clause.iter().map(|&c| Lit(c as u32)).collect();
        sat.add_clause(lits);
    }
    sat
}

/// Compute exact SAT closure of `seed` literals under `sat`:
/// unit propagation plus model-pruned probing of remaining variables.
/// Returns `None` if `seed` is UNSAT.
pub fn exact_closure(sat: &mut SatSolver, n_props: usize, seed: &[u16]) -> Option<LitBits> {
    let assump: Vec<Lit> = seed.iter().map(|&c| Lit(c as u32)).collect();
    let mut bits = LitBits::new(2 * n_props);

    match sat.unit_propagate_under(&assump) {
        Err(()) => return None,
        Ok(forced) => {
            for (v, val) in forced {
                if v < n_props {
                    bits.set(lit_code(v, val) as usize);
                }
            }
        }
    }
    for &c in seed {
        if (c as usize) < 2 * n_props {
            bits.set(c as usize);
        }
    }

    let model = match sat.solve(&assump) {
        SolveResult::Unsat(_) => return None,
        SolveResult::Sat => sat.snapshot_model(n_props),
    };

    // Candidate literals implied by the first model that aren't yet proved forced.
    let mut candidates: Vec<u16> = Vec::new();
    for v in 0..n_props {
        let pos_c = lit_code(v, true);
        let neg_c = lit_code(v, false);
        if bits.has(pos_c as usize) || bits.has(neg_c as usize) {
            continue;
        }
        let val = model[v] == 1;
        candidates.push(lit_code(v, val));
    }

    // Check remaining candidates directly against SAT, pruning using each witness model.
    while let Some(cand) = candidates.pop() {
        let mut probe = assump.clone();
        probe.push(Lit(lit_neg(cand) as u32));
        match sat.solve(&probe) {
            SolveResult::Unsat(_) => {
                bits.set(cand as usize);
            }
            SolveResult::Sat => {
                let m = sat.snapshot_model(n_props);
                candidates.retain(|&c| {
                    let v = (c >> 1) as usize;
                    let want = if (c & 1) == 0 { 1u8 } else { 2u8 };
                    m[v] == want
                });
            }
        }
    }
    Some(bits)
}

/// Fast unit-propagation closure (sound lower bound on exact closure).
pub fn unit_closure(sat: &mut SatSolver, n_props: usize, seed: &[u16]) -> Option<LitBits> {
    let assump: Vec<Lit> = seed.iter().map(|&c| Lit(c as u32)).collect();
    let forced = sat.unit_propagate_under(&assump).ok()?;
    let mut bits = LitBits::new(2 * n_props);
    for (v, val) in forced {
        if v < n_props {
            bits.set(lit_code(v, val) as usize);
        }
    }
    for &c in seed {
        if (c as usize) < 2 * n_props {
            bits.set(c as usize);
        }
    }
    Some(bits)
}

/// Close side-condition bits from a literal bitset and initial condition bits.
#[inline]
pub fn close_cond_bits(
    bits: &LitBits,
    initial: u64,
    triggers: &[(usize, u16)],
    nontrivial_idx: Option<usize>,
    nonempty_idx: Option<usize>,
) -> u64 {
    let mut c = initial;
    for &(ci, lcode) in triggers {
        if ci < 64 && bits.has(lcode as usize) {
            c |= 1u64 << ci;
        }
    }
    if let (Some(nt), Some(ne)) = (nontrivial_idx, nonempty_idx) {
        if nt < 64 && ne < 64 && (c & (1u64 << nt)) != 0 {
            c |= 1u64 << ne;
        }
    }
    c
}

/// Collect unconditional ZFC clauses from `kb_index`, optional `extra`, and deduplicate.
fn collect_zfc_clauses(kb_index: &KbIndex, extra: Option<&ExtraPoolInput>) -> Vec<Vec<u16>> {
    let n_props = kb_index.kb.properties.len();
    let mut seen: FxHashSet<Vec<u16>> = FxHashSet::default();
    let mut out = Vec::new();
    let mut push_clause = |mut c: Vec<u16>| {
        if c.is_empty() {
            return;
        }
        c.sort_unstable();
        c.dedup();
        // Skip tautologies (contains both p and ~p).
        for w in c.windows(2) {
            if (w[0] ^ 1) == w[1] {
                return;
            }
        }
        if seen.insert(c.clone()) {
            out.push(c);
        }
    };
    for ci in &kb_index.compiled_implications {
        if !ci.axioms.is_empty() || ci.has_conditions {
            continue;
        }
        let c: Vec<u16> = ci
            .clause
            .iter()
            .filter(|&&(off, _)| off < n_props)
            .map(|&(off, pos)| lit_code(off, pos))
            .collect();
        push_clause(c);
    }
    if let Some(ex) = extra {
        for raw in &ex.extra_clauses {
            let mut c = Vec::with_capacity(raw.len());
            let mut ok = true;
            for (pid, pos) in raw {
                if let Some(&pi) = kb_index.prop_idx.get(pid) {
                    c.push(lit_code(pi, *pos));
                } else {
                    ok = false;
                    break;
                }
            }
            if ok {
                push_clause(c);
            }
        }
    }
    out
}

pub fn build_pool(
    kb: &KnowledgeBase,
    extra: Option<&ExtraPoolInput>,
    shadow: Option<&ShadowOverlay>,
    shadow_include_extra: bool,
) -> Result<BuiltPool, String> {
    let (effective_kb, shadow_rule_ids, shadow_space_ids) = if let Some(ov) = shadow {
        let aug = crate::shadow::augment_kb(kb, ov, shadow_include_extra);
        let rids: Vec<String> = ov.rules.iter().map(|r| format!("shadow-rule-{}", r.id)).collect();
        let sids: Vec<String> = ov.spaces.iter().map(|s| format!("shadow-space-{}", s.id)).collect();
        (aug, rids, sids)
    } else {
        (kb.clone(), Vec::new(), Vec::new())
    };
    let zero_shadow = shadow.is_none();
    let kb_index = KbIndex::build(effective_kb);
    let n_props = kb_index.kb.properties.len();
    let prop_ids: Vec<String> = kb_index.kb.properties.iter().map(|p| p.id.clone()).collect();
    let cond_ids: Vec<String> = kb_index.kb.conditions.iter().map(|c| c.id.clone()).collect();
    let cond_triggers: Vec<(usize, u16)> = kb_index
        .compiled_cond_implied_by
        .iter()
        .map(|&(ci, pi, pos)| (ci, lit_code(pi, pos)))
        .collect();
    let nontrivial_cond_idx = kb_index.cond_idx.get("nontrivial").copied();
    let nonempty_cond_idx = kb_index.cond_idx.get("nonempty").copied();

    let zfc_clauses = collect_zfc_clauses(&kb_index, extra);
    let mut base_sat = solver_from_clauses(n_props, &zfc_clauses);
    if !matches!(base_sat.solve(&[]), SolveResult::Sat) {
        return Err("ZFC implication theory is inconsistent!".to_string());
    }

    // Gather raw profiles: ZFC-usable KB spaces + optional extra profiles.
    struct RawProf {
        id: String,
        is_named: bool,
        is_shadow: bool,
        seed: Vec<u16>,
        init_cond: u64,
    }
    let mut raw: Vec<RawProf> = Vec::new();
    for sp in &kb_index.kb.spaces {
        if !sp.requires.is_empty() {
            continue;
        }
        let is_shadow = sp.id.starts_with("shadow-space-");
        if !is_shadow && sp.lean_type.is_none() {
            continue;
        }
        let mut seed = Vec::with_capacity(sp.pos_props.len() + sp.neg_props.len());
        for &pi in &sp.pos_props {
            if pi < n_props {
                seed.push(lit_code(pi, true));
            }
        }
        for &pi in &sp.neg_props {
            if pi < n_props {
                seed.push(lit_code(pi, false));
            }
        }
        let mut init_cond = 0u64;
        for c in &sp.conditions {
            if let Some(&ci) = kb_index.cond_idx.get(&c.condition) {
                if ci < 64 {
                    init_cond |= 1u64 << ci;
                }
            }
        }
        raw.push(RawProf {
            id: sp.id.clone(),
            is_named: true,
            is_shadow,
            seed,
            init_cond,
        });
    }
    if let Some(ex) = extra {
        for ep in &ex.extra_profiles {
            let mut seed = Vec::with_capacity(ep.lits.len());
            let mut init_cond = 0u64;
            let mut ok = true;
            for (pid, pos) in &ep.lits {
                if let Some(cid) = pid.strip_prefix('?') {
                    if *pos {
                        if let Some(&ci) = kb_index.cond_idx.get(cid) {
                            if ci < 64 {
                                init_cond |= 1u64 << ci;
                            }
                        }
                    }
                } else if let Some(&pi) = kb_index.prop_idx.get(pid) {
                    seed.push(lit_code(pi, *pos));
                } else {
                    ok = false;
                    break;
                }
            }
            if !ok {
                continue;
            }
            for cid in &ep.conds {
                if let Some(&ci) = kb_index.cond_idx.get(cid) {
                    if ci < 64 {
                        init_cond |= 1u64 << ci;
                    }
                }
            }
            raw.push(RawProf {
                id: ep.id.clone(),
                is_named: ep.is_named,
                is_shadow: false,
                seed,
                init_cond,
            });
        }
    }
    let raw_profile_count = raw.len();

    // Parallel exact SAT closure of all raw profiles.
    let closed_results: Vec<Result<ClosedProfile, String>> = raw
        .into_par_iter()
        .map_init(
            || solver_from_clauses(n_props, &zfc_clauses),
            |sat, rp| {
                let Some(bits) = exact_closure(sat, n_props, &rp.seed) else {
                    return Err(rp.id);
                };
                let cond_bits = close_cond_bits(
                    &bits,
                    rp.init_cond,
                    &cond_triggers,
                    nontrivial_cond_idx,
                    nonempty_cond_idx,
                );
                let coverage = bits.coverage();
                Ok(ClosedProfile {
                    id: rp.id,
                    is_named: rp.is_named,
                    is_shadow: rp.is_shadow,
                    bits,
                    cond_bits,
                    coverage,
                })
            },
        )
        .collect();

    let mut inconsistent_skipped = Vec::new();
    let mut all_closed = Vec::with_capacity(closed_results.len());
    for res in closed_results {
        match res {
            Ok(cp) => all_closed.push(cp),
            Err(id) => inconsistent_skipped.push(id),
        }
    }
    inconsistent_skipped.sort();

    // Sort before deduplicating so we keep the best representative for identical (bits, cond_bits):
    // non-shadow before shadow, named before anonymous, shortest id first, then lexical.
    all_closed.sort_by(|a, b| {
        a.is_shadow
            .cmp(&b.is_shadow)
            .then_with(|| b.is_named.cmp(&a.is_named))
            .then_with(|| a.id.len().cmp(&b.id.len()))
            .then_with(|| a.id.cmp(&b.id))
    });

    let mut seen_bits: FxHashMap<(LitBits, u64), usize> = FxHashMap::default();
    let mut profiles: Vec<ClosedProfile> = Vec::new();
    for cp in all_closed {
        let key = (cp.bits.clone(), cp.cond_bits);
        if seen_bits.contains_key(&key) {
            continue;
        }
        seen_bits.insert(key, profiles.len());
        profiles.push(cp);
    }

    // Final canonical order: descending coverage, named first, non-shadow first, id.
    profiles.sort_by(|a, b| {
        b.coverage
            .cmp(&a.coverage)
            .then_with(|| b.is_named.cmp(&a.is_named))
            .then_with(|| a.is_shadow.cmp(&b.is_shadow))
            .then_with(|| a.id.cmp(&b.id))
    });

    // Collect excluded exact queries (open problems + optional extra excluded_queries).
    let mut excl2: FxHashSet<[u16; 2]> = FxHashSet::default();
    let mut excl3: FxHashSet<[u16; 3]> = FxHashSet::default();
    let mut add_excl = |lits: &[u16]| {
        let mut s = lits.to_vec();
        s.sort_unstable();
        s.dedup();
        if s.len() == 2 {
            excl2.insert([s[0], s[1]]);
        } else if s.len() == 3 {
            excl3.insert([s[0], s[1], s[2]]);
        }
    };
    for op in &kb_index.kb.open_problems {
        if op.kind == "existence" || (op.kind == "projection" && op.facts.len() <= 3) {
            let mut lits = Vec::with_capacity(op.facts.len());
            let mut ok = true;
            for (pid, val) in &op.facts {
                if let Some(&pi) = kb_index.prop_idx.get(pid) {
                    lits.push(lit_code(pi, *val));
                } else {
                    ok = false;
                    break;
                }
            }
            if ok {
                add_excl(&lits);
            }
        }
    }
    if let Some(ex) = extra {
        for q in &ex.excluded_queries {
            let mut lits = Vec::with_capacity(q.len());
            let mut ok = true;
            for (pid, val) in q {
                if let Some(&pi) = kb_index.prop_idx.get(pid) {
                    lits.push(lit_code(pi, *val));
                } else {
                    ok = false;
                    break;
                }
            }
            if ok {
                add_excl(&lits);
            }
        }
    }
    let mut excluded_pairs: Vec<[u16; 2]> = excl2.into_iter().collect();
    excluded_pairs.sort_unstable();
    let mut excluded_triples: Vec<[u16; 3]> = excl3.into_iter().collect();
    excluded_triples.sort_unstable();

    let mut op_cond_transfers = Vec::new();
    if let Some(ex) = extra {
        for ct in &ex.condition_transfers {
            if let Some(&ci) = kb_index.cond_idx.get(&ct.condition) {
                if ci < 64 {
                    let mode = match ct.rule.as_str() {
                        "always" => 0u8,
                        "all" => 1u8,
                        "any" => 2u8,
                        _ => continue,
                    };
                    op_cond_transfers.push((ct.operator.clone(), ci, mode));
                }
            }
        }
    }

    Ok(BuiltPool {
        prop_ids,
        cond_ids,
        kb_fingerprint: kb_index.kb.fingerprint.clone(),
        zero_shadow,
        shadow_rule_ids,
        shadow_space_ids,
        zfc_clauses,
        profiles,
        excluded_triples,
        excluded_pairs,
        cond_triggers,
        op_cond_transfers,
        nontrivial_cond_idx,
        nonempty_cond_idx,
        raw_profile_count,
        inconsistent_skipped,
    })
}
