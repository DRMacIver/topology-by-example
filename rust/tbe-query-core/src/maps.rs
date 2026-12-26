//! How a map between two spaces was obtained, and the Lean that rebuilds it.
//!
//! Every edge of a `RelationGraph` carries a `MapDeriv`: a tree whose leaves are maps that the
//! query gives or the library proves, and whose nodes are the inferences made by
//! `RelationGraph::close`. Replaying the tree yields a proof of the edge from the given
//! relations and the properties of the spaces that the inferences used.

use crate::ast::{EmbedQuals, MapQuals};
use crate::image::{self, Image, ImageGuard};
use std::sync::Arc;

/// Module with the lemmas on fibres of composite maps.
const FIBRES_MODULE: &str = "TopologyByExample.Theorems.MapFibres";
const FIBRES: &str = "TopologyByExample.MapFibres";

/// What is claimed of a map: an embedding or a continuous surjection, with qualifiers.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash)]
pub enum MapShape {
    Embedding(EmbedQuals),
    Surjection(MapQuals),
}

/// A property of a space, or a condition such as `nonempty`, that a derivation relies on.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash)]
pub struct SpaceGuard {
    pub space: usize,
    pub name: &'static str,
    pub is_condition: bool,
    pub positive: bool,
}

impl SpaceGuard {
    pub fn property(space: usize, name: &'static str) -> Self {
        Self { space, name, is_condition: false, positive: true }
    }

    pub fn condition(space: usize, name: &'static str) -> Self {
        Self { space, name, is_condition: true, positive: true }
    }
}

/// A proof that a map with known qualifiers exists: `lean` is a function from proofs of `guards`,
/// in order, to `∃ f : source → target, …`.
#[derive(Debug, Clone, PartialEq, Eq, Hash)]
pub struct MapProof {
    pub lean: String,
    /// Empty if Mathlib's topology library is enough.
    pub module: String,
    pub guards: Vec<SpaceGuard>,
}

/// The derivation of a single map from the maps that the query gives.
#[derive(Debug, Clone, PartialEq, Eq, Hash)]
pub enum MapDeriv {
    /// A given relation `∃ f : source → target, …`.
    Given { source: usize, target: usize, shape: MapShape },
    /// A given homeomorphism `left ≃ₜ right`, or its inverse.
    Homeo { left: usize, right: usize, inverse: bool },
    /// A verified concrete map or a map of a construction, such as a factor of a product.
    Known {
        source: usize,
        target: usize,
        shape: MapShape,
        proof: MapProof,
        citation: Option<String>,
    },
    /// A map for which no Lean proof is available.
    Unproved { source: usize, target: usize },
    /// The homeomorphism given by a closed embedding with dense range, or its inverse.
    ClosedDense { embedding: Arc<MapDeriv>, inverse: bool },
    /// The same map, which is closed since its source is compact and its target Hausdorff.
    CompactToT2(Arc<MapDeriv>),
    /// An image rule whose endpoint hypotheses hold for this particular embedding.
    ImageVia { embedding: Arc<MapDeriv>, rule: usize },
    /// The first map followed by the second.
    Comp(Arc<MapDeriv>, Arc<MapDeriv>),
}

/// Order in which derivations are preferred: those with a proof first, then those with the fewest
/// upgrades from endpoint properties, then those with the fewest given maps.
pub type DerivCost = (u32, u32, u32);

impl MapDeriv {
    pub fn source(&self) -> usize {
        match self {
            Self::Given { source, .. } | Self::Known { source, .. } | Self::Unproved { source, .. } => *source,
            Self::Homeo { left, right, inverse } => if *inverse { *right } else { *left },
            Self::ClosedDense { embedding, inverse } => {
                if *inverse { embedding.target() } else { embedding.source() }
            }
            Self::ImageVia { embedding, .. } => embedding.source(),
            Self::CompactToT2(d) | Self::Comp(d, _) => d.source(),
        }
    }

    pub fn target(&self) -> usize {
        match self {
            Self::Given { target, .. } | Self::Known { target, .. } | Self::Unproved { target, .. } => *target,
            Self::Homeo { left, right, inverse } => if *inverse { *left } else { *right },
            Self::ClosedDense { embedding, inverse } => {
                if *inverse { embedding.source() } else { embedding.target() }
            }
            Self::ImageVia { embedding, .. } => embedding.target(),
            Self::CompactToT2(d) | Self::Comp(_, d) => d.target(),
        }
    }

