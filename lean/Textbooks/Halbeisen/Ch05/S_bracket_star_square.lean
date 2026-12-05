/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.S.bracket_star_square: the pair cardinal is below the square

The item asserts, for every cardinal, that the pair cardinal `[𝔪]²` is `≤*` the square `𝔪²`, and leaves the
verification to the reader. It is stated as one theorem below, using the glossary's `pairCard` for `[𝔪]²`,
`CardStarLE` for `≤*`, and the cardinal product `m * m` for `𝔪²` (Chapter 5, `cardinal_double_square`). The
statement is about arbitrary cardinals, so it is universe-polymorphic. The book's remark comparing the claim with
its Proposition 8.32 is a reference only and is not formalized. No hypothesis is added, and no degenerate case
needs one: the empty cardinal is covered by the empty-set clause of `≤*`.

The proof is not formalized in this stage.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 5.S.bracket_star_square. For every cardinal `𝔪`, the pair cardinal `[𝔪]²` is `≤*` the
square `𝔪²`. -/
theorem cardStarLE_pairCard_mul_self (m : Cardinal.{u}) : CardStarLE (pairCard m) (m * m) := by
  sorry

end Halbeisen
