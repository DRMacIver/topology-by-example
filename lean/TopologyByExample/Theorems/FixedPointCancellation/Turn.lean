/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Normalize
public import TopologyByExample.Theorems.FixedPointCancellation.Coordinates
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Turning directions towards the bottom of a cube

A shear in the last coordinate, followed by normalization, sends the
side walls and the lower face of the cube into a narrow region around
the centre of the lower face.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ}

open Cancellation

/-- A positively homogeneous downward displacement. -/
def down (m : ℕ) : E m ≃ₜ E m where
  toFun x := (x.1, x.2 - 300 * ‖x.1‖)
  invFun x := (x.1, x.2 + 300 * ‖x.1‖)
  left_inv x := Prod.ext rfl (sub_add_cancel _ _)
  right_inv x := Prod.ext rfl (add_sub_cancel_right _ _)
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

theorem down_zero (m : ℕ) : down m 0 = 0 := Prod.ext rfl (by
  change (0:ℝ) - 300 * ‖(0 : V m)‖ = 0
  simp)

theorem down_smul (m : ℕ) (t : ℝ) (ht : 0 < t) (x : E m) :
    down m (t • x) = t • down m x := by
  refine Prod.ext rfl ?_
  change t * x.2 - 300 * ‖t • x.1‖ = t * (x.2 - 300 * ‖x.1‖)
  rw [norm_smul, Real.norm_eq_abs, abs_of_pos ht]
  ring

/-- Restore norms after the downward displacement. -/
def turn (m : ℕ) := normalizeHomeomorph (down m) (down_zero m) (down_smul m)

theorem turn_norm (x : E m) : ‖turn m x‖ = ‖x‖ := normalizeRay_norm (down_zero m) x

/-- Directions at the side or bottom already have a large norm. The
shear makes the last coordinate dominate by a factor greater than 100. -/
theorem turn_bound (x : E m) (h : ‖x‖ ≤ 1)
    (h' : 99 / 100 < ‖x.1‖ ∨ x.2 < -(99 / 100)) :
    ‖(turn m x).1‖ < 1 / 100 ∧ (turn m x).2 < -(99 / 100) := by
  have hx : |x.2| ≤ ‖x‖ := by
    rw [Prod.norm_def, Real.norm_eq_abs]
    exact le_max_right _ _
  have hy : ‖x.1‖ ≤ ‖x‖ := by
    rw [Prod.norm_def]
    exact le_max_left _ _
  have hp : 99 / 100 < ‖x‖ := by
    rcases h' with h' | h'
    · exact h'.trans_le hy
    linarith [neg_le_abs x.2]
  let a := x.2 - 300 * ‖x.1‖
  have ha : a < -(100 * ‖x.1‖) := by
    unfold a
    rcases h' with h' | h' <;> linarith [le_abs_self x.2, norm_nonneg x.1]
  have hn : a < 0 := by linarith [norm_nonneg x.1]
  have hd : ‖down m x‖ = -a := by
    change ‖(x.1, a)‖ = -a
    rw [Prod.norm_def, Real.norm_eq_abs, abs_of_neg hn, max_eq_right]
    exact show ‖x.1‖ ≤ -a by linarith [norm_nonneg x.1]
  change ‖(‖x‖ / ‖down m x‖) • x.1‖ < 1 / 100 ∧ ‖x‖ / ‖down m x‖ * a < -(99 / 100)
  have ha' := neg_pos.mpr hn
  rw [hd, norm_smul, Real.norm_eq_abs, abs_of_nonneg (by positivity),
    div_mul_eq_mul_div, div_lt_iff₀ ha']
  constructor
  · linarith [mul_le_mul_of_nonneg_right h (norm_nonneg x.1)]
  rw [div_neg, neg_mul, div_mul_cancel₀ _ hn.ne]
  linarith

end TopologyByExample.FixedPointIndex.Sweep
