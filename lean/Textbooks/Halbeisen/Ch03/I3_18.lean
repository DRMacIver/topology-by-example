/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.18: Cantor's theorem for cardinals

For every cardinal `m`, the cardinal `2 ^ m` is strictly larger than `m`. The statement is about cardinal
numbers, so it lives on Mathlib's `Cardinal.{u}` and uses Mathlib's cardinal exponentiation, as the glossary
does for cardinal arithmetic. The book's cardinal `m` is quantified over all cardinals, with no restriction
and no added hypothesis. The proof is Mathlib's `Cardinal.cantor`, which is the diagonal argument for power sets:
an injection of `m` into `2 ^ m` exists, and no map from `m` onto `2 ^ m` can be surjective, because the set of
elements that are not in their own image escapes every image.

Nothing is omitted: the item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

universe u

namespace Halbeisen

/-- Halbeisen 3.18. For every cardinal `m`, the cardinal `2 ^ m` is strictly greater than `m`. -/
theorem lt_two_pow_cardinal (m : Cardinal.{u}) : m < 2 ^ m :=
  Cardinal.cantor m

end Halbeisen
