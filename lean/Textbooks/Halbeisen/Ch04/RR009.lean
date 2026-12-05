/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen, Related Result 9: sums and products of pairs of numbers

The item makes two claims, and each is stated here as a proposition without proof. The first: however `ω`
is split into two colour classes, the sum `x + y` and the product `x · y` fall in the same class for
infinitely many ordered pairs `(x, y)` of different positive integers. The second is Moreira's theorem: with
any finite number of colours, `x`, its product with `y` and its sum with `y` share a colour for infinitely many
ordered pairs `(x, y)` of positive integers. Colourings are
total functions from `ℕ` to `Fin r`. The item's reduction of the first claim to triangles in a graph of pairwise
sums and products is a pointer to a proof of that reduction and is not stated here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 9. Whatever the colouring `π : ℕ → Fin 2`, the ordered pairs `(x, y)` of
positive integers with `x ≠ y` and `π (x + y) = π (x · y)` form an infinite set. -/
def RelatedResult.infinitely_many_sum_product_same_colour : Prop :=
  ∀ π : ℕ → Fin 2,
    {p : ℕ × ℕ | 0 < p.1 ∧ 0 < p.2 ∧ p.1 ≠ p.2 ∧ π (p.1 + p.2) = π (p.1 * p.2)}.Infinite

/-- Halbeisen, Related Result 9 (Moreira's theorem, as cited there). Whatever the colouring `π : ℕ → Fin r`,
the ordered pairs `(x, y)` of positive integers for which `x`, `x · y` and `x + y` all get the colour of `x`
form an infinite set; that is, `{x, x · y, x + y}` is monochromatic for infinitely many such pairs. -/
def RelatedResult.moreira_monochromatic_triples : Prop :=
  ∀ (r : ℕ) (π : ℕ → Fin r),
    {p : ℕ × ℕ | 0 < p.1 ∧ 0 < p.2 ∧ π p.1 = π (p.1 * p.2) ∧ π p.1 = π (p.1 + p.2)}.Infinite

end Halbeisen
