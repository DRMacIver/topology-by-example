/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch18

/-!
# Halbeisen 18.S.colourings_are_reals: colourings of finite sets and the reals

For integers `n, r ≥ 2` the colourings of the `n`-element subsets of `ℕ` with `r` colours are put in
bijection with the real numbers. A colouring of `[ω]^n` is rendered as a function on the subtype
`↥(finSubsets Set.univ n)` of finite sets of natural numbers of size `n`, taking values in `Fin r`;
only its values on `[ω]^n` matter, so this is the book's notion. The bijection is stated as
`Nonempty (… ≃ ℝ)`.

Not formalized, as deferred in the item: the reading of the same fact in the ground model and in a
generic extension, that every "old" colouring is encoded by an "old" real. This is a meta claim
about models (class `DEFERRED_META`).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 18.S.colourings_are_reals. For integers `n, r ≥ 2`, the set of colourings of the
`n`-element subsets of `ℕ` with `r` colours is in bijection with the real numbers. -/
theorem colourings_nonempty_equiv_reals (n r : ℕ) (hn : 2 ≤ n) (hr : 2 ≤ r) :
    Nonempty ((↥(finSubsets (Set.univ : Set ℕ) n) → Fin r) ≃ ℝ) := by
  sorry

end Halbeisen
