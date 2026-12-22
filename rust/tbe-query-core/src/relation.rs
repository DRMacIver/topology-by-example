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

impl RelProvenance {
    /// Whether the relation was given, rather than inferred from other edges by `close`.
    fn is_asserted(&self) -> bool {
        !matches!(self, Self::Upgrade { .. } | Self::Composed { .. })
    }
}

#[derive(Debug, Clone)]
pub struct EmbedEdge {
    pub source: usize,
    pub target: usize,
    /// Everything known about the edge, including qualifiers inferred by `close`.
    pub quals: EmbedQuals,
    pub prov: RelProvenance,
    /// Qualifiers of each embedding that was given, before any inference.
    pub asserted: Vec<EmbedQuals>,
    /// The source is known compact and the target Hausdorff, so every embedding is closed.
    pub compact_to_t2: bool,
}

impl EmbedEdge {
    /// Qualifiers to state in a proof step that needs `req`, and whether the step must
    /// derive closedness from `COMPACT_TO_T2_GUARDS`.
    pub fn quals_for(&self, req: EmbedQuals) -> (EmbedQuals, bool) {
        if let Some(q) = self.asserted.iter().find(|q| q.entails(req)) {
            return (*q, false);
        }
        if self.compact_to_t2 {
            if let Some(q) = self
                .asserted
                .iter()
                .find(|q| q.union(EmbedQuals::CLOSED).entails(req))
            {
                return (*q, true);
            }
        }
        (self.quals, false)
    }
}

#[derive(Debug, Clone)]
pub struct SurjEdge {
    pub source: usize,
    pub target: usize,
    /// Everything known about the edge, including qualifiers inferred by `close`.
    pub quals: MapQuals,
    pub prov: RelProvenance,
    /// Qualifiers of each surjection that was given, before any inference.
    pub asserted: Vec<MapQuals>,
    /// The source is known compact and the target Hausdorff, so every continuous map is closed.
    pub compact_to_t2: bool,
}

