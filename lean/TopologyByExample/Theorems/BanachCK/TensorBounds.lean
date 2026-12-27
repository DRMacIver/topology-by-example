/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.TensorOperator
import Mathlib.Analysis.Normed.Operator.NormedSpace

/-!
# Vectorizing embeddings and isometries

Testing by scalar functionals transfers lower bounds as well as upper
bounds. Thus embeddings retain the same distortion estimates and linear
isometries remain isometries even with arbitrary Banach coefficients.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Topology
open scoped NNReal ZeroAtInfty

namespace TopologyByExample.BanachCK.C0

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  {T : C₀(X, ℝ) →L[ℝ] C₀(Y, ℝ)}

/-- Injectivity of a scalar operator passes to all Banach coefficients. -/
theorem injective_vectorize (h : Injective T) : Injective (vectorize E T) := by
  intro f g he
  exact ext_postcompose fun u ↦ h (by rw [← postcompose_vectorize, ← postcompose_vectorize, he])

/-- The same inverse norm bound holds after vectorizing. -/
theorem le_norm_vectorize {c : ℝ} (hc : 0 ≤ c) (h : ∀ a, ‖a‖ ≤ c * ‖T a‖) (f : C₀(X, E)) :
    ‖f‖ ≤ c * ‖vectorize E T f‖ := by
  refine norm_le_of_postcompose (mul_nonneg hc (norm_nonneg _)) fun u hu ↦ ?_
  refine (h _).trans (mul_le_mul_of_nonneg_left ?_ hc)
  rw [← postcompose_vectorize]
  exact ((postcompose u).le_opNorm _).trans (mul_le_of_le_one_left (norm_nonneg _)
    ((norm_postcompose_le u).trans hu))

/-- Inverse Lipschitz constants are unchanged. -/
theorem antilipschitz_vectorize {c : ℝ≥0} (h : AntilipschitzWith c T) :
    AntilipschitzWith c (vectorize E T) := by
  have hl (a : C₀(X, ℝ)) : ‖a‖ ≤ c * ‖T a‖ := by
    simpa only [map_zero, dist_zero_right] using h.le_mul_dist a 0
  refine AntilipschitzWith.of_le_mul_dist fun f g ↦ ?_
  rw [dist_eq_norm, dist_eq_norm, ← map_sub]
  exact le_norm_vectorize E c.coe_nonneg hl _

/-- Every scalar linear topological embedding gives a closed embedding for
Banach-valued functions. -/
theorem isClosedEmbedding_vectorize (h : IsEmbedding T) : IsClosedEmbedding (vectorize E T) := by
  obtain ⟨_, hc⟩ := T.antilipschitz_of_isEmbedding h
  exact (antilipschitz_vectorize E hc).isClosedEmbedding (vectorize E T).uniformContinuous

/-- Linear isometries lift to linear isometries. -/
theorem isometry_vectorize (h : Isometry T) : Isometry (vectorize E T) := by
  have hn (f : C₀(X, E)) : ‖vectorize E T f‖ = ‖f‖ := by
    have ht (a : C₀(X, ℝ)) : ‖T a‖ = ‖a‖ := by
      simpa only [map_zero, dist_zero_right] using h.dist_eq a 0
    refine le_antisymm (norm_le_of_postcompose (norm_nonneg _) fun u hu ↦ ?_) ?_
    · rw [postcompose_vectorize, ht]
      exact ((postcompose u).le_opNorm f).trans (mul_le_of_le_one_left (norm_nonneg _)
        ((norm_postcompose_le u).trans hu))
    simpa only [one_mul] using
      le_norm_vectorize E zero_le_one (T := T) (fun a ↦ by rw [one_mul, ht]) f
  exact AddMonoidHomClass.isometry_of_norm _ hn

end TopologyByExample.BanachCK.C0
