/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.ClosedPairs

/-!
# Finite parts of an endpoint matching

A compact subset of the endpoint space contains both endpoints of only
finitely many edges of a closed discrete matching. Every subfamily of
this finite list can be marked by choosing exactly one endpoint per
desired edge.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

variable {X : Type*} {p q : Coordinate → X}

/-- The two endpoint maps are injective and have disjoint images. -/
structure Matching (p q : Coordinate → X) : Prop where
  left : Injective p
  right : Injective q
  disjoint : Disjoint (range p) (range q)

theorem Matching.pair_injective (h : Matching p q) : Injective (pair p q) :=
  fun _ _ he ↦ h.left (congrArg Prod.fst he)

/-- Edges with both endpoints in the given set. -/
def inside (p q : Coordinate → X) (L : Set X) : Set Coordinate :=
  {i | p i ∈ L ∧ q i ∈ L}

theorem Matching.finite_inside [TopologicalSpace X] (h : Matching p q)
    (hc : IsClosed (range (pair p q))) (hd : IsDiscrete (range (pair p q)))
    {L : Set X} (hl : IsCompact L) : (inside p q L).Finite := by
  have hf := ((hl.prod hl).inter_right hc).finite (hd.mono inter_subset_right)
  refine (hf.preimage h.pair_injective.injOn).subset fun i hi ↦ ?_
  exact ⟨hi, mem_range_self i⟩

/-- The endpoint selected on a marked edge is its left endpoint unless
that endpoint already belongs to the protected set K. -/
def selected (p q : Coordinate → X) (K : Set X) (J : Set Coordinate) : Set X :=
  p '' {i | i ∈ J ∧ p i ∉ K} ∪ q '' {i | i ∈ J ∧ p i ∈ K}

theorem Matching.left_selected (h : Matching p q) (K : Set X) (J : Set Coordinate)
    (i : Coordinate) : p i ∈ selected p q K J ↔ i ∈ J ∧ p i ∉ K := by
  have hn : p i ∉ q '' {j | j ∈ J ∧ p j ∈ K} :=
    fun he ↦ disjoint_left.mp h.disjoint (mem_range_self i) (image_subset_range _ _ he)
  rw [selected, mem_union, or_iff_left hn]
  exact h.left.mem_set_image

theorem Matching.right_selected (h : Matching p q) (K : Set X) (J : Set Coordinate)
    (i : Coordinate) : q i ∈ selected p q K J ↔ i ∈ J ∧ p i ∈ K := by
  have hn : q i ∉ p '' {j | j ∈ J ∧ p j ∉ K} :=
    fun he ↦ disjoint_left.mp h.disjoint (image_subset_range _ _ he) (mem_range_self i)
  rw [selected, mem_union, or_iff_right hn]
  exact h.right.mem_set_image

theorem selected_avoids {K : Set X} {J : Set Coordinate}
    (h : ∀ i ∈ J, p i ∈ K → q i ∉ K) : Disjoint (selected p q K J) K := by
  apply disjoint_left.mpr
  rintro _ (⟨i, ⟨_, hp⟩, rfl⟩ | ⟨i, ⟨hi, hp⟩, rfl⟩) hx
  · exact hp hx
  · exact h i hi hp hx

end TopologyByExample.ConnectedCuts.Boolean
