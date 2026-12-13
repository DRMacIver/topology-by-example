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
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.SigmaCompactMetacompact
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WeakConvergence

/-!
# Further properties of the refined rigid tree

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut

open FrontierMined RigidTreeRefinement

private theorem has_rigid : RigidSpace X := inferInstance

private theorem has_totallySeparated : TotallySeparatedSpace X := inferInstance

private theorem no_completelyRegular : ¬(CompletelyRegularSpace X) := by
  intro h
  apply not_zeroDimensional
  exact inferInstance

private theorem no_regular : ¬(RegularSpace X) := by
  intro h
  apply not_semiregular
  exact inferInstance

private theorem has_totallyDisconnected : TotallyDisconnectedSpace X :=
  inferInstance

private theorem no_realcompact : ¬(RealcompactSpace X) := by
  intro h
  apply no_completelyRegular
  exact inferInstance

private theorem has_t2 : T2Space X :=
  inferInstance

private theorem has_t1 : T1Space X := by
  have := has_t2
  exact inferInstance

private theorem has_sequentiallyDiscrete : SequentiallyDiscreteSpace X := inferInstance

private theorem has_uniqueSequentialLimits : UniqueSequentialLimitsSpace X :=
  uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace

private theorem no_fullyT4 : ¬(FullyT4Space X) := by
  intro h
  apply not_normal
  exact inferInstance

private theorem no_fullyNormal : ¬(FullyT4Space X ∧ T1Space X) := by
  intro h
  apply no_fullyT4
  exact fullyT4Space_of_fullyNormalSpace h

private theorem no_completelyNormal : ¬(CompletelyNormalSpace X) := by
  intro h
  apply not_normal
  exact inferInstance

private theorem has_urysohn : T25Space X :=
  inferInstance

private theorem has_functionallyHausdorff : FunctionallyHausdorffSpace X :=
  inferInstance

private theorem no_perfectlyNormal : ¬(PerfectlyNormalSpace X) := by
  intro h
  apply no_completelyNormal
  exact inferInstance

private theorem has_totallyPathDisconnected : TotallyPathDisconnectedSpace X :=
  SequentiallyDiscreteSpace.totallyPathDisconnectedSpace

private theorem has_kcSpace : KCSpace X := by
  have := has_t2
  exact kcSpace_of_t2Space

private theorem has_submetrizable : SubmetrizableSpace X := by
  have := has_functionallyHausdorff
  exact submetrizableSpace_of_countable_of_functionallyHausdorffSpace

private theorem no_paracompact : ¬(ParacompactSpace X) := by
  intro h
  have := has_t2
  apply not_normal
  exact normalSpace_of_paracompactSpace_of_t2Space

private theorem has_kcSquare : KCSquare X := by
  have := has_t2
  exact kcSquare_of_t2Space

private theorem has_lindelof : LindelofSpace X :=
  inferInstance

private theorem no_countablyParacompact : ¬(CountablyParacompactSpace X) := by
  intro h
  have := has_lindelof
  have := h
  apply no_paracompact
  exact paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace

private theorem no_hereditarilyParacompact : ¬(HereditarilyParacompactSpace X) := by
  intro h
  have := has_t2
  apply no_completelyNormal
  exact CompactHausdorff.hereditarilyParacompact_t2_completelyNormal

private theorem has_extremallyDisconnected : ExtremallyDisconnected X := inferInstance

private theorem has_sigmaCompact : SigmaCompactSpace X :=
  sigmaCompactSpace_of_countable

private theorem has_metacompact : MetacompactSpace X := by
  have := has_sigmaCompact
  have := has_t2
  exact metacompactSpace_of_sigmaCompactSpace_of_t2Space

private theorem has_countablyMetacompact : CountablyMetacompactSpace X := by
  have := has_metacompact
  exact inferInstance

/-- TBE-OP-6738 follows from the refined rigid tree. -/
theorem op6738 : Curated100Frontier6738 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, no_completelyRegular⟩

/-- TBE-OP-6782 follows from the refined rigid tree. -/
theorem op6782 : Curated100Frontier6782 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, no_regular⟩

/-- TBE-OP-6818 follows from the refined rigid tree. -/
theorem op6818 : Curated100Frontier6818 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, no_completelyRegular⟩

