/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Algebra.Module.BigOperators
public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Topology.EMetricSpace.Paracompact
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.PartitionOfUnity

/-!
# Dugundji extension theorem (normed-space values)

Let `A` be a closed subset of a metrizable space `M` and let `g : A → E` be a continuous map into
a real normed space. Then `g` extends to a continuous map `M → E`.

The proof is the standard one. Fix a compatible metric on `M` and put `U = Aᶜ`. For a point `i`
of `U` let `r i` be its (positive) distance to `A`. The balls of radius `r i / 4` about the points
of `U` cover `U`, and `U`, being a metric space, is paracompact and normal, so it carries a
partition of unity `ρ` subordinate to this cover. For each `i` choose a point `a i ∈ A` with
`dist i (a i) < 2 r i`, and define the extension off `A` by `y ↦ ∑ ρ i y • g (a i)`. This is
continuous on the open set `U`. At a point `x ∈ A`, any index `i` with `ρ i y ≠ 0` satisfies
`dist (a i) x < 4 dist y x`, so near `x` the extension is a convex combination of values of `g`
at points of `A` close to `x`, hence close to `g x`.

## Main results

* `exists_continuous_extension_of_isClosed_of_metricSpace`: the theorem for a metric space.
* `exists_continuous_extension_of_isClosed`: the theorem for a metrizable space.

## References

* J. Dugundji, *An extension of Tietze's theorem*, Pacific J. Math. 1 (1951), 353–367. (The
  standard proof is formalized here; the paper itself was not consulted for this file.)

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Metric Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3116

