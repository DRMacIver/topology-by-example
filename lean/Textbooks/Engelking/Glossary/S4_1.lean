module

public import Mathlib
public import Engelking.Glossary.Ch3

@[expose] public section

/-!
# Glossary for Engelking, Section 4.1 (Metric spaces)

Conventions.
* A metric space is a *set* `X` with a function `ρ : X → X → ℝ`; the book's pair `(X, ρ)` is the
  pair of the type `X` and the predicate `IsMetric ρ`. Engelking's metrics are *not* bundled
  instances, so every notion below takes `ρ` explicitly. The bridges identify these notions with
  Mathlib's `PseudoMetricSpace` / `MetricSpace`, where `ρ = dist`.
* The topology induced by a metric is `metricTopology ρ` (Engelking's "open iff every point has an
  open ball about it inside"). Statements about the topology of a named metric must use
  `@IsOpen X (metricTopology ρ) U`, not `IsOpen U`, since `X` may already carry another topology.
* "Bounded by a real number" and "bounded" follow the book: diameters live in `[0, ∞]`
  (`ENNReal`), with `δ(∅) = 0`.
* Distances from a point or between sets follow the book's convention: `ρ(x, ∅) = 1`,
  `ρ(A, ∅) = 1 = ρ(∅, B)`. This differs from Mathlib's `Metric.infDist`, which is `0` on `∅`.
* Engelking's sequences `x₁, x₂, …` are modelled by `s : ℕ → X` (indexing from `0` is immaterial).
* Item ids refer to `items/4.1.json`.
-/

open Set Filter Topology TopologicalSpace

namespace Engelking

universe u

section Metric

variable {X : Type u}

/-- Engelking 4.1.D.pseudometric: a *pseudometric* `ρ` on `X` is a non-negative real function
with `ρ(x,x) = 0`, symmetric, satisfying the triangle inequality (M1'), (M2), (M3). -/
def IsPseudometric (ρ : X → X → ℝ) : Prop :=
  (∀ x, ρ x x = 0) ∧ (∀ x y, 0 ≤ ρ x y) ∧ (∀ x y, ρ x y = ρ y x) ∧
    (∀ x y z, ρ x z ≤ ρ x y + ρ y z)

/-- Engelking 4.1.D.M1-M3: a *metric* on `X` is a pseudometric with `ρ(x,y) = 0 ↔ x = y`
(M1). Mathlib's analogue is `MetricSpace X` (via `IsMetric.toMetricSpace`). -/
def IsMetric (ρ : X → X → ℝ) : Prop :=
  IsPseudometric ρ ∧ ∀ x y, ρ x y = 0 → x = y

/-- Engelking 4.1.D.induced-topology: the topology `𝒪` induced by a metric `ρ`. A set `U` is open
iff every point `x ∈ U` has some `r > 0` such that the open ball `B(x, r) ⊆ U`.
The two defining properties of a topology are checked below; no triangle inequality is needed for them. -/
@[instance_reducible]
def metricTopology (ρ : X → X → ℝ) : TopologicalSpace X where
  IsOpen U := ∀ x ∈ U, ∃ r > 0, ∀ y, ρ x y < r → y ∈ U
  isOpen_univ := fun _ _ => ⟨1, one_pos, fun _ _ => trivial⟩
  isOpen_inter := by
    intro U V hU hV x hx
    obtain ⟨r, hr, h⟩ := hU x hx.1
    obtain ⟨s, hs, h'⟩ := hV x hx.2
    refine ⟨min r s, lt_min hr hs, fun y hy => ⟨h y ?_, h' y ?_⟩⟩
    · exact lt_of_lt_of_le hy (min_le_left _ _)
    · exact lt_of_lt_of_le hy (min_le_right _ _)
  isOpen_sUnion := by
    intro S hS x hx
    obtain ⟨U, hUS, hxU⟩ := hx
    obtain ⟨r, hr, h⟩ := hS U hUS x hxU
    exact ⟨r, hr, fun y hy => ⟨U, hUS, h y hy⟩⟩

/-- Engelking 4.1.P.members-are-unions-of-balls (characterisation of open sets of `metricTopology`). -/
theorem isOpen_metricTopology_iff {ρ : X → X → ℝ} {U : Set X} :
    @IsOpen X (metricTopology ρ) U ↔ ∀ x ∈ U, ∃ r > 0, ∀ y, ρ x y < r → y ∈ U :=
  Iff.rfl

/-- Engelking 4.1.D.open-ball: the open ball `B(x₀, r) = {x : ρ(x₀, x) < r}`. -/
def openBall (ρ : X → X → ℝ) (x₀ : X) (r : ℝ) : Set X := {x | ρ x₀ x < r}

/-- Engelking 4.1.D.r-ball-about-A: `B(A, r) = ⋃_{x ∈ A} B(x, r)`. -/
def ballAbout (ρ : X → X → ℝ) (A : Set X) (r : ℝ) : Set X := ⋃ x ∈ A, openBall ρ x r

/-- Engelking 4.1.D.metrizable: `ρ` is a *metric on the space X* when it is a metric on the set `X`
and induces the given topology of `X`. -/
def IsMetricOn [TopologicalSpace X] (ρ : X → X → ℝ) : Prop :=
  IsMetric ρ ∧ metricTopology ρ = ‹TopologicalSpace X›

/-- Engelking 4.1.D.metrizable: a topological space is *metrizable* if some metric on its
underlying set induces its topology. -/
def IsMetrizable (X : Type u) [TopologicalSpace X] : Prop := ∃ ρ : X → X → ℝ, IsMetricOn ρ

/-- Engelking 4.1.D.equivalent-metrics: two metrics on a set are *equivalent* if they induce the
same topology. -/
def EquivalentMetrics (ρ₁ ρ₂ : X → X → ℝ) : Prop := metricTopology ρ₁ = metricTopology ρ₂

/-- Engelking 4.1.D.convergence: a sequence `s` converges to `p` in the metric `ρ` if the reals
`ρ(p, s i)` converge to `0`. -/
def ConvergesTo (ρ : X → X → ℝ) (s : ℕ → X) (p : X) : Prop :=
  Tendsto (fun i => ρ p (s i)) atTop (𝓝 0)

/-- Engelking 4.1.D.diameter: `δ(A) = sup{ρ(x₁, x₂) : x₁, x₂ ∈ A}` with values in `[0, ∞]`.
It is `0` on `∅` (the supremum over the empty set). -/
noncomputable def diam (ρ : X → X → ℝ) (A : Set X) : ENNReal :=
  ⨆ x ∈ A, ⨆ y ∈ A, ENNReal.ofReal (ρ x y)

/-- Engelking 4.1.D.bounded-set: `A` is bounded if `δ(A) < ∞`. -/
def IsBoundedSet (ρ : X → X → ℝ) (A : Set X) : Prop := diam ρ A < ⊤

/-- Engelking 4.1.D.bounded-metric: a metric is *bounded* when `δ(X) < ∞`. -/
def IsBoundedMetric (ρ : X → X → ℝ) : Prop := IsBoundedSet ρ univ

/-- Engelking 4.1.D.bounded-metric: `ρ` is *bounded by the real number `r`* when `δ(X) < r`. -/
def IsBoundedByReal (ρ : X → X → ℝ) (r : ℝ) : Prop := diam ρ univ < ENNReal.ofReal r

/-- Engelking 4.1.D.isometry: `f : X → Y` is an isometry for `ρ` and `σ` if
`σ(f x, f y) = ρ(x, y)` for all `x, y`. -/
def IsIsometryWrt {Y : Type u} (ρ : X → X → ℝ) (σ : Y → Y → ℝ) (f : X → Y) : Prop :=
  ∀ x y, σ (f x) (f y) = ρ x y

/-- Engelking 4.1.D.isometry: `X` and `Y` are *isometric* if some isometry of `X` onto `Y` exists. -/
def AreIsometric {Y : Type u} (ρ : X → X → ℝ) (σ : Y → Y → ℝ) : Prop :=
  ∃ f : X → Y, Function.Bijective f ∧ IsIsometryWrt ρ σ f

/-- Engelking 4.1.D.uniformly-continuous: `f` is uniformly continuous with respect to `ρ` and `σ`. -/
def UniformlyContinuousWrt {Y : Type u} (ρ : X → X → ℝ) (σ : Y → Y → ℝ) (f : X → Y) : Prop :=
  ∀ ε > 0, ∃ δ > 0, ∀ x x', ρ x x' < δ → σ (f x) (f x') < ε

/-- Engelking 4.1.D.uniformly-equivalent: `ρ₁` and `ρ₂` are *uniformly equivalent*. -/
def UniformlyEquivalent (ρ₁ ρ₂ : X → X → ℝ) : Prop :=
  ∀ ε > 0, ∃ δ₁ > 0, ∃ δ₂ > 0,
    (∀ x x', ρ₁ x x' < δ₁ → ρ₂ x x' < ε) ∧ (∀ x x', ρ₂ x x' < δ₂ → ρ₁ x x' < ε)

open Classical in
/-- Engelking 4.1.D.distance-point-to-set: `ρ(x, A) = inf{ρ(x, a) : a ∈ A}` for `A ≠ ∅`, and
`ρ(x, ∅) = 1`. -/
noncomputable def distPtSet (ρ : X → X → ℝ) (x : X) (A : Set X) : ℝ :=
  if A.Nonempty then sInf (ρ x '' A) else 1

open Classical in
/-- Engelking 4.1.D.distance-point-to-set (between sets): `ρ(A, B) = inf{ρ(a, b)}` when
`A ≠ ∅ ≠ B`, and `ρ(A, ∅) = 1 = ρ(∅, B)`. -/
noncomputable def distSets (ρ : X → X → ℝ) (A B : Set X) : ℝ :=
  if A.Nonempty ∧ B.Nonempty then sInf (Set.image2 ρ A B) else 1

end Metric

/-! ## Bridges to Mathlib -/

section Bridges

variable {X : Type u}

/-- Engelking 4.1.D.pseudometric (bridge): a Mathlib pseudometric satisfies the conditions. -/
theorem isPseudometric_dist [PseudoMetricSpace X] : IsPseudometric (dist : X → X → ℝ) :=
  ⟨fun x => dist_self x, fun _ _ => dist_nonneg, fun x y => dist_comm x y,
    fun x y z => dist_triangle x y z⟩

/-- Engelking 4.1.D.M1-M3 (bridge): a Mathlib metric space's distance is an Engelking metric. -/
theorem isMetric_dist [MetricSpace X] : IsMetric (dist : X → X → ℝ) :=
  ⟨isPseudometric_dist, fun _ _ h => dist_eq_zero.1 h⟩

/-- Engelking 4.1.D.M1-M3 (bridge): a pseudometric `ρ` gives a Mathlib `PseudoMetricSpace` on `X`
with `dist = ρ`. -/
@[instance_reducible]
noncomputable def IsPseudometric.toPseudoMetricSpace {ρ : X → X → ℝ} (h : IsPseudometric ρ) :
    PseudoMetricSpace X where
  dist := ρ
  dist_self := h.1
  dist_comm := fun x y => h.2.2.1 x y
  dist_triangle := fun x y z => h.2.2.2 x y z

/-- Engelking 4.1.D.M1-M3 (bridge): a metric `ρ` gives a Mathlib `MetricSpace` on `X` with
`dist = ρ`. -/
@[instance_reducible]
noncomputable def IsMetric.toMetricSpace {ρ : X → X → ℝ} (h : IsMetric ρ) : MetricSpace X where
  toPseudoMetricSpace := h.1.toPseudoMetricSpace
  eq_of_dist_eq_zero := fun hxy => h.2 _ _ hxy

/-- Engelking 4.1.D.induced-topology (bridge): for a Mathlib pseudometric space, the topology
induced by its distance is the topology of the space. -/
theorem metricTopology_dist [PseudoMetricSpace X] :
    metricTopology (dist : X → X → ℝ) = (inferInstance : TopologicalSpace X) := by
  ext U
  rw [isOpen_metricTopology_iff, Metric.isOpen_iff]
  constructor
  · intro h x hx
    obtain ⟨r, hr, h'⟩ := h x hx
    exact ⟨r, hr, fun y hy => h' y (by rw [dist_comm]; exact Metric.mem_ball.1 hy)⟩
  · intro h x hx
    obtain ⟨r, hr, h'⟩ := h x hx
    exact ⟨r, hr, fun y hy => h' (Metric.mem_ball.2 (by rw [dist_comm]; exact hy))⟩

/-- Engelking 4.1.D.metrizable (bridge): the topology induced by the metric of an
`IsMetric` `ρ` is the topology of `IsMetric.toMetricSpace`. -/
theorem IsMetric.toMetricSpace_topology {ρ : X → X → ℝ} (h : IsMetric ρ) :
    h.toMetricSpace.toUniformSpace.toTopologicalSpace = metricTopology ρ :=
  (@metricTopology_dist X h.toMetricSpace.toPseudoMetricSpace).symm

/-- Engelking 4.1.D.metrizable (bridge helper): the metric of Mathlib's `metrizableSpaceMetric`
induces the given topology. -/
theorem metricTopology_metrizableSpaceMetric [TopologicalSpace X]
    [TopologicalSpace.MetrizableSpace X] :
    metricTopology (@dist X (TopologicalSpace.metrizableSpaceMetric X).toPseudoMetricSpace.toDist)
      = ‹TopologicalSpace X› := by
  refine (@metricTopology_dist X (TopologicalSpace.metrizableSpaceMetric X).toPseudoMetricSpace).trans ?_
  with_reducible_and_instances rfl

/-- Engelking 4.1.D.metrizable (bridge): `X` is metrizable in Engelking's sense iff it is
`MetrizableSpace` in Mathlib. -/
theorem isMetrizable_iff_metrizableSpace [TopologicalSpace X] :
    IsMetrizable X ↔ TopologicalSpace.MetrizableSpace X := by
  constructor
  · rintro ⟨ρ, hρ, hτ⟩
    have key : hρ.toMetricSpace.toUniformSpace.toTopologicalSpace = ‹TopologicalSpace X› :=
      (IsMetric.toMetricSpace_topology hρ).trans hτ
    let m : MetricSpace X := hρ.toMetricSpace
    have hM : @TopologicalSpace.MetrizableSpace X m.toUniformSpace.toTopologicalSpace :=
      inferInstance
    rw [← key]
    exact hM
  · intro hM
    refine ⟨@dist X (TopologicalSpace.metrizableSpaceMetric X).toPseudoMetricSpace.toDist, ?_, ?_⟩
    · exact @isMetric_dist X (TopologicalSpace.metrizableSpaceMetric X)
    · exact metricTopology_metrizableSpaceMetric

/-- Engelking 4.1.D.convergence (bridge): in a metric space, a sequence converges to `p` in the
sense of Engelking iff it converges topologically. -/
theorem convergesTo_dist_iff [PseudoMetricSpace X] {s : ℕ → X} {p : X} :
    ConvergesTo (dist : X → X → ℝ) s p ↔ Tendsto s atTop (𝓝 p) := by
  unfold ConvergesTo
  rw [tendsto_iff_dist_tendsto_zero (f := s) (a := p)]
  exact tendsto_congr fun i => dist_comm p (s i)

/-- Engelking 4.1.D.diameter (bridge): `δ(A)` is Mathlib's `Metric.ediam` in a pseudometric space. -/
theorem diam_dist [PseudoMetricSpace X] (A : Set X) : diam (dist : X → X → ℝ) A = Metric.ediam A := by
  unfold diam Metric.ediam
  simp only [edist_dist]

/-- Engelking 4.1.D.bounded-set (bridge): boundedness in Engelking's sense is Mathlib's
`Bornology.IsBounded` for a metric space. -/
theorem isBoundedSet_dist_iff [PseudoMetricSpace X] (A : Set X) :
    IsBoundedSet (dist : X → X → ℝ) A ↔ Bornology.IsBounded A := by
  rw [Metric.isBounded_iff_ediam_ne_top, IsBoundedSet, diam_dist, lt_top_iff_ne_top]

/-- Engelking 4.1.D.distance-point-to-set (bridge): for `A ≠ ∅` the distance from a point to a set
is Mathlib's `Metric.infDist`. (On `∅`, Engelking's value is `1` and Mathlib's is `0`.) -/
theorem distPtSet_dist [PseudoMetricSpace X] {x : X} {A : Set X} (hA : A.Nonempty) :
    distPtSet (dist : X → X → ℝ) x A = Metric.infDist x A := by
  simp only [distPtSet, hA, ↓reduceIte]
  rw [Metric.infDist_eq_iInf]
  exact congrArg sInf (Set.image_eq_range _ _)

/-- Engelking 4.1.D.uniformly-continuous (bridge): uniform continuity with respect to the metrics of
Mathlib spaces is Mathlib's `UniformContinuous`. -/
theorem uniformlyContinuousWrt_dist_iff [PseudoMetricSpace X] {Y : Type u} [PseudoMetricSpace Y]
    {f : X → Y} : UniformlyContinuousWrt (dist : X → X → ℝ) (dist : Y → Y → ℝ) f ↔ UniformContinuous f :=
  Metric.uniformContinuous_iff.symm

/-- Engelking 4.1.D.isometry (bridge): an isometry for the metrics of Mathlib spaces is Mathlib's
`Isometry`. -/
theorem isIsometryWrt_dist_iff [PseudoMetricSpace X] {Y : Type u} [PseudoMetricSpace Y]
    {f : X → Y} : IsIsometryWrt (dist : X → X → ℝ) (dist : Y → Y → ℝ) f ↔ Isometry f :=
  isometry_iff_dist_eq.symm

/-- Engelking 4.1.D.isometry (bridge): `X` and `Y` are isometric iff Mathlib's `X ≃ᵢ Y` exists. -/
theorem areIsometric_dist_iff [PseudoMetricSpace X] {Y : Type u} [PseudoMetricSpace Y] :
    AreIsometric (dist : X → X → ℝ) (dist : Y → Y → ℝ) ↔ Nonempty (X ≃ᵢ Y) := by
  constructor
  · rintro ⟨f, hf, hiso⟩
    exact ⟨{ toEquiv := Equiv.ofBijective f hf, isometry_toFun := isometry_iff_dist_eq.2 hiso }⟩
  · rintro ⟨e⟩
    exact ⟨e, e.bijective, isometry_iff_dist_eq.1 e.isometry⟩

end Bridges

/-! ## Discrete metric and the Hilbert space -/

section Named

open Classical in
/-- Engelking 4.1.4a / 4.1.D.discrete-space: the discrete metric `ρ(x, y) = 1` for `x ≠ y`,
`ρ(x, x) = 0`. -/
noncomputable def discreteMetric (X : Type u) : X → X → ℝ :=
  fun x y => if x = y then 0 else 1

/-- Engelking 4.1.4a (bridge): the discrete metric is a metric. -/
theorem isMetric_discreteMetric (X : Type u) : IsMetric (discreteMetric X) := by
  refine ⟨⟨fun x => ?_, fun x y => ?_, fun x y => ?_, fun x y z => ?_⟩, fun x y h => ?_⟩
  · simp [discreteMetric]
  · unfold discreteMetric
    split_ifs <;> norm_num
  · unfold discreteMetric
    by_cases h : x = y
    · subst h; rfl
    · simp [h, Ne.symm h]
  · unfold discreteMetric
    split_ifs <;> simp_all
  · by_contra hne
    simp [discreteMetric, hne] at h

/-- Engelking 4.1.4a (bridge): the discrete metric induces the discrete topology `⊥`. -/
theorem metricTopology_discreteMetric (X : Type u) : metricTopology (discreteMetric X) = ⊥ := by
  apply eq_bot_of_singletons_open
  intro x
  rw [isOpen_metricTopology_iff]
  intro y hy
  rw [Set.mem_singleton_iff] at hy
  refine ⟨1, one_pos, fun z hz => ?_⟩
  have h1 : y = z := by
    by_contra h
    simp [discreteMetric, h] at hz
  rw [Set.mem_singleton_iff]
  exact h1.symm.trans hy

/-- Engelking 4.1.D.hilbert-space: the Hilbert space `H` of real square-summable sequences, with
its metric `ρ(x, y) = (∑ (xᵢ - yᵢ)²)^{1/2}`. Mathlib's `lp (fun _ : ℕ => ℝ) 2` is this space. -/
abbrev HilbertSpace : Type := lp (fun _ : ℕ => ℝ) 2

/-- Engelking 4.1.7 (bridge): the Mathlib distance on `lp (fun _ : ℕ => ℝ) 2` is Engelking's
formula for the metric of `H`. -/
theorem hilbert_dist_eq (x y : HilbertSpace) :
    dist x y = Real.sqrt (∑' i, (x i - y i) ^ 2) := by
  rw [dist_eq_norm, lp.norm_eq_tsum_rpow (by norm_num), Real.sqrt_eq_rpow]
  simp [sq_abs]

end Named


section Hedgehog

/-! Engelking 4.1.5, 4.1.D.hedgehog: the hedgehog `J(𝔪)`. Constructed by the Opus glossary review, following the book:
the set `⋃_{s ∈ S} I_s` (here `S × I`) modulo the relation `E` that identifies all points with first coordinate `0`,
with the metric `ρ([(x,s₁)], [(y,s₂)]) = |x - y|` if `s₁ = s₂` and `x + y` otherwise. -/

/-- Engelking 4.1.5: the equivalence relation `E` on `S × I`: `(s₁, x) E (s₂, y)` iff `x = 0 = y` or the pairs are equal. -/
def hedgehogSetoid (S : Type u) : Setoid (S × unitInterval) where
  r a b := (a.2 = 0 ∧ b.2 = 0) ∨ a = b
  iseqv := ⟨fun _ => Or.inr rfl,
    fun h => h.elim (fun h => Or.inl ⟨h.2, h.1⟩) (fun h => Or.inr h.symm),
    fun h₁ h₂ => by
      rcases h₁ with ⟨h1, h2⟩ | rfl
      · rcases h₂ with ⟨_, h4⟩ | rfl
        · exact Or.inl ⟨h1, h4⟩
        · exact Or.inl ⟨h1, h2⟩
      · exact h₂⟩

/-- Engelking 4.1.5: the set of equivalence classes of `E`, the underlying set of the hedgehog with spines indexed by `S`. -/
def HedgehogSet (S : Type u) : Type u := Quotient (hedgehogSetoid S)

open Classical in
/-- Engelking 4.1.5: the hedgehog formula on representatives. -/
noncomputable def hedgehogDist {S : Type u} (a b : S × unitInterval) : ℝ :=
  if a.1 = b.1 then |(a.2 : ℝ) - b.2| else (a.2 : ℝ) + b.2

theorem hedgehogDist_of_eq {S : Type u} {a b : S × unitInterval} (h : a.1 = b.1) :
    hedgehogDist a b = |(a.2 : ℝ) - b.2| := by
  simp [hedgehogDist, h]

theorem hedgehogDist_of_ne {S : Type u} {a b : S × unitInterval} (h : a.1 ≠ b.1) :
    hedgehogDist a b = (a.2 : ℝ) + b.2 := by
  simp [hedgehogDist, h]

theorem hedgehogDist_comm {S : Type u} (a b : S × unitInterval) : hedgehogDist a b = hedgehogDist b a := by
  by_cases h : a.1 = b.1
  · rw [hedgehogDist_of_eq h, hedgehogDist_of_eq h.symm, abs_sub_comm]
  · rw [hedgehogDist_of_ne h, hedgehogDist_of_ne (Ne.symm h), add_comm]

theorem hedgehogDist_of_fst_zero {S : Type u} {a : S × unitInterval} (ha : a.2 = 0) (b : S × unitInterval) :
    hedgehogDist a b = b.2 := by
  have h0 : (a.2 : ℝ) = 0 := by rw [ha]; rfl
  have hb : (0 : ℝ) ≤ b.2 := b.2.2.1
  by_cases h : a.1 = b.1
  · rw [hedgehogDist_of_eq h, h0, zero_sub, abs_neg, abs_of_nonneg hb]
  · rw [hedgehogDist_of_ne h, h0, zero_add]

theorem hedgehogDist_congr_left {S : Type u} {a a' : S × unitInterval} (h : (hedgehogSetoid S).r a a')
    (b : S × unitInterval) :
    hedgehogDist a b = hedgehogDist a' b := by
  rcases h with ⟨h1, h2⟩ | h
  · rw [hedgehogDist_of_fst_zero h1, hedgehogDist_of_fst_zero h2]
  · rw [h]

/-- Engelking 4.1.5: the hedgehog metric `ρ` on the classes of `E` (well defined because both formulas give `y` when `x = 0`). -/
noncomputable def hedgehogMetric (S : Type u) : HedgehogSet S → HedgehogSet S → ℝ :=
  Quotient.lift₂ (s₁ := hedgehogSetoid S) (s₂ := hedgehogSetoid S) hedgehogDist (fun a b a' b' ha hb =>
    (hedgehogDist_congr_left ha b).trans (by
      rw [hedgehogDist_comm, hedgehogDist_congr_left hb a', hedgehogDist_comm]))

/-- Engelking 4.1.5: the class `[(x, s)]`, i.e. the point at height `x` on the spine `s`; as a map of `I` it is the
book's embedding `j_s`. -/
def hedgehogPoint {S : Type u} (s : S) (x : unitInterval) : HedgehogSet S :=
  Quotient.mk (hedgehogSetoid S) (s, x)

theorem hedgehogMetric_mk {S : Type u} (a b : S × unitInterval) :
    hedgehogMetric S (Quotient.mk _ a) (Quotient.mk _ b) = hedgehogDist a b := rfl

private theorem hedgehogDist_ge_abs {S : Type u} (a b : S × unitInterval) :
    |(a.2 : ℝ) - b.2| ≤ hedgehogDist a b := by
  by_cases h : a.1 = b.1
  · rw [hedgehogDist_of_eq h]
  · rw [hedgehogDist_of_ne h]
    have ha : (0 : ℝ) ≤ a.2 := a.2.2.1
    have hb : (0 : ℝ) ≤ b.2 := b.2.2.1
    exact abs_le.2 ⟨by linarith, by linarith⟩

private theorem hedgehogDist_triangle {S : Type u} (a b c : S × unitInterval) :
    hedgehogDist a c ≤ hedgehogDist a b + hedgehogDist b c := by
  have hy : (0 : ℝ) ≤ b.2 := b.2.2.1
  by_cases hac : a.1 = c.1
  · rw [hedgehogDist_of_eq hac]
    linarith [hedgehogDist_ge_abs a b, hedgehogDist_ge_abs b c, abs_sub_le (a.2 : ℝ) b.2 c.2]
  · rw [hedgehogDist_of_ne hac]
    by_cases hab : a.1 = b.1
    · have hbc : b.1 ≠ c.1 := fun h => hac (hab.trans h)
      rw [hedgehogDist_of_eq hab, hedgehogDist_of_ne hbc]
      linarith [le_abs_self ((a.2 : ℝ) - b.2)]
    · rw [hedgehogDist_of_ne hab]
      by_cases hbc : b.1 = c.1
      · rw [hedgehogDist_of_eq hbc]
        linarith [neg_le_abs ((b.2 : ℝ) - c.2)]
      · rw [hedgehogDist_of_ne hbc]
        linarith

/-- Engelking 4.1.5: the hedgehog formula defines a metric on the classes of `E`. -/
theorem isMetric_hedgehogMetric (S : Type u) : IsMetric (hedgehogMetric S) := by
  refine ⟨⟨fun p => ?_, fun p q => ?_, fun p q => ?_, fun p q r => ?_⟩, fun p q => ?_⟩
  · induction p using Quotient.inductionOn with
    | h a => rw [hedgehogMetric_mk, hedgehogDist_of_eq rfl, sub_self, abs_zero]
  · induction p using Quotient.inductionOn with
    | h a => induction q using Quotient.inductionOn with
      | h b => rw [hedgehogMetric_mk]; exact (abs_nonneg _).trans (hedgehogDist_ge_abs a b)
  · induction p using Quotient.inductionOn with
    | h a => induction q using Quotient.inductionOn with
      | h b => rw [hedgehogMetric_mk, hedgehogMetric_mk, hedgehogDist_comm]
  · induction p using Quotient.inductionOn with
    | h a => induction q using Quotient.inductionOn with
      | h b => induction r using Quotient.inductionOn with
        | h c => rw [hedgehogMetric_mk, hedgehogMetric_mk, hedgehogMetric_mk]; exact hedgehogDist_triangle a b c
  · induction p using Quotient.inductionOn with
    | h a => induction q using Quotient.inductionOn with
      | h b =>
        intro h
        rw [hedgehogMetric_mk] at h
        apply Quotient.sound
        have ha : (0 : ℝ) ≤ a.2 := a.2.2.1
        have hb : (0 : ℝ) ≤ b.2 := b.2.2.1
        by_cases hab : a.1 = b.1
        · rw [hedgehogDist_of_eq hab, abs_eq_zero, sub_eq_zero] at h
          exact Or.inr (Prod.ext hab (Subtype.ext h))
        · rw [hedgehogDist_of_ne hab] at h
          exact Or.inl ⟨Subtype.ext (by simp only [Set.Icc.coe_zero]; linarith),
            Subtype.ext (by simp only [Set.Icc.coe_zero]; linarith)⟩

/-- Engelking 4.1.5: the hedgehog carries the topology induced by its metric. -/
noncomputable instance (S : Type u) : TopologicalSpace (HedgehogSet S) := metricTopology (hedgehogMetric S)

/-- Engelking 4.1.5 (bridge): the topology of `HedgehogSet S` is the one induced by `hedgehogMetric S`. -/
theorem topology_hedgehogSet (S : Type u) :
    (inferInstance : TopologicalSpace (HedgehogSet S)) = metricTopology (hedgehogMetric S) := rfl

/-- Engelking 4.1.D.hedgehog: the hedgehog `J(𝔪)` of spininess `𝔪`, with spines indexed by `𝔪.out` (a set of cardinality
`𝔪`). The book takes `𝔪` infinite; statements about `J(𝔪)` add that hypothesis. -/
def Hedgehog (m : Cardinal.{u}) : Type u := HedgehogSet m.out

/-- Engelking 4.1.D.hedgehog: the metric of `J(𝔪)`. -/
noncomputable def hedgehogMetricJ (m : Cardinal.{u}) : Hedgehog m → Hedgehog m → ℝ := hedgehogMetric m.out

noncomputable instance (m : Cardinal.{u}) : TopologicalSpace (Hedgehog m) :=
  inferInstanceAs (TopologicalSpace (HedgehogSet m.out))

/-- Engelking 4.1.5: the point `[(x, s)]` of `J(𝔪)`, typed as a point of `Hedgehog 𝔪`. Use this, not a type ascription
on `hedgehogPoint`, which would not change the type. -/
def hedgehogPointJ (m : Cardinal.{u}) (s : m.out) (x : unitInterval) : Hedgehog m := hedgehogPoint s x

/-- Engelking 4.1.D.hedgehog (bridge): the topology of `J(𝔪)` is the one induced by its metric. -/
theorem topology_hedgehog (m : Cardinal.{u}) :
    (inferInstance : TopologicalSpace (Hedgehog m)) = metricTopology (hedgehogMetricJ m) := rfl

end Hedgehog

end Engelking
