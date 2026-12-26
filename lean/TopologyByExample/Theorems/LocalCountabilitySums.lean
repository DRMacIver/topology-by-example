/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalCountabilityMaps
import Mathlib.Tactic.TypeStar

/-!
# Local countability in disjoint sums

A summand is open and closed. Take neighbourhoods inside one summand
and use the appropriate subspace theorem for the converse.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A disjoint sum has local second countability iff both summands do. -/
theorem LocallySecondCountableSpace.sum_iff :
    LocallySecondCountableSpace (X ⊕ Y) ↔
      LocallySecondCountableSpace X ∧ LocallySecondCountableSpace Y := by
  constructor
  · intro h
    exact ⟨of_embedding (IsEmbedding.inl (Y := Y)), of_embedding (IsEmbedding.inr (X := X))⟩
  rintro ⟨h, k⟩
  exact h.sum k
    (fun S ↦ (Homeomorph.secondCountableTopology_iff (IsEmbedding.inl.homeomorphImage S)).mp)
    (fun S ↦ (Homeomorph.secondCountableTopology_iff (IsEmbedding.inr.homeomorphImage S)).mp)

/-- A disjoint sum has local countable k-networks iff both summands do. -/
theorem LocallyCountableKNetwork.sum_iff :
    LocallyCountableKNetwork (X ⊕ Y) ↔
      LocallyCountableKNetwork X ∧ LocallyCountableKNetwork Y := by
  constructor
  · intro h
    exact ⟨of_embedding (IsEmbedding.inl (Y := Y)), of_embedding (IsEmbedding.inr (X := X))⟩
  rintro ⟨h, k⟩
  exact h.sum k
    (fun S ↦ (CountableKNetwork.invariant (IsEmbedding.inl.homeomorphImage S)).mp)
    (fun S ↦ (CountableKNetwork.invariant (IsEmbedding.inr.homeomorphImage S)).mp)

/-- A disjoint sum has local countable networks iff both summands do. -/
theorem LocallyCountableNetwork.sum_iff :
    LocallyCountableNetwork (X ⊕ Y) ↔
      LocallyCountableNetwork X ∧ LocallyCountableNetwork Y := by
  constructor
  · intro h
    exact ⟨of_embedding (IsEmbedding.inl (Y := Y)), of_embedding (IsEmbedding.inr (X := X))⟩
  rintro ⟨h, k⟩
  exact h.sum k
    (fun S ↦ (CountableNetwork.invariant (IsEmbedding.inl.homeomorphImage S)).mp)
    (fun S ↦ (CountableNetwork.invariant (IsEmbedding.inr.homeomorphImage S)).mp)

/-- A disjoint sum has local separability iff both summands do. -/
theorem LocallySeparableSpace.sum_iff :
    LocallySeparableSpace (X ⊕ Y) ↔
      LocallySeparableSpace X ∧ LocallySeparableSpace Y := by
  constructor
  · intro h
    exact ⟨of_openEmbedding (IsOpenEmbedding.inl (Y := Y)),
      of_openEmbedding (IsOpenEmbedding.inr (X := X))⟩
  rintro ⟨h, k⟩
  exact h.sum k
    (fun S ↦ (Homeomorph.separableSpace_iff (IsEmbedding.inl.homeomorphImage S)).mp)
    (fun S ↦ (Homeomorph.separableSpace_iff (IsEmbedding.inr.homeomorphImage S)).mp)

/-- A disjoint sum has the local countable chain condition iff both summands do. -/
theorem LocallyCCCSpace.sum_iff :
    LocallyCCCSpace (X ⊕ Y) ↔
      LocallyCCCSpace X ∧ LocallyCCCSpace Y := by
  constructor
  · intro h
    exact ⟨of_openEmbedding (IsOpenEmbedding.inl (Y := Y)),
      of_openEmbedding (IsOpenEmbedding.inr (X := X))⟩
  rintro ⟨h, k⟩
  exact h.sum k
    (fun S ↦ (Homeomorph.countableChainCondition_iff (IsEmbedding.inl.homeomorphImage S)).mp)
    (fun S ↦ (Homeomorph.countableChainCondition_iff (IsEmbedding.inr.homeomorphImage S)).mp)

/-- A disjoint sum has local Lindelöfness iff both summands do. -/
theorem LocallyLindelofSpace.sum_iff :
    LocallyLindelofSpace (X ⊕ Y) ↔
      LocallyLindelofSpace X ∧ LocallyLindelofSpace Y := by
  constructor
  · intro h
    exact ⟨of_closedEmbedding (IsClosedEmbedding.inl (Y := Y)),
      of_closedEmbedding (IsClosedEmbedding.inr (X := X))⟩
  rintro ⟨h, k⟩
  exact h.sum k
    (fun _ hp ↦ hp.image continuous_inl)
    (fun _ hp ↦ hp.image continuous_inr)

/-- A disjoint sum has local σ-compactness iff both summands do. -/
theorem LocallySigmaCompactSpace.sum_iff :
    LocallySigmaCompactSpace (X ⊕ Y) ↔
      LocallySigmaCompactSpace X ∧ LocallySigmaCompactSpace Y := by
  constructor
  · intro h
    exact ⟨of_closedEmbedding (IsClosedEmbedding.inl (Y := Y)),
      of_closedEmbedding (IsClosedEmbedding.inr (X := X))⟩
  rintro ⟨h, k⟩
  exact h.sum k
    (fun _ hp ↦ hp.image continuous_inl)
    (fun _ hp ↦ hp.image continuous_inr)

end TopologyByExample
