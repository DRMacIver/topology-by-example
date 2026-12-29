/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorusTrick.Scale
import Mathlib.Analysis.Complex.CoveringMap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A straight seam in a periodic local homeomorphism

Use a modified angular coordinate bounded by half a turn of a line.
Its range fits inside the transverse extent of the straight seam. This
lets the three cyclic copies agree in all overlaps.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Function Topology Metric

namespace TopologyByExample.FixedPointIndex.TorusTrick

open Real

private def cut : ℝ := exp (-(π / 2)) * (1 / 2)

private theorem cut_pos : 0 < cut := by unfold cut; positivity

private def logCoordinates : ℝ × ℝ ≃ₜ ℝ × ℝ :=
  ((slopeChart cut cut_pos).trans
    ((Homeomorph.refl ℝ).prodCongr (lowerLog cut cut_pos))).trans radialChart

private def bandPoint (p : ℝ × ℝ) : ℂ := Complex.exp (p.2 + p.1 * Complex.I)

/-- A periodic local homeomorphism of the plane, straight across the seam. -/
def band (p : ℝ × ℝ) : ℝ × ℝ :=
  let z := bandPoint p
  let w := logCoordinates (z.re, z.im)
  (arctan w.1, w.2)

private theorem angle_local : IsLocalHomeomorph (fun p : ℝ × ℝ ↦ (arctan p.1, p.2)) := by
  let e := tanPartialHomeomorph.symm.prod (Homeomorph.refl ℝ).toOpenPartialHomeomorph
  exact fun _ ↦ ⟨e, ⟨mem_univ _, mem_univ _⟩, rfl⟩

theorem band_local : IsLocalHomeomorph band := by
  have he : IsLocalHomeomorph Complex.exp :=
    fun z ↦ Complex.isCoveringMapOn_exp.isLocalHomeomorphOn z
      (show Complex.exp z ≠ 0 from Complex.exp_ne_zero z)
  let e := Complex.equivRealProdCLM.toHomeomorph
  have h : IsLocalHomeomorph bandPoint := by
    have heq : bandPoint = Complex.exp ∘ e.symm ∘ Homeomorph.prodComm ℝ ℝ := by
      funext p
      exact congrArg Complex.exp (Complex.equivRealProdCLM_symm_apply (p.2, p.1)).symm
    rw [heq]
    exact he.comp (e.symm.isLocalHomeomorph.comp (Homeomorph.prodComm ℝ ℝ).isLocalHomeomorph)
  exact angle_local.comp (logCoordinates.isLocalHomeomorph.comp (e.isLocalHomeomorph.comp h))

theorem band_period (t v : ℝ) : band (t + 2 * π, v) = band (t, v) := by
  have h : bandPoint (t + 2 * π, v) = bandPoint (t, v) := by
    unfold bandPoint
    push_cast
    rw [add_mul, ← add_assoc]
    exact Complex.exp_periodic _
  simp only [band, h]

theorem band_fst (p : ℝ × ℝ) : |(band p).1| < π / 2 :=
  abs_lt.mpr (arctan_mem_Ioo _)

theorem band_seam {t v : ℝ} (ht : |t| < π / 3) (hv : |v| < π / 2) :
    band (t, v) = (t, v) := by
  have hcos : 1 / 2 ≤ cos t := by
    simpa only [cos_abs, cos_pi_div_three] using cos_le_cos_of_nonneg_of_le_pi
      (abs_nonneg t) (show π / 3 ≤ π by linarith [pi_pos]) ht.le
  have hpos : 0 < cos t := by linarith
  have hc : cut ≤ exp v * cos t :=
    mul_le_mul (exp_le_exp.mpr (abs_lt.mp hv).1.le) hcos (by norm_num) (exp_pos v).le
  have ha : arctan (exp v * sin t / max cut (exp v * cos t)) = t := by
    rw [max_eq_right hc, mul_div_mul_left _ _ (exp_pos v).ne', ← tan_eq_sin_div_cos]
    exact arctan_tan (by linarith [(abs_lt.mp ht).1, pi_pos])
      (by linarith [(abs_lt.mp ht).2, pi_pos])
  have hr : (bandPoint (t, v)).re = exp v * cos t := by simp [bandPoint, Complex.exp_re]
  have hi : (bandPoint (t, v)).im = exp v * sin t := by simp [bandPoint, Complex.exp_im]
  simp only [band, hr, hi]
  change (arctan (exp v * sin t / max cut (exp v * cos t)),
    lowerLog cut cut_pos (exp v * cos t) -
      log (cos (arctan (exp v * sin t / max cut (exp v * cos t))))) = _
  rw [ha, lowerLog_apply cut_pos hc, log_mul (exp_pos _).ne' hpos.ne', log_exp,
    add_sub_cancel_right]

end TopologyByExample.FixedPointIndex.TorusTrick
