/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0221.Basic
public import Mathlib.Order.Bounds.Basic
public import Mathlib.Order.Directed
public import Mathlib.Order.SuccPred.Archimedean
public import Mathlib.Order.SuccPred.Nat

/-!
# Directed sets of the core poset `B`

A directed subset of `B` without a greatest element lies in the numeric part, or in the word
part, of a single copy, and is unbounded there; its only upper bound is the top of that copy.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0221

open Set

namespace BElt

/-- A directed set containing a top has that top as its greatest element. -/
theorem le_top_of_mem {D : Set BElt} (hD : DirectedOn (· ≤ ·) D) {m n : ℕ} (ht : top m n ∈ D)
    {d : BElt} (hd : d ∈ D) : d ≤ top m n := by
  obtain ⟨e, he, h1, h2⟩ := hD _ ht _ hd
  rwa [eq_of_top_le h1] at h2

/-- The structure of a directed subset of `B` without a greatest element. -/
theorem classify {D : Set BElt} (hD : DirectedOn (· ≤ ·) D) (hne : D.Nonempty)
    (hng : ∀ g ∈ D, ∃ d ∈ D, ¬ d ≤ g) :
    ∃ m n a b, ((∀ d ∈ D, ∃ k, d = num m n a b k) ∧ ∀ K, ∃ k, K ≤ k ∧ num m n a b k ∈ D) ∨
      ((∀ d ∈ D, ∃ w, d = word m n a b w) ∧ ∀ L, ∃ w : Word, L ≤ w.len ∧ word m n a b w ∈ D) := by
  have notop : ∀ m n, top m n ∉ D := fun m n ht ↦ by
    obtain ⟨d, hd, hnd⟩ := hng _ ht
    exact hnd (le_top_of_mem hD ht hd)
  obtain ⟨d0, hd0⟩ := hne
  cases d0 with
  | top m n => exact absurd hd0 (notop m n)
  | num m n a b k0 =>
    have hall : ∀ d ∈ D, ∃ k, d = num m n a b k := by
      intro d hd
      obtain ⟨e, he, h1, h2⟩ := hD _ hd0 _ hd
      cases e with
      | top => exact absurd he (notop _ _)
      | word => exact absurd h1 not_num_le_word
      | num m' n' a' b' k' =>
        obtain ⟨rfl, rfl, rfl, rfl, -⟩ := h1
        cases d with
        | top => exact absurd h2 not_top_le_num
        | word => exact absurd h2 not_word_le_num
        | num m'' n'' a'' b'' k'' =>
          obtain ⟨rfl, rfl, rfl, rfl, -⟩ := h2
          exact ⟨k'', rfl⟩
    refine ⟨m, n, a, b, Or.inl ⟨hall, ?_⟩⟩
    by_contra hb
    push Not at hb
    obtain ⟨K, hK⟩ := hb
    have hbdd : BddAbove {k | num m n a b k ∈ D} := ⟨K, fun k hk ↦ by
      by_contra h
      exact hK k (by simp only [not_le] at h; omega) hk⟩
    obtain ⟨g, hg, hgmax⟩ := hbdd.exists_isGreatest_of_nonempty ⟨k0, hd0⟩
    obtain ⟨d, hd, hnd⟩ := hng _ hg
    obtain ⟨k, rfl⟩ := hall d hd
    exact hnd ⟨rfl, rfl, rfl, rfl, hgmax hd⟩
  | word m n a b w0 =>
    have hall : ∀ d ∈ D, ∃ w, d = word m n a b w := by
      intro d hd
      obtain ⟨e, he, h1, h2⟩ := hD _ hd0 _ hd
      cases e with
      | top => exact absurd he (notop _ _)
      | num => exact absurd h1 not_word_le_num
      | word m' n' a' b' w' =>
        obtain ⟨rfl, rfl, rfl, rfl, -⟩ := h1
        cases d with
        | top => exact absurd h2 not_top_le_word
        | num => exact absurd h2 not_num_le_word
        | word m'' n'' a'' b'' w'' =>
          obtain ⟨rfl, rfl, rfl, rfl, -⟩ := h2
          exact ⟨w'', rfl⟩
    refine ⟨m, n, a, b, Or.inr ⟨hall, ?_⟩⟩
    by_contra hb
    push Not at hb
    obtain ⟨L, hL⟩ := hb
    have hbdd : BddAbove {l | ∃ w : Word, w.len = l ∧ word m n a b w ∈ D} :=
      ⟨L, fun l ⟨w, hw, hwD⟩ ↦ by
        by_contra h
        exact hL w (by simp only [not_le] at h; omega) hwD⟩
    obtain ⟨g, ⟨wg, rfl, hwg⟩, hgmax⟩ := hbdd.exists_isGreatest_of_nonempty ⟨_, w0, rfl, hd0⟩
    obtain ⟨d, hd, hnd⟩ := hng _ hwg
    obtain ⟨e, he, h1, h2⟩ := hD _ hwg _ hd
    obtain ⟨we, rfl⟩ := hall e he
    obtain ⟨-, -, -, -, hpre⟩ := h1
    have heq := hpre.eq_of_len_le (hgmax ⟨we, rfl, he⟩)
    subst heq
    exact hnd h2

