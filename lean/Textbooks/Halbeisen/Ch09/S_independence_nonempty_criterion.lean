/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.S.independence_nonempty_criterion: independence through non-emptiness

The item is an exercise left to the reader. For an infinite family `I` of subsets of ω, the family is
independent exactly when, for any two disjoint finite subfamilies `I₀` and `J₀` of `I`, the set `⋂ I₀ \ ⋃ J₀`
is non-empty. The statement is the book's equivalence: the glossary's `IsIndependentFamily` on the left, the
non-emptiness condition on the right, with `finSets I` for the finite subfamilies `fin(I)` and the empty
intersection read as ω (glossary convention).

The book's exercise does not assume that `I` lies in `[ω]^ω`. The membership condition is part of the left-hand
notion, and the right-hand condition already forces it: if a member were finite, a minimal trace on it of a
finite intersection of other members would be contained in every remaining member, and that member together
with the minimal intersection refutes the condition. So no hypothesis beyond the infiniteness of `I` is added.

No claim of the item is deferred. The book's proof is left to the reader, so the proof status is left to reader.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 9.S.independence_nonempty_criterion. For an infinite family `I` of subsets of ω, the family
is independent if and only if, for any two disjoint finite subfamilies `I₀` and `J₀` of `I`, the set
`⋂ I₀ \ ⋃ J₀` is non-empty. -/
theorem independent_iff_inter_sdiff_sUnion_ne_empty {I : Set (Set ℕ)} (hI : I.Infinite) :
    IsIndependentFamily I ↔
      ∀ I₀ ∈ finSets I, ∀ J₀ ∈ finSets I, Disjoint I₀ J₀ →
        (⋂ x ∈ I₀, x) \ (⋃ y ∈ J₀, y) ≠ ∅ := by
  sorry

end Halbeisen
