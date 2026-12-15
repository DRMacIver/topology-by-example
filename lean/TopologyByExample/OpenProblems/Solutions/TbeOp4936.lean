/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Implications
public import TopologyByExample.Theorems.SpaceProperties.LineTwoOriginsPowerArc
import TopologyByExample.Theorems.LinesWithOrigins

/-!
# Thin wrapper for TBE-OP-4936
-/

@[expose] public section

open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4936

/-- Resolution of TbeOp4936 via `TopologyByExample.SpaceProperties.LineTwoOriginsPowerArc`. -/
theorem disproved : ¬ OpenProblems.FrontierMined.TransferCountablePowerReflectsArcConnected :=
  fun h ↦ not_injectivelyPathConnectedSpace_lineWithOrigins (ι := Bool)
    (@ArcConnectedSpace.injectivelyPathConnectedSpace _ _
      (h _ TopologyByExample.SpaceProperties.LineTwoOriginsPowerArc.arcConnectedSpace))

end TopologyByExample.OpenProblems.Solutions.TbeOp4936
