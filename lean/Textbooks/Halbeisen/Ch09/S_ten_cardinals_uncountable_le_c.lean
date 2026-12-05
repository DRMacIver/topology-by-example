/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.S.ten_cardinals_uncountable_le_c: the cardinal characteristics lie between aleph one and the continuum

The item claims that every one of the listed cardinal characteristics lies above aleph zero and does not exceed
the continuum, so that under CH all of them equal the continuum. Each characteristic is its glossary definition, a
least cardinal of the glossary's kind, and "uncountable" is rendered as `Cardinal.aleph0 < κ`. The chapter defines
eleven such characteristics (pseudo-intersection, dominating, bounding, splitting, reaping, almost disjoint,
ultrafilter, independence, homogeneity, partition and shattering numbers); with `ω₁` and the continuum they are the
thirteen cardinals of the chapter's title and summary diagram. The book's statement speaks of ten characteristics;
we read it as covering all eleven, and the statements below cover all eleven (a miscount in the book).

The claims are stated without hypotheses. Some of the characteristics (almost disjoint, independence, homogeneity,
partition and shattering numbers) are least cardinals whose witnesses exist by results later in the chapter
(9.5, 9.8, the shattering-family and Ramsey items); those existence results are not yet formalised here, and the
proofs will need them.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 9.S.ten_cardinals_uncountable_le_c, for the pseudo-intersection number: it is uncountable and at most
the continuum. -/
theorem aleph0_lt_and_le_continuum_pseudoIntersectionNumber :
    Cardinal.aleph0 < pseudoIntersectionNumber ∧ pseudoIntersectionNumber ≤ Cardinal.continuum := by
  sorry

/-- Halbeisen 9.S.ten_cardinals_uncountable_le_c, for the dominating number: it is uncountable and at most the
continuum. -/
theorem aleph0_lt_and_le_continuum_dominatingNumber :
    Cardinal.aleph0 < dominatingNumber ∧ dominatingNumber ≤ Cardinal.continuum := by
  sorry

/-- Halbeisen 9.S.ten_cardinals_uncountable_le_c, for the bounding number: it is uncountable and at most the
continuum. -/
theorem aleph0_lt_and_le_continuum_boundingNumber :
    Cardinal.aleph0 < boundingNumber ∧ boundingNumber ≤ Cardinal.continuum := by
  sorry

/-- Halbeisen 9.S.ten_cardinals_uncountable_le_c, for the splitting number: it is uncountable and at most the
continuum. -/
theorem aleph0_lt_and_le_continuum_splittingNumber :
    Cardinal.aleph0 < splittingNumber ∧ splittingNumber ≤ Cardinal.continuum := by
  sorry

/-- Halbeisen 9.S.ten_cardinals_uncountable_le_c, for the reaping number: it is uncountable and at most the
continuum. -/
theorem aleph0_lt_and_le_continuum_reapingNumber :
    Cardinal.aleph0 < reapingNumber ∧ reapingNumber ≤ Cardinal.continuum := by
  sorry

/-- Halbeisen 9.S.ten_cardinals_uncountable_le_c, for the almost disjointness number: it is uncountable and at most
the continuum. -/
theorem aleph0_lt_and_le_continuum_almostDisjointNumber :
    Cardinal.aleph0 < almostDisjointNumber ∧ almostDisjointNumber ≤ Cardinal.continuum := by
  sorry

/-- Halbeisen 9.S.ten_cardinals_uncountable_le_c, for the ultrafilter number: it is uncountable and at most the
continuum. -/
theorem aleph0_lt_and_le_continuum_ultrafilterNumber :
    Cardinal.aleph0 < ultrafilterNumber ∧ ultrafilterNumber ≤ Cardinal.continuum := by
  sorry

/-- Halbeisen 9.S.ten_cardinals_uncountable_le_c, for the independence number: it is uncountable and at most the
continuum. -/
theorem aleph0_lt_and_le_continuum_independenceNumber :
    Cardinal.aleph0 < independenceNumber ∧ independenceNumber ≤ Cardinal.continuum := by
  sorry

/-- Halbeisen 9.S.ten_cardinals_uncountable_le_c, for the homogeneity number: it is uncountable and at most the
continuum. -/
theorem aleph0_lt_and_le_continuum_homogeneityNumber :
    Cardinal.aleph0 < homogeneityNumber ∧ homogeneityNumber ≤ Cardinal.continuum := by
  sorry

/-- Halbeisen 9.S.ten_cardinals_uncountable_le_c, for the partition number: it is uncountable and at most the
continuum. -/
theorem aleph0_lt_and_le_continuum_partitionNumber :
    Cardinal.aleph0 < partitionNumber ∧ partitionNumber ≤ Cardinal.continuum := by
  sorry

/-- Halbeisen 9.S.ten_cardinals_uncountable_le_c, for the shattering number: it is uncountable and at most the
continuum. -/
theorem aleph0_lt_and_le_continuum_shatteringNumber :
    Cardinal.aleph0 < shatteringNumber ∧ shatteringNumber ≤ Cardinal.continuum := by
  sorry

/-- Halbeisen 9.S.ten_cardinals_uncountable_le_c, the consequence under CH: each of the characteristics equals the
continuum. -/
theorem cardinals_eq_continuum_of_CH (h : CH) :
    pseudoIntersectionNumber = Cardinal.continuum ∧
    dominatingNumber = Cardinal.continuum ∧
    boundingNumber = Cardinal.continuum ∧
    splittingNumber = Cardinal.continuum ∧
    reapingNumber = Cardinal.continuum ∧
    almostDisjointNumber = Cardinal.continuum ∧
    ultrafilterNumber = Cardinal.continuum ∧
    independenceNumber = Cardinal.continuum ∧
    homogeneityNumber = Cardinal.continuum ∧
    partitionNumber = Cardinal.continuum ∧
    shatteringNumber = Cardinal.continuum := by
  sorry

end Halbeisen
