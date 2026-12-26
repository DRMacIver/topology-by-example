/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.NumberTheory.Height.Basic

/-!
# Product formula inputs for the unit equation

The places are listed with their multiplicities. At omitted places the two
units have absolute value one, and integer polynomials in them have absolute
value at most one. These are the only product formula estimates we need.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Polynomial

namespace TopologyByExample.UnitEquation

variable {K : Type*} [Field K]

/-- A finite list of places containing enough information to prove
finiteness for the given set of solutions. -/
structure Places (S : Set K) (N : ℕ) where
  /-- Absolute values, including repetitions for archimedean weights. -/
  val : Fin N → AbsoluteValue K ℝ
  /-- Neither of the two terms vanishes. -/
  nonzero : ∀ x ∈ S, x ≠ 0 ∧ 1 - x ≠ 0
  /-- The logarithmic product formulas. -/
  balance : ∀ x ∈ S, (∑ i, Real.log (val i x)) = 0 ∧
    (∑ i, Real.log (val i (1 - x))) = 0
  /-- Algebraic integrality away from the given places. -/
  lower : ∀ x ∈ S, ∀ y ∈ S, ∀ P Q : ℤ[X], aeval x P + aeval x Q * y ≠ 0 →
    0 ≤ ∑ i, Real.log (val i (aeval x P + aeval x Q * y))
  /-- Northcott finiteness for the usual logarithmic height. -/
  northcott : ∀ B : ℝ, {x ∈ S | (∑ i, Real.log (max 1 (val i x))) ≤ B}.Finite

end TopologyByExample.UnitEquation
