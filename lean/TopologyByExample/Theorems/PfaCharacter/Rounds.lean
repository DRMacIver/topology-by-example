/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCharacter.Lists

/-!
# Causal responses in the game

At round n close every finite fragment accumulated so far under the topological choices
and all requests made through round n. The union of the records therefore contains each
answer whose parameters occur in the union.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PfaCharacter

open Set Topology TopologicalSpace OrdinalCombinatorics CompactHausdorff

variable {X : Type} [TopologicalSpace X]

open Position

variable [CompactSpace X] [T2Space X] [CountablyTightSpace X]

/-- One countable set of parameters supporting the decisions for a finite fragment. -/
def choices (hx : NoSingleton X) (F : Record X) : Record X := by
  classical
  exact if hf : F.Finite then (support_exists hx F hf.countable).choose else ∅

theorem choices_spec (hx : NoSingleton X) {F : Record X} (hf : F.Finite) :
    (choices hx F).Countable ∧ Supports F (choices hx F) := by
  rw [choices, dite_eq_left hf]
  exact (support_exists hx F hf.countable).choose_spec

variable (hx : NoSingleton X) (A : Record X) (D : ℕ → Set (Position X))

/-- The records after finitely many responses. -/
def round : ℕ → Record X
  | 0 => A
  | n + 1 => round n ∪ ⋃ F ∈ {F : Record X | F.Finite ∧ F ⊆ round n},
      (choices hx F ∪ ⋃ i ∈ Finset.range (n + 1), requests (D i) F)

theorem round_small (ha : A.Countable) (n) : (round hx A D n).Countable := by
  induction n with
  | zero => exact ha
  | succ n ih =>
    rw [round]
    refine ih.union ((countable_ofPred_finite_subset ih).biUnion fun F hf ↦ ?_)
    exact (choices_spec hx hf.1).1.union ((Finset.countable_toSet _).biUnion
      fun i _ ↦ count_requests (D i) hf.1.countable)

theorem round_mono : Monotone (round hx A D) := by
  apply monotone_nat_of_le_succ
  intro i
  rw [round]
  exact subset_union_left

theorem round_eq (D' : ℕ → Set (Position X)) {n : ℕ} (h : ∀ i < n, D i = D' i) :
    round hx A D n = round hx A D' n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [round, round, ih fun i hi ↦ h i (Nat.lt_succ_of_lt hi)]
    congr 1
    refine iUnion_congr fun F ↦ iUnion_congr fun _ ↦ ?_
    congr 1
    exact iUnion_congr fun i ↦ iUnion_congr fun hi ↦ by rw [h i (Finset.mem_range.mp hi)]

/-- The countable response after a given history. -/
def reply (hx : NoSingleton X) (A : Record X) (L : List (Set (Position X))) :
    Set (Position X) := seen (round hx A (fun i ↦ L.getD i ∅) L.length)

theorem reply_small (ha : A.Countable) (L) : (reply hx A L).Countable :=
  count_seen (round_small hx A _ ha _)

theorem reply_eq (n : ℕ) :
    reply hx A ((List.range (n + 1)).map D) = seen (round hx A D (n + 1)) := by
  rw [reply, List.length_map, List.length_range]
  congr 1
  apply round_eq
  intro i hi
  simp [List.getD, List.getElem?_range hi]

/-- The limiting record. -/
def total : Record X := ⋃ n, round hx A D n

theorem total_small (ha : A.Countable) : (total hx A D).Countable :=
  countable_iUnion (round_small hx A D ha)

theorem init_sub : A ⊆ total hx A D :=
  subset_iUnion (round hx A D) 0

end TopologyByExample.PfaCharacter
