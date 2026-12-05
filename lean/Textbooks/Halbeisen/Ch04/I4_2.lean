/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.2: Finite Ramsey theorem

Corollary 4.2 of the book, the finite form of Ramsey's theorem. For positive `r` and `n ≤ m`
there is a bound `N ≥ m` such that every `r`-colouring of the `n`-element subsets of `N` has an
`m`-element set `H ⊆ N` whose `n`-element subsets all receive one colour. The colourings are total
functions `Finset ℕ → Fin r`; only their values on `[N]^n` affect the statement, since the
homogeneity of `H` is checked on `[H]^n ⊆ [N]^n`. The statement is about finite homogeneous sets,
so no infiniteness is required of `H`. The case `n = 0` is covered by the convention that `[H]^0`
is `{∅}`, which is always monochromatic. No hypothesis is added beyond those of the book.

The proof is not formalized here. Proofs are `sorry` at this stage.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 4.2. For all `m, n, r` with `0 < r` and `n ≤ m`, there is `N ≥ m` such that every
`r`-colouring of the `n`-element subsets of `N` has an `m`-element set `H ⊆ N` whose `n`-element
subsets all have one colour. -/
theorem finite_ramsey_theorem (m n r : ℕ) (hr : 0 < r) (hnm : n ≤ m) :
    ∃ N : ℕ, m ≤ N ∧
      ∀ π : Finset ℕ → Fin r,
        ∃ H ∈ finSubsets (Set.Iio N) m, IsHomogeneous π n (H : Set ℕ) := by
  sorry

end Halbeisen
