/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.RealWithTwoGenericPoints

/-!
# A locally arc connected non-T₀ space with a countable dispersion set (TBE-OP-10168)

The real line with two topologically indistinguishable generic points
(`TopologyByExample.RealWithTwoGenericPoints`) is arc connected and locally arc connected,
is not `T₀`, and has a countable dispersion set.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10168

/-- TBE-OP-10168 has a positive answer: the real line with two indistinguishable generic points
has a countable dispersion set and is locally arc connected, but is not T₀. -/
theorem curated100Frontier10168 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10168 :=
  ⟨RealWithTwoGenericPoints, inferInstance, RealWithTwoGenericPoints.hasCountableDispersionSet,
    RealWithTwoGenericPoints.locallyInjectivelyPathConnectedSpace,
        RealWithTwoGenericPoints.not_t0Space⟩


end TopologyByExample.OpenProblems.Solutions.TbeOp10168
