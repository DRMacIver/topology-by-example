/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.InvLimitTools
public import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# The minimum-distance condition in Pol's Question 12.1

In Pol's §12, Question 12.1 on page 287 of *Open Problems in Topology*, the displayed condition
uses the minimum of the distances from the base point to the points of the finite set. This
requires the same selected pair to satisfy the inequality for every point of the set. In the
condition of TBE-OP-2460 the comparison distance is instead chosen existentially.

In fact, any metric satisfying the minimum-distance condition has a discrete topology. Around
a point in an infinite metric space, fix a finite set of (n+1) other points. Adding one more
point close enough to the base point makes its distance to the base point smaller than every
distance between distinct points of the enlarged set. In dimension zero the Cantor space is
therefore a counterexample to the printed equivalence.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.PolMetric

/-- The minimum-distance condition forces every point of a metric space to be isolated. -/
theorem discreteTopology_of_min_condition {Y : Type*} [MetricSpace Y] {n : ℕ}
    (h : ∀ (x : Y) (A : Finset Y), x ∉ A → A.card = n + 2 →
      ∃ a ∈ A, ∃ b ∈ A, a ≠ b ∧ ∀ c ∈ A, dist a b ≤ dist x c) :
    DiscreteTopology Y := by
  classical
  rcases finite_or_infinite Y with hfin | hinf
  · exact inferInstance
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro x
  obtain ⟨A, hAx, hAcard⟩ := (finite_singleton x).infinite_compl.exists_subset_card_eq (n + 1)
  have hxA : x ∉ A := fun hx ↦ hAx hx (mem_singleton x)
  let T : Finset Y := insert x A
  let I := ↥(T : Set Y) × ↥(T : Set Y)
  let δ (p : I) : ℝ :=
    if p.1.val = p.2.val then 1 else dist p.1.val p.2.val / 3
  let U : Set Y := ⋂ p, Metric.ball x (δ p)
  have ho : IsOpen U := isOpen_iInter_of_finite fun _ ↦ Metric.isOpen_ball
  have hUx : x ∈ U := mem_iInter.mpr fun p ↦ Metric.mem_ball_self (by
    dsimp only [δ]
    split
    · norm_num
    · exact div_pos (dist_pos.mpr (by assumption)) (by norm_num))
  have hgap (z : Y) (hz : z ∈ U) {a b : Y} (ha : a ∈ T) (hb : b ∈ T) (hab : a ≠ b) :
      dist z x < dist a b / 3 := by
    let p : I := (⟨a, ha⟩, ⟨b, hb⟩)
    simpa [δ, p, hab] using Metric.mem_ball.mp (mem_iInter.mp hz p)
  have hT (a : Y) (ha : a ∈ A) : a ∈ T := Finset.mem_insert_of_mem ha
  have hxT : x ∈ T := Finset.mem_insert_self x A
  have heq : U = {x} := by
    refine le_antisymm (fun z hz ↦ ?_) (singleton_subset_iff.mpr hUx)
    by_contra hzne
    have hzx : z ≠ x := fun he ↦ hzne (mem_singleton_iff.mpr he)
    have hzA : z ∉ A := by
      intro hzA
      have hg := hgap z hz (hT z hzA) hxT hzx
      linarith [dist_nonneg (x := z) (y := x)]
    have hxZ : x ∉ insert z A := by simp [hzx.symm, hxA]
    have hcard : (insert z A).card = n + 2 := by rw [Finset.card_insert_of_notMem hzA, hAcard]
    obtain ⟨a, ha, b, hb, hab, hbound⟩ := h x (insert z A) hxZ hcard
    have hd : dist a b ≤ dist z x := by
      rw [dist_comm z x]
      exact hbound z (Finset.mem_insert_self z A)
    rcases Finset.mem_insert.mp ha with hae | ha
    · subst a
      rcases Finset.mem_insert.mp hb with hbe | hb
      · exact hab hbe.symm
      have hsep := hgap z hz hxT (hT b hb) (fun he ↦ hxA (he ▸ hb))
      have htri := dist_triangle x z b
      rw [dist_comm x z] at htri
      linarith [dist_nonneg (x := z) (y := x)]
    · rcases Finset.mem_insert.mp hb with hbe | hb
      · subst b
        have hsep := hgap z hz (hT a ha) hxT (fun he ↦ hxA (he ▸ ha))
        linarith [dist_triangle a z x, dist_nonneg (x := z) (y := x)]
      · have hsep := hgap z hz (hT a ha) (hT b hb) hab
        linarith [dist_nonneg (x := z) (y := x)]
  simpa only [heq] using ho

/-- The Cantor space refutes the characterization in Pol's Question 12.1 at dimension zero. -/
theorem disproved : ¬Opit1GeneralContinuaAlgCp.DeGrootMetricCharacterizationOfDimension := by
  intro h
  have hdim : CoveringDimLe 0 (ℕ → Bool) :=
    TbeOp1242.coveringDimLe_of_coveringDimLe_shrink
      PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero
  obtain ⟨Y, _, ⟨e⟩, hY⟩ := (h (ℕ → Bool) 0 inferInstance).mp hdim
  have : DiscreteTopology (ℕ → Bool) := e.discreteTopology_iff.mpr
    (discreteTopology_of_min_condition hY)
  exact PolishSpaces.piNat_not_hasIsolatedPoint
    (X := Bool) ⟨⟨fun _ ↦ false, isOpen_discrete _⟩⟩

end TopologyByExample.OpenProblems.Solutions.PolMetric
