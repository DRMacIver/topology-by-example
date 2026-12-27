//! Candidate generation and witness search for existential quantifiers.
//!
//! Sources of space candidates (ordered from simplest/fastest to deepest):
//! 1. Already-bound symbolic space variables in scope (reflexivity / reuse)
//! 2. Parametric / structural constructors over bound variables (for `∀x ∃y` and relational queries)
//! 3. Canonical named spaces from the KB filtered by a fast bitmask scan
//! 4. Parametric family instantiations (`discrete(κ)`, `ordinal(α)`, etc.)
//! 5. Antichain-pruned operator construction search (`product`, `sum`, `countable-power`, etc.)

use crate::ast::{Atom, CardExpr, CmpOp, EmbedQuals, Formula, Quantifier, Sort, SpaceExpr};
use crate::env::DpllEnv;
use crate::kb::KbIndex;
use std::collections::{HashMap, HashSet};

/// Search resource limits.
#[derive(Debug, Clone, Copy)]
pub struct SearchBudget {
    pub max_construction_depth: usize,
    pub max_construction_nodes: usize,
    pub max_candidates_per_var: usize,
    pub max_prover_nodes: usize,
    /// Wall-clock timeout in milliseconds (`0` disables the timeout). Defaults to `1000` (1s).
    pub timeout_ms: u64,
    /// Optional cap on collecting multiple matching witnesses (`None` = single primary proof).
    pub max_witnesses: Option<usize>,
    /// Whether to collect non-contradicted partial ("possible") matches with their unknown constraints.
    pub include_partial: bool,
}

impl Default for SearchBudget {
    fn default() -> Self {
        Self {
            max_construction_depth: 2,
            max_construction_nodes: 256,
            max_candidates_per_var: 120,
            max_prover_nodes: 2000,
            timeout_ms: 1000,
            max_witnesses: None,
            include_partial: false,
        }
    }
}

/// Wall-clock deadline helper (uses `std::time::Instant` on native targets; no-op on wasm32).
#[derive(Debug, Clone, Copy)]
pub struct Deadline {
    limit_ms: u64,
    #[cfg(not(target_arch = "wasm32"))]
    until: Option<std::time::Instant>,
    /// Checks left before expiry, shared by copies and sub-deadlines, so that tests can stop the
    /// work at a chosen check whatever the speed of the machine.
    #[cfg(test)]
    checks_left: Option<&'static std::sync::atomic::AtomicUsize>,
}

impl Deadline {
    pub fn from_ms(timeout_ms: u64) -> Self {
        #[cfg(not(target_arch = "wasm32"))]
        let until = if timeout_ms == 0 {
            None
        } else {
            Some(std::time::Instant::now() + std::time::Duration::from_millis(timeout_ms))
        };
        Self {
            limit_ms: timeout_ms,
            #[cfg(not(target_arch = "wasm32"))]
            until,
            #[cfg(test)]
            checks_left: None,
        }
    }

    /// A deadline that passes `checks` checks and is expired from then on.
    #[cfg(test)]
    pub fn after_checks(checks: usize) -> Self {
        let left = Box::leak(Box::new(std::sync::atomic::AtomicUsize::new(checks)));
        Self { checks_left: Some(left), ..Self::from_ms(0) }
    }

    /// How many more checks an [`Self::after_checks`] deadline passes.
    #[cfg(test)]
    pub fn checks_left(&self) -> usize {
        self.checks_left.unwrap().load(std::sync::atomic::Ordering::Relaxed)
    }

    pub fn is_expired(&self) -> bool {
        #[cfg(test)]
        if let Some(left) = self.checks_left {
            use std::sync::atomic::Ordering::Relaxed;
            return left.fetch_update(Relaxed, Relaxed, |n| n.checked_sub(1)).is_err();
        }
        #[cfg(not(target_arch = "wasm32"))]
        {
            self.until
                .map(|t| std::time::Instant::now() >= t)
                .unwrap_or(false)
        }
        #[cfg(target_arch = "wasm32")]
        {
            let _ = self.limit_ms;
            false
        }
    }

    pub fn check(&self) -> Result<(), String> {
        if self.is_expired() {
            Err(format!("query timed out after {}ms", self.limit_ms))
        } else {
            Ok(())
        }
    }

    /// Return a tighter deadline capped at `frac` of the remaining time until `self.until`.
    pub fn sub_deadline_fraction(&self, frac: f64) -> Self {
        #[cfg(not(target_arch = "wasm32"))]
        {
            if let Some(until) = self.until {
                let now = std::time::Instant::now();
                let rem = until.saturating_duration_since(now);
                let sub = std::time::Duration::from_secs_f64(rem.as_secs_f64() * frac);
                return Self {
                    until: Some(now + sub),
                    ..*self
                };
            }
        }
        let _ = frac;
        *self
    }
}

type VarHints = (Vec<u64>, Vec<u64>, Vec<RelHint>, Option<String>, Vec<String>);

/// Extract required positive/negative property bitmasks, relational hints, family hint,
/// and referenced cardinal functions for variable `var` from the quantifier-free core of `body`.
/// Uses fast bitset fixed-point propagation over `kb.compiled_implications` (~15µs, zero SAT allocation!).
pub fn extract_var_hints(
    env: &DpllEnv,
    var: &str,
    body: &Formula,
    kb: &KbIndex,
) -> VarHints {
    var_hints_with_consistency(env, var, body, kb).0
}

fn var_hints_with_consistency(
    env: &DpllEnv,
    var: &str,
    body: &Formula,
    kb: &KbIndex,
) -> (VarHints, bool) {
    let mut rel_hints = Vec::new();
    let mut family_hint = None;
    let mut card_funcs = Vec::new();

    collect_local_hints(var, body, &mut rel_hints, &mut family_hint, &mut card_funcs);

    let mut pos = vec![0u64; kb.prop_words];
    let mut neg = vec![0u64; kb.prop_words];
    collect_var_bit_requirements(var, body, kb, &mut pos, &mut neg);

    // Fast bitset fixed-point propagation via trigger index `kb.imp_by_falsified_lit` (~2µs).
    let mut dummy_conds = 0u64;
    let consistent = crate::research::propagate_single_space_bits(
        kb,
        &mut pos,
        &mut neg,
        &mut dummy_conds,
        &env.axioms,
    );

    ((pos, neg, rel_hints, family_hint, card_funcs), consistent)
}

#[derive(Debug, Clone)]
pub enum RelHint {
    EmbedsIn(SpaceExpr, EmbedQuals),
    Contains(SpaceExpr, EmbedQuals),
    SurjectsOnto(SpaceExpr, crate::ast::MapQuals),
    ImageOf(SpaceExpr),
    HomeoTo(SpaceExpr),
    NotEmbedsIn(SpaceExpr, EmbedQuals),
    /// Negated existential source: `forall(y, P(y) -> ~surjects(quals, y, var))`
    /// where `source_props` are positive property ids forced on `y`.
    NotSurjectsFrom {
        source_props: Vec<String>,
        quals: crate::ast::MapQuals,
    },
    /// Negated existential target: `forall(y, P(y) -> ~embeds(quals, var, y))`
    /// where `target_props` are positive property ids forced on `y`.
    NotEmbedsIntoProp {
        target_props: Vec<String>,
        quals: crate::ast::EmbedQuals,
    },
}

fn collect_card_funcs_for_var(var: &str, c: &CardExpr, out: &mut Vec<String>) {
    match c {
        CardExpr::Func { func, space } => {
            if matches!(space.as_ref(), SpaceExpr::Var { name } if name == var)
                && !out.contains(func)
            {
                out.push(func.clone());
            }
        }
        CardExpr::Succ { inner } => collect_card_funcs_for_var(var, inner, out),
        CardExpr::Pow { base, exp }
        | CardExpr::Max { left: base, right: exp }
        | CardExpr::Min { left: base, right: exp }
        | CardExpr::Mul { left: base, right: exp } => {
            collect_card_funcs_for_var(var, base, out);
            collect_card_funcs_for_var(var, exp, out);
        }
        CardExpr::Const { .. } | CardExpr::Nat { .. } | CardExpr::Var { .. } => {}
    }
}

fn collect_local_hints(
    var: &str,
    f: &Formula,
    rels: &mut Vec<RelHint>,
    family: &mut Option<String>,
    card_funcs: &mut Vec<String>,
) {
    match f {
        Formula::And(items) | Formula::Or(items) => {
            for item in items {
                collect_local_hints(var, item, rels, family, card_funcs);
            }
        }
        Formula::Not(inner) => match inner.as_ref() {
            Formula::Atom(Atom::Embeds { source, target, quals }) => {
                if matches!(source, SpaceExpr::Var { name } if name == var) {
                    rels.push(RelHint::NotEmbedsIn(target.clone(), *quals));
                }
            }
            Formula::Atom(Atom::CardCmp { left, right, .. }) => {
                collect_card_funcs_for_var(var, left, card_funcs);
                collect_card_funcs_for_var(var, right, card_funcs);
            }
            _ => {}
        },
        Formula::Quant {
            quant: Quantifier::Exists,
            var: inner_var,
            body,
            ..
        } if inner_var != var => {
            collect_local_hints(var, body, rels, family, card_funcs);
        }
        Formula::Quant {
            quant: Quantifier::Forall,
            var: y_var,
            sort: Sort::Space,
            body,
        } if y_var != var => {
            // Detect refutation clauses of the form:
            //   `forall(y, ~P1(y) | ... | ~surjects(q, y, var))`
            //   `forall(y, ~P1(y) | ... | ~embeds(q, var, y))`
            fn flatten_or_refs<'a>(f: &'a Formula, out: &mut Vec<&'a Formula>) {
                match f {
                    Formula::Or(items) => {
                        for it in items {
                            flatten_or_refs(it, out);
                        }
                    }
                    other => out.push(other),
                }
            }
            let mut disj = Vec::new();
            flatten_or_refs(body, &mut disj);
            let mut y_props: Vec<String> = Vec::new();
            let mut not_surj_quals: Option<crate::ast::MapQuals> = None;
            let mut not_emb_quals: Option<crate::ast::EmbedQuals> = None;
            for d in &disj {
                if let Formula::Not(inner) = d {
                    match inner.as_ref() {
                        Formula::Atom(Atom::Prop { prop, space })
                            if matches!(space, SpaceExpr::Var { name } if name == y_var) =>
                        {
                            if !y_props.contains(prop) {
                                y_props.push(prop.clone());
                            }
                        }
                        Formula::Atom(Atom::Surjects {
                            source,
                            target,
                            quals,
                        }) if matches!(source, SpaceExpr::Var { name } if name == y_var)
                            && matches!(target, SpaceExpr::Var { name } if name == var) =>
                        {
                            not_surj_quals = Some(*quals);
                        }
                        Formula::Atom(Atom::Embeds {
                            source,
                            target,
                            quals,
                        }) if matches!(source, SpaceExpr::Var { name } if name == var)
                            && matches!(target, SpaceExpr::Var { name } if name == y_var) =>
                        {
                            not_emb_quals = Some(*quals);
                        }
                        _ => {}
                    }
                }
            }
            if !y_props.is_empty() {
                if let Some(q) = not_surj_quals {
                    rels.push(RelHint::NotSurjectsFrom {
                        source_props: y_props.clone(),
                        quals: q,
                    });
                }
                if let Some(q) = not_emb_quals {
                    rels.push(RelHint::NotEmbedsIntoProp {
                        target_props: y_props,
                        quals: q,
                    });
                }
            }
        }
        Formula::Atom(atom) => match atom {
            Atom::CardCmp { left, right, .. } => {
                collect_card_funcs_for_var(var, left, card_funcs);
                collect_card_funcs_for_var(var, right, card_funcs);
            }
            Atom::InFamily { space, family: fam, .. } => {
                if matches!(space, SpaceExpr::Var { name } if name == var) {
                    *family = Some(fam.clone());
                }
            }
            Atom::Embeds { source, target, quals } => {
                if matches!(source, SpaceExpr::Var { name } if name == var) {
                    rels.push(RelHint::EmbedsIn(target.clone(), *quals));
                } else if matches!(target, SpaceExpr::Var { name } if name == var) {
                    rels.push(RelHint::Contains(source.clone(), *quals));
                }
            }
            Atom::Surjects { source, target, quals } => {
                if matches!(source, SpaceExpr::Var { name } if name == var) {
                    rels.push(RelHint::SurjectsOnto(target.clone(), *quals));
                } else if matches!(target, SpaceExpr::Var { name } if name == var) {
                    rels.push(RelHint::ImageOf(source.clone()));
                }
            }
            Atom::Homeo { left, right } => {
                if matches!(left, SpaceExpr::Var { name } if name == var) {
                    rels.push(RelHint::HomeoTo(right.clone()));
                } else if matches!(right, SpaceExpr::Var { name } if name == var) {
                    rels.push(RelHint::HomeoTo(left.clone()));
                }
            }
            _ => {}
        },
        _ => {}
    }
}

