/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTypeThreeStrongKC
public import TopologyByExample.Operators.KolmogorovQuotient
public import TopologyByExample.Theorems.KCSquareRefinements
import TopologyByExample.Theorems.LeafBundle025
import TopologyByExample.Theorems.QuotientCoverProperties
import TopologyByExample.Theorems.QuotientPointProperties

/-!
# Sequential selection and compact covers via the Kolmogorov quotient

The quotient of a sequential, completely normal R₀ space is strongly KC.
This permits Fréchet selection at points of countable type and in the
countably compact case. A σ-compact R₁ space also inherits closed
refinements from its Hausdorff quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.QuotientSelection

open KolmogorovQuotient

variable {X : Type*} [TopologicalSpace X]

/-- A σ-compact space has the closed refinement property as soon as
its Kolmogorov quotient is Hausdorff. -/
theorem subparacompact [R1Space X] [SigmaCompactSpace X] : SubparacompactSpace X := by
  have := t2Space_iff_r1Space.mpr (inferInstance : R1Space X)
  have := sigmaCompactSpace_iff.mpr (inferInstance : SigmaCompactSpace X)
  have := kcSquare_of_t2Space (X := SeparationQuotient X)
  exact subparacompactSpace_iff.mp subparacompact_of_kcSquare_of_sigmaCompact

variable [CompletelyNormalSpace X] [R0Space X] [SequentialSpace X]

/-- Every countably compact subset is closed in the quotient. -/
private theorem quotient_strong : StronglyKCSpace (SeparationQuotient X) := by
  have := t1Space_iff_r0Space.mpr (inferInstance : R0Space X)
  have := completelyNormalSpace_iff.mpr (inferInstance : CompletelyNormalSpace X)
  have := sequentialSpace_iff.mpr (inferInstance : SequentialSpace X)
  exact SatA.t2_sequential_stronglyKC

/-- Complete normality and sequentiality suffice for Fréchet selection
in countably compact R₀ spaces. -/
theorem frechet_countablyCompact [CountablyCompactSpace X] : FrechetUrysohnSpace X := by
  have := quotient_strong (X := X)
  have := completelyNormalSpace_iff.mpr (inferInstance : CompletelyNormalSpace X)
  have := countablyCompactSpace_iff.mpr (inferInstance : CountablyCompactSpace X)
  exact frechetUrysohnSpace_iff.mp Alpha.frechet_of_countablyCompact_stronglyKC

/-- Fréchet selection in completely normal sequential R₀ spaces of
pointwise countable type. -/
theorem frechet_type (h : PointwiseCountableType X) : FrechetUrysohnSpace X := by
  have := quotient_strong (X := X)
  have := completelyNormalSpace_iff.mpr (inferInstance : CompletelyNormalSpace X)
  exact frechetUrysohnSpace_iff.mp
    (Alpha.frechet_of_stronglyKC_type (pointwiseCountableType_iff.mpr h))

end TopologyByExample.QuotientSelection
