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

/-- Halbeisen 6.S.principal_ultrafilter_prime_omega. For a natural number `a`, the principal filter of the
singleton `{a}` is an ultrafilter over `ω` and is principal. -/
theorem principal_filter_singleton_ultrafilter (a : ℕ) :
    IsBooleanUltrafilter (principalFilterOver ({a} : Set ℕ)) ∧
      IsPrincipalBooleanFilter (principalFilterOver ({a} : Set ℕ)) := by
  sorry

/-- Halbeisen 6.S.principal_ultrafilter_prime_omega. For a natural number `a`, the dual ideal of the
singleton `{a}` is a principal ideal over `ω` and is prime. -/
theorem principal_ideal_singleton_prime (a : ℕ) :
    IsPrincipalBooleanIdeal (principalIdealOver ({a} : Set ℕ)) ∧
      IsPrimeBooleanIdeal (principalIdealOver ({a} : Set ℕ)) := by
  sorry

end Halbeisen
