/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Topology.Constructions.SumProd
import Mathlib.Tactic.TypeStar

/-!
# Selection principles on a disjoint sum

A compact summand can be included in every member when testing for a countable
k-subcover. A winning selection on a disjoint sum restricts to a summand.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology Sum

namespace TopologyByExample.CoverGames.SumCovers

variable {X Y : Type*}

private def addRight (Y : Type*) (U : Set X) : Set (X ⊕ Y) :=
  inl '' U ∪ range inr

private theorem trace (U : Set X) : inl ⁻¹' addRight Y U = U := by
  ext
  simp [addRight]

private theorem restore {V : Set (X ⊕ Y)} (h : range inr ⊆ V) :
    addRight Y (inl ⁻¹' V) = V := by
  ext z
  cases z with
  | inl x => simp [addRight]
  | inr y => simp [addRight, show inr y ∈ V from h (mem_range_self y)]

variable [TopologicalSpace X] [TopologicalSpace Y]

private theorem extend_compact {U : Set (Set X)} (h : Covers .compact U) :
    Covers .compact (addRight Y '' U) := by
  intro K hk
  obtain ⟨u, hu, hs⟩ := h _ (IsClosedEmbedding.inl.isCompact_preimage hk)
  refine ⟨_, mem_image_of_mem _ hu, fun z hz ↦ ?_⟩
  cases z with
  | inl x => exact Or.inl (mem_image_of_mem _ (hs hz))
  | inr y => exact Or.inr (mem_range_self y)

/-- Adding a compact summand preserves the countable k-subcover property. -/
theorem countable_sum (h : CountableSubcover .compact X) (hy : CompactSpace Y) :
    CountableSubcover .compact (X ⊕ Y) := by
  constructor
  intro V hv
  have hc : Covers .compact (addRight Y ⁻¹' V) := by
    intro K hk
    obtain ⟨v, hv, hs⟩ := hv.2.2.2 _
      (((show IsCompact K from hk).image continuous_inl).union (isCompact_range continuous_inr))
    refine ⟨inl ⁻¹' v, ?_, image_subset_iff.mp (union_subset_iff.mp hs).1⟩
    rwa [mem_preimage, restore (union_subset_iff.mp hs).2]
  have hl : Legal .compact (addRight Y ⁻¹' V) := by
    obtain ⟨v, h, -⟩ := hc _ isCompact_empty
    refine ⟨⟨v, h⟩, fun s hs ↦ ?_, fun he he' ↦ hv.2.2.1 he ?_, hc⟩
    · simpa only [trace] using (hv.2.1 (addRight Y s) hs).preimage continuous_inl
    · rwa [mem_preimage, show addRight Y (univ : Set X) = univ from
        restore (V := univ) (subset_univ _)] at he'
  obtain ⟨W, hw, hct, hcov⟩ := h.out _ hl
  exact ⟨_, image_subset_iff.mpr hw, hct.image _, extend_compact hcov⟩

private theorem extend_legal {k : Kind} {U : Set (Set X)} (h : Legal k U) :
    Legal k (addRight Y '' U) := by
  refine ⟨h.1.image _, ?_, ?_, ?_⟩
  · rintro _ ⟨u, hu, rfl⟩
    exact (isOpenMap_inl u (h.2.1 u hu)).union isOpen_range_inr
  · rintro he ⟨u, hu, hv⟩
    have ht := trace (Y := Y) u
    rw [hv, preimage_univ] at ht
    exact h.2.2.1 he (ht.symm ▸ hu)
  cases k with
  | compact => exact extend_compact h.2.2.2
  | omega =>
    intro K hk
    obtain ⟨u, hu, hs⟩ := h.2.2.2 _
      ((show K.Finite from hk).preimage inl_injective.injOn)
    refine ⟨_, mem_image_of_mem _ hu, fun z hz ↦ ?_⟩
    cases z with
    | inl x => exact Or.inl (mem_image_of_mem _ (hs hz))
    | inr y => exact Or.inr (mem_range_self y)
  | point =>
    rintro _ ⟨x, rfl⟩
    cases x with
    | inl x =>
      obtain ⟨u, hu, hs⟩ := h.2.2.2 _ ⟨x, rfl⟩
      exact ⟨_, mem_image_of_mem _ hu, singleton_subset_iff.mpr
        (Or.inl (mem_image_of_mem _ (singleton_subset_iff.mp hs)))⟩
    | inr y =>
      obtain ⟨u, hu⟩ := h.1
      exact ⟨_, mem_image_of_mem _ hu, singleton_subset_iff.mpr (Or.inr (mem_range_self y))⟩

/-- A winning strategy on a sum restricts to its first summand with the same memory. -/
theorem restrict {k : Kind} {r : Size} {m : Memory} (h : Wins k r m (X ⊕ Y)) :
    Wins k r m X := by
  obtain ⟨F, hg, hw⟩ := h.out
  let lift (U : ℕ → Set (Set X)) := fun n ↦ addRight Y '' U n
  refine ⟨fun U n ↦ preimage inl '' F (lift U) n, ?_, ?_⟩
  · intro U V n he
    exact congrArg _ (hg _ _ n fun i hi ↦ congrArg (Set.image (addRight Y)) (he i hi))
  intro U hU
  obtain ⟨hs, hc⟩ := hw (lift U) fun n ↦ extend_legal (hU n)
  refine ⟨fun n ↦ ⟨?_, ?_⟩, fun K hk ↦ ?_⟩
  · rintro _ ⟨v, hv, rfl⟩
    obtain ⟨u, hu, rfl⟩ := (hs n).1 hv
    rwa [trace]
  · cases r with
    | one =>
      obtain ⟨u, hu⟩ := (hs n).2
      exact ⟨_, hu ▸ image_singleton⟩
    | fin => exact Set.Finite.image _ (hs n).2
  · have ht : k.target ((inl : X → X ⊕ Y) '' K) := by
      cases k with
      | point =>
        obtain ⟨x, rfl⟩ := hk
        exact ⟨_, image_singleton⟩
      | omega => exact Set.Finite.image _ hk
      | compact => exact IsCompact.image hk continuous_inl
    obtain ⟨v, hv, hs⟩ := hc _ ht
    obtain ⟨n, hn⟩ := mem_iUnion.mp hv
    exact ⟨_, mem_iUnion.mpr ⟨n, mem_image_of_mem _ hn⟩, image_subset_iff.mp hs⟩

end TopologyByExample.CoverGames.SumCovers
