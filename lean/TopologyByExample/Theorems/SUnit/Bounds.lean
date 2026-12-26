/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SUnit.Polynomials
public import TopologyByExample.Theorems.SUnit.Local
import Mathlib.Data.Nat.Choose.Bounds
import Mathlib.Tactic.GCongr

/-!
# Bounds on the three auxiliary polynomials

The coefficients in either expansion are bounded by the product of two
binomial coefficients with upper indices at most 3n. In the expansion
at 1 the monomials of degree n use both x and 1 − x.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

noncomputable section

open Polynomial Finset

namespace TopologyByExample.UnitEquation

variable {K : Type*} [Field K] (v : AbsoluteValue K ℝ)

theorem scale_one (x : K) : 1 ≤ scale v x := le_max_left ..

theorem scale_pos (x : K) : 0 < scale v x := zero_lt_one.trans_le (scale_one v x)

theorem scale_left (x : K) : v x ≤ scale v x :=
  (le_max_left _ _).trans (le_max_right _ _)

theorem scale_right (x : K) : v (1 - x) ≤ scale v x :=
  (le_max_right _ _).trans (le_max_right _ _)

private theorem bound_nat (m : ℕ) : v (m : K) ≤ (m : ℝ) := by
  induction m with
  | zero => simp
  | succ m ih =>
    push_cast
    exact (v.add_le _ _).trans (add_le_add ih (le_of_eq (map_one v)))

private theorem bound_choose {n m : ℕ} (hm : m ≤ 3 * n) (k : ℕ) :
    v (m.choose k : K) ≤ (2 : ℝ) ^ (3 * n) := by
  apply (bound_nat v _).trans
  exact_mod_cast (Nat.choose_le_two_pow m k).trans (Nat.pow_le_pow_right (by decide) hm)

private theorem bound_shift {n c i j : ℕ} (hc : c ≤ n + 1) (hi : i ≤ 3 * n) (hj : j ≤ n) :
    v (shiftCoeff c i j : K) ≤ (2 : ℝ) ^ (3 * n) := by
  unfold shiftCoeff
  split
  · rw [Int.cast_natCast]
    exact bound_choose v (by omega) _
  · simp only [Int.cast_mul, Int.cast_pow, Int.cast_neg, Int.cast_one, Int.cast_natCast,
      map_mul, map_pow, v.map_neg, map_one, one_pow, one_mul]
    exact bound_choose v (by omega) _

private theorem bound_bin {n c i : ℕ} (hc : c ≤ n + 1) (hi : i ≤ 3 * n) :
    v (binCoeff (3 * n) c n i : K) ≤ (2 : ℝ) ^ (6 * n) := by
  simp only [binCoeff, Int.cast_mul, Int.cast_pow, Int.cast_neg, Int.cast_one, Int.cast_natCast,
    map_mul, map_pow, v.map_neg, map_one, one_pow, one_mul]
  rw [show 6 * n = 3 * n + 3 * n by omega, pow_add]
  exact mul_le_mul (bound_choose v le_rfl _) (bound_shift v hc hi le_rfl)
    (v.nonneg _) (by positivity)

private theorem bound_sum {n : ℕ} {s : Finset ℕ} (hs : s.card ≤ n + 1)
    {f : ℕ → K} {B : ℝ} (hB : 0 ≤ B)
    (hf : ∀ i ∈ s, v (f i) ≤ (2 : ℝ) ^ (6 * n) * B) :
    v (∑ i ∈ s, f i) ≤ (2 : ℝ) ^ (8 * n) * B := by
  have hcard : (s.card : ℝ) ≤ (2 : ℝ) ^ (2 * n) := by
    exact_mod_cast hs.trans ((Nat.lt_two_pow_self (n := n)).trans_le
      (Nat.pow_le_pow_right (by decide) (show n ≤ 2 * n by omega)))
  calc
    _ ≤ ∑ i ∈ s, v (f i) := v.sum_le s f
    _ ≤ ∑ _i ∈ s, (2 : ℝ) ^ (6 * n) * B := sum_le_sum hf
    _ ≤ (2 : ℝ) ^ (2 * n) * ((2 : ℝ) ^ (6 * n) * B) := by
      rw [sum_const, nsmul_eq_mul]
      exact mul_le_mul_of_nonneg_right hcard (by positivity)
    _ = _ := by rw [← mul_assoc, ← pow_add, show 2 * n + 6 * n = 8 * n by omega]

