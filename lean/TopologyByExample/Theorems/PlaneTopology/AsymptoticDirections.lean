/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.Basic
import Mathlib.Order.ConditionallyCompleteLattice.Basic
import Mathlib.Tactic.Linarith

/-!
# Approach to a direction by repeated displacements

If each point admits a step to the right of a fixed minimum
size, and the vertical displacements tend uniformly to zero as
the real part increases, points lie arbitrarily far inside each
cone about the positive real axis. No orbit choices are needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Complex

namespace TopologyByExample

/-- A function admitting a fixed positive improvement at every
point of a nonempty set is unbounded above on it. -/
theorem exists_lt_of_uniform_increase {X : Type*} {A : Set X} {f : X → ℝ} {δ : ℝ}
    (ha : A.Nonempty) (hd : 0 < δ)
    (h : ∀ x ∈ A, ∃ y ∈ A, f x + δ ≤ f y) (R : ℝ) :
    ∃ x ∈ A, R < f x := by
  by_contra! hb
  have hs : BddAbove (f '' A) := ⟨R, by rintro _ ⟨x, hx, rfl⟩; exact hb x hx⟩
  obtain ⟨_, ⟨x, hx, rfl⟩, hx'⟩ := exists_lt_of_lt_csSup (ha.image f)
    (sub_lt_self (sSup (f '' A)) hd)
  obtain ⟨y, hy, hy'⟩ := h x hx
  exact (not_lt_of_ge (le_csSup hs (mem_image_of_mem f hy))) (by linarith)

/-- Points making definite horizontal progress with vanishing
vertical error enter any cone around the positive real axis, as
far to the right as desired. -/
theorem exists_in_cone_of_horizontal_steps {A : Set ℂ} {δ : ℝ}
    (ha : A.Nonempty) (hd : 0 < δ)
    (h : ∀ ε > (0 : ℝ), ∃ B : ℝ, ∀ z ∈ A, ∃ w ∈ A, z.re + δ ≤ w.re ∧
      (B < w.re → |w.im - z.im| ≤ ε)) (R : ℝ) {D : ℝ} (hD : 0 < D) :
    ∃ z ∈ A, R < z.re ∧ D * |z.im| < z.re := by
  obtain ⟨B, hb⟩ := h (δ / 2 / D) (by positivity)
  let T := {z ∈ A | max R B < z.re}
  have ht : T.Nonempty := by
    obtain ⟨z, hz, hl⟩ := exists_lt_of_uniform_increase (f := re) ha hd
      (fun z hz ↦ (hb z hz).imp fun _ h ↦ ⟨h.1, h.2.1⟩) (max R B)
    exact ⟨z, hz, hl⟩
  let f (z : ℂ) := z.re - D * |z.im|
  have hi : ∀ z ∈ T, ∃ w ∈ T, f z + δ / 2 ≤ f w := by
    rintro z ⟨hz, hl⟩
    obtain ⟨w, hw, hx, hy⟩ := hb _ hz
    have h1 : max R B < w.re := hl.trans ((lt_add_of_pos_right _ hd).trans_le hx)
    refine ⟨w, ⟨hw, h1⟩, ?_⟩
    have hv := hy ((le_max_right _ _).trans_lt h1)
    have hm := mul_le_mul_of_nonneg_left
      ((abs_sub_abs_le_abs_sub w.im z.im).trans hv) hD.le
    rw [mul_div_cancel₀ _ hD.ne'] at hm
    unfold f
    linarith
  obtain ⟨z, hz, hf⟩ := exists_lt_of_uniform_increase ht (half_pos hd) hi 0
  exact ⟨z, hz.1, (le_max_left _ _).trans_lt hz.2, sub_pos.mp hf⟩

/-- Inversion preserves symmetric cones about the positive real
axis. -/
theorem inv_mem_real_cone_iff {z : ℂ} (hz : z ≠ 0) (D : ℝ) :
    D * |(z⁻¹).im| < (z⁻¹).re ↔ D * |z.im| < z.re := by
  have hp := normSq_pos.mpr hz
  rw [inv_re, inv_im, abs_div, abs_of_pos hp, abs_neg, ← mul_div_assoc,
    div_lt_div_iff_of_pos_right hp]

end TopologyByExample
