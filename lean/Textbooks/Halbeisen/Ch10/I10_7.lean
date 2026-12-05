/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10
import Halbeisen.Ch10.I10_4
import Halbeisen.Ch10.I10_6

/-!
# Halbeisen 10.7: a Baire superset of a family of infinite sets

Item 10.7 says that every family `A` of infinite subsets of `ω` is contained in a set `C` of infinite
subsets of `ω` that has the Baire property in the Ellentuck topology, and that every subset of `C` outside
`A` which has the Baire property is meagre. The proof names the set explicitly: `C` is `A` together with
the infinite sets outside the union `M` of the basic open sets in which `A` is meagre. The item therefore
states that named set `baireSupersetOf A` (a construction of the proof, marked as a local definition) and
the properties claimed for it, and then the existence statement derived from them. The standing hypothesis
`A ⊆ [ω]^ω` is an explicit hypothesis, and the conclusion includes `C ⊆ [ω]^ω`, as the glossary's
convention for completely Ramsey predicates requires. The Ellentuck topology is the instance on
`EllentuckSpace`, and sets of subsets of `ω` enter it through `ellentuckSet`. The union `M` is Lemma
10.6's set and is `meagreUnion A` in the glossary. The proof takes the Baire property of `baireSupersetOf A`
from Lemma 10.6(c), and uses Theorem 10.4 (Baire property iff completely Ramsey, and completely Ramsey-null
iff nowhere dense iff meagre), which are imported from their files. For a Baire set `Z` inside
`baireSupersetOf A` outside `A`, the Ramsey dichotomy at each basic set shows that `Z` is completely
Ramsey-null: a basic set lying inside `Z` would lie outside `M` yet inside `M`, since `A` misses it. No part
of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen 10.7 (construction in the proof). For a family `A` of infinite subsets of `ω`, the family
`A` together with those infinite subsets of `ω` that lie outside the union `meagreUnion A` of the basic
open sets in which `A` is meagre. new. -/
def baireSupersetOf (A : Set (Set ℕ)) : Set (Set ℕ) :=
  A ∪ (infSubsets (univ : Set ℕ) \ meagreUnion A)

