/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Group.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# A strictly increasing downward shift on the line

Two affine functions of positive slope, clipped at the identity,
carry a nonnegative height below zero without moving any point up.
A single positive parameter controls the additional space needed
at either end of the interval.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.FixedPointIndex.ChartStrip

variable {a δ : ℝ}

/-- Lower the height a below zero, fixing the exterior of
the interval from −δ to a + δ. -/
@[expose] def dropProfile (δ a z : ℝ) : ℝ :=
  min z (max (δ / (a + 2 * δ) * (z + δ) - δ)
    (z + (a + δ) / δ * (z - (a + δ))))

theorem dropProfile_le (δ a z : ℝ) : dropProfile δ a z ≤ z := min_le_left _ _

theorem dropProfile_strict (hδ : 0 < δ) (ha : 0 ≤ a) :
    StrictMono (dropProfile δ a) := by
  intro x y hxy
  unfold dropProfile
  refine min_lt_min hxy (max_lt_max ?_ ?_)
  · have hd := div_pos hδ (show 0 < a + 2 * δ by linarith)
    have h := mul_lt_mul_of_pos_left (show x + δ < y + δ by linarith) hd
    linarith only [h]
  exact add_lt_add hxy (mul_lt_mul_of_pos_left (by linarith)
    (div_pos (show 0 < a + δ by linarith) hδ))

theorem dropProfile_low (hδ : 0 < δ) (ha : 0 ≤ a) {z : ℝ} (hz : z ≤ -δ) :
    dropProfile δ a z = z := by
  have h : δ / (a + 2 * δ) ≤ 1 := (div_le_one (by linarith)).mpr (by linarith)
  apply min_eq_left
  apply le_max_of_le_left
  linarith only [mul_le_mul_of_nonpos_right h (show z + δ ≤ 0 by linarith)]

theorem dropProfile_high (hδ : 0 < δ) (ha : 0 ≤ a) {z : ℝ} (hz : a + δ ≤ z) :
    dropProfile δ a z = z := by
  apply min_eq_left
  apply le_max_of_le_right
  exact le_add_of_nonneg_right (mul_nonneg (div_nonneg (by linarith) hδ.le)
    (sub_nonneg.mpr hz))

theorem dropProfile_negative (hδ : 0 < δ) (ha : 0 ≤ a) : dropProfile δ a a < 0 := by
  apply lt_of_le_of_lt (min_le_right _ _)
  refine max_lt_iff.mpr ⟨?_, ?_⟩
  · rw [sub_neg, div_mul_eq_mul_div, div_lt_iff₀ (by linarith : 0 < a + 2 * δ)]
    exact mul_lt_mul_of_pos_left (by linarith) hδ
  rw [show a - (a + δ) = -δ by ring, mul_neg, div_mul_cancel₀ _ hδ.ne']
  linarith

theorem dropProfile_bound (hδ : 0 < δ) (ha : 0 ≤ a) (z : ℝ) :
    |dropProfile δ a z - z| ≤ a + 2 * δ := by
  rw [abs_of_nonpos (sub_nonpos.mpr (dropProfile_le _ _ _))]
  by_cases hz : z ≤ -δ
  · rw [dropProfile_low hδ ha hz]
    linarith
  by_cases hz' : a + δ ≤ z
  · rw [dropProfile_high hδ ha hz']
    linarith
  have h := (dropProfile_strict hδ ha).monotone (not_le.mp hz).le
  rw [dropProfile_low hδ ha le_rfl] at h
  linarith

end TopologyByExample.FixedPointIndex.ChartStrip
