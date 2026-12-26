/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.RingTheory.PowerSeries.WellKnown
public import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Data.Nat.Choose.Bounds
import Mathlib.Tactic.Ring

/-!
# Two binomial expansions for the unit equation

We extract the coefficient of Zⁿ in (1 − x + xZ)ᵐ / (1 − Z)ᶜ.
Expanding first in x gives a gap of n consecutive zero coefficients.
Expanding first in Z gives a high order of vanishing at x = 1.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

noncomputable section

open PowerSeries Finset

namespace TopologyByExample.UnitEquation

/-- The coefficient of Zⁿ in (1 − Z)^(i − c), including negative exponents. -/
def shiftCoeff (c i n : ℕ) : ℤ :=
  if i < c then ((c - i - 1 + n).choose (c - i - 1) : ℤ)
  else (-1) ^ n * ((i - c).choose n : ℤ)

/-- Coefficient of xⁱ in the approximation polynomial. -/
def binCoeff (m c n i : ℕ) : ℤ :=
  (-1) ^ i * m.choose i * shiftCoeff c i n

/-- The missing coefficients in the first expansion. -/
theorem binCoeff_eq_zero {c i n : ℕ} (m : ℕ) (h : c ≤ i) (hi : i < c + n) :
    binCoeff m c n i = 0 := by
  simp [binCoeff, shiftCoeff, h.not_gt, Nat.choose_eq_zero_of_lt
    (show i - c < n by omega)]

variable {R : Type*} [CommRing R]

private theorem coeff_one_sub_pow (i n : ℕ) :
    coeff n ((1 - X : PowerSeries R) ^ i) = (-1 : R) ^ n * i.choose n := by
  rw [sub_eq_add_neg, add_comm, show -(X : PowerSeries R) = C (-1) * X by simp, add_pow,
    map_sum]
  by_cases hn : n ≤ i
  · rw [sum_eq_single_of_mem n (mem_range.2 (Nat.lt_succ_of_le hn))]
    · simp only [one_pow, mul_one, mul_pow, ← map_pow, coeff_mul_natCast, coeff_C_mul,
        coeff_X_pow, ↓reduceIte]
    · intro j _ hj
      simp only [one_pow, mul_one, mul_pow, ← map_pow, coeff_mul_natCast, coeff_C_mul,
        coeff_X_pow, ite_eq_right (Ne.symm hj), mul_zero, zero_mul]
  · rw [Nat.choose_eq_zero_of_lt (lt_of_not_ge hn), Nat.cast_zero, mul_zero]
    refine sum_eq_zero fun j hj ↦ ?_
    have hne : n ≠ j := ne_of_gt ((Nat.le_of_lt_succ (mem_range.1 hj)).trans_lt (lt_of_not_ge hn))
    simp only [one_pow, mul_one, mul_pow, ← map_pow, coeff_mul_natCast, coeff_C_mul,
      coeff_X_pow, ite_eq_right hne, mul_zero, zero_mul]

/-- The coefficient formula follows by cancelling the common factor between
the numerator and denominator as formal power series. -/
theorem coeff_shift (c i n : ℕ) :
    coeff n ((1 - X : PowerSeries R) ^ i * (invOneSubPow R c).val) =
      (shiftCoeff c i n : R) := by
  unfold shiftCoeff
  split_ifs with h
  · have he := one_sub_pow_mul_invOneSubPow_val_add_eq_invOneSubPow_val R (c - i) i
    rw [Nat.sub_add_cancel h.le] at he
    rw [he, invOneSubPow_val_eq_mk_sub_one_add_choose_of_pos _ _ (by omega), coeff_mk]
    simp
  · have he := one_sub_pow_add_mul_invOneSubPow_val_eq_one_sub_pow R (i - c) c
    rw [Nat.sub_add_cancel (by omega)] at he
    rw [he, coeff_one_sub_pow]
    simp

end TopologyByExample.UnitEquation

end
