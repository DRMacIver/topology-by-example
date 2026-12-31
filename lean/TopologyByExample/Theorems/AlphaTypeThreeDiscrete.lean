/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTypeThreeCompact
public import TopologyByExample.Theorems.AlphaTypeThreeSelection
public import TopologyByExample.Theorems.AlphaTypeThreeTight
public import TopologyByExample.Theorems.AlphaThreeQSets
import TopologyByExample.Operators.IndiscreteBlowUps
import TopologyByExample.Theorems.DiscreteLayerNetworks
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.QuotientCoverProperties
import TopologyByExample.Theorems.QuotientCoverTests
import TopologyByExample.Theorems.QuotientPointProperties
import TopologyByExample.Theorems.StronglyConnectedCovering

/-!
# Selection on σ-discrete spaces of pointwise countable type

Pass to the T₁ quotient. The third α-property and Fréchet selection
follow from the closed sets distinguishing an ultrafilter limit.
For the first α-property transfer the bounds on discrete layers from
compact subspaces. The quotient also applies to the compactness game
and the compact test for sequential closedness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open CardinalCharacteristics KolmogorovQuotient CoverGames

variable {X : Type*} [TopologicalSpace X] [R0Space X] [SigmaDiscreteSpace X]

section Normal

variable [CompletelyNormalSpace X]

/-- Use the quotient to extend the pointwise countable type test to R₀. -/
theorem three_of_discrete_type_r0 (h : PointwiseCountableType X) : Space .three X := by
  have := t1Space_iff_r0Space.mpr (inferInstance : R0Space X)
  have := completelyNormalSpace_iff.mpr (inferInstance : CompletelyNormalSpace X)
  have := SigmaDiscreteSpace.kolmogorov (X := X)
  exact alphaThree_iff.mp (three_of_discrete_type (pointwiseCountableType_iff.mpr h))

/-- Compact coherence supplies the countable tightness needed to apply
the discrete layers test for Fréchet selection in the quotient. -/
theorem frechet_of_discrete_type_r0 (h : PointwiseCountableType X) :
    FrechetUrysohnSpace X := by
  have := h.coherent_of_regular
  have := tight_of_discrete (X := X)
  have := t1Space_iff_r0Space.mpr (inferInstance : R0Space X)
  have := completelyNormalSpace_iff.mpr (inferInstance : CompletelyNormalSpace X)
  have := SigmaDiscreteSpace.kolmogorov (X := X)
  have := countablyTightSpace_iff.mpr (inferInstance : CountablyTightSpace X)
  exact frechetUrysohnSpace_iff.mp (frechet_of_discrete_type (pointwiseCountableType_iff.mpr h))

/-- Compact coherence supplies countable tightness and both properties
pass to the quotient. -/
theorem sequential_of_discrete_r0 [CompactlyCoherentSpace X] :
    SequentialSpace X := by
  have := tight_of_discrete (X := X)
  have := t1Space_iff_r0Space.mpr (inferInstance : R0Space X)
  have := completelyNormalSpace_iff.mpr (inferInstance : CompletelyNormalSpace X)
  have := SigmaDiscreteSpace.kolmogorov (X := X)
  have := countablyTightSpace_iff.mpr (inferInstance : CountablyTightSpace X)
  have := compactlyCoherentSpace_iff.mpr (inferInstance : CompactlyCoherentSpace X)
  exact sequentialSpace_iff.mp sequential_of_compactlyCoherent_discrete

/-- A maximal bounding number controls the discrete layers inside compacta. -/
theorem one_of_bounding_type (h : PointwiseCountableType X) (hb : boundingNumber = 𝔠) :
    Space .one X := by
  have := t1Space_iff_r0Space.mpr (inferInstance : R0Space X)
  have := completelyNormalSpace_iff.mpr (inferInstance : CompletelyNormalSpace X)
  have := SigmaDiscreteSpace.kolmogorov (X := X)
  refine alphaOne_iff.mp (of_pointwise_compact (pointwiseCountableType_iff.mpr h) ?_)
  intro K hk
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : CoreCompactSpace K := coreCompactSpace_of_locallyCompactSpace
  have : SigmaDiscreteSpace K :=
    SigmaDiscreteSpace.of_injective continuous_subtypeVal Subtype.val_injective
  exact one_of_bounding_coreCompact hb

