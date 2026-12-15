/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Theorems.SeparablePSpaceLocallyConnected

/-!
# Separable P-spaces are locally connected (TBE-OP-8898)

The theorem is in `TopologyByExample.Theorems.SeparablePSpaceLocallyConnected`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace
open TopologyByExample.SeparablePSpaceLocallyConnected

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8898

/-- TBE-OP-8898 is false: every separable P-space is locally connected. -/
theorem not_curated100Frontier8898 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8898 := by
  rintro ⟨X, _, hP, hS, hL⟩
  exact hL locallyConnectedSpace_of_pSpace_of_separable

end TopologyByExample.OpenProblems.Solutions.TbeOp8898