/-- Halbeisen 10.7. For a family `A` of infinite subsets of `ω`, the set `baireSupersetOf A` contains `A`,
consists of infinite subsets of `ω`, has the Baire property in the Ellentuck topology, and every subset of
it outside `A` that has the Baire property there is meagre there. -/
theorem baireSupersetOf_spec (A : Set (Set ℕ)) (hA : A ⊆ infSubsets (univ : Set ℕ)) :
    A ⊆ baireSupersetOf A ∧ baireSupersetOf A ⊆ infSubsets (univ : Set ℕ) ∧
      HasBaireProperty (ellentuckSet (baireSupersetOf A)) ∧
      ∀ Z : Set (Set ℕ), Z ⊆ baireSupersetOf A \ A → HasBaireProperty (ellentuckSet Z) →
        IsMeagreSet (ellentuckSet Z) := by
  have hsub : baireSupersetOf A ⊆ infSubsets (univ : Set ℕ) := by
    unfold baireSupersetOf
    exact union_subset hA sdiff_subset
  refine ⟨?_, hsub, hasBaireProperty_ellentuckSet_union_compl_meagreUnion A hA, ?_⟩
  · unfold baireSupersetOf
    exact subset_union_left
  intro Z hZ hZB
  have hZinf : Z ⊆ infSubsets (univ : Set ℕ) := hZ.trans (sdiff_subset.trans hsub)
  -- Theorem 10.4(c): a set with the Baire property is completely Ramsey
  have hR : IsCompletelyRamsey Z :=
    (hasBaireProperty_ellentuckSet_iff_isCompletelyRamsey Z hZinf).1 hZB
  -- every point of Z lies outside A and outside the union M of the meagre basic sets
  have hZM : ∀ z ∈ Z, z ∉ meagreUnion A := by
    intro z hz hM
    obtain ⟨hzU, hzA⟩ := hZ hz
    have hzU' : z ∈ A ∪ (infSubsets (univ : Set ℕ) \ meagreUnion A) := hzU
    rcases hzU' with h | ⟨-, hnM⟩
    · exact hzA h
    · exact hnM hM
  have hZA : ∀ z ∈ Z, z ∉ A := fun z hz => (hZ hz).2
  -- so Z is completely Ramsey-null: the second alternative of the Ramsey dichotomy is impossible
  have hNull : IsCompletelyRamseyNull Z := by
    intro s x hx
    obtain ⟨y, hy, hdich⟩ := hR s x hx
    rcases hdich with hsubZ | hempty
    · exfalso
      have hyinf : y.Infinite := ((mem_infSubsets_nat _ _).1 hy).2
      have hyB : IsBasicPair s y :=
        ⟨(mem_infSubsets_nat _ _).2 ⟨subset_univ y, hyinf⟩,
          fun a ha b hb => hx.2 a ha b (((mem_infSubsets_nat _ _).1 hy).1 hb)⟩
      -- the point `s ∪ y` lies in the basic set `[s, y]^ω`
      have hzmem : (s : Set ℕ) ∪ y ∈ basicOpen s y := by
        refine ⟨(mem_infSubsets_nat _ _).2 ⟨subset_univ _, ?_⟩, subset_union_left, subset_rfl⟩
        exact Set.Infinite.mono subset_union_right hyinf
      -- A misses `[s, y]^ω`, so A is meagre inside it, so `[s, y]^ω` lies in M
      have hdisj : A ∩ basicOpen s y = ∅ := by
        rw [eq_empty_iff_forall_notMem]
        rintro w ⟨hwA, hwB⟩
        exact hZA w (hsubZ hwB) hwA
      have hmeagre : IsMeagreIn A s y := by
        unfold IsMeagreIn
        rw [hdisj]
        have hE : ellentuckSet (∅ : Set (Set ℕ)) = ∅ := by
          ext w
          simp [ellentuckSet]
        rw [hE]
        exact ⟨∅, by simp, by simp, by simp⟩
      have hBasic : basicOpen s y ⊆ meagreUnion A := fun w hw =>
        Set.mem_sUnion.2 ⟨basicOpen s y, ⟨s, y, hyB, hmeagre, rfl⟩, hw⟩
      exact hZM _ (hsubZ hzmem) (hBasic hzmem)
    · exact ⟨y, hy, hempty⟩
  -- Theorem 10.4(a) and (b): a completely Ramsey-null set is nowhere dense, hence meagre
  have hND : IsNowhereDenseSet (ellentuckSet Z) :=
    (isNowhereDenseSet_ellentuckSet_iff_isCompletelyRamseyNull Z hZinf).2 hNull
  exact (isMeagreSet_ellentuckSet_iff_isNowhereDenseSet Z hZinf).2 hND

/-- Halbeisen 10.7 (existence). For every family `A` of infinite subsets of `ω` there is a set `C` of
infinite subsets of `ω` containing `A` which has the Baire property in the Ellentuck topology, and whose
subsets outside `A` that have the Baire property there are meagre there. This is derived from the named
set `baireSupersetOf A`. -/
theorem exists_superset_baireProperty_of_subset (A : Set (Set ℕ)) (hA : A ⊆ infSubsets (univ : Set ℕ)) :
    ∃ C : Set (Set ℕ), A ⊆ C ∧ C ⊆ infSubsets (univ : Set ℕ) ∧ HasBaireProperty (ellentuckSet C) ∧
      ∀ Z : Set (Set ℕ), Z ⊆ C \ A → HasBaireProperty (ellentuckSet Z) →
        IsMeagreSet (ellentuckSet Z) := by
  obtain ⟨h1, h2, h3, h4⟩ := baireSupersetOf_spec A hA
  exact ⟨baireSupersetOf A, h1, h2, h3, h4⟩

end Halbeisen
