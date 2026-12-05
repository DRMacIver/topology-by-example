/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.leq_iff_injection: the comparison of cardinalities is an injection

This item observes that the book's comparison `|A| ≤ |B|` holds exactly when there is an injective map from `A`
into `B`. The comparison is the glossary notion `CardLE` (the cardinality of `A` equals that of some subset of
`B`), and the formalization states the equivalence with an injection `A → B` between the subtypes of the two sets,
which is a total function on `↥A` whose values lie in `↥B`. The glossary bridge `cardLE_iff` relates `CardLE` to
Mathlib's order on cardinals; this item uses only the definition. The sets are subsets of arbitrary types of one
universe, as the glossary notion requires. No claim of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.leq_iff_injection. For sets `A` and `B`, `|A| ≤ |B|` holds if and only if there is an
injective function from `A` into `B`. -/
theorem cardLE_iff_exists_injective {α β : Type u} (A : Set α) (B : Set β) :
    CardLE A B ↔ ∃ f : A → B, Function.Injective f := by
  sorry

end Halbeisen
