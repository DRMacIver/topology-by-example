/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Completion
public import Mathlib.Analysis.Normed.Module.Normalize

/-!
# Linear isometries and dense sphere orbits under completion

A surjective linear isometry extends to a surjective linear isometry
of the completions. If it is possible to move a unit vector to the
normalization of every vector in a dense set, its image in the
completion has dense orbit on the unit sphere.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open UniformSpace

namespace TopologyByExample.Banach

section

variable {𝕜 E F : Type*} [NormedField 𝕜] [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  [NormedAddCommGroup F] [NormedSpace 𝕜 F]

/-- Extend a linear isometry equivalence to the completions. -/
def completeIsometry (e : E ≃ₗᵢ[𝕜] F) : Completion E ≃ₗᵢ[𝕜] Completion F where
  __ := (e : E →L[𝕜] F).completion.toLinearMap
  invFun := (e.symm : F →L[𝕜] E).completion
  left_inv x := by
    change (e.symm : F →L[𝕜] E).completion ((e : E →L[𝕜] F).completion x) = x
    induction x using Completion.induction_on with
    | hp => apply isClosed_eq <;> fun_prop
    | ih x => simp only [ContinuousLinearMap.completion_apply_coe, LinearIsometryEquiv.coe_coe'',
        LinearIsometryEquiv.symm_apply_apply]
  right_inv y := by
    change (e : E →L[𝕜] F).completion ((e.symm : F →L[𝕜] E).completion y) = y
    induction y using Completion.induction_on with
    | hp => apply isClosed_eq <;> fun_prop
    | ih y => simp only [ContinuousLinearMap.completion_apply_coe, LinearIsometryEquiv.coe_coe'',
        LinearIsometryEquiv.apply_symm_apply]
  norm_map' x := by
    change ‖(e : E →L[𝕜] F).completion x‖ = ‖x‖
    induction x using Completion.induction_on with
    | hp => apply isClosed_eq <;> fun_prop
    | ih x => simp only [ContinuousLinearMap.completion_apply_coe, LinearIsometryEquiv.coe_coe'',
        Completion.norm_coe, LinearIsometryEquiv.norm_map]

@[simp]
theorem completeIsometry_coe (e : E ≃ₗᵢ[𝕜] F) (x : E) :
    completeIsometry e (x : Completion E) = (e x : Completion F) :=
  (e : E →L[𝕜] F).completion_apply_coe x

end

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A dense family of directions suffices for a dense orbit on the unit sphere. -/
theorem dense_orbit_of_normalize {x : E} (hx : ‖x‖ = 1) {s : Set E} (hs : Dense s)
    (h : ∀ y ∈ s, ∃ e : E ≃ₗᵢ[ℝ] E, e x = NormedSpace.normalize y) :
    Dense (Set.range fun e : E ≃ₗᵢ[ℝ] E ↦
      (⟨e x, (e.norm_map x).trans hx⟩ : {y : E // ‖y‖ = 1})) := by
  intro y
  have hy : ContinuousAt NormedSpace.normalize y.val :=
    (continuousAt_id.norm.inv₀ (by simp [y.property])).smul continuousAt_id
  have hcl := mem_closure_image hy (hs y.val)
  rw [NormedSpace.normalize_eq_self_of_norm_eq_one y.property] at hcl
  refine closure_subtype.mpr (closure_mono ?_ hcl)
  rintro _ ⟨z, hz, rfl⟩
  obtain ⟨e, he⟩ := h z hz
  exact ⟨_, ⟨e, rfl⟩, he⟩

/-- A dense family of directions gives a dense orbit also after completion. -/
theorem dense_orbit_completion_of_normalize {x : E} (hx : ‖x‖ = 1)
    {s : Set E} (hs : Dense s)
    (h : ∀ y ∈ s, ∃ e : E ≃ₗᵢ[ℝ] E, e x = NormedSpace.normalize y) :
    Dense (Set.range fun e : Completion E ≃ₗᵢ[ℝ] Completion E ↦
      (⟨e x, (e.norm_map x).trans ((Completion.norm_coe x).trans hx)⟩ :
        {y : Completion E // ‖y‖ = 1})) := by
  apply dense_orbit_of_normalize ((Completion.norm_coe x).trans hx)
    (Completion.denseRange_coe.dense_image (Completion.continuous_coe E) hs)
  rintro _ ⟨z, hz, rfl⟩
  obtain ⟨e, he⟩ := h z hz
  exact ⟨completeIsometry e, by
    rw [completeIsometry_coe, he, NormedSpace.normalize, NormedSpace.normalize,
      Completion.coe_smul, Completion.norm_coe]⟩

end TopologyByExample.Banach
