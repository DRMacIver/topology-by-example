/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.S.cantor_star: power sets against the relation `≤*`

The item is a remark in the main text. The argument that proves Cantor's theorem already shows
that, for every cardinal `m`, the cardinal `2 ^ m` is not `≤*` the cardinal `m`. The statement
uses the glossary's `CardStarLE` where the book writes `≤*`, so the claim is that
`CardStarLE (2 ^ m) m` fails for every cardinal `m`. The item is stated over cardinals in an
arbitrary universe, and the claim needs no degenerate-case hypothesis. The proof rewrites
`CardStarLE` to the cardinal order through the glossary bridge `cardStarLE_iff_le`, and then
applies Cantor's strict inequality `m < 2 ^ m`. The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 5.S.cantor_star. For every cardinal `m`, the cardinal `2 ^ m` is not `≤*` the
cardinal `m`. -/
theorem not_cardStarLE_two_pow (m : Cardinal.{u}) : ¬ CardStarLE (2 ^ m) m := by
  rw [cardStarLE_iff_le]
  exact not_le.2 (Cardinal.cantor m)

end Halbeisen
