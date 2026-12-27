/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.ChainSpace.ChainProjection
public import Mathlib.Order.Antichain

/-!
# Blocks supported on chains and antichains

On a chain the chain norm is Euclidean. On an antichain it is the
supremum norm. Constant finite blocks exhibit the difference.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Banach.ChainSpace

variable {I : Type*} [PartialOrder I]

/-- The vector equal to a fixed real number on a finite set and zero elsewhere. -/
def block (s : Finset I) (c : ℝ) : ChainSpace I :=
  ∑ i ∈ s, c • single i

open Classical in
@[simp] theorem block_apply (s : Finset I) (c : ℝ) (i : I) :
    block s c i = if i ∈ s then c else 0 := by
  classical
  rw [← eval_apply, block, map_sum]
  simp

/-- The energy of a constant block on a finite set is given by an intersection count. -/
theorem sum_sq_block [DecidableEq I] (s : Finset I) (c : ℝ) (t : Finset I) :
    ∑ i ∈ t, block s c i ^ 2 = ((t ∩ s).card : ℝ) * c ^ 2 := by
  have he : t ∩ s = t.filter (· ∈ s) := by ext; simp
  rw [he, ← nsmul_eq_mul, ← Finset.sum_const, Finset.sum_filter]
  exact Finset.sum_congr rfl fun i _ ↦ by by_cases hi : i ∈ s <;> simp [hi]

/-- A block supported on a chain has squared norm equal to its total energy. -/
theorem norm_sq_block_of_isChain {s : Finset I} (hs : IsChain (· ≤ ·) (s : Set I)) (c : ℝ) :
    ‖block s c‖ ^ 2 = (s.card : ℝ) * c ^ 2 := by
  classical
  apply le_antisymm
  · refine norm_sq_le _ fun t _ ↦ ?_
    rw [sum_sq_block]
    gcongr
    exact Finset.inter_subset_right
  · simpa only [sum_sq_block, Finset.inter_self] using sum_sq_le (block s c) hs

/-- A block supported on an antichain has norm bounded by the absolute value
of the common coordinate, regardless of cardinality. -/
theorem norm_block_of_isAntichain {s : Finset I} (hs : IsAntichain (· ≤ ·) (s : Set I))
    (c : ℝ) : ‖block s c‖ ≤ |c| := by
  classical
  apply le_of_sq_le_sq _ (abs_nonneg _)
  rw [sq_abs]
  refine norm_sq_le _ fun t ht ↦ ?_
  have hcard : (t ∩ s).card ≤ 1 := by
    rw [Finset.card_le_one_iff_subsingleton, Finset.coe_inter]
    exact inter_subsingleton_of_isChain_of_isAntichain ht hs
  rw [sum_sq_block]
  exact mul_le_of_le_one_left (sq_nonneg _) (by exact_mod_cast hcard)

end TopologyByExample.Banach.ChainSpace
