/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorusTrick.Compactification.Radii
import Mathlib.Algebra.Order.Group.MinMax
import Mathlib.Tactic.Linarith

/-!
# A weighted distance bound for the radial map

After changing coordinates the distance between two points is bounded
by twice the original distance times the radial factor at either point.
This factor tends to zero at infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.FixedPointIndex.TorusTrick.Compactifier

variable (s : Compactifier) {V : Type*} [NormedAddCommGroup V]

theorem denom_dist (x y : V) : |s.denom x - s.denom y| ≤ dist x y := by
  rw [denom, denom, add_sub_add_left_eq_sub]
  apply (abs_max_sub_max_le_abs _ _ _).trans
  rw [sub_sub_sub_cancel_right, dist_eq_norm]
  exact abs_norm_sub_norm_le x y

theorem factor_dist (x y : V) : |s.factor x - s.factor y| * ‖x‖ ≤ s.factor y * dist x y := by
  have he : (s.factor x - s.factor y) * s.denom x =
      s.factor y * (s.denom y - s.denom x) := by
    rw [sub_mul, mul_sub, s.factor_mul, s.factor_mul]
  calc
    _ ≤ |s.factor x - s.factor y| * s.denom x :=
      mul_le_mul_of_nonneg_left (s.norm_lt_denom x).le (abs_nonneg _)
    _ = s.factor y * |s.denom y - s.denom x| := by
      simpa only [abs_mul, abs_of_pos (s.denom_pos x), abs_of_pos (s.factor_pos y)] using
        congrArg abs he
    _ ≤ _ := mul_le_mul_of_nonneg_left ((s.denom_dist y x).trans_eq (dist_comm y x))
      (s.factor_pos y).le

/-- The distance estimate is uniform in one argument and decays in the other. -/
theorem pack_dist [NormedSpace ℝ V] (x y : V) :
    dist (s.pack x) (s.pack y) ≤ 2 * s.factor y * dist x y := by
  apply (dist_triangle _ (s.factor y • x) _).trans
  rw [pack, pack, dist_eq_norm, ← sub_smul, norm_smul, Real.norm_eq_abs,
    dist_eq_norm, ← smul_sub, norm_smul, Real.norm_eq_abs, abs_of_pos (s.factor_pos y),
    ← dist_eq_norm]
  linarith [s.factor_dist x y]

end TopologyByExample.FixedPointIndex.TorusTrick.Compactifier
