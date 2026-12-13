/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

/-!
# TBE-OP-5025: abelian, non-torsion, compact-open topological homeomorphism group

We prove
`HomeomorphismGroupsRowMUA3x012AbelianHomeomorphismGroupAndNotTorsionHomeoH331AF2`.
The witness is `ZigzagChain.Pt := ℤ × Fin 3` with the upper-set topology of the partial order
`(n, 0) < (n, 1) < (n, 2)` and `(n, 0) < (n + 1, 2)`. Its autohomeomorphism group is `(ℤ, +)`,
which is abelian, non-torsion, and discrete in the compact-open topology. A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5025

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

/-- TBE-OP-5025 holds, witnessed by `ZigzagChain.Pt`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x012AbelianHomeomorphismGroupAndNotTorsionHomeoH331AF2 :=
  ⟨ZigzagChain.Pt, inferInstance, ZigzagChain.abelian, ZigzagChain.compactOpen, inferInstance,
    ZigzagChain.not_torsion⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5025
