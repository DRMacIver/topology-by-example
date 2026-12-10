/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.SolenoidProducts

/-!
# TBE-OP-5363: a non-compact homogeneous Polish space that is not countable dense homogeneous

We prove
`PolishSpacesRowMUA3x008NotCompactAndHomogeneousAndNotCountableDenseHomogeneous`
(in `FrontierMined`). The witness is the product of the dyadic solenoid `S` and the real line: it is
not compact, it is bihomogeneous as a product of bihomogeneous spaces, and it is not countable dense
homogeneous by Ungar's theorem, since it is connected and locally compact but not locally connected
(its open continuous image `S` is not). The facts used are proved in
`Solutions/SolenoidProducts.lean`. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5363

open TopologyByExample TopologyByExample.OpenProblems FrontierMined PolishSpaces
  Solutions.SolenoidProducts

/-- TBE-OP-5363 holds: the product of the dyadic solenoid and the real line is a non-compact
homogeneous Polish space that is not countable dense homogeneous. -/
theorem proved :
    PolishSpacesRowMUA3x008NotCompactAndHomogeneousAndNotCountableDenseHomogeneous :=
  ⟨S × ℝ, inferInstance, solenoidReal_not_compact, inferInstance, solenoidReal_not_cdh,
    have := solenoidReal_bihomogeneous; bihomogeneous_homogeneous, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5363
