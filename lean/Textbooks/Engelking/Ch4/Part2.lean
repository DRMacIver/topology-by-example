/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Engelking.Glossary.Ch4
import Engelking.Ch1.Part2
import Engelking.Ch2.Part1
import Engelking.Ch3.Part1
import Engelking.Ch4.Part1

/-!
# `Engelking.Ch4.Part2` (part 2 of 3)

This module consolidates 33 items of the library, each in its own section, in dependency order:

* `Engelking.Ch4.S4_1.I4_1_13`
* `Engelking.Ch4.S4_1.I4_1_14`
* `Engelking.Ch4.S4_2.I4_2_1`
* `Engelking.Ch4.S4_2.I4_2_11`
* `Engelking.Ch4.S4_2.I4_2_19`
* `Engelking.Ch4.S4_2.I4_2_4`
* `Engelking.Ch4.S4_2.I4_2_D_compact_bounded`
* `Engelking.Ch4.S4_3.I4_3_13`
* `Engelking.Ch4.S4_3.I4_3_18`
* `Engelking.Ch4.S4_3.I4_3_2`
* `Engelking.Ch4.S4_3.I4_3_D_oscillation_zero_Gdelta`
* `Engelking.Ch4.S4_3.I4_3_20`
* `Engelking.Ch4.S4_3.I4_3_21`
* `Engelking.Ch4.S4_3.I4_3_22`
* `Engelking.Ch4.S4_3.I4_3_8`
* `Engelking.Ch4.S4_3.I4_3_24`
* `Engelking.Ch4.S4_3.I4_3_27`
* `Engelking.Ch4.S4_3.I4_3_28`
* `Engelking.Ch4.S4_3.I4_3_3`
* `Engelking.Ch4.S4_3.I4_3_30`
* `Engelking.Ch4.S4_3.I4_3_31`
* `Engelking.Ch4.S4_3.I4_3_32`
* `Engelking.Ch4.S4_3.I4_3_4`
* `Engelking.Ch4.S4_3.I4_3_5`
* `Engelking.Ch4.S4_3.I4_3_6`
* `Engelking.Ch4.S4_3.I4_3_9`
* `Engelking.Ch4.S4_3.I4_3_D_sum_complete`
* `Engelking.Ch4.S4_4.I4_4_1`
* `Engelking.Ch4.S4_4.I4_4_10`
* `Engelking.Ch4.S4_4.I4_4_12`
* `Engelking.Ch4.S4_4.I4_4_4`
* `Engelking.Ch4.S4_4.I4_4_2`
* `Engelking.Ch4.S4_4.I4_4_3`

