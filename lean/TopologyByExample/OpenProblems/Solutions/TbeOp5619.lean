/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
public import TopologyByExample.OpenProblems.Solutions.Sweep29CHelly

/-!
# TBE-OP-5619: Helly space modulo the double arrow is locally path connected

We prove `FrontierMined.PartialMatchHellyModDoubleArrowHasLocallyPathConnected`.
Helly space is locally arc connected (it is a convex subset of the locally convex space of real
functions on `[0, 1]`), and the space is its quotient by the closed embedded double arrow.
Quotients of locally path connected spaces are locally path connected, and locally path connected
spaces are locally connected. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5619

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5619 holds: Helly space modulo the double arrow is locally path connected. -/
theorem proved : FrontierMined.PartialMatchHellyModDoubleArrowHasLocallyPathConnected := by
  have := Sweep29CHelly.locallyPathConnectedSpace
  unfold FrontierMined.PartialMatchHellyModDoubleArrowHasLocallyPathConnected
  infer_instance

end TopologyByExample.OpenProblems.Solutions.TbeOp5619
