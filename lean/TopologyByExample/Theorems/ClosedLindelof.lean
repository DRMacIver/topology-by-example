/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PSpaces
public import Mathlib.Topology.Compactness.Lindelof

/-!
# Closed maps with Lindelöf fibres

The inverse image of a Lindelöf set is Lindelöf under a closed
map with Lindelöf fibres. A useful example is the projection
from a product with a Lindelöf factor onto a P-space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Closed maps with Lindelöf fibres pull back Lindelöf sets. -/
theorem isLindelof_preimage_of_closedMap {f : X → Y} (hf : IsClosedMap f)
    (hl : ∀ y, IsLindelof (f ⁻¹' {y})) {S : Set Y} (hs : IsLindelof S) :
    IsLindelof (f ⁻¹' S) := by
  refine isLindelof_iff_countable_subcover.mpr fun U ho hc ↦ ?_
  choose I hi he using fun y : S ↦ (hl y.val).elim_countable_subcover U ho
    (fun x hx ↦ hc (show f x ∈ S from (show f x = y.val from hx).symm ▸ y.property))
  let V := fun y : S ↦ (f '' (⋃ i ∈ I y, U i)ᶜ)ᶜ
  have hv : ∀ y, IsOpen (V y) := fun _ ↦
    (hf _ (isOpen_biUnion fun i _ ↦ ho i).isClosed_compl).isOpen_compl
  have hy : S ⊆ ⋃ y, V y := by
    intro y hy
    refine mem_iUnion.mpr ⟨⟨y, hy⟩, ?_⟩
    rintro ⟨x, hx, e⟩
    exact hx (he ⟨y, hy⟩ e)
  obtain ⟨D, hd, hD⟩ := hs.elim_countable_subcover V hv hy
  refine ⟨⋃ y ∈ D, I y, hd.biUnion fun y _ ↦ hi y, fun x hx ↦ ?_⟩
  obtain ⟨y, hy, hv⟩ := mem_iUnion₂.mp (hD hx)
  have hm : x ∈ ⋃ i ∈ I y, U i := by_contra fun hn ↦ hv ⟨x, hn, rfl⟩
  obtain ⟨i, hI, hU⟩ := mem_iUnion₂.mp hm
  exact mem_iUnion₂.mpr ⟨i, mem_iUnion₂.mpr ⟨y, hy, hI⟩, hU⟩

/-- The domain of such a closed map is Lindelöf if the target is. -/
theorem lindelofSpace_of_closedMap {f : X → Y} (hf : IsClosedMap f)
    (hl : ∀ y, IsLindelof (f ⁻¹' {y})) [LindelofSpace Y] : LindelofSpace X :=
  isLindelof_univ_iff.mp (isLindelof_preimage_of_closedMap hf hl isLindelof_univ)

/-- The projection along a Lindelöf factor onto a P-space is closed. -/
theorem PSpace.closedMap_snd [LindelofSpace X] [PSpace Y] :
    IsClosedMap (Prod.snd : X × Y → Y) := by
  intro C hc
  refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_)
  choose U V hu hv hx hy' he using fun x : X ↦
    isOpen_prod_iff.mp hc.isOpen_compl x y (fun h ↦ hy ⟨(x, y), h, rfl⟩)
  obtain ⟨I, hi, hI⟩ := isLindelof_univ.elim_countable_subcover U hu
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  have ho : IsOpen (⋂ x ∈ I, V x) := TopologyByExample.isOpen_of_isGδ
    (IsGδ.biInter_of_isOpen hi (fun x _ ↦ hv x))
  refine Filter.mem_of_superset (ho.mem_nhds (mem_iInter₂.mpr fun x _ ↦ hy' x)) ?_
  rintro _ hz ⟨⟨x, z⟩, hc', rfl⟩
  obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.mp (hI (mem_univ x))
  exact he a (a := (x, z)) ⟨hxa, mem_iInter₂.mp hz a ha⟩ hc'

end TopologyByExample
