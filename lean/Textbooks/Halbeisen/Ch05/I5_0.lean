/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.0: countably infinite basic sets

The item says that the cardinality of `ℵ₀` equals the cardinality of each of four basic sets: the prime numbers,
the integers, the square of the integers (ordered pairs of integers), and the rational numbers. Each equality is
stated as its own theorem, with the cardinalities written as `Cardinal.mk` and `Cardinal.aleph0` from the chapter
glossary. The prime numbers are the set `primeNumbers` of natural numbers, defined locally in this file; the
integers, the pairs of integers and the rationals are Lean's types `ℤ`, `ℤ × ℤ` and `ℚ`. The book's chain of
equalities is the conjunction of the four theorems.

No degenerate-case hypothesis is needed, and no notion of the item is dropped. Each equality is proved by
showing that the set is countable and infinite, and then applying Mathlib's theorem that a countable infinite type
has cardinality `ℵ₀`. The statements below carry no hypothesis beyond the sets themselves.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF

/-- The set of prime numbers, as a set of natural numbers. -/
def primeNumbers : Set ℕ :=
  {p | p.Prime}

/-- Halbeisen 5.0. The cardinality of the prime numbers is `ℵ₀`. -/
theorem aleph0_eq_mk_primeNumbers :
    Cardinal.aleph0 = Cardinal.mk primeNumbers := by
  have : Infinite primeNumbers := Set.infinite_coe_iff.2 Nat.infinite_setOfPred_prime
  exact (Cardinal.mk_eq_aleph0 primeNumbers).symm

/-- Halbeisen 5.0. The cardinality of the integers is `ℵ₀`. -/
theorem aleph0_eq_mk_int :
    Cardinal.aleph0 = Cardinal.mk ℤ := by
  exact (Cardinal.mk_eq_aleph0 ℤ).symm

/-- Halbeisen 5.0. The cardinality of the set of pairs of integers is `ℵ₀`. -/
theorem aleph0_eq_mk_int_square :
    Cardinal.aleph0 = Cardinal.mk (ℤ × ℤ) := by
  exact (Cardinal.mk_eq_aleph0 (ℤ × ℤ)).symm

/-- Halbeisen 5.0. The cardinality of the rational numbers is `ℵ₀`. -/
theorem aleph0_eq_mk_rat :
    Cardinal.aleph0 = Cardinal.mk ℚ := by
  exact (Cardinal.mk_eq_aleph0 ℚ).symm

end Halbeisen
