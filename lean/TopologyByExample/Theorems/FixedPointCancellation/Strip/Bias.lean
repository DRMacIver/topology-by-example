/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Band
public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Gauge
import Mathlib.Tactic.Linarith

/-!
# A signed horizontal correction

Use opposite signs on either side of the plane of the axis. Truncation
at half the available room keeps the horizontal Lipschitz constant
below one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {ν : ℝ → ℝ}

variable {r R s t z : ℝ}

/-- Maximum magnitude of the horizontal bias. -/
def capacity (r R t s : ℝ) := max (roomAt r R s t) 0 / 2

theorem capacity_nonneg (r R t s : ℝ) : 0 ≤ capacity r R t s :=
  div_nonneg (le_max_right _ _) (by norm_num)

theorem capacity_bound (r s : ℝ) (hR : 0 < R) (ht : 0 ≤ t) : capacity r R t s ≤ R := by
  have h₁ : roomAt r R s t ≤ R := (min_le_right _ _).trans (sub_le_self _ ht)
  exact (half_le_self (le_max_right _ _)).trans (max_le h₁ hR.le)

theorem capacity_lipschitz (r R t s u : ℝ) :
    |capacity r R t s - capacity r R t u| ≤ |s - u| / 2 := by
  rw [capacity, capacity, ← sub_div, abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 2)]
  exact div_le_div_of_nonneg_right
    ((abs_max_sub_max_le_abs _ _ _).trans (roomAt_lipschitz _ _ _ _ _)) (by norm_num)

/-- Signed bias to subtract from the horizontal coordinate. -/
def bias (ν : ℝ → ℝ) (r R t z s : ℝ) :=
  min (capacity r R t s) (ν (max z 0)) - min (capacity r R t s) (ν (max (-z) 0))

theorem Gauge.bias_pos (h : Gauge ν) (r R t s : ℝ) (hz : 0 ≤ z) :
    bias ν r R t z s = min (capacity r R t s) (ν z) := by
  rw [bias, max_eq_left hz, max_eq_right (neg_nonpos.mpr hz), h.zero,
    min_eq_right (capacity_nonneg _ _ _ _), sub_zero]

theorem Gauge.bias_neg (h : Gauge ν) (r R t s : ℝ) (hz : z ≤ 0) :
    bias ν r R t z s = -min (capacity r R t s) (ν (-z)) := by
  rw [bias, max_eq_right hz, max_eq_left (neg_nonneg.mpr hz), h.zero,
    min_eq_right (capacity_nonneg _ _ _ _), zero_sub]

theorem Gauge.bias_zero (h : Gauge ν) (r R t s : ℝ) : bias ν r R t 0 s = 0 := by
  rw [h.bias_pos _ _ _ _ le_rfl, h.zero, min_eq_right (capacity_nonneg _ _ _ _)]

theorem Gauge.bias_abs (h : Gauge ν) (r R t z s : ℝ) :
    |bias ν r R t z s| = min (capacity r R t s) (ν |z|) := by
  rcases le_total 0 z with hz | hz
  · rw [h.bias_pos _ _ _ _ hz, abs_of_nonneg hz,
      abs_of_nonneg (le_min (capacity_nonneg _ _ _ _) (h.nonneg hz))]
  rw [h.bias_neg _ _ _ _ hz, abs_neg, abs_of_nonpos hz,
    abs_of_nonneg (le_min (capacity_nonneg _ _ _ _) (h.nonneg (neg_nonneg.mpr hz)))]

theorem Gauge.bias_off (h : Gauge ν) (z : ℝ) (hs : roomAt r R s t ≤ 0) :
    bias ν r R t z s = 0 := by
  rw [← abs_eq_zero, h.bias_abs, capacity, max_eq_right hs, zero_div,
    min_eq_left (h.nonneg (abs_nonneg _))]

theorem Gauge.bias_lipschitz (h : Gauge ν) (r R t z s u : ℝ) :
    |bias ν r R t z s - bias ν r R t z u| ≤ |s - u| / 2 := by
  have hm (x : ℝ) :
      |min (capacity r R t s) x - min (capacity r R t u) x| ≤ |s - u| / 2 := by
    refine (abs_min_sub_min_le_max _ _ _ _).trans ?_
    rw [sub_self, abs_zero]
    exact max_le (capacity_lipschitz _ _ _ _ _) (div_nonneg (abs_nonneg _) (by norm_num))
  rcases le_total 0 z with hz | hz
  · rw [h.bias_pos _ _ _ _ hz, h.bias_pos _ _ _ _ hz]
    exact hm _
  rw [h.bias_neg _ _ _ _ hz, h.bias_neg _ _ _ _ hz, neg_sub_neg, abs_sub_comm]
  exact hm _

end TopologyByExample.FixedPointIndex.Cancellation
