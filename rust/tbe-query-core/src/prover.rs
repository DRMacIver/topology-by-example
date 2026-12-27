//! Symmetric bidirectional first-order prover for arbitrary `exists` / `forall` queries,
//! plus automatic consistent-axiom-regime sweep and open-problem impact analysis.

use crate::ast::{
    Atom, CardExpr, CmpOp, EmbedQuals, Formula, MapQuals, NatExpr, Quantifier, Query, Sort,
    SpaceExpr,
};
use crate::env::{close_axioms, negate_lit, DpllEnv, PowerEquivKind};
use crate::impact::{analyze_impact, OpenProblemImpact};
use crate::kb::KbIndex;
use crate::maps::{MapDeriv, MapGoal, MapShape};
use crate::parser::{
    subst_card_formula, subst_family_const_formula, subst_nat_formula, subst_space_formula,
};
use crate::proof::{
    power_equiv_lean_lines, proof_from_contradiction, property_phrase, render_proof,
    render_space_english, render_space_lean, space_subject, LocalLemma, ProofNode, RenderedProof,
};
use crate::relation::RelProvenance;
use crate::search::{
    extract_card_eq_hints, extract_var_hints, generate_card_candidates, generate_space_candidates,
    Deadline, SearchBudget,
};
use serde::{Deserialize, Serialize};
use std::collections::HashSet;
use std::sync::Arc;

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct WitnessMatch {
    /// Variable assignments, e.g. `[("x", "fedorchuk-compactum")]`.
    pub assignments: Vec<(String, String)>,
    /// Extra axioms required beyond the query's base axioms (empty for ZFC / base matches).
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub axioms: Vec<String>,
    /// Unresolved requirements (empty for verified matches; non-empty for partial/possible matches).
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub unknown: Vec<String>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct ConditionalAnswer {
    pub axioms: Vec<String>,
    pub large_cardinal: bool,
    pub answer: String, // "yes" or "no"
    pub proof: RenderedProof,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(tag = "status", rename_all = "snake_case")]
pub enum QueryResult {
    Yes {
        canonical_query: String,
        axioms: Vec<String>,
        proof: RenderedProof,
        #[serde(default, skip_serializing_if = "Vec::is_empty")]
        matches: Vec<WitnessMatch>,
        #[serde(default, skip_serializing_if = "Vec::is_empty")]
        conditional_matches: Vec<WitnessMatch>,
        #[serde(default, skip_serializing_if = "Vec::is_empty")]
        partial_matches: Vec<WitnessMatch>,
        /// Whether the time limit stopped the collection of examples, so that the match lists may be
        /// missing entries. Never set by the limits on the number of examples or checks.
        #[serde(default)]
        matches_incomplete: bool,
    },
    No {
        canonical_query: String,
        axioms: Vec<String>,
        proof: RenderedProof,
        #[serde(default, skip_serializing_if = "Vec::is_empty")]
        matches: Vec<WitnessMatch>,
        #[serde(default, skip_serializing_if = "Vec::is_empty")]
        conditional_matches: Vec<WitnessMatch>,
        #[serde(default, skip_serializing_if = "Vec::is_empty")]
        partial_matches: Vec<WitnessMatch>,
        /// Whether the time limit stopped the collection of examples, so that the match lists may be
        /// missing entries. Never set by the limits on the number of examples or checks.
        #[serde(default)]
        matches_incomplete: bool,
    },
    Independent {
        canonical_query: String,
        base_axioms: Vec<String>,
        yes_branch: ConditionalAnswer,
        no_branch: ConditionalAnswer,
        #[serde(default, skip_serializing_if = "Vec::is_empty")]
        yes_matches: Vec<WitnessMatch>,
        #[serde(default, skip_serializing_if = "Vec::is_empty")]
        no_matches: Vec<WitnessMatch>,
        /// Whether the time limit stopped the collection of examples, so that the match lists may be
        /// missing entries. Never set by the limits on the number of examples or checks.
        #[serde(default)]
        matches_incomplete: bool,
    },
    Unknown {
        canonical_query: String,
        base_axioms: Vec<String>,
        conditional: Vec<ConditionalAnswer>,
        /// Whether the time limit stopped the sweep of consistent axiom extensions before both
        /// sides were settled. A conditional answer may then be missing, and with more time the
        /// answer might be `Independent`.
        #[serde(default)]
        conditional_incomplete: bool,
        impact: OpenProblemImpact,
        note: String,
        #[serde(default, skip_serializing_if = "Vec::is_empty")]
        conditional_matches: Vec<WitnessMatch>,
        #[serde(default, skip_serializing_if = "Vec::is_empty")]
        partial_matches: Vec<WitnessMatch>,
        /// Whether the time limit stopped the collection of examples, so that the match lists may be
        /// missing entries. Never set by the limits on the number of examples or checks.
        #[serde(default)]
        matches_incomplete: bool,
    },
}

type CompiledDeltaImp = (usize, Vec<(usize, bool)>, Option<(usize, bool)>);

#[derive(Clone)]
struct BaseForcedModel {
    named_spaces: Vec<usize>,
    space_bits: Vec<(Vec<u64>, Vec<u64>)>,
    verified_model: Option<Vec<(Vec<u64>, Vec<u64>)>>,
}

#[derive(Default)]
struct BaseForcedCache {
    atoms: std::collections::HashMap<(Atom, bool), BaseForcedModel>,
    qf: std::collections::HashMap<Formula, BaseForcedModel>,
}

impl BaseForcedCache {
    fn is_empty(&self) -> bool {
        self.atoms.is_empty() && self.qf.is_empty()
    }
}

fn bits_satisfy_delta_imps(
    space_bits: &[(Vec<u64>, Vec<u64>)],
    delta_imps: &[CompiledDeltaImp],
) -> bool {
    for (kt, kf) in space_bits {
        for &(_, ref hyps, concl) in delta_imps {
            let mut satisfied = false;
            for &(pi, hv) in hyps {
                let w = pi / 64;
                let b = 1u64 << (pi % 64);
                if (hv && (kf[w] & b) != 0) || (!hv && (kt[w] & b) != 0) {
                    satisfied = true;
                    break;
                }
            }
            if !satisfied {
                if let Some((pi, cv)) = concl {
                    let w = pi / 64;
                    let b = 1u64 << (pi % 64);
                    if (cv && (kt[w] & b) != 0) || (!cv && (kf[w] & b) != 0) {
                        satisfied = true;
                    }
                }
            }
            if !satisfied {
                return false;
            }
        }
    }
    true
}

fn delta_imps_satisfied_by_forced(
    bm: &BaseForcedModel,
    delta_imps: &[CompiledDeltaImp],
    changed_spaces: &HashSet<usize>,
) -> bool {
    if bm.named_spaces.iter().any(|si| changed_spaces.contains(si)) {
        return false;
    }
    if bits_satisfy_delta_imps(&bm.space_bits, delta_imps) {
        return true;
    }
    bm.verified_model
        .as_ref()
        .is_some_and(|m| bits_satisfy_delta_imps(m, delta_imps))
}

/// Rule out a constant family only when a required product literal already
/// contradicts verified consequences of the named member's profile. This avoids
/// building SAT variables for the member, power and square on a failed attempt.
/// Unknown bits, including those left by an incomplete closure, never suffice.
fn constant_product_conflicts(
    kb: &KbIndex,
    axioms: &HashSet<String>,
    member: &SpaceExpr,
    exponent: Option<&CardExpr>,
    requirements: &[(usize, bool)],
) -> bool {
    use crate::research::{
        eval_operator_bits, has_bit, propagate_single_space_bits, set_bit, space_bits_under_axioms,
    };
    if requirements.is_empty() {
        return false;
    }
    let SpaceExpr::Named { id } = member else { return false };
    let Some(&si) = kb.space_idx.get(id) else { return false };
    let (pos, neg, conds) = space_bits_under_axioms(kb, si, axioms);
    let arg = (pos.as_slice(), neg.as_slice(), conds);
    let mut product = match exponent {
        None => eval_operator_bits(kb, "countable-power", &[arg], axioms),
        Some(CardExpr::Nat { value: 2 }) => eval_operator_bits(kb, "product", &[arg, arg], axioms),
        _ => eval_operator_bits(kb, "power", &[arg], axioms),
    };
    if !product.consistent || product.uses_hypothetical {
        return false;
    }
    let mut changed = false;
    for &(prop, _, _) in crate::env::POWER_PRESERVED {
        if let Some(&pi) = kb.prop_idx.get(prop) {
            if has_bit(&pos, pi) {
                changed |= set_bit(&mut product.verified_pos, pi);
            }
        }
    }
    if changed && !propagate_single_space_bits(
        kb, &mut product.verified_pos, &mut product.verified_neg, &mut product.conds, axioms,
    ) {
        return false;
    }
    requirements.iter().any(|&(pi, positive)| {
        has_bit(if positive { &product.verified_neg } else { &product.verified_pos }, pi)
    })
}

struct ProverState<'a> {
    kb: &'a KbIndex,
    budget: SearchBudget,
    deadline: Deadline,
    nodes_visited: usize,
    /// Cache for context-free (`env.spaces.is_empty()` at base axioms) signed atomic proofs.
    atom_cache: std::collections::HashMap<(Atom, bool), Option<ProofNode>>,
    /// Cache of pre-interned single-space `DpllEnv`s at base axioms so multi-conjunct
    /// checks on a constructed space build the SAT slice ONCE!
    space_env_cache: std::collections::HashMap<SpaceExpr, DpllEnv>,
    /// Axiom count at the root `prove` call (disables cache when `OrGuarded` adds inline axioms).
    base_axiom_count: Option<usize>,
    /// True inside an `OrGuarded` branch where extra guard assumptions have been added to `env`.
    in_guarded_branch: bool,
    /// Optional whitelist of named spaces (used in axiom-sweep regimes without new theorems
    /// so we never re-test ZFC spaces that already failed under the base axioms).
    allowed_named_spaces: Option<HashSet<String>>,
    /// When set during base prove, records forced `(known_true, known_false)` bitsets for failed
    /// context-free atomic and universal QF checks so `only_imps_changed` sweep regimes can skip
    /// unaffected subproblems.
    record_forced: Option<&'a mut BaseForcedCache>,
    /// When set during an `only_imps_changed` sweep regime, skips checks whose base
    /// forced bitsets / total SAT model already satisfy every delta implication.
    delta_prune: Option<(
        &'a BaseForcedCache,
        &'a [CompiledDeltaImp],
        &'a HashSet<usize>,
    )>,
}

impl<'a> ProverState<'a> {
    fn new(kb: &'a KbIndex, budget: SearchBudget, deadline: Deadline) -> Self {
        Self {
            kb,
            budget,
            deadline,
            nodes_visited: 0,
            atom_cache: std::collections::HashMap::new(),
            space_env_cache: std::collections::HashMap::new(),
            base_axiom_count: None,
            in_guarded_branch: false,
            allowed_named_spaces: None,
            record_forced: None,
            delta_prune: None,
        }
    }

    /// [`Self::prove`] for best-effort work: `Err(())` if the deadline stopped the search before
    /// it found a proof (the deadline is the only source of errors in `prove`).
    fn prove_or_time_out(&mut self, env: &DpllEnv, goal: &Formula) -> Result<Option<ProofNode>, ()> {
        self.prove(env, goal, &[], &[]).map_err(|_| ())
    }

    fn with_allowed_spaces(mut self, allowed: HashSet<String>) -> Self {
        self.allowed_named_spaces = Some(allowed);
        self
    }

    fn with_record_forced(mut self, sink: &'a mut BaseForcedCache) -> Self {
        self.record_forced = Some(sink);
        self
    }

    fn with_delta_prune(
        mut self,
        base_models: &'a BaseForcedCache,
        delta_imps: &'a [CompiledDeltaImp],
        changed_spaces: &'a HashSet<usize>,
    ) -> Self {
        self.delta_prune = Some((base_models, delta_imps, changed_spaces));
        self
    }

