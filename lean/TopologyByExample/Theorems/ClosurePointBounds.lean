/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.AlmostHereditaryPoints
public import TopologyByExample.Cardinals.AlmostHereditaryMaps
public import TopologyByExample.Cardinals.AlmostHereditaryProduct
import Mathlib.Tactic.TypeStar

/-!
# Countability bounds from closure selections

Specialize the cardinal estimates for almost hereditary Lindelöf
degree and closed pseudocharacter to countable families.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

open Cardinals Cardinal

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

namespace AlmostHereditarilyLindelof

/-- A disjoint open family is countable. -/
theorem ccc (h : AlmostHereditarilyLindelof X) :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  cellularity_eq_aleph0_iff.mp (le_antisymm ((cellularity_le_almostHereditaryLindelof X).trans_eq
    (almostHereditaryLindelof_eq_aleph0_iff.mpr h)) (aleph0_le_cellularity X))

/-- Open embeddings preserve the selection property in the reverse direction. -/
theorem of_openEmbedding {f : X → Y} (hf : IsOpenEmbedding f)
    (h : AlmostHereditarilyLindelof Y) : AlmostHereditarilyLindelof X :=
  almostHereditaryLindelof_eq_aleph0_iff.mp
    (le_antisymm ((almostHereditaryLindelof_le_of_openEmbedding hf).trans_eq
      (almostHereditaryLindelof_eq_aleph0_iff.mpr h)) (aleph0_le_almostHereditaryLindelof X))

/-- In Hausdorff spaces the points are Gδ. -/
theorem gdeltaPoints [T2Space X] (h : AlmostHereditarilyLindelof X) :
    ∀ x : X, IsGδ ({x} : Set X) :=
  pseudocharacter_eq_aleph0_iff.mp (le_antisymm
    ((pseudocharacter_le_almostHereditaryLindelof X).trans_eq
      (almostHereditaryLindelof_eq_aleph0_iff.mpr h)) (aleph0_le_pseudocharacter X))

/-- Urysohn separation suffices for countable closed pseudocharacter. -/
theorem closedPoints [T25Space X] (h : AlmostHereditarilyLindelof X) :
    CountableClosedPseudocharacter X :=
  closedPseudocharacter_eq_aleph0_iff.mp (le_antisymm
    ((closedPseudocharacter_le_almostHereditaryLindelof X).trans_eq
      (almostHereditaryLindelof_eq_aleph0_iff.mpr h)) (aleph0_le_closedPseudocharacter X))

/-- Finite sums preserve and reflect almost hereditary Lindelöfness. -/
theorem sum_iff : AlmostHereditarilyLindelof (X ⊕ Y) ↔
    AlmostHereditarilyLindelof X ∧ AlmostHereditarilyLindelof Y := by
  refine ⟨fun h ↦ ⟨of_openEmbedding IsOpenEmbedding.inl h,
    of_openEmbedding IsOpenEmbedding.inr h⟩, fun h ↦ ?_⟩
  rw [← almostHereditaryLindelof_eq_aleph0_iff, almostHereditaryLindelof_sum,
    almostHereditaryLindelof_eq_aleph0_iff.mpr h.1, almostHereditaryLindelof_eq_aleph0_iff.mpr h.2,
    max_self]

/-- Products with a countable-network factor preserve the selection. -/
theorem prod [CountableNetwork Y] (h : AlmostHereditarilyLindelof X) :
    AlmostHereditarilyLindelof (X × Y) := by
  apply almostHereditaryLindelof_eq_aleph0_iff.mp
  apply le_antisymm _ (aleph0_le_almostHereditaryLindelof _)
  refine (almostHereditaryLindelof_prod_le _ _).trans ?_
  rw [almostHereditaryLindelof_eq_aleph0_iff.mpr h, networkWeight_eq_aleph0_iff.mpr
    (inferInstance : CountableNetwork Y), max_self]

end AlmostHereditarilyLindelof

namespace CountableClosedPseudocharacter

/-- A countable neighbourhood basis in a Hausdorff space suffices. -/
theorem of_firstCountable [T2Space X] [FirstCountableTopology X] :
    CountableClosedPseudocharacter X :=
  closedPseudocharacter_eq_aleph0_iff.mp (le_antisymm
    ((closedPseudocharacter_le_character X).trans_eq
      (character_eq_aleph0_iff.mpr inferInstance)) (aleph0_le_closedPseudocharacter X))

/-- In a regular T₁ space shrink the original neighbourhoods. -/
theorem of_regular [RegularSpace X] [T1Space X] (h : ∀ x : X, IsGδ ({x} : Set X)) :
    CountableClosedPseudocharacter X :=
  closedPseudocharacter_eq_aleph0_iff.mp (le_antisymm
    ((closedPseudocharacter_le_pseudocharacter X).trans_eq (pseudocharacter_eq_aleph0_iff.mpr h))
    (aleph0_le_closedPseudocharacter X))

/-- Lindelöfness and Hausdorff separation replace shrinking. -/
theorem of_lindelof [LindelofSpace X] [T2Space X] (h : ∀ x : X, IsGδ ({x} : Set X)) :
    CountableClosedPseudocharacter X := by
  refine closedPseudocharacter_eq_aleph0_iff.mp (le_antisymm
    ((closedPseudocharacter_le X).trans ?_) (aleph0_le_closedPseudocharacter X))
  rw [lindelofDegree_eq_aleph0_iff.mpr (inferInstance : LindelofSpace X),
    pseudocharacter_eq_aleph0_iff.mpr h, max_self]

end CountableClosedPseudocharacter

end TopologyByExample
