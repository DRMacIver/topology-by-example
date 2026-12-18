/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Prelude
public import TopologyByExample.Cardinals.Bases
public import TopologyByExample.Cardinals.Bridges
public import TopologyByExample.Cardinals.CountableExtent
public import TopologyByExample.Cardinals.CountableSpread
public import TopologyByExample.Cardinals.Density
public import TopologyByExample.Cardinals.FiniteProfileElementary
public import TopologyByExample.Cardinals.FiniteProfileIndiscrete
public import TopologyByExample.Cardinals.FiniteProfileOrders
public import TopologyByExample.Cardinals.FiniteProfilePresentation
public import TopologyByExample.Cardinals.Qualitative
public import TopologyByExample.Cardinals.Sizes
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Cardinals.Finite
public import TopologyByExample.Cardinals.FiniteBases
public import TopologyByExample.Cardinals.FiniteLindelof
public import TopologyByExample.Cardinals.FiniteProfile
public import TopologyByExample.Cardinals.FiniteProfileWave2
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Cardinals.StandardArens
public import TopologyByExample.Cardinals.StandardBoundingStar
public import TopologyByExample.Cardinals.StandardBox
public import TopologyByExample.Cardinals.StandardCPlus
public import TopologyByExample.Cardinals.StandardCofiniteFan
public import TopologyByExample.Cardinals.StandardCompact
public import TopologyByExample.Cardinals.StandardCountAppert
public import TopologyByExample.Cardinals.StandardCountArens
public import TopologyByExample.Cardinals.StandardCountBranch
public import TopologyByExample.Cardinals.StandardCountColumn
public import TopologyByExample.Cardinals.StandardCountDensityZero
public import TopologyByExample.Cardinals.StandardCountDuplicate
public import TopologyByExample.Cardinals.StandardCountNoetherian
public import TopologyByExample.Cardinals.StandardCountRationals
public import TopologyByExample.Cardinals.StandardCountSparse
public import TopologyByExample.Cardinals.StandardCubeValues
public import TopologyByExample.Cardinals.StandardDominatingOne
public import TopologyByExample.Cardinals.StandardDominatingReal
public import TopologyByExample.Cardinals.StandardExamples
public import TopologyByExample.Cardinals.StandardExtraFort
public import TopologyByExample.Cardinals.StandardFanOrder
public import TopologyByExample.Cardinals.StandardFanProducts
public import TopologyByExample.Cardinals.StandardFanTightness
public import TopologyByExample.Cardinals.StandardFanTrue
public import TopologyByExample.Cardinals.StandardForkPower
public import TopologyByExample.Cardinals.StandardFortCube
public import TopologyByExample.Cardinals.StandardFortissimoExamples
public import TopologyByExample.Cardinals.StandardKhalimsky
public import TopologyByExample.Cardinals.StandardLargeFans
public import TopologyByExample.Cardinals.StandardLines
public import TopologyByExample.Cardinals.StandardLong
public import TopologyByExample.Cardinals.StandardLongLex
public import TopologyByExample.Cardinals.StandardLoopCube
public import TopologyByExample.Cardinals.StandardMixedProducts
public import TopologyByExample.Cardinals.StandardMoreOrdinals
public import TopologyByExample.Cardinals.StandardNatPower
public import TopologyByExample.Cardinals.StandardNetwork
public import TopologyByExample.Cardinals.StandardNovak
public import TopologyByExample.Cardinals.StandardNovakCharacter
public import TopologyByExample.Cardinals.StandardNovakCofinite
public import TopologyByExample.Cardinals.StandardNovakDouble
public import TopologyByExample.Cardinals.StandardNovakPowers
public import TopologyByExample.Cardinals.StandardNovakTail
public import TopologyByExample.Cardinals.StandardOmegaArens
public import TopologyByExample.Cardinals.StandardOmegaArensValues
public import TopologyByExample.Cardinals.StandardOnePoint
public import TopologyByExample.Cardinals.StandardOrdinalExtra
public import TopologyByExample.Cardinals.StandardOrdinalFan
public import TopologyByExample.Cardinals.StandardOrdinals
public import TopologyByExample.Cardinals.StandardOrigins
public import TopologyByExample.Cardinals.StandardPlank
public import TopologyByExample.Cardinals.StandardProducts
public import TopologyByExample.Cardinals.StandardQualitative
public import TopologyByExample.Cardinals.StandardRays
public import TopologyByExample.Cardinals.StandardRigidCube
public import TopologyByExample.Cardinals.StandardRules
public import TopologyByExample.Cardinals.StandardScaleSizes
public import TopologyByExample.Cardinals.StandardSecondCountable
public import TopologyByExample.Cardinals.StandardSequentialFan
public import TopologyByExample.Cardinals.StandardSimpleProducts
public import TopologyByExample.Cardinals.StandardStoneBaire
public import TopologyByExample.Cardinals.StandardStoneCofinality
public import TopologyByExample.Cardinals.StandardStoneCofinite
public import TopologyByExample.Cardinals.StandardStoneCompact
public import TopologyByExample.Cardinals.StandardStoneDiscrete
public import TopologyByExample.Cardinals.StandardStoneDoubleCells
public import TopologyByExample.Cardinals.StandardStoneDoubleCompact
public import TopologyByExample.Cardinals.StandardStoneDoubleUniform
public import TopologyByExample.Cardinals.StandardStoneHalf
public import TopologyByExample.Cardinals.StandardStoneHorizontal
public import TopologyByExample.Cardinals.StandardStoneHyper
public import TopologyByExample.Cardinals.StandardStoneSplit
public import TopologyByExample.Cardinals.StandardStoneUnbounded
public import TopologyByExample.Cardinals.StandardStoneUniform
public import TopologyByExample.Cardinals.StandardStoneValues
public import TopologyByExample.Cardinals.StandardStoneWilansky
public import TopologyByExample.Cardinals.StandardTail
public import TopologyByExample.Cardinals.StandardTailExamples
public import TopologyByExample.Cardinals.StandardTightBounds
public import TopologyByExample.Cardinals.StandardTightNovak
public import TopologyByExample.Cardinals.StandardTreeProducts
public import TopologyByExample.Cardinals.StandardUpper
public import TopologyByExample.Cardinals.StandardWedge
public import TopologyByExample.Cardinals.Subspaces
public import TopologyByExample.Cardinals.Width
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Operators.CorePowerTransfers
public import TopologyByExample.Operators.CoreProductTransfers
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Spaces.AlexandroffPlank
public import TopologyByExample.Spaces.AlteredLongRay
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.ArensSpace
public import TopologyByExample.Spaces.BetaNWithOpenPointOverTwoUltrafilters
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.BoxRealPower
public import TopologyByExample.Spaces.CofiniteLeftRayOmegaOne
public import TopologyByExample.Spaces.CofiniteRightRayOmegaOnePlusOne
public import TopologyByExample.Spaces.CohenModifiedPlank
public import TopologyByExample.Spaces.ColumnLimitGrid
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.CompactUltrafilterSpaces
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.CountableCoreExampleBranches
public import TopologyByExample.Spaces.CountableCoreProfile
public import TopologyByExample.Spaces.CountableWedgeOmegaOnePlusOne
public import TopologyByExample.Spaces.CuratedPruningPass2Spaces
public import TopologyByExample.Spaces.DeletedDieudonnePlank
public import TopologyByExample.Spaces.DeletedFortCube
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DieudonnePlankCardinality
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.DoubleNovak
public import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Spaces.FinitePresentation22851dff
public import TopologyByExample.Spaces.FiniteSupportOrdinalPower
public import TopologyByExample.Spaces.FiniteT0Wave2
public import TopologyByExample.Spaces.ForkPower
public import TopologyByExample.Spaces.FortissimoCardinalities
public import TopologyByExample.Spaces.FortissimoSierpinski
public import TopologyByExample.Spaces.FortissimoTwoToC
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.KhalimskyOmegaOne
public import TopologyByExample.Spaces.KhalimskyOmegaOneOpen
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.LexicographicPlaneGroup
public import TopologyByExample.Spaces.LexicographicSquare
public import TopologyByExample.Spaces.LineWithDoubledRationals
public import TopologyByExample.Spaces.LiphamLocallyConnectedWitnesses
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLexicographicOrder
public import TopologyByExample.Spaces.LongLexicographicProduct
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRationalRay
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MengerNonSigmaCompactRealSet
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NaturalsContinuumPower
public import TopologyByExample.Spaces.NaturalsSupercontinuumPower
public import TopologyByExample.Spaces.NoetherianMAD
public import TopologyByExample.Spaces.NovakCofiniteExtension
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NovakSpace
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOneDoubledEndpoint
public import TopologyByExample.Spaces.OmegaOnePlusOnePlusReverseOmega
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.OpenNatTychonoffPlank
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.OpenProblemLiteratureSpaces
public import TopologyByExample.Spaces.OrdinalFan
public import TopologyByExample.Spaces.Pseudocircle
public import TopologyByExample.Spaces.RationalKTopology
public import TopologyByExample.Spaces.RealsCocountablePoint
public import TopologyByExample.Spaces.RealsContinuumPower
public import TopologyByExample.Spaces.ReverseNatExtensionOmegaOne
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidTreeExamples
public import TopologyByExample.Spaces.RigidTreeLayer
public import TopologyByExample.Spaces.ScaleDcpo
public import TopologyByExample.Spaces.ScatteredOmegaOneInterval
public import TopologyByExample.Spaces.ScatteredOmegaOneNatTail
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Spaces.SingleUltrafilter
public import TopologyByExample.Spaces.SmallPropertySetWitnesses
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.SorgenfreyPlane
public import TopologyByExample.Spaces.SparseGapGrid
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Spaces.StrongUltrafilter
public import TopologyByExample.Spaces.TightNovak
public import TopologyByExample.Spaces.TsabanDSpace
public import TopologyByExample.Spaces.UltrafilterCofinite
public import TopologyByExample.Spaces.UltrafilterDiscreteExtension
public import TopologyByExample.Spaces.UniformUltrafilterDoubledCantor
public import TopologyByExample.Spaces.UniformUltrafilterOmegaOne
public import TopologyByExample.Spaces.VaughanSpace
public import TopologyByExample.Spaces.WilanskyUltrafilterSpace
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.EventualBounds
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.SampleTrivialResolutions
public import TopologyByExample.Theorems.SizeTwoGapResolutions
public import TopologyByExample.Theorems.SmallCardinalities
public import TopologyByExample.Theorems.SmallClasses
public meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Cardinal functions, comparisons and computations

GENERATED by `tools/gen_content_check.py` from `content/`. Do not edit by hand: change the
content and regenerate. The Python tests fail if this file is out of date.

Every theorem and every asserted property value of a space whose verification status in
`content/` is `lean` is stated here from the content (the property expressions of
`content/properties/`, instantiated at the space's Lean type or at the operator's Lean
construction) and proved by the declaration the content names, or by instance search. The
Mathlib declarations the content cites are checked for kind and module. If the content and the
Lean drift apart, `lake build` fails.

The generator was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

-- Generated lines are not wrapped.
set_option linter.style.longLine false
-- The conditions on a family's parameters are bound by name (`h_<condition>`), so that proofs can
-- refer to them, whether or not a given proof does.
set_option linter.unusedVariables false
-- This validation-only module intentionally exports no named declarations.
set_option linter.privateModule false
-- Per-command style linters for hand-written source are a large share of this module's cost.
set_option linter.dupNamespace false
set_option linter.unnecessarySeqFocus false
set_option linter.style.docString false
set_option linter.style.nameCheck false
set_option linter.internalConstructors false
set_option linter.tacticAnalysis false
set_option linter.overlappingInstances false
set_option linter.concreteInstances false
set_option linter.unusedDecidableInType false
set_option linter.unusedFintypeInType false
set_option linter.style.whitespace false

universe u v

open Set Filter Topology Cardinal

namespace TopologyByExample.Generated.ContentCheck.CardinalFunctions

section
variable {X : Type u} [TopologicalSpace X]

-- second-countable
example : TopologyByExample.Cardinals.weight X = (ℵ₀ : Cardinal) ↔
    (SecondCountableTopology X) := TopologyByExample.Cardinals.weight_eq_aleph0_iff

-- separable
example : TopologyByExample.Cardinals.density X = (ℵ₀ : Cardinal) ↔
    (TopologicalSpace.SeparableSpace X) := TopologyByExample.Cardinals.density_eq_aleph0_iff

-- countable-chain-condition
example : TopologyByExample.Cardinals.cellularity X = (ℵ₀ : Cardinal) ↔
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.Cardinals.cellularity_eq_aleph0_iff

-- lindelof
example : TopologyByExample.Cardinals.lindelofDegree X = (ℵ₀ : Cardinal) ↔
    (LindelofSpace X) := TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff

-- first-countable
example : TopologyByExample.Cardinals.character X = (ℵ₀ : Cardinal) ↔
    (FirstCountableTopology X) := TopologyByExample.Cardinals.character_eq_aleph0_iff

-- countable-pi-weight
example : TopologyByExample.Cardinals.piWeight X = (ℵ₀ : Cardinal) ↔
    (TopologyByExample.CountablePiWeight X) := TopologyByExample.Cardinals.piWeight_eq_aleph0_iff

-- countable-network
example : TopologyByExample.Cardinals.networkWeight X = (ℵ₀ : Cardinal) ↔
    (TopologyByExample.CountableNetwork X) := TopologyByExample.Cardinals.networkWeight_eq_aleph0_iff

-- countable-pi-character
example : TopologyByExample.Cardinals.piCharacter X = (ℵ₀ : Cardinal) ↔
    (TopologyByExample.CountablePiCharacter X) := TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff

-- gdelta-points
example [T1Space X] : TopologyByExample.Cardinals.pseudocharacter X = (ℵ₀ : Cardinal) ↔
    (∀ x : X, IsGδ ({x} : Set X)) := TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff

-- countable-tightness
example : TopologyByExample.Cardinals.tightness X = (ℵ₀ : Cardinal) ↔
    (TopologyByExample.CountablyTightSpace X) := TopologyByExample.Cardinals.tightness_eq_aleph0_iff

-- countable-spread
example : TopologyByExample.Cardinals.spread X = (ℵ₀ : Cardinal) ↔
    (TopologyByExample.CountableSpread X) := TopologyByExample.Cardinals.spread_eq_aleph0_iff

