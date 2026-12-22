//! Relational graph, qualifier lattice, upgrades, and transitive composition.
//!
//! Every edge asserts the existence of *one* map with all of the edge's qualifiers, and records how
//! that map is obtained. Two edges between the same spaces may come from different maps, so their
//! qualifiers are never merged. [`crate::proof`] replays the recorded derivation in Lean.

use crate::ast::{EmbedQuals, MapQuals};
use crate::cardinal::{CardConflict, CardKey, CardReason, CardinalGraph};
use std::collections::BTreeMap;
use std::sync::Arc;

/// Qualifiers of a relational edge.
pub trait Quals: Copy + PartialEq {
    fn entails(self, other: Self) -> bool;
}

impl Quals for EmbedQuals {
    fn entails(self, other: Self) -> bool {
        EmbedQuals::entails(self, other)
    }
}

impl Quals for MapQuals {
    fn entails(self, other: Self) -> bool {
        MapQuals::entails(self, other)
    }
}

/// A property or side condition of a space (by index in the KB) on which an edge depends.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash)]
pub enum EdgeGuard {
    Prop { space: usize, prop: usize },
    Cond { space: usize, cond: usize },
}

/// A known construction map. `lean` proves the edge's existential statement; with guards it is a
/// function taking them in order.
#[derive(Debug, Clone, PartialEq, Eq, Hash)]
pub struct StructuralMap {
    pub desc: String,
    pub lean: String,
    pub lean_module: String,
    pub guards: Vec<EdgeGuard>,
}

/// Where a homeomorphism `left ≃ₜ right` comes from.
#[derive(Debug, Clone, PartialEq, Eq, Hash)]
pub enum HomeoSource {
    /// Asserted by the query in this orientation.
    Assumed { left: usize, right: usize },
    /// A closed embedding with dense range is a homeomorphism onto its target.
    ClosedDense(Arc<EmbedEdge>),
}

/// How the map witnessing an edge is obtained.
#[derive(Debug, Clone, PartialEq, Eq, Hash)]
pub enum RelProvenance<Q> {
    QueryAssumption,
    /// The homeomorphism itself, or its inverse when `symm`.
    Homeo { of: HomeoSource, symm: bool },
    Structural(Arc<StructuralMap>),
    /// The same map, which is closed because its source is compact and its target Hausdorff.
    CompactToT2 { from: Arc<Edge<Q>>, compact: usize, t2: usize },
    /// `second ∘ first`.
    Composed { first: Arc<Edge<Q>>, second: Arc<Edge<Q>> },
}

#[derive(Debug, Clone, PartialEq, Eq, Hash)]
pub struct Edge<Q> {
    pub source: usize,
    pub target: usize,
    pub quals: Q,
    pub prov: RelProvenance<Q>,
}

pub type EmbedEdge = Edge<EmbedQuals>;
pub type SurjEdge = Edge<MapQuals>;

impl<Q> Edge<Q> {
    /// The space properties and conditions used in deriving this edge, without repetition.
    pub fn guards(&self) -> Vec<EdgeGuard> {
        let mut out = Vec::new();
        self.collect_guards(&mut out);
        out
    }

    fn collect_guards(&self, out: &mut Vec<EdgeGuard>) {
        let mut push = |g: EdgeGuard| {
            if !out.contains(&g) {
                out.push(g);
            }
        };
        match &self.prov {
            RelProvenance::QueryAssumption
            | RelProvenance::Homeo { of: HomeoSource::Assumed { .. }, .. } => {}
            RelProvenance::Homeo { of: HomeoSource::ClosedDense(e), .. } => e.collect_guards(out),
            RelProvenance::Structural(m) => m.guards.iter().copied().for_each(push),
            RelProvenance::CompactToT2 { from, compact, t2 } => {
                push(EdgeGuard::Prop { space: self.source, prop: *compact });
                push(EdgeGuard::Prop { space: self.target, prop: *t2 });
                from.collect_guards(out);
            }
            RelProvenance::Composed { first, second } => {
                first.collect_guards(out);
                second.collect_guards(out);
            }
        }
    }
}

/// An edge as used by one law: the edge and the qualifiers the law asks for.
#[derive(Debug, Clone, PartialEq, Eq, Hash)]
pub enum RelEdge {
    Embeds { edge: Arc<EmbedEdge>, req: EmbedQuals },
    Surjects { edge: Arc<SurjEdge>, req: MapQuals },
}

impl RelEdge {
    pub fn source(&self) -> usize {
        match self {
            Self::Embeds { edge, .. } => edge.source,
            Self::Surjects { edge, .. } => edge.source,
        }
    }

    pub fn target(&self) -> usize {
        match self {
            Self::Embeds { edge, .. } => edge.target,
            Self::Surjects { edge, .. } => edge.target,
        }
    }

    pub fn guards(&self) -> Vec<EdgeGuard> {
        match self {
            Self::Embeds { edge, .. } => edge.guards(),
            Self::Surjects { edge, .. } => edge.guards(),
        }
    }
}

