//! Compiled Knowledge Base (KB) data structures.
//!
//! Produced by `topology_by_example.query_kb` from `content/`, `cardinals.yaml`,
//! `consistency.yaml`, structured relational lemmas, and the open-problems snapshot.
//! Both Python (PyO3) and WebAssembly load this exact same representation.

use crate::ast::{EmbedQuals, MapQuals};
use serde::{Deserialize, Serialize};
use std::collections::{HashMap, HashSet};

/// Schema version for compiled KB snapshots.
pub const KB_VERSION: u32 = 2;

#[derive(Debug, Clone, Default, Serialize, Deserialize)]
pub struct PropForms {
    pub predicate: String,
    pub negation: String,
    pub plural: String,
    pub plural_negation: String,
    pub adjective: Option<String>,
    pub noun: Option<String>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct PropertyDef {
    pub id: String,
    pub name: String,
    #[serde(default)]
    pub aliases: Vec<String>,
    pub role: String,
    pub lean: Option<String>,
    #[serde(default)]
    pub is_class: bool,
    pub lean_invariant: Option<String>,
    #[serde(default)]
    pub lean_modules: Vec<String>,
    #[serde(default)]
    pub forms: PropForms,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct ConditionDef {
    pub id: String,
    pub lean: String,
    #[serde(default)]
    pub is_class: bool,
    #[serde(default)]
    pub forms: PropForms,
    /// Property literals `(prop_id, positive)` that imply this condition for every space.
    #[serde(default)]
    pub implied_by: Vec<(String, bool)>,
    pub implied_by_proof: Option<String>,
    #[serde(default)]
    pub lean_modules: Vec<String>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct AxiomDef {
    pub id: String,
    pub name: String,
    pub abbreviation: String,
    pub negation: Option<String>,
    pub lean: Option<String>,
    #[serde(default)]
    pub lean_modules: Vec<String>,
    #[serde(default)]
    pub consistent_pos: bool,
    #[serde(default)]
    pub consistent_neg: bool,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct AxiomImplication {
    pub theorem_id: String,
    pub hypothesis: String,
    pub conclusion: String,
    pub lean: Option<String>,
    #[serde(default)]
    pub lean_modules: Vec<String>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct ConsistencyRegime {
    pub axioms: Vec<String>,
    #[serde(default)]
    pub large_cardinal: bool,
    #[serde(default)]
    pub note: String,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct OperatorDef {
    pub id: String,
    pub name: String,
    pub arity: usize,
    pub lean: Option<String>,
    #[serde(default)]
    pub lean_modules: Vec<String>,
    pub notation: Option<String>,
    pub phrase: Option<String>,
    #[serde(default)]
    pub stub: bool,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct FamilyConditionDef {
    pub id: String,
    pub statement: String,
    pub lean: String,
    #[serde(default)]
    pub implies: Vec<String>,
    pub property: Option<String>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct FamilyValueDef {
    pub id: String,
    pub property: Option<String>,
    pub condition: Option<String>,
    pub value: bool,
    #[serde(default)]
    pub when: Vec<String>,
    pub lean: Option<String>,
    pub lean_proof: Option<String>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct FamilyDef {
    pub id: String,
    pub name: String,
    #[serde(default)]
    pub aliases: Vec<String>,
    pub parameters: String,
    #[serde(default)]
    pub conditions: Vec<FamilyConditionDef>,
    #[serde(default)]
    pub values: Vec<FamilyValueDef>,
    pub lean_binders: Option<String>,
    pub lean_space: Option<String>,
    pub lean_module: Option<String>,
    pub subject: String,
    /// Optional symbolic parametric kind: `"discrete"`, `"indiscrete"`, `"cofinite"`,
    /// `"cocountable"`, `"fort"`, `"ordinal"`, etc.
    pub parametric_kind: Option<String>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct SpaceFact {
    pub property: String,
    pub value: bool,
    pub lean: Option<String>,
    pub lean_proof: Option<String>,
    #[serde(default)]
    pub lean_expr: Option<String>,
    #[serde(default)]
    pub lean_modules: Vec<String>,
    /// True if directly proved/inherited on the space (not merely derived via general theorems).
    #[serde(default)]
    pub direct: bool,
    /// Optional source family value id if inherited.
    pub from_family: Option<String>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct IndependentCase {
    pub property: String,
    pub axioms: Vec<String>,
    pub value: bool,
    pub lean: Option<String>,
    pub lean_proof: Option<String>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct SpaceCondition {
    pub condition: String,
    pub lean: Option<String>,
    pub lean_proof: Option<String>,
    #[serde(default)]
    pub lean_expr: Option<String>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct SpaceCardinalFact {
    pub left: String,
    /// `"="`, `"<="`, `"<"`
    pub op: String,
    pub right: String,
    pub lean: String,
    #[serde(default)]
    pub lean_modules: Vec<String>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct SpaceConstruction {
    pub operator: String,
    pub args: Vec<String>,
}

fn default_simplicity_rank() -> u32 {
    1000
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct SpaceDef {
    pub id: String,
    pub name: String,
    #[serde(default)]
    pub aliases: Vec<String>,
    pub subject: String,
    pub family: Option<String>,
    #[serde(default)]
    pub family_hypothesis: Vec<String>,
    pub construction: Option<SpaceConstruction>,
    #[serde(default)]
    pub requires: Vec<String>,
    pub lean_type: Option<String>,
    pub lean_module: Option<String>,
    #[serde(default)]
    pub lean_modules: Vec<String>,
    #[serde(default)]
    pub needs_shrink: bool,
    #[serde(default = "default_simplicity_rank")]
    pub simplicity_rank: u32,
    #[serde(default)]
    pub conditions: Vec<SpaceCondition>,
    /// All known Lean-verified facts (direct facts carrying Lean declarations).
    #[serde(default)]
    pub facts: Vec<SpaceFact>,
    /// Compact indices of all known-true properties (direct + derived under `requires`).
    #[serde(default)]
    pub pos_props: Vec<usize>,
    /// Compact indices of all known-false properties (direct + derived under `requires`).
    #[serde(default)]
    pub neg_props: Vec<usize>,
    #[serde(default)]
    pub independent_cases: Vec<IndependentCase>,
    #[serde(default)]
    pub cardinals: Vec<SpaceCardinalFact>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct ImplicationDef {
    pub id: String,
    pub name: String,
    #[serde(default)]
    pub axioms: Vec<String>,
    /// Side conditions `(role_ignored_or_self, cond_id)`.
    #[serde(default)]
    pub conditions: Vec<String>,
    /// Hypotheses `(prop_id, positive)`.
    pub hypotheses: Vec<(String, bool)>,
    /// Conclusion `Some((prop_id, positive))`, or `None` for `False`.
    pub conclusion: Option<(String, bool)>,
    pub lean: Option<String>,
    pub lean_proof: Option<String>,
    #[serde(default)]
    pub lean_expr: Option<String>,
    #[serde(default)]
    pub lean_modules: Vec<String>,
    #[serde(default)]
    pub is_induced: bool,
}

/// One literal in a transfer clause: `(role, prop_id, positive)` where role is `"result"` or `"arg1"`, `"arg2"`, ...
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct TransferLit {
    pub role: String,
    pub property: String,
    pub positive: bool,
}

/// A single disjunctive clause of a transfer theorem.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct TransferClause {
    pub literals: Vec<TransferLit>,
    /// Conditions `(role, cond_id)` required for this clause.
    #[serde(default)]
    pub conditions: Vec<(String, String)>,
    pub lean: Option<String>,
}

/// An exchangeable binary law before adding the consequences for reversed
/// operands. The homeomorphism is supplied by the operator.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct TransferExchange {
    pub lean: String,
    pub conditions: Vec<(String, String)>,
    pub clauses: Vec<TransferClause>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct TransferDef {
    pub id: String,
    pub name: String,
    pub operator: String,
    #[serde(default)]
    pub axioms: Vec<String>,
    #[serde(default)]
    pub rule: Option<String>,
    #[serde(default)]
    pub rule_property: Option<String>,
    #[serde(default)]
    pub conditions: Vec<(String, String)>,
    pub clauses: Vec<TransferClause>,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub exchange: Option<TransferExchange>,
    pub lean: Option<String>,
    pub lean_proof: Option<String>,
    #[serde(default)]
    pub lean_expr: Option<String>,
    #[serde(default)]
    pub forward_lean_expr: Option<String>,
    #[serde(default)]
    pub lean_modules: Vec<String>,
    /// True only for temporary hypothetical transfer laws supplied via research APIs.
    #[serde(default)]
    pub hypothetical: bool,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct CharacterisationDef {
    pub id: String,
    pub name: String,
    pub hypotheses: Vec<(String, bool)>,
    #[serde(default)]
    pub conditions: Vec<String>,
    pub spaces: Vec<String>,
    pub lean: Option<String>,
}

/// Bridge between a binary property and a cardinal comparison.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct CardinalBridgeDef {
    pub property: String,
    pub left: String,
    /// `"="`, `"<="`, `"<"`
    pub op: String,
    pub right: String,
    pub lean: String,
    /// Modules to import for `lean`.
    #[serde(default)]
    pub lean_modules: Vec<String>,
    pub domain: Option<String>,
}

/// General ZFC cardinal inequality rule for any space.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct CardinalRuleDef {
    pub left: String,
    pub right: String,
    pub lean: String,
    /// Modules to import for `lean`.
    #[serde(default)]
    pub lean_modules: Vec<String>,
    #[serde(default)]
    /// Signed property ids. A leading tilde requires a proof of the negation.
    pub guards: Vec<String>,
    /// Additional weak inequalities `(a, b)` meaning `a <= b` required to fire this rule.
    #[serde(default)]
    pub needs: Vec<(String, String)>,
}

/// Declarative cardinal expression template used in `ConstructionCardinalLaw`.
#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(tag = "kind", rename_all = "snake_case")]
pub enum CardTermSpec {
    ResultFunc { func: String },
    ArgFunc { arg: usize, func: String },
    /// Another registered construction on the same ordered tuple of spaces.
    /// Only use an existing term, to keep the set of expressions finite.
    ParallelFunc { operator: String, func: String },
    Exp,
    Const { id: String },
    Max {
        left: Box<CardTermSpec>,
        right: Box<CardTermSpec>,
    },
    /// Bounds for products can use the cardinal function of one factor
    /// raised to a cardinal function of the other.
    Pow {
        base: Box<CardTermSpec>,
        exp: Box<CardTermSpec>,
    },
}

/// Declarative cardinal bound/identity for a topological construction (`sum`, `product`, `power`, ...).
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct ConstructionCardinalLaw {
    pub id: String,
    pub operator: String,
    pub left: CardTermSpec,
    /// `"="`, `"<="`, `">="`
    pub op: String,
    pub right: CardTermSpec,
    /// Optional property guards on arguments: `(role: "arg0"|"arg1", prop_id, positive)`.
    #[serde(default)]
    pub guards: Vec<(String, String, bool)>,
    #[serde(default)]
    pub exp_gt_zero: bool,
    /// The two arguments of this binary construction must be identical.
    #[serde(default)]
    pub same_args: bool,
    pub desc: String,
    #[serde(default)]
    pub lean_lines: Vec<String>,
    #[serde(default)]
    pub lean_module: String,
}

/// Declarative cardinal monotonicity law along an embedding or continuous surjection.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct RelationalCardinalLaw {
    pub id: String,
    /// `"embeds"` or `"surjects"`
    pub relation: String,
    pub func: String,
    /// `"source_le_target"`, `"target_le_source"`, or `"eq"`
    pub direction: String,
    #[serde(default)]
    pub embed_quals: EmbedQuals,
    #[serde(default)]
    pub map_quals: MapQuals,
    /// Optional property guards: `(role: "source"|"target", prop_id, positive)`.
    #[serde(default)]
    pub guards: Vec<(String, String, bool)>,
    pub desc: String,
    pub lean: String,
    #[serde(default)]
    pub lean_module: String,
}

/// A hypothesis on one argument of a structural embedding. Its index is zero-based.
#[derive(Debug, Clone, Copy, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum OperatorEmbedGuard {
    Nonempty(usize),
    Compact(usize),
    Noncompact(usize),
}

/// Structural embedding or surjection between a registered operator's argument and result.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct OperatorRelationDef {
    pub id: String,
    pub operator: String,
    /// `"embeds"` (arg ↪ op(arg)) or `"surjects"` (op(arg) ↠ arg)
    pub relation: String,
    pub arg_index: usize,
    #[serde(default)]
    pub embed_quals: EmbedQuals,
    #[serde(default)]
    pub map_quals: MapQuals,
    #[serde(default)]
    pub lean_embed_expr: String,
    /// Proof of all `embed_quals` at once, taking `embed_guard` as an argument if present.
    #[serde(default)]
    pub lean_qualified_proof: Option<String>,
    #[serde(default)]
    pub embed_guard: Option<OperatorEmbedGuard>,
    #[serde(default)]
    pub lean_closed_proof: Option<String>,
    #[serde(default)]
    pub lean_open_proof: Option<String>,
    #[serde(default)]
    pub lean_clopen_proof: Option<String>,
    #[serde(default)]
    pub lean_bare_proof: Option<String>,
    #[serde(default)]
    pub lean_module: String,
    #[serde(default)]
    pub desc: String,
}

impl OperatorRelationDef {
    /// The proof term stating an embedding with exactly the qualifiers `q`.
    pub fn embed_proof(&self, q: EmbedQuals) -> Option<&str> {
        if q == self.embed_quals && self.lean_qualified_proof.is_some() {
            return self.lean_qualified_proof.as_deref();
        }
        match q {
            EmbedQuals::CLOPEN => self.lean_clopen_proof.as_deref(),
            EmbedQuals::CLOSED => self.lean_closed_proof.as_deref(),
            EmbedQuals::OPEN => self.lean_open_proof.as_deref(),
            EmbedQuals::BARE => self.lean_bare_proof.as_deref(),
            _ => None,
        }
    }

    /// The proof term stating a surjection with exactly the qualifiers `q`.
    pub fn surject_proof(&self, q: MapQuals) -> Option<&str> {
        let q = q.close();
        if q == (MapQuals { open: true, ..MapQuals::CONTINUOUS }).close() {
            self.lean_open_proof.as_deref()
        } else if q == (MapQuals { closed: true, ..MapQuals::CONTINUOUS }).close() {
            self.lean_closed_proof.as_deref()
        } else if q == MapQuals::CONTINUOUS {
            self.lean_bare_proof.as_deref()
        } else {
            None
        }
    }
}

/// Pattern describing the universal space in a `UniversalRelationLaw`.
#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(tag = "kind", rename_all = "snake_case")]
pub enum UniversalSpacePattern {
    Named { id: String },
    Power { base: String },
    CountablePower { base: String },
    DiscreteParam,
}

/// Declarative universality theorem (`embeds(Y, U)` or `surjects(U, Y)`).
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct UniversalRelationLaw {
    pub id: String,
    /// `"embeds"` (`Y ↪ U`) or `"surjects"` (`U ↠ Y`)
    pub relation: String,
    #[serde(default)]
    pub embed_quals: EmbedQuals,
    #[serde(default)]
    pub map_quals: MapQuals,
    pub universal_space: UniversalSpacePattern,
    #[serde(default)]
    pub required_props: Vec<String>,
    #[serde(default)]
    pub required_conds: Vec<String>,
    #[serde(default)]
    pub card_func: Option<String>,
    #[serde(default)]
    pub card_bound: Option<String>,
    pub lean_term: String,
    #[serde(default)]
    pub lean_module: String,
    #[serde(default)]
    pub theorem_id: Option<String>,
    pub desc: String,
}

/// Relational property transfer rule (hereditary, closed-hereditary, continuous-image, etc.).
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct RelationalPropTransfer {
    pub id: String,
    /// `"embeds"` or `"surjects"`. Surjections always transfer from source to target.
    pub relation: String,
    /// For an embedding, pass a property from the subspace to the ambient space.
    /// Older KBs contain only restrictions, which run from target to source.
    #[serde(default)]
    pub embedding_forward: bool,
    #[serde(default)]
    pub embed_quals: EmbedQuals,
    #[serde(default)]
    pub map_quals: MapQuals,
    pub premise_prop: String,
    pub conclusion_prop: String,
    /// Optional extra property guards on source or target: `("source"|"target", prop_id, positive)`.
    #[serde(default)]
    pub guards: Vec<(String, String, bool)>,
    pub lean_term: String,
    pub lean_module: String,
}

impl RelationalPropTransfer {
    /// Return premise and conclusion endpoints. The map and guard roles never change direction.
    pub fn endpoints<T>(&self, source: T, target: T) -> (T, T) {
        if self.relation == "embeds" && !self.embedding_forward {
            (target, source)
        } else {
            (source, target)
        }
    }
}

/// Concrete verified relation between two named spaces (or universal conditional map).
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct ConcreteRelation {
    pub id: String,
    /// `"embeds"`, `"surjects"`, `"homeo"`
    pub relation: String,
    pub source: String,
    pub target: String,
    #[serde(default)]
    pub embed_quals: EmbedQuals,
    #[serde(default)]
    pub map_quals: MapQuals,
    #[serde(default)]
    pub axioms: Vec<String>,
    pub lean_proof: String,
    pub lean_module: String,
    pub note: String,
}

impl ConcreteRelation {
    /// An embedding is available only under the assumptions of both spaces and the map.
    pub(crate) fn embedding_endpoints(
        &self,
        kb: &KbIndex,
        axioms: &HashSet<String>,
    ) -> Option<(usize, usize)> {
        if self.relation != "embeds" || !self.axioms.iter().all(|a| axioms.contains(a)) {
            return None;
        }
        let lookup = |id: &str| {
            let &i = kb.space_idx.get(id)?;
            kb.kb.spaces[i]
                .requires
                .iter()
                .all(|a| axioms.contains(a))
                .then_some(i)
        };
        Some((lookup(&self.source)?, lookup(&self.target)?))
    }
}

/// Open problem entry for impact analysis (`If YES` / `If NO`).
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct OpenProblemDef {
    pub id: String,
    pub title: String,
    /// `"existence"`, `"projection"`, `"cell"`, `"opaque"`
    pub kind: String,
    #[serde(default)]
    pub facts: Vec<(String, bool)>,
    pub carrier: Option<String>,
    #[serde(default)]
    pub counterexample: bool,
    #[serde(default)]
    pub necessary_only: bool,
    /// `Some(true)` = proved, `Some(false)` = disproved, `None` = open.
    pub resolved: Option<bool>,
    #[serde(default)]
    pub domain: String,
    #[serde(default)]
    pub tier: String,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct ProblemLinkDef {
    /// Signed answer id (`TBE-OP-0001` or `~TBE-OP-0001`)
    pub from: String,
    pub to: String,
    pub proof: String,
}

/// A property agrees on the product and disjoint sum of two nonempty spaces.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct ProductSumComparison {
    pub id: String,
    pub property: String,
    pub lean: String,
    pub lean_modules: Vec<String>,
}

/// The complete compiled Knowledge Base.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct KnowledgeBase {
    pub version: u32,
    pub fingerprint: String,
    pub properties: Vec<PropertyDef>,
    pub conditions: Vec<ConditionDef>,
    pub axioms: Vec<AxiomDef>,
    pub axiom_implications: Vec<AxiomImplication>,
    pub consistency_regimes: Vec<ConsistencyRegime>,
    pub operators: Vec<OperatorDef>,
    pub families: Vec<FamilyDef>,
    pub spaces: Vec<SpaceDef>,
    pub implications: Vec<ImplicationDef>,
    pub transfers: Vec<TransferDef>,
    pub characterisations: Vec<CharacterisationDef>,
    pub cardinal_bridges: Vec<CardinalBridgeDef>,
    pub cardinal_rules: Vec<CardinalRuleDef>,
    #[serde(default)]
    pub construction_cardinal_laws: Vec<ConstructionCardinalLaw>,
    #[serde(default)]
    pub relational_cardinal_laws: Vec<RelationalCardinalLaw>,
    #[serde(default)]
    pub operator_relations: Vec<OperatorRelationDef>,
    #[serde(default)]
    pub product_sum_comparisons: Vec<ProductSumComparison>,
    #[serde(default)]
    pub universal_relations: Vec<UniversalRelationLaw>,
    pub relational_transfers: Vec<RelationalPropTransfer>,
    pub concrete_relations: Vec<ConcreteRelation>,
    #[serde(default)]
    pub open_problems: Vec<OpenProblemDef>,
    #[serde(default)]
    pub problem_links: Vec<ProblemLinkDef>,
}

/// Pre-compiled integer-indexed implication for fast `DpllEnv::intern_space` and bitset propagation.
#[derive(Debug, Clone)]
pub struct CompiledImplication {
    pub imp_idx: usize,
    /// Clause literals as `(offset, positive)` (`offset < num_props` for prop, `num_props + ci` for cond).
    pub clause: Vec<(usize, bool)>,
    /// Property hypotheses `(prop_idx, positive)` when `has_conditions == false`.
    pub hyps: Vec<(usize, bool)>,
    pub concl: Option<(usize, bool)>,
    pub has_conditions: bool,
    pub axioms: Vec<String>,
    /// Bitmask into `KbIndex::imp_axiom_names` when `imp_axiom_names.len() <= 64` (0 when empty or >64).
    pub axiom_mask: u64,
}

/// Pre-compiled integer-indexed transfer clause for fast bitset forward evaluation & backward search.
/// Role ids: `0` = `"result"`, `1` = `"arg1"`, `2` = `"arg2"`, ...
#[derive(Debug, Clone)]
pub struct CompiledTransferClause {
    pub transfer_idx: usize,
    pub transfer_id: String,
    pub operator: String,
    /// Disjunctive literals `(role_id, prop_idx, positive)`.
    pub literals: Vec<(u8, usize, bool)>,
    /// Required side conditions `(role_id, cond_idx)`.
    pub conditions: Vec<(u8, usize)>,
    pub axioms: Vec<String>,
    pub hypothetical: bool,
}

#[derive(Default, Clone, Copy)]
struct FxHasher(u64);

impl std::hash::Hasher for FxHasher {
    #[inline]
    fn finish(&self) -> u64 {
        self.0
    }
    #[inline]
    fn write(&mut self, bytes: &[u8]) {
        let mut h = self.0;
        let mut chunks = bytes.chunks_exact(8);
        for c in chunks.by_ref() {
            let v = u64::from_ne_bytes([c[0], c[1], c[2], c[3], c[4], c[5], c[6], c[7]]);
            h = (h.rotate_left(5) ^ v).wrapping_mul(0x517cc1b727220a95);
        }
        for &b in chunks.remainder() {
            h = (h.rotate_left(5) ^ (b as u64)).wrapping_mul(0x517cc1b727220a95);
        }
        self.0 = h;
    }
    #[inline]
    fn write_u64(&mut self, i: u64) {
        self.0 = (self.0.rotate_left(5) ^ i).wrapping_mul(0x517cc1b727220a95);
    }
}

#[derive(Default, Clone, Copy)]
struct FxBuildHasher;

impl std::hash::BuildHasher for FxBuildHasher {
    type Hasher = FxHasher;
    #[inline]
    fn build_hasher(&self) -> Self::Hasher {
        FxHasher(0)
    }
}

#[inline]
fn hash_u64_slice(words: &[u64]) -> u64 {
    let mut h = 0u64;
    for &w in words {
        h = (h.rotate_left(5) ^ w).wrapping_mul(0x517cc1b727220a95);
    }
    h
}

type ClosureShard = HashMap<Box<[u64]>, (bool, u64, Box<[u64]>), FxBuildHasher>;

/// What `research::propagate_single_space_bits` returned for the inputs it has seen on one
/// index: per key (axiom mask/slot, the bits it was given) whether the propagation succeeded and
/// the bits it left. Sharded across 32 buckets to avoid lock contention during parallel axiom
/// sweeps. A copy of an index starts with an empty memo.
pub struct ClosureMemo {
    axiom_sets: std::sync::Mutex<Vec<Vec<String>>>,
    shards: [std::sync::Mutex<ClosureShard>; 32],
}

impl Default for ClosureMemo {
    fn default() -> Self {
        Self {
            axiom_sets: std::sync::Mutex::new(Vec::new()),
            shards: std::array::from_fn(|_| std::sync::Mutex::new(HashMap::with_hasher(FxBuildHasher))),
        }
    }
}

impl Clone for ClosureMemo {
    fn clone(&self) -> Self {
        Self::default()
    }
}

impl ClosureMemo {
    /// Per-shard capacity (32 * 2048 = 65536 total entries before a shard clears).
    const SHARD_CAPACITY: usize = 1 << 11;

    /// Fallback key word of an axiom set when `imp_axiom_names.len() > 64` (0 for empty).
    pub(crate) fn axiom_slot(&self, axioms: &std::collections::HashSet<String>) -> u64 {
        if axioms.is_empty() {
            return 0;
        }
        let mut sorted: Vec<String> = axioms.iter().cloned().collect();
        sorted.sort_unstable();
        let mut sets = self.axiom_sets.lock().unwrap_or_else(|e| e.into_inner());
        let at = match sets.iter().position(|s| *s == sorted) {
            Some(at) => at,
            None => {
                sets.push(sorted);
                sets.len() - 1
            }
        };
        at as u64 + 1
    }

    #[inline]
    fn shard_for(&self, key: &[u64]) -> &std::sync::Mutex<ClosureShard> {
        let h = hash_u64_slice(key);
        let idx = ((h ^ (h >> 32)) as usize) & 31;
        &self.shards[idx]
    }

    /// Write a remembered result into the bits; `None` if the key is new.
    pub(crate) fn get(&self, key: &[u64], pos: &mut [u64], neg: &mut [u64], conds: &mut u64) -> Option<bool> {
        let table = self.shard_for(key).lock().unwrap_or_else(|e| e.into_inner());
        let (ok, c, bits) = table.get(key)?;
        let (p, n) = bits.split_at(pos.len());
        pos.copy_from_slice(p);
        neg.copy_from_slice(n);
        *conds = *c;
        Some(*ok)
    }

    pub(crate) fn insert(&self, key: &[u64], ok: bool, pos: &[u64], neg: &[u64], conds: u64) {
        let mut table = self.shard_for(key).lock().unwrap_or_else(|e| e.into_inner());
        if table.len() >= Self::SHARD_CAPACITY {
            table.clear();
        }
        let bits: Box<[u64]> = pos.iter().chain(neg.iter()).copied().collect();
        table.insert(key.into(), (ok, conds, bits));
    }
}

/// Pre-compiled cardinal bridge for zero-allocation evaluation in `DpllEnv::check_consistency`.
#[derive(Clone)]
pub struct CompiledCardinalBridge {
    pub domain_pi: Option<usize>,
    pub has_unknown_domain: bool,
    pub prop_pi: Option<usize>,
    pub left: crate::cardinal::CardSym,
    pub right: crate::cardinal::CardSym,
    pub op: crate::ast::CmpOp,
}

/// Preserve negative guards all the way to the proof of the bound.
pub(crate) fn property_guard(g: &str) -> (&str, bool) {
    g.strip_prefix('~').map_or((g, true), |name| (name, false))
}

/// Pre-compiled cardinal rule for zero-allocation evaluation in `CardinalGraph::propagate_space_rules_bits`.
#[derive(Clone)]
pub struct CompiledCardinalRule {
    pub valid: bool,
    pub guard_pis: Vec<(usize, bool)>,
    pub needs: Vec<(crate::cardinal::CardSym, crate::cardinal::CardSym)>,
    pub left: crate::cardinal::CardSym,
    pub right: crate::cardinal::CardSym,
}

/// Pre-compiled relational cardinal law guards `(is_source, prop_idx)` (valid iff all guards are positive & known).
#[derive(Clone)]
pub struct CompiledRelCardLaw {
    pub valid: bool,
    pub guards: Vec<(bool, usize)>,
}

/// Pre-compiled construction cardinal law guards `(arg_role: None => result, Some(i) => arg_i; prop_idx; positive)`.
#[derive(Clone)]
pub struct CompiledConstrCardLaw {
    pub valid: bool,
    pub guards: Vec<(Option<usize>, usize, bool)>,
}

/// Lazily computed bank of up to 128 diverse ZFC SAT models used by `impact::simulate_consequences`
/// to filter out open problems that remain satisfiable under an added exclusion clause in O(1) bit ops.
pub struct ZfcImpactModels {
    pub model_pos: Vec<[u64; 2]>,
    pub model_neg: Vec<[u64; 2]>,
    pub problem_sat_mask: Vec<[u64; 2]>,
}

/// Fast indexed view over a `KnowledgeBase`.
#[derive(Clone)]
pub struct KbIndex {
    /// Memo of `research::propagate_single_space_bits` on this index.
    pub closure_memo: ClosureMemo,
    pub kb: KnowledgeBase,
    pub prop_idx: HashMap<String, usize>,
    pub prop_aliases: HashMap<String, (String, bool)>,
    pub cond_idx: HashMap<String, usize>,
    pub axiom_idx: HashMap<String, usize>,
    pub axiom_aliases: HashMap<String, String>,
    pub op_idx: HashMap<String, usize>,
    pub op_aliases: HashMap<String, String>,
    pub family_idx: HashMap<String, usize>,
    pub family_aliases: HashMap<String, String>,
    pub space_idx: HashMap<String, usize>,
    pub space_aliases: HashMap<String, String>,
    /// Precomputed bitmask of known-true and known-false properties per space (for ZFC-usable spaces).
    pub space_pos_bits: Vec<Vec<u64>>,
    pub space_neg_bits: Vec<Vec<u64>>,
    /// Precomputed bitmask of known side-conditions (`nonempty`, etc.) per space.
    pub space_cond_bits: Vec<u64>,
    pub prop_words: usize,
    /// Properties that participate in cardinal bridges, cardinal rules, or relation upgrades.
    pub trigger_props: Vec<usize>,
    /// Pre-compiled implications (zero HashMap lookups / zero String clones during space interning!).
    pub compiled_implications: Vec<CompiledImplication>,
    /// Distinct axiom strings referenced by any `compiled_implications[i].axioms` (sorted).
    /// When `len() <= 64`, bit `k` represents `imp_axiom_names[k]` in `CompiledImplication::axiom_mask`
    /// and `ClosureMemo` keys.
    pub imp_axiom_names: Vec<String>,
    /// Pre-compiled `(cond_idx, prop_idx, positive)` pairs from `conditions[ci].implied_by`.
    pub compiled_cond_implied_by: Vec<(usize, usize, bool)>,
    /// Trigger index: `imp_by_falsified_lit[pi * 2 + usize::from(val)]` lists indices into
    /// `compiled_implications` whose clause contains `(pi, !val)` (so setting `pi = val` falsifies it).
    pub imp_by_falsified_lit: Vec<Vec<usize>>,
    /// Direct binary implication edges for unconditional ZFC 2-literal clauses:
    /// setting literal `lit` immediately forces every literal in `binary_zfc_edges[lit]`.
    pub binary_zfc_edges: Vec<Vec<usize>>,
    /// Subset of `imp_by_falsified_lit` excluding clauses already handled by `binary_zfc_edges`.
    pub non_binary_imp_by_falsified_lit: Vec<Vec<usize>>,
    /// Distinct literal count for each clause in `compiled_implications` (used by false-count unit propagation).
    pub compiled_imp_distinct_len: Vec<u16>,
    /// Trigger index: `imp_by_cond[ci]` lists indices into `compiled_implications` guarded by condition `ci`.
    pub imp_by_cond: Vec<Vec<usize>>,
    /// Indices into `compiled_implications` with `clause.len() <= 1`.
    pub unit_implications: Vec<usize>,
    /// Trigger index: `cond_by_lit[pi * 2 + usize::from(val)]` lists `ci` implied when `pi = val`.
    pub cond_by_lit: Vec<Vec<usize>>,
    /// Pre-compiled transfer clauses indexed by canonical operator id.
    pub transfers_by_op: HashMap<String, Vec<CompiledTransferClause>>,
    /// Precomputed ZFC monotone reachability upper bound `(rpos, rneg)` per operator id.
    pub op_zfc_reach: HashMap<String, (Vec<u64>, Vec<u64>)>,
    /// Precomputed ZFC unconditional forced output `(pos, neg)` for unary operators on unconstrained arg.
    pub op_zfc_uncond: HashMap<String, (Vec<u64>, Vec<u64>)>,
    /// Precomputed ZFC forced output `(pos, neg)` for empty-preserving unary operators on a nonempty arg.
    pub op_zfc_uncond_ne: HashMap<String, (Vec<u64>, Vec<u64>)>,
    /// Precomputed ZFC reverse single-space implication map `(concl_pi, concl_pos) -> [hyps]` (len <= 2).
    pub zfc_rev_imps: HashMap<(usize, bool), Vec<Vec<(usize, bool)>>>,
    /// Map `(op_id, [arg_space_id, ...]) -> space_idx` for named spaces whose Lean type is
    /// definitionally identical to the operator application (e.g. `product(sorgenfrey-line, sorgenfrey-line) -> sorgenfrey-plane`).
    pub op_to_defeq_space: HashMap<(String, Vec<String>), usize>,
    /// Pre-indexed axiom-gated items for O(axiom-gated) `effective_theory_signature` during axiom sweeps.
    pub axiom_gated_spaces: Vec<usize>,
    pub axiom_gated_implications: Vec<usize>,
    pub axiom_gated_transfers: Vec<usize>,
    pub axiom_gated_ind_cases: Vec<(usize, usize)>,
    /// Pre-sorted ZFC-usable spaces (`requires.is_empty() && lean_type.is_some()`).
    pub zfc_sorted_spaces: Vec<usize>,
    /// Pre-built base ZFC implication SAT solver (cloned by `impact.rs` instead of rebuilding from 3,000+ implications).
    pub zfc_implication_sat: crate::sat::SatSolver,
    /// Indices into `compiled_implications` that require at least one axiom.
    pub compiled_axiom_implications: Vec<usize>,
    /// Pre-built guarded ZFC implication template for Space 0 in `DpllEnv::intern_space`.
    pub zfc_space0_sat: crate::sat::SatSolver,
    pub zfc_space0_selectors: Vec<crate::sat::Lit>,
    pub zfc_space0_labels: Vec<crate::env::StoredLabel>,
    pub zfc_space0_sel_map: Vec<u32>,
    /// Pre-indexed unresolved profile open problems `(open_problem_idx, necessary_only, lits)`.
    pub unresolved_profile_problems: Vec<(usize, bool, Vec<crate::sat::Lit>)>,
    /// Distinct property indices referenced by any unresolved profile open problem.
    pub open_problem_probe_vars: Vec<usize>,
    /// Pre-built base ZFC `CardinalGraph` template (cloned per `DpllEnv::new` instead of reseeding constants).
    pub zfc_cardinal_graph: crate::cardinal::CardinalGraph,
    /// Pre-resolved indices for hot properties used in relation/cardinal closure.
    pub prop_compact: Option<usize>,
    pub prop_t1: Option<usize>,
    pub prop_t2: Option<usize>,
    /// Pre-compiled cardinal bridges, cardinal rules, relational cardinal laws, and construction cardinal laws.
    pub compiled_cardinal_bridges: Vec<CompiledCardinalBridge>,
    pub compiled_cardinal_rules: Vec<CompiledCardinalRule>,
    pub compiled_rel_card_laws: Vec<CompiledRelCardLaw>,
    pub compiled_constr_card_laws: Vec<CompiledConstrCardLaw>,
    /// Pre-closed candidate extensions `(extra_lits, closed_axioms, large_cardinal)` for single axioms
    /// and consistency regimes, sorted in canonical sweep priority order.
    pub precomputed_extensions: Vec<(Vec<String>, std::collections::HashSet<String>, bool)>,
    /// Lazily populated bank of diverse ZFC models for fast `impact::simulate_consequences`.
    pub zfc_impact_models: std::sync::Arc<std::sync::OnceLock<ZfcImpactModels>>,
}

pub fn parse_transfer_role(role: &str) -> Option<u8> {
    if role == "result" {
        Some(0)
    } else if let Some(rest) = role.strip_prefix("arg") {
        rest.parse::<u8>().ok().filter(|&n| n >= 1)
    } else {
        None
    }
}

pub(crate) fn norm_key(s: &str) -> String {
    s.trim()
        .to_lowercase()
        .replace(' ', "-")
        .replace('_', "-")
}

// The Δ property of decreasing sequences differs from the Gerlits–Nagy δ property.
fn property_key(s: &str) -> String {
    if s.contains('Δ') {
        norm_key(&s.replace('Δ', "capital-delta"))
    } else {
        norm_key(s)
    }
}

impl KbIndex {
    /// These structural maps may appear only after endpoint properties have propagated.
    pub(crate) fn has_guarded_maps(&self, op: &str) -> bool {
        op == "product"
            || self.kb.operator_relations.iter().any(|r| r.operator == op && r.embed_guard.is_some())
    }

    pub fn build(mut kb: KnowledgeBase) -> Self {
        // Order implications by fewest hypotheses/conditions first so SAT prefers short direct
        // derivations (e.g. 1-step `metrizable -> t2`) over complex multi-hypothesis detours.
        kb.implications.sort_by(|a, b| {
            let ka = (a.axioms.len(), a.hypotheses.len() + a.conditions.len(), &a.id);
            let kb_key = (b.axioms.len(), b.hypotheses.len() + b.conditions.len(), &b.id);
            ka.cmp(&kb_key)
        });
        let mut prop_idx = HashMap::new();
        let mut prop_aliases: HashMap<String, (String, bool)> = HashMap::new();
        for (i, p) in kb.properties.iter().enumerate() {
            prop_idx.insert(p.id.clone(), i);
            prop_aliases.insert(property_key(&p.id), (p.id.clone(), true));
            prop_aliases.insert(property_key(&p.name), (p.id.clone(), true));
            for a in &p.aliases {
                prop_aliases.entry(property_key(a)).or_insert((p.id.clone(), true));
            }
        }
        // Standard convenient negative/math aliases.
        for (alias, target, pos) in [
            ("uncountable", "countable", false),
            ("infinite", "finite", false),
            ("nontrivial", "subsingleton", false),
            ("hausdorff", "t2", true),
            ("lindelof", "lindelof", true),
            ("tychonoff", "tychonoff", true),
            ("ccc", "countable-chain-condition", true),
            ("lots", "linearly-orderable", true),
            ("go-space", "suborderable", true),
            ("first-countable", "first-countable", true),
            ("second-countable", "second-countable", true),
            ("metrisable", "metrizable", true),
            ("empty", "empty-space-property", true),
        ] {
            if prop_idx.contains_key(target) {
                prop_aliases.insert(property_key(alias), (target.to_string(), pos));
            }
        }

        let mut cond_idx = HashMap::new();
        for (i, c) in kb.conditions.iter().enumerate() {
            cond_idx.insert(c.id.clone(), i);
        }

        let mut axiom_idx = HashMap::new();
        let mut axiom_aliases = HashMap::new();
        for (i, a) in kb.axioms.iter().enumerate() {
            axiom_idx.insert(a.id.clone(), i);
            axiom_aliases.insert(norm_key(&a.id), a.id.clone());
            axiom_aliases.insert(norm_key(&a.abbreviation), a.id.clone());
            axiom_aliases.insert(norm_key(&a.name), a.id.clone());
        }
        for (alias, target) in [
            ("ch", "ch"),
            ("pfa", "pfa"),
            ("oca", "oca"),
            ("diamond", "diamond"),
            ("ma", "martins-axiom-aleph-one"),
            ("ma-aleph-1", "martins-axiom-aleph-one"),
            ("ma(aleph_1)", "martins-axiom-aleph-one"),
        ] {
            if axiom_idx.contains_key(target) {
                axiom_aliases.insert(norm_key(alias), target.to_string());
            }
        }

        let mut op_idx = HashMap::new();
        let mut op_aliases = HashMap::new();
        for (i, o) in kb.operators.iter().enumerate() {
            op_idx.insert(o.id.clone(), i);
            op_aliases.insert(norm_key(&o.id), o.id.clone());
            op_aliases.insert(norm_key(&o.name), o.id.clone());
        }
        for (alias, target) in [
            ("cp", "pointwise-function-space"),
            ("c-p", "pointwise-function-space"),
            ("c_p", "pointwise-function-space"),
            ("ck", "compact-open-function-space"),
            ("c-k", "compact-open-function-space"),
            ("c_k", "compact-open-function-space"),
            ("vietoris", "vietoris-hyperspace"),
            ("exp", "vietoris-hyperspace"),
            ("hyperspace", "vietoris-hyperspace"),
            ("subcontinua", "subcontinua-hyperspace"),
            ("prod", "product"),
            ("coproduct", "sum"),
            ("disjoint-union", "sum"),
        ] {
            if op_idx.contains_key(target) {
                op_aliases.insert(norm_key(alias), target.to_string());
            }
        }

        let mut family_idx = HashMap::new();
        let mut family_aliases = HashMap::new();
        for (i, f) in kb.families.iter().enumerate() {
            family_idx.insert(f.id.clone(), i);
            family_aliases.insert(norm_key(&f.id), f.id.clone());
            family_aliases.insert(norm_key(&f.name), f.id.clone());
            if let Some(ref pk) = f.parametric_kind {
                family_aliases.insert(norm_key(pk), f.id.clone());
            }
            for a in &f.aliases {
                family_aliases.entry(norm_key(a)).or_insert(f.id.clone());
            }
        }
        for (alias, target) in [
            ("discrete", "discrete-spaces"),
            ("indiscrete", "indiscrete-spaces"),
            ("cofinite", "cofinite-topology"),
            ("cocountable", "cocountable-topology"),
            ("ordinal", "countable-ordinal-spaces"),
            ("ordinals", "countable-ordinal-spaces"),
            ("fort", "fort-spaces"),
            ("fortissimo", "fortissimo-spaces"),
            ("particular-point", "particular-point-topologies"),
            ("excluded-point", "excluded-point-topologies"),
        ] {
            if family_idx.contains_key(target) {
                family_aliases.insert(norm_key(alias), target.to_string());
            }
        }

        let mut space_idx = HashMap::new();
        let mut space_aliases = HashMap::new();
        for (i, s) in kb.spaces.iter().enumerate() {
            space_idx.insert(s.id.clone(), i);
            space_aliases.insert(norm_key(&s.id), s.id.clone());
            space_aliases.insert(norm_key(&s.name), s.id.clone());
            for a in &s.aliases {
                space_aliases.entry(norm_key(a)).or_insert(s.id.clone());
            }
        }
        for (alias, target) in [
            ("r", "real-line"),
            ("ℝ", "real-line"),
            ("reals", "real-line"),
            ("r2", "plane"),
            ("i", "unit-interval"),
            ("q", "rationals"),
            ("ℚ", "rationals"),
            ("rationals", "rationals"),
            ("rational-numbers", "rationals"),
            ("n", "discrete-naturals"),
            ("ℕ", "discrete-naturals"),
            ("nat", "discrete-naturals"),
            ("s1", "circle"),
            ("s2", "sphere"),
            ("s3", "three-sphere"),
            ("rp2", "real-projective-plane"),
            ("sierpinski", "sierpinski-space"),
            ("cantor", "cantor-set"),
            ("beta-n", "stone-cech-naturals"),
            ("beta-nat", "stone-cech-naturals"),
            ("betan", "stone-cech-naturals"),
            ("beta-n-minus-n", "stone-cech-remainder"),
            ("beta-nat-remainder", "stone-cech-remainder"),
            ("omega-star", "stone-cech-remainder"),
            ("n-star", "stone-cech-remainder"),
            ("discrete-two", "finite-discrete"),
            ("two-point-discrete", "finite-discrete"),
            ("omega-1", "omega-one"),
            ("omega1", "omega-one"),
            ("w1", "omega-one"),
            ("omega-1-plus-1", "omega-one-plus-one"),
            ("alexandroff-line", "long-line"),
            ("long-line", "long-line"),
            ("sorgenfrey", "sorgenfrey-line"),
            ("empty-space", "empty-space"),
            ("point", "one-point-space"),
            ("singleton", "one-point-space"),
        ] {
            if space_idx.contains_key(target) {
                space_aliases.insert(norm_key(alias), target.to_string());
            }
        }

        let prop_words = kb.properties.len().div_ceil(64).max(1);
        let mut space_pos_bits = Vec::with_capacity(kb.spaces.len());
        let mut space_neg_bits = Vec::with_capacity(kb.spaces.len());
        for s in &kb.spaces {
            let mut pos = vec![0u64; prop_words];
            let mut neg = vec![0u64; prop_words];
            for &pi in &s.pos_props {
                if pi < kb.properties.len() {
                    pos[pi / 64] |= 1u64 << (pi % 64);
                }
            }
            for &pi in &s.neg_props {
                if pi < kb.properties.len() {
                    neg[pi / 64] |= 1u64 << (pi % 64);
                }
            }
            for fact in &s.facts {
                if let Some(&pi) = prop_idx.get(&fact.property) {
                    if fact.value {
                        pos[pi / 64] |= 1u64 << (pi % 64);
                    } else {
                        neg[pi / 64] |= 1u64 << (pi % 64);
                    }
                }
            }
            space_pos_bits.push(pos);
            space_neg_bits.push(neg);
        }

        let mut trigger_set = std::collections::BTreeSet::new();
        for p in ["compact", "t1", "t2", "empty-space-property", "metrizable"] {
            if let Some(&pi) = prop_idx.get(p) {
                trigger_set.insert(pi);
            }
        }
        for b in &kb.cardinal_bridges {
            if let Some(&pi) = prop_idx.get(&b.property) {
                trigger_set.insert(pi);
            }
            if let Some(ref d) = b.domain {
                if let Some(&pi) = prop_idx.get(d) {
                    trigger_set.insert(pi);
                }
            }
        }
        for r in &kb.cardinal_rules {
            for g in &r.guards {
                if let Some(&pi) = prop_idx.get(property_guard(g).0) {
                    trigger_set.insert(pi);
                }
            }
        }
        let trigger_props: Vec<usize> = trigger_set.into_iter().collect();

        let num_props = kb.properties.len();
        let mut compiled_implications = Vec::with_capacity(kb.implications.len());
        for (imp_idx, imp) in kb.implications.iter().enumerate() {
            let mut clause = Vec::with_capacity(imp.hypotheses.len() + imp.conditions.len() + 1);
            let mut hyps = Vec::with_capacity(imp.hypotheses.len());
            let mut ok = true;
            for (p, pos) in &imp.hypotheses {
                if let Some(&pi) = prop_idx.get(p) {
                    clause.push((pi, !*pos));
                    hyps.push((pi, *pos));
                } else {
                    ok = false;
                    break;
                }
            }
            if !ok {
                continue;
            }
            for cid in &imp.conditions {
                if let Some(&ci) = cond_idx.get(cid) {
                    clause.push((num_props + ci, false));
                } else {
                    ok = false;
                    break;
                }
            }
            if !ok {
                continue;
            }
            let concl = if let Some((cp, cpos)) = &imp.conclusion {
                if let Some(&pi) = prop_idx.get(cp) {
                    clause.push((pi, *cpos));
                    Some((pi, *cpos))
                } else {
                    ok = false;
                    None
                }
            } else {
                None
            };
            if ok {
                compiled_implications.push(CompiledImplication {
                    imp_idx,
                    clause,
                    hyps,
                    concl,
                    has_conditions: !imp.conditions.is_empty(),
                    axioms: imp.axioms.clone(),
                    axiom_mask: 0,
                });
            }
        }
        let mut imp_axiom_names: Vec<String> = compiled_implications
            .iter()
            .flat_map(|cimp| cimp.axioms.iter().cloned())
            .collect();
        imp_axiom_names.sort_unstable();
        imp_axiom_names.dedup();
        if imp_axiom_names.len() <= 64 {
            for cimp in &mut compiled_implications {
                let mut m = 0u64;
                for a in &cimp.axioms {
                    if let Ok(bit) = imp_axiom_names.binary_search(a) {
                        m |= 1u64 << bit;
                    }
                }
                cimp.axiom_mask = m;
            }
        }
        let mut compiled_cond_implied_by = Vec::new();
        let mut cond_by_lit = vec![Vec::new(); num_props * 2];
        for (ci, cond) in kb.conditions.iter().enumerate() {
            // Put `empty-space-property` first so `~empty-space-property -> nonempty` is always preferred
            // over longer property-implication detours during SAT unit propagation.
            let mut entries: Vec<&(String, bool)> = cond.implied_by.iter().collect();
            entries.sort_by_key(|(p, _)| if p == "empty-space-property" { 0u8 } else { 1u8 });
            for (p, pos) in entries {
                if let Some(&pi) = prop_idx.get(p) {
                    compiled_cond_implied_by.push((ci, pi, *pos));
                    cond_by_lit[pi * 2 + usize::from(*pos)].push(ci);
                }
            }
        }

        // Build literal/condition trigger index for O(touched) bitset unit propagation.
        let mut imp_by_falsified_lit = vec![Vec::new(); num_props * 2];
        let mut binary_zfc_edges = vec![Vec::new(); num_props * 2];
        let mut non_binary_imp_by_falsified_lit = vec![Vec::new(); num_props * 2];
        let mut compiled_imp_distinct_len = vec![0u16; compiled_implications.len()];
        let mut imp_by_cond = vec![Vec::new(); kb.conditions.len()];
        let mut unit_implications = Vec::new();
        for (cidx, cimp) in compiled_implications.iter().enumerate() {
            if cimp.clause.len() <= 1 {
                unit_implications.push(cidx);
            }
            let mut distinct = 0u16;
            for (i, &lit) in cimp.clause.iter().enumerate() {
                if !cimp.clause[..i].contains(&lit) {
                    distinct = distinct.saturating_add(1);
                }
            }
            compiled_imp_distinct_len[cidx] = distinct;
            let is_binary_zfc = cimp.axioms.is_empty()
                && !cimp.has_conditions
                && cimp.clause.len() == 2
                && cimp.clause[0].0 < num_props
                && cimp.clause[1].0 < num_props;
            if is_binary_zfc {
                let (p0, v0) = cimp.clause[0];
                let (p1, v1) = cimp.clause[1];
                let f0 = p0 * 2 + usize::from(!v0);
                let t1 = p1 * 2 + usize::from(v1);
                let f1 = p1 * 2 + usize::from(!v1);
                let t0 = p0 * 2 + usize::from(v0);
                binary_zfc_edges[f0].push(t1);
                binary_zfc_edges[f1].push(t0);
            }
            for &(off, lpos) in &cimp.clause {
                if off < num_props {
                    // Clause literal `(off, lpos)` is falsified when `off` takes value `!lpos`.
                    let flit = off * 2 + usize::from(!lpos);
                    imp_by_falsified_lit[flit].push(cidx);
                    if !is_binary_zfc {
                        non_binary_imp_by_falsified_lit[flit].push(cidx);
                    }
                } else {
                    let ci = off - num_props;
                    if ci < imp_by_cond.len() {
                        imp_by_cond[ci].push(cidx);
                    }
                }
            }
        }
        for edges in &mut binary_zfc_edges {
            if edges.len() > 1 {
                edges.sort_unstable();
                edges.dedup();
            }
        }
        for list in &mut non_binary_imp_by_falsified_lit {
            if list.len() > 1 {
                list.sort_unstable();
                list.dedup();
            }
        }
        for list in &mut imp_by_cond {
            if list.len() > 1 {
                list.sort_unstable();
                list.dedup();
            }
        }

        // Precompute side-condition bitmask per space (direct conditions + property-implied conditions).
        let mut space_cond_bits = vec![0u64; kb.spaces.len()];
        for (si, sp) in kb.spaces.iter().enumerate() {
            let mut mask = 0u64;
            for sc in &sp.conditions {
                if let Some(&ci) = cond_idx.get(&sc.condition) {
                    if ci < 64 {
                        mask |= 1u64 << ci;
                    }
                }
            }
            for &(ci, pi, pos) in &compiled_cond_implied_by {
                if ci < 64 {
                    let bit = 1u64 << (pi % 64);
                    let holds = if pos {
                        (space_pos_bits[si][pi / 64] & bit) != 0
                    } else {
                        (space_neg_bits[si][pi / 64] & bit) != 0
                    };
                    if holds {
                        mask |= 1u64 << ci;
                    }
                }
            }
            space_cond_bits[si] = mask;
        }

        // Pre-compile all transfer clauses indexed by operator id.
        let mut transfers_by_op: HashMap<String, Vec<CompiledTransferClause>> = HashMap::new();
        for (ti, tr) in kb.transfers.iter().enumerate() {
            let entry = transfers_by_op.entry(tr.operator.clone()).or_default();
            for cl in &tr.clauses {
                let mut lits = Vec::with_capacity(cl.literals.len());
                let mut ok = true;
                for l in &cl.literals {
                    let Some(role_id) = parse_transfer_role(&l.role) else {
                        ok = false;
                        break;
                    };
                    let Some(&pi) = prop_idx.get(&l.property) else {
                        ok = false;
                        break;
                    };
                    lits.push((role_id, pi, l.positive));
                }
                if !ok || lits.is_empty() {
                    continue;
                }
                let mut conds = Vec::with_capacity(tr.conditions.len() + cl.conditions.len());
                for (role, cname) in tr.conditions.iter().chain(cl.conditions.iter()) {
                    let Some(role_id) = parse_transfer_role(role) else {
                        ok = false;
                        break;
                    };
                    let Some(&ci) = cond_idx.get(cname) else {
                        ok = false;
                        break;
                    };
                    if !conds.contains(&(role_id, ci)) {
                        conds.push((role_id, ci));
                    }
                }
                if !ok {
                    continue;
                }
                entry.push(CompiledTransferClause {
                    transfer_idx: ti,
                    transfer_id: tr.id.clone(),
                    operator: tr.operator.clone(),
                    literals: lits,
                    conditions: conds,
                    axioms: tr.axioms.clone(),
                    hypothetical: tr.hypothetical,
                });
            }
        }

        // Precompute ZFC reverse single-space implications (used by backward sufficient-condition search).
        let mut zfc_rev_imps: HashMap<(usize, bool), Vec<Vec<(usize, bool)>>> = HashMap::new();
        for imp in &compiled_implications {
            if imp.has_conditions || !imp.axioms.is_empty() || imp.hyps.len() > 2 {
                continue;
            }
            if let Some((cpi, cpos)) = imp.concl {
                zfc_rev_imps
                    .entry((cpi, cpos))
                    .or_default()
                    .push(imp.hyps.clone());
                if imp.hyps.len() == 1 {
                    let (hpi, hpos) = imp.hyps[0];
                    zfc_rev_imps
                        .entry((hpi, !hpos))
                        .or_default()
                        .push(vec![(cpi, !cpos)]);
                }
            }
        }

        // Precompute ZFC monotone reachability upper bound `(rpos, rneg)` per operator.
        let mut op_zfc_reach: HashMap<String, (Vec<u64>, Vec<u64>)> = HashMap::new();
        let set_b = |bits: &mut [u64], pi: usize| -> bool {
            let w = pi / 64;
            let bit = 1u64 << (pi % 64);
            if (bits[w] & bit) == 0 {
                bits[w] |= bit;
                true
            } else {
                false
            }
        };
        let has_b = |bits: &[u64], pi: usize| -> bool { (bits[pi / 64] & (1u64 << (pi % 64))) != 0 };
        for (op_id, clauses) in &transfers_by_op {
            let mut rpos = vec![0u64; prop_words];
            let mut rneg = vec![0u64; prop_words];
            let mut work: Vec<usize> = Vec::new();
            for cl in clauses {
                if !cl.axioms.is_empty() {
                    continue;
                }
                for &(role, pi, pos) in &cl.literals {
                    if role == 0 {
                        let added = if pos {
                            set_b(&mut rpos, pi)
                        } else {
                            set_b(&mut rneg, pi)
                        };
                        if added {
                            work.push(pi * 2 + usize::from(pos));
                        }
                    }
                }
            }
            let mut head = 0usize;
            while head < work.len() {
                let lit = work[head];
                head += 1;
                for &cidx in &imp_by_falsified_lit[lit] {
                    let imp = &compiled_implications[cidx];
                    if !imp.axioms.is_empty() {
                        continue;
                    }
                    if let Some((cpi, cpos)) = imp.concl {
                        let already = if cpos {
                            has_b(&rpos, cpi)
                        } else {
                            has_b(&rneg, cpi)
                        };
                        if !already
                            && imp.hyps.iter().all(|&(hpi, hpos)| {
                                if hpos {
                                    has_b(&rpos, hpi)
                                } else {
                                    has_b(&rneg, hpi)
                                }
                            })
                        {
                            let added = if cpos {
                                set_b(&mut rpos, cpi)
                            } else {
                                set_b(&mut rneg, cpi)
                            };
                            if added {
                                work.push(cpi * 2 + usize::from(cpos));
                            }
                        }
                        let neg_concl_reach = if cpos {
                            has_b(&rneg, cpi)
                        } else {
                            has_b(&rpos, cpi)
                        };
                        if neg_concl_reach && !imp.hyps.is_empty() {
                            let mut missing_idx: Option<usize> = None;
                            let mut too_many = false;
                            for (i, &(hpi, hpos)) in imp.hyps.iter().enumerate() {
                                let reach = if hpos {
                                    has_b(&rpos, hpi)
                                } else {
                                    has_b(&rneg, hpi)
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
                                        let added = if hpos {
                                            set_b(&mut rneg, hpi)
                                        } else {
                                            set_b(&mut rpos, hpi)
                                        };
                                        if added {
                                            work.push(hpi * 2 + usize::from(!hpos));
                                        }
                                    }
                                    None => {
                                        for &(hpi, hpos) in &imp.hyps {
                                            let added = if hpos {
                                                set_b(&mut rneg, hpi)
                                            } else {
                                                set_b(&mut rpos, hpi)
                                            };
                                            if added {
                                                work.push(hpi * 2 + usize::from(!hpos));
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
                                has_b(&rpos, hpi)
                            } else {
                                has_b(&rneg, hpi)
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
                                    let added = if hpos {
                                        set_b(&mut rneg, hpi)
                                    } else {
                                        set_b(&mut rpos, hpi)
                                    };
                                    if added {
                                        work.push(hpi * 2 + usize::from(!hpos));
                                    }
                                }
                                None => {
                                    for &(hpi, hpos) in &imp.hyps {
                                        let added = if hpos {
                                            set_b(&mut rneg, hpi)
                                        } else {
                                            set_b(&mut rpos, hpi)
                                        };
                                        if added {
                                            work.push(hpi * 2 + usize::from(!hpos));
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            op_zfc_reach.insert(op_id.clone(), (rpos, rneg));
        }

        // Build strict definitional-equality index from `(op_id, [arg_id, ...])` to named space idx.
        let mut op_to_defeq_space: HashMap<(String, Vec<String>), usize> = HashMap::new();
        for (si, sp) in kb.spaces.iter().enumerate() {
            let (Some(ref c), Some(ref sp_lt)) = (&sp.construction, &sp.lean_type) else {
                continue;
            };
            let Some(&oi) = op_idx.get(&c.operator) else {
                continue;
            };
            let Some(ref op_tmpl) = kb.operators[oi].lean else {
                continue;
            };
            if c.args.len() != kb.operators[oi].arity {
                continue;
            }
            let mut arg_lts: Vec<&str> = Vec::with_capacity(c.args.len());
            let mut all_ok = true;
            for a in &c.args {
                if let Some(&asi) = space_idx.get(a) {
                    if let Some(ref alt) = kb.spaces[asi].lean_type {
                        arg_lts.push(alt.trim());
                        continue;
                    }
                }
                all_ok = false;
                break;
            }
            if !all_ok {
                continue;
            }
            let mut b_raw = op_tmpl.clone();
            let mut b_par = op_tmpl.clone();
            for (i, alt) in arg_lts.iter().enumerate() {
                let ph = format!("{{arg{}}}", i + 1);
                b_raw = b_raw.replace(&ph, alt);
                b_par = b_par.replace(&ph, &format!("({alt})"));
            }
            let lt = sp_lt.trim();
            if lt == b_raw.trim() || lt == b_par.trim() || format!("({lt})") == b_par.trim() {
                let key = (c.operator.clone(), c.args.clone());
                let replace = match op_to_defeq_space.get(&key) {
                    None => true,
                    Some(&prev) => {
                        (sp.requires.len(), sp.simplicity_rank)
                            < (kb.spaces[prev].requires.len(), kb.spaces[prev].simplicity_rank)
                    }
                };
                if replace {
                    op_to_defeq_space.insert(key, si);
                }
            }
        }

        let axiom_gated_spaces: Vec<usize> = kb
            .spaces
            .iter()
            .enumerate()
            .filter(|(_, s)| !s.requires.is_empty())
            .map(|(i, _)| i)
            .collect();
        let axiom_gated_implications: Vec<usize> = kb
            .implications
            .iter()
            .enumerate()
            .filter(|(_, t)| !t.axioms.is_empty())
            .map(|(i, _)| i)
            .collect();
        let axiom_gated_transfers: Vec<usize> = kb
            .transfers
            .iter()
            .enumerate()
            .filter(|(_, t)| !t.axioms.is_empty())
            .map(|(i, _)| i)
            .collect();
        let mut axiom_gated_ind_cases: Vec<(usize, usize)> = Vec::new();
        for (si, s) in kb.spaces.iter().enumerate() {
            for (ci, ic) in s.independent_cases.iter().enumerate() {
                if !ic.axioms.is_empty() {
                    axiom_gated_ind_cases.push((si, ci));
                }
            }
        }
        let mut zfc_sorted_spaces: Vec<usize> = kb
            .spaces
            .iter()
            .enumerate()
            .filter(|(_, sp)| sp.requires.is_empty() && sp.lean_type.is_some())
            .map(|(si, _)| si)
            .collect();
        zfc_sorted_spaces.sort_by_key(|&si| {
            let sp = &kb.spaces[si];
            (sp.needs_shrink, sp.requires.len(), sp.simplicity_rank, sp.id.len(), &sp.id)
        });

        let num_props_sat = kb.properties.len();
        let num_conds_sat = kb.conditions.len();
        let mut zfc_implication_sat = crate::sat::SatSolver::new();
        for _ in 0..(num_props_sat + num_conds_sat) {
            zfc_implication_sat.new_var();
        }
        for imp in &kb.implications {
            if !imp.axioms.is_empty() {
                continue;
            }
            let mut clause = Vec::with_capacity(imp.hypotheses.len() + imp.conditions.len() + 1);
            let mut ok = true;
            for (p, pos) in &imp.hypotheses {
                if let Some(&pi) = prop_idx.get(p) {
                    clause.push(crate::sat::Lit::from_signed(pi, !*pos));
                } else {
                    ok = false;
                    break;
                }
            }
            for cid in &imp.conditions {
                if let Some(&ci) = cond_idx.get(cid) {
                    clause.push(crate::sat::Lit::neg(num_props_sat + ci));
                } else {
                    ok = false;
                    break;
                }
            }
            if let Some((cp, cpos)) = &imp.conclusion {
                if let Some(&pi) = prop_idx.get(cp) {
                    clause.push(crate::sat::Lit::from_signed(pi, *cpos));
                } else {
                    ok = false;
                }
            }
            if ok {
                zfc_implication_sat.add_clause(clause);
            }
        }
        for &(ci, pi, pos) in &compiled_cond_implied_by {
            zfc_implication_sat.add_clause(vec![
                crate::sat::Lit::from_signed(pi, !pos),
                crate::sat::Lit::pos(num_props_sat + ci),
            ]);
        }

        let mut compiled_axiom_implications: Vec<usize> = Vec::new();
        let mut zfc_space0_sat = crate::sat::SatSolver::new();
        zfc_space0_sat.ensure_vars(num_props_sat + num_conds_sat);
        let zfc_imp_count = compiled_implications
            .iter()
            .filter(|c| c.axioms.is_empty())
            .count();
        zfc_space0_sat.reserve_vars(zfc_imp_count);
        let mut zfc_space0_selectors: Vec<crate::sat::Lit> = Vec::with_capacity(zfc_imp_count);
        let mut zfc_space0_labels: Vec<crate::env::StoredLabel> = Vec::with_capacity(zfc_imp_count);
        let mut zfc_space0_sel_map: Vec<u32> =
            vec![u32::MAX; num_props_sat + num_conds_sat + zfc_imp_count];
        let mut s0_src: Vec<crate::sat::Lit> = Vec::with_capacity(8);
        let mut s0_buf: Vec<crate::sat::Lit> = Vec::with_capacity(9);
        for (ci, cimp) in compiled_implications.iter().enumerate() {
            if !cimp.axioms.is_empty() {
                compiled_axiom_implications.push(ci);
                continue;
            }
            s0_src.clear();
            s0_src.extend(
                cimp.clause
                    .iter()
                    .map(|&(off, pos)| crate::sat::Lit::from_signed(off, pos)),
            );
            let sel = zfc_space0_sat.add_guarded_clause_buf(&s0_src, &mut s0_buf);
            let idx = zfc_space0_labels.len() as u32;
            zfc_space0_selectors.push(sel);
            zfc_space0_labels.push(crate::env::StoredLabel::Implication {
                space: 0,
                imp_idx: cimp.imp_idx,
            });
            let v = sel.var();
            if zfc_space0_sel_map.len() <= v {
                zfc_space0_sel_map.resize(v + 1, u32::MAX);
            }
            zfc_space0_sel_map[v] = idx;
        }

        let mut unresolved_profile_problems = Vec::new();
        let mut open_prop_seen = vec![false; num_props];
        for (p_idx, p) in kb.open_problems.iter().enumerate() {
            if p.resolved.is_some() || p.facts.is_empty() || p.carrier.is_some() {
                continue;
            }
            let mut lits = Vec::with_capacity(p.facts.len());
            let mut ok = true;
            for (pid, pos) in &p.facts {
                if let Some(&pi) = prop_idx.get(pid) {
                    lits.push(crate::sat::Lit::from_signed(pi, *pos));
                } else {
                    ok = false;
                    break;
                }
            }
            if ok {
                for &lit in &lits {
                    open_prop_seen[lit.var()] = true;
                }
                unresolved_profile_problems.push((p_idx, p.necessary_only, lits));
            }
        }
        let open_problem_probe_vars: Vec<usize> = open_prop_seen
            .iter()
            .enumerate()
            .filter_map(|(i, &used)| used.then_some(i))
            .collect();

        let zfc_cardinal_graph = crate::cardinal::CardinalGraph::new_zfc();
        let compile_sym = |sym: &str| -> crate::cardinal::CardSym {
            if let Some(func) = crate::cardinal::function_symbol(sym) {
                func
            } else if let Some(cid) = zfc_cardinal_graph.lookup_const(sym) {
                crate::cardinal::CardSym::Const(cid)
            } else {
                crate::cardinal::CardSym::Other(sym.to_string())
            }
        };
        let prop_compact = prop_idx.get("compact").copied();
        let prop_t1 = prop_idx.get("t1").copied();
        let prop_t2 = prop_idx.get("t2").copied();

        let compiled_cardinal_bridges: Vec<CompiledCardinalBridge> = kb
            .cardinal_bridges
            .iter()
            .map(|b| {
                let op = match b.op.as_str() {
                    "=" => Some(crate::ast::CmpOp::Eq),
                    "<=" | "≤" => Some(crate::ast::CmpOp::Le),
                    "<" => Some(crate::ast::CmpOp::Lt),
                    _ => None,
                };
                let (domain_pi, has_unknown_domain) = match &b.domain {
                    Some(d) => match prop_idx.get(d).copied() {
                        Some(pi) => (Some(pi), false),
                        None => (None, true),
                    },
                    None => (None, false),
                };
                CompiledCardinalBridge {
                    domain_pi,
                    has_unknown_domain,
                    prop_pi: op.and_then(|_| prop_idx.get(&b.property).copied()),
                    left: compile_sym(&b.left),
                    right: compile_sym(&b.right),
                    op: op.unwrap_or(crate::ast::CmpOp::Eq),
                }
            })
            .collect();

        let compiled_cardinal_rules: Vec<CompiledCardinalRule> = kb
            .cardinal_rules
            .iter()
            .map(|r| {
                let mut valid = true;
                let mut guard_pis = Vec::with_capacity(r.guards.len());
                for g in &r.guards {
                    let (prop, positive) = property_guard(g);
                    if let Some(&pi) = prop_idx.get(prop) {
                        guard_pis.push((pi, positive));
                    } else {
                        valid = false;
                        break;
                    }
                }
                let needs = r
                    .needs
                    .iter()
                    .map(|(a, b)| (compile_sym(a), compile_sym(b)))
                    .collect();
                CompiledCardinalRule {
                    valid,
                    guard_pis,
                    needs,
                    left: compile_sym(&r.left),
                    right: compile_sym(&r.right),
                }
            })
            .collect();

        let compiled_rel_card_laws: Vec<CompiledRelCardLaw> = kb
            .relational_cardinal_laws
            .iter()
            .map(|law| {
                let mut valid = true;
                let mut guards = Vec::with_capacity(law.guards.len());
                for (role, prop, pos) in &law.guards {
                    if !*pos {
                        valid = false;
                        break;
                    }
                    if let Some(&pi) = prop_idx.get(prop) {
                        guards.push((role == "source", pi));
                    } else {
                        valid = false;
                        break;
                    }
                }
                CompiledRelCardLaw { valid, guards }
            })
            .collect();

        let compiled_constr_card_laws: Vec<CompiledConstrCardLaw> = kb
            .construction_cardinal_laws
            .iter()
            .map(|law| {
                let mut valid = true;
                let mut guards = Vec::with_capacity(law.guards.len());
                for (role, prop, pos) in &law.guards {
                    let target = if role == "result" {
                        Some(None)
                    } else if let Some(rest) = role.strip_prefix("arg") {
                        rest.parse::<usize>().ok().map(Some)
                    } else {
                        None
                    };
                    if let (Some(t), Some(&pi)) = (target, prop_idx.get(prop)) {
                        guards.push((t, pi, *pos));
                    } else {
                        valid = false;
                        break;
                    }
                }
                CompiledConstrCardLaw { valid, guards }
            })
            .collect();

        let mut idx = Self {
            closure_memo: ClosureMemo::default(),
            kb,
            prop_idx,
            prop_aliases,
            cond_idx,
            axiom_idx,
            axiom_aliases,
            op_idx,
            op_aliases,
            family_idx,
            family_aliases,
            space_idx,
            space_aliases,
            space_pos_bits,
            space_neg_bits,
            space_cond_bits,
            prop_words,
            trigger_props,
            compiled_implications,
            imp_axiom_names,
            compiled_cond_implied_by,
            imp_by_falsified_lit,
            binary_zfc_edges,
            non_binary_imp_by_falsified_lit,
            compiled_imp_distinct_len,
            imp_by_cond,
            unit_implications,
            cond_by_lit,
            transfers_by_op,
            op_zfc_reach,
            op_zfc_uncond: HashMap::new(),
            op_zfc_uncond_ne: HashMap::new(),
            zfc_rev_imps,
            op_to_defeq_space,
            axiom_gated_spaces,
            axiom_gated_implications,
            axiom_gated_transfers,
            axiom_gated_ind_cases,
            zfc_sorted_spaces,
            zfc_implication_sat,
            compiled_axiom_implications,
            zfc_space0_sat,
            zfc_space0_selectors,
            zfc_space0_labels,
            zfc_space0_sel_map,
            unresolved_profile_problems,
            open_problem_probe_vars,
            zfc_cardinal_graph,
            prop_compact,
            prop_t1,
            prop_t2,
            compiled_cardinal_bridges,
            compiled_cardinal_rules,
            compiled_rel_card_laws,
            compiled_constr_card_laws,
            precomputed_extensions: Vec::new(),
            zfc_impact_models: std::sync::Arc::new(std::sync::OnceLock::new()),
        };
        // Precompute closed axiom sets for all single certified-consistent axiom literals and
        // recorded joint-consistency regimes once so `candidate_extensions` never repeats `close_axioms`.
        {
            let mut raw_ext: Vec<(Vec<String>, std::collections::HashSet<String>, bool)> = Vec::new();
            let mut seen_closed: std::collections::HashSet<Vec<String>> =
                std::collections::HashSet::new();
            for ax in &idx.kb.axioms {
                let large = ax.id == "pfa" || ax.id == "oca";
                for (lit, ok) in [
                    (ax.id.clone(), ax.consistent_pos),
                    (format!("~{}", ax.id), ax.consistent_neg),
                ] {
                    if !ok {
                        continue;
                    }
                    if let Ok(closed) = crate::env::close_axioms(&idx, std::slice::from_ref(&lit)) {
                        let mut key: Vec<String> = closed.iter().cloned().collect();
                        key.sort();
                        if seen_closed.insert(key) {
                            raw_ext.push((vec![lit], closed, large));
                        }
                    }
                }
            }
            for reg in &idx.kb.consistency_regimes {
                if let Ok(closed) = crate::env::close_axioms(&idx, &reg.axioms) {
                    let mut key: Vec<String> = closed.iter().cloned().collect();
                    key.sort();
                    if seen_closed.insert(key) {
                        raw_ext.push((reg.axioms.clone(), closed, reg.large_cardinal));
                    }
                }
            }
            raw_ext.sort_by(|a, b| {
                a.2.cmp(&b.2)
                    .then_with(|| a.0.len().cmp(&b.0.len()))
                    .then_with(|| a.0.cmp(&b.0))
            });
            idx.precomputed_extensions = raw_ext;
        }
        let empty_ax: std::collections::HashSet<String> = std::collections::HashSet::new();
        let empty_p = vec![0u64; idx.prop_words];
        let empty_n = vec![0u64; idx.prop_words];
        let empty_pi = idx.prop_idx.get("empty-space-property").copied();
        let nonempty_ci = idx.cond_idx.get("nonempty").copied();
        let mut emp_only_pos = vec![0u64; idx.prop_words];
        let mut ne_only_neg = vec![0u64; idx.prop_words];
        let ne_cond: u64 = nonempty_ci.map_or(0, |ci| 1u64 << ci);
        if let Some(epi) = empty_pi {
            emp_only_pos[epi / 64] |= 1u64 << (epi % 64);
            ne_only_neg[epi / 64] |= 1u64 << (epi % 64);
        }
        let unary_ids: Vec<String> = idx
            .kb
            .operators
            .iter()
            .filter(|op| !op.stub && op.arity == 1 && idx.transfers_by_op.contains_key(&op.id))
            .map(|op| op.id.clone())
            .collect();
        let mut op_zfc_uncond: HashMap<String, (Vec<u64>, Vec<u64>)> = HashMap::new();
        let mut op_zfc_uncond_ne: HashMap<String, (Vec<u64>, Vec<u64>)> = HashMap::new();
        for op_id in unary_ids {
            let uncond =
                crate::research::eval_operator_bits(&idx, &op_id, &[(&empty_p, &empty_n, 0)], &empty_ax);
            op_zfc_uncond.insert(op_id.clone(), (uncond.pos, uncond.neg));
            if let Some(epi) = empty_pi {
                let ev_emp = crate::research::eval_operator_bits(
                    &idx,
                    &op_id,
                    &[(&emp_only_pos, &empty_n, 0)],
                    &empty_ax,
                );
                if (ev_emp.pos[epi / 64] & (1u64 << (epi % 64))) != 0 {
                    let uncond_ne = crate::research::eval_operator_bits(
                        &idx,
                        &op_id,
                        &[(&empty_p, &ne_only_neg, ne_cond)],
                        &empty_ax,
                    );
                    op_zfc_uncond_ne.insert(op_id, (uncond_ne.pos, uncond_ne.neg));
                }
            }
        }
        idx.op_zfc_uncond = op_zfc_uncond;
        idx.op_zfc_uncond_ne = op_zfc_uncond_ne;
        idx
    }

    pub fn resolve_property(&self, raw: &str) -> Option<(String, bool)> {
        self.prop_aliases.get(&property_key(raw)).cloned()
    }

    pub fn resolve_condition(&self, raw: &str) -> Option<String> {
        let k = norm_key(raw);
        if self.cond_idx.contains_key(&k) {
            Some(k)
        } else {
            None
        }
    }

    pub fn resolve_axiom(&self, raw: &str) -> Option<String> {
        self.axiom_aliases.get(&norm_key(raw)).cloned()
    }

    pub fn resolve_operator(&self, raw: &str) -> Option<String> {
        self.op_aliases.get(&norm_key(raw)).cloned()
    }

    pub fn resolve_family(&self, raw: &str) -> Option<String> {
        self.family_aliases.get(&norm_key(raw)).cloned()
    }

    pub fn resolve_space(&self, raw: &str) -> Option<String> {
        self.space_aliases.get(&norm_key(raw)).cloned()
    }

    /// Resolve a cardinal function alias to its canonical identifier in `cardinals.py`.
    pub fn resolve_card_func(raw: &str) -> Option<&'static str> {
        match norm_key(raw).as_str() {
            "size" | "card" | "cardinality" => Some("size"),
            "w" | "weight" => Some("weight"),
            "d" | "density" => Some("density"),
            "c" | "cell" | "cellularity" => Some("cellularity"),
            "l" | "lindelof-degree" | "lindelofdegree" => Some("lindelofDegree"),
            "chi" | "χ" | "character" => Some("character"),
            "piw" | "pi-w" | "πw" | "piweight" | "pi-weight" => Some("piWeight"),
            "nw" | "network-weight" | "networkweight" => Some("networkWeight"),
            "pichi" | "pi-chi" | "πχ" | "picharacter" | "pi-character" => Some("piCharacter"),
            "iw" | "i-weight" | "iweight" => Some("iWeight"),
            "delta" | "δ" | "diagonal-degree" | "diagonaldegree" => Some("diagonalDegree"),
            "rdelta" | "rδ" | "regular-diagonal-degree" | "regulardiagonaldegree" => {
                Some("regularDiagonalDegree")
            }
            "ldelta" | "lδ" | "gdelta-lindelof-degree" | "gdeltalindelofdegree" => {
                Some("gdeltaLindelofDegree")
            }
            "psi" | "ψ" | "pseudocharacter" => Some("pseudocharacter"),
            "psic" | "psi-c" | "ψc" | "ψ-c" | "closed-pseudocharacter" | "closedpseudocharacter" => {
                Some("closedPseudocharacter")
            }
            "ahl" | "almost-hereditary-lindelof" | "almosthereditarylindelof" => {
                Some("almostHereditaryLindelof")
            }
            "t" | "tightness" => Some("tightness"),
            "s" | "spread" => Some("spread"),
            "e" | "extent" => Some("extent"),
            "hd" | "hereditary-density" | "hereditarydensity" => Some("hereditaryDensity"),
            "hl" | "hereditary-lindelof" | "hereditarylindelof" => Some("hereditaryLindelof"),
            "covk" | "cov-k" | "compact-covering-number" | "compactcoveringnumber" => {
                Some("compactCoveringNumber")
            }
            "cofk" | "cof-k" | "compact-cofinality" | "compactcofinality" => Some("compactCofinality"),
            "ωl" | "omegal" | "omega-l" | "omega-lindelof-degree" | "omegalindelofdegree" => {
                Some("omegaLindelofDegree")
            }
            "kl" | "k-lindelof-degree" | "klindelofdegree" => Some("kLindelofDegree"),
            "knw" | "k-network-weight" | "knetworkweight" => Some("kNetworkWeight"),
            "o" | "open-set-count" | "opensetcount" => Some("openSetCount"),
            "ro" | "regular-open-count" | "regularopencount" => Some("regularOpenCount"),
            "we" | "weak-extent" | "weakextent" => Some("weakExtent"),
            "stl" | "star-lindelof-degree" | "starlindelofdegree" => Some("starLindelofDegree"),
            "clop" | "clopen-count" | "clopencount" => Some("clopenCount"),
            "wl" | "weak-lindelof-degree" | "weaklindelofdegree" => Some("weakLindelofDegree"),
            "al" | "almost-lindelof-degree" | "almostlindelofdegree" => Some("almostLindelofDegree"),
            _ => None,
        }
    }

    /// Resolve a cardinal constant alias to its canonical identifier in `cardinals.py`.
    pub fn resolve_card_const(raw: &str) -> Option<&'static str> {
        match norm_key(raw).as_str() {
            "zero" => Some("zero"),
            "one" => Some("one"),
            "aleph0" | "aleph-0" | "ℵ0" | "ℵ₀" | "omega" | "omega0" | "omega-0" | "ω" | "ω₀" => {
                Some("aleph0")
            }
            "aleph1" | "aleph-1" | "ℵ1" | "ℵ₁" | "omega1" | "omega-1" | "ω1" | "ω₁" => {
                Some("aleph1")
            }
            "aleph2" | "aleph-2" | "ℵ2" | "ℵ₂" | "omega2" | "omega-2" | "ω2" | "ω₂" => {
                Some("aleph2")
            }
            "alephomega" | "aleph-omega" | "ℵω" | "ℵ-ω" => Some("alephOmega"),
            "c" | "continuum" | "𝔠" => Some("c"),
            "succc" | "succ-c" | "c+" | "𝔠⁺" => Some("succC"),
            "powerone" | "power-one" => Some("powerOne"),
            "power" => Some("power"),
            "doublepowerone" | "double-power-one" => Some("doublePowerOne"),
            "doublepower" | "double-power" => Some("doublePower"),
            "cofcontinuum" | "cof-c" | "cf-c" => Some("cofContinuum"),
            "logpower" | "log-power" => Some("logPower"),
            "sepcountable" | "sep-countable" => Some("sepCountable"),
            "dominatingreal" | "dominating-real" => Some("dominatingReal"),
            "uniformweight" | "uniform-weight" => Some("uniformWeight"),
            "boundingstar" | "bounding-star" | "b*" => Some("boundingStar"),
            "densityzerocof" | "density-zero-cof" => Some("densityZeroCof"),
            "ordinalfancof" | "ordinal-fan-cof" => Some("ordinalFanCof"),
            "b" | "bounding" | "boundingnumber" | "bounding-number" | "𝔟" => Some("bounding"),
            "d" | "dominating" | "dominatingnumber" | "dominating-number" | "𝔡" => {
                Some("dominating")
            }
            "s" | "splitting" | "splittingnumber" | "splitting-number" | "𝔰" => Some("splitting"),
            "t" | "tower" | "towernumber" | "tower-number" | "𝔱" => Some("tower"),
            "p"
            | "pseudointersection"
            | "pseudo-intersection"
            | "pseudo-intersection-number"
            | "𝔭" => Some("pseudoIntersection"),
            "dominatingone" | "dominating-one" => Some("dominatingOne"),
            "hypercharacter" | "hyper-character" => Some("hyperCharacter"),
            "uniformcharacter" | "uniform-character" => Some("uniformCharacter"),
            _ => None,
        }
    }
}
