/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.Branch
public import TopologyByExample.Spaces.BranchCard
public import Mathlib.Topology.GDelta.Basic

/-!
# Small subsets of the rigid tree are nowhere dense

Every nonempty open set contains a whole subtree. The children of its root
give disjoint open subtrees indexed by the entire alphabet. A set whose
closure contains the original open set must meet each of these subtrees.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Cardinal Topology

namespace TopologyByExample.Spaces.BranchCard

open Branch

local instance : Fact (∀ x, ℵ₀ < k x) := ⟨large⟩

/-- A set smaller than the alphabet is nowhere dense. -/
theorem small (A : Set (X k)) (h : #A < #I) : IsNowhereDense A := by
  rw [IsNowhereDense, Set.eq_empty_iff_forall_notMem]
  intro x hx
  obtain ⟨S, hs, hS⟩ := (Branch.nhds k x _).mp (mem_interior_iff_mem_nhds.mp hx)
  have hn : S ≠ Set.univ := by
    intro he
    have ht := hs.trans_le (BranchCard.bound _)
    rw [he, mk_univ] at ht
    exact lt_irrefl _ ht
  obtain ⟨i, hi⟩ := Set.nonempty_compl.mpr hn
  let t := i :: val k x
  have hit (j : I) : ∃ y : A, (j :: t) <:+ val k y.val := by
    let z := pt k (j :: t)
    have hz : z ∈ closure A := hS (.inr ⟨i, hi, List.suffix_cons j t⟩)
    obtain ⟨y, hy, ha⟩ := mem_closure_iff.mp hz _ (basic_open k z ∅ (empty_lt k z))
      (mem_basic k z ∅)
    exact ⟨⟨y, ha⟩, basic_suffix k hy⟩
  choose f hf using hit
  apply h.not_ge (mk_le_of_injective (f := f) ?_)
  intro j l he
  have hj := hf j
  rw [he] at hj
  have heq := List.suffix_of_suffix_length_le hj (hf l) le_rfl
  exact (List.cons.inj (heq.eq_of_length rfl)).1

end TopologyByExample.Spaces.BranchCard
