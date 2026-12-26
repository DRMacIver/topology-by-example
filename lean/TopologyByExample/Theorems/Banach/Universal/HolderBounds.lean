/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Universal.Holder

/-!
# Intervals of admissible Hölder values

The values at finitely many points restrict the value at a further
point to a closed interval. Its endpoints vary continuously with the
old values. The strict triangle inequality for the square root distance
ensures this interval always has positive length at a new point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.Banach.holderCube

variable {X : Type*} [MetricSpace X] (x : ℕ → X) (f : holderCube X) (z : X)

/-- Lower endpoint imposed at `z` by the first `n` values of `f`. -/
noncomputable def lower : ℕ → ℝ
  | 0 => 0
  | n + 1 => max (lower n) (f.val (x n) - √(dist (x n) z))

/-- Upper endpoint imposed at `z` by the first `n` values of `f`. -/
noncomputable def upper : ℕ → ℝ
  | 0 => 1
  | n + 1 => min (upper n) (f.val (x n) + √(dist (x n) z))

/-- The lower endpoint depends continuously on the function. -/
theorem continuous_lower (n : ℕ) : Continuous (fun g : holderCube X ↦ lower x g z n) := by
  induction n with
  | zero => exact continuous_const
  | succ n ih =>
    exact ih.max (((continuous_apply (x n)).comp continuous_subtypeVal).sub continuous_const)

/-- The upper endpoint depends continuously on the function. -/
theorem continuous_upper (n : ℕ) : Continuous (fun g : holderCube X ↦ upper x g z n) := by
  induction n with
  | zero => exact continuous_const
  | succ n ih =>
    exact ih.min (((continuous_apply (x n)).comp continuous_subtypeVal).add continuous_const)

/-- The lower constraint is the conjunction of all lower bounds. -/
theorem lower_le_iff (n : ℕ) (r : ℝ) :
    lower x f z n ≤ r ↔ 0 ≤ r ∧ ∀ i < n, f.val (x i) - √(dist (x i) z) ≤ r := by
  induction n with
  | zero => simp [lower]
  | succ n ih => rw [lower, max_le_iff, ih, Nat.forall_lt_succ_right, and_assoc]

/-- The upper constraint is the conjunction of all upper bounds. -/
theorem le_upper_iff (n : ℕ) (r : ℝ) :
    r ≤ upper x f z n ↔ r ≤ 1 ∧ ∀ i < n, r ≤ f.val (x i) + √(dist (x i) z) := by
  induction n with
  | zero => simp [upper]
  | succ n ih => rw [upper, le_min_iff, ih, Nat.forall_lt_succ_right, and_assoc]

private theorem lower_lt_iff (n : ℕ) (r : ℝ) :
    lower x f z n < r ↔ 0 < r ∧ ∀ i < n, f.val (x i) - √(dist (x i) z) < r := by
  induction n with
  | zero => simp [lower]
  | succ n ih => rw [lower, max_lt_iff, ih, Nat.forall_lt_succ_right, and_assoc]

private theorem lt_upper_iff (n : ℕ) (r : ℝ) :
    r < upper x f z n ↔ r < 1 ∧ ∀ i < n, r < f.val (x i) + √(dist (x i) z) := by
  induction n with
  | zero => simp [upper]
  | succ n ih => rw [upper, lt_min_iff, ih, Nat.forall_lt_succ_right, and_assoc]

/-- Every value belongs to the interval prescribed by the previous samples. -/
theorem mem_bounds (n : ℕ) : f.val z ∈ Icc (lower x f z n) (upper x f z n) := by
  rw [mem_Icc, lower_le_iff, le_upper_iff]
  refine ⟨⟨(f.property.1 _).1, fun i _ ↦ ?_⟩, (f.property.1 _).2, fun i _ ↦ ?_⟩
  · linarith [f.property.2 (x i) z]
  · linarith [f.property.2 z (x i), dist_comm (x i) z,
      congrArg Real.sqrt (dist_comm (x i) z)]

/-- Agreement at the old points determines both endpoints. -/
theorem bounds_congr {g : holderCube X} {n : ℕ}
    (h : ∀ i < n, f.val (x i) = g.val (x i)) :
    lower x f z n = lower x g z n ∧ upper x f z n = upper x g z n := by
  induction n with
  | zero => exact ⟨rfl, rfl⟩
  | succ n ih =>
    obtain ⟨h₀, he⟩ := Nat.forall_lt_succ_right.mp h
    obtain ⟨hl, hu⟩ := ih h₀
    simp [lower, upper, hl, hu, he]

/-- At any new point the permitted interval has positive length. -/
theorem lower_lt_upper {n : ℕ} (hz : ∀ i < n, x i ≠ z) :
    lower x f z n < upper x f z n := by
  have hp (i : ℕ) (hi : i < n) := Real.sqrt_pos.mpr (dist_pos.mpr (hz i hi))
  rw [lower_lt_iff, lt_upper_iff]
  refine ⟨⟨zero_lt_one, fun i hi ↦ add_pos_of_nonneg_of_pos (f.property.1 _).1 (hp i hi)⟩,
    fun i hi ↦ (lt_upper_iff _ _ _ _ _).mpr ⟨?_, fun j hj ↦ ?_⟩⟩
  · exact (sub_lt_self _ (hp i hi)).trans_le (f.property.1 _).2
  · have h := sqrt_dist_triangle_lt (hz i hi) (hz j hj).symm
    rw [dist_comm z (x j)] at h
    linarith [f.property.2 (x i) (x j)]

end TopologyByExample.Banach.holderCube
