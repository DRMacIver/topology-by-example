/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Log.Base

/-!
# Monotone functions on the natural numbers that preserve powers

Normalize by taking an appropriate power of the function so that it fixes
two. Comparing natural powers with neighbouring powers of two determines
the normalized function everywhere.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Rotation

private theorem le_of_powers {a b : ℝ} (hb : 0 < b)
    (h : ∀ k : ℕ, a ^ k ≤ 2 * b ^ k) : a ≤ b := by
  by_contra! hlt
  obtain ⟨k, hk⟩ := pow_unbounded_of_one_lt (2 : ℝ) ((one_lt_div hb).mpr hlt)
  rw [div_pow, lt_div_iff₀ (pow_pos hb _)] at hk
  exact hk.not_ge (h k)

theorem eq_cast_of_preserves_pow {f : ℕ → ℝ} (hm : Monotone f) (h₀ : f 0 = 0)
    (h₂ : f 2 = 2) (hp : ∀ n k : ℕ, f (n ^ k) = f n ^ k) (n : ℕ) : f n = n := by
  by_cases hn : n = 0
  · simp [hn, h₀]
  have hn' : 1 ≤ n := Nat.one_le_iff_ne_zero.mpr hn
  have hn₀ : (0 : ℝ) < n := by exact_mod_cast Nat.pos_of_ne_zero hn
  have hf : 0 < f n := by
    have h := hp 1 0
    rw [pow_zero, pow_zero] at h
    exact (zero_lt_one.trans_eq h.symm).trans_le (hm hn')
  have hb (k : ℕ) : f n ^ k ≤ 2 * (n : ℝ) ^ k ∧ (n : ℝ) ^ k ≤ 2 * f n ^ k := by
    obtain ⟨m, hl, hu⟩ := exists_nat_pow_near (one_le_pow₀ (by exact_mod_cast hn' :
      (1 : ℝ) ≤ (n : ℝ)) (n := k)) (by norm_num : (1 : ℝ) < 2)
    have hl' := hm (show 2 ^ m ≤ n ^ k by exact_mod_cast hl)
    have hu' := hm (show n ^ k ≤ 2 ^ (m + 1) by exact_mod_cast hu.le)
    rw [hp, hp, h₂] at hl' hu'
    rw [pow_succ] at hu hu'
    constructor <;> linarith
  exact le_antisymm (le_of_powers hn₀ fun k ↦ (hb k).1) (le_of_powers hf fun k ↦ (hb k).2)

/-- If a monotone nonnegative map preserves powers, takes zero to zero
and takes two strictly above one, a positive power of it is the identity. -/
theorem exists_exponent_of_preserves_pow {f : ℕ → ℝ} (hm : Monotone f) (h₀ : f 0 = 0)
    (h₂ : 1 < f 2) (hp : ∀ n k : ℕ, f (n ^ k) = f n ^ k) :
    ∃ p : ℝ, 0 < p ∧ ∀ n, f n ^ p = n := by
  let p := Real.logb (f 2) 2
  have h : 0 < p := Real.logb_pos h₂ (by norm_num)
  have hn (n : ℕ) : 0 ≤ f n := h₀.symm.trans_le (hm (Nat.zero_le n))
  refine ⟨p, h, eq_cast_of_preserves_pow (f := fun n ↦ f n ^ p)
    (fun i j hij ↦ Real.rpow_le_rpow (hn i) (hm hij) h.le) ?_ ?_ ?_⟩
  · rw [h₀, Real.zero_rpow h.ne']
  · exact Real.rpow_logb (zero_lt_one.trans h₂) h₂.ne' (by norm_num)
  · intro n k
    rw [hp, ← Real.rpow_natCast_mul (hn n), ← Real.rpow_mul_natCast (hn n), mul_comm]

end TopologyByExample.Banach.Rotation
