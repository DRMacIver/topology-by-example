/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.VectorDual
public import TopologyByExample.Theorems.BanachCK.C0Dual
public import TopologyByExample.Theorems.Banach.Sequence.Fubini

/-!
# Reindexing the duals of continuous function spaces

The duals of continuous function spaces on equipotent scattered compacta
are linearly isometric. The bijection between the underlying point sets
can be completely arbitrary. The same holds for vector-valued functions
and for scalar functions vanishing at infinity on locally compact spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open scoped ZeroAtInfty

namespace TopologyByExample

namespace Banach

variable {𝕜 E F G : Type*} [NontriviallyNormedField 𝕜] [NormedAddCommGroup E]
  [NormedSpace 𝕜 E] [NormedAddCommGroup F] [NormedSpace 𝕜 F]
  [NormedAddCommGroup G] [NormedSpace 𝕜 G]

/-- Precomposition with a surjective linear isometry is a surjective linear
isometry of spaces of operators. -/
def precompIsometry (e : E ≃ₗᵢ[𝕜] F) : (F →L[𝕜] G) ≃ₗᵢ[𝕜] (E →L[𝕜] G) where
  toFun T := T.comp (e : E →L[𝕜] F)
  invFun T := T.comp (e.symm : F →L[𝕜] E)
  left_inv T := ContinuousLinearMap.ext fun x ↦ congrArg T (e.apply_symm_apply x)
  right_inv T := ContinuousLinearMap.ext fun x ↦ congrArg T (e.symm_apply_apply x)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  norm_map' T := T.opNorm_comp_linearIsometryEquiv e

/-- Precomposition acts by applying the isometry to the argument. -/
@[simp]
theorem precompIsometry_apply (e : E ≃ₗᵢ[𝕜] F) (T : F →L[𝕜] G) (x : E) :
    precompIsometry e T x = T (e x) := rfl

end Banach

namespace BanachCK

open Banach

variable {K L : Type*} [TopologicalSpace K] [T2Space K] [ScatteredSpace K]
  [TopologicalSpace L] [T2Space L] [ScatteredSpace L] (e : K ≃ L)

/-- Reindexing the duals of spaces of functions vanishing at infinity. -/
def C0.dualReindex [WeaklyLocallyCompactSpace K] [WeaklyLocallyCompactSpace L] :
    (C₀(K, ℝ) →L[ℝ] ℝ) ≃ₗᵢ[ℝ] (C₀(L, ℝ) →L[ℝ] ℝ) :=
  ((C0.dualEquivL1 K).trans (lpReindexIsometry (p := 1) (by simp) e.symm)).trans
    (C0.dualEquivL1 L).symm

variable [CompactSpace K] [CompactSpace L]

/-- Equal cardinality gives linearly isometric duals on scattered compacta. -/
def dualReindex : (C(K, ℝ) →L[ℝ] ℝ) ≃ₗᵢ[ℝ] (C(L, ℝ) →L[ℝ] ℝ) :=
  ((dualEquivL1 K).trans (lpReindexIsometry (p := 1) (by simp) e.symm)).trans
    (dualEquivL1 L).symm

/-- Reindexing carries the mass at x to the mass at e(x). -/
@[simp]
theorem dualEquivL1_dualReindex (T : C(K, ℝ) →L[ℝ] ℝ) (y : L) :
    dualEquivL1 L (dualReindex e T) y = dualEquivL1 K T (e.symm y) := by
  simp [dualReindex]

variable (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Equal cardinality gives linearly isometric duals for functions with values
in any fixed real normed space. -/
def vectorDualReindex : (C(K, E) →L[ℝ] ℝ) ≃ₗᵢ[ℝ] (C(L, E) →L[ℝ] ℝ) :=
  ((vectorDualEquivL1 K E).trans (lpReindexIsometry (p := 1) (by simp) e.symm)).trans
    (vectorDualEquivL1 L E).symm

/-- Formula for the reindexed weights of a vector-valued function space. -/
@[simp]
theorem vectorWeight_vectorDualReindex (T : C(K, E) →L[ℝ] ℝ) (y : L) :
    vectorWeight (vectorDualReindex e E T) y = vectorWeight T (e.symm y) := by
  rw [← vectorDualEquivL1_apply]
  simp only [vectorDualReindex, LinearIsometryEquiv.trans_apply,
    LinearIsometryEquiv.apply_symm_apply, lpReindexIsometry_apply, vectorDualEquivL1_apply]

end BanachCK

end TopologyByExample
