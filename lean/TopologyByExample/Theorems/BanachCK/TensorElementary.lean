/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Miljutin
import Mathlib.Analysis.Normed.Module.HahnBanach

/-!
# Elementary functions vanishing at infinity

A scalar function and a fixed vector give an elementary vector-valued
function. Bounded linear maps act on the values by composition. In
particular the scalar compositions by norm-one functionals determine
the original function and its norm.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK.C0

variable {X E F : Type*} [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- Compose with a bounded linear map on the range. -/
def postcompose (u : E →L[ℝ] F) : C₀(X, E) →L[ℝ] C₀(X, F) :=
  LinearMap.mkContinuous
    { toFun := fun f ↦
        { toFun := fun x ↦ u (f x)
          continuous_toFun := u.continuous.comp (map_continuous f)
          zero_at_infty' := (u.continuous.tendsto' 0 0 (map_zero u)).comp (zero_at_infty f) }
      map_add' f g := ZeroAtInftyContinuousMap.ext fun x ↦ map_add u (f x) (g x)
      map_smul' c f := ZeroAtInftyContinuousMap.ext fun x ↦ map_smul u c (f x) }
    ‖u‖ fun f ↦ (norm_le (mul_nonneg (norm_nonneg _) (norm_nonneg _))).mpr fun x ↦
      (u.le_opNorm (f x)).trans (mul_le_mul_of_nonneg_left (norm_apply_le f x) (norm_nonneg _))

/-- Composition acts pointwise. -/
@[simp] theorem postcompose_apply (u : E →L[ℝ] F) (f : C₀(X, E)) (x : X) :
    postcompose u f x = u (f x) := rfl

/-- The operator norm is bounded by the norm of the map on values. -/
theorem norm_postcompose_le (u : E →L[ℝ] F) : ‖postcompose (X := X) u‖ ≤ ‖u‖ :=
  LinearMap.mkContinuous_norm_le _ (norm_nonneg _) _

/-- To bound a vector-valued function it suffices to bound its scalar
compositions with all functionals in the dual unit ball. -/
theorem norm_le_of_postcompose {f : C₀(X, E)} {b : ℝ} (hb : 0 ≤ b)
    (h : ∀ u : E →L[ℝ] ℝ, ‖u‖ ≤ 1 → ‖postcompose u f‖ ≤ b) : ‖f‖ ≤ b := by
  refine (norm_le hb).mpr fun x ↦ ?_
  obtain ⟨u, hu, hx⟩ := exists_dual_vector'' ℝ (f x)
  change u (f x) = ‖f x‖ at hx
  have he := (norm_apply_le (postcompose u f) x).trans (h u hu)
  rwa [postcompose_apply, hx, Real.norm_eq_abs, abs_norm] at he

/-- Scalar compositions determine a vector-valued function. -/
theorem ext_postcompose {f g : C₀(X, E)}
    (h : ∀ u : E →L[ℝ] ℝ, postcompose u f = postcompose u g) : f = g := by
  apply sub_eq_zero.mp
  refine norm_le_zero_iff.mp (norm_le_of_postcompose le_rfl fun u _ ↦ ?_)
  rw [map_sub, h u, sub_self, norm_zero]

/-- The elementary function with scalar coefficient a and constant vector v. -/
def elementary (a : C₀(X, ℝ)) (v : E) : C₀(X, E) where
  toFun x := a x • v
  continuous_toFun := (map_continuous a).smul continuous_const
  zero_at_infty' := by
    simpa only [zero_smul] using (zero_at_infty a).smul (tendsto_const_nhds (x := v))

/-- Pointwise formula for elementary functions. -/
@[simp] theorem elementary_apply (a : C₀(X, ℝ)) (v : E) (x : X) :
    elementary a v x = a x • v := rfl

/-- The norm on elementary functions is the product of the norms. -/
theorem norm_elementary (a : C₀(X, ℝ)) (v : E) : ‖elementary a v‖ = ‖a‖ * ‖v‖ := by
  refine le_antisymm ((norm_le (mul_nonneg (norm_nonneg _) (norm_nonneg _))).mpr fun x ↦ ?_) ?_
  · rw [elementary_apply, norm_smul]
    exact mul_le_mul_of_nonneg_right (norm_apply_le _ _) (norm_nonneg _)
  by_cases hv : v = 0
  · rw [hv, norm_zero, mul_zero]
    exact norm_nonneg _
  have h := norm_pos_iff.mpr hv
  refine (le_div_iff₀ h).mp ((norm_le (div_nonneg (norm_nonneg _) h.le)).mpr fun x ↦ ?_)
  rw [le_div_iff₀ h, ← norm_smul, ← elementary_apply]
  exact norm_apply_le _ _

/-- A scalar functional takes an elementary function to a scalar multiple
of its coefficient. -/
theorem postcompose_elementary (u : E →L[ℝ] ℝ) (a : C₀(X, ℝ)) (v : E) :
    postcompose u (elementary a v) = u v • a := by
  refine ZeroAtInftyContinuousMap.ext fun x ↦ ?_
  change u (a x • v) = u v * a x
  rw [map_smul, smul_eq_mul, mul_comm]

end TopologyByExample.BanachCK.C0
