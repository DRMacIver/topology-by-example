/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Collectionwise

/-!
# Collectionwise normality of disjoint sums

A disjoint sum of two collectionwise normal spaces is collectionwise normal, and a disjoint sum of
two hereditarily collectionwise normal spaces is hereditarily collectionwise normal: a subspace of
`X ⊕ Y` is homeomorphic to the sum of its traces on the two summands. A summand of a hereditarily
collectionwise normal sum is hereditarily collectionwise normal, being a subspace.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.SatX2

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A disjoint sum of collectionwise normal spaces is collectionwise normal. -/
theorem collectionwiseNormal_sum [CollectionwiseNormalSpace X] [CollectionwiseNormalSpace Y] :
    CollectionwiseNormalSpace (X ⊕ Y) := by
  constructor
  intro S hSc hS
  -- the traces of the members on the two summands are discrete families of closed sets
  have hX : IsDiscreteFamily (fun s : S ↦ (Sum.inl ⁻¹' s.val : Set X)) := by
    intro x
    obtain ⟨U, hU, hxU, hUi⟩ := hS (Sum.inl x)
    refine ⟨Sum.inl ⁻¹' U, hU.preimage continuous_inl, hxU,
      fun i j ⟨a, ha, hai⟩ ⟨b, hb, hbj⟩ ↦
      hUi i j ⟨Sum.inl a, ha, hai⟩ ⟨Sum.inl b, hb, hbj⟩⟩
  have hY : IsDiscreteFamily (fun s : S ↦ (Sum.inr ⁻¹' s.val : Set Y)) := by
    intro x
    obtain ⟨U, hU, hxU, hUi⟩ := hS (Sum.inr x)
    refine ⟨Sum.inr ⁻¹' U, hU.preimage continuous_inr, hxU,
      fun i j ⟨a, ha, hai⟩ ⟨b, hb, hbj⟩ ↦
      hUi i j ⟨Sum.inr a, ha, hai⟩ ⟨Sum.inr b, hb, hbj⟩⟩
  obtain ⟨UX, hUXo, hUXs, hUXd⟩ := CollectionwiseNormalSpace.disjoint_open_expansion
    (fun s : S ↦ (Sum.inl ⁻¹' s.val : Set X))
    (fun s ↦ (hSc s.val s.property).preimage continuous_inl) hX
  obtain ⟨UY, hUYo, hUYs, hUYd⟩ := CollectionwiseNormalSpace.disjoint_open_expansion
    (fun s : S ↦ (Sum.inr ⁻¹' s.val : Set Y))
    (fun s ↦ (hSc s.val s.property).preimage continuous_inr) hY
  refine ⟨fun s ↦ Sum.inl '' UX s ∪ Sum.inr '' UY s, fun s ↦ ?_, fun s z hz ↦ ?_,
    fun s t hst ↦ ?_⟩
  · exact (IsOpenEmbedding.inl.isOpenMap _ (hUXo s)).union
      (IsOpenEmbedding.inr.isOpenMap _ (hUYo s))
  · rcases z with a | b
    · exact Or.inl ⟨a, hUXs s hz, rfl⟩
    · exact Or.inr ⟨b, hUYs s hz, rfl⟩
  · refine Set.disjoint_left.mpr ?_
    rintro z (⟨a, ha, rfl⟩ | ⟨b, hb, rfl⟩) (⟨a', ha', h⟩ | ⟨b', hb', h⟩)
    · have := Sum.inl_injective h
      subst this
      exact (Set.disjoint_left.mp (hUXd hst) ha) ha'
    · exact absurd h Sum.inr_ne_inl
    · exact absurd h Sum.inl_ne_inr
    · have := Sum.inr_injective h
      subst this
      exact (Set.disjoint_left.mp (hUYd hst) hb) hb'

/-- A subspace of a disjoint sum is the sum of its traces on the two summands. -/
noncomputable def subtypeSumHomeomorph (D : Set (X ⊕ Y)) :
    D ≃ₜ (Sum.inl ⁻¹' D : Set X) ⊕ (Sum.inr ⁻¹' D : Set Y) := by
  let ψ : ((Sum.inl ⁻¹' D : Set X) ⊕ (Sum.inr ⁻¹' D : Set Y)) → D :=
    Sum.elim (fun a ↦ ⟨Sum.inl a.val, a.property⟩) (fun b ↦ ⟨Sum.inr b.val, b.property⟩)
  have hψc : Continuous ψ :=
    Continuous.sumElim (continuous_inl.comp continuous_subtypeVal |>.subtype_mk _)
      (continuous_inr.comp continuous_subtypeVal |>.subtype_mk _)
  have hcomp : (Subtype.val : D → X ⊕ Y) ∘ ψ =
      Sum.elim (Sum.inl ∘ (Subtype.val : (Sum.inl ⁻¹' D : Set X) → X))
        (Sum.inr ∘ (Subtype.val : (Sum.inr ⁻¹' D : Set Y) → Y)) := by
    funext z
    rcases z with a | b <;> rfl
  have hemb : IsEmbedding ψ := by
    have h1 : IsEmbedding ((Subtype.val : D → X ⊕ Y) ∘ ψ) := by
      rw [hcomp]
      refine IsEmbedding.sumElim_of_separatedNhds
        (IsEmbedding.inl.comp IsEmbedding.subtypeVal) (IsEmbedding.inr.comp IsEmbedding.subtypeVal)
        ⟨range Sum.inl, range Sum.inr, isOpen_range_inl, isOpen_range_inr, ?_, ?_,
          isCompl_range_inl_range_inr.disjoint⟩
      · rintro _ ⟨a, rfl⟩; exact ⟨a.val, rfl⟩
      · rintro _ ⟨b, rfl⟩; exact ⟨b.val, rfl⟩
    exact IsEmbedding.of_comp hψc continuous_subtypeVal h1
  have hsurj : Function.Surjective ψ := by
    rintro ⟨z | z, hz⟩
    · exact ⟨Sum.inl ⟨z, hz⟩, rfl⟩
    · exact ⟨Sum.inr ⟨z, hz⟩, rfl⟩
  exact (hemb.toHomeomorphOfSurjective hsurj).symm

/-- A disjoint sum of two hereditarily collectionwise normal spaces is hereditarily collectionwise
normal. -/
theorem hereditarilyCollectionwiseNormal_sum [HereditarilyCollectionwiseNormalSpace X]
    [HereditarilyCollectionwiseNormalSpace Y] :
    HereditarilyCollectionwiseNormalSpace (X ⊕ Y) := by
  refine ⟨fun D ↦ ?_⟩
  have := HereditarilyCollectionwiseNormalSpace.subspace (X := X) (Sum.inl ⁻¹' D)
  have := HereditarilyCollectionwiseNormalSpace.subspace (X := Y) (Sum.inr ⁻¹' D)
  have : CollectionwiseNormalSpace ((Sum.inl ⁻¹' D : Set X) ⊕ (Sum.inr ⁻¹' D : Set Y)) :=
    collectionwiseNormal_sum
  exact (Homeomorph.collectionwiseNormal_iff (subtypeSumHomeomorph D)).mpr this

/-- A summand of a hereditarily collectionwise normal sum is hereditarily collectionwise normal. -/
theorem hereditarilyCollectionwiseNormal_left_of_sum
    [HereditarilyCollectionwiseNormalSpace (X ⊕ Y)] :
    HereditarilyCollectionwiseNormalSpace X :=
  hereditaryCollectionwise_of_embedding (IsEmbedding.inl (X := X) (Y := Y))

/-- A summand of a hereditarily collectionwise normal sum is hereditarily collectionwise normal. -/
theorem hereditarilyCollectionwiseNormal_right_of_sum
    [HereditarilyCollectionwiseNormalSpace (X ⊕ Y)] :
    HereditarilyCollectionwiseNormalSpace Y :=
  hereditaryCollectionwise_of_embedding (IsEmbedding.inr (X := X) (Y := Y))

/-- A disjoint sum is hereditarily collectionwise normal iff both summands are. -/
theorem hereditarilyCollectionwiseNormal_sum_iff :
    HereditarilyCollectionwiseNormalSpace (X ⊕ Y) ↔
      HereditarilyCollectionwiseNormalSpace X ∧ HereditarilyCollectionwiseNormalSpace Y :=
  ⟨fun _ ↦ ⟨hereditarilyCollectionwiseNormal_left_of_sum (X := X) (Y := Y),
      hereditarilyCollectionwiseNormal_right_of_sum (X := X) (Y := Y)⟩,
    fun ⟨_, _⟩ ↦ hereditarilyCollectionwiseNormal_sum⟩

end TopologyByExample.SatX2
