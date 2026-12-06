/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22
import Halbeisen.Ch22.RR155

/-!
# Halbeisen, Related Result 156: Random forcing satisfies the countable chain condition

This file records the claim of the Related Result that random forcing satisfies the countable chain condition.
The poset is the one introduced by Related Result 155, `RandomForcing`, whose conditions are the closed subsets of
the real line with positive Lebesgue measure; this file uses that poset and its order directly, so the two items
speak about the same object. Its order is the usual one for random forcing: a condition `A` is below `B`
exactly when `B ⊆ A`, so that the smaller closed set is the stronger condition. The book's sentence in Related
Result 155 omits the reversal of the inclusion; read literally in the book's Chapter 14 convention, every two
conditions would be compatible and the claim would be trivial. We assume the usual order, as Related Result 155
does.

The claim is stated as `Halbeisen.RelatedResult.random_forcing_satisfies_ccc`, the glossary's `CCC` applied to
the poset. The further claims of the Related Result are not stated: that random forcing is proper, that it is
`ω^ω`-bounding, and that it therefore adds no Cohen reals are statements about generic extensions, and the
pointers to the literature are not mathematical claims. Nothing in this file is proved.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 156. Random forcing satisfies the countable chain condition: every antichain of
its conditions is countable. The poset is `RandomForcing` of Related Result 155. -/
def RelatedResult.random_forcing_satisfies_ccc : Prop :=
  CCC RandomForcing

end Halbeisen
