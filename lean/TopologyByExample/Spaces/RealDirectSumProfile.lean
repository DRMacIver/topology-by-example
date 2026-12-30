/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.AlphaTransfers
public import TopologyByExample.Spaces.RealDirectSumVolterra
public import TopologyByExample.Theorems.ChoquetPairs
public import TopologyByExample.Theorems.LeafBundle020
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.TailCleanupMainClosures

/-!
# Properties of the countable direct sum of real lines

The direct-limit topology is a vector topology. The imported modules contain the
other properties of the space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.RealDirectSum

/-- The direct-limit topology on finitely supported sequences is a vector topology. -/
theorem vectorTopology : RealVectorTopologySpace RealDirectSum :=
  ⟨inferInstance, inferInstance, inferInstance, ⟨continuous_smul⟩⟩

end TopologyByExample.RealDirectSum