/-- TBE-OP-6853 follows from the refined rigid tree. -/
theorem op6853 : Curated100Frontier6853 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, not_semiregular⟩

/-- TBE-OP-6865 follows from the refined rigid tree. -/
theorem op6865 : Curated100Frontier6865 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, not_zeroDimensional⟩

/-- TBE-OP-6875 follows from the refined rigid tree. -/
theorem op6875 : Curated100Frontier6875 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, no_realcompact⟩

/-- TBE-OP-6880 follows from the refined rigid tree. -/
theorem op6880 : Curated100Frontier6880 :=
  ⟨X, inferInstance, has_rigid, has_t1, no_completelyRegular⟩

/-- TBE-OP-6884 follows from the refined rigid tree. -/
theorem op6884 : Curated100Frontier6884 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, no_regular⟩

/-- TBE-OP-6968 follows from the refined rigid tree. -/
theorem op6968 : Curated100Frontier6968 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_regular⟩

/-- TBE-OP-6971 follows from the refined rigid tree. -/
theorem op6971 : Curated100Frontier6971 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_completelyRegular⟩

/-- TBE-OP-6979 follows from the refined rigid tree. -/
theorem op6979 : Curated100Frontier6979 :=
  ⟨X, inferInstance, has_rigid, has_uniqueSequentialLimits, no_completelyRegular⟩

/-- TBE-OP-6980 follows from the refined rigid tree. -/
theorem op6980 : Curated100Frontier6980 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, not_normal⟩

/-- TBE-OP-6981 follows from the refined rigid tree. -/
theorem op6981 : Curated100Frontier6981 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, no_realcompact⟩

/-- TBE-OP-6985 follows from the refined rigid tree. -/
theorem op6985 : Curated100Frontier6985 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, not_zeroDimensional⟩

/-- TBE-OP-7042 follows from the refined rigid tree. -/
theorem op7042 : Curated100Frontier7042 :=
  ⟨X, inferInstance, has_rigid, has_t1, no_regular⟩

/-- TBE-OP-7072 follows from the refined rigid tree. -/
theorem op7072 : Curated100Frontier7072 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_fullyNormal⟩

/-- TBE-OP-7075 follows from the refined rigid tree. -/
theorem op7075 : Curated100Frontier7075 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_completelyNormal⟩

/-- TBE-OP-7078 follows from the refined rigid tree. -/
theorem op7078 : Curated100Frontier7078 :=
  ⟨X, inferInstance, has_rigid, has_urysohn, no_completelyRegular⟩

/-- TBE-OP-7110 follows from the refined rigid tree. -/
theorem op7110 : Curated100Frontier7110 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, not_semiregular⟩

/-- TBE-OP-7137 follows from the refined rigid tree. -/
theorem op7137 : Curated100Frontier7137 :=
  ⟨X, inferInstance, has_functionallyHausdorff, has_rigid, no_regular⟩

/-- TBE-OP-7146 follows from the refined rigid tree. -/
theorem op7146 : Curated100Frontier7146 :=
  ⟨X, inferInstance, has_functionallyHausdorff, has_rigid, no_completelyRegular⟩

/-- TBE-OP-7148 follows from the refined rigid tree. -/
theorem op7148 : Curated100Frontier7148 :=
  ⟨X, inferInstance, has_rigid, has_urysohn, no_regular⟩

/-- TBE-OP-7163 follows from the refined rigid tree. -/
theorem op7163 : Curated100Frontier7163 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_realcompact⟩

/-- TBE-OP-7164 follows from the refined rigid tree. -/
theorem op7164 : Curated100Frontier7164 :=
  ⟨X, inferInstance, has_rigid, has_t2, no_regular⟩

/-- TBE-OP-7165 follows from the refined rigid tree. -/
theorem op7165 : Curated100Frontier7165 :=
  ⟨X, inferInstance, has_rigid, has_uniqueSequentialLimits, no_regular⟩

/-- TBE-OP-7171 follows from the refined rigid tree. -/
theorem op7171 : Curated100Frontier7171 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_perfectlyNormal⟩

/-- TBE-OP-7176 follows from the refined rigid tree. -/
theorem op7176 : Curated100Frontier7176 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, not_zeroDimensional⟩

