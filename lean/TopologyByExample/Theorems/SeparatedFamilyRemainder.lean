/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SeparatedSequenceRemainder

/-!
# Remainders of arbitrary clopen-separated families

The original family is open in its closure. Remainders of subfamilies lie
in the full remainder, and a neighborhood missing a tail sees only the
initial subfamily remainder.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

variable {X ι : Type*} [TopologicalSpace X] [T1Space X]
    (f : ι → X) (U : ι → Clopens X) (hf : ∀ i, f i ∈ U i)
    (hU : Pairwise fun i j ↦ Disjoint (U i : Set X) (U j : Set X))

include hf hU

omit [T1Space X] in
/-- Clopen separation makes the indexed family injective. -/
theorem separated_family_injective : Function.Injective f := by
  intro i j he
  by_contra hij
  exact disjoint_left.mp (hU hij) (hf i) (he.symm ▸ hf j)

/-- A clopen piece meets the closure of the family in just its own selected point. -/
theorem eq_of_mem_closure_range_of_mem_piece (i : ι) {x : X}
    (hx : x ∈ closure (range f)) (hxU : x ∈ U i) : x = f i := by
  have hs : range f ⊆ {f i} ∪ (U i : Set X)ᶜ := by
    rintro _ ⟨j, rfl⟩
    by_cases hji : j = i
    · exact Or.inl (hji ▸ rfl)
    · exact Or.inr fun h ↦ disjoint_left.mp (hU hji) (hf j) h
  have hc := closure_minimal hs (isClosed_singleton.union (U i).isClopen.compl.isClosed)
  rcases hc hx with h | h
  · exact h
  · exact (h hxU).elim

/-- The remainder of a clopen-separated family is the closed part outside all its pieces. -/
theorem separated_remainder_eq :
    closure (range f) \ range f = closure (range f) ∩ (⋃ i, (U i : Set X))ᶜ := by
  ext x
  constructor
  · rintro ⟨hx, hxn⟩
    refine ⟨hx, ?_⟩
    intro hm
    obtain ⟨i, hi⟩ := mem_iUnion.mp hm
    exact hxn ⟨i, (eq_of_mem_closure_range_of_mem_piece f U hf hU i hx hi).symm⟩
  · rintro ⟨hx, hxn⟩
    refine ⟨hx, ?_⟩
    rintro ⟨i, rfl⟩
    exact hxn (mem_iUnion.mpr ⟨i, hf i⟩)

/-- The remainder of a clopen-separated family is closed in the ambient space. -/
theorem isClosed_separated_remainder : IsClosed (closure (range f) \ range f) := by
  rw [separated_remainder_eq f U hf hU]
  exact isClosed_closure.inter (isOpen_iUnion fun i ↦ (U i).isOpen).isClosed_compl

omit [T1Space X] in
/-- A family point in the closure of a subfamily must already belong to that subfamily. -/
theorem mem_index_of_mem_closure_image {J : Set ι} {i : ι}
    (hi : f i ∈ closure (f '' J)) : i ∈ J := by
  by_contra hn
  have hs : f '' J ⊆ (U i : Set X)ᶜ := by
    rintro _ ⟨j, hj, rfl⟩ hju
    have hji : j ≠ i := fun he ↦ hn (he ▸ hj)
    exact disjoint_left.mp (hU hji) (hf j) hju
  exact closure_minimal hs (U i).isClopen.compl.isClosed hi (hf i)

omit [T1Space X] in
/-- The remainder of any subfamily lies in the remainder of the full family. -/
theorem subfamily_remainder_subset (J : Set ι) :
    closure (f '' J) \ f '' J ⊆ closure (range f) \ range f := by
  rintro x ⟨hx, hxn⟩
  refine ⟨closure_mono (image_subset_range f J) hx, ?_⟩
  rintro ⟨i, rfl⟩
  exact hxn (mem_image_of_mem f (mem_index_of_mem_closure_image f U hf hU hx))

omit [T1Space X] in
/-- Outside a closed set containing the tail, the full and initial remainders agree. -/
theorem local_remainder_eq {J : Set ι} {C : Set X} (hC : IsClosed C)
    (htail : ∀ i ∉ J, f i ∈ C) :
    (closure (range f) \ range f) ∩ Cᶜ = (closure (f '' J) \ f '' J) ∩ Cᶜ := by
  ext x
  constructor
  · rintro ⟨⟨hx, hxn⟩, hxC⟩
    have hs : range f ⊆ closure (f '' J) ∪ C := by
      rintro _ ⟨i, rfl⟩
      by_cases hi : i ∈ J
      · exact Or.inl (subset_closure (mem_image_of_mem f hi))
      · exact Or.inr (htail i hi)
    have hc := closure_minimal hs (isClosed_closure.union hC)
    refine ⟨⟨(hc hx).resolve_right hxC, fun hm ↦ hxn (image_subset_range f J hm)⟩, hxC⟩
  · rintro ⟨hx, hxC⟩
    exact ⟨subfamily_remainder_subset f U hf hU J hx, hxC⟩

omit hf hU [TopologicalSpace X] [T1Space X] in
/-- The selected points of a subfamily are indexed by the corresponding subtype. -/
theorem range_subfamily (J : Set ι) : range (fun j : J ↦ f j.val) = f '' J := by
  ext x
  constructor
  · rintro ⟨j, rfl⟩
    exact mem_image_of_mem f j.property
  · rintro ⟨j, hj, rfl⟩
    exact ⟨⟨j, hj⟩, rfl⟩

end TopologyByExample.ClopenPatterns
