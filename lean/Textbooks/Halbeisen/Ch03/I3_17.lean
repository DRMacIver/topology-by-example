/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.17: the real numbers are uncountable

Halbeisen 3.17. The set of real numbers is not countable. The real line is Lean's `ℝ`, and the claim is
about the whole carrier, `Set.univ : Set ℝ`, with "countable" read as in the glossary (finite or countably
infinite, Mathlib's `Set.Countable`), so "uncountable" is its negation. The statement is at type level and
adds no hypothesis. It corresponds to Mathlib's `Cardinal.not_countable_real`, and the book's proof, which
goes through the bijection of 3.15 with the power set of the naturals and a diagonal argument, is left to the
proof stage.

The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 3.17. The set of all real numbers is not countable. -/
theorem univ_real_not_countable : ¬ (Set.univ : Set ℝ).Countable := by
  sorry

end Halbeisen
