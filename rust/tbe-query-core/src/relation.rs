//! Relational graph, qualifier lattice, upgrades, and transitive composition.

use crate::ast::{EmbedQuals, MapQuals};
use crate::cardinal::{CardConflict, CardKey, CardReason, CardinalGraph};
use crate::kb::RelationalCardinalLaw;
use crate::maps::{DerivCost, MapDeriv, MapProof, MapShape, SpaceGuard};
use std::collections::{HashMap, HashSet};
use std::sync::Arc;

#[derive(Debug, Clone, PartialEq, Eq, Hash)]
pub enum RelProvenance {
    QueryAssumption,
    Reflexive,
    Concrete { id: String, lean: String, module: String },
    Structural { desc: String, lean: String, proof: Option<MapProof> },
    Upgrade { desc: String, lean: String },
    Composed { via: usize },
}

impl RelProvenance {
    /// The derivation of a map that was asserted with this provenance.
    fn derivation(&self, source: usize, target: usize, shape: MapShape) -> Arc<MapDeriv> {
        Arc::new(match self {
            Self::QueryAssumption => MapDeriv::Given { source, target, shape },
            Self::Concrete { id, lean, module } => MapDeriv::Known {
                source,
                target,
                shape,
                proof: MapProof { lean: lean.clone(), module: module.clone(), guards: Vec::new() },
                citation: Some(id.clone()),
            },
            Self::Structural { proof: Some(proof), .. } => {
                MapDeriv::Known { source, target, shape, proof: proof.clone(), citation: None }
            }
            _ => MapDeriv::Unproved { source, target },
        })
    }
}

/// One embedding `source ↪ target`: `quals` all hold of a single map.
#[derive(Debug, Clone)]
pub struct EmbedEdge {
    pub source: usize,
    pub target: usize,
    /// Everything known about the edge, including qualifiers inferred by `close`.
    pub quals: EmbedQuals,
    pub prov: RelProvenance,
    /// How the map and all of `quals` follow from the given relations.
    pub deriv: Arc<MapDeriv>,
    cost: DerivCost,
}

impl EmbedEdge {
    fn new(quals: EmbedQuals, prov: RelProvenance, deriv: Arc<MapDeriv>) -> Self {
        let (source, target, cost) = (deriv.source(), deriv.target(), deriv.cost());
        Self { source, target, quals, prov, deriv, cost }
    }

    /// Qualifiers to state in a proof step that needs `req`: those of a given map as they are
    /// given, and just `req` for a map that has to be derived.
    pub fn quals_for(&self, req: EmbedQuals) -> EmbedQuals {
        if matches!(*self.deriv, MapDeriv::Given { .. }) && self.quals.union(req) == self.quals {
            self.quals
        } else {
            req
        }
    }
}

/// One continuous surjection `source ↠ target`: `quals` all hold of a single map.
#[derive(Debug, Clone)]
pub struct SurjEdge {
    pub source: usize,
    pub target: usize,
    /// Everything known about the edge, including qualifiers inferred by `close`.
    pub quals: MapQuals,
    pub prov: RelProvenance,
    /// How the map and all of `quals` follow from the given relations.
    pub deriv: Arc<MapDeriv>,
    cost: DerivCost,
}

impl SurjEdge {
    fn new(quals: MapQuals, prov: RelProvenance, deriv: Arc<MapDeriv>) -> Self {
        let (source, target, cost) = (deriv.source(), deriv.target(), deriv.cost());
        Self { source, target, quals, prov, deriv, cost }
    }

    /// Qualifiers to state in a proof step that needs `req`: those of a given map as they are
    /// given, and just `req` for a map that has to be derived.
    pub fn quals_for(&self, req: MapQuals) -> MapQuals {
        if matches!(*self.deriv, MapDeriv::Given { .. }) { self.quals } else { req.close() }
    }
}

