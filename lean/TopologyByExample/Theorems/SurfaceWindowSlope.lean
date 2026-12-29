/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceWindowLine
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Analysis.Calculus.TangentCone.Real
import Mathlib.Tactic.Linarith

/-!
# Preserving a positive derivative in the transition regions

The derivative is a convex combination of the two slopes plus a
nonnegative correction. The correction has the right sign because
the affine model lies above the old function on the left and below
it on the right.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

namespace Window

variable {w : Window} {h : ℝ → ℝ} {t m : ℝ}

private theorem correction (hi : StrictMonoOn h (Icc w.a w.d)) (ht : t ∈ Icc w.a w.d) :
    0 ≤ deriv w.weight t * (w.line h t - h t) := by
  rcases le_or_gt t w.b with hl | hl
  · exact mul_nonneg (nonneg hl) (sub_nonneg.mpr (line_above hi ht hl))
  rcases le_or_gt w.c t with hr | hr
  · exact mul_nonneg_of_nonpos_of_nonpos (nonpos hr) (sub_nonpos.mpr (line_below hi ht hr))
  have he : w.weight =ᶠ[𝓝 t] fun _ ↦ 1 := by
    filter_upwards [Icc_mem_nhds hl hr] with u hu
    exact middle hu
  rw [he.deriv_eq, deriv_const, zero_mul]

theorem hasDerivAt_update (hi : StrictMonoOn h (Icc w.a w.d)) (ht : t ∈ Icc w.a w.d)
    (hd : HasDerivAt h m t) (hm : m ≠ 0) :
    ∃ n : ℝ, n ≠ 0 ∧ HasDerivAt (w.update h) n t := by
  have hm' : 0 < m := by
    have hn : 0 ≤ derivWithin h (Icc w.a w.d) t := hi.monotoneOn.derivWithin_nonneg
    rw [hd.hasDerivWithinAt.derivWithin (uniqueDiffOn_Icc w.ad t ht)] at hn
    exact hn.lt_of_ne hm.symm
  have hw := (w.smooth.differentiable (by norm_num) t).hasDerivAt
  have hn := (((hw.const_sub 1).mul hd).add (hw.mul (w.deriv_line h t)))
  have hc : 0 < (1 - w.weight t) * m + w.weight t * w.rate h := by
    rcases (w.bounds t).1.eq_or_lt with he | he
    · simpa [← he] using hm'
    exact add_pos_of_nonneg_of_pos
      (mul_nonneg (sub_nonneg.mpr (w.bounds t).2) hm'.le) (mul_pos he (rate_pos hi))
  refine ⟨_, ?_, hn⟩
  exact ne_of_gt (by linarith only [hc, correction hi ht])

end Window

end TopologyByExample.FixedPointIndex.Surface
