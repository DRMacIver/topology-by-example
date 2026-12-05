/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.S.base_matrix_lemma: the Base Matrix Lemma

The item asserts that there is a shattering family `ℋ = {𝒞_ξ : ξ ∈ 𝔥}` of subsets of `[ω]^ω`, indexed by the
shattering number `𝔥`, with the following property: every infinite `X ⊆ ω` contains some member `A` of some
`𝒞_ξ` with `ξ ∈ 𝔥`. In Lean the index set `𝔥` is the set of ordinals below `shatteringNumber.ord`, and the
family is a function `C : Ordinal.{0} → Set (Set ℕ)` whose values on that index set form a shattering family
in the glossary sense, `IsShatteringFamily (C '' Set.Iio shatteringNumber.ord)`. That predicate already
requires each `C ξ` to be a mad family of cardinality `𝔠`, so `C ξ ⊆ [ω]^ω` is also stated explicitly, as the
item writes it. The covering property is stated with `infSubsets (Set.univ : Set ℕ)` for `X ∈ [ω]^ω`.

The statement is existential because the item asserts only that such a family exists; no specific object is
exhibited. Nothing is deferred and no hypothesis is added. The book's proof passes through a refining
shattering family of size `𝔥` and a claim about cardinalities of subfamilies; those belong to the proof
stage and are not part of the statement. The related result that the book cites for this lemma (Related
Result 62) is a separate item and is not used here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 9.S.base_matrix_lemma. There is a shattering family `{C ξ : ξ < 𝔥}` of subsets of `[ω]^ω`,
indexed by the ordinals below the shattering number `𝔥`, such that every infinite `X ⊆ ω` contains some
member of some `C ξ` with `ξ < 𝔥`. -/
theorem exists_shatteringFamily_base_matrix :
    ∃ C : Ordinal.{0} → Set (Set ℕ),
      IsShatteringFamily (C '' Set.Iio shatteringNumber.ord) ∧
        (∀ ξ < shatteringNumber.ord, C ξ ⊆ infSubsets (Set.univ : Set ℕ)) ∧
        ∀ X ∈ infSubsets (Set.univ : Set ℕ), ∃ ξ < shatteringNumber.ord, ∃ A ∈ C ξ, A ⊆ X := by
  sorry

end Halbeisen
