/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeltaSetSpaceCompact
public import TopologyByExample.Theorems.EverySubsetGDeltaOrder
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesCompactDim
import TopologyByExample.Theorems.EmbeddingHeredity
import Mathlib.Tactic.TypeStar

/-!
# Locally compact Δ-spaces and generalized orders

The countably compact result applies to each compact Hausdorff subspace
and therefore to compact neighbourhoods. Connected generalized orders
provide an application.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DeltaSetSpace
variable {X : Type*} [TopologicalSpace X]

/-- The Δ property is hereditary. -/
theorem subtype (h : DeltaSetSpace X) (S : Set X) : DeltaSetSpace S :=
  of_injective continuous_subtypeVal Subtype.val_injective h

/-- Every compact subset of a Hausdorff Δ-space is scattered. -/
theorem compact_scattered [T2Space X] (h : DeltaSetSpace X) {K : Set X} (hk : IsCompact K) :
    ScatteredSpace K := by
  have := isCompact_iff_compactSpace.mp hk
  exact (h.subtype K).scattered

/-- Compact connected subsets of a Hausdorff Δ-space have at most one point. -/
theorem punctiform [T2Space X] (h : DeltaSetSpace X) : PunctiformSpace X := by
  constructor
  intro K hk hp
  have := h.compact_scattered hk
  have : PreconnectedSpace K := Subtype.preconnectedSpace hp
  have := subsingleton_of_preconnected_totallyDisconnected (α := K)
  exact fun x hx y hy ↦ congrArg Subtype.val (Subsingleton.elim (⟨x, hx⟩ : K) ⟨y, hy⟩)

/-- Compact neighbourhoods in a Hausdorff Δ-space give scatteredness. -/
theorem scattered_of_weakly_locally_compact [WeaklyLocallyCompactSpace X] [T2Space X]
    (h : DeltaSetSpace X) : ScatteredSpace X := by
  refine scatteredSpace_iff_exists_isolated.mpr fun S hs ↦ ?_
  obtain ⟨x, hx⟩ := hs
  obtain ⟨K, hk, hxk⟩ := exists_compact_mem_nhds x
  have := h.compact_scattered hk
  have hi : (interior K ∩ S).Nonempty := ⟨x, mem_interior_iff_mem_nhds.mpr hxk, hx⟩
  have hs' : interior K ∩ S ⊆ range (Subtype.val : K → X) := by
    rw [Subtype.range_coe]
    exact inter_subset_left.trans interior_subset
  obtain ⟨y, hy, U, hu, hy'⟩ := ScatteredSpace.exists_isolated_of_isEmbedding
    IsEmbedding.subtypeVal hs' hi
  exact ⟨y, hy.2, U ∩ interior K, inter_mem hu (isOpen_interior.mem_nhds hy.1),
    fun _ hz ↦ hy' ⟨hz.1.1, hz.1.2, hz.2⟩⟩

end TopologyByExample.DeltaSetSpace

namespace TopologyByExample

/-- Every preconnected subspace inherits punctiformity and is locally compact. -/
theorem PunctiformSpace.totallyDisconnected {X : Type*} [TopologicalSpace X]
    [GeneralizedOrderedSpace X] [PunctiformSpace X] : TotallyDisconnectedSpace X := by
  constructor
  intro S _ hc
  have : GeneralizedOrderedSpace S := generalizedOrdered_of_embedding IsEmbedding.subtypeVal
  have : PreconnectedSpace S := Subtype.preconnectedSpace hc
  obtain ⟨o, ho⟩ := GeneralizedOrderedSpace.orderable_of_connected (X := S)
  have : PunctiformSpace S :=
    punctiformSpace_of_injective Subtype.val_injective continuous_subtypeVal
  have : LocallyCompactSpace S := locallyCompactSpace_of_preconnectedSpace_orderTopology
  have : TotallyDisconnectedSpace S := PolishSpaces.locallyCompact_t2_punctiform_totallyDisconnected
  have := subsingleton_of_preconnected_totallyDisconnected (α := S)
  exact fun x hx y hy ↦ congrArg Subtype.val (Subsingleton.elim (⟨x, hx⟩ : S) ⟨y, hy⟩)

end TopologyByExample
