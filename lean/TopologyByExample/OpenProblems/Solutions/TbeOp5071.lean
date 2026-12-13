/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

/-!
# TBE-OP-5071: connected Hausdorff, non-rigid, infinitely many homeomorphism orbits

We prove
`HomeomorphismGroupsRowMUA4x058NotRigidAndNotFinitelyManyOrbitsAndT2AndConnected`.
The witness is `RationalSlopeComb.Sp`, a path-connected subspace of `ℝ × ℝ` (hence Hausdorff)
that is non-rigid (swapping the two hairs at `(2, 0)`) and has infinitely many orbits (the spine
points `(n, 0)` have pairwise distinct branch orders `n + 2`). A short argument; not claimed as
new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5071

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

/-- TBE-OP-5071 holds, witnessed by `RationalSlopeComb.Sp`. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x058NotRigidAndNotFinitelyManyOrbitsAndT2AndConnected :=
  ⟨RationalSlopeComb.Sp, inferInstance, RationalSlopeComb.preconnected,
    RationalSlopeComb.not_finitelyManyOrbits, RationalSlopeComb.not_rigid,
    inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5071
