/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.5: a characterisation of happy families by decreasing sequences

For a free family `E`, the item says that happiness is equivalent to the following selection property: for every
decreasing sequence `y 0 ⊇ y 1 ⊇ ⋯` of members of `E`, some function `f : ℕ → ℕ` has range in `E`, satisfies
`f 0 ∈ y 0`, and satisfies `f (n + 1) ∈ y (f n)` for every `n`. The sequence is indexed by `ℕ`, so "countable"
means countably infinite here, and the function `f` is an element of `ℕ → ℕ`. The freeness of `E` is the
hypothesis `IsFreeFamily E`, as the book states. The glossary predicate `IsHappyFamily` already includes freeness,
so the equivalence is stated with the hypothesis made explicit. The Lean statement is a single equivalence.

No degenerate-case hypothesis is added, and no reading choice is needed. The book's proof is not formalised here;
the theorem is stated with its proof pending.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 11.5. For a free family `E` of subsets of `ω`, `E` is happy exactly when every decreasing
`ℕ`-indexed sequence of members of `E` admits a function `f : ℕ → ℕ` whose range lies in `E`, with `f 0` in the
first set and `f (n + 1)` in the set indexed by `f n`. -/
theorem isHappyFamily_iff_decreasing_sequence_selection {E : Set (Set ℕ)} (hE : IsFreeFamily E) :
    IsHappyFamily E ↔
      ∀ y : ℕ → Set ℕ, (∀ i, y i ∈ E) → (∀ i, y (i + 1) ⊆ y i) →
        ∃ f : ℕ → ℕ, Set.range f ∈ E ∧ f 0 ∈ y 0 ∧ ∀ n, f (n + 1) ∈ y (f n) := by
  sorry

end Halbeisen
