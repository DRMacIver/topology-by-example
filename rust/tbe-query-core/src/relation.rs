//! Relational graph, qualifier lattice, upgrades, and transitive composition.

use crate::ast::{EmbedQuals, MapQuals};
use crate::cardinal::{CardConflict, CardKey, CardReason, CardinalGraph};
use std::collections::{HashMap, HashSet};
use std::sync::Arc;

#[derive(Debug, Clone, PartialEq, Eq, Hash)]
pub enum RelProvenance {
    QueryAssumption,
    Reflexive,
    Concrete { id: String, lean: String, module: String },
    /// The map of a construction, such as a factor into a product: `lean` proves that it exists
    /// from the statements of `guards`.
    Structural { desc: String, lean: String, lean_module: String, guards: Vec<SpaceGuard> },
    Upgrade { desc: String, lean: String },
    Composed { via: usize },
}

impl RelProvenance {
    /// Whether the relation was given, rather than inferred from other edges by `close`.
    fn is_asserted(&self) -> bool {
        !matches!(self, Self::Upgrade { .. } | Self::Composed { .. })
    }

    fn derivation(&self) -> Option<Arc<MapDerivation>> {
        let Self::Structural { lean, lean_module, guards, .. } = self else { return None };
        Some(Arc::new(MapDerivation::Structural {
            lean: lean.clone(),
            lean_module: lean_module.clone(),
            guards: guards.clone(),
        }))
    }
}

/// A property or side condition of an interned space on which a derivation rests.
#[derive(Debug, Clone, PartialEq, Eq, Hash)]
pub struct SpaceGuard {
    pub space: usize,
    pub name: String,
    pub is_condition: bool,
}

/// How a homeomorphism `left ≃ₜ right` is known.
#[derive(Debug, Clone, PartialEq, Eq, Hash)]
pub enum HomeoOrigin {
    Assumed { left: usize, right: usize },
    /// The embedding is closed and dense, hence onto.
    ClosedDense(Arc<EmbedEdge>),
    /// A canonical homeomorphism of a power, whose uses carry their own proofs.
    Canonical,
}

impl HomeoOrigin {
    pub fn guards(&self) -> Vec<SpaceGuard> {
        let Self::ClosedDense(edge) = self else { return Vec::new() };
        let mut out = derivation_guards(&edge.parts);
        if edge.quals_for(CLOSED_DENSE).1 {
            out.extend(COMPACT_TO_T2_GUARDS.iter().map(|&(role, prop)| SpaceGuard {
                space: if role == "source" { edge.source } else { edge.target },
                name: prop.to_string(),
                is_condition: false,
            }));
        }
        out
    }
}

/// How a map that the query does not state is obtained.
#[derive(Debug, Clone, PartialEq, Eq, Hash)]
pub enum MapDerivation {
    /// A homeomorphism, or its inverse if `symm`, seen as a map. It has every qualifier.
    Homeo { origin: HomeoOrigin, symm: bool },
    /// See `RelProvenance::Structural`.
    Structural { lean: String, lean_module: String, guards: Vec<SpaceGuard> },
}

/// What the derivations of `parts` rest on, besides the relations stated in the query.
pub fn derivation_guards(parts: &[GivenMap]) -> Vec<SpaceGuard> {
    parts
        .iter()
        .filter_map(|p| p.derivation.as_deref())
        .flat_map(|d| match d {
            MapDerivation::Homeo { origin, .. } => origin.guards(),
            MapDerivation::Structural { guards, .. } => guards.clone(),
        })
        .collect()
}

pub const CLOSED_DENSE: EmbedQuals = EmbedQuals { closed: true, open: false, dense: true };

/// One of the given maps whose composite an edge describes, with the qualifiers it was given with.
#[derive(Debug, Clone, PartialEq, Eq, Hash)]
pub struct GivenMap {
    pub source: usize,
    pub target: usize,
    pub embed_quals: EmbedQuals,
    pub map_quals: MapQuals,
    /// `None` if the query states the map.
    pub derivation: Option<Arc<MapDerivation>>,
}

impl GivenMap {
    pub fn is_homeo(&self) -> bool {
        matches!(self.derivation.as_deref(), Some(MapDerivation::Homeo { .. }))
    }
}

/// Whether `parts` is a single homeomorphism, of which any qualifiers can be stated.
fn is_homeo(parts: &[GivenMap]) -> bool {
    matches!(parts, [p] if p.is_homeo())
}