/-- Without uncountable Q-sets the compact test spaces have the first α-property. -/
theorem one_of_no_largeQ_type (h : PointwiseCountableType X) (hq : ¬ GammaTowers.LargeQ) :
    Space .one X := by
  have := t1Space_iff_r0Space.mpr (inferInstance : R0Space X)
  have := completelyNormalSpace_iff.mpr (inferInstance : CompletelyNormalSpace X)
  have := SigmaDiscreteSpace.kolmogorov (X := X)
  refine alphaOne_iff.mp (of_pointwise_compact (pointwiseCountableType_iff.mpr h) ?_)
  intro K hk
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : CoreCompactSpace K := coreCompactSpace_of_locallyCompactSpace
  have : SigmaDiscreteSpace K :=
    SigmaDiscreteSpace.of_injective continuous_subtypeVal Subtype.val_injective
  exact one_of_no_largeQ_coreCompact hq

/-- A winning k-Menger strategy and α₄ give α₃ on the quotient. -/
theorem three_of_discrete_game_r0 [Space .four X] (hw : Wins .compact .fin .history X) :
    Space .three X := by
  have := t1Space_iff_r0Space.mpr (inferInstance : R0Space X)
  have := completelyNormalSpace_iff.mpr (inferInstance : CompletelyNormalSpace X)
  have := SigmaDiscreteSpace.kolmogorov (X := X)
  have := alphaFour_iff.mpr (inferInstance : Space .four X)
  exact alphaThree_iff.mp (three_of_game_discrete (QuotientCoverTests.wins_iff.mpr hw))

/-- A maximal bounding number suffices for the game argument on the quotient. -/
theorem one_of_bounding_game_r0 [Space .four X] (hb : boundingNumber = 𝔠)
    (hw : Wins .compact .fin .history X) : Space .one X := by
  have := t1Space_iff_r0Space.mpr (inferInstance : R0Space X)
  have := completelyNormalSpace_iff.mpr (inferInstance : CompletelyNormalSpace X)
  have := SigmaDiscreteSpace.kolmogorov (X := X)
  have := alphaFour_iff.mpr (inferInstance : Space .four X)
  exact alphaOne_iff.mp (one_of_bounding_game hb (QuotientCoverTests.wins_iff.mpr hw))

/-- In the absence of uncountable Q-sets apply the game argument on the quotient. -/
theorem one_of_no_largeQ_game_r0 [Space .four X] (hq : ¬ GammaTowers.LargeQ)
    (hw : Wins .compact .fin .history X) : Space .one X := by
  have := t1Space_iff_r0Space.mpr (inferInstance : R0Space X)
  have := completelyNormalSpace_iff.mpr (inferInstance : CompletelyNormalSpace X)
  have := SigmaDiscreteSpace.kolmogorov (X := X)
  have := alphaFour_iff.mpr (inferInstance : Space .four X)
  exact alphaOne_iff.mp (one_of_no_largeQ_game hq (QuotientCoverTests.wins_iff.mpr hw))

end Normal

section Collectionwise

variable [HereditarilyCollectionwiseNormalSpace X]

/-- Under hereditary collectionwise normality the compact test gives α₁ in ZFC. -/
theorem one_of_collectionwise_type (h : PointwiseCountableType X) : Space .one X := by
  have := t1Space_iff_r0Space.mpr (inferInstance : R0Space X)
  have := hereditarilyCollectionwiseNormalSpace_iff.mpr
    (inferInstance : HereditarilyCollectionwiseNormalSpace X)
  have := SigmaDiscreteSpace.kolmogorov (X := X)
  refine alphaOne_iff.mp (of_pointwise_compact (pointwiseCountableType_iff.mpr h) ?_)
  intro K hk
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : HereditarilyCollectionwiseNormalSpace K :=
    hereditaryCollectionwise_of_embedding IsEmbedding.subtypeVal
  have : CompletelyNormalSpace K := completelyNormal_of_hereditaryCollectionwise
  have : CoreCompactSpace K := coreCompactSpace_of_locallyCompactSpace
  have : SigmaDiscreteSpace K :=
    SigmaDiscreteSpace.of_injective continuous_subtypeVal Subtype.val_injective
  exact one_of_collectionwise_coreCompact

/-- The k-Menger game gives α₁ on the hereditarily collectionwise normal quotient. -/
theorem one_of_collectionwise_game_r0 [Space .four X] (hw : Wins .compact .fin .history X) :
    Space .one X := by
  have := t1Space_iff_r0Space.mpr (inferInstance : R0Space X)
  have := hereditarilyCollectionwiseNormalSpace_iff.mpr
    (inferInstance : HereditarilyCollectionwiseNormalSpace X)
  have := SigmaDiscreteSpace.kolmogorov (X := X)
  have := alphaFour_iff.mpr (inferInstance : Space .four X)
  exact alphaOne_iff.mp (one_of_collectionwise_game (QuotientCoverTests.wins_iff.mpr hw))

end Collectionwise

end TopologyByExample.Alpha
