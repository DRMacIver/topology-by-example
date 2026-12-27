/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.SignedEvaluation

/-!
# Isometries induced by composition and multiplication by a sign

Precomposition by a homeomorphism is a surjective linear isometry on
functions vanishing at infinity. Multiplication by a continuous sign
gives an involutive linear isometry. Both operations make sense for
vector-valued functions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function Set Filter Metric Topology
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK.C0

variable {X Y E : Type*} [TopologicalSpace X] [TopologicalSpace Y] [NormedAddCommGroup E]

section

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜] [NormedSpace 𝕜 E]

/-- Precomposition by a cocompact map with dense image preserves norms. -/
def compIsometry (p : CocompactMap Y X) (hp : DenseRange p) :
    C₀(X, E) →ₗᵢ[𝕜] C₀(Y, E) where
  toLinearMap := ZeroAtInftyContinuousMap.compLinearMap p
  norm_map' f := by
    change ‖f.comp p‖ = ‖f‖
    exact le_antisymm ((norm_le (norm_nonneg _)).mpr fun y ↦ norm_apply_le f (p y))
      ((norm_le (norm_nonneg _)).mpr fun x ↦ hp.induction_on x
        (isClosed_le (map_continuous f).norm continuous_const) (norm_apply_le (f.comp p)))

/-- Precomposition by a homeomorphism is a surjective isometry. -/
def precompHomeomorph (h : Y ≃ₜ X) : C₀(X, E) ≃ₗᵢ[𝕜] C₀(Y, E) where
  toFun f := f.comp h.toCocompactMap
  invFun g := g.comp h.symm.toCocompactMap
  left_inv f := ZeroAtInftyContinuousMap.ext fun x ↦ congrArg f (h.apply_symm_apply x)
  right_inv g := ZeroAtInftyContinuousMap.ext fun y ↦ congrArg g (h.symm_apply_apply y)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  norm_map' f := (compIsometry (𝕜 := 𝕜) h.toCocompactMap h.surjective.denseRange).norm_map f

/-- Evaluation of the induced isometry. -/
@[simp] theorem precompHomeomorph_apply (h : Y ≃ₜ X) (f : C₀(X, E)) (y : Y) :
    precompHomeomorph (𝕜 := 𝕜) h f y = f (h y) := rfl

end

variable [NormedSpace ℝ E]

/-- Multiply by a continuous function with values of absolute value one. -/
def mulSign (a : C(Y, ℝ)) (ha : ∀ y, ‖a y‖ = 1) (f : C₀(Y, E)) : C₀(Y, E) where
  toFun y := a y • f y
  continuous_toFun := a.continuous.smul (map_continuous f)
  zero_at_infty' := by
    refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
    filter_upwards [Metric.tendsto_nhds.mp (zero_at_infty f) ε hε] with y hy
    simpa only [dist_zero_right, norm_smul, ha, one_mul] using hy

/-- Sign multiplication is an involution. -/
@[simp] theorem mulSign_mulSign (a : C(Y, ℝ)) (ha : ∀ y, ‖a y‖ = 1) (f : C₀(Y, E)) :
    mulSign a ha (mulSign a ha f) = f := by
  refine ZeroAtInftyContinuousMap.ext fun y ↦ ?_
  change a y • a y • f y = f y
  rw [smul_smul, sign_mul_self (ha y), one_smul]

/-- Sign multiplication as a surjective linear isometry. -/
def mulSignIsometry (a : C(Y, ℝ)) (ha : ∀ y, ‖a y‖ = 1) : C₀(Y, E) ≃ₗᵢ[ℝ] C₀(Y, E) where
  toFun := mulSign a ha
  invFun := mulSign a ha
  left_inv := mulSign_mulSign a ha
  right_inv := mulSign_mulSign a ha
  map_add' f g := ZeroAtInftyContinuousMap.ext fun y ↦ smul_add (a y) (f y) (g y)
  map_smul' c f := ZeroAtInftyContinuousMap.ext fun y ↦ smul_comm (a y) c (f y)
  norm_map' f := by
    have he (y : Y) : ‖mulSign a ha f y‖ = ‖f y‖ := by
      change ‖a y • f y‖ = ‖f y‖
      rw [norm_smul, ha, one_mul]
    refine le_antisymm ((norm_le (norm_nonneg _)).mpr fun y ↦ (he y).trans_le (norm_apply_le f y))
      ((norm_le (norm_nonneg _)).mpr fun y ↦ (he y).symm.trans_le (norm_apply_le _ y))

/-- The signed composition operator induced by a homeomorphism and a continuous sign. -/
def signedComposition (h : Y ≃ₜ X) (a : C(Y, ℝ)) (ha : ∀ y, ‖a y‖ = 1) :
    C₀(X, E) ≃ₗᵢ[ℝ] C₀(Y, E) :=
  (precompHomeomorph h).trans (mulSignIsometry a ha)

/-- Evaluation of a signed composition. -/
@[simp] theorem signedComposition_apply (h : Y ≃ₜ X) (a : C(Y, ℝ)) (ha : ∀ y, ‖a y‖ = 1)
    (f : C₀(X, E)) (y : Y) : signedComposition h a ha f y = a y • f (h y) := rfl

end TopologyByExample.BanachCK.C0
