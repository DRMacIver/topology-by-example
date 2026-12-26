/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Comparing separated heights in the unit equation

Given two sufficiently different positive heights X and Y, choose the
order n of the auxiliary polynomial by rounding Y / (2X) down. If the
normalized local weights differ by at most 1 / (10(N+1)), replacing their
scaled minimum by the weight of the first point costs at most Y / 10
in the sum over all N places. This loss and the coefficient bound are
small enough to give a negative upper bound for the logarithmic sum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.UnitEquation.Comparison

variable {X Y : ℝ} {N n : ℕ}

/-- Choose the order of the auxiliary polynomial from the ratio of heights. -/
theorem exists_order (hx : 0 < X) (hy : 100 * X < Y) :
    ∃ n : ℕ, 0 < n ∧ 2 * (n : ℝ) * X ≤ Y ∧ Y < (2 * (n : ℝ) + 2) * X := by
  have hp : 0 < 2 * X := by positivity
  have h : 1 ≤ Y / (2 * X) := (le_div_iff₀ hp).mpr (by linarith)
  refine ⟨⌊Y / (2 * X)⌋₊, Nat.floor_pos.mpr h, ?_, ?_⟩
  · linarith only [(le_div_iff₀ hp).mp (Nat.floor_le (zero_le_one.trans h))]
  linarith only [(div_lt_iff₀ hp).mp (Nat.lt_floor_add_one (Y / (2 * X)))]

/-- A common interval for the normalized weights gives a lower bound on
the local saving in the auxiliary-polynomial estimate. -/
theorem min_bound {u v : ℝ} (hx : 0 < X) (hy : 0 < Y) (hu : 0 ≤ u)
    (hn : 2 * (n : ℝ) * X ≤ Y)
    (hc : u / X ≤ v / Y + 1 / (10 * ((N : ℝ) + 1))) :
    2 * (n : ℝ) * u - Y / (10 * ((N : ℝ) + 1)) ≤ min (2 * (n : ℝ) * u) v := by
  refine le_min (sub_le_self _ (by positivity)) ?_
  have h : 2 * (n : ℝ) * u ≤ Y * (v / Y + 1 / (10 * ((N : ℝ) + 1))) := by
    calc
      _ = 2 * (n : ℝ) * X * (u / X) := by rw [mul_assoc _ X, mul_div_cancel₀ _ hx.ne']
      _ ≤ Y * (u / X) := mul_le_mul_of_nonneg_right hn (div_nonneg hu hx.le)
      _ ≤ _ := mul_le_mul_of_nonneg_left hc hy.le
  rw [mul_add, mul_div_cancel₀ _ hy.ne', mul_one_div] at h
  exact sub_le_iff_le_add.mpr h

/-- Total error after summing the local interval widths. -/
theorem error_bound (N : ℕ) (hy : 0 < Y) :
    (N : ℝ) * (Y / (10 * ((N : ℝ) + 1))) ≤ Y / 10 := by
  rw [← mul_div_assoc, div_le_div_iff₀ (by positivity) (by positivity)]
  linarith only [hy]

/-- The resulting upper bound is strictly negative. -/
theorem negative (hx : 100 * ((N : ℝ) + 1) < X) (hy : 100 * X < Y)
    (hn : 0 < n) (h : Y < (2 * (n : ℝ) + 2) * X) :
    (N : ℝ) * (10 * (n : ℝ)) + 3 * (n : ℝ) * X + Y -
      (2 * (n : ℝ) * (3 * X - 2 * (N : ℝ)) - Y / 10) < 0 := by
  have hp : 0 < (n : ℝ) := by exact_mod_cast hn
  linarith only [mul_lt_mul_of_pos_left hx hp, hy, h, hp,
    mul_nonneg (Nat.cast_nonneg (α := ℝ) N) hp.le]

end TopologyByExample.UnitEquation.Comparison
