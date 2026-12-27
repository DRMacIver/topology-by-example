/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Lowering

/-!
# The raising formulas on a unit chain

At an adjacent position the interval extends by one, with a sign
depending on the endpoint. Applying the opposite lowering operator
suffices to check the left-hand extension and the remaining cases.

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

variable {i j k : ℕ}

theorem raise_left (h : i + 1 < k) (hk : k ≤ m) :
    ⁅R.e i, R.up (i + 1) k⁆ = R.up i k := by
  have hi : i < m := by omega
  have h₁ : wt i (i + 1) k = -1 := by
    unfold wt mark
    split_ifs <;> first | omega | norm_num
  have h₂ : wt i i k = 1 := by
    unfold wt mark
    split_ifs <;> first | omega | norm_num
  apply sub_eq_zero.mp
  apply R.lower_inj hi (show (0 : ℝ) < 1 by norm_num)
  · rw [lie_sub, R.raise_weight hi (R.diagonal hi h hk), R.diagonal hi (by omega) hk, h₁, h₂]
    norm_num
  · rw [lie_sub, R.lower_raise hi, R.diagonal hi h hk, h₁,
      R.lower_out hi h hk (by omega), lie_zero, add_zero, neg_smul, one_smul, neg_neg]
    cases k with
    | zero => omega
    | succ k => rw [R.lower_left (by omega) hk, sub_self]

theorem raise_right (h : j < k) : ⁅R.e k, R.up j k⁆ = -R.up j (k + 1) := by
  rw [R.up_succ h, lie_skew]

theorem raise_inside (hi : i < m) (h : j < k) (hk : k ≤ m)
    (h₁ : i + 1 ≠ j) (h₂ : i ≠ k) : ⁅R.e i, R.up j k⁆ = (0 : Mat ι) := by
  cases k with
  | zero => omega
  | succ k =>
    rcases (Nat.le_of_lt_succ h).eq_or_lt with rfl | hj
    · rw [R.up_short]
      by_cases he : i = j
      · subst i; exact lie_self _
      apply R.raise_zero hi
      · rw [R.weight _ hi _ hk, wt_single]
        have e : Diagram.chain i j = 0 := by
          unfold Diagram.chain
          split_ifs <;> first | omega | rfl
        rw [e, Complex.ofReal_zero, zero_smul]
      · exact R.lower _ hi _ hk he
    by_cases he : i = j ∨ i = k
    · have hv : wt i j (k + 1) = 1 := by
        unfold wt mark
        split_ifs <;> first | omega | norm_num
      apply R.lower_inj hi (show (0 : ℝ) < 3 by norm_num)
      · rw [R.raise_weight hi (R.diagonal hi h hk), hv]
        norm_num
      · rw [R.lower_raise hi, R.diagonal hi h hk, hv, one_smul]
        rcases he with rfl | rfl
        · rw [R.lower_left hj hk, R.raise_left (by omega) hk, neg_add_cancel]
        · rw [R.lower_right hj hk, lie_neg, R.raise_right hj, neg_neg, neg_add_cancel]
    · have hv : wt i j (k + 1) = 0 := by
        unfold wt mark
        split_ifs <;> first | omega | norm_num
      apply R.raise_zero hi
      · rw [R.diagonal hi h hk, hv, zero_smul]
      · rw [R.lower_long hi hj hk, ite_eq_right (not_or.mp he).1, ite_eq_right (not_or.mp he).2]

theorem raise_interval (hi : i < m) (h : j < k) (hk : k ≤ m) :
    ⁅R.e i, R.up j k⁆ =
      if i + 1 = j then R.up i k else if i = k then -R.up j (k + 1) else 0 := by
  split
  · next he => subst j; exact R.raise_left h hk
  · next he =>
    split
    · next h₁ => subst i; exact R.raise_right h
    · next h₁ => exact R.raise_inside hi h hk he h₁

end AChain

end TopologyByExample.MaltsevCompact.Lie
