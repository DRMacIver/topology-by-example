//! Multi-space DPLL(T) reasoning environment.
//!
//! Combines:
//! - One propositional SAT slice per registered space term (302+ properties + side conditions)
//! - Canonical implications, characterisations, family axioms, operator transfer clauses
//! - Relational property transfer clauses (hereditary, closed-hereditary, continuous-image, homeo)
//! - Multi-space `CardinalGraph` exchanged bidirectionally with SAT via `BRIDGES`
//! - Selector-tracked UNSAT core extraction with exact rule attribution.

use crate::ast::{Atom, CardExpr, CmpOp, EmbedQuals, Formula, MapQuals, NatExpr, SpaceExpr};
use crate::cardinal::{ArithLaw, CardConflict, CardKey, CardReason, CardinalGraph};
use crate::kb::{CardTermSpec, KbIndex, OperatorEmbedGuard, OperatorRelationDef};
use crate::maps::{MapDeriv, MapProof, SpaceGuard};
use crate::relation::{RelProvenance, RelationGraph};
use crate::sat::{Lit, SatSolver, SolveResult};
use std::collections::{HashMap, HashSet};
use std::sync::Arc;

/// Preservation by arbitrary powers, including the zeroth power. The constant-family
/// search and proof-producing solver must use the same laws.
pub(crate) const POWER_PRESERVED: &[(&str, &str, &str)] = &[
    ("compact", "exact Pi.compactSpace", "Tychonoff's theorem (`Pi.compactSpace`): any power of a compact space is compact"),
    ("t0", "exact inferInstance", "any power of a T₀ space is T₀ (`Pi.instT0Space`)"),
    ("t1", "exact inferInstance", "any power of a T₁ space is T₁ (`Pi.t1Space`)"),
    ("t2", "exact inferInstance", "any power of a Hausdorff space is Hausdorff (`Pi.t2Space`)"),
    ("regular", "exact inferInstance", "any power of a regular space is regular (`Pi.regularSpace`)"),
    ("t3", "exact inferInstance", "any power of a T₃ space is T₃ (`Pi.t3Space`)"),
    ("completely-regular", "exact inferInstance", "any power of a completely regular space is completely regular (`Pi.completelyRegularSpace`)"),
    ("tychonoff-space", "exact ⟨inferInstance, inferInstance⟩", "any power of a Tychonoff space is Tychonoff"),
    ("connected", "exact inferInstance", "any power of a connected space is connected (`Pi.connectedSpace`)"),
    ("path-connected", "exact inferInstance", "any power of a path-connected space is path-connected (`Pi.pathConnectedSpace`)"),
    ("totally-disconnected", "exact inferInstance", "any power of a totally disconnected space is totally disconnected (`Pi.totallyDisconnectedSpace`)"),
    ("totally-separated", "exact inferInstance", "any power of a totally separated space is totally separated (`Pi.totallySeparatedSpace`)"),
];

fn structural_map(orel: &OperatorRelationDef, guards: Vec<SpaceGuard>) -> RelProvenance {
    let proof = if orel.relation == "embeds" {
        orel.embed_proof(orel.embed_quals)
    } else {
        orel.surject_proof(orel.map_quals)
    };
    RelProvenance::Structural {
        desc: orel.desc.clone(),
        lean: orel.lean_embed_expr.clone(),
        proof: proof.map(|lean| MapProof {
            lean: lean.to_string(),
            module: orel.lean_module.clone(),
            guards,
        }),
    }
}

/// Structural homeomorphism kind for concrete cardinal powers `X^0`, `X^1`, `X^2`, `X^aleph_0`.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum PowerEquivKind {
    ZeroToUnit,
    OneToBase,
    TwoToProd,
    Aleph0ToCountablePower,
}

/// Attribution label for a selector-guarded SAT clause.
#[derive(Debug, Clone)]
pub enum ClauseLabel {
    /// Compact implication attribution (zero heap allocations per space interned!).
    Implication {
        space: usize,
        imp_idx: usize,
    },
    ConditionImpliedBy {
        space: usize,
        space_expr: SpaceExpr,
        cond_id: String,
        prop_id: String,
        positive: bool,
    },
    SpaceFact {
        space: usize,
        space_expr: SpaceExpr,
        space_id: String,
        prop_id: String,
        value: bool,
        lean: Option<String>,
    },
    SpaceCondition {
        space: usize,
        space_expr: SpaceExpr,
        space_id: String,
        cond_id: String,
        lean: Option<String>,
    },
    FamilyValue {
        space: usize,
        space_expr: SpaceExpr,
        family_id: String,
        value_id: String,
        prop_id: String,
        value: bool,
        lean: Option<String>,
    },
    Transfer {
        result_space: usize,
        result_expr: SpaceExpr,
        arg_spaces: Vec<usize>,
        arg_exprs: Vec<SpaceExpr>,
        theorem_id: String,
        name: String,
        operator: String,
        lean: Option<String>,
    },
    /// A product is nonempty when both factors are, a sum when either summand is.
    OperatorNonempty {
        result_expr: SpaceExpr,
        arg_exprs: [SpaceExpr; 2],
        product: bool,
    },
    ProductSum {
        comparison: usize,
        product: usize,
        sum: usize,
        factors: [usize; 2],
    },
    RelationalTransfer {
        source: usize,
        target: usize,
        source_expr: SpaceExpr,
        target_expr: SpaceExpr,
        relation: String,
        edge_embed_quals: EmbedQuals,
        edge_map_quals: MapQuals,
        req_embed_quals: EmbedQuals,
        premise_on_source: bool,
        transfer_id: String,
        premise_prop: String,
        conclusion_prop: String,
        /// How the map follows from the given relations.
        deriv: Arc<MapDeriv>,
        guards: Vec<(String, String, bool)>,
        lean_term: String,
        lean_module: String,
    },
    HomeoInvariance {
        left: usize,
        right: usize,
        left_expr: SpaceExpr,
        right_expr: SpaceExpr,
        prop_id: String,
        lean_invariant: String,
        /// How the homeomorphism follows from the given relations.
        deriv: Option<Arc<MapDeriv>>,
    },
    PowerPreservation {
        base_expr: SpaceExpr,
        power_expr: SpaceExpr,
        prop_id: String,
        lean_tactic: String,
        english: String,
    },
    PowerStructuralEquiv {
        power_expr: SpaceExpr,
        equiv_expr: SpaceExpr,
        prop_id: String,
        forward: bool,
        lean_invariant: String,
        equiv_kind: PowerEquivKind,
    },
    PowerNonzeroReflection {
        base_expr: SpaceExpr,
        power_expr: SpaceExpr,
        exp: CardExpr,
        relation: String,
        premise_prop: String,
        conclusion_prop: String,
        lean_term: String,
        lean_module: String,
    },
    ImageConflict {
        quals: EmbedQuals,
        deriv: Arc<MapDeriv>,
    },
    RelationalReflexivity {
        space_expr: SpaceExpr,
        relation: String,
        embed_quals: EmbedQuals,
        map_quals: MapQuals,
    },
    CardinalBridge {
        space: usize,
        space_expr: SpaceExpr,
        prop_id: String,
        value: bool,
        /// The equivalence between the property and a comparison of cardinals.
        lean: String,
        /// The derivation of that comparison. The properties it relies on are negated literals
        /// of the clause.
        steps: Vec<CardReason>,
    },
    QueryAssumption {
        desc: String,
    },
    NegatedGoal {
        desc: String,
    },
}

/// Metadata for a registered space node in `DpllEnv`.
#[derive(Debug, Clone)]
pub struct SpaceNode {
    pub id: usize,
    pub label: String,
    pub expr: SpaceExpr,
    /// Base SAT variable index for this space (`prop_vars = base..base+num_props`, `cond_vars = base+num_props..`).
    pub sat_base: usize,
    pub named_id: Option<String>,
    pub family_id: Option<String>,
    pub op: Option<(String, Vec<usize>)>,
}

/// Explanation returned when a `DpllEnv` proves `False`.
#[derive(Debug, Clone)]
pub struct Contradiction {
    pub labels: Vec<ClauseLabel>,
    pub space_exprs: Vec<SpaceExpr>,
    pub cardinal_conflict: Option<CardConflict>,
    pub summary: String,
}

/// Compact storage for selector labels: avoids ~10k heap `Arc` allocations per interned space.
#[derive(Debug, Clone)]
pub enum StoredLabel {
    Implication { space: usize, imp_idx: usize },
    Other(std::sync::Arc<ClauseLabel>),
}

/// Multi-space incremental DPLL(T) environment.
#[derive(Clone)]
pub struct DpllEnv {
    pub axioms: HashSet<String>,
    pub num_props: usize,
    pub num_conds: usize,
    pub sat: SatSolver,
    pub selectors: Vec<Lit>,
    /// Parallel to `selectors`: compact Vec for O(1) lookup via `sel_var_to_idx` and fast cloning.
    pub selector_labels: Vec<StoredLabel>,
    sel_var_to_idx: Vec<u32>,
    pub has_query_assumptions: bool,
    pub spaces: Vec<SpaceNode>,
    pub space_by_expr: HashMap<SpaceExpr, usize>,
    pub cards: CardinalGraph,
    pub rels: RelationGraph,
    /// Pairs `(space_id, prop_idx, val)` already asserted from cardinal bridges.
    pub asserted_bridges: HashSet<(usize, usize, bool)>,
    /// Pairs `(source, target, transfer_id)` already wired into SAT.
    pub wired_rel_transfers: HashSet<(usize, usize, String)>,
    /// Pairs `(a, b)` already wired for homeomorphism invariance.
    pub wired_homeo: HashSet<(usize, usize)>,
    /// Power space ids already wired for nonzero-exponent reflection (`k >= 1 => X ↪ X^k, X^k ↠ X`).
    pub wired_power_nonzero: HashSet<usize>,
    /// Pairs `(space_id, law_idx)` of `construction_cardinal_laws` already applied.
    pub applied_construction_laws: HashSet<(usize, usize)>,
    /// Assumed natural-number / dimension / sequential-order comparisons (e.g. `dim(x) <= 2`).
    pub nat_assumptions: Vec<(NatExpr, CmpOp, NatExpr)>,
    /// Cached contradiction if the cardinal graph or SAT hit UNSAT eagerly.
    pub eager_conflict: Option<Contradiction>,
}

/// Compute the closure of a set of signed axiom literals under KB `axiom_implications`.
pub fn close_axioms(kb: &KbIndex, initial: &[String]) -> Result<HashSet<String>, String> {
    let mut set: HashSet<String> = initial.iter().cloned().collect();
    loop {
        let mut changed = false;
        for imp in &kb.kb.axiom_implications {
            if set.contains(&imp.hypothesis) && set.insert(imp.conclusion.clone()) {
                changed = true;
            }
            let neg_c = negate_lit(&imp.conclusion);
            let neg_h = negate_lit(&imp.hypothesis);
            if set.contains(&neg_c) && set.insert(neg_h) {
                changed = true;
            }
        }
        if !changed {
            break;
        }
    }
    for a in &set {
        if set.contains(&negate_lit(a)) {
            return Err(format!("contradictory axiom assumptions involving `{a}`"));
        }
    }
    Ok(set)
}

pub fn negate_lit(s: &str) -> String {
    if let Some(rest) = s.strip_prefix('~') {
        rest.to_string()
    } else {
        format!("~{s}")
    }
}

impl DpllEnv {
    pub fn new(kb: &KbIndex, axioms: HashSet<String>) -> Self {
        let cards = CardinalGraph::from_zfc_template(&kb.zfc_cardinal_graph, &axioms);
        Self {
            axioms,
            num_props: kb.kb.properties.len(),
            num_conds: kb.kb.conditions.len(),
            sat: SatSolver::new(),
            selectors: Vec::new(),
            selector_labels: Vec::new(),
            sel_var_to_idx: Vec::new(),
            has_query_assumptions: false,
            spaces: Vec::new(),
            space_by_expr: HashMap::new(),
            cards,
            rels: RelationGraph::new(),
            asserted_bridges: HashSet::new(),
            wired_rel_transfers: HashSet::new(),
            wired_homeo: HashSet::new(),
            wired_power_nonzero: HashSet::new(),
            applied_construction_laws: HashSet::new(),
            nat_assumptions: Vec::new(),
            eager_conflict: None,
        }
    }

    /// Add top-level model cardinal assumptions (`assuming b < d : ...`) into the cardinal graph.
    pub fn assert_card_assumptions(
        &mut self,
        assumptions: &[(CardExpr, CmpOp, CardExpr)],
        kb: &KbIndex,
    ) -> Result<(), String> {
        for (left, op, right) in assumptions {
            let nl = self.intern_card_expr(left, kb);
            let nr = self.intern_card_expr(right, kb);
            let desc = format!("{left} {} {right}", op.symbol());
            if let Err(conflict) =
                self.cards
                    .add_cmp(nl, *op, nr, CardReason::QueryAssumption { desc })
            {
                return Err(format!(
                    "contradictory cardinal assumption: {}",
                    conflict.summary
                ));
            }
        }
        Ok(())
    }

