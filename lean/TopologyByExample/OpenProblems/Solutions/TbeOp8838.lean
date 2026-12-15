/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Spaces.CountableSupportGroup

/-!
# TBE-OP-8838

The group of functions `ℝ → ZMod 2` constant off a countable
set is sequentially compact but not sequential.

The witness and lemmas are in `TopologyByExample.CountableSupportGroup`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.CountableSupportGroup

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8838

/-- `Curated100Frontier8838` holds: the group of functions `ℝ → ZMod 2` constant off a countable
set is sequentially compact but not sequential. -/
theorem curated100Frontier8838 : OpenProblems.FrontierMined.Curated100Frontier8838 :=
  ⟨H, inferInstance,
    ⟨⟨inferInstanceAs (Group (Multiplicative H)),
      inferInstanceAs (IsTopologicalGroup (Multiplicative H))⟩⟩,
    inferInstance, not_sequentialSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8838
