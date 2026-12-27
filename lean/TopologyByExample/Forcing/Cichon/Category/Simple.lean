/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Category.Represented
public import Mathlib.Data.Nat.Find

/-!
# Represented countable searches

The first integer passing a represented test is readable, even if existence
of a witness is only known on part of the Boolean algebra.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Point

variable {B : Type u} [CompleteBooleanAlgebra B]

open Classical in
/-- The first natural with the specified property, with default zero. -/
def first (p : ℕ → Prop) : ℕ :=
  if h : ∃ i, p i then Nat.find h else 0

theorem first_spec {p : ℕ → Prop} (h : ∃ i, p i) : p (first p) := by
  classical
  rw [first, dite_eq_left h]
  exact Nat.find_spec h

theorem first_le {p : ℕ → Prop} {k : ℕ} (h : p k) : first p ≤ k := by
  classical
  have he := Exists.intro k h
  rw [first, dite_eq_left he]
  exact Nat.find_min' he h

theorem Readable.first {p : Point B → ℕ → Prop} (h : ∀ i, Represented (fun w => p w i)) :
    Readable (fun w => Point.first (p w)) := by
  classical
  intro k
  refine (((h k).conj (Represented.all fun i =>
    (Represented.const (i < k)).imp (h i).neg)).disj
    ((Represented.some h).neg.conj (Represented.const (0 = k)))).congr ?_
  intro w
  dsimp only [Point.first]
  split
  next h₀ => simp only [Nat.find_eq_iff, h₀, not_true_eq_false, false_and, or_false]
  next h₀ =>
    have hk : ¬ p w k := fun hk => h₀ ⟨k, hk⟩
    simp only [hk, h₀, false_and, not_false_eq_true, true_and, false_or]

end TopologyByExample.Forcing.Point
