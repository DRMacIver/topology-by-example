/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Group

/-!
# Three-generator reflection groups for hyperbolic triangles

The cyclic numbering of the walls and vertices is zero-based. The
rotation at a vertex is the product of the opposite two reflections.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Subgroup

namespace TopologyByExample.TriangleGroups

/-- Triples of pairwise coprime orders with the last two at least seven.
This bound gives a uniform elementary test for hyperbolicity. -/
structure Signature where
  /-- The three rotation orders. -/
  n : Fin 3 → ℕ
  /-- Even the shortest orbit is nontrivial. -/
  two : ∀ i, 2 ≤ n i
  /-- The second and third angles are at most π/7. -/
  seven : ∀ i, i ≠ 0 → 7 ≤ n i
  /-- The orders are relatively prime in pairs. -/
  coprime : ∀ i j, i ≠ j → (n i).Coprime (n j)

namespace Signature

/-- The first signature of the surface construction. -/
@[expose] def first : Signature where
  n := ![2, 17, 55]
  two := by decide
  seven := by decide
  coprime := by decide +kernel

/-- The second signature of the surface construction. -/
@[expose] def second : Signature where
  n := ![3, 7, 13]
  two := by decide
  seven := by decide
  coprime := by decide +kernel

theorem disjoint : ∀ i j, (first.n i).Coprime (second.n j) := by decide +kernel

variable (t : Signature)

/-- The reflection orders for the three walls. -/
@[expose] def matrix : CoxeterMatrix (Fin 3) where
  M := Matrix.of fun i j ↦ if i = j then 1 else t.n (-(i + j))
  isSymm := by
    ext i j
    simp only [Matrix.transpose_apply, Matrix.of_apply, eq_comm (a := j)]
    rw [(by decide : ∀ i j : Fin 3, i + j = j + i) j i]
  diagonal i := ite_eq_left rfl
  off_diagonal i j h := by
    simp only [Matrix.of_apply, ite_eq_right h]
    exact ne_of_gt (t.two _)

/-- The full reflection group. -/
abbrev W := t.matrix.Group

/-- Reflection across wall number i. -/
abbrev s (i : Fin 3) : t.W := t.matrix.simple i

@[simp] theorem self (i) : t.s i * t.s i = 1 :=
  t.matrix.toCoxeterSystem.simple_mul_simple_self i

@[simp] theorem inv (i) : (t.s i)⁻¹ = t.s i :=
  t.matrix.toCoxeterSystem.inv_simple i

@[simp] theorem cancel (i) (w : t.W) : t.s i * (t.s i * w) = w :=
  t.matrix.toCoxeterSystem.simple_mul_simple_cancel_left i

@[simp] theorem cancel' (i) (w : t.W) : w * t.s i * t.s i = w :=
  t.matrix.toCoxeterSystem.simple_mul_simple_cancel_right i

theorem matrix_pair (i : Fin 3) : t.matrix (i + 1) (i + 2) = t.n i := by
  change (if i + 1 = i + 2 then 1 else t.n (-((i + 1) + (i + 2)))) = _
  rw [ite_eq_right ((by decide : ∀ i : Fin 3, i + 1 ≠ i + 2) i),
    (by decide : ∀ i : Fin 3, -((i + 1) + (i + 2)) = i) i]

/-- Parity of a reflection word. -/
@[expose] def parity : t.W →* ℤˣ :=
  t.matrix.toCoxeterSystem.lift ⟨fun _ ↦ -1, fun _ _ ↦ by simp⟩

@[simp] theorem parity_s (i : Fin 3) : t.parity (t.s i) = -1 :=
  t.matrix.toCoxeterSystem.lift_apply_simple (f := fun _ ↦ (-1 : ℤˣ))
    (fun _ _ ↦ by simp) i

/-- The subgroup of orientation-preserving words. -/
abbrev D := t.parity.ker

/-- Rotation about a vertex. -/
@[expose] def rot (i : Fin 3) : t.D :=
  ⟨t.s (i + 1) * t.s (i + 2), by simp [MonoidHom.mem_ker]⟩

theorem rot_pow (i : Fin 3) : t.rot i ^ t.n i = 1 := by
  apply Subtype.ext
  rw [Subgroup.coe_pow, ← matrix_pair]
  exact t.matrix.toCoxeterSystem.simple_mul_simple_pow (i + 1) (i + 2)


theorem rot_product (i : Fin 3) : t.rot i * t.rot (i + 1) * t.rot (i + 2) = 1 := by
  apply Subtype.ext
  change t.s (i + 1) * t.s (i + 2) * (t.s (i + 1 + 1) * t.s (i + 1 + 2)) *
    (t.s (i + 2 + 1) * t.s (i + 2 + 2)) = 1
  rw [(by decide : ∀ i : Fin 3, i + 1 + 1 = i + 2) i,
    (by decide : ∀ i : Fin 3, i + 1 + 2 = i) i, (by decide : ∀ i : Fin 3, i + 2 + 1 = i) i,
    (by decide : ∀ i : Fin 3, i + 2 + 2 = i + 1) i]
  simp [mul_assoc]

theorem rot_two : t.rot 2 = (t.rot 0 * t.rot 1)⁻¹ :=
  eq_inv_of_mul_eq_one_right (t.rot_product 0)

end Signature

end TopologyByExample.TriangleGroups
