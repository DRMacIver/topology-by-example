/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.1: countable cardinalities of some families of finite objects and of the algebraic numbers

The item is a chain of equalities between cardinalities, all equal to `ℵ₀`: the two-element subsets of
`ω`, the finite subsets of `ω`, the finite sequences of natural numbers without repetition, all finite
sequences of natural numbers, and the algebraic real numbers. Each link of the chain is stated as its own
theorem, and the whole chain is stated once more as a conjunction. The families are the glossary's
`finSubsets`, `finSets`, `injFiniteSeqs` and `finiteSeqs` on the whole of `ℕ`, so every member of
`[ω]^2` and `fin(ω)` is a `Finset ℕ`, and every sequence is a Lean list. The algebraic numbers are
`algebraicNumbers`, the real numbers that are roots of nonzero integer polynomials, which is the
glossary's `IsAlgebraic ℤ`.

The book's proof uses the Cantor–Bernstein theorem and a prime-factorisation injection, and these are
used only inside the proof; no separate statement is made of them here. The book's Fact 5.0, which
identifies several countable sets with `ω`, is used only in the proof of the algebraic part and is not
formalized as a separate item.

Degenerate-case hypotheses: none are needed; every statement is true as written.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 5.1. The cardinality of the two-element subsets of `ω` is `ℵ₀`. variant: the family
`[ω]^2` is the glossary's `finSubsets` at `n = 2`. -/
theorem aleph0_eq_card_pairs_nat :
    Cardinal.aleph0 = Cardinal.mk (finSubsets (Set.univ : Set ℕ) 2) := by
  sorry

/-- Halbeisen 5.1. The cardinality of the two-element subsets of `ω` equals the cardinality of the
family `fin(ω)` of all finite subsets of `ω`. variant: `finSets` on `Set.univ`. -/
theorem card_pairs_nat_eq_card_finSets_nat :
    Cardinal.mk (finSubsets (Set.univ : Set ℕ) 2) = Cardinal.mk (finSets (Set.univ : Set ℕ)) := by
  sorry

/-- Halbeisen 5.1. The cardinality of the family `fin(ω)` of finite subsets of `ω` equals the
cardinality of the family `seq^{1-1}(ω)` of repetition-free finite sequences of natural numbers.
variant: `injFiniteSeqs` on `Set.univ`, the lists in which no term repeats. -/
theorem card_finSets_nat_eq_card_injFiniteSeqs_nat :
    Cardinal.mk (finSets (Set.univ : Set ℕ)) = Cardinal.mk (injFiniteSeqs (Set.univ : Set ℕ)) := by
  sorry

/-- Halbeisen 5.1. The cardinality of the family `seq^{1-1}(ω)` of repetition-free finite sequences
equals the cardinality of the family `seq(ω)` of all finite sequences of natural numbers. variant:
`injFiniteSeqs` and `finiteSeqs` on `Set.univ`. -/
theorem card_injFiniteSeqs_nat_eq_card_finiteSeqs_nat :
    Cardinal.mk (injFiniteSeqs (Set.univ : Set ℕ)) = Cardinal.mk (finiteSeqs (Set.univ : Set ℕ)) := by
  sorry

/-- Halbeisen 5.1. The cardinality of the family `seq(ω)` of all finite sequences of natural numbers
equals the cardinality of the set `𝔸` of algebraic real numbers. variant: `finiteSeqs` on
`Set.univ` and `algebraicNumbers`. -/
theorem card_finiteSeqs_nat_eq_card_algebraicNumbers :
    Cardinal.mk (finiteSeqs (Set.univ : Set ℕ)) = Cardinal.mk algebraicNumbers := by
  sorry

/-- Halbeisen 5.1. The whole chain: `ℵ₀` equals the cardinality of `[ω]^2`, of `fin(ω)`, of
`seq^{1-1}(ω)`, of `seq(ω)`, and of the algebraic numbers `𝔸`. variant: the five links above as one
conjunction. -/
theorem aleph0_chain_algebraic_numbers :
    Cardinal.aleph0 = Cardinal.mk (finSubsets (Set.univ : Set ℕ) 2) ∧
      Cardinal.mk (finSubsets (Set.univ : Set ℕ) 2) = Cardinal.mk (finSets (Set.univ : Set ℕ)) ∧
      Cardinal.mk (finSets (Set.univ : Set ℕ)) = Cardinal.mk (injFiniteSeqs (Set.univ : Set ℕ)) ∧
      Cardinal.mk (injFiniteSeqs (Set.univ : Set ℕ)) = Cardinal.mk (finiteSeqs (Set.univ : Set ℕ)) ∧
      Cardinal.mk (finiteSeqs (Set.univ : Set ℕ)) = Cardinal.mk algebraicNumbers := by
  sorry

end Halbeisen
