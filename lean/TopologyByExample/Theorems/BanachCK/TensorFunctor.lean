/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.TensorOperator

/-!
# Linearity and functoriality of vectorization

The passage from scalar to Banach-valued function spaces acts linearly
and isometrically on operators when the coefficient space is nontrivial.
It preserves identity and composition, and consequently lifts isomorphisms
and complemented embeddings.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK.C0

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
  (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-- Vectorization is a bounded linear map of operator spaces. -/
def vectorizeCLM : (C₀(X, ℝ) →L[ℝ] C₀(Y, ℝ)) →L[ℝ] (C₀(X, E) →L[ℝ] C₀(Y, E)) :=
  LinearMap.mkContinuous
    { toFun := vectorize E
      map_add' S T := by
        refine ContinuousLinearMap.ext fun f ↦ ext_postcompose fun u ↦ ?_
        rw [add_apply, map_add, postcompose_vectorize,
          postcompose_vectorize, postcompose_vectorize, add_apply]
      map_smul' c T := by
        refine ContinuousLinearMap.ext fun f ↦ ext_postcompose fun u ↦ ?_
        rw [smul_apply, map_smul, postcompose_vectorize,
          postcompose_vectorize, smul_apply]
        rfl }
    1 fun T ↦ by rw [one_mul]; exact norm_vectorize_le E T

/-- Evaluation of the linear map of operators. -/
@[simp] theorem vectorizeCLM_apply (T : C₀(X, ℝ) →L[ℝ] C₀(Y, ℝ)) :
    vectorizeCLM E T = vectorize E T := rfl

/-- The linear map is an isometric embedding for a nonzero Banach coefficient space. -/
def vectorizeIsometry [Nontrivial E] :
    (C₀(X, ℝ) →L[ℝ] C₀(Y, ℝ)) →ₗᵢ[ℝ] (C₀(X, E) →L[ℝ] C₀(Y, E)) :=
  ⟨(vectorizeCLM E).toLinearMap, fun T ↦ norm_vectorize E T⟩

/-- The identity vectorizes to the identity. -/
@[simp] theorem vectorize_id :
    vectorize E (ContinuousLinearMap.id ℝ C₀(X, ℝ)) = ContinuousLinearMap.id ℝ C₀(X, E) := by
  refine ContinuousLinearMap.ext fun f ↦ ext_postcompose fun u ↦ ?_
  rw [postcompose_vectorize]
  rfl

/-- Composition of operators commutes with vectorization. -/
theorem vectorize_comp (S : C₀(Y, ℝ) →L[ℝ] C₀(Z, ℝ)) (T : C₀(X, ℝ) →L[ℝ] C₀(Y, ℝ)) :
    vectorize E (S.comp T) = (vectorize E S).comp (vectorize E T) := by
  refine ContinuousLinearMap.ext fun f ↦ ext_postcompose fun u ↦ ?_
  rw [ContinuousLinearMap.comp_apply, postcompose_vectorize, postcompose_vectorize,
    postcompose_vectorize, ContinuousLinearMap.comp_apply]

/-- A scalar isomorphism gives an isomorphism for every Banach coefficient space. -/
def vectorizeEquiv (e : C₀(X, ℝ) ≃L[ℝ] C₀(Y, ℝ)) : C₀(X, E) ≃L[ℝ] C₀(Y, E) :=
  ContinuousLinearEquiv.ofContinuousLinearMap
    (vectorize E e.toContinuousLinearMap) (vectorize E e.symm.toContinuousLinearMap)
    (by rw [← vectorize_comp, ContinuousLinearEquiv.coe_comp_coe_symm, vectorize_id])
    (by rw [← vectorize_comp, ContinuousLinearEquiv.coe_symm_comp_coe, vectorize_id])

/-- A complemented scalar embedding lifts with the same bounds on both operators. -/
def vectorizeComplementedEmbedding (c : ComplementedEmbedding ℝ C₀(X, ℝ) C₀(Y, ℝ)) :
    ComplementedEmbedding ℝ C₀(X, E) C₀(Y, E) where
  embed := vectorize E c.embed
  proj := vectorize E c.proj
  proj_comp_embed := by rw [← vectorize_comp, c.proj_comp_embed, vectorize_id]

end TopologyByExample.BanachCK.C0
