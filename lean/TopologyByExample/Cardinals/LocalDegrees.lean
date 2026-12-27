/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LocallyFiniteDegrees
public import TopologyByExample.Theorems.LocalCountabilityImplications
import Mathlib.Tactic.TypeStar

/-!
# Cardinal functions from local countability conditions

Use as many neighbourhoods as the Lindelöf degree to patch together
countable families. For density and cellularity it suffices that the
interiors of the chosen neighbourhoods have dense union.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

variable {X : Type u} [TopologicalSpace X] {P : Set X → Prop}

/-- A family of neighbourhoods with interiors covering the space. -/
theorem small_neighbourhood_cover (h : HasNeighbourhoods P) :
    ∃ C : Set (Set X), #C ≤ lindelofDegree X ∧ (∀ S ∈ C, P S) ∧
      ∀ x : X, ∃ S ∈ C, x ∈ interior S := by
  choose U hu hp using h.out
  obtain ⟨s, hs, hc⟩ := exists_indexed_subcover_of_lindelofDegree_le (X := X) le_rfl
    (U := fun x ↦ interior (U x)) (fun _ ↦ isOpen_interior)
    (iUnion_eq_univ_iff.mpr fun x ↦ ⟨x, mem_interior_iff_mem_nhds.mpr (hu x)⟩)
  refine ⟨U '' s, mk_image_le.trans (lift_le.mp hs), forall_mem_image.mpr (fun x _ ↦ hp x),
    fun x ↦ ?_⟩
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ y ∈ s, interior (U y))
  exact ⟨_, mem_image_of_mem U hy, hxy⟩

/-- A family of neighbourhoods with dense union. -/
theorem small_dense_neighbourhood_family (h : HasNeighbourhoods P) :
    ∃ C : Set (Set X), #C ≤ weakLindelofDegree X ∧ (∀ S ∈ C, P S) ∧ Dense (⋃₀ C) := by
  choose U hu hp using h.out
  obtain ⟨s, hs, hd⟩ := exists_dense_union_of_weakLindelofDegree_le (X := X) le_rfl
    (U := fun x ↦ interior (U x)) (fun _ ↦ isOpen_interior)
    (iUnion_eq_univ_iff.mpr fun x ↦ ⟨x, mem_interior_iff_mem_nhds.mpr (hu x)⟩)
  refine ⟨U '' s, mk_image_le.trans hs, forall_mem_image.mpr (fun x _ ↦ hp x), hd.mono ?_⟩
  intro x hx
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp hx
  exact mem_sUnion.mpr ⟨_, mem_image_of_mem U hy, interior_subset hxy⟩

/-- On locally separable spaces the weak Lindelöf degree bounds density. -/
theorem density_le_weakLindelofDegree (X : Type u) [TopologicalSpace X]
    [h : LocallySeparableSpace X] : density X ≤ weakLindelofDegree X := by
  obtain ⟨C, hc, hp, hd⟩ := small_dense_neighbourhood_family h
  have hk := aleph0_le_weakLindelofDegree X
  choose D hm hD using fun S : C ↦ @exists_countable_dense S.val _ (hp _ S.property)
  let A : C → Set X := fun S ↦ Subtype.val '' D S
  refine (density_le_iff hk).mpr ⟨⋃ S, A S, ?_, mk_iUnion_le_of_bounds hk hc fun S ↦
    (mk_le_aleph0_iff.mpr ((hm S).image _)).trans hk⟩
  refine dense_iff_inter_open.mpr fun U ho hn ↦ ?_
  obtain ⟨x, hx, hxc⟩ := hd.inter_open_nonempty _ ho hn
  obtain ⟨S, hs, hxs⟩ := mem_sUnion.mp hxc
  obtain ⟨y, hy, hyd⟩ := (hD ⟨S, hs⟩).inter_open_nonempty _
    (ho.preimage continuous_subtypeVal) ⟨⟨x, hxs⟩, hx⟩
  exact ⟨y.val, hy, mem_iUnion.mpr ⟨⟨S, hs⟩, y, hyd, rfl⟩⟩

