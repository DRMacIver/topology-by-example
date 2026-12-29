/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.RCLike.Real
public import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Tactic.FieldSimp

/-!
# Normalizing a positively homogeneous homeomorphism

A positive homogeneous map preserving the origin may be adjusted
along rays to preserve every centred sphere. At the origin continuity
follows directly from the norm identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Restore the original norm along each ray. -/
def normalizeRay (f : E ≃ₜ E) (x : E) : E := (‖x‖ / ‖f x‖) • f x

theorem normalizeRay_norm {f : E ≃ₜ E} (h₀ : f 0 = 0) (x : E) :
    ‖normalizeRay f x‖ = ‖x‖ := by
  by_cases hx : x = 0
  · simp [hx, normalizeRay]
  have hn : ‖f x‖ ≠ 0 := norm_ne_zero_iff.mpr (fun h ↦ hx (f.injective (h.trans h₀.symm)))
  rw [normalizeRay, norm_smul, Real.norm_eq_abs, abs_of_nonneg (by positivity),
    div_mul_cancel₀ _ hn]

theorem continuous_normalizeRay {f : E ≃ₜ E} (h₀ : f 0 = 0) : Continuous (normalizeRay f) := by
  refine continuous_iff_continuousAt.mpr fun x ↦ ?_
  by_cases hx : x = 0
  · subst x
    rw [ContinuousAt, show normalizeRay f 0 = 0 by simp [normalizeRay],
      tendsto_zero_iff_norm_tendsto_zero]
    simp only [normalizeRay_norm h₀]
    simpa using continuous_norm.tendsto (0 : E)
  have hn : ‖f x‖ ≠ 0 := norm_ne_zero_iff.mpr (fun h ↦ hx (f.injective (h.trans h₀.symm)))
  exact (continuous_norm.continuousAt.div f.continuous.norm.continuousAt hn).smul
    f.continuous.continuousAt

theorem normalize_inverse {f : E ≃ₜ E} (h₀ : f 0 = 0)
    (hh : ∀ t : ℝ, 0 < t → ∀ x, f.symm (t • x) = t • f.symm x)
    (x : E) : normalizeRay f.symm (normalizeRay f x) = x := by
  by_cases hx : x = 0
  · simp [hx, normalizeRay]
  have hx' := norm_pos_iff.mpr hx
  have hf := norm_pos_iff.mpr (show f x ≠ 0 from fun h ↦ hx (f.injective (h.trans h₀.symm)))
  let t := ‖x‖ / ‖f x‖
  have ht : 0 < t := div_pos hx' hf
  have hs : f.symm (normalizeRay f x) = t • x := by
    rw [normalizeRay, hh t ht, f.symm_apply_apply]
  rw [normalizeRay, normalizeRay_norm h₀, hs, norm_smul,
    Real.norm_eq_abs, abs_of_pos ht, smul_smul,
    show ‖x‖ / (t * ‖x‖) * t = (1:ℝ) by field_simp, one_smul]

/-- A positive homogeneous homeomorphism with its radial scaling removed. -/
def normalizeHomeomorph (f : E ≃ₜ E) (h₀ : f 0 = 0)
    (hh : ∀ t : ℝ, 0 < t → ∀ x, f (t • x) = t • f x) : E ≃ₜ E where
  toFun := normalizeRay f
  invFun := normalizeRay f.symm
  left_inv := normalize_inverse h₀ (fun t ht x ↦ f.symm_apply_eq.mpr
    (by rw [hh t ht, f.apply_symm_apply]))
  right_inv := normalize_inverse (f.symm_apply_eq.mpr h₀.symm) hh
  continuous_toFun := continuous_normalizeRay h₀
  continuous_invFun := continuous_normalizeRay (f.symm_apply_eq.mpr h₀.symm)

end TopologyByExample.FixedPointIndex.Cancellation
