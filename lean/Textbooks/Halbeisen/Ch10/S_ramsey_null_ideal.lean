/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10

/-!
# Halbeisen 10.S.ramsey_null_ideal: the ideal of completely Ramsey-null sets

This item says that the family of completely Ramsey-null subsets of `[ω]^ω`, the glossary's `ramseyNullIdeal`,
is an ideal. The book's own gloss of "ideal" here is closure under subsets and under finite unions, and the
statement takes exactly those two closure properties, with no further clause (no requirement on the empty
family, and no properness). The finite unions are the unions `C 0 ∪ … ∪ C n` of `n + 1` members, for
`n : ℕ`.

The glossary has no notion of an ideal on a family of sets, so the closure clauses are written out inline.

The subset clause is inherited from the nullness witness for the larger family: the witness for `C` works for
every subfamily. For finite unions, the witnesses are found one member at a time. Each step shrinks the infinite
set `y` so that the basic open set over the finite part avoids the next member, and shrinking preserves the
avoidance already obtained, since basic open sets grow with their second argument.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Enlarging the infinite set in a basic open set enlarges the basic open set. -/
private lemma ramseyNull_basicOpen_mono_aux {s : Finset ℕ} {y y' : Set ℕ} (h : y' ⊆ y) :
    basicOpen s y' ⊆ basicOpen s y := by
  rintro z ⟨hz, hsz, hzs⟩
  have hsub : (s : Set ℕ) ∪ y' ⊆ (s : Set ℕ) ∪ y := by
    intro w hw
    rcases hw with hw | hw
    · exact Or.inl hw
    · exact Or.inr (h hw)
  exact ⟨hz, hsz, hzs.trans hsub⟩

/-- Given finitely many completely Ramsey-null families, one infinite subset of `x` (with the same finite part
`s`) makes every basic open set over it miss all of them. The induction peels off the first family, shrinks
to a witness for the rest, then shrinks further to a witness for the first family. -/
private lemma ramseyNull_avoid_all_aux (n : ℕ) :
    ∀ (Cs : Fin n → Set (Set ℕ)), (∀ i, IsCompletelyRamseyNull (Cs i)) →
      ∀ (s : Finset ℕ) (x : Set ℕ), IsBasicPair s x →
        ∃ y ∈ infSubsets x, ∀ i, basicOpen s y ∩ Cs i = ∅ := by
  induction n with
  | zero =>
    intro Cs _ s x hx
    obtain ⟨hxu, _⟩ := hx
    refine ⟨x, (mem_infSubsets_nat _ _).2 ⟨subset_rfl, ((mem_infSubsets_nat _ _).1 hxu).2⟩,
      fun i => i.elim0⟩
  | succ n ih =>
    intro Cs hC s x hx
    obtain ⟨hxu, hxlt⟩ := hx
    obtain ⟨y₀, hy₀, hav₀⟩ :=
      ih (fun i => Cs i.succ) (fun i => hC i.succ) s x ⟨hxu, hxlt⟩
    obtain ⟨hy₀x, hy₀inf⟩ := (mem_infSubsets_nat _ _).1 hy₀
    have hpair : IsBasicPair s y₀ :=
      ⟨(mem_infSubsets_nat _ _).2 ⟨hy₀x.trans (subset_univ x), hy₀inf⟩,
        fun a ha b hb => hxlt a ha b (hy₀x hb)⟩
    obtain ⟨y₁, hy₁, hav₁⟩ := hC 0 s y₀ hpair
    have hy₁sub : y₁ ⊆ y₀ := ((mem_infSubsets_nat _ _).1 hy₁).1
    have hy₁x : y₁ ∈ infSubsets x :=
      (mem_infSubsets_nat _ _).2 ⟨hy₁sub.trans hy₀x, ((mem_infSubsets_nat _ _).1 hy₁).2⟩
    refine ⟨y₁, hy₁x, ?_⟩
    intro i
    refine Fin.cases ?_ (fun j => ?_) i
    · exact hav₁
    · apply Set.subset_empty_iff.1
      calc basicOpen s y₁ ∩ Cs j.succ ⊆ basicOpen s y₀ ∩ Cs j.succ :=
            fun z hz => ⟨ramseyNull_basicOpen_mono_aux hy₁sub hz.1, hz.2⟩
        _ = ∅ := hav₀ j

/-- Halbeisen 10.S.ramsey_null_ideal. The completely Ramsey-null sets are closed under passing to subsets and
under finite unions, so they form an ideal. -/
theorem ramseyNullIdeal_isIdeal :
    (∀ C ∈ ramseyNullIdeal, ∀ C' : Set (Set ℕ), C' ⊆ C → C' ∈ ramseyNullIdeal) ∧
    (∀ (n : ℕ) (Cs : Fin (n + 1) → Set (Set ℕ)),
      (∀ i, Cs i ∈ ramseyNullIdeal) → (⋃ i, Cs i) ∈ ramseyNullIdeal) := by
  refine ⟨fun C hC C' hC'sub => ?_, fun n Cs hCs => ?_⟩
  · rw [mem_ramseyNullIdeal] at hC ⊢
    obtain ⟨hCsub, hCnull⟩ := hC
    refine ⟨hC'sub.trans hCsub, fun s x hx => ?_⟩
    obtain ⟨y, hy, hempty⟩ := hCnull s x hx
    refine ⟨y, hy, Set.subset_empty_iff.1 ?_⟩
    intro z hz
    have h2 : z ∈ basicOpen s y ∩ C := ⟨hz.1, hC'sub hz.2⟩
    rw [hempty] at h2
    exact h2
  · have hCs' : ∀ i, Cs i ⊆ infSubsets (univ : Set ℕ) ∧ IsCompletelyRamseyNull (Cs i) :=
      fun i => mem_ramseyNullIdeal.1 (hCs i)
    rw [mem_ramseyNullIdeal]
    refine ⟨iUnion_subset fun i => (hCs' i).1, fun s x hx => ?_⟩
    obtain ⟨y, hy, hav⟩ := ramseyNull_avoid_all_aux (n + 1) Cs (fun i => (hCs' i).2) s x hx
    refine ⟨y, hy, Set.subset_empty_iff.1 ?_⟩
    intro z hz
    obtain ⟨hzB, hzU⟩ := hz
    obtain ⟨i, hi⟩ := mem_iUnion.1 hzU
    have h2 : z ∈ basicOpen s y ∩ Cs i := ⟨hzB, hi⟩
    rw [hav i] at h2
    exact h2

end Halbeisen
