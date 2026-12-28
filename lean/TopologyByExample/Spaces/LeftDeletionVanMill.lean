/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionWindows
import Mathlib.Tactic.Linarith

/-!
# The dyadic deletion rule of van Mill

The preimage of the next window is contained in the current one.
The Lipschitz bound controls the image measure, so the weighted
sum remains finite.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LeftDeletion

open MeasureTheory
open scoped ENNReal

namespace Dyadic

variable {x : ℝ} {F : Set ℝ} {h : ℝ ≃ₜ ℝ}

theorem shift (hm : StrictMono h) (hi : LipschitzWith 2 h.symm)
    (n : ℕ) {y : ℝ} (hy : h y ∈ window (h x) (n + 1)) : y ∈ window x n := by
  obtain ⟨hl, hr⟩ := hy
  have hxy := hm.lt_iff_lt.mp hr
  have ht := hi.dist_le_mul (h x) (h y)
  rw [h.symm_apply_apply, h.symm_apply_apply, Real.dist_eq, Real.dist_eq,
    abs_of_nonneg (sub_nonneg.mpr hxy.le), abs_of_nonneg (sub_nonneg.mpr hr.le)] at ht
  norm_num at ht
  exact ⟨by linarith [radius_half n], hxy⟩

theorem transport (hf : cost x F < ∞) (hm : StrictMono h)
    (hl : LipschitzWith 2 h) (hi : LipschitzWith 2 h.symm) :
    cost (h x) (h '' F) < ∞ := by
  let f (n : ℕ) := (2 : ℝ≥0∞) ^ n * volume (h '' F ∩ window (h x) n)
  have hz : f 0 ≠ ∞ := by
    have hle : f 0 ≤ 1 := (mul_le_mul_right (measure_mono inter_subset_right) _).trans_eq
      (volume_window (h x) 0)
    exact (hle.trans_lt ENNReal.one_lt_top).ne
  have hs (n : ℕ) :
      f (n + 1) ≤ 4 * ((2 : ℝ≥0∞) ^ n * volume (F ∩ window x n)) := by
    have hm' : h '' F ∩ window (h x) (n + 1) ⊆ h '' (F ∩ window x n) := by
      rintro _ ⟨⟨y, hy, rfl⟩, hy'⟩
      exact ⟨y, ⟨hy, shift hm hi n hy'⟩, rfl⟩
    unfold f
    refine (mul_le_mul_right ((measure_mono hm').trans (image_bound hl _)) _).trans_eq ?_
    rw [pow_succ]
    ring
  have ht : ∑' n : ℕ, f (n + 1) ≤ 4 * cost x F := by
    unfold cost
    rw [← ENNReal.tsum_mul_left]
    exact tsum_le_tsum hs
  refine lt_top_iff_ne_top.mpr fun he ↦ ?_
  have he' := ENNReal.tsum_add_one_eq_top (show ∑' n, f n = ∞ from he) hz
  exact (ht.trans_lt (ENNReal.mul_lt_top (by norm_num) hf)).ne he'

end Dyadic

/-- Van Mill's dyadic summability condition, tested on nested windows. -/
noncomputable def vanMill : Rule where
  small x F := Dyadic.cost x F < ∞
  mono h k := (Dyadic.mono h).trans_lt k
  union h k := (Dyadic.union _ _ _).trans_lt (ENNReal.add_lt_top.mpr ⟨h, k⟩)
  countable := by
    intro x F hf
    rw [Dyadic.cost_null x (hf.measure_zero volume)]
    exact ENNReal.zero_lt_top
  proper h k := k.ne (Dyadic.proper h)
  transport hf _ hm hl hi := Dyadic.transport hf hm hl hi

end TopologyByExample.LeftDeletion