/// Relations between spaces, keyed by `(source, target)`.
///
/// `embeds` and `surjects` are existential, so two relations on one pair may be witnessed by
/// different maps. Each pair therefore holds a list of edges, one per known qualifier set, and
/// qualifiers of different edges are never combined: a rule needing several qualifiers must find
/// them on one edge (`find_embed` / `find_surject`). An upgrade that applies to every map adds a
/// strengthened edge whose derivation records the upgrade. Lookups prefer edges with the simplest
/// derivation, and visit edges in a fixed order so that proofs do not vary between runs.
#[derive(Clone, Default)]
pub struct RelationGraph {
    pub embeds: HashMap<(usize, usize), Vec<EmbedEdge>>,
    pub surjects: HashMap<(usize, usize), Vec<SurjEdge>>,
    /// Known homeomorphisms with their derivations, in both directions; `None` for those that hold
    /// by the definition of a power and are justified by labels of their own.
    pub homeos: HashMap<(usize, usize), Option<Arc<MapDeriv>>>,
}

fn first_embed(edges: &[EmbedEdge], quals: EmbedQuals) -> Option<&EmbedEdge> {
    edges.iter().filter(|e| e.quals.entails(quals)).min_by_key(|e| e.cost)
}

fn first_surject(edges: &[SurjEdge], quals: MapQuals) -> Option<&SurjEdge> {
    edges.iter().filter(|e| e.quals.entails(quals)).min_by_key(|e| e.cost)
}

fn embed_reason(e: &EmbedEdge, law: &RelationalCardinalLaw) -> CardReason {
    CardReason::RelationalRule {
        source: e.source,
        target: e.target,
        relation: "embeds".to_string(),
        edge_embed_quals: e.quals_for(law.embed_quals),
        edge_map_quals: MapQuals::CONTINUOUS,
        req_embed_quals: law.embed_quals,
        func: law.func.clone(),
        direction: law.direction.clone(),
        deriv: e.deriv.clone(),
        guards: law.guards.clone(),
        desc: law.desc.clone(),
        lean: law.lean.clone(),
        lean_module: law.lean_module.clone(),
    }
}

fn surject_reason(e: &SurjEdge, law: &RelationalCardinalLaw) -> CardReason {
    CardReason::RelationalRule {
        source: e.source,
        target: e.target,
        relation: "surjects".to_string(),
        edge_embed_quals: EmbedQuals::BARE,
        edge_map_quals: e.quals_for(law.map_quals),
        req_embed_quals: EmbedQuals::BARE,
        func: law.func.clone(),
        direction: law.direction.clone(),
        deriv: e.deriv.clone(),
        guards: law.guards.clone(),
        desc: law.desc.clone(),
        lean: law.lean.clone(),
        lean_module: law.lean_module.clone(),
    }
}

impl RelationGraph {
    pub fn new() -> Self {
        Self::default()
    }

    /// Record that some single embedding `source ↪ target` has all of `quals`.
    /// Returns `false` if one known map already entails them.
    pub fn add_embed(&mut self, source: usize, target: usize, quals: EmbedQuals, prov: RelProvenance) -> bool {
        let deriv = prov.derivation(source, target, MapShape::Embedding(quals));
        self.push_embed(EmbedEdge::new(quals, prov, deriv))
    }

    /// Add an edge unless a known one entails it with a derivation that is as simple.
    fn push_embed(&mut self, edge: EmbedEdge) -> bool {
        let edges = self.embeds.entry((edge.source, edge.target)).or_default();
        if edges.iter().any(|e| e.quals.entails(edge.quals) && e.cost <= edge.cost) {
            return false;
        }
        edges.push(edge);
        true
    }

    /// Record that some single continuous surjection `source ↠ target` has all of `quals`.
    /// Returns `false` if one known map already entails them.
    pub fn add_surject(&mut self, source: usize, target: usize, quals: MapQuals, prov: RelProvenance) -> bool {
        let quals = quals.close();
        let deriv = prov.derivation(source, target, MapShape::Surjection(quals));
        self.push_surject(SurjEdge::new(quals, prov, deriv))
    }

