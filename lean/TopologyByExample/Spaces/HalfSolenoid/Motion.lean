/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HalfSolenoid.Quotient

/-!
# Lifting a change in the interval factor by translation along the solenoid

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.HalfSolenoid

open Set Filter Topology TopologicalSpace
open scoped unitInterval
open Function

/-- A change in the interval factor which preserves both end levels. -/
structure Motion where
  /-- The change on the decomposed interval. -/
  e : M ≃ₜ M
  /-- The bottom level is preserved. -/
  bottom : ∀ x, ArcFibres.height (e x) = 0 ↔ ArcFibres.height x = 0
  /-- The top level is preserved. -/
  top : ∀ x, ArcFibres.height (e x) = 1 ↔ ArcFibres.height x = 1
  /-- A further translation in the kernel of the first coordinate. -/
  k : S
  /-- The translation fixes the zeroth coordinate. -/
  kernel : charAt 0 k = 1

namespace Motion

variable (m : Motion)

/-- Reverse a motion. -/
def reverse : Motion where
  e := m.e.symm
  bottom x := by simpa using (m.bottom (m.e.symm x)).symm
  top x := by simpa using (m.top (m.e.symm x)).symm
  k := m.k⁻¹
  kernel := show (charAt 0 m.k)⁻¹ = 1 by rw [m.kernel, inv_one]

/-- Adjust a pair to keep the circle coordinates compatible. -/
def act (p : Pair) : Pair :=
  ⟨(m.k * (base p * turn ((ArcFibres.height (m.e (point p))).val - (ht p).val)),
    m.e (point p)), by
    dsimp only
    rw [char_mul, m.kernel, one_mul, char_mul, compatible, char_zero_turn, angle_sub,
      mul_div_cancel]⟩

@[fun_prop]
theorem continuous_act : Continuous m.act := by
  have h := m.e.continuous.comp continuous_point
  exact ((continuous_const.mul (continuous_base.mul (continuous_turn.comp
    ((continuous_subtypeVal.comp (ArcFibres.height_continuous.comp h)).sub
      (continuous_subtypeVal.comp continuous_ht))))).prodMk h).subtype_mk _

theorem undo (p) : m.reverse.act (m.act p) = p := by
  refine pair_ext ?_ (m.e.symm_apply_apply _)
  change m.k⁻¹ * (m.k * (base p * turn ((ArcFibres.height (m.e (point p))).val - (ht p).val)) *
    turn ((ArcFibres.height (m.e.symm (m.e (point p)))).val -
      (ArcFibres.height (m.e (point p))).val)) = base p
  rw [m.e.symm_apply_apply, ← neg_sub (ArcFibres.height (m.e (point p))).val (ht p).val,
    turn_neg, mul_assoc m.k, mul_inv_cancel_right, inv_mul_cancel_left]

theorem seam_act {p : Pair} (hp : charAt 0 (base p) = 1) :
    charAt 0 (base (m.act p)) = 1 ∧ base (m.act p) = m.k * base p := by
  have h : ArcFibres.height (m.e (point p)) = ht p := by
    rcases (seam p).mp hp with h | h
    · exact ((m.bottom _).mpr h).trans h.symm
    · exact ((m.top _).mpr h).trans h.symm
  have he : base (m.act p) = m.k * base p := by
    change m.k * (base p * turn ((ArcFibres.height (m.e (point p))).val - (ht p).val)) = _
    rw [h, sub_self, turn_zero, mul_one]
  exact ⟨by rw [he, char_mul, m.kernel, hp, one_mul], he⟩

end Motion

end TopologyByExample.HalfSolenoid
