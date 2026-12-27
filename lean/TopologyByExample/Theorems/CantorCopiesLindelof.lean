/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorCopies
public import TopologyByExample.Theorems.LindelofDeleted
public import TopologyByExample.Cardinals.StandardQualitative

/-!
# Compacta in spaces with Lindelöf deleted square

A compact subset has a countable network under the
Hausdorff and deleted-square hypotheses, so is metrizable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [T2Space X]

/-- Each compact subspace of a Hausdorff space with Lindelöf
deleted square is metrizable. -/
theorem LindelofDeletedSquare.metrizable_compact (h : LindelofDeletedSquare X)
    {K : Set X} (hk : IsCompact K) : MetrizableSpace K := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have hd : LindelofDeletedSquare K := h.of_closedEmbedding hk.isClosed.isClosedEmbedding_subtypeVal
  have hs : LindelofSigma K :=
    ⟨{univ}, countable_singleton _, fun x ↦ ⟨univ, mem_univ x, isCompact_univ,
      fun _ hu ↦ ⟨_, rfl, Subset.rfl, subset_of_mem_nhdsSet hu⟩⟩⟩
  have := hs.network_of_deleted_square hd
  have : SecondCountableTopology K := Cardinals.Standard.secondCountable_of_compact
  exact metrizableSpace_of_t3_secondCountable K

/-- In a Hausdorff space with Lindelöf deleted square, an
uncountable compact subset forces a Cantor copy. -/
theorem CompactSetsCountable.of_deleted_square (h : LindelofDeletedSquare X)
    (hn : ¬ ContainsCantorSet X) : CompactSetsCountable X := by
  intro K hk
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have := h.metrizable_compact hk
  by_contra hu
  exact hn ((ContainsCantorSet.of_compact_metrizable (X := K)
    (fun hc ↦ hu hc.to_set)).embedding IsEmbedding.subtypeVal)

end TopologyByExample
