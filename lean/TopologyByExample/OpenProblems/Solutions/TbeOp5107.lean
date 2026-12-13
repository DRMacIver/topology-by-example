/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

/-!
# TBE-OP-5107: infinitely many homeomorphism orbits, T₁, not Hausdorff

We prove
`HomeomorphismGroupsRowMUA3x094NotFinitelyManyOrbitsAndT1AndNotT2`.
The witness is `SigmaCofinite.Sp := Σ n : ℕ, CofiniteTopology (IterPow n)`, which is `T₁`, not
Hausdorff (its `0`-th summand is `CofiniteTopology ℕ`), and has infinitely many homeomorphism
orbits. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5107

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

/-- TBE-OP-5107 holds, witnessed by `SigmaCofinite.Sp`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x094NotFinitelyManyOrbitsAndT1AndNotT2 :=
  ⟨SigmaCofinite.Sp, inferInstance, SigmaCofinite.not_finitelyManyOrbits,
    inferInstance, inferInstance, SigmaCofinite.not_t2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5107
