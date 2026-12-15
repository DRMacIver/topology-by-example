/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.PuncturedOrdinalCone

/-!
# A contractible, locally relatively compact, non-metacompact space (TBE-OP-10964)

The cone over `[0, ω₁]` with the endpoint `(ω₁, 0)` of its base removed
(`TopologyByExample.PuncturedOrdinalCone`) is contractible and locally relatively compact, and
not metacompact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10964

/-- `TBE-OP-10964` has a positive answer. -/
theorem curated100Frontier10964 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10964 :=
  ⟨PuncturedOrdinalCone, inferInstance, inferInstance, inferInstance,
    PuncturedOrdinalCone.not_metacompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10964
