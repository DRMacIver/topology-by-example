/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Logic.Equiv.List
import Mathlib.Tactic.Choose
import Mathlib.Tactic.TypeStar

/-!
# Countably many histories suffice for unavoidable replies

At each stage keep one input representing each possible response. If
there are only countably many responses, the resulting tree of histories
is countable. The same tree works for every predicate on responses.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.Alpha.Games

variable {M N : Type*}

/-- The moves before inning n, most recent first. -/
def past (a : ℕ → M) : ℕ → List M
  | 0 => []
  | n + 1 => a n :: past a n

/-- The length of the history determines the next inning. -/
theorem past_length (a : ℕ → M) (n : ℕ) : (past a n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [past, List.length_cons, ih]

/-- No history recurs in the course of a play. -/
theorem past_injective (a : ℕ → M) : Injective (past a) := by
  intro i j he
  simpa only [past_length] using congr_arg List.length he

/-- Follow a rule for choosing the next move. -/
theorem follow (r : List M → M) : ∃ a : ℕ → M, ∀ i, a i = r (past a i) := by
  let L : ℕ → List M := Nat.rec [] fun _ v ↦ r v :: v
  let a (i) := r (L i)
  have he (i) : past a i = L i := by
    induction i with
    | zero => rfl
    | succ i ih => rw [past, ih]
  exact ⟨a, fun i ↦ congr_arg r (he i).symm⟩

/-- Interpret a history one move at a time, using the interpreted past
and the current input. -/
def interpret (r : List M → N → M) : List N → List M
  | [] => []
  | n :: h => r (interpret r h) n :: interpret r h

/-- Interpreting a history commutes with taking prefixes of the play. -/
theorem interpret_past (r : List M → N → M) (a : ℕ → N) (n : ℕ) :
    interpret r (past a n) = past (fun i ↦ r (interpret r (past a i)) (a i)) n := by
  induction n with
  | zero => rfl
  | succ i ih => rw [past, interpret, past, ← ih]

/-- The interpreted history has the original length. -/
theorem interpret_length (r : List M → N → M) (h : List N) :
    (interpret r h).length = h.length := by
  induction h with
  | nil => rfl
  | cons n h ih => rw [interpret, List.length_cons, List.length_cons, ih]

/-- If every play has a reply satisfying P, some position in a fixed
countable tree forces P on the next move. The input set can be arbitrary. -/
theorem countable_histories [Countable N] [Nonempty M] (σ : List M → M → N) :
    ∃ H : ℕ → List M, ∀ P : N → Prop,
      (∀ a : ℕ → M, ∃ n, P (σ (past a n) (a n))) → ∃ n, ∀ A, P (σ (H n) A) := by
  have rep (h : List M) (b : N) : ∃ A, b ∈ range (σ h) → σ h A = b := by
    by_cases hb : b ∈ range (σ h)
    · obtain ⟨A, rfl⟩ := hb
      exact ⟨A, fun _ ↦ rfl⟩
    exact ⟨Classical.arbitrary _, fun h ↦ (hb h).elim⟩
  choose r hr using rep
  let c : List N → List M := List.rec [] fun b _ h ↦ r h b :: h
  obtain ⟨e, he⟩ := exists_surjective_nat (List N)
  refine ⟨c ∘ e, fun P hw ↦ ?_⟩
  by_contra! hn
  have hex (l : List N) : ∃ A, ¬ P (σ (c l) A) := by
    obtain ⟨n, rfl⟩ := he l
    exact hn n
  choose A ha using hex
  let b (l) := σ (c l) (A l)
  let L : ℕ → List N := Nat.rec [] fun _ l ↦ b l :: l
  let u (n : ℕ) := r (c (L n)) (b (L n))
  have hp (n) : past u n = c (L n) := by
    induction n with
    | zero => rfl
    | succ n ih => rw [past, ih]
  obtain ⟨n, hn⟩ := hw u
  rw [hp] at hn
  have he : σ (c (L n)) (u n) = b (L n) := hr _ _ (mem_range_self _)
  rw [he] at hn
  exact ha (L n) hn

end TopologyByExample.Alpha.Games
