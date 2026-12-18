/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# Compact components of countable normal metacompact spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [Countable X] [NormalSpace X] [MetacompactSpace X]

/-- Each component is ultraconnected and metacompact, hence compact. -/
theorem compact_component_of_countable_normal_metacompact (x : X) :
    IsCompact (connectedComponent x) := by
  have hc : IsClosed (connectedComponent x) := isClosed_connectedComponent
  have : NormalSpace (connectedComponent x) := hc.isClosedEmbedding_subtypeVal.normalSpace
  have : MetacompactSpace (connectedComponent x) :=
    hc.isClosedEmbedding_subtypeVal.metacompactSpace
  have : PreconnectedSpace (connectedComponent x) :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_connectedComponent
  have : StronglyConnectedSpace (connectedComponent x) :=
    stronglyConnectedSpace_of_preconnectedSpace_of_countable
  have : UltraconnectedSpace (connectedComponent x) :=
    ultraconnectedSpace_of_normalSpace_of_stronglyConnectedSpace
  exact isCompact_iff_compactSpace.mpr compactSpace_of_ultraconnectedSpace_of_metacompactSpace

/-- Local connectedness makes the compact components open. -/
theorem locallyRelativelyCompact_of_countable_normal_metacompact [LocallyConnectedSpace X] :
    LocallyRelativelyCompactSpace X := by
  refine ⟨fun x ↦ ⟨connectedComponent x, isOpen_connectedComponent, mem_connectedComponent, ?_⟩⟩
  rw [isClosed_connectedComponent.closure_eq]
  exact compact_component_of_countable_normal_metacompact x

end TopologyByExample
