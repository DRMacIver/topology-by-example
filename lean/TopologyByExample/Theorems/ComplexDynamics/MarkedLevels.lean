/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.MarkedParameters
import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements
import TopologyByExample.Theorems.ComplexDynamics.QuadraticTraps

/-!
# Compact level sets for marked points

A common bound on the parameter from the second iterate gives
a compact decreasing presentation even though the escape radius
varies with the parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Metric

namespace TopologyByExample

/-- The escape test in the parameter plane, starting at time
two so that each level is already compact. -/
def markedParameterLevel (z : ℂ) (n : ℕ) : Set ℂ :=
  {c | ‖(quadraticMap c)^[n + 2] z‖ ≤ max 2 ‖c‖}

/-- A later escape test implies each earlier one. -/
theorem markedParameterLevel_succ_subset (z : ℂ) (n : ℕ) :
    markedParameterLevel z (n + 1) ⊆ markedParameterLevel z n := by
  intro c hc
  change ‖(quadraticMap c)^[n + 1 + 2] z‖ ≤ _ at hc
  change ‖(quadraticMap c)^[n + 2] z‖ ≤ _
  rw [show n + 1 + 2 = n + 2 + 1 by omega, iterate_succ_apply'] at hc
  exact mem_closedBall_zero_iff.mp
    (preimage_quadraticMap_closedBall_subset (c := c) le_rfl (mem_closedBall_zero_iff.mpr hc))

/-- Each finite level is closed. -/
theorem isClosed_markedParameterLevel (z : ℂ) (n : ℕ) :
    IsClosed (markedParameterLevel z n) :=
  isClosed_le (differentiable_quadraticMap_parameter z (n + 2)).continuous.norm
    (continuous_const.max continuous_norm)

/-- The time-two escape test already bounds all later levels. -/
theorem isCompact_markedParameterLevel (z : ℂ) (n : ℕ) :
    IsCompact (markedParameterLevel z n) := by
  refine (isCompact_closedBall 0 (max 8 (2 * ‖z‖ ^ 2))).of_isClosed_subset
    (isClosed_markedParameterLevel z n) (fun c hc ↦ mem_closedBall_zero_iff.mpr ?_)
  exact norm_parameter_le_of_second_iterate
    (antitone_nat_of_succ_le (markedParameterLevel_succ_subset z) (Nat.zero_le n) hc)

/-- Passing every test starting at time two is equivalent to
having bounded orbit. -/
theorem iInter_markedParameterLevel (z : ℂ) :
    ⋂ n, markedParameterLevel z n = markedMandelbrotSet z := by
  ext c
  rw [mem_iInter]
  constructor
  · intro h
    have h₂ : (quadraticMap c)^[2] z ∈ filledJuliaSet c := by
      refine mem_filledJuliaSet_iff.mpr fun n ↦ ?_
      rw [← iterate_add_apply]
      exact h n
    exact (iterate_mem_boundedOrbitSet_iff 2).mp h₂
  exact fun h n ↦ mem_filledJuliaSet_iff.mp (show z ∈ filledJuliaSet c from h) (n + 2)

end TopologyByExample
