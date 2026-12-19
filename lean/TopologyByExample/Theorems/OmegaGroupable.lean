/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GammaSelection

/-!
# Grouping ω-covers

Each sufficiently late block must have a single member covering the prescribed
finite set. The witnessing member may depend on the finite set and the block.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SelectionPrinciples

/-- An open ω-cover admitting a partition into finite nonempty blocks in which
every finite subset is covered by one member of each sufficiently late block. -/
def OmegaGroupable {X : Type*} [TopologicalSpace X] (U : Set (Set X)) : Prop :=
  U ∈ omegaCovers X ∧ ∃ B : ℕ → Set (Set X),
    (∀ n, (B n).Finite ∧ (B n).Nonempty) ∧ Pairwise (fun i j ↦ Disjoint (B i) (B j)) ∧
    (⋃ n, B n) = U ∧ ∀ s : Finset X, ∀ᶠ n in atTop, ∃ u ∈ B n, (s : Set X) ⊆ u

/-- Every open ω-cover has a groupable ω-subcover. -/
def OmegaChooseGroupable (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ U ∈ omegaCovers X, ∃ V ⊆ U, OmegaGroupable V

end TopologyByExample.SelectionPrinciples
