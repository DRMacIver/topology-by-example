/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Data.List.Infix
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Logic.Equiv.List
public import Mathlib.Order.Basic
public import Mathlib.Order.Bounds.Basic
public import Mathlib.Order.Directed
public import Mathlib.Order.Preorder.Finite
public import Mathlib.Order.SuccPred.Archimedean
public import Mathlib.Order.SuccPred.Nat

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TbeOp0221`

Consolidated from 3 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0221/Basic.lean
section _Consolidated_001

/-!
# The core poset `B` of the Miao–Xi–Jia–Li–Zhao construction

This file defines the poset `B` underlying the two sober dcpos of Miao, Xi, Jia, Li and Zhao
whose product has a non-sober Scott topology. Its maximal elements are the *tops* `top m n`
(`n` is the *level*). Below each top `top m n` sit copies, indexed by pairs `(a, b)`, of the
disjoint union of the chain `ℕ` and the forest of nonempty words over `ℕ`. Besides the order
inside a copy, a copy element lies below its own top and below the tops of its *reach*:

* the word `w` of the copy `(a, a', a, b)` lies below `top (code a b w') (n + 1)` for `w ≼ w'`;
* the number `k` of the copy at `top b n` for the pair `(a, b)` lies below
  `top (code a b [k']) (n + 1)` for `k ≤ k'`;
* the number `k` of the copy at `top (code a b s) n` for the pair `(a, b)` lies below
  `top (code a b (s ++ [k'])) n` for `k ≤ k'`.

Here `code a b` is an injection of the nonempty words into a set of naturals larger than `b`,
with disjoint ranges for distinct pairs.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0221

/-- Nonempty words over `ℕ`: the pair `(k, l)` stands for the word `k :: l`. -/
abbrev Word : Type := ℕ × List ℕ

namespace Word

/-- The list of letters of a nonempty word. -/
def toList (w : Word) : List ℕ := w.1 :: w.2

/-- The prefix order on nonempty words. -/
def Pre (v w : Word) : Prop := v.toList <+: w.toList

/-- Appending one letter to a word. -/
def snoc (s : Word) (k : ℕ) : Word := (s.1, s.2 ++ [k])

/-- The length of a word, minus one. -/
def len (w : Word) : ℕ := w.2.length

/-- A word is determined by its list of letters. -/
theorem toList_injective : Function.Injective toList := by
  rintro ⟨a, l⟩ ⟨b, l'⟩ h
  simp only [toList, List.cons.injEq] at h
  rw [h.1, h.2]

/-- Every word is a prefix of itself. -/
theorem Pre.refl (w : Word) : w.Pre w := List.prefix_refl _

/-- The prefix relation is transitive. -/
theorem Pre.trans {u v w : Word} (h₁ : u.Pre v) (h₂ : v.Pre w) : u.Pre w :=
  List.IsPrefix.trans h₁ h₂

/-- The prefix relation is antisymmetric. -/
theorem Pre.antisymm {v w : Word} (h₁ : v.Pre w) (h₂ : w.Pre v) : v = w :=
  toList_injective (List.IsPrefix.eq_of_length h₁ (le_antisymm h₁.length_le h₂.length_le))

/-- A prefix is no longer than the word. -/
theorem Pre.len_le {v w : Word} (h : v.Pre w) : v.len ≤ w.len := by
  have := h.length_le
  simpa [toList, len] using this

/-- A prefix at least as long as the word is the word. -/
theorem Pre.eq_of_len_le {v w : Word} (h : v.Pre w) (hl : w.len ≤ v.len) : v = w := by
  have h1 := h.length_le
  have h2 : w.toList.length ≤ v.toList.length := by simpa [toList, len] using hl
  exact toList_injective (List.IsPrefix.eq_of_length h (le_antisymm h1 h2))

/-- Appending a letter increases the length by one. -/
theorem len_snoc (s : Word) (k : ℕ) : (s.snoc k).len = s.len + 1 := by
  simp [snoc, len]

