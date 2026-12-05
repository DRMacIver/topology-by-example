/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10
import Halbeisen.Ch10.I10_1
import Halbeisen.Ch10.I10_4

/-!
# Halbeisen 10.5: unions of fewer than the shattering number completely Ramsey sets

Item 10.5 says that the union of a family of fewer than `𝔥` completely Ramsey sets is again completely
Ramsey. The family is a set `𝒞` of subsets of `[ω]^ω`, and the bound is the cardinality `#𝒞 < 𝔥`, with
`𝔥` the glossary's `shatteringNumber` from Chapter 9. An indexed family `(C_ξ)_{ξ ∈ κ}` with `κ < 𝔥` has
range of cardinality at most `κ`, so the set formulation says the same thing. Each member is required to be
a subset of `[ω]^ω`, as the standing convention for completely Ramsey sets requires (the glossary's
`IsCompletelyRamsey` does not carry that restriction, so it is stated as a separate hypothesis). The union
is then a subset of `[ω]^ω` as well, so no extra conclusion is needed. The proof, which uses that a union
of fewer than `𝔥` meagre sets is meagre, belongs to the proof stage and is not stated here. No degenerate
case is excluded and no hypothesis is added beyond the restriction the book carries. No part of the item
is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- The image of a family of points of the Ellentuck space, as a family of infinite sets. -/
private def ellImage (N : Set EllentuckSpace) : Set (Set ℕ) :=
  {v | ∃ q ∈ N, Subtype.val q = v}

private lemma ellentuckSet_ellImage (N : Set EllentuckSpace) : ellentuckSet (ellImage N) = N := by
  ext q
  constructor
  · rintro ⟨r, hr, hrq⟩
    have hrq' : r = q := Subtype.ext hrq
    exact hrq' ▸ hr
  · intro hq
    exact ⟨q, hq, rfl⟩

