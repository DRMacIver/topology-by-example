/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10

/-!
# Halbeisen 10.S.completely_ramsey_implies_ramsey: completely Ramsey sets are Ramsey

This item is a remark after the definition of a completely Ramsey set. Specialising that definition to the
empty finite set `s = ∅` and to the whole of `ω` as the infinite set `x` gives a homogeneity alternative for
the subsets of `[ω]^ω`, and this is exactly the Ramsey property of the glossary (`HasRamseyProperty`, Chapter 4).
The item is stated for a set `C ⊆ [ω]^ω`, as the glossary's definition of completely Ramsey requires; that
restriction is written out as an explicit hypothesis `hC`, following the glossary's list of dropped conditions.
The proof is omitted in the book as obvious and is left to a later stage here. The converse implication is
not part of this item.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 10.S.completely_ramsey_implies_ramsey. Every completely Ramsey set `C ⊆ [ω]^ω` has the Ramsey
property: taking the empty finite set and the whole of `ω` in the definition of completely Ramsey yields an
infinite set `y` with `[∅, y]^ω` either inside `C` or disjoint from `C`. -/
theorem completely_ramsey_implies_ramsey (C : Set (Set ℕ)) (hC : C ⊆ infSubsets (univ : Set ℕ))
    (hCR : IsCompletelyRamsey C) : HasRamseyProperty C := by
  sorry

end Halbeisen
