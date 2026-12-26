/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpPiLine
public import Mathlib.Analysis.SpecialFunctions.Sigmoid
public import Mathlib.Data.Nat.Pairing

/-!
# An interpolated family of shrinking cubes

Place a cube of width 1/(n+1) over each integer n. At the vertex n+2,
sample a point on a previous segment and fit a new cube inside the
interpolated one there. Its exact location within that older cube is
prescribed by a sequence of samples. Also copy every previous marker
by interpolation and turn on a fresh marker for this vertex.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set

public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.CpPi

/-- A sample specifies a position on a segment and the position of a
smaller cube within the interpolated cube. -/
abbrev Sample := unitInterval × (ℝ → ℝ)

/-- The sequence used in the construction will have dense range. -/
abbrev Data := ℕ → Sample

/-- The width of the cube at a vertex. -/
@[expose] def width (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

theorem width_pos (n : ℕ) : 0 < width n := by unfold width; positivity

theorem width_anti : Antitone width := by
  intro m n h
  exact one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right h 1)

/-- The segment on which the new vertex samples the previous curve. -/
@[expose] def start (n : ℕ) : ℕ := n.unpair.1

/-- Sample the sequence with unboundedly many repetitions. -/
@[expose] def sample (d : Data) (n : ℕ) : Sample := d n.unpair.2.unpair.1

theorem start_le (n : ℕ) : start n ≤ n := Nat.unpair_left_le n

/-- Interpolation along the segment selected at step n. -/
@[expose] def old (d : Data) (n : ℕ) (f : ℕ → ℝ) : ℝ :=
  (1 - (sample d n).1.val) * f (start n) + (sample d n).1.val * f (start n + 1)

private def build (d : Data) (x y : ℝ) (next : ℕ → ℝ → ℝ) (m : ℕ) : ℝ :=
  Nat.strongRecOn m fun k prev ↦
    match k with
    | 0 => x
    | 1 => y
    | n + 2 =>
      next n ((1 - (sample d n).1.val) * prev (start n) (by have := start_le n; omega) +
        (sample d n).1.val * prev (start n + 1) (by have := start_le n; omega))

private theorem build_step (d : Data) (x y : ℝ) (next : ℕ → ℝ → ℝ) (n : ℕ) :
    build d x y next (n + 2) = next n (old d n (build d x y next)) := by
  unfold build
  rw [Nat.strongRecOn_eq]
  rfl

/-- The marker of vertex j, recorded at every vertex of the curve. -/
def marker (d : Data) (j : ℕ) : ℕ → ℝ :=
  build d (if j = 0 then 1 else 0) (if j = 1 then 1 else 0)
    (fun n z ↦ if j = n + 2 then 1 else z)

/-- The lower corner of the cubes, one real sequence per coordinate. -/
def corner (d : Data) (x : ℝ) : ℕ → ℝ :=
  build d 0 0 fun n z ↦
    z + (old d n width - width (n + 2)) * Real.sigmoid ((sample d n).2 x)

theorem marker_zero (d : Data) (j : ℕ) :
    marker d j 0 = if j = 0 then 1 else 0 := by
  rw [marker, build, Nat.strongRecOn_eq]

theorem marker_one (d : Data) (j : ℕ) :
    marker d j 1 = if j = 1 then 1 else 0 := by
  rw [marker, build, Nat.strongRecOn_eq]

theorem marker_step (d : Data) (j n : ℕ) (h : j ≠ n + 2) :
    marker d j (n + 2) = old d n (marker d j) := by
  unfold marker
  rw [build_step, ite_eq_right h]

theorem marker_self (d : Data) (j : ℕ) : marker d j j = 1 := by
  match j with
  | 0 => rw [marker_zero, ite_eq_left rfl]
  | 1 => rw [marker_one, ite_eq_left rfl]
  | n + 2 => rw [marker, build_step, ite_eq_left rfl]

theorem marker_before (d : Data) (j n : ℕ) (h : n < j) : marker d j n = 0 := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    match n with
    | 0 => rw [marker_zero, ite_eq_right h.ne']
    | 1 => rw [marker_one, ite_eq_right h.ne']
    | n + 2 =>
      have := start_le n
      rw [marker_step d j n h.ne', old, ih (start n) (by omega) (by omega),
        ih (start n + 1) (by omega) (by omega), mul_zero, mul_zero, add_zero]

theorem corner_zero (d : Data) (x : ℝ) : corner d x 0 = 0 := by
  rw [corner, build, Nat.strongRecOn_eq]

theorem corner_one (d : Data) (x : ℝ) : corner d x 1 = 0 := by
  rw [corner, build, Nat.strongRecOn_eq]

theorem corner_step (d : Data) (x : ℝ) (n : ℕ) :
    corner d x (n + 2) = old d n (corner d x) +
      (old d n width - width (n + 2)) * Real.sigmoid ((sample d n).2 x) := by
  unfold corner
  rw [build_step]

end TopologyByExample.OpenProblems.Resolved.CpPi