    fn prove(
        &mut self,
        env: &DpllEnv,
        goal: &Formula,
        bound_spaces: &[String],
        bound_cards: &[String],
    ) -> Result<Option<ProofNode>, String> {
        self.deadline.check()?;
        if self.nodes_visited >= self.budget.max_prover_nodes {
            return Ok(None);
        }
        self.nodes_visited += 1;
        if self.base_axiom_count.is_none() {
            self.base_axiom_count = Some(env.axioms.len());
        }

        match goal {
            Formula::True => Ok(Some(ProofNode::Trivial)),
            Formula::False => {
                let mut check = env.clone();
                if let Err(c) = check.check_consistency_ok(self.kb) {
                    Ok(Some(proof_from_contradiction("false".to_string(), &c, self.kb)))
                } else {
                    Ok(None)
                }
            }
            Formula::And(items) => {
                // Fail-fast evaluation order (recursive over nested `And`s from `Implies(And(..), B).negate_nnf()`):
                // check fast-to-fail relational/family/axiom/cardinal/nat atoms BEFORE expensive DPLL property checks,
                // while preserving original `items` order in `AndIntro`!
                let mut order: Vec<usize> = (0..items.len()).collect();
                order.sort_by_key(|&idx| and_priority(&items[idx]));
                let mut subproofs: Vec<Option<ProofNode>> = vec![None; items.len()];
                for idx in order {
                    let Some(p) = self.prove(env, &items[idx], bound_spaces, bound_cards)? else {
                        return Ok(None);
                    };
                    subproofs[idx] = Some(p);
                }
                Ok(Some(ProofNode::AndIntro {
                    items: subproofs.into_iter().map(|p| p.unwrap()).collect(),
                }))
            }
            Formula::Or(items) => {
                // Fast path for quantifier-free disjunctions: check `env ∧ ¬(A ∨ B ∨ ...) ⊢ False`
                // directly in DPLL(T)! This handles `compact(x) & t2(x) -> normal(x)` (which in NNF
                // is `~compact(x) | ~t2(x) | normal(x)`) in ONE single DPLL(T) call!
                let mut tried_qf_dpll = false;
                if !goal.has_quantifiers() && !formula_has_axiom(goal) {
                    tried_qf_dpll = true;
                    if let Some(p) = self.prove_qf_by_dpll_cached(env, goal) {
                        return Ok(Some(p));
                    }
                    self.deadline.check()?;
                }
                // Try proving any individual branch directly (e.g. `∃ x. P(x) ∨ Q` or positive relation).
                // Skip duplicate branches and skip pure DPLL-only branches if `prove_qf_by_dpll` on the
                // whole disjunction already failed (since `env ∧ ¬(A ∨ B)` SAT implies `env ∧ ¬A` SAT!).
                let mut seen_items: HashSet<&Formula> = HashSet::new();
                for (i, item) in items.iter().enumerate() {
                    if !seen_items.insert(item) {
                        continue;
                    }
                    if tried_qf_dpll
                        && !item.has_quantifiers()
                        && !formula_has_direct_positive_rule(item)
                    {
                        continue;
                    }
                    if let Some(p) = self.prove(env, item, bound_spaces, bound_cards)? {
                        return Ok(Some(ProofNode::OrIntro {
                            branch: i,
                            total: items.len(),
                            inner: Box::new(p),
                        }));
                    }
                }
                // Guarded disjunction / implication:
                // 1) `¬Guard ∨ QuantifiedConcl` (e.g. `compact(x) -> exists(y, ...)`), OR
                // 2) `¬Guard ∨ PositiveRelationalAtom` where the guard can actually enable a proof
                //    (e.g. `compact(x) & metrizable(x) & ~empty(x) -> surjects(cantor-set, x)`).
                let is_guarded_target = |f: &Formula| -> bool {
                    if f.has_quantifiers() {
                        return true;
                    }
                    match f {
                        Formula::Atom(Atom::NatCmp { .. }) => true,
                        Formula::Atom(Atom::Surjects { .. }) => true,
                        Formula::Atom(Atom::Embeds { .. }) => true,
                        Formula::Atom(Atom::Homeo { .. }) => true,
                        Formula::And(_) => true,
                        _ => false,
                    }
                };
                if items.len() == 2 {
                    for target_idx in [1usize, 0usize] {
                        let guard_idx = 1 - target_idx;
                        if (is_guarded_target(&items[target_idx])
                            || formula_has_axiom(&items[guard_idx]))
                            && !items[guard_idx].has_quantifiers()
                        {
                            self.deadline.check()?;
                            let mut extended = env.clone();
                            let neg_g = items[guard_idx].negate_nnf();
                            extended.assert_qf_nnf(&neg_g, self.kb, false);
                            if let Err(c) = extended.check_consistency_ok(self.kb) {
                                return Ok(Some(proof_from_contradiction(
                                    goal.to_string(),
                                    &c,
                                    self.kb,
                                )));
                            }
                            let prev_guarded = self.in_guarded_branch;
                            self.in_guarded_branch = true;
                            let sub = self.prove(&extended, &items[target_idx], bound_spaces, bound_cards);
                            self.in_guarded_branch = prev_guarded;
                            if let Some(p) = sub? {
                                return Ok(Some(ProofNode::OrGuarded {
                                    branch: target_idx,
                                    total: 2,
                                    inner: Box::new(p),
                                }));
                            }
                        }
                    }
                }
                // Guarded arbitrary-product preservation:
                // `forall(x in f, Guard(x)) -> P(prod(f))` (in NNF: `exists(x in f, ~Guard(x)) | P(prod(f))`).
                if items.len() == 2 {
                    for target_idx in [1usize, 0usize] {
                        let guard_idx = 1 - target_idx;
                        if let (
                            Formula::MemberQuant {
                                quant: Quantifier::Exists,
                                var: mem_var,
                                family: fam_a,
                                body: neg_guard,
                            },
                            Formula::Atom(Atom::Prop {
                                prop,
                                space: SpaceExpr::IndexedProd { family: fam_b },
                            }),
                        ) = (&items[guard_idx], &items[target_idx])
                        {
                            if fam_a == fam_b {
                                if let Some(p) = self.prove_family_product_preservation(
                                    env,
                                    fam_a,
                                    mem_var,
                                    neg_guard,
                                    prop,
                                ) {
                                    return Ok(Some(p));
                                }
                            }
                        }
                    }
                }
                Ok(None)
            }
            Formula::MemberQuant { .. } => Ok(None),
            Formula::Quant {
                quant: Quantifier::Forall,
                var,
                sort,
                body,
            } => {
                let mut next_env = env.clone();
                let mut next_spaces = bound_spaces.to_vec();
                let mut next_cards = bound_cards.to_vec();
                match sort {
                    Sort::Space => {
                        next_env.intern_space(&SpaceExpr::Var { name: var.clone() }, self.kb);
                        next_spaces.push(var.clone());
                    }
                    Sort::Card | Sort::Ord => {
                        next_cards.push(var.clone());
                    }
                    Sort::Nat | Sort::Family => {}
                }
                let Some(inner) = self.prove(&next_env, body, &next_spaces, &next_cards)? else {
                    return Ok(None);
                };
                Ok(Some(ProofNode::ForallIntro {
                    var: var.clone(),
                    sort: *sort,
                    body: Box::new(inner),
                }))
            }
            Formula::Quant {
                quant: Quantifier::Exists,
                var,
                sort: Sort::Space,
                body,
            } => {
                // Fast reflexive diagonal shortcut for `exists(x, exists(y, inner))`:
                // try `x = y` first so `P(x) & Q(y) & R(x, y)` intersects both bitmasks in O(1)!
                if let Formula::Quant {
                    quant: Quantifier::Exists,
                    var: var2,
                    sort: Sort::Space,
                    body: inner_body,
                } = body.as_ref()
                {
                    if var2 != var {
                        let diag_body = subst_space_formula(
                            inner_body,
                            var2,
                            &SpaceExpr::Var { name: var.clone() },
                        );
                        if !has_irreflexive_top_conjunct(&diag_body) {
                            let mut diag_cands = generate_space_candidates(
                                env,
                                var,
                                &diag_body,
                                bound_spaces,
                                bound_cards,
                                self.kb,
                                self.budget,
                                self.deadline,
                                self.allowed_named_spaces.as_ref(),
                            )?;
                            if let Some(ref allowed) = self.allowed_named_spaces {
                                diag_cands.retain(|c| match c {
                                    SpaceExpr::Named { id } => allowed.contains(id),
                                    _ => true,
                                });
                            }
                            for cand in diag_cands.into_iter().take(16) {
                                self.deadline.check()?;
                                if self.nodes_visited >= self.budget.max_prover_nodes {
                                    break;
                                }
                                let inst = subst_space_formula(&diag_body, var, &cand);
                                if let Some(sub) = self.prove(env, &inst, bound_spaces, bound_cards)? {
                                    return Ok(Some(ProofNode::ExistsSpace {
                                        var: var.clone(),
                                        witness: cand.clone(),
                                        body: Box::new(ProofNode::ExistsSpace {
                                            var: var2.clone(),
                                            witness: cand,
                                            body: Box::new(sub),
                                        }),
                                    }));
                                }
                            }
                        }
                    }
                }

                // For `exists(x, exists(y, inner))`, cap outer candidates and pick the better order first
                // (e.g. if `surjects(x, y)` or `embeds(y, x)` appears, solve `y` first so `x` can use
                // `discrete-spaces(|y|)` or `uniform-cone(y)` / `closed-extension(y)`!).
                if let Formula::Quant {
                    quant: Quantifier::Exists,
                    var: var2,
                    sort: Sort::Space,
                    body: inner_body,
                } = body.as_ref()
                {
                    if var2 != var {
                        let mut inner_budget = self.budget;
                        let cap2 = if formula_has_op_on_var(inner_body, var)
                            || formula_has_op_on_var(inner_body, var2)
                        {
                            3
                        } else {
                            6
                        };
                        inner_budget.max_candidates_per_var =
                            inner_budget.max_candidates_per_var.min(cap2);
                        inner_budget.max_construction_depth = if cap2 <= 3 {
                            0
                        } else {
                            inner_budget.max_construction_depth.min(1)
                        };
                        let power_link = detect_power_homeo_vars(inner_body, var, var2);
                        let prefer_y_first = match power_link {
                            Some((base_is_second, _)) => base_is_second,
                            None => prefers_second_var_first(inner_body, var, var2),
                        };
                        let orders: Vec<bool> = match power_link {
                            Some((base_is_second, _)) => vec![base_is_second],
                            None if cap2 <= 3 => vec![prefer_y_first],
                            None => {
                                if prefer_y_first {
                                    vec![true, false]
                                } else {
                                    vec![false, true]
                                }
                            }
                        };
                        let mut seen_pairs: HashSet<(SpaceExpr, SpaceExpr)> = HashSet::new();
                        for swapped in orders {
                            if self.nodes_visited >= self.budget.max_prover_nodes {
                                break;
                            }
                            if !swapped {
                                let mut cands1 = if let Some((false, _)) = power_link {
                                    find_power_base_candidates(
                                        env,
                                        var,
                                        var2,
                                        inner_body,
                                        self.kb,
                                    )
                                } else {
                                    Vec::new()
                                };
                                for c in generate_space_candidates(
                                    env,
                                    var,
                                    body,
                                    bound_spaces,
                                    bound_cards,
                                    self.kb,
                                    inner_budget,
                                    self.deadline,
                                    None,
                                )? {
                                    if !cands1.contains(&c) {
                                        cands1.push(c);
                                    }
                                }
                                let mut nested_budget = inner_budget;
                                nested_budget.max_construction_depth = 0;
                                for cand1 in cands1.into_iter().take(12) {
                                    self.deadline.check()?;
                                    if self.nodes_visited >= self.budget.max_prover_nodes {
                                        break;
                                    }
                                    let cand1_allowed = self.allowed_named_spaces.as_ref().map_or(
                                        true,
                                        |allowed| match &cand1 {
                                            SpaceExpr::Named { id } => allowed.contains(id),
                                            _ => true,
                                        },
                                    );
                                    let inst_x = subst_space_formula(inner_body, var, &cand1);
                                    let cands2 = generate_space_candidates(
                                        env,
                                        var2,
                                        &inst_x,
                                        bound_spaces,
                                        bound_cards,
                                        self.kb,
                                        nested_budget,
                                        self.deadline,
                                        if cand1_allowed {
                                            None
                                        } else {
                                            self.allowed_named_spaces.as_ref()
                                        },
                                    )?;
                                    for cand2 in cands2.into_iter().take(12) {
                                        if !cand1_allowed {
                                            if let Some(ref allowed) = self.allowed_named_spaces {
                                                if let SpaceExpr::Named { id } = &cand2 {
                                                    if !allowed.contains(id) {
                                                        continue;
                                                    }
                                                }
                                            }
                                        }
                                        if !seen_pairs.insert((cand1.clone(), cand2.clone())) {
                                            continue;
                                        }
                                        self.deadline.check()?;
                                        if self.nodes_visited >= self.budget.max_prover_nodes {
                                            break;
                                        }
                                        let inst_xy =
                                            subst_space_formula(&inst_x, var2, &cand2);
                                        if let Some(sub) = self.prove(
                                            env,
                                            &inst_xy,
                                            bound_spaces,
                                            bound_cards,
                                        )? {
                                            return Ok(Some(ProofNode::ExistsSpace {
                                                var: var.clone(),
                                                witness: cand1,
                                                body: Box::new(ProofNode::ExistsSpace {
                                                    var: var2.clone(),
                                                    witness: cand2,
                                                    body: Box::new(sub),
                                                }),
                                            }));
                                        }
                                    }
                                }
                            } else {
                                let mut cands2 = if let Some((true, _)) = power_link {
                                    find_power_base_candidates(
                                        env,
                                        var2,
                                        var,
                                        inner_body,
                                        self.kb,
                                    )
                                } else {
                                    Vec::new()
                                };
                                for c in generate_space_candidates(
                                    env,
                                    var2,
                                    inner_body,
                                    bound_spaces,
                                    bound_cards,
                                    self.kb,
                                    inner_budget,
                                    self.deadline,
                                    None,
                                )? {
                                    if !cands2.contains(&c) {
                                        cands2.push(c);
                                    }
                                }
                                let mut nested_budget = inner_budget;
                                nested_budget.max_construction_depth = 0;
                                for cand2 in cands2.into_iter().take(12) {
                                    self.deadline.check()?;
                                    if self.nodes_visited >= self.budget.max_prover_nodes {
                                        break;
                                    }
                                    let cand2_allowed = self.allowed_named_spaces.as_ref().map_or(
                                        true,
                                        |allowed| match &cand2 {
                                            SpaceExpr::Named { id } => allowed.contains(id),
                                            _ => true,
                                        },
                                    );
                                    let inst_y = subst_space_formula(inner_body, var2, &cand2);
                                    let cands1 = generate_space_candidates(
                                        env,
                                        var,
                                        &inst_y,
                                        bound_spaces,
                                        bound_cards,
                                        self.kb,
                                        nested_budget,
                                        self.deadline,
                                        if cand2_allowed {
                                            None
                                        } else {
                                            self.allowed_named_spaces.as_ref()
                                        },
                                    )?;
                                    for cand1 in cands1.into_iter().take(12) {
                                        if !cand2_allowed {
                                            if let Some(ref allowed) = self.allowed_named_spaces {
                                                if let SpaceExpr::Named { id } = &cand1 {
                                                    if !allowed.contains(id) {
                                                        continue;
                                                    }
                                                }
                                            }
                                        }
                                        if !seen_pairs.insert((cand1.clone(), cand2.clone())) {
                                            continue;
                                        }
                                        self.deadline.check()?;
                                        if self.nodes_visited >= self.budget.max_prover_nodes {
                                            break;
                                        }
                                        let inst_xy = subst_space_formula(&inst_y, var, &cand1);
                                        if let Some(sub) = self.prove(
                                            env,
                                            &inst_xy,
                                            bound_spaces,
                                            bound_cards,
                                        )? {
                                            return Ok(Some(ProofNode::ExistsSpace {
                                                var: var.clone(),
                                                witness: cand1,
                                                body: Box::new(ProofNode::ExistsSpace {
                                                    var: var2.clone(),
                                                    witness: cand2,
                                                    body: Box::new(sub),
                                                }),
                                            }));
                                        }
                                    }
                                }
                            }
                        }
                        return Ok(None);
                    }
                }

                // Distribute small disjunctions out of `exists(x, A & (B1 | ... | Bk))` (e.g. from
                // negating `forall(x, A -> (C1 & ... & Ck))`) so each branch gets full bitmask
                // pruning and targeted construction search instead of brute-forcing unfiltered spaces.
                if let Some(branches) = split_exists_disjunction(body) {
                    for branch in branches {
                        self.deadline.check()?;
                        let branch_q = Formula::Quant {
                            quant: Quantifier::Exists,
                            var: var.clone(),
                            sort: Sort::Space,
                            body: Box::new(branch),
                        };
                        if let Some(ProofNode::ExistsSpace { witness, .. }) =
                            self.prove(env, &branch_q, bound_spaces, bound_cards)?
                        {
                            let inst = subst_space_formula(body, var, &witness);
                            if let Some(sub) = self.prove(env, &inst, bound_spaces, bound_cards)? {
                                return Ok(Some(ProofNode::ExistsSpace {
                                    var: var.clone(),
                                    witness,
                                    body: Box::new(sub),
                                }));
                            }
                        }
                    }
                    return Ok(None);
                }

                let has_inner_forall = has_quantifier(body, Quantifier::Forall);
                let has_op_on_var = formula_has_op_on_var(body, var);
                let inside_forall = !bound_spaces.is_empty();
                let mut cand_budget = self.budget;
                if has_inner_forall {
                    cand_budget.max_candidates_per_var = cand_budget.max_candidates_per_var.min(3);
                } else if inside_forall {
                    cand_budget.max_candidates_per_var = cand_budget.max_candidates_per_var.min(12);
                    cand_budget.max_construction_depth = 0;
                } else if has_op_on_var {
                    cand_budget.max_candidates_per_var = cand_budget.max_candidates_per_var.min(6);
                }
                let mut candidates = generate_space_candidates(
                    env,
                    var,
                    body,
                    bound_spaces,
                    bound_cards,
                    self.kb,
                    cand_budget,
                    self.deadline,
                    self.allowed_named_spaces.as_ref(),
                )?;
                if let Some(ref allowed) = self.allowed_named_spaces {
                    candidates.retain(|c| match c {
                        SpaceExpr::Named { id } => allowed.contains(id),
                        _ => true,
                    });
                }
                // A constructed witness can require a long transfer proof through
                // several factors. For a conjunction prefer a named witness with
                // recorded proofs of every literal, keeping the other candidates
                // available if proving that witness fails.
                let first_is_construction = matches!(candidates.first(),
                    Some(SpaceExpr::Named { id }) if self.kb.space_idx.get(id)
                        .is_some_and(|&si| self.kb.kb.spaces[si].construction.is_some()));
                if first_is_construction && !inside_forall && matches!(body.as_ref(), Formula::And(_)) {
                    let mut parts = Vec::new();
                    flatten_and_conjuncts(body, &mut parts);
                    let literals: Option<Vec<_>> = parts.iter()
                        .map(|part| exact_prop_lit_for_var(var, part, self.kb))
                        .collect();
                    if let Some(lits) = literals {
                        let kb = self.kb;
                        let direct = candidates.iter().position(|candidate| {
                            let SpaceExpr::Named { id } = candidate else { return false };
                            let Some(&si) = kb.space_idx.get(id) else { return false };
                            let sp = &kb.kb.spaces[si];
                            sp.requires.is_empty() && lits.iter().all(|&(pi, value)| {
                                sp.facts.iter().any(|fact| {
                                    fact.direct && fact.value == value
                                        && fact.property == kb.kb.properties[pi].id
                                })
                            })
                        });
                        if let Some(i) = direct {
                            candidates[..=i].rotate_right(1);
                        }
                    }
                }
                if inside_forall && !has_inner_forall {
                    let mut named_kept = 0usize;
                    let mut struct_kept = 0usize;
                    candidates.retain(|c| match c {
                        SpaceExpr::Named { .. } => {
                            if named_kept < 2 {
                                named_kept += 1;
                                true
                            } else {
                                false
                            }
                        }
                        _ => {
                            if struct_kept < 12 {
                                struct_kept += 1;
                                true
                            } else {
                                false
                            }
                        }
                    });
                }
                let outer_cap = if has_inner_forall {
                    3
                } else if inside_forall {
                    candidates.len()
                } else if has_op_on_var {
                    6
                } else {
                    candidates.len()
                };
                for cand in candidates.into_iter().take(outer_cap) {
                    self.deadline.check()?;
                    if self.nodes_visited >= self.budget.max_prover_nodes {
                        break;
                    }
                    let inst = subst_space_formula(body, var, &cand);
                    if let Some(sub) = self.prove(env, &inst, bound_spaces, bound_cards)? {
                        return Ok(Some(ProofNode::ExistsSpace {
                            var: var.clone(),
                            witness: cand,
                            body: Box::new(sub),
                        }));
                    }
                }
                Ok(None)
            }
            Formula::Quant {
                quant: Quantifier::Exists,
                var,
                sort: Sort::Card | Sort::Ord,
                body,
            } => {
                let mut candidates = extract_card_eq_hints(var, body, self.kb);
                for c in generate_card_candidates(bound_cards, bound_spaces) {
                    if !candidates.contains(&c) {
                        candidates.push(c);
                    }
                }
                for cand in candidates {
                    self.deadline.check()?;
                    if self.nodes_visited >= self.budget.max_prover_nodes {
                        break;
                    }
                    let inst = subst_card_formula(body, var, &cand);
                    if let Some(sub) = self.prove(env, &inst, bound_spaces, bound_cards)? {
                        return Ok(Some(ProofNode::ExistsCard {
                            var: var.clone(),
                            witness: cand,
                            body: Box::new(sub),
                        }));
                    }
                }
                Ok(None)
            }
            Formula::Quant {
                quant: Quantifier::Exists,
                var,
                sort: Sort::Nat,
                body,
            } => {
                // Direct bridge: `exists(n : nat, dim(x) <= n)` holds iff `finite-dimensional(x)`!
                if let Formula::Atom(Atom::NatCmp {
                    left: NatExpr::Func { func, space },
                    op: CmpOp::Le,
                    right: NatExpr::Var { name },
                }) = body.as_ref()
                {
                    if func == "dim" && name == var {
                        let fd_atom = Atom::Prop {
                            prop: "finite-dimensional".to_string(),
                            space: (**space).clone(),
                        };
                        if let Some(fd_proof) = self.prove_signed_atom(env, &fd_atom, true) {
                            let sp_lean = crate::proof::render_space_lean(space, self.kb);
                            return Ok(Some(ProofNode::WithLemmas {
                                lemmas: vec![LocalLemma {
                                    formula: Formula::Atom(fd_atom),
                                    is_class: true,
                                    proof: fd_proof,
                                }],
                                body: Box::new(ProofNode::DirectAtom {
                                    atom: goal.to_string(),
                                    english: format!(
                                        "{} is finite-dimensional, hence has finite covering dimension ≤ n for some n ∈ ℕ.",
                                        render_space_english(space, self.kb)
                                    ),
                                    lean_term: format!(
                                        "(@TopologyByExample.FiniteDimensionalSpace.out ({sp_lean}) _ inferInstance)"
                                    ),
                                    imports: vec![
                                        "TopologyByExample.Theorems.PolishSpacesProperties".to_string(),
                                    ],
                                    cited_theorems: Vec::new(),
                                    cited_spaces: Vec::new(),
                                }),
                            }));
                        }
                    }
                }
                for n in [0u64, 1, 2, 3] {
                    self.deadline.check()?;
                    if self.nodes_visited >= self.budget.max_prover_nodes {
                        break;
                    }
                    let witness = NatExpr::Lit { value: n };
                    let inst = subst_nat_formula(body, var, &witness);
                    if let Some(sub) = self.prove(env, &inst, bound_spaces, bound_cards)? {
                        return Ok(Some(ProofNode::ExistsNat {
                            var: var.clone(),
                            witness,
                            body: Box::new(sub),
                        }));
                    }
                }
                Ok(None)
            }
            Formula::Quant {
                quant: Quantifier::Exists,
                var,
                sort: Sort::Family,
                body,
            } => {
                // Witness an existential family `∃ f : family, ...` by a constant countable family
                // `ℕ → X` (whose Tychonoff product is definitionally `countable-power(X)`!).
                let mut cands: Vec<SpaceExpr> = Vec::new();
                let mut seen: HashSet<String> = HashSet::new();
                // Prioritize classic non-productive counterexample seeds (`sorgenfrey-line`,
                // `real-line`, `unit-interval`, `first-uncountable-ordinal`, `finite-discrete`, ...)
                // when they satisfy the member hypothesis, before falling back to generic candidates.
                let priority_seeds = [
                    "sorgenfrey-line",
                    "real-line",
                    "unit-interval",
                    "first-uncountable-ordinal",
                    "finite-discrete",
                    "discrete-naturals",
                ];
                if let Some((mem_var, mem_body)) = find_member_forall_body(body, var) {
                    let (req_pos, req_neg, _, _, _) =
                        extract_var_hints(env, mem_var, mem_body, self.kb);
                    for seed in priority_seeds {
                        if let Some(&si) = self.kb.space_idx.get(seed) {
                            let sp_pos = &self.kb.space_pos_bits[si];
                            let sp_neg = &self.kb.space_neg_bits[si];
                            let ok = (0..self.kb.prop_words).all(|w| {
                                (sp_pos[w] & req_pos[w]) == req_pos[w]
                                    && (sp_neg[w] & req_neg[w]) == req_neg[w]
                            });
                            if ok && seen.insert(seed.to_string()) {
                                cands.push(SpaceExpr::Named {
                                    id: seed.to_string(),
                                });
                            }
                        }
                    }
                    let mut c_budget = self.budget;
                    c_budget.max_candidates_per_var = c_budget.max_candidates_per_var.min(6);
                    c_budget.max_construction_depth = 0;
                    let found = generate_space_candidates(
                        env,
                        mem_var,
                        mem_body,
                        bound_spaces,
                        bound_cards,
                        self.kb,
                        c_budget,
                        self.deadline,
                        self.allowed_named_spaces.as_ref(),
                    )?;
                    for c in found {
                        if let SpaceExpr::Named { ref id } = c {
                            if seen.insert(id.clone()) {
                                cands.push(c);
                            }
                        }
                    }
                } else {
                    for seed in priority_seeds {
                        if self.kb.space_idx.contains_key(seed) && seen.insert(seed.to_string()) {
                            cands.push(SpaceExpr::Named {
                                id: seed.to_string(),
                            });
                        }
                    }
                }
                if let Some(ref allowed) = self.allowed_named_spaces {
                    cands.retain(|c| match c {
                        SpaceExpr::Named { id } => allowed.contains(id),
                        _ => true,
                    });
                }
                // Try constant families indexed by:
                // 1) `2` (`member^2 ≃ₜ member × member`, e.g. Sorgenfrey plane refutes normal/paracompact/Lindelof)
                // 2) `ℕ` (`countable-power(member)`, e.g. `ℝ^ℕ` refutes locally-compact)
                // 3) `aleph_1` (`member^aleph_1`, e.g. `I^aleph_1` refutes metrizable / first-countable)
                // 4) `c` (`member^c`)
                let mut index_variants: [Option<CardExpr>; 4] = [
                    Some(CardExpr::Nat { value: 2 }),
                    None,
                    Some(CardExpr::Const {
                        id: "aleph1".to_string(),
                    }),
                    Some(CardExpr::Const {
                        id: "c".to_string(),
                    }),
                ];
                // Finite products preserve local compactness and metrizability,
                // and countable products still preserve metrizability and first
                // countability. Try the first plausible counterexample size first.
                let mut parts = Vec::new();
                flatten_and_conjuncts(body, &mut parts);
                let product_requirements: Vec<_> = parts.iter().filter_map(|&part| {
                    let (atom, positive) = match part {
                        Formula::Not(inner) => (inner.as_ref(), false),
                        _ => (part, true),
                    };
                    let Formula::Atom(Atom::Prop {
                        prop, space: SpaceExpr::IndexedProd { family },
                    }) = atom else { return None };
                    if family != var {
                        return None;
                    }
                    Some((*self.kb.prop_idx.get(prop)?, positive))
                }).collect();
                for part in parts {
                    let Formula::Not(inner) = part else { continue };
                    if let Formula::Atom(Atom::Prop {
                        prop,
                        space: SpaceExpr::IndexedProd { family },
                    }) = inner.as_ref() {
                        if family == var {
                            match prop.as_str() {
                                "locally-compact" => index_variants[..2].rotate_right(1),
                                "metrizable" | "first-countable" => index_variants[..3].rotate_right(1),
                                _ => continue,
                            }
                            break;
                        }
                    }
                }
                let family_members: Vec<SpaceExpr> = cands.into_iter().take(5).collect();
                for idx_exp in index_variants {
                    for member in &family_members {
                        self.deadline.check()?;
                        if self.nodes_visited >= self.budget.max_prover_nodes {
                            break;
                        }
                        if constant_product_conflicts(
                            self.kb, &env.axioms, member, idx_exp.as_ref(), &product_requirements,
                        ) {
                            continue;
                        }
                        let prod = match &idx_exp {
                            None => SpaceExpr::Op {
                                op: "countable-power".to_string(),
                                args: vec![member.clone()],
                            },
                            Some(exp) => SpaceExpr::Power {
                                base: Box::new(member.clone()),
                                exp: Box::new(exp.clone()),
                            },
                        };
                        let inst = subst_family_const_formula(body, var, member, &prod);
                        if let Some(sub) = self.prove(env, &inst, bound_spaces, bound_cards)? {
                            return Ok(Some(ProofNode::ExistsConstFamily {
                                var: var.clone(),
                                index_exp: idx_exp,
                                member: member.clone(),
                                prod,
                                body: Box::new(sub),
                            }));
                        }
                    }
                }
                Ok(None)
            }
            Formula::Atom(atom) => Ok(self.prove_signed_atom_cached(env, atom, true)),
            Formula::Not(inner) => {
                if let Formula::Atom(atom) = inner.as_ref() {
                    Ok(self.prove_signed_atom_cached(env, atom, false))
                } else {
                    self.prove(env, &goal.to_nnf(), bound_spaces, bound_cards)
                }
            }
            Formula::Implies(_, _) | Formula::Iff(_, _) => {
                self.prove(env, &goal.to_nnf(), bound_spaces, bound_cards)
            }
        }
    }

    fn prove_qf_by_dpll_recording(
        &self,
        env: &DpllEnv,
        goal: &Formula,
        record: bool,
    ) -> (Option<ProofNode>, Option<BaseForcedModel>) {
        let mut check = env.clone();
        let neg = goal.negate_nnf();
        check.assert_qf_nnf(&neg, self.kb, true);
        if record {
            match check.check_consistency_known_with_model(self.kb) {
                Err(c) => (Some(proof_from_contradiction(goal.to_string(), &c, self.kb)), None),
                Ok((kt, kf, verified_model)) => {
                    let mut named_spaces = Vec::new();
                    for node in &check.spaces {
                        if let Some(ref sid) = node.named_id {
                            if let Some(&si) = self.kb.space_idx.get(sid) {
                                named_spaces.push(si);
                            }
                        }
                    }
                    let bm = BaseForcedModel {
                        named_spaces,
                        space_bits: kt.into_iter().zip(kf).collect(),
                        verified_model,
                    };
                    (None, Some(bm))
                }
            }
        } else {
            match check.check_consistency_ok(self.kb) {
                Err(c) => (Some(proof_from_contradiction(goal.to_string(), &c, self.kb)), None),
                Ok(_) => (None, None),
            }
        }
    }

    fn prove_qf_by_dpll(&self, env: &DpllEnv, goal: &Formula) -> Option<ProofNode> {
        self.prove_qf_by_dpll_recording(env, goal, false).0
    }

    fn prove_qf_by_dpll_cached(&mut self, env: &DpllEnv, goal: &Formula) -> Option<ProofNode> {
        let pure_skolem = !self.in_guarded_branch
            && !env.has_query_assumptions
            && env.nat_assumptions.is_empty()
            && Some(env.axioms.len()) == self.base_axiom_count;
        if pure_skolem {
            if let Some((base_models, delta_imps, changed_spaces)) = self.delta_prune {
                if let Some(bm) = base_models.qf.get(goal) {
                    if delta_imps_satisfied_by_forced(bm, delta_imps, changed_spaces) {
                        return None;
                    }
                }
            }
            let do_record = self.record_forced.is_some();
            let (res, recorded_bm) = self.prove_qf_by_dpll_recording(env, goal, do_record);
            if let (None, Some(bm)) = (&res, recorded_bm) {
                if let Some(ref mut sink) = self.record_forced {
                    sink.qf.insert(goal.clone(), bm);
                }
            }
            return res;
        }
        self.prove_qf_by_dpll_recording(env, goal, false).0
    }

