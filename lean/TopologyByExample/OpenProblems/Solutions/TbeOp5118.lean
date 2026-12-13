/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-!
# TBE-OP-5118: non-abelian homeomorphism group, strongly 2-homogeneous, fixed-point property

We prove
`HomeomorphismGroupsRowMUA3x105NotAbelianHomeomorphismGroupAndStrongly2HomHE677D2`.
The witness is the real projective plane `RealProjectivePlane`, which has the homeomorphism
fixed-point property, is strongly 2-homogeneous, and has a non-abelian homeomorphism group. A
short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5118

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-- TBE-OP-5118 holds, witnessed by `RealProjectivePlane`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x105NotAbelianHomeomorphismGroupAndStrongly2HomHE677D2 :=
  have : T2Space RealProjectivePlane := RealProjectivePlane.t2Space
  ⟨RealProjectivePlane, inferInstance, RP2.not_abelian, RP2.hfpp, RP2.stronglyTwoHomogeneous,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5118
