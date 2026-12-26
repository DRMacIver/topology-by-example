/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Homogenize
import Mathlib.Tactic.Ring

/-!
# Lipschitz estimates for radial extensions

Although normalization need not be continuous at zero, multiplication
by a radius bounded by the original norm gives uniform control. In
particular a Lipschitz section of a bounded linear map can be made
homogeneous with a loss of at most a factor of three.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function NormedSpace
open scoped NNReal

namespace TopologyByExample.Banach

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- Change the direction and then the radius. -/
theorem dist_smul_le_of_nonneg {r : ℝ} (hr : 0 ≤ r) (t : ℝ) (u v : E) :
    dist (r • u) (t • v) ≤ r * dist u v + |r - t| * ‖v‖ := by
  refine (dist_triangle _ (r • v) _).trans_eq ?_
  rw [dist_smul₀, Real.norm_of_nonneg hr, dist_eq_norm (r • v), ← sub_smul, norm_smul,
    Real.norm_eq_abs]

/-- A weighted version of the Lipschitz estimate for normalization, including at zero. -/
theorem norm_mul_dist_normalize_le (x y : E) :
    ‖x‖ * dist (normalize x) (normalize y) ≤ 2 * dist x y := by
  have h : dist (‖y‖ • normalize y) (‖x‖ • normalize y) ≤ dist x y := by
    rw [dist_eq_norm, ← sub_smul, norm_smul, Real.norm_eq_abs, abs_sub_comm]
    exact (mul_le_of_le_one_right (abs_nonneg _) (norm_normalize_le_one _)).trans
      ((abs_norm_sub_norm_le x y).trans_eq (dist_eq_norm _ _).symm)
  have he := dist_triangle (‖x‖ • normalize x) (‖y‖ • normalize y) (‖x‖ • normalize y)
  rw [dist_smul₀, Real.norm_of_nonneg (norm_nonneg _)] at he
  rw [two_mul]
  exact he.trans (add_le_add (by rw [norm_smul_normalize, norm_smul_normalize]) h)

/-- When both radii are bounded by the respective norms, one can control the
distance after changing the radii without a positive lower bound on the norms. -/
theorem dist_smul_normalize_le {r : ℝ} (t : ℝ) (x y : E) (hr : 0 ≤ r) (hx : r ≤ ‖x‖) :
    dist (r • normalize x) (t • normalize y) ≤ 2 * dist x y + |r - t| :=
  (dist_smul_le_of_nonneg hr t _ _).trans (add_le_add
    ((mul_le_mul_of_nonneg_right hx dist_nonneg).trans (norm_mul_dist_normalize_le x y))
    (mul_le_of_le_one_right (abs_nonneg _) (norm_normalize_le_one _)))

variable {f : E → F} {C : ℝ≥0}

omit [NormedSpace ℝ E] in
/-- Taking the odd part does not increase a Lipschitz constant. -/
theorem lipschitz_oddPart (hf : LipschitzWith C f) : LipschitzWith C (oddPart f) := by
  have hn : LipschitzWith 1 (fun x : E ↦ -x) := isometry_neg.lipschitzWith
  have h := hf.sub (hf.comp hn)
  rw [mul_one] at h
  refine LipschitzWith.of_dist_le_mul fun x y ↦ ?_
  rw [oddPart, oddPart, dist_smul₀, Real.norm_of_nonneg (by positivity)]
  apply (inv_mul_le_iff₀ (by norm_num : (0 : ℝ) < 2)).mpr
  rw [two_mul, ← add_mul, ← NNReal.coe_add]
  exact h.dist_le_mul x y

/-- Radially extend a Lipschitz map which preserves zero. -/
theorem lipschitz_radialExtension (hf : LipschitzWith C f) (hz : f 0 = 0) :
    LipschitzWith (3 * C) (radialExtension f) := by
  have hb (y : E) : ‖f (normalize y)‖ ≤ C := by
    have h := hf.dist_le_mul (normalize y) 0
    rw [hz, dist_zero_right, dist_zero_right] at h
    exact h.trans (mul_le_of_le_one_right C.coe_nonneg (norm_normalize_le_one _))
  refine LipschitzWith.of_dist_le_mul fun x y ↦ ?_
  have hd : |‖x‖ - ‖y‖| ≤ dist x y := by rw [dist_eq_norm]; exact abs_norm_sub_norm_le _ _
  refine (dist_smul_le_of_nonneg (norm_nonneg x) ‖y‖ _ _).trans ?_
  have h := mul_le_mul_of_nonneg_left
    (hf.dist_le_mul (normalize x) (normalize y)) (norm_nonneg x)
  rw [mul_left_comm] at h
  refine (add_le_add (h.trans (mul_le_mul_of_nonneg_left (norm_mul_dist_normalize_le x y)
    C.coe_nonneg)) (mul_le_mul hd (hb y) (norm_nonneg _) dist_nonneg)).trans_eq ?_
  norm_num
  ring

/-- A Lipschitz section of a real linear map can be chosen real-homogeneous. -/
theorem exists_lipschitz_homogeneous_section (q : F →L[ℝ] E)
    (hf : LipschitzWith C f) (hr : RightInverse f q) :
    ∃ s : E → F, LipschitzWith (3 * C) s ∧ RightInverse s q ∧
      ∀ (r : ℝ) (x : E), s (r • x) = r • s x :=
  ⟨_, lipschitz_radialExtension (lipschitz_oddPart hf) (oddPart_zero f),
    rightInverse_radialExtension_oddPart f hr, radialExtension_oddPart_smul f⟩

end TopologyByExample.Banach
