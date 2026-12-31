/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfacePlanarRank
public import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Tactic.NormNum

/-!
# A horizontal derivative test in a plane chart

A scalar coordinate and the imaginary coordinate give a regular
change near the horizontal axis exactly when the scalar coordinate
is smooth with nonvanishing derivative along the axis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

open Complex

/-- A smooth function whose restriction to the real line has
nonzero derivative at the given argument. -/
def Horizontal (H : ℂ → ℝ) (t : ℝ) :=
  ContDiffAt ℝ 2 H (t : ℂ) ∧ ∃ m : ℝ, m ≠ 0 ∧ HasDerivAt (fun u : ℝ ↦ H u) m t

variable {H G : ℂ → ℝ} {t : ℝ}

theorem Horizontal.congr (h : Horizontal H t) (he : G =ᶠ[𝓝 (t : ℂ)] H) :
    Horizontal G t := by
  obtain ⟨hs, m, hm, hd⟩ := h
  exact ⟨hs.congr_of_eventuallyEq he, m, hm, hd.congr_of_eventuallyEq
    (continuous_ofReal.continuousAt.eventually he)⟩

private theorem real_deriv (h : ContDiffAt ℝ 2 H (t : ℂ)) :
    HasDerivAt (fun u : ℝ ↦ H u) (fderiv ℝ H t 1) t := by
  have he : HasDerivAt ofReal 1 t := by
    simpa only [ofRealCLM_apply, ofReal_one] using! ofRealCLM.hasFDerivAt.hasDerivAt (x := t)
  exact (h.differentiableAt (by norm_num)).hasFDerivAt.comp_hasDerivAt t he

theorem horizontal_iff :
    Horizontal H t ↔ Regular (pair H imCLM) (t : ℂ) := by
  constructor
  · rintro ⟨hs, m, hm, hd⟩
    refine (pair_regular_iff hs imCLM.contDiff.contDiffAt).mpr ?_
    intro z hz hz'
    rw [imCLM.hasFDerivAt.fderiv, imCLM_apply] at hz'
    have he : fderiv ℝ H t 1 = m := (real_deriv hs).unique hd
    have hez : z = z.re • (1 : ℂ) := by
      simpa only [hz', zero_smul, add_zero] using (expand_real z).symm
    rw [hez, map_smul, he, smul_eq_mul] at hz
    exact Complex.ext ((mul_eq_zero.mp hz).resolve_right hm) hz'
  intro hr
  have hs : ContDiffAt ℝ 2 H (t : ℂ) := reCLM.contDiff.contDiffAt.comp _ hr.smooth
  refine ⟨hs, _, ?_, real_deriv hs⟩
  intro hz
  exact one_ne_zero ((pair_regular_iff hs imCLM.contDiff.contDiffAt).mp hr 1 hz
    (by rw [imCLM.hasFDerivAt.fderiv, imCLM_apply, one_im]))

end TopologyByExample.FixedPointIndex.Surface
