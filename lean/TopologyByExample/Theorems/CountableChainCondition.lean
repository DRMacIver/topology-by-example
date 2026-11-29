/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Bases

/-!
# The countable chain condition

A topological space satisfies the *countable chain condition* if every family of pairwise disjoint
nonempty open sets is countable. We state it as
`∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable`.

## Main statements

* `TopologyByExample.countableChainCondition_of_separableSpace`: a separable space satisfies the
  countable chain condition.

## Tags

countable chain condition, ccc, Suslin property, separable

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologicalSpace

namespace TopologyByExample

/-- A separable space satisfies the countable chain condition: every family of pairwise disjoint
nonempty open sets is countable. -/
theorem countableChainCondition_of_separableSpace {X : Type*} [TopologicalSpace X]
    [SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  fun _ hS hd ↦ hd.countable_of_isOpen (fun s hs ↦ (hS s hs).1) fun s hs ↦ (hS s hs).2

end TopologyByExample
