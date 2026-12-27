/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.RadialBounds
import Mathlib.Tactic.Linarith

/-!
# Retraction onto a variable closed ball

Clipping the norm along each ray retracts the space onto a closed ball.
The map is Lipschitz jointly in the vector and radius, and commutes with
scaling when the radius is scaled by the absolute value of the scalar.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open NormedSpace

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Truncate the norm at a prescribed radius, leaving the direction unchanged.
Negative radii give the zero vector. -/
def radialClamp (r : ℝ) (x : E) : E := min (max r 0) ‖x‖ • normalize x

/-- The new norm is the original norm clipped at the nonnegative part of the radius. -/
theorem norm_radialClamp (r : ℝ) (x : E) :
    ‖radialClamp r x‖ = min (max r 0) ‖x‖ := by
  by_cases hx : x = 0
  · simp [hx, radialClamp]
  rw [radialClamp, norm_smul, norm_normalize hx, mul_one, Real.norm_of_nonneg
    (le_min (le_max_right _ _) (norm_nonneg _))]

/-- The image is in the prescribed ball for nonnegative radii. -/
theorem norm_radialClamp_le {r : ℝ} (hr : 0 ≤ r) (x : E) : ‖radialClamp r x‖ ≤ r := by
  rw [norm_radialClamp, max_eq_left hr]
  exact min_le_left _ _

/-- Every point of the prescribed closed ball is fixed. -/
theorem radialClamp_of_norm_le {r : ℝ} {x : E} (hx : ‖x‖ ≤ r) : radialClamp r x = x := by
  rw [radialClamp, min_eq_right (hx.trans (le_max_left _ _)), norm_smul_normalize]

/-- Clipping commutes with negation. -/
@[simp] theorem radialClamp_neg (r : ℝ) (x : E) : radialClamp r (-x) = -radialClamp r x := by
  simp [radialClamp]

/-- Joint homogeneity under nonnegative scaling. -/
theorem radialClamp_smul_of_nonneg {c : ℝ} (hc : 0 ≤ c) (r : ℝ) (x : E) :
    radialClamp (c * r) (c • x) = c • radialClamp r x := by
  rcases hc.eq_or_lt with h | h
  · simp [← h, radialClamp]
  rw [radialClamp, radialClamp, norm_smul, Real.norm_of_nonneg hc,
    normalize_smul_of_pos h, ← mul_smul, mul_min_of_nonneg _ _ hc,
    mul_max_of_nonneg _ _ hc, mul_zero]

/-- Scaling the radius by the norm of the scalar handles all real scalars. -/
theorem radialClamp_smul (c r : ℝ) (x : E) :
    radialClamp (‖c‖ * r) (c • x) = c • radialClamp r x := by
  rcases le_total 0 c with h | h
  · rw [Real.norm_of_nonneg h, radialClamp_smul_of_nonneg h]
  have he := radialClamp_smul_of_nonneg (neg_nonneg.mpr h) r (-x)
  rw [neg_smul, smul_neg, neg_neg, radialClamp_neg, neg_smul, smul_neg, neg_neg] at he
  rwa [Real.norm_of_nonpos h]

/-- A uniform estimate on the change of both the radius and the input. -/
theorem dist_radialClamp_le {x y : E} {r t δ : ℝ} (hr : |r - t| ≤ δ) (hx : dist x y ≤ δ) :
    dist (radialClamp r x) (radialClamp t y) ≤ 3 * δ := by
  have hm : |min (max r 0) ‖x‖ - min (max t 0) ‖y‖| ≤ δ :=
    (abs_min_sub_min_le_max _ _ _ _).trans (max_le
      ((abs_max_sub_max_le_abs _ _ _).trans hr)
      ((abs_norm_sub_norm_le _ _).trans ((dist_eq_norm _ _).symm.trans_le hx)))
  refine (dist_smul_normalize_le _ _ _ (le_min (le_max_right _ _) (norm_nonneg _))
    (min_le_right _ _)).trans ?_
  linarith

/-- Clipping is jointly 3-Lipschitz in the radius and vector. -/
theorem lipschitz_radialClamp : LipschitzWith 3 (fun p : ℝ × E ↦ radialClamp p.1 p.2) := by
  refine LipschitzWith.of_dist_le_mul fun p q ↦ ?_
  rw [NNReal.coe_ofNat, Prod.dist_eq, Real.dist_eq]
  exact dist_radialClamp_le (le_max_left _ _) (le_max_right _ _)

/-- Retraction onto the centred closed ball with a Lipschitz bound
independent of the radius. -/
theorem exists_lipschitz_closedBall_retraction {r : ℝ} (hr : 0 ≤ r) :
    ∃ f : E → Metric.closedBall (0 : E) r, LipschitzWith 3 f ∧
      ∀ x : Metric.closedBall (0 : E) r, f x.val = x := by
  have hm (x : E) : radialClamp r x ∈ Metric.closedBall 0 r :=
    mem_closedBall_zero_iff.mpr (norm_radialClamp_le hr _)
  refine ⟨fun x ↦ ⟨_, hm x⟩, LipschitzWith.of_dist_le_mul fun x y ↦ ?_,
    fun x ↦ Subtype.ext (radialClamp_of_norm_le (mem_closedBall_zero_iff.mp x.property))⟩
  rw [NNReal.coe_ofNat]
  exact dist_radialClamp_le (by rw [sub_self, abs_zero]; exact dist_nonneg) le_rfl

end TopologyByExample.Banach
