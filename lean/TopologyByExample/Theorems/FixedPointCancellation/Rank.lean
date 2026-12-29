/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Regular
import Mathlib.Tactic.Module
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Rank one changes of regular maps

For an update with image on a single line there are two scalar
tests, one for the kernel and one for the fixed vectors. Their
strict inequalities are preserved along the segment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {E F : Type} [AddCommGroup E] [Module ℝ E] [AddCommGroup F] [Module ℝ F]

variable {A : E →ₗ[ℝ] E} {φ : E →ₗ[ℝ] ℝ} {w u v : E}

private theorem rank_kernel (hi : Injective A) (hu : 0 < 1 + φ u)
    {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) {x : E}
    (hx : A x + (t * φ x) • A u = 0) : x = 0 := by
  have h : x + (t * φ x) • u = 0 := hi (by rw [map_add, map_smul, hx, map_zero])
  have h' := congrArg φ h
  rw [map_add, map_smul, smul_eq_mul, map_zero] at h'
  have hp : 0 < 1 + t * φ u := by
    rcases ht with ⟨ht, ht'⟩
    rcases ht.eq_or_lt with rfl | ht
    · simp
    nlinarith only [ht', mul_pos ht hu]
  have hz : φ x = 0 := (mul_eq_zero.mp
    (show (1 + t * φ u) * φ x = 0 by linarith only [h'])).resolve_left hp.ne'
  simpa only [hz, mul_zero, zero_smul, add_zero] using h

/-- Sufficient inequalities for an entire rank-one segment. -/
theorem Regular.rank_leg (h : Regular A) (ha : A u = w) (hb : v - A v = w)
    (hu : 0 < 1 + φ u) (hv : 0 < 1 - φ v) :
    Leg A (A + φ.smulRight w) := by
  intro t ht
  have he (x) : blend A (A + φ.smulRight w) t x = A x + (t * φ x) • w := by
    rw [blend_apply, LinearMap.add_apply, LinearMap.smulRight_apply]
    module
  constructor
  · intro x hx
    rw [he, ← ha] at hx
    exact rank_kernel h.injective hu ht hx
  · intro x hx
    rw [he] at hx
    refine rank_kernel h.sub_injective (u := -v) (φ := φ) ?_ ht ?_
    · rwa [map_neg, ← sub_eq_add_neg]
    rw [map_neg, LinearMap.sub_apply, LinearMap.sub_apply, LinearMap.id_apply,
      LinearMap.id_apply, hb]
    rw [smul_neg, ← sub_eq_add_neg, sub_sub, sub_eq_zero]
    exact hx.symm

/-- An arbitrarily directed rank-one change is admissible after reducing
its size by a suitable positive factor. -/
theorem Regular.rank_small [FiniteDimensional ℝ E] (h : Regular A) (w : E)
    (φ : E →ₗ[ℝ] ℝ) : ∃ t : ℝ, 0 < t ∧ Leg A (A + φ.smulRight (t • w)) := by
  obtain ⟨u, hu⟩ := (LinearMap.surjective_of_injective h.injective) w
  obtain ⟨v, hv⟩ := (LinearMap.surjective_of_injective h.sub_injective) w
  change v - A v = w at hv
  let d := 1 + |φ u| + |φ v|
  have hd : 0 < d := by unfold d; positivity
  refine ⟨d⁻¹, inv_pos.mpr hd, h.rank_leg (u := d⁻¹ • u) (v := d⁻¹ • v)
    (by rw [map_smul, hu]) (by rw [map_smul, ← smul_sub, hv]) ?_ ?_⟩
  · rw [map_smul, smul_eq_mul, inv_mul_eq_div, ← neg_lt_iff_pos_add, ← neg_div, div_lt_iff₀ hd]
    unfold d
    linarith [neg_le_abs (φ u), abs_nonneg (φ v)]
  · rw [map_smul, smul_eq_mul, inv_mul_eq_div, sub_pos, div_lt_iff₀ hd]
    unfold d
    linarith [le_abs_self (φ v), abs_nonneg (φ u)]

end TopologyByExample.FixedPointIndex.Cancellation