/// One embedding `source ↪ target`: `quals` all hold of a single map.
#[derive(Debug, Clone, PartialEq, Eq, Hash)]
pub struct EmbedEdge {
    pub source: usize,
    pub target: usize,
    /// Everything known about the edge, including qualifiers inferred by `close`.
    pub quals: EmbedQuals,
    pub prov: RelProvenance,
    /// Qualifiers that a proof can state: those the map was given with, or those that a composite
    /// takes from the given maps in `parts`. `None` if the map was inferred in another way.
    pub asserted: Option<EmbedQuals>,
    /// The given maps of which this one is the composite, first applied first.
    pub parts: Vec<GivenMap>,
    /// The source is known compact and the target Hausdorff, and `quals` uses that the map is closed.
    pub compact_to_t2: bool,
}

impl EmbedEdge {
    /// Qualifiers to state in a proof step that needs `req`, and whether the step must
    /// derive closedness from `COMPACT_TO_T2_GUARDS`.
    pub fn quals_for(&self, req: EmbedQuals) -> (EmbedQuals, bool) {
        if is_homeo(&self.parts) {
            return (req, false);
        }
        if let Some(q) = self.asserted {
            if q.entails(req) {
                return (q, false);
            }
            if self.compact_to_t2 && q.union(EmbedQuals::CLOSED).entails(req) {
                return (q, true);
            }
        }
        (self.quals, false)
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
    /// Qualifiers that a proof can state: those the map was given with, or those that a composite
    /// takes from the given maps in `parts`. `None` if the map was inferred in another way.
    pub asserted: Option<MapQuals>,
    /// The given maps of which this one is the composite, first applied first.
    pub parts: Vec<GivenMap>,
    /// The source is known compact and the target Hausdorff, and `quals` uses that the map is closed.
    pub compact_to_t2: bool,
}

impl SurjEdge {
    /// Qualifiers to state in a proof step that needs `req`, and whether the step must
    /// derive closedness from `COMPACT_TO_T2_GUARDS`.
    pub fn quals_for(&self, req: MapQuals) -> (MapQuals, bool) {
        if is_homeo(&self.parts) {
            return (req, false);
        }
        if let Some(q) = self.asserted {
            if q.entails(req) {
                return (q, false);
            }
            let closed = MapQuals { closed: true, ..MapQuals::CONTINUOUS };
            if self.compact_to_t2 && q.union(closed).entails(req) {
                return (q, true);
            }
        }
        (self.quals, false)
    }
}

impl SurjEdge {
    /// The qualifiers which a proof can carry over to a composite of this map.
    fn composable(&self) -> Option<MapQuals> {
        if is_homeo(&self.parts) {
            return Some(MapQuals { open: true, closed: true, ..MapQuals::CONTINUOUS }.close());
        }
        self.asserted.map(MapQuals::stated_topological)
    }
}

/// Hypotheses under which a continuous map is closed.
const COMPACT_TO_T2_GUARDS: [(&str, &str); 2] = [("source", "compact"), ("target", "t2")];

/// Guards of a proof step, with those that justify closedness appended when it is derived.
pub fn step_guards(
    guards: &[(String, String, bool)],
    derive_closed: bool,
) -> Vec<(String, String, bool)> {
    let mut out = guards.to_vec();
    if derive_closed {
        for (role, prop) in COMPACT_TO_T2_GUARDS {
            let guard = (role.to_string(), prop.to_string(), true);
            if !out.contains(&guard) {
                out.push(guard);
            }
        }
    }
    out
}

/// Relations between spaces, keyed by `(source, target)`.
///
/// `embeds` and `surjects` are existential, so two relations on one pair may be witnessed by
/// different maps. Each pair therefore holds a list of edges, one per known qualifier set, and
/// qualifiers of different edges are never combined: a rule needing several qualifiers must find
/// them on one edge (`find_embed` / `find_surject`). An upgrade that applies to every map adds a
/// strengthened edge that remembers how its map was given. Lookups prefer edges that a proof can
/// state directly, and visit edges in a fixed order so that proofs do not vary between runs.
#[derive(Clone, Default)]
pub struct RelationGraph {
    pub embeds: HashMap<(usize, usize), Vec<EmbedEdge>>,
    pub surjects: HashMap<(usize, usize), Vec<SurjEdge>>,
    pub homeos: HashMap<(usize, usize), HomeoOrigin>,
}

fn first_embed(edges: &[EmbedEdge], quals: EmbedQuals) -> Option<&EmbedEdge> {
    edges.iter().filter(|e| e.quals.entails(quals)).min_by_key(|e| {
        let rank = match e.asserted {
            Some(q) if q.entails(quals) => 0,
            Some(_) => 1,
            None => 2,
        };
        (rank, e.parts.len())
    })
}

fn first_surject(edges: &[SurjEdge], quals: MapQuals) -> Option<&SurjEdge> {
    edges.iter().filter(|e| e.quals.entails(quals)).min_by_key(|e| {
        let rank = match e.asserted {
            Some(q) if q.entails(quals) => 0,
            Some(_) => 1,
            None => 2,
        };
        (rank, e.parts.len())
    })
}

fn composite_parts(stated: bool, first: &[GivenMap], second: &[GivenMap]) -> Vec<GivenMap> {
    if stated {
        first.iter().chain(second).cloned().collect()
    } else {
        Vec::new()
    }
}

impl RelationGraph {
    pub fn new() -> Self {
        Self::default()
    }

