/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.S.p_well_defined_leq_c: the pseudo-intersection number is well defined and at most `𝔠`

The item justifies, in a single sentence, that the pseudo-intersection number `𝔭` is well defined and
satisfies `𝔭 ≤ 𝔠`. Its justification uses three facts about ultrafilters on `ω` viewed as families of
infinite sets: such a family has the strong finite intersection property, it has no pseudo-intersection,
and it has cardinality `𝔠`. The item is stated as a remark, so each of these facts, the existence of such an
ultrafilter, and the two conclusions are formalized as separate theorems. The first three are claims about
an arbitrary ultrafilter on `ω` whose members are all infinite (the glossary's `IsFilterInInfSubsets`, which
is the book's ultrafilter on `[ω]^ω`); the existence claim is the presupposition that makes `𝔭` well defined.
The conclusions are stated for the glossary's `pseudoIntersectionNumber`, with no hypothesis.

The family of members of such an ultrafilter is `(U : Filter ℕ).sets`, and the restriction of the family
to `[ω]^ω` is stated explicitly, as the glossary's restored condition for the pseudo-intersection notion
requires. The item contains no deferred parts. No degenerate-case hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 9.S.p_well_defined_leq_c. Ultrafilters on `ω` whose members are all infinite exist. -/
theorem exists_ultrafilter_isFilterInInfSubsets :
    ∃ U : Ultrafilter ℕ, IsFilterInInfSubsets (U : Filter ℕ) := by
  sorry

/-- Halbeisen 9.S.p_well_defined_leq_c. The family of members of an ultrafilter on `ω` whose members are all
infinite is a family of infinite subsets of `ω`. -/
theorem ultrafilter_sets_subset_infSubsets {U : Ultrafilter ℕ}
    (hU : IsFilterInInfSubsets (U : Filter ℕ)) :
    (U : Filter ℕ).sets ⊆ infSubsets (Set.univ : Set ℕ) := by
  sorry

/-- Halbeisen 9.S.p_well_defined_leq_c. The family of members of such an ultrafilter has the strong finite
intersection property. -/
theorem ultrafilter_sets_hasSFIP {U : Ultrafilter ℕ}
    (hU : IsFilterInInfSubsets (U : Filter ℕ)) :
    HasSFIP (U : Filter ℕ).sets := by
  sorry

/-- Halbeisen 9.S.p_well_defined_leq_c. The family of members of such an ultrafilter has no
pseudo-intersection. -/
theorem ultrafilter_sets_not_hasPseudoIntersection {U : Ultrafilter ℕ}
    (hU : IsFilterInInfSubsets (U : Filter ℕ)) :
    ¬ HasPseudoIntersection (U : Filter ℕ).sets := by
  sorry

/-- Halbeisen 9.S.p_well_defined_leq_c. Every ultrafilter on `ω` whose members are all infinite, viewed as
its family of members, has cardinality `𝔠`. The book states this without argument. -/
theorem ultrafilter_sets_card_eq_continuum {U : Ultrafilter ℕ}
    (hU : IsFilterInInfSubsets (U : Filter ℕ)) :
    #((U : Filter ℕ).sets) = Cardinal.continuum := by
  sorry

/-- Halbeisen 9.S.p_well_defined_leq_c. The pseudo-intersection number is well defined: some family of
infinite subsets of `ω` has the strong finite intersection property, has no pseudo-intersection, and has
cardinality exactly `𝔭`. -/
theorem pseudoIntersectionNumber_attained :
    ∃ F : Set (Set ℕ), F ⊆ infSubsets (Set.univ : Set ℕ) ∧ HasSFIP F ∧ ¬ HasPseudoIntersection F ∧
      #F = pseudoIntersectionNumber := by
  sorry

/-- Halbeisen 9.S.p_well_defined_leq_c. The pseudo-intersection number is at most the cardinality of the
family of members of any ultrafilter on `ω` whose members are all infinite. This is the argument that
the item gives. -/
theorem pseudoIntersectionNumber_le_of_ultrafilter {U : Ultrafilter ℕ}
    (hU : IsFilterInInfSubsets (U : Filter ℕ)) :
    pseudoIntersectionNumber ≤ #((U : Filter ℕ).sets) := by
  sorry

/-- Halbeisen 9.S.p_well_defined_leq_c. The pseudo-intersection number satisfies `𝔭 ≤ 𝔠`. -/
theorem pseudoIntersectionNumber_le_continuum_of_item :
    pseudoIntersectionNumber ≤ Cardinal.continuum := by
  sorry

end Halbeisen
