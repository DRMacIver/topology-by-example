/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactBoundedImages
public import TopologyByExample.Theorems.UniqueSequentialLimits
import Mathlib.Tactic.TypeStar

/-!
# Countable covers by compact-bounded subspaces

Compact pieces carry whole images in KC targets of countable π-weight.
The compact-subspace test for functional countability extends to countable
covers by compact-bounded subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- One compact set maps onto a KC target of countable π-weight if the map has dense range. -/
theorem CompactBoundedSpace.exists_compact_onto [CountablePiWeight Y] [KCSpace Y]
    (h : CompactBoundedSpace X) {f : X → Y} (hf : Continuous f) (hd : DenseRange f) :
    ∃ K : Set X, IsCompact K ∧ f '' K = univ := by
  obtain ⟨K, hk, hd'⟩ := h.exists_compact_dense_image hf hd
  exact ⟨K, hk, (KCSpace.isClosed_of_isCompact _ (hk.image hf)).dense_iff.mp hd'⟩

/-- A countable compact-bounded cover reduces functional countability to compact subsets. -/
theorem FunctionallyCountable.of_compactBounded_cover [Countable ι] (S : ι → Set X)
    (h : ∀ i, CompactBoundedSpace (S i)) (hs : ∀ x, ∃ i, x ∈ S i)
    (hc : ∀ K : Set X, IsCompact K → FunctionallyCountable K) : FunctionallyCountable X := by
  refine FunctionallyCountable.of_cover S (fun i ↦ (h i).functionallyCountable ?_) hs
  intro K hk
  exact (FunctionallyCountable.invariant (IsEmbedding.subtypeVal.homeomorphImage K)).mpr
    (hc _ (hk.image continuous_subtypeVal))

end TopologyByExample
