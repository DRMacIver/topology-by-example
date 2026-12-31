/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTypeThreeStrongKC
public import TopologyByExample.Theorems.StrongKCCovers
public import TopologyByExample.Theorems.CountableHulls
import TopologyByExample.Operators.IndiscreteBlowUps
import TopologyByExample.Theorems.DiscreteLayerNetworks
import TopologyByExample.Theorems.QuotientPointProperties

/-!
# Countable tightness from strong KC on the quotient

For R₁ spaces, discrete layers and the Δ property each make countably
compact subspaces of the Kolmogorov quotient closed. This gives countable
tightness in compactly coherent spaces. With complete normality we also
get sequentiality or Fréchet selection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

open KolmogorovQuotient

variable {X : Type*} [TopologicalSpace X]

/-- A continuous section pulls the Δ property back to the quotient. -/
theorem DeltaSetSpace.kolmogorov (h : DeltaSetSpace X) : DeltaSetSpace (SeparationQuotient X) :=
  of_injective continuous_mkSection mkSection_injective h

namespace Alpha

/-- If countably compact subspaces of the quotient are closed, compact
coherence forces countable tightness. -/
private theorem tight_of_quotient [CompactlyCoherentSpace X]
    (h : StronglyKCSpace (SeparationQuotient X)) : CountablyTightSpace X := by
  have := compactlyCoherentSpace_iff.mpr (inferInstance : CompactlyCoherentSpace X)
  exact countablyTightSpace_iff.mp countablyTight_of_compactlyCoherent_stronglyKC

/-- In the Hausdorff quotient every countably compact Δ-space is closed. -/
theorem tight_of_delta [R1Space X] [CompactlyCoherentSpace X] (h : DeltaSetSpace X) :
    CountablyTightSpace X := by
  have := t2Space_iff_r1Space.mpr (inferInstance : R1Space X)
  have := kcSpace_of_t2Space (X := SeparationQuotient X)
  exact tight_of_quotient h.kolmogorov.stronglyKC

/-- The same argument applies to σ-discrete spaces. -/
theorem tight_of_discrete [R1Space X] [CompactlyCoherentSpace X] [SigmaDiscreteSpace X] :
    CountablyTightSpace X := by
  have := t2Space_iff_r1Space.mpr (inferInstance : R1Space X)
  have := kcSpace_of_t2Space (X := SeparationQuotient X)
  have := SigmaDiscreteSpace.kolmogorov (X := X)
  exact tight_of_quotient SigmaDiscreteSpace.stronglyKC

variable [R0Space X] [CompletelyNormalSpace X]

/-- Complete normality on the T₁ quotient gives sequentiality for
compactly coherent Δ-spaces. -/
theorem sequential_of_delta [CompactlyCoherentSpace X] (h : DeltaSetSpace X) :
    SequentialSpace X := by
  have := t1Space_iff_r0Space.mpr (inferInstance : R0Space X)
  have := completelyNormalSpace_iff.mpr (inferInstance : CompletelyNormalSpace X)
  have := kcSpace_of_t2Space (X := SeparationQuotient X)
  have := h.kolmogorov.stronglyKC
  have := compactlyCoherentSpace_iff.mpr (inferInstance : CompactlyCoherentSpace X)
  exact sequentialSpace_iff.mp sequential_of_compactlyCoherent_stronglyKC

/-- Pointwise countable type allows Fréchet selection in the quotient. -/
theorem frechet_of_delta_type (h : DeltaSetSpace X) (ht : PointwiseCountableType X) :
    FrechetUrysohnSpace X := by
  have := t1Space_iff_r0Space.mpr (inferInstance : R0Space X)
  have := completelyNormalSpace_iff.mpr (inferInstance : CompletelyNormalSpace X)
  have := kcSpace_of_t2Space (X := SeparationQuotient X)
  have := h.kolmogorov.stronglyKC
  exact frechetUrysohnSpace_iff.mp (frechet_of_stronglyKC_type (pointwiseCountableType_iff.mpr ht))

end Alpha

end TopologyByExample
