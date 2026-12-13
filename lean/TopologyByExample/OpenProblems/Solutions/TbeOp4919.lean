/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Implications
import TopologyByExample.Spaces.TopologistsSineCurveChain

/-!
# Solution wrapper for `TbeOp4919`

The space construction and property proofs live in
`TopologyByExample.Spaces.TopologistsSineCurveChain`.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4919

open TopologyByExample.Spaces.TopologistsSineCurveChain in
/-- The chain of sine curves is locally compact, noncompact and Polish, and has the
fixed-point property. This refutes the proposed removal of local connectedness. -/
theorem disproved : ¬ FrontierMined.SharpnessPolishLocallyCompactNonCompactNotFppNoLc :=
  fun h ↦ h Space inferInstance inferInstance inferInstance not_compact fixedPoint

end TopologyByExample.OpenProblems.Solutions.TbeOp4919
