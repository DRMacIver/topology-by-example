/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.DiscreteErdosStars
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.BiconnectedObstructions
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompleteProperties
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.CuratedPruningPass1
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.MetricSigmaBasis
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Further properties of the large Erdős star

The results below reuse one witness. Each proof records the additional properties
needed to verify its particular conjunction.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star

open FrontierMined

/-- The Erdős star over the discrete double power set of the reals. -/
private abbrev LargeStar := DoublePowerSetErdosStar

private theorem has_metrizable : MetrizableSpace LargeStar := by
  have := DoublePowerSetErdosStar.isCompletelyMetrizableSpace
  exact metrizableSpace_of_isCompletelyMetrizableSpace

private theorem no_separable : ¬(SeparableSpace LargeStar) := by
  intro h
  have := h
  apply DoublePowerSetErdosStar.not_ccc
  exact countableChainCondition_of_separableSpace

private theorem no_lindelof : ¬(LindelofSpace LargeStar) := by
  intro h
  have := has_metrizable
  have := h
  apply no_separable
  exact inferInstance

private theorem no_secondCountable : ¬(SecondCountableTopology LargeStar) := by
  intro h
  have := h
  apply no_separable
  exact inferInstance

private theorem has_biconnected : BiconnectedSpace LargeStar := by
  have := DoublePowerSetErdosStar.hasDispersionPoint
  exact inferInstance

private theorem has_sigmaLocallyFiniteBase : SigmaLocallyFiniteBase LargeStar := by
  have := has_metrizable
  exact sigmaLocallyFiniteBase_of_metrizableSpace

private theorem has_t0 : T0Space LargeStar := by
  have := DoublePowerSetErdosStar.fixedPointProperty
  exact fixedPointProperty_t0Space

private theorem no_weightAtMostC : ¬(WeightAtMostContinuum LargeStar) := by
  intro h
  have := has_t0
  have := h
  apply DoublePowerSetErdosStar.not_cardinal_le
  exact CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum

private theorem has_submetrizable : SubmetrizableSpace LargeStar := by
  have := has_metrizable
  exact SubmetrizableSpace.of_metrizableSpace

private theorem no_hereditarilySeparable : ¬(HereditarilySeparableSpace LargeStar) := by
  intro h
  have := h
  apply no_separable
  exact CompactHausdorff.hereditarilySeparable_separable

private theorem no_hereditarilyLindelof : ¬(HereditarilyLindelofSpace LargeStar) := by
  intro h
  have := h
  apply DoublePowerSetErdosStar.not_ccc
  exact countableChainCondition_of_hereditarilyLindelofSpace

private theorem has_t2 : T2Space LargeStar := by
  have := has_metrizable
  exact inferInstance

private theorem has_kcSquare : KCSquare LargeStar := by
  have := has_t2
  exact kcSquare_of_t2Space

private theorem has_regular : RegularSpace LargeStar := by
  have := has_metrizable
  exact inferInstance

private theorem has_urysohn : T25Space LargeStar := by
  have := has_t0
  have := has_regular
  exact t25Space_of_t0Space_of_regularSpace

private theorem has_kcSpace : KCSpace LargeStar := by
  have := has_t2
  exact kcSpace_of_t2Space

private theorem has_uniqueSequentialLimits : UniqueSequentialLimitsSpace LargeStar := by
  have := has_kcSpace
  exact uniqueSequentialLimitsSpace_of_kcSpace

private theorem has_dieudonneComplete : DieudonneCompleteSpace LargeStar := by
  have := DoublePowerSetErdosStar.isCompletelyMetrizableSpace
  exact dieudonneComplete_of_completelyMetrizable

private theorem has_completelyRegular : CompletelyRegularSpace LargeStar := by
  have := has_dieudonneComplete
  exact completelyRegular_of_dieudonneComplete

private theorem has_functionallyHausdorff : FunctionallyHausdorffSpace LargeStar := by
  have := has_completelyRegular
  have := has_t0
  exact inferInstance

private theorem has_t1 : T1Space LargeStar := by
  have := has_t2
  exact inferInstance

private theorem has_perfectlyNormal : PerfectlyNormalSpace LargeStar := by
  have := has_metrizable
  exact inferInstance

private theorem has_paracompact : ParacompactSpace LargeStar := by
  have := has_metrizable
  exact paracompactSpace_of_pseudoMetrizableSpace

