/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Implications
import TopologyByExample.Spaces.WilanskyUltrafilterSpace

/-!
# Solution wrapper for `TbeOp4931`

The space construction and property proofs live in
`TopologyByExample.Spaces.WilanskyUltrafilterSpace`.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4931

open TopologyByExample.Spaces.WilanskyUltrafilterSpace in
/-- The natural-number sequence has two limits in the one-point compactification of a US space. -/
theorem disproved : ¬ FrontierMined.TransferOnePointUniqueSequentialLimits :=
  fun h ↦ not_uniqueSequentialLimits_onePoint (h Space unique)

end TopologyByExample.OpenProblems.Solutions.TbeOp4931
