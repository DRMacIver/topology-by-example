/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.WeakDimensionUnion
import TopologyByExample.Theorems.WeakDimensionZeroProduct

/-!
# Products with a σ-compact weakly infinite-dimensional factor

Split one factor into compact subspaces and the other into zero-dimensional
subspaces. The product theorem for these pieces and the countable union theorem
apply if the product is completely normal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.PolishSpaces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The product of a σ-compact Hausdorff weakly infinite-dimensional space and a second
countable countable-dimensional space is weakly infinite-dimensional if completely normal. -/
public theorem weaklyInfiniteDimensional_prod_countableDimensional
    [T2Space X] [SigmaCompactSpace X] [WeaklyInfiniteDimensionalSpace X]
    [SecondCountableTopology Y] [CountableDimensionalSpace Y] [CompletelyNormalSpace (X × Y)] :
    WeaklyInfiniteDimensionalSpace (X × Y) := by
  obtain ⟨A, hA, hzero⟩ := CountableDimensionalSpace.out (X := Y)
  let f (i j : ℕ) : compactCovering X i × A j → X × Y := Prod.map Subtype.val Subtype.val
  let F (n : ℕ) := range (f (Nat.unpair n).1 (Nat.unpair n).2)
  refine weaklyInfiniteDimensional_of_countable_union (F := F) ?_ ?_
  · apply eq_univ_of_forall
    rintro ⟨x, y⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ ⋃ i, compactCovering X i by
      rw [iUnion_compactCovering]; exact mem_univ _)
    obtain ⟨j, hj⟩ := mem_iUnion.mp (show y ∈ ⋃ j, A j from hA.symm ▸ mem_univ _)
    refine mem_iUnion.mpr ⟨Nat.pair i j, ?_⟩
    dsimp only [F]
    rw [Nat.unpair_pair]
    exact ⟨(⟨x, hi⟩, ⟨y, hj⟩), rfl⟩
  intro n
  let i := (Nat.unpair n).1
  let j := (Nat.unpair n).2
  have : CompactSpace (compactCovering X i) :=
    isCompact_iff_compactSpace.mp (isCompact_compactCovering X i)
  have : WeaklyInfiniteDimensionalSpace (compactCovering X i) :=
    weaklyInfiniteDimensionalSpace_of_isClosedEmbedding
      (isCompact_compactCovering X i).isClosed.isClosedEmbedding_subtypeVal
  have := hzero j
  have h : IsEmbedding (f i j) := IsEmbedding.subtypeVal.prodMap IsEmbedding.subtypeVal
  exact (Homeomorph.weaklyInfiniteDimensionalSpace_iff h.toHomeomorph).mp
    weaklyInfiniteDimensional_prod_zeroDimensional

/-- The same product with the σ-compact factor on the right. -/
public theorem countableDimensional_prod_weaklyInfiniteDimensional
    [SecondCountableTopology X] [CountableDimensionalSpace X]
    [T2Space Y] [SigmaCompactSpace Y] [WeaklyInfiniteDimensionalSpace Y]
    [CompletelyNormalSpace (X × Y)] : WeaklyInfiniteDimensionalSpace (X × Y) := by
  have : CompletelyNormalSpace (Y × X) :=
    (Homeomorph.prodComm Y X).isEmbedding.completelyNormalSpace
  exact (Homeomorph.weaklyInfiniteDimensionalSpace_iff (Homeomorph.prodComm Y X)).mp
    weaklyInfiniteDimensional_prod_countableDimensional

end TopologyByExample.PolishSpaces
