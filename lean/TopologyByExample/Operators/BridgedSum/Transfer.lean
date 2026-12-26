/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.BridgedSum.Definition
public import TopologyByExample.Operators.BridgedSum.Separation
import TopologyByExample.Theorems.Connectedness
import Mathlib.Topology.Algebra.Module.LocallyConvex
import Mathlib.Analysis.Convex.Topology

/-!
# Transfer laws for a bridge with given endpoints

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.BridgeAt

open Set Topology Function

universe u v
variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
  {x₀ : X} {y₀ : Y}

theorem preconnected_iff :
    PreconnectedSpace (BridgeAt x₀ y₀) ↔ PreconnectedSpace X ∧ PreconnectedSpace Y := by
  have h : PreconnectedSpace unitInterval := inferInstance
  simp only [BridgeAt, WedgeAt.preconnectedSpace_iff, h, and_true]

theorem pathPreconnected_iff :
    PathPreconnectedSpace (BridgeAt x₀ y₀) ↔ PathPreconnectedSpace X ∧ PathPreconnectedSpace Y := by
  have : PathConnectedSpace unitInterval :=
    isPathConnected_iff_pathConnectedSpace.mp
      ((convex_Icc (0 : ℝ) 1).isPathConnected (nonempty_Icc.mpr zero_le_one))
  have h : PathPreconnectedSpace unitInterval := ⟨PathConnectedSpace.joined⟩
  simp only [BridgeAt, WedgeAt.pathPreconnectedSpace_iff, h, and_true]

theorem locallyConnected_iff :
    LocallyConnectedSpace (BridgeAt x₀ y₀) ↔ LocallyConnectedSpace X ∧ LocallyConnectedSpace Y := by
  have : LocallyPathConnectedSpace unitInterval :=
    (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have h : LocallyConnectedSpace unitInterval := inferInstance
  simp only [BridgeAt, WedgeAt.locallyConnected_iff, h, and_true]

theorem locallyPathConnected_iff :
    LocallyPathConnectedSpace (BridgeAt x₀ y₀) ↔
      LocallyPathConnectedSpace X ∧ LocallyPathConnectedSpace Y := by
  have h : LocallyPathConnectedSpace unitInterval :=
    (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  simp only [BridgeAt, WedgeAt.locallyPathConnected_iff, h, and_true]

theorem t0_iff :
    T0Space (BridgeAt x₀ y₀) ↔ T0Space X ∧ T0Space Y := by
  have h : T0Space unitInterval := inferInstance
  simp only [BridgeAt, WedgeAt.t0_iff, h, and_true]

theorem t1_iff :
    T1Space (BridgeAt x₀ y₀) ↔ T1Space X ∧ T1Space Y := by
  have h : T1Space unitInterval := inferInstance
  simp only [BridgeAt, WedgeAt.t1_iff, h, and_true]

theorem t2_iff :
    T2Space (BridgeAt x₀ y₀) ↔ T2Space X ∧ T2Space Y := by
  have h : T2Space unitInterval := inferInstance
  simp only [BridgeAt, WedgeAt.t2_iff, h, and_true]

theorem not_totallyDisconnected : ¬TotallyDisconnectedSpace (BridgeAt x₀ y₀) := by
  intro _
  have h := embedding_edge (x := x₀) (y := y₀)
  have := totallyDisconnectedSpace_of_injective h.continuous h.injective
  exact not_subsingleton unitInterval subsingleton_of_preconnected_totallyDisconnected

theorem not_totallySeparated : ¬TotallySeparatedSpace (BridgeAt x₀ y₀) :=
  fun _ ↦ not_totallyDisconnected (x₀ := x₀) (y₀ := y₀) inferInstance

theorem not_zeroDimensional : ¬ZeroDimensionalSpace (BridgeAt x₀ y₀) := by
  intro _
  have := zeroDimensionalSpace_of_isInducing
    (embedding_edge (x := x₀) (y := y₀)).isInducing
  have := indiscreteTopology_of_preconnectedSpace (X := unitInterval)
  exact not_subsingleton unitInterval (subsingleton_iff_indiscreteTopology.mpr this)

end TopologyByExample.BridgeAt
