/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.ProjectionEdge
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.PathToArc

/-!
# Arc connected rigid spaces without a regular open base

Allow one corner of the rigid square to avoid the rest of an edge.
The refinement preserves Hausdorffness, connectedness and local path
connectedness, so paths can be replaced by embedded arcs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions

open IndependentProjection.Edge

/-- TBE-OP-11122. At the exceptional corner use the radial paths in the square. -/
theorem projectionEdgeLocal : FrontierMined.Curated100Frontier11122 := by
  have := IndependentProjection.Edge.locallyPathConnected
  exact ⟨Refined, inferInstance,
    locallyArcConnectedSpace_iff_locallyInjectivelyPathConnectedSpace.mpr
      locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected, rigid, not_semiregular⟩

/-- TBE-OP-11231. The punctured square stays connected and dense. -/
theorem projectionEdgeGlobal : FrontierMined.Curated100Frontier11231 := by
  have := IndependentProjection.Edge.locallyPathConnected
  have := IndependentProjection.Edge.connected
  have : PathConnectedSpace Refined := PathConnectedSpace.of_locallyPathConnectedSpace
  exact ⟨Refined, inferInstance, arcConnectedSpace_iff_injectivelyPathConnectedSpace.mpr
    injectivelyPathConnectedSpace_of_t2_pathPreconnected, rigid, not_semiregular⟩

end TopologyByExample.OpenProblems.Solutions
