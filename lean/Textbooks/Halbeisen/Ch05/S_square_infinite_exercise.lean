/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.S.square_infinite_exercise: infinite squares of cardinals

The item leaves to the reader the claim that, for a cardinal `m`, if `ℵ₀ ≤ m²` then `ℵ₀ ≤ m`, where `m²` is the
product `m · m` of cardinals (Basic and Chapter 5, the cardinal double and square). This is the one claim stated
here, as a theorem about arbitrary cardinals. The proof is by contradiction: a cardinal below `ℵ₀` has a product with
itself below `ℵ₀`, since a product of two finite cardinals is finite.

The item's second sentence says that the analogous implication for `[m]²`, the cardinality of the two-element
subsets, is not provable in ZF, citing Theorem 8.7.(b). That sentence is a statement about provability in ZF, a
deferred meta claim. It is not formalized here, and the Lean statement does not state it.

The statement is universe-polymorphic, since it concerns arbitrary cardinals. Lean's choice is available, and every
cardinal is well-orderable, so no hypothesis is added. The reading is the book's: `ℵ₀` is `Cardinal.aleph0` and
`m²` is the product `m * m` of Mathlib's cardinal arithmetic.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 5.S.square_infinite_exercise. For a cardinal `m`, if the square `m · m` is infinite
(at least `ℵ₀`), then `m` is infinite. -/
theorem aleph0_le_of_aleph0_le_mul_self (m : Cardinal.{u}) (h : Cardinal.aleph0 ≤ m * m) :
    Cardinal.aleph0 ≤ m := by
  by_contra hlt
  have hm : m < Cardinal.aleph0 := not_le.1 hlt
  exact absurd h (not_le.2 (Cardinal.mul_lt_aleph0 hm hm))

end Halbeisen
