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

Each of the five families is countable and infinite, so each has cardinality `ℵ₀`. The proofs use this
directly, rather than the book's chain of injections through the Cantor–Bernstein theorem and prime
factorisation; the book's Fact 5.0 is not needed and is not formalized as a separate item.

Degenerate-case hypotheses: none are needed; every statement is true as written.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- A countable infinite set has cardinality `ℵ₀`. -/
private lemma mk_eq_aleph0_of_countable_infinite {α : Type} {S : Set α} (hc : S.Countable)
    (hi : S.Infinite) : Cardinal.mk S = Cardinal.aleph0 := by
  have := hc.to_subtype
  have := hi.to_subtype
  exact Cardinal.mk_eq_aleph0 _

/-- The two-element subsets of `ℕ` form an infinite family: the pairs `{0, n + 1}` are distinct. -/
private lemma pairs_nat_infinite : (finSubsets (Set.univ : Set ℕ) 2).Infinite := by
  refine Set.infinite_of_injective_forall_mem (f := fun n : ℕ => ({0, n + 1} : Finset ℕ)) ?_ ?_
  · intro n m h
    dsimp only at h
    have h1 : n + 1 ∈ ({0, m + 1} : Finset ℕ) := by
      rw [← h]
      simp
    simp only [Finset.mem_insert, Finset.mem_singleton] at h1
    omega
  · intro n
    show ({0, n + 1} : Finset ℕ) ∈ finSubsets (Set.univ : Set ℕ) 2
    exact ⟨Set.subset_univ _, Finset.card_pair (Nat.succ_ne_zero n).symm⟩

/-- The finite subsets of `ℕ` form an infinite family: the singletons are distinct. -/
private lemma finSets_nat_infinite : (finSets (Set.univ : Set ℕ)).Infinite :=
  Set.infinite_of_injective_forall_mem (f := fun n : ℕ => ({n} : Finset ℕ))
    (fun _ _ h => Finset.singleton_injective h) (fun _ => Set.subset_univ _)

/-- The repetition-free lists over `ℕ` form an infinite family: the singleton lists are distinct. -/
private lemma injFiniteSeqs_nat_infinite : (injFiniteSeqs (Set.univ : Set ℕ)).Infinite :=
  Set.infinite_of_injective_forall_mem (f := fun n : ℕ => [n])
    (fun n m h => by simpa using h) (fun n => ⟨fun a _ => Set.mem_univ a, List.nodup_singleton n⟩)

/-- The finite lists over `ℕ` form an infinite family: the singleton lists are distinct. -/
private lemma finiteSeqs_nat_infinite : (finiteSeqs (Set.univ : Set ℕ)).Infinite :=
  Set.infinite_of_injective_forall_mem (f := fun n : ℕ => [n])
    (fun n m h => by simpa using h) (fun n a _ => Set.mem_univ a)

private lemma mk_pairs_nat : Cardinal.mk (finSubsets (Set.univ : Set ℕ) 2) = Cardinal.aleph0 :=
  mk_eq_aleph0_of_countable_infinite (Set.to_countable _) pairs_nat_infinite

private lemma mk_finSets_nat : Cardinal.mk (finSets (Set.univ : Set ℕ)) = Cardinal.aleph0 :=
  mk_eq_aleph0_of_countable_infinite (Set.to_countable _) finSets_nat_infinite

private lemma mk_injFiniteSeqs_nat :
    Cardinal.mk (injFiniteSeqs (Set.univ : Set ℕ)) = Cardinal.aleph0 :=
  mk_eq_aleph0_of_countable_infinite (Set.to_countable _) injFiniteSeqs_nat_infinite

private lemma mk_finiteSeqs_nat : Cardinal.mk (finiteSeqs (Set.univ : Set ℕ)) = Cardinal.aleph0 :=
  mk_eq_aleph0_of_countable_infinite (Set.to_countable _) finiteSeqs_nat_infinite

/-- The algebraic reals are countable (Mathlib's count of algebraic elements over a countable
domain) and infinite (they contain the integers). -/
private lemma mk_algebraicNumbers : Cardinal.mk algebraicNumbers = Cardinal.aleph0 :=
  mk_eq_aleph0_of_countable_infinite (Algebraic.countable ℤ ℝ) (Algebraic.infinite_of_charZero ℤ ℝ)

