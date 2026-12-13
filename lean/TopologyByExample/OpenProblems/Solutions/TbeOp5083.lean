/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-!
# TBE-OP-5083: uncountable homeomorphism group, strongly 2-homogeneous, fixed-point property

We prove
`HomeomorphismGroupsRowMUA3x070NotCountableHomeomorphismGroupAndStrongly2HH2D3268`.
The witness is the real projective plane `RealProjectivePlane`. It has the fixed-point property
(hence the homeomorphism fixed-point property), is strongly 2-homogeneous via `PGL(3, ℝ)`, and
is an infinite compact Hausdorff homogeneous space, hence has an uncountable homeomorphism group.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5083

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-- TBE-OP-5083 holds, witnessed by `RealProjectivePlane`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x070NotCountableHomeomorphismGroupAndStrongly2HH2D3268 :=
  have : T2Space RealProjectivePlane := RealProjectivePlane.t2Space
  ⟨RealProjectivePlane, inferInstance, RP2.not_countableHomeo, RP2.hfpp,
    RP2.stronglyTwoHomogeneous, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5083
