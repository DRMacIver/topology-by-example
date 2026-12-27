/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Closed
public import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv

/-!
# The matrix logarithm near the identity

Apply the strict inverse function theorem in the full space of
matrices. This also records a uniform first-order estimate for every
pair of sufficiently small exponents.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

theorem derivative_exp : HasStrictFDerivAt (exp : Mat ι → Mat ι)
    ((ContinuousLinearEquiv.refl ℝ (Mat ι)) : Mat ι →L[ℝ] Mat ι) 0 :=
  hasStrictFDerivAt_exp_zero

/-- A local logarithm, used only near the identity. -/
def localLog : Mat ι → Mat ι := derivative_exp.localInverse _ _ _

theorem log_one : localLog (1 : Mat ι) = 0 := by
  simpa only [exp_zero, localLog] using! (derivative_exp (ι := ι)).localInverse_apply_image

theorem log_exp : ∀ᶠ X : Mat ι in 𝓝 0, localLog (exp X) = X :=
  derivative_exp.eventually_left_inverse

theorem exp_log : ∀ᶠ g : Mat ι in 𝓝 1, exp (localLog g) = g := by
  simpa only [exp_zero, localLog] using!
    (derivative_exp (ι := ι)).eventually_right_inverse

theorem derivative_log : HasStrictFDerivAt (localLog : Mat ι → Mat ι)
    (1 : Mat ι →L[ℝ] Mat ι) 1 := by
  simpa only [exp_zero, localLog] using! (derivative_exp (ι := ι)).to_localInverse

theorem log_continuous : ∀ᶠ g : Mat ι in 𝓝 1, ContinuousAt localLog g := by
  let e := (derivative_exp (ι := ι)).toOpenPartialHomeomorph exp
  have h : (1 : Mat ι) ∈ e.target := by
    simpa only [exp_zero,e] using!
      (derivative_exp (ι := ι)).image_mem_toOpenPartialHomeomorph_target
  exact (eventually_mem_set.mpr (e.open_target.mem_nhds h)).mono
    (fun _ hg ↦ e.continuousAt_symm hg)

theorem log_tendsto : Tendsto (localLog : Mat ι → Mat ι) (𝓝 1) (𝓝 0) := by
  simpa only [log_one] using (derivative_log (ι := ι)).continuousAt.tendsto

theorem exp_close : ∃ s ∈ 𝓝 (0 : Mat ι), ∀ X ∈ s, ∀ Y ∈ s,
    ‖exp X - exp Y - (X - Y)‖ ≤ 1 / 2 * ‖X - Y‖ := by
  obtain ⟨s,hs,h⟩ := (derivative_exp (ι := ι)).approximates_deriv_on_nhds
    (c := 1 / 2) (.inr (by norm_num))
  exact ⟨s,hs,fun X hx Y hy ↦ by simpa using! h X hx Y hy⟩

end TopologyByExample.MaltsevCompact.Lie
