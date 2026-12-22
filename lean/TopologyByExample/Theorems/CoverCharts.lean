/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.IsLocalHomeomorph
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.CompactDispersionRemainder

/-!
# Countable dimension and local contractibility under local homeomorphisms

For countable dimension one needs only countably many charts on the target.
For local contractibility one can work in a single chart at a time.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CoverCharts

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
  (hf : IsLocalHomeomorph f) (hs : Function.Surjective f)

include hf hs

/-- A Lindelöf image under a local homeomorphism inherits countable dimension. -/
theorem countableDimensional [LindelofSpace Y] [CountableDimensionalSpace X] :
    CountableDimensionalSpace Y := by
  choose e hx he using hf
  have hcov : univ ⊆ ⋃ x, (e x).target := by
    intro y _
    obtain ⟨x, rfl⟩ := hs y
    rw [he x]
    exact mem_iUnion.mpr ⟨x, (e x).map_source (hx x)⟩
  obtain ⟨S, hS, h⟩ := isLindelof_univ.elim_countable_subcover (fun x ↦ (e x).target)
    (fun x ↦ (e x).open_target) hcov
  have := hS.to_subtype
  refine PolishSpaces.countableDimensional_of_countable_cover (fun x : S ↦ (e x).target)
    (eq_univ_of_forall fun y ↦ ?_) fun x ↦ ?_
  · obtain ⟨x, hxS, hy⟩ := mem_iUnion₂.mp (h (mem_univ y))
    exact mem_iUnion.mpr ⟨⟨x, hxS⟩, hy⟩
  · exact PolishSpaces.countableDimensionalSpace_of_isEmbedding
      (IsEmbedding.subtypeVal.comp (e x).toHomeomorphSourceTarget.symm.isEmbedding)

/-- Inside a sheet, an open contractible neighbourhood projects homeomorphically. -/
theorem localContractible (h : LocalHomotopy.LocalContractible X) :
    LocalHomotopy.LocalContractible Y := by
  intro y U hu
  obtain ⟨x, rfl⟩ := hs y
  obtain ⟨e, hx, he⟩ := hf x
  have hn := inter_mem (e.open_source.mem_nhds hx)
    (hf.continuous.continuousAt.preimage_mem_nhds hu)
  obtain ⟨V, hv, ho, hV, hc⟩ := h x _ hn
  refine ⟨f '' V, hf.isOpenMap.image_mem_nhds hv, hf.isOpenMap _ ho,
    image_subset_iff.mpr (hV.trans inter_subset_right), ?_⟩
  exact (e.homeomorphOfImageSubsetSource (hV.trans inter_subset_left)
    (show e '' V = f '' V by rw [he])).contractibleSpace_iff.mp hc

end TopologyByExample.CoverCharts