    #[inline]
    pub fn prop_var(&self, sid: usize, prop_idx: usize) -> usize {
        self.spaces[sid].sat_base + prop_idx
    }

    #[inline]
    pub fn cond_var(&self, sid: usize, cond_idx: usize) -> usize {
        self.spaces[sid].sat_base + self.num_props + cond_idx
    }

    #[inline]
    fn stored_label_for(&self, lit: Lit) -> Option<&StoredLabel> {
        let v = lit.var();
        let idx = *self.sel_var_to_idx.get(v)?;
        self.selector_labels.get(idx as usize)
    }

    #[inline]
    pub fn label_for(&self, lit: Lit) -> Option<ClauseLabel> {
        self.stored_label_for(lit).map(|stored| match stored {
            StoredLabel::Implication { space, imp_idx } => ClauseLabel::Implication {
                space: *space,
                imp_idx: *imp_idx,
            },
            StoredLabel::Other(arc) => (**arc).clone(),
        })
    }

    /// The labels of a core, with the cardinal bridges last and in the order they were derived:
    /// their proofs use the other labels and the earlier bridges.
    fn core_labels(&self, core: &[Lit]) -> Vec<ClauseLabel> {
        let mut bridges: Vec<(usize, ClauseLabel)> = Vec::new();
        let mut labels = Vec::new();
        for &sel in core {
            match self.label_for(sel) {
                Some(label @ ClauseLabel::CardinalBridge { .. }) => bridges.push((sel.var(), label)),
                Some(label) => labels.push(label),
                None => {}
            }
        }
        bridges.sort_by_key(|&(var, _)| var);
        labels.extend(bridges.into_iter().map(|(_, label)| label));
        labels
    }

    fn space_exprs_vec(&self) -> Vec<SpaceExpr> {
        self.spaces.iter().map(|s| s.expr.clone()).collect()
    }

    fn add_labelled(&mut self, lits: Vec<Lit>, label: ClauseLabel) -> Lit {
        if matches!(label, ClauseLabel::QueryAssumption { .. }) {
            self.has_query_assumptions = true;
        }
        let sel = self.sat.add_guarded_clause(lits);
        let idx = self.selector_labels.len() as u32;
        self.selectors.push(sel);
        let stored = match label {
            ClauseLabel::Implication { space, imp_idx } => {
                StoredLabel::Implication { space, imp_idx }
            }
            other => StoredLabel::Other(std::sync::Arc::new(other)),
        };
        self.selector_labels.push(stored);
        let v = sel.var();
        if self.sel_var_to_idx.len() <= v {
            self.sel_var_to_idx.resize(v + 1, u32::MAX);
        }
        self.sel_var_to_idx[v] = idx;
        sel
    }

    fn add_labelled_buf(
        &mut self,
        src: &[Lit],
        buf: &mut Vec<Lit>,
        label: ClauseLabel,
    ) -> Lit {
        if matches!(label, ClauseLabel::QueryAssumption { .. }) {
            self.has_query_assumptions = true;
        }
        let sel = self.sat.add_guarded_clause_buf(src, buf);
        let idx = self.selector_labels.len() as u32;
        self.selectors.push(sel);
        let stored = match label {
            ClauseLabel::Implication { space, imp_idx } => {
                StoredLabel::Implication { space, imp_idx }
            }
            other => StoredLabel::Other(std::sync::Arc::new(other)),
        };
        self.selector_labels.push(stored);
        let v = sel.var();
        if self.sel_var_to_idx.len() <= v {
            self.sel_var_to_idx.resize(v + 1, u32::MAX);
        }
        self.sel_var_to_idx[v] = idx;
        sel
    }

    /// Intern a `SpaceExpr` into the environment, wiring its implications, named facts,
    /// family facts, operator transfers, structural relations, and cardinal floors.
    pub fn intern_space(&mut self, expr: &SpaceExpr, kb: &KbIndex) -> usize {
        if let Some(&id) = self.space_by_expr.get(expr) {
            return id;
        }
        // First intern sub-expressions for operators/powers.
        let op_info = match expr {
            SpaceExpr::Op { op, args } => {
                let arg_ids: Vec<usize> = args.iter().map(|a| self.intern_space(a, kb)).collect();
                Some((op.clone(), arg_ids))
            }
            SpaceExpr::Power { base, .. } => {
                let b_id = self.intern_space(base, kb);
                Some(("power".to_string(), vec![b_id]))
            }
            _ => None,
        };

        let sid = self.spaces.len();
        let sat_base = self.sat.num_vars();
        let use_zfc_space0_template = sid == 0 && sat_base == 0 && self.selectors.is_empty();
        let mut shifted_zfc_selectors: Option<Vec<Lit>> = None;
        if use_zfc_space0_template {
            // Fast path: clone the pre-built ZFC space-0 implication SAT solver instead of
            // inserting ~9,000 guarded clauses one by one.
            self.sat = kb.zfc_space0_sat.clone();
            self.selector_labels = kb.zfc_space0_labels.clone();
            self.sel_var_to_idx = kb.zfc_space0_sel_map.clone();
        } else {
            // Fast path for spaces sid >= 1 too: append a shifted copy of the pre-built ZFC
            // space-0 implication template instead of inserting ~9,000 guarded clauses one by one.
            self.sat.append_shifted_template(&kb.zfc_space0_sat);
            let label_base = self.selector_labels.len() as u32;
            self.selector_labels.reserve(kb.zfc_space0_labels.len());
            for lbl in &kb.zfc_space0_labels {
                match lbl {
                    StoredLabel::Implication { imp_idx, .. } => {
                        self.selector_labels.push(StoredLabel::Implication {
                            space: sid,
                            imp_idx: *imp_idx,
                        });
                    }
                    other => self.selector_labels.push(other.clone()),
                }
            }
            self.sel_var_to_idx.resize(sat_base, u32::MAX);
            self.sel_var_to_idx.reserve(kb.zfc_space0_sel_map.len());
            self.sel_var_to_idx.extend(kb.zfc_space0_sel_map.iter().map(|&idx| {
                if idx == u32::MAX {
                    u32::MAX
                } else {
                    label_base + idx
                }
            }));
            shifted_zfc_selectors = Some(
                kb.zfc_space0_selectors
                    .iter()
                    .map(|&l| Lit::from_signed(l.var() + sat_base, l.is_pos()))
                    .collect(),
            );
        }

        let named_id = match expr {
            SpaceExpr::Named { id } => Some(id.clone()),
            _ => None,
        };
        let family_id = match expr {
            SpaceExpr::Family { family, .. } => Some(family.clone()),
            _ => None,
        };

        self.spaces.push(SpaceNode {
            id: sid,
            label: expr.to_string(),
            expr: expr.clone(),
            sat_base,
            named_id: named_id.clone(),
            family_id: family_id.clone(),
            op: op_info.clone(),
        });
        self.space_by_expr.insert(expr.clone(), sid);
        self.cards.register_space(sid);

        // 1. If named space (or an operator application definitionally equal to a named space,
        //    such as `product(sorgenfrey-line, sorgenfrey-line)` = `sorgenfrey-plane`): assert its
        //    verified direct/inherited Lean facts and conditions FIRST, so SAT unit-propagation
        //    immediately knows direct facts before chaining implications!
        let defeq_named_id: Option<String> = if named_id.is_none() {
            if let SpaceExpr::Op { op, args } = expr {
                let arg_names: Option<Vec<String>> = args
                    .iter()
                    .map(|a| match a {
                        SpaceExpr::Named { id } => Some(id.clone()),
                        _ => None,
                    })
                    .collect();
                arg_names
                    .and_then(|an| kb.op_to_defeq_space.get(&(op.clone(), an)).copied())
                    .map(|si| kb.kb.spaces[si].id.clone())
            } else {
                None
            }
        } else {
            None
        };
        let mut deferred_construction: Option<(String, Vec<String>)> = None;
        if let Some(ref sp_id) = named_id.as_ref().or(defeq_named_id.as_ref()) {
            if let Some(&sp_i) = kb.space_idx.get(*sp_id) {
                let sp = &kb.kb.spaces[sp_i];
                let reqs_met = sp.requires.iter().all(|r| self.axioms.contains(r));
                if reqs_met {
                    for fact in &sp.facts {
                        if let Some(&pi) = kb.prop_idx.get(&fact.property) {
                            self.add_labelled(
                                vec![Lit::from_signed(sat_base + pi, fact.value)],
                                ClauseLabel::SpaceFact {
                                    space: sid,
                                    space_expr: expr.clone(),
                                    space_id: sp.id.clone(),
                                    prop_id: fact.property.clone(),
                                    value: fact.value,
                                    lean: fact.lean_expr.clone().or_else(|| fact.lean.clone()),
                                },
                            );
                        }
                    }
                    if named_id.is_some() {
                        if let Some(ref constr) = sp.construction {
                            deferred_construction =
                                Some((constr.operator.clone(), constr.args.clone()));
                        }
                    }
                    for ic in &sp.independent_cases {
                        if ic.axioms.iter().all(|a| self.axioms.contains(a)) {
                            if let Some(&pi) = kb.prop_idx.get(&ic.property) {
                                self.add_labelled(
                                    vec![Lit::from_signed(sat_base + pi, ic.value)],
                                    ClauseLabel::SpaceFact {
                                        space: sid,
                                        space_expr: expr.clone(),
                                        space_id: sp.id.clone(),
                                        prop_id: ic.property.clone(),
                                        value: ic.value,
                                        lean: ic.lean.clone(),
                                    },
                                );
                            }
                        }
                    }
                    for c in &sp.conditions {
                        if let Some(&ci) = kb.cond_idx.get(&c.condition) {
                            self.add_labelled(
                                vec![Lit::pos(sat_base + self.num_props + ci)],
                                ClauseLabel::SpaceCondition {
                                    space: sid,
                                    space_expr: expr.clone(),
                                    space_id: sp.id.clone(),
                                    cond_id: c.condition.clone(),
                                    lean: c.lean_expr.clone().or_else(|| c.lean.clone()),
                                },
                            );
                        }
                    }
                    for cf in &sp.cardinals {
                        let nl = self.cards.intern_space_symbol(sid, &cf.left);
                        let nr = self.cards.intern_space_symbol(sid, &cf.right);
                        let op = match cf.op.as_str() {
                            "=" => CmpOp::Eq,
                            "<=" | "≤" => CmpOp::Le,
                            "<" => CmpOp::Lt,
                            _ => continue,
                        };
                        if let Err(conflict) = self.cards.add_cmp(
                            nl,
                            op,
                            nr,
                            CardReason::SpaceComputation {
                                space_id: sp.id.clone(),
                                desc: format!("{} {} {}", cf.left, cf.op, cf.right),
                                lean: cf.lean.clone(),
                            },
                        ) {
                            self.set_card_conflict(conflict);
                        }
                    }
                }
            }
        }

        // 2. Wire all single-space implications valid in `self.axioms` (pre-compiled, zero String/Arc clones!).
        // ZFC implications are already in `self.sat` / `self.selector_labels` from the template;
        // append their selectors after the space's own facts so unit propagation still sees
        // direct facts first, then wire only active axiom-gated implications.
        if use_zfc_space0_template {
            self.selectors.extend_from_slice(&kb.zfc_space0_selectors);
        } else if let Some(sels) = shifted_zfc_selectors {
            self.selectors.extend(sels);
        }
        if !self.axioms.is_empty() && !kb.compiled_axiom_implications.is_empty() {
            let mut src_buf: Vec<Lit> = Vec::with_capacity(8);
            let mut scratch: Vec<Lit> = Vec::with_capacity(9);
            self.sat.reserve_vars(kb.compiled_axiom_implications.len());
            for &ci in &kb.compiled_axiom_implications {
                let cimp = &kb.compiled_implications[ci];
                if !cimp.axioms.iter().all(|a| self.axioms.contains(a)) {
                    continue;
                }
                src_buf.clear();
                src_buf.extend(cimp.clause.iter().map(|&(off, pos)| {
                    Lit::from_signed(sat_base + off, pos)
                }));
                self.add_labelled_buf(
                    &src_buf,
                    &mut scratch,
                    ClauseLabel::Implication {
                        space: sid,
                        imp_idx: cimp.imp_idx,
                    },
                );
            }
        }

        // 3. Wire `condition.implied_by` rules.
        for &(ci, pi, pos) in &kb.compiled_cond_implied_by {
            self.add_labelled(
                vec![
                    Lit::from_signed(sat_base + pi, !pos),
                    Lit::pos(sat_base + self.num_props + ci),
                ],
                ClauseLabel::ConditionImpliedBy {
                    space: sid,
                    space_expr: expr.clone(),
                    cond_id: kb.kb.conditions[ci].id.clone(),
                    prop_id: kb.kb.properties[pi].id.clone(),
                    positive: pos,
                },
            );
        }

        // 3b. Wire deferred construction transfers for named constructed spaces.
        if let Some((op_name, arg_names)) = deferred_construction {
            let arg_ids: Vec<usize> = arg_names
                .iter()
                .map(|a| self.intern_space(&SpaceExpr::Named { id: a.clone() }, kb))
                .collect();
            self.wire_operator(sid, &op_name, &arg_ids, expr, kb);
        }

        // 4. If parametrized family term `Family(args...)`: wire unconditional family values + cardinal size.
        if let SpaceExpr::Family { family, args } = expr {
            self.assert_family_membership(sid, family, &[], kb);
            self.wire_parametric_family_cardinals(sid, family, args, kb);
        }

        // 5. If operator construction: wire transfer clauses + structural relations + condition transfers!
        if let Some((op_id, arg_ids)) = op_info {
            self.wire_operator(sid, &op_id, &arg_ids, expr, kb);
        }

        sid
    }

