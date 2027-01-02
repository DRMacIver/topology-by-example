module

public import Mathlib.Topology.Metrizable.CompletelyMetrizable
public import Engelking.Glossary.S4_2

@[expose] public section

/-!
# Glossary for Engelking, Section 4.3 (Totally bounded and complete metric spaces)

Conventions.
* A metric is a function `ρ : X → X → ℝ` on the set `X` (as in S4_1). The notions below take `ρ`
  explicitly. The bridges identify them with Mathlib's `PseudoMetricSpace` / `MetricSpace` when `ρ = dist`.
* Statements about the topology of a named metric use `metricTopology ρ` (S4_1), never the ambient topology
  of the underlying type alone.
* `ε`-dense, totally bounded, Cauchy, complete: the book's definitions, verbatim. Sequences `x₁, x₂, …`
  are modelled by `s : ℕ → X` (S4_1 convention).
* The book's neighbourhoods are open sets containing the point (as in Chapter 1); the oscillation
  definition uses that convention.
* Mathlib's `IsCompletelyMetrizableSpace` is used for "completely metrizable" (exact match, see its
  definition in `Mathlib/Topology/Metrizable/CompletelyMetrizable.lean`).
* Universe convention (D6): spaces live in `Type u`.
* Item ids refer to `items/4.3.json`.
-/

open Set Filter Topology TopologicalSpace

namespace Engelking

universe u

section Definitions

variable {X : Type u}

/-- Engelking 4.3.D.eps-dense: for a metric `ρ` on `X`, a subset `A` is *`ε`-dense* in `(X, ρ)` if for every
`x ∈ X` there is `x' ∈ A` with `ρ(x, x') < ε`. -/
def IsEpsDense (ρ : X → X → ℝ) (A : Set X) (ε : ℝ) : Prop :=
  ∀ x : X, ∃ x' ∈ A, ρ x x' < ε

