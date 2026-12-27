/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.VectorBounds
public import Mathlib.Analysis.Normed.Operator.NormedSpace

/-!
# The dual of C(K,E) on a scattered compactum

For a compact Hausdorff scattered space K and a real normed space E, the
dual of C(K,E) is linearly isometric to the ℓ₁ sum of copies of the dual
of E indexed by K. The inverse map evaluates each function against the
corresponding family of bounded linear functionals and sums the results.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.BanachCK

variable {K E : Type*} [NormedAddCommGroup E]

/-- An element of ℓ₁ has summable norms. -/
theorem summable_norm_l1 (w : lp (fun _ : K ↦ E) 1) : Summable fun x ↦ ‖w x‖ := by
  simpa using (lp.memℓp w).summable (by simp)

/-- The ℓ₁ norm is the sum of the coordinate norms. -/
theorem norm_l1 (w : lp (fun _ : K ↦ E) 1) : ‖w‖ = ∑' x, ‖w x‖ := by
  simpa using lp.norm_eq_tsum_rpow (by simp) w

variable [TopologicalSpace K] [CompactSpace K] [NormedSpace ℝ E]
  (w : lp (fun _ : K ↦ (E →L[ℝ] ℝ)) 1)

/-- Absolute convergence of the weighted evaluation formula. -/
theorem summable_norm_vector_eval (f : C(K, E)) : Summable fun x ↦ ‖w x (f x)‖ :=
  ((summable_norm_l1 w).mul_right ‖f‖).of_nonneg_of_le (fun _ ↦ norm_nonneg _)
    (fun x ↦ (w x).le_opNorm_of_le (f.norm_coe_le_norm _))

/-- Convergence of the weighted evaluation formula. -/
theorem summable_vector_eval (f : C(K, E)) : Summable fun x ↦ w x (f x) :=
  (summable_norm_vector_eval w f).of_norm

/-- Summing a family of point evaluations with summable dual weights. -/
def vectorAtomic : C(K, E) →L[ℝ] ℝ :=
  LinearMap.mkContinuous
    { toFun f := ∑' x, w x (f x)
      map_add' f g := by
        rw [← (summable_vector_eval w f).tsum_add (summable_vector_eval w g)]
        exact tsum_congr fun x ↦ map_add _ _ _
      map_smul' c f := by
        rw [RingHom.id_apply, smul_eq_mul, ← tsum_mul_left]
        exact tsum_congr fun x ↦ map_smul _ _ _ } ‖w‖
    fun f ↦ by
      have hs := summable_norm_vector_eval w f
      have h (x : K) : ‖w x (f x)‖ ≤ ‖w x‖ * ‖f‖ := (w x).le_opNorm_of_le (f.norm_coe_le_norm _)
      rw [norm_l1]
      exact (norm_tsum_le_tsum_norm hs).trans ((hs.tsum_le_tsum h
        ((summable_norm_l1 w).mul_right ‖f‖)).trans_eq tsum_mul_right)

/-- The norm bound for weighted evaluation does not require scatteredness. -/
theorem norm_vectorAtomic_le : ‖vectorAtomic w‖ ≤ ‖w‖ :=
  LinearMap.mkContinuous_norm_le _ (norm_nonneg _) _

variable [T2Space K] [ScatteredSpace K]

/-- The weights of the functional constructed by summing are the original weights. -/
theorem vectorWeight_vectorAtomic (x : K) : vectorWeight (vectorAtomic w) x = w x := by
  refine ContinuousLinearMap.ext fun v ↦ ?_
  let u : lp (fun _ : K ↦ ℝ) 1 :=
    ⟨fun y ↦ w y v, memℓp_gen (by
      simpa using summable_norm_vector_eval w (ContinuousMap.const K v))⟩
  have he : scalarize (vectorAtomic w) (ContinuousMap.const K v) = (dualEquivL1 K).symm u := by
    refine ContinuousLinearMap.ext fun g ↦ ?_
    rw [scalarize_apply, dualEquivL1_symm_apply]
    refine tsum_congr fun y ↦ ?_
    change w y (g y • v) = w y v * g y
    rw [map_smul, smul_eq_mul, mul_comm]
  change dualEquivL1 K (scalarize (vectorAtomic w) (ContinuousMap.const K v)) x = w x v
  rw [he, LinearIsometryEquiv.apply_symm_apply]

