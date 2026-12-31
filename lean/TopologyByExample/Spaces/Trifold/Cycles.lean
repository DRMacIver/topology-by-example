/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Trifold.Labels

/-!
# Two parallel changes of letters

Two seven-cycles and two double transpositions describe both
generators. Simultaneous conjugacy of the two pairs ensures
that the commutators receive the same sign in a central extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Equiv Equiv.Perm
open scoped commutatorElement

namespace TopologyByExample.TriangleGroups.Trifold

open Letters

/-- The first seven-cycle. -/
def b₁ : Perm (Fin 17) where
  toFun := ![0, 1, 2, 3, 4, 5, 6, 7, 8, 13, 14, 11, 16, 12, 9, 10, 15]
  invFun := ![0, 1, 2, 3, 4, 5, 6, 7, 8, 14, 15, 11, 13, 9, 10, 16, 12]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

/-- The second seven-cycle. -/
def b₂ : Perm (Fin 17) where
  toFun := ![4, 0, 2, 7, 8, 5, 1, 6, 3, 9, 10, 11, 12, 13, 14, 15, 16]
  invFun := ![1, 6, 2, 8, 0, 5, 7, 3, 4, 9, 10, 11, 12, 13, 14, 15, 16]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

/-- A change of two entries, introducing an overlap with the second cycle. -/
def t₁ : Perm (Fin 17) := swap 12 8 * swap 15 11

/-- A change of two entries in the second cycle. -/
def t₂ : Perm (Fin 17) := swap 6 2 * swap 0 5

/-- An even permutation mapping the first pair to the second. -/
def exchange : Perm (Fin 17) :=
  swap 0 9 * swap 9 3 * swap 3 12 * swap 12 6 * swap 6 15 *
  swap 1 10 * swap 10 4 * swap 4 13 * swap 13 7 * swap 7 16 *
  swap 2 11 * swap 11 5 * swap 5 14 * swap 14 8

theorem exchange_mem : exchange ∈ G := by
  rw [exchange, mem_alternatingGroup]
  simp (disch := decide) only [map_mul, sign_swap]
  decide

theorem t₁_mem : t₁ ∈ G := by
  rw [t₁, mem_alternatingGroup, map_mul, sign_swap (by decide), sign_swap (by decide)]
  decide

theorem b₁_seven : b₁ ^ 7 = 1 := by apply Equiv.ext; decide +kernel

theorem b₁_mem : b₁ ∈ G := by
  rw [mem_alternatingGroup]
  have he := congrArg sign b₁_seven
  rw [map_pow, map_one] at he
  generalize sign b₁ = s at he ⊢
  revert s
  decide

theorem exchange_b : exchange * b₁ * exchange⁻¹ = b₂ := by
  apply Equiv.ext
  decide +kernel

theorem exchange_t : exchange * t₁ * exchange⁻¹ = t₂ := by
  apply Equiv.ext
  decide +kernel

theorem cycle_product : b₁ * b₂ = B := by apply Equiv.ext; decide +kernel

theorem changes : ⁅t₁, b₁⁆ * ⁅t₂, b₂⁆ = A := by apply Equiv.ext; decide +kernel

theorem change_cube : ⁅t₁, b₁⁆ ^ 3 = 1 := by apply Equiv.ext; decide +kernel

theorem cycle_comm : Commute b₁ b₂ := by
  change b₁ * b₂ = b₂ * b₁
  apply Equiv.ext
  decide +kernel

theorem changes_comm : Commute ⁅t₁, b₁⁆ ⁅t₂, b₂⁆ := by
  change ⁅t₁, b₁⁆ * ⁅t₂, b₂⁆ = ⁅t₂, b₂⁆ * ⁅t₁, b₁⁆
  apply Equiv.ext
  decide +kernel

theorem cycle_change_comm : Commute b₁ ⁅t₂, b₂⁆ := by
  change b₁ * ⁅t₂, b₂⁆ = ⁅t₂, b₂⁆ * b₁
  apply Equiv.ext
  decide +kernel

end TopologyByExample.TriangleGroups.Trifold
