/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Covariant.BoundedAction
public import Mathlib.Analysis.InnerProductSpace.Basic
public import Mathlib.Analysis.Real.Sqrt
import Mathlib.Algebra.Order.Archimedean.Real.Basic

/-!
# A shear obstruction to orthogonal representations

Suppose a sequence of group elements exchanges two pairs of vectors
up to opposite shears in a uniformly bounded linear action. If the
partial sums of the moving vectors have sublinear growth of order √n,
every bounded additive map intertwining this action with an orthogonal
action kills the fixed shear direction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open scoped InnerProductSpace

namespace TopologyByExample.Banach.UniformlyBoundedAction

variable {G K V : Type*} [Group G] [NormedAddCommGroup K] [NormedSpace ℝ K]
    [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- A sequence of shears whose moving directions have controlled partial sums. -/
structure Shears (π : UniformlyBoundedAction G K) where
  /-- The shear direction. -/
  x : K
  /-- A second fixed vector. -/
  y : K
  /-- The moving vectors in the first family. -/
  X : ℕ → K
  /-- The moving vectors in the second family. -/
  Y : ℕ → K
  /-- The transformations implementing the shears. -/
  g : ℕ → G
  /-- The first fixed vector maps to the first moving vector. -/
  act_x : ∀ i, π.act (g i) x = X i
  /-- The second fixed vector maps to a translate of the second moving vector. -/
  act_y : ∀ i, π.act (g i) y = x + Y i
  /-- The corresponding backward shear. -/
  act_Y : ∀ i, π.act (g i) (Y i) = y - X i
  /-- Growth estimate in the first family. -/
  sum_X : ∀ n : ℕ, ‖∑ i ∈ Finset.range n, X i‖ ≤ √(n : ℝ)
  /-- Growth estimate in the second family. -/
  sum_Y : ∀ n : ℕ, ‖∑ i ∈ Finset.range n, Y i‖ ≤ √(n : ℝ)

variable {π : UniformlyBoundedAction G K}

/-- Every bounded additive map into a real Hilbert space with invariant
norm under the group action kills the shear direction. -/
theorem Shears.map_eq_zero (s : π.Shears) (d : K →+ V) {B : ℝ} (hB : 0 ≤ B)
    (hb : ∀ u, ‖d u‖ ≤ B * ‖u‖) (hi : ∀ g u, ‖d (π.act g u)‖ = ‖d u‖) : d s.x = 0 := by
  have he (i : ℕ) :
      ‖d s.x‖ ^ 2 = ⟪d s.y, d (s.X i)⟫_ℝ - ⟪d s.x, d (s.Y i)⟫_ℝ := by
    have h₁ := hi (s.g i) s.x
    have h₂ := congrArg (· ^ 2) (hi (s.g i) s.y)
    have h₃ := congrArg (· ^ 2) (hi (s.g i) (s.Y i))
    rw [s.act_x] at h₁
    rw [s.act_y, map_add, norm_add_sq_real] at h₂
    rw [s.act_Y, map_sub, norm_sub_sq_real, h₁] at h₃
    linarith
  have hsum (n : ℕ) : (n : ℝ) * ‖d s.x‖ ^ 2 ≤
      (‖d s.y‖ + ‖d s.x‖) * B * √(n : ℝ) := by
    have hh := Finset.sum_congr (s₁ := Finset.range n) rfl fun i _ ↦ he i
    rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, Finset.sum_sub_distrib,
      ← inner_sum, ← inner_sum, ← map_sum, ← map_sum] at hh
    rw [hh, add_mul, add_mul, sub_eq_add_neg]
    refine add_le_add ((real_inner_le_norm ..).trans ?_)
      ((neg_le_abs _).trans ((abs_real_inner_le_norm ..).trans ?_))
    · rw [mul_assoc]
      exact mul_le_mul_of_nonneg_left
        ((hb _).trans (mul_le_mul_of_nonneg_left (s.sum_X n) hB)) (norm_nonneg _)
    · rw [mul_assoc]
      exact mul_le_mul_of_nonneg_left
        ((hb _).trans (mul_le_mul_of_nonneg_left (s.sum_Y n) hB)) (norm_nonneg _)
  by_contra hn
  have hp := pow_pos (norm_pos_iff.mpr hn) 2
  obtain ⟨n, ht⟩ := exists_nat_gt ((‖d s.y‖ + ‖d s.x‖) * B / ‖d s.x‖ ^ 2)
  have hn' : 0 < (n : ℝ) := lt_of_le_of_lt (by positivity) ht
  have hh := hsum (n ^ 2)
  rw [Nat.cast_pow, Real.sqrt_sq hn'.le] at hh
  have ht' := mul_lt_mul_of_pos_right ((div_lt_iff₀ hp).mp ht) hn'
  linarith

end TopologyByExample.Banach.UniformlyBoundedAction