    pub fn cost(&self) -> DerivCost {
        match self {
            Self::Given { .. } | Self::Homeo { .. } | Self::Known { .. } => (0, 0, 1),
            Self::Unproved { .. } => (1, 0, 1),
            Self::ClosedDense { embedding, .. } => {
                let (u, c, n) = embedding.cost();
                (u, c, n + 1)
            }
            Self::CompactToT2(d) | Self::ImageVia { embedding: d, .. } => {
                let (u, c, n) = d.cost();
                (u, c + 1, n)
            }
            Self::Comp(f, g) => {
                let ((u, c, n), (v, d, m)) = (f.cost(), g.cost());
                (u + v, c + d, n + m)
            }
        }
    }

    /// The inverse of a homeomorphism; other maps have none.
    pub fn inverse(&self) -> Option<Self> {
        match self {
            Self::Homeo { left, right, inverse } => {
                Some(Self::Homeo { left: *left, right: *right, inverse: !inverse })
            }
            Self::ClosedDense { embedding, inverse } => {
                Some(Self::ClosedDense { embedding: embedding.clone(), inverse: !inverse })
            }
            _ => None,
        }
    }

    fn image_guard(&self, guard: ImageGuard) -> SpaceGuard {
        let (space, name, positive) = guard.property(self.source(), self.target());
        SpaceGuard {
            space,
            name,
            is_condition: false,
            positive,
        }
    }

    /// Strengthen one image under the known properties of its endpoints. The derivation
    /// records only guards actually used. Each successful pass adds a new signed predicate.
    pub(crate) fn qualify(
        self: &Arc<Self>,
        quals: EmbedQuals,
        known: impl Fn(SpaceGuard) -> bool,
    ) -> (Arc<Self>, EmbedQuals) {
        let mut deriv = self.clone();
        let q = quals.with_guards(
            |guard| known(self.image_guard(guard)),
            |rule| {
                deriv = Arc::new(Self::ImageVia {
                    embedding: deriv.clone(),
                    rule,
                })
            },
        );
        (deriv, q)
    }

    /// Properties of spaces that the derivation relies on.
    pub fn guards(&self) -> Vec<SpaceGuard> {
        fn add(guards: &[SpaceGuard], out: &mut Vec<SpaceGuard>) {
            for guard in guards {
                if !out.contains(guard) {
                    out.push(*guard);
                }
            }
        }
        fn walk(d: &MapDeriv, out: &mut Vec<SpaceGuard>) {
            match d {
                MapDeriv::Given { .. } | MapDeriv::Homeo { .. } | MapDeriv::Unproved { .. } => {}
                MapDeriv::Known { proof, .. } => add(&proof.guards, out),
                MapDeriv::ClosedDense { embedding, .. } => walk(embedding, out),
                MapDeriv::ImageVia { embedding, rule } => {
                    walk(embedding, out);
                    for guard in image::GUARDED[*rule].2 {
                        add(&[d.image_guard(*guard)], out);
                    }
                }
                MapDeriv::CompactToT2(inner) => {
                    walk(inner, out);
                    add(
                        &[
                            SpaceGuard::property(inner.source(), "compact"),
                            SpaceGuard::property(inner.target(), "t2"),
                        ],
                        out,
                    );
                }
                MapDeriv::Comp(f, g) => {
                    walk(f, out);
                    walk(g, out);
                }
            }
        }
        let mut out = Vec::new();
        walk(self, &mut out);
        out
    }
}

/// One conjunct of the Lean statement about a map `f`.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
enum Field {
    Image(Image),
    Quotient,
    Continuous,
    Open,
    Closed,
    Surjective,
    CompactFibres,
    ConnectedFibres,
    FiniteFibres,
    TotallyDisconnectedFibres,
}

