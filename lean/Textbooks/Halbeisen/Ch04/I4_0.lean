/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.0: Ramsey's theorem

For every number `n`, every positive number `r` of colours, every infinite set `S ⊆ ω`, and every colouring
of the `n`-element subsets of `S` with `r` colours, there is an infinite subset `H ⊆ S` on which the colouring
is constant on the `n`-element subsets of `H`. The colouring is a total function on finite sets, and the statement
only uses its values on `[S]^n`. The infinite sets are `infSubsets` and the homogeneity is `IsHomogeneous`, both
from the chapter glossary. No degenerate-case hypothesis is added: for `n = 0` every set is homogeneous, and the
statement holds as written.

The book's proof is given in full and is not formalized here yet; the statement only is.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 4.0. Ramsey's theorem: for any `n`, any positive number `r` of colours, any infinite `S ⊆ ω`
and any `r`-colouring of the `n`-element subsets of `S`, there is an infinite `H ⊆ S` that is homogeneous for
the colouring. -/
theorem exists_infSubset_homogeneous (n : ℕ) (r : ℕ) (hr : 0 < r) (S : Set ℕ)
    (hS : S ∈ infSubsets (Set.univ : Set ℕ)) (π : Finset ℕ → Fin r) :
    ∃ H ∈ infSubsets S, IsHomogeneous π n H := by
  sorry

end Halbeisen
