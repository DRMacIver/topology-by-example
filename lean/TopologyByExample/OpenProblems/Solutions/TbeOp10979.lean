/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.CountableSubsetsRealPSpace

/-!
# A countably compact P-space that is not weakly locally compact (TBE-OP-10979)

The witness and its properties are in `TopologyByExample.Spaces.CountableSubsetsRealPSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.CountableSubsetsRealPSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10979

/-- `TBE-OP-10979` has a positive answer. -/
theorem curated100Frontier10979 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10979 :=
  ⟨Pt, inferInstance, countablyCompactSpace, pSpace, not_weaklyLocallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10979
