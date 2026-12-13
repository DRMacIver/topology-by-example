/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

/-!
# TBE-OP-5067: connected T₁, non-rigid, infinitely many homeomorphism orbits

We prove
`HomeomorphismGroupsRowMUA4x054NotRigidAndNotFinitelyManyOrbitsAndT1AndConnected`.
The witness is `RationalSlopeComb.Sp`, a path-connected subspace of `ℝ × ℝ` with `n` segments of
distinct rational slopes attached at `(n, 0)` for `n ≥ 1`. Removing `(n, 0)` leaves `n + 2`
connected components (giving infinitely many orbits), and swapping the two hairs at `(2, 0)` shows
non-rigidity. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5067

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

/-- TBE-OP-5067 holds, witnessed by `RationalSlopeComb.Sp`. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x054NotRigidAndNotFinitelyManyOrbitsAndT1AndConnected :=
  ⟨RationalSlopeComb.Sp, inferInstance, RationalSlopeComb.preconnected,
    RationalSlopeComb.not_finitelyManyOrbits, RationalSlopeComb.not_rigid,
    inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5067
