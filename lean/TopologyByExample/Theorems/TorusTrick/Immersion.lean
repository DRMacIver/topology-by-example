/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorusTrick.Grid
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The punctured-torus immersion

The immersion on the closed exterior takes its values in one bounded
set. A central family of parallel lines keeps one coordinate, so the
lift will preserve the tails of an arc.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric

namespace TopologyByExample.FixedPointIndex.TorusTrick

open Real

/-- A periodic immersion on the closed exterior of the holes of radius
$r$, taking values of norm less than $R$ there. -/
structure Immersion (r R : ℝ) where
  /-- The map on the covering space. -/
  f : E → E
  /-- It descends modulo the period lattice. -/
  period : ∀ x n, f (x + lattice n) = f x
  /-- Local homeomorphism up to and across each boundary point. -/
  chart : ∀ x ∈ safe r, Local f x
  /-- A fixed compact target contains the image. -/
  bound : ∀ x ∈ safe r, ‖f x‖ < R
  /-- A patch on which the coordinates are unchanged. -/
  central : ∀ x, ‖x‖ ≤ π / 4 → f x = x
  /-- Parallel lines in the central plane keep their first coordinate. -/
  line : ∀ x, |x 0| ≤ π / 8 → x 2 = 0 → f x 0 = x 0

theorem wrap_safe {x : E} {r : ℝ} (hx : x ∈ safe r) : wrap x ∈ safe r := by
  obtain ⟨n, hn⟩ := exists_wrap x
  have h := safe_add hx (-n)
  rwa [map_neg, hn, add_neg_cancel_right] at h

theorem safe_plane {x : E} (hx : x 2 = 0) : x ∈ safe π := by
  intro n
  refine le_trans ?_ (dist_le_pi_dist _ _ 2)
  rw [hx]
  change π ≤ dist (0 : ℝ) (π + n 2 • (2 * π))
  rw [dist_zero_left, Real.norm_eq_abs, zsmul_eq_mul]
  rcases lt_or_ge (n 2) 0 with h | h
  · have hh : (n 2 : ℝ) ≤ -1 := by exact_mod_cast Int.le_sub_one_of_lt h
    exact le_trans (by nlinarith [pi_pos] : π ≤ -(π + (n 2 : ℝ) * (2 * π))) (neg_le_abs _)
  · have hh : (0 : ℝ) ≤ n 2 := by exact_mod_cast h
    exact le_trans (by nlinarith [pi_pos] : π ≤ π + (n 2 : ℝ) * (2 * π)) (le_abs_self _)

theorem exists_immersion :
    ∃ R : ℝ, π < R ∧ Nonempty (Immersion (3 * π / 4) R) := by
  let K := closedBall (0 : E) π ∩ safe (3 * π / 4)
  have hk : IsCompact K := (isCompact_closedBall _ _).inter_right (safe_closed _)
  have hc : ContinuousOn raw K := fun _ hx ↦ (raw_local hx.2).continuousAt.continuousWithinAt
  obtain ⟨R, hR, hb⟩ := (hk.image_of_continuousOn hc).isBounded.subset_ball_lt π 0
  refine ⟨R, hR, ⟨⟨raw, raw_add, fun _ hx ↦ raw_local hx, fun x hx ↦ ?_,
    fun _ hx ↦ raw_identity (by linarith [pi_pos]), fun x hx hz ↦ ?_⟩⟩⟩
  · obtain ⟨n, hn⟩ := exists_wrap x
    rw [hn, raw_add]
    exact mem_ball_zero_iff.mp (hb (mem_image_of_mem _
      ⟨mem_closedBall_zero_iff.mpr (wrap_norm _), wrap_safe hx⟩))
  · rw [raw_last (by rw [hz, abs_zero]; positivity)]
    change (band (x 0, (band (x 1, x 2)).1)).1 = x 0
    rw [band_seam (by linarith [pi_pos]) (band_fst (x 1, x 2))]

end TopologyByExample.FixedPointIndex.TorusTrick
