/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpTightness
public import TopologyByExample.Theorems.OrderExtra
public import Mathlib.Topology.Connected.LocallyPathConnected
import Mathlib.Algebra.Module.TransferInstance
import Mathlib.Topology.ContinuousMap.Algebra
import TopologyByExample.Theorems.LeafBundle026

/-!
# Pointwise operations on functions into a real topological vector space

The vector space structure is pointwise and the topology is induced by the
evaluations. The target may have a non-Hausdorff topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.PointwiseFunctionSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The pointwise function space inherits a real vector space topology
from the target. -/
theorem realVectorTopology (hy : RealVectorTopologySpace Y) :
    RealVectorTopologySpace (PointwiseFunctionSpace X Y) := by
  obtain ⟨g, m, h, hc⟩ := hy.out
  let e : PointwiseFunctionSpace X Y ≃ C(X, Y) :=
    ⟨toContinuousMap, mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  let := e.addCommGroup
  let := e.addEquiv.module ℝ
  refine ⟨‹AddCommGroup (PointwiseFunctionSpace X Y)›, ‹Module ℝ (PointwiseFunctionSpace X Y)›,
    ?_, ?_⟩
  · exact {
      continuous_add := continuous_induced_rng.mpr (continuous_pi fun x ↦
        ((continuous_eval x).comp continuous_fst).add ((continuous_eval x).comp continuous_snd))
      continuous_neg := continuous_induced_rng.mpr (continuous_pi fun x ↦ (continuous_eval x).neg)
    }
  · exact ⟨continuous_induced_rng.mpr (continuous_pi fun x ↦
      continuous_fst.smul ((continuous_eval x).comp continuous_snd))⟩

/-- Functions into any real topological vector space are locally path connected
in the topology of pointwise convergence. -/
theorem locallyPathConnected_of_realVectorTopology (hy : RealVectorTopologySpace Y) :
    LocallyPathConnectedSpace (PointwiseFunctionSpace X Y) := by
  have : RealVectorTopologySpace (PointwiseFunctionSpace X Y) := realVectorTopology hy
  have : LocallyInjectivelyPathConnectedSpace (PointwiseFunctionSpace X Y) :=
    RealVectorTopologySpace.local_arc
  infer_instance

end TopologyByExample.PointwiseFunctionSpace
