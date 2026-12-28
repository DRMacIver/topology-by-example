/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.StandardChain

/-!
# A spanning test using interval operators

A complex subspace containing all the upper intervals, their adjoints,
the simple coroots and the identity contains the entire matrix algebra.
Indeed the coroots give diagonal differences, and averaging gives a
single diagonal unit.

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

variable {m : ℕ}

theorem sum_mu (m : ℕ) : ∑ i : Fin (m + 1), mu m i.val i.val = 1 := by
  simp only [mu_fin, sum_single_one]

theorem difference (j : ℕ) :
    mu m j j - mu m 0 0 = - ∑ i ∈ Finset.range j, coroot m i := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [Finset.sum_range_succ, neg_add,← ih, coroot]
    abel

theorem span_diagonal (V : Submodule ℂ (Mat (Fin (m + 1)))) (hone : 1 ∈ V)
    (hh : ∀ i < m, coroot m i ∈ V) {j : ℕ} (hj : j ≤ m) : mu m j j ∈ V := by
  have he (i : ℕ) (hi : i ≤ m) : mu m i i - mu m 0 0 ∈ V := by
    rw [difference]
    exact V.neg_mem (V.sum_mem fun k hk ↦ hh _ ((Finset.mem_range.mp hk).trans_le hi))
  have h₀ : mu m 0 0 ∈ V := by
    have h : ∑ i : Fin (m + 1), (mu m i.val i.val - mu m 0 0) ∈ V :=
      V.sum_mem fun i _ ↦ he _ (by omega)
    rw [Finset.sum_sub_distrib, sum_mu, Finset.sum_const, Finset.card_univ, Fintype.card_fin] at h
    have h' := V.sub_mem hone h
    rw [sub_sub_cancel,← Nat.cast_smul_eq_nsmul ℂ] at h'
    exact (V.smul_mem_iff (Nat.cast_ne_zero.mpr (Nat.succ_ne_zero m))).mp h'
  exact (V.sub_mem_iff_left h₀).mp (he j hj)

theorem expansion (X : Mat (Fin (m + 1))) :
    X = ∑ i, ∑ j, X i j • mu m i.val j.val := by
  simp only [mu_fin, Matrix.smul_single, smul_eq_mul, mul_one]
  exact matrix_eq_sum_single X

theorem span (V : Submodule ℂ (Mat (Fin (m + 1)))) (hone : 1 ∈ V)
    (hh : ∀ i < m, (chain m).h i ∈ V)
    (hu : ∀ j k, j < k → k ≤ m → (chain m).up j k ∈ V)
    (hl : ∀ j k, j < k → k ≤ m → ((chain m).up j k)ᴴ ∈ V) :
    ∀ X, X ∈ V := by
  intro X
  rw [expansion X]
  refine V.sum_mem fun i _ ↦ V.sum_mem fun j _ ↦ V.smul_mem _ ?_
  rcases lt_trichotomy i.val j.val with h | h | h
  · rw [← interval h (by omega)]
    exact hu _ _ h (by omega)
  · rw [h]
    exact span_diagonal V hone hh (by omega)
  · rw [← mu_adj _ j.val,← interval h (by omega)]
    exact hl _ _ h (by omega)

end Standard

end TopologyByExample.MaltsevCompact.Lie
