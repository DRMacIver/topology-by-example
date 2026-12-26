/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Localization.Represented

/-!
# Countable choices at Boolean evaluations

The least witness to a represented predicate on natural numbers is readable.
We assign the value zero when the predicate has no witness, so the
construction is total even at evaluations where a hypothesis fails.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Point

open Classical in
/-- First witness, or zero if none exists. -/
def chooseIndex (p : ℕ → Prop) : ℕ := if h : ∃ i, p i then Nat.find h else 0

theorem chooseIndex_spec {p : ℕ → Prop} (h : ∃ i, p i) : p (chooseIndex p) := by
  classical
  rw [chooseIndex, dite_eq_left h]
  exact Nat.find_spec h

theorem chooseIndex_eq_iff (p : ℕ → Prop) (i : ℕ) :
    chooseIndex p = i ↔ (p i ∧ ∀ j < i, ¬ p j) ∨ (0 = i ∧ ¬ ∃ j, p j) := by
  classical
  by_cases h : ∃ i, p i
  · simp [chooseIndex, h, Nat.find_eq_iff]
  · have hi : ¬ p i := fun hi ↦ h ⟨_, hi⟩
    simp [chooseIndex, h, hi]

variable {B : Type u} [CompleteBooleanAlgebra B]

theorem readable_chooseIndex {p : Point B → ℕ → Prop} (h : ∀ i, Represented fun w ↦ p w i) :
    Readable fun w ↦ chooseIndex (p w) := by
  intro i
  simp_rw [chooseIndex_eq_iff]
  refine ((h i).conj ?_).disj ((Represented.const _).conj (Represented.some h).neg)
  exact Represented.all fun j ↦ ((Represented.const (j < i)).conj (h j)).neg.congr
    fun _ ↦ not_and

end TopologyByExample.Forcing.Point
