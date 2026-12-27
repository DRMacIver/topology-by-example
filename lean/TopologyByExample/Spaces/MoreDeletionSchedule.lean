/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.AtTopBot.Finite
public import Mathlib.Order.Filter.Finite

/-!
# Finite protection schedules

The strategy stores finite lists produced by earlier rounds. Any
point listed eventually by a single round is protected at every
sufficiently late round.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter

namespace TopologyByExample.CountableDeletion

namespace Strategy

variable {Y : Type} (L : ℕ → Set (Set Y) → Set Y → ℕ → Set Y)
    (U : ℕ → Set (Set Y))

/-- Store the lists contributed by past rounds. The diagonal entry
is the finite set protected at the current round. -/
def schedule : ℕ → ℕ → Set Y
  | 0 => fun _ ↦ ∅
  | n + 1 =>
    let S := schedule n
    fun k ↦ S k ∪ L n (U n) (S n) k

theorem congr_schedule {V : ℕ → Set (Set Y)} (n : ℕ)
    (h : ∀ i < n, U i = V i) : schedule L U n = schedule L V n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [schedule, schedule, ih (fun i hi ↦ h i (Nat.lt_succ_of_lt hi)), h n (Nat.lt_succ_self _)]

theorem finite_schedule (hf : ∀ n (A : Set Y), A.Finite → ∀ k, (L n (U n) A k).Finite)
    (n k : ℕ) : (schedule L U n k).Finite := by
  induction n generalizing k with
  | zero => exact finite_empty
  | succ n ih =>
    rw [schedule]
    exact (ih k).union (hf _ _ (ih n) _)

theorem remembers {x : Y} {n : ℕ}
    (h : ∀ᶠ k in atTop, x ∈ L n (U n) (schedule L U n n) k) :
    ∀ᶠ k in atTop, x ∈ schedule L U k k := by
  filter_upwards [h, eventually_gt_atTop n] with k hk hnk
  have hm : Monotone (fun i ↦ schedule L U i k) :=
    monotone_nat_of_le_succ fun i ↦ by
      rw [schedule]
      exact subset_union_left
  refine hm (show n + 1 ≤ k from hnk) ?_
  change x ∈ schedule L U (n + 1) k
  rw [schedule]
  exact Or.inr hk

/-- For any fixed finite set there is a time after which all its
points ever listed as exceptions are protected simultaneously. -/
theorem protected_eventually {B : Set Y} (hb : B.Finite) :
    ∀ᶠ k in atTop, ∀ x ∈ B, ∀ n : ℕ,
      (∀ᶠ i in atTop, x ∈ L n (U n) (schedule L U n n) i) → x ∈ schedule L U k k := by
  refine (eventually_all_finite hb).mpr fun x _ ↦ ?_
  by_cases h : ∃ n, ∀ᶠ i in atTop, x ∈ L n (U n) (schedule L U n n) i
  · obtain ⟨n, hn⟩ := h
    filter_upwards [remembers L U hn] with k hk
    exact fun _ _ ↦ hk
  exact Eventually.of_forall fun _ n hn ↦ (h ⟨n, hn⟩).elim

end Strategy

end TopologyByExample.CountableDeletion
