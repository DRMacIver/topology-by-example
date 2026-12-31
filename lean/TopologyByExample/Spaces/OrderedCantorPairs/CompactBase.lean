/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrderedCantorPairs.Patch
public import Mathlib.Topology.Spectral.Prespectral
public import Mathlib.Topology.Connected.Separation
public import TopologyByExample.Theorems.DimensionPairs

/-!
# Compact open bases on ordered pair extensions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrderedCantorPairs.Extension

noncomputable section

variable {X : Type*} [TopologicalSpace X]

/-- The standard neighbourhoods need no countability hypothesis. -/
theorem compact_open_charts [CompactSpace X] [T2Space X] [ZeroDimensionalSpace X]
    (z : Extension X) :
    ∃ U : Set (Extension X), IsOpen U ∧ z ∈ U ∧ IsCompact U ∧ TotallySeparatedSpace U := by
  rcases z with x | e
  · let d := (embedding (X := X)).isEmbedding.toHomeomorph
    refine ⟨range base, embedding.isOpen_range, mem_range_self x,
      isCompact_range embedding.continuous, ?_⟩
    have := d.symm.isEmbedding.t2Space
    have := d.compactSpace
    have := d.totallyDisconnectedSpace
    infer_instance
  exact ⟨patch e, patch_open e, mem_insert _ _, patch_compact e, patch_separated e⟩

theorem prespectral [CompactSpace X] [T2Space X] [ZeroDimensionalSpace X] :
    PrespectralSpace (Extension X) := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) fun x V hx hv ↦ ?_⟩
  obtain ⟨U, ho, hx', hk, ht⟩ := compact_open_charts x
  have := isCompact_iff_compactSpace.mp hk
  let z : U := ⟨x, hx'⟩
  obtain ⟨B, hb, hz, hs⟩ := exists_isClopen_mem_of_isOpen
    (hv.preimage continuous_subtypeVal) (show z.val ∈ V from hx)
  exact ⟨_, ⟨ho.isOpenMap_subtypeVal B hb.2, hb.1.isCompact.image continuous_subtypeVal⟩,
    ⟨z, hz, rfl⟩, image_subset_iff.mpr hs⟩

end

end TopologyByExample.OrderedCantorPairs.Extension