/-- A word is a prefix of each of its one-letter extensions. -/
theorem pre_snoc (s : Word) (k : ℕ) : s.Pre (s.snoc k) := by
  simp [Pre, snoc, toList]

/-- Two prefixes of a common word are comparable. -/
theorem Pre.total_of_pre {u v w : Word} (hu : u.Pre w) (hv : v.Pre w) : u.Pre v ∨ v.Pre u := by
  rcases le_total u.toList.length v.toList.length with h | h
  · exact Or.inl (List.prefix_of_prefix_length_le hu hv h)
  · exact Or.inr (List.prefix_of_prefix_length_le hv hu h)

/-- If two one-letter extensions of `s` extend `v`, and the letters differ, then `v` is a
prefix of `s`. -/
theorem pre_of_pre_snoc_snoc {s v : Word} {k₁ k₂ : ℕ} (hk : k₁ ≠ k₂) (h₁ : v.Pre (s.snoc k₁))
    (h₂ : v.Pre (s.snoc k₂)) : v.Pre s := by
  by_contra hvs
  have hl : v.len = s.len + 1 := by
    rcases Pre.total_of_pre h₁ (pre_snoc s k₁) with h | h
    · exact absurd h hvs
    · have a1 := h.len_le
      have a2 := h₁.len_le
      rw [len_snoc] at a2
      rcases Nat.lt_or_ge s.len v.len with h3 | h3
      · omega
      · exact absurd (h.eq_of_len_le h3 ▸ Pre.refl s) hvs
  have e₁ := h₁.eq_of_len_le (by rw [len_snoc]; omega)
  have e₂ := h₂.eq_of_len_le (by rw [len_snoc]; omega)
  have h3 : s.snoc k₁ = s.snoc k₂ := e₁.symm.trans e₂
  simp only [snoc, Prod.mk.injEq, List.append_cancel_left_eq, List.cons.injEq, and_true,
    true_and] at h3
  exact hk h3

/-- A one-letter word extends `v` only if it equals `v`. -/
theorem eq_of_pre_single {v : Word} {k : ℕ} (h : v.Pre (k, [])) : v = (k, []) :=
  h.eq_of_len_le (by simp [len])

end Word

/-- The block codes: `code a b` injects the nonempty words into naturals larger than `b`, with
disjoint ranges for distinct pairs `(a, b)`. -/
def code (a b : ℕ) (w : Word) : ℕ := Nat.pair (Nat.pair a b) (Encodable.encode w + 1)

/-- The coding of blocks and words is injective. -/
theorem code_inj {a b a' b' : ℕ} {w w' : Word} (h : code a b w = code a' b' w') :
    a = a' ∧ b = b' ∧ w = w' := by
  simp only [code, Nat.pair_eq_pair, Nat.add_right_cancel_iff] at h
  exact ⟨h.1.1, h.1.2, Encodable.encode_injective h.2⟩

/-- A code exceeds the second index of its block. -/
theorem lt_code (a b : ℕ) (w : Word) : b < code a b w := by
  have h1 : b ≤ Nat.pair a b := Nat.right_le_pair a b
  have h2 : Nat.pair (Nat.pair a b) 0 < code a b w :=
    Nat.pair_lt_pair_right _ (Nat.succ_pos _)
  have h3 : Nat.pair a b ≤ Nat.pair (Nat.pair a b) 0 := Nat.left_le_pair _ _
  omega

/-- The elements of the core poset `B`. -/
inductive BElt : Type
  /-- The top `(m, n, ⊤)`; `n` is its level. -/
  | top (m n : ℕ)
  /-- The number `k` in the copy, for the pair `(a, b)`, below `top m n`. -/
  | num (m n a b k : ℕ)
  /-- The word `w` in the copy, for the pair `(a, b)`, below `top m n`. -/
  | word (m n a b : ℕ) (w : Word)

