/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Unitary.Pointwise

/-!
# Limits of surjective isometries and their inverses

A strong limit preserves addition, scalar multiplication and norms.
If the inverses converge strongly too, the two limits are inverse.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter

namespace TopologyByExample.Banach.Oscillation.Strong

universe u v w z

open TopologicalSpace

variable {𝕜 : Type u} [NormedField 𝕜] {E : Type v} [NormedAddCommGroup E]
  [NormedSpace 𝕜 E] {ι : Type w}

variable {g : ℕ → E ≃ₗᵢ[𝕜] E} {f h : E → E}

/-- The pointwise limit is a linear isometry, possibly into a proper subspace. -/
def limitIsometry (g : ℕ → E ≃ₗᵢ[𝕜] E) (f : E → E)
    (hf : ∀ x, Tendsto (fun i ↦ g i x) atTop (𝓝 (f x))) : E →ₗᵢ[𝕜] E where
  toFun := f
  map_add' x y := tendsto_nhds_unique (hf (x + y)) (by
    simpa only [map_add] using (hf x).add (hf y))
  map_smul' c x := tendsto_nhds_unique (hf (c • x)) (by
    simpa only [map_smul, RingHom.id_apply] using (hf x).const_smul c)
  norm_map' x := tendsto_nhds_unique (hf x).norm (by
    simp only [LinearIsometryEquiv.norm_map]
    exact tendsto_const_nhds)

/-- Convergence in both directions suffices for convergence in the group. -/
theorem exists_limit (hf : ∀ x, Tendsto (fun i ↦ g i x) atTop (𝓝 (f x)))
    (hh : ∀ x, Tendsto (fun i ↦ (g i).symm x) atTop (𝓝 (h x))) :
    ∃ a, Tendsto g atTop (𝓝 a) := by
  have hs : Surjective (limitIsometry g f hf) := by
    intro x
    refine ⟨h x, tendsto_nhds_unique (hf (h x)) (Metric.tendsto_nhds.mpr ?_)⟩
    intro ε he
    filter_upwards [Metric.tendsto_nhds.mp (hh x) ε he] with i hi
    rw [← (g i).isometry.dist_eq, (g i).apply_symm_apply, dist_comm] at hi
    exact hi
  exact ⟨LinearIsometryEquiv.ofSurjective _ hs, tendsto_iff.mpr hf⟩

theorem exists_limit_of_dense [CompleteSpace E] {s : Set E} (hs : Dense s)
    (h₁ : ∀ x ∈ s, CauchySeq fun i ↦ g i x)
    (h₂ : ∀ x ∈ s, CauchySeq fun i ↦ (g i).symm x) :
    ∃ a, Tendsto g atTop (𝓝 a) := by
  choose f hf using fun x ↦ cauchySeq_tendsto_of_complete (cauchySeq_of_dense hs h₁ x)
  choose h hh using fun x ↦ cauchySeq_tendsto_of_complete
    (cauchySeq_of_dense (g := fun i ↦ (g i).symm) hs h₂ x)
  exact exists_limit hf hh

end TopologyByExample.Banach.Oscillation.Strong
