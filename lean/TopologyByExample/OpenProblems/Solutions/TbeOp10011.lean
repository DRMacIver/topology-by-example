/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.CocompactRationals

/-!
# A compact homogeneous space that is not locally compact (TBE-OP-10011)

The rationals with the cocompact topology (`TopologyByExample.CocompactRationals`) are
compact, homogeneous and locally relatively compact, and not locally compact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10011

/-- `TBE-OP-10011`: there is a compact homogeneous space that is not locally compact. -/
theorem curated100Frontier10011 : OpenProblems.FrontierMined.Curated100Frontier10011 :=
  ⟨CocompactRationals, inferInstance, inferInstance, CocompactRationals.homogeneousSpace,
    CocompactRationals.not_locallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10011
