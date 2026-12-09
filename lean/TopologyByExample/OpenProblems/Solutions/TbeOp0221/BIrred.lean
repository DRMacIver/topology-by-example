/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0221.Approx
public import TopologyByExample.OpenProblems.Solutions.TbeOp0221.Scott

/-!
# Irreducibility of `B`

If two Scott-closed subsets of `B` together contain every top, one of them contains every top.
Equivalently, two Scott-open sets each containing a top meet. The proof climbs: from a top in
an open set, the words of a copy below it reach a top one level higher in the same open set;
at a common level, the numbers of a copy and their one-letter extensions build a branch of
tops in the second open set, and the words along this branch below the top of the first open
set reach one of them.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0221

open Set BElt

namespace Word

/-- Iterated one-letter extensions of `s`, choosing the letter by `c`. -/
def iter (s : Word) (c : Word → ℕ) : ℕ → Word
  | 0 => s
  | j + 1 => (iter s c j).snoc (c (iter s c j))

/-- The length of the `j`-th iterated extension. -/
theorem len_iter (s : Word) (c : Word → ℕ) (j : ℕ) : (s.iter c j).len = s.len + j := by
  induction j with
  | zero => rfl
  | succ j ih =>
    change ((s.iter c j).snoc _).len = _
    rw [len_snoc, ih]
    omega

/-- The iterated extensions increase for the prefix relation. -/
theorem pre_iter (s : Word) (c : Word → ℕ) {i j : ℕ} (h : i ≤ j) :
    (s.iter c i).Pre (s.iter c j) := by
  induction j, h using Nat.le_induction with
  | base => exact Pre.refl _
  | succ j _ ih => exact ih.trans (pre_snoc _ _)

end Word

/-- The complement of a Scott-closed set is an upper set. -/
theorem not_mem_of_le {G : Set BElt} (hG : ScottClosed G) {b c : BElt} (h : b ≤ c)
    (hb : b ∉ G) : c ∉ G := fun hc ↦ hb (hG.1 h hc)

/-- If the least upper bound of an increasing sequence lies outside a Scott-closed set, so does
some term. -/
theorem exists_not_mem_of_isLUB {G : Set BElt} (hG : ScottClosed G) (f : ℕ → BElt)
    (hf : ∀ i j, i ≤ j → f i ≤ f j) {x : BElt} (hx : IsLUB (range f) x) (hxG : x ∉ G) :
    ∃ j, f j ∉ G := by
  by_contra h
  push Not at h
  refine hxG (hG.2 (range_subset_iff.mpr h) (range_nonempty f) ?_ hx)
  rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
  exact ⟨f (max i j), mem_range_self _, hf _ _ (le_max_left _ _), hf _ _ (le_max_right _ _)⟩

/-- The top of a copy is the least upper bound of a branch of words in the copy. -/
theorem isLUB_word_iter (m n a b : ℕ) (s : Word) (c : Word → ℕ) :
    IsLUB (range fun j ↦ word m n a b (s.iter c j)) (top m n) := by
  refine ⟨?_, fun u hu ↦ (eq_top_of_upperBounds_word (a := a) (b := b) ?_ ?_ hu).ge⟩
  · rintro _ ⟨j, rfl⟩; exact Or.inl ⟨rfl, rfl⟩
  · rintro _ ⟨j, rfl⟩; exact ⟨_, rfl⟩
  · intro L
    exact ⟨s.iter c L, by rw [Word.len_iter]; omega, mem_range_self L⟩

/-- The top of a copy is the least upper bound of the numbers in the copy. -/
theorem isLUB_num (m n a b : ℕ) : IsLUB (range fun k ↦ num m n a b k) (top m n) := by
  refine ⟨?_, fun u hu ↦ (eq_top_of_upperBounds_num (a := a) (b := b) ?_ ?_ hu).ge⟩
  · rintro _ ⟨k, rfl⟩; exact Or.inl ⟨rfl, rfl⟩
  · rintro _ ⟨k, rfl⟩; exact ⟨_, rfl⟩
  · intro K; exact ⟨K, le_rfl, mem_range_self K⟩

/-- A branch of words in a copy is increasing. -/
theorem word_iter_mono (m n a b : ℕ) (s : Word) (c : Word → ℕ) :
    ∀ i j, i ≤ j → word m n a b (s.iter c i) ≤ word m n a b (s.iter c j) :=
  fun _ _ hij ↦ word_le_word.mpr ⟨rfl, rfl, rfl, rfl, Word.pre_iter _ _ hij⟩

/-- The numbers in a copy are increasing. -/
theorem num_mono (m n a b : ℕ) : ∀ i j, i ≤ j → num m n a b i ≤ num m n a b j :=
  fun _ _ hij ↦ num_le_num.mpr ⟨rfl, rfl, rfl, rfl, hij⟩

