/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.OpenProblems.Solutions.PointPermutationHomeomorphisms

/-!
# TBE-OP-5520: Appert space has uncountably many autohomeomorphisms

We prove `¬ FrontierMined.PartialMatchAppertSpaceHasCountableHomeomorphismGroup`. For a set
`S ⊆ ℕ`, exchange `2k + 1` and `2k + 2` for every `k ∈ S`, fixing all other numbers. This
permutation fixes `0` and moves every number by at most one, so it maps sets of density zero to
sets of density zero and is a homeomorphism of Appert space. Distinct sets `S` give distinct
homeomorphisms, and there are uncountably many sets `S`. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5520

open TopologyByExample TopologyByExample.OpenProblems PointPermutationHomeomorphisms.Appert
open TopologyByExample.Appert

/-- Exchange `2k + 1` and `2k + 2` for every `k ∈ S`. -/
noncomputable def pairSwap (S : Set ℕ) (n : ℕ) : ℕ :=
  open Classical in
  if n = 0 then 0 else if (n - 1) / 2 ∈ S then (if n % 2 = 1 then n + 1 else n - 1) else n

/-- `pairSwap S` fixes `0`. -/
theorem pairSwap_zero (S : Set ℕ) : pairSwap S 0 = 0 := by
  unfold pairSwap
  simp

/-- On a pair whose index lies in `S`, `pairSwap S` exchanges the two elements. -/
theorem pairSwap_of_mem (S : Set ℕ) {n : ℕ} (hn : n ≠ 0) (h : (n - 1) / 2 ∈ S) :
    pairSwap S n = if n % 2 = 1 then n + 1 else n - 1 := by
  unfold pairSwap
  simp [hn, h]

/-- On a pair whose index does not lie in `S`, `pairSwap S` is the identity. -/
theorem pairSwap_of_notMem (S : Set ℕ) {n : ℕ} (h : (n - 1) / 2 ∉ S) : pairSwap S n = n := by
  unfold pairSwap
  split_ifs <;> simp_all

/-- `pairSwap S` preserves the index of the pair of every positive number. -/
theorem pairSwap_idx (S : Set ℕ) (n : ℕ) : (pairSwap S n - 1) / 2 = (n - 1) / 2 := by
  unfold pairSwap
  split_ifs <;> omega

/-- `pairSwap S` sends positive numbers to positive numbers. -/
theorem pairSwap_ne_zero (S : Set ℕ) {n : ℕ} (hn : n ≠ 0) : pairSwap S n ≠ 0 := by
  unfold pairSwap
  split_ifs <;> omega

/-- `pairSwap S` moves no number down by more than one. -/
theorem le_pairSwap (S : Set ℕ) (k : ℕ) : k ≤ pairSwap S k + 1 := by
  unfold pairSwap
  split_ifs <;> omega

/-- The exchange of the pairs `2k + 1`, `2k + 2` for `k ∈ S` is an involution. -/
theorem pairSwap_involutive (S : Set ℕ) : Function.Involutive (pairSwap S) := by
  intro n
  by_cases hn : n = 0
  · rw [hn, pairSwap_zero, pairSwap_zero]
  by_cases hk : (n - 1) / 2 ∈ S
  · have hm := pairSwap_ne_zero S hn
    have hk' : (pairSwap S n - 1) / 2 ∈ S := by rwa [pairSwap_idx]
    rw [pairSwap_of_mem S hm hk', pairSwap_of_mem S hn hk]
    split_ifs <;> omega
  · rw [pairSwap_of_notMem S hk, pairSwap_of_notMem S hk]

/-- The permutation of `ℕ` exchanging `2k + 1` and `2k + 2` for every `k ∈ S`. -/
noncomputable def pairPerm (S : Set ℕ) : Equiv.Perm ℕ := (pairSwap_involutive S).toPerm _

/-- The homeomorphism of Appert space exchanging `2k + 1` and `2k + 2` for every `k ∈ S`. -/
noncomputable def pairHomeo (S : Set ℕ) : TopologyByExample.Appert ≃ₜ TopologyByExample.Appert :=
  permHomeomorph (pairPerm S) 1 (pairSwap_zero S) (le_pairSwap S)
    (by rw [pairPerm, Function.Involutive.toPerm_symm]; exact le_pairSwap S)

/-- Distinct sets give distinct homeomorphisms. -/
theorem pairHomeo_injective : Function.Injective pairHomeo := by
  intro S T hST
  ext k
  have h : pairSwap S (2 * k + 1) = pairSwap T (2 * k + 1) :=
    ofNat_injective (DFunLike.congr_fun hST (ofNat (2 * k + 1)))
  have hk : (2 * k + 1 - 1) / 2 = k := by omega
  have hne : 2 * k + 1 ≠ 0 := by omega
  by_cases hS : k ∈ S <;> by_cases hT : k ∈ T
  · exact iff_of_true hS hT
  · rw [pairSwap_of_mem S hne (by rwa [hk]), pairSwap_of_notMem T (by rwa [hk])] at h
    simp at h
  · rw [pairSwap_of_notMem S (by rwa [hk]), pairSwap_of_mem T hne (by rwa [hk])] at h
    simp at h
  · exact iff_of_false hS hT

/-- TBE-OP-5520 fails: Appert space does not have a countable homeomorphism group. -/
theorem disproved : ¬FrontierMined.PartialMatchAppertSpaceHasCountableHomeomorphismGroup := by
  rintro ⟨h⟩
  have : Countable (Set ℕ) := pairHomeo_injective.countable
  obtain ⟨f, hf⟩ := exists_surjective_nat (Set ℕ)
  exact Function.cantor_surjective f hf

end TopologyByExample.OpenProblems.Solutions.TbeOp5520