impl SurjEdge {
    /// Qualifiers to state in a proof step that needs `req`, and whether the step must
    /// derive closedness from `COMPACT_TO_T2_GUARDS`.
    pub fn quals_for(&self, req: MapQuals) -> (MapQuals, bool) {
        if let Some(q) = self.asserted.iter().find(|q| q.entails(req)) {
            return (*q, false);
        }
        if self.compact_to_t2 {
            let closed = MapQuals { closed: true, ..MapQuals::CONTINUOUS };
            if let Some(q) = self.asserted.iter().find(|q| q.union(closed).entails(req)) {
                return (*q, true);
            }
        }
        (self.quals, false)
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

#[derive(Clone, Default)]
pub struct RelationGraph {
    pub embeds: HashMap<(usize, usize), EmbedEdge>,
    pub surjects: HashMap<(usize, usize), SurjEdge>,
    pub homeos: HashSet<(usize, usize)>,
}

impl RelationGraph {
    pub fn new() -> Self {
        Self::default()
    }

    pub fn add_embed(&mut self, source: usize, target: usize, quals: EmbedQuals, prov: RelProvenance) -> bool {
        if let Some(existing) = self.embeds.get_mut(&(source, target)) {
            if prov.is_asserted() && !existing.asserted.contains(&quals) {
                existing.asserted.push(quals);
            }
            let merged = existing.quals.union(quals);
            if merged == existing.quals {
                return false;
            }
            existing.quals = merged;
            return true;
        }
        self.embeds.insert(
            (source, target),
            EmbedEdge {
                source,
                target,
                quals,
                asserted: if prov.is_asserted() { vec![quals] } else { Vec::new() },
                compact_to_t2: false,
                prov,
            },
        );
        true
    }

    pub fn add_surject(&mut self, source: usize, target: usize, quals: MapQuals, prov: RelProvenance) -> bool {
        let quals = quals.close();
        if let Some(existing) = self.surjects.get_mut(&(source, target)) {
            if prov.is_asserted() && !existing.asserted.contains(&quals) {
                existing.asserted.push(quals);
            }
            let merged = existing.quals.union(quals);
            if merged == existing.quals {
                return false;
            }
            existing.quals = merged;
            return true;
        }
        self.surjects.insert(
            (source, target),
            SurjEdge {
                source,
                target,
                quals,
                asserted: if prov.is_asserted() { vec![quals] } else { Vec::new() },
                compact_to_t2: false,
                prov,
            },
        );
        true
    }

    /// Record that the embedding `source ↪ target` is closed since `source` is compact and `target` is T₂.
    fn upgrade_compact_embed(&mut self, source: usize, target: usize) -> bool {
        let changed = self.add_embed(
            source,
            target,
            EmbedQuals::CLOSED,
            RelProvenance::Upgrade {
                desc: "embedding from compact space into Hausdorff space is closed".to_string(),
                lean: "Continuous.isClosedEmbedding".to_string(),
            },
        );
        if let Some(e) = self.embeds.get_mut(&(source, target)) {
            e.compact_to_t2 = true;
        }
        changed
    }

    /// Record that the surjection `source ↠ target` is closed (perfect if `source` is T₂) since
    /// `source` is compact and `target` is T₂.
    fn upgrade_compact_surject(&mut self, source: usize, target: usize, source_t2: bool) -> bool {
        let changed = self.add_surject(
            source,
            target,
            MapQuals { closed: true, perfect: source_t2, ..MapQuals::CONTINUOUS },
            RelProvenance::Upgrade {
                desc: "continuous surjection from compact space onto Hausdorff space is closed".to_string(),
                lean: "Continuous.isClosedMap".to_string(),
            },
        );
        if let Some(e) = self.surjects.get_mut(&(source, target)) {
            e.compact_to_t2 = true;
        }
        changed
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
                let embed_list: Vec<EmbedEdge> = self.embeds.values().cloned().collect();
                for e in &embed_list {
                    if !e.quals.closed
                        && has_opt(known_props, e.source, compact_pi)
                        && has_opt(known_props, e.target, t2_pi)
                    {
                        changed |= self.upgrade_compact_embed(e.source, e.target);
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
                let surj_list: Vec<SurjEdge> = self.surjects.values().cloned().collect();
                for e in &surj_list {
                    if has_opt(known_props, e.source, compact_pi)
                        && has_opt(known_props, e.target, t2_pi)
                    {
                        let source_t2 = has_opt(known_props, e.source, t2_pi);
                        changed |= self.upgrade_compact_surject(e.source, e.target, source_t2);
                    }
                }
            }

            if self.embeds.len() >= 2 {
                let embeds_now: Vec<EmbedEdge> = self.embeds.values().cloned().collect();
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
                let surjs_now: Vec<SurjEdge> = self.surjects.values().cloned().collect();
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
                    for e in self.embeds.values() {
                        if !e.quals.entails(law.embed_quals) || !check_guards(known_props, e.source, e.target, cl) {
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
                    for e in self.surjects.values() {
                        if !e.quals.entails(law.map_quals) || !check_guards(known_props, e.source, e.target, cl) {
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
            let embed_list: Vec<EmbedEdge> = self.embeds.values().cloned().collect();
            for e in &embed_list {
                let s_props = known_props.get(e.source);
                let t_props = known_props.get(e.target);
                if !e.quals.closed
                    && s_props.is_some_and(|p| p.contains("compact"))
                    && t_props.is_some_and(|p| p.contains("t2"))
                {
                    changed |= self.upgrade_compact_embed(e.source, e.target);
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
            let surj_list: Vec<SurjEdge> = self.surjects.values().cloned().collect();
            for e in &surj_list {
                let s_props = known_props.get(e.source);
                let t_props = known_props.get(e.target);
                if s_props.is_some_and(|p| p.contains("compact"))
                    && t_props.is_some_and(|p| p.contains("t2"))
                {
                    let source_t2 = s_props.is_some_and(|p| p.contains("t2"));
                    changed |= self.upgrade_compact_surject(e.source, e.target, source_t2);
                }
            }

            // Transitive composition of embeddings
            let embeds_now: Vec<EmbedEdge> = self.embeds.values().cloned().collect();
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
            let surjs_now: Vec<SurjEdge> = self.surjects.values().cloned().collect();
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
                    for e in self.embeds.values() {
                        if !e.quals.entails(law.embed_quals) {
                            continue;
                        }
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
                    for e in self.surjects.values() {
                        if !e.quals.entails(law.map_quals) {
                            continue;
                        }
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
        for e in self.embeds.values() {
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
                        guards: Vec::new(),
                        derive_closed: false,
                        desc: format!("{func} is monotone under embedding"),
                        lean: lean.to_string(),
                        lean_module: lean_module.to_string(),
                    },
                )?;
            }
        }
        for e in self.surjects.values() {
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
