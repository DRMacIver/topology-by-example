/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Group.Real
import Mathlib.Tactic.Linarith

/-!
# A forward shift of the unit interval

A piecewise linear map with slopes two and one half at the ends
extends across short exterior intervals by two further linear pieces.
Minima and maxima give a single strictly increasing formula.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

variable {R s : ℝ}

/-- An increasing line map supported in the interval from −R to 1+R. -/
def advance (R s : ℝ) : ℝ :=
  max (min (2 * s) ((1 + s) / 2)) (min s (max ((s - R) / 2) (2 * s - 1 - R)))

theorem advance_strict (R : ℝ) : StrictMono (advance R) := by
  intro s t hst
  unfold advance
  exact max_lt_max (min_lt_min (by linarith) (by linarith))
    (min_lt_min hst (max_lt_max (by linarith) (by linarith)))

theorem advance_low (hr : 0 < R) (hs : s ≤ -R) : advance R s = s := by
  unfold advance
  rw [min_eq_left (show s ≤ max ((s - R) / 2) (2 * s - 1 - R) from
    le_max_of_le_left (by linarith))]
  exact max_eq_right ((min_le_left _ _).trans (by linarith))

theorem advance_high (hr : 0 < R) (hs : 1 + R ≤ s) : advance R s = s := by
  unfold advance
  rw [min_eq_left (show s ≤ max ((s - R) / 2) (2 * s - 1 - R) from
    le_max_of_le_right (by linarith))]
  exact max_eq_right ((min_le_right _ _).trans (by linarith))

theorem advance_start (hr : 0 < R) : ∀ᶠ s in 𝓝 (0 : ℝ), advance R s = 2 * s := by
  filter_upwards [Ioo_mem_nhds (show -R / 3 < 0 by linarith)
    (show (0 : ℝ) < 1 / 3 by norm_num)] with s hs
  obtain ⟨hl, hu⟩ := hs
  rw [advance, min_eq_left (by linarith)]
  exact max_eq_left ((min_le_right _ _).trans (max_le (by linarith) (by linarith)))

theorem advance_finish (hr : 0 < R) : ∀ᶠ s in 𝓝 (1 : ℝ), advance R s = (1 + s) / 2 := by
  filter_upwards [Ioo_mem_nhds (show (1 : ℝ) / 3 < 1 by norm_num)
    (show 1 < 1 + 2 * R / 3 by linarith)] with s hs
  obtain ⟨hl, hu⟩ := hs
  rw [advance, min_eq_right (by linarith)]
  exact max_eq_left ((min_le_right _ _).trans (max_le (by linarith) (by linarith)))

theorem advance_lt (R : ℝ) (hs : s ∈ Ioo (0 : ℝ) 1) : s < advance R s :=
  lt_of_lt_of_le (lt_min (by linarith [hs.1]) (by linarith [hs.2])) (le_max_left _ _)

theorem advance_bound (hr : 0 < R) (s : ℝ) : |advance R s - s| ≤ 1 + 2 * R := by
  by_cases hl : s ≤ -R
  · rw [advance_low hr hl, sub_self, abs_zero]
    linarith
  by_cases hu : 1 + R ≤ s
  · rw [advance_high hr hu, sub_self, abs_zero]
    linarith
  have hl' := (advance_strict R).monotone (not_le.mp hl).le
  have hu' := (advance_strict R).monotone (not_le.mp hu).le
  rw [advance_low hr le_rfl] at hl'
  rw [advance_high hr le_rfl] at hu'
  exact abs_le.mpr ⟨by linarith, by linarith⟩

end TopologyByExample.FixedPointIndex.Cancellation.Three
