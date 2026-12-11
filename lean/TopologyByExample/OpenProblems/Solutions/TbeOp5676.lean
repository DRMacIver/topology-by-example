/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.TbeOp5674

/-!
# TBE-OP-5676: the nested rectangles are not linearly orderable

Any linearly ordered topological space has an order-closed topology, so the identity map on
`TopologyByExample.NestedRectangles` would be a continuous injection into a linearly ordered space
with an order-closed topology, contradicting
`TopologyByExample.OpenProblems.Solutions.TbeOp5674.not_continuous_injective_orderClosed`.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working under the
direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5676

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5676: the nested rectangles are not linearly orderable. -/
theorem disproved : ¬ FrontierMined.PartialMatchNestedRectanglesHasLinearlyOrderable := by
  rintro ⟨o, ho⟩
  exact @TbeOp5674.not_continuous_injective_orderClosed NestedRectangles o _
    (@OrderTopology.to_orderClosedTopology NestedRectangles _ o ho)
    id continuous_id Function.injective_id

end TopologyByExample.OpenProblems.Solutions.TbeOp5676
