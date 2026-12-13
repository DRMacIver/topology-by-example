/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0768.Energy

/-!
# Ball sizes for the Newtonian capacity example

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0768

open Set Metric MeasureTheory
open scoped ENNReal

/-- Sum of the radii in a level. -/
def budget : ℝ := 1 / 1000000

/-- Number of positions along an axis in level n. -/
def size (n : ℕ) : ℕ := 2 ^ (n + 1)

/-- Indices of the balls at a fixed level. -/
abbrev Cell (n : ℕ) := Fin (size n) × Fin (size n)

/-- Radius of a ball at level n in the given norm. -/
def rad (n : ℕ) : ℝ := budget / (size n : ℝ) ^ 2

variable {E : Type} [NormedAddCommGroup E]

/-- Closed support of one ball at the given centre. -/
def tile {n : ℕ} (p : Cell n → E) (i : Cell n) := closedBall (p i) (rad n)

/-- A slightly larger open ball. -/
def enlarged {n : ℕ} (p : Cell n → E) (i : Cell n) := ball (p i) (1.01 * rad n)

theorem size_pos (n : ℕ) : 0 < size n := by unfold size; positivity

theorem budget_pos : 0 < budget := by norm_num [budget]

theorem rad_pos (n : ℕ) : 0 < rad n := by
  have := size_pos n
  have := budget_pos
  unfold rad
  positivity

end TopologyByExample.OpenProblems.Solutions.TbeOp0768
