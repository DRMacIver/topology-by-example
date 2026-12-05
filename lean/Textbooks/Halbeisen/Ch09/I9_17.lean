/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.17: refining a shattering family of size 𝔥

The item says that a shattering family indexed by the ordinals below the shattering number `𝔥`, whose
members are `𝔥` many, can be replaced by a refining shattering family indexed the same way, in which each
new mad family refines the corresponding old one. The indexed family is written as a map `A` from ordinals to
sets of subsets of `ℕ`, and the family `{A ξ : ξ < 𝔥}` is the image of `Set.Iio 𝔥.ord`. The hypotheses are
that this image is a shattering family (`IsShatteringFamily`) and that it has cardinality `𝔥`. The conclusion
is an indexed refining shattering family `A'` (`IsRefiningShatteringFamily`) with `A' ξ` refining `A ξ` for
every `ξ < 𝔥`. The glossary notion `Refines` is defined for arbitrary families, so the conclusion restores, for
both families at each index, that they are mad families of cardinality `𝔠` (as the book's use of refinement
requires); for the old families this is also given by the hypothesis.

The book's proof uses its Lemma 9.16, which is a proved result of the book and is not needed to state the item;
the proof is left to the proof stage. The item has a single claim, and no part of it is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 9.17. Let `A` be a family of families of subsets of `ℕ`, indexed by the ordinals below the
shattering number `𝔥`, whose image is a shattering family of cardinality `𝔥`. Under these assumptions,
an indexed refining shattering family `A'` with the same index range exists, in which each `A' ξ` refines
the corresponding `A ξ` for every index `ξ < 𝔥`; the old and new families are mad of cardinality `𝔠`. -/
theorem exists_refining_shattering_family_refining (A : Ordinal.{0} → Set (Set ℕ))
    (hA : IsShatteringFamily (A '' Set.Iio shatteringNumber.ord))
    (hcard : #(A '' Set.Iio shatteringNumber.ord) = shatteringNumber) :
    ∃ A' : Ordinal.{0} → Set (Set ℕ), IsRefiningShatteringFamily shatteringNumber A' ∧
      ∀ ξ < shatteringNumber.ord, IsMADFamily (A ξ) ∧ #(A ξ) = Cardinal.continuum ∧
        Refines (A' ξ) (A ξ) := by
  sorry

end Halbeisen