/-- Weighted evaluation preserves the ℓ₁ norm. -/
theorem norm_vectorAtomic : ‖vectorAtomic w‖ = ‖w‖ := by
  refine le_antisymm (norm_vectorAtomic_le w) ?_
  rw [norm_l1]
  simpa only [vectorWeight_vectorAtomic] using tsum_norm_vectorWeight_le (vectorAtomic w)

/-- The isometric map from ℓ₁ of the dual to the dual of the continuous functions. -/
def vectorAtomicEmbedding (K E : Type*) [TopologicalSpace K] [CompactSpace K] [T2Space K]
    [ScatteredSpace K] [NormedAddCommGroup E] [NormedSpace ℝ E] :
    lp (fun _ : K ↦ (E →L[ℝ] ℝ)) 1 →ₗᵢ[ℝ] (C(K, E) →L[ℝ] ℝ) where
  toFun := vectorAtomic
  map_add' u v := by
    refine ContinuousLinearMap.ext fun f ↦ ?_
    exact (summable_vector_eval u f).tsum_add (summable_vector_eval v f)
  map_smul' c v := by
    refine ContinuousLinearMap.ext fun f ↦ ?_
    exact tsum_mul_left
  norm_map' w := norm_vectorAtomic w

/-- Every functional is a weighted evaluation. -/
theorem surjective_vectorAtomicEmbedding (K E : Type*) [TopologicalSpace K] [CompactSpace K]
    [T2Space K] [ScatteredSpace K] [NormedAddCommGroup E] [NormedSpace ℝ E] :
    Function.Surjective (vectorAtomicEmbedding K E) := by
  intro L
  have hw : Memℓp (vectorWeight L) 1 := memℓp_gen (by simpa using summable_norm_vectorWeight L)
  exact ⟨⟨_, hw⟩, ContinuousLinearMap.ext fun f ↦ (eq_tsum_vectorWeight L f).symm⟩

/-- Isometric identification of the dual of C(K,E) with ℓ₁(K,E*). -/
def vectorDualEquivL1 (K E : Type*) [TopologicalSpace K] [CompactSpace K] [T2Space K]
    [ScatteredSpace K] [NormedAddCommGroup E] [NormedSpace ℝ E] :
    (C(K, E) →L[ℝ] ℝ) ≃ₗᵢ[ℝ] lp (fun _ : K ↦ (E →L[ℝ] ℝ)) 1 :=
  (LinearIsometryEquiv.ofSurjective (vectorAtomicEmbedding K E)
    (surjective_vectorAtomicEmbedding K E)).symm

/-- Coordinates of the dual identification. -/
@[simp]
theorem vectorDualEquivL1_apply (L : C(K, E) →L[ℝ] ℝ) (x : K) :
    vectorDualEquivL1 K E L x = vectorWeight L x := by
  obtain ⟨v, rfl⟩ := surjective_vectorAtomicEmbedding K E L
  exact (congrArg (fun v : lp (fun _ : K ↦ (E →L[ℝ] ℝ)) 1 ↦ v x)
    ((vectorDualEquivL1 K E).apply_symm_apply v)).trans (vectorWeight_vectorAtomic v x).symm

/-- Formula for the inverse dual identification. -/
@[simp]
theorem vectorDualEquivL1_symm_apply (f : C(K, E)) :
    (vectorDualEquivL1 K E).symm w f = ∑' x, w x (f x) := rfl

end TopologyByExample.BanachCK
