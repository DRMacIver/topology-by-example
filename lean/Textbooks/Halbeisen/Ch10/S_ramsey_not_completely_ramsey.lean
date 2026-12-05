/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10

/-!
# Halbeisen 10.S.ramsey_not_completely_ramsey: a Ramsey family need not be completely Ramsey

The item says that the converse of the preceding implication fails: some family of subsets of `ω` has the Ramsey
property but is not completely Ramsey. The book leaves the example to the reader, so the item asserts only an
existence claim and exhibits no particular family. The Lean statement says that there is a family `A` of infinite
subsets of `ω`, with `A ⊆ [ω]^ω`, that has the Ramsey property (`HasRamseyProperty`, Chapter 4) and is not completely
Ramsey (`IsCompletelyRamsey`, Chapter 10).

The restriction `A ⊆ [ω]^ω` is the standing condition on the families to which the completely Ramsey notion applies.
The glossary predicate `IsCompletelyRamsey` does not carry it, so it is stated explicitly in the conclusion, as the
glossary's restoration rule requires. Without it, a family containing finite sets could be used as a counterexample
for a reason unrelated to the book's notion. No degenerate-case hypothesis is added.

The book's sentence is a claim about its own preceding definitions and does not depend on other items. Nothing in
the item is deferred. The proof stage is not covered here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 10.S.ramsey_not_completely_ramsey. Some family of infinite subsets of `ω` has the Ramsey property
but is not completely Ramsey. -/
theorem exists_ramsey_not_completely_ramsey :
    ∃ A : Set (Set ℕ), A ⊆ infSubsets (univ : Set ℕ) ∧ HasRamseyProperty A ∧ ¬ IsCompletelyRamsey A := by
  sorry

end Halbeisen
