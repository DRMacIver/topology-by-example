/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.Category
public import Mathlib.Data.Set.Countable

/-!
# The binary prefix tree with the upper set topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Finite binary words ordered by extension, with all upper sets open. -/
structure BinaryPrefix where
  /-- The word labelling a vertex. -/
  word : List Bool

namespace BinaryPrefix

instance : Nontrivial BinaryPrefix := ⟨⟨[]⟩, ⟨[true]⟩, by simp⟩

instance : Countable BinaryPrefix :=
  Function.Injective.countable (f := word) fun ⟨_⟩ ⟨_⟩ h ↦ congrArg mk h

instance : PartialOrder BinaryPrefix where
  le x y := x.word <+: y.word
  le_refl _ := List.prefix_rfl
  le_trans _ _ _ := List.IsPrefix.trans
  le_antisymm _ _ h k := congrArg mk (List.IsPrefix.eq_of_length_le h k.length_le)

instance : TopologicalSpace BinaryPrefix := Topology.upperSet _
instance : Topology.IsUpperSet BinaryPrefix := ⟨rfl⟩

instance : T0Space BinaryPrefix where
  t0 _ _ h := le_antisymm (Topology.IsUpperSet.specializes_iff_le.mp h.symm.specializes)
    (Topology.IsUpperSet.specializes_iff_le.mp h.specializes)

instance : HasFocalPoint BinaryPrefix where
  out := ⟨⟨[]⟩, fun _ ↦ Topology.IsUpperSet.specializes_iff_le.mpr List.nil_prefix⟩

private theorem fork {x y : BinaryPrefix} (h : ∀ z ≥ y, ∃ w : BinaryPrefix, x ≤ w ∧ z ≤ w) :
    x ≤ y := by
  by_contra hn
  obtain ⟨w, hx, hy⟩ := h y le_rfl
  have hxy : y.word <+: x.word :=
    (List.prefix_or_prefix_of_prefix hx hy).resolve_left hn
  have lt : y.word.length < x.word.length := by
    refine lt_of_not_ge fun k ↦ hn ?_
    change x.word <+: y.word
    rw [hxy.eq_of_length_le k]
  have aux (b : Bool) : y.word ++ [b] <+: x.word := by
    obtain ⟨v, hv, hz⟩ := h ⟨y.word ++ [b]⟩ (List.prefix_append _ _)
    change y.word ++ [b] <+: v.word at hz
    rcases List.prefix_or_prefix_of_prefix hv hz with h' | h'
    · have he := h'.eq_of_length_le (by simpa using lt)
      exact he ▸ (List.prefix_rfl (l := x.word))
    exact h'
  have eq : y.word ++ [true] = y.word ++ [false] := by
    rcases List.prefix_or_prefix_of_prefix (aux true) (aux false) with h' | h'
    · exact h'.eq_of_length (by simp)
    exact (h'.eq_of_length (by simp)).symm
  simp at eq

private theorem cone (x : BinaryPrefix) : IsOpen (Ici x) :=
  Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)

instance : SemiregularSpace BinaryPrefix where
  isTopologicalBasis := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ ?_) ?_
    · rw [← (show interior (closure s) = s from hs)]
      exact isOpen_interior
    intro x U hx hu
    refine ⟨Ici x, ?_, self_mem_Ici,
      fun y hy ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu hy hx⟩
    change interior (closure (Ici x)) = Ici x
    refine Subset.antisymm (fun y hy ↦ fork fun z hz ↦ ?_)
      (interior_maximal subset_closure (cone x))
    have hz' := interior_subset (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp isOpen_interior hz hy)
    obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp hz' _ (cone z) self_mem_Ici
    exact ⟨w, hw', hw⟩

instance : CompletelyNormalSpace BinaryPrefix where
  completely_normal s t hs ht := by
    rw [Topology.IsUpperSet.nhdsSet_eq_principal_upperClosure,
      Topology.IsUpperSet.nhdsSet_eq_principal_upperClosure, Filter.disjoint_principal_principal]
    apply disjoint_left.mpr
    rintro _ ⟨x, hx, hxz⟩ ⟨y, hy, hyz⟩
    rcases List.prefix_or_prefix_of_prefix hxz hyz with h | h
    · exact disjoint_left.mp ht hx (closure_mono (singleton_subset_iff.mpr hy)
        (by rw [Topology.IsUpperSet.closure_singleton]; exact h))
    exact disjoint_left.mp hs (closure_mono (singleton_subset_iff.mpr hx)
      (by rw [Topology.IsUpperSet.closure_singleton]; exact h)) hy

/-- The tree is meagre because every singleton is nowhere dense. -/
theorem meagre : IsMeagre (univ : Set BinaryPrefix) := by
  rw [← iUnion_of_singleton BinaryPrefix]
  refine isMeagre_iUnion fun x ↦ IsNowhereDense.isMeagre ?_
  change interior (closure {x}) = ∅
  rw [Topology.IsUpperSet.closure_singleton]
  refine eq_empty_of_forall_notMem fun y hy ↦ ?_
  have hu := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp
    (isOpen_interior (s := Iic x))
  have hxy : y ≤ x := interior_subset hy
  have hx := hu hxy hy
  have hf : x.word ++ [true] <+: x.word :=
    interior_subset (hu (show x ≤ ⟨x.word ++ [true]⟩ from List.prefix_append _ _) hx)
  simpa using hf.length_le

end BinaryPrefix
end TopologyByExample
