/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rotation.Associative
public import TopologyByExample.Theorems.Banach.Rotation.PowerRigidity

/-!
# Counting unit contributions in the asymptotic sum

Combining n copies of one gives a monotone multiplicative function.
The strict inequality at two forces power growth.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Rotation.Geometry

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable (G : Geometry E)

/-- Length of an asymptotic sum of n unit vectors. -/
def length : ℕ → ℝ
  | 0 => 0
  | n + 1 => G.combine (length n) 1

theorem length_zero : G.length 0 = 0 := rfl

theorem length_succ (n : ℕ) : G.length (n + 1) = G.combine (G.length n) 1 := rfl

theorem length_one : G.length 1 = 1 := G.zero_left zero_le_one

theorem length_mono : Monotone G.length := monotone_nat_of_le_succ fun n ↦ G.ge_left (G.length n) 1

theorem length_nonneg (n : ℕ) : 0 ≤ G.length n := G.length_mono (Nat.zero_le n)

theorem length_add (m n : ℕ) :
    G.length (m + n) = G.combine (G.length m) (G.length n) := by
  induction n with
  | zero => rw [Nat.add_zero, G.length_zero, G.zero_right (G.length_nonneg m)]
  | succ n ih =>
    rw [← Nat.add_assoc, G.length_succ, ih, G.length_succ,
      G.assoc (G.length_nonneg m) (G.length_nonneg n)]

theorem length_mul (m n : ℕ) : G.length (m * n) = G.length m * G.length n := by
  induction n with
  | zero => rw [Nat.mul_zero, G.length_zero, mul_zero]
  | succ n ih =>
    rw [Nat.mul_succ, G.length_add, ih, G.length_succ,
      ← G.homogeneous (G.length_nonneg m), mul_one]

theorem length_pow (m n : ℕ) : G.length (m ^ n) = G.length m ^ n := by
  induction n with
  | zero => rw [pow_zero, pow_zero, G.length_one]
  | succ n ih => rw [pow_succ, G.length_mul, ih, pow_succ]

theorem exists_length_exponent : ∃ p : ℝ, 0 < p ∧ ∀ n : ℕ, G.length n ^ p = n := by
  apply exists_exponent_of_preserves_pow G.length_mono G.length_zero _ G.length_pow
  rw [show 2 = 1 + 1 from rfl, G.length_succ, G.length_one]
  exact G.one_lt

end TopologyByExample.Banach.Rotation.Geometry
