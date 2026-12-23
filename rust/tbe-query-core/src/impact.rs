//! Open-problem impact analyzer (ported from `topology_by_example.theory_engine`).
//!
//! When a query returns `Unknown`, computes which open problems in the catalogue
//! would be resolved (proved or disproved) if the query turns out to be `Yes`,
//! and which would be resolved if the query turns out to be `No`.

use crate::ast::{Atom, Formula, Quantifier, Sort, SpaceExpr};
use crate::env::negate_lit;
use crate::kb::KbIndex;
use crate::sat::{Lit, SolveResult};
use crate::search::Deadline;
use serde::{Deserialize, Serialize};
use std::collections::{HashMap, HashSet, VecDeque};

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct ResolvedOpenProblem {
    pub id: String,
    pub title: String,
    /// `"proved"` or `"disproved"`
    pub resolution: String,
    pub reason: String,
    pub domain: String,
    pub tier: String,
}

#[derive(Debug, Clone, Default, Serialize, Deserialize)]
pub struct OpenProblemImpact {
    pub if_yes: Vec<ResolvedOpenProblem>,
    pub if_no: Vec<ResolvedOpenProblem>,
    /// The time limit stopped the analysis before it had checked every open problem, so `if_yes`
    /// or `if_no` may be missing entries. The entries that are listed are still correct.
    #[serde(default)]
    pub incomplete: bool,
}

impl OpenProblemImpact {
    fn from_sides(
        (if_yes, yes_cut): (Vec<ResolvedOpenProblem>, bool),
        (if_no, no_cut): (Vec<ResolvedOpenProblem>, bool),
    ) -> Self {
        Self {
            if_yes,
            if_no,
            incomplete: yes_cut || no_cut,
        }
    }
}

/// Extract a single-space profile or ground cell `(space, prop, val)` for impact analysis.
enum SingleSpacePattern {
    /// `exists(x, lits)` — `Yes` creates a witness with `lits`, `No` forbids `lits`.
    Existence(Vec<(usize, bool)>),
    /// `forall(x, ¬(lits))` — `Yes` forbids `lits`, `No` creates a witness with `lits`.
    UniversalExclusion(Vec<(usize, bool)>),
    /// `prop(space)` or `~prop(space)` — `Yes` establishes `(space, prop = positive)`, `No` establishes `(space, prop = !positive)`.
    GroundCell {
        space_id: String,
        prop_idx: usize,
        positive: bool,
    },
}

fn extract_single_space_pattern(formula: &Formula, kb: &KbIndex) -> Option<SingleSpacePattern> {
    let nnf = formula.to_nnf();
    match &nnf {
        Formula::Atom(Atom::Prop {
            prop,
            space: SpaceExpr::Named { id },
        }) => {
            let &pi = kb.prop_idx.get(prop)?;
            return Some(SingleSpacePattern::GroundCell {
                space_id: id.clone(),
                prop_idx: pi,
                positive: true,
            });
        }
        Formula::Not(inner) => {
            if let Formula::Atom(Atom::Prop {
                prop,
                space: SpaceExpr::Named { id },
            }) = inner.as_ref()
            {
                let &pi = kb.prop_idx.get(prop)?;
                return Some(SingleSpacePattern::GroundCell {
                    space_id: id.clone(),
                    prop_idx: pi,
                    positive: false,
                });
            }
        }
        Formula::Quant {
            quant: Quantifier::Exists,
            var,
            sort: Sort::Space,
            body,
        } => {
            let lits = extract_conjunction_lits(var, body, kb)?;
            if !lits.is_empty() {
                return Some(SingleSpacePattern::Existence(lits));
            }
        }
        Formula::Quant {
            quant: Quantifier::Forall,
            var,
            sort: Sort::Space,
            body,
        } => {
            // `forall(x, A | B | ...)` forbids `~A & ~B & ...`!
            let neg_body = body.negate_nnf();
            let lits = extract_conjunction_lits(var, &neg_body, kb)?;
            if !lits.is_empty() {
                return Some(SingleSpacePattern::UniversalExclusion(lits));
            }
        }
        _ => {}
    }
    None
}

