/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Spaces.CountablyCompactChains
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.PengWu
public import TopologyByExample.Spaces.PengWuZeroDim
public import TopologyByExample.Spaces.SparseTwin007
public import TopologyByExample.Spaces.SparseTwin032
public import TopologyByExample.Theorems.CompactParacompactTransfers
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HarvestedImplications
public import TopologyByExample.Theorems.LeafBundle032
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin085
public import TopologyByExample.Theorems.TinyBundle039
public import TopologyByExample.Theorems.TinyBundle044
public import TopologyByExample.Theorems.UniformConeCovering
public import TopologyByExample.Theorems.UniformConeFixedPoint
public import TopologyByExample.Theorems.UniformConeTransfers

/-!
# Cones over totally disconnected and over Lindelöf spaces

The uniform-height cone is path connected, and it has the fixed-point property when its base is
totally path disconnected. It reflects the separation axioms used here, and it preserves
regularity, the Hausdorff property, perfect normality and the Lindelöf property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologyByExample

namespace TopologyByExample.OpenProblems.Solutions.UniformConeExamples

/-- The cone over the totally disconnected Franklin–Rajagopalan chain has the fixed-point
property. -/
theorem fixedPointProperty_chain : FixedPointProperty (UniformCone FranklinRajagopalanChain) :=
  have := FranklinRajagopalanChain.totallyDisconnectedSpace
  UniformCone.fixedPointProperty

/-- TBE-OP-9523: some regular space with the fixed-point property is not functionally
Hausdorff. -/
theorem curated100Frontier9523 : FrontierMined.Curated100Frontier9523 :=
  ⟨UniformCone FranklinRajagopalanChain, inferInstance, fixedPointProperty_chain, inferInstance,
    fun _ ↦ FranklinRajagopalanChain.not_functionallyHausdorffSpace
      UniformCone.functionallyHausdorffSpace_of⟩

/-- TBE-OP-9632: some regular space with the fixed-point property is not completely regular. -/
theorem curated100Frontier9632 : FrontierMined.Curated100Frontier9632 :=
  ⟨UniformCone FranklinRajagopalanChain, inferInstance, fixedPointProperty_chain, inferInstance,
    fun _ ↦ FranklinRajagopalanChain.not_completelyRegularSpace
      UniformCone.completelyRegularSpace_of⟩

/-- TBE-OP-10435: some Hausdorff space with the fixed-point property is not Urysohn. -/
theorem curated100Frontier10435 : FrontierMined.Curated100Frontier10435 :=
  ⟨UniformCone ArensSquare, inferInstance, UniformCone.fixedPointProperty, inferInstance,
    fun _ ↦ ArensSquare.not_t25Space UniformCone.t25Space_of⟩

/-- TBE-OP-11704: some perfectly normal path connected Lindelöf space is neither locally path
connected nor separable. The cone over the Peng–Wu group is an example in ZFC, so no model of
set theory excludes such spaces. -/
theorem generalObstructionRowMUA11704 : FrontierMined.GeneralObstructionRowMUA11704 := by
  have := PengWu.regular
  have := PengWu.hereditary
  have := PengWuZeroDim.pengWu_zeroDimensionalSpace
  have : PerfectlyNormalSpace PengWu.Space :=
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  refine ⟨UniformCone PengWu.Space, inferInstance, UniformCone.perfectlyNormalSpace_iff.2 this,
    inferInstance, fun _ ↦ ?_, fun h ↦ PengWu.not_separable (UniformCone.separableSpace_iff.1 h),
    UniformCone.lindelofSpace_iff.2 inferInstance⟩
  have : LocallyPathConnectedSpace PengWu.Space := UniformCone.locallyPathConnectedSpace_of
  have : SecondCountableTopology PengWu.Space :=
    HarvestedImplications.secondCountable_of_locallyConnected_zeroDimensional_lindelof
  exact PengWu.not_separable inferInstance

end TopologyByExample.OpenProblems.Solutions.UniformConeExamples
