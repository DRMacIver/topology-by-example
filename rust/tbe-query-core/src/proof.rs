//! Structured Proof DAG with dual English and kernel-compilable Lean 4 renderers.
//!
//! Every leaf references a verified KB declaration (space fact, family value,
//! implication, transfer theorem, cardinal computation/rule/bridge, or relational lemma).
//! Emitted Lean proofs are direct, readable compositions of library declarations.

use crate::ast::{
    Atom, CardExpr, CmpOp, EmbedQuals, Formula, MapQuals, NatExpr, Quantifier, Sort, SpaceExpr,
};
use crate::cardinal::{ArithLaw, CardReason, CardTerm, CARD_FUNCS};
use crate::env::{ClauseLabel, Contradiction, PowerEquivKind};
use crate::kb::{CardinalRuleDef, KbIndex};
use crate::relation::{
    EmbedEdge, GivenMap, HomeoOrigin, MapDerivation, SpaceGuard, SurjEdge, CLOSED_DENSE,
};
use crate::parser::{
    subst_card_formula, subst_family_const_formula, subst_nat_formula, subst_space_formula,
};
use serde::{Deserialize, Serialize};
use std::collections::{BTreeSet, HashMap};

/// A structured proof tree for either `Φ` (Yes) or `¬Φ` (No).
#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(tag = "kind", rename_all = "snake_case")]
pub enum ProofNode {
    /// Trivial truth (`True.intro`).
    Trivial,
    /// Universal introduction (`intro x`).
    ForallIntro {
        var: String,
        sort: Sort,
        body: Box<ProofNode>,
    },
    /// Existential space witness (`refine ⟨T, inferInstance, ?_⟩`).
    ExistsSpace {
        var: String,
        witness: SpaceExpr,
        body: Box<ProofNode>,
    },
    /// Existential cardinal/ordinal witness.
    ExistsCard {
        var: String,
        witness: CardExpr,
        body: Box<ProofNode>,
    },
    /// Existential natural-number witness.
    ExistsNat {
        var: String,
        witness: NatExpr,
        body: Box<ProofNode>,
    },
    /// Existential constant-family witness (`ℕ → member` when `index_exp` is `None`, or
    /// `Quotient.out (exp : Cardinal.{0}) → member` when `index_exp` is `Some(exp)`).
    ExistsConstFamily {
        var: String,
        #[serde(default)]
        index_exp: Option<CardExpr>,
        member: SpaceExpr,
        prod: SpaceExpr,
        body: Box<ProofNode>,
    },
    /// Direct arbitrary-product preservation proof (e.g. Tychonoff's theorem `Pi.compactSpace`).
    FamilyProductPreservation {
        family: String,
        prop_id: String,
        english: String,
        lean_tactic: String,
        imports: Vec<String>,
    },
    /// Conjunction introduction (`⟨left, right⟩`).
    AndIntro { items: Vec<ProofNode> },
    /// Disjunction introduction (`Or.inl` / `Or.inr`).
    OrIntro {
        branch: usize,
        total: usize,
        inner: Box<ProofNode>,
    },
    /// Guarded disjunction / implication introduction (`intro h_guard; <inner>`):
    /// assumes the negation of all other branches into the context before proving `branch`.
    OrGuarded {
        branch: usize,
        total: usize,
        inner: Box<ProofNode>,
    },
    /// Establish local intermediate lemmas (registering typeclass instances via `let :=`) before `body`.
    WithLemmas {
        lemmas: Vec<LocalLemma>,
        body: Box<ProofNode>,
    },
    /// Direct atomic justification (verified space fact, relation witness, cardinal fact, family membership).
    DirectAtom {
        atom: String,
        english: String,
        lean_term: String,
        imports: Vec<String>,
        cited_theorems: Vec<String>,
        cited_spaces: Vec<String>,
    },
    /// Proof by contradiction from a minimal DPLL(T) UNSAT core (SAT + cardinals + relational transfers).
    ByContradiction {
        goal_desc: String,
        steps: Vec<ProofStep>,
        has_cardinal: bool,
        cited_theorems: Vec<String>,
        cited_spaces: Vec<String>,
        imports: Vec<String>,
    },
}

/// Local intermediate lemma proven before the main body (e.g. synthesizing typeclasses from a guard).
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct LocalLemma {
    pub formula: Formula,
    pub is_class: bool,
    pub proof: ProofNode,
}

/// One elementary step inside a `ByContradiction` derivation.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct ProofStep {
    pub english: String,
    /// Complete Lean 4 tactic lines establishing a local `have` fact for `tauto`/`order`.
    pub lean_lines: Vec<String>,
    pub theorem_id: Option<String>,
    pub space_id: Option<String>,
}

/// Rendered output bundle for a proof.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct RenderedProof {
    pub english: String,
    pub lean: String,
    pub cited_theorems: Vec<String>,
    pub cited_spaces: Vec<String>,
    pub witness_assignments: Vec<(String, String)>,
}

fn prop_lean_at(kb: &KbIndex, prop_id: &str, space_lean: &str, positive: bool) -> String {
    let base = kb
        .prop_idx
        .get(prop_id)
        .and_then(|&pi| kb.kb.properties[pi].lean.as_ref())
        .map(|tmpl| subst_x_lean(tmpl, space_lean))
        .unwrap_or_else(|| format!("{prop_id} ({space_lean})"));
    if positive {
        base
    } else {
        format!("¬({base})")
    }
}

fn cond_lean_at(kb: &KbIndex, cond_id: &str, space_lean: &str) -> String {
    kb.cond_idx
        .get(cond_id)
        .map(|&ci| subst_x_lean(&kb.kb.conditions[ci].lean, space_lean))
        .unwrap_or_else(|| format!("{cond_id} ({space_lean})"))
}

fn is_prop_class(kb: &KbIndex, prop_id: &str, positive: bool) -> bool {
    positive
        && kb
            .prop_idx
            .get(prop_id)
            .is_some_and(|&pi| kb.kb.properties[pi].is_class)
}

fn is_cond_class(kb: &KbIndex, cond_id: &str) -> bool {
    kb.cond_idx
        .get(cond_id)
        .is_some_and(|&ci| kb.kb.conditions[ci].is_class)
}

/// Emit Lean lines defining `_e : ({p_lean}) ≃ₜ ({e_lean})` for concrete power identities
/// (`X^0 ≃ₜ Unit`, `X^1 ≃ₜ X`, `X^2 ≃ₜ X × X`, `X^aleph_0 ≃ₜ (ℕ → X)`).
pub(crate) fn power_equiv_lean_lines(
    kind: PowerEquivKind,
    p_lean: &str,
    e_lean: &str,
    power_expr: &SpaceExpr,
    kb: &KbIndex,
) -> Vec<String> {
    let b_lean = match power_expr {
        SpaceExpr::Power { base, .. } => render_space_lean(base, kb),
        _ => e_lean.to_string(),
    };
    let exp_lean = match power_expr {
        SpaceExpr::Power { exp, .. } => render_card_lean(exp, kb),
        _ => "0".to_string(),
    };
    match kind {
        PowerEquivKind::ZeroToUnit => vec![
            format!(
                "haveI : IsEmpty (Quotient.out ({exp_lean})) := Cardinal.mk_eq_zero_iff.mp (by rw [Cardinal.mk_out])"
            ),
            format!("let _e : ({p_lean}) ≃ₜ ({e_lean}) := Homeomorph.homeomorphOfUnique ({p_lean}) ({e_lean})"),
        ],
        PowerEquivKind::OneToBase => vec![
            format!(
                "have _ei : Quotient.out ({exp_lean}) ≃ Unit := (Cardinal.eq.mp (by simp [Cardinal.mk_out])).some"
            ),
            format!(
                "let _e : ({p_lean}) ≃ₜ ({e_lean}) := (Homeomorph.piCongrLeft (Y := fun _ => ({b_lean})) _ei).trans (Homeomorph.funUnique Unit ({b_lean}))"
            ),
        ],
        PowerEquivKind::TwoToProd => vec![
            format!(
                "have _ei : Quotient.out ({exp_lean}) ≃ Fin 2 := (Cardinal.eq.mp (by simp [Cardinal.mk_out])).some"
            ),
            format!(
                "let _e : ({p_lean}) ≃ₜ ({e_lean}) := (Homeomorph.piCongrLeft (Y := fun _ => ({b_lean})) _ei).trans (Homeomorph.piFinTwo (fun _ => ({b_lean})))"
            ),
        ],
        PowerEquivKind::Aleph0ToCountablePower => vec![
            format!(
                "have _ei : Quotient.out ({exp_lean}) ≃ ℕ := (Cardinal.eq.mp (by simp [Cardinal.mk_out])).some"
            ),
            format!(
                "let _e : ({p_lean}) ≃ₜ ({e_lean}) := Homeomorph.piCongrLeft (Y := fun _ => ({b_lean})) _ei"
            ),
        ],
    }
}

fn concrete_card_ne_zero_lean(exp: &CardExpr) -> Option<String> {
    match exp {
        CardExpr::Nat { value } if *value >= 1 => Some("by norm_num".to_string()),
        CardExpr::Const { id } if id == "one" => Some("one_ne_zero".to_string()),
        CardExpr::Const { id } if id == "aleph0" => Some("Cardinal.aleph0_ne_zero".to_string()),
        CardExpr::Const { id } if matches!(id.as_str(), "aleph1" | "aleph2" | "alephOmega") => {
            Some("ne_of_gt (Cardinal.aleph_pos _)".to_string())
        }
        CardExpr::Const { id } if id == "c" => Some("ne_of_gt Cardinal.continuum_pos".to_string()),
        _ => None,
    }
}

/// Defining modules for the closed standard bounds used in cardinal.rs.
fn standard_bound_module(lean: &str) -> Option<&'static str> {
    let name = lean.strip_prefix("TopologyByExample.Cardinals.Standard.")?;
    Some(match name {
        "aleph_one_le_boundingStar" | "boundingStar_le_dominatingNumber"
        | "continuum_lt_dominatingReal" | "dominatingReal_le_power" => "StandardFanReduction",
        "dominating_le_densityZeroCof" | "densityZeroCof_le_continuum" => "LeafBundle002",
        "aleph_one_le_ordinalFanCof" | "ordinalFanCof_le_power_one" => "TinyBundle001",
        "aleph_one_le_cofContinuum" => "TinyBundle005",
        "aleph_one_le_logPower" | "logPower_le_continuum"
        | "aleph_one_le_hyperCharacter" | "hyperCharacter_le_continuum" => "TinyBundle008",
        "aleph_one_le_sepCountable" | "sepCountable_le_continuum" => "LeafBundle003",
        "aleph_two_le_dominatingOne" | "dominatingOne_le_power_aleph_one" => "StandardDominatingOne",
        "aleph_two_le_uniformCharacter" | "uniformCharacter_le_powerOne" => "StandardStoneUniform",
        _ => return None,
    })
}

