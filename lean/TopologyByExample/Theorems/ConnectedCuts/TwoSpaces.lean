/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.EveryCut
import TopologyByExample.Operators.Sum
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers

/-!
# Matching pairs between two spaces

Put the two endpoint spaces side by side in a topological sum. Closed
discreteness of the diagram passes to the square of this sum, so one
continuous binary function can realize any prescribed cuts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open Topology

variable {X Y : Type*} {p : Coordinate → X} {q : Coordinate → Y}

theorem sum_matching (hp : Injective p) (hq : Injective q) :
    Matching (Sum.inl ∘ p : Coordinate → X ⊕ Y) (Sum.inr ∘ q) := by
  refine ⟨Sum.inl_injective.comp hp, Sum.inr_injective.comp hq, disjoint_left.mpr ?_⟩
  rintro _ ⟨i, rfl⟩ ⟨j, hj⟩
  exact Sum.inr_ne_inl hj

variable [TopologicalSpace X] [TopologicalSpace Y]
  [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [T2Space X] [T2Space Y]
  [LocallyCompactSpace X] [LocallyCompactSpace Y]
  [SecondCountableTopology X] [SecondCountableTopology Y]

theorem all_cuts_sum (hp : Injective p) (hq : Injective q)
    (hc : IsClosed (range (fun i ↦ (p i, q i)))) (hd : IsDiscrete (range (fun i ↦ (p i, q i)))) :
    cutSet (Sum.inl ∘ p : Coordinate → X ⊕ Y) (Sum.inr ∘ q) = univ := by
  let e : X × Y → (X ⊕ Y) × (X ⊕ Y) := Prod.map Sum.inl Sum.inr
  have he : IsClosedEmbedding e := IsClosedEmbedding.inl.prodMap IsClosedEmbedding.inr
  have he' : range (pair (Sum.inl ∘ p : Coordinate → X ⊕ Y) (Sum.inr ∘ q)) =
      e '' range (fun i ↦ (p i, q i)) := Set.range_comp e (fun i ↦ (p i, q i))
  apply (sum_matching hp hq).all_cuts
  · rw [he']
    exact he.isClosedMap _ hc
  · rw [he']
    exact hd.image he.isInducing

theorem all_cuts_sum_of_subgroup (hp : Injective p) (hq : Injective q)
    (hs : (subgroup : Set Bits) ⊆ cutSet (Sum.inl ∘ p : Coordinate → X ⊕ Y)
      (Sum.inr ∘ q)) :
    cutSet (Sum.inl ∘ p : Coordinate → X ⊕ Y) (Sum.inr ∘ q) = univ :=
  (sum_matching hp hq).all_cuts_of_subgroup hs

end TopologyByExample.ConnectedCuts.Boolean
