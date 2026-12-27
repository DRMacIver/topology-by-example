/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EscapingMoreDetection
public import TopologyByExample.Theorems.EscapingMoreDense
public import TopologyByExample.Theorems.BaireIsolated
public import TopologyByExample.Theorems.DomainTheoryCore

/-!
# Homeomorphisms of locally countable Baire spaces

Local countability and the Baire property give the dense isolated
points used in both arguments.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IsolatedSequences

open Set Topology TopologicalSpace

variable {Y : Type*} [TopologicalSpace Y]

theorem compact_sequential [T2Space Y] [SequentialSpace Y] [CompactOpenHomeoGroup Y]
    (h : Dense {x : Y | IsOpen {x}}) (hn : ¬ DiscreteTopology Y) : CompactSpace Y :=
  compact_of_detection h (fun _ h ↦ h) hn (Detects.sequential _)

variable [BaireSpace Y] [LocallyCountableSpace Y]

theorem compact_baire [T2Space Y] [SequentialSpace Y] [CompactOpenHomeoGroup Y]
    (hn : ¬ DiscreteTopology Y) : CompactSpace Y := by
  have : TDSpace Y := tdSpace_of_t1Space
  exact compact_sequential TDSpace.dense_isolated_of_baire_locallyCountable hn

theorem discrete_baire [TDSpace Y] [SeparableSpace Y] [CountableDenseHomogeneousSpace Y] :
    DiscreteTopology Y := by
  obtain ⟨D, hd, he⟩ := exists_countable_dense Y
  have h : {x : Y | IsOpen {x}} ⊆ D := fun _ hx ↦ he.mem_of_isOpen_singleton hx
  exact of_not_not fun hn ↦ not_cdh TDSpace.dense_isolated_of_baire_locallyCountable
    (fun _ hx ↦ hx) (hd.mono h) hn inferInstance

end TopologyByExample.IsolatedSequences
