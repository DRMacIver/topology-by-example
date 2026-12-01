/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinRealcompactParacompact
public import TopologyByExample.Spaces.RudinRealcompactCardinality
public import TopologyByExample.Theorems.DenseSubspaces
public import TopologyByExample.Spaces.RudinStatements

/-!
# Additional properties of Rudin's realcompactification

The original Dowker space is a dense subspace. Its failures of the countable
chain condition, extremal disconnectedness, scatteredness, and hereditary
normality therefore persist. The least point remains isolated.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped Cardinal Ordinal
open TopologyByExample.RudinDowker

namespace TopologyByExample.RudinRealcompactification

/-- Every coordinate has ordinal value at least `ω₁`. -/
theorem omegaOne_le_ordinal (x : Space) (n : ℕ) : ω₁ ≤ ordinal (x.coord n) := by
  simpa only [Cardinal.ord_aleph] using
    (Cardinal.ord_le.2 (Cardinal.aleph_one_le_iff.2
      ((x.cofinalities n).trans_le (Ordinal.cof_le_card _))))

/-- The least point of the original space remains isolated in the realcompactification. -/
theorem isOpen_singleton_constantOmegaOne :
    IsOpen ({inclusion constantOmegaOne} : Set Space) := by
  have he : box zero constantOmegaOne.coord = {inclusion constantOmegaOne} := by
    apply Subset.antisymm
    · intro x hx
      apply mem_singleton_iff.2
      apply Space.ext
      funext n
      apply ordinal_injective
      apply le_antisymm
      · exact ordinal_le_ordinal.2 ((hx n).2)
      · simpa only [inclusion, constantOmegaOne, ordinal_coordinate] using omegaOne_le_ordinal x n
    · exact singleton_subset_iff.2 (mem_box_zero_self (inclusion constantOmegaOne))
  exact he ▸ isOpen_box zero constantOmegaOne.coord

instance : HasIsolatedPoint Space :=
  ⟨⟨inclusion constantOmegaOne, isOpen_singleton_constantOmegaOne⟩⟩

instance : Infinite Space := Infinite.of_injective inclusion inclusion_injective

instance : Nontrivial Space := inferInstance

/-- The realcompactification is not scattered, since the original space is not scattered. -/
theorem not_scatteredSpace : ¬ScatteredSpace Space := by
  intro h
  let := h
  exact RudinDowker.not_scatteredSpace
    (ScatteredSpace.of_injective inclusion_injective isEmbedding_inclusion.continuous)

/-- The realcompactification is not hereditarily normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace Space := by
  intro h
  let := h
  exact RudinDowker.not_completelyNormalSpace isEmbedding_inclusion.isInducing.completelyNormalSpace

/-- The realcompactification fails the countable chain condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  fun h ↦ RudinDowker.not_countableChainCondition
    (ccc_of_isDenseInducing isDenseEmbedding_inclusion.isDenseInducing h)

/-- The realcompactification is not extremally disconnected. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected Space := by
  intro h
  let := h
  exact RudinDowker.not_extremallyDisconnected
    (extremallyDisconnected_of_isDenseInducing isDenseEmbedding_inclusion.isDenseInducing)

end TopologyByExample.RudinRealcompactification
