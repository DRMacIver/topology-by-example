/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinFinite

/-!
# Remembering the columns used in earlier responses

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

variable {I J : Type}

/-- Finite requests using the recorded columns. -/
def available (J : Type) (A : Set I) : Set (Set (Power I J)) :=
  {T | T.Finite ∧ T ⊆ onColumns J A}

/-- The columns recorded before inning n. Include the protecting
tests of all eligible responses at the previous inning. -/
def record (L : Set (Set (Power I J)) → Set (Power I J) → Set I)
    (U : ℕ → Set (Set (Power I J))) : ℕ → Set I
  | 0 => ∅
  | n + 1 => record L U n ∪ ⋃ T ∈ available J (record L U n), L (U n) T

variable {L : Set (Set (Power I J)) → Set (Power I J) → Set I}
  {U V : ℕ → Set (Set (Power I J))}

theorem record_countable [Finite J] (h : ∀ A T, (L A T).Countable) (n : ℕ) :
    (record L U n).Countable := by
  induction n with
  | zero => exact countable_empty
  | succ n ih =>
    rw [record]
    exact ih.union ((countable_ofPred_finite_subset (columns_countable ih)).biUnion
      fun T _ ↦ h _ T)

theorem record_mono : Monotone (record L U) :=
  monotone_nat_of_le_succ fun _ ↦ by rw [record]; exact subset_union_left

theorem record_old (n : ℕ) (h : ∀ i < n, U i = V i) : record L U n = record L V n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [record, record, h _ (Nat.lt_succ_self _),
      ih (fun i hi ↦ h i (Nat.lt_succ_of_lt hi))]

theorem record_includes {m n : ℕ} (h : m ≤ n) {T : Set (Power I J)} (ht : T.Finite)
    (ha : T ⊆ onColumns J (record L U m)) : L (U n) T ⊆ ⋃ i, record L U i := by
  refine Subset.trans ?_ (subset_iUnion (record L U) (n + 1))
  rw [record]
  have hT : T ∈ available J (record L U n) :=
    ⟨ht, fun x hx j ↦ (ha hx j).trans (record_mono h)⟩
  exact fun _ hi ↦ Or.inr (mem_biUnion hT hi)

end TopologyByExample.Leptin