    /// Add an edge unless a known one entails it with a derivation that is as simple.
    fn push_surject(&mut self, edge: SurjEdge) -> bool {
        let edges = self.surjects.entry((edge.source, edge.target)).or_default();
        if edges.iter().any(|e| e.quals.entails(edge.quals) && e.cost <= edge.cost) {
            return false;
        }
        edges.push(edge);
        true
    }

    /// Strengthen the embedding `e`: it is closed since its source is compact and its target T₂.
    fn upgrade_compact_embed(&mut self, e: &EmbedEdge) -> bool {
        self.push_embed(EmbedEdge::new(
            e.quals.union(EmbedQuals::CLOSED),
            RelProvenance::Upgrade {
                desc: "embedding from compact space into Hausdorff space is closed".to_string(),
                lean: "Continuous.isClosedEmbedding".to_string(),
            },
            Arc::new(MapDeriv::CompactToT2(e.deriv.clone())),
        ))
    }

    /// Strengthen the surjection `e`: it is closed (perfect if its source is T₂) since its source
    /// is compact and its target T₂.
    fn upgrade_compact_surject(&mut self, e: &SurjEdge, source_t2: bool) -> bool {
        self.push_surject(SurjEdge::new(
            e.quals.union(MapQuals { closed: true, perfect: source_t2, ..MapQuals::CONTINUOUS }),
            RelProvenance::Upgrade {
                desc: "continuous surjection from compact space onto Hausdorff space is closed".to_string(),
                lean: "Continuous.isClosedMap".to_string(),
            },
            Arc::new(MapDeriv::CompactToT2(e.deriv.clone())),
        ))
    }

    /// The first known embedding `source ↪ target` that by itself entails `quals`.
    pub fn find_embed(&self, source: usize, target: usize, quals: EmbedQuals) -> Option<&EmbedEdge> {
        first_embed(self.embeds.get(&(source, target))?, quals)
    }

    /// The first known surjection `source ↠ target` that by itself entails `quals`.
    pub fn find_surject(&self, source: usize, target: usize, quals: MapQuals) -> Option<&SurjEdge> {
        first_surject(self.surjects.get(&(source, target))?, quals)
    }

    /// For each pair with a single embedding entailing `quals`, the best such edge, simplest
    /// derivation first.
    pub fn embeds_with(&self, quals: EmbedQuals) -> Vec<&EmbedEdge> {
        let mut out: Vec<_> = self.embeds.values().filter_map(|edges| first_embed(edges, quals)).collect();
        out.sort_by_key(|e| (e.cost, e.source, e.target));
        out
    }

    /// For each pair with a single surjection entailing `quals`, the best such edge, ordered as in
    /// `embeds_with`.
    pub fn surjects_with(&self, quals: MapQuals) -> Vec<&SurjEdge> {
        let mut out: Vec<_> = self.surjects.values().filter_map(|edges| first_surject(edges, quals)).collect();
        out.sort_by_key(|e| (e.cost, e.source, e.target));
        out
    }

    /// Every embedding edge, ordered by pair.
    fn embed_list(&self) -> Vec<EmbedEdge> {
        let mut out: Vec<_> = self.embeds.values().flatten().cloned().collect();
        out.sort_by_key(|e| (e.source, e.target));
        out
    }

    /// Every surjection edge, ordered by pair.
    fn surject_list(&self) -> Vec<SurjEdge> {
        let mut out: Vec<_> = self.surjects.values().flatten().cloned().collect();
        out.sort_by_key(|e| (e.source, e.target));
        out
    }

