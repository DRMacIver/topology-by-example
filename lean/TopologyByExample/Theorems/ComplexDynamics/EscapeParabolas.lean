/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.MarkedParameters
public import TopologyByExample.Theorems.PlaneTopology.TwoPunctures
import TopologyByExample.Theorems.RepellingCycles

/-!
# Quadratic pairs with a prescribed sum of consecutive iterates

The equation `z + f c z = p` gives a parabola in the space of pairs. Exactly two of
these parabolas consist entirely of bounded pairs, by preperiodicity of the marked point.
On every other parabola the third iterate grows quadratically with the marked point.
We give a continuous radius beyond which all pairs escape.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Function Set

namespace TopologyByExample

/-- An explicit root bound for a quadratic subject to a linear error. -/
theorem norm_le_of_quadratic_bound {K : Type*} [NormedDivisionRing K] {a b d z : K} {C : ℝ}
    (ha : a ≠ 0) (hz : 1 ≤ ‖z‖) (h : ‖a * z ^ 2 + b * z + d‖ ≤ C * ‖z‖) :
    ‖z‖ ≤ (C + ‖b‖ + ‖d‖) / ‖a‖ := by
  apply (le_div_iff₀ (norm_pos_iff.mpr ha)).mpr
  apply le_of_mul_le_mul_right _ (zero_lt_one.trans_le hz)
  have h₁ := norm_sub_le (a * z ^ 2 + b * z + d) d
  have h₂ := norm_sub_le (a * z ^ 2 + b * z) (b * z)
  rw [add_sub_cancel_right] at h₁
  rw [add_sub_cancel_right, norm_mul, norm_mul, norm_pow] at h₂
  linarith [mul_le_mul_of_nonneg_left hz (norm_nonneg d)]

/-- A vanishing sum of consecutive terms forces the second term to be fixed. -/
theorem mem_filledJuliaSet_of_sum_eq_zero {c z : ℂ} (h : z + quadraticMap c z = 0) :
    z ∈ filledJuliaSet c := by
  rw [← quadraticMap_mem_filledJuliaSet_iff]
  refine mem_boundedOrbitSet_of_periodic (p := 1) (by decide) ?_
  change (quadraticMap c z) ^ 2 + c = z ^ 2 + c
  rw [eq_neg_of_add_eq_zero_left ((add_comm _ _).trans h), neg_sq]

/-- If the sum is minus one the orbit has period dividing two. -/
theorem mem_filledJuliaSet_of_sum_eq_neg_one {c z : ℂ} (h : z + quadraticMap c z = -1) :
    z ∈ filledJuliaSet c := by
  refine mem_boundedOrbitSet_of_periodic (p := 2) (by decide) ?_
  change (z ^ 2 + c) ^ 2 + c = z
  change z + (z ^ 2 + c) = -1 at h
  linear_combination (z ^ 2 + c - z) * h

/-- Consecutive terms of every escaping orbit give a point of the twice-punctured plane. -/
theorem sum_mem_twoPunctures {c z : ℂ} (hz : z ∉ filledJuliaSet c) :
    z + quadraticMap c z ∈ TwoPunctures.region :=
  ⟨fun h ↦ hz (mem_filledJuliaSet_of_sum_eq_zero h),
    fun h ↦ hz (mem_filledJuliaSet_of_sum_eq_neg_one h)⟩

namespace EscapeParabola

/-- The parameter determined by a sum and the first term. -/
def parameter (p z : ℂ) : ℂ := p - z ^ 2 - z

/-- A point on the parabola has the stated sum. -/
theorem sum_eq (p z : ℂ) : z + quadraticMap (parameter p z) z = p := by
  change z + (z ^ 2 + (p - z ^ 2 - z)) = p
  ring

/-- Leading coefficient of the third iterate restricted to the parabola. -/
def leading (p : ℂ) : ℂ := 4 * p * (p + 1)

/-- Linear coefficient of the third iterate. -/
def linear (p : ℂ) : ℂ := -(2 * p * (p + 1) * (2 * p + 1) + 1)

/-- Constant coefficient of the third iterate. -/
def constant (p : ℂ) : ℂ := (p * (p + 1)) ^ 2 + p

/-- The third iterate exhibits the exceptional sums in its leading term. -/
theorem third_iterate (p z : ℂ) :
    (quadraticMap (parameter p z))^[3] z = leading p * z ^ 2 + linear p * z + constant p := by
  change ((z ^ 2 + parameter p z) ^ 2 + parameter p z) ^ 2 + parameter p z = _
  unfold parameter leading linear constant
  ring

