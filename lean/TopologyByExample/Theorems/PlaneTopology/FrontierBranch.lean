/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Bases

/-!
# Points whose removal leaves at least three components

In a separable, locally connected, preconnected T₁ space there are at most
countably many points whose removal leaves more than two components. A
triple from a countable dense set witnesses each such point, and at most
one point separates a given triple into three components.

This gives a countability result for multiple landing of external rays,
by comparing the complementary intervals of the fibre with the components
after removing its image point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [T1Space X]
  [LocallyConnectedSpace X] [PreconnectedSpace X]

/-- In a locally connected preconnected T₁ space, restoring a deleted
point to any component of the punctured space gives a preconnected set. -/
theorem isPreconnected_insert_connectedComponentIn_compl_singleton (p x : X) :
    IsPreconnected (insert p (connectedComponentIn {p}ᶜ x)) := by
  by_cases hx : x ∈ ({p}ᶜ : Set X)
  · have hmem := mem_connectedComponentIn hx
    apply isPreconnected_connectedComponentIn.subset_closure (subset_insert ..)
    refine insert_subset ?_ subset_closure
    by_contra h
    have hsub : closure (connectedComponentIn {p}ᶜ x) ⊆ {p}ᶜ :=
      fun z hz he ↦ h ((show z = p from he) ▸ hz)
    have hc : IsClopen (connectedComponentIn {p}ᶜ x) :=
      ⟨closure_subset_iff_isClosed.mp
        (isPreconnected_connectedComponentIn.closure.subset_connectedComponentIn
          (subset_closure hmem) hsub), isClosed_singleton.isOpen_compl.connectedComponentIn⟩
    have hne : p ∈ connectedComponentIn {p}ᶜ x := hc.eq_univ ⟨_, hmem⟩ ▸ mem_univ _
    exact connectedComponentIn_subset _ _ hne rfl
  · rw [connectedComponentIn_eq_empty hx, insert_empty_eq]
    exact isPreconnected_singleton

/-- A triple of points in distinct components after deletion determines
the deleted point uniquely. -/
theorem subsingleton_setOf_separates_triple (x y z : X) :
    {p : X | x ≠ p ∧ y ≠ p ∧ z ≠ p ∧
      connectedComponentIn {p}ᶜ x ≠ connectedComponentIn {p}ᶜ y ∧
      connectedComponentIn {p}ᶜ x ≠ connectedComponentIn {p}ᶜ z ∧
      connectedComponentIn {p}ᶜ y ≠ connectedComponentIn {p}ᶜ z}.Subsingleton := by
  rintro p ⟨hx, hy, hz, hxy, hxz, hyz⟩ q ⟨-, -, -, hxy', hxz', hyz'⟩
  by_contra hpq
  let C := connectedComponentIn ({p}ᶜ : Set X)
  have same (a : X) (ha : a ≠ p) (hm : q ∉ C a) :
      connectedComponentIn {q}ᶜ a = connectedComponentIn {q}ᶜ p := by
    have hs : insert p (C a) ⊆ {q}ᶜ := by
      rintro w (rfl | hw) he
      · exact hpq he
      · exact hm ((show w = q from he) ▸ hw)
    exact connectedComponentIn_eq
      ((isPreconnected_insert_connectedComponentIn_compl_singleton p a).subset_connectedComponentIn
        (mem_insert_of_mem _ (mem_connectedComponentIn ha)) hs (mem_insert _ _))
  by_cases hqx : q ∈ C x
  · exact hyz' ((same y hy fun h ↦ hxy ((connectedComponentIn_eq hqx).trans
      (connectedComponentIn_eq h).symm)).trans
        (same z hz fun h ↦ hxz ((connectedComponentIn_eq hqx).trans
          (connectedComponentIn_eq h).symm)).symm)
  by_cases hqy : q ∈ C y
  · exact hxz' ((same x hx hqx).trans (same z hz fun h ↦ hyz
      ((connectedComponentIn_eq hqy).trans (connectedComponentIn_eq h).symm)).symm)
  exact hxy' ((same x hx hqx).trans (same y hy hqy).symm)

