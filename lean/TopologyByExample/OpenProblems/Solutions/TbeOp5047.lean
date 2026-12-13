/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

/-!
# TBE-OP-5047: infinitely many orbits, fails homeomorphism fixed-point property, not metrizable

We prove
`HomeomorphismGroupsRowMUA3x034NotFinitelyManyOrbitsAndNotHomeomorphismFixHE148E5`.
The witness is `SigmaCofinite.Sp := Σ n : ℕ, CofiniteTopology (IterPow n)`. It has infinitely many
orbits, admits a fixed-point-free involution on every summand, and is not Hausdorff (hence not
metrizable). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5047

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

/-- TBE-OP-5047 holds, witnessed by `SigmaCofinite.Sp`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x034NotFinitelyManyOrbitsAndNotHomeomorphismFixHE148E5 :=
  ⟨SigmaCofinite.Sp, inferInstance, SigmaCofinite.not_finitelyManyOrbits,
    SigmaCofinite.not_hfpp, SigmaCofinite.not_metrizable, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5047
