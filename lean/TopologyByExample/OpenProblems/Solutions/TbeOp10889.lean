/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.FiberApex

/-!
# A meagre space with the fixed-point property that is not a d-space (TBE-OP-10889)

`ℚ × ℕ∞` with an apex (`TopologyByExample.FiberApex`) has the fixed-point property, is not a
d-space, and is meagre in itself.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10889

/-- TBE-OP-10889 holds: a space with the fixed-point property that is not a d-space and is of
first category in itself. -/
theorem curated100Frontier10889 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10889 :=
  ⟨FiberApex, inferInstance, FiberApex.fixedPointProperty, FiberApex.not_dSpace,
    not_not.2 FiberApex.isMeagre_univ⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10889
