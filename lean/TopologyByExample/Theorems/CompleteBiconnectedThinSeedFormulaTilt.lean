/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedFormulaKernel
public import Mathlib.Analysis.Normed.Group.FunctionSeries

/-!
# A continuous increasing tilt with prescribed vertical tangents

A summable positive combination of translated signed square roots is
continuous and strictly increasing. At every prescribed center its own
summand gives a square-root lower bound on the increment, without cancellation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample.Conj5ThinSeed

/-- The compact interval containing all horizontal coordinates. -/
abbrev BaseInterval := Icc (0 : ℝ) 1

/-- A summable superposition of translated signed square roots. -/
def tilt (b : ℕ → BaseInterval) (w : ℕ → ℝ) (x : BaseInterval) : ℝ :=
  ∑' j, w j * signedRoot ((x : ℝ) - b j)

/-- Each translated root has magnitude at most one on the unit interval. -/
theorem root_term_bound (x y : BaseInterval) : |signedRoot ((x : ℝ) - y)| ≤ 1 := by
  apply abs_signedRoot_le_one
  rw [abs_le]
  constructor <;> linarith [x.property.1, x.property.2, y.property.1, y.property.2]

/-- Nonnegative summable weights dominate the root series pointwise. -/
theorem summable_tilt_terms (b : ℕ → BaseInterval) {w : ℕ → ℝ}
    (hw : ∀ j, 0 ≤ w j) (hs : Summable w) (x : BaseInterval) :
    Summable (fun j ↦ w j * signedRoot ((x : ℝ) - b j)) := by
  apply hs.of_norm_bounded
  intro j
  rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (hw j)]
  exact (mul_le_mul_of_nonneg_left (root_term_bound x (b j)) (hw j)).trans_eq (mul_one _)

/-- Uniform summability makes the tilt continuous. -/
theorem continuous_tilt (b : ℕ → BaseInterval) {w : ℕ → ℝ}
    (hw : ∀ j, 0 ≤ w j) (hs : Summable w) : Continuous (tilt b w) := by
  apply continuous_tsum (fun j ↦ continuous_const.mul
    (continuous_signedRoot.comp (continuous_subtypeVal.sub continuous_const))) hs
  intro j x
  change ‖w j * signedRoot ((x : ℝ) - b j)‖ ≤ w j
  rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (hw j)]
  exact (mul_le_mul_of_nonneg_left (root_term_bound x (b j)) (hw j)).trans_eq (mul_one _)

/-- The tilt has magnitude at most the sum of its weights. -/
theorem abs_tilt_le (b : ℕ → BaseInterval) {w : ℕ → ℝ}
    (hw : ∀ j, 0 ≤ w j) (hs : Summable w) (x : BaseInterval) :
    |tilt b w x| ≤ ∑' j, w j := by
  rw [← Real.norm_eq_abs, tilt]
  apply tsum_of_norm_bounded hs.hasSum
  intro j
  rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (hw j)]
  exact (mul_le_mul_of_nonneg_left (root_term_bound x (b j)) (hw j)).trans_eq (mul_one _)

/-- Every summand increases with the horizontal coordinate. -/
theorem monotone_tilt (b : ℕ → BaseInterval) {w : ℕ → ℝ}
    (hw : ∀ j, 0 ≤ w j) (hs : Summable w) : Monotone (tilt b w) := by
  intro x y hxy
  exact Summable.tsum_le_tsum
    (fun j ↦ mul_le_mul_of_nonneg_left
      (strictMono_signedRoot.monotone (sub_le_sub_right (show (x : ℝ) ≤ y from hxy) _))
        (hw j))
    (summable_tilt_terms b hw hs x) (summable_tilt_terms b hw hs y)

