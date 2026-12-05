import Engelking.Glossary.Ch4
import Engelking.Ch4.S4_1.I4_1_10
open Set Topology
namespace Engelking

universe u

/-- Engelking 4.1.R.normality-from-distance-function (local construction): for a metric `ρ` and
sets `A`, `B`, the real function `x ↦ ρ(x, A) / (ρ(x, A) + ρ(x, B))` of the remark, with `ρ(x, A)`
given by the glossary's `distPtSet`. It is not in the glossary. -/
-- LOCAL DEF
noncomputable def separatingFunction {X : Type u} (ρ : X → X → ℝ) (A B : Set X) (x : X) : ℝ :=
  distPtSet ρ x A / (distPtSet ρ x A + distPtSet ρ x B)

/-- The distance from a point to a set is nonnegative for a metric. -/
private lemma distPtSet_nonneg_of_isMetric {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    (x : X) (A : Set X) : 0 ≤ distPtSet ρ x A := by
  unfold distPtSet
  split_ifs with hA
  · exact Real.sInf_nonneg (by rintro _ ⟨a, _, rfl⟩; exact hρ.1.2.1 x a)
  · exact zero_le_one

/-- A point of a set has distance zero from that set. -/
private lemma distPtSet_eq_zero_of_mem {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    {x : X} {A : Set X} (hx : x ∈ A) : distPtSet ρ x A = 0 := by
  unfold distPtSet
  split_ifs with hne
  · apply le_antisymm
    · exact csInf_le ⟨0, by rintro _ ⟨a, _, rfl⟩; exact hρ.1.2.1 x a⟩ ⟨x, hx, hρ.1.1 x⟩
    · exact Real.sInf_nonneg (by rintro _ ⟨a, _, rfl⟩; exact hρ.1.2.1 x a)
  · exact absurd ⟨x, hx⟩ hne

/-- A point outside a closed set has positive distance from it, for a metric on the space. -/
private lemma distPtSet_pos_of_not_mem {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ}
    (hρ : IsMetricOn ρ) {C : Set X} (hC : IsClosed C) {x : X} (hx : x ∉ C) :
    0 < distPtSet ρ x C := by
  have hopen : @IsOpen X (metricTopology ρ) Cᶜ := by
    rw [hρ.2]
    exact hC.isOpen_compl
  obtain ⟨r, hr, hball⟩ := (isOpen_metricTopology_iff).1 hopen x hx
  have key : ∀ a ∈ C, r ≤ ρ x a := by
    intro a ha
    by_contra hlt
    exact hball a (not_le.1 hlt) ha
  unfold distPtSet
  split_ifs with hne
  · obtain ⟨a, ha⟩ := hne
    exact lt_of_lt_of_le hr (le_csInf ⟨ρ x a, a, ha, rfl⟩ (by rintro _ ⟨b, hb, rfl⟩; exact key b hb))
  · exact one_pos

/-- The distance from a point to a set is continuous, for a metric on the space. -/
private lemma continuous_distPtSet_of_isMetricOn {X : Type u} [TopologicalSpace X]
    {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) (A : Set X) :
    Continuous (fun x => distPtSet ρ x A) := by
  have h := continuous_distPtSet_of_isMetric ρ hρ.1 A
  rw [hρ.2] at h
  exact h

/-- Engelking 4.1.R.normality-from-distance-function: for a metric `ρ` on the space `X` and disjoint
closed sets `A`, `B`, the denominator `ρ(x, A) + ρ(x, B)` is strictly positive at every point, so
the formula defines a function on all of `X`. -/
theorem distPtSet_add_distPtSet_pos_of_isMetricOn {X : Type u} [TopologicalSpace X]
    {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) {A B : Set X} (hA : IsClosed A) (hB : IsClosed B)
    (hAB : A ∩ B = ∅) (x : X) :
    0 < distPtSet ρ x A + distPtSet ρ x B := by
  by_cases hxA : x ∈ A
  · have hxB : x ∉ B := fun hxB => by
      have h : x ∈ A ∩ B := ⟨hxA, hxB⟩
      simp [hAB] at h
    have h1 := distPtSet_pos_of_not_mem hρ hB hxB
    have h2 := distPtSet_nonneg_of_isMetric hρ.1 x A
    linarith
  · have h1 := distPtSet_pos_of_not_mem hρ hA hxA
    have h2 := distPtSet_nonneg_of_isMetric hρ.1 x B
    linarith

/-- Engelking 4.1.R.normality-from-distance-function: for a metric `ρ` on the space `X` and disjoint
closed sets `A`, `B`, the function `x ↦ ρ(x, A) / (ρ(x, A) + ρ(x, B))` is continuous on `X`. -/
theorem continuous_separatingFunction_of_isMetricOn {X : Type u} [TopologicalSpace X]
    {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) {A B : Set X} (hA : IsClosed A) (hB : IsClosed B)
    (hAB : A ∩ B = ∅) :
    Continuous (separatingFunction ρ A B) := by
  unfold separatingFunction
  exact (continuous_distPtSet_of_isMetricOn hρ A).div
    ((continuous_distPtSet_of_isMetricOn hρ A).add (continuous_distPtSet_of_isMetricOn hρ B))
    (fun x => (distPtSet_add_distPtSet_pos_of_isMetricOn hρ hA hB hAB x).ne')

/-- Engelking 4.1.R.normality-from-distance-function: for a metric `ρ` on the space `X` and disjoint
closed sets `A`, `B`, the function `x ↦ ρ(x, A) / (ρ(x, A) + ρ(x, B))` maps `A` into `{0}`. -/
theorem mapsTo_separatingFunction_zero_of_isMetricOn {X : Type u} [TopologicalSpace X]
    {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) {A B : Set X} (hA : IsClosed A) (hB : IsClosed B)
    (hAB : A ∩ B = ∅) :
    MapsTo (separatingFunction ρ A B) A {0} := by
  have _unusedA := hA
  have _unusedB := hB
  have _unusedAB := hAB
  intro x hx
  rw [mem_singleton_iff]
  unfold separatingFunction
  rw [distPtSet_eq_zero_of_mem hρ.1 hx, zero_div]

/-- Engelking 4.1.R.normality-from-distance-function: for a metric `ρ` on the space `X` and disjoint
closed sets `A`, `B`, the function `x ↦ ρ(x, A) / (ρ(x, A) + ρ(x, B))` maps `B` into `{1}`. -/
theorem mapsTo_separatingFunction_one_of_isMetricOn {X : Type u} [TopologicalSpace X]
    {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) {A B : Set X} (hA : IsClosed A) (hB : IsClosed B)
    (hAB : A ∩ B = ∅) :
    MapsTo (separatingFunction ρ A B) B {1} := by
  have _unusedB := hB
  intro x hx
  have hxA : x ∉ A := fun hxA => by
    have h : x ∈ A ∩ B := ⟨hxA, hx⟩
    simp [hAB] at h
  rw [mem_singleton_iff]
  unfold separatingFunction
  rw [distPtSet_eq_zero_of_mem hρ.1 hx, add_zero]
  exact div_self (distPtSet_pos_of_not_mem hρ hA hxA).ne'

/-- Engelking 4.1.R.normality-from-distance-function: a metrizable space is normal. The proof
uses the distance-ratio function above for any metric inducing the topology. -/
theorem isNormalSpace_of_isMetrizable (X : Type u) [TopologicalSpace X] (h : IsMetrizable X) :
    Engelking.IsNormalSpace X := by
  obtain ⟨ρ, hρ⟩ := h
  unfold Engelking.IsNormalSpace
  refine ⟨?_, fun A B hA hB hAB => ?_⟩
  · -- points are closed: the complement of `{x}` is open in the metric topology
    refine ⟨fun x => ?_⟩
    have hopen : @IsOpen X (metricTopology ρ) {x}ᶜ := by
      refine (isOpen_metricTopology_iff).2 fun y hy => ⟨ρ y x, ?_, fun z hz => ?_⟩
      · refine lt_of_le_of_ne (hρ.1.1.2.1 y x) (fun h0 => hy ?_)
        exact Set.mem_singleton_iff.2 (hρ.1.2 y x h0.symm)
      · simp only [Set.mem_compl_iff, Set.mem_singleton_iff]
        intro hz1
        rw [hz1] at hz
        exact lt_irrefl _ hz
    rw [hρ.2] at hopen
    exact isOpen_compl_iff.1 hopen
  · -- the separating function `ρ(x, A) / (ρ(x, A) + ρ(x, B))` splits `A` from `B`
    have hf := continuous_separatingFunction_of_isMetricOn hρ hA hB hAB
    refine ⟨separatingFunction ρ A B ⁻¹' Set.Iio (1 / 2 : ℝ),
      separatingFunction ρ A B ⁻¹' Set.Ioi (1 / 2 : ℝ),
      hf.isOpen_preimage _ isOpen_Iio, hf.isOpen_preimage _ isOpen_Ioi, ?_, ?_, ?_⟩
    · intro x hx
      have h0 := mapsTo_separatingFunction_zero_of_isMetricOn hρ hA hB hAB hx
      rw [mem_singleton_iff] at h0
      show separatingFunction ρ A B x < 1 / 2
      rw [h0]
      norm_num
    · intro x hx
      have h1 := mapsTo_separatingFunction_one_of_isMetricOn hρ hA hB hAB hx
      rw [mem_singleton_iff] at h1
      show 1 / 2 < separatingFunction ρ A B x
      rw [h1]
      norm_num
    · refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
      have h1 : separatingFunction ρ A B x < 1 / 2 := hx.1
      have h2 : 1 / 2 < separatingFunction ρ A B x := hx.2
      exact lt_asymm h1 h2

end Engelking
