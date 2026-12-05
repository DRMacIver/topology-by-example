/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.1: pairs in an infinite set

For every positive number `r`, every infinite subset `S` of `ω`, and every colouring of the
2-element subsets of `S` with `r` colours, there is an infinite subset `H` of `S` whose 2-element
subsets all receive one colour. This is the case `n = 2` of Ramsey's theorem. The colouring is a
total function on finite subsets of `ω`, and the statement mentions only its values on `[S]^2`.
Infinite subsets of `ω` are `Set ℕ` members of `infSubsets`, and monochromatic means
`IsMonochromatic` from the chapter glossary. The book's proof is not formalized here; it is given
as `by sorry` until the proof stage.

No claim of this item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 4.1. For a positive number `r`, an infinite `S ⊆ ω` and an `r`-colouring of the
2-element subsets of `S`, some infinite `H ⊆ S` has all its 2-element subsets of one colour. -/
theorem exists_infinite_monochromatic_pairs (r : ℕ) (hr : 0 < r) (S : Set ℕ)
    (hS : S ∈ infSubsets (Set.univ : Set ℕ)) (π : Finset ℕ → Fin r) :
    ∃ H ∈ infSubsets S, IsMonochromatic π 2 H := by
  sorry

end Halbeisen
