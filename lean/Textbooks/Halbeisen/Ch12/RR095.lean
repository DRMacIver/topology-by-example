/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen, Related Result 95: the Graham–Rothschild result

This file translates the one definite claim of Related Result 95 of Chapter 12 that is not a theorem
proved elsewhere in the book: the finite partition theorem of Graham and Rothschild, which the item
cites from the literature without proof. It is stated as a proposition only, in the namespace
`Halbeisen.RelatedResult`, and is not proved here.

The rendering uses the glossary notions `finNBlocks` (the partitions of the number `N` into `n` blocks,
the book's `(N)^n`) and `nBlockCoarsenings` (the `n`-block coarsenings of a partition `H`). Colourings
are total functions on `Set (Set ℕ)`; only their values on the book's domain enter the statement. The
hypothesis `0 < r` is the book's `r ≥ 1`, and it is needed: with no colours no colouring exists.

The remaining material of the item is not stated here. The derivations of Ramsey's theorem and of the
finite Ramsey and Hales–Jewett theorems from the partition theorem and from the Graham–Rothschild
result are implications between theorems of the book, and the item's figure and remarks on the book's
proofs make no mathematical claim of their own. The item's mention of the Dual Ramsey Theorem is a
literature pointer. No degenerate-case hypothesis is added: the statement is written as the book gives it.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen, Related Result 95 (the Graham–Rothschild result, cited from the literature and not proved
here). For all natural numbers `m`, `n` and `r` with `0 < r` and `n ≤ m`, there is `N ≥ m` such that every
`r`-colouring of the `n`-block partitions of `N` admits a partition `H` of `N` into `m` blocks all of whose
`n`-block coarsenings receive one colour. Stated, not proved. -/
def RelatedResult.graham_rothschild : Prop :=
  ∀ m n r : ℕ, 0 < r → n ≤ m →
    ∃ N : ℕ, m ≤ N ∧ ∀ c : Set (Set ℕ) → Fin r,
      ∃ H ∈ finNBlocks N m, ∃ k : Fin r, ∀ Y ∈ nBlockCoarsenings H n, c Y = k

end Halbeisen
