/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.S.free_positive_description: positive sets of free filters and of ultrafilters

The item makes two observations about the positive sets `F⁺` of a filter `F` on `ω`. For a free filter `F`,
a set `x` is positive exactly when its intersection with every member of `F` is countably infinite. A filter
`U` consisting of infinite sets is an ultrafilter exactly when it equals its own family of positive sets.
The glossary's `positiveSets F` is the book's `F⁺`, and "ultrafilter on `[ω]^ω`" for a family is the
glossary's `IsUltrafilterOnInfSubsets`, the family of members of a free ultrafilter. The cardinality `|x ∩ z| = ω`
is written as `Cardinal.mk` equal to `Cardinal.aleph0`.

The hypothesis that the filter `U` lies in `[ω]^ω` is stated explicitly, as the book's standing convention for
filters requires. It is also what makes the book's "ultrafilter" the free one: the claim is read as
"`U` is the family of members of a free ultrafilter on `ω`", which is the glossary's notion.
No degenerate-case hypothesis is added and no part of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 11.S.free_positive_description. For a free filter `F` on `ω`, a set `x` is positive exactly when
`x ∩ z` is countably infinite for every member `z` of `F`. -/
theorem positiveSets_eq_infinite_intersections {F : Filter ℕ} (hF : IsFreeFilter F) :
    positiveSets F = {x : Set ℕ | ∀ z ∈ F, Cardinal.mk (↥(x ∩ z)) = Cardinal.aleph0} := by
  sorry

/-- Halbeisen 11.S.free_positive_description. A filter `U` consisting of infinite sets is an ultrafilter (its
family of members is an ultrafilter on `[ω]^ω`) exactly when `U` equals its family of positive sets. -/
theorem isUltrafilterOnInfSubsets_sets_iff_eq_positiveSets {U : Filter ℕ} (hU : IsFilterInInfSubsets U) :
    IsUltrafilterOnInfSubsets U.sets ↔ U.sets = positiveSets U := by
  sorry

end Halbeisen
