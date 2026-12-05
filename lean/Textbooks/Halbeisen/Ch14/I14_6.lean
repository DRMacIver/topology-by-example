/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch14

/-!
# Halbeisen 14.6: coding subfamilies of an almost disjoint family by subsets of ω

The item says that, under Martin's Axiom for σ-centred posets, every subfamily `B` of an almost
disjoint family `A ⊆ [ω]^ω` of cardinality `κ < 𝔠` is coded by a single set `c ⊆ ω`: a member `x` of
`A` meets `c` in an infinite set exactly when `x` lies in `B`. The family `A` is a set of infinite
subsets of ω, which is the same thing as the book's indexed family `{x_α : α ∈ κ}`. The Lean statement
takes the book's standing assumption that neither `B` nor `A \ B` is empty as hypotheses; the claim
holds without them, since `c = ∅` and `c = ω` work in those cases. The infinite-cardinality clause
`ℵ₀ ≤ κ` is added as a hypothesis because the book's `κ` is an infinite cardinal. The claim
`|c ∩ x| = ω` is stated with `Cardinal.mk` and `Cardinal.aleph0`. The book's proof uses Theorem 14.5
and Proposition 9.5, which are not formalized here. The proof is deferred to a later stage.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 14.6. Assume the σ-centred form of Martin's Axiom. Take an infinite cardinal `κ` below `𝔠`,
and an almost disjoint collection `A` of infinite subsets of ω having `κ` members. Pick a part `B` of `A`
whose complement in `A` is also nonempty. Then some `c ⊆ ω` meets each `x ∈ A` in a countably infinite
set exactly when `x` belongs to `B`. -/
theorem exists_code_subset_of_ma_sigma_centred
    (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P))
    {κ : Cardinal.{0}} (hκ : Cardinal.aleph0 ≤ κ) (hκc : κ < Cardinal.continuum.{0})
    {A B : Set (Set ℕ)} (hA : IsAlmostDisjointFamily A) (hAκ : Cardinal.mk A = κ)
    (hBA : B ⊆ A) (hBne : B.Nonempty) (hCne : (A \ B).Nonempty) :
    ∃ c : Set ℕ, ∀ x ∈ A, (Cardinal.mk ↥(c ∩ x) = Cardinal.aleph0 ↔ x ∈ B) := by
  sorry

end Halbeisen
