/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinDiagonal.Independence
public import TopologyByExample.Spaces.RudinDiagonal.OriginalShrinking
public import TopologyByExample.Spaces.RudinDiagonal.Images
public import TopologyByExample.Spaces.RudinDiagonal.Separation
public import TopologyByExample.Theorems.SmallNetworks
public import TopologyByExample.Theorems.HighLeverageImplications
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CountableChainCondition

/-!
# Shrinking principles equivalent to the continuum hypothesis

A single separable surface supplies the converse of each implication.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.RudinDiagonal

open Cardinal Cardinals TopologicalSpace

/-- A consequence of Jones's lemma and the shrinking theorem at ℵ₁. -/
theorem separable_shrinking {X : Type} [TopologicalSpace X] [SeparableSpace X]
    [CountablyMetacompactSpace X] (ch : (𝔠 : Cardinal.{0}) = ℵ₁)
    (ht : NormalSpace X ∧ T2Space X)
    (h : SequentialSpace X ∨ CountablyTightSpace X ∧ ∀ x : X, IsGδ ({x} : Set X)) :
    ShrinkingSpace X := by
  have := ht.1
  have := ht.2
  have hd : density X ≤ 𝔠 := (density_eq_aleph0_iff.mpr inferInstance).le.trans
    aleph0_lt_continuum.le
  have he := HighLeverage.not_two_pow_aleph1_eq_c_separable_normal_implies_countableExtent
    (X := X) (by rw [ch]; exact (Cardinal.cantor _).ne')
  rcases h with hs | ⟨hc, hg⟩
  · have : CountablyTightSpace X := CompactHausdorff.sequential_countablyTight
    have : UniqueSequentialLimitsSpace X := ⟨fun h₁ h₂ ↦ tendsto_nhds_unique h₁ h₂⟩
    exact ChartShrinking.continuum ch ht he (PiBounds.sequential hd)
  have : T4Space X := ⟨⟩
  exact ChartShrinking.continuum ch ht he (SmallNetworks.tight hd hg)

/-- The two standard bounds on the cardinality of separable spaces
give a shrinking principle equivalent to CH. -/
theorem ch_iff_separable : (𝔠 : Cardinal.{0}) = ℵ₁ ↔
    ∀ (X : Type) [TopologicalSpace X] [SeparableSpace X] [CountablyMetacompactSpace X],
      NormalSpace X ∧ T2Space X →
        (SequentialSpace X ∨ CountablyTightSpace X ∧ ∀ x : X, IsGδ ({x} : Set X)) →
        ShrinkingSpace X := by
  refine ⟨fun ch _ _ _ _ ↦ separable_shrinking ch, fun h ↦ ?_⟩
  have := first_countable param embedding cover
  have := countably_paracompact
  exact shrinking_iff.mp (h Surface normal_hausdorff (Or.inl inferInstance))

/-- Under CH, cellularity bounds both the size of a first-countable
Hausdorff space and, given disjoint neighbourhoods, its extent. -/
theorem ccc_shrinking {X : Type} [TopologicalSpace X] [FirstCountableTopology X]
    [CountablyMetacompactSpace X] [CollectionwiseHausdorffSpace X]
    (ch : (𝔠 : Cardinal.{0}) = ℵ₁) (ht : NormalSpace X ∧ T2Space X)
    (hc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : ShrinkingSpace X := by
  have := ht.2
  have : CountablyTightSpace X := CompactHausdorff.sequential_countablyTight
  exact ChartShrinking.continuum ch ht (countableExtent_of_collectionwiseHausdorff hc)
    (card_le_continuum_iff.mp (card_le_continuum_of_cellularity_le_aleph0_of_character_le_aleph0
      (cellularity_eq_aleph0_iff.mpr hc).le (character_eq_aleph0_iff.mpr inferInstance).le))

/-- The same surface proves the converse of the cellularity criterion. -/
theorem ch_iff_ccc : (𝔠 : Cardinal.{0}) = ℵ₁ ↔
    ∀ (X : Type) [TopologicalSpace X] [FirstCountableTopology X]
      [CountablyMetacompactSpace X] [CollectionwiseHausdorffSpace X],
      NormalSpace X ∧ T2Space X →
        (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
          S.PairwiseDisjoint id → S.Countable) → ShrinkingSpace X := by
  refine ⟨fun ch _ _ _ _ _ ↦ ccc_shrinking ch, fun h ↦ ?_⟩
  have := first_countable param embedding cover
  have := countably_paracompact
  have := collectionwiseNormal_of_countableExtent extent normal_hausdorff
  have : CollectionwiseHausdorffSpace Surface := collectionwiseHausdorff_of_collectionwise
  exact shrinking_iff.mp (h Surface normal_hausdorff countableChainCondition_of_separableSpace)

end TopologyByExample.RudinDiagonal
