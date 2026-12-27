/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPointOne

/-!
# Stationary single-move rules for the compact-point game

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactPoint

variable {X : Type} [TopologicalSpace X]

/-- A tactic is independent of the round number. -/
def Strategy.Stationary (s : Strategy X) : Prop :=
  ∀ n h, s.response n h = s.response 0 h

/-- K has a winning tactic depending on just the last point. -/
def Tactical (X : Type) [TopologicalSpace X] : Prop :=
  ∃ s : Strategy X, s.depth = 1 ∧ s.Stationary ∧ s.Wins

/-- A map prevents repeated visits to any compact region when each
point of the sequence is chosen outside all earlier values. -/
def Sparse (R : X → Set X) : Prop :=
  ∀ p : ℕ → X, (∀ i j, i < j → p j ∉ R (p i)) → Escapes p

theorem Escapes.of_tail {p : ℕ → X} (h : Escapes fun n ↦ p (n + 1)) : Escapes p := by
  intro x
  obtain ⟨U, ho, hx, hf⟩ := h x
  refine ⟨U, ho, hx, ((hf.image Nat.succ).insert 0).subset ?_⟩
  rintro (_ | i) hi
  · exact mem_insert _ _
  exact Or.inr ⟨i, hi, rfl⟩

theorem Tactical.sparse (h : Tactical X) :
    ∃ R : X → Set X, (∀ x, IsCompact (R x)) ∧ Sparse R := by
  obtain ⟨s, hd, hs, hw⟩ := h
  refine ⟨fun x ↦ s.response 0 [] ∪ s.response 0 [x],
    fun x ↦ (s.compact _ _).union (s.compact _ _), ?_⟩
  intro p hp
  apply Escapes.of_tail
  apply hw
  intro n i hi hx
  cases i with
  | zero =>
    exact hp 0 (n + 1) (Nat.zero_lt_succ _) (Or.inl (by simpa [initial] using hx))
  | succ i =>
    rw [hd, Nat.add_sub_cancel, Bounds.last_move, hs] at hx
    exact hp (i + 1) (n + 1) (Nat.succ_lt_succ hi) (Or.inr hx)

variable {R : X → Set X}

/-- Play the empty set initially and then use only the last point. -/
def rule (hc : ∀ x, IsCompact (R x)) : Strategy X where
  depth := 1
  response _ l := match l with
    | [] => ∅
    | x :: _ => R x
  compact _ l := by
    cases l with
    | nil => exact isCompact_empty
    | cons x _ => exact hc x

theorem Sparse.wins (hs : Sparse R) (hc : ∀ x, IsCompact (R x)) : (rule hc).Wins := by
  intro p hp
  apply hs
  intro i j hij
  have h := hp j (i + 1) hij
  change p j ∉ (rule hc).response (i + 1) ((initial p (i + 1)).drop (i + 1 - 1)) at h
  rw [Nat.add_sub_cancel, Bounds.last_move] at h
  exact h

theorem tactical_iff_sparse :
    Tactical X ↔ ∃ R : X → Set X, (∀ x, IsCompact (R x)) ∧ Sparse R :=
  ⟨Tactical.sparse, fun ⟨_, hc, hs⟩ ↦ ⟨rule hc, rfl, fun _ _ ↦ rfl, hs.wins hc⟩⟩

end TopologyByExample.CompactPoint
