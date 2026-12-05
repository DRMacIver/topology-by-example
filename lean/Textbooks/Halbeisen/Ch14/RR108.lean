/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch14

/-!
# Halbeisen, Related Result 108: MA(countable) and the covering number of the meagre ideal

This file records the claim of the Related Result that the statement MA(countable), Martin's Axiom
restricted to countable posets, is equivalent to the equality `cov(M) = 𝔠`. The claim is stated, not
proved: the book credits the equivalence to a published result and gives no proof here. The posets in
MA(countable) are the countable forcing posets, rendered by the glossary's `MAProp` with the property
`Countable P`. The covering number `cov(M)` is the glossary's `covMeagre`, the least size of a covering
family of meagre subsets of the Baire space. The Related Result's pointers to further literature on
`cov(M)` are not stated.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen, Related Result 108. The statement MA(countable), that is MA(PP) for the property of being a
countable poset, holds exactly when the covering number of the meagre ideal equals the continuum. -/
def RelatedResult.ma_countable_iff_covMeagre_eq_continuum : Prop :=
  MAProp (fun (P : Type) [Preorder P] => Countable P) ↔ covMeagre = Cardinal.continuum.{0}

end Halbeisen