/// Build a `ProofNode::ByContradiction` from a DPLL(T) `Contradiction`.
pub fn proof_from_contradiction(
    goal_desc: String,
    c: &Contradiction,
    kb: &KbIndex,
) -> ProofNode {
    let mut steps = Vec::new();
    let mut cited_theorems = BTreeSet::new();
    let mut cited_spaces = BTreeSet::new();
    let mut imports = BTreeSet::new();
    let mut step_counter = 0usize;

    let tr_by_id: HashMap<&str, usize> = kb
        .kb
        .transfers
        .iter()
        .enumerate()
        .map(|(i, t)| (t.id.as_str(), i))
        .collect();

    for label in &c.labels {
        match label {
            ClauseLabel::Implication { space, imp_idx } => {
                let th = &kb.kb.implications[*imp_idx];
                let theorem_id = &th.id;
                let name = &th.name;
                let fallback_expr = SpaceExpr::Var {
                    name: format!("X{space}"),
                };
                let space_expr = c.space_exprs.get(*space).unwrap_or(&fallback_expr);
                cited_theorems.insert(theorem_id.clone());
                let sp_lean = render_space_lean(space_expr, kb);
                collect_space_imports(space_expr, kb, &mut imports);

                let mut lean_lines = Vec::new();
                {
                    for m in &th.lean_modules {
                        imports.insert(m.clone());
                    }
                    for (p, _) in &th.hypotheses {
                        if let Some(&pi) = kb.prop_idx.get(p) {
                            imports.extend(kb.kb.properties[pi].lean_modules.iter().cloned());
                        }
                    }
                    if let Some((cp, _)) = &th.conclusion {
                        if let Some(&pi) = kb.prop_idx.get(cp) {
                            imports.extend(kb.kb.properties[pi].lean_modules.iter().cloned());
                        }
                    }
                    for cid in &th.conditions {
                        if let Some(&ci) = kb.cond_idx.get(cid) {
                            imports.extend(kb.kb.conditions[ci].lean_modules.iter().cloned());
                        }
                    }

                    let mut arrow_parts = Vec::new();
                    let mut intro_names = Vec::new();
                    let mut let_insts = Vec::new();

                    for (i, ax) in th.axioms.iter().enumerate() {
                        let an = format!("a{}", i + 1);
                        arrow_parts.push(format!("({})", render_axiom_lit_lean(ax, kb)));
                        intro_names.push(an);
                    }
                    for (i, (p, pos)) in th.hypotheses.iter().enumerate() {
                        let hn = format!("h{}", i + 1);
                        arrow_parts.push(format!("({})", prop_lean_at(kb, p, "X", *pos)));
                        intro_names.push(hn.clone());
                        if is_prop_class(kb, p, *pos) {
                            let_insts.push(hn);
                        }
                    }
                    for (i, cid) in th.conditions.iter().enumerate() {
                        let cn = format!("c{}", i + 1);
                        arrow_parts.push(format!("({})", cond_lean_at(kb, cid, "X")));
                        intro_names.push(cn.clone());
                        if is_cond_class(kb, cid) {
                            let_insts.push(cn);
                        }
                    }
                    let concl_x = match &th.conclusion {
                        Some((cp, cpos)) => prop_lean_at(kb, cp, "X", *cpos),
                        None => "False".to_string(),
                    };
                    arrow_parts.push(format!("({concl_x})"));

                    let expr = th
                        .lean_expr
                        .as_deref()
                        .or(th.lean.as_deref())
                        .unwrap_or("inferInstance");
                    let expr = if expr == "instance" { "inferInstance" } else { expr };

                    let k = step_counter;
                    step_counter += 1;
                    lean_lines.push(format!(
                        "have _imp_gen{k} : ∀ (X : Type _) [TopologicalSpace X], {} := by",
                        arrow_parts.join(" → ")
                    ));
                    // Catalogue proof terms can name the topology explicitly as `t`.
                    lean_lines.push(format!("  intro X t {}", intro_names.join(" ")));
                    for li in &let_insts {
                        lean_lines.push(format!("  let := {li}"));
                    }
                    lean_lines.push(format!("  exact ({expr} : {concl_x})"));
                    lean_lines.push(format!("have _imp{k} := @_imp_gen{k} ({sp_lean}) inferInstance"));
                    lean_lines.push(format!("clear _imp_gen{k}"));
                }

                steps.push(ProofStep {
                    english: format!("By theorem \"{name}\" (`{theorem_id}`)."),
                    lean_lines,
                    theorem_id: Some(theorem_id.clone()),
                    space_id: None,
                });
            }
            ClauseLabel::Transfer {
                result_expr,
                arg_exprs,
                theorem_id,
                name,
                operator,
                ..
            } => {
                cited_theorems.insert(theorem_id.clone());
                collect_space_imports(result_expr, kb, &mut imports);
                for ae in arg_exprs {
                    collect_space_imports(ae, kb, &mut imports);
                }
                let mut lean_lines = Vec::new();
                let mut is_hypothetical = false;
                if let Some(&ti) = tr_by_id.get(theorem_id.as_str()) {
                    let th = &kb.kb.transfers[ti];
                    is_hypothetical = th.hypothetical;
                    for m in &th.lean_modules {
                        imports.insert(m.clone());
                    }
                    if is_hypothetical {
                        lean_lines.push(format!(
                            "-- HYPOTHETICAL transfer law `{theorem_id}` (not formalised in Lean)"
                        ));
                    } else if let Some(&oi) = kb.op_idx.get(operator) {
                        let op = &kb.kb.operators[oi];
                        imports.extend(op.lean_modules.iter().cloned());
                        if let Some(ref op_tmpl) = op.lean {
                            let arg_names: Vec<String> = match op.arity {
                                1 => vec!["X".to_string()],
                                2 => vec!["X".to_string(), "Y".to_string()],
                                n => (1..=n).map(|i| format!("X{i}")).collect(),
                            };
                            let default_arg = arg_names.first().map(|s| s.as_str()).unwrap_or("X");
                            let mut res_tmpl = op_tmpl.clone();
                            for (i, an) in arg_names.iter().enumerate() {
                                res_tmpl = res_tmpl.replace(&format!("{{arg{}}}", i + 1), an);
                            }
                            let binders: Vec<String> = arg_names
                                .iter()
                                .map(|a| format!("({a} : Type _) [TopologicalSpace {a}]"))
                                .collect();
                            let mut cond_parts = Vec::new();
                            let mut cond_names = Vec::new();
                            let mut cond_insts = Vec::new();
                            for (i, (role, cid)) in th.conditions.iter().enumerate() {
                                let target_v = if role == "result" {
                                    res_tmpl.as_str()
                                } else if let Some(rest) = role.strip_prefix("arg") {
                                    let idx = rest.parse::<usize>().unwrap_or(1).saturating_sub(1);
                                    arg_names.get(idx).map(|s| s.as_str()).unwrap_or(default_arg)
                                } else {
                                    default_arg
                                };
                                let cn = format!("c{}", i + 1);
                                cond_parts.push(format!("({})", cond_lean_at(kb, cid, target_v)));
                                cond_names.push(cn.clone());
                                if is_cond_class(kb, cid) {
                                    cond_insts.push(cn);
                                }
                            }
                            let mut ax_parts = Vec::new();
                            let mut ax_names = Vec::new();
                            for (i, ax) in th.axioms.iter().enumerate() {
                                ax_parts.push(format!("({})", render_axiom_lit_lean(ax, kb)));
                                ax_names.push(format!("a{}", i + 1));
                            }
                            let proof_expr = th
                                .lean_expr
                                .as_deref()
                                .or(th.lean.as_deref())
                                .unwrap_or("inferInstance");
                            let proof_expr = if proof_expr == "instance" {
                                "inferInstance"
                            } else {
                                proof_expr
                            };

                            let body_prop = match th.rule.as_deref() {
                                Some("iff-all") => {
                                    let p = th.rule_property.as_deref().unwrap_or("");
                                    let rhs = arg_names
                                        .iter()
                                        .map(|a| format!("({})", prop_lean_at(kb, p, a, true)))
                                        .collect::<Vec<_>>()
                                        .join(" ∧ ");
                                    format!("({}) ↔ ({rhs})", prop_lean_at(kb, p, &res_tmpl, true))
                                }
                                Some("all-implies") => {
                                    let p = th.rule_property.as_deref().unwrap_or("");
                                    let lhs = arg_names
                                        .iter()
                                        .map(|a| format!("({})", prop_lean_at(kb, p, a, true)))
                                        .collect::<Vec<_>>()
                                        .join(" → ");
                                    format!("{lhs} → ({})", prop_lean_at(kb, p, &res_tmpl, true))
                                }
                                _ => {
                                    let mut parts = Vec::new();
                                    for cl in &th.clauses {
                                        let mut negs = Vec::new();
                                        let mut poss = Vec::new();
                                        for lit in &cl.literals {
                                            let tv = if lit.role == "result" {
                                                res_tmpl.as_str()
                                            } else if let Some(rest) = lit.role.strip_prefix("arg") {
                                                let idx = rest.parse::<usize>().unwrap_or(1).saturating_sub(1);
                                                arg_names.get(idx).map(|s| s.as_str()).unwrap_or(default_arg)
                                            } else {
                                                default_arg
                                            };
                                            if lit.positive {
                                                poss.push(format!("({})", prop_lean_at(kb, &lit.property, tv, true)));
                                            } else {
                                                negs.push(format!("({})", prop_lean_at(kb, &lit.property, tv, true)));
                                            }
                                        }
                                        let concl = if poss.is_empty() {
                                            "False".to_string()
                                        } else {
                                            poss.join(" ∨ ")
                                        };
                                        negs.push(concl);
                                        parts.push(format!("({})", negs.join(" → ")));
                                    }
                                    parts.join(" ∧ ")
                                }
                            };

                            let mut prefix_parts = ax_parts;
                            prefix_parts.extend(cond_parts);
                            let full_ty = if prefix_parts.is_empty() {
                                body_prop.clone()
                            } else {
                                format!("{} → ({body_prop})", prefix_parts.join(" → "))
                            };
                            let k = step_counter;
                            step_counter += 1;
                            let mut intros: Vec<String> = Vec::new();
                            for a in &arg_names {
                                intros.push(a.clone());
                                intros.push("_".to_string());
                            }
                            intros.extend(ax_names.iter().cloned());
                            intros.extend(cond_names.iter().cloned());
                            lean_lines.push(format!(
                                "have _tr_gen{k} : ∀ {}, {} := by",
                                binders.join(" "),
                                full_ty
                            ));
                            lean_lines.push(format!("  intro {}", intros.join(" ")));
                            for ci in &cond_insts {
                                lean_lines.push(format!("  let := {ci}"));
                            }
                            if th.rule.as_deref() == Some("all-implies") {
                                let p = th.rule_property.as_deref().unwrap_or("");
                                let hnames: Vec<String> =
                                    (1..=op.arity).map(|i| format!("h{i}")).collect();
                                lean_lines.push(format!("  intro {}", hnames.join(" ")));
                                if is_prop_class(kb, p, true) {
                                    for hn in &hnames {
                                        lean_lines.push(format!("  let := {hn}"));
                                    }
                                }
                            }
                            lean_lines.push(format!("  exact {proof_expr}"));
                            let mut app = format!("@_tr_gen{k}");
                            for ae in arg_exprs {
                                app.push_str(&format!(" ({}) inferInstance", render_space_lean(ae, kb)));
                            }
                            lean_lines.push(format!("have _tr{k} := {app}"));
                            lean_lines.push(format!("clear _tr_gen{k}"));

                            // If forward_lean_expr exists (for `iff-all` with side conditions), also emit unconditional forward direction!
                            if let (Some("iff-all"), Some(fwd)) =
                                (th.rule.as_deref(), th.forward_lean_expr.as_deref())
                            {
                                let p = th.rule_property.as_deref().unwrap_or("");
                                let lhs = arg_names
                                    .iter()
                                    .map(|a| format!("({})", prop_lean_at(kb, p, a, true)))
                                    .collect::<Vec<_>>()
                                    .join(" → ");
                                let fty = format!("{lhs} → ({})", prop_lean_at(kb, p, &res_tmpl, true));
                                let hnames: Vec<String> =
                                    (1..=op.arity).map(|i| format!("h{i}")).collect();
                                lean_lines.push(format!(
                                    "have _tr_fwd_gen{k} : ∀ {}, {} := by",
                                    binders.join(" "),
                                    fty
                                ));
                                let mut fintros = Vec::new();
                                for a in &arg_names {
                                    fintros.push(a.clone());
                                    fintros.push("_".to_string());
                                }
                                fintros.extend(hnames.iter().cloned());
                                lean_lines.push(format!("  intro {}", fintros.join(" ")));
                                if is_prop_class(kb, p, true) {
                                    for hn in &hnames {
                                        lean_lines.push(format!("  let := {hn}"));
                                    }
                                }
                                lean_lines.push(format!("  exact {fwd}"));
                                let mut fapp = format!("@_tr_fwd_gen{k}");
                                for ae in arg_exprs {
                                    fapp.push_str(&format!(" ({}) inferInstance", render_space_lean(ae, kb)));
                                }
                                lean_lines.push(format!("have _tr_fwd{k} := {fapp}"));
                                lean_lines.push(format!("clear _tr_fwd_gen{k}"));
                            }
                        }
                    }
                }
                steps.push(ProofStep {
                    english: if is_hypothetical {
                        format!(
                            "[HYPOTHETICAL] By temporary `{operator}` transfer law \"{name}\" (`{theorem_id}`)."
                        )
                    } else {
                        format!("By `{operator}` transfer theorem \"{name}\" (`{theorem_id}`).")
                    },
                    lean_lines,
                    theorem_id: Some(theorem_id.clone()),
                    space_id: None,
                });
            }
            ClauseLabel::SpaceFact {
                space_expr,
                space_id,
                prop_id,
                value,
                lean,
                ..
            } => {
                cited_spaces.insert(space_id.clone());
                collect_space_imports(space_expr, kb, &mut imports);
                if let Some(&pi) = kb.prop_idx.get(prop_id) {
                    imports.extend(kb.kb.properties[pi].lean_modules.iter().cloned());
                }
                if let Some(&si) = kb.space_idx.get(space_id) {
                    let sp = &kb.kb.spaces[si];
                    imports.extend(sp.lean_modules.iter().cloned());
                    if let Some(ref m) = sp.lean_module {
                        imports.insert(m.clone());
                    }
                }
                let sp_lean = render_space_lean(space_expr, kb);
                let pred = property_phrase(kb, prop_id, *value);
                let sp_name = space_subject(kb, space_id);
                let expr = lean.as_deref().unwrap_or("inferInstance");
                let expr = if expr == "instance" { "inferInstance" } else { expr };
                let k = step_counter;
                step_counter += 1;
                let lean_lines = vec![format!(
                    "have _fact{k} : {} := {expr}",
                    prop_lean_at(kb, prop_id, &sp_lean, *value)
                )];
                steps.push(ProofStep {
                    english: format!("{sp_name} {pred}."),
                    lean_lines,
                    theorem_id: None,
                    space_id: Some(space_id.clone()),
                });
            }
            ClauseLabel::SpaceCondition {
                space_expr,
                space_id,
                cond_id,
                lean,
                ..
            } => {
                cited_spaces.insert(space_id.clone());
                collect_space_imports(space_expr, kb, &mut imports);
                if let Some(&ci) = kb.cond_idx.get(cond_id) {
                    imports.extend(kb.kb.conditions[ci].lean_modules.iter().cloned());
                }
                let sp_lean = render_space_lean(space_expr, kb);
                let expr = lean.as_deref().unwrap_or("inferInstance");
                let expr = if expr == "instance" { "inferInstance" } else { expr };
                let k = step_counter;
                step_counter += 1;
                steps.push(ProofStep {
                    english: format!(
                        "{} satisfies side condition `{cond_id}`.",
                        space_subject(kb, space_id)
                    ),
                    lean_lines: vec![format!(
                        "have _cond{k} : {} := {expr}",
                        cond_lean_at(kb, cond_id, &sp_lean)
                    )],
                    theorem_id: None,
                    space_id: Some(space_id.clone()),
                });
            }
            ClauseLabel::ConditionImpliedBy {
                space_expr,
                cond_id,
                prop_id,
                positive,
                ..
            } => {
                collect_space_imports(space_expr, kb, &mut imports);
                if let Some(&ci) = kb.cond_idx.get(cond_id) {
                    let cond = &kb.kb.conditions[ci];
                    imports.extend(cond.lean_modules.iter().cloned());
                    let sp_lean = render_space_lean(space_expr, kb);
                    let k = step_counter;
                    step_counter += 1;
                    let mut lean_lines = Vec::new();
                    if prop_id == "empty-space-property" && !*positive && cond_id == "nonempty" {
                        lean_lines.push(format!(
                            "have _cimp{k} : ({}) → ({}) := not_isEmpty_iff.mp",
                            prop_lean_at(kb, prop_id, &sp_lean, *positive),
                            cond_lean_at(kb, cond_id, &sp_lean)
                        ));
                    } else if let Some(ref pterm) = cond.implied_by_proof {
                        lean_lines.push(format!(
                            "have _cimp{k} : ({}) → ({}) := by",
                            prop_lean_at(kb, prop_id, &sp_lean, *positive),
                            cond_lean_at(kb, cond_id, &sp_lean)
                        ));
                        if pterm.trim_start().starts_with("fun ") {
                            lean_lines.push(format!("  exact ({pterm})"));
                        } else {
                            lean_lines.push("  intro h1".to_string());
                            if is_prop_class(kb, prop_id, *positive) {
                                lean_lines.push("  let := h1".to_string());
                            }
                            lean_lines.push(format!("  exact ({pterm})"));
                        }
                    }
                    steps.push(ProofStep {
                        english: format!(
                            "Property `{}{prop_id}` implies side condition `{cond_id}`.",
                            if *positive { "" } else { "~" }
                        ),
                        lean_lines,
                        theorem_id: None,
                        space_id: None,
                    });
                }
            }
            ClauseLabel::FamilyValue {
                space_expr,
                family_id,
                prop_id,
                value,
                lean,
                ..
            } => {
                let sp_lean = render_space_lean(space_expr, kb);
                let pred = property_phrase(kb, prop_id, *value);
                let expr = lean.as_deref().unwrap_or("inferInstance");
                let expr = if expr == "instance" { "inferInstance" } else { expr };
                let k = step_counter;
                step_counter += 1;
                steps.push(ProofStep {
                    english: format!("Every space in family `{family_id}` {pred}."),
                    lean_lines: vec![format!(
                        "have _fam{k} : {} := {expr}",
                        prop_lean_at(kb, prop_id, &sp_lean, *value)
                    )],
                    theorem_id: None,
                    space_id: None,
                });
            }
            ClauseLabel::RelationalTransfer {
                source_expr,
                target_expr,
                relation,
                edge_embed_quals,
                edge_map_quals,
                req_embed_quals,
                transfer_id,
                premise_prop,
                conclusion_prop,
                parts,
                guards,
                derive_closed,
                lean_term,
                lean_module,
                ..
            } => {
                if !lean_module.is_empty() {
                    imports.insert(lean_module.clone());
                }
                collect_space_imports(source_expr, kb, &mut imports);
                collect_space_imports(target_expr, kb, &mut imports);
                if let Some(&pi) = kb.prop_idx.get(premise_prop) {
                    imports.extend(kb.kb.properties[pi].lean_modules.iter().cloned());
                }
                if let Some(&pi) = kb.prop_idx.get(conclusion_prop) {
                    imports.extend(kb.kb.properties[pi].lean_modules.iter().cloned());
                }
                for (_, gp, _) in guards {
                    if let Some(&pi) = kb.prop_idx.get(gp) {
                        imports.extend(kb.kb.properties[pi].lean_modules.iter().cloned());
                    }
                }

                let s_lean = render_space_lean(source_expr, kb);
                let t_lean = render_space_lean(target_expr, kb);
                let mut guard_sig = String::new();
                let mut guard_binders = String::new();
                let mut guard_lets = Vec::new();
                for (gi, (role, gp, gpos)) in guards.iter().enumerate() {
                    let sp_l = if role == "source" { &s_lean } else { &t_lean };
                    guard_sig.push_str(&format!("({}) → ", prop_lean_at(kb, gp, sp_l, *gpos)));
                    guard_binders.push_str(&format!(" hg{gi}"));
                    if is_prop_class(kb, gp, *gpos) {
                        guard_lets.push(format!("  let := hg{gi}"));
                    }
                }
                let k = step_counter;
                step_counter += 1;
                let mut lean_lines =
                    map_steps(&k.to_string(), relation, parts, (*edge_embed_quals, *edge_map_quals), &c.space_exprs, kb, &mut imports);
                if relation == "embeds" {
                    let edge_pred = embed_quals_lean(*edge_embed_quals);
                    lean_lines.push(format!(
                        "have _rel{k} : (∃ f : ({s_lean}) → ({t_lean}), {edge_pred}) → ({}) → {guard_sig}({}) := by",
                        prop_lean_at(kb, premise_prop, &t_lean, true),
                        prop_lean_at(kb, conclusion_prop, &s_lean, true)
                    ));
                    match (edge_embed_quals.closed, edge_embed_quals.open, edge_embed_quals.dense) {
                        (true, true, false) => {
                            lean_lines.push(format!("  rintro ⟨f, hf_c, hf_o⟩ hp{guard_binders}"));
                            if req_embed_quals.closed {
                                lean_lines.push("  have hf := hf_c".to_string());
                            } else if req_embed_quals.open {
                                lean_lines.push("  have hf := hf_o".to_string());
                            } else {
                                lean_lines.push("  have hf := hf_c.isEmbedding".to_string());
                            }
                        }
                        (true, true, true) => {
                            lean_lines.push(format!(
                                "  rintro ⟨f, hf_c, hf_o, hdense⟩ hp{guard_binders}"
                            ));
                            if req_embed_quals.closed {
                                lean_lines.push("  have hf := hf_c".to_string());
                            } else if req_embed_quals.open {
                                lean_lines.push("  have hf := hf_o".to_string());
                            } else {
                                lean_lines.push("  have hf := hf_c.isEmbedding".to_string());
                            }
                        }
                        (false, true, true) => {
                            lean_lines.push(format!("  rintro ⟨f, hf_o, hdense⟩ hp{guard_binders}"));
                            if req_embed_quals.open {
                                lean_lines.push("  have hf := hf_o".to_string());
                            } else {
                                lean_lines.push("  have hf := hf_o.isEmbedding".to_string());
                            }
                        }
                        (true, false, true) => {
                            lean_lines.push(format!("  rintro ⟨f, hf_c, hdense⟩ hp{guard_binders}"));
                            if req_embed_quals.closed {
                                lean_lines.push("  have hf := hf_c".to_string());
                            } else {
                                lean_lines.push("  have hf := hf_c.isEmbedding".to_string());
                            }
                        }
                        (false, false, true) => {
                            lean_lines.push(format!("  rintro ⟨f, hf, hdense⟩ hp{guard_binders}"));
                        }
                        _ => {
                            lean_lines.push(format!("  rintro ⟨f, hf⟩ hp{guard_binders}"));
                            if (edge_embed_quals.closed || edge_embed_quals.open)
                                && req_embed_quals.is_bare()
                            {
                                lean_lines.push("  have hf := hf.isEmbedding".to_string());
                            }
                        }
                    }
                    if is_prop_class(kb, premise_prop, true) {
                        lean_lines.push("  let := hp".to_string());
                    }
                    lean_lines.extend(guard_lets);
                    if *derive_closed {
                        lean_lines.push(DERIVE_CLOSED_EMBEDDING.to_string());
                    }
                    lean_lines.push(format!("  exact {lean_term}"));
                } else {
                    let edge_pred = map_quals_lean(*edge_map_quals);
                    lean_lines.push(format!(
                        "have _rel{k} : (∃ f : ({s_lean}) → ({t_lean}), {edge_pred}) → ({}) → {guard_sig}({}) := by",
                        prop_lean_at(kb, premise_prop, &s_lean, true),
                        prop_lean_at(kb, conclusion_prop, &t_lean, true)
                    ));
                    let mq = edge_map_quals.close();
                    if mq.perfect || mq.proper {
                        lean_lines
                            .push(format!("  rintro ⟨f, hf, hclosed, hsurj, _⟩ hp{guard_binders}"));
                        if lean_term.contains("hq") {
                            lean_lines.push(
                                "  have hq : Topology.IsQuotientMap f := hclosed.isQuotientMap hf hsurj"
                                    .to_string(),
                            );
                        }
                    } else if mq.cell_like || mq.monotone || mq.finite_to_one || mq.light {
                        lean_lines.push(format!("  rintro ⟨f, hf, hsurj, _⟩ hp{guard_binders}"));
                    } else if mq.open && mq.closed {
                        lean_lines.push(format!(
                            "  rintro ⟨f, hf, hopen, hclosed, hsurj⟩ hp{guard_binders}"
                        ));
                        if lean_term.contains("hq") {
                            lean_lines.push(
                                "  have hq : Topology.IsQuotientMap f := hopen.isQuotientMap hf hsurj"
                                    .to_string(),
                            );
                        }
                    } else if mq.open {
                        lean_lines.push(format!("  rintro ⟨f, hf, hopen, hsurj⟩ hp{guard_binders}"));
                        if lean_term.contains("hq") {
                            lean_lines.push(
                                "  have hq : Topology.IsQuotientMap f := hopen.isQuotientMap hf hsurj"
                                    .to_string(),
                            );
                        }
                    } else if mq.closed {
                        lean_lines
                            .push(format!("  rintro ⟨f, hf, hclosed, hsurj⟩ hp{guard_binders}"));
                        if lean_term.contains("hq") {
                            lean_lines.push(
                                "  have hq : Topology.IsQuotientMap f := hclosed.isQuotientMap hf hsurj"
                                    .to_string(),
                            );
                        }
                    } else if mq.quotient {
                        lean_lines.push(format!("  rintro ⟨f, hq⟩ hp{guard_binders}"));
                        lean_lines.push("  have hf := hq.continuous".to_string());
                        lean_lines.push("  have hsurj := hq.surjective".to_string());
                    } else {
                        lean_lines.push(format!("  rintro ⟨f, hf, hsurj⟩ hp{guard_binders}"));
                    }
                    if is_prop_class(kb, premise_prop, true) {
                        lean_lines.push("  let := hp".to_string());
                    }
                    lean_lines.extend(guard_lets);
                    if *derive_closed {
                        lean_lines.extend(derive_closed_map_lines(lean_term));
                    }
                    lean_lines.push(format!("  exact {lean_term}"));
                }
                steps.push(ProofStep {
                    english: format!(
                        "By relational transfer `{transfer_id}` (`{premise_prop}` transfers to `{conclusion_prop}`)."
                    ),
                    lean_lines,
                    theorem_id: None,
                    space_id: None,
                });
            }
            ClauseLabel::HomeoInvariance {
                left_expr,
                right_expr,
                prop_id,
                lean_invariant,
                origin,
                ..
            } => {
                collect_space_imports(left_expr, kb, &mut imports);
                collect_space_imports(right_expr, kb, &mut imports);
                if let Some(&pi) = kb.prop_idx.get(prop_id) {
                    imports.extend(kb.kb.properties[pi].lean_modules.iter().cloned());
                }
                let l_lean = render_space_lean(left_expr, kb);
                let r_lean = render_space_lean(right_expr, kb);
                let k = step_counter;
                step_counter += 1;
                let mut lean_lines = homeo_steps(&k.to_string(), origin, &c.space_exprs, kb, &mut imports);
                lean_lines.extend([
                    format!(
                        "have _inv{k} : Nonempty (({l_lean}) ≃ₜ ({r_lean})) → ({}) → ({}) := by",
                        prop_lean_at(kb, prop_id, &l_lean, true),
                        prop_lean_at(kb, prop_id, &r_lean, true)
                    ),
                    format!("  rintro ⟨e⟩ hp; exact ({lean_invariant} e).mp hp"),
                    format!(
                        "have _inv_symm{k} : Nonempty (({r_lean}) ≃ₜ ({l_lean})) → ({}) → ({}) := by",
                        prop_lean_at(kb, prop_id, &l_lean, true),
                        prop_lean_at(kb, prop_id, &r_lean, true)
                    ),
                    format!("  rintro ⟨e⟩ hp; exact ({lean_invariant} e.symm).mp hp"),
                ]);
                steps.push(ProofStep {
                    english: format!("Property `{prop_id}` is invariant under homeomorphism."),
                    lean_lines,
                    theorem_id: None,
                    space_id: None,
                });
            }
            ClauseLabel::PowerPreservation {
                base_expr,
                power_expr,
                prop_id,
                lean_tactic,
                english: eng,
            } => {
                collect_space_imports(base_expr, kb, &mut imports);
                collect_space_imports(power_expr, kb, &mut imports);
                if let Some(&pi) = kb.prop_idx.get(prop_id) {
                    imports.extend(kb.kb.properties[pi].lean_modules.iter().cloned());
                }
                let b_lean = render_space_lean(base_expr, kb);
                let p_lean = render_space_lean(power_expr, kb);
                let k = step_counter;
                step_counter += 1;
                let mut lean_lines = vec![format!(
                    "have _pp{k} : ({}) → ({}) := by",
                    prop_lean_at(kb, prop_id, &b_lean, true),
                    prop_lean_at(kb, prop_id, &p_lean, true)
                )];
                lean_lines.push("  intro hp".to_string());
                if is_prop_class(kb, prop_id, true) {
                    lean_lines.push("  let := hp".to_string());
                }
                lean_lines.push(format!("  {lean_tactic}"));
                steps.push(ProofStep {
                    english: format!("{eng}."),
                    lean_lines,
                    theorem_id: None,
                    space_id: None,
                });
            }
            ClauseLabel::PowerStructuralEquiv {
                power_expr,
                equiv_expr,
                prop_id,
                forward,
                lean_invariant,
                equiv_kind,
            } => {
                collect_space_imports(power_expr, kb, &mut imports);
                collect_space_imports(equiv_expr, kb, &mut imports);
                if let Some(&pi) = kb.prop_idx.get(prop_id) {
                    imports.extend(kb.kb.properties[pi].lean_modules.iter().cloned());
                }
                let p_lean = render_space_lean(power_expr, kb);
                let e_lean = render_space_lean(equiv_expr, kb);
                let (src_lean, dst_lean, dir_fn) = if *forward {
                    (&p_lean, &e_lean, "mp")
                } else {
                    (&e_lean, &p_lean, "mpr")
                };
                let k = step_counter;
                step_counter += 1;
                let mut lean_lines = vec![format!(
                    "have _peq{k} : ({}) → ({}) := by",
                    prop_lean_at(kb, prop_id, src_lean, true),
                    prop_lean_at(kb, prop_id, dst_lean, true)
                )];
                lean_lines.push("  intro hp".to_string());
                for line in power_equiv_lean_lines(*equiv_kind, &p_lean, &e_lean, power_expr, kb) {
                    lean_lines.push(format!("  {line}"));
                }
                lean_lines.push(format!("  exact ({lean_invariant} _e).{dir_fn} hp"));
                let eng = match equiv_kind {
                    PowerEquivKind::ZeroToUnit => format!(
                        "{} is homeomorphic to the one-point space, preserving `{prop_id}`.",
                        render_space_english(power_expr, kb)
                    ),
                    PowerEquivKind::OneToBase => format!(
                        "{} is homeomorphic to {}, preserving `{prop_id}`.",
                        render_space_english(power_expr, kb),
                        render_space_english(equiv_expr, kb)
                    ),
                    PowerEquivKind::TwoToProd => format!(
                        "{} is homeomorphic to the binary square {}, preserving `{prop_id}`.",
                        render_space_english(power_expr, kb),
                        render_space_english(equiv_expr, kb)
                    ),
                    PowerEquivKind::Aleph0ToCountablePower => format!(
                        "{} is homeomorphic to the countable power {}, preserving `{prop_id}`.",
                        render_space_english(power_expr, kb),
                        render_space_english(equiv_expr, kb)
                    ),
                };
                steps.push(ProofStep {
                    english: eng,
                    lean_lines,
                    theorem_id: None,
                    space_id: None,
                });
            }
            ClauseLabel::PowerNonzeroReflection {
                base_expr,
                power_expr,
                exp,
                relation,
                premise_prop,
                conclusion_prop,
                lean_term,
                lean_module,
            } => {
                collect_space_imports(base_expr, kb, &mut imports);
                collect_space_imports(power_expr, kb, &mut imports);
                collect_card_imports(exp, kb, &mut imports);
                if !lean_module.is_empty() {
                    imports.insert(lean_module.clone());
                }
                if let Some(&pi) = kb.prop_idx.get(premise_prop) {
                    imports.extend(kb.kb.properties[pi].lean_modules.iter().cloned());
                }
                if let Some(&pi) = kb.prop_idx.get(conclusion_prop) {
                    imports.extend(kb.kb.properties[pi].lean_modules.iter().cloned());
                }
                let b_lean = render_space_lean(base_expr, kb);
                let p_lean = render_space_lean(power_expr, kb);
                let exp_lean = render_card_lean(exp, kb);
                let k = step_counter;
                step_counter += 1;
                let mut lean_lines = vec![
                    format!(
                        "have _pne{k} : ({exp_lean}) ≠ 0 → ({}) → ({}) := by",
                        prop_lean_at(kb, premise_prop, &p_lean, true),
                        prop_lean_at(kb, conclusion_prop, &b_lean, true)
                    ),
                    "  intro hne hp".to_string(),
                    format!(
                        "  have h_nonempty : Nonempty (Quotient.out ({exp_lean})) := Cardinal.mk_ne_zero_iff.mp (by rwa [Cardinal.mk_out])"
                    ),
                    "  obtain ⟨i₀⟩ := h_nonempty".to_string(),
                ];
                if is_prop_class(kb, premise_prop, true) {
                    lean_lines.push("  let := hp".to_string());
                }
                if relation == "embeds" {
                    lean_lines.push(format!(
                        "  have hf : Topology.IsEmbedding (fun x : ({b_lean}) => fun _ : Quotient.out ({exp_lean}) => x) := Function.LeftInverse.isEmbedding (f := fun u : ({p_lean}) => u i₀) (fun _ => rfl) (continuous_apply i₀) (continuous_pi fun _ => continuous_id)"
                    ));
                    lean_lines.push(format!("  exact {lean_term}"));
                } else {
                    lean_lines.push(format!(
                        "  have hf : Continuous (fun u : ({p_lean}) => u i₀) := continuous_apply i₀"
                    ));
                    lean_lines.push(format!(
                        "  have hopen : IsOpenMap (fun u : ({p_lean}) => u i₀) := isOpenMap_eval i₀"
                    ));
                    lean_lines.push(format!(
                        "  have hsurj : Function.Surjective (fun u : ({p_lean}) => u i₀) := fun x => ⟨fun _ => x, rfl⟩"
                    ));
                    lean_lines.push(format!("  exact {lean_term}"));
                }
                if let Some(ne_proof) = concrete_card_ne_zero_lean(exp) {
                    lean_lines.push(format!(
                        "have _pne_z{k} : ({exp_lean}) ≠ 0 := {ne_proof}"
                    ));
                } else {
                    lean_lines.push(format!(
                        "have _pne_gt{k} : (0 : Cardinal) < ({exp_lean}) → ({exp_lean}) ≠ 0 := ne_of_gt"
                    ));
                    lean_lines.push(format!(
                        "have _pne_ge{k} : (1 : Cardinal) ≤ ({exp_lean}) → ({exp_lean}) ≠ 0 := fun h => ne_of_gt (lt_of_lt_of_le zero_lt_one h)"
                    ));
                    lean_lines.push(format!(
                        "have _pne_ge_rev{k} : ({exp_lean}) ≥ (1 : Cardinal) → ({exp_lean}) ≠ 0 := fun h => ne_of_gt (lt_of_lt_of_le zero_lt_one h)"
                    ));
                }
                let eng = if relation == "embeds" {
                    format!(
                        "Since `{exp}` ≥ 1, {} embeds diagonally into {}, reflecting `{premise_prop}` to `{conclusion_prop}`.",
                        render_space_english(base_expr, kb),
                        render_space_english(power_expr, kb)
                    )
                } else {
                    format!(
                        "Since `{exp}` ≥ 1, coordinate projection maps {} openly and continuously onto {}, transferring `{premise_prop}` to `{conclusion_prop}`.",
                        render_space_english(power_expr, kb),
                        render_space_english(base_expr, kb)
                    )
                };
                steps.push(ProofStep {
                    english: eng,
                    lean_lines,
                    theorem_id: None,
                    space_id: None,
                });
            }
            ClauseLabel::RelationalReflexivity {
                space_expr,
                relation,
                embed_quals,
                map_quals,
            } => {
                collect_space_imports(space_expr, kb, &mut imports);
                let sp_lean = render_space_lean(space_expr, kb);
                let k = step_counter;
                step_counter += 1;
                let (english, ty, proof_term) = match relation.as_str() {
                    "embeds" => (
                        format!(
                            "The identity embeds {} into itself.",
                            render_space_english(space_expr, kb)
                        ),
                        format!("∃ f : ({sp_lean}) → ({sp_lean}), {}", embed_quals_lean(*embed_quals)),
                        embed_refl_lean(*embed_quals).to_string(),
                    ),
                    "surjects" => (
                        format!(
                            "The identity surjects {} onto itself.",
                            render_space_english(space_expr, kb)
                        ),
                        format!("∃ f : ({sp_lean}) → ({sp_lean}), {}", map_quals_lean(*map_quals)),
                        surject_refl_lean(*map_quals).to_string(),
                    ),
                    _ => (
                        format!(
                            "{} is homeomorphic to itself.",
                            render_space_english(space_expr, kb)
                        ),
                        format!("Nonempty (({sp_lean}) ≃ₜ ({sp_lean}))"),
                        "⟨Homeomorph.refl _⟩".to_string(),
                    ),
                };
                steps.push(ProofStep {
                    english,
                    lean_lines: vec![format!("have _refl{k} : {ty} := {proof_term}")],
                    theorem_id: None,
                    space_id: None,
                });
            }
            ClauseLabel::CardinalBridge {
                space_expr,
                prop_id,
                value,
                lean,
                ..
            } => {
                collect_space_imports(space_expr, kb, &mut imports);
                let sp_lean = render_space_lean(space_expr, kb);
                let lean_lines =
                    cardinal_bridge_lean_lines(lean, &sp_lean, kb, &mut step_counter, &mut imports);
                let pred = property_phrase(kb, prop_id, *value);
                steps.push(ProofStep {
                    english: format!("Cardinal bounds imply the space {pred} ({lean})."),
                    lean_lines,
                    theorem_id: None,
                    space_id: None,
                });
            }
            ClauseLabel::QueryAssumption { desc } => {
                steps.push(ProofStep {
                    english: format!("By assumption: `{desc}`."),
                    lean_lines: Vec::new(),
                    theorem_id: None,
                    space_id: None,
                });
            }
            ClauseLabel::NegatedGoal { .. } => {}
        }
    }

    // Bounds which settled a cited property come before those of the final conflict.
    let mut card_steps: Vec<&CardReason> = Vec::new();
    let bridge_steps = c.labels.iter().filter_map(|l| match l {
        ClauseLabel::CardinalBridge { steps, .. } => Some(steps),
        _ => None,
    });
    for reason in bridge_steps.chain(c.cardinal_conflict.iter().map(|cc| &cc.steps)).flatten() {
        if !card_steps.contains(&reason) {
            card_steps.push(reason);
        }
    }
    let has_cardinal = c.cardinal_conflict.is_some() || !card_steps.is_empty();
    if has_cardinal {
        imports.insert("Mathlib.Tactic.Order".to_string());
        imports.insert("TopologyByExample.Cardinals.Basic".to_string());
        let mut emitted_bridge_facts: BTreeSet<(String, String, bool)> = BTreeSet::new();
        for reason in card_steps {
            match reason {
                CardReason::BuiltinOrder { desc, lean } => {
                    if lean.contains("CardinalCharacteristics") || lean.contains("towerNumber") {
                        imports.insert("TopologyByExample.Axioms.SetTheoryFoundation".to_string());
                    }
                    if let Some(module) = standard_bound_module(lean) {
                        imports.insert(format!("TopologyByExample.Cardinals.{module}"));
                    }
                    let lean_lines = if !lean.contains(" _")
                        && !lean.starts_with("by ")
                        && !lean.contains("Ordinal.cof_ord_le")
                    {
                        let k = step_counter;
                        step_counter += 1;
                        vec![format!("have _ord{k} := {lean}")]
                    } else {
                        vec![format!("-- {lean}")]
                    };
                    steps.push(ProofStep {
                        english: format!("Cardinal order: {desc}."),
                        lean_lines,
                        theorem_id: None,
                        space_id: None,
                    });
                }
                CardReason::Arithmetic { desc, law, args } => {
                    let terms: Option<Vec<String>> = args
                        .iter()
                        .map(|t| card_term_lean(t, &c.space_exprs, kb, &mut imports))
                        .collect();
                    let lean_lines = match terms {
                        Some(terms) => {
                            let k = step_counter;
                            step_counter += 1;
                            arithmetic_lean_lines(*law, &terms, k)
                        }
                        None => vec![format!("-- {law:?}")],
                    };
                    steps.push(ProofStep {
                        english: format!("Cardinal order: {desc}."),
                        lean_lines,
                        theorem_id: None,
                        space_id: None,
                    });
                }
                CardReason::FamilySize {
                    space_id,
                    arg,
                    desc,
                } => {
                    let mut lean_lines = Vec::new();
                    if let Some(sp_expr) = c.space_exprs.get(*space_id) {
                        collect_space_imports(sp_expr, kb, &mut imports);
                        let sp_lean = render_space_lean(sp_expr, kb);
                        let arg_lean = render_card_lean(arg, kb);
                        let proof_term = family_size_proof_term(sp_expr, arg, kb);
                        let k = step_counter;
                        step_counter += 1;
                        lean_lines.push(format!(
                            "have _ord{k} : Cardinal.mk ({sp_lean}) = ({arg_lean}) := {proof_term}"
                        ));
                    }
                    steps.push(ProofStep {
                        english: format!("Cardinal order: {desc}."),
                        lean_lines,
                        theorem_id: None,
                        space_id: None,
                    });
                }
                CardReason::UncountableCardEqSize { space_id } => {
                    let mut lean_lines = Vec::new();
                    if let Some(sp_expr) = c.space_exprs.get(*space_id) {
                        collect_space_imports(sp_expr, kb, &mut imports);
                        let sp_lean = render_space_lean(sp_expr, kb);
                        let k = step_counter;
                        step_counter += 1;
                        lean_lines.push(format!(
                            "have _ord{k} : (Cardinal.aleph0 : Cardinal.{{0}}) < TopologyByExample.Cardinals.card ({sp_lean}) → TopologyByExample.Cardinals.card ({sp_lean}) ≤ Cardinal.mk ({sp_lean}) := fun h ↦ (le_total (Cardinal.aleph0 : Cardinal.{{0}}) (Cardinal.mk ({sp_lean}))).elim (fun hle ↦ max_le hle le_rfl) (fun hle ↦ False.elim (lt_irrefl _ (by rw [TopologyByExample.Cardinals.card, max_eq_left hle] at h; exact h)))"
                        ));
                        let k2 = step_counter;
                        step_counter += 1;
                        lean_lines.push(format!(
                            "have _ord{k2} := TopologyByExample.Cardinals.mk_le_card ({sp_lean})"
                        ));
                        let k3 = step_counter;
                        step_counter += 1;
                        lean_lines.push(format!("have _ord{k3} := Cardinal.aleph0_lt_aleph_one.{{0}}"));
                        for other_expr in &c.space_exprs {
                            let o_lean = render_space_lean(other_expr, kb);
                            let ko = step_counter;
                            step_counter += 1;
                            lean_lines.push(format!(
                                "have _ord{ko} := TopologyByExample.Cardinals.aleph0_le_weight ({o_lean})"
                            ));
                        }
                    }
                    steps.push(ProofStep {
                        english: "Cardinal order: uncountable card equals |X|.".to_string(),
                        lean_lines,
                        theorem_id: None,
                        space_id: None,
                    });
                }
                CardReason::AxiomOrder { axiom, desc, lean } => {
                    let mut lean_lines = vec![format!("-- {lean}")];
                    if axiom == "~ch" {
                        let k = step_counter;
                        step_counter += 1;
                        lean_lines.push(format!("have _ord{k} := Cardinal.aleph_one_le_continuum.{{0}}"));
                        let k2 = step_counter;
                        step_counter += 1;
                        lean_lines.push(format!(
                            "have _ord{k2} : Cardinal.aleph.{{0}} 1 < Cardinal.aleph.{{0}} 2 := Cardinal.aleph_lt_aleph.mpr (by norm_num)"
                        ));
                    }
                    steps.push(ProofStep {
                        english: format!("Under active axioms: {desc}."),
                        lean_lines,
                        theorem_id: None,
                        space_id: None,
                    });
                }
                CardReason::SpaceComputation {
                    space_id,
                    desc,
                    lean,
                } => {
                    cited_spaces.insert(space_id.clone());
                    // A cardinal computation can live outside the space's defining module.
                    if let Some(&si) = kb.space_idx.get(space_id) {
                        let facts = &kb.kb.spaces[si].cardinals;
                        if let Some(fact) = facts.iter().find(|f| &f.lean == lean) {
                            imports.extend(fact.lean_modules.iter().cloned());
                        }
                    }
                    let k = step_counter;
                    step_counter += 1;
                    steps.push(ProofStep {
                        english: format!("For {}: {desc}.", space_subject(kb, space_id)),
                        lean_lines: vec![format!("have _card{k} := {lean}")],
                        theorem_id: None,
                        space_id: Some(space_id.clone()),
                    });
                }
                CardReason::Bridge {
                    space_id,
                    space_name,
                    property,
                    positive,
                    lean,
                } => {
                    let mut lean_lines = Vec::new();
                    if let Some(sp_expr) = c.space_exprs.get(*space_id) {
                        collect_space_imports(sp_expr, kb, &mut imports);
                        let sp_lean = render_space_lean(sp_expr, kb);
                        lean_lines.extend(cardinal_bridge_lean_lines(
                            lean,
                            &sp_lean,
                            kb,
                            &mut step_counter,
                            &mut imports,
                        ));
                    }
                    if let Some(sid) = space_name {
                        if emitted_bridge_facts.insert((sid.clone(), property.clone(), *positive)) {
                            if let Some(&si) = kb.space_idx.get(sid) {
                                let sp = &kb.kb.spaces[si];
                                if let Some(fact) = sp
                                    .facts
                                    .iter()
                                    .find(|f| f.property == *property && f.value == *positive)
                                {
                                    if let Some(raw) = fact
                                        .lean_expr
                                        .as_ref()
                                        .or(fact.lean_proof.as_ref())
                                        .or(fact.lean.as_ref())
                                    {
                                        cited_spaces.insert(sid.clone());
                                        imports.extend(sp.lean_modules.iter().cloned());
                                        imports.extend(fact.lean_modules.iter().cloned());
                                        if let Some(&pi) = kb.prop_idx.get(property) {
                                            imports.extend(kb.kb.properties[pi].lean_modules.iter().cloned());
                                        }
                                        let sp_lean =
                                            render_space_lean(&SpaceExpr::Named { id: sid.clone() }, kb);
                                        let goal_ty =
                                            prop_lean_at(kb, property, &sp_lean, *positive);
                                        let expr = if raw == "instance" {
                                            "inferInstance".to_string()
                                        } else {
                                            raw.clone()
                                        };
                                        let k = step_counter;
                                        step_counter += 1;
                                        lean_lines.push(format!(
                                            "have _cardbr{k} : {goal_ty} := {expr}"
                                        ));
                                    }
                                }
                            }
                        }
                    }
                    if let Some(sp_expr) = c.space_exprs.get(*space_id) {
                        if let Some(cmp) =
                            bridge_comparison_lean(property, *positive, sp_expr, kb, &mut imports)
                        {
                            let k = step_counter;
                            step_counter += 1;
                            lean_lines.push(format!("try have _cmp{k} : {cmp} := by first | grind | tauto"));
                        }
                    }
                    steps.push(ProofStep {
                        english: format!(
                            "Cardinal equivalence for `{}{property}` ({lean}).",
                            if *positive { "" } else { "~" }
                        ),
                        lean_lines,
                        theorem_id: None,
                        space_id: None,
                    });
                }
                CardReason::GeneralRule {
                    space_id,
                    desc,
                    lean,
                    rule,
                    ..
                } => {
                    let mut lean_lines = Vec::new();
                    if let Some(sp_expr) = c.space_exprs.get(*space_id) {
                        collect_space_imports(sp_expr, kb, &mut imports);
                        let sp_lean = render_space_lean(sp_expr, kb);
                        lean_lines.extend(cardinal_general_rule_lean_lines(
                            lean,
                            rule.map(|ri| &kb.kb.cardinal_rules[ri]),
                            &sp_lean,
                            kb,
                            &mut step_counter,
                            &mut imports,
                        ));
                    }
                    steps.push(ProofStep {
                        english: format!("Cardinal inequality: {desc} ({lean})."),
                        lean_lines,
                        theorem_id: None,
                        space_id: None,
                    });
                }
                CardReason::RelationalRule {
                    source,
                    target,
                    relation,
                    edge_embed_quals,
                    edge_map_quals,
                    req_embed_quals,
                    func,
                    direction,
                    parts,
                    guards,
                    derive_closed,
                    desc,
                    lean,
                    lean_module,
                } => {
                    if !lean_module.is_empty() {
                        imports.insert(lean_module.clone());
                    }
                    let mut lean_lines = Vec::new();
                    if let (Some(src_expr), Some(tgt_expr)) =
                        (c.space_exprs.get(*source), c.space_exprs.get(*target))
                    {
                        collect_space_imports(src_expr, kb, &mut imports);
                        collect_space_imports(tgt_expr, kb, &mut imports);
                        let s_lean = render_space_lean(src_expr, kb);
                        let t_lean = render_space_lean(tgt_expr, kb);
                        let card_fn = |sp: &str| {
                            if func == "size" {
                                format!("Cardinal.mk ({sp})")
                            } else {
                                format!("TopologyByExample.Cardinals.{func} ({sp})")
                            }
                        };
                        let concl = match direction.as_str() {
                            "source_le_target" => format!("{} ≤ {}", card_fn(&s_lean), card_fn(&t_lean)),
                            "target_le_source" => format!("{} ≤ {}", card_fn(&t_lean), card_fn(&s_lean)),
                            "eq" => format!("{} = {}", card_fn(&s_lean), card_fn(&t_lean)),
                            _ => String::new(),
                        };
                        if !concl.is_empty() {
                            let mut guard_sig = String::new();
                            let mut guard_binders = String::new();
                            let mut guard_lets = Vec::new();
                            for (gi, (role, gp, gpos)) in guards.iter().enumerate() {
                                if let Some(&pi) = kb.prop_idx.get(gp) {
                                    imports.extend(kb.kb.properties[pi].lean_modules.iter().cloned());
                                }
                                let sp_l = if role == "source" { &s_lean } else { &t_lean };
                                guard_sig.push_str(&format!(
                                    "({}) → ",
                                    prop_lean_at(kb, gp, sp_l, *gpos)
                                ));
                                guard_binders.push_str(&format!(" hg{gi}"));
                                if is_prop_class(kb, gp, *gpos) {
                                    guard_lets.push(format!("  let := hg{gi}"));
                                }
                            }
                            let k = step_counter;
                            step_counter += 1;
                            lean_lines.extend(map_steps(
                                &k.to_string(),
                                relation,
                                parts,
                                (*edge_embed_quals, *edge_map_quals),
                                &c.space_exprs,
                                kb,
                                &mut imports,
                            ));
                            if relation == "embeds" {
                                let edge_pred = embed_quals_lean(*edge_embed_quals);
                                lean_lines.push(format!(
                                    "have _rc{k} : (∃ f : ({s_lean}) → ({t_lean}), {edge_pred}) → {guard_sig}({concl}) := by"
                                ));
                                match (
                                    edge_embed_quals.closed,
                                    edge_embed_quals.open,
                                    edge_embed_quals.dense,
                                ) {
                                    (true, true, false) => {
                                        lean_lines.push(format!(
                                            "  rintro ⟨f, hf_c, hf_o⟩{guard_binders}"
                                        ));
                                        if req_embed_quals.closed {
                                            lean_lines.push("  have hf := hf_c".to_string());
                                        } else if req_embed_quals.open {
                                            lean_lines.push("  have hf := hf_o".to_string());
                                        } else {
                                            lean_lines
                                                .push("  have hf := hf_c.isEmbedding".to_string());
                                        }
                                    }
                                    (true, true, true) => {
                                        lean_lines.push(format!(
                                            "  rintro ⟨f, hf_c, hf_o, hdense⟩{guard_binders}"
                                        ));
                                        if req_embed_quals.closed {
                                            lean_lines.push("  have hf := hf_c".to_string());
                                        } else if req_embed_quals.open {
                                            lean_lines.push("  have hf := hf_o".to_string());
                                        } else {
                                            lean_lines
                                                .push("  have hf := hf_c.isEmbedding".to_string());
                                        }
                                    }
                                    (false, true, true) => {
                                        lean_lines.push(format!(
                                            "  rintro ⟨f, hf_o, hdense⟩{guard_binders}"
                                        ));
                                        if req_embed_quals.open {
                                            lean_lines.push("  have hf := hf_o".to_string());
                                        } else {
                                            lean_lines
                                                .push("  have hf := hf_o.isEmbedding".to_string());
                                        }
                                    }
                                    (true, false, true) => {
                                        lean_lines.push(format!(
                                            "  rintro ⟨f, hf_c, hdense⟩{guard_binders}"
                                        ));
                                        if req_embed_quals.closed {
                                            lean_lines.push("  have hf := hf_c".to_string());
                                        } else {
                                            lean_lines
                                                .push("  have hf := hf_c.isEmbedding".to_string());
                                        }
                                    }
                                    (false, false, true) => {
                                        lean_lines.push(format!(
                                            "  rintro ⟨f, hf, hdense⟩{guard_binders}"
                                        ));
                                    }
                                    _ => {
                                        lean_lines.push(format!("  rintro ⟨f, hf⟩{guard_binders}"));
                                        if (edge_embed_quals.closed || edge_embed_quals.open)
                                            && req_embed_quals.is_bare()
                                        {
                                            lean_lines
                                                .push("  have hf := hf.isEmbedding".to_string());
                                        }
                                    }
                                }
                                lean_lines.extend(guard_lets);
                                if *derive_closed {
                                    lean_lines.push(DERIVE_CLOSED_EMBEDDING.to_string());
                                }
                                lean_lines.push(format!("  exact {lean}"));
                            } else {
                                let edge_pred = map_quals_lean(*edge_map_quals);
                                lean_lines.push(format!(
                                    "have _rc{k} : (∃ f : ({s_lean}) → ({t_lean}), {edge_pred}) → {guard_sig}({concl}) := by"
                                ));
                                let mq = edge_map_quals.close();
                                if mq.perfect || mq.proper {
                                    lean_lines.push(format!(
                                        "  rintro ⟨f, hf, hclosed, hsurj, _⟩{guard_binders}"
                                    ));
                                } else if mq.cell_like || mq.monotone || mq.finite_to_one || mq.light
                                {
                                    lean_lines
                                        .push(format!("  rintro ⟨f, hf, hsurj, _⟩{guard_binders}"));
                                } else if mq.open && mq.closed {
                                    lean_lines.push(format!(
                                        "  rintro ⟨f, hf, hopen, hclosed, hsurj⟩{guard_binders}"
                                    ));
                                } else if mq.open {
                                    lean_lines.push(format!(
                                        "  rintro ⟨f, hf, hopen, hsurj⟩{guard_binders}"
                                    ));
                                } else if mq.closed {
                                    lean_lines.push(format!(
                                        "  rintro ⟨f, hf, hclosed, hsurj⟩{guard_binders}"
                                    ));
                                } else if mq.quotient {
                                    lean_lines.push(format!("  rintro ⟨f, hq⟩{guard_binders}"));
                                    lean_lines.push("  have hf := hq.continuous".to_string());
                                    lean_lines.push("  have hsurj := hq.surjective".to_string());
                                } else {
                                    lean_lines
                                        .push(format!("  rintro ⟨f, hf, hsurj⟩{guard_binders}"));
                                }
                                lean_lines.extend(guard_lets);
                                if *derive_closed {
                                    lean_lines.extend(derive_closed_map_lines(lean));
                                }
                                lean_lines.push(format!("  exact {lean}"));
                            }
                        }
                    }
                    steps.push(ProofStep {
                        english: format!("Cardinal inequality: {desc} ({lean})."),
                        lean_lines,
                        theorem_id: None,
                        space_id: None,
                    });
                }
                CardReason::QueryAssumption { desc } => {
                    steps.push(ProofStep {
                        english: format!("By assumption: {desc}."),
                        lean_lines: Vec::new(),
                        theorem_id: None,
                        space_id: None,
                    });
                }
                CardReason::NeqUpgrade { desc } => {
                    steps.push(ProofStep {
                        english: format!("{desc}."),
                        lean_lines: Vec::new(),
                        theorem_id: None,
                        space_id: None,
                    });
                }
                CardReason::ConstructionBound {
                    desc,
                    lean_lines,
                    lean_module,
                } => {
                    if !lean_module.is_empty() {
                        imports.insert(lean_module.clone());
                    }
                    let mut rendered = Vec::new();
                    for line in lean_lines {
                        let k = step_counter;
                        step_counter += 1;
                        let unique = line
                            .replacen("have _cb_a0", &format!("have _cb_a0_{k}"), 1)
                            .replacen("have _cb_nz", &format!("have _cb_nz_{k}"), 1)
                            .replacen("have _cb_ge1", &format!("have _cb_ge1_{k}"), 1)
                            .replacen("have _cb ", &format!("have _cb{k} "), 1)
                            .replacen("have _cb:", &format!("have _cb{k}:"), 1);
                        rendered.push(unique);
                    }
                    steps.push(ProofStep {
                        english: format!("Cardinal bound: {desc}."),
                        lean_lines: rendered,
                        theorem_id: None,
                        space_id: None,
                    });
                }
            }
        }
    }

    ProofNode::ByContradiction {
        goal_desc,
        steps,
        has_cardinal,
        cited_theorems: cited_theorems.into_iter().collect(),
        cited_spaces: cited_spaces.into_iter().collect(),
        imports: imports.into_iter().collect(),
    }
}

