/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.SparseTwin013
import Mathlib.Tactic.TypeStar

/-!
# Dimension, spread and extent of countable unions of discrete sets

The discrete subspaces are zero-dimensional. Bounds on the size of
each layer pass to their union.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample
variable {X : Type*} [TopologicalSpace X]

/-- Countably many discrete subspaces give a cover by zero-dimensional subspaces. -/
theorem SigmaDiscreteSpace.countableDimensional [SigmaDiscreteSpace X] :
    CountableDimensionalSpace X := by
  obtain ⟨A, hc, hd⟩ := out (X := X)
  refine ⟨A, hc, fun n ↦ ?_⟩
  have := (hd n).to_subtype
  infer_instance

/-- Countable spread makes every discrete layer countable. -/
theorem SigmaDiscreteSpace.countable [SigmaDiscreteSpace X] [CountableSpread X] :
    Countable X := by
  obtain ⟨A, hc, hd⟩ := out (X := X)
  rw [← countable_univ_iff, ← hc]
  exact countable_iUnion fun n ↦ CountableSpread.out _ (hd n)

/-- Countable extent makes every closed discrete layer countable. -/
theorem SigmaClosedDiscreteSpace.countable [SigmaClosedDiscreteSpace X]
    (h : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : Countable X := by
  obtain ⟨A, hc, hd⟩ := out (X := X)
  rw [← countable_univ_iff, ← hc]
  exact countable_iUnion fun n ↦ countableExtent_iff.mp h _ (hd n).1 (hd n).2

end TopologyByExample
