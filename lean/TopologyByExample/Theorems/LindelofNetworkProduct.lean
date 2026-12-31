/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Networks

/-!
# Preserving hereditary Lindelöfness by products

A countable network in the second factor suffices. The sets in the
network do not have to be open, since we thin families of open sets
only in the first factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- A countable cover by continuous images of hereditarily Lindelöf spaces suffices. -/
theorem hereditarilyLindelof_of_images {X : Type*} [TopologicalSpace X]
    {ι : Type*} [Countable ι] {A : ι → Type*} [∀ i, TopologicalSpace (A i)]
    (h : ∀ i, HereditarilyLindelofSpace (A i)) (p : ∀ i, A i → X)
    (hc : ∀ i, Continuous (p i)) (hs : ∀ x, ∃ i, x ∈ range (p i)) :
    HereditarilyLindelofSpace X := by
  refine HereditarilyLindelofSpace.of_forall_isOpen fun U _ ↦ ?_
  have he : U = ⋃ i, p i '' (p i ⁻¹' U) := by
    refine Subset.antisymm (fun x hx ↦ ?_)
      (iUnion_subset fun i ↦ image_preimage_subset (p i) U)
    obtain ⟨i, y, rfl⟩ := hs x
    exact mem_iUnion.mpr ⟨i, y, hx, rfl⟩
  rw [he]
  exact isLindelof_iUnion fun i ↦ (HereditarilyLindelofSpace.isLindelof _).image (hc i)

/-- A product with a space having a countable network preserves hereditary Lindelöfness. -/
theorem hereditarilyLindelof_prod_countableNetwork {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [HereditarilyLindelofSpace X] [CountableNetwork Y] :
    HereditarilyLindelofSpace (X × Y) := by
  refine ⟨fun s _ ↦ isLindelof_of_countable_subcover fun {ι} U hu hs ↦ ?_⟩
  obtain ⟨N, hn, href⟩ := CountableNetwork.out (X := Y)
  let V (B : Set Y) (i : ι) := interior {x : X | ∀ y ∈ B, (x, y) ∈ U i}
  choose T ht he using fun B ↦ eq_open_union_countable (V B) (fun _ ↦ isOpen_interior)
  refine ⟨⋃ B ∈ N, T B, hn.biUnion fun B _ ↦ ht B, fun ⟨x, y⟩ h ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hs h)
  obtain ⟨A, C, ha, hc, hx, hy, hr⟩ := isOpen_prod_iff.mp (hu i) x y hi
  obtain ⟨B, hb, hy', hbc⟩ := href y C hc hy
  have hv : x ∈ V B i :=
    mem_interior_iff_mem_nhds.mpr (Filter.mem_of_superset (ha.mem_nhds hx)
      fun _ hA _ hB ↦ hr ⟨hA, hbc hB⟩)
  have h' : x ∈ ⋃ j ∈ T B, V B j := (he B).symm.subset (mem_iUnion.mpr ⟨i, hv⟩)
  obtain ⟨j, hj, hx'⟩ := mem_iUnion₂.mp h'
  exact mem_iUnion₂.mpr ⟨j, mem_iUnion₂.mpr ⟨B, hb, hj⟩, interior_subset hx' y hy'⟩

end TopologyByExample
