//! Research & discovery engine for Topology by Example:
//!
//! 1. Generic transfer-driven backward construction search across all registered operators
//! 2. Achievable & unwitnessed property-profile enumeration (compact bitsets, millions-scale)
//! 3. Construction argument search & weakest (minimal incomparable) sufficient conditions
//! 4. Partial matches & missing proof obligations (closest spaces & missing transfer laws)
//! 5. Batch recipe evaluation & temporary hypothetical transfer laws (strictly separated from verified coverage)

use crate::ast::SpaceExpr;
use crate::env::close_axioms;
use crate::kb::{
    parse_transfer_role, CompiledTransferClause, KbIndex, OperatorDef, TransferClause, TransferDef,
    TransferLit,
};
use crate::search::{Deadline, SearchBudget};
use serde::{Deserialize, Serialize};
use std::borrow::Cow;
use std::collections::{HashMap, HashSet};

/// Structured space recipe usable without textual parsing.
#[derive(Debug, Clone, PartialEq, Eq, Hash, Serialize, Deserialize)]
#[serde(untagged)]
pub enum Recipe {
    Named(String),
    Op { op: String, args: Vec<Recipe> },
}

impl Recipe {
    pub fn depth(&self) -> usize {
        match self {
            Recipe::Named(_) => 0,
            Recipe::Op { args, .. } => 1 + args.iter().map(Recipe::depth).max().unwrap_or(0),
        }
    }

    pub fn display(&self) -> String {
        match self {
            Recipe::Named(id) => id.clone(),
            Recipe::Op { op, args } => {
                let inner: Vec<String> = args.iter().map(Recipe::display).collect();
                format!("{op}({})", inner.join(", "))
            }
        }
    }

    pub fn to_space_expr(&self) -> SpaceExpr {
        match self {
            Recipe::Named(id) => SpaceExpr::Named { id: id.clone() },
            Recipe::Op { op, args } => SpaceExpr::Op {
                op: op.clone(),
                args: args.iter().map(Recipe::to_space_expr).collect(),
            },
        }
    }
}

/// Temporary hypothetical transfer law supplied by a researcher to estimate coverage ROI
/// before investing in formalising it in Lean.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct HypotheticalTransferSpec {
    pub id: String,
    pub operator: String,
    /// Optional arity when testing a brand-new operator not yet in `content/operators/`.
    #[serde(default)]
    pub arity: Option<usize>,
    /// Optional raw disjunctive clauses (same schema as KB `TransferClause`).
    #[serde(default)]
    pub clauses: Vec<TransferClause>,
    /// Ergonomic rule form: `if_args: {"arg1": ["discrete", "~countable"]}` => `then_result: ["biconnected", ...]`.
    #[serde(default, rename = "if")]
    pub if_args: HashMap<String, Vec<String>>,
    /// Ergonomic conclusions on `result`: e.g. `["fully-normal", "~sequential"]`.
    #[serde(default, rename = "then")]
    pub then_result: Vec<String>,
    /// Optional side conditions `(role, cond_id)`, e.g. `[("arg1", "nonempty")]`.
    #[serde(default)]
    pub conditions: Vec<(String, String)>,
    /// Optional required axiom literals, e.g. `["ch"]`.
    #[serde(default)]
    pub axioms: Vec<String>,
}

/// Evaluated signed property profile for a space or construction recipe.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct EvaluatedProfile {
    pub recipe: String,
    pub depth: usize,
    pub true_properties: Vec<String>,
    pub false_properties: Vec<String>,
    pub unknown_properties: Vec<String>,
    pub consistent: bool,
    /// True iff at least one reported property required a temporary hypothetical transfer law.
    pub uses_hypothetical: bool,
    pub hypothetical_laws_used: Vec<String>,
    /// Properties established ONLY via hypothetical transfer laws (strictly separated from verified).
    pub hypothetical_only_true: Vec<String>,
    pub hypothetical_only_false: Vec<String>,
    /// Compact hex bitmasks when projected onto a requested property list.
    #[serde(skip_serializing_if = "Option::is_none")]
    pub pos_mask_hex: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub neg_mask_hex: Option<String>,
}

/// One minimal sufficient condition set on an operator's argument(s).
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct SufficientConditionSet {
    /// Required signed property literals per argument role (`"arg1"`, `"arg2"`): `prop` or `~prop`.
    pub arg_requirements: HashMap<String, Vec<String>>,
    /// Required side conditions per argument role (`"arg1": ["nonempty"]`).
    pub arg_conditions: HashMap<String, Vec<String>>,
    /// Concrete named witness spaces from the KB satisfying this condition set (for arity 1: `[id]`, arity 2: `[id1, id2]`).
    pub example_witnesses: Vec<Vec<String>>,
    pub uses_hypothetical: bool,
    pub hypothetical_laws_used: Vec<String>,
}

/// Result of `find_sufficient_conditions`.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct SufficientConditionsReport {
    pub operator: String,
    pub arity: usize,
    pub targets: Vec<String>,
    pub axioms: Vec<String>,
    pub possible: bool,
    pub minimal_conditions: Vec<SufficientConditionSet>,
    /// Concrete argument spaces (or pairs) whose forward evaluation establishes all targets
    /// (even when reached via complex multi-step chains beyond compact backward DNF).
    pub direct_witnesses: Vec<Vec<String>>,
}

/// One partial match (named space or construction) with exact satisfied / unknown / contradicted breakdown.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct PartialMatch {
    pub recipe: String,
    pub is_construction: bool,
    pub satisfied_count: usize,
    pub unknown_count: usize,
    pub contradicted_count: usize,
    pub total_requirements: usize,
    pub consistent_with_unknowns: bool,
    pub satisfied: Vec<String>,
    pub unknown: Vec<String>,
    pub contradicted: Vec<String>,
    /// Minimal subset of `unknown` facts whose proof would establish all remaining unknowns via implications.
    pub minimal_missing_facts: Vec<String>,
    /// For constructions, missing transfer laws or argument facts that would establish the unknown targets.
    pub missing_transfer_suggestions: Vec<String>,
    pub uses_hypothetical: bool,
    /// The axioms that the named space needs to exist. Its facts, or the transfer laws of the
    /// construction, may use other axioms of the search: those are not listed here.
    pub requires: Vec<String>,
}

/// Result of `find_partial_matches`.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct PartialMatchesReport {
    pub targets: Vec<String>,
    pub axioms: Vec<String>,
    pub matches: Vec<PartialMatch>,
}

/// One achieved complete property profile in `enumerate_profiles`.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct WitnessedProfileEntry {
    /// Lowercase hex encoding of the k-bit assignment mask (bit j = 1 iff `properties[j]` is true).
    pub mask_hex: String,
    pub recipe: String,
    pub depth: usize,
    pub uses_hypothetical: bool,
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub hypothetical_laws_used: Vec<String>,
}

/// Result of `enumerate_profiles`.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct ProfileEnumerationReport {
    pub properties: Vec<String>,
    pub axioms: Vec<String>,
    pub verified_witnessed_count: usize,
    pub hypothetical_new_count: usize,
    /// Whether the time limit stopped the constructions, so that witnessed profiles may be missing
    /// and may be listed as unwitnessed.
    pub witnessed_truncated: bool,
    pub partial_named_spaces: usize,
    pub unwitnessed_count: usize,
    pub unwitnessed_truncated: bool,
    pub verified_witnessed: Vec<WitnessedProfileEntry>,
    /// Strictly separated: profiles achieved ONLY using temporary hypothetical transfer laws.
    pub hypothetical_witnessed: Vec<WitnessedProfileEntry>,
    /// Compact hex masks of consistent assignments lacking a known witness.
    pub unwitnessed_masks_hex: Vec<String>,
    pub unique_arg_profiles: usize,
    pub recipes_evaluated: usize,
}

// ============================================================================
// Core bitset helpers & hypothetical KB forking
// ============================================================================

#[inline]
pub(crate) fn set_bit(bits: &mut [u64], idx: usize) -> bool {
    let w = idx / 64;
    let m = 1u64 << (idx % 64);
    if (bits[w] & m) == 0 {
        bits[w] |= m;
        true
    } else {
        false
    }
}

#[inline]
pub(crate) fn has_bit(bits: &[u64], idx: usize) -> bool {
    (bits[idx / 64] & (1u64 << (idx % 64))) != 0
}

#[inline]
pub(crate) fn has_contradiction(pos: &[u64], neg: &[u64]) -> bool {
    pos.iter().zip(neg.iter()).any(|(&p, &n)| (p & n) != 0)
}

#[inline]
fn bits_entail(pos: &[u64], neg: &[u64], req_pos: &[u64], req_neg: &[u64]) -> bool {
    for w in 0..req_pos.len() {
        if (pos[w] & req_pos[w]) != req_pos[w] || (neg[w] & req_neg[w]) != req_neg[w] {
            return false;
        }
    }
    true
}

#[inline]
fn bits_compatible(pos: &[u64], neg: &[u64], req_pos: &[u64], req_neg: &[u64]) -> bool {
    for w in 0..req_pos.len() {
        if (neg[w] & req_pos[w]) != 0 || (pos[w] & req_neg[w]) != 0 {
            return false;
        }
    }
    true
}

fn parse_signed_prop(kb: &KbIndex, raw: &str) -> Result<(usize, bool), String> {
    let trimmed = raw.trim();
    let (neg, name) = if let Some(rest) = trimmed.strip_prefix('~') {
        (true, rest.trim())
    } else if let Some(rest) = trimmed.strip_prefix('¬') {
        (true, rest.trim())
    } else {
        (false, trimmed)
    };
    let (pid, base_pos) = kb
        .resolve_property(name)
        .ok_or_else(|| format!("unknown property `{raw}`"))?;
    let &pi = kb
        .prop_idx
        .get(&pid)
        .ok_or_else(|| format!("unknown property `{raw}`"))?;
    Ok((pi, base_pos ^ neg))
}

fn format_signed_prop(kb: &KbIndex, pi: usize, positive: bool) -> String {
    let id = &kb.kb.properties[pi].id;
    if positive {
        id.clone()
    } else {
        format!("~{id}")
    }
}

/// Fork a `KbIndex` with temporary hypothetical transfer laws (and auto-registered temporary
/// operators if an operator isn't yet in `kb.kb.operators`). Base `KbIndex` is untouched.
pub fn fork_kb_with_hypotheticals(
    base: &KbIndex,
    specs: &[HypotheticalTransferSpec],
) -> Result<KbIndex, String> {
    if specs.is_empty() {
        return Ok(base.clone());
    }
    let mut kb = base.kb.clone();
    for spec in specs {
        // Resolve or auto-register operator
        let op_id = base
            .resolve_operator(&spec.operator)
            .unwrap_or_else(|| spec.operator.trim().to_string());
        let mut clauses = spec.clauses.clone();

        // Convert ergonomic `if` / `then` rules into CNF TransferClauses!
        if !spec.then_result.is_empty() {
            let mut premise_lits: Vec<TransferLit> = Vec::new();
            for (role, props) in &spec.if_args {
                if parse_transfer_role(role).is_none() {
                    return Err(format!(
                        "invalid transfer role `{role}` in hypothetical law `{}` (use `arg1`, `arg2`, or `result`)",
                        spec.id
                    ));
                }
                for p in props {
                    let (pi, pos) = parse_signed_prop(base, p)?;
                    premise_lits.push(TransferLit {
                        role: role.clone(),
                        property: base.kb.properties[pi].id.clone(),
                        positive: !pos, // negated hypothesis in CNF clause
                    });
                }
            }
            for concl in &spec.then_result {
                let (pi, pos) = parse_signed_prop(base, concl)?;
                let mut lits = premise_lits.clone();
                lits.push(TransferLit {
                    role: "result".to_string(),
                    property: base.kb.properties[pi].id.clone(),
                    positive: pos,
                });
                clauses.push(TransferClause {
                    literals: lits,
                    conditions: spec.conditions.clone(),
                    lean: None,
                });
            }
        }

        // Infer arity if operator is new
        let inferred_arity = spec.arity.unwrap_or_else(|| {
            let mut max_arg = 1usize;
            for cl in &clauses {
                for l in &cl.literals {
                    if let Some(r) = parse_transfer_role(&l.role) {
                        max_arg = max_arg.max(r as usize);
                    }
                }
            }
            for (role, _) in &spec.conditions {
                if let Some(r) = parse_transfer_role(role) {
                    max_arg = max_arg.max(r as usize);
                }
            }
            max_arg
        });

        if !kb.operators.iter().any(|o| o.id == op_id) {
            kb.operators.push(OperatorDef {
                id: op_id.clone(),
                name: format!("{op_id} (hypothetical)"),
                arity: inferred_arity,
                lean: None,
                lean_modules: Vec::new(),
                notation: None,
                phrase: None,
                stub: false,
            });
        }

        kb.transfers.push(TransferDef {
            id: spec.id.clone(),
            name: format!("{} (hypothetical)", spec.id),
            operator: op_id,
            axioms: spec.axioms.clone(),
            rule: None,
            rule_property: None,
            conditions: spec.conditions.clone(),
            clauses,
            lean: None,
            lean_proof: None,
            lean_expr: None,
            exchange: None,
            forward_lean_expr: None,
            lean_modules: Vec::new(),
            hypothetical: true,
        });
    }
    Ok(KbIndex::build(kb))
}

/// Propagate all active single-space implications and condition derivations on `(pos, neg, conds)`.
/// Event-driven bitset implication propagation on a single space (forward + contrapositive + conditions).
/// Uses `kb.imp_by_falsified_lit` so only clauses touched by set bits are inspected (~20× faster than full scans).
/// Returns `false` if a contradiction (`pos & neg != 0`) is derived.
///
/// The closure is a function of the knowledge base, the bits and the axioms alone, and the
/// searches ask for the same closures over and over (about nine calls in ten of a query repeat
/// an earlier one), so the results are remembered on the index (`KbIndex::closure_memo`),
/// together with the bits a failed propagation leaves behind.
pub fn propagate_single_space_bits(
    kb: &KbIndex,
    pos: &mut [u64],
    neg: &mut [u64],
    conds: &mut u64,
    axioms: &HashSet<String>,
) -> bool {
    if has_contradiction(pos, neg) {
        return false;
    }
    let np = pos.len();
    let (axiom_key, active_mask) = if kb.imp_axiom_names.len() <= 64 {
        let mut m = 0u64;
        if !axioms.is_empty() {
            for (bit, name) in kb.imp_axiom_names.iter().enumerate() {
                if axioms.contains(name) {
                    m |= 1u64 << bit;
                }
            }
        }
        (m, Some(m))
    } else {
        (kb.closure_memo.axiom_slot(axioms), None)
    };
    let key_len = 3 + np + neg.len();
    if key_len <= 32 {
        let mut stack_key = [0u64; 32];
        stack_key[0] = axiom_key;
        stack_key[1] = np as u64;
        stack_key[2] = *conds;
        stack_key[3..3 + np].copy_from_slice(pos);
        stack_key[3 + np..key_len].copy_from_slice(neg);
        let key = &stack_key[..key_len];
        if let Some(ok) = kb.closure_memo.get(key, pos, neg, conds) {
            return ok;
        }
        let ok = propagate_single_space_bits_uncached(kb, pos, neg, conds, axioms, active_mask);
        kb.closure_memo.insert(key, ok, pos, neg, *conds);
        return ok;
    }
    let mut key: Vec<u64> = Vec::with_capacity(key_len);
    key.push(axiom_key);
    key.push(np as u64);
    key.push(*conds);
    key.extend_from_slice(pos);
    key.extend_from_slice(neg);
    if let Some(ok) = kb.closure_memo.get(&key, pos, neg, conds) {
        return ok;
    }
    let ok = propagate_single_space_bits_uncached(kb, pos, neg, conds, axioms, active_mask);
    kb.closure_memo.insert(&key, ok, pos, neg, *conds);
    ok
}

