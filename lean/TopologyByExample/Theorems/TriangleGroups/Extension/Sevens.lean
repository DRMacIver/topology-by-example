/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Extension.Turns

/-!
# Joining two seven-cycles at one letter

For each chain of six generators the seventh power is trivial.
For the concatenated chain of twelve, the thirteenth power is
the central sign.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.TriangleGroups.Extension.SignedChain

variable {E : Type*} [Group E] {z : E} {s : ℕ → E} {n : ℕ}

/-- The remaining generators after the first part of the chain. -/
def drop (s : ℕ → E) (k i : ℕ) := s (k + i)

theorem drop_chain (h : SignedChain z s n) (k r : ℕ) (hk : k + r ≤ n) :
    SignedChain z (drop s k) r where
  central := h.central
  square i hi := h.square (k + i) (by omega)
  far i j hi hj he := h.far (k + i) (k + j) (by omega) (by omega) (by omega)
  braid i hi := h.braid (k + i) (by omega)

theorem front_append (s : ℕ → E) (k r : ℕ) :
    front s (k + r) = front s k * front (drop s k) r := by
  induction r with
  | zero => simp [front]
  | succ r ih => rw [Nat.add_succ, front, ih, front, mul_assoc]; rfl

theorem seventh (h : SignedChain z s n) (hn : 6 ≤ n) (hz : z ^ 2 = 1) :
    front s 6 ^ 7 = 1 := by
  rw [show 7 = 6 + 1 from rfl, h.complete 6 hn, show exponent 6 = 2 * 63 by decide, pow_mul,
    hz, one_pow]

theorem pair (h : SignedChain z s 12) (hz : z ^ 2 = 1) :
    front s 6 ^ 7 = 1 ∧ front (drop s 6) 6 ^ 7 = 1 ∧
      (front s 6 * front (drop s 6) 6) ^ 13 = z := by
  refine ⟨h.seventh (by decide) hz,
    (h.drop_chain 6 6 le_rfl).seventh le_rfl hz, ?_⟩
  rw [← front_append, show 13 = 12 + 1 from rfl, h.complete 12 le_rfl,
    show exponent 12 = 2 * 1111 + 1 by decide, pow_succ, pow_mul, hz, one_pow, one_mul]

end TopologyByExample.TriangleGroups.Extension.SignedChain
