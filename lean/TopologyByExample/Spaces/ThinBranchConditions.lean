/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchBasic

/-!
# Conditions for a sparse family

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

/-- Countably many chosen sets and countably many letters on which no
new set may be chosen. -/
structure Condition (I : Type) where
  /-- Candidate sets that have been selected. -/
  marks : Set (Set I)
  /-- The alphabet on which the selection is already final. -/
  letters : Set I
  count_marks : marks.Countable
  count_letters : letters.Countable
  good : marks ⊆ candidates I

namespace Condition

variable {I : Type}

instance : Preorder (Condition I) where
  le p q := q.marks ⊆ p.marks ∧ q.letters ⊆ p.letters ∧
    ∀ b ∈ p.marks, b ⊆ q.letters → b ∈ q.marks
  le_refl _ := ⟨Subset.rfl, Subset.rfl, fun _ h _ ↦ h⟩
  le_trans _ _ _ hp hq := ⟨hq.1.trans hp.1, hq.2.1.trans hp.2.1, fun b hb hs ↦
    hq.2.2 b (hp.2.2 b hb (hs.trans hq.2.1)) hs⟩

instance : OrderTop (Condition I) where
  top := ⟨∅, ∅, countable_empty, countable_empty, empty_subset _⟩
  le_top p := by
    refine ⟨empty_subset _, empty_subset _, fun b hb hs ↦ ?_⟩
    obtain ⟨i, hi⟩ := (p.good hb).2
    exact (hs hi).elim

theorem extra (p : Condition I) {b : Set I} (hc : b ∈ candidates I)
    (hn : ¬ b ⊆ p.letters) : ∃ q ≤ p, b ∈ q.marks := by
  refine ⟨⟨insert b p.marks, p.letters, p.count_marks.insert _, p.count_letters,
    insert_subset hc p.good⟩, ⟨subset_insert _ _, Subset.rfl, ?_⟩, mem_insert _ _⟩
  rintro c (rfl | h) hs
  · exact (hn hs).elim
  exact h

theorem commit (p : Condition I) {S : Set I} (hs : S.Countable) :
    ∃ q ≤ p, S ⊆ q.letters := by
  exact ⟨⟨p.marks, p.letters ∪ S, p.count_marks, p.count_letters.union hs, p.good⟩,
    ⟨Subset.rfl, subset_union_left, fun _ h _ ↦ h⟩, subset_union_right⟩

theorem compatible {p q : Condition I}
    (hp : ∀ b ∈ p.marks, b ⊆ q.letters → b ∈ q.marks)
    (hq : ∀ b ∈ q.marks, b ⊆ p.letters → b ∈ p.marks) :
    ∃ r : Condition I, r ≤ p ∧ r ≤ q := by
  exact ⟨⟨p.marks ∪ q.marks, p.letters ∪ q.letters, p.count_marks.union q.count_marks,
    p.count_letters.union q.count_letters, union_subset p.good q.good⟩,
    ⟨subset_union_left, subset_union_left, fun b h hs ↦ h.elim id fun hb ↦ hq b hb hs⟩,
    ⟨subset_union_right, subset_union_right, fun b h hs ↦ h.elim (fun hb ↦ hp b hb hs) id⟩⟩

/-- Unions of descending sequences are conditions below the sequence. -/
theorem closed {f : ℕ → Condition I} (hf : ∀ n, f (n + 1) ≤ f n) :
    ∃ q : Condition I, ∀ n, q ≤ f n := by
  have ha := antitone_nat_of_succ_le hf
  refine ⟨⟨⋃ n, (f n).marks, ⋃ n, (f n).letters, countable_iUnion fun n ↦ (f n).count_marks,
    countable_iUnion fun n ↦ (f n).count_letters, iUnion_subset fun n ↦ (f n).good⟩,
    fun n ↦ ⟨subset_iUnion (fun j ↦ (f j).marks) n,
      subset_iUnion (fun j ↦ (f j).letters) n, ?_⟩⟩
  intro b hb hs
  obtain ⟨m, hm⟩ := mem_iUnion.mp hb
  rcases le_total n m with h | h
  · exact (ha h).2.2 b hm hs
  exact (ha h).1 hm

end Condition

end TopologyByExample.ThinBranch
