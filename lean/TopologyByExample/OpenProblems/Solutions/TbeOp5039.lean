/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

/-!
# TBE-OP-5039: uncountable homeomorphism group, strongly 2-homogeneous, not SLH

We prove
`HomeomorphismGroupsRowMUA3x026NotCountableHomeomorphismGroupAndStrongly2HHF4216B`.
The witness is `RealCoLine.Sp`, the real affine plane `ℝ × ℝ` with complements of affine lines as
a subbasis. It is `T₁`, strongly 2-homogeneous via affine automorphisms, fails strong local
homogeneity (homeomorphisms preserve lines), and has uncountably many horizontal translations. A
short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5039

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

/-- TBE-OP-5039 holds, witnessed by `RealCoLine.Sp`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x026NotCountableHomeomorphismGroupAndStrongly2HHF4216B :=
  ⟨RealCoLine.Sp, inferInstance, RealCoLine.not_countableHomeo, RealCoLine.stronglyTwoHomogeneous,
    RealCoLine.not_slh, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5039
