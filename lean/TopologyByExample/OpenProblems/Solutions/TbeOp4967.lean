/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CWComplexes
public import TopologyByExample.OpenProblems.Solutions.Sweep29GFigureEightRP3

/-!
# TBE-OP-4967: a compact connected CW-complex that is neither aspherical nor an H-space

The statement asks for a compact connected CW-complex with the listed properties. The answer is yes:
`FigureEight × RealProjectiveThreeSpace` is a compact connected CW-complex that is not aspherical
(the higher homotopy of real projective three-space survives in the product) and is not an H-space
(the figure eight factor is not one). A short argument from the library's product lemmas; not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4967

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29GFigureEightRP3

/-- TBE-OP-4967: there is a compact connected CW-complex that is neither aspherical nor an H-space.
-/
theorem proved :
    FrontierMined.CompactConnectedCwComplexesRowMUA2x006NotAsphericalAndNotHSpace :=
  ⟨W, inferInstance, not_asphericalSpace, compactSpace, preconnectedSpace, cwComplexSpace,
    not_admitsHSpaceStructure⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4967
