/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.IsometricSMul
public import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.Tactic.Linarith

/-!
# Paths sampled by independent increments

The first letter specifies the starting point. Each subsequent letter acts on the left
to produce the next vertex. Multiplying the vertices by a second path transforms the
increments by separate two-sided translations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.PathAmenability

/-- A starting point and `n` successive increments. -/
abbrev Word (K : Type) (n : ℕ) := Fin (n + 1) → K

variable {K : Type} [Group K] {n : ℕ}

/-- Positions of the walk, held constant past the last vertex. -/
def vertex (w : Word K n) : ℕ → K
  | 0 => w 0
  | i + 1 => if h : i < n then w ⟨i + 1, Nat.succ_lt_succ h⟩ * vertex w i else vertex w i

/-- The right-hand multiplier uses the previous vertex of the translating path. -/
def previous (a : ℕ → K) : ℕ → K
  | 0 => 1
  | i + 1 => a i

/-- The prescribed change of variables on the increments. -/
def shiftWord (a : ℕ → K) (w : Word K n) : Word K n :=
  fun i ↦ a i * w i * (previous a i)⁻¹

theorem vertex_succ (w : Word K n) {i : ℕ} (hi : i < n) :
    vertex w (i + 1) = w ⟨i + 1, Nat.succ_lt_succ hi⟩ * vertex w i := by
  rw [vertex, dite_eq_left hi]

/-- The letters telescope, yielding exactly the prescribed translation at each vertex. -/
theorem vertex_shift (a : ℕ → K) (w : Word K n) {i : ℕ} (hi : i ≤ n) :
    vertex (shiftWord a w) i = a i * vertex w i := by
  induction i with
  | zero => simp [vertex, shiftWord, previous]
  | succ i ih =>
    rw [vertex_succ _ hi, vertex_succ _ hi, ih (Nat.le_of_succ_le hi)]
    simp only [shiftWord, previous, mul_assoc, inv_mul_cancel_left]

section Continuity

variable [TopologicalSpace K] [IsTopologicalGroup K]

theorem continuous_vertex (n i : ℕ) : Continuous (fun w : Word K n ↦ vertex w i) := by
  induction i with
  | zero => exact continuous_apply _
  | succ i ih =>
    by_cases h : i < n
    · simp only [vertex_succ _ h]
      exact (continuous_apply _).mul ih
    simp only [vertex, dite_eq_right h]
    exact ih

theorem continuous_shift (a : ℕ → K) (n : ℕ) : Continuous (@shiftWord K _ n a) :=
  continuous_pi fun _ ↦ (continuous_const.mul (continuous_apply _)).mul continuous_const

end Continuity

variable [MetricSpace K] [IsIsometricSMul Kᵐᵒᵖ K]

/-- The successive increments of the walk have size less than `r`. -/
def Short (w : Word K n) (r : ℝ) : Prop :=
  ∀ i < n, dist (vertex w i) (vertex w (i + 1)) < r

theorem short_of_steps (w : Word K n) {r : ℝ}
    (h : ∀ i : Fin (n + 1), i ≠ 0 → dist (w i) 1 < r) : Short w r := by
  intro i hi
  rw [vertex_succ _ hi, dist_comm]
  convert h ⟨i + 1, Nat.succ_lt_succ hi⟩ (by simp) using 1
  conv_rhs => rw [← dist_mul_right _ _ (vertex w i), one_mul]

variable [IsIsometricSMul K K]

/-- A slowly varying translation keeps all steps small. -/
theorem Short.shift {w : Word K n} {r d : ℝ} (h : Short w r) (a : ℕ → K)
    (ha : ∀ i < n, dist (a i) (a (i + 1)) ≤ d) : Short (shiftWord a w) (r + d) := by
  intro i hi
  rw [vertex_shift _ _ hi.le, vertex_shift _ _ hi]
  refine (dist_triangle _ (a i * vertex w (i + 1)) _).trans_lt ?_
  rw [dist_mul_left, dist_mul_right]
  exact add_lt_add_of_lt_of_le (h i hi) (ha i hi)

end TopologyByExample.PathAmenability
