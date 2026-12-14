/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.Spaces.RigidTreeRefinement

/-!
# A rigid totally separated space failing full normality

The refined tree has a closed first level that cannot be separated from the root.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6672

open FrontierMined RigidTreeRefinement

/-- TBE-OP-6672. Full normality can fail in a rigid totally separated space. -/
theorem op6672 : Curated100Frontier6672 :=
  ⟨X, inferInstance, rigid, totallySeparated, fun h ↦ not_fullyT4 h.1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6672