private theorem has_normal : NormalSpace LargeStar := by
  have := has_paracompact
  have := has_t2
  exact normalSpace_of_paracompactSpace_of_t2Space

private theorem has_fullyT4 : FullyT4Space LargeStar := by
  have := has_normal
  have := has_paracompact
  exact fullyT4Space_of_normalSpace_of_paracompactSpace

private theorem has_fullyNormal : FullyT4Space LargeStar ∧ T1Space LargeStar := by
  have := has_fullyT4
  have := has_t1
  exact fullyNormalSpace_of_fullyT4Space_of_t1Space

private theorem has_hereditarilyParacompact : HereditarilyParacompactSpace LargeStar := by
  have := has_metrizable
  exact CompactHausdorff.metrizable_hereditarilyParacompact

private theorem has_totallyPathDisconnected : TotallyPathDisconnectedSpace LargeStar := by
  have := has_biconnected
  have := has_t2
  exact BiconnectedSpace.totallyPathDisconnectedSpace

/-- TBE-OP-6681 follows from the large Erdős star. -/
theorem op6681 : Curated100Frontier6681 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.isCompletelyMetrizableSpace,
    DoublePowerSetErdosStar.hasDispersionPoint, no_lindelof⟩

/-- TBE-OP-6682 follows from the large Erdős star. -/
theorem op6682 : Curated100Frontier6682 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint, has_metrizable,
    no_secondCountable⟩

/-- TBE-OP-6844 follows from the large Erdős star. -/
theorem op6844 : Curated100Frontier6844 :=
  ⟨LargeStar, inferInstance, has_biconnected,
    DoublePowerSetErdosStar.isCompletelyMetrizableSpace, DoublePowerSetErdosStar.not_ccc⟩

/-- TBE-OP-6845 follows from the large Erdős star. -/
theorem op6845 : Curated100Frontier6845 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint,
    has_sigmaLocallyFiniteBase, no_lindelof⟩

/-- TBE-OP-7041 follows from the large Erdős star. -/
theorem op7041 : Curated100Frontier7041 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.isCompletelyMetrizableSpace,
    DoublePowerSetErdosStar.hasDispersionPoint, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-7061 follows from the large Erdős star. -/
theorem op7061 : Curated100Frontier7061 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint,
    has_metrizable, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-7283 follows from the large Erdős star. -/
theorem op7283 : Curated100Frontier7283 :=
  ⟨LargeStar, inferInstance, has_biconnected,
    DoublePowerSetErdosStar.isCompletelyMetrizableSpace, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-7299 follows from the large Erdős star. -/
theorem op7299 : Curated100Frontier7299 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_metrizable,
    DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-7302 follows from the large Erdős star. -/
theorem op7302 : Curated100Frontier7302 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.isCompletelyMetrizableSpace,
    DoublePowerSetErdosStar.fixedPointProperty, no_lindelof⟩

/-- TBE-OP-7310 follows from the large Erdős star. -/
theorem op7310 : Curated100Frontier7310 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_metrizable,
    no_secondCountable⟩

/-- TBE-OP-7345 follows from the large Erdős star. -/
theorem op7345 : Curated100Frontier7345 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.isCompletelyMetrizableSpace,
    DoublePowerSetErdosStar.hasDispersionPoint, no_weightAtMostC⟩

/-- TBE-OP-7367 follows from the large Erdős star. -/
theorem op7367 : Curated100Frontier7367 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint, has_metrizable,
    no_weightAtMostC⟩

/-- TBE-OP-7424 follows from the large Erdős star. -/
theorem op7424 : Curated100Frontier7424 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    has_sigmaLocallyFiniteBase, no_lindelof⟩

/-- TBE-OP-7507 follows from the large Erdős star. -/
theorem op7507 : Curated100Frontier7507 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_submetrizable, DoublePowerSetErdosStar.not_ccc⟩

/-- TBE-OP-7591 follows from the large Erdős star. -/
theorem op7591 : Curated100Frontier7591 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_submetrizable, no_secondCountable⟩

/-- TBE-OP-7621 follows from the large Erdős star. -/
theorem op7621 : Curated100Frontier7621 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_submetrizable, no_hereditarilySeparable⟩

/-- TBE-OP-7629 follows from the large Erdős star. -/
theorem op7629 : Curated100Frontier7629 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_submetrizable, no_hereditarilyLindelof⟩

/-- TBE-OP-7634 follows from the large Erdős star. -/
theorem op7634 : Curated100Frontier7634 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_submetrizable, no_separable⟩

