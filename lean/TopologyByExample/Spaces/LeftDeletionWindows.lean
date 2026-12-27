/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionMeasure
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Dyadic windows on the left of a point

The sum of the proportions occupied in shrinking windows is
subadditive. Filling any left neighbourhood forces all sufficiently
late terms to equal one.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LeftDeletion

open MeasureTheory ENNReal

namespace Dyadic

noncomputable section

/-- The radius of the window of index n. -/
def radius (n : ℕ) : ℝ := (1 / 2 : ℝ) ^ n

/-- A dyadic window directly below the point. -/
def window (x : ℝ) (n : ℕ) := Ico (x - radius n) x

/-- The total of the occupied fractions of all windows. -/
def cost (x : ℝ) (F : Set ℝ) : ℝ≥0∞ :=
  ∑' n : ℕ, 2 ^ n * volume (F ∩ window x n)

theorem radius_pos (n) : 0 < radius n := by unfold radius; positivity

theorem radius_half (n) : 2 * radius (n + 1) = radius n := by
  unfold radius
  rw [pow_succ]
  linarith

theorem radius_anti : StrictAnti radius := by
  exact strictAnti_nat_of_succ_lt (fun n ↦ by linarith [radius_pos n, radius_half n])

theorem radius_tendsto : Tendsto radius atTop (𝓝 0) :=
  tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)

theorem volume_window (x : ℝ) (n : ℕ) :
    2 ^ n * volume (window x n) = 1 := by
  rw [window, Real.volume_Ico, _root_.sub_sub_cancel]
  have e : (2 : ℝ≥0∞) ^ n = ENNReal.ofReal ((2 : ℝ) ^ n) := by
    rw [ENNReal.ofReal_pow (by norm_num : (0 : ℝ) ≤ 2)]
    norm_num
  rw [e, ← ENNReal.ofReal_mul (by positivity), radius, ← mul_pow]
  norm_num

theorem mono {F G : Set ℝ} {x : ℝ} (h : F ⊆ G) : cost x F ≤ cost x G := by
  exact tsum_le_tsum fun _ ↦ mul_le_mul_right (measure_mono (inter_subset_inter_left _ h)) _

theorem union (F G : Set ℝ) (x : ℝ) : cost x (F ∪ G) ≤ cost x F + cost x G := by
  unfold cost
  rw [← _root_.tsum_add]
  refine tsum_le_tsum fun n ↦ ?_
  rw [union_inter_distrib_right, ← mul_add]
  exact mul_le_mul_right (measure_union_le _ _) _

theorem cost_null {F : Set ℝ} (x : ℝ) (h : volume F = 0) : cost x F = 0 := by
  apply tsum_eq_zero_iff.mpr
  intro i
  rw [measure_mono_null inter_subset_left h, mul_zero]

theorem proper {x a : ℝ} (ha : a < x) : cost x (Ioo a x) = ∞ := by
  by_contra h
  have ht := (ENNReal.summable_toReal (show cost x (Ioo a x) ≠ ∞ from h)).tendsto_atTop_zero
  have he : ∀ᶠ n in atTop, (2 ^ n * volume (Ioo a x ∩ window x n)).toReal = 1 := by
    filter_upwards [radius_tendsto.eventually (gt_mem_nhds (sub_pos.mpr ha))] with n hn
    have hs : window x n ⊆ Ioo a x := by
      intro y hy
      exact ⟨lt_of_lt_of_le (by linarith) hy.1, hy.2⟩
    rw [inter_eq_self_of_subset_right hs, volume_window, toReal_one]
  obtain ⟨i, hi, hi'⟩ := ((ht.eventually (gt_mem_nhds one_pos)).and he).exists
  exact hi.ne hi'

end

end Dyadic

end TopologyByExample.LeftDeletion
