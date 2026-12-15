/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.ApexCube

/-!
# A P-space with a dispersion point that is not path connected (TBE-OP-10091)

The cube `2^ℝ` with countable-coordinate cylinders and an apex
(`TopologyByExample.ApexCube`) is a P-space with a dispersion point and is not path connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10091

/-- TBE-OP-10091 holds: a P-space with a dispersion point need not be path connected. -/
theorem curated100Frontier10091 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10091 :=
  ⟨ApexCube, inferInstance, ApexCube.hasDispersionPoint, ApexCube.pSpace,
    ApexCube.not_pathPreconnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10091
