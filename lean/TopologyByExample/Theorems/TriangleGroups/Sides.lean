/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Angles
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# An upper bound for the side between two rotation centres

We isolate a real-variable consequence of three angle bounds. Only
products of positive lengths occur, so no choice of the signs of the
three angle cosines is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Real

namespace TopologyByExample.TriangleGroups

/-- The common determinant measuring the squared sines at all three vertices. -/
@[expose] def area (x y z : ℝ) := 1 + 2 * x * y * z - x ^ 2 - y ^ 2 - z ^ 2

theorem area_rotate (x y z) : area y z x = area x y z := by unfold area; ring

theorem area_expr (x y z) :
    area x y z = (x ^ 2 - 1) * (z ^ 2 - 1) - (x * z - y) ^ 2 := by unfold area; ring

/-- An angle bound with an upper bound on the absolute cosine. -/
structure AngleBound (x y z a s : ℝ) : Prop where
  /-- Positive sine of the rotation half-angle. -/
  pos : 0 < s
  /-- The cosine bound is nonnegative. -/
  nonneg : 0 ≤ a
  /-- The sine is at least that corresponding to the bounding cosine. -/
  lower : 1 - s ^ 2 ≤ a ^ 2
  /-- The estimate obtained by applying Schwarz to the midpoint. -/
  upper : (x * z - y) ^ 2 ≤ (1 - s ^ 2) * (x ^ 2 - 1) * (z ^ 2 - 1)

variable {x y z a b c s t u : ℝ}

private theorem sq_pos_sub (h : 1 < x) : 0 < x ^ 2 - 1 := by nlinarith

theorem AngleBound.low (h : AngleBound x y z a s) (hx : 1 < x) (hz : 1 < z) :
    (s * (√(x ^ 2 - 1) * √(z ^ 2 - 1))) ^ 2 ≤ area x y z := by
  rw [area_expr, mul_pow, mul_pow]
  rw [sq_sqrt (sq_pos_sub hx).le, sq_sqrt (sq_pos_sub hz).le]
  linarith [h.upper]

theorem AngleBound.high (h : AngleBound x y z a s) (hx : 1 < x) (hz : 1 < z) :
    |x * z - y| ≤ a * (√(x ^ 2 - 1) * √(z ^ 2 - 1)) := by
  have hp := sq_pos_sub hx
  have hq := sq_pos_sub hz
  apply le_of_sq_le_sq _ (mul_nonneg h.nonneg (mul_nonneg (sqrt_nonneg _) (sqrt_nonneg _)))
  rw [sq_abs, mul_pow, mul_pow, sq_sqrt hp.le, sq_sqrt hq.le, ← mul_assoc]
  exact h.upper.trans (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right
    h.lower hp.le) hq.le)

private theorem common (hx : 1 < x) (hy : 1 < y) (hz : 1 < z)
    (h : AngleBound x y z a s) (k : AngleBound y z x b t) :
    s * t * ((x ^ 2 - 1) * (√(y ^ 2 - 1) * √(z ^ 2 - 1))) ≤ area x y z := by
  have ha := h.low hx hz
  have hb := k.low hy hx
  rw [area_rotate] at hb
  have he : s * t * ((x ^ 2 - 1) * (√(y ^ 2 - 1) * √(z ^ 2 - 1))) =
      s * (√(x ^ 2 - 1) * √(z ^ 2 - 1)) * (t * (√(y ^ 2 - 1) * √(x ^ 2 - 1))) := by
    conv_lhs => rw [← sq_sqrt (sq_pos_sub hx).le]
    ring
  rw [he]
  exact le_of_sq_le_sq (by
    rw [mul_pow, sq (area _ _ _)]
    exact mul_le_mul ha hb (sq_nonneg _) ((sq_nonneg _).trans ha)) ((sq_nonneg _).trans ha)

/-- Upper bound for the pairing of the first two centres. -/
theorem side_bound (hx : 1 < x) (hy : 1 < y) (hz : 1 < z)
    (h : AngleBound x y z a s) (k : AngleBound y z x b t) (l : AngleBound z x y c u) :
    x * (s * t) ≤ c + a * b := by
  let p := x ^ 2 - 1
  let q := √(y ^ 2 - 1)
  let r := √(z ^ 2 - 1)
  have hp : 0 < p := sq_pos_sub hx
  have hq : 0 < q := sqrt_pos.mpr (sq_pos_sub hy)
  have hr : 0 < r := sqrt_pos.mpr (sq_pos_sub hz)
  have h₀ := (le_abs_self _).trans (l.high hz hy)
  have h₁ := (le_abs_self _).trans (le_of_eq_of_le (abs_mul _ _)
    (mul_le_mul (h.high hx hz) (k.high hy hx) (abs_nonneg _)
      ((abs_nonneg _).trans (h.high hx hz))))
  apply le_of_mul_le_mul_right _ (mul_pos hp (mul_pos hq hr))
  calc
    _ ≤ x * area x y z := by
      rw [mul_assoc x]
      exact mul_le_mul_of_nonneg_left (common hx hy hz h k) (zero_lt_one.trans hx).le
    _ = (z * y - x) * p + (x * z - y) * (y * x - z) := by unfold area p; ring
    _ ≤ c * (r * q) * p + a * (√p * r) * (b * (q * √p)) :=
      add_le_add (mul_le_mul_of_nonneg_right h₀ hp.le) h₁
    _ = _ := by
      linear_combination (a * b * q * r) * sq_sqrt hp.le

end TopologyByExample.TriangleGroups