fn render_axiom_lit_lean(ax: &str, kb: &KbIndex) -> String {
    let (aid, pos) = if let Some(rest) = ax.strip_prefix('~') {
        (rest, false)
    } else {
        (ax, true)
    };
    let st = kb
        .axiom_idx
        .get(aid)
        .and_then(|&ai| kb.kb.axioms[ai].lean.clone())
        .unwrap_or_else(|| aid.to_string());
    if pos {
        st
    } else {
        format!("¬ ({st})")
    }
}

fn collect_space_imports(expr: &SpaceExpr, kb: &KbIndex, imports: &mut BTreeSet<String>) {
    match expr {
        SpaceExpr::Var { .. } => {}
        SpaceExpr::Named { id } => {
            if let Some(&si) = kb.space_idx.get(id) {
                let sp = &kb.kb.spaces[si];
                imports.extend(sp.lean_modules.iter().cloned());
                if let Some(ref m) = sp.lean_module {
                    imports.insert(m.clone());
                }
            }
        }
        SpaceExpr::Family { family, args } => {
            if let Some(&fi) = kb.family_idx.get(family) {
                if let Some(ref m) = kb.kb.families[fi].lean_module {
                    imports.insert(m.clone());
                }
            }
            for a in args {
                collect_card_imports(a, kb, imports);
            }
        }
        SpaceExpr::Op { op, args } => {
            if let Some(&oi) = kb.op_idx.get(op) {
                imports.extend(kb.kb.operators[oi].lean_modules.iter().cloned());
            }
            for a in args {
                collect_space_imports(a, kb, imports);
            }
        }
        SpaceExpr::Power { base, exp } => {
            collect_space_imports(base, kb, imports);
            collect_card_imports(exp, kb, imports);
        }
        SpaceExpr::IndexedProd { .. } => {}
    }
}

