/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SUnit.Expansions
public import Mathlib.Algebra.Polynomial.Div
import Mathlib.Algebra.BigOperators.Intervals

/-!
# The auxiliary polynomials and their vanishing orders

The missing middle coefficients imply divisibility of the high part by
x^(2n). The other expansion gives divisibility of the whole polynomial
by (1−x)^(2n).

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

noncomputable section

open Polynomial Finset

namespace TopologyByExample.UnitEquation

/-- The polynomial from the first expansion, through degree k. -/
def block (n c k : ℕ) : ℤ[X] :=
  ∑ i ∈ range (k + 1), C (binCoeff (3 * n) c n i) * X ^ i

/-- The full polynomial. -/
def poly (n c : ℕ) : ℤ[X] := block n c (3 * n)

/-- The terms of degree at most n. -/
def low (n c : ℕ) : ℤ[X] := block n c n

/-- The terms of degree above n. -/
def high (n c : ℕ) : ℤ[X] := poly n c - low n c

/-- Direct evaluation of a block. -/
theorem block_aeval {R : Type*} [CommRing R] (n c k : ℕ) (x : R) :
    aeval x (block n c k) = ∑ i ∈ range (k + 1), (binCoeff (3 * n) c n i : R) * x ^ i := by
  simp [block]

/-- The coefficient in a block, with zero padding. -/
theorem coeff_block (n c k i : ℕ) :
    (block n c k).coeff i = if i ≤ k then binCoeff (3 * n) c n i else 0 := by
  simp only [block, finsetSum_coeff, coeff_C_mul_X_pow]
  simp [sum_ite_eq]

/-- The truncation index bounds the degree. -/
theorem block_degree (n c k : ℕ) : (block n c k).natDegree ≤ k :=
  natDegree_le_iff_coeff_eq_zero.2 fun i hi ↦ by simp [coeff_block, hi.not_ge]

/-- Both choices of c leave every coefficient strictly between n and 2n zero. -/
theorem X_pow_dvd_high {n c : ℕ} (hc : n ≤ c) (hc' : c ≤ n + 1) :
    X ^ (2 * n) ∣ high n c := by
  rw [X_pow_dvd_iff]
  intro i hi
  rw [high, coeff_sub, poly, low, coeff_block, coeff_block]
  by_cases h : i ≤ n
  · simp [h, show i ≤ 3 * n by omega]
  · simp [binCoeff_eq_zero (3 * n) (show c ≤ i by omega) (show i < c + n by omega)]

/-- The second expansion vanishes at 1 to order at least 2n. -/
theorem sub_pow_dvd_poly (n c : ℕ) : (1 - X) ^ (2 * n) ∣ poly n c := by
  have he : poly n c =
      ∑ i ∈ range (n + 1), ((3 * n).choose i : ℤ[X]) * X ^ i * (1 - X) ^ (3 * n - i) *
        (shiftCoeff c 0 (n - i) : ℤ[X]) := by
    rw [← expansions _ _ _ _ (by omega)]
    simp only [poly, block, ← C_eq_intCast, Int.cast_id]
  rw [he]
  refine Finset.dvd_sum fun i hi ↦ dvd_mul_of_dvd_left (dvd_mul_of_dvd_right ?_ _) _
  have hi' := mem_range.1 hi
  exact pow_dvd_pow _ (by omega)

/-- Evaluation formula for the high block, skipping the missing coefficients. -/
theorem high_aeval {R : Type*} [CommRing R] {n c : ℕ} (hn : 0 < n) (hc : n ≤ c)
    (hc' : c ≤ n + 1) (x : R) : aeval x (high n c) =
      ∑ i ∈ Ico (2 * n) (3 * n + 1), (binCoeff (3 * n) c n i : R) * x ^ i := by
  rw [high, map_sub, poly, low, block_aeval, block_aeval, ← sum_Ico_eq_sub _ (by omega)]
  refine (sum_subset ?_ ?_).symm
  · exact Ico_subset_Ico (by omega) le_rfl
  · intro i hi hnot
    simp only [mem_Ico, not_and] at hi hnot
    have hit : i < 2 * n := lt_of_not_ge fun h ↦ hnot h hi.2
    simp [binCoeff_eq_zero (3 * n) (show c ≤ i by omega) (show i < c + n by omega)]

end TopologyByExample.UnitEquation

end
