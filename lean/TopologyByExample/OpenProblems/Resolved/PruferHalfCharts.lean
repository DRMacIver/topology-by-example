/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Theorems.Consolidated.Sweep30Part02

/-!
# Local path connectedness of the Prüfer half-plane

The preimage of a path component of an open set in any chart is a union
of path components of the preimage of that open set.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open TopologyByExample.OpenProblems.Solutions.Sweep30E1

namespace TopologyByExample.OpenProblems.Resolved.PruferHalfCharts

private theorem locallyPathConnected : LocallyPathConnectedSpace PruferHalf := by
  have : LocallyPathConnectedSpace (Set.Ici (0 : ℝ)) :=
    Convex.locallyPathConnectedSpace _ (convex_Ici _)
  refine locallyPathConnectedSpace_iff_isOpen_pathComponentIn.mpr fun x U ho a ↦ ?_
  have hc : Continuous (PruferHalf.chart a) := continuous_def.mpr fun _ h ↦ h a
  refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
  have hxy : JoinedIn U x (PruferHalf.chart a y) := hy
  have hm : y ∈ PruferHalf.chart a ⁻¹' U := hxy.target_mem
  refine Filter.mem_of_superset
    ((ho.preimage hc).pathComponentIn y |>.mem_nhds (mem_pathComponentIn_self hm)) ?_
  intro z hz
  have hyz : JoinedIn (PruferHalf.chart a ⁻¹' U) y z := hz
  exact hxy.trans ((hyz.map hc.continuousOn).mono (Set.image_preimage_subset _ _))

/-- TBE-OP-11703. The Prüfer half-plane is locally path connected and nonnormal. -/
public theorem halfPlane : FrontierMined.GeneralObstructionRowMUA11703 :=
  ⟨PruferHalf, inferInstance, PruferHalf.regularSpace, PruferHalf.not_normalSpace,
    locallyPathConnected, PruferHalf.firstCountableTopology, PruferHalf.weaklyLocallyCompactSpace⟩

end TopologyByExample.OpenProblems.Resolved.PruferHalfCharts