impl Image {
    /// A signed statement about this very function, in the order used by the KB.
    fn statement(self, f: &str) -> String {
        match self {
            Self::Closed => format!("Topology.IsClosedEmbedding {f}"),
            Self::Open => format!("Topology.IsOpenEmbedding {f}"),
            Self::Embedding => format!("Topology.IsEmbedding {f}"),
            Self::Dense => format!("DenseRange {f}"),
            Self::NowhereDense => format!("IsNowhereDense (Set.range {f})"),
            Self::LocallyClosed => format!("IsLocallyClosed (Set.range {f})"),
            Self::CompactClosure => format!("IsCompact (closure (Set.range {f}))"),
            Self::Proper => format!("¬ Function.Surjective {f}"),
            Self::NotClosed => format!("¬ IsClosed (Set.range {f})"),
            Self::NotOpen => format!("¬ IsOpen (Set.range {f})"),
            Self::NotDense => format!("¬ DenseRange {f}"),
            Self::NotNowhereDense => format!("¬ IsNowhereDense (Set.range {f})"),
            Self::NotLocallyClosed => format!("¬ IsLocallyClosed (Set.range {f})"),
            Self::NotCompactClosure => format!("¬ IsCompact (closure (Set.range {f}))"),
            Self::Onto => format!("Function.Surjective {f}"),
        }
    }
}

impl Field {
    fn statement(self) -> String {
        match self {
            Self::Image(i) => return i.statement("f"),
            Self::Quotient => "Topology.IsQuotientMap f",
            Self::Continuous => "Continuous f",
            Self::Open => "IsOpenMap f",
            Self::Closed => "IsClosedMap f",
            Self::Surjective => "Function.Surjective f",
            Self::CompactFibres => "∀ y, IsCompact (f ⁻¹' {y})",
            Self::ConnectedFibres => "∀ y, IsConnected (f ⁻¹' {y})",
            Self::FiniteFibres => "∀ y, (f ⁻¹' {y}).Finite",
            Self::TotallyDisconnectedFibres => "∀ y, IsTotallyDisconnected (f ⁻¹' {y})",
        }.to_string()
    }

    /// Name of the hypothesis stating this conjunct, as the rules of the knowledge base expect it.
    fn name(self) -> &'static str {
        match self {
            Self::Image(Image::Closed) => "hf_c",
            Self::Image(Image::Open) => "hf_o",
            Self::Image(Image::Embedding) | Self::Continuous => "hf",
            Self::Image(Image::Dense) => "hdense",
            Self::Image(Image::NowhereDense) => "hnowhere_dense",
            Self::Image(Image::LocallyClosed) => "hlocally_closed",
            Self::Image(Image::CompactClosure) => "hcompact_closure",
            Self::Image(Image::Proper) => "hproper",
            Self::Image(Image::NotClosed) => "hnot_closed",
            Self::Image(Image::NotOpen) => "hnot_open",
            Self::Image(Image::NotDense) => "hnot_dense",
            Self::Image(Image::NotNowhereDense) => "hnot_nowhere_dense",
            Self::Image(Image::NotLocallyClosed) => "hnot_locally_closed",
            Self::Image(Image::NotCompactClosure) => "hnot_compact_closure",
            Self::Image(Image::Onto) => "hnot_proper",
            Self::Quotient => "hq",
            Self::Open => "hopen",
            Self::Closed => "hclosed",
            Self::Surjective => "hsurj",
            Self::CompactFibres
            | Self::ConnectedFibres
            | Self::FiniteFibres
            | Self::TotallyDisconnectedFibres => "_",
        }
    }

    /// The conjunct for the identity map.
    fn identity(self) -> Option<&'static str> {
        Some(match self {
            Self::Image(Image::Closed) => "Topology.IsClosedEmbedding.id",
            Self::Image(Image::Open) => "Topology.IsOpenEmbedding.id",
            Self::Image(Image::Embedding) => "Topology.IsEmbedding.id",
            Self::Image(Image::Dense) => "denseRange_id",
            Self::Image(Image::Onto) => "Function.surjective_id",
            Self::Image(Image::LocallyClosed) => "Topology.IsOpenEmbedding.id.isOpen_range.isLocallyClosed",
            Self::Image(_) => return None,
            Self::Quotient => "Topology.IsQuotientMap.id",
            Self::Continuous => "continuous_id",
            Self::Open => "IsOpenMap.id",
            Self::Closed => "IsClosedMap.id",
            Self::Surjective => "Function.surjective_id",
            Self::CompactFibres => "fun _ => by simpa using isCompact_singleton",
            Self::ConnectedFibres => "fun _ => by simpa using isConnected_singleton",
            Self::FiniteFibres => "fun _ => by simpa using Set.finite_singleton _",
            Self::TotallyDisconnectedFibres => "fun _ => by simpa using isTotallyDisconnected_singleton",
        })
    }
}

