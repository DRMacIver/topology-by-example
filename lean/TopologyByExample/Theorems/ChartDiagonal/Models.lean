/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiCharts
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Analysis.Convex.PathConnected
import all TopologyByExample.Theorems.EuclideanCharts

/-!
# Local connectedness of half-space models

Connected neighbourhoods in the model transport back through a
chart. No Hausdorff or countability condition on the space is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDiagonal

open LocalModels

variable {X M : Type*} [TopologicalSpace X] [TopologicalSpace M]

private theorem connected_chart [LocallyConnectedSpace M] {x : X}
    (h : LocalModels.At x M) {U : Set X} (hu : U ∈ 𝓝 x) :
    ∃ V ∈ 𝓝 x, IsPreconnected V ∧ V ⊆ U := by
  obtain ⟨e, hx⟩ := h
  have hm := e.image_mem_nhds hx (inter_mem hu (e.open_source.mem_nhds hx))
  obtain ⟨W, hw, hp, hs⟩ := locallyConnectedSpace_iff_connected_subsets.mp
    inferInstance _ _ hm
  have ht : W ⊆ e.target := fun _ hy ↦ by
    obtain ⟨z, hz, rfl⟩ := hs hy
    exact e.map_source hz.2
  refine ⟨e.symm '' W, ?_, hp.image _ (e.continuousOn_symm.mono ht), ?_⟩
  · simpa only [e.left_inv hx] using e.symm.image_mem_nhds (e.map_source hx) hw
  rintro _ ⟨y, hy, rfl⟩
  obtain ⟨z, hz, rfl⟩ := hs hy
  rw [e.left_inv hz.2]
  exact hz.1

/-- All dimensions and both boundary cases are allowed. -/
theorem connected_models (h : Variable true X) : LocallyConnectedSpace X := by
  have : LocallyPathConnectedSpace (Ici (0 : ℝ)) := (convex_Ici (0 : ℝ)).locallyPathConnectedSpace
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  intro x U hu
  obtain ⟨n, hn⟩ := h.out x
  cases n <;> simp only [ModelAt, ↓reduceIte] at hn <;> exact connected_chart hn hu

end TopologyByExample.ChartDiagonal
