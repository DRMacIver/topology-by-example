/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.DFJP
import TopologyByExample.Theorems.Banach.Reflexivity.WeakApprox

/-!
# Reflexive factorization of weakly compact operators

For a weakly compact operator into a Banach space, interpolate the closed
image of the unit ball. The inclusion is injective and the operator lifts
through it to a bounded linear map into the reflexive interpolation space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric

namespace TopologyByExample.Banach

universe u v

variable {E : Type u} {F : Type v} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- Any operator mapping the unit ball into a disk lifts through its
interpolation space. -/
theorem BoundedDisk.exists_lift (W : BoundedDisk F) (T : E →L[ℝ] F)
    (ht : MapsTo T (closedBall 0 1) W.carrier) :
    ∃ L : E →L[ℝ] W.Interpolation, W.inclusion.comp L = T ∧ ‖L‖ ≤ 2 := by
  have h (x : E) : ∃ y : W.Interpolation, W.inclusion y = T x := by
    by_cases hx : x = 0
    · exact ⟨0, by rw [hx, map_zero, map_zero]⟩
    have hm := ht (mem_closedBall_zero_iff.mpr (norm_smul_inv_norm (𝕜 := ℝ) hx).le)
    refine ⟨‖x‖ • W.embed ⟨_, hm⟩, ?_⟩
    rw [map_smul, W.inclusion_embed]
    change ‖x‖ • T (‖x‖⁻¹ • x) = T x
    rw [← map_smul, smul_inv_smul₀ (norm_ne_zero_iff.mpr hx)]
  choose f hf using h
  let L : E →ₗ[ℝ] W.Interpolation :=
    { toFun := f
      map_add' := fun x y ↦ W.inclusion_injective (by rw [hf, map_add, map_add, hf, hf])
      map_smul' := fun a x ↦ W.inclusion_injective (by rw [hf, map_smul, map_smul, hf]; rfl) }
  have hb (x : E) : ‖L x‖ ≤ 2 * ‖x‖ := by
    by_cases hx : x = 0
    · simp [hx]
    have hm := ht (mem_closedBall_zero_iff.mpr (norm_smul_inv_norm (𝕜 := ℝ) hx).le)
    have he : L (‖x‖⁻¹ • x) = W.embed ⟨_, hm⟩ :=
      W.inclusion_injective ((hf _).trans (W.inclusion_embed ⟨_, hm⟩).symm)
    have hs := W.norm_embed_le ⟨_, hm⟩
    rw [← he, map_smul, norm_smul, Real.norm_of_nonneg (by positivity : 0 ≤ ‖x‖⁻¹),
      inv_mul_le_iff₀ (norm_pos_iff.mpr hx), mul_comm] at hs
    exact hs
  exact ⟨L.mkContinuous 2 hb, ContinuousLinearMap.ext hf,
    ContinuousLinearMap.opNorm_le_bound _ zero_le_two hb⟩

/-- **Davis–Figiel–Johnson–Pełczyński factorization theorem**.
A weakly compact operator with Banach codomain factors through a
reflexive Banach space, with an injective second factor. -/
theorem exists_reflexive_factorization [CompleteSpace F] (T : E →L[ℝ] F)
    (ht : IsCompact (closure (toWeakSpace ℝ F '' (T '' closedBall 0 1)))) :
    ∃ (Z : Type v) (_ : NormedAddCommGroup Z) (_ : NormedSpace ℝ Z)
      (L : E →L[ℝ] Z) (J : Z →L[ℝ] F),
      IsReflexive Z ∧ Function.Injective J ∧ J.comp L = T ∧ ‖L‖ ≤ 2 := by
  have hc : Convex ℝ (T '' closedBall 0 1) :=
    (convex_closedBall (0 : E) 1).linear_image T.toLinearMap
  let W : BoundedDisk F :=
    { carrier := closure (T '' closedBall 0 1)
      zero_mem := subset_closure ⟨0, mem_closedBall_self zero_le_one, map_zero T⟩
      balanced := (balanced_closedBall_zero.image T.toLinearMap).closure
      convex := hc.closure
      bounded := (T.lipschitzWith.isBounded_image isBounded_closedBall).closure }
  have hw : IsCompact (toWeakSpace ℝ F '' W.carrier) := by
    rw [← hc.toWeakSpace_closure ℝ] at ht
    exact ht
  obtain ⟨L, he, hb⟩ := W.exists_lift T fun _ hx ↦ subset_closure (mem_image_of_mem _ hx)
  exact ⟨W.Interpolation, inferInstance, inferInstance, L, W.inclusion,
    W.isReflexive_interpolation hw, W.inclusion_injective, he, hb⟩

/-- A bounded operator into a Banach space is weakly compact precisely when
it factors through a reflexive space. -/
theorem isCompact_weak_image_iff_reflexive_factorization [CompleteSpace F] (T : E →L[ℝ] F) :
    IsCompact (closure (toWeakSpace ℝ F '' (T '' closedBall 0 1))) ↔
      ∃ (Z : Type v) (_ : NormedAddCommGroup Z) (_ : NormedSpace ℝ Z)
        (L : E →L[ℝ] Z) (J : Z →L[ℝ] F), IsReflexive Z ∧ J.comp L = T := by
  constructor
  · intro h
    obtain ⟨Z, hZ, hR, L, J, hr, _, he, _⟩ := exists_reflexive_factorization T h
    exact ⟨Z, hZ, hR, L, J, hr, he⟩
  rintro ⟨Z, _, _, L, J, hr, rfl⟩
  have hc := isCompact_weak_closure_image
    (hr.isCompact_weak_closure (L.lipschitzWith.isBounded_image
      (isBounded_closedBall (x := (0 : E)) (r := 1)))) J
  rw [image_image (f := L)] at hc
  exact hc

end TopologyByExample.Banach
