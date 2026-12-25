/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Category.Codes
public import Mathlib.Data.Nat.Pairing

/-!
# A real code for a sequence of dense open sets

A code selects finite words by nonzero coordinates. Invalid codes represent
the empty set. The indices of the tests use a fixed pairing of naturals
and an explicit recursion on words.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

open BooleanCategory

/-- The index of a finite sequence of natural numbers. -/
def wordIndex : Word → ℕ
  | [] => 0
  | n :: s => Nat.pair n (wordIndex s) + 1

theorem wordIndex_injective : Function.Injective wordIndex := by
  intro s
  induction s with
  | nil =>
    intro t h
    cases t with
    | nil => rfl
    | cons => simp [wordIndex] at h
  | cons n s ih =>
    intro t h
    cases t with
    | nil => simp [wordIndex] at h
    | cons m t =>
      have he := congrArg Nat.unpair (Nat.succ.inj h)
      change (Nat.pair n (wordIndex s)).unpair = (Nat.pair m (wordIndex t)).unpair at he
      rw [Nat.unpair_pair, Nat.unpair_pair, Prod.mk.injEq] at he
      rw [he.1, ih he.2]

/-- The coordinate testing whether s is included at stage n. -/
def testIndex (n : ℕ) (s : Word) : ℕ := Nat.pair n (wordIndex s)

theorem testIndex_injective {n m : ℕ} {s t : Word} (he : testIndex n s = testIndex m t) :
    n = m ∧ s = t := by
  have h := congrArg Nat.unpair he
  rw [testIndex, testIndex, Nat.unpair_pair, Nat.unpair_pair, Prod.mk.injEq] at h
  exact ⟨h.1, wordIndex_injective h.2⟩

/-- Select the words prescribed by a real. -/
def wordCode (c : ℕ → ℕ) : Code := fun n s => c (testIndex n s) ≠ 0

/-- Membership in the meagre set of a real code. -/
def MeagreRegion (c x : ℕ → ℕ) : Prop :=
  (wordCode c).Dense ∧ (wordCode c).Misses x

open Classical in
/-- Encode a sequence of word families as a real. -/
def writeCode (C : Code) (i : ℕ) : ℕ :=
  if ∃ n s, testIndex n s = i ∧ C n s then 1 else 0

theorem wordCode_writeCode (C : Code) : wordCode (writeCode C) = C := by
  funext n s
  apply propext
  unfold wordCode writeCode
  split
  next h =>
    obtain ⟨m, t, he, hc⟩ := h
    obtain ⟨rfl, rfl⟩ := testIndex_injective he
    exact iff_of_true (by decide) hc
  next h => exact iff_of_false (fun hn => hn rfl) fun hc => h ⟨n, s, rfl, hc⟩

end TopologyByExample.Forcing.Reflection
