/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticDynamics
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# A one-sided estimate at a parabolic fixed point

The map at the cusp parameter has derivative one at its fixed
point. Points which stay outside the open half disc for two
iterations approach this fixed point only from the right. The
estimate uses just the first two images.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric

namespace TopologyByExample

namespace QuadraticCusp

noncomputable section

/-- The quadratic at the cusp of the main cardioid. -/
abbrev f := quadraticMap (1 / 4)

/-- Points whose first three orbit elements avoid the open disc
of radius one half about zero. -/
def outer : Set ℂ :=
  {z | 1 / 2 ≤ ‖z‖ ∧ 1 / 2 ≤ ‖f z‖ ∧ 1 / 2 ≤ ‖f (f z)‖}

private def a (z : ℂ) := z.re - 1 / 2
private def r (z : ℂ) := ‖z - 1 / 2‖ ^ 2

private theorem add_eq (z : ℂ) : a z + r z = ‖z‖ ^ 2 - 1 / 4 := by
  unfold a r
  norm_num [Complex.sq_norm, Complex.normSq_apply, Complex.div_re, Complex.div_im]
  ring

private theorem a_map (z : ℂ) : a (f z) = a z + 2 * a z ^ 2 - r z := by
  change (z ^ 2 + 1 / 4).re - 1 / 2 = _
  unfold a r
  rw [pow_two z]
  norm_num [Complex.sq_norm, Complex.normSq_apply, Complex.div_re, Complex.div_im]
  ring

private theorem r_map (z : ℂ) : r (f z) = (1 + 2 * a z + r z) * r z := by
  have h : f z - 1 / 2 = (z + 1 / 2) * (z - 1 / 2) := by
    change z ^ 2 + 1 / 4 - 1 / 2 = _
    ring
  unfold r
  rw [h, norm_mul, mul_pow]
  congr 1
  unfold a
  norm_num [Complex.sq_norm, Complex.normSq_apply, Complex.div_re, Complex.div_im]
  ring

private theorem shift_le_sq (z : ℂ) (hz : 1 / 2 ≤ ‖z‖) (hf : 1 / 2 ≤ ‖f z‖)
    (ha : a z ≤ 0) : -a z ≤ r z ^ 2 := by
  have h₁ : 0 ≤ a z + r z := by rw [add_eq]; nlinarith
  have h₂ : 0 ≤ a (f z) + r (f z) := by rw [add_eq]; nlinarith
  rw [a_map, r_map] at h₂
  linarith only [h₂, mul_nonpos_of_nonpos_of_nonneg ha h₁]

private theorem shift_le_of_small (z : ℂ) (hz : z ∈ outer) (hr : r z < 1 / 4)
    (ha : a z ≤ 0) : r z = 0 := by
  have h₀ : 0 ≤ r z := sq_nonneg _
  have h₁ : 0 ≤ a z + r z := by rw [add_eq]; nlinarith [hz.1]
  have h₂ : a (f z) ≤ -r z := by
    rw [a_map]
    linarith only [mul_nonpos_of_nonpos_of_nonneg ha (show 0 ≤ 1 + 2 * a z by linarith)]
  have h₃ : r (f z) ≤ 2 * r z := by
    rw [r_map]
    exact mul_le_mul_of_nonneg_right (by linarith) h₀
  have h₄ := shift_le_sq (f z) hz.2.1 hz.2.2 (h₂.trans (neg_nonpos.mpr h₀))
  have h₅ := pow_le_pow_left₀ (show 0 ≤ r (f z) from sq_nonneg _) h₃ 2
  by_contra hn
  linarith only [h₂, h₄, h₅, mul_lt_mul_of_pos_right hr (lt_of_le_of_ne h₀ (Ne.symm hn))]

variable {z : ℂ}

/-- A point of the outer set near the fixed point either is that point
or has real part strictly greater than one half. -/
theorem eq_or_lt_re (hz : z ∈ outer) (hr : ‖z - 1 / 2‖ < 1 / 2) :
    z = 1 / 2 ∨ 1 / 2 < z.re := by
  refine or_iff_not_imp_right.mpr fun h ↦ ?_
  have he := shift_le_of_small z hz (by unfold r; nlinarith [norm_nonneg (z - 1 / 2)])
    (sub_nonpos.mpr (le_of_not_gt h))
  simpa [r, sub_eq_zero] using he

/-- The outer set is invariant under change of sign. -/
theorem neg_mem (hz : z ∈ outer) : -z ∈ outer := by
  have he : f (-z) = f z := by
    change (-z) ^ 2 + 1 / 4 = z ^ 2 + 1 / 4
    rw [neg_sq]
  simpa only [outer, mem_ofPred_eq, he, norm_neg] using
    (show 1 / 2 ≤ ‖z‖ ∧ 1 / 2 ≤ ‖f z‖ ∧ 1 / 2 ≤ ‖f (f z)‖ from hz)

private theorem eq_half (hz : z ∈ outer) (hn : ‖z‖ = 1 / 2) (hr : 0 ≤ z.re) :
    z = 1 / 2 := by
  have h : a z + r z = 0 := by rw [add_eq, hn]; norm_num
  have h₀ : 0 ≤ r z := sq_nonneg _
  have h₁ := shift_le_sq z hz.1 hz.2.1 (by linarith)
  have h₂ : r z ≤ 1 / 2 := by unfold a at h; linarith
  have h₃ : r z = 0 := by nlinarith
  simpa [r, sub_eq_zero] using h₃

/-- Equality in the minimum modulus bound singles out the fixed point
and its other preimage. -/
theorem eq_or_eq_neg_of_norm (hz : z ∈ outer) (hn : ‖z‖ = 1 / 2) :
    z = 1 / 2 ∨ z = -(1 / 2) := by
  rcases le_total 0 z.re with h | h
  · exact Or.inl (eq_half hz hn h)
  right
  rw [← neg_eq_iff_eq_neg]
  exact eq_half (neg_mem hz) (by rwa [norm_neg]) (by simpa using h)

end

end QuadraticCusp

end TopologyByExample
