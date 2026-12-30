/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.PseudoProperties
public import Mathlib.Topology.Connected.LocallyPathConnected
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.QuotientImplicationsMore
import TopologyByExample.Theorems.TinyBundle057

/-!
# Local path connectedness from core compactness

A connected open pseudometrizable neighbourhood in a core-compact, locally connected
space has compact neighbourhoods and hence is path connected.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A paracompact open subspace of a core-compact space is weakly locally compact. -/
theorem CoreCompactSpace.weaklyLocallyCompact_of_isOpen [CoreCompactSpace X]
    {U : Set X} (ho : IsOpen U) [ParacompactSpace U] : WeaklyLocallyCompactSpace U where
  exists_compact_mem_nhds a := by
    obtain ⟨C, -, hc, hn⟩ := SatQ.exists_compact_nhds_of_paracompact ho a.property
    refine ⟨C, IsEmbedding.subtypeVal.isCompact_iff.mpr hc, ?_⟩
    simpa only [mem_map, preimage_image_eq _ Subtype.val_injective] using
      (continuous_subtypeVal.tendsto a) hn

/-- Under local pseudometrizability and core compactness, local connectedness already
gives local path connectedness. -/
theorem CoreCompactSpace.locallyPathConnected_of_locallyPseudoMetrizable
    [CoreCompactSpace X] [LocallyPseudoMetrizableSpace X] [LocallyConnectedSpace X] :
    LocallyPathConnectedSpace X where
  path_connected_basis x := by
    rw [hasBasis_self]
    intro N hn
    obtain ⟨B, hb, hB⟩ := LocallyPseudoMetrizableSpace.out x
    obtain ⟨U, hu, ho, hx, hc⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp inferInstance x _ (inter_mem hn hb)
    have : PseudoMetrizableSpace U :=
      (IsEmbedding.inclusion (hu.trans inter_subset_right)).isInducing.pseudoMetrizableSpace
    have := paracompactSpace_of_pseudoMetrizableSpace (X := U)
    have := weaklyLocallyCompact_of_isOpen ho
    have := ho.locallyConnectedSpace
    have := QuotientImplications.locallyPathConnectedSpace_of_pseudoMetrizable (X := U)
    refine ⟨U, ho.mem_nhds hx, isPathConnected_iff_pathConnectedSpace.mpr ?_,
      hu.trans inter_subset_left⟩
    exact pathConnectedSpace_iff_connectedSpace.mpr (isConnected_iff_connectedSpace.mp hc)

end TopologyByExample
