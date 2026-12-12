/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
public import TopologyByExample.OpenProblems.Solutions.PointInvariantHomogeneity

/-!
# TBE-OP-5653: the long ray is not strongly 2-homogeneous

We prove `¬ FrontierMined.PartialMatchLongRayHasStrongly2Homogeneous`. Removing the least point
`0` of the long ray leaves a connected space, while removing any other point `p` disconnects it
into the points below and the points above `p`. So every autohomeomorphism fixes `0`, and no
autohomeomorphism sends the pair `(0, p)` to `(p, 0)`. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5653

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.PointInvariantHomogeneity

/-- TBE-OP-5653 fails: the long ray is not strongly 2-homogeneous, since every autohomeomorphism
fixes its least point. -/
theorem disproved : ¬FrontierMined.PartialMatchLongRayHasStrongly2Homogeneous := by
  obtain ⟨p, hp⟩ := exists_gt (⊥ : LongRay)
  exact not_stronglyTwoHomogeneousSpace_of_forall_ne (x := (⊥ : LongRay)) (y := p) hp.ne
    fun h hh ↦ hp.ne (hh ▸ longRay_homeo_bot h).symm

end TopologyByExample.OpenProblems.Solutions.TbeOp5653
