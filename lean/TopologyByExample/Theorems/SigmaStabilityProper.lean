/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Maps.Proper.Basic

/-!
# Proper maps over Lindelöf spaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SigmaStability

variable {F M Z : Type} [TopologicalSpace F] [TopologicalSpace M] [TopologicalSpace Z]
  {p : F → M}

/-- Countably complete filters push forward to countably complete filters,
so the cluster point characterization of proper maps applies. -/
theorem lindelof_of_proper [LindelofSpace M] (hp : IsProperMap p) : LindelofSpace F := by
  refine isLindelof_univ_iff.mp ?_
  intro l _ _ _
  obtain ⟨m, hm⟩ := cluster_point_of_Lindelof (Filter.map p l)
  obtain ⟨x, -, hx⟩ := hp.clusterPt_of_mapClusterPt hm
  exact ⟨x, mem_univ _, hx⟩

/-- Adding a continuous coordinate in a Hausdorff space preserves properness. -/
theorem paired [T2Space Z] (hp : IsProperMap p) {g : F → Z} (hg : Continuous g) :
    IsProperMap (fun x ↦ (p x, g x)) := by
  refine isProperMap_iff_ultrafilter.mpr ⟨hp.continuous.prodMk hg, ?_⟩
  intro l y h
  obtain ⟨x, hx, hx'⟩ := hp.ultrafilter_le_nhds_of_tendsto ((continuous_fst.tendsto y).comp h)
  exact ⟨x, Prod.ext hx (tendsto_nhds_unique ((hg.tendsto x).mono_left hx')
    ((continuous_snd.tendsto y).comp h)), hx'⟩

end TopologyByExample.SigmaStability
