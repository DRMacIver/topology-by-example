/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FanNetworkParacompact
public import TopologyByExample.Theorems.QuotientPointProperties
public import TopologyByExample.Theorems.QuotientCoverProperties
public import TopologyByExample.Theorems.QuotientCoherence
public import TopologyByExample.Operators.QuotientTests
public import TopologyByExample.Operators.KolmogorovQuotient
public import TopologyByExample.Theorems.FilteredCoincidences
public import TopologyByExample.Theorems.CompactTests

/-!
# Closed sequence tests on the Kolmogorov quotient

Apply the network tests after identifying topologically indistinguishable
points. Coherence and well-filteredness give unique sequential limits
in the quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.KolmogorovQuotient

variable {X : Type*} [TopologicalSpace X] [R0Space X] [CoherentSpace X]
  [WellFilteredSpace X]


/-- Limits in the quotient are unique. -/
theorem unique_of_filtered :
    UniqueSequentialLimitsSpace (SeparationQuotient X) := by
  have : T1Space (SeparationQuotient X) := SeparationQuotient.t1Space_iff.mpr inferInstance
  have : CoherentSpace (SeparationQuotient X) := coherentSpace_iff.mpr inferInstance
  have : WellFilteredSpace (SeparationQuotient X) := wellFilteredSpace_iff.mpr inferInstance
  have := kTwoHausdorff_of_t1_coherent_wellFiltered (X := SeparationQuotient X)
  exact CompactTests.k2h_us

variable [RadialMore.Pseudo X]

theorem closed_of_filtered :
    FanTightness.ClosedSequences (SeparationQuotient X) := by
  have := unique_of_filtered (X := X)
  have : RadialMore.Pseudo (SeparationQuotient X) := QuotientTests.pseudo_separation.mpr
    inferInstance
  exact FanTightness.ClosedSequences.of_pseudo

variable [FanTightness .fin X] [SigmaLocallyFiniteNetwork X]

theorem gdelta_compact [LocallyRelativelyCompactSpace X] : GDeltaSpace X := by
  have : LocallyRelativelyCompactSpace (SeparationQuotient X) :=
    locallyRelativelyCompactSpace_iff.mpr inferInstance
  have : FanTightness .fin (SeparationQuotient X) := countableFanTightness_iff.mpr inferInstance
  have : SigmaLocallyFiniteNetwork (SeparationQuotient X) :=
    sigmaLocallyFiniteNetwork_iff.mpr inferInstance
  exact gDeltaSpace_iff.mp (closed_of_filtered (X := X)).local_compact.1

theorem gdelta_cp [CountablyParacompactSpace X] : GDeltaSpace X := by
  have : CountablyParacompactSpace (SeparationQuotient X) :=
    countablyParacompactSpace_iff.mpr inferInstance
  have : FanTightness .fin (SeparationQuotient X) := countableFanTightness_iff.mpr inferInstance
  have : SigmaLocallyFiniteNetwork (SeparationQuotient X) :=
    sigmaLocallyFiniteNetwork_iff.mpr inferInstance
  exact gDeltaSpace_iff.mp (closed_of_filtered (X := X)).closed_gdelta

end TopologyByExample.KolmogorovQuotient
