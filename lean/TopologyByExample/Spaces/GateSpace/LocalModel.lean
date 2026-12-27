/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateSpace.Local
public import TopologyByExample.Spaces.GateRigid.Paths
public import TopologyByExample.Spaces.GateSpace.Consequences

/-!
# Local path connectivity in the rigid example

The parameter thickening is locally path connected, so the gate space
over it and the open puncture are locally path connected as well.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.Gate

/-- The whole counterexample is locally path connected. -/
theorem model_locallyPathConnected : LocallyPathConnectedSpace Model := by
  have := GateRigid.locallyPathConnectedSpace
  exact GateSpace.locallyPathConnectedSpace GateRigid.projection

/-- The punctured counterexample is locally path connected. -/
theorem puncture_locallyPathConnected : LocallyPathConnectedSpace Puncture := by
  have := GateRigid.locallyPathConnectedSpace
  exact GateSpace.puncture_locallyPathConnectedSpace GateRigid.projection

end TopologyByExample.Gate
