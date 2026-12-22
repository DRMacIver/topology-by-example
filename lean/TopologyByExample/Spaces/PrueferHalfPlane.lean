/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.Sweep30Part02
import Mathlib.Topology.Algebra.Module.LocallyConvex

/-!
# The Prüfer half-plane

The space `TopologyByExample.OpenProblems.Solutions.Sweep30E1.PruferHalf` is a manifold with
boundary: the open upper half-plane together with a line for each real number, on which the lines
through that point of the axis converge. This file adds to its properties that it is locally path
connected, path connected and completely regular. The preimage of a path component of an open set in
any chart is a union of path components of the preimage of that open set.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster,
and by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.Sweep30E1.PruferHalf

instance instNonempty : Nonempty PruferHalf := ⟨chart 0 ⟨0, ⟨0, le_rfl⟩⟩⟩

/-- The Prüfer half-plane is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace PruferHalf := by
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

/-- The Prüfer half-plane is path connected. -/
theorem pathConnectedSpace : PathConnectedSpace PruferHalf := by
  have := locallyPathConnectedSpace
  have := preconnectedSpace
  have : ConnectedSpace PruferHalf := { toNonempty := inferInstance }
  exact pathConnectedSpace_iff_connectedSpace.2 inferInstance

/-- The Prüfer half-plane is completely regular. -/
theorem completelyRegularSpace : CompletelyRegularSpace PruferHalf := by
  have := t2Space
  have := weaklyLocallyCompactSpace
  have : CompletelyRegularSpace (OnePoint PruferHalf) := inferInstance
  exact OnePoint.isOpenEmbedding_coe.isInducing.completelyRegularSpace

end TopologyByExample.OpenProblems.Solutions.Sweep30E1.PruferHalf
