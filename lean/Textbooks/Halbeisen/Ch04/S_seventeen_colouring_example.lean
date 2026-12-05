/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.S.seventeen_colouring_example: a 17-colouring of the 9-element sets of primes

The example colours each nine-element set of primes by the residue modulo 17 of the product of its elements.
For each `k` with `1 ≤ k ≤ 16`, the set `P_k` of primes congruent to `k` modulo 17 is infinite, by Dirichlet's
theorem on primes in arithmetic progressions, and is homogeneous for this colouring. The colouring is written
as a total function on finite sets of natural numbers, as the glossary convention requires; its values outside
the nine-element sets of primes are not used by the statements. The infinitude of `P_k` corresponds to the Mathlib
result `Nat.infinite_setOfPred_prime_and_eq_mod`, and the statement is kept in the book's form. The item has no
deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen 4.S.seventeen_colouring_example. The 17-colouring `π₃`: a finite set of natural numbers receives
the residue modulo 17 of the product of its elements. On the nine-element sets of primes this is the book's
colouring. -/
def seventeenColouring (x : Finset ℕ) : Fin 17 :=
  ⟨(∏ p ∈ x, p) % 17, Nat.mod_lt _ (by norm_num)⟩

-- LOCAL DEF
/-- Halbeisen 4.S.seventeen_colouring_example. The set `P_k` of primes congruent to `k` modulo 17. -/
def primesInResidueClass (k : ℕ) : Set ℕ :=
  {p | p.Prime ∧ p % 17 = k}

/-- Halbeisen 4.S.seventeen_colouring_example. For each `k` with `1 ≤ k ≤ 16`, the set `P_k` of primes
congruent to `k` modulo 17 is infinite (Dirichlet's theorem on primes in arithmetic progressions; Mathlib's
`Nat.infinite_setOfPred_prime_and_eq_mod`). -/
theorem primesInResidueClass_infinite {k : ℕ} (hk₁ : 1 ≤ k) (hk₂ : k ≤ 16) :
    (primesInResidueClass k).Infinite := by
  sorry

/-- Halbeisen 4.S.seventeen_colouring_example. For each `k` with `1 ≤ k ≤ 16`, the set `P_k` is homogeneous
for the colouring `π₃` of nine-element sets: all its nine-element subsets receive one colour. -/
theorem primesInResidueClass_homogeneous {k : ℕ} (hk₁ : 1 ≤ k) (hk₂ : k ≤ 16) :
    IsHomogeneous seventeenColouring 9 (primesInResidueClass k) := by
  sorry

end Halbeisen
