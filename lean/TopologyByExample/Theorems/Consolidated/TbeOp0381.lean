/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Data.Finset.Lattice.Basic
public import Mathlib.Data.Set.Countable

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TbeOp0381`

Consolidated from 1 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0381/Closure.lean
section _Consolidated_001

/-!
# Countable closure under finitary operations

A countable set can be enlarged to a countable set closed under countably many operations, each
of which assigns a countable set to every finite set. This replaces the countable elementary
submodels of set-theoretic arguments: each use of elementarity becomes closure under one
explicitly chosen operation.

## Main results

* `TopologyByExample.ScreenableDowker.exists_countable_closed`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.ScreenableDowker

variable {α : Type*}

/-- One round of closure: add the values of all operations on finite subsets. -/
def closureStep (ops : ℕ → Finset α → Set α) (M : Set α) : Set α :=
  M ∪ ⋃ (n : ℕ) (s : Finset α) (_ : (s : Set α) ⊆ M), ops n s

/-- The iterated rounds of closure. -/
def closureIter (ops : ℕ → Finset α → Set α) (S : Set α) : ℕ → Set α
  | 0 => S
  | k + 1 => closureStep ops (closureIter ops S k)

theorem closureIter_mono (ops : ℕ → Finset α → Set α) (S : Set α) :
    Monotone (closureIter ops S) :=
  monotone_nat_of_le_succ fun _ ↦ subset_union_left

theorem countable_closureIter (ops : ℕ → Finset α → Set α) (hops : ∀ n s, (ops n s).Countable)
    {S : Set α} (hS : S.Countable) (k : ℕ) : (closureIter ops S k).Countable := by
  induction k with
  | zero => exact hS
  | succ k ih =>
    refine ih.union (countable_iUnion fun n ↦ ?_)
    have hfin : {s : Finset α | (s : Set α) ⊆ closureIter ops S k}.Countable := by
      apply Set.MapsTo.countable_of_injOn (f := fun t : Finset α ↦ (t : Set α))
        (t := {s | s.Finite ∧ s ⊆ closureIter ops S k}) _ Finset.coe_injective.injOn
      · exact countable_ofPred_finite_subset ih
      · exact fun t ht ↦ ⟨t.finite_toSet, ht⟩
    have := hfin.biUnion fun s _ ↦ hops n s
    refine this.mono fun x hx ↦ ?_
    simp only [mem_iUnion] at hx ⊢
    obtain ⟨s, hs, hx⟩ := hx
    exact ⟨s, hs, hx⟩

/-- **Countable closure.** Every countable set is contained in a countable set closed under
countably many operations with countable values on finite sets. -/
theorem exists_countable_closed (ops : ℕ → Finset α → Set α)
    (hops : ∀ n s, (ops n s).Countable) {S : Set α} (hS : S.Countable) :
    ∃ M : Set α, S ⊆ M ∧ M.Countable ∧ ∀ n (s : Finset α), (s : Set α) ⊆ M → ops n s ⊆ M := by
  classical
  refine ⟨⋃ k, closureIter ops S k, subset_iUnion (closureIter ops S) 0,
    countable_iUnion (countable_closureIter ops hops hS), fun n s hs ↦ ?_⟩
  have hk : ∃ k, (s : Set α) ⊆ closureIter ops S k := by
    induction s using Finset.induction_on with
    | empty => exact ⟨0, by simp⟩
    | insert a s _ ih =>
      have ha : a ∈ ⋃ k, closureIter ops S k := hs (by simp)
      obtain ⟨j, hj⟩ := mem_iUnion.1 ha
      obtain ⟨k, hk⟩ := ih (fun x hx ↦ hs (by simp [hx]))
      refine ⟨max j k, ?_⟩
      intro x hx
      simp only [Finset.coe_insert, mem_insert_iff, Finset.mem_coe] at hx
      rcases hx with rfl | hx
      · exact closureIter_mono ops S (le_max_left j k) hj
      · exact closureIter_mono ops S (le_max_right j k) (hk hx)
  obtain ⟨k, hk⟩ := hk
  intro x hx
  refine mem_iUnion.2 ⟨k + 1, Or.inr ?_⟩
  simp only [mem_iUnion]
  exact ⟨n, s, hk, hx⟩

end TopologyByExample.ScreenableDowker

end
end _Consolidated_001
