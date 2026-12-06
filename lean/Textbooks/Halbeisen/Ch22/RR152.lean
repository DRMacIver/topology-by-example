/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22
import Halbeisen.Glossary.Ch09
import Halbeisen.Glossary.Ch11
import Halbeisen.Glossary.Ch14

/-!
# Halbeisen, Related Result 152: the covering number of the meagre sets equal to the dominating number gives pure Q-points

This file records the claims of the Related Result that the equality of the covering number of the meagre sets
with the dominating number yields pure Q-points. The first claim is stated: under that equality there is a family
of pure Q-points of cardinality two to the power of the continuum, no two of which are isomorphic. The glossary
notions used are `covMeagre` (the covering number of the meagre sets, Chapter 14), `dominatingNumber` (Chapter 9),
`IsPureQPointUltrafilter` and `IsomorphicUltrafilters` (Chapter 11). The second claim of the item, that the
equality is not necessary for pure Q-points, is a consistency statement and is recorded as a deferred part; it is
not stated here.

Nothing in this file is proved.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen, Related Result 152. If the covering number of the meagre sets of the Baire space equals the
dominating number, then there is a family of pure Q-points, of cardinality two to the power of the continuum,
any two distinct members of which are not isomorphic. Only the first claim of the item is stated. -/
def RelatedResult.covMeagre_eq_dominatingNumber_gives_pure_Qpoints : Prop :=
  covMeagre = dominatingNumber →
    ∃ F : Set (Ultrafilter ℕ),
      (∀ U ∈ F, IsPureQPointUltrafilter U) ∧
      (∀ U ∈ F, ∀ V ∈ F, U ≠ V → ¬ IsomorphicUltrafilters U V) ∧
      #F = (2 : Cardinal.{0}) ^ Cardinal.continuum.{0}

end Halbeisen
