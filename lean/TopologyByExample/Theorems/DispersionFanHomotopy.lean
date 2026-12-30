/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionFanImage
public import TopologyByExample.Theorems.CurveTestsPower
public import TopologyByExample.Theorems.CurveRankCyclic
import TopologyByExample.Theorems.DispersionLightDimension
import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.Operators.QuotientTests
import TopologyByExample.Operators.KolmogorovQuotient
import TopologyByExample.Theorems.HomologyPairs

/-!
# Factoring the compact tests under fan tightness

The compact Hausdorff image of a compact locally connected metrizable
source admits an injective map to the given space. In particular its
covering dimension is at most one. The resulting test on homotopy
classes also works after passage to the Kolmogorov quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.DispersionFan

universe u

variable {X : Type u} [TopologicalSpace X]

variable [HasCountableDispersionSet X] [h : FanTightness .fin X]

/-- The Hausdorff image has dimension at most one by the light map criterion. -/
theorem factors [T1Space X] (hc : ClosedOff X) : CurveTests.Factors CurveTests.Curve X := by
  intro A _ _ _ _ _ f
  let := metrizableSpaceMetric A
  have : LocallyPathConnectedSpace A :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  have ht := t2_range hc f.continuous
  have : CompactSpace (range f) := isCompact_iff_compactSpace.mp (isCompact_range f.continuous)
  let i := ContinuousMap.subtypeVal (range f)
  have hd : DimAtMostOneSpace (range f) := MonotoneLight.dimension i
    (fun x _ hs _ _ hy _ hz ↦ Subtype.ext
      ((show i _ = x from hs hy).trans (show i _ = x from hs hz).symm))
  exact ⟨range f, inferInstance, ⟨ht, hd⟩, ⟨_, f.continuous.rangeFactorization⟩, i, .refl _⟩

variable [hr : R0Space X] [hk : CoherentSpace X]

open KolmogorovQuotient

/-- Test either by compact Hausdorff spaces or by well-ordered sequences.
A homotopy inverse of the Kolmogorov quotient map supplies the final map. -/
theorem quotient_factors (hp : RadialMore.Pseudo X ∨ CompactlyGeneratedSpace X) :
    CurveTests.Factors CurveTests.Curve X := by
  have := SeparationQuotient.t1Space_iff.mpr hr
  have := coherentSpace_iff.mpr hk
  have := hasCountableDispersionSet_of (X := X)
  have := FanTightness.of_isEmbedding isEmbedding_mkSection h
  obtain ⟨e⟩ := LocalHomotopy.separationEquiv X
  have hc : ClosedOff (SeparationQuotient X) := by
    rcases hp with hp | hp
    · have := QuotientTests.pseudo_separation.mpr hp
      exact closedOff_of_pseudoradial
    have := QuotientTests.generated_separation.mpr hp
    exact closedOff_of_compactlyGenerated
  intro A _ _ _ _ _ f
  exact CurveTests.Factors.of_dominated (P := CurveTests.Curve) (Y := SeparationQuotient X)
    (factors hc) e.toFun e.invFun e.left_inv f

/-- Higher homotopy groups vanish. -/
theorem aspherical (hp : RadialMore.Pseudo X ∨ CompactlyGeneratedSpace X) :
    AsphericalSpace X := (CurveTests.conclusion (quotient_factors hp)).1

/-- The fundamental groups have no torsion. -/
theorem torsionFree (hp : RadialMore.Pseudo X ∨ CompactlyGeneratedSpace X) :
    TorsionFreeFundamentalGroupSpace X := (CurveTests.conclusion (quotient_factors hp)).2.1

/-- The integral homology has no torsion. -/
theorem torsionFree_homology (hp : RadialMore.Pseudo X ∨ CompactlyGeneratedSpace X) :
    TorsionFreeHomologySpace X := (CurveTests.conclusion (quotient_factors hp)).2.2.1

/-- Finite generation passes from the fundamental group to integral homology. -/
theorem fg_homology (hp : RadialMore.Pseudo X ∨ CompactlyGeneratedSpace X)
    [PathPreconnectedSpace X] [FinitelyGeneratedFundamentalGroupSpace X] :
    FinitelyGeneratedHomologySpace X :=
  CurveRank.fg_homology_of_higher (CurveTests.conclusion (quotient_factors hp)).2.2.2

end TopologyByExample.DispersionFan
