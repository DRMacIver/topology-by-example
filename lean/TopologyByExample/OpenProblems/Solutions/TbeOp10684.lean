/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.ErdosInfinity

/-!
# A biconnected metrizable space that is not a Baire space (TBE-OP-10684)

Erdős space with a point at infinity (`TopologyByExample.ErdosInfinity`) is a biconnected
metrizable space, with the point at infinity as dispersion point, and it is not a Baire space.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10684

/-- `TBE-OP-10684`: there is a biconnected metrizable space that is not a Baire space. -/
theorem curated100Frontier10684 : OpenProblems.FrontierMined.Curated100Frontier10684 :=
  have := ErdosInfinity.hasDispersionPoint
  ⟨ErdosInfinity, inferInstance, inferInstance, inferInstance, ErdosInfinity.not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10684
