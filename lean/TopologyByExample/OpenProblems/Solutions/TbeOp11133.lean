/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.RealDirectSum

/-!
# A hereditarily separable CW complex that is not Baire (TBE-OP-11133)

The countable direct sum `RealDirectSum = ℝ^∞` with its inductive-limit topology is a CW complex.
It is hereditarily separable, and it is not a Baire space, since it is the union of the countably
many closed subspaces `ℝ^n`, each with empty interior.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11133

open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-11133: the CW complex `RealDirectSum` is hereditarily separable and not Baire. -/
theorem curated100Frontier11133 : Curated100Frontier11133 :=
  ⟨RealDirectSum, inferInstance, RealDirectSum.cwComplexSpace,
    RealDirectSum.hereditarilySeparableSpace, RealDirectSum.not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11133
