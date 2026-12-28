/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchLists

/-!
# Scheduling requests with expanding alphabets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

variable {I X : Type} (P : Set I → Set X) (L : Set (Set X) → Set X → Set I)

/-- The alphabet collected before the next move. -/
def record (U : ℕ → Set (Set X)) : ℕ → Set I
  | 0 => ∅
  | n + 1 => record U n ∪
      ⋃ T ∈ {T : Set X | T.Finite ∧ T ⊆ P (record U n)}, L (U n) T

variable {P L} {U V : ℕ → Set (Set X)}

theorem record_mono : Monotone (record P L U) :=
  monotone_nat_of_le_succ fun _ ↦ by rw [record]; exact subset_union_left

theorem record_small (hp : ∀ S : Set I, S.Countable → (P S).Countable)
    (h : ∀ A T, (L A T).Countable) (n : ℕ) : (record P L U n).Countable := by
  induction n with
  | zero => exact countable_empty
  | succ n ih =>
    rw [record]
    exact ih.union ((countable_ofPred_finite_subset (hp _ ih)).biUnion fun _ _ ↦ h _ _)

theorem record_history (n : ℕ) (h : ∀ i < n, U i = V i) :
    record P L U n = record P L V n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [record, record, h _ (Nat.lt_succ_self _),
      ih (fun i hi ↦ h i (Nat.lt_succ_of_lt hi))]

/-- Fix a numbering of finite requests in each countable pool. -/
theorem requests (A : Set X) :
    ∃ t : ℕ → Set X, A.Countable →
      ∀ T : Set X, T.Finite → T ⊆ A → ∃ j, t j = T := by
  by_cases ha : A.Countable
  · obtain ⟨t, ht⟩ := countable_iff_exists_subset_range.mp (countable_ofPred_finite_subset ha)
    exact ⟨t, fun _ T hf hs ↦ ht ⟨hf, hs⟩⟩
  exact ⟨fun _ ↦ ∅, fun h ↦ (ha h).elim⟩

theorem record_includes (hp : Monotone P) {m n : ℕ} (hm : m ≤ n)
    {T : Set X} (ht : T.Finite) (ha : T ⊆ P (record P L U m)) :
    L (U n) T ⊆ ⋃ i, record P L U i := by
  refine Subset.trans ?_ (subset_iUnion (record P L U) (n + 1))
  rw [record]
  have h : T ∈ {T : Set X | T.Finite ∧ T ⊆ P (record P L U n)} :=
    ⟨ht, ha.trans (hp (record_mono hm))⟩
  exact fun _ hi ↦ Or.inr (mem_biUnion h hi)

end TopologyByExample.ThinBranch
