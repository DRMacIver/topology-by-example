//! Relational graph, qualifier lattice, upgrades, and transitive composition.

use crate::ast::{EmbedQuals, MapQuals};
use crate::cardinal::{CardConflict, CardKey, CardReason, CardinalGraph};
use std::collections::{HashMap, HashSet};

#[derive(Debug, Clone, PartialEq, Eq, Hash)]
pub enum RelProvenance {
    QueryAssumption,
    Reflexive,
    Concrete { id: String, lean: String, module: String },
    Structural { desc: String, lean: String },
    Upgrade { desc: String, lean: String },
    Composed { via: usize },
}

/// One embedding `source ↪ target`: `quals` all hold of a single map.
#[derive(Debug, Clone)]
pub struct EmbedEdge {
    pub source: usize,
    pub target: usize,
    pub quals: EmbedQuals,
    pub prov: RelProvenance,
}

/// One continuous surjection `source ↠ target`: `quals` all hold of a single map.
#[derive(Debug, Clone)]
pub struct SurjEdge {
    pub source: usize,
    pub target: usize,
    pub quals: MapQuals,
    pub prov: RelProvenance,
}

/// Relations between spaces, keyed by `(source, target)`.
///
/// `embeds` and `surjects` are existential, so two relations on one pair may be witnessed by
/// different maps. Each pair therefore holds a list of edges, one per known qualifier set, and
/// qualifiers of different edges are never combined: a rule needing several qualifiers must find
/// them on one edge (`find_embed` / `find_surject`). An upgrade that applies to every map adds a
/// strengthened edge after the one it came from, so the first edge entailing a requirement is the
/// one closest to the original assertions.
#[derive(Clone, Default)]
pub struct RelationGraph {
    pub embeds: HashMap<(usize, usize), Vec<EmbedEdge>>,
    pub surjects: HashMap<(usize, usize), Vec<SurjEdge>>,
    pub homeos: HashSet<(usize, usize)>,
}

fn first_embed(edges: &[EmbedEdge], quals: EmbedQuals) -> Option<&EmbedEdge> {
    edges.iter().find(|e| e.quals.entails(quals))
}

fn first_surject(edges: &[SurjEdge], quals: MapQuals) -> Option<&SurjEdge> {
    edges.iter().find(|e| e.quals.entails(quals))
}

impl RelationGraph {
    pub fn new() -> Self {
        Self::default()
    }

    /// Record that some single embedding `source ↪ target` has all of `quals`.
    /// Returns `false` if one known map already entails them.
    pub fn add_embed(&mut self, source: usize, target: usize, quals: EmbedQuals, prov: RelProvenance) -> bool {
        if self.find_embed(source, target, quals).is_some() {
            return false;
        }
        self.embeds.entry((source, target)).or_default().push(EmbedEdge {
            source,
            target,
            quals,
            prov,
        });
        true
    }

    /// Record that some single continuous surjection `source ↠ target` has all of `quals`.
    /// Returns `false` if one known map already entails them.
    pub fn add_surject(&mut self, source: usize, target: usize, quals: MapQuals, prov: RelProvenance) -> bool {
        let quals = quals.close();
        if self.find_surject(source, target, quals).is_some() {
            return false;
        }
        self.surjects.entry((source, target)).or_default().push(SurjEdge {
            source,
            target,
            quals,
            prov,
        });
        true
    }

    /// The first known embedding `source ↪ target` that by itself entails `quals`.
    pub fn find_embed(&self, source: usize, target: usize, quals: EmbedQuals) -> Option<&EmbedEdge> {
        first_embed(self.embeds.get(&(source, target))?, quals)
    }

    /// The first known surjection `source ↠ target` that by itself entails `quals`.
    pub fn find_surject(&self, source: usize, target: usize, quals: MapQuals) -> Option<&SurjEdge> {
        first_surject(self.surjects.get(&(source, target))?, quals)
    }

    /// For each pair with a single embedding entailing `quals`, the first such edge.
    pub fn embeds_with(&self, quals: EmbedQuals) -> impl Iterator<Item = &EmbedEdge> {
        self.embeds.values().filter_map(move |edges| first_embed(edges, quals))
    }

    /// For each pair with a single surjection entailing `quals`, the first such edge.
    pub fn surjects_with(&self, quals: MapQuals) -> impl Iterator<Item = &SurjEdge> {
        self.surjects.values().filter_map(move |edges| first_surject(edges, quals))
    }

