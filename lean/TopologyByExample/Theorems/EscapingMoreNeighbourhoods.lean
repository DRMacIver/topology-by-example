/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EscapingMoreRegularClosed
public import TopologyByExample.Theorems.PseudocompactMeta
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.Paracompactness

/-!
# Pseudometrizable neighbourhoods under pseudocompactness

Close a smaller open set. Paracompactness of the closure converts
its pseudocompactness to compactness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenClusters

open Set Topology TopologicalSpace

variable {Y : Type*} [TopologicalSpace Y] [CompletelyRegularSpace Y] [PseudocompactSpace Y]

theorem compact_closure {U : Set Y} (hu : IsOpen U) [ParacompactSpace (closure U)] :
    IsCompact (closure U) := by
  have := regular_closed hu
  exact isCompact_iff_compactSpace.mpr compactSpace_of_pseudocompact_metacompact

theorem local_metric [LocallyPseudoMetrizableSpace Y] : LocallyRelativelyCompactSpace Y := by
  constructor
  intro x
  obtain ⟨S, hs, hm⟩ := LocallyPseudoMetrizableSpace.out x
  obtain ⟨V, hv, hc, ht⟩ := exists_mem_nhds_isClosed_subset hs
  have he : closure (interior V) ⊆ S := (closure_minimal interior_subset hc).trans ht
  have : PseudoMetrizableSpace (closure (interior V)) :=
    (IsEmbedding.inclusion he).isInducing.pseudoMetrizableSpace
  have : ParacompactSpace (closure (interior V)) := paracompactSpace_of_pseudoMetrizableSpace
  exact ⟨interior V, isOpen_interior, mem_interior_iff_mem_nhds.mpr hv,
    compact_closure isOpen_interior⟩

end TopologyByExample.OpenClusters
