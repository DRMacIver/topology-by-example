/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Operators.Sum
import Mathlib.Tactic.TypeStar

/-!
# Preconnected sums

A preconnected disjoint sum has a summand with at most one point
(`subsingleton_or_subsingleton_of_preconnectedSpace_sum`). This is the form of
`not_preconnectedSpace_sum` without side conditions.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample

/-- A disjoint sum of two spaces, each with at least two points, is not connected. This is the
form of `not_preconnectedSpace_sum` with no side conditions: if the sum is preconnected then one
summand is a subsingleton. -/
theorem subsingleton_or_subsingleton_of_preconnectedSpace_sum {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] : PreconnectedSpace (X ⊕ Y) → Subsingleton X ∨ Subsingleton Y := by
  intro h
  by_contra hXY
  rw [not_or, not_subsingleton_iff_nontrivial, not_subsingleton_iff_nontrivial] at hXY
  obtain ⟨_, _⟩ := hXY
  exact not_preconnectedSpace_sum h

end TopologyByExample
