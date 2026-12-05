/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.S.mod3_colouring_example: a homogeneous set for a colouring of pairs of multiples of seven

The book's second example colours the 2-element subsets of the multiples of seven by a primality test on
`n ^ m + m ^ n + 1`, and observes that a calculation modulo three gives a homogeneous set, namely the
numbers of the form `42 k + 14`. The colouring is formalized as `pi2Colouring`, a total function on finite
sets of naturals (`Finset ℕ → Fin 2`) that gives colour `0` to the 2-element sets `{n, m}` with
`n ^ m + m ^ n + 1` prime and colour `1` to all other finite sets. Its values on the 2-element subsets of the
multiples of seven are the book's colouring; no statement refers to any other value. The set of
numbers `42 k + 14` is `mod3H`. The claims are that `mod3H` lies inside the multiples of seven, that
`3` divides `n ^ m + m ^ n + 1` for every `{n, m} ∈ [mod3H]^2`, that the colouring takes the value `1`
on every such pair, and that `mod3H` is homogeneous for `pi2Colouring`. The remark that the homogeneous set
is not obvious at first glance is motivation and is not formalized.

Both `pi2Colouring` and `mod3H` are local to this item: they are constructions that only this example uses,
and they are marked `LOCAL DEF` below. No claim of the item is deferred, and no degenerate-case hypothesis
is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen 4.S.mod3_colouring_example. The colouring `π₂` of the 2-element subsets of the multiples of
seven: a finite set `{n, m}` of two naturals gets colour `0` when `n ^ m + m ^ n + 1` is prime and colour `1`
otherwise. The value on other finite sets is `1`, which is irrelevant to the book's statements since they
concern only the 2-element subsets of the multiples of seven. The test is symmetric in `n` and `m`, so the
definition does not depend on the order of the pair. -/
noncomputable def pi2Colouring (s : Finset ℕ) : Fin 2 :=
  by
    classical
    exact if ∃ n m : ℕ, s = {n, m} ∧ Nat.Prime (n ^ m + m ^ n + 1) then 0 else 1

-- LOCAL DEF
/-- Halbeisen 4.S.mod3_colouring_example. The set `H = {42 k + 14 : k ∈ ω}` of naturals used in the book's
homogeneity calculation. -/
def mod3H : Set ℕ :=
  Set.range fun k : ℕ => 42 * k + 14

/-- Halbeisen 4.S.mod3_colouring_example. The set `H = {42 k + 14 : k ∈ ω}` is a subset of the set
`{7 l : l ∈ ω}` of multiples of seven. -/
theorem mod3H_subset_multiples_of_seven :
    mod3H ⊆ Set.range fun l : ℕ => 7 * l := by
  sorry

/-- Halbeisen 4.S.mod3_colouring_example. For every two-element subset `{n, m}` of `H`, the number
`n ^ m + m ^ n + 1` is divisible by three. -/
theorem three_dvd_of_pair_mem_finSubsets_mod3H :
    ∀ n m : ℕ, ({n, m} : Finset ℕ) ∈ finSubsets mod3H 2 → 3 ∣ n ^ m + m ^ n + 1 := by
  sorry

/-- Halbeisen 4.S.mod3_colouring_example. For every two-element subset `{n, m}` of `H`, the
colouring `π₂` takes the value `1` on `{n, m}`. -/
theorem pi2Colouring_eq_one_of_pair_mem_finSubsets_mod3H :
    ∀ n m : ℕ, ({n, m} : Finset ℕ) ∈ finSubsets mod3H 2 → pi2Colouring {n, m} = 1 := by
  sorry

/-- Halbeisen 4.S.mod3_colouring_example. The set `H = {42 k + 14 : k ∈ ω}` is homogeneous for the colouring
`π₂` of the 2-element subsets of the multiples of seven: all its 2-element subsets have the same colour. -/
theorem mod3H_isHomogeneous_pi2Colouring :
    IsHomogeneous pi2Colouring 2 mod3H := by
  sorry

end Halbeisen
