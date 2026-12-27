/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SUnit.Interface
public import Mathlib.NumberTheory.Height.NumberField

/-!
# The unit equation outside a finite set of places

A solution is represented by its first coordinate. Both it and its complement have
absolute value one at every finite place outside the chosen set. The closed unit balls
there are subrings and contain every value of an integer polynomial on such a unit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set NumberField Polynomial

namespace TopologyByExample.UnitEquation

variable {K : Type*} [Field K] [NumberField K]

/-- First coordinates of solutions of the S-unit equation, with all archimedean places
understood to be in the allowed support. -/
def sUnitSolutions (S : Finset (FinitePlace K)) : Set K :=
  {x | x ≠ 0 ∧ 1 - x ≠ 0 ∧ ∀ v : FinitePlace K, v ∉ S → v x = 1 ∧ v (1 - x) = 1}

/-- The closed unit ball at a finite place is a subring of the number field. -/
def integralAt (v : FinitePlace K) : Subring K where
  carrier := {x | v x ≤ 1}
  zero_mem' := by simp
  one_mem' := by simp
  add_mem' {x y} hx hy := (v.add_le x y).trans (max_le hx hy)
  neg_mem' {x} hx := by
    change v (-x) ≤ 1
    rwa [map_neg_eq_map]
  mul_mem' {x y} hx hy := by
    change v (x * y) ≤ 1
    rw [map_mul]
    exact (mul_le_of_le_one_left (v.val.nonneg _) hx).trans hy

/-- Membership in the valuation ring at a finite place. -/
theorem mem_integralAt {v : FinitePlace K} {x : K} : x ∈ integralAt v ↔ v x ≤ 1 := Iff.rfl

omit [NumberField K] in
/-- Integer polynomials preserve any subring of a field. -/
theorem aeval_mem_subring {R : Subring K} {x : K} (hx : x ∈ R) (P : ℤ[X]) :
    aeval x P ∈ R := by
  induction P using Polynomial.induction_on' with
  | add p q hp hq =>
    rw [map_add]
    exact R.add_mem hp hq
  | monomial n a =>
    rw [← C_mul_X_pow_eq_monomial, map_mul, map_pow, aeval_C, aeval_X]
    exact R.mul_mem (intCast_mem R a) (R.pow_mem hx n)

/-- The auxiliary expressions are integral away from the designated places. -/
theorem aux_integral {S : Finset (FinitePlace K)} {x y : K} (hx : x ∈ sUnitSolutions S)
    (hy : y ∈ sUnitSolutions S) (P Q : ℤ[X]) {v : FinitePlace K} (hv : v ∉ S) :
    v (aeval x P + aeval x Q * y) ≤ 1 := by
  have hxv : x ∈ integralAt v := (hx.2.2 v hv).1.le
  have hyv : y ∈ integralAt v := (hy.2.2 v hv).1.le
  exact mem_integralAt.mp ((integralAt v).add_mem (aeval_mem_subring hxv P)
    ((integralAt v).mul_mem (aeval_mem_subring hxv Q) hyv))

end TopologyByExample.UnitEquation
