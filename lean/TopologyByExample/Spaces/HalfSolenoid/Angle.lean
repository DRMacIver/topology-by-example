/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Topology.UnitInterval

/-!
# Turns of the circle, with the endpoints identified

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.HalfSolenoid

open Set Filter Topology TopologicalSpace
open scoped unitInterval
open Function

open Real

/-- Angles in turns. -/
def angle (t : ℝ) := Circle.exp (t * (2 * π))

@[fun_prop]
theorem continuous_angle : Continuous angle := by unfold angle; fun_prop

@[simp]
theorem angle_zero : angle 0 = 1 := by simp [angle]

@[simp]
theorem angle_one : angle 1 = 1 := by simp [angle]

theorem angle_sub (u v : ℝ) : angle (u - v) = angle u / angle v := by
  simp [angle, sub_mul, Circle.exp_sub]

theorem angle_pow (t : ℝ) (n : ℕ) : angle t ^ n = angle (n * t) := by
  simp only [angle, ← Circle.exp_natCast_mul, mul_assoc]

theorem angle_surj (w : Circle) : ∃ t : I, angle t = w := by
  obtain ⟨x, hx, rfl⟩ := Circle.surjOn_exp_neg_pi_pi (mem_univ w)
  have h (a : ℝ) (ha : 0 ≤ a) (ha' : a ≤ 2 * π) :
      ∃ t : I, angle t = Circle.exp a :=
    ⟨⟨a / (2 * π), div_nonneg ha two_pi_pos.le, (div_le_one two_pi_pos).mpr ha'⟩,
      congrArg Circle.exp (div_mul_cancel₀ a two_pi_pos.ne')⟩
  rcases le_total 0 x with h₁ | h₁
  · exact h x h₁ (by linarith [hx.2, pi_pos])
  · rw [← Circle.exp_add_two_pi x]
    exact h _ (by linarith [hx.1, pi_pos]) (by linarith)

theorem angle_inj {t u : I} (ht : t ≠ 1) (hu : u ≠ 1)
    (he : angle t = angle u) : t = u := by
  have h (a : I) (ha : a ≠ 1) : a.val * (2 * π) ∈ Ico 0 (2 * π) :=
    ⟨mul_nonneg a.property.1 two_pi_pos.le, mul_lt_of_lt_one_left two_pi_pos
      (lt_of_le_of_ne a.property.2 (fun e ↦ ha (Subtype.ext e)))⟩
  exact Subtype.ext (mul_right_cancel₀ two_pi_pos.ne'
    (Circle.exp_injOn_Ico (by simp) (h t ht) (h u hu) he))

theorem seam_iff (t : I) : angle t = 1 ↔ t = 0 ∨ t = 1 := by
  constructor
  · intro h
    by_cases ht : t = 1
    · exact Or.inr ht
    · exact Or.inl (angle_inj ht zero_ne_one (h.trans angle_zero.symm))
  · rintro (rfl | rfl) <;> simp

theorem angle_unique {t u : I} (ht : angle t ≠ 1) (he : angle t = angle u) : t = u :=
  angle_inj (fun h ↦ ht ((seam_iff t).mpr (Or.inr h)))
    (fun h ↦ ht (he.trans ((seam_iff u).mpr (Or.inr h)))) he

end TopologyByExample.HalfSolenoid
