/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.3: the mad filter of a mad family is a free filter but not an ultrafilter

The item takes a mad family `A` and considers its mad filter `F_A` from the glossary, whose members are
the sets `x` for which the complement of the union of some finite subfamily of `A` is almost contained in `x`. It makes two claims: that `F_A` is a free filter,
and that it is not an ultrafilter. The mad family is the glossary's `IsMADFamily A`, which already contains
the book's requirement that `A` lies in `[ω]^ω` and is infinite. The free filter is `IsFreeFilter`, which
contains the book's requirement that the filter lies in `[ω]^ω`. Not being an ultrafilter is stated as: no
`Ultrafilter ℕ` has `F_A` as its filter. The two claims are separate theorems.

The mad hypothesis is restored wherever the book uses it, as the glossary entry for the mad filter requires.
No degenerate-case hypothesis is needed and no hypothesis is added.

The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 11.3. If `A` is a mad family, then the mad filter `F_A` of `A` is a free filter. -/
theorem madFilter_isFreeFilter {A : Set (Set ℕ)} (hA : IsMADFamily A) :
    IsFreeFilter (madFilter A) := by
  sorry

/-- Halbeisen 11.3. If `A` is a mad family, then the mad filter `F_A` of `A` is not an ultrafilter, that is,
no ultrafilter on `ω` has `F_A` as its filter. -/
theorem madFilter_not_ultrafilter {A : Set (Set ℕ)} (hA : IsMADFamily A) :
    ¬ ∃ U : Ultrafilter ℕ, (U : Filter ℕ) = madFilter A := by
  sorry

end Halbeisen
