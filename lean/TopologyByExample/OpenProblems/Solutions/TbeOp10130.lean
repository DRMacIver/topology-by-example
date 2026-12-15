/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.CountableDeletionCantor

/-!
# A homogeneous totally separated space that is not completely regular (TBE-OP-10130)

The Cantor set with its topology refined by deleting countable sets
(`TopologyByExample.CountableDeletionCantor.Space`) is homogeneous and totally separated but
not regular, hence not completely regular.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10130

open TopologyByExample.CountableDeletionCantor

/-- TBE-OP-10130 has a positive answer. -/
theorem curated100Frontier10130 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10130 :=
  ⟨Space, inferInstance, homogeneousSpace, totallySeparatedSpace,
    fun _ ↦ not_regularSpace inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10130