/-- A disjoint open family meets each chosen neighbourhood in only countably many members. -/
theorem cellularity_le_weakLindelofDegree (X : Type u) [TopologicalSpace X]
    [h : LocallyCCCSpace X] : cellularity X ≤ weakLindelofDegree X := by
  obtain ⟨C, hc, hp, hd⟩ := small_dense_neighbourhood_family h
  have hk := aleph0_le_weakLindelofDegree X
  refine (cellularity_le_iff hk).mpr fun U ho hu ↦ ?_
  let A : C → Set (Set X) := fun S ↦ {u ∈ U | (Subtype.val ⁻¹' u : Set S.val).Nonempty}
  have hA (S : C) : (A S).Countable :=
    countable_setOf_preimage_nonempty_of_ccc continuous_subtypeVal (hp _ S.property)
      (fun u h ↦ (ho u h).1) hu
  refine (mk_le_mk_of_subset ?_).trans (mk_iUnion_le_of_bounds hk hc (s := A) fun S ↦
    (mk_le_aleph0_iff.mpr (hA S)).trans hk)
  intro u h
  obtain ⟨x, hx, hxc⟩ := hd.inter_open_nonempty _ (ho u h).1 (ho u h).2
  obtain ⟨S, hs, hxs⟩ := mem_sUnion.mp hxc
  exact mem_iUnion.mpr ⟨⟨S, hs⟩, h, ⟨x, hxs⟩, hx⟩

/-- In a locally σ-compact space the Lindelöf degree bounds the compact covering number. -/
theorem compactCoveringNumber_le_of_locallySigmaCompact (X : Type u) [TopologicalSpace X]
    [h : LocallySigmaCompactSpace X] : compactCoveringNumber X ≤ lindelofDegree X := by
  obtain ⟨C, hc, hp, hv⟩ := small_neighbourhood_cover h
  choose K hk he using fun S : C ↦ hp _ S.property
  have hm := aleph0_le_lindelofDegree X
  refine (compactCoveringNumber_le_iff hm).mpr
    ⟨⋃ S : C, range (K S), ?_, eq_univ_of_forall fun x ↦ ?_,
      mk_iUnion_le_of_bounds hm hc fun S ↦ (mk_le_aleph0_iff.mpr (countable_range _)).trans hm⟩
  · intro A ha
    obtain ⟨S, i, rfl⟩ := mem_iUnion.mp ha
    exact hk S i
  obtain ⟨S, hs, hx⟩ := hv x
  obtain ⟨n, hn⟩ := mem_iUnion.mp
    (show x ∈ ⋃ n, K ⟨S, hs⟩ n by rw [he]; exact interior_subset hx)
  exact mem_sUnion.mpr ⟨_, mem_iUnion.mpr ⟨⟨S, hs⟩, n, rfl⟩, hn⟩

/-- The Lindelöf degree bounds network weight when every point has a neighbourhood
with a countable network. -/
theorem networkWeight_le_of_locallyCountableNetwork (X : Type u) [TopologicalSpace X]
    [h : LocallyCountableNetwork X] : networkWeight X ≤ lindelofDegree X := by
  obtain ⟨C, hc, hp, hv⟩ := small_neighbourhood_cover h
  choose N hm hN using fun S : C ↦ (hp _ S.property).out
  let A : C → Set (Set X) := fun S ↦ (Subtype.val '' ·) '' N S
  have hk := aleph0_le_lindelofDegree X
  refine (networkWeight_le_iff hk).mpr ⟨⋃ S, A S, ?_, mk_iUnion_le_of_bounds hk hc fun S ↦
    (mk_le_aleph0_iff.mpr ((hm S).image _)).trans hk⟩
  intro x U ho hx
  obtain ⟨S, hs, hxs⟩ := hv x
  obtain ⟨B, hb, hy, hbu⟩ := hN ⟨S, hs⟩ ⟨x, interior_subset hxs⟩ _
    (ho.preimage continuous_subtypeVal) hx
  exact ⟨_, mem_iUnion.mpr ⟨⟨S, hs⟩, B, hb, rfl⟩,
    ⟨_, hy, rfl⟩, image_subset_iff.mpr hbu⟩

/-- On locally second countable spaces the Lindelöf degree bounds the weight. -/
theorem weight_le_of_locallySecondCountable (X : Type u) [TopologicalSpace X]
    [h : LocallySecondCountableSpace X] : weight X ≤ lindelofDegree X := by
  obtain ⟨C, hc, hp, hv⟩ := small_neighbourhood_cover h
  choose N hm _ hN using fun S : C ↦ @exists_countable_basis S.val _ (hp _ S.property)
  let A : C → Set (Set X) := fun S ↦ (fun B ↦ interior (Subtype.val '' B)) '' N S
  have hk := aleph0_le_lindelofDegree X
  refine (weight_le_iff hk).mpr ⟨⋃ S, A S, ?_, mk_iUnion_le_of_bounds hk hc fun S ↦
    (mk_le_aleph0_iff.mpr ((hm S).image _)).trans hk⟩
  refine isTopologicalBasis_of_isOpen_of_nhds (fun U hu ↦ ?_) ?_
  · obtain ⟨S, B, _, rfl⟩ := mem_iUnion.mp hu
    exact isOpen_interior
  intro x U hx ho
  obtain ⟨S, hs, hxs⟩ := hv x
  let y : S := ⟨x, interior_subset hxs⟩
  obtain ⟨B, hb, hy, hbu⟩ := (hN ⟨S, hs⟩).exists_subset_of_mem_open
    (show y ∈ Subtype.val ⁻¹' U from hx) (ho.preimage continuous_subtypeVal)
  refine ⟨_, mem_iUnion.mpr ⟨⟨S, hs⟩, B, hb, rfl⟩, mem_interior_iff_mem_nhds.mpr ?_,
    interior_subset.trans (image_subset_iff.mpr hbu)⟩
  rw [← nhdsWithin_eq_nhds.mpr (mem_interior_iff_mem_nhds.mp hxs), ← map_nhds_subtypeVal y]
  exact Filter.image_mem_map (((hN ⟨S, hs⟩).isOpen hb).mem_nhds hy)

end TopologyByExample.Cardinals