/-- A Scott-open set containing a top contains a top one level higher. -/
theorem climb {G : Set BElt} (hG : ScottClosed G) {m n : ℕ} (h : top m n ∉ G) :
    ∃ m', top m' (n + 1) ∉ G := by
  obtain ⟨j, hj⟩ := exists_not_mem_of_isLUB hG _ (word_iter_mono m n m 0 (0, []) fun _ ↦ 0)
    (isLUB_word_iter m n m 0 (0, []) fun _ ↦ 0) h
  exact ⟨code m 0 (Word.iter (0, []) (fun _ ↦ 0) j), not_mem_of_le hG
    (word_le_top.mpr (Or.inr ⟨rfl, rfl, _, Word.Pre.refl _, rfl⟩)) hj⟩

/-- A Scott-open set containing a top contains a top at every higher level. -/
theorem climb_le {G : Set BElt} (hG : ScottClosed G) {m n : ℕ} (h : top m n ∉ G) :
    ∀ N, n ≤ N → ∃ m', top m' N ∉ G := by
  intro N hN
  induction N, hN using Nat.le_induction with
  | base => exact ⟨m, h⟩
  | succ N _ ih =>
    obtain ⟨m', h'⟩ := ih
    exact climb hG h'

/-- If two Scott-closed subsets of `B` together contain every top, one of them contains every
top. -/
theorem tops_irred {G₁ G₂ : Set BElt} (h₁ : ScottClosed G₁) (h₂ : ScottClosed G₂)
    (hcov : ∀ t, tp t ∈ G₁ ∨ tp t ∈ G₂) : (∀ t, tp t ∈ G₁) ∨ (∀ t, tp t ∈ G₂) := by
  by_contra hc
  push Not at hc
  obtain ⟨⟨⟨m1, n1⟩, ht1⟩, ⟨⟨m2, n2⟩, ht2⟩⟩ := hc
  obtain ⟨p1, hp1⟩ := climb_le h₁ ht1 (max n1 n2) (le_max_left _ _)
  obtain ⟨p2, hp2⟩ := climb_le h₂ ht2 (max n1 n2) (le_max_right _ _)
  set N := max n1 n2
  obtain ⟨k0, hk0⟩ := exists_not_mem_of_isLUB h₂ _ (num_mono p2 N p1 p2) (isLUB_num p2 N p1 p2)
    hp2
  have stepb : ∀ s : Word, top (code p1 p2 s) (N + 1) ∉ G₂ →
      ∃ k, ∀ k', k ≤ k' → top (code p1 p2 (s.snoc k')) (N + 1) ∉ G₂ := by
    intro s hs
    obtain ⟨k, hk⟩ := exists_not_mem_of_isLUB h₂ _ (num_mono (code p1 p2 s) (N + 1) p1 p2)
      (isLUB_num (code p1 p2 s) (N + 1) p1 p2) hs
    refine ⟨k, fun k' hk' ↦ not_mem_of_le h₂ ?_ hk⟩
    exact Or.inr (Or.inr ⟨s, rfl, rfl, k', hk', rfl⟩)
  classical
  let c : Word → ℕ := fun s ↦
    if hs : top (code p1 p2 s) (N + 1) ∉ G₂ then (stepb s hs).choose else 0
  have hβ : ∀ j, top (code p1 p2 (Word.iter (k0, []) c j)) (N + 1) ∉ G₂ := by
    intro j
    induction j with
    | zero =>
      refine not_mem_of_le h₂ ?_ hk0
      change num p2 N p1 p2 k0 ≤ top (code p1 p2 (k0, [])) (N + 1)
      exact Or.inr (Or.inl ⟨rfl, rfl, k0, le_rfl, rfl⟩)
    | succ j ih =>
      have e : c (Word.iter (k0, []) c j) = (stepb _ ih).choose := by
        simp only [c, ih, not_false_eq_true, ↓reduceDIte]
      change top (code p1 p2 ((Word.iter (k0, []) c j).snoc (c (Word.iter (k0, []) c j))))
        (N + 1) ∉ G₂
      rw [e]
      exact (stepb _ ih).choose_spec _ le_rfl
  obtain ⟨j, hj⟩ := exists_not_mem_of_isLUB h₁ _ (word_iter_mono p1 N p1 p2 (k0, []) c)
    (isLUB_word_iter p1 N p1 p2 (k0, []) c) hp1
  have h1 : top (code p1 p2 (Word.iter (k0, []) c j)) (N + 1) ∉ G₁ :=
    not_mem_of_le h₁ (word_le_top.mpr (Or.inr ⟨rfl, rfl, _, Word.Pre.refl _, rfl⟩)) hj
  rcases hcov (code p1 p2 (Word.iter (k0, []) c j), N + 1) with h | h
  · exact h1 h
  · exact hβ j h

end TopologyByExample.OpenProblems.Solutions.TbeOp0221
