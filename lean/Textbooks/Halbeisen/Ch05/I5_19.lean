/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.19: when the power set of a cardinal is at most its square

For every cardinal `𝔪`, if `2 ^ 𝔪 ≤ 𝔪 ^ 2` then `𝔪 ≤ 4`. The statement is about arbitrary cardinals
`Cardinal.{u}`, with cardinal exponentiation and squaring as in Mathlib. The hypothesis forces
the cardinal to be `2`, `3` or `4` by a finite calculation; the infinite case is excluded by Cantor's
theorem together with the absorption of an infinite cardinal by its square.

The book's argument for the infinite case uses its Theorem 5.18 and the Axiom Schema of Replacement. The
proof is not part of this stage; the statement needs neither result as a hypothesis, so no Cited or
Unproved proposition is taken.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 5.19. If the power set of a cardinal `𝔪` has cardinality at most `𝔪 ^ 2`, then `𝔪 ≤ 4`. -/
theorem le_four_of_two_pow_le_sq {m : Cardinal.{u}} (h : (2 : Cardinal.{u}) ^ m ≤ m ^ (2 : ℕ)) :
    m ≤ 4 := by
  sorry

end Halbeisen