    fn prove_signed_atom_cached(
        &mut self,
        env: &DpllEnv,
        atom: &Atom,
        positive: bool,
    ) -> Option<ProofNode> {
        if env.spaces.is_empty()
            && env.nat_assumptions.is_empty()
            && Some(env.axioms.len()) == self.base_axiom_count
        {
            let key = (atom.clone(), positive);
            if let Some(cached) = self.atom_cache.get(&key) {
                return cached.clone();
            }
            if let Some((base_models, delta_imps, changed_spaces)) = self.delta_prune {
                if let Some(bm) = base_models.atoms.get(&key) {
                    if delta_imps_satisfied_by_forced(bm, delta_imps, changed_spaces) {
                        self.atom_cache.insert(key, None);
                        return None;
                    }
                }
            }
            // Reuse a pre-interned DpllEnv for single-space property/cond atoms so checking
            // 6 properties of a constructed space (e.g. `franklin-rajagopalan-power`) builds
            // the SAT solver ONCE instead of 6 times!
            let do_record = self.record_forced.is_some();
            let (res, recorded_bm) = match atom {
                Atom::Prop { prop, space } => {
                    if let Some(direct) = self.try_direct_space_fact(env, prop, space, positive, atom) {
                        (Some(direct), None)
                    } else {
                        self.space_env_cache.entry(space.clone()).or_insert_with(|| {
                            let mut e = env.clone();
                            e.intern_space(space, self.kb);
                            e
                        });
                        let cached_env = &self.space_env_cache[space];
                        self.prove_signed_atom_with_record(cached_env, atom, positive, do_record)
                    }
                }
                Atom::Cond { space, .. } => {
                    self.space_env_cache.entry(space.clone()).or_insert_with(|| {
                        let mut e = env.clone();
                        e.intern_space(space, self.kb);
                        e
                    });
                    let cached_env = &self.space_env_cache[space];
                    self.prove_signed_atom_with_record(cached_env, atom, positive, do_record)
                }
                Atom::CardCmp { left, right, .. } => {
                    let mut single_space: Option<&SpaceExpr> = None;
                    let mut only_one = true;
                    fn visit_card<'a>(
                        e: &'a CardExpr,
                        slot: &mut Option<&'a SpaceExpr>,
                        ok: &mut bool,
                    ) {
                        match e {
                            CardExpr::Func { space, .. } => {
                                if let Some(prev) = *slot {
                                    if *prev != **space {
                                        *ok = false;
                                    }
                                } else {
                                    *slot = Some(space);
                                }
                            }
                            CardExpr::Pow { base, exp } => {
                                visit_card(base, slot, ok);
                                visit_card(exp, slot, ok);
                            }
                            CardExpr::Mul { left, right }
                            | CardExpr::Max { left, right }
                            | CardExpr::Min { left, right } => {
                                visit_card(left, slot, ok);
                                visit_card(right, slot, ok);
                            }
                            CardExpr::Succ { inner } => {
                                visit_card(inner, slot, ok);
                            }
                            CardExpr::Const { .. } | CardExpr::Var { .. } | CardExpr::Nat { .. } => {}
                        }
                    }
                    visit_card(left, &mut single_space, &mut only_one);
                    visit_card(right, &mut single_space, &mut only_one);
                    if only_one {
                        if let Some(space) = single_space {
                            self.space_env_cache.entry(space.clone()).or_insert_with(|| {
                                let mut e = env.clone();
                                e.intern_space(space, self.kb);
                                e
                            });
                            let cached_env = &self.space_env_cache[space];
                            self.prove_signed_atom_with_record(cached_env, atom, positive, do_record)
                        } else {
                            self.prove_signed_atom_with_record(env, atom, positive, do_record)
                        }
                    } else {
                        self.prove_signed_atom_with_record(env, atom, positive, do_record)
                    }
                }
                _ => self.prove_signed_atom_with_record(env, atom, positive, do_record),
            };
            if let (None, Some(bm)) = (&res, recorded_bm) {
                if let Some(ref mut sink) = self.record_forced {
                    sink.atoms.insert(key.clone(), bm);
                }
            }
            self.atom_cache.insert(key, res.clone());
            res
        } else {
            self.prove_signed_atom(env, atom, positive)
        }
    }

    fn try_direct_space_fact(
        &self,
        env: &DpllEnv,
        prop: &str,
        space: &SpaceExpr,
        positive: bool,
        atom: &Atom,
    ) -> Option<ProofNode> {
        let SpaceExpr::Named { id } = space else {
            return None;
        };
        let &si = self.kb.space_idx.get(id)?;
        let sp = &self.kb.kb.spaces[si];
        if !sp.requires.iter().all(|r| env.axioms.contains(r)) {
            return None;
        }
        let fact = sp
            .facts
            .iter()
            .find(|f| f.property == *prop && f.value == positive)?;
        let raw = fact
            .lean_expr
            .as_ref()
            .or(fact.lean_proof.as_ref())
            .or(fact.lean.as_ref())?;
        let lean_term = if raw == "instance" {
            "inferInstance".to_string()
        } else {
            raw.clone()
        };
        let mut imports = sp.lean_modules.clone();
        imports.extend(fact.lean_modules.iter().cloned());
        if let Some(ref m) = sp.lean_module {
            imports.push(m.clone());
        }
        if let Some(&pi) = self.kb.prop_idx.get(prop) {
            imports.extend(self.kb.kb.properties[pi].lean_modules.iter().cloned());
        }
        Some(ProofNode::DirectAtom {
            atom: atom.to_string(),
            english: format!(
                "{} {}.",
                space_subject(self.kb, id),
                property_phrase(self.kb, prop, positive)
            ),
            lean_term,
            imports,
            cited_theorems: Vec::new(),
            cited_spaces: vec![id.clone()],
        })
    }

    fn prove_signed_atom(&self, env: &DpllEnv, atom: &Atom, positive: bool) -> Option<ProofNode> {
        self.prove_signed_atom_with_record(env, atom, positive, false).0
    }

    /// Fast direct/bailout rules for `prove_signed_atom_with_record`.
    /// Returns `Some(res)` if decided without running general DPLL(T), or `None` to run DPLL(T).
    fn prove_signed_atom_fast(&self, env: &DpllEnv, atom: &Atom, positive: bool) -> Option<Option<ProofNode>> {
        // 0. Fast reflexivity / irreflexivity shortcut for `CardCmp` with identical sides.
        if let Atom::CardCmp { left, op, right } = atom {
            if left == right {
                let eff = if positive { *op } else { op.negate() };
                match eff {
                    CmpOp::Eq => {
                        return Some(Some(ProofNode::DirectAtom {
                            atom: format!("{left} = {right}"),
                            english: format!("{left} = {right} holds by reflexivity."),
                            lean_term: "rfl".to_string(),
                            imports: Vec::new(),
                            cited_theorems: Vec::new(),
                            cited_spaces: Vec::new(),
                        }));
                    }
                    CmpOp::Le | CmpOp::Ge => {
                        return Some(Some(ProofNode::DirectAtom {
                            atom: format!("{left} {} {right}", eff.symbol()),
                            english: format!("{left} {} {right} holds by reflexivity.", eff.symbol()),
                            lean_term: "le_rfl".to_string(),
                            imports: Vec::new(),
                            cited_theorems: Vec::new(),
                            cited_spaces: Vec::new(),
                        }));
                    }
                    CmpOp::Lt | CmpOp::Gt | CmpOp::Ne if !env.has_query_assumptions => {
                        return Some(None);
                    }
                    _ => {}
                }
            }
        }

        // No surjection from the empty space reaches a nonempty target.
        if let Atom::Surjects { source, target, quals } = atom {
            if !positive && *quals == MapQuals::CONTINUOUS
                && matches!(source, SpaceExpr::Named { .. })
                && render_space_lean(source, self.kb) == "Empty"
            {
                let nonempty = Formula::Not(Box::new(Formula::Atom(Atom::Prop {
                    prop: "empty-space-property".to_string(),
                    space: target.clone(),
                })));
                if self.kb.prop_idx.contains_key("empty-space-property") {
                    if let Some(proof) = self.prove_qf_by_dpll(env, &nonempty) {
                        let ty = render_space_lean(target, self.kb);
                        return Some(Some(ProofNode::WithLemmas {
                            lemmas: vec![LocalLemma { formula: nonempty, is_class: false, proof }],
                            body: Box::new(ProofNode::DirectAtom {
                                atom: format!("~({atom})"),
                                english: "The image of the empty space is empty.".into(),
                                lean_term: format!("by\nrintro ⟨f, _, hs⟩\nhave : IsEmpty ({ty}) := ⟨fun y ↦ isEmptyElim (hs y).choose⟩\ncontradiction"),
                                imports: vec![], cited_theorems: vec![], cited_spaces: vec![],
                            }),
                        }));
                    }
                }
            }
        }

        // 1. Direct witness rules for positive relations & family membership!
        if positive {
            match atom {
                Atom::InFamily {
                    space,
                    family,
                    conditions,
                } => {
                    if let Some(p) = self.prove_in_family(space, family, conditions) {
                        return Some(Some(p));
                    }
                }
                Atom::Embeds {
                    source,
                    target,
                    quals,
                } => {
                    if let Some(p) = self.prove_embeds(env, source, target, *quals) {
                        return Some(Some(p));
                    }
                }
                Atom::Surjects {
                    source,
                    target,
                    quals,
                } => {
                    if let Some(p) = self.prove_surjects(env, source, target, *quals) {
                        return Some(Some(p));
                    }
                }
                Atom::Homeo { left, right } => {
                    if let Some(p) = self.prove_homeo(env, left, right, atom) {
                        return Some(Some(p));
                    }
                }
                Atom::NatCmp { left, op, right } => {
                    if let Some(p) = self.prove_nat_cmp(env, left, *op, right) {
                        return Some(Some(p));
                    }
                }
                Atom::Axiom { id } => {
                    if let Some(p) = self.prove_axiom_lit(env, id, true) {
                        return Some(Some(p));
                    }
                }
                _ => {}
            }
        } else if let Atom::NatCmp { left, op, right } = atom {
            if let Some(p) = self.prove_nat_cmp(env, left, op.negate(), right) {
                return Some(Some(p));
            }
        } else if let Atom::Axiom { id } = atom {
            if let Some(p) = self.prove_axiom_lit(env, id, false) {
                return Some(Some(p));
            }
        }

        // 2. Direct single-space fact shortcut ONLY when an actual direct Lean proof is recorded
        //    on the space (derived facts fall through to DPLL so they get full Lean derivations!).
        if let Atom::Prop { prop, space } = atom {
            if let Some(direct) = self.try_direct_space_fact(env, prop, space, positive, atom) {
                return Some(Some(direct));
            }
        }

        // 3. Fast bailout: positive relational/family atoms cannot be proved by DPLL contradiction
        //    unless `env` carries query assumptions that might already be inconsistent.
        if positive
            && matches!(
                atom,
                Atom::Embeds { .. }
                    | Atom::Surjects { .. }
                    | Atom::Homeo { .. }
                    | Atom::InFamily { .. }
            )
            && !env.has_query_assumptions
        {
            return Some(None);
        }
        None
    }

    fn prove_signed_atom_with_record(
        &self,
        env: &DpllEnv,
        atom: &Atom,
        positive: bool,
        record: bool,
    ) -> (Option<ProofNode>, Option<BaseForcedModel>) {
        if let Some(decided) = self.prove_signed_atom_fast(env, atom, positive) {
            return (decided, None);
        }
        // 4. General DPLL(T) check (`env ∧ ¬(signed atom) ⊢ False`):
        //    Handles derived facts, operator transfers, relational transfers, cardinal bounds,
        //    and negated relations (e.g. `~(omega_1 embeds in metrizable)` via hereditary metrizability!).
        let goal_f = if positive {
            Formula::Atom(atom.clone())
        } else {
            Formula::Not(Box::new(Formula::Atom(atom.clone())))
        };
        self.prove_qf_by_dpll_recording(env, &goal_f, record)
    }

    /// Prove a natural-number / covering-dimension comparison `left op right`.
    fn prove_nat_cmp(
        &self,
        env: &DpllEnv,
        left: &NatExpr,
        op: CmpOp,
        right: &NatExpr,
    ) -> Option<ProofNode> {
        if left == right && matches!(op, CmpOp::Eq | CmpOp::Le | CmpOp::Ge) {
            return Some(ProofNode::DirectAtom {
                atom: format!("{left} {} {right}", op.symbol()),
                english: format!("{left} {} {right} holds by reflexivity.", op.symbol()),
                lean_term: "le_rfl".to_string(),
                imports: Vec::new(),
                cited_theorems: Vec::new(),
                cited_spaces: Vec::new(),
            });
        }
        if let (NatExpr::Lit { value: a }, NatExpr::Lit { value: b }) = (left, right) {
            let ok = match op {
                CmpOp::Eq => a == b,
                CmpOp::Ne => a != b,
                CmpOp::Lt => a < b,
                CmpOp::Le => a <= b,
                CmpOp::Gt => a > b,
                CmpOp::Ge => a >= b,
            };
            if ok {
                return Some(ProofNode::DirectAtom {
                    atom: format!("{a} {} {b}", op.symbol()),
                    english: format!("{a} {} {b} holds by arithmetic.", op.symbol()),
                    lean_term: "(by omega)".to_string(),
                    imports: Vec::new(),
                    cited_theorems: Vec::new(),
                    cited_spaces: Vec::new(),
                });
            }
        }
        if let NatExpr::Func { func, space } = left {
            if func == "dim" {
                let sp_lean = crate::proof::render_space_lean(space, self.kb);
                if matches!((op, right), (CmpOp::Lt, NatExpr::Inf)) {
                    return self.prove_signed_atom(
                        env,
                        &Atom::Prop {
                            prop: "finite-dimensional".to_string(),
                            space: (**space).clone(),
                        },
                        true,
                    );
                }
                if matches!((op, right), (CmpOp::Eq | CmpOp::Ge, NatExpr::Inf)) {
                    return self.prove_signed_atom(
                        env,
                        &Atom::Prop {
                            prop: "finite-dimensional".to_string(),
                            space: (**space).clone(),
                        },
                        false,
                    );
                }
                if op == CmpOp::Gt && matches!(right, NatExpr::Lit { .. } | NatExpr::Var { .. }) {
                    let nfd_atom = Atom::Prop {
                        prop: "finite-dimensional".to_string(),
                        space: (**space).clone(),
                    };
                    if let Some(nfd_proof) = self.prove_signed_atom(env, &nfd_atom, false) {
                        let r_lean = crate::proof::render_nat_expr_lean(right);
                        return Some(ProofNode::WithLemmas {
                            lemmas: vec![LocalLemma {
                                formula: Formula::Not(Box::new(Formula::Atom(nfd_atom))),
                                is_class: false,
                                proof: nfd_proof,
                            }],
                            body: Box::new(ProofNode::DirectAtom {
                                atom: format!("dim({space}) > {right}"),
                                english: format!(
                                    "{} is not finite-dimensional, so dim({}) > {right}.",
                                    render_space_english(space, self.kb),
                                    render_space_english(space, self.kb)
                                ),
                                lean_term: format!(
                                    "(fun hd : TopologyByExample.CoveringDimLe ({sp_lean}) ({r_lean}) => _lem0 ⟨⟨{r_lean}, hd⟩⟩)"
                                ),
                                imports: vec![
                                    "TopologyByExample.Theorems.PolishSpacesProperties".to_string(),
                                ],
                                cited_theorems: Vec::new(),
                                cited_spaces: Vec::new(),
                            }),
                        });
                    }
                }
                let target_bound: Option<&NatExpr> = match (op, right) {
                    (CmpOp::Le, NatExpr::Lit { .. } | NatExpr::Var { .. }) => Some(right),
                    (CmpOp::Eq, NatExpr::Lit { value: 0 }) => Some(right),
                    _ => None,
                };
                if let Some(bound) = target_bound {
                    // An unconstrained skolem variable cannot satisfy `empty`, `subsingleton`, or `dim-at-most-one`.
                    if matches!(space.as_ref(), SpaceExpr::Var { .. }) && !env.has_query_assumptions {
                        return None;
                    }
                    let named_can_have = |prop_id: &str| -> bool {
                        if let SpaceExpr::Named { id } = space.as_ref() {
                            if let (Some(&si), Some(&pi)) =
                                (self.kb.space_idx.get(id), self.kb.prop_idx.get(prop_id))
                            {
                                return (self.kb.space_neg_bits[si][pi / 64] & (1u64 << (pi % 64)))
                                    == 0;
                            }
                        }
                        true
                    };
                    let r_lean = crate::proof::render_nat_expr_lean(bound);
                    for (prop_id, lemma_name) in [
                        (
                            "empty-space-property",
                            "TopologyByExample.PolishSpaces.coveringDimLe_of_isEmpty",
                        ),
                        (
                            "subsingleton",
                            "TopologyByExample.PolishSpaces.coveringDimLe_of_subsingleton",
                        ),
                    ] {
                        if !named_can_have(prop_id) {
                            continue;
                        }
                        let patom = Atom::Prop {
                            prop: prop_id.to_string(),
                            space: (**space).clone(),
                        };
                        if let Some(p_proof) = self.prove_signed_atom(env, &patom, true) {
                            return Some(ProofNode::WithLemmas {
                                lemmas: vec![LocalLemma {
                                    formula: Formula::Atom(patom),
                                    is_class: true,
                                    proof: p_proof,
                                }],
                                body: Box::new(ProofNode::DirectAtom {
                                    atom: format!("dim({space}) <= {bound}"),
                                    english: format!(
                                        "{} satisfies {prop_id}, hence has covering dimension ≤ {bound}.",
                                        render_space_english(space, self.kb)
                                    ),
                                    lean_term: format!("({lemma_name} ({r_lean}))"),
                                    imports: vec![
                                        "TopologyByExample.Theorems.PolishSpacesCore".to_string(),
                                        "TopologyByExample.Theorems.PolishSpacesProperties".to_string(),
                                    ],
                                    cited_theorems: Vec::new(),
                                    cited_spaces: Vec::new(),
                                }),
                            });
                        }
                    }
                    if let NatExpr::Lit { value: k } = bound {
                        if *k >= 1 && named_can_have("dim-at-most-one") {
                            let d1_atom = Atom::Prop {
                                prop: "dim-at-most-one".to_string(),
                                space: (**space).clone(),
                            };
                            if let Some(d1_proof) = self.prove_signed_atom(env, &d1_atom, true) {
                                return Some(ProofNode::WithLemmas {
                                    lemmas: vec![LocalLemma {
                                        formula: Formula::Atom(d1_atom),
                                        is_class: true,
                                        proof: d1_proof,
                                    }],
                                    body: Box::new(ProofNode::DirectAtom {
                                        atom: format!("dim({space}) <= {k}"),
                                        english: format!(
                                            "{} has covering dimension at most 1, hence at most {k}.",
                                            render_space_english(space, self.kb)
                                        ),
                                        lean_term: format!(
                                            "(TopologyByExample.CoveringDimLe.mono (@TopologyByExample.DimAtMostOneSpace.out ({sp_lean}) _ inferInstance) (by omega))"
                                        ),
                                        imports: vec![
                                            "TopologyByExample.Theorems.PolishSpacesProperties".to_string(),
                                        ],
                                        cited_theorems: Vec::new(),
                                        cited_spaces: Vec::new(),
                                    }),
                                });
                            }
                        }
                    }
                }
            }
        }
        None
    }

    /// Prove `left ~= right` via reflexivity, structural power identities (`X^0 ≃ₜ 1`, `X^1 ≃ₜ X`,
    /// `X^2 ≃ₜ X × X`, `X^aleph_0 ≃ₜ (ℕ → X)`), or an assumed homeomorphism in `env.rels.homeos`.
    fn prove_universal_relation(
        &self,
        env: &DpllEnv,
        relation: &str,
        embed_quals: EmbedQuals,
        map_quals: MapQuals,
        universal_expr: &SpaceExpr,
        target_expr: &SpaceExpr,
    ) -> Option<ProofNode> {
        use crate::kb::UniversalSpacePattern;

        fn base_matches(expr: &SpaceExpr, spec: &str) -> bool {
            if let Some(id) = spec.strip_prefix("named:") {
                matches!(expr, SpaceExpr::Named { id: eid } if eid == id)
            } else if spec == "discrete:2" {
                matches!(
                    expr,
                    SpaceExpr::Family { family, args }
                        if family == "discrete-spaces"
                            && args.len() == 1
                            && matches!(args[0], CardExpr::Nat { value: 2 })
                )
            } else {
                false
            }
        }

        for law in &self.kb.kb.universal_relations {
            if law.relation != relation {
                continue;
            }
            if relation == "surjects" && !law.map_quals.close().entails(map_quals.close()) {
                continue;
            }

            let exp_opt: Option<CardExpr> = match &law.universal_space {
                UniversalSpacePattern::Named { id } => {
                    if !matches!(universal_expr, SpaceExpr::Named { id: uid } if uid == id) {
                        continue;
                    }
                    None
                }
                UniversalSpacePattern::Power { base } => match universal_expr {
                    SpaceExpr::Power { base: b, exp } if base_matches(b, base) => {
                        Some((**exp).clone())
                    }
                    _ => continue,
                },
                UniversalSpacePattern::CountablePower { base } => match universal_expr {
                    SpaceExpr::Op { op, args }
                        if op == "countable-power"
                            && args.len() == 1
                            && base_matches(&args[0], base) =>
                    {
                        None
                    }
                    _ => continue,
                },
                UniversalSpacePattern::DiscreteParam => match universal_expr {
                    SpaceExpr::Family { family, args }
                        if family == "discrete-spaces" && args.len() == 1 =>
                    {
                        Some(args[0].clone())
                    }
                    _ => continue,
                },
            };

            // Fast bitset reject when `target_expr` is a concrete named space.
            if let SpaceExpr::Named { id } = target_expr {
                if let Some(&si) = self.kb.space_idx.get(id) {
                    let mut fast_ok = true;
                    for p in &law.required_props {
                        if let Some(&pi) = self.kb.prop_idx.get(p) {
                            if (self.kb.space_pos_bits[si][pi / 64] & (1u64 << (pi % 64))) == 0 {
                                fast_ok = false;
                                break;
                            }
                        } else {
                            fast_ok = false;
                            break;
                        }
                    }
                    if !fast_ok {
                        continue;
                    }
                }
            }

            let mut probe = env.clone();
            let t_id = probe.intern_space(target_expr, self.kb);
            let Ok(known) = probe.check_consistency_bits(self.kb) else {
                continue;
            };
            if !law.required_props.iter().all(|p| {
                self.kb
                    .prop_idx
                    .get(p)
                    .is_some_and(|&pi| (known[t_id][pi / 64] >> (pi % 64)) & 1 != 0)
            }) {
                continue;
            }

            // Fast cardinal check before proving individual sub-lemmas.
            let card_goal: Option<Formula> = if let (Some(ref func), Some(ref bound_spec)) =
                (&law.card_func, &law.card_bound)
            {
                let bound_expr = if bound_spec == "exp" {
                    let Some(ref e) = exp_opt else {
                        continue;
                    };
                    e.clone()
                } else {
                    CardExpr::Const {
                        id: bound_spec.clone(),
                    }
                };
                let lhs_expr = CardExpr::Func {
                    func: func.clone(),
                    space: Box::new(target_expr.clone()),
                };
                let nl = probe.intern_card_expr(&lhs_expr, self.kb);
                let nr = probe.intern_card_expr(&bound_expr, self.kb);
                if !probe.cards.is_le(nl, nr) {
                    continue;
                }
                Some(Formula::Atom(Atom::CardCmp {
                    left: lhs_expr,
                    op: CmpOp::Le,
                    right: bound_expr,
                }))
            } else {
                None
            };

            let mut lemmas: Vec<LocalLemma> = Vec::new();
            let mut all_proved = true;
            for p in &law.required_props {
                let f = Formula::Atom(Atom::Prop {
                    prop: p.clone(),
                    space: target_expr.clone(),
                });
                let is_class = self
                    .kb
                    .prop_idx
                    .get(p)
                    .is_some_and(|&pi| self.kb.kb.properties[pi].is_class);
                if let Some(pf) = self.prove_qf_by_dpll(&probe, &f) {
                    lemmas.push(LocalLemma {
                        formula: f,
                        is_class,
                        proof: pf,
                    });
                } else {
                    all_proved = false;
                    break;
                }
            }
            if !all_proved {
                continue;
            }
            for c in &law.required_conds {
                let f = Formula::Atom(Atom::Cond {
                    cond: c.clone(),
                    space: target_expr.clone(),
                });
                let is_class = self
                    .kb
                    .cond_idx
                    .get(c)
                    .is_some_and(|&ci| self.kb.kb.conditions[ci].is_class);
                // When proving `nonempty`, prefer direct `~empty-space-property` -> `not_isEmpty_iff.mp`
                // so we never take a multi-theorem detour when `~empty-space-property` is already known!
                let direct_nonempty = if c == "nonempty" {
                    let f_not_empty = Formula::Not(Box::new(Formula::Atom(Atom::Prop {
                        prop: "empty-space-property".to_string(),
                        space: target_expr.clone(),
                    })));
                    self.prove_qf_by_dpll(&probe, &f_not_empty).map(|pf_ne| {
                        ProofNode::WithLemmas {
                            lemmas: vec![LocalLemma {
                                formula: f_not_empty,
                                is_class: false,
                                proof: pf_ne,
                            }],
                            body: Box::new(ProofNode::DirectAtom {
                                atom: format!("nonempty({target_expr})"),
                                english: format!(
                                    "{} is nonempty (not empty).",
                                    render_space_english(target_expr, self.kb)
                                ),
                                lean_term: "not_isEmpty_iff.mp _lem0".to_string(),
                                imports: Vec::new(),
                                cited_theorems: Vec::new(),
                                cited_spaces: Vec::new(),
                            }),
                        }
                    })
                } else {
                    None
                };
                if let Some(pf) = direct_nonempty.or_else(|| self.prove_qf_by_dpll(&probe, &f)) {
                    lemmas.push(LocalLemma {
                        formula: f,
                        is_class,
                        proof: pf,
                    });
                } else {
                    all_proved = false;
                    break;
                }
            }
            if !all_proved {
                continue;
            }

            let mut card_lem_idx: Option<usize> = None;
            if let Some(f_card) = card_goal {
                if let Some(pf) = self.prove_qf_by_dpll(&probe, &f_card) {
                    card_lem_idx = Some(lemmas.len());
                    lemmas.push(LocalLemma {
                        formula: f_card,
                        is_class: false,
                        proof: pf,
                    });
                } else {
                    continue;
                }
            }

            let target_lean = crate::proof::render_space_lean(target_expr, self.kb);
            let mut lean_term = law.lean_term.replace("{target}", &target_lean);
            if let Some(ref e) = exp_opt {
                let exp_lean = crate::proof::render_card_lean(e, self.kb);
                let exp_carrier = crate::proof::render_card_carrier_lean(e, self.kb);
                lean_term = lean_term
                    .replace("{exp}", &exp_lean)
                    .replace("{exp_carrier}", &exp_carrier);
            }
            if let Some(idx) = card_lem_idx {
                lean_term = lean_term
                    .replace("{hcard}", &format!("exact _lem{idx}"))
                    .replace("{hcard_ident}", &format!("_lem{idx}"));
            }

            let mut imports = Vec::new();
            if !law.lean_module.is_empty() {
                imports.push(law.lean_module.clone());
            }
            let mut cited_theorems = Vec::new();
            if let Some(ref tid) = law.theorem_id {
                cited_theorems.push(tid.clone());
            }
            let mut cited_spaces = Vec::new();
            if let SpaceExpr::Named { id } = universal_expr {
                cited_spaces.push(id.clone());
            }
            let atom = if relation == "embeds" {
                Atom::Embeds {
                    source: target_expr.clone(), target: universal_expr.clone(), quals: law.embed_quals,
                }.to_string()
            } else {
                format!("{target_expr} is continuous image of {universal_expr}")
            };
            let english = format!(
                "By universality ({}): {}.",
                render_space_english(universal_expr, self.kb),
                law.desc
            );
            let body = ProofNode::DirectAtom {
                atom,
                english,
                lean_term,
                imports,
                cited_theorems,
                cited_spaces,
            };
            let proof = if lemmas.is_empty() {
                body
            } else {
                ProofNode::WithLemmas { lemmas, body: Box::new(body) }
            };
            if relation == "embeds" {
                if let Some(proof) = self.adapt_embedding(
                    env, target_expr, universal_expr, law.embed_quals, embed_quals, proof,
                ) {
                    return Some(proof);
                }
                continue;
            }
            return Some(proof);
        }
        None
    }

    fn prove_homeo(
        &self,
        env: &DpllEnv,
        left: &SpaceExpr,
        right: &SpaceExpr,
        atom: &Atom,
    ) -> Option<ProofNode> {
        if left == right {
            return Some(ProofNode::DirectAtom {
                atom: atom.to_string(),
                english: format!(
                    "{} is homeomorphic to itself (identity).",
                    render_space_english(left, self.kb)
                ),
                lean_term: "⟨Homeomorph.refl _⟩".to_string(),
                imports: Vec::new(),
                cited_theorems: Vec::new(),
                cited_spaces: Vec::new(),
            });
        }
        let match_power_equiv = |p: &SpaceExpr, e: &SpaceExpr| -> Option<PowerEquivKind> {
            let SpaceExpr::Power { base, exp } = p else {
                return None;
            };
            match exp.as_ref() {
                CardExpr::Nat { value: 0 } => {
                    matches!(e, SpaceExpr::Named { id } if id == "one-point-space")
                        .then_some(PowerEquivKind::ZeroToUnit)
                }
                CardExpr::Const { id } if id == "zero" => {
                    matches!(e, SpaceExpr::Named { id } if id == "one-point-space")
                        .then_some(PowerEquivKind::ZeroToUnit)
                }
                CardExpr::Nat { value: 1 } => (e == base.as_ref()).then_some(PowerEquivKind::OneToBase),
                CardExpr::Const { id } if id == "one" => {
                    (e == base.as_ref()).then_some(PowerEquivKind::OneToBase)
                }
                CardExpr::Nat { value: 2 } => {
                    let direct = matches!(e, SpaceExpr::Op { op, args } if op == "product" && args.len() == 2 && args[0] == **base && args[1] == **base);
                    let named_sq = match (base.as_ref(), e) {
                        (SpaceExpr::Named { id: base_id }, SpaceExpr::Named { id: sp_id }) => {
                            self.kb.space_idx.get(sp_id).is_some_and(|&si| {
                                let sp = &self.kb.kb.spaces[si];
                                sp.construction.as_ref().is_some_and(|c| {
                                    c.operator == "product"
                                        && c.args.len() == 2
                                        && c.args[0] == *base_id
                                        && c.args[1] == *base_id
                                }) && sp.lean_type.as_deref()
                                    == self
                                        .kb
                                        .space_idx
                                        .get(base_id)
                                        .and_then(|&bi| self.kb.kb.spaces[bi].lean_type.as_deref())
                                        .map(|bt| format!("{bt} × {bt}"))
                                        .as_deref()
                            })
                        }
                        _ => false,
                    };
                    (direct || named_sq).then_some(PowerEquivKind::TwoToProd)
                }
                CardExpr::Const { id } if id == "aleph0" => {
                    let direct = matches!(e, SpaceExpr::Op { op, args } if op == "countable-power" && args.len() == 1 && args[0] == **base);
                    let named_cp = match (base.as_ref(), e) {
                        (SpaceExpr::Named { id: base_id }, SpaceExpr::Named { id: sp_id }) => {
                            self.kb.space_idx.get(sp_id).is_some_and(|&si| {
                                let sp = &self.kb.kb.spaces[si];
                                sp.construction.as_ref().is_some_and(|c| {
                                    c.operator == "countable-power"
                                        && c.args.len() == 1
                                        && c.args[0] == *base_id
                                }) && sp.lean_type.as_deref()
                                    == self
                                        .kb
                                        .space_idx
                                        .get(base_id)
                                        .and_then(|&bi| self.kb.kb.spaces[bi].lean_type.as_deref())
                                        .map(|bt| format!("ℕ → {bt}"))
                                        .as_deref()
                            })
                        }
                        _ => false,
                    };
                    (direct || named_cp).then_some(PowerEquivKind::Aleph0ToCountablePower)
                }
                _ => None,
            }
        };
        if let Some((kind, p_expr, e_expr, flipped)) = match_power_equiv(left, right)
            .map(|k| (k, left, right, false))
            .or_else(|| match_power_equiv(right, left).map(|k| (k, right, left, true)))
        {
            let p_lean = render_space_lean(p_expr, self.kb);
            let e_lean = render_space_lean(e_expr, self.kb);
            let mut lines = power_equiv_lean_lines(kind, &p_lean, &e_lean, p_expr, self.kb);
            lines.push(if flipped {
                "exact ⟨_e.symm⟩".to_string()
            } else {
                "exact ⟨_e⟩".to_string()
            });
            let lean_term = format!("by\n    {}", lines.join("\n    "));
            return Some(ProofNode::DirectAtom {
                atom: atom.to_string(),
                english: format!(
                    "{} is homeomorphic to {}.",
                    render_space_english(left, self.kb),
                    render_space_english(right, self.kb)
                ),
                lean_term,
                imports: Vec::new(),
                cited_theorems: Vec::new(),
                cited_spaces: Vec::new(),
            });
        }
        if let (Some(&a), Some(&b)) = (
            env.space_by_expr.get(left),
            env.space_by_expr.get(right),
        ) {
            if let Some(Some(deriv)) = env.rels.homeos.get(&(a, b)) {
                let english = format!(
                    "{} is homeomorphic to {} by the given relations.",
                    render_space_english(left, self.kb),
                    render_space_english(right, self.kb)
                );
                return self.prove_from_deriv(env, deriv, MapGoal::Homeo, atom.to_string(), english);
            }
        }
        None
    }

    /// Prove a goal about a map or homeomorphism from its derivation, with the properties
    /// and conditions that the derivation relies on proved first.
    fn prove_from_deriv(
        &self,
        env: &DpllEnv,
        deriv: &MapDeriv,
        goal: MapGoal,
        atom: String,
        english: String,
    ) -> Option<ProofNode> {
        let proof = crate::proof::map_goal_proof(deriv, goal, |id| env.space_lean(id, self.kb), self.kb)?;
        let mut lemmas = Vec::new();
        for guard in proof.guards {
            let space = env.spaces.get(guard.space)?.expr.clone();
            let formula = Formula::Atom(if guard.is_condition {
                Atom::Cond { cond: guard.name.to_string(), space }
            } else {
                Atom::Prop { prop: guard.name.to_string(), space }
            });
            let formula = if guard.positive { formula } else { Formula::Not(Box::new(formula)) };
            let proof = self.prove_qf_by_dpll(env, &formula)?;
            lemmas.push(LocalLemma { formula, is_class: false, proof });
        }
        let body = ProofNode::DirectAtom {
            atom,
            english,
            lean_term: proof.lean_term,
            imports: proof.modules,
            cited_theorems: proof.cited_theorems,
            cited_spaces: Vec::new(),
        };
        Some(if lemmas.is_empty() {
            body
        } else {
            ProofNode::WithLemmas { lemmas, body: Box::new(body) }
        })
    }

    /// Prove `forall(x in family, Guard(x)) -> prop(prod(family))` using Mathlib arbitrary-product
    /// preservation theorems (Tychonoff's theorem, `Pi.t2Space`, `Pi.connectedSpace`, etc.).
    fn prove_family_product_preservation(
        &self,
        env: &DpllEnv,
        family: &str,
        mem_var: &str,
        neg_guard: &Formula,
        prop: &str,
    ) -> Option<ProofNode> {
        let (english_rule, tactic_body, extra_imports): (&str, &str, Vec<&str>) = match prop {
            "compact" => (
                "Tychonoff's theorem (`Pi.compactSpace`): an arbitrary product of compact spaces is compact",
                "exact Pi.compactSpace",
                vec![],
            ),
            "t0" => (
                "an arbitrary product of T₀ spaces is T₀ (`Pi.instT0Space`)",
                "exact inferInstance",
                vec![],
            ),
            "t1" => (
                "an arbitrary product of T₁ spaces is T₁ (`Pi.t1Space`)",
                "exact inferInstance",
                vec![],
            ),
            "t2" => (
                "an arbitrary product of Hausdorff spaces is Hausdorff (`Pi.t2Space`)",
                "exact inferInstance",
                vec![],
            ),
            "regular" => (
                "an arbitrary product of regular spaces is regular (`Pi.regularSpace`)",
                "exact inferInstance",
                vec![],
            ),
            "completely-regular" => (
                "an arbitrary product of completely regular spaces is completely regular (`Pi.completelyRegularSpace`)",
                "exact inferInstance",
                vec![],
            ),
            "tychonoff-space" => (
                "an arbitrary product of Tychonoff spaces is Tychonoff",
                "exact ⟨inferInstance, inferInstance⟩",
                vec![],
            ),
            "connected" => (
                "an arbitrary product of connected spaces is connected (`Pi.connectedSpace`)",
                "exact inferInstance",
                vec![],
            ),
            "path-connected" => (
                "an arbitrary product of path-connected spaces is path-connected (`Pi.pathConnectedSpace`)",
                "exact inferInstance",
                vec![],
            ),
            "totally-disconnected" => (
                "an arbitrary product of totally disconnected spaces is totally disconnected (`Pi.totallyDisconnectedSpace`)",
                "exact inferInstance",
                vec![],
            ),
            "totally-separated" => (
                "an arbitrary product of totally separated spaces is totally separated (`Pi.totallySeparatedSpace`)",
                "exact inferInstance",
                vec![],
            ),
            _ => return None,
        };

        let guard = neg_guard.negate_nnf();
        if guard.has_quantifiers() {
            return None;
        }
        let mut check_env = env.clone();
        check_env.intern_space(
            &SpaceExpr::Var {
                name: mem_var.to_string(),
            },
            self.kb,
        );
        check_env.assert_qf_nnf(&guard, self.kb, false);
        let prop_goal = Atom::Prop {
            prop: prop.to_string(),
            space: SpaceExpr::Var {
                name: mem_var.to_string(),
            },
        };
        let _member_proof = self.prove_signed_atom(&check_env, &prop_goal, true)?;

        let lean_tactic = if prop == "tychonoff-space" {
            format!(
                "intro h_mem\n\
                 haveI : ∀ _i, CompletelyRegularSpace ({family} _i) := fun _i => (h_mem _i).1\n\
                 haveI : ∀ _i, T2Space ({family} _i) := fun _i => (h_mem _i).2\n\
                 {tactic_body}"
            )
        } else {
            let prop_lean_type = self
                .kb
                .prop_idx
                .get(prop)
                .and_then(|&pi| self.kb.kb.properties[pi].lean.as_ref())
                .map(|tmpl| tmpl.replace("X", &format!("({family} _i)")))
                .unwrap_or_else(|| format!("{prop} ({family} _i)"));
            format!(
                "intro h_mem\n\
                 haveI : ∀ _i, {prop_lean_type} := fun _i => by\n  \
                   have _hm := h_mem _i\n  \
                   first | exact _hm | exact inferInstance | tauto\n\
                 {tactic_body}"
            )
        };

        Some(ProofNode::FamilyProductPreservation {
            family: family.to_string(),
            prop_id: prop.to_string(),
            english: format!(
                "By {english_rule}, since every member of `{family}` satisfies `{prop}`."
            ),
            lean_tactic,
            imports: extra_imports.into_iter().map(|s| s.to_string()).collect(),
        })
    }

    fn prove_in_family(
        &self,
        space: &SpaceExpr,
        family: &str,
        conditions: &[String],
    ) -> Option<ProofNode> {
        match space {
            SpaceExpr::Family { family: f, .. } if f == family && conditions.is_empty() => {
                Some(ProofNode::DirectAtom {
                    atom: format!("{space} in {family}"),
                    english: format!("{space} is an instance of family `{family}`."),
                    lean_term: "inferInstance".to_string(),
                    imports: Vec::new(),
                    cited_theorems: Vec::new(),
                    cited_spaces: Vec::new(),
                })
            }
            SpaceExpr::Named { id } => {
                let &si = self.kb.space_idx.get(id)?;
                let sp = &self.kb.kb.spaces[si];
                if sp.family.as_deref() == Some(family)
                    && conditions.iter().all(|c| sp.family_hypothesis.contains(c))
                {
                    let mut imports = Vec::new();
                    if let Some(ref m) = sp.lean_module {
                        imports.push(m.clone());
                    }
                    return Some(ProofNode::DirectAtom {
                        atom: format!("{space} in {family}"),
                        english: format!(
                            "{} belongs to family `{family}`.",
                            space_subject(self.kb, id)
                        ),
                        lean_term: "inferInstance".to_string(),
                        imports,
                        cited_theorems: Vec::new(),
                        cited_spaces: vec![id.clone()],
                    });
                }
                None
            }
            _ => None,
        }
    }

    /// Project a proof of a particular embedding to exactly the fields requested by the
    /// query. A proof of "closed" has a different Lean type even from a proof of "bare".
    fn adapt_embedding(
        &self,
        env: &DpllEnv,
        source: &SpaceExpr,
        target: &SpaceExpr,
        supplied: EmbedQuals,
        wanted: EmbedQuals,
        proof: ProofNode,
    ) -> Option<ProofNode> {
        if supplied == wanted {
            return Some(proof);
        }
        if supplied.union(wanted).conflict().is_some() {
            return None;
        }
        let mut probe = env.clone();
        let s = probe.intern_space(source, self.kb);
        let t = probe.intern_space(target, self.kb);
        let mut deriv = Arc::new(MapDeriv::Given {
            source: s,
            target: t,
            shape: MapShape::Embedding(supplied),
        });
        if !supplied.entails(wanted) {
            let (yes, no) = probe.check_consistency_known(self.kb).ok()?;
            let has = |id: usize, name: &str, positive: bool| {
                let bits = if positive { &yes[id] } else { &no[id] };
                self.kb
                    .prop_idx
                    .get(name)
                    .is_some_and(|&i| bits[i / 64] >> (i % 64) & 1 != 0)
            };
            let mut q = supplied;
            if !q.closed && has(s, "compact", true) && has(t, "t2", true) {
                deriv = Arc::new(MapDeriv::CompactToT2(deriv));
                q.closed = true;
            }
            (deriv, q) = deriv.qualify(q, |g| has(g.space, g.name, g.positive));
            if !q.entails(wanted) {
                return None;
            }
        }
        let atom = |quals| Atom::Embeds {
            source: source.clone(),
            target: target.clone(),
            quals,
        };
        let body = self.prove_from_deriv(
            &probe,
            &deriv,
            MapGoal::Map(MapShape::Embedding(wanted)),
            atom(wanted).to_string(),
            format!("The same embedding shows that {}.", atom(wanted)),
        )?;
        let lemma = LocalLemma {
            formula: Formula::Atom(atom(supplied)),
            is_class: false,
            proof,
        };
        Some(ProofNode::WithLemmas {
            lemmas: vec![lemma],
            body: Box::new(body),
        })
    }

    fn prove_embeds(
        &self,
        env: &DpllEnv,
        source: &SpaceExpr,
        target: &SpaceExpr,
        quals: EmbedQuals,
    ) -> Option<ProofNode> {
        if quals.conflict().is_some() {
            return None;
        }
        let atom = |quals| {
            Atom::Embeds {
                source: source.clone(),
                target: target.clone(),
                quals,
            }
            .to_string()
        };
        if source == target {
            let supplied = if EmbedQuals::IDENTITY.entails(quals) {
                quals
            } else {
                EmbedQuals::IDENTITY
            };
            let proof = ProofNode::DirectAtom {
                atom: atom(supplied),
                english: format!(
                    "The identity embeds {} into itself.",
                    render_space_english(source, self.kb)
                ),
                lean_term: crate::proof::embed_refl_lean(supplied)?,
                imports: Vec::new(),
                cited_theorems: Vec::new(),
                cited_spaces: Vec::new(),
            };
            if let Some(p) = self.adapt_embedding(env, source, target, supplied, quals, proof) {
                return Some(p);
            }
        }

        // The empty image is clopen, nowhere dense and has compact closure. Whether it is
        // proper or dense depends on the target.
        let named_empty = matches!(source, SpaceExpr::Named { id } if id == "empty-space");
        let empty_assumption = if !named_empty
            && env.has_query_assumptions
            && matches!(source, SpaceExpr::Var { .. })
            && self.kb.prop_idx.contains_key("empty-space-property")
        {
            let formula = Formula::Atom(Atom::Prop {
                prop: "empty-space-property".to_string(),
                space: source.clone(),
            });
            self.prove_qf_by_dpll(env, &formula)
                .map(|proof| LocalLemma {
                    formula,
                    is_class: true,
                    proof,
                })
        } else {
            None
        };
        if named_empty || empty_assumption.is_some() {
            let mut proof = ProofNode::DirectAtom {
                atom: atom(EmbedQuals::EMPTY),
                english: format!(
                    "The empty space embeds as a clopen subspace of {}.",
                    render_space_english(target, self.kb)
                ),
                lean_term: "⟨isEmptyElim, ⟨Topology.IsEmbedding.of_subsingleton _, \
                    by rw [Set.range_eq_empty]; exact isClosed_empty⟩, Topology.IsOpenEmbedding.of_isEmpty _, \
                    by rw [Set.range_eq_empty]; exact isNowhereDense_empty, \
                    by rw [Set.range_eq_empty, closure_empty]; exact isCompact_empty⟩".into(),
                imports: vec!["Mathlib.Topology.GDelta.Basic".into()],
                cited_theorems: Vec::new(),
                cited_spaces: if named_empty { vec!["empty-space".to_string()] } else { Vec::new() },
            };
            if let Some(lemma) = empty_assumption {
                proof = ProofNode::WithLemmas {
                    lemmas: vec![lemma],
                    body: Box::new(proof),
                };
            }
            if let Some(p) =
                self.adapt_embedding(env, source, target, EmbedQuals::EMPTY, quals, proof)
            {
                return Some(p);
            }
        }

        if let SpaceExpr::Op { op, args } = target {
            for orel in &self.kb.kb.operator_relations {
                if orel.relation != "embeds"
                    || orel.operator != *op
                    || orel.embed_guard.is_some()
                    || args.get(orel.arg_index) != Some(source)
                    || !orel.embed_quals.entails(quals)
                {
                    continue;
                }
                if let Some(lean_term) = orel.embed_proof(quals) {
                    let imports = if orel.lean_module.is_empty() {
                        Vec::new()
                    } else {
                        vec![orel.lean_module.clone()]
                    };
                    return Some(ProofNode::DirectAtom {
                        atom: atom(quals),
                        english: format!(
                            "{} embeds into {} ({}).",
                            render_space_english(source, self.kb),
                            render_space_english(target, self.kb),
                            orel.desc
                        ),
                        lean_term: lean_term.to_string(),
                        imports,
                        cited_theorems: Vec::new(),
                        cited_spaces: Vec::new(),
                    });
                }
            }
        }

        if let (SpaceExpr::Named { id: sid }, SpaceExpr::Named { id: tid }) = (source, target) {
            for cr in &self.kb.kb.concrete_relations {
                if cr.source == *sid
                    && cr.target == *tid
                    && cr.embedding_endpoints(self.kb, &env.axioms).is_some()
                {
                    let proof = ProofNode::DirectAtom {
                        atom: atom(cr.embed_quals),
                        english: cr.note.clone(),
                        lean_term: cr.lean_proof.clone(),
                        imports: vec![cr.lean_module.clone()],
                        cited_theorems: vec![cr.id.clone()],
                        cited_spaces: vec![sid.clone(), tid.clone()],
                    };
                    if let Some(p) =
                        self.adapt_embedding(env, source, target, cr.embed_quals, quals, proof)
                    {
                        return Some(p);
                    }
                }
            }
        }

        if let Some(p) = self.prove_universal_relation(
            env,
            "embeds",
            quals,
            MapQuals::CONTINUOUS,
            target,
            source,
        ) {
            return Some(p);
        }

        // Assumptions, structural maps, upgrades and compositions are all replayed. A bare
        // lemma name from the graph would not be a proof of the requested existential.
        if env.rels.embeds.is_empty()
            && env.rels.homeos.is_empty()
            && !matches!(source, SpaceExpr::Op { .. })
            && !matches!(target, SpaceExpr::Op { .. })
        {
            return None;
        }
        let mut probe = env.clone();
        let s = probe.intern_space(source, self.kb);
        let t = probe.intern_space(target, self.kb);
        // A named map can be an intermediate step, for instance ℚ ↪ ℝ ↪ ℝ⁺. Keep
        // this local to the proof search and only use spaces already in the query.
        let endpoint = |id: &str| {
            probe
                .space_by_expr
                .get(&SpaceExpr::Named { id: id.to_string() })
                .copied()
        };
        for cr in &self.kb.kb.concrete_relations {
            if cr.embedding_endpoints(self.kb, &env.axioms).is_none() {
                continue;
            }
            if let (Some(a), Some(b)) = (endpoint(&cr.source), endpoint(&cr.target)) {
                let prov = RelProvenance::Concrete {
                    id: cr.id.clone(),
                    lean: cr.lean_proof.clone(),
                    module: cr.lean_module.clone(),
                };
                probe.rels.add_embed(a, b, cr.embed_quals, prov);
            }
        }
        let has_guarded = probe.spaces.iter().any(|s| {
            s.op.as_ref()
                .is_some_and(|(o, _)| self.kb.has_guarded_maps(o))
        });
        probe.rels.close(&[]);
        if !has_guarded && !probe.rels.embeds.contains_key(&(s, t)) {
            return None;
        }
        probe.check_consistency_ok(self.kb).ok()?;
        let edge = probe.rels.find_embed(s, t, quals)?;
        let english = match &edge.prov {
            RelProvenance::Structural { desc, .. } | RelProvenance::Upgrade { desc, .. } => {
                desc.clone()
            }
            RelProvenance::Composed { .. } => format!("By composition, {}.", atom(quals)),
            _ => format!("By the given relations, {}.", atom(quals)),
        };
        let goal = MapGoal::Map(MapShape::Embedding(quals));
        self.prove_from_deriv(&probe, &edge.deriv, goal, atom(quals), english)
    }

    fn prove_surjects(
        &self,
        env: &DpllEnv,
        source: &SpaceExpr,
        target: &SpaceExpr,
        quals: MapQuals,
    ) -> Option<ProofNode> {
        let quals = quals.close();

        // 1. Identity surjection.
        if source == target {
            return Some(ProofNode::DirectAtom {
                atom: format!("{target} is image of {source}"),
                english: format!(
                    "The identity is a homeomorphism (hence {} surjection) from {} onto itself.",
                    quals.label(),
                    render_space_english(source, self.kb)
                ),
                lean_term: crate::proof::surject_refl_lean(quals),
                imports: Vec::new(),
                cited_theorems: Vec::new(),
                cited_spaces: Vec::new(),
            });
        }

        // 1b. Assumed surjection in `env.rels` whose qualifiers entail `quals` (e.g. `proper => closed`).
        if let (Some(&sid), Some(&tid)) = (
            env.space_by_expr.get(source),
            env.space_by_expr.get(target),
        ) {
            if let Some(edge) = env.rels.find_surject(sid, tid, quals) {
                let english = format!(
                    "Follows from the assumed {} surjection from {} onto {} (since {} implies {}).",
                    edge.quals.label(),
                    render_space_english(source, self.kb),
                    render_space_english(target, self.kb),
                    edge.quals.label(),
                    quals.label()
                );
                let atom = format!("{target} is {} image of {source}", quals.label());
                let goal = MapGoal::Map(MapShape::Surjection(quals));
                if let Some(p) = self.prove_from_deriv(env, &edge.deriv, goal, atom, english) {
                    return Some(p);
                }
            }
        }

        // 2. Discrete space of equal size surjects continuously onto `target`!
        if quals == MapQuals::CONTINUOUS {
            if let SpaceExpr::Family { family, args } = source {
                if family == "discrete-spaces" {
                    if let Some(CardExpr::Func { func, space }) = args.first() {
                        if func == "size" && space.as_ref() == target {
                            return Some(ProofNode::DirectAtom {
                                atom: format!("{target} is continuous image of {source}"),
                                english: format!(
                                    "Every map from the discrete space on {} is continuous; the identity map surjects onto {}.",
                                    render_space_english(target, self.kb),
                                    render_space_english(target, self.kb)
                                ),
                                lean_term: "⟨id, continuous_of_discreteTopology, Function.surjective_id⟩".to_string(),
                                imports: Vec::new(),
                                cited_theorems: Vec::new(),
                                cited_spaces: Vec::new(),
                            });
                        }
                    }
                }
            }
        }

        // 2b. Declarative structural operator surjections (`kb.operator_relations`).
        if let SpaceExpr::Op { op, args } = source {
            let req = quals.close();
            for orel in &self.kb.kb.operator_relations {
                if orel.relation != "surjects" || orel.operator != *op {
                    continue;
                }
                if args.get(orel.arg_index) != Some(target) {
                    continue;
                }
                if !orel.map_quals.close().entails(req) {
                    continue;
                }
                let lean_opt = if req.open && !req.closed && !req.perfect {
                    orel.lean_open_proof.as_deref()
                } else if req.closed && !req.open && !req.perfect {
                    orel.lean_closed_proof.as_deref()
                } else if !req.open
                    && !req.closed
                    && !req.quotient
                    && !req.perfect
                    && !req.proper
                    && !req.monotone
                    && !req.cell_like
                    && !req.light
                    && !req.finite_to_one
                {
                    orel.lean_bare_proof.as_deref()
                } else {
                    None
                };
                if let Some(lean_term) = lean_opt {
                    let imports = if orel.lean_module.is_empty() {
                        Vec::new()
                    } else {
                        vec![orel.lean_module.clone()]
                    };
                    return Some(ProofNode::DirectAtom {
                        atom: format!("{target} is image of {source}"),
                        english: format!(
                            "{} maps onto {} ({}).",
                            render_space_english(source, self.kb),
                            render_space_english(target, self.kb),
                            orel.desc
                        ),
                        lean_term: lean_term.to_string(),
                        imports,
                        cited_theorems: Vec::new(),
                        cited_spaces: Vec::new(),
                    });
                }
            }
        }

        // 3. Concrete KB surjections (`concrete_relations`).
        if let (SpaceExpr::Named { id: sid }, SpaceExpr::Named { id: tid }) = (source, target) {
            for cr in &self.kb.kb.concrete_relations {
                if cr.relation == "surjects"
                    && cr.source == *sid
                    && cr.target == *tid
                    && cr.map_quals.entails(quals)
                    && cr.axioms.iter().all(|a| env.axioms.contains(a))
                {
                    return Some(ProofNode::DirectAtom {
                        atom: format!("{target} is image of {source}"),
                        english: cr.note.clone(),
                        lean_term: cr.lean_proof.clone(),
                        imports: vec![cr.lean_module.clone()],
                        cited_theorems: vec![cr.id.clone()],
                        cited_spaces: vec![sid.clone(), tid.clone()],
                    });
                }
            }
        }

        // 4. Declarative universal-space surjection theorems (`kb.universal_relations`, e.g. Cantor set, βℕ, Baire space, discrete(κ)).
        if let Some(p) = self.prove_universal_relation(
            env,
            "surjects",
            EmbedQuals::BARE,
            quals,
            source,
            target,
        ) {
            return Some(p);
        }

        // 5. Already proved/assumed inside `env.rels` (only check when `env` has relations!).
        //    Direct structural `Op` surjections were already handled in step 2b without SAT construction.
        if !env.rels.surjects.is_empty() || !env.rels.homeos.is_empty() {
            let mut probe = env.clone();
            let s_id = probe.intern_space(source, self.kb);
            let t_id = probe.intern_space(target, self.kb);
            let _ = probe.rels.close(&[]);
            if let Some(edge) = probe.rels.find_surject(s_id, t_id, quals) {
                let english = format!(
                    "{} is a {} image of {}.",
                    render_space_english(target, self.kb),
                    quals.label(),
                    render_space_english(source, self.kb)
                );
                let atom = format!("{target} is image of {source}");
                let goal = MapGoal::Map(MapShape::Surjection(quals));
                return self.prove_from_deriv(&probe, &edge.deriv, goal, atom, english);
            }
        }
        None
    }

    fn prove_axiom_lit(&self, env: &DpllEnv, id: &str, positive: bool) -> Option<ProofNode> {
        let target = if positive {
            id.to_string()
        } else {
            format!("~{id}")
        };
        if !env.axioms.contains(&target) {
            return None;
        }
        // Collect any relevant axiom_implications lemmas whose both sides are active in `env.axioms`
        // so derived axioms (e.g. `diamond -> ch`, `pfa -> ~binary-souslin-tree`) emit complete Lean proofs!
        let mut imports: Vec<String> = Vec::new();
        let mut cited_theorems: Vec<String> = Vec::new();
        let mut have_lines: Vec<String> = Vec::new();
        let mut k = 0usize;
        for imp in &self.kb.kb.axiom_implications {
            let active_fwd =
                env.axioms.contains(&imp.hypothesis) && env.axioms.contains(&imp.conclusion);
            let active_contra = env.axioms.contains(&negate_lit(&imp.conclusion))
                && env.axioms.contains(&negate_lit(&imp.hypothesis));
            if active_fwd || active_contra {
                if let Some(ref lean_fn) = imp.lean {
                    have_lines.push(format!("have _aximp{k} := {lean_fn}"));
                    k += 1;
                    cited_theorems.push(imp.theorem_id.clone());
                    for m in &imp.lean_modules {
                        if !imports.contains(m) {
                            imports.push(m.clone());
                        }
                    }
                }
            }
        }
        if let Some(&ai) = self.kb.axiom_idx.get(id) {
            for m in &self.kb.kb.axioms[ai].lean_modules {
                if !imports.contains(m) {
                    imports.push(m.clone());
                }
            }
        }
        let lean_term = if have_lines.is_empty() {
            "by first | assumption | tauto | grind".to_string()
        } else {
            format!(
                "by {}; first | assumption | tauto | grind",
                have_lines.join("; ")
            )
        };
        let english = if positive {
            format!("Model axiom `{id}` holds under the active set-theoretic assumptions.")
        } else {
            format!("Negated model axiom `~{id}` holds under the active set-theoretic assumptions.")
        };
        Some(ProofNode::DirectAtom {
            atom: target,
            english,
            lean_term,
            imports,
            cited_theorems,
            cited_spaces: Vec::new(),
        })
    }
}

