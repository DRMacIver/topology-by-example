/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.TensorProduct
public import TopologyByExample.Theorems.BanachCK.Restriction

/-!
# Isometric currying with compact factors

Currying on C₀ applies also when one or both factors are compact.
Identifying continuous maps on such a factor with functions vanishing
at infinity gives the mixed and compact versions of the isometry.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK

variable {X K L E F : Type*} [TopologicalSpace X] [TopologicalSpace K] [CompactSpace K]
  [TopologicalSpace L] [CompactSpace L] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

namespace C0

/-- Postcomposition by a linear isometry of the coefficient spaces. -/
def postcomposeIsometry (e : E ≃ₗᵢ[ℝ] F) : C₀(X, E) ≃ₗᵢ[ℝ] C₀(X, F) where
  toLinearEquiv := (postcomposeEquiv e.toContinuousLinearEquiv).toLinearEquiv
  norm_map' f := by
    let g := postcomposeEquiv e.toContinuousLinearEquiv f
    have hg (x : X) : ‖g x‖ = ‖f x‖ := e.norm_map (f x)
    exact le_antisymm ((norm_le (norm_nonneg _)).mpr fun x ↦ (hg x).trans_le (norm_apply_le f x))
      ((norm_le (norm_nonneg _)).mpr fun x ↦ (hg x).symm.trans_le (norm_apply_le g x))

/-- The isometry acts pointwise. -/
@[simp] theorem postcomposeIsometry_apply (e : E ≃ₗᵢ[ℝ] F) (f : C₀(X, E)) (x : X) :
    postcomposeIsometry e f x = e (f x) := rfl

/-- Currying with a compact second factor. -/
def curryCompactIsometry : C₀(X × K, E) ≃ₗᵢ[ℝ] C₀(X, C(K, E)) :=
  curryIsometry.trans (postcomposeIsometry (vectorCompactEquivZeroAtInfty E).symm)

/-- Evaluation after currying with a compact second factor. -/
@[simp] theorem curryCompactIsometry_apply (f : C₀(X × K, E)) (x : X) (k : K) :
    curryCompactIsometry f x k = f (x, k) := rfl

/-- Currying with a compact first factor. -/
def compactCurryIsometry : C₀(K × X, E) ≃ₗᵢ[ℝ] C(K, C₀(X, E)) :=
  curryIsometry.trans (vectorCompactEquivZeroAtInfty _).symm

/-- Evaluation after currying with a compact first factor. -/
@[simp] theorem compactCurryIsometry_apply (f : C₀(K × X, E)) (k : K) (x : X) :
    compactCurryIsometry f k x = f (k, x) := rfl

end C0

/-- The exponential law for continuous functions with the supremum norm. -/
def curryIsometry : C(K × L, E) ≃ₗᵢ[ℝ] C(K, C(L, E)) :=
  ((vectorCompactEquivZeroAtInfty (K := K × L) E).trans
    (C0.curryCompactIsometry (X := K) (K := L) (E := E))).trans
    (vectorCompactEquivZeroAtInfty (K := K) C(L, E)).symm

/-- Pointwise evaluation under the exponential law. -/
@[simp] theorem curryIsometry_apply (f : C(K × L, E)) (k : K) (l : L) :
    curryIsometry f k l = f (k, l) := rfl

end TopologyByExample.BanachCK
