/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.C0

/-!
# Norm-preserving homeomorphisms from linear isomorphisms

After applying a continuous linear equivalence, rescale the image on its
ray to have the original norm. In particular a linear isomorphism onto a
c₀ sum gives a norm-preserving homeomorphism onto an ℓᵖ sum. Its coordinate
directions and support are those of the linear image.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open NormedSpace
open scoped ENNReal lp ZeroAtInfty

namespace TopologyByExample.Banach

variable {V W : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  [NormedAddCommGroup W] [NormedSpace ℝ W]

/-- Rescale a linear image along its ray to have the original norm. -/
def radialLinearMap (e : V ≃L[ℝ] W) (x : V) : W := ‖x‖ • normalize (e x)

@[simp]
theorem norm_radialLinearMap (e : V ≃L[ℝ] W) (x : V) : ‖radialLinearMap e x‖ = ‖x‖ := by
  by_cases hx : x = 0
  · rw [hx, radialLinearMap, norm_zero, zero_smul, norm_zero]
  have he : e x ≠ 0 := fun h ↦ hx (e.injective (h.trans (map_zero e).symm))
  rw [radialLinearMap, norm_smul, norm_normalize he, mul_one, Real.norm_of_nonneg (norm_nonneg _)]

/-- Continuity at the origin follows from the norm formula. -/
theorem continuous_radialLinearMap (e : V ≃L[ℝ] W) : Continuous (radialLinearMap e) := by
  refine continuous_iff_continuousAt.mpr fun x ↦
    tendsto_smul_normalize (continuous_norm.tendsto x) (e.continuous.tendsto x) ?_
  exact fun h ↦ norm_eq_zero.mpr (e.injective (h.trans (map_zero e).symm))

/-- The radial change with the inverse equivalence undoes the original one. -/
theorem radialLinearMap_symm (e : V ≃L[ℝ] W) (x : V) :
    radialLinearMap e.symm (radialLinearMap e x) = x := by
  rw [radialLinearMap, norm_radialLinearMap]
  by_cases hx : x = 0
  · rw [hx, norm_zero, zero_smul]
  have he : e x ≠ 0 := fun h ↦ hx (e.injective (h.trans (map_zero e).symm))
  rw [radialLinearMap, map_smul, normalize_smul_of_pos (norm_pos_iff.mpr hx)]
  have hd : e.symm (normalize (e x)) = ‖e x‖⁻¹ • x := by
    rw [NormedSpace.normalize, map_smul, e.symm_apply_apply]
  rw [hd, normalize_smul_of_pos (inv_pos.mpr (norm_pos_iff.mpr he)), norm_smul_normalize]

/-- A norm-preserving homeomorphism induced by a continuous linear equivalence. -/
def radialLinear (e : V ≃L[ℝ] W) : V ≃ₜ W where
  toFun := radialLinearMap e
  invFun := radialLinearMap e.symm
  left_inv := radialLinearMap_symm e
  right_inv := radialLinearMap_symm e.symm
  continuous_toFun := continuous_radialLinearMap e
  continuous_invFun := continuous_radialLinearMap e.symm

@[simp]
theorem norm_radialLinear (e : V ≃L[ℝ] W) (x : V) : ‖radialLinear e x‖ = ‖x‖ :=
  norm_radialLinearMap e x

variable {ι : Type*} [TopologicalSpace ι] [DiscreteTopology ι]
  {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : p ≠ ∞)

/-- From an isomorphism onto a c₀ sum to a norm-preserving homeomorphism
onto any finite-exponent ℓᵖ sum. -/
def lpOfC0Equiv (e : V ≃L[ℝ] C₀(ι, W)) : V ≃ₜ ℓ^p(ι, W) :=
  (radialLinear e).trans (lpC0 hp).symm

@[simp]
theorem norm_lpOfC0Equiv (e : V ≃L[ℝ] C₀(ι, W)) (x : V) :
    ‖lpOfC0Equiv hp e x‖ = ‖x‖ := by
  rw [← norm_lpC0 hp, lpOfC0Equiv, Homeomorph.trans_apply, Homeomorph.apply_symm_apply,
    norm_radialLinear]

/-- Each coordinate has the direction of the corresponding coordinate
of the given linear image. -/
@[simp]
theorem normalize_lpOfC0Equiv_apply (e : V ≃L[ℝ] C₀(ι, W)) (x : V) (i : ι) :
    normalize (lpOfC0Equiv hp e x i) = normalize (e x i) := by
  rw [← normalize_lpC0_apply hp, lpOfC0Equiv, Homeomorph.trans_apply,
    Homeomorph.apply_symm_apply]
  change normalize (‖x‖ • (‖e x‖⁻¹ • e x i)) = _
  by_cases hx : x = 0
  · rw [hx, map_zero]
    change normalize (‖(0 : V)‖ • (‖(0 : C₀(ι, W))‖⁻¹ • (0 : W))) = normalize (0 : W)
    rw [smul_zero, smul_zero]
  have he : e x ≠ 0 := fun h ↦ hx (e.injective (h.trans (map_zero e).symm))
  rw [normalize_smul_of_pos (norm_pos_iff.mpr hx),
    normalize_smul_of_pos (inv_pos.mpr (norm_pos_iff.mpr he))]

/-- The support agrees with that of the linear image in c₀. -/
@[simp]
theorem lpOfC0Equiv_apply_eq_zero_iff (e : V ≃L[ℝ] C₀(ι, W)) (x : V) (i : ι) :
    lpOfC0Equiv hp e x i = 0 ↔ e x i = 0 := by
  rw [← normalize_eq_zero_iff (lpOfC0Equiv hp e x i), normalize_lpOfC0Equiv_apply,
    normalize_eq_zero_iff]

end TopologyByExample.Banach
