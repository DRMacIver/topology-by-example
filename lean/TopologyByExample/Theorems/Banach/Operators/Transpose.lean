/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Operators.Schauder
import Mathlib.Analysis.Normed.Operator.Banach
import Mathlib.Analysis.Normed.Module.HahnBanach

/-!
# Embeddings and transposes

A bounded operator between real or complex normed spaces is a topological
embedding exactly when its transpose is surjective. On Banach spaces
the transpose of a surjection is a closed embedding.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Topology NormedSpace
open scoped NNReal

namespace TopologyByExample.Banach

variable {𝕜 E F : Type*} [RCLike 𝕜] [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  [NormedAddCommGroup F] [NormedSpace 𝕜 F] {T : E →L[𝕜] F}

/-- Transposition exchanges sections and retractions. -/
theorem leftInverse_transpose {P : F →L[𝕜] E} (h : LeftInverse P T) :
    LeftInverse (transpose T) (transpose P) :=
  fun f ↦ ContinuousLinearMap.ext fun x ↦ congrArg f (h x)

/-- Uniformly bounded lifts give a lower bound on the transpose. -/
theorem norm_le_transpose_of_lifts {C : ℝ} (hC : 0 ≤ C)
    (h : ∀ y, ∃ x, T x = y ∧ ‖x‖ ≤ C * ‖y‖) (f : StrongDual 𝕜 F) :
    ‖f‖ ≤ C * ‖transpose T f‖ := by
  refine f.opNorm_le_bound (mul_nonneg hC (norm_nonneg _)) fun y ↦ ?_
  obtain ⟨x, rfl, hx⟩ := h y
  rw [mul_comm C, mul_assoc]
  exact ((transpose T f).le_opNorm x).trans (mul_le_mul_of_nonneg_left hx (norm_nonneg _))

/-- Surjectivity between Banach spaces gives a closed embedding of the duals. -/
theorem isClosedEmbedding_transpose_of_surjective [CompleteSpace E] [CompleteSpace F]
    (h : Surjective T) : IsClosedEmbedding (transpose T) := by
  obtain ⟨C, hC, hl⟩ := T.exists_preimage_norm_le h
  have ha : AntilipschitzWith (⟨C, hC.le⟩ : ℝ≥0) (transpose T) :=
    (transpose T).antilipschitz_of_bound (norm_le_transpose_of_lifts hC.le hl)
  exact ha.isClosedEmbedding (transpose T).uniformContinuous

/-- A functional on the domain of an embedding extends along that embedding. -/
theorem surjective_transpose_of_isEmbedding (h : IsEmbedding T) : Surjective (transpose T) := by
  obtain ⟨C, hC⟩ := T.antilipschitz_of_isEmbedding h
  let e := LinearEquiv.ofInjective T.toLinearMap h.injective
  intro f
  let g : StrongDual 𝕜 T.range :=
    (f.toLinearMap.comp e.symm.toLinearMap).mkContinuous (‖f‖ * C) fun y ↦ by
      obtain ⟨x, rfl⟩ := e.surjective y
      change ‖f (e.symm (e x))‖ ≤ _
      rw [e.symm_apply_apply, mul_assoc]
      exact (f.le_opNorm x).trans
        (mul_le_mul_of_nonneg_left (T.bound_of_antilipschitz hC x) (norm_nonneg _))
  obtain ⟨v, hv, -⟩ := exists_extension_norm_eq T.range g
  exact ⟨v, ContinuousLinearMap.ext fun x ↦ (hv (e x)).trans
    (congrArg f (e.symm_apply_apply x))⟩

/-- A linear embedding is characterized by surjectivity of the transpose,
without any completeness hypothesis. -/
theorem isEmbedding_iff_surjective_transpose : IsEmbedding T ↔ Surjective (transpose T) := by
  refine ⟨surjective_transpose_of_isEmbedding, fun h ↦ ?_⟩
  have he := (isClosedEmbedding_transpose_of_surjective h).isEmbedding.comp
    (inclusionInDoubleDualLi (E := E) 𝕜).isometry.isEmbedding
  exact IsEmbedding.of_comp T.continuous (inclusionInDoubleDual 𝕜 F).continuous he

end TopologyByExample.Banach
