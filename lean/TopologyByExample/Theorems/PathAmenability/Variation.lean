/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PathAmenability.Weight
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Comparing weighted averages

Differences of bounded observables need only be controlled on the support of the weight.
A change of density can instead be controlled by the integral of the squared difference
of the square roots.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology MeasureTheory

namespace TopologyByExample.PathAmenability

noncomputable section

variable {Ω : Type} [TopologicalSpace Ω] [MeasurableSpace Ω] [BorelSpace Ω]
  [CompactSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ]

namespace Weight

variable (u v : Weight μ)

/-- Average with respect to the probability density specified by `u`. -/
def eval (F : Ω → ℝ) : ℝ := ∫ x, u.root x ^ 2 * F x ∂μ

theorem integrable {F : Ω → ℝ} (hF : Measurable F) {M : ℝ} (hb : ∀ x, |F x| ≤ M) :
    Integrable (fun x ↦ u.root x ^ 2 * F x) μ :=
  (integrable_cont (u.cont.pow 2)).mul_bdd (c := M) hF.aestronglyMeasurable
    (Eventually.of_forall fun x ↦ by rw [Real.norm_eq_abs]; exact hb x)

theorem eval_le {F : Ω → ℝ} {M : ℝ} (hb : ∀ x, |F x| ≤ M) : |u.eval F| ≤ M := by
  rw [eval, ← Real.norm_eq_abs]
  have hi : Integrable (fun x ↦ u.root x ^ 2 * M) μ :=
    integrable_cont ((u.cont.pow _).mul continuous_const)
  refine (norm_integral_le_of_norm_le hi (Eventually.of_forall fun x ↦ ?_)).trans_eq ?_
  · rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (sq_nonneg _)]
    exact mul_le_mul_of_nonneg_left (hb x) (sq_nonneg _)
  rw [integral_mul_const, u.mass, one_mul]

/-- Compare on the support only. -/
theorem eval_diff {F G : Ω → ℝ} (hF : Measurable F) (hG : Measurable G) {M d : ℝ}
    (h1 : ∀ x, |F x| ≤ M) (h2 : ∀ x, |G x| ≤ M)
    (hd : ∀ x, u.root x ≠ 0 → |F x - G x| ≤ d) :
    |u.eval F - u.eval G| ≤ d := by
  rw [eval, eval, ← integral_sub (u.integrable hF h1) (u.integrable hG h2), ← Real.norm_eq_abs]
  have hi : Integrable (fun x ↦ u.root x ^ 2 * d) μ :=
    integrable_cont ((u.cont.pow _).mul continuous_const)
  refine (norm_integral_le_of_norm_le hi (Eventually.of_forall fun x ↦ ?_)).trans_eq ?_
  · rw [Real.norm_eq_abs, ← mul_sub, abs_mul, abs_of_nonneg (sq_nonneg _)]
    by_cases hx : u.root x = 0
    · simp [hx]
    exact mul_le_mul_of_nonneg_left (hd x hx) (sq_nonneg _)
  rw [integral_mul_const, u.mass, one_mul]

private theorem real_bound (a b t : ℝ) :
    t * |a ^ 2 - b ^ 2| ≤ (a - b) ^ 2 + t ^ 2 * (a ^ 2 + b ^ 2) := by
  have h' : 0 ≤ t ^ 2 * (a ^ 2 + b ^ 2) := by positivity
  rcases le_total (a ^ 2) (b ^ 2) with h | h
  · rw [abs_of_nonpos (sub_nonpos.mpr h)]
    linarith only [h', sq_nonneg (a - b + t * a), sq_nonneg (a - b + t * b)]
  rw [abs_of_nonneg (sub_nonneg.mpr h)]
  linarith only [h', sq_nonneg (a - b - t * a), sq_nonneg (a - b - t * b)]

/-- A bound on total variation in terms of squared distance of the roots. -/
theorem variation {F : Ω → ℝ} (hF : Measurable F) {M t : ℝ}
    (hb : ∀ x, |F x| ≤ M) (ht : 0 ≤ t) :
    t * |u.eval F - v.eval F| ≤
      ((∫ x, (u.root x - v.root x) ^ 2 ∂μ) + 2 * t ^ 2) * M := by
  have hd : Integrable (fun x ↦ (u.root x - v.root x) ^ 2) μ :=
    integrable_cont ((u.cont.sub v.cont).pow _)
  have he : Integrable (fun x ↦ u.root x ^ 2 + v.root x ^ 2) μ :=
    integrable_cont ((u.cont.pow _).add (v.cont.pow _))
  have hw : Integrable (fun x ↦ t ^ 2 * (u.root x ^ 2 + v.root x ^ 2)) μ := he.const_mul _
  have hi : Integrable (fun x ↦ ((u.root x - v.root x) ^ 2 +
      t ^ 2 * (u.root x ^ 2 + v.root x ^ 2)) * M) μ := (hd.add hw).mul_const _
  rw [eval, eval, ← integral_sub (u.integrable hF hb) (v.integrable hF hb),
    ← abs_of_nonneg ht, ← abs_mul, ← integral_const_mul, ← Real.norm_eq_abs]
  refine (norm_integral_le_of_norm_le hi (Eventually.of_forall fun x ↦ ?_)).trans_eq ?_
  · rw [Real.norm_eq_abs, ← sub_mul, ← mul_assoc, abs_mul, abs_mul, abs_of_nonneg ht]
    exact mul_le_mul (real_bound _ _ _) (hb x) (abs_nonneg _) (by positivity)
  have hu : Integrable (fun x ↦ u.root x ^ 2) μ := integrable_cont (u.cont.pow _)
  have hv : Integrable (fun x ↦ v.root x ^ 2) μ := integrable_cont (v.cont.pow _)
  rw [integral_mul_const, integral_add hd hw, integral_const_mul, integral_add hu hv,
    u.mass, v.mass, abs_of_nonneg ht]
  ring

end Weight

end

end TopologyByExample.PathAmenability
