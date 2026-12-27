/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.Ramp
public import Mathlib.Topology.Algebra.InfiniteSum.Real

/-!
# Dividing the interval into steps of variable width

The number of steps is locally bounded. This lets the width respond to
the desired accuracy at different points of a noncompact sphere.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.Banach.Shrinking

variable (A : Type*) [TopologicalSpace A]

/-- Control the increment in height at a point by a positive continuous function. -/
structure Steps where
  /-- Pointwise upper bound for the increment. -/
  β : A → ℝ
  cont : Continuous β
  pos : ∀ a, 0 < β a

variable {A}

namespace Steps

variable (d : Steps A)

/-- The total height allotted to the first n ramps. -/
def cap (a : A) (n : ℕ) : ℝ := min 1 (n * d.β a)

/-- The coefficient of ramp number n. -/
def width (a : A) (n : ℕ) : ℝ := d.cap a (n + 1) - d.cap a n

theorem continuous_cap (n : ℕ) : Continuous fun a ↦ d.cap a n :=
  continuous_const.min (continuous_const.mul d.cont)

theorem continuous_width (n : ℕ) : Continuous fun a ↦ d.width a n :=
  (d.continuous_cap _).sub (d.continuous_cap _)

theorem cap_zero (a : A) : d.cap a 0 = 0 := by simp [cap]

theorem cap_mono (a : A) : Monotone (d.cap a) := fun _ _ h ↦
  min_le_min_left _ (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr h) (d.pos _).le)

theorem cap_mem (a : A) (n : ℕ) : d.cap a n ∈ I :=
  ⟨(d.cap_zero a).ge.trans (d.cap_mono a (Nat.zero_le _)), min_le_left _ _⟩

theorem width_nonneg (a : A) (n : ℕ) : 0 ≤ d.width a n :=
  sub_nonneg.mpr (d.cap_mono a (Nat.le_succ _))

theorem width_le (a : A) (n : ℕ) : d.width a n ≤ d.β a := by
  simp only [width, cap, Nat.cast_add, Nat.cast_one, add_mul, one_mul, sub_le_iff_le_add']
  rcases le_total 1 (n * d.β a) with h | h
  · rw [min_eq_left h]
    exact (min_le_left _ _).trans (le_add_of_nonneg_right (d.pos _).le)
  · rw [min_eq_right h]
    exact min_le_right _ _

theorem cap_add_two_le (a : A) (n : ℕ) :
    d.cap a (n + 2) ≤ d.cap a n + 2 * d.β a := by
  have h := d.width_le a n
  have h' := d.width_le a (n + 1)
  unfold width at h h'
  linarith

theorem sum_width (a : A) (n : ℕ) :
    ∑ i ∈ Finset.range n, d.width a i = d.cap a n := by
  rw [show d.width a = fun i ↦ d.cap a (i + 1) - d.cap a i from rfl,
    Finset.sum_range_sub, d.cap_zero, sub_zero]

theorem exists_saturation (a : A) :
    ∃ n, ∀ᶠ b in 𝓝 a, ∀ i ≥ n, d.cap b i = 1 := by
  obtain ⟨n, hn⟩ := exists_nat_gt (1 / d.β a)
  refine ⟨n, ?_⟩
  filter_upwards [(isOpen_lt continuous_const
    (continuous_const.mul d.cont)).mem_nhds ((div_lt_iff₀ (d.pos _)).mp hn)] with b hb
  intro i hi
  exact min_eq_left (le_trans (le_of_lt hb)
    (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr hi) (d.pos _).le))

end Steps

end TopologyByExample.Banach.Shrinking