    /// Assert `sid in family` (optionally with family condition tags) into SAT.
    pub fn assert_family_membership(
        &mut self,
        sid: usize,
        family_id: &str,
        active_conditions: &[String],
        kb: &KbIndex,
    ) {
        let Some(&fi) = kb.family_idx.get(family_id) else {
            return;
        };
        let fam = &kb.kb.families[fi];
        let sat_base = self.spaces[sid].sat_base;
        let mut cond_set: HashSet<String> = active_conditions.iter().cloned().collect();
        // Close family conditions under `implies`.
        loop {
            let mut changed = false;
            for c in &fam.conditions {
                if cond_set.contains(&c.id) {
                    for imp in &c.implies {
                        if cond_set.insert(imp.clone()) {
                            changed = true;
                        }
                    }
                }
            }
            if !changed {
                break;
            }
        }
        // Any unconditional family value (when.is_empty()), or whose `when` is satisfied by `cond_set`
        // OR whose `when` conditions correspond to properties (`c.property`) can be wired as clauses!
        let cond_prop_map: HashMap<&str, (usize, bool)> = fam
            .conditions
            .iter()
            .filter_map(|c| {
                c.property.as_ref().and_then(|lit| {
                    let (p, pos) = if let Some(rest) = lit.strip_prefix('~') {
                        (rest, false)
                    } else {
                        (lit.as_str(), true)
                    };
                    kb.prop_idx.get(p).map(|&pi| (c.id.as_str(), (pi, pos)))
                })
            })
            .collect();

        for val in &fam.values {
            let mut clause = Vec::new();
            let mut possible = true;
            for w in &val.when {
                if cond_set.contains(w) {
                    continue;
                }
                if let Some(&(pi, pos)) = cond_prop_map.get(w.as_str()) {
                    clause.push(Lit::from_signed(sat_base + pi, !pos));
                } else {
                    possible = false;
                    break;
                }
            }
            if !possible {
                continue;
            }
            if let Some(ref prop) = val.property {
                if let Some(&pi) = kb.prop_idx.get(prop) {
                    clause.push(Lit::from_signed(sat_base + pi, val.value));
                    self.add_labelled(
                        clause,
                        ClauseLabel::FamilyValue {
                            space: sid,
                            space_expr: self.spaces[sid].expr.clone(),
                            family_id: fam.id.clone(),
                            value_id: val.id.clone(),
                            prop_id: prop.clone(),
                            value: val.value,
                            lean: val.lean.clone(),
                        },
                    );
                }
            } else if let Some(ref cid) = val.condition {
                if val.value {
                    if let Some(&ci) = kb.cond_idx.get(cid) {
                        clause.push(Lit::pos(sat_base + self.num_props + ci));
                        self.add_labelled(
                            clause,
                            ClauseLabel::FamilyValue {
                                space: sid,
                                space_expr: self.spaces[sid].expr.clone(),
                                family_id: fam.id.clone(),
                                value_id: val.id.clone(),
                                prop_id: cid.clone(),
                                value: true,
                                lean: val.lean.clone(),
                            },
                        );
                    }
                }
            }
        }
    }

    fn wire_parametric_family_cardinals(
        &mut self,
        sid: usize,
        family_id: &str,
        args: &[CardExpr],
        kb: &KbIndex,
    ) {
        let Some(&fi) = kb.family_idx.get(family_id) else {
            return;
        };
        let kind = kb.kb.families[fi].parametric_kind.as_deref();
        if let Some(arg0) = args.first() {
            let param_node = self.intern_card_expr(arg0, kb);
            let size_node = self.cards.intern(CardKey::Func(sid, "size".to_string()));
            match kind {
                Some("discrete") | Some("indiscrete") | Some("cofinite") | Some("cocountable")
                | Some("particular-point") | Some("excluded-point") | Some("ordinal") => {
                    if let Err(c) = self.cards.add_cmp(
                        size_node,
                        CmpOp::Eq,
                        param_node,
                        CardReason::FamilySize {
                            space_id: sid,
                            arg: arg0.clone(),
                            desc: format!("|{family_id}({arg0})| = {arg0}"),
                        },
                    ) {
                        self.set_card_conflict(c);
                    }
                }
                _ => {}
            }
        }
    }

    /// The second expression to be interned installs both directions. No
    /// auxiliary terms are generated and named constructions stay distinct.
    fn wire_product_sum(&mut self, sid: usize, factors: [usize; 2], nonempty: usize, kb: &KbIndex) {
        let SpaceExpr::Op { op, args } = &self.spaces[sid].expr else { return };
        let other = SpaceExpr::Op {
            op: if op == "product" { "sum" } else { "product" }.to_string(),
            args: args.clone(),
        };
        let Some(&oid) = self.space_by_expr.get(&other) else { return };
        let (product, sum) = if op == "product" { (sid, oid) } else { (oid, sid) };
        let [a, b] = factors.map(|id| Lit::neg(self.cond_var(id, nonempty)));
        for (comparison, law) in kb.kb.product_sum_comparisons.iter().enumerate() {
            let Some(&pi) = kb.prop_idx.get(&law.property) else { continue };
            let p = self.prop_var(product, pi);
            let s = self.prop_var(sum, pi);
            for (from, to) in [(p, s), (s, p)] {
                self.add_labelled(
                    vec![a, b, Lit::neg(from), Lit::pos(to)],
                    ClauseLabel::ProductSum { comparison, product, sum, factors },
                );
            }
        }
    }

    fn wire_operator(
        &mut self,
        sid: usize,
        op_id: &str,
        arg_ids: &[usize],
        expr: &SpaceExpr,
        kb: &KbIndex,
    ) {
        // 1. Canonical transfer theorems for `op_id`.
        for tr in &kb.kb.transfers {
            if tr.operator != op_id {
                continue;
            }
            if !tr.axioms.iter().all(|a| self.axioms.contains(a)) {
                continue;
            }
            for cl in &tr.clauses {
                let mut lits = Vec::new();
                let mut ok = true;
                for l in &cl.literals {
                    let target_sid = match l.role.as_str() {
                        "result" => Some(sid),
                        r if r.starts_with("arg") => r[3..]
                            .parse::<usize>()
                            .ok()
                            .and_then(|k| arg_ids.get(k.saturating_sub(1)).copied()),
                        _ => None,
                    };
                    if let (Some(ts), Some(&pi)) = (target_sid, kb.prop_idx.get(&l.property)) {
                        lits.push(Lit::from_signed(self.prop_var(ts, pi), l.positive));
                    } else {
                        ok = false;
                        break;
                    }
                }
                for (role, cid) in &cl.conditions {
                    let target_sid = match role.as_str() {
                        "result" => Some(sid),
                        r if r.starts_with("arg") => r[3..]
                            .parse::<usize>()
                            .ok()
                            .and_then(|k| arg_ids.get(k.saturating_sub(1)).copied()),
                        _ => None,
                    };
                    if let (Some(ts), Some(&ci)) = (target_sid, kb.cond_idx.get(cid)) {
                        lits.push(Lit::neg(self.cond_var(ts, ci)));
                    } else {
                        ok = false;
                        break;
                    }
                }
                if ok && !lits.is_empty() {
                    let arg_exprs: Vec<SpaceExpr> = arg_ids
                        .iter()
                        .map(|&aid| self.spaces[aid].expr.clone())
                        .collect();
                    self.add_labelled(
                        lits,
                        ClauseLabel::Transfer {
                            result_space: sid,
                            result_expr: expr.clone(),
                            arg_spaces: arg_ids.to_vec(),
                            arg_exprs,
                            theorem_id: tr.id.clone(),
                            name: tr.name.clone(),
                            operator: op_id.to_string(),
                            lean: cl.lean.clone().or_else(|| tr.lean_expr.clone()).or_else(|| tr.lean.clone()),
                        },
                    );
                }
            }
        }

        // 2. Condition transfers (`nonempty` for `product` and `sum`).
        if let Some(&nonempty_ci) = kb.cond_idx.get("nonempty") {
            let res_ne = self.cond_var(sid, nonempty_ci);
            if arg_ids.len() == 2 && (op_id == "product" || op_id == "sum") {
                let a = self.cond_var(arg_ids[0], nonempty_ci);
                let b = self.cond_var(arg_ids[1], nonempty_ci);
                let clauses = if op_id == "product" {
                    [
                        vec![Lit::neg(a), Lit::neg(b), Lit::pos(res_ne)],
                        vec![Lit::neg(res_ne), Lit::pos(a)],
                        vec![Lit::neg(res_ne), Lit::pos(b)],
                    ]
                } else {
                    [
                        vec![Lit::neg(a), Lit::pos(res_ne)],
                        vec![Lit::neg(b), Lit::pos(res_ne)],
                        vec![Lit::neg(res_ne), Lit::pos(a), Lit::pos(b)],
                    ]
                };
                for clause in clauses {
                    let label = ClauseLabel::OperatorNonempty {
                        result_expr: expr.clone(),
                        arg_exprs: [0, 1].map(|k| self.spaces[arg_ids[k]].expr.clone()),
                        product: op_id == "product",
                    };
                    self.add_labelled(clause, label);
                }

                self.wire_product_sum(sid, [arg_ids[0], arg_ids[1]], nonempty_ci, kb);
            }
        }

        // 3. Declarative structural relations (`operator_relations` from KB: built-ins + auto-discovered!).
        for orel in &kb.kb.operator_relations {
            if orel.operator != op_id || orel.embed_guard.is_some() {
                continue;
            }
            let Some(&arg_sid) = arg_ids.get(orel.arg_index) else {
                continue;
            };
            let prov = structural_map(orel, Vec::new());
            if orel.relation == "embeds" {
                self.rels.add_embed(arg_sid, sid, orel.embed_quals, prov);
            } else if orel.relation == "surjects" {
                self.rels
                    .add_surject(sid, arg_sid, orel.map_quals.close(), prov);
            }
        }

        // 4. Declarative unconditional construction cardinal laws (`construction_cardinal_laws` from KB).
        if self.spaces[sid].op.is_some() {
            let exp_expr = match expr {
                SpaceExpr::Power { exp, .. } => Some(exp.as_ref()),
                _ => None,
            };
            if let Err(c) =
                self.apply_construction_cardinal_laws(sid, op_id, arg_ids, exp_expr, None, None, kb)
            {
                self.set_card_conflict(c);
            }
        }

        // 5. Arbitrary cardinal power `A^κ`: size arithmetic, Tychonoff/product preservation, and concrete homeomorphisms.
        if op_id == "power" && arg_ids.len() == 1 {
            let a = arg_ids[0];
            if let SpaceExpr::Power { base, exp } = expr {
                let exp_node = self.intern_card_expr(exp, kb);
                let size_a = self.cards.intern(CardKey::Func(a, "size".to_string()));
                let size_res = self.cards.intern(CardKey::Func(sid, "size".to_string()));
                let pow_node = self.cards.intern(CardKey::Pow(size_a, exp_node));
                if let Err(c) = self.cards.add_cmp(
                    size_res,
                    CmpOp::Eq,
                    pow_node,
                    CardReason::Arithmetic {
                        desc: "|A^κ| = |A|^κ".to_string(),
                        law: ArithLaw::MkPower,
                        args: self.cards.terms(&[size_res, size_a, exp_node]),
                    },
                ) {
                    self.set_card_conflict(c);
                }

                // 1. Arbitrary-product preservation laws valid for EVERY cardinal `exp` (including 0!).
                for &(prop_id, tactic, eng) in POWER_PRESERVED {
                    if let Some(&pi) = kb.prop_idx.get(prop_id) {
                        self.add_labelled(
                            vec![Lit::neg(self.prop_var(a, pi)), Lit::pos(self.prop_var(sid, pi))],
                            ClauseLabel::PowerPreservation {
                                base_expr: (**base).clone(),
                                power_expr: expr.clone(),
                                prop_id: prop_id.to_string(),
                                lean_tactic: tactic.to_string(),
                                english: eng.to_string(),
                            },
                        );
                    }
                }

                // 2. Structural homeomorphisms for concrete exponents 0, 1, 2, aleph_0:
                let equiv_target: Option<(SpaceExpr, PowerEquivKind)> = match exp.as_ref() {
                    CardExpr::Nat { value: 0 } => kb
                        .space_idx
                        .contains_key("one-point-space")
                        .then(|| {
                            (
                                SpaceExpr::Named {
                                    id: "one-point-space".to_string(),
                                },
                                PowerEquivKind::ZeroToUnit,
                            )
                        }),
                    CardExpr::Const { id } if id == "zero" => kb
                        .space_idx
                        .contains_key("one-point-space")
                        .then(|| {
                            (
                                SpaceExpr::Named {
                                    id: "one-point-space".to_string(),
                                },
                                PowerEquivKind::ZeroToUnit,
                            )
                        }),
                    CardExpr::Nat { value: 1 } => {
                        Some(((**base).clone(), PowerEquivKind::OneToBase))
                    }
                    CardExpr::Const { id } if id == "one" => {
                        Some(((**base).clone(), PowerEquivKind::OneToBase))
                    }
                    CardExpr::Nat { value: 2 } => Some((
                        SpaceExpr::Op {
                            op: "product".to_string(),
                            args: vec![(**base).clone(), (**base).clone()],
                        },
                        PowerEquivKind::TwoToProd,
                    )),
                    CardExpr::Const { id } if id == "aleph0" => Some((
                        SpaceExpr::Op {
                            op: "countable-power".to_string(),
                            args: vec![(**base).clone()],
                        },
                        PowerEquivKind::Aleph0ToCountablePower,
                    )),
                    _ => None,
                };
                if let Some((equiv_expr, kind)) = equiv_target {
                    let eq_id = self.intern_space(&equiv_expr, kb);
                    self.rels.homeos.insert((sid, eq_id), None);
                    self.rels.homeos.insert((eq_id, sid), None);
                    let pair = if sid < eq_id { (sid, eq_id) } else { (eq_id, sid) };
                    self.wired_homeo.insert(pair);
                    for (pi, prop) in kb.kb.properties.iter().enumerate() {
                        if let Some(ref inv) = prop.lean_invariant {
                            self.add_labelled(
                                vec![
                                    Lit::neg(self.prop_var(sid, pi)),
                                    Lit::pos(self.prop_var(eq_id, pi)),
                                ],
                                ClauseLabel::PowerStructuralEquiv {
                                    power_expr: expr.clone(),
                                    equiv_expr: equiv_expr.clone(),
                                    prop_id: prop.id.clone(),
                                    forward: true,
                                    lean_invariant: inv.clone(),
                                    equiv_kind: kind,
                                },
                            );
                            self.add_labelled(
                                vec![
                                    Lit::neg(self.prop_var(eq_id, pi)),
                                    Lit::pos(self.prop_var(sid, pi)),
                                ],
                                ClauseLabel::PowerStructuralEquiv {
                                    power_expr: expr.clone(),
                                    equiv_expr: equiv_expr.clone(),
                                    prop_id: prop.id.clone(),
                                    forward: false,
                                    lean_invariant: inv.clone(),
                                    equiv_kind: kind,
                                },
                            );
                        }
                    }
                }
            }
        }
    }