/-- TBE-OP-7638 follows from the large Erdős star. -/
theorem op7638 : Curated100Frontier7638 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_submetrizable, no_lindelof⟩

/-- TBE-OP-7664 follows from the large Erdős star. -/
theorem op7664 : Curated100Frontier7664 :=
  ⟨LargeStar, inferInstance, has_biconnected,
    DoublePowerSetErdosStar.isCompletelyMetrizableSpace, no_weightAtMostC⟩

/-- TBE-OP-7702 follows from the large Erdős star. -/
theorem op7702 : Curated100Frontier7702 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_metrizable, no_weightAtMostC⟩

/-- TBE-OP-7740 follows from the large Erdős star. -/
theorem op7740 : Curated100Frontier7740 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint,
    has_sigmaLocallyFiniteBase, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-7773 follows from the large Erdős star. -/
theorem op7773 : Curated100Frontier7773 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.isCompletelyMetrizableSpace,
    DoublePowerSetErdosStar.fixedPointProperty, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-7789 follows from the large Erdős star. -/
theorem op7789 : Curated100Frontier7789 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    has_metrizable, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-7868 follows from the large Erdős star. -/
theorem op7868 : Curated100Frontier7868 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint, has_submetrizable,
    DoublePowerSetErdosStar.not_ccc⟩

/-- TBE-OP-7937 follows from the large Erdős star. -/
theorem op7937 : Curated100Frontier7937 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint, has_submetrizable,
    no_secondCountable⟩

/-- TBE-OP-7945 follows from the large Erdős star. -/
theorem op7945 : Curated100Frontier7945 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.isCompletelyMetrizableSpace,
    DoublePowerSetErdosStar.fixedPointProperty, no_weightAtMostC⟩

/-- TBE-OP-7978 follows from the large Erdős star. -/
theorem op7978 : Curated100Frontier7978 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_metrizable,
    no_weightAtMostC⟩

/-- TBE-OP-7983 follows from the large Erdős star. -/
theorem op7983 : Curated100Frontier7983 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint,
    has_submetrizable, no_hereditarilySeparable⟩

/-- TBE-OP-7992 follows from the large Erdős star. -/
theorem op7992 : Curated100Frontier7992 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint,
    has_submetrizable, no_hereditarilyLindelof⟩

/-- TBE-OP-7999 follows from the large Erdős star. -/
theorem op7999 : Curated100Frontier7999 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint, has_submetrizable,
    no_separable⟩

/-- TBE-OP-8005 follows from the large Erdős star. -/
theorem op8005 : Curated100Frontier8005 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint, has_submetrizable,
    no_lindelof⟩

/-- TBE-OP-8077 follows from the large Erdős star. -/
theorem op8077 : Curated100Frontier8077 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_sigmaLocallyFiniteBase,
    DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8112 follows from the large Erdős star. -/
theorem op8112 : Curated100Frontier8112 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_submetrizable,
    no_secondCountable⟩

/-- TBE-OP-8163 follows from the large Erdős star. -/
theorem op8163 : Curated100Frontier8163 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_submetrizable,
    no_separable⟩

/-- TBE-OP-8177 follows from the large Erdős star. -/
theorem op8177 : Curated100Frontier8177 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_submetrizable,
    no_lindelof⟩

/-- TBE-OP-8192 follows from the large Erdős star. -/
theorem op8192 : Curated100Frontier8192 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_submetrizable,
    DoublePowerSetErdosStar.not_ccc⟩

/-- TBE-OP-8209 follows from the large Erdős star. -/
theorem op8209 : Curated100Frontier8209 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_kcSquare,
    DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8219 follows from the large Erdős star. -/
theorem op8219 : Curated100Frontier8219 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_t2,
    DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8230 follows from the large Erdős star. -/
theorem op8230 : Curated100Frontier8230 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint,
    has_sigmaLocallyFiniteBase, no_weightAtMostC⟩

/-- TBE-OP-8236 follows from the large Erdős star. -/
theorem op8236 : Curated100Frontier8236 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_urysohn,
    DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8331 follows from the large Erdős star. -/
theorem op8331 : Curated100Frontier8331 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    has_submetrizable, no_hereditarilySeparable⟩

/-- TBE-OP-8340 follows from the large Erdős star. -/
theorem op8340 : Curated100Frontier8340 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    has_submetrizable, no_hereditarilyLindelof⟩