fn propagate_single_space_bits_uncached(
    kb: &KbIndex,
    pos: &mut [u64],
    neg: &mut [u64],
    conds: &mut u64,
    axioms: &HashSet<String>,
    active_mask: Option<u64>,
) -> bool {
    if has_contradiction(pos, neg) {
        return false;
    }
    let num_props = kb.kb.properties.len();
    let mut work_lits: Vec<usize> = Vec::with_capacity(64);
    let mut work_conds: Vec<usize> = Vec::new();

    // Seed work queue with all initially set property bits (using trailing_zeros for O(popcount)).
    for (w, &bits) in pos.iter().enumerate() {
        let mut x = bits;
        while x != 0 {
            let b = x.trailing_zeros() as usize;
            let pi = w * 64 + b;
            if pi < num_props {
                work_lits.push(pi * 2 + 1);
            }
            x &= x - 1;
        }
    }
    for (w, &bits) in neg.iter().enumerate() {
        let mut x = bits;
        while x != 0 {
            let b = x.trailing_zeros() as usize;
            let pi = w * 64 + b;
            if pi < num_props {
                work_lits.push(pi * 2);
            }
            x &= x - 1;
        }
    }
    // Seed initial conditions
    {
        let mut c = *conds;
        while c != 0 {
            let ci = c.trailing_zeros() as usize;
            work_conds.push(ci);
            c &= c - 1;
        }
    }

    let check_imp = |cidx: usize,
                     pos: &mut [u64],
                     neg: &mut [u64],
                     conds: &u64,
                     work_lits: &mut Vec<usize>|
     -> bool {
        let ci_imp = &kb.compiled_implications[cidx];
        if !ci_imp.axioms.is_empty() {
            let active = match active_mask {
                Some(m) => (m & ci_imp.axiom_mask) == ci_imp.axiom_mask,
                None => ci_imp.axioms.iter().all(|a| axioms.contains(a)),
            };
            if !active {
                return true;
            }
        }
        if !ci_imp.has_conditions {
            let mut false_count = 0usize;
            let mut unknown_lit: Option<(usize, bool)> = None;
            for &(pi, ppos) in &ci_imp.hyps {
                let holds = if ppos { has_bit(pos, pi) } else { has_bit(neg, pi) };
                let falsified = if ppos { has_bit(neg, pi) } else { has_bit(pos, pi) };
                if falsified {
                    return true;
                } else if holds {
                    false_count += 1;
                } else if unknown_lit.is_some() {
                    return true;
                } else {
                    unknown_lit = Some((pi, !ppos));
                }
            }
            let total = ci_imp.hyps.len() + usize::from(ci_imp.concl.is_some());
            if let Some((cpi, cpos)) = ci_imp.concl {
                let holds = if cpos { has_bit(pos, cpi) } else { has_bit(neg, cpi) };
                let falsified = if cpos { has_bit(neg, cpi) } else { has_bit(pos, cpi) };
                if holds {
                    return true;
                } else if falsified {
                    false_count += 1;
                } else if unknown_lit.is_some() {
                    return true;
                } else {
                    unknown_lit = Some((cpi, cpos));
                }
            }
            if false_count == total {
                return false;
            }
            if false_count + 1 == total {
                if let Some((upi, upos)) = unknown_lit {
                    let opp = if upos { has_bit(neg, upi) } else { has_bit(pos, upi) };
                    if opp {
                        return false;
                    }
                    let added = if upos {
                        set_bit(pos, upi)
                    } else {
                        set_bit(neg, upi)
                    };
                    if added {
                        work_lits.push(upi * 2 + usize::from(upos));
                    }
                }
            }
            true
        } else {
            let mut false_count = 0usize;
            let mut unknown_lit: Option<(usize, bool)> = None;
            let total = ci_imp.clause.len();
            for &(off, lpos) in &ci_imp.clause {
                if off >= num_props {
                    let ci = off - num_props;
                    if ci < 64 && (*conds & (1u64 << ci)) != 0 {
                        false_count += 1;
                    } else {
                        return true;
                    }
                } else {
                    let holds = if lpos { has_bit(pos, off) } else { has_bit(neg, off) };
                    let falsified = if lpos { has_bit(neg, off) } else { has_bit(pos, off) };
                    if holds {
                        return true;
                    } else if falsified {
                        false_count += 1;
                    } else if unknown_lit.is_some() {
                        return true;
                    } else {
                        unknown_lit = Some((off, lpos));
                    }
                }
            }
            if false_count == total {
                return false;
            }
            if false_count + 1 == total {
                if let Some((upi, upos)) = unknown_lit {
                    let opp = if upos { has_bit(neg, upi) } else { has_bit(pos, upi) };
                    if opp {
                        return false;
                    }
                    let added = if upos {
                        set_bit(pos, upi)
                    } else {
                        set_bit(neg, upi)
                    };
                    if added {
                        work_lits.push(upi * 2 + usize::from(upos));
                    }
                }
            }
            true
        }
    };

    for &cidx in &kb.unit_implications {
        if !check_imp(cidx, pos, neg, conds, &mut work_lits) {
            return false;
        }
    }

    thread_local! {
        static PROP_FALSE_COUNTS: std::cell::RefCell<(Vec<u16>, Vec<usize>)> =
            const { std::cell::RefCell::new((Vec::new(), Vec::new())) };
    }

    PROP_FALSE_COUNTS.with(|cell| {
        struct Reset<'a> {
            counts: &'a mut Vec<u16>,
            dirty: &'a mut Vec<usize>,
        }
        impl Drop for Reset<'_> {
            fn drop(&mut self) {
                for &idx in self.dirty.iter() {
                    self.counts[idx] = 0;
                }
                self.dirty.clear();
            }
        }
        let mut scratch = cell.borrow_mut();
        let (counts, dirty) = &mut *scratch;
        let num_imps = kb.compiled_implications.len();
        if counts.len() < num_imps {
            counts.resize(num_imps, 0);
        }
        let guard = Reset { counts, dirty };
        let lens = &kb.compiled_imp_distinct_len;

        let mut head_l = 0usize;
        let mut head_c = 0usize;
        while head_l < work_lits.len() || head_c < work_conds.len() {
            while head_l < work_lits.len() {
                let lit = work_lits[head_l];
                head_l += 1;
                // Implied conditions
                for &ci in &kb.cond_by_lit[lit] {
                    if ci < 64 && (*conds & (1u64 << ci)) == 0 {
                        *conds |= 1u64 << ci;
                        work_conds.push(ci);
                    }
                }
                for &forced in &kb.binary_zfc_edges[lit] {
                    let fpi = forced >> 1;
                    if (forced & 1) != 0 {
                        if has_bit(neg, fpi) {
                            return false;
                        }
                        if set_bit(pos, fpi) {
                            work_lits.push(forced);
                        }
                    } else {
                        if has_bit(pos, fpi) {
                            return false;
                        }
                        if set_bit(neg, fpi) {
                            work_lits.push(forced);
                        }
                    }
                }
                for &cidx in &kb.non_binary_imp_by_falsified_lit[lit] {
                    let fc = guard.counts[cidx];
                    if fc == 0 {
                        guard.dirty.push(cidx);
                    }
                    let nfc = fc + 1;
                    guard.counts[cidx] = nfc;
                    if nfc + 1 >= lens[cidx]
                        && !check_imp(cidx, pos, neg, conds, &mut work_lits)
                    {
                        return false;
                    }
                }
            }
            while head_c < work_conds.len() {
                let ci = work_conds[head_c];
                head_c += 1;
                if let Some(imps) = kb.imp_by_cond.get(ci) {
                    for &cidx in imps {
                        let fc = guard.counts[cidx];
                        if fc == 0 {
                            guard.dirty.push(cidx);
                        }
                        let nfc = fc + 1;
                        guard.counts[cidx] = nfc;
                        if nfc + 1 >= lens[cidx]
                            && !check_imp(cidx, pos, neg, conds, &mut work_lits)
                        {
                            return false;
                        }
                    }
                }
            }
        }
        !has_contradiction(pos, neg)
    })
}

/// Incrementally propagate starting from already-seeded `work_lits` (plus any newly implied
/// conditions), without re-seeding already-closed ZFC bits.
fn propagate_single_space_delta(
    kb: &KbIndex,
    pos: &mut [u64],
    neg: &mut [u64],
    conds: &mut u64,
    axioms: &HashSet<String>,
    mut work_lits: Vec<usize>,
) -> bool {
    let num_props = kb.kb.properties.len();
    let active_mask = if kb.imp_axiom_names.len() <= 64 {
        let mut m = 0u64;
        if !axioms.is_empty() {
            for (bit, name) in kb.imp_axiom_names.iter().enumerate() {
                if axioms.contains(name) {
                    m |= 1u64 << bit;
                }
            }
        }
        Some(m)
    } else {
        None
    };
    let mut work_conds: Vec<usize> = Vec::new();
    let check_imp = |cidx: usize,
                     pos: &mut [u64],
                     neg: &mut [u64],
                     conds: &u64,
                     work_lits: &mut Vec<usize>|
     -> bool {
        let ci_imp = &kb.compiled_implications[cidx];
        if !ci_imp.axioms.is_empty() {
            let active = match active_mask {
                Some(m) => (m & ci_imp.axiom_mask) == ci_imp.axiom_mask,
                None => ci_imp.axioms.iter().all(|a| axioms.contains(a)),
            };
            if !active {
                return true;
            }
        }
        if !ci_imp.has_conditions {
            let mut false_count = 0usize;
            let mut unknown_lit: Option<(usize, bool)> = None;
            for &(pi, ppos) in &ci_imp.hyps {
                let holds = if ppos { has_bit(pos, pi) } else { has_bit(neg, pi) };
                let falsified = if ppos { has_bit(neg, pi) } else { has_bit(pos, pi) };
                if falsified {
                    return true;
                } else if holds {
                    false_count += 1;
                } else if unknown_lit.is_some() {
                    return true;
                } else {
                    unknown_lit = Some((pi, !ppos));
                }
            }
            let total = ci_imp.hyps.len() + usize::from(ci_imp.concl.is_some());
            if let Some((cpi, cpos)) = ci_imp.concl {
                let holds = if cpos { has_bit(pos, cpi) } else { has_bit(neg, cpi) };
                let falsified = if cpos { has_bit(neg, cpi) } else { has_bit(pos, cpi) };
                if holds {
                    return true;
                } else if falsified {
                    false_count += 1;
                } else if unknown_lit.is_some() {
                    return true;
                } else {
                    unknown_lit = Some((cpi, cpos));
                }
            }
            if false_count == total {
                return false;
            }
            if false_count + 1 == total {
                if let Some((upi, upos)) = unknown_lit {
                    let opp = if upos { has_bit(neg, upi) } else { has_bit(pos, upi) };
                    if opp {
                        return false;
                    }
                    let added = if upos { set_bit(pos, upi) } else { set_bit(neg, upi) };
                    if added {
                        work_lits.push(upi * 2 + usize::from(upos));
                    }
                }
            }
            true
        } else {
            let mut false_count = 0usize;
            let mut unknown_lit: Option<(usize, bool)> = None;
            let total = ci_imp.clause.len();
            for &(off, lpos) in &ci_imp.clause {
                if off >= num_props {
                    let ci = off - num_props;
                    if ci < 64 && (*conds & (1u64 << ci)) != 0 {
                        false_count += 1;
                    } else {
                        return true;
                    }
                } else {
                    let holds = if lpos { has_bit(pos, off) } else { has_bit(neg, off) };
                    let falsified = if lpos { has_bit(neg, off) } else { has_bit(pos, off) };
                    if holds {
                        return true;
                    } else if falsified {
                        false_count += 1;
                    } else if unknown_lit.is_some() {
                        return true;
                    } else {
                        unknown_lit = Some((off, lpos));
                    }
                }
            }
            if false_count == total {
                return false;
            }
            if false_count + 1 == total {
                if let Some((upi, upos)) = unknown_lit {
                    let opp = if upos { has_bit(neg, upi) } else { has_bit(pos, upi) };
                    if opp {
                        return false;
                    }
                    let added = if upos { set_bit(pos, upi) } else { set_bit(neg, upi) };
                    if added {
                        work_lits.push(upi * 2 + usize::from(upos));
                    }
                }
            }
            true
        }
    };

    for &cidx in &kb.compiled_axiom_implications {
        if !check_imp(cidx, pos, neg, conds, &mut work_lits) {
            return false;
        }
    }
    if work_lits.is_empty() {
        return !has_contradiction(pos, neg);
    }

    let mut head_l = 0usize;
    let mut head_c = 0usize;
    while head_l < work_lits.len() || head_c < work_conds.len() {
        while head_l < work_lits.len() {
            let lit = work_lits[head_l];
            head_l += 1;
            for &ci in &kb.cond_by_lit[lit] {
                if ci < 64 && (*conds & (1u64 << ci)) == 0 {
                    *conds |= 1u64 << ci;
                    work_conds.push(ci);
                }
            }
            for &forced in &kb.binary_zfc_edges[lit] {
                let fpi = forced >> 1;
                if (forced & 1) != 0 {
                    if has_bit(neg, fpi) {
                        return false;
                    }
                    if set_bit(pos, fpi) {
                        work_lits.push(forced);
                    }
                } else {
                    if has_bit(pos, fpi) {
                        return false;
                    }
                    if set_bit(neg, fpi) {
                        work_lits.push(forced);
                    }
                }
            }
            for &cidx in &kb.non_binary_imp_by_falsified_lit[lit] {
                if !check_imp(cidx, pos, neg, conds, &mut work_lits) {
                    return false;
                }
            }
        }
        while head_c < work_conds.len() {
            let ci = work_conds[head_c];
            head_c += 1;
            if let Some(imps) = kb.imp_by_cond.get(ci) {
                for &cidx in imps {
                    if !check_imp(cidx, pos, neg, conds, &mut work_lits) {
                        return false;
                    }
                }
            }
        }
    }
    !has_contradiction(pos, neg)
}

/// Get a named space's `(pos_bits, neg_bits, cond_bits)` under `axioms` (overlaying any active
/// `independent_cases` and propagating axiom-gated implications when needed).
/// True iff a compiled clause can unit-propagate or trigger a contradiction on `(pos, neg, conds)`:
/// no literal is already satisfied, and at most one literal is still unknown.
#[inline]
fn clause_can_fire_on(
    clause: &[(usize, bool)],
    num_props: usize,
    pos: &[u64],
    neg: &[u64],
    conds: u64,
) -> bool {
    let mut unknown = 0usize;
    for &(off, want_pos) in clause {
        let is_true = if off < num_props {
            if want_pos { has_bit(pos, off) } else { has_bit(neg, off) }
        } else {
            let ci = off - num_props;
            let has_c = ci < 64 && (conds & (1u64 << ci)) != 0;
            want_pos && has_c
        };
        if is_true {
            return false;
        }
        let is_false = if off < num_props {
            if want_pos { has_bit(neg, off) } else { has_bit(pos, off) }
        } else {
            let ci = off - num_props;
            let has_c = ci < 64 && (conds & (1u64 << ci)) != 0;
            !want_pos && has_c
        };
        if !is_false {
            unknown += 1;
            if unknown > 1 {
                return false;
            }
        }
    }
    true
}

pub fn space_bits_under_axioms(
    kb: &KbIndex,
    si: usize,
    axioms: &HashSet<String>,
) -> (Vec<u64>, Vec<u64>, u64) {
    let mut pos = kb.space_pos_bits[si].clone();
    let mut neg = kb.space_neg_bits[si].clone();
    let mut conds = kb.space_cond_bits[si];
    if !axioms.is_empty() {
        let mut work_lits: Vec<usize> = Vec::new();
        for ic in &kb.kb.spaces[si].independent_cases {
            if !ic.axioms.is_empty() && ic.axioms.iter().all(|a| axioms.contains(a)) {
                if let Some(&pi) = kb.prop_idx.get(&ic.property) {
                    let added = if ic.value {
                        set_bit(&mut pos, pi)
                    } else {
                        set_bit(&mut neg, pi)
                    };
                    if added {
                        work_lits.push(pi * 2 + usize::from(ic.value));
                    }
                }
            }
        }
        let num_props = kb.kb.properties.len();
        let can_fire_ax_imp = work_lits.is_empty()
            && kb.compiled_axiom_implications.iter().any(|&cidx| {
                let imp = &kb.compiled_implications[cidx];
                imp.axioms.iter().all(|a| axioms.contains(a))
                    && clause_can_fire_on(&imp.clause, num_props, &pos, &neg, conds)
            });
        if !work_lits.is_empty() || can_fire_ax_imp {
            let _ = propagate_single_space_delta(kb, &mut pos, &mut neg, &mut conds, axioms, work_lits);
        }
    }
    (pos, neg, conds)
}

/// Output of fast bitset operator evaluation (keeping verified vs hypothetical strictly separated).
#[derive(Debug, Clone)]
pub struct OpEvalBits {
    pub pos: Vec<u64>,
    pub neg: Vec<u64>,
    pub conds: u64,
    pub verified_pos: Vec<u64>,
    pub verified_neg: Vec<u64>,
    pub consistent: bool,
    pub uses_hypothetical: bool,
    pub hyp_laws_used: Vec<String>,
}

