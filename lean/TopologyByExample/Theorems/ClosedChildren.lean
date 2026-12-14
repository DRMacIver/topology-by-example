/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.Branch
public import TopologyByExample.Spaces.BranchCard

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
