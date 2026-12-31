/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceLongitude
public import TopologyByExample.Theorems.SurfacePlanarRank
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Tactic.Linarith

/-!
# Regular polar coordinates using a stereographic longitude

Use the horizontal coordinate for the longitude and one plus the
vertical coordinate for the radius. A smooth local left inverse is
given by normalization, stereographic projection and the norm.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

open Complex

namespace Longitude

variable (p : Longitude)

/-- Polar coordinates with the unit circle at height zero. -/
def polar (z : ℂ) : ℂ := ((z.im + 1 : ℝ) : ℂ) * p.write z.re

private def unit (z : ℂ) : ℂ := z / ((‖z‖ : ℝ) : ℂ)

private def rect (z : ℂ) : ℂ :=
  pair (fun w ↦ p.sign * pole ((p.pivot : ℂ)⁻¹ * unit w)) (fun w ↦ ‖w‖ - 1) z

private theorem complex_div {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {f g : E → ℂ} {x : E} (hf : ContDiffAt ℝ 2 f x) (hg : ContDiffAt ℝ 2 g x) (h : g x ≠ 0) :
    ContDiffAt ℝ 2 (fun z ↦ f z / g z) x := by
  simp only [div_eq_mul_inv]
  exact hf.mul (hg.inv h)

theorem smooth_write (t : ℝ) : ContDiffAt ℝ 2 (fun u ↦ (p.write u : ℂ)) t := by
  simp only [write, Circle.coe_mul, cayley_apply]
  have hc : ContDiffAt ℝ 2 (fun u : ℝ ↦ ((p.sign * u : ℝ) : ℂ)) t :=
    ofRealCLM.contDiff.contDiffAt.comp _ (contDiffAt_const.mul contDiffAt_id)
  exact contDiffAt_const.mul (complex_div (hc.add contDiffAt_const) (hc.sub contDiffAt_const)
    (sub_I_ne (p.sign * t)))

theorem smooth_polar (z : ℂ) : ContDiffAt ℝ 2 p.polar z :=
  (ofRealCLM.contDiff.contDiffAt.comp _ (imCLM.contDiff.contDiffAt.add contDiffAt_const)).mul
    ((p.smooth_write z.re).comp z reCLM.contDiff.contDiffAt)

private theorem smooth_rect {z : ℂ} (hz : z ≠ 0) (hp : (p.pivot : ℂ)⁻¹ * unit z ≠ 1) :
    ContDiffAt ℝ 2 p.rect z := by
  have hn : ContDiffAt ℝ 2 (fun w : ℂ ↦ ‖w‖) z := contDiffAt_norm ℝ hz
  have hu : ContDiffAt ℝ 2 unit z := complex_div contDiffAt_id
    (ofRealCLM.contDiff.contDiffAt.comp _ hn) (ofReal_ne_zero.mpr (norm_ne_zero_iff.mpr hz))
  have hc : ContDiffAt ℝ 2 (fun w ↦ (p.pivot : ℂ)⁻¹ * unit w) z := contDiffAt_const.mul hu
  have hh : ContDiffAt ℝ 2 (fun w ↦ pole ((p.pivot : ℂ)⁻¹ * unit w)) z :=
    reCLM.contDiff.contDiffAt.comp z
      (complex_div (contDiffAt_const.mul (hc.add contDiffAt_const)) (hc.sub contDiffAt_const)
        (sub_ne_zero.mpr hp))
  exact equivRealProdCLM.symm.contDiff.contDiffAt.comp _
    ((contDiffAt_const.mul hh).prodMk (hn.sub contDiffAt_const))

private theorem rect_polar {z : ℂ} (hz : 0 < z.im + 1) : p.rect (p.polar z) = z := by
  have hn : ‖p.polar z‖ = z.im + 1 := by
    rw [polar, norm_mul, norm_real, Real.norm_of_nonneg hz.le, Circle.norm_coe, mul_one]
  have hu : unit (p.polar z) = (p.write z.re : ℂ) := by
    rw [unit, hn, polar, mul_comm, mul_div_cancel_right₀ _ (ofReal_ne_zero.mpr hz.ne')]
  apply Complex.ext
  · rw [rect, pair_re, hu]
    exact p.read_write _
  · rw [rect, pair_im, hn, add_sub_cancel_right]

theorem regular_polar {z : ℂ} (hz : z.im = 0) : Regular p.polar z := by
  have he : p.polar z = (p.write z.re : ℂ) := by simp [polar, hz]
  refine Regular.of_leftInverse (p.smooth_polar z) (g := p.rect) ?_ ?_
  · rw [he]
    refine p.smooth_rect (Circle.coe_ne_zero _) ?_
    rw [unit, Circle.norm_coe, ofReal_one, div_one, Ne, inv_mul_eq_one₀ p.pivot.coe_ne_zero]
    exact fun h ↦ p.write_ne z.re (Circle.coe_injective h.symm)
  have hc : Continuous (fun w : ℂ ↦ w.im + 1) := continuous_im.add continuous_const
  filter_upwards [hc.continuousAt (lt_mem_nhds (by simp [hz] : 0 < z.im + 1))] with w hw
  exact p.rect_polar hw

end Longitude

end TopologyByExample.FixedPointIndex.Surface
