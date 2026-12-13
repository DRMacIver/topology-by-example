/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Implications
public import TopologyByExample.Theorems.SpaceProperties.ArclessDispersion

/-!
# Thin wrapper for TBE-OP-4923
-/

@[expose] public section

open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4923

/-- Resolution of TbeOp4923 via `TopologyByExample.SpaceProperties.ArclessDispersion`. -/
theorem disproved : ¬ FrontierMined.ImplicationPolishTotallyPathDiscCountableDispersionPunctiform :=
  fun h ↦ by
    let := TopologicalSpace.metrizableSpaceMetric SineInsertionConstruction.Space
    have hp := h SineInsertionConstruction.Space inferInstance inferInstance inferInstance
      TopologyByExample.SpaceProperties.ArclessDispersion.hasCountableDispersionSet
    exact not_subsingleton SineInsertionConstruction.Space ⟨fun a b ↦ hp.out Set.univ isCompact_univ
      isPreconnected_univ (Set.mem_univ a) (Set.mem_univ b)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4923
