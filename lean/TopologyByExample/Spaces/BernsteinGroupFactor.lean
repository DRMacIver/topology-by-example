/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinGroupBounds
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# An analytic factor vanishing at one prescribed real input

The factor 1 - 1/(1 + x²) has a bounded derivative on the line and
a bounded extension on a strip. Translate it to prescribe its zero.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinGroup

/-- The basic real factor. -/
noncomputable def kernel (x : ℝ) : ℝ := 1 - (1 + x ^ 2)⁻¹

theorem kernel_eq_zero {x : ℝ} : kernel x = 0 ↔ x = 0 := by
  rw [kernel, sub_eq_zero, eq_comm, inv_eq_one]
  simp

private theorem abs_le_quadratic (x : ℝ) : |x| ≤ 1 + x ^ 2 := by
  rw [abs_le]
  constructor <;> nlinarith [sq_nonneg (x - 1), sq_nonneg (x + 1)]

theorem kernel_lip (x y : ℝ) : |kernel x - kernel y| ≤ 3 * |x - y| := by
  have hx : 1 ≤ 1 + x ^ 2 := le_add_of_nonneg_right (sq_nonneg _)
  have hy : 1 ≤ 1 + y ^ 2 := le_add_of_nonneg_right (sq_nonneg _)
  have h : kernel x - kernel y = (x - y) * (x + y) / ((1 + x ^ 2) * (1 + y ^ 2)) := by
    unfold kernel
    field_simp
    ring
  have hx' := (abs_le_quadratic x).trans (le_mul_of_one_le_right (by positivity) hy)
  have hy' := (abs_le_quadratic y).trans (le_mul_of_one_le_left (by positivity) hx)
  have hb : |x + y| ≤ 3 * ((1 + x ^ 2) * (1 + y ^ 2)) :=
    (abs_add_le x y).trans (by linarith [abs_nonneg x])
  rw [h, abs_div, abs_mul, abs_of_pos (show 0 < (1 + x ^ 2) * (1 + y ^ 2) by positivity),
    div_le_iff₀ (by positivity)]
  exact (mul_le_mul_of_nonneg_left hb (abs_nonneg _)).trans_eq (by ring)

private theorem away (a : ℝ) {z : ℂ} (hz : z ∈ strip) :
    (1 / 2 : ℝ) ≤ ‖1 + (z - a) ^ 2‖ := by
  apply le_trans _ (Complex.abs_re_le_norm _)
  apply le_trans _ (le_abs_self _)
  change |z.im| < 1 / 2 at hz
  obtain ⟨hl, hr⟩ := abs_lt.mp hz
  simp only [sq, Complex.add_re, Complex.one_re, Complex.mul_re, Complex.sub_re,
    Complex.sub_im, Complex.ofReal_re, Complex.ofReal_im, sub_zero]
  nlinarith [sq_nonneg (z.re - a)]

theorem bound_factor (a : ℝ) : Bound 3 (fun x ↦ kernel (x - a)) where
  lip x y := by
    simpa only [sub_sub_sub_cancel_right] using kernel_lip (x - a) (y - a)
  extends_to := by
    let D (z : ℂ) := 1 + (z - a) ^ 2
    have hb (z : ℂ) (hz : z ∈ strip) : 0 < ‖D z‖ :=
      lt_of_lt_of_le (by norm_num) (away a hz)
    have hd : DifferentiableOn ℂ D strip := by
      simp only [D, sq]
      have ht : DifferentiableOn ℂ (fun z : ℂ ↦ z - a) strip :=
        differentiableOn_id.sub (differentiableOn_const _)
      exact (differentiableOn_const _).add (ht.mul ht)
    refine ⟨fun z ↦ 1 - (D z)⁻¹,
      (differentiableOn_const _).sub (hd.inv (fun z hz ↦ norm_pos_iff.mp (hb z hz))), ?_, ?_⟩
    · intro x
      simp [D, kernel]
    · intro z hz
      have hu : ‖D z‖⁻¹ ≤ 2 := by
        rw [inv_eq_one_div, div_le_iff₀ (hb z hz)]
        change 1 ≤ 2 * ‖1 + (z - a) ^ 2‖
        linarith [away a hz]
      refine (norm_sub_le (1 : ℂ) (D z)⁻¹).trans ?_
      rw [norm_one, norm_inv]
      linarith

end TopologyByExample.BernsteinGroup
