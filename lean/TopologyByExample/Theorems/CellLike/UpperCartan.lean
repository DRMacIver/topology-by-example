/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Cartan
public import Mathlib.Algebra.BigOperators.NatAntidiagonal

/-!
# Cartan formula in upper indexing

Instability removes the extra indices on both sides when reversing the two
diagonals of orders p and q.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

variable {X : SSet.{0}} {x y : H X} {p q i j : ℕ}

theorem Sq_sub (x : H X) (h : j ≤ p) : Sq p (p - j) x = sq j x := by
  rw [Sq, ite_eq_left (Nat.sub_le _ _), Nat.sub_sub_self h]

theorem sq_sub (x : H X) (h : j ≤ p) : sq (p - j) x = Sq p j x := by
  rw [Sq, ite_eq_left h]

theorem sq_mul_bound (hx : Pure p x.val) (hy : Pure q y.val)
    (h : sq i x * sq j y ≠ 0) : i ≤ p ∧ j ≤ q := by
  constructor
  · by_contra! hh
    exact h (by rw [sq_unstable hx hh, zero_mul])
  · by_contra! hh
    exact h (by rw [sq_unstable hy hh, mul_zero])

theorem Sq_mul_bound (h : Sq p i x * Sq q j y ≠ 0) : i ≤ p ∧ j ≤ q := by
  constructor
  · by_contra! hh
    exact h (by rw [Sq_unstable x hh, zero_mul])
  · by_contra! hh
    exact h (by rw [Sq_unstable y hh, mul_zero])

open Finset

/-- Cartan formula for squares of superscript i on a product of homogeneous classes. -/
theorem Sq_mul (i : ℕ) (hx : Pure p x.val) (hy : Pure q y.val) :
    Sq (p + q) i (x * y) =
      ∑ t ∈ antidiagonal i, Sq p t.1 x * Sq q t.2 y := by
  by_cases h : i ≤ p + q
  · rw [← sq_sub _ h, sq_mul]
    refine sum_bij_ne_zero
      (fun j _ _ ↦ (p - j.val, q - (p + q - i - j.val))) ?_ ?_ ?_ ?_
    · intro j _ hj
      have := sq_mul_bound hx hy hj
      rw [mem_antidiagonal]
      dsimp
      omega
    · intro j _ hj k _ hk e
      have ej := sq_mul_bound hx hy hj
      have ek := sq_mul_bound hx hy hk
      exact Fin.ext (by have := (Prod.mk.inj e).1; omega)
    · rintro ⟨a, b⟩ ht he
      rw [mem_antidiagonal] at ht
      change a + b = i at ht
      obtain ⟨ha, hb⟩ := Sq_mul_bound he
      change a ≤ p at ha
      change b ≤ q at hb
      refine ⟨⟨p - a, by omega⟩, mem_univ _, ?_, ?_⟩
      · rw [show p + q - i - (p - a) = q - b by omega, sq_sub x ha, sq_sub y hb]
        exact he
      · exact Prod.ext (by dsimp; omega) (by dsimp; omega)
    · intro j _ hj
      obtain ⟨ha, hb⟩ := sq_mul_bound hx hy hj
      rw [Sq_sub x ha, Sq_sub y hb]
  · rw [Sq_unstable _ (not_le.mp h)]
    symm
    refine sum_eq_zero fun t ht ↦ ?_
    rw [mem_antidiagonal] at ht
    by_contra he
    have := Sq_mul_bound he
    omega

end TopologyByExample.CellLike
