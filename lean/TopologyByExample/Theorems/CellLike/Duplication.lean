/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.BinaryWeight
public import TopologyByExample.Theorems.CellLike.CauchySquare
public import TopologyByExample.Theorems.CellLike.Detection

/-!
# Duplicating a degree-one factor

The inverse square of a product of p degree-one classes is supported
on integers with binary weight at most p. Consequently, at an output
degree two to a high enough power, replacing one of those factors
by its square does not change the result.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

variable {X : SSet.{0}} {x y : H X} {p q s n : ℕ}

namespace Cauchy

theorem prod_add (u v w : ℕ → H X) : prod (u + v) w = prod u w + prod v w := by
  funext n
  simp only [prod, Pi.add_apply, add_mul, sum_add_distrib]

theorem prod_term_zero (v : ℕ → H X) (x : H X) (h : v (n - p) = 0) :
    prod (term p x) v n = 0 := by
  apply sum_eq_zero
  intro z hz
  rw [mem_antidiagonal] at hz
  by_cases he : p = z.1
  · rw [show z.2 = n - p by omega, h, mul_zero]
  · rw [term, ite_eq_right he, zero_mul]

end Cauchy

namespace SqOp

open Cauchy

theorem inverse_weight (hx : LineProduct p x) (h : inverse p x n ≠ 0) :
    binaryWeight n ≤ p := by
  induction p generalizing x n with
  | zero =>
    by_cases he : n = 0
    · rw [he, binaryWeight_zero]
    rw [inverse, zero_left (conjugate 0 n) (Nat.pos_of_ne_zero he), run_zero] at h
    exact (h rfl).elim
  | succ p ih =>
    obtain ⟨y, z, hy, hz, rfl⟩ := hx.split
    rw [Nat.add_comm p, inverse_mul hy hz.pure, Cauchy.prod] at h
    obtain ⟨i, hi, he⟩ := exists_ne_zero_of_sum_ne_zero h
    have hy' : inverse 1 y i.1 ≠ 0 := fun e ↦ he (by rw [e, zero_mul])
    have hz' : inverse p z i.2 ≠ 0 := fun e ↦ he (by rw [e, mul_zero])
    obtain ⟨k, hk⟩ := inverse_support hy hy'
    rw [← mem_antidiagonal.mp hi, add_comm, hk]
    exact (binaryWeight_add_pow _ _).trans (Nat.succ_le_succ (ih hz hz'))

theorem predecessor_zero (hx : LineProduct p x) (hs : p < s) :
    inverse p x (2 ^ s - 1) = 0 := by
  by_contra h
  have hh := inverse_weight hx h
  rw [binaryWeight_predecessor] at hh
  exact hs.not_ge hh

theorem duplication (hx : Pure 1 x.val) (hy : LineProduct p y) (hs : p < s) :
    inverse (p + 2) (x * x * y) (2 ^ s) = inverse (p + 1) (x * y) (2 ^ s) := by
  rw [Nat.add_comm p 2, Nat.add_comm p 1, inverse_mul hx hy.pure,
    inverse_mul (H.pure_mul hx hx) hy.pure, inverse_line hx, Cauchy.prod_add,
    ← inverse_mul hx hx, Pi.add_apply, prod_term_zero _ _ (predecessor_zero hy hs), zero_add]

theorem inverse_power (hx : Pure 1 x.val) (hp : 0 < p) (hs : p ≤ s) :
    inverse p (x ^ p) (2 ^ s) = x ^ (2 ^ s) := by
  induction p with
  | zero => omega
  | succ p ih =>
    cases p with
    | zero => rw [pow_one, inverse_dyadic hx]
    | succ p =>
      rw [pow_succ', pow_succ' x p, ← mul_assoc,
        duplication hx (LineProduct.pow hx p) (by omega), ← pow_succ']
      exact ih (by omega) (by omega)

end SqOp

end TopologyByExample.CellLike
