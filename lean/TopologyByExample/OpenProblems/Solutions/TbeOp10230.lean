/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.RealLineIsolatedPointAtZero

/-!
# A contractible space that is neither arc connected nor pseudocompact (TBE-OP-10230)

The real line with an extra isolated point in every neighbourhood of `0`
(`TopologyByExample.RealLineIsolatedPointAtZero.Space`) is contractible, not arc connected
and not pseudocompact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10230

open TopologyByExample.RealLineIsolatedPointAtZero

/-- TBE-OP-10230 has a positive answer. -/
theorem curated100Frontier10230 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10230 :=
  haveI := RealLineIsolatedPointAtZero.contractibleSpace
  ⟨Space, inferInstance, inferInstance,
    fun h ↦ not_injectivelyPathConnectedSpace
      (@ArcConnectedSpace.injectivelyPathConnectedSpace _ _ h),
    not_pseudocompactSpace⟩


end TopologyByExample.OpenProblems.Solutions.TbeOp10230
