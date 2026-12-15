/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.RationalSlopeErdos

/-!
# TBE-OP-9491

TBE-OP-9491: there is a realcompact space with a dispersion point that is meagre in itself. The
proof uses `TopologyByExample.Spaces.RationalSlopeErdos`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9491

open TopologyByExample.RationalSlopeErdos

/-- TBE-OP-9491: there is a realcompact space with a dispersion point that is meagre in itself. -/
theorem curated100Frontier9491 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9491 :=
  ⟨Space, inferInstance, hasDispersionPoint, realcompactSpace, fun h ↦ h isMeagre_univ⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9491
