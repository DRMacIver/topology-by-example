/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F1Witnesses

/-!
# TBE-OP-5390: the irrational coordinate plane

We prove `PolishSpacesRowMUA3x037NotHasCountableDispersionSetAndCountableDenseHomogH0E7278` (in
`FrontierMined`). The witness is `IrrationalCoordinatePlane`, the plane with `ℚ × ℚ` removed. It
is Polish, has covering dimension at most one (union of two zero-dimensional subspaces), has no
countable dispersion set, and is countable dense homogeneous (proved by a two-color back-and-forth
homeomorphism of `ℝ²` preserving `ℚ × ℚ`). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5390

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5390 holds: the irrational coordinate plane realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x037NotHasCountableDispersionSetAndCountableDenseHomogH0E7278 :=
  ⟨IrrationalCoordinatePlane,
    inferInstance,
    inferInstance,
    Sweep30F1Witnesses.irrPlane_cdh,
    Sweep30F1Witnesses.irrPlane_dimAtMostOne,
    PolishSpaces.irrationalCoordinatePlane_not_hasCountableDispersionSet,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5390
