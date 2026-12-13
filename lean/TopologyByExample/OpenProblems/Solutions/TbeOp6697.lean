/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.Spaces.LargeRigidTree

/-!
# A rigid totally separated space that fails to be Lindelöf

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6697

open FrontierMined LargeRigidTree

/-- TBE-OP-6697. The rigid tree indexed by the reals has an uncountable closed discrete set. -/
theorem op6697 : Curated100Frontier6697 :=
  ⟨Space ℝ, inferInstance, rigid, inferInstance, not_lindelof ℝ⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6697
