/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.SigmaBasisProduct
public import Mathlib.Topology.Constructions.SumProd

/-!
# Remaining transfer theorems for disjoint sums

Proves that disjoint sums preserve and reflect full `T₄` normality and having a
sigma-locally finite base.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CoreSumTransfers

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Disjoint sums of fully `T₄` spaces are fully `T₄`. -/
theorem fullyT4Space_sum [FullyT4Space X] [FullyT4Space Y] : FullyT4Space (X ⊕ Y) := by
  classical
  refine ⟨fun U hUo hU ↦ ?_⟩
  obtain ⟨VX, hVXo, hVX, hVXstar⟩ := FullyT4Space.pointStar_refinement (X := X)
    ((fun u ↦ Sum.inl ⁻¹' u) '' U)
    (by rintro _ ⟨u, hu, rfl⟩; exact (hUo u hu).preimage continuous_inl)
    (eq_univ_of_forall fun x ↦ by
      obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 (hU ▸ mem_univ (Sum.inl x))
      exact mem_sUnion.2 ⟨Sum.inl ⁻¹' u, mem_image_of_mem _ hu, hxu⟩)
  obtain ⟨VY, hVYo, hVY, hVYstar⟩ := FullyT4Space.pointStar_refinement (X := Y)
    ((fun u ↦ Sum.inr ⁻¹' u) '' U)
    (by rintro _ ⟨u, hu, rfl⟩; exact (hUo u hu).preimage continuous_inr)
    (eq_univ_of_forall fun y ↦ by
      obtain ⟨u, hu, hyu⟩ := mem_sUnion.1 (hU ▸ mem_univ (Sum.inr y))
      exact mem_sUnion.2 ⟨Sum.inr ⁻¹' u, mem_image_of_mem _ hu, hyu⟩)
  refine ⟨((fun v ↦ Sum.inl '' v) '' VX) ∪ ((fun v ↦ Sum.inr '' v) '' VY), ?_, ?_, ?_⟩
  · rintro w (⟨v, hv, rfl⟩ | ⟨v, hv, rfl⟩)
    · exact isOpenMap_inl _ (hVXo v hv)
    · exact isOpenMap_inr _ (hVYo v hv)
  · refine eq_univ_of_forall fun z ↦ ?_
    rcases z with x | y
    · obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 (hVX ▸ mem_univ x)
      exact mem_sUnion.2 ⟨Sum.inl '' v, Or.inl (mem_image_of_mem _ hv), mem_image_of_mem _ hxv⟩
    · obtain ⟨v, hv, hyv⟩ := mem_sUnion.1 (hVY ▸ mem_univ y)
      exact mem_sUnion.2 ⟨Sum.inr '' v, Or.inr (mem_image_of_mem _ hv), mem_image_of_mem _ hyv⟩
  · intro z
    rcases z with x | y
    · obtain ⟨_, ⟨u, hu, rfl⟩, hsub⟩ := hVXstar x
      refine ⟨u, hu, ?_⟩
      rintro w (⟨v, hv, rfl⟩ | ⟨v, hv, rfl⟩) hxw z' hz'w
      · rcases hxw with ⟨x', hx', hxx'⟩
        rcases hz'w with ⟨x'', hx'', rfl⟩
        have hx : x ∈ v := (Sum.inl_injective hxx') ▸ hx'
        exact hsub v hv hx hx''
      · rcases hxw with ⟨y', _, hy'⟩
        exact (Sum.inr_ne_inl hy').elim
    · obtain ⟨_, ⟨u, hu, rfl⟩, hsub⟩ := hVYstar y
      refine ⟨u, hu, ?_⟩
      rintro w (⟨v, hv, rfl⟩ | ⟨v, hv, rfl⟩) hyw z' hz'w
      · rcases hyw with ⟨x', _, hx'⟩
        exact (Sum.inl_ne_inr hx').elim
      · rcases hyw with ⟨y', hy', hyy'⟩
        rcases hz'w with ⟨y'', hy'', rfl⟩
        have hy : y ∈ v := (Sum.inr_injective hyy') ▸ hy'
        exact hsub v hv hy hy''

/-- A disjoint sum is fully `T₄` iff both summands are. -/
theorem fullyT4Space_sum_iff :
    FullyT4Space (X ⊕ Y) ↔ FullyT4Space X ∧ FullyT4Space Y := by
  constructor
  · intro h
    exact ⟨fullyT4Space_of_isClosedEmbedding (e := (Sum.inl : X → X ⊕ Y)) IsClosedEmbedding.inl,
      fullyT4Space_of_isClosedEmbedding (e := (Sum.inr : Y → X ⊕ Y)) IsClosedEmbedding.inr⟩
  · rintro ⟨hX, hY⟩
    exact fullyT4Space_sum

/-- Disjoint sums preserve having a sigma-locally finite base. -/
theorem sigmaLocallyFiniteBase_sum [SigmaLocallyFiniteBase X] [SigmaLocallyFiniteBase Y] :
    SigmaLocallyFiniteBase (X ⊕ Y) := by
  obtain ⟨B, hB, hbf⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  obtain ⟨C, hC, hcf⟩ := SigmaLocallyFiniteBase.exists_basis (X := Y)
  let F : ℕ → Set (Set (X ⊕ Y)) := fun n ↦
    ((fun u ↦ Sum.inl '' u) '' B n) ∪ ((fun v ↦ Sum.inr '' v) '' C n)
  refine ⟨⟨F, ?_, ?_⟩⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · intro w hw
      obtain ⟨n, hn⟩ := mem_iUnion.1 hw
      rcases hn with ⟨u, hu, rfl⟩ | ⟨v, hv, rfl⟩
      · exact isOpenMap_inl _ (hB.isOpen (mem_iUnion.2 ⟨n, hu⟩))
      · exact isOpenMap_inr _ (hC.isOpen (mem_iUnion.2 ⟨n, hv⟩))
    · intro z s hz hs
      rcases z with x | y
      · obtain ⟨u, hu, hxu, hus⟩ := hB.exists_subset_of_mem_open hz (hs.preimage continuous_inl)
        obtain ⟨n, hn⟩ := mem_iUnion.1 hu
        refine ⟨Sum.inl '' u, mem_iUnion.2 ⟨n, Or.inl (mem_image_of_mem _ hn)⟩,
          mem_image_of_mem _ hxu, image_subset_iff.2 hus⟩
      · obtain ⟨v, hv, hyv, hvs⟩ := hC.exists_subset_of_mem_open hz (hs.preimage continuous_inr)
        obtain ⟨n, hn⟩ := mem_iUnion.1 hv
        refine ⟨Sum.inr '' v, mem_iUnion.2 ⟨n, Or.inr (mem_image_of_mem _ hn)⟩,
          mem_image_of_mem _ hyv, image_subset_iff.2 hvs⟩
  · intro n z
    rcases z with x | y
    · obtain ⟨u, hu, huf⟩ := hbf n x
      refine ⟨Sum.inl '' u, isOpenMap_inl.image_mem_nhds hu, ?_⟩
      have hsub : {w : F n | ((w : Set (X ⊕ Y)) ∩ Sum.inl '' u).Nonempty} ⊆
          (fun b : B n ↦ (⟨Sum.inl '' (b : Set X),
            Or.inl (mem_image_of_mem _ b.property)⟩ : F n)) ''
            {b : B n | ((b : Set X) ∩ u).Nonempty} := by
        rintro ⟨w, hw⟩ ⟨z', hz'w, x', hx'u, rfl⟩
        rcases hw with ⟨b, hb, rfl⟩ | ⟨c, hc, rfl⟩
        · rcases hz'w with ⟨x'', hx''b, hxx⟩
          have hx'b : x' ∈ b := (Sum.inl_injective hxx) ▸ hx''b
          exact ⟨⟨b, hb⟩, ⟨x', hx'b, hx'u⟩, rfl⟩
        · rcases hz'w with ⟨y', _, hy'⟩
          exact (Sum.inr_ne_inl hy').elim
      exact (huf.image _).subset hsub
    · obtain ⟨v, hv, hvf⟩ := hcf n y
      refine ⟨Sum.inr '' v, isOpenMap_inr.image_mem_nhds hv, ?_⟩
      have hsub : {w : F n | ((w : Set (X ⊕ Y)) ∩ Sum.inr '' v).Nonempty} ⊆
          (fun c : C n ↦ (⟨Sum.inr '' (c : Set Y),
            Or.inr (mem_image_of_mem _ c.property)⟩ : F n)) ''
            {c : C n | ((c : Set Y) ∩ v).Nonempty} := by
        rintro ⟨w, hw⟩ ⟨z', hz'w, y', hy'v, rfl⟩
        rcases hw with ⟨b, hb, rfl⟩ | ⟨c, hc, rfl⟩
        · rcases hz'w with ⟨x', _, hx'⟩
          exact (Sum.inl_ne_inr hx').elim
        · rcases hz'w with ⟨y'', hy''c, hyy⟩
          have hy'c : y' ∈ c := (Sum.inr_injective hyy) ▸ hy''c
          exact ⟨⟨c, hc⟩, ⟨y', hy'c, hy'v⟩, rfl⟩
      exact (hvf.image _).subset hsub

/-- A disjoint sum has a sigma-locally finite base iff both summands do. -/
theorem sigmaLocallyFiniteBase_sum_iff :
    SigmaLocallyFiniteBase (X ⊕ Y) ↔ SigmaLocallyFiniteBase X ∧ SigmaLocallyFiniteBase Y := by
  constructor
  · intro h
    exact ⟨sigmaLocallyFiniteBase_of_isInducing
        (f := (Sum.inl : X → X ⊕ Y)) IsEmbedding.inl.isInducing,
      sigmaLocallyFiniteBase_of_isInducing
        (f := (Sum.inr : Y → X ⊕ Y)) IsEmbedding.inr.isInducing⟩
  · rintro ⟨hX, hY⟩
    exact sigmaLocallyFiniteBase_sum

end TopologyByExample.CoreSumTransfers
