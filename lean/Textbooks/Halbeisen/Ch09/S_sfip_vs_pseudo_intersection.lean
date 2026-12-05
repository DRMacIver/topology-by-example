/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.S.sfip_vs_pseudo_intersection: the sfip compared with pseudo-intersections

The item compares the strong finite intersection property (`HasSFIP`) with the existence of a
pseudo-intersection (`HasPseudoIntersection`). It makes four claims. A family of infinite sets that has a
pseudo-intersection has the sfip. Every filter on `ω` whose members are all infinite has the sfip, its
family of members being `F.sets`. No ultrafilter on `ω` whose members are all infinite has a
pseudo-intersection. Consequently the converse of the first claim fails: some family has the sfip and no
pseudo-intersection. The book gives these as general claims about arbitrary filters and ultrafilters, and
names no particular object, so each is a universal statement, and the last one is an existential statement
with no witness named.

The glossary's `IsPseudoIntersection` does not require its family to lie in `[ω]^ω`, but the book's
definition does. The first claim therefore keeps the hypothesis `F ⊆ [ω]^ω` (in Lean `infSubsets univ`),
which is the restored condition of the glossary entry. This reading is the book's, and it is flagged. The
claim holds without the restriction as well. A filter `F ⊆ [ω]^ω` is written as `IsFilterInInfSubsets F`,
and an ultrafilter `U ⊆ [ω]^ω` as `IsFilterInInfSubsets (U : Filter ℕ)`. For an ultrafilter this is
equivalent to the chapter's non-principality convention, `(U : Filter ℕ) ≤ Filter.cofinite`.

The item contains no deferred parts, and no degenerate-case hypothesis is added. Its proofs are
given in the book by short arguments, which are not yet written here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 9.S.sfip_vs_pseudo_intersection. A family of infinite subsets of `ω` that has a
pseudo-intersection has the strong finite intersection property. -/
theorem hasSFIP_of_hasPseudoIntersection {F : Set (Set ℕ)}
    (hF : F ⊆ infSubsets (Set.univ : Set ℕ)) (h : HasPseudoIntersection F) : HasSFIP F := by
  sorry

/-- Halbeisen 9.S.sfip_vs_pseudo_intersection. Every filter on `ω` all of whose members are infinite
has the strong finite intersection property, its family of members being `F.sets`. -/
theorem hasSFIP_sets_of_filter {F : Filter ℕ} (hF : IsFilterInInfSubsets F) : HasSFIP F.sets := by
  sorry

/-- Halbeisen 9.S.sfip_vs_pseudo_intersection. No ultrafilter on `ω` all of whose members are infinite
has a pseudo-intersection. -/
theorem not_hasPseudoIntersection_sets_of_ultrafilter (U : Ultrafilter ℕ)
    (hU : IsFilterInInfSubsets (U : Filter ℕ)) :
    ¬ HasPseudoIntersection (U : Filter ℕ).sets := by
  sorry

/-- Halbeisen 9.S.sfip_vs_pseudo_intersection. The converse of the first claim fails: some family of
subsets of `ω` has the strong finite intersection property and no pseudo-intersection. -/
theorem exists_hasSFIP_not_hasPseudoIntersection :
    ∃ F : Set (Set ℕ), HasSFIP F ∧ ¬ HasPseudoIntersection F := by
  sorry

end Halbeisen