    /// Record that some single embedding `source ↪ target` has all of `quals`.
    /// Returns `false` if one known map already entails them.
    pub fn add_embed(&mut self, source: usize, target: usize, quals: EmbedQuals, prov: RelProvenance) -> bool {
        let given = prov.is_asserted();
        self.push_embed(EmbedEdge {
            source,
            target,
            quals,
            asserted: given.then_some(quals),
            parts: if given {
                vec![GivenMap {
                    source,
                    target,
                    embed_quals: quals,
                    map_quals: MapQuals::CONTINUOUS,
                    derivation: prov.derivation(),
                }]
            } else {
                Vec::new()
            },
            compact_to_t2: false,
            prov,
        })
    }

    /// Add an edge unless a known one entails it and can be stated as strongly in a proof.
    fn push_embed(&mut self, edge: EmbedEdge) -> bool {
        let edges = self.embeds.entry((edge.source, edge.target)).or_default();
        if edges.iter().any(|e| {
            e.quals.entails(edge.quals)
                && edge.asserted.is_none_or(|new| e.asserted.is_some_and(|old| old.entails(new)))
        }) {
            return false;
        }
        edges.push(edge);
        true
    }

    /// Record that some single continuous surjection `source ↠ target` has all of `quals`.
    /// Returns `false` if one known map already entails them.
    pub fn add_surject(&mut self, source: usize, target: usize, quals: MapQuals, prov: RelProvenance) -> bool {
        let quals = quals.close();
        let given = prov.is_asserted();
        self.push_surject(SurjEdge {
            source,
            target,
            quals,
            asserted: given.then_some(quals),
            parts: if given {
                vec![GivenMap {
                    source,
                    target,
                    embed_quals: EmbedQuals::BARE,
                    map_quals: quals,
                    derivation: prov.derivation(),
                }]
            } else {
                Vec::new()
            },
            compact_to_t2: false,
            prov,
        })
    }

    /// Add an edge unless a known one entails it and can be stated as strongly in a proof.
    fn push_surject(&mut self, edge: SurjEdge) -> bool {
        let edges = self.surjects.entry((edge.source, edge.target)).or_default();
        if edges.iter().any(|e| {
            e.quals.entails(edge.quals)
                && edge.asserted.is_none_or(|new| e.asserted.is_some_and(|old| old.entails(new)))
        }) {
            return false;
        }
        edges.push(edge);
        true
    }

    /// Strengthen the embedding `e`: it is closed since its source is compact and its target T₂.
    fn upgrade_compact_embed(&mut self, e: &EmbedEdge) -> bool {
        self.push_embed(EmbedEdge {
            quals: e.quals.union(EmbedQuals::CLOSED),
            compact_to_t2: true,
            prov: RelProvenance::Upgrade {
                desc: "embedding from compact space into Hausdorff space is closed".to_string(),
                lean: "Continuous.isClosedEmbedding".to_string(),
            },
            ..e.clone()
        })
    }

