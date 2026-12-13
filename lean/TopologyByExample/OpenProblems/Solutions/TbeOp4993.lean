/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CWComplexes
public import TopologyByExample.OpenProblems.Solutions.Sweep30GDoubleStick

/-!
# TBE-OP-4993: a 1-dimensional compact connected CW-complex, neither homogeneous nor HFPP

The statement asks for a compact connected CW-complex of covering dimension at most one that is
neither homogeneous nor has the homeomorphism fixed-point property. The answer is yes: take the
Euclidean circle `S¹` with two arcs `[0, 1]` attached at antipodal points `±e₀`
(`Sphere1DoubleStick`). It is a compact connected CW-complex of covering dimension at most one
(as an iterated wedge of `S¹` and `[0, 1]`); it is not homogeneous because removing the midpoint
of an attached arc disconnects it while removing its tip does not; and the antipodal map on `S¹`
combined with swapping the two arcs is a fixed-point-free autohomeomorphism. A short geometric
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4993

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30GDoubleStick

/-- TBE-OP-4993: `Sphere1DoubleStick` (`S¹` with two antipodal sticks) is a compact connected
CW-complex of covering dimension at most one that is neither homogeneous nor HFPP. -/
theorem proved :
    CompactConnectedCwComplexesRowMUA3x032DimAtMostOneAndNotHomogeneousAndNotHC8CAF7 :=
  ⟨Sphere1DoubleStick, inferInstance,
    sphere1DoubleStick_compactSpace,
    sphere1DoubleStick_preconnectedSpace,
    sphere1DoubleStick_cwComplexSpace,
    sphere1DoubleStick_dimAtMostOne,
    sphere1DoubleStick_not_hfpp,
    sphere1DoubleStick_not_homogeneous⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4993
