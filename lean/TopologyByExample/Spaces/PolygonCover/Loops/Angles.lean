/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Crossed
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-!
# Two reflections of the circle

On a real argument the two coordinate reflections and their product
act by a choice of sign and an integral multiple of half a turn.
The parity of this multiple records the change of the first sign.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Real

namespace TopologyByExample.PolygonCover

/-- Reflection data on the circle. The first bit records orientation
reversal, the second the change of sign of the real part. -/
def reflect (s y : F) : C(Circle, Circle) where
  toFun z := (if s = 0 then z else z⁻¹) * (if y = 0 then 1 else -1)
  continuous_toFun := by
    split_ifs <;> fun_prop

/-- Lift to a map on real arguments. -/
def turn (s : F) (n : ℤ) : C(ℝ, ℝ) where
  toFun t := (sign s : ℝ) * t + n * π
  continuous_toFun := by fun_prop

theorem turn_comp (s t : F) (n m : ℤ) (r : ℝ) :
    turn s n (turn t m r) = turn (s + t) (n + sign s * m) r := by
  simp only [turn, ContinuousMap.coe_mk, sign_add]
  push_cast
  ring

theorem turn_injective (s : F) (r : ℝ) : Function.Injective (fun n ↦ turn s n r) := by
  intro n m h
  change (sign s : ℝ) * r + n * π = (sign s : ℝ) * r + m * π at h
  exact_mod_cast mul_right_cancel₀ Real.pi_ne_zero (add_left_cancel h)

theorem exp_turn (s : F) (n : ℤ) :
    Circle.exp.comp (turn s n) = (reflect s n).comp Circle.exp := by
  have h : Circle.exp π = -1 := Subtype.ext (by
    rw [Circle.coe_exp, Complex.exp_pi_mul_I, Circle.coe_neg, Circle.coe_one])
  ext1 r
  change Circle.exp ((sign s : ℝ) * r + n * π) =
    (if s = 0 then Circle.exp r else (Circle.exp r)⁻¹) *
      (if (n : F) = 0 then 1 else -1)
  rw [Circle.exp_add, Circle.exp_intCast_mul π n, h, neg_one_zpow_eq_ite]
  simp only [ZMod.intCast_eq_zero_iff_even]
  rcases (show ∀ s : F, s = 0 ∨ s = 1 by decide) s with rfl | rfl <;>
    simp [sign_zero, sign_neg]

theorem turn_exists {s y : F} {t r : ℝ} (h : Circle.exp r = reflect s y (Circle.exp t)) :
    ∃ n : ℤ, (n : F) = y ∧ r = turn s n t := by
  have e := DFunLike.congr_fun (exp_turn s (y.val : ℤ)) t
  simp only [ContinuousMap.comp_apply, Int.cast_natCast, ZMod.natCast_zmod_val] at e
  obtain ⟨k, hk⟩ := Circle.exp_eq_exp.mp (h.trans e.symm)
  refine ⟨y.val + 2 * k, ?_, ?_⟩
  · simp [show (2 : F) = 0 by decide]
  · rw [hk]
    simp only [turn, ContinuousMap.coe_mk]
    push_cast
    ring

end TopologyByExample.PolygonCover
