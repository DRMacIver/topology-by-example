/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
public import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ
public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep29FIrrationalPlane
public import TopologyByExample.OpenProblems.Solutions.HedgehogSweep
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Theorems.PolishSpacesExclusionsV3
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Operators.WedgeBlowUpCovering
import TopologyByExample.Theorems.PolishSpacesDimDecomp

/-!
# Eight Polish witnesses from a single closed-point wedge

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.FixedPointWedges

open PolishSpaces FrontierMined
open Spaces.TopologistsSineCurveChain
open Spaces.CountableMetricHedgehog (Hedgehog)

/-- Resolution of TBE-OP-5638. -/
theorem op5638 : PartialMatchIrrationalCoordinatePlaneHasDimAtMostOne :=
  Sweep29FIrrationalPlane.dimAtMostOne

/-- Resolution of TBE-OP-5639. -/
theorem op5639 : PartialMatchIrrationalCoordinatePlaneHasFiniteDimensional :=
  Sweep29FIrrationalPlane.finiteDimensional

/-- Resolution of TBE-OP-5776. -/
theorem op5776 : ¬ PartialMatchTopologistsSineCurveChainHasPathConnected :=
  not_pathPreconnectedSpace

/-- Resolution of TBE-OP-5771. -/
theorem op5771 : ¬ PartialMatchTopologistsSineCurveChainHasContractible :=
  fun (_ : ContractibleSpace Space) ↦ not_pathPreconnectedSpace contractible_pathPreconnected

private theorem connected : PreconnectedSpace Space := by
  let := fixedPoint
  exact fixedPointProperty_preconnected

/-- Resolution of TBE-OP-5389. -/
theorem op5389 : PolishSpacesRowMUA4x036ConnectedAndNotContractibleAndNotCompactAndLocallyCompact :=
  ⟨Space, inferInstance, not_compact, inferInstance, connected, op5771, inferInstance,
    separableSpace⟩

/-- Resolution of TBE-OP-5445. -/
theorem op5445 : PolishSpacesRowMUA4x094ConnectedAndNotPathConnectedAndNotCompactAndLocallHCC537D :=
  ⟨Space, inferInstance, not_compact, inferInstance, connected, inferInstance,
    not_pathPreconnectedSpace, separableSpace⟩

private abbrev Cube := ℕ → unitInterval
private abbrev Core := ClosedPointWedge Space Cube
private abbrev Bouquet := ClosedPointWedge Core Hedgehog

private structure Profile (X : Type) [TopologicalSpace X] : Prop where
  complete : IsCompletelyMetrizableSpace X
  sep : SeparableSpace X
  fpp : FixedPointProperty X
  noLocal : ¬ LocallyCompactSpace X
  noPath : ¬ PathPreconnectedSpace X
  noLC : ¬ LocallyConnectedSpace X
  noCount : ¬ CountableDimensionalSpace X
  noDisp : ¬ HasCountableDispersionSet X
  noBi : ¬ BihomogeneousSpace X

-- Each summand contributes a different obstruction, preserved by the two wedges.
private theorem profile : Profile Bouquet := by
  let := separableSpace
  let := fixedPoint
  let : Nonempty Space := nonempty_of_fixedPointProperty
  let : HasClosedPoint Space := hasClosedPoint_of_t1Space
  let : HasClosedPoint Cube := hasClosedPoint_of_t1Space
  let : HasClosedPoint Core := ClosedPointWedge.hasClosedPoint
  let := Spaces.CountableMetricHedgehog.isCompletelyMetrizableSpace
  let := Spaces.CountableMetricHedgehog.separable
  let := Spaces.CountableMetricHedgehog.fpp
  let : Nonempty Hedgehog := nonempty_of_fixedPointProperty
  let : HasClosedPoint Hedgehog := hasClosedPoint_of_t1Space
  let : IsCompletelyMetrizableSpace Bouquet :=
    ClosedPointWedge.isCompletelyMetrizableSpace_iff.mpr
      ⟨ClosedPointWedge.isCompletelyMetrizableSpace_iff.mpr ⟨inferInstance, inferInstance⟩,
        inferInstance⟩
  let : SeparableSpace Bouquet := ClosedPointWedge.separableSpace_iff.mpr
    ⟨ClosedPointWedge.separableSpace_iff.mpr ⟨inferInstance, inferInstance⟩, inferInstance⟩
  let : SigmaCompactSpace Bouquet := ClosedPointWedge.sigmaCompactSpace_iff.mpr
    ⟨ClosedPointWedge.sigmaCompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩,
      Spaces.CountableMetricHedgehog.sigmaCompactSpace⟩
  have hn : ¬ LocallyCompactSpace Bouquet := by
    intro h
    let : WeaklyLocallyCompactSpace Hedgehog :=
      (ClosedPointWedge.weaklyLocallyCompactSpace_iff.mp
        (inferInstance : WeaklyLocallyCompactSpace Bouquet)).2
    exact HedgehogSweep.not_locallyCompact inferInstance
  refine ⟨inferInstance, inferInstance, wedge_fixedPointProperty_iff.mpr
    ⟨wedge_fixedPointProperty_iff.mpr ⟨fixedPoint, fixedPointProperty_hilbertCube⟩,
      inferInstance⟩, hn, ?_, ?_, ?_, ?_, ?_⟩
  · intro h
    exact not_pathPreconnectedSpace (ClosedPointWedge.pathPreconnectedSpace_iff.mp
      (ClosedPointWedge.pathPreconnectedSpace_iff.mp h).1).1
  · intro h
    let := (ClosedPointWedge.locallyConnectedSpace_iff.mp
      (ClosedPointWedge.locallyConnectedSpace_iff.mp h).1).1
    exact not_fixedPointProperty_of_locallyCompact_locallyConnected_noncompact
      not_compact fixedPoint
  · intro h
    let : CountableDimensionalSpace Cube := (wedge_countableDimensional_iff.mp
      (wedge_countableDimensional_iff.mp h).1).2
    exact not_weaklyInfiniteDimensionalSpace_hilbertCube
      countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional
  · intro h
    exact hilbertCube_not_hasCountableDispersionSet (wedge_hasCountableDispersionSet_iff.mp
      (wedge_hasCountableDispersionSet_iff.mp h).1).2
  · intro h
    let : HomogeneousSpace Bouquet := bihomogeneous_homogeneous
    exact hn homogeneous_sigmaCompact_t2_baire_locallyCompact

