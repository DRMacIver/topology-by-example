/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.DiagonalBounds
public import TopologyByExample.Cardinals.OpenIntersectionUnions
public import TopologyByExample.Operators.Sum
import Mathlib.Tactic.TypeStar

/-!
# Diagonal degree in topological sums

View the diagonal of the sum as the union of the two diagonals
inside clopen subspaces. For a point only one summand matters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

private theorem sum_diagonal_eq (X Y : Type u) :
    diagonal (X ⊕ Y) = (Prod.map Sum.inl Sum.inl '' diagonal X) ∪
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

/-- The diagonal degree of a sum is the maximum of the two degrees. -/
theorem diagonalDegree_sum (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    [T1Space X] [T1Space Y] :
    diagonalDegree (X ⊕ Y) = max (diagonalDegree X) (diagonalDegree Y) := by
  refine le_antisymm ?_ (max_le (diagonalDegree_le_of_injective continuous_inl Sum.inl_injective)
    (diagonalDegree_le_of_injective continuous_inr Sum.inr_injective))
  have hκ := (aleph0_le_diagonalDegree X).trans (le_max_left _ (diagonalDegree Y))
  rw [diagonalDegree_le_iff hκ, sum_diagonal_eq]
  exact (((diagonalDegree_le_iff hκ).mp (le_max_left ..)).image_id
    (IsOpenEmbedding.inl.prodMap IsOpenEmbedding.inl) hκ).union
    (((diagonalDegree_le_iff hκ).mp (le_max_right ..)).image_id
      (IsOpenEmbedding.inr.prodMap IsOpenEmbedding.inr) hκ)
    hκ (fun _ ↦ Subset.rfl) (fun _ _ ↦ rfl)

/-- The regular diagonal degree of a sum is the maximum of the two degrees. -/
theorem regularDiagonalDegree_sum (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    [T25Space X] [T25Space Y] :
    regularDiagonalDegree (X ⊕ Y) = max (regularDiagonalDegree X) (regularDiagonalDegree Y) := by
  refine le_antisymm ?_ (max_le
    (regularDiagonalDegree_le_of_injective continuous_inl Sum.inl_injective)
    (regularDiagonalDegree_le_of_injective continuous_inr Sum.inr_injective))
  have hκ := (aleph0_le_regularDiagonalDegree X).trans
    (le_max_left _ (regularDiagonalDegree Y))
  rw [regularDiagonalDegree_le_iff hκ, sum_diagonal_eq]
  exact (((regularDiagonalDegree_le_iff hκ).mp (le_max_left ..)).image_closure
    (IsOpenEmbedding.inl.prodMap IsOpenEmbedding.inl)
    (IsClosedEmbedding.inl.prodMap IsClosedEmbedding.inl) hκ).union
    (((regularDiagonalDegree_le_iff hκ).mp (le_max_right ..)).image_closure
      (IsOpenEmbedding.inr.prodMap IsOpenEmbedding.inr)
      (IsClosedEmbedding.inr.prodMap IsClosedEmbedding.inr) hκ)
    hκ (fun _ ↦ subset_closure) (fun _ _ ↦ closure_union)


/-- The closed pseudocharacter of a sum is the maximum for the summands. -/
theorem closedPseudocharacter_sum (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    [T2Space X] [T2Space Y] :
    closedPseudocharacter (X ⊕ Y) = max (closedPseudocharacter X) (closedPseudocharacter Y) := by
  refine le_antisymm ?_ (max_le
    (closedPseudocharacter_le_of_injective continuous_inl Sum.inl_injective)
    (closedPseudocharacter_le_of_injective continuous_inr Sum.inr_injective))
  have hκ := (aleph0_le_closedPseudocharacter X).trans
    (le_max_left _ (closedPseudocharacter Y))
  refine (closedPseudocharacter_le_iff_intersection hκ).mpr ?_
  rintro (x | y)
  · rw [← image_singleton]
    exact ((closedPseudocharacter_le_iff_intersection hκ).mp (le_max_left ..) x).image_closure
      IsOpenEmbedding.inl IsClosedEmbedding.inl hκ
  rw [← image_singleton]
  exact ((closedPseudocharacter_le_iff_intersection hκ).mp (le_max_right ..) y).image_closure
    IsOpenEmbedding.inr IsClosedEmbedding.inr hκ

end TopologyByExample.Cardinals
