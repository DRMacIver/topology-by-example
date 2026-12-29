/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ApproximatesLinearOn
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Abel

/-!
# Local changes close to the identity

A perturbation of the identity by a strict contraction is a homeomorphism.
In particular a small translation can be prescribed on a smaller ball.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-- Realize a small Lipschitz perturbation as a homeomorphism. -/
theorem perturb (v : E → E) {c : ℝ} (hc : 0 ≤ c) (hc' : c < 1)
    (hv : ∀ x y, ‖v x - v y‖ ≤ c * ‖x - y‖) :
    ∃ g : E ≃ₜ E, ∀ x, g x = x + v x := by
  let e := ContinuousLinearEquiv.refl ℝ E
  have ha : ApproximatesLinearOn (fun x ↦ x + v x) (e : E →L[ℝ] E) univ ⟨c, hc⟩ := by
    intro x _ y _
    change ‖x + v x - (y + v y) - (x - y)‖ ≤ c * ‖x - y‖
    rw [show x + v x - (y + v y) - (x - y) = v x - v y by abel]
    exact hv x y
  rcases subsingleton_or_nontrivial E with h | h
  · exact ⟨Homeomorph.refl E, fun _ ↦ Subsingleton.elim _ _⟩
  have hs : (⟨c, hc⟩ : NNReal) < ‖(e.symm : E →L[ℝ] E)‖₊⁻¹ := by
    change (⟨c, hc⟩ : NNReal) < ‖ContinuousLinearMap.id ℝ E‖₊⁻¹
    simp only [ContinuousLinearMap.nnNorm_id, inv_one]
    exact hc'
  exact ⟨ha.toHomeomorph _ (.inr hs), fun _ ↦ rfl⟩

/-- Translate a small ball around the centre and taper the motion linearly. -/
theorem translate {a v : E} {r : ℝ} (hr : 0 < r) (hv : ‖v‖ < r) :
    ∃ g : E ≃ₜ E, (∀ x, 2 * r ≤ dist x a → g x = x) ∧
      (∀ x, dist x a ≤ r → g x = x + v) := by
  let s (x : E) := min r (max (2 * r - dist x a) 0)
  have hs (x y : E) : |s x - s y| ≤ ‖x - y‖ := by
    refine (abs_min_sub_min_le_max _ _ _ _).trans (max_le ?_ ?_)
    · rw [sub_self, abs_zero]
      exact norm_nonneg _
    · refine (abs_max_sub_max_le_abs _ _ _).trans ?_
      rw [sub_sub_sub_cancel_left, abs_sub_comm, ← dist_eq_norm]
      exact abs_dist_sub_le _ _ _
  obtain ⟨g, hg⟩ := perturb (fun x ↦ s x • (r⁻¹ • v))
    (norm_nonneg (r⁻¹ • v)) (by
      rw [norm_smul, Real.norm_eq_abs, abs_inv, abs_of_pos hr, inv_mul_lt_iff₀ hr, mul_one]
      exact hv) (fun x y ↦ by
      rw [← sub_smul, norm_smul, Real.norm_eq_abs, mul_comm]
      exact mul_le_mul_of_nonneg_left (hs x y) (norm_nonneg _))
  refine ⟨g, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · have he : s x = 0 := by
      unfold s
      rw [max_eq_right (sub_nonpos.mpr hx), min_eq_right hr.le]
    rw [hg, he, zero_smul, add_zero]
  · have he : s x = r := min_eq_left (le_max_of_le_left (by linarith))
    rw [hg, he, smul_inv_smul₀ hr.ne']

end TopologyByExample.FixedPointIndex.Cancellation
