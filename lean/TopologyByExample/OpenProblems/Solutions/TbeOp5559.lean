/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.Spaces.CollapsedBernstein

/-!
# TBE-OP-5559: Collapsed Bernstein set is separable

`CollapsedBernstein.Space` is the continuous image of `BernsteinPlane.carrier` under the quotient
map `Collapse.mk`. Since `BernsteinPlane.carrier` is a subspace of `ℝ × ℝ`, it is second countable
and hence separable, so its continuous surjective image `CollapsedBernstein.Space` is separable.
This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5559

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5559: `CollapsedBernstein.Space` is separable. -/
theorem proved : FrontierMined.PartialMatchCollapsedBernsteinSetHasSeparable :=
  Collapse.surjective_mk.denseRange.separableSpace Collapse.continuous_mk

end TopologyByExample.OpenProblems.Solutions.TbeOp5559