/// Try to decide `formula` in a fixed axiom closure `axioms` and model cardinal assumptions.
/// Returns `Ok(Some((true, proof)))` for Yes, `Ok(Some((false, proof)))` for No,
/// `Ok(None)` for Unknown, or `Err(msg)` on timeout.
fn solve_in_context(
    formula: &Formula,
    axioms: &HashSet<String>,
    card_assumptions: &[(CardExpr, CmpOp, CardExpr)],
    kb: &KbIndex,
    budget: SearchBudget,
    deadline: Deadline,
    mut record_forced: Option<&mut BaseForcedCache>,
) -> Result<Option<(bool, ProofNode)>, String> {
    deadline.check()?;
    let pos_nnf = formula.to_nnf();
    let neg_nnf = formula.negate_nnf();
    let mut base_env = DpllEnv::new(kb, axioms.clone());
    base_env.assert_card_assumptions(card_assumptions, kb)?;

    // Heuristic ordering: if one side is purely universal (no existential quantifiers),
    // try that side FIRST because DPLL(T) refutation runs in < 1 ms!
    let pos_has_exists = has_quantifier(&pos_nnf, Quantifier::Exists);
    let neg_has_exists = has_quantifier(&neg_nnf, Quantifier::Exists);

    let prefer_neg_first = (!neg_has_exists && pos_has_exists)
        || (matches!(neg_nnf, Formula::Quant { quant: Quantifier::Forall, .. })
            && matches!(pos_nnf, Formula::Quant { quant: Quantifier::Exists, .. }));

    if prefer_neg_first {
        let mut p_neg = match record_forced.as_deref_mut() {
            Some(sink) => ProverState::new(kb, budget, deadline).with_record_forced(sink),
            None => ProverState::new(kb, budget, deadline),
        };
        if let Some(proof) = p_neg.prove(&base_env, &neg_nnf, &[], &[])? {
            return Ok(Some((false, proof)));
        }
        let mut p_pos = match record_forced.as_deref_mut() {
            Some(sink) => ProverState::new(kb, budget, deadline).with_record_forced(sink),
            None => ProverState::new(kb, budget, deadline),
        };
        if let Some(proof) = p_pos.prove(&base_env, &pos_nnf, &[], &[])? {
            return Ok(Some((true, proof)));
        }
    } else {
        let mut p_pos = match record_forced.as_deref_mut() {
            Some(sink) => ProverState::new(kb, budget, deadline).with_record_forced(sink),
            None => ProverState::new(kb, budget, deadline),
        };
        if let Some(proof) = p_pos.prove(&base_env, &pos_nnf, &[], &[])? {
            return Ok(Some((true, proof)));
        }
        let mut p_neg = match record_forced.as_deref_mut() {
            Some(sink) => ProverState::new(kb, budget, deadline).with_record_forced(sink),
            None => ProverState::new(kb, budget, deadline),
        };
        if let Some(proof) = p_neg.prove(&base_env, &neg_nnf, &[], &[])? {
            return Ok(Some((false, proof)));
        }
    }
    Ok(None)
}

