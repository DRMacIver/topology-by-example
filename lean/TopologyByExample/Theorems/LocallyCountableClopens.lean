/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.CompletelyRegular
public import TopologyByExample.Theorems.LocalProperties

/-!
# Regular spaces with countable neighbourhoods

A closed countable neighbourhood is regular and Lindelöf, hence normal and
completely regular. Its clopen sets contained in its interior remain clopen
in the ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- A regular space in which every point has a countable neighbourhood is zero-dimensional. -/
public theorem zeroDimensional_of_regular_locallyCountable {X : Type*} [TopologicalSpace X]
    [RegularSpace X] [LocallyCountableSpace X] : ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hU ↦ IsClopen.isOpen hU)
    fun x U hx hU ↦ ?_
  obtain ⟨A, ha, hac⟩ := LocallyCountableSpace.out x
  obtain ⟨K, hk, hkc, hks⟩ :=
    exists_mem_nhds_isClosed_subset (inter_mem (hU.mem_nhds hx) ha)
  have : Countable K := (hac.mono (hks.trans inter_subset_right)).to_subtype
  let p : K := ⟨x, mem_of_mem_nhds hk⟩
  have hp : p ∈ (Subtype.val : K → X) ⁻¹' interior K := mem_interior_iff_mem_nhds.mpr hk
  obtain ⟨B, hb, hpb, hbk⟩ :=
    exists_isClopen_mem_of_isOpen (isOpen_interior.preimage continuous_subtypeVal) hp
  refine ⟨Subtype.val '' B, ⟨hkc.isClosedEmbedding_subtypeVal.isClosedMap _ hb.isClosed, ?_⟩,
    ⟨p, hpb, rfl⟩, (Subtype.coe_image_subset K B).trans (hks.trans inter_subset_left)⟩
  apply isOpen_iff_mem_nhds.mpr
  rintro _ ⟨y, hy, rfl⟩
  have hky : K ∈ 𝓝 y.val := mem_interior_iff_mem_nhds.mp (hbk hy)
  rw [← nhdsWithin_eq_nhds.mpr hky, ← map_nhds_subtypeVal y]
  exact image_mem_map (hb.isOpen.mem_nhds hy)

end TopologyByExample
