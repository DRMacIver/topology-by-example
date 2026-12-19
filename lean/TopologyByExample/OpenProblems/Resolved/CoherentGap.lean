/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.OmegaOne

/-!
# A gap from coherent finite-to-one functions

On each countable initial segment of ω₁, split its product with ℕ into the graph of
the coherent function and the rest. Coherence makes the intersections of opposite
parts finite even when taken at different stages. A set meeting every off-graph part
in a finite set has finite horizontal sections, so it lives on countably many levels.
Its complement must therefore meet some graph in infinitely many points.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.FrechetGap

open OmegaOne

/-- The common domain of the gap. -/
abbrev D := OmegaOne × ℕ

/-- The graph below the ordinal a. -/
def A (a : OmegaOne) : Set D := {d | d.1 < a ∧ d.2 = coherentSeq a d.1}

/-- The complement of the graph in that initial segment. -/
def B (a : OmegaOne) : Set D := {d | d.1 < a ∧ d.2 ≠ coherentSeq a d.1}

/-- The graphs and off-graph sets are orthogonal. -/
theorem cross (a b : OmegaOne) : (A a ∩ B b).Finite := by
  let e (i : OmegaOne) : D := (i, coherentSeq a i)
  rcases lt_trichotomy a b with h | rfl | h
  · apply ((finite_coherentSeq_ne h).image e).subset
    rintro ⟨i, n⟩ ⟨⟨hi, he⟩, _, hn⟩
    change n = coherentSeq a i at he
    subst n
    exact ⟨i, ⟨hi, Ne.symm hn⟩, rfl⟩
  · apply (finite_empty (α := D)).subset
    exact fun _ h ↦ (h.2.2 h.1.2).elim
  · apply ((finite_coherentSeq_ne h).image e).subset
    rintro ⟨i, n⟩ ⟨⟨_, he⟩, hi, hn⟩
    change n = coherentSeq a i at he
    subst n
    exact ⟨i, ⟨hi, hn⟩, rfl⟩

/-- Each countable set lies in a single stage. -/
theorem cover (C : Set D) (h : C.Countable) : ∃ a : OmegaOne, C ⊆ A a ∪ B a := by
  obtain ⟨b, hb⟩ := bddAbove_of_countable (h.image Prod.fst)
  obtain ⟨a, ha⟩ := exists_gt b
  refine ⟨a, fun d hd ↦ ?_⟩
  have he := lt_of_le_of_lt (hb (mem_image_of_mem Prod.fst hd)) ha
  exact (eq_or_ne d.2 (coherentSeq a d.1)).imp (fun h ↦ ⟨he, h⟩) (fun h ↦ ⟨he, h⟩)

private theorem finite_of_segments (S : Set OmegaOne)
    (h : ∀ a, (S ∩ Iio a).Finite) : S.Finite := by
  by_contra hs
  obtain ⟨T, ht, hc, hi⟩ := Set.Infinite.exists_subset_countable_infinite hs
  obtain ⟨b, hb⟩ := bddAbove_of_countable hc
  obtain ⟨a, ha⟩ := exists_gt b
  exact hi ((h a).subset fun _ hi ↦ ⟨ht hi, lt_of_le_of_lt (hb hi) ha⟩)

/-- No two sets orthogonal to the opposite sides of the gap cover the domain. -/
theorem gap (S T : Set D) (hs : ∀ a, (B a ∩ S).Finite) (ht : ∀ a, (A a ∩ T).Finite) :
    ∃ d, d ∉ S ∧ d ∉ T := by
  let row (n : ℕ) := {i : OmegaOne | (i, n) ∈ S}
  have hr (n : ℕ) : (row n).Finite := by
    apply finite_of_segments
    intro a
    apply ((finite_coherentSeq_le a n).union ((hs a).image Prod.fst)).subset
    rintro i ⟨hi, ha⟩
    rcases eq_or_ne n (coherentSeq a i) with he | he
    · exact Or.inl ⟨ha, he.ge⟩
    · exact Or.inr ⟨(i, n), ⟨⟨ha, he⟩, hi⟩, rfl⟩
  let P := ⋃ n, row n
  have hp : P.Countable := countable_iUnion fun n ↦ (hr n).countable
  by_contra! h
  have hf : Pᶜ.Finite := by
    apply finite_of_segments
    intro a
    apply ((ht a).image Prod.fst).subset
    rintro i ⟨hi, ha⟩
    refine ⟨(i, coherentSeq a i), ⟨⟨ha, rfl⟩, h _ ?_⟩, rfl⟩
    exact fun he ↦ hi (mem_iUnion.mpr ⟨coherentSeq a i, he⟩)
  exact not_countable_univ (α := OmegaOne) (by simpa using hp.union hf.countable)

end TopologyByExample.OpenProblems.Resolved.FrechetGap
