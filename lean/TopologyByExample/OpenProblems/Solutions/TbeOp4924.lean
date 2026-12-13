/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Operators.Product
public import TopologyByExample.OpenProblems.FrontierMined.Implications
public import TopologyByExample.Theorems.SpaceProperties.PseudoArcPowerDim
import TopologyByExample.Spaces.PseudoArc

/-!
# Thin wrapper for TBE-OP-4924
-/

@[expose] public section

open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4924

/-- Resolution of TbeOp4924 via `TopologyByExample.SpaceProperties.PseudoArcPowerDim`. -/
public theorem disproved :
    ¬ FrontierMined.ImplicationPolishCompactTotallyPathDiscWeaklyInfiniteDim := by
  intro h
  let : TotallyPathDisconnectedSpace PseudoArcConstruction.Space :=
    PseudoArcConstruction.totallyPathDisconnectedSpace
  exact TopologyByExample.SpaceProperties.PseudoArcPowerDim.not_weaklyInfiniteDimensional
    (h (ℕ → PseudoArcConstruction.Space) inferInstance inferInstance inferInstance inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp4924
