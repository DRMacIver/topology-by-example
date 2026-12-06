/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch18

/-!
# Halbeisen 18.15: an ideal avoiding the boolean combinations of an independent family

Halbeisen 18.15 is a ZFC lemma. Given an independent family of infinite subsets of `ω`, it produces
an ideal on `ω` that contains none of the boolean combinations of the family, and such that every
infinite subset of `ω` is separated from some boolean combination by this ideal: one of the two
pieces `x ∩ y` and `x \ y` lies in the ideal. The independent family is the hypothesis `IsIndependentFamily`
of Chapter 9, which the book's notation `bc(𝓘)` requires (the glossary's `booleanCombinations` does not
impose it). The ideal is `IsIdealOverOmega` of Chapter 6, and the boolean combinations are
`booleanCombinations` of Chapter 18.

The book works in an arbitrary model `V` of ZFC and asks for the ideal and the witnesses `x` in `V`.
Here the statement is made in the universe in which the Lean development is carried out, which is a
model of ZFC; the phrase "for every `y ∈ [ω]^ω ∩ V`" is read as "for every infinite subset of `ω`".
The conclusion is one theorem with the book's clauses (a) and (b) as its two conjuncts.

The proof takes a maximal ideal among the ideals that avoid the boolean combinations, obtained from
Zorn's lemma. The book instead builds the ideal by transfinite induction along an enumeration of
`[ω]^ω`; the maximal ideal found here has the same two properties, and the argument for (b) is a
direct maximality argument rather than a case split on the stage of the construction.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Every boolean combination of an independent family is an infinite set. The combination is the
intersection of the finitely many members of `A` with the complements of the finitely many members
of `B`, and independence makes this intersection infinite. -/
private theorem infinite_of_mem_booleanCombinations {fam : Set (Set ℕ)} (hfam : IsIndependentFamily fam)
    {x : Set ℕ} (hx : x ∈ booleanCombinations fam) : x.Infinite := by
  obtain ⟨A, B, hA, hB, hAB, rfl⟩ := (mem_booleanCombinations_iff fam x).1 hx
  have h := hfam.2 A B hA hB hAB
  convert h using 1
  ext n
  simp only [Set.mem_sdiff, Set.mem_sInter, Set.mem_sUnion, Finset.mem_coe, Set.mem_inter_iff,
    Set.mem_iInter, Set.mem_compl_iff]
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨fun a ha => h1 a ha, fun b hb hn => h2 ⟨b, hb, hn⟩⟩
  · rintro ⟨h1, h2⟩
    exact ⟨fun a ha => h1 a ha, fun ⟨b, hb, hn⟩ => h2 b hb hn⟩

/-- An ideal is closed under taking subsets: a subset of a member is a member. -/
private theorem mem_of_subset_of_mem {I : Set (Set ℕ)} (hI : IsIdealOverOmega I) {u v : Set ℕ}
    (hv : v ∈ I) (huv : u ⊆ v) : u ∈ I := by
  have h := hI.2.2.2 u v (Or.inr hv)
  rwa [Set.inter_eq_left.2 huv] at h