    fn eval_card_term_spec(
        &mut self,
        spec: &CardTermSpec,
        sid: usize,
        arg_ids: &[usize],
        exp_node: Option<usize>,
    ) -> Option<usize> {
        match spec {
            CardTermSpec::ResultFunc { func } => {
                Some(self.cards.intern(CardKey::Func(sid, func.clone())))
            }
            CardTermSpec::ArgFunc { arg, func } => arg_ids
                .get(*arg)
                .map(|&aid| self.cards.intern(CardKey::Func(aid, func.clone()))),
            CardTermSpec::ParallelFunc { operator, func } => {
                let other = self.spaces.iter().position(|s| {
                    s.op.as_ref().is_some_and(|(op, args)| op == operator && args == arg_ids)
                })?;
                Some(self.cards.intern(CardKey::Func(other, func.clone())))
            }
            CardTermSpec::Exp => exp_node,
            CardTermSpec::Const { id } => Some(self.cards.intern(CardKey::Const(id.clone()))),
            CardTermSpec::Pow { base, exp } => {
                let b = self.eval_card_term_spec(base, sid, arg_ids, exp_node)?;
                let e = self.eval_card_term_spec(exp, sid, arg_ids, exp_node)?;
                Some(self.cards.intern(CardKey::Pow(b, e)))
            }
            CardTermSpec::Max { left, right } => {
                let l = self.eval_card_term_spec(left, sid, arg_ids, exp_node)?;
                let r = self.eval_card_term_spec(right, sid, arg_ids, exp_node)?;
                Some(self.cards.intern(CardKey::Max(l, r)))
            }
        }
    }

    fn apply_construction_cardinal_laws(
        &mut self,
        sid: usize,
        op_id: &str,
        arg_ids: &[usize],
        exp_expr: Option<&CardExpr>,
        known_true: Option<&[Vec<u64>]>,
        known_false: Option<&[Vec<u64>]>,
        kb: &KbIndex,
    ) -> Result<bool, CardConflict> {
        let mut changed = false;
        let mut exp_node_cache: Option<Option<usize>> = None;
        let mut arg_leans_cache: Option<Vec<String>> = None;
        let mut exp_lean_cache: Option<Option<String>> = None;

        for (law_idx, law) in kb.kb.construction_cardinal_laws.iter().enumerate() {
            if law.operator != op_id
                || (law.same_args && !matches!(arg_ids, [a, b] if a == b))
                || self.applied_construction_laws.contains(&(sid, law_idx))
            {
                continue;
            }
            let mut guards: Vec<(usize, String, bool)> = Vec::new();
            if !law.guards.is_empty() {
                let (Some(kt), Some(kf)) = (known_true, known_false) else {
                    continue;
                };
                let cl = &kb.compiled_constr_card_laws[law_idx];
                if !cl.valid {
                    continue;
                }
                let mut guards_ok = true;
                for &(role, pi, positive) in &cl.guards {
                    let target_sid = match role {
                        None => Some(sid),
                        Some(i) => arg_ids.get(i).copied(),
                    };
                    let Some(ts) = target_sid else {
                        guards_ok = false;
                        break;
                    };
                    let held = if positive {
                        kt.get(ts).is_some_and(|b| (b[pi / 64] >> (pi % 64)) & 1 != 0)
                    } else {
                        kf.get(ts).is_some_and(|b| (b[pi / 64] >> (pi % 64)) & 1 != 0)
                    };
                    if !held {
                        guards_ok = false;
                        break;
                    }
                    guards.push((ts, kb.kb.properties[pi].id.clone(), positive));
                }
                if !guards_ok {
                    continue;
                }
            }
            let exp_node = *exp_node_cache
                .get_or_insert_with(|| exp_expr.map(|e| self.intern_card_expr(e, kb)));
            if law.exp_gt_zero {
                let Some(en) = exp_node else {
                    continue;
                };
                let zero_node = self.cards.intern(CardKey::Nat(0));
                let one_node = self.cards.intern(CardKey::Nat(1));
                let is_pos = self.cards.is_lt(zero_node, en)
                    || self.cards.is_le(one_node, en)
                    || self.cards.is_ne(en, zero_node);
                if !is_pos {
                    continue;
                }
            }
            let Some(nl) = self.eval_card_term_spec(&law.left, sid, arg_ids, exp_node) else {
                continue;
            };
            let Some(nr) = self.eval_card_term_spec(&law.right, sid, arg_ids, exp_node) else {
                continue;
            };
            let cmp_op = match law.op.as_str() {
                "=" => CmpOp::Eq,
                "<=" | "≤" => CmpOp::Le,
                ">=" | "≥" => CmpOp::Ge,
                "<" => CmpOp::Lt,
                ">" => CmpOp::Gt,
                _ => continue,
            };
            let arg_leans = arg_leans_cache.get_or_insert_with(|| {
                arg_ids
                    .iter()
                    .map(|&aid| crate::proof::render_space_lean(&self.spaces[aid].expr, kb))
                    .collect()
            });
            let exp_lean = exp_lean_cache
                .get_or_insert_with(|| exp_expr.map(|e| crate::proof::render_card_lean(e, kb)));
            let lean_lines: Vec<String> = law
                .lean_lines
                .iter()
                .map(|tmpl| {
                    let mut s = tmpl.clone();
                    for (i, al) in arg_leans.iter().enumerate() {
                        s = s.replace(&format!("{{arg{i}}}"), al);
                    }
                    if let Some(ref el) = exp_lean {
                        s = s.replace("{exp}", el);
                    }
                    s
                })
                .collect();
            self.applied_construction_laws.insert((sid, law_idx));
            let prev = self.cards.check_cmp(nl, cmp_op, nr);
            self.cards.add_cmp(
                nl,
                cmp_op,
                nr,
                CardReason::ConstructionBound {
                    desc: law.desc.clone(),
                    lean_lines,
                    lean_module: law.lean_module.clone(),
                    guards,
                },
            )?;
            if prev != Some(true) {
                changed = true;
            }
        }
        Ok(changed)
    }

    pub fn intern_card_expr(&mut self, expr: &CardExpr, kb: &KbIndex) -> usize {
        // Intern spaces first to avoid borrow conflicts with `self.cards`.
        self.intern_spaces_in_card(expr, kb);
        let space_map = self.space_by_expr.clone();
        let mut resolver = |s: &SpaceExpr| space_map[s];
        self.cards.intern_expr(expr, &mut resolver)
    }

    fn intern_spaces_in_card(&mut self, expr: &CardExpr, kb: &KbIndex) {
        match expr {
            CardExpr::Func { space, .. } => {
                self.intern_space(space, kb);
            }
            CardExpr::Succ { inner } => self.intern_spaces_in_card(inner, kb),
            CardExpr::Pow { base, exp }
            | CardExpr::Max { left: base, right: exp }
            | CardExpr::Min { left: base, right: exp }
            | CardExpr::Mul { left: base, right: exp } => {
                self.intern_spaces_in_card(base, kb);
                self.intern_spaces_in_card(exp, kb);
            }
            CardExpr::Const { .. } | CardExpr::Nat { .. } | CardExpr::Var { .. } => {}
        }
    }

    /// The contradiction of a cardinal conflict: its steps, with the facts and theorems behind
    /// every property value they use.
    fn card_conflict_contradiction(
        &mut self,
        conflict: CardConflict,
        kb: &KbIndex,
    ) -> Contradiction {
        let mut seen_sel: HashSet<Lit> = HashSet::new();
        let mut core_sels: Vec<Lit> = Vec::new();
        let mut seen_premise: HashSet<Lit> = HashSet::new();
        for reason in &conflict.steps {
            for premise in self.card_reason_premises(reason, kb) {
                if !seen_premise.insert(premise) {
                    continue;
                }
                let neg_lit = premise.not();
                let mut assump = self.selectors.clone();
                assump.push(neg_lit);
                if let SolveResult::Unsat(core) = self.sat.solve(&assump) {
                    for sel in self.minimize_core_preferring_facts(core) {
                        if sel != neg_lit && seen_sel.insert(sel) {
                            core_sels.push(sel);
                        }
                    }
                }
            }
        }
        Contradiction {
            labels: self.core_labels(&core_sels),
            space_exprs: self.space_exprs_vec(),
            summary: conflict.summary.clone(),
            cardinal_conflict: Some(conflict),
        }
    }

    /// The literals stating the properties and conditions that a cardinal step relies on.
    fn card_reason_premises(&self, reason: &CardReason, kb: &KbIndex) -> Vec<Lit> {
        let conditions = reason.conditions();
        let conditions = conditions
            .iter()
            .filter_map(|&(sid, cond)| Some(Lit::pos(self.cond_var(sid, *kb.cond_idx.get(cond)?))));
        reason
            .properties()
            .into_iter()
            .filter_map(|(sid, prop, positive)| {
                Some(Lit::from_signed(self.prop_var(sid, *kb.prop_idx.get(prop)?), positive))
            })
            .chain(conditions)
            .collect()
    }

