/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rotation.Difference
public import Mathlib.Analysis.Normed.Module.RCLike.Real
public import Mathlib.Analysis.Normed.Module.RCLike.Basic
public import Mathlib.Analysis.InnerProductSpace.OfNorm
public import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# Powers of the norm and the parallelogram identity

On a space with a transitive sphere, a single nonzero direction of
vanishing third differences already forces an inner product norm.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Rotation

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Transitivity of surjective linear isometries on the unit sphere. -/
def SphereTransitive (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] : Prop :=
  ∀ x y : E, ‖x‖ = 1 → ‖y‖ = 1 → ∃ g : E ≃ₗᵢ[ℝ] E, g x = y

theorem SphereTransitive.move (ht : SphereTransitive E) {x y : E} (he : ‖x‖ = ‖y‖) :
    ∃ g : E ≃ₗᵢ[ℝ] E, g x = y := by
  by_cases hx : x = 0
  · exact ⟨1, hx.trans (norm_eq_zero.mp (he.symm.trans (by rw [hx, norm_zero]))).symm⟩
  have hy : y ≠ 0 := norm_ne_zero_iff.mp (he ▸ norm_ne_zero_iff.mpr hx)
  obtain ⟨g, hg⟩ := ht _ _ (norm_smul_inv_norm (𝕜 := ℝ) hx) (norm_smul_inv_norm (𝕜 := ℝ) hy)
  rw [map_smul, ← he] at hg
  exact ⟨g, smul_right_injective E (inv_ne_zero (norm_ne_zero_iff.mpr hx)) hg⟩

/-- The p-th power of the norm. -/
def energy (p : ℝ) (x : E) : ℝ := ‖x‖ ^ p

variable {p : ℝ}

omit [NormedSpace ℝ E] in
theorem energy_zero (hp : 0 < p) : energy p (0 : E) = 0 := by
  rw [energy, norm_zero, Real.zero_rpow hp.ne']

theorem energy_smul (p r : ℝ) (x : E) :
    energy p (r • x) = |r| ^ p * energy p x := by
  rw [energy, energy, norm_smul, Real.norm_eq_abs, Real.mul_rpow (abs_nonneg _) (norm_nonneg _)]

theorem third_smul (p r : ℝ) (x y z : E) :
    third (energy p) (r • x) (r • y) (r • z) = |r| ^ p * third (energy p) x y z := by
  simp only [third, mixed, ← smul_add, energy_smul, mul_sub]

theorem third_isometry (p : ℝ) (g : E ≃ₗᵢ[ℝ] E) (x y z : E) :
    third (energy p) (g x) (g y) (g z) = third (energy p) x y z := by
  simp only [third, mixed, energy, ← map_add, g.norm_map]

theorem innerProductSpaceable_of_third (hp : 0 < p)
    (h : ∀ x y z : E, third (energy p) x y z = 0) : InnerProductSpaceable E := by
  rcases subsingleton_or_nontrivial E with hE | hE
  · exact ⟨fun x y ↦ by rw [Subsingleton.elim x 0, Subsingleton.elim y 0]; simp⟩
  have hpar (x y : E) : energy p (x + y) + energy p (x - y) =
      2 * (energy p x + energy p y) := by
    have he := h y (-y) x
    have hn : energy p (-y) = energy p y := by rw [energy, energy, norm_neg]
    unfold third mixed at he
    rw [add_neg_cancel, zero_add, energy_zero hp, hn, add_comm y x, add_comm (-y) x] at he
    rw [sub_eq_add_neg]
    linarith
  obtain ⟨x, hx⟩ := exists_norm_eq E (show (0 : ℝ) ≤ 1 from zero_le_one)
  have he := hpar x x
  rw [sub_self, energy_zero hp, ← two_smul ℝ, energy_smul, energy, hx, Real.one_rpow,
    abs_of_pos (by norm_num : (0 : ℝ) < 2)] at he
  have hp₂ : p = 2 := (Real.rpow_right_inj (by norm_num : (0 : ℝ) < 2) (by norm_num)).mp
    (by rw [Real.rpow_two]; linarith)
  subst p
  exact ⟨fun x y ↦ by simpa only [energy, Real.rpow_two, pow_two] using hpar x y⟩

end TopologyByExample.Banach.Rotation