fn collect_nat_imports(expr: &NatExpr, kb: &KbIndex, imports: &mut BTreeSet<String>) {
    match expr {
        NatExpr::Var { .. } | NatExpr::Lit { .. } | NatExpr::Inf => {}
        NatExpr::Func { func, space } => {
            collect_space_imports(space, kb, imports);
            if func == "dim" {
                imports.insert("TopologyByExample.Theorems.PolishSpacesProperties".to_string());
            }
        }
        NatExpr::Add { left, right }
        | NatExpr::Max { left, right }
        | NatExpr::Min { left, right } => {
            collect_nat_imports(left, kb, imports);
            collect_nat_imports(right, kb, imports);
        }
    }
}

fn collect_card_imports(expr: &CardExpr, kb: &KbIndex, imports: &mut BTreeSet<String>) {
    match expr {
        CardExpr::Const { id } => {
            if matches!(
                id.as_str(),
                "bounding" | "dominating" | "splitting" | "tower" | "pseudoIntersection"
            ) {
                imports.insert("TopologyByExample.Axioms.SetTheoryFoundation".to_string());
            }
        }
        CardExpr::Nat { .. } | CardExpr::Var { .. } => {}
        CardExpr::Func { func, space } => {
            collect_space_imports(space, kb, imports);
            if func != "size" {
                imports.insert("TopologyByExample.Cardinals.Basic".to_string());
            }
        }
        CardExpr::Succ { inner } => collect_card_imports(inner, kb, imports),
        CardExpr::Pow { base, exp }
        | CardExpr::Max { left: base, right: exp }
        | CardExpr::Min { left: base, right: exp }
        | CardExpr::Mul { left: base, right: exp } => {
            collect_card_imports(base, kb, imports);
            collect_card_imports(exp, kb, imports);
        }
    }
}

fn collect_formula_imports(f: &Formula, kb: &KbIndex, imports: &mut BTreeSet<String>) {
    match f {
        Formula::True | Formula::False => {}
        Formula::Not(a) => collect_formula_imports(a, kb, imports),
        Formula::And(fs) | Formula::Or(fs) => {
            for x in fs {
                collect_formula_imports(x, kb, imports);
            }
        }
        Formula::Implies(a, b) | Formula::Iff(a, b) => {
            collect_formula_imports(a, kb, imports);
            collect_formula_imports(b, kb, imports);
        }
        Formula::Quant { body, .. } | Formula::MemberQuant { body, .. } => {
            collect_formula_imports(body, kb, imports)
        }
        Formula::Atom(atom) => match atom {
            Atom::Prop { prop, space } => {
                collect_space_imports(space, kb, imports);
                if let Some(&pi) = kb.prop_idx.get(prop) {
                    imports.extend(kb.kb.properties[pi].lean_modules.iter().cloned());
                }
            }
            Atom::Cond { cond, space } => {
                collect_space_imports(space, kb, imports);
                if let Some(&ci) = kb.cond_idx.get(cond) {
                    imports.extend(kb.kb.conditions[ci].lean_modules.iter().cloned());
                }
            }
            Atom::InFamily { space, family, .. } => {
                collect_space_imports(space, kb, imports);
                if let Some(&fi) = kb.family_idx.get(family) {
                    if let Some(ref m) = kb.kb.families[fi].lean_module {
                        imports.insert(m.clone());
                    }
                }
            }
            Atom::Embeds { source, target, .. } | Atom::Surjects { source, target, .. } => {
                collect_space_imports(source, kb, imports);
                collect_space_imports(target, kb, imports);
            }
            Atom::Homeo { left, right } => {
                collect_space_imports(left, kb, imports);
                collect_space_imports(right, kb, imports);
            }
            Atom::CardCmp { left, right, .. } => {
                collect_card_imports(left, kb, imports);
                collect_card_imports(right, kb, imports);
            }
            Atom::NatCmp { left, right, .. } => {
                collect_nat_imports(left, kb, imports);
                collect_nat_imports(right, kb, imports);
            }
            Atom::Axiom { id } => {
                if let Some(&ai) = kb.axiom_idx.get(id) {
                    imports.extend(kb.kb.axioms[ai].lean_modules.iter().cloned());
                }
            }
        },
    }
}

pub fn property_phrase(kb: &KbIndex, prop_id: &str, positive: bool) -> String {
    if let Some(&pi) = kb.prop_idx.get(prop_id) {
        let f = &kb.kb.properties[pi].forms;
        let s = if positive { &f.predicate } else { &f.negation };
        if !s.is_empty() {
            return s.clone();
        }
    }
    if positive {
        format!("is {prop_id}")
    } else {
        format!("is not {prop_id}")
    }
}

pub fn space_subject(kb: &KbIndex, space_id: &str) -> String {
    if let Some(&si) = kb.space_idx.get(space_id) {
        let s = &kb.kb.spaces[si];
        if !s.subject.is_empty() {
            return s.subject.clone();
        }
        return s.name.clone();
    }
    space_id.to_string()
}

pub fn render_space_english(expr: &SpaceExpr, kb: &KbIndex) -> String {
    match expr {
        SpaceExpr::Var { name } => name.clone(),
        SpaceExpr::Named { id } => space_subject(kb, id),
        SpaceExpr::Family { family, args } => {
            let arg_s: Vec<_> = args.iter().map(|a| a.to_string()).collect();
            format!("{family}({})", arg_s.join(", "))
        }
        SpaceExpr::Op { op, args } => {
            let rendered: Vec<_> = args.iter().map(|a| render_space_english(a, kb)).collect();
            if let Some(&oi) = kb.op_idx.get(op) {
                if let Some(ref phrase) = kb.kb.operators[oi].phrase {
                    let mut s = phrase.clone();
                    for (i, r) in rendered.iter().enumerate() {
                        s = s.replace(&format!("{{arg{}}}", i + 1), r);
                    }
                    return s;
                }
            }
            format!("{op}({})", rendered.join(", "))
        }
        SpaceExpr::Power { base, exp } => {
            format!("({}) ^ {exp}", render_space_english(base, kb))
        }
        SpaceExpr::IndexedProd { family } => {
            format!("the Tychonoff product of family `{family}`")
        }
    }
}

/// Render a `SpaceExpr` to its Lean 4 type expression.
pub fn render_space_lean(expr: &SpaceExpr, kb: &KbIndex) -> String {
    match expr {
        SpaceExpr::Var { name } => name.clone(),
        SpaceExpr::Named { id } => {
            if let Some(&si) = kb.space_idx.get(id) {
                if let Some(ref ty) = kb.kb.spaces[si].lean_type {
                    return ty.clone();
                }
            }
            id.clone()
        }
        SpaceExpr::Family { family, args } => {
            if let Some(&fi) = kb.family_idx.get(family) {
                let fam = &kb.kb.families[fi];
                match fam.parametric_kind.as_deref() {
                    Some("discrete") => {
                        if let Some(k) = args.first() {
                            return format!(
                                "WithDiscreteTopology ({})",
                                render_card_carrier_lean(k, kb)
                            );
                        }
                    }
                    Some("indiscrete") => {
                        if let Some(k) = args.first() {
                            return format!("Indiscrete ({})", render_card_carrier_lean(k, kb));
                        }
                    }
                    Some("cofinite") => {
                        if let Some(k) = args.first() {
                            return format!("CofiniteTopology ({})", render_card_carrier_lean(k, kb));
                        }
                    }
                    Some("ordinal") => {
                        if let Some(a) = args.first() {
                            return format!("Set.Iio ({}).ord", render_card_lean(a, kb));
                        }
                    }
                    _ => {}
                }
            }
            format!(
                "{family} {}",
                args.iter()
                    .map(|a| render_card_lean(a, kb))
                    .collect::<Vec<_>>()
                    .join(" ")
            )
        }
        SpaceExpr::Op { op, args } => {
            if let Some(&oi) = kb.op_idx.get(op) {
                if let Some(ref tmpl) = kb.kb.operators[oi].lean {
                    let mut s = tmpl.clone();
                    for (i, a) in args.iter().enumerate() {
                        s = s.replace(
                            &format!("{{arg{}}}", i + 1),
                            &format!("({})", render_space_lean(a, kb)),
                        );
                    }
                    return s;
                }
            }
            format!(
                "{op} {}",
                args.iter()
                    .map(|a| render_space_lean(a, kb))
                    .collect::<Vec<_>>()
                    .join(" ")
            )
        }
        SpaceExpr::Power { base, exp } => {
            format!(
                "(Quotient.out (({}) : Cardinal.{{0}})) → ({})",
                render_card_lean(exp, kb),
                render_space_lean(base, kb)
            )
        }
        SpaceExpr::IndexedProd { family } => format!("(∀ _i, {family} _i)"),
    }
}

fn cardinal_bridge_lean_lines(
    lean: &str,
    sp_lean: &str,
    kb: &KbIndex,
    step_counter: &mut usize,
    imports: &mut BTreeSet<String>,
) -> Vec<String> {
    if lean.is_empty() || lean == "Iff.rfl" {
        return Vec::new();
    }
    if let Some(bridge) = kb.kb.cardinal_bridges.iter().find(|b| b.lean == lean) {
        imports.extend(bridge.lean_modules.iter().cloned());
    }
    let mut out = Vec::new();
    let k = *step_counter;
    match lean {
        "Cardinal.mk_le_aleph0_iff"
        | "Cardinal.mk_lt_aleph0_iff"
        | "Cardinal.mk_eq_zero_iff"
        | "Cardinal.le_one_iff_subsingleton" => {
            *step_counter += 1;
            out.push(format!("have _cb{k} := @{lean} ({sp_lean})"));
            if lean == "Cardinal.mk_eq_zero_iff" {
                // With `|X| ≠ 0` this gives `0 < |X|`.
                let k2 = *step_counter;
                *step_counter += 1;
                out.push(format!("have _cb{k2} : 0 ≤ Cardinal.mk ({sp_lean}) := by simp"));
            }
        }
        "TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff" => {
            imports.insert("TopologyByExample.Cardinals.Basic".to_string());
            *step_counter += 1;
            out.push(format!(
                "have _cb{k} := fun (h : T1Space ({sp_lean})) ↦ by let := h; exact {lean} (X := {sp_lean})"
            ));
            let k2 = *step_counter;
            *step_counter += 1;
            out.push(format!(
                "have _cb{k2} := TopologyByExample.Cardinals.aleph0_le_pseudocharacter ({sp_lean})"
            ));
        }
        _ if lean.starts_with("TopologyByExample.Cardinals.") => {
            imports.insert("TopologyByExample.Cardinals.Basic".to_string());
            *step_counter += 1;
            out.push(format!("have _cb{k} := {lean} (X := {sp_lean})"));
            if let Some(func) = lean
                .strip_prefix("TopologyByExample.Cardinals.")
                .and_then(|s| s.strip_suffix("_eq_aleph0_iff"))
            {
                let k2 = *step_counter;
                *step_counter += 1;
                out.push(format!(
                    "have _cb{k2} := TopologyByExample.Cardinals.aleph0_le_{func} ({sp_lean})"
                ));
                out.push(format!(
                    "have _countable{k2} := @Cardinal.lt_aleph_one_iff (TopologyByExample.Cardinals.{func} ({sp_lean}))"
                ));
            }
        }
        _ => {}
    }
    out
}

