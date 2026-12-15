/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.Spaces.Strands

/-!
# A locally path connected space with unique sequential limits whose square is not KC (TBE-OP-8271)

The strand space (`TopologyByExample.Strands`) is locally path connected and has unique
sequential limits, but its square is not KC.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8271

/-- `Curated100Frontier8271` holds: the strand space is locally path connected, has unique
sequential limits, and does not have a KC square. -/
theorem curated100Frontier8271 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8271 :=
  ⟨Strands, inferInstance, inferInstance, inferInstance, Strands.not_kcSquare⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8271
