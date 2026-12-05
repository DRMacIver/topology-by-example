/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.25: the injective sequence count of a cardinal is never its power

For every cardinal `𝔪` with `2 ≤ 𝔪`, the cardinal `seq^{1-1}(𝔪)` of repetition-free finite sequences
over a set of size `𝔪` differs from `2 ^ 𝔪`. The statement is about arbitrary cardinals `Cardinal.{u}`,
with `injSeqCard` and cardinal exponentiation as in the glossary and Mathlib. The hypothesis `2 ≤ 𝔪` is
the book's own; no degenerate-case hypothesis is added.

The book's proof reduces the claim, via its Lemmas 5.22 and 5.24, to showing that an equality of
these cardinals forces `ℵ₀ ≤ 𝔪`, and then builds a bijection-based contradiction. That proof is not part
of this stage. The statement uses no Cited or Unproved proposition as a hypothesis.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 5.25. For every cardinal `𝔪` at least `2`, the cardinal `seq^{1-1}(𝔪)` is not equal
to `2 ^ 𝔪`. -/
theorem injSeqCard_ne_two_pow {m : Cardinal.{u}} (hm : 2 ≤ m) : injSeqCard m ≠ 2 ^ m := by
  sorry

end Halbeisen
