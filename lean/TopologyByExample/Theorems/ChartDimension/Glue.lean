/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDimension.Pieces
public import Mathlib.Topology.GDelta.Basic

/-!
# Combining dimension estimates along a closed Gδ

Both covering dimension and finite covers by zero-dimensional
subspaces can be estimated separately on a closed Gδ and its
complement. In each case the larger of the two bounds suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDimension

open TopologicalSpace PolishSpaces

variable {X : Type*} [TopologicalSpace X] {L : Set X} {n : ℕ}

private theorem layers (hc : IsClosed L) (hg : IsGδ L) :
    ∃ K : ℕ → Set X, (∀ k, IsClosed (K k)) ∧ (⋃ k, K k) = Set.univ ∧ K 0 = L ∧
      ∀ k, K (k + 1) ⊆ Lᶜ := by
  obtain ⟨U, ho, he⟩ := hg.eq_iInter_nat
  refine ⟨consSet L (fun k ↦ (U k)ᶜ), ?_, ?_, rfl, ?_⟩
  · rintro (_ | k)
    · exact hc
    exact (ho k).isClosed_compl
  · rw [iUnion_consSet, ← compl_iInter, ← he, union_compl_self]
  exact fun k ↦ compl_subset_compl.mpr (he.subset.trans (iInter_subset U k))

/-- A closed Gδ and its complement in a normal space determine the
covering dimension of the whole space. -/
theorem dimension_union [NormalSpace X] (hc : IsClosed L) (hg : IsGδ L)
    (ha : CoveringDimLe L n) (hb : CoveringDimLe (Lᶜ : Set X) n) : CoveringDimLe X n := by
  obtain ⟨K, hk, hcov, he, hs⟩ := layers hc hg
  refine coveringDimLe_of_iUnion_isClosed K hk hcov ?_
  rintro (_ | k)
  · rwa [he]
  exact coveringDimLe_of_isClosedEmbedding
    (IsClosedEmbedding.inclusion (hs k) ((hk (k + 1)).preimage continuous_subtypeVal)) hb

variable [RegularSpace X] [T1Space X] [LocallySecondCountableSpace X]

private theorem zero_join (hc : IsClosed L) (hg : IsGδ L)
    {A B : Set X} (hs : A ⊆ L) (ht : B ⊆ Lᶜ)
    (ha : ZeroDimensionalSpace A) (hb : ZeroDimensionalSpace B) :
    ZeroDimensionalSpace (A ∪ B : Set X) := by
  let S := A ∪ B
  have : LocallySecondCountableSpace S :=
    LocallySecondCountableSpace.of_embedding IsEmbedding.subtypeVal
  obtain ⟨K, hk, hcov, he, h⟩ := layers hc hg
  refine zero_of_closed_union (fun k ↦ (Subtype.val : S → X) ⁻¹' K k)
    (fun k ↦ (hk k).preimage continuous_subtypeVal)
    (by rw [← preimage_iUnion, hcov, preimage_univ]) ?_
  rintro (_ | k)
  · rw [he]
    exact zeroDimensionalSpace_preimage ha fun _ hx ↦ hx.1.resolve_right fun hy ↦ ht hy hx.2
  exact zeroDimensionalSpace_preimage hb fun _ hx ↦ hx.1.resolve_left fun hy ↦ h k hx.2 (hs hy)

/-- Match the zero-dimensional pieces on the two sides of a closed
Gδ to cover the ambient locally second-countable regular T₁ space
without increasing the number of pieces. -/
theorem Pieces.join (hc : IsClosed L) (hg : IsGδ L)
    (ha : Pieces L n) (hb : Pieces (Lᶜ : Set X) n) : Pieces X n := by
  obtain ⟨A, ha', hA⟩ := ha
  obtain ⟨B, hb', hB⟩ := hb
  refine ⟨fun i ↦ Subtype.val '' A i ∪ Subtype.val '' B i, fun i ↦ ?_, fun x ↦ ?_⟩
  · exact zero_join hc hg (Subtype.coe_image_subset _ _) (Subtype.coe_image_subset _ _)
      (zeroDimensionalSpace_image IsInducing.subtypeVal (ha' i))
      (zeroDimensionalSpace_image IsInducing.subtypeVal (hb' i))
  by_cases hx : x ∈ L
  · obtain ⟨i, hi⟩ := hA ⟨x, hx⟩
    exact ⟨i, Or.inl ⟨⟨x, hx⟩, hi, rfl⟩⟩
  obtain ⟨i, hi⟩ := hB ⟨x, hx⟩
  exact ⟨i, Or.inr ⟨⟨x, hx⟩, hi, rfl⟩⟩

end TopologyByExample.ChartDimension
