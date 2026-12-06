/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch01

/-!
# Halbeisen 1.S.hom_uncountable: the homogeneous number is uncountable

The item records that the homogeneous number `𝔥𝔬𝔪`, the least cardinality of a family of infinite subsets of
the naturals that contains an infinite homogeneous set for every two-colouring of the pairs, is uncountable. The
statement is about the glossary's named object `Halbeisen.homogeneityNumber` (Chapter 9), and uncountable means
strictly above `Cardinal.aleph0`. The glossary definition already requires the members of the family to be infinite
and each homogeneous set to be a member, so the infiniteness clause the book attaches to "homogeneous" is carried
by the object itself and no extra hypothesis is added.

The item also asserts an independence result: that the axioms of set theory (ZFC) do not settle
whether `𝔥𝔬𝔪` equals `𝔠`, with a pointer to Chapter 18. That is an independence claim about models
and provability, so it is not formalized here (deferred, class `DEFERRED_META`). The item's
comparison with the reaping number is an analogy and carries no claim of its own.

The item has no proof in the book (`left_to_reader`). The proof is left to a later stage.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 1.S.hom_uncountable. The homogeneous number is uncountable, that is, strictly larger than
`ℵ₀`. -/
theorem homogeneityNumber_uncountable : Cardinal.aleph0 < homogeneityNumber := by
  sorry

end Halbeisen
