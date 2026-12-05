/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10

/-!
# Halbeisen 10.1: additivity and covering number of the Ramsey-null ideal equal the shattering number

Item 10.1 says that the additivity and the covering number of the ideal of completely Ramsey-null sets
both equal the shattering number. The two equalities are stated as two theorems. The inequality
between the two additivity-type numbers, which the book also uses on the way, belongs to the proof and
is not stated here. The objects are the glossary's `ramseyNullAdditivity` and `ramseyNullCovering`
(both defined over `ramseyNullIdeal`, whose members are subsets of `[ω]^ω` as the book requires) and
`shatteringNumber` from Chapter 9. Nothing is cited or assumed, and no part of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open scoped Cardinal

/-- Halbeisen 10.1. The additivity of the ideal of completely Ramsey-null sets equals the shattering
number `𝔥`. -/
theorem ramseyNullAdditivity_eq_shatteringNumber :
    ramseyNullAdditivity = shatteringNumber := by
  sorry

/-- Halbeisen 10.1. The covering number of the ideal of completely Ramsey-null sets equals the
shattering number `𝔥`. -/
theorem ramseyNullCovering_eq_shatteringNumber :
    ramseyNullCovering = shatteringNumber := by
  sorry

end Halbeisen