fn collect_var_bit_requirements(
    var: &str,
    f: &Formula,
    kb: &KbIndex,
    pos: &mut [u64],
    neg: &mut [u64],
) {
    match f {
        Formula::And(items) => {
            for item in items {
                collect_var_bit_requirements(var, item, kb, pos, neg);
            }
        }
        Formula::Quant {
            quant: Quantifier::Exists,
            var: inner_var,
            body,
            ..
        } if inner_var != var => {
            collect_var_bit_requirements(var, body, kb, pos, neg);
        }
        Formula::Atom(Atom::Prop { prop, space }) => {
            if matches!(space, SpaceExpr::Var { name } if name == var) {
                if let Some(&pi) = kb.prop_idx.get(prop) {
                    pos[pi / 64] |= 1u64 << (pi % 64);
                }
            }
        }
        Formula::Atom(Atom::CardCmp { left, op, right }) => {
            if let Some((pi, v)) =
                crate::cardinal::card_cmp_to_exact_prop_lit(var, left, *op, right, kb)
            {
                if v {
                    pos[pi / 64] |= 1u64 << (pi % 64);
                } else {
                    neg[pi / 64] |= 1u64 << (pi % 64);
                }
            }
        }
        Formula::Not(inner) => match inner.as_ref() {
            Formula::Atom(Atom::Prop { prop, space }) => {
                if matches!(space, SpaceExpr::Var { name } if name == var) {
                    if let Some(&pi) = kb.prop_idx.get(prop) {
                        neg[pi / 64] |= 1u64 << (pi % 64);
                    }
                }
            }
            Formula::Atom(Atom::CardCmp { left, op, right }) => {
                if let Some((pi, v)) =
                    crate::cardinal::card_cmp_to_exact_prop_lit(var, left, *op, right, kb)
                {
                    if !v {
                        pos[pi / 64] |= 1u64 << (pi % 64);
                    } else {
                        neg[pi / 64] |= 1u64 << (pi % 64);
                    }
                }
            }
            _ => {}
        },
        Formula::Atom(Atom::Embeds {
            source,
            target,
            quals,
        }) => {
            // Propagate from a named space to the constrained variable in the rule's direction.
            for tr in &kb.kb.relational_transfers {
                if tr.relation != "embeds" || !tr.guards.is_empty() || !quals.entails(tr.embed_quals) {
                    continue;
                }
                let (SpaceExpr::Named { id }, SpaceExpr::Var { name }) = tr.endpoints(source, target) else {
                    continue;
                };
                if name != var {
                    continue;
                }
                if let (Some(&si), Some(&ppi), Some(&cpi)) = (
                    kb.space_idx.get(id),
                    kb.prop_idx.get(&tr.premise_prop),
                    kb.prop_idx.get(&tr.conclusion_prop),
                ) {
                    if (kb.space_pos_bits[si][ppi / 64] & (1u64 << (ppi % 64))) != 0 {
                        pos[cpi / 64] |= 1u64 << (cpi % 64);
                    }
                }
            }
        }
        Formula::Atom(Atom::Surjects {
            source,
            target,
            quals,
        }) => {
            // If `Named(s) surjects onto var`, pull continuous-image properties of `s` directly!
            if matches!(target, SpaceExpr::Var { name } if name == var) {
                if let SpaceExpr::Named { id } = source {
                    if let Some(&si) = kb.space_idx.get(id) {
                        let spos = &kb.space_pos_bits[si];
                        for tr in &kb.kb.relational_transfers {
                            if tr.relation == "surjects"
                                && tr.guards.is_empty()
                                && quals.entails(tr.map_quals)
                            {
                                if let (Some(&ppi), Some(&cpi)) = (
                                    kb.prop_idx.get(&tr.premise_prop),
                                    kb.prop_idx.get(&tr.conclusion_prop),
                                ) {
                                    if (spos[ppi / 64] & (1u64 << (ppi % 64))) != 0 {
                                        pos[cpi / 64] |= 1u64 << (cpi % 64);
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        Formula::Atom(Atom::NatCmp { left, op, right }) => {
            if let crate::ast::NatExpr::Func { func, space } = left {
                if func == "dim" && matches!(space.as_ref(), SpaceExpr::Var { name } if name == var)
                {
                    let is_finite = matches!(
                        (op, right),
                        (
                            crate::ast::CmpOp::Le | crate::ast::CmpOp::Eq,
                            crate::ast::NatExpr::Lit { .. } | crate::ast::NatExpr::Var { .. }
                        ) | (
                            crate::ast::CmpOp::Lt,
                            crate::ast::NatExpr::Lit { .. }
                                | crate::ast::NatExpr::Var { .. }
                                | crate::ast::NatExpr::Inf
                        )
                    );
                    if is_finite {
                        if let Some(&pi) = kb.prop_idx.get("finite-dimensional") {
                            pos[pi / 64] |= 1u64 << (pi % 64);
                        }
                    }
                }
            }
        }
        _ => {}
    }
}

/// Check if a space's `(pos_bits, neg_bits)` is compatible with `(req_pos, req_neg)`:
/// - `exact = true`: space MUST verify every required positive and negative bit.
/// - `exact = false`: space merely must not contradict any required bit (useful as construction seeds).
fn bits_match(
    sp_pos: &[u64],
    sp_neg: &[u64],
    req_pos: &[u64],
    req_neg: &[u64],
    exact: bool,
) -> bool {
    for i in 0..req_pos.len() {
        // Contradiction check: space has false where true is required, or true where false is required.
        if (sp_neg[i] & req_pos[i]) != 0 || (sp_pos[i] & req_neg[i]) != 0 {
            return false;
        }
        if exact && ((sp_pos[i] & req_pos[i]) != req_pos[i] || (sp_neg[i] & req_neg[i]) != req_neg[i]) {
            return false;
        }
    }
    true
}

/// Collect pairs `(f_lo, f_hi, symmetric)` of cardinal functions on `var` whose separation
/// (`f_lo < f_hi`, or `f_lo != f_hi` when `symmetric = true`) is required by top-level `CardCmp`
/// or `Not(CardCmp)` conjuncts in `f`.
fn collect_card_sep_pairs(var: &str, f: &Formula, out: &mut Vec<(String, String, bool)>) {
    fn func_of<'a>(var: &str, expr: &'a CardExpr) -> Option<&'a str> {
        match expr {
            CardExpr::Func { func, space }
                if matches!(space.as_ref(), SpaceExpr::Var { name } if name == var) =>
            {
                Some(func.as_str())
            }
            _ => None,
        }
    }
    match f {
        Formula::And(items) => {
            for item in items {
                collect_card_sep_pairs(var, item, out);
            }
        }
        Formula::Atom(Atom::CardCmp { left, op, right }) => {
            if let (Some(fl), Some(fr)) = (func_of(var, left), func_of(var, right)) {
                if fl != fr {
                    match op {
                        CmpOp::Lt => out.push((fl.to_string(), fr.to_string(), false)),
                        CmpOp::Gt => out.push((fr.to_string(), fl.to_string(), false)),
                        CmpOp::Ne => out.push((fl.to_string(), fr.to_string(), true)),
                        _ => {}
                    }
                }
            }
        }
        Formula::Not(inner) => {
            if let Formula::Atom(Atom::CardCmp { left, op, right }) = inner.as_ref() {
                if let (Some(fl), Some(fr)) = (func_of(var, left), func_of(var, right)) {
                    if fl != fr {
                        match op {
                            CmpOp::Eq => out.push((fl.to_string(), fr.to_string(), true)),
                            CmpOp::Ge => out.push((fl.to_string(), fr.to_string(), false)),
                            CmpOp::Le => out.push((fr.to_string(), fl.to_string(), false)),
                            _ => {}
                        }
                    }
                }
            }
        }
        _ => {}
    }
}

/// Fast O(1) bitmask check: does space `si`'s boolean profile (including active `independent_cases`)
/// already separate any required `(f_lo, f_hi)` pair via `kb.kb.cardinal_bridges`
/// (e.g. `f_lo <= aleph0` via `countable-chain-condition` and `f_hi > aleph0` via `~separable`)?
fn space_separates_card_pairs(
    si: usize,
    env: &DpllEnv,
    pairs: &[(String, String, bool)],
    kb: &KbIndex,
) -> bool {
    if pairs.is_empty() {
        return false;
    }
    let sp = &kb.kb.spaces[si];
    let has_bit = |pi: usize, want_pos: bool| -> bool {
        let w = pi / 64;
        let bit = 1u64 << (pi % 64);
        let base = if want_pos {
            (kb.space_pos_bits[si][w] & bit) != 0
        } else {
            (kb.space_neg_bits[si][w] & bit) != 0
        };
        if base {
            return true;
        }
        if !env.axioms.is_empty() {
            for ic in &sp.independent_cases {
                if ic.value == want_pos
                    && kb.prop_idx.get(&ic.property) == Some(&pi)
                    && ic.axioms.iter().all(|a| env.axioms.contains(a))
                {
                    return true;
                }
            }
        }
        false
    };
    let dir_sep = |f_lo: &str, f_hi: &str| -> bool {
        for b_lo in &kb.kb.cardinal_bridges {
            if b_lo.left != f_lo || !matches!(b_lo.op.as_str(), "=" | "<=" | "≤" | "<") {
                continue;
            }
            if let Some(ref dom) = b_lo.domain {
                if !kb.prop_idx.get(dom).is_some_and(|&di| has_bit(di, true)) {
                    continue;
                }
            }
            let Some(&pi_lo) = kb.prop_idx.get(&b_lo.property) else {
                continue;
            };
            if !has_bit(pi_lo, true) {
                continue;
            }
            for b_hi in &kb.kb.cardinal_bridges {
                if b_hi.left != f_hi || b_hi.right != b_lo.right {
                    continue;
                }
                if !matches!(b_hi.op.as_str(), "=" | "<=" | "≤") {
                    continue;
                }
                // `b_hi` false implies `f_hi > threshold` when `b_hi.op` is `<=`, OR when `b_hi.op`
                // is `=` and `b_hi.right == "aleph0"` for standard invariants floored at `aleph0`.
                if b_hi.op == "=" && (b_hi.right != "aleph0" || f_hi == "size" || f_hi == "card") {
                    continue;
                }
                if let Some(ref dom) = b_hi.domain {
                    if !kb.prop_idx.get(dom).is_some_and(|&di| has_bit(di, true)) {
                        continue;
                    }
                }
                let Some(&pi_hi) = kb.prop_idx.get(&b_hi.property) else {
                    continue;
                };
                if has_bit(pi_hi, false) {
                    return true;
                }
            }
        }
        false
    };
    pairs
        .iter()
        .any(|(fl, fr, sym)| dir_sep(fl, fr) || (*sym && dir_sep(fr, fl)))
}

/// Generate ranked candidate `SpaceExpr` instantiations for an existential variable `var`.
pub fn generate_space_candidates(
    env: &DpllEnv,
    var: &str,
    body: &Formula,
    bound_space_vars: &[String],
    bound_card_vars: &[String],
    kb: &KbIndex,
    budget: SearchBudget,
    deadline: Deadline,
    allowed_named_spaces: Option<&HashSet<String>>,
) -> Result<Vec<SpaceExpr>, String> {
    deadline.check()?;
    let ((req_pos, req_neg, rel_hints, family_hint, card_funcs), consistent) =
        var_hints_with_consistency(env, var, body, kb);
    // A falsified clause stops propagation before the two masks overlap. This
    // often rules out x = y in a two-space search, even when x and y separately
    // have witnesses. Skip construction search only for this set of requirements.
    if !consistent {
        return Ok(Vec::new());
    }
    let mut card_sep_pairs = Vec::new();
    collect_card_sep_pairs(var, body, &mut card_sep_pairs);
    let mut card_const_bounds: Vec<(String, String, bool)> = Vec::new();
    collect_card_const_lower_bounds(var, body, &mut card_const_bounds);
    let op_var_targets = extract_op_var_targets(var, body, kb);
    let mut candidates: Vec<SpaceExpr> = Vec::new();
    let mut seen: HashSet<SpaceExpr> = HashSet::new();

    fn push_cand(candidates: &mut Vec<SpaceExpr>, seen: &mut HashSet<SpaceExpr>, expr: SpaceExpr) {
        if seen.insert(expr.clone()) {
            candidates.push(expr);
        }
    }

    // 0. Construction-argument search for queries like `exists(x, P(op(x)) & Q(op(x)) & ...)`.
    //    Screen ALL available spaces via forward transfer evaluation so we hit exact argument
    //    witnesses immediately instead of guessing arbitrary spaces!
    if !op_var_targets.is_empty() {
        let mut iter = op_var_targets.iter();
        if let Some((first_op, (first_pos, first_neg))) = iter.next() {
            let mut arg_cands = crate::research::find_op_argument_candidates(
                kb,
                first_op,
                first_pos,
                first_neg,
                &req_pos,
                &req_neg,
                &env.axioms,
                budget.max_candidates_per_var,
            );
            for (other_op, (other_pos, other_neg)) in iter {
                let other_set: HashSet<SpaceExpr> = crate::research::find_op_argument_candidates(
                    kb,
                    other_op,
                    other_pos,
                    other_neg,
                    &req_pos,
                    &req_neg,
                    &env.axioms,
                    kb.kb.spaces.len(),
                )
                .into_iter()
                .collect();
                arg_cands.retain(|c| other_set.contains(c));
            }
            for c in arg_cands {
                push_cand(&mut candidates, &mut seen, c);
            }
            // If no named argument worked, try backward sufficient conditions + depth-1 construction for the argument!
            if candidates.is_empty() && budget.max_construction_depth > 0 && op_var_targets.len() == 1 {
                let mut targets: Vec<(usize, bool)> = Vec::new();
                for pi in 0..kb.kb.properties.len() {
                    if (first_pos[pi / 64] & (1u64 << (pi % 64))) != 0 {
                        targets.push((pi, true));
                    } else if (first_neg[pi / 64] & (1u64 << (pi % 64))) != 0 {
                        targets.push((pi, false));
                    }
                }
                let suffs = crate::research::compute_sufficient_arg_conditions(
                    kb,
                    first_op,
                    1,
                    &targets,
                    &env.axioms,
                    6,
                );
                for suff in suffs {
                    let mut ap = suff.args[0].0.clone();
                    let mut an = suff.args[0].1.clone();
                    for w in 0..kb.prop_words {
                        ap[w] |= req_pos[w];
                        an[w] |= req_neg[w];
                    }
                    let sub_budget = SearchBudget {
                        max_construction_depth: budget.max_construction_depth.saturating_sub(1).max(1),
                        ..budget
                    };
                    let built = crate::research::backward_search_constructions(
                        kb,
                        &ap,
                        &an,
                        &env.axioms,
                        sub_budget,
                        deadline,
                    )?;
                    for expr in built {
                        push_cand(&mut candidates, &mut seen, expr);
                        if candidates.len() >= 16 {
                            break;
                        }
                    }
                }
            }
        }
    }

    // 0b. Universal-space candidate synthesis for queries like
    //     `exists(x, ... & forall(y, P(y) & weight(y) < K -> embeds(y, x)))`
    //     or `exists(x, ... & forall(y, P(y) -> surjects(x, y)))`.
    for ucand in extract_universal_role_candidates(
        env,
        var,
        body,
        &req_pos,
        &req_neg,
        bound_space_vars,
        bound_card_vars,
        kb,
    ) {
        push_cand(&mut candidates, &mut seen, ucand);
    }

    // 1. Relational / structural parametric candidates first!
    for hint in &rel_hints {
        // A recorded map can match a name or suggest an assignment to an
        // uninstantiated variable. It cannot match an arbitrary universal
        // parameter. In that case leave the limited candidate slots for
        // constructions depending on the parameter.
        if let RelHint::EmbedsIn(other, q) | RelHint::Contains(other, q) = hint {
            let can_match = match other {
                SpaceExpr::Named { .. } => true,
                SpaceExpr::Var { name } => !bound_space_vars.contains(name),
                _ => false,
            };
            if can_match && !q.is_bare() {
                // Prefer endpoints for which every requested embedding is recorded.
                // Each requirement may have its own map. This ordering must never
                // combine the qualifiers of two maps into a single embedding.
                let companions: Vec<_> = rel_hints
                    .iter()
                    .filter_map(|h| match (hint, h) {
                        (RelHint::EmbedsIn(..), RelHint::EmbedsIn(o, r))
                        | (RelHint::Contains(..), RelHint::Contains(o, r))
                            if o == other && r != q && !r.is_bare() => Some(*r),
                        _ => None,
                    })
                    .collect();
                let mut deferred = Vec::new();
                for cr in &kb.kb.concrete_relations {
                    let Some((s, t)) = cr.embedding_endpoints(kb, &env.axioms) else {
                        continue;
                    };
                    let qualified = cr.embed_quals.with_guards(
                        |guard| {
                            let (side, prop, positive) = guard.property(s, t);
                            let bits = if positive { &kb.space_pos_bits } else { &kb.space_neg_bits };
                            kb.prop_idx.get(prop).is_some_and(|&pi| bits[side][pi / 64] & (1 << (pi % 64)) != 0)
                        },
                        |_| (),
                    );
                    if !qualified.entails(*q) {
                        continue;
                    }
                    let (si, id, opposite) = if matches!(hint, RelHint::EmbedsIn(..)) {
                        (s, &cr.source, &cr.target)
                    } else {
                        (t, &cr.target, &cr.source)
                    };
                    if matches!(other, SpaceExpr::Named { id } if id != opposite)
                        || allowed_named_spaces.is_some_and(|allowed| !allowed.contains(id))
                    {
                        continue;
                    }
                    if bits_match(&kb.space_pos_bits[si], &kb.space_neg_bits[si], &req_pos, &req_neg, false)
                    {
                        let candidate = SpaceExpr::Named { id: id.clone() };
                        if companions.iter().all(|&r| {
                            qualified.entails(r)
                                || kb.kb.concrete_relations.iter().any(|map| {
                                    map.embedding_endpoints(kb, &env.axioms) == Some((s, t))
                                        && map.embed_quals.entails(r)
                                })
                        }) {
                            push_cand(&mut candidates, &mut seen, candidate);
                        } else {
                            deferred.push(candidate);
                        }
                    }
                }
                for candidate in deferred {
                    push_cand(&mut candidates, &mut seen, candidate);
                }
            }
        }
        match hint {
            RelHint::HomeoTo(other) => {
                if all_vars_in_scope(other, bound_space_vars, bound_card_vars) {
                    push_cand(&mut candidates, &mut seen, other.clone());
                } else if let SpaceExpr::Power { base, exp } = other {
                    if all_vars_in_scope(base, bound_space_vars, bound_card_vars) {
                        // Exponent is an inner existential cardinal variable (e.g. `exists(x, y, k : card, y ~= x^k)`):
                        // instantiate concrete exponents so `y = base^k` is tried FIRST!
                        // Also include named spaces whose Lean construction is literally `base × base`
                        // (`sorgenfrey-plane`, `torus`, ...) or `ℕ → base` (`hilbert-cube`, `baire-space`, ...),
                        // filtered for compatibility with `(req_pos, req_neg)`!
                        if let SpaceExpr::Named { id: base_id } = base.as_ref() {
                            for (si, sp) in kb.kb.spaces.iter().enumerate() {
                                if !sp.requires.iter().all(|r| env.axioms.contains(r)) {
                                    continue;
                                }
                                if let Some(ref c) = sp.construction {
                                    let matches_pow = (c.operator == "countable-power"
                                        && c.args.len() == 1
                                        && c.args[0] == *base_id)
                                        || (c.operator == "product"
                                            && c.args.len() == 2
                                            && c.args[0] == *base_id
                                            && c.args[1] == *base_id);
                                    if matches_pow
                                        && bits_match(
                                            &kb.space_pos_bits[si],
                                            &kb.space_neg_bits[si],
                                            &req_pos,
                                            &req_neg,
                                            false,
                                        )
                                    {
                                        push_cand(
                                            &mut candidates,
                                            &mut seen,
                                            SpaceExpr::Named { id: sp.id.clone() },
                                        );
                                    }
                                }
                            }
                        }
                        if let CardExpr::Var { name: exp_var } = exp.as_ref() {
                            for eq_e in extract_card_eq_hints(exp_var, body, kb) {
                                push_cand(
                                    &mut candidates,
                                    &mut seen,
                                    SpaceExpr::Power {
                                        base: base.clone(),
                                        exp: Box::new(eq_e),
                                    },
                                );
                            }
                        }
                        for cv in bound_card_vars {
                            push_cand(
                                &mut candidates,
                                &mut seen,
                                SpaceExpr::Power {
                                    base: base.clone(),
                                    exp: Box::new(CardExpr::Var { name: cv.clone() }),
                                },
                            );
                        }
                        for e in [
                            CardExpr::Const { id: "aleph0".to_string() },
                            CardExpr::Nat { value: 2 },
                            CardExpr::Nat { value: 1 },
                            CardExpr::Nat { value: 0 },
                            CardExpr::Const { id: "aleph1".to_string() },
                            CardExpr::Const { id: "c".to_string() },
                        ] {
                            push_cand(
                                &mut candidates,
                                &mut seen,
                                SpaceExpr::Power {
                                    base: base.clone(),
                                    exp: Box::new(e),
                                },
                            );
                        }
                    }
                }
            }
            RelHint::NotEmbedsIn(sup, quals) => {
                if all_vars_in_scope(sup, bound_space_vars, bound_card_vars) {
                    // Prioritize concrete spaces that violate a hereditary property forced on `sup`
                    // (e.g. `second-countable(x)` => try `~second-countable` spaces like `discrete-reals` / `omega-one`
                    // BEFORE hitting the named-space candidate cap!).
                    if let Some(&sup_sid) = env.space_by_expr.get(sup) {
                        let mut probe_env = env.clone();
                        if let Some((sup_pos, _)) = probe_env.forced_bitmasks(sup_sid, kb) {
                            let mut violated_props: Vec<usize> = Vec::new();
                            for tr in &kb.kb.relational_transfers {
                                if tr.relation == "embeds"
                                    && !tr.embedding_forward
                                    && quals.entails(tr.embed_quals)
                                    && tr.guards.is_empty()
                                {
                                    if let (Some(&pi), Some(&ci)) = (
                                        kb.prop_idx.get(&tr.premise_prop),
                                        kb.prop_idx.get(&tr.conclusion_prop),
                                    ) {
                                        if (sup_pos[pi / 64] & (1u64 << (pi % 64))) != 0
                                            && !violated_props.contains(&ci)
                                        {
                                            violated_props.push(ci);
                                        }
                                    }
                                }
                            }
                            if !violated_props.is_empty() {
                                let mut scored: Vec<(usize, u32)> = Vec::new();
                                for (si, sp) in kb.kb.spaces.iter().enumerate() {
                                    if !sp.requires.iter().all(|r| env.axioms.contains(r)) {
                                        continue;
                                    }
                                    if !bits_match(
                                        &kb.space_pos_bits[si],
                                        &kb.space_neg_bits[si],
                                        &req_pos,
                                        &req_neg,
                                        false,
                                    ) {
                                        continue;
                                    }
                                    if violated_props.iter().any(|&ci| {
                                        (kb.space_neg_bits[si][ci / 64] & (1u64 << (ci % 64))) != 0
                                    }) {
                                        scored.push((si, sp.simplicity_rank));
                                    }
                                }
                                scored.sort_by_key(|&(si, rank)| (rank, &kb.kb.spaces[si].id));
                                for (si, _) in scored.into_iter().take(8) {
                                    push_cand(
                                        &mut candidates,
                                        &mut seen,
                                        SpaceExpr::Named {
                                            id: kb.kb.spaces[si].id.clone(),
                                        },
                                    );
                                }
                            }
                        }
                    }
                    // Also synthesize discrete spaces realizing any cardinal upper bound on `var`
                    // in `body` (e.g. `weight(y) <= c` or `weight(y) <= k` -> `discrete-reals` /
                    // `discrete-spaces(k)` to refute `weight(x) < c` or `weight(x) < k` via
                    // subspace monotonicity of weight/size!).
                    let mut upper_bounds: Vec<CardExpr> = Vec::new();
                    collect_card_upper_bounds_for_var(body, var, &mut upper_bounds);
                    for bound in upper_bounds {
                        if !card_vars_in_scope(&bound, bound_space_vars, bound_card_vars) {
                            continue;
                        }
                        let is_c = matches!(&bound, CardExpr::Const { id } if id == "c")
                            || matches!(
                                &bound,
                                CardExpr::Pow { base, exp }
                                    if matches!(base.as_ref(), CardExpr::Nat { value: 2 })
                                        && matches!(exp.as_ref(), CardExpr::Const { id } if id == "aleph0")
                            );
                        if is_c && kb.space_idx.contains_key("discrete-reals") {
                            push_cand(
                                &mut candidates,
                                &mut seen,
                                SpaceExpr::Named {
                                    id: "discrete-reals".to_string(),
                                },
                            );
                        }
                        push_cand(
                            &mut candidates,
                            &mut seen,
                            SpaceExpr::Family {
                                family: "discrete-spaces".to_string(),
                                args: vec![bound],
                            },
                        );
                    }
                    push_cand(
                        &mut candidates,
                        &mut seen,
                        SpaceExpr::Family {
                            family: "discrete-spaces".to_string(),
                            args: vec![CardExpr::Pow {
                                base: Box::new(CardExpr::Nat { value: 2 }),
                                exp: Box::new(CardExpr::Func {
                                    func: "size".to_string(),
                                    space: Box::new(sup.clone()),
                                }),
                            }],
                        },
                    );
                }
            }
            RelHint::NotSurjectsFrom {
                source_props,
                quals,
            } => {
                // Propagate `source_props` on `y`, then find any `surjects` relational transfer
                // whose premise holds on `y`; prioritize simple spaces violating its conclusion!
                let mut y_pos = vec![0u64; kb.prop_words];
                let mut y_neg = vec![0u64; kb.prop_words];
                let mut y_conds = 0u64;
                for p in source_props {
                    if let Some(&pi) = kb.prop_idx.get(p) {
                        y_pos[pi / 64] |= 1u64 << (pi % 64);
                    }
                }
                let _ = crate::research::propagate_single_space_bits(
                    kb,
                    &mut y_pos,
                    &mut y_neg,
                    &mut y_conds,
                    &env.axioms,
                );
                let mut violated_props: Vec<usize> = Vec::new();
                for tr in &kb.kb.relational_transfers {
                    if tr.relation == "surjects"
                        && tr.guards.is_empty()
                        && quals.entails(tr.map_quals)
                    {
                        if let (Some(&pi), Some(&ci)) = (
                            kb.prop_idx.get(&tr.premise_prop),
                            kb.prop_idx.get(&tr.conclusion_prop),
                        ) {
                            if (y_pos[pi / 64] & (1u64 << (pi % 64))) != 0
                                && !violated_props.contains(&ci)
                            {
                                violated_props.push(ci);
                            }
                        }
                    }
                }
                if !violated_props.is_empty() {
                    let mut scored: Vec<(usize, u32)> = Vec::new();
                    for (si, sp) in kb.kb.spaces.iter().enumerate() {
                        if !sp.requires.iter().all(|r| env.axioms.contains(r)) {
                            continue;
                        }
                        if !bits_match(
                            &kb.space_pos_bits[si],
                            &kb.space_neg_bits[si],
                            &req_pos,
                            &req_neg,
                            false,
                        ) {
                            continue;
                        }
                        if violated_props.iter().any(|&ci| {
                            (kb.space_neg_bits[si][ci / 64] & (1u64 << (ci % 64))) != 0
                        }) {
                            scored.push((si, sp.simplicity_rank));
                        }
                    }
                    scored.sort_by_key(|&(si, rank)| (rank, kb.kb.spaces[si].id.len(), &kb.kb.spaces[si].id));
                    for (si, _) in scored.into_iter().take(8) {
                        push_cand(
                            &mut candidates,
                            &mut seen,
                            SpaceExpr::Named {
                                id: kb.kb.spaces[si].id.clone(),
                            },
                        );
                    }
                }
            }
            RelHint::NotEmbedsIntoProp {
                target_props,
                quals,
            } => {
                // Propagate `target_props` on `y`, then find any `embeds` relational transfer
                // whose premise holds on `y`; prioritize simple spaces violating its conclusion!
                let mut y_pos = vec![0u64; kb.prop_words];
                let mut y_neg = vec![0u64; kb.prop_words];
                let mut y_conds = 0u64;
                for p in target_props {
                    if let Some(&pi) = kb.prop_idx.get(p) {
                        y_pos[pi / 64] |= 1u64 << (pi % 64);
                    }
                }
                let _ = crate::research::propagate_single_space_bits(
                    kb,
                    &mut y_pos,
                    &mut y_neg,
                    &mut y_conds,
                    &env.axioms,
                );
                let mut violated_props: Vec<usize> = Vec::new();
                for tr in &kb.kb.relational_transfers {
                    if tr.relation == "embeds"
                        && !tr.embedding_forward
                        && tr.guards.is_empty()
                        && quals.entails(tr.embed_quals)
                    {
                        if let (Some(&pi), Some(&ci)) = (
                            kb.prop_idx.get(&tr.premise_prop),
                            kb.prop_idx.get(&tr.conclusion_prop),
                        ) {
                            if (y_pos[pi / 64] & (1u64 << (pi % 64))) != 0
                                && !violated_props.contains(&ci)
                            {
                                violated_props.push(ci);
                            }
                        }
                    }
                }
                if !violated_props.is_empty() {
                    let mut scored: Vec<(usize, u32)> = Vec::new();
                    for (si, sp) in kb.kb.spaces.iter().enumerate() {
                        if !sp.requires.iter().all(|r| env.axioms.contains(r)) {
                            continue;
                        }
                        if !bits_match(
                            &kb.space_pos_bits[si],
                            &kb.space_neg_bits[si],
                            &req_pos,
                            &req_neg,
                            false,
                        ) {
                            continue;
                        }
                        if violated_props.iter().any(|&ci| {
                            (kb.space_neg_bits[si][ci / 64] & (1u64 << (ci % 64))) != 0
                        }) {
                            scored.push((si, sp.simplicity_rank));
                        }
                    }
                    scored.sort_by_key(|&(si, rank)| (rank, kb.kb.spaces[si].id.len(), &kb.kb.spaces[si].id));
                    for (si, _) in scored.into_iter().take(8) {
                        push_cand(
                            &mut candidates,
                            &mut seen,
                            SpaceExpr::Named {
                                id: kb.kb.spaces[si].id.clone(),
                            },
                        );
                    }
                }
            }
            RelHint::Contains(sub, _) => {
                if all_vars_in_scope(sub, bound_space_vars, bound_card_vars) {
                    push_cand(&mut candidates, &mut seen, sub.clone());
                    // Try core unary embedding operators first, then any additional registered
                    // unary operator embeddings from `kb.operator_relations`.
                    let mut tried_ops: HashSet<&str> = HashSet::new();
                    for op in [
                        "uniform-cone",
                        "closed-extension",
                        "open-extension",
                        "one-point-compactification",
                        "alexandroff-duplicate",
                        "countable-power",
                    ] {
                        if kb.op_idx.contains_key(op) && tried_ops.insert(op) {
                            push_cand(
                                &mut candidates,
                                &mut seen,
                                SpaceExpr::Op {
                                    op: op.to_string(),
                                    args: vec![sub.clone()],
                                },
                            );
                        }
                    }
                    // Always keep `sum(sub, discrete-spaces(2^|sub|))` ahead of the unbounded
                    // operator-relations loop so candidate truncation cannot drop it.
                    push_cand(
                        &mut candidates,
                        &mut seen,
                        SpaceExpr::Op {
                            op: "sum".to_string(),
                            args: vec![
                                sub.clone(),
                                SpaceExpr::Family {
                                    family: "discrete-spaces".to_string(),
                                    args: vec![CardExpr::Pow {
                                        base: Box::new(CardExpr::Nat { value: 2 }),
                                        exp: Box::new(CardExpr::Func {
                                            func: "size".to_string(),
                                            space: Box::new(sub.clone()),
                                        }),
                                    }],
                                },
                            ],
                        },
                    );
                    for orel in &kb.kb.operator_relations {
                        if orel.relation != "embeds" || orel.arg_index != 0 {
                            continue;
                        }
                        if let Some(&oi) = kb.op_idx.get(&orel.operator) {
                            if kb.kb.operators[oi].arity == 1
                                && tried_ops.insert(orel.operator.as_str())
                            {
                                push_cand(
                                    &mut candidates,
                                    &mut seen,
                                    SpaceExpr::Op {
                                        op: orel.operator.clone(),
                                        args: vec![sub.clone()],
                                    },
                                );
                            }
                        }
                    }
                    if let SpaceExpr::Named { id } = sub {
                        for cr in &kb.kb.concrete_relations {
                            if &cr.source == id && cr.embedding_endpoints(kb, &env.axioms).is_some() {
                                push_cand(
                                    &mut candidates,
                                    &mut seen,
                                    SpaceExpr::Named {
                                        id: cr.target.clone(),
                                    },
                                );
                            }
                        }
                    }
                }
            }
            RelHint::EmbedsIn(sup, _) => {
                if all_vars_in_scope(sup, bound_space_vars, bound_card_vars) {
                    push_cand(&mut candidates, &mut seen, sup.clone());
                    if kb.space_idx.contains_key("empty-space") {
                        push_cand(
                            &mut candidates,
                            &mut seen,
                            SpaceExpr::Named {
                                id: "empty-space".to_string(),
                            },
                        );
                    }
                    if let SpaceExpr::Named { id } = sup {
                        for cr in &kb.kb.concrete_relations {
                            if &cr.target == id && cr.embedding_endpoints(kb, &env.axioms).is_some() {
                                push_cand(
                                    &mut candidates,
                                    &mut seen,
                                    SpaceExpr::Named {
                                        id: cr.source.clone(),
                                    },
                                );
                            }
                        }
                    }
                }
            }
            RelHint::SurjectsOnto(tgt, quals) => {
                if all_vars_in_scope(tgt, bound_space_vars, bound_card_vars) {
                    let has_req_pos = |prop_id: &str| -> bool {
                        kb.prop_idx
                            .get(prop_id)
                            .is_some_and(|&pi| (req_pos[pi / 64] & (1u64 << (pi % 64))) != 0)
                    };
                    let tgt_named_neg = |prop_id: &str| -> bool {
                        if let SpaceExpr::Named { id } = tgt {
                            if let (Some(&ti), Some(&pi)) =
                                (kb.space_idx.get(id), kb.prop_idx.get(prop_id))
                            {
                                return (kb.space_neg_bits[ti][pi / 64] & (1u64 << (pi % 64))) != 0;
                            }
                        }
                        false
                    };
                    let tgt_compat = match tgt {
                        SpaceExpr::Named { id } => kb.space_idx.get(id).map_or(true, |&ti| {
                            bits_match(
                                &kb.space_pos_bits[ti],
                                &kb.space_neg_bits[ti],
                                &req_pos,
                                &req_neg,
                                false,
                            )
                        }),
                        _ => true,
                    };
                    if tgt_compat {
                        push_cand(&mut candidates, &mut seen, tgt.clone());
                    }
                    if *quals == crate::ast::MapQuals::CONTINUOUS {
                        // A discrete space on `|tgt|` is disconnected when `|tgt| >= 2` (`~subsingleton`)
                        // and non-compact when `tgt` is infinite (`~finite`).
                        let disc_impossible = (has_req_pos("connected")
                            && tgt_named_neg("subsingleton"))
                            || (has_req_pos("compact") && tgt_named_neg("finite"));
                        if !disc_impossible {
                            push_cand(
                                &mut candidates,
                                &mut seen,
                                SpaceExpr::Family {
                                    family: "discrete-spaces".to_string(),
                                    args: vec![CardExpr::Func {
                                        func: "size".to_string(),
                                        space: Box::new(tgt.clone()),
                                    }],
                                },
                            );
                        }
                    }
                    let perfect_q = crate::ast::MapQuals {
                        perfect: true,
                        ..crate::ast::MapQuals::CONTINUOUS
                    }
                    .close();
                    if perfect_q.entails(*quals) {
                        // The Alexandroff duplicate of any nonempty space has isolated points, so is disconnected.
                        let ad_impossible =
                            has_req_pos("connected") && tgt_named_neg("empty-space-property");
                        if !ad_impossible {
                            push_cand(
                                &mut candidates,
                                &mut seen,
                                SpaceExpr::Op {
                                    op: "alexandroff-duplicate".to_string(),
                                    args: vec![tgt.clone()],
                                },
                            );
                        }
                    }
                    // Prioritize registered universal surjection models (`cantor-set`, `stone-cech-naturals`,
                    // `stone-cech-two-to-c`, `baire-space`, ...) that match the required property bits!
                    for udef in &kb.kb.universal_relations {
                        if udef.relation != "surjects" || !udef.map_quals.entails(*quals) {
                            continue;
                        }
                        if let crate::kb::UniversalSpacePattern::Named { ref id } =
                            udef.universal_space
                        {
                            if let Some(&ui) = kb.space_idx.get(id) {
                                if kb.kb.spaces[ui]
                                    .requires
                                    .iter()
                                    .all(|r| env.axioms.contains(r))
                                    && bits_match(
                                        &kb.space_pos_bits[ui],
                                        &kb.space_neg_bits[ui],
                                        &req_pos,
                                        &req_neg,
                                        false,
                                    )
                                {
                                    push_cand(
                                        &mut candidates,
                                        &mut seen,
                                        SpaceExpr::Named { id: id.clone() },
                                    );
                                }
                            }
                        }
                    }
                    if let SpaceExpr::Named { id } = tgt {
                        for cr in &kb.kb.concrete_relations {
                            if cr.relation == "surjects" && &cr.target == id {
                                push_cand(
                                    &mut candidates,
                                    &mut seen,
                                    SpaceExpr::Named {
                                        id: cr.source.clone(),
                                    },
                                );
                            }
                        }
                    }
                }
            }
            RelHint::ImageOf(src) => {
                if all_vars_in_scope(src, bound_space_vars, bound_card_vars) {
                    push_cand(&mut candidates, &mut seen, src.clone());
                    if kb.space_idx.contains_key("one-point-space") {
                        push_cand(
                            &mut candidates,
                            &mut seen,
                            SpaceExpr::Named {
                                id: "one-point-space".to_string(),
                            },
                        );
                    }
                    if let SpaceExpr::Named { id } = src {
                        for cr in &kb.kb.concrete_relations {
                            if cr.relation == "surjects" && &cr.source == id {
                                push_cand(
                                    &mut candidates,
                                    &mut seen,
                                    SpaceExpr::Named {
                                        id: cr.target.clone(),
                                    },
                                );
                            }
                        }
                    }
                }
            }
        }
    }

    // 2. Existing bound space variables in scope.
    for bv in bound_space_vars {
        push_cand(&mut candidates, &mut seen, SpaceExpr::Var { name: bv.clone() });
    }

    // 3. Exact bitmask match among canonical named spaces (sub-millisecond scan,
    //    overlaying any axiom-activated `independent_cases` on each space!).
    let mut exact_spaces: Vec<usize> = Vec::new();
    let mut compatible_spaces: Vec<(usize, u32)> = Vec::new();
    // Collect active axiom-gated implications as compact `(hyps, concl)` tuples so we ONLY
    // place a ZFC space into `compatible_spaces` if an active axiom theorem can actually fire on it!
    let active_axiom_imps: Vec<(Vec<(usize, bool)>, Option<(usize, bool)>)> = if env.axioms.is_empty() {
        Vec::new()
    } else {
        kb.axiom_gated_implications
            .iter()
            .map(|&i| &kb.kb.implications[i])
            .filter(|t| t.axioms.iter().all(|a| env.axioms.contains(a)))
            .map(|t| {
                let hyps: Vec<(usize, bool)> = t
                    .hypotheses
                    .iter()
                    .filter_map(|(p, v)| kb.prop_idx.get(p).map(|&pi| (pi, *v)))
                    .collect();
                let concl = t
                    .conclusion
                    .as_ref()
                    .and_then(|(p, v)| kb.prop_idx.get(p).map(|&pi| (pi, *v)));
                (hyps, concl)
            })
            .collect()
    };
    let space_can_fire_axiom_imp = |pos: &[u64], neg: &[u64]| -> bool {
        let has_lit = |pi: usize, val: bool| -> bool {
            let bit = 1u64 << (pi % 64);
            if val {
                (pos[pi / 64] & bit) != 0
            } else {
                (neg[pi / 64] & bit) != 0
            }
        };
        for (hyps, concl) in &active_axiom_imps {
            // Forward firing: all hypotheses hold and conclusion is not yet known.
            let all_hyps = hyps.iter().all(|&(pi, v)| has_lit(pi, v));
            if all_hyps {
                if let Some((cpi, cv)) = *concl {
                    if !has_lit(cpi, cv) {
                        return true;
                    }
                }
            }
            // Contrapositive firing: conclusion is false, all but one hyp hold, missing hyp unknown.
            if let Some((cpi, cv)) = *concl {
                if has_lit(cpi, !cv) && !hyps.is_empty() {
                    let unknown_count = hyps
                        .iter()
                        .filter(|&&(pi, v)| !has_lit(pi, v) && !has_lit(pi, !v))
                        .count();
                    let false_count = hyps.iter().filter(|&&(pi, v)| has_lit(pi, !v)).count();
                    if false_count == 0 && unknown_count == 1 {
                        return true;
                    }
                }
            }
        }
        false
    };
    let score_missing = |pos: &[u64], neg: &[u64]| -> u32 {
        let mut missing = 0u32;
        for w in 0..kb.prop_words {
            missing += (req_pos[w] & !pos[w]).count_ones();
            missing += (req_neg[w] & !neg[w]).count_ones();
        }
        missing
    };

    for (si, sp) in kb.kb.spaces.iter().enumerate() {
        if !sp.requires.iter().all(|r| env.axioms.contains(r)) {
            continue;
        }
        if allowed_named_spaces.is_some_and(|allowed| !allowed.contains(&sp.id)) {
            continue;
        }
        if let Some(ref fam) = family_hint {
            if sp.family.as_deref() != Some(fam.as_str()) {
                continue;
            }
        }
        let has_active_ind = !env.axioms.is_empty()
            && sp
                .independent_cases
                .iter()
                .any(|ic| !ic.axioms.is_empty() && ic.axioms.iter().all(|a| env.axioms.contains(a)));
        if !has_active_ind {
            let pos = &kb.space_pos_bits[si];
            let neg = &kb.space_neg_bits[si];
            if bits_match(pos, neg, &req_pos, &req_neg, true) {
                exact_spaces.push(si);
            } else if bits_match(pos, neg, &req_pos, &req_neg, false) {
                let missing = score_missing(pos, neg);
                if missing <= 1 && (!sp.requires.is_empty() || space_can_fire_axiom_imp(pos, neg)) {
                    compatible_spaces.push((si, missing));
                }
            }
        } else {
            let mut pos = kb.space_pos_bits[si].clone();
            let mut neg = kb.space_neg_bits[si].clone();
            for ic in &sp.independent_cases {
                if ic.axioms.iter().all(|a| env.axioms.contains(a)) {
                    if let Some(&pi) = kb.prop_idx.get(&ic.property) {
                        if ic.value {
                            pos[pi / 64] |= 1u64 << (pi % 64);
                        } else {
                            neg[pi / 64] |= 1u64 << (pi % 64);
                        }
                    }
                }
            }
            if bits_match(&pos, &neg, &req_pos, &req_neg, true) {
                exact_spaces.push(si);
            } else if bits_match(&pos, &neg, &req_pos, &req_neg, false) {
                compatible_spaces.push((si, score_missing(&pos, &neg)));
            }
        }
    }
    let bridge_sep_flags: HashMap<usize, bool> = if card_sep_pairs.is_empty() {
        HashMap::new()
    } else {
        exact_spaces
            .iter()
            .map(|&si| (si, space_separates_card_pairs(si, env, &card_sep_pairs, kb)))
            .collect()
    };
    let countable_pi = kb.prop_idx.get("countable").copied();
    exact_spaces.sort_by_key(|&si| {
        let sp = &kb.kb.spaces[si];
        let bridge_sep = bridge_sep_flags.get(&si).copied().unwrap_or(false);
        let const_match = !card_const_bounds.is_empty()
            && card_const_bounds.iter().all(|(func, bound, strict)| {
                space_matches_card_const_lower(
                    sp,
                    &kb.space_neg_bits[si],
                    countable_pi,
                    func,
                    bound,
                    *strict,
                )
            });
        let card_priority = if card_funcs.is_empty() || bridge_sep || const_match {
            0u8
        } else if sp
            .cardinals
            .iter()
            .any(|cf| card_funcs.iter().any(|f| cf.left == *f || cf.right == *f))
            || sp.simplicity_rank < 300
        {
            1u8
        } else {
            2u8
        };
        (
            card_priority,
            sp.needs_shrink,
            sp.requires.len(),
            sp.simplicity_rank,
            sp.id.len(),
            &sp.id,
        )
    });
    let exact_count = exact_spaces.len();
    let mut non_card_count = 0usize;
    for si in exact_spaces {
        if candidates.len() >= budget.max_candidates_per_var {
            break;
        }
        if !card_funcs.is_empty() && allowed_named_spaces.is_none() {
            let sp = &kb.kb.spaces[si];
            let bridge_sep = bridge_sep_flags.get(&si).copied().unwrap_or(false);
            let has_rel_card = bridge_sep
                || sp
                    .cardinals
                    .iter()
                    .any(|cf| card_funcs.iter().any(|f| cf.left == *f || cf.right == *f));
            if !has_rel_card {
                if non_card_count >= 12 {
                    continue;
                }
                non_card_count += 1;
            }
        }
        push_cand(
            &mut candidates,
            &mut seen,
            SpaceExpr::Named {
                id: kb.kb.spaces[si].id.clone(),
            },
        );
    }

    // 4. Parametric family instances if family_hint is set or bound cardinal vars exist.
    if let Some(ref fam) = family_hint {
        for cv in bound_card_vars {
            push_cand(
                &mut candidates,
                &mut seen,
                SpaceExpr::Family {
                    family: fam.clone(),
                    args: vec![CardExpr::Var { name: cv.clone() }],
                },
            );
        }
        for c in ["aleph0", "aleph1", "aleph2", "c", "power"] {
            push_cand(
                &mut candidates,
                &mut seen,
                SpaceExpr::Family {
                    family: fam.clone(),
                    args: vec![CardExpr::Const { id: c.to_string() }],
                },
            );
        }
    }

    // 5. Generic transfer-driven backward construction search across ALL registered operators
    //    when no named space satisfies the target (or we have fewer than 4 total candidates)!
    //    Skip when an exact named space already satisfies a pure property-literal conjunction on `var`.
    fn formula_only_var_props(var: &str, f: &Formula) -> bool {
        match f {
            Formula::And(items) => items.iter().all(|it| formula_only_var_props(var, it)),
            Formula::Atom(Atom::Prop { space: SpaceExpr::Var { name }, .. }) => name == var,
            Formula::Not(inner) => matches!(
                inner.as_ref(),
                Formula::Atom(Atom::Prop { space: SpaceExpr::Var { name }, .. }) if name == var
            ),
            _ => false,
        }
    }
    let pure_exact_hit = exact_count > 0 && formula_only_var_props(var, body);
    let req_contradictory = (0..kb.prop_words).any(|w| (req_pos[w] & req_neg[w]) != 0);
    if !req_contradictory
        && !pure_exact_hit
        && (exact_count == 0 || candidates.len() < 4.min(budget.max_candidates_per_var))
        && op_var_targets.is_empty()
        && budget.max_construction_depth > 0
        && family_hint.is_none()
    {
        deadline.check()?;
        let constructed = crate::research::backward_search_constructions(
            kb,
            &req_pos,
            &req_neg,
            &env.axioms,
            budget,
            deadline,
        )?;
        for expr in constructed {
            push_cand(&mut candidates, &mut seen, expr);
            if candidates.len() >= budget.max_candidates_per_var {
                break;
            }
        }
    }

    // 6. Include a small slice of compatible spaces ONLY when active axioms could derive new facts!
    if candidates.len() < 4 && !compatible_spaces.is_empty() {
        compatible_spaces.sort_by_key(|&(si, missing)| {
            let sp = &kb.kb.spaces[si];
            (missing, sp.simplicity_rank, sp.id.len(), &sp.id)
        });
        for (si, _) in compatible_spaces.into_iter().take(2) {
            push_cand(
                &mut candidates,
                &mut seen,
                SpaceExpr::Named {
                    id: kb.kb.spaces[si].id.clone(),
                },
            );
        }
    }

    candidates.truncate(budget.max_candidates_per_var);
    Ok(candidates)
}

/// Generate candidate cardinal values for `exists(card k, ...)`.
pub fn generate_card_candidates(bound_card_vars: &[String], bound_space_vars: &[String]) -> Vec<CardExpr> {
    let mut out = vec![
        CardExpr::Nat { value: 0 },
        CardExpr::Nat { value: 1 },
        CardExpr::Nat { value: 2 },
        CardExpr::Const { id: "aleph0".to_string() },
        CardExpr::Const { id: "aleph1".to_string() },
        CardExpr::Const { id: "aleph2".to_string() },
        CardExpr::Const { id: "c".to_string() },
        CardExpr::Const { id: "powerOne".to_string() },
        CardExpr::Const { id: "power".to_string() },
    ];
    for cv in bound_card_vars {
        let v = CardExpr::Var { name: cv.clone() };
        out.push(v.clone());
        out.push(CardExpr::Succ { inner: Box::new(v.clone()) });
        out.push(CardExpr::Pow {
            base: Box::new(CardExpr::Nat { value: 2 }),
            exp: Box::new(v),
        });
    }
    for sv in bound_space_vars {
        let sz = CardExpr::Func {
            func: "size".to_string(),
            space: Box::new(SpaceExpr::Var { name: sv.clone() }),
        };
        out.push(sz.clone());
        out.push(CardExpr::Succ { inner: Box::new(sz.clone()) });
        out.push(CardExpr::Pow {
            base: Box::new(CardExpr::Nat { value: 2 }),
            exp: Box::new(sz),
        });
    }
    out
}

fn collect_card_const_lower_bounds(
    var: &str,
    formula: &Formula,
    out: &mut Vec<(String, String, bool)>,
) {
    fn var_func<'a>(c: &'a CardExpr, var: &str) -> Option<&'a str> {
        match c {
            CardExpr::Func { func, space }
                if matches!(space.as_ref(), SpaceExpr::Var { name } if name == var) =>
            {
                Some(func.as_str())
            }
            _ => None,
        }
    }
    match formula {
        Formula::And(fs) => {
            for f in fs {
                collect_card_const_lower_bounds(var, f, out);
            }
        }
        Formula::Atom(Atom::CardCmp { left, op, right }) => {
            if let (Some(f), CardExpr::Const { id }) = (var_func(left, var), right) {
                match op {
                    CmpOp::Gt => out.push((f.to_string(), id.clone(), true)),
                    CmpOp::Ge | CmpOp::Eq => out.push((f.to_string(), id.clone(), false)),
                    _ => {}
                }
            } else if let (CardExpr::Const { id }, Some(f)) = (left, var_func(right, var)) {
                match op {
                    CmpOp::Lt => out.push((f.to_string(), id.clone(), true)),
                    CmpOp::Le | CmpOp::Eq => out.push((f.to_string(), id.clone(), false)),
                    _ => {}
                }
            }
        }
        _ => {}
    }
}

fn card_const_satisfies_lower(rhs: &str, bound: &str, strict: bool) -> bool {
    if !strict && rhs == bound {
        return true;
    }
    match bound {
        "aleph0" => matches!(rhs, "aleph1" | "aleph2" | "c" | "powerOne" | "power" | "doublePower"),
        "aleph1" => matches!(rhs, "aleph2" | "powerOne" | "power" | "doublePower"),
        "aleph2" => matches!(rhs, "doublePower"),
        "c" => matches!(rhs, "power" | "doublePower"),
        "powerOne" => matches!(rhs, "power" | "doublePower"),
        "power" => matches!(rhs, "doublePower"),
        _ => false,
    }
}

fn space_matches_card_const_lower(
    sp: &crate::kb::SpaceDef,
    neg_bits: &[u64],
    countable_pi: Option<usize>,
    func: &str,
    bound: &str,
    strict: bool,
) -> bool {
    if func == "size" && bound == "aleph0" {
        if let Some(cpi) = countable_pi {
            if (neg_bits[cpi / 64] & (1u64 << (cpi % 64))) != 0 {
                return true;
            }
        }
    }
    sp.cardinals.iter().any(|cf| {
        if cf.left == func && matches!(cf.op.as_str(), "=" | ">=" | ">") {
            card_const_satisfies_lower(&cf.right, bound, strict && cf.op != ">")
        } else if cf.right == func && matches!(cf.op.as_str(), "=" | "<=" | "<") {
            card_const_satisfies_lower(&cf.left, bound, strict && cf.op != "<")
        } else {
            false
        }
    })
}

fn collect_card_upper_bounds_for_var(formula: &Formula, var: &str, out: &mut Vec<CardExpr>) {
    match formula {
        Formula::And(fs) | Formula::Or(fs) => {
            for f in fs {
                collect_card_upper_bounds_for_var(f, var, out);
            }
        }
        Formula::Atom(Atom::CardCmp { left, op, right }) => {
            let is_var_func = |c: &CardExpr| {
                matches!(
                    c,
                    CardExpr::Func { space, .. }
                        if matches!(space.as_ref(), SpaceExpr::Var { name } if name == var)
                )
            };
            if is_var_func(left) && matches!(op, CmpOp::Le | CmpOp::Eq) && !out.contains(right) {
                out.push(right.clone());
            } else if is_var_func(right)
                && matches!(op, CmpOp::Ge | CmpOp::Eq)
                && !out.contains(left)
            {
                out.push(left.clone());
            }
        }
        _ => {}
    }
}

fn all_vars_in_scope(
    expr: &SpaceExpr,
    bound_space_vars: &[String],
    bound_card_vars: &[String],
) -> bool {
    match expr {
        SpaceExpr::Var { name } => bound_space_vars.iter().any(|v| v == name),
        SpaceExpr::Named { .. } | SpaceExpr::IndexedProd { .. } => true,
        SpaceExpr::Family { args, .. } => args
            .iter()
            .all(|c| card_vars_in_scope(c, bound_space_vars, bound_card_vars)),
        SpaceExpr::Op { args, .. } => args
            .iter()
            .all(|a| all_vars_in_scope(a, bound_space_vars, bound_card_vars)),
        SpaceExpr::Power { base, exp } => {
            all_vars_in_scope(base, bound_space_vars, bound_card_vars)
                && card_vars_in_scope(exp, bound_space_vars, bound_card_vars)
        }
    }
}

fn card_vars_in_scope(
    c: &CardExpr,
    bound_space_vars: &[String],
    bound_card_vars: &[String],
) -> bool {
    match c {
        CardExpr::Func { space, .. } => {
            all_vars_in_scope(space, bound_space_vars, bound_card_vars)
        }
        CardExpr::Succ { inner } => card_vars_in_scope(inner, bound_space_vars, bound_card_vars),
        CardExpr::Pow { base, exp }
        | CardExpr::Max {
            left: base,
            right: exp,
        }
        | CardExpr::Min {
            left: base,
            right: exp,
        }
        | CardExpr::Mul {
            left: base,
            right: exp,
        } => {
            card_vars_in_scope(base, bound_space_vars, bound_card_vars)
                && card_vars_in_scope(exp, bound_space_vars, bound_card_vars)
        }
        CardExpr::Var { name } => bound_card_vars.iter().any(|v| v == name),
        CardExpr::Const { .. } | CardExpr::Nat { .. } => true,
    }
}

/// Extract concrete cardinal expressions equated to `card_var` in `f` (e.g. `k = aleph_0`, `k = 2`),
/// or implied by `Homeo(sorgenfrey-plane, sorgenfrey-line^k)` (`k = 2`) / `Homeo(hilbert-cube, unit-interval^k)` (`k = aleph_0`).
pub fn extract_card_eq_hints(card_var: &str, f: &Formula, kb: &KbIndex) -> Vec<CardExpr> {
    let mut out = Vec::new();
    fn visit(card_var: &str, f: &Formula, kb: &KbIndex, out: &mut Vec<CardExpr>) {
        match f {
            Formula::And(items) => {
                for it in items {
                    visit(card_var, it, kb, out);
                }
            }
            Formula::Quant {
                quant: Quantifier::Exists,
                var,
                body,
                ..
            } => {
                if var == card_var || !out.is_empty() || matches!(body.as_ref(), Formula::And(_) | Formula::Atom(_)) {
                    visit(card_var, body, kb, out);
                }
            }
            Formula::Atom(Atom::CardCmp {
                left,
                op: crate::ast::CmpOp::Eq,
                right,
            }) => {
                if matches!(left, CardExpr::Var { name } if name == card_var)
                    && !matches!(right, CardExpr::Var { .. })
                    && !out.contains(right)
                {
                    out.push(right.clone());
                } else if matches!(right, CardExpr::Var { name } if name == card_var)
                    && !matches!(left, CardExpr::Var { .. })
                    && !out.contains(left)
                {
                    out.push(left.clone());
                }
            }
            Formula::Atom(Atom::Homeo { left, right }) => {
                let mut check_pair = |pow_side: &SpaceExpr, other: &SpaceExpr| {
                    let SpaceExpr::Power { base, exp } = pow_side else {
                        return;
                    };
                    if !matches!(exp.as_ref(), CardExpr::Var { name } if name == card_var) {
                        return;
                    }
                    let mut push = |c: CardExpr| {
                        if !out.contains(&c) {
                            out.push(c);
                        }
                    };
                    if let SpaceExpr::Power { base: b2, exp: e2 } = other {
                        if b2 == base && !matches!(e2.as_ref(), CardExpr::Var { .. }) {
                            push((**e2).clone());
                        }
                    } else if other == base.as_ref() {
                        push(CardExpr::Nat { value: 1 });
                    } else if matches!(other, SpaceExpr::Named { id } if id == "one-point-space") {
                        push(CardExpr::Nat { value: 0 });
                    } else if let (SpaceExpr::Named { id: base_id }, SpaceExpr::Named { id: sp_id }) =
                        (base.as_ref(), other)
                    {
                        if let Some(&si) = kb.space_idx.get(sp_id) {
                            if let Some(ref c) = kb.kb.spaces[si].construction {
                                if c.operator == "product"
                                    && c.args.len() == 2
                                    && c.args[0] == *base_id
                                    && c.args[1] == *base_id
                                {
                                    push(CardExpr::Nat { value: 2 });
                                } else if c.operator == "countable-power"
                                    && c.args.len() == 1
                                    && c.args[0] == *base_id
                                {
                                    push(CardExpr::Const {
                                        id: "aleph0".to_string(),
                                    });
                                }
                            }
                        }
                    }
                };
                check_pair(left, right);
                check_pair(right, left);
            }
            _ => {}
        }
    }
    visit(card_var, f, kb, &mut out);
    out
}

/// Extract property requirements placed on unary operator applications `op(var)` in `body`,
/// e.g. `perfectly-normal(fan-test-bouquet(x)) & ~sequential(fan-test-bouquet(x))`.
fn extract_op_var_targets(
    var: &str,
    body: &Formula,
    kb: &KbIndex,
) -> HashMap<String, (Vec<u64>, Vec<u64>)> {
    let mut map: HashMap<String, (Vec<u64>, Vec<u64>)> = HashMap::new();
    fn visit(
        var: &str,
        f: &Formula,
        kb: &KbIndex,
        map: &mut HashMap<String, (Vec<u64>, Vec<u64>)>,
    ) {
        match f {
            Formula::And(items) => {
                for it in items {
                    visit(var, it, kb, map);
                }
            }
            Formula::Atom(atom) => {
                if let Atom::Prop {
                    prop,
                    space: SpaceExpr::Op { op, args },
                } = atom
                {
                    if args.len() == 1
                        && matches!(&args[0], SpaceExpr::Var { name } if name == var)
                    {
                        if let Some(&pi) = kb.prop_idx.get(prop) {
                            let entry = map
                                .entry(op.clone())
                                .or_insert_with(|| (vec![0u64; kb.prop_words], vec![0u64; kb.prop_words]));
                            entry.0[pi / 64] |= 1u64 << (pi % 64);
                        }
                    }
                }
            }
            Formula::Not(inner) => {
                if let Formula::Atom(Atom::Prop {
                    prop,
                    space: SpaceExpr::Op { op, args },
                }) = inner.as_ref()
                {
                    if args.len() == 1
                        && matches!(&args[0], SpaceExpr::Var { name } if name == var)
                    {
                        if let Some(&pi) = kb.prop_idx.get(prop) {
                            let entry = map
                                .entry(op.clone())
                                .or_insert_with(|| (vec![0u64; kb.prop_words], vec![0u64; kb.prop_words]));
                            entry.1[pi / 64] |= 1u64 << (pi % 64);
                        }
                    }
                }
            }
            _ => {}
        }
    }
    visit(var, body, kb, &mut map);
    map
}

/// Synthesize universal-space candidates when `var` plays a universal role in a clause like
/// `forall(y, Antecedent(y) -> embeds(y, var))` or `forall(y, Antecedent(y) -> surjects(var, y))`.
#[allow(clippy::too_many_arguments)]
fn extract_universal_role_candidates(
    env: &DpllEnv,
    var: &str,
    body: &Formula,
    req_pos: &[u64],
    req_neg: &[u64],
    bound_space_vars: &[String],
    bound_card_vars: &[String],
    kb: &KbIndex,
) -> Vec<SpaceExpr> {
    use crate::kb::UniversalSpacePattern;

    fn flatten_or<'a>(f: &'a Formula, out: &mut Vec<&'a Formula>) {
        match f {
            Formula::Or(items) => {
                for it in items {
                    flatten_or(it, out);
                }
            }
            other => out.push(other),
        }
    }

    fn collect_conjuncts<'a>(f: &'a Formula, out: &mut Vec<&'a Formula>) {
        match f {
            Formula::And(items) => {
                for it in items {
                    collect_conjuncts(it, out);
                }
            }
            other => out.push(other),
        }
    }

    fn collect_card_upper_bounds(
        y_var: &str,
        f: &Formula,
        bound_space_vars: &[String],
        bound_card_vars: &[String],
        out: &mut HashMap<String, Vec<(CardExpr, bool)>>,
    ) {
        match f {
            Formula::And(items) => {
                for it in items {
                    collect_card_upper_bounds(y_var, it, bound_space_vars, bound_card_vars, out);
                }
            }
            Formula::Atom(Atom::CardCmp { left, op, right }) => {
                let record = |func: &str, bound: &CardExpr, strict: bool, out: &mut HashMap<String, Vec<(CardExpr, bool)>>| {
                    if card_vars_in_scope(bound, bound_space_vars, bound_card_vars) {
                        out.entry(func.to_string()).or_default().push((bound.clone(), strict));
                    }
                };
                match (left, *op, right) {
                    (CardExpr::Func { func, space }, CmpOp::Le | CmpOp::Eq, bound)
                        if matches!(space.as_ref(), SpaceExpr::Var { name } if name == y_var) =>
                    {
                        record(func, bound, false, out);
                    }
                    (CardExpr::Func { func, space }, CmpOp::Lt, bound)
                        if matches!(space.as_ref(), SpaceExpr::Var { name } if name == y_var) =>
                    {
                        record(func, bound, true, out);
                    }
                    (bound, CmpOp::Ge | CmpOp::Eq, CardExpr::Func { func, space })
                        if matches!(space.as_ref(), SpaceExpr::Var { name } if name == y_var) =>
                    {
                        record(func, bound, false, out);
                    }
                    (bound, CmpOp::Gt, CardExpr::Func { func, space })
                        if matches!(space.as_ref(), SpaceExpr::Var { name } if name == y_var) =>
                    {
                        record(func, bound, true, out);
                    }
                    _ => {}
                }
            }
            _ => {}
        }
    }

    fn base_expr_from_spec(spec: &str) -> Option<SpaceExpr> {
        if let Some(id) = spec.strip_prefix("named:") {
            Some(SpaceExpr::Named { id: id.to_string() })
        } else if spec == "discrete:2" {
            Some(SpaceExpr::Family {
                family: "discrete-spaces".to_string(),
                args: vec![CardExpr::Nat { value: 2 }],
            })
        } else {
            None
        }
    }

    fn is_continuum_expr(c: &CardExpr) -> bool {
        matches!(c, CardExpr::Const { id } if id == "c")
            || matches!(
                c,
                CardExpr::Pow { base, exp }
                    if matches!(base.as_ref(), CardExpr::Nat { value: 2 })
                        && matches!(exp.as_ref(), CardExpr::Const { id } if id == "aleph0")
            )
    }

    fn is_power_c_expr(c: &CardExpr) -> bool {
        matches!(c, CardExpr::Const { id } if id == "power")
            || matches!(
                c,
                CardExpr::Pow { base, exp }
                    if matches!(base.as_ref(), CardExpr::Nat { value: 2 })
                        && is_continuum_expr(exp)
            )
    }

    let mut conjuncts = Vec::new();
    collect_conjuncts(body, &mut conjuncts);

    let has_req_bits =
        req_pos.iter().any(|&w| w != 0) || req_neg.iter().any(|&w| w != 0);
    let missing_bits = |sp_pos: &[u64], sp_neg: &[u64]| -> Option<u32> {
        if !bits_match(sp_pos, sp_neg, req_pos, req_neg, false) {
            return None;
        }
        let mut missing = 0u32;
        for i in 0..req_pos.len() {
            missing += (req_pos[i] & !sp_pos[i]).count_ones();
            missing += (req_neg[i] & !sp_neg[i]).count_ones();
        }
        Some(missing)
    };
    let score_candidate = |expr: &SpaceExpr| -> Option<u32> {
        if !has_req_bits {
            return Some(0);
        }
        if let SpaceExpr::Named { id } = expr {
            if let Some(&si) = kb.space_idx.get(id) {
                let zfc_fit = missing_bits(&kb.space_pos_bits[si], &kb.space_neg_bits[si])?;
                if zfc_fit == 0 || env.axioms.is_empty() {
                    return Some(zfc_fit);
                }
            }
        }
        let mut probe = env.clone();
        let sid = probe.intern_space(expr, kb);
        if probe.check_consistency_ok(kb).is_err() {
            return None;
        }
        let (sp_pos, sp_neg) = probe.forced_bitmasks(sid, kb)?;
        missing_bits(&sp_pos, &sp_neg)
    };

    let mut scored: Vec<(u32, usize, SpaceExpr)> = Vec::new();
    let mut seen: HashSet<SpaceExpr> = HashSet::new();
    let mut consider = |expr: SpaceExpr| {
        if seen.insert(expr.clone()) {
            if let Some(missing) = score_candidate(&expr) {
                let idx = scored.len();
                scored.push((missing, idx, expr));
            }
        }
    };

    for conj in conjuncts {
        let Formula::Quant {
            quant: Quantifier::Forall,
            var: y_var,
            sort: Sort::Space,
            body: inner,
        } = conj
        else {
            continue;
        };

        let mut disjuncts = Vec::new();
        flatten_or(inner, &mut disjuncts);

        for (idx, d) in disjuncts.iter().enumerate() {
            let role = match d {
                Formula::Atom(Atom::Embeds {
                    source,
                    target,
                    quals,
                }) if matches!(source, SpaceExpr::Var { name } if name == y_var)
                    && matches!(target, SpaceExpr::Var { name } if name == var) =>
                {
                    Some(("embeds", *quals, crate::ast::MapQuals::CONTINUOUS))
                }
                Formula::Atom(Atom::Surjects {
                    source,
                    target,
                    quals,
                }) if matches!(source, SpaceExpr::Var { name } if name == var)
                    && matches!(target, SpaceExpr::Var { name } if name == y_var) =>
                {
                    Some(("surjects", crate::ast::EmbedQuals::BARE, *quals))
                }
                _ => None,
            };
            let Some((rel, eq, mq)) = role else {
                continue;
            };

            let ant_items: Vec<Formula> = disjuncts
                .iter()
                .enumerate()
                .filter(|&(j, _)| j != idx)
                .map(|(_, f)| f.negate_nnf())
                .collect();
            let ant = Formula::And(ant_items);

            let (y_pos, _, _, _, _) = extract_var_hints(env, y_var, &ant, kb);
            let mut card_bounds: HashMap<String, Vec<(CardExpr, bool)>> = HashMap::new();
            collect_card_upper_bounds(y_var, &ant, bound_space_vars, bound_card_vars, &mut card_bounds);

            // Implied countable cardinal bounds from binary properties on `y_var`.
            let y_has = |prop: &str| -> bool {
                kb.prop_idx
                    .get(prop)
                    .is_some_and(|&pi| (y_pos[pi / 64] & (1u64 << (pi % 64))) != 0)
            };
            if y_has("second-countable") {
                card_bounds
                    .entry("weight".to_string())
                    .or_default()
                    .push((CardExpr::Const { id: "aleph0".to_string() }, false));
            }
            if y_has("separable") {
                card_bounds
                    .entry("density".to_string())
                    .or_default()
                    .push((CardExpr::Const { id: "aleph0".to_string() }, false));
            }
            if y_has("countable") {
                card_bounds
                    .entry("size".to_string())
                    .or_default()
                    .push((CardExpr::Const { id: "aleph0".to_string() }, false));
            }

            // Evaluate each registered universal relation law in KB order (named spaces first, then powers).
            for law in &kb.kb.universal_relations {
                if law.relation != rel {
                    continue;
                }
                if rel == "embeds" && !law.embed_quals.entails(eq) {
                    continue;
                }
                if rel == "surjects" && !law.map_quals.close().entails(mq.close()) {
                    continue;
                }
                if !law.required_props.iter().all(|p| y_has(p)) {
                    continue;
                }

                let collapses_to_aleph0 = |b: &CardExpr, strict: bool| -> bool {
                    strict
                        && (matches!(b, CardExpr::Const { id } if id == "aleph1")
                            || (is_continuum_expr(b) && env.axioms.contains("ch")))
                };

                match &law.universal_space {
                    UniversalSpacePattern::Named { id } => {
                        if let Some(&si) = kb.space_idx.get(id) {
                            if !kb.kb.spaces[si]
                                .requires
                                .iter()
                                .all(|r| env.axioms.contains(r))
                            {
                                continue;
                            }
                        }
                        if let (Some(ref cf), Some(ref cb)) = (&law.card_func, &law.card_bound) {
                            let bounds = card_bounds.get(cf).map(|v| v.as_slice()).unwrap_or(&[]);
                            let bound_ok = bounds.iter().any(|(b, strict)| match cb.as_str() {
                                "aleph0" => {
                                    matches!(b, CardExpr::Const { id } if id == "aleph0")
                                        || collapses_to_aleph0(b, *strict)
                                }
                                "aleph1" => matches!(b, CardExpr::Const { id } if id == "aleph0" || id == "aleph1"),
                                "c" => {
                                    matches!(b, CardExpr::Const { id } if id == "aleph0" || id == "aleph1")
                                        || is_continuum_expr(b)
                                }
                                "power" => {
                                    matches!(b, CardExpr::Const { id } if id == "aleph0" || id == "aleph1")
                                        || is_continuum_expr(b)
                                        || is_power_c_expr(b)
                                }
                                _ => false,
                            });
                            if !bound_ok {
                                continue;
                            }
                        }
                        consider(SpaceExpr::Named { id: id.clone() });
                    }
                    UniversalSpacePattern::CountablePower { base } => {
                        if let Some(base_expr) = base_expr_from_spec(base) {
                            consider(SpaceExpr::Op {
                                op: "countable-power".to_string(),
                                args: vec![base_expr],
                            });
                        }
                    }
                    UniversalSpacePattern::Power { base } => {
                        let Some(base_expr) = base_expr_from_spec(base) else {
                            continue;
                        };
                        let Some(ref cf) = law.card_func else {
                            continue;
                        };
                        let Some(bounds) = card_bounds.get(cf) else {
                            continue;
                        };
                        for (b, strict) in bounds {
                            // A strict bound `< aleph_1` (or `< c` / `< 2^aleph_0` under CH)
                            // collapses to `<= aleph_0`: try the tighter exponent `aleph_0` first.
                            if collapses_to_aleph0(b, *strict) {
                                consider(SpaceExpr::Power {
                                    base: Box::new(base_expr.clone()),
                                    exp: Box::new(CardExpr::Const {
                                        id: "aleph0".to_string(),
                                    }),
                                });
                            }
                            consider(SpaceExpr::Power {
                                base: Box::new(base_expr.clone()),
                                exp: Box::new(b.clone()),
                            });
                        }
                    }
                    UniversalSpacePattern::DiscreteParam => {
                        let Some(ref cf) = law.card_func else {
                            continue;
                        };
                        let Some(bounds) = card_bounds.get(cf) else {
                            continue;
                        };
                        for (b, strict) in bounds {
                            if collapses_to_aleph0(b, *strict) {
                                consider(SpaceExpr::Family {
                                    family: "discrete-spaces".to_string(),
                                    args: vec![CardExpr::Const {
                                        id: "aleph0".to_string(),
                                    }],
                                });
                            }
                            consider(SpaceExpr::Family {
                                family: "discrete-spaces".to_string(),
                                args: vec![b.clone()],
                            });
                        }
                    }
                }
            }
        }
    }

    scored.sort_by_key(|&(missing, idx, _)| (missing, idx));
    scored.into_iter().map(|(_, _, expr)| expr).collect()
}