fn family_size_proof_term(sp_expr: &SpaceExpr, arg: &CardExpr, kb: &KbIndex) -> String {
    let inner = match arg {
        CardExpr::Nat { .. } => "Cardinal.mk_fin _".to_string(),
        CardExpr::Const { id } if id == "zero" => "Cardinal.mk_eq_zero _".to_string(),
        CardExpr::Const { id } if id == "one" => "Cardinal.mk_punit".to_string(),
        CardExpr::Const { id } if id == "aleph0" => "Cardinal.mk_denumerable ℕ".to_string(),
        CardExpr::Const { id } if id == "c" => "Cardinal.mk_real".to_string(),
        CardExpr::Pow { base, exp }
            if matches!(base.as_ref(), CardExpr::Nat { value: 2 })
                && matches!(exp.as_ref(), CardExpr::Func { func, .. } if func == "size") =>
        {
            "Cardinal.mk_set".to_string()
        }
        other => format!(
            "Cardinal.mk_out (({}) : Cardinal.{{0}})",
            render_card_lean(other, kb)
        ),
    };
    if let SpaceExpr::Family { family, .. } = sp_expr {
        if let Some(&fi) = kb.family_idx.get(family) {
            if kb.kb.families[fi].parametric_kind.as_deref() == Some("discrete") {
                return format!("(Cardinal.mk_congr (WithTopology.equiv _ ⊥)).trans ({inner})");
            }
        }
    }
    inner
}

/// Render a cardinal term at universe 0 (the universe of every quantified space), or `None`
/// if it mentions a constant with no fixed rendering here (`logPower`, `dominatingOne`, ...).
fn card_term_lean(
    term: &CardTerm,
    space_exprs: &[SpaceExpr],
    kb: &KbIndex,
    imports: &mut BTreeSet<String>,
) -> Option<String> {
    let mut sub = |t: &CardTerm| card_term_lean(t, space_exprs, kb, imports);
    let body = match term {
        CardTerm::Nat(n) => n.to_string(),
        CardTerm::Var(name) => name.clone(),
        CardTerm::Const(id) => match id.as_str() {
            "doublePowerOne" => "2 ^ ((2 : Cardinal.{0}) ^ Cardinal.aleph 1)".to_string(),
            "doublePower" => "2 ^ ((2 : Cardinal.{0}) ^ Cardinal.continuum)".to_string(),
            "zero" | "one" | "aleph0" | "aleph1" | "aleph2" | "alephOmega" | "c" | "succC" | "powerOne" | "power" => {
                render_card_lean(&CardExpr::Const { id: id.clone() }, kb)
            }
            "bounding" | "dominating" | "splitting" | "tower" | "pseudoIntersection" => {
                imports.insert("TopologyByExample.Axioms.SetTheoryFoundation".to_string());
                render_card_lean(&CardExpr::Const { id: id.clone() }, kb)
            }
            _ => return None,
        },
        CardTerm::Func(sid, func) => {
            let space = space_exprs.get(*sid)?;
            collect_space_imports(space, kb, imports);
            let sp = render_space_lean(space, kb);
            if func == "size" {
                format!("Cardinal.mk ({sp})")
            } else {
                format!("TopologyByExample.Cardinals.{func} ({sp})")
            }
        }
        CardTerm::Succ(a) => format!("Order.succ {}", sub(a)?),
        CardTerm::Pow(a, b) => format!("{} ^ {}", sub(a)?, sub(b)?),
        CardTerm::Max(a, b) => format!("max {} {}", sub(a)?, sub(b)?),
        CardTerm::Min(a, b) => format!("min {} {}", sub(a)?, sub(b)?),
        CardTerm::Mul(a, b) => format!("{} * {}", sub(a)?, sub(b)?),
    };
    Some(format!("({body} : Cardinal.{{0}})"))
}

/// State and prove an arithmetic law at the rendered arguments `t` (see `ArithLaw` for their
/// order). A law with hypotheses is stated as an implication, and its conclusion is then added
/// when the hypotheses follow from the preceding steps, since `order` does not use implications.
fn arithmetic_lean_lines(law: ArithLaw, t: &[String], k: usize) -> Vec<String> {
    let (hyps, concl, proof): (Vec<String>, String, &str) = match law {
        ArithLaw::LtSucc => (vec![], format!("{0} < Order.succ {0}", t[0]), "Order.lt_succ _"),
        ArithLaw::LeMaxLeft => (vec![], format!("{0} ≤ max {0} {1}", t[0], t[1]), "le_max_left _ _"),
        ArithLaw::LeMaxRight => (vec![], format!("{1} ≤ max {0} {1}", t[0], t[1]), "le_max_right _ _"),
        ArithLaw::MinLeLeft => (vec![], format!("min {0} {1} ≤ {0}", t[0], t[1]), "min_le_left _ _"),
        ArithLaw::MinLeRight => (vec![], format!("min {0} {1} ≤ {1}", t[0], t[1]), "min_le_right _ _"),
        ArithLaw::Cantor => (
            vec![],
            format!("{0} < (2 : Cardinal.{{0}}) ^ {0}", t[0]),
            "Cardinal.cantor _",
        ),
        ArithLaw::MkPower => (
            vec![],
            format!("{} = {} ^ {}", t[0], t[1], t[2]),
            "by rw [← Cardinal.power_def, Cardinal.mk_out]",
        ),
        ArithLaw::PowerMono => (
            vec![format!("{} ≤ {}", t[0], t[1])],
            format!("{} ≤ {}", t[2], t[3]),
            "fun h ↦ by simpa only [Cardinal.two_power_aleph0] using Cardinal.power_le_power_left (two_ne_zero : (2 : Cardinal.{0}) ≠ 0) h",
        ),
        ArithLaw::LtAlephOne => (
            vec![format!("{} < Cardinal.aleph 1", t[0])],
            format!("{} ≤ Cardinal.aleph0", t[0]),
            "Cardinal.lt_aleph_one_iff.mp",
        ),
        ArithLaw::SuccLe => (
            vec![format!("{} < {}", t[0], t[2])],
            format!("{} ≤ {}", t[1], t[2]),
            "fun h ↦ by have h' := Order.succ_le_of_lt h; first | exact h' | (rw [Cardinal.succ_aleph0] at h'; exact h') | (rw [Cardinal.succ_aleph, one_add_one_eq_two] at h'; exact h')",
        ),
        ArithLaw::MaxLe => (
            vec![format!("{} ≤ {}", t[0], t[2]), format!("{} ≤ {}", t[1], t[2])],
            format!("max {} {} ≤ {}", t[0], t[1], t[2]),
            "max_le",
        ),
        ArithLaw::LeMin => (
            vec![format!("{} ≤ {}", t[2], t[0]), format!("{} ≤ {}", t[2], t[1])],
            format!("{} ≤ min {} {}", t[2], t[0], t[1]),
            "le_min",
        ),
    };
    let statement: String = hyps.iter().map(|h| format!("{h} → ")).collect::<String>() + &concl;
    let mut lines = vec![format!("have _arith{k} : {statement} := {proof}")];
    if !hyps.is_empty() {
        let args = " (by first | order | grind | tauto)".repeat(hyps.len());
        lines.push(format!("try have _arith_c{k} := _arith{k}{args}"));
    }
    lines
}

/// One closed Lean example for every arithmetic law, including each power and successor pair
/// used by the closure, so that tests can compile the emitted proofs.
#[doc(hidden)]
pub fn arithmetic_law_examples(kb: &KbIndex) -> String {
    let consts = |id: &str| CardTerm::Const(id.to_string());
    let var = |v: &str| CardTerm::Var(v.to_string());
    let mut cases = vec![
        (ArithLaw::LtSucc, vec![var("a")]),
        (ArithLaw::LeMaxLeft, vec![var("a"), var("b")]),
        (ArithLaw::LeMaxRight, vec![var("a"), var("b")]),
        (ArithLaw::MinLeLeft, vec![var("a"), var("b")]),
        (ArithLaw::MinLeRight, vec![var("a"), var("b")]),
        (ArithLaw::Cantor, vec![var("a")]),
        (ArithLaw::LtAlephOne, vec![var("a")]),
        (ArithLaw::MaxLe, vec![var("a"), var("b"), var("d")]),
        (ArithLaw::LeMin, vec![var("a"), var("b"), var("d")]),
    ];
    for (a, s) in [("aleph0", "aleph1"), ("aleph1", "aleph2"), ("c", "succC")] {
        cases.push((ArithLaw::SuccLe, vec![consts(a), consts(s), var("d")]));
    }
    let powers = [
        ("aleph0", "c"),
        ("aleph1", "powerOne"),
        ("c", "power"),
        ("powerOne", "doublePowerOne"),
        ("power", "doublePower"),
    ];
    for (a, p) in powers {
        for (b, q) in powers {
            if a != b {
                cases.push((ArithLaw::PowerMono, vec![consts(a), consts(b), consts(p), consts(q)]));
            }
        }
    }
    let mut out = String::from(
        "import Mathlib.SetTheory.Cardinal.Continuum\nimport Mathlib.Tactic.Order\n",
    );
    for (law, args) in cases {
        let terms: Vec<String> = args
            .iter()
            .map(|t| card_term_lean(t, &[], kb, &mut BTreeSet::new()).expect("renderable term"))
            .collect();
        out.push_str("example (a b d : Cardinal.{0}) : True := by\n");
        for line in arithmetic_lean_lines(law, &terms, 0) {
            out.push_str(&format!("  {line}\n"));
        }
        out.push_str("  trivial\n");
    }
    // `MkPower` relates types, so its first two arguments are given directly.
    let args = ["Cardinal.mk (Quotient.out d → X)", "Cardinal.mk X", "d"].map(String::from);
    out.push_str("example (X : Type) (d : Cardinal.{0}) : True := by\n");
    for line in arithmetic_lean_lines(ArithLaw::MkPower, &args, 0) {
        out.push_str(&format!("  {line}\n"));
    }
    out + "  trivial\n"
}

/// Render a symbol of a cardinal rule or bridge on `space`, if it has a fixed rendering.
fn symbol_lean(
    sym: &str,
    space: &SpaceExpr,
    kb: &KbIndex,
    imports: &mut BTreeSet<String>,
) -> Option<String> {
    let term = if CARD_FUNCS.contains(&sym) {
        CardTerm::Func(0, sym.to_string())
    } else {
        CardTerm::Const(sym.to_string())
    };
    card_term_lean(&term, std::slice::from_ref(space), kb, imports)
}

/// The comparison that the bridge for `property` equates with it, negated unless `positive`.
/// `order` cannot pass through the equivalence, so it is added as a fact of its own.
fn bridge_comparison_lean(
    property: &str,
    positive: bool,
    space: &SpaceExpr,
    kb: &KbIndex,
    imports: &mut BTreeSet<String>,
) -> Option<String> {
    let bridge = kb.kb.cardinal_bridges.iter().find(|b| b.property == property)?;
    let op = match bridge.op.as_str() {
        "=" => "=",
        "<=" | "≤" => "≤",
        "<" => "<",
        _ => return None,
    };
    let left = symbol_lean(&bridge.left, space, kb, imports)?;
    let right = symbol_lean(&bridge.right, space, kb, imports)?;
    Some(format!("{}({left} {op} {right})", if positive { "" } else { "¬" }))
}

/// One Lean example for every cardinal rule of the knowledge base with renderable symbols,
/// deducing its bound from its guards and required bounds, so that tests can compile the
/// emitted proofs.
#[doc(hidden)]
pub fn cardinal_rule_examples(kb: &KbIndex) -> String {
    let mut imports = BTreeSet::from(["Mathlib.Tactic.Order".to_string()]);
    let mut body = String::new();
    let space = SpaceExpr::Var { name: "X".to_string() };
    for rule in &kb.kb.cardinal_rules {
        let mut symbol = |sym: &str| symbol_lean(sym, &space, kb, &mut imports);
        let (Some(left), Some(right)) = (symbol(&rule.left), symbol(&rule.right)) else {
            continue;
        };
        let mut hyps: Vec<String> =
            rule.guards.iter().map(|g| prop_lean_at(kb, g, "X", true)).collect();
        for (a, b) in &rule.needs {
            let (Some(a), Some(b)) = (symbol(a), symbol(b)) else { continue };
            hyps.push(format!("{a} ≤ {b}"));
        }
        let binders: String =
            hyps.iter().enumerate().map(|(i, h)| format!(" (h{i} : {h})")).collect();
        body.push_str(&format!(
            "example (X : Type) [TopologicalSpace X]{binders} : {left} ≤ {right} := by\n"
        ));
        for line in
            cardinal_general_rule_lean_lines(&rule.lean, Some(rule), "X", kb, &mut 0, &mut imports)
        {
            body.push_str(&format!("  {line}\n"));
        }
        body.push_str("  order\n");
    }
    let imports: String = imports.iter().map(|m| format!("import {m}\n")).collect();
    format!("{imports}\nopen Set Filter Topology Cardinal\n\n{body}")
}

/// Lean lines proving the bound of a general cardinal rule on the space `sp_lean`. `rule` is its
/// entry in the knowledge base, or `None` for the bounds every space gets when it is interned.
fn cardinal_general_rule_lean_lines(
    lean: &str,
    rule: Option<&CardinalRuleDef>,
    sp_lean: &str,
    kb: &KbIndex,
    step_counter: &mut usize,
    imports: &mut BTreeSet<String>,
) -> Vec<String> {
    let mut out = Vec::new();
    let has_discrete_inst = sp_lean.starts_with("WithDiscreteTopology ");
    if lean == "TopologyByExample.Cardinals.weight_le_of_card_character" {
        imports.insert("TopologyByExample.Cardinals.Basic".to_string());
        imports.insert("TopologyByExample.Cardinals.Inequalities".to_string());
        let k = *step_counter;
        *step_counter += 1;
        out.push(format!(
            "have _cr{k} := TopologyByExample.Cardinals.weight_le_max_card_character ({sp_lean})"
        ));
        let k2 = *step_counter;
        *step_counter += 1;
        out.push(format!(
            "have _cr{k2} := TopologyByExample.Cardinals.aleph0_le_card ({sp_lean})"
        ));
        let k3 = *step_counter;
        *step_counter += 1;
        out.push(format!(
            "have _cr{k3} := TopologyByExample.Cardinals.mk_le_card ({sp_lean})"
        ));
        if has_discrete_inst {
            let k4 = *step_counter;
            *step_counter += 1;
            out.push(format!(
                "have _cr{k4} : TopologyByExample.Cardinals.character ({sp_lean}) = Cardinal.aleph0 := TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr inferInstance"
            ));
        }
        return out;
    }
    let Some(rule) = rule else {
        // The bounds every space gets when it is interned.
        imports.insert("TopologyByExample.Cardinals.Basic".to_string());
        imports.insert("TopologyByExample.Cardinals.Inequalities".to_string());
        let k = *step_counter;
        *step_counter += 1;
        out.push(format!("have _cr{k} := {lean} ({sp_lean})"));
        return out;
    };
    imports.extend(rule.lean_modules.iter().cloned());
    if lean == "TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter" {
        let k = *step_counter;
        *step_counter += 1;
        out.push(format!(
            "have _cr{k} := {lean} (X := {sp_lean}) (le_max_left _ _) (le_max_right _ _)"
        ));
        return out;
    }
    if rule.guards.is_empty() && rule.needs.is_empty() {
        let k = *step_counter;
        *step_counter += 1;
        out.push(format!("have _cr{k} := {lean} ({sp_lean})"));
        return out;
    }
    // Any other rule is stated for a variable space, from its guards and required bounds, and
    // then applied. A class guard has to be an instance for the theorem to apply.
    let space = SpaceExpr::Var { name: "X".to_string() };
    let mut symbol = |sym: &str| symbol_lean(sym, &space, kb, imports);
    let (Some(left), Some(right)) = (symbol(&rule.left), symbol(&rule.right)) else {
        return vec![format!("-- {lean}")];
    };
    let mut hyps = Vec::new();
    for (a, b) in &rule.needs {
        let (Some(a), Some(b)) = (symbol(a), symbol(b)) else {
            return vec![format!("-- {lean}")];
        };
        hyps.push(format!("{a} ≤ {b}"));
    }
    let k = *step_counter;
    *step_counter += 1;
    let mut signature = String::new();
    let mut names = String::new();
    let mut instances = Vec::new();
    let mut discharge = String::new();
    for (i, guard) in rule.guards.iter().enumerate() {
        if let Some(&pi) = kb.prop_idx.get(guard) {
            imports.extend(kb.kb.properties[pi].lean_modules.iter().cloned());
        }
        signature.push_str(&format!("({}) → ", prop_lean_at(kb, guard, "X", true)));
        names.push_str(&format!(" hg{i}"));
        if is_prop_class(kb, guard, true) {
            instances.push(format!("  let := hg{i}"));
            discharge.push_str(" (by first | infer_instance | grind | tauto)");
        } else {
            discharge.push_str(" (by first | assumption | grind | tauto)");
        }
    }
    for (i, hyp) in hyps.iter().enumerate() {
        signature.push_str(&format!("{hyp} → "));
        names.push_str(&format!(" hn{i}"));
        discharge.push_str(" (by first | order | grind | tauto)");
    }
    out.push(format!(
        "have _cr_gen{k} : ∀ (X : Type) [TopologicalSpace X], {signature}{left} ≤ {right} := by"
    ));
    out.push(format!("  intro X _{names}"));
    out.extend(instances);
    out.push(format!("  apply {lean} <;> assumption"));
    out.push(format!("have _cr{k} := @_cr_gen{k} ({sp_lean}) inferInstance"));
    out.push(format!("clear _cr_gen{k}"));
    // `order` does not use implications: add the bound itself when the preceding steps give the
    // hypotheses.
    out.push(format!("try have _bound{k} := _cr{k}{discharge}"));
    out
}

pub(crate) fn render_card_carrier_lean(c: &CardExpr, kb: &KbIndex) -> String {
    match c {
        CardExpr::Nat { value } => format!("Fin {value}"),
        CardExpr::Const { id } if id == "zero" => "Empty".to_string(),
        CardExpr::Const { id } if id == "one" => "Unit".to_string(),
        CardExpr::Const { id } if id == "aleph0" => "ℕ".to_string(),
        CardExpr::Const { id } if id == "c" => "ℝ".to_string(),
        CardExpr::Const { id } if id == "aleph1" => {
            "Quotient.out ((Cardinal.aleph 1) : Cardinal.{0})".to_string()
        }
        CardExpr::Pow { base, exp } => {
            if matches!(base.as_ref(), CardExpr::Nat { value: 2 }) {
                if let CardExpr::Func { func, space } = exp.as_ref() {
                    if func == "size" {
                        return format!("Set ({})", render_space_lean(space, kb));
                    }
                }
            }
            format!("Quotient.out (({}) : Cardinal.{{0}})", render_card_lean(c, kb))
        }
        other => format!(
            "Quotient.out (({}) : Cardinal.{{0}})",
            render_card_lean(other, kb)
        ),
    }
}

pub fn render_card_lean(c: &CardExpr, kb: &KbIndex) -> String {
    match c {
        CardExpr::Nat { value } => format!("({value} : Cardinal)"),
        CardExpr::Const { id } => match id.as_str() {
            "zero" => "0".to_string(),
            "one" => "1".to_string(),
            "aleph0" => "Cardinal.aleph0".to_string(),
            "aleph1" => "Cardinal.aleph 1".to_string(),
            "aleph2" => "Cardinal.aleph 2".to_string(),
            "alephOmega" => "Cardinal.aleph Ordinal.omega0".to_string(),
            "c" => "Cardinal.continuum".to_string(),
            "succC" => "Order.succ Cardinal.continuum".to_string(),
            "powerOne" => "(2 : Cardinal) ^ Cardinal.aleph 1".to_string(),
            "power" => "(2 : Cardinal) ^ Cardinal.continuum".to_string(),
            "bounding" => "TopologyByExample.CardinalCharacteristics.boundingNumber".to_string(),
            "dominating" => "TopologyByExample.CardinalCharacteristics.dominatingNumber".to_string(),
            "splitting" => "TopologyByExample.CardinalCharacteristics.splittingNumber".to_string(),
            "tower" => "TopologyByExample.towerNumber".to_string(),
            "pseudoIntersection" => {
                "TopologyByExample.CardinalCharacteristics.pseudoIntersectionNumber".to_string()
            }
            other => format!("TopologyByExample.Cardinals.{other}"),
        },
        CardExpr::Var { name } => name.clone(),
        CardExpr::Func { func, space } => {
            let sp = render_space_lean(space, kb);
            if func == "size" {
                format!("#({sp})")
            } else {
                format!("TopologyByExample.Cardinals.{func} ({sp})")
            }
        }
        CardExpr::Succ { inner } => format!("Order.succ ({})", render_card_lean(inner, kb)),
        CardExpr::Pow { base, exp } => {
            format!("({}) ^ ({})", render_card_lean(base, kb), render_card_lean(exp, kb))
        }
        CardExpr::Max { left, right } => {
            format!("max ({}) ({})", render_card_lean(left, kb), render_card_lean(right, kb))
        }
        CardExpr::Min { left, right } => {
            format!("min ({}) ({})", render_card_lean(left, kb), render_card_lean(right, kb))
        }
        CardExpr::Mul { left, right } => {
            format!("({}) * ({})", render_card_lean(left, kb), render_card_lean(right, kb))
        }
    }
}

