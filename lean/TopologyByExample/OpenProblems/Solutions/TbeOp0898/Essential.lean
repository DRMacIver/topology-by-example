/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0898.Square
public import TopologyByExample.OpenProblems.Solutions.TbeOp1153.Criterion

/-!
# A minimal dense subgroup is essential

`essential_of_minimal`: a minimal dense subgroup `G` of a Hausdorff topological group `K` meets
every nontrivial closed normal subgroup `N` of `K`. This is the special case, for the inclusion
of `G`, of `TbeOp1153.not_isMinimalGroup_of_closedSubgroup` (if `N` met `G` only in `1`, the
quotient map would induce a strictly coarser Hausdorff group topology on `G`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0898

/-- A minimal dense subgroup of a Hausdorff topological group meets every nontrivial
closed normal subgroup. -/
theorem essential_of_minimal {K : Type} [Group K] [TopologicalSpace K] [IsTopologicalGroup K]
    [T2Space K] (G : Subgroup K) (hd : Dense (G : Set K)) (minimal : IsMinimalGroup G) :
    Essential G := by
  intro N normal closed nontriv
  by_contra! fail
  exact TbeOp1153.not_isMinimalGroup_of_closedSubgroup G.subtype continuous_subtypeVal
    (by simpa [DenseRange] using hd) N closed nontriv
    (fun d hd => Subtype.ext (fail _ hd d.property)) minimal

end TopologyByExample.OpenProblems.Solutions.TbeOp0898
