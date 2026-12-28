/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Universal.InvariantMetric
public import Mathlib.Topology.MetricSpace.IsometricSMul

/-!
# A bounded compatible left invariant metric

Pull a right invariant metric back along inversion, preserving
the topological space structure definitionally.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter

namespace TopologyByExample.Banach

universe u v w z

open TopologicalSpace

/-- A bounded left invariant version of Birkhoff–Kakutani. -/
theorem exists_leftInvariantMetric (G : Type*) [Group G] [τ : TopologicalSpace G]
    [IsTopologicalGroup G] [T0Space G] [FirstCountableTopology G] :
    ∃ m : MetricSpace G, m.toUniformSpace.toTopologicalSpace = τ ∧
      (letI := m
       (∀ x y : G, dist x y ≤ 1) ∧ IsIsometricSMul G G) := by
  obtain ⟨m, rfl, hb, hd⟩ := exists_rightInvariantMetric G
  have hr (g x y : G) : dist (g * x)⁻¹ (g * y)⁻¹ = dist x⁻¹ y⁻¹ := by
    rw [mul_inv_rev, mul_inv_rev, hd]
  let m' := (Homeomorph.inv G).isEmbedding.comapMetricSpace _
  refine ⟨m', rfl, fun x y ↦ hb x⁻¹ y⁻¹, ⟨fun g ↦ Isometry.of_dist_eq fun x y ↦ ?_⟩⟩
  exact hr g x y

end TopologyByExample.Banach
