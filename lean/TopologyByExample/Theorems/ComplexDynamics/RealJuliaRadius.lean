/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Dynamics.FixedPoints.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# The outer real fixed point

The larger real fixed point of a real monic centred quadratic,
when it exists, gives a sharp escape bound. The estimate also works
at the parabolic endpoint, where the two fixed points coincide.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample

/-- The larger of the two real fixed points when `c ≤ 1/4`. -/
noncomputable def realJuliaRadius (c : ℝ) : ℝ := (1 + √(1 - 4 * c)) / 2

variable {c x : ℝ}

/-- The outer fixed point is at least one half. -/
theorem half_le_realJuliaRadius (c : ℝ) : 1 / 2 ≤ realJuliaRadius c := by
  unfold realJuliaRadius
  linarith [Real.sqrt_nonneg (1 - 4 * c)]

/-- The outer fixed point is positive. -/
theorem realJuliaRadius_pos (c : ℝ) : 0 < realJuliaRadius c :=
  lt_of_lt_of_le (by norm_num) (half_le_realJuliaRadius c)

/-- The quadratic fixes the outer point. -/
theorem realJuliaRadius_fixed (hc : c ≤ 1 / 4) :
    realJuliaRadius c ^ 2 + c = realJuliaRadius c := by
  unfold realJuliaRadius
  nlinarith [Real.sq_sqrt (show 0 ≤ 1 - 4 * c by linarith)]

/-- The radius is order-reversing on the interval of real fixed points. -/
theorem strictAntiOn_realJuliaRadius : StrictAntiOn realJuliaRadius (Iic (1 / 4)) := by
  intro a _ b hb hab
  have hb' : b ≤ 1 / 4 := hb
  have hs := Real.sqrt_lt_sqrt (show 0 ≤ 1 - 4 * b by linarith)
    (show 1 - 4 * b < 1 - 4 * a by linarith)
  unfold realJuliaRadius
  linarith

/-- At the left endpoint of the real connectedness locus the radius is two. -/
theorem realJuliaRadius_neg_two : realJuliaRadius (-2) = 2 := by
  norm_num [realJuliaRadius, show Real.sqrt 9 = 3 from by rw [Real.sqrt_eq_iff_eq_sq] <;> norm_num]

/-- The real trace of a connected filled Julia set is forward invariant. -/
theorem mapsTo_Icc_realJuliaRadius (hl : -2 ≤ c) (hr : c ≤ 1 / 4) :
    MapsTo (fun x : ℝ ↦ x ^ 2 + c) (Icc (-realJuliaRadius c) (realJuliaRadius c))
      (Icc (-realJuliaRadius c) (realJuliaRadius c)) := by
  have hβ := strictAntiOn_realJuliaRadius.antitoneOn
    (show -2 ∈ Iic (1 / 4 : ℝ) from by norm_num) hr hl
  rw [realJuliaRadius_neg_two] at hβ
  intro x hx
  have h := realJuliaRadius_fixed hr
  constructor
  · nlinarith [sq_nonneg x, realJuliaRadius_pos c]
  · nlinarith [mul_nonneg (sub_nonneg.mpr hx.1) (sub_nonneg.mpr hx.2)]

/-- Beyond the outer real fixed point, the gain on each step is at least
the square of the initial excess. -/
theorem iterate_quadratic_lower_of_realJuliaRadius (hc : c ≤ 1 / 4)
    (hx : realJuliaRadius c ≤ x) (n : ℕ) :
    x + n * (x - realJuliaRadius c) ^ 2 ≤ (fun y : ℝ ↦ y ^ 2 + c)^[n] x := by
  induction n with
  | zero => simp only [Nat.cast_zero, zero_mul, add_zero, iterate_zero_apply, le_refl]
  | succ n ih =>
    let y := (fun y : ℝ ↦ y ^ 2 + c)^[n] x
    have hxy : x ≤ y := (le_add_of_nonneg_right (by positivity)).trans ih
    have h₁ := mul_nonneg (show 0 ≤ 2 * realJuliaRadius c - 1 by
      linarith [half_le_realJuliaRadius c]) (sub_nonneg.mpr (hx.trans hxy))
    have h₂ := mul_nonneg (sub_nonneg.mpr hxy)
      (show 0 ≤ y + x - 2 * realJuliaRadius c by linarith)
    have h₃ : y + (x - realJuliaRadius c) ^ 2 ≤ y ^ 2 + c := by
      linarith only [h₁, h₂, realJuliaRadius_fixed hc]
    rw [iterate_succ_apply', Nat.cast_succ, add_mul, one_mul, ← add_assoc]
    exact (add_le_add_left ih _).trans h₃

end TopologyByExample
