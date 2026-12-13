/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Implications
import TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish

/-!
# Solution wrapper for `TbeOp4920`

The space construction and property proofs live in
`TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish`.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4920

open TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish in
/-- The zero-dimensionality hypothesis cannot be omitted. -/
theorem disproved : ¬FrontierMined.SharpnessPolishNowhereLocallyCompactRigidDiscreteNoZeroDim :=
  fun h ↦ not_discreteTopology
    (h Space isCompletelyMetrizableSpace separableSpace nowhereLocallyCompactSpace rigidSpace)

end TopologyByExample.OpenProblems.Solutions.TbeOp4920
