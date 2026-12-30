/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.OpenProblems.Resolved.AnticompactQuotient
import TopologyByExample.OpenProblems.Resolved.ClopenDispersionTree
import TopologyByExample.Spaces.ColourGraph.CoverValues
import TopologyByExample.Theorems.EngelkingIntegration

/-!
# Fully normal anticompact spaces without a countable dispersion set

The dense colour graph is hereditarily paracompact, Hausdorff and
anticompact, but not zero-dimensional. The known equivalences turn it
into a space with no countable dispersion set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.DenseColourGraph

open FrontierMined

/-- The dense colour graph is anticompact and fully normal but not zero-dimensional. -/
public theorem op9178 : Curated100Frontier9178 := by
  have : AnticompactSpace ColourGraph.Base := anticompactSpace_of_pSpace_of_t1Space
  have : CompletelyNormalSpace ColourGraph.Space := ColourGraph.completely_normal
  have : ParacompactSpace ColourGraph.Space :=
    ColourGraph.graph.paracompact ColourGraph.base_clopen ColourGraph.binary_code.some
  refine ⟨ColourGraph.Space, inferInstance, ⟨fun K hk ↦ ?_⟩,
    ⟨fullyT4Space_of_normalSpace_of_paracompactSpace, inferInstance⟩,
    ColourGraph.not_zero_dimensional⟩
  exact (AnticompactSpace.finite_of_isCompact _
    (hk.image ColourGraph.graph.continuous_base)).of_finite_image
      ColourGraph.graph.injective.injOn

/-- In ZFC there is an anticompact fully normal space without a countable dispersion set. -/
public theorem op8942 : Curated100Frontier8942 :=
  op9177_iff_op8942.mp (op9178_iff_op9177.mp op9178)

end TopologyByExample.OpenProblems.Resolved.DenseColourGraph
