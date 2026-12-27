/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.TensorFunctor
public import TopologyByExample.Theorems.BanachCK.Restriction

/-!
# Vectorizing operators on continuous functions on compact spaces

Use the isometric identification of continuous functions with functions
vanishing at infinity. Scalar isomorphisms and complemented embeddings
of compact function spaces then pass to all real Banach-valued functions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK

variable (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  {K L X : Type*} [TopologicalSpace K] [CompactSpace K] [TopologicalSpace L] [CompactSpace L]
  [TopologicalSpace X]

/-- Vectorize an isomorphism between a compact function space and a space
of functions vanishing at infinity. -/
def vectorizeEquivC0 (e : C(K, ℝ) ≃L[ℝ] C₀(X, ℝ)) : C(K, E) ≃L[ℝ] C₀(X, E) :=
  (vectorCompactEquivZeroAtInfty E).toContinuousLinearEquiv.trans
    (C0.vectorizeEquiv E (compactEquivZeroAtInfty.toContinuousLinearEquiv.symm.trans e))

/-- Vectorize an isomorphism between two compact function spaces. -/
def vectorizeEquiv (e : C(K, ℝ) ≃L[ℝ] C(L, ℝ)) : C(K, E) ≃L[ℝ] C(L, E) :=
  (vectorizeEquivC0 E (e.trans compactEquivZeroAtInfty.toContinuousLinearEquiv)).trans
    (vectorCompactEquivZeroAtInfty E).toContinuousLinearEquiv.symm

/-- Vectorize a complemented embedding of compact function spaces. -/
def vectorizeComplementedEmbedding (c : ComplementedEmbedding ℝ C(K, ℝ) C(L, ℝ)) :
    ComplementedEmbedding ℝ C(K, E) C(L, E) := by
  let a := (vectorCompactEquivZeroAtInfty (K := K) E).toContinuousLinearEquiv
  let d := (vectorCompactEquivZeroAtInfty (K := L) E).toContinuousLinearEquiv
  let b := ((ComplementedEmbedding.ofEquiv
    (compactEquivZeroAtInfty (K := K)).toContinuousLinearEquiv.symm).trans c).trans
      (.ofEquiv compactEquivZeroAtInfty.toContinuousLinearEquiv)
  exact ((ComplementedEmbedding.ofEquiv a).trans
    (C0.vectorizeComplementedEmbedding E b)).trans (.ofEquiv d.symm)

/-- The bounded linear map on Banach-valued functions determined by the scalar operator T. -/
def vectorize (T : C(K, ℝ) →L[ℝ] C(L, ℝ)) : C(K, E) →L[ℝ] C(L, E) :=
  let U := compactEquivZeroAtInfty.toContinuousLinearEquiv.toContinuousLinearMap.comp
    (T.comp compactEquivZeroAtInfty.toContinuousLinearEquiv.symm.toContinuousLinearMap)
  (vectorCompactEquivZeroAtInfty E).toContinuousLinearEquiv.symm.toContinuousLinearMap.comp
    ((C0.vectorize E U).comp
      (vectorCompactEquivZeroAtInfty E).toContinuousLinearEquiv.toContinuousLinearMap)

/-- Scalar compositions commute with the lifted operator. -/
theorem vectorize_apply (T : C(K, ℝ) →L[ℝ] C(L, ℝ)) (f : C(K, E)) (u : E →L[ℝ] ℝ) (y : L) :
    u (vectorize E T f y) = T (u.toContinuousMap.comp f) y := by
  let U := compactEquivZeroAtInfty.toContinuousLinearEquiv.toContinuousLinearMap.comp
    (T.comp compactEquivZeroAtInfty.toContinuousLinearEquiv.symm.toContinuousLinearMap)
  exact DFunLike.congr_fun
    (C0.postcompose_vectorize U u (vectorCompactEquivZeroAtInfty E f)) y

end TopologyByExample.BanachCK