impl MapShape {
    /// The conjuncts that state every qualifier, without those that another one implies.
    fn fields(self) -> Vec<Field> {
        let keep = |fields: &[(bool, Field)]| {
            fields.iter().filter(|(on, _)| *on).map(|(_, f)| *f).collect::<Vec<_>>()
        };
        match self {
            Self::Embedding(q) => q.fields().map(Field::Image).collect(),
            Self::Surjection(q) => {
                let q = q.close();
                let quotient = q.quotient && !q.open && !q.closed;
                keep(&[
                    (quotient, Field::Quotient),
                    (!quotient, Field::Continuous),
                    (q.open, Field::Open),
                    (q.closed, Field::Closed),
                    (!quotient, Field::Surjective),
                    // `perfect` and `proper` both state a closed map with compact fibres.
                    (q.proper || q.cell_like, Field::CompactFibres),
                    (q.monotone, Field::ConnectedFibres),
                    (q.finite_to_one, Field::FiniteFibres),
                    (q.light, Field::TotallyDisconnectedFibres),
                ])
            }
        }
    }

    /// The Lean statement that a map `f` has this shape.
    pub fn predicate(self) -> String {
        let fields = self.fields();
        let last = fields.len() - 1;
        let parts: Vec<String> = fields
            .iter()
            .enumerate()
            .map(|(i, f)| {
                let s = f.statement();
                if i < last && s.starts_with('∀') { format!("({s})") } else { s.to_string() }
            })
            .collect();
        parts.join(" ∧ ")
    }

    /// A proof that the identity has this shape.
    pub fn identity_term(self) -> Option<String> {
        let facts: Option<Vec<_>> = self.fields().into_iter().map(Field::identity).collect();
        Some(format!("⟨id, {}⟩", facts?.join(", ")))
    }

    /// Introduce a map of this shape and the hypotheses `binders`, naming its properties as the
    /// proof term `lean` of a rule expects: `hf` is the embedding as strong as `req` asks, or
    /// continuity; `hdense`, `hopen`, `hclosed`, `hsurj` and `hq` state the rest.
    pub fn intro_lines(self, req: EmbedQuals, lean: &str, binders: &str) -> Vec<String> {
        let fields = self.fields();
        let names: Vec<&str> = fields.iter().map(|f| f.name()).collect();
        let mut lines = vec![format!("  rintro ⟨f, {}⟩{binders}", names.join(", "))];
        match self {
            Self::Embedding(q) => {
                if q.closed && (req.closed || !q.open) {
                    let weaken = if req.closed { "" } else { ".isEmbedding" };
                    lines.push(format!("  have hf := hf_c{weaken}"));
                } else if q.open {
                    let weaken = if req.open { "" } else { ".isEmbedding" };
                    lines.push(format!("  have hf := hf_o{weaken}"));
                }
            }
            Self::Surjection(_) => {
                if fields.contains(&Field::Quotient) {
                    lines.push("  have hf := hq.continuous".to_string());
                    lines.push("  have hsurj := hq.surjective".to_string());
                } else if lean.contains("hq") {
                    let by = if fields.contains(&Field::Open) { "hopen" } else { "hclosed" };
                    lines.push(format!(
                        "  have hq : Topology.IsQuotientMap f := {by}.isQuotientMap hf hsurj"
                    ));
                }
            }
        }
        lines
    }
}

/// What a derivation is asked to prove.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum MapGoal {
    /// `∃ f : source → target, …` with the given shape.
    Map(MapShape),
    /// Incompatible consequences of predicates on one image.
    ImageConflict(EmbedQuals),
    /// `Nonempty (source ≃ₜ target)`.
    Homeo,
}