    /// Add the composite of `e1` followed by `e2`.
    fn compose_embeds(&mut self, e1: &EmbedEdge, e2: &EmbedEdge) -> bool {
        let q = e1.quals.then(e2.quals);
        // A cycle can produce a *proper* self-embedding. Omit only self-embeddings
        // whose entire qualifier list is already witnessed by the identity.
        if e1.source == e2.target && EmbedQuals::IDENTITY.entails(q) {
            return false;
        }
        self.push_embed(EmbedEdge::new(
            q,
            RelProvenance::Composed { via: e1.target },
            Arc::new(MapDeriv::Comp(e1.deriv.clone(), e2.deriv.clone())),
        ))
    }

    /// Add the composite of `e1` followed by `e2`.
    fn compose_surjects(&mut self, e1: &SurjEdge, e2: &SurjEdge) -> bool {
        self.push_surject(SurjEdge::new(
            e1.quals.then(e2.quals),
            RelProvenance::Composed { via: e1.target },
            Arc::new(MapDeriv::Comp(e1.deriv.clone(), e2.deriv.clone())),
        ))
    }

    /// Record that the query gives a homeomorphism between `a` and `b`.
    pub fn add_homeo(&mut self, a: usize, b: usize, prov: RelProvenance) -> bool {
        self.push_homeo(MapDeriv::Homeo { left: a, right: b, inverse: false }, prov)
    }

    /// Add a homeomorphism and its inverse, unless one with as simple a derivation is known.
    fn push_homeo(&mut self, deriv: MapDeriv, prov: RelProvenance) -> bool {
        let (a, b) = (deriv.source(), deriv.target());
        if let Some(Some(known)) = self.homeos.get(&(a, b)) {
            if known.cost() <= deriv.cost() {
                return false;
            }
        }
        let all_embed = EmbedQuals::IDENTITY;
        let all_map = MapQuals {
            open: true,
            closed: true,
            quotient: true,
            perfect: true,
            proper: true,
            monotone: true,
            cell_like: true,
            light: true,
            finite_to_one: true,
        };
        let inverse = deriv.inverse();
        for d in std::iter::once(deriv).chain(inverse) {
            let d = Arc::new(d);
            self.homeos.insert((d.source(), d.target()), Some(d.clone()));
            self.push_embed(EmbedEdge::new(all_embed, prov.clone(), d.clone()));
            self.push_surject(SurjEdge::new(all_map, prov.clone(), d));
        }
        true
    }

    /// Close with the compactness and Hausdorff facts in a positive bitset.
    pub fn close_bits(
        &mut self,
        known_props: &[Vec<u64>],
        compact_pi: Option<usize>,
        t2_pi: Option<usize>,
    ) -> bool {
        self.close_with_bits(known_props, &[], None, compact_pi, t2_pi)
    }

    /// Bitset variant of `close`, including negative properties of the endpoints.
    pub(crate) fn close_with_bits(
        &mut self,
        known_true: &[Vec<u64>],
        known_false: &[Vec<u64>],
        empty: Option<usize>,
        compact: Option<usize>,
        hausdorff: Option<usize>,
    ) -> bool {
        self.close_with(|g| {
            let pi = match g.name {
                "empty-space-property" => empty,
                "compact" => compact,
                "t2" => hausdorff,
                _ => None,
            };
            let bits = if g.positive { known_true } else { known_false };
            pi.is_some_and(|pi| {
                bits.get(g.space)
                    .is_some_and(|b| (b[pi / 64] >> (pi % 64)) & 1 != 0)
            })
        })
    }

    pub fn close(&mut self, known_props: &[HashSet<String>]) -> bool {
        self.close_with(|g| {
            g.positive && known_props.get(g.space).is_some_and(|s| s.contains(g.name))
        })
    }