/-- The reach of a number of a copy: the extra tops above `num m n a b k`. -/
def NumReach (m n a b k m' n' : ℕ) : Prop :=
  (m = b ∧ n' = n + 1 ∧ ∃ k', k ≤ k' ∧ m' = code a b (k', [])) ∨
    (∃ s, m = code a b s ∧ n' = n ∧ ∃ k', k ≤ k' ∧ m' = code a b (s.snoc k'))

/-- The reach of a word of a copy: the extra tops above `word m n a b w`. -/
def WordReach (m n a b : ℕ) (w : Word) (m' n' : ℕ) : Prop :=
  m = a ∧ n' = n + 1 ∧ ∃ w', w.Pre w' ∧ m' = code a b w'

/-- Smaller numbers of a copy reach at least the same tops. -/
theorem NumReach.mono {m n a b k k₁ m' n' : ℕ} (hk : k ≤ k₁) (h : NumReach m n a b k₁ m' n') :
    NumReach m n a b k m' n' := by
  rcases h with ⟨h1, h2, k', hk', h3⟩ | ⟨s, h1, h2, k', hk', h3⟩
  · exact Or.inl ⟨h1, h2, k', hk.trans hk', h3⟩
  · exact Or.inr ⟨s, h1, h2, k', hk.trans hk', h3⟩

/-- Prefixes of a word of a copy reach at least the same tops. -/
theorem WordReach.mono {m n a b m' n' : ℕ} {w w₁ : Word} (hw : w.Pre w₁)
    (h : WordReach m n a b w₁ m' n') : WordReach m n a b w m' n' := by
  obtain ⟨h1, h2, w', hw', h3⟩ := h
  exact ⟨h1, h2, w', hw.trans hw', h3⟩

namespace BElt

/-- The order of `B`. -/
def le : BElt → BElt → Prop
  | top m n, top m' n' => m = m' ∧ n = n'
  | top _ _, _ => False
  | num m n a b k, num m' n' a' b' k' => m = m' ∧ n = n' ∧ a = a' ∧ b = b' ∧ k ≤ k'
  | num m n a b k, top m' n' => (m' = m ∧ n' = n) ∨ NumReach m n a b k m' n'
  | num .., word .. => False
  | word m n a b w, word m' n' a' b' w' => m = m' ∧ n = n' ∧ a = a' ∧ b = b' ∧ w.Pre w'
  | word m n a b w, top m' n' => (m' = m ∧ n' = n) ∨ WordReach m n a b w m' n'
  | word .., num .. => False

instance : LE BElt := ⟨le⟩

@[simp] theorem top_le_top {m n m' n' : ℕ} : top m n ≤ top m' n' ↔ m = m' ∧ n = n' := Iff.rfl
@[simp] theorem not_top_le_num {m n m' n' a b k : ℕ} : ¬ top m n ≤ num m' n' a b k := id
@[simp] theorem not_top_le_word {m n m' n' a b : ℕ} {w : Word} : ¬ top m n ≤ word m' n' a b w :=
  id
@[simp] theorem num_le_num {m n a b k m' n' a' b' k' : ℕ} :
    num m n a b k ≤ num m' n' a' b' k' ↔ m = m' ∧ n = n' ∧ a = a' ∧ b = b' ∧ k ≤ k' := Iff.rfl
@[simp] theorem num_le_top {m n a b k m' n' : ℕ} :
    num m n a b k ≤ top m' n' ↔ (m' = m ∧ n' = n) ∨ NumReach m n a b k m' n' := Iff.rfl
@[simp] theorem not_num_le_word {m n a b k m' n' a' b' : ℕ} {w : Word} :
    ¬ num m n a b k ≤ word m' n' a' b' w := id
@[simp] theorem word_le_word {m n a b m' n' a' b' : ℕ} {w w' : Word} :
    word m n a b w ≤ word m' n' a' b' w' ↔ m = m' ∧ n = n' ∧ a = a' ∧ b = b' ∧ w.Pre w' :=
  Iff.rfl
@[simp] theorem word_le_top {m n a b m' n' : ℕ} {w : Word} :
    word m n a b w ≤ top m' n' ↔ (m' = m ∧ n' = n) ∨ WordReach m n a b w m' n' := Iff.rfl
@[simp] theorem not_word_le_num {m n a b m' n' a' b' k : ℕ} {w : Word} :
    ¬ word m n a b w ≤ num m' n' a' b' k := id

instance : PartialOrder BElt where
  le := le
  le_refl x := by
    cases x with
    | top m n => exact ⟨rfl, rfl⟩
    | num m n a b k => exact ⟨rfl, rfl, rfl, rfl, le_rfl⟩
    | word m n a b w => exact ⟨rfl, rfl, rfl, rfl, Word.Pre.refl w⟩
  le_trans x y z hxy hyz := by
    change le x y at hxy
    change le y z at hyz
    cases x <;> cases y <;> cases z <;> simp only [le] at hxy hyz ⊢
    · exact ⟨hxy.1.trans hyz.1, hxy.2.trans hyz.2⟩
    · obtain ⟨rfl, rfl⟩ := hyz
      rcases hxy with ⟨rfl, rfl⟩ | h
      · exact Or.inl ⟨rfl, rfl⟩
      · exact Or.inr h
    · obtain ⟨rfl, rfl, rfl, rfl, hk⟩ := hxy
      exact hyz.imp id (NumReach.mono hk)
    · obtain ⟨rfl, rfl, rfl, rfl, hk⟩ := hxy
      obtain ⟨rfl, rfl, rfl, rfl, hk'⟩ := hyz
      exact ⟨rfl, rfl, rfl, rfl, hk.trans hk'⟩
    · obtain ⟨rfl, rfl⟩ := hyz
      rcases hxy with ⟨rfl, rfl⟩ | h
      · exact Or.inl ⟨rfl, rfl⟩
      · exact Or.inr h
    · obtain ⟨rfl, rfl, rfl, rfl, hw⟩ := hxy
      exact hyz.imp id (WordReach.mono hw)
    · obtain ⟨rfl, rfl, rfl, rfl, hw⟩ := hxy
      obtain ⟨rfl, rfl, rfl, rfl, hw'⟩ := hyz
      exact ⟨rfl, rfl, rfl, rfl, hw.trans hw'⟩
  le_antisymm x y hxy hyx := by
    change le x y at hxy
    change le y x at hyx
    cases x <;> cases y <;> simp only [le] at hxy hyx
    · rw [hxy.1, hxy.2]
    · obtain ⟨rfl, rfl, rfl, rfl, hk⟩ := hxy
      rw [le_antisymm hk hyx.2.2.2.2]
    · obtain ⟨rfl, rfl, rfl, rfl, hw⟩ := hxy
      rw [Word.Pre.antisymm hw hyx.2.2.2.2]

/-- Tops are maximal. -/
theorem eq_of_top_le {m n : ℕ} {x : BElt} (h : top m n ≤ x) : x = top m n := by
  cases x with
  | top m' n' => obtain ⟨rfl, rfl⟩ := h; rfl
  | num => exact absurd h not_top_le_num
  | word => exact absurd h not_top_le_word

end BElt

end TopologyByExample.OpenProblems.Solutions.TbeOp0221

end
end _Consolidated_001

-- Source: TbeOp0221/Directed.lean
section _Consolidated_002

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

end
end _Consolidated_002

-- Source: TbeOp0221/Approx.lean
section _Consolidated_003

/-!
# Approximable tops

For a set `Y` of tops (written as coordinate pairs), a top `t` is *approximable* from `Y` if
some directed subset of `B` with least upper bound `t`, not containing `t`, has each of its
elements below a top of `Y` other than `t`. A Scott-closed set containing the tops `Y` contains
every top approximable from `Y`.

We show that finite sets can be removed from `Y`, give the three explicit shapes of an
approximation (through words, through numbers below a top `b`, through numbers below a top
`code a b s`), and show that the set of tops above any element of `B` is closed under
approximation.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0221

open Set BElt

/-- The top of `B` with coordinates `t`. -/
abbrev tp (t : ℕ × ℕ) : BElt := top t.1 t.2

/-- `t` is approximable from the set of tops `Y`. -/
def Approx (Y : Set (ℕ × ℕ)) (t : ℕ × ℕ) : Prop :=
  ∃ D : Set BElt, D.Nonempty ∧ DirectedOn (· ≤ ·) D ∧ IsLUB D (tp t) ∧ tp t ∉ D ∧
    ∀ d ∈ D, ∃ y ∈ Y, y ≠ t ∧ d ≤ tp y

/-- A set of tops is approximation-closed if it contains every top approximable from it. -/
def ApproxClosed (Y : Set (ℕ × ℕ)) : Prop := ∀ t, Approx Y t → t ∈ Y

/-- Approximability is monotone in the approximating set. -/
theorem Approx.mono {Y Y' : Set (ℕ × ℕ)} {t : ℕ × ℕ} (h : Approx Y t) (hY : Y ⊆ Y') :
    Approx Y' t := by
  obtain ⟨D, hne, hD, hlub, hnot, hw⟩ := h
  refine ⟨D, hne, hD, hlub, hnot, fun d hd ↦ ?_⟩
  obtain ⟨y, hy, hyt, hdy⟩ := hw d hd
  exact ⟨y, hY hy, hyt, hdy⟩

/-- Nothing is approximable from the empty set. -/
theorem not_approx_empty (t : ℕ × ℕ) : ¬ Approx ∅ t := by
  rintro ⟨D, ⟨d, hd⟩, -, -, -, hw⟩
  obtain ⟨y, hy, -⟩ := hw d hd
  exact hy

/-- A single top can be removed from the approximating set. -/
theorem Approx.of_insert {Y : Set (ℕ × ℕ)} {y t : ℕ × ℕ} (h : Approx (insert y Y) t) :
    Approx Y t := by
  obtain ⟨D, hne, hD, hlub, hnot, hw⟩ := h
  by_cases hyt : y = t
  · refine ⟨D, hne, hD, hlub, hnot, fun d hd ↦ ?_⟩
    obtain ⟨y', hy', hy't, hdy'⟩ := hw d hd
    rcases hy' with rfl | hy'
    · exact absurd hyt hy't
    · exact ⟨y', hy', hy't, hdy'⟩
  -- some element of `D` is not below `tp y`
  have : ∃ e ∈ D, ¬ e ≤ tp y := by
    by_contra hc
    push Not at hc
    have := hlub.2 hc
    obtain ⟨h1, h2⟩ := top_le_top.mp this
    exact hyt (Prod.ext h1 h2).symm
  obtain ⟨e, heD, hey⟩ := this
  refine ⟨{d ∈ D | e ≤ d}, ?_, ?_, ⟨fun d hd ↦ hlub.1 hd.1, fun u hu ↦ hlub.2 fun d hd ↦ ?_⟩,
    fun h ↦ hnot h.1, fun d hd ↦ ?_⟩
  · obtain ⟨d0, hd0⟩ := hne
    obtain ⟨f, hf, -, hef⟩ := hD _ hd0 _ heD
    exact ⟨f, hf, hef⟩
  · intro d₁ hd₁ d₂ hd₂
    obtain ⟨f, hf, h1, h2⟩ := hD _ hd₁.1 _ hd₂.1
    exact ⟨f, ⟨hf, hd₁.2.trans h1⟩, h1, h2⟩
  · obtain ⟨f, hf, h1, h2⟩ := hD _ hd _ heD
    exact h1.trans (hu ⟨hf, h2⟩)
  · obtain ⟨y', hy', hy't, hdy'⟩ := hw d hd.1
    rcases hy' with rfl | hy'
    · exact absurd (hd.2.trans hdy') hey
    · exact ⟨y', hy', hy't, hdy'⟩

/-- Finite sets can be removed from the approximating set. -/
theorem Approx.of_union_finite {Y F : Set (ℕ × ℕ)} (hF : F.Finite) {t : ℕ × ℕ}
    (h : Approx (Y ∪ F) t) : Approx Y t := by
  induction F, hF using Set.Finite.induction_on with
  | empty => simpa using h
  | @insert a s _ _ ih =>
    apply ih
    have : Y ∪ insert a s = insert a (Y ∪ s) := by
      ext; simp only [mem_union, mem_insert_iff]; tauto
    rw [this] at h
    exact h.of_insert

/-- Finitely many tops can be removed from an approximating set. -/
theorem Approx.of_subset_union_finite {Y Y' F : Set (ℕ × ℕ)} (hF : F.Finite) {t : ℕ × ℕ}
    (h : Approx Y t) (hY : Y ⊆ Y' ∪ F) : Approx Y' t :=
  (h.mono hY).of_union_finite hF

/-- Nothing is approximable from a finite set of tops. -/
theorem not_approx_of_finite {Y : Set (ℕ × ℕ)} (hY : Y.Finite) (t : ℕ × ℕ) : ¬ Approx Y t :=
  fun h ↦ not_approx_empty t (h.of_subset_union_finite hY (by simp))

/-- The three explicit shapes of an approximation of a top `(m, n)`. -/
theorem Approx.cases {Y : Set (ℕ × ℕ)} {m n : ℕ} (h : Approx Y (m, n)) :
    (∃ b, ∀ L, ∃ w : Word, L ≤ w.len ∧ (code m b w, n + 1) ∈ Y) ∨
      (∃ a, ∀ K, ∃ k, K ≤ k ∧ (code a m (k, []), n + 1) ∈ Y) ∨
      (∃ a b s, m = code a b s ∧ ∀ K, ∃ k, K ≤ k ∧ (code a b (s.snoc k), n) ∈ Y) := by
  obtain ⟨D, hne, hD, hlub, hnot, hw⟩ := h
  have hng := noGreatest_of_isLUB hlub hnot
  obtain ⟨m', n', a, b, ⟨hall, hunb⟩ | ⟨hall, hunb⟩⟩ := classify hD hne hng
  · have := eq_top_of_upperBounds_num hall hunb hlub.1
    obtain ⟨rfl, rfl⟩ := top_le_top.mp this.le
    have reach : ∀ K, ∃ k, K ≤ k ∧ ∃ y ∈ Y, NumReach m n a b k y.1 y.2 := by
      intro K
      obtain ⟨k, hk, hkD⟩ := hunb K
      obtain ⟨y, hy, hyt, hdy⟩ := hw _ hkD
      rcases hdy with ⟨h1, h2⟩ | hr
      · exact absurd (Prod.ext h1 h2) hyt
      · exact ⟨k, hk, y, hy, hr⟩
    by_cases hmb : m = b
    · subst hmb
      refine Or.inr (Or.inl ⟨a, fun K ↦ ?_⟩)
      obtain ⟨k, hk, y, hy, hr⟩ := reach K
      rcases hr with ⟨-, h2, k', hk', h3⟩ | ⟨s, hs, -⟩
      · refine ⟨k', hk.trans hk', ?_⟩
        rw [← h2, ← h3]; exact hy
      · exact absurd hs (lt_code a m s).ne
    · obtain ⟨k, -, y, hy, hr⟩ := reach 0
      rcases hr with ⟨h1, -⟩ | ⟨s, hs, -⟩
      · exact absurd h1 hmb
      refine Or.inr (Or.inr ⟨a, b, s, hs, fun K ↦ ?_⟩)
      obtain ⟨k, hk, y, hy, hr⟩ := reach K
      rcases hr with ⟨h1, -⟩ | ⟨s', hs', h2, k', hk', h3⟩
      · exact absurd h1 hmb
      · have := (code_inj (hs.symm.trans hs')).2.2
        subst this
        refine ⟨k', hk.trans hk', ?_⟩
        rw [← h2, ← h3]; exact hy
  · have := eq_top_of_upperBounds_word hall hunb hlub.1
    obtain ⟨rfl, rfl⟩ := top_le_top.mp this.le
    refine Or.inl ⟨b, fun L ↦ ?_⟩
    obtain ⟨w, hw', hwD⟩ := hunb L
    obtain ⟨y, hy, hyt, hdy⟩ := hw _ hwD
    rcases hdy with ⟨h1, h2⟩ | ⟨h0, h2, w', hww', h3⟩
    · exact absurd (Prod.ext h1 h2) hyt
    · subst h0
      refine ⟨w', hw'.trans hww'.len_le, ?_⟩
      rw [← h2, ← h3]; exact hy

/-- An unbounded set of natural numbers is infinite. -/
theorem infinite_of_unbounded {S : Set ℕ} (h : ∀ K, ∃ k, K ≤ k ∧ k ∈ S) : S.Infinite :=
  Set.infinite_of_forall_exists_gt fun K ↦ by
    obtain ⟨k, hk, hkS⟩ := h (K + 1)
    exact ⟨k, hkS, by omega⟩

/-- A set of words of unbounded lengths is infinite. -/
theorem infinite_of_unbounded_len {S : Set Word} (h : ∀ L, ∃ w : Word, L ≤ w.len ∧ w ∈ S) :
    S.Infinite := by
  apply Set.Infinite.of_image Word.len
  apply infinite_of_unbounded
  intro K
  obtain ⟨w, hw, hwS⟩ := h K
  exact ⟨w.len, hw, w, hwS, rfl⟩

/-- Appending a letter to a fixed word is injective in the letter. -/
theorem snoc_injective (s : Word) : Function.Injective s.snoc := by
  intro k k' h
  simpa [Word.snoc] using h

/-- An approximation uses infinitely many tops of a single block at a single level. -/
theorem Approx.exists_infinite {Y : Set (ℕ × ℕ)} {m n : ℕ} (h : Approx Y (m, n)) :
    ∃ a b ℓ, (ℓ = n ∨ ℓ = n + 1) ∧ {w : Word | (code a b w, ℓ) ∈ Y}.Infinite := by
  rcases h.cases with ⟨b, hb⟩ | ⟨a, ha⟩ | ⟨a, b, s, -, hs⟩
  · exact ⟨m, b, n + 1, Or.inr rfl, infinite_of_unbounded_len hb⟩
  · refine ⟨a, m, n + 1, Or.inr rfl, ?_⟩
    have : ((fun k : ℕ ↦ ((k, []) : Word)) '' {k | (code a m (k, []), n + 1) ∈ Y}).Infinite :=
      (infinite_of_unbounded ha).image fun k _ k' _ h ↦ by simpa using h
    exact this.mono (by rintro _ ⟨k, hk, rfl⟩; exact hk)
  · refine ⟨a, b, n, Or.inl rfl, ?_⟩
    have : (s.snoc '' {k | (code a b (s.snoc k), n) ∈ Y}).Infinite :=
      (infinite_of_unbounded hs).image (snoc_injective s).injOn
    exact this.mono (by rintro _ ⟨k, hk, rfl⟩; exact hk)

/-- The tops above an element of `B`. -/
def above (x : BElt) : Set (ℕ × ℕ) := {t | x ≤ tp t}

/-- The set of tops above any element of `B` is approximation-closed. -/
theorem approxClosed_above (x : BElt) : ApproxClosed (above x) := by
  rintro ⟨m, n⟩ h
  cases x with
  | top m0 n0 =>
    have hfin : (above (top m0 n0)).Finite := by
      apply (Set.finite_singleton (m0, n0)).subset
      rintro ⟨m', n'⟩ ht
      obtain ⟨h1, h2⟩ := top_le_top.mp ht
      simp [h1, h2]
    exact absurd h (not_approx_of_finite hfin _)
  | num m0 n0 a0 b0 k0 =>
    have h' : Approx {t | NumReach m0 n0 a0 b0 k0 t.1 t.2} (m, n) := by
      refine h.of_subset_union_finite (Set.finite_singleton (m0, n0)) ?_
      rintro ⟨m', n'⟩ ht
      rcases ht with ⟨h1, h2⟩ | hr
      · right; simp only at h1 h2; simp [h1, h2]
      · left; exact hr
    rcases h'.cases with ⟨b, hb⟩ | ⟨a, ha⟩ | ⟨a, b, s, hs, hsk⟩
    · exfalso
      -- the words reached from a number have bounded length
      obtain ⟨w, -, hr⟩ := hb 0
      rcases hr with ⟨hm, -, k', -, he⟩ | ⟨s0, hs0, -, k', -, he⟩
      · obtain ⟨w2, hw2, hr2⟩ := hb 1
        rcases hr2 with ⟨-, -, k'', -, he2⟩ | ⟨s1, hs1, -, -, -, -⟩
        · have := (code_inj he2).2.2; subst this; simp [Word.len] at hw2
        · exact absurd (hm.symm.trans hs1) (lt_code a0 b0 s1).ne
      · obtain ⟨w2, hw2, hr2⟩ := hb (s0.len + 2)
        rcases hr2 with ⟨hm, -, -, -, -⟩ | ⟨s1, hs1, -, k'', -, he2⟩
        · exact absurd (hm.symm.trans hs0) (lt_code a0 b0 s0).ne
        · have e3 := (code_inj (hs0.symm.trans hs1)).2.2
          subst e3
          have e2 := (code_inj he2).2.2
          rw [e2, Word.len_snoc] at hw2
          omega
    · obtain ⟨k, -, hr⟩ := ha 0
      rcases hr with ⟨hm, hn, k', -, he⟩ | ⟨s0, -, -, k', -, he⟩
      · obtain ⟨rfl, rfl, -⟩ := code_inj he
        simp only [add_left_inj] at hn
        subst hn
        exact Or.inl ⟨hm.symm ▸ rfl, rfl⟩
      · have := congrArg Word.len (code_inj he).2.2
        simp [Word.len, Word.snoc] at this
    · obtain ⟨k, -, hr⟩ := hsk 0
      rcases hr with ⟨-, -, k', -, he⟩ | ⟨s0, hs0, hn, k', -, he⟩
      · have := congrArg Word.len (code_inj he).2.2
        simp [Word.len, Word.snoc] at this
      · obtain ⟨rfl, rfl, e⟩ := code_inj he
        have : s = s0 := by
          have := congrArg Prod.fst e
          have h2 := congrArg (fun w : Word ↦ w.2.dropLast) e
          simp only [Word.snoc, List.dropLast_concat] at this h2
          exact Prod.ext this h2
        subst this
        exact Or.inl ⟨hs.trans hs0.symm ▸ rfl, hn⟩
  | word m0 n0 a0 b0 w0 =>
    have h' : Approx {t | WordReach m0 n0 a0 b0 w0 t.1 t.2} (m, n) := by
      refine h.of_subset_union_finite (Set.finite_singleton (m0, n0)) ?_
      rintro ⟨m', n'⟩ ht
      rcases ht with ⟨h1, h2⟩ | hr
      · right; simp only at h1 h2; simp [h1, h2]
      · left; exact hr
    rcases h'.cases with ⟨b, hb⟩ | ⟨a, ha⟩ | ⟨a, b, s, hs, hsk⟩
    · obtain ⟨w, -, hm0, hn, w', -, he⟩ := hb 0
      obtain ⟨rfl, rfl, -⟩ := code_inj he
      simp only [add_left_inj] at hn
      exact Or.inl ⟨hm0.symm, hn⟩
    · exfalso
      obtain ⟨k, -, -, -, w', hw', he⟩ := ha 0
      obtain ⟨k2, hk2, -, -, w'', hw'', he2⟩ := ha (k + 1)
      have e1 := (code_inj he).2.2
      have e2 := (code_inj he2).2.2
      subst e1 e2
      have := (Word.eq_of_pre_single hw').symm.trans (Word.eq_of_pre_single hw'')
      simp at this
      omega
    · obtain ⟨k1, -, hm0, hn, w1, hw1, he1⟩ := hsk 0
      obtain ⟨k2, hk2, -, -, w2, hw2, he2⟩ := hsk (k1 + 1)
      obtain ⟨rfl, rfl, e1⟩ := code_inj he1
      obtain ⟨-, -, e2⟩ := code_inj he2
      subst e1 e2
      have hpre := Word.pre_of_pre_snoc_snoc (show k1 ≠ k2 by omega) hw1 hw2
      exact Or.inr ⟨hm0, hn, s, hpre, hs⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0221

end
end _Consolidated_003