fn and_priority(f: &Formula) -> u8 {
    match f {
        Formula::Atom(Atom::Axiom { .. })
        | Formula::Atom(Atom::InFamily { .. })
        | Formula::Atom(Atom::Homeo { .. })
        | Formula::Atom(Atom::Surjects { .. })
        | Formula::Atom(Atom::Embeds { .. }) => 0,
        Formula::Atom(Atom::Prop { .. })
        | Formula::Atom(Atom::Cond { .. })
        | Formula::Atom(Atom::NatCmp { .. }) => 1,
        Formula::Not(inner) => match inner.as_ref() {
            Formula::Atom(Atom::Axiom { .. }) => 0,
            Formula::Atom(Atom::Prop { .. })
            | Formula::Atom(Atom::Cond { .. })
            | Formula::Atom(Atom::NatCmp { .. }) => 1,
            Formula::Atom(Atom::CardCmp { .. }) => 2,
            _ => 2,
        },
        Formula::Atom(Atom::CardCmp { .. }) => 2,
        Formula::And(sub) => sub.iter().map(and_priority).min().unwrap_or(3),
        _ => 3,
    }
}

fn has_irreflexive_top_conjunct(f: &Formula) -> bool {
    match f {
        Formula::And(items) => items.iter().any(has_irreflexive_top_conjunct),
        Formula::Atom(Atom::CardCmp { left, op, right }) => {
            left == right && matches!(op, CmpOp::Lt | CmpOp::Gt | CmpOp::Ne)
        }
        Formula::Not(inner) => match inner.as_ref() {
            Formula::Atom(Atom::CardCmp { left, op, right }) => {
                left == right && matches!(op.negate(), CmpOp::Lt | CmpOp::Gt | CmpOp::Ne)
            }
            Formula::Atom(Atom::NatCmp { left, op, right }) => {
                left == right && matches!(op.negate(), CmpOp::Lt | CmpOp::Gt | CmpOp::Ne)
            }
            _ => false,
        },
        Formula::Atom(Atom::NatCmp { left, op, right }) => {
            left == right && matches!(op, CmpOp::Lt | CmpOp::Gt | CmpOp::Ne)
        }
        _ => false,
    }
}

fn formula_has_direct_positive_rule(f: &Formula) -> bool {
    match f {
        Formula::Atom(
            Atom::Embeds { .. }
            | Atom::Surjects { .. }
            | Atom::Homeo { .. }
            | Atom::InFamily { .. }
            | Atom::NatCmp { .. }
            | Atom::Axiom { .. },
        ) => true,
        Formula::Not(inner) => matches!(
            inner.as_ref(),
            Formula::Atom(Atom::NatCmp { .. } | Atom::Axiom { .. })
        ),
        Formula::And(fs) | Formula::Or(fs) => fs.iter().any(formula_has_direct_positive_rule),
        _ => false,
    }
}

fn formula_has_card_or_bridge(f: &Formula, kb: &KbIndex) -> bool {
    match f {
        Formula::True | Formula::False => false,
        Formula::Not(a) => formula_has_card_or_bridge(a, kb),
        Formula::And(fs) | Formula::Or(fs) => fs.iter().any(|x| formula_has_card_or_bridge(x, kb)),
        Formula::Implies(a, b) | Formula::Iff(a, b) => {
            formula_has_card_or_bridge(a, kb) || formula_has_card_or_bridge(b, kb)
        }
        Formula::Quant { sort, body, .. } => {
            matches!(sort, Sort::Card | Sort::Ord) || formula_has_card_or_bridge(body, kb)
        }
        Formula::MemberQuant { body, .. } => formula_has_card_or_bridge(body, kb),
        Formula::Atom(atom) => match atom {
            Atom::CardCmp { .. } => true,
            Atom::Prop { prop, .. } => kb.kb.cardinal_bridges.iter().any(|b| {
                b.property == *prop
                    && !matches!(b.right.as_str(), "zero" | "one" | "aleph0")
            }),
            _ => false,
        },
    }
}

fn prefers_second_var_first(f: &Formula, var1: &str, var2: &str) -> bool {
    match f {
        Formula::And(items) => items.iter().any(|it| prefers_second_var_first(it, var1, var2)),
        Formula::Atom(Atom::Surjects { source, target, .. }) => {
            matches!(source, SpaceExpr::Var { name } if name == var1)
                && matches!(target, SpaceExpr::Var { name } if name == var2)
        }
        Formula::Atom(Atom::Embeds { source, target, .. }) => {
            matches!(source, SpaceExpr::Var { name } if name == var2)
                && matches!(target, SpaceExpr::Var { name } if name == var1)
        }
        _ => false,
    }
}

fn find_member_forall_body<'a>(f: &'a Formula, fam: &str) -> Option<(&'a str, &'a Formula)> {
    match f {
        Formula::MemberQuant {
            quant: Quantifier::Forall,
            var,
            family,
            body,
        } if family == fam => Some((var.as_str(), body.as_ref())),
        Formula::And(items) => items
            .iter()
            .find_map(|item| find_member_forall_body(item, fam)),
        _ => None,
    }
}

fn has_quantifier(f: &Formula, q: Quantifier) -> bool {
    match f {
        Formula::Quant { quant, body, .. } | Formula::MemberQuant { quant, body, .. } => {
            *quant == q || has_quantifier(body, q)
        }
        Formula::Not(a) => has_quantifier(a, q),
        Formula::And(fs) | Formula::Or(fs) => fs.iter().any(|x| has_quantifier(x, q)),
        Formula::Implies(a, b) | Formula::Iff(a, b) => {
            has_quantifier(a, q) || has_quantifier(b, q)
        }
        Formula::True | Formula::False | Formula::Atom(_) => false,
    }
}

/// Return true if `c` mentions any small cardinal characteristic constant (`b`, `s`, `t`, `p`).
fn card_expr_uses_small_chars(c: &CardExpr) -> bool {
    match c {
        CardExpr::Const { id } => matches!(
            id.as_str(),
            "bounding" | "splitting" | "tower" | "pseudoIntersection"
        ),
        CardExpr::Succ { inner } => card_expr_uses_small_chars(inner),
        CardExpr::Pow { base, exp }
        | CardExpr::Max { left: base, right: exp }
        | CardExpr::Min { left: base, right: exp }
        | CardExpr::Mul { left: base, right: exp } => {
            card_expr_uses_small_chars(base) || card_expr_uses_small_chars(exp)
        }
        CardExpr::Func { .. } | CardExpr::Nat { .. } | CardExpr::Var { .. } => false,
    }
}

fn formula_uses_small_chars(f: &Formula) -> bool {
    match f {
        Formula::True | Formula::False => false,
        Formula::Not(a) => formula_uses_small_chars(a),
        Formula::And(fs) | Formula::Or(fs) => fs.iter().any(formula_uses_small_chars),
        Formula::Implies(a, b) | Formula::Iff(a, b) => {
            formula_uses_small_chars(a) || formula_uses_small_chars(b)
        }
        Formula::Quant { body, .. } | Formula::MemberQuant { body, .. } => {
            formula_uses_small_chars(body)
        }
        Formula::Atom(Atom::CardCmp { left, right, .. }) => {
            card_expr_uses_small_chars(left) || card_expr_uses_small_chars(right)
        }
        Formula::Atom(_) => false,
    }
}

/// Compute the exact set of axiom-gated KB items activated by `closed` axioms
/// (plus the truth values of any axioms directly referenced in the query formula).
fn effective_theory_signature(
    kb: &KbIndex,
    closed: &HashSet<String>,
    query_axioms: &HashSet<String>,
    include_card_axioms: bool,
    include_small_card_axioms: bool,
    query_ops: Option<&HashSet<String>>,
) -> (
    Vec<usize>,
    Vec<usize>,
    Vec<usize>,
    Vec<(usize, usize)>,
    Vec<usize>,
    Vec<String>,
) {
    let spaces: Vec<usize> = kb
        .axiom_gated_spaces
        .iter()
        .copied()
        .filter(|&i| kb.kb.spaces[i].requires.iter().all(|a| closed.contains(a)))
        .collect();
    let imps: Vec<usize> = kb
        .axiom_gated_implications
        .iter()
        .copied()
        .filter(|&i| kb.kb.implications[i].axioms.iter().all(|a| closed.contains(a)))
        .collect();
    let transfers: Vec<usize> = kb
        .axiom_gated_transfers
        .iter()
        .copied()
        .filter(|&i| {
            let tr = &kb.kb.transfers[i];
            query_ops.is_none_or(|ops| ops.contains(&tr.operator))
                && tr.axioms.iter().all(|a| closed.contains(a))
        })
        .collect();
    let ind_cases: Vec<(usize, usize)> = kb
        .axiom_gated_ind_cases
        .iter()
        .copied()
        .filter(|&(si, ci)| {
            kb.kb.spaces[si].independent_cases[ci]
                .axioms
                .iter()
                .all(|a| closed.contains(a))
        })
        .collect();
    let card_ax: Vec<usize> = if include_card_axioms {
        const BASE_CARD_AX: [&str; 8] = [
            "ch",
            "~ch",
            "continuum-aleph-two",
            "continuum-above-aleph-two",
            "continuum-at-least-aleph-omega",
            "~continuum-at-least-aleph-omega",
            "continuum-power-aleph-one",
            "power-continuum-at-least-aleph-omega",
        ];
        const ALL_CARD_AX: [&str; 18] = [
            "ch",
            "~ch",
            "continuum-aleph-two",
            "continuum-above-aleph-two",
            "continuum-at-least-aleph-omega",
            "~continuum-at-least-aleph-omega",
            "continuum-power-aleph-one",
            "power-continuum-at-least-aleph-omega",
            "bounding-number-aleph-one",
            "~bounding-number-aleph-one",
            "splitting-number-aleph-one",
            "~splitting-number-aleph-one",
            "tower-number-aleph-one",
            "~tower-number-aleph-one",
            "tower-number-continuum",
            "~tower-number-continuum",
            "pseudo-intersection-number-continuum",
            "~pseudo-intersection-number-continuum",
        ];
        let names: &[&str] = if include_small_card_axioms {
            &ALL_CARD_AX
        } else {
            &BASE_CARD_AX
        };
        names
            .iter()
            .enumerate()
            .filter(|(_, name)| closed.contains(**name))
            .map(|(i, _)| i)
            .collect()
    } else {
        Vec::new()
    };
    let mut active_query_ax: Vec<String> = Vec::new();
    for qa in query_axioms {
        if closed.contains(qa) {
            active_query_ax.push(qa.clone());
        }
        let neg = format!("~{qa}");
        if closed.contains(&neg) {
            active_query_ax.push(neg);
        }
    }
    active_query_ax.sort();
    (spaces, imps, transfers, ind_cases, card_ax, active_query_ax)
}

fn collect_formula_axioms(f: &Formula, out: &mut HashSet<String>) {
    match f {
        Formula::True | Formula::False => {}
        Formula::Not(a) => collect_formula_axioms(a, out),
        Formula::And(fs) | Formula::Or(fs) => {
            for x in fs {
                collect_formula_axioms(x, out);
            }
        }
        Formula::Implies(a, b) | Formula::Iff(a, b) => {
            collect_formula_axioms(a, out);
            collect_formula_axioms(b, out);
        }
        Formula::Quant { body, .. } | Formula::MemberQuant { body, .. } => {
            collect_formula_axioms(body, out);
        }
        Formula::Atom(Atom::Axiom { id }) => {
            out.insert(id.clone());
        }
        Formula::Atom(_) => {}
    }
}

fn collect_space_expr_ops(e: &SpaceExpr, out: &mut HashSet<String>) {
    match e {
        SpaceExpr::Op { op, args } => {
            out.insert(op.clone());
            for a in args {
                collect_space_expr_ops(a, out);
            }
        }
        SpaceExpr::Power { base, .. } => {
            out.insert("power".to_string());
            collect_space_expr_ops(base, out);
        }
        SpaceExpr::IndexedProd { .. } => {
            out.insert("product".to_string());
            out.insert("countable-power".to_string());
            out.insert("power".to_string());
        }
        SpaceExpr::Named { .. }
        | SpaceExpr::Var { .. }
        | SpaceExpr::Family { .. } => {}
    }
}

fn collect_formula_ops(f: &Formula, out: &mut HashSet<String>) {
    match f {
        Formula::True | Formula::False => {}
        Formula::Not(a) => collect_formula_ops(a, out),
        Formula::And(fs) | Formula::Or(fs) => {
            for x in fs {
                collect_formula_ops(x, out);
            }
        }
        Formula::Implies(a, b) | Formula::Iff(a, b) => {
            collect_formula_ops(a, out);
            collect_formula_ops(b, out);
        }
        Formula::Quant { body, .. } | Formula::MemberQuant { body, .. } => {
            collect_formula_ops(body, out);
        }
        Formula::Atom(atom) => match atom {
            Atom::Prop { space, .. }
            | Atom::Cond { space, .. }
            | Atom::InFamily { space, .. } => collect_space_expr_ops(space, out),
            Atom::Embeds { source, target, .. } | Atom::Surjects { source, target, .. } => {
                collect_space_expr_ops(source, out);
                collect_space_expr_ops(target, out);
            }
            Atom::Homeo { left, right } => {
                collect_space_expr_ops(left, out);
                collect_space_expr_ops(right, out);
            }
            Atom::CardCmp { .. } | Atom::NatCmp { .. } | Atom::Axiom { .. } => {}
        },
    }
}

fn formula_has_axiom(f: &Formula) -> bool {
    let mut set = HashSet::new();
    collect_formula_axioms(f, &mut set);
    !set.is_empty()
}

/// Check whether a fixed axiom closure `closed` implies every user-specified cardinal assumption.
fn axioms_imply_card_assumptions(
    closed: &HashSet<String>,
    card_assumptions: &[(CardExpr, CmpOp, CardExpr)],
    kb: &KbIndex,
) -> bool {
    if card_assumptions.is_empty() {
        return true;
    }
    for (left, op, right) in card_assumptions {
        let mut probe = DpllEnv::new(kb, closed.clone());
        let nl = probe.intern_card_expr(left, kb);
        let nr = probe.intern_card_expr(right, kb);
        if probe
            .cards
            .add_cmp(
                nl,
                op.negate(),
                nr,
                crate::cardinal::CardReason::QueryAssumption {
                    desc: "check".to_string(),
                },
            )
            .is_ok()
        {
            return false;
        }
    }
    true
}

/// Check whether `formula` applies a space operator (`cp(x)`, `x * y`, etc.) containing `var`.
fn space_has_op_on_var(s: &SpaceExpr, var: &str) -> bool {
    fn mentions_var(s: &SpaceExpr, var: &str) -> bool {
        match s {
            SpaceExpr::Var { name } => name == var,
            SpaceExpr::Op { args, .. } => args.iter().any(|a| mentions_var(a, var)),
            _ => false,
        }
    }
    match s {
        SpaceExpr::Op { args, .. } => args.iter().any(|a| mentions_var(a, var)),
        _ => false,
    }
}

fn card_has_op_on_var(c: &CardExpr, var: &str) -> bool {
    match c {
        CardExpr::Func { space, .. } => space_has_op_on_var(space, var),
        CardExpr::Succ { inner } => card_has_op_on_var(inner, var),
        CardExpr::Pow { base, exp }
        | CardExpr::Max { left: base, right: exp }
        | CardExpr::Min { left: base, right: exp }
        | CardExpr::Mul { left: base, right: exp } => {
            card_has_op_on_var(base, var) || card_has_op_on_var(exp, var)
        }
        CardExpr::Const { .. } | CardExpr::Nat { .. } | CardExpr::Var { .. } => false,
    }
}

