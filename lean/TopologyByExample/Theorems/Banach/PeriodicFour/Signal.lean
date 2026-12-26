/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.PeriodicFour.Split
public import TopologyByExample.Theorems.Banach.WeakBound

/-!
# An asymmetric weakly null sequence

Repeat the block `(2,-1,-1)` while stretching every entry by a
factorial. Its zero mean kills the linear term in a fourth-power
expansion against any fixed periodic sequence once the stretch is a
multiple of the period. The surviving cubic term distinguishes the
two signs of the sequence by their distances to a fixed vector.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function Finset

namespace TopologyByExample.Banach.PeriodicFour

open Filter Topology

/-- The periodic block with mean zero and nonzero third moment. -/
def seed : PeriodicFour := pattern (show 0 < 3 by decide) ![2, -1, -1]

theorem norm_const_add_smul_seed_pow (a t : ℝ) :
    ‖const a + t • seed‖ ^ 4 = a ^ 4 + t ^ 2 * (12 * a ^ 2 + 8 * a * t + 6 * t ^ 2) := by
  have hp : Periodic seed 3 := periodic_pattern _ _
  have he := mul_norm_pow (x := const a + t • seed) (show 0 < 3 by decide)
    ((periodic_const a 3).add (hp.smul t))
  simp only [add_apply, smul_apply, const_apply, seed, pattern_apply, Fin.sum_univ_succ,
    Finset.univ_eq_empty, sum_empty, add_zero] at he
  change (3 : ℕ) * ‖const a + t • seed‖ ^ 4 =
    (a + t * 2) ^ 4 + ((a + t * (-1)) ^ 4 + (a + t * (-1)) ^ 4) at he
  rw [Nat.cast_ofNat] at he
  linarith only [he]

theorem norm_seed_pow : ‖seed‖ ^ 4 = 6 := by
  have h0 : const 0 = 0 := ext fun _ ↦ rfl
  simpa [h0] using norm_const_add_smul_seed_pow 0 1

theorem norm_seed_pos : 0 < ‖seed‖ := by
  refine (norm_nonneg _).lt_of_ne fun h ↦ ?_
  have h' := norm_seed_pow
  rw [← h] at h'
  norm_num at h'

/-- The quadratic upper bound remains uniform after averaging over
any fixed vector of the closed unit ball. -/
theorem norm_const_add_smul_seed_pow_le (a : ℝ) {t : ℝ} (ht : |t| ≤ 1) :
    ‖const a + t • seed‖ ^ 4 ≤ a ^ 4 + t ^ 2 * (8 * a ^ 4 + 18) := by
  rw [norm_const_add_smul_seed_pow]
  apply add_le_add_right
  apply mul_le_mul_of_nonneg_left _ (sq_nonneg _)
  have ht' : t ^ 2 ≤ 1 := by
    simpa only [sq_abs, one_pow] using pow_le_pow_left₀ (abs_nonneg t) ht 2
  linarith only [sq_nonneg (a - t), sq_nonneg (a ^ 2 - 1), ht']

variable {n : ℕ} (hn : 0 < n)

/-- Stretch each entry of the mean-zero block to length `n`. -/
def stretch : PeriodicFour := (split hn).symm fun _ ↦ seed

@[simp]
theorem split_stretch (i : Fin n) : split hn (stretch hn) i = seed := by
  rw [stretch, LinearEquiv.apply_symm_apply]

theorem norm_stretch : ‖stretch hn‖ = ‖seed‖ := by
  apply (pow_left_inj₀ (norm_nonneg _) (norm_nonneg _) (by decide : 4 ≠ 0)).mp
  apply mul_left_cancel₀ (show (n : ℝ) ≠ 0 by positivity)
  simp [← sum_norm_split hn (stretch hn)]

theorem norm_const_add_smul_stretch_pow (a t : ℝ) :
    ‖const a + t • stretch hn‖ ^ 4 =
      a ^ 4 + t ^ 2 * (12 * a ^ 2 + 8 * a * t + 6 * t ^ 2) := by
  apply mul_left_cancel₀ (show (n : ℝ) ≠ 0 by positivity)
  rw [← sum_norm_split hn]
  simp [norm_const_add_smul_seed_pow, mul_add]

theorem norm_add_smul_stretch_pow_le {x : PeriodicFour} (hx : Periodic x n)
    {t : ℝ} (ht : |t| ≤ 1) :
    ‖x + t • stretch hn‖ ^ 4 ≤ ‖x‖ ^ 4 + t ^ 2 * (8 * ‖x‖ ^ 4 + 18) := by
  apply le_of_mul_le_mul_left _ (show (0 : ℝ) < n by positivity)
  rw [← sum_norm_split hn]
  simp only [map_add, map_smul, Pi.add_apply, Pi.smul_apply, split_eq_const hn hx, split_stretch]
  refine (sum_le_sum fun (i : Fin n) _ ↦ norm_const_add_smul_seed_pow_le (x i) ht).trans_eq ?_
  rw [sum_add_distrib, ← mul_sum, sum_add_distrib, ← mul_sum, ← mul_norm_pow hn hx,
    sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]
  ring

theorem norm_add_smul_stretch_le {x : PeriodicFour} (hx : Periodic x n) (hx' : ‖x‖ ≤ 1)
    {t : ℝ} (ht : |t| ≤ 1) : ‖x + t • stretch hn‖ ≤ 1 + 26 * t ^ 2 := by
  rcases le_total ‖x + t • stretch hn‖ 1 with h | h
  · exact h.trans (le_add_of_nonneg_right (by positivity))
  refine (le_self_pow₀ h (by decide : 4 ≠ 0)).trans
    ((norm_add_smul_stretch_pow_le hn hx ht).trans ?_)
  have hx₄ : ‖x‖ ^ 4 ≤ 1 := by simpa only [one_pow] using pow_le_pow_left₀ (norm_nonneg _) hx' 4
  rw [mul_comm 26]
  exact add_le_add hx₄ (mul_le_mul_of_nonneg_left (by linarith only [hx₄]) (sq_nonneg _))

/-- Stretch by factorials so that every fixed period eventually divides
the length of each stretch. -/
def signal (k : ℕ) : PeriodicFour := stretch (Nat.factorial_pos k)

/-- The stretched periodic patterns converge weakly to zero. -/
theorem tendsto_dual_signal (f : PeriodicFour →L[ℝ] ℝ) :
    Tendsto (fun k ↦ f (signal k)) atTop (𝓝 0) := by
  refine tendsto_dual_zero_of_quadratic_bound (C := 26) (by norm_num) ?_ f
  intro x hx t ht
  filter_upwards [eventually_ge_atTop x.period] with k hk
  exact norm_add_smul_stretch_le (Nat.factorial_pos k)
    (periodic_of_dvd x.periodic (Nat.dvd_factorial x.period_pos hk)) hx ht

end TopologyByExample.Banach.PeriodicFour