/// Render a `Formula` into a valid Lean 4 `Prop` statement.
/// Note: Lean 4 `∃` uses `(_ : TopologicalSpace x)` while `∀` uses `[TopologicalSpace x]`.
pub fn render_formula_lean(f: &Formula, kb: &KbIndex) -> String {
    match f {
        Formula::True => "True".to_string(),
        Formula::False => "False".to_string(),
        Formula::Not(inner) => format!("¬ ({})", render_formula_lean(inner, kb)),
        Formula::And(items) => items
            .iter()
            .map(|i| format!("({})", render_formula_lean(i, kb)))
            .collect::<Vec<_>>()
            .join(" ∧ "),
        Formula::Or(items) => items
            .iter()
            .map(|i| format!("({})", render_formula_lean(i, kb)))
            .collect::<Vec<_>>()
            .join(" ∨ "),
        Formula::Implies(a, b) => {
            format!("({}) → ({})", render_formula_lean(a, kb), render_formula_lean(b, kb))
        }
        Formula::Iff(a, b) => {
            format!("({}) ↔ ({})", render_formula_lean(a, kb), render_formula_lean(b, kb))
        }
        Formula::Quant {
            quant,
            var,
            sort,
            body,
        } => match (quant, sort) {
            (Quantifier::Exists, Sort::Space) => {
                format!(
                    "∃ ({var} : Type) (_ : TopologicalSpace {var}), {}",
                    render_formula_lean(body, kb)
                )
            }
            (Quantifier::Forall, Sort::Space) => {
                format!(
                    "∀ ({var} : Type) [TopologicalSpace {var}], {}",
                    render_formula_lean(body, kb)
                )
            }
            (Quantifier::Exists, Sort::Card) => {
                format!("∃ ({var} : Cardinal.{{0}}), {}", render_formula_lean(body, kb))
            }
            (Quantifier::Forall, Sort::Card) => {
                format!("∀ ({var} : Cardinal.{{0}}), {}", render_formula_lean(body, kb))
            }
            (Quantifier::Exists, Sort::Ord) => {
                format!("∃ ({var} : Ordinal.{{0}}), {}", render_formula_lean(body, kb))
            }
            (Quantifier::Forall, Sort::Ord) => {
                format!("∀ ({var} : Ordinal.{{0}}), {}", render_formula_lean(body, kb))
            }
            (Quantifier::Exists, Sort::Nat) => {
                format!("∃ ({var} : ℕ), {}", render_formula_lean(body, kb))
            }
            (Quantifier::Forall, Sort::Nat) => {
                format!("∀ ({var} : ℕ), {}", render_formula_lean(body, kb))
            }
            (Quantifier::Exists, Sort::Family) => {
                format!(
                    "∃ (_ι_{var} : Type) ({var} : _ι_{var} → Type) (_ : ∀ _i, TopologicalSpace ({var} _i)), {}",
                    render_formula_lean(body, kb)
                )
            }
            (Quantifier::Forall, Sort::Family) => {
                format!(
                    "∀ (_ι_{var} : Type) ({var} : _ι_{var} → Type) [∀ _i, TopologicalSpace ({var} _i)], {}",
                    render_formula_lean(body, kb)
                )
            }
        },
        Formula::MemberQuant {
            quant,
            var,
            family,
            body,
        } => {
            let member = SpaceExpr::Var {
                name: format!("({family} _i)"),
            };
            let inst = subst_space_formula(body, var, &member);
            match quant {
                Quantifier::Forall => format!("∀ _i, {}", render_formula_lean(&inst, kb)),
                Quantifier::Exists => format!("∃ _i, {}", render_formula_lean(&inst, kb)),
            }
        }
        Formula::Atom(atom) => render_atom_lean(atom, kb),
    }
}

pub fn render_atom_lean(atom: &Atom, kb: &KbIndex) -> String {
    match atom {
        Atom::Prop { prop, space } => {
            let sp = render_space_lean(space, kb);
            if let Some(&pi) = kb.prop_idx.get(prop) {
                if let Some(ref expr) = kb.kb.properties[pi].lean {
                    return subst_x_lean(expr, &sp);
                }
            }
            format!("{prop} ({sp})")
        }
        Atom::Cond { cond, space } => {
            let sp = render_space_lean(space, kb);
            if let Some(&ci) = kb.cond_idx.get(cond) {
                return subst_x_lean(&kb.kb.conditions[ci].lean, &sp);
            }
            format!("{cond} ({sp})")
        }
        Atom::InFamily { space, family, .. } => {
            let sp = render_space_lean(space, kb);
            if family == "discrete-spaces" {
                format!("DiscreteTopology ({sp})")
            } else if family == "indiscrete-spaces" {
                format!("IndiscreteTopology ({sp})")
            } else {
                format!("Nonempty (∃ p, ({sp}) ≃ₜ {family} p)")
            }
        }
        Atom::Embeds {
            source,
            target,
            quals,
        } => {
            let s = render_space_lean(source, kb);
            let t = render_space_lean(target, kb);
            let pred = embed_quals_lean(*quals);
            format!("∃ f : ({s}) → ({t}), {pred}")
        }
        Atom::Surjects {
            source,
            target,
            quals,
        } => {
            let s = render_space_lean(source, kb);
            let t = render_space_lean(target, kb);
            let pred = map_quals_lean(*quals);
            format!("∃ f : ({s}) → ({t}), {pred}")
        }
        Atom::Homeo { left, right } => {
            let l = render_space_lean(left, kb);
            let r = render_space_lean(right, kb);
            format!("Nonempty (({l}) ≃ₜ ({r}))")
        }
        Atom::CardCmp { left, op, right } => {
            let l = render_card_lean(left, kb);
            let r = render_card_lean(right, kb);
            let sym = match op {
                CmpOp::Eq => "=",
                CmpOp::Ne => "≠",
                CmpOp::Lt => "<",
                CmpOp::Le => "≤",
                CmpOp::Gt => ">",
                CmpOp::Ge => "≥",
            };
            format!("({l}) {sym} ({r})")
        }
        Atom::NatCmp { left, op, right } => render_nat_cmp_lean(left, *op, right, kb),
        Atom::Axiom { id } => kb
            .axiom_idx
            .get(id)
            .and_then(|&ai| kb.kb.axioms[ai].lean.clone())
            .unwrap_or_else(|| id.clone()),
    }
}

pub fn render_nat_expr_lean(n: &NatExpr) -> String {
    match n {
        NatExpr::Var { name } => name.clone(),
        NatExpr::Lit { value } => format!("({value} : ℕ)"),
        NatExpr::Inf => "(⊤ : ℕ∞)".to_string(),
        NatExpr::Func { func, space } => format!("{func}({space})"),
        NatExpr::Add { left, right } => {
            format!("({} + {})", render_nat_expr_lean(left), render_nat_expr_lean(right))
        }
        NatExpr::Max { left, right } => {
            format!("max ({}) ({})", render_nat_expr_lean(left), render_nat_expr_lean(right))
        }
        NatExpr::Min { left, right } => {
            format!("min ({}) ({})", render_nat_expr_lean(left), render_nat_expr_lean(right))
        }
    }
}

fn is_pure_nat(n: &NatExpr) -> bool {
    match n {
        NatExpr::Var { .. } | NatExpr::Lit { .. } => true,
        NatExpr::Add { left, right }
        | NatExpr::Max { left, right }
        | NatExpr::Min { left, right } => is_pure_nat(left) && is_pure_nat(right),
        NatExpr::Inf | NatExpr::Func { .. } => false,
    }
}

fn render_nat_cmp_lean(left: &NatExpr, op: CmpOp, right: &NatExpr, kb: &KbIndex) -> String {
    // Clean exact Lean 4 translations for `CoveringDimLe` and `FiniteDimensionalSpace`!
    if let NatExpr::Func { func, space } = left {
        if func == "dim" {
            let sp = render_space_lean(space, kb);
            if matches!((op, right), (CmpOp::Lt, NatExpr::Inf)) {
                return format!("TopologyByExample.FiniteDimensionalSpace ({sp})");
            }
            if matches!((op, right), (CmpOp::Eq, NatExpr::Inf) | (CmpOp::Ge, NatExpr::Inf)) {
                return format!("¬ TopologyByExample.FiniteDimensionalSpace ({sp})");
            }
            if is_pure_nat(right) {
                let r = render_nat_expr_lean(right);
                return match op {
                    CmpOp::Le => format!("TopologyByExample.CoveringDimLe ({sp}) ({r})"),
                    CmpOp::Gt => format!("¬ TopologyByExample.CoveringDimLe ({sp}) ({r})"),
                    CmpOp::Lt => format!("∃ _d : ℕ, _d < ({r}) ∧ TopologyByExample.CoveringDimLe ({sp}) _d"),
                    CmpOp::Ge => format!("∀ _d : ℕ, _d < ({r}) → ¬ TopologyByExample.CoveringDimLe ({sp}) _d"),
                    CmpOp::Eq => match right {
                        NatExpr::Lit { value: 0 } => {
                            format!("TopologyByExample.CoveringDimLe ({sp}) 0")
                        }
                        _ => format!(
                            "TopologyByExample.CoveringDimLe ({sp}) ({r}) ∧ ∀ _d : ℕ, _d < ({r}) → ¬ TopologyByExample.CoveringDimLe ({sp}) _d"
                        ),
                    },
                    CmpOp::Ne => match right {
                        NatExpr::Lit { value: 0 } => {
                            format!("¬ TopologyByExample.CoveringDimLe ({sp}) 0")
                        }
                        _ => format!(
                            "¬ (TopologyByExample.CoveringDimLe ({sp}) ({r}) ∧ ∀ _d : ℕ, _d < ({r}) → ¬ TopologyByExample.CoveringDimLe ({sp}) _d)"
                        ),
                    },
                };
            }
        }
    }
    if is_pure_nat(left) && is_pure_nat(right) {
        let sym = match op {
            CmpOp::Eq => "=",
            CmpOp::Ne => "≠",
            CmpOp::Lt => "<",
            CmpOp::Le => "≤",
            CmpOp::Gt => ">",
            CmpOp::Ge => "≥",
        };
        return format!("({}) {sym} ({})", render_nat_expr_lean(left), render_nat_expr_lean(right));
    }
    let sym = op.symbol();
    format!("True /- {left} {sym} {right} -/")
}

pub fn embed_refl_lean(q: EmbedQuals) -> &'static str {
    match (q.closed, q.open, q.dense) {
        (false, false, false) => "⟨id, Topology.IsEmbedding.id⟩",
        (true, false, false) => "⟨id, Topology.IsClosedEmbedding.id⟩",
        (false, true, false) => "⟨id, Topology.IsOpenEmbedding.id⟩",
        (false, false, true) => "⟨id, Topology.IsEmbedding.id, denseRange_id⟩",
        (true, true, false) => "⟨id, Topology.IsClosedEmbedding.id, Topology.IsOpenEmbedding.id⟩",
        (false, true, true) => "⟨id, Topology.IsOpenEmbedding.id, denseRange_id⟩",
        (true, false, true) => "⟨id, Topology.IsClosedEmbedding.id, denseRange_id⟩",
        (true, true, true) => {
            "⟨id, Topology.IsClosedEmbedding.id, Topology.IsOpenEmbedding.id, denseRange_id⟩"
        }
    }
}

pub fn surject_refl_lean(q: MapQuals) -> &'static str {
    let q = q.close();
    if q.perfect || q.proper {
        "⟨id, continuous_id, IsClosedMap.id, Function.surjective_id, fun _ => by simpa using isCompact_singleton⟩"
    } else if q.cell_like {
        "⟨id, continuous_id, Function.surjective_id, fun _ => ⟨by simpa using isCompact_singleton, by simpa using isConnected_singleton⟩⟩"
    } else if q.monotone {
        "⟨id, continuous_id, Function.surjective_id, fun _ => by simpa using isConnected_singleton⟩"
    } else if q.finite_to_one {
        "⟨id, continuous_id, Function.surjective_id, fun _ => by simpa using Set.finite_singleton _⟩"
    } else if q.light {
        "⟨id, continuous_id, Function.surjective_id, fun _ => by simpa using isTotallyDisconnected_singleton⟩"
    } else if q.open && q.closed {
        "⟨id, continuous_id, IsOpenMap.id, IsClosedMap.id, Function.surjective_id⟩"
    } else if q.open {
        "⟨id, continuous_id, IsOpenMap.id, Function.surjective_id⟩"
    } else if q.closed {
        "⟨id, continuous_id, IsClosedMap.id, Function.surjective_id⟩"
    } else if q.quotient {
        "⟨id, Topology.IsQuotientMap.id⟩"
    } else {
        "⟨id, continuous_id, Function.surjective_id⟩"
    }
}

fn embed_quals_lean(q: EmbedQuals) -> &'static str {
    match (q.closed, q.open, q.dense) {
        (false, false, false) => "Topology.IsEmbedding f",
        (true, false, false) => "Topology.IsClosedEmbedding f",
        (false, true, false) => "Topology.IsOpenEmbedding f",
        (false, false, true) => "Topology.IsEmbedding f ∧ DenseRange f",
        (true, true, false) => "Topology.IsClosedEmbedding f ∧ Topology.IsOpenEmbedding f",
        (false, true, true) => "Topology.IsOpenEmbedding f ∧ DenseRange f",
        (true, false, true) => "Topology.IsClosedEmbedding f ∧ DenseRange f",
        (true, true, true) => {
            "Topology.IsClosedEmbedding f ∧ Topology.IsOpenEmbedding f ∧ DenseRange f"
        }
    }
}

/// Strengthen `hf` once the source is known compact and the target Hausdorff.
const DERIVE_CLOSED_EMBEDDING: &str =
    "  have hf := Continuous.isClosedEmbedding hf.continuous hf.injective";

/// Derive `hclosed` (and `hq` when `term` uses it) for a continuous surjection from a compact
/// space onto a Hausdorff space.
fn derive_closed_map_lines(term: &str) -> Vec<String> {
    let mut lines = vec!["  have hclosed : IsClosedMap f := hf.isClosedMap".to_string()];
    if term.contains("hq") {
        lines.push(
            "  have hq : Topology.IsQuotientMap f := hclosed.isQuotientMap hf hsurj".to_string(),
        );
    }
    lines
}

/// The given maps, with homeomorphisms stated with just the qualifiers `embed` or `map`.
fn restate(parts: &[GivenMap], embed: EmbedQuals, map: MapQuals) -> Vec<GivenMap> {
    parts
        .iter()
        .map(|p| {
            if p.is_homeo() {
                GivenMap { embed_quals: embed, map_quals: map, ..p.clone() }
            } else {
                p.clone()
            }
        })
        .collect()
}

/// `⟨e, …⟩ : ∃ f, …` for a homeomorphism `e`, following `embed_quals_lean`.
fn homeo_embedding(e: &str, q: EmbedQuals) -> String {
    let mut facts = vec![e.to_string()];
    if q.closed {
        facts.push(format!("{e}.isClosedEmbedding"));
    }
    if q.open {
        facts.push(format!("{e}.isOpenEmbedding"));
    }
    if !q.closed && !q.open {
        facts.push(format!("{e}.isEmbedding"));
    }
    if q.dense {
        facts.push(format!("{e}.surjective.denseRange"));
    }
    format!("⟨{}⟩", facts.join(", "))
}

/// `⟨e, …⟩ : ∃ f, …` for a homeomorphism `e`, following `map_quals_lean`.
fn homeo_surjection(e: &str, q: MapQuals) -> String {
    let q = q.close();
    let compact = format!("{e}.isClosedEmbedding.isCompact_preimage isCompact_singleton");
    let connected = format!("{e}.isConnected_preimage.mpr isConnected_singleton");
    let (cont, surj) = (format!("{e}.continuous"), format!("{e}.surjective"));
    let facts = if q.perfect || q.proper {
        format!("{cont}, {e}.isClosedMap, {surj}, fun _ ↦ {compact}")
    } else if q.cell_like {
        format!("{cont}, {surj}, fun _ ↦ ⟨{compact}, {connected}⟩")
    } else if q.monotone {
        format!("{cont}, {surj}, fun _ ↦ {connected}")
    } else if q.finite_to_one {
        format!("{cont}, {surj}, fun _ ↦ (Set.finite_singleton _).preimage {e}.injective.injOn")
    } else if q.light {
        format!("{cont}, {surj}, fun _ _ ht _ ↦ (Set.subsingleton_singleton.preimage {e}.injective).anti ht")
    } else if q.open && q.closed {
        format!("{cont}, {e}.isOpenMap, {e}.isClosedMap, {surj}")
    } else if q.open {
        format!("{cont}, {e}.isOpenMap, {surj}")
    } else if q.closed {
        format!("{cont}, {e}.isClosedMap, {surj}")
    } else if q.quotient {
        format!("{e}.isQuotientMap")
    } else {
        format!("{cont}, {surj}")
    };
    format!("⟨{e}, {facts}⟩")
}

fn homeo_map(relation: &str, symm: bool, embed: EmbedQuals, map: MapQuals) -> String {
    let e = if symm { "e.symm" } else { "e" };
    if relation == "embeds" { homeo_embedding(e, embed) } else { homeo_surjection(e, map) }
}

/// The homeomorphism given by a closed dense embedding `f`.
fn closed_dense_homeo(embedding: &str, closed: &str, dense: &str) -> String {
    format!(
        "⟨({embedding}).toHomeomorphOfSurjective (Set.range_eq_univ.mp \
         (({closed}).isClosed_range.closure_eq.symm.trans ({dense}).closure_range))⟩"
    )
}

/// Steps deriving `Nonempty (left ≃ₜ right)` for a homeomorphism which the query does not state.
fn homeo_steps(
    tag: &str,
    origin: &HomeoOrigin,
    spaces: &[SpaceExpr],
    kb: &KbIndex,
    imports: &mut BTreeSet<String>,
) -> Vec<String> {
    let HomeoOrigin::ClosedDense(edge) = origin else { return Vec::new() };
    let (stated, derive_closed) = edge.quals_for(CLOSED_DENSE);
    let (Some(source), Some(target), Some(_)) =
        (spaces.get(edge.source), spaces.get(edge.target), edge.asserted)
    else {
        return Vec::new();
    };
    let (source, target) = (render_space_lean(source, kb), render_space_lean(target, kb));
    let quals = (stated, MapQuals::CONTINUOUS);
    let mut lines = map_steps(&format!("{tag}_h"), "embeds", &edge.parts, quals, spaces, kb, imports);
    let mut names = vec!["f"];
    if stated.closed {
        names.push("hc");
    }
    if stated.open {
        names.push("ho");
    }
    if !stated.closed && !stated.open {
        names.push("he");
    }
    names.push("hd");
    let embedding = if stated.closed {
        "hc.isEmbedding"
    } else if stated.open {
        "ho.isEmbedding"
    } else {
        "he"
    };
    let (sig, binders, closed) = if derive_closed {
        (
            format!("CompactSpace ({source}) → T2Space ({target}) → "),
            " _ _",
            format!("({embedding}).continuous.isClosedEmbedding ({embedding}).injective"),
        )
    } else {
        (String::new(), "", "hc".to_string())
    };
    lines.push(format!(
        "have _homeo{tag} : (∃ f : ({source}) → ({target}), {}) → {sig}Nonempty (({source}) ≃ₜ ({target})) :=",
        embed_quals_lean(stated)
    ));
    lines.push(format!(
        "  fun ⟨{}⟩{binders} ↦ {}",
        names.join(", "),
        closed_dense_homeo(embedding, &closed, "hd")
    ));
    lines
}

/// The Lean statement of `guard`.
fn space_guard_lean(guard: &SpaceGuard, space: &str, kb: &KbIndex) -> String {
    if guard.is_condition {
        cond_lean_at(kb, &guard.name, space)
    } else {
        prop_lean_at(kb, &guard.name, space, true)
    }
}

