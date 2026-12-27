/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Duplication
public import Mathlib.Data.Nat.Choose.Basic

/-!
# Squares on powers of a degree-one class

The Cartan formula reduces to the Pascal rule. These binomial
coefficients give the action on the cohomology of the degree-one
classifier, and also occur in the conjugate-square identity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

variable {X : SSet.{0}} {x y : H X} {p q j : ℕ}

theorem Sq_line (hx : Pure 1 x.val) (hy : Pure p y.val) (j : ℕ) :
    Sq (p + 1) (j + 1) (x * y) =
      x * Sq p (j + 1) y + (x * x) * Sq p j y := by
  rw [Nat.add_comm p, Sq_mul _ hx hy, Finset.Nat.sum_antidiagonal_succ, Sq_zero hx]
  congr 1
  rw [sum_eq_single_of_mem (0, j) (mem_antidiagonal.mpr (zero_add j))]
  · exact congrArg (fun z ↦ z * Sq p j y) (Sq_top _ _)
  · intro z hz he
    rw [mem_antidiagonal] at hz
    have h : 1 < z.1 + 1 := by
      by_contra hn
      exact he (Prod.ext (by dsimp; omega) (by dsimp; omega))
    rw [Sq_unstable _ h, zero_mul]

theorem Sq_power (hx : Pure 1 x.val) (p j : ℕ) :
    Sq p j (x ^ p) = p.choose j • x ^ (p + j) := by
  induction p generalizing j with
  | zero =>
    cases j with
    | zero => rw [Sq_zero (LineProduct.pow hx _).pure, Nat.choose_zero_right, one_smul]
    | succ j =>
      rw [Sq_unstable _ (Nat.succ_pos _), Nat.choose_eq_zero_of_lt (Nat.succ_pos _),
        zero_smul]
  | succ p ih =>
    cases j with
    | zero => rw [Sq_zero (LineProduct.pow hx _).pure, Nat.choose_zero_right, one_smul]
    | succ j =>
      rw [pow_succ' x p, Sq_line hx (LineProduct.pow hx p).pure, ih, ih,
        mul_smul_comm, mul_smul_comm, ← pow_two,
        ← pow_succ', ← pow_add, Nat.choose_succ_succ, add_smul, add_comm,
        show p + (j + 1) + 1 = p + 1 + (j + 1) by omega,
        show 2 + (p + j) = p + 1 + (j + 1) by omega]

theorem sq_power (hx : Pure 1 x.val) (h : j ≤ p) :
    sq j (x ^ p) = p.choose (p - j) • x ^ (p + p - j) := by
  rw [← Sq_sub _ h, Sq_power hx, Nat.add_sub_assoc h]

end TopologyByExample.CellLike
