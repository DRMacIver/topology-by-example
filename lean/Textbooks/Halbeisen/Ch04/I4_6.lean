/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.6: monochromatic products of finite sets

The theorem is a product form of the finite Ramsey theorem. Given `r ≥ 1` colours and exponents `n₁, …, nₗ`,
for every bound `m` at least each `nᵢ` there is a finite `N` such that every `r`-colouring of the product of the
families `[N]^{nᵢ}` has, for each `i`, a set `Mᵢ ∈ [N]^m` whose product `[M₁]^{n₁} × ⋯ × [Mₗ]^{nₗ}` is
monochromatic. Colourings of products are total functions on tuples of finite sets, and monochromatic products are
the glossary notion `IsMonochromaticProduct`. The book's `N` and `Mᵢ` are natural numbers and finite subsets of
`ω`, rendered as `ℕ` and `Finset ℕ` with `[N]^m` given by `finSubsets (Set.Iio N) m`. The statement has no extra
hypotheses: the case `l = 0` is covered vacuously by the bound on `m`.

The proof in the book is an induction on `l` using a product argument; it is not formalized here. Nothing in the
item was deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 4.6. For every `m` with `m ≥ nᵢ` for all `i`, there is `N` such that every `r`-colouring of
the product `[N]^{n₁} × ⋯ × [N]^{nₗ}` admits sets `Mᵢ ∈ [N]^m` with `[M₁]^{n₁} × ⋯ × [Mₗ]^{nₗ}`
monochromatic. -/
theorem finite_product_ramsey (r l : ℕ) (hr : 0 < r) (n : Fin l → ℕ) :
    ∀ m : ℕ, (∀ i, n i ≤ m) →
      ∃ N : ℕ, ∀ π : (Fin l → Finset ℕ) → Fin r,
        ∃ M : Fin l → Finset ℕ, (∀ i, M i ∈ finSubsets (Set.Iio N) m) ∧
          IsMonochromaticProduct π n (fun i => (M i : Set ℕ)) := by
  sorry

end Halbeisen
