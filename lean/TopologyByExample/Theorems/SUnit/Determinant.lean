/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SUnit.Polynomials
import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Algebra.Polynomial.Degree.Domain
import Mathlib.Tactic.Ring

/-!
# Nonvanishing of a simultaneous approximation

The determinant for c = n and c = n + 1 has degree 4n. Its zeros at
zero and one already account for the full degree. This argument over
the integers works over every field of characteristic zero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

noncomputable section

open Polynomial

namespace TopologyByExample.UnitEquation

/-- Determinant of the two pairs of approximating polynomials. -/
def det (n : ℕ) : ℤ[X] :=
  poly n n * low n (n + 1) - poly n (n + 1) * low n n

/-- The determinant attains the degree bound. -/
theorem degree_det {n : ℕ} (hn : 0 < n) : (det n).natDegree = 3 * n + n := by
  have hp (c : ℕ) : (poly n c).natDegree ≤ 3 * n := block_degree _ _ _
  have hl (c : ℕ) : (low n c).natDegree ≤ n := block_degree _ _ _
  refine natDegree_eq_of_le_of_coeff_ne_zero ?_ ?_
  · exact (natDegree_sub_le _ _).trans (max_le
      (natDegree_mul_le.trans (Nat.add_le_add (hp _) (hl _)))
      (natDegree_mul_le.trans (Nat.add_le_add (hp _) (hl _))))
  rw [det, coeff_sub, coeff_mul_add_eq_of_natDegree_le (hp _) (hl _),
    coeff_mul_add_eq_of_natDegree_le (hp _) (hl _)]
  have hz : (low n n).coeff n = 0 := by
    simp [low, coeff_block, binCoeff_eq_zero (3 * n) (le_refl n) (lt_add_of_pos_right n hn)]
  rw [hz, mul_zero, sub_zero]
  refine mul_ne_zero ?_ ?_
  · have hpos := Nat.choose_pos (show n ≤ 3 * n - n by omega)
    have hx : ¬ 3 * n < n := by omega
    simp [poly, coeff_block, binCoeff, shiftCoeff, hx, hpos.ne']
  · have hpos := Nat.choose_pos (show n ≤ 3 * n by omega)
    simp [low, coeff_block, binCoeff, shiftCoeff, hpos.ne']

/-- The two divisibilities account for every zero. -/
theorem dvd_det (n : ℕ) : (X : ℤ[X]) ^ (2 * n) * (1 - X) ^ (2 * n) ∣ det n := by
  have h : IsCoprime (X : ℤ[X]) (1 - X) := ⟨1, 1, by ring⟩
  refine h.pow.mul_dvd ?_ (dvd_sub
    (dvd_mul_of_dvd_left (sub_pow_dvd_poly _ _) _)
    (dvd_mul_of_dvd_left (sub_pow_dvd_poly _ _) _))
  have he : det n = high n n * low n (n + 1) - high n (n + 1) * low n n := by
    unfold det high
    ring
  rw [he]
  exact dvd_sub (dvd_mul_of_dvd_left (X_pow_dvd_high le_rfl (Nat.le_succ n)) _)
    (dvd_mul_of_dvd_left (X_pow_dvd_high (Nat.le_succ n) le_rfl) _)

/-- The determinant is a nonzero integer times the product of the two powers. -/
theorem det_formula {n : ℕ} (hn : 0 < n) :
    ∃ a : ℤ, a ≠ 0 ∧ det n = X ^ (2 * n) * (1 - X) ^ (2 * n) * C a := by
  obtain ⟨Q, he⟩ := dvd_det n
  have hdeg := degree_det hn
  have hd : det n ≠ 0 := by
    intro e
    rw [e, natDegree_zero] at hdeg
    omega
  rw [he] at hd hdeg
  have hu : (1 - X : ℤ[X]).natDegree = 1 := by
    rw [← natDegree_neg, neg_sub, ← C_1, natDegree_X_sub_C]
  have hQ : Q.natDegree = 0 := by
    rw [natDegree_mul (left_ne_zero_of_mul hd) (right_ne_zero_of_mul hd),
      natDegree_mul (left_ne_zero_of_mul (left_ne_zero_of_mul hd))
        (right_ne_zero_of_mul (left_ne_zero_of_mul hd)), natDegree_pow, natDegree_pow,
      natDegree_X, hu] at hdeg
    omega
  have hc := eq_C_of_natDegree_eq_zero hQ
  refine ⟨Q.coeff 0, fun e ↦ right_ne_zero_of_mul hd ?_, ?_⟩
  · simpa [e] using hc
  · exact he.trans (congrArg _ hc)

variable {K : Type*} [Field K] [CharZero K]

/-- At least one of the two forms is nonzero, irrespective of the second argument. -/
theorem exists_nonzero_form {n : ℕ} (hn : 0 < n) (x y : K) (hx : x ≠ 0)
    (hx' : 1 - x ≠ 0) :
    ∃ c : ℕ, n ≤ c ∧ c ≤ n + 1 ∧
      aeval x (high n c) + aeval x (low n c) * y ≠ 0 := by
  obtain ⟨a, ha, hd⟩ := det_formula hn
  have hne : aeval x (det n) ≠ 0 := by
    rw [hd, map_mul, map_mul, map_pow, map_pow, map_sub, map_one, aeval_X, aeval_C]
    exact mul_ne_zero (mul_ne_zero (pow_ne_zero _ hx) (pow_ne_zero _ hx'))
      (by simpa using ha)
  by_contra! h
  have h₁ := h n le_rfl (Nat.le_succ n)
  have h₂ := h (n + 1) (Nat.le_succ n) le_rfl
  have e : det n = high n n * low n (n + 1) - high n (n + 1) * low n n := by
    unfold det high
    ring
  apply hne
  rw [e, map_sub, map_mul, map_mul, eq_neg_of_add_eq_zero_left h₁,
    eq_neg_of_add_eq_zero_left h₂]
  ring

end TopologyByExample.UnitEquation

end
