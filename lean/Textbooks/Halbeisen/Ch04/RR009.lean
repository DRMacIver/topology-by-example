/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen, Related Result 9: sums and products of pairs of numbers

The item makes two claims, and each is stated here as a proposition without proof. The first says that for every
2-colouring of the natural numbers there are infinitely many pairs of distinct positive numbers whose sum and
product receive the same colour. The second is Moreira's theorem: for every finite colouring there are infinitely
many pairs of positive numbers `x`, `y` such that `x`, `x · y` and `x + y` all receive one colour. Colourings are
total functions from `ℕ` to `Fin r`. The item's reduction of the first claim to triangles in a graph of pairwise
sums and products is a pointer to a proof of that reduction and is not stated here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 9. For every 2-colouring of `ω`, there are infinitely many pairs of distinct
positive numbers `x`, `y` such that `x + y` and `x · y` have the same colour. -/
def RelatedResult.infinitely_many_sum_product_same_colour : Prop :=
  ∀ π : ℕ → Fin 2,
    {p : ℕ × ℕ | 0 < p.1 ∧ 0 < p.2 ∧ p.1 ≠ p.2 ∧ π (p.1 + p.2) = π (p.1 * p.2)}.Infinite

/-- Halbeisen, Related Result 9 (Moreira's theorem, as cited there). For every finite colouring of `ω`, there
are infinitely many pairs of positive numbers `x`, `y` such that `x`, `x · y` and `x + y` all receive the same
colour. The set `{x, x · y, x + y}` is monochromatic exactly when these three colours agree. -/
def RelatedResult.moreira_monochromatic_triples : Prop :=
  ∀ (r : ℕ) (π : ℕ → Fin r),
    {p : ℕ × ℕ | 0 < p.1 ∧ 0 < p.2 ∧ π p.1 = π (p.1 * p.2) ∧ π p.1 = π (p.1 + p.2)}.Infinite

end Halbeisen
