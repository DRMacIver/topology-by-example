/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.T5
public import TopologyByExample.OpenProblems.Solutions.Kulesza.Defs

/-!
# Herrlich's lemma: linearly ordered spaces with a clopen base

A linearly ordered topological space with a clopen base separates every two disjoint closed sets
`A`, `B` by a clopen set. For each component `K` of `Bᶜ` (a maximal order-convex subset) meeting
`A`, the clopen cuts below and above `A ∩ K` give a clopen `J(K)` with `A ∩ K ⊆ J(K) ⊆ K`; the
union of the `J(K)` is the separating clopen set.

## Main results

* `clopenSeparated_of_orderTopology`: a linearly ordered space with a clopen base is
  `ClopenSeparated`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology Order

namespace TopologyByExample.OpenProblems.Solutions.Kulesza

variable {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]

/-- The order-connected components of an open set are open. -/
theorem isOpen_ordConnectedComponent {U : Set X} (hU : IsOpen U) (x : X) :
    IsOpen (ordConnectedComponent U x) := by
  sorry

/-- The closure of an order-connected component of an open set `U` adds only points outside
`U`. -/
theorem closure_ordConnectedComponent_subset {U : Set X} (hU : IsOpen U) (x : X) :
    closure (ordConnectedComponent U x) ⊆ ordConnectedComponent U x ∪ Uᶜ := by
  sorry

/-- The cut below a point `a` of a clopen set `V`: the points `x < a` such that `[x, a] ⊄ V`.
It is clopen. -/
theorem isClopen_cutBelow {V : Set X} (hV : IsClopen V) {a : X} (ha : a ∈ V) :
    IsClopen {x | x < a ∧ ¬ Icc x a ⊆ V} := by
  sorry

/-- Left cut: a clopen set containing every strict lower bound of the component `K` of `Bᶜ`
through `x ∈ A`, and missing `A ∩ K`. -/
theorem exists_isClopen_left [ZeroDimensionalSpace X] {A B : Set X} (hA : IsClosed A)
    (hB : IsClosed B) (hAB : Disjoint A B) {x : X} (hx : x ∈ A) :
    ∃ D : Set X, IsClopen D ∧ (∀ y, (∀ k ∈ ordConnectedComponent Bᶜ x, y < k) → y ∈ D) ∧
      Disjoint D (A ∩ ordConnectedComponent Bᶜ x) := by
  sorry

/-- Right cut, the order dual of `exists_isClopen_left`. -/
theorem exists_isClopen_right [ZeroDimensionalSpace X] {A B : Set X} (hA : IsClosed A)
    (hB : IsClosed B) (hAB : Disjoint A B) {x : X} (hx : x ∈ A) :
    ∃ E : Set X, IsClopen E ∧ (∀ y, (∀ k ∈ ordConnectedComponent Bᶜ x, k < y) → y ∈ E) ∧
      Disjoint E (A ∩ ordConnectedComponent Bᶜ x) := by
  sorry

/-- A clopen set between `A ∩ K` and `K`, for the component `K` of `Bᶜ` through `x ∈ A`. -/
theorem exists_isClopen_between [ZeroDimensionalSpace X] {A B : Set X} (hA : IsClosed A)
    (hB : IsClosed B) (hAB : Disjoint A B) {x : X} (hx : x ∈ A) :
    ∃ J : Set X, IsClopen J ∧ A ∩ ordConnectedComponent Bᶜ x ⊆ J ∧
      J ⊆ ordConnectedComponent Bᶜ x := by
  sorry

/-- **Herrlich's lemma** (for spaces with a clopen base): a linearly ordered topological space
with a clopen base has large inductive dimension zero. -/
theorem clopenSeparated_of_orderTopology [ZeroDimensionalSpace X] : ClopenSeparated X := by
  sorry

end TopologyByExample.OpenProblems.Solutions.Kulesza
