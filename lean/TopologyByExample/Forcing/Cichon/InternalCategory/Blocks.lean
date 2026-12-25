/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.InternalCategory.Codes

/-!
# Coding Baire words by binary blocks

The prefix code n ↦ 0ⁿ1 preserves finite extension in both directions.
A binary word can be completed to a whole number of blocks by appending
at most one bit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection.Cantor

open BooleanCategory

/-- A finite binary word. -/
def Binary (s : Word) : Prop := ∀ n ∈ s, n < 2

/-- Add a unary block to the front of a word. -/
def block (s : Word) : ℕ → Word
  | 0 => 1 :: s
  | n + 1 => 0 :: block s n

/-- Concatenate unary blocks, terminating each block with a one. -/
def encode : Word → Word
  | [] => []
  | n :: s => block (encode s) n

private theorem block_length (s : Word) (n : ℕ) :
    (block s n).length = s.length + 1 + n := by
  induction n with
  | zero => simp [block]
  | succ n ih => simp [block, ih, Nat.add_assoc]

theorem length_encode (s : Word) : s.length ≤ (encode s).length := by
  induction s with
  | nil => exact le_rfl
  | cons n s ih =>
    rw [encode, block_length, List.length_cons]
    omega

private theorem block_binary {s : Word} (hs : Binary s) (n : ℕ) : Binary (block s n) := by
  induction n with
  | zero => simpa [block, Binary] using hs
  | succ n ih => simpa [block, Binary] using ih

theorem binary_encode (s : Word) : Binary (encode s) := by
  induction s with
  | nil => simp [Binary, encode]
  | cons n s ih => exact block_binary ih n

private theorem block_prefix (s t : Word) (m n : ℕ) :
    block s m <+: block t n ↔ m = n ∧ s <+: t := by
  induction m generalizing n with
  | zero => cases n <;> simp [block]
  | succ m ih => cases n <;> simp [block, ih]

theorem prefix_encode (s t : Word) : encode s <+: encode t ↔ s <+: t := by
  induction s generalizing t with
  | nil => simp [encode]
  | cons n s ih =>
    cases t with
    | nil =>
      have hn := length_encode (n :: s)
      refine iff_of_false (fun h => ?_) (by simp)
      have he := h.length_le
      simp only [encode, List.length_nil, List.length_cons] at hn he
      omega
    | cons m t => rw [encode, encode, block_prefix, ih, List.cons_prefix_cons]

theorem binary_complete {t : Word} (ht : Binary t) : ∃ s, t <+: encode s := by
  suffices ∃ m s, t <+: encode (m :: s) from
    this.elim fun m ⟨s, hs⟩ => ⟨m :: s, hs⟩
  induction t with
  | nil => exact ⟨0, [], List.nil_prefix⟩
  | cons n t ih =>
    obtain ⟨m, s, hs⟩ := ih fun k hk => ht k (List.mem_cons_of_mem _ hk)
    have hn := ht n (List.mem_cons_self ..)
    have hz : n = 0 ∨ n = 1 := by omega
    rcases hz with rfl | rfl
    · exact ⟨m + 1, s, (List.cons_prefix_cons).mpr ⟨rfl, hs⟩⟩
    · exact ⟨0, m :: s, (List.cons_prefix_cons).mpr ⟨rfl, hs⟩⟩

end TopologyByExample.Forcing.Reflection.Cantor
