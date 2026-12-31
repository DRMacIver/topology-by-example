/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.ZMod.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# Permutation signs weighted by coordinates

The upper triangular form counts pairs in increasing order. A permutation
changes this form by the polarisation of its weighted inversion number,
and successive permutations add their inversion numbers modulo two.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SignedLattice

open Finset

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

/-- The strictly upper triangular form, modulo two. -/
def pairs (v w : ι → ZMod 2) : ZMod 2 :=
  ∑ i, ∑ j, if i < j then v i * w j else 0

/-- Parity of inversions among coordinates belonging to the support of a vector. -/
def inversions (σ : Equiv.Perm ι) (v : ι → ZMod 2) : ZMod 2 :=
  ∑ i, ∑ j, if i < j ∧ σ j < σ i then v i * v j else 0

private theorem fold_pairs (f : ι → ι → ZMod 2) (hf : ∀ i, f i i = 0) :
    ∑ i, ∑ j, f i j = ∑ i, ∑ j, if i < j then f i j + f j i else 0 := by
  let g (i j : ι) := if i < j then f j i else 0
  let h (i j : ι) := if i < j then f i j else 0
  have eq (i j : ι) : f i j = h i j + g j i := by
    rcases lt_trichotomy i j with hi | rfl | hj
    · simp [h, g, hi, hi.not_gt]
    · simp [h, g, hf]
    · simp [h, g, hj, hj.not_gt]
  have eq' (i j : ι) : (if i < j then f i j + f j i else 0) = h i j + g i j := by
    simp [h, g, ite_add_ite]
  calc
    _ = ∑ i, ∑ j, (h i j + g j i) := by simp_rw [← eq]
    _ = ∑ i, ∑ j, (h i j + g i j) := by simp_rw [sum_add_distrib]; rw [sum_comm (f := g)]
    _ = _ := by simp_rw [eq']

omit [LinearOrder ι] in
private theorem reindex (σ : Equiv.Perm ι) (f : ι → ι → ZMod 2) :
    ∑ i, ∑ j, f i j = ∑ i, ∑ j, f (σ i) (σ j) := by
  simp_rw [Equiv.sum_comp σ]
  exact (Equiv.sum_comp σ (fun i ↦ ∑ j, f i j)).symm

theorem pairs_add_left (u v w : ι → ZMod 2) :
    pairs (u + v) w = pairs u w + pairs v w := by
  simp [pairs, add_mul, ite_add_ite, ← sum_add_distrib]

theorem pairs_add_right (u v w : ι → ZMod 2) :
    pairs u (v + w) = pairs u v + pairs u w := by
  simp [pairs, mul_add, ite_add_ite, ← sum_add_distrib]

theorem pairs_permute (σ : Equiv.Perm ι) (u v : ι → ZMod 2) :
    pairs (u ∘ σ.symm) (v ∘ σ.symm) + inversions σ u + inversions σ v =
      pairs u v + inversions σ (u + v) := by
  unfold pairs inversions
  rw [reindex σ]
  simp only [Function.comp_apply, Equiv.symm_apply_apply, Pi.add_apply, ← sum_add_distrib]
  rw [fold_pairs _ (by simp)]
  apply sum_congr rfl
  intro i _
  apply sum_congr rfl
  intro j _
  by_cases h : i < j
  · rcases lt_or_gt_of_ne (σ.injective.ne h.ne) with h' | h'
    · simp [h, h.not_gt, h', h'.not_gt]
    · simp only [h, h.not_gt, h', h'.not_gt, and_self, ↓reduceIte, add_zero, zero_add]
      rw [add_mul, mul_add, mul_add, mul_comm (v i) (u j)]
      have cancel (a b : ZMod 2) : a + (a + b) = b := by rw [← add_assoc, ZModModule.add_self,
        zero_add]
      simp [add_assoc, add_left_comm, add_comm, cancel]
  simp [h]

theorem inversions_mul (σ τ : Equiv.Perm ι) (u : ι → ZMod 2) :
    inversions (σ * τ) u = inversions τ u + inversions σ (u ∘ τ.symm) := by
  unfold inversions
  conv_rhs => rhs; rw [reindex τ]
  simp only [Function.comp_apply, Equiv.symm_apply_apply, Equiv.Perm.mul_apply]
  conv_rhs => rhs; rw [fold_pairs _ (by simp)]
  simp only [← sum_add_distrib]
  apply sum_congr rfl
  intro i _
  apply sum_congr rfl
  intro j _
  by_cases h : i < j
  · rcases lt_or_gt_of_ne (τ.injective.ne h.ne) with h' | h' <;>
      rcases lt_or_gt_of_ne (σ.injective.ne (τ.injective.ne h.ne)) with k | k <;>
      simp [h, h', h'.not_gt, k, k.not_gt, mul_comm (u j), ZModModule.add_self]
  simp [h]

end TopologyByExample.SignedLattice
