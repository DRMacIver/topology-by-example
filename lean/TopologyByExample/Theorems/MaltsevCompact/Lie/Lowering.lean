/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Upper

/-!
# The lowering formulas on a unit chain

Lowering a nonsimple interval can remove its left or right endpoint,
with opposite signs. Inside the interval the commutator vanishes by
Jacobi and the vanishing against a distant raising operator.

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

theorem lower_right (hj : j < k) (hk : k < m) :
    ⁅(R.e k)ᴴ, R.up j (k + 1)⁆ = -R.up j k := by
  rw [R.up_succ hj, leibniz_lie, R.lower_out hk hj hk.le (Or.inr le_rfl), zero_lie, zero_add,
    R.lower_same hk, lie_neg, lie_skew, R.end_weight hj hk]

theorem lower_left (hj : j < k) (hk : k < m) :
    ⁅(R.e j)ᴴ, R.up j (k + 1)⁆ = R.up (j + 1) (k + 1) := by
  induction k with
  | zero => omega
  | succ k ih =>
    rw [R.up_succ hj, leibniz_lie, R.lower _ (by omega) _ hk hj.ne, lie_zero, add_zero]
    rcases (Nat.le_of_lt_succ hj).eq_or_lt with rfl | h
    · rw [R.up_short, R.lower_same (by omega), neg_lie, R.weight _ (by omega) _ hk,
        wt_single, R.up_short]
      have e : Diagram.chain j (j + 1) = -1 := by simp [Diagram.chain]
      rw [e, Complex.ofReal_neg, Complex.ofReal_one, neg_smul, one_smul, neg_neg]
    · rw [ih h (by omega), R.up_succ (Nat.succ_lt_succ h)]

theorem lower_inside (h₁ : j < i) (h₂ : i < k) (hk : k < m) :
    ⁅(R.e i)ᴴ, R.up j (k + 1)⁆ = (0 : Mat ι) := by
  induction k with
  | zero => omega
  | succ k ih =>
    rw [R.up_succ (h₁.trans h₂), leibniz_lie, R.lower _ (by omega) _ hk h₂.ne, lie_zero, add_zero]
    rcases (Nat.le_of_lt_succ h₂).eq_or_lt with rfl | h
    · rw [R.lower_right h₁ (by omega), neg_lie,← lie_skew,
        R.raise_far hk h₁ (by omega), neg_zero, neg_zero]
    · rw [ih h (by omega), zero_lie]

theorem lower_long (hi : i < m) (hj : j < k) (hk : k < m) :
    ⁅(R.e i)ᴴ, R.up j (k + 1)⁆ =
      if i = j then R.up (j + 1) (k + 1) else if i = k then -R.up j k else 0 := by
  split
  · next h => subst i; exact R.lower_left hj hk
  · next h₁ =>
    split
    · next h => subst i; exact R.lower_right hj hk
    · next h₂ =>
      by_cases h : j < i ∧ i < k
      · exact R.lower_inside h.1 h.2 hk
      · exact R.lower_out hi (by omega) hk (by omega)

end AChain

end TopologyByExample.MaltsevCompact.Lie
