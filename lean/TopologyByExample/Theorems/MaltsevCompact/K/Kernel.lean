/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.CircleMean
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Linarith

/-!
# Concentration of powers of the circle kernel

The kernel w ↦ ‖1+w‖² peaks exactly at the identity. The integrals
of its powers grow faster than r^n for every r below its maximum. An
explicit continuous cutoff gives the lower estimate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

namespace CircleMean

open MeasureTheory

/-- A nonnegative trigonometric polynomial with unique maximum at one. -/
def weight (w : Circle) : ℝ := ‖1 + (w : ℂ)‖ ^ 2

theorem weight_cont : Continuous weight :=
  (continuous_const.add continuous_subtypeVal).norm.pow _

theorem weight_nonneg (w : Circle) : 0 ≤ weight w := sq_nonneg _

theorem weight_one : weight 1 = 4 := by
  simp [weight, ← two_mul]
  norm_num

theorem weight_lt {w : Circle} (h : w ≠ 1) : weight w < 4 := by
  have hn : 1 - (w : ℂ) ≠ 0 := sub_ne_zero.mpr fun e ↦ h (Subtype.ext e.symm)
  have he := parallelogram_law_with_norm ℂ (1 : ℂ) (w : ℂ)
  rw [norm_one, Circle.norm_coe] at he
  unfold weight
  linarith [pow_pos (norm_pos_iff.mpr hn) 2]

/-- The normalization of the n-th power kernel. -/
def mass (n : ℕ) := ∫ w, weight w ^ n ∂μ

theorem mass_pos (n : ℕ) : 0 < mass n :=
  integral_pos_of_integrable_nonneg_ne_zero (weight_cont.pow n)
    (integrable (weight_cont.pow n)) (fun w ↦ pow_nonneg (weight_nonneg w) _)
    (x := 1) (by rw [weight_one]; positivity)

theorem mass_lower {r : ℝ} (hr : 0 < r) (hu : r < 4) :
    ∃ c : ℝ, 0 < c ∧ ∀ n : ℕ, c * r ^ n ≤ mass n := by
  let f := fun w ↦ min (1 : ℝ) (max 0 (weight w - r))
  have hf : Continuous f := continuous_const.min (continuous_const.max
    (weight_cont.sub continuous_const))
  have hp : 0 < f 1 := lt_min zero_lt_one (lt_max_of_lt_right (sub_pos.mpr
    (hu.trans_eq weight_one.symm)))
  refine ⟨∫ w, f w ∂μ, integral_pos_of_integrable_nonneg_ne_zero hf (integrable hf)
    (fun w ↦ le_min zero_le_one (le_max_left _ _)) hp.ne', fun n ↦ ?_⟩
  rw [← integral_mul_const]
  refine integral_mono (integrable (hf.mul continuous_const)) (integrable (weight_cont.pow n))
    fun w ↦ ?_
  by_cases h : r ≤ weight w
  · exact (mul_le_of_le_one_left (pow_nonneg hr.le _) (min_le_left _ _)).trans
      (pow_le_pow_left₀ hr.le h _)
  · have h₀ : f w = 0 := by
      unfold f
      rw [max_eq_left (sub_nonpos.mpr (le_of_not_ge h)),
        min_eq_right zero_le_one]
    rw [h₀, zero_mul]
    exact pow_nonneg (weight_nonneg w) _

theorem mass_dominates {r : ℝ} (hr : 0 < r) (hu : r < 4) {C ε : ℝ}
    (hC : 0 < C) (hε : 0 < ε) : ∃ n : ℕ, C * r ^ n < ε * mass n := by
  obtain ⟨R, hR, hR'⟩ := exists_between hu
  have hpos := hr.trans hR
  obtain ⟨c, hc, h⟩ := mass_lower hpos hR'
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (div_pos (mul_pos hε hc) hC)
    ((div_lt_one hpos).mpr hR)
  rw [div_pow, div_lt_div_iff₀ (pow_pos hpos _) hC] at hn
  refine ⟨n, ?_⟩
  rw [mul_comm, mul_assoc] at hn
  exact hn.trans_le (mul_le_mul_of_nonneg_left (h n) hε.le)

end CircleMean

end TopologyByExample.MaltsevCompact.K
