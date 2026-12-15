/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.CofiniteTrace
public import TopologyByExample.Theorems.InfiniteClosedDiscrete

/-!
# An arc connected rigid space that is not well-filtered (TBE-OP-10821)

The open rigid dendrite with a cofinite trace on an infinite closed discrete set
(`TopologyByExample.CofiniteTrace`) is arc connected and rigid but not well-filtered.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologyByExample
open TopologyByExample.CofiniteTrace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10821

/-- TBE-OP-10821: an arc connected rigid space that is not well-filtered. -/
theorem curated100Frontier10821 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10821 := by
  have : LocallyCompactSpace OpenRigidDendrite := OpenRigidDendrite.locallyCompactSpace
  have : SigmaCompactSpace OpenRigidDendrite := OpenRigidDendrite.sigmaCompactSpace
  have : PathConnectedSpace OpenRigidDendrite := OpenRigidDendrite.pathConnectedSpace
  have : InjectivelyPathConnectedSpace OpenRigidDendrite :=
    injectivelyPathConnectedSpace_of_t2_pathPreconnected
  have : ArcConnectedSpace OpenRigidDendrite := .of_injectivelyPathConnectedSpace
  have : RigidSpace OpenRigidDendrite := OpenRigidDendrite.rigidSpace
  obtain ⟨A, hA, hcl⟩ := exists_infinite_discrete OpenRigidDendrite.not_compactSpace
  exact ⟨Traced A, inferInstance, arcConnectedSpace hcl, rigidSpace hA hcl,
    not_wellFilteredSpace hA⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10821
