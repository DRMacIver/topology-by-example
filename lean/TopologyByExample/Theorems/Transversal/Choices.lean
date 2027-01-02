/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Basic
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Transversals and thinning obstructions

A selection on an infinite set of indices is parametrised by an injection.
In particular, its domain can depend on the thinning.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] {x : X} {s : ℕ → Set X}

/-- Meeting all rows by a convergent set is equivalent to choosing a
convergent full transversal. -/
theorem full_transversal_iff :
    univ ∈ rowIdeal .hit x s ↔
      ∃ a : ℕ → X, (∀ i, a i ∈ s i) ∧ Converges x (range a) := by
  constructor
  · rintro ⟨A, ha, ht⟩
    choose a hm hu using fun i ↦ show (s i ∩ A).Nonempty from ht i (mem_univ i)
    exact ⟨a, hm, ha.subset (range_subset_iff.mpr hu)⟩
  rintro ⟨a, hm, ha⟩
  exact ⟨_, ha, fun i _ ↦ ⟨_, hm i, mem_range_self i⟩⟩

/-- Meeting infinitely many rows by a convergent set amounts to choosing
a convergent infinite partial transversal. -/
theorem partial_transversal_iff :
    (∃ A, Converges x A ∧ Captures s A .four) ↔
      ∃ (j : ℕ → ℕ) (a : ℕ → X), Injective j ∧ (∀ i, a i ∈ s (j i)) ∧
        Converges x (range a) := by
  constructor
  · rintro ⟨A, ha, ht⟩
    simp only [Captures] at ht
    let e := ht.natEmbedding _
    choose a hm hu using fun i ↦ show (s (e i) ∩ A).Nonempty from (e i).property
    exact ⟨fun i ↦ e i, a, Subtype.val_injective.comp e.injective, hm,
      ha.subset (range_subset_iff.mpr hu)⟩
  rintro ⟨j, a, hj, hm, ha⟩
  refine ⟨_, ha, (infinite_range_of_injective hj).mono ?_⟩
  rintro _ ⟨i, rfl⟩
  exact ⟨_, hm i, mem_range_self i⟩

/-- The dichotomy with a full selector written out. -/
theorem fullAt_iff :
    FullAt x ↔ ∀ s, Rows x s → Pairwise (Disjoint on s) →
      (∃ A, Converges x A ∧ Captures s A .half) ∨
        ∃ t : ℕ → Set X, (∀ i, t i ⊆ s i) ∧ (∀ i, (t i).Infinite) ∧
          ¬ ∃ a : ℕ → X, (∀ i, a i ∈ t i) ∧ Converges x (range a) := by
  simp only [FullAt, ← full_transversal_iff]
  constructor
  · intro h s hs hd
    by_cases hc : ∃ A, Converges x A ∧ Captures s A .half
    · exact .inl hc
    have hn := mt (h s hs hd) hc
    push Not at hn
    exact .inr hn
  intro h s hs hd ht
  rcases h s hs hd with hc | ⟨t, hsub, hi, hn⟩
  · exact hc
  exact (hn (ht _ hsub hi)).elim

/-- The dichotomy with an infinite partial selector written out. -/
theorem partialAt_iff :
    PartialAt x ↔ ∀ s, Rows x s → Pairwise (Disjoint on s) →
      (∃ A, Converges x A ∧ Captures s A .three) ∨
        ∃ t : ℕ → Set X, (∀ i, t i ⊆ s i) ∧ (∀ i, (t i).Infinite) ∧
          ¬ ∃ (j : ℕ → ℕ) (a : ℕ → X), Injective j ∧ (∀ i, a i ∈ t (j i)) ∧
            Converges x (range a) := by
  simp only [PartialAt, ← partial_transversal_iff]
  constructor
  · intro h s hs hd
    by_cases hc : ∃ A, Converges x A ∧ Captures s A .three
    · exact .inl hc
    have hn := mt (h s hs hd) hc
    simp only [not_forall] at hn
    obtain ⟨t, hsub, hi, hn⟩ := hn
    exact .inr ⟨t, hsub, hi, hn⟩
  intro h s hs hd ht
  rcases h s hs hd with hc | ⟨t, hsub, hi, hn⟩
  · exact hc
  exact (hn (ht _ hsub hi)).elim

end TopologyByExample.Alpha