private theorem noContract : ¬ ContractibleSpace Bouquet :=
  fun _ ↦ profile.noPath contractible_pathPreconnected

private theorem noFinite : ¬ FiniteDimensionalSpace Bouquet := by
  intro h
  let := profile.complete
  let := profile.sep
  exact profile.noCount finiteDimensional_secondCountable_regular_countableDimensional

private theorem noOne : ¬ DimAtMostOneSpace Bouquet :=
  fun _ ↦ noFinite dimAtMostOne_finiteDimensional

/-- Resolution of TBE-OP-5364. -/
theorem op5364 : PolishSpacesRowMUA3x009NotHasCountableDispersionSetAndFixedPointPropertyAHF557BD :=
  ⟨Bouquet, inferInstance,
    (fun _ ↦ by let := profile.complete; exact profile.noLocal inferInstance),
    profile.complete, profile.fpp, profile.noDisp,
    profile.sep⟩

/-- Resolution of TBE-OP-5373. -/
theorem op5373 : PolishSpacesRowMUA3x018NotLocallyConnectedAndFixedPointPropertyAndNotDimAH9C2BD5 :=
  ⟨Bouquet, inferInstance,
    profile.complete, noOne, profile.fpp, profile.noLC,
    profile.sep⟩

/-- Resolution of TBE-OP-5421. -/
theorem op5421 : PolishSpacesRowMUA3x069NotContractibleAndFixedPointPropertyAndNotFiniteDiH6C066C :=
  ⟨Bouquet, inferInstance,
    profile.complete, noContract, noFinite, profile.fpp,
    profile.sep⟩

/-- Resolution of TBE-OP-5480. -/
theorem op5480 : PolishSpacesRowMUA3x129NotContractibleAndFixedPointPropertyAndNotCountablHD924BE :=
  ⟨Bouquet, inferInstance,
    profile.complete, noContract, profile.noCount, profile.fpp,
    profile.sep⟩

/-- Resolution of TBE-OP-5481. -/
theorem op5481 : PolishSpacesRowMUA3x130NotHasCountableDispersionSetAndFixedPointPropertyAH3369A1 :=
  ⟨Bouquet, inferInstance,
    profile.complete, profile.fpp, profile.noDisp, profile.noLocal,
    profile.sep⟩

/-- Resolution of TBE-OP-5505. -/
theorem op5505 : PolishSpacesRowMUA4x154NotContractibleAndFixedPointPropertyAndNotBihomogeH1D646B :=
  ⟨Bouquet, inferInstance,
    profile.noBi, profile.complete, noContract, noOne, profile.fpp,
    profile.sep⟩

/-- Resolution of TBE-OP-5512. -/
theorem op5512 : PolishSpacesRowMUA3x161NotPathConnectedAndFixedPointPropertyAndNotDimAtMostOne :=
  ⟨Bouquet, inferInstance,
    profile.complete, noOne, profile.fpp, profile.noPath,
    profile.sep⟩

/-- Resolution of TBE-OP-5513. -/
theorem op5513 : PolishSpacesRowMUA3x162NotLocallyConnectedAndFixedPointPropertyAndNotFiniHA117B4 :=
  ⟨Bouquet, inferInstance,
    profile.complete, noFinite, profile.fpp, profile.noLC,
    profile.sep⟩

end TopologyByExample.OpenProblems.Solutions.FixedPointWedges