fn extract_conjunction_lits(var: &str, f: &Formula, kb: &KbIndex) -> Option<Vec<(usize, bool)>> {
    let mut out = Vec::new();
    match f {
        Formula::And(items) => {
            for item in items {
                out.extend(extract_conjunction_lits(var, item, kb)?);
            }
        }
        Formula::Atom(Atom::Prop { prop, space }) => {
            if matches!(space, SpaceExpr::Var { name } if name == var) {
                let &pi = kb.prop_idx.get(prop)?;
                out.push((pi, true));
            } else {
                return None;
            }
        }
        Formula::Atom(Atom::CardCmp { left, op, right }) => {
            let lit = crate::cardinal::card_cmp_to_exact_prop_lit(var, left, *op, right, kb)?;
            out.push(lit);
        }
        Formula::Not(inner) => match inner.as_ref() {
            Formula::Atom(Atom::Prop { prop, space }) => {
                if matches!(space, SpaceExpr::Var { name } if name == var) {
                    let &pi = kb.prop_idx.get(prop)?;
                    out.push((pi, false));
                } else {
                    return None;
                }
            }
            Formula::Atom(Atom::CardCmp { left, op, right }) => {
                let (pi, v) =
                    crate::cardinal::card_cmp_to_exact_prop_lit(var, left, *op, right, kb)?;
                out.push((pi, !v));
            }
            _ => return None,
        },
        _ => return None,
    }
    Some(out)
}

/// Analyze which open problems in `kb` would be settled by a `Yes` or `No` answer to `formula`.
/// If `deadline` cuts the analysis short, the result has `incomplete` set.
pub fn analyze_impact(
    formula: &Formula,
    kb: &KbIndex,
    axioms: &HashSet<String>,
    deadline: Deadline,
) -> OpenProblemImpact {
    if kb.kb.open_problems.is_empty() {
        return OpenProblemImpact::default();
    }
    let Some(pattern) = extract_single_space_pattern(formula, kb) else {
        return OpenProblemImpact::default();
    };

    #[cfg(not(target_arch = "wasm32"))]
    match pattern {
        SingleSpacePattern::Existence(lits) => std::thread::scope(|scope| {
            let lits_ref = &lits;
            let h_no = scope.spawn(move || {
                simulate_consequences(kb, axioms, None, Some(lits_ref), None, deadline)
            });
            let if_yes = simulate_consequences(kb, axioms, Some(lits_ref), None, None, deadline);
            let if_no = h_no.join().expect("impact worker panicked");
            OpenProblemImpact::from_sides(if_yes, if_no)
        }),
        SingleSpacePattern::UniversalExclusion(lits) => std::thread::scope(|scope| {
            let lits_ref = &lits;
            let h_no = scope.spawn(move || {
                simulate_consequences(kb, axioms, Some(lits_ref), None, None, deadline)
            });
            let if_yes = simulate_consequences(kb, axioms, None, Some(lits_ref), None, deadline);
            let if_no = h_no.join().expect("impact worker panicked");
            OpenProblemImpact::from_sides(if_yes, if_no)
        }),
        SingleSpacePattern::GroundCell {
            space_id,
            prop_idx,
            positive,
        } => std::thread::scope(|scope| {
            let sid_ref = space_id.as_str();
            let h_no = scope.spawn(move || {
                simulate_consequences(
                    kb,
                    axioms,
                    None,
                    None,
                    Some((sid_ref, prop_idx, !positive)),
                    deadline,
                )
            });
            let if_yes = simulate_consequences(
                kb,
                axioms,
                None,
                None,
                Some((sid_ref, prop_idx, positive)),
                deadline,
            );
            let if_no = h_no.join().expect("impact worker panicked");
            OpenProblemImpact::from_sides(if_yes, if_no)
        }),
    }

    #[cfg(target_arch = "wasm32")]
    match pattern {
        SingleSpacePattern::Existence(lits) => OpenProblemImpact::from_sides(
            simulate_consequences(kb, axioms, Some(&lits), None, None, deadline),
            simulate_consequences(kb, axioms, None, Some(&lits), None, deadline),
        ),
        SingleSpacePattern::UniversalExclusion(lits) => OpenProblemImpact::from_sides(
            simulate_consequences(kb, axioms, None, Some(&lits), None, deadline),
            simulate_consequences(kb, axioms, Some(&lits), None, None, deadline),
        ),
        SingleSpacePattern::GroundCell {
            space_id,
            prop_idx,
            positive,
        } => OpenProblemImpact::from_sides(
            simulate_consequences(
                kb,
                axioms,
                None,
                None,
                Some((&space_id, prop_idx, positive)),
                deadline,
            ),
            simulate_consequences(
                kb,
                axioms,
                None,
                None,
                Some((&space_id, prop_idx, !positive)),
                deadline,
            ),
        ),
    }
}

