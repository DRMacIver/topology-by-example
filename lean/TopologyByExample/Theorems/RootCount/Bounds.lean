/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RootCount.Sums
import Mathlib.LinearAlgebra.RootSystem.Finite.G2
import Mathlib.Data.Fintype.BigOperators

/-!
# Bounds for the number of roots

Each connected subset of simple roots gives both a positive root and its negative.
For an upper bound in rank two, use that each pairing with a simple coroot is in
the integer interval from −2 to 2 unless the root system has type G₂.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RootCount

open Finset RootPairing Module

variable {ι K M N : Type*} [Field K] [CharZero K] [AddCommGroup M] [Module K M]
  [AddCommGroup N] [Module K N] {P : RootPairing ι K M N} [Fintype ι]
  [P.IsCrystallographic] [P.IsReduced] [P.IsIrreducible] [P.IsRootSystem] (b : P.Base)

include b

/-- An irreducible reduced root system of rank r has at least r(r+1) roots. -/
theorem lower : finrank K M * (finrank K M + 1) ≤ Fintype.card ι := by
  classical
  let F := (univ : Finset b.support).powerset.filter (Built (adjacent b))
  let f := rootSum b
  let g := fun s ↦ -f s
  have hmem (s) (hs : s ∈ F) : f s ∈ Set.range P.root :=
    built_mem b (mem_filter.mp hs).2
  have hsub : F.image f ∪ F.image g ⊆ univ.image P.root := by
    intro x hx
    rw [mem_image, exists_congr (fun _ ↦ and_iff_right (mem_univ _))]
    rcases mem_union.mp hx with h | h
    · obtain ⟨s, hs, rfl⟩ := mem_image.mp h
      exact hmem s hs
    · obtain ⟨s, hs, rfl⟩ := mem_image.mp h
      obtain ⟨i, hi⟩ := hmem s hs
      simpa only [hi, g, Set.mem_range] using P.neg_root_mem i
  have hd : Disjoint (F.image f) (F.image g) := by
    refine disjoint_left.mpr fun x hx hx' ↦ ?_
    obtain ⟨s, hs, rfl⟩ := mem_image.mp hx
    obtain ⟨t, _, e⟩ := mem_image.mp hx'
    apply rootSum_ne_neg b (s := s) _ t e.symm
    cases (mem_filter.mp hs).2 with
    | single i => exact singleton_nonempty i
    | grow _ _ _ _ => exact insert_nonempty _ _
  have hg : Function.Injective g := fun _ _ e ↦ rootSum_injective b (neg_injective e)
  have h := card_le_card hsub
  rw [card_union_of_disjoint hd, card_image_of_injective _ (rootSum_injective b),
    card_image_of_injective _ hg, card_image_of_injective _ P.root.injective, card_univ,
    ← two_mul] at h
  rw [finrank_eq_card_basis b.toWeightBasis]
  refine le_trans ?_ h
  simpa only [card_univ] using (linked b).bound (adjacent_symm b)

/-- The bound from pairings suffices even without classifying rank-two systems. -/
theorem upper_two (hr : finrank K M = 2) : Fintype.card ι ≤ 25 := by
  classical
  by_cases h : P.IsG2
  · let := IsG2.toEmbeddedG2 P
    rw [← Nat.card_eq_fintype_card, EmbeddedG2.card_index_eq_twelve P]
    decide
  have hi := P.not_isG2_iff_isNotG2.mp h
  have bounds (i : ι) (j : b.support) :
      -2 ≤ P.pairingIn ℤ i j ∧ P.pairingIn ℤ i j ≤ 2 := by
    have hm := IsNotG2.pairingIn_mem_zero_one_two (P := P) i j
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hm
    omega
  let f : ι → b.support → Fin 5 := fun i j ↦
    ⟨(P.pairingIn ℤ i j + 2).toNat, by have := bounds i j; omega⟩
  have hf : Function.Injective f := by
    intro i k e
    apply b.injective_pairingIn
    funext j
    have he : (P.pairingIn ℤ i j + 2).toNat = (P.pairingIn ℤ k j + 2).toNat :=
      congrArg Fin.val (congrFun e j)
    dsimp
    have := bounds i j
    have := bounds k j
    omega
  have hu := Fintype.card_le_of_injective f hf
  rwa [Fintype.card_fun, Fintype.card_fin, ← finrank_eq_card_basis b.toWeightBasis,
    hr, show 5 ^ 2 = (25 : ℕ) by decide] at hu

end TopologyByExample.RootCount
