/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceWindowLine
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Linarith

/-!
# Strict monotonicity after interpolation

Increasing the weight at a point of the left transition raises its
value. Decreasing the weight at a point of the right transition
does likewise. This keeps the order strict and the image unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

namespace Window

variable {w : Window} {h : ℝ → ℝ}

private theorem fixed_lt {x y u v s : ℝ} (hxy : x < y) (huv : u < v)
    (hs : s ∈ Icc (0 : ℝ) 1) :
    (1 - s) * x + s * u < (1 - s) * y + s * v := by
  rcases hs.1.eq_or_lt with he | he
  · simpa [← he] using hxy
  exact add_lt_add_of_le_of_lt (mul_le_mul_of_nonneg_left hxy.le (sub_nonneg.mpr hs.2))
    (mul_lt_mul_of_pos_left huv he)

/-- An increasing turn stays increasing after the replacement. -/
theorem strictMono_update (hi : StrictMonoOn h (Icc w.a w.d)) :
    StrictMonoOn (w.update h) (Icc w.a w.d) := by
  intro x hx y hy hxy
  have hh := hi hx hy hxy
  have hl := increasing hi hxy
  unfold update mix
  rcases lt_trichotomy (w.weight x) (w.weight y) with hs | hs | hs
  · have hxb : x < w.b := by
      by_contra! hn
      rw [right hn, right (hn.trans hxy.le)] at hs
      exact hs.not_ge (w.falling hxy.le)
    have hu := mul_nonneg (sub_nonneg.mpr hs.le)
      (sub_nonneg.mpr (line_above hi hx hxb.le))
    linarith only [fixed_lt hh hl (w.bounds y), hu]
  · rw [hs]
    exact fixed_lt hh hl (w.bounds y)
  have hyc : w.c < y := by
    by_contra! hn
    rw [left hn, left (hxy.le.trans hn)] at hs
    exact hs.not_ge (w.rising hxy.le)
  have hu := mul_nonneg (sub_nonneg.mpr hs.le) (sub_nonneg.mpr (line_below hi hy hyc.le))
  linarith only [fixed_lt hh hl (w.bounds x), hu]

theorem image_update (hc : ContinuousOn h (Icc w.a w.d)) (hi : StrictMonoOn h (Icc w.a w.d)) :
    w.update h '' Icc w.a w.d = h '' Icc w.a w.d := by
  have hw : ContinuousOn w.weight (Icc w.a w.d) := w.smooth.continuous.continuousOn
  have hc' : ContinuousOn (w.update h) (Icc w.a w.d) :=
    ((continuousOn_const.sub hw).mul hc).add (hw.mul (w.smooth_line h).continuous.continuousOn)
  rw [hc'.image_Icc_of_monotoneOn w.ad.le (strictMono_update hi).monotoneOn,
    hc.image_Icc_of_monotoneOn w.ad.le hi.monotoneOn, w.update_off h (zero_left le_rfl),
    w.update_off h (zero_right le_rfl)]

end Window

end TopologyByExample.FixedPointIndex.Surface