-- countable-extent
example : TopologyByExample.Cardinals.extent X = (ℵ₀ : Cardinal) ↔
    (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.Cardinals.extent_eq_aleph0_iff

-- hereditarily-separable
example : TopologyByExample.Cardinals.hereditaryDensity X = (ℵ₀ : Cardinal) ↔
    (TopologyByExample.HereditarilySeparableSpace X) := TopologyByExample.Cardinals.hereditaryDensity_countable_iff

-- hereditarily-lindelof
example : TopologyByExample.Cardinals.hereditaryLindelof X = (ℵ₀ : Cardinal) ↔
    (HereditarilyLindelofSpace X) := TopologyByExample.Cardinals.hereditaryLindelof_countable_iff

-- countable
example : Cardinal.mk X ≤ (ℵ₀ : Cardinal) ↔
    (Countable X) := Cardinal.mk_le_aleph0_iff

-- finite
example : Cardinal.mk X < (ℵ₀ : Cardinal) ↔
    (Finite X) := Cardinal.mk_lt_aleph0_iff

-- empty-space-property
example : Cardinal.mk X = (0 : Cardinal) ↔
    (IsEmpty X) := Cardinal.mk_eq_zero_iff

-- subsingleton
example : Cardinal.mk X ≤ (1 : Cardinal) ↔
    (Subsingleton X) := Cardinal.le_one_iff_subsingleton

-- at-least-three-points
example : (3 : Cardinal) ≤ Cardinal.mk X ↔
    (3 ≤ Cardinal.mk X) := Iff.rfl

-- at-least-four-points
example : (4 : Cardinal) ≤ Cardinal.mk X ↔
    (4 ≤ Cardinal.mk X) := Iff.rfl

-- countably-infinite
example : Cardinal.mk X = (ℵ₀ : Cardinal) ↔
    (Cardinal.mk X = Cardinal.aleph0) := Iff.rfl

-- cardinality-aleph-one
example : Cardinal.mk X = (ℵ₁ : Cardinal) ↔
    (Cardinal.mk X = Cardinal.aleph 1) := Iff.rfl

-- cardinality-c
example : Cardinal.mk X = (𝔠 : Cardinal) ↔
    (Cardinal.mk X = Cardinal.continuum) := Iff.rfl

-- cardinality-at-most-c
example : Cardinal.mk X ≤ (𝔠 : Cardinal) ↔
    (Cardinal.mk X ≤ Cardinal.continuum) := Iff.rfl

-- cardinality-less-than-c
example : Cardinal.mk X < (𝔠 : Cardinal) ↔
    (Cardinal.mk X < Cardinal.continuum) := Iff.rfl

-- cardinality-2-to-c
example : Cardinal.mk X = (2^𝔠 : Cardinal) ↔
    (Cardinal.mk X = 2 ^ Cardinal.continuum) := Iff.rfl

-- cardinality-at-most-2-to-c
example : Cardinal.mk X ≤ (2^𝔠 : Cardinal) ↔
    (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) := Iff.rfl

-- cardinality-less-than-2-to-c
example : Cardinal.mk X < (2^𝔠 : Cardinal) ↔
    (Cardinal.mk X < 2 ^ Cardinal.continuum) := Iff.rfl

-- density-at-most-c
example : TopologyByExample.Cardinals.density X ≤ (𝔠 : Cardinal) ↔
    (TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) := Iff.rfl

-- weight-at-most-c
example : TopologyByExample.Cardinals.weight X ≤ (𝔠 : Cardinal) ↔
    (TopologyByExample.WeightAtMostContinuum X) := TopologyByExample.Cardinals.weight_le_continuum_iff

example : TopologyByExample.Cardinals.cellularity X ≤ TopologyByExample.Cardinals.density X :=
  TopologyByExample.Cardinals.cellularity_le_density X

example : TopologyByExample.Cardinals.density X ≤ TopologyByExample.Cardinals.piWeight X :=
  TopologyByExample.Cardinals.density_le_piWeight X

example : TopologyByExample.Cardinals.piWeight X ≤ TopologyByExample.Cardinals.weight X :=
  TopologyByExample.Cardinals.piWeight_le_weight X

example : TopologyByExample.Cardinals.density X ≤ TopologyByExample.Cardinals.networkWeight X :=
  TopologyByExample.Cardinals.density_le_networkWeight X

example : TopologyByExample.Cardinals.networkWeight X ≤ TopologyByExample.Cardinals.weight X :=
  TopologyByExample.Cardinals.networkWeight_le_weight X

example : TopologyByExample.Cardinals.networkWeight X ≤ TopologyByExample.Cardinals.card X :=
  TopologyByExample.Cardinals.networkWeight_le_card X

example : TopologyByExample.Cardinals.lindelofDegree X ≤ TopologyByExample.Cardinals.networkWeight X :=
  TopologyByExample.Cardinals.lindelofDegree_le_networkWeight X

example : TopologyByExample.Cardinals.character X ≤ TopologyByExample.Cardinals.weight X :=
  TopologyByExample.Cardinals.character_le_weight X

example : TopologyByExample.Cardinals.piCharacter X ≤ TopologyByExample.Cardinals.character X :=
  TopologyByExample.Cardinals.piCharacter_le_character X

example : TopologyByExample.Cardinals.piCharacter X ≤ TopologyByExample.Cardinals.piWeight X :=
  TopologyByExample.Cardinals.piCharacter_le_piWeight X

example : TopologyByExample.Cardinals.tightness X ≤ TopologyByExample.Cardinals.character X :=
  TopologyByExample.Cardinals.tightness_le_character X

example [T1Space X] : TopologyByExample.Cardinals.pseudocharacter X ≤ TopologyByExample.Cardinals.character X :=
  TopologyByExample.Cardinals.pseudocharacter_le_character X

example [T1Space X] : TopologyByExample.Cardinals.pseudocharacter X ≤ TopologyByExample.Cardinals.card X :=
  TopologyByExample.Cardinals.pseudocharacter_le_card X

example : TopologyByExample.Cardinals.extent X ≤ TopologyByExample.Cardinals.spread X :=
  TopologyByExample.Cardinals.extent_le_spread X

example : TopologyByExample.Cardinals.extent X ≤ TopologyByExample.Cardinals.lindelofDegree X :=
  TopologyByExample.Cardinals.extent_le_lindelofDegree X

example : TopologyByExample.Cardinals.cellularity X ≤ TopologyByExample.Cardinals.spread X :=
  TopologyByExample.Cardinals.cellularity_le_spread X

example : TopologyByExample.Cardinals.density X ≤ TopologyByExample.Cardinals.hereditaryDensity X :=
  TopologyByExample.Cardinals.density_le_hereditaryDensity X

example : TopologyByExample.Cardinals.lindelofDegree X ≤ TopologyByExample.Cardinals.hereditaryLindelof X :=
  TopologyByExample.Cardinals.lindelofDegree_le_hereditaryLindelof X

example : TopologyByExample.Cardinals.spread X ≤ TopologyByExample.Cardinals.hereditaryDensity X :=
  TopologyByExample.Cardinals.spread_le_hereditaryDensity X

example : TopologyByExample.Cardinals.spread X ≤ TopologyByExample.Cardinals.hereditaryLindelof X :=
  TopologyByExample.Cardinals.spread_le_hereditaryLindelof X

example : TopologyByExample.Cardinals.hereditaryDensity X ≤ TopologyByExample.Cardinals.networkWeight X :=
  TopologyByExample.Cardinals.hereditaryDensity_le_networkWeight X

example : TopologyByExample.Cardinals.hereditaryLindelof X ≤ TopologyByExample.Cardinals.networkWeight X :=
  TopologyByExample.Cardinals.hereditaryLindelof_le_networkWeight X

example : TopologyByExample.Cardinals.tightness X ≤ TopologyByExample.Cardinals.networkWeight X :=
  TopologyByExample.Cardinals.tightness_le_networkWeight X

example : TopologyByExample.Cardinals.tightness X ≤ TopologyByExample.Cardinals.hereditaryDensity X :=
  TopologyByExample.Cardinals.tightness_le_hereditaryDensity X

example [T2Space X] : TopologyByExample.Cardinals.pseudocharacter X ≤ TopologyByExample.Cardinals.hereditaryLindelof X :=
  TopologyByExample.Cardinals.pseudocharacter_le_hereditaryLindelof X

example : (ℵ₀ : Cardinal) ≤ TopologyByExample.Cardinals.card X :=
  TopologyByExample.Cardinals.aleph0_le_card X

example : (ℵ₀ : Cardinal) ≤ TopologyByExample.Cardinals.weight X :=
  TopologyByExample.Cardinals.aleph0_le_weight X

example : (ℵ₀ : Cardinal) ≤ TopologyByExample.Cardinals.density X :=
  TopologyByExample.Cardinals.aleph0_le_density X

example : (ℵ₀ : Cardinal) ≤ TopologyByExample.Cardinals.cellularity X :=
  TopologyByExample.Cardinals.aleph0_le_cellularity X

example : (ℵ₀ : Cardinal) ≤ TopologyByExample.Cardinals.lindelofDegree X :=
  TopologyByExample.Cardinals.aleph0_le_lindelofDegree X

example : (ℵ₀ : Cardinal) ≤ TopologyByExample.Cardinals.character X :=
  TopologyByExample.Cardinals.aleph0_le_character X

example : (ℵ₀ : Cardinal) ≤ TopologyByExample.Cardinals.piWeight X :=
  TopologyByExample.Cardinals.aleph0_le_piWeight X

example : (ℵ₀ : Cardinal) ≤ TopologyByExample.Cardinals.networkWeight X :=
  TopologyByExample.Cardinals.aleph0_le_networkWeight X

example : (ℵ₀ : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter X :=
  TopologyByExample.Cardinals.aleph0_le_piCharacter X

example : (ℵ₀ : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter X :=
  TopologyByExample.Cardinals.aleph0_le_pseudocharacter X

example : (ℵ₀ : Cardinal) ≤ TopologyByExample.Cardinals.tightness X :=
  TopologyByExample.Cardinals.aleph0_le_tightness X

example : (ℵ₀ : Cardinal) ≤ TopologyByExample.Cardinals.spread X :=
  TopologyByExample.Cardinals.aleph0_le_spread X

example : (ℵ₀ : Cardinal) ≤ TopologyByExample.Cardinals.extent X :=
  TopologyByExample.Cardinals.aleph0_le_extent X

example : (ℵ₀ : Cardinal) ≤ TopologyByExample.Cardinals.hereditaryDensity X :=
  TopologyByExample.Cardinals.aleph0_le_hereditaryDensity X

example : (ℵ₀ : Cardinal) ≤ TopologyByExample.Cardinals.hereditaryLindelof X :=
  TopologyByExample.Cardinals.aleph0_le_hereditaryLindelof X

example [TopologyByExample.AlmostDiscreteSpace X] : TopologyByExample.Cardinals.card X ≤ TopologyByExample.Cardinals.cellularity X :=
  TopologyByExample.Cardinals.Standard.card_le_cellularity_of_almostDiscrete X

example [TopologyByExample.AlmostDiscreteSpace X] : TopologyByExample.Cardinals.lindelofDegree X ≤ TopologyByExample.Cardinals.extent X :=
  TopologyByExample.Cardinals.Standard.lindelofDegree_le_extent_of_almostDiscrete X

example [TopologyByExample.ScatteredSpace X] : TopologyByExample.Cardinals.piWeight X ≤ TopologyByExample.Cardinals.cellularity X :=
  TopologyByExample.Cardinals.Standard.piWeight_le_cellularity_of_scattered X

example [TopologyByExample.ScatteredSpace X] : TopologyByExample.Cardinals.piCharacter X ≤ TopologyByExample.Cardinals.tightness X :=
  TopologyByExample.Cardinals.Standard.piCharacter_le_tightness_of_scattered X

example [TopologyByExample.ScatteredSpace X] : TopologyByExample.Cardinals.hereditaryDensity X ≤ TopologyByExample.Cardinals.spread X :=
  TopologyByExample.Cardinals.Standard.hereditaryDensity_le_spread_of_scattered X

example [CompactSpace X] [T2Space X] : TopologyByExample.Cardinals.weight X ≤ TopologyByExample.Cardinals.networkWeight X :=
  TopologyByExample.Cardinals.Standard.weight_le_networkWeight_of_compact X

example [CompactSpace X] [T2Space X] : TopologyByExample.Cardinals.character X ≤ TopologyByExample.Cardinals.pseudocharacter X :=
  TopologyByExample.Cardinals.Standard.character_le_pseudocharacter_of_compact X

example : Cardinal.mk X ≤ TopologyByExample.Cardinals.card X :=
  TopologyByExample.Cardinals.mk_le_card X

example [DiscreteTopology X] : TopologyByExample.Cardinals.card X ≤ TopologyByExample.Cardinals.cellularity X :=
  TopologyByExample.Cardinals.card_le_cellularity_of_discrete X

example [DiscreteTopology X] : TopologyByExample.Cardinals.card X ≤ TopologyByExample.Cardinals.extent X :=
  TopologyByExample.Cardinals.card_le_extent_of_discrete X

example (h : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.extent X :=
  TopologyByExample.Cardinals.continuum_le_extent_of_exists_closed_discrete h

example [T0Space X] (h0 : TopologyByExample.Cardinals.weight X ≤ (ℵ₀ : Cardinal)) : TopologyByExample.Cardinals.card X ≤ (𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.card_le_continuum_of_weight_le_aleph0 h0

example (h0 : TopologyByExample.Cardinals.card X ≤ (ℵ₀ : Cardinal)) : TopologyByExample.Cardinals.weight X ≤ (𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.weight_le_continuum_of_card_le_aleph0 h0

example [T2Space X] (h0 : TopologyByExample.Cardinals.density X ≤ (𝔠 : Cardinal)) (h1 : TopologyByExample.Cardinals.character X ≤ (ℵ₀ : Cardinal)) : TopologyByExample.Cardinals.card X ≤ (𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.card_le_continuum_of_density_le_continuum_of_character_le_aleph0 h0 h1

example [T2Space X] (h0 : TopologyByExample.Cardinals.cellularity X ≤ (ℵ₀ : Cardinal)) (h1 : TopologyByExample.Cardinals.character X ≤ (ℵ₀ : Cardinal)) : TopologyByExample.Cardinals.card X ≤ (𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.card_le_continuum_of_cellularity_le_aleph0_of_character_le_aleph0 h0 h1

example [T2Space X] (h0 : TopologyByExample.Cardinals.character X ≤ (ℵ₀ : Cardinal)) (h1 : TopologyByExample.Cardinals.lindelofDegree X ≤ (ℵ₀ : Cardinal)) : TopologyByExample.Cardinals.card X ≤ (𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.card_le_continuum_of_character_le_aleph0_of_lindelofDegree_le_aleph0 h0 h1

example [T2Space X] (h0 : TopologyByExample.Cardinals.cellularity X ≤ (ℵ₀ : Cardinal)) (h1 : TopologyByExample.Cardinals.lindelofDegree X ≤ (ℵ₀ : Cardinal)) (h2 : TopologyByExample.Cardinals.character X ≤ (𝔠 : Cardinal)) : TopologyByExample.Cardinals.density X ≤ (𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.density_le_continuum_of_ccc_lindelof_character_le_continuum h0 h1 h2

example (h0 : TopologyByExample.Cardinals.density X ≤ (ℵ₀ : Cardinal)) (h1 : TopologyByExample.Cardinals.piCharacter X ≤ (ℵ₀ : Cardinal)) : TopologyByExample.Cardinals.piWeight X ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter h0 h1

example (h0 : TopologyByExample.Cardinals.density X ≤ (ℵ₁ : Cardinal)) (h1 : TopologyByExample.Cardinals.piCharacter X ≤ (ℵ₁ : Cardinal)) : TopologyByExample.Cardinals.piWeight X ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter h0 h1

example (h0 : TopologyByExample.Cardinals.density X ≤ (Cardinal.aleph 2 : Cardinal)) (h1 : TopologyByExample.Cardinals.piCharacter X ≤ (Cardinal.aleph 2 : Cardinal)) : TopologyByExample.Cardinals.piWeight X ≤ (Cardinal.aleph 2 : Cardinal) :=
  TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter h0 h1

example (h0 : TopologyByExample.Cardinals.density X ≤ (𝔠 : Cardinal)) (h1 : TopologyByExample.Cardinals.piCharacter X ≤ (𝔠 : Cardinal)) : TopologyByExample.Cardinals.piWeight X ≤ (𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter h0 h1

example (h0 : TopologyByExample.Cardinals.density X ≤ (Order.succ 𝔠 : Cardinal)) (h1 : TopologyByExample.Cardinals.piCharacter X ≤ (Order.succ 𝔠 : Cardinal)) : TopologyByExample.Cardinals.piWeight X ≤ (Order.succ 𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter h0 h1

example (h0 : TopologyByExample.Cardinals.density X ≤ (2^ℵ₁ : Cardinal)) (h1 : TopologyByExample.Cardinals.piCharacter X ≤ (2^ℵ₁ : Cardinal)) : TopologyByExample.Cardinals.piWeight X ≤ (2^ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter h0 h1

example (h0 : TopologyByExample.Cardinals.density X ≤ (2^𝔠 : Cardinal)) (h1 : TopologyByExample.Cardinals.piCharacter X ≤ (2^𝔠 : Cardinal)) : TopologyByExample.Cardinals.piWeight X ≤ (2^𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter h0 h1

example (h0 : TopologyByExample.Cardinals.density X ≤ (2 ^ ((2 : Cardinal) ^ ℵ₁) : Cardinal)) (h1 : TopologyByExample.Cardinals.piCharacter X ≤ (2 ^ ((2 : Cardinal) ^ ℵ₁) : Cardinal)) : TopologyByExample.Cardinals.piWeight X ≤ (2 ^ ((2 : Cardinal) ^ ℵ₁) : Cardinal) :=
  TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter h0 h1

example (h0 : TopologyByExample.Cardinals.density X ≤ (2 ^ ((2 : Cardinal) ^ 𝔠) : Cardinal)) (h1 : TopologyByExample.Cardinals.piCharacter X ≤ (2 ^ ((2 : Cardinal) ^ 𝔠) : Cardinal)) : TopologyByExample.Cardinals.piWeight X ≤ (2 ^ ((2 : Cardinal) ^ 𝔠) : Cardinal) :=
  TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter h0 h1

example {X : Type} [TopologicalSpace X] (h0 : TopologyByExample.Cardinals.density X ≤ ((𝔠 : Cardinal.{0}).ord.cof : Cardinal)) (h1 : TopologyByExample.Cardinals.piCharacter X ≤ ((𝔠 : Cardinal.{0}).ord.cof : Cardinal)) : TopologyByExample.Cardinals.piWeight X ≤ ((𝔠 : Cardinal.{0}).ord.cof : Cardinal) :=
  TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter h0 h1

example {X : Type} [TopologicalSpace X] (h0 : TopologyByExample.Cardinals.density X ≤ (TopologyByExample.Cardinals.Standard.logPower : Cardinal)) (h1 : TopologyByExample.Cardinals.piCharacter X ≤ (TopologyByExample.Cardinals.Standard.logPower : Cardinal)) : TopologyByExample.Cardinals.piWeight X ≤ (TopologyByExample.Cardinals.Standard.logPower : Cardinal) :=
  TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter h0 h1

example {X : Type} [TopologicalSpace X] (h0 : TopologyByExample.Cardinals.density X ≤ (TopologyByExample.Cardinals.Standard.countableSeparation ℝ : Cardinal)) (h1 : TopologyByExample.Cardinals.piCharacter X ≤ (TopologyByExample.Cardinals.Standard.countableSeparation ℝ : Cardinal)) : TopologyByExample.Cardinals.piWeight X ≤ (TopologyByExample.Cardinals.Standard.countableSeparation ℝ : Cardinal) :=
  TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter h0 h1

example {X : Type} [TopologicalSpace X] (h0 : TopologyByExample.Cardinals.density X ≤ (TopologyByExample.Cardinals.Standard.dominatingReal : Cardinal)) (h1 : TopologyByExample.Cardinals.piCharacter X ≤ (TopologyByExample.Cardinals.Standard.dominatingReal : Cardinal)) : TopologyByExample.Cardinals.piWeight X ≤ (TopologyByExample.Cardinals.Standard.dominatingReal : Cardinal) :=
  TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter h0 h1

example {X : Type} [TopologicalSpace X] (h0 : TopologyByExample.Cardinals.density X ≤ (max 𝔠 TopologyByExample.Cardinals.Standard.uniformCharacter : Cardinal)) (h1 : TopologyByExample.Cardinals.piCharacter X ≤ (max 𝔠 TopologyByExample.Cardinals.Standard.uniformCharacter : Cardinal)) : TopologyByExample.Cardinals.piWeight X ≤ (max 𝔠 TopologyByExample.Cardinals.Standard.uniformCharacter : Cardinal) :=
  TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter h0 h1

example {X : Type} [TopologicalSpace X] (h0 : TopologyByExample.Cardinals.density X ≤ (TopologyByExample.Cardinals.Standard.boundingStar : Cardinal)) (h1 : TopologyByExample.Cardinals.piCharacter X ≤ (TopologyByExample.Cardinals.Standard.boundingStar : Cardinal)) : TopologyByExample.Cardinals.piWeight X ≤ (TopologyByExample.Cardinals.Standard.boundingStar : Cardinal) :=
  TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter h0 h1

example {X : Type} [TopologicalSpace X] (h0 : TopologyByExample.Cardinals.density X ≤ (TopologyByExample.Cardinals.Standard.densityZeroCof : Cardinal)) (h1 : TopologyByExample.Cardinals.piCharacter X ≤ (TopologyByExample.Cardinals.Standard.densityZeroCof : Cardinal)) : TopologyByExample.Cardinals.piWeight X ≤ (TopologyByExample.Cardinals.Standard.densityZeroCof : Cardinal) :=
  TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter h0 h1

example {X : Type} [TopologicalSpace X] (h0 : TopologyByExample.Cardinals.density X ≤ (TopologyByExample.Cardinals.Standard.ordinalFanCof : Cardinal)) (h1 : TopologyByExample.Cardinals.piCharacter X ≤ (TopologyByExample.Cardinals.Standard.ordinalFanCof : Cardinal)) : TopologyByExample.Cardinals.piWeight X ≤ (TopologyByExample.Cardinals.Standard.ordinalFanCof : Cardinal) :=
  TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter h0 h1

example {X : Type} [TopologicalSpace X] (h0 : TopologyByExample.Cardinals.density X ≤ (TopologyByExample.CardinalCharacteristics.dominatingNumber : Cardinal)) (h1 : TopologyByExample.Cardinals.piCharacter X ≤ (TopologyByExample.CardinalCharacteristics.dominatingNumber : Cardinal)) : TopologyByExample.Cardinals.piWeight X ≤ (TopologyByExample.CardinalCharacteristics.dominatingNumber : Cardinal) :=
  TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter h0 h1

example {X : Type} [TopologicalSpace X] (h0 : TopologyByExample.Cardinals.density X ≤ (TopologyByExample.Cardinals.Standard.dominatingOne : Cardinal)) (h1 : TopologyByExample.Cardinals.piCharacter X ≤ (TopologyByExample.Cardinals.Standard.dominatingOne : Cardinal)) : TopologyByExample.Cardinals.piWeight X ≤ (TopologyByExample.Cardinals.Standard.dominatingOne : Cardinal) :=
  TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter h0 h1

example {X : Type} [TopologicalSpace X] (h0 : TopologyByExample.Cardinals.density X ≤ (TopologyByExample.Cardinals.Standard.hyperCharacter : Cardinal)) (h1 : TopologyByExample.Cardinals.piCharacter X ≤ (TopologyByExample.Cardinals.Standard.hyperCharacter : Cardinal)) : TopologyByExample.Cardinals.piWeight X ≤ (TopologyByExample.Cardinals.Standard.hyperCharacter : Cardinal) :=
  TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter h0 h1

example {X : Type} [TopologicalSpace X] (h0 : TopologyByExample.Cardinals.density X ≤ (TopologyByExample.Cardinals.Standard.uniformCharacter : Cardinal)) (h1 : TopologyByExample.Cardinals.piCharacter X ≤ (TopologyByExample.Cardinals.Standard.uniformCharacter : Cardinal)) : TopologyByExample.Cardinals.piWeight X ≤ (TopologyByExample.Cardinals.Standard.uniformCharacter : Cardinal) :=
  TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter h0 h1

example (h0 : TopologyByExample.Cardinals.density X ≤ Cardinal.mk X) (h1 : TopologyByExample.Cardinals.piCharacter X ≤ Cardinal.mk X) : TopologyByExample.Cardinals.piWeight X ≤ Cardinal.mk X :=
  TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter h0 h1

example (h0 : TopologyByExample.Cardinals.density X ≤ TopologyByExample.Cardinals.weight X) (h1 : TopologyByExample.Cardinals.piCharacter X ≤ TopologyByExample.Cardinals.weight X) : TopologyByExample.Cardinals.piWeight X ≤ TopologyByExample.Cardinals.weight X :=
  TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter h0 h1

example (h0 : TopologyByExample.Cardinals.density X ≤ TopologyByExample.Cardinals.density X) (h1 : TopologyByExample.Cardinals.piCharacter X ≤ TopologyByExample.Cardinals.density X) : TopologyByExample.Cardinals.piWeight X ≤ TopologyByExample.Cardinals.density X :=
  TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter h0 h1

example (h0 : TopologyByExample.Cardinals.density X ≤ TopologyByExample.Cardinals.cellularity X) (h1 : TopologyByExample.Cardinals.piCharacter X ≤ TopologyByExample.Cardinals.cellularity X) : TopologyByExample.Cardinals.piWeight X ≤ TopologyByExample.Cardinals.cellularity X :=
  TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter h0 h1

example (h0 : TopologyByExample.Cardinals.density X ≤ TopologyByExample.Cardinals.lindelofDegree X) (h1 : TopologyByExample.Cardinals.piCharacter X ≤ TopologyByExample.Cardinals.lindelofDegree X) : TopologyByExample.Cardinals.piWeight X ≤ TopologyByExample.Cardinals.lindelofDegree X :=
  TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter h0 h1

example (h0 : TopologyByExample.Cardinals.density X ≤ TopologyByExample.Cardinals.character X) (h1 : TopologyByExample.Cardinals.piCharacter X ≤ TopologyByExample.Cardinals.character X) : TopologyByExample.Cardinals.piWeight X ≤ TopologyByExample.Cardinals.character X :=
  TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter h0 h1

example (h0 : TopologyByExample.Cardinals.density X ≤ TopologyByExample.Cardinals.networkWeight X) (h1 : TopologyByExample.Cardinals.piCharacter X ≤ TopologyByExample.Cardinals.networkWeight X) : TopologyByExample.Cardinals.piWeight X ≤ TopologyByExample.Cardinals.networkWeight X :=
  TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter h0 h1

example (h0 : TopologyByExample.Cardinals.density X ≤ TopologyByExample.Cardinals.piCharacter X) (h1 : TopologyByExample.Cardinals.piCharacter X ≤ TopologyByExample.Cardinals.piCharacter X) : TopologyByExample.Cardinals.piWeight X ≤ TopologyByExample.Cardinals.piCharacter X :=
  TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter h0 h1

example (h0 : TopologyByExample.Cardinals.density X ≤ TopologyByExample.Cardinals.pseudocharacter X) (h1 : TopologyByExample.Cardinals.piCharacter X ≤ TopologyByExample.Cardinals.pseudocharacter X) : TopologyByExample.Cardinals.piWeight X ≤ TopologyByExample.Cardinals.pseudocharacter X :=
  TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter h0 h1

example (h0 : TopologyByExample.Cardinals.density X ≤ TopologyByExample.Cardinals.tightness X) (h1 : TopologyByExample.Cardinals.piCharacter X ≤ TopologyByExample.Cardinals.tightness X) : TopologyByExample.Cardinals.piWeight X ≤ TopologyByExample.Cardinals.tightness X :=
  TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter h0 h1

example (h0 : TopologyByExample.Cardinals.density X ≤ TopologyByExample.Cardinals.spread X) (h1 : TopologyByExample.Cardinals.piCharacter X ≤ TopologyByExample.Cardinals.spread X) : TopologyByExample.Cardinals.piWeight X ≤ TopologyByExample.Cardinals.spread X :=
  TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter h0 h1

example (h0 : TopologyByExample.Cardinals.density X ≤ TopologyByExample.Cardinals.extent X) (h1 : TopologyByExample.Cardinals.piCharacter X ≤ TopologyByExample.Cardinals.extent X) : TopologyByExample.Cardinals.piWeight X ≤ TopologyByExample.Cardinals.extent X :=
  TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter h0 h1

example (h0 : TopologyByExample.Cardinals.density X ≤ TopologyByExample.Cardinals.hereditaryDensity X) (h1 : TopologyByExample.Cardinals.piCharacter X ≤ TopologyByExample.Cardinals.hereditaryDensity X) : TopologyByExample.Cardinals.piWeight X ≤ TopologyByExample.Cardinals.hereditaryDensity X :=
  TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter h0 h1

example (h0 : TopologyByExample.Cardinals.density X ≤ TopologyByExample.Cardinals.hereditaryLindelof X) (h1 : TopologyByExample.Cardinals.piCharacter X ≤ TopologyByExample.Cardinals.hereditaryLindelof X) : TopologyByExample.Cardinals.piWeight X ≤ TopologyByExample.Cardinals.hereditaryLindelof X :=
  TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter h0 h1

example (h0 : TopologyByExample.Cardinals.density X ≤ TopologyByExample.Cardinals.card X) (h1 : TopologyByExample.Cardinals.piCharacter X ≤ TopologyByExample.Cardinals.card X) : TopologyByExample.Cardinals.piWeight X ≤ TopologyByExample.Cardinals.card X :=
  TopologyByExample.Cardinals.piWeight_le_of_density_piCharacter h0 h1

example (h0 : TopologyByExample.Cardinals.card X ≤ (ℵ₀ : Cardinal)) (h1 : TopologyByExample.Cardinals.character X ≤ (ℵ₀ : Cardinal)) : TopologyByExample.Cardinals.weight X ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.weight_le_of_card_character h0 h1

example (h0 : TopologyByExample.Cardinals.card X ≤ (ℵ₁ : Cardinal)) (h1 : TopologyByExample.Cardinals.character X ≤ (ℵ₁ : Cardinal)) : TopologyByExample.Cardinals.weight X ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.weight_le_of_card_character h0 h1

example (h0 : TopologyByExample.Cardinals.card X ≤ (Cardinal.aleph 2 : Cardinal)) (h1 : TopologyByExample.Cardinals.character X ≤ (Cardinal.aleph 2 : Cardinal)) : TopologyByExample.Cardinals.weight X ≤ (Cardinal.aleph 2 : Cardinal) :=
  TopologyByExample.Cardinals.weight_le_of_card_character h0 h1

example (h0 : TopologyByExample.Cardinals.card X ≤ (𝔠 : Cardinal)) (h1 : TopologyByExample.Cardinals.character X ≤ (𝔠 : Cardinal)) : TopologyByExample.Cardinals.weight X ≤ (𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.weight_le_of_card_character h0 h1

example (h0 : TopologyByExample.Cardinals.card X ≤ (Order.succ 𝔠 : Cardinal)) (h1 : TopologyByExample.Cardinals.character X ≤ (Order.succ 𝔠 : Cardinal)) : TopologyByExample.Cardinals.weight X ≤ (Order.succ 𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.weight_le_of_card_character h0 h1

example (h0 : TopologyByExample.Cardinals.card X ≤ (2^ℵ₁ : Cardinal)) (h1 : TopologyByExample.Cardinals.character X ≤ (2^ℵ₁ : Cardinal)) : TopologyByExample.Cardinals.weight X ≤ (2^ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.weight_le_of_card_character h0 h1

example (h0 : TopologyByExample.Cardinals.card X ≤ (2^𝔠 : Cardinal)) (h1 : TopologyByExample.Cardinals.character X ≤ (2^𝔠 : Cardinal)) : TopologyByExample.Cardinals.weight X ≤ (2^𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.weight_le_of_card_character h0 h1

example (h0 : TopologyByExample.Cardinals.card X ≤ (2 ^ ((2 : Cardinal) ^ ℵ₁) : Cardinal)) (h1 : TopologyByExample.Cardinals.character X ≤ (2 ^ ((2 : Cardinal) ^ ℵ₁) : Cardinal)) : TopologyByExample.Cardinals.weight X ≤ (2 ^ ((2 : Cardinal) ^ ℵ₁) : Cardinal) :=
  TopologyByExample.Cardinals.weight_le_of_card_character h0 h1

example (h0 : TopologyByExample.Cardinals.card X ≤ (2 ^ ((2 : Cardinal) ^ 𝔠) : Cardinal)) (h1 : TopologyByExample.Cardinals.character X ≤ (2 ^ ((2 : Cardinal) ^ 𝔠) : Cardinal)) : TopologyByExample.Cardinals.weight X ≤ (2 ^ ((2 : Cardinal) ^ 𝔠) : Cardinal) :=
  TopologyByExample.Cardinals.weight_le_of_card_character h0 h1

example {X : Type} [TopologicalSpace X] (h0 : TopologyByExample.Cardinals.card X ≤ ((𝔠 : Cardinal.{0}).ord.cof : Cardinal)) (h1 : TopologyByExample.Cardinals.character X ≤ ((𝔠 : Cardinal.{0}).ord.cof : Cardinal)) : TopologyByExample.Cardinals.weight X ≤ ((𝔠 : Cardinal.{0}).ord.cof : Cardinal) :=
  TopologyByExample.Cardinals.weight_le_of_card_character h0 h1

example {X : Type} [TopologicalSpace X] (h0 : TopologyByExample.Cardinals.card X ≤ (TopologyByExample.Cardinals.Standard.logPower : Cardinal)) (h1 : TopologyByExample.Cardinals.character X ≤ (TopologyByExample.Cardinals.Standard.logPower : Cardinal)) : TopologyByExample.Cardinals.weight X ≤ (TopologyByExample.Cardinals.Standard.logPower : Cardinal) :=
  TopologyByExample.Cardinals.weight_le_of_card_character h0 h1

example {X : Type} [TopologicalSpace X] (h0 : TopologyByExample.Cardinals.card X ≤ (TopologyByExample.Cardinals.Standard.countableSeparation ℝ : Cardinal)) (h1 : TopologyByExample.Cardinals.character X ≤ (TopologyByExample.Cardinals.Standard.countableSeparation ℝ : Cardinal)) : TopologyByExample.Cardinals.weight X ≤ (TopologyByExample.Cardinals.Standard.countableSeparation ℝ : Cardinal) :=
  TopologyByExample.Cardinals.weight_le_of_card_character h0 h1

example {X : Type} [TopologicalSpace X] (h0 : TopologyByExample.Cardinals.card X ≤ (TopologyByExample.Cardinals.Standard.dominatingReal : Cardinal)) (h1 : TopologyByExample.Cardinals.character X ≤ (TopologyByExample.Cardinals.Standard.dominatingReal : Cardinal)) : TopologyByExample.Cardinals.weight X ≤ (TopologyByExample.Cardinals.Standard.dominatingReal : Cardinal) :=
  TopologyByExample.Cardinals.weight_le_of_card_character h0 h1

example {X : Type} [TopologicalSpace X] (h0 : TopologyByExample.Cardinals.card X ≤ (max 𝔠 TopologyByExample.Cardinals.Standard.uniformCharacter : Cardinal)) (h1 : TopologyByExample.Cardinals.character X ≤ (max 𝔠 TopologyByExample.Cardinals.Standard.uniformCharacter : Cardinal)) : TopologyByExample.Cardinals.weight X ≤ (max 𝔠 TopologyByExample.Cardinals.Standard.uniformCharacter : Cardinal) :=
  TopologyByExample.Cardinals.weight_le_of_card_character h0 h1

example {X : Type} [TopologicalSpace X] (h0 : TopologyByExample.Cardinals.card X ≤ (TopologyByExample.Cardinals.Standard.boundingStar : Cardinal)) (h1 : TopologyByExample.Cardinals.character X ≤ (TopologyByExample.Cardinals.Standard.boundingStar : Cardinal)) : TopologyByExample.Cardinals.weight X ≤ (TopologyByExample.Cardinals.Standard.boundingStar : Cardinal) :=
  TopologyByExample.Cardinals.weight_le_of_card_character h0 h1

example {X : Type} [TopologicalSpace X] (h0 : TopologyByExample.Cardinals.card X ≤ (TopologyByExample.Cardinals.Standard.densityZeroCof : Cardinal)) (h1 : TopologyByExample.Cardinals.character X ≤ (TopologyByExample.Cardinals.Standard.densityZeroCof : Cardinal)) : TopologyByExample.Cardinals.weight X ≤ (TopologyByExample.Cardinals.Standard.densityZeroCof : Cardinal) :=
  TopologyByExample.Cardinals.weight_le_of_card_character h0 h1

example {X : Type} [TopologicalSpace X] (h0 : TopologyByExample.Cardinals.card X ≤ (TopologyByExample.Cardinals.Standard.ordinalFanCof : Cardinal)) (h1 : TopologyByExample.Cardinals.character X ≤ (TopologyByExample.Cardinals.Standard.ordinalFanCof : Cardinal)) : TopologyByExample.Cardinals.weight X ≤ (TopologyByExample.Cardinals.Standard.ordinalFanCof : Cardinal) :=
  TopologyByExample.Cardinals.weight_le_of_card_character h0 h1

example {X : Type} [TopologicalSpace X] (h0 : TopologyByExample.Cardinals.card X ≤ (TopologyByExample.CardinalCharacteristics.dominatingNumber : Cardinal)) (h1 : TopologyByExample.Cardinals.character X ≤ (TopologyByExample.CardinalCharacteristics.dominatingNumber : Cardinal)) : TopologyByExample.Cardinals.weight X ≤ (TopologyByExample.CardinalCharacteristics.dominatingNumber : Cardinal) :=
  TopologyByExample.Cardinals.weight_le_of_card_character h0 h1

example {X : Type} [TopologicalSpace X] (h0 : TopologyByExample.Cardinals.card X ≤ (TopologyByExample.Cardinals.Standard.dominatingOne : Cardinal)) (h1 : TopologyByExample.Cardinals.character X ≤ (TopologyByExample.Cardinals.Standard.dominatingOne : Cardinal)) : TopologyByExample.Cardinals.weight X ≤ (TopologyByExample.Cardinals.Standard.dominatingOne : Cardinal) :=
  TopologyByExample.Cardinals.weight_le_of_card_character h0 h1

example {X : Type} [TopologicalSpace X] (h0 : TopologyByExample.Cardinals.card X ≤ (TopologyByExample.Cardinals.Standard.hyperCharacter : Cardinal)) (h1 : TopologyByExample.Cardinals.character X ≤ (TopologyByExample.Cardinals.Standard.hyperCharacter : Cardinal)) : TopologyByExample.Cardinals.weight X ≤ (TopologyByExample.Cardinals.Standard.hyperCharacter : Cardinal) :=
  TopologyByExample.Cardinals.weight_le_of_card_character h0 h1

example {X : Type} [TopologicalSpace X] (h0 : TopologyByExample.Cardinals.card X ≤ (TopologyByExample.Cardinals.Standard.uniformCharacter : Cardinal)) (h1 : TopologyByExample.Cardinals.character X ≤ (TopologyByExample.Cardinals.Standard.uniformCharacter : Cardinal)) : TopologyByExample.Cardinals.weight X ≤ (TopologyByExample.Cardinals.Standard.uniformCharacter : Cardinal) :=
  TopologyByExample.Cardinals.weight_le_of_card_character h0 h1

example (h0 : TopologyByExample.Cardinals.card X ≤ Cardinal.mk X) (h1 : TopologyByExample.Cardinals.character X ≤ Cardinal.mk X) : TopologyByExample.Cardinals.weight X ≤ Cardinal.mk X :=
  TopologyByExample.Cardinals.weight_le_of_card_character h0 h1

example (h0 : TopologyByExample.Cardinals.card X ≤ TopologyByExample.Cardinals.density X) (h1 : TopologyByExample.Cardinals.character X ≤ TopologyByExample.Cardinals.density X) : TopologyByExample.Cardinals.weight X ≤ TopologyByExample.Cardinals.density X :=
  TopologyByExample.Cardinals.weight_le_of_card_character h0 h1

example (h0 : TopologyByExample.Cardinals.card X ≤ TopologyByExample.Cardinals.cellularity X) (h1 : TopologyByExample.Cardinals.character X ≤ TopologyByExample.Cardinals.cellularity X) : TopologyByExample.Cardinals.weight X ≤ TopologyByExample.Cardinals.cellularity X :=
  TopologyByExample.Cardinals.weight_le_of_card_character h0 h1

example (h0 : TopologyByExample.Cardinals.card X ≤ TopologyByExample.Cardinals.lindelofDegree X) (h1 : TopologyByExample.Cardinals.character X ≤ TopologyByExample.Cardinals.lindelofDegree X) : TopologyByExample.Cardinals.weight X ≤ TopologyByExample.Cardinals.lindelofDegree X :=
  TopologyByExample.Cardinals.weight_le_of_card_character h0 h1

example (h0 : TopologyByExample.Cardinals.card X ≤ TopologyByExample.Cardinals.character X) (h1 : TopologyByExample.Cardinals.character X ≤ TopologyByExample.Cardinals.character X) : TopologyByExample.Cardinals.weight X ≤ TopologyByExample.Cardinals.character X :=
  TopologyByExample.Cardinals.weight_le_of_card_character h0 h1

example (h0 : TopologyByExample.Cardinals.card X ≤ TopologyByExample.Cardinals.piWeight X) (h1 : TopologyByExample.Cardinals.character X ≤ TopologyByExample.Cardinals.piWeight X) : TopologyByExample.Cardinals.weight X ≤ TopologyByExample.Cardinals.piWeight X :=
  TopologyByExample.Cardinals.weight_le_of_card_character h0 h1

example (h0 : TopologyByExample.Cardinals.card X ≤ TopologyByExample.Cardinals.networkWeight X) (h1 : TopologyByExample.Cardinals.character X ≤ TopologyByExample.Cardinals.networkWeight X) : TopologyByExample.Cardinals.weight X ≤ TopologyByExample.Cardinals.networkWeight X :=
  TopologyByExample.Cardinals.weight_le_of_card_character h0 h1

example (h0 : TopologyByExample.Cardinals.card X ≤ TopologyByExample.Cardinals.piCharacter X) (h1 : TopologyByExample.Cardinals.character X ≤ TopologyByExample.Cardinals.piCharacter X) : TopologyByExample.Cardinals.weight X ≤ TopologyByExample.Cardinals.piCharacter X :=
  TopologyByExample.Cardinals.weight_le_of_card_character h0 h1

example (h0 : TopologyByExample.Cardinals.card X ≤ TopologyByExample.Cardinals.pseudocharacter X) (h1 : TopologyByExample.Cardinals.character X ≤ TopologyByExample.Cardinals.pseudocharacter X) : TopologyByExample.Cardinals.weight X ≤ TopologyByExample.Cardinals.pseudocharacter X :=
  TopologyByExample.Cardinals.weight_le_of_card_character h0 h1

example (h0 : TopologyByExample.Cardinals.card X ≤ TopologyByExample.Cardinals.tightness X) (h1 : TopologyByExample.Cardinals.character X ≤ TopologyByExample.Cardinals.tightness X) : TopologyByExample.Cardinals.weight X ≤ TopologyByExample.Cardinals.tightness X :=
  TopologyByExample.Cardinals.weight_le_of_card_character h0 h1

example (h0 : TopologyByExample.Cardinals.card X ≤ TopologyByExample.Cardinals.spread X) (h1 : TopologyByExample.Cardinals.character X ≤ TopologyByExample.Cardinals.spread X) : TopologyByExample.Cardinals.weight X ≤ TopologyByExample.Cardinals.spread X :=
  TopologyByExample.Cardinals.weight_le_of_card_character h0 h1

example (h0 : TopologyByExample.Cardinals.card X ≤ TopologyByExample.Cardinals.extent X) (h1 : TopologyByExample.Cardinals.character X ≤ TopologyByExample.Cardinals.extent X) : TopologyByExample.Cardinals.weight X ≤ TopologyByExample.Cardinals.extent X :=
  TopologyByExample.Cardinals.weight_le_of_card_character h0 h1

example (h0 : TopologyByExample.Cardinals.card X ≤ TopologyByExample.Cardinals.hereditaryDensity X) (h1 : TopologyByExample.Cardinals.character X ≤ TopologyByExample.Cardinals.hereditaryDensity X) : TopologyByExample.Cardinals.weight X ≤ TopologyByExample.Cardinals.hereditaryDensity X :=
  TopologyByExample.Cardinals.weight_le_of_card_character h0 h1

example (h0 : TopologyByExample.Cardinals.card X ≤ TopologyByExample.Cardinals.hereditaryLindelof X) (h1 : TopologyByExample.Cardinals.character X ≤ TopologyByExample.Cardinals.hereditaryLindelof X) : TopologyByExample.Cardinals.weight X ≤ TopologyByExample.Cardinals.hereditaryLindelof X :=
  TopologyByExample.Cardinals.weight_le_of_card_character h0 h1

example (h0 : TopologyByExample.Cardinals.card X ≤ TopologyByExample.Cardinals.card X) (h1 : TopologyByExample.Cardinals.character X ≤ TopologyByExample.Cardinals.card X) : TopologyByExample.Cardinals.weight X ≤ TopologyByExample.Cardinals.card X :=
  TopologyByExample.Cardinals.weight_le_of_card_character h0 h1

example {κ : Cardinal.{u}} (h : ℵ₀ ≤ κ) (hX : #X ≤ κ) :
    TopologyByExample.Cardinals.card X ≤ κ := max_le h hX
example (h : ℵ₀ < TopologyByExample.Cardinals.card X) : TopologyByExample.Cardinals.card X ≤ #X := by
  unfold TopologyByExample.Cardinals.card at *
  exact max_le (le_of_lt (lt_of_not_ge fun h' ↦ h.not_ge (max_le le_rfl h'))) le_rfl
example {κ : Cardinal.{u}} : ℵ₁ ≤ κ ↔ ℵ₀ < κ := Cardinal.aleph_one_le_iff
example {κ : Cardinal.{u}} {n : ℕ} : κ < n + 1 ↔ κ ≤ n := Cardinal.lt_natCast_add_one_iff
example : (ℵ₁ : Cardinal.{u}) ≤ 𝔠 := Cardinal.aleph_one_le_continuum
example (ch : (𝔠 : Cardinal.{0}) = ℵ₁) : (𝔠 : Cardinal.{u}) ≤ ℵ₁ :=
  (TopologyByExample.Cardinals.continuum_eq_aleph_one_of_ch ch).le
example (h : ¬ (𝔠 : Cardinal.{0}) = ℵ₁) : (ℵ₁ : Cardinal.{u}) < 𝔠 :=
  TopologyByExample.Cardinals.aleph_one_lt_continuum_of_not_ch h
example : (𝔠 : Cardinal.{u}) < 2 ^ 𝔠 := Cardinal.cantor _
end

example {κ : Cardinal.{u}} (hl : ℵ₁ ≤ κ) (hu : κ ≤ 𝔠) (ch : (𝔠 : Cardinal.{u}) = ℵ₁) : κ = ℵ₁ :=
  le_antisymm (hu.trans ch.le) hl

example {κ μ : Cardinal.{u}} (h : κ ≤ μ) : (2 : Cardinal) ^ κ ≤ (2 : Cardinal) ^ μ :=
  Cardinal.power_le_power_left two_ne_zero h
example {κ μ : Cardinal.{u}} : Order.succ κ ≤ μ ↔ κ < μ := Order.succ_le_iff
example {κ μ : Cardinal.{u}} : μ < Order.succ κ ↔ μ ≤ κ := Order.lt_succ_iff

example : Order.succ (ℵ₀ : Cardinal) = (ℵ₁ : Cardinal) := Cardinal.succ_aleph0
example : Order.succ (ℵ₁ : Cardinal) = (Cardinal.aleph 2 : Cardinal) := by rw [← one_add_one_eq_two, ← Cardinal.succ_aleph]
example : Order.succ (𝔠 : Cardinal) = (Order.succ 𝔠 : Cardinal) := rfl
example : 2 ^ (ℵ₀ : Cardinal) = (𝔠 : Cardinal) := Cardinal.two_power_aleph0
example : (ℵ₀ : Cardinal) < 2 ^ (ℵ₀ : Cardinal) := Cardinal.cantor _
example : 2 ^ (ℵ₁ : Cardinal) = (2^ℵ₁ : Cardinal) := rfl
example : (ℵ₁ : Cardinal) < 2 ^ (ℵ₁ : Cardinal) := Cardinal.cantor _
example : 2 ^ (𝔠 : Cardinal) = (2^𝔠 : Cardinal) := rfl
example : (𝔠 : Cardinal) < 2 ^ (𝔠 : Cardinal) := Cardinal.cantor _
example : 2 ^ (2^ℵ₁ : Cardinal) = (2 ^ ((2 : Cardinal) ^ ℵ₁) : Cardinal) := rfl
example : (2^ℵ₁ : Cardinal) < 2 ^ (2^ℵ₁ : Cardinal) := Cardinal.cantor _
example : 2 ^ (2^𝔠 : Cardinal) = (2 ^ ((2 : Cardinal) ^ 𝔠) : Cardinal) := rfl
example : (2^𝔠 : Cardinal) < 2 ^ (2^𝔠 : Cardinal) := Cardinal.cantor _
example : (ℵ₁ : Cardinal) ≤ (TopologyByExample.Cardinals.Standard.boundingStar : Cardinal) := TopologyByExample.Cardinals.Standard.aleph_one_le_boundingStar
example : (TopologyByExample.Cardinals.Standard.boundingStar : Cardinal) ≤ (TopologyByExample.CardinalCharacteristics.dominatingNumber : Cardinal) := TopologyByExample.Cardinals.Standard.boundingStar_le_dominatingNumber
assert_standard_axioms TopologyByExample.Cardinals.Standard.aleph_one_le_boundingStar
assert_standard_axioms TopologyByExample.Cardinals.Standard.boundingStar_le_dominatingNumber

example : (TopologyByExample.CardinalCharacteristics.dominatingNumber : Cardinal) ≤ (TopologyByExample.Cardinals.Standard.densityZeroCof : Cardinal) := TopologyByExample.Cardinals.Standard.dominating_le_densityZeroCof
example : (TopologyByExample.Cardinals.Standard.densityZeroCof : Cardinal) ≤ (𝔠 : Cardinal) := TopologyByExample.Cardinals.Standard.densityZeroCof_le_continuum
assert_standard_axioms TopologyByExample.Cardinals.Standard.dominating_le_densityZeroCof
assert_standard_axioms TopologyByExample.Cardinals.Standard.densityZeroCof_le_continuum

example : (ℵ₁ : Cardinal) ≤ (TopologyByExample.Cardinals.Standard.ordinalFanCof : Cardinal) := TopologyByExample.Cardinals.Standard.aleph_one_le_ordinalFanCof
example : (TopologyByExample.Cardinals.Standard.ordinalFanCof : Cardinal) ≤ (2^ℵ₁ : Cardinal) := TopologyByExample.Cardinals.Standard.ordinalFanCof_le_power_one
assert_standard_axioms TopologyByExample.Cardinals.Standard.aleph_one_le_ordinalFanCof
assert_standard_axioms TopologyByExample.Cardinals.Standard.ordinalFanCof_le_power_one

example : (ℵ₁ : Cardinal) ≤ ((𝔠 : Cardinal.{0}).ord.cof : Cardinal) := TopologyByExample.Cardinals.Standard.aleph_one_le_cofContinuum
example : ((𝔠 : Cardinal.{0}).ord.cof : Cardinal) ≤ (𝔠 : Cardinal) := Ordinal.cof_ord_le _
assert_standard_axioms TopologyByExample.Cardinals.Standard.aleph_one_le_cofContinuum
assert_standard_axioms Ordinal.cof_ord_le

example : (ℵ₁ : Cardinal) ≤ (TopologyByExample.Cardinals.Standard.logPower : Cardinal) := TopologyByExample.Cardinals.Standard.aleph_one_le_logPower
example : (TopologyByExample.Cardinals.Standard.logPower : Cardinal) ≤ (𝔠 : Cardinal) := TopologyByExample.Cardinals.Standard.logPower_le_continuum
assert_standard_axioms TopologyByExample.Cardinals.Standard.aleph_one_le_logPower
assert_standard_axioms TopologyByExample.Cardinals.Standard.logPower_le_continuum

example : (ℵ₁ : Cardinal) ≤ (TopologyByExample.Cardinals.Standard.countableSeparation ℝ : Cardinal) := TopologyByExample.Cardinals.Standard.aleph_one_le_sepCountable
example : (TopologyByExample.Cardinals.Standard.countableSeparation ℝ : Cardinal) ≤ (𝔠 : Cardinal) := TopologyByExample.Cardinals.Standard.sepCountable_le_continuum
assert_standard_axioms TopologyByExample.Cardinals.Standard.aleph_one_le_sepCountable
assert_standard_axioms TopologyByExample.Cardinals.Standard.sepCountable_le_continuum

example : (ℵ₁ : Cardinal) ≤ (TopologyByExample.CardinalCharacteristics.dominatingNumber : Cardinal) := TopologyByExample.Cardinals.Standard.aleph_one_le_dominating
example : (TopologyByExample.CardinalCharacteristics.dominatingNumber : Cardinal) ≤ (𝔠 : Cardinal) := TopologyByExample.CardinalCharacteristics.dominatingNumber_le_continuum
assert_standard_axioms TopologyByExample.Cardinals.Standard.aleph_one_le_dominating
assert_standard_axioms TopologyByExample.CardinalCharacteristics.dominatingNumber_le_continuum

example : (Cardinal.aleph 2 : Cardinal) ≤ (TopologyByExample.Cardinals.Standard.dominatingOne : Cardinal) := TopologyByExample.Cardinals.Standard.aleph_two_le_dominatingOne
example : (TopologyByExample.Cardinals.Standard.dominatingOne : Cardinal) ≤ (2^ℵ₁ : Cardinal) := TopologyByExample.Cardinals.Standard.dominatingOne_le_power_aleph_one
assert_standard_axioms TopologyByExample.Cardinals.Standard.aleph_two_le_dominatingOne
assert_standard_axioms TopologyByExample.Cardinals.Standard.dominatingOne_le_power_aleph_one

example : (ℵ₁ : Cardinal) ≤ (TopologyByExample.Cardinals.Standard.hyperCharacter : Cardinal) := TopologyByExample.Cardinals.Standard.aleph_one_le_hyperCharacter
example : (TopologyByExample.Cardinals.Standard.hyperCharacter : Cardinal) ≤ (𝔠 : Cardinal) := TopologyByExample.Cardinals.Standard.hyperCharacter_le_continuum
assert_standard_axioms TopologyByExample.Cardinals.Standard.aleph_one_le_hyperCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.hyperCharacter_le_continuum

example : (Cardinal.aleph 2 : Cardinal) ≤ (TopologyByExample.Cardinals.Standard.uniformCharacter : Cardinal) := TopologyByExample.Cardinals.Standard.aleph_two_le_uniformCharacter
example : (TopologyByExample.Cardinals.Standard.uniformCharacter : Cardinal) ≤ (2^ℵ₁ : Cardinal) := TopologyByExample.Cardinals.Standard.uniformCharacter_le_powerOne
assert_standard_axioms TopologyByExample.Cardinals.Standard.aleph_two_le_uniformCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.uniformCharacter_le_powerOne

example : (𝔠 : Cardinal) < (TopologyByExample.Cardinals.Standard.dominatingReal : Cardinal) := TopologyByExample.Cardinals.Standard.continuum_lt_dominatingReal
example : (TopologyByExample.Cardinals.Standard.dominatingReal : Cardinal) ≤ (2^𝔠 : Cardinal) := TopologyByExample.Cardinals.Standard.dominatingReal_le_power
example : (𝔠 : Cardinal) ≤ (max 𝔠 TopologyByExample.Cardinals.Standard.uniformCharacter : Cardinal) := le_max_left _ _
example : (TopologyByExample.Cardinals.Standard.uniformCharacter : Cardinal) ≤ (max 𝔠 TopologyByExample.Cardinals.Standard.uniformCharacter : Cardinal) := le_max_right _ _
example {κ : Cardinal} (h : 𝔠 ≤ κ) (h' : (TopologyByExample.Cardinals.Standard.uniformCharacter : Cardinal) ≤ κ) :
    (max 𝔠 TopologyByExample.Cardinals.Standard.uniformCharacter : Cardinal) ≤ κ := max_le h h'

-- finite-presentation-22851dff
example : Cardinal.mk TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpaceCode.Space = (93 : Cardinal) :=
  TopologyByExample.Cardinals.Sizes.finitePresentation
assert_standard_axioms TopologyByExample.Cardinals.Sizes.finitePresentation

-- four-point-crown
example : Cardinal.mk TopologyByExample.FourPointCrown = (4 : Cardinal) :=
  TopologyByExample.Cardinals.Sizes.fourPointCrown
assert_standard_axioms TopologyByExample.Cardinals.Sizes.fourPointCrown

-- indiscrete-three-closed-extension
example : Cardinal.mk (TopologyByExample.ClosedExtension (WithTopology (Fin 3) ⊤)) = (4 : Cardinal) :=
  TopologyByExample.Cardinals.Sizes.indiscreteThreeClosedExtension
assert_standard_axioms TopologyByExample.Cardinals.Sizes.indiscreteThreeClosedExtension

-- indiscrete-three-open-extension
example : Cardinal.mk (TopologyByExample.OpenExtension (WithTopology (Fin 3) ⊤)) = (4 : Cardinal) :=
  TopologyByExample.Cardinals.Sizes.indiscreteThreeOpenExtension
assert_standard_axioms TopologyByExample.Cardinals.Sizes.indiscreteThreeOpenExtension

-- one-point-open-extension
example : Cardinal.mk (TopologyByExample.OpenExtension Unit) = (2 : Cardinal) :=
  TopologyByExample.Cardinals.Sizes.onePointOpenExtension
assert_standard_axioms TopologyByExample.Cardinals.Sizes.onePointOpenExtension

-- opc-sierpinski-space
example : Cardinal.mk (OnePoint Prop) = (3 : Cardinal) :=
  TopologyByExample.Cardinals.Sizes.onePointSierpinski
assert_standard_axioms TopologyByExample.Cardinals.Sizes.onePointSierpinski

-- pseudocircle
example : Cardinal.mk TopologyByExample.Pseudocircle = (4 : Cardinal) :=
  TopologyByExample.Cardinals.Sizes.pseudocircle
assert_standard_axioms TopologyByExample.Cardinals.Sizes.pseudocircle

-- sierpinski-cube
example : Cardinal.mk TopologyByExample.SierpinskiCube = (8 : Cardinal) :=
  TopologyByExample.Cardinals.Sizes.sierpinskiCube
assert_standard_axioms TopologyByExample.Cardinals.Sizes.sierpinskiCube

-- sierpinski-square
example : Cardinal.mk (Prop × Prop) = (4 : Cardinal) :=
  TopologyByExample.Cardinals.Sizes.sierpinskiSquare
assert_standard_axioms TopologyByExample.Cardinals.Sizes.sierpinskiSquare

-- three-point-discrete
example : Cardinal.mk TopologyByExample.ThreePointDiscrete = (3 : Cardinal) :=
  TopologyByExample.SmallCardinalities.fin_three
assert_standard_axioms TopologyByExample.SmallCardinalities.fin_three

-- two-indiscrete-pairs
example : Cardinal.mk (WithTopology Bool ⊤ ⊕ WithTopology Bool ⊤) = (4 : Cardinal) :=
  TopologyByExample.Cardinals.Sizes.twoIndiscretePairs
assert_standard_axioms TopologyByExample.Cardinals.Sizes.twoIndiscretePairs

-- two-point-indiscrete
example : Cardinal.mk TopologyByExample.SampleTrivialResolutions.TwoPointIndiscrete = (2 : Cardinal) :=
  TopologyByExample.SmallCardinalities.pair
assert_standard_axioms TopologyByExample.SmallCardinalities.pair

-- sorgenfrey-line
example : TopologyByExample.Cardinals.networkWeight TopologyByExample.SorgenfreyLine = (𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.sorgenfrey_networkWeight
assert_standard_axioms TopologyByExample.Cardinals.sorgenfrey_networkWeight

example : TopologyByExample.Cardinals.hereditaryDensity TopologyByExample.SorgenfreyLine = (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.sorgenfrey_hereditaryDensity
assert_standard_axioms TopologyByExample.Cardinals.sorgenfrey_hereditaryDensity

-- line-uncountably-many-origins
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.extent (TopologyByExample.LineWithOrigins ℝ) :=
  TopologyByExample.Cardinals.Standard.continuum_le_extent_origins
assert_standard_axioms TopologyByExample.Cardinals.Standard.continuum_le_extent_origins

-- line-power-set-many-origins
example : (2^𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.extent (TopologyByExample.LineWithOrigins (Set ℝ)) :=
  TopologyByExample.Cardinals.Standard.power_le_extent_origins
assert_standard_axioms TopologyByExample.Cardinals.Standard.power_le_extent_origins

-- arens-fort-space
example : TopologyByExample.Cardinals.character TopologyByExample.ArensFort = (TopologyByExample.CardinalCharacteristics.dominatingNumber : Cardinal) :=
  TopologyByExample.Cardinals.Standard.arensFort_character
assert_standard_axioms TopologyByExample.Cardinals.Standard.arensFort_character

-- cocountable-reals
example : TopologyByExample.Cardinals.hereditaryDensity (TopologyByExample.CocountableTopology ℝ) ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.cocountable_hereditaryDensity
assert_standard_axioms TopologyByExample.Cardinals.Standard.cocountable_hereditaryDensity

example : TopologyByExample.Cardinals.networkWeight (TopologyByExample.CocountableTopology ℝ) = (TopologyByExample.Cardinals.Standard.countableSeparation ℝ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.cocountable_networkWeight
assert_standard_axioms TopologyByExample.Cardinals.Standard.cocountable_networkWeight

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter (TopologyByExample.CocountableTopology ℝ) :=
  TopologyByExample.Cardinals.Standard.cocountable_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.cocountable_piCharacter

example : Cardinal.mk (TopologyByExample.CocountableTopology ℝ) ≤ TopologyByExample.Cardinals.pseudocharacter (TopologyByExample.CocountableTopology ℝ) :=
  TopologyByExample.Cardinals.Standard.cocountable_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.cocountable_pseudocharacter

-- cofinite-reals
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter (CofiniteTopology ℝ) :=
  TopologyByExample.Cardinals.Standard.cofinite_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.cofinite_piCharacter

example : Cardinal.mk (CofiniteTopology ℝ) ≤ TopologyByExample.Cardinals.pseudocharacter (CofiniteTopology ℝ) :=
  TopologyByExample.Cardinals.Standard.cofinite_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.cofinite_pseudocharacter

-- discrete-ordinal-limit-successors
example : Cardinal.mk TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace = (ℵ₁ : Cardinal) :=
  TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_cardinal
assert_standard_axioms TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_cardinal

-- discrete-supercontinuum
example : Cardinal.mk TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum = (2 ^ ((2 : Cardinal) ^ 𝔠) : Cardinal) :=
  TopologyByExample.Cardinals.Standard.discrete_super
assert_standard_axioms TopologyByExample.Cardinals.Standard.discrete_super

-- fort-two-to-c
example : TopologyByExample.Cardinals.character TopologyByExample.FortTwoToC.Space ≤ Cardinal.mk TopologyByExample.FortTwoToC.Space :=
  TopologyByExample.Cardinals.Standard.fortPower_character
assert_standard_axioms TopologyByExample.Cardinals.Standard.fortPower_character

example : Cardinal.mk TopologyByExample.FortTwoToC.Space = (2^𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.fortPower_size
assert_standard_axioms TopologyByExample.Cardinals.Standard.fortPower_size

example : Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ TopologyByExample.Cardinals.pseudocharacter TopologyByExample.FortTwoToC.Space :=
  TopologyByExample.Cardinals.Standard.fortPower_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.fortPower_pseudocharacter

-- fort-uncountable
example : TopologyByExample.Cardinals.piCharacter (OnePoint (WithDiscreteTopology ℝ)) = (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.fort_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.fort_piCharacter

example : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ TopologyByExample.Cardinals.pseudocharacter (OnePoint (WithDiscreteTopology ℝ)) :=
  TopologyByExample.Cardinals.Standard.fort_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.fort_pseudocharacter

-- fortissimo-aleph-one
example : TopologyByExample.Cardinals.piCharacter (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.fortissimo_one_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.fortissimo_one_piCharacter

example : TopologyByExample.Cardinals.weight (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.fortissimo_one_weight
assert_standard_axioms TopologyByExample.Cardinals.Standard.fortissimo_one_weight

-- fortissimo-aleph-two
example : TopologyByExample.Cardinals.piCharacter (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephTwo) = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.fortissimo_two_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.fortissimo_two_piCharacter

example : Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephTwo) = (Cardinal.aleph 2 : Cardinal) :=
  TopologyByExample.FortissimoCardinalities.alephTwo_cardinal
assert_standard_axioms TopologyByExample.FortissimoCardinalities.alephTwo_cardinal

example : Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephTwo) ≤ TopologyByExample.Cardinals.pseudocharacter (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephTwo) :=
  TopologyByExample.Cardinals.Standard.fortissimo_two_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.fortissimo_two_pseudocharacter

example : TopologyByExample.Cardinals.tightness (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephTwo) ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.fortissimo_two_tightness
assert_standard_axioms TopologyByExample.Cardinals.Standard.fortissimo_two_tightness

example : TopologyByExample.Cardinals.weight (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephTwo) ≤ (Cardinal.aleph 2 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.fortissimo_two_weight
assert_standard_axioms TopologyByExample.Cardinals.Standard.fortissimo_two_weight

-- fortissimo-sierpinski
example : TopologyByExample.Cardinals.character TopologyByExample.FortissimoSierpinski ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.fortSierpinski_character
assert_standard_axioms TopologyByExample.Cardinals.Standard.fortSierpinski_character

example : TopologyByExample.Cardinals.piCharacter TopologyByExample.FortissimoSierpinski ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.fortSierpinski_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.fortSierpinski_piCharacter

-- fortissimo-two-to-c
example : TopologyByExample.Cardinals.piCharacter (TopologyByExample.Fortissimo (Set ℝ)) = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.fortissimo_power_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.fortissimo_power_piCharacter

example : Cardinal.mk (TopologyByExample.Fortissimo (Set ℝ)) = (2^𝔠 : Cardinal) :=
  TopologyByExample.FortissimoTwoToC.cardinal
assert_standard_axioms TopologyByExample.FortissimoTwoToC.cardinal

example : Cardinal.mk (TopologyByExample.Fortissimo (Set ℝ)) ≤ TopologyByExample.Cardinals.pseudocharacter (TopologyByExample.Fortissimo (Set ℝ)) :=
  TopologyByExample.Cardinals.Standard.fortissimo_power_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.fortissimo_power_pseudocharacter

example : TopologyByExample.Cardinals.tightness (TopologyByExample.Fortissimo (Set ℝ)) ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.fortissimo_power_tightness
assert_standard_axioms TopologyByExample.Cardinals.Standard.fortissimo_power_tightness

example : TopologyByExample.Cardinals.weight (TopologyByExample.Fortissimo (Set ℝ)) ≤ (2^𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.fortissimo_power_weight
assert_standard_axioms TopologyByExample.Cardinals.Standard.fortissimo_power_weight

-- fortissimo-uncountable
example : TopologyByExample.Cardinals.piCharacter (TopologyByExample.Fortissimo ℝ) = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.fortissimo_real_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.fortissimo_real_piCharacter

example : Cardinal.mk (TopologyByExample.Fortissimo ℝ) ≤ TopologyByExample.Cardinals.pseudocharacter (TopologyByExample.Fortissimo ℝ) :=
  TopologyByExample.Cardinals.Standard.fortissimo_real_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.fortissimo_real_pseudocharacter

example : TopologyByExample.Cardinals.tightness (TopologyByExample.Fortissimo ℝ) ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.fortissimo_real_tightness
assert_standard_axioms TopologyByExample.Cardinals.Standard.fortissimo_real_tightness

-- indiscrete-supercontinuum
example : Cardinal.mk (WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤) = (2 ^ ((2 : Cardinal) ^ 𝔠) : Cardinal) :=
  TopologyByExample.Cardinals.Standard.indiscrete_super
assert_standard_axioms TopologyByExample.Cardinals.Standard.indiscrete_super

-- menger-non-sigma-compact-real-set-size-d
example : Cardinal.mk TopologyByExample.SatSEMengerSet.MengerSetSpace = (TopologyByExample.CardinalCharacteristics.dominatingNumber : Cardinal) :=
  TopologyByExample.SatSEMengerSet.cardinal
assert_standard_axioms TopologyByExample.SatSEMengerSet.cardinal

-- omega-one-arens-fort
example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.cellularity TopologyByExample.OmegaOneArensFort :=
  TopologyByExample.Cardinals.Standard.omegaArens_cellularity
assert_standard_axioms TopologyByExample.Cardinals.Standard.omegaArens_cellularity

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.extent TopologyByExample.OmegaOneArensFort :=
  TopologyByExample.Cardinals.Standard.omegaArens_extent
assert_standard_axioms TopologyByExample.Cardinals.Standard.omegaArens_extent

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.OmegaOneArensFort :=
  TopologyByExample.Cardinals.Standard.omegaArens_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.omegaArens_piCharacter

example : TopologyByExample.Cardinals.character TopologyByExample.OmegaOneArensFort = (TopologyByExample.Cardinals.Standard.dominatingOne : Cardinal) :=
  TopologyByExample.Cardinals.Standard.omegaArens_character
assert_standard_axioms TopologyByExample.Cardinals.Standard.omegaArens_character

example : TopologyByExample.Cardinals.piWeight TopologyByExample.OmegaOneArensFort ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.omegaArens_piWeight
assert_standard_axioms TopologyByExample.Cardinals.Standard.omegaArens_piWeight

example : Cardinal.mk TopologyByExample.OmegaOneArensFort = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.omegaArens_size
assert_standard_axioms TopologyByExample.Cardinals.Standard.omegaArens_size

-- opc-arens-fort
example : TopologyByExample.Cardinals.character (OnePoint TopologyByExample.ArensFort) = (TopologyByExample.CardinalCharacteristics.dominatingNumber : Cardinal) :=
  TopologyByExample.Cardinals.Standard.opc_arensFort_character
assert_standard_axioms TopologyByExample.Cardinals.Standard.opc_arensFort_character

-- opc-cofinite-naturals
example : TopologyByExample.Cardinals.character (OnePoint (CofiniteTopology ℕ)) = (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.opc_cofinite_character
assert_standard_axioms TopologyByExample.Cardinals.Standard.opc_cofinite_character

-- reals-cocountable-point
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter TopologyByExample.RealsCocountablePoint :=
  TopologyByExample.Cardinals.Standard.cocountablePoint_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.cocountablePoint_pseudocharacter

-- beta-n-with-open-point-over-two-ultrafilters
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.spread TopologyByExample.BetaNWithOpenPoint :=
  TopologyByExample.Cardinals.Standard.betaOpen_spread
assert_standard_axioms TopologyByExample.Cardinals.Standard.betaOpen_spread

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.tightness TopologyByExample.BetaNWithOpenPoint :=
  TopologyByExample.Cardinals.Standard.betaOpen_tightness
assert_standard_axioms TopologyByExample.Cardinals.Standard.betaOpen_tightness

example : TopologyByExample.Cardinals.piWeight TopologyByExample.BetaNWithOpenPoint ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.betaOpen_piWeight
assert_standard_axioms TopologyByExample.Cardinals.Standard.betaOpen_piWeight

example : Cardinal.mk TopologyByExample.BetaNWithOpenPoint = (2^𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.betaOpen_size
assert_standard_axioms TopologyByExample.Cardinals.Standard.betaOpen_size

example : TopologyByExample.Cardinals.weight TopologyByExample.BetaNWithOpenPoint ≤ (𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.betaOpen_weight
assert_standard_axioms TopologyByExample.Cardinals.Standard.betaOpen_weight

-- cofinite-point-ultrafilter-cofinite
example : TopologyByExample.Cardinals.character (TopologyByExample.CofinitePoint TopologyByExample.UltrafilterCofinite) = (TopologyByExample.Cardinals.Standard.hyperCharacter : Cardinal) :=
  TopologyByExample.Cardinals.Standard.extraUltraCofinite_character
assert_standard_axioms TopologyByExample.Cardinals.Standard.extraUltraCofinite_character

example : TopologyByExample.Cardinals.piWeight (TopologyByExample.CofinitePoint TopologyByExample.UltrafilterCofinite) ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.extraUltraCofinite_piWeight
assert_standard_axioms TopologyByExample.Cardinals.Standard.extraUltraCofinite_piWeight

-- compact-ultrafilter-doubled-cantor
example : TopologyByExample.Cardinals.character TopologyByExample.CompactUltrafilterDoubledCantor ≤ (TopologyByExample.Cardinals.Standard.hyperCharacter : Cardinal) :=
  TopologyByExample.Cardinals.Standard.compactDouble_character
assert_standard_axioms TopologyByExample.Cardinals.Standard.compactDouble_character

example : (TopologyByExample.Cardinals.Standard.hyperCharacter : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.CompactUltrafilterDoubledCantor :=
  TopologyByExample.Cardinals.Standard.compactDouble_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.compactDouble_piCharacter

example : TopologyByExample.Cardinals.networkWeight TopologyByExample.CompactUltrafilterDoubledCantor ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.compactDouble_networkWeight
assert_standard_axioms TopologyByExample.Cardinals.Standard.compactDouble_networkWeight

example : TopologyByExample.Cardinals.pseudocharacter TopologyByExample.CompactUltrafilterDoubledCantor ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.compactDouble_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.compactDouble_pseudocharacter

example : TopologyByExample.Cardinals.weight TopologyByExample.CompactUltrafilterDoubledCantor = (𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.compactDouble_weight
assert_standard_axioms TopologyByExample.Cardinals.Standard.compactDouble_weight

-- compact-ultrafilter-topology
example : TopologyByExample.Cardinals.character TopologyByExample.CompactUltrafilterTopology ≤ (TopologyByExample.Cardinals.Standard.hyperCharacter : Cardinal) :=
  TopologyByExample.Cardinals.Standard.compactUltra_character
assert_standard_axioms TopologyByExample.Cardinals.Standard.compactUltra_character

example : (TopologyByExample.Cardinals.Standard.hyperCharacter : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.CompactUltrafilterTopology :=
  TopologyByExample.Cardinals.Standard.compactUltra_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.compactUltra_piCharacter

-- compact-uniform-ultrafilter-omega1
example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter TopologyByExample.CompactUniformUltrafilterOmegaOne :=
  TopologyByExample.Cardinals.Standard.compactUniform_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.compactUniform_pseudocharacter

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.spread TopologyByExample.CompactUniformUltrafilterOmegaOne :=
  TopologyByExample.Cardinals.Standard.compactUniform_spread
assert_standard_axioms TopologyByExample.Cardinals.Standard.compactUniform_spread

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.tightness TopologyByExample.CompactUniformUltrafilterOmegaOne :=
  TopologyByExample.Cardinals.Standard.compactUniform_tightness
assert_standard_axioms TopologyByExample.Cardinals.Standard.compactUniform_tightness

example : TopologyByExample.Cardinals.character TopologyByExample.CompactUniformUltrafilterOmegaOne ≤ (TopologyByExample.Cardinals.Standard.uniformCharacter : Cardinal) :=
  TopologyByExample.Cardinals.Standard.compactUniform_character
assert_standard_axioms TopologyByExample.Cardinals.Standard.compactUniform_character

example : Cardinal.mk TopologyByExample.CompactUniformUltrafilterOmegaOne = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.compactUniform_size
assert_standard_axioms TopologyByExample.Cardinals.Standard.compactUniform_size

example : (TopologyByExample.Cardinals.Standard.uniformCharacter : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.CompactUniformUltrafilterOmegaOne :=
  TopologyByExample.Cardinals.Standard.compactUniform_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.compactUniform_piCharacter

-- double-ultrafilter
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter TopologyByExample.DoubleUltrafilter.Space :=
  TopologyByExample.Cardinals.Standard.doubleUltra_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.doubleUltra_pseudocharacter

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.spread TopologyByExample.DoubleUltrafilter.Space :=
  TopologyByExample.Cardinals.Standard.doubleUltra_spread
assert_standard_axioms TopologyByExample.Cardinals.Standard.doubleUltra_spread

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.tightness TopologyByExample.DoubleUltrafilter.Space :=
  TopologyByExample.Cardinals.Standard.doubleUltra_tightness
assert_standard_axioms TopologyByExample.Cardinals.Standard.doubleUltra_tightness

example : TopologyByExample.Cardinals.piWeight TopologyByExample.DoubleUltrafilter.Space ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.doubleUltra_piWeight
assert_standard_axioms TopologyByExample.Cardinals.Standard.doubleUltra_piWeight

example : Cardinal.mk TopologyByExample.DoubleUltrafilter.Space = (2^𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.doubleUltra_size
assert_standard_axioms TopologyByExample.Cardinals.Standard.doubleUltra_size

example : TopologyByExample.Cardinals.weight TopologyByExample.DoubleUltrafilter.Space ≤ (𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.doubleUltra_weight
assert_standard_axioms TopologyByExample.Cardinals.Standard.doubleUltra_weight

-- free-ultrafilter-topology
example : TopologyByExample.Cardinals.character (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ≤ (TopologyByExample.Cardinals.Standard.hyperCharacter : Cardinal) :=
  TopologyByExample.Cardinals.Standard.free_character
assert_standard_axioms TopologyByExample.Cardinals.Standard.free_character

example : (TopologyByExample.Cardinals.Standard.hyperCharacter : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  TopologyByExample.Cardinals.Standard.free_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.free_piCharacter

-- lindelof-uniform-ultrafilter-omega1
example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter TopologyByExample.LindelofUniformUltrafilterOmegaOne :=
  TopologyByExample.Cardinals.Standard.lindelofUniform_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.lindelofUniform_pseudocharacter

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.spread TopologyByExample.LindelofUniformUltrafilterOmegaOne :=
  TopologyByExample.Cardinals.Standard.lindelofUniform_spread
assert_standard_axioms TopologyByExample.Cardinals.Standard.lindelofUniform_spread

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.tightness TopologyByExample.LindelofUniformUltrafilterOmegaOne :=
  TopologyByExample.Cardinals.Standard.lindelofUniform_tightness
assert_standard_axioms TopologyByExample.Cardinals.Standard.lindelofUniform_tightness

example : TopologyByExample.Cardinals.character TopologyByExample.LindelofUniformUltrafilterOmegaOne ≤ (TopologyByExample.Cardinals.Standard.uniformCharacter : Cardinal) :=
  TopologyByExample.Cardinals.Standard.lindelofUniform_character
assert_standard_axioms TopologyByExample.Cardinals.Standard.lindelofUniform_character

example : Cardinal.mk TopologyByExample.LindelofUniformUltrafilterOmegaOne = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.lindelofUniform_size
assert_standard_axioms TopologyByExample.Cardinals.Standard.lindelofUniform_size

example : (TopologyByExample.Cardinals.Standard.uniformCharacter : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.LindelofUniformUltrafilterOmegaOne :=
  TopologyByExample.Cardinals.Standard.lindelofUniform_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.lindelofUniform_piCharacter

-- non-homogeneous-uniform-ultrafilter-omega1
example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.extent TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne :=
  TopologyByExample.Cardinals.Standard.nonHomogeneousUniform_extent
assert_standard_axioms TopologyByExample.Cardinals.Standard.nonHomogeneousUniform_extent

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne :=
  TopologyByExample.Cardinals.Standard.nonHomogeneousUniform_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.nonHomogeneousUniform_pseudocharacter

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.spread TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne :=
  TopologyByExample.Cardinals.Standard.nonHomogeneousUniform_spread
assert_standard_axioms TopologyByExample.Cardinals.Standard.nonHomogeneousUniform_spread

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.tightness TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne :=
  TopologyByExample.Cardinals.Standard.nonHomogeneousUniform_tightness
assert_standard_axioms TopologyByExample.Cardinals.Standard.nonHomogeneousUniform_tightness

example : TopologyByExample.Cardinals.character TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne ≤ (TopologyByExample.Cardinals.Standard.uniformCharacter : Cardinal) :=
  TopologyByExample.Cardinals.Standard.nonHomogeneousUniform_character
assert_standard_axioms TopologyByExample.Cardinals.Standard.nonHomogeneousUniform_character

example : Cardinal.mk TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.nonHomogeneousUniform_size
assert_standard_axioms TopologyByExample.Cardinals.Standard.nonHomogeneousUniform_size

example : (TopologyByExample.Cardinals.Standard.uniformCharacter : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne :=
  TopologyByExample.Cardinals.Standard.nonHomogeneousUniform_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.nonHomogeneousUniform_piCharacter

-- opc-wilansky-ultrafilter-space
example : TopologyByExample.Cardinals.character (OnePoint TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) ≤ (2^𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.opcWilansky_character
assert_standard_axioms TopologyByExample.Cardinals.Standard.opcWilansky_character

example : (2^𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter (OnePoint TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) :=
  TopologyByExample.Cardinals.Standard.opcWilansky_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.opcWilansky_pseudocharacter

example : (2^𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.spread (OnePoint TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) :=
  TopologyByExample.Cardinals.Standard.opcWilansky_spread
assert_standard_axioms TopologyByExample.Cardinals.Standard.opcWilansky_spread

example : Cardinal.mk (OnePoint TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) = (2^𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.opcWilansky_size
assert_standard_axioms TopologyByExample.Cardinals.Standard.opcWilansky_size

example : TopologyByExample.Cardinals.tightness (OnePoint TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.opcWilansky_tightness
assert_standard_axioms TopologyByExample.Cardinals.Standard.opcWilansky_tightness

-- sigma-compact-uniform-ultrafilter-omega1
example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne :=
  TopologyByExample.Cardinals.Standard.sigmaUniform_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.sigmaUniform_pseudocharacter

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.spread TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne :=
  TopologyByExample.Cardinals.Standard.sigmaUniform_spread
assert_standard_axioms TopologyByExample.Cardinals.Standard.sigmaUniform_spread

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.tightness TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne :=
  TopologyByExample.Cardinals.Standard.sigmaUniform_tightness
assert_standard_axioms TopologyByExample.Cardinals.Standard.sigmaUniform_tightness

example : TopologyByExample.Cardinals.character TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne ≤ (TopologyByExample.Cardinals.Standard.uniformCharacter : Cardinal) :=
  TopologyByExample.Cardinals.Standard.sigmaUniform_character
assert_standard_axioms TopologyByExample.Cardinals.Standard.sigmaUniform_character

example : Cardinal.mk TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.sigmaUniform_size
assert_standard_axioms TopologyByExample.Cardinals.Standard.sigmaUniform_size

example : (TopologyByExample.Cardinals.Standard.uniformCharacter : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne :=
  TopologyByExample.Cardinals.Standard.sigmaUniform_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.sigmaUniform_piCharacter

-- single-ultrafilter
example : TopologyByExample.Cardinals.character (TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ)) = (TopologyByExample.Cardinals.Standard.hyperCharacter : Cardinal) :=
  TopologyByExample.Cardinals.Standard.single_character
assert_standard_axioms TopologyByExample.Cardinals.Standard.single_character

-- single-ultrafilter-square
example : TopologyByExample.Cardinals.character (TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ) × TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ)) = (TopologyByExample.Cardinals.Standard.hyperCharacter : Cardinal) :=
  TopologyByExample.Cardinals.Standard.singleSquare_character
assert_standard_axioms TopologyByExample.Cardinals.Standard.singleSquare_character

-- stone-cech-naturals
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.spread (Ultrafilter ℕ) :=
  TopologyByExample.Cardinals.Standard.beta_nat_spread
assert_standard_axioms TopologyByExample.Cardinals.Standard.beta_nat_spread

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.tightness (Ultrafilter ℕ) :=
  TopologyByExample.Cardinals.Standard.beta_nat_tightness
assert_standard_axioms TopologyByExample.Cardinals.Standard.beta_nat_tightness

-- stone-cech-omega-one
example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.StoneCechOmegaOne.Space :=
  TopologyByExample.Cardinals.Standard.beta_one_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.beta_one_piCharacter

example : TopologyByExample.Cardinals.piWeight TopologyByExample.StoneCechOmegaOne.Space ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.beta_one_piWeight
assert_standard_axioms TopologyByExample.Cardinals.Standard.beta_one_piWeight

example : (2^ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.spread TopologyByExample.StoneCechOmegaOne.Space :=
  TopologyByExample.Cardinals.Standard.beta_one_spread
assert_standard_axioms TopologyByExample.Cardinals.Standard.beta_one_spread

example : (2^ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.tightness TopologyByExample.StoneCechOmegaOne.Space :=
  TopologyByExample.Cardinals.Standard.beta_one_tightness
assert_standard_axioms TopologyByExample.Cardinals.Standard.beta_one_tightness

example : Cardinal.mk TopologyByExample.StoneCechOmegaOne.Space = (2 ^ ((2 : Cardinal) ^ ℵ₁) : Cardinal) :=
  TopologyByExample.Cardinals.Standard.beta_one_size
assert_standard_axioms TopologyByExample.Cardinals.Standard.beta_one_size

example : TopologyByExample.Cardinals.weight TopologyByExample.StoneCechOmegaOne.Space ≤ (2^ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.beta_one_weight
assert_standard_axioms TopologyByExample.Cardinals.Standard.beta_one_weight

-- stone-cech-remainder
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.cellularity TopologyByExample.StoneCechRemainder :=
  TopologyByExample.Cardinals.Standard.remainder_cellularity
assert_standard_axioms TopologyByExample.Cardinals.Standard.remainder_cellularity

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.tightness TopologyByExample.StoneCechRemainder :=
  TopologyByExample.Cardinals.Standard.remainder_tightness
assert_standard_axioms TopologyByExample.Cardinals.Standard.remainder_tightness

example : ((𝔠 : Cardinal.{0}).ord.cof : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.StoneCechRemainder :=
  TopologyByExample.Cardinals.Standard.remainder_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.remainder_piCharacter

example : Cardinal.mk TopologyByExample.StoneCechRemainder = (2^𝔠 : Cardinal) :=
  TopologyByExample.StoneCechRemainder.cardinality
assert_standard_axioms TopologyByExample.StoneCechRemainder.cardinality

-- stone-cech-uncountable
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.cellularity TopologyByExample.StoneCechUncountable.Space :=
  TopologyByExample.Cardinals.Standard.beta_real_cellularity
assert_standard_axioms TopologyByExample.Cardinals.Standard.beta_real_cellularity

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.StoneCechUncountable.Space :=
  TopologyByExample.Cardinals.Standard.beta_real_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.beta_real_piCharacter

example : TopologyByExample.Cardinals.piWeight TopologyByExample.StoneCechUncountable.Space ≤ (𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.beta_real_piWeight
assert_standard_axioms TopologyByExample.Cardinals.Standard.beta_real_piWeight

example : (2^𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.spread TopologyByExample.StoneCechUncountable.Space :=
  TopologyByExample.Cardinals.Standard.beta_real_spread
assert_standard_axioms TopologyByExample.Cardinals.Standard.beta_real_spread

example : (2^𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.tightness TopologyByExample.StoneCechUncountable.Space :=
  TopologyByExample.Cardinals.Standard.beta_real_tightness
assert_standard_axioms TopologyByExample.Cardinals.Standard.beta_real_tightness

example : Cardinal.mk TopologyByExample.StoneCechUncountable.Space = (2 ^ ((2 : Cardinal) ^ 𝔠) : Cardinal) :=
  TopologyByExample.Cardinals.Standard.beta_real_size
assert_standard_axioms TopologyByExample.Cardinals.Standard.beta_real_size

example : TopologyByExample.Cardinals.weight TopologyByExample.StoneCechUncountable.Space ≤ (2^𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.beta_real_weight
assert_standard_axioms TopologyByExample.Cardinals.Standard.beta_real_weight

-- strong-ultrafilter
example : TopologyByExample.Cardinals.character TopologyByExample.StrongUltrafilter = (𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.strong_character
assert_standard_axioms TopologyByExample.Cardinals.Standard.strong_character

example : (2^𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.extent TopologyByExample.StrongUltrafilter :=
  TopologyByExample.Cardinals.Standard.strong_extent
assert_standard_axioms TopologyByExample.Cardinals.Standard.strong_extent

-- ultrafilter-baire-extension
example : (TopologyByExample.Cardinals.Standard.hyperCharacter : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.UltrafilterBaireExtension :=
  TopologyByExample.Cardinals.Standard.ultraBaire_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.ultraBaire_piCharacter

example : TopologyByExample.Cardinals.networkWeight TopologyByExample.UltrafilterBaireExtension ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.ultraBaire_networkWeight
assert_standard_axioms TopologyByExample.Cardinals.Standard.ultraBaire_networkWeight

example : TopologyByExample.Cardinals.pseudocharacter TopologyByExample.UltrafilterBaireExtension ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.ultraBaire_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.ultraBaire_pseudocharacter

example : Cardinal.mk TopologyByExample.UltrafilterBaireExtension = (𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.ultraBaire_size
assert_standard_axioms TopologyByExample.Cardinals.Standard.ultraBaire_size

example : TopologyByExample.Cardinals.weight TopologyByExample.UltrafilterBaireExtension ≤ (TopologyByExample.Cardinals.Standard.hyperCharacter : Cardinal) :=
  TopologyByExample.Cardinals.Standard.ultraBaire_weight
assert_standard_axioms TopologyByExample.Cardinals.Standard.ultraBaire_weight

-- ultrafilter-cofinite
example : TopologyByExample.Cardinals.character TopologyByExample.UltrafilterCofinite = (TopologyByExample.Cardinals.Standard.hyperCharacter : Cardinal) :=
  TopologyByExample.Cardinals.Standard.ultraCofinite_character
assert_standard_axioms TopologyByExample.Cardinals.Standard.ultraCofinite_character

example : TopologyByExample.Cardinals.piWeight TopologyByExample.UltrafilterCofinite ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.ultraCofinite_piWeight
assert_standard_axioms TopologyByExample.Cardinals.Standard.ultraCofinite_piWeight

-- ultrafilter-discrete-extension
example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.extent TopologyByExample.UltrafilterDiscreteExtension :=
  TopologyByExample.Cardinals.Standard.ultraDiscrete_extent
assert_standard_axioms TopologyByExample.Cardinals.Standard.ultraDiscrete_extent

example : TopologyByExample.Cardinals.character TopologyByExample.UltrafilterDiscreteExtension ≤ (TopologyByExample.Cardinals.Standard.hyperCharacter : Cardinal) :=
  TopologyByExample.Cardinals.Standard.ultraDiscrete_character
assert_standard_axioms TopologyByExample.Cardinals.Standard.ultraDiscrete_character

example : (TopologyByExample.Cardinals.Standard.hyperCharacter : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.UltrafilterDiscreteExtension :=
  TopologyByExample.Cardinals.Standard.ultraDiscrete_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.ultraDiscrete_piCharacter

example : TopologyByExample.Cardinals.pseudocharacter TopologyByExample.UltrafilterDiscreteExtension ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.ultraDiscrete_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.ultraDiscrete_pseudocharacter

example : Cardinal.mk TopologyByExample.UltrafilterDiscreteExtension = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.ultraDiscrete_size
assert_standard_axioms TopologyByExample.Cardinals.Standard.ultraDiscrete_size

example : TopologyByExample.Cardinals.tightness TopologyByExample.UltrafilterDiscreteExtension ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.ultraDiscrete_tightness
assert_standard_axioms TopologyByExample.Cardinals.Standard.ultraDiscrete_tightness

example : TopologyByExample.Cardinals.weight TopologyByExample.UltrafilterDiscreteExtension ≤ (𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.ultraDiscrete_weight
assert_standard_axioms TopologyByExample.Cardinals.Standard.ultraDiscrete_weight

-- ultrafilter-half-compact-extension
example : TopologyByExample.Cardinals.character TopologyByExample.UltrafilterHalfCompactExtension ≤ (TopologyByExample.Cardinals.Standard.hyperCharacter : Cardinal) :=
  TopologyByExample.Cardinals.Standard.ultraHalf_character
assert_standard_axioms TopologyByExample.Cardinals.Standard.ultraHalf_character

example : (TopologyByExample.Cardinals.Standard.hyperCharacter : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.UltrafilterHalfCompactExtension :=
  TopologyByExample.Cardinals.Standard.ultraHalf_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.ultraHalf_piCharacter

-- uniform-ultrafilter-doubled-cantor
example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.extent TopologyByExample.UniformUltrafilterDoubledCantor :=
  TopologyByExample.Cardinals.Standard.uniformDouble_extent
assert_standard_axioms TopologyByExample.Cardinals.Standard.uniformDouble_extent

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.tightness TopologyByExample.UniformUltrafilterDoubledCantor :=
  TopologyByExample.Cardinals.Standard.uniformDouble_tightness
assert_standard_axioms TopologyByExample.Cardinals.Standard.uniformDouble_tightness

example : TopologyByExample.Cardinals.cellularity TopologyByExample.UniformUltrafilterDoubledCantor ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.uniformDouble_cellularity
assert_standard_axioms TopologyByExample.Cardinals.Standard.uniformDouble_cellularity

example : TopologyByExample.Cardinals.character TopologyByExample.UniformUltrafilterDoubledCantor ≤ (TopologyByExample.Cardinals.Standard.uniformCharacter : Cardinal) :=
  TopologyByExample.Cardinals.Standard.uniformDouble_character
assert_standard_axioms TopologyByExample.Cardinals.Standard.uniformDouble_character

example : TopologyByExample.Cardinals.networkWeight TopologyByExample.UniformUltrafilterDoubledCantor ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.uniformDouble_networkWeight
assert_standard_axioms TopologyByExample.Cardinals.Standard.uniformDouble_networkWeight

example : TopologyByExample.Cardinals.pseudocharacter TopologyByExample.UniformUltrafilterDoubledCantor ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.uniformDouble_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.uniformDouble_pseudocharacter

example : Cardinal.mk TopologyByExample.UniformUltrafilterDoubledCantor = (𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.uniformDouble_size
assert_standard_axioms TopologyByExample.Cardinals.Standard.uniformDouble_size

example : (TopologyByExample.Cardinals.Standard.uniformCharacter : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.UniformUltrafilterDoubledCantor :=
  TopologyByExample.Cardinals.Standard.uniformDouble_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.uniformDouble_piCharacter

example : TopologyByExample.Cardinals.weight TopologyByExample.UniformUltrafilterDoubledCantor = (max 𝔠 TopologyByExample.Cardinals.Standard.uniformCharacter : Cardinal) :=
  TopologyByExample.Cardinals.Standard.uniformDouble_weight
assert_standard_axioms TopologyByExample.Cardinals.Standard.uniformDouble_weight

-- uniform-ultrafilter-omega1
example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.extent TopologyByExample.UniformUltrafilterOmegaOne :=
  TopologyByExample.Cardinals.Standard.uniform_extent
assert_standard_axioms TopologyByExample.Cardinals.Standard.uniform_extent

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.tightness TopologyByExample.UniformUltrafilterOmegaOne :=
  TopologyByExample.Cardinals.Standard.uniform_tightness
assert_standard_axioms TopologyByExample.Cardinals.Standard.uniform_tightness

example : TopologyByExample.Cardinals.character TopologyByExample.UniformUltrafilterOmegaOne ≤ (TopologyByExample.Cardinals.Standard.uniformCharacter : Cardinal) :=
  TopologyByExample.Cardinals.Standard.uniform_character
assert_standard_axioms TopologyByExample.Cardinals.Standard.uniform_character

example : TopologyByExample.Cardinals.pseudocharacter TopologyByExample.UniformUltrafilterOmegaOne = (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.uniform_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.uniform_pseudocharacter

example : Cardinal.mk TopologyByExample.UniformUltrafilterOmegaOne = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.uniform_size
assert_standard_axioms TopologyByExample.Cardinals.Standard.uniform_size

example : (TopologyByExample.Cardinals.Standard.uniformCharacter : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.UniformUltrafilterOmegaOne :=
  TopologyByExample.Cardinals.Standard.uniform_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.uniform_piCharacter

-- wilansky-ultrafilter-space
example : TopologyByExample.Cardinals.character TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space = (𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.wilansky_character
assert_standard_axioms TopologyByExample.Cardinals.Standard.wilansky_character

example : (2^𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.extent TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space :=
  TopologyByExample.Cardinals.Standard.wilansky_extent
assert_standard_axioms TopologyByExample.Cardinals.Standard.wilansky_extent

example : TopologyByExample.Cardinals.pseudocharacter TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.wilansky_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.wilansky_pseudocharacter

example : Cardinal.mk TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space = (2^𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.wilansky_size
assert_standard_axioms TopologyByExample.Cardinals.Standard.wilansky_size

-- baire-metric-c
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.cellularity (ℕ → WithDiscreteTopology ℝ) :=
  TopologyByExample.Cardinals.Standard.baireMetric_cellularity
assert_standard_axioms TopologyByExample.Cardinals.Standard.baireMetric_cellularity

-- cantor-cube-continuum
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.CantorCubeContinuum.Space :=
  TopologyByExample.Cardinals.Standard.cantorCubeReal_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.cantorCubeReal_piCharacter

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter TopologyByExample.CantorCubeContinuum.Space :=
  TopologyByExample.Cardinals.Standard.cantorCubeReal_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.cantorCubeReal_pseudocharacter

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.spread TopologyByExample.CantorCubeContinuum.Space :=
  TopologyByExample.Cardinals.Standard.cantorCubeReal_spread
assert_standard_axioms TopologyByExample.Cardinals.Standard.cantorCubeReal_spread

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.tightness TopologyByExample.CantorCubeContinuum.Space :=
  TopologyByExample.Cardinals.Standard.cantorCubeReal_tightness
assert_standard_axioms TopologyByExample.Cardinals.Standard.cantorCubeReal_tightness

example : Cardinal.mk TopologyByExample.CantorCubeContinuum.Space = (2^𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.cantorCubeReal_size
assert_standard_axioms TopologyByExample.Cardinals.Standard.cantorCubeReal_size

-- cantor-cube-omega-one
example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.CantorCubeOmegaOne.Space :=
  TopologyByExample.Cardinals.Standard.cantorCubeOne_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.cantorCubeOne_piCharacter

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter TopologyByExample.CantorCubeOmegaOne.Space :=
  TopologyByExample.Cardinals.Standard.cantorCubeOne_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.cantorCubeOne_pseudocharacter

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.spread TopologyByExample.CantorCubeOmegaOne.Space :=
  TopologyByExample.Cardinals.Standard.cantorCubeOne_spread
assert_standard_axioms TopologyByExample.Cardinals.Standard.cantorCubeOne_spread

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.tightness TopologyByExample.CantorCubeOmegaOne.Space :=
  TopologyByExample.Cardinals.Standard.cantorCubeOne_tightness
assert_standard_axioms TopologyByExample.Cardinals.Standard.cantorCubeOne_tightness

example : Cardinal.mk TopologyByExample.CantorCubeOmegaOne.Space = (2^ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.cantorCubeOne_size
assert_standard_axioms TopologyByExample.Cardinals.Standard.cantorCubeOne_size

example : TopologyByExample.Cardinals.weight TopologyByExample.CantorCubeOmegaOne.Space ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.cantorCubeOne_weight
assert_standard_axioms TopologyByExample.Cardinals.Standard.cantorCubeOne_weight

-- cantor-cube-two-to-c
example : TopologyByExample.Cardinals.density TopologyByExample.CantorCubeTwoToC.Space = (TopologyByExample.Cardinals.Standard.logPower : Cardinal) :=
  TopologyByExample.Cardinals.Standard.cantorCubePower_density
assert_standard_axioms TopologyByExample.Cardinals.Standard.cantorCubePower_density

example : (2^𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.CantorCubeTwoToC.Space :=
  TopologyByExample.Cardinals.Standard.cantorCubePower_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.cantorCubePower_piCharacter

example : (2^𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter TopologyByExample.CantorCubeTwoToC.Space :=
  TopologyByExample.Cardinals.Standard.cantorCubePower_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.cantorCubePower_pseudocharacter

example : (2^𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.spread TopologyByExample.CantorCubeTwoToC.Space :=
  TopologyByExample.Cardinals.Standard.cantorCubePower_spread
assert_standard_axioms TopologyByExample.Cardinals.Standard.cantorCubePower_spread

example : (2^𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.tightness TopologyByExample.CantorCubeTwoToC.Space :=
  TopologyByExample.Cardinals.Standard.cantorCubePower_tightness
assert_standard_axioms TopologyByExample.Cardinals.Standard.cantorCubePower_tightness

example : Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space = (2 ^ ((2 : Cardinal) ^ 𝔠) : Cardinal) :=
  TopologyByExample.Cardinals.Standard.cantorCubePower_size
assert_standard_axioms TopologyByExample.Cardinals.Standard.cantorCubePower_size

example : TopologyByExample.Cardinals.weight TopologyByExample.CantorCubeTwoToC.Space ≤ (2^𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.cantorCubePower_weight
assert_standard_axioms TopologyByExample.Cardinals.Standard.cantorCubePower_weight

-- continuum-cube
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.ContinuumCube :=
  TopologyByExample.Cardinals.Standard.continuumCube_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.continuumCube_piCharacter

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter TopologyByExample.ContinuumCube :=
  TopologyByExample.Cardinals.Standard.continuumCube_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.continuumCube_pseudocharacter

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.spread TopologyByExample.ContinuumCube :=
  TopologyByExample.Cardinals.Standard.continuumCube_spread
assert_standard_axioms TopologyByExample.Cardinals.Standard.continuumCube_spread

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.tightness TopologyByExample.ContinuumCube :=
  TopologyByExample.Cardinals.Standard.continuumCube_tightness
assert_standard_axioms TopologyByExample.Cardinals.Standard.continuumCube_tightness

-- countable-box-product-reals
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.cellularity TopologyByExample.BoxRealPower.Space :=
  TopologyByExample.Cardinals.Standard.box_cellularity
assert_standard_axioms TopologyByExample.Cardinals.Standard.box_cellularity

example : TopologyByExample.Cardinals.character TopologyByExample.BoxRealPower.Space ≤ (TopologyByExample.CardinalCharacteristics.dominatingNumber : Cardinal) :=
  TopologyByExample.Cardinals.Standard.box_character
assert_standard_axioms TopologyByExample.Cardinals.Standard.box_character

example : (TopologyByExample.CardinalCharacteristics.dominatingNumber : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.BoxRealPower.Space :=
  TopologyByExample.Cardinals.Standard.box_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.box_piCharacter

example : (TopologyByExample.CardinalCharacteristics.dominatingNumber : Cardinal) ≤ TopologyByExample.Cardinals.tightness TopologyByExample.BoxRealPower.Space :=
  TopologyByExample.Cardinals.Standard.box_tightness
assert_standard_axioms TopologyByExample.Cardinals.Standard.box_tightness

-- sigma-product-cantor-cube-powerset-reals
example : (2^𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.density TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals :=
  TopologyByExample.Cardinals.Standard.sigmaPower_density
assert_standard_axioms TopologyByExample.Cardinals.Standard.sigmaPower_density

example : (2^𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals :=
  TopologyByExample.Cardinals.Standard.sigmaPower_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.sigmaPower_piCharacter

example : (2^𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals :=
  TopologyByExample.Cardinals.Standard.sigmaPower_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.sigmaPower_pseudocharacter

example : (2^𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.spread TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals :=
  TopologyByExample.Cardinals.Standard.sigmaPower_spread
assert_standard_axioms TopologyByExample.Cardinals.Standard.sigmaPower_spread

example : Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals = (2^𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.sigmaPower_size
assert_standard_axioms TopologyByExample.Cardinals.Standard.sigmaPower_size

example : TopologyByExample.Cardinals.weight TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals ≤ (2^𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.sigmaPower_weight
assert_standard_axioms TopologyByExample.Cardinals.Standard.sigmaPower_weight

-- tychonoff-cube-omega-one
example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.TychonoffCubeOmegaOne.Space :=
  TopologyByExample.Cardinals.Standard.tychonoffCubeOne_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.tychonoffCubeOne_piCharacter

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter TopologyByExample.TychonoffCubeOmegaOne.Space :=
  TopologyByExample.Cardinals.Standard.tychonoffCubeOne_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.tychonoffCubeOne_pseudocharacter

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.spread TopologyByExample.TychonoffCubeOmegaOne.Space :=
  TopologyByExample.Cardinals.Standard.tychonoffCubeOne_spread
assert_standard_axioms TopologyByExample.Cardinals.Standard.tychonoffCubeOne_spread

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.tightness TopologyByExample.TychonoffCubeOmegaOne.Space :=
  TopologyByExample.Cardinals.Standard.tychonoffCubeOne_tightness
assert_standard_axioms TopologyByExample.Cardinals.Standard.tychonoffCubeOne_tightness

example : Cardinal.mk TopologyByExample.TychonoffCubeOmegaOne.Space = (2^ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.tychonoffCubeOne_size
assert_standard_axioms TopologyByExample.Cardinals.Standard.tychonoffCubeOne_size

example : TopologyByExample.Cardinals.weight TopologyByExample.TychonoffCubeOmegaOne.Space ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.tychonoffCubeOne_weight
assert_standard_axioms TopologyByExample.Cardinals.Standard.tychonoffCubeOne_weight

-- tychonoff-cube-two-to-c
example : TopologyByExample.Cardinals.density TopologyByExample.TychonoffCubeTwoToC.Space = (TopologyByExample.Cardinals.Standard.logPower : Cardinal) :=
  TopologyByExample.Cardinals.Standard.tychonoffCubePower_density
assert_standard_axioms TopologyByExample.Cardinals.Standard.tychonoffCubePower_density

example : (2^𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.TychonoffCubeTwoToC.Space :=
  TopologyByExample.Cardinals.Standard.tychonoffCubePower_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.tychonoffCubePower_piCharacter

example : (2^𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter TopologyByExample.TychonoffCubeTwoToC.Space :=
  TopologyByExample.Cardinals.Standard.tychonoffCubePower_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.tychonoffCubePower_pseudocharacter

example : (2^𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.spread TopologyByExample.TychonoffCubeTwoToC.Space :=
  TopologyByExample.Cardinals.Standard.tychonoffCubePower_spread
assert_standard_axioms TopologyByExample.Cardinals.Standard.tychonoffCubePower_spread

example : (2^𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.tightness TopologyByExample.TychonoffCubeTwoToC.Space :=
  TopologyByExample.Cardinals.Standard.tychonoffCubePower_tightness
assert_standard_axioms TopologyByExample.Cardinals.Standard.tychonoffCubePower_tightness

example : Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space = (2 ^ ((2 : Cardinal) ^ 𝔠) : Cardinal) :=
  TopologyByExample.Cardinals.Standard.tychonoffCubePower_size
assert_standard_axioms TopologyByExample.Cardinals.Standard.tychonoffCubePower_size

example : TopologyByExample.Cardinals.weight TopologyByExample.TychonoffCubeTwoToC.Space ≤ (2^𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.tychonoffCubePower_weight
assert_standard_axioms TopologyByExample.Cardinals.Standard.tychonoffCubePower_weight

-- countable-power-opc-sequential-fan
example : (TopologyByExample.CardinalCharacteristics.dominatingNumber : Cardinal) ≤ TopologyByExample.Cardinals.character (ℕ → OnePoint TopologyByExample.SequentialFan) :=
  TopologyByExample.Cardinals.Standard.Fan.character_power_opc
assert_standard_axioms TopologyByExample.Cardinals.Standard.Fan.character_power_opc

example : TopologyByExample.Cardinals.networkWeight (ℕ → OnePoint TopologyByExample.SequentialFan) ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.Fan.networkWeight_power_opc
assert_standard_axioms TopologyByExample.Cardinals.Standard.Fan.networkWeight_power_opc

example : TopologyByExample.Cardinals.piWeight (ℕ → OnePoint TopologyByExample.SequentialFan) ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.Fan.piWeight_power_opc
assert_standard_axioms TopologyByExample.Cardinals.Standard.Fan.piWeight_power_opc

example : TopologyByExample.Cardinals.pseudocharacter (ℕ → OnePoint TopologyByExample.SequentialFan) ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.Fan.pseudocharacter_power_opc
assert_standard_axioms TopologyByExample.Cardinals.Standard.Fan.pseudocharacter_power_opc

example : TopologyByExample.Cardinals.weight (ℕ → OnePoint TopologyByExample.SequentialFan) ≤ (TopologyByExample.CardinalCharacteristics.dominatingNumber : Cardinal) :=
  TopologyByExample.Cardinals.Standard.Fan.weight_power_opc
assert_standard_axioms TopologyByExample.Cardinals.Standard.Fan.weight_power_opc

-- countable-power-sequential-fan
example : (TopologyByExample.CardinalCharacteristics.dominatingNumber : Cardinal) ≤ TopologyByExample.Cardinals.character (ℕ → TopologyByExample.SequentialFan) :=
  TopologyByExample.Cardinals.Standard.Fan.character_power
assert_standard_axioms TopologyByExample.Cardinals.Standard.Fan.character_power

example : TopologyByExample.Cardinals.networkWeight (ℕ → TopologyByExample.SequentialFan) ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.Fan.networkWeight_power
assert_standard_axioms TopologyByExample.Cardinals.Standard.Fan.networkWeight_power

example : TopologyByExample.Cardinals.piWeight (ℕ → TopologyByExample.SequentialFan) ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.Fan.piWeight_power
assert_standard_axioms TopologyByExample.Cardinals.Standard.Fan.piWeight_power

example : TopologyByExample.Cardinals.weight (ℕ → TopologyByExample.SequentialFan) ≤ (TopologyByExample.CardinalCharacteristics.dominatingNumber : Cardinal) :=
  TopologyByExample.Cardinals.Standard.Fan.weight_power
assert_standard_axioms TopologyByExample.Cardinals.Standard.Fan.weight_power

-- opc-sequential-fan
example : TopologyByExample.Cardinals.character (OnePoint TopologyByExample.SequentialFan) = (TopologyByExample.CardinalCharacteristics.dominatingNumber : Cardinal) :=
  TopologyByExample.Cardinals.Standard.Fan.character_opc
assert_standard_axioms TopologyByExample.Cardinals.Standard.Fan.character_opc

-- sequential-fan
example : TopologyByExample.Cardinals.character TopologyByExample.SequentialFan = (TopologyByExample.CardinalCharacteristics.dominatingNumber : Cardinal) :=
  TopologyByExample.Cardinals.Standard.Fan.character_eq
assert_standard_axioms TopologyByExample.Cardinals.Standard.Fan.character_eq

-- sequential-fan-times-rationals
example : TopologyByExample.Cardinals.character (TopologyByExample.SequentialFan × ℚ) = (TopologyByExample.CardinalCharacteristics.dominatingNumber : Cardinal) :=
  TopologyByExample.Cardinals.Standard.Fan.character_rat
assert_standard_axioms TopologyByExample.Cardinals.Standard.Fan.character_rat

-- continuum-sequential-fan
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.cellularity TopologyByExample.CoreProductTransfers.ContinuumSequentialFan :=
  TopologyByExample.Cardinals.Standard.LargeFans.seq_cellularity
assert_standard_axioms TopologyByExample.Cardinals.Standard.LargeFans.seq_cellularity

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.extent TopologyByExample.CoreProductTransfers.ContinuumSequentialFan :=
  TopologyByExample.Cardinals.Standard.LargeFans.seq_extent
assert_standard_axioms TopologyByExample.Cardinals.Standard.LargeFans.seq_extent

example : TopologyByExample.Cardinals.character TopologyByExample.CoreProductTransfers.ContinuumSequentialFan = (TopologyByExample.Cardinals.Standard.dominatingReal : Cardinal) :=
  TopologyByExample.Cardinals.Standard.LargeFans.seq_character
assert_standard_axioms TopologyByExample.Cardinals.Standard.LargeFans.seq_character

example : TopologyByExample.Cardinals.piCharacter TopologyByExample.CoreProductTransfers.ContinuumSequentialFan ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.LargeFans.seq_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.LargeFans.seq_piCharacter

-- real-cofinite-fan
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.cellularity TopologyByExample.CorePowerTransfers.RealCofiniteFan :=
  TopologyByExample.Cardinals.Standard.LargeFans.cofinite_cellularity
assert_standard_axioms TopologyByExample.Cardinals.Standard.LargeFans.cofinite_cellularity

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.extent TopologyByExample.CorePowerTransfers.RealCofiniteFan :=
  TopologyByExample.Cardinals.Standard.LargeFans.cofinite_extent
assert_standard_axioms TopologyByExample.Cardinals.Standard.LargeFans.cofinite_extent

example : TopologyByExample.Cardinals.character TopologyByExample.CorePowerTransfers.RealCofiniteFan = (TopologyByExample.Cardinals.Standard.dominatingReal : Cardinal) :=
  TopologyByExample.Cardinals.Standard.LargeFans.cofinite_character
assert_standard_axioms TopologyByExample.Cardinals.Standard.LargeFans.cofinite_character

example : TopologyByExample.Cardinals.piCharacter TopologyByExample.CorePowerTransfers.RealCofiniteFan ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.LargeFans.cofinite_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.LargeFans.cofinite_piCharacter

example : TopologyByExample.Cardinals.pseudocharacter TopologyByExample.CorePowerTransfers.RealCofiniteFan = (𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.LargeFans.cofinite_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.LargeFans.cofinite_pseudocharacter

-- real-indexed-sequential-fan
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.cellularity TopologyByExample.ContinuumSequentialFan :=
  TopologyByExample.Cardinals.Standard.LargeFans.real_cellularity
assert_standard_axioms TopologyByExample.Cardinals.Standard.LargeFans.real_cellularity

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.extent TopologyByExample.ContinuumSequentialFan :=
  TopologyByExample.Cardinals.Standard.LargeFans.real_extent
assert_standard_axioms TopologyByExample.Cardinals.Standard.LargeFans.real_extent

example : TopologyByExample.Cardinals.character TopologyByExample.ContinuumSequentialFan = (TopologyByExample.Cardinals.Standard.dominatingReal : Cardinal) :=
  TopologyByExample.Cardinals.Standard.LargeFans.real_character
assert_standard_axioms TopologyByExample.Cardinals.Standard.LargeFans.real_character

example : TopologyByExample.Cardinals.piCharacter TopologyByExample.ContinuumSequentialFan ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.LargeFans.real_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.LargeFans.real_piCharacter

example : TopologyByExample.Cardinals.pseudocharacter TopologyByExample.ContinuumSequentialFan = (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.LargeFans.real_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.LargeFans.real_pseudocharacter

example : TopologyByExample.Cardinals.tightness TopologyByExample.ContinuumSequentialFan ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.LargeFans.real_tightness
assert_standard_axioms TopologyByExample.Cardinals.Standard.LargeFans.real_tightness

-- open-nat-indiscrete-loop-cube
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.OpenNatIndiscreteLoopCube :=
  TopologyByExample.Cardinals.Standard.LoopCube.piCharacter_le
assert_standard_axioms TopologyByExample.Cardinals.Standard.LoopCube.piCharacter_le

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.spread TopologyByExample.OpenNatIndiscreteLoopCube :=
  TopologyByExample.Cardinals.Standard.LoopCube.spread_le
assert_standard_axioms TopologyByExample.Cardinals.Standard.LoopCube.spread_le

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.tightness TopologyByExample.OpenNatIndiscreteLoopCube :=
  TopologyByExample.Cardinals.Standard.LoopCube.tightness_le
assert_standard_axioms TopologyByExample.Cardinals.Standard.LoopCube.tightness_le

example : Cardinal.mk TopologyByExample.OpenNatIndiscreteLoopCube = (2^𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.LoopCube.size
assert_standard_axioms TopologyByExample.Cardinals.Standard.LoopCube.size

example : TopologyByExample.Cardinals.weight TopologyByExample.OpenNatIndiscreteLoopCube ≤ (𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.LoopCube.weight_le
assert_standard_axioms TopologyByExample.Cardinals.Standard.LoopCube.weight_le

-- deleted-fort-cube
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.cellularity TopologyByExample.Spaces.DeletedFortCube.Space :=
  TopologyByExample.Cardinals.Standard.deletedFort_cellularity
assert_standard_axioms TopologyByExample.Cardinals.Standard.deletedFort_cellularity

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.extent TopologyByExample.Spaces.DeletedFortCube.Space :=
  TopologyByExample.Cardinals.Standard.deletedFort_extent
assert_standard_axioms TopologyByExample.Cardinals.Standard.deletedFort_extent

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter TopologyByExample.Spaces.DeletedFortCube.Space :=
  TopologyByExample.Cardinals.Standard.deletedFort_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.deletedFort_pseudocharacter

example : TopologyByExample.Cardinals.piCharacter TopologyByExample.Spaces.DeletedFortCube.Space ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.deletedFort_piCharacter_le_aleph0
assert_standard_axioms TopologyByExample.Cardinals.Standard.deletedFort_piCharacter_le_aleph0

-- long-ray-times-continuum-cube
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  TopologyByExample.Cardinals.Standard.longRayCube_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.longRayCube_piCharacter

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  TopologyByExample.Cardinals.Standard.longRayCube_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.longRayCube_pseudocharacter

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.spread (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  TopologyByExample.Cardinals.Standard.longRayCube_spread
assert_standard_axioms TopologyByExample.Cardinals.Standard.longRayCube_spread

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.tightness (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  TopologyByExample.Cardinals.Standard.longRayCube_tightness
assert_standard_axioms TopologyByExample.Cardinals.Standard.longRayCube_tightness

example : TopologyByExample.Cardinals.density (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.longRayCube_density
assert_standard_axioms TopologyByExample.Cardinals.Standard.longRayCube_density

example : TopologyByExample.Cardinals.lindelofDegree (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.longRayCube_lindelofDegree
assert_standard_axioms TopologyByExample.Cardinals.Standard.longRayCube_lindelofDegree

-- omega-one-times-continuum-cube
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter (TopologyByExample.OmegaOne × TopologyByExample.ContinuumCube) :=
  TopologyByExample.Cardinals.Standard.omegaOneCube_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.omegaOneCube_piCharacter

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter (TopologyByExample.OmegaOne × TopologyByExample.ContinuumCube) :=
  TopologyByExample.Cardinals.Standard.omegaOneCube_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.omegaOneCube_pseudocharacter

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.spread (TopologyByExample.OmegaOne × TopologyByExample.ContinuumCube) :=
  TopologyByExample.Cardinals.Standard.omegaOneCube_spread
assert_standard_axioms TopologyByExample.Cardinals.Standard.omegaOneCube_spread

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.tightness (TopologyByExample.OmegaOne × TopologyByExample.ContinuumCube) :=
  TopologyByExample.Cardinals.Standard.omegaOneCube_tightness
assert_standard_axioms TopologyByExample.Cardinals.Standard.omegaOneCube_tightness

example : TopologyByExample.Cardinals.density (TopologyByExample.OmegaOne × TopologyByExample.ContinuumCube) ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.omegaOneCube_density
assert_standard_axioms TopologyByExample.Cardinals.Standard.omegaOneCube_density

example : TopologyByExample.Cardinals.lindelofDegree (TopologyByExample.OmegaOne × TopologyByExample.ContinuumCube) ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.omegaOneCube_lindelofDegree
assert_standard_axioms TopologyByExample.Cardinals.Standard.omegaOneCube_lindelofDegree

-- finite-support-ordinal-power
example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.FiniteSupportOrdinalPower.Space :=
  TopologyByExample.Cardinals.Standard.piCharacter_finOrdinalPower
assert_standard_axioms TopologyByExample.Cardinals.Standard.piCharacter_finOrdinalPower

example : TopologyByExample.Cardinals.weight TopologyByExample.FiniteSupportOrdinalPower.Space ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_finOrdinalPower
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_finOrdinalPower

-- naturals-continuum-power
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.NaturalsContinuumPower :=
  TopologyByExample.Cardinals.Standard.NatPower.piCharacter_nat
assert_standard_axioms TopologyByExample.Cardinals.Standard.NatPower.piCharacter_nat

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter TopologyByExample.NaturalsContinuumPower :=
  TopologyByExample.Cardinals.Standard.NatPower.pseudocharacter_nat
assert_standard_axioms TopologyByExample.Cardinals.Standard.NatPower.pseudocharacter_nat

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.tightness TopologyByExample.NaturalsContinuumPower :=
  TopologyByExample.Cardinals.Standard.NatPower.tightness_nat
assert_standard_axioms TopologyByExample.Cardinals.Standard.NatPower.tightness_nat

-- naturals-supercontinuum-power
example : TopologyByExample.Cardinals.density TopologyByExample.NaturalsSupercontinuumPower = (TopologyByExample.Cardinals.Standard.logPower : Cardinal) :=
  TopologyByExample.Cardinals.Standard.NatPower.density_super
assert_standard_axioms TopologyByExample.Cardinals.Standard.NatPower.density_super

example : (2^𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.extent TopologyByExample.NaturalsSupercontinuumPower :=
  TopologyByExample.Cardinals.Standard.NatPower.extent_super
assert_standard_axioms TopologyByExample.Cardinals.Standard.NatPower.extent_super

example : (2^𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.NaturalsSupercontinuumPower :=
  TopologyByExample.Cardinals.Standard.NatPower.piCharacter_super
assert_standard_axioms TopologyByExample.Cardinals.Standard.NatPower.piCharacter_super

example : (2^𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter TopologyByExample.NaturalsSupercontinuumPower :=
  TopologyByExample.Cardinals.Standard.NatPower.pseudocharacter_super
assert_standard_axioms TopologyByExample.Cardinals.Standard.NatPower.pseudocharacter_super

example : (2^𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.tightness TopologyByExample.NaturalsSupercontinuumPower :=
  TopologyByExample.Cardinals.Standard.NatPower.tightness_super
assert_standard_axioms TopologyByExample.Cardinals.Standard.NatPower.tightness_super

example : Cardinal.mk TopologyByExample.NaturalsSupercontinuumPower = (2 ^ ((2 : Cardinal) ^ 𝔠) : Cardinal) :=
  TopologyByExample.NaturalsSupercontinuumPower.cardinality
assert_standard_axioms TopologyByExample.NaturalsSupercontinuumPower.cardinality

example : TopologyByExample.Cardinals.weight TopologyByExample.NaturalsSupercontinuumPower ≤ (2^𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.NatPower.weight_super
assert_standard_axioms TopologyByExample.Cardinals.Standard.NatPower.weight_super

-- rationals-times-discrete-reals
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.cellularity (ℚ × WithDiscreteTopology ℝ) :=
  TopologyByExample.Cardinals.Standard.cellularity_rationals_discReal
assert_standard_axioms TopologyByExample.Cardinals.Standard.cellularity_rationals_discReal

-- reals-continuum-power
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.extent TopologyByExample.RealsContinuumPower :=
  TopologyByExample.Cardinals.Standard.NatPower.extent_real
assert_standard_axioms TopologyByExample.Cardinals.Standard.NatPower.extent_real

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.RealsContinuumPower :=
  TopologyByExample.Cardinals.Standard.NatPower.piCharacter_real
assert_standard_axioms TopologyByExample.Cardinals.Standard.NatPower.piCharacter_real

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter TopologyByExample.RealsContinuumPower :=
  TopologyByExample.Cardinals.Standard.NatPower.pseudocharacter_real
assert_standard_axioms TopologyByExample.Cardinals.Standard.NatPower.pseudocharacter_real

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.tightness TopologyByExample.RealsContinuumPower :=
  TopologyByExample.Cardinals.Standard.NatPower.tightness_real
assert_standard_axioms TopologyByExample.Cardinals.Standard.NatPower.tightness_real

example : Cardinal.mk TopologyByExample.RealsContinuumPower = (2^𝔠 : Cardinal) :=
  TopologyByExample.RealsContinuumPower.cardinality
assert_standard_axioms TopologyByExample.RealsContinuumPower.cardinality

-- right-order-reals-times-discrete-reals
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.cellularity (Topology.WithUpper ℝ × WithDiscreteTopology ℝ) :=
  TopologyByExample.Cardinals.Standard.cellularity_upper_discReal
assert_standard_axioms TopologyByExample.Cardinals.Standard.cellularity_upper_discReal

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.lindelofDegree (Topology.WithUpper ℝ × WithDiscreteTopology ℝ) :=
  TopologyByExample.Cardinals.Standard.lindelofDegree_upper_discReal
assert_standard_axioms TopologyByExample.Cardinals.Standard.lindelofDegree_upper_discReal

-- rigid-continuum-cube
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter TopologyByExample.Spaces.RigidContinuumCube.Space :=
  TopologyByExample.Cardinals.Standard.RigidCube.pseudocharacter_lower
assert_standard_axioms TopologyByExample.Cardinals.Standard.RigidCube.pseudocharacter_lower

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.spread TopologyByExample.Spaces.RigidContinuumCube.Space :=
  TopologyByExample.Cardinals.Standard.RigidCube.spread_lower
assert_standard_axioms TopologyByExample.Cardinals.Standard.RigidCube.spread_lower

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.tightness TopologyByExample.Spaces.RigidContinuumCube.Space :=
  TopologyByExample.Cardinals.Standard.RigidCube.tightness_lower
assert_standard_axioms TopologyByExample.Cardinals.Standard.RigidCube.tightness_lower

example : TopologyByExample.Cardinals.piWeight TopologyByExample.Spaces.RigidContinuumCube.Space ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.RigidCube.piWeight_le
assert_standard_axioms TopologyByExample.Cardinals.Standard.RigidCube.piWeight_le

example : Cardinal.mk TopologyByExample.Spaces.RigidContinuumCube.Space = (2^𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.RigidCube.size
assert_standard_axioms TopologyByExample.Cardinals.Standard.RigidCube.size

example : TopologyByExample.Cardinals.weight TopologyByExample.Spaces.RigidContinuumCube.Space ≤ (𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.RigidCube.weight_le
assert_standard_axioms TopologyByExample.Cardinals.Standard.RigidCube.weight_le

-- rigid-tree-layer
example : (TopologyByExample.CardinalCharacteristics.dominatingNumber : Cardinal) ≤ TopologyByExample.Cardinals.piWeight TopologyByExample.RigidTreeLayer.X :=
  TopologyByExample.Cardinals.Standard.TreeLayer.piWeight_lower
assert_standard_axioms TopologyByExample.Cardinals.Standard.TreeLayer.piWeight_lower

example : TopologyByExample.Cardinals.piWeight TopologyByExample.RigidTreeLayer.X = TopologyByExample.Cardinals.piCharacter TopologyByExample.RigidTreeLayer.X :=
  TopologyByExample.Cardinals.Standard.TreeLayer.piWeight_layer
assert_standard_axioms TopologyByExample.Cardinals.Standard.TreeLayer.piWeight_layer

-- rigid-tree-naturals-continuum-power
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.extent TopologyByExample.RigidTreeAttachment.Power :=
  TopologyByExample.Cardinals.Standard.TreeLayer.extent_power
assert_standard_axioms TopologyByExample.Cardinals.Standard.TreeLayer.extent_power

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter TopologyByExample.RigidTreeAttachment.Power :=
  TopologyByExample.Cardinals.Standard.TreeLayer.pseudocharacter_power
assert_standard_axioms TopologyByExample.Cardinals.Standard.TreeLayer.pseudocharacter_power

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.tightness TopologyByExample.RigidTreeAttachment.Power :=
  TopologyByExample.Cardinals.Standard.TreeLayer.tightness_power
assert_standard_axioms TopologyByExample.Cardinals.Standard.TreeLayer.tightness_power

example : (TopologyByExample.CardinalCharacteristics.dominatingNumber : Cardinal) ≤ TopologyByExample.Cardinals.piWeight TopologyByExample.RigidTreeAttachment.Power :=
  TopologyByExample.Cardinals.Standard.TreeLayer.piWeight_power_lower
assert_standard_axioms TopologyByExample.Cardinals.Standard.TreeLayer.piWeight_power_lower

example : TopologyByExample.Cardinals.piWeight TopologyByExample.RigidTreeAttachment.Power = TopologyByExample.Cardinals.piCharacter TopologyByExample.RigidTreeAttachment.Power :=
  TopologyByExample.Cardinals.Standard.TreeLayer.piWeight_power
assert_standard_axioms TopologyByExample.Cardinals.Standard.TreeLayer.piWeight_power

example : Cardinal.mk TopologyByExample.RigidTreeAttachment.Power = (2^𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.TreeLayer.size_power
assert_standard_axioms TopologyByExample.Cardinals.Standard.TreeLayer.size_power

-- rigid-tree-stone-cech-naturals
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter TopologyByExample.RigidTreeAttachment.Stone :=
  TopologyByExample.Cardinals.Standard.TreeLayer.pseudocharacter_stone
assert_standard_axioms TopologyByExample.Cardinals.Standard.TreeLayer.pseudocharacter_stone

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.spread TopologyByExample.RigidTreeAttachment.Stone :=
  TopologyByExample.Cardinals.Standard.TreeLayer.spread_stone
assert_standard_axioms TopologyByExample.Cardinals.Standard.TreeLayer.spread_stone

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.tightness TopologyByExample.RigidTreeAttachment.Stone :=
  TopologyByExample.Cardinals.Standard.TreeLayer.tightness_stone
assert_standard_axioms TopologyByExample.Cardinals.Standard.TreeLayer.tightness_stone

example : (TopologyByExample.CardinalCharacteristics.dominatingNumber : Cardinal) ≤ TopologyByExample.Cardinals.piWeight TopologyByExample.RigidTreeAttachment.Stone :=
  TopologyByExample.Cardinals.Standard.TreeLayer.piWeight_stone_lower
assert_standard_axioms TopologyByExample.Cardinals.Standard.TreeLayer.piWeight_stone_lower

example : TopologyByExample.Cardinals.piWeight TopologyByExample.RigidTreeAttachment.Stone = TopologyByExample.Cardinals.piCharacter TopologyByExample.RigidTreeAttachment.Stone :=
  TopologyByExample.Cardinals.Standard.TreeLayer.piWeight_stone
assert_standard_axioms TopologyByExample.Cardinals.Standard.TreeLayer.piWeight_stone

example : Cardinal.mk TopologyByExample.RigidTreeAttachment.Stone = (2^𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.TreeLayer.size_stone
assert_standard_axioms TopologyByExample.Cardinals.Standard.TreeLayer.size_stone

-- closed-ordinal-c-plus
example : Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space = (Order.succ 𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.mk_closedOrdinalCPlus
assert_standard_axioms TopologyByExample.Cardinals.Standard.mk_closedOrdinalCPlus

example : TopologyByExample.Cardinals.weight TopologyByExample.ClosedOrdinalCPlus.Space ≤ (Order.succ 𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_closedOrdinalCPlus
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_closedOrdinalCPlus

example : (Order.succ 𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.cellularity TopologyByExample.ClosedOrdinalCPlus.Space :=
  TopologyByExample.Cardinals.Standard.cellularity_closedOrdinalCPlus
assert_standard_axioms TopologyByExample.Cardinals.Standard.cellularity_closedOrdinalCPlus

example : (Order.succ 𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.ClosedOrdinalCPlus.Space :=
  TopologyByExample.Cardinals.Standard.piCharacter_closedOrdinalCPlus
assert_standard_axioms TopologyByExample.Cardinals.Standard.piCharacter_closedOrdinalCPlus

example : (Order.succ 𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.tightness TopologyByExample.ClosedOrdinalCPlus.Space :=
  TopologyByExample.Cardinals.Standard.tightness_closedOrdinalCPlus
assert_standard_axioms TopologyByExample.Cardinals.Standard.tightness_closedOrdinalCPlus

example : (Order.succ 𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter TopologyByExample.ClosedOrdinalCPlus.Space :=
  TopologyByExample.Cardinals.Standard.pseudocharacter_closedOrdinalCPlus
assert_standard_axioms TopologyByExample.Cardinals.Standard.pseudocharacter_closedOrdinalCPlus

-- closed-long-ray-c-plus
example : Cardinal.mk TopologyByExample.ClosedLongRayCPlus.Space = (Order.succ 𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.mk_closedLongRayCPlus
assert_standard_axioms TopologyByExample.Cardinals.Standard.mk_closedLongRayCPlus

example : TopologyByExample.Cardinals.weight TopologyByExample.ClosedLongRayCPlus.Space ≤ (Order.succ 𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_closedLongRayCPlus
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_closedLongRayCPlus

example : (Order.succ 𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.cellularity TopologyByExample.ClosedLongRayCPlus.Space :=
  TopologyByExample.Cardinals.Standard.cellularity_closedLongRayCPlus
assert_standard_axioms TopologyByExample.Cardinals.Standard.cellularity_closedLongRayCPlus

example : (Order.succ 𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.ClosedLongRayCPlus.Space :=
  TopologyByExample.Cardinals.Standard.piCharacter_closedLongRayCPlus
assert_standard_axioms TopologyByExample.Cardinals.Standard.piCharacter_closedLongRayCPlus

example : (Order.succ 𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.tightness TopologyByExample.ClosedLongRayCPlus.Space :=
  TopologyByExample.Cardinals.Standard.tightness_closedLongRayCPlus
assert_standard_axioms TopologyByExample.Cardinals.Standard.tightness_closedLongRayCPlus

example : (Order.succ 𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter TopologyByExample.ClosedLongRayCPlus.Space :=
  TopologyByExample.Cardinals.Standard.pseudocharacter_closedLongRayCPlus
assert_standard_axioms TopologyByExample.Cardinals.Standard.pseudocharacter_closedLongRayCPlus

-- omega-one-two-copies-alexandrov
example : Cardinal.mk TopologyByExample.OmegaOneTwoCopiesAlexSpace = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.mk_twoCopiesAlex
assert_standard_axioms TopologyByExample.Cardinals.Standard.mk_twoCopiesAlex

-- scattered-omega-one-interval
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.cellularity TopologyByExample.ScatteredOmegaOneInterval :=
  TopologyByExample.Cardinals.Standard.cellularity_scatteredInterval
assert_standard_axioms TopologyByExample.Cardinals.Standard.cellularity_scatteredInterval

example : TopologyByExample.Cardinals.lindelofDegree TopologyByExample.ScatteredOmegaOneInterval ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.lindelofDegree_scatteredInterval
assert_standard_axioms TopologyByExample.Cardinals.Standard.lindelofDegree_scatteredInterval

-- scattered-omega-one-double-top
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.cellularity TopologyByExample.ScatteredOmegaOneDoubleTop :=
  TopologyByExample.Cardinals.Standard.cellularity_scatteredDoubleTop
assert_standard_axioms TopologyByExample.Cardinals.Standard.cellularity_scatteredDoubleTop

example : TopologyByExample.Cardinals.lindelofDegree TopologyByExample.ScatteredOmegaOneDoubleTop ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.lindelofDegree_scatteredDoubleTop
assert_standard_axioms TopologyByExample.Cardinals.Standard.lindelofDegree_scatteredDoubleTop

-- scattered-omega-one-nat-tail
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.cellularity TopologyByExample.ScatteredOmegaOneNatTail :=
  TopologyByExample.Cardinals.Standard.cellularity_scatteredNatTail
assert_standard_axioms TopologyByExample.Cardinals.Standard.cellularity_scatteredNatTail

example : TopologyByExample.Cardinals.lindelofDegree TopologyByExample.ScatteredOmegaOneNatTail ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.lindelofDegree_scatteredNatTail
assert_standard_axioms TopologyByExample.Cardinals.Standard.lindelofDegree_scatteredNatTail

-- khalimsky-omega-one-open
example : Cardinal.mk TopologyByExample.KhalimskyOmegaOneOpen = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.mk_khalimskyOpen
assert_standard_axioms TopologyByExample.Cardinals.Standard.mk_khalimskyOpen

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.cellularity TopologyByExample.KhalimskyOmegaOneOpen :=
  TopologyByExample.Cardinals.Standard.cellularity_khalimskyOpen
assert_standard_axioms TopologyByExample.Cardinals.Standard.cellularity_khalimskyOpen

-- khalimsky-omega-one
example : Cardinal.mk TopologyByExample.KhalimskyOmegaOne = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.mk_khalimsky
assert_standard_axioms TopologyByExample.Cardinals.Standard.mk_khalimsky

example : TopologyByExample.Cardinals.weight TopologyByExample.KhalimskyOmegaOne ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_khalimsky
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_khalimsky

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.KhalimskyOmegaOne :=
  TopologyByExample.Cardinals.Standard.piCharacter_khalimsky
assert_standard_axioms TopologyByExample.Cardinals.Standard.piCharacter_khalimsky

-- omega-one-tail-khalimsky-omega-one
example : Cardinal.mk TopologyByExample.OmegaOneTailKhalimskyOmegaOne = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.mk_tail_khalimsky
assert_standard_axioms TopologyByExample.Cardinals.Standard.mk_tail_khalimsky

example : TopologyByExample.Cardinals.weight TopologyByExample.OmegaOneTailKhalimskyOmegaOne ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_tail_khalimsky
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_tail_khalimsky

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  TopologyByExample.Cardinals.Standard.piCharacter_tail_khalimsky
assert_standard_axioms TopologyByExample.Cardinals.Standard.piCharacter_tail_khalimsky

example : TopologyByExample.Cardinals.lindelofDegree TopologyByExample.OmegaOneTailKhalimskyOmegaOne = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.lindelofDegree_tail
assert_standard_axioms TopologyByExample.Cardinals.Standard.lindelofDegree_tail

-- michael-line
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.cellularity TopologyByExample.MichaelLine :=
  TopologyByExample.Cardinals.Standard.cellularity_michaelLine
assert_standard_axioms TopologyByExample.Cardinals.Standard.cellularity_michaelLine

-- michael-line-times-irrationals
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.cellularity (TopologyByExample.MichaelLine × (ℕ → ℕ)) :=
  TopologyByExample.Cardinals.Standard.cellularity_michaelLine_times_irrationals
assert_standard_axioms TopologyByExample.Cardinals.Standard.cellularity_michaelLine_times_irrationals

-- lexicographic-square
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.cellularity TopologyByExample.LexicographicSquare :=
  TopologyByExample.Cardinals.Standard.cellularity_lexSquare
assert_standard_axioms TopologyByExample.Cardinals.Standard.cellularity_lexSquare

-- lexicographic-interval-cantor
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.cellularity TopologyByExample.LexicographicIntervalCantor.Space :=
  TopologyByExample.Cardinals.Standard.cellularity_lexCantor
assert_standard_axioms TopologyByExample.Cardinals.Standard.cellularity_lexCantor

-- lexicographic-hilbert-cube
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.cellularity TopologyByExample.LexicographicHilbertCube :=
  TopologyByExample.Cardinals.Standard.cellularity_lexHilbert
assert_standard_axioms TopologyByExample.Cardinals.Standard.cellularity_lexHilbert

-- lexicographic-plane
example : Cardinal.mk TopologyByExample.LexicographicPlane.X = (𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.mk_lexPlane
assert_standard_axioms TopologyByExample.Cardinals.Standard.mk_lexPlane

example : TopologyByExample.Cardinals.character TopologyByExample.LexicographicPlane.X = (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.character_lexPlane
assert_standard_axioms TopologyByExample.Cardinals.Standard.character_lexPlane

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.cellularity TopologyByExample.LexicographicPlane.X :=
  TopologyByExample.Cardinals.Standard.cellularity_lexPlane
assert_standard_axioms TopologyByExample.Cardinals.Standard.cellularity_lexPlane

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.extent TopologyByExample.LexicographicPlane.X :=
  TopologyByExample.Cardinals.Standard.extent_lexPlane
assert_standard_axioms TopologyByExample.Cardinals.Standard.extent_lexPlane

-- long-rational-ray
example : Cardinal.mk TopologyByExample.LongRationalRay = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.mk_longRationalRay
assert_standard_axioms TopologyByExample.Cardinals.Standard.mk_longRationalRay

example : TopologyByExample.Cardinals.extent TopologyByExample.LongRationalRay = (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.extent_longRationalRay
assert_standard_axioms TopologyByExample.Cardinals.Standard.extent_longRationalRay

-- long-ray
example : TopologyByExample.Cardinals.weight TopologyByExample.LongRay ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_longRay
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_longRay

-- open-long-ray
example : TopologyByExample.Cardinals.weight TopologyByExample.OpenLongRay ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_openLongRay
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_openLongRay

-- long-line
example : TopologyByExample.Cardinals.weight TopologyByExample.LongLine ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_longLine
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_longLine

-- closed-long-ray
example : TopologyByExample.Cardinals.weight (OnePoint TopologyByExample.LongRay) ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_closedLongRay
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_closedLongRay

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter (OnePoint TopologyByExample.LongRay) :=
  TopologyByExample.Cardinals.Standard.piCharacter_closedLongRay
assert_standard_axioms TopologyByExample.Cardinals.Standard.piCharacter_closedLongRay

-- long-circle
example : TopologyByExample.Cardinals.weight (OnePoint TopologyByExample.OpenLongRay) ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_longCircle
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_longCircle

example : TopologyByExample.Cardinals.piCharacter (OnePoint TopologyByExample.OpenLongRay) = (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.piCharacter_longCircle
assert_standard_axioms TopologyByExample.Cardinals.Standard.piCharacter_longCircle

-- altered-long-ray
example : TopologyByExample.Cardinals.weight TopologyByExample.AlteredLongRay ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_alteredLongRay
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_alteredLongRay

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.AlteredLongRay :=
  TopologyByExample.Cardinals.Standard.piCharacter_alteredLongRay
assert_standard_axioms TopologyByExample.Cardinals.Standard.piCharacter_alteredLongRay

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter TopologyByExample.AlteredLongRay :=
  TopologyByExample.Cardinals.Standard.pseudocharacter_alteredLongRay
assert_standard_axioms TopologyByExample.Cardinals.Standard.pseudocharacter_alteredLongRay

-- long-lexicographic-ray
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.cellularity TopologyByExample.LongLexicographicRay :=
  TopologyByExample.Cardinals.Standard.cellularity_longLex
assert_standard_axioms TopologyByExample.Cardinals.Standard.cellularity_longLex

example : TopologyByExample.Cardinals.lindelofDegree TopologyByExample.LongLexicographicRay ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.lindelofDegree_longLex
assert_standard_axioms TopologyByExample.Cardinals.Standard.lindelofDegree_longLex

-- long-lexicographic-product
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.cellularity TopologyByExample.LongLexicographicProduct :=
  TopologyByExample.Cardinals.Standard.cellularity_longLexProduct
assert_standard_axioms TopologyByExample.Cardinals.Standard.cellularity_longLexProduct

example : TopologyByExample.Cardinals.lindelofDegree TopologyByExample.LongLexicographicProduct ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.lindelofDegree_longLexProduct
assert_standard_axioms TopologyByExample.Cardinals.Standard.lindelofDegree_longLexProduct

example : TopologyByExample.Cardinals.character TopologyByExample.LongLexicographicProduct ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.character_longLexProduct
assert_standard_axioms TopologyByExample.Cardinals.Standard.character_longLexProduct

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.LongLexicographicProduct :=
  TopologyByExample.Cardinals.Standard.piCharacter_longLexProduct
assert_standard_axioms TopologyByExample.Cardinals.Standard.piCharacter_longLexProduct

-- two-left-ray-omega-one
example : Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.mk_twoLeftRays
assert_standard_axioms TopologyByExample.Cardinals.Standard.mk_twoLeftRays

-- reverse-nat-extension-omega-one
example : Cardinal.mk TopologyByExample.ReverseNatExtensionOmegaOne = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.mk_reverseNatOrdinal
assert_standard_axioms TopologyByExample.Cardinals.Standard.mk_reverseNatOrdinal

-- omega-one-plus-one-doubled-endpoint
example : TopologyByExample.Cardinals.weight TopologyByExample.OmegaOnePlusOneDoubledEndpoint ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_doubledEndpoint
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_doubledEndpoint

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.OmegaOnePlusOneDoubledEndpoint :=
  TopologyByExample.Cardinals.Standard.piCharacter_doubledEndpoint
assert_standard_axioms TopologyByExample.Cardinals.Standard.piCharacter_doubledEndpoint

-- two-omega-one-top-scott
example : Cardinal.mk TopologyByExample.TwoOmegaOneTopScottSpace = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.mk_twoScott
assert_standard_axioms TopologyByExample.Cardinals.Standard.mk_twoScott

example : TopologyByExample.Cardinals.weight TopologyByExample.TwoOmegaOneTopScottSpace ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_twoScott
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_twoScott

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.TwoOmegaOneTopScottSpace :=
  TopologyByExample.Cardinals.Standard.piCharacter_twoScott
assert_standard_axioms TopologyByExample.Cardinals.Standard.piCharacter_twoScott

-- omega-one-power
example : TopologyByExample.Cardinals.weight (ℕ → TopologyByExample.OmegaOne) ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_omegaOnePower
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_omegaOnePower

-- omega-one-plus-one
example : TopologyByExample.Cardinals.weight (OnePoint TopologyByExample.OmegaOne) ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_omegaOnePlusOne
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_omegaOnePlusOne

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter (OnePoint TopologyByExample.OmegaOne) :=
  TopologyByExample.Cardinals.Standard.piCharacter_omegaOnePlusOne
assert_standard_axioms TopologyByExample.Cardinals.Standard.piCharacter_omegaOnePlusOne

-- omega-one-times-successor
example : TopologyByExample.Cardinals.weight (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_omegaOne_times_successor
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_omegaOne_times_successor

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) :=
  TopologyByExample.Cardinals.Standard.piCharacter_omegaOne_times_successor
assert_standard_axioms TopologyByExample.Cardinals.Standard.piCharacter_omegaOne_times_successor

-- tychonoff-plank
example : TopologyByExample.Cardinals.weight (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_tychonoffPlank
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_tychonoffPlank

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
  TopologyByExample.Cardinals.Standard.piCharacter_tychonoffPlank
assert_standard_axioms TopologyByExample.Cardinals.Standard.piCharacter_tychonoffPlank

-- deleted-tychonoff-plank
example : TopologyByExample.Cardinals.weight TopologyByExample.DeletedTychonoffPlank ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_deletedTychonoffPlank
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_deletedTychonoffPlank

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.DeletedTychonoffPlank :=
  TopologyByExample.Cardinals.Standard.piCharacter_deletedTychonoffPlank
assert_standard_axioms TopologyByExample.Cardinals.Standard.piCharacter_deletedTychonoffPlank

-- deleted-ordinal-square
example : Cardinal.mk TopologyByExample.DeletedOrdinalSquare = (ℵ₁ : Cardinal) :=
  TopologyByExample.DeletedOrdinalSquare.cardinality
assert_standard_axioms TopologyByExample.DeletedOrdinalSquare.cardinality

example : TopologyByExample.Cardinals.weight TopologyByExample.DeletedOrdinalSquare ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_deletedOrdinalSquare
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_deletedOrdinalSquare

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.DeletedOrdinalSquare :=
  TopologyByExample.Cardinals.Standard.piCharacter_deletedOrdinalSquare
assert_standard_axioms TopologyByExample.Cardinals.Standard.piCharacter_deletedOrdinalSquare

-- alexandroff-plank
example : TopologyByExample.Cardinals.weight TopologyByExample.AlexandroffPlank ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_alexandroffPlank
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_alexandroffPlank

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.AlexandroffPlank :=
  TopologyByExample.Cardinals.Standard.piCharacter_alexandroffPlank
assert_standard_axioms TopologyByExample.Cardinals.Standard.piCharacter_alexandroffPlank

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter TopologyByExample.AlexandroffPlank :=
  TopologyByExample.Cardinals.Standard.pseudocharacter_alexandroffPlank
assert_standard_axioms TopologyByExample.Cardinals.Standard.pseudocharacter_alexandroffPlank

-- dieudonne-plank
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.cellularity (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
  TopologyByExample.Cardinals.Standard.cellularity_dieudonne
assert_standard_axioms TopologyByExample.Cardinals.Standard.cellularity_dieudonne

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
  TopologyByExample.Cardinals.Standard.pseudocharacter_dieudonne
assert_standard_axioms TopologyByExample.Cardinals.Standard.pseudocharacter_dieudonne

example : TopologyByExample.Cardinals.tightness (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.tightness_dieudonne
assert_standard_axioms TopologyByExample.Cardinals.Standard.tightness_dieudonne

example : TopologyByExample.Cardinals.piCharacter (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.piCharacter_dieudonne
assert_standard_axioms TopologyByExample.Cardinals.Standard.piCharacter_dieudonne

-- dieudonne-plank-aleph-one
example : TopologyByExample.Cardinals.weight TopologyByExample.DieudonnePlankCardinality.AlephOnePlank ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_dieudonneOne
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_dieudonneOne

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.DieudonnePlankCardinality.AlephOnePlank :=
  TopologyByExample.Cardinals.Standard.piCharacter_dieudonneOne
assert_standard_axioms TopologyByExample.Cardinals.Standard.piCharacter_dieudonneOne

-- deleted-dieudonne-plank
example : TopologyByExample.Cardinals.weight TopologyByExample.DeletedDieudonnePlank ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_deletedDieudonne
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_deletedDieudonne

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.DeletedDieudonnePlank :=
  TopologyByExample.Cardinals.Standard.piCharacter_deletedDieudonne
assert_standard_axioms TopologyByExample.Cardinals.Standard.piCharacter_deletedDieudonne

-- open-nat-tychonoff-plank
example : Cardinal.mk TopologyByExample.OpenNatTychonoffPlank = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.mk_openNatTychonoff
assert_standard_axioms TopologyByExample.Cardinals.Standard.mk_openNatTychonoff

example : TopologyByExample.Cardinals.weight TopologyByExample.OpenNatTychonoffPlank ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_openNatTychonoff
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_openNatTychonoff

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.OpenNatTychonoffPlank :=
  TopologyByExample.Cardinals.Standard.piCharacter_openNatTychonoff
assert_standard_axioms TopologyByExample.Cardinals.Standard.piCharacter_openNatTychonoff

-- cofinite-left-ray-omega-one
example : TopologyByExample.Cardinals.hereditaryDensity TopologyByExample.CofiniteLeftRayOmegaOne = (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.hereditaryDensity_cofiniteLeft
assert_standard_axioms TopologyByExample.Cardinals.Standard.hereditaryDensity_cofiniteLeft

-- cofinite-right-ray-omega-one-plus-one
example : TopologyByExample.Cardinals.weight TopologyByExample.CofiniteRightRayOmegaOnePlusOne ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_cofiniteRight
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_cofiniteRight

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  TopologyByExample.Cardinals.Standard.piCharacter_cofiniteRight
assert_standard_axioms TopologyByExample.Cardinals.Standard.piCharacter_cofiniteRight

-- omega-one-plus-one-plus-reverse-omega
example : TopologyByExample.Cardinals.weight TopologyByExample.OmegaOnePlusOnePlusReverseOmega ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_reverseOmega
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_reverseOmega

example : TopologyByExample.Cardinals.piCharacter TopologyByExample.OmegaOnePlusOnePlusReverseOmega = (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.piCharacter_reverseOmega
assert_standard_axioms TopologyByExample.Cardinals.Standard.piCharacter_reverseOmega

-- omega-one-tail-bernstein
example : TopologyByExample.Cardinals.weight TopologyByExample.OmegaOneTailBernstein ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_tail_secondCountable
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_tail_secondCountable

example : TopologyByExample.Cardinals.hereditaryDensity TopologyByExample.OmegaOneTailBernstein ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_secondCountable
assert_standard_axioms TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_secondCountable

-- omega-one-tail-bernstein-indiscrete
example : TopologyByExample.Cardinals.weight TopologyByExample.OmegaOneTailBernsteinIndiscrete ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_tail_secondCountable
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_tail_secondCountable

example : TopologyByExample.Cardinals.hereditaryDensity TopologyByExample.OmegaOneTailBernsteinIndiscrete ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_secondCountable
assert_standard_axioms TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_secondCountable

-- omega-one-tail-circle
example : TopologyByExample.Cardinals.weight TopologyByExample.OmegaOneTailCircle ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_tail_secondCountable
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_tail_secondCountable

example : TopologyByExample.Cardinals.hereditaryDensity TopologyByExample.OmegaOneTailCircle ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_secondCountable
assert_standard_axioms TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_secondCountable

-- omega-one-tail-circle-plus-point
example : TopologyByExample.Cardinals.weight TopologyByExample.OmegaOneTailCirclePlusPoint ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_tail_secondCountable
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_tail_secondCountable

example : TopologyByExample.Cardinals.hereditaryDensity TopologyByExample.OmegaOneTailCirclePlusPoint ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_secondCountable
assert_standard_axioms TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_secondCountable

-- omega-one-tail-comb
example : TopologyByExample.Cardinals.weight TopologyByExample.OmegaOneTailComb ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_tail_secondCountable
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_tail_secondCountable

example : TopologyByExample.Cardinals.hereditaryDensity TopologyByExample.OmegaOneTailComb ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_secondCountable
assert_standard_axioms TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_secondCountable

-- omega-one-tail-half-disc
example : TopologyByExample.Cardinals.lindelofDegree TopologyByExample.OmegaOneTailHalfDisc = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.lindelofDegree_tail
assert_standard_axioms TopologyByExample.Cardinals.Standard.lindelofDegree_tail

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.spread TopologyByExample.OmegaOneTailHalfDisc :=
  TopologyByExample.Cardinals.Standard.spread_tail_halfDisc
assert_standard_axioms TopologyByExample.Cardinals.Standard.spread_tail_halfDisc

-- omega-one-tail-half-disc-plus-point
example : TopologyByExample.Cardinals.lindelofDegree TopologyByExample.OmegaOneTailHalfDiscPlusPoint = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.lindelofDegree_tail
assert_standard_axioms TopologyByExample.Cardinals.Standard.lindelofDegree_tail

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.spread TopologyByExample.OmegaOneTailHalfDiscPlusPoint :=
  TopologyByExample.Cardinals.Standard.spread_tail_halfDiscPlusPoint
assert_standard_axioms TopologyByExample.Cardinals.Standard.spread_tail_halfDiscPlusPoint

-- omega-one-tail-hewitt-star-indiscrete-loop
example : TopologyByExample.Cardinals.lindelofDegree TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.lindelofDegree_tail
assert_standard_axioms TopologyByExample.Cardinals.Standard.lindelofDegree_tail

-- omega-one-tail-indiscrete-loop-circle
example : TopologyByExample.Cardinals.weight TopologyByExample.OmegaOneTailIndiscreteLoopCircle ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_tail_loop
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_tail_loop

example : TopologyByExample.Cardinals.hereditaryDensity TopologyByExample.OmegaOneTailIndiscreteLoopCircle ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_loop
assert_standard_axioms TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_loop

-- omega-one-tail-indiscrete-pair
example : Cardinal.mk TopologyByExample.OmegaOneTailIndiscretePair = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.mk_tail_countable
assert_standard_axioms TopologyByExample.Cardinals.Standard.mk_tail_countable

example : TopologyByExample.Cardinals.hereditaryDensity TopologyByExample.OmegaOneTailIndiscretePair ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_countable
assert_standard_axioms TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_countable

-- omega-one-tail-kirch
example : Cardinal.mk TopologyByExample.OmegaOneTailKirch = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.mk_tail_countable
assert_standard_axioms TopologyByExample.Cardinals.Standard.mk_tail_countable

example : TopologyByExample.Cardinals.hereditaryDensity TopologyByExample.OmegaOneTailKirch ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_countable
assert_standard_axioms TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_countable

-- omega-one-tail-kirch-indiscrete
example : Cardinal.mk TopologyByExample.OmegaOneTailKirchIndiscrete = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.mk_tail_countable
assert_standard_axioms TopologyByExample.Cardinals.Standard.mk_tail_countable

example : TopologyByExample.Cardinals.hereditaryDensity TopologyByExample.OmegaOneTailKirchIndiscrete ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_countable
assert_standard_axioms TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_countable

-- omega-one-tail-long-circle
example : TopologyByExample.Cardinals.weight TopologyByExample.OmegaOneTailLongCircle ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_tail_longCircle
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_tail_longCircle

example : TopologyByExample.Cardinals.piCharacter TopologyByExample.OmegaOneTailLongCircle ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.piCharacter_tail_longCircle
assert_standard_axioms TopologyByExample.Cardinals.Standard.piCharacter_tail_longCircle

-- omega-one-tail-novak
example : TopologyByExample.Cardinals.lindelofDegree TopologyByExample.OmegaOneTailNovak = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.lindelofDegree_tail
assert_standard_axioms TopologyByExample.Cardinals.Standard.lindelofDegree_tail

example : Cardinal.mk TopologyByExample.OmegaOneTailNovak = (2^𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.tailNovak_size
assert_standard_axioms TopologyByExample.Cardinals.Standard.tailNovak_size

example : TopologyByExample.Cardinals.weight TopologyByExample.OmegaOneTailNovak ≤ (𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.tailNovak_weight
assert_standard_axioms TopologyByExample.Cardinals.Standard.tailNovak_weight

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.spread TopologyByExample.OmegaOneTailNovak :=
  TopologyByExample.Cardinals.Standard.tailNovak_spread
assert_standard_axioms TopologyByExample.Cardinals.Standard.tailNovak_spread

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.tightness TopologyByExample.OmegaOneTailNovak :=
  TopologyByExample.Cardinals.Standard.tailNovak_tightness
assert_standard_axioms TopologyByExample.Cardinals.Standard.tailNovak_tightness

example : TopologyByExample.Cardinals.piCharacter TopologyByExample.OmegaOneTailNovak ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.tailNovak_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.tailNovak_piCharacter

-- omega-one-tail-novak-indiscrete
example : TopologyByExample.Cardinals.lindelofDegree TopologyByExample.OmegaOneTailNovakIndiscrete = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.lindelofDegree_tail
assert_standard_axioms TopologyByExample.Cardinals.Standard.lindelofDegree_tail

example : Cardinal.mk TopologyByExample.OmegaOneTailNovakIndiscrete = (2^𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.tailNovakIndiscrete_size
assert_standard_axioms TopologyByExample.Cardinals.Standard.tailNovakIndiscrete_size

example : TopologyByExample.Cardinals.weight TopologyByExample.OmegaOneTailNovakIndiscrete ≤ (𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.tailNovakIndiscrete_weight
assert_standard_axioms TopologyByExample.Cardinals.Standard.tailNovakIndiscrete_weight

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.spread TopologyByExample.OmegaOneTailNovakIndiscrete :=
  TopologyByExample.Cardinals.Standard.tailNovakIndiscrete_spread
assert_standard_axioms TopologyByExample.Cardinals.Standard.tailNovakIndiscrete_spread

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.tightness TopologyByExample.OmegaOneTailNovakIndiscrete :=
  TopologyByExample.Cardinals.Standard.tailNovakIndiscrete_tightness
assert_standard_axioms TopologyByExample.Cardinals.Standard.tailNovakIndiscrete_tightness

example : TopologyByExample.Cardinals.piCharacter TopologyByExample.OmegaOneTailNovakIndiscrete ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.tailNovakIndiscrete_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.tailNovakIndiscrete_piCharacter

-- omega-one-tail-omega-one
example : Cardinal.mk TopologyByExample.OmegaOneTailOmegaOne = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.mk_tail_omegaOne
assert_standard_axioms TopologyByExample.Cardinals.Standard.mk_tail_omegaOne

-- omega-one-tail-open-nat-hewitt-star
example : TopologyByExample.Cardinals.lindelofDegree TopologyByExample.OmegaOneTailOpenNatHewittStar = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.lindelofDegree_tail
assert_standard_axioms TopologyByExample.Cardinals.Standard.lindelofDegree_tail

-- omega-one-tail-poset-indiscrete
example : Cardinal.mk TopologyByExample.OmegaOneTailPosetIndiscrete = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.mk_tail_countable
assert_standard_axioms TopologyByExample.Cardinals.Standard.mk_tail_countable

example : TopologyByExample.Cardinals.hereditaryDensity TopologyByExample.OmegaOneTailPosetIndiscrete ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_countable
assert_standard_axioms TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_countable

-- omega-one-tail-rationals
example : Cardinal.mk TopologyByExample.OmegaOneTailRationals = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.mk_tail_countable
assert_standard_axioms TopologyByExample.Cardinals.Standard.mk_tail_countable

example : TopologyByExample.Cardinals.hereditaryDensity TopologyByExample.OmegaOneTailRationals ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_countable
assert_standard_axioms TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_countable

-- omega-one-tail-rationals-indiscrete
example : Cardinal.mk TopologyByExample.OmegaOneTailRationalsIndiscrete = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.mk_tail_countable
assert_standard_axioms TopologyByExample.Cardinals.Standard.mk_tail_countable

example : TopologyByExample.Cardinals.hereditaryDensity TopologyByExample.OmegaOneTailRationalsIndiscrete ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_countable
assert_standard_axioms TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_countable

-- omega-one-tail-sierpinski-circle
example : TopologyByExample.Cardinals.weight TopologyByExample.OmegaOneTailSierpinskiCircle ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_tail_sierpinskiCircle
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_tail_sierpinskiCircle

example : TopologyByExample.Cardinals.hereditaryDensity TopologyByExample.OmegaOneTailSierpinskiCircle ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_sierpinskiCircle
assert_standard_axioms TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_sierpinskiCircle

-- open-long-ray-upper
example : Cardinal.mk (Topology.WithUpperSet TopologyByExample.OpenLongRay) = (𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.mk_openLongRayUpper
assert_standard_axioms TopologyByExample.Cardinals.Standard.mk_openLongRayUpper

example : TopologyByExample.Cardinals.weight (Topology.WithUpperSet TopologyByExample.OpenLongRay) = (𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_openLongRayUpper
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_openLongRayUpper

example : TopologyByExample.Cardinals.hereditaryDensity (Topology.WithUpperSet TopologyByExample.OpenLongRay) ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.hereditaryDensity_openLongRayUpper
assert_standard_axioms TopologyByExample.Cardinals.Standard.hereditaryDensity_openLongRayUpper

example : TopologyByExample.Cardinals.hereditaryLindelof (Topology.WithUpperSet TopologyByExample.OpenLongRay) = (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.hereditaryLindelof_openLongRayUpper
assert_standard_axioms TopologyByExample.Cardinals.Standard.hereditaryLindelof_openLongRayUpper

example : TopologyByExample.Cardinals.networkWeight (Topology.WithUpperSet TopologyByExample.OpenLongRay) = (𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.networkWeight_openLongRayUpper
assert_standard_axioms TopologyByExample.Cardinals.Standard.networkWeight_openLongRayUpper

-- countable-wedge-omega-one-plus-one
example : Cardinal.mk TopologyByExample.CountableWedgeOmegaOne = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.mk_countableWedge
assert_standard_axioms TopologyByExample.Cardinals.Standard.mk_countableWedge

example : TopologyByExample.Cardinals.weight TopologyByExample.CountableWedgeOmegaOne ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_countableWedge
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_countableWedge

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.CountableWedgeOmegaOne :=
  TopologyByExample.Cardinals.Standard.piCharacter_countableWedge
assert_standard_axioms TopologyByExample.Cardinals.Standard.piCharacter_countableWedge

-- cohen-modified-plank
example : TopologyByExample.Cardinals.weight TopologyByExample.CohenModifiedPlank ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_cohen
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_cohen

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.CohenModifiedPlank :=
  TopologyByExample.Cardinals.Standard.piCharacter_cohen
assert_standard_axioms TopologyByExample.Cardinals.Standard.piCharacter_cohen

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter TopologyByExample.CohenModifiedPlank :=
  TopologyByExample.Cardinals.Standard.pseudocharacter_cohen
assert_standard_axioms TopologyByExample.Cardinals.Standard.pseudocharacter_cohen

example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.extent TopologyByExample.CohenModifiedPlank :=
  TopologyByExample.Cardinals.Standard.extent_cohen
assert_standard_axioms TopologyByExample.Cardinals.Standard.extent_cohen

-- fitzpatrick-zhou-cdh-non-polish-metric
example : Cardinal.mk TopologyByExample.OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.fitzpatrickZhou_size
assert_standard_axioms TopologyByExample.Cardinals.Standard.fitzpatrickZhou_size

-- scale-dcpo
example : Cardinal.mk TopologyByExample.ScaleDcpo = (TopologyByExample.CardinalCharacteristics.dominatingNumber : Cardinal) :=
  TopologyByExample.Cardinals.Standard.scaleDcpo_size
assert_standard_axioms TopologyByExample.Cardinals.Standard.scaleDcpo_size

-- rational-k-topology
example : Cardinal.mk TopologyByExample.RationalKTopology = (𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.mk_rationalK
assert_standard_axioms TopologyByExample.Cardinals.Standard.mk_rationalK

-- line-with-doubled-rationals
example : Cardinal.mk TopologyByExample.LineWithDoubledRationals = (𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.mk_doubledRationals
assert_standard_axioms TopologyByExample.Cardinals.Standard.mk_doubledRationals

-- smyth-powerdomain-rationals
example : Cardinal.mk (TopologyByExample.SmythPowerdomain ℚ) = (𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.mk_smythRat
assert_standard_axioms TopologyByExample.Cardinals.Standard.mk_smythRat

-- almost-disjoint-noetherian-nat
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.piWeight TopologyByExample.AlmostDisjointNoetherianNat :=
  TopologyByExample.Cardinals.Standard.almostDisjoint_piWeight
assert_standard_axioms TopologyByExample.Cardinals.Standard.almostDisjoint_piWeight

-- appert-space
example : TopologyByExample.Cardinals.character TopologyByExample.Appert = (TopologyByExample.Cardinals.Standard.densityZeroCof : Cardinal) :=
  TopologyByExample.Cardinals.Standard.appert_character
assert_standard_axioms TopologyByExample.Cardinals.Standard.appert_character

-- arens-space
example : TopologyByExample.Cardinals.character TopologyByExample.ArensSpace = (TopologyByExample.CardinalCharacteristics.dominatingNumber : Cardinal) :=
  TopologyByExample.Cardinals.Standard.arens_character
assert_standard_axioms TopologyByExample.Cardinals.Standard.arens_character

-- cofinite-point-countable-branch-space
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.weight (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) :=
  TopologyByExample.Cardinals.Standard.cofiniteBranch_weight
assert_standard_axioms TopologyByExample.Cardinals.Standard.cofiniteBranch_weight

example : TopologyByExample.Cardinals.piWeight (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) = (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.cofiniteBranch_piWeight
assert_standard_axioms TopologyByExample.Cardinals.Standard.cofiniteBranch_piWeight

-- cofinite-point-duplicate-countable-branch-space
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.weight (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  TopologyByExample.Cardinals.Standard.cofiniteDuplicateBranch_weight
assert_standard_axioms TopologyByExample.Cardinals.Standard.cofiniteDuplicateBranch_weight

example : TopologyByExample.Cardinals.piWeight (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) = (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.cofiniteDuplicateBranch_piWeight
assert_standard_axioms TopologyByExample.Cardinals.Standard.cofiniteDuplicateBranch_piWeight

-- countable-branch-space
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.weight TopologyByExample.CountableCoreExample.Point :=
  TopologyByExample.Cardinals.Standard.branch_weight
assert_standard_axioms TopologyByExample.Cardinals.Standard.branch_weight

example : TopologyByExample.Cardinals.piWeight TopologyByExample.CountableCoreExample.Point = (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.branch_piWeight
assert_standard_axioms TopologyByExample.Cardinals.Standard.branch_piWeight

-- duplicate-countable-branch-space
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.weight (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) :=
  TopologyByExample.Cardinals.Standard.duplicateBranch_weight
assert_standard_axioms TopologyByExample.Cardinals.Standard.duplicateBranch_weight

example : TopologyByExample.Cardinals.piWeight (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) = (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.duplicateBranch_piWeight
assert_standard_axioms TopologyByExample.Cardinals.Standard.duplicateBranch_piWeight

-- noetherian-mad
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.piWeight TopologyByExample.NoetherianMAD.Space :=
  TopologyByExample.Cardinals.Standard.noetherianMAD_piWeight
assert_standard_axioms TopologyByExample.Cardinals.Standard.noetherianMAD_piWeight

-- opc-column-limit-grid
example : TopologyByExample.Cardinals.character (OnePoint TopologyByExample.ColumnLimitGrid) = (TopologyByExample.CardinalCharacteristics.dominatingNumber : Cardinal) :=
  TopologyByExample.Cardinals.Standard.opc_column_character
assert_standard_axioms TopologyByExample.Cardinals.Standard.opc_column_character

-- opc-rationals
example : TopologyByExample.Cardinals.character (OnePoint ℚ) = (TopologyByExample.CardinalCharacteristics.dominatingNumber : Cardinal) :=
  TopologyByExample.Cardinals.Standard.opc_rationals_character
assert_standard_axioms TopologyByExample.Cardinals.Standard.opc_rationals_character

-- opc-rationals-square
example : TopologyByExample.Cardinals.character (OnePoint ℚ × OnePoint ℚ) = (TopologyByExample.CardinalCharacteristics.dominatingNumber : Cardinal) :=
  TopologyByExample.Cardinals.Standard.opc_rationals_square_character
assert_standard_axioms TopologyByExample.Cardinals.Standard.opc_rationals_square_character

-- sparse-gap-grid
example : TopologyByExample.Cardinals.character TopologyByExample.Spaces.SparseGapGrid.X ≤ (TopologyByExample.CardinalCharacteristics.dominatingNumber : Cardinal) :=
  TopologyByExample.Cardinals.Standard.sparse_character
assert_standard_axioms TopologyByExample.Cardinals.Standard.sparse_character

example : (TopologyByExample.CardinalCharacteristics.dominatingNumber : Cardinal) ≤ TopologyByExample.Cardinals.piWeight TopologyByExample.Spaces.SparseGapGrid.X :=
  TopologyByExample.Cardinals.Standard.sparse_piWeight
assert_standard_axioms TopologyByExample.Cardinals.Standard.sparse_piWeight

-- countable-power-real-cofinite-fan
example : (TopologyByExample.Cardinals.Standard.boundingStar : Cardinal) ≤ TopologyByExample.Cardinals.tightness (ℕ → TopologyByExample.CorePowerTransfers.RealCofiniteFan) :=
  TopologyByExample.Cardinals.Standard.FanProduct.tightness_power
assert_standard_axioms TopologyByExample.Cardinals.Standard.FanProduct.tightness_power

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.cellularity (ℕ → TopologyByExample.CorePowerTransfers.RealCofiniteFan) :=
  TopologyByExample.Cardinals.Standard.FanProduct.cellularity_power
assert_standard_axioms TopologyByExample.Cardinals.Standard.FanProduct.cellularity_power

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.extent (ℕ → TopologyByExample.CorePowerTransfers.RealCofiniteFan) :=
  TopologyByExample.Cardinals.Standard.FanProduct.extent_power
assert_standard_axioms TopologyByExample.Cardinals.Standard.FanProduct.extent_power

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter (ℕ → TopologyByExample.CorePowerTransfers.RealCofiniteFan) :=
  TopologyByExample.Cardinals.Standard.FanProduct.pseudocharacter_power
assert_standard_axioms TopologyByExample.Cardinals.Standard.FanProduct.pseudocharacter_power

example : (TopologyByExample.Cardinals.Standard.dominatingReal : Cardinal) ≤ TopologyByExample.Cardinals.character (ℕ → TopologyByExample.CorePowerTransfers.RealCofiniteFan) :=
  TopologyByExample.Cardinals.Standard.FanProduct.character_power
assert_standard_axioms TopologyByExample.Cardinals.Standard.FanProduct.character_power

example : TopologyByExample.Cardinals.piCharacter (ℕ → TopologyByExample.CorePowerTransfers.RealCofiniteFan) ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.FanProduct.piCharacter_power
assert_standard_axioms TopologyByExample.Cardinals.Standard.FanProduct.piCharacter_power

example : TopologyByExample.Cardinals.weight (ℕ → TopologyByExample.CorePowerTransfers.RealCofiniteFan) ≤ (TopologyByExample.Cardinals.Standard.dominatingReal : Cardinal) :=
  TopologyByExample.Cardinals.Standard.FanProduct.weight_power
assert_standard_axioms TopologyByExample.Cardinals.Standard.FanProduct.weight_power

-- sequential-fan-times-continuum-fan
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.cellularity (TopologyByExample.SequentialFan × TopologyByExample.CoreProductTransfers.ContinuumSequentialFan) :=
  TopologyByExample.Cardinals.Standard.FanProduct.cellularity_lower
assert_standard_axioms TopologyByExample.Cardinals.Standard.FanProduct.cellularity_lower

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.extent (TopologyByExample.SequentialFan × TopologyByExample.CoreProductTransfers.ContinuumSequentialFan) :=
  TopologyByExample.Cardinals.Standard.FanProduct.extent_lower
assert_standard_axioms TopologyByExample.Cardinals.Standard.FanProduct.extent_lower

example : TopologyByExample.Cardinals.character (TopologyByExample.SequentialFan × TopologyByExample.CoreProductTransfers.ContinuumSequentialFan) = (TopologyByExample.Cardinals.Standard.dominatingReal : Cardinal) :=
  TopologyByExample.Cardinals.Standard.FanProduct.character_eq
assert_standard_axioms TopologyByExample.Cardinals.Standard.FanProduct.character_eq

example : TopologyByExample.Cardinals.piCharacter (TopologyByExample.SequentialFan × TopologyByExample.CoreProductTransfers.ContinuumSequentialFan) ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.FanProduct.piCharacter_bound
assert_standard_axioms TopologyByExample.Cardinals.Standard.FanProduct.piCharacter_bound

example : TopologyByExample.Cardinals.pseudocharacter (TopologyByExample.SequentialFan × TopologyByExample.CoreProductTransfers.ContinuumSequentialFan) = (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.FanProduct.pseudocharacter_eq
assert_standard_axioms TopologyByExample.Cardinals.Standard.FanProduct.pseudocharacter_eq

example : TopologyByExample.Cardinals.tightness (TopologyByExample.SequentialFan × TopologyByExample.CoreProductTransfers.ContinuumSequentialFan) = (TopologyByExample.Cardinals.Standard.boundingStar : Cardinal) :=
  TopologyByExample.Cardinals.Standard.FanProduct.tightness_eq
assert_standard_axioms TopologyByExample.Cardinals.Standard.FanProduct.tightness_eq

-- fork-power
example : (ℵ₁ : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.ForkPower :=
  TopologyByExample.Cardinals.Standard.Fork.piCharacter_lower
assert_standard_axioms TopologyByExample.Cardinals.Standard.Fork.piCharacter_lower

example : TopologyByExample.Cardinals.weight TopologyByExample.ForkPower ≤ (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.Fork.weight_bound
assert_standard_axioms TopologyByExample.Cardinals.Standard.Fork.weight_bound

example : TopologyByExample.Cardinals.lindelofDegree TopologyByExample.ForkPower ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.Fork.lindelof
assert_standard_axioms TopologyByExample.Cardinals.Standard.Fork.lindelof

example : Cardinal.mk TopologyByExample.ForkPower = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.Fork.size_eq
assert_standard_axioms TopologyByExample.Cardinals.Standard.Fork.size_eq

-- vaughan-space
example : Cardinal.mk TopologyByExample.VaughanSpace = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.mk_vaughan
assert_standard_axioms TopologyByExample.Cardinals.Standard.mk_vaughan

-- ordinal-fan
example : Cardinal.mk TopologyByExample.OrdinalFan = (ℵ₁ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.mk_ordinalFan
assert_standard_axioms TopologyByExample.Cardinals.Standard.mk_ordinalFan

example : TopologyByExample.Cardinals.piCharacter TopologyByExample.OrdinalFan ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.piCharacter_ordinalFan
assert_standard_axioms TopologyByExample.Cardinals.Standard.piCharacter_ordinalFan

example : TopologyByExample.Cardinals.pseudocharacter TopologyByExample.OrdinalFan = (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.pseudocharacter_ordinalFan
assert_standard_axioms TopologyByExample.Cardinals.Standard.pseudocharacter_ordinalFan

example : TopologyByExample.Cardinals.weight TopologyByExample.OrdinalFan = (TopologyByExample.Cardinals.Standard.ordinalFanCof : Cardinal) :=
  TopologyByExample.Cardinals.Standard.weight_ordinalFan
assert_standard_axioms TopologyByExample.Cardinals.Standard.weight_ordinalFan

example : TopologyByExample.Cardinals.character TopologyByExample.OrdinalFan = (TopologyByExample.Cardinals.Standard.ordinalFanCof : Cardinal) :=
  TopologyByExample.Cardinals.Standard.character_ordinalFan
assert_standard_axioms TopologyByExample.Cardinals.Standard.character_ordinalFan

-- novak-space
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.spread TopologyByExample.NovakSpace.Carrier :=
  TopologyByExample.Cardinals.Standard.novak_spread
assert_standard_axioms TopologyByExample.Cardinals.Standard.novak_spread

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.tightness TopologyByExample.NovakSpace.Carrier :=
  TopologyByExample.Cardinals.Standard.novak_tightness
assert_standard_axioms TopologyByExample.Cardinals.Standard.novak_tightness

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter TopologyByExample.NovakSpace.Carrier :=
  TopologyByExample.Cardinals.Standard.novak_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.novak_pseudocharacter

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.lindelofDegree TopologyByExample.NovakSpace.Carrier :=
  TopologyByExample.Cardinals.Standard.novak_lindelofDegree
assert_standard_axioms TopologyByExample.Cardinals.Standard.novak_lindelofDegree

example : TopologyByExample.Cardinals.piWeight TopologyByExample.NovakSpace.Carrier ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.novak_piWeight
assert_standard_axioms TopologyByExample.Cardinals.Standard.novak_piWeight

-- double-novak
example : Cardinal.mk TopologyByExample.DoubleNovak.Space = (2^𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.doubleNovak_size
assert_standard_axioms TopologyByExample.Cardinals.Standard.doubleNovak_size

example : TopologyByExample.Cardinals.weight TopologyByExample.DoubleNovak.Space ≤ (𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.doubleNovak_weight
assert_standard_axioms TopologyByExample.Cardinals.Standard.doubleNovak_weight

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.spread TopologyByExample.DoubleNovak.Space :=
  TopologyByExample.Cardinals.Standard.doubleNovak_spread
assert_standard_axioms TopologyByExample.Cardinals.Standard.doubleNovak_spread

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.tightness TopologyByExample.DoubleNovak.Space :=
  TopologyByExample.Cardinals.Standard.doubleNovak_tightness
assert_standard_axioms TopologyByExample.Cardinals.Standard.doubleNovak_tightness

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter TopologyByExample.DoubleNovak.Space :=
  TopologyByExample.Cardinals.Standard.doubleNovak_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.doubleNovak_pseudocharacter

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.lindelofDegree TopologyByExample.DoubleNovak.Space :=
  TopologyByExample.Cardinals.Standard.doubleNovak_lindelofDegree
assert_standard_axioms TopologyByExample.Cardinals.Standard.doubleNovak_lindelofDegree

example : TopologyByExample.Cardinals.piWeight TopologyByExample.DoubleNovak.Space ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.doubleNovak_piWeight
assert_standard_axioms TopologyByExample.Cardinals.Standard.doubleNovak_piWeight

-- tight-novak
example : Cardinal.mk TopologyByExample.TightNovak.Space = (2^𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.tightNovak_size
assert_standard_axioms TopologyByExample.Cardinals.Standard.tightNovak_size

example : (2^𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.spread TopologyByExample.TightNovak.Space :=
  TopologyByExample.Cardinals.Standard.tightNovak_spread
assert_standard_axioms TopologyByExample.Cardinals.Standard.tightNovak_spread

example : (2^𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.lindelofDegree TopologyByExample.TightNovak.Space :=
  TopologyByExample.Cardinals.Standard.tightNovak_lindelofDegree
assert_standard_axioms TopologyByExample.Cardinals.Standard.tightNovak_lindelofDegree

example : TopologyByExample.Cardinals.piWeight TopologyByExample.TightNovak.Space ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.tightNovak_piWeight
assert_standard_axioms TopologyByExample.Cardinals.Standard.tightNovak_piWeight

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.character TopologyByExample.TightNovak.Space :=
  TopologyByExample.Cardinals.Standard.tightNovak_character
assert_standard_axioms TopologyByExample.Cardinals.Standard.tightNovak_character

example : TopologyByExample.Cardinals.pseudocharacter TopologyByExample.TightNovak.Space ≤ (𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.tightNovak_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.tightNovak_pseudocharacter

example : TopologyByExample.Cardinals.weight TopologyByExample.TightNovak.Space ≤ (2 ^ ((2 : Cardinal) ^ 𝔠) : Cardinal) :=
  TopologyByExample.Cardinals.Standard.tightNovak_weight
assert_standard_axioms TopologyByExample.Cardinals.Standard.tightNovak_weight

-- double-tight-novak
example : Cardinal.mk TopologyByExample.DoubleTightNovak.Space = (2^𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.doubleTightNovak_size
assert_standard_axioms TopologyByExample.Cardinals.Standard.doubleTightNovak_size

example : (2^𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.spread TopologyByExample.DoubleTightNovak.Space :=
  TopologyByExample.Cardinals.Standard.doubleTightNovak_spread
assert_standard_axioms TopologyByExample.Cardinals.Standard.doubleTightNovak_spread

example : (2^𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.lindelofDegree TopologyByExample.DoubleTightNovak.Space :=
  TopologyByExample.Cardinals.Standard.doubleTightNovak_lindelofDegree
assert_standard_axioms TopologyByExample.Cardinals.Standard.doubleTightNovak_lindelofDegree

example : TopologyByExample.Cardinals.piWeight TopologyByExample.DoubleTightNovak.Space ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.doubleTightNovak_piWeight
assert_standard_axioms TopologyByExample.Cardinals.Standard.doubleTightNovak_piWeight

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.character TopologyByExample.DoubleTightNovak.Space :=
  TopologyByExample.Cardinals.Standard.doubleTightNovak_character
assert_standard_axioms TopologyByExample.Cardinals.Standard.doubleTightNovak_character

example : TopologyByExample.Cardinals.pseudocharacter TopologyByExample.DoubleTightNovak.Space ≤ (𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.doubleTightNovak_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.doubleTightNovak_pseudocharacter

example : TopologyByExample.Cardinals.weight TopologyByExample.DoubleTightNovak.Space ≤ (2 ^ ((2 : Cardinal) ^ 𝔠) : Cardinal) :=
  TopologyByExample.Cardinals.Standard.doubleTightNovak_weight
assert_standard_axioms TopologyByExample.Cardinals.Standard.doubleTightNovak_weight

-- novak-cofinite-extension
example : Cardinal.mk TopologyByExample.Spaces.NovakCofiniteExtension.Space = (2^𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.novakCofinite_size
assert_standard_axioms TopologyByExample.Cardinals.Standard.novakCofinite_size

example : TopologyByExample.Cardinals.weight TopologyByExample.Spaces.NovakCofiniteExtension.Space ≤ (𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.novakCofinite_weight
assert_standard_axioms TopologyByExample.Cardinals.Standard.novakCofinite_weight

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.spread TopologyByExample.Spaces.NovakCofiniteExtension.Space :=
  TopologyByExample.Cardinals.Standard.novakCofinite_spread
assert_standard_axioms TopologyByExample.Cardinals.Standard.novakCofinite_spread

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.tightness TopologyByExample.Spaces.NovakCofiniteExtension.Space :=
  TopologyByExample.Cardinals.Standard.novakCofinite_tightness
assert_standard_axioms TopologyByExample.Cardinals.Standard.novakCofinite_tightness

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter TopologyByExample.Spaces.NovakCofiniteExtension.Space :=
  TopologyByExample.Cardinals.Standard.novakCofinite_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.novakCofinite_pseudocharacter

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.lindelofDegree TopologyByExample.Spaces.NovakCofiniteExtension.Space :=
  TopologyByExample.Cardinals.Standard.novakCofinite_lindelofDegree
assert_standard_axioms TopologyByExample.Cardinals.Standard.novakCofinite_lindelofDegree

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter TopologyByExample.Spaces.NovakCofiniteExtension.Space :=
  TopologyByExample.Cardinals.Standard.novakCofinite_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.novakCofinite_piCharacter

-- novak-cofinite-extension-square
example : Cardinal.mk (TopologyByExample.Spaces.NovakCofiniteExtension.Space × TopologyByExample.Spaces.NovakCofiniteExtension.Space) = (2^𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.novakCofiniteSquare_size
assert_standard_axioms TopologyByExample.Cardinals.Standard.novakCofiniteSquare_size

example : TopologyByExample.Cardinals.weight (TopologyByExample.Spaces.NovakCofiniteExtension.Space × TopologyByExample.Spaces.NovakCofiniteExtension.Space) ≤ (𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.novakCofiniteSquare_weight
assert_standard_axioms TopologyByExample.Cardinals.Standard.novakCofiniteSquare_weight

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.spread (TopologyByExample.Spaces.NovakCofiniteExtension.Space × TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
  TopologyByExample.Cardinals.Standard.novakCofiniteSquare_spread
assert_standard_axioms TopologyByExample.Cardinals.Standard.novakCofiniteSquare_spread

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.tightness (TopologyByExample.Spaces.NovakCofiniteExtension.Space × TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
  TopologyByExample.Cardinals.Standard.novakCofiniteSquare_tightness
assert_standard_axioms TopologyByExample.Cardinals.Standard.novakCofiniteSquare_tightness

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter (TopologyByExample.Spaces.NovakCofiniteExtension.Space × TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
  TopologyByExample.Cardinals.Standard.novakCofiniteSquare_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.novakCofiniteSquare_pseudocharacter

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.lindelofDegree (TopologyByExample.Spaces.NovakCofiniteExtension.Space × TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
  TopologyByExample.Cardinals.Standard.novakCofiniteSquare_lindelofDegree
assert_standard_axioms TopologyByExample.Cardinals.Standard.novakCofiniteSquare_lindelofDegree

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter (TopologyByExample.Spaces.NovakCofiniteExtension.Space × TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
  TopologyByExample.Cardinals.Standard.novakCofiniteSquare_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.novakCofiniteSquare_piCharacter

-- countable-power-novak-cofinite-extension
example : Cardinal.mk (ℕ → TopologyByExample.Spaces.NovakCofiniteExtension.Space) = (2^𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.novakCofinitePower_size
assert_standard_axioms TopologyByExample.Cardinals.Standard.novakCofinitePower_size

example : TopologyByExample.Cardinals.weight (ℕ → TopologyByExample.Spaces.NovakCofiniteExtension.Space) ≤ (𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.novakCofinitePower_weight
assert_standard_axioms TopologyByExample.Cardinals.Standard.novakCofinitePower_weight

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.spread (ℕ → TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
  TopologyByExample.Cardinals.Standard.novakCofinitePower_spread
assert_standard_axioms TopologyByExample.Cardinals.Standard.novakCofinitePower_spread

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.tightness (ℕ → TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
  TopologyByExample.Cardinals.Standard.novakCofinitePower_tightness
assert_standard_axioms TopologyByExample.Cardinals.Standard.novakCofinitePower_tightness

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter (ℕ → TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
  TopologyByExample.Cardinals.Standard.novakCofinitePower_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.novakCofinitePower_pseudocharacter

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.lindelofDegree (ℕ → TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
  TopologyByExample.Cardinals.Standard.novakCofinitePower_lindelofDegree
assert_standard_axioms TopologyByExample.Cardinals.Standard.novakCofinitePower_lindelofDegree

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.piCharacter (ℕ → TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
  TopologyByExample.Cardinals.Standard.novakCofinitePower_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.novakCofinitePower_piCharacter

-- novak-space-square
example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.spread (TopologyByExample.NovakSpace.Carrier × TopologyByExample.NovakSpace.Carrier) :=
  TopologyByExample.Cardinals.Standard.novakSquare_spread
assert_standard_axioms TopologyByExample.Cardinals.Standard.novakSquare_spread

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.tightness (TopologyByExample.NovakSpace.Carrier × TopologyByExample.NovakSpace.Carrier) :=
  TopologyByExample.Cardinals.Standard.novakSquare_tightness
assert_standard_axioms TopologyByExample.Cardinals.Standard.novakSquare_tightness

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter (TopologyByExample.NovakSpace.Carrier × TopologyByExample.NovakSpace.Carrier) :=
  TopologyByExample.Cardinals.Standard.novakSquare_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.novakSquare_pseudocharacter

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.lindelofDegree (TopologyByExample.NovakSpace.Carrier × TopologyByExample.NovakSpace.Carrier) :=
  TopologyByExample.Cardinals.Standard.novakSquare_lindelofDegree
assert_standard_axioms TopologyByExample.Cardinals.Standard.novakSquare_lindelofDegree

example : TopologyByExample.Cardinals.piCharacter (TopologyByExample.NovakSpace.Carrier × TopologyByExample.NovakSpace.Carrier) ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.novakSquare_piCharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.novakSquare_piCharacter

-- countable-power-novak-space
example : Cardinal.mk (ℕ → TopologyByExample.NovakSpace.Carrier) = (2^𝔠 : Cardinal) :=
  TopologyByExample.Cardinals.Standard.novakPower_size
assert_standard_axioms TopologyByExample.Cardinals.Standard.novakPower_size

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.spread (ℕ → TopologyByExample.NovakSpace.Carrier) :=
  TopologyByExample.Cardinals.Standard.novakPower_spread
assert_standard_axioms TopologyByExample.Cardinals.Standard.novakPower_spread

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.tightness (ℕ → TopologyByExample.NovakSpace.Carrier) :=
  TopologyByExample.Cardinals.Standard.novakPower_tightness
assert_standard_axioms TopologyByExample.Cardinals.Standard.novakPower_tightness

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.pseudocharacter (ℕ → TopologyByExample.NovakSpace.Carrier) :=
  TopologyByExample.Cardinals.Standard.novakPower_pseudocharacter
assert_standard_axioms TopologyByExample.Cardinals.Standard.novakPower_pseudocharacter

example : (𝔠 : Cardinal) ≤ TopologyByExample.Cardinals.lindelofDegree (ℕ → TopologyByExample.NovakSpace.Carrier) :=
  TopologyByExample.Cardinals.Standard.novakPower_lindelofDegree
assert_standard_axioms TopologyByExample.Cardinals.Standard.novakPower_lindelofDegree

example : TopologyByExample.Cardinals.piWeight (ℕ → TopologyByExample.NovakSpace.Carrier) ≤ (ℵ₀ : Cardinal) :=
  TopologyByExample.Cardinals.Standard.novakPower_piWeight
assert_standard_axioms TopologyByExample.Cardinals.Standard.novakPower_piWeight

-- four-point-discrete
example : Cardinal.mk TopologyByExample.SmallPropertySetWitnesses.FourPointDiscrete = (4 : Cardinal) :=
  TopologyByExample.Cardinals.Unfloored.Examples.fourPointDiscrete_size
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fourPointDiscrete_size

-- indiscrete-four
example : Cardinal.mk (WithTopology (Fin 4) ⊤) = (4 : Cardinal) :=
  TopologyByExample.Cardinals.Unfloored.Examples.indiscreteFour_size
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.indiscreteFour_size

-- four-point-y-poset
example : Cardinal.mk TopologyByExample.FourPointYPoset = (4 : Cardinal) :=
  TopologyByExample.Cardinals.Unfloored.Examples.fourPointYPoset_size
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fourPointYPoset_size

-- four-point-chain
example : Cardinal.mk TopologyByExample.FourPointChain = (4 : Cardinal) :=
  TopologyByExample.Cardinals.Unfloored.Examples.fourPointChain_size
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fourPointChain_size

-- four-point-asymmetric-fork
example : Cardinal.mk TopologyByExample.FourPointAsymmetricFork = (4 : Cardinal) :=
  TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricFork_size
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricFork_size

-- five-point-rooted-tree
example : Cardinal.mk TopologyByExample.FivePointRootedTree = (5 : Cardinal) :=
  TopologyByExample.Cardinals.Unfloored.Examples.fivePointRootedTree_size
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fivePointRootedTree_size

-- five-point-diamond-with-leaf
example : Cardinal.mk TopologyByExample.FivePointDiamondWithLeaf = (5 : Cardinal) :=
  TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeaf_size
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeaf_size

-- five-point-fence
example : Cardinal.mk TopologyByExample.FivePointFence = (5 : Cardinal) :=
  TopologyByExample.Cardinals.Unfloored.Examples.fivePointFence_size
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fivePointFence_size

-- pointed-five-point-fence
example : Cardinal.mk TopologyByExample.PointedFivePointFence = (6 : Cardinal) :=
  TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFence_size
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFence_size

-- pseudocircle-plus-point
example : Cardinal.mk (TopologyByExample.Pseudocircle ⊕ Unit) = (5 : Cardinal) :=
  TopologyByExample.Cardinals.Unfloored.Examples.pseudocirclePlusPoint_size
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.pseudocirclePlusPoint_size

-- four-point-asymmetric-fork-plus-point
example : Cardinal.mk (TopologyByExample.FourPointAsymmetricFork ⊕ Unit) = (5 : Cardinal) :=
  TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkPlusPoint_size
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkPlusPoint_size

-- excluded-point-countable-plus-point
example : Cardinal.mk (TopologyByExample.OpenExtension Bool ⊕ Unit) = (4 : Cardinal) :=
  TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountablePlusPoint_size
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountablePlusPoint_size

-- pointed-five-point-fence-plus-point
example : Cardinal.mk (TopologyByExample.PointedFivePointFence ⊕ Unit) = (7 : Cardinal) :=
  TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFencePlusPoint_size
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFencePlusPoint_size

-- five-point-fence-plus-point
example : Cardinal.mk (TopologyByExample.FivePointFence ⊕ Unit) = (6 : Cardinal) :=
  TopologyByExample.Cardinals.Unfloored.Examples.fivePointFencePlusPoint_size
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fivePointFencePlusPoint_size

-- particular-point-finite-plus-point
example : Cardinal.mk (TopologyByExample.ClosedExtension Bool ⊕ Unit) = (4 : Cardinal) :=
  TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinitePlusPoint_size
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinitePlusPoint_size

-- sierpinski-square-plus-point
example : Cardinal.mk ((Prop × Prop) ⊕ Unit) = (5 : Cardinal) :=
  TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquarePlusPoint_size
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquarePlusPoint_size

-- five-point-diamond-with-leaf-plus-point
example : Cardinal.mk (TopologyByExample.FivePointDiamondWithLeaf ⊕ Unit) = (6 : Cardinal) :=
  TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafPlusPoint_size
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafPlusPoint_size

-- sierpinski-space-plus-indiscrete-pair
example : Cardinal.mk (Prop ⊕ WithTopology Bool ⊤) = (4 : Cardinal) :=
  TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSpacePlusIndiscretePair_size
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSpacePlusIndiscretePair_size

-- four-point-asymmetric-fork-plus-indiscrete-pair
example : Cardinal.mk (TopologyByExample.FourPointAsymmetricFork ⊕ WithTopology Bool ⊤) = (6 : Cardinal) :=
  TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkPlusIndiscretePair_size
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkPlusIndiscretePair_size

-- five-point-diamond-with-leaf-plus-indiscrete-pair
example : Cardinal.mk (TopologyByExample.FivePointDiamondWithLeaf ⊕ WithTopology Bool ⊤) = (7 : Cardinal) :=
  TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafPlusIndiscretePair_size
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafPlusIndiscretePair_size

-- sierpinski-square-plus-indiscrete-pair
example : Cardinal.mk ((Prop × Prop) ⊕ WithTopology Bool ⊤) = (6 : Cardinal) :=
  TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquarePlusIndiscretePair_size
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquarePlusIndiscretePair_size

-- particular-point-finite-plus-indiscrete-pair
example : Cardinal.mk (TopologyByExample.ClosedExtension Bool ⊕ WithTopology Bool ⊤) = (5 : Cardinal) :=
  TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinitePlusIndiscretePair_size
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinitePlusIndiscretePair_size

-- pseudocircle-plus-indiscrete-pair
example : Cardinal.mk (TopologyByExample.Pseudocircle ⊕ WithTopology Bool ⊤) = (6 : Cardinal) :=
  TopologyByExample.Cardinals.Unfloored.Examples.pseudocirclePlusIndiscretePair_size
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.pseudocirclePlusIndiscretePair_size

-- five-point-fence-plus-indiscrete-pair
example : Cardinal.mk (TopologyByExample.FivePointFence ⊕ WithTopology Bool ⊤) = (7 : Cardinal) :=
  TopologyByExample.Cardinals.Unfloored.Examples.fivePointFencePlusIndiscretePair_size
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fivePointFencePlusIndiscretePair_size

-- pointed-five-point-fence-plus-indiscrete-pair
example : Cardinal.mk (TopologyByExample.PointedFivePointFence ⊕ WithTopology Bool ⊤) = (8 : Cardinal) :=
  TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFencePlusIndiscretePair_size
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFencePlusIndiscretePair_size

-- excluded-point-countable-plus-indiscrete-pair
example : Cardinal.mk (TopologyByExample.OpenExtension Bool ⊕ WithTopology Bool ⊤) = (5 : Cardinal) :=
  TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountablePlusIndiscretePair_size
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountablePlusIndiscretePair_size

-- five-point-fence-times-indiscrete-pair
example : Cardinal.mk (TopologyByExample.FivePointFence × WithTopology Bool ⊤) = (10 : Cardinal) :=
  TopologyByExample.Cardinals.Unfloored.Examples.fivePointFenceTimesIndiscretePair_size
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fivePointFenceTimesIndiscretePair_size

-- pseudocircle-times-indiscrete-pair
example : Cardinal.mk (TopologyByExample.Pseudocircle × WithTopology Bool ⊤) = (8 : Cardinal) :=
  TopologyByExample.Cardinals.Unfloored.Examples.pseudocircleTimesIndiscretePair_size
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.pseudocircleTimesIndiscretePair_size

-- four-point-y-poset-times-indiscrete-pair
example : Cardinal.mk (TopologyByExample.FourPointYPoset × WithTopology Bool ⊤) = (8 : Cardinal) :=
  TopologyByExample.Cardinals.Unfloored.Examples.fourPointYPosetTimesIndiscretePair_size
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fourPointYPosetTimesIndiscretePair_size

-- sierpinski-square-times-indiscrete-pair
example : Cardinal.mk ((Prop × Prop) × WithTopology Bool ⊤) = (8 : Cardinal) :=
  TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquareTimesIndiscretePair_size
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquareTimesIndiscretePair_size

-- five-point-diamond-with-leaf-times-indiscrete-pair
example : Cardinal.mk (TopologyByExample.FivePointDiamondWithLeaf × WithTopology Bool ⊤) = (10 : Cardinal) :=
  TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafTimesIndiscretePair_size
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafTimesIndiscretePair_size

-- four-point-asymmetric-fork-times-indiscrete-pair
example : Cardinal.mk (TopologyByExample.FourPointAsymmetricFork × WithTopology Bool ⊤) = (8 : Cardinal) :=
  TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkTimesIndiscretePair_size
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkTimesIndiscretePair_size

-- five-point-rooted-tree-times-indiscrete-pair
example : Cardinal.mk (TopologyByExample.FivePointRootedTree × WithTopology Bool ⊤) = (10 : Cardinal) :=
  TopologyByExample.Cardinals.Unfloored.Examples.fivePointRootedTreeTimesIndiscretePair_size
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fivePointRootedTreeTimesIndiscretePair_size

-- pointed-five-point-fence-times-indiscrete-pair
example : Cardinal.mk (TopologyByExample.PointedFivePointFence × WithTopology Bool ⊤) = (12 : Cardinal) :=
  TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFenceTimesIndiscretePair_size
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFenceTimesIndiscretePair_size

-- discrete-three, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.discreteThree
example : TopologyByExample.Cardinals.Unfloored.Profile (Fin 3) 3 3 3 3 3 3 := TopologyByExample.Cardinals.Unfloored.Examples.discreteThree
example : Cardinal.mk (Fin 3) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.discreteThree.size
example : TopologyByExample.Cardinals.Unfloored.weight (Fin 3) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.discreteThree.weight
example : TopologyByExample.Cardinals.Unfloored.density (Fin 3) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.discreteThree.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (Fin 3) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.discreteThree.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (Fin 3) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.discreteThree.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (Fin 3) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.discreteThree.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (Fin 3) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.discreteThree.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (Fin 3) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.discreteThree.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (Fin 3) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.discreteThree.piCharacter
example : TopologyByExample.Cardinals.Unfloored.pseudocharacter (Fin 3) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.discreteThree.pseudocharacter (by infer_instance)
example : TopologyByExample.Cardinals.Unfloored.tightness (Fin 3) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.discreteThree.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (Fin 3) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.discreteThree.spread
example : TopologyByExample.Cardinals.Unfloored.extent (Fin 3) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.discreteThree.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (Fin 3) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.discreteThree.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (Fin 3) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.discreteThree.hereditaryLindelof

-- empty-space, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.emptySpace
example : TopologyByExample.Cardinals.Unfloored.Profile Empty 0 0 0 0 0 0 := TopologyByExample.Cardinals.Unfloored.Examples.emptySpace
example : Cardinal.mk Empty = (0 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.emptySpace.size
example : TopologyByExample.Cardinals.Unfloored.weight Empty = (0 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.emptySpace.weight
example : TopologyByExample.Cardinals.Unfloored.density Empty = (0 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.emptySpace.density
example : TopologyByExample.Cardinals.Unfloored.cellularity Empty = (0 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.emptySpace.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree Empty = (0 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.emptySpace.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character Empty = (0 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.emptySpace.character
example : TopologyByExample.Cardinals.Unfloored.piWeight Empty = (0 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.emptySpace.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight Empty = (0 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.emptySpace.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter Empty = (0 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.emptySpace.piCharacter
example : TopologyByExample.Cardinals.Unfloored.pseudocharacter Empty = (0 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.emptySpace.pseudocharacter (by infer_instance)
example : TopologyByExample.Cardinals.Unfloored.tightness Empty = (0 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.emptySpace.tightness
example : TopologyByExample.Cardinals.Unfloored.spread Empty = (0 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.emptySpace.spread
example : TopologyByExample.Cardinals.Unfloored.extent Empty = (0 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.emptySpace.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity Empty = (0 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.emptySpace.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof Empty = (0 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.emptySpace.hereditaryLindelof

-- excluded-point-countable, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountable
example : TopologyByExample.Cardinals.Unfloored.Profile (TopologyByExample.OpenExtension Bool) 3 3 2 1 2 1 := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountable
example : Cardinal.mk (TopologyByExample.OpenExtension Bool) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountable.size
example : TopologyByExample.Cardinals.Unfloored.weight (TopologyByExample.OpenExtension Bool) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountable.weight
example : TopologyByExample.Cardinals.Unfloored.density (TopologyByExample.OpenExtension Bool) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountable.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (TopologyByExample.OpenExtension Bool) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountable.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (TopologyByExample.OpenExtension Bool) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountable.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (TopologyByExample.OpenExtension Bool) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountable.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (TopologyByExample.OpenExtension Bool) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountable.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (TopologyByExample.OpenExtension Bool) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountable.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (TopologyByExample.OpenExtension Bool) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountable.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (TopologyByExample.OpenExtension Bool) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountable.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (TopologyByExample.OpenExtension Bool) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountable.spread
example : TopologyByExample.Cardinals.Unfloored.extent (TopologyByExample.OpenExtension Bool) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountable.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (TopologyByExample.OpenExtension Bool) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountable.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (TopologyByExample.OpenExtension Bool) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountable.hereditaryLindelof

-- excluded-point-countable-plus-indiscrete-pair, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountablePlusIndiscretePair
example : TopologyByExample.Cardinals.Unfloored.Profile (TopologyByExample.OpenExtension Bool ⊕ WithTopology Bool ⊤) 5 4 3 2 3 1 := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountablePlusIndiscretePair
example : Cardinal.mk (TopologyByExample.OpenExtension Bool ⊕ WithTopology Bool ⊤) = (5 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountablePlusIndiscretePair.size
example : TopologyByExample.Cardinals.Unfloored.weight (TopologyByExample.OpenExtension Bool ⊕ WithTopology Bool ⊤) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountablePlusIndiscretePair.weight
example : TopologyByExample.Cardinals.Unfloored.density (TopologyByExample.OpenExtension Bool ⊕ WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountablePlusIndiscretePair.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (TopologyByExample.OpenExtension Bool ⊕ WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountablePlusIndiscretePair.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (TopologyByExample.OpenExtension Bool ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountablePlusIndiscretePair.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (TopologyByExample.OpenExtension Bool ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountablePlusIndiscretePair.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (TopologyByExample.OpenExtension Bool ⊕ WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountablePlusIndiscretePair.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (TopologyByExample.OpenExtension Bool ⊕ WithTopology Bool ⊤) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountablePlusIndiscretePair.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (TopologyByExample.OpenExtension Bool ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountablePlusIndiscretePair.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (TopologyByExample.OpenExtension Bool ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountablePlusIndiscretePair.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (TopologyByExample.OpenExtension Bool ⊕ WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountablePlusIndiscretePair.spread
example : TopologyByExample.Cardinals.Unfloored.extent (TopologyByExample.OpenExtension Bool ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountablePlusIndiscretePair.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (TopologyByExample.OpenExtension Bool ⊕ WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountablePlusIndiscretePair.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (TopologyByExample.OpenExtension Bool ⊕ WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountablePlusIndiscretePair.hereditaryLindelof

-- excluded-point-countable-plus-point, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountablePlusPoint
example : TopologyByExample.Cardinals.Unfloored.Profile (TopologyByExample.OpenExtension Bool ⊕ Unit) 4 4 3 2 3 2 := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountablePlusPoint
example : Cardinal.mk (TopologyByExample.OpenExtension Bool ⊕ Unit) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountablePlusPoint.size
example : TopologyByExample.Cardinals.Unfloored.weight (TopologyByExample.OpenExtension Bool ⊕ Unit) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountablePlusPoint.weight
example : TopologyByExample.Cardinals.Unfloored.density (TopologyByExample.OpenExtension Bool ⊕ Unit) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountablePlusPoint.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (TopologyByExample.OpenExtension Bool ⊕ Unit) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountablePlusPoint.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (TopologyByExample.OpenExtension Bool ⊕ Unit) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountablePlusPoint.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (TopologyByExample.OpenExtension Bool ⊕ Unit) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountablePlusPoint.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (TopologyByExample.OpenExtension Bool ⊕ Unit) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountablePlusPoint.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (TopologyByExample.OpenExtension Bool ⊕ Unit) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountablePlusPoint.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (TopologyByExample.OpenExtension Bool ⊕ Unit) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountablePlusPoint.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (TopologyByExample.OpenExtension Bool ⊕ Unit) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountablePlusPoint.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (TopologyByExample.OpenExtension Bool ⊕ Unit) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountablePlusPoint.spread
example : TopologyByExample.Cardinals.Unfloored.extent (TopologyByExample.OpenExtension Bool ⊕ Unit) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountablePlusPoint.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (TopologyByExample.OpenExtension Bool ⊕ Unit) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountablePlusPoint.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (TopologyByExample.OpenExtension Bool ⊕ Unit) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.excludedPointCountablePlusPoint.hereditaryLindelof

-- finite-discrete, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.finiteDiscrete
example : TopologyByExample.Cardinals.Unfloored.Profile Bool 2 2 2 2 2 2 := TopologyByExample.Cardinals.Unfloored.Examples.finiteDiscrete
example : Cardinal.mk Bool = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.finiteDiscrete.size
example : TopologyByExample.Cardinals.Unfloored.weight Bool = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.finiteDiscrete.weight
example : TopologyByExample.Cardinals.Unfloored.density Bool = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.finiteDiscrete.density
example : TopologyByExample.Cardinals.Unfloored.cellularity Bool = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.finiteDiscrete.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree Bool = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.finiteDiscrete.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character Bool = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.finiteDiscrete.character
example : TopologyByExample.Cardinals.Unfloored.piWeight Bool = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.finiteDiscrete.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight Bool = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.finiteDiscrete.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter Bool = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.finiteDiscrete.piCharacter
example : TopologyByExample.Cardinals.Unfloored.pseudocharacter Bool = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.finiteDiscrete.pseudocharacter (by infer_instance)
example : TopologyByExample.Cardinals.Unfloored.tightness Bool = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.finiteDiscrete.tightness
example : TopologyByExample.Cardinals.Unfloored.spread Bool = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.finiteDiscrete.spread
example : TopologyByExample.Cardinals.Unfloored.extent Bool = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.finiteDiscrete.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity Bool = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.finiteDiscrete.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof Bool = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.finiteDiscrete.hereditaryLindelof

-- finite-presentation-22851dff, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.finitePresentation22851dff
example : TopologyByExample.Cardinals.Unfloored.Profile TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpaceCode.Space 93 93 6 42 45 42 := TopologyByExample.Cardinals.Unfloored.Examples.finitePresentation22851dff
example : Cardinal.mk TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpaceCode.Space = (93 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.finitePresentation22851dff.size
example : TopologyByExample.Cardinals.Unfloored.weight TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpaceCode.Space = (93 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.finitePresentation22851dff.weight
example : TopologyByExample.Cardinals.Unfloored.density TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpaceCode.Space = (6 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.finitePresentation22851dff.density
example : TopologyByExample.Cardinals.Unfloored.cellularity TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpaceCode.Space = (6 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.finitePresentation22851dff.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpaceCode.Space = (42 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.finitePresentation22851dff.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpaceCode.Space = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.finitePresentation22851dff.character
example : TopologyByExample.Cardinals.Unfloored.piWeight TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpaceCode.Space = (6 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.finitePresentation22851dff.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpaceCode.Space = (93 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.finitePresentation22851dff.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpaceCode.Space = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.finitePresentation22851dff.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpaceCode.Space = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.finitePresentation22851dff.tightness
example : TopologyByExample.Cardinals.Unfloored.spread TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpaceCode.Space = (45 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.finitePresentation22851dff.spread
example : TopologyByExample.Cardinals.Unfloored.extent TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpaceCode.Space = (42 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.finitePresentation22851dff.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpaceCode.Space = (45 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.finitePresentation22851dff.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpaceCode.Space = (45 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.finitePresentation22851dff.hereditaryLindelof

-- five-point-diamond-with-leaf, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeaf
example : TopologyByExample.Cardinals.Unfloored.Profile TopologyByExample.FivePointDiamondWithLeaf 5 5 2 1 3 1 := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeaf
example : Cardinal.mk TopologyByExample.FivePointDiamondWithLeaf = (5 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeaf.size
example : TopologyByExample.Cardinals.Unfloored.weight TopologyByExample.FivePointDiamondWithLeaf = (5 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeaf.weight
example : TopologyByExample.Cardinals.Unfloored.density TopologyByExample.FivePointDiamondWithLeaf = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeaf.density
example : TopologyByExample.Cardinals.Unfloored.cellularity TopologyByExample.FivePointDiamondWithLeaf = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeaf.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree TopologyByExample.FivePointDiamondWithLeaf = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeaf.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character TopologyByExample.FivePointDiamondWithLeaf = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeaf.character
example : TopologyByExample.Cardinals.Unfloored.piWeight TopologyByExample.FivePointDiamondWithLeaf = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeaf.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight TopologyByExample.FivePointDiamondWithLeaf = (5 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeaf.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter TopologyByExample.FivePointDiamondWithLeaf = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeaf.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness TopologyByExample.FivePointDiamondWithLeaf = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeaf.tightness
example : TopologyByExample.Cardinals.Unfloored.spread TopologyByExample.FivePointDiamondWithLeaf = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeaf.spread
example : TopologyByExample.Cardinals.Unfloored.extent TopologyByExample.FivePointDiamondWithLeaf = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeaf.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity TopologyByExample.FivePointDiamondWithLeaf = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeaf.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof TopologyByExample.FivePointDiamondWithLeaf = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeaf.hereditaryLindelof

-- five-point-diamond-with-leaf-plus-indiscrete-pair, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafPlusIndiscretePair
example : TopologyByExample.Cardinals.Unfloored.Profile (TopologyByExample.FivePointDiamondWithLeaf ⊕ WithTopology Bool ⊤) 7 6 3 2 4 1 := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafPlusIndiscretePair
example : Cardinal.mk (TopologyByExample.FivePointDiamondWithLeaf ⊕ WithTopology Bool ⊤) = (7 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafPlusIndiscretePair.size
example : TopologyByExample.Cardinals.Unfloored.weight (TopologyByExample.FivePointDiamondWithLeaf ⊕ WithTopology Bool ⊤) = (6 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafPlusIndiscretePair.weight
example : TopologyByExample.Cardinals.Unfloored.density (TopologyByExample.FivePointDiamondWithLeaf ⊕ WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafPlusIndiscretePair.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (TopologyByExample.FivePointDiamondWithLeaf ⊕ WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafPlusIndiscretePair.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (TopologyByExample.FivePointDiamondWithLeaf ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafPlusIndiscretePair.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (TopologyByExample.FivePointDiamondWithLeaf ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafPlusIndiscretePair.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (TopologyByExample.FivePointDiamondWithLeaf ⊕ WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafPlusIndiscretePair.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (TopologyByExample.FivePointDiamondWithLeaf ⊕ WithTopology Bool ⊤) = (6 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafPlusIndiscretePair.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (TopologyByExample.FivePointDiamondWithLeaf ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafPlusIndiscretePair.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (TopologyByExample.FivePointDiamondWithLeaf ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafPlusIndiscretePair.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (TopologyByExample.FivePointDiamondWithLeaf ⊕ WithTopology Bool ⊤) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafPlusIndiscretePair.spread
example : TopologyByExample.Cardinals.Unfloored.extent (TopologyByExample.FivePointDiamondWithLeaf ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafPlusIndiscretePair.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (TopologyByExample.FivePointDiamondWithLeaf ⊕ WithTopology Bool ⊤) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafPlusIndiscretePair.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (TopologyByExample.FivePointDiamondWithLeaf ⊕ WithTopology Bool ⊤) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafPlusIndiscretePair.hereditaryLindelof

-- five-point-diamond-with-leaf-plus-point, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafPlusPoint
example : TopologyByExample.Cardinals.Unfloored.Profile (TopologyByExample.FivePointDiamondWithLeaf ⊕ Unit) 6 6 3 2 4 2 := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafPlusPoint
example : Cardinal.mk (TopologyByExample.FivePointDiamondWithLeaf ⊕ Unit) = (6 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafPlusPoint.size
example : TopologyByExample.Cardinals.Unfloored.weight (TopologyByExample.FivePointDiamondWithLeaf ⊕ Unit) = (6 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafPlusPoint.weight
example : TopologyByExample.Cardinals.Unfloored.density (TopologyByExample.FivePointDiamondWithLeaf ⊕ Unit) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafPlusPoint.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (TopologyByExample.FivePointDiamondWithLeaf ⊕ Unit) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafPlusPoint.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (TopologyByExample.FivePointDiamondWithLeaf ⊕ Unit) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafPlusPoint.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (TopologyByExample.FivePointDiamondWithLeaf ⊕ Unit) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafPlusPoint.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (TopologyByExample.FivePointDiamondWithLeaf ⊕ Unit) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafPlusPoint.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (TopologyByExample.FivePointDiamondWithLeaf ⊕ Unit) = (6 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafPlusPoint.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (TopologyByExample.FivePointDiamondWithLeaf ⊕ Unit) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafPlusPoint.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (TopologyByExample.FivePointDiamondWithLeaf ⊕ Unit) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafPlusPoint.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (TopologyByExample.FivePointDiamondWithLeaf ⊕ Unit) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafPlusPoint.spread
example : TopologyByExample.Cardinals.Unfloored.extent (TopologyByExample.FivePointDiamondWithLeaf ⊕ Unit) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafPlusPoint.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (TopologyByExample.FivePointDiamondWithLeaf ⊕ Unit) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafPlusPoint.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (TopologyByExample.FivePointDiamondWithLeaf ⊕ Unit) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafPlusPoint.hereditaryLindelof

-- five-point-diamond-with-leaf-times-indiscrete-pair, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafTimesIndiscretePair
example : TopologyByExample.Cardinals.Unfloored.Profile (TopologyByExample.FivePointDiamondWithLeaf × WithTopology Bool ⊤) 10 5 2 1 3 0 := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafTimesIndiscretePair
example : Cardinal.mk (TopologyByExample.FivePointDiamondWithLeaf × WithTopology Bool ⊤) = (10 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafTimesIndiscretePair.size
example : TopologyByExample.Cardinals.Unfloored.weight (TopologyByExample.FivePointDiamondWithLeaf × WithTopology Bool ⊤) = (5 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafTimesIndiscretePair.weight
example : TopologyByExample.Cardinals.Unfloored.density (TopologyByExample.FivePointDiamondWithLeaf × WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafTimesIndiscretePair.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (TopologyByExample.FivePointDiamondWithLeaf × WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafTimesIndiscretePair.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (TopologyByExample.FivePointDiamondWithLeaf × WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafTimesIndiscretePair.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (TopologyByExample.FivePointDiamondWithLeaf × WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafTimesIndiscretePair.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (TopologyByExample.FivePointDiamondWithLeaf × WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafTimesIndiscretePair.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (TopologyByExample.FivePointDiamondWithLeaf × WithTopology Bool ⊤) = (5 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafTimesIndiscretePair.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (TopologyByExample.FivePointDiamondWithLeaf × WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafTimesIndiscretePair.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (TopologyByExample.FivePointDiamondWithLeaf × WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafTimesIndiscretePair.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (TopologyByExample.FivePointDiamondWithLeaf × WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafTimesIndiscretePair.spread
example : TopologyByExample.Cardinals.Unfloored.extent (TopologyByExample.FivePointDiamondWithLeaf × WithTopology Bool ⊤) = (0 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafTimesIndiscretePair.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (TopologyByExample.FivePointDiamondWithLeaf × WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafTimesIndiscretePair.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (TopologyByExample.FivePointDiamondWithLeaf × WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointDiamondWithLeafTimesIndiscretePair.hereditaryLindelof

-- five-point-fence, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fivePointFence
example : TopologyByExample.Cardinals.Unfloored.Profile TopologyByExample.FivePointFence 5 5 3 2 3 2 := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFence
example : Cardinal.mk TopologyByExample.FivePointFence = (5 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFence.size
example : TopologyByExample.Cardinals.Unfloored.weight TopologyByExample.FivePointFence = (5 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFence.weight
example : TopologyByExample.Cardinals.Unfloored.density TopologyByExample.FivePointFence = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFence.density
example : TopologyByExample.Cardinals.Unfloored.cellularity TopologyByExample.FivePointFence = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFence.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree TopologyByExample.FivePointFence = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFence.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character TopologyByExample.FivePointFence = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFence.character
example : TopologyByExample.Cardinals.Unfloored.piWeight TopologyByExample.FivePointFence = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFence.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight TopologyByExample.FivePointFence = (5 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFence.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter TopologyByExample.FivePointFence = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFence.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness TopologyByExample.FivePointFence = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFence.tightness
example : TopologyByExample.Cardinals.Unfloored.spread TopologyByExample.FivePointFence = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFence.spread
example : TopologyByExample.Cardinals.Unfloored.extent TopologyByExample.FivePointFence = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFence.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity TopologyByExample.FivePointFence = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFence.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof TopologyByExample.FivePointFence = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFence.hereditaryLindelof

-- five-point-fence-plus-indiscrete-pair, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fivePointFencePlusIndiscretePair
example : TopologyByExample.Cardinals.Unfloored.Profile (TopologyByExample.FivePointFence ⊕ WithTopology Bool ⊤) 7 6 4 3 4 2 := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFencePlusIndiscretePair
example : Cardinal.mk (TopologyByExample.FivePointFence ⊕ WithTopology Bool ⊤) = (7 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFencePlusIndiscretePair.size
example : TopologyByExample.Cardinals.Unfloored.weight (TopologyByExample.FivePointFence ⊕ WithTopology Bool ⊤) = (6 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFencePlusIndiscretePair.weight
example : TopologyByExample.Cardinals.Unfloored.density (TopologyByExample.FivePointFence ⊕ WithTopology Bool ⊤) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFencePlusIndiscretePair.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (TopologyByExample.FivePointFence ⊕ WithTopology Bool ⊤) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFencePlusIndiscretePair.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (TopologyByExample.FivePointFence ⊕ WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFencePlusIndiscretePair.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (TopologyByExample.FivePointFence ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFencePlusIndiscretePair.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (TopologyByExample.FivePointFence ⊕ WithTopology Bool ⊤) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFencePlusIndiscretePair.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (TopologyByExample.FivePointFence ⊕ WithTopology Bool ⊤) = (6 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFencePlusIndiscretePair.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (TopologyByExample.FivePointFence ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFencePlusIndiscretePair.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (TopologyByExample.FivePointFence ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFencePlusIndiscretePair.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (TopologyByExample.FivePointFence ⊕ WithTopology Bool ⊤) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFencePlusIndiscretePair.spread
example : TopologyByExample.Cardinals.Unfloored.extent (TopologyByExample.FivePointFence ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFencePlusIndiscretePair.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (TopologyByExample.FivePointFence ⊕ WithTopology Bool ⊤) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFencePlusIndiscretePair.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (TopologyByExample.FivePointFence ⊕ WithTopology Bool ⊤) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFencePlusIndiscretePair.hereditaryLindelof

-- five-point-fence-plus-point, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fivePointFencePlusPoint
example : TopologyByExample.Cardinals.Unfloored.Profile (TopologyByExample.FivePointFence ⊕ Unit) 6 6 4 3 4 3 := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFencePlusPoint
example : Cardinal.mk (TopologyByExample.FivePointFence ⊕ Unit) = (6 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFencePlusPoint.size
example : TopologyByExample.Cardinals.Unfloored.weight (TopologyByExample.FivePointFence ⊕ Unit) = (6 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFencePlusPoint.weight
example : TopologyByExample.Cardinals.Unfloored.density (TopologyByExample.FivePointFence ⊕ Unit) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFencePlusPoint.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (TopologyByExample.FivePointFence ⊕ Unit) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFencePlusPoint.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (TopologyByExample.FivePointFence ⊕ Unit) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFencePlusPoint.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (TopologyByExample.FivePointFence ⊕ Unit) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFencePlusPoint.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (TopologyByExample.FivePointFence ⊕ Unit) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFencePlusPoint.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (TopologyByExample.FivePointFence ⊕ Unit) = (6 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFencePlusPoint.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (TopologyByExample.FivePointFence ⊕ Unit) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFencePlusPoint.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (TopologyByExample.FivePointFence ⊕ Unit) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFencePlusPoint.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (TopologyByExample.FivePointFence ⊕ Unit) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFencePlusPoint.spread
example : TopologyByExample.Cardinals.Unfloored.extent (TopologyByExample.FivePointFence ⊕ Unit) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFencePlusPoint.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (TopologyByExample.FivePointFence ⊕ Unit) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFencePlusPoint.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (TopologyByExample.FivePointFence ⊕ Unit) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFencePlusPoint.hereditaryLindelof

-- five-point-fence-times-indiscrete-pair, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fivePointFenceTimesIndiscretePair
example : TopologyByExample.Cardinals.Unfloored.Profile (TopologyByExample.FivePointFence × WithTopology Bool ⊤) 10 5 3 2 3 0 := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFenceTimesIndiscretePair
example : Cardinal.mk (TopologyByExample.FivePointFence × WithTopology Bool ⊤) = (10 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFenceTimesIndiscretePair.size
example : TopologyByExample.Cardinals.Unfloored.weight (TopologyByExample.FivePointFence × WithTopology Bool ⊤) = (5 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFenceTimesIndiscretePair.weight
example : TopologyByExample.Cardinals.Unfloored.density (TopologyByExample.FivePointFence × WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFenceTimesIndiscretePair.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (TopologyByExample.FivePointFence × WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFenceTimesIndiscretePair.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (TopologyByExample.FivePointFence × WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFenceTimesIndiscretePair.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (TopologyByExample.FivePointFence × WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFenceTimesIndiscretePair.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (TopologyByExample.FivePointFence × WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFenceTimesIndiscretePair.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (TopologyByExample.FivePointFence × WithTopology Bool ⊤) = (5 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFenceTimesIndiscretePair.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (TopologyByExample.FivePointFence × WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFenceTimesIndiscretePair.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (TopologyByExample.FivePointFence × WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFenceTimesIndiscretePair.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (TopologyByExample.FivePointFence × WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFenceTimesIndiscretePair.spread
example : TopologyByExample.Cardinals.Unfloored.extent (TopologyByExample.FivePointFence × WithTopology Bool ⊤) = (0 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFenceTimesIndiscretePair.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (TopologyByExample.FivePointFence × WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFenceTimesIndiscretePair.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (TopologyByExample.FivePointFence × WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointFenceTimesIndiscretePair.hereditaryLindelof

-- five-point-rooted-tree, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fivePointRootedTree
example : TopologyByExample.Cardinals.Unfloored.Profile TopologyByExample.FivePointRootedTree 5 5 3 1 3 1 := TopologyByExample.Cardinals.Unfloored.Examples.fivePointRootedTree
example : Cardinal.mk TopologyByExample.FivePointRootedTree = (5 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointRootedTree.size
example : TopologyByExample.Cardinals.Unfloored.weight TopologyByExample.FivePointRootedTree = (5 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointRootedTree.weight
example : TopologyByExample.Cardinals.Unfloored.density TopologyByExample.FivePointRootedTree = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointRootedTree.density
example : TopologyByExample.Cardinals.Unfloored.cellularity TopologyByExample.FivePointRootedTree = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointRootedTree.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree TopologyByExample.FivePointRootedTree = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointRootedTree.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character TopologyByExample.FivePointRootedTree = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointRootedTree.character
example : TopologyByExample.Cardinals.Unfloored.piWeight TopologyByExample.FivePointRootedTree = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointRootedTree.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight TopologyByExample.FivePointRootedTree = (5 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointRootedTree.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter TopologyByExample.FivePointRootedTree = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointRootedTree.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness TopologyByExample.FivePointRootedTree = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointRootedTree.tightness
example : TopologyByExample.Cardinals.Unfloored.spread TopologyByExample.FivePointRootedTree = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointRootedTree.spread
example : TopologyByExample.Cardinals.Unfloored.extent TopologyByExample.FivePointRootedTree = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointRootedTree.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity TopologyByExample.FivePointRootedTree = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointRootedTree.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof TopologyByExample.FivePointRootedTree = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointRootedTree.hereditaryLindelof

-- five-point-rooted-tree-times-indiscrete-pair, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fivePointRootedTreeTimesIndiscretePair
example : TopologyByExample.Cardinals.Unfloored.Profile (TopologyByExample.FivePointRootedTree × WithTopology Bool ⊤) 10 5 3 1 3 0 := TopologyByExample.Cardinals.Unfloored.Examples.fivePointRootedTreeTimesIndiscretePair
example : Cardinal.mk (TopologyByExample.FivePointRootedTree × WithTopology Bool ⊤) = (10 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointRootedTreeTimesIndiscretePair.size
example : TopologyByExample.Cardinals.Unfloored.weight (TopologyByExample.FivePointRootedTree × WithTopology Bool ⊤) = (5 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointRootedTreeTimesIndiscretePair.weight
example : TopologyByExample.Cardinals.Unfloored.density (TopologyByExample.FivePointRootedTree × WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointRootedTreeTimesIndiscretePair.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (TopologyByExample.FivePointRootedTree × WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointRootedTreeTimesIndiscretePair.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (TopologyByExample.FivePointRootedTree × WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointRootedTreeTimesIndiscretePair.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (TopologyByExample.FivePointRootedTree × WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointRootedTreeTimesIndiscretePair.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (TopologyByExample.FivePointRootedTree × WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointRootedTreeTimesIndiscretePair.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (TopologyByExample.FivePointRootedTree × WithTopology Bool ⊤) = (5 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointRootedTreeTimesIndiscretePair.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (TopologyByExample.FivePointRootedTree × WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointRootedTreeTimesIndiscretePair.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (TopologyByExample.FivePointRootedTree × WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointRootedTreeTimesIndiscretePair.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (TopologyByExample.FivePointRootedTree × WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointRootedTreeTimesIndiscretePair.spread
example : TopologyByExample.Cardinals.Unfloored.extent (TopologyByExample.FivePointRootedTree × WithTopology Bool ⊤) = (0 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointRootedTreeTimesIndiscretePair.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (TopologyByExample.FivePointRootedTree × WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointRootedTreeTimesIndiscretePair.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (TopologyByExample.FivePointRootedTree × WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fivePointRootedTreeTimesIndiscretePair.hereditaryLindelof

-- four-point-asymmetric-fork, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricFork
example : TopologyByExample.Cardinals.Unfloored.Profile TopologyByExample.FourPointAsymmetricFork 4 4 2 1 2 1 := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricFork
example : Cardinal.mk TopologyByExample.FourPointAsymmetricFork = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricFork.size
example : TopologyByExample.Cardinals.Unfloored.weight TopologyByExample.FourPointAsymmetricFork = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricFork.weight
example : TopologyByExample.Cardinals.Unfloored.density TopologyByExample.FourPointAsymmetricFork = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricFork.density
example : TopologyByExample.Cardinals.Unfloored.cellularity TopologyByExample.FourPointAsymmetricFork = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricFork.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree TopologyByExample.FourPointAsymmetricFork = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricFork.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character TopologyByExample.FourPointAsymmetricFork = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricFork.character
example : TopologyByExample.Cardinals.Unfloored.piWeight TopologyByExample.FourPointAsymmetricFork = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricFork.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight TopologyByExample.FourPointAsymmetricFork = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricFork.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter TopologyByExample.FourPointAsymmetricFork = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricFork.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness TopologyByExample.FourPointAsymmetricFork = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricFork.tightness
example : TopologyByExample.Cardinals.Unfloored.spread TopologyByExample.FourPointAsymmetricFork = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricFork.spread
example : TopologyByExample.Cardinals.Unfloored.extent TopologyByExample.FourPointAsymmetricFork = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricFork.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity TopologyByExample.FourPointAsymmetricFork = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricFork.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof TopologyByExample.FourPointAsymmetricFork = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricFork.hereditaryLindelof

-- four-point-asymmetric-fork-plus-indiscrete-pair, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkPlusIndiscretePair
example : TopologyByExample.Cardinals.Unfloored.Profile (TopologyByExample.FourPointAsymmetricFork ⊕ WithTopology Bool ⊤) 6 5 3 2 3 1 := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkPlusIndiscretePair
example : Cardinal.mk (TopologyByExample.FourPointAsymmetricFork ⊕ WithTopology Bool ⊤) = (6 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkPlusIndiscretePair.size
example : TopologyByExample.Cardinals.Unfloored.weight (TopologyByExample.FourPointAsymmetricFork ⊕ WithTopology Bool ⊤) = (5 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkPlusIndiscretePair.weight
example : TopologyByExample.Cardinals.Unfloored.density (TopologyByExample.FourPointAsymmetricFork ⊕ WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkPlusIndiscretePair.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (TopologyByExample.FourPointAsymmetricFork ⊕ WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkPlusIndiscretePair.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (TopologyByExample.FourPointAsymmetricFork ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkPlusIndiscretePair.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (TopologyByExample.FourPointAsymmetricFork ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkPlusIndiscretePair.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (TopologyByExample.FourPointAsymmetricFork ⊕ WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkPlusIndiscretePair.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (TopologyByExample.FourPointAsymmetricFork ⊕ WithTopology Bool ⊤) = (5 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkPlusIndiscretePair.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (TopologyByExample.FourPointAsymmetricFork ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkPlusIndiscretePair.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (TopologyByExample.FourPointAsymmetricFork ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkPlusIndiscretePair.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (TopologyByExample.FourPointAsymmetricFork ⊕ WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkPlusIndiscretePair.spread
example : TopologyByExample.Cardinals.Unfloored.extent (TopologyByExample.FourPointAsymmetricFork ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkPlusIndiscretePair.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (TopologyByExample.FourPointAsymmetricFork ⊕ WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkPlusIndiscretePair.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (TopologyByExample.FourPointAsymmetricFork ⊕ WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkPlusIndiscretePair.hereditaryLindelof

-- four-point-asymmetric-fork-plus-point, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkPlusPoint
example : TopologyByExample.Cardinals.Unfloored.Profile (TopologyByExample.FourPointAsymmetricFork ⊕ Unit) 5 5 3 2 3 2 := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkPlusPoint
example : Cardinal.mk (TopologyByExample.FourPointAsymmetricFork ⊕ Unit) = (5 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkPlusPoint.size
example : TopologyByExample.Cardinals.Unfloored.weight (TopologyByExample.FourPointAsymmetricFork ⊕ Unit) = (5 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkPlusPoint.weight
example : TopologyByExample.Cardinals.Unfloored.density (TopologyByExample.FourPointAsymmetricFork ⊕ Unit) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkPlusPoint.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (TopologyByExample.FourPointAsymmetricFork ⊕ Unit) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkPlusPoint.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (TopologyByExample.FourPointAsymmetricFork ⊕ Unit) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkPlusPoint.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (TopologyByExample.FourPointAsymmetricFork ⊕ Unit) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkPlusPoint.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (TopologyByExample.FourPointAsymmetricFork ⊕ Unit) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkPlusPoint.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (TopologyByExample.FourPointAsymmetricFork ⊕ Unit) = (5 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkPlusPoint.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (TopologyByExample.FourPointAsymmetricFork ⊕ Unit) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkPlusPoint.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (TopologyByExample.FourPointAsymmetricFork ⊕ Unit) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkPlusPoint.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (TopologyByExample.FourPointAsymmetricFork ⊕ Unit) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkPlusPoint.spread
example : TopologyByExample.Cardinals.Unfloored.extent (TopologyByExample.FourPointAsymmetricFork ⊕ Unit) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkPlusPoint.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (TopologyByExample.FourPointAsymmetricFork ⊕ Unit) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkPlusPoint.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (TopologyByExample.FourPointAsymmetricFork ⊕ Unit) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkPlusPoint.hereditaryLindelof

-- four-point-asymmetric-fork-times-indiscrete-pair, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkTimesIndiscretePair
example : TopologyByExample.Cardinals.Unfloored.Profile (TopologyByExample.FourPointAsymmetricFork × WithTopology Bool ⊤) 8 4 2 1 2 0 := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkTimesIndiscretePair
example : Cardinal.mk (TopologyByExample.FourPointAsymmetricFork × WithTopology Bool ⊤) = (8 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkTimesIndiscretePair.size
example : TopologyByExample.Cardinals.Unfloored.weight (TopologyByExample.FourPointAsymmetricFork × WithTopology Bool ⊤) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkTimesIndiscretePair.weight
example : TopologyByExample.Cardinals.Unfloored.density (TopologyByExample.FourPointAsymmetricFork × WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkTimesIndiscretePair.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (TopologyByExample.FourPointAsymmetricFork × WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkTimesIndiscretePair.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (TopologyByExample.FourPointAsymmetricFork × WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkTimesIndiscretePair.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (TopologyByExample.FourPointAsymmetricFork × WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkTimesIndiscretePair.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (TopologyByExample.FourPointAsymmetricFork × WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkTimesIndiscretePair.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (TopologyByExample.FourPointAsymmetricFork × WithTopology Bool ⊤) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkTimesIndiscretePair.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (TopologyByExample.FourPointAsymmetricFork × WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkTimesIndiscretePair.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (TopologyByExample.FourPointAsymmetricFork × WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkTimesIndiscretePair.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (TopologyByExample.FourPointAsymmetricFork × WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkTimesIndiscretePair.spread
example : TopologyByExample.Cardinals.Unfloored.extent (TopologyByExample.FourPointAsymmetricFork × WithTopology Bool ⊤) = (0 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkTimesIndiscretePair.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (TopologyByExample.FourPointAsymmetricFork × WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkTimesIndiscretePair.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (TopologyByExample.FourPointAsymmetricFork × WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointAsymmetricForkTimesIndiscretePair.hereditaryLindelof

-- four-point-chain, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fourPointChain
example : TopologyByExample.Cardinals.Unfloored.Profile TopologyByExample.FourPointChain 4 4 1 1 1 1 := TopologyByExample.Cardinals.Unfloored.Examples.fourPointChain
example : Cardinal.mk TopologyByExample.FourPointChain = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointChain.size
example : TopologyByExample.Cardinals.Unfloored.weight TopologyByExample.FourPointChain = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointChain.weight
example : TopologyByExample.Cardinals.Unfloored.density TopologyByExample.FourPointChain = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointChain.density
example : TopologyByExample.Cardinals.Unfloored.cellularity TopologyByExample.FourPointChain = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointChain.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree TopologyByExample.FourPointChain = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointChain.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character TopologyByExample.FourPointChain = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointChain.character
example : TopologyByExample.Cardinals.Unfloored.piWeight TopologyByExample.FourPointChain = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointChain.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight TopologyByExample.FourPointChain = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointChain.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter TopologyByExample.FourPointChain = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointChain.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness TopologyByExample.FourPointChain = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointChain.tightness
example : TopologyByExample.Cardinals.Unfloored.spread TopologyByExample.FourPointChain = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointChain.spread
example : TopologyByExample.Cardinals.Unfloored.extent TopologyByExample.FourPointChain = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointChain.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity TopologyByExample.FourPointChain = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointChain.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof TopologyByExample.FourPointChain = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointChain.hereditaryLindelof

-- four-point-crown, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fourPointCrown
example : TopologyByExample.Cardinals.Unfloored.Profile TopologyByExample.FourPointCrown 4 4 2 2 2 2 := TopologyByExample.Cardinals.Unfloored.Examples.fourPointCrown
example : Cardinal.mk TopologyByExample.FourPointCrown = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointCrown.size
example : TopologyByExample.Cardinals.Unfloored.weight TopologyByExample.FourPointCrown = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointCrown.weight
example : TopologyByExample.Cardinals.Unfloored.density TopologyByExample.FourPointCrown = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointCrown.density
example : TopologyByExample.Cardinals.Unfloored.cellularity TopologyByExample.FourPointCrown = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointCrown.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree TopologyByExample.FourPointCrown = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointCrown.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character TopologyByExample.FourPointCrown = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointCrown.character
example : TopologyByExample.Cardinals.Unfloored.piWeight TopologyByExample.FourPointCrown = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointCrown.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight TopologyByExample.FourPointCrown = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointCrown.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter TopologyByExample.FourPointCrown = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointCrown.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness TopologyByExample.FourPointCrown = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointCrown.tightness
example : TopologyByExample.Cardinals.Unfloored.spread TopologyByExample.FourPointCrown = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointCrown.spread
example : TopologyByExample.Cardinals.Unfloored.extent TopologyByExample.FourPointCrown = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointCrown.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity TopologyByExample.FourPointCrown = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointCrown.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof TopologyByExample.FourPointCrown = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointCrown.hereditaryLindelof

-- four-point-discrete, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fourPointDiscrete
example : TopologyByExample.Cardinals.Unfloored.Profile TopologyByExample.SmallPropertySetWitnesses.FourPointDiscrete 4 4 4 4 4 4 := TopologyByExample.Cardinals.Unfloored.Examples.fourPointDiscrete
example : Cardinal.mk TopologyByExample.SmallPropertySetWitnesses.FourPointDiscrete = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointDiscrete.size
example : TopologyByExample.Cardinals.Unfloored.weight TopologyByExample.SmallPropertySetWitnesses.FourPointDiscrete = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointDiscrete.weight
example : TopologyByExample.Cardinals.Unfloored.density TopologyByExample.SmallPropertySetWitnesses.FourPointDiscrete = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointDiscrete.density
example : TopologyByExample.Cardinals.Unfloored.cellularity TopologyByExample.SmallPropertySetWitnesses.FourPointDiscrete = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointDiscrete.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree TopologyByExample.SmallPropertySetWitnesses.FourPointDiscrete = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointDiscrete.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character TopologyByExample.SmallPropertySetWitnesses.FourPointDiscrete = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointDiscrete.character
example : TopologyByExample.Cardinals.Unfloored.piWeight TopologyByExample.SmallPropertySetWitnesses.FourPointDiscrete = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointDiscrete.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight TopologyByExample.SmallPropertySetWitnesses.FourPointDiscrete = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointDiscrete.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter TopologyByExample.SmallPropertySetWitnesses.FourPointDiscrete = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointDiscrete.piCharacter
example : TopologyByExample.Cardinals.Unfloored.pseudocharacter TopologyByExample.SmallPropertySetWitnesses.FourPointDiscrete = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointDiscrete.pseudocharacter (by infer_instance)
example : TopologyByExample.Cardinals.Unfloored.tightness TopologyByExample.SmallPropertySetWitnesses.FourPointDiscrete = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointDiscrete.tightness
example : TopologyByExample.Cardinals.Unfloored.spread TopologyByExample.SmallPropertySetWitnesses.FourPointDiscrete = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointDiscrete.spread
example : TopologyByExample.Cardinals.Unfloored.extent TopologyByExample.SmallPropertySetWitnesses.FourPointDiscrete = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointDiscrete.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity TopologyByExample.SmallPropertySetWitnesses.FourPointDiscrete = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointDiscrete.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof TopologyByExample.SmallPropertySetWitnesses.FourPointDiscrete = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointDiscrete.hereditaryLindelof

-- four-point-y-poset, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fourPointYPoset
example : TopologyByExample.Cardinals.Unfloored.Profile TopologyByExample.FourPointYPoset 4 4 1 2 2 2 := TopologyByExample.Cardinals.Unfloored.Examples.fourPointYPoset
example : Cardinal.mk TopologyByExample.FourPointYPoset = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointYPoset.size
example : TopologyByExample.Cardinals.Unfloored.weight TopologyByExample.FourPointYPoset = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointYPoset.weight
example : TopologyByExample.Cardinals.Unfloored.density TopologyByExample.FourPointYPoset = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointYPoset.density
example : TopologyByExample.Cardinals.Unfloored.cellularity TopologyByExample.FourPointYPoset = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointYPoset.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree TopologyByExample.FourPointYPoset = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointYPoset.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character TopologyByExample.FourPointYPoset = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointYPoset.character
example : TopologyByExample.Cardinals.Unfloored.piWeight TopologyByExample.FourPointYPoset = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointYPoset.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight TopologyByExample.FourPointYPoset = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointYPoset.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter TopologyByExample.FourPointYPoset = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointYPoset.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness TopologyByExample.FourPointYPoset = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointYPoset.tightness
example : TopologyByExample.Cardinals.Unfloored.spread TopologyByExample.FourPointYPoset = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointYPoset.spread
example : TopologyByExample.Cardinals.Unfloored.extent TopologyByExample.FourPointYPoset = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointYPoset.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity TopologyByExample.FourPointYPoset = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointYPoset.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof TopologyByExample.FourPointYPoset = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointYPoset.hereditaryLindelof

-- four-point-y-poset-times-indiscrete-pair, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.fourPointYPosetTimesIndiscretePair
example : TopologyByExample.Cardinals.Unfloored.Profile (TopologyByExample.FourPointYPoset × WithTopology Bool ⊤) 8 4 1 2 2 0 := TopologyByExample.Cardinals.Unfloored.Examples.fourPointYPosetTimesIndiscretePair
example : Cardinal.mk (TopologyByExample.FourPointYPoset × WithTopology Bool ⊤) = (8 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointYPosetTimesIndiscretePair.size
example : TopologyByExample.Cardinals.Unfloored.weight (TopologyByExample.FourPointYPoset × WithTopology Bool ⊤) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointYPosetTimesIndiscretePair.weight
example : TopologyByExample.Cardinals.Unfloored.density (TopologyByExample.FourPointYPoset × WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointYPosetTimesIndiscretePair.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (TopologyByExample.FourPointYPoset × WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointYPosetTimesIndiscretePair.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (TopologyByExample.FourPointYPoset × WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointYPosetTimesIndiscretePair.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (TopologyByExample.FourPointYPoset × WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointYPosetTimesIndiscretePair.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (TopologyByExample.FourPointYPoset × WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointYPosetTimesIndiscretePair.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (TopologyByExample.FourPointYPoset × WithTopology Bool ⊤) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointYPosetTimesIndiscretePair.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (TopologyByExample.FourPointYPoset × WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointYPosetTimesIndiscretePair.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (TopologyByExample.FourPointYPoset × WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointYPosetTimesIndiscretePair.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (TopologyByExample.FourPointYPoset × WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointYPosetTimesIndiscretePair.spread
example : TopologyByExample.Cardinals.Unfloored.extent (TopologyByExample.FourPointYPoset × WithTopology Bool ⊤) = (0 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointYPosetTimesIndiscretePair.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (TopologyByExample.FourPointYPoset × WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointYPosetTimesIndiscretePair.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (TopologyByExample.FourPointYPoset × WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.fourPointYPosetTimesIndiscretePair.hereditaryLindelof

-- indiscrete-four, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.indiscreteFour
example : TopologyByExample.Cardinals.Unfloored.Profile (WithTopology (Fin 4) ⊤) 4 1 1 1 1 0 := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteFour
example : Cardinal.mk (WithTopology (Fin 4) ⊤) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteFour.size
example : TopologyByExample.Cardinals.Unfloored.weight (WithTopology (Fin 4) ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteFour.weight
example : TopologyByExample.Cardinals.Unfloored.density (WithTopology (Fin 4) ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteFour.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (WithTopology (Fin 4) ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteFour.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (WithTopology (Fin 4) ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteFour.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (WithTopology (Fin 4) ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteFour.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (WithTopology (Fin 4) ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteFour.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (WithTopology (Fin 4) ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteFour.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (WithTopology (Fin 4) ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteFour.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (WithTopology (Fin 4) ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteFour.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (WithTopology (Fin 4) ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteFour.spread
example : TopologyByExample.Cardinals.Unfloored.extent (WithTopology (Fin 4) ⊤) = (0 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteFour.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (WithTopology (Fin 4) ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteFour.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (WithTopology (Fin 4) ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteFour.hereditaryLindelof

-- indiscrete-pair, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.indiscretePair
example : TopologyByExample.Cardinals.Unfloored.Profile (WithTopology Bool ⊤) 2 1 1 1 1 0 := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePair
example : Cardinal.mk (WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePair.size
example : TopologyByExample.Cardinals.Unfloored.weight (WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePair.weight
example : TopologyByExample.Cardinals.Unfloored.density (WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePair.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePair.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePair.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePair.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePair.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePair.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePair.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePair.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePair.spread
example : TopologyByExample.Cardinals.Unfloored.extent (WithTopology Bool ⊤) = (0 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePair.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePair.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePair.hereditaryLindelof

-- indiscrete-pair-closed-extension, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.indiscretePairClosedExtension
example : TopologyByExample.Cardinals.Unfloored.Profile (TopologyByExample.ClosedExtension (WithTopology Bool ⊤)) 3 2 1 1 1 0 := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePairClosedExtension
example : Cardinal.mk (TopologyByExample.ClosedExtension (WithTopology Bool ⊤)) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePairClosedExtension.size
example : TopologyByExample.Cardinals.Unfloored.weight (TopologyByExample.ClosedExtension (WithTopology Bool ⊤)) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePairClosedExtension.weight
example : TopologyByExample.Cardinals.Unfloored.density (TopologyByExample.ClosedExtension (WithTopology Bool ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePairClosedExtension.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (TopologyByExample.ClosedExtension (WithTopology Bool ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePairClosedExtension.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (TopologyByExample.ClosedExtension (WithTopology Bool ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePairClosedExtension.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (TopologyByExample.ClosedExtension (WithTopology Bool ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePairClosedExtension.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (TopologyByExample.ClosedExtension (WithTopology Bool ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePairClosedExtension.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (TopologyByExample.ClosedExtension (WithTopology Bool ⊤)) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePairClosedExtension.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (TopologyByExample.ClosedExtension (WithTopology Bool ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePairClosedExtension.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (TopologyByExample.ClosedExtension (WithTopology Bool ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePairClosedExtension.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (TopologyByExample.ClosedExtension (WithTopology Bool ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePairClosedExtension.spread
example : TopologyByExample.Cardinals.Unfloored.extent (TopologyByExample.ClosedExtension (WithTopology Bool ⊤)) = (0 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePairClosedExtension.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (TopologyByExample.ClosedExtension (WithTopology Bool ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePairClosedExtension.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (TopologyByExample.ClosedExtension (WithTopology Bool ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePairClosedExtension.hereditaryLindelof

-- indiscrete-pair-open-extension, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.indiscretePairOpenExtension
example : TopologyByExample.Cardinals.Unfloored.Profile (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) 3 2 1 1 1 1 := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePairOpenExtension
example : Cardinal.mk (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePairOpenExtension.size
example : TopologyByExample.Cardinals.Unfloored.weight (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePairOpenExtension.weight
example : TopologyByExample.Cardinals.Unfloored.density (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePairOpenExtension.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePairOpenExtension.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePairOpenExtension.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePairOpenExtension.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePairOpenExtension.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePairOpenExtension.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePairOpenExtension.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePairOpenExtension.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePairOpenExtension.spread
example : TopologyByExample.Cardinals.Unfloored.extent (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePairOpenExtension.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePairOpenExtension.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscretePairOpenExtension.hereditaryLindelof

-- indiscrete-three, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThree
example : TopologyByExample.Cardinals.Unfloored.Profile (WithTopology (Fin 3) ⊤) 3 1 1 1 1 0 := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThree
example : Cardinal.mk (WithTopology (Fin 3) ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThree.size
example : TopologyByExample.Cardinals.Unfloored.weight (WithTopology (Fin 3) ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThree.weight
example : TopologyByExample.Cardinals.Unfloored.density (WithTopology (Fin 3) ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThree.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (WithTopology (Fin 3) ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThree.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (WithTopology (Fin 3) ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThree.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (WithTopology (Fin 3) ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThree.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (WithTopology (Fin 3) ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThree.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (WithTopology (Fin 3) ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThree.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (WithTopology (Fin 3) ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThree.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (WithTopology (Fin 3) ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThree.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (WithTopology (Fin 3) ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThree.spread
example : TopologyByExample.Cardinals.Unfloored.extent (WithTopology (Fin 3) ⊤) = (0 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThree.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (WithTopology (Fin 3) ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThree.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (WithTopology (Fin 3) ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThree.hereditaryLindelof

-- indiscrete-three-closed-extension, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThreeClosedExtension
example : TopologyByExample.Cardinals.Unfloored.Profile (TopologyByExample.ClosedExtension (WithTopology (Fin 3) ⊤)) 4 2 1 1 1 0 := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThreeClosedExtension
example : Cardinal.mk (TopologyByExample.ClosedExtension (WithTopology (Fin 3) ⊤)) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThreeClosedExtension.size
example : TopologyByExample.Cardinals.Unfloored.weight (TopologyByExample.ClosedExtension (WithTopology (Fin 3) ⊤)) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThreeClosedExtension.weight
example : TopologyByExample.Cardinals.Unfloored.density (TopologyByExample.ClosedExtension (WithTopology (Fin 3) ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThreeClosedExtension.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (TopologyByExample.ClosedExtension (WithTopology (Fin 3) ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThreeClosedExtension.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (TopologyByExample.ClosedExtension (WithTopology (Fin 3) ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThreeClosedExtension.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (TopologyByExample.ClosedExtension (WithTopology (Fin 3) ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThreeClosedExtension.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (TopologyByExample.ClosedExtension (WithTopology (Fin 3) ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThreeClosedExtension.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (TopologyByExample.ClosedExtension (WithTopology (Fin 3) ⊤)) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThreeClosedExtension.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (TopologyByExample.ClosedExtension (WithTopology (Fin 3) ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThreeClosedExtension.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (TopologyByExample.ClosedExtension (WithTopology (Fin 3) ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThreeClosedExtension.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (TopologyByExample.ClosedExtension (WithTopology (Fin 3) ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThreeClosedExtension.spread
example : TopologyByExample.Cardinals.Unfloored.extent (TopologyByExample.ClosedExtension (WithTopology (Fin 3) ⊤)) = (0 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThreeClosedExtension.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (TopologyByExample.ClosedExtension (WithTopology (Fin 3) ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThreeClosedExtension.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (TopologyByExample.ClosedExtension (WithTopology (Fin 3) ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThreeClosedExtension.hereditaryLindelof

-- indiscrete-three-open-extension, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThreeOpenExtension
example : TopologyByExample.Cardinals.Unfloored.Profile (TopologyByExample.OpenExtension (WithTopology (Fin 3) ⊤)) 4 2 1 1 1 1 := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThreeOpenExtension
example : Cardinal.mk (TopologyByExample.OpenExtension (WithTopology (Fin 3) ⊤)) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThreeOpenExtension.size
example : TopologyByExample.Cardinals.Unfloored.weight (TopologyByExample.OpenExtension (WithTopology (Fin 3) ⊤)) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThreeOpenExtension.weight
example : TopologyByExample.Cardinals.Unfloored.density (TopologyByExample.OpenExtension (WithTopology (Fin 3) ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThreeOpenExtension.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (TopologyByExample.OpenExtension (WithTopology (Fin 3) ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThreeOpenExtension.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (TopologyByExample.OpenExtension (WithTopology (Fin 3) ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThreeOpenExtension.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (TopologyByExample.OpenExtension (WithTopology (Fin 3) ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThreeOpenExtension.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (TopologyByExample.OpenExtension (WithTopology (Fin 3) ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThreeOpenExtension.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (TopologyByExample.OpenExtension (WithTopology (Fin 3) ⊤)) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThreeOpenExtension.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (TopologyByExample.OpenExtension (WithTopology (Fin 3) ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThreeOpenExtension.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (TopologyByExample.OpenExtension (WithTopology (Fin 3) ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThreeOpenExtension.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (TopologyByExample.OpenExtension (WithTopology (Fin 3) ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThreeOpenExtension.spread
example : TopologyByExample.Cardinals.Unfloored.extent (TopologyByExample.OpenExtension (WithTopology (Fin 3) ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThreeOpenExtension.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (TopologyByExample.OpenExtension (WithTopology (Fin 3) ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThreeOpenExtension.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (TopologyByExample.OpenExtension (WithTopology (Fin 3) ⊤)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.indiscreteThreeOpenExtension.hereditaryLindelof

-- one-point-open-extension, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.onePointOpenExtension
example : TopologyByExample.Cardinals.Unfloored.Profile (TopologyByExample.OpenExtension Unit) 2 2 1 1 1 1 := TopologyByExample.Cardinals.Unfloored.Examples.onePointOpenExtension
example : Cardinal.mk (TopologyByExample.OpenExtension Unit) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.onePointOpenExtension.size
example : TopologyByExample.Cardinals.Unfloored.weight (TopologyByExample.OpenExtension Unit) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.onePointOpenExtension.weight
example : TopologyByExample.Cardinals.Unfloored.density (TopologyByExample.OpenExtension Unit) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.onePointOpenExtension.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (TopologyByExample.OpenExtension Unit) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.onePointOpenExtension.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (TopologyByExample.OpenExtension Unit) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.onePointOpenExtension.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (TopologyByExample.OpenExtension Unit) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.onePointOpenExtension.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (TopologyByExample.OpenExtension Unit) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.onePointOpenExtension.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (TopologyByExample.OpenExtension Unit) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.onePointOpenExtension.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (TopologyByExample.OpenExtension Unit) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.onePointOpenExtension.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (TopologyByExample.OpenExtension Unit) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.onePointOpenExtension.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (TopologyByExample.OpenExtension Unit) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.onePointOpenExtension.spread
example : TopologyByExample.Cardinals.Unfloored.extent (TopologyByExample.OpenExtension Unit) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.onePointOpenExtension.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (TopologyByExample.OpenExtension Unit) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.onePointOpenExtension.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (TopologyByExample.OpenExtension Unit) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.onePointOpenExtension.hereditaryLindelof

-- one-point-space, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.onePointSpace
example : TopologyByExample.Cardinals.Unfloored.Profile Unit 1 1 1 1 1 1 := TopologyByExample.Cardinals.Unfloored.Examples.onePointSpace
example : Cardinal.mk Unit = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.onePointSpace.size
example : TopologyByExample.Cardinals.Unfloored.weight Unit = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.onePointSpace.weight
example : TopologyByExample.Cardinals.Unfloored.density Unit = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.onePointSpace.density
example : TopologyByExample.Cardinals.Unfloored.cellularity Unit = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.onePointSpace.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree Unit = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.onePointSpace.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character Unit = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.onePointSpace.character
example : TopologyByExample.Cardinals.Unfloored.piWeight Unit = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.onePointSpace.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight Unit = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.onePointSpace.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter Unit = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.onePointSpace.piCharacter
example : TopologyByExample.Cardinals.Unfloored.pseudocharacter Unit = (0 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.onePointSpace.pseudocharacter (by infer_instance)
example : TopologyByExample.Cardinals.Unfloored.tightness Unit = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.onePointSpace.tightness
example : TopologyByExample.Cardinals.Unfloored.spread Unit = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.onePointSpace.spread
example : TopologyByExample.Cardinals.Unfloored.extent Unit = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.onePointSpace.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity Unit = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.onePointSpace.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof Unit = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.onePointSpace.hereditaryLindelof

-- opc-sierpinski-space, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.opcSierpinskiSpace
example : TopologyByExample.Cardinals.Unfloored.Profile (OnePoint Prop) 3 3 2 2 2 2 := TopologyByExample.Cardinals.Unfloored.Examples.opcSierpinskiSpace
example : Cardinal.mk (OnePoint Prop) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.opcSierpinskiSpace.size
example : TopologyByExample.Cardinals.Unfloored.weight (OnePoint Prop) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.opcSierpinskiSpace.weight
example : TopologyByExample.Cardinals.Unfloored.density (OnePoint Prop) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.opcSierpinskiSpace.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (OnePoint Prop) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.opcSierpinskiSpace.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (OnePoint Prop) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.opcSierpinskiSpace.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (OnePoint Prop) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.opcSierpinskiSpace.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (OnePoint Prop) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.opcSierpinskiSpace.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (OnePoint Prop) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.opcSierpinskiSpace.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (OnePoint Prop) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.opcSierpinskiSpace.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (OnePoint Prop) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.opcSierpinskiSpace.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (OnePoint Prop) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.opcSierpinskiSpace.spread
example : TopologyByExample.Cardinals.Unfloored.extent (OnePoint Prop) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.opcSierpinskiSpace.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (OnePoint Prop) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.opcSierpinskiSpace.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (OnePoint Prop) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.opcSierpinskiSpace.hereditaryLindelof

-- particular-point-finite, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinite
example : TopologyByExample.Cardinals.Unfloored.Profile (TopologyByExample.ClosedExtension Bool) 3 3 1 2 2 2 := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinite
example : Cardinal.mk (TopologyByExample.ClosedExtension Bool) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinite.size
example : TopologyByExample.Cardinals.Unfloored.weight (TopologyByExample.ClosedExtension Bool) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinite.weight
example : TopologyByExample.Cardinals.Unfloored.density (TopologyByExample.ClosedExtension Bool) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinite.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (TopologyByExample.ClosedExtension Bool) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinite.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (TopologyByExample.ClosedExtension Bool) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinite.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (TopologyByExample.ClosedExtension Bool) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinite.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (TopologyByExample.ClosedExtension Bool) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinite.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (TopologyByExample.ClosedExtension Bool) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinite.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (TopologyByExample.ClosedExtension Bool) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinite.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (TopologyByExample.ClosedExtension Bool) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinite.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (TopologyByExample.ClosedExtension Bool) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinite.spread
example : TopologyByExample.Cardinals.Unfloored.extent (TopologyByExample.ClosedExtension Bool) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinite.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (TopologyByExample.ClosedExtension Bool) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinite.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (TopologyByExample.ClosedExtension Bool) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinite.hereditaryLindelof

-- particular-point-finite-plus-indiscrete-pair, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinitePlusIndiscretePair
example : TopologyByExample.Cardinals.Unfloored.Profile (TopologyByExample.ClosedExtension Bool ⊕ WithTopology Bool ⊤) 5 4 2 3 3 2 := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinitePlusIndiscretePair
example : Cardinal.mk (TopologyByExample.ClosedExtension Bool ⊕ WithTopology Bool ⊤) = (5 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinitePlusIndiscretePair.size
example : TopologyByExample.Cardinals.Unfloored.weight (TopologyByExample.ClosedExtension Bool ⊕ WithTopology Bool ⊤) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinitePlusIndiscretePair.weight
example : TopologyByExample.Cardinals.Unfloored.density (TopologyByExample.ClosedExtension Bool ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinitePlusIndiscretePair.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (TopologyByExample.ClosedExtension Bool ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinitePlusIndiscretePair.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (TopologyByExample.ClosedExtension Bool ⊕ WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinitePlusIndiscretePair.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (TopologyByExample.ClosedExtension Bool ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinitePlusIndiscretePair.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (TopologyByExample.ClosedExtension Bool ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinitePlusIndiscretePair.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (TopologyByExample.ClosedExtension Bool ⊕ WithTopology Bool ⊤) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinitePlusIndiscretePair.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (TopologyByExample.ClosedExtension Bool ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinitePlusIndiscretePair.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (TopologyByExample.ClosedExtension Bool ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinitePlusIndiscretePair.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (TopologyByExample.ClosedExtension Bool ⊕ WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinitePlusIndiscretePair.spread
example : TopologyByExample.Cardinals.Unfloored.extent (TopologyByExample.ClosedExtension Bool ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinitePlusIndiscretePair.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (TopologyByExample.ClosedExtension Bool ⊕ WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinitePlusIndiscretePair.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (TopologyByExample.ClosedExtension Bool ⊕ WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinitePlusIndiscretePair.hereditaryLindelof

-- particular-point-finite-plus-point, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinitePlusPoint
example : TopologyByExample.Cardinals.Unfloored.Profile (TopologyByExample.ClosedExtension Bool ⊕ Unit) 4 4 2 3 3 3 := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinitePlusPoint
example : Cardinal.mk (TopologyByExample.ClosedExtension Bool ⊕ Unit) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinitePlusPoint.size
example : TopologyByExample.Cardinals.Unfloored.weight (TopologyByExample.ClosedExtension Bool ⊕ Unit) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinitePlusPoint.weight
example : TopologyByExample.Cardinals.Unfloored.density (TopologyByExample.ClosedExtension Bool ⊕ Unit) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinitePlusPoint.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (TopologyByExample.ClosedExtension Bool ⊕ Unit) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinitePlusPoint.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (TopologyByExample.ClosedExtension Bool ⊕ Unit) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinitePlusPoint.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (TopologyByExample.ClosedExtension Bool ⊕ Unit) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinitePlusPoint.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (TopologyByExample.ClosedExtension Bool ⊕ Unit) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinitePlusPoint.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (TopologyByExample.ClosedExtension Bool ⊕ Unit) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinitePlusPoint.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (TopologyByExample.ClosedExtension Bool ⊕ Unit) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinitePlusPoint.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (TopologyByExample.ClosedExtension Bool ⊕ Unit) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinitePlusPoint.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (TopologyByExample.ClosedExtension Bool ⊕ Unit) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinitePlusPoint.spread
example : TopologyByExample.Cardinals.Unfloored.extent (TopologyByExample.ClosedExtension Bool ⊕ Unit) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinitePlusPoint.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (TopologyByExample.ClosedExtension Bool ⊕ Unit) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinitePlusPoint.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (TopologyByExample.ClosedExtension Bool ⊕ Unit) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.particularPointFinitePlusPoint.hereditaryLindelof

-- point-plus-indiscrete-pair, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.pointPlusIndiscretePair
example : TopologyByExample.Cardinals.Unfloored.Profile (Unit ⊕ WithTopology Bool ⊤) 3 2 2 2 2 1 := TopologyByExample.Cardinals.Unfloored.Examples.pointPlusIndiscretePair
example : Cardinal.mk (Unit ⊕ WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointPlusIndiscretePair.size
example : TopologyByExample.Cardinals.Unfloored.weight (Unit ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointPlusIndiscretePair.weight
example : TopologyByExample.Cardinals.Unfloored.density (Unit ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointPlusIndiscretePair.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (Unit ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointPlusIndiscretePair.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (Unit ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointPlusIndiscretePair.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (Unit ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointPlusIndiscretePair.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (Unit ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointPlusIndiscretePair.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (Unit ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointPlusIndiscretePair.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (Unit ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointPlusIndiscretePair.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (Unit ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointPlusIndiscretePair.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (Unit ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointPlusIndiscretePair.spread
example : TopologyByExample.Cardinals.Unfloored.extent (Unit ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointPlusIndiscretePair.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (Unit ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointPlusIndiscretePair.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (Unit ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointPlusIndiscretePair.hereditaryLindelof

-- point-plus-sierpinski, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.pointPlusSierpinski
example : TopologyByExample.Cardinals.Unfloored.Profile (Unit ⊕ Prop) 3 3 2 2 2 2 := TopologyByExample.Cardinals.Unfloored.Examples.pointPlusSierpinski
example : Cardinal.mk (Unit ⊕ Prop) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointPlusSierpinski.size
example : TopologyByExample.Cardinals.Unfloored.weight (Unit ⊕ Prop) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointPlusSierpinski.weight
example : TopologyByExample.Cardinals.Unfloored.density (Unit ⊕ Prop) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointPlusSierpinski.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (Unit ⊕ Prop) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointPlusSierpinski.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (Unit ⊕ Prop) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointPlusSierpinski.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (Unit ⊕ Prop) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointPlusSierpinski.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (Unit ⊕ Prop) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointPlusSierpinski.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (Unit ⊕ Prop) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointPlusSierpinski.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (Unit ⊕ Prop) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointPlusSierpinski.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (Unit ⊕ Prop) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointPlusSierpinski.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (Unit ⊕ Prop) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointPlusSierpinski.spread
example : TopologyByExample.Cardinals.Unfloored.extent (Unit ⊕ Prop) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointPlusSierpinski.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (Unit ⊕ Prop) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointPlusSierpinski.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (Unit ⊕ Prop) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointPlusSierpinski.hereditaryLindelof

-- pointed-five-point-fence, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFence
example : TopologyByExample.Cardinals.Unfloored.Profile TopologyByExample.PointedFivePointFence 6 6 3 1 3 1 := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFence
example : Cardinal.mk TopologyByExample.PointedFivePointFence = (6 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFence.size
example : TopologyByExample.Cardinals.Unfloored.weight TopologyByExample.PointedFivePointFence = (6 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFence.weight
example : TopologyByExample.Cardinals.Unfloored.density TopologyByExample.PointedFivePointFence = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFence.density
example : TopologyByExample.Cardinals.Unfloored.cellularity TopologyByExample.PointedFivePointFence = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFence.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree TopologyByExample.PointedFivePointFence = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFence.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character TopologyByExample.PointedFivePointFence = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFence.character
example : TopologyByExample.Cardinals.Unfloored.piWeight TopologyByExample.PointedFivePointFence = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFence.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight TopologyByExample.PointedFivePointFence = (6 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFence.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter TopologyByExample.PointedFivePointFence = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFence.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness TopologyByExample.PointedFivePointFence = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFence.tightness
example : TopologyByExample.Cardinals.Unfloored.spread TopologyByExample.PointedFivePointFence = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFence.spread
example : TopologyByExample.Cardinals.Unfloored.extent TopologyByExample.PointedFivePointFence = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFence.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity TopologyByExample.PointedFivePointFence = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFence.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof TopologyByExample.PointedFivePointFence = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFence.hereditaryLindelof

-- pointed-five-point-fence-plus-indiscrete-pair, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFencePlusIndiscretePair
example : TopologyByExample.Cardinals.Unfloored.Profile (TopologyByExample.PointedFivePointFence ⊕ WithTopology Bool ⊤) 8 7 4 2 4 1 := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFencePlusIndiscretePair
example : Cardinal.mk (TopologyByExample.PointedFivePointFence ⊕ WithTopology Bool ⊤) = (8 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFencePlusIndiscretePair.size
example : TopologyByExample.Cardinals.Unfloored.weight (TopologyByExample.PointedFivePointFence ⊕ WithTopology Bool ⊤) = (7 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFencePlusIndiscretePair.weight
example : TopologyByExample.Cardinals.Unfloored.density (TopologyByExample.PointedFivePointFence ⊕ WithTopology Bool ⊤) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFencePlusIndiscretePair.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (TopologyByExample.PointedFivePointFence ⊕ WithTopology Bool ⊤) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFencePlusIndiscretePair.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (TopologyByExample.PointedFivePointFence ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFencePlusIndiscretePair.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (TopologyByExample.PointedFivePointFence ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFencePlusIndiscretePair.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (TopologyByExample.PointedFivePointFence ⊕ WithTopology Bool ⊤) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFencePlusIndiscretePair.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (TopologyByExample.PointedFivePointFence ⊕ WithTopology Bool ⊤) = (7 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFencePlusIndiscretePair.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (TopologyByExample.PointedFivePointFence ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFencePlusIndiscretePair.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (TopologyByExample.PointedFivePointFence ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFencePlusIndiscretePair.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (TopologyByExample.PointedFivePointFence ⊕ WithTopology Bool ⊤) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFencePlusIndiscretePair.spread
example : TopologyByExample.Cardinals.Unfloored.extent (TopologyByExample.PointedFivePointFence ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFencePlusIndiscretePair.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (TopologyByExample.PointedFivePointFence ⊕ WithTopology Bool ⊤) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFencePlusIndiscretePair.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (TopologyByExample.PointedFivePointFence ⊕ WithTopology Bool ⊤) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFencePlusIndiscretePair.hereditaryLindelof

-- pointed-five-point-fence-plus-point, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFencePlusPoint
example : TopologyByExample.Cardinals.Unfloored.Profile (TopologyByExample.PointedFivePointFence ⊕ Unit) 7 7 4 2 4 2 := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFencePlusPoint
example : Cardinal.mk (TopologyByExample.PointedFivePointFence ⊕ Unit) = (7 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFencePlusPoint.size
example : TopologyByExample.Cardinals.Unfloored.weight (TopologyByExample.PointedFivePointFence ⊕ Unit) = (7 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFencePlusPoint.weight
example : TopologyByExample.Cardinals.Unfloored.density (TopologyByExample.PointedFivePointFence ⊕ Unit) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFencePlusPoint.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (TopologyByExample.PointedFivePointFence ⊕ Unit) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFencePlusPoint.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (TopologyByExample.PointedFivePointFence ⊕ Unit) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFencePlusPoint.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (TopologyByExample.PointedFivePointFence ⊕ Unit) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFencePlusPoint.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (TopologyByExample.PointedFivePointFence ⊕ Unit) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFencePlusPoint.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (TopologyByExample.PointedFivePointFence ⊕ Unit) = (7 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFencePlusPoint.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (TopologyByExample.PointedFivePointFence ⊕ Unit) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFencePlusPoint.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (TopologyByExample.PointedFivePointFence ⊕ Unit) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFencePlusPoint.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (TopologyByExample.PointedFivePointFence ⊕ Unit) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFencePlusPoint.spread
example : TopologyByExample.Cardinals.Unfloored.extent (TopologyByExample.PointedFivePointFence ⊕ Unit) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFencePlusPoint.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (TopologyByExample.PointedFivePointFence ⊕ Unit) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFencePlusPoint.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (TopologyByExample.PointedFivePointFence ⊕ Unit) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFencePlusPoint.hereditaryLindelof

-- pointed-five-point-fence-times-indiscrete-pair, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFenceTimesIndiscretePair
example : TopologyByExample.Cardinals.Unfloored.Profile (TopologyByExample.PointedFivePointFence × WithTopology Bool ⊤) 12 6 3 1 3 0 := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFenceTimesIndiscretePair
example : Cardinal.mk (TopologyByExample.PointedFivePointFence × WithTopology Bool ⊤) = (12 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFenceTimesIndiscretePair.size
example : TopologyByExample.Cardinals.Unfloored.weight (TopologyByExample.PointedFivePointFence × WithTopology Bool ⊤) = (6 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFenceTimesIndiscretePair.weight
example : TopologyByExample.Cardinals.Unfloored.density (TopologyByExample.PointedFivePointFence × WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFenceTimesIndiscretePair.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (TopologyByExample.PointedFivePointFence × WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFenceTimesIndiscretePair.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (TopologyByExample.PointedFivePointFence × WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFenceTimesIndiscretePair.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (TopologyByExample.PointedFivePointFence × WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFenceTimesIndiscretePair.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (TopologyByExample.PointedFivePointFence × WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFenceTimesIndiscretePair.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (TopologyByExample.PointedFivePointFence × WithTopology Bool ⊤) = (6 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFenceTimesIndiscretePair.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (TopologyByExample.PointedFivePointFence × WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFenceTimesIndiscretePair.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (TopologyByExample.PointedFivePointFence × WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFenceTimesIndiscretePair.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (TopologyByExample.PointedFivePointFence × WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFenceTimesIndiscretePair.spread
example : TopologyByExample.Cardinals.Unfloored.extent (TopologyByExample.PointedFivePointFence × WithTopology Bool ⊤) = (0 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFenceTimesIndiscretePair.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (TopologyByExample.PointedFivePointFence × WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFenceTimesIndiscretePair.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (TopologyByExample.PointedFivePointFence × WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pointedFivePointFenceTimesIndiscretePair.hereditaryLindelof

-- pseudocircle, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.pseudocircle
example : TopologyByExample.Cardinals.Unfloored.Profile TopologyByExample.Pseudocircle 4 4 2 2 2 2 := TopologyByExample.Cardinals.Unfloored.Examples.pseudocircle
example : Cardinal.mk TopologyByExample.Pseudocircle = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocircle.size
example : TopologyByExample.Cardinals.Unfloored.weight TopologyByExample.Pseudocircle = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocircle.weight
example : TopologyByExample.Cardinals.Unfloored.density TopologyByExample.Pseudocircle = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocircle.density
example : TopologyByExample.Cardinals.Unfloored.cellularity TopologyByExample.Pseudocircle = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocircle.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree TopologyByExample.Pseudocircle = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocircle.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character TopologyByExample.Pseudocircle = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocircle.character
example : TopologyByExample.Cardinals.Unfloored.piWeight TopologyByExample.Pseudocircle = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocircle.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight TopologyByExample.Pseudocircle = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocircle.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter TopologyByExample.Pseudocircle = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocircle.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness TopologyByExample.Pseudocircle = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocircle.tightness
example : TopologyByExample.Cardinals.Unfloored.spread TopologyByExample.Pseudocircle = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocircle.spread
example : TopologyByExample.Cardinals.Unfloored.extent TopologyByExample.Pseudocircle = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocircle.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity TopologyByExample.Pseudocircle = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocircle.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof TopologyByExample.Pseudocircle = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocircle.hereditaryLindelof

-- pseudocircle-plus-indiscrete-pair, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.pseudocirclePlusIndiscretePair
example : TopologyByExample.Cardinals.Unfloored.Profile (TopologyByExample.Pseudocircle ⊕ WithTopology Bool ⊤) 6 5 3 3 3 2 := TopologyByExample.Cardinals.Unfloored.Examples.pseudocirclePlusIndiscretePair
example : Cardinal.mk (TopologyByExample.Pseudocircle ⊕ WithTopology Bool ⊤) = (6 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocirclePlusIndiscretePair.size
example : TopologyByExample.Cardinals.Unfloored.weight (TopologyByExample.Pseudocircle ⊕ WithTopology Bool ⊤) = (5 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocirclePlusIndiscretePair.weight
example : TopologyByExample.Cardinals.Unfloored.density (TopologyByExample.Pseudocircle ⊕ WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocirclePlusIndiscretePair.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (TopologyByExample.Pseudocircle ⊕ WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocirclePlusIndiscretePair.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (TopologyByExample.Pseudocircle ⊕ WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocirclePlusIndiscretePair.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (TopologyByExample.Pseudocircle ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocirclePlusIndiscretePair.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (TopologyByExample.Pseudocircle ⊕ WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocirclePlusIndiscretePair.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (TopologyByExample.Pseudocircle ⊕ WithTopology Bool ⊤) = (5 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocirclePlusIndiscretePair.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (TopologyByExample.Pseudocircle ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocirclePlusIndiscretePair.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (TopologyByExample.Pseudocircle ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocirclePlusIndiscretePair.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (TopologyByExample.Pseudocircle ⊕ WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocirclePlusIndiscretePair.spread
example : TopologyByExample.Cardinals.Unfloored.extent (TopologyByExample.Pseudocircle ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocirclePlusIndiscretePair.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (TopologyByExample.Pseudocircle ⊕ WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocirclePlusIndiscretePair.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (TopologyByExample.Pseudocircle ⊕ WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocirclePlusIndiscretePair.hereditaryLindelof

-- pseudocircle-plus-point, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.pseudocirclePlusPoint
example : TopologyByExample.Cardinals.Unfloored.Profile (TopologyByExample.Pseudocircle ⊕ Unit) 5 5 3 3 3 3 := TopologyByExample.Cardinals.Unfloored.Examples.pseudocirclePlusPoint
example : Cardinal.mk (TopologyByExample.Pseudocircle ⊕ Unit) = (5 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocirclePlusPoint.size
example : TopologyByExample.Cardinals.Unfloored.weight (TopologyByExample.Pseudocircle ⊕ Unit) = (5 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocirclePlusPoint.weight
example : TopologyByExample.Cardinals.Unfloored.density (TopologyByExample.Pseudocircle ⊕ Unit) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocirclePlusPoint.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (TopologyByExample.Pseudocircle ⊕ Unit) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocirclePlusPoint.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (TopologyByExample.Pseudocircle ⊕ Unit) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocirclePlusPoint.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (TopologyByExample.Pseudocircle ⊕ Unit) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocirclePlusPoint.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (TopologyByExample.Pseudocircle ⊕ Unit) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocirclePlusPoint.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (TopologyByExample.Pseudocircle ⊕ Unit) = (5 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocirclePlusPoint.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (TopologyByExample.Pseudocircle ⊕ Unit) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocirclePlusPoint.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (TopologyByExample.Pseudocircle ⊕ Unit) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocirclePlusPoint.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (TopologyByExample.Pseudocircle ⊕ Unit) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocirclePlusPoint.spread
example : TopologyByExample.Cardinals.Unfloored.extent (TopologyByExample.Pseudocircle ⊕ Unit) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocirclePlusPoint.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (TopologyByExample.Pseudocircle ⊕ Unit) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocirclePlusPoint.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (TopologyByExample.Pseudocircle ⊕ Unit) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocirclePlusPoint.hereditaryLindelof

-- pseudocircle-times-indiscrete-pair, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.pseudocircleTimesIndiscretePair
example : TopologyByExample.Cardinals.Unfloored.Profile (TopologyByExample.Pseudocircle × WithTopology Bool ⊤) 8 4 2 2 2 0 := TopologyByExample.Cardinals.Unfloored.Examples.pseudocircleTimesIndiscretePair
example : Cardinal.mk (TopologyByExample.Pseudocircle × WithTopology Bool ⊤) = (8 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocircleTimesIndiscretePair.size
example : TopologyByExample.Cardinals.Unfloored.weight (TopologyByExample.Pseudocircle × WithTopology Bool ⊤) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocircleTimesIndiscretePair.weight
example : TopologyByExample.Cardinals.Unfloored.density (TopologyByExample.Pseudocircle × WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocircleTimesIndiscretePair.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (TopologyByExample.Pseudocircle × WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocircleTimesIndiscretePair.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (TopologyByExample.Pseudocircle × WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocircleTimesIndiscretePair.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (TopologyByExample.Pseudocircle × WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocircleTimesIndiscretePair.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (TopologyByExample.Pseudocircle × WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocircleTimesIndiscretePair.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (TopologyByExample.Pseudocircle × WithTopology Bool ⊤) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocircleTimesIndiscretePair.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (TopologyByExample.Pseudocircle × WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocircleTimesIndiscretePair.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (TopologyByExample.Pseudocircle × WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocircleTimesIndiscretePair.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (TopologyByExample.Pseudocircle × WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocircleTimesIndiscretePair.spread
example : TopologyByExample.Cardinals.Unfloored.extent (TopologyByExample.Pseudocircle × WithTopology Bool ⊤) = (0 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocircleTimesIndiscretePair.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (TopologyByExample.Pseudocircle × WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocircleTimesIndiscretePair.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (TopologyByExample.Pseudocircle × WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.pseudocircleTimesIndiscretePair.hereditaryLindelof

-- right-order-reverse-well-ordered, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.rightOrderReverseWellOrdered
example : TopologyByExample.Cardinals.Unfloored.Profile (Topology.WithUpper (Fin 3)) 3 3 1 1 1 1 := TopologyByExample.Cardinals.Unfloored.Examples.rightOrderReverseWellOrdered
example : Cardinal.mk (Topology.WithUpper (Fin 3)) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.rightOrderReverseWellOrdered.size
example : TopologyByExample.Cardinals.Unfloored.weight (Topology.WithUpper (Fin 3)) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.rightOrderReverseWellOrdered.weight
example : TopologyByExample.Cardinals.Unfloored.density (Topology.WithUpper (Fin 3)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.rightOrderReverseWellOrdered.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (Topology.WithUpper (Fin 3)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.rightOrderReverseWellOrdered.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (Topology.WithUpper (Fin 3)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.rightOrderReverseWellOrdered.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (Topology.WithUpper (Fin 3)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.rightOrderReverseWellOrdered.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (Topology.WithUpper (Fin 3)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.rightOrderReverseWellOrdered.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (Topology.WithUpper (Fin 3)) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.rightOrderReverseWellOrdered.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (Topology.WithUpper (Fin 3)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.rightOrderReverseWellOrdered.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (Topology.WithUpper (Fin 3)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.rightOrderReverseWellOrdered.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (Topology.WithUpper (Fin 3)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.rightOrderReverseWellOrdered.spread
example : TopologyByExample.Cardinals.Unfloored.extent (Topology.WithUpper (Fin 3)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.rightOrderReverseWellOrdered.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (Topology.WithUpper (Fin 3)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.rightOrderReverseWellOrdered.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (Topology.WithUpper (Fin 3)) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.rightOrderReverseWellOrdered.hereditaryLindelof

-- sierpinski-cube, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiCube
example : TopologyByExample.Cardinals.Unfloored.Profile TopologyByExample.SierpinskiCube 8 8 1 1 3 1 := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiCube
example : Cardinal.mk TopologyByExample.SierpinskiCube = (8 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiCube.size
example : TopologyByExample.Cardinals.Unfloored.weight TopologyByExample.SierpinskiCube = (8 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiCube.weight
example : TopologyByExample.Cardinals.Unfloored.density TopologyByExample.SierpinskiCube = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiCube.density
example : TopologyByExample.Cardinals.Unfloored.cellularity TopologyByExample.SierpinskiCube = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiCube.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree TopologyByExample.SierpinskiCube = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiCube.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character TopologyByExample.SierpinskiCube = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiCube.character
example : TopologyByExample.Cardinals.Unfloored.piWeight TopologyByExample.SierpinskiCube = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiCube.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight TopologyByExample.SierpinskiCube = (8 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiCube.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter TopologyByExample.SierpinskiCube = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiCube.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness TopologyByExample.SierpinskiCube = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiCube.tightness
example : TopologyByExample.Cardinals.Unfloored.spread TopologyByExample.SierpinskiCube = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiCube.spread
example : TopologyByExample.Cardinals.Unfloored.extent TopologyByExample.SierpinskiCube = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiCube.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity TopologyByExample.SierpinskiCube = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiCube.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof TopologyByExample.SierpinskiCube = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiCube.hereditaryLindelof

-- sierpinski-space, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSpace
example : TopologyByExample.Cardinals.Unfloored.Profile Prop 2 2 1 1 1 1 := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSpace
example : Cardinal.mk Prop = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSpace.size
example : TopologyByExample.Cardinals.Unfloored.weight Prop = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSpace.weight
example : TopologyByExample.Cardinals.Unfloored.density Prop = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSpace.density
example : TopologyByExample.Cardinals.Unfloored.cellularity Prop = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSpace.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree Prop = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSpace.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character Prop = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSpace.character
example : TopologyByExample.Cardinals.Unfloored.piWeight Prop = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSpace.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight Prop = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSpace.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter Prop = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSpace.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness Prop = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSpace.tightness
example : TopologyByExample.Cardinals.Unfloored.spread Prop = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSpace.spread
example : TopologyByExample.Cardinals.Unfloored.extent Prop = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSpace.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity Prop = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSpace.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof Prop = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSpace.hereditaryLindelof

-- sierpinski-space-plus-indiscrete-pair, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSpacePlusIndiscretePair
example : TopologyByExample.Cardinals.Unfloored.Profile (Prop ⊕ WithTopology Bool ⊤) 4 3 2 2 2 1 := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSpacePlusIndiscretePair
example : Cardinal.mk (Prop ⊕ WithTopology Bool ⊤) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSpacePlusIndiscretePair.size
example : TopologyByExample.Cardinals.Unfloored.weight (Prop ⊕ WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSpacePlusIndiscretePair.weight
example : TopologyByExample.Cardinals.Unfloored.density (Prop ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSpacePlusIndiscretePair.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (Prop ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSpacePlusIndiscretePair.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (Prop ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSpacePlusIndiscretePair.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (Prop ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSpacePlusIndiscretePair.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (Prop ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSpacePlusIndiscretePair.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (Prop ⊕ WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSpacePlusIndiscretePair.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (Prop ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSpacePlusIndiscretePair.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (Prop ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSpacePlusIndiscretePair.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (Prop ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSpacePlusIndiscretePair.spread
example : TopologyByExample.Cardinals.Unfloored.extent (Prop ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSpacePlusIndiscretePair.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (Prop ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSpacePlusIndiscretePair.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (Prop ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSpacePlusIndiscretePair.hereditaryLindelof

-- sierpinski-square, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquare
example : TopologyByExample.Cardinals.Unfloored.Profile (Prop × Prop) 4 4 1 1 2 1 := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquare
example : Cardinal.mk (Prop × Prop) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquare.size
example : TopologyByExample.Cardinals.Unfloored.weight (Prop × Prop) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquare.weight
example : TopologyByExample.Cardinals.Unfloored.density (Prop × Prop) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquare.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (Prop × Prop) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquare.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (Prop × Prop) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquare.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (Prop × Prop) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquare.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (Prop × Prop) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquare.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (Prop × Prop) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquare.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (Prop × Prop) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquare.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (Prop × Prop) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquare.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (Prop × Prop) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquare.spread
example : TopologyByExample.Cardinals.Unfloored.extent (Prop × Prop) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquare.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (Prop × Prop) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquare.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (Prop × Prop) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquare.hereditaryLindelof

-- sierpinski-square-plus-indiscrete-pair, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquarePlusIndiscretePair
example : TopologyByExample.Cardinals.Unfloored.Profile ((Prop × Prop) ⊕ WithTopology Bool ⊤) 6 5 2 2 3 1 := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquarePlusIndiscretePair
example : Cardinal.mk ((Prop × Prop) ⊕ WithTopology Bool ⊤) = (6 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquarePlusIndiscretePair.size
example : TopologyByExample.Cardinals.Unfloored.weight ((Prop × Prop) ⊕ WithTopology Bool ⊤) = (5 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquarePlusIndiscretePair.weight
example : TopologyByExample.Cardinals.Unfloored.density ((Prop × Prop) ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquarePlusIndiscretePair.density
example : TopologyByExample.Cardinals.Unfloored.cellularity ((Prop × Prop) ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquarePlusIndiscretePair.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree ((Prop × Prop) ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquarePlusIndiscretePair.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character ((Prop × Prop) ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquarePlusIndiscretePair.character
example : TopologyByExample.Cardinals.Unfloored.piWeight ((Prop × Prop) ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquarePlusIndiscretePair.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight ((Prop × Prop) ⊕ WithTopology Bool ⊤) = (5 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquarePlusIndiscretePair.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter ((Prop × Prop) ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquarePlusIndiscretePair.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness ((Prop × Prop) ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquarePlusIndiscretePair.tightness
example : TopologyByExample.Cardinals.Unfloored.spread ((Prop × Prop) ⊕ WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquarePlusIndiscretePair.spread
example : TopologyByExample.Cardinals.Unfloored.extent ((Prop × Prop) ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquarePlusIndiscretePair.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity ((Prop × Prop) ⊕ WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquarePlusIndiscretePair.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof ((Prop × Prop) ⊕ WithTopology Bool ⊤) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquarePlusIndiscretePair.hereditaryLindelof

-- sierpinski-square-plus-point, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquarePlusPoint
example : TopologyByExample.Cardinals.Unfloored.Profile ((Prop × Prop) ⊕ Unit) 5 5 2 2 3 2 := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquarePlusPoint
example : Cardinal.mk ((Prop × Prop) ⊕ Unit) = (5 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquarePlusPoint.size
example : TopologyByExample.Cardinals.Unfloored.weight ((Prop × Prop) ⊕ Unit) = (5 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquarePlusPoint.weight
example : TopologyByExample.Cardinals.Unfloored.density ((Prop × Prop) ⊕ Unit) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquarePlusPoint.density
example : TopologyByExample.Cardinals.Unfloored.cellularity ((Prop × Prop) ⊕ Unit) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquarePlusPoint.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree ((Prop × Prop) ⊕ Unit) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquarePlusPoint.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character ((Prop × Prop) ⊕ Unit) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquarePlusPoint.character
example : TopologyByExample.Cardinals.Unfloored.piWeight ((Prop × Prop) ⊕ Unit) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquarePlusPoint.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight ((Prop × Prop) ⊕ Unit) = (5 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquarePlusPoint.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter ((Prop × Prop) ⊕ Unit) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquarePlusPoint.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness ((Prop × Prop) ⊕ Unit) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquarePlusPoint.tightness
example : TopologyByExample.Cardinals.Unfloored.spread ((Prop × Prop) ⊕ Unit) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquarePlusPoint.spread
example : TopologyByExample.Cardinals.Unfloored.extent ((Prop × Prop) ⊕ Unit) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquarePlusPoint.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity ((Prop × Prop) ⊕ Unit) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquarePlusPoint.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof ((Prop × Prop) ⊕ Unit) = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquarePlusPoint.hereditaryLindelof

-- sierpinski-square-times-indiscrete-pair, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquareTimesIndiscretePair
example : TopologyByExample.Cardinals.Unfloored.Profile ((Prop × Prop) × WithTopology Bool ⊤) 8 4 1 1 2 0 := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquareTimesIndiscretePair
example : Cardinal.mk ((Prop × Prop) × WithTopology Bool ⊤) = (8 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquareTimesIndiscretePair.size
example : TopologyByExample.Cardinals.Unfloored.weight ((Prop × Prop) × WithTopology Bool ⊤) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquareTimesIndiscretePair.weight
example : TopologyByExample.Cardinals.Unfloored.density ((Prop × Prop) × WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquareTimesIndiscretePair.density
example : TopologyByExample.Cardinals.Unfloored.cellularity ((Prop × Prop) × WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquareTimesIndiscretePair.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree ((Prop × Prop) × WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquareTimesIndiscretePair.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character ((Prop × Prop) × WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquareTimesIndiscretePair.character
example : TopologyByExample.Cardinals.Unfloored.piWeight ((Prop × Prop) × WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquareTimesIndiscretePair.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight ((Prop × Prop) × WithTopology Bool ⊤) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquareTimesIndiscretePair.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter ((Prop × Prop) × WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquareTimesIndiscretePair.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness ((Prop × Prop) × WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquareTimesIndiscretePair.tightness
example : TopologyByExample.Cardinals.Unfloored.spread ((Prop × Prop) × WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquareTimesIndiscretePair.spread
example : TopologyByExample.Cardinals.Unfloored.extent ((Prop × Prop) × WithTopology Bool ⊤) = (0 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquareTimesIndiscretePair.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity ((Prop × Prop) × WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquareTimesIndiscretePair.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof ((Prop × Prop) × WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.sierpinskiSquareTimesIndiscretePair.hereditaryLindelof

-- three-point-discrete, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.threePointDiscrete
example : TopologyByExample.Cardinals.Unfloored.Profile TopologyByExample.ThreePointDiscrete 3 3 3 3 3 3 := TopologyByExample.Cardinals.Unfloored.Examples.threePointDiscrete
example : Cardinal.mk TopologyByExample.ThreePointDiscrete = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.threePointDiscrete.size
example : TopologyByExample.Cardinals.Unfloored.weight TopologyByExample.ThreePointDiscrete = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.threePointDiscrete.weight
example : TopologyByExample.Cardinals.Unfloored.density TopologyByExample.ThreePointDiscrete = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.threePointDiscrete.density
example : TopologyByExample.Cardinals.Unfloored.cellularity TopologyByExample.ThreePointDiscrete = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.threePointDiscrete.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree TopologyByExample.ThreePointDiscrete = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.threePointDiscrete.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character TopologyByExample.ThreePointDiscrete = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.threePointDiscrete.character
example : TopologyByExample.Cardinals.Unfloored.piWeight TopologyByExample.ThreePointDiscrete = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.threePointDiscrete.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight TopologyByExample.ThreePointDiscrete = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.threePointDiscrete.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter TopologyByExample.ThreePointDiscrete = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.threePointDiscrete.piCharacter
example : TopologyByExample.Cardinals.Unfloored.pseudocharacter TopologyByExample.ThreePointDiscrete = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.threePointDiscrete.pseudocharacter (by infer_instance)
example : TopologyByExample.Cardinals.Unfloored.tightness TopologyByExample.ThreePointDiscrete = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.threePointDiscrete.tightness
example : TopologyByExample.Cardinals.Unfloored.spread TopologyByExample.ThreePointDiscrete = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.threePointDiscrete.spread
example : TopologyByExample.Cardinals.Unfloored.extent TopologyByExample.ThreePointDiscrete = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.threePointDiscrete.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity TopologyByExample.ThreePointDiscrete = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.threePointDiscrete.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof TopologyByExample.ThreePointDiscrete = (3 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.threePointDiscrete.hereditaryLindelof

-- two-indiscrete-pairs, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.twoIndiscretePairs
example : TopologyByExample.Cardinals.Unfloored.Profile (WithTopology Bool ⊤ ⊕ WithTopology Bool ⊤) 4 2 2 2 2 0 := TopologyByExample.Cardinals.Unfloored.Examples.twoIndiscretePairs
example : Cardinal.mk (WithTopology Bool ⊤ ⊕ WithTopology Bool ⊤) = (4 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.twoIndiscretePairs.size
example : TopologyByExample.Cardinals.Unfloored.weight (WithTopology Bool ⊤ ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.twoIndiscretePairs.weight
example : TopologyByExample.Cardinals.Unfloored.density (WithTopology Bool ⊤ ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.twoIndiscretePairs.density
example : TopologyByExample.Cardinals.Unfloored.cellularity (WithTopology Bool ⊤ ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.twoIndiscretePairs.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree (WithTopology Bool ⊤ ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.twoIndiscretePairs.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character (WithTopology Bool ⊤ ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.twoIndiscretePairs.character
example : TopologyByExample.Cardinals.Unfloored.piWeight (WithTopology Bool ⊤ ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.twoIndiscretePairs.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight (WithTopology Bool ⊤ ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.twoIndiscretePairs.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter (WithTopology Bool ⊤ ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.twoIndiscretePairs.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness (WithTopology Bool ⊤ ⊕ WithTopology Bool ⊤) = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.twoIndiscretePairs.tightness
example : TopologyByExample.Cardinals.Unfloored.spread (WithTopology Bool ⊤ ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.twoIndiscretePairs.spread
example : TopologyByExample.Cardinals.Unfloored.extent (WithTopology Bool ⊤ ⊕ WithTopology Bool ⊤) = (0 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.twoIndiscretePairs.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity (WithTopology Bool ⊤ ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.twoIndiscretePairs.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof (WithTopology Bool ⊤ ⊕ WithTopology Bool ⊤) = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.twoIndiscretePairs.hereditaryLindelof

-- two-point-indiscrete, without the infinite floor
assert_standard_axioms TopologyByExample.Cardinals.Unfloored.Examples.twoPointIndiscrete
example : TopologyByExample.Cardinals.Unfloored.Profile TopologyByExample.SampleTrivialResolutions.TwoPointIndiscrete 2 1 1 1 1 0 := TopologyByExample.Cardinals.Unfloored.Examples.twoPointIndiscrete
example : Cardinal.mk TopologyByExample.SampleTrivialResolutions.TwoPointIndiscrete = (2 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.twoPointIndiscrete.size
example : TopologyByExample.Cardinals.Unfloored.weight TopologyByExample.SampleTrivialResolutions.TwoPointIndiscrete = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.twoPointIndiscrete.weight
example : TopologyByExample.Cardinals.Unfloored.density TopologyByExample.SampleTrivialResolutions.TwoPointIndiscrete = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.twoPointIndiscrete.density
example : TopologyByExample.Cardinals.Unfloored.cellularity TopologyByExample.SampleTrivialResolutions.TwoPointIndiscrete = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.twoPointIndiscrete.cellularity
example : TopologyByExample.Cardinals.Unfloored.lindelofDegree TopologyByExample.SampleTrivialResolutions.TwoPointIndiscrete = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.twoPointIndiscrete.lindelofDegree
example : TopologyByExample.Cardinals.Unfloored.character TopologyByExample.SampleTrivialResolutions.TwoPointIndiscrete = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.twoPointIndiscrete.character
example : TopologyByExample.Cardinals.Unfloored.piWeight TopologyByExample.SampleTrivialResolutions.TwoPointIndiscrete = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.twoPointIndiscrete.piWeight
example : TopologyByExample.Cardinals.Unfloored.networkWeight TopologyByExample.SampleTrivialResolutions.TwoPointIndiscrete = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.twoPointIndiscrete.networkWeight
example : TopologyByExample.Cardinals.Unfloored.piCharacter TopologyByExample.SampleTrivialResolutions.TwoPointIndiscrete = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.twoPointIndiscrete.piCharacter
example : TopologyByExample.Cardinals.Unfloored.tightness TopologyByExample.SampleTrivialResolutions.TwoPointIndiscrete = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.twoPointIndiscrete.tightness
example : TopologyByExample.Cardinals.Unfloored.spread TopologyByExample.SampleTrivialResolutions.TwoPointIndiscrete = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.twoPointIndiscrete.spread
example : TopologyByExample.Cardinals.Unfloored.extent TopologyByExample.SampleTrivialResolutions.TwoPointIndiscrete = (0 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.twoPointIndiscrete.extent
example : TopologyByExample.Cardinals.Unfloored.hereditaryDensity TopologyByExample.SampleTrivialResolutions.TwoPointIndiscrete = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.twoPointIndiscrete.hereditaryDensity
example : TopologyByExample.Cardinals.Unfloored.hereditaryLindelof TopologyByExample.SampleTrivialResolutions.TwoPointIndiscrete = (1 : Cardinal) := TopologyByExample.Cardinals.Unfloored.Examples.twoPointIndiscrete.hereditaryLindelof


end TopologyByExample.Generated.ContentCheck.CardinalFunctions
