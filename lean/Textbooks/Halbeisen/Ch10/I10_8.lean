/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10

/-!
# Halbeisen 10.8: the generalised Suslin operation preserves complete Ramsey sets

Item 10.8 says that when the cardinal `κ` is infinite and smaller than the shattering number `𝔥`, and
each set `Q_s`, indexed by a finite sequence `s` of elements of a set of size `κ`, is a subfamily of
`[ω]^ω` that is completely Ramsey, then the family obtained from the `Q_s` by the generalised Suslin
operation `𝒜_κ` is completely Ramsey too. The statement is one theorem. The index set `seq(κ)` is
encoded as the finite lists over a type `α` of cardinality `κ`, as in the glossary, and the family of
the `Q_s` is a function `Q` on such lists. The standing hypothesis `Q_s ⊆ [ω]^ω` of the book is an
explicit hypothesis, because the glossary predicate for completely Ramsey sets does not require it. The
conclusion also records that the resulting family lies in `[ω]^ω`, which the book takes for granted.

The book proves the item from Proposition 10.7 and the fact that `𝔥` is larger than `κ`. That proposition
is used only in the proof, so this file does not need it, and the item's proof is not part of this
file's statement. No part of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 10.8. Let `κ` be an infinite cardinal below the shattering number `𝔥`, and let `α` be a
type of cardinality `κ`. For each finite sequence `s` over `α` let `Q s` be a subfamily of `[ω]^ω` that
is completely Ramsey. Then the generalised Suslin operation applied to the `Q s` gives a subfamily of
`[ω]^ω` that is completely Ramsey. -/
theorem generalisedSuslin_isCompletelyRamsey_of_lt_shatteringNumber
    (κ : Cardinal.{0}) (hκinf : Cardinal.aleph0 ≤ κ) (hκh : κ < shatteringNumber)
    (α : Type) (hα : Cardinal.mk α = κ)
    (Q : List α → Set (Set ℕ))
    (hQsub : ∀ s : List α, Q s ⊆ infSubsets (Set.univ : Set ℕ))
    (hQ : ∀ s : List α, IsCompletelyRamsey (Q s)) :
    generalisedSuslin Q ⊆ infSubsets (Set.univ : Set ℕ) ∧
      IsCompletelyRamsey (generalisedSuslin Q) := by
  sorry

end Halbeisen
