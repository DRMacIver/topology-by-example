/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.Disconnectedness

/-!
# Local compactness and paths in locally connected metrizable spaces

The interior of a compact subset of a metrizable space is completely metrizable.
In a locally connected space with only constant paths it must therefore be discrete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- In a locally connected metrizable space without isolated points, the absence of
nonconstant paths precludes compact neighbourhoods. -/
theorem nowhereLocallyCompact_of_locallyConnected_pathless_noIsolated {X : Type*}
    [TopologicalSpace X] [MetrizableSpace X] [LocallyConnectedSpace X]
    [TotallyPathDisconnectedSpace X] (hi : ¬ HasIsolatedPoint X) :
    NowhereLocallyCompactSpace X := by
  refine ⟨fun K hk ↦ eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_⟩
  have he : IsOpenEmbedding (Set.inclusion (interior_subset (s := K))) :=
    .inclusion _ (isOpen_interior.preimage continuous_subtypeVal)
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : LocallyCompactSpace (interior K) := he.locallyCompactSpace
  have : IsCompletelyMetrizableSpace (interior K) :=
    isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
  have : LocallyConnectedSpace (interior K) := isOpen_interior.locallyConnectedSpace
  have : TotallyPathDisconnectedSpace (interior K) :=
    TotallyPathDisconnectedSpace.of_injective Subtype.val_injective continuous_subtypeVal
  have : DiscreteTopology (interior K) :=
    PolishSpaces.locallyConnected_completelyMetrizable_totallyPathDisconnected_discrete
  refine hi ⟨x, ?_⟩
  simpa using isOpen_interior.isOpenEmbedding_subtypeVal.isOpenMap
    _ (isOpen_discrete ({⟨x, hx⟩} : Set (interior K)))

end TopologyByExample
