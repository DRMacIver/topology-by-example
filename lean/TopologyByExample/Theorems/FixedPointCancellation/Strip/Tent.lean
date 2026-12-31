/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.Linarith

/-!
# The two slopes of a cancellation strip

The signed height is linear on each of two half-lines, positive
between its zeroes and strictly negative beyond them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

/-- Height of the upper edge, continued linearly past each endpoint. -/
def tent (s : ℝ) : ℝ := min (s / 4) ((1 - s) / 4)

theorem tent_continuous : Continuous tent := by unfold tent; fun_prop

theorem tent_left {s : ℝ} (h : s ≤ 1 / 2) : tent s = s / 4 :=
  min_eq_left (by linarith)

theorem tent_right {s : ℝ} (h : 1 / 2 ≤ s) : tent s = (1 - s) / 4 :=
  min_eq_right (by linarith)

@[simp] theorem tent_zero : tent 0 = 0 := by norm_num [tent]

@[simp] theorem tent_one : tent 1 = 0 := by norm_num [tent]

theorem tent_pos {s : ℝ} (h : s ∈ Ioo (0 : ℝ) 1) : 0 < tent s :=
  lt_min (by linarith [h.1]) (by linarith [h.2])

theorem tent_neg {s : ℝ} (h : s ∉ Icc (0 : ℝ) 1) : tent s < 0 := by
  apply lt_of_not_ge
  intro h'
  have h'' := le_min_iff.mp h'
  exact h ⟨by linarith [h''.1], by linarith [h''.2]⟩

theorem tent_le_one {s : ℝ} (h : s ≤ 1) : tent s ≤ 1 :=
  (min_le_left _ _).trans (by linarith)

end TopologyByExample.FixedPointIndex.Cancellation
