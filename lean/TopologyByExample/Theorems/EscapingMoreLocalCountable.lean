/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EscapingMoreNeighbourhoods
public import TopologyByExample.Theorems.LocalProperties

/-!
# Countable neighbourhoods in pseudocompact spaces

In a completely regular pseudocompact space a countable neighbourhood
contains a compact neighbourhood by the regular closed argument.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenClusters

open Set Topology TopologicalSpace

variable {Y : Type*} [TopologicalSpace Y] [CompletelyRegularSpace Y] [PseudocompactSpace Y]

theorem local_countable [LocallyCountableSpace Y] : LocallyRelativelyCompactSpace Y := by
  constructor
  intro x
  obtain ⟨S, hs, hc⟩ := LocallyCountableSpace.out x
  obtain ⟨V, hv, hf, ht⟩ := exists_mem_nhds_isClosed_subset hs
  have he : closure (interior V) ⊆ S := (closure_minimal interior_subset hf).trans ht
  have : Countable (closure (interior V)) := (hc.mono he).to_subtype
  have : ParacompactSpace (closure (interior V)) :=
    paracompactSpace_of_regularSpace_of_lindelofSpace
  exact ⟨interior V, isOpen_interior, mem_interior_iff_mem_nhds.mpr hv,
    compact_closure isOpen_interior⟩

end TopologyByExample.OpenClusters
