/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Implications
public import TopologyByExample.Theorems.SpaceProperties.OpcSumNatHomeo
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.HomeomorphismGroupExamples

/-!
# Thin wrapper for TbeOp4940 importing `TopologyByExample.Theorems.SpaceProperties.OpcSumNatHomeo`
-/

@[expose] public section

open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4940

/-- Resolution of TbeOp4940 via `TopologyByExample.SpaceProperties.OpcSumNatHomeo`. -/
public theorem disproved : ¬ FrontierMined.TransferSumCompactOpenHomeoGroup := fun h ↦
  TopologyByExample.SpaceProperties.OpcSumNatHomeo.not_compactOpenHomeoGroup
    (h (OnePoint ℕ) ℕ HomeoGroups.compact_t2_compactOpenHomeoGroup
      HomeoGroups.discrete_compactOpenHomeoGroup)

end TopologyByExample.OpenProblems.Solutions.TbeOp4940
