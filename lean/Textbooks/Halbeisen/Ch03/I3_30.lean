/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.30: the König–Jourdain–Zermelo inequality

The item compares two cardinal operations over a non-empty index set `I`: if `κ i < λ i` for every
index `i`, then the sum of the `κ i` is strictly below the product of the `λ i`. Cardinal sums and
products are Mathlib's `Cardinal.sum` and `Cardinal.prod`, and the families are functions
`I → Cardinal`. The book's assumption that `I` is non-empty is kept as an instance hypothesis
`[Nonempty ι]`, which the glossary's cardinal sum and product do not require (the empty family
would still satisfy the inequality, with sum `0` and product `1`). The statement is at the type level
of the chapter. The proof is Mathlib's König inequality for indexed cardinal sums and products,
which is the argument the book gives: an injection of the disjoint union into the product, and no
surjection because a diagonal choice avoids every image.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.30. For a non-empty index type, and families of cardinals `κ` and `lam` with
`κ i < lam i` for every index, the sum of the `κ i` is strictly less than the product of the
`lam i`. -/
theorem konig_jourdain_zermelo_sum_lt_prod {ι : Type u} [Nonempty ι]
    {κ lam : ι → Cardinal.{u}} (h : ∀ i, κ i < lam i) :
    Cardinal.sum κ < Cardinal.prod lam :=
  Cardinal.sum_lt_prod κ lam h

end Halbeisen
