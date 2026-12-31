/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteCoversDimension
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.SparseTwin013
import Mathlib.Tactic.TypeStar

/-!
# Spread and extent of countable unions of discrete sets

Bounds on the size of each layer pass to their union.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample
variable {X : Type*} [TopologicalSpace X]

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
