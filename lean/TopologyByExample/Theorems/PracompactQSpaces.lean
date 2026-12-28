/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountablyCompactQSpaces
public import TopologyByExample.Theorems.Pracompactness

/-!
# Countably pracompact Q-spaces

A set whose sequences cluster in the ambient Q-space is countable
by its decomposition into countably many closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.EverySubsetGDelta

variable {X : Type*} [TopologicalSpace X]

/-- A countably pracompact Q-space is separable. -/
theorem separable_of_countablyPracompact (h : EverySubsetGDelta X)
    (hp : CountablyPracompactSpace X) : SeparableSpace X := by
  obtain ⟨D, hd, hc⟩ := hp
  obtain ⟨F, hf, he⟩ := h.closed_cover D
  refine ⟨D, ?_, hd⟩
  rw [← he]
  refine countable_iUnion fun n ↦ ?_
  have : CountablyCompactSpace (F n) := by
    refine isCountablyCompact_univ_iff.mp (.of_seq_clusterPt fun u _ ↦ ?_)
    obtain ⟨x, hx⟩ := hc (Subtype.val ∘ u) fun i ↦
      ((subset_iUnion F n).trans he.subset) (u i).property
    have hxn := (hf n).mem_of_mapClusterPt hx (.of_forall fun i ↦ (u i).property)
    refine ⟨⟨x, hxn⟩, mem_univ _, ?_⟩
    rw [MapClusterPt, ← IsEmbedding.subtypeVal.isInducing.mapClusterPt_iff, MapClusterPt, map_map]
    exact hx
  exact countable_of_countablyCompact (h.of_injective continuous_subtypeVal Subtype.val_injective)

end TopologyByExample.EverySubsetGDelta
