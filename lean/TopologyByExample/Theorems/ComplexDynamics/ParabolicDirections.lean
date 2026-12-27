/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.AsymptoticDirections
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-!
# Tangential approach along a parabolic inverse branch

For the normal form z ↦ z + z² at its parabolic fixed point,
a right half-plane inverse branch gives points arbitrarily near
the origin in every cone around the positive real direction.
Inversion turns each backward step into a displacement with
positive horizontal component and vanishing vertical error.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Complex

namespace TopologyByExample

/-- A point in the right half-plane has a preimage in the right
half-plane under the parabolic normal form. -/
theorem exists_right_preimage_add_sq {z : ℂ} (hz : 0 < z.re) :
    ∃ u : ℂ, 0 < u.re ∧ u + u ^ 2 = z := by
  obtain ⟨v, hv⟩ := IsAlgClosed.exists_pow_nat_eq (1 + 4 * z) (n := 2) two_pos
  have hr := congrArg re hv
  simp only [sq, mul_re, add_re, one_re, re_ofNat, im_ofNat, zero_mul, sub_zero] at hr
  have hh : 1 < v.re ^ 2 := by nlinarith [sq_nonneg v.im]
  rcases le_or_gt 0 v.re with hp | hp
  · refine ⟨(v - 1) / 2, ?_, ?_⟩
    · rw [div_ofNat_re, sub_re, one_re]
      nlinarith
    · linear_combination hv / 4
  · refine ⟨(-v - 1) / 2, ?_, ?_⟩
    · rw [div_ofNat_re, sub_re, neg_re, one_re]
      nlinarith
    · linear_combination hv / 4

/-- In the inverse coordinate, the displacement in one backward
step from z to u is exactly the reciprocal of 1 + u. -/
theorem inv_sub_inv_add_sq {u : ℂ} (hu : 0 < u.re) :
    u⁻¹ - (u + u ^ 2)⁻¹ = (1 + u)⁻¹ := by
  have hn : u ≠ 0 := by rintro rfl; simp at hu
  have hm : 1 + u ≠ 0 := by
    intro h
    have := congrArg re h
    rw [add_re, one_re, zero_re] at this
    linarith
  rw [show u + u ^ 2 = u * (1 + u) by ring]
  field_simp
  ring

/-- A nonempty backward invariant part of the right half-plane
for z ↦ z + z² meets every sufficiently narrow positive cone
arbitrarily near zero. -/
theorem exists_near_zero_in_cone_of_preimages {S : Set ℂ}
    (hs : ∃ z ∈ S, 0 < z.re)
    (hp : ∀ z, z + z ^ 2 ∈ S → z ∈ S)
    {ε D : ℝ} (hε : 0 < ε) (hD : 0 < D) :
    ∃ z ∈ S, ‖z‖ < ε ∧ D * |z.im| < z.re := by
  obtain ⟨z₀, hz₀, h₀⟩ := hs
  let A := Inv.inv '' {z ∈ S | 0 < z.re ∧ ‖z‖ ≤ ‖z₀‖}
  have ha : A.Nonempty := ⟨_, z₀, ⟨hz₀, h₀, le_rfl⟩, rfl⟩
  let δ := 1 / (1 + ‖z₀‖) ^ 2
  have hd : 0 < δ := by unfold δ; positivity
  have step : ∀ η > (0 : ℝ), ∃ B : ℝ, ∀ z ∈ A, ∃ w ∈ A, z.re + δ ≤ w.re ∧
      (B < w.re → |w.im - z.im| ≤ η) := by
    intro η hη
    refine ⟨η⁻¹, ?_⟩
    rintro _ ⟨z, ⟨hz, hr, hb⟩, rfl⟩
    obtain ⟨u, hu, rfl⟩ := exists_right_preimage_add_sq hr
    have hm : 1 ≤ (1 + u).re := by rw [add_re, one_re]; exact le_add_of_nonneg_right hu.le
    have hn := hm.trans (re_le_norm _)
    have hsq : 1 ≤ normSq (1 + u) := one_le_normSq_iff.mpr hn
    have hle : ‖u‖ ≤ ‖z₀‖ := by
      rw [show u + u ^ 2 = u * (1 + u) by ring, norm_mul] at hb
      exact (le_mul_of_one_le_right (norm_nonneg _) hn).trans hb
    refine ⟨u⁻¹, ⟨u, ⟨hp _ hz, hu, hle⟩, rfl⟩, ?_, ?_⟩
    · rw [add_comm, ← le_sub_iff_add_le, ← sub_re, inv_sub_inv_add_sq hu, inv_re]
      have h1 : ‖1 + u‖ ≤ 1 + ‖z₀‖ := by
        simpa using (norm_add_le (1 : ℂ) u).trans (add_le_add_right hle _)
      exact div_le_div₀ (zero_le_one.trans hm) hm (zero_lt_one.trans_le hsq)
        (by rw [normSq_eq_norm_sq]; gcongr)
    · intro hl
      rw [← sub_im, inv_sub_inv_add_sq hu, inv_im, abs_div, abs_neg,
        abs_of_pos (zero_lt_one.trans_le hsq), add_im, one_im, zero_add]
      have hu' : 0 < ‖u‖ := hu.trans_le (re_le_norm _)
      have he := hl.trans_le (re_le_norm _)
      rw [norm_inv] at he
      exact (div_le_self (abs_nonneg _) hsq).trans ((abs_im_le_norm _).trans
        ((inv_lt_inv₀ hη hu').mp he).le)
  obtain ⟨_, ⟨z, ⟨hz, hr, -⟩, rfl⟩, hn, hm⟩ :=
    exists_in_cone_of_horizontal_steps ha hd step ε⁻¹ hD
  have hz' := hr.trans_le (re_le_norm _)
  have h := hn.trans_le (re_le_norm _)
  rw [norm_inv] at h
  exact ⟨z, hz, (inv_lt_inv₀ hε hz').mp h,
    (inv_mem_real_cone_iff (norm_pos_iff.mp hz') D).mp hm⟩

end TopologyByExample