    /// Strengthen the surjection `e`: it is closed (perfect if its source is T₂) since its source
    /// is compact and its target T₂.
    fn upgrade_compact_surject(&mut self, e: &SurjEdge, source_t2: bool) -> bool {
        self.push_surject(SurjEdge {
            quals: e.quals.union(MapQuals { closed: true, perfect: source_t2, ..MapQuals::CONTINUOUS }),
            compact_to_t2: true,
            prov: RelProvenance::Upgrade {
                desc: "continuous surjection from compact space onto Hausdorff space is closed".to_string(),
                lean: "Continuous.isClosedMap".to_string(),
            },
            ..e.clone()
        })
    }

    /// The first known embedding `source ↪ target` that by itself entails `quals`.
    pub fn find_embed(&self, source: usize, target: usize, quals: EmbedQuals) -> Option<&EmbedEdge> {
        first_embed(self.embeds.get(&(source, target))?, quals)
    }

    /// The first known surjection `source ↠ target` that by itself entails `quals`.
    pub fn find_surject(&self, source: usize, target: usize, quals: MapQuals) -> Option<&SurjEdge> {
        first_surject(self.surjects.get(&(source, target))?, quals)
    }

    /// For each pair with a single embedding entailing `quals`, the best such edge: given maps
    /// first, then composites of increasing length, then maps inferred in other ways.
    pub fn embeds_with(&self, quals: EmbedQuals) -> Vec<&EmbedEdge> {
        let mut out: Vec<_> = self.embeds.values().filter_map(|edges| first_embed(edges, quals)).collect();
        out.sort_by_key(|e| (e.parts.is_empty(), e.parts.len(), e.source, e.target));
        out
    }

    /// For each pair with a single surjection entailing `quals`, the best such edge, ordered as in
    /// `embeds_with`.
    pub fn surjects_with(&self, quals: MapQuals) -> Vec<&SurjEdge> {
        let mut out: Vec<_> = self.surjects.values().filter_map(|edges| first_surject(edges, quals)).collect();
        out.sort_by_key(|e| (e.parts.is_empty(), e.parts.len(), e.source, e.target));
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
        let asserted = e1.asserted.zip(e2.asserted).map(|(f, g)| f.intersect(g));
        self.push_embed(EmbedEdge {
            source: e1.source,
            target: e2.target,
            quals: e1.quals.intersect(e2.quals),
            prov: RelProvenance::Composed { via: e1.target },
            asserted,
            parts: composite_parts(asserted.is_some(), &e1.parts, &e2.parts),
            compact_to_t2: false,
        })
    }

    /// Add the composite of `e1` followed by `e2`.
    fn compose_surjects(&mut self, e1: &SurjEdge, e2: &SurjEdge) -> bool {
        let asserted = e1.composable().zip(e2.composable()).map(|(f, g)| f.then(g));
        self.push_surject(SurjEdge {
            source: e1.source,
            target: e2.target,
            quals: e1.quals.then(e2.quals),
            prov: RelProvenance::Composed { via: e1.target },
            asserted,
            parts: composite_parts(asserted.is_some(), &e1.parts, &e2.parts),
            compact_to_t2: false,
        })
    }

