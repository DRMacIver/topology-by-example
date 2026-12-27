/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Unitary.SmallGenerators
public import TopologyByExample.Theorems.Banach.Unitary.Polish
public import TopologyByExample.Theorems.Banach.LeftInvariantMetric
public import TopologyByExample.Theorems.Banach.JointQuotient

/-!
# Polish groups as quotients of closed unitary subgroups

The limiting coefficient controls displacement in a left invariant
metric. The scheduled generators provide local density. Together these
give the quotient on a closed subgroup of a separable unitary group.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter
open scoped ComplexConjugate InnerProductSpace

namespace TopologyByExample.Banach

universe u v w z

open TopologicalSpace
open scoped Oscillation.Strong

namespace FreeStage

variable (G : Type w) [Group G] [MetricSpace G] [SeparableSpace G]
  [IsTopologicalGroup G] [IsIsometricSMul G G]

/-- Strong convergence to the identity forces convergence of targets. -/
theorem control_at_one : JointClosure.ControlsAtOne (action G) (target G) := by
  intro V hv
  obtain ⟨ε, he, hs⟩ := Metric.mem_nhds_iff.mp hv
  let v := (kernel G).vector 1
  let r := 1 - min (1 / 4) (ε / 4)
  let O := {a : (kernel G).Space ≃ₗᵢ[ℂ] (kernel G).Space | r < ‖⟪v, a v⟫_ℂ‖}
  have ho : IsOpen O := isOpen_lt continuous_const
    (continuous_const.inner (Oscillation.Strong.continuous_eval v)).norm
  have h1 : 1 ∈ O := by
    change r < ‖⟪v, v⟫_ℂ‖
    rw [inner_self_eq_norm_sq_to_K, norm_kernel]
    simpa using (show r < 1 from sub_lt_self _ (by positivity))
  refine ⟨O, ho.mem_nhds h1, fun w hw ↦ hs (Metric.mem_ball.mpr ?_)⟩
  apply (controls G w).dist_lt norm_one
  rw [← action_coeff]
  exact hw

/-- A closed unitary subgroup with quotient the given target group. -/
theorem quotient [PolishSpace G] :
    ∃ (S : Subgroup ((kernel G).Space ≃ₗᵢ[ℂ] (kernel G).Space)) (p : S →* G),
      IsClosed (S : Set ((kernel G).Space ≃ₗᵢ[ℂ] (kernel G).Space)) ∧
        Continuous p ∧ IsOpenMap p ∧ Surjective p :=
  JointClosure.quotient (action G) (target G) (control_at_one G)
    (fun _ ho ↦ local_density G ho) (target_dense G)

end FreeStage

/-- Every Polish group is a topological quotient of a closed subgroup
of the strong unitary group of a separable complex Hilbert space. -/
theorem exists_closed_unitary_quotient (G : Type w) [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [PolishSpace G] :
    ∃ (E : Type) (_ : NormedAddCommGroup E) (_ : InnerProductSpace ℂ E)
      (_ : CompleteSpace E) (_ : SeparableSpace E) (S : Subgroup (E ≃ₗᵢ[ℂ] E)) (p : S →* G),
      IsClosed (S : Set (E ≃ₗᵢ[ℂ] E)) ∧ Continuous p ∧ IsOpenMap p ∧ Surjective p := by
  obtain ⟨m, rfl, _, hi⟩ := exists_leftInvariantMetric G
  exact ⟨(FreeStage.kernel G).Space, inferInstance, inferInstance, inferInstance, inferInstance,
    FreeStage.quotient G⟩

end TopologyByExample.Banach
