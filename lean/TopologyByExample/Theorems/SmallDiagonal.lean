/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Constructions.SumProd
public import Mathlib.Data.Set.Countable

/-!
# Hušek's small diagonal

The definition was written by Antigravity (Google's AI model) and factored out by
Codex (OpenAI's AI model) under the direction of David R. MacIver, who reviews this file
and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems

universe u

/-- A topological space `X` has a *small diagonal* (Hušek) if every uncountable subset of
`(X × X) \ Δ` contains an uncountable subset whose closure is disjoint from the diagonal `Δ`. -/
def HasSmallDiagonal (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ S : Set (X × X), ¬ S.Countable → (∀ p ∈ S, p.1 ≠ p.2) →
    ∃ T ⊆ S, ¬ T.Countable ∧ ∀ p ∈ closure T, p.1 ≠ p.2

end TopologyByExample.OpenProblems
