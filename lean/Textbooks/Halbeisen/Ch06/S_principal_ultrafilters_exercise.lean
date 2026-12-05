/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch06

/-!
# Halbeisen 6.S.principal_ultrafilters_exercise: principal ultrafilters and principal prime ideals over ω

The exercise asks the reader to show two things about the principal objects over ω. First, every principal
ultrafilter over ω is the principal filter `F_{a}` of a singleton `{a}` for some natural number `a`. Second,
every principal prime ideal over ω is the ideal `I_{ω∖{a}}` for some `a`. Both are stated about the glossary
notions: ultrafilters and principal filters on the Boolean algebra `Set ℕ`, and prime and principal ideals of
that algebra, with `principalFilterOver {a}` and `principalIdealOver {a}` as the objects `F_{{a}}` and
`I_{ω∖{a}}`. The glossary's `principalFilterOver` and `principalIdealOver` require a non-empty set in general,
but here the set is the singleton `{a}`, so that requirement holds and nothing is added. No degenerate-case
hypothesis is added. Nothing in the item is deferred and nothing is cited.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 6.S.principal_ultrafilters_exercise. Every principal ultrafilter over ω is the principal
filter of some singleton `{a}` with `a` a natural number. -/
theorem exists_principalFilterOver_singleton_of_principal_ultrafilter (F : Set (Set ℕ))
    (hU : IsBooleanUltrafilter F) (hP : IsPrincipalBooleanFilter F) :
    ∃ a : ℕ, F = principalFilterOver ({a} : Set ℕ) := by
  sorry

/-- Halbeisen 6.S.principal_ultrafilters_exercise. Every principal prime ideal over ω is the principal ideal
`I_{ω∖{a}}` of some singleton `{a}` with `a` a natural number. -/
theorem exists_principalIdealOver_singleton_of_principal_prime_ideal (I : Set (Set ℕ))
    (hI : IsPrincipalBooleanIdeal I) (hP : IsPrimeBooleanIdeal I) :
    ∃ a : ℕ, I = principalIdealOver ({a} : Set ℕ) := by
  sorry

end Halbeisen