/-- The only upper bound of an unbounded set of numbers of a copy is the top of the copy. -/
theorem eq_top_of_upperBounds_num {D : Set BElt} {m n a b : ℕ}
    (hD : ∀ d ∈ D, ∃ k, d = num m n a b k) (hunb : ∀ K, ∃ k, K ≤ k ∧ num m n a b k ∈ D)
    {u : BElt} (hu : u ∈ upperBounds D) : u = top m n := by
  cases u with
  | num m' n' a' b' K =>
    obtain ⟨k, hk, hkD⟩ := hunb (K + 1)
    have := (hu hkD).2.2.2.2
    omega
  | word => obtain ⟨k, -, hkD⟩ := hunb 0; exact absurd (hu hkD) not_num_le_word
  | top m' n' =>
    obtain ⟨k1, -, hk1⟩ := hunb 0
    rcases hu hk1 with ⟨rfl, rfl⟩ | h1
    · rfl
    have key : ∃ k₀, ∀ k, NumReach m n a b k m' n' → k ≤ k₀ := by
      rcases h1 with ⟨hm, -, k'1, -, he1⟩ | ⟨s, hs, -, k'1, -, he1⟩
      · refine ⟨k'1, fun k hk ↦ ?_⟩
        rcases hk with ⟨-, -, k', hk', he⟩ | ⟨s', hs', -, -⟩
        · have := (code_inj (he1.symm.trans he)).2.2
          simp only [Prod.mk.injEq, and_true] at this
          omega
        · exact absurd (hm ▸ hs' ▸ lt_code a b s') (lt_irrefl _)
      · refine ⟨k'1, fun k hk ↦ ?_⟩
        rcases hk with ⟨hm, -, -⟩ | ⟨s', hs', -, k', hk', he⟩
        · exact absurd (hm ▸ hs ▸ lt_code a b s) (lt_irrefl _)
        · have hss := (code_inj (hs.symm.trans hs')).2.2
          subst hss
          have := (code_inj (he1.symm.trans he)).2.2
          simp only [Word.snoc, Prod.mk.injEq, List.append_cancel_left_eq, List.cons.injEq,
            and_true, true_and] at this
          omega
    obtain ⟨k₀, hk₀⟩ := key
    obtain ⟨k2, hk2, hk2D⟩ := hunb (k₀ + 1)
    rcases hu hk2D with ⟨rfl, rfl⟩ | h2
    · rfl
    · have := hk₀ k2 h2
      omega

/-- The only upper bound of a set of words of a copy of unbounded lengths is the top of the
copy. -/
theorem eq_top_of_upperBounds_word {D : Set BElt} {m n a b : ℕ}
    (hD : ∀ d ∈ D, ∃ w, d = word m n a b w)
    (hunb : ∀ L, ∃ w : Word, L ≤ w.len ∧ word m n a b w ∈ D)
    {u : BElt} (hu : u ∈ upperBounds D) : u = top m n := by
  cases u with
  | num => obtain ⟨w, -, hwD⟩ := hunb 0; exact absurd (hu hwD) not_word_le_num
  | word m' n' a' b' w' =>
    obtain ⟨w, hw, hwD⟩ := hunb (w'.len + 1)
    have := (hu hwD).2.2.2.2.len_le
    omega
  | top m' n' =>
    obtain ⟨w1, -, hw1⟩ := hunb 0
    rcases hu hw1 with ⟨rfl, rfl⟩ | ⟨-, -, w'1, -, he1⟩
    · rfl
    obtain ⟨w2, hw2, hw2D⟩ := hunb (w'1.len + 1)
    rcases hu hw2D with ⟨rfl, rfl⟩ | ⟨-, -, w', hw', he⟩
    · rfl
    · have := (code_inj (he1.symm.trans he)).2.2
      subst this
      have := hw'.len_le
      omega

/-- A directed subset of `B` without a greatest element lies below a single top, which is its
only upper bound. -/
theorem exists_top_of_noGreatest {D : Set BElt} (hD : DirectedOn (· ≤ ·) D) (hne : D.Nonempty)
    (hng : ∀ g ∈ D, ∃ d ∈ D, ¬ d ≤ g) :
    ∃ m n, top m n ∉ D ∧ (∀ d ∈ D, d ≤ top m n) ∧ ∀ u ∈ upperBounds D, u = top m n := by
  obtain ⟨m, n, a, b, ⟨hall, hunb⟩ | ⟨hall, hunb⟩⟩ := classify hD hne hng
  · refine ⟨m, n, fun h ↦ ?_, fun d hd ↦ ?_, fun u hu ↦ eq_top_of_upperBounds_num hall hunb hu⟩
    · obtain ⟨k, hk⟩ := hall _ h; cases hk
    · obtain ⟨k, rfl⟩ := hall d hd; exact Or.inl ⟨rfl, rfl⟩
  · refine ⟨m, n, fun h ↦ ?_, fun d hd ↦ ?_, fun u hu ↦ eq_top_of_upperBounds_word hall hunb hu⟩
    · obtain ⟨k, hk⟩ := hall _ h; cases hk
    · obtain ⟨k, rfl⟩ := hall d hd; exact Or.inl ⟨rfl, rfl⟩

/-- A directed set whose least upper bound is not in it has a top as its least upper bound,
and no greatest element. -/
theorem noGreatest_of_isLUB {D : Set BElt} {x : BElt} (hx : IsLUB D x) (hxD : x ∉ D) :
    ∀ g ∈ D, ∃ d ∈ D, ¬ d ≤ g := by
  intro g hg
  by_contra h
  push Not at h
  exact hxD (le_antisymm (hx.2 h) (hx.1 hg) ▸ hg)

/-- The least upper bound of a directed set without a greatest element is a top outside it. -/
theorem isLUB_top_of_noGreatest {D : Set BElt} (hD : DirectedOn (· ≤ ·) D) (hne : D.Nonempty)
    (hng : ∀ g ∈ D, ∃ d ∈ D, ¬ d ≤ g) {x : BElt} (hx : IsLUB D x) :
    ∃ m n, x = top m n ∧ top m n ∉ D := by
  obtain ⟨m, n, hnot, hle, hub⟩ := exists_top_of_noGreatest hD hne hng
  exact ⟨m, n, hub x hx.1, hnot⟩

end BElt

end TopologyByExample.OpenProblems.Solutions.TbeOp0221
