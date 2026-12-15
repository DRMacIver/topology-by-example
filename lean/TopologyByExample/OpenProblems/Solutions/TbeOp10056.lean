/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.SparseSpikes

/-!
# An anticompact realcompact space that is not totally separated (TBE-OP-10056)

The reals with the initial topology of the identity and all thin spikes are realcompact, have only
finite compact sets, and are connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10056

/-- TBE-OP-10056 has a positive answer: the reals refined by thin spikes. -/
theorem curated100Frontier10056 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10056 :=
  ⟨SparseSpikes.Sp, inferInstance, SparseSpikes.anticompactSpace, SparseSpikes.realcompactSpace,
    fun _ ↦ SparseSpikes.notTotallyDisconnectedSpace inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10056
