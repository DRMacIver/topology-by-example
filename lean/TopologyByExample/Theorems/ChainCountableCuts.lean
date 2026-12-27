/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.OpenSetCount
public import TopologyByExample.Theorems.BlockSumWords
import Mathlib.Order.Int.LeastGreatest

/-!
# Upper sets of ordered sums of blocks

An upper set that splits a block of integers has a least element. All other upper sets
come from the index order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace Cardinal

namespace TopologyByExample

/-- A countable suborder of the lexicographic product of a chain with the integers
has countably many upper sets if the chain does. -/
theorem countable_upperSets_lex_int {X I : Type*} [LinearOrder X] [LinearOrder I] [Countable X]
    (f : X → I) (g : X → ℤ)
    (hle : ∀ x y, x ≤ y ↔ f x < f y ∨ f x = f y ∧ g x ≤ g y)
    (hI : {V : Set I | IsUpperSet V}.Countable) : {U : Set X | IsUpperSet U}.Countable := by
  refine ((hI.image (fun V ↦ f ⁻¹' V)).union (countable_range (Ici : X → Set X))).mono ?_
  intro U hU
  change IsUpperSet U at hU
  let V : Set I := {i | ∃ x ∈ U, f x ≤ i}
  have hV : IsUpperSet V := by
    rintro i j hij ⟨x, hx, hi⟩
    exact ⟨x, hx, hi.trans hij⟩
  by_cases h : f ⁻¹' V ⊆ U
  · exact Or.inl ⟨V, hV, Subset.antisymm h (fun x hx ↦ ⟨x, hx, le_rfl⟩)⟩
  obtain ⟨y, ⟨x, hx, hxy⟩, hy⟩ := Set.not_subset.mp h
  have hidx (z : X) (hz : z ∈ U) : f y ≤ f z :=
    le_of_not_gt fun hlt ↦ hy (hU ((hle z y).2 (Or.inl hlt)) hz)
  let P : ℤ → Prop := fun n ↦ ∃ z ∈ U, f z = f y ∧ g z = n
  have hb : ∀ n, P n → g y ≤ n := by
    rintro _ ⟨z, hz, he, rfl⟩
    exact le_of_not_gt fun ht ↦ hy (hU ((hle z y).2 (Or.inr ⟨he, ht.le⟩)) hz)
  obtain ⟨_, ⟨a, ha, he, rfl⟩, hmin⟩ := Int.exists_least_of_bdd (P := P)
    ⟨g y, hb⟩ ⟨g x, x, hx, hxy.antisymm (hidx x hx), rfl⟩
  refine Or.inr ⟨a, Subset.antisymm (fun _ hz ↦ hU hz ha) ?_⟩
  intro z hz
  apply (hle a z).2
  rcases (hidx z hz).eq_or_lt with heq | hlt
  · exact Or.inr ⟨he.trans heq, hmin _ ⟨z, hz, heq.symm, rfl⟩⟩
  · exact Or.inl (he.trans_lt hlt)

/-- The integer chain has countably many upper sets. -/
theorem countable_upperSets_int : {U : Set ℤ | IsUpperSet U}.Countable :=
  countable_upperSets_lex_int (fun _ ↦ (0 : Fin 1)) id (by simp)
    (countable_univ.mono (subset_univ _))

/-- An ordered sum of blocks over a countable index order with countably many upper
sets has countably many open sets. -/
theorem BlockSum.countablyManyOpenSets {I : Type*} [LinearOrder I] [Countable I]
    {c : I → OrderBlock} (hI : {V : Set I | IsUpperSet V}.Countable) :
    CountablyManyOpenSets (BlockSum c) := by
  rw [CountablyManyOpenSets, ← mk_le_aleph0_iff, Cardinals.mk_opens,
    le_aleph0_iff_set_countable]
  exact countable_upperSets_lex_int idx pos (fun _ _ ↦ le_iff) hI

/-- Every sum described by four finite words has countably many open sets. -/
theorem WordSum.countablyManyOpenSets {A N Z B : List OrderBlock} :
    CountablyManyOpenSets (WordSum A N Z B) :=
  BlockSum.countablyManyOpenSets (countable_upperSets_lex_int WordIndex.part WordIndex.num
    (fun _ _ ↦ WordIndex.le_iff) countable_upperSets_int)

end TopologyByExample
