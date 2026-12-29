/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Extension.Braid

/-!
# Powers of an ordered product of lifted transpositions

Separate each factor of a power into a shorter prefix and the
last generator. Moving the latter generators to the right leaves
a descending tail, cancelled by one more copy of the product.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.TriangleGroups.Extension.SignedChain

variable {E : Type*} [Group E] {z : E} {s : ℕ → E} {n : ℕ} (h : SignedChain z s n)

/-- Sign exponent accumulated by moving the last generator to the right. -/
def crossings (r : ℕ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => crossings r k + (r - 2) * k

/-- Sign exponent after a complete turn on one more letter than generators. -/
def exponent : ℕ → ℕ
  | 0 => 0
  | r + 1 => crossings (r + 1) (r + 1) + exponent r + (r + 1)

include h

private theorem shift_back (r i k : ℕ) (hr : r ≤ n) (hi : i + k < r) :
    back s (i + 1) k * front s r = z ^ ((r - 2) * k) * (front s r * back s i k) := by
  induction k with
  | zero => simp [back]
  | succ k ih =>
    rw [back, back, mul_assoc, ih (by omega), h.slide, ← mul_assoc (s (i + 1 + k)),
      show i + 1 + k = i + k + 1 by omega, h.shift r (i + k) hr (by omega),
      mul_assoc, ← mul_assoc (z ^ ((r - 2) * k)), ← pow_add, Nat.mul_succ, mul_assoc]

private theorem separate (r k : ℕ) (hr : r + 1 ≤ n) (hk : k ≤ r + 1) :
    front s (r + 1) ^ k =
      z ^ crossings (r + 1) k * (front s r ^ k * back s (r + 1 - k) k) := by
  induction k with
  | zero => simp [crossings, back]
  | succ k ih =>
    rw [pow_succ, ih (by omega), show r + 1 - k = r - k + 1 by omega, mul_assoc,
      mul_assoc, h.shift_back (r + 1) (r - k) k hr (by omega), h.slide,
      ← mul_assoc (z ^ crossings (r + 1) k), ← pow_add, ← crossings, front,
      show r + 1 - (k + 1) = r - k by omega, back, show r - k + k = r by omega,
      pow_succ, mul_assoc, mul_assoc]

private theorem cancel (r : ℕ) (hr : r ≤ n) :
    back s 0 r * front s r = z ^ r := by
  induction r with
  | zero => simp [back, front]
  | succ r ih =>
    rw [back, front, Nat.zero_add, mul_assoc, ← mul_assoc (back s 0 r), ih (by omega),
      h.slide, ← sq, h.square r (by omega), pow_succ]

theorem complete (r : ℕ) (hr : r ≤ n) :
    front s r ^ (r + 1) = z ^ exponent r := by
  induction r with
  | zero => simp [front, exponent]
  | succ r ih =>
    rw [pow_succ, h.separate r (r + 1) hr le_rfl, Nat.sub_self, mul_assoc, mul_assoc,
      h.cancel _ hr, ih (by omega), exponent]
    simp only [pow_add, mul_assoc]

end TopologyByExample.TriangleGroups.Extension.SignedChain
