/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Faces
import Mathlib.Analysis.Normed.Module.Normalize
import Mathlib.Tactic.Linarith

/-!
# Characterizing signed evaluation by a face

A real linear functional having absolute value one throughout an
evaluation face is evaluation at that point up to sign. To test
a function u of norm at most one vanishing at the point, multiply
a face element by 1 − |u|. The resulting element remains in the
face even after adding or subtracting u.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set NormedSpace
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK.C0

variable {X : Type*} [TopologicalSpace X] {x : X}

/-- Every direction of norm at most one vanishing at x can be realized as
the half-difference of two elements in the face at x. -/
theorem exists_evalFace_add_sub (hx : (evalFace x).Nonempty)
    {u : C₀(X, ℝ)} (hu : ‖u‖ ≤ 1) (hz : u x = 0) :
    ∃ v ∈ evalFace x, v + u ∈ evalFace x ∧ v - u ∈ evalFace x := by
  obtain ⟨g, hg⟩ := hx
  let v := g - g * normFunction u
  have hv (z : X) : ‖v z‖ ≤ 1 - ‖u z‖ := by
    have hn : 0 ≤ 1 - ‖u z‖ := sub_nonneg.mpr ((norm_apply_le u z).trans hu)
    change ‖g z - g z * ‖u z‖‖ ≤ _
    simpa only [mul_one, mul_sub] using
      (show ‖g z * (1 - ‖u z‖)‖ ≤ _ from by
        rw [norm_mul, Real.norm_of_nonneg hn]
        exact mul_le_of_le_one_left hn ((norm_apply_le g z).trans hg.1))
  have he : v x = 1 := by
    change g x - g x * ‖u x‖ = 1
    rw [hz, norm_zero, mul_zero, sub_zero, hg.2]
  refine ⟨v, ⟨(norm_le zero_le_one).mpr fun z ↦
    (hv z).trans (sub_le_self _ (norm_nonneg _)), he⟩, ⟨?_, ?_⟩, ?_, ?_⟩
  · exact (norm_le zero_le_one).mpr fun z ↦
      (norm_add_le (v z) (u z)).trans (le_sub_iff_add_le.mp (hv z))
  · change v x + u x = 1
    rw [he, hz, add_zero]
  · exact (norm_le zero_le_one).mpr fun z ↦
      (norm_sub_le (v z) (u z)).trans (le_sub_iff_add_le.mp (hv z))
  change v x - u x = 1
  rw [he, hz, sub_zero]

/-- Saturation of the face forces vanishing on the kernel of evaluation. -/
theorem map_eq_zero_of_norm_evalFace (hx : (evalFace x).Nonempty)
    (L : C₀(X, ℝ) →ₗ[ℝ] ℝ) (h : ∀ g ∈ evalFace x, ‖L g‖ = 1)
    {f : C₀(X, ℝ)} (hf : f x = 0) : L f = 0 := by
  by_cases hn : f = 0
  · rw [hn, map_zero]
  have hz : normalize f x = 0 := by
    change ‖f‖⁻¹ * f x = 0
    rw [hf, mul_zero]
  obtain ⟨v, hv, hp, hm⟩ := exists_evalFace_add_sub hx (norm_normalize hn).le hz
  have h₀ := h v hv
  have h₁ := (h _ hp).le
  have h₂ := (h _ hm).le
  rw [Real.norm_eq_abs, abs_eq (by norm_num : (0 : ℝ) ≤ 1)] at h₀
  rw [map_add, Real.norm_eq_abs, abs_le] at h₁
  rw [map_sub, Real.norm_eq_abs, abs_le] at h₂
  have hu : L (normalize f) = 0 := by rcases h₀ with h₀ | h₀ <;> linarith
  calc
    L f = L (‖f‖ • normalize f) := by rw [norm_smul_normalize]
    _ = 0 := by rw [map_smul, hu, smul_zero]

/-- The signed evaluation criterion. Linearity alone suffices. -/
theorem exists_sign_of_norm_evalFace (hx : (evalFace x).Nonempty)
    (L : C₀(X, ℝ) →ₗ[ℝ] ℝ) (h : ∀ g ∈ evalFace x, ‖L g‖ = 1) :
    ∃ a : ℝ, ‖a‖ = 1 ∧ ∀ f, L f = a * f x := by
  obtain ⟨g, hg⟩ := hx
  refine ⟨L g, h g hg, fun f ↦ ?_⟩
  have hz : (f - f x • g) x = 0 := by
    change f x - f x * g x = 0
    rw [hg.2, mul_one, sub_self]
  have he := map_eq_zero_of_norm_evalFace ⟨g, hg⟩ L h hz
  rw [map_sub, map_smul, smul_eq_mul, sub_eq_zero, mul_comm] at he
  exact he

end TopologyByExample.BanachCK.C0
