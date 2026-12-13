/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Implications
import TopologyByExample.Spaces.CountableMetricHedgehog

/-!
# Solution wrapper for `TbeOp4896`

The space construction and property proofs live in
`TopologyByExample.Spaces.CountableMetricHedgehog`.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4896

open TopologyByExample.Spaces.CountableMetricHedgehog in
/-- The noncompact locally connected metric hedgehog is Polish and has the
fixed-point property. -/
theorem disproved : ¬ FrontierMined.SharpnessPolishLocallyConnectedNonCompactNotFpp := by
  intro H
  have : CompleteSpace Hedgehog := closed_carrier.isComplete.completeSpace_coe
  have : TopologicalSpace.SeparableSpace Hedgehog := separable
  exact H Hedgehog inferInstance separable locallyConnected not_compact fpp

end TopologyByExample.OpenProblems.Solutions.TbeOp4896
