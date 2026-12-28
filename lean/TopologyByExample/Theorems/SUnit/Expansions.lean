/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SUnit.Coefficients
import Mathlib.Tactic.Ring

/-!
# The two expansions of the auxiliary polynomial

The first is an ordinary polynomial in x. In the second every term
contains a power of 1 − x with exponent at least m − n.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

noncomputable section

open PowerSeries Finset

namespace TopologyByExample.UnitEquation

variable {R : Type*} [CommRing R]

private theorem first_expansion (m c n : ℕ) (x : R) :
    coeff n (((C (-x) * (1 - X) + 1) ^ m : PowerSeries R) * (invOneSubPow R c).val) =
      ∑ i ∈ range (m + 1), (binCoeff m c n i : R) * x ^ i := by
  rw [add_pow, sum_mul, map_sum]
  refine sum_congr rfl fun i _ ↦ ?_
  rw [one_pow, mul_one, mul_pow, ← map_pow, mul_right_comm _ (m.choose i : PowerSeries R),
    coeff_mul_natCast, mul_assoc, coeff_C_mul, coeff_shift, binCoeff]
  push_cast
  rw [neg_eq_neg_one_mul, mul_pow]
  ring

private theorem second_expansion (m c n : ℕ) (x : R) (hn : n ≤ m) :
    coeff n (((C x * X + C (1 - x)) ^ m : PowerSeries R) * (invOneSubPow R c).val) =
      ∑ i ∈ range (n + 1), (m.choose i : R) * x ^ i * (1 - x) ^ (m - i) *
        (shiftCoeff c 0 (n - i) : R) := by
  rw [add_pow, sum_mul, map_sum]
  have term (i : ℕ) :
      coeff n ((C x * X) ^ i * C (1 - x) ^ (m - i) * (m.choose i : PowerSeries R) *
        (invOneSubPow R c).val) =
      x ^ i * (if i ≤ n then coeff (n - i) (invOneSubPow R c).val else 0) *
        (1 - x) ^ (m - i) * m.choose i := by
    rw [mul_pow, ← map_pow, ← map_pow, mul_right_comm _ (m.choose i : PowerSeries R),
      mul_right_comm _ (C _), coeff_mul_natCast, coeff_mul_C, mul_assoc (C _),
      coeff_C_mul, coeff_X_pow_mul']
  simp_rw [term]
  rw [← sum_subset (s₁ := range (n + 1)) (range_mono (Nat.succ_le_succ hn)) (by
    intro i _ hi
    have h : ¬i ≤ n := by simpa using hi
    simp [h])]
  refine sum_congr rfl fun i hi ↦ ?_
  have hs := coeff_shift (R := R) c 0 (n - i)
  rw [pow_zero, one_mul] at hs
  rw [ite_eq_left (Nat.le_of_lt_succ (mem_range.1 hi)), hs]
  ring

/-- A binomial identity in an arbitrary commutative ring. -/
theorem expansions (m c n : ℕ) (x : R) (hn : n ≤ m) :
    ∑ i ∈ range (m + 1), (binCoeff m c n i : R) * x ^ i =
      ∑ i ∈ range (n + 1), (m.choose i : R) * x ^ i * (1 - x) ^ (m - i) *
        (shiftCoeff c 0 (n - i) : R) := by
  rw [← first_expansion, ← second_expansion m c n x hn]
  have he : (C (-x) * (1 - X) + 1 : PowerSeries R) = C x * X + C (1 - x) := by
    rw [map_neg, map_sub, map_one]
    ring
  rw [he]

end TopologyByExample.UnitEquation

end
