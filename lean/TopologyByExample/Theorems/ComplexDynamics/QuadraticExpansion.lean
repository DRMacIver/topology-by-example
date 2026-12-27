/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticSlopes
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Tactic.Linarith

/-!
# Expansion on a quadratic Julia set

A lower bound on the distance to the critical point gives a lower
bound on the derivative. In particular the whole open disc of radius
one quarter about zero has expanding Julia sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Function

namespace TopologyByExample

variable {c z : ℂ} {r : ℝ}

/-- An iterate expands strictly at every point of the Julia set. -/
def IsExpandingQuadratic (c : ℂ) : Prop :=
  ∃ n : ℕ, 0 < n ∧ ∀ z ∈ juliaSet c, 1 < ‖deriv ((quadraticMap c)^[n]) z‖

/-- The Julia set, like the filled Julia set, is completely invariant. -/
theorem quadraticMap_mem_juliaSet_iff : quadraticMap c z ∈ juliaSet c ↔ z ∈ juliaSet c := by
  have h : quadraticMap c ⁻¹' filledJuliaSet c = filledJuliaSet c :=
    Set.ext fun _ ↦ quadraticMap_mem_filledJuliaSet_iff
  change z ∈ quadraticMap c ⁻¹' frontier (filledJuliaSet c) ↔ _
  rw [(isOpenMap_quadraticMap c).preimage_frontier_eq_frontier_preimage
    (continuous_quadraticMap c), h]
  rfl

/-- A disc of bounded orbits gives a lower bound for the moduli of Julia points. -/
theorem le_norm_of_mem_juliaSet (h : closedBall 0 r ⊆ filledJuliaSet c) (hz : z ∈ juliaSet c) :
    r ≤ ‖z‖ := by
  by_contra! hn
  have hi := interior_maximal (ball_subset_closedBall.trans h) isOpen_ball
  exact hz.2 (hi (mem_ball_zero_iff.mpr hn))

/-- The derivative measures twice the distance to the critical point. -/
theorem norm_deriv_quadraticMap (c z : ℂ) : ‖deriv (quadraticMap c) z‖ = 2 * ‖z‖ := by
  rw [(hasDerivAt_quadraticMap c z).deriv, norm_mul, Complex.norm_ofNat]

/-- The second iterate tests expansion at a pair of consecutive points. -/
theorem norm_deriv_quadraticMap_two (c z : ℂ) :
    ‖deriv ((quadraticMap c)^[2]) z‖ = 4 * ‖z‖ * ‖quadraticMap c z‖ := by
  change ‖deriv (quadraticMap c ∘ quadraticMap c) z‖ = _
  rw [deriv_comp z (differentiable_quadraticMap c _) (differentiable_quadraticMap c _),
    norm_mul, norm_deriv_quadraticMap, norm_deriv_quadraticMap]
  ring

/-- A disc of bounded orbits of radius greater than one half ensures expansion. -/
theorem isExpandingQuadratic_of_closedBall (hr : 1 / 2 < r)
    (h : closedBall 0 r ⊆ filledJuliaSet c) : IsExpandingQuadratic c := by
  refine ⟨1, one_pos, fun z hz ↦ ?_⟩
  rw [iterate_one, norm_deriv_quadraticMap]
  linarith [le_norm_of_mem_juliaSet h hz]

/-- The whole open disc of radius one quarter about zero has expanding Julia sets. -/
theorem isExpandingQuadratic_of_norm_lt_quarter (hc : ‖c‖ < 1 / 4) : IsExpandingQuadratic c := by
  let ε := 1 / 4 - ‖c‖
  have hp : 0 < ε := sub_pos.mpr hc
  have hq : ε ≤ 1 := by unfold ε; linarith [norm_nonneg c]
  apply isExpandingQuadratic_of_closedBall (show 1 / 2 < 1 / 2 + ε from lt_add_of_pos_right _ hp)
  apply closedBall_subset_filledJuliaSet
  have hε : ε + ‖c‖ = 1 / 4 := sub_add_cancel _ _
  nlinarith [mul_nonneg hp.le (sub_nonneg.mpr hq)]

end TopologyByExample
