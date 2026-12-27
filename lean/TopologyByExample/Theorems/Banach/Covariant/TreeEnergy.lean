/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Covariant.TreeShear
import Mathlib.Tactic.Linarith

/-!
# Controlling the off-diagonal part of tree shears

A reduced product has error supported on the path traced by its
successive prefixes. The sum of the squares of the second coordinate
along that path controls the squared norm of the error, with two extra
terms at the root that allow the estimate to persist at the next step.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open scoped InnerProductSpace

namespace TopologyByExample.Banach.TreeShears

variable {i : ℕ} {D Y : H} {a : Option ℕ}

theorem inner_e (x : H) (t : List ℕ) : ⟪x, e t⟫_ℝ = x t := by
  rw [e, lp.inner_single_right, Real.inner_apply, mul_one]

theorem norm_step_sq (hd : D [i] = 0) (y : H) :
    ‖step i D y‖ ^ 2 =
      ‖D‖ ^ 2 + (y []) ^ 2 - 2 * D [] * y [i] + (y [i]) ^ 2 := by
  simp only [step, norm_sub_sq_real, norm_add_sq_real, real_inner_smul_right,
    inner_add_left, real_inner_smul_left, inner_e, shift_apply, turn_singleton,
    show turn i [] = [i] from rfl, hd, norm_smul, norm_e, LinearIsometryEquiv.norm_map,
    mul_one, Real.norm_eq_abs, sq_abs, show e [] [i] = 0 by simp [e]]
  ring

theorem step_apply (i : ℕ) (x y : H) (t : List ℕ) :
    step i x y t = x (turn i t) + y [] * e [] t - y [i] * e [i] t := rfl

theorem step_nil (hd : D [i] = 0) (y : H) : step i D y [] = y [] := by
  simp [step_apply, show turn i [] = [i] from rfl, hd, e]

/-- The path estimate with prescribed initial letter. The empty word has
no initial letter and belongs to all the paths. -/
def Estimate (a : Option ℕ) (D Y : H) : Prop :=
  ∃ A : Finset (List ℕ), [] ∈ A ∧ (∀ t ∈ A, t ≠ [] → t.head? = a) ∧
    (∀ t ∉ A, D t = 0) ∧
    ‖D‖ ^ 2 + (D []) ^ 2 + 2 * (Y []) ^ 2 ≤ 4 * ∑ t ∈ A, (Y t) ^ 2

theorem estimate_zero (y : H) : Estimate none 0 y := by
  refine ⟨{[]}, by simp, by simp, by simp, ?_⟩
  simp only [norm_zero, lp.coeFn_zero, Pi.zero_apply, Finset.sum_singleton]
  linarith [sq_nonneg (y [])]

theorem Estimate.prepend (h : Estimate a D Y) (hi : a ≠ some i) :
    Estimate (some i) (step i D Y) (shift i Y) := by
  obtain ⟨A, ha, ht, hd, he⟩ := h
  have headi (t : List ℕ) (ht' : t ∈ A) : t.head? ≠ some i := by
    by_cases hl : t = []
    · simp [hl]
    · rwa [ht t ht' hl]
  have hi' : [i] ∉ A := fun hm ↦ headi [i] hm rfl
  have heq : [] ∉ A.image (turn i) := by
    rintro hm
    obtain ⟨t, ht', hh⟩ := Finset.mem_image.mp hm
    rw [turn_prefix (headi t ht')] at hh
    contradiction
  refine ⟨insert [] (A.image (turn i)), Finset.mem_insert_self .., ?_, ?_, ?_⟩
  · intro t hm hn
    obtain ⟨u, hu, rfl⟩ := Finset.mem_image.mp ((Finset.mem_insert.mp hm).resolve_left hn)
    rw [turn_prefix (headi u hu)]
    rfl
  · intro t hm
    have ht₀ : t ≠ [] := fun he' ↦ hm (he' ▸ Finset.mem_insert_self ..)
    have ht₁ : t ≠ [i] := by
      rintro rfl
      exact hm (Finset.mem_insert_of_mem (Finset.mem_image_of_mem (turn i) ha))
    have ht₂ : turn i t ∉ A := by
      intro h'
      exact hm (Finset.mem_insert_of_mem (Finset.mem_image.mpr ⟨_, h', turn_turn i t⟩))
    simp [step_apply, hd _ ht₂, e, ht₀, ht₁]
  · have hinj : Function.Injective (turn i) := (perm i).injective
    rw [norm_step_sq (hd _ hi'), step_nil (hd _ hi'), shift_apply, Finset.sum_insert heq,
      Finset.sum_image hinj.injOn]
    simp only [shift_apply, turn_turn, show turn i [] = [i] from rfl]
    linarith [sq_nonneg (D [] + Y [i])]

theorem Estimate.norm_le (h : Estimate a D Y) : ‖D‖ ≤ 2 * ‖Y‖ := by
  obtain ⟨A, _, _, _, he⟩ := h
  have hs := lp_sum_sq_le Y A
  simp only [Real.norm_eq_abs, sq_abs] at hs
  nlinarith [sq_nonneg (D []), sq_nonneg (Y []), norm_nonneg Y]

end TopologyByExample.Banach.TreeShears
