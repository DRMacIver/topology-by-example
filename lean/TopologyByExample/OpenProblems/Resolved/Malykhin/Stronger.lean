/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Malykhin.Principle
public import Mathlib.Data.Set.Finite.Lattice

/-!
# Index tests and countable families of extraction rows

For a cover of a positive set by members of an ideal, use tests of cover
indices. In the extraction clause allow a countable family of rows. Both
changes weaken the requirements on an obstruction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.FrechetGroups

/-- An obstruction using tests of indices and countable families of rows. -/
structure StrongObstruction (I D C : Set (Set ℕ)) (f : ℕ → ℕ → ℕ) : Prop where
  proper : Set.univ ∉ I
  small : ∀ X : Set ℕ, X.Finite → X ∈ I
  lower : ∀ X ∈ I, ∀ Y : Set ℕ, Y ⊆ X → Y ∈ I
  union : ∀ X ∈ I, ∀ Y ∈ I, X ∪ Y ∈ I
  tests : ∀ X : Set ℕ, X ∉ I → ∀ F : ℕ → Set ℕ, (∀ j, F j ∈ I) → X ⊆ ⋃ j, F j →
    ∃ Z : ℕ → Set ℕ, (∀ i, (Z i).Infinite) ∧
      ∀ Y ∈ I, ∃ i, (Z i \ {j | ∃ k ∈ X \ Y, k ∈ F j}).Finite
  split : ∀ X : ℕ → Set ℕ, ∃ d ∈ D, ∀ i, X i ∉ I → X i ∩ d ∉ I
  cover : ∀ R : ℕ → ℕ → ℕ → Prop, (∀ i a b, R i a b ∨ R i a (f a b)) →
    ∃ c ∈ C, ∀ i m : ℕ, {a | ∃ b ∈ c, m < b ∧ R i a b} ∉ I
  orthogonal : ∀ c ∈ C, ∀ d ∈ D, (c ∩ d).Finite
  extract : ∀ A : Set ℕ, (∃ d ∈ D, ∀ a ∈ A, ∀ b, b ∈ d ∨ f a b ∈ d) ∨
    ∃ E : ℕ → Set ℕ, (∀ i, E i ⊆ A ∧ (E i).Infinite) ∧ ∀ d ∈ D, ∃ i, (E i ∩ d).Finite

/-- The stronger ideal dichotomy used for groups of sequential order at most two. -/
def StrongDichotomy : Prop :=
  ∀ (I D C : Set (Set ℕ)) (f : ℕ → ℕ → ℕ), ¬ StrongObstruction I D C f

/-- Map a test to its covering indices, and repeat a single extraction row. -/
theorem Obstruction.strong {I D C : Set (Set ℕ)} {f : ℕ → ℕ → ℕ}
    (h : Obstruction I D C f) : StrongObstruction I D C f where
  proper := h.proper
  small := h.small
  lower := h.lower
  union := h.union
  tests X hx F hf hs := by
    obtain ⟨E, he, ht⟩ := h.tests X hx F hf
    choose! j hj using fun k (hk : k ∈ X) ↦ mem_iUnion.mp (hs hk)
    refine ⟨fun i ↦ j '' E i, fun i hi ↦ ?_, fun Y hy ↦ ?_⟩
    · refine (he i).1 ((hi.biUnion (fun l _ ↦ (he i).2.2 l)).subset ?_)
      intro k hk
      exact mem_biUnion (mem_image_of_mem j hk) ⟨hk, hj k ((he i).2.1 hk)⟩
    · obtain ⟨i, hi⟩ := ht Y hy
      refine ⟨i, (hi.image j).subset ?_⟩
      rintro _ ⟨⟨k, hk, rfl⟩, hn⟩
      have hkx := (he i).2.1 hk
      exact ⟨k, ⟨hk, Classical.byContradiction fun hky ↦ hn ⟨k, ⟨hkx, hky⟩, hj k hkx⟩⟩, rfl⟩
  split := h.split
  cover := h.cover
  orthogonal := h.orthogonal
  extract A := by
    rcases h.extract A with hd | ⟨c, hc, hi⟩
    · exact .inl hd
    · exact .inr ⟨fun _ ↦ c ∩ A, fun _ ↦ ⟨inter_subset_right, hi⟩, fun d hd ↦
        ⟨0, (h.orthogonal c hc d hd).subset fun _ h ↦ ⟨h.1.1, h.2⟩⟩⟩

theorem StrongDichotomy.dichotomy (h : StrongDichotomy) : Dichotomy :=
  fun I D C f ho ↦ h I D C f ho.strong

end TopologyByExample.OpenProblems.Resolved.FrechetGroups
