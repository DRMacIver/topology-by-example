/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedFormulaTilt

/-!
# Oriented radial limits along the tilted rows

The square-root increment bound forces the radial kernel to tend to minus
one and plus one on the two sides of each prescribed center.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology Filter

namespace TopologyByExample.Conj5ThinSeed

/-- Horizontal reflection leaves the radial kernel unchanged. -/
theorem radialKernel_neg_left (x t : ℝ) : radialKernel (-x) t = radialKernel x t := by
  simp only [radialKernel, abs_neg]

/-- A square-root tangent gives an explicit error bound for the positive radial limit. -/
theorem radialKernel_positive_error {h t w : ℝ} (hh : 0 < h) (ht : 0 < t) (hw : 0 < w)
    (hbound : w * Real.sqrt h ≤ t) : |radialKernel h t - 1| ≤ Real.sqrt h / w := by
  have hd : 0 < h + t := add_pos hh ht
  have hk : radialKernel h t ≤ 1 := (abs_le.mp (abs_radialKernel_le_one h t)).2
  rw [abs_of_nonpos (sub_nonpos.mpr hk)]
  have he : -(radialKernel h t - 1) = h / (h + t) := by
    rw [radialKernel, abs_of_pos hh, abs_of_pos ht]
    field_simp
    ring
  rw [he]
  apply (div_le_div_iff₀ hd hw).mpr
  have hs : 0 ≤ Real.sqrt h := Real.sqrt_nonneg h
  have hsq : (Real.sqrt h) ^ 2 = h := Real.sq_sqrt hh.le
  nlinarith [mul_nonneg hs hh.le, mul_le_mul_of_nonneg_left hbound hs]

/-- The radial kernel on a tilted row tends to one from the right of every center. -/
theorem tendsto_radial_tilt_right (b : ℕ → BaseInterval) {w : ℕ → ℝ}
    (hw : ∀ j, 0 ≤ w j) (hs : Summable w) (j : ℕ) (hj : 0 < w j) :
    Tendsto (fun x : BaseInterval ↦
      radialKernel ((x : ℝ) - b j) (tilt b w x - tilt b w (b j)))
      (𝓝[Ioi (b j)] (b j)) (𝓝 1) := by
  have hc : Continuous (fun x : BaseInterval ↦ Real.sqrt ((x : ℝ) - b j) / w j) :=
    (Real.continuous_sqrt.comp (continuous_subtypeVal.sub continuous_const)).div_const _
  have hlim : Tendsto (fun x : BaseInterval ↦ Real.sqrt ((x : ℝ) - b j) / w j)
      (𝓝[Ioi (b j)] (b j)) (𝓝 0) := by
    simpa using (hc.tendsto (b j)).mono_left nhdsWithin_le_nhds
  apply tendsto_iff_dist_tendsto_zero.mpr
  apply squeeze_zero' (Eventually.of_forall fun _ ↦ dist_nonneg) ?_ hlim
  filter_upwards [self_mem_nhdsWithin] with x hx
  have hxr : (b j : ℝ) < x := hx
  rw [Real.dist_eq]
  exact radialKernel_positive_error (sub_pos.mpr hxr)
    (sub_pos.mpr (strictMono_tilt b hw hs hj hx)) hj (tilt_right_lower b hw hs j hx.le)

/-- The radial kernel on a tilted row tends to minus one from the left of every center. -/
theorem tendsto_radial_tilt_left (b : ℕ → BaseInterval) {w : ℕ → ℝ}
    (hw : ∀ j, 0 ≤ w j) (hs : Summable w) (j : ℕ) (hj : 0 < w j) :
    Tendsto (fun x : BaseInterval ↦
      radialKernel ((x : ℝ) - b j) (tilt b w x - tilt b w (b j)))
      (𝓝[Iio (b j)] (b j)) (𝓝 (-1)) := by
  have hc : Continuous (fun x : BaseInterval ↦ Real.sqrt ((b j : ℝ) - x) / w j) :=
    (Real.continuous_sqrt.comp (continuous_const.sub continuous_subtypeVal)).div_const _
  have hlim : Tendsto (fun x : BaseInterval ↦ Real.sqrt ((b j : ℝ) - x) / w j)
      (𝓝[Iio (b j)] (b j)) (𝓝 0) := by
    simpa using (hc.tendsto (b j)).mono_left nhdsWithin_le_nhds
  apply tendsto_iff_dist_tendsto_zero.mpr
  apply squeeze_zero' (Eventually.of_forall fun _ ↦ dist_nonneg) ?_ hlim
  filter_upwards [self_mem_nhdsWithin] with x hx
  have hxr : (x : ℝ) < b j := hx
  have hb := radialKernel_positive_error (sub_pos.mpr hxr)
    (sub_pos.mpr (strictMono_tilt b hw hs hj hx)) hj (tilt_left_lower b hw hs j hx.le)
  have he : radialKernel ((b j : ℝ) - x) (tilt b w (b j) - tilt b w x) =
      -radialKernel ((x : ℝ) - b j) (tilt b w x - tilt b w (b j)) := by
    rw [← neg_sub (x : ℝ) (b j), ← neg_sub (tilt b w x) (tilt b w (b j)),
      radialKernel_neg_left, radialKernel_neg]
  rw [he] at hb
  rw [Real.dist_eq]
  convert hb using 1
  rw [show -radialKernel ((x : ℝ) - b j) (tilt b w x - tilt b w (b j)) - 1 =
    -(radialKernel ((x : ℝ) - b j) (tilt b w x - tilt b w (b j)) - (-1)) by ring,
      abs_neg]

end TopologyByExample.Conj5ThinSeed