    pub fn add_homeo(&mut self, a: usize, b: usize, prov: RelProvenance) -> bool {
        let mut changed = false;
        if self.homeos.insert((a, b)) {
            changed = true;
        }
        if self.homeos.insert((b, a)) {
            changed = true;
        }
        let all_embed = EmbedQuals {
            closed: true,
            open: true,
            dense: true,
        };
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
        changed |= self.add_embed(a, b, all_embed, prov.clone());
        changed |= self.add_embed(b, a, all_embed, prov.clone());
        changed |= self.add_surject(a, b, all_map, prov.clone());
        changed |= self.add_surject(b, a, all_map, prov);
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
                let embed_list: Vec<EmbedEdge> = self.embeds.values().flatten().cloned().collect();
                for e in &embed_list {
                    if !e.quals.closed
                        && has_opt(known_props, e.source, compact_pi)
                        && has_opt(known_props, e.target, t2_pi)
                    {
                        changed |= self.add_embed(
                            e.source,
                            e.target,
                            e.quals.union(EmbedQuals::CLOSED),
                            RelProvenance::Upgrade {
                                desc: "embedding from compact space into Hausdorff space is closed".to_string(),
                                lean: "Continuous.isClosedEmbedding".to_string(),
                            },
                        );
                    }
                    if e.quals.closed && e.quals.dense && !self.homeos.contains(&(e.source, e.target)) {
                        changed |= self.add_homeo(
                            e.source,
                            e.target,
                            RelProvenance::Upgrade {
                                desc: "closed dense embedding is a homeomorphism".to_string(),
                                lean: "IsClosedEmbedding.homeomorphOfDenseRange".to_string(),
                            },
                        );
                    }
                }
            }

            if !self.surjects.is_empty() {
                let surj_list: Vec<SurjEdge> = self.surjects.values().flatten().cloned().collect();
                for e in &surj_list {
                    if has_opt(known_props, e.source, compact_pi)
                        && has_opt(known_props, e.target, t2_pi)
                    {
                        let mut q = e.quals;
                        q.closed = true;
                        if has_opt(known_props, e.source, t2_pi) {
                            q.perfect = true;
                        }
                        changed |= self.add_surject(
                            e.source,
                            e.target,
                            q,
                            RelProvenance::Upgrade {
                                desc: "continuous surjection from compact space onto Hausdorff space is closed".to_string(),
                                lean: "Continuous.isClosedMap".to_string(),
                            },
                        );
                    }
                }
            }

            if self.embeds.len() >= 2 {
                let embeds_now: Vec<EmbedEdge> = self.embeds.values().flatten().cloned().collect();
                for e1 in &embeds_now {
                    for e2 in &embeds_now {
                        if e1.target == e2.source && e1.source != e2.target {
                            let q = e1.quals.intersect(e2.quals);
                            changed |= self.add_embed(
                                e1.source,
                                e2.target,
                                q,
                                RelProvenance::Composed { via: e1.target },
                            );
                        }
                    }
                }
            }

