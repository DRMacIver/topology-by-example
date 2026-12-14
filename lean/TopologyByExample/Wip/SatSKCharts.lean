/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.LocallyConnected
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts

/-!
# Locally 1-Euclidean spaces are locally connected

A space in which every point has a chart onto an open subset of the real line is locally connected:
the images of small intervals under the inverse of a chart form a base of connected neighbourhoods.

## Main statements

* `TopologyByExample.locallyConnectedSpace_of_charts`: a locally 1-Euclidean space is locally
  connected.

## Tags

locally Euclidean, locally connected

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A locally 1-Euclidean space is locally connected. -/
theorem locallyConnectedSpace_of_charts [LocalModels.Charts X ℝ] : LocallyConnectedSpace X := by
  choose e he using fun x : X ↦
    (LocalModels.Charts.out (X := X) (M := ℝ) x : ∃ e : OpenPartialHomeomorph X ℝ, x ∈ e.source)
  refine locallyConnectedSpace_of_connected_bases
    (fun x s ↦ (e x).symm '' s)
    (fun x (s : Set ℝ) ↦ (IsOpen s ∧ e x x ∈ s ∧ IsConnected s) ∧ s ⊆ (e x).target)
    (fun x ↦ ?_) fun x s hs ↦ ?_
  · have hy : e x x ∈ (e x).target := (e x).map_source (he x)
    have hb := ((LocallyConnectedSpace.open_connected_basis (e x x)).restrict_subset
      ((e x).open_target.mem_nhds hy)).map (e x).symm
    rwa [(e x).symm.map_nhds_eq hy, (e x).left_inv (he x)] at hb
  · exact hs.1.2.2.isPreconnected.image _ ((e x).continuousOn_symm.mono hs.2)

end TopologyByExample
