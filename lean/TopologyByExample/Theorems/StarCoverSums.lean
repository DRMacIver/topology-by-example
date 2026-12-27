/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarCoverImages
import Mathlib.Tactic.TypeStar

/-!
# Star covering conditions for binary sums

The same cover can be restricted to each summand. The selections
can then be combined without increasing the size bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarCover

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y] {b : ClosureCoverSize}
/-- Empty spaces have small point selections. -/
theorem PointStar.of_empty [IsEmpty X] : PointStar b X := by
  refine fun _ _ _ ↦ ⟨∅, ?_, eq_univ_of_forall fun x ↦ isEmptyElim x⟩
  cases b
  · exact finite_empty
  · exact countable_empty

/-- Empty spaces have small family selections. -/
theorem FamilyStar.of_empty [IsEmpty X] : FamilyStar b X :=
  PointStar.of_empty.familyStar

/-- A point star selection for a binary sum amounts to one for each summand. -/
theorem PointStar.sum_iff : PointStar b (X ⊕ Y) ↔ PointStar b X ∧ PointStar b Y := by
  constructor
  · intro h
    constructor
    · rcases isEmpty_or_nonempty X with he | ⟨⟨x⟩⟩
      · exact of_empty
      exact h.image (f := Sum.elim id (fun _ ↦ x)) (continuous_id.sumElim continuous_const)
        (fun z ↦ ⟨.inl z, rfl⟩)
    rcases isEmpty_or_nonempty Y with he | ⟨⟨y⟩⟩
    · exact of_empty
    exact h.image (f := Sum.elim (fun _ ↦ y) id) (continuous_const.sumElim continuous_id)
      (fun z ↦ ⟨.inr z, rfl⟩)
  rintro ⟨hx, hy⟩ 𝒰 ho hc
  have hi (z : X ⊕ Y) : ∃ U : 𝒰, z ∈ U.val := by
    obtain ⟨U, hu, hz⟩ := covered hc z
    exact ⟨⟨U, hu⟩, hz⟩
  obtain ⟨A, ha, hm⟩ := hx.elim (fun U : 𝒰 ↦ Sum.inl ⁻¹' U.val)
    (fun U ↦ (ho _ U.property).preimage continuous_inl) (fun x ↦ hi (.inl x))
  obtain ⟨B, hb, hn⟩ := hy.elim (fun U : 𝒰 ↦ Sum.inr ⁻¹' U.val)
    (fun U ↦ (ho _ U.property).preimage continuous_inr) (fun y ↦ hi (.inr y))
  refine ⟨Sum.inl '' A ∪ Sum.inr '' B, (ha.image _).union (hb.image _),
    eq_univ_of_forall ?_⟩
  rintro (x | y)
  · obtain ⟨U, hu, a, haz, hau⟩ := hm x
    exact mem_star.mpr ⟨_, U.property, hu, .inl a, .inl (mem_image_of_mem _ haz), hau⟩
  obtain ⟨U, hu, a, haz, hau⟩ := hn y
  exact mem_star.mpr ⟨_, U.property, hu, .inr a, .inr (mem_image_of_mem _ haz), hau⟩

/-- A family star selection for a binary sum amounts to one for each summand. -/
theorem FamilyStar.sum_iff : FamilyStar b (X ⊕ Y) ↔ FamilyStar b X ∧ FamilyStar b Y := by
  constructor
  · intro h
    constructor
    · rcases isEmpty_or_nonempty X with he | ⟨⟨x⟩⟩
      · exact of_empty
      exact h.image (f := Sum.elim id (fun _ ↦ x)) (continuous_id.sumElim continuous_const)
        (fun z ↦ ⟨.inl z, rfl⟩)
    rcases isEmpty_or_nonempty Y with he | ⟨⟨y⟩⟩
    · exact of_empty
    exact h.image (f := Sum.elim (fun _ ↦ y) id) (continuous_const.sumElim continuous_id)
      (fun z ↦ ⟨.inr z, rfl⟩)
  rintro ⟨hx, hy⟩ 𝒰 ho hc
  have hi (z : X ⊕ Y) : ∃ U : 𝒰, z ∈ U.val := by
    obtain ⟨U, hu, hz⟩ := covered hc z
    exact ⟨⟨U, hu⟩, hz⟩
  obtain ⟨A, ha, hm⟩ := hx.elim (fun U : 𝒰 ↦ Sum.inl ⁻¹' U.val)
    (fun U ↦ (ho _ U.property).preimage continuous_inl) (fun x ↦ hi (.inl x))
  obtain ⟨B, hb, hn⟩ := hy.elim (fun U : 𝒰 ↦ Sum.inr ⁻¹' U.val)
    (fun U ↦ (ho _ U.property).preimage continuous_inr) (fun y ↦ hi (.inr y))
  refine ⟨Subtype.val '' (A ∪ B), image_subset_iff.mpr (fun U _ ↦ U.property),
    (ha.union hb).image _, eq_univ_of_forall ?_⟩
  rintro (x | y)
  · obtain ⟨U, hu, V, hv, a, hau, hav⟩ := hm x
    exact mem_family_star.mpr ⟨_, U.property, hu, _, mem_image_of_mem _ (.inl hv), .inl a, hau, hav⟩
  obtain ⟨U, hu, V, hv, a, hau, hav⟩ := hn y
  exact mem_family_star.mpr ⟨_, U.property, hu, _, mem_image_of_mem _ (.inr hv), .inr a, hau, hav⟩

end TopologyByExample.StarCover
