/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp6697
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.AntiSequential
import TopologyByExample.Theorems.ChartCardinality
import TopologyByExample.Theorems.EngelkingIntegration

/-!
# Further properties of the rigid tree of cardinality continuum

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6697.Continuum

open FrontierMined LargeRigidTree

private abbrev Index := ℝ
private abbrev X := Space Index
private theorem no_tight : ¬CountablyTightSpace X := not_countablyTight Index
private theorem no_ccc :
    ¬∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  not_ccc Index
private theorem no_radial : ¬RadialSpace X := not_radial Index
private theorem tree_size : Cardinal.mk X = Cardinal.continuum :=
  (cardinality ℝ).trans Cardinal.mk_real

private theorem has_rigid : RigidSpace X := inferInstance

private theorem has_sequentiallyDiscrete : SequentiallyDiscreteSpace X := inferInstance

private theorem has_anticompact : AnticompactSpace X := inferInstance

private theorem no_nontrivialConvergentSequence : ¬(HasNontrivialConvergentSequence X) :=
  not_hasNontrivialConvergentSequence_of_anticompactSpace

private theorem has_cardinalityAtMost2ToC : Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
  cardinalityContinuum_atMost tree_size

private theorem has_perfectlyNormal : PerfectlyNormalSpace X := inferInstance

/-- TBE-OP-7746 follows from the rigid tree of cardinality continuum. -/
theorem op7746 : Curated100Frontier7746 :=
  ⟨X, inferInstance, tree_size, has_rigid, has_sequentiallyDiscrete⟩

/-- TBE-OP-9010 follows from the rigid tree of cardinality continuum. -/
theorem op9010 : Curated100Frontier9010 :=
  ⟨X, inferInstance, has_anticompact, tree_size, has_rigid⟩

/-- TBE-OP-9232 follows from the rigid tree of cardinality continuum. -/
theorem op9232 : Curated100Frontier9232 :=
  ⟨X, inferInstance, tree_size, has_rigid, no_tight⟩

/-- TBE-OP-9749 follows from the rigid tree of cardinality continuum. -/
theorem op9749 : Curated100Frontier9749 :=
  ⟨X, inferInstance, tree_size, has_rigid, no_radial⟩

/-- TBE-OP-9901 follows from the rigid tree of cardinality continuum. -/
theorem op9901 : Curated100Frontier9901 :=
  ⟨X, inferInstance, tree_size, has_rigid, no_nontrivialConvergentSequence⟩

/-- TBE-OP-10728 follows from the rigid tree of cardinality continuum. -/
theorem op10728 : Curated100Frontier10728 :=
  ⟨X, inferInstance, has_cardinalityAtMost2ToC, has_rigid, no_ccc⟩

/-- TBE-OP-10950 follows from the rigid tree of cardinality continuum. -/
theorem op10950 : Curated100Frontier10950 :=
  ⟨X, inferInstance, tree_size, has_rigid, no_ccc⟩

/-- TBE-OP-11074 follows from the rigid tree of cardinality continuum. -/
theorem op11074 : Curated100Frontier11074 :=
  ⟨X, inferInstance, tree_size, has_perfectlyNormal, no_tight⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6697.Continuum