fn formula_has_op_on_var(f: &Formula, var: &str) -> bool {
    match f {
        Formula::True | Formula::False => false,
        Formula::Not(inner) => formula_has_op_on_var(inner, var),
        Formula::And(items) | Formula::Or(items) => {
            items.iter().any(|i| formula_has_op_on_var(i, var))
        }
        Formula::Implies(a, b) | Formula::Iff(a, b) => {
            formula_has_op_on_var(a, var) || formula_has_op_on_var(b, var)
        }
        Formula::Quant { var: qv, body, .. } | Formula::MemberQuant { var: qv, body, .. } => {
            if qv == var {
                false
            } else {
                formula_has_op_on_var(body, var)
            }
        }
        Formula::Atom(atom) => match atom {
            Atom::Prop { space, .. }
            | Atom::Cond { space, .. }
            | Atom::InFamily { space, .. } => space_has_op_on_var(space, var),
            Atom::Embeds { source, target, .. } | Atom::Surjects { source, target, .. } => {
                space_has_op_on_var(source, var) || space_has_op_on_var(target, var)
            }
            Atom::Homeo { left, right } => {
                space_has_op_on_var(left, var) || space_has_op_on_var(right, var)
            }
            Atom::CardCmp { left, right, .. } => {
                card_has_op_on_var(left, var) || card_has_op_on_var(right, var)
            }
            Atom::NatCmp { left, right, .. } => {
                nat_has_op_on_var(left, var) || nat_has_op_on_var(right, var)
            }
            Atom::Axiom { .. } => false,
        },
    }
}

/// Detect if `body` links `var1` and `var2` via a cardinal power homeomorphism (`y ~= x^k` or `x^k ~= y`).
/// Returns `Some((base_is_var2, exp))`.
fn detect_power_homeo_vars(body: &Formula, var1: &str, var2: &str) -> Option<(bool, CardExpr)> {
    match body {
        Formula::And(items) => {
            for it in items {
                if let Some(hit) = detect_power_homeo_vars(it, var1, var2) {
                    return Some(hit);
                }
            }
            None
        }
        Formula::Quant {
            quant: Quantifier::Exists,
            body: inner,
            ..
        } => detect_power_homeo_vars(inner, var1, var2),
        Formula::Atom(Atom::Homeo { left, right }) => {
            let check = |pow_side: &SpaceExpr, other: &SpaceExpr| -> Option<(bool, CardExpr)> {
                if let (
                    SpaceExpr::Power { base, exp },
                    SpaceExpr::Var { name: pow_name },
                ) = (pow_side, other)
                {
                    if let SpaceExpr::Var { name: base_name } = base.as_ref() {
                        if base_name == var1 && pow_name == var2 {
                            return Some((false, (**exp).clone()));
                        }
                        if base_name == var2 && pow_name == var1 {
                            return Some((true, (**exp).clone()));
                        }
                    }
                }
                None
            };
            check(right, left).or_else(|| check(left, right))
        }
        _ => None,
    }
}

/// Fast bitset screening for the base variable `base_var` when `pow_var ~= base_var^k`:
/// checks `product(x, x)` (`k=2`), `countable-power(x)` (`k=aleph_0`), `x` (`k=1`), and `one-point-space` (`k=0`)
/// so queries like `exists(x, y, k : card, normal(x) & ~normal(y) & y ~= x^k)` find `sorgenfrey-line` instantly!
fn find_power_base_candidates(
    env: &DpllEnv,
    base_var: &str,
    pow_var: &str,
    body: &Formula,
    kb: &KbIndex,
) -> Vec<SpaceExpr> {
    let (x_pos, x_neg, _, _, _) = extract_var_hints(env, base_var, body, kb);
    let (y_pos, y_neg, _, _, _) = extract_var_hints(env, pow_var, body, kb);

    let bits_entail = |p: &[u64], n: &[u64], rp: &[u64], rn: &[u64]| -> bool {
        for w in 0..rp.len() {
            if (p[w] & rp[w]) != rp[w] || (n[w] & rn[w]) != rn[w] {
                return false;
            }
        }
        true
    };

    let mut hits: Vec<(u8, bool, u32, usize, usize)> = Vec::new();
    let mut seen_si: HashSet<usize> = HashSet::new();

    // 1. Instant scan (< 10µs) over named spaces whose Lean construction is `a × a` or `ℕ → a`
    //    (e.g. `sorgenfrey-plane = sorgenfrey-line^2`, `hilbert-cube = unit-interval^aleph_0`)!
    for (sp_i, sp) in kb.kb.spaces.iter().enumerate() {
        if !sp.requires.iter().all(|r| env.axioms.contains(r)) || sp.lean_type.is_none() {
            continue;
        }
        let Some(ref c) = sp.construction else {
            continue;
        };
        let base_id = if c.operator == "countable-power" && c.args.len() == 1 {
            &c.args[0]
        } else if c.operator == "product" && c.args.len() == 2 && c.args[0] == c.args[1] {
            &c.args[0]
        } else {
            continue;
        };
        let Some(&bi) = kb.space_idx.get(base_id) else {
            continue;
        };
        let bsp = &kb.kb.spaces[bi];
        if !bsp.requires.iter().all(|r| env.axioms.contains(r)) || bsp.lean_type.is_none() {
            continue;
        }
        let (xp, xn, _) = crate::research::space_bits_under_axioms(kb, bi, &env.axioms);
        if !bits_entail(&xp, &xn, &x_pos, &x_neg) {
            continue;
        }
        let (yp, yn, _) = crate::research::space_bits_under_axioms(kb, sp_i, &env.axioms);
        if bits_entail(&yp, &yn, &y_pos, &y_neg) && seen_si.insert(bi) {
            hits.push((0, bsp.needs_shrink, bsp.simplicity_rank, bsp.id.len(), bi));
        }
    }

    let unit_ok = kb.space_idx.get("one-point-space").is_some_and(|&ui| {
        bits_entail(&kb.space_pos_bits[ui], &kb.space_neg_bits[ui], &y_pos, &y_neg)
    });

    // 2. Fast operator-transfer screen over remaining spaces ONLY if step 1 didn't already find enough hits!
    if hits.len() < 2 {
        let mut order: Vec<usize> = (0..kb.kb.spaces.len())
            .filter(|&si| {
                let sp = &kb.kb.spaces[si];
                !seen_si.contains(&si)
                    && sp.requires.iter().all(|r| env.axioms.contains(r))
                    && sp.lean_type.is_some()
            })
            .collect();
        order.sort_by_key(|&si| {
            let sp = &kb.kb.spaces[si];
            (sp.needs_shrink, sp.requires.len(), sp.simplicity_rank, sp.id.len(), &sp.id)
        });

        let mut transfer_hits = 0usize;
        let mut op_evals = 0usize;
        for si in order {
            if hits.len() >= 12 || transfer_hits >= 4 || op_evals >= 64 {
                break;
            }
            let sp = &kb.kb.spaces[si];
            let (xp, xn, xc) = crate::research::space_bits_under_axioms(kb, si, &env.axioms);
            if !bits_entail(&xp, &xn, &x_pos, &x_neg) {
                continue;
            }
            if bits_entail(&xp, &xn, &y_pos, &y_neg) {
                hits.push((0, sp.needs_shrink, sp.simplicity_rank, sp.id.len(), si));
                transfer_hits += 1;
                continue;
            }
            op_evals += 1;
            let ev2 = crate::research::eval_operator_bits(
                kb,
                "product",
                &[(&xp, &xn, xc), (&xp, &xn, xc)],
                &env.axioms,
            );
            if ev2.consistent && bits_entail(&ev2.pos, &ev2.neg, &y_pos, &y_neg) {
                hits.push((1, sp.needs_shrink, sp.simplicity_rank, sp.id.len(), si));
                transfer_hits += 1;
                continue;
            }
            let evw = crate::research::eval_operator_bits(
                kb,
                "countable-power",
                &[(&xp, &xn, xc)],
                &env.axioms,
            );
            if evw.consistent && bits_entail(&evw.pos, &evw.neg, &y_pos, &y_neg) {
                hits.push((2, sp.needs_shrink, sp.simplicity_rank, sp.id.len(), si));
                transfer_hits += 1;
                continue;
            }
            if unit_ok {
                hits.push((3, sp.needs_shrink, sp.simplicity_rank, sp.id.len(), si));
                transfer_hits += 1;
            }
        }
    }
    hits.sort_by_key(|&(prio, shrink, rank, len, si)| (prio, shrink, rank, len, &kb.kb.spaces[si].id));
    hits.into_iter()
        .take(12)
        .map(|(_, _, _, _, si)| SpaceExpr::Named {
            id: kb.kb.spaces[si].id.clone(),
        })
        .collect()
}

fn nat_has_op_on_var(n: &NatExpr, var: &str) -> bool {
    match n {
        NatExpr::Func { space, .. } => space_has_op_on_var(space, var),
        NatExpr::Add { left, right }
        | NatExpr::Max { left, right }
        | NatExpr::Min { left, right } => {
            nat_has_op_on_var(left, var) || nat_has_op_on_var(right, var)
        }
        NatExpr::Var { .. } | NatExpr::Lit { .. } | NatExpr::Inf => false,
    }
}

/// Build the list of candidate **certified-consistent** axiom extensions extending `base_closed`.
///
/// Soundness invariant: every returned extension `E` is guaranteed consistent because either
/// - `E = close({L})` for a single certified-consistent axiom literal `L` that implies `base_closed`, OR
/// - `E = close(R)` for a recorded joint-consistency regime `R` in `consistency.yaml` that implies `base_closed`.
/// We NEVER assume `base_closed ∪ {L}` is consistent merely because no contradiction is derived!
/// Ordered weakest / ZFC-relative first, multi-axiom regimes next, large-cardinal regimes last.
/// Deduplicates by effective KB theory signature and skips extensions identical to `base_closed`.
fn candidate_extensions(
    kb: &KbIndex,
    base_closed: &HashSet<String>,
    card_assumptions: &[(CardExpr, CmpOp, CardExpr)],
    query_axioms: &HashSet<String>,
    include_card_axioms: bool,
    include_small_card_axioms: bool,
) -> Vec<(Vec<String>, HashSet<String>, bool)> {
    let mut seen_sigs = HashSet::new();
    seen_sigs.insert(effective_theory_signature(
        kb,
        base_closed,
        query_axioms,
        include_card_axioms,
        include_small_card_axioms,
        None,
    ));
    let mut regimes = Vec::new();
    for (lits, closed, large) in &kb.precomputed_extensions {
        if lits.len() == 1
            && (base_closed.contains(&lits[0]) || base_closed.contains(&negate_lit(&lits[0])))
        {
            continue;
        }
        if !base_closed.is_subset(closed)
            || !axioms_imply_card_assumptions(closed, card_assumptions, kb)
        {
            continue;
        }
        let sig = effective_theory_signature(
            kb,
            closed,
            query_axioms,
            include_card_axioms,
            include_small_card_axioms,
            None,
        );
        if seen_sigs.insert(sig) {
            regimes.push((lits.clone(), closed.clone(), *large));
        }
    }
    regimes
}

/// Evaluate a parsed `Query` against `kb`, including automatic consistent axiom regime sweep
/// and open-problem impact analysis when `Unknown`.
pub fn evaluate_query(
    query: &Query,
    kb: &KbIndex,
    budget: SearchBudget,
    sweep_axioms: bool,
) -> Result<QueryResult, String> {
    evaluate_query_within(query, kb, budget, sweep_axioms, Deadline::from_ms(budget.timeout_ms))
}