/-- TBE-OP-7178 follows from the refined rigid tree. -/
theorem op7178 : Curated100Frontier7178 :=
  ⟨X, inferInstance, has_rigid, has_totallyPathDisconnected, no_completelyRegular⟩

/-- TBE-OP-7187 follows from the refined rigid tree. -/
theorem op7187 : Curated100Frontier7187 :=
  ⟨X, inferInstance, has_kcSpace, has_rigid, no_completelyRegular⟩

/-- TBE-OP-7188 follows from the refined rigid tree. -/
theorem op7188 : Curated100Frontier7188 :=
  ⟨X, inferInstance, has_rigid, has_t2, no_completelyRegular⟩

/-- TBE-OP-7210 follows from the refined rigid tree. -/
theorem op7210 : Curated100Frontier7210 :=
  ⟨X, inferInstance, has_rigid, has_t1, no_realcompact⟩

/-- TBE-OP-7223 follows from the refined rigid tree. -/
theorem op7223 : Curated100Frontier7223 :=
  ⟨X, inferInstance, has_rigid, has_uniqueSequentialLimits, no_realcompact⟩

/-- TBE-OP-7231 follows from the refined rigid tree. -/
theorem op7231 : Curated100Frontier7231 :=
  ⟨X, inferInstance, has_functionallyHausdorff, has_rigid, not_semiregular⟩

/-- TBE-OP-7238 follows from the refined rigid tree. -/
theorem op7238 : Curated100Frontier7238 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_completelyRegular⟩

/-- TBE-OP-7241 follows from the refined rigid tree. -/
theorem op7241 : Curated100Frontier7241 :=
  ⟨X, inferInstance, has_rigid, has_urysohn, not_semiregular⟩

/-- TBE-OP-7244 follows from the refined rigid tree. -/
theorem op7244 : Curated100Frontier7244 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_paracompact⟩

/-- TBE-OP-7292 follows from the refined rigid tree. -/
theorem op7292 : Curated100Frontier7292 :=
  ⟨X, inferInstance, has_rigid, has_totallyPathDisconnected, no_regular⟩

/-- TBE-OP-7295 follows from the refined rigid tree. -/
theorem op7295 : Curated100Frontier7295 :=
  ⟨X, inferInstance, has_kcSquare, has_rigid, no_regular⟩

/-- TBE-OP-7297 follows from the refined rigid tree. -/
theorem op7297 : Curated100Frontier7297 :=
  ⟨X, inferInstance, has_kcSquare, has_rigid, no_completelyRegular⟩

/-- TBE-OP-7333 follows from the refined rigid tree. -/
theorem op7333 : Curated100Frontier7333 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_regular⟩

/-- TBE-OP-7344 follows from the refined rigid tree. -/
theorem op7344 : Curated100Frontier7344 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_countablyParacompact⟩

/-- TBE-OP-7363 follows from the refined rigid tree. -/
theorem op7363 : Curated100Frontier7363 :=
  ⟨X, inferInstance, has_kcSpace, has_rigid, no_realcompact⟩

/-- TBE-OP-7368 follows from the refined rigid tree. -/
theorem op7368 : Curated100Frontier7368 :=
  ⟨X, inferInstance, has_rigid, has_t2, not_semiregular⟩

/-- TBE-OP-7374 follows from the refined rigid tree. -/
theorem op7374 : Curated100Frontier7374 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, not_normal⟩

/-- TBE-OP-7387 follows from the refined rigid tree. -/
theorem op7387 : Curated100Frontier7387 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_hereditarilyParacompact⟩

/-- TBE-OP-7436 follows from the refined rigid tree. -/
theorem op7436 : Curated100Frontier7436 :=
  ⟨X, inferInstance, has_kcSpace, has_rigid, no_regular⟩

/-- TBE-OP-7455 follows from the refined rigid tree. -/
theorem op7455 : Curated100Frontier7455 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, not_semiregular⟩

/-- TBE-OP-7456 follows from the refined rigid tree. -/
theorem op7456 : Curated100Frontier7456 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, not_semiregular⟩

