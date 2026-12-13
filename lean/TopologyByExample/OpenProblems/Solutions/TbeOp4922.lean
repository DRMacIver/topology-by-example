/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Implications
import TopologyByExample.Spaces.HighDimDispersionPolishSpace

/-!
# Solution wrapper for `TbeOp4922`

The space construction and property proofs live in
`TopologyByExample.Spaces.HighDimDispersionPolishSpace`.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4922

open TopologyByExample.Spaces.HighDimDispersionPolishSpace in
/-- A Polish space with a dispersion point can have covering dimension greater than one. -/
public theorem disproved : ¬ FrontierMined.ImplicationPolishDispersionPointDimAtMostOne :=
  fun h ↦ not_dimAtMostOneSpace
    (h Space isCompletelyMetrizableSpace separableSpace hasDispersionPoint)

end TopologyByExample.OpenProblems.Solutions.TbeOp4922