/// Returns the open problems settled by the given assumption, and whether `deadline` stopped the
/// search before every open problem was checked.
fn simulate_consequences(
    kb: &KbIndex,
    axioms: &HashSet<String>,
    witness_lits: Option<&[(usize, bool)]>,
    forbidden_lits: Option<&[(usize, bool)]>,
    ground_cell: Option<(&str, usize, bool)>,
    deadline: Deadline,
) -> (Vec<ResolvedOpenProblem>, bool) {
    let num_props = kb.kb.properties.len();
    let mut sat = kb.zfc_implication_sat.clone();
    if !axioms.is_empty() {
        for &imp_i in &kb.axiom_gated_implications {
            let imp = &kb.kb.implications[imp_i];
            if !imp.axioms.iter().all(|a| axioms.contains(a)) {
                continue;
            }
            let mut clause = Vec::new();
            let mut ok = true;
            for (p, pos) in &imp.hypotheses {
                if let Some(&pi) = kb.prop_idx.get(p) {
                    clause.push(Lit::from_signed(pi, !*pos));
                } else {
                    ok = false;
                    break;
                }
            }
            for cid in &imp.conditions {
                if let Some(&ci) = kb.cond_idx.get(cid) {
                    clause.push(Lit::neg(num_props + ci));
                } else {
                    ok = false;
                    break;
                }
            }
            if let Some((cp, cpos)) = &imp.conclusion {
                if let Some(&pi) = kb.prop_idx.get(cp) {
                    clause.push(Lit::from_signed(pi, *cpos));
                } else {
                    ok = false;
                }
            }
            if ok {
                sat.add_clause(clause);
            }
        }
    }

    let mut newly_settled: HashMap<String, (bool, String)> = HashMap::new();
    let mut queue: VecDeque<String> = VecDeque::new();
    let mut cut_short = false;

    // Case 1: Adding a witness `W` satisfies every open existence/counterexample problem
    // whose required literals are all implied by `W`!
    if let Some(wlits) = witness_lits {
        let assump: Vec<Lit> = wlits
            .iter()
            .map(|&(pi, pos)| Lit::from_signed(pi, pos))
            .collect();
        if let Ok(forced) = sat.forced_literals(&assump, &kb.open_problem_probe_vars) {
            let mut forced_pos = vec![false; num_props];
            let mut forced_neg = vec![false; num_props];
            for (pi, val) in forced {
                if pi < num_props {
                    if val {
                        forced_pos[pi] = true;
                    } else {
                        forced_neg[pi] = true;
                    }
                }
            }
            for &(p_idx, necessary_only, ref p_lits) in &kb.unresolved_profile_problems {
                if necessary_only {
                    continue;
                }
                let matched = p_lits.iter().all(|lit| {
                    let v = lit.var();
                    if lit.is_pos() { forced_pos[v] } else { forced_neg[v] }
                });
                if matched {
                    let p = &kb.kb.open_problems[p_idx];
                    let proved = !p.counterexample;
                    let signed = if proved {
                        p.id.clone()
                    } else {
                        format!("~{}", p.id)
                    };
                    if newly_settled
                        .insert(
                            p.id.clone(),
                            (
                                proved,
                                "witness directly realizes this problem's target profile".to_string(),
                            ),
                        )
                        .is_none()
                    {
                        queue.push_back(signed);
                    }
                }
            }
        }
    }

    // Case 2: Adding an exclusion clause `¬(forbidden_lits)` refutes every open problem
    // whose profile becomes UNSAT with the added clause!
    if let Some(flits) = forbidden_lits {
        let excl: Vec<Lit> = flits
            .iter()
            .map(|&(pi, pos)| Lit::from_signed(pi, !pos))
            .collect();
        // Lazily populate a 128-model ZFC bank once per `KbIndex` so exclusion queries (both ZFC
        // and axiom-extended) skip >99% of open problems in O(1) bitwise ANDs without calling SAT!
        let bank_opt = if kb.unresolved_profile_problems.len() >= 32 {
            let bank = kb.zfc_impact_models.get_or_init(|| {
                let mut zfc_sat = kb.zfc_implication_sat.clone();
                let mut mpos = vec![[0u64; 2]; num_props];
                let mut mneg = vec![[0u64; 2]; num_props];
                let mut filled = [0u64; 2];
                let mut slot = 0usize;
                for &(_, _, ref p_lits) in &kb.unresolved_profile_problems {
                    if slot >= 128 {
                        break;
                    }
                    let mut a0 = filled[0];
                    let mut a1 = filled[1];
                    for &lit in p_lits {
                        let v = lit.var();
                        if lit.is_pos() {
                            a0 &= mpos[v][0];
                            a1 &= mpos[v][1];
                        } else {
                            a0 &= mneg[v][0];
                            a1 &= mneg[v][1];
                        }
                        if (a0 | a1) == 0 {
                            break;
                        }
                    }
                    if (a0 | a1) != 0 {
                        continue;
                    }
                    if matches!(zfc_sat.solve(p_lits), SolveResult::Sat) {
                        let w = slot / 64;
                        let bit = 1u64 << (slot % 64);
                        slot += 1;
                        filled[w] |= bit;
                        for v in 0..num_props {
                            match zfc_sat.model_value(v) {
                                Some(true) => mpos[v][w] |= bit,
                                Some(false) => mneg[v][w] |= bit,
                                None => {}
                            }
                        }
                    }
                }
                let mut problem_sat_mask = Vec::with_capacity(kb.unresolved_profile_problems.len());
                for &(_, _, ref p_lits) in &kb.unresolved_profile_problems {
                    let mut a0 = filled[0];
                    let mut a1 = filled[1];
                    for &lit in p_lits {
                        let v = lit.var();
                        if lit.is_pos() {
                            a0 &= mpos[v][0];
                            a1 &= mpos[v][1];
                        } else {
                            a0 &= mneg[v][0];
                            a1 &= mneg[v][1];
                        }
                        if (a0 | a1) == 0 {
                            break;
                        }
                    }
                    problem_sat_mask.push([a0, a1]);
                }
                crate::kb::ZfcImpactModels {
                    model_pos: mpos,
                    model_neg: mneg,
                    problem_sat_mask,
                }
            });
            // Restrict to ZFC models that also satisfy every active axiom-gated implication.
            let mut valid0 = u64::MAX;
            let mut valid1 = u64::MAX;
            if !axioms.is_empty() {
                for &imp_i in &kb.axiom_gated_implications {
                    let imp = &kb.kb.implications[imp_i];
                    if !imp.axioms.iter().all(|a| axioms.contains(a)) {
                        continue;
                    }
                    let mut s0 = 0u64;
                    let mut s1 = 0u64;
                    let mut ok = true;
                    for (p, pos) in &imp.hypotheses {
                        if let Some(&pi) = kb.prop_idx.get(p) {
                            if *pos {
                                s0 |= bank.model_neg[pi][0];
                                s1 |= bank.model_neg[pi][1];
                            } else {
                                s0 |= bank.model_pos[pi][0];
                                s1 |= bank.model_pos[pi][1];
                            }
                        } else {
                            ok = false;
                            break;
                        }
                    }
                    if ok {
                        if let Some((cp, cpos)) = &imp.conclusion {
                            if let Some(&pi) = kb.prop_idx.get(cp) {
                                if *cpos {
                                    s0 |= bank.model_pos[pi][0];
                                    s1 |= bank.model_pos[pi][1];
                                } else {
                                    s0 |= bank.model_neg[pi][0];
                                    s1 |= bank.model_neg[pi][1];
                                }
                            } else {
                                ok = false;
                            }
                        }
                    }
                    if ok && imp.conditions.iter().all(|cid| kb.cond_idx.contains_key(cid)) {
                        valid0 &= s0;
                        valid1 &= s1;
                    }
                }
            }
            let mut e0 = 0u64;
            let mut e1 = 0u64;
            for &lit in &excl {
                let v = lit.var();
                if v < num_props {
                    if lit.is_pos() {
                        e0 |= bank.model_pos[v][0];
                        e1 |= bank.model_pos[v][1];
                    } else {
                        e0 |= bank.model_neg[v][0];
                        e1 |= bank.model_neg[v][1];
                    }
                }
            }
            Some((bank, e0 & valid0, e1 & valid1))
        } else {
            None
        };
        sat.add_clause(excl);
        // Remember up to 64 recent SAT models in transposed u64 bitsets: checking whether ANY
        // of the 64 models satisfies an open problem's literals is a ~3ns bitwise AND loop.
        let mut model_pos = vec![0u64; num_props];
        let mut model_neg = vec![0u64; num_props];
        let mut all_models_mask = 0u64;
        let mut model_slot = 0usize;
        for (k, &(p_idx, _, ref p_lits)) in kb.unresolved_profile_problems.iter().enumerate() {
            if k % 64 == 0 && deadline.is_expired() {
                cut_short = true;
                break;
            }
            if let Some((bank, e0, e1)) = bank_opt {
                let pm = bank.problem_sat_mask[k];
                if ((e0 & pm[0]) | (e1 & pm[1])) != 0 {
                    continue;
                }
            }
            if all_models_mask != 0 {
                let mut alive = all_models_mask;
                for &lit in p_lits {
                    let v = lit.var();
                    alive &= if lit.is_pos() { model_pos[v] } else { model_neg[v] };
                    if alive == 0 {
                        break;
                    }
                }
                if alive != 0 {
                    continue;
                }
            }
            match sat.solve(p_lits) {
                SolveResult::Sat => {
                    let bit = 1u64 << (model_slot & 63);
                    model_slot += 1;
                    all_models_mask |= bit;
                    let inv = !bit;
                    for v in 0..num_props {
                        match sat.model_value(v) {
                            Some(true) => {
                                model_pos[v] |= bit;
                                model_neg[v] &= inv;
                            }
                            Some(false) => {
                                model_neg[v] |= bit;
                                model_pos[v] &= inv;
                            }
                            None => {
                                model_pos[v] &= inv;
                                model_neg[v] &= inv;
                            }
                        }
                    }
                }
                SolveResult::Unsat(_) => {
                    let p = &kb.kb.open_problems[p_idx];
                    let proved = p.counterexample;
                    let signed = if proved {
                        p.id.clone()
                    } else {
                        format!("~{}", p.id)
                    };
                    if newly_settled
                        .insert(
                            p.id.clone(),
                            (
                                proved,
                                "exclusion rules out this problem's target profile".to_string(),
                            ),
                        )
                        .is_none()
                    {
                        queue.push_back(signed);
                    }
                }
            }
        }
    }

    // Case 3: Settling a ground cell `(space_id, prop_idx = val)` closes every open cell on
    // `space_id` implied by its known profile + `(prop_idx = val)`, and every open existence
    // problem whose target profile is realized by `space_id` under that closure!
    if let Some((space_id, prop_idx, val)) = ground_cell {
        let mut assump: Vec<Lit> = vec![Lit::from_signed(prop_idx, val)];
        if let Some(&si) = kb.space_idx.get(space_id) {
            let sp = &kb.kb.spaces[si];
            for &pi in &sp.pos_props {
                assump.push(Lit::pos(pi));
            }
            for &pi in &sp.neg_props {
                assump.push(Lit::neg(pi));
            }
            for ic in &sp.independent_cases {
                if ic.axioms.iter().all(|a| axioms.contains(a)) {
                    if let Some(&pi) = kb.prop_idx.get(&ic.property) {
                        assump.push(Lit::from_signed(pi, ic.value));
                    }
                }
            }
        }
        let probe: Vec<usize> = (0..num_props).collect();
        if let Ok(forced) = sat.forced_literals(&assump, &probe) {
            let forced_set: HashSet<(usize, bool)> = forced.into_iter().collect();
            for p in &kb.kb.open_problems {
                if p.resolved.is_some() || p.facts.is_empty() {
                    continue;
                }
                if p.carrier.as_deref() == Some(space_id) {
                    if let Some((pid, pval)) = p.facts.first() {
                        if let Some(&pi) = kb.prop_idx.get(pid) {
                            let settled = if forced_set.contains(&(pi, *pval)) {
                                Some(true)
                            } else if forced_set.contains(&(pi, !*pval)) {
                                Some(false)
                            } else {
                                None
                            };
                            if let Some(proved) = settled {
                                let signed = if proved {
                                    p.id.clone()
                                } else {
                                    format!("~{}", p.id)
                                };
                                let reason = if pi == prop_idx {
                                    format!("directly settles cell `{pid}({space_id})`")
                                } else {
                                    format!("follows from `{space_id}`'s known properties together with this cell")
                                };
                                if newly_settled.insert(p.id.clone(), (proved, reason)).is_none() {
                                    queue.push_back(signed);
                                }
                            }
                        }
                    }
                } else if p.carrier.is_none() && !p.necessary_only {
                    let matched = p.facts.iter().all(|(pid, pos)| {
                        kb.prop_idx
                            .get(pid)
                            .is_some_and(|&pi| forced_set.contains(&(pi, *pos)))
                    });
                    if matched {
                        let proved = !p.counterexample;
                        let signed = if proved {
                            p.id.clone()
                        } else {
                            format!("~{}", p.id)
                        };
                        if newly_settled
                            .insert(
                                p.id.clone(),
                                (
                                    proved,
                                    format!("`{space_id}` would realize this problem's target profile"),
                                ),
                            )
                            .is_none()
                        {
                            queue.push_back(signed);
                        }
                    }
                }
            }
        }
    }

    if newly_settled.is_empty() {
        return (Vec::new(), cut_short);
    }

    // Build signed link graph and index lazily only when at least one problem was settled.
    let mut link_graph: HashMap<String, Vec<String>> = HashMap::new();
    for e in &kb.kb.problem_links {
        link_graph.entry(e.from.clone()).or_default().push(e.to.clone());
        link_graph
            .entry(negate_lit(&e.to))
            .or_default()
            .push(negate_lit(&e.from));
    }
    let prob_by_id: HashMap<&str, usize> = kb
        .kb
        .open_problems
        .iter()
        .enumerate()
        .map(|(i, p)| (p.id.as_str(), i))
        .collect();

    // Propagate through checked `problem_links`!
    while let Some(ans) = queue.pop_front() {
        if let Some(targets) = link_graph.get(&ans) {
            for next in targets {
                let (pid, proved) = if let Some(rest) = next.strip_prefix('~') {
                    (rest, false)
                } else {
                    (next.as_str(), true)
                };
                if let Some(&idx) = prob_by_id.get(pid) {
                    if kb.kb.open_problems[idx].resolved.is_some() {
                        continue;
                    }
                    if newly_settled
                        .insert(
                            pid.to_string(),
                            (proved, format!("via checked implication from `{ans}`")),
                        )
                        .is_none()
                    {
                        queue.push_back(next.clone());
                    }
                }
            }
        }
    }

    let mut out: Vec<ResolvedOpenProblem> = newly_settled
        .into_iter()
        .filter_map(|(pid, (proved, reason))| {
            let &idx = prob_by_id.get(pid.as_str())?;
            let p = &kb.kb.open_problems[idx];
            Some(ResolvedOpenProblem {
                id: p.id.clone(),
                title: p.title.clone(),
                resolution: if proved {
                    "proved".to_string()
                } else {
                    "disproved".to_string()
                },
                reason,
                domain: p.domain.clone(),
                tier: p.tier.clone(),
            })
        })
        .collect();
    let tier_rank = |t: &str| match t {
        "S" => 0u8,
        "A" => 1,
        "B" => 2,
        "C" => 3,
        _ => 4,
    };
    out.sort_by(|a, b| {
        tier_rank(&a.tier)
            .cmp(&tier_rank(&b.tier))
            .then_with(|| a.id.cmp(&b.id))
    });
    (out, cut_short)
}