fn space_guard_modules<'a>(guard: &SpaceGuard, kb: &'a KbIndex) -> &'a [String] {
    let modules = if guard.is_condition {
        kb.cond_idx.get(&guard.name).map(|&i| &kb.kb.conditions[i].lean_modules)
    } else {
        kb.prop_idx.get(&guard.name).map(|&i| &kb.kb.properties[i].lean_modules)
    };
    modules.map(Vec::as_slice).unwrap_or_default()
}

/// Steps supplying `∃ f, …` with the given qualifiers for the composite of `parts`: one for each map
/// that the query does not state, and one composing them if there are several.
fn map_steps(
    tag: &str,
    relation: &str,
    parts: &[GivenMap],
    (embed, map): (EmbedQuals, MapQuals),
    spaces: &[SpaceExpr],
    kb: &KbIndex,
    imports: &mut BTreeSet<String>,
) -> Vec<String> {
    let exprs = |id: usize| spaces.get(id).map(|e| render_space_lean(e, kb));
    let parts = restate(parts, embed, map);
    let mut lines = Vec::new();
    for (i, p) in parts.iter().enumerate() {
        let Some(derivation) = p.derivation.as_deref() else { continue };
        let (Some(source), Some(target)) = (exprs(p.source), exprs(p.target)) else { continue };
        let pred = if relation == "embeds" { embed_quals_lean(p.embed_quals) } else { map_quals_lean(p.map_quals) };
        let goal = format!("(∃ f : ({source}) → ({target}), {pred})");
        let (premises, term) = match derivation {
            MapDerivation::Homeo { origin, symm } => {
                lines.extend(homeo_steps(&format!("{tag}_{i}"), origin, spaces, kb, imports));
                let (left, right) = if *symm { (&target, &source) } else { (&source, &target) };
                let term = homeo_map(relation, *symm, p.embed_quals, p.map_quals);
                (format!("Nonempty (({left}) ≃ₜ ({right})) → "), format!("fun ⟨e⟩ ↦ {term}"))
            }
            MapDerivation::Structural { lean, .. } if lean.is_empty() => continue,
            MapDerivation::Structural { lean, lean_module, guards } => {
                if !lean_module.is_empty() {
                    imports.insert(lean_module.clone());
                }
                let mut sig = String::new();
                for guard in guards {
                    imports.extend(space_guard_modules(guard, kb).iter().cloned());
                    let space = exprs(guard.space).unwrap_or_default();
                    sig.push_str(&format!("({}) → ", space_guard_lean(guard, &space, kb)));
                }
                (sig, lean.clone())
            }
        };
        lines.push(format!("have _map{tag}_{i} : {premises}{goal} := {term}"));
    }
    if parts.len() >= 2 {
        let term = if relation == "embeds" {
            composite_embedding_term(&parts, embed)
        } else {
            composite_surjection_term(&parts, map)
        };
        if let Some((term, statement)) = term.zip(composite_statement(relation, &parts, embed, map, exprs)) {
            lines.push(format!("have _comp{tag} : {statement} :="));
            lines.push(format!("  {term}"));
        }
    }
    lines
}

/// A term for the hypothesis stating the given map `p`: found in the context, or derived.
fn given_map_arg(
    p: &GivenMap,
    relation: &str,
    space: &dyn Fn(usize) -> Option<String>,
    kb: &KbIndex,
) -> Option<String> {
    let Some(derivation) = p.derivation.as_deref() else { return Some("(by tauto)".to_string()) };
    let (source, target) = (space(p.source)?, space(p.target)?);
    match derivation {
        MapDerivation::Homeo { origin, symm } => {
            let (left, right) = if *symm { (target, source) } else { (source, target) };
            let known = match homeo_goal_term(origin, space, kb) {
                Some(term) => term,
                None => "(by tauto)".to_string(),
            };
            let term = homeo_map(relation, *symm, p.embed_quals, p.map_quals);
            Some(format!(
                "(by have h_homeo : Nonempty (({left}) ≃ₜ ({right})) := {known}; exact h_homeo.elim fun e ↦ {term})"
            ))
        }
        MapDerivation::Structural { lean, guards, .. } => {
            if lean.is_empty() {
                return None;
            }
            let pred = if relation == "embeds" { embed_quals_lean(p.embed_quals) } else { map_quals_lean(p.map_quals) };
            let mut sig = String::new();
            for guard in guards {
                sig.push_str(&format!("({}) → ", space_guard_lean(guard, &space(guard.space)?, kb)));
            }
            let args = " (by first | assumption | infer_instance | tauto | exact not_isEmpty_iff.mp (by tauto) | grind)".repeat(guards.len());
            Some(format!("((show {sig}∃ f : ({source}) → ({target}), {pred} from {lean}){args})"))
        }
    }
}

/// A term proving `Nonempty (left ≃ₜ right)` for a homeomorphism obtained from an embedding.
pub fn homeo_goal_term(
    origin: &HomeoOrigin,
    space: &dyn Fn(usize) -> Option<String>,
    kb: &KbIndex,
) -> Option<String> {
    let HomeoOrigin::ClosedDense(edge) = origin else { return None };
    let embedding = embedding_goal_term(edge, CLOSED_DENSE, space, kb)?;
    let homeo = closed_dense_homeo("hc.isEmbedding", "hc", "hd");
    let (source, target) = (space(edge.source)?, space(edge.target)?);
    let pred = embed_quals_lean(CLOSED_DENSE);
    Some(format!(
        "(by obtain ⟨f, hc, hd⟩ : ∃ f : ({source}) → ({target}), {pred} := {embedding}; exact {homeo})"
    ))
}

/// The modules needed by the goal terms for a composite of `parts`.
pub fn map_modules(parts: &[GivenMap]) -> Vec<String> {
    parts
        .iter()
        .filter_map(|p| p.derivation.as_deref())
        .flat_map(|d| match d {
            MapDerivation::Structural { lean_module, .. } if !lean_module.is_empty() => vec![lean_module.clone()],
            MapDerivation::Homeo { origin: HomeoOrigin::ClosedDense(edge), .. } => map_modules(&edge.parts),
            _ => Vec::new(),
        })
        .collect()
}

/// `(∃ f₁, …) → … → (∃ f, …)`: the given maps yield their composite with the stated qualifiers.
fn composite_statement(
    relation: &str,
    parts: &[GivenMap],
    embed: EmbedQuals,
    map: MapQuals,
    space: impl Fn(usize) -> Option<String>,
) -> Option<String> {
    let exists = |source: usize, target: usize, e: EmbedQuals, m: MapQuals| {
        let pred = if relation == "embeds" { embed_quals_lean(e) } else { map_quals_lean(m) };
        Some(format!("(∃ f : ({}) → ({}), {pred})", space(source)?, space(target)?))
    };
    let mut out = String::new();
    for p in parts {
        out.push_str(&exists(p.source, p.target, p.embed_quals, p.map_quals)?);
        out.push_str(" → ");
    }
    out.push_str(&exists(parts.first()?.source, parts.last()?.target, embed, map)?);
    Some(out)
}

/// `h_n.comp (… (h₂.comp h₁))`, for facts that compose in the order of `Function.comp`.
fn comp_chain(facts: impl IntoIterator<Item = String>) -> String {
    facts
        .into_iter()
        .reduce(|acc, h| format!("({h}.comp {acc})"))
        .unwrap_or_default()
}

fn composite_function(n: usize) -> String {
    (1..n).fold("f0".to_string(), |acc, i| format!("(f{i} ∘ {acc})"))
}

/// A proof of `composite_statement` for embeddings; `None` unless each part has the qualifiers `goal`.
fn composite_embedding_term(parts: &[GivenMap], goal: EmbedQuals) -> Option<String> {
    if parts.is_empty() || !parts.iter().all(|p| p.embed_quals.entails(goal)) {
        return None;
    }
    let binders: Vec<String> = parts
        .iter()
        .enumerate()
        .map(|(i, p)| {
            let q = p.embed_quals;
            let mut names = vec![format!("f{i}")];
            if q.closed {
                names.push(format!("hc{i}"));
            }
            if q.open {
                names.push(format!("ho{i}"));
            }
            if !q.closed && !q.open {
                names.push(format!("he{i}"));
            }
            if q.dense {
                names.push(format!("hd{i}"));
            }
            format!("⟨{}⟩", names.join(", "))
        })
        .collect();
    let embedding = |(i, p): (usize, &GivenMap)| {
        if p.embed_quals.closed {
            format!("hc{i}.isEmbedding")
        } else if p.embed_quals.open {
            format!("ho{i}.isEmbedding")
        } else {
            format!("he{i}")
        }
    };
    let n = parts.len();
    let mut facts = Vec::new();
    if goal.closed {
        facts.push(comp_chain((0..n).map(|i| format!("hc{i}"))));
    }
    if goal.open {
        facts.push(comp_chain((0..n).map(|i| format!("ho{i}"))));
    }
    if !goal.closed && !goal.open {
        facts.push(comp_chain(parts.iter().enumerate().map(embedding)));
    }
    if goal.dense {
        let dense = (1..n).fold("hd0".to_string(), |acc, i| {
            format!("(hd{i}.comp {acc} {}.continuous)", embedding((i, &parts[i])))
        });
        facts.push(dense);
    }
    Some(format!(
        "fun {} => ⟨{}, {}⟩",
        binders.join(" "),
        composite_function(n),
        facts.join(", ")
    ))
}

/// A proof of `composite_statement` for continuous surjections, where `goal` asks for no more than
/// open, closed and quotient maps; `None` if the stated forms of the parts do not give it.
fn composite_surjection_term(parts: &[GivenMap], goal: MapQuals) -> Option<String> {
    let goal = goal.close();
    if parts.is_empty()
        || goal != goal.stated_topological()
        || !parts.iter().all(|p| p.map_quals.stated_topological().entails(goal))
    {
        return None;
    }
    let binders: Vec<String> = parts
        .iter()
        .enumerate()
        .map(|(i, p)| {
            let q = p.map_quals.close();
            let shown = q.stated_topological();
            if shown.quotient && !shown.open && !shown.closed {
                return format!("⟨f{i}, hq{i}⟩");
            }
            let mut names = vec![format!("f{i}"), format!("hf{i}")];
            if shown.open {
                names.push(format!("ho{i}"));
            }
            if shown.closed {
                names.push(format!("hc{i}"));
            }
            names.push(format!("hs{i}"));
            if q.perfect || q.proper || q.cell_like || q.monotone || q.finite_to_one || q.light {
                names.push("_".to_string());
            }
            format!("⟨{}⟩", names.join(", "))
        })
        .collect();
    let n = parts.len();
    let shown = |i: usize| parts[i].map_quals.stated_topological();
    let only_quotient = |i: usize| shown(i).quotient && !shown(i).open && !shown(i).closed;
    let mut facts = Vec::new();
    if goal.quotient && !goal.open && !goal.closed {
        facts.push(comp_chain((0..n).map(|i| {
            if shown(i).open {
                format!("(ho{i}.isQuotientMap hf{i} hs{i})")
            } else if shown(i).closed {
                format!("(hc{i}.isQuotientMap hf{i} hs{i})")
            } else {
                format!("hq{i}")
            }
        })));
    } else {
        facts.push(comp_chain((0..n).map(|i| {
            if only_quotient(i) { format!("hq{i}.continuous") } else { format!("hf{i}") }
        })));
        if goal.open {
            facts.push(comp_chain((0..n).map(|i| format!("ho{i}"))));
        }
        if goal.closed {
            facts.push(comp_chain((0..n).map(|i| format!("hc{i}"))));
        }
        facts.push(comp_chain((0..n).map(|i| {
            if only_quotient(i) { format!("hq{i}.surjective") } else { format!("hs{i}") }
        })));
    }
    Some(format!(
        "fun {} => ⟨{}, {}⟩",
        binders.join(" "),
        composite_function(n),
        facts.join(", ")
    ))
}

/// A term proving `∃ f, …` with the qualifiers `goal` from hypotheses that state the given maps of
/// `edge`, together with compactness of the source and the T₂ property of the target if needed.
pub fn embedding_goal_term(
    edge: &EmbedEdge,
    goal: EmbedQuals,
    space: &dyn Fn(usize) -> Option<String>,
    kb: &KbIndex,
) -> Option<String> {
    let (stated, derive_closed) = edge.quals_for(goal);
    let base = if derive_closed { EmbedQuals { closed: false, ..goal } } else { goal };
    edge.asserted.filter(|_| stated.entails(base))?;
    let parts = restate(&edge.parts, base, MapQuals::CONTINUOUS);
    let term = composite_embedding_term(&parts, base)?;
    let (src, tgt) = (space(edge.source)?, space(edge.target)?);
    let statement = composite_statement("embeds", &parts, base, MapQuals::CONTINUOUS, space)?;
    let derived = derive_closed.then(|| {
        let mut names = vec!["f"];
        let mut facts = vec!["hf.continuous.isClosedEmbedding hf.injective"];
        if base.open {
            names.push("ho");
            facts.push("ho");
        } else {
            names.push("hf");
        }
        if base.dense {
            names.push("hd");
            facts.push("hd");
        }
        let hf = if base.open { "have hf := ho.isEmbedding; " } else { "" };
        (names.join(", "), hf, facts.join(", "))
    });
    let args = parts.iter().map(|p| given_map_arg(p, "embeds", space, kb)).collect::<Option<Vec<_>>>()?;
    Some(goal_term(&statement, &term, &args, &src, &tgt, derived))
}

/// The analogue of `embedding_goal_term` for continuous surjections. A condition on fibres is only
/// carried over from a single given map.
pub fn surjection_goal_term(
    edge: &SurjEdge,
    goal: MapQuals,
    space: &dyn Fn(usize) -> Option<String>,
    kb: &KbIndex,
) -> Option<String> {
    let goal = goal.close();
    let (stated, derive_closed) = edge.quals_for(goal);
    edge.asserted.filter(|_| derive_closed || stated.entails(goal))?;
    let (src, tgt) = (space(edge.source)?, space(edge.target)?);
    if let ([p], true) = (&restate(&edge.parts, EmbedQuals::BARE, goal)[..], goal != goal.stated_topological()) {
        if p.is_homeo() {
            return given_map_arg(p, "surjects", space, kb);
        }
    }
    if goal != goal.stated_topological() {
        if derive_closed || edge.parts.len() != 1 {
            return None;
        }
        let pred = map_quals_lean(stated);
        return Some(format!(
            "(by have h_map : ∃ f : ({src}) → ({tgt}), {pred} := (by tauto); rcases h_map with ⟨f, hf⟩; exact ⟨f, by tauto⟩)"
        ));
    }
    let base = if derive_closed { MapQuals { open: goal.open, ..MapQuals::CONTINUOUS }.close() } else { goal };
    let parts = restate(&edge.parts, EmbedQuals::BARE, base);
    let term = composite_surjection_term(&parts, base)?;
    let statement = composite_statement("surjects", &parts, EmbedQuals::BARE, base, space)?;
    let derived = derive_closed.then(|| match (goal.open, goal.closed) {
        (true, _) => ("f, hf, ho, hs".to_string(), "", "hf, ho, hf.isClosedMap, hs".to_string()),
        (false, true) => ("f, hf, hs".to_string(), "", "hf, hf.isClosedMap, hs".to_string()),
        (false, false) => {
            ("f, hf, hs".to_string(), "", "hf.isClosedMap.isQuotientMap hf hs".to_string())
        }
    });
    let args = parts.iter().map(|p| given_map_arg(p, "surjects", space, kb)).collect::<Option<Vec<_>>>()?;
    Some(goal_term(&statement, &term, &args, &src, &tgt, derived))
}

/// Applies `term : statement` to hypotheses found in the context. With `derived`, given as names
/// for the resulting map and its properties, a tactic and the final facts, it then uses that the
/// source is compact and the target T₂.
fn goal_term(
    statement: &str,
    term: &str,
    args: &[String],
    src: &str,
    tgt: &str,
    derived: Option<(String, &str, String)>,
) -> String {
    let args = args.join(" ");
    let applied = format!("(show {statement} from {term}) {args}");
    match derived {
        None => format!("({applied})"),
        Some((names, tactic, facts)) => format!(
            "(by have : CompactSpace ({src}) := (by tauto); have : T2Space ({tgt}) := (by tauto); obtain ⟨{names}⟩ := {applied}; {tactic}exact ⟨f, {facts}⟩)"
        ),
    }
}

fn map_quals_lean(q: MapQuals) -> &'static str {
    let q = q.close();
    if q.perfect || q.proper {
        "Continuous f ∧ IsClosedMap f ∧ Function.Surjective f ∧ ∀ y, IsCompact (f ⁻¹' {y})"
    } else if q.cell_like {
        "Continuous f ∧ Function.Surjective f ∧ ∀ y, IsCompact (f ⁻¹' {y}) ∧ IsConnected (f ⁻¹' {y})"
    } else if q.monotone {
        "Continuous f ∧ Function.Surjective f ∧ ∀ y, IsConnected (f ⁻¹' {y})"
    } else if q.finite_to_one {
        "Continuous f ∧ Function.Surjective f ∧ ∀ y, (f ⁻¹' {y}).Finite"
    } else if q.light {
        "Continuous f ∧ Function.Surjective f ∧ ∀ y, IsTotallyDisconnected (f ⁻¹' {y})"
    } else if q.open && q.closed {
        "Continuous f ∧ IsOpenMap f ∧ IsClosedMap f ∧ Function.Surjective f"
    } else if q.open {
        "Continuous f ∧ IsOpenMap f ∧ Function.Surjective f"
    } else if q.closed {
        "Continuous f ∧ IsClosedMap f ∧ Function.Surjective f"
    } else if q.quotient {
        "Topology.IsQuotientMap f"
    } else {
        "Continuous f ∧ Function.Surjective f"
    }
}

fn subst_x_lean(template: &str, space: &str) -> String {
    // Substituting the query variable x into "∀ x : X, ... Set X" would
    // turn the second occurrence into a reference to the bound point.
    // Bind the whole carrier expression outside the property's binders.
    if template.contains(['∀', '∃', '↦']) && space != "X" {
        return format!("(let X := ({space}); {template})");
    }
    let mut out = String::with_capacity(template.len() + space.len());
    let chars: Vec<char> = template.chars().collect();
    for (i, &c) in chars.iter().enumerate() {
        if c == 'X' {
            let prev_ok = i == 0 || !(chars[i - 1].is_alphanumeric() || chars[i - 1] == '_');
            let next_ok =
                i + 1 == chars.len() || !(chars[i + 1].is_alphanumeric() || chars[i + 1] == '_');
            if prev_ok && next_ok {
                out.push('(');
                out.push_str(space);
                out.push(')');
                continue;
            }
        }
        out.push(c);
    }
    out
}

/// Render a full `ProofNode` into English prose + self-contained Lean 4 theorem.
pub fn render_proof(
    node: &ProofNode,
    formula: &Formula,
    is_positive: bool,
    axioms: &[String],
    card_assumptions: &[(CardExpr, CmpOp, CardExpr)],
    kb: &KbIndex,
) -> RenderedProof {
    let mut english_lines = Vec::new();
    let mut lean_lines = Vec::new();
    let mut cited_theorems = BTreeSet::new();
    let mut cited_spaces = BTreeSet::new();
    let mut imports = BTreeSet::new();
    let mut witnesses = Vec::new();

    imports.insert("TopologyByExample.Prelude".to_string());
    collect_formula_imports(formula, kb, &mut imports);

    // Emit polarity-aligned proof against the surface `formula` (with `negated = !is_positive`).
    emit_proof(
        node,
        formula,
        !is_positive,
        kb,
        0,
        &mut english_lines,
        &mut lean_lines,
        &mut cited_theorems,
        &mut cited_spaces,
        &mut imports,
        &mut witnesses,
    );

    let stmt = if is_positive {
        render_formula_lean(formula, kb)
    } else {
        format!("¬ ({})", render_formula_lean(formula, kb))
    };

    let mut axiom_binders = String::new();
    for (i, ax) in axioms.iter().enumerate() {
        let (aid, pos) = if let Some(rest) = ax.strip_prefix('~') {
            (rest, false)
        } else {
            (ax.as_str(), true)
        };
        if let Some(&ai) = kb.axiom_idx.get(aid) {
            imports.extend(kb.kb.axioms[ai].lean_modules.iter().cloned());
            if let Some(ref lean_stmt) = kb.kb.axioms[ai].lean {
                let st = if pos {
                    lean_stmt.clone()
                } else {
                    format!("¬ ({lean_stmt})")
                };
                axiom_binders.push_str(&format!(" (h_ax{i} : {st})"));
            }
        }
    }
    for (i, (left, op, right)) in card_assumptions.iter().enumerate() {
        collect_card_imports(left, kb, &mut imports);
        collect_card_imports(right, kb, &mut imports);
        let atom = Atom::CardCmp {
            left: left.clone(),
            op: *op,
            right: right.clone(),
        };
        let st = render_atom_lean(&atom, kb);
        axiom_binders.push_str(&format!(" (h_card{i} : {st})"));
    }

    let mut lean = String::new();
    for imp in &imports {
        lean.push_str(&format!("import {imp}\n"));
    }
    lean.push_str("\nopen Set Filter Topology Cardinal\n\n");
    lean.push_str(&format!(
        "theorem query_result{axiom_binders} :\n    {stmt} := by\n"
    ));
    for line in &lean_lines {
        lean.push_str(line);
        lean.push('\n');
    }
    // Bind `required_pos_<ax>` / `required_neg_<ax>` placeholders used by axiom-dependent spaces to `h_ax<i>`!
    for (i, ax) in axioms.iter().enumerate() {
        let (aid, pos) = if let Some(rest) = ax.strip_prefix('~') {
            (rest, false)
        } else {
            (ax.as_str(), true)
        };
        let prefix = if pos { "required_pos_" } else { "required_neg_" };
        let snake = aid.replace('-', "_");
        lean = lean.replace(&format!("{prefix}{snake}"), &format!("h_ax{i}"));
        lean = lean.replace(&format!("{prefix}{aid}"), &format!("h_ax{i}"));
    }

    RenderedProof {
        english: english_lines.join("\n"),
        lean,
        cited_theorems: cited_theorems.into_iter().collect(),
        cited_spaces: cited_spaces.into_iter().collect(),
        witness_assignments: witnesses,
    }
}

