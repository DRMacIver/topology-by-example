/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SUnit.Determinant
public import TopologyByExample.Theorems.SUnit.Bounds
import Mathlib.Tactic.Linarith

/-!
# The local saving for a pair of solutions

There is a nonzero form chosen independently of the place. At each
place use an expansion adapted to the smallest homogeneous coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

noncomputable section

open Polynomial Real

namespace TopologyByExample.UnitEquation

variable {K : Type*} [Field K] {v : AbsoluteValue K ℝ} {x y : K}

private theorem small_zero (h : tag v x = 0) : small v x = v x := by
  unfold tag at h
  split at h
  · next h' => exact (congrArg (min 1) (min_eq_left h'.2)).trans (min_eq_right h'.1)
  · split at h <;> contradiction

private theorem small_one (h : tag v x = 1) : small v x = v (1 - x) := by
  unfold tag at h
  split at h
  · contradiction
  · next h' =>
    split at h
    · next ht =>
      have hv : v (1 - x) ≤ v x := le_of_not_ge fun hle ↦ h' ⟨hle.trans ht, hle⟩
      exact (congrArg (min 1) (min_eq_right hv)).trans (min_eq_right ht)
    · contradiction

private theorem small_inf (h : tag v x = 2) : small v x = 1 := by
  unfold tag at h
  split at h
  · contradiction
  · next h' =>
    split at h
    · contradiction
    · next ht =>
      have hr := le_of_not_ge ht
      exact min_eq_left (le_min (le_of_not_ge fun hle ↦ h' ⟨hle, hle.trans hr⟩) hr)

private theorem bound_form {n c : ℕ} (hn : 0 < n) (hc : n ≤ c) (hc' : c ≤ n + 1)
    (ht : tag v x = tag v y) :
    v (aeval x (high n c) + aeval x (low n c) * y) ≤
      2 ^ (8 * n) * (small v x ^ (2 * n) * scale v x ^ n) * scale v y +
        2 ^ (8 * n) * scale v x ^ (3 * n) * small v y := by
  have hx := scale_pos v x
  have hy := scale_pos v y
  have hL := bound_low v hc' x
  have hB : v (aeval x (low n c)) ≤ 2 ^ (8 * n) * scale v x ^ (3 * n) :=
    hL.trans (mul_le_mul_of_nonneg_left (pow_le_pow_right₀ (scale_one v x) (by omega))
      (by positivity))
  have help {a b : K} (ha : v a ≤ 2 ^ (8 * n) * (small v x ^ (2 * n) * scale v x ^ n))
      (hb : v b = small v y) :
      v a + v (aeval x (low n c) * b) ≤
        2 ^ (8 * n) * (small v x ^ (2 * n) * scale v x ^ n) * scale v y +
          2 ^ (8 * n) * scale v x ^ (3 * n) * small v y := by
    rw [map_mul, ← hb]
    exact add_le_add ((le_mul_of_one_le_right (v.nonneg a) (scale_one v y)).trans
      (mul_le_mul_of_nonneg_right ha hy.le)) (mul_le_mul_of_nonneg_right hB (v.nonneg _))
  have hcases : tag v x = 0 ∨ tag v x = 1 ∨ tag v x = 2 := by omega
  rcases hcases with h | h | h
  · apply (v.add_le _ _).trans
    apply help _ (small_zero (ht.symm.trans h)).symm
    rw [small_zero h]
    exact bound_high v hn hc hc' x
  · rw [show aeval x (high n c) + aeval x (low n c) * y =
        aeval x (poly n c) - aeval x (low n c) * (1 - y) by rw [high, map_sub]; ring]
    apply (v.sub_le_add _ _).trans
    apply help _ (small_one (ht.symm.trans h)).symm
    rw [small_one h]
    exact bound_poly v hc' x
  · rw [small_inf h, small_inf (ht.symm.trans h), one_pow, one_mul, mul_one]
    apply (v.add_le _ _).trans
    rw [add_comm (v _), map_mul]
    refine add_le_add (mul_le_mul hL (scale_left v y) (v.nonneg _) (by positivity))
      ((bound_high v hn hc hc' x).trans ?_)
    rw [show 3 * n = 2 * n + n by omega, pow_add]
    exact mul_le_mul_of_nonneg_left
      (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (v.nonneg _) (scale_left v x) _)
        (by positivity)) (by positivity)

private theorem log_add_bound {a b t : ℝ} (ha : 0 < a) (hb : 0 < b)
    (h₁ : log 2 + log a ≤ t) (h₂ : log 2 + log b ≤ t) :
    log (a + b) ≤ t := by
  rcases le_total a b with h | h
  · rw [← log_mul (by norm_num) hb.ne'] at h₂
    exact (log_le_log (by positivity) (by linarith : a + b ≤ 2 * b)).trans h₂
  · rw [← log_mul (by norm_num) ha.ne'] at h₁
    exact (log_le_log (by positivity) (by linarith : a + b ≤ 2 * a)).trans h₁

private theorem small_pos (v : AbsoluteValue K ℝ) (hx : x ≠ 0) (hx' : 1 - x ≠ 0) :
    0 < small v x :=
  lt_min zero_lt_one (lt_min (v.pos hx) (v.pos hx'))

/-- At every place with common tag the nonzero form has a saving given by
the smaller of the two weighted local proximities. -/
theorem estimate (K : Type*) [Field K] [CharZero K] : Estimate K := by
  intro n hn x y hx hx' hy hy'
  obtain ⟨c, hc, hc', hne⟩ := exists_nonzero_form hn x y hx hx'
  refine ⟨high n c, low n c, hne, ?_⟩
  intro v ht
  apply (log_le_log (v.pos hne) (bound_form hn hc hc' ht)).trans
  have hX := scale_pos v x
  have hY := scale_pos v y
  have hu := small_pos v hx hx'
  have hw := small_pos v hy hy'
  have he : log 2 ≤ 1 := by
    linarith [log_le_sub_one_of_pos (show (0 : ℝ) < 2 by norm_num)]
  have hen := mul_le_mul_of_nonneg_left he (Nat.cast_nonneg n)
  have hn' : (1 : ℝ) ≤ n := by exact_mod_cast hn
  let m := 2 * (n : ℝ) * weight v x
  apply log_add_bound (by positivity) (by positivity)
  · have ht₁ := min_le_left m (weight v y)
    dsimp [m, weight] at ht₁ ⊢
    repeat' rw [log_mul (by positivity) (by positivity)]
    simp only [log_pow]
    push_cast
    linarith
  · have ht₂ := min_le_right m (weight v y)
    dsimp [m, weight] at ht₂ ⊢
    repeat' rw [log_mul (by positivity) (by positivity)]
    simp only [log_pow]
    push_cast
    linarith

end TopologyByExample.UnitEquation

end
