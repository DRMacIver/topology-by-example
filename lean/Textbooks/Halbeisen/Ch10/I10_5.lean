/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10

/-!
# Halbeisen 10.5: unions of fewer than the shattering number completely Ramsey sets

Item 10.5 says that the union of a family of fewer than `𝔥` completely Ramsey sets is again completely
Ramsey. The family is a set `𝒞` of subsets of `[ω]^ω`, and the bound is the cardinality `#𝒞 < 𝔥`, with
`𝔥` the glossary's `shatteringNumber` from Chapter 9. An indexed family `(C_ξ)_{ξ ∈ κ}` with `κ < 𝔥` has
range of cardinality at most `κ`, so the set formulation says the same thing. Each member is required to be
a subset of `[ω]^ω`, as the standing convention for completely Ramsey sets requires (the glossary's
`IsCompletelyRamsey` does not carry that restriction, so it is stated as a separate hypothesis). The union
is then a subset of `[ω]^ω` as well, so no extra conclusion is needed. The proof, which uses that a union
of fewer than `𝔥` meagre sets is meagre, belongs to the proof stage and is not stated here. No degenerate
case is excluded and no hypothesis is added beyond the restriction the book carries. No part of the item
is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 10.5. If a family `𝒞` of completely Ramsey subsets of `[ω]^ω` has fewer than `𝔥` members,
then the union of `𝒞` is completely Ramsey. -/
theorem isCompletelyRamsey_sUnion_of_card_lt_shatteringNumber {𝒞 : Set (Set (Set ℕ))}
    (h𝒞 : ∀ C ∈ 𝒞, C ⊆ infSubsets (univ : Set ℕ) ∧ IsCompletelyRamsey C)
    (hcard : #𝒞 < shatteringNumber) :
    IsCompletelyRamsey (⋃₀ 𝒞) := by
  sorry

end Halbeisen
