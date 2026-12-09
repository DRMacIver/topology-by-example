/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.SigmaCompact
public import TopologyByExample.Cardinals.Inequalities

/-!
# Operator calculus for topological cardinal functions

This module establishes how topological cardinal functions behave under disjoint sums, products,
subspaces, and continuous surjections.

## Main results

* **Tropical (max-additive) laws for disjoint sums `X ⊕ Y`:**
  Every invariant in the Classic Six satisfies `f (X ⊕ Y) = max (f X) (f Y)`:
  `card_sum`, `weight_sum`, `density_sum`, `cellularity_sum`, `lindelofDegree_sum`, and
  `character_sum`.
* **Product laws for `X × Y`:**
  `card_prod`, `weight_prod`, `character_prod`, `density_prod_le`,
  `lindelofDegree_prod_compact_right` (via the tube lemma), and exact formulas for
  `Discrete × Y` (`cellularity_prod_discrete_left`, `density_prod_discrete_left`,
  `lindelofDegree_prod_discrete_left`).
* **Subspace, compactness, and surjection laws:**
  `lindelofDegree_compact`, `lindelofDegree_sigmaCompact`, `character_subtype_le`,
  `cellularity_dense_subtype`, `localCharacter_dense_subtype` (for `RegularSpace`), and
  monotonicity of `c`, `d`, `L` under continuous surjections.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace Topology Cardinal Filter Function

namespace TopologyByExample.Cardinals

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### Helper arithmetic -/

private theorem add_eq_max_of_aleph0_le {a b : Cardinal.{u}}
    (ha : (ℵ₀ : Cardinal.{u}) ≤ a) :
    a + b = max a b :=
  Cardinal.add_eq_max ha