/// A replayed derivation: `statement` reads `H₁ → … → G₁ → … → goal`, with the given relations
/// `Hᵢ` and the properties `Gᵢ` of spaces it relies on, and `tactics` prove it.
#[derive(Debug, Clone)]
pub struct ReplayedMap {
    pub statement: String,
    pub tactics: Vec<String>,
    /// Number of given relations among the hypotheses.
    pub givens: usize,
    pub guards: Vec<SpaceGuard>,
    pub modules: Vec<String>,
    pub cited_theorems: Vec<String>,
}

/// Lean terms for a map and for those of its properties that are known.
#[derive(Clone, Default)]
struct Facts {
    function: String,
    terms: Vec<(Field, String)>,
}

impl Facts {
    fn get(&self, field: Field) -> Option<&str> {
        self.terms.iter().find(|(f, _)| *f == field).map(|(_, t)| t.as_str())
    }

    fn set(&mut self, field: Field, term: Option<String>) {
        if let Some(term) = term {
            if self.get(field).is_none() {
                self.terms.push((field, term));
            }
        }
    }

    /// Apply the same image rules as the graph. The explicit types also resolve implicit
    /// arguments in the proofs of negative statements used by further inferences.
    fn image_rule(&self, right: &Self, rule: image::Rule, function: &str) -> Option<String> {
        let (out, a, b, term) = rule;
        let first = self.get(Field::Image(a))?;
        let second = right.get(Field::Image(b))?;
        let embedding = right.get(Field::Image(Image::Embedding))?;
        let proof = term(first, second, embedding);
        Some(format!("(show {} from {proof})", out.statement(function)))
    }

    /// Add the properties that follow from the others.
    fn complete(&mut self) {
        let embedding = self
            .get(Field::Image(Image::Closed))
            .or(self.get(Field::Image(Image::Open)))
            .map(|h| format!("{h}.isEmbedding"));
        self.set(Field::Image(Image::Embedding), embedding);
        if self.get(Field::Image(Image::Embedding)).is_some() {
            loop {
                let before = self.terms.len();
                for &rule in image::INFER {
                    let goal = Field::Image(rule.0);
                    if self.get(goal).is_none() {
                        self.set(goal, self.image_rule(self, rule, &self.function));
                    }
                }
                if self.terms.len() == before {
                    break;
                }
            }
        }
        let continuous = self
            .get(Field::Quotient)
            .or(self.get(Field::Image(Image::Embedding)))
            .map(|h| format!("{h}.continuous"));
        self.set(Field::Continuous, continuous);
        let surjective = self.get(Field::Quotient).map(|h| format!("{h}.surjective"));
        self.set(Field::Surjective, surjective);
        if let (Some(h), Some(hf), Some(hs)) = (
            self.get(Field::Open).or(self.get(Field::Closed)),
            self.get(Field::Continuous),
            self.get(Field::Surjective),
        ) {
            let quotient = format!("({h}.isQuotientMap {hf} {hs})");
            self.set(Field::Quotient, Some(quotient));
        }
    }

    /// The properties of the homeomorphism `e`.
    fn of_homeo(e: &str) -> Self {
        let fibres = |lemma: &str, by: &str| format!("({FIBRES}.{lemma} {e}.{by})");
        Self {
            function: format!("⇑{e}"),
            terms: vec![
                (Field::Image(Image::Closed), format!("{e}.isClosedEmbedding")),
                (Field::Image(Image::Open), format!("{e}.isOpenEmbedding")),
                (Field::Image(Image::Embedding), format!("{e}.isEmbedding")),
                (Field::Image(Image::Dense), format!("{e}.surjective.denseRange")),
                (Field::Image(Image::Onto), format!("{e}.surjective")),
                (Field::Image(Image::LocallyClosed), format!("{e}.isOpenEmbedding.isOpen_range.isLocallyClosed")),
                (Field::Quotient, format!("{e}.isQuotientMap")),
                (Field::Continuous, format!("{e}.continuous")),
                (Field::Open, format!("{e}.isOpenMap")),
                (Field::Closed, format!("{e}.isClosedMap")),
                (Field::Surjective, format!("{e}.surjective")),
                (Field::CompactFibres, fibres("isCompact_of_injective", "injective")),
                (Field::ConnectedFibres, fibres("isConnected_of_bijective", "bijective")),
                (Field::FiniteFibres, fibres("finite_of_injective", "injective")),
                (
                    Field::TotallyDisconnectedFibres,
                    fibres("isTotallyDisconnected_of_injective", "injective"),
                ),
            ],
        }
    }

