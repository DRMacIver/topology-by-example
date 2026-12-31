/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Group.Constructions
public import Mathlib.Analysis.Normed.Group.Real
public import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Algebra.Order.Round
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Finite families of coordinate cubes

To cover a compact set in a finite real power, round points of a small
neighbourhood to the nearest grid points. Only finitely many grid points
occur. The corresponding closed cubes have pairwise disjoint interiors
and their union contains a neighbourhood of the compact set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric

namespace TopologyByExample.FixedPointIndex

private theorem finite_centres {E : Type*} [MetricSpace E] {S K : Set E}
    (hK : IsCompact K) (hs : S ⊆ K) {r : ℝ} (hr : 0 < r)
    (h : S.PairwiseDisjoint (fun x ↦ ball x r)) : S.Finite := by
  obtain ⟨s, hc⟩ := hK.elim_finite_subcover (fun x ↦ ball x r)
    (fun _ ↦ isOpen_ball) (fun x _ ↦ mem_iUnion.mpr ⟨x, mem_ball_self hr⟩)
  have hf (z : E) : (S ∩ ball z r).Finite := by
    apply Set.Subsingleton.finite
    intro x hx y hy
    by_contra hxy
    exact disjoint_left.mp (h hx.1 hy.1 hxy) (mem_ball'.mpr hx.2) (mem_ball'.mpr hy.2)
  apply (s.finite_toSet.biUnion (fun z _ ↦ hf z)).subset
  intro x hx
  obtain ⟨z, hz, hzx⟩ := mem_iUnion₂.mp (hc (hs hx))
  exact mem_iUnion₂.mpr ⟨z, hz, hx, hzx⟩

variable {ι : Type*} [Fintype ι]
local notation "V" => ι → ℝ

private def nearest (r : ℝ) (x : V) : V :=
  fun i ↦ (2 * r) * round (x i / (2 * r))

private theorem nearest_dist {r : ℝ} (hr : 0 < r) (x : V) :
    dist x (nearest r x) ≤ r := by
  rw [dist_pi_le_iff hr.le]
  intro i
  have h := mul_le_mul_of_nonneg_left (abs_sub_round (x i / (2 * r)))
    (show 0 ≤ 2 * r by positivity)
  rw [Real.dist_eq, nearest]
  rw [← abs_of_pos (show 0 < 2 * r by positivity), ← abs_mul] at h
  rw [abs_of_pos (show 0 < 2 * r by positivity), mul_sub,
    mul_div_cancel₀ _ (show 2 * r ≠ 0 by positivity)] at h
  exact h.trans (by linarith)

private theorem nearest_disjoint {r : ℝ} (hr : 0 < r) (T : Set (V)) :
    (nearest r '' T).PairwiseDisjoint (fun x ↦ ball x r) := by
  rintro _ ⟨x, -, rfl⟩ _ ⟨y, -, rfl⟩ h
  apply ball_disjoint_ball
  obtain ⟨i, hi⟩ := Function.ne_iff.mp h
  let a := round (x i / (2 * r))
  let b := round (y i / (2 * r))
  have hab : a ≠ b := fun he ↦ hi (congrArg (fun z : ℤ ↦ (2 * r) * z) he)
  have hz : (1 : ℝ) ≤ |(a : ℝ) - b| := by
    exact_mod_cast Int.one_le_abs (sub_ne_zero.mpr hab)
  refine le_trans ?_ (dist_le_pi_dist _ _ i)
  change r + r ≤ dist ((2 * r) * (a : ℝ)) ((2 * r) * (b : ℝ))
  rw [Real.dist_eq, ← mul_sub, abs_mul, abs_of_pos (show 0 < 2 * r by positivity)]
  exact (two_mul r).symm.trans_le (le_mul_of_one_le_right (by positivity) hz)

/-- Cover a neighbourhood of a compact set in a given open set by finitely
many small closed cubes with pairwise disjoint interiors. -/
theorem finite_grid {K U : Set (V)} (hK : IsCompact K) (hU : IsOpen U)
    (hu : K ⊆ U) {δ : ℝ} (hδ : 0 < δ) :
    ∃ r : ℝ, 0 < r ∧ r < δ ∧ ∃ s : Finset (V),
      K ⊆ interior (⋃ p ∈ s, closedBall p r) ∧
      (∀ p ∈ s, closedBall p r ⊆ U) ∧
      (s : Set (V)).PairwiseDisjoint (fun p ↦ ball p r) := by
  obtain ⟨a, ha, hsub⟩ := hK.exists_cthickening_subset_open hU hu
  obtain ⟨r, hr, hr'⟩ := exists_between (lt_min hδ (show 0 < a / 3 by positivity))
  let S := nearest r '' thickening r K
  have hs : S ⊆ cthickening (2 * r) K := by
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨z, hz, hzx⟩ := mem_thickening_iff.mp hx
    apply mem_cthickening_of_dist_le _ z _ _ hz
    exact (dist_triangle _ x _).trans (by rw [dist_comm _ x]; linarith [nearest_dist hr x])
  have hd := nearest_disjoint hr (thickening r K)
  have hf := finite_centres hK.cthickening hs hr hd
  refine ⟨r, hr, (lt_min_iff.mp hr').1, hf.toFinset, ?_, ?_, ?_⟩
  · refine (self_subset_thickening hr K).trans (interior_maximal ?_ isOpen_thickening)
    intro x hx
    exact mem_iUnion₂.mpr ⟨nearest r x, hf.mem_toFinset.mpr (mem_image_of_mem _ hx),
      nearest_dist hr x⟩
  · intro p hp y hy
    obtain ⟨x, hx, rfl⟩ := hf.mem_toFinset.mp hp
    obtain ⟨z, hz, hxz⟩ := mem_thickening_iff.mp hx
    apply hsub
    apply mem_cthickening_of_dist_le _ z _ _ hz
    have hxy : dist (nearest r x) x ≤ r := (dist_comm ..).trans_le (nearest_dist hr x)
    linarith only [dist_triangle y (nearest r x) z, dist_triangle (nearest r x) x z,
      (mem_closedBall.mp hy), hxy, hxz, (lt_min_iff.mp hr').2]
  · rw [hf.coe_toFinset]
    exact hd

end TopologyByExample.FixedPointIndex
