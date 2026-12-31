/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceWindow
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic.Linarith

/-!
# A linear model in the central interval

Map the entire closed interval affinely to the range covered by
the old increasing function on the central interval. This controls
the sign of the change wherever the cutoff is varying.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

namespace Window

variable (w : Window) (h : ℝ → ℝ)

/-- Slope of the affine model. -/
def rate : ℝ := (h w.c - h w.b) / (w.d - w.a)

/-- The affine model. -/
def line (t : ℝ) : ℝ := h w.b + w.rate h * (t - w.a)

/-- A real interpolation with the given scalar as the old value. -/
def mix (t v : ℝ) := (1 - w.weight t) * v + w.weight t * w.line h t

/-- The interpolation along the real axis. -/
def update (t : ℝ) := w.mix h t (h t)

theorem smooth_line : ContDiff ℝ 2 (w.line h) :=
  contDiff_const.add (contDiff_const.mul (contDiff_id.sub contDiff_const))

theorem deriv_line (t : ℝ) : HasDerivAt (w.line h) (w.rate h) t := by
  simpa only [mul_one] using!
    (((hasDerivAt_id' t).sub_const w.a).const_mul (w.rate h)).const_add (h w.b)

theorem start : w.line h w.a = h w.b := by simp [line]

theorem finish : w.line h w.d = h w.c := by
  rw [line, rate, div_mul_cancel₀ _ (sub_ne_zero.mpr w.ad.ne')]
  exact add_sub_cancel _ _

theorem update_off {t : ℝ} (ht : w.weight t = 0) : w.update h t = h t := by
  simp [update, mix, ht]

theorem update_middle {t : ℝ} (ht : t ∈ Icc w.b w.c) : w.update h t = w.line h t := by
  simp [update, mix, middle ht]

variable {w h}

theorem rate_pos (hi : StrictMonoOn h (Icc w.a w.d)) : 0 < w.rate h :=
  div_pos (sub_pos.mpr (hi ⟨w.ab.le, (w.bc.trans w.cd).le⟩
    ⟨(w.ab.trans w.bc).le, w.cd.le⟩ w.bc)) (sub_pos.mpr w.ad)

theorem increasing (hi : StrictMonoOn h (Icc w.a w.d)) : StrictMono (w.line h) :=
  fun _ _ hlt ↦ add_lt_add_right
    (mul_lt_mul_of_pos_left (sub_lt_sub_right hlt _) (rate_pos hi)) _

theorem line_above (hi : StrictMonoOn h (Icc w.a w.d)) {t : ℝ}
    (ht : t ∈ Icc w.a w.d) (hx : t ≤ w.b) : h t ≤ w.line h t := by
  have ha := hi.monotoneOn ht ⟨w.ab.le, (w.bc.trans w.cd).le⟩ hx
  exact ha.trans ((w.start h).symm.trans_le ((increasing hi).monotone ht.1))

theorem line_below (hi : StrictMonoOn h (Icc w.a w.d)) {t : ℝ}
    (ht : t ∈ Icc w.a w.d) (hx : w.c ≤ t) : w.line h t ≤ h t := by
  have ha := hi.monotoneOn ⟨(w.ab.trans w.bc).le, w.cd.le⟩ ht hx
  exact ((increasing hi).monotone ht.2).trans ((w.finish h).trans_le ha)

end Window

end TopologyByExample.FixedPointIndex.Surface