fn proof_contains_witness(node: &ProofNode) -> bool {
    match node {
        ProofNode::ExistsSpace { .. }
        | ProofNode::ExistsCard { .. }
        | ProofNode::ExistsNat { .. }
        | ProofNode::ExistsConstFamily { .. } => true,
        ProofNode::ForallIntro { body, .. } | ProofNode::WithLemmas { body, .. } => {
            proof_contains_witness(body)
        }
        ProofNode::OrIntro { inner, .. } | ProofNode::OrGuarded { inner, .. } => {
            proof_contains_witness(inner)
        }
        ProofNode::AndIntro { items } => items.iter().any(proof_contains_witness),
        ProofNode::Trivial
        | ProofNode::FamilyProductPreservation { .. }
        | ProofNode::DirectAtom { .. }
        | ProofNode::ByContradiction { .. } => false,
    }
}

#[allow(clippy::too_many_arguments)]
fn emit_proof(
    node: &ProofNode,
    surface: &Formula,
    negated: bool,
    kb: &KbIndex,
    indent: usize,
    english: &mut Vec<String>,
    lean: &mut Vec<String>,
    theorems: &mut BTreeSet<String>,
    spaces: &mut BTreeSet<String>,
    imports: &mut BTreeSet<String>,
    witnesses: &mut Vec<(String, String)>,
) {
    let pad = "  ".repeat(indent + 1);
    let epad = "  ".repeat(indent);

    // Unwrap surface `Not` cleanly:
    // - If `negated` is true, Lean goal is `¬ (¬ A)` -> `classical; rw [not_not]` and recurse on `(A, false)`.
    // - If `negated` is false, Lean goal is already `¬ A` -> recurse on `(A, true)` with zero extra tactics.
    if let Formula::Not(inner) = surface {
        if negated {
            lean.push(format!("{pad}classical"));
            lean.push(format!("{pad}rw [not_not]"));
            emit_proof(
                node, inner, false, kb, indent, english, lean, theorems, spaces, imports, witnesses,
            );
        } else {
            emit_proof(
                node, inner, true, kb, indent, english, lean, theorems, spaces, imports, witnesses,
            );
        }
        return;
    }

    match node {
        ProofNode::Trivial => {
            english.push(format!("{epad}Holds trivially."));
            lean.push(format!("{pad}trivial"));
        }
        ProofNode::ForallIntro { var, sort, body } => {
            if proof_contains_witness(body) {
                english.push(format!("{epad}For any {sort} `{var}`:"));
            }
            let next_surface = match surface {
                Formula::Quant { body: b, .. } => b.as_ref(),
                other => other,
            };
            if negated {
                // Goal is `¬ (∃ (var : ...), B)`
                lean.push(format!("{pad}classical"));
                match sort {
                    Sort::Space => {
                        lean.push(format!("{pad}rw [not_exists]; intro {var}"));
                        lean.push(format!("{pad}rw [not_exists]; intro _t_{var}; let := _t_{var}"));
                    }
                    Sort::Family => {
                        lean.push(format!("{pad}rw [not_exists]; intro _ι_{var}"));
                        lean.push(format!("{pad}rw [not_exists]; intro {var}"));
                        lean.push(format!("{pad}rw [not_exists]; intro _tf_{var}; let := _tf_{var}"));
                    }
                    Sort::Card | Sort::Ord | Sort::Nat => {
                        lean.push(format!("{pad}rw [not_exists]; intro {var}"));
                    }
                }
            } else {
                // Goal is `∀ (var : ...), B`
                match sort {
                    Sort::Space => lean.push(format!("{pad}intro {var} _")),
                    Sort::Family => lean.push(format!("{pad}intro _ι_{var} {var} _")),
                    Sort::Card | Sort::Ord | Sort::Nat => lean.push(format!("{pad}intro {var}")),
                }
            }
            emit_proof(
                body, next_surface, negated, kb, indent, english, lean, theorems, spaces, imports,
                witnesses,
            );
        }
        ProofNode::ExistsSpace { var, witness, body } => {
            let eng_w = render_space_english(witness, kb);
            let lean_w = render_space_lean(witness, kb);
            collect_space_imports(witness, kb, imports);
            if let SpaceExpr::Named { id } = witness {
                spaces.insert(id.clone());
            }
            witnesses.push((var.clone(), witness.to_string()));
            english.push(format!("{epad}Take `{var}` = {eng_w} (`{witness}`)."));

            let next_surface = match surface {
                Formula::Quant { body: b, .. } => subst_space_formula(b, var, witness),
                other => subst_space_formula(other, var, witness),
            };

            if negated {
                // Goal is `¬ (∀ (var : Type) [TopologicalSpace var], B)`
                lean.push(format!("{pad}classical"));
                lean.push(format!("{pad}rw [not_forall]; refine ⟨{lean_w}, ?_⟩"));
                lean.push(format!("{pad}rw [not_forall]; refine ⟨inferInstance, ?_⟩"));
            } else {
                // Goal is `∃ (var : Type) (_ : TopologicalSpace var), B`
                lean.push(format!("{pad}refine ⟨{lean_w}, inferInstance, ?_⟩"));
            }
            emit_proof(
                body,
                &next_surface,
                negated,
                kb,
                indent,
                english,
                lean,
                theorems,
                spaces,
                imports,
                witnesses,
            );
        }
        ProofNode::ExistsNat { var, witness, body } => {
            let lean_w = render_nat_expr_lean(witness);
            collect_nat_imports(witness, kb, imports);
            witnesses.push((var.clone(), witness.to_string()));
            english.push(format!("{epad}Take `{var}` = {witness}."));
            let next_surface = match surface {
                Formula::Quant { body: b, .. } => subst_nat_formula(b, var, witness),
                other => subst_nat_formula(other, var, witness),
            };
            if negated {
                lean.push(format!("{pad}classical"));
                lean.push(format!("{pad}rw [not_forall]; refine ⟨{lean_w}, ?_⟩"));
            } else {
                lean.push(format!("{pad}refine ⟨{lean_w}, ?_⟩"));
            }
            emit_proof(
                body,
                &next_surface,
                negated,
                kb,
                indent,
                english,
                lean,
                theorems,
                spaces,
                imports,
                witnesses,
            );
        }
        ProofNode::ExistsConstFamily {
            var,
            index_exp,
            member,
            prod,
            body,
        } => {
            let eng_m = render_space_english(member, kb);
            let lean_m = render_space_lean(member, kb);
            collect_space_imports(member, kb, imports);
            collect_space_imports(prod, kb, imports);
            if let Some(exp) = index_exp {
                collect_card_imports(exp, kb, imports);
            }
            if let SpaceExpr::Named { id } = member {
                spaces.insert(id.clone());
            }
            let (idx_display, idx_lean, eng_desc) = match index_exp {
                None => (
                    "ℕ".to_string(),
                    "ℕ".to_string(),
                    format!("the constant countable family of copies of {eng_m} (`ℕ → {member}`)"),
                ),
                Some(exp) => {
                    let exp_lean = render_card_lean(exp, kb);
                    (
                        exp.to_string(),
                        format!("Quotient.out (({exp_lean}) : Cardinal.{{0}})"),
                        format!("the constant family of {exp} copies of {eng_m} (`{exp} → {member}`)"),
                    )
                }
            };
            witnesses.push((var.clone(), format!("{idx_display} → {member}")));
            english.push(format!(
                "{epad}Take `{var}` = {eng_desc}, whose Tychonoff product is `{prod}`."
            ));
            let next_surface = match surface {
                Formula::Quant { body: b, .. } => subst_family_const_formula(b, var, member, prod),
                other => subst_family_const_formula(other, var, member, prod),
            };
            if negated {
                lean.push(format!("{pad}classical"));
                lean.push(format!("{pad}rw [not_forall]; refine ⟨{idx_lean}, ?_⟩"));
                lean.push(format!("{pad}rw [not_forall]; refine ⟨fun _ => ({lean_m}), ?_⟩"));
                lean.push(format!("{pad}rw [not_forall]; refine ⟨fun _ => inferInstance, ?_⟩"));
            } else {
                lean.push(format!(
                    "{pad}refine ⟨{idx_lean}, fun _ => ({lean_m}), fun _ => inferInstance, ?_⟩"
                ));
            }
            if let Some(exp) = index_exp {
                let exp_lean = render_card_lean(exp, kb);
                if let Some(nz) = concrete_card_ne_zero_lean(exp) {
                    lean.push(format!(
                        "{pad}have : Nonempty (Quotient.out (({exp_lean}) : Cardinal.{{0}})) := Cardinal.mk_ne_zero_iff.mp (by rw [Cardinal.mk_out]; exact {nz})"
                    ));
                }
            }
            lean.push(format!("{pad}dsimp only; simp only [forall_const, exists_const]"));
            emit_proof(
                body,
                &next_surface,
                negated,
                kb,
                indent,
                english,
                lean,
                theorems,
                spaces,
                imports,
                witnesses,
            );
        }
        ProofNode::FamilyProductPreservation {
            family,
            prop_id,
            english: eng,
            lean_tactic,
            imports: imps,
        } => {
            let _ = (family, prop_id);
            english.push(format!("{epad}{eng}"));
            for imp in imps {
                imports.insert(imp.clone());
            }
            for line in lean_tactic.lines() {
                lean.push(format!("{pad}{line}"));
            }
        }
        ProofNode::ExistsCard { var, witness, body } => {
            let lean_w = render_card_lean(witness, kb);
            collect_card_imports(witness, kb, imports);
            witnesses.push((var.clone(), witness.to_string()));
            english.push(format!("{epad}Take `{var}` = {witness}."));
            let next_surface = match surface {
                Formula::Quant { body: b, .. } => subst_card_formula(b, var, witness),
                other => subst_card_formula(other, var, witness),
            };
            if negated {
                lean.push(format!("{pad}classical"));
                lean.push(format!("{pad}rw [not_forall]; refine ⟨{lean_w}, ?_⟩"));
            } else {
                lean.push(format!("{pad}refine ⟨{lean_w}, ?_⟩"));
            }
            emit_proof(
                body,
                &next_surface,
                negated,
                kb,
                indent,
                english,
                lean,
                theorems,
                spaces,
                imports,
                witnesses,
            );
        }
        ProofNode::AndIntro { items } => {
            // Determine matching child surface formulas, polarities, and whether each split needs `rw [not_or]`.
            let mut per_split_not_or = false;
            let children: Vec<(Formula, bool)> = match (negated, surface) {
                (false, Formula::And(fs)) if fs.len() == items.len() => {
                    fs.iter().map(|f| (f.clone(), false)).collect()
                }
                (true, Formula::Or(fs)) if fs.len() == items.len() => {
                    per_split_not_or = true;
                    fs.iter().map(|f| (f.clone(), true)).collect()
                }
                (true, Formula::Implies(a, b)) if items.len() == 2 => {
                    lean.push(format!("{pad}classical"));
                    lean.push(format!("{pad}rw [not_imp]"));
                    vec![((**a).clone(), false), ((**b).clone(), true)]
                }
                (false, Formula::Iff(a, b)) if items.len() == 2 => {
                    vec![
                        (Formula::Implies(a.clone(), b.clone()), false),
                        (Formula::Implies(b.clone(), a.clone()), false),
                    ]
                }
                _ => items.iter().map(|_| (Formula::True, false)).collect(),
            };

            if items.len() == 1 {
                emit_proof(
                    &items[0],
                    &children[0].0,
                    children[0].1,
                    kb,
                    indent,
                    english,
                    lean,
                    theorems,
                    spaces,
                    imports,
                    witnesses,
                );
                return;
            }
            for (i, item) in items.iter().enumerate() {
                if i + 1 < items.len() {
                    if per_split_not_or {
                        lean.push(format!("{pad}classical"));
                        lean.push(format!("{pad}rw [not_or]"));
                    }
                    lean.push(format!("{pad}constructor"));
                }
                lean.push(format!("{pad}·"));
                emit_proof(
                    item,
                    &children[i].0,
                    children[i].1,
                    kb,
                    indent + 1,
                    english,
                    lean,
                    theorems,
                    spaces,
                    imports,
                    witnesses,
                );
            }
        }
        ProofNode::OrIntro {
            branch,
            total,
            inner,
        } => {
            let mut per_step_not_and_or = false;
            let (child_surface, child_neg) = match (negated, surface) {
                (false, Formula::Or(fs)) if *branch < fs.len() => (fs[*branch].clone(), false),
                (false, Formula::Implies(a, b)) if *total == 2 => {
                    lean.push(format!("{pad}classical"));
                    lean.push(format!("{pad}rw [imp_iff_not_or]"));
                    if *branch == 0 {
                        ((**a).clone(), true)
                    } else {
                        ((**b).clone(), false)
                    }
                }
                (true, Formula::And(fs)) if *branch < fs.len() => {
                    per_step_not_and_or = true;
                    (fs[*branch].clone(), true)
                }
                (true, Formula::Iff(a, b)) if *total == 2 => {
                    lean.push(format!("{pad}classical"));
                    lean.push(format!("{pad}rw [iff_iff_implies_and_implies, not_and_or]"));
                    if *branch == 0 {
                        (Formula::Implies(a.clone(), b.clone()), true)
                    } else {
                        (Formula::Implies(b.clone(), a.clone()), true)
                    }
                }
                _ => (Formula::True, false),
            };
            for _ in 0..*branch {
                if per_step_not_and_or {
                    lean.push(format!("{pad}classical"));
                    lean.push(format!("{pad}rw [not_and_or]"));
                }
                lean.push(format!("{pad}right"));
            }
            if *branch + 1 < *total {
                if per_step_not_and_or {
                    lean.push(format!("{pad}classical"));
                    lean.push(format!("{pad}rw [not_and_or]"));
                }
                lean.push(format!("{pad}left"));
            }
            emit_proof(
                inner,
                &child_surface,
                child_neg,
                kb,
                indent,
                english,
                lean,
                theorems,
                spaces,
                imports,
                witnesses,
            );
        }
        ProofNode::OrGuarded {
            branch,
            total,
            inner,
        } => {
            let (guard_ax, child_surface, child_neg) = match (negated, surface) {
                (false, Formula::Implies(a, b)) if *total == 2 && *branch == 1 => {
                    lean.push(format!("{pad}intro h_guard"));
                    let gax = match a.as_ref() {
                        Formula::Atom(Atom::Axiom { id }) => Some((id.clone(), true)),
                        Formula::Not(inner_a) => match inner_a.as_ref() {
                            Formula::Atom(Atom::Axiom { id }) => Some((id.clone(), false)),
                            _ => None,
                        },
                        _ => None,
                    };
                    (gax, (**b).clone(), false)
                }
                (false, Formula::Or(fs)) if *total == 2 && *branch == 1 => {
                    lean.push(format!("{pad}classical"));
                    lean.push(format!("{pad}rw [or_iff_not_imp_left]; intro h_guard"));
                    (None, fs[1].clone(), false)
                }
                (false, Formula::Or(fs)) if *total == 2 && *branch == 0 => {
                    lean.push(format!("{pad}classical"));
                    lean.push(format!("{pad}rw [or_iff_not_imp_right]; intro h_guard"));
                    (None, fs[0].clone(), false)
                }
                (true, Formula::And(fs)) if *total == 2 && *branch == 1 => {
                    lean.push(format!("{pad}classical"));
                    lean.push(format!("{pad}rw [not_and]; intro h_guard"));
                    (None, fs[1].clone(), true)
                }
                (true, Formula::And(fs)) if *total == 2 && *branch == 0 => {
                    lean.push(format!("{pad}classical"));
                    lean.push(format!("{pad}rw [not_and']; intro h_guard"));
                    (None, fs[0].clone(), true)
                }
                _ => (None, surface.clone(), negated),
            };
            let start_idx = lean.len();
            emit_proof(
                inner,
                &child_surface,
                child_neg,
                kb,
                indent,
                english,
                lean,
                theorems,
                spaces,
                imports,
                witnesses,
            );
            if let Some((aid, pos)) = guard_ax {
                let prefix = if pos { "required_pos_" } else { "required_neg_" };
                let snake = aid.replace('-', "_");
                let pat1 = format!("{prefix}{snake}");
                let pat2 = format!("{prefix}{aid}");
                for line in &mut lean[start_idx..] {
                    if line.contains(&pat1) || line.contains(&pat2) {
                        *line = line.replace(&pat1, "h_guard").replace(&pat2, "h_guard");
                    }
                }
            }
        }
        ProofNode::WithLemmas { lemmas, body } => {
            for (i, lem) in lemmas.iter().enumerate() {
                collect_formula_imports(&lem.formula, kb, imports);
                let ty = render_formula_lean(&lem.formula, kb);
                lean.push(format!("{pad}have _lem{i} : {ty} := by"));
                emit_proof(
                    &lem.proof,
                    &lem.formula,
                    false,
                    kb,
                    indent + 1,
                    english,
                    lean,
                    theorems,
                    spaces,
                    imports,
                    witnesses,
                );
                if lem.is_class {
                    lean.push(format!("{pad}let := _lem{i}"));
                }
            }
            emit_proof(
                body,
                surface,
                negated,
                kb,
                indent,
                english,
                lean,
                theorems,
                spaces,
                imports,
                witnesses,
            );
        }
        ProofNode::DirectAtom {
            english: e,
            lean_term,
            imports: imps,
            cited_theorems: ts,
            cited_spaces: ss,
            ..
        } => {
            english.push(format!("{epad}- {e}"));
            if let Some(rest) = lean_term.strip_prefix("by\n") {
                for line in rest.lines() {
                    let trimmed = line.trim();
                    if !trimmed.is_empty() {
                        lean.push(format!("{pad}{trimmed}"));
                    }
                }
            } else {
                lean.push(format!("{pad}exact {lean_term}"));
            }
            for i in imps {
                imports.insert(i.clone());
            }
            for t in ts {
                theorems.insert(t.clone());
            }
            for s in ss {
                spaces.insert(s.clone());
            }
        }
        ProofNode::ByContradiction {
            goal_desc,
            steps,
            has_cardinal,
            cited_theorems: ts,
            cited_spaces: ss,
            imports: imps,
        } => {
            english.push(format!("{epad}Goal `{goal_desc}` follows from the theory:"));
            for st in steps {
                english.push(format!("{epad}  - {}", st.english));
            }
            lean.push(format!("{pad}-- Refutation of negated goal `{goal_desc}`:"));
            lean.push(format!("{pad}classical"));
            lean.push(format!("{pad}by_contra h_neg"));
            if *has_cardinal {
                // `order` reads conjunctions of comparisons, but not negated implications or
                // disjunctions.
                lean.push(format!("{pad}try simp only [not_imp, not_or, not_not] at h_neg"));
            }
            for st in steps {
                if !st.lean_lines.is_empty() {
                    lean.push(format!("{pad}-- {}", st.english));
                    for line in &st.lean_lines {
                        for subline in line.lines() {
                            lean.push(format!("{pad}{subline}"));
                        }
                    }
                }
            }
            if *has_cardinal {
                lean.push(format!("{pad}first | grind | tauto | order"));
            } else {
                lean.push(format!("{pad}first | grind | tauto"));
            }
            for i in imps {
                imports.insert(i.clone());
            }
            for t in ts {
                theorems.insert(t.clone());
            }
            for s in ss {
                spaces.insert(s.clone());
            }
        }
    }
}
