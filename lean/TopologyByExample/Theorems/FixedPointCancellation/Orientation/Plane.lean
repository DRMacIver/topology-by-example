/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Plane
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.Linarith

/-!
# Passing from a planar contraction to a planar expansion

A straight leg from a scalar matrix to the quarter turn has no real
eigenvalues away from the scalar endpoint. In particular both zero
and one stay out of the spectrum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.FixedPointIndex.Cancellation

private theorem to_quarter {a : ℝ} (ha : a ≠ 0) (ha' : a ≠ 1) :
    Leg ((scalar a).prodMap (scalar a)) (block2 0 (-1) 1 0) := by
  intro t _
  by_cases ht : t = 0
  · rw [ht, blend_start]
    exact (scalar_regular ha ha').prod (scalar_regular ha ha')
  rw [← block2_diag, blend_block2]
  simp only [mul_zero, add_zero, zero_add, mul_neg, mul_one]
  apply regular_block2
  · intro h
    nlinarith only [h, sq_pos_of_ne_zero ht, sq_nonneg ((1 - t) * a)]
  intro h
  nlinarith only [h, sq_pos_of_ne_zero ht, sq_nonneg ((1 - t) * a - 1)]

/-- A polygonal path from the half-scale to the double-scale planar
homothety through invertible maps with no nonzero fixed vectors. -/
theorem plane_half_double :
    Connects ((1 / 2 : ℝ) • (LinearMap.id : ℝ × ℝ →ₗ[ℝ] ℝ × ℝ)) ((2 : ℝ) • LinearMap.id) := by
  have h₁ := to_quarter (a := 1 / 2) (by norm_num) (by norm_num)
  have h₂ := to_quarter (a := 2) (by norm_num) (by norm_num)
  exact h₁.connects.trans h₂.symm.connects

assert_standard_axioms plane_half_double

end TopologyByExample.FixedPointIndex.Cancellation
