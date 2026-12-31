/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.SignChoice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Adjusting a height function to prescribed simple crossings

A scalar guide prescribes a sign on each complementary interval.
The correction is stationary near each model crossing and wherever
the prescribed sign already holds with sufficient margin.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {δ : ℝ}

/-- Raise a value to the positive guide or lower it to the negative
guide, limiting the size of the required threshold. -/
def adjust (δ q u : ℝ) : ℝ :=
  if 0 ≤ q then max u (min q δ) else min u (max q (-δ))

theorem adjust_ne (hδ : 0 < δ) {q : ℝ} (hq : q ≠ 0) (u : ℝ) :
    adjust δ q u ≠ 0 := by
  unfold adjust
  split
  next h => exact (lt_of_lt_of_le (lt_min (lt_of_le_of_ne h (Ne.symm hq)) hδ)
    (le_max_right _ _)).ne'
  next h => exact (lt_of_le_of_lt (min_le_right _ _)
    (max_lt (lt_of_not_ge h) (neg_neg_of_pos hδ))).ne

theorem adjust_eq (hδ : 0 < δ) {d a b : ℝ} (h : 0 < a * (b - a)) :
    adjust δ (d * a) (d * b) = d * b := by
  unfold adjust
  by_cases hd : d = 0
  · simp [hd, hδ.le]
  have hp : 0 < d * a * (d * b - d * a) := by
    rw [show d * a * (d * b - d * a) = d^2 * (a*(b-a)) by ring]
    exact mul_pos (sq_pos_of_ne_zero hd) h
  rcases mul_pos_iff.mp hp with hp | hp
  · rw [ite_eq_left hp.1.le, max_eq_left ((min_le_left _ _).trans (sub_pos.mp hp.2).le)]
  rw [ite_eq_right hp.1.not_ge, min_eq_left ((sub_neg.mp hp.2).le.trans (le_max_left _ _))]

theorem adjust_bound (hδ : 0 < δ) {q u w : ℝ} (hw : |u - w| < δ)
    (ha : 2 * δ ≤ |w| → 0 < w * q) : |adjust δ q u - u| ≤ 4 * δ := by
  rw [abs_lt] at hw
  unfold adjust
  rcases lt_or_ge |w| (2 * δ) with h | h
  · rw [abs_lt] at h
    rw [abs_le]
    split <;> constructor <;> grind
  rcases mul_pos_iff.mp (ha h) with h' | h'
  · rw [abs_of_pos h'.1] at h
    rw [ite_eq_left h'.2.le, max_eq_left ((min_le_right _ _).trans (by linarith)),
      sub_self, abs_zero]
    linarith
  rw [abs_of_neg h'.1] at h
  rw [ite_eq_right h'.2.not_ge, min_eq_left (le_trans (by linarith : u ≤ -δ) (le_max_right _ _)),
    sub_self, abs_zero]
  linarith

variable {X : Type*} [TopologicalSpace X] {K : Set X} {x : X} {p q v : X → ℝ}

/-- The prescription agrees with a transverse local model near a zero
when the model slope is twice the guide slope. -/
theorem eventually_adjust_eq (hδ : 0 < δ) {u : X → ℝ} (hu : Continuous u)
    (hne : u x ≠ 0) (hq : ∀ y, q y = (p y - p x) * u y)
    (hv : ∀ᶠ y in 𝓝[K] x, v y = (p y - p x) * (2 * u x)) :
    ∀ᶠ y in 𝓝[K] x, adjust δ (q y) (v y) = v y := by
  have h : 0 < u x * (2 * u x - u x) := by
    rw [show 2 * u x - u x = u x by ring]
    exact mul_self_pos.mpr hne
  have ht := (hu.mul (continuous_const.sub hu)).continuousAt.eventually
    (lt_mem_nhds h)
  filter_upwards [hv, ht.filter_mono nhdsWithin_le_nhds] with y hy hy'
  rw [hq, hy]
  exact adjust_eq hδ hy'

theorem continuous_adjust (hq : Continuous q) (hv : Continuous v)
    (h : q x = 0 → ∀ᶠ y in 𝓝[K] x, adjust δ (q y) (v y) = v y)
    (hx : x ∈ K) : ContinuousWithinAt (fun y ↦ adjust δ (q y) (v y)) K x := by
  rcases lt_trichotomy (q x) 0 with h' | h' | h'
  · apply ((hv.min (hq.max (continuous_const (y := -δ)))).continuousWithinAt).congr_of_eventuallyEq
    · filter_upwards [(hq.continuousAt.eventually
        (gt_mem_nhds h')).filter_mono nhdsWithin_le_nhds] with y hy
      exact ite_eq_right (not_le_of_gt hy)
    · exact ite_eq_right (not_le_of_gt h')
  · exact hv.continuousWithinAt.congr_of_eventuallyEq (h h')
      ((h h').self_of_nhdsWithin hx)
  · apply ((hv.max (hq.min (continuous_const (y := δ)))).continuousWithinAt).congr_of_eventuallyEq
    · filter_upwards [(hq.continuousAt.eventually
        (lt_mem_nhds h')).filter_mono nhdsWithin_le_nhds] with y hy
      exact ite_eq_left (le_of_lt hy)
    · exact ite_eq_left h'.le

end TopologyByExample.FixedPointIndex.Cancellation
