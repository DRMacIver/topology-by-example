/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.9: many non-principal ultrafilters on `ω`

The item asserts a lower bound of `2 ^ 𝔠` on the number of free ultrafilters over the naturals. The Lean statement
says that the set of non-principal ultrafilters on `ℕ`, that is the `Ultrafilter ℕ` whose filter lies below
`Filter.cofinite`, has cardinality at least `2 ^ 𝔠` in `Cardinal.{0}`. The claim is unconditional, since the book
asserts it without a hypothesis. The book's argument works from an independent family of infinite subsets of `ω`
of cardinality `𝔠`, which the preceding item supplies; that construction is left to the proof stage. The item has
a single claim, and no part of it is deferred.

Reading choice: "there are `2 ^ 𝔠` pairwise distinct" is taken in its literal form, a family of that many
distinct members, so the statement is the inequality `2 ^ 𝔠 ≤ #(non-principal ultrafilters)`. The reverse
inequality, that there are at most `2 ^ 𝔠` ultrafilters on `ℕ`, is not part of the item and is not stated.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open scoped Cardinal

/-- Halbeisen 9.9. The cardinality of the set of free ultrafilters on the naturals, those whose filter is below
the cofinite filter, is at least `2 ^ 𝔠`. -/
theorem two_pow_continuum_le_card_nonprincipal_ultrafilters :
    (2 : Cardinal.{0}) ^ Cardinal.continuum ≤
      #{U : Ultrafilter ℕ // (U : Filter ℕ) ≤ Filter.cofinite} := by
  sorry

end Halbeisen
