/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4517

/-!
# Nearest points and Wijsman continuity on the labelled levels

The ordered level metric and its Ball-continuous selector are due to the solution of
TBE-OP-4517. Each nonempty closed subset of that space contains a nearest point to
each center. Indeed, a set missing the tip meets only finitely many levels, and then
has only finitely many distances to the center. For a set containing the tip, the center
is either a member or has the tip as a nearest point. Consequently, avoiding a closed
ball is an open Wijsman condition. This transfers the existing selector to Gutev's
Wijsman question, TBE-OP-4283 (Problem 5.31 in V. Gutev, “Selections and hyperspaces”,
and Question 1 in V. Gutev and T. Nogura, “Selections for Vietoris-like hyperspace topologies”).
The level space and its selector are imported from Lucas Wiman’s contribution for TBE-OP-4517.

This file was written by Codex (OpenAI’s AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems.RecentProgress3Part2
open TopologyByExample.OpenProblems.Solutions.TbeOp4517

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4283

open Point

private abbrev X := Point true
private abbrev H := VietorisHyperspace X

private theorem finite_heights {F : H} (h : tip ∉ F.val) : (height '' F.val).Finite := by
  obtain ⟨r, hr, hmiss⟩ := open_iff_tip.mp F.property.1.isOpen_compl h
  obtain ⟨N, hN⟩ : ∃ N, weight N < r := exists_pow_lt_of_lt_one hr (by norm_num)
  apply ((finite_Iic N).image weight).subset
  rintro _ ⟨(_ | ⟨m, a⟩), hm, rfl⟩
  · exact (h hm).elim
  · refine ⟨m, ?_, rfl⟩
    change m ≤ N
    by_contra! hlt
    exact hmiss (node m a) ((weight_anti hlt).trans hN) hm

private theorem finite_distances {F : H} (h : tip ∉ F.val) (x : X) :
    (dist x '' F.val).Finite := by
  have hh := finite_heights h
  refine (((finite_singleton 0).union (hh.image (max (height x)))).union
    (hh.image (height x + ·))).subset ?_
  rintro _ ⟨y, hy, rfl⟩
  change distance x y ∈ _
  classical
  unfold distance
  split
  · exact Or.inl (Or.inl rfl)
  split
  · exact Or.inl (Or.inr ⟨_, ⟨y, hy, rfl⟩, rfl⟩)
  · exact Or.inr ⟨_, ⟨y, hy, rfl⟩, rfl⟩

private theorem exists_nearest (x : X) (F : H) :
    ∃ y ∈ F.val, ∀ z ∈ F.val, dist x y ≤ dist x z := by
  by_cases hx : x ∈ F.val
  · exact ⟨x, hx, fun z _ ↦ by simp⟩
  by_cases ht : tip ∈ F.val
  · refine ⟨tip, ht, fun z hz ↦ ?_⟩
    rw [dist_tip]
    exact height_le_dist (fun he ↦ hx (he ▸ hz))
  · obtain ⟨_, ⟨y, hy, rfl⟩, hmin⟩ := exists_min_image (dist x '' F.val) id
      (finite_distances ht x) (F.property.2.image _)
    exact ⟨y, hy, fun z hz ↦ hmin _ ⟨z, hz, rfl⟩⟩

private noncomputable def dSet (x : X) (F : H) : ℝ :=
  sInf {r : ℝ | ∃ y ∈ F.val, r = dist x y}

private theorem dSet_attained (x : X) (F : H) :
    ∃ y ∈ F.val, dSet x F = dist x y ∧ ∀ z ∈ F.val, dist x y ≤ dist x z := by
  obtain ⟨y, hy, hm⟩ := exists_nearest x F
  refine ⟨y, hy, IsLeast.csInf_eq ⟨⟨y, hy, rfl⟩, ?_⟩, hm⟩
  rintro _ ⟨z, hz, rfl⟩
  exact hm z hz

private theorem open_test (x : X) {U : Set ℝ} (h : IsOpen U) :
    @IsOpen H (wijsmanHyperTopology X) {F | dSet x F ∈ U} :=
  isOpen_generateFrom_of_mem ⟨x, U, h, rfl⟩

private theorem open_hit (U : Set X) (hU : IsOpen U) :
    @IsOpen H (wijsmanHyperTopology X) {F | (F.val ∩ U).Nonempty} := by
  let : TopologicalSpace H := wijsmanHyperTopology X
  apply isOpen_iff_mem_nhds.mpr
  rintro F ⟨x, hx, hxU⟩
  obtain ⟨r, hr, hsub⟩ := Metric.isOpen_iff.mp hU x hxU
  have hF : dSet x F < r := by
    obtain ⟨_, _, hd, hm⟩ := dSet_attained x F
    simpa only [hd, dist_self] using (hm x hx).trans_lt (by simpa using hr : dist x x < r)
  refine mem_of_superset ((open_test x (U := Iio r) isOpen_Iio).mem_nhds hF) ?_
  intro G hG
  obtain ⟨y, hy, hd, _⟩ := dSet_attained x G
  change dSet x G < r at hG
  exact ⟨y, hy, hsub (by simpa only [Metric.mem_ball, dist_comm y, ← hd] using hG)⟩

private theorem open_miss_ball (x : X) (r : ℝ) :
    @IsOpen H (wijsmanHyperTopology X) {F | ∀ y ∈ F.val, r < dist x y} := by
  convert open_test x (U := Ioi r) isOpen_Ioi using 1
  ext F
  obtain ⟨y, hy, hd, hm⟩ := dSet_attained x F
  change (∀ z ∈ F.val, r < dist x z) ↔ r < dSet x F
  rw [hd]
  exact ⟨fun h ↦ h y hy, fun h z hz ↦ h.trans_le (hm z hz)⟩

/-- In the ordered level metric each Ball subbasic open set is Wijsman-open. -/
theorem wijsman_le_ball_levels :
    wijsmanHyperTopology (Point true) ≤ ballHyperTopology (Point true) := by
  let : TopologicalSpace H := wijsmanHyperTopology X
  apply le_generateFrom
  rintro S (⟨U, hU, rfl⟩ | ⟨U, _, ⟨k, c, r, _, hballs⟩, rfl⟩)
  · exact open_hit U hU
  · have heq : {F : H | F.val ⊆ U} =
        ⋂ i, {F : H | ∀ y ∈ F.val, r i < dist (c i) y} := by
      ext F
      simp only [mem_ofPred_eq, mem_iInter]
      constructor
      · intro h i y hy
        by_contra! hn
        have hc : y ∈ Uᶜ := hballs.symm ▸ mem_iUnion.mpr ⟨i, by simpa [dist_comm] using hn⟩
        exact hc (h hy)
      · intro h y hy
        by_contra hn
        obtain ⟨i, hi⟩ := mem_iUnion.mp (hballs ▸ (show y ∈ Uᶜ from hn))
        exact (h i y hy).not_ge (by simpa [dist_comm] using hi)
    rw [heq]
    exact isOpen_iInter_of_finite fun i ↦ open_miss_ball (c i) (r i)

/-- The selector of TBE-OP-4517 is continuous for the Wijsman topology. -/
theorem continuous_wijsman_levels :
    @Continuous _ _ (wijsmanHyperTopology (Point true)) _ selectPoint :=
  continuous_iff_le_induced.mpr
    (wijsman_le_ball_levels.trans (continuous_iff_le_induced.mp continuous_ball))

/-- A nonseparable strongly zero-dimensional metric space with a Wijsman-continuous selection. -/
theorem proved : GutevNonseparableMetricWijsmanSelection :=
  ⟨Point true, inferInstance, stronglyZeroDimensional true, not_separableSpace true,
    selectPoint, continuous_wijsman_levels, selectPoint_mem⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4283