/-- A single increment is a lower bound for the increment of the whole tilt. -/
theorem tilt_increment_lower (b : ℕ → BaseInterval) {w : ℕ → ℝ}
    (hw : ∀ j, 0 ≤ w j) (hs : Summable w) {x y : BaseInterval} (hxy : x ≤ y) (j : ℕ) :
    w j * (signedRoot ((y : ℝ) - b j) - signedRoot ((x : ℝ) - b j)) ≤
      tilt b w y - tilt b w x := by
  have hsy := summable_tilt_terms b hw hs y
  have hsx := summable_tilt_terms b hw hs x
  have h := (hsy.sub hsx).le_tsum j (fun i _ ↦ sub_nonneg.mpr
    (mul_le_mul_of_nonneg_left
      (strictMono_signedRoot.monotone (sub_le_sub_right (show (x : ℝ) ≤ y from hxy) _))
        (hw i)))
  rw [hsy.tsum_sub hsx] at h
  simpa only [mul_sub, tilt] using h

/-- A positive weight makes the tilt strictly increasing. -/
theorem strictMono_tilt (b : ℕ → BaseInterval) {w : ℕ → ℝ}
    (hw : ∀ j, 0 ≤ w j) (hs : Summable w) {j : ℕ} (hj : 0 < w j) :
    StrictMono (tilt b w) := by
  intro x y hxy
  have hp : 0 < w j * (signedRoot ((y : ℝ) - b j) -
      signedRoot ((x : ℝ) - b j)) := mul_pos hj
    (sub_pos.mpr (strictMono_signedRoot
      (sub_lt_sub_right (show (x : ℝ) < y from hxy) _)))
  have hl := tilt_increment_lower b hw hs hxy.le j
  linarith

/-- At its own center a summand gives a square-root lower bound from the right. -/
theorem tilt_right_lower (b : ℕ → BaseInterval) {w : ℕ → ℝ}
    (hw : ∀ j, 0 ≤ w j) (hs : Summable w) (j : ℕ) {x : BaseInterval} (hx : b j ≤ x) :
    w j * Real.sqrt ((x : ℝ) - b j) ≤ tilt b w x - tilt b w (b j) := by
  simpa only [sub_self, signedRoot_zero, sub_zero,
    signedRoot_of_nonneg (sub_nonneg.mpr (show (b j : ℝ) ≤ x from hx))] using
      tilt_increment_lower b hw hs hx j

/-- At its own center a summand gives a square-root lower bound from the left. -/
theorem tilt_left_lower (b : ℕ → BaseInterval) {w : ℕ → ℝ}
    (hw : ∀ j, 0 ≤ w j) (hs : Summable w) (j : ℕ) {x : BaseInterval} (hx : x ≤ b j) :
    w j * Real.sqrt ((b j : ℝ) - x) ≤ tilt b w (b j) - tilt b w x := by
  have h := tilt_increment_lower b hw hs hx j
  rw [sub_self, signedRoot_zero, zero_sub,
    signedRoot_of_nonpos (sub_nonpos.mpr (show (x : ℝ) ≤ b j from hx)),
    neg_neg, neg_sub] at h
  exact h

/-- Every prescribed center has a two-sided square-root increment bound. -/
theorem tilt_abs_lower (b : ℕ → BaseInterval) {w : ℕ → ℝ}
    (hw : ∀ j, 0 ≤ w j) (hs : Summable w) (j : ℕ) (x : BaseInterval) :
    w j * Real.sqrt |(x : ℝ) - b j| ≤ |tilt b w x - tilt b w (b j)| := by
  rcases le_total (b j) x with hx | hx
  · rw [abs_of_nonneg (sub_nonneg.mpr (show (b j : ℝ) ≤ x from hx)),
      abs_of_nonneg (sub_nonneg.mpr (monotone_tilt b hw hs hx))]
    exact tilt_right_lower b hw hs j hx
  · rw [abs_of_nonpos (sub_nonpos.mpr (show (x : ℝ) ≤ b j from hx)), neg_sub,
      abs_of_nonpos (sub_nonpos.mpr (monotone_tilt b hw hs hx)), neg_sub]
    exact tilt_left_lower b hw hs j hx

end TopologyByExample.Conj5ThinSeed
