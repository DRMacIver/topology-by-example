/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionTopology
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Hereditary separability of left deletion lines

An ordinary dense subset suffices once the right-isolated points
of the subspace are added.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LeftDeletion

namespace Line

/-- The set of points having a gap on the right in a set of reals. -/
def endpoints (S : Set ℝ) : Set ℝ :=
  {x | x ∈ S ∧ ∃ b > x, ∀ y ∈ S, x < y → b ≤ y}

theorem endpoints_countable (S : Set ℝ) : (endpoints S).Countable := by
  choose b hb hs using fun x : endpoints S ↦ x.property.2
  choose r hr ht using fun x ↦ exists_rat_btwn (hb x)
  have hi : Injective r := by
    have he (x y : endpoints S) (h : r x = r y) : y.val ≤ x.val := by
      by_contra! hn
      have hy := hs x y y.property.1 hn
      exact (lt_of_lt_of_le (ht x) hy).not_ge (by rw [h]; exact (hr y).le)
    intro x y h
    exact Subtype.ext ((he y x h.symm).antisymm (he x y h))
  exact countable_coe_iff.mp hi.countable

theorem hereditary (I : Rule) : HereditarilySeparableSpace (Line I) := by
  refine ⟨fun S ↦ ?_⟩
  let f : S → ℝ := fun x ↦ x.val.val
  have hi : Injective f := (coord I).injective.comp Subtype.val_injective
  obtain ⟨D, hd, hs, hc⟩ := exists_countable_dense_subset (range f)
  refine ⟨f ⁻¹' (D ∪ endpoints (range f)), (hd.union (endpoints_countable _)).preimage hi,
    fun x ↦ ?_⟩
  apply closure_subtype.mpr
  rw [mem_closure_iff]
  intro U ho hx
  obtain ⟨b, hb, hu⟩ := right (x := x.val) (ho.mem_nhds hx)
  by_cases he : f x ∈ endpoints (range f)
  · exact ⟨x, hx, x, Or.inr he, rfl⟩
  have ht : ¬∀ y ∈ range f, f x < y → b ≤ y :=
    fun h ↦ he ⟨mem_range_self _, b, hb, h⟩
  push Not at ht
  obtain ⟨y, hy, hy', hy''⟩ := ht
  obtain ⟨t, ht, hd'⟩ := mem_closure_iff.mp (hc hy) (Ioo (f x) b)
    isOpen_Ioo ⟨hy', hy''⟩
  obtain ⟨z, rfl⟩ := hs hd'
  exact ⟨z.val, hu (show z.val ∈ val ⁻¹' Ico x.val.val b from ⟨ht.1.le, ht.2⟩), z,
    Or.inl hd', rfl⟩

end Line

end TopologyByExample.LeftDeletion
