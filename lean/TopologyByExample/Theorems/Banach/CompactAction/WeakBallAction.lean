/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.CompactAction.CollapseAction
public import TopologyByExample.Theorems.Banach.CompactAction.DualAction
public import TopologyByExample.Theorems.Banach.Reflexivity.WeakMetrizable
import TopologyByExample.Theorems.Banach.CompactAction.CoordinateConvergence
import TopologyByExample.Theorems.Banach.Reflexivity.Hilbert

/-!
# The weak Hilbert ball as a compact group space

The discrete orthogonal group acts on the weakly compact unit ball of a
real Hilbert space. The Riesz map realizes the action on the dual ball
with its weak-star topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Topology TopologicalSpace Set Metric NormedSpace
open scoped InnerProductSpace

namespace TopologyByExample.Banach

/-- The closed unit ball with the topology inherited from the weak topology. -/
abbrev WeakUnitBall (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] :=
  ↥(toWeakSpace ℝ E '' closedBall (0 : E) 1)

namespace WeakUnitBall

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The underlying vector. -/
def vec (z : WeakUnitBall E) : E := (toWeakSpace ℝ E).symm z.val

/-- A bounded vector regarded as a point of the ball. -/
def point (x : E) (hx : ‖x‖ ≤ 1) : WeakUnitBall E :=
  ⟨toWeakSpace ℝ E x, mem_image_of_mem _ (mem_closedBall_zero_iff.mpr hx)⟩

/-- Norm bound for vectors in the weak ball. -/
theorem norm_vec_le (z : WeakUnitBall E) : ‖vec z‖ ≤ 1 := by
  obtain ⟨v, hv, he⟩ := z.property
  unfold vec
  rw [← he, LinearEquiv.symm_apply_apply]
  exact mem_closedBall_zero_iff.mp hv

/-- Smaller closed balls are weakly closed. -/
theorem isClosed_norm_le (r : ℝ) : IsClosed {z : WeakUnitBall E | ‖vec z‖ ≤ r} := by
  have he : {z : WeakUnitBall E | ‖vec z‖ ≤ r} =
      Subtype.val ⁻¹' (toWeakSpace ℝ E '' closedBall (0 : E) r) := by
    ext z
    change ‖vec z‖ ≤ r ↔ toWeakSpace ℝ E (vec z) ∈ toWeakSpace ℝ E '' closedBall 0 r
    rw [(toWeakSpace ℝ E).injective.mem_set_image, mem_closedBall_zero_iff]
  rw [he]
  exact (isClosed_weak_image isClosed_closedBall
    (convex_closedBall _ _)).preimage continuous_subtypeVal

/-- The action on the ball by orthogonal operators. -/
def act (g : E ≃ₗᵢ[ℝ] E) (z : WeakUnitBall E) : WeakUnitBall E :=
  point (g (vec z)) ((g.norm_map _).trans_le (norm_vec_le z))

/-- The action of the discrete isometry group is jointly continuous. -/
theorem isContinuousAction [TopologicalSpace (E ≃ₗᵢ[ℝ] E)] [DiscreteTopology (E ≃ₗᵢ[ℝ] E)] :
    IsContinuousAction (act (E := E)) := by
  refine ⟨continuous_prod_of_discrete_left.mpr fun g ↦ ?_, fun z ↦ rfl, fun _ _ _ ↦ rfl⟩
  exact ((WeakSpace.map g.toContinuousLinearEquiv.toContinuousLinearMap).continuous.comp
    continuous_subtypeVal).subtype_mk _

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H]

/-- The Hilbert ball is weakly compact. -/
theorem compactSpace : CompactSpace (WeakUnitBall H) :=
  isCompact_iff_compactSpace.mp ((isReflexive_hilbert H).isCompact_weak_closedBall _ _)

/-- On a separable Hilbert ball the weak topology is metrizable. -/
theorem metrizableSpace [SeparableSpace H] : MetrizableSpace (WeakUnitBall H) :=
  metrizableSpace_of_isCompact_weak_of_isSeparable
    ((isReflexive_hilbert H).isCompact_weak_closedBall _ _) (isSeparable_univ_iff.mpr
      (inferInstance : SeparableSpace H) |>.mono (subset_univ _))

/-- The Riesz embedding is a weak-star model of the action on the ball. -/
theorem exists_model [TopologicalSpace (H ≃ₗᵢ[ℝ] H)] [DiscreteTopology (H ≃ₗᵢ[ℝ] H)] :
    ∃ (π : StrongLinearAction (H ≃ₗᵢ[ℝ] H) H) (α : WeakUnitBall H → StrongDual ℝ H),
      IsWeakStarModel act π α := by
  let π : StrongLinearAction (H ≃ₗᵢ[ℝ] H) H :=
    { act g := g.toLinearIsometry
      one_act _ := rfl
      mul_act _ _ _ := rfl
      continuous_act _ := continuous_of_discreteTopology }
  let α (z : WeakUnitBall H) := InnerProductSpace.toDual ℝ H (vec z)
  refine ⟨π, α, ?_, ?_, ⟨1, ?_⟩, ?_⟩
  · intro v
    have hc : Continuous fun z : WeakUnitBall H ↦ WeakSpace.pairing ℝ H z.val
        (innerSL ℝ v) := by fun_prop
    exact hc.congr fun z ↦ real_inner_comm _ _
  · intro x y h
    exact Subtype.ext ((toWeakSpace ℝ H).symm.injective
      ((InnerProductSpace.toDual ℝ H).injective h))
  · intro z
    exact ((InnerProductSpace.toDual ℝ H).norm_map _).trans_le (norm_vec_le _)
  · intro g z v
    change ⟪g (vec z), v⟫_ℝ = ⟪vec z, g.symm v⟫_ℝ
    simpa only [g.apply_symm_apply] using g.inner_map_map (vec z) (g.symm v)

/-- Inner products suffice to test convergence on the weak Hilbert ball. -/
theorem tendsto_of_inner {I : Type*} {l : Filter I} {z : I → WeakUnitBall H}
    {w : WeakUnitBall H}
    (h : ∀ v, Tendsto (fun i ↦ ⟪v, vec (z i)⟫_ℝ) l (𝓝 ⟪v, vec w⟫_ℝ)) :
    Tendsto z l (𝓝 w) := by
  rw [IsEmbedding.subtypeVal.tendsto_nhds_iff]
  exact (isReflexive_hilbert H).tendsto_weak_of_separating (innerSL ℝ)
    (fun _ _ hh ↦ ext_inner_left ℝ hh) (fun i ↦ norm_vec_le (z i)) (y := vec w) h

end WeakUnitBall

end TopologyByExample.Banach
