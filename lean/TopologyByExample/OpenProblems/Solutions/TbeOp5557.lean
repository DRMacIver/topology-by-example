/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.OpenProblems.Solutions.PointInvariantHomogeneity

/-!
# TBE-OP-5557: the closed long ray is not bihomogeneous

We prove `¬ FrontierMined.PartialMatchClosedLongRayHasBihomogeneous`. The closed long ray (the
one-point compactification of the long ray) is homeomorphic to the long ray with a greatest point
added, with its order topology, a densely ordered complete linear order. Removing the least point
`0` leaves a connected space, while removing a point `p` strictly between the least and greatest
points disconnects it. So no autohomeomorphism sends `0` to `p`, and in particular no
autohomeomorphism interchanges `0` and `p`. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5557

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.PointInvariantHomogeneity

/-- TBE-OP-5557 fails: the closed long ray is not bihomogeneous, since no autohomeomorphism sends
its least point to a point of the long ray other than `0`. -/
theorem disproved : ¬FrontierMined.PartialMatchClosedLongRayHasBihomogeneous := by
  obtain ⟨e, he, -⟩ := ClosedLongRay.exists_homeomorph_withTop
  obtain ⟨p, hp⟩ := exists_gt (⊥ : LongRay)
  refine not_bihomogeneousSpace_of_forall_ne (x := ((⊥ : LongRay) : OnePoint LongRay))
    (y := (p : OnePoint LongRay)) fun h hh ↦ ?_
  have hbot : e.symm ⊥ = ((⊥ : LongRay) : OnePoint LongRay) := by
    rw [Homeomorph.symm_apply_eq, he, WithTop.coe_bot]
  refine forall_ne_of_isBot (a := (⊥ : WithTop LongRay)) (b := (p : WithTop LongRay))
    (c := ⊥) (d := ⊤) isBot_bot (WithTop.coe_lt_coe.2 hp) (WithTop.coe_lt_top p)
    (e.symm.trans (h.trans e)) ?_
  simp only [Homeomorph.trans_apply, hbot, hh, he]

end TopologyByExample.OpenProblems.Solutions.TbeOp5557
