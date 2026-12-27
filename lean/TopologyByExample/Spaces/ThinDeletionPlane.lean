/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionHomogeneous
public import TopologyByExample.Spaces.ThinDeletionFibre
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail

/-!
# The plane with countable nowhere dense deletions

Dense sets and homeomorphisms are unchanged. A punctured
vertical line witnesses uncountable tightness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal

/-- A separable countable dense homogeneous space of uncountable tightness. -/
theorem plane :
    CountableDenseHomogeneousSpace (Space (ℝ × ℝ) ℵ₀) ∧
      SeparableSpace (Space (ℝ × ℝ) ℵ₀) ∧ ¬CountablyTightSpace (Space (ℝ × ℝ) ℵ₀) := by
  have := PolishSpaces.plane_countableDenseHomogeneous
  exact ⟨cdh, separable, fibre_not_tight⟩

end TopologyByExample.ThinDeletion
