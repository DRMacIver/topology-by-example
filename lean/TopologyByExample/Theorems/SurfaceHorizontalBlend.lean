/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceHorizontal
public import TopologyByExample.Theorems.SurfaceWindowOrder
public import TopologyByExample.Theorems.SurfaceWindowSlope

/-!
# Smoothing a horizontal coordinate in the middle of an arc

Apply the scalar interpolation on each horizontal line using the
same affine model. In a neighbourhood of the central interval the
resulting function has only the horizontal variable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

open Complex

namespace Window

variable (w : Window) (H : ℂ → ℝ)

/-- Interpolate with an affine function of the horizontal coordinate. -/
def modify (z : ℂ) : ℝ := w.mix (fun t : ℝ ↦ H t) z.re (H z)

theorem modify_off {z : ℂ} (hz : z.re ∉ Icc w.a w.d) : w.modify H z = H z := by
  have hw : w.weight z.re = 0 := by
    rcases lt_or_ge z.re w.a with h | h
    · exact zero_left h.le
    exact zero_right (le_of_not_ge fun h' ↦ hz ⟨h, h'⟩)
  simp [modify, mix, hw]

theorem continuousAt_modify {z : ℂ} (hc : ContinuousAt H z) :
    ContinuousAt (w.modify H) z := by
  have hw := w.smooth.continuous.continuousAt.comp (continuous_re.continuousAt (x := z))
  have hl := (w.smooth_line (fun t : ℝ ↦ H t)).continuous.continuousAt.comp
    (continuous_re.continuousAt (x := z))
  exact ((continuousAt_const.sub hw).mul hc).add (hw.mul hl)

variable {w H} {t : ℝ}

theorem preserve (hi : StrictMonoOn (fun s : ℝ ↦ H s) (Icc w.a w.d))
    (ht : t ∈ Icc w.a w.d) (h : Horizontal H t) : Horizontal (w.modify H) t := by
  obtain ⟨hs, m, hm, hd⟩ := h
  refine ⟨?_, hasDerivAt_update hi ht hd hm⟩
  have hw := w.smooth.contDiffAt.comp (t : ℂ) reCLM.contDiff.contDiffAt
  have hl := (w.smooth_line (fun t : ℝ ↦ H t)).contDiffAt.comp (t : ℂ)
    reCLM.contDiff.contDiffAt
  exact ((contDiffAt_const.sub hw).mul hs).add (hw.mul hl)

theorem improve (hi : StrictMonoOn (fun s : ℝ ↦ H s) (Icc w.a w.d))
    (ht : t ∈ Ioo w.b w.c) : Horizontal (w.modify H) t := by
  let h := fun s : ℝ ↦ H s
  have ha : Horizontal (w.line h ∘ Complex.re) t :=
    ⟨(w.smooth_line h).contDiffAt.comp _ reCLM.contDiff.contDiffAt, _,
      (rate_pos hi).ne', w.deriv_line h t⟩
  refine ha.congr ?_
  have hx : (t : ℂ).re ∈ Ioo w.b w.c := ht
  filter_upwards [continuous_re.continuousAt (isOpen_Ioo.mem_nhds hx)] with z hz
  have hh : z.re ∈ Icc w.b w.c := Ioo_subset_Icc_self hz
  simp [modify, mix, middle hh, h]

end Window

end TopologyByExample.FixedPointIndex.Surface
