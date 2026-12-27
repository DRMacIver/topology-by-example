/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.AChain

/-!
# Interval root vectors and their weights

Take successive brackets of raising operators along an interval.
Commutators with the diagonal operators telescope. Lowering outside
the interval kills the vector, and sufficiently distant raising
does too by the zero-weight test.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

attribute [local instance 100] LieRing.ofAssociativeRing

namespace AChain

variable {m : ℕ} (R : AChain m ι)

/-- Successive brackets from j to k−1. -/
def up (j : ℕ) : ℕ → Mat ι
  | 0 => 0
  | k + 1 => if j = k then R.e j else ⁅up j k, R.e k⁆

theorem up_short (j : ℕ) : R.up j (j + 1) = R.e j := by rw [up, ite_eq_left rfl]

theorem up_succ {j k : ℕ} (h : j < k) : R.up j (k + 1) = ⁅R.up j k, R.e k⁆ := by
  rw [up, ite_eq_right h.ne]

variable {i j k : ℕ}

theorem diagonal (hi : i < m) (hj : j < k) (hk : k ≤ m) :
    ⁅R.h i, R.up j k⁆ = wt i j k • R.up j k := by
  induction k with
  | zero => omega
  | succ k ih =>
    rcases (Nat.le_of_lt_succ hj).eq_or_lt with rfl | h
    · rw [R.up_short]
      exact R.weight _ hi _ hk
    rw [R.up_succ h, leibniz_lie, ih h (by omega), R.weight _ hi _ hk,
      smul_lie, lie_smul,← add_smul]
    unfold wt
    rw [sub_add_sub_cancel]

theorem lower_out (hi : i < m) (hj : j < k) (hk : k ≤ m) (he : i < j ∨ k ≤ i) :
    ⁅(R.e i)ᴴ, R.up j k⁆ = (0 : Mat ι) := by
  induction k with
  | zero => omega
  | succ k ih =>
    rcases (Nat.le_of_lt_succ hj).eq_or_lt with rfl | h
    · rw [R.up_short, R.lower _ hi _ hk (by omega)]
    rw [R.up_succ h, leibniz_lie, ih h (by omega) (by omega),
      R.lower _ hi _ hk (by omega), zero_lie, lie_zero, zero_add]

theorem raise_far (hi : i < m) (hj : j < k) (hk : k < i) :
    ⁅R.e i, R.up j k⁆ = (0 : Mat ι) := by
  apply R.raise_zero hi
  · rw [R.diagonal hi hj (by omega)]
    have hz : wt i j k = 0 := by
      unfold wt mark
      split_ifs <;> first | omega | simp
    rw [hz, zero_smul]
  · exact R.lower_out hi hj (by omega) (Or.inr hk.le)

theorem end_weight (hj : j < k) (hk : k < m) :
    ⁅R.h k, R.up j k⁆ = -R.up j k := by
  rw [R.diagonal hk hj hk.le]
  have e : wt k j k = -1 := by
    unfold wt mark
    split_ifs <;> first | omega | simp
  rw [e, neg_smul, one_smul]

end AChain

end TopologyByExample.MaltsevCompact.Lie