    /// The properties of `f` followed by `g`, which mirror `EmbedQuals::then` and
    /// `MapQuals::then`.
    fn comp(f: &Self, g: &Self) -> Self {
        let mut out = Self { function: format!("({} ∘ {})", g.function, f.function), terms: Vec::new() };
        for field in [
            Field::Image(Image::Embedding),
            Field::Quotient,
            Field::Continuous,
            Field::Open,
            Field::Closed,
            Field::Surjective,
        ] {
            let term = f.get(field).zip(g.get(field)).map(|(hf, hg)| format!("({hg}.comp {hf})"));
            out.set(field, term);
        }
        for &rule in image::COMPOSE {
            let goal = Field::Image(rule.0);
            if out.get(goal).is_none() {
                out.set(goal, f.image_rule(g, rule, &out.function));
            }
        }

        // The fibres of `g ∘ f` are those of `f` if `g` is a bijection.
        let g_bijective = g.get(Field::ConnectedFibres).zip(g.get(Field::TotallyDisconnectedFibres)).map(
            |(hc, ht)| format!("({FIBRES}.bijective_of_isConnected_of_isTotallyDisconnected {hc} {ht})"),
        );
        let fibres = |field: Field, lemma: &str, first: Option<String>| {
            let hf = f.get(field)?;
            let composed = first
                .zip(g.get(field))
                .map(|(first, hg)| format!("({FIBRES}.{lemma}{first} {hg} {hf})"));
            composed.or_else(|| {
                let hg = g_bijective.as_ref()?;
                Some(format!("({FIBRES}.comp_of_bijective {hg} {hf})"))
            })
        };
        let cont = f.get(Field::Continuous).map(|h| format!(" {h}"));
        let cont_closed = f
            .get(Field::Continuous)
            .zip(f.get(Field::Closed))
            .map(|(hf, hc)| format!(" {hf} {hc}"));
        let compact = fibres(Field::CompactFibres, "isCompact_comp", cont_closed);
        let connected = match (f.get(Field::Open), f.get(Field::Closed)) {
            (Some(h), _) => {
                fibres(Field::ConnectedFibres, "isConnected_comp_of_isOpenMap", Some(format!(" {h}")))
            }
            (None, h) => fibres(
                Field::ConnectedFibres,
                "isConnected_comp_of_isClosedMap",
                h.map(|h| format!(" {h}")),
            ),
        };
        let finite = fibres(Field::FiniteFibres, "finite_comp", Some(String::new()));
        let light = fibres(Field::TotallyDisconnectedFibres, "isTotallyDisconnected_comp", cont);
        out.set(Field::CompactFibres, compact);
        out.set(Field::ConnectedFibres, connected);
        out.set(Field::FiniteFibres, finite);
        out.set(Field::TotallyDisconnectedFibres, light);
        out
    }

    /// Add what holds of a continuous map from a compact space to a Hausdorff space.
    fn close_from_compact(&mut self) {
        let Some(hf) = self.get(Field::Continuous).map(str::to_string) else { return };
        let closed_embedding = self
            .get(Field::Image(Image::Embedding))
            .map(|h| format!("({hf}.isClosedEmbedding {h}.injective)"));
        self.set(Field::Image(Image::Closed), closed_embedding);
        self.set(Field::Closed, Some(format!("{hf}.isClosedMap")));
        self.set(
            Field::CompactFibres,
            Some(format!("(fun _ => (isClosed_singleton.preimage {hf}).isCompact)")),
        );
    }
}

/// State of a replay: the hypotheses met so far and the tactics that prepare the map.
struct Replay<'a> {
    space: &'a dyn Fn(usize) -> Option<String>,
    givens: Vec<String>,
    patterns: Vec<String>,
    tactics: Vec<String>,
    modules: Vec<String>,
    cited_theorems: Vec<String>,
    /// The guards of the whole derivation; the replay names the `i`-th of them `hg{i}`.
    guards: Vec<SpaceGuard>,
    counter: usize,
}

