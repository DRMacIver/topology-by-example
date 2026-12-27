/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticExpansion
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.RCLike.Inner
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Expansion on the closed quarter disc away from the cusp

The half disc about the critical point is trapped. If three
successive Julia points are all on its boundary, two equality
cases in the triangle inequality determine the parameter. This
proves strict expansion of the third iterate throughout the closed
parameter disc except at the parabolic cusp.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Function

namespace TopologyByExample

variable {c z : ℂ}

/-- On the closed parameter disc of radius one quarter, the disc
of radius one half in the dynamical plane is trapped. -/
theorem closedBall_half_subset_filledJuliaSet (hc : ‖c‖ ≤ 1 / 4) :
    closedBall 0 (1 / 2) ⊆ filledJuliaSet c :=
  closedBall_subset_filledJuliaSet (by linarith)

private theorem eq_of_norm_eq_half (hc : ‖c‖ ≤ 1 / 4) (hz : ‖z‖ = 1 / 2)
    (hw : ‖quadraticMap c z‖ = 1 / 2) : z ^ 2 = c := by
  have h := parallelogram_law_with_norm ℝ (z ^ 2) c
  change ‖z ^ 2 + c‖ = 1 / 2 at hw
  rw [hw, norm_pow, hz] at h
  have ht : ‖z ^ 2 - c‖ = 0 := by nlinarith [norm_nonneg c]
  exact sub_eq_zero.mp (norm_eq_zero.mp ht)

/-- On the half circle, a run of three consecutive orbit points is
possible only at the parabolic parameter. -/
theorem eq_quarter_of_norm_eq_half (hc : ‖c‖ ≤ 1 / 4) (hz : ‖z‖ = 1 / 2)
    (hw : ‖quadraticMap c z‖ = 1 / 2) (hu : ‖quadraticMap c (quadraticMap c z)‖ = 1 / 2) :
    c = 1 / 4 := by
  have h₁ := eq_of_norm_eq_half hc hz hw
  have h₂ := eq_of_norm_eq_half hc hw hu
  have h₃ : quadraticMap c z = 2 * c := by
    change z ^ 2 + c = _
    rw [h₁, two_mul]
  rw [h₃] at hw h₂
  have hne : c ≠ 0 := by
    rintro rfl
    norm_num at hw
  apply mul_left_cancel₀ hne
  linear_combination h₂ / 4

private theorem one_lt_prod {a b d : ℝ} (ha : 1 ≤ a) (hb : 1 ≤ b) (hd : 1 ≤ d)
    (h : a = 1 → b = 1 → d = 1 → False) : 1 < a * b * d := by
  by_contra! hn
  have hab := one_le_mul_of_one_le_of_one_le ha hb
  have hr := (le_mul_of_one_le_right (zero_le_one.trans hab) hd).trans hn
  exact h (le_antisymm ((le_mul_of_one_le_right (zero_le_one.trans ha) hb).trans hr) ha)
    (le_antisymm ((le_mul_of_one_le_left (zero_le_one.trans hb) ha).trans hr) hb)
    (le_antisymm ((le_mul_of_one_le_left (zero_le_one.trans hd) hab).trans hn) hd)

/-- In the closed quarter disc only the cusp parameter can fail to
be expanding. The third iterate suffices for all the other parameters. -/
theorem isExpandingQuadratic_of_norm_le_quarter (hc : ‖c‖ ≤ 1 / 4) (hne : c ≠ 1 / 4) :
    IsExpandingQuadratic c := by
  refine ⟨3, by decide, fun z hz ↦ ?_⟩
  change 1 < ‖deriv (quadraticMap c ∘ (quadraticMap c)^[2]) z‖
  rw [deriv_comp z (differentiable_quadraticMap c _)
    ((differentiable_quadraticMap c).iterate 2 z), norm_mul,
    norm_deriv_quadraticMap, norm_deriv_quadraticMap_two]
  have hb := closedBall_half_subset_filledJuliaSet hc
  have hw := quadraticMap_mem_juliaSet_iff.mpr hz
  have hu := quadraticMap_mem_juliaSet_iff.mpr hw
  have ht := one_lt_prod (a := 2 * ‖z‖) (b := 2 * ‖quadraticMap c z‖)
    (d := 2 * ‖quadraticMap c (quadraticMap c z)‖)
    (by linarith [le_norm_of_mem_juliaSet hb hz]) (by linarith [le_norm_of_mem_juliaSet hb hw])
    (by linarith [le_norm_of_mem_juliaSet hb hu]) fun h₁ h₂ h₃ ↦
      hne (eq_quarter_of_norm_eq_half (z := z) hc (by linarith) (by linarith) (by linarith))
  rw [iterate_succ_apply', iterate_one]
  linarith

end TopologyByExample