    /// Close under transitivity and property-driven upgrades:
    /// - `embeds(X, Y) ∧ compact(X) ∧ t2(Y) => closed embeds(X, Y)`
    /// - `closed(X, Y) ∧ dense(X, Y) => homeo(X, Y)`
    /// - `surjects(X, Y) ∧ compact(X) ∧ t2(Y) => closed surjects(X, Y)` (and `perfect` if `t2(X)`)
    fn close_with(&mut self, known: impl Fn(SpaceGuard) -> bool) -> bool {
        let compact = |s| known(SpaceGuard::property(s, "compact"));
        let t2 = |s| known(SpaceGuard::property(s, "t2"));
        if self.embeds.is_empty() && self.surjects.is_empty() {
            return false;
        }
        let mut any = false;
        loop {
            let mut changed = false;

            for e in &self.embed_list() {
                let (deriv, q) = e.deriv.qualify(e.quals, &known);
                if !Arc::ptr_eq(&deriv, &e.deriv) {
                    changed |= self.push_embed(EmbedEdge::new(
                        q,
                        RelProvenance::Upgrade {
                            desc: "Image properties follow from the source or target.".into(),
                            lean: String::new(),
                        },
                        deriv,
                    ));
                }
                let q = e.quals.close();
                if !q.closed && compact(e.source) && t2(e.target) {
                    changed |= self.upgrade_compact_embed(e);
                }
                if q.not_proper && !self.homeos.contains_key(&(e.source, e.target)) {
                    changed |= self.push_homeo(
                        MapDeriv::ClosedDense { embedding: e.deriv.clone(), inverse: false },
                        RelProvenance::Upgrade {
                            desc: "closed dense embedding is a homeomorphism".to_string(),
                            lean: "IsClosedEmbedding.homeomorphOfDenseRange".to_string(),
                        },
                    );
                }
            }
            for e in &self.surject_list() {
                if compact(e.source) && t2(e.target) {
                    changed |= self.upgrade_compact_surject(e, t2(e.source));
                }
            }

            if self.embeds.len() >= 2 || self.embeds.keys().any(|(s, t)| s == t) {
                let embeds_now = self.embed_list();
                for e1 in &embeds_now {
                    for e2 in &embeds_now {
                        if e1.target == e2.source {
                            changed |= self.compose_embeds(e1, e2);
                        }
                    }
                }
            }
            if self.surjects.len() >= 2 {
                let surjs_now = self.surject_list();
                for e1 in &surjs_now {
                    for e2 in &surjs_now {
                        if e1.target == e2.source && e1.source != e2.target {
                            changed |= self.compose_surjects(e1, e2);
                        }
                    }
                }
            }

            if !changed {
                break;
            }
            any = true;
        }
        any
    }

