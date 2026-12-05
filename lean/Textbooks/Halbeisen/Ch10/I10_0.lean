/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10

/-!
# Halbeisen 10.0: a fusion lemma for completely Ramsey-null sets

The item says that if a set of infinite subsets of `ω` is completely Ramsey-null, then every infinite set `x`
has an infinite subset `y` such that no infinite member of the family is almost contained in `y`. The family
is a `Set (Set ℕ)` with the glossary's `IsCompletelyRamseyNull`, and the standing restriction `C ⊆ [ω]^ω` of
the book is stated as a separate hypothesis, as the glossary requires (the predicate itself does not carry it).
Almost containment is the glossary's `AlmostSubset`, and `[x]^ω` is `infSubsets x`. The infiniteness clause for
`z` is kept as written in the book, although members of `C` are already infinite by the standing restriction.
No degenerate-case hypothesis is needed and no hypothesis is added.

The item has no deferred parts. Its proof is a fusion argument building a decreasing sequence of infinite sets
and a strictly increasing sequence of naturals; that argument belongs to the proof stage and is not stated as a
separate claim here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 10.0. If a set `C` of infinite subsets of `ω` is completely Ramsey-null, then every infinite
`x ⊆ ω` has an infinite subset `y ⊆ x` such that no infinite member of `C` is almost contained in `y`. -/
theorem exists_infinite_subset_avoiding_of_isCompletelyRamseyNull {C : Set (Set ℕ)}
    (hC : C ⊆ infSubsets (univ : Set ℕ)) (hnull : IsCompletelyRamseyNull C) :
    ∀ x ∈ infSubsets (univ : Set ℕ),
      ∃ y ∈ infSubsets x, ¬ ∃ z ∈ C, z.Infinite ∧ AlmostSubset z y := by
  sorry

end Halbeisen