variable {n c : ℕ}

/-- The low part has degree at most n. -/
theorem bound_low (hc' : c ≤ n + 1) (x : K) :
    v (aeval x (low n c)) ≤ (2 : ℝ) ^ (8 * n) * scale v x ^ n := by
  rw [low, block_aeval]
  refine bound_sum v (by simp) (pow_nonneg (scale_pos v x).le _) ?_
  intro i hi
  have hi' := mem_range.mp hi
  rw [map_mul, map_pow]
  refine mul_le_mul (bound_bin v hc' (by omega)) ?_ (pow_nonneg (v.nonneg _) _) (by positivity)
  exact (pow_le_pow_left₀ (v.nonneg _) (scale_left v x) i).trans
    (pow_le_pow_right₀ (scale_one v x) (by omega))

/-- The high part saves a power of the first coordinate. -/
theorem bound_high (hn : 0 < n) (hc : n ≤ c) (hc' : c ≤ n + 1) (x : K) :
    v (aeval x (high n c)) ≤ (2 : ℝ) ^ (8 * n) * (v x ^ (2 * n) * scale v x ^ n) := by
  rw [high_aeval hn hc hc']
  refine bound_sum v (by rw [Nat.card_Ico]; omega)
    (mul_nonneg (pow_nonneg (v.nonneg _) _) (pow_nonneg (scale_pos v x).le _)) ?_
  intro i hi
  obtain ⟨hi, hi'⟩ := mem_Ico.mp hi
  rw [map_mul, map_pow]
  refine mul_le_mul (bound_bin v hc' (by omega)) ?_ (pow_nonneg (v.nonneg _) _) (by positivity)
  rw [← Nat.add_sub_of_le hi, pow_add]
  apply mul_le_mul_of_nonneg_left _ (pow_nonneg (v.nonneg _) _)
  exact (pow_le_pow_left₀ (v.nonneg _) (scale_left v x) (i - 2 * n)).trans
    (pow_le_pow_right₀ (scale_one v x) (by omega))

/-- The second expansion saves a power of the second coordinate. -/
theorem bound_poly (hc' : c ≤ n + 1) (x : K) :
    v (aeval x (poly n c)) ≤ (2 : ℝ) ^ (8 * n) * (v (1 - x) ^ (2 * n) * scale v x ^ n) := by
  rw [poly, block_aeval, expansions _ _ _ _ (by omega)]
  refine bound_sum v (by simp)
    (mul_nonneg (pow_nonneg (v.nonneg _) _) (pow_nonneg (scale_pos v x).le _)) ?_
  intro i hi
  have hi' := mem_range.mp hi
  simp only [map_mul, map_pow]
  rw [mul_right_comm, mul_right_comm _ (v x ^ i), mul_assoc,
    show 6 * n = 3 * n + 3 * n by omega, pow_add]
  refine mul_le_mul (mul_le_mul (bound_choose v le_rfl _)
    (bound_shift v hc' (Nat.zero_le _) (Nat.sub_le _ _)) (v.nonneg _) (by positivity))
    ?_ (mul_nonneg (pow_nonneg (v.nonneg _) _) (pow_nonneg (v.nonneg _) _)) (by positivity)
  rw [show 3 * n - i = 2 * n + (n - i) by omega, pow_add, mul_left_comm]
  apply mul_le_mul_of_nonneg_left _ (pow_nonneg (v.nonneg _) _)
  calc
    _ ≤ scale v x ^ i * scale v x ^ (n - i) := by
      have := v.nonneg x
      have := v.nonneg (1 - x)
      have := scale_pos v x
      gcongr
      · exact scale_left v x
      · exact scale_right v x
    _ = _ := by rw [← pow_add, Nat.add_sub_of_le (by omega)]

end TopologyByExample.UnitEquation

end