impl Replay<'_> {
    fn exists(&self, source: usize, target: usize, shape: MapShape) -> Option<String> {
        Some(format!(
            "∃ f : ({}) → ({}), {}",
            (self.space)(source)?,
            (self.space)(target)?,
            shape.predicate()
        ))
    }

    fn homeo(&self, left: usize, right: usize) -> Option<String> {
        Some(format!("Nonempty (({}) ≃ₜ ({}))", (self.space)(left)?, (self.space)(right)?))
    }

    fn fresh(&mut self) -> usize {
        self.counter += 1;
        self.counter - 1
    }

    /// A pattern naming a map of the given shape and its properties.
    fn unpack(&mut self, shape: MapShape) -> (String, Facts) {
        let i = self.fresh();
        let mut names = vec![format!("f{i}")];
        let mut facts = Facts { function: format!("f{i}"), terms: Vec::new() };
        for (code, field) in shape.fields().into_iter().enumerate() {
            let name = format!("h{i}_{code}");
            facts.terms.push((field, name.clone()));
            names.push(name);
        }
        facts.complete();
        (format!("⟨{}⟩", names.join(", ")), facts)
    }

    fn facts(&mut self, d: &MapDeriv) -> Option<Facts> {
        match d {
            MapDeriv::Given { source, target, shape } => {
                let given = self.exists(*source, *target, *shape)?;
                let (pattern, facts) = self.unpack(*shape);
                self.givens.push(given);
                self.patterns.push(pattern);
                Some(facts)
            }
            MapDeriv::Known { source, target, shape, proof, citation } => {
                let MapProof { lean, module, guards } = proof;
                if let Some(id) = citation {
                    self.cited_theorems.push(id.clone());
                }
                let known = self.exists(*source, *target, *shape)?;
                let (pattern, facts) = self.unpack(*shape);
                let mut term = if guards.is_empty() { lean.clone() } else { format!("({lean})") };
                for guard in guards {
                    let i = self.guards.iter().position(|g| g == guard)?;
                    term.push_str(&format!(" hg{i}"));
                }
                self.tactics.push(format!("obtain {pattern} : {known} := {term}"));
                if !module.is_empty() {
                    self.modules.push(module.clone());
                }
                Some(facts)
            }
            MapDeriv::Homeo { .. } | MapDeriv::ClosedDense { .. } => {
                Some(Facts::of_homeo(&self.homeo_term(d)?))
            }
            MapDeriv::Unproved { .. } => None,
            MapDeriv::ImageVia { embedding, rule } => {
                let mut facts = self.facts(embedding)?;
                let (out, required, guards, term) = image::GUARDED[*rule];
                if facts.get(Field::Image(out)).is_none() {
                    let images: Option<Vec<_>> = required.iter().map(|&r| facts.get(Field::Image(r))).collect();
                    let props: Option<Vec<_>> = guards.iter().map(|&g| {
                        let i = self.guards.iter().position(|p| p == &d.image_guard(g))?;
                        Some(format!("hg{i}"))
                    }).collect();
                    let e = facts.get(Field::Image(Image::Embedding))?;
                    let proof = term(&images?.join(" "), &props?.join(" "), e);
                    let statement = out.statement(&facts.function);
                    facts.set(Field::Image(out), Some(format!("(show {statement} from {proof})")));
                }
                facts.complete();
                Some(facts)
            }
            MapDeriv::CompactToT2(inner) => {
                let mut facts = self.facts(inner)?;
                facts.close_from_compact();
                facts.complete();
                Some(facts)
            }
            MapDeriv::Comp(f, g) => {
                let (f, g) = (self.facts(f)?, self.facts(g)?);
                let mut facts = Facts::comp(&f, &g);
                facts.complete();
                Some(facts)
            }
        }
    }

    /// A Lean term for the homeomorphism `d`.
    fn homeo_term(&mut self, d: &MapDeriv) -> Option<String> {
        let (name, inverse) = match d {
            MapDeriv::Homeo { left, right, inverse } => {
                let given = self.homeo(*left, *right)?;
                let name = format!("e{}", self.fresh());
                self.givens.push(given);
                self.patterns.push(format!("⟨{name}⟩"));
                (name, *inverse)
            }
            MapDeriv::ClosedDense { embedding, inverse } => {
                let facts = self.facts(embedding)?;
                let statement = self.homeo(embedding.source(), embedding.target())?;
                let name = format!("e{}", self.fresh());
                let (closed, dense) = (facts.get(Field::Image(Image::Closed))?, facts.get(Field::Image(Image::Dense))?);
                self.tactics.push(format!(
                    "obtain ⟨{name}⟩ : {statement} := ⟨{closed}.isEmbedding.toHomeomorphOfSurjective \
                     (Set.range_eq_univ.1 ({closed}.isClosed_range.closure_eq.symm.trans \
                     {dense}.closure_range))⟩"
                ));
                (name, *inverse)
            }
            _ => return None,
        };
        Some(if inverse { format!("{name}.symm") } else { name })
    }
}