/// [`evaluate_query`] with the deadline given by the caller.
pub(crate) fn evaluate_query_within(
    query: &Query,
    kb: &KbIndex,
    budget: SearchBudget,
    sweep_axioms: bool,
    deadline: Deadline,
) -> Result<QueryResult, String> {
    let base_lits: Vec<String> = query.axioms.iter().map(|a| a.to_string()).collect();
    let base_closed = close_axioms(kb, &base_lits)?;
    let canonical_query = query.to_string();
    let mut base_display: Vec<String> = base_lits.clone();
    for (l, op, r) in &query.card_assumptions {
        base_display.push(format!("{l} {} {r}", op.symbol()));
    }

    let mut base_forced_models = BaseForcedCache::default();
    if let Some((is_yes, proof_node)) = solve_in_context(
        &query.formula,
        &base_closed,
        &query.card_assumptions,
        kb,
        budget,
        deadline,
        if sweep_axioms {
            Some(&mut base_forced_models)
        } else {
            None
        },
    )? {
        let proof = render_proof(
            &proof_node,
            &query.formula,
            is_yes,
            &base_lits,
            &query.card_assumptions,
            kb,
        );
        let collected = if budget.max_witnesses.is_some() || budget.include_partial {
            if is_yes {
                collect_matches_for_formula(
                    &query.formula.to_nnf(),
                    &proof.witness_assignments,
                    kb,
                    &base_lits,
                    &base_closed,
                    &query.card_assumptions,
                    sweep_axioms,
                    budget,
                    deadline,
                )
            } else if !proof.witness_assignments.is_empty() {
                collect_matches_for_formula(
                    &query.formula.negate_nnf(),
                    &proof.witness_assignments,
                    kb,
                    &base_lits,
                    &base_closed,
                    &query.card_assumptions,
                    sweep_axioms,
                    budget,
                    deadline,
                )
            } else {
                CollectedMatches::default()
            }
        } else {
            CollectedMatches::default()
        };
        let matches_incomplete = collected.matches_cut || collected.extra_matches_cut;
        return Ok(if is_yes {
            QueryResult::Yes {
                canonical_query,
                axioms: base_display,
                proof,
                matches: collected.matches,
                conditional_matches: collected.conditional_matches,
                partial_matches: collected.partial_matches,
                matches_incomplete,
            }
        } else {
            QueryResult::No {
                canonical_query,
                axioms: base_display,
                proof,
                matches: collected.matches,
                conditional_matches: collected.conditional_matches,
                partial_matches: collected.partial_matches,
                matches_incomplete,
            }
        });
    }

    // Unknown under base axioms: sweep consistent extensions (filtering out anything inconsistent with `base_lits`)!
    let mut yes_branch: Option<ConditionalAnswer> = None;
    let mut no_branch: Option<ConditionalAnswer> = None;
    let mut conditional: Vec<ConditionalAnswer> = Vec::new();
    let mut conditional_incomplete = false;

    let mut query_axioms = HashSet::new();
    collect_formula_axioms(&query.formula, &mut query_axioms);

    if sweep_axioms {
        // Automatic axiom sweep is best-effort enrichment once the base query is `Unknown`:
        // give it a soft sub-deadline (80% of remaining time, at least 150ms when budget allows)
        // so we stop sweeping gracefully and return `Unknown` (with any conditional answers found)
        // instead of turning a valid `Unknown` answer into a timeout error!
        let sweep_deadline = deadline.sub_deadline_fraction(0.80);
        let sweep_budget = SearchBudget {
            max_construction_depth: 0,
            max_construction_nodes: 0,
            max_candidates_per_var: budget.max_candidates_per_var.min(6),
            max_prover_nodes: budget.max_prover_nodes.min(80),
            timeout_ms: budget.timeout_ms,
            max_witnesses: None,
            include_partial: false,
        };
        let pos_nnf = query.formula.to_nnf();
        let neg_nnf = query.formula.negate_nnf();
        let pos_has_exists = has_quantifier(&pos_nnf, Quantifier::Exists);
        let neg_has_exists = has_quantifier(&neg_nnf, Quantifier::Exists);

        /// Analyze an NNF formula to prune axiom-gated spaces that cannot witness it when no
        /// new implications/theorems are unlocked beyond the base theory.
        /// Returns `(has_space_exists, has_family_exists, space_var_reqs)`:
        /// - If `!has_space_exists`, only spaces belonging to a family can matter.
        /// - If `has_space_exists && !has_family_exists && !space_var_reqs.is_empty()`, every
        ///   existential space quantifier is a top-level conjunction with required ZFC bits, so
        ///   a space contradicting all of them in ZFC can never witness the formula.
        fn sweep_space_filter(
            kb: &KbIndex,
            f: &Formula,
        ) -> (bool, bool, Vec<(Vec<u64>, Vec<u64>)>) {
            fn scan_quants(f: &Formula, sp: &mut bool, fam: &mut bool) {
                match f {
                    Formula::Quant { quant, sort, body, .. } => {
                        if *quant == Quantifier::Exists {
                            match sort {
                                Sort::Space => *sp = true,
                                Sort::Family => *fam = true,
                                _ => {}
                            }
                        }
                        scan_quants(body, sp, fam);
                    }
                    Formula::MemberQuant { quant, body, .. } => {
                        if *quant == Quantifier::Exists {
                            *fam = true;
                        }
                        scan_quants(body, sp, fam);
                    }
                    Formula::Not(inner) => scan_quants(inner, sp, fam),
                    Formula::And(items) | Formula::Or(items) => {
                        for it in items {
                            scan_quants(it, sp, fam);
                        }
                    }
                    Formula::Implies(a, b) | Formula::Iff(a, b) => {
                        scan_quants(a, sp, fam);
                        scan_quants(b, sp, fam);
                    }
                    Formula::True | Formula::False | Formula::Atom(_) => {}
                }
            }
            let (mut has_sp, mut has_fam) = (false, false);
            scan_quants(f, &mut has_sp, &mut has_fam);
            if !has_sp {
                if has_fam {
                    if let Formula::Quant {
                        quant: Quantifier::Exists,
                        sort: Sort::Family,
                        var,
                        body,
                    } = f
                    {
                        if let Some((mem_var, mem_body)) = find_member_forall_body(body, var) {
                            let mut rp = vec![0u64; kb.prop_words];
                            let mut rn = vec![0u64; kb.prop_words];
                            fn collect_mem_reqs(
                                kb: &KbIndex,
                                f: &Formula,
                                var: &str,
                                rp: &mut [u64],
                                rn: &mut [u64],
                            ) {
                                match f {
                                    Formula::And(items) => {
                                        for it in items {
                                            collect_mem_reqs(kb, it, var, rp, rn);
                                        }
                                    }
                                    Formula::Atom(Atom::Prop {
                                        prop,
                                        space: SpaceExpr::Var { name },
                                    }) if name == var => {
                                        if let Some(&pi) = kb.prop_idx.get(prop) {
                                            rp[pi / 64] |= 1u64 << (pi % 64);
                                        }
                                    }
                                    Formula::Not(inner) => {
                                        if let Formula::Atom(Atom::Prop {
                                            prop,
                                            space: SpaceExpr::Var { name },
                                        }) = inner.as_ref()
                                        {
                                            if name == var {
                                                if let Some(&pi) = kb.prop_idx.get(prop) {
                                                    rn[pi / 64] |= 1u64 << (pi % 64);
                                                }
                                            }
                                        }
                                    }
                                    _ => {}
                                }
                            }
                            collect_mem_reqs(kb, mem_body, mem_var, &mut rp, &mut rn);
                            if rp.iter().any(|&w| w != 0) || rn.iter().any(|&w| w != 0) {
                                return (true, true, vec![(rp, rn)]);
                            }
                        }
                    }
                }
                return (has_sp, has_fam, Vec::new());
            }
            if has_fam {
                return (has_sp, has_fam, Vec::new());
            }
            // Extract top-level chain of `exists(x: space, ...)` and collect direct conjunct
            // property constraints on each bound space variable (only if no nested `Exists` remains).
            let mut vars: Vec<String> = Vec::new();
            let mut cur = f;
            while let Formula::Quant {
                quant: Quantifier::Exists,
                sort: Sort::Space,
                var,
                body,
            } = cur
            {
                vars.push(var.clone());
                cur = body;
            }
            if vars.is_empty() || has_quantifier(cur, Quantifier::Exists) {
                return (has_sp, has_fam, Vec::new());
            }
            let mut reqs: Vec<(Vec<u64>, Vec<u64>)> = vars
                .iter()
                .map(|_| (vec![0u64; kb.prop_words], vec![0u64; kb.prop_words]))
                .collect();
            let mut surj_edges: Vec<(usize, usize, MapQuals)> = Vec::new();
            let mut emb_edges: Vec<(usize, usize, EmbedQuals)> = Vec::new();
            fn collect_conjuncts(
                kb: &KbIndex,
                f: &Formula,
                vars: &[String],
                reqs: &mut [(Vec<u64>, Vec<u64>)],
                surj_edges: &mut Vec<(usize, usize, MapQuals)>,
                emb_edges: &mut Vec<(usize, usize, EmbedQuals)>,
            ) {
                match f {
                    Formula::And(items) => {
                        for it in items {
                            collect_conjuncts(kb, it, vars, reqs, surj_edges, emb_edges);
                        }
                    }
                    Formula::Atom(Atom::Prop { prop, space: SpaceExpr::Var { name } }) => {
                        if let (Some(vi), Some(&pi)) = (
                            vars.iter().position(|v| v == name),
                            kb.prop_idx.get(prop),
                        ) {
                            reqs[vi].0[pi / 64] |= 1u64 << (pi % 64);
                        }
                    }
                    Formula::Atom(Atom::Surjects {
                        source: SpaceExpr::Var { name: s },
                        target: SpaceExpr::Var { name: t },
                        quals,
                    }) => {
                        if let (Some(si), Some(ti)) = (
                            vars.iter().position(|v| v == s),
                            vars.iter().position(|v| v == t),
                        ) {
                            surj_edges.push((si, ti, quals.close()));
                        }
                    }
                    Formula::Atom(Atom::Embeds {
                        source: SpaceExpr::Var { name: s },
                        target: SpaceExpr::Var { name: t },
                        quals,
                    }) => {
                        if let (Some(si), Some(ti)) = (
                            vars.iter().position(|v| v == s),
                            vars.iter().position(|v| v == t),
                        ) {
                            emb_edges.push((si, ti, *quals));
                        }
                    }
                    Formula::Not(inner) => {
                        if let Formula::Atom(Atom::Prop {
                            prop,
                            space: SpaceExpr::Var { name },
                        }) = inner.as_ref()
                        {
                            if let (Some(vi), Some(&pi)) = (
                                vars.iter().position(|v| v == name),
                                kb.prop_idx.get(prop),
                            ) {
                                reqs[vi].1[pi / 64] |= 1u64 << (pi % 64);
                            }
                        }
                    }
                    _ => {}
                }
            }
            collect_conjuncts(kb, cur, &vars, &mut reqs, &mut surj_edges, &mut emb_edges);
            // Propagate unconditional ZFC relational property transfers (e.g. continuous surjection
            // preserves `connected` and `compact`; embedding inherits hereditary properties) so
            // relational target/source variables inherit sound ZFC property requirements.
            if !surj_edges.is_empty() || !emb_edges.is_empty() {
                let mut changed = true;
                while changed {
                    changed = false;
                    for &(u, v, quals) in &surj_edges {
                        for tr in &kb.kb.relational_transfers {
                            if tr.relation == "surjects"
                                && tr.guards.is_empty()
                                && quals.entails(tr.map_quals.close())
                            {
                                if let (Some(&pi), Some(&ci)) = (
                                    kb.prop_idx.get(&tr.premise_prop),
                                    kb.prop_idx.get(&tr.conclusion_prop),
                                ) {
                                    if (reqs[u].0[pi / 64] & (1u64 << (pi % 64))) != 0 {
                                        let bit = 1u64 << (ci % 64);
                                        if (reqs[v].0[ci / 64] & bit) == 0 {
                                            reqs[v].0[ci / 64] |= bit;
                                            changed = true;
                                        }
                                    }
                                }
                            }
                        }
                    }
                    for &(u, v, quals) in &emb_edges {
                        for tr in &kb.kb.relational_transfers {
                            if tr.relation == "embeds"
                                && tr.guards.is_empty()
                                && quals.entails(tr.embed_quals)
                            {
                                if let (Some(&pi), Some(&ci)) = (
                                    kb.prop_idx.get(&tr.premise_prop),
                                    kb.prop_idx.get(&tr.conclusion_prop),
                                ) {
                                    let (premise, conclusion) = tr.endpoints(u, v);
                                    if (reqs[premise].0[pi / 64] & (1u64 << (pi % 64))) != 0 {
                                        let bit = 1u64 << (ci % 64);
                                        if (reqs[conclusion].0[ci / 64] & bit) == 0 {
                                            reqs[conclusion].0[ci / 64] |= bit;
                                            changed = true;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            // If any existential variable has zero property constraints, any space matches it,
            // so we cannot filter out spaces by property bits.
            if reqs
                .iter()
                .any(|(rp, rn)| rp.iter().all(|&w| w == 0) && rn.iter().all(|&w| w == 0))
            {
                return (has_sp, has_fam, Vec::new());
            }
            (has_sp, has_fam, reqs)
        }

        fn space_passes_filter(
            kb: &KbIndex,
            si: usize,
            has_sp: bool,
            var_reqs: &[(Vec<u64>, Vec<u64>)],
        ) -> bool {
            if !has_sp {
                return kb.kb.spaces[si].family.is_some();
            }
            if var_reqs.is_empty() {
                return true;
            }
            let sp = &kb.space_pos_bits[si];
            let sn = &kb.space_neg_bits[si];
            var_reqs.iter().any(|(rp, rn)| {
                (0..kb.prop_words).all(|w| (sp[w] & rn[w]) == 0 && (sn[w] & rp[w]) == 0)
            })
        }

        let (pos_has_sp, pos_has_fam, pos_var_reqs) = sweep_space_filter(kb, &pos_nnf);
        let (neg_has_sp, neg_has_fam, neg_var_reqs) = sweep_space_filter(kb, &neg_nnf);

        let include_card_ax =
            !query.card_assumptions.is_empty() || formula_has_card_or_bridge(&query.formula, kb);
        let small_char_space_relevant = kb.kb.spaces.iter().enumerate().any(|(si, sp)| {
            let uses_small = sp.cardinals.iter().any(|cf| {
                matches!(
                    cf.left.as_str(),
                    "bounding" | "splitting" | "tower" | "pseudoIntersection"
                ) || matches!(
                    cf.right.as_str(),
                    "bounding" | "splitting" | "tower" | "pseudoIntersection"
                )
            });
            uses_small
                && (space_passes_filter(kb, si, pos_has_sp, &pos_var_reqs)
                    || space_passes_filter(kb, si, neg_has_sp, &neg_var_reqs))
        });
        let include_small_card_ax = include_card_ax
            && (formula_uses_small_chars(&query.formula)
                || query
                    .card_assumptions
                    .iter()
                    .any(|(l, _, r)| card_expr_uses_small_chars(l) || card_expr_uses_small_chars(r))
                || small_char_space_relevant);
        let mut query_ops = HashSet::new();
        collect_formula_ops(&query.formula, &mut query_ops);
        let base_sig = effective_theory_signature(
            kb,
            &base_closed,
            &query_axioms,
            include_card_ax,
            include_small_card_ax,
            Some(&query_ops),
        );
        let base_space_set: HashSet<usize> = base_sig.0.iter().copied().collect();
        let base_imp_set: HashSet<usize> = base_sig.1.iter().copied().collect();
        let base_ind_set: HashSet<(usize, usize)> = base_sig.3.iter().copied().collect();
        let mut seen_pos_th = HashSet::new();
        let mut seen_neg_th = HashSet::new();
        let mut seen_pos_sp: HashSet<(usize, Vec<usize>)> = HashSet::new();
        let mut seen_neg_sp: HashSet<(usize, Vec<usize>)> = HashSet::new();
        let mut seen_pos_zfc_delta: HashSet<(usize, Vec<usize>)> = HashSet::new();
        let mut seen_neg_zfc_delta: HashSet<(usize, Vec<usize>)> = HashSet::new();
        seen_pos_th.insert((
            base_sig.1.clone(),
            base_sig.2.clone(),
            base_sig.4.clone(),
            base_sig.5.clone(),
        ));
        seen_neg_th.insert((
            base_sig.1.clone(),
            base_sig.2.clone(),
            base_sig.4.clone(),
            base_sig.5.clone(),
        ));

        // Exact propositional clause-satisfaction check: a ZFC-available space `si` whose
        // ZFC forced bits already satisfy EVERY clause in `delta_imps` has the exact same
        // SAT models under `ZFC ∪ delta_imps` as under `ZFC`.
        let compile_delta_imps = |delta_indices: &[usize]| -> Vec<(usize, Vec<(usize, bool)>, Option<(usize, bool)>)> {
            delta_indices
                .iter()
                .map(|&imp_i| {
                    let imp = &kb.kb.implications[imp_i];
                    let hyps: Vec<(usize, bool)> = imp
                        .hypotheses
                        .iter()
                        .filter_map(|(p, v)| kb.prop_idx.get(p).map(|&pi| (pi, *v)))
                        .collect();
                    let concl = imp
                        .conclusion
                        .as_ref()
                        .and_then(|(p, v)| kb.prop_idx.get(p).map(|&pi| (pi, *v)));
                    (imp_i, hyps, concl)
                })
                .collect()
        };
        let space_unsat_delta_imps = |si: usize,
                                      compiled: &[(usize, Vec<(usize, bool)>, Option<(usize, bool)>)]|
         -> Vec<usize> {
            let sp = &kb.space_pos_bits[si];
            let sn = &kb.space_neg_bits[si];
            let mut out = Vec::new();
            for (imp_i, hyps, concl) in compiled {
                let mut satisfied = false;
                for &(pi, v) in hyps {
                    let w = pi / 64;
                    let b = 1u64 << (pi % 64);
                    // Hypothesis `(pi, v)` is falsified => clause literal `~(pi, v)` is TRUE.
                    if (v && (sn[w] & b) != 0) || (!v && (sp[w] & b) != 0) {
                        satisfied = true;
                        break;
                    }
                }
                if !satisfied {
                    if let Some((cpi, cv)) = *concl {
                        let w = cpi / 64;
                        let b = 1u64 << (cpi % 64);
                        if (cv && (sp[w] & b) != 0) || (!cv && (sn[w] & b) != 0) {
                            satisfied = true;
                        }
                    }
                }
                if !satisfied {
                    out.push(*imp_i);
                }
            }
            out
        };

        struct SweepJob {
            extra_lits: Vec<String>,
            ext_closed: HashSet<String>,
            large_cardinal: bool,
            try_pos: bool,
            try_neg: bool,
            pos_allowed: Option<HashSet<String>>,
            neg_allowed: Option<HashSet<String>>,
            delta_imps: Option<Vec<CompiledDeltaImp>>,
            changed_spaces: HashSet<usize>,
        }

        let query_ops_inert = query_ops.iter().all(|op| {
            !kb.kb.transfers.iter().any(|t| t.operator == *op)
                && !kb
                    .kb
                    .spaces
                    .iter()
                    .any(|s| s.construction.as_ref().is_some_and(|c| c.operator == *op))
        });
        let mut jobs: Vec<SweepJob> = Vec::new();
        for (extra_lits, ext_closed, large_cardinal) in candidate_extensions(
            kb,
            &base_closed,
            &query.card_assumptions,
            &query_axioms,
            include_card_ax,
            include_small_card_ax,
        ) {
            let sig = effective_theory_signature(
                kb,
                &ext_closed,
                &query_axioms,
                include_card_ax,
                include_small_card_ax,
                Some(&query_ops),
            );
            let th_sig = (
                sig.1.clone(),
                sig.2.clone(),
                sig.4.clone(),
                sig.5.clone(),
            );
            let new_pos_th = seen_pos_th.insert(th_sig.clone());
            let new_neg_th = seen_neg_th.insert(th_sig);

            let mut ind_by_space: std::collections::HashMap<usize, Vec<usize>> =
                std::collections::HashMap::new();
            for &(si, ci) in &sig.3 {
                ind_by_space.entry(si).or_default().push(ci);
            }
            let mut new_space_keys: Vec<(usize, Vec<usize>)> = Vec::new();
            for &si in &sig.0 {
                if !base_space_set.contains(&si) {
                    new_space_keys.push((si, ind_by_space.get(&si).cloned().unwrap_or_default()));
                }
            }
            for &(si, ci) in &sig.3 {
                if !base_ind_set.contains(&(si, ci)) && base_space_set.contains(&si) {
                    new_space_keys.push((si, ind_by_space.get(&si).cloned().unwrap_or_default()));
                }
            }
            let unseen_pos_keys: Vec<(usize, Vec<usize>)> = new_space_keys
                .iter()
                .filter(|k| {
                    !seen_pos_sp.contains(*k)
                        && space_passes_filter(kb, k.0, pos_has_sp, &pos_var_reqs)
                })
                .cloned()
                .collect();
            let unseen_neg_keys: Vec<(usize, Vec<usize>)> = new_space_keys
                .iter()
                .filter(|k| {
                    !seen_neg_sp.contains(*k)
                        && space_passes_filter(kb, k.0, neg_has_sp, &neg_var_reqs)
                })
                .cloned()
                .collect();
            let unseen_pos_sp: HashSet<String> = unseen_pos_keys
                .iter()
                .map(|(si, _)| kb.kb.spaces[*si].id.clone())
                .collect();
            let unseen_neg_sp: HashSet<String> = unseen_neg_keys
                .iter()
                .map(|(si, _)| kb.kb.spaces[*si].id.clone())
                .collect();

            let mut try_pos = new_pos_th || (pos_has_exists && !unseen_pos_sp.is_empty());
            let mut try_neg = new_neg_th || (neg_has_exists && !unseen_neg_sp.is_empty());
            if !try_pos && !try_neg {
                continue;
            }
            let only_imps_changed = sig.2 == base_sig.2 && sig.4 == base_sig.4 && sig.5 == base_sig.5;
            let compiled_delta = if only_imps_changed && ((try_pos && new_pos_th) || (try_neg && new_neg_th)) {
                let delta_indices: Vec<usize> = sig
                    .1
                    .iter()
                    .copied()
                    .filter(|i| !base_imp_set.contains(i))
                    .collect();
                Some(compile_delta_imps(&delta_indices))
            } else {
                None
            };
            let pos_allowed = if try_pos && !new_pos_th && pos_has_exists {
                seen_pos_sp.extend(unseen_pos_keys.iter().cloned());
                Some(unseen_pos_sp)
            } else if try_pos
                && new_pos_th
                && pos_has_exists
                && only_imps_changed
                && query_ops_inert
                && !pos_has_fam
            {
                let mut allowed = unseen_pos_sp;
                seen_pos_sp.extend(unseen_pos_keys.iter().cloned());
                if let Some(ref cdelta) = compiled_delta {
                    if !cdelta.is_empty() {
                        for &si in &base_space_set {
                            if !space_passes_filter(kb, si, pos_has_sp, &pos_var_reqs) {
                                continue;
                            }
                            let unsat = space_unsat_delta_imps(si, cdelta);
                            if !unsat.is_empty() && seen_pos_zfc_delta.insert((si, unsat)) {
                                allowed.insert(kb.kb.spaces[si].id.clone());
                            }
                        }
                    }
                }
                if allowed.is_empty() {
                    try_pos = false;
                    None
                } else {
                    Some(allowed)
                }
            } else {
                None
            };
            let neg_allowed = if try_neg && !new_neg_th && neg_has_exists {
                seen_neg_sp.extend(unseen_neg_keys.iter().cloned());
                Some(unseen_neg_sp)
            } else if try_neg
                && new_neg_th
                && neg_has_exists
                && only_imps_changed
                && query_ops_inert
                && !neg_has_fam
            {
                let mut allowed = unseen_neg_sp;
                seen_neg_sp.extend(unseen_neg_keys.iter().cloned());
                if let Some(ref cdelta) = compiled_delta {
                    if !cdelta.is_empty() {
                        for &si in &base_space_set {
                            if !space_passes_filter(kb, si, neg_has_sp, &neg_var_reqs) {
                                continue;
                            }
                            let unsat = space_unsat_delta_imps(si, cdelta);
                            if !unsat.is_empty() && seen_neg_zfc_delta.insert((si, unsat)) {
                                allowed.insert(kb.kb.spaces[si].id.clone());
                            }
                        }
                    }
                }
                if allowed.is_empty() {
                    try_neg = false;
                    None
                } else {
                    Some(allowed)
                }
            } else {
                None
            };
            if !try_pos && !try_neg {
                continue;
            }
            let changed_spaces: HashSet<usize> = if only_imps_changed && !base_forced_models.is_empty() {
                new_space_keys.iter().map(|(si, _)| *si).collect()
            } else {
                HashSet::new()
            };
            jobs.push(SweepJob {
                extra_lits,
                ext_closed,
                large_cardinal,
                try_pos,
                try_neg,
                pos_allowed,
                neg_allowed,
                delta_imps: if only_imps_changed && !base_forced_models.is_empty() {
                    compiled_delta
                } else {
                    None
                },
                changed_spaces,
            });
        }

        /// What one sweep job found, and the sides that the deadline left undecided.
        #[derive(Default)]
        struct SweepOutcome {
            found: Option<(bool, ProofNode)>,
            yes_cut: bool,
            no_cut: bool,
        }

        let eval_job = |job: &SweepJob, need_yes: bool, need_no: bool| -> SweepOutcome {
            let mut out = SweepOutcome::default();
            let try_pos = need_yes && job.try_pos;
            let try_neg = need_no && job.try_neg;
            if !try_pos && !try_neg {
                return out;
            }
            if sweep_deadline.is_expired() {
                out.yes_cut = try_pos;
                out.no_cut = try_neg;
                return out;
            }
            let mut base_env = DpllEnv::new(kb, job.ext_closed.clone());
            if base_env
                .assert_card_assumptions(&query.card_assumptions, kb)
                .is_err()
            {
                return out;
            }
            if try_neg && !neg_has_exists {
                let mut p_neg = ProverState::new(kb, sweep_budget, sweep_deadline);
                if let Some(ref di) = job.delta_imps {
                    p_neg = p_neg.with_delta_prune(&base_forced_models, di, &job.changed_spaces);
                }
                match p_neg.prove_or_time_out(&base_env, &neg_nnf) {
                    Ok(Some(proof)) => {
                        out.found = Some((false, proof));
                        return out;
                    }
                    Ok(None) => {}
                    Err(()) => out.no_cut = true,
                }
            }
            if try_pos {
                let mut p_pos = match &job.pos_allowed {
                    Some(allowed) => {
                        ProverState::new(kb, sweep_budget, sweep_deadline).with_allowed_spaces(allowed.clone())
                    }
                    None => ProverState::new(kb, sweep_budget, sweep_deadline),
                };
                if let Some(ref di) = job.delta_imps {
                    p_pos = p_pos.with_delta_prune(&base_forced_models, di, &job.changed_spaces);
                }
                match p_pos.prove_or_time_out(&base_env, &pos_nnf) {
                    Ok(Some(proof)) => {
                        out.found = Some((true, proof));
                        return out;
                    }
                    Ok(None) => {}
                    Err(()) => out.yes_cut = true,
                }
            }
            if try_neg && neg_has_exists {
                let mut p_neg = match &job.neg_allowed {
                    Some(allowed) => {
                        ProverState::new(kb, sweep_budget, sweep_deadline).with_allowed_spaces(allowed.clone())
                    }
                    None => ProverState::new(kb, sweep_budget, sweep_deadline),
                };
                if let Some(ref di) = job.delta_imps {
                    p_neg = p_neg.with_delta_prune(&base_forced_models, di, &job.changed_spaces);
                }
                match p_neg.prove_or_time_out(&base_env, &neg_nnf) {
                    Ok(Some(proof)) => {
                        out.found = Some((false, proof));
                        return out;
                    }
                    Ok(None) => {}
                    Err(()) => out.no_cut = true,
                }
            }
            out
        };

        #[cfg(not(target_arch = "wasm32"))]
        // `None` for a job that was never started.
        let job_results: Vec<Option<SweepOutcome>> = {
            use std::sync::atomic::{AtomicUsize, Ordering};
            static ACTIVE_SWEEPS: AtomicUsize = AtomicUsize::new(0);
            struct SweepCallerGuard;
            impl Drop for SweepCallerGuard {
                fn drop(&mut self) {
                    ACTIVE_SWEEPS.fetch_sub(1, Ordering::AcqRel);
                }
            }
            let active = ACTIVE_SWEEPS.fetch_add(1, Ordering::AcqRel) + 1;
            let _caller_guard = SweepCallerGuard;
            let n = jobs.len();
            let threads = if n >= 2 {
                let avail = std::thread::available_parallelism().map_or(1, |c| c.get());
                (avail / active).max(1).min(n).min(8)
            } else {
                1
            };
            if threads <= 1 {
                let mut out = Vec::with_capacity(n);
                let mut has_yes = false;
                let mut has_no = false;
                for job in &jobs {
                    if sweep_deadline.is_expired() || (has_yes && has_no) {
                        out.push(None);
                        continue;
                    }
                    let res = eval_job(job, !has_yes, !has_no);
                    if let Some((is_yes, _)) = &res.found {
                        if *is_yes {
                            has_yes = true;
                        } else {
                            has_no = true;
                        }
                    }
                    out.push(Some(res));
                }
                out
            } else {
                let next = AtomicUsize::new(0);
                // Track earliest job index that already proved yes / no so later jobs skip that side.
                let best_yes = AtomicUsize::new(usize::MAX);
                let best_no = AtomicUsize::new(usize::MAX);
                let parts: Vec<Vec<(usize, SweepOutcome)>> =
                    std::thread::scope(|scope| {
                        let jobs_ref = &jobs;
                        let eval_ref = &eval_job;
                        let next_ref = &next;
                        let by_ref = &best_yes;
                        let bn_ref = &best_no;
                        let handles: Vec<_> = (0..threads)
                            .map(|_| {
                                scope.spawn(move || {
                                    crate::research::with_parallel_sweep_guard(|| {
                                        let mut local = Vec::new();
                                        loop {
                                            let i = next_ref.fetch_add(1, Ordering::Relaxed);
                                            if i >= n || sweep_deadline.is_expired() {
                                                break;
                                            }
                                            let need_yes = i < by_ref.load(Ordering::Relaxed);
                                            let need_no = i < bn_ref.load(Ordering::Relaxed);
                                            if !need_yes && !need_no {
                                                break;
                                            }
                                            let res = eval_ref(&jobs_ref[i], need_yes, need_no);
                                            if let Some((is_yes, _)) = &res.found {
                                                if *is_yes {
                                                    by_ref.fetch_min(i, Ordering::Relaxed);
                                                } else {
                                                    bn_ref.fetch_min(i, Ordering::Relaxed);
                                                }
                                            }
                                            local.push((i, res));
                                        }
                                        local
                                    })
                                })
                            })
                            .collect();
                        handles
                            .into_iter()
                            .map(|h| h.join().expect("sweep worker panicked"))
                            .collect()
                    });
                let mut slots: Vec<Option<SweepOutcome>> = (0..n).map(|_| None).collect();
                for part in parts {
                    for (i, r) in part {
                        slots[i] = Some(r);
                    }
                }
                slots
            }
        };

        #[cfg(target_arch = "wasm32")]
        // `None` for a job that was never started.
        let job_results: Vec<Option<SweepOutcome>> = {
            let mut out = Vec::with_capacity(jobs.len());
            let mut has_yes = false;
            let mut has_no = false;
            for job in &jobs {
                if sweep_deadline.is_expired() || (has_yes && has_no) {
                    out.push(None);
                    continue;
                }
                let res = eval_job(job, !has_yes, !has_no);
                if let Some((is_yes, _)) = &res.found {
                    if *is_yes {
                        has_yes = true;
                    } else {
                        has_no = true;
                    }
                }
                out.push(Some(res));
            }
            out
        };

        // Only the first job that settles a side is reported, so later jobs are skipped on purpose.
        // A job before that one which never started was dropped by the deadline.
        let first_settling = |side: bool| {
            job_results
                .iter()
                .position(|r| matches!(r, Some(SweepOutcome { found: Some((s, _)), .. }) if *s == side))
                .unwrap_or(jobs.len())
        };
        let (first_yes, first_no) = (first_settling(true), first_settling(false));
        conditional_incomplete = jobs.iter().zip(&job_results).enumerate().any(|(i, (job, res))| {
            let (yes_cut, no_cut) =
                res.as_ref().map_or((job.try_pos, job.try_neg), |r| (r.yes_cut, r.no_cut));
            (yes_cut && i < first_yes) || (no_cut && i < first_no)
        });

        for (job, outcome) in jobs.into_iter().zip(job_results) {
            if yes_branch.is_some() && no_branch.is_some() {
                break;
            }
            if let Some((is_yes, proof_node)) = outcome.and_then(|r| r.found) {
                if (is_yes && yes_branch.is_some()) || (!is_yes && no_branch.is_some()) {
                    continue;
                }
                let mut full_axioms = base_lits.clone();
                for l in &job.extra_lits {
                    if !full_axioms.contains(l) {
                        full_axioms.push(l.clone());
                    }
                }
                let proof = render_proof(
                    &proof_node,
                    &query.formula,
                    is_yes,
                    &full_axioms,
                    &query.card_assumptions,
                    kb,
                );
                let mut display_axioms = full_axioms;
                for (l, op, r) in &query.card_assumptions {
                    display_axioms.push(format!("{l} {} {r}", op.symbol()));
                }
                let ans = ConditionalAnswer {
                    axioms: display_axioms,
                    large_cardinal: job.large_cardinal,
                    answer: if is_yes { "yes".to_string() } else { "no".to_string() },
                    proof,
                };
                if is_yes && yes_branch.is_none() {
                    yes_branch = Some(ans.clone());
                    conditional.push(ans);
                } else if !is_yes && no_branch.is_none() {
                    no_branch = Some(ans.clone());
                    conditional.push(ans);
                }
            }
        }
    }

    if let (Some(yb), Some(nb)) = (yes_branch, no_branch) {
        let (yes, no) = if budget.max_witnesses.is_some() {
            let ym = if !yb.proof.witness_assignments.is_empty() {
                collect_matches_for_formula(
                    &query.formula.to_nnf(),
                    &yb.proof.witness_assignments,
                    kb,
                    &base_lits,
                    &base_closed,
                    &query.card_assumptions,
                    true,
                    SearchBudget {
                        include_partial: false,
                        ..budget
                    },
                    deadline,
                )
            } else {
                CollectedMatches::default()
            };
            let nm = if !nb.proof.witness_assignments.is_empty() {
                collect_matches_for_formula(
                    &query.formula.negate_nnf(),
                    &nb.proof.witness_assignments,
                    kb,
                    &base_lits,
                    &base_closed,
                    &query.card_assumptions,
                    true,
                    SearchBudget {
                        include_partial: false,
                        ..budget
                    },
                    deadline,
                )
            } else {
                CollectedMatches::default()
            };
            (ym, nm)
        } else {
            (CollectedMatches::default(), CollectedMatches::default())
        };
        return Ok(QueryResult::Independent {
            canonical_query,
            base_axioms: base_display,
            yes_branch: yb,
            no_branch: nb,
            yes_matches: yes.conditional_matches,
            no_matches: no.conditional_matches,
            matches_incomplete: yes.extra_matches_cut || no.extra_matches_cut,
        });
    }

    conditional.sort_by(|a, b| {
        a.large_cardinal
            .cmp(&b.large_cardinal)
            .then_with(|| a.axioms.len().cmp(&b.axioms.len()))
            .then_with(|| a.answer.cmp(&b.answer))
    });

    let collected = if budget.max_witnesses.is_some() || budget.include_partial {
        let primary_w = conditional
            .iter()
            .find(|c| c.answer == "yes")
            .map(|c| c.proof.witness_assignments.as_slice())
            .unwrap_or(&[]);
        collect_matches_for_formula(
            &query.formula.to_nnf(),
            primary_w,
            kb,
            &base_lits,
            &base_closed,
            &query.card_assumptions,
            sweep_axioms,
            budget,
            deadline,
        )
    } else {
        CollectedMatches::default()
    };

    let impact = analyze_impact(&query.formula, kb, &base_closed, deadline);
    let base_desc = if base_display.is_empty() {
        "ZFC".to_string()
    } else {
        format!("ZFC + {}", base_display.join(", "))
    };
    let note = if let Some(first) = conditional.first() {
        let lc = if first.large_cardinal {
            " (relative to large cardinals)"
        } else {
            ""
        };
        if first.answer == "yes" {
            format!(
                "Unknown in {base_desc} — consistent (YES holds under {}{lc}); whether it holds in all models of {base_desc} is open.",
                first.axioms.join(", ")
            )
        } else {
            format!(
                "Unknown in {base_desc} — consistent negation (NO holds under {}{lc}); whether it fails in all models of {base_desc} is open.",
                first.axioms.join(", ")
            )
        }
    } else {
        format!("Unknown from the current verified theory under {base_desc}.")
    };

    Ok(QueryResult::Unknown {
        canonical_query,
        base_axioms: base_display,
        conditional,
        conditional_incomplete,
        impact,
        note,
        conditional_matches: collected.conditional_matches,
        partial_matches: collected.partial_matches,
        matches_incomplete: collected.extra_matches_cut,
    })
}

#[derive(Default)]
struct CollectedMatches {
    matches: Vec<WitnessMatch>,
    conditional_matches: Vec<WitnessMatch>,
    partial_matches: Vec<WitnessMatch>,
    /// The deadline stopped the collection, so `matches` may be missing entries.
    matches_cut: bool,
    /// Likewise for `conditional_matches` or `partial_matches`, where these were asked for.
    extra_matches_cut: bool,
}

fn flatten_and_conjuncts<'a>(f: &'a Formula, out: &mut Vec<&'a Formula>) {
    match f {
        Formula::And(items) => {
            for item in items {
                flatten_and_conjuncts(item, out);
            }
        }
        Formula::True => {}
        other => out.push(other),
    }
}

fn exact_prop_lit_for_var(var: &str, f: &Formula, kb: &KbIndex) -> Option<(usize, bool)> {
    match f {
        Formula::Atom(Atom::Prop { prop, space }) => {
            if matches!(space, SpaceExpr::Var { name } if name == var) {
                kb.prop_idx.get(prop).map(|&pi| (pi, true))
            } else {
                None
            }
        }
        Formula::Atom(Atom::CardCmp { left, op, right }) => {
            crate::cardinal::card_cmp_to_exact_prop_lit(var, left, *op, right, kb)
        }
        Formula::Not(inner) => match inner.as_ref() {
            Formula::Atom(Atom::Prop { prop, space }) => {
                if matches!(space, SpaceExpr::Var { name } if name == var) {
                    kb.prop_idx.get(prop).map(|&pi| (pi, false))
                } else {
                    None
                }
            }
            Formula::Atom(Atom::CardCmp { left, op, right }) => {
                crate::cardinal::card_cmp_to_exact_prop_lit(var, left, *op, right, kb)
                    .map(|(pi, v)| (pi, !v))
            }
            _ => None,
        },
        _ => None,
    }
}

/// Collect multiple verified matches, conditional matches, and partial/possible matches for an
/// existential formula `exists(x, ...)` (or multi-variable `exists(x, y, ...)`).
#[allow(clippy::too_many_arguments)]
fn collect_matches_for_formula(
    formula_nnf: &Formula,
    primary_witness: &[(String, String)],
    kb: &KbIndex,
    base_lits: &[String],
    base_closed: &HashSet<String>,
    card_assumptions: &[(CardExpr, CmpOp, CardExpr)],
    sweep_axioms: bool,
    budget: SearchBudget,
    deadline: Deadline,
) -> CollectedMatches {
    let max_w = budget.max_witnesses.unwrap_or(200).clamp(1, 500);
    let Formula::Quant {
        quant: Quantifier::Exists,
        var,
        sort: Sort::Space,
        body,
    } = formula_nnf
    else {
        return CollectedMatches::default();
    };

    // Multi-variable existential `exists(x, exists(y, ...))`: collect distinct verified tuples.
    if matches!(
        body.as_ref(),
        Formula::Quant {
            quant: Quantifier::Exists,
            sort: Sort::Space,
            ..
        }
    ) {
        return collect_multi_var_matches(
            formula_nnf,
            primary_witness,
            kb,
            base_closed,
            card_assumptions,
            budget,
            deadline,
            max_w.min(25),
        );
    }

    // Single-variable `exists(x : space, body)`: fast scan over the full space catalogue.
    let mut conjuncts = Vec::new();
    flatten_and_conjuncts(body, &mut conjuncts);
    if conjuncts.is_empty() {
        return CollectedMatches::default();
    }

    let mut direct_lits: Vec<(usize, bool, String)> = Vec::new();
    let mut extra_conjuncts: Vec<(&Formula, String)> = Vec::new();
    for &c in &conjuncts {
        if let Some((pi, want)) = exact_prop_lit_for_var(var, c, kb) {
            direct_lits.push((pi, want, kb.kb.properties[pi].id.clone()));
        } else {
            extra_conjuncts.push((c, c.to_string()));
        }
    }

    let base_env_screen = DpllEnv::new(kb, base_closed.clone());
    let (screen_pos, screen_neg, _, _, card_funcs) = extract_var_hints(&base_env_screen, var, body, kb);

    let mut space_order: Vec<usize> = (0..kb.kb.spaces.len()).collect();
    space_order.sort_by_key(|&si| {
        let sp = &kb.kb.spaces[si];
        // Preserve the canonical spaces (ranks below the elementary families in
        // query_kb.py). Their bounds can follow indirectly from other invariants.
        // Then try spaces with relevant cardinal data before the remaining tail.
        let defer = sp.simplicity_rank >= 100
            && !card_funcs.is_empty()
            && !sp.cardinals.iter().any(|cf| {
                card_funcs.iter().any(|f| cf.left == *f || cf.right == *f)
            });
        (defer, sp.simplicity_rank, sp.id.len(), &sp.id)
    });

    // Soft deadline for extra-conjunct prover checks so collection never triggers a timeout error.
    let soft_deadline = deadline.sub_deadline_fraction(0.65);
    let check_budget = SearchBudget {
        max_construction_depth: 0,
        max_construction_nodes: 0,
        max_candidates_per_var: 16,
        max_prover_nodes: 80,
        timeout_ms: budget.timeout_ms,
        max_witnesses: None,
        include_partial: false,
    };

    let mut out = CollectedMatches::default();
    let mut seen_zfc: HashSet<String> = HashSet::new();
    let mut seen_cond: HashSet<String> = HashSet::new();
    let mut partial_ranked: Vec<(usize, u32, usize, WitnessMatch)> = Vec::new();
    let mut cond_ranked: Vec<(usize, u32, usize, WitnessMatch)> = Vec::new();

    // If the primary witness is a constructed (non-named) space, keep it first in ZFC matches.
    if primary_witness.len() == 1 && !kb.space_idx.contains_key(&primary_witness[0].1) {
        seen_zfc.insert(primary_witness[0].1.clone());
        out.matches.push(WitnessMatch {
            assignments: primary_witness.to_vec(),
            axioms: Vec::new(),
            unknown: Vec::new(),
        });
    }

    let mut extra_evals = 0usize;
    let mut cut = false;
    let mut base_sp_env: Option<Result<DpllEnv, ()>> = None;

    struct ExtraCand {
        si: usize,
        extra_axioms: Vec<String>,
        sp_axioms_owned: Option<HashSet<String>>,
        unknown_labels: Vec<String>,
    }
    let mut extra_cands: Vec<ExtraCand> = Vec::new();

    for si in space_order {
        if !extra_conjuncts.is_empty() {
            if extra_evals >= 120 {
                break;
            }
            if soft_deadline.is_expired() {
                cut = true;
                break;
            }
        }
        let sp = &kb.kb.spaces[si];
        let mut extra_axioms: Vec<String> = sp
            .requires
            .iter()
            .filter(|r| !base_closed.contains(*r))
            .cloned()
            .collect();

        if !extra_axioms.is_empty() && !sweep_axioms {
            continue;
        }

        let sp_axioms_owned: Option<HashSet<String>> = if extra_axioms.is_empty() {
            None
        } else {
            let mut combined = base_lits.to_vec();
            for r in &sp.requires {
                if !combined.contains(r) {
                    combined.push(r.clone());
                }
            }
            let Ok(closed) = close_axioms(kb, &combined) else {
                continue;
            };
            if !card_assumptions.is_empty()
                && !axioms_imply_card_assumptions(&closed, card_assumptions, kb)
            {
                let mut test_env = DpllEnv::new(kb, closed.clone());
                if test_env.assert_card_assumptions(card_assumptions, kb).is_err() {
                    continue;
                }
            }
            Some(closed)
        };
        let sp_axioms: &HashSet<String> = sp_axioms_owned.as_ref().unwrap_or(base_closed);

        // Borrow precomputed bitsets when possible (fast path: zero allocation!).
        let owned_bits;
        let (pos_bits, neg_bits): (&[u64], &[u64]) =
            if sp_axioms.is_empty() && sp.requires.is_empty() {
                (&kb.space_pos_bits[si], &kb.space_neg_bits[si])
            } else if extra_axioms.len() == sp.requires.len() && base_closed.is_empty() {
                // Space's own `pos_props`/`neg_props` are already computed under `sp.requires`!
                (&kb.space_pos_bits[si], &kb.space_neg_bits[si])
            } else {
                owned_bits = crate::research::space_bits_under_axioms(kb, si, sp_axioms);
                (&owned_bits.0, &owned_bits.1)
            };

        // Fast bitset contradiction check against all required/implied properties.
        let mut contradicted = false;
        for w in 0..kb.prop_words {
            if (pos_bits[w] & screen_neg[w]) != 0 || (neg_bits[w] & screen_pos[w]) != 0 {
                contradicted = true;
                break;
            }
        }
        if contradicted {
            continue;
        }

        // Check direct / cardinal-bridged property literals.
        let mut unknown_labels: Vec<String> = Vec::new();
        let mut unknown_prop_lits: Vec<(usize, bool, String)> = Vec::new();
        for &(pi, want, ref label) in &direct_lits {
            let satisfied = if want {
                (pos_bits[pi / 64] & (1u64 << (pi % 64))) != 0
            } else {
                (neg_bits[pi / 64] & (1u64 << (pi % 64))) != 0
            };
            if !satisfied {
                if !unknown_labels.contains(label) {
                    unknown_labels.push(label.clone());
                }
                unknown_prop_lits.push((pi, want, label.clone()));
            }
        }

        // Check space-level independent cases if all remaining unknowns are covered by them.
        if !unknown_prop_lits.is_empty()
            && sweep_axioms
            && !sp.independent_cases.is_empty()
            && extra_conjuncts.is_empty()
        {
            let mut needed_case_axioms: Vec<String> = Vec::new();
            let mut all_covered = true;
            for &(pi, want, _) in &unknown_prop_lits {
                let pname = &kb.kb.properties[pi].id;
                if let Some(ic) = sp
                    .independent_cases
                    .iter()
                    .find(|ic| ic.property == *pname && ic.value == want)
                {
                    for ax in &ic.axioms {
                        if !sp_axioms.contains(ax) && !needed_case_axioms.contains(ax) {
                            needed_case_axioms.push(ax.clone());
                        }
                    }
                } else {
                    all_covered = false;
                    break;
                }
            }
            if all_covered && !needed_case_axioms.is_empty() {
                let mut combined = base_lits.to_vec();
                for r in &sp.requires {
                    if !combined.contains(r) {
                        combined.push(r.clone());
                    }
                }
                for ax in &needed_case_axioms {
                    if !combined.contains(ax) {
                        combined.push(ax.clone());
                    }
                }
                if close_axioms(kb, &combined).is_ok() {
                    let mut full_extra = extra_axioms.clone();
                    for ax in needed_case_axioms {
                        if !full_extra.contains(&ax) {
                            full_extra.push(ax);
                        }
                    }
                    if seen_cond.insert(sp.id.clone()) {
                        cond_ranked.push((
                            full_extra.len(),
                            sp.simplicity_rank,
                            si,
                            WitnessMatch {
                                assignments: vec![(var.clone(), sp.id.clone())],
                                axioms: full_extra,
                                unknown: Vec::new(),
                            },
                        ));
                    }
                    // Also allow the base ZFC space to appear as a partial match if `extra_axioms` is empty.
                }
            }
        }

        // Defer non-property / non-bridged conjuncts (e.g. `|x| > aleph_1`, `x embeds in ...`)
        // to batch evaluation across threads below.
        if !extra_conjuncts.is_empty() {
            if !extra_axioms.is_empty() && !unknown_labels.is_empty() {
                continue;
            }
            extra_evals += 1;
            extra_cands.push(ExtraCand {
                si,
                extra_axioms,
                sp_axioms_owned,
                unknown_labels,
            });
            continue;
        }

        if unknown_labels.is_empty() {
            if extra_axioms.is_empty() {
                if out.matches.len() < max_w && seen_zfc.insert(sp.id.clone()) {
                    out.matches.push(WitnessMatch {
                        assignments: vec![(var.clone(), sp.id.clone())],
                        axioms: Vec::new(),
                        unknown: Vec::new(),
                    });
                }
            } else if seen_cond.insert(sp.id.clone()) {
                extra_axioms.sort();
                cond_ranked.push((
                    extra_axioms.len(),
                    sp.simplicity_rank,
                    si,
                    WitnessMatch {
                        assignments: vec![(var.clone(), sp.id.clone())],
                        axioms: extra_axioms,
                        unknown: Vec::new(),
                    },
                ));
            }
        } else if budget.include_partial && extra_axioms.is_empty() {
            partial_ranked.push((
                unknown_labels.len(),
                sp.simplicity_rank,
                si,
                WitnessMatch {
                    assignments: vec![(var.clone(), sp.id.clone())],
                    axioms: Vec::new(),
                    unknown: unknown_labels,
                },
            ));
        }
    }

    if !extra_cands.is_empty() {
        let base_ok = base_sp_env.get_or_insert_with(|| {
            let mut e = DpllEnv::new(kb, base_closed.clone());
            if e.assert_card_assumptions(card_assumptions, kb).is_err() {
                Err(())
            } else {
                Ok(e)
            }
        });
        let base_env_ref: Option<&DpllEnv> = base_ok.as_ref().ok();
        // The unknown conjuncts of a candidate, `None` if it is ruled out, or `Err(())` out of time.
        let eval_cand = |cand: &ExtraCand| -> Result<Option<Vec<String>>, ()> {
            if soft_deadline.is_expired() {
                return Err(());
            }
            let owned_env: DpllEnv;
            let sp_env: &DpllEnv = if cand.extra_axioms.is_empty() {
                let Some(base_env) = base_env_ref else {
                    return Ok(None);
                };
                base_env
            } else {
                let mut e = DpllEnv::new(
                    kb,
                    cand.sp_axioms_owned
                        .as_ref()
                        .unwrap_or(base_closed)
                        .clone(),
                );
                if e.assert_card_assumptions(card_assumptions, kb).is_err() {
                    return Ok(None);
                }
                owned_env = e;
                &owned_env
            };
            let sp = &kb.kb.spaces[cand.si];
            let sp_expr = SpaceExpr::Named { id: sp.id.clone() };
            let mut p = ProverState::new(kb, check_budget, soft_deadline);
            let mut unknown_labels = cand.unknown_labels.clone();
            for (conj, label) in &extra_conjuncts {
                let sub = subst_space_formula(conj, var, &sp_expr);
                if p.prove_or_time_out(sp_env, &sub)?.is_some() {
                    continue;
                }
                if p.prove_or_time_out(sp_env, &sub.negate_nnf())?.is_some() {
                    return Ok(None);
                }
                if !unknown_labels.contains(label) {
                    unknown_labels.push(label.clone());
                }
            }
            Ok(Some(unknown_labels))
        };

        #[cfg(not(target_arch = "wasm32"))]
        let outcomes: Vec<Result<Option<Vec<String>>, ()>> = {
            let n = extra_cands.len();
            let threads = if n >= 4 {
                std::thread::available_parallelism()
                    .map_or(1, |c| c.get())
                    .min(8)
                    .min(n / 2)
                    .max(1)
            } else {
                1
            };
            if threads <= 1 {
                extra_cands.iter().map(eval_cand).collect()
            } else {
                let chunk_size = n.div_ceil(threads);
                let eval_ref = &eval_cand;
                std::thread::scope(|scope| {
                    let handles: Vec<_> = extra_cands
                        .chunks(chunk_size)
                        .map(|chunk| scope.spawn(move || chunk.iter().map(eval_ref).collect::<Vec<_>>()))
                        .collect();
                    handles
                        .into_iter()
                        .flat_map(|h| h.join().expect("match collector panicked"))
                        .collect()
                })
            }
        };

        #[cfg(target_arch = "wasm32")]
        let outcomes: Vec<Result<Option<Vec<String>>, ()>> = extra_cands.iter().map(eval_cand).collect();

        for (mut cand, outcome) in extra_cands.into_iter().zip(outcomes) {
            let unknown_labels = match outcome {
                Ok(Some(labels)) => labels,
                Ok(None) => continue,
                Err(()) => {
                    cut = true;
                    continue;
                }
            };
            let sp = &kb.kb.spaces[cand.si];
            if unknown_labels.is_empty() {
                if cand.extra_axioms.is_empty() {
                    if out.matches.len() < max_w && seen_zfc.insert(sp.id.clone()) {
                        out.matches.push(WitnessMatch {
                            assignments: vec![(var.clone(), sp.id.clone())],
                            axioms: Vec::new(),
                            unknown: Vec::new(),
                        });
                    }
                } else if seen_cond.insert(sp.id.clone()) {
                    cand.extra_axioms.sort();
                    cond_ranked.push((
                        cand.extra_axioms.len(),
                        sp.simplicity_rank,
                        cand.si,
                        WitnessMatch {
                            assignments: vec![(var.clone(), sp.id.clone())],
                            axioms: cand.extra_axioms,
                            unknown: Vec::new(),
                        },
                    ));
                }
            } else if budget.include_partial && cand.extra_axioms.is_empty() {
                partial_ranked.push((
                    unknown_labels.len(),
                    sp.simplicity_rank,
                    cand.si,
                    WitnessMatch {
                        assignments: vec![(var.clone(), sp.id.clone())],
                        axioms: Vec::new(),
                        unknown: unknown_labels,
                    },
                ));
            }
        }
    }

    cond_ranked.sort_by_key(|(ax_len, rank, si, _)| (*ax_len, *rank, *si));
    out.conditional_matches = cond_ranked
        .into_iter()
        .take(max_w)
        .map(|(_, _, _, m)| m)
        .collect();

    partial_ranked.sort_by_key(|(u_len, rank, si, _)| (*u_len, *rank, *si));
    out.partial_matches = partial_ranked
        .into_iter()
        .take(max_w)
        .map(|(_, _, _, m)| m)
        .collect();

    out.matches_cut = cut;
    out.extra_matches_cut = cut && (sweep_axioms || budget.include_partial);
    out
}

/// Collect multiple distinct verified witness tuples for `exists(x, exists(y, ...))`.
#[allow(clippy::too_many_arguments)]
fn collect_multi_var_matches(
    formula_nnf: &Formula,
    primary_witness: &[(String, String)],
    kb: &KbIndex,
    base_closed: &HashSet<String>,
    card_assumptions: &[(CardExpr, CmpOp, CardExpr)],
    budget: SearchBudget,
    deadline: Deadline,
    limit: usize,
) -> CollectedMatches {
    let mut out = CollectedMatches::default();
    let mut seen: HashSet<Vec<(String, String)>> = HashSet::new();
    if !primary_witness.is_empty() {
        seen.insert(primary_witness.to_vec());
        out.matches.push(WitnessMatch {
            assignments: primary_witness.to_vec(),
            axioms: Vec::new(),
            unknown: Vec::new(),
        });
    }
    if limit <= 1 {
        return out;
    }

    // Collect top-level existential space variables (currently 2-var fast enumeration).
    let Formula::Quant {
        quant: Quantifier::Exists,
        var: v1,
        sort: Sort::Space,
        body: b1,
    } = formula_nnf
    else {
        return out;
    };
    let Formula::Quant {
        quant: Quantifier::Exists,
        var: v2,
        sort: Sort::Space,
        body: inner,
    } = b1.as_ref()
    else {
        return out;
    };
    if matches!(inner.as_ref(), Formula::Quant { .. }) {
        return out;
    }

    let soft_deadline = deadline.sub_deadline_fraction(0.45);
    let mut base_env = DpllEnv::new(kb, base_closed.clone());
    if base_env.assert_card_assumptions(card_assumptions, kb).is_err() {
        return out;
    }
    let sub_budget = SearchBudget {
        max_construction_depth: 0,
        max_construction_nodes: 0,
        max_candidates_per_var: 16,
        max_prover_nodes: 80,
        timeout_ms: budget.timeout_ms,
        max_witnesses: None,
        include_partial: false,
    };
    let Ok(cands1) = generate_space_candidates(
        &base_env,
        v1,
        b1,
        &[],
        &[],
        kb,
        sub_budget,
        soft_deadline,
        None,
    ) else {
        out.matches_cut = true;
        return out;
    };
    let mut prover = ProverState::new(kb, sub_budget, soft_deadline);
    for c1 in cands1.into_iter().take(12) {
        if out.matches.len() >= limit {
            break;
        }
        if soft_deadline.is_expired() {
            out.matches_cut = true;
            break;
        }
        let s1 = c1.to_string();
        let sub1 = subst_space_formula(inner, v1, &c1);
        let Ok(cands2) = generate_space_candidates(
            &base_env,
            v2,
            &sub1,
            &[],
            &[],
            kb,
            sub_budget,
            soft_deadline,
            None,
        ) else {
            out.matches_cut = true;
            break;
        };
        for c2 in cands2.into_iter().take(12) {
            if out.matches.len() >= limit {
                break;
            }
            if soft_deadline.is_expired() {
                out.matches_cut = true;
                break;
            }
            let s2 = c2.to_string();
            let tup = vec![(v1.clone(), s1.clone()), (v2.clone(), s2)];
            if seen.contains(&tup) {
                continue;
            }
            let sub2 = subst_space_formula(&sub1, v2, &c2);
            match prover.prove_or_time_out(&base_env, &sub2) {
                Ok(Some(_)) => {
                    seen.insert(tup.clone());
                    out.matches.push(WitnessMatch {
                        assignments: tup,
                        axioms: Vec::new(),
                        unknown: Vec::new(),
                    });
                }
                Ok(None) => {}
                Err(()) => {
                    out.matches_cut = true;
                    return out;
                }
            }
        }
    }
    out
}

/// If `body` is a small disjunction `B1 | ... | Bk` or a conjunction containing 1–2 small
/// disjunctions `A & (B1 | ... | Bk)`, return the equivalent expanded branches
/// `[A & B1, ..., A & Bk]` so existential search gets full bitmask/construction pruning on each.
fn split_exists_disjunction(body: &Formula) -> Option<Vec<Formula>> {
    match body {
        Formula::Or(items) if (2..=8).contains(&items.len()) => Some(items.clone()),
        Formula::And(_) => {
            fn flatten_and<'a>(f: &'a Formula, out: &mut Vec<&'a Formula>) {
                match f {
                    Formula::And(items) => {
                        for it in items {
                            flatten_and(it, out);
                        }
                    }
                    other => out.push(other),
                }
            }
            let mut flat = Vec::new();
            flatten_and(body, &mut flat);
            let mut or_indices = Vec::new();
            for (idx, it) in flat.iter().enumerate() {
                if let Formula::Or(ds) = it {
                    if (2..=8).contains(&ds.len()) {
                        or_indices.push(idx);
                    }
                }
            }
            if or_indices.is_empty() || or_indices.len() > 2 {
                return None;
            }
            let split_idx = or_indices[0];
            let Formula::Or(ds) = flat[split_idx] else {
                return None;
            };
            let mut branches = Vec::with_capacity(ds.len());
            for d in ds {
                let mut parts = Vec::with_capacity(flat.len());
                for (idx, it) in flat.iter().enumerate() {
                    if idx == split_idx {
                        parts.push(d.clone());
                    } else {
                        parts.push((*it).clone());
                    }
                }
                branches.push(Formula::And(parts));
            }
            Some(branches)
        }
        _ => None,
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn a_search_that_dropped_candidates_counts_as_timed_out() {
        // No seed space is noncompact, so every member comes from the candidate search.
        let engine = crate::QueryEngine::from_kb(crate::tests::sample_kb());
        let query = engine
            .parse("exists(f : family, forall(x in f, ~compact(x) & t2(x)) & ~metrizable(prod(f)))")
            .unwrap();
        let goal = query.formula.to_nnf();
        let env = DpllEnv::new(&engine.index, HashSet::new());
        let run = |deadline| {
            ProverState::new(&engine.index, SearchBudget::default(), deadline)
                .prove_or_time_out(&env, &goal)
        };
        let ample = 1_000_000;
        let deadline = Deadline::after_checks(ample);
        assert!(run(deadline).unwrap().is_some());
        let used = ample - deadline.checks_left();
        assert!(used > 0);
        for checks in 0..used {
            assert!(run(Deadline::after_checks(checks)).is_err(), "stopped after {checks} checks");
        }
    }
}