private lemma ellImage_subset_inf (N : Set EllentuckSpace) :
    ellImage N ⊆ infSubsets (univ : Set ℕ) := by
  rintro v ⟨q, -, rfl⟩
  exact (mem_infSubsets_nat _ _).2 ⟨subset_univ _, (q : {x : Set ℕ // x.Infinite}).2⟩

/-- A family of nowhere dense subsets of the Ellentuck space with fewer than `𝔥` members has nowhere dense
union: the images of the members lie in `𝓡₀`, and the additivity of `𝓡₀` is `𝔥`. -/
private lemma isNowhereDenseSet_sUnion_of_card_lt {𝒩 : Set (Set EllentuckSpace)}
    (hND : ∀ N ∈ 𝒩, IsNowhereDenseSet N) (hlt : #𝒩 < shatteringNumber) :
    IsNowhereDenseSet (⋃₀ 𝒩) := by
  have hsub𝒩₀ : (ellImage '' 𝒩) ⊆ ramseyNullIdeal := by
    rintro _ ⟨N, hN, rfl⟩
    refine mem_ramseyNullIdeal.2 ⟨ellImage_subset_inf N, ?_⟩
    exact (isNowhereDenseSet_ellentuckSet_iff_isCompletelyRamseyNull _ (ellImage_subset_inf N)).1
      (by rw [ellentuckSet_ellImage]; exact hND N hN)
  have hEq : ellentuckSet (⋃₀ (ellImage '' 𝒩)) = ⋃₀ 𝒩 := by
    ext q
    constructor
    · rintro ⟨A, ⟨N, hN, rfl⟩, hqA⟩
      obtain ⟨r, hr, hrq⟩ := hqA
      have hrq' : r = q := Subtype.ext hrq
      exact ⟨N, hN, hrq' ▸ hr⟩
    · rintro ⟨N, hN, hqN⟩
      exact ⟨ellImage N, ⟨N, hN, rfl⟩, q, hqN, rfl⟩
  have hmem : ⋃₀ (ellImage '' 𝒩) ∈ ramseyNullIdeal := by
    by_contra hU
    have h1 := ramseyNullAdditivity_le_of_witness hsub𝒩₀ hU
    have h2 : #(ellImage '' 𝒩) ≤ #𝒩 := Cardinal.mk_image_le
    rw [ramseyNullAdditivity_eq_shatteringNumber] at h1
    exact lt_irrefl _ ((h1.trans h2).trans_lt hlt)
  have hnull := mem_ramseyNullIdeal.1 hmem
  have hNDq : IsNowhereDenseSet (ellentuckSet (⋃₀ (ellImage '' 𝒩))) :=
    (isNowhereDenseSet_ellentuckSet_iff_isCompletelyRamseyNull _ hnull.1).2 hnull.2
  rw [hEq] at hNDq
  exact hNDq

/-- Halbeisen 10.5. If a family `𝒞` of completely Ramsey subsets of `[ω]^ω` has fewer than `𝔥` members,
then the union of `𝒞` is completely Ramsey. -/
theorem isCompletelyRamsey_sUnion_of_card_lt_shatteringNumber {𝒞 : Set (Set (Set ℕ))}
    (h𝒞 : ∀ C ∈ 𝒞, C ⊆ infSubsets (univ : Set ℕ) ∧ IsCompletelyRamsey C)
    (hcard : #𝒞 < shatteringNumber) :
    IsCompletelyRamsey (⋃₀ 𝒞) := by
  have hsubU : ⋃₀ 𝒞 ⊆ infSubsets (univ : Set ℕ) := sUnion_subset fun C hC => (h𝒞 C hC).1
  -- Each member has an open set differing from it by a meagre set.
  have hBP : ∀ C ∈ 𝒞, ∃ O : Set EllentuckSpace, IsOpen O ∧
      IsMeagreSet (symmDiff O (ellentuckSet C)) :=
    fun C hC => (hasBaireProperty_ellentuckSet_iff_isCompletelyRamsey C (h𝒞 C hC).1).2 (h𝒞 C hC).2
  choose! O hOopen hOmeagre using hBP
  have hM : ∀ C ∈ 𝒞, ∃ S : Set (Set EllentuckSpace), (∀ N ∈ S, IsNowhereDenseSet N) ∧
      S.Countable ∧ symmDiff (O C) (ellentuckSet C) = ⋃₀ S :=
    fun C hC => hOmeagre C hC
  choose! S hSnd hSc hSeq using hM
  obtain ⟨𝒩, h𝒩def⟩ : ∃ 𝒩 : Set (Set EllentuckSpace), 𝒩 = ⋃ C ∈ 𝒞, S C := ⟨_, rfl⟩
  have hND : ∀ N ∈ 𝒩, IsNowhereDenseSet N := by
    intro N hN
    rw [h𝒩def] at hN
    obtain ⟨C, hC, hNC⟩ := mem_iUnion₂.1 hN
    exact hSnd C hC N hNC
  have hsymm : ∀ C ∈ 𝒞, ∀ x, x ∈ symmDiff (O C) (ellentuckSet C) → x ∈ ⋃₀ 𝒩 := by
    intro C hC x hx
    rw [hSeq C hC] at hx
    obtain ⟨N, hN, hxN⟩ := hx
    refine ⟨N, ?_, hxN⟩
    rw [h𝒩def]
    exact mem_iUnion₂.2 ⟨C, hC, hN⟩
  have hcover : symmDiff (⋃ C ∈ 𝒞, O C) (ellentuckSet (⋃₀ 𝒞)) ⊆ ⋃₀ 𝒩 := by
    intro x hx
    rcases Set.mem_symmDiff.1 hx with ⟨hxO, hxE⟩ | ⟨hxE, hxO⟩
    · obtain ⟨C, hC, hxC⟩ := mem_iUnion₂.1 hxO
      refine hsymm C hC x (Set.mem_symmDiff.2 (Or.inl ⟨hxC, ?_⟩))
      intro hxCE
      have h1 : Subtype.val x ∈ ⋃₀ 𝒞 := subset_sUnion_of_mem hC hxCE
      exact hxE h1
    · obtain ⟨C, hC, hxC⟩ := hxE
      have hxC' : x ∈ ellentuckSet C := hxC
      refine hsymm C hC x (Set.mem_symmDiff.2 (Or.inr ⟨hxC', ?_⟩))
      intro hxOC
      exact hxO (mem_iUnion₂.2 ⟨C, hC, hxOC⟩)
  -- The union of the pieces is meagre: directly if countable, otherwise since it is nowhere dense.
  have hmeagreU : IsMeagre (⋃₀ 𝒩) := by
    by_cases hcount : 𝒩.Countable
    · exact isMeagre_iff_eq_countable_union_isNowhereDense.2
        ⟨𝒩, fun t ht => (isNowhereDenseSet_iff t).1 (hND t ht), hcount, rfl⟩
    · have hℵ : ℵ₀ ≤ #𝒞 := by
        by_contra hlt
        have hfin : 𝒞.Finite := Cardinal.lt_aleph0_iff_set_finite.1 (not_le.1 hlt)
        apply hcount
        rw [h𝒩def]
        exact hfin.countable.biUnion fun C hC => hSc C hC
      have hsup : (⨆ C : 𝒞, #(S C)) ≤ ℵ₀ :=
        ciSup_le' fun C => Cardinal.mk_le_aleph0_iff.2 (hSc C.1 C.2).to_subtype
      have hbound : #𝒩 ≤ #𝒞 := by
        rw [h𝒩def]
        refine (Cardinal.mk_biUnion_le S 𝒞).trans ?_
        calc #𝒞 * ⨆ C : 𝒞, #(S C) ≤ #𝒞 * ℵ₀ := by gcongr
          _ = #𝒞 := Cardinal.mul_eq_left hℵ hℵ Cardinal.aleph0_ne_zero
      exact ((isNowhereDenseSet_iff _).1
        (isNowhereDenseSet_sUnion_of_card_lt hND (lt_of_le_of_lt hbound hcard))).isMeagre
  rw [← hasBaireProperty_ellentuckSet_iff_isCompletelyRamsey (⋃₀ 𝒞) hsubU]
  exact ⟨⋃ C ∈ 𝒞, O C, isOpen_biUnion fun C hC => hOopen C hC,
    (isMeagreSet_iff _).2 (hmeagreU.mono hcover)⟩

end Halbeisen
