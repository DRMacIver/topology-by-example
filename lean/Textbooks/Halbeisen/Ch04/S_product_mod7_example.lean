/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.S.product_mod7_example: an infinite monochromatic product of sets of multiples

The book's first example of a generalisation of Ramsey's theorem colours the product
`[ω]^2 × [ω]^3 × [ω]^1` with two colours by a primality test on `2 ^ (x₁ · x₂) + 13 ^ (y₁ · y₂ · y₃) + 17 ^ z₁ - 3`.
It then observes that, for the infinite sets `H₁` of multiples of three, `H₂` of multiples of two and `H₃` of
multiples of six, a calculation modulo seven shows that `[H₁]^2 × [H₂]^3 × [H₃]^1` is an infinite monochromatic set.
The colouring is formalized as `pi1Colouring`, a total function on triples of finite sets of naturals
(`Fin 3 → Finset ℕ → Fin 2`), where the product of the elements of a finite set stands for the book's product of
its elements. The sizes `2, 3, 1` and the sets `H₁, H₂, H₃` are `productSizes` and `productSets`. The claims are
that the product `[H₁]^2 × [H₂]^3 × [H₃]^1` is monochromatic for `pi1Colouring`, and that it is infinite.
Both `pi1Colouring` and the two auxiliary sequences are local to this item and are marked `LOCAL DEF` below.
No claim of the item is deferred, and no degenerate-case hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen 4.S.product_mod7_example. The sizes `2, 3, 1` of the three coordinates of the product
`[ω]^2 × [ω]^3 × [ω]^1`. -/
def productSizes : Fin 3 → ℕ := ![2, 3, 1]

-- LOCAL DEF
/-- Halbeisen 4.S.product_mod7_example. The sets `H₁ = {3 k : k ∈ ω}`, `H₂ = {2 k : k ∈ ω}` and
`H₃ = {6 k : k ∈ ω}` of multiples of three, two and six, in the order of the coordinates. -/
def productSets : Fin 3 → Set ℕ :=
  ![Set.range fun k : ℕ => 3 * k, Set.range fun k : ℕ => 2 * k, Set.range fun k : ℕ => 6 * k]

-- LOCAL DEF
/-- Halbeisen 4.S.product_mod7_example. The colouring `π₁` of the product `[ω]^2 × [ω]^3 × [ω]^1` with two
colours. A triple `x = (x₀, x₁, x₂)` of finite sets, of sizes `2, 3, 1`, gets colour `1` when
`2 ^ (∏ x₀) + 13 ^ (∏ x₁) + 17 ^ (∏ x₂) - 3` is prime and colour `0` otherwise, where `∏ xᵢ` is the product of
the elements of `xᵢ`. On the book's domain this is the book's colouring. The subtraction is harmless: the sum of
the three powers is at least `3`. -/
def pi1Colouring (x : Fin 3 → Finset ℕ) : Fin 2 :=
  if Nat.Prime (2 ^ (∏ a ∈ x 0, a) + 13 ^ (∏ a ∈ x 1, a) + 17 ^ (∏ a ∈ x 2, a) - 3) then 1 else 0

/-- Halbeisen 4.S.product_mod7_example. The product `[H₁]^2 × [H₂]^3 × [H₃]^1` of the sets of multiples of
three, two and six is monochromatic for the colouring `π₁`: all its triples receive one colour. -/
theorem pi1Colouring_isMonochromaticProduct :
    IsMonochromaticProduct pi1Colouring productSizes productSets := by
  sorry

/-- Halbeisen 4.S.product_mod7_example. The product `[H₁]^2 × [H₂]^3 × [H₃]^1` of the sets of multiples of three,
two and six is an infinite set: it has infinitely many triples of finite sets of the prescribed sizes. -/
theorem productSets_product_infinite :
    {x : Fin 3 → Finset ℕ | ∀ i, x i ∈ finSubsets (productSets i) (productSizes i)}.Infinite := by
  sorry

end Halbeisen