    /// The literals stating `guards`.
    fn space_guard_lits(&self, guards: &[SpaceGuard], kb: &KbIndex) -> Vec<Lit> {
        guards
            .iter()
            .filter_map(|g| {
                Some(Lit::from_signed(if g.is_condition {
                    self.cond_var(g.space, *kb.cond_idx.get(g.name)?)
                } else {
                    self.prop_var(g.space, *kb.prop_idx.get(g.name)?)
                }, g.positive))
            })
            .collect()
    }

    /// Assert the property that the cardinal graph implies by bridge `bi`, as a clause whose other
    /// literals are the properties and conditions that the bounds rely on.
    fn assert_implied_bridge(&mut self, sid: usize, bi: usize, pi: usize, val: bool, kb: &KbIndex) {
        let cb = &kb.compiled_cardinal_bridges[bi];
        let (Some(nl), Some(nr)) =
            (self.cards.lookup_sym(sid, &cb.left), self.cards.lookup_sym(sid, &cb.right))
        else {
            return;
        };
        let steps = self.cards.explain_cmp(nl, cb.op, nr);
        let mut clause = vec![Lit::from_signed(self.prop_var(sid, pi), val)];
        let used = steps
            .iter()
            .flat_map(|reason| self.card_reason_premises(reason, kb))
            .chain(cb.domain_pi.map(|dom| Lit::pos(self.prop_var(sid, dom))));
        for premise in used {
            let lit = premise.not();
            if !clause.contains(&lit) {
                clause.push(lit);
            }
        }
        let bridge = &kb.kb.cardinal_bridges[bi];
        let label = ClauseLabel::CardinalBridge {
            space: sid,
            space_expr: self.spaces[sid].expr.clone(),
            prop_id: bridge.property.clone(),
            value: val,
            lean: bridge.lean.clone(),
            steps,
        };
        self.add_labelled(clause, label);
    }

    fn set_card_conflict(&mut self, conflict: CardConflict) {
        if self.eager_conflict.is_none() {
            self.eager_conflict = Some(Contradiction {
                labels: Vec::new(),
                space_exprs: self.space_exprs_vec(),
                summary: conflict.summary.clone(),
                cardinal_conflict: Some(conflict),
            });
        }
    }

    /// Assert a signed atomic formula (`Atom` or `Not(Atom)`) into the environment.
    pub fn assert_signed_atom(
        &mut self,
        atom: &Atom,
        positive: bool,
        kb: &KbIndex,
        is_negated_goal: bool,
    ) {
        let mk_label = |desc: String| {
            if is_negated_goal {
                ClauseLabel::NegatedGoal { desc }
            } else {
                ClauseLabel::QueryAssumption { desc }
            }
        };
        match atom {
            Atom::Prop { prop, space } => {
                let sid = self.intern_space(space, kb);
                if let Some(&pi) = kb.prop_idx.get(prop) {
                    let desc = if positive {
                        format!("{prop}({space})")
                    } else {
                        format!("~{prop}({space})")
                    };
                    self.add_labelled(
                        vec![Lit::from_signed(self.prop_var(sid, pi), positive)],
                        mk_label(desc),
                    );
                }
            }
            Atom::Cond { cond, space } => {
                let sid = self.intern_space(space, kb);
                if let Some(&ci) = kb.cond_idx.get(cond) {
                    let desc = if positive {
                        format!("{cond}({space})")
                    } else {
                        format!("~{cond}({space})")
                    };
                    self.add_labelled(
                        vec![Lit::from_signed(self.cond_var(sid, ci), positive)],
                        mk_label(desc),
                    );
                }
            }
            Atom::InFamily {
                space,
                family,
                conditions,
            } => {
                let sid = self.intern_space(space, kb);
                if positive {
                    self.assert_family_membership(sid, family, conditions, kb);
                }
            }
            Atom::Embeds {
                source,
                target,
                quals,
            } => {
                let s = self.intern_space(source, kb);
                let t = self.intern_space(target, kb);
                if positive {
                    self.rels
                        .add_embed(s, t, *quals, RelProvenance::QueryAssumption);
                } else {
                    // Reflexivity supplies only the unconditional predicates of the identity.
                    if s == t && EmbedQuals::IDENTITY.entails(*quals) {
                        self.add_labelled(
                            vec![],
                            ClauseLabel::RelationalReflexivity {
                                space_expr: source.clone(),
                                relation: "embeds".to_string(),
                                embed_quals: *quals,
                                map_quals: MapQuals::CONTINUOUS,
                            },
                        );
                    }
                }
            }
            Atom::Surjects {
                source,
                target,
                quals,
            } => {
                let s = self.intern_space(source, kb);
                let t = self.intern_space(target, kb);
                if positive {
                    self.rels
                        .add_surject(s, t, *quals, RelProvenance::QueryAssumption);
                } else if s == t {
                    self.add_labelled(
                        vec![],
                        ClauseLabel::RelationalReflexivity {
                            space_expr: source.clone(),
                            relation: "surjects".to_string(),
                            embed_quals: EmbedQuals::BARE,
                            map_quals: quals.close(),
                        },
                    );
                }
            }
            Atom::Homeo { left, right } => {
                let a = self.intern_space(left, kb);
                let b = self.intern_space(right, kb);
                if positive {
                    self.rels.add_homeo(a, b, RelProvenance::QueryAssumption);
                } else if a == b {
                    self.add_labelled(
                        vec![],
                        ClauseLabel::RelationalReflexivity {
                            space_expr: left.clone(),
                            relation: "homeo".to_string(),
                            embed_quals: EmbedQuals::BARE,
                            map_quals: MapQuals::CONTINUOUS,
                        },
                    );
                }
            }
            Atom::CardCmp { left, op, right } => {
                let eff_op = if positive { *op } else { op.negate() };
                let nl = self.intern_card_expr(left, kb);
                let nr = self.intern_card_expr(right, kb);
                let desc = format!("{left} {} {right}", eff_op.symbol());
                if let Err(conflict) = self.cards.add_cmp(
                    nl,
                    eff_op,
                    nr,
                    CardReason::QueryAssumption { desc },
                ) {
                    self.set_card_conflict(conflict);
                }
            }
            Atom::NatCmp { left, op, right } => {
                let eff_op = if positive { *op } else { op.negate() };
                self.nat_assumptions
                    .push((left.clone(), eff_op, right.clone()));
                // Bridge `dim(x) <= k` / `dim(x) = k` / `dim(x) < inf` into `finite-dimensional(x)`
                // (and `dim(x) <= 1` into `dim-at-most-one(x)`) inside SAT!
                if let NatExpr::Func { func, space } = left {
                    if func == "dim" {
                        let sid = self.intern_space(space, kb);
                        let is_finite_bound = match (eff_op, right) {
                            (CmpOp::Le | CmpOp::Eq, NatExpr::Lit { .. } | NatExpr::Var { .. }) => true,
                            (CmpOp::Lt, NatExpr::Lit { .. } | NatExpr::Var { .. } | NatExpr::Inf) => true,
                            _ => false,
                        };
                        if is_finite_bound {
                            if let Some(&pi) = kb.prop_idx.get("finite-dimensional") {
                                self.add_labelled(
                                    vec![Lit::pos(self.prop_var(sid, pi))],
                                    ClauseLabel::QueryAssumption {
                                        desc: format!(
                                            "finite-dimensional({space}) (from {left} {} {right})",
                                            eff_op.symbol()
                                        ),
                                    },
                                );
                            }
                        }
                        if matches!((eff_op, right), (CmpOp::Le | CmpOp::Eq, NatExpr::Lit { value: 0 | 1 }) | (CmpOp::Lt, NatExpr::Lit { value: 1 | 2 })) {
                            if let Some(&pi) = kb.prop_idx.get("dim-at-most-one") {
                                self.add_labelled(
                                    vec![Lit::pos(self.prop_var(sid, pi))],
                                    ClauseLabel::QueryAssumption {
                                        desc: format!(
                                            "dim-at-most-one({space}) (from {left} {} {right})",
                                            eff_op.symbol()
                                        ),
                                    },
                                );
                            }
                        }
                    }
                }
            }
            Atom::Axiom { id } => {
                let lit = if positive {
                    id.clone()
                } else {
                    format!("~{id}")
                };
                let mut combined: Vec<String> = self.axioms.iter().cloned().collect();
                combined.push(lit.clone());
                match close_axioms(kb, &combined) {
                    Ok(closed) => {
                        self.axioms = closed;
                        if let Err(conflict) = self.cards.apply_axiom_edges(&self.axioms) {
                            self.set_card_conflict(conflict);
                        }
                    }
                    Err(msg) => {
                        if self.eager_conflict.is_none() {
                            self.eager_conflict = Some(Contradiction {
                                labels: vec![ClauseLabel::QueryAssumption {
                                    desc: format!("axiom `{lit}` contradicts active model axioms"),
                                }],
                                space_exprs: self.space_exprs_vec(),
                                cardinal_conflict: None,
                                summary: msg,
                            });
                        }
                    }
                }
            }
        }
    }

    /// Assert a quantifier-free NNF formula into the environment (using Tseitin clauses for disjunctions!).
    pub fn assert_qf_nnf(&mut self, f: &Formula, kb: &KbIndex, is_negated_goal: bool) {
        match f {
            Formula::True => {}
            Formula::False => {
                self.add_labelled(
                    vec![],
                    if is_negated_goal {
                        ClauseLabel::NegatedGoal {
                            desc: "false".to_string(),
                        }
                    } else {
                        ClauseLabel::QueryAssumption {
                            desc: "false".to_string(),
                        }
                    },
                );
            }
            Formula::Atom(a) => self.assert_signed_atom(a, true, kb, is_negated_goal),
            Formula::Not(inner) => {
                if let Formula::Atom(a) = inner.as_ref() {
                    self.assert_signed_atom(a, false, kb, is_negated_goal);
                }
            }
            Formula::And(items) => {
                for item in items {
                    self.assert_qf_nnf(item, kb, is_negated_goal);
                }
            }
            Formula::Or(items) => {
                // Encode pure property/condition disjunction directly as a SAT clause!
                if let Some(clause) = self.try_encode_disjunction(items, kb) {
                    let desc = f.to_string();
                    self.add_labelled(
                        clause,
                        if is_negated_goal {
                            ClauseLabel::NegatedGoal { desc }
                        } else {
                            ClauseLabel::QueryAssumption { desc }
                        },
                    );
                }
            }
            _ => {}
        }
    }

    fn try_encode_disjunction(&mut self, items: &[Formula], kb: &KbIndex) -> Option<Vec<Lit>> {
        let mut lits = Vec::new();
        for item in items {
            match item {
                Formula::Atom(Atom::Prop { prop, space }) => {
                    let sid = self.intern_space(space, kb);
                    let &pi = kb.prop_idx.get(prop)?;
                    lits.push(Lit::pos(self.prop_var(sid, pi)));
                }
                Formula::Not(inner) => match inner.as_ref() {
                    Formula::Atom(Atom::Prop { prop, space }) => {
                        let sid = self.intern_space(space, kb);
                        let &pi = kb.prop_idx.get(prop)?;
                        lits.push(Lit::neg(self.prop_var(sid, pi)));
                    }
                    Formula::Atom(Atom::Cond { cond, space }) => {
                        let sid = self.intern_space(space, kb);
                        let &ci = kb.cond_idx.get(cond)?;
                        lits.push(Lit::neg(self.cond_var(sid, ci)));
                    }
                    _ => return None,
                },
                Formula::Atom(Atom::Cond { cond, space }) => {
                    let sid = self.intern_space(space, kb);
                    let &ci = kb.cond_idx.get(cond)?;
                    lits.push(Lit::pos(self.cond_var(sid, ci)));
                }
                _ => return None,
            }
        }
        Some(lits)
    }

    /// Run DPLL(T) fixed-point propagation across SAT, Relations, and Cardinals, returning
    /// per-space known-true and known-false property bitsets (zero `HashSet<String>` allocations).
    pub fn check_consistency_known(
        &mut self,
        kb: &KbIndex,
    ) -> Result<(Vec<Vec<u64>>, Vec<Vec<u64>>), Contradiction> {
        self.check_consistency_known_inner(kb, false, false)
            .map(|(kt, kf, _)| (kt, kf))
    }

    /// Like `check_consistency_known`, and additionally verifies a complete SAT model against
    /// `self.cards` and `self.rels` so pure-implication axiom-sweep regimes can soundly prune
    /// atoms whose ZFC model already satisfies every delta implication.
    pub(crate) fn check_consistency_known_with_model(
        &mut self,
        kb: &KbIndex,
    ) -> Result<(Vec<Vec<u64>>, Vec<Vec<u64>>, Option<Vec<(Vec<u64>, Vec<u64>)>>), Contradiction> {
        self.check_consistency_known_inner(kb, true, true)
    }

