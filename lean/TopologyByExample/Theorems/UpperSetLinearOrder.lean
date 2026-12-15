/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Order.UpperLowerSetTopology
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Bases
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# The upper set topology on a linear order of size larger than the continuum

Give a linearly ordered set `α` the topology whose open sets are its upper sets. Any two nonempty
open sets meet, so the space satisfies the countable chain condition. The closed sets are the
lower sets; if two sets `s` and `t` are separated, then neither contains a point below a point
of the other, which in a linear order forces one of them to be empty, so the space is completely
normal. Every basis must contain, for each point `x`, an open set squeezed between `{x}` and
`Ici x`, and such a set determines `x`; hence the weight is at least the cardinality of `α`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.UpperSetLinearOrder

variable {α : Type*} [LinearOrder α] [TopologicalSpace α] [Topology.IsUpperSet α]

/-- A linear order with the upper set topology is completely normal: separated sets cannot both
be nonempty. -/
theorem completelyNormalSpace_of_isUpperSet : CompletelyNormalSpace α := by
  refine ⟨fun s t hs ht ↦ ?_⟩
  rcases s.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · simp
  rcases t.eq_empty_or_nonempty with rfl | ⟨y, hy⟩
  · simp
  exfalso
  rcases le_total x y with h | h
  · have hxt : x ∈ closure t := closure_mono (singleton_subset_iff.2 hy)
      (by rw [Topology.IsUpperSet.closure_singleton]; exact h)
    exact disjoint_left.1 ht hx hxt
  · have hys : y ∈ closure s := closure_mono (singleton_subset_iff.2 hx)
      (by rw [Topology.IsUpperSet.closure_singleton]; exact h)
    exact disjoint_left.1 hs hys hy

/-- In a linear order with the upper set topology, any two nonempty open sets meet, so every
family of pairwise disjoint nonempty open sets is countable. -/
theorem ccc_of_isUpperSet (S : Set (Set α)) (hS : ∀ s ∈ S, IsOpen s ∧ s.Nonempty)
    (hd : S.PairwiseDisjoint id) : S.Countable := by
  refine Set.Subsingleton.countable fun s hs t ht ↦ ?_
  by_contra hne
  obtain ⟨x, hx⟩ := (hS s hs).2
  obtain ⟨y, hy⟩ := (hS t ht).2
  have us : IsUpperSet s := Topology.IsUpperSet.isOpen_iff_isUpperSet.1 (hS s hs).1
  have ut : IsUpperSet t := Topology.IsUpperSet.isOpen_iff_isUpperSet.1 (hS t ht).1
  exact disjoint_left.1 (hd hs ht hne) (us (le_max_left x y) hx) (ut (le_max_right x y) hy)

/-- In a linear order with the upper set topology, every basis has at least as many members as
there are points. -/
theorem mk_le_of_isTopologicalBasis {B : Set (Set α)} (hB : IsTopologicalBasis B) :
    #α ≤ #B := by
  have key : ∀ x : α, ∃ b ∈ B, x ∈ b ∧ b ⊆ Ici x := fun x ↦
    hB.exists_subset_of_mem_open (mem_Ici.2 le_rfl)
      (Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (IsUpperSet.Ici x))
  choose f hfB hxf hfsub using key
  refine mk_le_of_injective (f := fun x ↦ (⟨f x, hfB x⟩ : B)) fun x y hxy ↦ ?_
  have h : f x = f y := congrArg Subtype.val hxy
  have h1 : x ≤ y := hfsub x (h ▸ hxf y)
  have h2 : y ≤ x := hfsub y (h ▸ hxf x)
  exact le_antisymm h1 h2

end TopologyByExample.UpperSetLinearOrder
