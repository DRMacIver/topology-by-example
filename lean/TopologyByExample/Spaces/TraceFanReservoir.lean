/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TraceFanBasic
import Mathlib.Data.Set.FiniteExhaustion

/-!
# Reservoirs for the countable fan

Diagonal selection gives a pseudointersection of the earlier reservoirs
and an infinite witness almost disjoint from the earlier generators.
Splitting the pseudointersection lets us keep an infinite reservoir
whose rows miss an infinite part of the witness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.TraceFan

private theorem diagonal {Z : Type} [Countable Z] (a : I) (A : I → Set Z) (B : Set Z)
    (h : ∀ s : Finset I, (∀ i ∈ s, i < a) → (B \ ⋃ i ∈ s, A i).Infinite) :
    ∃ D ⊆ B, D.Infinite ∧ ∀ i < a, (D ∩ A i).Finite := by
  classical
  let S := (show (Iio a).Countable from countable_coe_iff.mp inferInstance).finiteExhaustion
  let s (n : ℕ) := (S.finite n).toFinset
  have hs (n : ℕ) : ∀ i ∈ s n, i < a := by
    intro i hi
    have hsub : S n ⊆ Iio a := (subset_iUnion S n).trans S.iUnion_eq.subset
    exact hsub ((S.finite n).mem_toFinset.mp hi)
  obtain ⟨e, he⟩ := Countable.exists_injective_nat Z
  have pick (n : ℕ) : ∃ z ∈ B \ ⋃ i ∈ s n, A i, n < e z := by
    obtain ⟨_, ⟨z, hz, rfl⟩, hn⟩ := ((h _ (hs n)).image he.injOn).exists_gt n
    exact ⟨z, hz, hn⟩
  choose f hf hgt using pick
  refine ⟨range f, range_subset_iff.mpr (fun n ↦ (hf n).1), ?_, ?_⟩
  · intro hfin
    obtain ⟨n, hn⟩ := (hfin.image e).bddAbove
    exact (not_lt_of_ge (hn (mem_image_of_mem e (mem_range_self n)))) (hgt n)
  intro i hi
  obtain ⟨m, hm⟩ := mem_iUnion.mp (S.iUnion_eq.symm.subset hi)
  refine ((finite_Iio m).image f).subset ?_
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  refine ⟨n, mem_Iio.mpr (lt_of_not_ge fun hmn ↦ (hf n).2 ?_), rfl⟩
  exact mem_iUnion₂.mpr ⟨i, (S.finite n).mem_toFinset.mpr (S.mono hmn hm), hn⟩

private theorem split_rows {U : Set ℕ} (hu : U.Infinite) {D : Set Y} (hd : D.Infinite) :
    ∃ T ⊆ U, T.Infinite ∧ (D \ Prod.fst ⁻¹' T).Infinite := by
  let f (n : ℕ) := (hu.natEmbedding U n).val
  have hf : Function.Injective f := Subtype.val_injective.comp (hu.natEmbedding U).injective
  let R (j : ℕ) := range (fun n ↦ f (2 * n + j))
  have hs (j : ℕ) : R j ⊆ U := range_subset_iff.mpr fun _ ↦ (hu.natEmbedding U _).property
  have hi (j : ℕ) : (R j).Infinite :=
    infinite_range_of_injective fun _ _ h ↦ by have := hf h; omega
  by_cases h : (D \ Prod.fst ⁻¹' R 0).Infinite
  · exact ⟨_, hs 0, hi 0, h⟩
  refine ⟨_, hs 1, hi 1, fun hh ↦ hd (((not_not.mp h).union hh).subset ?_)⟩
  intro p hp
  by_cases h0 : p.1 ∈ R 0
  · refine Or.inr ⟨hp, ?_⟩
    rintro ⟨n, hn⟩
    obtain ⟨m, hm⟩ := h0
    have := hf (hm.trans hn.symm)
    omega
  exact Or.inl ⟨hp, h0⟩

/-- At a countable stage choose an infinite pseudointersection of the earlier
reservoirs. If the given set is outside the earlier ideal, retain an infinite
witness meeting each earlier generator finitely and missing the chosen rows. -/
theorem reservoir (a : I) (H : I → Set ℕ) (A : I → Set Y) (B : Set Y)
    (hh : ∀ i < a, (H i).Infinite)
    (hd : ∀ i < a, ∀ j < i, (H i \ H j).Finite) :
    ∃ T : Set ℕ, T.Infinite ∧ (∀ i < a, (T \ H i).Finite) ∧
      ((∀ s : Finset I, (∀ j ∈ s, j < a) → (B \ pieces A s).Infinite) →
        ∃ D ⊆ B, D.Infinite ∧ Disjoint T (supp D) ∧ ∀ i < a, (D ∩ A i).Finite) := by
  classical
  have inter (s : Finset I) (hs : ∀ j ∈ s, j < a) :
      (univ \ ⋃ j ∈ s, (H j)ᶜ).Infinite := by
    by_cases he : s.Nonempty
    · let i := s.max' he
      have hi : i < a := hs i (s.max'_mem he)
      have hf : (⋃ j ∈ s, H i \ H j).Finite := by
        apply s.finite_toSet.biUnion
        intro j hj
        rcases lt_or_eq_of_le (s.le_max' j hj) with h|h
        · exact hd i hi j h
        change j = i at h
        rw [h, sdiff_self]
        exact finite_empty
      refine ((hh i hi).sdiff hf).mono ?_
      rintro k ⟨hk, hnk⟩
      refine ⟨mem_univ _, fun h ↦ hnk ?_⟩
      obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp h
      exact mem_iUnion₂.mpr ⟨j, hj, hk, hj'⟩
    rw [Finset.not_nonempty_iff_eq_empty.mp he]
    simpa only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty, sdiff_empty] using
      (infinite_univ : (univ : Set ℕ).Infinite)
  obtain ⟨U, -, hu, hsub⟩ := diagonal a (fun i ↦ (H i)ᶜ) univ inter
  by_cases hb : ∀ s : Finset I, (∀ j ∈ s, j < a) → (B \ pieces A s).Infinite
  · obtain ⟨D, hD, hd', hfin⟩ := diagonal a A B hb
    obtain ⟨T, ht, hti, hdi⟩ := split_rows hu hd'
    refine ⟨T, hti, fun i hi ↦ (hsub i hi).subset (sdiff_subset_sdiff_left ht),
      fun _ ↦ ⟨_, sdiff_subset.trans hD, hdi, ?_, ?_⟩⟩
    · refine Set.disjoint_left.mpr ?_
      rintro _ hrow ⟨p, hp, rfl⟩
      exact hp.2 hrow
    exact fun i hi ↦ (hfin i hi).subset (inter_subset_inter_left _ sdiff_subset)
  exact ⟨U, hu, hsub, fun h ↦ (hb h).elim⟩

end TopologyByExample.TraceFan
