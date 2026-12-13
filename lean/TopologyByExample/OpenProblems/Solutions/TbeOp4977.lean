/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CWComplexes
public import TopologyByExample.OpenProblems.Solutions.Sweep29GFigureEightRP3

/-!
# TBE-OP-4977: a compact connected CW-complex with infinite fundamental group, not aspherical, with
no topological group structure

The statement asks for a compact connected CW-complex with the listed properties. The answer is yes:
`FigureEight × RealProjectiveThreeSpace` is a compact connected CW-complex that has infinite
fundamental group (the figure eight factor), is not aspherical (the higher homotopy of real
projective three-space survives in the product), and is not an H-space (the figure eight factor is
not one), so it admits no topological group structure. A short argument from the library's product
lemmas; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4977

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29GFigureEightRP3

open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-4977: there is a compact connected CW-complex with infinite fundamental group, not
aspherical, with no topological group structure. -/
theorem proved :
    CompactConnectedCwComplexesRowMUA3x016NotFiniteFundamentalGroupAndNotAsphHCA4E0C :=
  ⟨W, inferInstance, not_admitsTopologicalGroupStructure, not_asphericalSpace, compactSpace,
    preconnectedSpace, cwComplexSpace, not_finiteFundamentalGroupSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4977
