/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.GDelta.Basic
public import TopologyByExample.Spaces.SparseTwin013
public import TopologyByExample.Spaces.SparseTwin015

/-!
# `TopologyByExample.Theorems.SparseTwin043`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ClosedChildren
section _Consolidated_001

/-!
# An uncountable closed discrete set of children

Choose a vertex whose label exceeds that of another vertex. Select as many of
its children as the smaller label allows. At the parent we can delete all of
the selected branches at once. Elsewhere the whole subtree or its complement
gives a neighbourhood meeting the selected set in at most its centre.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Cardinal
open TopologyByExample.Spaces.BranchCard

namespace TopologyByExample.Spaces.Branch

local instance : Fact (∀ x, ℵ₀ < BranchCard.k x) := ⟨BranchCard.large⟩

/-- The vertices with distinct uncountable labels contain an uncountable closed
discrete subspace. -/
theorem closed_discrete :
    ∃ D : Set (X BranchCard.k), IsClosed D ∧ DiscreteTopology D ∧ Uncountable D := by
  obtain ⟨i⟩ := (inferInstance : Nonempty I)
  obtain ⟨x, y, hxy⟩ : ∃ x y : List I, k y < k x := by
    rcases lt_or_gt_of_ne (BranchCard.inj.ne (List.cons_ne_nil i [])) with h | h
    · exact ⟨_, _, h⟩
    exact ⟨_, _, h⟩
  obtain ⟨S, hs⟩ := le_mk_iff_exists_set.mp (BranchCard.bound y)
  let child (j : I) := pt k (j :: x)
  let D := child '' S
  have hu : Uncountable D := by
    apply aleph0_lt_mk_iff.mp
    have hi : Function.Injective child := fun _ _ h ↦ (List.cons.inj h).1
    rw [show #D = #S from mk_image_eq hi, hs]
    exact large y
  have isolate (z : X k) : ∃ U : Set (X k), IsOpen U ∧ z ∈ U ∧ U ∩ D ⊆ {z} := by
    by_cases hz : z = pt k x
    · subst z
      have hs' : #S < k x := hs.trans_lt hxy
      refine ⟨basic k (pt k x) S, basic_open k _ _ hs', mem_basic _ _ _, ?_⟩
      rintro _ ⟨h, j, hj, rfl⟩
      rcases h with h | ⟨b, hb, hbj⟩
      · exact h
      have he : b :: x = j :: x := hbj.eq_of_length rfl
      exact (hb ((List.cons.inj he).1.symm ▸ hj)).elim
    by_cases hz' : z ∈ basic k (pt k x) ∅
    · obtain ⟨j, _, hj⟩ := Or.resolve_left hz' hz
      refine ⟨basic k z ∅, basic_open k _ _ (empty_lt _ _), mem_basic _ _ _, ?_⟩
      rintro _ ⟨h, b, _, rfl⟩
      have he : val k z = b :: x :=
        (basic_suffix k h).eq_of_length_le hj.length_le
      exact he.symm
    refine ⟨(basic k (pt k x) ∅)ᶜ, (basic_closed k _ _).isOpen_compl, hz', ?_⟩
    rintro _ ⟨h, j, _, rfl⟩
    exact (h (Or.inr ⟨j, notMem_empty j, List.suffix_refl _⟩)).elim
  refine ⟨D, ?_, ?_, hu⟩
  · rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro z hz
    obtain ⟨U, ho, hzu, hu⟩ := isolate z
    refine Filter.mem_of_superset (ho.mem_nhds hzu) ?_
    intro w hw hd
    exact hz ((show w = z from hu ⟨hw, hd⟩) ▸ hd)
  · rw [discreteTopology_subtype_iff']
    intro z hz
    obtain ⟨U, ho, hzu, hu⟩ := isolate z
    exact ⟨U, ho, Subset.antisymm hu (singleton_subset_iff.mpr ⟨hzu, hz⟩)⟩

end TopologyByExample.Spaces.Branch

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.LargeSubtrees
section _Consolidated_002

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

end
end _Consolidated_002