    /// Bitset variant of `propagate_cardinals`: short-circuits when no relational edges exist
    /// and checks pre-compiled guards via bitsets.
    pub fn propagate_cardinals_bits(
        &self,
        cards: &mut CardinalGraph,
        known_props: &[Vec<u64>],
        kb: &crate::kb::KbIndex,
    ) -> Result<bool, CardConflict> {
        if self.embeds.is_empty() && self.surjects.is_empty() {
            return Ok(false);
        }
        let mut changed = false;
        if !kb.kb.relational_cardinal_laws.is_empty() {
            #[inline]
            fn check_guards(
                known: &[Vec<u64>],
                src: usize,
                tgt: usize,
                cl: &crate::kb::CompiledRelCardLaw,
            ) -> bool {
                if !cl.valid {
                    return false;
                }
                cl.guards.iter().all(|&(is_src, pi)| {
                    let id = if is_src { src } else { tgt };
                    known
                        .get(id)
                        .is_some_and(|b| (b[pi / 64] >> (pi % 64)) & 1 != 0)
                })
            }
            for (li, law) in kb.kb.relational_cardinal_laws.iter().enumerate() {
                let cl = &kb.compiled_rel_card_laws[li];
                if law.relation == "embeds" && !self.embeds.is_empty() {
                    for e in self.embeds_with(law.embed_quals) {
                        if !check_guards(known_props, e.source, e.target, cl) {
                            continue;
                        }
                        let u = cards.intern(CardKey::Func(e.source, law.func.clone()));
                        let v = cards.intern(CardKey::Func(e.target, law.func.clone()));
                        let reason = || embed_reason(e, law);
                        match law.direction.as_str() {
                            "source_le_target" => {
                                if !cards.is_le(u, v) {
                                    changed |= cards.add_edge(u, v, false, reason())?;
                                }
                            }
                            "target_le_source" => {
                                if !cards.is_le(v, u) {
                                    changed |= cards.add_edge(v, u, false, reason())?;
                                }
                            }
                            "eq" => {
                                if !cards.is_le(u, v) {
                                    changed |= cards.add_edge(u, v, false, reason())?;
                                }
                                if !cards.is_le(v, u) {
                                    changed |= cards.add_edge(v, u, false, reason())?;
                                }
                            }
                            _ => {}
                        }
                    }
                } else if law.relation == "surjects" && !self.surjects.is_empty() {
                    for e in self.surjects_with(law.map_quals) {
                        if !check_guards(known_props, e.source, e.target, cl) {
                            continue;
                        }
                        let u = cards.intern(CardKey::Func(e.source, law.func.clone()));
                        let v = cards.intern(CardKey::Func(e.target, law.func.clone()));
                        let reason = || surject_reason(e, law);
                        match law.direction.as_str() {
                            "target_le_source" => {
                                if !cards.is_le(v, u) {
                                    changed |= cards.add_edge(v, u, false, reason())?;
                                }
                            }
                            "source_le_target" => {
                                if !cards.is_le(u, v) {
                                    changed |= cards.add_edge(u, v, false, reason())?;
                                }
                            }
                            "eq" => {
                                if !cards.is_le(u, v) {
                                    changed |= cards.add_edge(u, v, false, reason())?;
                                }
                                if !cards.is_le(v, u) {
                                    changed |= cards.add_edge(v, u, false, reason())?;
                                }
                            }
                            _ => {}
                        }
                    }
                }
            }
            return Ok(changed);
        }
        self.propagate_cardinals(cards, &[], kb)
    }

