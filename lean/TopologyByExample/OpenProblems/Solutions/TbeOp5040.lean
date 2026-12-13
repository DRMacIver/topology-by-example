/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

/-!
# TBE-OP-5040: infinitely many homeomorphism orbits, strongly locally homogeneous

We prove
`HomeomorphismGroupsRowMUA2x027NotFinitelyManyOrbitsAndStronglyLocallyHomogeneous`.
The witness is `SigmaCofinite.Sp := Σ n : ℕ, CofiniteTopology (IterPow n)`. It has infinitely many
orbits (the pairwise non-equipotent summands) and is strongly locally homogeneous because every
bijection within a summand is a homeomorphism. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5040

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

/-- TBE-OP-5040 holds, witnessed by `SigmaCofinite.Sp`. -/
theorem proved :
    HomeomorphismGroupsRowMUA2x027NotFinitelyManyOrbitsAndStronglyLocallyHomogeneous :=
  ⟨SigmaCofinite.Sp, inferInstance, SigmaCofinite.not_finitelyManyOrbits,
    SigmaCofinite.slh, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5040
