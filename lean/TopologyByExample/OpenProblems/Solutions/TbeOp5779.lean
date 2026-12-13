/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ

/-!
# TBE-OP-5779: the sum of two closed intervals has a fixed-point-free homeomorphism

We prove that the disjoint sum of two copies of the unit interval does not have the
homeomorphism fixed-point property: the homeomorphism exchanging the two summands moves every
point. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5779

open TopologyByExample TopologyByExample.OpenProblems


/-- TBE-OP-5779 fails: exchanging the two summands of `unitInterval ⊕ unitInterval` is a
homeomorphism without fixed points. -/
theorem disproved :
    ¬ FrontierMined.PartialMatchTwoClosedIntervalsHasHomeomorphismFixedPointProperty := by
  intro h
  obtain ⟨x, hx⟩ := h.out (Homeomorph.sumComm unitInterval unitInterval)
  cases x <;> simp at hx

end TopologyByExample.OpenProblems.Solutions.TbeOp5779
