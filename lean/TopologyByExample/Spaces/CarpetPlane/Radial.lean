/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetPlane.CompactChanges
public import Mathlib.Analysis.Normed.Module.Basic

/-!
# Changing radii in the maximum metric

A scalar function changes distances from a centre along rays. Positive output radii
admit a pointwise inverse when the scalar function does. An order homeomorphism
fixing zero thus induces a plane homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetPlane

open Metric

/-- Rescale on each ray from `c`. The centre stays fixed. -/
def radial (c : P) (f : ℝ → ℝ) (x : P) : P :=
  c + (f (dist x c) / dist x c) • (x - c)

variable {c x : P} {f g : ℝ → ℝ}

theorem radial_center (c : P) (f : ℝ → ℝ) : radial c f c = c := by
  simp [radial]

theorem radial_fixed (h : f (dist x c) = dist x c) : radial c f x = x := by
  by_cases hx : x = c
  · rw [hx, radial_center]
  rw [radial, h, div_self (dist_ne_zero.mpr hx), one_smul, add_sub_cancel]

theorem radial_dist (hx : x ≠ c) (h : 0 ≤ f (dist x c)) :
    dist (radial c f x) c = f (dist x c) := by
  rw [radial, dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_eq_abs,
    abs_of_nonneg (div_nonneg h dist_nonneg), ← dist_eq_norm, div_mul_cancel₀]
  exact dist_ne_zero.mpr hx

theorem radial_inverse (hx : x ≠ c) (h : 0 < f (dist x c)) (e : g (f (dist x c)) = dist x c) :
    radial c g (radial c f x) = x := by
  rw [radial, radial_dist hx h.le, e, radial, add_sub_cancel_left, smul_smul,
    div_mul_div_cancel₀ h.ne', div_self (dist_ne_zero.mpr hx), one_smul, add_sub_cancel]

theorem radial_continuousAt (hx : x ≠ c) (h : Continuous f) : ContinuousAt (radial c f) x := by
  have hd := (continuous_id.dist (continuous_const (y := c)))
  exact continuousAt_const.add
    (((h.comp hd).continuousAt.div hd.continuousAt (dist_ne_zero.mpr hx)).smul
      (continuous_id.sub continuous_const).continuousAt)

theorem radial_continuous (c : P) (hf : Continuous f) (hz : f 0 = 0)
    (hp : ∀ r, 0 ≤ r → 0 ≤ f r) : Continuous (radial c f) := by
  rw [continuous_iff_continuousAt]
  intro x
  by_cases hx : x = c
  · subst x
    rw [Metric.continuousAt_iff]
    intro ε hε
    obtain ⟨δ, hδ, hd⟩ := Metric.continuousAt_iff.mp (hf.continuousAt (x := 0)) ε hε
    refine ⟨δ, hδ, ?_⟩
    intro y hy
    by_cases hn : y = c
    · simpa [hn] using hε
    have hy' := hd (show dist (dist y c) 0 < δ by simpa using hy)
    rw [hz, Real.dist_eq, sub_zero, abs_of_nonneg (hp _ dist_nonneg)] at hy'
    rw [radial_center, radial_dist hn (hp _ dist_nonneg)]
    exact hy'
  · exact radial_continuousAt hx hf

/-- A strictly increasing scalar homeomorphism fixing zero changes radii
homeomorphically in the plane. -/
def radialHomeo (c : P) (h : ℝ ≃ₜ ℝ) (hm : StrictMono h) (hz : h 0 = 0) : P ≃ₜ P where
  toFun := radial c h
  invFun := radial c h.symm
  left_inv x := by
    by_cases hx : x = c
    · simp [hx, radial_center]
    exact radial_inverse hx (hz ▸ hm (dist_pos.mpr hx)) (h.symm_apply_apply _)
  right_inv x := by
    by_cases hx : x = c
    · simp [hx, radial_center]
    have hp : 0 < h.symm (dist x c) := by
      rw [← hm.lt_iff_lt, hz, h.apply_symm_apply]
      exact dist_pos.mpr hx
    exact radial_inverse hx hp (h.apply_symm_apply _)
  continuous_toFun := radial_continuous c h.continuous hz
    (fun _ hr ↦ hz ▸ hm.monotone hr)
  continuous_invFun := radial_continuous c h.symm.continuous (h.symm_apply_eq.mpr hz.symm)
    (fun _ hr ↦ by rwa [← hm.le_iff_le, hz, h.apply_symm_apply])

end TopologyByExample.CarpetPlane
