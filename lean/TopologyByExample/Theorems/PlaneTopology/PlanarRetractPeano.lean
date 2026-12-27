/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.PlanarRetractNeighbourhood
public import Mathlib.Topology.MetricSpace.Basic
import TopologyByExample.Theorems.HahnMazurkiewicz
import Mathlib.Topology.Order.ProjIcc
import Mathlib.Analysis.Normed.Module.Convex

/-!
# Small Peano neighbourhoods

Every point of a compact locally connected metric space has a basis of
compact connected locally connected neighbourhoods. The space may be
disconnected. Apply the Hahn–Mazurkiewicz theorem to the open component
containing the point and transfer closed interval neighbourhoods to the
image.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Metric Set Topology

namespace TopologyByExample

/-- Compact locally connected metric spaces have a neighbourhood basis
of Peano continua at every point. -/
theorem exists_compact_connected_locallyConnected_nhds {X : Type*}
    [MetricSpace X] [CompactSpace X] [LocallyConnectedSpace X] {x : X}
    {U : Set X} (hu : U ∈ 𝓝 x) :
    ∃ V ∈ 𝓝 x, V ⊆ U ∧ IsCompact V ∧ IsConnected V ∧ LocallyConnectedSpace V := by
  have : CompactSpace (connectedComponent x) :=
    isCompact_iff_compactSpace.mp isClosed_connectedComponent.isCompact
  have : ConnectedSpace (connectedComponent x) :=
    isConnected_iff_connectedSpace.mp isConnected_connectedComponent
  have : LocallyConnectedSpace (connectedComponent x) :=
    isOpen_connectedComponent.locallyConnectedSpace
  obtain ⟨g, hg⟩ := Peano.exists_interval_surjection (X := connectedComponent x)
  let f : ℝ → X := Subtype.val ∘ g ∘ projIcc 0 1 zero_le_one
  have hf : Continuous f :=
    continuous_subtypeVal.comp (g.continuous.comp continuous_projIcc)
  have hx : f '' Icc 0 1 ∈ 𝓝 x := by
    refine mem_of_superset (isOpen_connectedComponent.mem_nhds mem_connectedComponent) ?_
    intro y hy
    obtain ⟨t, ht⟩ := hg ⟨y, hy⟩
    exact ⟨t, t.property, congrArg Subtype.val
      ((congrArg g (projIcc_val zero_le_one t)).trans ht)⟩
  refine exists_compact_connected_nhds_of_image_mem_nhds hf isCompact_Icc hx ?_ hu
  intro t _ _ W hw
  obtain ⟨r, hr, hsub⟩ := nhds_basis_closedBall.mem_iff.mp hw
  have := (convex_closedBall t r).locallyPathConnectedSpace
  exact ⟨_, closedBall_mem_nhds _ hr, hsub, isCompact_closedBall _ _,
    (convex_closedBall t r).isConnected ⟨t, mem_closedBall_self hr.le⟩, inferInstance⟩

end TopologyByExample
