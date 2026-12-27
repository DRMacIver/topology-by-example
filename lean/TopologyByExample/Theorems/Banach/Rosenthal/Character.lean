/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rosenthal.DifferenceSpan
public import Mathlib.Analysis.InnerProductSpace.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# Abstract plane rotations from a proper difference span

A real character taking the value one induces an abstract representation
by rotations containing the half turn. Applying this to a semidirect
product gives a two-dimensional representation of the discrete group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Complex

namespace TopologyByExample.Banach

/-- A character attaining one supplies a nontrivial action by plane rotations. -/
theorem exists_rotation_of_character {G : Type*} [Group G] (χ : G → ℝ)
    (hm : ∀ a b, χ (a * b) = χ a + χ b) (he : ∃ a, χ a = 1) :
    ∃ ρ : G → ℂ ≃ₗᵢ[ℝ] ℂ, (∀ z, ρ 1 z = z) ∧ (∀ a b z, ρ (a * b) z = ρ a (ρ b z)) ∧
      ∃ a z, ρ a z ≠ z := by
  let u (a : G) := exp (↑(Real.pi * χ a) * I)
  have h₁ : u 1 = 1 := by
    have hχ : χ 1 = 0 := by simpa using hm 1 1
    simp [u, hχ]
  have hu (a b : G) : u (a * b) = u a * u b := by
    simp only [u, hm, mul_add, ofReal_add, add_mul, exp_add]
  have hn (a : G) : ‖u a‖ = 1 := norm_exp_ofReal_mul_I _
  let ρ (a : G) : ℂ ≃ₗᵢ[ℝ] ℂ :=
    { toFun z := u a * z
      invFun z := u a⁻¹ * z
      left_inv z := by dsimp; rw [← mul_assoc, ← hu, inv_mul_cancel, h₁, one_mul]
      right_inv z := by dsimp; rw [← mul_assoc, ← hu, mul_inv_cancel, h₁, one_mul]
      map_add' _ _ := mul_add _ _ _
      map_smul' _ _ := mul_smul_comm _ _ _
      norm_map' z := by dsimp; rw [norm_mul, hn, one_mul] }
  obtain ⟨a, ha⟩ := he
  refine ⟨ρ, fun z ↦ ?_, fun a b z ↦ ?_, a, 1, ?_⟩
  · change u 1 * z = z
    rw [h₁, one_mul]
  · change u (a * b) * z = u a * (u b * z)
    rw [hu, mul_assoc]
  · change u a * 1 ≠ 1
    simp only [u, ha, mul_one, exp_pi_mul_I]
    norm_num

/-- A proper difference span yields a nontrivial abstract representation of
the semidirect product on the real Hilbert plane. -/
theorem StrongLinearAction.exists_rotation_of_ne_top {G E : Type*}
    [Group G] [TopologicalSpace G] [NormedAddCommGroup E] [NormedSpace ℝ E]
    (π : StrongLinearAction G E) (hp : π.differenceSpan ≠ ⊤) :
    ∃ ρ : π.AffineGroup → ℂ ≃ₗᵢ[ℝ] ℂ, (∀ z, ρ 1 z = z) ∧
      (∀ a b z, ρ (a * b) z = ρ a (ρ b z)) ∧ ∃ a z, ρ a z ≠ z := by
  obtain ⟨χ, hm, he⟩ := π.exists_character_of_ne_top hp
  exact exists_rotation_of_character χ hm he

end TopologyByExample.Banach
