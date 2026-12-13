/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp6691
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04

/-!
# Further properties of the one-point extension with a distinguished root

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6691.Split

open FrontierMined RigidTreeExtensions

private theorem has_dispersionPoint : HasDispersionPoint SplitTree := inferInstance

private theorem has_rigid : RigidSpace SplitTree := inferInstance

private theorem has_biconnected : BiconnectedSpace SplitTree :=
  inferInstance

/-- TBE-OP-7843 follows from the one-point extension with a distinguished root. -/
theorem op7843 : Curated100Frontier7843 :=
  ⟨SplitTree, inferInstance, has_dispersionPoint, has_rigid, SplitTree.not_pathConnected⟩

/-- TBE-OP-8870 follows from the one-point extension with a distinguished root. -/
theorem op8870 : Curated100Frontier8870 :=
  ⟨SplitTree, inferInstance, has_biconnected, has_rigid, SplitTree.not_pathConnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6691.Split