/// Edges of one relation in the order they were found, so that asserted edges precede the edges
/// derived from them and iteration is deterministic.
#[derive(Debug, Clone)]
pub struct EdgeList<Q>(Vec<Arc<Edge<Q>>>);

impl<Q> Default for EdgeList<Q> {
    fn default() -> Self {
        Self(Vec::new())
    }
}

impl<Q: Quals> EdgeList<Q> {
    pub fn is_empty(&self) -> bool {
        self.0.is_empty()
    }

    pub fn iter(&self) -> std::slice::Iter<'_, Arc<Edge<Q>>> {
        self.0.iter()
    }

    /// The first edge `source -> target` whose qualifiers entail `quals`.
    pub fn find(&self, source: usize, target: usize, quals: Q) -> Option<&Arc<Edge<Q>>> {
        self.0
            .iter()
            .find(|e| e.source == source && e.target == target && e.quals.entails(quals))
    }

    /// Add an edge unless an existing one entails it.
    fn add(&mut self, source: usize, target: usize, quals: Q, prov: RelProvenance<Q>) -> bool {
        if self.find(source, target, quals).is_some() {
            return false;
        }
        self.0.push(Arc::new(Edge { source, target, quals, prov }));
        true
    }
}

#[derive(Clone, Default)]
pub struct RelationGraph {
    pub embeds: EdgeList<EmbedQuals>,
    pub surjects: EdgeList<MapQuals>,
    /// Both orientations of every homeomorphic pair. The source is absent for the canonical
    /// homeomorphisms of a cardinal power, whose invariance clauses are wired separately.
    pub homeos: BTreeMap<(usize, usize), Option<HomeoSource>>,
}

