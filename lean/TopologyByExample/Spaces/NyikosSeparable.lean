/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NyikosCovering

/-!
# Hereditary separability of the Nyikos space

Inside each uncountable horizontal trace, a guessed ladder is a countable set
whose closure covers the later part of that trace. Adding the countable initial
remainder gives a countable dense subset contained in the trace itself. Taking
the union over all heights proves that every subspace is separable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics

variable (E : StripEnumeration) (G : GuessingLadderSystem)

/-- Any subset with bounded physical first coordinates is countable. -/
theorem countable_of_bounded {S : Set (BlockSpace E G)} (b : OmegaOne)
    (hS : ∀ x ∈ S, (physicalEquiv x).1 < b) : S.Countable :=
  Record.countable { carrier := S, bound := b, support := hS, cut := none }

/-- Each horizontal trace contains a countable subset dense in that trace. -/
theorem exists_countable_dense_row_subset (S : Set (BlockSpace E G)) (k : ℕ)
    (hrow : S ⊆ {x | x.2.2 = k}) :
    ∃ D : Set (BlockSpace E G), D.Countable ∧ D ⊆ S ∧ S ⊆ closure D := by
  by_cases hS : S.Countable
  · exact ⟨S, hS, subset_rfl, subset_closure⟩
  · obtain ⟨a, ha, hladder⟩ := exists_ladderRow_subset E G S k hrow hS
    let B : Set (BlockSpace E G) := {x | x ∈ S ∧ (physicalEquiv x).1 < blockCoordinate a 0}
    have hB : B.Countable := countable_of_bounded E G (blockCoordinate a 0) (fun _ hx ↦ hx.2)
    have hL : (ladderRow E G a ha k).Countable := countable_range _
    refine ⟨ladderRow E G a ha k ∪ B, hL.union hB, union_subset hladder (fun _ hx ↦ hx.1), ?_⟩
    intro x hx
    by_cases hfirst : (physicalEquiv x).1 < blockCoordinate a 0
    · exact subset_closure (Or.inr ⟨hx, hfirst⟩)
    · apply closure_mono (subset_union_left : ladderRow E G a ha k ⊆ _) _
      exact upper_rectangle_subset_closure_ladderRow E G a ha k
        ⟨le_of_not_gt hfirst, (hrow hx).ge⟩

/-- Every subset contains a countable subset dense in it. -/
theorem exists_countable_dense_subset (S : Set (BlockSpace E G)) :
    ∃ D : Set (BlockSpace E G), D.Countable ∧ D ⊆ S ∧ S ⊆ closure D := by
  classical
  have h (k : ℕ) := exists_countable_dense_row_subset E G
    {x | x ∈ S ∧ x.2.2 = k} k (fun _ hx ↦ hx.2)
  choose D hDc hDS hDense using h
  refine ⟨⋃ k, D k, countable_iUnion hDc, ?_, ?_⟩
  · intro x hx
    obtain ⟨k, hk⟩ := mem_iUnion.1 hx
    exact (hDS k hk).1
  · intro x hx
    exact closure_mono (subset_iUnion D x.2.2) (hDense x.2.2 ⟨hx, rfl⟩)

/-- Every subspace of the actual constructed space is separable. -/
theorem separableSpace_subspace (S : Set (BlockSpace E G)) : SeparableSpace S := by
  obtain ⟨D, hDc, hDS, hDense⟩ := exists_countable_dense_subset E G S
  rw [separableSpace_iff]
  refine ⟨(Subtype.val : S → BlockSpace E G) ⁻¹' D,
    hDc.preimage Subtype.val_injective, ?_⟩
  apply Subtype.dense_iff.2
  have he : (Subtype.val : S → BlockSpace E G) '' (Subtype.val ⁻¹' D) = D := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact hy
    · intro hx
      exact ⟨⟨x, hDS hx⟩, hx, rfl⟩
  rw [he]
  exact hDense

/-- In particular the constructed space is separable. -/
instance : SeparableSpace (BlockSpace E G) := by
  obtain ⟨D, hDc, _, hDense⟩ := exists_countable_dense_subset E G univ
  exact ⟨⟨D, hDc, fun _ ↦ hDense (mem_univ _)⟩⟩

end TopologyByExample.NyikosDowker
