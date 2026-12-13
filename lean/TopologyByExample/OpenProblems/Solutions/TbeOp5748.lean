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
# TBE-OP-5748: Complete Bernstein space over Scott's modified Arens square is not σ-compact

`ScottArensBernsteinSpace` is `CompleteBernsteinSpace ScottArensSquare`. Since `ScottArensSquare`
is a nontrivial $T_1$ space, `completeBernsteinSpace_not_sigmaCompactSpace` shows that σ-compactness
would make `BernsteinPlane.carrier` σ-compact, contradicting `BernsteinPlane.not_sigmaCompactSpace`.
This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5748

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5748: `ScottArensBernsteinSpace` is not σ-compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchScottArensBernsteinSpaceHasSigmaCompact := by
  have : Nontrivial ScottArensSquare :=
    ⟨⟨⟨ArensPlane.mk 0 0, ScottArensSquare.isArensSet.left_mem⟩,
      ⟨ArensPlane.mk 1 0, ScottArensSquare.isArensSet.right_mem⟩,
      fun h ↦ by
        have hx : (ArensPlane.mk 0 0).x = (ArensPlane.mk 1 0).x :=
          congrArg (fun p : ScottArensSquare ↦ p.val.x) h
        norm_num at hx⟩⟩
  exact completeBernsteinSpace_not_sigmaCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5748
