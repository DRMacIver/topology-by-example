/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.5: large homogeneous sets in finite intervals

The corollary says that for fixed `n`, `k` and a positive number of colours `r`, there is a bound `m` such that
every `r`-colouring of the `k`-element subsets of the interval `[n, m]` has a large set that is homogeneous. The
colourings are total functions on finite sets; only their values on the `k`-element subsets of `[n, m]` matter,
and the homogeneous set is required to lie inside `[n, m]`, so that its colouring is one of the colourings of
`[[n, m]]^k`. Largeness is the glossary notion `IsLarge`, and the statement is about the finite set `[n, m]`.

The book's remark that the corollary is not provable in Peano arithmetic is a remark about provability, not part
of this item, and is not formalized here. The book's proof, which uses Ramsey's Theorem 4.0 and the finite Ramsey
theorem 4.2, is not yet formalized: the statement is recorded here with a placeholder proof.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 4.5. For all `n, k` and every positive number `r` of colours there is `m` such that, for every
`r`-colouring of the `k`-element subsets of `[n, m]`, some large set `H ⊆ [n, m]` is homogeneous for it. -/
theorem exists_large_homogeneous_in_interval (n k r : ℕ) (hr : 0 < r) :
    ∃ m : ℕ, ∀ π : Finset ℕ → Fin r,
      ∃ H : Set ℕ, H ⊆ Set.Icc n m ∧ IsLarge H ∧ IsHomogeneous π k H := by
  sorry

end Halbeisen