impl MapDeriv {
    /// Prove `goal` of this map from the given relations. `space` renders a space and `state`
    /// states a guard of a rendered space; `None` if the derivation uses a map without a proof or does not
    /// give all that `goal` asks for.
    pub fn replay(
        &self,
        goal: MapGoal,
        space: impl Fn(usize) -> Option<String>,
        state: impl Fn(&SpaceGuard, &str) -> String,
    ) -> Option<ReplayedMap> {
        let mut replay = Replay {
            space: &space,
            givens: Vec::new(),
            patterns: Vec::new(),
            tactics: Vec::new(),
            modules: Vec::new(),
            cited_theorems: Vec::new(),
            guards: self.guards(),
            counter: 0,
        };
        let (conclusion, proof) = match goal {
            MapGoal::ImageConflict(q) => {
                let facts = replay.facts(self)?;
                let (yes, no) = q.conflict()?;
                let h = facts.get(Field::Image(yes))?;
                let n = facts.get(Field::Image(no))?;
                let contradiction = match yes {
                    Image::Closed => format!("{n} {h}.isClosed_range"),
                    Image::Open => format!("{n} {h}.isOpen_range"),
                    Image::Proper => format!("{h} {n}"),
                    _ => format!("{n} {h}"),
                };
                ("False".to_string(), format!("exact {contradiction}"))
            }
            MapGoal::Map(shape) => {
                let facts = replay.facts(self)?;
                let terms: Option<Vec<&str>> = shape.fields().into_iter().map(|f| facts.get(f)).collect();
                (
                    replay.exists(self.source(), self.target(), shape)?,
                    format!("exact ⟨{}, {}⟩", facts.function, terms?.join(", ")),
                )
            }
            MapGoal::Homeo => {
                let term = replay.homeo_term(self)?;
                (replay.homeo(self.source(), self.target())?, format!("exact ⟨{term}⟩"))
            }
        };
        let Replay { givens, mut patterns, tactics: prepare, mut modules, cited_theorems, guards, .. } = replay;
        let mut statement: String = givens.iter().map(|g| format!("({g}) → ")).collect();
        let mut tactics = Vec::new();
        for (i, guard) in guards.iter().enumerate() {
            statement.push_str(&format!("({}) → ", state(guard, &space(guard.space)?)));
            patterns.push(format!("hg{i}"));
            tactics.push(format!("have := hg{i}"));
        }
        statement.push_str(&conclusion);
        if !patterns.is_empty() {
            tactics.insert(0, format!("rintro {}", patterns.join(" ")));
        }
        tactics.extend(prepare);
        tactics.push(proof);
        if tactics.iter().any(|t| t.contains(image::LEMMAS)) {
            modules.push(image::MODULE.to_string());
        }
        if tactics.iter().any(|t| t.contains(image::SUBSPACES)) {
            modules.push(image::IMAGES_MODULE.to_string());
        }
        if tactics.iter().any(|t| t.contains(FIBRES)) {
            modules.push(FIBRES_MODULE.to_string());
        }
        Some(ReplayedMap { statement, tactics, givens: givens.len(), guards, modules, cited_theorems })
    }
}

impl ReplayedMap {
    /// Tactics that prove the goal in a context with the given relations and the properties
    /// `guards`, possibly inside conjunctions.
    pub fn goal_tactics(&self) -> String {
        let args = " (by first | assumption | tauto | simp only [*])".repeat(self.givens + self.guards.len());
        format!("by\nhave h_map : {} := by {}\nexact h_map{args}", self.statement, self.tactics.join("; "))
    }
}
