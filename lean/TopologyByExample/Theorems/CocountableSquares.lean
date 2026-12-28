/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin046
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.LindelofDeleted
import TopologyByExample.Theorems.CoverMore

/-!
# Cocountable topologies and their deleted squares

Outside a nonempty open rectangle the square lies in a countable
union of horizontal and vertical lines. Each line is hereditarily
Lindelöf.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CocountableTopology

/-- The cocountable topology is nodec. -/
theorem nodec (X : Type*) : NodecSpace (CocountableTopology X) := by
  intro A ha
  rcases A.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isClosed_empty
  rcases isClosed_iff.mp (isClosed_closure (s := A)) with he | hc
  · rw [IsNowhereDense, he, interior_univ] at ha
    exact (notMem_empty x (ha ▸ mem_univ x)).elim
  exact (hc.mono subset_closure).isClosed_cocountableTopology

/-- The square of a cocountable topology is hereditarily Lindelöf. -/
theorem square_hereditarilyLindelof (X : Type*) :
    HereditarilyLindelofSpace (CocountableTopology X × CocountableTopology X) := by
  let Y := CocountableTopology X
  have : HereditarilyLindelofSpace Y := CoverMore.cocountable X
  refine ⟨fun S _ ↦ isLindelof_of_countable_subcover fun U ho hc ↦ ?_⟩
  rcases S.eq_empty_or_nonempty with rfl | ⟨⟨x, y⟩, hxy⟩
  · exact ⟨∅, countable_empty, empty_subset _⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hxy)
  obtain ⟨V, W, hv, hw, hx, hy, hs⟩ := isOpen_prod_iff.mp (ho i) _ _ hi
  let f (u v : Y) := (u, v)
  let g (v u : Y) := (u, v)
  let A (u : Y) := f u '' (f u ⁻¹' S)
  let B (v : Y) := g v '' (g v ⁻¹' S)
  have ha := (isOpen_iff.mp hv ⟨x, hx⟩).isLindelof_biUnion (f := A) fun u _ ↦
    (HereditarilyLindelofSpace.isLindelof _).image (continuous_const.prodMk continuous_id)
  have hb := (isOpen_iff.mp hw ⟨y, hy⟩).isLindelof_biUnion (f := B) fun v _ ↦
    (HereditarilyLindelofSpace.isLindelof _).image (continuous_id.prodMk continuous_const)
  obtain ⟨D, hd, hD⟩ := (ha.union hb).elim_countable_subcover U ho
    ((union_subset (iUnion₂_subset fun _ _ ↦ image_preimage_subset ..)
      (iUnion₂_subset fun _ _ ↦ image_preimage_subset ..)).trans hc)
  refine ⟨insert i D, hd.insert _, ?_⟩
  rintro ⟨u, v⟩ h
  by_cases he : (u, v) ∈ U i
  · exact mem_biUnion (mem_insert _ _) he
  have hh : (u, v) ∈ (⋃ u ∈ Vᶜ, A u) ∪ (⋃ v ∈ Wᶜ, B v) := by
    by_cases hv : u ∈ V
    · exact .inr (mem_iUnion₂.mpr ⟨v, fun hw ↦ he (hs ⟨hv, hw⟩), u, h, rfl⟩)
    exact .inl (mem_iUnion₂.mpr ⟨u, hv, v, h, rfl⟩)
  obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp (hD hh)
  exact mem_biUnion (mem_insert_of_mem _ hj) hj'

/-- Every cocountable topology has Lindelöf deleted square. -/
theorem deletedSquare (X : Type*) : LindelofDeletedSquare (CocountableTopology X) := by
  have := square_hereditarilyLindelof X
  exact HereditarilyLindelofSpace.isLindelof _

end TopologyByExample.CocountableTopology
