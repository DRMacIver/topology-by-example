/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.ArmTailBooleanGroup
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07

/-!
# A homogeneous σ-compact weakly locally compact space that is not core-compact (TBE-OP-10375)

The compact homogeneous non-core-compact space of `TopologyByExample.ArmTailBooleanGroup` is
σ-compact and weakly locally compact because it is compact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10375

open TopologyByExample.ArmTailBooleanGroup

/-- TBE-OP-10375 has a positive answer: the compact homogeneous non-core-compact space of
`TopologyByExample.ArmTailBooleanGroup` is σ-compact and weakly locally compact. -/
theorem curated100Frontier10375 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10375 := by
  let := topology
  have := compactSpace
  exact ⟨Pt, topology, homogeneousSpace, ⟨inferInstance, inferInstance⟩, not_coreCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10375
