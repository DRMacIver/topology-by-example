/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10

/-!
# Halbeisen 10.S.ramsey_null_countable_union: countable unions of Ramsey-null sets

This item is a remark that leaves one fact to the reader and draws three consequences from it. The fact is that a
countable union of completely Ramsey-null subsets of `[ω]^ω` is again completely Ramsey-null; the book leaves this
to the reader, suggesting a fusion argument. The consequences are the chain of inequalities
`ω₁ ≤ add(𝓡₀) ≤ cov(𝓡₀) ≤ 𝔠`. Each is stated on its own, as a claim about the glossary's numbers
`ramseyNullAdditivity` and `ramseyNullCovering` (of type `Cardinal.{0}`), with `Cardinal.aleph.{0} 1` for ω₁ and
`Cardinal.continuum.{0}` for 𝔠. The countable union claim is stated in the book's form: the members are subsets of
`[ω]^ω` that are completely Ramsey-null, and the union is required to be such a set. "Countable" means finite or
countably infinite, as in the glossary. The inequality `ω₁ ≤ add(𝓡₀)` is stated without a hypothesis; the book
derives it from the countable union claim, and that derivation belongs to the proof stage.

The standing restriction of the chapter, that the sets of the ideal lie in `[ω]^ω`, is written out as an explicit
hypothesis on the members and as an explicit conclusion on the union, following the glossary's note on the
predicate `IsCompletelyRamseyNull`, which does not impose it. No degenerate-case hypothesis is added: the empty
family is covered by the statement as written.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open scoped Cardinal

/-- Halbeisen 10.S.ramsey_null_countable_union. A countable family of completely Ramsey-null sets, each a subset of
`[ω]^ω`, has a union that is again a subset of `[ω]^ω` and is completely Ramsey-null. -/
theorem ramseyNull_sUnion_of_countable {𝒞 : Set (Set (Set ℕ))} (h𝒞 : 𝒞.Countable)
    (hsub : ∀ C ∈ 𝒞, C ⊆ infSubsets (Set.univ : Set ℕ))
    (hnull : ∀ C ∈ 𝒞, IsCompletelyRamseyNull C) :
    ⋃₀ 𝒞 ⊆ infSubsets (Set.univ : Set ℕ) ∧ IsCompletelyRamseyNull (⋃₀ 𝒞) := by
  sorry

/-- Halbeisen 10.S.ramsey_null_countable_union. The additivity `add(𝓡₀)` is at least `ω₁`: every family of
completely Ramsey-null sets with union outside the ideal is uncountable. -/
theorem aleph_one_le_ramseyNullAdditivity :
    Cardinal.aleph.{0} 1 ≤ ramseyNullAdditivity := by
  sorry

/-- Halbeisen 10.S.ramsey_null_countable_union. The additivity `add(𝓡₀)` is at most the covering number
`cov(𝓡₀)`. -/
theorem ramseyNullAdditivity_le_ramseyNullCovering :
    ramseyNullAdditivity ≤ ramseyNullCovering := by
  sorry

/-- Halbeisen 10.S.ramsey_null_countable_union. The covering number `cov(𝓡₀)` is at most the continuum. -/
theorem ramseyNullCovering_le_continuum :
    ramseyNullCovering ≤ Cardinal.continuum.{0} := by
  sorry

end Halbeisen
