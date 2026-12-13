/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp6672
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.Theorems.CardinalityBounds
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.LocallyConnectedZeroDimensional
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.SizeTwoGapResolutions
import TopologyByExample.Theorems.TriageBatch4Theorems
import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Spaces.RigidTreeExamples

/-!
# Further properties of the rigid extension of the Stone–Čech compactification

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone

open FrontierMined RigidTreeAttachment

attribute [local instance] StoneCechNaturals.separableSpace

private theorem has_rigid : RigidSpace Stone := inferInstance

private theorem has_zeroDimensional : ZeroDimensionalSpace Stone := inferInstance

private theorem has_totallySeparated : TotallySeparatedSpace Stone := inferInstance

private theorem has_totallyDisconnected : TotallyDisconnectedSpace Stone :=
  inferInstance

private theorem has_completelyRegular : CompletelyRegularSpace Stone :=
  inferInstance

private theorem has_regular : RegularSpace Stone := by
  have := has_completelyRegular
  exact inferInstance

private theorem has_lindelof : LindelofSpace Stone :=
  inferInstance

private theorem has_normal : NormalSpace Stone := by
  have := has_regular
  have := has_lindelof
  exact inferInstance

private theorem has_paracompact : ParacompactSpace Stone := by
  have := has_regular
  have := has_lindelof
  exact paracompactSpace_of_regularSpace_of_lindelofSpace

private theorem has_fullyT4 : FullyT4Space Stone := by
  have := has_normal
  have := has_paracompact
  exact fullyT4Space_of_normalSpace_of_paracompactSpace

private theorem has_t2 : T2Space Stone := inferInstance

private theorem has_t1 : T1Space Stone :=
  inferInstance

private theorem has_fullyNormal : FullyT4Space Stone ∧ T1Space Stone := by
  have := has_fullyT4
  have := has_t1
  exact fullyNormalSpace_of_fullyT4Space_of_t1Space

private theorem no_hereditarilySeparable : ¬(HereditarilySeparableSpace Stone) := by
  intro h
  apply Stone.not_countablyTight
  exact CompactHausdorff.hereditarilySeparable_countablyTight

private theorem has_kcSpace : KCSpace Stone :=
  kcSpace_of_t2Space

private theorem has_kcSquare : KCSquare Stone :=
  kcSquare_of_t2Space

private theorem has_t0 : T0Space Stone :=
  rigid_t0Space

private theorem has_realcompact : RealcompactSpace Stone := by
  have := has_completelyRegular
  have := has_t0
  have := has_lindelof
  exact realcompactSpace_of_lindelofSpace

private theorem has_urysohn : T25Space Stone :=
  inferInstance

private theorem has_functionallyHausdorff : FunctionallyHausdorffSpace Stone :=
  inferInstance

private theorem has_dSpace : DSpace Stone := by
  have := has_t1
  exact dSpace_of_t1Space

private theorem has_wellFiltered : WellFilteredSpace Stone := by
  have := has_kcSpace
  exact wellFilteredSpace_of_kcSpace

private theorem has_uniqueSequentialLimits : UniqueSequentialLimitsSpace Stone := by
  have := has_kcSpace
  exact uniqueSequentialLimitsSpace_of_kcSpace

private theorem has_sober : SoberSpace Stone :=
  soberSpace_of_t2Space

private theorem no_completelyNormal : ¬(CompletelyNormalSpace Stone) := by
  have := Stone.containsBetaNat
  exact CompactHausdorff.containsBetaNat_not_completelyNormal

private theorem no_sequentiallyCompact : ¬(SeqCompactSpace Stone) := by
  have := Stone.containsBetaNat
  exact CompactHausdorff.containsBetaNat_t2_not_seqCompact

private theorem has_coherent : CoherentSpace Stone := by
  have := has_kcSpace
  exact coherentSpace_of_kcSpace

private theorem has_totallyPathDisconnected : TotallyPathDisconnectedSpace Stone := by
  have := has_totallyDisconnected
  exact inferInstance

private theorem has_semiregular : SemiregularSpace Stone := by
  have := has_regular
  exact inferInstance

private theorem no_perfectlyNormal : ¬(PerfectlyNormalSpace Stone) := by
  intro h
  apply no_completelyNormal
  exact inferInstance

private theorem no_locallyConnected : ¬(LocallyConnectedSpace Stone) := by
  intro h
  apply no_perfectlyNormal
  exact perfectlyNormalSpace_of_locallyConnected_zeroDimensional

private theorem no_scattered : ¬(ScatteredSpace Stone) := by
  have := Stone.containsBetaNat
  exact SizeTwoGapResolutions.not_scatteredSpace_of_containsBetaNat

private theorem no_discrete : ¬(DiscreteTopology Stone) := by
  intro h
  apply no_scattered
  exact inferInstance

