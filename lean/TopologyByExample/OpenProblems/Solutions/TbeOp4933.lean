/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Implications
public import TopologyByExample.Theorems.SpaceProperties.CofinitePowerCoherent

/-!
# Thin wrapper for TBE-OP-4933
-/

@[expose] public section

open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4933

/-- Resolution of TbeOp4933 via `TopologyByExample.SpaceProperties.CofinitePowerCoherent`. -/
theorem disproved : ¬ FrontierMined.TransferCountablePowerCoherent := fun h ↦
  TopologyByExample.SpaceProperties.CofinitePowerCoherent.not_coherentSpace
    (h (CofiniteTopology ℕ)
      ⟨fun _ _ _ _ _ _ ↦ TopologyByExample.CofiniteTopology.isCompact _⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp4933
