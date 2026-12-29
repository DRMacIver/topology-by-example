/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Grid
public import Mathlib.Analysis.Normed.Operator.LinearIsometry

/-!
# Coordinates adapted to the base of the sweep

Separate the first coordinate as a height and use the rest as
angular coordinates. The product uses the maximum norm.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ}

/-- Move the leading coordinate to the height factor. -/
def heightEquiv (m : ℕ) : V (m+1) ≃ₗᵢ[ℝ] E m where
  toFun x := (fun i ↦ x i.succ, x 0)
  invFun x := Fin.cons x.2 x.1
  left_inv x := by
    ext i
    cases i using Fin.cases <;> simp
  right_inv x := by
    ext <;> simp
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  norm_map' x := by
    rw [Prod.norm_def]
    refine le_antisymm (max_le ?_ (norm_le_pi_norm x 0)) ?_
    · rw [pi_norm_le_iff_of_nonneg (norm_nonneg _)]
      exact fun i ↦ norm_le_pi_norm x i.succ
    · rw [pi_norm_le_iff_of_nonneg (le_max_of_le_right (norm_nonneg _))]
      intro i
      cases i using Fin.cases with
      | zero => exact le_max_right _ _
      | succ j =>
        exact (norm_le_pi_norm (fun i : Fin m ↦ x i.succ) j).trans (le_max_left _ _)

/-- Inclusion as the hyperplane of height zero. -/
def base (m : ℕ) : V m →ₗ[ℝ] E m := LinearMap.inl ℝ _ _

theorem base_apply (x : V m) : base m x = (x,0) := rfl

theorem base_norm (x : V m) : ‖base m x‖ = ‖x‖ := by
  rw [base_apply, Prod.norm_def, norm_zero, max_eq_left (norm_nonneg _)]

end TopologyByExample.FixedPointIndex.Sweep