    /// Push sound cardinal monotonicity inequalities for all active relational edges into `cards`,
    /// driven by `kb.kb.relational_cardinal_laws` (with a built-in fallback for minimal synthetic KBs).
    pub fn propagate_cardinals(
        &self,
        cards: &mut CardinalGraph,
        known_props: &[HashSet<String>],
        kb: &crate::kb::KbIndex,
    ) -> Result<bool, CardConflict> {
        let mut changed = false;

        if !kb.kb.relational_cardinal_laws.is_empty() {
            let check_guards = |src: usize, tgt: usize, guards: &[(String, String, bool)]| -> bool {
                guards.iter().all(|(role, prop, pos)| {
                    if !*pos {
                        return false;
                    }
                    let id = if role == "source" { src } else { tgt };
                    known_props.get(id).is_some_and(|p| p.contains(prop))
                })
            };

            for law in &kb.kb.relational_cardinal_laws {
                if law.relation == "embeds" {
                    for e in self.embeds_with(law.embed_quals) {
                        if !check_guards(e.source, e.target, &law.guards) {
                            continue;
                        }
                        let u = cards.intern(CardKey::Func(e.source, law.func.clone()));
                        let v = cards.intern(CardKey::Func(e.target, law.func.clone()));
                        let reason = || embed_reason(e, law);
                        match law.direction.as_str() {
                            "source_le_target" => {
                                changed |= cards.add_edge(u, v, false, reason())?;
                            }
                            "target_le_source" => {
                                changed |= cards.add_edge(v, u, false, reason())?;
                            }
                            "eq" => {
                                changed |= cards.add_edge(u, v, false, reason())?;
                                changed |= cards.add_edge(v, u, false, reason())?;
                            }
                            _ => {}
                        }
                    }
                } else if law.relation == "surjects" {
                    for e in self.surjects_with(law.map_quals) {
                        if !check_guards(e.source, e.target, &law.guards) {
                            continue;
                        }
                        let u = cards.intern(CardKey::Func(e.source, law.func.clone()));
                        let v = cards.intern(CardKey::Func(e.target, law.func.clone()));
                        let reason = || surject_reason(e, law);
                        match law.direction.as_str() {
                            "target_le_source" => {
                                changed |= cards.add_edge(v, u, false, reason())?;
                            }
                            "source_le_target" => {
                                changed |= cards.add_edge(u, v, false, reason())?;
                            }
                            "eq" => {
                                changed |= cards.add_edge(u, v, false, reason())?;
                                changed |= cards.add_edge(v, u, false, reason())?;
                            }
                            _ => {}
                        }
                    }
                }
            }
            return Ok(changed);
        }

        // Minimal fallback for synthetic unit-test KBs without `relational_cardinal_laws`.
        for e in self.embeds_with(EmbedQuals::BARE) {
            for &(func, lean, lean_module) in &[
                ("size", "Cardinal.mk_le_of_injective hf.injective", ""),
                ("card", "TopologyByExample.Cardinals.card_le_of_injective hf.injective", ""),
                (
                    "weight",
                    "TopologyByExample.Cardinals.Standard.weight_le_of_embedding hf",
                    "TopologyByExample.Cardinals.StandardCompact",
                ),
                (
                    "character",
                    "TopologyByExample.Cardinals.Standard.character_le_inducing hf.isInducing",
                    "TopologyByExample.Cardinals.StandardSequentialFan",
                ),
                (
                    "tightness",
                    "TopologyByExample.Cardinals.tightness_le_of_isEmbedding hf",
                    "TopologyByExample.Cardinals.SparseTwin002",
                ),
            ] {
                let u = cards.intern(CardKey::Func(e.source, func.to_string()));
                let v = cards.intern(CardKey::Func(e.target, func.to_string()));
                changed |= cards.add_edge(
                    u,
                    v,
                    false,
                    CardReason::RelationalRule {
                        source: e.source,
                        target: e.target,
                        relation: "embeds".to_string(),
                        edge_embed_quals: e.quals_for(EmbedQuals::BARE),
                        edge_map_quals: MapQuals::CONTINUOUS,
                        req_embed_quals: EmbedQuals::BARE,
                        func: func.to_string(),
                        direction: "source_le_target".to_string(),
                        deriv: e.deriv.clone(),
                        guards: Vec::new(),
                        desc: format!("{func} is monotone under embedding"),
                        lean: lean.to_string(),
                        lean_module: lean_module.to_string(),
                    },
                )?;
            }
        }
        for e in self.surjects_with(MapQuals::CONTINUOUS) {
            for &(func, lean) in &[
                ("size", "Cardinal.mk_le_of_surjective hsurj"),
                ("card", "TopologyByExample.Cardinals.card_le_of_surjective hsurj"),
                ("density", "TopologyByExample.Cardinals.density_le_of_continuous_surjective hf hsurj"),
            ] {
                let ux = cards.intern(CardKey::Func(e.source, func.to_string()));
                let uy = cards.intern(CardKey::Func(e.target, func.to_string()));
                changed |= cards.add_edge(
                    uy,
                    ux,
                    false,
                    CardReason::RelationalRule {
                        source: e.source,
                        target: e.target,
                        relation: "surjects".to_string(),
                        edge_embed_quals: EmbedQuals::BARE,
                        edge_map_quals: e.quals_for(MapQuals::CONTINUOUS),
                        req_embed_quals: EmbedQuals::BARE,
                        func: func.to_string(),
                        direction: "target_le_source".to_string(),
                        deriv: e.deriv.clone(),
                        guards: Vec::new(),
                        desc: format!("{func} does not increase under continuous surjection"),
                        lean: lean.to_string(),
                        lean_module: String::new(),
                    },
                )?;
            }
        }

        Ok(changed)
    }
}