const ALL_EMBED: EmbedQuals = EmbedQuals { closed: true, open: true, dense: true };
const ALL_MAP: MapQuals = MapQuals {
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

impl RelationGraph {
    pub fn new() -> Self {
        Self::default()
    }

    pub fn add_embed(
        &mut self,
        source: usize,
        target: usize,
        quals: EmbedQuals,
        prov: RelProvenance<EmbedQuals>,
    ) -> bool {
        self.embeds.add(source, target, quals, prov)
    }

    pub fn add_surject(
        &mut self,
        source: usize,
        target: usize,
        quals: MapQuals,
        prov: RelProvenance<MapQuals>,
    ) -> bool {
        self.surjects.add(source, target, quals.close(), prov)
    }

    /// Record a homeomorphism `a ≃ₜ b` and the maps it gives in both directions.
    pub fn add_homeo(&mut self, a: usize, b: usize, of: HomeoSource) -> bool {
        let mut changed = false;
        for (s, t, symm) in [(a, b, false), (b, a, true)] {
            self.homeos.entry((s, t)).or_insert_with(|| {
                changed = true;
                Some(of.clone())
            });
            changed |= self.add_embed(s, t, ALL_EMBED, RelProvenance::Homeo { of: of.clone(), symm });
            changed |= self.add_surject(s, t, ALL_MAP, RelProvenance::Homeo { of: of.clone(), symm });
        }
        changed
    }

    /// Close under transitivity and property-driven upgrades:
    /// - `embeds(X, Y) ∧ compact(X) ∧ t2(Y) => closed embeds(X, Y)`
    /// - `embeds(X, Y)` closed and dense `=> homeo(X, Y)`
    /// - `surjects(X, Y) ∧ compact(X) ∧ t2(Y) => closed surjects(X, Y)` (and `perfect` if `t2(X)`)
    pub fn close_bits(
        &mut self,
        known_props: &[Vec<u64>],
        compact_pi: Option<usize>,
        t2_pi: Option<usize>,
    ) -> bool {
        if self.embeds.is_empty() && self.surjects.is_empty() {
            return false;
        }
        let has = |sid: usize, pi: usize| {
            known_props
                .get(sid)
                .is_some_and(|b| (b[pi / 64] >> (pi % 64)) & 1 != 0)
        };
        let compact_t2 = compact_pi.zip(t2_pi);
        let mut any = false;
        loop {
            let mut changed = false;

            for e in self.embeds.0.clone() {
                if let Some((compact, t2)) = compact_t2 {
                    if !e.quals.closed && has(e.source, compact) && has(e.target, t2) {
                        changed |= self.add_embed(
                            e.source,
                            e.target,
                            e.quals.union(EmbedQuals::CLOSED),
                            RelProvenance::CompactToT2 { from: e.clone(), compact, t2 },
                        );
                    }
                }
                if e.quals.closed && e.quals.dense && !self.homeos.contains_key(&(e.source, e.target)) {
                    changed |= self.add_homeo(e.source, e.target, HomeoSource::ClosedDense(e.clone()));
                }
            }

            if let Some((compact, t2)) = compact_t2 {
                for e in self.surjects.0.clone() {
                    if has(e.source, compact) && has(e.target, t2) {
                        let mut q = e.quals;
                        q.closed = true;
                        q.perfect |= has(e.source, t2);
                        changed |= self.add_surject(
                            e.source,
                            e.target,
                            q,
                            RelProvenance::CompactToT2 { from: e.clone(), compact, t2 },
                        );
                    }
                }
            }

            let embeds = self.embeds.0.clone();
            for first in &embeds {
                for second in &embeds {
                    if first.target == second.source && first.source != second.target {
                        changed |= self.add_embed(
                            first.source,
                            second.target,
                            first.quals.intersect(second.quals),
                            RelProvenance::Composed { first: first.clone(), second: second.clone() },
                        );
                    }
                }
            }

            let surjects = self.surjects.0.clone();
            for first in &surjects {
                for second in &surjects {
                    if first.target == second.source && first.source != second.target {
                        changed |= self.add_surject(
                            first.source,
                            second.target,
                            first.quals.compose(second.quals),
                            RelProvenance::Composed { first: first.clone(), second: second.clone() },
                        );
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

    /// Push the cardinal inequalities that `kb.kb.relational_cardinal_laws` give along all edges
    /// into `cards` (with a built-in fallback for minimal synthetic KBs).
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
                    for e in self.embeds.iter() {
                        if !e.quals.entails(law.embed_quals) || !check_guards(known_props, e.source, e.target, cl) {
                            continue;
                        }
                        let u = cards.intern(CardKey::Func(e.source, law.func.clone()));
                        let v = cards.intern(CardKey::Func(e.target, law.func.clone()));
                        let reason = || CardReason::RelationalRule {
                            edge: RelEdge::Embeds { edge: e.clone(), req: law.embed_quals },
                            func: law.func.clone(),
                            direction: law.direction.clone(),
                            guards: law.guards.clone(),
                            desc: law.desc.clone(),
                            lean: law.lean.clone(),
                            lean_module: law.lean_module.clone(),
                        };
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
                    for e in self.surjects.iter() {
                        if !e.quals.entails(law.map_quals) || !check_guards(known_props, e.source, e.target, cl) {
                            continue;
                        }
                        let u = cards.intern(CardKey::Func(e.source, law.func.clone()));
                        let v = cards.intern(CardKey::Func(e.target, law.func.clone()));
                        let reason = || CardReason::RelationalRule {
                            edge: RelEdge::Surjects { edge: e.clone(), req: law.map_quals.close() },
                            func: law.func.clone(),
                            direction: law.direction.clone(),
                            guards: law.guards.clone(),
                            desc: law.desc.clone(),
                            lean: law.lean.clone(),
                            lean_module: law.lean_module.clone(),
                        };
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
        // Minimal fallback for synthetic unit-test KBs without `relational_cardinal_laws`.
        for e in self.embeds.iter() {
            for &(func, lean, lean_module) in &[
                ("size", "Cardinal.mk_le_of_injective hf.injective", ""),
                ("card", "TopologyByExample.Cardinals.card_le_of_injective hf.injective", "TopologyByExample.Cardinals.MapMonotonicity"),
                (
                    "weight",
                    "TopologyByExample.Cardinals.Standard.weight_le_of_embedding hf",
                    "TopologyByExample.Cardinals.StandardCompact",
                ),
                ("character", "TopologyByExample.Cardinals.character_le_of_isEmbedding hf", "TopologyByExample.Cardinals.MapMonotonicity"),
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
                        edge: RelEdge::Embeds { edge: e.clone(), req: EmbedQuals::BARE },
                        func: func.to_string(),
                        direction: "source_le_target".to_string(),
                        guards: Vec::new(),
                        desc: format!("{func} is monotone under embedding"),
                        lean: lean.to_string(),
                        lean_module: lean_module.to_string(),
                    },
                )?;
            }
        }
        for e in self.surjects.iter() {
            for &(func, lean, lean_module) in &[
                ("size", "Cardinal.mk_le_of_surjective hsurj", ""),
                ("card", "TopologyByExample.Cardinals.card_le_of_surjective hsurj", "TopologyByExample.Cardinals.MapMonotonicity"),
                ("density", "TopologyByExample.Cardinals.density_le_of_continuous_surjective hf hsurj", "TopologyByExample.Cardinals.Operators"),
            ] {
                let ux = cards.intern(CardKey::Func(e.source, func.to_string()));
                let uy = cards.intern(CardKey::Func(e.target, func.to_string()));
                changed |= cards.add_edge(
                    uy,
                    ux,
                    false,
                    CardReason::RelationalRule {
                        edge: RelEdge::Surjects { edge: e.clone(), req: MapQuals::CONTINUOUS },
                        func: func.to_string(),
                        direction: "target_le_source".to_string(),
                        guards: Vec::new(),
                        desc: format!("{func} does not increase under continuous surjection"),
                        lean: lean.to_string(),
                        lean_module: lean_module.to_string(),
                    },
                )?;
            }
        }

        Ok(changed)
    }
}
