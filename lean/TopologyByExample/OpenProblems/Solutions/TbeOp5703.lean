/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS

/-!
# TBE-OP-5703: the rational open intervals upper-set space lacks the homeomorphism fixed-point
property

We disprove
`FrontierMined.PartialMatchRationalIntervalsUpperSetSpaceHasHomeomorphismFixedPointProperty`.
The space consists of the nonempty bounded open intervals with rational endpoints, ordered by
inclusion, with the upper-set topology. Shifting an interval one unit to the right is an order
automorphism, hence a homeomorphism of the upper-set topology, and it moves every interval. A short
argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5703

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.Spaces.RationalIntervalsUpperSetSpace

/-- Shifting an interval by `c`. -/
private def shift (c : ℚ) (x : Interval) : Interval := ⟨x.l + c, x.r + c, by linarith [x.lt]⟩

private theorem shift_mono (c : ℚ) : Monotone (shift c) := fun _ _ h ↦
  ⟨by simp only [shift]; linarith [h.1], by simp only [shift]; linarith [h.2]⟩

private theorem continuous_shift (c : ℚ) : Continuous (shift c) :=
  (Topology.IsUpperSet.monotone_iff_continuous).1 (shift_mono c)

/-- Shifting by one unit, as a homeomorphism. -/
private def shiftHomeo : Interval ≃ₜ Interval where
  toFun := shift 1
  invFun := shift (-1)
  left_inv x := endpoints (by simp [shift]) (by simp [shift])
  right_inv x := endpoints (by simp [shift]) (by simp [shift])
  continuous_toFun := continuous_shift 1
  continuous_invFun := continuous_shift (-1)

/-- TBE-OP-5703 fails: shifting every interval one unit to the right is a homeomorphism without
fixed points. -/
theorem disproved :
    ¬FrontierMined.PartialMatchRationalIntervalsUpperSetSpaceHasHomeomorphismFixedPointProperty :=
  fun h ↦ by
    obtain ⟨x, hx⟩ := h.out shiftHomeo
    have := congrArg Interval.l hx
    change x.l + 1 = x.l at this
    linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp5703
