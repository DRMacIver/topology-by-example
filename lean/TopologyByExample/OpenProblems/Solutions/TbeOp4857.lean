/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Implications
public import TopologyByExample.Theorems.SpaceProperties.MysiorCantorBendixson
import TopologyByExample.Spaces.Mysior

/-!
# Thin wrapper for TBE-OP-4857
-/

@[expose] public section

open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4857

/-- Resolution of TbeOp4857 via `TopologyByExample.SpaceProperties.MysiorCantorBendixson`. -/
theorem disproved :
    ¬ TopologyByExample.OpenProblems.FrontierMined.SharpnessRegularFiniteCbRankZdDropNormal :=
  fun h ↦ Mysior.not_zeroDimensionalSpace
    (h Mysior inferInstance inferInstance
      TopologyByExample.SpaceProperties.MysiorCantorBendixson.finiteCantorBendixsonRankSpace)

end TopologyByExample.OpenProblems.Solutions.TbeOp4857
