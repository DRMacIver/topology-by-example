/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Step
public import TopologyByExample.Theorems.CellLike.TotalSquare

/-!
# Conjugate squares

Solve the triangular system for the inverse of total square at
a homogeneous input. The n-th component is itself an operation.
The inverse inherits the product formula from total square.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace SqOp

open Cauchy

variable {p q : ℕ} {X : SSet.{0}} {x y : H X}

/-- The identity matrix on elementary degrees. -/
def diagonalOp (p q : ℕ) : SqOp p q := if p = q then step p q else 0

theorem run_diagonal (hx : Pure p x.val) (n : ℕ) :
    (diagonalOp p n).run x = term p x n := by
  unfold diagonalOp term
  split
  · next h => subst n; rw [step_id, run_id, hx.grade_eq]
  · exact run_zero _

/-- Conjugate square with specified input and output degrees. -/
def conjugate (p n : ℕ) : SqOp p n :=
  diagonalOp p n + ∑ i : Fin n, (step i.val n).comp (conjugate p i.val)
termination_by n

/-- All the conjugate squares of a given input. -/
def inverse (p : ℕ) (x : H X) (n : ℕ) : H X := (conjugate p n).run x

theorem graded_inverse (p : ℕ) (x : H X) : Graded (inverse p x) :=
  fun _ ↦ (conjugate _ _).run_pure x

theorem inverse_expand (hx : Pure p x.val) (n : ℕ) :
    inverse p x n = term p x n +
      ∑ i : Fin n, Sq i.val (n - i.val) (inverse p x i.val) := by
  rw [inverse, conjugate, run_add, run_diagonal hx, run_sum]
  congr 1
  apply Finset.sum_congr rfl
  intro i _
  rw [run_comp, run_step i.isLt.le (run_pure _ _)]
  rfl

theorem inverse_total (hx : Pure p x.val) : total (inverse p x) = term p x := by
  funext n
  rw [total_apply (graded_inverse _ _), inverse_expand hx n, add_left_comm, twice_zero,
    add_zero]

theorem inverse_mul (hx : Pure p x.val) (hy : Pure q y.val) :
    inverse (p + q) (x * y) = prod (inverse p x) (inverse q y) := by
  apply total_ext (graded_inverse _ _) ((graded_inverse _ _).prod (graded_inverse _ _))
  rw [total_prod (graded_inverse _ _) (graded_inverse _ _),
    inverse_total (H.pure_mul hx hy), inverse_total hx, inverse_total hy, prod_term]

theorem inverse_zero (x : H X) (h : q < p) : inverse p x q = 0 := by
  rw [inverse, zero_of_lt (conjugate p q) h, run_zero]

theorem inverse_diagonal (hx : Pure p x.val) : inverse p x p = x := by
  rw [inverse_expand hx, Finset.sum_eq_zero, add_zero, term, ite_eq_left rfl]
  intro i _
  rw [inverse_zero x i.isLt, map_zero]

end SqOp

end TopologyByExample.CellLike
