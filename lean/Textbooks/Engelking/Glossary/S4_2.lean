module

public import Mathlib
public import Engelking.Glossary.S4_1

@[expose] public section

/-!
# Glossary for Engelking, Section 4.2 (Metrizable spaces, function spaces with metrics)

Conventions.
* `Y^X` is the set `C(X, Y)` of *continuous* mappings (the opening paragraph of §2.6, restated in §4.2 as
  "the set Y^X of all continuous mappings of X to Y"). The underlying function of `f : C(X, Y)` is `(f : X → Y)`.
* Metrics are plain functions `ρ : Y → Y → ℝ` as in `Engelking/Glossary/S4_1.lean` (`IsMetric ρ`), and the
  topology they induce is `metricTopology ρ`. Statements about a named topology must use `@IsOpen _ (…) U`.
* Products and sums: the Cartesian product `∏ X_i` is Mathlib's `∀ i, X i` (Tychonoff topology); the topological
  sum `⊕ X_s` is Mathlib's `Sigma X` (coproduct topology); the Hilbert cube `I^{ℵ₀}` is `HilbertCube` (S2_3);
  Euclidean `n`-space is `Fin n → ℝ` (product topology, as in S3_2).
* Engelking's indices `i = 1, 2, …` in formulas are Lean's `i + 1` for `i : ℕ` (so `1/2^i` becomes `1/2^(i+1)`,
  and the book's `1/k` becomes `1/(i+1)`).
* Item ids refer to `items/4.2.json`.
-/

open Set Filter Topology TopologicalSpace

namespace Engelking

universe u

section Restriction

variable {X : Type u}

/-- Engelking 4.2.D.restriction-notation: the restriction `ρ | M × M` of a function `ρ : X → X → ℝ` to a
subset `M` (written `ρ_M` in the book). -/
def restrictMetric (ρ : X → X → ℝ) (M : Set X) : M → M → ℝ := fun x y => ρ x y

/-- Engelking 4.2.D.restriction-notation (bridge): the restriction of a metric to a subset is a metric on
that subset. -/
theorem isMetric_restrictMetric {ρ : X → X → ℝ} (h : IsMetric ρ) (M : Set X) :
    IsMetric (restrictMetric ρ M) := by
  obtain ⟨⟨h1, h2, h3, h4⟩, h5⟩ := h
  exact ⟨⟨fun x => h1 x, fun x y => h2 x y, fun x y => h3 x y, fun x y z => h4 x y z⟩,
    fun x y hxy => Subtype.ext (h5 x y hxy)⟩

end Restriction

section Products

/-- Engelking 4.2.D.product-metric, formula (2): for metrics `ρ_i` on `X_i` bounded by `1`, the metric
`ρ(x,y) = Σ_i 2^{-i} ρ_i(x_i, y_i)` on the Cartesian product `∀ i, X i` (Lean index `i` is the book's `i+1`).
The book's claim that this is a metric inducing the product topology is not proved here. -/
noncomputable def productMetric {X : ℕ → Type u} (ρ : ∀ i, X i → X i → ℝ) (x y : ∀ i, X i) : ℝ :=
  ∑' i : ℕ, (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i)

open Classical in
/-- Engelking 4.2.D.baire-space, formula (6): the metric on `ℕ → M` given by `ρ(x,y) = 1/k` where `k` is the
least index with `x_k ≠ y_k` (book indices from `1`; here `Nat.find h + 1`), and `ρ(x,x) = 0`. -/
noncomputable def bairePointMetric {M : Type u} (x y : ℕ → M) : ℝ :=
  if h : ∃ i, x i ≠ y i then 1 / ((Nat.find h : ℝ) + 1) else 0

open Classical in
/-- Engelking 4.2.D.baire-space (helper): if `ρ(x,y) < 1/(n+1)` then `x` and `y` agree at all indices `i ≤ n`. -/
theorem bairePointMetric_lt_imp {M : Type u} {x y : ℕ → M} {n : ℕ}
    (h : bairePointMetric x y < 1 / ((n : ℝ) + 1)) : ∀ i ≤ n, x i = y i := by
  intro i hi
  by_contra hne
  have hex : ∃ j, x j ≠ y j := ⟨i, hne⟩
  unfold bairePointMetric at h
  simp only [hex, ↓reduceDIte] at h
  have hmin : Nat.find hex ≤ n := le_trans (Nat.find_min' hex hne) hi
  have hmin' : (Nat.find hex : ℝ) ≤ n := by exact_mod_cast hmin
  have : (1 : ℝ) / ((n : ℝ) + 1) ≤ 1 / ((Nat.find hex : ℝ) + 1) :=
    one_div_le_one_div_of_le (by positivity) (by linarith)
  linarith

open Classical in
/-- Engelking 4.2.D.baire-space (helper): `ρ(x,x) = 0`, and `ρ` is nonnegative. -/
theorem bairePointMetric_self {M : Type u} (x : ℕ → M) : bairePointMetric x x = 0 := by
  simp [bairePointMetric]

open Classical in
theorem bairePointMetric_nonneg {M : Type u} (x y : ℕ → M) : 0 ≤ bairePointMetric x y := by
  unfold bairePointMetric
  split_ifs
  · positivity
  · exact le_rfl

open Classical in
/-- Engelking 4.2.D.baire-space (helper): symmetry of the formula (6). -/
theorem bairePointMetric_comm {M : Type u} (x y : ℕ → M) :
    bairePointMetric x y = bairePointMetric y x := by
  by_cases h : ∃ i, x i ≠ y i
  · have h' : ∃ i, y i ≠ x i := by
      obtain ⟨i, hi⟩ := h
      exact ⟨i, Ne.symm hi⟩
    have h1 : Nat.find h' ≤ Nat.find h := Nat.find_min' h' (Ne.symm (Nat.find_spec h))
    have h2 : Nat.find h ≤ Nat.find h' := Nat.find_min' h (Ne.symm (Nat.find_spec h'))
    unfold bairePointMetric
    simp only [h, h', ↓reduceDIte]
    rw [le_antisymm h2 h1]
  · have h' : ¬ ∃ i, y i ≠ x i := by
      intro hy
      obtain ⟨i, hi⟩ := hy
      exact h ⟨i, Ne.symm hi⟩
    unfold bairePointMetric
    simp only [h, h', ↓reduceDIte]

open Classical in
/-- Engelking 4.2.D.baire-space (helper): distinct points have positive distance. -/
theorem bairePointMetric_eq_zero {M : Type u} {x y : ℕ → M} (h : bairePointMetric x y = 0) : x = y := by
  by_contra hne
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hne
  have hex : ∃ j, x j ≠ y j := ⟨i, hi⟩
  unfold bairePointMetric at h
  simp only [hex, ↓reduceDIte] at h
  have : (0 : ℝ) < 1 / ((Nat.find hex : ℝ) + 1) := by positivity
  linarith

open Classical in
/-- Engelking 4.2.D.baire-space (helper): the ultrametric inequality for formula (6). -/
theorem bairePointMetric_ultra {M : Type u} (x y z : ℕ → M) :
    bairePointMetric x z ≤ max (bairePointMetric x y) (bairePointMetric y z) := by
  by_contra hlt
  rw [not_le] at hlt
  have hxz : ∃ i, x i ≠ z i := by
    by_contra h0
    have h0' : bairePointMetric x z = 0 := by
      unfold bairePointMetric
      simp only [h0, ↓reduceDIte]
    have := bairePointMetric_nonneg x y
    have := le_max_left (bairePointMetric x y) (bairePointMetric y z)
    linarith
  have hc : bairePointMetric x z = 1 / ((Nat.find hxz : ℝ) + 1) := by
    unfold bairePointMetric
    simp only [hxz, ↓reduceDIte]
  rw [hc] at hlt
  have ha := lt_of_le_of_lt (le_max_left _ _) hlt
  have hb := lt_of_le_of_lt (le_max_right _ _) hlt
  have e1 := bairePointMetric_lt_imp ha (Nat.find hxz) le_rfl
  have e2 := bairePointMetric_lt_imp hb (Nat.find hxz) le_rfl
  exact (Nat.find_spec hxz) (e1.trans e2)

open Classical in
/-- Engelking 4.2.D.baire-space: formula (6) defines a metric on `ℕ → M` (for any type `M`). -/
theorem isMetric_bairePointMetric {M : Type u} : IsMetric (bairePointMetric : (ℕ → M) → (ℕ → M) → ℝ) := by
  refine ⟨⟨fun x => bairePointMetric_self x, fun x y => bairePointMetric_nonneg x y,
    fun x y => bairePointMetric_comm x y, fun x y z => ?_⟩, fun x y h => bairePointMetric_eq_zero h⟩
  exact (bairePointMetric_ultra x y z).trans
    (max_le (le_add_of_nonneg_right (bairePointMetric_nonneg y z))
      (le_add_of_nonneg_left (bairePointMetric_nonneg x y)))

end Products

section Bounded

variable {X Y : Type u}

/-- Engelking 4.2.D.bounded-mapping: a mapping `f` of `X` to a metric space `(Y, ρ)` is *bounded* if its
image `f(X)` is a bounded set of `Y`. -/
def IsBoundedMapping (ρ : Y → Y → ℝ) (f : X → Y) : Prop := IsBoundedSet ρ (Set.range f)

/-- Engelking 4.2.D.bounded-mapping (bridge): for a Mathlib pseudometric space, boundedness of a mapping
is Mathlib's `Bornology.IsBounded (range f)`. -/
theorem isBoundedMapping_dist_iff [PseudoMetricSpace Y] {f : X → Y} :
    IsBoundedMapping (dist : Y → Y → ℝ) f ↔ Bornology.IsBounded (Set.range f) :=
  isBoundedSet_dist_iff _

/-- Engelking 4.2.D.sup-metric, formula (7): the sup distance `ρ̂(f,g) = sup_x ρ(f(x), g(x))` of two
mappings `X → Y` into `(Y, ρ)`. It is a genuine real number when `f` and `g` are bounded (the book's setting);
for unbounded maps the real supremum is junk. -/
noncomputable def supMetric (ρ : Y → Y → ℝ) (f g : X → Y) : ℝ := ⨆ x, ρ (f x) (g x)

/-- Engelking 4.2.D.sup-metric (bridge): for a bounded continuous map into a Mathlib metric space, the sup
distance is Mathlib's `dist` on `X →ᵇ Y`. -/
theorem supMetric_dist_eq [TopologicalSpace X] [PseudoMetricSpace Y] (f g : BoundedContinuousFunction X Y) :
    supMetric (dist : Y → Y → ℝ) (f : X → Y) (g : X → Y) = dist f g := by
  unfold supMetric
  rw [BoundedContinuousFunction.dist_eq_iSup]

/-- Engelking 4.2.D.sup-metric, `B(X,(Y,ρ))`: the set of bounded continuous mappings of `X` to `(Y, ρ)`,
as a subset of `Y^X = C(X, Y)`. -/
def boundedContinuousMaps [TopologicalSpace X] [TopologicalSpace Y] (ρ : Y → Y → ℝ) : Set C(X, Y) :=
  {f | IsBoundedMapping ρ (f : X → Y)}

/-- Engelking 4.2.D.sup-metric (the topology induced by `ρ̂`): the topology `metricTopology` of the sup
distance on `C(X, Y)`. The book's `ρ̂` is a metric on `B(X,(Y,ρ))`, which equals `Y^X` in §4.2.15 and §4.2.17. -/
@[instance_reducible]
noncomputable def supTopology [TopologicalSpace X] [TopologicalSpace Y] (ρ : Y → Y → ℝ) : TopologicalSpace C(X, Y) :=
  metricTopology (fun f g : C(X, Y) => supMetric ρ (f : X → Y) (g : X → Y))

/-- Engelking 4.2.D.uniform-convergence: a sequence `fi` of mappings `X → (Y, ρ)` converges uniformly to
`f` if for every `ε > 0` there is `k` with `ρ(f x, fi i x) < ε` for all `x ∈ X` and `i ≥ k`. -/
def UniformlyConvergesWrt (ρ : Y → Y → ℝ) (fi : ℕ → X → Y) (f : X → Y) : Prop :=
  ∀ ε > 0, ∃ k : ℕ, ∀ i ≥ k, ∀ x, ρ (f x) (fi i x) < ε

/-- Engelking 4.2.D.uniform-convergence (bridge): for a Mathlib pseudometric space, uniform convergence in
the book's sense is Mathlib's `TendstoUniformly` (with respect to `atTop` on `ℕ`). -/
theorem uniformlyConvergesWrt_dist_iff [PseudoMetricSpace Y] {fi : ℕ → X → Y} {f : X → Y} :
    UniformlyConvergesWrt (dist : Y → Y → ℝ) fi f ↔ TendstoUniformly fi f atTop := by
  rw [Metric.tendstoUniformly_iff]
  simp only [UniformlyConvergesWrt, eventually_atTop]

end Bounded

section Truncated

/-- Engelking 4.2.D.uniform-iff-rho1: the truncated metric `ρ₁(x,y) = min(1, ρ(x,y))`. -/
def minOneMetric {Y : Type u} (ρ : Y → Y → ℝ) : Y → Y → ℝ := fun x y => min 1 (ρ x y)

/-- Engelking 4.2.D.uniform-iff-rho1 (bridge): the truncation `min(1, ρ)` of a metric is a metric. -/
theorem isMetric_minOneMetric {Y : Type u} {ρ : Y → Y → ℝ} (h : IsMetric ρ) :
    IsMetric (minOneMetric ρ) := by
  obtain ⟨⟨h1, h2, h3, h4⟩, h5⟩ := h
  have tri : ∀ a b : ℝ, 0 ≤ a → 0 ≤ b → min 1 (a + b) ≤ min 1 a + min 1 b := by
    intro a b ha hb
    simp only [min_def]
    split_ifs <;> linarith
  refine ⟨⟨fun x => by simp [minOneMetric, h1 x], fun x y => le_min zero_le_one (h2 x y),
    fun x y => by simp only [minOneMetric]; rw [h3 x y],
    fun x y z => (min_le_min_left 1 (h4 x y z)).trans (tri _ _ (h2 x y) (h2 y z))⟩,
    fun x y hxy => h5 x y (by
      by_contra hne
      have hpos : 0 < ρ x y := lt_of_le_of_ne (h2 x y) (Ne.symm hne)
      have : 0 < min 1 (ρ x y) := lt_min one_pos hpos
      exact absurd hxy (ne_of_gt this))⟩

/-- Engelking 4.2.14 (data of the example): the metric `ρ₂(x,y) = ρ(h x, h y)` on `ℝ`, where `ρ` is the
Euclidean metric of `ℝ²` and `h : ℝ → S¹ ∖ {(0,1)}` is the homeomorphism `h t = (2t/(1+t²), (t²−1)/(1+t²))`
(the book does not fix `h`; this is one choice). The book's `ρ₁` is `minOneMetric dist` on `ℝ`. -/
noncomputable def example4214Rho2 (x y : ℝ) : ℝ :=
  Real.sqrt ((2 * x / (1 + x ^ 2) - 2 * y / (1 + y ^ 2)) ^ 2 +
    ((x ^ 2 - 1) / (1 + x ^ 2) - (y ^ 2 - 1) / (1 + y ^ 2)) ^ 2)

end Truncated

section Bridges

/-- Engelking 4.2.D.subspace (bridge): every subspace of a metrizable space is metrizable. -/
theorem isMetrizable_subset {X : Type u} [TopologicalSpace X] (h : IsMetrizable X) (M : Set X) :
    IsMetrizable M := by
  rw [isMetrizable_iff_metrizableSpace] at h ⊢
  infer_instance

end Bridges

end Engelking
