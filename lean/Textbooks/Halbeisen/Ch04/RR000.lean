/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen, Related Result 0: Canonical Ramsey theorem

This file records the claims the Related Result makes about colourings of the `n`-element subsets of `ω` with
an arbitrary set of colours: the Canonical Ramsey theorem itself, the book's remark that a finite colouring
always falls in the first case (which gives Ramsey's theorem), and the case analysis for `n = 2`. The
`n`-element subsets are the glossary's `finSubsets`, and the increasing enumeration of a finite set of numbers
is the local definition `ithElem`, counted from `0` (so the book's positions `1, …, n` are the indices
`0, …, n - 1`). The colouring is a total function on finite sets, as the glossary convention requires. The
book's remark that the `2^n` choices of `I` are the canonical colourings is an interpretation, not a claim, and
is not stated. Nothing here is proved in this formalization.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

universe u

-- LOCAL DEF
/-- Halbeisen, Related Result 0 (local notion). The `i`-th element of a finite set of numbers in increasing order, counting from `0`. The value is
only used for `i` below the cardinality of the set. -/
def ithElem (x : Finset ℕ) (i : ℕ) : ℕ :=
  (x.sort).getD i 0

/-- Halbeisen, Related Result 0. For every `n` and every colouring of the `n`-element subsets of `ω` with
an arbitrary set of colours, there are an infinite `H ⊆ ω` and a set `I` of positions below `n` such that
two `n`-element subsets of `H` receive the same colour exactly when they agree at every position in `I`.
The second conjunct is the book's remark on finite colourings: for a finite set of colours, any infinite `H`
and any `I` with this property have `I = ∅`, so the colour is constant on the `n`-element subsets of `H`
(Ramsey's theorem). -/
def RelatedResult.canonicalRamsey : Prop :=
  (∀ (n : ℕ) {κ : Type u} (π : Finset ℕ → κ), ∃ (H : Set ℕ) (I : Set (Fin n)),
    H ∈ infSubsets (univ : Set ℕ) ∧
      ∀ x ∈ finSubsets H n, ∀ y ∈ finSubsets H n,
        (π x = π y ↔ ∀ i ∈ I, ithElem x (i : ℕ) = ithElem y (i : ℕ))) ∧
  (∀ (n : ℕ) {κ : Type u} [Finite κ] (π : Finset ℕ → κ) (H : Set ℕ) (I : Set (Fin n)),
    H ∈ infSubsets (univ : Set ℕ) →
    (∀ x ∈ finSubsets H n, ∀ y ∈ finSubsets H n,
        (π x = π y ↔ ∀ i ∈ I, ithElem x (i : ℕ) = ithElem y (i : ℕ))) →
      I = ∅ ∧ ∀ x ∈ finSubsets H n, ∀ y ∈ finSubsets H n, π x = π y)

/-- Halbeisen, Related Result 0, the case `n = 2`. Let a colouring of the pairs of `ω` be given, together
with an infinite `H ⊆ ω` and a set `I` of positions below `2` that satisfy the conclusion of the Canonical
Ramsey theorem for it. Then `I` is one of the four sets `∅`, `{0, 1}`, `{0}`, `{1}` (positions `1, 2` of the
book), and the colour condition takes the corresponding form on all pairs in `[H]^2`: constant colour for
`∅`; equality of the pairs for both positions; agreement at the first position; agreement at the second
position. If the colouring has finitely many colours, then `I = ∅` (the book's remark that we are always in the
first case). -/
def RelatedResult.canonicalRamsey_two : Prop :=
  ∀ {κ : Type u} (π : Finset ℕ → κ) (H : Set ℕ) (I : Set (Fin 2)),
    H ∈ infSubsets (univ : Set ℕ) →
    (∀ x ∈ finSubsets H 2, ∀ y ∈ finSubsets H 2,
        (π x = π y ↔ ∀ i ∈ I, ithElem x (i : ℕ) = ithElem y (i : ℕ))) →
      (I = ∅ ∨ I = univ ∨ I = {0} ∨ I = {1}) ∧
      (I = ∅ → ∀ x ∈ finSubsets H 2, ∀ y ∈ finSubsets H 2, π x = π y) ∧
      (I = univ → ∀ x ∈ finSubsets H 2, ∀ y ∈ finSubsets H 2, (π x = π y ↔ x = y)) ∧
      (I = {0} → ∀ x ∈ finSubsets H 2, ∀ y ∈ finSubsets H 2,
        (π x = π y ↔ ithElem x 0 = ithElem y 0)) ∧
      (I = {1} → ∀ x ∈ finSubsets H 2, ∀ y ∈ finSubsets H 2,
        (π x = π y ↔ ithElem x 1 = ithElem y 1)) ∧
      (Finite κ → I = ∅)

end Halbeisen
