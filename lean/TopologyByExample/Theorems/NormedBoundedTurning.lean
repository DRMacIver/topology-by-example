/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundedTurning
public import Mathlib.Analysis.Normed.Module.Connected
public import Mathlib.Analysis.Normed.Module.Normalize
import Mathlib.Analysis.Convex.Topology
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Tactic.Linarith

/-!
# Bounded turning of convex sets and spheres

When two unit vectors are less than one apart we project the
segment between them radially onto the unit sphere. For more
distant points we can take the entire sphere.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Metric NormedSpace Set

namespace TopologyByExample

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A convex subset of a real normed space has bounded turning. -/
theorem isBoundedTurning_of_convex {S : Set E} (h : Convex ℝ S) :
    IsBoundedTurning S := by
  apply isBoundedTurning_of_pointed (le_refl (1 : ℝ))
  intro x hx y hy
  refine ⟨segment ℝ x y, h.segment_subset hx hy, (convex_segment x y).isPreconnected,
    left_mem_segment .., right_mem_segment .., ?_⟩
  rw [one_mul]
  exact fun u hu ↦ mem_closedBall.mp ((convex_closedBall x (dist y x)).segment_subset
    (mem_closedBall_self dist_nonneg) (mem_closedBall.mpr le_rfl) hu)

/-- The unit sphere of a real normed space of dimension at least
two has bounded turning. -/
theorem isBoundedTurning_unitSphere (h : 1 < Module.rank ℝ E) :
    IsBoundedTurning (sphere (0 : E) 1) := by
  apply isBoundedTurning_of_pointed (C := 2) (by norm_num)
  intro x hx y hy
  by_cases hd : 1 ≤ dist y x
  · refine ⟨_, Subset.rfl, isPreconnected_sphere h _ _, hx, hy, ?_⟩
    intro z hz
    linarith [dist_triangle_right z x 0, mem_sphere.mp hx, mem_sphere.mp hz]
  have hn : ‖x‖ = 1 := by simpa [mem_sphere] using hx
  have hm : ‖y‖ = 1 := by simpa [mem_sphere] using hy
  have hs := (convex_closedBall x (dist y x)).segment_subset
    (mem_closedBall_self dist_nonneg) (show y ∈ closedBall x (dist y x) from
      mem_closedBall.mpr le_rfl)
  have hz (z) (h : z ∈ segment ℝ x y) : z ≠ 0 := by
    rintro rfl
    exact hd (by simpa [mem_closedBall, hn] using hs h)
  have hc : ContinuousOn NormedSpace.normalize (segment ℝ x y) :=
    (continuousOn_id.norm.inv₀ (fun z h ↦ norm_ne_zero_iff.mpr (hz z h))).smul continuousOn_id
  refine ⟨NormedSpace.normalize '' segment ℝ x y, ?_,
    (convex_segment x y).isPreconnected.image NormedSpace.normalize hc,
    ⟨x, left_mem_segment .., normalize_eq_self_of_norm_eq_one hn⟩,
    ⟨y, right_mem_segment .., normalize_eq_self_of_norm_eq_one hm⟩, ?_⟩
  · rintro _ ⟨z, h, rfl⟩
    simpa [mem_sphere] using (norm_normalize_eq_one_iff.mpr (hz z h))
  · rintro _ ⟨z, h, rfl⟩
    have hl : dist (NormedSpace.normalize z) z ≤ dist z x := by
      calc
        _ = ‖(1 - ‖z‖) • NormedSpace.normalize z‖ := by
          rw [sub_smul, one_smul, norm_smul_normalize, dist_eq_norm]
        _ = |‖x‖ - ‖z‖| := by rw [norm_smul, norm_normalize_eq_one_iff.mpr (hz z h),
          mul_one, Real.norm_eq_abs, hn]
        _ ≤ dist z x := by rw [dist_comm, dist_eq_norm]; exact abs_norm_sub_norm_le x z
    linarith [dist_triangle (NormedSpace.normalize z) z x, mem_closedBall.mp (hs h)]

end TopologyByExample