private theorem no_locallyPathConnected : ¬(LocallyPathConnectedSpace Stone) := by
  intro h
  have := has_totallyPathDisconnected
  have := h
  apply no_discrete
  exact TotallyPathDisconnectedSpace.discreteTopology

private theorem has_countableDispersionSet : HasCountableDispersionSet Stone := by
  have := has_totallyDisconnected
  exact inferInstance

private theorem has_weightAtMostC : WeightAtMostContinuum Stone := by
  have := has_regular
  exact CompactHausdorff.separable_regular_weightAtMostContinuum

private theorem has_cardinalityAtMost2ToC : Cardinal.mk Stone ≤ 2 ^ Cardinal.continuum :=
  cardinalityAtMostTwoToContinuum_of_separable_t2

/-- TBE-OP-6726 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op6726 : Curated100Frontier6726 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, has_zeroDimensional⟩

/-- TBE-OP-6730 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op6730 : Curated100Frontier6730 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, has_totallySeparated⟩

/-- TBE-OP-6739 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op6739 : Curated100Frontier6739 :=
  ⟨Stone, inferInstance, has_rigid, has_totallySeparated, Stone.not_countablyTight⟩

/-- TBE-OP-6783 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op6783 : Curated100Frontier6783 :=
  ⟨Stone, inferInstance, has_rigid, has_zeroDimensional, Stone.not_countablyTight⟩

/-- TBE-OP-6787 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op6787 : Curated100Frontier6787 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, has_totallyDisconnected⟩

/-- TBE-OP-6799 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op6799 : Curated100Frontier6799 :=
  ⟨Stone, inferInstance, has_rigid, has_totallyDisconnected, Stone.not_countablyTight⟩

/-- TBE-OP-6890 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op6890 : Curated100Frontier6890 :=
  ⟨Stone, inferInstance, has_fullyNormal.1, has_fullyNormal.2, has_rigid,
    no_hereditarilySeparable⟩

/-- TBE-OP-7059 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7059 : Curated100Frontier7059 :=
  ⟨Stone, inferInstance, has_completelyRegular, Stone.containsBetaNat, has_rigid⟩

/-- TBE-OP-7063 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7063 : Curated100Frontier7063 :=
  ⟨Stone, inferInstance, has_kcSpace, has_rigid, Stone.not_countablyTight⟩

/-- TBE-OP-7065 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7065 : Curated100Frontier7065 :=
  ⟨Stone, inferInstance, has_kcSquare, has_rigid, Stone.not_countablyTight⟩

/-- TBE-OP-7069 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7069 : Curated100Frontier7069 :=
  ⟨Stone, inferInstance, has_rigid, has_t2, Stone.not_countablyTight⟩

/-- TBE-OP-7073 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7073 : Curated100Frontier7073 :=
  ⟨Stone, inferInstance, has_realcompact, has_rigid, no_hereditarilySeparable⟩

/-- TBE-OP-7076 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7076 : Curated100Frontier7076 :=
  ⟨Stone, inferInstance, has_rigid, has_urysohn, Stone.not_countablyTight⟩

/-- TBE-OP-7084 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7084 : Curated100Frontier7084 :=
  ⟨Stone, inferInstance, has_functionallyHausdorff, has_rigid, Stone.not_countablyTight⟩

/-- TBE-OP-7087 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7087 : Curated100Frontier7087 :=
  ⟨Stone, inferInstance, has_regular, has_rigid, Stone.not_countablyTight⟩

/-- TBE-OP-7089 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7089 : Curated100Frontier7089 :=
  ⟨Stone, inferInstance, has_completelyRegular, has_rigid, Stone.not_countablyTight⟩

/-- TBE-OP-7120 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7120 : Curated100Frontier7120 :=
  ⟨Stone, inferInstance, has_dSpace, has_rigid, Stone.not_countablyTight⟩

/-- TBE-OP-7129 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7129 : Curated100Frontier7129 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_fullyNormal.1, has_fullyNormal.2, has_rigid⟩

/-- TBE-OP-7130 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7130 : Curated100Frontier7130 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_realcompact, has_rigid⟩

/-- TBE-OP-7131 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7131 : Curated100Frontier7131 :=
  ⟨Stone, inferInstance, has_rigid, has_t1, Stone.not_countablyTight⟩

/-- TBE-OP-7132 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7132 : Curated100Frontier7132 :=
  ⟨Stone, inferInstance, has_rigid, has_wellFiltered, Stone.not_countablyTight⟩

/-- TBE-OP-7142 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7142 : Curated100Frontier7142 :=
  ⟨Stone, inferInstance, has_rigid, has_uniqueSequentialLimits, Stone.not_countablyTight⟩

/-- TBE-OP-7143 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7143 : Curated100Frontier7143 :=
  ⟨Stone, inferInstance, has_rigid, has_sober, Stone.not_countablyTight⟩

/-- TBE-OP-7149 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7149 : Curated100Frontier7149 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_regular, has_rigid⟩

