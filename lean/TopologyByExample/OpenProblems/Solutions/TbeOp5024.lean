/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

/-!
# TBE-OP-5024: countably infinite, compact-open topological homeomorphism group

We prove
`HomeomorphismGroupsRowMUA3x011NotFiniteHomeomorphismGroupAndCountableHomeH478E3B`.
The witness is `ZigzagChain.Pt := ℤ × Fin 3` with the upper-set topology of the partial order
`(n, 0) < (n, 1) < (n, 2)` and `(n, 0) < (n + 1, 2)`. Its autohomeomorphism group is `(ℤ, +)`
(countably infinite) and has the discrete compact-open topology since `{(k, 2)}` is open. A short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5024

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

/-- TBE-OP-5024 holds, witnessed by `ZigzagChain.Pt`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x011NotFiniteHomeomorphismGroupAndCountableHomeH478E3B :=
  ⟨ZigzagChain.Pt, inferInstance, ZigzagChain.compactOpen, ZigzagChain.countableHomeo,
    ZigzagChain.not_finiteHomeo, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5024
