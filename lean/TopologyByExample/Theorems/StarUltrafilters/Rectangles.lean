/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Cardinals.GDeltaLindelof

/-!
# Retaining a dense union of open rectangles over a Gδ cover

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

variable {K Y I : Type} [TopologicalSpace K] [TopologicalSpace Y]

/-- In a ccc space a dense family of open sets has a countable
subfamily with dense union. -/
theorem thin_dense_opens (hy : ∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable) (V : I → Set Y)
    (ho : ∀ i, IsOpen (V i)) (hd : Dense (⋃ i, V i)) :
    ∃ S : Set I, S.Countable ∧ Dense (⋃ i ∈ S, V i) := by
  let W := ⋃ i, V i
  have hw : IsOpen W := isOpen_iUnion ho
  have : WeaklyLindelofSpace W :=
    WeaklyLindelofSpace.of_ccc (ccc_of_isOpenEmbedding hw.isOpenEmbedding_subtypeVal hy)
  obtain ⟨S, hs, ht⟩ := WeaklyLindelofSpace.elim (fun i ↦ (Subtype.val : W → Y) ⁻¹' V i)
    (fun i ↦ (ho i).preimage continuous_subtypeVal) fun x ↦ by
      obtain ⟨i, hi⟩ := mem_iUnion.mp (show x.val ∈ ⋃ i, V i from x.property)
      exact ⟨i, hi⟩
  have hr : DenseRange (Subtype.val : W → Y) := by rwa [DenseRange, Subtype.range_val]
  refine ⟨S, hs, (hr.dense_image continuous_subtypeVal ht).mono ?_⟩
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp hx
  exact mem_iUnion₂.mpr ⟨i, hi, hm⟩

/-- Select indices over one point. The selection still works on a
Gδ neighbourhood in the modification of the first factor. -/
theorem thin_section (hy : ∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable) (U : I → Set K) (V : I → Set Y)
    (hu : ∀ i, IsOpen (U i)) (hv : ∀ i, IsOpen (V i))
    (k : K) (hd : Dense (⋃ i : {i | k ∈ U i}, V i.val)) :
    ∃ (S : Set I) (G : Set K), S.Countable ∧ IsGδ G ∧ k ∈ G ∧
      (∀ i ∈ S, G ⊆ U i) ∧ Dense (⋃ i ∈ S, V i) := by
  obtain ⟨T, ht, hd'⟩ := thin_dense_opens hy _ (fun i ↦ hv _) hd
  let S := Subtype.val '' T
  have hs : S.Countable := ht.image _
  have : Countable S := hs.to_subtype
  refine ⟨S, ⋂ i : S, U i.val, hs, IsGδ.iInter_of_isOpen (fun i ↦ hu _),
    mem_iInter.mpr ?_, fun i hi ↦ iInter_subset (fun j : S ↦ U j.val) ⟨i, hi⟩, hd'.mono ?_⟩
  · rintro ⟨i, j, -, rfl⟩
    exact j.property
  intro y hy
  obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp hy
  exact mem_iUnion₂.mpr ⟨i.val, mem_image_of_mem _ hi, h⟩

end

end TopologyByExample.StarUltrafilters
