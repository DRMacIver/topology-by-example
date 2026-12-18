/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.KolmogorovQuotient
public import TopologyByExample.Theorems.CompactHausdorffBatch4ZfcTheorems
import TopologyByExample.Theorems.SparseTwin022

/-!
# Cardinal bounds for Kolmogorov quotients of R₁ spaces

The Kolmogorov quotient map is a closed continuous surjection, so radiality
passes to the quotient. For an R₁ space the quotient is Hausdorff, allowing
the Hausdorff cardinal bounds to count the classes of indistinguishable points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Cardinal TopologicalSpace

namespace TopologyByExample.QuotientRadial

variable {X : Type*} [TopologicalSpace X]

/-- The Kolmogorov quotient of a radial space is radial. -/
theorem radialSpace [RadialSpace X] : RadialSpace (SeparationQuotient X) :=
  CompactHausdorff.radialSpace_of_isClosedMap_surjective SeparationQuotient.continuous_mk
    SeparationQuotient.isClosedMap_mk SeparationQuotient.surjective_mk

variable [R1Space X]

/-- A separable radial R₁ space has at most continuum many indistinguishability classes. -/
theorem radial_separable [RadialSpace X] [SeparableSpace X] :
    #(SeparationQuotient X) ≤ 𝔠 := by
  have := radialSpace (X := X)
  have := KolmogorovQuotient.separableSpace_iff.mpr (inferInstance : SeparableSpace X)
  exact CompactHausdorff.t2_radial_separable_cardAtMostContinuum

/-- A compact radial R₁ space with the countable chain condition has at
most continuum many indistinguishability classes. -/
theorem compact_radial_ccc [CompactSpace X] [RadialSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : #(SeparationQuotient X) ≤ 𝔠 := by
  have := radialSpace (X := X)
  have := KolmogorovQuotient.compactSpace_iff.mpr (inferInstance : CompactSpace X)
  exact CompactHausdorff.compact_t2_radial_ccc_cardAtMostContinuum
    (KolmogorovQuotient.countableChainCondition_iff.mpr hccc)

/-- The Kolmogorov quotient of any separable R₁ space has cardinality at most `2 ^ 𝔠`. -/
theorem separable [SeparableSpace X] : #(SeparationQuotient X) ≤ 2 ^ 𝔠 := by
  have := KolmogorovQuotient.separableSpace_iff.mpr (inferInstance : SeparableSpace X)
  exact cardinalityAtMostTwoToContinuum_of_separable_t2

end TopologyByExample.QuotientRadial