    fn verify_sat_model_bits(
        &self,
        kb: &KbIndex,
        model_assigns: &[crate::sat::Val],
    ) -> Option<Vec<(Vec<u64>, Vec<u64>)>> {
        #[inline]
        fn has_bit(bits: &[u64], pi: usize) -> bool {
            (bits[pi / 64] >> (pi % 64)) & 1 != 0
        }
        let pw = kb.prop_words;
        let n_spaces = self.spaces.len();
        if n_spaces == 0 {
            return Some(Vec::new());
        }
        for (sid, node) in self.spaces.iter().enumerate() {
            if let Some((ref op, _)) = node.op {
                if kb.has_guarded_maps(op) {
                    return None;
                }
            }
            if matches!(&node.expr, SpaceExpr::Power { .. })
                && !self.wired_power_nonzero.contains(&sid)
            {
                return None;
            }
        }
        let mut m_true: Vec<Vec<u64>> = vec![vec![0u64; pw]; n_spaces];
        let mut m_false: Vec<Vec<u64>> = vec![vec![0u64; pw]; n_spaces];
        for sid in 0..n_spaces {
            let base = self.spaces[sid].sat_base;
            if base + self.num_props > model_assigns.len() {
                return None;
            }
            for pi in 0..self.num_props {
                match model_assigns[base + pi] {
                    crate::sat::Val::True => m_true[sid][pi / 64] |= 1u64 << (pi % 64),
                    crate::sat::Val::False => m_false[sid][pi / 64] |= 1u64 << (pi % 64),
                    crate::sat::Val::Unassigned => {}
                }
            }
        }
        let mut rels = self.rels.clone();
        if rels.close_with_bits(&m_true, &m_false, |p| kb.prop_idx.get(p).copied()) {
            return None;
        }
        let mut cards = self.cards.clone();
        for sid in 0..n_spaces {
            for (bi, cb) in kb.compiled_cardinal_bridges.iter().enumerate() {
                let Some(prop_pi) = cb.prop_pi else { continue };
                if let Some(dom_pi) = cb.domain_pi {
                    if !has_bit(&m_true[sid], dom_pi) {
                        continue;
                    }
                } else if cb.has_unknown_domain {
                    continue;
                }
                let val = if has_bit(&m_true[sid], prop_pi) {
                    true
                } else if has_bit(&m_false[sid], prop_pi) {
                    false
                } else {
                    continue;
                };
                let nl = cards.resolve_sym(sid, &cb.left);
                let nr = cards.resolve_sym(sid, &cb.right);
                let eff_op = if val { cb.op } else { cb.op.negate() };
                if cards.check_cmp(nl, eff_op, nr) != Some(true) {
                    let b = &kb.kb.cardinal_bridges[bi];
                    if cards
                        .add_cmp(
                            nl,
                            eff_op,
                            nr,
                            CardReason::Bridge {
                                space_id: sid,
                                space_name: None,
                                property: b.property.clone(),
                                positive: val,
                                domain: b.domain.clone(),
                                lean: b.lean.clone(),
                            },
                        )
                        .is_err()
                    {
                        return None;
                    }
                }
            }
            if let Some((ref op_id, ref arg_ids)) = self.spaces[sid].op {
                for (law_idx, law) in kb.kb.construction_cardinal_laws.iter().enumerate() {
                    if law.operator != *op_id
                        || (law.same_args && !matches!(arg_ids.as_slice(), [a, b] if a == b))
                        || self.applied_construction_laws.contains(&(sid, law_idx))
                    {
                        continue;
                    }
                    let cl = &kb.compiled_constr_card_laws[law_idx];
                    if !cl.valid {
                        continue;
                    }
                    let guards_ok = cl.guards.iter().all(|&(role, pi, positive)| {
                        let target_sid = match role {
                            None => Some(sid),
                            Some(i) => arg_ids.get(i).copied(),
                        };
                        target_sid.is_some_and(|ts| {
                            if positive {
                                has_bit(&m_true[ts], pi)
                            } else {
                                has_bit(&m_false[ts], pi)
                            }
                        })
                    });
                    if guards_ok {
                        return None;
                    }
                }
            }
        }
        let mut converged = false;
        for _ in 0..8 {
            let mut c_changed = false;
            for sid in 0..n_spaces {
                match cards.propagate_space_rules_bits(sid, kb, &m_true[sid], &m_false[sid]) {
                    Ok(true) => c_changed = true,
                    Ok(false) => {}
                    Err(_) => return None,
                }
            }
            match rels.propagate_cardinals_bits(&mut cards, &m_true, kb) {
                Ok(true) => c_changed = true,
                Ok(false) => {}
                Err(_) => return None,
            }
            match cards.close_powers_and_unequals() {
                Ok(true) => c_changed = true,
                Ok(false) => {}
                Err(_) => return None,
            }
            if !c_changed {
                converged = true;
                break;
            }
        }
        if !converged {
            return None;
        }
        for sid in 0..n_spaces {
            for (_, pi, val) in cards.implied_bridges_bits(sid, kb, &m_true[sid]) {
                let agrees = if val {
                    has_bit(&m_true[sid], pi)
                } else {
                    has_bit(&m_false[sid], pi)
                };
                if !agrees {
                    return None;
                }
            }
        }
        Some(m_true.into_iter().zip(m_false).collect())
    }

