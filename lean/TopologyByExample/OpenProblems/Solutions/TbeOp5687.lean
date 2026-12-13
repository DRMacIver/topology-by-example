/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ
public import TopologyByExample.OpenProblems.Solutions.Sweep30BConstructions
public import TopologyByExample.Spaces.OpcHewittCondensations

/-!
# TBE-OP-5687: One-point compactification of Hewitt telophase is not separable

`OpcHewittTelophase` is `OnePoint HewittTelophase`, where `HewittTelophase` is a
`HewittBaseCondensation.Condensed` space. Since `OnePoint.coe` embeds `HewittTelophase` openly
into `OpcHewittTelophase`, separability of `OpcHewittTelophase` would imply separability of
`HewittTelophase`, contradicting `hewittBaseCondensation_not_separableSpace`. This is a short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5687

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BConstructions

/-- TBE-OP-5687: `OpcHewittTelophase` is not separable. -/
theorem disproved : ¬ FrontierMined.PartialMatchOpcHewittTelophaseHasSeparable := by
  intro h
  have : SeparableSpace OpcHewittTelophase := h
  obtain ⟨D, hDcount, hDdense⟩ := exists_countable_dense OpcHewittTelophase
  have hsep : SeparableSpace HewittTelophase := by
    refine ⟨⟨((↑) : HewittTelophase → OpcHewittTelophase) ⁻¹' D,
      hDcount.preimage OnePoint.coe_injective, ?_⟩⟩
    rw [dense_iff_inter_open]
    intro U hU hUne
    obtain ⟨_, ⟨x, hxU, rfl⟩, hxD⟩ := hDdense.inter_open_nonempty
      (((↑) : HewittTelophase → OpcHewittTelophase) '' U)
      (OnePoint.isOpenEmbedding_coe.isOpenMap U hU) (hUne.image _)
    exact ⟨x, hxU, hxD⟩
  exact hewittBaseCondensation_not_separableSpace _ hsep

end TopologyByExample.OpenProblems.Solutions.TbeOp5687
