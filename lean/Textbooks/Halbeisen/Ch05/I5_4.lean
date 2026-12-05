/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.4: squares of cardinals below a double power

For every cardinal `m`, the product `m * m`, which is the book's `m²`, is at most `2 ^ (2 ^ m)`. The statement is
a plain inequality in Mathlib's `Cardinal.{u}`, universe-polymorphic as the chapter glossary requires for arbitrary
cardinals. Nothing is dropped and no hypothesis is added: the book's claim holds for every cardinal, including `0`.

The intended argument is an injection of `A × A` into `𝒫(𝒫(A))` for a set `A` of cardinality `m`, sending a
pair to the two-element set `{a, {a, b}}`. The proof is deferred to a later stage.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 5.4. For every cardinal `m`, `m · m ≤ 2 ^ (2 ^ m)`. -/
theorem mul_self_le_two_pow_two_pow (m : Cardinal.{u}) :
    m * m ≤ (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ m) := by
  sorry

end Halbeisen