    fn check_consistency_known_inner(
        &mut self,
        kb: &KbIndex,
        capture_model: bool,
        allow_model_shortcut: bool,
    ) -> Result<(Vec<Vec<u64>>, Vec<Vec<u64>>, Option<Vec<(Vec<u64>, Vec<u64>)>>), Contradiction> {
        #[inline]
        fn has_bit(bits: &[u64], pi: usize) -> bool {
            (bits[pi / 64] >> (pi % 64)) & 1 != 0
        }
        #[inline]
        fn set_bit(bits: &mut [u64], pi: usize) -> bool {
            let mask = 1u64 << (pi % 64);
            let slot = &mut bits[pi / 64];
            if (*slot & mask) != 0 {
                false
            } else {
                *slot |= mask;
                true
            }
        }
        if let Some(c) = self.eager_conflict.clone() {
            if c.labels.is_empty() {
                if let Some(cc) = c.cardinal_conflict {
                    return Err(self.card_conflict_contradiction(cc, kb));
                }
            }
            return Err(c);
        }

        let pw = kb.prop_words;
        let n_spaces = self.spaces.len();
        let mut known_true: Vec<Vec<u64>> = vec![vec![0u64; pw]; n_spaces];
        let mut known_false: Vec<Vec<u64>> = vec![vec![0u64; pw]; n_spaces];

        let mut sat_verified = false;
        let mut probe_vars = Vec::new();
        let mut last_model: Option<Vec<crate::sat::Val>> = None;
        for _round in 0..16 {
            let mut changed = false;

            // 1. Wire relational property transfers & homeomorphism invariance for all active relation edges.
            changed |= self.wire_relational_sat_clauses(kb);

            // 2. Fast unit propagation first (microseconds). If it conflicts, immediately run full
            //    SAT to extract the minimal UNSAT core.
            match self.sat.unit_propagate_under(&self.selectors) {
                Err(()) => {
                    if let SolveResult::Unsat(core) = self.sat.solve(&self.selectors) {
                        let core = self.try_transfer_shortcut(core);
                        let min_core = self.minimize_core_preferring_facts(core);
                        let labels = self.core_labels(&min_core);
                        let summary =
                            format!("propositional/topological contradiction ({} rules)", labels.len());
                        return Err(Contradiction {
                            labels,
                            space_exprs: self.space_exprs_vec(),
                            cardinal_conflict: None,
                            summary,
                        });
                    }
                }
                Ok(up) => {
                    for (v, val) in up {
                        for sid in 0..n_spaces {
                            let base = self.spaces[sid].sat_base;
                            if v >= base && v < base + self.num_props {
                                let pi = v - base;
                                if val {
                                    if set_bit(&mut known_true[sid], pi) {
                                        changed = true;
                                    }
                                } else if set_bit(&mut known_false[sid], pi) {
                                    changed = true;
                                }
                                break;
                            }
                        }
                    }
                }
            }

            // 3. Close relation upgrades (compact + t2 => closed, closed + dense => homeo) & transitivity.
            //    Also wire product structural embeddings when other factor is known nonempty!
            if self.rels.close_with_bits(&known_true, &known_false, |p| kb.prop_idx.get(p).copied()) {
                changed = true;
            }
            // Some structural embeddings have additional image properties only under
            // hypotheses on an argument. Keep the guard on the proof of this very map.
            for sid in 0..n_spaces {
                let Some((op, args)) = self.spaces[sid].op.clone() else { continue };
                for orel in &kb.kb.operator_relations {
                    let Some(req) = orel.embed_guard else { continue };
                    if op != orel.operator || orel.relation != "embeds" {
                        continue;
                    }
                    let Some(&arg) = args.get(orel.arg_index) else { continue };
                    let guard = match req {
                        OperatorEmbedGuard::Nonempty(i) => {
                            let Some(&s) = args.get(i) else { continue };
                            let Some(&ci) = kb.cond_idx.get("nonempty") else { continue };
                            if !self.is_cond_forced(s, ci) {
                                continue;
                            }
                            SpaceGuard::condition(s, "nonempty")
                        }
                        OperatorEmbedGuard::Compact(i) | OperatorEmbedGuard::Noncompact(i) => {
                            let Some(&s) = args.get(i) else { continue };
                            let positive = matches!(req, OperatorEmbedGuard::Compact(_));
                            let bits = if positive { &known_true } else { &known_false };
                            if !kb.prop_compact.is_some_and(|pi| has_bit(&bits[s], pi)) {
                                continue;
                            }
                            SpaceGuard { positive, ..SpaceGuard::property(s, "compact") }
                        }
                    };
                    let prov = structural_map(orel, vec![guard]);
                    changed |= self.rels.add_embed(arg, sid, orel.embed_quals, prov);
                }
            }
            // Check product structural relations (`A ↪ A × B` and `A × B ↠ A` when `B` is nonempty)
            if let Some(&ne_ci) = kb.cond_idx.get("nonempty") {
                for sid in 0..n_spaces {
                    if let Some((ref op, ref args)) = self.spaces[sid].op.clone() {
                        if op == "product" && args.len() == 2 {
                            let (a, b) = (args[0], args[1]);
                            // The factor `f` maps to and from the product through a point of `other`.
                            for (f, other, mk, embedding, closed_map, projection, section) in [
                                (
                                    a,
                                    b,
                                    "fun z ↦ (z, p)",
                                    "isEmbedding_prodMkLeft p",
                                    "isClosedMap_prodMk_right p",
                                    "Prod.fst, continuous_fst, isOpenMap_fst",
                                    "(z, p)",
                                ),
                                (
                                    b,
                                    a,
                                    "Prod.mk p",
                                    "isEmbedding_prodMkRight p",
                                    "isClosedMap_prodMk_left p",
                                    "Prod.snd, continuous_snd, isOpenMap_snd",
                                    "(p, z)",
                                ),
                            ] {
                                if !self.is_cond_forced(other, ne_ci) {
                                    continue;
                                }
                                let nonempty = SpaceGuard::condition(other, "nonempty");
                                let t1 = kb.prop_t1.is_some_and(|pi| has_bit(&known_true[other], pi));
                                let (quals, lean, guards) = if t1 {
                                    (
                                        EmbedQuals::CLOSED,
                                        format!("fun ⟨p⟩ _ ↦ ⟨{mk}, .of_isEmbedding_isClosedMap ({embedding}) ({closed_map})⟩"),
                                        vec![nonempty, SpaceGuard::property(other, "t1")],
                                    )
                                } else {
                                    (EmbedQuals::BARE, format!("fun ⟨p⟩ ↦ ⟨{mk}, {embedding}⟩"), vec![nonempty])
                                };
                                changed |= self.rels.add_embed(
                                    f,
                                    sid,
                                    quals,
                                    RelProvenance::Structural {
                                        desc: "a factor embeds in a product whose other factor is nonempty".to_string(),
                                        lean: lean.clone(),
                                        proof: Some(MapProof { lean, module: String::new(), guards }),
                                    },
                                );
                                let lean = format!("fun ⟨p⟩ ↦ ⟨{projection}, fun z ↦ ⟨{section}, rfl⟩⟩");
                                changed |= self.rels.add_surject(
                                    sid,
                                    f,
                                    MapQuals { open: true, ..MapQuals::CONTINUOUS },
                                    RelProvenance::Structural {
                                        desc: "a product projects onto a factor when the other is nonempty".to_string(),
                                        lean: lean.clone(),
                                        proof: Some(MapProof {
                                            lean,
                                            module: String::new(),
                                            guards: vec![nonempty],
                                        }),
                                    },
                                );
                            }
                        }
                    }
                }
            }

            // Check nonzero-exponent power reflection (`k >= 1` / `k > 0` / `k != 0` => `X ↪ X^k` and `X^k ↠ X`)
            if self.spaces.iter().enumerate().any(|(sid, node)| {
                !self.wired_power_nonzero.contains(&sid)
                    && matches!(&node.expr, SpaceExpr::Power { .. })
            }) {
                let zero_node = self.cards.intern(CardKey::Nat(0));
                let one_node = self.cards.intern(CardKey::Nat(1));
                let open_map = MapQuals {
                    open: true,
                    ..MapQuals::CONTINUOUS
                }
                .close();
                let power_nodes: Vec<(usize, usize, SpaceExpr, SpaceExpr, CardExpr)> = self
                    .spaces
                    .iter()
                    .enumerate()
                    .filter_map(|(sid, node)| {
                        if self.wired_power_nonzero.contains(&sid) {
                            return None;
                        }
                        if let (
                            SpaceExpr::Power { base, exp },
                            Some((ref op, ref args)),
                        ) = (&node.expr, &node.op)
                        {
                            if op == "power" && args.len() == 1 {
                                return Some((
                                    sid,
                                    args[0],
                                    (**base).clone(),
                                    node.expr.clone(),
                                    (**exp).clone(),
                                ));
                            }
                        }
                        None
                    })
                    .collect();
                for (sid, b_id, base_expr, power_expr, exp) in power_nodes {
                    let exp_node = self.intern_card_expr(&exp, kb);
                    let is_nonzero = self.cards.is_le(one_node, exp_node)
                        || self.cards.is_lt(zero_node, exp_node)
                        || self.cards.is_ne(exp_node, zero_node);
                    if !is_nonzero {
                        continue;
                    }
                    self.wired_power_nonzero.insert(sid);
                    for tr in &kb.kb.relational_transfers {
                        if !tr.guards.is_empty() {
                            continue;
                        }
                        let (Some(&pi), Some(&ci)) = (
                            kb.prop_idx.get(&tr.premise_prop),
                            kb.prop_idx.get(&tr.conclusion_prop),
                        ) else {
                            continue;
                        };
                        let applies = if tr.relation == "embeds" {
                            !tr.embedding_forward && tr.embed_quals.is_bare()
                        } else if tr.relation == "surjects" {
                            open_map.entails(tr.map_quals)
                        } else {
                            false
                        };
                        if applies {
                            self.add_labelled(
                                vec![
                                    Lit::neg(self.prop_var(sid, pi)),
                                    Lit::pos(self.prop_var(b_id, ci)),
                                ],
                                ClauseLabel::PowerNonzeroReflection {
                                    base_expr: base_expr.clone(),
                                    power_expr: power_expr.clone(),
                                    exp: exp.clone(),
                                    relation: tr.relation.clone(),
                                    premise_prop: tr.premise_prop.clone(),
                                    conclusion_prop: tr.conclusion_prop.clone(),
                                    lean_term: tr.lean_term.clone(),
                                    lean_module: tr.lean_module.clone(),
                                },
                            );
                            changed = true;
                        }
                    }
                }
            }

            // 4. Push SAT binary facts into CardinalGraph via BRIDGES, propagate RULES & relational cardinals!
            for sid in 0..n_spaces {
                for (bi, cb) in kb.compiled_cardinal_bridges.iter().enumerate() {
                    let Some(prop_pi) = cb.prop_pi else { continue };
                    if let Some(dom_pi) = cb.domain_pi {
                        if !has_bit(&known_true[sid], dom_pi) {
                            continue;
                        }
                    } else if cb.has_unknown_domain {
                        continue;
                    }
                    let known_val = if has_bit(&known_true[sid], prop_pi) {
                        Some(true)
                    } else if has_bit(&known_false[sid], prop_pi) {
                        Some(false)
                    } else {
                        None
                    };
                    let Some(val) = known_val else { continue };
                    let nl = self.cards.resolve_sym(sid, &cb.left);
                    let nr = self.cards.resolve_sym(sid, &cb.right);
                    let eff_op = if val { cb.op } else { cb.op.negate() };
                    let prev_known = self.cards.check_cmp(nl, eff_op, nr);
                    if prev_known != Some(true) {
                        let b = &kb.kb.cardinal_bridges[bi];
                        let space_name = match &self.spaces[sid].expr {
                            SpaceExpr::Named { id } => Some(id.clone()),
                            _ => None,
                        };
                        if let Err(conflict) = self.cards.add_cmp(
                            nl,
                            eff_op,
                            nr,
                            CardReason::Bridge {
                                space_id: sid,
                                space_name,
                                property: b.property.clone(),
                                positive: val,
                                domain: b.domain.clone(),
                                lean: b.lean.clone(),
                            },
                        ) {
                            return Err(self.card_conflict_contradiction(conflict, kb));
                        }
                        changed = true;
                    }
                }
                match self.cards.propagate_space_rules_bits(
                    sid, kb, &known_true[sid], &known_false[sid],
                ) {
                    Ok(true) => changed = true,
                    Ok(false) => {}
                    Err(conflict) => return Err(self.card_conflict_contradiction(conflict, kb)),
                }
                if let Some((op_id, arg_ids)) = self.spaces[sid].op.clone() {
                    let exp_expr = match &self.spaces[sid].expr {
                        SpaceExpr::Power { exp, .. } => Some((**exp).clone()),
                        _ => None,
                    };
                    match self.apply_construction_cardinal_laws(
                        sid,
                        &op_id,
                        &arg_ids,
                        exp_expr.as_ref(),
                        Some(&known_true),
                        Some(&known_false),
                        kb,
                    ) {
                        Ok(true) => changed = true,
                        Ok(false) => {}
                        Err(conflict) => return Err(self.card_conflict_contradiction(conflict, kb)),
                    }
                }
            }

            match self.rels.propagate_cardinals_bits(&mut self.cards, &known_true, kb) {
                Ok(true) => changed = true,
                Ok(false) => {}
                Err(conflict) => return Err(self.card_conflict_contradiction(conflict, kb)),
            }
            match self.cards.close_powers_and_unequals() {
                Ok(true) => changed = true,
                Ok(false) => {}
                Err(conflict) => return Err(self.card_conflict_contradiction(conflict, kb)),
            }

            // 5. Push cardinal-implied binary properties back into SAT!
            for sid in 0..n_spaces {
                let implied = self.cards.implied_bridges_bits(sid, kb, &known_true[sid]);
                for (bi, pi, val) in implied {
                    let known = if val { &mut known_true[sid] } else { &mut known_false[sid] };
                    // A property that is already known needs no second proof through the bounds
                    // it gives. The bit is set here because the guards of the clause below may be
                    // known only from probing, which unit propagation does not repeat.
                    if !set_bit(known, pi) {
                        continue;
                    }
                    changed = true;
                    if self.asserted_bridges.insert((sid, pi, val)) {
                        self.assert_implied_bridge(sid, bi, pi, val, kb);
                    }
                    // A premise may be known only by probing, out of reach of unit propagation.
                    let known = if val { &mut known_true[sid] } else { &mut known_false[sid] };
                    changed |= set_bit(known, pi);
                }
            }

            if changed {
                sat_verified = false;
                continue;
            }

            // 6. Fast unit+cardinal fixed point stabilized! Now run exact SAT + forced-literal
            //    probing on remaining `kb.trigger_props` (once per stabilized clause set).
            if sat_verified {
                break;
            }
            probe_vars.clear();
            for sid in 0..n_spaces {
                // Skip spaces homeomorphic to an earlier space: all their topological properties are identical.
                if (0..sid).any(|prev| self.rels.homeos.contains_key(&(prev, sid))) {
                    continue;
                }
                for &pi in &kb.trigger_props {
                    if !has_bit(&known_true[sid], pi) && !has_bit(&known_false[sid], pi) {
                        probe_vars.push(self.prop_var(sid, pi));
                    }
                }
            }
            if !probe_vars.is_empty() && allow_model_shortcut {
                // Sound DPLL(T) model shortcut: solve SAT once first. If UNSAT, return the core
                // immediately; if SAT and the model satisfies all cardinal/relational theory rules
                // at fixed point, consistency is proven without running ~80-160 forced_literals solves!
                match self.sat.solve(&self.selectors) {
                    SolveResult::Unsat(core) => {
                        let min_core = self.minimize_core_preferring_facts(core);
                        let labels = self.core_labels(&min_core);
                        let summary =
                            format!("propositional/topological contradiction ({} rules)", labels.len());
                        return Err(Contradiction {
                            labels,
                            space_exprs: self.space_exprs_vec(),
                            cardinal_conflict: None,
                            summary,
                        });
                    }
                    SolveResult::Sat => {
                        let model = self.sat.assigns_snapshot();
                        if let Some(verified) = self.verify_sat_model_bits(kb, &model) {
                            return Ok((
                                known_true,
                                known_false,
                                if capture_model { Some(verified) } else { None },
                            ));
                        }
                    }
                }
            }
            if !probe_vars.is_empty() {
                let probe_res = if capture_model {
                    self.sat
                        .forced_literals_with_model(&self.selectors, &probe_vars)
                        .map(|(f, m)| {
                            last_model = Some(m);
                            f
                        })
                } else {
                    self.sat.forced_literals(&self.selectors, &probe_vars)
                };
                match probe_res {
                    Err(core) => {
                        let min_core = self.minimize_core_preferring_facts(core);
                        let labels = self.core_labels(&min_core);
                        let summary =
                            format!("propositional/topological contradiction ({} rules)", labels.len());
                        return Err(Contradiction {
                            labels,
                            space_exprs: self.space_exprs_vec(),
                            cardinal_conflict: None,
                            summary,
                        });
                    }
                    Ok(forced) => {
                        for (v, val) in forced {
                            for sid in 0..n_spaces {
                                let base = self.spaces[sid].sat_base;
                                if v >= base && v < base + self.num_props {
                                    let pi = v - base;
                                    if val {
                                        if set_bit(&mut known_true[sid], pi) {
                                            changed = true;
                                        }
                                    } else if set_bit(&mut known_false[sid], pi) {
                                        changed = true;
                                    }
                                    break;
                                }
                            }
                        }
                    }
                }
            } else {
                match self.sat.solve(&self.selectors) {
                    SolveResult::Unsat(core) => {
                        let min_core = self.minimize_core_preferring_facts(core);
                        let labels = self.core_labels(&min_core);
                        let summary =
                            format!("propositional/topological contradiction ({} rules)", labels.len());
                        return Err(Contradiction {
                            labels,
                            space_exprs: self.space_exprs_vec(),
                            cardinal_conflict: None,
                            summary,
                        });
                    }
                    SolveResult::Sat => {
                        if capture_model {
                            last_model = Some(self.sat.assigns_snapshot());
                        }
                    }
                }
            }
            sat_verified = true;
            if !changed {
                break;
            }
        }

        let verified_model = if capture_model {
            last_model
                .as_deref()
                .and_then(|m| self.verify_sat_model_bits(kb, m))
        } else {
            None
        };
        Ok((known_true, known_false, verified_model))
    }

    pub fn check_consistency_bits(&mut self, kb: &KbIndex) -> Result<Vec<Vec<u64>>, Contradiction> {
        self.check_consistency_known(kb).map(|(kt, _)| kt)
    }

    /// Run DPLL(T) fixed-point propagation and discard per-space property sets.
    pub fn check_consistency_ok(&mut self, kb: &KbIndex) -> Result<(), Contradiction> {
        self.check_consistency_known_inner(kb, false, true).map(|_| ())
    }

    /// Run DPLL(T) fixed-point propagation across SAT, Relations, and Cardinals.
    /// Returns `Err(Contradiction)` if unsatisfiable, or `Ok(known_props_per_space)` if consistent!
    pub fn check_consistency(&mut self, kb: &KbIndex) -> Result<Vec<HashSet<String>>, Contradiction> {
        let bits = self.check_consistency_bits(kb)?;
        let mut out = Vec::with_capacity(bits.len());
        for space_bits in bits {
            let mut set = HashSet::new();
            for (wi, &word) in space_bits.iter().enumerate() {
                let mut w = word;
                while w != 0 {
                    let b = w.trailing_zeros() as usize;
                    let pi = wi * 64 + b;
                    if let Some(p) = kb.kb.properties.get(pi) {
                        set.insert(p.id.clone());
                    }
                    w &= w - 1;
                }
            }
            out.push(set);
        }
        Ok(out)
    }

