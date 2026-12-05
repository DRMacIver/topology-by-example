/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.8: addition, multiplication and exponentiation of ordinals

The item says that the three ordinal operations are well-defined binary operations on the ordinals. Each
operation is defined by recursion on its second argument, through the book's clauses (the glossary
predicates `IsOrdinalAddClauses`, `IsOrdinalMulClauses` and `IsOrdinalPowClauses`). We read "well-defined"
as existence and uniqueness of an operation satisfying those clauses. For addition and multiplication the
statements say that this unique operation is Mathlib's `+` and `*`. For exponentiation the book's clauses
give `0 ^ ω = 1` (the limit clause takes the supremum of the values `0 ^ n`, which include `0 ^ 0 = 1`),
whereas Mathlib's `^` gives `0` at base `0` and a limit. So the statements say that the book's operation is
unique and agrees with Mathlib's `^` whenever the base is non-zero, and do not claim that Mathlib's `^`
satisfies the clauses at base `0`. The class of all ordinals is the type `Ordinal.{u}` here, as in the
glossary. The item's proof, which uses the Transfinite Recursion Theorem (3.7), is not formalized in this
file. No part of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.8 (addition). There is exactly one binary operation on the ordinals that satisfies the
book's clauses for addition. -/
theorem ordinal_addition_exists_unique_operation :
    ∃! f : Ordinal.{u} → Ordinal.{u} → Ordinal.{u}, IsOrdinalAddClauses f := by
  sorry

/-- Halbeisen 3.8 (addition). The operation with the book's clauses for addition is Mathlib's addition,
and no other operation satisfies those clauses. -/
theorem ordinal_addition_is_mathlib_addition :
    IsOrdinalAddClauses (· + ·) ∧
      ∀ f : Ordinal.{u} → Ordinal.{u} → Ordinal.{u}, IsOrdinalAddClauses f → f = (· + ·) := by
  sorry

/-- Halbeisen 3.8 (multiplication). There is exactly one binary operation on the ordinals that satisfies
the book's clauses for multiplication. -/
theorem ordinal_multiplication_exists_unique_operation :
    ∃! f : Ordinal.{u} → Ordinal.{u} → Ordinal.{u}, IsOrdinalMulClauses f := by
  sorry

/-- Halbeisen 3.8 (multiplication). The operation with the book's clauses for multiplication is Mathlib's
multiplication, and no other operation satisfies those clauses. -/
theorem ordinal_multiplication_is_mathlib_multiplication :
    IsOrdinalMulClauses (· * ·) ∧
      ∀ f : Ordinal.{u} → Ordinal.{u} → Ordinal.{u}, IsOrdinalMulClauses f → f = (· * ·) := by
  sorry

/-- Halbeisen 3.8 (exponentiation). There is exactly one binary operation on the ordinals that satisfies
the book's clauses for exponentiation. -/
theorem ordinal_exponentiation_exists_unique_operation :
    ∃! f : Ordinal.{u} → Ordinal.{u} → Ordinal.{u}, IsOrdinalPowClauses f := by
  sorry

/-- Halbeisen 3.8 (exponentiation). Every operation satisfying the book's clauses for exponentiation agrees
with Mathlib's exponentiation whenever the base is non-zero. -/
theorem ordinal_exponentiation_agrees_with_mathlib_of_ne_zero :
    ∀ f : Ordinal.{u} → Ordinal.{u} → Ordinal.{u}, IsOrdinalPowClauses f →
      ∀ a b : Ordinal.{u}, a ≠ 0 → f a b = a ^ b := by
  sorry

end Halbeisen
