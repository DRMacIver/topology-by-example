/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Towers

/-!
# A countable diagonal meeting prescribed sets infinitely

This is the sequential form of the diagonal selection in van Douwen,
*An anti-Hausdorff Fréchet space in which convergent sequences have unique
limits*, Lemma 7.2. Unlike an ordinary pseudointersection, the selected set
must still meet every one of countably many compatible test sets infinitely.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample.MADSlicing

/-- A decreasing sequence admits a pseudointersection meeting every compatible test set. -/
theorem exists_almostSubset_meeting_infinite {Q K : ℕ → Set ℕ}
    (hQ : Antitone Q) (hK : ∀ k n, (K k ∩ Q n).Infinite) :
    ∃ E : Set ℕ, (∀ n, E ⊆* Q n) ∧ ∀ k, (K k ∩ E).Infinite := by
  classical
  choose a ha hlarge using fun (n : ℕ) (k : Fin (n + 1)) ↦ (hK k.val n).exists_gt n
  let E : Set ℕ := ⋃ n, range (a n)
  refine ⟨E, ?_, ?_⟩
  · intro m
    apply ((finite_Iio m).biUnion fun n _ ↦ finite_range (a n)).subset
    rintro x ⟨hx, hnot⟩
    obtain ⟨n, k, rfl⟩ := mem_iUnion.mp hx
    have hnm : n < m := lt_of_not_ge fun hmn ↦ hnot (hQ hmn (ha n k).2)
    exact mem_iUnion₂.mpr ⟨n, hnm, mem_range_self k⟩
  · intro k
    apply infinite_of_forall_exists_gt
    intro b
    let n := max b k
    let i : Fin (n + 1) := ⟨k, Nat.lt_succ_of_le (le_max_right b k)⟩
    exact ⟨a n i, ⟨(ha n i).1, mem_iUnion.mpr ⟨n, mem_range_self i⟩⟩,
      (le_max_left b k).trans_lt (hlarge n i)⟩

end TopologyByExample.MADSlicing
