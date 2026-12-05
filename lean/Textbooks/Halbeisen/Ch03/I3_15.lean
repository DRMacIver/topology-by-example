/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.15: the reals and the power set of the naturals have the same cardinality

Halbeisen 3.15. The set of real numbers and the power set of the natural numbers have the same
cardinality. The real line is Lean's `ℝ` and the power set of `ω` is `Set ℕ`, with the cardinality of
each taken as Mathlib's `Cardinal.mk`. The claim is a fact about types of cardinals, so it is stated at
type level, with no hypothesis added.

The proof does not follow the book's route through Cantor products and the Cantor–Bernstein theorem
(3.14). It uses two Mathlib identities instead: the reals have cardinality the continuum, and the subsets
of the naturals have cardinality the continuum as well, since the continuum is by definition the cardinality
of the power set of the naturals. Both are stated in Mathlib's cardinal arithmetic, and the two are
joined by transitivity of equality.

The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 3.15. The reals and the subsets of the naturals have the same cardinality. -/
theorem mk_real_eq_mk_set_nat : Cardinal.mk ℝ = Cardinal.mk (Set ℕ) :=
  Cardinal.mk_real.trans Cardinal.mk_set_nat.symm

end Halbeisen
