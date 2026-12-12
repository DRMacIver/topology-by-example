/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

/-!
# TBE-OP-5490: locally connected, not homogeneous, CDH, linearly orderable Polish space

We prove
`FrontierMined.PolishSpacesRowMUA4x139LocallyConnectedAndNotHomogeneousAndCountableDenseH6C4CC2`
using `ℤ ⊕ ℝ`. The lexicographic sum order `Sum.Lex ℤ ℝ` induces the disjoint-sum topology, so it
is linearly orderable; it is locally connected Polish, not homogeneous (having both isolated and
non-isolated points), and countable dense homogeneous. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5490

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

/-- TBE-OP-5490: `ℤ ⊕ ℝ` is a locally connected, linearly orderable, countable dense homogeneous,
non-homogeneous Polish space. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x139LocallyConnectedAndNotHomogeneousAndCountableDenseH6C4CC2 :=
  ⟨ℤ ⊕ ℝ, inferInstance, inferInstance, lexIntReal_cdh, lexIntReal_not_homogeneous,
    lexIntReal_linearlyOrderable, locallyConnected_sum, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5490