fn propagate_operator_clauses(
    kb: &KbIndex,
    clauses: &[CompiledTransferClause],
    arg_bits: &[(&[u64], &[u64], u64)],
    res_pos: &mut [u64],
    res_neg: &mut [u64],
    res_conds: &mut u64,
    axioms: &HashSet<String>,
    allow_hypothetical: bool,
    hyp_laws_used: &mut Vec<String>,
) -> bool {
    let mut first_iter = true;
    loop {
        let mut changed = false;
        for cl in clauses {
            if cl.hypothetical && !allow_hypothetical {
                continue;
            }
            if !cl.axioms.is_empty() && !cl.axioms.iter().all(|a| axioms.contains(a)) {
                continue;
            }
            // Check all side conditions
            let mut conds_ok = true;
            for &(role, ci) in &cl.conditions {
                if ci >= 64 {
                    conds_ok = false;
                    break;
                }
                let cmask = if role == 0 {
                    *res_conds
                } else if let Some(&(_, _, ac)) = arg_bits.get((role - 1) as usize) {
                    ac
                } else {
                    0
                };
                if (cmask & (1u64 << ci)) == 0 {
                    conds_ok = false;
                    break;
                }
            }
            if !conds_ok {
                continue;
            }

            // Unit propagation across clause literals (only deriving literals on `role == 0`, the result)
            let mut false_count = 0usize;
            let mut unknown_res: Option<(usize, bool)> = None;
            let mut unknown_count = 0usize;
            let mut satisfied = false;

            for &(role, pi, lpos) in &cl.literals {
                let (pbits, nbits): (&[u64], &[u64]) = if role == 0 {
                    (res_pos, res_neg)
                } else if let Some(&(ap, an, _)) = arg_bits.get((role - 1) as usize) {
                    (ap, an)
                } else {
                    unknown_count += 1;
                    continue;
                };
                let holds = if lpos { has_bit(pbits, pi) } else { has_bit(nbits, pi) };
                let falsified = if lpos { has_bit(nbits, pi) } else { has_bit(pbits, pi) };
                if holds {
                    satisfied = true;
                    break;
                } else if falsified {
                    false_count += 1;
                } else {
                    unknown_count += 1;
                    if role == 0 {
                        unknown_res = Some((pi, lpos));
                    }
                }
            }
            if satisfied {
                continue;
            }
            if false_count == cl.literals.len() {
                return false;
            }
            if unknown_count == 1 {
                if let Some((rpi, rpos)) = unknown_res {
                    let added = if rpos {
                        set_bit(res_pos, rpi)
                    } else {
                        set_bit(res_neg, rpi)
                    };
                    if added {
                        changed = true;
                        if cl.hypothetical && !hyp_laws_used.contains(&cl.transfer_id) {
                            hyp_laws_used.push(cl.transfer_id.clone());
                        }
                    }
                }
            }
        }
        if !changed {
            if first_iter && *res_conds != 0 {
                if !propagate_single_space_bits(kb, res_pos, res_neg, res_conds, axioms) {
                    return false;
                }
            }
            break;
        }
        first_iter = false;
        if !propagate_single_space_bits(kb, res_pos, res_neg, res_conds, axioms) {
            return false;
        }
    }
    !has_contradiction(res_pos, res_neg)
}

#[cfg(not(target_arch = "wasm32"))]
std::thread_local! {
    static IN_PARALLEL_SWEEP: std::cell::Cell<bool> = const { std::cell::Cell::new(false) };
}

/// Run `f` marked as inside a parallel axiom sweep so nested depth-2 construction search does
/// not spawn an extra layer of competing OS threads.
#[cfg(not(target_arch = "wasm32"))]
pub fn with_parallel_sweep_guard<R>(f: impl FnOnce() -> R) -> R {
    IN_PARALLEL_SWEEP.with(|flag| {
        let prev = flag.replace(true);
        let res = f();
        flag.set(prev);
        res
    })
}

/// Fast (~15–30 µs) bitset forward evaluator for `op_id(arg_bits...)`.
/// Runs verified clauses first to fixed point (`verified_pos`, `verified_neg`), then any
/// hypothetical clauses on top so verified vs hypothetical coverage stay strictly separated.
pub fn eval_operator_bits(
    kb: &KbIndex,
    op_id: &str,
    arg_bits: &[(&[u64], &[u64], u64)],
    axioms: &HashSet<String>,
) -> OpEvalBits {
    let mut pos = vec![0u64; kb.prop_words];
    let mut neg = vec![0u64; kb.prop_words];
    let mut conds = 0u64;

    // Built-in `nonempty` condition transfers for `product` and `sum` (matches `env.rs`)
    if let Some(&ne_ci) = kb.cond_idx.get("nonempty") {
        if ne_ci < 64 {
            let bit = 1u64 << ne_ci;
            if op_id == "product" && arg_bits.len() == 2 {
                if (arg_bits[0].2 & bit) != 0 && (arg_bits[1].2 & bit) != 0 {
                    conds |= bit;
                }
            } else if op_id == "sum" && arg_bits.len() == 2 {
                if (arg_bits[0].2 & bit) != 0 || (arg_bits[1].2 & bit) != 0 {
                    conds |= bit;
                }
            }
        }
    }

    let clauses = kb
        .transfers_by_op
        .get(op_id)
        .map(Vec::as_slice)
        .unwrap_or(&[]);

    // Phase 1: verified transfer laws ONLY!
    let mut dummy_hyp = Vec::new();
    let ver_ok = propagate_operator_clauses(
        kb,
        clauses,
        arg_bits,
        &mut pos,
        &mut neg,
        &mut conds,
        axioms,
        false,
        &mut dummy_hyp,
    );

    // Phase 2: temporary hypothetical transfer laws (if any exist for this operator)
    let has_hyp = clauses.iter().any(|c| c.hypothetical);
    let mut hyp_laws_used = Vec::new();
    let (verified_pos, verified_neg, consistent) = if ver_ok && has_hyp {
        let vp = pos.clone();
        let vn = neg.clone();
        let ok = propagate_operator_clauses(
            kb,
            clauses,
            arg_bits,
            &mut pos,
            &mut neg,
            &mut conds,
            axioms,
            true,
            &mut hyp_laws_used,
        );
        (vp, vn, ok)
    } else {
        (pos.clone(), neg.clone(), ver_ok)
    };

    let uses_hypothetical = !hyp_laws_used.is_empty();
    OpEvalBits {
        pos,
        neg,
        conds,
        verified_pos,
        verified_neg,
        consistent,
        uses_hypothetical,
        hyp_laws_used,
    }
}

/// Allocation-free check whether `op_id(arg_bits...)` is consistent and entails `(req_pos, req_neg)`,
/// reusing caller-provided scratch buffers `pos` and `neg`.
fn eval_operator_bits_entails(
    kb: &KbIndex,
    op_id: &str,
    arg_bits: &[(&[u64], &[u64], u64)],
    axioms: &HashSet<String>,
    req_pos: &[u64],
    req_neg: &[u64],
    pos: &mut [u64],
    neg: &mut [u64],
) -> bool {
    pos.fill(0);
    neg.fill(0);
    let mut conds = 0u64;
    if let Some(&ne_ci) = kb.cond_idx.get("nonempty") {
        if ne_ci < 64 {
            let bit = 1u64 << ne_ci;
            if op_id == "product" && arg_bits.len() == 2 {
                if (arg_bits[0].2 & bit) != 0 && (arg_bits[1].2 & bit) != 0 {
                    conds |= bit;
                }
            } else if op_id == "sum" && arg_bits.len() == 2 {
                if (arg_bits[0].2 & bit) != 0 || (arg_bits[1].2 & bit) != 0 {
                    conds |= bit;
                }
            }
        }
    }
    let clauses = kb
        .transfers_by_op
        .get(op_id)
        .map(Vec::as_slice)
        .unwrap_or(&[]);
    let mut dummy_hyp = Vec::new();
    let ver_ok = propagate_operator_clauses(
        kb,
        clauses,
        arg_bits,
        pos,
        neg,
        &mut conds,
        axioms,
        false,
        &mut dummy_hyp,
    );
    if !ver_ok {
        return false;
    }
    let has_hyp = clauses.iter().any(|c| c.hypothetical);
    if has_hyp {
        let ok = propagate_operator_clauses(
            kb,
            clauses,
            arg_bits,
            pos,
            neg,
            &mut conds,
            axioms,
            true,
            &mut dummy_hyp,
        );
        if !ok {
            return false;
        }
    }
    bits_entail(pos, neg, req_pos, req_neg)
}

/// Recursively evaluate an arbitrary structured `Recipe` using fast bitset propagation.
pub fn eval_recipe_bits(
    kb: &KbIndex,
    recipe: &Recipe,
    axioms: &HashSet<String>,
) -> Result<OpEvalBits, String> {
    match recipe {
        Recipe::Named(raw) => {
            let sid = kb
                .resolve_space(raw)
                .ok_or_else(|| format!("unknown space `{raw}`"))?;
            let &si = kb
                .space_idx
                .get(&sid)
                .ok_or_else(|| format!("unknown space `{raw}`"))?;
            let sp = &kb.kb.spaces[si];
            if !sp.requires.iter().all(|r| axioms.contains(r)) {
                return Err(format!(
                    "space `{sid}` requires axioms {:?} which are not active",
                    sp.requires
                ));
            }
            let (pos, neg, conds) = space_bits_under_axioms(kb, si, axioms);
            let consistent = !has_contradiction(&pos, &neg);
            Ok(OpEvalBits {
                verified_pos: pos.clone(),
                verified_neg: neg.clone(),
                pos,
                neg,
                conds,
                consistent,
                uses_hypothetical: false,
                hyp_laws_used: Vec::new(),
            })
        }
        Recipe::Op { op, args } => {
            let op_id = kb
                .resolve_operator(op)
                .ok_or_else(|| format!("unknown operator `{op}`"))?;
            let op_def = &kb.kb.operators[kb.op_idx[&op_id]];
            if args.len() != op_def.arity {
                return Err(format!(
                    "operator `{op_id}` has arity {}, got {} arguments",
                    op_def.arity,
                    args.len()
                ));
            }
            let mut arg_evals = Vec::with_capacity(args.len());
            for a in args {
                arg_evals.push(eval_recipe_bits(kb, a, axioms)?);
            }
            let arg_refs: Vec<(&[u64], &[u64], u64)> = arg_evals
                .iter()
                .map(|e| (e.pos.as_slice(), e.neg.as_slice(), e.conds))
                .collect();
            let mut out = eval_operator_bits(kb, &op_id, &arg_refs, axioms);
            // Also propagate hypothetical flags from sub-arguments
            for ae in &arg_evals {
                if ae.uses_hypothetical {
                    out.uses_hypothetical = true;
                    for h in &ae.hyp_laws_used {
                        if !out.hyp_laws_used.contains(h) {
                            out.hyp_laws_used.push(h.clone());
                        }
                    }
                }
            }
            // If any argument used hypotheticals, recompute verified_pos/verified_neg from verified arg bits
            if arg_evals.iter().any(|ae| ae.uses_hypothetical) {
                let ver_refs: Vec<(&[u64], &[u64], u64)> = arg_evals
                    .iter()
                    .map(|e| (e.verified_pos.as_slice(), e.verified_neg.as_slice(), e.conds))
                    .collect();
                let ver_only = eval_operator_bits(kb, &op_id, &ver_refs, axioms);
                out.verified_pos = ver_only.verified_pos;
                out.verified_neg = ver_only.verified_neg;
            }
            Ok(out)
        }
    }
}

/// Evaluate a recipe and format its signed profile (optionally projected onto `properties`).
pub fn eval_recipe_profile(
    kb: &KbIndex,
    recipe: &Recipe,
    axioms: &HashSet<String>,
    properties: Option<&[usize]>,
) -> Result<EvaluatedProfile, String> {
    let ev = eval_recipe_bits(kb, recipe, axioms)?;
    let prop_indices: Vec<usize> = match properties {
        Some(ps) => ps.to_vec(),
        None => (0..kb.kb.properties.len()).collect(),
    };
    let mut true_props = Vec::new();
    let mut false_props = Vec::new();
    let mut unknown_props = Vec::new();
    let mut hyp_only_true = Vec::new();
    let mut hyp_only_false = Vec::new();

    for &pi in &prop_indices {
        let name = kb.kb.properties[pi].id.clone();
        if has_bit(&ev.pos, pi) {
            true_props.push(name.clone());
            if !has_bit(&ev.verified_pos, pi) {
                hyp_only_true.push(name);
            }
        } else if has_bit(&ev.neg, pi) {
            false_props.push(name.clone());
            if !has_bit(&ev.verified_neg, pi) {
                hyp_only_false.push(name);
            }
        } else {
            unknown_props.push(name);
        }
    }

    let (pos_mask_hex, neg_mask_hex) = if let Some(ps) = properties {
        (
            Some(project_bits_hex(&ev.pos, ps)),
            Some(project_bits_hex(&ev.neg, ps)),
        )
    } else {
        (None, None)
    };

    Ok(EvaluatedProfile {
        recipe: recipe.display(),
        depth: recipe.depth(),
        true_properties: true_props,
        false_properties: false_props,
        unknown_properties: unknown_props,
        consistent: ev.consistent,
        uses_hypothetical: ev.uses_hypothetical
            && (!hyp_only_true.is_empty() || !hyp_only_false.is_empty()),
        hypothetical_laws_used: ev.hyp_laws_used,
        hypothetical_only_true: hyp_only_true,
        hypothetical_only_false: hyp_only_false,
        pos_mask_hex,
        neg_mask_hex,
    })
}

fn project_bits_hex(bits: &[u64], prop_indices: &[usize]) -> String {
    words_to_hex(&project_bits(bits, prop_indices))
}

fn project_bits(bits: &[u64], prop_indices: &[usize]) -> Vec<u64> {
    let mut out = vec![0; prop_indices.len().div_ceil(64).max(1)];
    for (j, &pi) in prop_indices.iter().enumerate() {
        if has_bit(bits, pi) {
            set_bit(&mut out, j);
        }
    }
    out
}

fn words_to_hex(words: &[u64]) -> String {
    let mut hi = words.len();
    while hi > 1 && words[hi - 1] == 0 {
        hi -= 1;
    }
    let mut s = format!("{:x}", words[hi - 1]);
    for &w in words[..hi - 1].iter().rev() {
        s.push_str(&format!("{w:016x}"));
    }
    format!("0x{s}")
}

/// Parse the decimal or hexadecimal exclusion masks accepted by the query API.
/// A mask requiring a bit beyond the projection can never match. In particular
/// we must not turn such a mask into a shorter, more general exclusion.
fn parse_profile_mask(s: &str, words: usize) -> Result<Option<Vec<u64>>, String> {
    let t = s.trim();
    let (digits, radix, kind) = if let Some(hex) = t.strip_prefix("0x").or_else(|| t.strip_prefix("0X")) {
        (hex, 16, "hex")
    } else {
        (t, 10, "integer")
    };
    let digits = digits.strip_prefix('+').unwrap_or(digits);
    let invalid = || format!("invalid {kind} mask `{s}`");
    if digits.is_empty() {
        return Err(invalid());
    }
    let mut mask = vec![0u64; words];
    let mut overflow = false;
    for digit in digits.chars() {
        let mut carry = u128::from(digit.to_digit(radix).ok_or_else(invalid)?);
        for word in &mut mask {
            let n = u128::from(*word) * u128::from(radix) + carry;
            *word = n as u64;
            carry = n >> 64;
        }
        overflow |= carry != 0;
    }
    Ok((!overflow).then_some(mask))
}

// ============================================================================
// Desideratum 3: Backward Weakest Sufficient Conditions
// ============================================================================

/// Internal representation of a candidate sufficient condition set on an operator's argument(s).
#[derive(Debug, Clone)]
pub struct ArgConditionCandidate {
    /// Per argument index `0..arity`: `(pos_bits, neg_bits, cond_mask)`
    pub args: Vec<(Vec<u64>, Vec<u64>, u64)>,
    pub uses_hypothetical: bool,
    pub hyp_laws_used: Vec<String>,
}

impl ArgConditionCandidate {
    fn empty(arity: usize, prop_words: usize) -> Self {
        Self {
            args: (0..arity)
                .map(|_| (vec![0u64; prop_words], vec![0u64; prop_words], 0u64))
                .collect(),
            uses_hypothetical: false,
            hyp_laws_used: Vec::new(),
        }
    }

    fn merge(&self, other: &Self) -> Self {
        let mut out = self.clone();
        for (a, b) in out.args.iter_mut().zip(other.args.iter()) {
            for w in 0..a.0.len() {
                a.0[w] |= b.0[w];
                a.1[w] |= b.1[w];
            }
            a.2 |= b.2;
        }
        if other.uses_hypothetical {
            out.uses_hypothetical = true;
            for h in &other.hyp_laws_used {
                if !out.hyp_laws_used.contains(h) {
                    out.hyp_laws_used.push(h.clone());
                }
            }
        }
        out
    }

