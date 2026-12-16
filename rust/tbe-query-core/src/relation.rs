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

#[derive(Debug, Clone)]
pub struct EmbedEdge {
    pub source: usize,
    pub target: usize,
    pub quals: EmbedQuals,
    pub prov: RelProvenance,
}

#[derive(Debug, Clone)]
pub struct SurjEdge {
    pub source: usize,
    pub target: usize,
    pub quals: MapQuals,
    pub prov: RelProvenance,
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
                prov,
            },
        );
        true
    }

    pub fn add_surject(&mut self, source: usize, target: usize, quals: MapQuals, prov: RelProvenance) -> bool {
        let quals = quals.close();
        if let Some(existing) = self.surjects.get_mut(&(source, target)) {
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
                prov,
            },
        );
        true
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
            let surj_list: Vec<SurjEdge> = self.surjects.values().cloned().collect();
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

    /// Push sound cardinal monotonicity inequalities for all active relational edges into `cards`.
    pub fn propagate_cardinals(
        &self,
        cards: &mut CardinalGraph,
        known_props: &[HashSet<String>],
    ) -> Result<bool, CardConflict> {
        let mut changed = false;

        // Embedding monotonicity: X ↪ Y => f(X) ≤ f(Y)
        const HEREDITARY_CARDINALS: &[(&str, &str)] = &[
            ("size", "Cardinal.mk_le_of_injective hf.injective"),
            ("card", "TopologyByExample.Cardinals.card_le_of_injective hf.injective"),
            ("weight", "TopologyByExample.Cardinals.weight_le_of_isEmbedding hf"),
            ("networkWeight", "TopologyByExample.Cardinals.networkWeight_le_of_isEmbedding hf"),
            ("character", "TopologyByExample.Cardinals.character_le_of_isEmbedding hf"),
            ("tightness", "TopologyByExample.Cardinals.tightness_le_of_isEmbedding hf"),
            ("spread", "TopologyByExample.Cardinals.spread_le_of_isEmbedding hf"),
            ("hereditaryDensity", "TopologyByExample.Cardinals.hereditaryDensity_le_of_isEmbedding hf"),
            ("hereditaryLindelof", "TopologyByExample.Cardinals.hereditaryLindelof_le_of_isEmbedding hf"),
        ];
        const CLOSED_HEREDITARY_CARDINALS: &[(&str, &str)] = &[
            ("extent", "TopologyByExample.Cardinals.extent_le_of_isClosedEmbedding hf"),
            ("lindelofDegree", "TopologyByExample.Cardinals.lindelofDegree_le_of_isClosedEmbedding hf"),
        ];
        const OPEN_HEREDITARY_CARDINALS: &[(&str, &str)] = &[
            ("cellularity", "TopologyByExample.Cardinals.cellularity_le_of_isOpenEmbedding hf"),
            ("piWeight", "TopologyByExample.Cardinals.piWeight_le_of_isOpenEmbedding hf"),
        ];

        for e in self.embeds.values() {
            for &(func, lean) in HEREDITARY_CARDINALS {
                let u = cards.intern(CardKey::Func(e.source, func.to_string()));
                let v = cards.intern(CardKey::Func(e.target, func.to_string()));
                changed |= cards.add_edge(
                    u,
                    v,
                    false,
                    CardReason::RelationalRule {
                        source: e.source,
                        target: e.target,
                        desc: format!("{func} is monotone under embedding"),
                        lean: lean.to_string(),
                    },
                )?;
            }
            if known_props
                .get(e.target)
                .is_some_and(|p| p.contains("t1"))
            {
                let u = cards.intern(CardKey::Func(e.source, "pseudocharacter".to_string()));
                let v = cards.intern(CardKey::Func(e.target, "pseudocharacter".to_string()));
                changed |= cards.add_edge(
                    u,
                    v,
                    false,
                    CardReason::RelationalRule {
                        source: e.source,
                        target: e.target,
                        desc: "pseudocharacter is monotone under embedding into T₁ space".to_string(),
                        lean: "TopologyByExample.Cardinals.pseudocharacter_le_of_isEmbedding hf".to_string(),
                    },
                )?;
            }
            if e.quals.closed {
                for &(func, lean) in CLOSED_HEREDITARY_CARDINALS {
                    let u = cards.intern(CardKey::Func(e.source, func.to_string()));
                    let v = cards.intern(CardKey::Func(e.target, func.to_string()));
                    changed |= cards.add_edge(
                        u,
                        v,
                        false,
                        CardReason::RelationalRule {
                            source: e.source,
                            target: e.target,
                            desc: format!("{func} is monotone under closed embedding"),
                            lean: lean.to_string(),
                        },
                    )?;
                }
            }
            if e.quals.open {
                for &(func, lean) in OPEN_HEREDITARY_CARDINALS {
                    let u = cards.intern(CardKey::Func(e.source, func.to_string()));
                    let v = cards.intern(CardKey::Func(e.target, func.to_string()));
                    changed |= cards.add_edge(
                        u,
                        v,
                        false,
                        CardReason::RelationalRule {
                            source: e.source,
                            target: e.target,
                            desc: format!("{func} is monotone under open embedding"),
                            lean: lean.to_string(),
                        },
                    )?;
                }
            }
            if e.quals.dense {
                // Dense subspace: d(Y) <= d(X) and c(X) = c(Y).
                let dx = cards.intern(CardKey::Func(e.source, "density".to_string()));
                let dy = cards.intern(CardKey::Func(e.target, "density".to_string()));
                changed |= cards.add_edge(
                    dy,
                    dx,
                    false,
                    CardReason::RelationalRule {
                        source: e.source,
                        target: e.target,
                        desc: "dense subspace has density ≥ ambient density".to_string(),
                        lean: "TopologyByExample.Cardinals.density_le_of_denseRange hf".to_string(),
                    },
                )?;
                let cx = cards.intern(CardKey::Func(e.source, "cellularity".to_string()));
                let cy = cards.intern(CardKey::Func(e.target, "cellularity".to_string()));
                changed |= cards.add_edge(
                    cx,
                    cy,
                    false,
                    CardReason::RelationalRule {
                        source: e.source,
                        target: e.target,
                        desc: "dense subspace has same cellularity".to_string(),
                        lean: "TopologyByExample.Cardinals.cellularity_eq_of_isDenseEmbedding hf".to_string(),
                    },
                )?;
                changed |= cards.add_edge(
                    cy,
                    cx,
                    false,
                    CardReason::RelationalRule {
                        source: e.source,
                        target: e.target,
                        desc: "dense subspace has same cellularity".to_string(),
                        lean: "TopologyByExample.Cardinals.cellularity_eq_of_isDenseEmbedding hf".to_string(),
                    },
                )?;
            }
        }

        // Continuous surjection monotonicity: X ↠ Y => f(Y) ≤ f(X)
        const IMAGE_CARDINALS: &[(&str, &str)] = &[
            ("size", "Cardinal.mk_le_of_surjective hsurj"),
            ("card", "TopologyByExample.Cardinals.card_le_of_surjective hsurj"),
            ("density", "TopologyByExample.Cardinals.density_le_of_continuous_surjective hf hsurj"),
            ("cellularity", "TopologyByExample.Cardinals.cellularity_le_of_continuous_surjective hf hsurj"),
            ("lindelofDegree", "TopologyByExample.Cardinals.lindelofDegree_le_of_continuous_surjective hf hsurj"),
            ("networkWeight", "TopologyByExample.Cardinals.networkWeight_le_of_continuous_surjective hf hsurj"),
            ("spread", "TopologyByExample.Cardinals.spread_le_of_continuous_surjective hf hsurj"),
            ("hereditaryDensity", "TopologyByExample.Cardinals.hereditaryDensity_le_of_continuous_surjective hf hsurj"),
            ("hereditaryLindelof", "TopologyByExample.Cardinals.hereditaryLindelof_le_of_continuous_surjective hf hsurj"),
        ];
        for e in self.surjects.values() {
            for &(func, lean) in IMAGE_CARDINALS {
                let ux = cards.intern(CardKey::Func(e.source, func.to_string()));
                let uy = cards.intern(CardKey::Func(e.target, func.to_string()));
                changed |= cards.add_edge(
                    uy,
                    ux,
                    false,
                    CardReason::RelationalRule {
                        source: e.source,
                        target: e.target,
                        desc: format!("{func} does not increase under continuous surjection"),
                        lean: lean.to_string(),
                    },
                )?;
            }
        }

        Ok(changed)
    }
}
