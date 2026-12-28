/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SigmaLocallyFinitePiBase
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.LocalCountability

/-!
# Local π-weight of P-spaces

Intersect the neighbourhoods witnessing local finiteness at each level
of a σ-locally finite π-base. The intersection contains an open
neighbourhood meeting only countably many members of the π-base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SigmaLocallyFinitePiBase

variable {X : Type*} [TopologicalSpace X] [PSpace X]

/-- In a P-space each point has an open neighbourhood of countable π-weight. -/
theorem exists_open_of_pSpace (h : SigmaLocallyFinitePiBase X) (x : X) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ CountablePiWeight U := by
  obtain ⟨B, hb, hl⟩ := h
  choose V hv hf using fun n ↦ hl n x
  let U := ⋂ n, interior (V n)
  have ho : IsOpen U := PSpace.isOpen_iInter _ fun _ ↦ isOpen_interior
  have hx : x ∈ U := mem_iInter.mpr fun n ↦ mem_interior_iff_mem_nhds.mpr (hv n)
  let S := {W ∈ ⋃ n, B n | W ⊆ U}
  have hs : S.Countable := by
    refine (countable_iUnion fun n ↦ ((hf n).image Subtype.val).countable).mono ?_
    rintro W ⟨hw, hm⟩
    obtain ⟨y, hy⟩ := (hb.1 _ hw).2
    obtain ⟨n, hn⟩ := mem_iUnion.mp hw
    exact mem_iUnion.mpr ⟨n, ⟨W, hn⟩, ⟨y, hy, interior_subset (mem_iInter.mp (hm hy) n)⟩, rfl⟩
  refine ⟨U, ho, hx, ⟨_, ⟨?_, ?_⟩, hs.image (Set.preimage (Subtype.val : U → X))⟩⟩
  · rintro _ ⟨W, ⟨hw, hm⟩, rfl⟩
    obtain ⟨hw, y, hy⟩ := hb.1 W hw
    exact ⟨hw.preimage continuous_subtypeVal, ⟨y, hm hy⟩, hy⟩
  intro A ha hn
  obtain ⟨W, hw, hm⟩ := hb.2 _ (ho.isOpenEmbedding_subtypeVal.isOpenMap _ ha)
    (hn.image Subtype.val)
  have hu : W ⊆ U := hm.trans (image_subset_iff.mpr fun y _ ↦ y.property)
  exact ⟨_, mem_image_of_mem _ (show W ∈ S from ⟨hw, hu⟩),
    fun _ hy ↦ Subtype.val_injective.mem_set_image.mp (hm hy)⟩

/-- P-spaces with σ-locally finite π-bases are locally separable. -/
theorem locallySeparable_of_pSpace (h : SigmaLocallyFinitePiBase X) :
    LocallySeparableSpace X := by
  constructor
  intro x
  obtain ⟨U, ho, hx, _⟩ := h.exists_open_of_pSpace x
  exact ⟨U, ho.mem_nhds hx, CountablePiWeight.separable⟩

end TopologyByExample.SigmaLocallyFinitePiBase
