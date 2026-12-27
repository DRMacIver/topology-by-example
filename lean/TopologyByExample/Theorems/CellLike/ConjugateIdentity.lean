/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.LineSquares

/-!
# Conjugate square at a large dyadic degree

Fix an output degree two to the s. Below degree s, precomposing
these conjugate squares with an elementary square simply scales
by the corresponding binomial coefficient. Detection reduces to
products of degree-one factors. Move each factor past the square
using the Cartan formula, and discard duplications.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {X : SSet.{0}} {x y : H X} {p q s j : ℕ}

theorem LineProduct.mul (hx : LineProduct p x) (hy : LineProduct q y) :
    LineProduct (p + q) (x * y) := by
  induction p generalizing x with
  | zero => rw [hx.eq_one, one_mul, zero_add]; exact hy
  | succ p ih =>
    obtain ⟨t, z, ht, hz, rfl⟩ := hx.split
    rw [mul_assoc, Nat.succ_add]
    exact cons ht (ih hz)

namespace SqOp

theorem inverse_add (p n : ℕ) (x y : H X) :
    inverse p (x + y) n = inverse p x n + inverse p y n :=
  map_add (conjugate p n).run _ _

theorem inverse_sq_prod (hx : LineProduct p x) (hy : LineProduct q y)
    (hs : p + q + j ≤ s) :
    inverse (p + q + j) (Sq p j x * y) (2 ^ s) =
      p.choose j • inverse (p + q) (x * y) (2 ^ s) := by
  induction p generalizing q j x y with
  | zero =>
    cases j with
    | zero => rw [Sq_zero hx.pure, Nat.choose_zero_right, one_smul, Nat.add_zero]
    | succ j =>
      rw [Sq_unstable _ (Nat.succ_pos _), zero_mul, inverse, map_zero,
        Nat.choose_eq_zero_of_lt (Nat.succ_pos _), zero_smul]
  | succ p ih =>
    cases j with
    | zero => rw [Sq_zero hx.pure, Nat.choose_zero_right, one_smul, Nat.add_zero]
    | succ j =>
      obtain ⟨t, z, ht, hz, rfl⟩ := hx.split
      have h₁ := ih hz (LineProduct.cons ht hy) (j := j + 1) (by omega)
      have h₂ := ih hz (LineProduct.cons ht (LineProduct.cons ht hy)) (j := j) (by omega)
      have hzy := hz.mul hy
      have hd := duplication ht hzy (s := s) (by omega)
      rw [show p + (q + 1) + (j + 1) = p + 1 + q + (j + 1) by omega,
        show p + (q + 1) = p + 1 + q by omega] at h₁
      rw [show p + (q + 1 + 1) + j = p + 1 + q + (j + 1) by omega,
        show p + (q + 1 + 1) = p + q + 2 by omega,
        show z * (t * (t * y)) = t * t * (z * y) by rw [← mul_assoc t, mul_left_comm], hd,
        show p + q + 1 = p + 1 + q by omega,
        ← mul_assoc t z y] at h₂
      rw [mul_left_comm z t y, ← mul_assoc t z y] at h₁
      rw [Sq_line ht hz.pure, add_mul, inverse_add,
        mul_assoc t (Sq p (j + 1) z), mul_left_comm t (Sq p (j + 1) z),
        mul_assoc (t * t) (Sq p j z), mul_left_comm (t * t) (Sq p j z), mul_assoc t t y,
        h₁, h₂, Nat.choose_succ_succ, add_smul, add_comm]

theorem inverse_sq (hx : LineProduct p x) (hs : p + j ≤ s) :
    inverse (p + j) (Sq p j x) (2 ^ s) = p.choose j • inverse p x (2 ^ s) := by
  simpa only [mul_one, Nat.add_zero] using inverse_sq_prod hx (LineProduct.unit X) hs

theorem run_nsmul (a : SqOp p q) (r : ℕ) (x : H X) :
    (r • a).run x = r • a.run x := by
  induction r with
  | zero => rw [zero_smul, zero_smul, run_zero]
  | succ r ih => rw [succ_nsmul, run_add, ih, succ_nsmul]

theorem conjugate_square (hs : p + j ≤ s) :
    (conjugate (p + j) (2 ^ s)).comp (square p j) =
      p.choose j • conjugate p (2 ^ s) := by
  apply line_ext
  intro X x hx
  rw [run_comp, apply_square _ hx.pure, run_nsmul]
  exact inverse_sq hx hs

end SqOp

end TopologyByExample.CellLike
