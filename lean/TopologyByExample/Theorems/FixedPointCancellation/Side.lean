/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Rotation
public import TopologyByExample.Theorems.FixedPointCancellation.Tail
import TopologyByExample.Theorems.FixedPointCancellation.Scalar
import Mathlib.Tactic.Linarith

/-!
# The two end models of a cancellation strip

The left end starts with an expanding scalar, the right with a
contracting one. Both admit the same horizontal shear. The vertical
increment rises at the left end and falls at the right end.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

/-- Coordinates grouped into the plane of motion and its transverse space. -/
abbrev D (n : ℕ) := (ℝ × ℝ) × Sweep.V n

/-- The ends of the interval used for cancellation. -/
inductive Side where
  /-- The expanding, negative-index end. -/
  | left
  /-- The contracting, positive-index end. -/
  | right
  deriving DecidableEq

/-- Scalar representative in the first coordinate. -/
def Side.ratio : Side → ℝ
  | .left => 2
  | .right => 1 / 2

/-- Slope of the vertical displacement along the axis. -/
def Side.rise : Side → ℝ
  | .left => 1 / 4
  | .right => -(1 / 4)

/-- Scalar contribution to the fixed point index. -/
def Side.charge : Side → ℚ
  | .left => -1
  | .right => 1

/-- The two-dimensional endpoint formula. -/
def Side.plane (d : Side) (a : ℝ) := block2 1 (1 / 4) d.rise a

/-- The diagonal first block. -/
def Side.diagonal (d : Side) (a : ℝ) := (scalar d.ratio).prodMap (scalar a)

/-- Interpolating to the endpoint model avoids singularity and all
nonzero fixed vectors, regardless of the second scalar sign. -/
theorem Side.strip_leg (d : Side) {a : ℝ} (ha : a = 1 / 2 ∨ a = -(1 / 2)) :
    Leg (d.diagonal a) (d.plane a) := by
  rintro t ⟨ht, ht'⟩
  unfold diagonal plane
  rw [← block2_diag, blend_block2]
  have ht₂ : t ^ 2 ≤ 1 := by nlinarith
  have ht₃ : 0 < (1 - t) + t ^ 2 := by nlinarith [sq_nonneg (t - 1 / 2)]
  cases d <;> rcases ha with rfl | rfl <;>
    apply regular_block2 <;> norm_num [ratio, rise] <;> intro h <;> nlinarith

/-- Every regular two-dimensional block can be put into one of the
two diagonal forms, allowing both signs in the second coordinate. -/
theorem Regular.two {A : ℝ × ℝ →ₗ[ℝ] ℝ × ℝ} (h : Regular A) :
    ∃ (d : Side) (a : ℝ), (a = 1 / 2 ∨ a = -(1 / 2)) ∧ Connects A (d.diagonal a) := by
  obtain ⟨P, a, hp, ha, h'⟩ := h.peel
  obtain ⟨r, hr, hleg⟩ := hp.scalar_leg
  have h'' := h'.trans (hleg.connects.prod_left (half_regular ha))
  rcases hr with rfl | rfl | rfl
  · exact ⟨.right, -a, by rcases ha with rfl | rfl <;> norm_num,
      h''.trans (turn_negative ha)⟩
  · exact ⟨.right, a, ha, h''⟩
  · exact ⟨.left, a, ha, h''⟩

/-- Normalize the two distinguished coordinates and contract the rest. -/
theorem Regular.normal {n : ℕ}
    {A : (ℝ × ℝ) × Sweep.V n →ₗ[ℝ] (ℝ × ℝ) × Sweep.V n} (h : Regular A) :
    ∃ (d : Side) (a : ℝ) (T : Sweep.V n →ₗ[ℝ] Sweep.V n),
      (a = 1 / 2 ∨ a = -(1 / 2)) ∧ Regular T ∧ Contracts T ∧
        Connects A ((d.diagonal a).prodMap T) := by
  obtain ⟨P, T, hp, ht, hT, h'⟩ := h.peel_tail
  obtain ⟨d, a, ha, h''⟩ := hp.two
  exact ⟨d, a, T, ha, ht, hT, h'.trans (h''.prod_left ht)⟩

end TopologyByExample.FixedPointIndex.Cancellation
