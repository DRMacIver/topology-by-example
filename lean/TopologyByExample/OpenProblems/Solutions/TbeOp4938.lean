/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Implications
public import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.HomeomorphismGroupExamples

/-!
# Thin wrapper for TbeOp4938 importing `TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo`
-/

@[expose] public section

open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4938

/-- Resolution of TbeOp4938 via `TopologyByExample.SpaceProperties.NatProdOpcHomeo`. -/
public theorem disproved : ¬ FrontierMined.TransferProductCompactOpenHomeoGroup := fun h ↦
  TopologyByExample.SpaceProperties.NatProdOpcHomeo.not_compactOpenHomeoGroup
    (h ℕ (OnePoint ℕ) HomeoGroups.discrete_compactOpenHomeoGroup
      HomeoGroups.compact_t2_compactOpenHomeoGroup)

end TopologyByExample.OpenProblems.Solutions.TbeOp4938
