/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.S.product_unbounded_example: a 2-colouring of pairs of singletons with no infinite monochromatic product

The item defines a 2-colouring of `[ω]^1 × [ω]^1`, which gives colour `1` to a pair of singletons `({x}, {y})`
exactly when `x < y`. It states two facts about it: for any two infinite sets `H₁, H₂ ⊆ ω` the product
`[H₁]^1 × [H₂]^1` is not monochromatic, and there are arbitrarily large finite sets `M₁, M₂ ⊆ ω` for which the
product `[M₁]^1 × [M₂]^1` is monochromatic. The colouring is formalized as `productOrderColouring`, a total
function on pairs of finite sets of naturals (`(Fin 2 → Finset ℕ) → Fin 2`), and monochromatic products are the
glossary notion `IsMonochromaticProduct`. The colouring is a `LOCAL DEF`: it is used only by this item.
Its values on pairs of singletons are the book's colouring, and its values on other pairs are an arbitrary
extension that no statement uses.

The two claims are stated as `theorem`s with proofs `by sorry`. The item's remark that the two facts are easy to
see is motivation and is not formalized. No claim of the item is deferred, and no degenerate-case hypothesis is
added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen 4.S.product_unbounded_example. The 2-colouring `π₂` of `[ω]^1 × [ω]^1`: a pair `(s₀, s₁)` of
finite sets gets colour `1` when every element of `s₀` is smaller than every element of `s₁`, and colour `0`
otherwise. On singletons `({x}, {y})` this is the book's rule, colour `1` exactly when `x < y`. -/
def productOrderColouring (x : Fin 2 → Finset ℕ) : Fin 2 :=
  if ∀ a ∈ x 0, ∀ b ∈ x 1, a < b then 1 else 0

/-- Halbeisen 4.S.product_unbounded_example. For any two infinite sets `H₁, H₂ ⊆ ω`, the product
`[H₁]^1 × [H₂]^1` is not monochromatic for the colouring `π₂`. -/
theorem not_isMonochromaticProduct_of_infinite (H₁ H₂ : Set ℕ) (h₁ : H₁.Infinite) (h₂ : H₂.Infinite) :
    ¬ IsMonochromaticProduct productOrderColouring ![1, 1] ![H₁, H₂] := by
  sorry

/-- Halbeisen 4.S.product_unbounded_example. For every `n ∈ ω` there are finite sets `M₁, M₂ ⊆ ω`, each with at
least `n` elements, such that the product `[M₁]^1 × [M₂]^1` is monochromatic for the colouring `π₂`. -/
theorem exists_finite_isMonochromaticProduct (n : ℕ) :
    ∃ M₁ M₂ : Set ℕ, M₁.Finite ∧ M₂.Finite ∧ n ≤ M₁.ncard ∧ n ≤ M₂.ncard ∧
      IsMonochromaticProduct productOrderColouring ![1, 1] ![M₁, M₂] := by
  sorry

end Halbeisen
