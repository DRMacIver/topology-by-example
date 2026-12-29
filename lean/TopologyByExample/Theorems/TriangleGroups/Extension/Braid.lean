/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.Commutator.Basic

/-!
# Shifting along a chain of adjacent transpositions

The chosen lifts have a common central square. Distant generators
commute up to this square and consecutive generators satisfy the
ordinary braid relation. Conjugating by a prefix therefore shifts
an index and introduces one sign for each distant crossing.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.TriangleGroups.Extension

variable {E : Type*} [Group E]

/-- Multiplication rules for lifts of adjacent transpositions with a common
disjoint transposition appended to each of them. -/
structure SignedChain (z : E) (s : ℕ → E) (n : ℕ) : Prop where
  /-- The common square commutes with the group. -/
  central : ∀ x, Commute z x
  /-- Every generator has that square. -/
  square : ∀ i, i < n → s i ^ 2 = z
  /-- Distant generators commute up to the common square. -/
  far : ∀ i j, i < n → j < n → i + 1 < j ∨ j + 1 < i → s i * s j = z * (s j * s i)
  /-- Adjacent generators braid. -/
  braid : ∀ i, i + 1 < n → s i * s (i + 1) * s i = s (i + 1) * s i * s (i + 1)

namespace SignedChain

/-- The ordered product of the first generators. -/
def front (s : ℕ → E) : ℕ → E
  | 0 => 1
  | i + 1 => front s i * s i

/-- A product running backwards along an interval of the index set. -/
def back (s : ℕ → E) (i : ℕ) : ℕ → E
  | 0 => 1
  | k + 1 => s (i + k) * back s i k

theorem back_last (s : ℕ → E) (i k : ℕ) :
    back s i (k + 1) = back s (i + 1) k * s i := by
  induction k with
  | zero => simp [back]
  | succ k ih =>
    rw [back, ih, back, show i + (k + 1) = (i + 1) + k by omega, mul_assoc]

variable {z : E} {s : ℕ → E} {n : ℕ} (h : SignedChain z s n)

include h

theorem slide (x y : E) (k : ℕ) : x * (z ^ k * y) = z ^ k * (x * y) := by
  rw [← mul_assoc, ((h.central x).pow_left k).symm.eq, mul_assoc]

theorem slide_one (x y : E) : x * (z * y) = z * (x * y) := by
  rw [← mul_assoc, (h.central x).symm.eq, mul_assoc]

private theorem distant (r i : ℕ) (hr : r < i) (hi : i < n) :
    s i * front s r = z ^ r * (front s r * s i) := by
  induction r with
  | zero => simp [front]
  | succ r ih =>
    rw [front, ← mul_assoc, ih (by omega), mul_assoc, mul_assoc, h.far i r hi
      (by omega) (.inr hr), h.slide_one, pow_succ, mul_assoc,
      mul_assoc]

theorem shift (r i : ℕ) (hr : r ≤ n) (hi : i + 1 < r) :
    s (i + 1) * front s r = z ^ (r - 2) * (front s r * s i) := by
  induction r with
  | zero => omega
  | succ r ih =>
    by_cases hl : i + 1 < r
    · rw [front, ← mul_assoc, ih (by omega) hl, mul_assoc, mul_assoc,
        h.far i r (by omega) (by omega) (.inl hl)]
      rw [h.slide_one, ← mul_assoc (z ^ (r - 2)), ← pow_succ,
        show r - 2 + 1 = r + 1 - 2 by omega, mul_assoc (front s r)]
    have he : r = i + 1 := by omega
    subst r
    rw [front, front, ← mul_assoc, ← mul_assoc, h.distant i (i + 1) (by omega) (by omega)]
    simp only [mul_assoc, show i + 1 + 1 - 2 = i by omega]
    rw [← mul_assoc (s (i + 1)), ← h.braid i (by omega), mul_assoc]

end SignedChain

end TopologyByExample.TriangleGroups.Extension
