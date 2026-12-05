/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.S.cardinal_arithmetic_laws: laws of cardinal arithmetic

The item lists, as examples, six laws of cardinal arithmetic for arbitrary cardinals: commutativity of addition and
of multiplication, monotonicity of addition and of multiplication in the right-hand argument (with the left factor
fixed), and the two exponent laws for `2 ^ _`. Each law becomes one theorem below, stated on Mathlib's `Cardinal`
with the book's operations (cardinal addition, multiplication and exponentiation, Basic and Chapter 3). The book
gives the exponent law `2^(m+n) = 2^m · 2^n` a proof by splitting a power set along a disjoint union. Here each law
is proved by the Mathlib lemma of the same content (`add_comm`, `mul_comm`, the monotonicity of `+` and `*` in the
right argument, `Cardinal.power_add` and `Cardinal.power_mul`), not by reproducing that argument.

The statements are universe-polymorphic, since they concern arbitrary cardinals. The Lean numeral `2` is the
cardinal `2`. The book's ZF setting is not restricted here: Lean's choice is available, and every cardinal is
well-orderable, so no hypothesis is added.

The book's sentence is an open-ended list of examples. Each displayed law is stated; the list is not extended.
Nothing from the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 5.S.cardinal_arithmetic_laws. Addition of cardinals is commutative. -/
theorem add_comm_of_cardinals (m n : Cardinal.{u}) : m + n = n + m :=
  add_comm m n

/-- Halbeisen 5.S.cardinal_arithmetic_laws. Multiplication of cardinals is commutative. -/
theorem mul_comm_of_cardinals (m n : Cardinal.{u}) : m * n = n * m :=
  mul_comm m n

/-- Halbeisen 5.S.cardinal_arithmetic_laws. Addition of cardinals is monotone in the right argument. -/
theorem add_le_add_left_of_cardinal_le (m n p : Cardinal.{u}) (h : m ≤ n) : p + m ≤ p + n :=
  add_le_add_right h p

/-- Halbeisen 5.S.cardinal_arithmetic_laws. Multiplication of cardinals is monotone in the right argument. -/
theorem mul_le_mul_left_of_cardinal_le (m n p : Cardinal.{u}) (h : m ≤ n) : p * m ≤ p * n := by
  gcongr

/-- Halbeisen 5.S.cardinal_arithmetic_laws. The exponent law for a sum: `2` to the power `m + n` is the product of
`2` to the power `m` and `2` to the power `n`. -/
theorem two_pow_add_cardinal (m n : Cardinal.{u}) :
    (2 : Cardinal.{u}) ^ (m + n) = (2 : Cardinal.{u}) ^ m * (2 : Cardinal.{u}) ^ n :=
  Cardinal.power_add 2 m n

/-- Halbeisen 5.S.cardinal_arithmetic_laws. The exponent law for a product: `2` to the power `m * n` is `2` to the
power `m`, raised to the power `n`. -/
theorem two_pow_mul_cardinal (m n : Cardinal.{u}) :
    (2 : Cardinal.{u}) ^ (m * n) = ((2 : Cardinal.{u}) ^ m) ^ n :=
  Cardinal.power_mul

end Halbeisen
