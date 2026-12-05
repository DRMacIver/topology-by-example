/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.S.ultrafilter_union_property: the union property of ultrafilters and positive sets

The item makes three claims about a set of naturals that lies in a union. First, for an ultrafilter on `ω` (the
glossary type `Ultrafilter ℕ`), if the union of two sets belongs to it then one of the two sets belongs to it.
Second, this fails for filters in general: there is a filter of the kind the chapter works with, all of whose
members are infinite, for which the property does not hold. Third, the property holds for the positive sets
`F⁺` (the glossary predicate `positiveSets`) of such a filter. The filter hypothesis `IsFilterInInfSubsets F` of
the third claim is the chapter's standing condition that filters lie in `[ω]^ω`; the second claim quantifies over
filters with the same condition, which is the chapter's reading of "filters". Both are stated as the book's
standing condition requires, so the statements carry no hypothesis the book does not state.
The book's statement of the third claim is its Lemma 11.1, and the item's remark omits its proof as obvious.
No deferred parts are formalized, and no hypothesis is added beyond the restored filter condition.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 11.S.ultrafilter_union_property. For an ultrafilter `U` on `ω`, if the union of two sets lies in
`U`, then one of the two sets lies in `U`. -/
theorem ultrafilter_union_mem_or_mem (U : Ultrafilter ℕ) {x y : Set ℕ} (h : x ∪ y ∈ U) :
    x ∈ U ∨ y ∈ U := by
  sorry

/-- Halbeisen 11.S.ultrafilter_union_property. The union property fails for filters in general: there is a
filter `F` on `ω` with all members infinite, and two sets whose union lies in `F` while neither lies in `F`. -/
theorem filter_union_mem_or_mem_fails :
    ¬ ∀ (F : Filter ℕ), IsFilterInInfSubsets F → ∀ x y : Set ℕ, x ∪ y ∈ F → x ∈ F ∨ y ∈ F := by
  sorry

/-- Halbeisen 11.S.ultrafilter_union_property (Lemma 11.1 of the book). For a filter `F` on `ω` with all members
infinite, if the union of two sets is a positive set of `F`, then one of the two sets is a positive set of `F`. -/
theorem positiveSets_union_mem_or_mem {F : Filter ℕ} (hF : IsFilterInInfSubsets F) {x y : Set ℕ}
    (h : x ∪ y ∈ positiveSets F) : x ∈ positiveSets F ∨ y ∈ positiveSets F := by
  sorry

end Halbeisen
