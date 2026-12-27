/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.PeriodicFour.Basic

/-!
# The fourth-power mean norm

On a common period the norm is the finite ℓ⁴ norm divided by the
fourth root of the period. This proves the norm axioms and gives the
fourth-power Clarkson inequality by summing its scalar counterpart.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function Finset

namespace TopologyByExample.Banach.PeriodicFour


open scoped ENNReal

local instance : Fact (1 ≤ (4 : ℝ≥0∞)) := ⟨by norm_num⟩

/-- The fourth-power mean on an initial block. -/
def blockNorm (n : ℕ) (x : PeriodicFour) : ℝ :=
  ‖block n x‖ / (n : ℝ) ^ ((↑(4 : ℕ) : ℝ)⁻¹)

theorem blockNorm_nonneg (n : ℕ) (x : PeriodicFour) : 0 ≤ blockNorm n x :=
  div_nonneg (norm_nonneg _) (by positivity)

theorem blockNorm_pow (n : ℕ) (x : PeriodicFour) :
    blockNorm n x ^ 4 = (∑ i ∈ range n, x i ^ 4) / n := by
  rw [blockNorm, div_pow, PiLp.norm_eq_of_nat 4 (by norm_num), one_div,
    Real.rpow_inv_natCast_pow (Nat.cast_nonneg n) (by decide),
    Real.rpow_inv_natCast_pow (sum_nonneg (fun _ _ ↦ pow_nonneg (norm_nonneg _) _)) (by decide)]
  simp only [block_apply, Real.norm_eq_abs, Even.pow_abs (by decide : Even 4),
    Fin.sum_univ_eq_sum_range (fun i ↦ x i ^ 4)]

theorem blockNorm_eq {m n : ℕ} (hm : 0 < m) (hn : 0 < n) {x : PeriodicFour}
    (hxm : Periodic x m) (hxn : Periodic x n) : blockNorm m x = blockNorm n x := by
  apply (pow_left_inj₀ (blockNorm_nonneg _ _) (blockNorm_nonneg _ _) (by decide : 4 ≠ 0)).mp
  rw [blockNorm_pow, blockNorm_pow, div_eq_div_iff (by positivity) (by positivity),
    mul_comm _ (n : ℝ), mul_comm _ (m : ℝ), ← sum_periodic hxm (fun t ↦ t ^ 4),
    ← sum_periodic hxn (fun t ↦ t ^ 4), Nat.mul_comm]

instance : Norm PeriodicFour where norm x := blockNorm x.period x

theorem norm_eq_blockNorm {n : ℕ} (hn : 0 < n) {x : PeriodicFour} (hx : Periodic x n) :
    ‖x‖ = blockNorm n x :=
  blockNorm_eq x.period_pos hn x.periodic hx

/-- The fourth-power mean satisfies the norm axioms. -/
theorem normCore : NormedSpace.Core ℝ PeriodicFour where
  norm_nonneg x := blockNorm_nonneg _ x
  norm_smul c x := by
    rw [norm_eq_blockNorm x.period_pos (x.periodic.smul c),
      norm_eq_blockNorm x.period_pos x.periodic, blockNorm, blockNorm, map_smul,
      norm_smul, mul_div_assoc]
  norm_triangle x y := by
    let n := x.period * y.period
    have hn : 0 < n := Nat.mul_pos x.period_pos y.period_pos
    have hx : Periodic x n := periodic_of_dvd x.periodic (dvd_mul_right _ _)
    have hy : Periodic y n := periodic_of_dvd y.periodic (dvd_mul_left _ _)
    rw [norm_eq_blockNorm hn (hx.add hy), norm_eq_blockNorm hn hx, norm_eq_blockNorm hn hy]
    unfold blockNorm
    rw [map_add, ← add_div]
    exact div_le_div_of_nonneg_right (norm_add_le _ _) (by positivity)
  norm_eq_zero_iff x := by
    have hn := x.period_pos
    have hd : 0 < (x.period : ℝ) ^ ((↑(4 : ℕ) : ℝ)⁻¹) := by positivity
    rw [norm_eq_blockNorm hn x.periodic, blockNorm, div_eq_zero_iff, or_iff_left hd.ne',
      norm_eq_zero]
    refine ⟨fun h ↦ ext_period hn x.periodic (fun _ ↦ rfl) (fun i ↦ ?_), fun h ↦ ?_⟩
    · exact congrArg (fun v : PiLp 4 (fun _ : Fin x.period ↦ ℝ) ↦ v i) h
    rw [h, map_zero]

instance : NormedAddCommGroup PeriodicFour := NormedAddCommGroup.ofCore normCore
instance : NormedSpace ℝ PeriodicFour := NormedSpace.ofCore normCore

/-- Average over any positive period. -/
theorem norm_pow {n : ℕ} (hn : 0 < n) {x : PeriodicFour} (hx : Periodic x n) :
    ‖x‖ ^ 4 = (∑ i ∈ range n, x i ^ 4) / n := by
  rw [norm_eq_blockNorm hn hx, blockNorm_pow]

/-- Sum over the residue classes in one period. -/
theorem mul_norm_pow {n : ℕ} (hn : 0 < n) {x : PeriodicFour} (hx : Periodic x n) :
    (n : ℝ) * ‖x‖ ^ 4 = ∑ i : Fin n, x i ^ 4 := by
  rw [norm_pow hn hx, mul_div_cancel₀ _ (by positivity), Fin.sum_univ_eq_sum_range
    (fun i ↦ x i ^ 4)]

@[simp]
theorem norm_const (a : ℝ) : ‖const a‖ = |a| := by
  apply (pow_left_inj₀ (norm_nonneg _) (abs_nonneg _) (by decide : 4 ≠ 0)).mp
  rw [norm_pow zero_lt_one (periodic_const a 1), Even.pow_abs (by decide : Even 4)]
  simp

/-- Fourth-power Clarkson inequality on periodic sequences. -/
theorem clarkson_four (x y : PeriodicFour) :
    ‖x + y‖ ^ 4 + ‖x - y‖ ^ 4 ≤ 8 * (‖x‖ ^ 4 + ‖y‖ ^ 4) := by
  let n := x.period * y.period
  have hn : 0 < n := Nat.mul_pos x.period_pos y.period_pos
  have hx : Periodic x n := periodic_of_dvd x.periodic (dvd_mul_right _ _)
  have hy : Periodic y n := periodic_of_dvd y.periodic (dvd_mul_left _ _)
  rw [norm_pow hn (hx.add hy), norm_pow hn (hx.sub hy), norm_pow hn hx, norm_pow hn hy,
    ← add_div, ← add_div, ← mul_div_assoc, ← sum_add_distrib, ← sum_add_distrib,
    mul_sum]
  refine div_le_div_of_nonneg_right (sum_le_sum fun i _ ↦ ?_) (Nat.cast_nonneg _)
  rw [add_apply, sub_apply]
  linarith only [sq_nonneg (x i ^ 2 - y i ^ 2)]

end TopologyByExample.Banach.PeriodicFour