/-- TBE-OP-8347 follows from the large Erdős star. -/
theorem op8347 : Curated100Frontier8347 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    has_uniqueSequentialLimits, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8373 follows from the large Erdős star. -/
theorem op8373 : Curated100Frontier8373 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_kcSpace,
    DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8434 follows from the large Erdős star. -/
theorem op8434 : Curated100Frontier8434 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_sigmaLocallyFiniteBase, no_weightAtMostC⟩

/-- TBE-OP-8449 follows from the large Erdős star. -/
theorem op8449 : Curated100Frontier8449 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    has_functionallyHausdorff, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8461 follows from the large Erdős star. -/
theorem op8461 : Curated100Frontier8461 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_regular,
    DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8471 follows from the large Erdős star. -/
theorem op8471 : Curated100Frontier8471 :=
  ⟨LargeStar, inferInstance, has_completelyRegular,
    DoublePowerSetErdosStar.fixedPointProperty, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8521 follows from the large Erdős star. -/
theorem op8521 : Curated100Frontier8521 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_t1,
    DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8569 follows from the large Erdős star. -/
theorem op8569 : Curated100Frontier8569 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    has_submetrizable, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8570 follows from the large Erdős star. -/
theorem op8570 : Curated100Frontier8570 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint,
    has_submetrizable, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8606 follows from the large Erdős star. -/
theorem op8606 : Curated100Frontier8606 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    has_perfectlyNormal, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8630 follows from the large Erdős star. -/
theorem op8630 : Curated100Frontier8630 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_fullyNormal,
    DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-8725 follows from the large Erdős star. -/
theorem op8725 : Curated100Frontier8725 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint,
    has_hereditarilyParacompact, no_lindelof⟩

/-- TBE-OP-8788 follows from the large Erdős star. -/
theorem op8788 : Curated100Frontier8788 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_submetrizable, no_weightAtMostC⟩

/-- TBE-OP-8946 follows from the large Erdős star. -/
theorem op8946 : Curated100Frontier8946 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_fullyNormal,
    DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-9148 follows from the large Erdős star. -/
theorem op9148 : Curated100Frontier9148 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_submetrizable,
    DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-9150 follows from the large Erdős star. -/
theorem op9150 : Curated100Frontier9150 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    has_sigmaLocallyFiniteBase, no_weightAtMostC⟩

/-- TBE-OP-9193 follows from the large Erdős star. -/
theorem op9193 : Curated100Frontier9193 :=
  ⟨LargeStar, inferInstance, has_fullyNormal, DoublePowerSetErdosStar.hasDispersionPoint,
    DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-9228 follows from the large Erdős star. -/
theorem op9228 : Curated100Frontier9228 :=
  ⟨LargeStar, inferInstance, has_biconnected, has_fullyNormal, no_weightAtMostC⟩

/-- TBE-OP-9307 follows from the large Erdős star. -/
theorem op9307 : Curated100Frontier9307 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    has_sigmaLocallyFiniteBase, DoublePowerSetErdosStar.not_cardinal_le⟩

/-- TBE-OP-9406 follows from the large Erdős star. -/
theorem op9406 : Curated100Frontier9406 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.hasDispersionPoint, has_submetrizable,
    no_weightAtMostC⟩

/-- TBE-OP-9792 follows from the large Erdős star. -/
theorem op9792 : Curated100Frontier9792 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_perfectlyNormal,
    no_weightAtMostC⟩

/-- TBE-OP-9853 follows from the large Erdős star. -/
theorem op9853 : Curated100Frontier9853 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty, has_submetrizable,
    no_weightAtMostC⟩

/-- TBE-OP-9858 follows from the large Erdős star. -/
theorem op9858 : Curated100Frontier9858 :=
  ⟨LargeStar, inferInstance, has_fullyNormal, DoublePowerSetErdosStar.hasDispersionPoint,
    no_weightAtMostC⟩

/-- TBE-OP-10587 follows from the large Erdős star. -/
theorem op10587 : Curated100Frontier10587 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    has_totallyPathDisconnected, no_weightAtMostC⟩

/-- TBE-OP-10689 follows from the large Erdős star. -/
theorem op10689 : Curated100Frontier10689 :=
  ⟨LargeStar, inferInstance, DoublePowerSetErdosStar.fixedPointProperty,
    has_totallyPathDisconnected, DoublePowerSetErdosStar.not_cardinal_le⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6720.Star
