/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Implications
public import TopologyByExample.Theorems.SpaceProperties.OpenLongRayHomeo
import TopologyByExample.Spaces.LongRay

/-!
# Thin wrapper for TbeOp4928 importing `TopologyByExample.Theorems.SpaceProperties.OpenLongRayHomeo`
-/

@[expose] public section

open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4928

/-- Resolution of TbeOp4928 via `TopologyByExample.SpaceProperties.OpenLongRayHomeo`. -/
public theorem disproved : ¬ FrontierMined.ImplicationT0HomogeneousHfppBihomogeneous := by
  intro hall
  exact TopologyByExample.SpaceProperties.OpenLongRayHomeo.not_bihomogeneous_openLongRay
    (hall OpenLongRay inferInstance
      TopologyByExample.SpaceProperties.OpenLongRayHomeo.homogeneous_openLongRay
      TopologyByExample.SpaceProperties.OpenLongRayHomeo.hfpp_openLongRay)

end TopologyByExample.OpenProblems.Solutions.TbeOp4928