            if self.surjects.len() >= 2 {
                let surjs_now: Vec<SurjEdge> = self.surjects.values().flatten().cloned().collect();
                for e1 in &surjs_now {
                    for e2 in &surjs_now {
                        if e1.target == e2.source && e1.source != e2.target {
                            let q = MapQuals {
                                open: e1.quals.open && e2.quals.open,
                                closed: e1.quals.closed && e2.quals.closed,
                                quotient: e1.quals.quotient && e2.quals.quotient,
                                perfect: e1.quals.perfect && e2.quals.perfect,
                                proper: e1.quals.proper && e2.quals.proper,
                                monotone: e1.quals.monotone && e2.quals.monotone,
                                cell_like: e1.quals.cell_like && e2.quals.cell_like,
                                light: e1.quals.light && e2.quals.light,
                                finite_to_one: e1.quals.finite_to_one && e2.quals.finite_to_one,
                            }
                            .close();
                            changed |= self.add_surject(
                                e1.source,
                                e2.target,
                                q,
                                RelProvenance::Composed { via: e1.target },
                            );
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
                        let reason = || CardReason::RelationalRule {
                            source: e.source,
                            target: e.target,
                            relation: "embeds".to_string(),
                            edge_embed_quals: e.quals,
                            edge_map_quals: MapQuals::CONTINUOUS,
                            req_embed_quals: law.embed_quals,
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
                    for e in self.surjects_with(law.map_quals) {
                        if !check_guards(known_props, e.source, e.target, cl) {
                            continue;
                        }
                        let u = cards.intern(CardKey::Func(e.source, law.func.clone()));
                        let v = cards.intern(CardKey::Func(e.target, law.func.clone()));
                        let reason = || CardReason::RelationalRule {
                            source: e.source,
                            target: e.target,
                            relation: "surjects".to_string(),
                            edge_embed_quals: EmbedQuals::BARE,
                            edge_map_quals: e.quals,
                            req_embed_quals: EmbedQuals::BARE,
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
        self.propagate_cardinals(cards, &[], kb)
    }

    pub fn close(&mut self, known_props: &[HashSet<String>]) -> bool {
        let mut any = false;
        loop {
            let mut changed = false;

            // Property-driven upgrades on embeddings
            let embed_list: Vec<EmbedEdge> = self.embeds.values().flatten().cloned().collect();
            for e in &embed_list {
                let s_props = known_props.get(e.source);
                let t_props = known_props.get(e.target);
                if !e.quals.closed
                    && s_props.is_some_and(|p| p.contains("compact"))
                    && t_props.is_some_and(|p| p.contains("t2"))
                {
                    changed |= self.add_embed(
                        e.source,
                        e.target,
                        e.quals.union(EmbedQuals::CLOSED),
                        RelProvenance::Upgrade {
                            desc: "embedding from compact space into Hausdorff space is closed".to_string(),
                            lean: "Continuous.isClosedEmbedding".to_string(),
                        },
                    );
                }
                if e.quals.closed && e.quals.dense && !self.homeos.contains(&(e.source, e.target)) {
                    changed |= self.add_homeo(
                        e.source,
                        e.target,
                        RelProvenance::Upgrade {
                            desc: "closed dense embedding is a homeomorphism".to_string(),
                            lean: "IsClosedEmbedding.homeomorphOfDenseRange".to_string(),
                        },
                    );
                }
            }

            // Property-driven upgrades on surjections
            let surj_list: Vec<SurjEdge> = self.surjects.values().flatten().cloned().collect();
            for e in &surj_list {
                let s_props = known_props.get(e.source);
                let t_props = known_props.get(e.target);
                if s_props.is_some_and(|p| p.contains("compact"))
                    && t_props.is_some_and(|p| p.contains("t2"))
                {
                    let mut q = e.quals;
                    q.closed = true;
                    if s_props.is_some_and(|p| p.contains("t2")) {
                        q.perfect = true;
                    }
                    changed |= self.add_surject(
                        e.source,
                        e.target,
                        q,
                        RelProvenance::Upgrade {
                            desc: "continuous surjection from compact space onto Hausdorff space is closed".to_string(),
                            lean: "Continuous.isClosedMap".to_string(),
                        },
                    );
                }
            }

            // Transitive composition of embeddings
            let embeds_now: Vec<EmbedEdge> = self.embeds.values().flatten().cloned().collect();
            for e1 in &embeds_now {
                for e2 in &embeds_now {
                    if e1.target == e2.source && e1.source != e2.target {
                        let q = e1.quals.intersect(e2.quals);
                        changed |= self.add_embed(
                            e1.source,
                            e2.target,
                            q,
                            RelProvenance::Composed { via: e1.target },
                        );
                    }
                }
            }

            // Transitive composition of surjections
            let surjs_now: Vec<SurjEdge> = self.surjects.values().flatten().cloned().collect();
            for e1 in &surjs_now {
                for e2 in &surjs_now {
                    if e1.target == e2.source && e1.source != e2.target {
                        let q = MapQuals {
                            open: e1.quals.open && e2.quals.open,
                            closed: e1.quals.closed && e2.quals.closed,
                            quotient: e1.quals.quotient && e2.quals.quotient,
                            perfect: e1.quals.perfect && e2.quals.perfect,
                            proper: e1.quals.proper && e2.quals.proper,
                            monotone: e1.quals.monotone && e2.quals.monotone,
                            cell_like: e1.quals.cell_like && e2.quals.cell_like,
                            light: e1.quals.light && e2.quals.light,
                            finite_to_one: e1.quals.finite_to_one && e2.quals.finite_to_one,
                        }
                        .close();
                        changed |= self.add_surject(
                            e1.source,
                            e2.target,
                            q,
                            RelProvenance::Composed { via: e1.target },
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
                        let reason = || CardReason::RelationalRule {
                            source: e.source,
                            target: e.target,
                            relation: "embeds".to_string(),
                            edge_embed_quals: e.quals,
                            edge_map_quals: MapQuals::CONTINUOUS,
                            req_embed_quals: law.embed_quals,
                            func: law.func.clone(),
                            direction: law.direction.clone(),
                            guards: law.guards.clone(),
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
                        let reason = || CardReason::RelationalRule {
                            source: e.source,
                            target: e.target,
                            relation: "surjects".to_string(),
                            edge_embed_quals: EmbedQuals::BARE,
                            edge_map_quals: e.quals,
                            req_embed_quals: EmbedQuals::BARE,
                            func: law.func.clone(),
                            direction: law.direction.clone(),
                            guards: law.guards.clone(),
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
                        edge_embed_quals: e.quals,
                        edge_map_quals: MapQuals::CONTINUOUS,
                        req_embed_quals: EmbedQuals::BARE,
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
                        edge_map_quals: e.quals,
                        req_embed_quals: EmbedQuals::BARE,
                        func: func.to_string(),
                        direction: "target_le_source".to_string(),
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
