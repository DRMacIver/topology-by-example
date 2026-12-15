/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp6698
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Spaces.StarMetrization
import TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.Theorems.CWNormal
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.OrdinalPerfectNormality
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.TriageBatch4Theorems

/-!
# Further properties of the rigid CW complex

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6698.Cells

open FrontierMined RigidCW NonseparableRigidCW

private theorem has_cwComplex : CWComplexSpace cellData.X := inferInstance

private theorem has_rigid : RigidSpace cellData.X := inferInstance

private theorem has_perfectlyNormal : PerfectlyNormalSpace cellData.X :=
  CWComplexes.cw_perfectlyNormal

private theorem no_weaklyLocallyCompact : ¬(WeaklyLocallyCompactSpace cellData.X) := by
  intro h
  have := has_perfectlyNormal
  apply cellData.not_firstCountable
  exact firstCountableTopology_of_weaklyLocallyCompactSpace_of_perfectlyNormalSpace

private theorem no_countablyCompact : ¬(CountablyCompactSpace cellData.X) := by
  intro h
  have := has_perfectlyNormal
  apply cellData.not_firstCountable
  exact firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace

private theorem no_sequentiallyCompact : ¬(SeqCompactSpace cellData.X) := by
  intro h
  apply no_countablyCompact
  exact inferInstance

private theorem has_t0 : T0Space cellData.X :=
  rigid_t0Space

private theorem no_weightAtMostC : ¬(WeightAtMostContinuum cellData.X) := by
  intro h
  have := has_t0
  apply not_mk_le
  exact CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum

private theorem no_hereditarilySeparable : ¬(HereditarilySeparableSpace cellData.X) := by
  intro h
  apply cellData.not_separable
  exact CompactHausdorff.hereditarilySeparable_separable

private theorem no_secondCountable : ¬(SecondCountableTopology cellData.X) := by
  intro h
  apply cellData.not_firstCountable
  exact inferInstance

private theorem no_sigmaLocallyFiniteBase : ¬(SigmaLocallyFiniteBase cellData.X) := by
  intro h
  apply cellData.not_firstCountable
  exact inferInstance

private theorem no_sigmaCompact : ¬(SigmaCompactSpace cellData.X) := by
  intro h
  apply cellData.not_lindelof
  exact inferInstance

private theorem no_sigmaLocallyCompact : ¬(SigmaCompactSpace cellData.X ∧ WeaklyLocallyCompactSpace
    cellData.X) := by
  intro h
  apply no_sigmaCompact
  exact sigmaCompactSpace_of_sigmaLocallyCompact h

private theorem no_linearlyOrderable : ¬(∃ o : LinearOrder cellData.X, @OrderTopology cellData.X _
    o.toPreorder) := by
  intro h
  have := has_perfectlyNormal
  apply cellData.not_firstCountable
  exact firstCountable_of_linearlyOrderable_perfectlyNormal h

private theorem has_locallyPathConnected : LocallyPathConnectedSpace cellData.X :=
  CWComplexes.cw_locallyPathConnected

private theorem has_locallyInjectivelyPathConnected : LocallyInjectivelyPathConnectedSpace
    cellData.X := by
  have := has_locallyPathConnected
  exact locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected

private theorem has_sequential : SequentialSpace cellData.X :=
  CWComplexes.cw_sequential

/-- TBE-OP-6719 follows from the rigid CW complex. -/
theorem op6719 : Curated100Frontier6719 :=
  ⟨cellData.X, inferInstance, inferInstance, has_cwComplex, has_rigid⟩

/-- TBE-OP-6902 follows from the rigid CW complex. -/
theorem op6902 : Curated100Frontier6902 :=
  ⟨cellData.X, inferInstance, has_cwComplex, has_rigid, no_weaklyLocallyCompact⟩

/-- TBE-OP-6915 follows from the rigid CW complex. -/
theorem op6915 : Curated100Frontier6915 :=
  ⟨cellData.X, inferInstance, has_cwComplex, has_rigid, no_sequentiallyCompact⟩

/-- TBE-OP-6926 follows from the rigid CW complex. -/
theorem op6926 : Curated100Frontier6926 :=
  ⟨cellData.X, inferInstance, has_cwComplex, has_rigid, no_weightAtMostC⟩

/-- TBE-OP-7008 follows from the rigid CW complex. -/
theorem op7008 : Curated100Frontier7008 :=
  ⟨cellData.X, inferInstance, has_cwComplex, has_rigid, not_mk_le⟩

/-- TBE-OP-7147 follows from the rigid CW complex. -/
theorem op7147 : Curated100Frontier7147 :=
  ⟨cellData.X, inferInstance, has_cwComplex, has_rigid, no_hereditarilySeparable⟩

/-- TBE-OP-7192 follows from the rigid CW complex. -/
theorem op7192 : Curated100Frontier7192 :=
  ⟨cellData.X, inferInstance, has_cwComplex, has_rigid, no_secondCountable⟩

/-- TBE-OP-7274 follows from the rigid CW complex. -/
theorem op7274 : Curated100Frontier7274 :=
  ⟨cellData.X, inferInstance, has_cwComplex, has_rigid, no_sigmaLocallyFiniteBase⟩

/-- TBE-OP-7293 follows from the rigid CW complex. -/
theorem op7293 : Curated100Frontier7293 :=
  ⟨cellData.X, inferInstance, has_cwComplex, has_rigid, no_sigmaLocallyCompact⟩

/-- TBE-OP-7704 follows from the rigid CW complex. -/
theorem op7704 : Curated100Frontier7704 :=
  ⟨cellData.X, inferInstance, has_cwComplex, has_rigid, no_linearlyOrderable⟩

/-- TBE-OP-8362 follows from the rigid CW complex. -/
theorem op8362 : Curated100Frontier8362 :=
  ⟨cellData.X, inferInstance, (@TopologyByExample.LocallyArcConnectedSpace.of_locallyInjectivelyPathConnectedSpace _ _ (has_locallyInjectivelyPathConnected) _), has_rigid,
      no_sigmaLocallyFiniteBase⟩

/-- TBE-OP-8399 follows from the rigid CW complex. -/
theorem op8399 : Curated100Frontier8399 :=
  ⟨cellData.X, inferInstance, has_rigid, has_sequential, cellData.not_firstCountable⟩

/-- TBE-OP-8572 follows from the rigid CW complex. -/
theorem op8572 : Curated100Frontier8572 :=
  ⟨cellData.X, inferInstance, (@TopologyByExample.LocallyArcConnectedSpace.of_locallyInjectivelyPathConnectedSpace _ _ (has_locallyInjectivelyPathConnected) _), has_rigid,
      cellData.not_firstCountable⟩

/-- TBE-OP-10338 follows from the rigid CW complex. -/
theorem op10338 : Curated100Frontier10338 :=
  ⟨cellData.X, inferInstance, (@TopologyByExample.LocallyArcConnectedSpace.of_locallyInjectivelyPathConnectedSpace _ _ (has_locallyInjectivelyPathConnected) _), has_rigid, no_weightAtMostC⟩

/-- TBE-OP-10690 follows from the rigid CW complex. -/
theorem op10690 : Curated100Frontier10690 :=
  ⟨cellData.X, inferInstance, (@TopologyByExample.LocallyArcConnectedSpace.of_locallyInjectivelyPathConnectedSpace _ _ (has_locallyInjectivelyPathConnected) _), has_rigid, not_mk_le⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6698.Cells
