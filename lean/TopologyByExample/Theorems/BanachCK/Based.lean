/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Miljutin

/-!
# Based continuous functions on the one-point compactification

Extension by zero is an isometry. Subtracting the value at infinity
is a bounded linear left inverse. In particular, surjections killing
the constants remain onto after restriction to the based functions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Function OnePoint
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK.C0

variable {𝕜 X E : Type*} [NontriviallyNormedField 𝕜] [TopologicalSpace X] [T2Space X]
  [NormedAddCommGroup E] [NormedSpace 𝕜 E]

/-- The isometric linear extension of a vector-valued function by zero at infinity. -/
def zeroExtension : C₀(X, E) →ₗᵢ[𝕜] C(OnePoint X, E) where
  toFun f := continuousMapMk f.toContinuousMap 0
    (by rw [coclosedCompact_eq_cocompact]; exact zero_at_infty f)
  map_add' f g := by
    refine ContinuousMap.ext fun x ↦ ?_
    induction x using OnePoint.rec with
    | infty => exact (zero_add _).symm
    | coe x => rfl
  map_smul' a f := by
    refine ContinuousMap.ext fun x ↦ ?_
    induction x using OnePoint.rec with
    | infty => exact (smul_zero a : a • (0 : E) = 0).symm
    | coe x => rfl
  norm_map' f := by
    let g := continuousMapMk f.toContinuousMap 0
      (by rw [coclosedCompact_eq_cocompact]; exact zero_at_infty f)
    refine le_antisymm ((ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun x ↦ ?_)
      ((norm_le (norm_nonneg _)).mpr fun x ↦ g.norm_coe_le_norm x)
    induction x using OnePoint.rec with
    | infty => exact (norm_zero (E := E)).le.trans (norm_nonneg _)
    | coe x => exact norm_apply_le f x

/-- Extension preserves the values on the original space. -/
@[simp]
theorem zeroExtension_coe (f : C₀(X, E)) (x : X) :
    zeroExtension (𝕜 := 𝕜) f x = f x := rfl

/-- Extension vanishes at infinity. -/
@[simp]
theorem zeroExtension_infty (f : C₀(X, E)) : zeroExtension (𝕜 := 𝕜) f ∞ = 0 := rfl

/-- Subtract the value at infinity before restricting. -/
def based : C(OnePoint X, E) →L[𝕜] C₀(X, E) :=
  LinearMap.mkContinuous
    { toFun := fun f ↦
        { toFun := fun x ↦ f x - f ∞
          continuous_toFun := (f.continuous.comp continuous_coe).sub continuous_const
          zero_at_infty' := by
            have h := ((OnePoint.continuous_iff f).mp f.continuous).1.sub_const (f ∞)
            rwa [coclosedCompact_eq_cocompact, sub_self] at h }
      map_add' f g := ZeroAtInftyContinuousMap.ext fun x ↦ add_sub_add_comm (f x) _ _ _
      map_smul' a f := ZeroAtInftyContinuousMap.ext fun x ↦ (smul_sub a (f x) (f ∞)).symm }
    2 fun f ↦ by
      rw [two_mul]
      exact (norm_le (by positivity)).mpr fun x ↦
        (norm_sub_le (f x) (f ∞)).trans (add_le_add (f.norm_coe_le_norm x) (f.norm_coe_le_norm ∞))

/-- Formula for the based function. -/
@[simp]
theorem based_apply (f : C(OnePoint X, E)) (x : X) :
    based (𝕜 := 𝕜) f x = f x - f ∞ := rfl

/-- The based projection is a left inverse to extension by zero. -/
@[simp]
theorem based_zeroExtension (f : C₀(X, E)) :
    based (𝕜 := 𝕜) (zeroExtension (𝕜 := 𝕜) f) = f :=
  ZeroAtInftyContinuousMap.ext fun _ ↦ sub_zero _

/-- Composition in the other order removes the constant function. -/
theorem zeroExtension_based (f : C(OnePoint X, E)) :
    zeroExtension (𝕜 := 𝕜) (based (𝕜 := 𝕜) f) = f - ContinuousMap.const _ (f ∞) := by
  refine ContinuousMap.ext fun x ↦ ?_
  induction x using OnePoint.rec with
  | infty => exact (sub_self _).symm
  | coe x => rfl

/-- A quotient annihilating the constants descends to the based functions. -/
theorem surjective_comp_zeroExtension {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {q : C(OnePoint X, E) →L[𝕜] F} (hq : Surjective q)
    (hc : ∀ a, q (ContinuousMap.const _ a) = 0) :
    Surjective (q.comp zeroExtension.toContinuousLinearMap) := by
  intro y
  obtain ⟨f, rfl⟩ := hq y
  refine ⟨based (𝕜 := 𝕜) f, ?_⟩
  change q (zeroExtension (𝕜 := 𝕜) _) = _
  rw [zeroExtension_based, map_sub, hc, sub_zero]

end TopologyByExample.BanachCK.C0
