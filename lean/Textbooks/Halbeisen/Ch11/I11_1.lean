/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.1: positive sets of a filter contain one of two summands

The item says that if the positive sets of a filter `F` on `ω` contain a union `x ∪ y`, then they contain
`x` or `y`. The filter is a `Filter ℕ`, and the positive sets are the glossary's `positiveSets F`, that is
the sets whose complement is not in `F`. The book's standing restriction that the filter lies in `[ω]^ω` is
stated as the separate hypothesis `IsFilterInInfSubsets F`, as the glossary requires. The statement is
proved for every filter by the complement argument of the book; the restriction is not used in the proof.
No degenerate-case hypothesis is needed and no hypothesis is added.

The item has no deferred parts. The book's Fact 11.0 and the remarks around the lemma are not part of this
item.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 11.1. If a filter `F` on `ω` lies in `[ω]^ω`, and the positive sets of `F` contain `x ∪ y`,
then they contain `x` or `y`. -/
theorem mem_positiveSets_of_union_mem_positiveSets (F : Filter ℕ) (hF : IsFilterInInfSubsets F)
    (x y : Set ℕ) (h : x ∪ y ∈ positiveSets F) :
    x ∈ positiveSets F ∨ y ∈ positiveSets F := by
  -- The argument below does not use the restriction `hF` to infinite members; the line records that.
  have _ := hF
  by_contra hcon
  -- If neither set is positive, both complements lie in `F`, and so does the complement of their union.
  have hx : xᶜ ∈ F := by
    by_contra h'
    exact hcon (Or.inl h')
  have hy : yᶜ ∈ F := by
    by_contra h'
    exact hcon (Or.inr h')
  have hu : (x ∪ y)ᶜ ∈ F := by
    rw [compl_union]
    exact Filter.inter_mem hx hy
  exact h hu

end Halbeisen
