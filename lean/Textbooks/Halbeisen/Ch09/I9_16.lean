/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.16: a mad family refining a small family of mad families

The item states that when fewer than `𝔥` mad families, each of cardinality `𝔠`, are given, indexed by the
ordinals below some cardinal `κ < 𝔥`, there is a mad family of cardinality `𝔠` that refines every one of
them. The index set is `Set.Iio κ.ord`, the usual rendering of the book's `ξ ∈ κ`. The shattering number
`𝔥` is the glossary's `shatteringNumber`.

Refinement is the glossary's `Refines`, which is defined for arbitrary families. The book applies it only to
mad families of cardinality `𝔠`, so both the given families and the refining family `𝔄'` carry the mad and
cardinality conditions explicitly, as the glossary entry for refinement requires. No degenerate-case
hypothesis is added: the empty index set is covered by the statement as written. No claim of the item is
deferred. The proof of the item is not formalized here beyond its statement.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 9.16. Suppose `κ < 𝔥` and, for each ordinal `ξ` below `κ.ord`, `A ξ` is a mad family of
cardinality `𝔠`. Then some mad family of cardinality `𝔠` refines every `A ξ`. -/
theorem exists_mad_refining_of_lt_shatteringNumber
    (κ : Cardinal.{0}) (hκ : κ < shatteringNumber)
    (A : Ordinal.{0} → Set (Set ℕ))
    (hA : ∀ ξ < κ.ord, IsMADFamily (A ξ) ∧ #(A ξ) = Cardinal.continuum) :
    ∃ A' : Set (Set ℕ), IsMADFamily A' ∧ #A' = Cardinal.continuum ∧
      ∀ ξ < κ.ord, Refines A' (A ξ) := by
  sorry

end Halbeisen