    /// A contradiction on a product may be found before the projection rule is
    /// activated. Try establishing the factors' own properties before applying
    /// the transfers, leaving implications on the result until last.
    fn try_transfer_shortcut(&mut self, core: Vec<Lit>) -> Vec<Lit> {
        // Even a short core can take a detour via an implication on the
        // constructed space. Retry exactly when such a rule can be deferred.
        let on_result = |space: usize| matches!(self.spaces[space].expr, SpaceExpr::Op { .. });
        if self.spaces.len() == 1 || !core.iter().any(|&sel| {
            matches!(self.stored_label_for(sel),
                Some(StoredLabel::Implication { space, .. }) if on_result(*space))
        }) {
            return core;
        }
        let mut ordered = self.selectors.clone();
        ordered.sort_by_key(|&sel| match self.stored_label_for(sel) {
            Some(StoredLabel::Implication { space, .. }) if on_result(*space) => 3,
            Some(StoredLabel::Implication { .. }) => 1,
            Some(StoredLabel::Other(label)) if matches!(label.as_ref(), ClauseLabel::Transfer { .. }) => 2,
            _ => 0,
        });
        match self.sat.solve(&ordered) {
            SolveResult::Unsat(other) if other.len() < core.len() => other,
            _ => core,
        }
    }

    /// Minimize an UNSAT core while preferring to drop implications/transfers before direct space facts.
    /// Does a single fast greedy pass (plus one reverse pass if still > 6 implications), keeping runtime < 5ms.
    fn minimize_core_preferring_facts(&mut self, mut core: Vec<Lit>) -> Vec<Lit> {
        let drop_priority = |env: &DpllEnv, l: &Lit| -> u8 {
            match env.label_for(*l) {
                Some(ClauseLabel::CardinalBridge { .. }) => 0,
                Some(ClauseLabel::ConditionImpliedBy { prop_id, .. })
                    if prop_id == "empty-space-property" => 2,
                Some(ClauseLabel::Implication { .. })
                | Some(ClauseLabel::Transfer { .. })
                | Some(ClauseLabel::OperatorNonempty { .. })
                | Some(ClauseLabel::ProductSum { .. })
                | Some(ClauseLabel::RelationalTransfer { .. })
                | Some(ClauseLabel::ImageConflict { .. })
                | Some(ClauseLabel::HomeoInvariance { .. })
                | Some(ClauseLabel::PowerPreservation { .. })
                | Some(ClauseLabel::PowerStructuralEquiv { .. })
                | Some(ClauseLabel::PowerNonzeroReflection { .. })
                | Some(ClauseLabel::ConditionImpliedBy { .. }) => 1,
                Some(ClauseLabel::FamilyValue { .. })
                | Some(ClauseLabel::SpaceFact { .. })
                | Some(ClauseLabel::SpaceCondition { .. })
                | Some(ClauseLabel::RelationalReflexivity { .. }) => 3,
                Some(ClauseLabel::QueryAssumption { .. })
                | Some(ClauseLabel::NegatedGoal { .. })
                | None => 4,
            }
        };
        core.sort_by_key(|l| drop_priority(self, l));
        self.sat.minimize_core(core, &[])
    }

    /// The Lean type of an interned space.
    pub fn space_lean(&self, id: usize, kb: &KbIndex) -> Option<String> {
        self.spaces.get(id).map(|s| crate::proof::render_space_lean(&s.expr, kb))
    }

    fn is_cond_forced(&mut self, sid: usize, cond_idx: usize) -> bool {
        let mut trial = self.selectors.clone();
        trial.push(Lit::neg(self.cond_var(sid, cond_idx)));
        matches!(self.sat.solve(&trial), SolveResult::Unsat(_))
    }

    pub(crate) fn wire_relational_sat_clauses(&mut self, kb: &KbIndex) -> bool {
        let mut changed = false;

        // An inconsistent edge refutes the conjunction of its own assumptions and guards.
        // Looking for conflicts in a union of the edges on this pair would be unsound.
        let mut conflicts = Vec::new();
        for (&(s, t), edges) in &self.rels.embeds {
            if let Some(e) = edges.iter()
                .filter(|e| e.quals.conflict().is_some() && e.deriv.cost().0 == 0)
                .min_by_key(|e| e.deriv.cost())
            {
                conflicts.push((s, t, e.quals, e.deriv.clone()));
            }
        }
        conflicts.sort_by_key(|&(s, t, _, _)| (s, t));
        for (s, t, quals, deriv) in conflicts {
            if self.wired_rel_transfers.insert((s, t, "image-conflict".into())) {
                let clause = self.space_guard_lits(&deriv.guards(), kb)
                    .into_iter().map(|lit| lit.not()).collect();
                self.add_labelled(clause, ClauseLabel::ImageConflict { quals, deriv });
                changed = true;
            }
        }

        // 1. Embeddings & Surjections
        for tr in &kb.kb.relational_transfers {
            if tr.relation == "embeds" {
                // A single map must carry every qualifier the transfer requires.
                let embeds: Vec<_> = self.rels.embeds_with(tr.embed_quals).into_iter().cloned().collect();
                for e in &embeds {
                    if self.rels.homeos.contains_key(&(e.source, e.target)) {
                        continue;
                    }
                    if !self
                        .wired_rel_transfers
                        .insert((e.source, e.target, tr.id.clone()))
                    {
                        continue;
                    }
                    let (premise, conclusion) = tr.endpoints(e.source, e.target);
                    if let (Some(&pi), Some(&ci)) = (
                        kb.prop_idx.get(&tr.premise_prop),
                        kb.prop_idx.get(&tr.conclusion_prop),
                    ) {
                        let mut clause = vec![
                            Lit::neg(self.prop_var(premise, pi)),
                            Lit::pos(self.prop_var(conclusion, ci)),
                        ];
                        let guards = tr
                            .guards
                            .iter()
                            .map(|(role, prop, positive)| {
                                let sid = if role == "source" { e.source } else { e.target };
                                (sid, prop.as_str(), *positive)
                            });
                        let derived = self.space_guard_lits(&e.deriv.guards(), kb);
                        clause.extend(derived.iter().map(|l| l.not()));
                        let mut ok = true;
                        for (gs, gp, gpos) in guards {
                            if let Some(&gpi) = kb.prop_idx.get(gp) {
                                clause.push(Lit::from_signed(self.prop_var(gs, gpi), !gpos));
                            } else {
                                ok = false;
                                break;
                            }
                        }
                        if ok {
                            let source_expr = self.spaces[e.source].expr.clone();
                            let target_expr = self.spaces[e.target].expr.clone();
                            self.add_labelled(
                                clause,
                                ClauseLabel::RelationalTransfer {
                                    source: e.source,
                                    target: e.target,
                                    source_expr,
                                    target_expr,
                                    relation: "embeds".to_string(),
                                    edge_embed_quals: e.quals_for(tr.embed_quals),
                                    edge_map_quals: MapQuals::CONTINUOUS,
                                    req_embed_quals: tr.embed_quals,
                                    premise_on_source: tr.embedding_forward,
                                    transfer_id: tr.id.clone(),
                                    premise_prop: tr.premise_prop.clone(),
                                    conclusion_prop: tr.conclusion_prop.clone(),
                                    deriv: e.deriv.clone(),
                                    guards: tr.guards.clone(),
                                    lean_term: tr.lean_term.clone(),
                                    lean_module: tr.lean_module.clone(),
                                },
                            );
                            changed = true;
                        }
                    }
                }
            } else if tr.relation == "surjects" {
                let surjs: Vec<_> = self.rels.surjects_with(tr.map_quals).into_iter().cloned().collect();
                for e in &surjs {
                    if self.rels.homeos.contains_key(&(e.source, e.target)) {
                        continue;
                    }
                    if !self
                        .wired_rel_transfers
                        .insert((e.source, e.target, tr.id.clone()))
                    {
                        continue;
                    }
                    // For surjection `source ↠ target`: premise holds on SOURCE => conclusion holds on TARGET!
                    if let (Some(&pi), Some(&ci)) = (
                        kb.prop_idx.get(&tr.premise_prop),
                        kb.prop_idx.get(&tr.conclusion_prop),
                    ) {
                        let mut clause = vec![
                            Lit::neg(self.prop_var(e.source, pi)),
                            Lit::pos(self.prop_var(e.target, ci)),
                        ];
                        let guards = tr
                            .guards
                            .iter()
                            .map(|(role, prop, positive)| {
                                let sid = if role == "source" { e.source } else { e.target };
                                (sid, prop.as_str(), *positive)
                            });
                        let derived = self.space_guard_lits(&e.deriv.guards(), kb);
                        clause.extend(derived.iter().map(|l| l.not()));
                        let mut ok = true;
                        for (gs, gp, gpos) in guards {
                            if let Some(&gpi) = kb.prop_idx.get(gp) {
                                clause.push(Lit::from_signed(self.prop_var(gs, gpi), !gpos));
                            } else {
                                ok = false;
                                break;
                            }
                        }
                        if ok {
                            let source_expr = self.spaces[e.source].expr.clone();
                            let target_expr = self.spaces[e.target].expr.clone();
                            self.add_labelled(
                                clause,
                                ClauseLabel::RelationalTransfer {
                                    source: e.source,
                                    target: e.target,
                                    source_expr,
                                    target_expr,
                                    relation: "surjects".to_string(),
                                    edge_embed_quals: EmbedQuals::BARE,
                                    edge_map_quals: e.quals_for(tr.map_quals),
                                    req_embed_quals: EmbedQuals::BARE,
                                    premise_on_source: true,
                                    transfer_id: tr.id.clone(),
                                    premise_prop: tr.premise_prop.clone(),
                                    conclusion_prop: tr.conclusion_prop.clone(),
                                    deriv: e.deriv.clone(),
                                    guards: tr.guards.clone(),
                                    lean_term: tr.lean_term.clone(),
                                    lean_module: tr.lean_module.clone(),
                                },
                            );
                            changed = true;
                        }
                    }
                }
            }
        }

        // 2. Homeomorphism invariance (`P(A) <-> P(B)` for all properties with `lean_invariant`).
        let mut homeos: Vec<(usize, usize)> = self.rels.homeos.keys().copied().collect();
        homeos.sort_unstable();
        for (a, b) in homeos {
            if a >= b || !self.wired_homeo.insert((a, b)) {
                continue;
            }
            let left_expr = self.spaces[a].expr.clone();
            let right_expr = self.spaces[b].expr.clone();
            let deriv = self.rels.homeos.get(&(a, b)).cloned().flatten();
            let inverse = self.rels.homeos.get(&(b, a)).cloned().flatten();
            // The homeomorphism may itself depend on properties of the spaces.
            let guards: Vec<Lit> = deriv
                .iter()
                .flat_map(|d| self.space_guard_lits(&d.guards(), kb))
                .map(|l| l.not())
                .collect();
            for (pi, prop) in kb.kb.properties.iter().enumerate() {
                if let Some(ref inv) = prop.lean_invariant {
                    let mut forward = vec![Lit::neg(self.prop_var(a, pi)), Lit::pos(self.prop_var(b, pi))];
                    forward.extend(&guards);
                    let mut backward = vec![Lit::neg(self.prop_var(b, pi)), Lit::pos(self.prop_var(a, pi))];
                    backward.extend(&guards);
                    self.add_labelled(
                        forward,
                        ClauseLabel::HomeoInvariance {
                            left: a,
                            right: b,
                            left_expr: left_expr.clone(),
                            right_expr: right_expr.clone(),
                            prop_id: prop.id.clone(),
                            lean_invariant: inv.clone(),
                            deriv: deriv.clone(),
                        },
                    );
                    self.add_labelled(
                        backward,
                        ClauseLabel::HomeoInvariance {
                            left: b,
                            right: a,
                            left_expr: right_expr.clone(),
                            right_expr: left_expr.clone(),
                            prop_id: prop.id.clone(),
                            lean_invariant: inv.clone(),
                            deriv: inverse.clone(),
                        },
                    );
                    changed = true;
                }
            }
        }

        changed
    }

    /// Return the known-true and known-false property bitmasks for `sid` from the current SAT state.
    /// Uses fast unit propagation first, avoiding 300+ SAT calls during candidate filtering!
    pub fn forced_bitmasks(&mut self, sid: usize, kb: &KbIndex) -> Option<(Vec<u64>, Vec<u64>)> {
        let mut pos = vec![0u64; kb.prop_words];
        let mut neg = vec![0u64; kb.prop_words];
        let base = self.spaces[sid].sat_base;
        let up = self.sat.unit_propagate_under(&self.selectors).ok()?;
        for (v, val) in up {
            if v >= base && v < base + self.num_props {
                let pi = v - base;
                if val {
                    pos[pi / 64] |= 1u64 << (pi % 64);
                } else {
                    neg[pi / 64] |= 1u64 << (pi % 64);
                }
            }
        }
        Some((pos, neg))
    }
}
