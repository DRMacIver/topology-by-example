/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Regular
public import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Tactic.Module
import Mathlib.Tactic.Linarith

/-!
# First-order corrections along a regular segment

At a fixed point of the parameter interval, the change required to
reach a nearby member of the family is small in operator norm. The
reverse change is controlled by the same estimate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [FiniteDimensional ℝ E] {A B : E →ₗ[ℝ] E}

/-- Linear correction in the source needed to obtain B from A. -/
def correction (h : Regular A) (B : E →ₗ[ℝ] E) : E →ₗ[ℝ] E :=
  (LinearEquiv.ofInjectiveEndo A h.injective).symm.toLinearMap.comp (B - A)

theorem correction_apply (h : Regular A) (B : E →ₗ[ℝ] E) (x : E) :
    A (correction h B x) = B x - A x :=
  (LinearEquiv.ofInjectiveEndo A h.injective).apply_symm_apply _

theorem correction_reverse (ha : Regular A) (hb : Regular B)
    (h : ∀ x, ‖correction ha B x‖ ≤ 1 / 8 * ‖x‖) :
    ∀ x, ‖correction hb A x‖ ≤ 1 / 7 * ‖x‖ := by
  intro x
  have he : correction ha B (x + correction hb A x) = -correction hb A x := by
    apply ha.injective
    rw [correction_apply, map_add, correction_apply, map_add, map_neg]
    module
  have h' := h (x + correction hb A x)
  rw [he, norm_neg] at h'
  linarith only [h', norm_add_le x (correction hb A x)]

theorem leg_sub {F : Type} [AddCommGroup F] [Module ℝ F] {A B : F →ₗ[ℝ] F} (h : Leg A B)
    {s t : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) (ht : t ∈ Icc (0 : ℝ) 1) :
    Leg (blend A B s) (blend A B t) := by
  rintro u ⟨hu, hu'⟩
  have he : blend (blend A B s) (blend A B t) u = blend A B ((1 - u) * s + u * t) := by
    unfold blend
    module
  rw [he]
  refine h _ ⟨add_nonneg (mul_nonneg (sub_nonneg.mpr hu') hs.1) (mul_nonneg hu ht.1), ?_⟩
  exact (add_le_add (mul_le_of_le_one_right (sub_nonneg.mpr hu') hs.2)
    (mul_le_of_le_one_right hu ht.2)).trans_eq (sub_add_cancel _ _)

theorem correction_small (h : Leg A B) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) :
    ∀ᶠ t in 𝓝 s, ∀ x, ‖correction (h s hs) (blend A B t) x‖ ≤ 1 / 8 * ‖x‖ := by
  let P := blend A B s
  let e := LinearEquiv.ofInjectiveEndo P (h s hs).injective
  let D := (e.symm.toLinearMap.comp (B - A)).toContinuousLinearMap
  have hc : Continuous fun t : ℝ ↦ |t - s| * ‖D‖ := by fun_prop
  filter_upwards [hc.continuousAt (x := s) |>.eventually (gt_mem_nhds
    (show |s - s| * ‖D‖ < 1 / 8 by simp))] with t ht x
  have he : correction (h s hs) (blend A B t) x = (t - s) • D x := by
    change e.symm (blend A B t x - blend A B s x) = _
    rw [blend_delta, map_smul]
    rfl
  rw [he, norm_smul, Real.norm_eq_abs]
  refine (mul_le_mul_of_nonneg_left (D.le_opNorm x) (abs_nonneg _)).trans ?_
  rw [← mul_assoc]
  exact mul_le_mul_of_nonneg_right (le_of_lt ht) (norm_nonneg _)

end TopologyByExample.FixedPointIndex.Cancellation
