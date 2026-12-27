/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticExpansion
import TopologyByExample.Theorems.CompactOrbitTraps
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Ring

/-!
# A quantitative neighbourhood of the basilica

The second iterate can have a trapping disc about zero even when the
first iterate does not. For a Julia point, either its modulus or
the modulus of its image must be large. Together with the trap this
gives a product estimate for the derivative of the second iterate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric

namespace TopologyByExample

variable {c z : ℂ} {r : ℝ}

/-- A disc on which the second iterate maps back into the disc consists
of bounded orbits. The explicit test uses only norms of the parameter. -/
theorem closedBall_subset_filledJuliaSet_of_two
    (h : r ^ 4 + 2 * ‖c‖ * r ^ 2 + ‖c‖ * ‖c + 1‖ ≤ r) :
    closedBall 0 r ⊆ filledJuliaSet c := by
  apply subset_boundedOrbitSet_of_mapsTo_iterate (continuous_quadraticMap c)
    (show 0 < 2 by decide) (isCompact_closedBall _ _)
  intro z hz
  rw [mem_closedBall_zero_iff] at hz ⊢
  have he : (quadraticMap c)^[2] z = z ^ 4 + 2 * c * z ^ 2 + c * (c + 1) := by
    change (z ^ 2 + c) ^ 2 + c = _
    ring
  rw [he]
  apply (norm_add_le _ _).trans
  apply (add_le_add_left (norm_add_le _ _) _).trans
  rw [norm_pow, norm_mul, norm_mul, norm_pow, Complex.norm_two, norm_mul]
  apply le_trans _ h
  gcongr

/-- When the parameter is sufficiently far from zero, two consecutive
points cannot both have modulus less than three fifths. -/
theorem le_norm_or_le_norm_quadraticMap (hc : 24 / 25 ≤ ‖c‖) (z : ℂ) :
    3 / 5 ≤ ‖z‖ ∨ 3 / 5 ≤ ‖quadraticMap c z‖ := by
  by_cases hz : 3 / 5 ≤ ‖z‖
  · exact Or.inl hz
  right
  have h := norm_sub_le (quadraticMap c z) (z ^ 2)
  rw [show quadraticMap c z - z ^ 2 = c from add_sub_cancel_left _ _, norm_pow] at h
  linarith [pow_le_pow_left₀ (norm_nonneg z) (le_of_not_ge hz) 2]

/-- The second iterate expands on the Julia set if a sufficiently
large disc is trapped and the critical value is far enough away. -/
theorem isExpandingQuadratic_of_second_iterate (hc : 24 / 25 ≤ ‖c‖)
    (hr : 5 / 12 < r) (h : closedBall 0 r ⊆ filledJuliaSet c) :
    IsExpandingQuadratic c := by
  refine ⟨2, by decide, fun z hz ↦ ?_⟩
  have h₁ := hr.trans_le (le_norm_of_mem_juliaSet h hz)
  have h₂ := hr.trans_le (le_norm_of_mem_juliaSet h (quadraticMap_mem_juliaSet_iff.mpr hz))
  rw [norm_deriv_quadraticMap_two]
  rcases le_norm_or_le_norm_quadraticMap hc z with he | he
  · calc
      (1 : ℝ) = 4 * (3 / 5) * (5 / 12) := by norm_num
      _ ≤ 4 * ‖z‖ * (5 / 12) := by gcongr
      _ < 4 * ‖z‖ * ‖quadraticMap c z‖ := mul_lt_mul_of_pos_left h₂ (by linarith)
  · calc
      (1 : ℝ) = 4 * (5 / 12) * (3 / 5) := by norm_num
      _ ≤ 4 * (5 / 12) * ‖quadraticMap c z‖ := by gcongr
      _ < 4 * ‖z‖ * ‖quadraticMap c z‖ :=
        mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_left h₁ (by norm_num)) (by linarith)

/-- Throughout this closed parameter disc, the return after two steps
traps the disc of radius eleven twenty-fifths. -/
theorem closedBall_subset_filledJuliaSet_near_neg_one (hc : ‖c + 1‖ ≤ 1 / 100) :
    closedBall 0 (11 / 25) ⊆ filledJuliaSet c := by
  have h := norm_sub_le (c + 1) 1
  rw [add_sub_cancel_right, norm_one] at h
  have hu : ‖c‖ ≤ 101 / 100 := by linarith
  apply closedBall_subset_filledJuliaSet_of_two
  calc
    _ ≤ (11 / 25 : ℝ) ^ 4 + 2 * (101 / 100) * (11 / 25) ^ 2 + (101 / 100) * (1 / 100) := by
      gcongr
    _ ≤ 11 / 25 := by norm_num

/-- A closed parameter disc about the basilica belongs to the connectedness locus. -/
theorem mem_mandelbrotSet_near_neg_one (hc : ‖c + 1‖ ≤ 1 / 100) :
    c ∈ mandelbrotSet :=
  closedBall_subset_filledJuliaSet_near_neg_one hc (mem_closedBall_self (by norm_num))

/-- Every parameter within one hundredth of the basilica parameter has
an expanding second iterate on its Julia set. -/
theorem isExpandingQuadratic_near_neg_one (hc : ‖c + 1‖ ≤ 1 / 100) :
    IsExpandingQuadratic c := by
  have h := norm_sub_le (c + 1) c
  rw [add_sub_cancel_left, norm_one] at h
  exact isExpandingQuadratic_of_second_iterate (by linarith)
    (by norm_num) (closedBall_subset_filledJuliaSet_near_neg_one hc)

end TopologyByExample
