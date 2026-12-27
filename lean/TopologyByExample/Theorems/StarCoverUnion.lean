/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarCovering
import Mathlib.Tactic.TypeStar

/-!
# Countable unions of images in star-Lindelöf spaces

A countable part of the range can be left out of a countable family of
maps. The selections pull back along these maps one at a time.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarCover

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y] {b : ClosureCoverSize}

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem pullback_cover {𝒰 : Set (Set Y)} (hc : ⋃₀ 𝒰 = univ) (f : X → Y)
    (x : X) : ∃ i : 𝒰, x ∈ f ⁻¹' i.val := by
  obtain ⟨W, hw, hx⟩ := covered hc (f x)
  exact ⟨⟨W, hw⟩, hx⟩

/-- Countable point selections over the image of a map. -/
theorem StronglyStarLindelof.on_image (h : StronglyStarLindelof X) {f : X → Y}
    (hf : Continuous f) {𝒰 : Set (Set Y)} (ho : ∀ U ∈ 𝒰, IsOpen U) (hc : ⋃₀ 𝒰 = univ) :
    ∃ A : Set Y, A.Countable ∧ ∀ x, f x ∈ star A 𝒰 := by
  obtain ⟨A, ha, he⟩ := PointStar.elim h (fun i : 𝒰 ↦ f ⁻¹' i.val)
    (fun i ↦ (ho _ i.property).preimage hf) (pullback_cover hc f)
  refine ⟨_, (show A.Countable from ha).image f, fun x ↦ ?_⟩
  obtain ⟨i, hx, a, hm, ha⟩ := he x
  exact mem_star.mpr ⟨i.val, i.property, hx, f a, mem_image_of_mem _ hm, ha⟩

/-- Countable family selections over the image of a map. -/
theorem StarLindelof.on_image (h : StarLindelof X) {f : X → Y} (hf : Continuous f)
    {𝒰 : Set (Set Y)} (ho : ∀ U ∈ 𝒰, IsOpen U) (hc : ⋃₀ 𝒰 = univ) :
    ∃ S ⊆ 𝒰, S.Countable ∧ ∀ x, f x ∈ star (⋃₀ S) 𝒰 := by
  obtain ⟨A, ha, he⟩ := FamilyStar.elim h (fun i : 𝒰 ↦ f ⁻¹' i.val)
    (fun i ↦ (ho _ i.property).preimage hf) (pullback_cover hc f)
  refine ⟨Subtype.val '' A, image_subset_iff.mpr (fun i _ ↦ i.property),
    (show A.Countable from ha).image _, fun x ↦ ?_⟩
  obtain ⟨i, hx, j, hj, a, hm, ha⟩ := he x
  exact mem_family_star.mpr ⟨i.val, i.property, hx, j.val, mem_image_of_mem _ hj, f a, hm, ha⟩

variable [Countable ι] {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)] {E : Set Y}

/-- A countable union of strongly star-Lindelöf images and countably many
extra points is strongly star-Lindelöf. -/
theorem StronglyStarLindelof.of_images (h : ∀ i, StronglyStarLindelof (Z i))
    (f : ∀ i, Z i → Y) (hf : ∀ i, Continuous (f i)) (he : E.Countable)
    (hy : ∀ y : Y, y ∈ E ∨ ∃ i x, f i x = y) : StronglyStarLindelof Y := by
  intro 𝒰 ho hc
  choose A ha hm using fun i ↦ (h i).on_image (hf i) ho hc
  refine ⟨E ∪ ⋃ i, A i, he.union (countable_iUnion ha), eq_univ_of_forall fun y ↦ ?_⟩
  rcases hy y with hey | ⟨i, x, rfl⟩
  · obtain ⟨V, hv, hvy⟩ := covered hc y
    exact mem_star.mpr ⟨V, hv, hvy, y, .inl hey, hvy⟩
  exact star_mono ((subset_iUnion A i).trans subset_union_right) (hm i x)

/-- A countable union of star-Lindelöf images and countably many
extra points is star-Lindelöf. -/
theorem StarLindelof.of_images (h : ∀ i, StarLindelof (Z i))
    (f : ∀ i, Z i → Y) (hf : ∀ i, Continuous (f i)) (he : E.Countable)
    (hy : ∀ y : Y, y ∈ E ∨ ∃ i x, f i x = y) : StarLindelof Y := by
  intro 𝒰 ho hc
  choose V hv hmem using covered hc
  choose S hs ha hm using fun i ↦ (h i).on_image (hf i) ho hc
  refine ⟨V '' E ∪ ⋃ i, S i, union_subset (image_subset_iff.mpr fun x _ ↦ hv x)
    (iUnion_subset hs), (he.image V).union (countable_iUnion ha), eq_univ_of_forall fun y ↦ ?_⟩
  rcases hy y with hey | ⟨i, x, rfl⟩
  · exact mem_family_star.mpr ⟨V y, hv y, hmem y, V y, .inl (mem_image_of_mem V hey),
      y, hmem y, hmem y⟩
  exact star_mono (sUnion_mono ((subset_iUnion S i).trans subset_union_right)) (hm i x)

end TopologyByExample.StarCover
