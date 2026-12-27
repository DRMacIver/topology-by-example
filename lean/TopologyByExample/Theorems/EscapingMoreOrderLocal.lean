/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EscapingMoreNeighbourhoods
public import TopologyByExample.Theorems.LeafBundle022
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.LocalOrder

/-!
# Ordered neighbourhoods under pseudocompactness

A smaller regular closed neighbourhood is Lindelöf by the ordered
countable chain condition theorem, and is therefore compact.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenClusters

open Set Topology TopologicalSpace

variable {Y : Type*} [TopologicalSpace Y] [CompletelyRegularSpace Y] [PseudocompactSpace Y]

theorem local_order [LocallyOrderableSpace Y]
    (hc : ∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : LocallyRelativelyCompactSpace Y := by
  constructor
  intro x
  obtain ⟨S, hs, ho⟩ := LocallyOrderableSpace.out x
  have : GeneralizedOrderedSpace S := generalizedOrdered_of_orderable ho
  have : GeneralizedOrderedSpace (interior S) :=
    generalizedOrdered_of_embedding (IsEmbedding.inclusion interior_subset)
  have : HereditarilyLindelofSpace (interior S) :=
    GeneralizedOrderedSpace.hereditarilyLindelof
      (ccc_of_isOpenEmbedding isOpen_interior.isOpenEmbedding_subtypeVal hc)
  obtain ⟨V, hv, hf, ht⟩ := exists_mem_nhds_isClosed_subset (interior_mem_nhds.mpr hs)
  have he : closure (interior V) ⊆ interior S := (closure_minimal interior_subset hf).trans ht
  have : LindelofSpace (closure (interior V)) :=
    ⟨(IsEmbedding.inclusion he).isLindelof_iff.mpr (HereditarilyLindelofSpace.isLindelof _)⟩
  have : ParacompactSpace (closure (interior V)) :=
    paracompactSpace_of_regularSpace_of_lindelofSpace
  exact ⟨interior V, isOpen_interior, mem_interior_iff_mem_nhds.mpr hv,
    compact_closure isOpen_interior⟩

end TopologyByExample.OpenClusters
