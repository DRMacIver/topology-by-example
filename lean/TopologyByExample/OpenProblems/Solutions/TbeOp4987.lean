/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CWComplexes
public import TopologyByExample.OpenProblems.Solutions.Sweep30GDoubleStick

/-!
# TBE-OP-4987: a compact connected CW-complex with finite π₁, neither homogeneous nor HFPP

The statement asks for a compact connected CW-complex with finite fundamental group that is
neither homogeneous nor has the homeomorphism fixed-point property. The answer is yes: take the
Euclidean 3-sphere `S³` with two arcs `[0, 1]` attached at antipodal points `±e₀`
(`Sphere3DoubleStick`). It is a compact connected CW-complex homotopy equivalent to `S³` (hence
simply connected, so its fundamental group is finite); it is not homogeneous because removing the
midpoint of an attached arc disconnects it while removing its tip does not; and the antipodal map
on `S³` combined with swapping the two arcs is a fixed-point-free autohomeomorphism. A short
geometric argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4987

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30GDoubleStick

/-- TBE-OP-4987: `Sphere3DoubleStick` (`S³` with two antipodal sticks) is a compact connected
CW-complex with finite fundamental group that is neither homogeneous nor HFPP. -/
theorem proved :
    CompactConnectedCwComplexesRowMUA3x026FiniteFundamentalGroupAndNotHomogenHAA4273 :=
  ⟨Sphere3DoubleStick, inferInstance,
    sphere3DoubleStick_compactSpace,
    sphere3DoubleStick_preconnectedSpace,
    sphere3DoubleStick_cwComplexSpace,
    sphere3DoubleStick_finiteFundamentalGroup,
    sphere3DoubleStick_not_hfpp,
    sphere3DoubleStick_not_homogeneous⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4987
