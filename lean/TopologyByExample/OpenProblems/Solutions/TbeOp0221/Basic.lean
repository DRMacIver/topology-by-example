/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Data.Nat.Pairing
public import Mathlib.Logic.Equiv.List
public import Mathlib.Order.Basic
public import Mathlib.Data.List.Infix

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
