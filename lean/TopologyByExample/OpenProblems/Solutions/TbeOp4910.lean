/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Implications
import TopologyByExample.Spaces.DeletedFortCube

/-!
# Solution wrapper for `TbeOp4910`

The space construction and property proofs live in `TopologyByExample.Spaces.DeletedFortCube`.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4910

open TopologyByExample.Spaces.DeletedFortCube in
/-- The coordinate cover of a zero-dimensional deleted Fort cube refutes the implication. -/
public theorem disproved : ¬ FrontierMined.SharpnessZeroDimensionalDimAtMostOneNoLindelof :=
  fun h ↦ not_dimAtMostOneSpace (h Space zeroDimensionalSpace)

end TopologyByExample.OpenProblems.Solutions.TbeOp4910