/-- Halbeisen 18.15. For an independent family `fam` of infinite subsets of `ω`, there is an ideal
`I` on `ω` which is disjoint from the boolean combinations of `fam`, and such that every infinite
`y ⊆ ω` has a boolean combination `x` with `x ∩ y` or `x \ y` in `I`. -/
theorem exists_ideal_avoiding_boolean_combinations (fam : Set (Set ℕ))
    (hfam : IsIndependentFamily fam) :
    ∃ I : Set (Set ℕ), IsIdealOverOmega I ∧
      I ∩ booleanCombinations fam = ∅ ∧
      ∀ y ∈ infSubsets (Set.univ : Set ℕ), ∃ x ∈ booleanCombinations fam,
        x ∩ y ∈ I ∨ x \ y ∈ I := by
  classical
  -- The ideals over `ω` that avoid the boolean combinations, ordered by inclusion.
  let S : Set (Set (Set ℕ)) := {J | IsIdealOverOmega J ∧ J ∩ booleanCombinations fam = ∅}
  have hbase : ({∅} : Set (Set ℕ)) ∈ S := by
    refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_⟩
    · exact Set.mem_singleton _
    · simp
    · rintro x hx y hy
      rw [Set.mem_singleton_iff] at hx hy
      subst hx hy
      simp
    · intro x y hxy
      rcases hxy with h | h <;> rw [Set.mem_singleton_iff] at h <;> subst h <;> simp
    · refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
      obtain ⟨hx1, hx2⟩ := hx
      rw [Set.mem_singleton_iff] at hx1
      subst hx1
      exact Set.finite_empty.not_infinite (infinite_of_mem_booleanCombinations hfam hx2)
  -- Zorn's lemma: a chain of such ideals has such an upper bound, namely its union.
  have H : ∀ c ⊆ S, IsChain (· ⊆ ·) c → c.Nonempty → ∃ ub ∈ S, ∀ s ∈ c, s ⊆ ub := by
    intro c hcS hc hne
    obtain ⟨J0, hJ0⟩ := hne
    refine ⟨⋃₀ c, ⟨⟨?_, ?_, ?_, ?_⟩, ?_⟩, fun s hs => Set.subset_sUnion_of_mem hs⟩
    · exact ⟨J0, hJ0, (hcS hJ0).1.1⟩
    · rintro ⟨J, hJ, hu⟩
      exact (hcS hJ).1.2.1 hu
    · rintro x ⟨J1, h1, hx⟩ y ⟨J2, h2, hy⟩
      rcases hc.total h1 h2 with h | h
      · exact ⟨J2, h2, (hcS h2).1.2.2.1 x (h hx) y hy⟩
      · exact ⟨J1, h1, (hcS h1).1.2.2.1 x hx y (h hy)⟩
    · rintro x y (⟨J, hJ, hx⟩ | ⟨J, hJ, hy⟩)
      · exact ⟨J, hJ, (hcS hJ).1.2.2.2 x y (Or.inl hx)⟩
      · exact ⟨J, hJ, (hcS hJ).1.2.2.2 x y (Or.inr hy)⟩
    · refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
      obtain ⟨⟨J, hJ, hxJ⟩, hxbc⟩ := hx
      have h : x ∈ J ∩ booleanCombinations fam := ⟨hxJ, hxbc⟩
      rw [(hcS hJ).2] at h
      exact h
  obtain ⟨M, hM0, hMmax⟩ := zorn_subset_nonempty S H {∅} hbase
  have hMS : M ∈ S := hMmax.1
  refine ⟨M, hMS.1, hMS.2, ?_⟩
  intro y hy
  by_contra hcon0
  have hcon : ∀ x ∈ booleanCombinations fam, x ∩ y ∉ M ∧ x \ y ∉ M := fun x hx =>
    ⟨fun h => hcon0 ⟨x, hx, Or.inl h⟩, fun h => hcon0 ⟨x, hx, Or.inr h⟩⟩
  -- The set `Set.univ` is a boolean combination (with empty `A` and `B`).
  have hunivbc : (Set.univ : Set ℕ) ∈ booleanCombinations fam :=
    (mem_booleanCombinations_iff fam _).2 ⟨∅, ∅, by simp, by simp, by simp, by simp⟩
  -- The ideal generated by `M` and `y`, provided it avoids the boolean combinations.
  let J : Set (Set ℕ) := {u | ∃ v ∈ M, u ⊆ v ∪ y}
  have hMJ : M ⊆ J := fun v hv => ⟨v, hv, Set.subset_union_left⟩
  have hJS : J ∈ S := by
    refine ⟨⟨⟨∅, hMS.1.1, by simp⟩, ?_, ?_, ?_⟩, ?_⟩
    · rintro ⟨v, hv, hsub⟩
      have hdiff : (Set.univ \ y) ∈ M := by
        apply mem_of_subset_of_mem hMS.1 hv
        intro n hn
        have hn' : n ∈ v ∪ y := hsub (Set.mem_univ n)
        rcases hn' with hn' | hn'
        · exact hn'
        · exact absurd hn' hn.2
      exact (hcon Set.univ hunivbc).2 hdiff
    · rintro _ ⟨v1, h1, s1⟩ _ ⟨v2, h2, s2⟩
      refine ⟨v1 ∪ v2, hMS.1.2.2.1 v1 h1 v2 h2, ?_⟩
      intro n hn
      rcases hn with hn | hn
      · rcases s1 hn with h | h
        · exact Or.inl (Or.inl h)
        · exact Or.inr h
      · rcases s2 hn with h | h
        · exact Or.inl (Or.inr h)
        · exact Or.inr h
    · rintro x z (⟨v, hv, s⟩ | ⟨v, hv, s⟩)
      · exact ⟨v, hv, fun n hn => s (Set.inter_subset_left hn)⟩
      · exact ⟨v, hv, fun n hn => s (Set.inter_subset_right hn)⟩
    · refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
      obtain ⟨⟨v, hv, hsub⟩, hxbc⟩ := hx
      have hdiff : x \ y ∈ M := by
        apply mem_of_subset_of_mem hMS.1 hv
        intro n hn
        rcases hsub hn.1 with h | h
        · exact h
        · exact absurd h hn.2
      exact (hcon x hxbc).2 hdiff
  have hJM : J ⊆ M := hMmax.2 hJS hMJ
  have hyJ : y ∈ J := ⟨∅, hMS.1.1, by simp⟩
  have hyM : y ∈ M := hJM hyJ
  have hfinal := (hcon Set.univ hunivbc).1
  rw [Set.univ_inter] at hfinal
  exact hfinal hyM

end Halbeisen
