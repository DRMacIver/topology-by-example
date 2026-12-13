/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

/-!
# TBE-OP-5117: strongly 2-homogeneous, not strongly locally homogeneous, non-torsion homeo group

We prove
`HomeomorphismGroupsRowMUA3x104NotTorsionHomeomorphismGroupAndStrongly2HomH4DBD1B`.
The witness is `RealCoLine.Sp`, the real affine plane `ℝ × ℝ` with complements of affine lines as
a subbasis. It is `T₁`, strongly 2-homogeneous, fails strong local homogeneity, and admits the
horizontal translation `(x, y) ↦ (x + 1, y)` of infinite order. A short argument; not claimed as
new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5117

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

/-- TBE-OP-5117 holds, witnessed by `RealCoLine.Sp`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x104NotTorsionHomeomorphismGroupAndStrongly2HomH4DBD1B :=
  ⟨RealCoLine.Sp, inferInstance, RealCoLine.stronglyTwoHomogeneous, RealCoLine.not_slh,
    inferInstance, RealCoLine.not_torsion⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5117
