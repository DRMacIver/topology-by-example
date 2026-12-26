/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Operator.LinearIsometry
public import Mathlib.Topology.Algebra.Group.Defs

/-!
# The strong operator topology on the group of linear isometries

Use `open scoped TopologyByExample.Banach.Oscillation.Strong` for pointwise
convergence on the group of surjective linear isometries.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Oscillation.Strong

variable {𝕜 E : Type*} [Semiring 𝕜]
  [NormedAddCommGroup E] [Module 𝕜 E]

/-- The topology of pointwise convergence on linear isometries. -/
scoped instance pointwiseTopology : TopologicalSpace (E ≃ₗᵢ[𝕜] E) :=
  TopologicalSpace.induced (fun g ↦ (⇑g : E → E)) inferInstance

theorem evaluation_embedding :
    IsEmbedding (fun g : E ≃ₗᵢ[𝕜] E ↦ (⇑g : E → E)) :=
  ⟨⟨rfl⟩, fun _ _ h ↦ DFunLike.ext _ _ (congrFun h)⟩

scoped instance : T2Space (E ≃ₗᵢ[𝕜] E) := evaluation_embedding.t2Space

theorem continuous_iff {X : Type*} [TopologicalSpace X] {g : X → E ≃ₗᵢ[𝕜] E} :
    Continuous g ↔ ∀ v : E, Continuous fun x ↦ g x v :=
  continuous_induced_rng.trans continuous_pi_iff

theorem continuous_eval (v : E) : Continuous fun g : E ≃ₗᵢ[𝕜] E ↦ g v :=
  continuous_iff.mp continuous_id v

theorem continuous_apply_of_continuous {X : Type*} [TopologicalSpace X]
    {g : X → E ≃ₗᵢ[𝕜] E} {v : X → E} (hg : Continuous g) (hv : Continuous v) :
    Continuous fun x ↦ g x (v x) := by
  refine continuous_iff_continuousAt.mpr fun x ↦ Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  filter_upwards [Metric.tendsto_nhds.mp (hv.tendsto x) _ (half_pos hε),
    Metric.tendsto_nhds.mp ((continuous_iff.mp hg (v x)).tendsto x) _ (half_pos hε)]
    with y hy hy'
  refine (dist_triangle _ (g y (v x)) _).trans_lt ?_
  rw [(g y).isometry.dist_eq]
  exact (add_lt_add hy hy').trans_eq (add_halves _)

scoped instance : IsTopologicalGroup (E ≃ₗᵢ[𝕜] E) where
  continuous_mul := continuous_iff.mpr fun v ↦
    continuous_apply_of_continuous (X := (E ≃ₗᵢ[𝕜] E) × (E ≃ₗᵢ[𝕜] E))
      (g := Prod.fst) (v := fun p ↦ p.2 v)
      continuous_fst ((continuous_eval v).comp continuous_snd)
  continuous_inv := by
    refine continuous_iff.mpr fun v ↦ continuous_iff_continuousAt.mpr fun g ↦
      Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
    filter_upwards [Metric.tendsto_nhds.mp
      ((continuous_eval (𝕜 := 𝕜) (g.symm v)).tendsto g) ε hε] with f hf
    change dist (f.symm v) (g.symm v) < ε
    rw [← f.isometry.dist_eq, f.apply_symm_apply, dist_comm]
    rwa [g.apply_symm_apply] at hf

end TopologyByExample.Banach.Oscillation.Strong
