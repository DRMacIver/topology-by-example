/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RootCount.Growth
public import Mathlib.LinearAlgebra.RootSystem.CartanMatrix

/-!
# Roots from connected sums of simple roots

Along a growth sequence, each new simple coroot pairs nonpositively with all
the current summands and strictly negatively with at least one. The root string
lemma shows that the enlarged sum is again a root.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RootCount

open Finset RootPairing Module

variable {ι K M N : Type*} [Field K] [AddCommGroup M] [Module K M]
  [AddCommGroup N] [Module K N] {P : RootPairing ι K M N}

variable (b : P.Base)

/-- The sum of the simple roots in a subset of a base. -/
def rootSum (s : Finset b.support) : M := ∑ i ∈ s, P.root i

section Coefficients

variable [P.IsRootSystem]

theorem coord_rootSum [DecidableEq b.support] (s : Finset b.support) (i : b.support) :
    b.toWeightBasis.coord i (rootSum b s) = if i ∈ s then 1 else 0 := by
  simp [rootSum, Basis.coord_apply, Finsupp.single_apply]

theorem rootSum_injective : Function.Injective (rootSum b) := by
  classical
  intro s t h
  ext i
  have e := congrArg (b.toWeightBasis.coord i) h
  rw [coord_rootSum, coord_rootSum] at e
  split_ifs at e <;> simp_all

theorem rootSum_ne_neg [CharZero K] {s : Finset b.support} (hs : s.Nonempty)
    (t : Finset b.support) : rootSum b s ≠ -rootSum b t := by
  classical
  intro h
  obtain ⟨i, hi⟩ := hs
  have e := congrArg (b.toWeightBasis.coord i) h
  rw [map_neg, coord_rootSum, coord_rootSum, ite_eq_left hi] at e
  split_ifs at e
  · exact two_ne_zero (α := K) (by rw [← one_add_one_eq_two]; exact eq_neg_iff_add_eq_zero.mp e)
  · simp at e

end Coefficients

variable [P.IsCrystallographic] [CharZero K]

/-- Adjacency from a nonzero Cartan matrix entry. Diagonal entries are harmless
since a vertex can only be added when it is absent. -/
def adjacent (i j : b.support) : Prop := b.cartanMatrix i j ≠ 0

theorem adjacent_symm (i j : b.support) (h : adjacent b i j) : adjacent b j i :=
  mt b.cartanMatrix_apply_eq_zero_iff_symm.mp h

theorem pairing_sum {s : Finset b.support} {k : ι} (hk : P.root k = rootSum b s)
    (j : b.support) :
    P.pairingIn ℤ k j = ∑ i ∈ s, b.cartanMatrix i j := by
  apply FaithfulSMul.algebraMap_injective ℤ K
  simp only [RootPairing.Base.cartanMatrix, RootPairing.Base.cartanMatrixIn_def, map_sum,
    algebraMap_pairingIn, ← root_coroot'_eq_pairing, hk, rootSum]

variable [Finite ι]

theorem built_mem [P.IsRootSystem] [DecidableEq b.support] {s : Finset b.support}
    (hs : Built (adjacent b) s) : rootSum b s ∈ Set.range P.root := by
  induction hs with
  | single i => exact ⟨i, by simp [rootSum]⟩
  | @grow t i j _ hi hj he ih =>
    obtain ⟨k, hk⟩ := ih
    have hle : ∀ l ∈ t, b.cartanMatrix l j ≤ 0 := fun l hl ↦
      b.cartanMatrix_le_zero_of_ne l j (fun eq ↦ hj (eq ▸ hl))
    have hlt : P.pairingIn ℤ k j < 0 := by
      rw [pairing_sum b hk]
      exact sum_neg' hle ⟨i, hi, lt_of_le_of_ne (hle i hi) he⟩
    have hne : P.root k ≠ -P.root j := by
      rw [hk]
      simpa [rootSum] using rootSum_ne_neg b (s := t) ⟨i, hi⟩ {j}
    have h := P.root_add_root_mem_of_pairingIn_neg hlt hne
    simpa only [hk, rootSum, sum_insert hj, add_comm] using h

theorem linked [P.IsReduced] [P.IsIrreducible] : Linked (adjacent b) univ := by
  rintro t _ ⟨i, hi⟩ ⟨j, _, hj⟩
  by_contra! h
  apply hj
  apply b.induction_on_cartanMatrix (· ∈ t) hi
  intro l k hl he
  by_contra hn
  exact h l hl k (mem_univ _) hn (adjacent_symm b k l he)

end TopologyByExample.RootCount