/-- The quadratic term survives precisely off the two punctures. -/
theorem leading_ne_zero_iff {p : ℂ} : leading p ≠ 0 ↔ p ∈ TwoPunctures.region := by
  rw [TwoPunctures.mem_iff, leading, mul_ne_zero_iff, mul_ne_zero_iff,
    ← sub_neg_eq_add p 1, sub_ne_zero]
  simp

/-- A bound for the radius at which the next sum may have norm at most one. -/
def firstLimit (p : ℂ) : ℝ := (1 + ‖p * (p + 2)‖) / ‖2 * (p + 1)‖

/-- A bound for the radius at which the third term may still be small. -/
def thirdLimit (p : ℂ) : ℝ := (8 + ‖linear p‖ + ‖constant p‖) / ‖leading p‖

/-- A radius outside which all points escape when the sum is nonexceptional.
The additional margins ensure that no later sum is in the unit disc. -/
def radius (p : ℂ) : ℝ := 2 + max (max ‖p‖ (firstLimit p)) (thirdLimit p)

/-- The radius dominates the size of the prescribed sum. -/
theorem lt_radius (p : ℂ) : ‖p‖ < radius p :=
  lt_add_of_pos_of_le two_pos (le_max_of_le_left (le_max_left _ _))

/-- It is positive for every input. -/
theorem radius_pos (p : ℂ) : 0 < radius p := (norm_nonneg _).trans_lt (lt_radius _)

/-- The radius varies continuously on the twice-punctured plane. -/
theorem continuous_radius :
    Continuous (fun p : TwoPunctures.Space ↦ radius p.val) := by
  have hl (p : TwoPunctures.Space) : ‖leading p.val‖ ≠ 0 :=
    norm_ne_zero_iff.mpr (leading_ne_zero_iff.mpr p.property)
  have hm (p : TwoPunctures.Space) : ‖2 * (p.val + 1)‖ ≠ 0 :=
    norm_ne_zero_iff.mpr (mul_ne_zero two_ne_zero (by
      rw [← sub_neg_eq_add p.val 1, sub_ne_zero]
      exact p.property.2))
  unfold radius firstLimit thirdLimit
  refine continuous_const.add ((Continuous.max (by fun_prop)
    (Continuous.div (by fun_prop) (by fun_prop) hm)).max ?_)
  apply Continuous.div _ _ hl <;> simp only [leading, linear, constant] <;> fun_prop

/-- Outside the disc the third iterate already has norm more than
eight times the initial norm. -/
theorem third_large {p z : ℂ} (hp : p ∈ TwoPunctures.region) (hz : radius p ≤ ‖z‖) :
    8 * ‖z‖ < ‖(quadraticMap (parameter p z))^[3] z‖ := by
  have h₁ : 1 ≤ ‖z‖ := one_le_two.trans (le_trans (le_add_of_nonneg_right
    (le_max_of_le_left (le_max_of_le_left (norm_nonneg _)))) hz)
  rw [third_iterate]
  by_contra! h
  have h₂ : ‖z‖ ≤ thirdLimit p :=
    norm_le_of_quadratic_bound (leading_ne_zero_iff.mpr hp) h₁ h
  exact (lt_add_of_pos_of_le two_pos (le_max_right _ _)
    : thirdLimit p < radius p).not_ge (hz.trans h₂)

/-- Escape is uniform on the whole exterior of the indicated disc. -/
theorem escapes {p z : ℂ} (hp : p ∈ TwoPunctures.region) (hz : radius p ≤ ‖z‖) :
    z ∉ filledJuliaSet (parameter p z) := by
  intro h
  have hb := mem_markedMandelbrotSet_iff_forall.mp
    (show parameter p z ∈ markedMandelbrotSet z from h) 3
  have h₁ : 2 ≤ ‖z‖ := le_trans (le_add_of_nonneg_right
    (le_max_of_le_left (le_max_of_le_left (norm_nonneg _)))) hz
  exact (third_large hp hz).not_ge (hb.trans (max_le (by linarith) (by linarith)))

/-- Past the radius on the positive real ray the parameter lies strictly
to the left of the imaginary axis. -/
theorem parameter_re_neg (p : ℂ) : (parameter p (radius p)).re < 0 := by
  simp only [parameter, Complex.sub_re, ← Complex.ofReal_pow, Complex.ofReal_re]
  linarith [Complex.re_le_norm p, lt_radius p, sq_nonneg (radius p)]

/-- The positive ray gives a continuous choice of escaping pair. -/
theorem continuous_parameter_radius :
    Continuous fun p : TwoPunctures.Space ↦ parameter p.val (radius p.val) := by
  unfold parameter
  have h := Complex.continuous_ofReal.comp continuous_radius
  exact (continuous_subtypeVal.sub (h.pow 2)).sub h

end EscapeParabola

end TopologyByExample