private theorem mk_iUnion_le_mul' {ι : Type u} {α : Type u} (f : ι → Set α)
    {κ : Cardinal.{u}} (hκ : ∀ i, #(f i) ≤ κ) :
    #(⋃ i, f i) ≤ #ι * κ := by
  let g : (Σ i : ι, f i) → ⋃ i, f i :=
    fun p ↦ ⟨p.2.val, mem_iUnion.mpr ⟨p.1, p.2.property⟩⟩
  have hsurj : Surjective g := by
    rintro ⟨a, ha⟩
    rcases mem_iUnion.mp ha with ⟨i, hi⟩
    exact ⟨⟨i, ⟨a, hi⟩⟩, rfl⟩
  calc
    #(⋃ i, f i) ≤ #(Σ i : ι, f i) := Cardinal.mk_le_of_surjective hsurj
    _ = Cardinal.sum (fun i : ι ↦ #(f i)) := Cardinal.mk_sigma _
    _ ≤ Cardinal.sum (fun _ : ι ↦ κ) := Cardinal.sum_le_sum _ _ hκ
    _ = #ι * κ := by rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]

/-! ### Disjoint sums: the tropical (max-additive) calculus -/

/-- `card (X ⊕ Y) = max (card X) (card Y)`. -/
theorem card_sum (X Y : Type u) : card (X ⊕ Y) = max (card X) (card Y) := by
  refine le_antisymm ?_ ?_
  · rw [card_le_iff ((aleph0_le_card X).trans (le_max_left _ _)), Cardinal.mk_sum,
      Cardinal.lift_id, Cardinal.lift_id]
    calc
      #X + #Y ≤ card X + card Y := add_le_add (mk_le_card X) (mk_le_card Y)
      _ = max (card X) (card Y) := add_eq_max_of_aleph0_le (aleph0_le_card X)
  · refine max_le ?_ ?_
    · exact max_le_max_left _ (Cardinal.mk_le_of_injective Sum.inl_injective)
    · exact max_le_max_left _ (Cardinal.mk_le_of_injective Sum.inr_injective)

/-- `weight (X ⊕ Y) = max (weight X) (weight Y)`. -/
theorem weight_sum (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    weight (X ⊕ Y) = max (weight X) (weight Y) := by
  refine le_antisymm ?_ (max_le ?_ ?_)
  · have hinf : (ℵ₀ : Cardinal.{u}) ≤ max (weight X) (weight Y) :=
      (aleph0_le_weight X).trans (le_max_left _ _)
    rw [weight_le_iff hinf]
    obtain ⟨BX, hBX, hBXcard⟩ := exists_basis_mk_le_weight X
    obtain ⟨BY, hBY, hBYcard⟩ := exists_basis_mk_le_weight Y
    let B : Set (Set (X ⊕ Y)) :=
      ((fun U ↦ Sum.inl '' U) '' BX) ∪ ((fun V ↦ Sum.inr '' V) '' BY)
    refine ⟨B, ?_, ?_⟩
    · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
      · rintro _ (⟨U, hU, rfl⟩ | ⟨V, hV, rfl⟩)
        · exact isOpenMap_inl U (hBX.isOpen hU)
        · exact isOpenMap_inr V (hBY.isOpen hV)
      · rintro (x | y) W hxW hW
        · have hUopen : IsOpen (Sum.inl ⁻¹' W) := hW.preimage continuous_inl
          obtain ⟨U, hUB, hxU, hUW⟩ := hBX.exists_subset_of_mem_open hxW hUopen
          refine ⟨Sum.inl '' U, Or.inl ⟨U, hUB, rfl⟩, ⟨x, hxU, rfl⟩, ?_⟩
          rintro _ ⟨x', hx', rfl⟩; exact hUW hx'
        · have hVopen : IsOpen (Sum.inr ⁻¹' W) := hW.preimage continuous_inr
          obtain ⟨V, hVB, hyV, hVW⟩ := hBY.exists_subset_of_mem_open hxW hVopen
          refine ⟨Sum.inr '' V, Or.inr ⟨V, hVB, rfl⟩, ⟨y, hyV, rfl⟩, ?_⟩
          rintro _ ⟨y', hy', rfl⟩; exact hVW hy'
    · calc
        #B ≤ #(((fun U ↦ Sum.inl '' U) '' BX) : Set (Set (X ⊕ Y))) +
              #(((fun V ↦ Sum.inr '' V) '' BY) : Set (Set (X ⊕ Y))) := Cardinal.mk_union_le _ _
        _ ≤ #BX + #BY := add_le_add Cardinal.mk_image_le Cardinal.mk_image_le
        _ ≤ weight X + weight Y := add_le_add hBXcard hBYcard
        _ = max (weight X) (weight Y) :=
          add_eq_max_of_aleph0_le (aleph0_le_weight X)
  · rw [weight_le_iff (aleph0_le_weight (X ⊕ Y))]
    obtain ⟨B, hB, hBcard⟩ := exists_basis_mk_le_weight (X ⊕ Y)
    refine ⟨(fun U ↦ Sum.inl ⁻¹' U) '' B, ?_, (Cardinal.mk_image_le).trans hBcard⟩
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨U, hU, rfl⟩; exact (hB.isOpen hU).preimage continuous_inl
    · intro x U hxU hU
      obtain ⟨V, hVB, hxV, hVU⟩ := hB.exists_subset_of_mem_open
        (show Sum.inl x ∈ Sum.inl '' U from ⟨x, hxU, rfl⟩) (isOpenMap_inl U hU)
      refine ⟨Sum.inl ⁻¹' V, ⟨V, hVB, rfl⟩, hxV, fun x' hx' ↦ ?_⟩
      rcases hVU hx' with ⟨x'', hx'', hEq⟩
      exact Sum.inl_injective hEq ▸ hx''
  · rw [weight_le_iff (aleph0_le_weight (X ⊕ Y))]
    obtain ⟨B, hB, hBcard⟩ := exists_basis_mk_le_weight (X ⊕ Y)
    refine ⟨(fun U ↦ Sum.inr ⁻¹' U) '' B, ?_, (Cardinal.mk_image_le).trans hBcard⟩
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨U, hU, rfl⟩; exact (hB.isOpen hU).preimage continuous_inr
    · intro y U hyU hU
      obtain ⟨V, hVB, hyV, hVU⟩ := hB.exists_subset_of_mem_open
        (show Sum.inr y ∈ Sum.inr '' U from ⟨y, hyU, rfl⟩) (isOpenMap_inr U hU)
      refine ⟨Sum.inr ⁻¹' V, ⟨V, hVB, rfl⟩, hyV, fun y' hy' ↦ ?_⟩
      rcases hVU hy' with ⟨y'', hy'', hEq⟩
      exact Sum.inr_injective hEq ▸ hy''

/-- `density (X ⊕ Y) = max (density X) (density Y)`. -/
theorem density_sum (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    density (X ⊕ Y) = max (density X) (density Y) := by
  refine le_antisymm ?_ (max_le ?_ ?_)
  · rw [density_le_iff ((aleph0_le_density X).trans (le_max_left _ _))]
    obtain ⟨DX, hDX, hDXcard⟩ := exists_dense_mk_le_density X
    obtain ⟨DY, hDY, hDYcard⟩ := exists_dense_mk_le_density Y
    refine ⟨(Sum.inl '' DX) ∪ (Sum.inr '' DY), ?_, ?_⟩
    · rw [dense_iff_inter_open]
      intro U hU ⟨p, hpU⟩
      rcases p with x | y
      · obtain ⟨x', hx'U, hx'D⟩ :=
          hDX.inter_open_nonempty (Sum.inl ⁻¹' U) (hU.preimage continuous_inl) ⟨x, hpU⟩
        exact ⟨Sum.inl x', hx'U, Or.inl ⟨x', hx'D, rfl⟩⟩
      · obtain ⟨y', hy'U, hy'D⟩ :=
          hDY.inter_open_nonempty (Sum.inr ⁻¹' U) (hU.preimage continuous_inr) ⟨y, hpU⟩
        exact ⟨Sum.inr y', hy'U, Or.inr ⟨y', hy'D, rfl⟩⟩
    · calc
        #((Sum.inl '' DX) ∪ (Sum.inr '' DY) : Set (X ⊕ Y))
          ≤ #(Sum.inl '' DX) + #(Sum.inr '' DY) := Cardinal.mk_union_le _ _
        _ ≤ #DX + #DY := add_le_add Cardinal.mk_image_le Cardinal.mk_image_le
        _ ≤ density X + density Y := add_le_add hDXcard hDYcard
        _ = max (density X) (density Y) :=
          add_eq_max_of_aleph0_le (aleph0_le_density X)
  · rw [density_le_iff (aleph0_le_density (X ⊕ Y))]
    obtain ⟨D, hD, hDcard⟩ := exists_dense_mk_le_density (X ⊕ Y)
    refine ⟨Sum.inl ⁻¹' D, ?_, ?_⟩
    · rw [dense_iff_inter_open]
      intro U hU hne
      obtain ⟨p, hpU, hpD⟩ := hD.inter_open_nonempty (Sum.inl '' U) (isOpenMap_inl U hU)
        (hne.image Sum.inl)
      rcases hpU with ⟨x, hxU, rfl⟩
      exact ⟨x, hxU, hpD⟩
    · exact (Cardinal.mk_le_of_injective
        (f := fun x : (Sum.inl ⁻¹' D : Set X) ↦ (⟨Sum.inl x.val, x.property⟩ : D))
        fun _ _ h ↦ Subtype.ext (Sum.inl_injective (congrArg Subtype.val h))).trans hDcard
  · rw [density_le_iff (aleph0_le_density (X ⊕ Y))]
    obtain ⟨D, hD, hDcard⟩ := exists_dense_mk_le_density (X ⊕ Y)
    refine ⟨Sum.inr ⁻¹' D, ?_, ?_⟩
    · rw [dense_iff_inter_open]
      intro U hU hne
      obtain ⟨p, hpU, hpD⟩ := hD.inter_open_nonempty (Sum.inr '' U) (isOpenMap_inr U hU)
        (hne.image Sum.inr)
      rcases hpU with ⟨y, hyU, rfl⟩
      exact ⟨y, hyU, hpD⟩
    · exact (Cardinal.mk_le_of_injective
        (f := fun y : (Sum.inr ⁻¹' D : Set Y) ↦ (⟨Sum.inr y.val, y.property⟩ : D))
        fun _ _ h ↦ Subtype.ext (Sum.inr_injective (congrArg Subtype.val h))).trans hDcard

/-- `cellularity (X ⊕ Y) = max (cellularity X) (cellularity Y)`. -/
theorem cellularity_sum (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    cellularity (X ⊕ Y) = max (cellularity X) (cellularity Y) := by
  refine le_antisymm ?_ (max_le ?_ ?_)
  · rw [cellularity_le_iff ((aleph0_le_cellularity X).trans (le_max_left _ _))]
    intro U hopen hdisj
    let UX : Set (Set X) := {V : Set X | ∃ u ∈ U, V = Sum.inl ⁻¹' u ∧ V.Nonempty}
    let UY : Set (Set Y) := {V : Set Y | ∃ u ∈ U, V = Sum.inr ⁻¹' u ∧ V.Nonempty}
    have hUXopen : ∀ v ∈ UX, IsOpen v ∧ v.Nonempty := by
      rintro v ⟨u, hu, rfl, hne⟩; exact ⟨(hopen u hu).1.preimage continuous_inl, hne⟩
    have hUXdisj : UX.PairwiseDisjoint id := by
      rintro v₁ ⟨u₁, hu₁, rfl, -⟩ v₂ ⟨u₂, hu₂, rfl, -⟩ hne
      have hne' : u₁ ≠ u₂ := fun h ↦ hne (congrArg (Sum.inl ⁻¹' ·) h)
      exact (hdisj hu₁ hu₂ hne').preimage Sum.inl
    have hUYopen : ∀ v ∈ UY, IsOpen v ∧ v.Nonempty := by
      rintro v ⟨u, hu, rfl, hne⟩; exact ⟨(hopen u hu).1.preimage continuous_inr, hne⟩
    have hUYdisj : UY.PairwiseDisjoint id := by
      rintro v₁ ⟨u₁, hu₁, rfl, -⟩ v₂ ⟨u₂, hu₂, rfl, -⟩ hne
      have hne' : u₁ ≠ u₂ := fun h ↦ hne (congrArg (Sum.inr ⁻¹' ·) h)
      exact (hdisj hu₁ hu₂ hne').preimage Sum.inr
    have hUXle : #UX ≤ cellularity X := mk_le_cellularity hUXopen hUXdisj
    have hUYle : #UY ≤ cellularity Y := mk_le_cellularity hUYopen hUYdisj
    let U₁ : Set (Set (X ⊕ Y)) := {u ∈ U | (Sum.inl ⁻¹' u).Nonempty}
    let U₂ : Set (Set (X ⊕ Y)) := {u ∈ U | (Sum.inr ⁻¹' u).Nonempty}
    have hUsub : U ⊆ U₁ ∪ U₂ := by
      intro u hu
      rcases (hopen u hu).2 with ⟨x | y, hp⟩
      · exact Or.inl ⟨hu, ⟨x, hp⟩⟩
      · exact Or.inr ⟨hu, ⟨y, hp⟩⟩
    have hU₁le : #U₁ ≤ #UX := by
      refine Cardinal.mk_le_of_injective
        (f := fun u : U₁ ↦ (⟨Sum.inl ⁻¹' u.val, ⟨u.val, u.property.1, rfl, u.property.2⟩⟩ : UX)) ?_
      intro u₁ u₂ h
      by_contra hne
      have hd : Disjoint (Sum.inl ⁻¹' u₁.val) (Sum.inl ⁻¹' u₂.val) :=
        (hdisj u₁.property.1 u₂.property.1 (fun h' ↦ hne (Subtype.ext h'))).preimage Sum.inl
      have heq : Sum.inl ⁻¹' u₁.val = Sum.inl ⁻¹' u₂.val := congrArg Subtype.val h
      rw [heq] at hd
      rcases u₂.property.2 with ⟨x, hx⟩
      exact Set.disjoint_left.mp hd hx hx
    have hU₂le : #U₂ ≤ #UY := by
      refine Cardinal.mk_le_of_injective
        (f := fun u : U₂ ↦ (⟨Sum.inr ⁻¹' u.val, ⟨u.val, u.property.1, rfl, u.property.2⟩⟩ : UY)) ?_
      intro u₁ u₂ h
      by_contra hne
      have hd : Disjoint (Sum.inr ⁻¹' u₁.val) (Sum.inr ⁻¹' u₂.val) :=
        (hdisj u₁.property.1 u₂.property.1 (fun h' ↦ hne (Subtype.ext h'))).preimage Sum.inr
      have heq : Sum.inr ⁻¹' u₁.val = Sum.inr ⁻¹' u₂.val := congrArg Subtype.val h
      rw [heq] at hd
      rcases u₂.property.2 with ⟨y, hy⟩
      exact Set.disjoint_left.mp hd hy hy
    calc
      #U ≤ #((U₁ ∪ U₂ : Set (Set (X ⊕ Y)))) := Cardinal.mk_le_mk_of_subset hUsub
      _ ≤ #U₁ + #U₂ := Cardinal.mk_union_le U₁ U₂
      _ ≤ #UX + #UY := add_le_add hU₁le hU₂le
      _ ≤ cellularity X + cellularity Y := add_le_add hUXle hUYle
      _ = max (cellularity X) (cellularity Y) :=
        add_eq_max_of_aleph0_le (aleph0_le_cellularity X)
  · rw [cellularity_le_iff (aleph0_le_cellularity (X ⊕ Y))]
    intro U hopen hdisj
    let V : Set (Set (X ⊕ Y)) := (fun u ↦ Sum.inl '' u) '' U
    have hVopen : ∀ v ∈ V, IsOpen v ∧ v.Nonempty := by
      rintro _ ⟨u, hu, rfl⟩; exact ⟨isOpenMap_inl u (hopen u hu).1, (hopen u hu).2.image Sum.inl⟩
    have hVdisj : V.PairwiseDisjoint id := by
      rintro _ ⟨u₁, hu₁, rfl⟩ _ ⟨u₂, hu₂, rfl⟩ hne
      exact Set.disjoint_image_of_injective Sum.inl_injective
        (hdisj hu₁ hu₂ (fun h ↦ hne (congrArg (Sum.inl '' ·) h)))
    have hinj : Set.InjOn (fun u : Set X ↦ (Sum.inl : X → X ⊕ Y) '' u) U :=
      fun _ _ _ _ h ↦ Sum.inl_injective.image_injective h
    calc
      #U = #V := (Cardinal.mk_image_eq_of_injOn _ _ hinj).symm
      _ ≤ cellularity (X ⊕ Y) := mk_le_cellularity hVopen hVdisj
  · rw [cellularity_le_iff (aleph0_le_cellularity (X ⊕ Y))]
    intro U hopen hdisj
    let V : Set (Set (X ⊕ Y)) := (fun u ↦ Sum.inr '' u) '' U
    have hVopen : ∀ v ∈ V, IsOpen v ∧ v.Nonempty := by
      rintro _ ⟨u, hu, rfl⟩; exact ⟨isOpenMap_inr u (hopen u hu).1, (hopen u hu).2.image Sum.inr⟩
    have hVdisj : V.PairwiseDisjoint id := by
      rintro _ ⟨u₁, hu₁, rfl⟩ _ ⟨u₂, hu₂, rfl⟩ hne
      exact Set.disjoint_image_of_injective Sum.inr_injective
        (hdisj hu₁ hu₂ (fun h ↦ hne (congrArg (Sum.inr '' ·) h)))
    have hinj : Set.InjOn (fun u : Set Y ↦ (Sum.inr : Y → X ⊕ Y) '' u) U :=
      fun _ _ _ _ h ↦ Sum.inr_injective.image_injective h
    calc
      #U = #V := (Cardinal.mk_image_eq_of_injOn _ _ hinj).symm
      _ ≤ cellularity (X ⊕ Y) := mk_le_cellularity hVopen hVdisj

/-- `lindelofDegree (X ⊕ Y) = max (lindelofDegree X) (lindelofDegree Y)`. -/
theorem lindelofDegree_sum (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    lindelofDegree (X ⊕ Y) = max (lindelofDegree X) (lindelofDegree Y) := by
  refine le_antisymm ?_ (max_le ?_ ?_)
  · rw [lindelofDegree_le_iff ((aleph0_le_lindelofDegree X).trans (le_max_left _ _))]
    intro U hopen hcov
    let UX : Set (Set X) := (fun u ↦ Sum.inl ⁻¹' u) '' U
    let UY : Set (Set Y) := (fun u ↦ Sum.inr ⁻¹' u) '' U
    have hUXopen : ∀ v ∈ UX, IsOpen v := by
      rintro _ ⟨u, hu, rfl⟩; exact (hopen u hu).preimage continuous_inl
    have hUXcov : ⋃₀ UX = Set.univ := by
      ext x
      simp only [mem_sUnion, mem_univ, iff_true]
      have hx : Sum.inl x ∈ ⋃₀ U := by rw [hcov]; trivial
      rcases mem_sUnion.mp hx with ⟨u, hu, hxu⟩
      exact ⟨Sum.inl ⁻¹' u, ⟨u, hu, rfl⟩, hxu⟩
    have hUYopen : ∀ v ∈ UY, IsOpen v := by
      rintro _ ⟨u, hu, rfl⟩; exact (hopen u hu).preimage continuous_inr
    have hUYcov : ⋃₀ UY = Set.univ := by
      ext y
      simp only [mem_sUnion, mem_univ, iff_true]
      have hy : Sum.inr y ∈ ⋃₀ U := by rw [hcov]; trivial
      rcases mem_sUnion.mp hy with ⟨u, hu, hyu⟩
      exact ⟨Sum.inr ⁻¹' u, ⟨u, hu, rfl⟩, hyu⟩
    obtain ⟨VX, hVXsub, hVXcard, hVXcov⟩ := exists_subcover_mk_le_lindelofDegree hUXopen hUXcov
    obtain ⟨VY, hVYsub, hVYcard, hVYcov⟩ := exists_subcover_mk_le_lindelofDegree hUYopen hUYcov
    choose gX hgXU hgXeq using fun v : VX ↦ hVXsub v.property
    choose gY hgYU hgYeq using fun v : VY ↦ hVYsub v.property
    refine ⟨range gX ∪ range gY, ?_, ?_, ?_⟩
    · rintro _ (⟨v, rfl⟩ | ⟨v, rfl⟩)
      · exact hgXU v
      · exact hgYU v
    · calc
        #((range gX ∪ range gY : Set (Set (X ⊕ Y)))) ≤ #(range gX) + #(range gY) :=
          Cardinal.mk_union_le _ _
        _ ≤ #VX + #VY := add_le_add Cardinal.mk_range_le Cardinal.mk_range_le
        _ ≤ lindelofDegree X + lindelofDegree Y := add_le_add hVXcard hVYcard
        _ = max (lindelofDegree X) (lindelofDegree Y) :=
          add_eq_max_of_aleph0_le (aleph0_le_lindelofDegree X)
    · ext p
      simp only [mem_sUnion, mem_univ, iff_true]
      rcases p with x | y
      · have hx : x ∈ ⋃₀ VX := by rw [hVXcov]; trivial
        rcases mem_sUnion.mp hx with ⟨v, hvVX, hxv⟩
        refine ⟨gX ⟨v, hvVX⟩, Or.inl ⟨⟨v, hvVX⟩, rfl⟩, ?_⟩
        have heq : Sum.inl ⁻¹' gX ⟨v, hvVX⟩ = v := hgXeq ⟨v, hvVX⟩
        have hx' : x ∈ Sum.inl ⁻¹' gX ⟨v, hvVX⟩ := heq.symm ▸ hxv
        exact hx'
      · have hy : y ∈ ⋃₀ VY := by rw [hVYcov]; trivial
        rcases mem_sUnion.mp hy with ⟨v, hvVY, hyv⟩
        refine ⟨gY ⟨v, hvVY⟩, Or.inr ⟨⟨v, hvVY⟩, rfl⟩, ?_⟩
        have heq : Sum.inr ⁻¹' gY ⟨v, hvVY⟩ = v := hgYeq ⟨v, hvVY⟩
        have hy' : y ∈ Sum.inr ⁻¹' gY ⟨v, hvVY⟩ := heq.symm ▸ hyv
        exact hy'
  · rw [lindelofDegree_le_iff (aleph0_le_lindelofDegree (X ⊕ Y))]
    intro U hopen hcov
    let 𝒲 : Set (Set (X ⊕ Y)) := insert (range Sum.inr) ((fun u ↦ Sum.inl '' u) '' U)
    have h𝒲open : ∀ w ∈ 𝒲, IsOpen w := by
      rintro w (rfl | ⟨u, hu, rfl⟩)
      · exact isOpen_range_inr
      · exact isOpenMap_inl u (hopen u hu)
    have h𝒲cov : ⋃₀ 𝒲 = Set.univ := by
      ext (x | y)
      · simp only [mem_sUnion, mem_univ, iff_true]
        have hx : x ∈ ⋃₀ U := by rw [hcov]; trivial
        rcases mem_sUnion.mp hx with ⟨u, hu, hxu⟩
        exact ⟨Sum.inl '' u, Or.inr ⟨u, hu, rfl⟩, ⟨x, hxu, rfl⟩⟩
      · simp only [mem_sUnion, mem_univ, iff_true]
        exact ⟨range Sum.inr, Or.inl rfl, ⟨y, rfl⟩⟩
    obtain ⟨V, hVsub, hVcard, hVcov⟩ := exists_subcover_mk_le_lindelofDegree h𝒲open h𝒲cov
    let V' : Set (Set (X ⊕ Y)) := {v ∈ V | v ≠ range Sum.inr}
    refine ⟨(fun v ↦ Sum.inl ⁻¹' v) '' V', ?_, ?_, ?_⟩
    · rintro _ ⟨v, ⟨hvV, hvne⟩, rfl⟩
      rcases hVsub hvV with rfl | ⟨u, hu, rfl⟩
      · exact absurd rfl hvne
      · simpa [Set.preimage_image_eq u Sum.inl_injective] using hu
    · exact (Cardinal.mk_image_le).trans
        ((Cardinal.mk_le_mk_of_subset (s := V') (t := V) fun _ h ↦ h.1).trans hVcard)
    · ext x
      simp only [mem_sUnion, mem_univ, iff_true]
      have hx : Sum.inl x ∈ ⋃₀ V := by rw [hVcov]; trivial
      rcases mem_sUnion.mp hx with ⟨v, hvV, hxv⟩
      have hvne : v ≠ range Sum.inr := by
        rintro rfl
        rcases hxv with ⟨y, hy⟩
        exact Sum.inl_ne_inr hy.symm
      exact ⟨Sum.inl ⁻¹' v, ⟨v, ⟨hvV, hvne⟩, rfl⟩, hxv⟩
  · rw [lindelofDegree_le_iff (aleph0_le_lindelofDegree (X ⊕ Y))]
    intro U hopen hcov
    let 𝒲 : Set (Set (X ⊕ Y)) := insert (range Sum.inl) ((fun u ↦ Sum.inr '' u) '' U)
    have h𝒲open : ∀ w ∈ 𝒲, IsOpen w := by
      rintro w (rfl | ⟨u, hu, rfl⟩)
      · exact isOpen_range_inl
      · exact isOpenMap_inr u (hopen u hu)
    have h𝒲cov : ⋃₀ 𝒲 = Set.univ := by
      ext (x | y)
      · simp only [mem_sUnion, mem_univ, iff_true]
        exact ⟨range Sum.inl, Or.inl rfl, ⟨x, rfl⟩⟩
      · simp only [mem_sUnion, mem_univ, iff_true]
        have hy : y ∈ ⋃₀ U := by rw [hcov]; trivial
        rcases mem_sUnion.mp hy with ⟨u, hu, hyu⟩
        exact ⟨Sum.inr '' u, Or.inr ⟨u, hu, rfl⟩, ⟨y, hyu, rfl⟩⟩
    obtain ⟨V, hVsub, hVcard, hVcov⟩ := exists_subcover_mk_le_lindelofDegree h𝒲open h𝒲cov
    let V' : Set (Set (X ⊕ Y)) := {v ∈ V | v ≠ range Sum.inl}
    refine ⟨(fun v ↦ Sum.inr ⁻¹' v) '' V', ?_, ?_, ?_⟩
    · rintro _ ⟨v, ⟨hvV, hvne⟩, rfl⟩
      rcases hVsub hvV with rfl | ⟨u, hu, rfl⟩
      · exact absurd rfl hvne
      · simpa [Set.preimage_image_eq u Sum.inr_injective] using hu
    · exact (Cardinal.mk_image_le).trans
        ((Cardinal.mk_le_mk_of_subset (s := V') (t := V) fun _ h ↦ h.1).trans hVcard)
    · ext y
      simp only [mem_sUnion, mem_univ, iff_true]
      have hy : Sum.inr y ∈ ⋃₀ V := by rw [hVcov]; trivial
      rcases mem_sUnion.mp hy with ⟨v, hvV, hyv⟩
      have hvne : v ≠ range Sum.inl := by
        rintro rfl
        rcases hyv with ⟨x, hx⟩
        exact Sum.inl_ne_inr hx
      exact ⟨Sum.inr ⁻¹' v, ⟨v, ⟨hvV, hvne⟩, rfl⟩, hyv⟩

/-- Local character at `Sum.inl x` in `X ⊕ Y` equals `localCharacter X x`. -/
theorem localCharacter_inl (x : X) :
    localCharacter (X ⊕ Y) (Sum.inl x) = localCharacter X x := by
  refine le_antisymm ?_ ?_
  · obtain ⟨B, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter x
    rw [← hcard]
    refine (localCharacter_le_of_basis (B := (fun u ↦ Sum.inl '' u) '' B) ?_ ?_).trans
      Cardinal.mk_image_le
    · rintro _ ⟨u, hu, rfl⟩
      exact ⟨isOpenMap_inl u (hopen u hu).1, ⟨x, (hopen u hu).2, rfl⟩⟩
    · intro U hU hxU
      obtain ⟨u, huB, huSub⟩ := hbase (Sum.inl ⁻¹' U) (hU.preimage continuous_inl) hxU
      refine ⟨Sum.inl '' u, ⟨u, huB, rfl⟩, ?_⟩
      rintro _ ⟨x', hx', rfl⟩; exact huSub hx'
  · obtain ⟨B, hopen, hbase, hcard⟩ :=
      exists_nhds_basis_mk_eq_localCharacter (X := X ⊕ Y) (Sum.inl x)
    rw [← hcard]
    refine (localCharacter_le_of_basis (B := (fun u ↦ Sum.inl ⁻¹' u) '' B) ?_ ?_).trans
      Cardinal.mk_image_le
    · rintro _ ⟨u, hu, rfl⟩
      exact ⟨(hopen u hu).1.preimage continuous_inl, (hopen u hu).2⟩
    · intro U hU hxU
      obtain ⟨u, huB, huSub⟩ := hbase (Sum.inl '' U) (isOpenMap_inl U hU) ⟨x, hxU, rfl⟩
      refine ⟨Sum.inl ⁻¹' u, ⟨u, huB, rfl⟩, fun x' hx' ↦ ?_⟩
      rcases huSub hx' with ⟨x'', hx'', hEq⟩
      exact Sum.inl_injective hEq ▸ hx''

/-- Local character at `Sum.inr y` in `X ⊕ Y` equals `localCharacter Y y`. -/
theorem localCharacter_inr (y : Y) :
    localCharacter (X ⊕ Y) (Sum.inr y) = localCharacter Y y := by
  refine le_antisymm ?_ ?_
  · obtain ⟨B, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter y
    rw [← hcard]
    refine (localCharacter_le_of_basis (B := (fun u ↦ Sum.inr '' u) '' B) ?_ ?_).trans
      Cardinal.mk_image_le
    · rintro _ ⟨u, hu, rfl⟩
      exact ⟨isOpenMap_inr u (hopen u hu).1, ⟨y, (hopen u hu).2, rfl⟩⟩
    · intro U hU hyU
      obtain ⟨u, huB, huSub⟩ := hbase (Sum.inr ⁻¹' U) (hU.preimage continuous_inr) hyU
      refine ⟨Sum.inr '' u, ⟨u, huB, rfl⟩, ?_⟩
      rintro _ ⟨y', hy', rfl⟩; exact huSub hy'
  · obtain ⟨B, hopen, hbase, hcard⟩ :=
      exists_nhds_basis_mk_eq_localCharacter (X := X ⊕ Y) (Sum.inr y)
    rw [← hcard]
    refine (localCharacter_le_of_basis (B := (fun u ↦ Sum.inr ⁻¹' u) '' B) ?_ ?_).trans
      Cardinal.mk_image_le
    · rintro _ ⟨u, hu, rfl⟩
      exact ⟨(hopen u hu).1.preimage continuous_inr, (hopen u hu).2⟩
    · intro U hU hyU
      obtain ⟨u, huB, huSub⟩ := hbase (Sum.inr '' U) (isOpenMap_inr U hU) ⟨y, hyU, rfl⟩
      refine ⟨Sum.inr ⁻¹' u, ⟨u, huB, rfl⟩, fun y' hy' ↦ ?_⟩
      rcases huSub hy' with ⟨y'', hy'', hEq⟩
      exact Sum.inr_injective hEq ▸ hy''

/-- `character (X ⊕ Y) = max (character X) (character Y)`. -/
theorem character_sum (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    character (X ⊕ Y) = max (character X) (character Y) := by
  refine le_antisymm ?_ (max_le ?_ ?_)
  · refine max_le ((aleph0_le_character X).trans (le_max_left _ _)) (ciSup_le' ?_)
    rintro (x | y)
    · rw [localCharacter_inl]
      exact (localCharacter_le_character x).trans (le_max_left _ _)
    · rw [localCharacter_inr]
      exact (localCharacter_le_character y).trans (le_max_right _ _)
  · refine max_le (aleph0_le_character (X ⊕ Y)) (ciSup_le' fun x ↦ ?_)
    rw [← localCharacter_inl (Y := Y) x]
    exact localCharacter_le_character (Sum.inl x)
  · refine max_le (aleph0_le_character (X ⊕ Y)) (ciSup_le' fun y ↦ ?_)
    rw [← localCharacter_inr (X := X) y]
    exact localCharacter_le_character (Sum.inr y)

/-! ### Compactness, subspaces, and continuous surjections -/

/-- Every compact space has Lindelöf degree `ℵ₀`. -/
theorem lindelofDegree_compact (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    lindelofDegree X = (ℵ₀ : Cardinal.{u}) :=
  lindelofDegree_eq_aleph0_iff.mpr inferInstance

/-- Every `σ`-compact space has Lindelöf degree `ℵ₀`. -/
theorem lindelofDegree_sigmaCompact (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] :
    lindelofDegree X = (ℵ₀ : Cardinal.{u}) :=
  lindelofDegree_eq_aleph0_iff.mpr inferInstance

omit [TopologicalSpace X] in
/-- Subspace monotonicity of cardinality: `card Y ≤ card X`. -/
theorem card_subtype_le (S : Set X) : card S ≤ card X :=
  max_le_max_left _ (Cardinal.mk_set_le S)

/-- Subspace monotonicity of character: `character S ≤ character X`. -/
theorem character_subtype_le (S : Set X) : character S ≤ character X := by
  rw [character_le_iff (aleph0_le_character X)]
  intro x
  obtain ⟨B, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter x.val
  refine ⟨(fun u : Set X ↦ (Subtype.val : S → X) ⁻¹' u) '' B, ?_, ?_,
    (Cardinal.mk_image_le).trans (hcard.symm ▸ localCharacter_le_character x.val)⟩
  · rintro _ ⟨u, hu, rfl⟩
    exact ⟨(hopen u hu).1.preimage continuous_subtypeVal, (hopen u hu).2⟩
  · intro U hU hxU
    rcases isOpen_induced_iff.mp hU with ⟨V, hVopen, rfl⟩
    obtain ⟨u, huB, huV⟩ := hbase V hVopen hxU
    exact ⟨Subtype.val ⁻¹' u, ⟨u, huB, rfl⟩, preimage_mono huV⟩

/-- Cellularity of a dense subspace equals the cellularity of the ambient space. -/
theorem cellularity_dense_subtype {D : Set X} (hD : Dense D) :
    cellularity D = cellularity X := by
  refine le_antisymm ?_ ?_
  · rw [cellularity_le_iff (aleph0_le_cellularity X)]
    intro U hopen hdisj
    choose V hVopen hVeq using fun u : U ↦ isOpen_induced_iff.mp (hopen u.val u.property).1
    have hVne : ∀ u : U, (V u).Nonempty := by
      intro u
      rcases (hopen u.val u.property).2 with ⟨x, hxu⟩
      have : x ∈ Subtype.val ⁻¹' V u := by rw [hVeq u]; exact hxu
      exact ⟨x.val, this⟩
    have hVdisj : ∀ u₁ u₂ : U, u₁ ≠ u₂ → Disjoint (V u₁) (V u₂) := by
      intro u₁ u₂ hne
      rw [Set.disjoint_iff_inter_eq_empty]
      by_contra hneI
      obtain ⟨z, hzV, hzD⟩ := hD.inter_open_nonempty (V u₁ ∩ V u₂)
        ((hVopen u₁).inter (hVopen u₂)) (Set.ne_empty_iff_nonempty.mp hneI)
      have h1 : (⟨z, hzD⟩ : D) ∈ u₁.val := by rw [← hVeq u₁]; exact hzV.1
      have h2 : (⟨z, hzD⟩ : D) ∈ u₂.val := by rw [← hVeq u₂]; exact hzV.2
      exact Set.disjoint_left.mp (hdisj u₁.property u₂.property (fun h ↦ hne (Subtype.ext h))) h1 h2
    have hVinj : Injective V := by
      intro u₁ u₂ h
      by_contra hne
      have hd := hVdisj u₁ u₂ hne
      rw [h] at hd
      rcases hVne u₂ with ⟨z, hz⟩
      exact Set.disjoint_left.mp hd hz hz
    have hopenR : ∀ v ∈ range V, IsOpen v ∧ v.Nonempty := by
      rintro _ ⟨u, rfl⟩; exact ⟨hVopen u, hVne u⟩
    have hdisjR : (range V).PairwiseDisjoint id := by
      rintro _ ⟨u₁, rfl⟩ _ ⟨u₂, rfl⟩ hne
      exact hVdisj u₁ u₂ (fun h ↦ hne (congrArg V h))
    calc
      #U = #(range V) := (Cardinal.mk_range_eq V hVinj).symm
      _ ≤ cellularity X := mk_le_cellularity hopenR hdisjR
  · rw [cellularity_le_iff (aleph0_le_cellularity D)]
    intro U hopen hdisj
    let φ : U → Set D := fun u ↦ (Subtype.val : D → X) ⁻¹' u.val
    have hφne : ∀ u : U, (φ u).Nonempty := by
      intro u
      obtain ⟨z, hzu, hzD⟩ :=
        hD.inter_open_nonempty u.val (hopen u.val u.property).1 (hopen u.val u.property).2
      exact ⟨⟨z, hzD⟩, hzu⟩
    have hφdisj : ∀ u₁ u₂ : U, u₁ ≠ u₂ → Disjoint (φ u₁) (φ u₂) := fun u₁ u₂ hne ↦
      (hdisj u₁.property u₂.property (fun h ↦ hne (Subtype.ext h))).preimage Subtype.val
    have hφinj : Injective φ := by
      intro u₁ u₂ h
      by_contra hne
      have hd := hφdisj u₁ u₂ hne
      rw [h] at hd
      rcases hφne u₂ with ⟨z, hz⟩
      exact Set.disjoint_left.mp hd hz hz
    have hopenR : ∀ v ∈ range φ, IsOpen v ∧ v.Nonempty := by
      rintro _ ⟨u, rfl⟩
      exact ⟨(hopen u.val u.property).1.preimage continuous_subtypeVal, hφne u⟩
    have hdisjR : (range φ).PairwiseDisjoint id := by
      rintro _ ⟨u₁, rfl⟩ _ ⟨u₂, rfl⟩ hne
      exact hφdisj u₁ u₂ (fun h ↦ hne (congrArg φ h))
    calc
      #U = #(range φ) := (Cardinal.mk_range_eq φ hφinj).symm
      _ ≤ cellularity D := mk_le_cellularity hopenR hdisjR

/-- In a regular space, the local character at any point of a dense subspace equals its local
character in the ambient space. -/
theorem localCharacter_dense_subtype [RegularSpace X] {D : Set X} (hD : Dense D) (x : D) :
    localCharacter D x = localCharacter X x.val := by
  refine le_antisymm ?_ ?_
  · obtain ⟨B, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter x.val
    rw [← hcard]
    refine (localCharacter_le_of_basis (B := (fun u : Set X ↦ (Subtype.val : D → X) ⁻¹' u) '' B)
      ?_ ?_).trans Cardinal.mk_image_le
    · rintro _ ⟨u, hu, rfl⟩
      exact ⟨(hopen u hu).1.preimage continuous_subtypeVal, (hopen u hu).2⟩
    · intro U hU hxU
      rcases isOpen_induced_iff.mp hU with ⟨V, hVopen, rfl⟩
      obtain ⟨u, huB, huV⟩ := hbase V hVopen hxU
      exact ⟨Subtype.val ⁻¹' u, ⟨u, huB, rfl⟩, preimage_mono huV⟩
  · obtain ⟨B, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter x
    choose V hVopen hVeq using fun b : B ↦ isOpen_induced_iff.mp (hopen b.val b.property).1
    let C : Set (Set X) := range fun b : B ↦ interior (closure (V b))
    have hCopen : ∀ c ∈ C, IsOpen c ∧ x.val ∈ c := by
      rintro _ ⟨b, rfl⟩
      refine ⟨isOpen_interior, ?_⟩
      have hxb : x.val ∈ V b := by
        have := (hopen b.val b.property).2
        rwa [← hVeq b] at this
      exact interior_maximal subset_closure (hVopen b) hxb
    have hCbase : ∀ U, IsOpen U → x.val ∈ U → ∃ c ∈ C, c ⊆ U := by
      intro U hU hxU
      obtain ⟨W, hWopen, hxW, hWcl⟩ :=
        isCompact_singleton.exists_isOpen_closure_subset
          (by simpa [nhdsSet_singleton] using hU.mem_nhds hxU)
      replace hxW : x.val ∈ W := hxW rfl
      obtain ⟨b, hbB, hbW⟩ := hbase (Subtype.val ⁻¹' W)
        (hWopen.preimage continuous_subtypeVal) hxW
      let b' : B := ⟨b, hbB⟩
      refine ⟨interior (closure (V b')), ⟨b', rfl⟩, ?_⟩
      have hVsub : closure (V b') ⊆ closure W := by
        rw [isClosed_closure.closure_subset_iff]
        intro z hzV
        rw [mem_closure_iff]
        intro O hO hzO
        obtain ⟨d, hdOV, hdD⟩ :=
          hD.inter_open_nonempty (O ∩ V b') (hO.inter (hVopen b')) ⟨z, hzO, hzV⟩
        have hdb : (⟨d, hdD⟩ : D) ∈ b := by
          have heq : (Subtype.val : D → X) ⁻¹' V b' = b := hVeq b'
          rw [← heq]; exact hdOV.2
        exact ⟨d, hdOV.1, hbW hdb⟩
      exact interior_subset.trans (hVsub.trans hWcl)
    calc
      localCharacter X x.val ≤ #C := localCharacter_le_of_basis hCopen hCbase
      _ ≤ #B := Cardinal.mk_range_le
      _ = localCharacter D x := hcard

/-- Continuous surjections do not increase density. -/
theorem density_le_of_continuous_surjective {f : X → Y} (hf : Continuous f) (hsurj : Surjective f) :
    density Y ≤ density X := by
  rw [density_le_iff (aleph0_le_density X)]
  obtain ⟨D, hD, hDcard⟩ := exists_dense_mk_le_density X
  exact ⟨f '' D, hsurj.denseRange.dense_image hf hD, Cardinal.mk_image_le.trans hDcard⟩

/-- Continuous surjections do not increase cellularity. -/
theorem cellularity_le_of_continuous_surjective {f : X → Y} (hf : Continuous f)
    (hsurj : Surjective f) : cellularity Y ≤ cellularity X := by
  rw [cellularity_le_iff (aleph0_le_cellularity X)]
  intro U hopen hdisj
  let φ : U → Set X := fun u ↦ f ⁻¹' u.val
  have hφne : ∀ u : U, (φ u).Nonempty := by
    intro u
    rcases (hopen u.val u.property).2 with ⟨y, hyu⟩
    obtain ⟨x, rfl⟩ := hsurj y
    exact ⟨x, hyu⟩
  have hφdisj : ∀ u₁ u₂ : U, u₁ ≠ u₂ → Disjoint (φ u₁) (φ u₂) := fun u₁ u₂ hne ↦
    (hdisj u₁.property u₂.property (fun h ↦ hne (Subtype.ext h))).preimage f
  have hφinj : Injective φ := by
    intro u₁ u₂ h
    by_contra hne
    have hd := hφdisj u₁ u₂ hne
    rw [h] at hd
    rcases hφne u₂ with ⟨x, hx⟩
    exact Set.disjoint_left.mp hd hx hx
  have hopenR : ∀ v ∈ range φ, IsOpen v ∧ v.Nonempty := by
    rintro _ ⟨u, rfl⟩; exact ⟨(hopen u.val u.property).1.preimage hf, hφne u⟩
  have hdisjR : (range φ).PairwiseDisjoint id := by
    rintro _ ⟨u₁, rfl⟩ _ ⟨u₂, rfl⟩ hne
    exact hφdisj u₁ u₂ (fun h ↦ hne (congrArg φ h))
  calc
    #U = #(range φ) := (Cardinal.mk_range_eq φ hφinj).symm
    _ ≤ cellularity X := mk_le_cellularity hopenR hdisjR

/-- Continuous surjections do not increase Lindelöf degree. -/
theorem lindelofDegree_le_of_continuous_surjective {f : X → Y} (hf : Continuous f)
    (hsurj : Surjective f) : lindelofDegree Y ≤ lindelofDegree X := by
  rw [lindelofDegree_le_iff (aleph0_le_lindelofDegree X)]
  intro U hopen hcov
  let 𝒲 : Set (Set X) := (fun u ↦ f ⁻¹' u) '' U
  have h𝒲open : ∀ w ∈ 𝒲, IsOpen w := by
    rintro _ ⟨u, hu, rfl⟩; exact (hopen u hu).preimage hf
  have h𝒲cov : ⋃₀ 𝒲 = Set.univ := by
    ext x
    simp only [mem_sUnion, mem_univ, iff_true]
    have hx : f x ∈ ⋃₀ U := by rw [hcov]; trivial
    rcases mem_sUnion.mp hx with ⟨u, hu, hxu⟩
    exact ⟨f ⁻¹' u, ⟨u, hu, rfl⟩, hxu⟩
  obtain ⟨V, hVsub, hVcard, hVcov⟩ := exists_subcover_mk_le_lindelofDegree h𝒲open h𝒲cov
  choose g hgU hgeq using fun v : V ↦ hVsub v.property
  refine ⟨range g, by rintro _ ⟨v, rfl⟩; exact hgU v, Cardinal.mk_range_le.trans hVcard, ?_⟩
  ext y
  simp only [mem_sUnion, mem_univ, iff_true]
  obtain ⟨x, rfl⟩ := hsurj y
  have hx : x ∈ ⋃₀ V := by rw [hVcov]; trivial
  rcases mem_sUnion.mp hx with ⟨v, hvV, hxv⟩
  refine ⟨g ⟨v, hvV⟩, ⟨⟨v, hvV⟩, rfl⟩, ?_⟩
  have heq : f ⁻¹' g ⟨v, hvV⟩ = v := hgeq ⟨v, hvV⟩
  have hx' : x ∈ f ⁻¹' g ⟨v, hvV⟩ := heq.symm ▸ hxv
  exact hx'

/-! ### Products -/

/-- For nonempty spaces, `card (X × Y) = max (card X) (card Y)`. -/
theorem card_prod (X Y : Type u) [Nonempty X] [Nonempty Y] :
    card (X × Y) = max (card X) (card Y) := by
  refine le_antisymm ?_ (max_le ?_ ?_)
  · rw [card_le_iff ((aleph0_le_card X).trans (le_max_left _ _)), Cardinal.mk_prod,
      Cardinal.lift_id, Cardinal.lift_id]
    calc
      #X * #Y ≤ card X * card Y := mul_le_mul' (mk_le_card X) (mk_le_card Y)
      _ = max (card X) (card Y) := Cardinal.mul_eq_max (aleph0_le_card X) (aleph0_le_card Y)
  · obtain ⟨y₀⟩ := ‹Nonempty Y›
    exact max_le_max_left _ (Cardinal.mk_le_of_injective (f := fun x ↦ (x, y₀))
      fun _ _ h ↦ congrArg Prod.fst h)
  · obtain ⟨x₀⟩ := ‹Nonempty X›
    exact max_le_max_left _ (Cardinal.mk_le_of_injective (f := fun y ↦ (x₀, y))
      fun _ _ h ↦ congrArg Prod.snd h)

/-- For nonempty spaces, `weight (X × Y) = max (weight X) (weight Y)`. -/
theorem weight_prod (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    [Nonempty X] [Nonempty Y] :
    weight (X × Y) = max (weight X) (weight Y) := by
  refine le_antisymm ?_ (max_le ?_ ?_)
  · rw [weight_le_iff ((aleph0_le_weight X).trans (le_max_left _ _))]
    obtain ⟨BX, hBX, hBXcard⟩ := exists_basis_mk_le_weight X
    obtain ⟨BY, hBY, hBYcard⟩ := exists_basis_mk_le_weight Y
    let B : Set (Set (X × Y)) := range fun p : BX × BY ↦ p.1.val ×ˢ p.2.val
    refine ⟨B, ?_, ?_⟩
    · have hprod := hBX.prod hBY
      have hBeq : B = image2 (· ×ˢ ·) BX BY := by
        ext W
        simp only [B, mem_range, mem_image2, Prod.exists, Subtype.exists]
        constructor
        · rintro ⟨a, ha, b, hb, rfl⟩; exact ⟨a, ha, b, hb, rfl⟩
        · rintro ⟨a, ha, b, hb, rfl⟩; exact ⟨a, ha, b, hb, rfl⟩
      rw [hBeq]
      exact hprod
    · calc
        #B ≤ #(BX × BY) := Cardinal.mk_range_le
        _ = #BX * #BY := by rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
        _ ≤ weight X * weight Y := mul_le_mul' hBXcard hBYcard
        _ = max (weight X) (weight Y) :=
          Cardinal.mul_eq_max (aleph0_le_weight X) (aleph0_le_weight Y)
  · obtain ⟨y₀⟩ := ‹Nonempty Y›
    rw [weight_le_iff (aleph0_le_weight (X × Y))]
    obtain ⟨B, hB, hBcard⟩ := exists_basis_mk_le_weight (X × Y)
    refine ⟨(fun U ↦ (fun x : X ↦ (x, y₀)) ⁻¹' U) '' B, ?_, Cardinal.mk_image_le.trans hBcard⟩
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨U, hU, rfl⟩
      exact (hB.isOpen hU).preimage (continuous_id.prodMk continuous_const)
    · intro x U hxU hU
      obtain ⟨W, hWB, hxyW, hWU⟩ := hB.exists_subset_of_mem_open
        (show (x, y₀) ∈ U ×ˢ Set.univ from ⟨hxU, trivial⟩) (hU.prod isOpen_univ)
      exact ⟨(fun a : X ↦ (a, y₀)) ⁻¹' W, ⟨W, hWB, rfl⟩, hxyW, fun a ha ↦ (hWU ha).1⟩
  · obtain ⟨x₀⟩ := ‹Nonempty X›
    rw [weight_le_iff (aleph0_le_weight (X × Y))]
    obtain ⟨B, hB, hBcard⟩ := exists_basis_mk_le_weight (X × Y)
    refine ⟨(fun U ↦ (fun y : Y ↦ (x₀, y)) ⁻¹' U) '' B, ?_, Cardinal.mk_image_le.trans hBcard⟩
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨U, hU, rfl⟩
      exact (hB.isOpen hU).preimage (continuous_const.prodMk continuous_id)
    · intro y V hyV hV
      obtain ⟨W, hWB, hxyW, hWV⟩ := hB.exists_subset_of_mem_open
        (show (x₀, y) ∈ Set.univ ×ˢ V from ⟨trivial, hyV⟩) (isOpen_univ.prod hV)
      exact ⟨(fun b : Y ↦ (x₀, b)) ⁻¹' W, ⟨W, hWB, rfl⟩, hxyW, fun b hb ↦ (hWV hb).2⟩

/-- For nonempty spaces, `character (X × Y) = max (character X) (character Y)`. -/
theorem character_prod (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    [Nonempty X] [Nonempty Y] :
    character (X × Y) = max (character X) (character Y) := by
  refine le_antisymm ?_ (max_le ?_ ?_)
  · rw [character_le_iff ((aleph0_le_character X).trans (le_max_left _ _))]
    rintro ⟨x, y⟩
    obtain ⟨BX, hBXopen, hBXbase, hBXcard⟩ := exists_nhds_basis_mk_eq_localCharacter x
    obtain ⟨BY, hBYopen, hBYbase, hBYcard⟩ := exists_nhds_basis_mk_eq_localCharacter y
    let B : Set (Set (X × Y)) := range fun p : BX × BY ↦ p.1.val ×ˢ p.2.val
    refine ⟨B, ?_, ?_, ?_⟩
    · rintro _ ⟨⟨u, v⟩, rfl⟩
      exact ⟨(hBXopen u.val u.property).1.prod (hBYopen v.val v.property).1,
        ⟨(hBXopen u.val u.property).2, (hBYopen v.val v.property).2⟩⟩
    · intro W hW hxyW
      rcases isOpen_prod_iff.mp hW x y hxyW with ⟨U, V, hU, hV, hxU, hyV, hUVsub⟩
      obtain ⟨u, huB, huU⟩ := hBXbase U hU hxU
      obtain ⟨v, hvB, hvV⟩ := hBYbase V hV hyV
      exact ⟨u ×ˢ v, ⟨⟨⟨u, huB⟩, ⟨v, hvB⟩⟩, rfl⟩, (prod_mono huU hvV).trans hUVsub⟩
    · calc
        #B ≤ #(BX × BY) := Cardinal.mk_range_le
        _ = #BX * #BY := by rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
        _ ≤ character X * character Y :=
          mul_le_mul' (hBXcard.symm ▸ localCharacter_le_character x)
            (hBYcard.symm ▸ localCharacter_le_character y)
        _ = max (character X) (character Y) :=
          Cardinal.mul_eq_max (aleph0_le_character X) (aleph0_le_character Y)
  · obtain ⟨y₀⟩ := ‹Nonempty Y›
    rw [character_le_iff (aleph0_le_character (X × Y))]
    intro x
    obtain ⟨B, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter (x, y₀)
    refine ⟨(fun U ↦ (fun a : X ↦ (a, y₀)) ⁻¹' U) '' B, ?_, ?_,
      Cardinal.mk_image_le.trans (hcard.symm ▸ localCharacter_le_character (x, y₀))⟩
    · rintro _ ⟨U, hU, rfl⟩
      exact ⟨(hopen U hU).1.preimage (continuous_id.prodMk continuous_const), (hopen U hU).2⟩
    · intro U hU hxU
      obtain ⟨W, hWB, hWsub⟩ := hbase (U ×ˢ Set.univ) (hU.prod isOpen_univ) ⟨hxU, trivial⟩
      refine ⟨(fun a : X ↦ (a, y₀)) ⁻¹' W, ⟨W, hWB, rfl⟩, fun a ha ↦ (hWsub ha).1⟩
  · obtain ⟨x₀⟩ := ‹Nonempty X›
    rw [character_le_iff (aleph0_le_character (X × Y))]
    intro y
    obtain ⟨B, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter (x₀, y)
    refine ⟨(fun U ↦ (fun b : Y ↦ (x₀, b)) ⁻¹' U) '' B, ?_, ?_,
      Cardinal.mk_image_le.trans (hcard.symm ▸ localCharacter_le_character (x₀, y))⟩
    · rintro _ ⟨U, hU, rfl⟩
      exact ⟨(hopen U hU).1.preimage (continuous_const.prodMk continuous_id), (hopen U hU).2⟩
    · intro V hV hyV
      obtain ⟨W, hWB, hWsub⟩ := hbase (Set.univ ×ˢ V) (isOpen_univ.prod hV) ⟨trivial, hyV⟩
      refine ⟨(fun b : Y ↦ (x₀, b)) ⁻¹' W, ⟨W, hWB, rfl⟩, fun b hb ↦ (hWsub hb).2⟩

/-- `density (X × Y) ≤ max (density X) (density Y)`. -/
theorem density_prod_le (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    density (X × Y) ≤ max (density X) (density Y) := by
  rw [density_le_iff ((aleph0_le_density X).trans (le_max_left _ _))]
  obtain ⟨DX, hDX, hDXcard⟩ := exists_dense_mk_le_density X
  obtain ⟨DY, hDY, hDYcard⟩ := exists_dense_mk_le_density Y
  refine ⟨DX ×ˢ DY, hDX.prod hDY, ?_⟩
  calc
    #(DX ×ˢ DY : Set (X × Y)) = #(DX × DY) := Cardinal.mk_congr (Equiv.Set.prod DX DY)
    _ = #DX * #DY := by rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
    _ ≤ density X * density Y := mul_le_mul' hDXcard hDYcard
    _ = max (density X) (density Y) :=
      Cardinal.mul_eq_max (aleph0_le_density X) (aleph0_le_density Y)

/-- Tube lemma for Lindelöf degree: `L(X × K) = L(X)` whenever `K` is compact and nonempty. -/
theorem lindelofDegree_prod_compact_right (X K : Type u) [TopologicalSpace X] [TopologicalSpace K]
    [CompactSpace K] [Nonempty K] :
    lindelofDegree (X × K) = lindelofDegree X := by
  refine le_antisymm ?_ ?_
  · rw [lindelofDegree_le_iff (aleph0_le_lindelofDegree X)]
    intro U hopen hcov
    -- For each `x : X`, `{x} × K` is compact, so finitely many sets in `U` cover it;
    -- by the tube lemma there is an open `W x ∋ x` with `W x ×ˢ univ` covered by those finitely
    -- many sets of `U`.
    have htube : ∀ x : X, ∃ (W : Set X) (F : Finset U),
        IsOpen W ∧ x ∈ W ∧ W ×ˢ (Set.univ : Set K) ⊆ ⋃ u ∈ F, u.val := by
      intro x
      have hKcov : ({x} ×ˢ (Set.univ : Set K)) ⊆ ⋃ u : U, u.val := by
        rintro ⟨x', y⟩ _
        have h : (x', y) ∈ ⋃₀ U := by rw [hcov]; trivial
        rcases mem_sUnion.mp h with ⟨u, huU, hmem⟩
        exact mem_iUnion.mpr ⟨⟨u, huU⟩, hmem⟩
      obtain ⟨F, hFcov⟩ := (isCompact_singleton.prod isCompact_univ).elim_finite_subcover
        (fun u : U ↦ u.val) (fun u ↦ hopen u.val u.property) hKcov
      have hopenF : IsOpen (⋃ u ∈ F, u.val) :=
        isOpen_biUnion fun u _ ↦ hopen u.val u.property
      obtain ⟨W, V, hWopen, _, hxW, hVuniv, hWV⟩ :=
        generalized_tube_lemma isCompact_singleton isCompact_univ hopenF hFcov
      refine ⟨W, F, hWopen, hxW rfl, ?_⟩
      exact (prod_mono Subset.rfl hVuniv).trans hWV
    choose W F hWopen hxW hWcov using htube
    let 𝒲 : Set (Set X) := range W
    have h𝒲open : ∀ w ∈ 𝒲, IsOpen w := by rintro _ ⟨x, rfl⟩; exact hWopen x
    have h𝒲cov : ⋃₀ 𝒲 = Set.univ := by
      ext x; exact ⟨fun _ ↦ trivial, fun _ ↦ ⟨W x, ⟨x, rfl⟩, hxW x⟩⟩
    obtain ⟨S, hSsub, hScard, hScov⟩ := exists_subcover_mk_le_lindelofDegree h𝒲open h𝒲cov
    choose g hg using fun s : S ↦ hSsub s.property
    let V : Set (Set (X × K)) := ⋃ s : S, (fun u : U ↦ u.val) '' (F (g s) : Set U)
    refine ⟨V, ?_, ?_, ?_⟩
    · intro v hv
      rcases mem_iUnion.mp hv with ⟨s, u, -, rfl⟩
      exact u.property
    · have hfin : ∀ s : S, #((fun u : U ↦ u.val) '' (F (g s) : Set U)) ≤ (ℵ₀ : Cardinal.{u}) :=
        fun s ↦ Cardinal.mk_image_le.trans (Cardinal.lt_aleph0_of_finite _).le
      calc
        #V ≤ #S * (ℵ₀ : Cardinal.{u}) := mk_iUnion_le_mul' _ hfin
        _ ≤ lindelofDegree X * (ℵ₀ : Cardinal.{u}) := mul_le_mul' hScard le_rfl
        _ = lindelofDegree X :=
          (Cardinal.mul_eq_max (aleph0_le_lindelofDegree X) le_rfl).trans
            (max_eq_left (aleph0_le_lindelofDegree X))
    · ext ⟨x, y⟩
      simp only [mem_sUnion, mem_univ, iff_true]
      have hx : x ∈ ⋃₀ S := by rw [hScov]; trivial
      rcases mem_sUnion.mp hx with ⟨s, hsS, hxs⟩
      have hxW : x ∈ W (g ⟨s, hsS⟩) := (hg ⟨s, hsS⟩).symm ▸ hxs
      have hxy := hWcov (g ⟨s, hsS⟩) (show (x, y) ∈ W (g ⟨s, hsS⟩) ×ˢ (Set.univ : Set K) from
        ⟨hxW, trivial⟩)
      rcases mem_iUnion₂.mp hxy with ⟨u, huF, hxyu⟩
      exact ⟨u.val, mem_iUnion.mpr ⟨⟨s, hsS⟩, ⟨u, huF, rfl⟩⟩, hxyu⟩
  · exact lindelofDegree_le_of_continuous_surjective continuous_fst Prod.fst_surjective

/-! ### Products with a discrete factor -/

/-- Cellularity of `D × Y` for nonempty discrete `D` and nonempty `Y` equals
`max (card D) (cellularity Y)`. -/
theorem cellularity_prod_discrete_left (D Y : Type u) [TopologicalSpace D] [DiscreteTopology D]
    [TopologicalSpace Y] [Nonempty D] [Nonempty Y] :
    cellularity (D × Y) = max (card D) (cellularity Y) := by
  refine le_antisymm ?_ (max_le ?_ ?_)
  · rw [cellularity_le_iff ((aleph0_le_card D).trans (le_max_left _ _))]
    intro U hopen hdisj
    let slice : D → Set (Set (D × Y)) := fun d ↦ {u ∈ U | ∃ y : Y, (d, y) ∈ u}
    have hUsub : U ⊆ ⋃ d : D, slice d := by
      intro u hu
      rcases (hopen u hu).2 with ⟨⟨d, y⟩, hdy⟩
      exact mem_iUnion.mpr ⟨d, hu, y, hdy⟩
    have hslice : ∀ d : D, #(slice d) ≤ cellularity Y := by
      intro d
      let φ : slice d → Set Y := fun u ↦ (fun y : Y ↦ (d, y)) ⁻¹' u.val
      have hφne : ∀ u : slice d, (φ u).Nonempty := fun u ↦ u.property.2
      have hφdisj : ∀ u₁ u₂ : slice d, u₁ ≠ u₂ → Disjoint (φ u₁) (φ u₂) := fun u₁ u₂ hne ↦
        (hdisj u₁.property.1 u₂.property.1 (fun h ↦ hne (Subtype.ext h))).preimage _
      have hφinj : Injective φ := by
        intro u₁ u₂ h
        by_contra hne
        have hd := hφdisj u₁ u₂ hne
        rw [h] at hd
        rcases hφne u₂ with ⟨y, hy⟩
        exact Set.disjoint_left.mp hd hy hy
      have hopenR : ∀ v ∈ range φ, IsOpen v ∧ v.Nonempty := by
        rintro _ ⟨u, rfl⟩
        exact ⟨(hopen u.val u.property.1).1.preimage (continuous_const.prodMk continuous_id),
          hφne u⟩
      have hdisjR : (range φ).PairwiseDisjoint id := by
        rintro _ ⟨u₁, rfl⟩ _ ⟨u₂, rfl⟩ hne
        exact hφdisj u₁ u₂ (fun h ↦ hne (congrArg φ h))
      calc
        #(slice d) = #(range φ) := (Cardinal.mk_range_eq φ hφinj).symm
        _ ≤ cellularity Y := mk_le_cellularity hopenR hdisjR
    calc
      #U ≤ #(⋃ d : D, slice d) := Cardinal.mk_le_mk_of_subset hUsub
      _ ≤ #D * cellularity Y := mk_iUnion_le_mul' slice hslice
      _ ≤ card D * cellularity Y := mul_le_mul' (mk_le_card D) le_rfl
      _ = max (card D) (cellularity Y) :=
        Cardinal.mul_eq_max (aleph0_le_card D) (aleph0_le_cellularity Y)
  · rw [card_le_iff (aleph0_le_cellularity (D × Y))]
    obtain ⟨y₀⟩ := ‹Nonempty Y›
    let φ : D → Set (D × Y) := fun d ↦ ({d} : Set D) ×ˢ Set.univ
    have hφinj : Injective φ := fun d₁ d₂ h ↦ by
      have : (d₁, y₀) ∈ φ d₂ := h ▸ ⟨rfl, trivial⟩
      exact this.1
    have hopenR : ∀ v ∈ range φ, IsOpen v ∧ v.Nonempty := by
      rintro _ ⟨d, rfl⟩
      exact ⟨(isOpen_discrete {d}).prod isOpen_univ, ⟨(d, y₀), rfl, trivial⟩⟩
    have hdisjR : (range φ).PairwiseDisjoint id := by
      rintro _ ⟨d₁, rfl⟩ _ ⟨d₂, rfl⟩ hne
      change Disjoint (φ d₁) (φ d₂)
      rw [Set.disjoint_left]
      rintro ⟨d, y⟩ ⟨h1, -⟩ ⟨h2, -⟩
      exact hne (congrArg φ (h1.symm.trans h2))
    calc
      #D = #(range φ) := (Cardinal.mk_range_eq φ hφinj).symm
      _ ≤ cellularity (D × Y) := mk_le_cellularity hopenR hdisjR
  · exact cellularity_le_of_continuous_surjective continuous_snd Prod.snd_surjective

/-- Density of `D × Y` for nonempty discrete `D` and nonempty `Y` equals
`max (card D) (density Y)`. -/
theorem density_prod_discrete_left (D Y : Type u) [TopologicalSpace D] [DiscreteTopology D]
    [TopologicalSpace Y] [Nonempty D] [Nonempty Y] :
    density (D × Y) = max (card D) (density Y) := by
  refine le_antisymm ?_ (max_le ?_ ?_)
  · exact (density_prod_le D Y).trans (max_le_max_right _ (density_le_card D))
  · exact (le_max_left (card D) (cellularity Y)).trans
      ((cellularity_prod_discrete_left D Y).symm ▸ cellularity_le_density (D × Y))
  · exact density_le_of_continuous_surjective continuous_snd Prod.snd_surjective

/-- Lindelöf degree of `D × Y` for nonempty discrete `D` and nonempty `Y` equals
`max (card D) (lindelofDegree Y)`. -/
theorem lindelofDegree_prod_discrete_left (D Y : Type u) [TopologicalSpace D] [DiscreteTopology D]
    [TopologicalSpace Y] [Nonempty D] [Nonempty Y] :
    lindelofDegree (D × Y) = max (card D) (lindelofDegree Y) := by
  refine le_antisymm ?_ (max_le ?_ ?_)
  · rw [lindelofDegree_le_iff ((aleph0_le_card D).trans (le_max_left _ _))]
    intro U hopen hcov
    have hslice : ∀ d : D, ∃ V ⊆ U, #V ≤ lindelofDegree Y ∧
        ({d} : Set D) ×ˢ (Set.univ : Set Y) ⊆ ⋃₀ V := by
      intro d
      let 𝒲 : Set (Set Y) := (fun u ↦ (fun y : Y ↦ (d, y)) ⁻¹' u) '' U
      have h𝒲open : ∀ w ∈ 𝒲, IsOpen w := by
        rintro _ ⟨u, hu, rfl⟩
        exact (hopen u hu).preimage (continuous_const.prodMk continuous_id)
      have h𝒲cov : ⋃₀ 𝒲 = Set.univ := by
        ext y
        simp only [mem_sUnion, mem_univ, iff_true]
        have h : (d, y) ∈ ⋃₀ U := by rw [hcov]; trivial
        rcases mem_sUnion.mp h with ⟨u, hu, hdy⟩
        exact ⟨(fun y' : Y ↦ (d, y')) ⁻¹' u, ⟨u, hu, rfl⟩, hdy⟩
      obtain ⟨S, hSsub, hScard, hScov⟩ := exists_subcover_mk_le_lindelofDegree h𝒲open h𝒲cov
      choose g hgU hgeq using fun s : S ↦ hSsub s.property
      refine ⟨range g, by rintro _ ⟨s, rfl⟩; exact hgU s, Cardinal.mk_range_le.trans hScard, ?_⟩
      rintro ⟨d', y⟩ ⟨hd', -⟩
      subst hd'
      have hy : y ∈ ⋃₀ S := by rw [hScov]; trivial
      rcases mem_sUnion.mp hy with ⟨s, hsS, hys⟩
      refine mem_sUnion.mpr ⟨g ⟨s, hsS⟩, ⟨⟨s, hsS⟩, rfl⟩, ?_⟩
      have heq : (fun y' : Y ↦ (d', y')) ⁻¹' g ⟨s, hsS⟩ = s := hgeq ⟨s, hsS⟩
      have hy' : y ∈ (fun y' : Y ↦ (d', y')) ⁻¹' g ⟨s, hsS⟩ := heq.symm ▸ hys
      exact hy'
    choose V hVsub hVcard hVcov using hslice
    refine ⟨⋃ d : D, V d, iUnion_subset hVsub, ?_, ?_⟩
    · calc
        #(⋃ d : D, V d) ≤ #D * lindelofDegree Y := mk_iUnion_le_mul' V hVcard
        _ ≤ card D * lindelofDegree Y := mul_le_mul' (mk_le_card D) le_rfl
        _ = max (card D) (lindelofDegree Y) :=
          Cardinal.mul_eq_max (aleph0_le_card D) (aleph0_le_lindelofDegree Y)
    · ext ⟨d, y⟩
      simp only [mem_sUnion, mem_univ, iff_true]
      obtain ⟨u, huV, hdy⟩ := mem_sUnion.mp (hVcov d
        (show (d, y) ∈ ({d} : Set D) ×ˢ (Set.univ : Set Y) from ⟨rfl, trivial⟩))
      exact ⟨u, mem_iUnion.mpr ⟨d, huV⟩, hdy⟩
  · obtain ⟨y₀⟩ := ‹Nonempty Y›
    rw [card_le_iff (aleph0_le_lindelofDegree (D × Y))]
    let 𝒰 : Set (Set (D × Y)) := range fun d : D ↦ ({d} : Set D) ×ˢ Set.univ
    have hopen : ∀ u ∈ 𝒰, IsOpen u := by
      rintro _ ⟨d, rfl⟩; exact (isOpen_discrete {d}).prod isOpen_univ
    have hcov : ⋃₀ 𝒰 = Set.univ := by
      ext ⟨d, y⟩
      exact ⟨fun _ ↦ trivial, fun _ ↦ ⟨({d} : Set D) ×ˢ Set.univ, ⟨d, rfl⟩, rfl, trivial⟩⟩
    obtain ⟨V, hVsub, hVcard, hVcov⟩ := exists_subcover_mk_le_lindelofDegree hopen hcov
    have hmem : ∀ d : D, (({d} : Set D) ×ˢ (Set.univ : Set Y)) ∈ V := by
      intro d
      have hd : (d, y₀) ∈ ⋃₀ V := by rw [hVcov]; trivial
      rcases mem_sUnion.mp hd with ⟨v, hvV, hdv⟩
      rcases hVsub hvV with ⟨d', rfl⟩
      have heq : d = d' := hdv.1
      rwa [heq]
    have hinj : Injective (fun d : D ↦ (⟨({d} : Set D) ×ˢ Set.univ, hmem d⟩ : V)) := by
      intro d₁ d₂ h
      have heq : (({d₁} : Set D) ×ˢ (Set.univ : Set Y)) = ({d₂} : Set D) ×ˢ Set.univ :=
        congrArg Subtype.val h
      have hsub : (d₁, y₀) ∈ ({d₂} : Set D) ×ˢ (Set.univ : Set Y) := heq ▸ ⟨rfl, trivial⟩
      exact hsub.1
    exact (Cardinal.mk_le_of_injective hinj).trans hVcard
  · exact lindelofDegree_le_of_continuous_surjective continuous_snd Prod.snd_surjective

end TopologyByExample.Cardinals
