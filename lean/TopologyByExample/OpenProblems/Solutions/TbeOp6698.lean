/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.Spaces.NonseparableRigidCW

/-!
# A nonseparable rigid CW-complex

Attach a different infinite number of cells at each point. The number can be recovered
from the topology, so every self-homeomorphism is the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6698

open NonseparableRigidCW

/-- A rigid CW-complex need not be separable. -/
theorem op6698 : FrontierMined.Curated100Frontier6698 :=
  ⟨cellData.X, inferInstance, inferInstance, inferInstance, cellData.not_separable⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6698