/-- TBE-OP-7154 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7154 : Curated100Frontier7154 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_functionallyHausdorff, has_rigid⟩

/-- TBE-OP-7166 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7166 : Curated100Frontier7166 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, has_urysohn⟩

/-- TBE-OP-7195 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7195 : Curated100Frontier7195 :=
  ⟨Stone, inferInstance, has_fullyNormal.1, has_fullyNormal.2, has_rigid,
    Stone.not_countablyTight⟩

/-- TBE-OP-7196 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7196 : Curated100Frontier7196 :=
  ⟨Stone, inferInstance, has_realcompact, has_rigid, Stone.not_countablyTight⟩

/-- TBE-OP-7279 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7279 : Curated100Frontier7279 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, has_t2⟩

/-- TBE-OP-7417 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7417 : Curated100Frontier7417 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_kcSquare, has_rigid⟩

/-- TBE-OP-7534 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7534 : Curated100Frontier7534 :=
  ⟨Stone, inferInstance, has_realcompact, has_rigid, no_completelyNormal⟩

/-- TBE-OP-7541 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7541 : Curated100Frontier7541 :=
  ⟨Stone, inferInstance, has_fullyNormal.1, has_fullyNormal.2, has_rigid, no_completelyNormal⟩

/-- TBE-OP-7550 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7550 : Curated100Frontier7550 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_kcSpace, has_rigid⟩

/-- TBE-OP-7605 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7605 : Curated100Frontier7605 :=
  ⟨Stone, inferInstance, has_rigid, Stone.not_countablyTight, no_sequentiallyCompact⟩

/-- TBE-OP-7609 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7609 : Curated100Frontier7609 :=
  ⟨Stone, inferInstance, has_coherent, has_rigid, Stone.not_countablyTight⟩

/-- TBE-OP-7680 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7680 : Curated100Frontier7680 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, has_totallyPathDisconnected⟩

/-- TBE-OP-7716 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7716 : Curated100Frontier7716 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, has_t1⟩

/-- TBE-OP-7735 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7735 : Curated100Frontier7735 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, has_uniqueSequentialLimits⟩

/-- TBE-OP-7780 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7780 : Curated100Frontier7780 :=
  ⟨Stone, inferInstance, has_rigid, has_semiregular, Stone.not_countablyTight⟩

/-- TBE-OP-7810 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7810 : Curated100Frontier7810 :=
  ⟨Stone, inferInstance, has_rigid, Stone.not_countablyTight, no_locallyConnected⟩

/-- TBE-OP-7829 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7829 : Curated100Frontier7829 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_dSpace, has_rigid⟩

/-- TBE-OP-7855 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7855 : Curated100Frontier7855 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, has_wellFiltered⟩

/-- TBE-OP-7871 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7871 : Curated100Frontier7871 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, has_sober⟩

/-- TBE-OP-7921 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7921 : Curated100Frontier7921 :=
  ⟨Stone, inferInstance, has_rigid, Stone.not_countablyTight, no_locallyPathConnected⟩

/-- TBE-OP-8047 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op8047 : Curated100Frontier8047 :=
  ⟨Stone, inferInstance, has_rigid, has_totallyPathDisconnected, Stone.not_countablyTight⟩

/-- TBE-OP-8137 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op8137 : Curated100Frontier8137 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, no_sequentiallyCompact⟩

/-- TBE-OP-8551 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op8551 : Curated100Frontier8551 :=
  ⟨Stone, inferInstance, has_coherent, Stone.containsBetaNat, has_rigid⟩

/-- TBE-OP-8623 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op8623 : Curated100Frontier8623 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_countableDispersionSet, has_rigid⟩

/-- TBE-OP-8637 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op8637 : Curated100Frontier8637 :=
  ⟨Stone, inferInstance, has_countableDispersionSet, has_rigid, Stone.not_countablyTight⟩

/-- TBE-OP-8796 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op8796 : Curated100Frontier8796 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, no_locallyPathConnected⟩

/-- TBE-OP-8855 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op8855 : Curated100Frontier8855 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, has_semiregular⟩

/-- TBE-OP-8874 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op8874 : Curated100Frontier8874 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, no_locallyConnected⟩

/-- TBE-OP-9236 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op9236 : Curated100Frontier9236 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, has_weightAtMostC⟩

/-- TBE-OP-9586 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op9586 : Curated100Frontier9586 :=
  ⟨Stone, inferInstance, has_rigid, has_weightAtMostC, Stone.not_countablyTight⟩

/-- TBE-OP-9677 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op9677 : Curated100Frontier9677 :=
  ⟨Stone, inferInstance, has_cardinalityAtMost2ToC, has_rigid, Stone.not_countablyTight⟩

/-- TBE-OP-9838 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op9838 : Curated100Frontier9838 :=
  ⟨Stone, inferInstance, has_cardinalityAtMost2ToC, Stone.containsBetaNat, has_rigid⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone
