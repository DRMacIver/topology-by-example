/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.AlexandrovLocallyArcConnected

/-!
# Every arc connected Alexandrov space is locally arc connected (TBE-OP-10917)

Arc connected Alexandrov spaces are locally arc connected
(`TopologyByExample.locallyInjectivelyPathConnectedSpace_of_alexandrovDiscrete`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10917

/-- TBE-OP-10917 has a negative answer: every arc connected Alexandrov space is locally arc
connected. -/
theorem not_curated100Frontier10917 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10917 := by
  rintro ⟨X, _, hA, hArc, hnot⟩
  exact hnot (@TopologyByExample.LocallyArcConnectedSpace.of_locallyInjectivelyPathConnectedSpace _ _ (locallyInjectivelyPathConnectedSpace_of_alexandrovDiscrete) _)

end TopologyByExample.OpenProblems.Solutions.TbeOp10917