/-- The points whose deletion leaves at least three components form a
countable set. A union of two preconnected sets is allowed to have an
empty part. -/
theorem countable_setOf_not_exists_isPreconnected_union_compl_singleton (X : Type*)
    [TopologicalSpace X] [T1Space X] [LocallyConnectedSpace X] [PreconnectedSpace X]
    [SeparableSpace X] :
    {p : X | ¬∃ A B : Set X, IsPreconnected A ∧ IsPreconnected B ∧ A ∪ B = {p}ᶜ}.Countable := by
  obtain ⟨S, hs, hd⟩ := exists_countable_dense X
  refine (hs.biUnion fun x _ ↦ hs.biUnion fun y _ ↦ hs.biUnion fun z _ ↦
    (subsingleton_setOf_separates_triple x y z).countable).mono ?_
  intro p hp
  let C := connectedComponentIn ({p}ᶜ : Set X)
  have sample (x : X) (hx : x ≠ p) : ∃ y ∈ S, y ≠ p ∧ C x = C y := by
    obtain ⟨y, hy, hys⟩ := hd.inter_open_nonempty (C x)
      isClosed_singleton.isOpen_compl.connectedComponentIn ⟨x, mem_connectedComponentIn hx⟩
    exact ⟨y, hys, connectedComponentIn_subset _ _ hy, connectedComponentIn_eq hy⟩
  have gap (x y : X) : ∃ z ∈ S, z ≠ p ∧ C x ≠ C z ∧ C y ≠ C z := by
    have h : ¬{p}ᶜ ⊆ C x ∪ C y := fun he ↦ hp ⟨C x, C y, isPreconnected_connectedComponentIn,
      isPreconnected_connectedComponentIn, Subset.antisymm (union_subset
        (connectedComponentIn_subset _ _) (connectedComponentIn_subset _ _)) he⟩
    obtain ⟨a, ha, hna⟩ := not_subset.mp h
    obtain ⟨z, hzs, hz, he⟩ := sample a ha
    refine ⟨z, hzs, hz, fun h ↦ hna (Or.inl ?_), fun h ↦ hna (Or.inr ?_)⟩ <;>
      rw [h, ← he] <;> exact mem_connectedComponentIn ha
  obtain ⟨x, hxs, hx, -, -⟩ := gap p p
  obtain ⟨y, hys, hy, hxy, -⟩ := gap x x
  obtain ⟨z, hzs, hz, hxz, hyz⟩ := gap x y
  exact mem_iUnion₂.mpr ⟨x, hxs, mem_iUnion₂.mpr ⟨y, hys, mem_iUnion₂.mpr
    ⟨z, hzs, hx, hy, hz, hxy, hxz, hyz⟩⟩⟩

/-- The countability theorem for punctures of a subspace, with the
components expressed as subsets of the ambient space. -/
theorem countable_setOf_not_exists_isPreconnected_union_sdiff_singleton
    {Y : Type*} [TopologicalSpace Y] [T1Space Y] {K : Set Y}
    [LocallyConnectedSpace K] [SeparableSpace K] (hc : IsPreconnected K) :
    {p ∈ K | ¬ ∃ A B : Set Y,
      IsPreconnected A ∧ IsPreconnected B ∧ A ∪ B = K \ {p}}.Countable := by
  have : PreconnectedSpace K := isPreconnected_iff_preconnectedSpace.mp hc
  refine ((countable_setOf_not_exists_isPreconnected_union_compl_singleton K).image
    Subtype.val).mono ?_
  rintro p ⟨hp, h⟩
  refine ⟨⟨p, hp⟩, ?_, rfl⟩
  rintro ⟨A, B, ha, hb, he⟩
  apply h
  refine ⟨_, _, ha.image Subtype.val continuous_subtypeVal.continuousOn,
    hb.image Subtype.val continuous_subtypeVal.continuousOn, ?_⟩
  rw [← image_union, he, compl_eq_univ_sdiff, image_sdiff Subtype.val_injective,
    image_univ, Subtype.range_val, image_singleton]

end TopologyByExample
