/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.Circle
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
# A real coordinate on the punctured circle

The Cayley map sends the real line onto the unit circle minus one.
It intertwines reflection on the line with conjugation on the circle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Complex
open scoped ComplexConjugate

namespace TopologyByExample.FixedPointIndex.Surface

theorem sub_I_ne (t : ℝ) : (t : ℂ) - I ≠ 0 := by
  intro h
  have he := congrArg im h
  simp at he

/-- The inverse of stereographic projection from one. -/
def cayley (t : ℝ) : Circle := Circle.ofConjDivSelf (t - I) (sub_I_ne t)

theorem cayley_apply (t : ℝ) : (cayley t : ℂ) = (t + I) / (t - I) := by
  simp [cayley]

theorem cayley_ne (t : ℝ) : cayley t ≠ 1 := by
  intro h
  have he := congrArg (fun z : Circle ↦ (z : ℂ)) h
  rw [cayley_apply, Circle.coe_one, div_eq_one_iff_eq (sub_I_ne _)] at he
  have hi := congrArg im he
  norm_num at hi

theorem cayley_neg (t : ℝ) : cayley (-t) = (cayley t)⁻¹ := by
  apply Circle.coe_injective
  rw [cayley_apply, Circle.coe_inv, cayley_apply, ofReal_neg, inv_div]
  rw [show -(t : ℂ) + I = -(t - I) by ring, show -(t : ℂ) - I = -(t + I) by ring]
  rw [neg_div_neg_eq]

/-- Real coordinate on the circle away from one. -/
def pole (z : ℂ) : ℝ := (I * (z + 1) / (z - 1)).re

theorem pole_cayley (t : ℝ) : pole (cayley t) = t := by
  have h : (cayley t : ℂ) - 1 ≠ 0 := sub_ne_zero.mpr (mt Circle.coe_eq_one.mp (cayley_ne t))
  have he : I * ((cayley t : ℂ) + 1) / ((cayley t : ℂ) - 1) = t := by
    rw [div_eq_iff h, cayley_apply]
    have := sub_I_ne t
    field_simp
    ring
  exact (congrArg re he).trans (ofReal_re t)

theorem cayley_pole {z : Circle} (hz : z ≠ 1) : cayley (pole z) = z := by
  have hz' : (z : ℂ) - 1 ≠ 0 := sub_ne_zero.mpr (mt Circle.coe_eq_one.mp hz)
  have hz₀ : (z : ℂ) ≠ 0 := z.coe_ne_zero
  have hi : conj (z : ℂ) = (z : ℂ)⁻¹ := (Circle.coe_inv_eq_conj z).symm
  have h : (pole z : ℂ) = I * ((z : ℂ) + 1) / ((z : ℂ) - 1) := by
    refine conj_eq_iff_re.mp ?_
    rw [map_div₀, map_mul, conj_I, map_add, map_sub, map_one, hi]
    have h' : (z : ℂ)⁻¹ - 1 ≠ 0 := by
      rw [sub_ne_zero, Ne, inv_eq_one]
      exact mt Circle.coe_eq_one.mp hz
    rw [div_eq_div_iff h' hz']
    field_simp
    ring
  apply Circle.coe_injective
  rw [cayley_apply, div_eq_iff (sub_I_ne _), h]
  field_simp
  ring

end TopologyByExample.FixedPointIndex.Surface
