/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.OpenProblems.Solutions.Sweep29ACompactT1

/-!
# TBE-OP-5570: the compact T₁ grid space has a homeomorphism of infinite order

We disprove
`FrontierMined.PartialMatchCompactT1NonCompactOpenHomeoSpaceHasTorsionHomeomorphismGroup`.
Translating row `0` of the grid by one step changes the half grid by a single point, so it
is a homeomorphism; its `k`-th iterate sends `cell 0 0` to `cell 0 k`, so it has infinite order.

The space is the grid `ℕ × ℤ` of isolated points with two added points: `apex`, whose
neighbourhoods contain all but finitely many points of the half grid `ℕ × ℕ`, and `infinity`, whose
neighbourhoods are cofinite. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5570

open TopologyByExample TopologyByExample.OpenProblems Set
open TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace
open TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point
open TopologyByExample.OpenProblems.Solutions.Sweep29ACompactT1

/-- TBE-OP-5570 fails: translating row `0` by one step is a homeomorphism of infinite order. -/
theorem disproved :
    ¬FrontierMined.PartialMatchCompactT1NonCompactOpenHomeoSpaceHasTorsionHomeomorphismGroup := by
  intro h
  obtain ⟨k, hk, hid⟩ := h.out motion
  have := congrFun hid (cell 0 0)
  rw [iterate_motion] at this
  simp at this
  omega

end TopologyByExample.OpenProblems.Solutions.TbeOp5570