/-- Halbeisen 5.1. The cardinality of the two-element subsets of `ω` is `ℵ₀`. variant: the family
`[ω]^2` is the glossary's `finSubsets` at `n = 2`. -/
theorem aleph0_eq_card_pairs_nat :
    Cardinal.aleph0 = Cardinal.mk (finSubsets (Set.univ : Set ℕ) 2) := by
  rw [mk_pairs_nat]

/-- Halbeisen 5.1. The cardinality of the two-element subsets of `ω` equals the cardinality of the
family `fin(ω)` of all finite subsets of `ω`. variant: `finSets` on `Set.univ`. -/
theorem card_pairs_nat_eq_card_finSets_nat :
    Cardinal.mk (finSubsets (Set.univ : Set ℕ) 2) = Cardinal.mk (finSets (Set.univ : Set ℕ)) := by
  rw [mk_pairs_nat, mk_finSets_nat]

/-- Halbeisen 5.1. The cardinality of the family `fin(ω)` of finite subsets of `ω` equals the
cardinality of the family `seq^{1-1}(ω)` of repetition-free finite sequences of natural numbers.
variant: `injFiniteSeqs` on `Set.univ`, the lists in which no term repeats. -/
theorem card_finSets_nat_eq_card_injFiniteSeqs_nat :
    Cardinal.mk (finSets (Set.univ : Set ℕ)) = Cardinal.mk (injFiniteSeqs (Set.univ : Set ℕ)) := by
  rw [mk_finSets_nat, mk_injFiniteSeqs_nat]

/-- Halbeisen 5.1. The cardinality of the family `seq^{1-1}(ω)` of repetition-free finite sequences
equals the cardinality of the family `seq(ω)` of all finite sequences of natural numbers. variant:
`injFiniteSeqs` and `finiteSeqs` on `Set.univ`. -/
theorem card_injFiniteSeqs_nat_eq_card_finiteSeqs_nat :
    Cardinal.mk (injFiniteSeqs (Set.univ : Set ℕ)) = Cardinal.mk (finiteSeqs (Set.univ : Set ℕ)) := by
  rw [mk_injFiniteSeqs_nat, mk_finiteSeqs_nat]

/-- Halbeisen 5.1. The cardinality of the family `seq(ω)` of all finite sequences of natural numbers
equals the cardinality of the set `𝔸` of algebraic real numbers. variant: `finiteSeqs` on
`Set.univ` and `algebraicNumbers`. -/
theorem card_finiteSeqs_nat_eq_card_algebraicNumbers :
    Cardinal.mk (finiteSeqs (Set.univ : Set ℕ)) = Cardinal.mk algebraicNumbers := by
  rw [mk_finiteSeqs_nat, mk_algebraicNumbers]

/-- Halbeisen 5.1. The whole chain: `ℵ₀` equals the cardinality of `[ω]^2`, of `fin(ω)`, of
`seq^{1-1}(ω)`, of `seq(ω)`, and of the algebraic numbers `𝔸`. variant: the five links above as one
conjunction. -/
theorem aleph0_chain_algebraic_numbers :
    Cardinal.aleph0 = Cardinal.mk (finSubsets (Set.univ : Set ℕ) 2) ∧
      Cardinal.mk (finSubsets (Set.univ : Set ℕ) 2) = Cardinal.mk (finSets (Set.univ : Set ℕ)) ∧
      Cardinal.mk (finSets (Set.univ : Set ℕ)) = Cardinal.mk (injFiniteSeqs (Set.univ : Set ℕ)) ∧
      Cardinal.mk (injFiniteSeqs (Set.univ : Set ℕ)) = Cardinal.mk (finiteSeqs (Set.univ : Set ℕ)) ∧
      Cardinal.mk (finiteSeqs (Set.univ : Set ℕ)) = Cardinal.mk algebraicNumbers := by
  exact ⟨mk_pairs_nat.symm, mk_pairs_nat.trans mk_finSets_nat.symm,
    mk_finSets_nat.trans mk_injFiniteSeqs_nat.symm, mk_injFiniteSeqs_nat.trans mk_finiteSeqs_nat.symm,
    mk_finiteSeqs_nat.trans mk_algebraicNumbers.symm⟩

end Halbeisen
