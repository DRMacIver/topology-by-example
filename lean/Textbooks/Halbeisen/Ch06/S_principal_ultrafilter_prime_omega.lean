/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch06

/-!
# Halbeisen 6.S.principal_ultrafilter_prime_omega: principal ultrafilter and prime ideal from a singleton

The item says that when the set `x` is a singleton `{a}` of natural numbers, the principal filter `F_x` over
`ω` is a principal ultrafilter and the dual ideal `I_{ω∖x}` is a principal prime ideal. The two claims are
stated as two theorems about the glossary objects `principalFilterOver` and `principalIdealOver`, each as a
conjunction of the glossary notions for the kind named. The book's standing hypothesis that `x` is non-empty
holds automatically for a singleton, so it is not added. A principal ultrafilter over `ω` is taken to be an
ultrafilter that is also principal, as the glossary records. No degenerate-case hypothesis is needed.
Nothing in the item is deferred and nothing is cited.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- The principal filter of a singleton `{a}` is a Boolean filter: it is the filter over `ω` of
the supersets of `{a}`, which is a filter over `ω` since `{a}` is non-empty. -/
private theorem isBooleanFilter_principalFilterOver_singleton (a : ℕ) :
    IsBooleanFilter (principalFilterOver ({a} : Set ℕ)) :=
  (isFilterOverOmega_iff_isBooleanFilter _).1
    (isFilterOverOmega_principalFilterOver (Set.singleton_nonempty a))

/-- For a singleton `{a}`, each `u ⊆ ω` either contains `a`, so that `u` is a superset of `{a}`, or
misses `a`, so that its complement is. Hence the principal filter of `{a}` is an ultrafilter. -/
private theorem isBooleanUltrafilter_principalFilterOver_singleton (a : ℕ) :
    IsBooleanUltrafilter (principalFilterOver ({a} : Set ℕ)) := by
  refine ⟨isBooleanFilter_principalFilterOver_singleton a, fun u => ?_⟩
  by_cases h : a ∈ u
  · left
    show ({a} : Set ℕ) ⊆ u
    exact Set.singleton_subset_iff.2 h
  · right
    show ({a} : Set ℕ) ⊆ uᶜ
    exact Set.singleton_subset_iff.2 (Set.mem_compl h)

/-- Halbeisen 6.S.principal_ultrafilter_prime_omega. For a natural number `a`, the principal filter of the
singleton `{a}` is an ultrafilter over `ω` and is principal. -/
theorem principal_filter_singleton_ultrafilter (a : ℕ) :
    IsBooleanUltrafilter (principalFilterOver ({a} : Set ℕ)) ∧
      IsPrincipalBooleanFilter (principalFilterOver ({a} : Set ℕ)) := by
  refine ⟨isBooleanUltrafilter_principalFilterOver_singleton a, ?_⟩
  refine ⟨isBooleanFilter_principalFilterOver_singleton a, {a}, ?_⟩
  ext v
  exact Iff.rfl

/-- Halbeisen 6.S.principal_ultrafilter_prime_omega. For a natural number `a`, the dual ideal of the
singleton `{a}` is a principal ideal over `ω` and is prime. -/
theorem principal_ideal_singleton_prime (a : ℕ) :
    IsPrincipalBooleanIdeal (principalIdealOver ({a} : Set ℕ)) ∧
      IsPrimeBooleanIdeal (principalIdealOver ({a} : Set ℕ)) := by
  refine ⟨isPrincipalBooleanIdeal_principalIdealOver (Set.singleton_nonempty a), ?_⟩
  show IsPrimeBooleanIdeal (dualOf (principalFilterOver ({a} : Set ℕ)))
  refine (isBooleanUltrafilter_dualOf_iff (dualOf (principalFilterOver ({a} : Set ℕ)))).1 ?_
  rw [dualOf_dualOf]
  exact isBooleanUltrafilter_principalFilterOver_singleton a

end Halbeisen
