/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.MatrixUnits
public import TopologyByExample.Theorems.MaltsevCompact.Lie.Raising

/-!
# The standard chain of simple triples

The adjacent matrix units, their adjoints and their commutators
satisfy the chain relations. The recursively constructed interval
operators recover every strictly upper matrix unit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

attribute [local instance 100] LieRing.ofAssociativeRing

namespace Standard

variable {m i j k : ℕ}

theorem simple_sl (hi : i < m) :
    IsSl2Triple (coroot m i) (mu m i (i + 1)) (mu m i (i + 1))ᴴ := by
  have h : wt i i (i + 1) = 2 := by simp [wt_single, Diagram.chain]
  rw [mu_adj]
  refine ⟨coroot_ne hi,?_,?_,?_⟩
  · rw [mu_bracket hi.le hi hi hi.le, ite_eq_left rfl, ite_eq_left rfl, coroot]
  · rw [coroot_mu hi hi.le hi, h, two_smul, two_smul]
  · have h' : wt i (i + 1) i = -2 := by
      rw [← h, wt, wt, neg_sub]
    rw [coroot_mu hi hi hi.le, h', neg_smul, two_smul, two_smul]

/-- The chain on standard coordinates. -/
def chain (m : ℕ) : AChain m (Fin (m + 1)) where
  e i := mu m i (i + 1)
  h i := coroot m i
  sl _ hi := simple_sl hi
  lower i hi j hj he := by
    rw [mu_adj, mu_bracket hi hi.le hj.le hj, ite_eq_right he,
      ite_eq_right (by omega), sub_zero]
  weight _ hi _ hj := coroot_mu hi hj.le hj

theorem interval (hj : j < k) (hk : k ≤ m) :
    (chain m).up j k = mu m j k := by
  induction k with
  | zero => omega
  | succ k ih =>
    rcases (Nat.le_of_lt_succ hj).eq_or_lt with rfl | h
    · rw [AChain.up_short]
      rfl
    rw [AChain.up_succ _ h, ih h (by omega)]
    change ⁅mu m j k, mu m k (k + 1)⁆ = _
    rw [mu_bracket (by omega) (by omega) (by omega) hk,
      ite_eq_left rfl, ite_eq_right (by omega), sub_zero]

end Standard

end TopologyByExample.MaltsevCompact.Lie
