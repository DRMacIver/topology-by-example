/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FanTightCurves
public import TopologyByExample.Theorems.CurveGdelta
public import TopologyByExample.Theorems.QuotientCoverProperties
public import TopologyByExample.Theorems.QuotientPointProperties
public import TopologyByExample.Theorems.QuotientCoherence
public import TopologyByExample.Theorems.FilteredCoincidences
import TopologyByExample.Operators.QuotientTests
import TopologyByExample.Theorems.ArtinianQuotient
import TopologyByExample.Theorems.GDeltaProperties
import TopologyByExample.Theorems.QuotientDimensionOne
import all TopologyByExample.Theorems.CurveHomologyTransfer
import all TopologyByExample.Theorems.DispersionLightHomology

/-!
# Tests on a Kolmogorov quotient of dimension at most one

Two ways to obtain a compact curve test on the quotient are to
isolate singletons by countably many open sets, or to make maps
from compact first countable spaces closed by fan selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CurveQuotientTests

open KolmogorovQuotient

variable {X : Type*} [TopologicalSpace X]


/-- The homotopy and integral homology conclusions of the curve test. -/
@[expose] def Conclusion (Y : Type*) [TopologicalSpace Y] : Prop :=
  AsphericalSpace Y ∧ TorsionFreeFundamentalGroupSpace Y ∧ CurveHomology.Conclusion Y

/-- In degree one, use the abelianisation of the fundamental group. -/
theorem Conclusion.generated [PathPreconnectedSpace X] [FinitelyGeneratedFundamentalGroupSpace X]
    (h : Conclusion X) : FinitelyGeneratedHomologySpace X :=
  CurveRank.fg_homology_of_higher h.2.2.2

/-- Trivial first homology implies acyclicity in the nonempty path connected case. -/
theorem Conclusion.acyclic [PathPreconnectedSpace X] [TrivialFirstHomologySpace X]
    (hne : ¬ IsEmpty X) (h : Conclusion X) : AcyclicSpace X :=
  MonotoneLight.acyclic_of_conclusion hne h.2.2

/-- Transfer the conclusions along the quotient equivalence. -/
theorem lift (h : Conclusion (SeparationQuotient X)) : Conclusion X :=
  ⟨asphericalSpace_iff.mp h.1, torsionFreeFundamentalGroupSpace_iff.mp h.2.1,
    KolmogorovQuotient.descend h.2.2⟩

variable [DimAtMostOneSpace X]

/-- The quotient criterion only needs the classes of indistinguishable points to be Gδ. -/
theorem gdelta_class (hg : ∀ y : SeparationQuotient X, IsGδ ({y} : Set (SeparationQuotient X))) :
    Conclusion X := by
  have := dimAtMostOneSpace_iff.mpr (inferInstance : DimAtMostOneSpace X)
  exact lift (CurveTests.conclusion (CurveGdelta.factors hg))

/-- A closed singleton in the Kolmogorov quotient of a Gδ space is Gδ. -/
theorem gdelta [GDeltaSpace X] : Conclusion X := by
  have : T1Space (SeparationQuotient X) := SeparationQuotient.t1Space_iff.mpr GDeltaSpace.r0
  have := gDeltaSpace_iff.mpr (inferInstance : GDeltaSpace X)
  exact gdelta_class fun _ ↦ GDeltaSpace.out isClosed_singleton

/-- First countability with symmetric specialisation suffices. -/
theorem first [R0Space X] [FirstCountableTopology X] : Conclusion X := by
  have := SeparationQuotient.t1Space_iff.mpr (inferInstance : R0Space X)
  have := firstCountableTopology_iff.mpr (inferInstance : FirstCountableTopology X)
  exact gdelta_class gdeltaPoints_of_firstCountable

/-- A direct sequential test using the closed graph theorem. -/
theorem fan [UniqueSequentialLimitsSpace X] [RadialMore.Pseudo X] [FanTightness .fin X] :
    Conclusion X := FanTightness.curves

/-- Coherence and well-filteredness allow unique limits only in the quotient. -/
theorem filtered [R0Space X] [WellFilteredSpace X] [CoherentSpace X]
    [RadialMore.Pseudo X] [FanTightness .fin X] : Conclusion X := by
  have := dimAtMostOneSpace_iff.mpr (inferInstance : DimAtMostOneSpace X)
  have := SeparationQuotient.t1Space_iff.mpr (inferInstance : R0Space X)
  have := coherentSpace_iff.mpr (inferInstance : CoherentSpace X)
  have := wellFilteredSpace_iff.mpr (inferInstance : WellFilteredSpace X)
  have : CompactTests.KTwoHausdorff (SeparationQuotient X) :=
    kTwoHausdorff_of_t1_coherent_wellFiltered
  have : UniqueSequentialLimitsSpace (SeparationQuotient X) := CompactTests.k2h_us
  have := QuotientTests.pseudo_separation.mpr (inferInstance : RadialMore.Pseudo X)
  have := countableFanTightness_iff.mpr (inferInstance : FanTightness .fin X)
  exact lift fan

end TopologyByExample.CurveQuotientTests
