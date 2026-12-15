/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.FiberApex

/-!
# A space with the fixed-point property that is neither a Baire space nor a d-space (TBE-OP-10620)

`ℚ × ℕ∞` with an apex (`TopologyByExample.FiberApex`) has the fixed-point property and is
neither a Baire space nor a d-space.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10620

/-- TBE-OP-10620 holds: a space with the fixed-point property that is neither a Baire space nor
a d-space. -/
theorem curated100Frontier10620 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10620 :=
  ⟨FiberApex, inferInstance, FiberApex.fixedPointProperty, FiberApex.not_baireSpace,
    FiberApex.not_dSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10620
