/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.UnitImages

/-!
# The linear assignment from a unit chain

Extend the prescribed images of matrix units linearly. The resulting
map preserves adjoints, sends the identity to zero and takes the
intervals and simple coroots to the specified matrices.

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

open Standard

/-- The linear map from the ambient matrix algebra of the chain. -/
def assign : Mat (Fin (m + 1)) →ₗ[ℂ] Mat ι where
  toFun X := ∑ i, ∑ j, X i j • R.entry i.val j.val
  map_add' A B := by simp only [Matrix.add_apply, add_smul, Finset.sum_add_distrib]
  map_smul' c A := by simp only [Matrix.smul_apply, smul_smul, smul_eq_mul,
    RingHom.id_apply, Finset.smul_sum]

theorem assign_apply (X : Mat (Fin (m + 1))) :
    R.assign X = ∑ i, ∑ j, X i j • R.entry i.val j.val := rfl

theorem assign_adj (X : Mat (Fin (m + 1))) : R.assign Xᴴ = (R.assign X)ᴴ := by
  rw [R.assign_apply, R.assign_apply, conjTranspose_sum, Finset.sum_comm]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  rw [conjTranspose_sum]
  refine Finset.sum_congr rfl fun j _ ↦ ?_
  rw [conjTranspose_apply, conjTranspose_smul, R.entry_adj (by omega) (by omega)]

theorem assign_mu (hi : i ≤ m) (hj : j ≤ m) :
    R.assign (mu m i j) = R.entry i j := by
  rw [R.assign_apply, mu]
  rw [Finset.sum_eq_single (idx m i)]
  · simp [Matrix.single, idx_val hi, idx_val hj, ite_smul]
  · exact fun k _ hk ↦ Finset.sum_eq_zero fun _ _ ↦ by simp [Matrix.single, hk.symm]
  · simp

theorem assign_one : R.assign 1 = 0 := by
  rw [← sum_mu m, map_sum]
  refine Eq.trans (b := ∑ i : Fin (m + 1), R.entry i.val i.val) ?_ R.diag_sum
  exact Finset.sum_congr rfl fun _ _ ↦ R.assign_mu (by omega) (by omega)

theorem assign_up (hj : j < k) (hk : k ≤ m) :
    R.assign ((Standard.chain m).up j k) = R.up j k := by
  rw [interval hj hk, R.assign_mu (hj.trans_le hk).le hk, entry, ite_eq_left hj]

theorem assign_e (hi : i < m) : R.assign ((Standard.chain m).e i) = R.e i := by
  simpa only [up_short] using R.assign_up (Nat.lt_succ_self i) hi

theorem assign_h (hi : i < m) : R.assign ((Standard.chain m).h i) = R.h i := by
  change R.assign (coroot m i) = _
  rw [coroot, map_sub, R.assign_mu hi.le hi.le, R.assign_mu hi hi, R.diag_sub]

end AChain

end TopologyByExample.MaltsevCompact.Lie
