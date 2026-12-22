/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-!
# Coherent rotations of a two-sided tower of circles

Prescribe a rotation at any one level and double its angle on each
forward step, halving it on backward steps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.CircleTower

/-- Rotations commuting with squaring act transitively on each circle. -/
public theorem rotations (i : ℤ) (x y : Circle) :
    ∃ f : ℤ → Circle, f i * x = y ∧ ∀ j : ℤ, f (j + 1) = f j ^ 2 := by
  obtain ⟨θ, hθ⟩ := Circle.exp_surjective (y / x)
  refine ⟨fun j ↦ Circle.exp (θ * (2 : ℝ) ^ (j - i)), ?_, fun j ↦ ?_⟩
  · simp [hθ]
  · dsimp only
    rw [add_sub_right_comm, zpow_add_one₀ two_ne_zero, ← mul_assoc, mul_two, Circle.exp_add, sq]

end TopologyByExample.CircleTower