    /// Propagate single-space implications on every argument; returns `false` if any argument is contradictory.
    fn close_and_check(&mut self, kb: &KbIndex, axioms: &HashSet<String>) -> bool {
        for (pos, neg, conds) in &mut self.args {
            if !propagate_single_space_bits(kb, pos, neg, conds, axioms) {
                return false;
            }
        }
        true
    }

    /// True if `self` is weaker than or equal to `other` (i.e. every requirement of `self` is already
    /// implied by `other`'s closed argument profiles, and `self` does not use hypotheticals when `other` doesn't).
    fn subsumes(&self, other: &Self) -> bool {
        if self.uses_hypothetical && !other.uses_hypothetical {
            return false;
        }
        for ((sp, sn, sc), (op, on, oc)) in self.args.iter().zip(other.args.iter()) {
            if (sc & oc) != *sc {
                return false;
            }
            for w in 0..sp.len() {
                if (sp[w] & op[w]) != sp[w] || (sn[w] & on[w]) != sn[w] {
                    return false;
                }
            }
        }
        true
    }

    fn literal_count(&self) -> u32 {
        self.args
            .iter()
            .map(|(p, n, c)| {
                p.iter().map(|w| w.count_ones()).sum::<u32>()
                    + n.iter().map(|w| w.count_ones()).sum::<u32>()
                    + c.count_ones()
            })
            .sum()
    }
}