private theorem exists_extension_of_nonempty {M E : Type*} [MetricSpace M]
    [NormedAddCommGroup E] [NormedSpace ℝ E] {A : Set M} (hA : IsClosed A) (hne : A.Nonempty)
    (g : A → E) (hg : Continuous g) : ∃ G : M → E, Continuous G ∧ ∀ a : A, G a = g a := by
  classical
  have hUo : IsOpen (Aᶜ : Set M) := hA.isOpen_compl
  have hr : ∀ i : ↥(Aᶜ : Set M), 0 < infDist (i : M) A := fun i =>
    (hA.notMem_iff_infDist_pos hne).1 i.property
  let V : ↥(Aᶜ : Set M) → Set ↥(Aᶜ : Set M) :=
    fun i => {y | dist (y : M) i < infDist (i : M) A / 4}
  have hVo : ∀ i, IsOpen (V i) := fun i =>
    isOpen_lt (continuous_subtypeVal.dist continuous_const) continuous_const
  have hcov : (univ : Set ↥(Aᶜ : Set M)) ⊆ ⋃ i, V i := fun y _ =>
    mem_iUnion.2 ⟨y, by simp [V, hr y]⟩
  obtain ⟨ρ, hρ⟩ := PartitionOfUnity.exists_isSubordinate isClosed_univ V hVo hcov
  have ha : ∀ i : ↥(Aᶜ : Set M), ∃ a ∈ A, dist (i : M) a < 2 * infDist (i : M) A := fun i =>
    (infDist_lt_iff hne).1 (by linarith [hr i])
  choose a haA hadist using ha
  let F : ↥(Aᶜ : Set M) → E := fun y => ∑ᶠ i, ρ i y • g ⟨a i, haA i⟩
  have hF : Continuous F := ρ.continuous_finsum_smul fun _ _ _ => continuousAt_const
  let G : M → E := fun x => if h : x ∈ A then g ⟨x, h⟩ else F ⟨x, h⟩
  refine ⟨G, ?_, fun x => by simp [G, x.property]⟩
  rw [continuous_iff_continuousAt]
  intro x
  by_cases hx : x ∈ A
  · rw [Metric.continuousAt_iff]
    intro ε hε
    obtain ⟨δ, hδ, hδg⟩ := Metric.continuous_iff.1 hg ⟨x, hx⟩ (ε / 2) (half_pos hε)
    refine ⟨δ / 4, by positivity, ?_⟩
    intro y hy
    have hGx : G x = g ⟨x, hx⟩ := dite_eq_left hx
    rw [hGx]
    by_cases hyA : y ∈ A
    · have hGy : G y = g ⟨y, hyA⟩ := dite_eq_left hyA
      rw [hGy]
      refine (hδg ⟨y, hyA⟩ ?_).trans (half_lt_self hε)
      rw [Subtype.dist_eq]
      linarith [dist_nonneg (x := y) (y := x)]
    · have hGy : G y = F ⟨y, hyA⟩ := dite_eq_right hyA
      rw [hGy]
      refine lt_of_le_of_lt ?_ (half_lt_self hε)
      set y' : ↥(Aᶜ : Set M) := ⟨y, hyA⟩ with hy'
      have hfin := ρ.locallyFinite.point_finite y'
      have hsubρ : (Function.support fun i => ρ i y') ⊆ (hfin.toFinset : Set _) := by
        intro i hi
        simpa using hi
      have hsub : ∀ v : ↥(Aᶜ : Set M) → E,
          (Function.support fun i => ρ i y' • v i) ⊆ (hfin.toFinset : Set _) := by
        intro v i hi
        exact hsubρ (left_ne_zero_of_smul hi)
      have hsum1 : ∑ i ∈ hfin.toFinset, ρ i y' = 1 := by
        rw [← finsum_eq_sum_of_support_subset _ hsubρ]
        exact ρ.sum_eq_one (mem_univ _)
      have hFy : F y' = ∑ i ∈ hfin.toFinset, ρ i y' • g ⟨a i, haA i⟩ :=
        finsum_eq_sum_of_support_subset _ (hsub _)
      have hgx : g ⟨x, hx⟩ = ∑ i ∈ hfin.toFinset, ρ i y' • g ⟨x, hx⟩ := by
        rw [← Finset.sum_smul, hsum1, one_smul]
      have hterm : ∀ i ∈ hfin.toFinset,
          ‖ρ i y' • (g ⟨a i, haA i⟩ - g ⟨x, hx⟩)‖ ≤ ρ i y' * (ε / 2) := by
        intro i _
        rw [norm_smul, Real.norm_of_nonneg (ρ.nonneg i y')]
        rcases eq_or_ne (ρ i y') 0 with h0 | h0
        · simp [h0]
        refine mul_le_mul_of_nonneg_left ?_ (ρ.nonneg i y')
        have hyV : y' ∈ V i := hρ i (subset_tsupport _ h0)
        have hyi : dist y (i : M) < infDist (i : M) A / 4 := hyV
        have hri : infDist (i : M) A ≤ dist (i : M) x := infDist_le_dist_of_mem hx
        have h1 := dist_triangle (i : M) y x
        have h2 := dist_triangle (a i) (i : M) x
        have h3 := hadist i
        rw [dist_comm (i : M) y] at h1
        rw [dist_comm (a i) (i : M)] at h2
        have hlt : dist (a i) x < δ := by linarith
        have := hδg ⟨a i, haA i⟩ (by rw [Subtype.dist_eq]; exact hlt)
        rw [dist_eq_norm] at this
        exact this.le
      calc dist (F y') (g ⟨x, hx⟩)
          = ‖∑ i ∈ hfin.toFinset, ρ i y' • (g ⟨a i, haA i⟩ - g ⟨x, hx⟩)‖ := by
            rw [dist_eq_norm, hFy]
            conv_lhs => rw [hgx]
            simp only [smul_sub, Finset.sum_sub_distrib]
        _ ≤ ∑ i ∈ hfin.toFinset, ‖ρ i y' • (g ⟨a i, haA i⟩ - g ⟨x, hx⟩)‖ := norm_sum_le _ _
        _ ≤ ∑ i ∈ hfin.toFinset, ρ i y' * (ε / 2) := Finset.sum_le_sum hterm
        _ = ε / 2 := by rw [← Finset.sum_mul, hsum1, one_mul]
  · have hon : ContinuousOn G (Aᶜ : Set M) := by
      rw [continuousOn_iff_continuous_domRestrict]
      convert hF using 1
      funext y
      exact dite_eq_right y.property
    exact hon.continuousAt (hUo.mem_nhds hx)

/-- **Dugundji extension theorem** for a metric space: a continuous map from a closed subset of
a metric space into a real normed space extends to a continuous map on the whole space. -/
theorem exists_continuous_extension_of_isClosed_of_metricSpace {M E : Type*} [MetricSpace M]
    [NormedAddCommGroup E] [NormedSpace ℝ E] {A : Set M} (hA : IsClosed A) (g : A → E)
    (hg : Continuous g) : ∃ G : M → E, Continuous G ∧ ∀ a : A, G a = g a := by
  rcases A.eq_empty_or_nonempty with h | h
  · exact ⟨0, continuous_const, fun a => absurd a.property (by simp [h])⟩
  · exact exists_extension_of_nonempty hA h g hg

/-- **Dugundji extension theorem**: a continuous map from a closed subset of a metrizable space
into a real normed space extends to a continuous map on the whole space. -/
theorem exists_continuous_extension_of_isClosed {M E : Type*} [TopologicalSpace M]
    [TopologicalSpace.MetrizableSpace M] [NormedAddCommGroup E] [NormedSpace ℝ E] {A : Set M}
    (hA : IsClosed A) (g : A → E) (hg : Continuous g) :
    ∃ G : M → E, Continuous G ∧ ∀ a : A, G a = g a := by
  let := TopologicalSpace.metrizableSpaceMetric M
  exact exists_continuous_extension_of_isClosed_of_metricSpace hA g hg

end TopologyByExample.OpenProblems.Solutions.TbeOp3116
