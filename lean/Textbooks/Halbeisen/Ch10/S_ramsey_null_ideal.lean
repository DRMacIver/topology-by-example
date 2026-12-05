/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10

/-!
# Halbeisen 10.S.ramsey_null_ideal: the ideal of completely Ramsey-null sets

This item says that the family of completely Ramsey-null subsets of `[ω]^ω`, the glossary's `ramseyNullIdeal`,
is an ideal. The book's own gloss of "ideal" here is closure under subsets and under finite unions, and the
statement takes exactly those two closure properties, with no further clause (no requirement on the empty
family, and no properness). The finite unions are the unions `C 0 ∪ … ∪ C n` of `n + 1` members, for
`n : ℕ`. The book leaves the proof to the reader as obvious, so the theorem is stated with `sorry` at this stage.

The glossary has no notion of an ideal on a family of sets, so the closure clauses are written out inline.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 10.S.ramsey_null_ideal. The completely Ramsey-null sets are closed under passing to subsets and
under finite unions, so they form an ideal. -/
theorem ramseyNullIdeal_isIdeal :
    (∀ C ∈ ramseyNullIdeal, ∀ C' : Set (Set ℕ), C' ⊆ C → C' ∈ ramseyNullIdeal) ∧
    (∀ (n : ℕ) (Cs : Fin (n + 1) → Set (Set ℕ)),
      (∀ i, Cs i ∈ ramseyNullIdeal) → (⋃ i, Cs i) ∈ ramseyNullIdeal) := by
  sorry

end Halbeisen
