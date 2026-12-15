/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Theorems.RationalCone

/-!
# A meagre perfectly normal space with a dispersion point (TBE-OP-8267)

The rational cone over the Knaster–Kuratowski fan (`TopologyByExample.RationalCone.Cone`) is
connected, has a dispersion point, is metrizable and is meagre in itself.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8267

/-- The apex of the Knaster–Kuratowski fan is not isolated. -/
theorem neBot_apex : (𝓝[≠] KnasterKuratowski.apexPt).NeBot := by
  rw [← mem_closure_iff_nhdsWithin_neBot, ← KnasterKuratowski.range_toFan]
  exact KnasterKuratowski.denseRange_toFan _

/-- TBE-OP-8267 holds: the rational cone over the Knaster–Kuratowski fan. -/
theorem curated100Frontier8267 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8267 := by
  have := KnasterKuratowskiFan.preconnectedSpace
  have := neBot_apex
  refine ⟨RationalCone.Cone KnasterKuratowski.apexPt, inferInstance,
    { toPreconnectedSpace := RationalCone.preconnectedSpace _
      exists_point := ⟨RationalCone.vertex _,
          RationalCone.isTotallyDisconnected_compl_vertex _
        KnasterKuratowski.isTotallyDisconnected_compl_apexPt⟩ },
    inferInstance, fun h => h (RationalCone.isMeagre_univ _)⟩


end TopologyByExample.OpenProblems.Solutions.TbeOp8267
