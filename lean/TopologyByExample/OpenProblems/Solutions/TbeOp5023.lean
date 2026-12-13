/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

/-!
# TBE-OP-5023: infinitely many homeomorphism orbits, open homeomorphism orbits

We prove
`HomeomorphismGroupsRowMUA2x010NotFinitelyManyOrbitsAndOpenOrbits`.
The witness is `SigmaCofinite.Sp := Σ n : ℕ, CofiniteTopology (IterPow n)`. By Cantor's theorem
the connected summands have pairwise distinct cardinalities, so every autohomeomorphism preserves
each summand. Hence the orbits are the summands, which are infinitely many and open. A short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5023

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

/-- TBE-OP-5023 holds, witnessed by `SigmaCofinite.Sp`. -/
theorem proved :
    HomeomorphismGroupsRowMUA2x010NotFinitelyManyOrbitsAndOpenOrbits :=
  ⟨SigmaCofinite.Sp, inferInstance, SigmaCofinite.not_finitelyManyOrbits,
    SigmaCofinite.openOrbits, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5023
