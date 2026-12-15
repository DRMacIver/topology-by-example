/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.CompletelyNormalDSpaceSober

/-!
# Completely normal $d$-spaces are sober (TBE-OP-10960)

The theorem is in `TopologyByExample.Theorems.CompletelyNormalDSpaceSober`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.CompletelyNormalDSpaceSober

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10960

/-- `TBE-OP-10960` has a negative answer: a completely normal $d$-space is well-filtered. -/
theorem not_curated100Frontier10960 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10960 := by
  rintro ⟨X, _, hcn, hd, hwf⟩
  have := hcn
  have := hd
  have := soberSpace_of_completelyNormal_dSpace (X := X)
  exact hwf wellFilteredSpace_of_soberSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp10960
