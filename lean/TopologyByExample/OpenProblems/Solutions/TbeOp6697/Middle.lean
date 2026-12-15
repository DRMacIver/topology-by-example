/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp6697
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.EngelkingIntegration

/-!
# Further properties of the realcompact rigid tree

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6697.Middle

open FrontierMined LargeRigidTree

private abbrev Index := ℝ × Set ℝ
private abbrev X := Space Index
private theorem no_lindelof : ¬LindelofSpace X := not_lindelof Index
private theorem no_ccc :
    ¬∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  not_ccc Index
private theorem tree_size : Cardinal.mk X = 2 ^ Cardinal.continuum := realPowerset_cardinality

private theorem tree_realcompact : RealcompactSpace X :=
  realcompactSpace_of_submetrizableSpace_of_completelyRegularSpace_of_mk_le_two_pow_continuum
    tree_size.le

private theorem no_small_weight : ¬WeightAtMostContinuum X :=
  realPowerset_not_weightAtMostContinuum

private theorem has_rigid : RigidSpace X := inferInstance

private theorem no_separable : ¬(SeparableSpace X) := by
  intro h
  apply no_ccc
  exact countableChainCondition_of_separableSpace

/-- TBE-OP-7201 follows from the realcompact rigid tree. -/
theorem op7201 : Curated100Frontier7201 :=
  ⟨X, inferInstance, tree_realcompact, has_rigid, no_separable⟩

/-- TBE-OP-7256 follows from the realcompact rigid tree. -/
theorem op7256 : Curated100Frontier7256 :=
  ⟨X, inferInstance, tree_realcompact, has_rigid, no_small_weight⟩

/-- TBE-OP-7369 follows from the realcompact rigid tree. -/
theorem op7369 : Curated100Frontier7369 :=
  ⟨X, inferInstance, tree_realcompact, has_rigid, no_ccc⟩

/-- TBE-OP-8253 follows from the realcompact rigid tree. -/
theorem op8253 : Curated100Frontier8253 :=
  ⟨X, inferInstance, tree_realcompact, has_rigid, no_lindelof⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6697.Middle