/-- TBE-OP-7496 follows from the refined rigid tree. -/
theorem op7496 : Curated100Frontier7496 :=
  ⟨X, inferInstance, has_kcSquare, has_rigid, no_realcompact⟩

/-- TBE-OP-7511 follows from the refined rigid tree. -/
theorem op7511 : Curated100Frontier7511 :=
  ⟨X, inferInstance, has_kcSquare, has_rigid, not_semiregular⟩

/-- TBE-OP-7532 follows from the refined rigid tree. -/
theorem op7532 : Curated100Frontier7532 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_fullyNormal⟩

/-- TBE-OP-7623 follows from the refined rigid tree. -/
theorem op7623 : Curated100Frontier7623 :=
  ⟨X, inferInstance, has_rigid, has_totallyPathDisconnected, no_realcompact⟩

/-- TBE-OP-7662 follows from the refined rigid tree. -/
theorem op7662 : Curated100Frontier7662 :=
  ⟨X, inferInstance, has_rigid, has_t2, no_realcompact⟩

/-- TBE-OP-7691 follows from the refined rigid tree. -/
theorem op7691 : Curated100Frontier7691 :=
  ⟨X, inferInstance, has_kcSpace, has_rigid, not_semiregular⟩

/-- TBE-OP-7696 follows from the refined rigid tree. -/
theorem op7696 : Curated100Frontier7696 :=
  ⟨X, inferInstance, has_rigid, has_urysohn, no_realcompact⟩

/-- TBE-OP-7795 follows from the refined rigid tree. -/
theorem op7795 : Curated100Frontier7795 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_countablyParacompact⟩

/-- TBE-OP-7916 follows from the refined rigid tree. -/
theorem op7916 : Curated100Frontier7916 :=
  ⟨X, inferInstance, has_extremallyDisconnected, has_submetrizable, no_realcompact⟩

/-- TBE-OP-7993 follows from the refined rigid tree. -/
theorem op7993 : Curated100Frontier7993 :=
  ⟨X, inferInstance, has_rigid, has_totallyPathDisconnected, not_semiregular⟩

/-- TBE-OP-8017 follows from the refined rigid tree. -/
theorem op8017 : Curated100Frontier8017 :=
  ⟨X, inferInstance, has_functionallyHausdorff, has_rigid, no_realcompact⟩

/-- TBE-OP-8019 follows from the refined rigid tree. -/
theorem op8019 : Curated100Frontier8019 :=
  ⟨X, inferInstance, has_rigid, has_uniqueSequentialLimits, not_semiregular⟩

/-- TBE-OP-8247 follows from the refined rigid tree. -/
theorem op8247 : Curated100Frontier8247 :=
  ⟨X, inferInstance, has_rigid, has_t1, not_semiregular⟩

/-- TBE-OP-8608 follows from the refined rigid tree. -/
theorem op8608 : Curated100Frontier8608 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_completelyNormal⟩

/-- TBE-OP-8835 follows from the refined rigid tree. -/
theorem op8835 : Curated100Frontier8835 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_hereditarilyParacompact⟩

/-- TBE-OP-9141 follows from the refined rigid tree. -/
theorem op9141 : Curated100Frontier9141 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_realcompact⟩

/-- TBE-OP-9599 follows from the refined rigid tree. -/
theorem op9599 : Curated100Frontier9599 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_perfectlyNormal⟩

/-- TBE-OP-9686 follows from the refined rigid tree. -/
theorem op9686 : Curated100Frontier9686 :=
  ⟨X, inferInstance, has_extremallyDisconnected, has_submetrizable, not_zeroDimensional⟩

/-- TBE-OP-10798 follows from the refined rigid tree. -/
theorem op10798 : Curated100Frontier10798 :=
  ⟨X, inferInstance, has_metacompact, has_rigid, no_countablyParacompact⟩

/-- TBE-OP-10981 follows from the refined rigid tree. -/
theorem op10981 : Curated100Frontier10981 :=
  ⟨X, inferInstance, has_countablyMetacompact, has_rigid, no_countablyParacompact⟩

/-- TBE-OP-11007 follows from the refined rigid tree. -/
theorem op11007 : Curated100Frontier11007 :=
  ⟨X, inferInstance, has_metacompact, has_rigid, no_paracompact⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut
