/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RegularGDelta
import Mathlib.Tactic.TypeStar

/-!
# Countable closed pseudocharacter and regular Gδ diagonals in sums

The diagonal of a disjoint sum is a union of two diagonals, each
inside a clopen subspace. Every point is in one such subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Use the clopen summands to transfer isolating families. -/
theorem CountableClosedPseudocharacter.sum_iff :
    CountableClosedPseudocharacter (X ⊕ Y) ↔
      CountableClosedPseudocharacter X ∧ CountableClosedPseudocharacter Y := by
  refine ⟨fun h ↦ ⟨of_injective h continuous_inl Sum.inl_injective,
    of_injective h continuous_inr Sum.inr_injective⟩, ?_⟩
  rintro ⟨hx, hy⟩ (x | y)
  · simpa only [image_singleton] using IsRegularGDelta.image
      (IsOpenEmbedding.inl (Y := Y)) IsClosedEmbedding.inl (hx x)
  simpa only [image_singleton] using IsRegularGDelta.image
    (IsOpenEmbedding.inr (X := X)) IsClosedEmbedding.inr (hy y)

/-- Split the diagonal into two pieces supported on the clopen summands. -/
theorem RegularGDeltaDiagonal.sum_iff : RegularGDeltaDiagonal (X ⊕ Y) ↔
    RegularGDeltaDiagonal X ∧ RegularGDeltaDiagonal Y := by
  refine ⟨fun h ↦ ⟨of_injective h continuous_inl Sum.inl_injective,
    of_injective h continuous_inr Sum.inr_injective⟩, ?_⟩
  rintro ⟨hx, hy⟩
  have he : diagonal (X ⊕ Y) = (Prod.map Sum.inl Sum.inl '' diagonal X) ∪
      (Prod.map Sum.inr Sum.inr '' diagonal Y) := by
    refine Subset.antisymm ?_ (union_subset ?_ ?_)
    · rintro ⟨x, y⟩ (h : x = y)
      subst y
      cases x with
      | inl a => exact Or.inl ⟨(a, a), rfl, rfl⟩
      | inr b => exact Or.inr ⟨(b, b), rfl, rfl⟩
    · rintro _ ⟨⟨x, y⟩, (h : x = y), rfl⟩
      exact congrArg Sum.inl h
    rintro _ ⟨⟨x, y⟩, (h : x = y), rfl⟩
    exact congrArg Sum.inr h
  rw [RegularGDeltaDiagonal, he]
  exact (IsRegularGDelta.image (IsOpenEmbedding.inl.prodMap IsOpenEmbedding.inl)
    (IsClosedEmbedding.inl.prodMap IsClosedEmbedding.inl) hx).union
    (IsRegularGDelta.image (IsOpenEmbedding.inr.prodMap IsOpenEmbedding.inr)
      (IsClosedEmbedding.inr.prodMap IsClosedEmbedding.inr) hy)

end TopologyByExample