    pub fn add_homeo(&mut self, a: usize, b: usize, prov: RelProvenance, origin: HomeoOrigin) -> bool {
        let mut changed = false;
        let embed_quals = EmbedQuals { closed: true, open: true, dense: true };
        let map_quals = MapQuals {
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
        for (source, target, symm) in [(a, b, false), (b, a, true)] {
            if !self.homeos.contains_key(&(source, target)) {
                self.homeos.insert((source, target), origin.clone());
                changed = true;
            }
            let parts = vec![GivenMap {
                source,
                target,
                embed_quals,
                map_quals,
                derivation: Some(Arc::new(MapDerivation::Homeo { origin: origin.clone(), symm })),
            }];
            changed |= self.push_embed(EmbedEdge {
                source,
                target,
                quals: embed_quals,
                prov: prov.clone(),
                asserted: Some(embed_quals),
                parts: parts.clone(),
                compact_to_t2: false,
            });
            changed |= self.push_surject(SurjEdge {
                source,
                target,
                quals: map_quals,
                prov: prov.clone(),
                asserted: Some(map_quals),
                parts,
                compact_to_t2: false,
            });
        }
        changed
    }

    /// Close under transitivity and property-driven upgrades:
    /// - `embeds(X, Y) ∧ compact(X) ∧ t2(Y) => closed embeds(X, Y)`
    /// - `closed(X, Y) ∧ dense(X, Y) => homeo(X, Y)`
    /// - `surjects(X, Y) ∧ compact(X) ∧ t2(Y) => closed surjects(X, Y)` (and `perfect` if `t2(X)`)
    /// Bitset variant of `close`: checks `compact` / `t2` via O(1) bit tests and short-circuits
    /// immediately when no embedding or surjection edges exist.
    pub fn close_bits(
        &mut self,
        known_props: &[Vec<u64>],
        compact_pi: Option<usize>,
        t2_pi: Option<usize>,
    ) -> bool {
        if self.embeds.is_empty() && self.surjects.is_empty() {
            return false;
        }
        #[inline]
        fn has_opt(known: &[Vec<u64>], sid: usize, pi: Option<usize>) -> bool {
            let Some(pi) = pi else { return false };
            known
                .get(sid)
                .is_some_and(|b| (b[pi / 64] >> (pi % 64)) & 1 != 0)
        }
        let mut any = false;
        loop {
            let mut changed = false;

            if !self.embeds.is_empty() {
                let embed_list: Vec<EmbedEdge> = self.embed_list();
                for e in &embed_list {
                    if !e.quals.closed
                        && has_opt(known_props, e.source, compact_pi)
                        && has_opt(known_props, e.target, t2_pi)
                    {
                        changed |= self.upgrade_compact_embed(e);
                    }
                    if e.quals.closed && e.quals.dense && !self.homeos.contains_key(&(e.source, e.target)) {
                        changed |= self.add_homeo(
                            e.source,
                            e.target,
                            RelProvenance::Upgrade {
                                desc: "closed dense embedding is a homeomorphism".to_string(),
                                lean: "IsClosedEmbedding.homeomorphOfDenseRange".to_string(),
                            },
                            HomeoOrigin::ClosedDense(Arc::new(e.clone())),
                        );
                    }
                }
            }

            if !self.surjects.is_empty() {
                let surj_list: Vec<SurjEdge> = self.surject_list();
                for e in &surj_list {
                    if has_opt(known_props, e.source, compact_pi)
                        && has_opt(known_props, e.target, t2_pi)
                    {
                        let source_t2 = has_opt(known_props, e.source, t2_pi);
                        changed |= self.upgrade_compact_surject(e, source_t2);
                    }
                }
            }

            if self.embeds.len() >= 2 {
                let embeds_now: Vec<EmbedEdge> = self.embed_list();
                for e1 in &embeds_now {
                    for e2 in &embeds_now {
                        if e1.target == e2.source && e1.source != e2.target {
                            changed |= self.compose_embeds(e1, e2);
                        }
                    }
                }
            }

            if self.surjects.len() >= 2 {
                let surjs_now: Vec<SurjEdge> = self.surject_list();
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
                        let (stated, derive_closed) = e.quals_for(law.embed_quals);
                        let reason = || CardReason::RelationalRule {
                            source: e.source,
                            target: e.target,
                            relation: "embeds".to_string(),
                            edge_embed_quals: stated,
                            edge_map_quals: MapQuals::CONTINUOUS,
                            req_embed_quals: law.embed_quals,
                            func: law.func.clone(),
                            direction: law.direction.clone(),
                            parts: e.parts.clone(),
                            guards: step_guards(&law.guards, derive_closed),
                            derive_closed,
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
                    for e in self.surjects_with(law.map_quals) {
                        if !check_guards(known_props, e.source, e.target, cl) {
                            continue;
                        }
                        let u = cards.intern(CardKey::Func(e.source, law.func.clone()));
                        let v = cards.intern(CardKey::Func(e.target, law.func.clone()));
                        let (stated, derive_closed) = e.quals_for(law.map_quals);
                        let reason = || CardReason::RelationalRule {
                            source: e.source,
                            target: e.target,
                            relation: "surjects".to_string(),
                            edge_embed_quals: EmbedQuals::BARE,
                            edge_map_quals: stated,
                            req_embed_quals: EmbedQuals::BARE,
                            func: law.func.clone(),
                            direction: law.direction.clone(),
                            parts: e.parts.clone(),
                            guards: step_guards(&law.guards, derive_closed),
                            derive_closed,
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
        self.propagate_cardinals(cards, &[], kb)
    }

    pub fn close(&mut self, known_props: &[HashSet<String>]) -> bool {
        let mut any = false;
        loop {
            let mut changed = false;

            // Property-driven upgrades on embeddings
            let embed_list: Vec<EmbedEdge> = self.embed_list();
            for e in &embed_list {
                let s_props = known_props.get(e.source);
                let t_props = known_props.get(e.target);
                if !e.quals.closed
                    && s_props.is_some_and(|p| p.contains("compact"))
                    && t_props.is_some_and(|p| p.contains("t2"))
                {
                    changed |= self.upgrade_compact_embed(e);
                }
                if e.quals.closed && e.quals.dense && !self.homeos.contains_key(&(e.source, e.target)) {
                    changed |= self.add_homeo(
                        e.source,
                        e.target,
                        RelProvenance::Upgrade {
                            desc: "closed dense embedding is a homeomorphism".to_string(),
                            lean: "IsClosedEmbedding.homeomorphOfDenseRange".to_string(),
                        },
                        HomeoOrigin::ClosedDense(Arc::new(e.clone())),
                    );
                }
            }

            // Property-driven upgrades on surjections
            let surj_list: Vec<SurjEdge> = self.surject_list();
            for e in &surj_list {
                let s_props = known_props.get(e.source);
                let t_props = known_props.get(e.target);
                if s_props.is_some_and(|p| p.contains("compact"))
                    && t_props.is_some_and(|p| p.contains("t2"))
                {
                    let source_t2 = s_props.is_some_and(|p| p.contains("t2"));
                    changed |= self.upgrade_compact_surject(e, source_t2);
                }
            }

            // Transitive composition of embeddings
            let embeds_now: Vec<EmbedEdge> = self.embed_list();
            for e1 in &embeds_now {
                for e2 in &embeds_now {
                    if e1.target == e2.source && e1.source != e2.target {
                        changed |= self.compose_embeds(e1, e2);
                    }
                }
            }

            // Transitive composition of surjections
            let surjs_now: Vec<SurjEdge> = self.surject_list();
            for e1 in &surjs_now {
                for e2 in &surjs_now {
                    if e1.target == e2.source && e1.source != e2.target {
                        changed |= self.compose_surjects(e1, e2);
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
                        let (stated, derive_closed) = e.quals_for(law.embed_quals);
                        let reason = || CardReason::RelationalRule {
                            source: e.source,
                            target: e.target,
                            relation: "embeds".to_string(),
                            edge_embed_quals: stated,
                            edge_map_quals: MapQuals::CONTINUOUS,
                            req_embed_quals: law.embed_quals,
                            func: law.func.clone(),
                            direction: law.direction.clone(),
                            parts: e.parts.clone(),
                            guards: step_guards(&law.guards, derive_closed),
                            derive_closed,
                            desc: law.desc.clone(),
                            lean: law.lean.clone(),
                            lean_module: law.lean_module.clone(),
                        };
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
                        let (stated, derive_closed) = e.quals_for(law.map_quals);
                        let reason = || CardReason::RelationalRule {
                            source: e.source,
                            target: e.target,
                            relation: "surjects".to_string(),
                            edge_embed_quals: EmbedQuals::BARE,
                            edge_map_quals: stated,
                            req_embed_quals: EmbedQuals::BARE,
                            func: law.func.clone(),
                            direction: law.direction.clone(),
                            parts: e.parts.clone(),
                            guards: step_guards(&law.guards, derive_closed),
                            derive_closed,
                            desc: law.desc.clone(),
                            lean: law.lean.clone(),
                            lean_module: law.lean_module.clone(),
                        };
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
                ("character", "TopologyByExample.Cardinals.character_le_of_isEmbedding hf", ""),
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
                        edge_embed_quals: e.quals_for(EmbedQuals::BARE).0,
                        edge_map_quals: MapQuals::CONTINUOUS,
                        req_embed_quals: EmbedQuals::BARE,
                        func: func.to_string(),
                        direction: "source_le_target".to_string(),
                        parts: e.parts.clone(),
                        guards: Vec::new(),
                        derive_closed: false,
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
                        edge_map_quals: e.quals_for(MapQuals::CONTINUOUS).0,
                        req_embed_quals: EmbedQuals::BARE,
                        func: func.to_string(),
                        direction: "target_le_source".to_string(),
                        parts: e.parts.clone(),
                        guards: Vec::new(),
                        derive_closed: false,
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
