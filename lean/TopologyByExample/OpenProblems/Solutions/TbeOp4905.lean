/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.Spaces.RigidCompactCombAttachment

/-!
# Solution wrapper for `TbeOp4905`

The space construction and property proofs live in
`TopologyByExample.Spaces.RigidCompactCombAttachment`.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4905

open TopologyByExample.Spaces.RigidCompactCombAttachment in
/-- A Polish space can be rigid and fail to be locally connected. -/
theorem proved : FrontierMined.PolishFrontierNotLocallyConnectedRigid := by
  obtain ⟨Y, t, _, hp, _, hr, hl⟩ := exists_rigid_compact_contractible_not_locallyConnected
  exact ⟨Y, t, inferInstance, inferInstance, hl, hr⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4905
