/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DivisorTopology
public import TopologyByExample.Theorems.Metacompactness

/-!
# Covering obstruction for the divisor topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.DivisorTopology

/-- The divisor cover has no point-finite open refinement: the members meeting the
multiples of two all contain two, but each refinement member is finite. -/
theorem not_countablyMetacompactSpace : ¬ CountablyMetacompactSpace DivisorTopology := by
  intro h
  obtain ⟨V, hVo, hVU, hpf, hVref⟩ := h.pointFinite_refinement (range Iic) (countable_range _)
    (by rintro _ ⟨a, rfl⟩; exact isOpen_Iic a)
    (eq_univ_of_forall fun x ↦ mem_sUnion.2 ⟨Iic x, mem_range_self x, mem_Iic.2 le_rfl⟩)
  have hfin : ∀ v ∈ V, v.Finite := fun v hv ↦ by
    obtain ⟨_, ⟨a, rfl⟩, hva⟩ := hVref v hv
    exact (finite_Iic a).subset hva
  refine infinite_Ici_two (((hpf two).biUnion fun i _ ↦ hfin i i.property).subset
    fun x hx ↦ ?_)
  obtain ⟨v, hvV, hxv⟩ := mem_sUnion.1 (hVU ▸ mem_univ x)
  refine mem_iUnion₂.2 ⟨⟨v, hvV⟩, ?_, hxv⟩
  exact Topology.IsLowerSet.isOpen_iff_isLowerSet.1 (hVo v hvV) hx hxv

end TopologyByExample.DivisorTopology
