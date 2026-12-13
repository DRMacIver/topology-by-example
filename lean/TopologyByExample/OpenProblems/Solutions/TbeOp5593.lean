/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
public import TopologyByExample.OpenProblems.Solutions.Sweep30HDoubleArrow
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# TBE-OP-5593: the double arrow is bihomogeneous

We prove
`FrontierMined.PartialMatchDoubleArrowHasBihomogeneous`: any two points of the double
arrow space can be interchanged by a self-homeomorphism.

The double arrow is strongly 2-homogeneous (any ordered pair of distinct points can be carried to
any other by a self-homeomorphism; see `Sweep30HDoubleArrow.stronglyTwoHomogeneousSpace`).
Applying this to the pairs `(x, y)` and `(y, x)` interchanges two distinct points `x` and `y`; for
`x = y` the identity does. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5593

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5593 holds: the double arrow space is bihomogeneous. -/
theorem proved : FrontierMined.PartialMatchDoubleArrowHasBihomogeneous := by
  refine ⟨fun x y ↦ ?_⟩
  by_cases hxy : x = y
  · subst hxy
    exact ⟨Homeomorph.refl _, rfl, rfl⟩
  · exact (Sweep30HDoubleArrow.stronglyTwoHomogeneousSpace).out x y y x hxy (Ne.symm hxy)

end TopologyByExample.OpenProblems.Solutions.TbeOp5593
