/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
public import TopologyByExample.Spaces.HighDimDispersionPartition

/-!
# TBE-OP-5630: partitions in the high-dimensional dispersion space

A closed fibre contains the obstruction to weak infinite dimensionality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5630

/-- The closed Rubin–Schori–Walsh subspace obstructs weak infinite dimensionality. -/
theorem disproved :
    ¬FrontierMined.PartialMatchHighDimDispersionPolishSpaceHasWeaklyInfiniteDimensional :=
  TopologyByExample.Spaces.HighDimDispersionPolishSpace.not_weaklyInfiniteDimensional

end TopologyByExample.OpenProblems.Solutions.TbeOp5630
