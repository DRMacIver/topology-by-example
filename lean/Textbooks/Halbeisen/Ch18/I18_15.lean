/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch18

/-!
# Halbeisen 18.15: an ideal avoiding the boolean combinations of an independent family

Halbeisen 18.15 is a ZFC lemma. Given an independent family of infinite subsets of `ω`, it produces
an ideal on `ω` that contains none of the boolean combinations of the family, and such that every
infinite subset of `ω` is separated from some boolean combination by this ideal: one of the two
pieces `x ∩ y` and `x \ y` lies in the ideal. The independent family is the hypothesis `IsIndependentFamily`
of Chapter 9, which the book's notation `bc(𝓘)` requires (the glossary's `booleanCombinations` does not
impose it). The ideal is `IsIdealOverOmega` of Chapter 6, and the boolean combinations are
`booleanCombinations` of Chapter 18.

The book works in an arbitrary model `V` of ZFC and asks for the ideal and the witnesses `x` in `V`.
Here the statement is made in the universe in which the Lean development is carried out, which is a
model of ZFC; the phrase "for every `y ∈ [ω]^ω ∩ V`" is read as "for every infinite subset of `ω`".
The conclusion is one theorem with the book's clauses (a) and (b) as its two conjuncts. The proof is
not yet given.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 18.15. For an independent family `fam` of infinite subsets of `ω`, there is an ideal
`I` on `ω` which is disjoint from the boolean combinations of `fam`, and such that every infinite
`y ⊆ ω` has a boolean combination `x` with `x ∩ y` or `x \ y` in `I`. -/
theorem exists_ideal_avoiding_boolean_combinations (fam : Set (Set ℕ))
    (hfam : IsIndependentFamily fam) :
    ∃ I : Set (Set ℕ), IsIdealOverOmega I ∧
      I ∩ booleanCombinations fam = ∅ ∧
      ∀ y ∈ infSubsets (Set.univ : Set ℕ), ∃ x ∈ booleanCombinations fam,
        x ∩ y ∈ I ∨ x \ y ∈ I := by
  sorry

end Halbeisen
