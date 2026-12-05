/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.empty_cardinal: the cardinal of the empty set

This item is an example: it computes the set-level cardinal of the empty set. The cardinal of a set is the
set of pure sets in the first stage `V_β₀` of the cumulative hierarchy that are equinumerous with it, where
`β₀` is the least ordinal for which such a set exists. For the empty set the book says that the cardinal is
`{∅}`, that `{∅}` is a subset of `V_1`, and that `β₀ = 1`. The formalization states these three claims about
the named glossary objects `ZFSet.scottCard` and `ZFSet.scottRank` (the Scott cardinal and its rank), and
writes the stage `V_1` as `ZFSet.vonNeumann 1`, indexed by the ordinal `1`. The book's general definition of
the cardinal is the glossary item 3.D.cardinal_number and is not restated here.

No claim of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.empty_cardinal. The set-level cardinal of the empty set is the set `{∅}`. -/
theorem scottCard_empty_eq_singleton_empty :
    ZFSet.scottCard (∅ : ZFSet.{u}) = {∅} := by
  sorry

/-- Halbeisen 3.S.empty_cardinal. The singleton `{∅}` is a subset of the first stage `V_1`. -/
theorem singleton_empty_subset_vonNeumann_one :
    ({∅} : ZFSet.{u}) ⊆ ZFSet.vonNeumann (1 : Ordinal.{u}) := by
  sorry

/-- Halbeisen 3.S.empty_cardinal. The rank `β₀` of the cardinal of the empty set is `1`. -/
theorem scottRank_empty_eq_one :
    ZFSet.scottRank (∅ : ZFSet.{u}) = 1 := by
  sorry

end Halbeisen
