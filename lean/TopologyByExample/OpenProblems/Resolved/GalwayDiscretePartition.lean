/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer008
import TopologyByExample.Spaces.DiscreteReals
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.EngelkingIntegration

/-!
# A compact partition with a single nonisolated point

The one-point compactification of an uncountable discrete space gives the counterexample
described in the notes to TBE-OP-1707. Its discrete part consists of points of countable
character, and the remaining singleton is hereditarily separable and hereditarily Lindelöf.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.GalwayDiscretePartition

open Set Topology _root_.OnePoint

/-- The partition assertion in TBE-OP-1707 fails independently of the cardinal inequality. -/
public theorem disproved : ¬ Opit2Ch57To70.GalwayCompactFirstCountablePlusHsHlIsHl := by
  intro h
  let D := WithDiscreteTopology ℝ
  have hL : HereditarilyLindelofSpace (OnePoint D) := by
    refine h.2 _ inferInstance inferInstance (range ((↑) : D → OnePoint D)) {∞}
      isCompl_range_coe_infty.disjoint range_coe_union_infty ?_
      CompactHausdorff.countable_hereditarilySeparable hereditarilyLindelofSpace_of_countable
    rintro _ ⟨x, rfl⟩
    apply Solutions.TbeOp4634.topCharacterAt_le_aleph0_iff.mpr
    rw [nhds_coe_eq]
    infer_instance
  apply DiscreteReals.not_lindelofSpace
  constructor
  exact (OnePoint.isOpenEmbedding_coe (X := D)).isEmbedding.isLindelof_iff.mpr
    (HereditarilyLindelofSpace.isLindelof _)

end TopologyByExample.OpenProblems.Resolved.GalwayDiscretePartition
