/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.StrongLocalTree
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.RadialMore

/-!
# Nested bases in strongly locally homogeneous spaces

A strongly locally homogeneous C-space has a base whose intersecting members
are comparable by inclusion. At a point this gives a chain of neighbourhoods,
from which a well-ordered decreasing base can be selected. Globally, the union
of all basic squares contained in a neighbourhood of the diagonal is an
equivalence relation. These facts also hold in every subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StrongLocalNested

variable {X : Type*} {B : Set (Set X)}

/-- A family in which any two intersecting members are nested. -/
@[expose] def Nested {Z : Type*} (B : Set (Set Z)) : Prop :=
  ∀ U ∈ B, ∀ V ∈ B, (U ∩ V).Nonempty → U ⊆ V ∨ V ⊆ U

/-- Traces of a nested family are nested. -/
theorem Nested.subspace (h : Nested B) (D : Set X) :
    Nested ((preimage (Subtype.val : D → X)) '' B) := by
  rintro _ ⟨U, hu, rfl⟩ _ ⟨V, hv, rfl⟩ ⟨x, hx, hx'⟩
  exact (h U hu V hv ⟨x.val, hx, hx'⟩).imp (fun hs ↦ preimage_mono hs) (fun hs ↦ preimage_mono hs)

private structure AtPoint (B : Set (Set X)) (x : X) where
  val : Set X
  mem : val ∈ B
  contains : x ∈ val

variable [TopologicalSpace X]

/-- Well-order the basic neighbourhoods and retain one whenever it contains
no earlier one. The retained family decreases and remains a basis. -/
theorem wellBased_of_nested (hb : IsTopologicalBasis B) (hn : Nested B) :
    RadialMore.WellBased X := by
  classical
  refine ⟨fun x ↦ ?_⟩
  let A := AtPoint B x
  let : LinearOrder A := WellOrderingRel.isWellOrder.linearOrder
  have : WellFoundedLT A := (WellOrderingRel.isWellOrder (α := A)).wf
  let J := {U : A | ∀ V : A, V < U → ¬ V.val ⊆ U.val}
  have refineSet (V : Set X) (hv : V ∈ 𝓝 x) : ∃ j : J, j.val.val ⊆ V := by
    obtain ⟨U, hu, hx, hs⟩ := hb.mem_nhds_iff.mp hv
    obtain ⟨W, hw, hm⟩ := wellFounded_lt.has_min {W : A | W.val ⊆ V} ⟨⟨U, hu, hx⟩, hs⟩
    exact ⟨⟨W, fun Z h h' ↦ hm Z (h'.trans hw) h⟩, hw⟩
  obtain ⟨a, _⟩ := refineSet univ univ_mem
  have : Nonempty J := ⟨a⟩
  have : WellFoundedLT J := InvImage.wf Subtype.val (wellFounded_lt (α := A))
  refine RadialMore.based (I := J) (B := fun j ↦ j.val.val) ⟨hasBasis_iff.mpr ?_, ?_⟩
  · intro V
    constructor
    · intro hv
      obtain ⟨j, hj⟩ := refineSet V hv
      exact ⟨j, trivial, hj⟩
    rintro ⟨j, _, hj⟩
    exact mem_of_superset ((hb.isOpen j.val.mem).mem_nhds j.val.contains) hj
  intro i j hij
  rcases hij.eq_or_lt with h | h
  · rw [h]
  exact (hn _ i.val.mem _ j.val.mem ⟨x, i.val.contains, j.val.contains⟩).resolve_left
    (j.property _ h)

/-- In a space with a nested base every neighbourhood of the diagonal contains
an equivalence relation which is itself a neighbourhood of the diagonal. -/
theorem diagonal (hb : IsTopologicalBasis B) (hn : Nested B) {R : X → X → Prop}
    (hr : DiagonalNeighbourhood R) :
    ∃ S, Equivalence S ∧ DiagonalNeighbourhood S ∧ ∀ x y, S x y → R x y := by
  let S (x y : X) := ∃ U ∈ B, x ∈ U ∧ y ∈ U ∧ ∀ a ∈ U, ∀ b ∈ U, R a b
  have hs : DiagonalNeighbourhood S := by
    intro x
    obtain ⟨V, hv, hx, hV⟩ := hr x
    obtain ⟨U, hu, hxu, huv⟩ := hb.exists_subset_of_mem_open hx hv
    exact ⟨U, hb.isOpen hu, hxu, fun y hy z hz ↦
      ⟨U, hu, hy, hz, fun a ha b hb ↦ hV a (huv ha) b (huv hb)⟩⟩
  refine ⟨S, ⟨?_, ?_, ?_⟩, hs, ?_⟩
  · intro x
    obtain ⟨_, _, hx, h⟩ := hs x
    exact h x hx x hx
  · rintro x y ⟨U, hu, hx, hy, h⟩
    exact ⟨U, hu, hy, hx, h⟩
  · rintro x y z ⟨U, hu, hx, hy, h⟩ ⟨V, hv, hy', hz, h'⟩
    rcases hn U hu V hv ⟨y, hy, hy'⟩ with huv | hvu
    · exact ⟨V, hv, huv hx, hz, h'⟩
    exact ⟨U, hu, hx, hvu hz, h⟩
  · rintro x y ⟨_, _, hx, hy, h⟩
    exact h x hx y hy

