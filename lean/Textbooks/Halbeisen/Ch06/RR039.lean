/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch06

/-!
# Halbeisen, Related Result 39: choice for families of n-element sets

This file records two of the claims of the Related Result: the bound `n < 8 m ^ 2` for pairs `⟨m, n⟩`
satisfying condition (S), and the equivalence of the conditions (T) and (G). Condition (S) for a pair is the
glossary predicate `SatisfiesConditionS`, which says that no decomposition of `n` into primes all greater than
`m` exists. The conditions (T) and (G) use the glossary predicates, and the equivalence restores the book's
standing assumptions on `Z` (finite, positive). The condition (S) for a finite set `Z` in part (c) concerns
the deferred claim about `C_Z`, and the provability claims in parts (b), (c), (d), (f) and (g), which concern
formal provability in ZF or models of set theory, are not stated here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen, Related Result 39(a). For positive integers `m` and `n`, if the pair `⟨m, n⟩` satisfies
condition (S), that is, `SatisfiesConditionS m n`, then `n < 8 m ^ 2`. -/
def RelatedResult.condition_s_lt_eight_mul_sq : Prop :=
  ∀ m n : ℕ, 0 < m → 0 < n → SatisfiesConditionS m n → n < 8 * m ^ 2

/-- Halbeisen, Related Result 39(e). For a finite set `Z` of positive integers and any `n`, the pair
`⟨Z, n⟩` satisfies condition (T) exactly when it satisfies condition (G). -/
def RelatedResult.condition_t_iff_condition_g : Prop :=
  ∀ Z : Set ℕ, Z.Finite → (∀ m ∈ Z, 0 < m) → ∀ n : ℕ,
    (SatisfiesConditionT Z n ↔ SatisfiesConditionG.{u} Z n)

end Halbeisen