/// Compute minimal (incomparable) sufficient condition sets on `op_id`'s argument(s) that establish
/// every `(prop_idx, positive)` in `targets`.
pub fn compute_sufficient_arg_conditions(
    kb: &KbIndex,
    op_id: &str,
    arity: usize,
    targets: &[(usize, bool)],
    axioms: &HashSet<String>,
    max_frontier: usize,
) -> Vec<ArgConditionCandidate> {
    let Some(clauses) = kb.transfers_by_op.get(op_id) else {
        return Vec::new();
    };
    if targets.is_empty() || arity == 0 {
        return vec![ArgConditionCandidate::empty(arity, kb.prop_words)];
    }

    // 1. Index direct ways each result literal `(rpi, rpos)` can be established by a transfer clause.
    //    Also include unconditional facts (empty arg premise).
    let mut direct_for_res: HashMap<(usize, bool), Vec<ArgConditionCandidate>> = HashMap::new();
    for cl in clauses {
        if !cl.axioms.is_empty() && !cl.axioms.iter().all(|a| axioms.contains(a)) {
            continue;
        }
        // Only handle clauses with a single `result` literal (covers all Horn/conditional transfer laws)
        let res_lits: Vec<(usize, bool)> = cl
            .literals
            .iter()
            .filter(|&&(role, _, _)| role == 0)
            .map(|&(_, pi, pos)| (pi, pos))
            .collect();
        if res_lits.len() != 1 {
            continue;
        }
        // Skip clauses requiring a side condition on `result` itself (role == 0) unless derivable
        if cl.conditions.iter().any(|&(r, _)| r == 0) {
            continue;
        }
        let target_lit = res_lits[0];
        let mut cand = ArgConditionCandidate::empty(arity, kb.prop_words);
        let mut ok = true;
        for &(role, pi, lpos) in &cl.literals {
            if role == 0 {
                continue;
            }
            let aidx = (role - 1) as usize;
            if aidx >= arity {
                ok = false;
                break;
            }
            // In CNF clause `~H1 ∨ ... ∨ R`, to force `R` we must FALSIFY `(role, pi, lpos)`,
            // i.e., require `(role, pi, !lpos)` on the argument!
            if !lpos {
                set_bit(&mut cand.args[aidx].0, pi);
            } else {
                set_bit(&mut cand.args[aidx].1, pi);
            }
        }
        if !ok {
            continue;
        }
        for &(role, ci) in &cl.conditions {
            let aidx = (role - 1) as usize;
            if aidx >= arity || ci >= 64 {
                ok = false;
                break;
            }
            cand.args[aidx].2 |= 1u64 << ci;
        }
        if !ok {
            continue;
        }
        if cl.hypothetical {
            cand.uses_hypothetical = true;
            cand.hyp_laws_used.push(cl.transfer_id.clone());
        }
        if cand.close_and_check(kb, axioms) {
            direct_for_res.entry(target_lit).or_default().push(cand);
        }
    }

    // 2. Reuse precomputed ZFC reverse single-space implication index whenever no axiom-gated
    //    implication is active; only augment with axiom-gated implications when needed.
    let has_active_ax_imp = !axioms.is_empty()
        && kb
            .compiled_implications
            .iter()
            .any(|imp| !imp.has_conditions && !imp.axioms.is_empty() && imp.hyps.len() <= 2 && imp.axioms.iter().all(|a| axioms.contains(a)));
    let owned_rev_imps;
    let rev_imps: &HashMap<(usize, bool), Vec<Vec<(usize, bool)>>> = if !has_active_ax_imp {
        &kb.zfc_rev_imps
    } else {
        let mut m = kb.zfc_rev_imps.clone();
        for imp in &kb.compiled_implications {
            if imp.has_conditions
                || imp.axioms.is_empty()
                || imp.hyps.len() > 2
                || !imp.axioms.iter().all(|a| axioms.contains(a))
            {
                continue;
            }
            if let Some((cpi, cpos)) = imp.concl {
                m.entry((cpi, cpos)).or_default().push(imp.hyps.clone());
                if imp.hyps.len() == 1 {
                    let (hpi, hpos) = imp.hyps[0];
                    m.entry((hpi, !hpos))
                        .or_default()
                        .push(vec![(cpi, !cpos)]);
                }
            }
        }
        owned_rev_imps = m;
        &owned_rev_imps
    };

    // Helper: collect all minimal arg condition sets that achieve a single result literal `lit`
    // directly OR through 1–2 single-space implication steps on `result`.
    let ways_for_target = |lit: (usize, bool)| -> Vec<ArgConditionCandidate> {
        let mut ways: Vec<ArgConditionCandidate> = Vec::new();
        // Direct transfers for `lit`
        if let Some(ds) = direct_for_res.get(&lit) {
            ways.extend(ds.iter().cloned());
        }
        // BFS backwards 2 hops through 1-hyp implications on `result`
        let mut seen_res: HashSet<(usize, bool)> = HashSet::new();
        let mut queue: Vec<(usize, bool)> = vec![lit];
        seen_res.insert(lit);
        for _hop in 0..2 {
            let mut next_q = Vec::new();
            for cur in queue {
                if let Some(hyps_list) = rev_imps.get(&cur) {
                    for hyps in hyps_list {
                        if hyps.len() == 1 {
                            let h = hyps[0];
                            if seen_res.insert(h) {
                                if let Some(ds) = direct_for_res.get(&h) {
                                    ways.extend(ds.iter().cloned());
                                }
                                next_q.push(h);
                            }
                        } else if hyps.len() == 2 {
                            // Combine 2-hypothesis implication `h0 & h1 -> cur` if both have direct transfers!
                            if let (Some(d0), Some(d1)) =
                                (direct_for_res.get(&hyps[0]), direct_for_res.get(&hyps[1]))
                            {
                                for a in d0.iter().take(4) {
                                    for b in d1.iter().take(4) {
                                        let mut m = a.merge(b);
                                        if m.close_and_check(kb, axioms) {
                                            ways.push(m);
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            queue = next_q;
        }
        antichain_prune(ways, max_frontier)
    };

    // 3. Sort targets by fewest available ways first (fail-fast & smallest branching!)
    let mut target_ways: Vec<((usize, bool), Vec<ArgConditionCandidate>)> = targets
        .iter()
        .copied()
        .map(|t| (t, ways_for_target(t)))
        .collect();
    if target_ways.iter().any(|(_, w)| w.is_empty()) {
        return Vec::new();
    }
    target_ways.sort_by_key(|(_, w)| w.len());

    // 4. Cross-product with incremental antichain pruning!
    let mut frontier = vec![ArgConditionCandidate::empty(arity, kb.prop_words)];
    for (_, ways) in target_ways {
        let mut next = Vec::new();
        for f in &frontier {
            for w in &ways {
                let mut merged = f.merge(w);
                if merged.close_and_check(kb, axioms) {
                    next.push(merged);
                }
            }
        }
        frontier = antichain_prune(next, max_frontier);
        if frontier.is_empty() {
            return Vec::new();
        }
    }

    // 5. Soundness double-check via forward `eval_operator_bits`!
    let mut req_pos = vec![0u64; kb.prop_words];
    let mut req_neg = vec![0u64; kb.prop_words];
    for &(pi, pos) in targets {
        if pos {
            set_bit(&mut req_pos, pi);
        } else {
            set_bit(&mut req_neg, pi);
        }
    }
    frontier.retain(|cand| {
        let refs: Vec<(&[u64], &[u64], u64)> = cand
            .args
            .iter()
            .map(|(p, n, c)| (p.as_slice(), n.as_slice(), *c))
            .collect();
        let ev = eval_operator_bits(kb, op_id, &refs, axioms);
        ev.consistent && bits_entail(&ev.pos, &ev.neg, &req_pos, &req_neg)
    });

    antichain_prune(frontier, max_frontier)
}

fn antichain_prune(
    mut items: Vec<ArgConditionCandidate>,
    cap: usize,
) -> Vec<ArgConditionCandidate> {
    items.sort_by_key(|c| (c.uses_hypothetical, c.literal_count()));
    let mut kept: Vec<ArgConditionCandidate> = Vec::new();
    for item in items {
        if kept.iter().any(|k| k.subsumes(&item)) {
            continue;
        }
        kept.retain(|k| !item.subsumes(k));
        kept.push(item);
        if kept.len() >= cap {
            break;
        }
    }
    kept
}

/// Extract a minimal (irredundant) set of signed property literals that implies all bits of `(pos, neg)`.
fn minimal_generating_literals(
    kb: &KbIndex,
    pos: &[u64],
    neg: &[u64],
    axioms: &HashSet<String>,
) -> Vec<(usize, bool)> {
    let mut all_lits: Vec<(usize, bool)> = Vec::new();
    for pi in 0..kb.kb.properties.len() {
        if has_bit(pos, pi) {
            all_lits.push((pi, true));
        } else if has_bit(neg, pi) {
            all_lits.push((pi, false));
        }
    }
    // Greedy irredundancy reduction: drop any literal implied by the remaining ones!
    let mut kept = all_lits;
    let mut i = 0;
    while i < kept.len() {
        let mut test_pos = vec![0u64; kb.prop_words];
        let mut test_neg = vec![0u64; kb.prop_words];
        let mut test_conds = 0u64;
        for (j, &(pi, ppos)) in kept.iter().enumerate() {
            if j == i {
                continue;
            }
            if ppos {
                set_bit(&mut test_pos, pi);
            } else {
                set_bit(&mut test_neg, pi);
            }
        }
        let _ = propagate_single_space_bits(kb, &mut test_pos, &mut test_neg, &mut test_conds, axioms);
        let (pi, ppos) = kept[i];
        let implied = if ppos {
            has_bit(&test_pos, pi)
        } else {
            has_bit(&test_neg, pi)
        };
        if implied {
            kept.remove(i);
        } else {
            i += 1;
        }
    }
    kept
}

/// Public Desideratum 3 API: find all minimal incomparable sufficient conditions on `operator`'s
/// argument(s) that establish `targets`, plus matching witness spaces from the KB.
pub fn find_sufficient_conditions(
    kb: &KbIndex,
    operator_raw: &str,
    target_strs: &[String],
    axiom_lits: &[String],
    max_witnesses: usize,
) -> Result<SufficientConditionsReport, String> {
    let axioms = close_axioms(kb, axiom_lits)?;
    let op_id = kb
        .resolve_operator(operator_raw)
        .ok_or_else(|| format!("unknown operator `{operator_raw}`"))?;
    let op_def = &kb.kb.operators[kb.op_idx[&op_id]];
    let arity = op_def.arity;

    let mut targets = Vec::with_capacity(target_strs.len());
    let mut req_pos = vec![0u64; kb.prop_words];
    let mut req_neg = vec![0u64; kb.prop_words];
    for t in target_strs {
        let (pi, pos) = parse_signed_prop(kb, t)?;
        targets.push((pi, pos));
        if pos {
            set_bit(&mut req_pos, pi);
        } else {
            set_bit(&mut req_neg, pi);
        }
    }

    let cands = compute_sufficient_arg_conditions(kb, &op_id, arity, &targets, &axioms, 24);

    // Precompute available named spaces under `axioms`
    let avail: Vec<(usize, Vec<u64>, Vec<u64>, u64)> = kb
        .kb
        .spaces
        .iter()
        .enumerate()
        .filter(|(_, sp)| sp.requires.iter().all(|r| axioms.contains(r)))
        .map(|(si, _)| {
            let (p, n, c) = space_bits_under_axioms(kb, si, &axioms);
            (si, p, n, c)
        })
        .collect();

    let mut minimal_conditions = Vec::new();
    for cand in &cands {
        let mut arg_requirements = HashMap::new();
        let mut arg_conditions = HashMap::new();
        for (aidx, (ap, an, ac)) in cand.args.iter().enumerate() {
            let role = format!("arg{}", aidx + 1);
            let gen_lits = minimal_generating_literals(kb, ap, an, &axioms);
            if !gen_lits.is_empty() {
                arg_requirements.insert(
                    role.clone(),
                    gen_lits
                        .into_iter()
                        .map(|(pi, pos)| format_signed_prop(kb, pi, pos))
                        .collect(),
                );
            }
            let mut cnames = Vec::new();
            for (ci, cdef) in kb.kb.conditions.iter().enumerate() {
                if ci < 64 && (ac & (1u64 << ci)) != 0 {
                    cnames.push(cdef.id.clone());
                }
            }
            if !cnames.is_empty() {
                arg_conditions.insert(role, cnames);
            }
        }

        // Find concrete witness spaces matching this sufficient condition set
        let mut witnesses: Vec<Vec<String>> = Vec::new();
        if arity == 1 {
            let (ap, an, ac) = &cand.args[0];
            for (si, sp, sn, sc) in &avail {
                if (sc & ac) == *ac && bits_entail(sp, sn, ap, an) {
                    witnesses.push(vec![kb.kb.spaces[*si].id.clone()]);
                    if witnesses.len() >= max_witnesses {
                        break;
                    }
                }
            }
        } else if arity == 2 {
            let (ap1, an1, ac1) = &cand.args[0];
            let (ap2, an2, ac2) = &cand.args[1];
            let m1: Vec<&str> = avail
                .iter()
                .filter(|(_, sp, sn, sc)| (sc & ac1) == *ac1 && bits_entail(sp, sn, ap1, an1))
                .take(max_witnesses)
                .map(|(si, _, _, _)| kb.kb.spaces[*si].id.as_str())
                .collect();
            let m2: Vec<&str> = avail
                .iter()
                .filter(|(_, sp, sn, sc)| (sc & ac2) == *ac2 && bits_entail(sp, sn, ap2, an2))
                .take(max_witnesses)
                .map(|(si, _, _, _)| kb.kb.spaces[*si].id.as_str())
                .collect();
            'outer: for &s1 in &m1 {
                for &s2 in &m2 {
                    witnesses.push(vec![s1.to_string(), s2.to_string()]);
                    if witnesses.len() >= max_witnesses {
                        break 'outer;
                    }
                }
            }
        }

        minimal_conditions.push(SufficientConditionSet {
            arg_requirements,
            arg_conditions,
            example_witnesses: witnesses,
            uses_hypothetical: cand.uses_hypothetical,
            hypothetical_laws_used: cand.hyp_laws_used.clone(),
        });
    }

    // Also run fast forward screening for arity 1 across profile-deduplicated spaces so we never
    // miss a witness whose derivation uses multi-clause interactions (only ~20–60 unique profiles)!
    let mut direct_witnesses: Vec<Vec<String>> = Vec::new();
    if arity == 1 && op_can_reach_targets(kb, &op_id, &req_pos, &req_neg, &axioms) {
        let mut op_arg_mask = vec![0u64; kb.prop_words];
        let mut op_cond_mask = 0u64;
        if let Some(cls) = kb.transfers_by_op.get(&op_id) {
            for cl in cls {
                for &(role, pi, _) in &cl.literals {
                    if role == 1 {
                        set_bit(&mut op_arg_mask, pi);
                    }
                }
                for &(role, ci) in &cl.conditions {
                    if role == 1 && ci < 64 {
                        op_cond_mask |= 1u64 << ci;
                    }
                }
            }
        }
        let mut sig_pass: HashMap<(Vec<u64>, Vec<u64>, u64), bool> = HashMap::new();
        for (si, sp, sn, sc) in &avail {
            let sig = (
                (0..kb.prop_words).map(|w| sp[w] & op_arg_mask[w]).collect(),
                (0..kb.prop_words).map(|w| sn[w] & op_arg_mask[w]).collect(),
                sc & op_cond_mask,
            );
            let ok = *sig_pass.entry(sig).or_insert_with(|| {
                let ev = eval_operator_bits(kb, &op_id, &[(sp, sn, *sc)], &axioms);
                ev.consistent && bits_entail(&ev.pos, &ev.neg, &req_pos, &req_neg)
            });
            if ok {
                direct_witnesses.push(vec![kb.kb.spaces[*si].id.clone()]);
                if direct_witnesses.len() >= max_witnesses {
                    break;
                }
            }
        }
    } else if arity == 2 {
        for cond in &minimal_conditions {
            for w in &cond.example_witnesses {
                if !direct_witnesses.contains(w) {
                    direct_witnesses.push(w.clone());
                    if direct_witnesses.len() >= max_witnesses {
                        break;
                    }
                }
            }
            if direct_witnesses.len() >= max_witnesses {
                break;
            }
        }
    }

    let possible = !minimal_conditions.is_empty() || !direct_witnesses.is_empty();
    Ok(SufficientConditionsReport {
        operator: op_id,
        arity,
        targets: targets
            .iter()
            .map(|&(pi, pos)| format_signed_prop(kb, pi, pos))
            .collect(),
        axioms: axiom_lits.to_vec(),
        possible,
        minimal_conditions,
        direct_witnesses,
    })
}

/// Fast argument finder used by `search.rs` for queries like `exists(x, P(op(x)) & Q(op(x)) & ...)`.
/// Screens ALL available KB spaces using `eval_operator_bits` in a few milliseconds!
pub fn find_op_argument_candidates(
    kb: &KbIndex,
    op_id: &str,
    op_req_pos: &[u64],
    op_req_neg: &[u64],
    var_req_pos: &[u64],
    var_req_neg: &[u64],
    axioms: &HashSet<String>,
    limit: usize,
) -> Vec<SpaceExpr> {
    let mut hits: Vec<(usize, bool, u32, usize)> = Vec::new();
    for (si, sp) in kb.kb.spaces.iter().enumerate() {
        if !sp.requires.iter().all(|r| axioms.contains(r)) || sp.lean_type.is_none() {
            continue;
        }
        // The axiom overlay only adds facts. A known contradiction with a
        // requirement on the argument itself cannot be repaired by the overlay.
        // Keep spaces with unknown signs, which an active implication may settle.
        if !bits_compatible(&kb.space_pos_bits[si], &kb.space_neg_bits[si], var_req_pos, var_req_neg) {
            continue;
        }
        let (ap, an, ac) = space_bits_under_axioms(kb, si, axioms);
        if !bits_entail(&ap, &an, var_req_pos, var_req_neg) {
            continue;
        }
        let ev = eval_operator_bits(kb, op_id, &[(&ap, &an, ac)], axioms);
        if ev.consistent && bits_entail(&ev.pos, &ev.neg, op_req_pos, op_req_neg) {
            hits.push((si, sp.needs_shrink, sp.simplicity_rank, sp.id.len()));
        }
    }
    hits.sort_by_key(|&(si, shrink, rank, len)| {
        (shrink, kb.kb.spaces[si].requires.len(), rank, len, &kb.kb.spaces[si].id)
    });
    hits.into_iter()
        .take(limit)
        .map(|(si, _, _, _)| SpaceExpr::Named {
            id: kb.kb.spaces[si].id.clone(),
        })
        .collect()
}

// ============================================================================
// Desideratum 1: Generic Transfer-Driven Backward Construction Search
// ============================================================================

/// Sound monotone over-approximation: returns `true` only if `op_id`'s active transfer clauses
/// closed under single-space implications can possibly derive every bit in `(req_pos, req_neg)`.
fn op_can_reach_targets(
    kb: &KbIndex,
    op_id: &str,
    req_pos: &[u64],
    req_neg: &[u64],
    axioms: &HashSet<String>,
) -> bool {
    let Some(clauses) = kb.transfers_by_op.get(op_id) else {
        return false;
    };
    let needs_ax = !axioms.is_empty()
        && (clauses
            .iter()
            .any(|cl| !cl.axioms.is_empty() && cl.axioms.iter().all(|a| axioms.contains(a)))
            || kb.compiled_implications.iter().any(|imp| {
                !imp.axioms.is_empty() && imp.axioms.iter().all(|a| axioms.contains(a))
            }));
    if !needs_ax {
        if let Some((rpos, rneg)) = kb.op_zfc_reach.get(op_id) {
            return bits_entail(rpos, rneg, req_pos, req_neg);
        }
    }
    let mut rpos = vec![0u64; kb.prop_words];
    let mut rneg = vec![0u64; kb.prop_words];
    for cl in clauses {
        if !cl.axioms.is_empty() && !cl.axioms.iter().all(|a| axioms.contains(a)) {
            continue;
        }
        for &(role, pi, pos) in &cl.literals {
            if role == 0 {
                if pos {
                    set_bit(&mut rpos, pi);
                } else {
                    set_bit(&mut rneg, pi);
                }
            }
        }
    }
    if bits_entail(&rpos, &rneg, req_pos, req_neg) {
        return true;
    }
    // Monotone closure under active single-space implications (ignoring contradictions since this is an upper bound).
    loop {
        let mut changed = false;
        for imp in &kb.compiled_implications {
            if !imp.axioms.is_empty() && !imp.axioms.iter().all(|a| axioms.contains(a)) {
                continue;
            }
            if let Some((cpi, cpos)) = imp.concl {
                let already = if cpos {
                    has_bit(&rpos, cpi)
                } else {
                    has_bit(&rneg, cpi)
                };
                if !already
                    && imp.hyps.iter().all(|&(hpi, hpos)| {
                        if hpos {
                            has_bit(&rpos, hpi)
                        } else {
                            has_bit(&rneg, hpi)
                        }
                    })
                {
                    if cpos {
                        changed |= set_bit(&mut rpos, cpi);
                    } else {
                        changed |= set_bit(&mut rneg, cpi);
                    }
                }
                let neg_concl_reach = if cpos {
                    has_bit(&rneg, cpi)
                } else {
                    has_bit(&rpos, cpi)
                };
                if neg_concl_reach && !imp.hyps.is_empty() {
                    let mut missing_idx: Option<usize> = None;
                    let mut too_many = false;
                    for (i, &(hpi, hpos)) in imp.hyps.iter().enumerate() {
                        let reach = if hpos {
                            has_bit(&rpos, hpi)
                        } else {
                            has_bit(&rneg, hpi)
                        };
                        if !reach {
                            if missing_idx.is_some() {
                                too_many = true;
                                break;
                            }
                            missing_idx = Some(i);
                        }
                    }
                    if !too_many {
                        match missing_idx {
                            Some(mi) => {
                                let (hpi, hpos) = imp.hyps[mi];
                                if hpos {
                                    changed |= set_bit(&mut rneg, hpi);
                                } else {
                                    changed |= set_bit(&mut rpos, hpi);
                                }
                            }
                            None => {
                                for &(hpi, hpos) in &imp.hyps {
                                    if hpos {
                                        changed |= set_bit(&mut rneg, hpi);
                                    } else {
                                        changed |= set_bit(&mut rpos, hpi);
                                    }
                                }
                            }
                        }
                    }
                }
            } else if !imp.hyps.is_empty() {
                let mut missing_idx: Option<usize> = None;
                let mut too_many = false;
                for (i, &(hpi, hpos)) in imp.hyps.iter().enumerate() {
                    let reach = if hpos {
                        has_bit(&rpos, hpi)
                    } else {
                        has_bit(&rneg, hpi)
                    };
                    if !reach {
                        if missing_idx.is_some() {
                            too_many = true;
                            break;
                        }
                        missing_idx = Some(i);
                    }
                }
                if !too_many {
                    match missing_idx {
                        Some(mi) => {
                            let (hpi, hpos) = imp.hyps[mi];
                            if hpos {
                                changed |= set_bit(&mut rneg, hpi);
                            } else {
                                changed |= set_bit(&mut rpos, hpi);
                            }
                        }
                        None => {
                            for &(hpi, hpos) in &imp.hyps {
                                if hpos {
                                    changed |= set_bit(&mut rneg, hpi);
                                } else {
                                    changed |= set_bit(&mut rpos, hpi);
                                }
                            }
                        }
                    }
                }
            }
        }
        if bits_entail(&rpos, &rneg, req_pos, req_neg) {
            return true;
        }
        if !changed {
            return false;
        }
    }
}

/// Generic construction search across EVERY registered non-stub operator (arity 1 and arity 2),
/// guided backwards by transfer theorems so argument spaces do NOT need to resemble the result!
pub fn backward_search_constructions(
    kb: &KbIndex,
    req_pos: &[u64],
    req_neg: &[u64],
    axioms: &HashSet<String>,
    budget: SearchBudget,
    deadline: Deadline,
) -> Result<Vec<SpaceExpr>, String> {
    if budget.max_construction_depth == 0 || has_contradiction(req_pos, req_neg) {
        return Ok(Vec::new());
    }
    let has_any_req = req_pos.iter().any(|&w| w != 0) || req_neg.iter().any(|&w| w != 0);
    if !has_any_req {
        return Ok(Vec::new());
    }

    // Precompute available named spaces ONCE under `axioms` (zero-copy borrow & pre-sorted in ZFC!)
    let avail: Vec<(usize, Cow<'_, [u64]>, Cow<'_, [u64]>, u64)> = if axioms.is_empty() {
        kb.zfc_sorted_spaces
            .iter()
            .map(|&si| {
                (
                    si,
                    Cow::Borrowed(kb.space_pos_bits[si].as_slice()),
                    Cow::Borrowed(kb.space_neg_bits[si].as_slice()),
                    kb.space_cond_bits[si],
                )
            })
            .collect()
    } else {
        let num_props = kb.kb.properties.len();
        let active_ax_imps: Vec<usize> = kb
            .compiled_axiom_implications
            .iter()
            .copied()
            .filter(|&cidx| {
                kb.compiled_implications[cidx]
                    .axioms
                    .iter()
                    .all(|a| axioms.contains(a))
            })
            .collect();
        let mut list: Vec<(usize, Cow<'_, [u64]>, Cow<'_, [u64]>, u64)> = kb
            .kb
            .spaces
            .iter()
            .enumerate()
            .filter(|(_, sp)| sp.requires.iter().all(|r| axioms.contains(r)) && sp.lean_type.is_some())
            .map(|(si, sp)| {
                let pos = kb.space_pos_bits[si].as_slice();
                let neg = kb.space_neg_bits[si].as_slice();
                let conds = kb.space_cond_bits[si];
                let has_ind = sp
                    .independent_cases
                    .iter()
                    .any(|ic| !ic.axioms.is_empty() && ic.axioms.iter().all(|a| axioms.contains(a)));
                let needs_ax = has_ind
                    || active_ax_imps.iter().any(|&cidx| {
                        clause_can_fire_on(
                            &kb.compiled_implications[cidx].clause,
                            num_props,
                            pos,
                            neg,
                            conds,
                        )
                    });
                if needs_ax {
                    let (p, n, c) = space_bits_under_axioms(kb, si, axioms);
                    (si, Cow::Owned(p), Cow::Owned(n), c)
                } else {
                    (si, Cow::Borrowed(pos), Cow::Borrowed(neg), conds)
                }
            })
            .collect();
        list.sort_by_key(|&(si, _, _, _)| {
            let sp = &kb.kb.spaces[si];
            (
                sp.needs_shrink,
                sp.requires.len(),
                sp.simplicity_rank,
                sp.id.len(),
                &sp.id,
            )
        });
        list
    };

    backward_search_with_avail(kb, req_pos, req_neg, axioms, budget, deadline, &avail, false)
}

#[allow(clippy::too_many_arguments)]
fn backward_search_with_avail(
    kb: &KbIndex,
    req_pos: &[u64],
    req_neg: &[u64],
    axioms: &HashSet<String>,
    budget: SearchBudget,
    deadline: Deadline,
    avail: &[(usize, Cow<'_, [u64]>, Cow<'_, [u64]>, u64)],
    is_subsearch: bool,
) -> Result<Vec<SpaceExpr>, String> {
    if budget.max_construction_depth == 0 || has_contradiction(req_pos, req_neg) {
        return Ok(Vec::new());
    }
    let raw_targets: Vec<(usize, bool)> = (0..kb.kb.properties.len())
        .filter_map(|pi| {
            if has_bit(req_pos, pi) {
                Some((pi, true))
            } else if has_bit(req_neg, pi) {
                Some((pi, false))
            } else {
                None
            }
        })
        .collect();
    if raw_targets.is_empty() {
        return Ok(Vec::new());
    }
    // Shrink implication-closed target bitmasks back to a minimal generating set so backward
    // sufficient-condition search operates on e.g. 3–6 targets instead of 60 redundant implied bits!
    let targets = if raw_targets.len() > 6 {
        minimal_generating_literals(kb, req_pos, req_neg, axioms)
    } else {
        raw_targets
    };

    // Fast reachability pre-filter: find which unary/binary operators can POSSIBLY derive all targets.
    let mut viable_unary: Vec<&str> = Vec::new();
    let mut viable_binary: Vec<&str> = Vec::new();
    for op in &kb.kb.operators {
        if op.stub || (op.arity != 1 && op.arity != 2) || !kb.transfers_by_op.contains_key(&op.id) {
            continue;
        }
        if op_can_reach_targets(kb, &op.id, req_pos, req_neg, axioms) {
            if op.arity == 1 {
                viable_unary.push(op.id.as_str());
            } else {
                viable_binary.push(op.id.as_str());
            }
        }
    }
    if viable_unary.is_empty() && viable_binary.is_empty() {
        return Ok(Vec::new());
    }

    let mut results: Vec<SpaceExpr> = Vec::new();
    let mut seen: HashSet<SpaceExpr> = HashSet::new();
    let mut ev_pos = vec![0u64; kb.prop_words];
    let mut ev_neg = vec![0u64; kb.prop_words];
    fn push_res(
        results: &mut Vec<SpaceExpr>,
        seen: &mut HashSet<SpaceExpr>,
        expr: SpaceExpr,
    ) -> bool {
        if seen.insert(expr.clone()) {
            results.push(expr);
        }
        results.len() >= 16
    }

    // 1. ALL viable registered non-stub unary operators (automatically includes custom/specialized operators!)
    //    Pass 1a: unconditional pruning + exact backward sufficient-condition matches across all viable ops.
    let mut saved_unary_suffs: Vec<(&str, Vec<ArgConditionCandidate>)> = Vec::new();
    let mut surviving_unary: Vec<(&str, HashSet<usize>)> = Vec::new();
    let empty_pi = kb.prop_idx.get("empty-space-property").copied();
    let target_requires_nonempty = empty_pi.is_some_and(|pi| has_bit(req_neg, pi));
    for &op_id in &viable_unary {
        deadline.check()?;
        // O(1) ZFC unconditional pruning (precomputed once in KbIndex): skip immediately if
        // unconditional output or nonempty-input output (for empty-preserving ops) contradicts target.
        if let Some((upos, uneg)) = kb.op_zfc_uncond.get(op_id) {
            if !bits_compatible(upos, uneg, req_pos, req_neg) {
                continue;
            }
        }
        if target_requires_nonempty {
            if let Some((upos, uneg)) = kb.op_zfc_uncond_ne.get(op_id) {
                if !bits_compatible(upos, uneg, req_pos, req_neg) {
                    continue;
                }
            }
        }
        if !axioms.is_empty() {
            let empty_p = vec![0u64; kb.prop_words];
            let empty_n = vec![0u64; kb.prop_words];
            let uncond = eval_operator_bits(kb, op_id, &[(&empty_p, &empty_n, 0)], axioms);
            if !bits_compatible(&uncond.pos, &uncond.neg, req_pos, req_neg) {
                continue;
            }
        }

        // Backward sufficient conditions tell us WHICH argument profiles to search for!
        let suff_cap = if is_subsearch { 6 } else { 12 };
        let suff_sets = compute_sufficient_arg_conditions(kb, op_id, 1, &targets, axioms, suff_cap);
        let mut tested_si: HashSet<usize> = HashSet::new();

        // First test spaces matching any backward sufficient condition set (exact match -> instant hit!)
        for suff in &suff_sets {
            let (ap, an, ac) = &suff.args[0];
            for &(si, ref sp, ref sn, sc) in avail {
                if (sc & ac) == *ac && bits_entail(sp, sn, ap, an) && tested_si.insert(si) {
                    if eval_operator_bits_entails(
                        kb,
                        op_id,
                        &[(sp.as_ref(), sn.as_ref(), sc)],
                        axioms,
                        req_pos,
                        req_neg,
                        &mut ev_pos,
                        &mut ev_neg,
                    ) {
                        let cand = SpaceExpr::Op {
                            op: op_id.to_string(),
                            args: vec![SpaceExpr::Named {
                                id: kb.kb.spaces[si].id.clone(),
                            }],
                        };
                        if push_res(&mut results, &mut seen, cand) {
                            return Ok(results);
                        }
                    }
                }
            }
        }
        if budget.max_construction_depth >= 2 && !suff_sets.is_empty() {
            saved_unary_suffs.push((op_id, suff_sets));
        }
        surviving_unary.push((op_id, tested_si));
    }

    // Pass 1b: Fallback diverse screen across surviving unary operators when Pass 1a found no witness.
    // Share `unary_total_cap` fairly across operators so total work stays O(max_construction_nodes)
    // regardless of how many unary operators exist in the KB.
    if results.is_empty() && !surviving_unary.is_empty() && budget.max_construction_nodes > 0 {
        let unary_total_cap = if is_subsearch {
            budget.max_construction_nodes.min(48)
        } else {
            budget.max_construction_nodes.min(256)
        };
        let per_op_cap = (unary_total_cap / surviving_unary.len())
            .max(4)
            .min(unary_total_cap);
        let mut op_arg_mask = vec![0u64; kb.prop_words];
        let mut seen_sigs: HashSet<u64> = HashSet::with_capacity(per_op_cap * 2);

        for (op_id, tested_si) in &surviving_unary {
            deadline.check()?;
            op_arg_mask.fill(0);
            let mut op_cond_mask = 0u64;
            if let Some(cls) = kb.transfers_by_op.get(*op_id) {
                for cl in cls {
                    for &(role, pi, _) in &cl.literals {
                        if role == 1 {
                            set_bit(&mut op_arg_mask, pi);
                        }
                    }
                    for &(role, ci) in &cl.conditions {
                        if role == 1 && ci < 64 {
                            op_cond_mask |= 1u64 << ci;
                        }
                    }
                }
            }
            seen_sigs.clear();
            let mut screened = 0usize;
            for &(si, ref sp, ref sn, sc) in avail {
                if tested_si.contains(&si) {
                    continue;
                }
                // Allocation-free 64-bit FNV-1a hash of the operator-relevant argument profile.
                let mut h = 0xcbf2_9ce4_8422_2325u64;
                for w in 0..kb.prop_words {
                    h ^= sp[w] & op_arg_mask[w];
                    h = h.wrapping_mul(0x0000_0100_0000_01b3);
                    h ^= sn[w] & op_arg_mask[w];
                    h = h.wrapping_mul(0x0000_0100_0000_01b3);
                }
                h ^= sc & op_cond_mask;
                h = h.wrapping_mul(0x0000_0100_0000_01b3);
                if !seen_sigs.insert(h) {
                    continue;
                }
                screened += 1;
                if screened > per_op_cap {
                    break;
                }
                if screened % 16 == 0 {
                    deadline.check()?;
                }
                if eval_operator_bits_entails(
                    kb,
                    op_id,
                    &[(sp.as_ref(), sn.as_ref(), sc)],
                    axioms,
                    req_pos,
                    req_neg,
                    &mut ev_pos,
                    &mut ev_neg,
                ) {
                    let cand = SpaceExpr::Op {
                        op: (*op_id).to_string(),
                        args: vec![SpaceExpr::Named {
                            id: kb.kb.spaces[si].id.clone(),
                        }],
                    };
                    if push_res(&mut results, &mut seen, cand) {
                        return Ok(results);
                    }
                }
            }
        }
    }

    if !results.is_empty() {
        return Ok(results);
    }

    // 2. ALL viable registered non-stub binary operators (`sum`, `product`, `wedge`, `pointwise-function-space`,
    //    and any custom binary operators!), guided by backward sufficient conditions + profile dedup!
    let mut checked = 0usize;
    let binary_node_cap = if is_subsearch {
        budget.max_construction_nodes.min(64)
    } else {
        budget.max_construction_nodes
    };
    for &op_id in &viable_binary {
        deadline.check()?;
        let empty_p = vec![0u64; kb.prop_words];
        let empty_n = vec![0u64; kb.prop_words];
        let uncond = eval_operator_bits(
            kb,
            op_id,
            &[(&empty_p, &empty_n, 0), (&empty_p, &empty_n, 0)],
            axioms,
        );
        if !bits_compatible(&uncond.pos, &uncond.neg, req_pos, req_neg) {
            continue;
        }

        // First try exact matches for backward sufficient conditions on (arg1, arg2)
        let suff_sets = compute_sufficient_arg_conditions(kb, op_id, 2, &targets, axioms, 8);
        let mut suff_checked = 0usize;
        let suff_eval_cap = binary_node_cap.max(64);
        'suff_loop: for suff in &suff_sets {
            let (ap1, an1, ac1) = &suff.args[0];
            let (ap2, an2, ac2) = &suff.args[1];
            let m1: Vec<usize> = avail
                .iter()
                .enumerate()
                .filter(|(_, (_, sp, sn, sc))| (sc & ac1) == *ac1 && bits_entail(sp, sn, ap1, an1))
                .take(8)
                .map(|(idx, _)| idx)
                .collect();
            let m2: Vec<usize> = avail
                .iter()
                .enumerate()
                .filter(|(_, (_, sp, sn, sc))| (sc & ac2) == *ac2 && bits_entail(sp, sn, ap2, an2))
                .take(8)
                .map(|(idx, _)| idx)
                .collect();
            for &i1 in &m1 {
                for &i2 in &m2 {
                    suff_checked += 1;
                    if suff_checked > suff_eval_cap {
                        break 'suff_loop;
                    }
                    deadline.check()?;
                    let (si1, ref p1, ref n1, c1) = avail[i1];
                    let (si2, ref p2, ref n2, c2) = avail[i2];
                    if op_id == "sum" && si1 == si2 {
                        continue;
                    }
                    if eval_operator_bits_entails(
                        kb,
                        op_id,
                        &[(p1.as_ref(), n1.as_ref(), c1), (p2.as_ref(), n2.as_ref(), c2)],
                        axioms,
                        req_pos,
                        req_neg,
                        &mut ev_pos,
                        &mut ev_neg,
                    ) {
                        let cand = SpaceExpr::Op {
                            op: op_id.to_string(),
                            args: vec![
                                SpaceExpr::Named {
                                    id: kb.kb.spaces[si1].id.clone(),
                                },
                                SpaceExpr::Named {
                                    id: kb.kb.spaces[si2].id.clone(),
                                },
                            ],
                        };
                        if push_res(&mut results, &mut seen, cand) {
                            return Ok(results);
                        }
                    }
                }
            }
        }

        // Diverse profile-deduplicated pair screening (handles combinations like `sum(A, B)` where
        // A brings ~P1 and B brings ~P2 while both preserve all positive properties!)
        let mut pool: Vec<usize> = Vec::new();
        let mut sigs: HashSet<(Vec<u64>, Vec<u64>)> = HashSet::new();
        let mut scored: Vec<(usize, u32)> = avail
            .iter()
            .enumerate()
            .filter_map(|(idx, (_, sp, sn, _))| {
                let mut pos_hits = 0u32;
                let mut neg_hits = 0u32;
                let mut pos_conf = 0u32;
                for w in 0..kb.prop_words {
                    pos_hits += (sp[w] & req_pos[w]).count_ones();
                    neg_hits += (sn[w] & req_neg[w]).count_ones();
                    pos_conf += (sn[w] & req_pos[w]).count_ones();
                }
                if (op_id == "sum" || op_id == "product") && pos_conf > 0 {
                    return None;
                }
                Some((idx, pos_hits * 3 + neg_hits * 2))
            })
            .collect();
        scored.sort_by(|a, b| b.1.cmp(&a.1));
        for (idx, _) in scored {
            let (_, ref sp, ref sn, _) = avail[idx];
            let p: Vec<u64> = (0..kb.prop_words)
                .map(|w| sp[w] & (req_pos[w] | req_neg[w]))
                .collect();
            let n: Vec<u64> = (0..kb.prop_words)
                .map(|w| sn[w] & (req_pos[w] | req_neg[w]))
                .collect();
            if sigs.insert((p, n)) {
                pool.push(idx);
                if pool.len() >= 18 {
                    break;
                }
            }
        }

        let symmetric = op_id == "sum" || op_id == "product" || op_id == "wedge";
        for (a_pos, &i1) in pool.iter().enumerate() {
            let start_b = if symmetric { a_pos } else { 0 };
            for &i2 in &pool[start_b..] {
                if op_id == "sum" && i1 == i2 {
                    continue;
                }
                checked += 1;
                if checked > binary_node_cap {
                    break;
                }
                deadline.check()?;
                let (si1, ref p1, ref n1, c1) = avail[i1];
                let (si2, ref p2, ref n2, c2) = avail[i2];
                if eval_operator_bits_entails(
                    kb,
                    op_id,
                    &[(p1.as_ref(), n1.as_ref(), c1), (p2.as_ref(), n2.as_ref(), c2)],
                    axioms,
                    req_pos,
                    req_neg,
                    &mut ev_pos,
                    &mut ev_neg,
                ) {
                    let cand = SpaceExpr::Op {
                        op: op_id.to_string(),
                        args: vec![
                            SpaceExpr::Named {
                                id: kb.kb.spaces[si1].id.clone(),
                            },
                            SpaceExpr::Named {
                                id: kb.kb.spaces[si2].id.clone(),
                            },
                        ],
                    };
                    if push_res(&mut results, &mut seen, cand) {
                        return Ok(results);
                    }
                }
            }
        }
    }

    // 3. Depth 2: if still empty and max_construction_depth >= 2, compose viable unary op over depth-1 ops!
    //    Dominance pruning: since depth-1 search for `(req_pos, req_neg)` just returned empty, any
    //    sub-target `(ap, an)` that ALREADY entails `(req_pos, req_neg)` cannot have a depth-1 witness
    //    either — only recurse when `op_id` genuinely introduces/flips at least one target requirement!
    if results.is_empty() && budget.max_construction_depth >= 2 {
        const MAX_DEPTH2_SUBSEARCHES: usize = 12;
        let mut unique_targets: Vec<(Vec<u64>, Vec<u64>)> = Vec::new();
        let mut target_idx: HashMap<(Vec<u64>, Vec<u64>), usize> = HashMap::new();
        let mut op_target_pairs: Vec<(&str, usize)> = Vec::new();
        'collect_d2: for (op_id, suff_sets) in saved_unary_suffs {
            deadline.check()?;
            for suff in suff_sets.into_iter().take(4) {
                let (ap, an, ac) = &suff.args[0];
                if bits_entail(ap, an, req_pos, req_neg) {
                    continue;
                }
                let mut cp = ap.clone();
                let mut cn = an.clone();
                let mut cc = *ac;
                if !propagate_single_space_bits(kb, &mut cp, &mut cn, &mut cc, axioms) {
                    continue;
                }
                if bits_entail(&cp, &cn, req_pos, req_neg) {
                    continue;
                }
                let key = (cp, cn);
                let tidx = if let Some(&existing) = target_idx.get(&key) {
                    existing
                } else {
                    if unique_targets.len() >= MAX_DEPTH2_SUBSEARCHES {
                        break 'collect_d2;
                    }
                    let id = unique_targets.len();
                    target_idx.insert(key.clone(), id);
                    unique_targets.push(key);
                    id
                };
                op_target_pairs.push((op_id, tidx));
            }
        }
        let sub_budget = SearchBudget {
            max_construction_depth: 1,
            max_construction_nodes: budget.max_construction_nodes / 2,
            ..budget
        };
        #[cfg(not(target_arch = "wasm32"))]
        let sub_results: Vec<Result<Vec<SpaceExpr>, String>> = {
            let n = unique_targets.len();
            let in_sweep = IN_PARALLEL_SWEEP.with(|f| f.get());
            let threads = if n >= 2 && !in_sweep {
                std::thread::available_parallelism()
                    .map_or(1, |c| c.get())
                    .min(n)
                    .min(8)
            } else {
                1
            };
            if threads <= 1 {
                unique_targets
                    .iter()
                    .map(|(ap, an)| {
                        backward_search_with_avail(kb, ap, an, axioms, sub_budget, deadline, avail, true)
                    })
                    .collect()
            } else {
                use std::sync::atomic::{AtomicUsize, Ordering};
                let next_idx = AtomicUsize::new(0);
                let mut slots: Vec<Option<Result<Vec<SpaceExpr>, String>>> =
                    (0..n).map(|_| None).collect();
                let slot_ptrs: Vec<std::sync::Mutex<Option<Result<Vec<SpaceExpr>, String>>>> =
                    slots.drain(..).map(std::sync::Mutex::new).collect();
                std::thread::scope(|s| {
                    for _ in 0..threads {
                        s.spawn(|| loop {
                            let i = next_idx.fetch_add(1, Ordering::Relaxed);
                            if i >= n {
                                break;
                            }
                            let (ref ap, ref an) = unique_targets[i];
                            let r = backward_search_with_avail(
                                kb, ap, an, axioms, sub_budget, deadline, avail, true,
                            );
                            *slot_ptrs[i].lock().unwrap() = Some(r);
                        });
                    }
                });
                slot_ptrs
                    .into_iter()
                    .map(|m| m.into_inner().unwrap().unwrap())
                    .collect()
            }
        };
        #[cfg(target_arch = "wasm32")]
        let sub_results: Vec<Result<Vec<SpaceExpr>, String>> = unique_targets
            .iter()
            .map(|(ap, an)| {
                backward_search_with_avail(kb, ap, an, axioms, sub_budget, deadline, avail, true)
            })
            .collect();

        let mut inner_by_target: Vec<Vec<SpaceExpr>> = Vec::with_capacity(sub_results.len());
        for r in sub_results {
            inner_by_target.push(r?);
        }
        for (op_id, tidx) in op_target_pairs {
            for inner in inner_by_target[tidx].iter().take(4) {
                let cand = SpaceExpr::Op {
                    op: op_id.to_string(),
                    args: vec![inner.clone()],
                };
                if push_res(&mut results, &mut seen, cand) {
                    return Ok(results);
                }
            }
        }
    }

    Ok(results)
}

// ============================================================================
// Desideratum 4: Partial Matches & Missing Proof Obligations
// ============================================================================

pub fn find_partial_matches(
    kb: &KbIndex,
    target_strs: &[String],
    axiom_lits: &[String],
    max_contradicted: usize,
    max_unknown: Option<usize>,
    limit: usize,
    include_constructions: bool,
    deadline: Deadline,
) -> Result<PartialMatchesReport, String> {
    let axioms = close_axioms(kb, axiom_lits)?;
    let mut targets: Vec<(usize, bool)> = Vec::with_capacity(target_strs.len());
    for t in target_strs {
        targets.push(parse_signed_prop(kb, t)?);
    }
    let total = targets.len();
    let max_unk = max_unknown.unwrap_or(total);

    let mut matches: Vec<PartialMatch> = Vec::new();

    let score_profile = |recipe: String,
                         is_construction: bool,
                         pos: &[u64],
                         neg: &[u64],
                         conds: u64,
                         uses_hyp: bool,
                         requires: Vec<String>,
                         op_hint: Option<(&str, &str, &[u64], &[u64])>|
     -> Option<PartialMatch> {
        let mut sat = Vec::new();
        let mut unk = Vec::new();
        let mut con = Vec::new();
        for &(pi, want) in &targets {
            let label = format_signed_prop(kb, pi, want);
            let is_t = has_bit(pos, pi);
            let is_f = has_bit(neg, pi);
            if (want && is_t) || (!want && is_f) {
                sat.push(label);
            } else if (want && is_f) || (!want && is_t) {
                con.push(label);
            } else {
                unk.push((pi, want, label));
            }
        }
        if con.len() > max_contradicted || unk.len() > max_unk {
            return None;
        }

        // Check consistency of adding all unknown targets to this space's profile, and minimize missing facts!
        let consistent_with_unknowns = if !con.is_empty() {
            false
        } else if unk.is_empty() {
            true
        } else {
            let mut tp = pos.to_vec();
            let mut tn = neg.to_vec();
            let mut tc = conds;
            for &(pi, want, _) in &unk {
                if want {
                    set_bit(&mut tp, pi);
                } else {
                    set_bit(&mut tn, pi);
                }
            }
            propagate_single_space_bits(kb, &mut tp, &mut tn, &mut tc, &axioms)
        };

        let minimal_missing: Vec<String> = if con.is_empty() && consistent_with_unknowns && !unk.is_empty() {
            // Greedy reduction: keep only unknown targets not implied by the remaining unknowns + known profile!
            let mut kept: Vec<(usize, bool, String)> = unk.clone();
            let mut i = 0;
            while i < kept.len() {
                let mut tp = pos.to_vec();
                let mut tn = neg.to_vec();
                let mut tc = conds;
                for (j, &(pi, want, _)) in kept.iter().enumerate() {
                    if j == i {
                        continue;
                    }
                    if want {
                        set_bit(&mut tp, pi);
                    } else {
                        set_bit(&mut tn, pi);
                    }
                }
                let _ = propagate_single_space_bits(kb, &mut tp, &mut tn, &mut tc, &axioms);
                let (pi, want, _) = &kept[i];
                let implied = if *want {
                    has_bit(&tp, *pi)
                } else {
                    has_bit(&tn, *pi)
                };
                if implied {
                    kept.remove(i);
                } else {
                    i += 1;
                }
            }
            kept.into_iter().map(|(_, _, s)| s).collect()
        } else {
            unk.iter().map(|(_, _, s)| s.clone()).collect()
        };

        // For constructions, diagnose missing transfer laws vs missing argument facts!
        let mut missing_transfer_suggestions = Vec::new();
        if let Some((op_id, arg_id, arg_pos, arg_neg)) = op_hint {
            if let Some(clauses) = kb.transfers_by_op.get(op_id) {
                for &(pi, want, ref lbl) in &unk {
                    // Check if a transfer clause for `op_id` can conclude `(pi, want)` if a missing fact on `arg1` were proved!
                    let mut found_arg_gap = false;
                    for cl in clauses {
                        let has_res = cl
                            .literals
                            .iter()
                            .any(|&(r, p, v)| r == 0 && p == pi && v == want);
                        if !has_res || cl.literals.iter().filter(|&&(r, _, _)| r == 0).count() != 1 {
                            continue;
                        }
                        let mut missing_on_arg = Vec::new();
                        let mut blocked = false;
                        for &(r, p, v) in &cl.literals {
                            if r == 0 {
                                continue;
                            }
                            let need_val = !v;
                            let has_need = if need_val {
                                has_bit(arg_pos, p)
                            } else {
                                has_bit(arg_neg, p)
                            };
                            let has_opp = if need_val {
                                has_bit(arg_neg, p)
                            } else {
                                has_bit(arg_pos, p)
                            };
                            if has_opp {
                                blocked = true;
                                break;
                            }
                            if !has_need {
                                missing_on_arg.push(format_signed_prop(kb, p, need_val));
                            }
                        }
                        if !blocked && !missing_on_arg.is_empty() && missing_on_arg.len() <= 2 {
                            missing_transfer_suggestions.push(format!(
                                "Prove {} on `{arg_id}` to trigger transfer `{}` for `{lbl}`",
                                missing_on_arg.join(" & "),
                                cl.transfer_id
                            ));
                            found_arg_gap = true;
                            break;
                        }
                    }
                    if !found_arg_gap {
                        missing_transfer_suggestions.push(format!(
                            "Add transfer law for `{op_id}` establishing `{lbl}`"
                        ));
                    }
                }
            }
        }

        Some(PartialMatch {
            recipe,
            is_construction,
            satisfied_count: sat.len(),
            unknown_count: unk.len(),
            contradicted_count: con.len(),
            total_requirements: total,
            consistent_with_unknowns,
            satisfied: sat,
            unknown: unk.into_iter().map(|(_, _, s)| s).collect(),
            contradicted: con,
            minimal_missing_facts: minimal_missing,
            missing_transfer_suggestions,
            uses_hypothetical: uses_hyp,
            requires,
        })
    };

    // 1. Named spaces
    let avail: Vec<(usize, Vec<u64>, Vec<u64>, u64)> = kb
        .kb
        .spaces
        .iter()
        .enumerate()
        .filter(|(_, sp)| sp.requires.iter().all(|r| axioms.contains(r)))
        .map(|(si, _)| {
            let (p, n, c) = space_bits_under_axioms(kb, si, &axioms);
            (si, p, n, c)
        })
        .collect();

    for &(si, ref p, ref n, c) in &avail {
        let sp = &kb.kb.spaces[si];
        if let Some(pm) = score_profile(
            sp.id.clone(),
            false,
            p,
            n,
            c,
            false,
            sp.requires.clone(),
            None,
        ) {
            matches.push(pm);
        }
    }

    // 2. Optional unary constructions screening, until the deadline
    if include_constructions {
        'constructions: for op in &kb.kb.operators {
            if op.stub || op.arity != 1 || !kb.transfers_by_op.contains_key(&op.id) {
                continue;
            }
            let mut seen_sigs: HashSet<(Vec<u64>, Vec<u64>, u64)> = HashSet::new();
            for &(si, ref p, ref n, c) in &avail {
                if deadline.is_expired() {
                    break 'constructions;
                }
                if !seen_sigs.insert((p.clone(), n.clone(), c)) {
                    continue;
                }
                let ev = eval_operator_bits(kb, &op.id, &[(p, n, c)], &axioms);
                if !ev.consistent {
                    continue;
                }
                let arg_id = kb.kb.spaces[si].id.as_str();
                if let Some(pm) = score_profile(
                    format!("{}({arg_id})", op.id),
                    true,
                    &ev.pos,
                    &ev.neg,
                    ev.conds,
                    ev.uses_hypothetical,
                    kb.kb.spaces[si].requires.clone(),
                    Some((&op.id, arg_id, p, n)),
                ) {
                    matches.push(pm);
                }
            }
        }
    }

    matches.sort_by(|a, b| {
        a.contradicted_count
            .cmp(&b.contradicted_count)
            .then_with(|| (!a.consistent_with_unknowns).cmp(&!b.consistent_with_unknowns))
            .then_with(|| a.unknown_count.cmp(&b.unknown_count))
            .then_with(|| a.is_construction.cmp(&b.is_construction))
            .then_with(|| a.uses_hypothetical.cmp(&b.uses_hypothetical))
            .then_with(|| a.recipe.len().cmp(&b.recipe.len()))
            .then_with(|| a.recipe.cmp(&b.recipe))
    });
    matches.truncate(limit);

    Ok(PartialMatchesReport {
        targets: targets
            .iter()
            .map(|&(pi, pos)| format_signed_prop(kb, pi, pos))
            .collect(),
        axioms: axiom_lits.to_vec(),
        matches,
    })
}

// ============================================================================
// Desiderata 2 & 5: Achievable & Unwitnessed Profile Enumeration
// ============================================================================

/// Trail-based watched-literal DPLL enumerator. Masks are indexed by the
/// requested property order, independently of the knowledge base's bit order.
struct FastProfileEnumerator {
    clauses: Vec<Vec<u32>>,      // lit = (var << 1) | neg
    watches: Vec<Vec<usize>>,    // indexed by lit
    assigns: Vec<i8>,            // -1 = unassigned, 0 = false, 1 = true
    trail: Vec<u32>,
    trail_lim: Vec<usize>,
    qhead: usize,
    ok: bool,
    target_vars: Vec<usize>,
    var_to_target_bit: Vec<Option<usize>>,
    cur_pos: Vec<u64>,
    cur_neg: Vec<u64>,
    excluded: Vec<(Vec<u64>, Vec<u64>)>,
    witnessed: HashSet<Vec<u64>>,
    out_masks: Vec<Vec<u64>>,
    total_unwitnessed: usize,
    max_unwitnessed: usize,
    truncated: bool,
    deadline: Deadline,
    nodes: usize,
}

impl FastProfileEnumerator {
    fn new(
        kb: &KbIndex,
        axioms: &HashSet<String>,
        target_vars: Vec<usize>,
        excluded: Vec<(Vec<u64>, Vec<u64>)>,
        witnessed: HashSet<Vec<u64>>,
        max_unwitnessed: usize,
        deadline: Deadline,
    ) -> Self {
        let num_vars = kb.kb.properties.len();
        let words = target_vars.len().div_ceil(64);
        let mut var_to_target_bit = vec![None; num_vars];
        for (bit, &v) in target_vars.iter().enumerate() {
            var_to_target_bit[v] = Some(bit);
        }

        let mut e = Self {
            clauses: Vec::new(),
            watches: vec![Vec::new(); num_vars * 2],
            assigns: vec![-1; num_vars],
            trail: Vec::with_capacity(num_vars),
            trail_lim: Vec::with_capacity(num_vars),
            qhead: 0,
            ok: true,
            target_vars,
            var_to_target_bit,
            cur_pos: vec![0; words],
            cur_neg: vec![0; words],
            excluded,
            witnessed,
            out_masks: Vec::new(),
            total_unwitnessed: 0,
            max_unwitnessed,
            truncated: false,
            deadline,
            nodes: 0,
        };

        // Load all active condition-free single-space implications
        for imp in &kb.compiled_implications {
            if imp.has_conditions {
                continue;
            }
            if !imp.axioms.is_empty() && !imp.axioms.iter().all(|a| axioms.contains(a)) {
                continue;
            }
            let mut lits: Vec<u32> = imp
                .clause
                .iter()
                .filter(|&&(off, _)| off < num_vars)
                .map(|&(v, pos)| ((v as u32) << 1) | u32::from(!pos))
                .collect();
            lits.sort_unstable();
            lits.dedup();
            // Skip tautologies
            if lits.windows(2).any(|w| (w[0] ^ 1) == w[1]) {
                continue;
            }
            e.add_clause(lits);
        }
        e
    }

    #[inline]
    fn lit_val(&self, lit: u32) -> i8 {
        let a = self.assigns[(lit >> 1) as usize];
        if a < 0 {
            -1
        } else if (lit & 1) == 0 {
            a
        } else {
            1 - a
        }
    }

    #[inline]
    fn enqueue(&mut self, lit: u32) -> bool {
        let v = (lit >> 1) as usize;
        let val = if (lit & 1) == 0 { 1i8 } else { 0i8 };
        if self.assigns[v] >= 0 {
            return self.assigns[v] == val;
        }
        self.assigns[v] = val;
        self.trail.push(lit);
        if let Some(bit) = self.var_to_target_bit[v] {
            if val == 1 {
                set_bit(&mut self.cur_pos, bit);
            } else {
                set_bit(&mut self.cur_neg, bit);
            }
        }
        true
    }

    fn backtrack(&mut self, level: usize) {
        let lim = self.trail_lim[level];
        for &lit in &self.trail[lim..] {
            let v = (lit >> 1) as usize;
            self.assigns[v] = -1;
            if let Some(bit) = self.var_to_target_bit[v] {
                let keep = !(1u64 << (bit % 64));
                self.cur_pos[bit / 64] &= keep;
                self.cur_neg[bit / 64] &= keep;
            }
        }
        self.trail.truncate(lim);
        self.trail_lim.truncate(level);
        self.qhead = self.trail.len();
    }

    fn add_clause(&mut self, mut lits: Vec<u32>) {
        if !self.ok {
            return;
        }
        let mut filtered = Vec::with_capacity(lits.len());
        for lit in lits.drain(..) {
            match self.lit_val(lit) {
                1 => return,
                0 => {}
                _ => filtered.push(lit),
            }
        }
        match filtered.len() {
            0 => self.ok = false,
            1 => {
                if !self.enqueue(filtered[0]) || !self.propagate() {
                    self.ok = false;
                }
            }
            _ => {
                let cid = self.clauses.len();
                let l0 = filtered[0];
                let l1 = filtered[1];
                self.clauses.push(filtered);
                self.watches[(l0 ^ 1) as usize].push(cid);
                self.watches[(l1 ^ 1) as usize].push(cid);
            }
        }
    }

    fn propagate(&mut self) -> bool {
        while self.qhead < self.trail.len() {
            let p = self.trail[self.qhead];
            self.qhead += 1;
            let mut ws = std::mem::take(&mut self.watches[p as usize]);
            let mut i = 0;
            let mut j = 0;
            let mut ok = true;
            while i < ws.len() {
                let cid = ws[i];
                i += 1;
                let false_lit = p ^ 1;
                if self.clauses[cid][0] == false_lit {
                    self.clauses[cid].swap(0, 1);
                }
                let first = self.clauses[cid][0];
                if self.lit_val(first) == 1 {
                    ws[j] = cid;
                    j += 1;
                    continue;
                }
                let mut found = false;
                let len = self.clauses[cid].len();
                for k in 2..len {
                    let lk = self.clauses[cid][k];
                    if self.lit_val(lk) != 0 {
                        self.clauses[cid].swap(1, k);
                        self.watches[(lk ^ 1) as usize].push(cid);
                        found = true;
                        break;
                    }
                }
                if found {
                    continue;
                }
                ws[j] = cid;
                j += 1;
                if self.lit_val(first) == 0 {
                    ok = false;
                    while i < ws.len() {
                        ws[j] = ws[i];
                        j += 1;
                        i += 1;
                    }
                    self.qhead = self.trail.len();
                    break;
                } else {
                    self.enqueue(first);
                }
            }
            ws.truncate(j);
            self.watches[p as usize] = ws;
            if !ok {
                return false;
            }
        }
        true
    }

    #[inline]
    fn is_excluded(&self) -> bool {
        self.excluded
            .iter()
            .any(|(ep, en)| bits_entail(&self.cur_pos, &self.cur_neg, ep, en))
    }

    /// Verify that the current partial assignment can be extended to a full consistent assignment
    /// of any remaining non-target properties (1 fast backtracking check).
    fn check_non_target_sat(&mut self) -> bool {
        let mut pick = None;
        for (v, &a) in self.assigns.iter().enumerate() {
            if a < 0 && self.var_to_target_bit[v].is_none() {
                pick = Some(v);
                break;
            }
        }
        let Some(v) = pick else {
            return true;
        };
        let lvl = self.trail_lim.len();
        for lit in [((v as u32) << 1) | 1, (v as u32) << 1] {
            self.trail_lim.push(self.trail.len());
            if self.enqueue(lit) && self.propagate() && self.check_non_target_sat() {
                self.backtrack(lvl);
                return true;
            }
            self.backtrack(lvl);
        }
        false
    }

    fn search(&mut self, order: &[usize], pos_idx: usize) {
        if self.truncated {
            return;
        }
        self.nodes += 1;
        if (self.nodes & 4095) == 0 && self.deadline.is_expired() {
            self.truncated = true;
            return;
        }
        if self.is_excluded() {
            return;
        }

        // Advance to next unassigned target variable
        let mut idx = pos_idx;
        while idx < order.len() && self.assigns[order[idx]] >= 0 {
            idx += 1;
        }
        if idx == order.len() {
            // All target variables assigned!
            if !self.witnessed.contains(&self.cur_pos) && self.check_non_target_sat() {
                self.total_unwitnessed += 1;
                if self.out_masks.len() < self.max_unwitnessed {
                    self.out_masks.push(self.cur_pos.clone());
                }
                if self.total_unwitnessed >= self.max_unwitnessed {
                    self.truncated = true;
                }
            }
            return;
        }

        let v = order[idx];
        let lvl = self.trail_lim.len();
        for lit in [(v as u32) << 1, ((v as u32) << 1) | 1] {
            if self.truncated {
                break;
            }
            self.trail_lim.push(self.trail.len());
            if self.enqueue(lit) && self.propagate() {
                self.search(order, idx + 1);
            }
            self.backtrack(lvl);
        }
    }

    fn run(&mut self) {
        if !self.ok {
            return;
        }
        // Order target variables by highest clause degree (most constrained first!)
        let mut deg = vec![0usize; self.assigns.len()];
        for cl in &self.clauses {
            for &lit in cl {
                deg[(lit >> 1) as usize] += 1;
            }
        }
        let mut order = self.target_vars.clone();
        order.sort_by(|&a, &b| deg[b].cmp(&deg[a]).then(a.cmp(&b)));
        self.search(&order, 0);
    }
}

/// Public Desideratum 2 & 5 API: enumerate achievable property profiles (verified + strictly separated
/// hypothetical coverage) with simplest witness recipes, plus unwitnessed consistent profiles!
#[allow(clippy::too_many_arguments)]
pub fn enumerate_profiles(
    kb: &KbIndex,
    property_strs: &[String],
    axiom_lits: &[String],
    operators_filter: Option<&[String]>,
    max_depth: usize,
    exclude_masks: &[(String, String)],
    exclude_open_problems: bool,
    enumerate_unwitnessed: bool,
    max_unwitnessed: usize,
    timeout_ms: u64,
) -> Result<ProfileEnumerationReport, String> {
    if property_strs.is_empty() {
        return Err("`properties` must contain at least one property".to_string());
    }
    let deadline = Deadline::from_ms(timeout_ms);
    let axioms = close_axioms(kb, axiom_lits)?;

    let mut prop_indices = Vec::with_capacity(property_strs.len());
    let mut prop_names = Vec::with_capacity(property_strs.len());
    for raw in property_strs {
        let (pi, pos) = parse_signed_prop(kb, raw)?;
        if !pos {
            return Err(format!("expected unsigned property id, got `{raw}`"));
        }
        prop_indices.push(pi);
        prop_names.push(kb.kb.properties[pi].id.clone());
    }
    let words = prop_indices.len().div_ceil(64);
    // Most candidate constructions give partial profiles. Test completeness
    // before allocating the projected mask.
    let is_complete = |pos: &[u64], neg: &[u64]| {
        prop_indices.iter().all(|&pi| has_bit(pos, pi) != has_bit(neg, pi))
    };

    type Witnesses = HashMap<Vec<u64>, WitnessedProfileEntry>;
    let mut verified_map = Witnesses::new();
    let mut hyp_map = Witnesses::new();

    let record_witness = |ver_map: &mut Witnesses,
                          h_map: &mut Witnesses,
                          ev_pos: &[u64],
                          ev_neg: &[u64],
                          ver_pos: &[u64],
                          ver_neg: &[u64],
                          recipe_str: &str,
                          depth: usize,
                          uses_hyp: bool,
                          hyp_laws: &[String]| {
        if is_complete(ver_pos, ver_neg) {
            let vpm = project_bits(ver_pos, &prop_indices);
            let replace = match ver_map.get(&vpm) {
                None => true,
                Some(old) => (depth, recipe_str.len(), recipe_str) < (old.depth, old.recipe.len(), old.recipe.as_str()),
            };
            if replace {
                h_map.remove(&vpm);
                let mask_hex = words_to_hex(&vpm);
                ver_map.insert(
                    vpm,
                    WitnessedProfileEntry {
                        mask_hex,
                        recipe: recipe_str.to_string(),
                        depth,
                        uses_hypothetical: false,
                        hypothetical_laws_used: Vec::new(),
                    },
                );
            }
            return;
        }
        if uses_hyp && is_complete(ev_pos, ev_neg) {
            let pm = project_bits(ev_pos, &prop_indices);
            if !ver_map.contains_key(&pm) {
                let replace = match h_map.get(&pm) {
                    None => true,
                    Some(old) => (depth, recipe_str.len(), recipe_str) < (old.depth, old.recipe.len(), old.recipe.as_str()),
                };
                if replace {
                    let mask_hex = words_to_hex(&pm);
                    h_map.insert(
                        pm,
                        WitnessedProfileEntry {
                            mask_hex,
                            recipe: recipe_str.to_string(),
                            depth,
                            uses_hypothetical: true,
                            hypothetical_laws_used: hyp_laws.to_vec(),
                        },
                    );
                }
            }
        }
    };

    // Depth 0: named spaces (deduplicated into unique full-profile argument pool!)
    #[derive(Clone)]
    struct PoolItem {
        recipe: String,
        depth: usize,
        pos: Vec<u64>,
        neg: Vec<u64>,
        ver_pos: Vec<u64>,
        ver_neg: Vec<u64>,
        conds: u64,
        uses_hyp: bool,
        hyp_laws: Vec<String>,
    }

    let mut pool: Vec<PoolItem> = Vec::new();
    let mut pool_sigs: HashMap<(Vec<u64>, Vec<u64>, u64, bool), usize> = HashMap::new();
    let mut partial_named_spaces = 0usize;
    let mut recipes_evaluated = 0usize;

    for (si, sp) in kb.kb.spaces.iter().enumerate() {
        if !sp.requires.iter().all(|r| axioms.contains(r)) {
            continue;
        }
        recipes_evaluated += 1;
        let (pos, neg, conds) = space_bits_under_axioms(kb, si, &axioms);
        if !is_complete(&pos, &neg) {
            partial_named_spaces += 1;
        }
        record_witness(
            &mut verified_map,
            &mut hyp_map,
            &pos,
            &neg,
            &pos,
            &neg,
            &sp.id,
            0,
            false,
            &[],
        );
        let sig = (pos.clone(), neg.clone(), conds, false);
        match pool_sigs.get(&sig) {
            Some(&idx) => {
                let prev_rank = kb
                    .space_idx
                    .get(&pool[idx].recipe)
                    .map(|&pi| kb.kb.spaces[pi].simplicity_rank)
                    .unwrap_or(1000);
                if (sp.requires.len(), sp.simplicity_rank, sp.id.len(), &sp.id)
                    < (0, prev_rank, pool[idx].recipe.len(), &pool[idx].recipe)
                {
                    pool[idx].recipe = sp.id.clone();
                }
            }
            None => {
                let idx = pool.len();
                pool_sigs.insert(sig, idx);
                pool.push(PoolItem {
                    recipe: sp.id.clone(),
                    depth: 0,
                    ver_pos: pos.clone(),
                    ver_neg: neg.clone(),
                    pos,
                    neg,
                    conds,
                    uses_hyp: false,
                    hyp_laws: Vec::new(),
                });
            }
        }
    }

    // Select active operators for construction closure (unary before binary so unary operators
    // always finish first even under tight time budgets!)
    let mut active_ops: Vec<(String, usize)> = kb
        .kb
        .operators
        .iter()
        .filter(|op| {
            !op.stub
                && (op.arity == 1 || op.arity == 2)
                && kb.transfers_by_op.contains_key(&op.id)
                && match operators_filter {
                    None => true,
                    Some(list) => list.iter().any(|raw| {
                        kb.resolve_operator(raw)
                            .map(|id| id == op.id)
                            .unwrap_or(raw == &op.id)
                    }),
                }
        })
        .map(|op| (op.id.clone(), op.arity))
        .collect();
    active_ops.sort_by(|a, b| a.1.cmp(&b.1).then(a.0.cmp(&b.0)));

    let const_deadline = if enumerate_unwitnessed && max_unwitnessed > 0 {
        deadline.sub_deadline_fraction(0.75)
    } else {
        deadline
    };

    let mut witnessed_truncated = false;
    // Depth 1..=max_depth closure over unique argument profiles!
    for cur_depth in 1..=max_depth {
        if const_deadline.is_expired() {
            witnessed_truncated = true;
            break;
        }
        let prev_len = pool.len();
        let mut newly_added: Vec<PoolItem> = Vec::new();

        for (op_id, arity) in &active_ops {
            if const_deadline.is_expired() {
                witnessed_truncated = true;
                break;
            }
            if *arity == 1 {
                let mut rel_mask = vec![0u64; kb.prop_words];
                let mut rel_cond = 0u64;
                if let Some(cls) = kb.transfers_by_op.get(op_id) {
                    for cl in cls {
                        for &(r, pi, _) in &cl.literals {
                            if r == 1 {
                                set_bit(&mut rel_mask, pi);
                            }
                        }
                        for &(r, ci) in &cl.conditions {
                            if r == 1 && ci < 64 {
                                rel_cond |= 1u64 << ci;
                            }
                        }
                    }
                }
                let mut seen_op_sig: HashSet<(Vec<u64>, Vec<u64>, u64, bool)> = HashSet::new();
                for a in &pool[..prev_len] {
                    if a.depth + 1 != cur_depth {
                        continue;
                    }
                    let sp: Vec<u64> = (0..kb.prop_words).map(|w| a.pos[w] & rel_mask[w]).collect();
                    let sn: Vec<u64> = (0..kb.prop_words).map(|w| a.neg[w] & rel_mask[w]).collect();
                    if !seen_op_sig.insert((sp, sn, a.conds & rel_cond, a.uses_hyp)) {
                        continue;
                    }
                    if (recipes_evaluated & 255) == 0 && const_deadline.is_expired() {
                        witnessed_truncated = true;
                        break;
                    }
                    recipes_evaluated += 1;
                    let ev = eval_operator_bits(kb, op_id, &[(&a.pos, &a.neg, a.conds)], &axioms);
                    if !ev.consistent {
                        continue;
                    }
                    let mut hyp_laws = a.hyp_laws.clone();
                    for h in &ev.hyp_laws_used {
                        if !hyp_laws.contains(h) {
                            hyp_laws.push(h.clone());
                        }
                    }
                    let uses_hyp = a.uses_hyp || ev.uses_hypothetical;
                    let (vpos, vneg) = if a.uses_hyp {
                        let ve = eval_operator_bits(
                            kb,
                            op_id,
                            &[(&a.ver_pos, &a.ver_neg, a.conds)],
                            &axioms,
                        );
                        (ve.verified_pos, ve.verified_neg)
                    } else {
                        (ev.verified_pos, ev.verified_neg)
                    };
                    let rec = format!("{op_id}({})", a.recipe);
                    record_witness(
                        &mut verified_map,
                        &mut hyp_map,
                        &ev.pos,
                        &ev.neg,
                        &vpos,
                        &vneg,
                        &rec,
                        cur_depth,
                        uses_hyp,
                        &hyp_laws,
                    );
                    if cur_depth < max_depth {
                        let sig = (ev.pos.clone(), ev.neg.clone(), ev.conds, uses_hyp);
                        if !pool_sigs.contains_key(&sig) {
                            pool_sigs.insert(sig, pool.len() + newly_added.len());
                            newly_added.push(PoolItem {
                                recipe: rec,
                                depth: cur_depth,
                                pos: ev.pos,
                                neg: ev.neg,
                                ver_pos: vpos,
                                ver_neg: vneg,
                                conds: ev.conds,
                                uses_hyp,
                                hyp_laws,
                            });
                        }
                    }
                }
            } else if *arity == 2 {
                // Project `pool` onto the bits actually referenced by `op_id`'s transfer clauses
                // so binary closure runs in milliseconds!
                let mut rel_mask = vec![0u64; kb.prop_words];
                let mut rel_cond = 0u64;
                if let Some(cls) = kb.transfers_by_op.get(op_id) {
                    for cl in cls {
                        for &(r, pi, _) in &cl.literals {
                            if r >= 1 {
                                set_bit(&mut rel_mask, pi);
                            }
                        }
                        for &(r, ci) in &cl.conditions {
                            if r >= 1 && ci < 64 {
                                rel_cond |= 1u64 << ci;
                            }
                        }
                    }
                }
                let mut dedup_idx: Vec<usize> = Vec::new();
                let mut seen_op_sig: HashSet<(Vec<u64>, Vec<u64>, u64, bool)> = HashSet::new();
                for (idx, item) in pool[..prev_len].iter().enumerate() {
                    let sp: Vec<u64> = (0..kb.prop_words).map(|w| item.pos[w] & rel_mask[w]).collect();
                    let sn: Vec<u64> = (0..kb.prop_words).map(|w| item.neg[w] & rel_mask[w]).collect();
                    if seen_op_sig.insert((sp, sn, item.conds & rel_cond, item.uses_hyp)) {
                        dedup_idx.push(idx);
                    }
                }
                let symmetric = op_id == "sum" || op_id == "product" || op_id == "wedge";
                'bin_outer: for (pos_a, &ia) in dedup_idx.iter().enumerate() {
                    let start_b = if symmetric { pos_a } else { 0 };
                    for &ib in &dedup_idx[start_b..] {
                        if op_id == "sum" && ia == ib {
                            continue;
                        }
                        let a = &pool[ia];
                        let b = &pool[ib];
                        if a.depth.max(b.depth) + 1 != cur_depth {
                            continue;
                        }
                        if (recipes_evaluated & 255) == 0 && const_deadline.is_expired() {
                            witnessed_truncated = true;
                            break 'bin_outer;
                        }
                        recipes_evaluated += 1;
                        let ev = eval_operator_bits(
                            kb,
                            op_id,
                            &[(&a.pos, &a.neg, a.conds), (&b.pos, &b.neg, b.conds)],
                            &axioms,
                        );
                        if !ev.consistent {
                            continue;
                        }
                        let mut hyp_laws = a.hyp_laws.clone();
                        for h in b.hyp_laws.iter().chain(ev.hyp_laws_used.iter()) {
                            if !hyp_laws.contains(h) {
                                hyp_laws.push(h.clone());
                            }
                        }
                        let uses_hyp = a.uses_hyp || b.uses_hyp || ev.uses_hypothetical;
                        let (vpos, vneg) = if a.uses_hyp || b.uses_hyp {
                            let ve = eval_operator_bits(
                                kb,
                                op_id,
                                &[
                                    (&a.ver_pos, &a.ver_neg, a.conds),
                                    (&b.ver_pos, &b.ver_neg, b.conds),
                                ],
                                &axioms,
                            );
                            (ve.verified_pos, ve.verified_neg)
                        } else {
                            (ev.verified_pos, ev.verified_neg)
                        };
                        let rec = format!("{op_id}({}, {})", a.recipe, b.recipe);
                        record_witness(
                            &mut verified_map,
                            &mut hyp_map,
                            &ev.pos,
                            &ev.neg,
                            &vpos,
                            &vneg,
                            &rec,
                            cur_depth,
                            uses_hyp,
                            &hyp_laws,
                        );
                        if cur_depth < max_depth {
                            let sig = (ev.pos.clone(), ev.neg.clone(), ev.conds, uses_hyp);
                            if !pool_sigs.contains_key(&sig) {
                                pool_sigs.insert(sig, pool.len() + newly_added.len());
                                newly_added.push(PoolItem {
                                    recipe: rec,
                                    depth: cur_depth,
                                    pos: ev.pos,
                                    neg: ev.neg,
                                    ver_pos: vpos,
                                    ver_neg: vneg,
                                    conds: ev.conds,
                                    uses_hyp,
                                    hyp_laws,
                                });
                            }
                        }
                    }
                }
            }
        }
        pool.extend(newly_added);
    }

    // Build exclusion masks (`exclude_masks` + open-problem existence masks if requested)
    let mut excluded = Vec::new();
    for (p_str, n_str) in exclude_masks {
        if let (Some(p), Some(n)) = (
            parse_profile_mask(p_str, words)?,
            parse_profile_mask(n_str, words)?,
        ) {
            excluded.push((p, n));
        }
    }
    if exclude_open_problems {
        let idx_by_pi: HashMap<usize, usize> = prop_indices
            .iter()
            .enumerate()
            .map(|(bit, &pi)| (pi, bit))
            .collect();
        for op in &kb.kb.open_problems {
            if op.resolved.is_some() || op.facts.is_empty() {
                continue;
            }
            if op.kind != "existence" && op.kind != "projection" {
                continue;
            }
            let mut ep = vec![0; words];
            let mut en = vec![0; words];
            let mut all_in_slice = true;
            for (pname, val) in &op.facts {
                if let Some(&pi) = kb.prop_idx.get(pname) {
                    if let Some(&bit) = idx_by_pi.get(&pi) {
                        if *val {
                            set_bit(&mut ep, bit);
                        } else {
                            set_bit(&mut en, bit);
                        }
                    } else {
                        all_in_slice = false;
                        break;
                    }
                } else {
                    all_in_slice = false;
                    break;
                }
            }
            if all_in_slice {
                excluded.push((ep, en));
            }
        }
    }

    // Enumerate unwitnessed consistent profiles via fast watched-literal DPLL!
    let mut unwitnessed_count = 0usize;
    let mut unwitnessed_truncated = false;
    let mut unwitnessed_masks_hex = Vec::new();
    if enumerate_unwitnessed && max_unwitnessed > 0 {
        let mut witnessed_set: HashSet<Vec<u64>> =
            HashSet::with_capacity(verified_map.len() + hyp_map.len());
        witnessed_set.extend(verified_map.keys().cloned());
        witnessed_set.extend(hyp_map.keys().cloned());

        let mut enumerator = FastProfileEnumerator::new(
            kb,
            &axioms,
            prop_indices.clone(),
            excluded,
            witnessed_set,
            max_unwitnessed,
            deadline,
        );
        enumerator.run();
        unwitnessed_count = enumerator.total_unwitnessed;
        unwitnessed_truncated = enumerator.truncated;
        unwitnessed_masks_hex = enumerator
            .out_masks
            .into_iter()
            .map(|mask| words_to_hex(&mask))
            .collect();
    }

    let mut verified_witnessed: Vec<WitnessedProfileEntry> = verified_map.into_values().collect();
    verified_witnessed.sort_by(|a, b| a.depth.cmp(&b.depth).then(a.recipe.cmp(&b.recipe)));
    let mut hypothetical_witnessed: Vec<WitnessedProfileEntry> = hyp_map.into_values().collect();
    hypothetical_witnessed.sort_by(|a, b| a.depth.cmp(&b.depth).then(a.recipe.cmp(&b.recipe)));

    Ok(ProfileEnumerationReport {
        properties: prop_names,
        axioms: axiom_lits.to_vec(),
        verified_witnessed_count: verified_witnessed.len(),
        hypothetical_new_count: hypothetical_witnessed.len(),
        witnessed_truncated,
        partial_named_spaces,
        unwitnessed_count,
        unwitnessed_truncated,
        verified_witnessed,
        hypothetical_witnessed,
        unwitnessed_masks_hex,
        unique_arg_profiles: pool.len(),
        recipes_evaluated,
    })
}