The items collected here come from the raw import described in `lean/Textbooks/Engelking/manifest.yaml`. This
file was assembled by `tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

section I4_1_13

open Set Topology
namespace Engelking

universe u

/-- Engelking 4.1.13. A metrizable space is perfectly normal (normal, with every closed set a
`G_δ`-set). Stated with `IsMetrizable` and `IsPerfectlyNormal` from the glossary. -/
theorem isPerfectlyNormal_of_isMetrizable {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) : IsPerfectlyNormal X := by
  -- A metrizable space is `T₁` and normal (Mathlib), and every closed set is a `G_δ`-set by 4.1.12.
  have hM : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
  exact ⟨isNormalSpace_iff.2 ⟨inferInstance, inferInstance⟩,
    fun F hF => isGδ_of_isClosed_of_isMetrizable hX hF⟩

end Engelking

end I4_1_13

section I4_1_14

open Set Topology
namespace Engelking

universe u

/-- A finite family of positive reals has a common positive lower bound. -/
private theorem exists_pos_le_finset_I4_1_14 {ι : Type*} (t : Finset ι) (c : ι → ℝ) (hc : ∀ i, 0 < c i) :
    ∃ r > 0, ∀ i ∈ t, r ≤ c i := by
  classical
  induction t using Finset.induction_on with
  | empty => exact ⟨1, one_pos, by simp⟩
  | insert a s _ ih =>
    obtain ⟨r, hr, h⟩ := ih
    refine ⟨min r (c a), lt_min hr (hc a), fun i hi => ?_⟩
    rcases Finset.mem_insert.1 hi with rfl | hi
    · exact min_le_right _ _
    · exact (min_le_left _ _).trans (h i hi)

/-- Engelking 4.1.14. In a metric space, a compact set `A` lies in an open set `U` only if some
ball of positive radius about `A` (the union of the balls of that radius centred at points of `A`)
lies in `U`. Stated with `IsMetric` and the topology `metricTopology ρ` induced by `ρ`. -/
theorem exists_pos_ballAbout_subset_of_isCompact_of_isOpen {X : Type u} (ρ : X → X → ℝ)
    (hρ : IsMetric ρ) (A U : Set X)
    (hA : @IsCompact X (metricTopology ρ) A)
    (hU : @IsOpen X (metricTopology ρ) U) (hAU : A ⊆ U) :
    ∃ r > 0, ballAbout ρ A r ⊆ U := by
  -- Work with the topology `metricTopology ρ` throughout.
  let : TopologicalSpace X := metricTopology ρ
  have hA' : IsCompact A := hA
  have hU' : IsOpen U := hU
  -- Each point `x ∈ A` has a radius `R x > 0` whose ball lies in `U`.
  have hrad : ∀ x ∈ A, ∃ r > 0, ∀ y, ρ x y < r → y ∈ U :=
    fun x hx => (isOpen_metricTopology_iff.1 hU') x (hAU hx)
  choose! R hR hRU using hrad
  -- The half-radius balls around the points of `A` are open and cover `A`.
  have hVo : ∀ x : A, IsOpen (openBall ρ x.1 (R x.1 / 2)) := by
    intro x
    refine isOpen_metricTopology_iff.2 (fun y hy => ?_)
    have hy' : ρ x.1 y < R x.1 / 2 := hy
    refine ⟨R x.1 / 2 - ρ x.1 y, by linarith, fun z hz => ?_⟩
    show ρ x.1 z < R x.1 / 2
    linarith [hρ.1.2.2.2 x.1 y z]
  have hcov : A ⊆ ⋃ i : A, openBall ρ i.1 (R i.1 / 2) := by
    intro a ha
    refine mem_iUnion.2 ⟨⟨a, ha⟩, ?_⟩
    show ρ a a < R a / 2
    rw [hρ.1.1 a]
    exact half_pos (hR a ha)
  -- Finite subcover, and a common radius `r` for its centres.
  obtain ⟨t, ht⟩ := hA'.elim_finite_subcover (fun x : A => openBall ρ x.1 (R x.1 / 2)) hVo hcov
  obtain ⟨r, hr, hrt⟩ := exists_pos_le_finset_I4_1_14 t (fun x : A => R x.1 / 2)
    (fun x => half_pos (hR x.1 x.2))
  refine ⟨r, hr, fun y hy => ?_⟩
  obtain ⟨a, ha, hay⟩ := mem_iUnion₂.1 hy
  have hay' : ρ a y < r := hay
  obtain ⟨i, hi, hai⟩ := mem_iUnion₂.1 (ht ha)
  have hai' : ρ i.1 a < R i.1 / 2 := hai
  exact hRU i.1 i.2 y (by linarith [hρ.1.2.2.2 i.1 a y, hrt i hi])

end Engelking

end I4_1_14

section I4_2_1

open Set Topology
namespace Engelking

universe u

open Classical in
/-- The metric on a disjoint union: inside one summand it is the given metric, and between
two different summands it is `1`. -/
private noncomputable def sigmaDist {S : Type u} {X : S → Type u} (σ : ∀ s, X s → X s → ℝ)
    (p q : Σ s, X s) : ℝ :=
  if h : p.1 = q.1 then σ p.1 p.2 (cast (congrArg X h).symm q.2) else 1

private theorem sigmaDist_same {S : Type u} {X : S → Type u} (σ : ∀ s, X s → X s → ℝ)
    (s : S) (x y : X s) : sigmaDist σ ⟨s, x⟩ ⟨s, y⟩ = σ s x y := by
  simp [sigmaDist]

private theorem sigmaDist_ne {S : Type u} {X : S → Type u} (σ : ∀ s, X s → X s → ℝ)
    {s t : S} (x : X s) (y : X t) (h : s ≠ t) : sigmaDist σ ⟨s, x⟩ ⟨t, y⟩ = 1 := by
  simp [sigmaDist, h]

/-- Engelking 4.2.1. The topological sum of a family of spaces is metrizable if and only if
every summand is metrizable. -/
theorem isMetrizable_sigma_iff {S : Type u} (X : S → Type u) [∀ s, TopologicalSpace (X s)] :
    IsMetrizable (Sigma X) ↔ ∀ s, IsMetrizable (X s) := by
  constructor
  · intro h s
    rw [isMetrizable_iff_metrizableSpace] at h ⊢
    exact (Topology.IsEmbedding.sigmaMk (i := s)).metrizableSpace
  · intro h
    -- Each summand is metrizable, so it carries a metric inducing its topology.
    have h' : ∀ s, ∃ ρ : X s → X s → ℝ, IsMetric ρ ∧
        metricTopology ρ = (inferInstance : TopologicalSpace (X s)) := h
    choose ρ hρM hρT using h'
    -- By 4.1.3 we may replace each metric by an equivalent one bounded by `1`.
    have hb : ∀ s, ∃ σ₁ : X s → X s → ℝ, IsMetric σ₁ ∧
        EquivalentMetrics (ρ s) σ₁ ∧ IsBoundedByReal σ₁ 1 :=
      fun s => exists_isMetric_equivalent_isBoundedByReal_one (ρ s) (hρM s)
    choose σ hM hEq hB using hb
    have hτ : ∀ s, metricTopology (σ s) = (inferInstance : TopologicalSpace (X s)) :=
      fun s => (Eq.symm (hEq s)).trans (hρT s)
    have hopen : ∀ s (V : Set (X s)), IsOpen V ↔
        ∀ x ∈ V, ∃ r > 0, ∀ y, σ s x y < r → y ∈ V := by
      intro s V
      have e : IsOpen V ↔ @IsOpen (X s) (metricTopology (σ s)) V := by rw [hτ s]
      exact e.trans isOpen_metricTopology_iff
    -- Values of the metric `σ` are bounded by `1` in each summand.
    have hle1 : ∀ s x y, σ s x y ≤ 1 := by
      intro s x y
      have h1 : ENNReal.ofReal (σ s x y) ≤ diam (σ s) univ :=
        le_iSup₂_of_le x (mem_univ x) (le_iSup₂_of_le y (mem_univ y) le_rfl)
      have h2 : ENNReal.ofReal (σ s x y) < ENNReal.ofReal 1 :=
        lt_of_le_of_lt h1 (hB s)
      exact ((ENNReal.ofReal_lt_ofReal_iff one_pos).1 h2).le
    have hP : ∀ s, (∀ x, σ s x x = 0) ∧ (∀ x y, 0 ≤ σ s x y) ∧
        (∀ x y, σ s x y = σ s y x) ∧ (∀ x y z, σ s x z ≤ σ s x y + σ s y z) := by
      intro s
      obtain ⟨p, _⟩ := hM s
      exact p
    have hS : ∀ s x y, σ s x y = 0 → x = y := by
      intro s x y hxy
      obtain ⟨_, q⟩ := hM s
      exact q x y hxy
    have hnn : ∀ p q, 0 ≤ sigmaDist σ p q := by
      rintro ⟨s, x⟩ ⟨t, y⟩
      by_cases h : s = t
      · subst h
        rw [sigmaDist_same]
        exact (hP s).2.1 x y
      · rw [sigmaDist_ne σ x y h]
        norm_num
    have hMetric : IsMetric (sigmaDist σ) := by
      refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_⟩
      · rintro ⟨s, x⟩
        rw [sigmaDist_same]
        exact (hP s).1 x
      · exact hnn
      · rintro ⟨s, x⟩ ⟨t, y⟩
        by_cases h : s = t
        · subst h
          rw [sigmaDist_same, sigmaDist_same]
          exact (hP s).2.2.1 x y
        · rw [sigmaDist_ne σ x y h, sigmaDist_ne σ y x (Ne.symm h)]
      · rintro ⟨s1, x⟩ ⟨s2, y⟩ ⟨s3, z⟩
        by_cases h13 : s1 = s3
        · subst h13
          by_cases h12 : s1 = s2
          · subst h12
            rw [sigmaDist_same, sigmaDist_same, sigmaDist_same]
            exact (hP s1).2.2.2 x y z
          · rw [sigmaDist_same, sigmaDist_ne σ x y h12, sigmaDist_ne σ y z (Ne.symm h12)]
            linarith [hle1 s1 x z]
        · rw [sigmaDist_ne σ x z h13]
          have hn1 := hnn ⟨s1, x⟩ ⟨s2, y⟩
          have hn2 := hnn ⟨s2, y⟩ ⟨s3, z⟩
          by_cases h12 : s1 = s2
          · have h23 : s2 ≠ s3 := by
              rw [← h12]
              exact h13
            rw [sigmaDist_ne σ y z h23]
            linarith
          · rw [sigmaDist_ne σ x y h12]
            linarith
      · rintro ⟨s, x⟩ ⟨t, y⟩ h0
        by_cases h : s = t
        · subst h
          rw [sigmaDist_same] at h0
          rw [hS s x y h0]
        · rw [sigmaDist_ne σ x y h] at h0
          norm_num at h0
    -- The topology induced by the metric is the sum topology.
    have htop : metricTopology (sigmaDist σ) =
        (inferInstance : TopologicalSpace (Σ s, X s)) := by
      refine TopologicalSpace.ext (funext fun U => propext ?_)
      constructor
      · intro hU
        have hU' := isOpen_metricTopology_iff.1 hU
        rw [isOpen_sigma_iff]
        intro s
        rw [hopen s]
        intro x hx
        obtain ⟨r, hr, hball⟩ := hU' ⟨s, x⟩ hx
        refine ⟨r, hr, fun y hy => ?_⟩
        apply hball ⟨s, y⟩
        rw [sigmaDist_same]
        exact hy
      · intro hU
        have hV := isOpen_sigma_iff.1 hU
        apply isOpen_metricTopology_iff.2
        rintro ⟨s, x⟩ hx
        obtain ⟨r, hr, hball⟩ := (hopen s _).1 (hV s) x hx
        refine ⟨min r 1, lt_min hr one_pos, fun q hq => ?_⟩
        obtain ⟨t, y⟩ := q
        by_cases h : s = t
        · subst h
          rw [sigmaDist_same] at hq
          exact hball y (lt_of_lt_of_le hq (min_le_left _ _))
        · rw [sigmaDist_ne σ x y h] at hq
          have := min_le_right r 1
          linarith
    show ∃ ρ : (Σ s, X s) → (Σ s, X s) → ℝ, IsMetric ρ ∧
        metricTopology ρ = (inferInstance : TopologicalSpace (Σ s, X s))
    exact ⟨sigmaDist σ, hMetric, htop⟩

end Engelking

end I4_2_1

section I4_2_11

open Set Topology
namespace Engelking

universe u

-- LOCAL DEF: formula (5) of the book, the metric on a finite Cartesian product defined by
-- `ρ(x, y) = √(∑ᵢ ρᵢ(xᵢ, yᵢ)²)`. The book's indices `1, …, k` are `Fin k` here, counted from `0`.
/-- Engelking 4.2.11, formula (5): for metrics `ρ i` on the factors `X i` of a finite product, the
distance `ρ(x, y) = √(∑ᵢ (ρ i (x i) (y i))²)` between two points of the product. -/
noncomputable def euclideanProductMetric {k : ℕ} {X : Fin k → Type u}
    (ρ : ∀ i, X i → X i → ℝ) (x y : ∀ i, X i) : ℝ :=
  Real.sqrt (∑ i : Fin k, (ρ i (x i) (y i)) ^ 2)

/-- Minkowski's inequality for the finite Euclidean form: if `0 ≤ aᵢ ≤ bᵢ + cᵢ`, then
`√(∑ aᵢ²) ≤ √(∑ bᵢ²) + √(∑ cᵢ²)`. The proof expands `∑ (bᵢ + cᵢ)²` and bounds the cross term by
the Cauchy inequality of Example 4.1.7. -/
private lemma sqrt_sum_sq_le_add {k : ℕ} (a b c : Fin k → ℝ) (ha : ∀ i, 0 ≤ a i)
    (h : ∀ i, a i ≤ b i + c i) :
    Real.sqrt (∑ i, a i ^ 2) ≤ Real.sqrt (∑ i, b i ^ 2) + Real.sqrt (∑ i, c i ^ 2) := by
  have hA2 : Real.sqrt (∑ i, b i ^ 2) ^ 2 = ∑ i, b i ^ 2 :=
    Real.sq_sqrt (Finset.sum_nonneg fun i _ => sq_nonneg _)
  have hB2 : Real.sqrt (∑ i, c i ^ 2) ^ 2 = ∑ i, c i ^ 2 :=
    Real.sq_sqrt (Finset.sum_nonneg fun i _ => sq_nonneg _)
  have hbc : ∑ i, b i * c i ≤ Real.sqrt (∑ i, b i ^ 2) * Real.sqrt (∑ i, c i ^ 2) :=
    (le_abs_self _).trans (abs_sum_mul_le_sqrt_sum_sq_mul_sqrt_sum_sq k b c)
  have hsq : ∑ i, a i ^ 2 ≤ ∑ i, (b i + c i) ^ 2 :=
    Finset.sum_le_sum fun i _ => by nlinarith [ha i, h i]
  have hexp : ∑ i, (b i + c i) ^ 2 = ∑ i, b i ^ 2 + 2 * ∑ i, b i * c i + ∑ i, c i ^ 2 := by
    rw [Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun i _ => by ring
  have hnn : 0 ≤ Real.sqrt (∑ i, b i ^ 2) + Real.sqrt (∑ i, c i ^ 2) := by positivity
  have key : ∑ i, a i ^ 2 ≤ (Real.sqrt (∑ i, b i ^ 2) + Real.sqrt (∑ i, c i ^ 2)) ^ 2 := by
    nlinarith [hsq, hexp, hA2, hB2, hbc]
  calc Real.sqrt (∑ i, a i ^ 2)
      ≤ Real.sqrt ((Real.sqrt (∑ i, b i ^ 2) + Real.sqrt (∑ i, c i ^ 2)) ^ 2) :=
        Real.sqrt_le_sqrt key
    _ = Real.sqrt (∑ i, b i ^ 2) + Real.sqrt (∑ i, c i ^ 2) := Real.sqrt_sq hnn

/-- Engelking 4.2.11: for metrics `ρ i`, each of which is a metric on the metrizable space `X i`,
the function `euclideanProductMetric ρ` of formula (5) is a metric on the finite product. -/
theorem isMetric_euclideanProductMetric {k : ℕ} {X : Fin k → Type u}
    [∀ i, TopologicalSpace (X i)] (ρ : ∀ i, X i → X i → ℝ) (hρ : ∀ i, IsMetricOn (ρ i)) :
    IsMetric (euclideanProductMetric ρ) := by
  have hm : ∀ i, IsMetric (ρ i) := fun i => (hρ i).1
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_⟩
  · intro x
    have h0 : ∀ i, ρ i (x i) (x i) = 0 := fun i => (hm i).1.1 (x i)
    unfold euclideanProductMetric
    simp [h0]
  · intro x y
    exact Real.sqrt_nonneg _
  · intro x y
    unfold euclideanProductMetric
    congr 1
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [(hm i).1.2.2.1 (x i) (y i)]
  · intro x y z
    unfold euclideanProductMetric
    exact sqrt_sum_sq_le_add (fun i => ρ i (x i) (z i)) (fun i => ρ i (x i) (y i))
      (fun i => ρ i (y i) (z i)) (fun i => (hm i).1.2.1 (x i) (z i))
      (fun i => (hm i).1.2.2.2 (x i) (y i) (z i))
  · intro x y h
    unfold euclideanProductMetric at h
    have hS : ∑ i, ρ i (x i) (y i) ^ 2 ≤ 0 := Real.sqrt_eq_zero'.1 h
    have hS0 : ∑ i, ρ i (x i) (y i) ^ 2 = 0 :=
      le_antisymm hS (Finset.sum_nonneg fun i _ => sq_nonneg _)
    funext i
    have hi := (Finset.sum_eq_zero_iff_of_nonneg fun i _ => sq_nonneg (ρ i (x i) (y i))).1
      hS0 i (Finset.mem_univ i)
    exact (hm i).2 (x i) (y i) ((pow_eq_zero_iff two_ne_zero).1 hi)

/-- A small ball `{z | ρ x z < δ}` of a metric `ρ` on `X` is open for the given topology. -/
private lemma isOpen_ball_of_isMetricOn_I4_2_11 {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ}
    (hρ : IsMetricOn ρ) (x : X) (δ : ℝ) : IsOpen {z | ρ x z < δ} := by
  have h : @IsOpen X (metricTopology ρ) {z | ρ x z < δ} := by
    rw [isOpen_metricTopology_iff]
    intro z hz
    have hz' : ρ x z < δ := hz
    refine ⟨δ - ρ x z, by linarith, fun y hy => ?_⟩
    have htri := hρ.1.1.2.2.2 x z y
    show ρ x y < δ
    linarith
  rwa [hρ.2] at h

/-- Finitely many positive reals have a common positive lower bound. -/
private lemma exists_pos_le_all {k : ℕ} (r : Fin k → ℝ) (hr : ∀ a, 0 < r a) :
    ∃ δ > 0, ∀ a, δ ≤ r a := by
  classical
  have key : ∀ s : Finset (Fin k), ∃ δ > 0, ∀ a ∈ s, δ ≤ r a := by
    intro s
    refine Finset.induction_on s ?_ ?_
    · exact ⟨1, one_pos, fun a ha => by simp at ha⟩
    · intro a s _ ih
      obtain ⟨δ, hδ, hle⟩ := ih
      refine ⟨min δ (r a), lt_min hδ (hr a), fun b hb => ?_⟩
      rcases Finset.mem_insert.1 hb with rfl | hb'
      · exact min_le_right _ _
      · exact (min_le_left _ _).trans (hle b hb')
  obtain ⟨δ, hδ, hle⟩ := key Finset.univ
  exact ⟨δ, hδ, fun a => hle a (Finset.mem_univ a)⟩

/-- If `0 ≤ tₐ < r / (k+1)` for all `a` in a `k`-element index set, then `∑ tₐ² < r²`. -/
private lemma sum_sq_lt_of_lt {k : ℕ} (t : Fin k → ℝ) (hnn : ∀ a, 0 ≤ t a) {r : ℝ} (hr : 0 < r)
    (h : ∀ a, t a < r / ((k : ℝ) + 1)) : ∑ a, t a ^ 2 < r ^ 2 := by
  have hδ : ∀ a, t a ^ 2 ≤ (r / ((k : ℝ) + 1)) ^ 2 := fun a => by
    nlinarith [h a, hnn a]
  calc ∑ a, t a ^ 2 ≤ ∑ _a : Fin k, (r / ((k : ℝ) + 1)) ^ 2 :=
        Finset.sum_le_sum fun a _ => hδ a
    _ = (k : ℝ) * (r / ((k : ℝ) + 1)) ^ 2 := by simp
    _ < r ^ 2 := by
      rw [div_pow, ← mul_div_assoc, div_lt_iff₀ (by positivity)]
      nlinarith [mul_pos (pow_pos hr 2) (by positivity : (0 : ℝ) < (k : ℝ) ^ 2 + k + 1)]

/-- Engelking 4.2.11: the metric of formula (5) induces the Cartesian product topology on the
finite product of the spaces `X i`. -/
theorem metricTopology_euclideanProductMetric_eq_pi {k : ℕ} {X : Fin k → Type u}
    [∀ i, TopologicalSpace (X i)] (ρ : ∀ i, X i → X i → ℝ) (hρ : ∀ i, IsMetricOn (ρ i)) :
    metricTopology (euclideanProductMetric ρ) = (inferInstance : TopologicalSpace (∀ i, X i)) := by
  have hnn : ∀ a (u v : X a), 0 ≤ ρ a u v := fun a u v => (hρ a).1.1.2.1 u v
  ext U
  rw [isOpen_metricTopology_iff, isOpen_pi_iff']
  constructor
  · intro hU p hp
    obtain ⟨r, hr, hball⟩ := hU p hp
    refine ⟨fun a => {z : X a | ρ a (p a) z < r / ((k : ℝ) + 1)}, fun a => ⟨?_, ?_⟩, ?_⟩
    · exact isOpen_ball_of_isMetricOn_I4_2_11 (hρ a) (p a) _
    · show ρ a (p a) (p a) < _
      rw [(hρ a).1.1.1 (p a)]
      have hk1 : (0 : ℝ) < (k : ℝ) + 1 := by positivity
      exact div_pos hr hk1
    · intro z hz
      have hz' : ∀ a, ρ a (p a) (z a) < r / ((k : ℝ) + 1) := fun a => Set.mem_univ_pi.1 hz a
      apply hball
      unfold euclideanProductMetric
      rw [Real.sqrt_lt' hr]
      exact sum_sq_lt_of_lt (fun a => ρ a (p a) (z a)) (fun a => hnn a _ _) hr hz'
  · intro hU p hp
    obtain ⟨u, hu, hsub⟩ := hU p hp
    have hopen : ∀ a, ∃ r > 0, ∀ z, ρ a (p a) z < r → z ∈ u a := by
      intro a
      have h' : @IsOpen (X a) (metricTopology (ρ a)) (u a) := by
        rw [(hρ a).2]
        exact (hu a).1
      exact isOpen_metricTopology_iff.1 h' (p a) (hu a).2
    choose r hr hball using hopen
    obtain ⟨δ, hδ, hδle⟩ := exists_pos_le_all r hr
    have hterm : ∀ (z : ∀ i, X i) (a : Fin k),
        ρ a (p a) (z a) ≤ euclideanProductMetric ρ p z := by
      intro z a
      unfold euclideanProductMetric
      exact (le_abs_self _).trans (Real.abs_le_sqrt
        (Finset.single_le_sum (f := fun b => ρ b (p b) (z b) ^ 2)
          (fun b _ => sq_nonneg _) (Finset.mem_univ a)))
    refine ⟨δ, hδ, fun z hz => hsub (Set.mem_univ_pi.2 fun a => ?_)⟩
    exact hball a (z a) (lt_of_lt_of_le (lt_of_le_of_lt (hterm z a) hz) (hδle a))

/-- Engelking 4.2.11 (consequence for `ℝ^n`): the Cartesian product topology on Euclidean `n`-space
`ℝ^n = Fin n → ℝ` coincides with the topology induced by the natural metric, that is, the metric of
formula (5) built from `ρ_i(x_i, y_i) = |x_i − y_i|`. -/
theorem metricTopology_euclideanProductMetric_real_eq_pi (n : ℕ) :
    metricTopology (euclideanProductMetric (X := fun _ : Fin n => ℝ)
      (fun _ => (dist : ℝ → ℝ → ℝ))) = (inferInstance : TopologicalSpace (Fin n → ℝ)) := by
  apply metricTopology_euclideanProductMetric_eq_pi
  intro i
  exact ⟨isMetric_dist, metricTopology_dist⟩

/-- Engelking 4.2.11 (consequence for `ℝ^n`): a subset of `ℝ^n` is bounded in the sense of §3.2
(`IsBoundedRn`) if and only if it is bounded in the metric space `(ℝ^n, ρ)` for the natural metric `ρ`
of formula (5) built from `ρ_i(x_i, y_i) = |x_i − y_i|`. -/
theorem isBoundedRn_iff_isBoundedSet_euclideanProductMetric_real (n : ℕ) (A : Set (Fin n → ℝ)) :
    IsBoundedRn A ↔ IsBoundedSet (euclideanProductMetric (X := fun _ : Fin n => ℝ)
      (fun _ => (dist : ℝ → ℝ → ℝ))) A := by
  have hd : ∀ x y : Fin n → ℝ, euclideanProductMetric (X := fun _ : Fin n => ℝ)
      (fun _ => (dist : ℝ → ℝ → ℝ)) x y = Real.sqrt (∑ i, |x i - y i| ^ 2) := by
    intro x y
    simp only [euclideanProductMetric, Real.dist_eq]
  have hterm : ∀ (x y : Fin n → ℝ) (i : Fin n), |x i - y i| ≤
      euclideanProductMetric (X := fun _ : Fin n => ℝ) (fun _ => (dist : ℝ → ℝ → ℝ)) x y := by
    intro x y i
    rw [hd]
    calc |x i - y i| = Real.sqrt (|x i - y i| ^ 2) := (Real.sqrt_sq (abs_nonneg _)).symm
      _ ≤ Real.sqrt (∑ j, |x j - y j| ^ 2) :=
        Real.sqrt_le_sqrt (Finset.single_le_sum (f := fun j => |x j - y j| ^ 2)
          (fun j _ => sq_nonneg _) (Finset.mem_univ i))
  constructor
  · rintro ⟨a, b, h⟩
    unfold IsBoundedSet diam
    refine lt_of_le_of_lt (b := ENNReal.ofReal (Real.sqrt (∑ _i : Fin n, (b - a) ^ 2))) ?_
      ENNReal.ofReal_lt_top
    refine iSup₂_le fun x hx => iSup₂_le fun y hy => ENNReal.ofReal_le_ofReal ?_
    rw [hd]
    refine Real.sqrt_le_sqrt (Finset.sum_le_sum fun i _ => ?_)
    have hxi := Set.mem_Icc.1 (Set.mem_univ_pi.1 (h hx) i)
    have hyi := Set.mem_Icc.1 (Set.mem_univ_pi.1 (h hy) i)
    have h1 : |x i - y i| ≤ b - a :=
      abs_sub_le_iff.2 ⟨by linarith, by linarith⟩
    nlinarith [abs_nonneg (x i - y i), h1]
  · intro hA
    have hA' : diam (euclideanProductMetric (X := fun _ : Fin n => ℝ)
        (fun _ => (dist : ℝ → ℝ → ℝ))) A < ⊤ := hA
    rcases A.eq_empty_or_nonempty with rfl | ⟨x0, hx0⟩
    · exact ⟨0, 0, Set.empty_subset _⟩
    · have key : ∀ x ∈ A, euclideanProductMetric (X := fun _ : Fin n => ℝ)
          (fun _ => (dist : ℝ → ℝ → ℝ)) x0 x ≤ (diam (euclideanProductMetric
            (X := fun _ : Fin n => ℝ) (fun _ => (dist : ℝ → ℝ → ℝ))) A).toReal := by
        intro x hx
        rw [← ENNReal.ofReal_le_iff_le_toReal (ne_of_lt hA')]
        exact le_iSup₂_of_le x0 hx0 (le_iSup₂_of_le x hx le_rfl)
      refine ⟨-(∑ j, |x0 j| + (diam (euclideanProductMetric
          (X := fun _ : Fin n => ℝ) (fun _ => (dist : ℝ → ℝ → ℝ))) A).toReal),
        ∑ j, |x0 j| + (diam (euclideanProductMetric
          (X := fun _ : Fin n => ℝ) (fun _ => (dist : ℝ → ℝ → ℝ))) A).toReal, ?_⟩
      intro x hx
      refine Set.mem_univ_pi.2 fun i => Set.mem_Icc.2 ?_
      have h1 := abs_le.1 ((hterm x0 x i).trans (key x hx))
      have h2 : |x0 i| ≤ ∑ j, |x0 j| :=
        Finset.single_le_sum (f := fun j => |x0 j|) (fun j _ => abs_nonneg _) (Finset.mem_univ i)
      have h3 := le_abs_self (x0 i)
      have h4 := neg_abs_le (x0 i)
      constructor <;> linarith [h1.1, h1.2]

end Engelking

end I4_2_11

section I4_2_19

open Set Topology
namespace Engelking

universe u

/-- Private helper: for a metric `ρ` inducing the topology of `Y`, the sets `{z | ρ c z < s}` are open. -/
private theorem isOpen_ballMetric {Y : Type u} [TopologicalSpace Y] {ρ : Y → Y → ℝ} (hρ : IsMetricOn ρ)
    (c : Y) (s : ℝ) : IsOpen {z | ρ c z < s} := by
  have h : @IsOpen Y (metricTopology ρ) {z | ρ c z < s} := by
    rw [isOpen_metricTopology_iff]
    intro z hz
    have hz' : ρ c z < s := hz
    refine ⟨s - ρ c z, by linarith, fun y hy => ?_⟩
    have htri := hρ.1.1.2.2.2 c z y
    show ρ c y < s
    linarith
  rwa [hρ.2] at h

/-- Private helper: a bound on the distances in a set `A` gives a bound on its diameter. -/
private theorem diam_le_ofReal_of_forall {Y : Type u} {ρ : Y → Y → ℝ} {A : Set Y} {M : ℝ}
    (h : ∀ a ∈ A, ∀ b ∈ A, ρ a b ≤ M) : diam ρ A ≤ ENNReal.ofReal M :=
  iSup₂_le fun a ha => iSup₂_le fun b hb => ENNReal.ofReal_le_ofReal (h a ha b hb)

/-- Private helper: a bounded set has a real bound on the distances between its points. -/
private theorem exists_bound_of_isBoundedSet_I4_2_19 {Y : Type u} {ρ : Y → Y → ℝ} {A : Set Y}
    (h : IsBoundedSet ρ A) : ∃ M : ℝ, ∀ a ∈ A, ∀ b ∈ A, ρ a b ≤ M := by
  refine ⟨(diam ρ A).toReal, fun a ha b hb => ?_⟩
  have hle : ENNReal.ofReal (ρ a b) ≤ diam ρ A :=
    le_iSup₂_of_le a ha (le_iSup₂_of_le b hb le_rfl)
  exact (ENNReal.ofReal_le_iff_le_toReal (ne_top_of_lt h)).1 hle

/-- Engelking 4.2.19. If a sequence of continuous mappings of a topological space `X` into a metric
space `(Y, ρ)` converges uniformly to a mapping `f`, then `f` is continuous. -/
theorem continuous_of_uniformlyConvergesWrt {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {ρ : Y → Y → ℝ} (hρ : IsMetricOn ρ) {fi : ℕ → X → Y} (hfi : ∀ i, Continuous (fi i))
    {f : X → Y} (hunif : UniformlyConvergesWrt ρ fi f) :
    Continuous f := by
  rw [continuous_def]
  intro U hU
  have hU' : @IsOpen Y (metricTopology ρ) U := by
    rw [hρ.2]
    exact hU
  rw [isOpen_iff_forall_mem_open]
  intro x hx
  have hx' : f x ∈ U := hx
  obtain ⟨r, hr, hball⟩ := (isOpen_metricTopology_iff.1 hU') (f x) hx'
  obtain ⟨k, hk⟩ := hunif (r / 3) (div_pos hr (by norm_num))
  refine ⟨(fi k) ⁻¹' {z | ρ (fi k x) z < r / 3}, ?_, ?_, ?_⟩
  · intro x' hx''
    have h1 : ρ (fi k x) (fi k x') < r / 3 := hx''
    have h2 := hk k le_rfl x
    have h3 := hk k le_rfl x'
    have htri1 := hρ.1.1.2.2.2 (f x) (fi k x) (f x')
    have htri2 := hρ.1.1.2.2.2 (fi k x) (fi k x') (f x')
    have hsymm := hρ.1.1.2.2.1 (fi k x') (f x')
    exact hball (f x') (by linarith)
  · exact (hfi k).isOpen_preimage _ (isOpen_ballMetric hρ (fi k x) (r / 3))
  · show ρ (fi k x) (fi k x) < r / 3
    rw [hρ.1.1.1 (fi k x)]
    exact div_pos hr (by norm_num)

/-- Engelking 4.2.19. If a sequence of continuous mappings of a topological space `X` into a metric
space `(Y, ρ)` converges uniformly to a mapping `f`, and every mapping of the sequence is bounded, then
`f` is bounded. -/
theorem isBoundedMapping_of_uniformlyConvergesWrt {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {ρ : Y → Y → ℝ} (hρ : IsMetricOn ρ) {fi : ℕ → X → Y} (hfi : ∀ i, Continuous (fi i))
    {f : X → Y} (hunif : UniformlyConvergesWrt ρ fi f) (hbdd : ∀ i, IsBoundedMapping ρ (fi i)) :
    IsBoundedMapping ρ f := by
  -- The continuity hypotheses are not needed for boundedness; this line only marks `hfi` as used.
  have _ := hfi
  obtain ⟨k, hk⟩ := hunif 1 one_pos
  obtain ⟨D, hD⟩ := exists_bound_of_isBoundedSet_I4_2_19 (hbdd k)
  unfold IsBoundedMapping
  refine lt_of_le_of_lt (diam_le_ofReal_of_forall (M := D + 2) ?_) ENNReal.ofReal_lt_top
  rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩
  have htri1 := hρ.1.1.2.2.2 (f x) (fi k x) (f y)
  have htri2 := hρ.1.1.2.2.2 (fi k x) (fi k y) (f y)
  have hsymm := hρ.1.1.2.2.1 (fi k y) (f y)
  have h1 := hk k le_rfl x
  have h2 := hk k le_rfl y
  have hD' := hD (fi k x) ⟨x, rfl⟩ (fi k y) ⟨y, rfl⟩
  linarith

end Engelking

end I4_2_19

section I4_2_4

open Set Topology
namespace Engelking

universe u

/-- A countable product of metrizable spaces is metrizable (the proof of Mathlib's finite-product
instance, which only uses that the index type is countable). -/
private theorem metrizableSpace_pi_of_countable_I4_2_4 {ι : Type u} [Countable ι] {Y : ι → Type u}
    [∀ i, TopologicalSpace (Y i)] [∀ i, TopologicalSpace.MetrizableSpace (Y i)] :
    TopologicalSpace.MetrizableSpace (∀ i, Y i) := by
  let : ∀ i, UniformSpace (Y i) := fun i => TopologicalSpace.pseudoMetrizableSpaceUniformity (Y i)
  have : ∀ i, Filter.IsCountablyGenerated (uniformity (Y i)) := fun i =>
    TopologicalSpace.pseudoMetrizableSpaceUniformity_countably_generated (Y i)
  have : TopologicalSpace.PseudoMetrizableSpace (∀ i, Y i) := inferInstance
  infer_instance

/-- Engelking 4.2.4. Let `X s` be nonempty for each index `s`. The Cartesian product of the
family is metrizable if and only if every factor is metrizable and there is a countable set
`S₀` of indices such that every factor outside `S₀` is a one-point space. -/
theorem isMetrizable_pi_iff {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hne : ∀ s, Nonempty (X s)) :
    IsMetrizable (∀ s, X s) ↔
      ((∀ s, IsMetrizable (X s)) ∧
        ∃ S₀ : Set S, S₀.Countable ∧ ∀ s, s ∉ S₀ → ∃ p : X s, ∀ x : X s, x = p) := by
  classical
  simp only [isMetrizable_iff_metrizableSpace]
  -- A fixed point of the product, used as a base point.
  obtain ⟨q⟩ : Nonempty (∀ s, X s) := ⟨fun s => (hne s).some⟩
  constructor
  · intro hM
    -- Each factor embeds in the product as a coordinate slice through `q`.
    have hXm : ∀ s, TopologicalSpace.MetrizableSpace (X s) := by
      intro s
      have hemb : IsEmbedding (fun a : X s => Function.update q s a) :=
        Function.LeftInverse.isEmbedding (f := fun y : ∀ s, X s => y s)
          (fun a => by simp) (continuous_apply s) (continuous_const.update s continuous_id)
      exact hemb.metrizableSpace
    refine ⟨hXm, ?_⟩
    refine ⟨{s | ∃ a b : X s, a ≠ b}, ?_, ?_⟩
    · by_contra hc
      -- Choose a basis of neighbourhoods of `q` and finitely many coordinates for each member.
      obtain ⟨b, hb⟩ := (𝓝 q).exists_antitone_basis
      have hcov : ∀ n, ∃ (I : Finset S) (v : ∀ a, Set (X a)),
          (∀ a ∈ I, IsOpen (v a) ∧ q a ∈ v a) ∧ (I : Set S).pi v ⊆ b n := by
        intro n
        have hbn : b n ∈ 𝓝 q := hb.toHasBasis.mem_of_mem trivial
        obtain ⟨t, htb, htopen, hqt⟩ := mem_nhds_iff.1 hbn
        obtain ⟨I, v, hv, hsub⟩ := isOpen_pi_iff.1 htopen q hqt
        exact ⟨I, v, hv, hsub.trans htb⟩
      choose I v hIv hIb using hcov
      have hFc : (⋃ n, (I n : Set S)).Countable :=
        Set.countable_iUnion fun n => (I n).countable_toSet
      obtain ⟨s0, hs0T, hs0F⟩ : ∃ s0, s0 ∈ {s | ∃ a b : X s, a ≠ b} ∧
          s0 ∉ ⋃ n, (I n : Set S) := by
        by_contra hcon
        simp only [not_exists, not_and, not_not] at hcon
        exact hc (Set.Countable.mono hcon hFc)
      obtain ⟨a, a', haa'⟩ := hs0T
      have := hXm s0
      obtain ⟨z, hz⟩ : ∃ z : X s0, z ≠ q s0 := by
        by_cases h : a = q s0
        · exact ⟨a', fun h' => haa' (h.trans h'.symm)⟩
        · exact ⟨a, h⟩
      -- The open set of points whose `s0`-coordinate is not `z`; it contains `q`.
      have hWo : IsOpen ((fun y : ∀ s, X s => y s0) ⁻¹' {z}ᶜ) :=
        (isOpen_compl_singleton).preimage (continuous_apply s0)
      have hqW : q ∈ (fun y : ∀ s, X s => y s0) ⁻¹' {z}ᶜ := hz.symm
      obtain ⟨n, hn⟩ := hb.toHasBasis.mem_iff.1 (hWo.mem_nhds hqW)
      -- The point `q` with `s0`-coordinate changed to `z` lies in `b n`, but not in the set.
      have hmem : Function.update q s0 z ∈ b n := by
        apply hIb n
        rw [Set.mem_pi]
        intro a ha
        have hne : a ≠ s0 := by
          rintro rfl
          exact hs0F (Set.mem_iUnion.2 ⟨n, ha⟩)
        rw [Function.update_of_ne hne]
        exact (hIv n a ha).2
      have := hn.2 hmem
      exact this (by simp)
    · intro s hs
      refine ⟨q s, fun x => ?_⟩
      by_contra hne'
      exact hs ⟨x, q s, hne'⟩
  · rintro ⟨hmet, S₀, hS₀, hsing⟩
    have : Countable S₀ := hS₀.to_subtype
    have : ∀ i : S₀, TopologicalSpace.MetrizableSpace (X i.1) := fun i => hmet i.1
    have hY : TopologicalSpace.MetrizableSpace (∀ i : S₀, X i.1) :=
      metrizableSpace_pi_of_countable_I4_2_4
    -- The projection to the coordinates in `S₀` is a homeomorphism-onto-image, with inverse `G`.
    let E : (∀ s, X s) → (∀ s : S₀, X s) := fun x s => x s.1
    let G : (∀ s : S₀, X s) → (∀ s, X s) := fun y s =>
      if h : s ∈ S₀ then y ⟨s, h⟩ else q s
    have hEc : Continuous E := continuous_pi fun s => continuous_apply s.1
    have hGc : Continuous G := by
      refine continuous_pi fun s => ?_
      by_cases h : s ∈ S₀
      · simp only [G, h, ↓reduceDIte]
        exact continuous_apply _
      · simp only [G, h, ↓reduceDIte]
        exact continuous_const
    have hGE : ∀ x : ∀ s, X s, G (E x) = x := by
      intro x
      funext s
      by_cases h : s ∈ S₀
      · simp only [G, E, h, ↓reduceDIte]
      · obtain ⟨p, hp⟩ := hsing s h
        simp only [G, E, h, ↓reduceDIte]
        rw [hp (q s), hp (x s)]
    have hemb : IsEmbedding E := Function.LeftInverse.isEmbedding hGE hGc hEc
    exact hemb.metrizableSpace

end Engelking

end I4_2_4

section I4_2_D_compact_bounded

open Set Topology
namespace Engelking

universe u

/-- A set on which the metric is bounded by a constant is bounded in the sense of the book. -/
private theorem isBoundedSet_of_le_const {Y : Type u} {ρ : Y → Y → ℝ} {A : Set Y} {C : ℝ}
    (h : ∀ x ∈ A, ∀ y ∈ A, ρ x y ≤ C) : IsBoundedSet ρ A := by
  unfold IsBoundedSet diam
  exact lt_of_le_of_lt (b := ENNReal.ofReal C)
    (iSup₂_le fun x hx => iSup₂_le fun y hy => ENNReal.ofReal_le_ofReal (h x hx y hy))
    ENNReal.ofReal_lt_top

/-- For a compact `X` and continuous `f, g : X → Y`, the function `x ↦ ρ(f x, g x)` is bounded above. -/
private theorem bddAbove_dist_cont {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsCompactSpace X) {ρ : Y → Y → ℝ} (hρ : IsMetricOn ρ) (f g : C(X, Y)) :
    BddAbove (range fun x => ρ (f x) (g x)) := by
  have hc : Continuous (fun x => ρ (f x) (g x)) :=
    (continuous_metric_dist_prod hρ).comp (f.continuous.prodMk g.continuous)
  exact (isBoundedFunction_iff.1 (isBoundedFunction_of_isCompactSpace hX _ hc)).1

/-- Each value `ρ(f x, g x)` is at most the sup distance. -/
private theorem le_supMetric_cont {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsCompactSpace X) {ρ : Y → Y → ℝ} (hρ : IsMetricOn ρ) (f g : C(X, Y)) (x : X) :
    ρ (f x) (g x) ≤ supMetric ρ (f : X → Y) (g : X → Y) := by
  unfold supMetric
  exact le_ciSup (bddAbove_dist_cont hX hρ f g) x

/-- The sup distance is nonnegative. -/
private theorem supMetric_nonneg_cont {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {ρ : Y → Y → ℝ} (hρ : IsMetricOn ρ) (f g : C(X, Y)) :
    0 ≤ supMetric ρ (f : X → Y) (g : X → Y) := by
  have hm : IsMetric ρ := hρ.1
  obtain ⟨⟨_, hnn, _, _⟩, _⟩ := hm
  unfold supMetric
  exact Real.iSup_nonneg fun x => hnn _ _

/-- Engelking 4.2.D.compact-bounded. If `X` is a compact space and `ρ` is a metric on the metrizable space `Y`,
then every continuous mapping of `X` to `Y` is bounded with respect to `ρ`. -/
theorem isBoundedMapping_of_continuous_of_isCompactSpace {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (hX : IsCompactSpace X) (ρ : Y → Y → ℝ) (hρ : IsMetricOn ρ) (f : C(X, Y)) :
    IsBoundedMapping ρ (f : X → Y) := by
  have hm : IsMetric ρ := hρ.1
  obtain ⟨⟨_, _, hsymm, htri⟩, _⟩ := hm
  unfold IsBoundedMapping
  rcases isEmpty_or_nonempty X with hE | ⟨⟨x0⟩⟩
  · apply isBoundedSet_of_le_const (C := 0)
    intro a ha
    obtain ⟨y, _⟩ := ha
    exact isEmptyElim y
  · -- distance to a fixed point is continuous on the compact space, hence bounded
    have hg : Continuous (fun x => ρ (f x) (f x0)) :=
      (continuous_metric_dist_prod hρ).comp (f.continuous.prodMk continuous_const)
    obtain ⟨M, hM⟩ := (isBoundedFunction_iff.1 (isBoundedFunction_of_isCompactSpace hX _ hg)).1
    have hM' : ∀ x, ρ (f x) (f x0) ≤ M := fun x => hM (mem_range_self x)
    apply isBoundedSet_of_le_const (C := 2 * M)
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩
    calc ρ (f a) (f b) ≤ ρ (f a) (f x0) + ρ (f x0) (f b) := htri _ _ _
      _ ≤ M + M := add_le_add (hM' a) ((hsymm _ _).trans_le (hM' b))
      _ = 2 * M := by ring

/-- Engelking 4.2.D.compact-bounded. If `X` is a compact space and `ρ` is a metric on the metrizable space `Y`,
then the sup metric `ρ̂` is a metric on the whole set `Y^X` of continuous mappings. -/
theorem isMetric_supMetric_on_continuous_of_isCompactSpace {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (hX : IsCompactSpace X) (ρ : Y → Y → ℝ) (hρ : IsMetricOn ρ) :
    IsMetric (fun f g : C(X, Y) => supMetric ρ (f : X → Y) (g : X → Y)) := by
  have hm : IsMetric ρ := hρ.1
  obtain ⟨⟨h0, hnn, hsymm, htri⟩, hzero⟩ := hm
  refine ⟨⟨fun f => ?_, fun f g => supMetric_nonneg_cont hρ f g, fun f g => ?_, fun f g k => ?_⟩,
    fun f g h => ?_⟩
  · show supMetric ρ (f : X → Y) (f : X → Y) = 0
    refine le_antisymm ?_ (supMetric_nonneg_cont hρ f f)
    unfold supMetric
    exact Real.iSup_le (fun x => (h0 _).le) le_rfl
  · show supMetric ρ (f : X → Y) (g : X → Y) = supMetric ρ (g : X → Y) (f : X → Y)
    unfold supMetric
    congr 1
    funext x
    exact hsymm _ _
  · show supMetric ρ (f : X → Y) (k : X → Y) ≤
      supMetric ρ (f : X → Y) (g : X → Y) + supMetric ρ (g : X → Y) (k : X → Y)
    unfold supMetric
    refine Real.iSup_le (fun x => ?_)
      (add_nonneg (supMetric_nonneg_cont hρ f g) (supMetric_nonneg_cont hρ g k))
    exact (htri _ (g x) _).trans (add_le_add (le_supMetric_cont hX hρ f g x)
      (le_supMetric_cont hX hρ g k x))
  · have h' : supMetric ρ (f : X → Y) (g : X → Y) = 0 := h
    refine ContinuousMap.ext fun x => hzero _ _ ?_
    have hx := le_supMetric_cont hX hρ f g x
    rw [h'] at hx
    exact le_antisymm hx (hnn _ _)

/-- Engelking 4.2.D.compact-bounded. If `X` is a compact space and `ρ` is a metric on the metrizable space `Y`,
then the set `B(X,(Y,ρ))` of bounded continuous mappings is the whole set `Y^X` of continuous mappings. -/
theorem boundedContinuousMaps_eq_univ_of_isCompactSpace {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (hX : IsCompactSpace X) (ρ : Y → Y → ℝ) (hρ : IsMetricOn ρ) :
    boundedContinuousMaps (X := X) (Y := Y) ρ = univ :=
  Set.eq_univ_of_forall fun f => isBoundedMapping_of_continuous_of_isCompactSpace hX ρ hρ f

end Engelking

end I4_2_D_compact_bounded

section I4_3_13

open Set Topology
namespace Engelking

universe u

/-- Private helper: a bounded mapping has a real bound on the distances between its values. -/
private theorem bound_of_isBoundedMapping {X Y : Type u} {ρ : Y → Y → ℝ} {f : X → Y}
    (h : IsBoundedSet ρ (Set.range f)) : ∃ M : ℝ, ∀ x y : X, ρ (f x) (f y) ≤ M := by
  refine ⟨(diam ρ (Set.range f)).toReal, fun x y => ?_⟩
  have hle : ENNReal.ofReal (ρ (f x) (f y)) ≤ diam ρ (Set.range f) :=
    le_iSup₂_of_le (f x) ⟨x, rfl⟩ (le_iSup₂_of_le (f y) ⟨y, rfl⟩ le_rfl)
  exact (ENNReal.ofReal_le_iff_le_toReal (ne_top_of_lt h)).1 hle

/-- Private helper: the sup distance of two bounded mappings dominates each pointwise distance. -/
private theorem le_supMetric_of_bounded {X Y : Type u} {ρ : Y → Y → ℝ} (hm : IsMetric ρ)
    {f g : X → Y} (hf : IsBoundedSet ρ (Set.range f)) (hg : IsBoundedSet ρ (Set.range g)) (x : X) :
    ρ (f x) (g x) ≤ supMetric ρ f g := by
  have hbdd : BddAbove (Set.range fun y : X => ρ (f y) (g y)) := by
    obtain ⟨Mf, hMf⟩ := bound_of_isBoundedMapping hf
    obtain ⟨Mg, hMg⟩ := bound_of_isBoundedMapping hg
    refine ⟨Mf + ρ (f x) (g x) + Mg, ?_⟩
    rintro _ ⟨y, rfl⟩
    have h1 := hMf y x
    have h2 := hMg x y
    have t1 := hm.1.2.2.2 (f y) (f x) (g y)
    have t2 := hm.1.2.2.2 (f x) (g x) (g y)
    show ρ (f y) (g y) ≤ Mf + ρ (f x) (g x) + Mg
    linarith
  unfold supMetric
  exact le_ciSup hbdd x

/-- Private helper: a Cauchy sequence for the sup metric is pointwise Cauchy, and its pointwise limits
form a uniform limit. -/
private theorem exists_uniform_limit {X Y : Type u} {ρ : Y → Y → ℝ} (hm : IsMetric ρ)
    (hc : IsCompleteMetric ρ) {fi : ℕ → X → Y} (hbd : ∀ i, IsBoundedSet ρ (Set.range (fi i)))
    (hcs : ∀ ε : ℝ, 0 < ε → ∃ k : ℕ, ∀ i : ℕ, k ≤ i → supMetric ρ (fi i) (fi k) ≤ ε) :
    ∃ f : X → Y, UniformlyConvergesWrt ρ fi f := by
  have hpt : ∀ x : X, ∃ y : Y, ConvergesTo ρ (fun i => fi i x) y := by
    intro x
    refine hc (fun i => fi i x) ?_
    unfold IsCauchySeqMetric
    intro ε hε
    obtain ⟨k, hk⟩ := hcs ε hε
    exact ⟨k, fun i hi => le_trans (le_supMetric_of_bounded hm (hbd i) (hbd k) x) (hk i hi)⟩
  choose f hf using hpt
  refine ⟨f, ?_⟩
  unfold UniformlyConvergesWrt
  intro ε hε
  obtain ⟨k, hk⟩ := hcs (ε / 3) (by linarith)
  refine ⟨k, fun i hi x => ?_⟩
  have hpair : ∀ j, k ≤ j → ρ (fi j x) (fi i x) ≤ 2 * (ε / 3) := by
    intro j hj
    have h1 : ρ (fi j x) (fi k x) ≤ ε / 3 :=
      le_trans (le_supMetric_of_bounded hm (hbd j) (hbd k) x) (hk j hj)
    have h2 : ρ (fi i x) (fi k x) ≤ ε / 3 :=
      le_trans (le_supMetric_of_bounded hm (hbd i) (hbd k) x) (hk i hi)
    have h3 : ρ (fi k x) (fi i x) = ρ (fi i x) (fi k x) := hm.1.2.2.1 _ _
    have t := hm.1.2.2.2 (fi j x) (fi k x) (fi i x)
    linarith
  have hlim : Filter.Tendsto (fun j => ρ (f x) (fi j x)) Filter.atTop (nhds 0) := hf x
  have hb : ρ (f x) (fi i x) - 2 * (ε / 3) ≤ 0 := by
    refine ge_of_tendsto hlim (Filter.eventually_atTop.2 ⟨k, fun j hj => ?_⟩)
    have t := hm.1.2.2.2 (f x) (fi j x) (fi i x)
    linarith [hpair j hj]
  linarith

/-- Private helper: members of `boundedContinuousMaps ρ` are bounded mappings. -/
private theorem isBounded_of_mem_boundedContinuousMaps {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {ρ : Y → Y → ℝ} (g : boundedContinuousMaps (X := X) ρ) :
    IsBoundedSet ρ (Set.range ((g.1 : C(X, Y)) : X → Y)) :=
  g.2

/-- Engelking 4.3.13. If `ρ` is a complete metric on a space `Y`, then for every topological space `X`
the set of bounded continuous maps `X → Y`, with the sup metric `ρ̂` (formula (7) of §4.2), is a
complete metric space. -/
theorem isCompleteMetric_supMetric_boundedContinuousMaps {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] {ρ : Y → Y → ℝ}
    (hρ : IsMetricOn ρ) (hc : IsCompleteMetric ρ) :
    IsCompleteMetric
      (fun f g : boundedContinuousMaps ρ => supMetric ρ (f.1 : X → Y) (g.1 : X → Y)) := by
  unfold IsCompleteMetric
  intro s hs
  have hcs : ∀ ε : ℝ, 0 < ε → ∃ k : ℕ, ∀ i : ℕ, k ≤ i →
      supMetric ρ ((s i).1 : X → Y) ((s k).1 : X → Y) ≤ ε := hs
  obtain ⟨f, hf⟩ := exists_uniform_limit (fi := fun i => ((s i).1 : X → Y)) hρ.1 hc
    (fun i => isBounded_of_mem_boundedContinuousMaps (s i)) hcs
  have hcont : Continuous f :=
    continuous_of_uniformlyConvergesWrt hρ (fi := fun i => ((s i).1 : X → Y))
      (fun i => (s i).1.continuous) hf
  have hbounded : IsBoundedMapping ρ f :=
    isBoundedMapping_of_uniformlyConvergesWrt hρ (fi := fun i => ((s i).1 : X → Y))
      (fun i => (s i).1.continuous) hf (fun i => isBounded_of_mem_boundedContinuousMaps (s i))
  refine ⟨⟨⟨f, hcont⟩, hbounded⟩, ?_⟩
  unfold ConvergesTo
  rw [Metric.tendsto_nhds]
  intro ε hε
  obtain ⟨k, hk⟩ := hf (ε / 2) (half_pos hε)
  rw [Filter.eventually_atTop]
  refine ⟨k, fun i hi => ?_⟩
  have hnn : 0 ≤ supMetric ρ f ((s i).1 : X → Y) := by
    unfold supMetric
    exact Real.iSup_nonneg (fun x => hρ.1.1.2.1 _ _)
  have hsup : supMetric ρ f ((s i).1 : X → Y) ≤ ε / 2 := by
    unfold supMetric
    exact Real.iSup_le (fun x => (hk i hi x).le) (by linarith)
  show dist (supMetric ρ f ((s i).1 : X → Y)) 0 < ε
  rw [Real.dist_eq, sub_zero, abs_of_nonneg hnn]
  linarith

end Engelking

end I4_3_13

section I4_3_18

open Set Topology

namespace Engelking

universe u v

/-- Helper: the topology of a metric is Hausdorff. -/
private theorem t2Space_metricTopology {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ) :
    @T2Space X (metricTopology ρ) := by
  let _m := hρ.toMetricSpace
  rw [← IsMetric.toMetricSpace_topology hρ]
  infer_instance

/-- Helper: two continuous maps into a Hausdorff space that agree on a dense set agree everywhere
(the book's argument via the closed set where they agree). -/
private theorem eq_of_dense_of_continuous {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    [T2Space Y] {A : Set X} (hA : Dense A) {f g : X → Y} (hf : Continuous f) (hg : Continuous g)
    (h : ∀ a ∈ A, f a = g a) : ∀ x, f x = g x := by
  have hS : IsClosed {x | f x = g x} := isClosed_eq_set_of_continuous_of_t2Space hf hg
  have hsub : A ⊆ {x | f x = g x} := h
  have hcl := hS.closure_subset_iff.2 hsub
  rw [hA.closure_eq] at hcl
  intro x
  exact hcl (mem_univ x)

/-- Helper: a uniformly continuous map between metric spaces is continuous for the metric topologies. -/
private theorem continuous_of_uniformlyContinuousWrt' {X Y : Type u} {ρ : X → X → ℝ} {σ : Y → Y → ℝ}
    {F : X → Y} (hF : UniformlyContinuousWrt ρ σ F) :
    @Continuous X Y (metricTopology ρ) (metricTopology σ) F := by
  rw [continuous_def]
  intro V hV
  rw [isOpen_metricTopology_iff]
  intro x hx
  obtain ⟨r, hr, hball⟩ := (isOpen_metricTopology_iff.1 hV) (F x) hx
  obtain ⟨δ, hδ, hδF⟩ := hF r hr
  exact ⟨δ, hδ, fun x' hx' => hball _ (hδF x x' hx')⟩

/-- Engelking 4.3.18. Let `(X, ρ)` and `(Y, σ)` be complete metric spaces, with dense subsets `A ⊆ X` and
`B ⊆ Y`. Then every isometry `f` of `(A, ρ_A)` onto `(B, σ_B)` extends to an isometry `F` of `(X, ρ)` onto
`(Y, σ)`, meaning `F` agrees with `f` on `A`. Density is taken in the topologies induced by `ρ` and `σ`. -/
theorem exists_isometry_extension_of_dense_isometry {X Y : Type u}
    (ρ : X → X → ℝ) (σ : Y → Y → ℝ)
    (hρ : IsMetric ρ) (hσ : IsMetric σ)
    (hρc : IsCompleteMetric ρ) (hσc : IsCompleteMetric σ)
    (A : Set X) (B : Set Y)
    (hA : @Dense X (metricTopology ρ) A) (hB : @Dense Y (metricTopology σ) B)
    (f : A → B) (hf : Function.Bijective f)
    (hiso : IsIsometryWrt (restrictMetric ρ A) (restrictMetric σ B) f) :
    ∃ F : X → Y, Function.Bijective F ∧ IsIsometryWrt ρ σ F ∧
      ∀ a : A, F (a : X) = ((f a : B) : Y) := by
  let _tX : TopologicalSpace X := metricTopology ρ
  let _tY : TopologicalSpace Y := metricTopology σ
  have hρO : @IsMetricOn X (metricTopology ρ) ρ := ⟨hρ, rfl⟩
  have hσO : @IsMetricOn Y (metricTopology σ) σ := ⟨hσ, rfl⟩
  have hT2X : @T2Space X (metricTopology ρ) := t2Space_metricTopology hρ
  have hT2Y : @T2Space Y (metricTopology σ) := t2Space_metricTopology hσ
  -- The inverse of `f`, as a map `B → A`, with `f (φ b) = b`.
  obtain ⟨φ, hφ⟩ : ∃ φ : B → A, ∀ b, f (φ b) = b :=
    ⟨fun b => (Equiv.ofBijective f hf).symm b, fun b => Equiv.ofBijective_apply_symm_apply f hf b⟩
  have hφa : ∀ a : A, φ (f a) = a := fun a => hf.1 (hφ (f a))
  -- Step 1: `f`, viewed as a map `A → Y`, is uniformly continuous (it is an isometry).
  have hgu : UniformlyContinuousWrt (restrictMetric ρ A) σ (fun a : A => ((f a : B) : Y)) := by
    intro ε hε
    refine ⟨ε, hε, fun a a' haa' => ?_⟩
    have h1 := hiso a a'
    have h3 : σ ((f a : B) : Y) ((f a' : B) : Y) = restrictMetric ρ A a a' := h1
    show σ ((f a : B) : Y) ((f a' : B) : Y) < ε
    rw [h3]
    exact haa'
  -- Step 2: the inverse `B → X` is uniformly continuous (it is an isometry).
  have hinv : UniformlyContinuousWrt (restrictMetric σ B) ρ (fun b : B => ((φ b : A) : X)) := by
    intro ε hε
    refine ⟨ε, hε, fun b b' hbb' => ?_⟩
    have h1 := hiso (φ b) (φ b')
    rw [hφ b, hφ b'] at h1
    have h3 : ρ ((φ b : A) : X) ((φ b' : A) : X) = σ (b : Y) (b' : Y) := h1.symm
    show ρ ((φ b : A) : X) ((φ b' : A) : X) < ε
    rw [h3]
    exact hbb'
  -- Step 3: extend `f` and its inverse by 4.3.17, using completeness of the target.
  obtain ⟨F0, hF0u, hF0A⟩ := @exists_uniformlyContinuous_extension_of_dense X Y (metricTopology ρ)
    (metricTopology σ) ρ σ hρO hσO hσc A hA (fun a : A => ((f a : B) : Y)) hgu
  obtain ⟨G0, hG0u, hG0B⟩ := @exists_uniformlyContinuous_extension_of_dense Y X (metricTopology σ)
    (metricTopology ρ) σ ρ hσO hρO hρc B hB (fun b : B => ((φ b : A) : X)) hinv
  have hFc := @continuous_of_uniformlyContinuousWrt' X Y ρ σ F0 hF0u
  have hGc := @continuous_of_uniformlyContinuousWrt' Y X σ ρ G0 hG0u
  -- Step 4: `F0` preserves distances. The map `(x, x') ↦ σ(F0 x, F0 x')` and `(x, x') ↦ ρ(x, x')`
  -- are continuous and agree on the dense set `A × A`, hence everywhere.
  have hσcont : Continuous (fun q : Y × Y => σ q.1 q.2) :=
    @continuous_metric_dist_prod Y (metricTopology σ) σ hσO
  have hρcont : Continuous (fun p : X × X => ρ p.1 p.2) :=
    @continuous_metric_dist_prod X (metricTopology ρ) ρ hρO
  have hφc : Continuous (fun p : X × X => σ (F0 p.1) (F0 p.2)) :=
    hσcont.comp ((hFc.comp continuous_fst).prodMk (hFc.comp continuous_snd))
  have hdense : Dense (A ×ˢ A : Set (X × X)) := by
    have := Dense.prod hA hA
    exact this
  have hI : ∀ x x' : X, σ (F0 x) (F0 x') = ρ x x' := by
    have key : ∀ p : X × X, σ (F0 p.1) (F0 p.2) = ρ p.1 p.2 := by
      refine @eq_of_dense_of_continuous (X × X) ℝ _ _ _ (A ×ˢ A) hdense
        (fun p : X × X => σ (F0 p.1) (F0 p.2)) (fun p : X × X => ρ p.1 p.2) hφc hρcont ?_
      intro p hp
      obtain ⟨ha, ha'⟩ := hp
      have e1 : F0 p.1 = ((f ⟨p.1, ha⟩ : B) : Y) := hF0A ⟨p.1, ha⟩
      have e2 : F0 p.2 = ((f ⟨p.2, ha'⟩ : B) : Y) := hF0A ⟨p.2, ha'⟩
      have e3 := hiso ⟨p.1, ha⟩ ⟨p.2, ha'⟩
      show σ (F0 p.1) (F0 p.2) = ρ p.1 p.2
      rw [e1, e2]
      exact e3
    intro x x'
    exact key (x, x')
  -- Step 5: `G0 ∘ F0 = id` and `F0 ∘ G0 = id`, by the same closed-set argument on dense sets.
  have hGF : ∀ x : X, G0 (F0 x) = x := by
    refine @eq_of_dense_of_continuous X X (metricTopology ρ) (metricTopology ρ) hT2X A hA
      (fun x => G0 (F0 x)) id (hGc.comp hFc) continuous_id ?_
    intro a ha
    have e1 : F0 a = ((f ⟨a, ha⟩ : B) : Y) := hF0A ⟨a, ha⟩
    show G0 (F0 a) = a
    rw [e1, hG0B (f ⟨a, ha⟩)]
    show ((φ (f ⟨a, ha⟩) : A) : X) = a
    rw [hφa ⟨a, ha⟩]
  have hFG : ∀ y : Y, F0 (G0 y) = y := by
    refine @eq_of_dense_of_continuous Y Y (metricTopology σ) (metricTopology σ) hT2Y B hB
      (fun y => F0 (G0 y)) id (hFc.comp hGc) continuous_id ?_
    intro b hb
    have e1 : G0 b = ((φ ⟨b, hb⟩ : A) : X) := hG0B ⟨b, hb⟩
    show F0 (G0 b) = b
    rw [e1, hF0A (φ ⟨b, hb⟩)]
    show ((f (φ ⟨b, hb⟩) : B) : Y) = b
    rw [hφ ⟨b, hb⟩]
  refine ⟨F0, ⟨fun x x' h => ?_, fun y => ⟨G0 y, hFG y⟩⟩, fun x y => hI x y, fun a => hF0A a⟩
  rw [← hGF x, ← hGF x', h]

end Engelking

end I4_3_18

section I4_3_2

open Set Topology
namespace Engelking

universe u

/-- Helper (Engelking 4.3.2): a point of the closure of `M` in `metricTopology ρ` lies within any
positive distance of some point of `M`. The open ball about `x` is open, and it meets `M`. -/
private theorem exists_lt_of_mem_closure_metric {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    {M : Set X} {x : X} (hx : x ∈ @closure X (metricTopology ρ) M) {r : ℝ} (hr : 0 < r) :
    ∃ m ∈ M, ρ x m < r := by
  have hopen : @IsOpen X (metricTopology ρ) {y | ρ x y < r} := by
    rw [isOpen_metricTopology_iff]
    intro y hy
    have hy' : ρ x y < r := hy
    refine ⟨r - ρ x y, by linarith, fun z hz => ?_⟩
    have h1 := hρ.1.2.2.2 x y z
    show ρ x z < r
    linarith
  have hxU : x ∈ {y | ρ x y < r} := by
    show ρ x x < r
    rw [hρ.1.1 x]
    exact hr
  obtain ⟨m, hmo, hmM⟩ := (@mem_closure_iff X (metricTopology ρ) x M).1 hx _ hopen hxU
  exact ⟨m, hmM, hmo⟩

/-- Engelking 4.3.2. A subset of a totally bounded metric space, carrying the restricted metric,
is totally bounded. -/
theorem isTotallyBoundedMetric_subset_of_isTotallyBoundedMetric {X : Type u} (ρ : X → X → ℝ)
    (hρ : IsMetric ρ) (hX : IsTotallyBoundedMetric ρ) (M : Set X) :
    IsTotallyBoundedMetric (fun x y : M => ρ (x : X) (y : X)) := by
  intro ε hε
  obtain ⟨A, hAf, hA⟩ := hX (ε / 2) (by positivity)
  rcases isEmpty_or_nonempty (↥M) with hM0 | ⟨⟨m0, hm0⟩⟩
  · exact ⟨∅, Set.finite_empty, fun x => isEmptyElim x⟩
  have hchoose : ∀ a : X, ∃ m : M, (∃ m' : M, ρ a m' < ε / 2) → ρ a m < ε / 2 := by
    intro a
    by_cases h : ∃ m' : M, ρ a m' < ε / 2
    · obtain ⟨m', hm'⟩ := h
      exact ⟨m', fun _ => hm'⟩
    · exact ⟨⟨m0, hm0⟩, fun h' => absurd h' h⟩
  choose f hf using hchoose
  refine ⟨f '' (A ∩ {a | ∃ m : M, ρ a m < ε / 2}), (hAf.subset Set.inter_subset_left).image f,
    fun x => ?_⟩
  obtain ⟨a, haA, hxa⟩ := hA (x : X)
  have hmem : ∃ m : M, ρ a m < ε / 2 := by
    refine ⟨x, ?_⟩
    rw [hρ.1.2.2.1 a (x : X)]
    exact hxa
  refine ⟨f a, ⟨a, ⟨haA, hmem⟩, rfl⟩, ?_⟩
  show ρ (x : X) ((f a : M) : X) < ε
  have h1 := hρ.1.2.2.2 (x : X) (a : X) ((f a : M) : X)
  have h2 := hf a hmem
  linarith

/-- Engelking 4.3.2. If a subset of a metric space is totally bounded in the restricted metric,
then its closure is also totally bounded in the restricted metric. -/
theorem isTotallyBoundedMetric_closure_of_isTotallyBoundedMetric_subset {X : Type u}
    (ρ : X → X → ℝ) (hρ : IsMetric ρ) (M : Set X)
    (hM : IsTotallyBoundedMetric (fun x y : M => ρ (x : X) (y : X))) :
    IsTotallyBoundedMetric (fun x y : @closure X (metricTopology ρ) M => ρ (x : X) (y : X)) := by
  intro ε hε
  obtain ⟨A, hAf, hA⟩ := hM (ε / 2) (by positivity)
  refine ⟨(fun m : M => (⟨(m : X), (@subset_closure X (metricTopology ρ) M) m.2⟩ :
    @closure X (metricTopology ρ) M)) '' A, hAf.image _, fun x => ?_⟩
  obtain ⟨m, hmM, hxm⟩ := exists_lt_of_mem_closure_metric hρ x.2 (half_pos hε)
  obtain ⟨a, haA, hma⟩ := hA ⟨m, hmM⟩
  refine ⟨⟨(a : X), (@subset_closure X (metricTopology ρ) M) a.2⟩, ⟨a, haA, rfl⟩, ?_⟩
  show ρ (x : X) (a : X) < ε
  have h1 := hρ.1.2.2.2 (x : X) m (a : X)
  have h2 : ρ m (a : X) < ε / 2 := hma
  linarith

end Engelking

end I4_3_2

section I4_3_D_oscillation_zero_Gdelta

open Set Topology
namespace Engelking

universe u

/-- Helper: the points `x` that have an open neighbourhood `U` with `δ(f(A ∩ U)) < 1/(n+1)`. -/
private def oscillationLtSet {X : Type u} [TopologicalSpace X] {Y : Type u} (σ : Y → Y → ℝ) (A : Set X)
    (f : A → Y) (n : ℕ) : Set X :=
  {x : X | ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
    diam σ (f '' {a : A | (a : X) ∈ U}) < ENNReal.ofReal (1 / ((n : ℝ) + 1))}

/-- Helper: each `oscillationLtSet` is open, being a union of the open neighbourhoods that witness it. -/
private theorem isOpen_oscillationLtSet {X : Type u} [TopologicalSpace X] {Y : Type u}
    (σ : Y → Y → ℝ) (A : Set X) (f : A → Y) (n : ℕ) : IsOpen (oscillationLtSet σ A f n) := by
  rw [isOpen_iff_forall_mem_open]
  rintro x ⟨U, hUo, hxU, hd⟩
  exact ⟨U, fun y hy => ⟨U, hUo, hy, hd⟩, hUo, hxU⟩

/-- Helper: the zero-oscillation set is the intersection over `n` of the sets `oscillationLtSet`. -/
private theorem oscillationZeroSet_eq_iInter {X : Type u} [TopologicalSpace X] {Y : Type u}
    (σ : Y → Y → ℝ) (A : Set X) (f : A → Y) :
    oscillationZeroSet σ A f = ⋂ n : ℕ, oscillationLtSet σ A f n := by
  ext x
  simp only [oscillationZeroSet, OscillationZeroAt, mem_ofPred_eq, mem_iInter, oscillationLtSet]
  constructor
  · intro h n
    exact h _ (by positivity)
  · intro h ε hε
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    obtain ⟨U, hUo, hxU, hd⟩ := h n
    exact ⟨U, hUo, hxU, lt_trans hd ((ENNReal.ofReal_lt_ofReal_iff hε).2 hn)⟩

/-- Engelking 4.3.D.oscillation-zero-Gdelta. Let `f : A → Y` be a continuous map on a dense subset `A` of a
topological space `X`, where `Y` carries a metric `σ` inducing its topology. The set of points of `X` at which
the oscillation of `f` is zero is a `G_δ`-set. -/
theorem isGδ_oscillationZeroSet {X : Type u} [TopologicalSpace X] {Y : Type u} [TopologicalSpace Y]
    (σ : Y → Y → ℝ) (hσ : IsMetricOn σ) (A : Set X) (hA : Dense A) (f : A → Y) (hf : Continuous f) :
    IsGδ (oscillationZeroSet σ A f) := by
  have _h : IsMetricOn σ ∧ Dense A ∧ Continuous f := ⟨hσ, hA, hf⟩
  rw [oscillationZeroSet_eq_iInter]
  exact IsGδ.iInter_of_isOpen fun n => isOpen_oscillationLtSet σ A f n

/-- Engelking 4.3.D.oscillation-zero-Gdelta. Under the same hypotheses as the `G_δ` statement, the set of
points of `X` at which the oscillation of `f` is zero contains the dense set `A`. -/
theorem subset_oscillationZeroSet {X : Type u} [TopologicalSpace X] {Y : Type u} [TopologicalSpace Y]
    (σ : Y → Y → ℝ) (hσ : IsMetricOn σ) (A : Set X) (hA : Dense A) (f : A → Y) (hf : Continuous f) :
    A ⊆ oscillationZeroSet σ A f := by
  have _h : Dense A := hA
  intro x hx
  obtain ⟨p, rfl⟩ : ∃ p : A, (p : X) = x := ⟨⟨x, hx⟩, rfl⟩
  show OscillationZeroAt σ A f p
  intro ε hε
  -- The ball of radius `ε/4` about `f p` is open in `Y`, so its preimage is relatively open in `A`.
  have hBo : IsOpen {y : Y | σ (f p) y < ε / 4} := by
    rw [← hσ.2, isOpen_metricTopology_iff]
    intro y hy
    have hy' : σ (f p) y < ε / 4 := hy
    refine ⟨ε / 4 - σ (f p) y, by linarith, fun z hz => ?_⟩
    have h1 := hσ.1.1.2.2.2 (f p) y z
    show σ (f p) z < ε / 4
    linarith
  obtain ⟨V, hVo, hVpre⟩ := isOpen_induced_iff.1 (hf.isOpen_preimage _ hBo)
  refine ⟨V, hVo, ?_, ?_⟩
  · have hp : p ∈ f ⁻¹' {y : Y | σ (f p) y < ε / 4} := by
      show σ (f p) (f p) < ε / 4
      rw [hσ.1.1.1]
      linarith
    rw [← hVpre] at hp
    exact hp
  · refine lt_of_le_of_lt ?_ ((ENNReal.ofReal_lt_ofReal_iff hε).2 (by linarith : ε / 2 < ε))
    unfold diam
    refine iSup₂_le ?_
    rintro _ ⟨b, hb, rfl⟩
    refine iSup₂_le ?_
    rintro _ ⟨c, hc, rfl⟩
    apply ENNReal.ofReal_le_ofReal
    have hbB : b ∈ f ⁻¹' {y : Y | σ (f p) y < ε / 4} := by
      rw [← hVpre]
      exact hb
    have hcB : c ∈ f ⁻¹' {y : Y | σ (f p) y < ε / 4} := by
      rw [← hVpre]
      exact hc
    have hb' : σ (f p) (f b) < ε / 4 := hbB
    have hc' : σ (f p) (f c) < ε / 4 := hcB
    have h1 := hσ.1.1.2.2.2 (f b) (f p) (f c)
    have h2 := hσ.1.1.2.2.1 (f b) (f p)
    linarith

end Engelking

end I4_3_D_oscillation_zero_Gdelta

section I4_3_20

open Set Topology

namespace Engelking

universe u

/-- Engelking 4.3.20. Extension theorem: if `Y` is completely metrizable, then every continuous map `f : A → Y`
from a dense subset `A` of a topological space `X` extends to a continuous map `F : B → Y` defined on a `G_δ`-set
`B ⊆ X` that contains `A`. Here the extension condition says `F` agrees with `f` at every point of `A`. -/
theorem exists_gdelta_extension_of_continuous_on_dense (X : Type u) [TopologicalSpace X]
    (Y : Type u) [TopologicalSpace Y] (hY : TopologicalSpace.IsCompletelyMetrizableSpace Y)
    (A : Set X) (hA : Dense A) (f : A → Y) (hf : Continuous f) :
    ∃ B : Set X, IsGδ B ∧ A ⊆ B ∧
      ∃ F : B → Y, Continuous F ∧ ∀ (a : A) (h : (a : X) ∈ B), F ⟨a, h⟩ = f a := by
  -- Pick a complete metric `σ` inducing the topology of `Y`. The set `B` of points of zero oscillation
  -- of `f` is a `G_δ` containing `A`, and Lemma 4.3.16 extends `f` continuously to `B`.
  obtain ⟨σ, hσ, hcomp⟩ := (isCompletelyMetrizableSpace_iff_exists_complete (X := Y)).1 hY
  obtain ⟨F, hFc, hFext⟩ := exists_continuous_extension_on_oscillationZeroSet σ hσ hcomp A hA f hf
  exact ⟨oscillationZeroSet σ A f, isGδ_oscillationZeroSet σ hσ A hA f hf,
    subset_oscillationZeroSet σ hσ A hA f hf, F, hFc, hFext⟩

end Engelking

end I4_3_20

section I4_3_21

open Set Topology

namespace Engelking

universe u

/-- A map with a continuous two-sided inverse is a homeomorphism. -/
private lemma isHomeomorphism_of_inv {P Q : Type*} [TopologicalSpace P] [TopologicalSpace Q]
    (F : P → Q) (G : Q → P) (hF : Continuous F) (hG : Continuous G)
    (hGF : ∀ p, G (F p) = p) (hFG : ∀ q, F (G q) = q) : IsHomeomorphism F :=
  ⟨hF, ⟨fun p p' h => (hGF p).symm.trans ((congrArg G h).trans (hGF p')), fun q => ⟨G q, hFG q⟩⟩,
    G, hGF, hG⟩

/-- The image in `X` of a `G_δ` subset of a `G_δ` subspace `B₀` is a `G_δ` subset of `X`. -/
private lemma isGδ_val_image {X : Type u} [TopologicalSpace X] {B₀ : Set X} (hB₀ : IsGδ B₀)
    {S : Set B₀} (hS : IsGδ S) : IsGδ (Subtype.val '' S) := by
  obtain ⟨U, hU, hSU⟩ := isGδ_iff_eq_iInter_nat.1 hS
  choose V hVo hVU using fun n => (isOpen_induced_iff.1 (hU n))
  have hEq : Subtype.val '' S = B₀ ∩ ⋂ n, V n := by
    ext x
    constructor
    · rintro ⟨b, hb, rfl⟩
      rw [hSU] at hb
      refine ⟨b.2, mem_iInter.2 fun n => ?_⟩
      have h := mem_iInter.1 hb n
      rw [← hVU n] at h
      exact h
    · rintro ⟨hx, hV⟩
      refine ⟨⟨x, hx⟩, ?_, rfl⟩
      rw [hSU]
      refine mem_iInter.2 fun n => ?_
      rw [← hVU n]
      exact mem_iInter.1 hV n
  rw [hEq]
  exact hB₀.inter (IsGδ.iInter_of_isOpen hVo)

/-- If `A ⊆ B ⊆ cl A`, then `A` is dense in `B`. -/
private lemma dense_preimage_val' {X : Type u} [TopologicalSpace X] {A B : Set X}
    (hAB : A ⊆ B) (hB : B ⊆ closure A) : Dense (Subtype.val ⁻¹' A : Set B) := by
  rw [dense_iff_closure_eq, Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image,
    Subtype.image_preimage_coe, inter_eq_right.2 hAB]
  exact eq_univ_of_forall fun x => hB x.2

/-- Core argument of the dense case: two continuous maps which are mutually inverse on dense sets
are inverse to each other on the `G_δ`-set where the composite is defined. -/
private theorem key_lemma {X Y : Type u} [TopologicalSpace X] [T2Space X] [TopologicalSpace Y]
    (A : Set X) (hA : Dense A) (B₀ : Set X) (hAB₀ : A ⊆ B₀) (D₀ : Set Y)
    (F₀ : B₀ → Y) (G₀ : D₀ → X) (hF₀c : Continuous F₀) (hG₀c : Continuous G₀)
    (hAB : ∀ (a : X) (_ha : a ∈ A) (hb : a ∈ B₀),
      ∃ hd : F₀ ⟨a, hb⟩ ∈ D₀, (G₀ ⟨F₀ ⟨a, hb⟩, hd⟩ : X) = a) :
    ∀ (s : B₀) (hs : F₀ s ∈ D₀), (G₀ ⟨F₀ s, hs⟩ : X) = s := by
  set B : Set X := Subtype.val '' (F₀ ⁻¹' D₀ : Set B₀) with hBdef
  have hBB₀ : ∀ x ∈ B, x ∈ B₀ := by
    rintro _ ⟨s, _, rfl⟩
    exact s.2
  have hBD : ∀ x (hx : x ∈ B), F₀ ⟨x, hBB₀ x hx⟩ ∈ D₀ := by
    rintro _ ⟨s, hs, rfl⟩
    exact hs
  let p : B → B₀ := fun x => ⟨x.1, hBB₀ x.1 x.2⟩
  let q : B → D₀ := fun x => ⟨F₀ (p x), hBD x.1 x.2⟩
  have hp : Continuous p := Continuous.subtype_mk continuous_subtypeVal (fun x => hBB₀ x.1 x.2)
  have hq : Continuous q := Continuous.subtype_mk (hF₀c.comp hp) (fun x => hBD x.1 x.2)
  have hψ : Continuous (fun x : B => G₀ (q x)) := hG₀c.comp hq
  have hAsub : A ⊆ B := by
    intro a ha
    obtain ⟨hd, -⟩ := hAB a ha (hAB₀ ha)
    exact ⟨⟨a, hAB₀ ha⟩, hd, rfl⟩
  have hBcl : B ⊆ closure A := fun x _ => by
    rw [hA.closure_eq]
    exact mem_univ x
  have hdense : Dense (Subtype.val ⁻¹' A : Set B) := dense_preimage_val' hAsub hBcl
  have hEqA : ∀ a : B, a.1 ∈ A → (G₀ (q a) : X) = a.1 := by
    intro a ha
    obtain ⟨_, h⟩ := hAB a.1 ha (hBB₀ a.1 a.2)
    exact h
  have hEq : (fun x : B => G₀ (q x)) = Subtype.val :=
    Continuous.ext_on hdense hψ continuous_subtypeVal (by
      intro a ha
      exact hEqA a ha)
  intro s hs
  exact congrFun hEq ⟨s.1, ⟨s, hs, rfl⟩⟩

/-- The dense case of Lavrentieff's theorem. -/
private theorem dense_case {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : TopologicalSpace.IsCompletelyMetrizableSpace X)
    (hY : TopologicalSpace.IsCompletelyMetrizableSpace Y)
    (A : Set X) (hA : Dense A) (C : Set Y) (hC : Dense C)
    (f : A → C) (g : C → A) (hf : Continuous f) (hg : Continuous g)
    (hgf : ∀ a, g (f a) = a) (hfg : ∀ c, f (g c) = c) :
    ∃ (B : Set X) (D : Set Y), A ⊆ B ∧ C ⊆ D ∧ IsGδ B ∧ IsGδ D ∧
      ∃ F : ↥B → ↥D, IsHomeomorphism F ∧
        ∀ (a : X) (ha : a ∈ A) (hb : a ∈ B),
          ((F ⟨a, hb⟩ : ↥D) : Y) = ((f ⟨a, ha⟩ : ↥C) : Y) := by
  have : T2Space X := by infer_instance
  have : T2Space Y := by infer_instance
  obtain ⟨B₀, hB₀, hAB₀, F₀, hF₀c, hF₀⟩ :=
    exists_gdelta_extension_of_continuous_on_dense X Y hY A hA (fun a => ((f a : C) : Y))
      (continuous_subtypeVal.comp hf)
  obtain ⟨D₀, hD₀, hCD₀, G₀, hG₀c, hG₀⟩ :=
    exists_gdelta_extension_of_continuous_on_dense Y X hX C hC (fun c => ((g c : A) : X))
      (continuous_subtypeVal.comp hg)
  have hK1 := key_lemma A hA B₀ hAB₀ D₀ F₀ G₀ hF₀c hG₀c (by
    intro a ha hb
    have hfa : F₀ ⟨a, hb⟩ = ((f ⟨a, ha⟩ : C) : Y) := hF₀ ⟨a, ha⟩ hb
    have hmem : F₀ ⟨a, hb⟩ ∈ D₀ := by
      rw [hfa]
      exact hCD₀ (f ⟨a, ha⟩).2
    refine ⟨hmem, ?_⟩
    have h2 : (⟨F₀ ⟨a, hb⟩, hmem⟩ : D₀) = ⟨((f ⟨a, ha⟩ : C) : Y), hCD₀ (f ⟨a, ha⟩).2⟩ :=
      Subtype.ext hfa
    rw [h2, hG₀ (f ⟨a, ha⟩) (hCD₀ (f ⟨a, ha⟩).2)]
    exact congrArg Subtype.val (hgf ⟨a, ha⟩))
  have hK2 := key_lemma C hC D₀ hCD₀ B₀ G₀ F₀ hG₀c hF₀c (by
    intro c hc hd
    have hgc : (G₀ ⟨c, hd⟩ : X) = ((g ⟨c, hc⟩ : A) : X) := hG₀ ⟨c, hc⟩ hd
    have hmem : (G₀ ⟨c, hd⟩ : X) ∈ B₀ := by
      rw [hgc]
      exact hAB₀ (g ⟨c, hc⟩).2
    refine ⟨hmem, ?_⟩
    have h2 : (⟨G₀ ⟨c, hd⟩, hmem⟩ : B₀) = ⟨((g ⟨c, hc⟩ : A) : X), hAB₀ (g ⟨c, hc⟩).2⟩ :=
      Subtype.ext hgc
    rw [h2, hF₀ (g ⟨c, hc⟩) (hAB₀ (g ⟨c, hc⟩).2)]
    exact congrArg Subtype.val (hfg ⟨c, hc⟩))
  set B : Set X := Subtype.val '' (F₀ ⁻¹' D₀ : Set B₀) with hB
  set D : Set Y := Subtype.val '' (G₀ ⁻¹' B₀ : Set D₀) with hD
  have hBB₀ : ∀ x ∈ B, x ∈ B₀ := by
    rintro _ ⟨s, _, rfl⟩
    exact s.2
  have hBD : ∀ x (hx : x ∈ B), F₀ ⟨x, hBB₀ x hx⟩ ∈ D₀ := by
    rintro _ ⟨s, hs, rfl⟩
    exact hs
  have hDB₀ : ∀ y ∈ D, y ∈ D₀ := by
    rintro _ ⟨t, _, rfl⟩
    exact t.2
  have hDB : ∀ y (hy : y ∈ D), G₀ ⟨y, hDB₀ y hy⟩ ∈ B₀ := by
    rintro _ ⟨t, ht, rfl⟩
    exact ht
  have hAsub : A ⊆ B := by
    intro a ha
    have hfa : F₀ ⟨a, hAB₀ ha⟩ = ((f ⟨a, ha⟩ : C) : Y) := hF₀ ⟨a, ha⟩ (hAB₀ ha)
    have hmem : F₀ ⟨a, hAB₀ ha⟩ ∈ D₀ := by
      rw [hfa]
      exact hCD₀ (f ⟨a, ha⟩).2
    exact ⟨⟨a, hAB₀ ha⟩, hmem, rfl⟩
  have hCsub : C ⊆ D := by
    intro c hc
    have hgc : (G₀ ⟨c, hCD₀ hc⟩ : X) = ((g ⟨c, hc⟩ : A) : X) := hG₀ ⟨c, hc⟩ (hCD₀ hc)
    refine ⟨⟨c, hCD₀ hc⟩, ?_, rfl⟩
    show (G₀ ⟨c, hCD₀ hc⟩ : X) ∈ B₀
    rw [hgc]
    exact hAB₀ (g ⟨c, hc⟩).2
  let p : B → B₀ := fun x => ⟨x.1, hBB₀ x.1 x.2⟩
  let q : B → D₀ := fun x => ⟨F₀ (p x), hBD x.1 x.2⟩
  let r : D → D₀ := fun y => ⟨y.1, hDB₀ y.1 y.2⟩
  let s' : D → B₀ := fun y => ⟨G₀ (r y), hDB y.1 y.2⟩
  have kF : ∀ x : B, (G₀ (q x) : X) = x.1 := fun x => hK1 (p x) (hBD x.1 x.2)
  have kG : ∀ y : D, (F₀ (s' y) : Y) = y.1 := fun y => hK2 (r y) (hDB y.1 y.2)
  have hT : ∀ x : B, G₀ (q x) ∈ B₀ := fun x => by
    rw [kF x]
    exact hBB₀ x.1 x.2
  have hS' : ∀ y : D, F₀ (s' y) ∈ D₀ := fun y => by
    rw [kG y]
    exact hDB₀ y.1 y.2
  have hr : Continuous r := Continuous.subtype_mk continuous_subtypeVal (fun y => hDB₀ y.1 y.2)
  have hp : Continuous p := Continuous.subtype_mk continuous_subtypeVal (fun x => hBB₀ x.1 x.2)
  have hq' : Continuous q := Continuous.subtype_mk (hF₀c.comp hp) (fun x => hBD x.1 x.2)
  have hs'c : Continuous s' := Continuous.subtype_mk (hG₀c.comp hr) (fun y => hDB y.1 y.2)
  let F : B → D := fun x => ⟨((q x : D₀) : Y), ⟨q x, hT x, rfl⟩⟩
  let G : D → B := fun y => ⟨G₀ (r y), ⟨s' y, hS' y, rfl⟩⟩
  have hFc : Continuous F :=
    Continuous.subtype_mk (continuous_subtypeVal.comp hq') (fun x => ⟨q x, hT x, rfl⟩)
  have hGc : Continuous G :=
    Continuous.subtype_mk (hG₀c.comp hr) (fun y => ⟨s' y, hS' y, rfl⟩)
  have hGF : ∀ x : B, G (F x) = x := fun x => Subtype.ext (kF x)
  have hFG : ∀ y : D, F (G y) = y := fun y => Subtype.ext (kG y)
  refine ⟨B, D, hAsub, hCsub, ?_, ?_, F, isHomeomorphism_of_inv F G hFc hGc hGF hFG, ?_⟩
  · exact isGδ_val_image hB₀ (IsGδ.preimage hF₀c hD₀)
  · exact isGδ_val_image hD₀ (IsGδ.preimage hG₀c hB₀)
  · intro a ha hb
    exact hF₀ ⟨a, ha⟩ (hAB₀ ha)

/-- Engelking 4.3.21 (Lavrentieff's extension theorem). Between completely metrizable spaces, a
homeomorphism between two arbitrary subspaces extends to a homeomorphism between `G_δ`-supersets of
those subspaces. The extension agrees with the original map on the smaller subspace. -/
theorem exists_gdelta_homeomorphism_extension {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : TopologicalSpace.IsCompletelyMetrizableSpace X)
    (hY : TopologicalSpace.IsCompletelyMetrizableSpace Y)
    (A : Set X) (C : Set Y) (f : ↥A → ↥C) (hf : IsHomeomorphism f) :
    ∃ (B : Set X) (D : Set Y), A ⊆ B ∧ C ⊆ D ∧ IsGδ B ∧ IsGδ D ∧
      ∃ F : ↥B → ↥D, IsHomeomorphism F ∧
        ∀ (a : X) (ha : a ∈ A) (hb : a ∈ B), ((F ⟨a, hb⟩ : ↥D) : Y) = ((f ⟨a, ha⟩ : ↥C) : Y) := by
  obtain ⟨hfc, hfb, g, hgf, hgc⟩ := hf
  have hfg : ∀ c, f (g c) = c := by
    intro c
    obtain ⟨a, rfl⟩ := hfb.2 c
    rw [hgf a]
  have hgf' : ∀ a, g (f a) = a := fun a => hgf a
  have hZ : TopologicalSpace.IsCompletelyMetrizableSpace (closure A) :=
    isClosed_closure.isCompletelyMetrizableSpace
  have hW : TopologicalSpace.IsCompletelyMetrizableSpace (closure C) :=
    isClosed_closure.isCompletelyMetrizableSpace
  set A' : Set (closure A) := Subtype.val ⁻¹' A with hA'def
  set C' : Set (closure C) := Subtype.val ⁻¹' C with hC'def
  have hA' : Dense A' := dense_preimage_val' subset_closure subset_rfl
  have hC' : Dense C' := dense_preimage_val' subset_closure subset_rfl
  have hincA : Continuous (fun x : A' => (⟨x.1.1, x.2⟩ : A)) :=
    Continuous.subtype_mk (continuous_subtypeVal.comp continuous_subtypeVal) (fun x => x.2)
  have hincC : Continuous (fun y : C' => (⟨y.1.1, y.2⟩ : C)) :=
    Continuous.subtype_mk (continuous_subtypeVal.comp continuous_subtypeVal) (fun y => y.2)
  let f' : A' → C' := fun x =>
    ⟨⟨((f ⟨x.1.1, x.2⟩ : C) : Y), subset_closure (f ⟨x.1.1, x.2⟩).2⟩, (f ⟨x.1.1, x.2⟩).2⟩
  let g' : C' → A' := fun y =>
    ⟨⟨((g ⟨y.1.1, y.2⟩ : A) : X), subset_closure (g ⟨y.1.1, y.2⟩).2⟩, (g ⟨y.1.1, y.2⟩).2⟩
  have hf' : Continuous f' :=
    Continuous.subtype_mk
      (Continuous.subtype_mk (continuous_subtypeVal.comp (hfc.comp hincA))
        (fun x => subset_closure (f ⟨x.1.1, x.2⟩).2))
      (fun x => (f ⟨x.1.1, x.2⟩).2)
  have hg' : Continuous g' :=
    Continuous.subtype_mk
      (Continuous.subtype_mk (continuous_subtypeVal.comp (hgc.comp hincC))
        (fun y => subset_closure (g ⟨y.1.1, y.2⟩).2))
      (fun y => (g ⟨y.1.1, y.2⟩).2)
  have hgf'' : ∀ a : A', g' (f' a) = a := by
    intro a
    apply Subtype.ext
    apply Subtype.ext
    show ((g (f ⟨a.1.1, a.2⟩) : A) : X) = a.1.1
    rw [hgf' ⟨a.1.1, a.2⟩]
  have hfg'' : ∀ c : C', f' (g' c) = c := by
    intro c
    apply Subtype.ext
    apply Subtype.ext
    show ((f (g ⟨c.1.1, c.2⟩) : C) : Y) = c.1.1
    rw [hfg ⟨c.1.1, c.2⟩]
  obtain ⟨B', D', hAB', hCD', hB'G, hD'G, F', hF', hF'p⟩ :=
    dense_case hZ hW A' hA' C' hC' f' g' hf' hg' hgf'' hfg''
  obtain ⟨hF'c, hF'b, G', hG'l, hG'c⟩ := hF'
  have hcl : Subtype.val '' B' ⊆ closure A := by
    rintro _ ⟨b, _, rfl⟩
    exact b.2
  have hcl' : Subtype.val '' D' ⊆ closure C := by
    rintro _ ⟨b, _, rfl⟩
    exact b.2
  have memτ : ∀ x : ↥(Subtype.val '' B'), (⟨x.1, hcl x.2⟩ : ↥(closure A)) ∈ B' := by
    rintro ⟨_, b, hb, rfl⟩
    exact hb
  have memσ : ∀ y : ↥(Subtype.val '' D'), (⟨y.1, hcl' y.2⟩ : ↥(closure C)) ∈ D' := by
    rintro ⟨_, b, hb, rfl⟩
    exact hb
  let τ : ↥(Subtype.val '' B') → ↥B' := fun x => ⟨⟨x.1, hcl x.2⟩, memτ x⟩
  let σ : ↥(Subtype.val '' D') → ↥D' := fun y => ⟨⟨y.1, hcl' y.2⟩, memσ y⟩
  have hτ : Continuous τ :=
    Continuous.subtype_mk (Continuous.subtype_mk continuous_subtypeVal (fun x => hcl x.2))
      (fun x => memτ x)
  have hσ : Continuous σ :=
    Continuous.subtype_mk (Continuous.subtype_mk continuous_subtypeVal (fun y => hcl' y.2))
      (fun y => memσ y)
  let F : ↥(Subtype.val '' B') → ↥(Subtype.val '' D') := fun x =>
    ⟨(F' (τ x)).1.1, (F' (τ x)).1, (F' (τ x)).2, rfl⟩
  let G : ↥(Subtype.val '' D') → ↥(Subtype.val '' B') := fun y =>
    ⟨(G' (σ y)).1.1, (G' (σ y)).1, (G' (σ y)).2, rfl⟩
  have hFc : Continuous F :=
    Continuous.subtype_mk (continuous_subtypeVal.comp (continuous_subtypeVal.comp (hF'c.comp hτ)))
      (fun x => ⟨(F' (τ x)).1, (F' (τ x)).2, rfl⟩)
  have hGc : Continuous G :=
    Continuous.subtype_mk (continuous_subtypeVal.comp (continuous_subtypeVal.comp (hG'c.comp hσ)))
      (fun y => ⟨(G' (σ y)).1, (G' (σ y)).2, rfl⟩)
  have hFG' : ∀ s : ↥D', F' (G' s) = s := fun s => by
    obtain ⟨t, rfl⟩ := hF'b.2 s
    rw [hG'l t]
  have hGF2 : ∀ x, G (F x) = x := fun x =>
    Subtype.ext (congrArg (fun t : ↥B' => t.1.1) (hG'l (τ x)))
  have hFG2 : ∀ y, F (G y) = y := fun y =>
    Subtype.ext (congrArg (fun t : ↥D' => t.1.1) (hFG' (σ y)))
  refine ⟨Subtype.val '' B', Subtype.val '' D', ?_, ?_, ?_, ?_, F,
    isHomeomorphism_of_inv F G hFc hGc hGF2 hFG2, ?_⟩
  · intro a ha
    exact ⟨⟨a, subset_closure ha⟩, hAB' (show (⟨a, subset_closure ha⟩ : closure A) ∈ A' from ha), rfl⟩
  · intro c hc
    exact ⟨⟨c, subset_closure hc⟩, hCD' (show (⟨c, subset_closure hc⟩ : closure C) ∈ C' from hc), rfl⟩
  · exact isGδ_val_image isClosed_closure.isGδ hB'G
  · exact isGδ_val_image isClosed_closure.isGδ hD'G
  · intro a ha hb
    exact congrArg Subtype.val (hF'p ⟨a, subset_closure ha⟩ ha (memτ ⟨a, hb⟩))

end Engelking

end I4_3_21

section I4_3_22

open Set Topology
namespace Engelking

universe u

open Classical in
/-- Auxiliary: the distance from `x` to `F`, with the convention that it is `1` when `F` is empty
(so that it is positive everywhere in that case). -/
private noncomputable def dposAux {Y : Type*} [MetricSpace Y] (F : Set Y) (x : Y) : ℝ :=
  if F.Nonempty then Metric.infDist x F else 1

private lemma dposAux_continuous {Y : Type*} [MetricSpace Y] (F : Set Y) :
    Continuous (dposAux F) := by
  unfold dposAux
  split_ifs with h
  · exact Metric.continuous_infDist_pt F
  · exact continuous_const

private lemma dposAux_pos_of_notMem {Y : Type*} [MetricSpace Y] {F : Set Y} (hF : IsClosed F)
    {x : Y} (hx : x ∉ F) : 0 < dposAux F x := by
  unfold dposAux
  split_ifs with h
  · exact (hF.notMem_iff_infDist_pos h).1 hx
  · exact one_pos

private lemma dposAux_eq_zero_of_mem {Y : Type*} [MetricSpace Y] {F : Set Y} {x : Y}
    (hx : x ∈ F) : dposAux F x = 0 := by
  unfold dposAux
  simp [Set.nonempty_of_mem hx, Metric.infDist_zero_of_mem hx]

/-- Engelking 4.3.22. Every `G_δ`-subset `A` of a metrizable space `X` is homeomorphic to a closed subspace
of the product `X × ℝ^ℕ₀`, where `ℝ^ℕ₀` is the Cartesian product of countably many copies of `ℝ`. -/
theorem nonempty_homeomorph_closed_subspace_prod_RN0_of_isGδ {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) {A : Set X} (hA : IsGδ A) :
    ∃ C : Set (X × (ℕ → ℝ)), IsClosed C ∧ Nonempty (A ≃ₜ C) := by
  obtain ⟨ρ, hρ, hτ⟩ := hX
  subst hτ
  let _ : MetricSpace X := hρ.toMetricSpace
  rw [← IsMetric.toMetricSpace_topology hρ] at hA ⊢
  -- Write `A = ⋂ n, U n` with `U n` open; the complement is `⋃ n, (U n)ᶜ`.
  obtain ⟨U, hUo, rfl⟩ := isGδ_iff_eq_iInter_nat.1 hA
  -- The functions `f_i(x) = ρ(x, (U i)ᶜ)`, which are positive exactly on `U i`.
  have hpos : ∀ a ∈ ⋂ n, U n, ∀ i, 0 < dposAux (U i)ᶜ a := by
    intro a ha i
    exact dposAux_pos_of_notMem (hUo i).isClosed_compl (fun h => h (mem_iInter.1 ha i))
  -- A point `p` of the graph-like set has its first coordinate in `A`.
  have hmemC : ∀ p : X × (ℕ → ℝ), (∀ i, p.2 i * dposAux (U i)ᶜ p.1 = 1) → p.1 ∈ ⋂ n, U n := by
    intro p hp
    refine mem_iInter.2 fun i => ?_
    by_contra hi
    have h0 : dposAux (U i)ᶜ p.1 = 0 := dposAux_eq_zero_of_mem (mem_compl hi)
    have h1 := hp i
    rw [h0, mul_zero] at h1
    exact zero_ne_one h1
  refine ⟨{p : X × (ℕ → ℝ) | ∀ i, p.2 i * dposAux (U i)ᶜ p.1 = 1}, ?_, ⟨?_⟩⟩
  · have hset : {p : X × (ℕ → ℝ) | ∀ i, p.2 i * dposAux (U i)ᶜ p.1 = 1} =
        ⋂ i, {p : X × (ℕ → ℝ) | p.2 i * dposAux (U i)ᶜ p.1 = 1} := by
      ext p
      simp
    rw [hset]
    refine isClosed_iInter fun i => isClosed_eq ?_ continuous_const
    exact ((continuous_apply i).comp continuous_snd).mul
      ((dposAux_continuous _).comp continuous_fst)
  · exact
    { toFun := fun a => ⟨((a : X), fun i => 1 / dposAux (U i)ᶜ (a : X)), by
        simp only [Set.mem_ofPred_eq]
        exact fun i => one_div_mul_cancel (hpos (a : X) a.2 i).ne'⟩
      invFun := fun p => ⟨p.1.1, hmemC p.1 p.2⟩
      left_inv := fun a => Subtype.ext rfl
      right_inv := fun p => by
        apply Subtype.ext
        refine Prod.ext rfl ?_
        funext i
        have hp : p.1.2 i * dposAux (U i)ᶜ p.1.1 = 1 := p.2 i
        have hne : dposAux (U i)ᶜ p.1.1 ≠ 0 := (hpos _ (hmemC p.1 p.2) i).ne'
        show 1 / dposAux (U i)ᶜ p.1.1 = p.1.2 i
        rw [div_eq_iff hne]
        exact hp.symm
      continuous_toFun := by
        refine Continuous.subtype_mk (continuous_subtypeVal.prodMk
          (continuous_pi fun i => ?_)) _
        exact continuous_const.div ((dposAux_continuous _).comp continuous_subtypeVal)
          fun a => (hpos (a : X) a.2 i).ne'
      continuous_invFun := (continuous_fst.comp continuous_subtypeVal).subtype_mk _ }

end Engelking

end I4_3_22

section I4_3_8

open Set Topology
namespace Engelking

universe u

/-- If `min(1, t) ≤ δ` with `δ < 1`, then `t ≤ δ`. -/
private theorem le_of_minOne_le' {t δ : ℝ} (hδ : δ < 1) (h : min 1 t ≤ δ) : t ≤ δ := by
  rcases min_cases 1 t with ⟨h1, _⟩ | ⟨h1, _⟩ <;> linarith

/-- If `min(1, t) < δ` with `δ ≤ 1`, then `t < δ`. -/
private theorem lt_of_minOne_lt' {t δ : ℝ} (hδ : δ ≤ 1) (h : min 1 t < δ) : t < δ := by
  rcases min_cases 1 t with ⟨h1, _⟩ | ⟨h1, _⟩ <;> linarith

/-- Convergence of a real sequence to `0` is unchanged by truncation at `1`, for nonnegative terms. -/
private theorem tendsto_zero_minOne_iff' {f : ℕ → ℝ} (hf : ∀ i, 0 ≤ f i) :
    Filter.Tendsto (fun i => min 1 (f i)) Filter.atTop (nhds 0) ↔
      Filter.Tendsto f Filter.atTop (nhds 0) := by
  constructor
  · intro hg
    rw [tendsto_order] at hg ⊢
    refine ⟨fun a ha => Filter.Eventually.of_forall fun i => lt_of_lt_of_le ha (hf i),
      fun a ha => ?_⟩
    have hm : 0 < min a 1 := lt_min ha one_pos
    filter_upwards [hg.2 _ hm] with i hi
    exact lt_of_lt_of_le (lt_of_minOne_lt' (min_le_right a 1) hi) (min_le_left a 1)
  · intro hf'
    have h := Filter.Tendsto.min (tendsto_const_nhds (x := (1 : ℝ))) hf'
    rw [min_eq_right zero_le_one] at h
    exact h

/-- Truncation at `1` leaves the Cauchy sequences of a metric unchanged. -/
private theorem isCauchySeqMetric_minOne_iff {X : Type u} (ρ : X → X → ℝ) (s : ℕ → X) :
    IsCauchySeqMetric (fun x y => min 1 (ρ x y)) s ↔ IsCauchySeqMetric ρ s := by
  constructor
  · intro h ε hε
    obtain ⟨k, hk⟩ := h (min ε (1 / 2)) (lt_min hε (by norm_num))
    refine ⟨k, fun i hi => ?_⟩
    have hδ : min ε (1 / 2) < (1 : ℝ) := lt_of_le_of_lt (min_le_right _ _) (by norm_num)
    have h3 : min 1 (ρ (s i) (s k)) ≤ min ε (1 / 2) := hk i hi
    exact le_trans (le_of_minOne_le' hδ h3) (min_le_left _ _)
  · intro h ε hε
    obtain ⟨k, hk⟩ := h ε hε
    refine ⟨k, fun i hi => ?_⟩
    exact le_trans (min_le_right 1 _) (hk i hi)

/-- The truncated metric `min(1, ρ)` has the same convergent sequences as `ρ`. -/
private theorem convergesTo_minOne_iff {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    (s : ℕ → X) (p : X) :
    ConvergesTo (fun x y => min 1 (ρ x y)) s p ↔ ConvergesTo ρ s p := by
  obtain ⟨⟨_, h2, _, _⟩, _⟩ := hρ
  unfold ConvergesTo
  exact tendsto_zero_minOne_iff' (fun i => h2 p (s i))

/-- Engelking 4.3.8. Every complete metric on a set admits an equivalent complete metric bounded by `1`
(the metric is truncated at `1`). The bound is stated as `≤ 1`, which is the book's reading of "bounded by 1"
in §4.2; the strict reading `δ(X) < 1` would make the claim false (for `ℝ`, the truncated metric has diameter `1`). -/
theorem exists_isMetric_isCompleteMetric_equivalent_le_one (X : Type u) (ρ : X → X → ℝ)
    (hρ : IsMetric ρ) (hc : IsCompleteMetric ρ) :
    ∃ ρ₁ : X → X → ℝ, IsMetric ρ₁ ∧ IsCompleteMetric ρ₁ ∧ EquivalentMetrics ρ ρ₁ ∧
      ∀ x y : X, ρ₁ x y ≤ 1 := by
  refine ⟨fun x y => min 1 (ρ x y), isMetric_minOneMetric hρ, ?_, ?_, fun x y => min_le_left _ _⟩
  · intro s hs
    obtain ⟨p, hp⟩ := hc s ((isCauchySeqMetric_minOne_iff ρ s).1 hs)
    exact ⟨p, (convergesTo_minOne_iff hρ s p).2 hp⟩
  · exact (equivalentMetrics_iff_same_convergence hρ (isMetric_minOneMetric hρ)).2
      (fun x s => (convergesTo_minOne_iff hρ s x).symm)

end Engelking

end I4_3_8

section I4_3_24

open Set Topology

namespace Engelking

universe u

/-- Engelking 4.3.24. If `M` is a subspace of a metrizable space `X` and `M` is completely metrizable
(with the subspace topology), then `M` is a `G_δ`-set in `X`. -/
theorem isGδ_of_isCompletelyMetrizableSpace_subset (X : Type u) [TopologicalSpace X]
    (hX : IsMetrizable X) (M : Set X)
    (hM : TopologicalSpace.IsCompletelyMetrizableSpace M) :
    IsGδ M := by
  classical
  have : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
  have : PerfectlyNormalSpace X := inferInstance
  have : T2Space X := inferInstance
  -- `A` is the set of points of `closure M` that lie in `M`; it is dense in `closure M`.
  let A : Set (closure M) := Subtype.val ⁻¹' M
  have hA : Dense A := by
    rw [dense_iff_closure_eq]
    have h1 : closure A = Subtype.val ⁻¹' closure ((Subtype.val : closure M → X) '' A) :=
      Topology.IsEmbedding.subtypeVal.closure_eq_preimage_closure_image A
    have h2 : (Subtype.val : closure M → X) '' A = M := by
      ext x
      constructor
      · rintro ⟨a, ha, rfl⟩
        exact ha
      · intro hx
        exact ⟨⟨x, subset_closure hx⟩, hx, rfl⟩
    have h5 : Subtype.val ⁻¹' closure M = (univ : Set (closure M)) :=
      Set.eq_univ_of_forall fun a => a.2
    rw [h1, h2, h5]
  -- The identity inclusion of `A` into `M` is continuous.
  have hf : Continuous (fun a : A => (⟨a.1.1, a.2⟩ : M)) :=
    Continuous.subtype_mk (continuous_subtypeVal.comp continuous_subtypeVal) (fun a => a.2)
  -- Theorem 4.3.20 gives a `G_δ` set `B` of `closure M` containing `A`, with a continuous extension `F`.
  obtain ⟨B, hBG, hAB, F, hFc, hFext⟩ :=
    exists_gdelta_extension_of_continuous_on_dense (closure M) M hM A hA
      (fun a => ⟨a.1.1, a.2⟩) hf
  -- Compare `F` with the inclusion of `B`; they agree on `A`, hence everywhere on `B`.
  have hg : Continuous (fun x : B => ((F x : M) : X)) :=
    continuous_subtypeVal.comp hFc
  have h1 : Continuous (fun x : B => ((x.1 : closure M) : X)) :=
    continuous_subtypeVal.comp continuous_subtypeVal
  have hS : IsClosed {x : B | ((F x : M) : X) = ((x.1 : closure M) : X)} :=
    isClosed_eq hg h1
  have hD : Dense (Subtype.val ⁻¹' A : Set B) := by
    rw [dense_iff_closure_eq]
    have h3 : closure (Subtype.val ⁻¹' A : Set B) =
        Subtype.val ⁻¹' closure ((Subtype.val : B → closure M) '' (Subtype.val ⁻¹' A)) :=
      Topology.IsEmbedding.subtypeVal.closure_eq_preimage_closure_image _
    have h4 : (Subtype.val : B → closure M) '' (Subtype.val ⁻¹' A) = A := by
      rw [Subtype.image_preimage_coe, inter_eq_right.2 hAB]
    rw [h3, h4, hA.closure_eq, preimage_univ]
  have hDS : (Subtype.val ⁻¹' A : Set B) ⊆ {x : B | ((F x : M) : X) = ((x.1 : closure M) : X)} := by
    intro x hx
    have key := hFext ⟨x.1, hx⟩ x.2
    exact congrArg Subtype.val key
  have hall : ∀ x : B, ((F x : M) : X) = ((x.1 : closure M) : X) := by
    have hsub := closure_minimal hDS hS
    rw [hD.closure_eq] at hsub
    intro x
    exact hsub (mem_univ x)
  -- Hence `B` consists of points of `M`.
  have hB_sub : ∀ x : B, ((x.1 : closure M) : X) ∈ M := by
    intro x
    have := (F x).2
    rw [hall x] at this
    exact this
  -- Write `B` as a countable intersection of open sets of `closure M`, and then of `X`.
  obtain ⟨W, hWo, hBeq⟩ := isGδ_iff_eq_iInter_nat.1 hBG
  choose V hVo hVf using fun n => isOpen_induced_iff.1 (hWo n)
  have hMeq : M = (⋂ n, V n) ∩ closure M := by
    ext x
    constructor
    · intro hx
      have hyB : (⟨x, subset_closure hx⟩ : closure M) ∈ B := hAB hx
      rw [hBeq] at hyB
      refine ⟨mem_iInter.2 fun n => ?_, subset_closure hx⟩
      have := mem_iInter.1 hyB n
      rw [← hVf n] at this
      exact this
    · rintro ⟨hxV, hxc⟩
      have hyB : (⟨x, hxc⟩ : closure M) ∈ B := by
        rw [hBeq]
        refine mem_iInter.2 fun n => ?_
        rw [← hVf n]
        exact mem_iInter.1 hxV n
      exact hB_sub ⟨⟨x, hxc⟩, hyB⟩
  rw [hMeq]
  exact (IsGδ.iInter_of_isOpen hVo).inter isClosed_closure.isGδ

end Engelking

end I4_3_24

section I4_3_27

open Set Topology
namespace Engelking

universe u

/-- Engelking 4.3.27. Every metric inducing the topology of a compact space is totally bounded. -/
theorem isTotallyBoundedMetric_of_isCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) :
    IsTotallyBoundedMetric ρ := by
  intro ε hε
  -- The open balls B(x, ε) are open in the topology of X, since ρ induces it.
  have hopen : ∀ x : X, IsOpen (openBall ρ x ε) := by
    intro x
    have : @IsOpen X (metricTopology ρ) (openBall ρ x ε) := by
      rw [isOpen_metricTopology_iff]
      intro y hy
      have hxy : ρ x y < ε := hy
      refine ⟨ε - ρ x y, sub_pos.2 hxy, fun z hz => ?_⟩
      show ρ x z < ε
      have := hρ.1.1.2.2.2 x y z
      linarith
    rw [hρ.2] at this
    exact this
  -- Compactness (the quasi-compact part of Engelking's compactness) gives a finite subcover.
  have hcomp : IsCompact (univ : Set X) := isCompact_univ_iff.mpr (isCompactSpace_iff.mp hX).2
  obtain ⟨t, ht⟩ := hcomp.elim_finite_subcover (fun x : X => openBall ρ x ε) hopen
    (fun y _ => mem_iUnion.2 ⟨y, show ρ y y < ε by rw [hρ.1.1.1 y]; exact hε⟩)
  -- The centres form a finite ε-dense set.
  refine ⟨(t : Set X), t.finite_toSet, fun y => ?_⟩
  obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.1 (ht (mem_univ y))
  refine ⟨i, hi, ?_⟩
  show ρ y i < ε
  rw [hρ.1.1.2.2.1 y i]
  exact hyi

end Engelking

end I4_3_27

section I4_3_28

open Set Topology
namespace Engelking

universe u

/-- Engelking 4.3.28. If `X` is a compact space and `ρ` is a metric on `X` (one whose metric topology
is the given topology of `X`), then `(X, ρ)` is a complete metric space. -/
theorem isCompleteMetric_of_compactSpace {X : Type u} [TopologicalSpace X] [CompactSpace X]
    (ρ : X → X → ℝ) (hρ : IsMetricOn ρ) :
    IsCompleteMetric ρ := by
  obtain ⟨hρm, hτ⟩ := hρ
  -- Open balls are open in the topology of `X`, since `ρ` induces it.
  have hopen : ∀ (x : X) (r : ℝ), IsOpen (openBall ρ x r) := by
    intro x r
    have : @IsOpen X (metricTopology ρ) (openBall ρ x r) := by
      rw [isOpen_metricTopology_iff]
      intro y hy
      have hxy : ρ x y < r := hy
      refine ⟨r - ρ x y, sub_pos.2 hxy, fun z hz => ?_⟩
      show ρ x z < r
      have := hρm.1.2.2.2 x y z
      linarith
    rw [hτ] at this
    exact this
  unfold IsCompleteMetric
  intro s hs
  -- The tails of the sequence have closures that are nonempty, closed and decreasing.
  let F : ℕ → Set X := fun n => closure (s '' Ici n)
  have hFanti : ∀ n, F (n + 1) ⊆ F n := fun n =>
    closure_mono (image_mono (Ici_subset_Ici.2 (Nat.le_succ n)))
  have hFne : ∀ n, (F n).Nonempty := fun n =>
    closure_nonempty_iff.2 ((nonempty_Ici).image s)
  -- Cantor's intersection theorem: a decreasing sequence of nonempty compact sets has a common point.
  obtain ⟨p, hp⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed F hFanti hFne
    (isClosed_closure.isCompact) (fun n => isClosed_closure)
  refine ⟨p, ?_⟩
  unfold ConvergesTo
  rw [Metric.tendsto_atTop]
  intro ε hε
  -- Cauchy condition with radius ε/3.
  obtain ⟨k, hk⟩ := hs (ε / 3) (by linarith)
  have hpk : p ∈ F k := mem_iInter.1 hp k
  have hball : p ∈ openBall ρ p (ε / 3) := by
    show ρ p p < ε / 3
    rw [hρm.1.1 p]
    linarith
  -- `p` lies in the closure of the tail, so some tail term is within ε/3 of `p`.
  obtain ⟨y, hyball, hyS⟩ := mem_closure_iff.1 hpk _ (hopen p (ε / 3)) hball
  obtain ⟨i, hi, rfl⟩ := hyS
  have hpi : ρ p (s i) < ε / 3 := hyball
  have hki : k ≤ i := hi
  refine ⟨k, fun j hj => ?_⟩
  have hsymm : ∀ a b : X, ρ a b = ρ b a := hρm.1.2.2.1
  have tri := hρm.1.2.2.2
  have hnn : 0 ≤ ρ p (s j) := hρm.1.2.1 _ _
  have h1 : ρ p (s j) ≤ ρ p (s i) + ρ (s i) (s j) := tri _ _ _
  have h2 : ρ (s i) (s j) ≤ ρ (s i) (s k) + ρ (s k) (s j) := tri _ _ _
  have h3 : ρ (s i) (s k) ≤ ε / 3 := hk i hki
  have h4 : ρ (s k) (s j) ≤ ε / 3 := by
    rw [hsymm]
    exact hk j hj
  rw [Real.dist_eq, sub_zero, abs_of_nonneg hnn]
  linarith

end Engelking

end I4_3_28

section I4_3_3

open Set Topology
namespace Engelking

universe u

/-- Helper: the terms `2^{-(i+1)} ρ_i(x_i, y_i)` of formula (2) are summable. -/
private theorem summable_productTerm' {X : ℕ → Type u} (ρ : ∀ i, X i → X i → ℝ)
    (hnn : ∀ i x y, 0 ≤ ρ i x y) (hle : ∀ i x y, ρ i x y ≤ 1) (x y : ∀ i, X i) :
    Summable (fun i : ℕ => (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i)) := by
  refine Summable.of_nonneg_of_le (fun i => mul_nonneg (by positivity) (hnn i _ _))
    (fun i => mul_le_of_le_one_right (by positivity) (hle i _ _)) ?_
  exact (summable_nat_add_iff 1).mpr summable_geometric_two

/-- Helper: a single term of formula (2) is at most the whole sum. -/
private theorem term_le_productMetric' {X : ℕ → Type u} (ρ : ∀ i, X i → X i → ℝ)
    (hnn : ∀ i x y, 0 ≤ ρ i x y) (hle : ∀ i x y, ρ i x y ≤ 1) (j : ℕ) (x y : ∀ i, X i) :
    (1 / 2 : ℝ) ^ (j + 1) * ρ j (x j) (y j) ≤ productMetric ρ x y := by
  unfold productMetric
  exact (summable_productTerm' ρ hnn hle x y).le_tsum j
    (fun k _ => mul_nonneg (by positivity) (hnn k _ _))

/-- Engelking 4.3.3. Let `(X_i, ρ_i)`, `i = 1, 2, …`, be non-empty metric spaces whose metrics are bounded
by `1`. The Cartesian product with the metric `ρ` of formula (2) (`productMetric`) is totally bounded
if and only if every `(X_i, ρ_i)` is totally bounded. (Lean index `i` is the book's `i + 1`.) -/
theorem isTotallyBoundedMetric_productMetric_iff {X : ℕ → Type u}
    (ρ : ∀ i, X i → X i → ℝ)
    (hρ : ∀ i, IsMetric (ρ i))
    (hne : ∀ i, Nonempty (X i))
    (hbd : ∀ i x y, ρ i x y ≤ 1) :
    IsTotallyBoundedMetric (productMetric ρ) ↔ ∀ i, IsTotallyBoundedMetric (ρ i) := by
  have hnn : ∀ i x y, 0 ≤ ρ i x y := fun i => (hρ i).1.2.1
  -- A base point with coordinates chosen arbitrarily.
  let a : ∀ i, X i := fun i => (hne i).some
  constructor
  · -- Necessity: project an `ε·2^{-(j+1)}`-dense finite set onto the `j`-th coordinate.
    intro hP j ε hε
    obtain ⟨A, hAf, hA⟩ := hP ((1 / 2 : ℝ) ^ (j + 1) * ε) (by positivity)
    refine ⟨(fun y : ∀ i, X i => y j) '' A, hAf.image _, fun x => ?_⟩
    obtain ⟨y, hyA, hy⟩ := hA (Function.update a j x)
    refine ⟨y j, ⟨y, hyA, rfl⟩, ?_⟩
    have h1 := term_le_productMetric' ρ hnn hbd j (Function.update a j x) y
    rw [Function.update_self] at h1
    have hpos : (0 : ℝ) < (1 / 2 : ℝ) ^ (j + 1) := by positivity
    have h2 : (1 / 2 : ℝ) ^ (j + 1) * ρ j x (y j) < (1 / 2 : ℝ) ^ (j + 1) * ε :=
      lt_of_le_of_lt h1 hy
    exact lt_of_mul_lt_mul_left h2 hpos.le
  · -- Sufficiency: approximate each coordinate by finitely many points, keep the first `N`
    -- coordinates varying and freeze the rest at the base point.
    intro hX ε hε
    obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one (half_pos hε) (by norm_num : (1 / 2 : ℝ) < 1)
    choose A hAf hAd using fun i => hX i (ε / 2) (half_pos hε)
    let g : (∀ j : Fin N, X (j : ℕ)) → (∀ i, X i) :=
      fun c i => if h : i < N then c ⟨i, h⟩ else a i
    -- Estimate of the sum: the first `N` terms are small, the tail is at most `2^{-N}`.
    have key : ∀ x y : ∀ i, X i, (∀ i, i < N → ρ i (x i) (y i) < ε / 2) →
        productMetric ρ x y < ε := by
      intro x y hxy
      unfold productMetric
      have hsum := summable_productTerm' ρ hnn hbd x y
      rw [← hsum.sum_add_tsum_nat_add N]
      have hg : ∑ i ∈ Finset.range N, (1 / 2 : ℝ) ^ (i + 1) ≤ 1 := by
        calc ∑ i ∈ Finset.range N, (1 / 2 : ℝ) ^ (i + 1)
            = (∑ i ∈ Finset.range N, (1 / 2 : ℝ) ^ i) * (1 / 2) := by
              rw [Finset.sum_mul]
              exact Finset.sum_congr rfl (fun i _ => pow_succ _ _)
          _ ≤ 2 * (1 / 2) := mul_le_mul_of_nonneg_right (sum_geometric_two_le N) (by norm_num)
          _ = 1 := by norm_num
      have h1 : ∑ i ∈ Finset.range N, (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i) ≤ ε / 2 := by
        calc ∑ i ∈ Finset.range N, (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i)
            ≤ ∑ i ∈ Finset.range N, (1 / 2 : ℝ) ^ (i + 1) * (ε / 2) :=
              Finset.sum_le_sum (fun i hi => mul_le_mul_of_nonneg_left
                (hxy i (Finset.mem_range.mp hi)).le (by positivity))
          _ = (∑ i ∈ Finset.range N, (1 / 2 : ℝ) ^ (i + 1)) * (ε / 2) := (Finset.sum_mul _ _ _).symm
          _ ≤ 1 * (ε / 2) := mul_le_mul_of_nonneg_right hg (by positivity)
          _ = ε / 2 := one_mul _
      have hshift : Summable (fun i : ℕ => (1 / 2 : ℝ) ^ (i + N + 1) * ρ (i + N) (x (i + N)) (y (i + N))) :=
        (summable_nat_add_iff N).mpr hsum
      have h2 : ∑' i : ℕ, (1 / 2 : ℝ) ^ (i + N + 1) * ρ (i + N) (x (i + N)) (y (i + N))
          ≤ (1 / 2 : ℝ) ^ N := by
        calc ∑' i : ℕ, (1 / 2 : ℝ) ^ (i + N + 1) * ρ (i + N) (x (i + N)) (y (i + N))
            ≤ ∑' i : ℕ, (1 / 2 : ℝ) ^ (N + 1) * (1 / 2 : ℝ) ^ i := by
              refine Summable.tsum_le_tsum (fun i => ?_) hshift
                (summable_geometric_two.mul_left _)
              have hp : (1 / 2 : ℝ) ^ (i + N + 1) = (1 / 2 : ℝ) ^ (N + 1) * (1 / 2 : ℝ) ^ i := by
                ring
              calc (1 / 2 : ℝ) ^ (i + N + 1) * ρ (i + N) (x (i + N)) (y (i + N))
                  ≤ (1 / 2 : ℝ) ^ (i + N + 1) * 1 :=
                    mul_le_mul_of_nonneg_left (hbd _ _ _) (by positivity)
                _ = (1 / 2 : ℝ) ^ (N + 1) * (1 / 2 : ℝ) ^ i := by rw [mul_one, hp]
          _ = (1 / 2 : ℝ) ^ (N + 1) * 2 := by rw [tsum_mul_left, tsum_geometric_two]
          _ = (1 / 2 : ℝ) ^ N := by ring
      linarith
    refine ⟨g '' Set.pi univ (fun j : Fin N => A (j : ℕ)), ?_, fun x => ?_⟩
    · exact (Set.Finite.pi (fun j : Fin N => hAf (j : ℕ))).image g
    · choose b hbA hbd using fun i => hAd i (x i)
      refine ⟨fun i => if h : i < N then b i else a i, ⟨fun j : Fin N => b (j : ℕ),
        fun j _ => hbA (j : ℕ), ?_⟩, ?_⟩
      · funext i
        by_cases h : i < N <;> simp [g, h]
      · refine key x _ (fun i hi => ?_)
        simp only [hi, ↓reduceDIte]
        exact hbd i

end Engelking

end I4_3_3

section I4_3_30

open Set Topology
namespace Engelking

universe u

/-- Engelking 4.3.30. Let `(X, ρ)` be a metric space and let `(Z, σ)` be its completion. Then `(Z, σ)`
is a compact space (in the metric topology of `σ`) if and only if `(X, ρ)` is totally bounded. -/
theorem compactSpace_isCompletionOf_iff_isTotallyBoundedMetric {X Z : Type u}
    (ρ : X → X → ℝ) (hρ : IsMetric ρ) (σ : Z → Z → ℝ) (h : IsCompletionOf ρ σ) :
    @CompactSpace Z (metricTopology σ) ↔ IsTotallyBoundedMetric ρ := by
  -- The hypothesis `hρ` is not needed: the isometry already transports everything.
  have _hρ' := hρ
  obtain ⟨hσ, hcomp, f, hiso, hdense⟩ := h
  -- Put the Mathlib metric space structure on `Z` coming from `σ`; its distance is `σ` by definition.
  let : MetricSpace Z := hσ.toMetricSpace
  have hτ : this.toUniformSpace.toTopologicalSpace = metricTopology σ := hσ.toMetricSpace_topology
  have hdenseM : Dense (Set.range f) := by
    rw [← hτ] at hdense
    exact hdense
  -- Every point of `Z` is approximated by points of `f (X)`.
  have hdens : ∀ z : Z, ∀ r : ℝ, 0 < r → ∃ x : X, σ z (f x) < r := by
    intro z r hr
    obtain ⟨_, hball, x, rfl⟩ := Metric.dense_iff.1 hdenseM z r hr
    refine ⟨x, ?_⟩
    have h1 : dist (f x) z < r := Metric.mem_ball.1 hball
    rw [dist_comm] at h1
    exact h1
  have htri : ∀ a b c : Z, σ a c ≤ σ a b + σ b c := fun a b c => hσ.1.2.2.2 a b c
  constructor
  · -- Compact completion implies totally bounded.
    intro hK
    have hKM : CompactSpace Z := by
      rw [← hτ] at hK
      exact hK
    intro ε hε
    obtain ⟨t, _, htf, hcover⟩ := finite_cover_balls_of_compact (@isCompact_univ Z _ hKM)
      (half_pos hε)
    choose g hg using fun z : Z => hdens z (ε / 2) (half_pos hε)
    refine ⟨g '' t, htf.image g, fun x => ?_⟩
    obtain ⟨z, hz, hball⟩ := mem_iUnion₂.1 (hcover (mem_univ (f x)))
    refine ⟨g z, mem_image_of_mem g hz, ?_⟩
    have h1 : dist (f x) z < ε / 2 := Metric.mem_ball.1 hball
    have h2 : σ (f x) z < ε / 2 := h1
    have h3 := htri (f x) z (f (g z))
    have h4 := hg z
    rw [← hiso x (g z)]
    linarith
  · -- Totally bounded implies compact, via completeness.
    intro hb
    have hcompl : CompleteSpace Z := (@isCompleteMetric_dist_iff Z this.toPseudoMetricSpace).1 hcomp
    have htb : TotallyBounded (univ : Set Z) := by
      rw [Metric.totallyBounded_iff]
      intro ε hε
      obtain ⟨A, hAf, hA⟩ := hb (ε / 2) (half_pos hε)
      refine ⟨f '' A, hAf.image f, fun z _ => ?_⟩
      obtain ⟨x, hx⟩ := hdens z (ε / 2) (half_pos hε)
      obtain ⟨x', hx'A, hxx'⟩ := hA x
      refine mem_iUnion₂.2 ⟨f x', mem_image_of_mem f hx'A, Metric.mem_ball.2 ?_⟩
      have h1 : σ (f x) (f x') = ρ x x' := hiso x x'
      have h2 : σ z (f x') ≤ σ z (f x) + σ (f x) (f x') := htri z (f x) (f x')
      show σ z (f x') < ε
      linarith
    have hcpt : IsCompact (univ : Set Z) := htb.isCompact_of_isClosed isClosed_univ
    have hcptM : CompactSpace Z := isCompact_univ_iff.1 hcpt
    rw [← hτ]
    exact hcptM

end Engelking

end I4_3_30

section I4_3_31

open Set Topology
namespace Engelking

universe u

/-- Helper: a finite family of positive reals has a common positive lower bound on any finite index set. -/
private theorem exists_pos_le_finset_I4_3_31 {ι : Type*} (f : ι → ℝ) (hf : ∀ i, 0 < f i) (t : Finset ι) :
    ∃ δ > 0, ∀ i ∈ t, δ ≤ f i := by
  classical
  induction t using Finset.induction_on with
  | empty => exact ⟨1, one_pos, fun i hi => by simp at hi⟩
  | insert a s _ ih =>
    obtain ⟨δ, hδ, h⟩ := ih
    refine ⟨min δ (f a), lt_min hδ (hf a), fun i hi => ?_⟩
    rcases Finset.mem_insert.1 hi with rfl | hi
    · exact min_le_right _ _
    · exact (min_le_left _ _).trans (h i hi)

/-- Helper: the Lebesgue covering argument in a metric space (Engelking's proof of 4.3.31). -/
private theorem lebesgue_aux {Y : Type u} [MetricSpace Y] (𝒜 : Set (Set Y)) (hcov : ⋃₀ 𝒜 = univ)
    (hopen : ∀ U ∈ 𝒜, IsOpen U) (hcompact : IsCompact (univ : Set Y)) :
    ∃ δ > 0, ∀ x : Y, ∃ U ∈ 𝒜, ∀ z : Y, dist x z < δ → z ∈ U := by
  -- For each point `x`, a member of the cover contains a ball of double radius about `x`.
  have hA : ∀ x : Y, ∃ r : ℝ, 0 < r ∧ ∃ U ∈ 𝒜, ∀ z : Y, dist x z < 2 * r → z ∈ U := by
    intro x
    have hx : x ∈ ⋃₀ 𝒜 := by rw [hcov]; exact mem_univ x
    obtain ⟨V, hV, hxV⟩ := hx
    obtain ⟨ε, hε, hsub⟩ := Metric.isOpen_iff.1 (hopen V hV) x hxV
    refine ⟨ε / 2, by positivity, V, hV, fun z hz => hsub (Metric.mem_ball.2 ?_)⟩
    rw [dist_comm]
    linarith [hz]
  choose r hr U hU hsub using hA
  -- Finitely many balls `B(x, r x)` cover `Y`.
  obtain ⟨t, ht⟩ := hcompact.elim_finite_subcover (fun x => Metric.ball x (r x))
    (fun x => Metric.isOpen_ball) (fun x _ => mem_iUnion.2 ⟨x, Metric.mem_ball_self (hr x)⟩)
  obtain ⟨δ, hδ, hle⟩ := exists_pos_le_finset_I4_3_31 r hr t
  refine ⟨δ, hδ, fun x => ?_⟩
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.1 (ht (mem_univ x))
  refine ⟨U y, hU y, fun z hz => hsub y z ?_⟩
  have hxy' : dist x y < r y := Metric.mem_ball.1 hxy
  have hδy : δ ≤ r y := hle y hy
  have htri := dist_triangle y x z
  rw [dist_comm y x] at htri
  linarith

/-- Engelking 4.3.31 (Lebesgue covering theorem). For every open cover `𝒜` of a compact metric space
`(X, ρ)` there is a radius `ε > 0` such that the family of open balls `{B(x, ε)}_{x ∈ X}` refines `𝒜`,
that is, each ball lies in some member of `𝒜`. -/
theorem exists_ball_refinement_of_isOpenCoverSet_of_compactSpace {X : Type u} [TopologicalSpace X]
    [CompactSpace X] (ρ : X → X → ℝ) (hρ : IsMetricOn ρ) (𝒜 : Set (Set X)) (h𝒜 : IsOpenCoverSet 𝒜) :
    ∃ ε : ℝ, 0 < ε ∧ IsRefinement (fun x : X => openBall ρ x ε) (fun U : 𝒜 => (U : Set X)) := by
  -- Put the metric `ρ` on `X` as a `MetricSpace` whose topology is the given one.
  obtain ⟨m, hd, hm⟩ : ∃ m : MetricSpace X, (∀ x y : X, @dist X m.toDist x y = ρ x y) ∧
      m.toUniformSpace.toTopologicalSpace = ‹TopologicalSpace X› :=
    ⟨hρ.1.toMetricSpace, fun x y => rfl, (IsMetric.toMetricSpace_topology hρ.1).trans hρ.2⟩
  have hopen : ∀ U ∈ 𝒜, @IsOpen X m.toUniformSpace.toTopologicalSpace U := fun U hU => by
    rw [hm]; exact h𝒜.2 U hU
  have hcompact : @IsCompact X m.toUniformSpace.toTopologicalSpace univ := by
    rw [hm]; exact isCompact_univ
  obtain ⟨δ, hδ, hball⟩ := @lebesgue_aux X m 𝒜 h𝒜.1 hopen hcompact
  refine ⟨δ, hδ, fun x => ?_⟩
  obtain ⟨U, hU, hsub⟩ := hball x
  refine ⟨⟨U, hU⟩, fun z hz => ?_⟩
  have hz' : ρ x z < δ := hz
  exact hsub z ((hd x z).trans_lt hz')

end Engelking

end I4_3_31

section I4_3_32

open Set Topology
namespace Engelking

universe u

-- Helper: on a compact metric space, a continuous map to a metric space is uniformly continuous
-- for the given metrics (Heine-Cantor, which is the book's Lebesgue-number argument).
private theorem uniformlyContinuous_dist_of_compact {X Y : Type u}
    [PseudoMetricSpace X] [PseudoMetricSpace Y] [CompactSpace X] {f : X → Y} (hf : Continuous f) :
    UniformlyContinuousWrt (dist : X → X → ℝ) (dist : Y → Y → ℝ) f :=
  uniformlyContinuousWrt_dist_iff.mpr (CompactSpace.uniformContinuous_of_continuous hf)

/-- Engelking 4.3.32. A continuous map from a compact metrizable space to a metrizable space is
uniformly continuous with respect to any metrics on the two spaces that induce their topologies.
Here `IsMetricOn ρ` says that `ρ` is a metric on the set `X` whose metric topology is the given
topology of `X`, and `UniformlyContinuousWrt ρ σ f` is uniform continuity in the sense of 4.1.D. -/
theorem uniformlyContinuousWrt_of_continuous_compactMetrizable {X Y : Type u}
    [TopologicalSpace X] [CompactSpace X] [TopologicalSpace Y]
    (hX : IsMetrizable X) (hY : IsMetrizable Y)
    (f : X → Y) (hf : Continuous f)
    (ρ : X → X → ℝ) (hρ : IsMetricOn ρ)
    (σ : Y → Y → ℝ) (hσ : IsMetricOn σ) :
    UniformlyContinuousWrt ρ σ f := by
  -- The metrics `ρ`, `σ` below already witness metrizability, so `hX` and `hY` are not needed.
  have _hXY : IsMetrizable X ∧ IsMetrizable Y := ⟨hX, hY⟩
  -- The metric spaces `(X, ρ)` and `(Y, σ)` carry the given topologies.
  have hXt : hρ.1.toMetricSpace.toPseudoMetricSpace.toUniformSpace.toTopologicalSpace
      = ‹TopologicalSpace X› :=
    (hρ.1.toMetricSpace_topology).trans hρ.2
  have hYt : hσ.1.toMetricSpace.toPseudoMetricSpace.toUniformSpace.toTopologicalSpace
      = ‹TopologicalSpace Y› :=
    (hσ.1.toMetricSpace_topology).trans hσ.2
  have hcX : @CompactSpace X
      hρ.1.toMetricSpace.toPseudoMetricSpace.toUniformSpace.toTopologicalSpace := by
    rw [hXt]
    infer_instance
  have hfc : @Continuous X Y
      hρ.1.toMetricSpace.toPseudoMetricSpace.toUniformSpace.toTopologicalSpace
      hσ.1.toMetricSpace.toPseudoMetricSpace.toUniformSpace.toTopologicalSpace f := by
    rw [hXt, hYt]
    exact hf
  exact @uniformlyContinuous_dist_of_compact X Y hρ.1.toMetricSpace.toPseudoMetricSpace
    hσ.1.toMetricSpace.toPseudoMetricSpace hcX f hfc

end Engelking

end I4_3_32

section I4_3_4

open Set Topology
namespace Engelking

/-! Helpers for the weighted sum `ρ(x,y) = Σ_i 2^{-(i+1)} ρ_i(x_i,y_i)` of formula (2) of 4.2.D.product-metric,
for coordinate metrics bounded by `1`. -/

private theorem hc_summable {X : ℕ → Type} (ρ : ∀ i, X i → X i → ℝ)
    (hnn : ∀ i x y, 0 ≤ ρ i x y) (hle : ∀ i x y, ρ i x y ≤ 1) (x y : ∀ i, X i) :
    Summable (fun i : ℕ => (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i)) := by
  refine Summable.of_nonneg_of_le (fun i => mul_nonneg (by positivity) (hnn i _ _))
    (fun i => mul_le_of_le_one_right (by positivity) (hle i _ _)) ?_
  exact (summable_nat_add_iff 1).mpr summable_geometric_two

/-- A single term of the series is at most the whole sum. -/
private theorem hc_term_le {X : ℕ → Type} (ρ : ∀ i, X i → X i → ℝ)
    (hnn : ∀ i x y, 0 ≤ ρ i x y) (hle : ∀ i x y, ρ i x y ≤ 1) (x y : ∀ i, X i) (i : ℕ) :
    (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i) ≤ productMetric ρ x y :=
  (hc_summable ρ hnn hle x y).le_tsum i (fun j _ => mul_nonneg (by positivity) (hnn j _ _))

/-- Tail estimate: if the first `N` coordinates are `η`-close, the sum is at most `η + 2^{-N}`. -/
private theorem hc_tail_le {X : ℕ → Type} (ρ : ∀ i, X i → X i → ℝ)
    (hnn : ∀ i x y, 0 ≤ ρ i x y) (hle : ∀ i x y, ρ i x y ≤ 1) (x y : ∀ i, X i)
    (N : ℕ) (η : ℝ) (hη : 0 ≤ η) (h : ∀ i, i < N → ρ i (x i) (y i) ≤ η) :
    productMetric ρ x y ≤ η + (1 / 2 : ℝ) ^ N := by
  have hgeo : Summable (fun i : ℕ => (1 / 2 : ℝ) ^ (i + 1)) :=
    (summable_nat_add_iff 1).mpr summable_geometric_two
  have hsum1 : ∑' i : ℕ, (1 / 2 : ℝ) ^ (i + 1) = 1 := by
    have : (fun i : ℕ => (1 / 2 : ℝ) ^ (i + 1)) = fun i => (1 / 2 : ℝ) * (1 / 2 : ℝ) ^ i := by
      funext i
      rw [pow_succ]
      ring
    rw [this, tsum_mul_left, tsum_geometric_two]
    norm_num
  have hgs : Summable (fun i : ℕ => (1 / 2 : ℝ) ^ (i + 1) * (if i < N then η else 1)) := by
    refine Summable.of_nonneg_of_le (fun i => ?_) (fun i => ?_) (hgeo.mul_right (η + 1))
    · apply mul_nonneg (by positivity)
      split_ifs <;> linarith
    · apply mul_le_mul_of_nonneg_left _ (by positivity)
      split_ifs <;> linarith
  have hle' : productMetric ρ x y ≤
      ∑' i : ℕ, (1 / 2 : ℝ) ^ (i + 1) * (if i < N then η else 1) := by
    unfold productMetric
    refine Summable.tsum_le_tsum (fun i => ?_) (hc_summable ρ hnn hle x y) hgs
    split_ifs with hi
    · exact mul_le_mul_of_nonneg_left (h i hi) (by positivity)
    · exact mul_le_mul_of_nonneg_left (hle i _ _) (by positivity)
  have hsplit := hgs.sum_add_tsum_nat_add N
  have hA : ∑ i ∈ Finset.range N, (1 / 2 : ℝ) ^ (i + 1) * (if i < N then η else 1) ≤ η := by
    have hcongr : ∑ i ∈ Finset.range N, (1 / 2 : ℝ) ^ (i + 1) * (if i < N then η else 1)
        = ∑ i ∈ Finset.range N, (1 / 2 : ℝ) ^ (i + 1) * η :=
      Finset.sum_congr rfl fun i hi => by
        simp [Finset.mem_range.1 hi]
    rw [hcongr, ← Finset.sum_mul]
    have hc : ∑ i ∈ Finset.range N, (1 / 2 : ℝ) ^ (i + 1) ≤ 1 :=
      (Summable.sum_le_tsum _ (fun i _ => by positivity) hgeo).trans hsum1.le
    nlinarith [mul_le_mul_of_nonneg_right hc hη]
  have hB : ∑' i : ℕ, (1 / 2 : ℝ) ^ (i + N + 1) * (if i + N < N then η else 1)
      = (1 / 2 : ℝ) ^ N := by
    have : ∀ i : ℕ, (1 / 2 : ℝ) ^ (i + N + 1) * (if i + N < N then η else 1)
        = (1 / 2 : ℝ) ^ N * (1 / 2 : ℝ) ^ (i + 1) := by
      intro i
      have hn : ¬ (i + N < N) := by omega
      simp only [hn, ↓reduceIte]
      ring
    simp_rw [this]
    rw [tsum_mul_left, hsum1, mul_one]
  have hshift : ∑' i : ℕ, (1 / 2 : ℝ) ^ ((i + N) + 1) * (if (i + N) < N then η else 1)
      = ∑' i : ℕ, (1 / 2 : ℝ) ^ (i + N + 1) * (if i + N < N then η else 1) := rfl
  linarith [hle', hsplit, hA, hB, hshift]

/-- The metric of 4.2.D.product-metric with coordinate metrics bounded by `1` is a metric. -/
private theorem hc_isMetric {X : ℕ → Type} (ρ : ∀ i, X i → X i → ℝ)
    (hm : ∀ i, IsMetric (ρ i)) (hle : ∀ i x y, ρ i x y ≤ 1) :
    IsMetric (productMetric ρ) := by
  have hnn : ∀ i (a b : X i), 0 ≤ ρ i a b := fun i a b => (hm i).1.2.1 a b
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_⟩
  · intro x
    have h0 : ∀ i, ρ i (x i) (x i) = 0 := fun i => (hm i).1.1 (x i)
    unfold productMetric
    simp [h0]
  · intro x y
    exact tsum_nonneg fun i => mul_nonneg (by positivity) (hnn i _ _)
  · intro x y
    unfold productMetric
    exact tsum_congr fun i => by rw [(hm i).1.2.2.1 (x i) (y i)]
  · intro x y z
    unfold productMetric
    rw [← Summable.tsum_add (hc_summable ρ hnn hle x y) (hc_summable ρ hnn hle y z)]
    refine Summable.tsum_le_tsum (fun i => ?_) (hc_summable ρ hnn hle x z)
      ((hc_summable ρ hnn hle x y).add (hc_summable ρ hnn hle y z))
    rw [← mul_add]
    exact mul_le_mul_of_nonneg_left ((hm i).1.2.2.2 (x i) (y i) (z i)) (by positivity)
  · intro x y h
    funext i
    have hle0 : (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i) ≤ 0 := by
      have := (hc_summable ρ hnn hle x y).le_tsum i
        (fun j _ => mul_nonneg (by positivity) (hnn j _ _))
      unfold productMetric at h
      rw [h] at this
      exact this
    have hpos : (0 : ℝ) < (1 / 2 : ℝ) ^ (i + 1) := by positivity
    have hr : ρ i (x i) (y i) ≤ 0 := by
      by_contra hc
      have := mul_pos hpos (not_le.mp hc)
      linarith
    exact (hm i).2 (x i) (y i) (le_antisymm hr (hnn i _ _))

/-- Engelking 4.3.4. The Hilbert cube, with the metric `ρ(x, y) = Σ_i 2^{-i} |x_i - y_i|` built from
the usual metric on each factor `I = [0, 1]` (the product metric of 4.2.D.product-metric), is a metric
space (`ρ` is a metric on the cube, inducing its product topology) and is totally bounded. -/
theorem isMetricOn_and_isTotallyBoundedMetric_productMetric_hilbertCube :
    IsMetricOn
      (X := HilbertCube)
      (productMetric (X := fun _ : ℕ => unitInterval)
        (fun _ : ℕ => fun a b : unitInterval => |(a : ℝ) - (b : ℝ)|)) ∧
    IsTotallyBoundedMetric
      (X := HilbertCube)
      (productMetric (X := fun _ : ℕ => unitInterval)
        (fun _ : ℕ => fun a b : unitInterval => |(a : ℝ) - (b : ℝ)|)) := by
  set P : HilbertCube → HilbertCube → ℝ :=
    productMetric (X := fun _ : ℕ => unitInterval)
      (fun _ : ℕ => fun a b : unitInterval => |(a : ℝ) - (b : ℝ)|) with hP
  have hnn : ∀ (i : ℕ) (a b : unitInterval), 0 ≤ |(a : ℝ) - (b : ℝ)| :=
    fun _ a b => abs_nonneg _
  have hle : ∀ (i : ℕ) (a b : unitInterval), |(a : ℝ) - (b : ℝ)| ≤ 1 := by
    intro _ a b
    have ha := a.2
    have hb := b.2
    rw [abs_le]
    constructor <;> linarith [ha.1, ha.2, hb.1, hb.2]
  have hcoordM : IsMetric (fun a b : unitInterval => |(a : ℝ) - (b : ℝ)|) := by
    have h : (fun a b : unitInterval => |(a : ℝ) - (b : ℝ)|) = dist := by
      funext a b
      rw [Subtype.dist_eq, Real.dist_eq]
    rw [h]
    exact isMetric_dist
  have hPmet : IsMetric P :=
    hc_isMetric (X := fun _ : ℕ => unitInterval)
      (fun _ : ℕ => fun a b : unitInterval => |(a : ℝ) - (b : ℝ)|) (fun _ => hcoordM) hle
  -- each coordinate is continuous for the metric topology
  have hcont : ∀ i : ℕ, @Continuous HilbertCube unitInterval (metricTopology P) _ (fun y => y i) := by
    intro i
    rw [continuous_def]
    intro V hV
    rw [isOpen_metricTopology_iff]
    intro y hy
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hV (y i) hy
    refine ⟨ε * (1 / 2 : ℝ) ^ (i + 1), by positivity, fun z hz => hball ?_⟩
    have h1 : (1 / 2 : ℝ) ^ (i + 1) * |(y i : ℝ) - (z i : ℝ)| ≤ P y z :=
      hc_term_le (X := fun _ : ℕ => unitInterval)
        (fun _ : ℕ => fun a b : unitInterval => |(a : ℝ) - (b : ℝ)|) hnn hle y z i
    have hpos : (0 : ℝ) < (1 / 2 : ℝ) ^ (i + 1) := by positivity
    have h2 : (1 / 2 : ℝ) ^ (i + 1) * |(y i : ℝ) - (z i : ℝ)|
        < (1 / 2 : ℝ) ^ (i + 1) * ε := by
      linarith
    have h3 : |(y i : ℝ) - (z i : ℝ)| < ε := lt_of_mul_lt_mul_left h2 hpos.le
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    linarith [abs_sub_comm (z i : ℝ) (y i : ℝ)]
  -- τ-open sets are open in the product topology
  have hopenP : ∀ U : Set HilbertCube, IsOpen[metricTopology P] U → IsOpen U := by
    intro U hU
    rw [isOpen_metricTopology_iff] at hU
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨r, hr, hball⟩ := hU x hx
    obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one (half_pos hr) (by norm_num : (1 / 2 : ℝ) < 1)
    refine ⟨Set.pi (Set.Iio N) (fun i => Metric.ball (x i) (r / 2)), ?_, ?_, ?_⟩
    · intro y hy
      apply hball y
      have hyb : ∀ i, i < N → |(x i : ℝ) - (y i : ℝ)| ≤ r / 2 := by
        intro i hi
        have hyi : y i ∈ Metric.ball (x i) (r / 2) := hy i hi
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_sub_comm] at hyi
        exact hyi.le
      have h3 : P x y ≤ r / 2 + (1 / 2 : ℝ) ^ N :=
        hc_tail_le (X := fun _ : ℕ => unitInterval)
          (fun _ : ℕ => fun a b : unitInterval => |(a : ℝ) - (b : ℝ)|) hnn hle x y N (r / 2)
          (by positivity) hyb
      linarith
    · exact isOpen_set_pi (Set.finite_Iio N) (fun i _ => Metric.isOpen_ball)
    · intro i _
      exact Metric.mem_ball_self (by positivity)
  have hid : @Continuous HilbertCube HilbertCube (metricTopology P) _ id :=
    @continuous_pi HilbertCube ℕ (fun _ : ℕ => unitInterval) (metricTopology P) _ id
      (fun i => hcont i)
  have hτ : metricTopology P = (inferInstance : TopologicalSpace HilbertCube) := by
    ext U
    constructor
    · intro hU
      exact hopenP U hU
    · intro hU
      exact @Continuous.isOpen_preimage HilbertCube HilbertCube (metricTopology P) _ id hid U hU
  refine ⟨⟨hPmet, hτ⟩, ?_⟩
  intro ε hε
  have hopenB : ∀ x : HilbertCube, IsOpen (openBall P x ε) := by
    intro x
    have h : IsOpen[metricTopology P] (openBall P x ε) := by
      rw [isOpen_metricTopology_iff]
      intro z hz
      have hz' : P x z < ε := hz
      refine ⟨ε - P x z, sub_pos.2 hz', fun w hw => ?_⟩
      show P x w < ε
      have htri := hPmet.1.2.2.2 x z w
      linarith
    rw [hτ] at h
    exact h
  obtain ⟨t, ht⟩ := (isCompact_univ : IsCompact (univ : Set HilbertCube)).elim_finite_subcover
    (fun x : HilbertCube => openBall P x ε) hopenB
    (fun y _ => mem_iUnion.2 ⟨y, show P y y < ε by rw [hPmet.1.1 y]; exact hε⟩)
  refine ⟨(t : Set HilbertCube), t.finite_toSet, ?_⟩
  intro x
  have hx := ht (mem_univ x)
  rw [mem_iUnion₂] at hx
  obtain ⟨i, hi, hxi⟩ := hx
  exact ⟨i, Finset.mem_coe.2 hi, by rw [hPmet.1.2.2.1]; exact hxi⟩

end Engelking

end I4_3_4

section I4_3_5

open Set Topology
namespace Engelking

universe u

/-- Helper: pulling back the metric `P` along an embedding `F` into a space carrying the metric
topology of `P` gives a metric on the domain of `F` that induces the domain's topology. -/
private theorem isMetricOn_comp_of_isEmbedding {X : Type u} [TopologicalSpace X] {Z : Type}
    [TopologicalSpace Z] {P : Z → Z → ℝ} (hP : IsMetricOn P) {F : X → Z} (hF : IsEmbedding F) :
    IsMetricOn (fun x y : X => P (F x) (F y)) := by
  have hPm : IsMetric P := hP.1
  refine ⟨⟨⟨fun x => hPm.1.1 (F x), fun x y => hPm.1.2.1 (F x) (F y),
    fun x y => hPm.1.2.2.1 (F x) (F y), fun x y z => hPm.1.2.2.2 (F x) (F y) (F z)⟩,
    fun x y h => hF.injective (hPm.2 _ _ h)⟩, ?_⟩
  ext U
  constructor
  · -- A pulled-back-open set is open: around each of its points, the preimage of a `P`-ball
    -- is open in `X`, because `F` is continuous and `P`-balls are open.
    intro hU
    refine isOpen_iff_forall_mem_open.2 fun x hx => ?_
    obtain ⟨r, hr, hball⟩ := isOpen_metricTopology_iff.1 hU x hx
    have hV : @IsOpen Z (metricTopology P) {z | P (F x) z < r} := by
      rw [isOpen_metricTopology_iff]
      intro z hz
      have hz' : P (F x) z < r := hz
      refine ⟨r - P (F x) z, sub_pos.2 hz', fun w hw => ?_⟩
      show P (F x) w < r
      have htri := hPm.1.2.2.2 (F x) z w
      linarith
    rw [hP.2] at hV
    refine ⟨{y | P (F x) (F y) < r}, fun y hy => hball y hy, hV.preimage hF.continuous, ?_⟩
    show P (F x) (F x) < r
    rw [hPm.1.1]
    exact hr
  · -- Conversely an open set is a preimage of an open set of `Z`, which contains `P`-balls.
    intro hU
    obtain ⟨V, hV, hUV⟩ := hF.isInducing.isOpen_iff.1 hU
    refine isOpen_metricTopology_iff.2 fun x hx => ?_
    have hxV : F x ∈ V := by
      rw [← hUV] at hx
      exact hx
    have hVm : @IsOpen Z (metricTopology P) V := by
      rw [hP.2]
      exact hV
    obtain ⟨r, hr, hball⟩ := isOpen_metricTopology_iff.1 hVm (F x) hxV
    refine ⟨r, hr, fun y hy => ?_⟩
    rw [← hUV]
    exact hball (F y) hy

/-- Helper: a metric pulled back along a map `F` from a totally bounded metric is totally bounded.
A finite `ε`-net inside the image is transported back to the domain. -/
private theorem isTotallyBoundedMetric_comp {X : Type u}
    {P : HilbertCube → HilbertCube → ℝ} (hPm : IsMetric P) (hPtb : IsTotallyBoundedMetric P)
    {F : X → HilbertCube} :
    IsTotallyBoundedMetric (fun x y : X => P (F x) (F y)) := by
  intro ε hε
  -- the image of `X` is totally bounded in the restricted metric (4.3.2)
  obtain ⟨A, hAf, hA⟩ :=
    isTotallyBoundedMetric_subset_of_isTotallyBoundedMetric P hPm hPtb (Set.range F) ε hε
  choose g hg using fun a : Set.range F => Set.mem_range.1 a.2
  refine ⟨g '' A, hAf.image g, fun x => ?_⟩
  obtain ⟨a, haA, hxa⟩ := hA ⟨F x, Set.mem_range_self x⟩
  refine ⟨g a, ⟨a, haA, rfl⟩, ?_⟩
  show P (F x) (F (g a)) < ε
  rw [hg a]
  exact hxa

/-- Engelking 4.3.5. For a metrizable space, being metrizable by a totally bounded metric is
equivalent to being separable. -/
theorem isMetrizableByTotallyBounded_iff_separable {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) :
    IsMetrizableByTotallyBounded X ↔ Separable X := by
  constructor
  · -- A totally bounded metric makes the space separable: the finite `1/i`-nets together form
    -- a countable dense set. Mathlib's `TotallyBounded.isSeparable` does this step.
    intro hTB
    obtain ⟨m, hm, hb⟩ := isMetrizableByTotallyBounded_iff.1 hTB
    have hs := (@TopologicalSpace.isSeparable_univ_iff X m.toUniformSpace.toTopologicalSpace).1
      hb.isSeparable
    rw [hm] at hs
    exact Engelking.separable_iff.2 hs
  · -- Separable metrizable spaces: embed into the Hilbert cube (universal for separable
    -- metrizable spaces), then pull back the totally bounded metric of the cube (4.3.4).
    intro hS
    obtain ⟨ρ0, hρ0⟩ := hX
    let mX : MetricSpace X := hρ0.1.toMetricSpace
    have hmτ : mX.toUniformSpace.toTopologicalSpace = ‹TopologicalSpace X› :=
      (IsMetric.toMetricSpace_topology hρ0.1).trans hρ0.2
    have hsepX : @TopologicalSpace.SeparableSpace X mX.toUniformSpace.toTopologicalSpace := by
      rw [hmτ]
      exact Engelking.separable_iff.1 hS
    obtain ⟨F, hF⟩ := @Metric.PiNatEmbed.exists_embedding_to_hilbert_cube X mX hsepX
    have hFe : @IsEmbedding X HilbertCube ‹TopologicalSpace X› _ F := by
      rw [← hmτ]
      exact hF
    obtain ⟨hPon, hPtb⟩ := isMetricOn_and_isTotallyBoundedMetric_productMetric_hilbertCube
    exact ⟨_, isMetricOn_comp_of_isEmbedding hPon hFe,
      isTotallyBoundedMetric_comp hPon.1 hPtb⟩

end Engelking

end I4_3_5

section I4_3_6

open Set Topology
open scoped BoundedContinuousFunction
namespace Engelking

universe u

/-- Triangle inequality in the form `|ρ(x,z) - ρ(y,z)| ≤ ρ(x,y)`. -/
private theorem i436_abs_sub_le {X : Type u} (ρ : X → X → ℝ) (hρ : IsPseudometric ρ) (x y z : X) :
    |ρ x z - ρ y z| ≤ ρ x y := by
  obtain ⟨_, _, hs, ht⟩ := id hρ
  have h1 := ht x y z
  have h2 := ht y x z
  have h3 := hs x y
  rw [abs_sub_le_iff]
  constructor <;> linarith

/-- The coordinates `(1/2)^n · min(1, ρ(x, u_n))` lie in `[0,1]`. -/
private theorem i436_coord_mem {X : Type u} (ρ : X → X → ℝ) (hρ : IsPseudometric ρ) (u : ℕ → X)
    (x : X) (n : ℕ) : (1/2 : ℝ) ^ n * min 1 (ρ x (u n)) ∈ Set.Icc (0 : ℝ) 1 := by
  obtain ⟨_, hnn, _, _⟩ := id hρ
  have h0 : (0 : ℝ) ≤ min 1 (ρ x (u n)) := le_min zero_le_one (hnn x (u n))
  have h1 : (1/2 : ℝ) ^ n ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  have h2 : (0 : ℝ) ≤ (1/2 : ℝ) ^ n := by positivity
  have h3 : min 1 (ρ x (u n)) ≤ 1 := min_le_left _ _
  refine ⟨mul_nonneg h2 h0, ?_⟩
  calc (1/2 : ℝ) ^ n * min 1 (ρ x (u n)) ≤ 1 * 1 := mul_le_mul h1 h3 h0 zero_le_one
    _ = 1 := one_mul 1

/-- The bounded continuous map `ℕ → ℝ`, `n ↦ (1/2)^n · min(1, ρ(x, u_n))`, depending on `x`. -/
private noncomputable def i436_psi {X : Type u} (ρ : X → X → ℝ) (hρ : IsPseudometric ρ) (u : ℕ → X)
    (x : X) : ℕ →ᵇ ℝ :=
  BoundedContinuousFunction.mkOfBound
    ⟨fun n => (1/2 : ℝ) ^ n * min 1 (ρ x (u n)), _root_.continuous_of_discreteTopology⟩ 1
    (fun n m => Real.dist_le_of_mem_Icc_01 (i436_coord_mem ρ hρ u x n) (i436_coord_mem ρ hρ u x m))

private theorem i436_psi_apply {X : Type u} (ρ : X → X → ℝ) (hρ : IsPseudometric ρ) (u : ℕ → X)
    (x : X) (n : ℕ) : i436_psi ρ hρ u x n = (1/2 : ℝ) ^ n * min 1 (ρ x (u n)) := rfl

/-- `x ↦ ψ x` is `1`-Lipschitz from `ρ` to the sup metric. -/
private theorem i436_dist_psi_le {X : Type u} (ρ : X → X → ℝ) (hρ : IsPseudometric ρ) (u : ℕ → X)
    (x y : X) : dist (i436_psi ρ hρ u x) (i436_psi ρ hρ u y) ≤ ρ x y := by
  obtain ⟨_, hnn, _, _⟩ := id hρ
  rw [BoundedContinuousFunction.dist_le (hnn x y)]
  intro n
  rw [Real.dist_eq, i436_psi_apply, i436_psi_apply, ← mul_sub, abs_mul,
    abs_of_nonneg (show (0 : ℝ) ≤ (1/2 : ℝ) ^ n by positivity)]
  have h1 : |min 1 (ρ x (u n)) - min 1 (ρ y (u n))| ≤ ρ x y :=
    (abs_min_sub_min_le_max _ _ _ _).trans
      (max_le (by simp [hnn x y]) (i436_abs_sub_le ρ hρ x y (u n)))
  have h2 : (1/2 : ℝ) ^ n ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  calc (1/2 : ℝ) ^ n * |min 1 (ρ x (u n)) - min 1 (ρ y (u n))|
      ≤ 1 * |min 1 (ρ x (u n)) - min 1 (ρ y (u n))| :=
        mul_le_mul_of_nonneg_right h2 (abs_nonneg _)
    _ ≤ ρ x y := by rw [one_mul]; exact h1

/-- Lower bound: if `ρ(x,y) ≥ η` then `ψ x` and `ψ y` are a fixed positive distance apart, the
constant depending only on `x` and `η`. This uses density of `u` at `x`. -/
private theorem i436_dist_psi_ge {X : Type u} (ρ : X → X → ℝ) (hρ : IsPseudometric ρ) (u : ℕ → X)
    (hu : ∀ x r, 0 < r → ∃ n, ρ x (u n) < r) (x : X) (η : ℝ) (hη : 0 < η) (hη1 : η ≤ 1) :
    ∃ n : ℕ, ∀ y, η ≤ ρ x y →
      (1/2 : ℝ) ^ n * (η / 3) ≤ dist (i436_psi ρ hρ u x) (i436_psi ρ hρ u y) := by
  obtain ⟨_, _, hsymm, htri⟩ := id hρ
  obtain ⟨n, hn⟩ := hu x (η / 3) (by positivity)
  refine ⟨n, fun y hy => ?_⟩
  have htri' := htri x (u n) y
  have hs' := hsymm (u n) y
  have hA : min 1 (ρ x (u n)) < η / 3 := lt_of_le_of_lt (min_le_right _ _) hn
  have hB : 2 * η / 3 ≤ min 1 (ρ y (u n)) := le_min (by linarith) (by linarith)
  have hd : η / 3 ≤ |min 1 (ρ x (u n)) - min 1 (ρ y (u n))| := by
    have : η / 3 ≤ min 1 (ρ y (u n)) - min 1 (ρ x (u n)) := by linarith
    exact this.trans ((le_abs_self _).trans (abs_sub_comm _ _).le)
  have hdist := BoundedContinuousFunction.dist_coe_le_dist
    (f := i436_psi ρ hρ u x) (g := i436_psi ρ hρ u y) n
  rw [i436_psi_apply, i436_psi_apply, Real.dist_eq, ← mul_sub, abs_mul,
    abs_of_nonneg (show (0 : ℝ) ≤ (1/2 : ℝ) ^ n by positivity)] at hdist
  have hpos : (0 : ℝ) ≤ (1/2 : ℝ) ^ n := by positivity
  calc (1/2 : ℝ) ^ n * (η / 3)
      ≤ (1/2 : ℝ) ^ n * |min 1 (ρ x (u n)) - min 1 (ρ y (u n))| :=
        mul_le_mul_of_nonneg_left hd hpos
    _ ≤ dist (i436_psi ρ hρ u x) (i436_psi ρ hρ u y) := hdist

/-- `ψ` is injective when `ρ` is a metric. -/
private theorem i436_psi_injective {X : Type u} (ρ : X → X → ℝ) (hρ : IsPseudometric ρ)
    (hz : ∀ x y, ρ x y = 0 → x = y) (u : ℕ → X)
    (hu : ∀ x r, 0 < r → ∃ n, ρ x (u n) < r) :
    Function.Injective (i436_psi ρ hρ u) := by
  intro x y hxy
  by_contra hne
  obtain ⟨_, hnn, _, _⟩ := id hρ
  have hpos : 0 < ρ x y := lt_of_le_of_ne (hnn x y) (fun h => hne (hz x y h.symm))
  have hη : 0 < min 1 (ρ x y) := lt_min one_pos hpos
  obtain ⟨n, hn⟩ := i436_dist_psi_ge ρ hρ u hu x (min 1 (ρ x y)) hη (min_le_left _ _)
  have h := hn y (min_le_right _ _)
  rw [hxy, dist_self] at h
  have : (0 : ℝ) < (1/2 : ℝ) ^ n * (min 1 (ρ x y) / 3) :=
    mul_pos (by positivity) (div_pos hη (by norm_num))
  linarith

/-- The sup-metric induced by `ψ` is a metric on `X`. -/
private theorem i436_isMetric_psi {X : Type u} (ρ : X → X → ℝ) (hρ : IsPseudometric ρ)
    (hz : ∀ x y, ρ x y = 0 → x = y) (u : ℕ → X)
    (hu : ∀ x r, 0 < r → ∃ n, ρ x (u n) < r) :
    IsMetric (fun x y => dist (i436_psi ρ hρ u x) (i436_psi ρ hρ u y)) := by
  unfold IsMetric IsPseudometric
  refine ⟨⟨fun x => dist_self _, fun x y => dist_nonneg, fun x y => dist_comm _ _,
    fun x y z => dist_triangle _ _ _⟩, fun x y h => ?_⟩
  exact i436_psi_injective ρ hρ hz u hu (dist_eq_zero.1 h)

/-- The topology of the sup-metric induced by `ψ` is the topology of `X`. -/
private theorem i436_top_psi {X : Type u} [TopologicalSpace X] (ρ : X → X → ℝ)
    (hρ : IsPseudometric ρ) (u : ℕ → X) (ht : metricTopology ρ = ‹TopologicalSpace X›)
    (hu : ∀ x r, 0 < r → ∃ n, ρ x (u n) < r) :
    metricTopology (fun x y => dist (i436_psi ρ hρ u x) (i436_psi ρ hρ u y))
      = ‹TopologicalSpace X› := by
  apply TopologicalSpace.ext
  funext U
  apply propext
  constructor
  · intro hU
    rw [isOpen_metricTopology_iff] at hU
    rw [← ht, isOpen_metricTopology_iff]
    intro x hx
    obtain ⟨r, hr, h⟩ := hU x hx
    exact ⟨r, hr, fun y hy => h y (lt_of_le_of_lt (i436_dist_psi_le ρ hρ u x y) hy)⟩
  · intro hU
    rw [← ht, isOpen_metricTopology_iff] at hU
    rw [isOpen_metricTopology_iff]
    intro x hx
    obtain ⟨r, hr, h⟩ := hU x hx
    obtain ⟨n, hn⟩ := i436_dist_psi_ge ρ hρ u hu x (min 1 r) (lt_min one_pos hr) (min_le_left _ _)
    refine ⟨(1/2 : ℝ) ^ n * (min 1 r / 3),
      mul_pos (by positivity) (div_pos (lt_min one_pos hr) (by norm_num)),
      fun y hy => h y (lt_of_not_ge fun hc => ?_)⟩
    have h2 := hn y (le_trans (min_le_right 1 r) hc)
    exact absurd hy (not_lt.2 h2)

/-- If two reals have floors in the same unit-box then they are within distance one. -/
private theorem i436_floor_close {s t : ℝ} (hs : 0 ≤ s) (ht : 0 ≤ t) (h : ⌊s⌋₊ = ⌊t⌋₊) :
    |s - t| < 1 := by
  have h1 := Nat.floor_le hs
  have h2 := Nat.lt_floor_add_one s
  have h3 := Nat.floor_le ht
  have h4 := Nat.lt_floor_add_one t
  rw [h] at h1 h2
  rw [abs_sub_lt_iff]
  constructor <;> linarith

/-- Same floor of `p/δ` and `q/δ` forces `|p - q| < δ`. -/
private theorem i436_close_of_floor {p q δ : ℝ} (hδ : 0 < δ) (hp : 0 ≤ p) (hq : 0 ≤ q)
    (h : ⌊p / δ⌋₊ = ⌊q / δ⌋₊) : |p - q| < δ := by
  have hδ' : δ ≠ 0 := hδ.ne'
  have h1 := i436_floor_close (div_nonneg hp hδ.le) (div_nonneg hq hδ.le) h
  have e : p - q = δ * (p / δ - q / δ) := by field_simp
  rw [e, abs_mul, abs_of_pos hδ]
  calc δ * |p / δ - q / δ| < δ * 1 := mul_lt_mul_of_pos_left h1 hδ
    _ = δ := mul_one δ

/-- The sup-metric induced by `ψ` makes `X` totally bounded. Pigeonhole on finitely many boxes
for the first `N` coordinates, the remaining coordinates being uniformly small. -/
private theorem i436_tb_psi {X : Type u} [Nonempty X] (ρ : X → X → ℝ) (hρ : IsPseudometric ρ)
    (u : ℕ → X) :
    IsTotallyBoundedMetric (fun x y => dist (i436_psi ρ hρ u x) (i436_psi ρ hρ u y)) := by
  obtain ⟨_, hnn, _, _⟩ := id hρ
  unfold IsTotallyBoundedMetric IsEpsDense
  intro ε hε
  have hδ : (0 : ℝ) < ε / 2 := half_pos hε
  obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one hδ (by norm_num : (1/2 : ℝ) < 1)
  let b : X → (Fin N → ℕ) := fun x i => ⌊min 1 (ρ x (u i)) / (ε / 2)⌋₊
  have hfin : (Set.range b).Finite := by
    refine (Set.Finite.pi (t := fun _ : Fin N => Set.Iic ⌊1 / (ε / 2)⌋₊)
      (fun _ => Set.finite_Iic _)).subset ?_
    rintro _ ⟨x, rfl⟩
    rw [Set.mem_pi]
    intro i _
    show ⌊min 1 (ρ x (u i)) / (ε / 2)⌋₊ ≤ ⌊1 / (ε / 2)⌋₊
    apply Nat.floor_mono
    exact div_le_div_of_nonneg_right (min_le_left _ _) hδ.le
  refine ⟨Function.invFun b '' Set.range b, hfin.image _, fun x => ?_⟩
  have hbx : b (Function.invFun b (b x)) = b x := Function.invFun_eq ⟨x, rfl⟩
  refine ⟨Function.invFun b (b x), ⟨b x, ⟨x, rfl⟩, rfl⟩, ?_⟩
  show dist (i436_psi ρ hρ u x) (i436_psi ρ hρ u (Function.invFun b (b x))) < ε
  refine lt_of_le_of_lt ((BoundedContinuousFunction.dist_le hδ.le).2 ?_) (by linarith)
  intro n
  rw [i436_psi_apply, i436_psi_apply, Real.dist_eq, ← mul_sub, abs_mul,
    abs_of_nonneg (show (0 : ℝ) ≤ (1/2 : ℝ) ^ n by positivity)]
  have hw1 : (1/2 : ℝ) ^ n ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  by_cases hn : n < N
  · have hfl : ⌊min 1 (ρ (Function.invFun b (b x)) (u n)) / (ε / 2)⌋₊
        = ⌊min 1 (ρ x (u n)) / (ε / 2)⌋₊ := congrFun hbx ⟨n, hn⟩
    have hpa : 0 ≤ min 1 (ρ (Function.invFun b (b x)) (u n)) :=
      le_min zero_le_one (hnn _ _)
    have hpx : 0 ≤ min 1 (ρ x (u n)) := le_min zero_le_one (hnn _ _)
    have hlt := i436_close_of_floor hδ hpa hpx hfl
    calc (1/2 : ℝ) ^ n * |min 1 (ρ x (u n)) - min 1 (ρ (Function.invFun b (b x)) (u n))|
        ≤ 1 * |min 1 (ρ x (u n)) - min 1 (ρ (Function.invFun b (b x)) (u n))| :=
          mul_le_mul_of_nonneg_right hw1 (abs_nonneg _)
      _ ≤ ε / 2 := by
          rw [one_mul, abs_sub_comm]
          exact hlt.le
  · have hNn : N ≤ n := not_lt.1 hn
    have hw : (1/2 : ℝ) ^ n ≤ (1/2 : ℝ) ^ N :=
      pow_le_pow_of_le_one (by norm_num) (by norm_num) hNn
    have hd1 : |min 1 (ρ x (u n)) - min 1 (ρ (Function.invFun b (b x)) (u n))| ≤ 1 := by
      have := Real.dist_le_of_mem_Icc_01
        (x := min 1 (ρ x (u n))) (y := min 1 (ρ (Function.invFun b (b x)) (u n)))
        ⟨le_min zero_le_one (hnn _ _), min_le_left _ _⟩
        ⟨le_min zero_le_one (hnn _ _), min_le_left _ _⟩
      rwa [Real.dist_eq] at this
    calc (1/2 : ℝ) ^ n * |min 1 (ρ x (u n)) - min 1 (ρ (Function.invFun b (b x)) (u n))|
        ≤ (1/2 : ℝ) ^ n * 1 := mul_le_mul_of_nonneg_left hd1 (by positivity)
      _ = (1/2 : ℝ) ^ n := mul_one _
      _ ≤ (1/2 : ℝ) ^ N := hw
      _ ≤ ε / 2 := hN.le

/-- A metrizable space with a countable dense set `u` carries a totally bounded metric inducing
its topology (used for the converse direction). -/
private theorem i436_tb_of_dense {X : Type u} [TopologicalSpace X] [Nonempty X]
    (ρ : X → X → ℝ) (hρ : IsPseudometric ρ) (hz : ∀ x y, ρ x y = 0 → x = y)
    (ht : metricTopology ρ = ‹TopologicalSpace X›)
    (u : ℕ → X) (hu : ∀ x r, 0 < r → ∃ n, ρ x (u n) < r) :
    IsMetricOn (fun x y => dist (i436_psi ρ hρ u x) (i436_psi ρ hρ u y)) ∧
      IsTotallyBoundedMetric (fun x y => dist (i436_psi ρ hρ u x) (i436_psi ρ hρ u y)) :=
  And.intro (And.intro (i436_isMetric_psi ρ hρ hz u hu) (i436_top_psi ρ hρ u ht hu))
    (i436_tb_psi ρ hρ u)

/-- Engelking 4.3.6. A topological space admits a totally bounded metric inducing its topology
exactly when it is regular and second-countable. -/
theorem isMetrizableByTotallyBounded_iff_regular_secondCountable (X : Type u)
    [TopologicalSpace X] :
    IsMetrizableByTotallyBounded X ↔ IsRegularSpace X ∧ SecondCountable X := by
  constructor
  · intro h
    unfold IsMetrizableByTotallyBounded at h
    obtain ⟨ρ, hρ, hb⟩ := h
    obtain ⟨hm, ht⟩ := hρ
    have hb' : ∀ ε : ℝ, 0 < ε → ∃ A : Set X, A.Finite ∧ ∀ x, ∃ x' ∈ A, ρ x x' < ε := hb
    have hMS : TopologicalSpace.MetrizableSpace X :=
      isMetrizable_iff_metrizableSpace.1 (Exists.intro ρ (And.intro hm ht))
    have hsep : TopologicalSpace.SeparableSpace X := by
      choose A hAfin hAdense using fun n : ℕ => hb' (1 / ((n : ℝ) + 1)) (by positivity)
      refine ⟨⋃ n, A n, Set.countable_iUnion fun n => (hAfin n).countable, ?_⟩
      refine dense_iff_inter_open.2 fun U hU hne => ?_
      obtain ⟨x, hx⟩ := hne
      rw [← ht, isOpen_metricTopology_iff] at hU
      obtain ⟨r, hr, hball⟩ := hU x hx
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
      obtain ⟨a, ha, hxa⟩ := hAdense n x
      exact ⟨a, hball a (lt_trans hxa hn), Set.mem_iUnion.2 ⟨n, ha⟩⟩
    refine ⟨(isRegularSpace_iff_t3Space).2 inferInstance, secondCountable_iff.2 ?_⟩
    have := hsep
    let := TopologicalSpace.pseudoMetrizableSpaceUniformity X
    have := TopologicalSpace.pseudoMetrizableSpaceUniformity_countably_generated X
    exact UniformSpace.secondCountable_of_separable X
  · rintro ⟨hR, hS⟩
    have hT3 : T3Space X := (isRegularSpace_iff_t3Space).1 hR
    have hS' : SecondCountableTopology X := secondCountable_iff.1 hS
    have hMS : TopologicalSpace.MetrizableSpace X := inferInstance
    obtain ⟨ρ, hρ⟩ := isMetrizable_iff_metrizableSpace.2 hMS
    obtain ⟨hm, ht⟩ := hρ
    obtain ⟨hpm, hz⟩ := hm
    unfold IsMetrizableByTotallyBounded
    rcases isEmpty_or_nonempty X with hE | hNE
    · refine Exists.intro ρ (And.intro (And.intro (And.intro hpm hz) ht) ?_)
      unfold IsTotallyBoundedMetric IsEpsDense
      intro ε _
      exact ⟨∅, Set.finite_empty, fun x => isEmptyElim x⟩
    · have := hNE
      obtain ⟨u, hu⟩ := TopologicalSpace.exists_dense_seq X
      have hdense : ∀ x r, 0 < r → ∃ n, ρ x (u n) < r := by
        intro x r hr
        obtain ⟨hself, _, _, htri⟩ := id hpm
        have hopen : IsOpen[metricTopology ρ] {y | ρ x y < r} := by
          rw [isOpen_metricTopology_iff]
          intro y hy
          have hy' : ρ x y < r := hy
          refine ⟨r - ρ x y, by linarith, fun z hz' => ?_⟩
          have hz'' : ρ y z < r - ρ x y := hz'
          have := htri x y z
          show ρ x z < r
          linarith
        rw [ht] at hopen
        obtain ⟨_, ⟨n, rfl⟩, hn⟩ :=
          Dense.exists_mem_open hu hopen ⟨x, show ρ x x < r by rw [hself]; exact hr⟩
        exact ⟨n, hn⟩
      exact Exists.intro (fun x y => dist (i436_psi ρ hpm u x) (i436_psi ρ hpm u y))
        (i436_tb_of_dense ρ hpm hz ht u hdense)

end Engelking

end I4_3_6

section I4_3_9

open Set Topology Filter

namespace Engelking

universe u

/-- Helper: the set of points that are arbitrarily close to the tail `{s i : i ≥ n}` (w.r.t. `ρ`).
It is closed in `metricTopology ρ`, contains the tail, and its diameter tends to `0` for a Cauchy `s`. -/
private def tailClos {X : Type u} (ρ : X → X → ℝ) (s : ℕ → X) (n : ℕ) : Set X :=
  {y | ∀ ε : ℝ, 0 < ε → ∃ i, n ≤ i ∧ ρ y (s i) < ε}

private theorem tailClos_isClosed {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ) (s : ℕ → X)
    (n : ℕ) : @IsClosed X (metricTopology ρ) (tailClos ρ s n) := by
  obtain ⟨⟨_, _, _, htri⟩, _⟩ := hρ
  have hopen : @IsOpen X (metricTopology ρ) (tailClos ρ s n)ᶜ := by
    rw [isOpen_metricTopology_iff]
    intro x hx
    simp only [tailClos, mem_compl_iff, mem_ofPred_eq, not_forall, not_exists, not_and,
      not_lt] at hx
    obtain ⟨ε, hε, hall⟩ := hx
    refine ⟨ε / 2, by linarith, fun y hy hyF => ?_⟩
    have hyF' : ∀ e : ℝ, 0 < e → ∃ i, n ≤ i ∧ ρ y (s i) < e := hyF
    obtain ⟨i, hi, hyi⟩ := hyF' (ε / 2) (by linarith)
    have h1 := htri x y (s i)
    have h2 := hall i hi
    linarith
  exact @IsClosed.mk X (metricTopology ρ) (tailClos ρ s n) hopen

private theorem tailClos_nonempty {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ) (s : ℕ → X)
    (n : ℕ) : (tailClos ρ s n).Nonempty := by
  obtain ⟨⟨hrefl, _, _, _⟩, _⟩ := hρ
  exact ⟨s n, fun ε hε => ⟨n, le_rfl, by rw [hrefl]; exact hε⟩⟩

/-- Engelking 4.3.9. A metric `ρ` on `X` is complete exactly when every decreasing sequence of
non-empty `ρ`-closed sets whose diameters tend to `0` has non-empty intersection (Cantor's
characterisation of completeness). -/
theorem isCompleteMetric_iff_cantor_closed_diam_tendsto_zero {X : Type u} (ρ : X → X → ℝ)
    (hρ : IsMetric ρ) :
    IsCompleteMetric ρ ↔
      ∀ F : ℕ → Set X, (∀ n, (F n).Nonempty) → (∀ n, @IsClosed X (metricTopology ρ) (F n)) →
        (∀ n, F (n + 1) ⊆ F n) → Filter.Tendsto (fun n => diam ρ (F n)) Filter.atTop (𝓝 0) →
        (⋂ n, F n).Nonempty := by
  constructor
  · -- Complete implies Cantor: pick `x n ∈ F n`; the picked sequence is Cauchy, its limit lies in
    -- every `F n` because the `F n` are closed.
    intro hcomp F hne hcl hdec hdiam
    choose x hx using hne
    have hanti : Antitone F := antitone_nat_of_succ_le fun n => hdec n
    have hcauchy : IsCauchySeqMetric ρ x := by
      intro ε hε
      obtain ⟨N, hN⟩ := eventually_atTop.1
        (ENNReal.tendsto_nhds_zero.1 hdiam (ENNReal.ofReal ε) (ENNReal.ofReal_pos.2 hε))
      refine ⟨N, fun i hi => ?_⟩
      have hin : ENNReal.ofReal (ρ (x i) (x N)) ≤ ⨆ y ∈ F N, ENNReal.ofReal (ρ (x i) y) :=
        le_iSup₂ (f := fun y (_ : y ∈ F N) => ENNReal.ofReal (ρ (x i) y)) (x N) (hx N)
      have h1 : ENNReal.ofReal (ρ (x i) (x N)) ≤ diam ρ (F N) := by
        unfold diam
        exact le_iSup₂_of_le (x i) (hanti hi (hx i)) hin
      exact (ENNReal.ofReal_le_ofReal_iff hε.le).1 (h1.trans (hN N le_rfl))
    obtain ⟨p, hp⟩ := hcomp x hcauchy
    have hp' : Tendsto (fun i => ρ p (x i)) atTop (𝓝 0) := hp
    refine ⟨p, mem_iInter.2 fun n => ?_⟩
    by_contra hpn
    obtain ⟨r, hr, hball⟩ := isOpen_metricTopology_iff.1 ((hcl n).isOpen_compl) p hpn
    obtain ⟨i, hi1, hi2⟩ := ((hp'.eventually (gt_mem_nhds hr)).and (eventually_ge_atTop n)).exists
    exact hball (x i) hi1 (hanti hi2 (hx i))
  · -- Cantor implies complete: apply the hypothesis to the closures of the tails of a Cauchy sequence.
    intro hcant s hs
    have hcl : ∀ n, @IsClosed X (metricTopology ρ) (tailClos ρ s n) :=
      fun n => tailClos_isClosed hρ s n
    have hne : ∀ n, (tailClos ρ s n).Nonempty := fun n => tailClos_nonempty hρ s n
    obtain ⟨⟨hrefl, hnn, hsymm, htri⟩, _⟩ := hρ
    have hdec : ∀ n, tailClos ρ s (n + 1) ⊆ tailClos ρ s n := fun n y hy ε hε => by
      obtain ⟨i, hi, h⟩ := hy ε hε
      exact ⟨i, (Nat.le_succ n).trans hi, h⟩
    have hdiam : Filter.Tendsto (fun n => diam ρ (tailClos ρ s n)) Filter.atTop (𝓝 0) := by
      refine ENNReal.tendsto_nhds_zero.2 fun δ hδ => ?_
      obtain ⟨ε, hε, hεδ⟩ : ∃ ε : ℝ, 0 < ε ∧ ENNReal.ofReal (4 * ε) ≤ δ := by
        rcases eq_or_ne δ ⊤ with rfl | htop
        · exact ⟨1, one_pos, le_top⟩
        · refine ⟨δ.toReal / 8, div_pos (ENNReal.toReal_pos hδ.ne' htop) (by norm_num), ?_⟩
          calc ENNReal.ofReal (4 * (δ.toReal / 8)) ≤ ENNReal.ofReal δ.toReal :=
                ENNReal.ofReal_le_ofReal (by linarith [ENNReal.toReal_nonneg (a := δ)])
            _ = δ := ENNReal.ofReal_toReal htop
      obtain ⟨k, hk⟩ := hs ε hε
      refine eventually_atTop.2 ⟨k, fun n hn => ?_⟩
      have hbound : diam ρ (tailClos ρ s n) ≤ ENNReal.ofReal (4 * ε) :=
        iSup₂_le fun y hy => iSup₂_le fun z hz => ENNReal.ofReal_le_ofReal ?_
      · exact hbound.trans hεδ
      obtain ⟨i, hi, hyi⟩ := hy ε hε
      obtain ⟨j, hj, hzj⟩ := hz ε hε
      have hij : ρ (s i) (s j) ≤ 2 * ε := by
        have h1 := htri (s i) (s k) (s j)
        have h2 := hk i (le_trans hn hi)
        have h3 := hk j (le_trans hn hj)
        have h4 := hsymm (s j) (s k)
        linarith
      have h1 := htri y (s i) z
      have h2 := htri (s i) (s j) z
      have h3 := hsymm z (s j)
      linarith
    obtain ⟨p, hp⟩ := hcant (tailClos ρ s) hne hcl hdec hdiam
    have hpn : ∀ n, p ∈ tailClos ρ s n := fun n => mem_iInter.1 hp n
    refine ⟨p, ?_⟩
    show Tendsto (fun i => ρ p (s i)) atTop (𝓝 0)
    refine tendsto_order.2 ⟨fun a ha => Filter.Eventually.of_forall fun i => ha.trans_le (hnn p (s i)),
      fun a ha => ?_⟩
    obtain ⟨k, hk⟩ := hs (a / 4) (by linarith)
    obtain ⟨i, hi, hpi⟩ := hpn k (a / 4) (by linarith)
    refine eventually_atTop.2 ⟨k, fun j hj => ?_⟩
    have h1 := htri p (s i) (s j)
    have h2 := hk i hi
    have h3 := hk j hj
    have h4 := hsymm (s j) (s k)
    have h5 := htri (s i) (s k) (s j)
    linarith

end Engelking

end I4_3_9

section I4_3_D_sum_complete

open Set Topology
namespace Engelking

universe u

-- LOCAL DEF: the metric on the topological sum `⊕_{s ∈ S} X_s` written out in the proof of
-- Engelking 4.2.1. Two points in the same summand are at the distance `ρ_s` given by that summand's
-- metric; two points in different summands are at distance `1`. The glossary has no sum metric.
open Classical in
noncomputable def sumMetric {S : Type u} {X : S → Type u} (ρ : ∀ s, X s → X s → ℝ)
    (p q : Sigma X) : ℝ :=
  if h : p.1 = q.1 then ρ p.1 p.2 (h ▸ q.2) else 1

private theorem sumMetric_same {S : Type u} {X : S → Type u} (ρ : ∀ s, X s → X s → ℝ)
    (s : S) (x y : X s) : sumMetric ρ ⟨s, x⟩ ⟨s, y⟩ = ρ s x y := by
  simp [sumMetric]

private theorem sumMetric_ne {S : Type u} {X : S → Type u} (ρ : ∀ s, X s → X s → ℝ)
    {s t : S} (x : X s) (y : X t) (h : s ≠ t) : sumMetric ρ ⟨s, x⟩ ⟨t, y⟩ = 1 := by
  simp [sumMetric, h]

/-- A real distance below a bound `1` on the whole space. -/
private theorem lt_one_of_bounded {X : Type u} {ρ : X → X → ℝ} (h : IsBoundedByReal ρ 1)
    (x y : X) : ρ x y < 1 := by
  have h1 : ENNReal.ofReal (ρ x y) ≤ diam ρ univ :=
    le_iSup₂_of_le x (mem_univ x) (le_iSup₂_of_le y (mem_univ y) le_rfl)
  exact (ENNReal.ofReal_lt_ofReal_iff'.1 (lt_of_le_of_lt h1 h)).1

/-- Engelking 4.3.D.sum-complete. For a family of metric spaces `(X_s, ρ_s)` with every `ρ_s`
bounded by `1`, the metric on the sum defined as in the proof of Engelking 4.2.1 is a metric.
This is the implicit claim that the sum metric is well defined. -/
theorem isMetric_sumMetric {S : Type u} {X : S → Type u}
    (ρ : ∀ s, X s → X s → ℝ)
    (hρ : ∀ s, IsMetric (ρ s))
    (hbd : ∀ s, IsBoundedByReal (ρ s) 1) :
    IsMetric (sumMetric ρ) := by
  have hP : ∀ s, (∀ x, ρ s x x = 0) ∧ (∀ x y, 0 ≤ ρ s x y) ∧
      (∀ x y, ρ s x y = ρ s y x) ∧ (∀ x y z, ρ s x z ≤ ρ s x y + ρ s y z) :=
    fun s => (hρ s).1
  have hZ : ∀ s (x y : X s), ρ s x y = 0 → x = y := fun s => (hρ s).2
  have hnn : ∀ p q : Sigma X, 0 ≤ sumMetric ρ p q := by
    rintro ⟨s, x⟩ ⟨t, y⟩
    by_cases h : s = t
    · subst h
      rw [sumMetric_same]
      exact (hP s).2.1 x y
    · rw [sumMetric_ne ρ x y h]
      norm_num
  refine ⟨⟨?_, hnn, ?_, ?_⟩, ?_⟩
  · rintro ⟨s, x⟩
    rw [sumMetric_same]
    exact (hP s).1 x
  · rintro ⟨s, x⟩ ⟨t, y⟩
    by_cases h : s = t
    · subst h
      rw [sumMetric_same, sumMetric_same]
      exact (hP s).2.2.1 x y
    · rw [sumMetric_ne ρ x y h, sumMetric_ne ρ y x (Ne.symm h)]
  · rintro ⟨s1, x⟩ ⟨s2, y⟩ ⟨s3, z⟩
    by_cases h13 : s1 = s3
    · subst h13
      by_cases h12 : s1 = s2
      · subst h12
        rw [sumMetric_same, sumMetric_same, sumMetric_same]
        exact (hP s1).2.2.2 x y z
      · rw [sumMetric_ne ρ x y h12, sumMetric_ne ρ y z (Ne.symm h12), sumMetric_same]
        linarith [lt_one_of_bounded (hbd s1) x z]
    · rw [sumMetric_ne ρ x z h13]
      have h1 := hnn ⟨s1, x⟩ ⟨s2, y⟩
      have h2 := hnn ⟨s2, y⟩ ⟨s3, z⟩
      by_cases h12 : s1 = s2
      · subst h12
        rw [sumMetric_ne ρ y z h13]
        linarith
      · rw [sumMetric_ne ρ x y h12]
        linarith
  · rintro ⟨s, x⟩ ⟨t, y⟩ h0
    by_cases h : s = t
    · subst h
      rw [sumMetric_same] at h0
      rw [hZ s x y h0]
    · rw [sumMetric_ne ρ x y h] at h0
      norm_num at h0

/-- A Cauchy sequence for the sum metric is eventually within any `ε > 0` of itself. -/
private theorem cauchy_small_tail {S : Type u} {X : S → Type u} (ρ : ∀ s, X s → X s → ℝ)
    (hρ : ∀ s, IsMetric (ρ s)) (hbd : ∀ s, IsBoundedByReal (ρ s) 1)
    (u : ℕ → Sigma X) (hu : IsCauchySeqMetric (sumMetric ρ) u) :
    ∀ ε : ℝ, 0 < ε → ∃ K : ℕ, ∀ i j : ℕ, K ≤ i → K ≤ j → sumMetric ρ (u i) (u j) ≤ ε := by
  intro ε hε
  obtain ⟨⟨_, _, hsymm, htri⟩, _⟩ := isMetric_sumMetric ρ hρ hbd
  obtain ⟨K, hK⟩ := hu (ε / 2) (half_pos hε)
  refine ⟨K, fun i j hi hj => ?_⟩
  have h1 := hK i hi
  have h2 := hK j hj
  have h3 := htri (u i) (u K) (u j)
  have h4 := hsymm (u K) (u j)
  linarith

/-- Engelking 4.3.D.sum-complete. For a family of metric spaces `(X_s, ρ_s)` with every `ρ_s`
bounded by `1`, the sum `⊕_{s ∈ S} X_s` with the sum metric is complete if and only if every
`(X_s, ρ_s)` is complete. -/
theorem isCompleteMetric_sumMetric_iff {S : Type u} {X : S → Type u}
    (ρ : ∀ s, X s → X s → ℝ)
    (hρ : ∀ s, IsMetric (ρ s))
    (hbd : ∀ s, IsBoundedByReal (ρ s) 1) :
    IsCompleteMetric (sumMetric ρ) ↔ ∀ s, IsCompleteMetric (ρ s) := by
  constructor
  · intro hC s t ht
    obtain ⟨p, hp⟩ := hC (fun i => ⟨s, t i⟩) (by
      intro ε hε
      obtain ⟨k, hk⟩ := ht ε hε
      exact ⟨k, fun i hi => by
        show sumMetric ρ ⟨s, t i⟩ ⟨s, t k⟩ ≤ ε
        rw [sumMetric_same]
        exact hk i hi⟩)
    obtain ⟨r, q⟩ := p
    have hr : r = s := by
      by_contra hne
      have h1 : ∀ i, sumMetric ρ ⟨r, q⟩ ⟨s, t i⟩ = 1 :=
        fun i => sumMetric_ne ρ q (t i) hne
      unfold ConvergesTo at hp
      have hp1 : Filter.Tendsto (fun _ : ℕ => (1 : ℝ)) Filter.atTop (nhds 0) :=
        Filter.Tendsto.congr (fun i => h1 i) hp
      have := tendsto_nhds_unique hp1 tendsto_const_nhds
      norm_num at this
    subst hr
    refine ⟨q, ?_⟩
    unfold ConvergesTo at hp ⊢
    exact Filter.Tendsto.congr (fun i => sumMetric_same ρ _ q (t i)) hp
  · intro hall u hu
    obtain ⟨k, hk⟩ := hu (1 / 2) (by norm_num)
    have hsame : ∀ i, (u (i + k)).1 = (u k).1 := by
      intro i
      by_contra hne
      have h1 : sumMetric ρ (u (i + k)) (u k) = 1 :=
        sumMetric_ne ρ (u (i + k)).2 (u k).2 hne
      have h2 := hk (i + k) (Nat.le_add_left k i)
      rw [h1] at h2
      norm_num at h2
    obtain ⟨s, t, ht⟩ : ∃ (s : _) (t : ℕ → X s), ∀ i, u (i + k) = ⟨s, t i⟩ :=
      ⟨(u k).1, fun i => cast (congrArg X (hsame i)) (u (i + k)).2,
        fun i => Sigma.ext (hsame i) (cast_heq _ _).symm⟩
    have hcs : IsCauchySeqMetric (ρ s) t := by
      intro ε hε
      obtain ⟨K, hK⟩ := cauchy_small_tail ρ hρ hbd u hu ε hε
      refine ⟨K, fun i hi => ?_⟩
      have h := hK (i + k) (K + k) (by omega) (by omega)
      rw [ht i, ht K, sumMetric_same] at h
      exact h
    obtain ⟨q, hq⟩ := hall s t hcs
    refine ⟨⟨s, q⟩, ?_⟩
    unfold ConvergesTo at hq ⊢
    have hshift : Filter.Tendsto (fun i => sumMetric ρ ⟨s, q⟩ (u (i + k))) Filter.atTop
        (nhds 0) :=
      Filter.Tendsto.congr (fun i => by rw [ht i, sumMetric_same]) hq
    exact (Filter.tendsto_add_atTop_iff_nat k).1 hshift

/-- Engelking 4.3.D.sum-complete. A topological sum of completely metrizable spaces is
completely metrizable. -/
theorem isCompletelyMetrizableSpace_sigma {S : Type u} (X : S → Type u)
    [∀ s, TopologicalSpace (X s)]
    (hX : ∀ s, TopologicalSpace.IsCompletelyMetrizableSpace (X s)) :
    TopologicalSpace.IsCompletelyMetrizableSpace (Sigma X) := by
  exact @TopologicalSpace.IsCompletelyMetrizableSpace.sigma S X _ hX

end Engelking

end I4_3_D_sum_complete

section I4_4_1

open Set Topology
namespace Engelking

universe u

/-! ## Basic facts about a metric `ρ` and its balls -/

section StoneBasic

variable {X : Type u}

private theorem st_tri_I4_4_1 {ρ : X → X → ℝ} (hρ : IsMetric ρ) (a b c : X) :
    ρ a c ≤ ρ a b + ρ b c := by
  obtain ⟨⟨_, _, _, h⟩, _⟩ := hρ
  exact h a b c

private theorem st_symm_I4_4_1 {ρ : X → X → ℝ} (hρ : IsMetric ρ) (a b : X) :
    ρ a b = ρ b a := by
  obtain ⟨⟨_, _, h, _⟩, _⟩ := hρ
  exact h a b

private theorem st_self_I4_4_1 {ρ : X → X → ℝ} (hρ : IsMetric ρ) (a : X) :
    ρ a a = 0 := by
  obtain ⟨⟨h, _, _, _⟩, _⟩ := hρ
  exact h a

private theorem st_mem_ball_I4_4_1 {ρ : X → X → ℝ} {c x : X} {r : ℝ} :
    x ∈ openBall ρ c r ↔ ρ c x < r := Iff.rfl

/-- Openness in the metric topology, written with the metric. -/
private theorem st_isOpen_iff_I4_4_1 [TopologicalSpace X] {ρ : X → X → ℝ}
    (hτ : metricTopology ρ = ‹TopologicalSpace X›) {V : Set X} :
    IsOpen V ↔ ∀ x ∈ V, ∃ r > 0, ∀ y, ρ x y < r → y ∈ V := by
  subst hτ
  exact Iff.rfl

private theorem st_isOpen_ball_I4_4_1 [TopologicalSpace X] {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    (hτ : metricTopology ρ = ‹TopologicalSpace X›) (c : X) (r : ℝ) :
    IsOpen (openBall ρ c r) := by
  rw [st_isOpen_iff_I4_4_1 hτ]
  intro x hx
  rw [st_mem_ball_I4_4_1] at hx
  refine ⟨r - ρ c x, by linarith, fun y hy => ?_⟩
  rw [st_mem_ball_I4_4_1]
  have := st_tri_I4_4_1 hρ c x y
  linarith

end StoneBasic

/-! ## The sets of the book's construction

Fix a metric `ρ`, a well-order `r` on the index set `S`, and an open cover `U`.
`stF i` is the union of the families `stVi j t` for `j < i`, which is the set
`⋃_{j<i} ⋃_t V_{t,j}` of the book. `stVi i s` is the set `V_{s,i}`: the union of the
balls `B(c, 2⁻ⁱ)` over the points `c` with conditions (1)-(3) of the book. -/

section StoneSets

variable {X : Type u} {S : Type u}

private noncomputable def stVfam_I4_4_1 (ρ : X → X → ℝ) (r : S → S → Prop) (U : S → Set X) (A : Set X) (i : ℕ)
    (s : S) : Set X :=
  ⋃ c ∈ {c : X | c ∉ A ∧ c ∈ U s ∧ (∀ t, c ∈ U t → ¬ r t s) ∧
      openBall ρ c (3 * (1 / 2 : ℝ) ^ i) ⊆ U s},
    openBall ρ c ((1 / 2 : ℝ) ^ i)

private noncomputable def stF_I4_4_1 (ρ : X → X → ℝ) (r : S → S → Prop) (U : S → Set X) : ℕ → Set X
  | 0 => ∅
  | i + 1 => stF_I4_4_1 ρ r U i ∪ ⋃ s, stVfam_I4_4_1 ρ r U (stF_I4_4_1 ρ r U i) i s

private noncomputable def stVi_I4_4_1 (ρ : X → X → ℝ) (r : S → S → Prop) (U : S → Set X) (i : ℕ) (s : S) : Set X :=
  stVfam_I4_4_1 ρ r U (stF_I4_4_1 ρ r U i) i s

private noncomputable def stV_I4_4_1 (ρ : X → X → ℝ) (r : S → S → Prop) (U : S → Set X) (p : S × ℕ) : Set X :=
  stVi_I4_4_1 ρ r U p.2 p.1

private theorem stF_mono_I4_4_1 (ρ : X → X → ℝ) (r : S → S → Prop) (U : S → Set X) :
    Monotone (stF_I4_4_1 ρ r U) := by
  apply monotone_nat_of_le_succ
  intro i
  show stF_I4_4_1 ρ r U i ⊆ stF_I4_4_1 ρ r U i ∪ ⋃ s, stVfam_I4_4_1 ρ r U (stF_I4_4_1 ρ r U i) i s
  exact Set.subset_union_left

private theorem stVi_subset_F_I4_4_1 (ρ : X → X → ℝ) (r : S → S → Prop) (U : S → Set X)
    {j i : ℕ} (t : S) (hji : j < i) : stVi_I4_4_1 ρ r U j t ⊆ stF_I4_4_1 ρ r U i := by
  intro x hx
  have h1 : x ∈ stF_I4_4_1 ρ r U (j + 1) := by
    show x ∈ stF_I4_4_1 ρ r U j ∪ ⋃ s, stVfam_I4_4_1 ρ r U (stF_I4_4_1 ρ r U j) j s
    exact Set.mem_union_right _ (Set.mem_iUnion.2 ⟨t, hx⟩)
  exact stF_mono_I4_4_1 ρ r U (Nat.succ_le_of_lt hji) h1

private theorem exists_of_mem_stF_I4_4_1 (ρ : X → X → ℝ) (r : S → S → Prop) (U : S → Set X) (x : X) :
    ∀ i : ℕ, x ∈ stF_I4_4_1 ρ r U i → ∃ (j : ℕ) (t : S), x ∈ stVi_I4_4_1 ρ r U j t
  | 0, h => by simp [stF_I4_4_1] at h
  | i + 1, h => by
    have h' : x ∈ stF_I4_4_1 ρ r U i ∪ ⋃ s, stVfam_I4_4_1 ρ r U (stF_I4_4_1 ρ r U i) i s := h
    rcases h' with h1 | h1
    · exact exists_of_mem_stF_I4_4_1 ρ r U x i h1
    · obtain ⟨s, hs⟩ := Set.mem_iUnion.1 h1
      exact ⟨i, s, hs⟩

private theorem mem_stVi_iff_I4_4_1 (ρ : X → X → ℝ) (r : S → S → Prop) (U : S → Set X) (i : ℕ) (s : S)
    (x : X) :
    x ∈ stVi_I4_4_1 ρ r U i s ↔ ∃ c : X, (c ∉ stF_I4_4_1 ρ r U i ∧ c ∈ U s ∧ (∀ t, c ∈ U t → ¬ r t s) ∧
      openBall ρ c (3 * (1 / 2 : ℝ) ^ i) ⊆ U s) ∧ x ∈ openBall ρ c ((1 / 2 : ℝ) ^ i) := by
  unfold stVi_I4_4_1 stVfam_I4_4_1
  simp only [Set.mem_iUnion, Set.mem_ofPred_eq, exists_prop]

private theorem stVi_subset_U_I4_4_1 (ρ : X → X → ℝ) (r : S → S → Prop) (U : S → Set X) (i : ℕ)
    (s : S) : stVi_I4_4_1 ρ r U i s ⊆ U s := by
  intro x hx
  obtain ⟨c, ⟨_, _, _, hsub⟩, hxc⟩ := (mem_stVi_iff_I4_4_1 ρ r U i s x).1 hx
  rw [st_mem_ball_I4_4_1] at hxc
  have hq : (0 : ℝ) < (1 / 2) ^ i := by positivity
  exact hsub (st_mem_ball_I4_4_1.2 (by linarith))

private theorem stVi_isOpen_I4_4_1 [TopologicalSpace X] (ρ : X → X → ℝ) (r : S → S → Prop)
    (U : S → Set X) (hρ : IsMetric ρ) (hτ : metricTopology ρ = ‹TopologicalSpace X›) (i : ℕ)
    (s : S) : IsOpen (stVi_I4_4_1 ρ r U i s) := by
  unfold stVi_I4_4_1 stVfam_I4_4_1
  exact isOpen_biUnion fun c _ => st_isOpen_ball_I4_4_1 hρ hτ c _

/-- Points of `V_{s₁,i}` and `V_{s₂,i}` for `s₁ < s₂` are at distance `> 2⁻ⁱ` (book's (4)). -/
private theorem stVi_sep_I4_4_1 (ρ : X → X → ℝ) (r : S → S → Prop) (U : S → Set X) (hρ : IsMetric ρ)
    (i : ℕ) (s1 s2 : S) (h12 : r s1 s2) (x1 x2 : X)
    (h1 : x1 ∈ stVi_I4_4_1 ρ r U i s1) (h2 : x2 ∈ stVi_I4_4_1 ρ r U i s2) :
    (1 / 2 : ℝ) ^ i < ρ x1 x2 := by
  obtain ⟨c1, ⟨_, _, _, hsub1⟩, hx1⟩ := (mem_stVi_iff_I4_4_1 ρ r U i s1 x1).1 h1
  obtain ⟨c2, ⟨_, _, hfirst2, _⟩, hx2⟩ := (mem_stVi_iff_I4_4_1 ρ r U i s2 x2).1 h2
  have hc2 : c2 ∉ U s1 := fun h => hfirst2 s1 h h12
  rw [st_mem_ball_I4_4_1] at hx1 hx2
  have hq : (0 : ℝ) < (1 / 2) ^ i := by positivity
  have hd : 3 * (1 / 2 : ℝ) ^ i ≤ ρ c1 c2 := by
    by_contra hlt
    exact hc2 (hsub1 (st_mem_ball_I4_4_1.2 (not_le.1 hlt)))
  have t1 := st_tri_I4_4_1 hρ c1 x1 c2
  have t2 := st_tri_I4_4_1 hρ x1 x2 c2
  have sy := st_symm_I4_4_1 hρ c2 x2
  linarith

/-- Two points of distance `< δ ≤ 2⁻⁽ⁱ⁺¹⁾` from a common point lie in members of one index only. -/
private theorem stVi_eq_of_close_I4_4_1 (ρ : X → X → ℝ) (r : S → S → Prop) (U : S → Set X)
    (hρ : IsMetric ρ) [IsWellOrder S r] {i : ℕ} {x y1 y2 : X} {s1 s2 : S} {δ : ℝ}
    (hδ : δ ≤ (1 / 2 : ℝ) ^ (i + 1)) (h1 : ρ x y1 < δ) (h2 : ρ x y2 < δ)
    (hy1 : y1 ∈ stVi_I4_4_1 ρ r U i s1) (hy2 : y2 ∈ stVi_I4_4_1 ρ r U i s2) : s1 = s2 := by
  have hpow : (1 / 2 : ℝ) ^ i = 2 * (1 / 2 : ℝ) ^ (i + 1) := by
    rw [pow_succ]
    ring
  rcases trichotomous_of r s1 s2 with h | h | h
  · have hlt := stVi_sep_I4_4_1 ρ r U hρ i s1 s2 h y1 y2 hy1 hy2
    have t := st_tri_I4_4_1 hρ y1 x y2
    have sy := st_symm_I4_4_1 hρ y1 x
    linarith
  · exact h
  · have hlt := stVi_sep_I4_4_1 ρ r U hρ i s2 s1 h y2 y1 hy2 hy1
    have t := st_tri_I4_4_1 hρ y2 x y1
    have sy := st_symm_I4_4_1 hρ y2 x
    linarith

/-- Each level `V_{·,n}` is a discrete family. -/
private theorem stV_discrete_level_I4_4_1 [TopologicalSpace X] (ρ : X → X → ℝ) (r : S → S → Prop)
    (U : S → Set X) (hρ : IsMetric ρ) (hτ : metricTopology ρ = ‹TopologicalSpace X›)
    [IsWellOrder S r] (n : ℕ) :
    DiscreteFamily (fun p : {p : S × ℕ // p.2 = n} => stV_I4_4_1 ρ r U p.1) := by
  intro x
  refine ⟨openBall ρ x ((1 / 2 : ℝ) ^ (n + 1)), ⟨st_isOpen_ball_I4_4_1 hρ hτ x _, ?_⟩, ?_⟩
  · rw [st_mem_ball_I4_4_1, st_self_I4_4_1 hρ]
    positivity
  · intro p hp q hq
    obtain ⟨y1, hy1W, hy1A⟩ := hp
    obtain ⟨y2, hy2W, hy2A⟩ := hq
    obtain ⟨⟨s1, i1⟩, h1⟩ := p
    obtain ⟨⟨s2, i2⟩, h2⟩ := q
    have hi1 : i1 = n := h1
    have hi2 : i2 = n := h2
    have e1 : y1 ∈ stVi_I4_4_1 ρ r U i1 s1 := hy1A
    have e2 : y2 ∈ stVi_I4_4_1 ρ r U i2 s2 := hy2A
    rw [hi1] at e1
    rw [hi2] at e2
    have hs : s1 = s2 :=
      stVi_eq_of_close_I4_4_1 ρ r U hρ le_rfl (st_mem_ball_I4_4_1.1 hy1W) (st_mem_ball_I4_4_1.1 hy2W) e1 e2
    exact Subtype.ext (Prod.ext hs (hi1.trans hi2.symm))

/-- The family is locally finite (book's argument with the balls `B(x, 2⁻ᴺ)`). -/
private theorem stV_locallyFinite_I4_4_1 [TopologicalSpace X] (ρ : X → X → ℝ) (r : S → S → Prop)
    (U : S → Set X) (hρ : IsMetric ρ) (hτ : metricTopology ρ = ‹TopologicalSpace X›)
    [IsWellOrder S r] (hcov : ∀ x : X, ∃ (j : ℕ) (t : S), x ∈ stVi_I4_4_1 ρ r U j t) :
    LocallyFiniteFamily (stV_I4_4_1 ρ r U) := by
  intro x
  obtain ⟨j, t, hx⟩ := hcov x
  obtain ⟨r0, hr0, hball⟩ := (st_isOpen_iff_I4_4_1 hτ).1 (stVi_isOpen_I4_4_1 ρ r U hρ hτ j t) x hx
  obtain ⟨N0, hN0⟩ := exists_pow_lt_of_lt_one (half_pos hr0) (by norm_num : (1 / 2 : ℝ) < 1)
  obtain ⟨N, hjN, hN0N⟩ : ∃ N : ℕ, j < N ∧ N0 ≤ N := ⟨N0 + j + 1, by omega, by omega⟩
  have hanti : ∀ a b : ℕ, a ≤ b → (1 / 2 : ℝ) ^ b ≤ (1 / 2 : ℝ) ^ a :=
    fun a b h => pow_le_pow_of_le_one (by norm_num) (by norm_num) h
  have hsmall : ∀ i : ℕ, N ≤ i → (1 / 2 : ℝ) ^ i < r0 / 2 := fun i hi =>
    lt_of_le_of_lt (hanti N0 i (le_trans hN0N hi)) hN0
  have hsmallN : (1 / 2 : ℝ) ^ N < r0 / 2 := lt_of_le_of_lt (hanti N0 N hN0N) hN0
  -- Points of `V_{s,i}` with `i ≥ N` are far from `x` (book's (2) at the level of `x`).
  have hA : ∀ (i : ℕ) (s : S) (y : X), N ≤ i → ρ x y < (1 / 2 : ℝ) ^ N →
      y ∈ stVi_I4_4_1 ρ r U i s → False := by
    intro i s y hi hxy hy
    obtain ⟨c, ⟨hcF, _, _, _⟩, hyc⟩ := (mem_stVi_iff_I4_4_1 ρ r U i s y).1 hy
    rw [st_mem_ball_I4_4_1] at hyc
    have hji : j < i := lt_of_lt_of_le hjN hi
    have hcx : r0 ≤ ρ x c := by
      by_contra hlt
      exact hcF (stVi_subset_F_I4_4_1 ρ r U t hji (hball c (not_le.1 hlt)))
    have t1 := st_tri_I4_4_1 hρ x y c
    have sy := st_symm_I4_4_1 hρ y c
    have h1 := hsmall i hi
    linarith
  refine ⟨openBall ρ x ((1 / 2 : ℝ) ^ N), ⟨st_isOpen_ball_I4_4_1 hρ hτ x _, ?_⟩, ?_⟩
  · rw [st_mem_ball_I4_4_1, st_self_I4_4_1 hρ]
    positivity
  · have hsub : ∀ i : ℕ, i < N → Set.Subsingleton {p : S × ℕ | p.2 = i ∧
        (openBall ρ x ((1 / 2 : ℝ) ^ N) ∩ stV_I4_4_1 ρ r U p).Nonempty} := by
      intro i hi p hp q hq
      obtain ⟨hp2, y1, hy1W, hy1V⟩ := hp
      obtain ⟨hq2, y2, hy2W, hy2V⟩ := hq
      have e1 : y1 ∈ stVi_I4_4_1 ρ r U i p.1 := by
        rw [← hp2]
        exact hy1V
      have e2 : y2 ∈ stVi_I4_4_1 ρ r U i q.1 := by
        rw [← hq2]
        exact hy2V
      have hδ : (1 / 2 : ℝ) ^ N ≤ (1 / 2 : ℝ) ^ (i + 1) := hanti (i + 1) N hi
      have hs := stVi_eq_of_close_I4_4_1 ρ r U hρ hδ (st_mem_ball_I4_4_1.1 hy1W) (st_mem_ball_I4_4_1.1 hy2W) e1 e2
      exact Prod.ext hs (hp2.trans hq2.symm)
    have hPsub : {p : S × ℕ | (openBall ρ x ((1 / 2 : ℝ) ^ N) ∩ stV_I4_4_1 ρ r U p).Nonempty} ⊆
        ⋃ i ∈ Set.Iio N, {p : S × ℕ | p.2 = i ∧
          (openBall ρ x ((1 / 2 : ℝ) ^ N) ∩ stV_I4_4_1 ρ r U p).Nonempty} := by
      intro p hp
      have hpN : p.2 < N := by
        by_contra hc
        obtain ⟨y, hyW, hyV⟩ := hp
        exact hA p.2 p.1 y (not_lt.1 hc) (st_mem_ball_I4_4_1.1 hyW) hyV
      exact Set.mem_iUnion₂.2 ⟨p.2, hpN, ⟨rfl, hp⟩⟩
    exact Set.Finite.subset
      (Set.Finite.biUnion (Set.finite_Iio N) fun i hi => (hsub i hi).finite) hPsub

/-- The sets `V_{s,i}` cover `X` (book's cover argument). -/
private theorem stV_cover_I4_4_1 [TopologicalSpace X] (ρ : X → X → ℝ) (r : S → S → Prop)
    (U : S → Set X) (hρ : IsMetric ρ) (hτ : metricTopology ρ = ‹TopologicalSpace X›)
    [IsWellOrder S r] (hcov : ⋃ s, U s = univ) (hopen : ∀ s, IsOpen (U s)) (x : X) :
    ∃ (j : ℕ) (t : S), x ∈ stVi_I4_4_1 ρ r U j t := by
  have hmem : x ∈ ⋃ s, U s := by
    rw [hcov]
    exact Set.mem_univ x
  obtain ⟨s0, hs0⟩ := Set.mem_iUnion.1 hmem
  obtain ⟨s, hs, hmin⟩ :=
    WellFounded.has_min (IsWellOrder.wf (α := S) (r := r)) {s | x ∈ U s} ⟨s0, hs0⟩
  have hxs : x ∈ U s := hs
  obtain ⟨r0, hr0, hball⟩ := (st_isOpen_iff_I4_4_1 hτ).1 (hopen s) x hxs
  obtain ⟨i, hi⟩ :=
    exists_pow_lt_of_lt_one (div_pos hr0 (by norm_num : (0 : ℝ) < 3)) (by norm_num : (1 / 2 : ℝ) < 1)
  by_cases hF : x ∈ stF_I4_4_1 ρ r U i
  · obtain ⟨j, t, hj⟩ := exists_of_mem_stF_I4_4_1 ρ r U x i hF
    exact ⟨j, t, hj⟩
  · refine ⟨i, s, ?_⟩
    rw [mem_stVi_iff_I4_4_1]
    refine ⟨x, ⟨hF, hxs, fun t ht => hmin t ht, ?_⟩, ?_⟩
    · intro y hy
      rw [st_mem_ball_I4_4_1] at hy
      apply hball y
      linarith
    · rw [st_mem_ball_I4_4_1, st_self_I4_4_1 hρ]
      positivity

end StoneSets

/-- Engelking 4.4.1 (the Stone theorem). In a metrizable space, every open cover has an open refinement
that is both locally finite and σ-discrete. The refinement is an indexed family `V : T → Set X`, as in the
book, where `IsRefinement V U` says each member of `V` lies in some member of the cover `U`. -/
theorem exists_openRefinement_locallyFinite_sigmaDiscrete {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) {S : Type u} (U : S → Set X) (hU : IsOpenCover U) :
    ∃ (T : Type u) (V : T → Set X), IsOpenCover V ∧ IsRefinement V U ∧
      LocallyFiniteFamily V ∧ IsSigmaDiscreteFamily V := by
  obtain ⟨ρ, hρ, hτ⟩ := hX
  obtain ⟨hcov, hopen⟩ := hU
  have hcov' : ∀ x : X, ∃ (j : ℕ) (t : S), x ∈ stVi_I4_4_1 ρ WellOrderingRel U j t :=
    stV_cover_I4_4_1 ρ WellOrderingRel U hρ hτ hcov hopen
  refine ⟨S × ℕ, stV_I4_4_1 ρ WellOrderingRel U, ?_, ?_, ?_, ?_⟩
  · unfold IsOpenCover IsCover
    refine ⟨Set.eq_univ_of_forall fun x => ?_,
      fun p => stVi_isOpen_I4_4_1 ρ WellOrderingRel U hρ hτ p.2 p.1⟩
    obtain ⟨j, t, hx⟩ := hcov' x
    exact Set.mem_iUnion.2 ⟨(t, j), hx⟩
  · unfold IsRefinement
    intro p
    exact ⟨p.1, stVi_subset_U_I4_4_1 ρ WellOrderingRel U p.2 p.1⟩
  · exact stV_locallyFinite_I4_4_1 ρ WellOrderingRel U hρ hτ hcov'
  · unfold IsSigmaDiscreteFamily
    exact ⟨fun n => {p : S × ℕ | p.2 = n},
      fun n => stV_discrete_level_I4_4_1 ρ WellOrderingRel U hρ hτ n,
      fun p => ⟨p.2, show p.2 = p.2 from rfl⟩⟩

end Engelking

end I4_4_1

section I4_4_10

open Set Topology

namespace Engelking

-- LOCAL DEF: the subspace `X` of the plane in Example 4.4.10 (the book's `X`).
-- The three pieces are: the origin, the points `(k, 1/i + 1/(i·j))` for `k = 0, 1`, `1 ≤ i ≤ j`,
-- and the points `(1, 1/i)`.
def example4410Set : Set (ℝ × ℝ) :=
  {p | p = ((0 : ℝ), (0 : ℝ))} ∪
    {p | ∃ k : ℕ, k ≤ 1 ∧ ∃ i j : ℕ, 1 ≤ i ∧ i ≤ j ∧
      p = ((k : ℝ), 1 / (i : ℝ) + 1 / ((i : ℝ) * (j : ℝ)))} ∪
    {p | ∃ i : ℕ, 1 ≤ i ∧ p = ((1 : ℝ), 1 / (i : ℝ))}

-- LOCAL DEF: the equivalence `E` on the subspace of Example 4.4.10, identifying two points
-- exactly when they have the same second coordinate.
def example4410Setoid : Setoid ↥example4410Set :=
  Setoid.ker (fun x : ↥example4410Set => x.1.2)

-- LOCAL DEF: the set `F = {(1, 1/i) : i ≥ 1}` of the book's proof, as a subset of the subspace.
def example4410F : Set ↥example4410Set :=
  {x | ∃ i : ℕ, 1 ≤ i ∧ x.1 = ((1 : ℝ), 1 / (i : ℝ))}

/-! Auxiliary facts about the subspace `X` (private to this file). -/

private lemma i4410_memF {x : ↥example4410Set} :
    x ∈ example4410F ↔ ∃ i : ℕ, 1 ≤ i ∧ x.1 = ((1 : ℝ), 1 / (i : ℝ)) := Iff.rfl

/-- Every point of `X` is the origin, a point of the first kind `(k, 1/i + 1/(ij))`, or a point
`(1, 1/i)`. -/
private lemma i4410_mem_cases {p : ℝ × ℝ} (h : p ∈ example4410Set) :
    p = ((0 : ℝ), (0 : ℝ)) ∨
      (∃ k : ℕ, k ≤ 1 ∧ ∃ i j : ℕ, 1 ≤ i ∧ i ≤ j ∧
        p = ((k : ℝ), 1 / (i : ℝ) + 1 / ((i : ℝ) * (j : ℝ)))) ∨
      (∃ i : ℕ, 1 ≤ i ∧ p = ((1 : ℝ), 1 / (i : ℝ))) := by
  rcases h with (h | h) | h
  · exact Or.inl h
  · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr h)

private lemma i4410_mem_origin : ((0 : ℝ), (0 : ℝ)) ∈ example4410Set :=
  Or.inl (Or.inl rfl)

private lemma i4410_mem_two (k : ℕ) (hk : k ≤ 1) {i j : ℕ} (hi : 1 ≤ i) (hij : i ≤ j) :
    ((k : ℝ), 1 / (i : ℝ) + 1 / ((i : ℝ) * (j : ℝ))) ∈ example4410Set :=
  Or.inl (Or.inr ⟨k, hk, i, j, hi, hij, rfl⟩)

private lemma i4410_mem_three {i : ℕ} (hi : 1 ≤ i) : ((1 : ℝ), 1 / (i : ℝ)) ∈ example4410Set :=
  Or.inr ⟨i, hi, rfl⟩

/-- The origin of `X`, as an element of the subspace. -/
private def i4410_origin : ↥example4410Set := ⟨((0 : ℝ), (0 : ℝ)), i4410_mem_origin⟩

private lemma i4410_v_pos {i j : ℕ} (hi : 1 ≤ i) :
    (0 : ℝ) < 1 / (i : ℝ) + 1 / ((i : ℝ) * (j : ℝ)) := by
  have h1 : (0 : ℝ) < 1 / (i : ℝ) := one_div_pos.2 (by exact_mod_cast (show 0 < i by omega))
  have h2 : (0 : ℝ) ≤ 1 / ((i : ℝ) * (j : ℝ)) := by positivity
  linarith

private lemma i4410_inv_pos {m : ℕ} (hm : 1 ≤ m) : (0 : ℝ) < 1 / (m : ℝ) :=
  one_div_pos.2 (by exact_mod_cast (show 0 < m by omega))

/-- Number theory: `1/i + 1/(ij) = (j+1)/(ij)` is never of the form `1/m` (for `i ≤ j`). -/
private lemma i4410_nt {i j m : ℕ} (hi : 1 ≤ i) (hij : i ≤ j) (hm : 1 ≤ m) :
    1 / (i : ℝ) + 1 / ((i : ℝ) * (j : ℝ)) ≠ 1 / (m : ℝ) := by
  intro h
  have hi0 : (i : ℝ) ≠ 0 := by exact_mod_cast (show i ≠ 0 by omega)
  have hj0 : (j : ℝ) ≠ 0 := by exact_mod_cast (show j ≠ 0 by omega)
  have hm0 : (m : ℝ) ≠ 0 := by exact_mod_cast (show m ≠ 0 by omega)
  have e1 : 1 / (i : ℝ) + 1 / ((i : ℝ) * (j : ℝ)) = ((j : ℝ) + 1) / ((i : ℝ) * (j : ℝ)) := by
    field_simp
  rw [e1, div_eq_div_iff (mul_ne_zero hi0 hj0) hm0] at h
  have hN : (j + 1) * m = i * j := by
    have h' : ((j + 1 : ℕ) : ℝ) * (m : ℝ) = ((i * j : ℕ) : ℝ) := by
      push_cast
      linarith
    exact_mod_cast h'
  have hdvd : (j + 1) ∣ i * j := ⟨m, hN.symm⟩
  have hcop : Nat.Coprime (j + 1) j := by
    simp
  have hdi : (j + 1) ∣ i := hcop.dvd_of_dvd_mul_right hdvd
  have := Nat.le_of_dvd (by omega) hdi
  omega

private lemma i4410_eq_of_abs_lt_one {a b : ℝ} (ha : a = 0 ∨ a = 1) (hb : b = 0 ∨ b = 1)
    (h : |a - b| < 1) : a = b := by
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;>
    first | rfl | (exfalso; norm_num at h)

private lemma i4410_two_valued {p q r : ℝ} (hp : p = 0 ∨ p = 1) (hq : q = 0 ∨ q = 1)
    (hr : r = 0 ∨ r = 1) (hpq : p ≠ q) : r = p ∨ r = q := by
  rcases hp with rfl | rfl <;> rcases hq with rfl | rfl <;> rcases hr with rfl | rfl <;>
    first | exact Or.inl rfl | exact Or.inr rfl | exact absurd rfl hpq

/-- The first coordinate of a point of `X` is `0` or `1`. -/
private lemma i4410_fst (x : ↥example4410Set) : x.1.1 = 0 ∨ x.1.1 = 1 := by
  rcases i4410_mem_cases x.2 with h | ⟨k, hk, i, j, hi, hij, h⟩ | ⟨i, hi, h⟩
  · exact Or.inl (by simp [h])
  · have hk' : k = 0 ∨ k = 1 := by omega
    rcases hk' with rfl | rfl
    · exact Or.inl (by simp [h])
    · exact Or.inr (by simp [h])
  · exact Or.inr (by simp [h])

private lemma i4410_ext {a b : ↥example4410Set} (h1 : a.1.1 = b.1.1) (h2 : a.1.2 = b.1.2) :
    a = b :=
  Subtype.ext (Prod.ext h1 h2)

private lemma i4410_mk_eq {a b : ↥example4410Set} :
    Quotient.mk example4410Setoid a = Quotient.mk example4410Setoid b ↔ a.1.2 = b.1.2 :=
  ⟨fun h => Quotient.exact h, fun h => Quotient.sound h⟩

/-- The closed set `{0} ∪ {1/n : n ≥ 1}` of the real line. -/
private noncomputable def i4410C : Set ℝ := insert 0 (Set.range fun n : ℕ => 1 / ((n : ℝ) + 1))

private lemma i4410_isClosed_C : IsClosed i4410C :=
  (tendsto_one_div_add_atTop_nhds_zero_nat.isCompact_insert_range).isClosed

private lemma i4410_one_div_mem_C {m : ℕ} (hm : 1 ≤ m) : (1 : ℝ) / (m : ℝ) ∈ i4410C := by
  obtain ⟨n, rfl⟩ : ∃ n, m = n + 1 := ⟨m - 1, by omega⟩
  exact Or.inr ⟨n, by norm_num⟩

/-- A point of `X` whose second coordinate is `1/m` lies in `F`. -/
private lemma i4410_mem_F_of_snd {x : ↥example4410Set} {m : ℕ} (hm : 1 ≤ m)
    (hx : x.1.2 = 1 / (m : ℝ)) : x ∈ example4410F := by
  rcases i4410_mem_cases x.2 with h | ⟨k, hk, i, j, hi, hij, h⟩ | ⟨i, hi, h⟩
  · exfalso
    have h0 : x.1.2 = 0 := by rw [h]
    have := i4410_inv_pos hm
    linarith
  · exfalso
    have hv : x.1.2 = 1 / (i : ℝ) + 1 / ((i : ℝ) * (j : ℝ)) := by rw [h]
    exact i4410_nt hi hij hm (hv.symm.trans hx)
  · exact i4410_memF.2 ⟨i, hi, h⟩

/-- A point of `X` with first coordinate `1` and second coordinate in `{0} ∪ {1/n}` lies in `F`. -/
private lemma i4410_mem_F_of_C {x : ↥example4410Set} (h1 : x.1.1 = 1) (h2 : x.1.2 ∈ i4410C) :
    x ∈ example4410F := by
  rcases i4410_mem_cases x.2 with h | ⟨k, hk, i, j, hi, hij, h⟩ | ⟨i, hi, h⟩
  · exfalso
    have h0 : x.1.1 = 0 := by rw [h]
    linarith
  · exfalso
    have hv : x.1.2 = 1 / (i : ℝ) + 1 / ((i : ℝ) * (j : ℝ)) := by rw [h]
    rw [hv] at h2
    rcases h2 with h0 | ⟨n, hn⟩
    · have := i4410_v_pos (j := j) hi
      linarith
    · have hn' : (1 : ℝ) / ((n + 1 : ℕ) : ℝ) = 1 / (i : ℝ) + 1 / ((i : ℝ) * (j : ℝ)) := by
        rw [← hn]
        norm_num
      exact i4410_nt hi hij (by omega : 1 ≤ n + 1) hn'.symm
  · exact i4410_memF.2 ⟨i, hi, h⟩

private lemma i4410_isClosed_F : IsClosed example4410F := by
  have hG : IsClosed {p : ℝ × ℝ | p.1 = 1 ∧ p.2 ∈ i4410C} :=
    (isClosed_eq continuous_fst continuous_const).inter (i4410_isClosed_C.preimage continuous_snd)
  have hpre : (Subtype.val ⁻¹' {p : ℝ × ℝ | p.1 = 1 ∧ p.2 ∈ i4410C} :
      Set ↥example4410Set) = example4410F := by
    ext x
    constructor
    · rintro ⟨h1, h2⟩
      exact i4410_mem_F_of_C h1 h2
    · intro hx
      obtain ⟨i, hi, h⟩ := i4410_memF.1 hx
      refine ⟨?_, ?_⟩
      · show x.1.1 = 1
        rw [h]
      · show x.1.2 ∈ i4410C
        rw [h]
        exact i4410_one_div_mem_C hi
  rw [← hpre]
  exact hG.preimage continuous_subtypeVal

/-- The equation `|a - b| < 1` for `a, b ∈ {0, 1}` forces `a = b`. -/
private lemma i4410_iso_real {i j : ℕ} (hi : 1 ≤ i) (hij : i ≤ j) :
    ∃ ε : ℝ, 0 < ε ∧ ε ≤ 1 ∧ ∀ x : ↥example4410Set,
      |x.1.2 - (1 / (i : ℝ) + 1 / ((i : ℝ) * (j : ℝ)))| < ε →
        x.1.2 = 1 / (i : ℝ) + 1 / ((i : ℝ) * (j : ℝ)) := by
  have hi0 : (0 : ℝ) < i := by exact_mod_cast (show 0 < i by omega)
  have hj0 : (0 : ℝ) < j := by exact_mod_cast (show 0 < j by omega)
  have hi1 : (1 : ℝ) ≤ i := by exact_mod_cast hi
  have hj1 : (1 : ℝ) ≤ j := by exact_mod_cast (show 1 ≤ j by omega)
  have hij' : (i : ℝ) ≤ j := by exact_mod_cast hij
  obtain ⟨ε, hε_def⟩ : ∃ ε : ℝ, ε = 1 / ((i : ℝ) * (j : ℝ) * ((j : ℝ) + 1)) := ⟨_, rfl⟩
  have hij0 : (0 : ℝ) < (i : ℝ) * (j : ℝ) := mul_pos hi0 hj0
  have hε0 : 0 < ε := by
    rw [hε_def]
    exact one_div_pos.2 (mul_pos hij0 (by linarith))
  have hε1 : ε ≤ 1 := by
    rw [hε_def, div_le_one (mul_pos hij0 (by linarith))]
    nlinarith
  -- points far below `1/i` are far from `v`
  have hlow : ∀ u : ℝ, u ≤ 1 / (i : ℝ) →
      ε ≤ (1 / (i : ℝ) + 1 / ((i : ℝ) * (j : ℝ))) - u := by
    intro u hu
    have h1 : ε ≤ 1 / ((i : ℝ) * (j : ℝ)) := by
      rw [hε_def]
      apply one_div_le_one_div_of_le hij0
      nlinarith [mul_pos hij0 hj0]
    linarith
  -- points below `1/i'` for `i' < i` are far from `v`
  have hgap : ∀ u : ℝ, ∀ i' : ℕ, 1 ≤ i' → i' < i → 1 / (i' : ℝ) ≤ u →
      ε ≤ u - (1 / (i : ℝ) + 1 / ((i : ℝ) * (j : ℝ))) := by
    intro u i' hi' hii' hu
    have hi'0 : (0 : ℝ) < i' := by exact_mod_cast (show 0 < i' by omega)
    have hc : (i' : ℝ) + 1 ≤ i := by exact_mod_cast (show i' + 1 ≤ i by omega)
    have hi2 : (0 : ℝ) < (i : ℝ) - 1 := by linarith
    have him1 : 1 / ((i : ℝ) - 1) ≤ 1 / (i' : ℝ) :=
      one_div_le_one_div_of_le hi'0 (by linarith)
    have key : 1 / ((i : ℝ) - 1) - (1 / (i : ℝ) + 1 / ((i : ℝ) * (j : ℝ))) - ε
        = ((j : ℝ) * ((j : ℝ) + 1) - ((i : ℝ) - 1) * ((j : ℝ) + 2)) /
          ((i : ℝ) * ((i : ℝ) - 1) * (j : ℝ) * ((j : ℝ) + 1)) := by
      rw [hε_def]
      have hne1 : (i : ℝ) - 1 ≠ 0 := ne_of_gt hi2
      field_simp
      ring
    have hnum : 0 ≤ (j : ℝ) * ((j : ℝ) + 1) - ((i : ℝ) - 1) * ((j : ℝ) + 2) := by
      nlinarith [mul_nonneg (by linarith : (0 : ℝ) ≤ (j : ℝ) + 2) (sub_nonneg.2 hij')]
    have hden : 0 < (i : ℝ) * ((i : ℝ) - 1) * (j : ℝ) * ((j : ℝ) + 1) :=
      mul_pos (mul_pos (mul_pos hi0 hi2) hj0) (by linarith)
    have hfin : 0 ≤ 1 / ((i : ℝ) - 1) - (1 / (i : ℝ) + 1 / ((i : ℝ) * (j : ℝ))) - ε := by
      rw [key]
      exact div_nonneg hnum hden.le
    linarith
  -- points with larger first index `i' > i` have second coordinate at most `1/i`
  have hup : ∀ i' j' : ℕ, i < i' → i' ≤ j' →
      1 / (i' : ℝ) + 1 / ((i' : ℝ) * (j' : ℝ)) ≤ 1 / (i : ℝ) := by
    intro i' j' hii' hi'j'
    have hi'0 : (0 : ℝ) < i' := by exact_mod_cast (show 0 < i' by omega)
    have hj'0 : (0 : ℝ) < j' := by exact_mod_cast (show 0 < j' by omega)
    have hc : (i : ℝ) + 1 ≤ i' := by exact_mod_cast (show i + 1 ≤ i' by omega)
    have hc2 : (i' : ℝ) ≤ j' := by exact_mod_cast hi'j'
    have hne1 : (i' : ℝ) ≠ 0 := ne_of_gt hi'0
    have hne2 : (j' : ℝ) ≠ 0 := ne_of_gt hj'0
    have e : 1 / (i' : ℝ) + 1 / ((i' : ℝ) * (j' : ℝ))
        = ((j' : ℝ) + 1) / ((i' : ℝ) * (j' : ℝ)) := by
      field_simp
    rw [e, div_le_iff₀ (mul_pos hi'0 hj'0), div_mul_eq_mul_div, le_div_iff₀ hi0]
    nlinarith [mul_le_mul_of_nonneg_right hc hj'0.le]
  -- same first index, different second index: distance at least `ε`
  have hsame : ∀ j' : ℕ, i ≤ j' → j' ≠ j →
      ε ≤ |1 / ((i : ℝ) * (j' : ℝ)) - 1 / ((i : ℝ) * (j : ℝ))| := by
    intro j' hij2 hne
    have hj'0 : (0 : ℝ) < j' := by exact_mod_cast (show 0 < j' by omega)
    have hden0 : 0 < (i : ℝ) * (j : ℝ) * (j' : ℝ) * ((j : ℝ) + 1) :=
      mul_pos (mul_pos (mul_pos hi0 hj0) hj'0) (by linarith)
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have hc : (j' : ℝ) + 1 ≤ j := by exact_mod_cast (show j' + 1 ≤ j by omega)
      have key : 1 / ((i : ℝ) * (j' : ℝ)) - 1 / ((i : ℝ) * (j : ℝ)) - ε
          = ((j : ℝ) * ((j : ℝ) + 1) - (j' : ℝ) * ((j : ℝ) + 2)) /
            ((i : ℝ) * (j : ℝ) * (j' : ℝ) * ((j : ℝ) + 1)) := by
        rw [hε_def]
        field_simp
        ring
      have hnum : 0 ≤ (j : ℝ) * ((j : ℝ) + 1) - (j' : ℝ) * ((j : ℝ) + 2) := by
        nlinarith [mul_nonneg (by linarith : (0 : ℝ) ≤ (j : ℝ) - 1 - j')
          (by linarith : (0 : ℝ) ≤ (j : ℝ) + 2)]
      have hfin : 0 ≤ 1 / ((i : ℝ) * (j' : ℝ)) - 1 / ((i : ℝ) * (j : ℝ)) - ε := by
        rw [key]
        exact div_nonneg hnum hden0.le
      exact le_abs.2 (Or.inl (by linarith))
    · have hc : (j : ℝ) + 1 ≤ j' := by exact_mod_cast (show j + 1 ≤ j' by omega)
      have key : 1 / ((i : ℝ) * (j : ℝ)) - 1 / ((i : ℝ) * (j' : ℝ)) - ε
          = ((j : ℝ) * ((j' : ℝ) - (j : ℝ) - 1)) /
            ((i : ℝ) * (j : ℝ) * (j' : ℝ) * ((j : ℝ) + 1)) := by
        rw [hε_def]
        field_simp
        ring
      have hnum : 0 ≤ (j : ℝ) * ((j' : ℝ) - (j : ℝ) - 1) :=
        mul_nonneg hj0.le (by linarith)
      have hfin : 0 ≤ 1 / ((i : ℝ) * (j : ℝ)) - 1 / ((i : ℝ) * (j' : ℝ)) - ε := by
        rw [key]
        exact div_nonneg hnum hden0.le
      exact le_abs.2 (Or.inr (by linarith))
  refine ⟨ε, hε0, hε1, fun x hx => ?_⟩
  have hab := abs_lt.1 hx
  rcases i4410_mem_cases x.2 with h | ⟨k, hk, i', j', hi', hi'j', h⟩ | ⟨m, hm, h⟩
  · exfalso
    have hu : x.1.2 = 0 := by rw [h]
    have := hlow 0 (by positivity)
    linarith [hab.1]
  · have hu : x.1.2 = 1 / (i' : ℝ) + 1 / ((i' : ℝ) * (j' : ℝ)) := by rw [h]
    rcases lt_trichotomy i' i with hlt | heq | hgt
    · exfalso
      have hpos : (0 : ℝ) ≤ 1 / ((i' : ℝ) * (j' : ℝ)) := by positivity
      have := hgap x.1.2 i' hi' hlt (by rw [hu]; linarith)
      linarith [hab.2]
    · rw [heq] at hu hi'j'
      rcases lt_trichotomy j' j with hlt' | heq' | hgt'
      · exfalso
        have hn := hsame j' hi'j' (ne_of_lt hlt')
        have e : x.1.2 - (1 / (i : ℝ) + 1 / ((i : ℝ) * (j : ℝ)))
            = 1 / ((i : ℝ) * (j' : ℝ)) - 1 / ((i : ℝ) * (j : ℝ)) := by
          rw [hu]
          ring
        rw [e] at hx
        linarith
      · rw [heq'] at hu
        exact hu
      · exfalso
        have hn := hsame j' hi'j' (ne_of_gt hgt')
        have e : x.1.2 - (1 / (i : ℝ) + 1 / ((i : ℝ) * (j : ℝ)))
            = 1 / ((i : ℝ) * (j' : ℝ)) - 1 / ((i : ℝ) * (j : ℝ)) := by
          rw [hu]
          ring
        rw [e] at hx
        linarith
    · exfalso
      have := hlow x.1.2 (by rw [hu]; exact hup i' j' hgt hi'j')
      linarith [hab.1]
  · exfalso
    have hu : x.1.2 = 1 / (m : ℝ) := by rw [h]
    rcases lt_or_ge m i with hlt | hge
    · have := hgap x.1.2 m hm hlt (le_of_eq hu.symm)
      linarith [hab.2]
    · have hle : 1 / (m : ℝ) ≤ 1 / (i : ℝ) :=
        one_div_le_one_div_of_le hi0 (by exact_mod_cast hge)
      have := hlow x.1.2 (by rw [hu]; exact hle)
      linarith [hab.1]

/-- Points of `X` in the fibre of a point of `X` (other than the point itself) are isolated. -/
private lemma i4410_isOpen_singleton_of_ne {w a : ↥example4410Set} (hne : a ≠ w)
    (hw : a.1.2 = w.1.2) : IsOpen ({w} : Set ↥example4410Set) := by
  rcases i4410_mem_cases w.2 with h | ⟨k, hk, i, j, hi, hij, h⟩ | ⟨i, hi, h⟩
  · exfalso
    have hw0 : w.1.2 = 0 := by rw [h]
    rcases i4410_mem_cases a.2 with ha | ⟨k, hk, i', j', hi', hi'j', ha⟩ | ⟨m, hm, ha⟩
    · exact hne (Subtype.ext (by rw [ha, h]))
    · have hav : a.1.2 = 1 / (i' : ℝ) + 1 / ((i' : ℝ) * (j' : ℝ)) := by rw [ha]
      linarith [i4410_v_pos (j := j') hi']
    · have hav : a.1.2 = 1 / (m : ℝ) := by rw [ha]
      linarith [i4410_inv_pos hm]
  · obtain ⟨ε, hε, hε1, hiso⟩ := i4410_iso_real hi hij
    rw [Metric.isOpen_singleton_iff]
    refine ⟨ε, hε, fun y hy => ?_⟩
    simp only [Subtype.dist_eq, Prod.dist_eq, Real.dist_eq] at hy
    obtain ⟨h1, h2⟩ := max_lt_iff.1 hy
    have hw2 : w.1.2 = 1 / (i : ℝ) + 1 / ((i : ℝ) * (j : ℝ)) := by rw [h]
    have hwk : w.1.1 = (k : ℝ) := by rw [h]
    rw [hw2] at h2
    have hy2 := hiso y h2
    have hk01 : w.1.1 = 0 ∨ w.1.1 = 1 := by
      rw [hwk]
      rcases (show k = 0 ∨ k = 1 by omega) with rfl | rfl <;> norm_num
    have hfst : y.1.1 = w.1.1 :=
      i4410_eq_of_abs_lt_one (i4410_fst y) hk01 (lt_of_lt_of_le h1 hε1)
    exact Subtype.ext (Prod.ext hfst (hy2.trans hw2.symm))
  · exfalso
    have hwv : w.1.2 = 1 / (i : ℝ) := by rw [h]
    rcases i4410_mem_cases a.2 with ha | ⟨k, hk, i', j', hi', hi'j', ha⟩ | ⟨m, hm, ha⟩
    · have hav : a.1.2 = 0 := by rw [ha]
      linarith [i4410_inv_pos hi]
    · have hav : a.1.2 = 1 / (i' : ℝ) + 1 / ((i' : ℝ) * (j' : ℝ)) := by rw [ha]
      have e : 1 / (i' : ℝ) + 1 / ((i' : ℝ) * (j' : ℝ)) = 1 / (i : ℝ) := by
        rw [← hav, hw, hwv]
      exact i4410_nt hi' hi'j' hi e
    · have hav : a.1.2 = 1 / (m : ℝ) := by rw [ha]
      have e : (1 : ℝ) / (m : ℝ) = 1 / (i : ℝ) := by
        rw [← hav, hw, hwv]
      have e2 : (m : ℝ) = (i : ℝ) := by
        simp only [one_div] at e
        exact inv_inj.1 e
      have hmi : m = i := by exact_mod_cast e2
      exact hne (Subtype.ext (by rw [ha, h, hmi]))

/-- Engelking 4.4.10. The natural quotient map of the subspace `X` of the plane by the relation
`E` (identifying points with equal second coordinate) is an open mapping. -/
theorem isOpenMapping_quotient_mk_example4410 :
    IsOpenMapping (Quotient.mk example4410Setoid) := by
  unfold IsOpenMapping
  refine ⟨continuous_def.2 fun U hU => isOpen_quotient_iff.1 hU, fun A hA => ?_⟩
  rw [isOpen_quotient_iff, isOpen_iff_forall_mem_open]
  rintro w ⟨a, haA, hmk⟩
  have hwa : a.1.2 = w.1.2 := i4410_mk_eq.1 hmk
  by_cases haw : a = w
  · refine ⟨A, fun x hx => Set.mem_image_of_mem _ hx, hA, ?_⟩
    rw [← haw]
    exact haA
  · exact ⟨{w}, Set.singleton_subset_iff.2 ⟨a, haA, hmk⟩,
      i4410_isOpen_singleton_of_ne haw hwa, Set.mem_singleton w⟩

/-- Engelking 4.4.10. The quotient space `Y = X/E` is a Hausdorff space. -/
theorem t2Space_quotient_example4410 :
    T2Space (Quotient example4410Setoid) := by
  have hcont : Continuous (fun x : ↥example4410Set => x.1.2) :=
    continuous_snd.comp continuous_subtypeVal
  let f : Quotient example4410Setoid → ℝ :=
    Quotient.lift (fun x : ↥example4410Set => x.1.2) (fun a b h => h)
  have hf : Continuous f := hcont.quotient_lift (fun a b h => h)
  have hinj : Function.Injective f := by
    intro p q hpq
    obtain ⟨p0, rfl⟩ := Quotient.exists_rep p
    obtain ⟨q0, rfl⟩ := Quotient.exists_rep q
    exact i4410_mk_eq.2 hpq
  exact T2Space.of_injective_continuous hinj hf

/-- Engelking 4.4.10. Every fibre of the quotient map onto `Y = X/E` is a one-point or a
two-point set. -/
theorem encard_fiber_quotient_mk_example4410 (y : Quotient example4410Setoid) :
    (Quotient.mk example4410Setoid ⁻¹' {y}).encard = 1 ∨
      (Quotient.mk example4410Setoid ⁻¹' {y}).encard = 2 := by
  obtain ⟨y0, rfl⟩ := Quotient.exists_rep y
  have hmem : ∀ c : ↥example4410Set,
      c ∈ Quotient.mk example4410Setoid ⁻¹' {Quotient.mk example4410Setoid y0} ↔
        c.1.2 = y0.1.2 := fun c => by
    rw [Set.mem_preimage, Set.mem_singleton_iff, i4410_mk_eq]
  have hy0 : y0 ∈ Quotient.mk example4410Setoid ⁻¹' {Quotient.mk example4410Setoid y0} :=
    (hmem y0).2 rfl
  by_cases hsub : ∃ a ∈ Quotient.mk example4410Setoid ⁻¹' {Quotient.mk example4410Setoid y0},
      ∃ b ∈ Quotient.mk example4410Setoid ⁻¹' {Quotient.mk example4410Setoid y0}, a ≠ b
  · obtain ⟨a, ha, b, hb, hab⟩ := hsub
    have ha2 := (hmem a).1 ha
    have hb2 := (hmem b).1 hb
    have hfab : a.1.1 ≠ b.1.1 := fun h => hab (i4410_ext h (ha2.trans hb2.symm))
    right
    rw [Set.encard_eq_two]
    refine ⟨a, b, hab, ?_⟩
    ext c
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff]
    constructor
    · intro hc
      have hc2 := (hmem c).1 hc
      rcases i4410_two_valued (i4410_fst a) (i4410_fst b) (i4410_fst c) hfab with h | h
      · exact Or.inl (i4410_ext h (hc2.trans ha2.symm))
      · exact Or.inr (i4410_ext h (hc2.trans hb2.symm))
    · rintro (rfl | rfl)
      · exact ha
      · exact hb
  · left
    rw [Set.encard_eq_one]
    refine ⟨y0, ?_⟩
    ext c
    simp only [Set.mem_singleton_iff]
    constructor
    · intro hc
      by_contra hne
      exact hsub ⟨c, hc, y0, hy0, hne⟩
    · rintro rfl
      exact hy0

/-- Engelking 4.4.10. The image in `Y` of the set `F` of points `(1, 1/i)` is closed in `Y`. -/
theorem isClosed_quotient_mk_image_example4410F :
    IsClosed (Quotient.mk example4410Setoid '' example4410F) := by
  have hpre : Quotient.mk example4410Setoid ⁻¹' (Quotient.mk example4410Setoid '' example4410F)
      = example4410F := by
    ext x
    constructor
    · rintro ⟨f, hf, hmk⟩
      obtain ⟨i, hi, hfi⟩ := i4410_memF.1 hf
      have hfx : f.1.2 = x.1.2 := i4410_mk_eq.1 hmk
      have hf2 : f.1.2 = 1 / (i : ℝ) := by rw [hfi]
      exact i4410_mem_F_of_snd hi (hfx.symm.trans hf2)
    · intro hx
      exact Set.mem_image_of_mem _ hx
  rw [← isOpen_compl_iff, isOpen_quotient_iff, Set.preimage_compl, hpre]
  exact i4410_isClosed_F.isOpen_compl

/-- Engelking 4.4.10. The image in `Y` of the origin does not belong to the image of `F`. -/
theorem quotient_mk_origin_not_mem_image_example4410F :
    ∀ x0 : ↥example4410Set, x0.1 = ((0 : ℝ), (0 : ℝ)) →
      Quotient.mk example4410Setoid x0 ∉ Quotient.mk example4410Setoid '' example4410F := by
  intro x0 hx0 hmem
  obtain ⟨f, hf, hmk⟩ := hmem
  obtain ⟨i, hi, hfi⟩ := i4410_memF.1 hf
  have h1 : f.1.2 = x0.1.2 := i4410_mk_eq.1 hmk
  have h2 : f.1.2 = 1 / (i : ℝ) := by rw [hfi]
  have h3 : x0.1.2 = 0 := by rw [hx0]
  have h4 := i4410_inv_pos hi
  linarith

/-- Engelking 4.4.10. For the origin `x0` of `X` and open sets `U, V` of `Y` with the image of
`x0` in `U` and the image of `F` in `V`, the sets `U` and `V` intersect. -/
theorem inter_nonempty_of_open_quotient_example4410 :
    ∀ x0 : ↥example4410Set, x0.1 = ((0 : ℝ), (0 : ℝ)) →
      ∀ U V : Set (Quotient example4410Setoid), IsOpen U → IsOpen V →
        Quotient.mk example4410Setoid x0 ∈ U → Quotient.mk example4410Setoid '' example4410F ⊆ V →
          (U ∩ V).Nonempty := by
  intro x0 hx0 U V hU hV hxU hFV
  have hWU : IsOpen (Quotient.mk example4410Setoid ⁻¹' U) := isOpen_quotient_iff.1 hU
  have hWV : IsOpen (Quotient.mk example4410Setoid ⁻¹' V) := isOpen_quotient_iff.1 hV
  obtain ⟨ε, hε, hballU⟩ := Metric.isOpen_iff.1 hWU x0 hxU
  -- a level `i0` with `1/i0 < ε/2`
  obtain ⟨i0, hi0, hi0ε⟩ : ∃ i0 : ℕ, 1 ≤ i0 ∧ 1 / (i0 : ℝ) < ε / 2 := by
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt (half_pos hε)
    exact ⟨N + 1, by omega, by push_cast; exact hN⟩
  have hi0r : (1 : ℝ) ≤ i0 := by exact_mod_cast hi0
  have hi0pos : (0 : ℝ) < i0 := by linarith
  obtain ⟨p1, hp1⟩ : ∃ p1 : ↥example4410Set, p1.1 = ((1 : ℝ), 1 / (i0 : ℝ)) :=
    ⟨⟨_, i4410_mem_three hi0⟩, rfl⟩
  have hp1F : p1 ∈ example4410F := i4410_memF.2 ⟨i0, hi0, hp1⟩
  have hp1V : Quotient.mk example4410Setoid p1 ∈ V := hFV (Set.mem_image_of_mem _ hp1F)
  obtain ⟨ε2, hε2, hballV⟩ := Metric.isOpen_iff.1 hWV p1 hp1V
  -- a level `j0 ≥ i0` with `1/j0 < ε2`
  obtain ⟨j0, hi0j0, hj0ε⟩ : ∃ j0 : ℕ, i0 ≤ j0 ∧ 1 / (j0 : ℝ) < ε2 := by
    obtain ⟨M, hM⟩ := exists_nat_one_div_lt hε2
    refine ⟨i0 + M, by omega, lt_of_le_of_lt ?_ hM⟩
    apply one_div_le_one_div_of_le (by positivity)
    push_cast
    linarith
  have hj0r : (1 : ℝ) ≤ j0 := by
    have : 1 ≤ j0 := le_trans hi0 hi0j0
    exact_mod_cast this
  have hj0pos : (0 : ℝ) < j0 := by linarith
  have hij0r : (i0 : ℝ) ≤ j0 := by exact_mod_cast hi0j0
  obtain ⟨a, ha⟩ : ∃ a : ↥example4410Set,
      a.1 = (((0 : ℕ) : ℝ), 1 / (i0 : ℝ) + 1 / ((i0 : ℝ) * (j0 : ℝ))) :=
    ⟨⟨_, i4410_mem_two 0 (by norm_num) hi0 hi0j0⟩, rfl⟩
  obtain ⟨b, hb⟩ : ∃ b : ↥example4410Set,
      b.1 = (((1 : ℕ) : ℝ), 1 / (i0 : ℝ) + 1 / ((i0 : ℝ) * (j0 : ℝ))) :=
    ⟨⟨_, i4410_mem_two 1 (by norm_num) hi0 hi0j0⟩, rfl⟩
  have hv_pos : (0 : ℝ) < 1 / (i0 : ℝ) + 1 / ((i0 : ℝ) * (j0 : ℝ)) := i4410_v_pos hi0
  have hv_small : 1 / (i0 : ℝ) + 1 / ((i0 : ℝ) * (j0 : ℝ)) < ε := by
    have h1 : 1 / ((i0 : ℝ) * (j0 : ℝ)) ≤ 1 / (i0 : ℝ) :=
      one_div_le_one_div_of_le hi0pos (by nlinarith)
    linarith
  have ha_ball : dist a x0 < ε := by
    rw [Subtype.dist_eq, ha, hx0, Prod.dist_eq, max_lt_iff]
    constructor
    · dsimp only
      rw [Real.dist_eq]
      norm_num
      exact hε
    · dsimp only
      rw [Real.dist_eq, sub_zero, abs_of_pos hv_pos]
      exact hv_small
  have hb_ball : dist b p1 < ε2 := by
    rw [Subtype.dist_eq, hb, hp1, Prod.dist_eq, max_lt_iff]
    constructor
    · dsimp only
      rw [Real.dist_eq]
      norm_num
      exact hε2
    · dsimp only
      have e : 1 / (i0 : ℝ) + 1 / ((i0 : ℝ) * (j0 : ℝ)) - 1 / (i0 : ℝ)
          = 1 / ((i0 : ℝ) * (j0 : ℝ)) := by ring
      rw [Real.dist_eq, e, abs_of_pos (one_div_pos.2 (mul_pos hi0pos hj0pos))]
      have h1 : 1 / ((i0 : ℝ) * (j0 : ℝ)) ≤ 1 / (j0 : ℝ) :=
        one_div_le_one_div_of_le hj0pos (by nlinarith)
      linarith
  have hab : Quotient.mk example4410Setoid a = Quotient.mk example4410Setoid b :=
    i4410_mk_eq.2 (by rw [ha, hb])
  have hUa : Quotient.mk example4410Setoid a ∈ U := hballU (Metric.mem_ball.2 ha_ball)
  have hVb : Quotient.mk example4410Setoid a ∈ V := by
    rw [hab]
    exact hballV (Metric.mem_ball.2 hb_ball)
  exact ⟨Quotient.mk example4410Setoid a, hUa, hVb⟩

/-- Engelking 4.4.10. The quotient space `Y = X/E` is not a regular space. -/
theorem not_isRegularSpace_quotient_example4410 :
    ¬ IsRegularSpace (Quotient example4410Setoid) := by
  intro h
  obtain ⟨_, h2⟩ := h
  obtain ⟨U1, U2, hU1, hU2, hx, hF, hd⟩ :=
    h2 (Quotient.mk example4410Setoid i4410_origin)
      (Quotient.mk example4410Setoid '' example4410F)
      isClosed_quotient_mk_image_example4410F
      (quotient_mk_origin_not_mem_image_example4410F i4410_origin rfl)
  have hne := inter_nonempty_of_open_quotient_example4410 i4410_origin rfl U1 U2 hU1 hU2 hx hF
  rw [hd] at hne
  exact Set.not_nonempty_empty hne

end Engelking

end I4_4_10

section I4_4_12

open Set Topology
namespace Engelking

universe u

/-- Engelking 4.4.12. If every open cover of a space `X` has a locally finite closed refinement,
then every open cover of `X` has a locally finite open refinement. Covers and refinements are
indexed families, as in `IsOpenCover`, `IsClosedCover` and `IsRefinement`. -/
theorem exists_locallyFiniteOpenRefinement_of_locallyFiniteClosedRefinement
    {X : Type u} [TopologicalSpace X]
    (hclosed : ∀ (S : Type u) (U : S → Set X), IsOpenCover U →
      ∃ (T : Type u) (F : T → Set X), IsClosedCover F ∧ IsRefinement F U ∧ LocallyFiniteFamily F) :
    ∀ (S : Type u) (U : S → Set X), IsOpenCover U →
      ∃ (T : Type u) (V : T → Set X), IsOpenCover V ∧ IsRefinement V U ∧ LocallyFiniteFamily V := by
  classical
  intro S U hU
  -- A locally finite closed refinement `A` of `U`, from the hypothesis.
  obtain ⟨T, A, hAcl, hAref, hAlf⟩ := hclosed S U hU
  have hcA : ⋃ t, A t = univ := hAcl.1
  have hAref' : ∀ t, ∃ s, A t ⊆ U s := hAref
  choose u hu using hAref'
  -- For each point `x`, an open neighbourhood `V x` meeting only finitely many `A t`.
  have hV : ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {t | (W ∩ A t).Nonempty}.Finite := by
    intro x
    obtain ⟨N, ⟨hNo, hxN⟩, hfin⟩ := hAlf x
    exact ⟨N, hNo, hxN, hfin⟩
  choose V hVo hxV hVfin using hV
  have hVcov : IsOpenCover V :=
    ⟨eq_univ_of_forall fun x => mem_iUnion.2 ⟨x, hxV x⟩, hVo⟩
  -- A locally finite closed refinement `F` of the cover `{V x}`.
  obtain ⟨R, F, hFcl, hFref, hFlf⟩ := hclosed X V hVcov
  have hFc : ⋃ r, F r = univ := hFcl.1
  have hFref' : ∀ r, ∃ x, F r ⊆ V x := hFref
  choose gF hgF using hFref'
  have hFlM : LocallyFinite F := locallyFiniteFamily_iff.1 hFlf
  -- Each `F r` meets only finitely many `A t`.
  have hFfin : ∀ r, {t | (A t ∩ F r).Nonempty}.Finite := by
    intro r
    refine (hVfin (gF r)).subset ?_
    rintro t ⟨y, hyA, hyF⟩
    exact ⟨y, hgF r hyF, hyA⟩
  -- The open sets `W t`: complements of the unions of those `F r` that miss `A t`.
  have hW : ∀ t : T, ∃ W : Set X, IsOpen W ∧ A t ⊆ W ∧
      ∀ r : R, (W ∩ F r).Nonempty → (A t ∩ F r).Nonempty := by
    intro t
    let gt : R → Set X := fun r => if F r ∩ A t = ∅ then F r else ∅
    have hgt_sub : ∀ r, gt r ⊆ F r := by
      intro r
      by_cases h : F r ∩ A t = ∅
      · have : gt r = F r := by simp [gt, h]
        rw [this]
      · have : gt r = ∅ := by simp [gt, h]
        rw [this]
        exact empty_subset _
    have hgt_cl : ∀ r, IsClosed (gt r) := by
      intro r
      by_cases h : F r ∩ A t = ∅
      · have : gt r = F r := by simp [gt, h]
        rw [this]
        exact hFcl.2 r
      · have : gt r = ∅ := by simp [gt, h]
        rw [this]
        exact isClosed_empty
    have hgt_lf : LocallyFinite gt := hFlM.subset hgt_sub
    have hcl : IsClosed (⋃ r, gt r) := hgt_lf.isClosed_iUnion hgt_cl
    refine ⟨(⋃ r, gt r)ᶜ, hcl.isOpen_compl, ?_, ?_⟩
    · intro x hx
      rw [mem_compl_iff]
      intro hmem
      obtain ⟨r, hr⟩ := mem_iUnion.1 hmem
      have hne : (F r ∩ A t).Nonempty := ⟨x, hgt_sub r hr, hx⟩
      have hgr : gt r = ∅ := by simp [gt, Set.ne_empty_iff_nonempty.2 hne]
      rw [hgr] at hr
      simp at hr
    · rintro r ⟨y, hyW, hyF⟩
      by_contra hno
      have hempty : F r ∩ A t = ∅ := by
        rw [inter_comm]
        exact Set.not_nonempty_iff_eq_empty.1 hno
      have hgr : gt r = F r := by simp [gt, hempty]
      have hyU : y ∈ ⋃ r', gt r' := mem_iUnion.2 ⟨r, by rw [hgr]; exact hyF⟩
      exact hyW hyU
  choose W hWo hAW hWF using hW
  refine ⟨T, fun t => W t ∩ U (u t), ?_, ?_, ?_⟩
  · refine ⟨eq_univ_of_forall fun x => ?_, fun t => (hWo t).inter (hU.2 (u t))⟩
    have hx : x ∈ ⋃ t, A t := by
      rw [hcA]
      exact mem_univ x
    obtain ⟨t, hxt⟩ := mem_iUnion.1 hx
    exact mem_iUnion.2 ⟨t, hAW t hxt, hu t hxt⟩
  · intro t
    exact ⟨u t, inter_subset_right⟩
  · intro x
    obtain ⟨N, hN, hfinR⟩ := hFlf x
    refine ⟨N, hN, ?_⟩
    have hfinal : (⋃ r ∈ {r : R | (N ∩ F r).Nonempty}, {t | (A t ∩ F r).Nonempty}).Finite :=
      hfinR.biUnion fun r _ => hFfin r
    refine hfinal.subset ?_
    rintro t ⟨y, hyN, hyV⟩
    have hyF : y ∈ ⋃ r, F r := by
      rw [hFc]
      exact mem_univ y
    obtain ⟨r, hyr⟩ := mem_iUnion.1 hyF
    have hr : r ∈ {r : R | (N ∩ F r).Nonempty} := ⟨y, hyN, hyr⟩
    exact mem_iUnion₂.2 ⟨r, hr, hWF t r ⟨y, hyV.1, hyr⟩⟩

end Engelking

end I4_4_12

section I4_4_4

open Set Topology
namespace Engelking

universe u

/-- Helper for Engelking 4.4.4, in the metric form: a metric space has a σ-locally finite base.
Each level `n` is a locally finite open refinement of the cover by balls of radius `1 / (n + 1)`. -/
private theorem exists_isBase_isSigmaLocallyFiniteSet_of_metricSpace {α : Type u} [MetricSpace α] :
    ∃ B : Set (Set α), IsBase B ∧ IsSigmaLocallyFiniteSet B := by
  have hrefine : ∀ n : ℕ, ∃ (β : Type u) (t : β → Set α), (∀ b, IsOpen (t b)) ∧
      (⋃ b, t b = univ) ∧ LocallyFinite t ∧
      ∀ b, ∃ x : α, t b ⊆ Metric.ball x (1 / ((n : ℝ) + 1)) := by
    intro n
    have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
    refine ParacompactSpace.locallyFinite_refinement α
      (fun x : α => Metric.ball x (1 / ((n : ℝ) + 1))) (fun x => Metric.isOpen_ball) ?_
    exact iUnion_eq_univ_iff.2 fun x => ⟨x, Metric.mem_ball_self hpos⟩
  choose β t hopen hcov hlf hsub using hrefine
  refine ⟨⋃ n, range (t n), ?_, ⟨fun n => range (t n), fun n => ?_, rfl⟩⟩
  · rw [isBase_iff_isTopologicalBasis]
    refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · intro U hU
      obtain ⟨n, hn⟩ := mem_iUnion.1 hU
      obtain ⟨b, rfl⟩ := hn
      exact hopen n b
    · intro a u ha hu
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hu a ha
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
      obtain ⟨b, hab⟩ := mem_iUnion.1 (show a ∈ ⋃ b, t n b by rw [hcov n]; exact mem_univ a)
      obtain ⟨x, hx⟩ := hsub n b
      refine ⟨t n b, mem_iUnion.2 ⟨n, b, rfl⟩, hab, fun y hy => hball ?_⟩
      have h1 : dist y x < 1 / ((n : ℝ) + 1) := hx hy
      have h2 : dist a x < 1 / ((n : ℝ) + 1) := hx hab
      have h3 := dist_triangle y x a
      have h4 : dist x a = dist a x := dist_comm x a
      rw [Metric.mem_ball]
      linarith
  · intro x
    obtain ⟨U, hU, hfin⟩ := hlf n x
    obtain ⟨V, hVU, hVo, hxV⟩ := mem_nhds_iff.1 hU
    refine ⟨V, ⟨hVo, hxV⟩, ?_⟩
    have hfinV : {b | (t n b ∩ V).Nonempty}.Finite :=
      hfin.subset fun b hb => Set.Nonempty.mono (inter_subset_inter_right _ hVU) hb
    refine (hfinV.image (fun b => (⟨t n b, mem_range_self b⟩ : ↥(range (t n))))).subset ?_
    intro i hi
    obtain ⟨A, hA⟩ := i
    obtain ⟨b, rfl⟩ := hA
    refine ⟨b, ?_, rfl⟩
    show (t n b ∩ V).Nonempty
    rw [inter_comm]
    exact hi

/-- Engelking 4.4.4. Every metrizable space has a base that is σ-locally finite. -/
theorem exists_isBase_isSigmaLocallyFiniteSet_of_isMetrizable {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) : ∃ B : Set (Set X), IsBase B ∧ IsSigmaLocallyFiniteSet B := by
  have hM : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
  -- Pass to a compatible metric; then the topology is the metric topology, so `subst` the instance.
  obtain ⟨m, hT⟩ : ∃ m : MetricSpace X,
      m.toUniformSpace.toTopologicalSpace = ‹TopologicalSpace X› :=
    ⟨TopologicalSpace.metrizableSpaceMetric X, rfl⟩
  subst hT
  exact exists_isBase_isSigmaLocallyFiniteSet_of_metricSpace

end Engelking

end I4_4_4

section I4_4_2

open Set Topology

namespace Engelking

universe u

/-! The proof of the Stone theorem (4.4.1) never uses that `ρ` separates points: only the
pseudometric properties (symmetry, triangle inequality, `ρ x x = 0`) are needed. So we repeat the
construction for a pseudometric `ρ`, with the same names and argument as in 4.4.1. -/

section StoneBasic

variable {X : Type u}

private theorem st_tri_I4_4_2 {ρ : X → X → ℝ} (hρ : IsPseudometric ρ) (a b c : X) :
    ρ a c ≤ ρ a b + ρ b c := by
  obtain ⟨_, _, _, h⟩ := hρ
  exact h a b c

private theorem st_symm_I4_4_2 {ρ : X → X → ℝ} (hρ : IsPseudometric ρ) (a b : X) :
    ρ a b = ρ b a := by
  obtain ⟨_, _, h, _⟩ := hρ
  exact h a b

private theorem st_self_I4_4_2 {ρ : X → X → ℝ} (hρ : IsPseudometric ρ) (a : X) :
    ρ a a = 0 := by
  obtain ⟨h, _, _, _⟩ := hρ
  exact h a

private theorem st_mem_ball_I4_4_2 {ρ : X → X → ℝ} {c x : X} {r : ℝ} :
    x ∈ openBall ρ c r ↔ ρ c x < r := Iff.rfl

/-- Openness in the metric topology, written with the pseudometric. -/
private theorem st_isOpen_iff_I4_4_2 [TopologicalSpace X] {ρ : X → X → ℝ}
    (hτ : metricTopology ρ = ‹TopologicalSpace X›) {V : Set X} :
    IsOpen V ↔ ∀ x ∈ V, ∃ r > 0, ∀ y, ρ x y < r → y ∈ V := by
  subst hτ
  exact Iff.rfl

private theorem st_isOpen_ball_I4_4_2 [TopologicalSpace X] {ρ : X → X → ℝ} (hρ : IsPseudometric ρ)
    (hτ : metricTopology ρ = ‹TopologicalSpace X›) (c : X) (r : ℝ) :
    IsOpen (openBall ρ c r) := by
  rw [st_isOpen_iff_I4_4_2 hτ]
  intro x hx
  rw [st_mem_ball_I4_4_2] at hx
  refine ⟨r - ρ c x, by linarith, fun y hy => ?_⟩
  rw [st_mem_ball_I4_4_2]
  have := st_tri_I4_4_2 hρ c x y
  linarith

end StoneBasic

section StoneSets

variable {X : Type u} {S : Type u}

private noncomputable def stVfam_I4_4_2 (ρ : X → X → ℝ) (r : S → S → Prop) (U : S → Set X) (A : Set X) (i : ℕ)
    (s : S) : Set X :=
  ⋃ c ∈ {c : X | c ∉ A ∧ c ∈ U s ∧ (∀ t, c ∈ U t → ¬ r t s) ∧
      openBall ρ c (3 * (1 / 2 : ℝ) ^ i) ⊆ U s},
    openBall ρ c ((1 / 2 : ℝ) ^ i)

private noncomputable def stF_I4_4_2 (ρ : X → X → ℝ) (r : S → S → Prop) (U : S → Set X) : ℕ → Set X
  | 0 => ∅
  | i + 1 => stF_I4_4_2 ρ r U i ∪ ⋃ s, stVfam_I4_4_2 ρ r U (stF_I4_4_2 ρ r U i) i s

private noncomputable def stVi_I4_4_2 (ρ : X → X → ℝ) (r : S → S → Prop) (U : S → Set X) (i : ℕ) (s : S) : Set X :=
  stVfam_I4_4_2 ρ r U (stF_I4_4_2 ρ r U i) i s

private noncomputable def stV_I4_4_2 (ρ : X → X → ℝ) (r : S → S → Prop) (U : S → Set X) (p : S × ℕ) : Set X :=
  stVi_I4_4_2 ρ r U p.2 p.1

private theorem stF_mono_I4_4_2 (ρ : X → X → ℝ) (r : S → S → Prop) (U : S → Set X) :
    Monotone (stF_I4_4_2 ρ r U) := by
  apply monotone_nat_of_le_succ
  intro i
  show stF_I4_4_2 ρ r U i ⊆ stF_I4_4_2 ρ r U i ∪ ⋃ s, stVfam_I4_4_2 ρ r U (stF_I4_4_2 ρ r U i) i s
  exact Set.subset_union_left

private theorem stVi_subset_F_I4_4_2 (ρ : X → X → ℝ) (r : S → S → Prop) (U : S → Set X)
    {j i : ℕ} (t : S) (hji : j < i) : stVi_I4_4_2 ρ r U j t ⊆ stF_I4_4_2 ρ r U i := by
  intro x hx
  have h1 : x ∈ stF_I4_4_2 ρ r U (j + 1) := by
    show x ∈ stF_I4_4_2 ρ r U j ∪ ⋃ s, stVfam_I4_4_2 ρ r U (stF_I4_4_2 ρ r U j) j s
    exact Set.mem_union_right _ (Set.mem_iUnion.2 ⟨t, hx⟩)
  exact stF_mono_I4_4_2 ρ r U (Nat.succ_le_of_lt hji) h1

private theorem exists_of_mem_stF_I4_4_2 (ρ : X → X → ℝ) (r : S → S → Prop) (U : S → Set X) (x : X) :
    ∀ i : ℕ, x ∈ stF_I4_4_2 ρ r U i → ∃ (j : ℕ) (t : S), x ∈ stVi_I4_4_2 ρ r U j t
  | 0, h => by simp [stF_I4_4_2] at h
  | i + 1, h => by
    have h' : x ∈ stF_I4_4_2 ρ r U i ∪ ⋃ s, stVfam_I4_4_2 ρ r U (stF_I4_4_2 ρ r U i) i s := h
    rcases h' with h1 | h1
    · exact exists_of_mem_stF_I4_4_2 ρ r U x i h1
    · obtain ⟨s, hs⟩ := Set.mem_iUnion.1 h1
      exact ⟨i, s, hs⟩

private theorem mem_stVi_iff_I4_4_2 (ρ : X → X → ℝ) (r : S → S → Prop) (U : S → Set X) (i : ℕ) (s : S)
    (x : X) :
    x ∈ stVi_I4_4_2 ρ r U i s ↔ ∃ c : X, (c ∉ stF_I4_4_2 ρ r U i ∧ c ∈ U s ∧ (∀ t, c ∈ U t → ¬ r t s) ∧
      openBall ρ c (3 * (1 / 2 : ℝ) ^ i) ⊆ U s) ∧ x ∈ openBall ρ c ((1 / 2 : ℝ) ^ i) := by
  unfold stVi_I4_4_2 stVfam_I4_4_2
  simp only [Set.mem_iUnion, Set.mem_ofPred_eq, exists_prop]

private theorem stVi_subset_U_I4_4_2 (ρ : X → X → ℝ) (r : S → S → Prop) (U : S → Set X) (i : ℕ)
    (s : S) : stVi_I4_4_2 ρ r U i s ⊆ U s := by
  intro x hx
  obtain ⟨c, ⟨_, _, _, hsub⟩, hxc⟩ := (mem_stVi_iff_I4_4_2 ρ r U i s x).1 hx
  rw [st_mem_ball_I4_4_2] at hxc
  have hq : (0 : ℝ) < (1 / 2) ^ i := by positivity
  exact hsub (st_mem_ball_I4_4_2.2 (by linarith))

private theorem stVi_isOpen_I4_4_2 [TopologicalSpace X] (ρ : X → X → ℝ) (r : S → S → Prop)
    (U : S → Set X) (hρ : IsPseudometric ρ) (hτ : metricTopology ρ = ‹TopologicalSpace X›) (i : ℕ)
    (s : S) : IsOpen (stVi_I4_4_2 ρ r U i s) := by
  unfold stVi_I4_4_2 stVfam_I4_4_2
  exact isOpen_biUnion fun c _ => st_isOpen_ball_I4_4_2 hρ hτ c _

/-- Points of `V_{s₁,i}` and `V_{s₂,i}` for `s₁ < s₂` are at distance `> 2⁻ⁱ` (book's (4)). -/
private theorem stVi_sep_I4_4_2 (ρ : X → X → ℝ) (r : S → S → Prop) (U : S → Set X) (hρ : IsPseudometric ρ)
    (i : ℕ) (s1 s2 : S) (h12 : r s1 s2) (x1 x2 : X)
    (h1 : x1 ∈ stVi_I4_4_2 ρ r U i s1) (h2 : x2 ∈ stVi_I4_4_2 ρ r U i s2) :
    (1 / 2 : ℝ) ^ i < ρ x1 x2 := by
  obtain ⟨c1, ⟨_, _, _, hsub1⟩, hx1⟩ := (mem_stVi_iff_I4_4_2 ρ r U i s1 x1).1 h1
  obtain ⟨c2, ⟨_, _, hfirst2, _⟩, hx2⟩ := (mem_stVi_iff_I4_4_2 ρ r U i s2 x2).1 h2
  have hc2 : c2 ∉ U s1 := fun h => hfirst2 s1 h h12
  rw [st_mem_ball_I4_4_2] at hx1 hx2
  have hq : (0 : ℝ) < (1 / 2) ^ i := by positivity
  have hd : 3 * (1 / 2 : ℝ) ^ i ≤ ρ c1 c2 := by
    by_contra hlt
    exact hc2 (hsub1 (st_mem_ball_I4_4_2.2 (not_le.1 hlt)))
  have t1 := st_tri_I4_4_2 hρ c1 x1 c2
  have t2 := st_tri_I4_4_2 hρ x1 x2 c2
  have sy := st_symm_I4_4_2 hρ c2 x2
  linarith

/-- Two points of distance `< δ ≤ 2⁻⁽ⁱ⁺¹⁾` from a common point lie in members of one index only. -/
private theorem stVi_eq_of_close_I4_4_2 (ρ : X → X → ℝ) (r : S → S → Prop) (U : S → Set X)
    (hρ : IsPseudometric ρ) [IsWellOrder S r] {i : ℕ} {x y1 y2 : X} {s1 s2 : S} {δ : ℝ}
    (hδ : δ ≤ (1 / 2 : ℝ) ^ (i + 1)) (h1 : ρ x y1 < δ) (h2 : ρ x y2 < δ)
    (hy1 : y1 ∈ stVi_I4_4_2 ρ r U i s1) (hy2 : y2 ∈ stVi_I4_4_2 ρ r U i s2) : s1 = s2 := by
  have hpow : (1 / 2 : ℝ) ^ i = 2 * (1 / 2 : ℝ) ^ (i + 1) := by
    rw [pow_succ]
    ring
  rcases trichotomous_of r s1 s2 with h | h | h
  · have hlt := stVi_sep_I4_4_2 ρ r U hρ i s1 s2 h y1 y2 hy1 hy2
    have t := st_tri_I4_4_2 hρ y1 x y2
    have sy := st_symm_I4_4_2 hρ y1 x
    linarith
  · exact h
  · have hlt := stVi_sep_I4_4_2 ρ r U hρ i s2 s1 h y2 y1 hy2 hy1
    have t := st_tri_I4_4_2 hρ y2 x y1
    have sy := st_symm_I4_4_2 hρ y2 x
    linarith

/-- Each level `V_{·,n}` is a discrete family. -/
private theorem stV_discrete_level_I4_4_2 [TopologicalSpace X] (ρ : X → X → ℝ) (r : S → S → Prop)
    (U : S → Set X) (hρ : IsPseudometric ρ) (hτ : metricTopology ρ = ‹TopologicalSpace X›)
    [IsWellOrder S r] (n : ℕ) :
    DiscreteFamily (fun p : {p : S × ℕ // p.2 = n} => stV_I4_4_2 ρ r U p.1) := by
  intro x
  refine ⟨openBall ρ x ((1 / 2 : ℝ) ^ (n + 1)), ⟨st_isOpen_ball_I4_4_2 hρ hτ x _, ?_⟩, ?_⟩
  · rw [st_mem_ball_I4_4_2, st_self_I4_4_2 hρ]
    positivity
  · intro p hp q hq
    obtain ⟨y1, hy1W, hy1A⟩ := hp
    obtain ⟨y2, hy2W, hy2A⟩ := hq
    obtain ⟨⟨s1, i1⟩, h1⟩ := p
    obtain ⟨⟨s2, i2⟩, h2⟩ := q
    have hi1 : i1 = n := h1
    have hi2 : i2 = n := h2
    have e1 : y1 ∈ stVi_I4_4_2 ρ r U i1 s1 := hy1A
    have e2 : y2 ∈ stVi_I4_4_2 ρ r U i2 s2 := hy2A
    rw [hi1] at e1
    rw [hi2] at e2
    have hs : s1 = s2 :=
      stVi_eq_of_close_I4_4_2 ρ r U hρ le_rfl (st_mem_ball_I4_4_2.1 hy1W) (st_mem_ball_I4_4_2.1 hy2W) e1 e2
    exact Subtype.ext (Prod.ext hs (hi1.trans hi2.symm))

/-- The family is locally finite (book's argument with the balls `B(x, 2⁻ᴺ)`). -/
private theorem stV_locallyFinite_I4_4_2 [TopologicalSpace X] (ρ : X → X → ℝ) (r : S → S → Prop)
    (U : S → Set X) (hρ : IsPseudometric ρ) (hτ : metricTopology ρ = ‹TopologicalSpace X›)
    [IsWellOrder S r] (hcov : ∀ x : X, ∃ (j : ℕ) (t : S), x ∈ stVi_I4_4_2 ρ r U j t) :
    LocallyFiniteFamily (stV_I4_4_2 ρ r U) := by
  intro x
  obtain ⟨j, t, hx⟩ := hcov x
  obtain ⟨r0, hr0, hball⟩ := (st_isOpen_iff_I4_4_2 hτ).1 (stVi_isOpen_I4_4_2 ρ r U hρ hτ j t) x hx
  obtain ⟨N0, hN0⟩ := exists_pow_lt_of_lt_one (half_pos hr0) (by norm_num : (1 / 2 : ℝ) < 1)
  obtain ⟨N, hjN, hN0N⟩ : ∃ N : ℕ, j < N ∧ N0 ≤ N := ⟨N0 + j + 1, by omega, by omega⟩
  have hanti : ∀ a b : ℕ, a ≤ b → (1 / 2 : ℝ) ^ b ≤ (1 / 2 : ℝ) ^ a :=
    fun a b h => pow_le_pow_of_le_one (by norm_num) (by norm_num) h
  have hsmall : ∀ i : ℕ, N ≤ i → (1 / 2 : ℝ) ^ i < r0 / 2 := fun i hi =>
    lt_of_le_of_lt (hanti N0 i (le_trans hN0N hi)) hN0
  have hsmallN : (1 / 2 : ℝ) ^ N < r0 / 2 := lt_of_le_of_lt (hanti N0 N hN0N) hN0
  -- Points of `V_{s,i}` with `i ≥ N` are far from `x` (book's (2) at the level of `x`).
  have hA : ∀ (i : ℕ) (s : S) (y : X), N ≤ i → ρ x y < (1 / 2 : ℝ) ^ N →
      y ∈ stVi_I4_4_2 ρ r U i s → False := by
    intro i s y hi hxy hy
    obtain ⟨c, ⟨hcF, _, _, _⟩, hyc⟩ := (mem_stVi_iff_I4_4_2 ρ r U i s y).1 hy
    rw [st_mem_ball_I4_4_2] at hyc
    have hji : j < i := lt_of_lt_of_le hjN hi
    have hcx : r0 ≤ ρ x c := by
      by_contra hlt
      exact hcF (stVi_subset_F_I4_4_2 ρ r U t hji (hball c (not_le.1 hlt)))
    have t1 := st_tri_I4_4_2 hρ x y c
    have sy := st_symm_I4_4_2 hρ y c
    have h1 := hsmall i hi
    linarith
  refine ⟨openBall ρ x ((1 / 2 : ℝ) ^ N), ⟨st_isOpen_ball_I4_4_2 hρ hτ x _, ?_⟩, ?_⟩
  · rw [st_mem_ball_I4_4_2, st_self_I4_4_2 hρ]
    positivity
  · have hsub : ∀ i : ℕ, i < N → Set.Subsingleton {p : S × ℕ | p.2 = i ∧
        (openBall ρ x ((1 / 2 : ℝ) ^ N) ∩ stV_I4_4_2 ρ r U p).Nonempty} := by
      intro i hi p hp q hq
      obtain ⟨hp2, y1, hy1W, hy1V⟩ := hp
      obtain ⟨hq2, y2, hy2W, hy2V⟩ := hq
      have e1 : y1 ∈ stVi_I4_4_2 ρ r U i p.1 := by
        rw [← hp2]
        exact hy1V
      have e2 : y2 ∈ stVi_I4_4_2 ρ r U i q.1 := by
        rw [← hq2]
        exact hy2V
      have hδ : (1 / 2 : ℝ) ^ N ≤ (1 / 2 : ℝ) ^ (i + 1) := hanti (i + 1) N hi
      have hs := stVi_eq_of_close_I4_4_2 ρ r U hρ hδ (st_mem_ball_I4_4_2.1 hy1W) (st_mem_ball_I4_4_2.1 hy2W) e1 e2
      exact Prod.ext hs (hp2.trans hq2.symm)
    have hPsub : {p : S × ℕ | (openBall ρ x ((1 / 2 : ℝ) ^ N) ∩ stV_I4_4_2 ρ r U p).Nonempty} ⊆
        ⋃ i ∈ Set.Iio N, {p : S × ℕ | p.2 = i ∧
          (openBall ρ x ((1 / 2 : ℝ) ^ N) ∩ stV_I4_4_2 ρ r U p).Nonempty} := by
      intro p hp
      have hpN : p.2 < N := by
        by_contra hc
        obtain ⟨y, hyW, hyV⟩ := hp
        exact hA p.2 p.1 y (not_lt.1 hc) (st_mem_ball_I4_4_2.1 hyW) hyV
      exact Set.mem_iUnion₂.2 ⟨p.2, hpN, ⟨rfl, hp⟩⟩
    exact Set.Finite.subset
      (Set.Finite.biUnion (Set.finite_Iio N) fun i hi => (hsub i hi).finite) hPsub

/-- The sets `V_{s,i}` cover `X` (book's cover argument). -/
private theorem stV_cover_I4_4_2 [TopologicalSpace X] (ρ : X → X → ℝ) (r : S → S → Prop)
    (U : S → Set X) (hρ : IsPseudometric ρ) (hτ : metricTopology ρ = ‹TopologicalSpace X›)
    [IsWellOrder S r] (hcov : ⋃ s, U s = univ) (hopen : ∀ s, IsOpen (U s)) (x : X) :
    ∃ (j : ℕ) (t : S), x ∈ stVi_I4_4_2 ρ r U j t := by
  have hmem : x ∈ ⋃ s, U s := by
    rw [hcov]
    exact Set.mem_univ x
  obtain ⟨s0, hs0⟩ := Set.mem_iUnion.1 hmem
  obtain ⟨s, hs, hmin⟩ :=
    WellFounded.has_min (IsWellOrder.wf (α := S) (r := r)) {s | x ∈ U s} ⟨s0, hs0⟩
  have hxs : x ∈ U s := hs
  obtain ⟨r0, hr0, hball⟩ := (st_isOpen_iff_I4_4_2 hτ).1 (hopen s) x hxs
  obtain ⟨i, hi⟩ :=
    exists_pow_lt_of_lt_one (div_pos hr0 (by norm_num : (0 : ℝ) < 3)) (by norm_num : (1 / 2 : ℝ) < 1)
  by_cases hF : x ∈ stF_I4_4_2 ρ r U i
  · obtain ⟨j, t, hj⟩ := exists_of_mem_stF_I4_4_2 ρ r U x i hF
    exact ⟨j, t, hj⟩
  · refine ⟨i, s, ?_⟩
    rw [mem_stVi_iff_I4_4_2]
    refine ⟨x, ⟨hF, hxs, fun t ht => hmin t ht, ?_⟩, ?_⟩
    · intro y hy
      rw [st_mem_ball_I4_4_2] at hy
      apply hball y
      linarith
    · rw [st_mem_ball_I4_4_2, st_self_I4_4_2 hρ]
      positivity

end StoneSets

/-- Engelking 4.4.2. Remark on the Stone theorem: if the topology of `X` is induced by a pseudometric `ρ`,
then every open cover `A` of `X` has an open refinement `B` which is both locally finite and σ-discrete. -/
theorem exists_openRefinement_locallyFinite_isSigmaDiscrete {X : Type u} [TopologicalSpace X]
    (ρ : X → X → ℝ) (hρ : IsPseudometric ρ) (hX : metricTopology ρ = ‹TopologicalSpace X›)
    {S : Type u} (A : S → Set X) (hA : IsOpenCover A) :
    ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsRefinement B A ∧
      LocallyFiniteFamily B ∧ IsSigmaDiscreteFamily B := by
  obtain ⟨hcov, hopen⟩ := hA
  have hcov' : ∀ x : X, ∃ (j : ℕ) (t : S), x ∈ stVi_I4_4_2 ρ WellOrderingRel A j t :=
    stV_cover_I4_4_2 ρ WellOrderingRel A hρ hX hcov hopen
  refine ⟨S × ℕ, stV_I4_4_2 ρ WellOrderingRel A, ?_, ?_, ?_, ?_⟩
  · unfold IsOpenCover IsCover
    refine ⟨Set.eq_univ_of_forall fun x => ?_,
      fun p => stVi_isOpen_I4_4_2 ρ WellOrderingRel A hρ hX p.2 p.1⟩
    obtain ⟨j, t, hx⟩ := hcov' x
    exact Set.mem_iUnion.2 ⟨(t, j), hx⟩
  · unfold IsRefinement
    intro p
    exact ⟨p.1, stVi_subset_U_I4_4_2 ρ WellOrderingRel A p.2 p.1⟩
  · exact stV_locallyFinite_I4_4_2 ρ WellOrderingRel A hρ hX hcov'
  · unfold IsSigmaDiscreteFamily
    exact ⟨fun n => {p : S × ℕ | p.2 = n},
      fun n => stV_discrete_level_I4_4_2 ρ WellOrderingRel A hρ hX n,
      fun p => ⟨p.2, show p.2 = p.2 from rfl⟩⟩

end Engelking

end I4_4_2

section I4_4_3

open Set Topology
namespace Engelking

universe u

/-- Power-of-two identity used for the layers: `2 · 2^{-(n+1)} = 2^{-n}` in `ℝ≥0∞`. -/
private theorem two_mul_inv_two_pow_succ (n : ℕ) :
    2 * (2⁻¹ : ENNReal) ^ (n + 1) = 2⁻¹ ^ n := by
  simp [pow_succ', ← mul_assoc, ENNReal.mul_inv_cancel two_ne_zero ENNReal.ofNat_ne_top]

/-- Stone-type layering of an open cover of a pseudo-emetric space. For every open cover `s` indexed
by `ι` there are open sets `D n i ⊆ s i` (`n : ℕ`, `i : ι`) covering the space, such that for each
fixed layer `n` the family `(D n i)_i` is discrete. The construction follows the usual proof of the
paracompactness of metric spaces: each point is assigned the least index of a cover member containing
it, and layer `n` collects balls of radius `2^{-n}` around points whose "minimal" member is `i` and
which are not yet covered by an earlier layer. -/
private theorem stone_layers {α ι : Type*} [PseudoEMetricSpace α] (s : ι → Set α)
    (ho : ∀ i, IsOpen (s i)) (hcov : ∀ x, ∃ i, x ∈ s i) :
    ∃ D : ℕ → ι → Set α, (∀ n i, IsOpen (D n i)) ∧ (∀ n i, D n i ⊆ s i) ∧
      (∀ x, ∃ n i, x ∈ D n i) ∧ ∀ n, DiscreteFamily (D n) := by
  have pow_pos : ∀ k : ℕ, (0 : ENNReal) < 2⁻¹ ^ k := fun k =>
    ENNReal.pow_pos (ENNReal.inv_pos.2 ENNReal.ofNat_ne_top) _
  have hpow_le : ∀ {m n : ℕ}, m ≤ n → (2⁻¹ : ENNReal) ^ n ≤ 2⁻¹ ^ m := @fun m n h =>
    pow_le_pow_right_of_le_one' (ENNReal.inv_le_one.2 ENNReal.one_lt_two.le) h
  have h2pow := two_mul_inv_two_pow_succ
  obtain ⟨_, _⟩ := exists_wellFoundedLT ι
  -- `ind x` is the least index of a cover member containing `x`.
  let ind (x : α) : ι := wellFounded_lt.min { i : ι | x ∈ s i } (hcov x)
  have mem_ind (x) : x ∈ s (ind x) := wellFounded_lt.min_mem {i : ι | x ∈ s i} (hcov x)
  have notMem_of_lt_ind {x i} (hlt : i < ind x) (hxi : x ∈ s i) : False :=
    wellFounded_lt.not_lt_min {i | x ∈ s i} hxi hlt
  set D : ℕ → ι → Set α :=
    Nat.strongRec fun n D' i ↦
      ⋃ (x : α) (hxs : ind x = i) (hb : Metric.eball x (3 * 2⁻¹ ^ n) ⊆ s i) (hlt :
        ∀ (m : ℕ) (H : m < n), ∀ (j : ι), x ∉ D' m H j), Metric.eball x (2⁻¹ ^ n) with hD
  have Dn (n i) : D n i = ⋃ (x : α) (hxs : ind x = i) (hb : Metric.eball x (3 * 2⁻¹ ^ n) ⊆ s i)
      (hlt : ∀ m < n, ∀ (j : ι), x ∉ D m j), Metric.eball x (2⁻¹ ^ n) := by
    simp only [hD]
    rw [Nat.strongRec_eq]
  have memD {n i y} :
      y ∈ D n i ↔ ∃ x : α, ind x = i ∧ Metric.eball x (3 * 2⁻¹ ^ n) ⊆ s i ∧
        (∀ m < n, ∀ (j : ι), x ∉ D m j) ∧ edist y x < 2⁻¹ ^ n := by
    rw [Dn n i]
    simp only [mem_iUnion, Metric.mem_eball, exists_prop]
  have Dcov (x) : ∃ n i, x ∈ D n i := by
    obtain ⟨n, hn⟩ : ∃ n : ℕ, Metric.eball x (3 * 2⁻¹ ^ n) ⊆ s (ind x) := by
      rcases EMetric.isOpen_iff.1 (ho <| ind x) x (mem_ind x) with ⟨ε, ε0, hε⟩
      have : 0 < ε / 3 := ENNReal.div_pos_iff.2 ⟨ε0.lt.ne', ENNReal.coe_ne_top⟩
      rcases ENNReal.exists_inv_two_pow_lt this.ne' with ⟨n, hn⟩
      refine ⟨n, Subset.trans (Metric.eball_subset_eball ?_) hε⟩
      simpa only [div_eq_mul_inv, mul_comm] using (ENNReal.mul_lt_of_lt_div hn).le
    by_contra! h
    apply h n (ind x)
    exact memD.2 ⟨x, rfl, hn, fun _ _ _ => h _ _, Metric.mem_eball_self (pow_pos _)⟩
  have Dopen (n i) : IsOpen (D n i) := by
    rw [Dn]
    iterate 4 refine isOpen_iUnion fun _ => ?_
    exact Metric.isOpen_eball
  have HDS (n i) : D n i ⊆ s i := fun x => by
    rw [memD]
    rintro ⟨y, rfl, hsub, -, hyx⟩
    refine hsub (hyx.trans_le <| le_mul_of_one_le_left' ?_)
    norm_num1
  -- Separation: two points of the same layer that are both close to a common point, and that
  -- lie in members with different indices, cannot exist.
  have sepLt : ∀ (m : ℕ) (j1 j2 : ι) (y z x : α), j1 < j2 → y ∈ D m j1 → z ∈ D m j2 →
      edist x y < 2⁻¹ ^ (m + 1) → edist x z < 2⁻¹ ^ (m + 1) → False := by
    intro m j1 j2 y z x h hy hz hxy hxz
    rcases memD.1 hy with ⟨y', rfl, hsuby, -, hdisty⟩
    rcases memD.1 hz with ⟨z', rfl, -, -, hdistz⟩
    suffices edist z' y' < 3 * 2⁻¹ ^ m from notMem_of_lt_ind h (hsuby (Metric.mem_eball.2 this))
    calc edist z' y' ≤ edist z' z + edist z x + edist x y' := edist_triangle4 _ _ _ _
      _ ≤ edist z' z + edist z x + (edist x y + edist y y') := by
        gcongr
        exact edist_triangle _ _ _
      _ < 2⁻¹ ^ m + 2⁻¹ ^ (m + 1) + (2⁻¹ ^ (m + 1) + 2⁻¹ ^ m) := by
        refine ENNReal.add_lt_add (ENNReal.add_lt_add ?_ ?_) (ENNReal.add_lt_add hxy hdisty)
        · rw [edist_comm]; exact hdistz
        · rw [edist_comm]; exact hxz
      _ = 2 * 2⁻¹ ^ (m + 1) + 2 * 2⁻¹ ^ m := by ring
      _ = 2⁻¹ ^ m + 2 * 2⁻¹ ^ m := by rw [h2pow m]
      _ = 3 * 2⁻¹ ^ m := by ring
  have sep : ∀ (m : ℕ) (j1 j2 : ι) (y z x : α), y ∈ D m j1 → z ∈ D m j2 →
      edist x y < 2⁻¹ ^ (m + 1) → edist x z < 2⁻¹ ^ (m + 1) → j1 = j2 := by
    intro m j1 j2 y z x hy hz hxy hxz
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact sepLt m j1 j2 y z x h hy hz hxy hxz
    · exact sepLt m j2 j1 z y x h hz hy hxz hxy
  refine ⟨D, fun n i => Dopen n i, fun n i => HDS n i, fun x => Dcov x, fun n x => ?_⟩
  -- Discreteness of layer `n`: a small ball around `x` meets at most one member of the layer.
  refine ⟨Metric.eball x (2⁻¹ ^ (n + 2)), ⟨Metric.isOpen_eball, Metric.mem_eball_self (pow_pos _)⟩, ?_⟩
  rintro j1 ⟨y, hyU, hyD⟩ j2 ⟨z, hzU, hzD⟩
  refine sep n j1 j2 y z x hyD hzD ?_ ?_
  · rw [edist_comm]
    exact lt_of_lt_of_le (Metric.mem_eball.1 hyU) (hpow_le (show n + 1 ≤ n + 2 by omega))
  · rw [edist_comm]
    exact lt_of_lt_of_le (Metric.mem_eball.1 hzU) (hpow_le (show n + 1 ≤ n + 2 by omega))

/-- A subfamily indexed by `S` that is discrete gives a discrete family of sets (the range). -/
private theorem discreteSet_range {X : Type u} [TopologicalSpace X] {S : Type*} {A : S → Set X}
    (h : DiscreteFamily A) : DiscreteSet (Set.range A) := by
  unfold DiscreteSet DiscreteFamily
  intro x
  obtain ⟨U, hU, hs⟩ := h x
  refine ⟨U, hU, ?_⟩
  rintro ⟨S1, i1, rfl⟩ h1 ⟨S2, i2, rfl⟩ h2
  have := hs h1 h2
  subst this
  rfl

/-- Engelking 4.4.3. Every metrizable space `X` has a base `𝓑` that is σ-discrete as a family of sets. -/
theorem exists_isBase_isSigmaDiscreteSet_of_isMetrizable (X : Type u) [TopologicalSpace X]
    (hX : IsMetrizable X) : ∃ B : Set (Set X), IsBase B ∧ IsSigmaDiscreteSet B := by
  obtain ⟨ρ, hρ, hτ⟩ := hX
  have key : hρ.toMetricSpace.toUniformSpace.toTopologicalSpace = ‹TopologicalSpace X› :=
    (IsMetric.toMetricSpace_topology hρ).trans hτ
  obtain ⟨m, hm⟩ : ∃ m : MetricSpace X,
      m.toUniformSpace.toTopologicalSpace = ‹TopologicalSpace X› := ⟨hρ.toMetricSpace, key⟩
  clear key hτ
  subst hm
  -- For each scale `k`, a layered refinement of the cover by balls of radius `2^{-(k+1)}`.
  have hs : ∀ k : ℕ, ∃ D : ℕ → X → Set X, (∀ n i, IsOpen (D n i)) ∧
      (∀ n i, D n i ⊆ Metric.eball i (2⁻¹ ^ (k + 1))) ∧ (∀ x, ∃ n i, x ∈ D n i) ∧
      ∀ n, DiscreteFamily (D n) := fun k =>
    stone_layers (fun y => Metric.eball y (2⁻¹ ^ (k + 1))) (fun _ => Metric.isOpen_eball)
      (fun x => ⟨x, Metric.mem_eball_self (ENNReal.pow_pos (ENNReal.inv_pos.2 ENNReal.ofNat_ne_top) _)⟩)
  choose D hDopen hDsub hDcov hDdisc using hs
  refine ⟨⋃ j : ℕ, Set.range (D (Nat.unpair j).1 (Nat.unpair j).2), ?_, ?_⟩
  · rw [isBase_iff_forall_isNbhd]
    refine ⟨?_, ?_⟩
    · intro U hU
      obtain ⟨j, i, rfl⟩ := Set.mem_iUnion.1 hU
      exact hDopen _ _ _
    · intro x V hV
      obtain ⟨hVo, hxV⟩ := hV
      obtain ⟨ε, hε, hball⟩ := EMetric.isOpen_iff.1 hVo x hxV
      obtain ⟨k, hk⟩ := ENNReal.exists_inv_two_pow_lt hε.ne'
      obtain ⟨n, i, hxU⟩ := hDcov k x
      refine ⟨D k n i, Set.mem_iUnion.2 ⟨Nat.pair k n, ?_⟩, hxU, fun z hz => hball (Metric.mem_eball.2 ?_)⟩
      · rw [Nat.unpair_pair]
        exact ⟨i, rfl⟩
      · have h1 : edist z i < 2⁻¹ ^ (k + 1) := Metric.mem_eball.1 (hDsub k n i hz)
        have h2 : edist x i < 2⁻¹ ^ (k + 1) := Metric.mem_eball.1 (hDsub k n i hxU)
        calc edist z x ≤ edist z i + edist i x := edist_triangle _ _ _
          _ = edist z i + edist x i := by rw [edist_comm i x]
          _ < 2⁻¹ ^ (k + 1) + 2⁻¹ ^ (k + 1) := ENNReal.add_lt_add h1 h2
          _ = 2⁻¹ ^ k := by rw [← two_mul, two_mul_inv_two_pow_succ]
          _ < ε := hk
  · refine ⟨fun j => Set.range (D (Nat.unpair j).1 (Nat.unpair j).2), fun j => ?_, rfl⟩
    exact discreteSet_range (hDdisc _ _)

end Engelking

end I4_4_3
