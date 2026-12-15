/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.CantorCocountableExtension

/-!
# A hereditarily Lindelöf, totally separated space without countable tightness (TBE-OP-9814)

The Cantor set with the countable-complement extension of its topology
(`TopologyByExample.CantorCocountableExtension`) is hereditarily Lindelöf and totally separated,
and does not have countable tightness.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9814

/-- `TBE-OP-9814` has a positive answer. -/
theorem curated100Frontier9814 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9814 :=
  ⟨CantorCocountableExtension, inferInstance, inferInstance, inferInstance,
    CantorCocountableExtension.not_countablyTightSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9814
