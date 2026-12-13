/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
public import TopologyByExample.OpenProblems.Solutions.Sweep29CHelly

/-!
# TBE-OP-5618: Helly space modulo the double arrow is locally connected

We prove `FrontierMined.PartialMatchHellyModDoubleArrowHasLocallyConnected`.
Helly space is locally arc connected (it is a convex subset of the locally convex space of real
functions on `[0, 1]`), and the space is its quotient by the closed embedded double arrow.
Quotients of locally path connected spaces are locally path connected, and locally path connected
spaces are locally connected. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5618

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5618 holds: Helly space modulo the double arrow is locally connected. -/
theorem proved : FrontierMined.PartialMatchHellyModDoubleArrowHasLocallyConnected := by
  have := Sweep29CHelly.locallyPathConnectedSpace
  unfold FrontierMined.PartialMatchHellyModDoubleArrowHasLocallyConnected
  infer_instance

end TopologyByExample.OpenProblems.Solutions.TbeOp5618
