/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.OmegaOneSuccUpperSets

/-!
# A Noetherian radial space that is not sequential (TBE-OP-10488)

`ω₁ + 1`, with the upper sets that are empty or contain a countable ordinal as its open sets
(`TopologyByExample.OmegaOneSuccUpperSets`), is Noetherian and radial but not sequential.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10488

/-- `TBE-OP-10488` has a positive answer, witnessed by `ω₁ + 1` with the topology of upper sets
containing a countable ordinal. -/
theorem curated100Frontier10488 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10488 :=
  ⟨OmegaOneSuccUpperSets, inferInstance, inferInstance, OmegaOneSuccUpperSets.radialSpace,
    OmegaOneSuccUpperSets.not_sequentialSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10488
