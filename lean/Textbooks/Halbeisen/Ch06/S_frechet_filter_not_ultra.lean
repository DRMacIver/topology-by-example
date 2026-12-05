/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch06

/-!
# Halbeisen 6.S.frechet_filter_not_ultra: the Fréchet filter and ideal over ω

The item says that the Fréchet filter on the subsets of ω is a non-principal filter but is not an ultrafilter,
and that the Fréchet ideal is not prime but is non-principal. The glossary objects `frechetFilter` and
`frechetIdeal` are used, and the non-principal notions are the glossary's `IsPrincipalBooleanFilter` and
`IsPrincipalBooleanIdeal`, each read with the glossary's filter or ideal predicate. The book gives an explicit
witness for the failure of ultrafilter-hood: the set of even numbers and its complement are both missing from the
Fréchet filter. This witness is the local definition `evenNumbers`, and the two membership facts are stated about
it. The ultrafilter claim is then stated as a separate theorem. The book's standing non-emptiness conditions and
its other degenerate-case conditions do not arise, since the objects are fixed. No hypothesis is added and nothing
is cited.

Nothing in the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

-- LOCAL DEF
/-- Halbeisen 6.S.frechet_filter_not_ultra (local). The set of all doubles of natural numbers, used as the
explicit witness in the book's argument that the Fréchet filter is not an ultrafilter. -/
def evenNumbers : Set ℕ := Set.range (fun n : ℕ => 2 * n)

/-- Halbeisen 6.S.frechet_filter_not_ultra. The Fréchet filter on the subsets of ω is a filter that is not
principal. -/
theorem frechetFilter_nonprincipal :
    IsBooleanFilter frechetFilter ∧ ¬ IsPrincipalBooleanFilter frechetFilter := by
  sorry

/-- Halbeisen 6.S.frechet_filter_not_ultra. The set of doubles does not belong to the Fréchet filter. -/
theorem evenNumbers_not_mem_frechetFilter : evenNumbers ∉ frechetFilter := by
  sorry

/-- Halbeisen 6.S.frechet_filter_not_ultra. The complement of the set of doubles does not belong to the
Fréchet filter. -/
theorem compl_evenNumbers_not_mem_frechetFilter : evenNumbersᶜ ∉ frechetFilter := by
  sorry

/-- Halbeisen 6.S.frechet_filter_not_ultra. The Fréchet filter on the subsets of ω is not an ultrafilter. -/
theorem frechetFilter_not_ultrafilter : ¬ IsBooleanUltrafilter frechetFilter := by
  sorry

/-- Halbeisen 6.S.frechet_filter_not_ultra. The Fréchet ideal on the subsets of ω is an ideal that is not
prime. -/
theorem frechetIdeal_not_prime : ¬ IsPrimeBooleanIdeal frechetIdeal := by
  sorry

/-- Halbeisen 6.S.frechet_filter_not_ultra. The Fréchet ideal on the subsets of ω is an ideal that is not
principal. -/
theorem frechetIdeal_nonprincipal :
    IsBooleanIdeal frechetIdeal ∧ ¬ IsPrincipalBooleanIdeal frechetIdeal := by
  sorry

end Halbeisen