/-- Engelking 4.3.D.totally-bounded: a metric `ρ` on `X` is *totally bounded* if for every `ε > 0` there is a
finite set `A ⊆ X` which is `ε`-dense in `(X, ρ)`. (Engelking: a metric space `(X, ρ)` is totally bounded iff
the metric `ρ` is.) -/
def IsTotallyBoundedMetric (ρ : X → X → ℝ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ A : Set X, A.Finite ∧ IsEpsDense ρ A ε

/-- Engelking 4.3.D.totally-bounded: a topological space `X` is *metrizable by a totally bounded metric* if some
metric `ρ` on the set `X` induces the topology of `X` and is totally bounded. -/
def IsMetrizableByTotallyBounded (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ ρ : X → X → ℝ, IsMetricOn ρ ∧ IsTotallyBoundedMetric ρ

/-- Engelking 4.3.D.cauchy: a sequence `s` is a *Cauchy sequence* in `(X, ρ)` if for every `ε > 0` there is `k`
with `ρ(s i, s k) ≤ ε` whenever `i ≥ k`. -/
def IsCauchySeqMetric (ρ : X → X → ℝ) (s : ℕ → X) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ k : ℕ, ∀ i : ℕ, k ≤ i → ρ (s i) (s k) ≤ ε

/-- Engelking 4.3.D.complete: a metric space `(X, ρ)` is *complete* if every Cauchy sequence in `(X, ρ)` converges
to a point of `X` (in the topology `metricTopology ρ`, S4_1). A metric `ρ` on the set `X` is *complete* when
`(X, ρ)` is complete. -/
def IsCompleteMetric (ρ : X → X → ℝ) : Prop :=
  ∀ s : ℕ → X, IsCauchySeqMetric ρ s → ∃ p : X, ConvergesTo ρ s p

/-- Engelking 4.3.D.lebesgue-number: a positive number `ε` is a *Lebesgue number* of the (unindexed) cover
`𝒜 : Set (Set X)` if the family of balls `{B(x, ε)}_{x ∈ X}` is a refinement of `𝒜`, i.e. every ball
`B(x, ε) = {y : ρ(x, y) < ε}` is contained in some member of `𝒜`. -/
def IsLebesgueNumber (ρ : X → X → ℝ) (𝒜 : Set (Set X)) (ε : ℝ) : Prop :=
  0 < ε ∧ ∀ x : X, ∃ U ∈ 𝒜, openBall ρ x ε ⊆ U

/-- Engelking 4.3.D.oscillation: for a mapping `f : A → Y` (`A ⊆ X`) into a metric space `(Y, σ)`, the
*oscillation of `f` at `x` is zero* if for every `ε > 0` there is an open neighbourhood `U` of `x` with
`δ(f(A ∩ U)) < ε`, where `δ` is the diameter in `σ` (S4_1, valued in `[0, ∞]`). Continuity of `f` and
density of `A` are hypotheses of the book's statements, not part of this definition. -/
def OscillationZeroAt [TopologicalSpace X] {Y : Type u} (σ : Y → Y → ℝ) (A : Set X) (f : A → Y)
    (x : X) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ diam σ (f '' {a : A | (a : X) ∈ U}) < ENNReal.ofReal ε

/-- Engelking 4.3.D.oscillation-zero-Gdelta (the set in the statement): the set of all points of `X` at which
the oscillation of `f` is equal to zero. The book's proposition is that this is a `G_δ`-set containing `A`. -/
def oscillationZeroSet [TopologicalSpace X] {Y : Type u} (σ : Y → Y → ℝ) (A : Set X) (f : A → Y) : Set X :=
  {x : X | OscillationZeroAt σ A f x}

/-- Engelking 4.3.D.completion: for a metric `ρ` on `X`, a metric space `(Z, σ)` is a *completion of `(X, ρ)`*
(the conditions of Theorem 4.3.19) if `σ` is a metric on the set `Z`, `(Z, σ)` is complete, and `(X, ρ)` is
isometric to a dense subspace of `(Z, σ)`: there is an isometry `f : X → Z` whose range is dense in the
topology `metricTopology σ`. The book's theorem says such `(Z, σ)` exists and is unique up to isometry. -/
def IsCompletionOf (ρ : X → X → ℝ) {Z : Type u} (σ : Z → Z → ℝ) : Prop :=
  IsMetric σ ∧ IsCompleteMetric σ ∧
    ∃ f : X → Z, IsIsometryWrt ρ σ f ∧ @Dense Z (metricTopology σ) (Set.range f)

/-- Engelking 4.3.D.absolute-Gdelta: a topological space `X` is an *absolute `G_δ`* if whenever `X` is embedded
in a metrizable space `Y`, its image is a `G_δ`-set in `Y`. -/
def IsAbsoluteGdelta (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (Y : Type u) [TopologicalSpace Y] (e : X → Y), Topology.IsEmbedding e → IsMetrizable Y →
    IsGδ (Set.range e)

/-- Engelking 4.3.D.contractive: a mapping `f` of a metric space `(X, ρ)` to itself is *contractive* if there is
`c ∈ [0, 1)` with `ρ(f x, f y) ≤ c · ρ(x, y)` for all `x, y`. -/
def IsContractive (ρ : X → X → ℝ) (f : X → X) : Prop :=
  ∃ c : ℝ, 0 ≤ c ∧ c < 1 ∧ ∀ x y : X, ρ (f x) (f y) ≤ c * ρ x y

end Definitions

section Bridges

variable {X : Type u}

/-- Engelking 4.3.D.lebesgue-number (helper): for a metric space, Engelking's open ball `B(x, r)` is Mathlib's
`Metric.ball x r`. -/
theorem openBall_dist_eq [PseudoMetricSpace X] (x : X) (r : ℝ) :
    openBall (dist : X → X → ℝ) x r = Metric.ball x r := by
  ext y
  simp only [openBall, Metric.mem_ball, mem_ofPred_eq, dist_comm]

/-- Engelking 4.3.D.lebesgue-number (bridge): in a pseudometric space, a Lebesgue number of `𝒜` in
Engelking's sense is a positive `ε` such that every ball `Metric.ball x ε` lies in a member of `𝒜`. -/
theorem isLebesgueNumber_dist_iff [PseudoMetricSpace X] {𝒜 : Set (Set X)} {ε : ℝ} :
    IsLebesgueNumber (dist : X → X → ℝ) 𝒜 ε ↔ 0 < ε ∧ ∀ x : X, ∃ U ∈ 𝒜, Metric.ball x ε ⊆ U := by
  unfold IsLebesgueNumber
  simp only [openBall_dist_eq]

/-- Engelking 4.3.D.totally-bounded (bridge): in a pseudometric space, `(X, dist)` is totally bounded in
Engelking's sense iff Mathlib's `TotallyBounded` holds for the whole space. -/
theorem isTotallyBoundedMetric_dist_iff [PseudoMetricSpace X] :
    IsTotallyBoundedMetric (dist : X → X → ℝ) ↔ TotallyBounded (univ : Set X) := by
  rw [Metric.totallyBounded_iff]
  constructor
  · intro h ε hε
    obtain ⟨A, hAf, hA⟩ := h ε hε
    refine ⟨A, hAf, fun x _ => ?_⟩
    obtain ⟨x', hx', hd⟩ := hA x
    exact mem_iUnion₂.2 ⟨x', hx', Metric.mem_ball.2 hd⟩
  · intro h ε hε
    obtain ⟨A, hAf, hA⟩ := h ε hε
    refine ⟨A, hAf, fun x => ?_⟩
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.1 (hA (mem_univ x))
    exact ⟨y, hy, Metric.mem_ball.1 hxy⟩

/-- Engelking 4.3.D.cauchy (bridge): in a pseudometric space, Engelking's Cauchy sequences are Mathlib's
`CauchySeq`. -/
theorem isCauchySeqMetric_dist_iff [PseudoMetricSpace X] {s : ℕ → X} :
    IsCauchySeqMetric (dist : X → X → ℝ) s ↔ CauchySeq s := by
  rw [Metric.cauchySeq_iff]
  constructor
  · intro h ε hε
    obtain ⟨k, hk⟩ := h (ε / 3) (by positivity)
    refine ⟨k, fun m hm n hn => ?_⟩
    have h1 := hk m hm
    have h2 := hk n hn
    have h3 : dist (s k) (s n) = dist (s n) (s k) := dist_comm _ _
    have h4 := dist_triangle (s m) (s k) (s n)
    linarith
  · intro h ε hε
    obtain ⟨N, hN⟩ := h ε hε
    exact ⟨N, fun i hi => (hN i hi N le_rfl).le⟩

/-- Engelking 4.3.D.complete (bridge): in a pseudometric space, Engelking's complete metric is Mathlib's
`CompleteSpace`. -/
theorem isCompleteMetric_dist_iff [PseudoMetricSpace X] :
    IsCompleteMetric (dist : X → X → ℝ) ↔ CompleteSpace X := by
  constructor
  · intro h
    apply UniformSpace.complete_of_cauchySeq_tendsto
    intro u hu
    obtain ⟨p, hp⟩ := h u (isCauchySeqMetric_dist_iff.2 hu)
    exact ⟨p, convergesTo_dist_iff.1 hp⟩
  · intro h s hs
    obtain ⟨p, hp⟩ := cauchySeq_tendsto_of_complete (isCauchySeqMetric_dist_iff.1 hs)
    exact ⟨p, convergesTo_dist_iff.2 hp⟩

/-- Engelking 4.3.D.complete (bridge): `X` is completely metrizable in Engelking's sense (a complete metric
inducing its topology) iff it is `IsCompletelyMetrizableSpace` in Mathlib. -/
theorem isCompletelyMetrizableSpace_iff_exists_complete [TopologicalSpace X] :
    IsCompletelyMetrizableSpace X ↔ ∃ ρ : X → X → ℝ, IsMetricOn ρ ∧ IsCompleteMetric ρ := by
  constructor
  · intro h
    obtain ⟨m, hm, hc⟩ := h.complete
    have hmet : IsMetric (@dist X m.toPseudoMetricSpace.toDist) := @isMetric_dist X m
    refine ⟨@dist X m.toPseudoMetricSpace.toDist, ⟨hmet, ?_⟩, ?_⟩
    · exact (@metricTopology_dist X m.toPseudoMetricSpace).trans hm
    · exact (@isCompleteMetric_dist_iff X m.toPseudoMetricSpace).2 hc
  · rintro ⟨ρ, ⟨hρ, hτ⟩, hc⟩
    refine ⟨hρ.toMetricSpace, (IsMetric.toMetricSpace_topology hρ).trans hτ, ?_⟩
    exact (@isCompleteMetric_dist_iff X hρ.toMetricSpace.toPseudoMetricSpace).1 hc

/-- Engelking 4.3.D.totally-bounded (bridge): `X` is metrizable by a totally bounded metric in Engelking's
sense iff some Mathlib metric inducing its topology makes `X` totally bounded (`TotallyBounded` of the whole
space for the uniform structure of that metric). -/
theorem isMetrizableByTotallyBounded_iff [TopologicalSpace X] :
    IsMetrizableByTotallyBounded X ↔
      ∃ m : MetricSpace X, m.toUniformSpace.toTopologicalSpace = ‹TopologicalSpace X› ∧
        @TotallyBounded X m.toUniformSpace univ := by
  constructor
  · rintro ⟨ρ, ⟨hρ, hτ⟩, hb⟩
    refine ⟨hρ.toMetricSpace, (IsMetric.toMetricSpace_topology hρ).trans hτ, ?_⟩
    exact (@isTotallyBoundedMetric_dist_iff X hρ.toMetricSpace.toPseudoMetricSpace).1 hb
  · rintro ⟨m, hm, hb⟩
    refine ⟨@dist X m.toPseudoMetricSpace.toDist, ⟨@isMetric_dist X m, ?_⟩, ?_⟩
    · exact (@metricTopology_dist X m.toPseudoMetricSpace).trans hm
    · exact (@isTotallyBoundedMetric_dist_iff X m.toPseudoMetricSpace).2 hb

/-- Engelking 4.3.D.contractive (bridge): for a metric space, a contractive mapping in Engelking's sense is
exactly a map that is `ContractingWith K` for some `K : ℝ≥0` (Mathlib's `ContractingWith` requires `K < 1`
and `LipschitzWith K`). -/
theorem isContractive_dist_iff [MetricSpace X] (f : X → X) :
    IsContractive (dist : X → X → ℝ) f ↔ ∃ K : NNReal, ContractingWith K f := by
  constructor
  · rintro ⟨c, hc0, hc1, hc⟩
    refine ⟨c.toNNReal, ?_, ?_⟩
    · rw [← NNReal.coe_lt_coe, Real.coe_toNNReal _ hc0, NNReal.coe_one]
      exact hc1
    · refine LipschitzWith.of_dist_le_mul fun x y => ?_
      rw [Real.coe_toNNReal _ hc0]
      exact hc x y
  · rintro ⟨K, hK, hf⟩
    refine ⟨K, K.2, ?_, fun x y => hf.dist_le_mul x y⟩
    have := NNReal.coe_lt_coe.2 hK
    simpa using this

end Bridges

end Engelking
