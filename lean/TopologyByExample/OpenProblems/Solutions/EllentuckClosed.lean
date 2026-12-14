/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.Ellentuck
public import Mathlib.Data.Nat.Pairing

/-!
# Closed families of partial graphs in Ellentuck space

A point codes a partial graph when no two pairs in it assign different values
to the same argument. Two conflicting pairs already witness failure in a finite
stem. At a partial graph, the reservoir prevents any new pairs from appearing.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.EllentuckClosed

private def singleValued (A : Ellentuck) : Prop :=
  ∀ i j k, Nat.pair i j ∈ Ellentuck.val A → Nat.pair i k ∈ Ellentuck.val A → j = k

/-- A partial graph can contain tails of graphs with at most one label. Taking only
labels at least n therefore gives decreasing closed sets with empty intersection. -/
public theorem exists_closed (C : ℕ → Set (ℕ → ℕ))
    (hC : ∀ n m f g, f ∈ C n → g ∈ C m → (∀ᶠ i in atTop, f i = g i) → n = m) :
    ∃ F : ℕ → Set Ellentuck, (∀ n, IsClosed (F n)) ∧ Antitone F ∧ (⋂ n, F n) = ∅ ∧
      ∀ n f, f ∈ C n → ∀ A : Ellentuck,
        (∀ᶠ i in atTop, Nat.pair i (f i) ∈ Ellentuck.val A) →
        (∀ i j k, Nat.pair i j ∈ Ellentuck.val A → Nat.pair i k ∈ Ellentuck.val A → j = k) →
        A ∈ F n := by
  let F (n : ℕ) : Set Ellentuck := {A | singleValued A ∧
    ∃ m ≥ n, ∃ f ∈ C m, ∀ᶠ i in atTop, Nat.pair i (f i) ∈ Ellentuck.val A}
  refine ⟨F, ?_, ?_, ?_, fun n f hf A hA h ↦ ⟨h, n, le_rfl, f, hf, hA⟩⟩
  · intro n
    apply isOpen_compl_iff.mp
    intro A hA
    by_cases ha : singleValued A
    · refine ⟨∅, by simp, ?_⟩
      rintro B hB ⟨_, m, hm, f, hf, htail⟩
      exact hA ⟨ha, m, hm, f, hf, htail.mono (fun _ hi ↦ hB.2 hi)⟩
    · unfold singleValued at ha
      push Not at ha
      obtain ⟨i, j, k, hj, hk, hne⟩ := ha
      refine ⟨{Nat.pair i j, Nat.pair i k}, by simp [insert_subset_iff, hj, hk], ?_⟩
      intro B hB hmem
      exact hne (hmem.1 i j k (hB.1 (by simp)) (hB.1 (by simp)))
  · rintro n m hnm A ⟨hA, l, hl, hf⟩
    exact ⟨hA, l, hnm.trans hl, hf⟩
  · apply eq_empty_iff_forall_notMem.mpr
    intro A hA
    obtain ⟨ha, m, _, f, hf, ht⟩ := mem_iInter.mp hA 0
    obtain ⟨_, l, hl, g, hg, hu⟩ := mem_iInter.mp hA (m + 1)
    have he : m = l := hC m l f g hf hg (by
      filter_upwards [ht, hu] with i hi hj
      exact ha i _ _ hi hj)
    exact (Nat.lt_irrefl m) (he.symm ▸ hl)

end TopologyByExample.OpenProblems.Solutions.EllentuckClosed
