/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.13: when a mad family fails to shatter a set

The item is an equivalence for an infinite mad family `A` of infinite subsets of `ℕ` and a set `x` of that kind:
the family does not shatter `x` exactly when some member of `A` almost contains `x`. The glossary notion
`Shatters` is defined for any family; as the book's wording requires, the statement restores the hypothesis
that the family is mad (`IsMADFamily`, which includes infiniteness of the family) and that `x` is an infinite
subset of `ℕ`, which the glossary definition does not impose. The almost containment is the glossary's
`AlmostSubset`.

The book's proof is not formalized here; it is left to the proof stage. The item has a single claim, and no
part of it is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 9.13. Let `A` be an infinite mad family and `x` an infinite subset of `ℕ`. Then `A` does not
shatter `x` if and only if some member of `A` almost contains `x`. -/
theorem not_shatters_iff_exists_almostSubset {A : Set (Set ℕ)} (hA : IsMADFamily A) {x : Set ℕ}
    (hx : x ∈ infSubsets (Set.univ : Set ℕ)) :
    ¬ Shatters A x ↔ ∃ a ∈ A, AlmostSubset x a := by
  sorry

end Halbeisen
