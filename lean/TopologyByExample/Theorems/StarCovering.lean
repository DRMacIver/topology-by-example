/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosureCovers
import Mathlib.Tactic.TypeStar

/-!
# Star covering properties

A point selection and a selection of cover members give different
ways of covering by a single open star. We use the adjective strong
for the point versions. Neither version includes separation axioms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarCover

variable {X Y ι : Type*} {b : ClosureCoverSize}

/-- Union of the members of a family meeting a given set. -/
def star (A : Set X) (𝒰 : Set (Set X)) : Set X :=
  ⋃₀ {U ∈ 𝒰 | (A ∩ U).Nonempty}

/-- Every open cover admits a set of points of the specified size whose star covers. -/
def PointStar (b : ClosureCoverSize) (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ A : Set X, b.Small A ∧ star A 𝒰 = univ

/-- Every open cover has a subfamily of the specified size whose union has full star. -/
def FamilyStar (b : ClosureCoverSize) (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒱 ⊆ 𝒰, b.Small 𝒱 ∧ star (⋃₀ 𝒱) 𝒰 = univ

/-- For every open cover a finite set of points has full star. -/
def StronglyStarCompact (X : Type*) [TopologicalSpace X] : Prop := PointStar .finite X

/-- For every open cover the union of a finite subfamily has full star. -/
def StarCompact (X : Type*) [TopologicalSpace X] : Prop := FamilyStar .finite X

/-- For every open cover a countable set of points has full star. -/
def StronglyStarLindelof (X : Type*) [TopologicalSpace X] : Prop := PointStar .countable X

/-- For every open cover the union of a countable subfamily has full star. -/
def StarLindelof (X : Type*) [TopologicalSpace X] : Prop := FamilyStar .countable X

variable {𝒰 : Set (Set X)} {A B : Set X} {x : X}

/-- Membership in a star is witnessed by a single member of the family. -/
theorem mem_star : x ∈ star A 𝒰 ↔ ∃ U ∈ 𝒰, x ∈ U ∧ (A ∩ U).Nonempty := by
  constructor
  · intro hx
    obtain ⟨U, ⟨hu, hn⟩, hm⟩ := mem_sUnion.mp hx
    exact ⟨U, hu, hm, hn⟩
  rintro ⟨U, hu, hm, hn⟩
  exact mem_sUnion.mpr ⟨U, ⟨hu, hn⟩, hm⟩

/-- Enlarging the set enlarges its star. -/
theorem star_mono (h : A ⊆ B) : star A 𝒰 ⊆ star B 𝒰 := by
  intro x hx
  obtain ⟨U, hu, hm, y, hy, hy'⟩ := mem_star.mp hx
  exact mem_star.mpr ⟨U, hu, hm, y, h hy, hy'⟩

/-- Point stars for a cover indexed by an arbitrary type. -/
theorem mem_star_range {U : ι → Set X} :
    x ∈ star A (range U) ↔ ∃ i, x ∈ U i ∧ (A ∩ U i).Nonempty := by
  rw [mem_star]
  exact exists_range_iff

/-- A family selection can be tested using intersections with its members. -/
theorem mem_family_star {𝒱 : Set (Set X)} :
    x ∈ star (⋃₀ 𝒱) 𝒰 ↔ ∃ U ∈ 𝒰, x ∈ U ∧ ∃ V ∈ 𝒱, (U ∩ V).Nonempty := by
  constructor
  · intro hx
    obtain ⟨U, hu, hm, y, hy, hy'⟩ := mem_star.mp hx
    obtain ⟨V, hv, hyv⟩ := mem_sUnion.mp hy
    exact ⟨U, hu, hm, V, hv, y, hy', hyv⟩
  rintro ⟨U, hu, hm, V, hv, y, hy, hy'⟩
  exact mem_star.mpr ⟨U, hu, hm, y, mem_sUnion.mpr ⟨_, hv, hy'⟩, hy⟩

/-- A cover assigns each point to a member containing it. -/
theorem covered (hc : ⋃₀ 𝒰 = univ) (x : X) : ∃ U ∈ 𝒰, x ∈ U :=
  mem_sUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃₀ 𝒰)

private theorem range_cover {U : ι → Set X} (hc : ∀ x, ∃ i, x ∈ U i) :
    ⋃₀ range U = univ := by
  rw [sUnion_range]
  exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr (hc x)

/-- Keep one index for each member of the chosen subfamily. -/
private theorem select_indices {U : ι → Set X} {𝒱 : Set (Set X)}
    (hs : 𝒱 ⊆ range U) (hb : b.Small 𝒱) :
    ∃ s : Set ι, b.Small s ∧ ∀ V ∈ 𝒱, ∃ j ∈ s, U j = V := by
  choose f hf using (fun v : 𝒱 ↦ (show ∃ i, U i = v.val from hs v.property))
  have hr : b.Small (range f) := by
    cases b
    · have : Finite 𝒱 := Set.Finite.to_subtype hb
      exact finite_range f
    · have : Countable 𝒱 := Set.Countable.to_subtype hb
      exact countable_range f
  exact ⟨range f, hr, fun v hv ↦ ⟨_, mem_range_self _, hf ⟨v, hv⟩⟩⟩

variable [TopologicalSpace X] [TopologicalSpace Y]

/-- The star of a set in an open cover contains its closure. -/
theorem closure_subset_star (ho : ∀ U ∈ 𝒰, IsOpen U) (hc : ⋃₀ 𝒰 = univ) :
    closure A ⊆ star A 𝒰 := by
  intro x hx
  obtain ⟨U, hu, hm⟩ := covered hc x
  obtain ⟨y, hy, ha⟩ := mem_closure_iff.mp hx U (ho U hu) hm
  exact mem_star.mpr ⟨_, hu, hm, y, ha, hy⟩

/-- The star of any dense set is the entire space. -/
theorem star_dense (ho : ∀ U ∈ 𝒰, IsOpen U) (hc : ⋃₀ 𝒰 = univ) (hd : Dense A) :
    star A 𝒰 = univ :=
  eq_univ_of_forall fun x ↦ closure_subset_star ho hc (hd x)

/-- The point condition for an arbitrary indexed open cover. -/
theorem PointStar.elim (h : PointStar b X) (U : ι → Set X)
    (ho : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i) :
    ∃ A : Set X, b.Small A ∧ ∀ x, ∃ i, x ∈ U i ∧ (A ∩ U i).Nonempty := by
  obtain ⟨A, ha, he⟩ := h (range U) (forall_mem_range.mpr ho) (range_cover hc)
  exact ⟨A, ha, fun x ↦ mem_star_range.mp (he.symm ▸ mem_univ x)⟩

/-- The family condition for an arbitrary indexed open cover. -/
theorem FamilyStar.elim (h : FamilyStar b X) (U : ι → Set X)
    (ho : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i) :
    ∃ s : Set ι, b.Small s ∧ ∀ x, ∃ i, x ∈ U i ∧ ∃ j ∈ s, (U i ∩ U j).Nonempty := by
  obtain ⟨𝒱, hv, hb, he⟩ := h (range U) (forall_mem_range.mpr ho) (range_cover hc)
  obtain ⟨s, hs, hu⟩ := select_indices hv hb
  refine ⟨s, hs, fun x ↦ ?_⟩
  obtain ⟨_, ⟨i, rfl⟩, hm, V, hv', hn⟩ :=
    mem_family_star.mp (he.symm ▸ mem_univ x : x ∈ star (⋃₀ 𝒱) (range U))
  obtain ⟨j, hj, rfl⟩ := hu V hv'
  exact ⟨i, hm, j, hj, hn⟩

/-- The point condition implies the family condition for the same size bound. -/
theorem PointStar.familyStar (h : PointStar b X) : FamilyStar b X := by
  intro 𝒰 ho hc
  obtain ⟨A, ha, he⟩ := h 𝒰 ho hc
  choose f hf hm using covered hc
  refine ⟨_, image_subset_iff.mpr (fun x _ ↦ hf x), ha.image f, eq_univ_of_forall fun x ↦ ?_⟩
  have hs : A ⊆ ⋃₀ (f '' A) :=
    fun y hy ↦ mem_sUnion.mpr ⟨_, mem_image_of_mem f hy, hm y⟩
  exact star_mono hs (he.symm ▸ mem_univ x)

end TopologyByExample.StarCover
