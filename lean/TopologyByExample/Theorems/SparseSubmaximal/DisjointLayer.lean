/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseSubmaximal.SparseLayer

/-!
# Disjoint refinements from separated non-isolated points

Restrict disjoint open neighbourhoods of the non-isolated points
to an arbitrary subspace. Shrink them into a given cover, then add
the uncovered singletons.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SubmaximalSpace

variable {X : Type*} [TopologicalSpace X]

/-- Suppose all non-isolated points have pairwise disjoint open
neighbourhoods. Then every subspace is ultraparacompact. -/
theorem ultra_subspace_of_expansion {U : X → Set X} (ho : ∀ x, IsOpen (U x))
    (hx : ∀ x, x ∈ U x)
    (hp : ∀ x y, ¬ IsOpen ({x} : Set X) → ¬ IsOpen ({y} : Set X) → x ≠ y →
      Disjoint (U x) (U y)) (S : Set X) : UltraparacompactSpace S := by
  constructor
  intro A ha hc
  choose V hv hm using fun x : S ↦ mem_sUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃₀ A)
  let D := {x : S | ¬ IsOpen ({x.val} : Set X)}
  let W (x : D) := (Subtype.val ⁻¹' U x.val.val : Set S) ∩ V x.val
  have hw (x : D) : x.val ∈ W x := ⟨hx _,hm _⟩
  let B := (⋃ x, W x)ᶜ
  have hb (x : S) (hx : x ∈ B) : IsOpen ({x} : Set S) := by
    have ho : IsOpen ({x.val} : Set X) := by_contra fun hn ↦
      hx (mem_iUnion.mpr ⟨⟨x,hn⟩,hw _⟩)
    have he : Subtype.val ⁻¹' ({x.val} : Set X) = ({x} : Set S) := by
      ext y
      exact Subtype.ext_iff.symm
    rw [← he]
    exact ho.preimage continuous_subtypeVal
  let C := range W ∪ (fun x ↦ ({x} : Set S)) '' B
  refine ⟨fun _ ↦ C,fun _ ↦ ⟨?_,?_,?_⟩,fun z ↦ ?_⟩
  · rintro _ (⟨x,rfl⟩ | ⟨x,hx,rfl⟩)
    · exact ((ho _).preimage continuous_subtypeVal).inter (ha _ (hv _))
    exact hb x hx
  · refine eq_univ_of_forall fun x ↦ mem_sUnion.mpr ?_
    by_cases h : x ∈ ⋃ i, W i
    · obtain ⟨i,hi⟩ := mem_iUnion.mp h
      exact ⟨_,Or.inl (mem_range_self i),hi⟩
    exact ⟨{x},Or.inr ⟨x,h,rfl⟩,mem_singleton x⟩
  · rintro _ (⟨x,rfl⟩ | ⟨x,-,rfl⟩)
    · exact ⟨_,hv x.val,inter_subset_right⟩
    exact ⟨_,hv x,singleton_subset_iff.mpr (hm x)⟩
  rintro _ ⟨⟨x,rfl⟩ | ⟨x,hx,rfl⟩,hs⟩ _ ⟨⟨y,rfl⟩ | ⟨y,hy,rfl⟩,ht⟩
  · rcases eq_or_ne x y with rfl | hn
    · rfl
    exact (disjoint_left.mp (hp _ _ x.property y.property
      (fun he ↦ hn (Subtype.ext (Subtype.ext he)))) hs.1 ht.1).elim
  · exact (hy (mem_iUnion.mpr ⟨x,mem_singleton_iff.mp ht ▸ hs⟩)).elim
  · exact (hx (mem_iUnion.mpr ⟨y,mem_singleton_iff.mp hs ▸ ht⟩)).elim
  exact congrArg singleton ((mem_singleton_iff.mp hs).symm.trans (mem_singleton_iff.mp ht))

/-- With dense isolated points, collectionwise Hausdorffness
suffices for hereditary paracompactness in submaximal spaces. -/
theorem hereditary_of_collectionwise [CollectionwiseHausdorffSpace X] (h : SubmaximalSpace X)
    (hd : DenseIsolatedPoints X) : HereditarilyParacompactSpace X := by
  obtain ⟨U,ho,hx,hp⟩ := h.disjoint_at_nonisolated hd
  refine ⟨fun S ↦ ?_⟩
  have := ultra_subspace_of_expansion ho hx hp S
  have : StronglyParacompactSpace S := strong_of_ultra
  exact paracompact_of_strong

end TopologyByExample.SubmaximalSpace
