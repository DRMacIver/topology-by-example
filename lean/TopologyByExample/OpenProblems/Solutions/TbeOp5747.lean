/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness
public import TopologyByExample.Spaces.ScottArensBernsteinSpace

/-!
# TBE-OP-5747: Complete Bernstein space over Scott's modified Arens square is not second countable

`ScottArensBernsteinSpace` is `CompleteBernsteinSpace ScottArensSquare`. Since `ScottArensSquare`
is an infinite Hausdorff space (having no isolated points while nonempty),
`ScottArensBernsteinSpace` is not first countable and hence not second countable. This is a short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5747

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5747: `ScottArensBernsteinSpace` is not second countable. -/
theorem disproved : ¬ FrontierMined.PartialMatchScottArensBernsteinSpaceHasSecondCountable := by
  intro h
  have : SecondCountableTopology ScottArensBernsteinSpace := h
  have : Nonempty ScottArensSquare :=
    ⟨⟨ArensPlane.mk 0 0, ScottArensSquare.isArensSet.left_mem⟩⟩
  have : Infinite ScottArensSquare := not_finite_iff_infinite.mp fun _ ↦ by
    have : DiscreteTopology ScottArensSquare := inferInstance
    exact ScottArensSquare.not_hasIsolatedPoint ⟨Classical.arbitrary _, isOpen_discrete _⟩
  exact completeBernsteinSpace_not_firstCountableTopology (X := ScottArensSquare) inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp5747
