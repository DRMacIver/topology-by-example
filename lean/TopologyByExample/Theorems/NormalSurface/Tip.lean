/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalSurface.Collapse
public import Mathlib.Tactic.Ring

/-!
# Heights on a new half-line

The new line is to occupy the upper half of an interval. The same
formula controls the adjustment of heights at nearby points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.NormalSurface

open Set
open Filter Topology

/-- Heights assigned on the newly added half-line. -/
def tip (r : ℝ) := (1 + r / (r + 1)) / 2

variable {r s t : ℝ}

theorem tip_lower (h : 0 ≤ r) : 1 / 2 ≤ tip r := by
  unfold tip
  linarith [div_nonneg h (by linarith : 0 ≤ r + 1)]

theorem tip_lt (h : 0 ≤ r) : tip r < 1 := by
  have he : r / (r + 1) < 1 := (div_lt_one (by linarith)).mpr (by linarith)
  unfold tip
  linarith

theorem tip_strict (h : 0 ≤ r) (he : r < s) : tip r < tip s := by
  have hr : r / (r + 1) < s / (s + 1) :=
    (div_lt_div_iff₀ (by linarith) (by linarith)).mpr (by nlinarith)
  unfold tip
  linarith

theorem tip_onto (h : 1 / 2 ≤ t) (ht : t < 1) :
    ∃ r, 0 ≤ r ∧ tip r = t := by
  let a := 2 * t - 1
  have ha : 0 ≤ a := by dsimp [a]; linarith
  have hb : 0 < 1 - a := by dsimp [a]; linarith
  refine ⟨a / (1 - a), div_nonneg ha hb.le, ?_⟩
  have he : a / (1 - a) + 1 = 1 / (1 - a) := by field_simp; ring
  rw [tip, he, div_div_div_cancel_right₀ hb.ne', div_one]
  dsimp [a]
  ring

end TopologyByExample.NormalSurface
