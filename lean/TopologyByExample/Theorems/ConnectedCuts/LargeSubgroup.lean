/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.CosetRing

/-!
# An uncountable family of infinite-subspace indicators

Allow every even basis vector and prescribe exactly which odd basis
vectors to admit. Each resulting space is infinite, and the indicator
on the punctured vector space recovers the chosen subset of the odd
indices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

theorem code_mem_subgroup {L : Flat} (h : (L : Set V).Infinite) : code L ∈ subgroup := by
  exact ⟨Conj5PolishCutSubgroup.indicator L, Submodule.subset_span ⟨⟨L, h⟩, rfl⟩, rfl⟩

theorem one_mem_subgroup : (1 : Bits) ∈ subgroup := by
  have : Infinite V := Infinite.of_injective (Subtype.val : Coordinate → V) Subtype.val_injective
  rw [← code_top]
  exact code_mem_subgroup Set.infinite_univ

/-- The basis vector at a specified coordinate. -/
def basisPoint (i : ℕ) : Coordinate := ⟨Finsupp.single i 1, by simp⟩

theorem basisPoint_injective : Injective basisPoint := fun _ _ h ↦
  Finsupp.single_left_injective (one_ne_zero : (1 : Scalar) ≠ 0) (congrArg Subtype.val h)

/-- All even indices and the chosen odd indices are allowed. -/
def masked (S : Set ℕ) : Flat where
  carrier := {v | ∀ i ∉ S, v (2 * i + 1) = 0}
  zero_mem' := by simp
  add_mem' := by
    intro x y hx hy i hi
    simp [hx i hi, hy i hi]
  smul_mem' := by
    intro c x hx i hi
    simp [Finsupp.smul_apply, hx i hi]

theorem masked_infinite (S : Set ℕ) : (masked S : Set V).Infinite := by
  let f := fun i ↦ (basisPoint (2 * i)).val
  have hf : Injective f := fun i j he ↦ by
    have h := @basisPoint_injective (2 * i) (2 * j) (Subtype.ext he)
    omega
  refine (Set.infinite_range_of_injective hf).mono ?_
  rintro _ ⟨i, rfl⟩ j _
  exact Finsupp.single_eq_of_ne (by omega)

theorem odd_mem (S : Set ℕ) (i : ℕ) : (basisPoint (2 * i + 1)).val ∈ masked S ↔ i ∈ S := by
  constructor
  · intro h
    by_contra hi
    have hz := h i hi
    simp [basisPoint] at hz
  · intro hi j hj
    have hne : i ≠ j := fun h ↦ hj (h ▸ hi)
    exact Finsupp.single_eq_of_ne (by omega)

theorem masked_code_injective : Injective (code ∘ masked) := by
  classical
  intro S T h
  ext i
  have he := congrFun h (basisPoint (2 * i + 1))
  simp only [comp_apply, code_apply, odd_mem] at he
  by_cases hs : i ∈ S <;> by_cases ht : i ∈ T <;> simp_all

theorem subgroup_uncountable : ¬ (subgroup : Set Bits).Countable := by
  intro h
  obtain ⟨g, hg⟩ := Set.countable_iff_exists_injOn.mp h
  exact cantor_injective (g ∘ code ∘ masked) fun _ _ he ↦ masked_code_injective
    (hg (code_mem_subgroup (masked_infinite _)) (code_mem_subgroup (masked_infinite _)) he)

end TopologyByExample.ConnectedCuts.Boolean