/-- A nested base yields strong collectionwise normality. -/
theorem strong_of_nested (hb : IsTopologicalBasis B) (hn : Nested B) :
    StronglyCollectionwiseNormalSpace X := by
  refine ⟨fun R hr ↦ ?_⟩
  obtain ⟨S, he, hs, hsr⟩ := diagonal hb hn hr
  exact ⟨S, hs, fun x _ z h h' ↦ hsr x z (he.trans h h')⟩

/-- Collectionwise normality holds in all subspaces of a space with a nested base. -/
theorem hereditary_of_nested (hb : IsTopologicalBasis B) (hn : Nested B) :
    HereditarilyCollectionwiseNormalSpace X := by
  refine ⟨fun D ↦ ?_⟩
  have : StronglyCollectionwiseNormalSpace D :=
    strong_of_nested (hb.induced (Subtype.val : D → X)) (hn.subspace D)
  exact collectionwise_of_strongCollectionwise

/-- The saturation of one closed set under a suitable open equivalence relation
is clopen and misses the other. -/
theorem ultra_of_nested (hb : IsTopologicalBasis B) (hn : Nested B) :
    UltranormalSpace X := by
  refine ⟨fun A D ha hd had ↦ ?_⟩
  let R (x y : X) := x ∈ A → y ∉ D
  have hr : DiagonalNeighbourhood R := by
    intro x
    by_cases hx : x ∈ A
    · exact ⟨Dᶜ, hd.isOpen_compl, disjoint_left.mp had hx, fun _ _ _ hz _ ↦ hz⟩
    exact ⟨Aᶜ, ha.isOpen_compl, hx, fun _ hy _ _ hy' ↦ (hy hy').elim⟩
  obtain ⟨S, he, hs, hsr⟩ := diagonal hb hn hr
  let U := {y | ∃ x ∈ A, S x y}
  refine ⟨U, ⟨isOpen_compl_iff.mp ?_, ?_⟩, fun x hx ↦ ⟨x, hx, he.refl x⟩, ?_⟩
  · apply isOpen_iff_forall_mem_open.mpr
    intro x hx
    obtain ⟨V, hv, hxv, h⟩ := hs x
    refine ⟨V, ?_, hv, hxv⟩
    rintro y hy ⟨a, ha, hay⟩
    exact hx ⟨a, ha, he.trans hay (h y hy x hxv)⟩
  · apply isOpen_iff_forall_mem_open.mpr
    rintro x ⟨a, ha, hax⟩
    obtain ⟨V, hv, hxv, h⟩ := hs x
    exact ⟨V, fun y hy ↦ ⟨a, ha, he.trans hax (h x hxv y hy)⟩, hv, hxv⟩
  · rintro y hy ⟨a, ha, hay⟩
    exact hsr a y hay ha hy

/-- The interiors of principal upper sets. -/
@[expose] def principalInteriors (X : Type*) [TopologicalSpace X] : Set (Set X) :=
  range fun y : X ↦ interior (saturation ({y} : Set X))

/-- In a strongly locally homogeneous C-space the interiors of principal
upper sets form a nested base. -/
theorem basis [StronglyLocallyHomogeneousSpace X] [CSpace X] :
    IsTopologicalBasis (principalInteriors X) ∧ Nested (principalInteriors X) := by
  constructor
  · apply isTopologicalBasis_of_isOpen_of_nhds
    · rintro _ ⟨_, rfl⟩
      exact isOpen_interior
    intro x U hx hu
    obtain ⟨y, hy, hi⟩ := CSpace.exists_mem_interior_saturation U hu x hx
    exact ⟨_, mem_range_self y, hi, interior_subset.trans
      (show saturation ({y} : Set X) ⊆ U from fun _ hz ↦ hz U ⟨hu, singleton_subset_iff.mpr hy⟩)⟩
  · rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ ⟨z, hx, hy⟩
    have hx' := interior_subset hx
    have hy' := interior_subset hy
    simp only [saturation_singleton_eq] at hx' hy' ⊢
    rcases StrongLocalTree.chain (show SpecLE x z from hx') (show SpecLE y z from hy') with h | h
    · exact Or.inr (interior_mono fun _ hw ↦ h.trans hw)
    exact Or.inl (interior_mono fun _ hw ↦ h.trans hw)

variable [StronglyLocallyHomogeneousSpace X]

section CSpace

variable [CSpace X]

/-- Strongly locally homogeneous C-spaces are well-based. -/
theorem wellBased : RadialMore.WellBased X :=
  wellBased_of_nested (basis (X := X)).1 basis.2

/-- Strongly locally homogeneous C-spaces are strongly collectionwise normal. -/
theorem strong : StronglyCollectionwiseNormalSpace X :=
  strong_of_nested (basis (X := X)).1 basis.2

/-- Strongly locally homogeneous C-spaces are hereditarily collectionwise normal. -/
theorem hereditary : HereditarilyCollectionwiseNormalSpace X :=
  hereditary_of_nested (basis (X := X)).1 basis.2

/-- Strongly locally homogeneous C-spaces are ultranormal. -/
theorem ultra : UltranormalSpace X :=
  ultra_of_nested (basis (X := X)).1 basis.2

end CSpace

/-- Global homogeneity and failure of R₀ suffice in place of the C-space assumption. -/
theorem of_not_r0 [HomogeneousSpace X] (h : ¬R0Space X) :
    RadialMore.WellBased X ∧ HereditarilyCollectionwiseNormalSpace X ∧
      StronglyCollectionwiseNormalSpace X ∧ UltranormalSpace X := by
  have := StrongLocalCones.cSpace h
  exact ⟨wellBased, hereditary, strong, ultra⟩

end TopologyByExample.StrongLocalNested
