/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.VectorDual
public import TopologyByExample.Theorems.BanachCK.C0Dual
public import TopologyByExample.Theorems.BanachCK.TensorDense

/-!
# Atomic functionals on C₀ with vector coefficients

A summable family of dual vectors gives a bounded functional by
weighted evaluation. Testing on scalar functions times constant vectors
proves uniqueness of the representing family, without scatteredness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK.C0

variable {X E : Type*} [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E]
  (w : lp (fun _ : X ↦ (E →L[ℝ] ℝ)) 1)

/-- The series defining the functional converges absolutely. -/
theorem summable_norm_vector_eval (f : C₀(X, E)) : Summable fun x ↦ ‖w x (f x)‖ :=
  ((summable_norm_l1 w).mul_right ‖f‖).of_nonneg_of_le (fun _ ↦ norm_nonneg _)
    (fun x ↦ (w x).le_opNorm_of_le (norm_apply_le f x))

/-- The evaluation series is summable. -/
theorem summable_vector_eval (f : C₀(X, E)) : Summable fun x ↦ w x (f x) :=
  (summable_norm_vector_eval w f).of_norm

/-- Weighted evaluation of functions vanishing at infinity. -/
def vectorAtomic : C₀(X, E) →L[ℝ] ℝ :=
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
      have h (x : X) : ‖w x (f x)‖ ≤ ‖w x‖ * ‖f‖ :=
        (w x).le_opNorm_of_le (norm_apply_le f x)
      rw [norm_l1]
      exact (norm_tsum_le_tsum_norm hs).trans ((hs.tsum_le_tsum h
        ((summable_norm_l1 w).mul_right ‖f‖)).trans_eq tsum_mul_right)

/-- The sum of the coordinate norms bounds the norm of the functional. -/
theorem norm_vectorAtomic_le : ‖vectorAtomic w‖ ≤ ‖w‖ :=
  LinearMap.mkContinuous_norm_le _ (norm_nonneg _) _

omit [TopologicalSpace X] in
/-- Evaluate a summable family of dual vectors on one vector to obtain
summable real coefficients. -/
theorem memℓp_apply_vector (v : E) : Memℓp (fun x ↦ w x v) 1 := by
  rw [memℓp_gen_iff (by simp)]
  have h : Summable fun x ↦ ‖w x v‖ :=
    ((summable_norm_l1 w).mul_right ‖v‖).of_nonneg_of_le (fun _ ↦ norm_nonneg _)
      fun x ↦ (w x).le_opNorm v
  simpa using h

variable [T2Space X] [WeaklyLocallyCompactSpace X]

/-- Scalarizing an atomic functional gives the corresponding scalar weights. -/
theorem vectorAtomic_comp_elementary (v : E) :
    (vectorAtomic w).comp (elementaryCLM v) =
      atomicEmbedding X ⟨_, memℓp_apply_vector w v⟩ := by
  refine ContinuousLinearMap.ext fun f ↦ ?_
  rw [atomicEmbedding_apply]
  refine tsum_congr fun x ↦ ?_
  change w x (f x • v) = w x v * f x
  rw [map_smul, smul_eq_mul, mul_comm]

/-- Every vector-valued atomic functional determines its weights uniquely. -/
theorem injective_vectorAtomic :
    Injective (vectorAtomic (X := X) (E := E)) := by
  intro u v he
  refine lp.ext <| funext fun x ↦ ContinuousLinearMap.ext fun z ↦ ?_
  have h := congrArg (fun L : C₀(X, E) →L[ℝ] ℝ ↦ L.comp (elementaryCLM z)) he
  change (vectorAtomic u).comp _ = (vectorAtomic v).comp _ at h
  rw [vectorAtomic_comp_elementary, vectorAtomic_comp_elementary] at h
  exact congrArg (fun a : lp (fun _ : X ↦ ℝ) 1 ↦ a x) ((atomicEmbedding X).injective h)

end TopologyByExample.BanachCK.C0
