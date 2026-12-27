/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.UnitSpan

/-!
# Images of matrix units on a chain

Intervals and their adjoints give the off-diagonal images. Choose
each diagonal image as the mean of all the partial sums of coroots
minus the corresponding partial sum. Their sum vanishes and their consecutive differences
recover the given coroots.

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

theorem h_adj (hi : i < m) : (R.h i)ᴴ = R.h i := by
  rw [← (R.sl i hi).lie_e_f, adj_bracket, conjTranspose_conjTranspose]

/-- The partial sums used on the diagonal. -/
def partialSum (i : ℕ) : Mat ι := ∑ j ∈ Finset.range i, R.h j

/-- The mean of the partial sums. -/
def center : Mat ι :=
  (((m + 1 : ℕ) : ℝ)⁻¹) • ∑ i : Fin (m + 1), R.partialSum i.val

/-- Image of the indicated matrix unit. -/
def entry (i j : ℕ) : Mat ι :=
  if i < j then R.up i j else if j < i then (R.up j i)ᴴ else R.center - R.partialSum i

theorem partialSum_adj (hi : i ≤ m) : (R.partialSum i)ᴴ = R.partialSum i := by
  rw [partialSum, conjTranspose_sum]
  exact Finset.sum_congr rfl fun j hj ↦ R.h_adj ((Finset.mem_range.mp hj).trans_le hi)

theorem center_adj : R.centerᴴ = R.center := by
  rw [center, conjTranspose_smul, star_trivial, conjTranspose_sum]
  congr 1
  exact Finset.sum_congr rfl fun i _ ↦ R.partialSum_adj (by omega)

theorem diag (i : ℕ) : R.entry i i = R.center - R.partialSum i := by simp [entry]

theorem entry_adj (hi : i ≤ m) (hj : j ≤ m) : (R.entry i j)ᴴ = R.entry j i := by
  rcases lt_trichotomy i j with h | rfl | h
  · rw [entry, entry, ite_eq_left h, ite_eq_right h.not_gt, ite_eq_left h]
  · rw [R.diag, conjTranspose_sub, R.center_adj, R.partialSum_adj hi]
  · rw [entry, entry, ite_eq_right h.not_gt, ite_eq_left h, ite_eq_left h,
      conjTranspose_conjTranspose]

theorem diag_sub (i : ℕ) : R.entry i i - R.entry (i + 1) (i + 1) = R.h i := by
  rw [R.diag, R.diag, partialSum, partialSum, Finset.sum_range_succ]
  abel

theorem diag_sum : ∑ i : Fin (m + 1), R.entry i.val i.val = 0 := by
  simp_rw [R.diag]
  rw [Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    ← Nat.cast_smul_eq_nsmul ℝ, center, smul_inv_smul₀
      (Nat.cast_ne_zero.mpr (Nat.succ_ne_zero m)), sub_self]

end AChain

end TopologyByExample.MaltsevCompact.Lie
