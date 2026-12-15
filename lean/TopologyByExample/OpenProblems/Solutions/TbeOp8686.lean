/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Spaces.Strands

/-!
# A locally path connected space with unique sequential limits that is not KC (TBE-OP-8686)

The strand space (`TopologyByExample.Strands`) is locally path connected, has unique
sequential limits, and is not KC.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8686

/-- `Curated100Frontier8686` holds: the strand space is locally path connected, has unique
sequential limits, and is not KC. -/
theorem curated100Frontier8686 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8686 :=
  ⟨Strands, inferInstance, inferInstance, inferInstance, Strands.not_kcSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8686
