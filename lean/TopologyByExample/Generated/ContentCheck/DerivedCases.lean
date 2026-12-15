/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Prelude
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CoreCardinalityTransfers
public import TopologyByExample.Operators.CoreOnePointTransfers
public import TopologyByExample.Operators.CorePowerTransfers
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.GapTransfers
public import TopologyByExample.Operators.HedgehogCone
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SmythPowerdomain.Rat
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.ClubFan
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DieudonnePlankCardinality
public import TopologyByExample.Spaces.DiscreteAlephOmega
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DispersionCardinality
public import TopologyByExample.Spaces.DispersionTailRudinDowker
public import TopologyByExample.Spaces.FortissimoCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanInitial
public import TopologyByExample.Spaces.FranklinRajagopalanPower
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.KnasterRudinBouquet
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LexicographicDowkerCone
public import TopologyByExample.Spaces.LexicographicIntegerOmegaOne
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NoetherianTests
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OmegaOneTimesSuccessor
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.RudinBoxHomeomorphisms
public import TopologyByExample.Spaces.RudinPart01
public import TopologyByExample.Spaces.RudinPart02
public import TopologyByExample.Spaces.RudinPart03
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.StationaryStaircase
public import TopologyByExample.Spaces.TsabanDSpace
public import TopologyByExample.Spaces.TychonoffPlank
public import TopologyByExample.Spaces.UltrafilterCorkscrewTreeSpaces
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BlockPermutations
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.BouquetClassical
public import TopologyByExample.Theorems.BouquetClassicalProfiles
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CardinalArithmeticCases
public import TopologyByExample.Theorems.CardinalityAlephOne
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ChartCardinality
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
public import TopologyByExample.Theorems.CompactHausdorffBatch4ZfcTheorems
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactHausdorffTransfers
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CompletelyNormalCoherent
public import TopologyByExample.Theorems.ConeIntegers
public import TopologyByExample.Theorems.ConnectedCardinality
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CorkscrewMillerMainClosures
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableOrdinalSpaces
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtension
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.ExactCardinalityTransfers
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.Lawrence.PressingDown
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LocalArcCardinality
public import TopologyByExample.Theorems.LocallyConnectedZeroDimensional
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MediumCluster10MainClosures
public import TopologyByExample.Theorems.MediumCluster2MainClosures
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MoreCompressions
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.NormalDimension
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.OrdinalCardinalityRemainder
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.PathlessCone
public import TopologyByExample.Theorems.PathlessConeLocal
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PiCharacterTransfers
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.RegularOpenAlgebra
public import TopologyByExample.Theorems.ResidualContinuumCardinalities
public import TopologyByExample.Theorems.SeparableCompression
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationQuotient
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SizeTwoGapResolutions
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallCardinalityLargeWeight
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechConstruction
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TailCleanup2MainClosures
public import TopologyByExample.Theorems.TowerCardinalityCases
public import TopologyByExample.Theorems.TriageBatch2Theorems
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.WeightBounds
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets
public import TopologyByExample.ForbiddenTriples.Cardinals

/-!
# Machine check of derived independent property cases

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

namespace TopologyByExample.Generated.ContentCheck.DerivedCases
set_option linter.unreachableTactic false

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cardinality-aleph-one-implies-cardinality-at-most-c» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph 1) ↦ (TopologyByExample.CardinalityAlephOne.atMostContinuum h1 : Cardinal.mk X ≤ Cardinal.continuum)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cardinality-at-most-c-implies-density-at-most-c» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ Cardinal.continuum) ↦ (TopologyByExample.SmallDensity.of_card h1 : TopologyByExample.Cardinals.density X ≤ Cardinal.continuum)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ Cardinal.continuum) (h2 : ¬(Cardinal.mk X < Cardinal.continuum)) ↦ (TopologyByExample.CompactHausdorff.cardinalityContinuum_of_le_of_not_lt h1 h2 : Cardinal.mk X = Cardinal.continuum)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cardinality-c-implies-cardinality-at-most-c» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.continuum) ↦ (TopologyByExample.CompactHausdorff.cardinalityContinuum_le h1 : Cardinal.mk X ≤ Cardinal.continuum)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.continuum) ↦ (TopologyByExample.cardinalityContinuum_not_less h1 : ¬(Cardinal.mk X < Cardinal.continuum))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.cardinality-less-than-c-implies-not-closed-discrete-continuum» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) ↦ (TopologyByExample.SizeTwoGapResolutions.not_closedDiscreteContinuum_of_cardinalityLessThanContinuum h1 : ¬(∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.closed-extension-cardinality-c» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (TopologyByExample.CoreCardinalityTransfers.cardinalityContinuum_closedExtension_iff : (Cardinal.mk (TopologyByExample.ClosedExtension X) = Cardinal.continuum) ↔ (Cardinal.mk X = Cardinal.continuum))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.closed-extension-cardinality-less-than-c» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (TopologyByExample.CoreCardinalityTransfers.cardinalityLessThanContinuum_closedExtension_iff : (Cardinal.mk (TopologyByExample.ClosedExtension X) < Cardinal.continuum) ↔ (Cardinal.mk X < Cardinal.continuum))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.completely-regular-less-than-continuum-implies-zero-dimensional» :=
  fun (X : Type _) [TopologicalSpace X] [CompletelyRegularSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) ↦ (TopologyByExample.PolishSpaces.zeroDimensional_of_completelyRegular_small h2 : ZeroDimensionalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.connected-less-than-continuum-implies-strongly-connected» :=
  fun (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) ↦ (TopologyByExample.stronglyConnectedSpace_of_preconnectedSpace_of_cardinalityLessThanContinuum h2 : TopologyByExample.StronglyConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-implies-cardinality-less-than-c» :=
  fun (X : Type _) [TopologicalSpace X] [Countable X] ↦ (TopologyByExample.countable_cardinalityLessThanContinuum : Cardinal.mk X < Cardinal.continuum)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-pi-character-well-based-t1-implies-first-countable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CountablePiCharacter X] [TopologyByExample.RadialMore.WellBased X] [T1Space X] ↦ (TopologyByExample.CountablePiCharacter.first_of_wellBased : FirstCountableTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-pi-weight-implies-countable-pi-character» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.CountablePiWeight X] ↦ (TopologyByExample.CountablePiWeight.character : TopologyByExample.CountablePiCharacter X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-countable-pi-character» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (TopologyByExample.CountablePiCharacter.power : (TopologyByExample.CountablePiCharacter (ℕ → X)) ↔ (TopologyByExample.CountablePiCharacter X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-countable-tightness» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (fun h ↦ @TopologyByExample.CorePowerTransfers.countablyTightSpace_of_pi_nat X _ h : ((TopologyByExample.CountablyTightSpace (ℕ → X)) → (TopologyByExample.CountablyTightSpace X)))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-frechet-urysohn» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (fun h ↦ @TopologyByExample.CorePowerTransfers.frechetUrysohnSpace_of_pi_nat X _ h : ((FrechetUrysohnSpace (ℕ → X)) → (FrechetUrysohnSpace X)))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-regular» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (TopologyByExample.regularSpace_pi_nat_iff : (RegularSpace (ℕ → X)) ↔ (RegularSpace X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-sequential» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (fun h ↦ @TopologyByExample.CorePowerTransfers.sequentialSpace_of_pi_nat X _ h : ((SequentialSpace (ℕ → X)) → (SequentialSpace X)))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-sequentially-compact» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (TopologyByExample.seqCompactSpace_pi_nat_iff : (SeqCompactSpace (ℕ → X)) ↔ (SeqCompactSpace X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countable-power-t1» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (TopologyByExample.t1Space_pi_nat_iff : (T1Space (ℕ → X)) ↔ (T1Space X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countably-compact-implies-countably-paracompact» :=
  fun (X : Type _) [TopologicalSpace X] [CountablyCompactSpace X] ↦ (inferInstance : TopologyByExample.CountablyParacompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.countably-compact-regular-gdelta-points-implies-first-countable» :=
  fun (X : Type _) [TopologicalSpace X] [CountablyCompactSpace X] [RegularSpace X] (h3 : ∀ x : X, IsGδ ({x} : Set X)) ↦ (TopologyByExample.firstCountable_of_countablyCompact_of_gdeltaPoints h3 : FirstCountableTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-cardinality-at-most-c-implies-separable-compression» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] (h2 : Cardinal.mk X ≤ Cardinal.continuum) ↦ (TopologyByExample.SeparableCompression.discrete h2 : TopologyByExample.SeparableCompression X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-linearly-orderable» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (TopologyByExample.discrete_linearlyOrderable : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-metrizable» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (inferInstance : TopologicalSpace.MetrizableSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.discrete-implies-scattered» :=
  fun (X : Type _) [TopologicalSpace X] [DiscreteTopology X] ↦ (inferInstance : TopologyByExample.ScatteredSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.first-countable-cardinality-at-most-c-implies-weight-at-most-c» :=
  fun (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] (h2 : Cardinal.mk X ≤ Cardinal.continuum) ↦ (TopologyByExample.firstCountable_cardAtMostContinuum_weightAtMostContinuum h2 : TopologyByExample.WeightAtMostContinuum X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.first-countable-implies-frechet-urysohn» :=
  fun (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] ↦ (inferInstance : FrechetUrysohnSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.first-countable-implies-w-space» :=
  fun (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] ↦ (TopologyByExample.WSpace.of_first : TopologyByExample.WSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.first-countable-implies-weakly-first-countable» :=
  fun (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] ↦ (TopologyByExample.RadialMore.weak_first : TopologyByExample.RadialMore.Weak X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.first-countable-implies-well-based» :=
  fun (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] ↦ (TopologyByExample.RadialMore.first : TopologyByExample.RadialMore.WellBased X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.first-countable-t1-implies-gdelta-points» :=
  fun (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] [T1Space X] ↦ (TopologyByExample.gdeltaPoints_of_firstCountable : ∀ x : X, IsGδ ({x} : Set X))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.frechet-urysohn-implies-sequential» :=
  fun (X : Type _) [TopologicalSpace X] [FrechetUrysohnSpace X] ↦ (inferInstance : SequentialSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» :=
  fun (X : Type _) [TopologicalSpace X] [T2Space X] [LocallyPathConnectedSpace X] ↦ (TopologyByExample.locallyArcConnectedSpace_of_t2_locallyPathConnected : TopologyByExample.LocallyArcConnectedSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.linearly-orderable-implies-completely-normal» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ↦ (by obtain ⟨o, h⟩ := h1; exact @OrderTopology.completelyNormalSpace X o _ h : CompletelyNormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyArcConnectedSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) ↦ (TopologyByExample.discreteTopology_of_locallyArcConnectedSpace_of_cardinalityLessThanContinuum h2 : DiscreteTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» :=
  fun (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] ↦ (TopologyByExample.perfectlyNormalSpace_of_locallyConnected_zeroDimensional : PerfectlyNormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.metrizable-implies-first-countable» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] ↦ (inferInstance : FirstCountableTopology X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.metrizable-implies-t2» :=
  fun (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] ↦ (inferInstance : T2Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.normal-pseudocompact-implies-limit-point-compact» :=
  fun (X : Type _) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.PseudocompactSpace X] ↦ (TopologyByExample.limitPointCompact_of_normalSpace_of_pseudocompactSpace : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.normal-r0-implies-completely-regular» :=
  fun (X : Type _) [TopologicalSpace X] [NormalSpace X] [R0Space X] ↦ (inferInstance : CompletelyRegularSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.one-point-compactification-cardinality-c» :=
  fun (X : Type _) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.continuum) ↦ (TopologyByExample.ExactCardinalityTransfers.onePoint h1 : Cardinal.mk (OnePoint X) = Cardinal.continuum)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.one-point-compactification-cardinality-less-than-c» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (TopologyByExample.GapTransfers.cardinalityLessThanContinuum_onePoint_iff : (Cardinal.mk (OnePoint X) < Cardinal.continuum) ↔ (Cardinal.mk X < Cardinal.continuum))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.pathless-cone-connected» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (inferInstance : ((PreconnectedSpace (TopologyByExample.PathlessCone X))))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.pathless-cone-pseudocompact-reflection» :=
  fun (X : Type _) [TopologicalSpace X] ↦ (fun h ↦ by let := h; exact TopologyByExample.PathlessCone.pseudocompactSpace_of : ((TopologyByExample.PseudocompactSpace (TopologyByExample.PathlessCone X)) → (TopologyByExample.PseudocompactSpace X)))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.perfectly-normal-implies-completely-normal» :=
  fun (X : Type _) [TopologicalSpace X] [PerfectlyNormalSpace X] ↦ (inferInstance : CompletelyNormalSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-cardinality-c» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] (h1 : Cardinal.mk X = Cardinal.continuum) (h2 : Cardinal.mk Y = Cardinal.continuum) ↦ (TopologyByExample.ExactCardinalityTransfers.prod h1 h2 : Cardinal.mk (X × Y) = Cardinal.continuum)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-cardinality-c-left-smaller-other» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] ↦ (TopologyByExample.ExactCardinalityTransfers.prod_left_less : ((Cardinal.mk X = Cardinal.continuum) → (Cardinal.mk Y < Cardinal.continuum) → (Cardinal.mk (X × Y) = Cardinal.continuum)))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-cardinality-less-than-c» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] (h1 : Cardinal.mk X < Cardinal.continuum) (h2 : Cardinal.mk Y < Cardinal.continuum) ↦ (TopologyByExample.ExactCardinalityTransfers.prod_less h1 h2 : Cardinal.mk (X × Y) < Cardinal.continuum)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.product-cardinality-less-than-c-reflects» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] ↦ (TopologyByExample.GapTransfers.cardinalityLessThanContinuum_prod_iff : (Cardinal.mk (X × Y) < Cardinal.continuum) ↔ (Cardinal.mk X < Cardinal.continuum) ∧ (Cardinal.mk Y < Cardinal.continuum))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.scattered-separable-implies-countable-pi-weight» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologicalSpace.SeparableSpace X] ↦ (TopologyByExample.CountablePiWeight.of_scattered : TopologyByExample.CountablePiWeight X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.scattered-weight-at-most-c-implies-cardinality-at-most-c» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologyByExample.WeightAtMostContinuum X] ↦ (TopologyByExample.CompactHausdorff.scattered_weightAtMostContinuum_cardAtMostContinuum : Cardinal.mk X ≤ Cardinal.continuum)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.separable-compression-implies-cardinality-at-most-c» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.SeparableCompression X] ↦ (TopologyByExample.SeparableCompression.cardinality : Cardinal.mk X ≤ Cardinal.continuum)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sequential-implies-countable-tightness» :=
  fun (X : Type _) [TopologicalSpace X] [SequentialSpace X] ↦ (TopologyByExample.CompactHausdorff.sequential_countablyTight : TopologyByExample.CountablyTightSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sequentially-compact-implies-countably-compact» :=
  fun (X : Type _) [TopologicalSpace X] [SeqCompactSpace X] ↦ (inferInstance : CountablyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.strongly-connected-implies-pseudocompact» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] ↦ (inferInstance : TopologyByExample.PseudocompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sum-cardinality-c» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] (h1 : Cardinal.mk X = Cardinal.continuum) (h2 : Cardinal.mk Y = Cardinal.continuum) ↦ (TopologyByExample.ExactCardinalityTransfers.sum h1 h2 : Cardinal.mk (X ⊕ Y) = Cardinal.continuum)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sum-cardinality-c-left-smaller-other» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] ↦ (TopologyByExample.ExactCardinalityTransfers.sum_left_less : ((Cardinal.mk X = Cardinal.continuum) → (Cardinal.mk Y < Cardinal.continuum) → (Cardinal.mk (X ⊕ Y) = Cardinal.continuum)))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sum-cardinality-less-than-c» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] ↦ (TopologyByExample.GapTransfers.cardinalityLessThanContinuum_sum_iff : (Cardinal.mk (X ⊕ Y) < Cardinal.continuum) ↔ (Cardinal.mk X < Cardinal.continuum) ∧ (Cardinal.mk Y < Cardinal.continuum))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sum-countable-tightness» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] ↦ (TopologyByExample.CompactHausdorff.countablyTightSpace_sum_iff : (TopologyByExample.CountablyTightSpace (X ⊕ Y)) ↔ (TopologyByExample.CountablyTightSpace X) ∧ (TopologyByExample.CountablyTightSpace Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sum-frechet-urysohn» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] ↦ (TopologyByExample.CompactHausdorff.sum_frechetUrysohn_iff : (FrechetUrysohnSpace (X ⊕ Y)) ↔ (FrechetUrysohnSpace X) ∧ (FrechetUrysohnSpace Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.sum-sequential» :=
  fun (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] ↦ (TopologyByExample.CompactHausdorff.sum_sequential_iff : (SequentialSpace (X ⊕ Y)) ↔ (SequentialSpace X) ∧ (SequentialSpace Y))

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.t1-implies-r0» :=
  fun (X : Type _) [TopologicalSpace X] [T1Space X] ↦ (TopologyByExample.r0Space_of_t1Space : R0Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.t1-limit-point-compact-implies-countably-compact» :=
  fun (X : Type _) [TopologicalSpace X] [T1Space X] (h2 : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) ↦ (TopologyByExample.countablyCompactSpace_of_limitPointCompact h2 : CountablyCompactSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.t2-first-countable-density-at-most-c-implies-cardinality-at-most-c» :=
  fun (X : Type _) [TopologicalSpace X] [T2Space X] [FirstCountableTopology X] (h3 : TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) ↦ (Classical.byContradiction (@TopologyByExample.ForbiddenTriples.c13_1 _ _ inferInstance inferInstance h3) : Cardinal.mk X ≤ Cardinal.continuum)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.t2-implies-t1» :=
  fun (X : Type _) [TopologicalSpace X] [T2Space X] ↦ (inferInstance : T1Space X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.t2-weakly-locally-compact-implies-regular» :=
  fun (X : Type _) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] ↦ (inferInstance : RegularSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.w-space-implies-frechet-urysohn» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.WSpace X] ↦ (TopologyByExample.WSpace.frechet : FrechetUrysohnSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.weakly-first-countable-implies-sequential» :=
  fun (X : Type _) [TopologicalSpace X] [TopologyByExample.RadialMore.Weak X] ↦ (TopologyByExample.RadialMore.sequential : SequentialSpace X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
private abbrev «conditional_rule.weakly-locally-compact-t2-gdelta-points-implies-first-countable» :=
  fun (X : Type _) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [T2Space X] (h3 : ∀ x : X, IsGδ ({x} : Set X)) ↦ (TopologyByExample.firstCountable_of_weaklyLocallyCompact_of_gdeltaPoints h3 : FirstCountableTopology X)

private theorem propLogic0 (P1 P2 : Prop) : (P1) → ((P1) → (P2)) → (P2) := by
  classical
  tauto
private theorem propLogic1 (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((P1) → (¬(P3)) → (P2)) → (P2) := by
  classical
  tauto
private theorem propLogic2 (P1 P2 : Prop) : (P2) → ((P1) → (¬(P2))) → (¬(P1)) := by
  classical
  tauto
private theorem propLogic3 (P1 P2 : Prop) : (P2) → ((P2) → (P1)) → (P1) := by
  classical
  tauto
private theorem propLogic4 (P1 P2 : Prop) : (P2) → (((P1) ↔ (P2))) → (P1) := by
  classical
  tauto
private theorem propLogic5 (P1 P2 : Prop) : (¬(P2)) → (((P1) ↔ (P2))) → (¬(P1)) := by
  classical
  tauto
private theorem propLogic6 (P1 P2 P3 : Prop) : (P2) → (P3) → ((((P2) → (P3) → (P1)))) → (P1) := by
  classical
  tauto
private theorem propLogic7 (P1 P2 P3 : Prop) : (P3) → (P1) → ((P3) → (P1) → (P2)) → (P2) := by
  classical
  tauto
private theorem propLogic8 (P1 P2 P3 : Prop) : (¬(P3)) → (((P2) ↔ (P3) ∧ (P1))) → (¬(P2)) := by
  classical
  tauto
private theorem propLogic9 (P1 P2 P3 P4 : Prop) : (P4) → (P3) → (¬(P1)) → ((P4) → (P3) → (P2) → (P1)) → (¬(P2)) := by
  classical
  tauto
private theorem propLogic10 (P1 P2 P3 : Prop) : (P2) → (P1) → ((P2) → (P1) → (P3)) → (P3) := by
  classical
  tauto
private theorem propLogic11 (P1 P2 : Prop) : (¬(P1)) → ((P2) → (P1)) → (¬(P2)) := by
  classical
  tauto
private theorem propLogic12 (P1 P2 P3 : Prop) : (P2) → (¬(P1)) → ((P2) → (P3) → (P1)) → (¬(P3)) := by
  classical
  tauto
private theorem propLogic13 (P1 P2 P3 : Prop) : (¬(P3)) → (¬(P2)) → ((P1) → (¬(P3)) → (P2)) → (¬(P1)) := by
  classical
  tauto
private theorem propLogic14 (P1 P2 P3 : Prop) : (P1) → (P3) → ((((P1) → (P3) → (P2)))) → (P2) := by
  classical
  tauto
private theorem propLogic15 (P1 P2 P3 : Prop) : (P1) → (P3) → (((P2) ↔ (P1) ∧ (P3))) → (P2) := by
  classical
  tauto
private theorem propLogic16 (P1 P2 P3 : Prop) : (¬(P1)) → (((P2) ↔ (P1) ∧ (P3))) → (¬(P2)) := by
  classical
  tauto
private theorem propLogic17 (P1 P2 P3 : Prop) : (P2) → (P1) → (((P3) ↔ (P2) ∧ (P1))) → (P3) := by
  classical
  tauto
private theorem propLogic18 (P1 P2 P3 : Prop) : (¬(P2)) → (((P3) ↔ (P2) ∧ (P1))) → (¬(P3)) := by
  classical
  tauto
private theorem propLogic19 (P1 P2 : Prop) : (¬(P1)) → ((((P2) → (P1)))) → (¬(P2)) := by
  classical
  tauto
private theorem propLogic20 (P1 P2 : Prop) : (P1) → (((P2) ↔ (P1))) → (P2) := by
  classical
  tauto
private theorem propLogic21 (P1 P2 P3 : Prop) : (P1) → (P3) → ((P1) → (P3) → (P2)) → (P2) := by
  classical
  tauto
private theorem propLogic22 (P1 P2 P3 : Prop) : (P2) → (P3) → ((P2) → (P3) → (P1)) → (P1) := by
  classical
  tauto
private theorem propLogic23 (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (¬(P2)) → ((P1) → (P4) → (P3) → (P2)) → (¬(P3)) := by
  classical
  tauto
private theorem propLogic24 (P1 P2 P3 P4 : Prop) : (P1) → (P3) → (¬(P2)) → ((P1) → (P4) → (P3) → (P2)) → (¬(P4)) := by
  classical
  tauto
private theorem propLogic25 (P1 P2 P3 : Prop) : (P3) → (P2) → (((P1) ↔ (P3) ∧ (P2))) → (P1) := by
  classical
  tauto
private theorem propLogic26 (P1 P2 P3 : Prop) : (¬(P3)) → (((P1) ↔ (P3) ∧ (P2))) → (¬(P1)) := by
  classical
  tauto
private theorem propLogic27 (P1 : Prop) : ((((P1)))) → (P1) := by
  classical
  tauto
private theorem propLogic28 (P1 P2 : Prop) : (¬(P2)) → ((P1) → (P2)) → (¬(P1)) := by
  classical
  tauto
private theorem propLogic29 (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P3) → (P2) → (P1)) → (¬(P2)) := by
  classical
  tauto
private theorem propLogic30 (P1 P2 : Prop) : (¬(P2)) → ((((P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto
private theorem propLogic31 (P1 P2 P3 : Prop) : (P2) → (¬(P3)) → ((P2) → (P1) → (P3)) → (¬(P1)) := by
  classical
  tauto
private theorem propLogic32 (P1 P2 : Prop) : (P1) → (P1) → ((P1) → (P1) → (P2)) → (P2) := by
  classical
  tauto
private theorem propLogic33 (P1 P2 : Prop) : (P1) → (P1) → (((P2) ↔ (P1) ∧ (P1))) → (P2) := by
  classical
  tauto
private theorem propLogic34 (P1 P2 : Prop) : (¬(P1)) → (((P2) ↔ (P1) ∧ (P1))) → (¬(P2)) := by
  classical
  tauto
private theorem propLogic35 (P1 P2 P3 : Prop) : (P3) → (P2) → ((P3) → (P2) → (P1)) → (P1) := by
  classical
  tauto
private theorem propLogic36 (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((P3) → (P1) → (P2)) → (¬(P1)) := by
  classical
  tauto
private theorem propLogic37 (P1 P2 P3 : Prop) : (P1) → (¬(P2)) → ((P1) → (P3) → (P2)) → (¬(P3)) := by
  classical
  tauto


/-! ## Derived independent cases -/

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of club-fan/cardinality-c under ch: true
example (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.ClubFan ℕ) = Cardinal.continuum := by
  classical
  have h3 : Cardinal.mk (TopologyByExample.ClubFan ℕ) = Cardinal.aleph 1 := TopologyByExample.ClubFan.mk_eq_aleph_one
  have h4 : (Cardinal.mk (TopologyByExample.ClubFan ℕ) = Cardinal.aleph 1) → (Cardinal.mk (TopologyByExample.ClubFan ℕ) ≤ Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.ClubFan ℕ
    intro h1
    exact («conditional_rule.cardinality-aleph-one-implies-cardinality-at-most-c» (X := X) (h1 := h1) : Cardinal.mk (TopologyByExample.ClubFan ℕ) ≤ Cardinal.continuum)
  have h2 : Cardinal.mk (TopologyByExample.ClubFan ℕ) ≤ Cardinal.continuum := propLogic0 (Cardinal.mk (TopologyByExample.ClubFan ℕ) = Cardinal.aleph 1) (Cardinal.mk (TopologyByExample.ClubFan ℕ) ≤ Cardinal.continuum) h3 h4
  have h5 : ¬(Cardinal.mk (TopologyByExample.ClubFan ℕ) < Cardinal.continuum) := (show (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk (TopologyByExample.ClubFan ℕ) < Cardinal.continuum)) from TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.ClubFan.mk_eq_aleph_one) branchAxiom1
  have h6 : (Cardinal.mk (TopologyByExample.ClubFan ℕ) ≤ Cardinal.continuum) → (¬(Cardinal.mk (TopologyByExample.ClubFan ℕ) < Cardinal.continuum)) → (Cardinal.mk (TopologyByExample.ClubFan ℕ) = Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.ClubFan ℕ
    intro h1 h2
    exact («conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := X) (h1 := h1) (h2 := h2) : Cardinal.mk (TopologyByExample.ClubFan ℕ) = Cardinal.continuum)
  have h1 : Cardinal.mk (TopologyByExample.ClubFan ℕ) = Cardinal.continuum := propLogic1 (Cardinal.mk (TopologyByExample.ClubFan ℕ) ≤ Cardinal.continuum) (Cardinal.mk (TopologyByExample.ClubFan ℕ) = Cardinal.continuum) (Cardinal.mk (TopologyByExample.ClubFan ℕ) < Cardinal.continuum) h2 h5 h6
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of club-fan/cardinality-c under ~ch: false
example (branchAxiom1 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(Cardinal.mk (TopologyByExample.ClubFan ℕ) = Cardinal.continuum) := by
  classical
  have h2 : Cardinal.mk (TopologyByExample.ClubFan ℕ) < Cardinal.continuum := (TopologyByExample.ClubFan.mk_lt_continuum) branchAxiom1
  have h3 : (Cardinal.mk (TopologyByExample.ClubFan ℕ) = Cardinal.continuum) → (¬(Cardinal.mk (TopologyByExample.ClubFan ℕ) < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.ClubFan ℕ
    intro h1
    exact («conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := X) (h1 := h1) : ¬(Cardinal.mk (TopologyByExample.ClubFan ℕ) < Cardinal.continuum))
  have h1 : ¬(Cardinal.mk (TopologyByExample.ClubFan ℕ) = Cardinal.continuum) := propLogic2 (Cardinal.mk (TopologyByExample.ClubFan ℕ) = Cardinal.continuum) (Cardinal.mk (TopologyByExample.ClubFan ℕ) < Cardinal.continuum) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of compact-franklin-rajagopalan/cardinality-c under tower-number-continuum: true
example (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.continuum) : Cardinal.mk TopologyByExample.CompactFranklinRajagopalan = Cardinal.continuum := by
  classical
  have h2 : Cardinal.mk TopologyByExample.FranklinRajagopalan = Cardinal.continuum := (show (TopologyByExample.towerNumber = Cardinal.continuum) → (Cardinal.mk TopologyByExample.FranklinRajagopalan = Cardinal.continuum) from TopologyByExample.TowerCardinalityCases.continuum TopologyByExample.ResidualContinuumCardinalities.franklinRajagopalan_cardinal) branchAxiom1
  have h3 : (Cardinal.mk TopologyByExample.FranklinRajagopalan = Cardinal.continuum) → (Cardinal.mk TopologyByExample.CompactFranklinRajagopalan = Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    intro h1
    exact («conditional_rule.one-point-compactification-cardinality-c» (X := X) (h1 := h1) : Cardinal.mk TopologyByExample.CompactFranklinRajagopalan = Cardinal.continuum)
  have h1 : Cardinal.mk TopologyByExample.CompactFranklinRajagopalan = Cardinal.continuum := propLogic3 (Cardinal.mk TopologyByExample.CompactFranklinRajagopalan = Cardinal.continuum) (Cardinal.mk TopologyByExample.FranklinRajagopalan = Cardinal.continuum) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of compact-franklin-rajagopalan/cardinality-c under ~tower-number-continuum: false
example (branchAxiom1 : ¬(TopologyByExample.towerNumber = Cardinal.continuum)) : ¬(Cardinal.mk TopologyByExample.CompactFranklinRajagopalan = Cardinal.continuum) := by
  classical
  have h3 : Cardinal.mk TopologyByExample.FranklinRajagopalan < Cardinal.continuum := (show (¬(TopologyByExample.towerNumber = Cardinal.continuum)) → (Cardinal.mk TopologyByExample.FranklinRajagopalan < Cardinal.continuum) from TopologyByExample.TowerCardinalityCases.less TopologyByExample.ResidualContinuumCardinalities.franklinRajagopalan_cardinal) branchAxiom1
  have h4 : ((Cardinal.mk TopologyByExample.CompactFranklinRajagopalan < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.FranklinRajagopalan < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    exact («conditional_rule.one-point-compactification-cardinality-less-than-c» (X := X) : (Cardinal.mk TopologyByExample.CompactFranklinRajagopalan < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.FranklinRajagopalan < Cardinal.continuum))
  have h2 : Cardinal.mk TopologyByExample.CompactFranklinRajagopalan < Cardinal.continuum := propLogic4 (Cardinal.mk TopologyByExample.CompactFranklinRajagopalan < Cardinal.continuum) (Cardinal.mk TopologyByExample.FranklinRajagopalan < Cardinal.continuum) h3 h4
  have h5 : (Cardinal.mk TopologyByExample.CompactFranklinRajagopalan = Cardinal.continuum) → (¬(Cardinal.mk TopologyByExample.CompactFranklinRajagopalan < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.CompactFranklinRajagopalan
    intro h1
    exact («conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := X) (h1 := h1) : ¬(Cardinal.mk TopologyByExample.CompactFranklinRajagopalan < Cardinal.continuum))
  have h1 : ¬(Cardinal.mk TopologyByExample.CompactFranklinRajagopalan = Cardinal.continuum) := propLogic2 (Cardinal.mk TopologyByExample.CompactFranklinRajagopalan = Cardinal.continuum) (Cardinal.mk TopologyByExample.CompactFranklinRajagopalan < Cardinal.continuum) h2 h5
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of compact-franklin-rajagopalan/cardinality-less-than-c under tower-number-continuum: false
example (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.continuum) : ¬(Cardinal.mk TopologyByExample.CompactFranklinRajagopalan < Cardinal.continuum) := by
  classical
  have h2 : ¬(Cardinal.mk TopologyByExample.FranklinRajagopalan < Cardinal.continuum) := (show (TopologyByExample.towerNumber = Cardinal.continuum) → (¬(Cardinal.mk TopologyByExample.FranklinRajagopalan < Cardinal.continuum)) from TopologyByExample.TowerCardinalityCases.not_less TopologyByExample.ResidualContinuumCardinalities.franklinRajagopalan_cardinal) branchAxiom1
  have h3 : ((Cardinal.mk TopologyByExample.CompactFranklinRajagopalan < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.FranklinRajagopalan < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    exact («conditional_rule.one-point-compactification-cardinality-less-than-c» (X := X) : (Cardinal.mk TopologyByExample.CompactFranklinRajagopalan < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.FranklinRajagopalan < Cardinal.continuum))
  have h1 : ¬(Cardinal.mk TopologyByExample.CompactFranklinRajagopalan < Cardinal.continuum) := propLogic5 (Cardinal.mk TopologyByExample.CompactFranklinRajagopalan < Cardinal.continuum) (Cardinal.mk TopologyByExample.FranklinRajagopalan < Cardinal.continuum) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of compact-franklin-rajagopalan/cardinality-less-than-c under ~tower-number-continuum: true
example (branchAxiom1 : ¬(TopologyByExample.towerNumber = Cardinal.continuum)) : Cardinal.mk TopologyByExample.CompactFranklinRajagopalan < Cardinal.continuum := by
  classical
  have h2 : Cardinal.mk TopologyByExample.FranklinRajagopalan < Cardinal.continuum := (show (¬(TopologyByExample.towerNumber = Cardinal.continuum)) → (Cardinal.mk TopologyByExample.FranklinRajagopalan < Cardinal.continuum) from TopologyByExample.TowerCardinalityCases.less TopologyByExample.ResidualContinuumCardinalities.franklinRajagopalan_cardinal) branchAxiom1
  have h3 : ((Cardinal.mk TopologyByExample.CompactFranklinRajagopalan < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.FranklinRajagopalan < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    exact («conditional_rule.one-point-compactification-cardinality-less-than-c» (X := X) : (Cardinal.mk TopologyByExample.CompactFranklinRajagopalan < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.FranklinRajagopalan < Cardinal.continuum))
  have h1 : Cardinal.mk TopologyByExample.CompactFranklinRajagopalan < Cardinal.continuum := propLogic4 (Cardinal.mk TopologyByExample.CompactFranklinRajagopalan < Cardinal.continuum) (Cardinal.mk TopologyByExample.FranklinRajagopalan < Cardinal.continuum) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of dieudonne-plank-aleph-one/cardinality-c under ch: true
example (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk TopologyByExample.DieudonnePlankCardinality.AlephOnePlank = Cardinal.continuum := by
  classical
  have h2 : Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) = Cardinal.continuum := (TopologyByExample.FortissimoCardinalities.alephOne_continuum_of_ch) branchAxiom1
  have h5 : Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := TopologyByExample.OrdinalSpace.countable_Iio_omega0_add_one
  have h4 : Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := (by
  let α := (Ordinal.omega0 + 1 : Ordinal.{0})
  let h_countable := h5
  exact (inferInstance))
  have h6 : (Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum) := by
    clear * -
    let X : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1
    let : Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h1
    exact («conditional_rule.countable-implies-cardinality-less-than-c» (X := X) : Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum)
  have h3 : Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum := propLogic3 (Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum) (Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) h4 h6
  have h8 : Ordinal.omega0 < ((Ordinal.omega0 + 1 : Ordinal.{0})) := TopologyByExample.OrdinalSpace.omega0_lt_omega0_add_one
  have h7 : Nonempty (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := (by
  let α := (Ordinal.omega0 + 1 : Ordinal.{0})
  let h_above_omega := h8
  exact (⟨⟨0, Ordinal.omega0_pos.trans h_above_omega⟩⟩))
  have h9 : (((Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) = Cardinal.continuum) → (Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum) → (Cardinal.mk TopologyByExample.DieudonnePlankCardinality.AlephOnePlank = Cardinal.continuum))) := by
    clear * - h7
    let X : Type _ := TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne
    let Y : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    let : Nonempty (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h7
    exact («conditional_rule.product-cardinality-c-left-smaller-other» (X := X) (Y := Y) : ((Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) = Cardinal.continuum) → (Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum) → (Cardinal.mk TopologyByExample.DieudonnePlankCardinality.AlephOnePlank = Cardinal.continuum)))
  have h1 : Cardinal.mk TopologyByExample.DieudonnePlankCardinality.AlephOnePlank = Cardinal.continuum := propLogic6 (Cardinal.mk TopologyByExample.DieudonnePlankCardinality.AlephOnePlank = Cardinal.continuum) (Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) = Cardinal.continuum) (Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum) h2 h3 h9
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of dieudonne-plank-aleph-one/cardinality-c under ~ch: false
example (branchAxiom1 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(Cardinal.mk TopologyByExample.DieudonnePlankCardinality.AlephOnePlank = Cardinal.continuum) := by
  classical
  have h3 : Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) < Cardinal.continuum := (TopologyByExample.FortissimoCardinalities.alephOne_less_of_not_ch) branchAxiom1
  have h6 : Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := TopologyByExample.OrdinalSpace.countable_Iio_omega0_add_one
  have h5 : Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := (by
  let α := (Ordinal.omega0 + 1 : Ordinal.{0})
  let h_countable := h6
  exact (inferInstance))
  have h7 : (Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum) := by
    clear * -
    let X : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1
    let : Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h1
    exact («conditional_rule.countable-implies-cardinality-less-than-c» (X := X) : Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum)
  have h4 : Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum := propLogic3 (Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum) (Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) h5 h7
  have h8 : (Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) < Cardinal.continuum) → (Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum) → (Cardinal.mk TopologyByExample.DieudonnePlankCardinality.AlephOnePlank < Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne
    let Y : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2
    exact («conditional_rule.product-cardinality-less-than-c» (X := X) (Y := Y) (h1 := h1) (h2 := h2) : Cardinal.mk TopologyByExample.DieudonnePlankCardinality.AlephOnePlank < Cardinal.continuum)
  have h2 : Cardinal.mk TopologyByExample.DieudonnePlankCardinality.AlephOnePlank < Cardinal.continuum := propLogic7 (Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum) (Cardinal.mk TopologyByExample.DieudonnePlankCardinality.AlephOnePlank < Cardinal.continuum) (Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) < Cardinal.continuum) h3 h4 h8
  have h9 : (Cardinal.mk TopologyByExample.DieudonnePlankCardinality.AlephOnePlank = Cardinal.continuum) → (¬(Cardinal.mk TopologyByExample.DieudonnePlankCardinality.AlephOnePlank < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.DieudonnePlankCardinality.AlephOnePlank
    intro h1
    exact («conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := X) (h1 := h1) : ¬(Cardinal.mk TopologyByExample.DieudonnePlankCardinality.AlephOnePlank < Cardinal.continuum))
  have h1 : ¬(Cardinal.mk TopologyByExample.DieudonnePlankCardinality.AlephOnePlank = Cardinal.continuum) := propLogic2 (Cardinal.mk TopologyByExample.DieudonnePlankCardinality.AlephOnePlank = Cardinal.continuum) (Cardinal.mk TopologyByExample.DieudonnePlankCardinality.AlephOnePlank < Cardinal.continuum) h2 h9
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of dieudonne-plank-aleph-one/cardinality-less-than-c under ch: false
example (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(Cardinal.mk TopologyByExample.DieudonnePlankCardinality.AlephOnePlank < Cardinal.continuum) := by
  classical
  have h2 : ¬(Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) < Cardinal.continuum) := (TopologyByExample.FortissimoCardinalities.alephOne_not_less_of_ch) branchAxiom1
  have h3 : Nonempty (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := (by
  let X := TopologyByExample.FortissimoCardinalities.AlephOne
  exact (inferInstance))
  have h5 : Ordinal.omega0 < ((Ordinal.omega0 + 1 : Ordinal.{0})) := TopologyByExample.OrdinalSpace.omega0_lt_omega0_add_one
  have h4 : Nonempty (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := (by
  let α := (Ordinal.omega0 + 1 : Ordinal.{0})
  let h_above_omega := h5
  exact (⟨⟨0, Ordinal.omega0_pos.trans h_above_omega⟩⟩))
  have h6 : ((Cardinal.mk TopologyByExample.DieudonnePlankCardinality.AlephOnePlank < Cardinal.continuum) ↔ (Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) < Cardinal.continuum) ∧ (Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum)) := by
    clear * - h3 h4
    let X : Type _ := TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne
    let Y : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    let : Nonempty (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := h3
    let : Nonempty (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h4
    exact («conditional_rule.product-cardinality-less-than-c-reflects» (X := X) (Y := Y) : (Cardinal.mk TopologyByExample.DieudonnePlankCardinality.AlephOnePlank < Cardinal.continuum) ↔ (Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) < Cardinal.continuum) ∧ (Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum))
  have h1 : ¬(Cardinal.mk TopologyByExample.DieudonnePlankCardinality.AlephOnePlank < Cardinal.continuum) := propLogic8 (Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum) (Cardinal.mk TopologyByExample.DieudonnePlankCardinality.AlephOnePlank < Cardinal.continuum) (Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) < Cardinal.continuum) h2 h6
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of dieudonne-plank-aleph-one/cardinality-less-than-c under ~ch: true
example (branchAxiom1 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Cardinal.mk TopologyByExample.DieudonnePlankCardinality.AlephOnePlank < Cardinal.continuum := by
  classical
  have h2 : Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) < Cardinal.continuum := (TopologyByExample.FortissimoCardinalities.alephOne_less_of_not_ch) branchAxiom1
  have h5 : Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := TopologyByExample.OrdinalSpace.countable_Iio_omega0_add_one
  have h4 : Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := (by
  let α := (Ordinal.omega0 + 1 : Ordinal.{0})
  let h_countable := h5
  exact (inferInstance))
  have h6 : (Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum) := by
    clear * -
    let X : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1
    let : Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h1
    exact («conditional_rule.countable-implies-cardinality-less-than-c» (X := X) : Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum)
  have h3 : Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum := propLogic3 (Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum) (Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) h4 h6
  have h7 : (Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) < Cardinal.continuum) → (Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum) → (Cardinal.mk TopologyByExample.DieudonnePlankCardinality.AlephOnePlank < Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne
    let Y : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2
    exact («conditional_rule.product-cardinality-less-than-c» (X := X) (Y := Y) (h1 := h1) (h2 := h2) : Cardinal.mk TopologyByExample.DieudonnePlankCardinality.AlephOnePlank < Cardinal.continuum)
  have h1 : Cardinal.mk TopologyByExample.DieudonnePlankCardinality.AlephOnePlank < Cardinal.continuum := propLogic7 (Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum) (Cardinal.mk TopologyByExample.DieudonnePlankCardinality.AlephOnePlank < Cardinal.continuum) (Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) < Cardinal.continuum) h2 h3 h7
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of discrete-aleph-omega/density-at-most-c under continuum-at-least-aleph-omega: true
example (branchAxiom1 : Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) : TopologyByExample.Cardinals.density TopologyByExample.DiscreteAlephOmega.Space ≤ Cardinal.continuum := by
  classical
  have h2 : Cardinal.mk TopologyByExample.DiscreteAlephOmega.Space ≤ Cardinal.continuum := (TopologyByExample.DiscreteAlephOmega.le) branchAxiom1
  have h3 : (Cardinal.mk TopologyByExample.DiscreteAlephOmega.Space ≤ Cardinal.continuum) → (TopologyByExample.Cardinals.density TopologyByExample.DiscreteAlephOmega.Space ≤ Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.DiscreteAlephOmega.Space
    intro h1
    exact («conditional_rule.cardinality-at-most-c-implies-density-at-most-c» (X := X) (h1 := h1) : TopologyByExample.Cardinals.density TopologyByExample.DiscreteAlephOmega.Space ≤ Cardinal.continuum)
  have h1 : TopologyByExample.Cardinals.density TopologyByExample.DiscreteAlephOmega.Space ≤ Cardinal.continuum := propLogic0 (Cardinal.mk TopologyByExample.DiscreteAlephOmega.Space ≤ Cardinal.continuum) (TopologyByExample.Cardinals.density TopologyByExample.DiscreteAlephOmega.Space ≤ Cardinal.continuum) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of discrete-aleph-omega/density-at-most-c under ~continuum-at-least-aleph-omega: false
example (branchAxiom1 : ¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum)) : ¬(TopologyByExample.Cardinals.density TopologyByExample.DiscreteAlephOmega.Space ≤ Cardinal.continuum) := by
  classical
  have h4 : DiscreteTopology TopologyByExample.DiscreteAlephOmega.Space := (by
  let X := TopologyByExample.DiscreteAlephOmega.Space
  exact (inferInstance))
  have h5 : (DiscreteTopology TopologyByExample.DiscreteAlephOmega.Space) → (TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteAlephOmega.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.DiscreteAlephOmega.Space
    intro h1
    let : DiscreteTopology TopologyByExample.DiscreteAlephOmega.Space := h1
    exact («conditional_rule.discrete-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteAlephOmega.Space)
  have h3 : TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteAlephOmega.Space := propLogic0 (DiscreteTopology TopologyByExample.DiscreteAlephOmega.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteAlephOmega.Space) h4 h5
  have h6 : (TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteAlephOmega.Space) → (T2Space TopologyByExample.DiscreteAlephOmega.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.DiscreteAlephOmega.Space
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteAlephOmega.Space := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space TopologyByExample.DiscreteAlephOmega.Space)
  have h2 : T2Space TopologyByExample.DiscreteAlephOmega.Space := propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteAlephOmega.Space) (T2Space TopologyByExample.DiscreteAlephOmega.Space) h3 h6
  have h8 : (TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteAlephOmega.Space) → (FirstCountableTopology TopologyByExample.DiscreteAlephOmega.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.DiscreteAlephOmega.Space
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteAlephOmega.Space := h1
    exact («conditional_rule.metrizable-implies-first-countable» (X := X) : FirstCountableTopology TopologyByExample.DiscreteAlephOmega.Space)
  have h7 : FirstCountableTopology TopologyByExample.DiscreteAlephOmega.Space := propLogic3 (FirstCountableTopology TopologyByExample.DiscreteAlephOmega.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteAlephOmega.Space) h3 h8
  have h9 : ¬(Cardinal.mk TopologyByExample.DiscreteAlephOmega.Space ≤ Cardinal.continuum) := (TopologyByExample.DiscreteAlephOmega.not_le) branchAxiom1
  have h10 : (T2Space TopologyByExample.DiscreteAlephOmega.Space) → (FirstCountableTopology TopologyByExample.DiscreteAlephOmega.Space) → (TopologyByExample.Cardinals.density TopologyByExample.DiscreteAlephOmega.Space ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.DiscreteAlephOmega.Space ≤ Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.DiscreteAlephOmega.Space
    intro h1 h2 h3
    let : T2Space TopologyByExample.DiscreteAlephOmega.Space := h1
    let : FirstCountableTopology TopologyByExample.DiscreteAlephOmega.Space := h2
    exact («conditional_rule.t2-first-countable-density-at-most-c-implies-cardinality-at-most-c» (X := X) (h3 := h3) : Cardinal.mk TopologyByExample.DiscreteAlephOmega.Space ≤ Cardinal.continuum)
  have h1 : ¬(TopologyByExample.Cardinals.density TopologyByExample.DiscreteAlephOmega.Space ≤ Cardinal.continuum) := propLogic9 (Cardinal.mk TopologyByExample.DiscreteAlephOmega.Space ≤ Cardinal.continuum) (TopologyByExample.Cardinals.density TopologyByExample.DiscreteAlephOmega.Space ≤ Cardinal.continuum) (FirstCountableTopology TopologyByExample.DiscreteAlephOmega.Space) (T2Space TopologyByExample.DiscreteAlephOmega.Space) h2 h7 h9 h10
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of discrete-aleph-omega/separable-compression under continuum-at-least-aleph-omega: true
example (branchAxiom1 : Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) : TopologyByExample.SeparableCompression TopologyByExample.DiscreteAlephOmega.Space := by
  classical
  have h2 : DiscreteTopology TopologyByExample.DiscreteAlephOmega.Space := (by
  let X := TopologyByExample.DiscreteAlephOmega.Space
  exact (inferInstance))
  have h3 : Cardinal.mk TopologyByExample.DiscreteAlephOmega.Space ≤ Cardinal.continuum := (TopologyByExample.DiscreteAlephOmega.le) branchAxiom1
  have h4 : (DiscreteTopology TopologyByExample.DiscreteAlephOmega.Space) → (Cardinal.mk TopologyByExample.DiscreteAlephOmega.Space ≤ Cardinal.continuum) → (TopologyByExample.SeparableCompression TopologyByExample.DiscreteAlephOmega.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.DiscreteAlephOmega.Space
    intro h1 h2
    let : DiscreteTopology TopologyByExample.DiscreteAlephOmega.Space := h1
    exact («conditional_rule.discrete-cardinality-at-most-c-implies-separable-compression» (X := X) (h2 := h2) : TopologyByExample.SeparableCompression TopologyByExample.DiscreteAlephOmega.Space)
  have h1 : TopologyByExample.SeparableCompression TopologyByExample.DiscreteAlephOmega.Space := propLogic10 (Cardinal.mk TopologyByExample.DiscreteAlephOmega.Space ≤ Cardinal.continuum) (DiscreteTopology TopologyByExample.DiscreteAlephOmega.Space) (TopologyByExample.SeparableCompression TopologyByExample.DiscreteAlephOmega.Space) h2 h3 h4
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of discrete-aleph-omega/separable-compression under ~continuum-at-least-aleph-omega: false
example (branchAxiom1 : ¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum)) : ¬(TopologyByExample.SeparableCompression TopologyByExample.DiscreteAlephOmega.Space) := by
  classical
  have h2 : ¬(Cardinal.mk TopologyByExample.DiscreteAlephOmega.Space ≤ Cardinal.continuum) := (TopologyByExample.DiscreteAlephOmega.not_le) branchAxiom1
  have h3 : (TopologyByExample.SeparableCompression TopologyByExample.DiscreteAlephOmega.Space) → (Cardinal.mk TopologyByExample.DiscreteAlephOmega.Space ≤ Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.DiscreteAlephOmega.Space
    intro h1
    let : TopologyByExample.SeparableCompression TopologyByExample.DiscreteAlephOmega.Space := h1
    exact («conditional_rule.separable-compression-implies-cardinality-at-most-c» (X := X) : Cardinal.mk TopologyByExample.DiscreteAlephOmega.Space ≤ Cardinal.continuum)
  have h1 : ¬(TopologyByExample.SeparableCompression TopologyByExample.DiscreteAlephOmega.Space) := propLogic11 (Cardinal.mk TopologyByExample.DiscreteAlephOmega.Space ≤ Cardinal.continuum) (TopologyByExample.SeparableCompression TopologyByExample.DiscreteAlephOmega.Space) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of discrete-aleph-omega/weight-at-most-c under continuum-at-least-aleph-omega: true
example (branchAxiom1 : Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) : TopologyByExample.WeightAtMostContinuum TopologyByExample.DiscreteAlephOmega.Space := by
  classical
  have h4 : DiscreteTopology TopologyByExample.DiscreteAlephOmega.Space := (by
  let X := TopologyByExample.DiscreteAlephOmega.Space
  exact (inferInstance))
  have h5 : (DiscreteTopology TopologyByExample.DiscreteAlephOmega.Space) → (TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteAlephOmega.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.DiscreteAlephOmega.Space
    intro h1
    let : DiscreteTopology TopologyByExample.DiscreteAlephOmega.Space := h1
    exact («conditional_rule.discrete-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteAlephOmega.Space)
  have h3 : TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteAlephOmega.Space := propLogic0 (DiscreteTopology TopologyByExample.DiscreteAlephOmega.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteAlephOmega.Space) h4 h5
  have h6 : (TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteAlephOmega.Space) → (FirstCountableTopology TopologyByExample.DiscreteAlephOmega.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.DiscreteAlephOmega.Space
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteAlephOmega.Space := h1
    exact («conditional_rule.metrizable-implies-first-countable» (X := X) : FirstCountableTopology TopologyByExample.DiscreteAlephOmega.Space)
  have h2 : FirstCountableTopology TopologyByExample.DiscreteAlephOmega.Space := propLogic3 (FirstCountableTopology TopologyByExample.DiscreteAlephOmega.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteAlephOmega.Space) h3 h6
  have h7 : Cardinal.mk TopologyByExample.DiscreteAlephOmega.Space ≤ Cardinal.continuum := (TopologyByExample.DiscreteAlephOmega.le) branchAxiom1
  have h8 : (FirstCountableTopology TopologyByExample.DiscreteAlephOmega.Space) → (Cardinal.mk TopologyByExample.DiscreteAlephOmega.Space ≤ Cardinal.continuum) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.DiscreteAlephOmega.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.DiscreteAlephOmega.Space
    intro h1 h2
    let : FirstCountableTopology TopologyByExample.DiscreteAlephOmega.Space := h1
    exact («conditional_rule.first-countable-cardinality-at-most-c-implies-weight-at-most-c» (X := X) (h2 := h2) : TopologyByExample.WeightAtMostContinuum TopologyByExample.DiscreteAlephOmega.Space)
  have h1 : TopologyByExample.WeightAtMostContinuum TopologyByExample.DiscreteAlephOmega.Space := propLogic10 (Cardinal.mk TopologyByExample.DiscreteAlephOmega.Space ≤ Cardinal.continuum) (FirstCountableTopology TopologyByExample.DiscreteAlephOmega.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.DiscreteAlephOmega.Space) h2 h7 h8
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of discrete-aleph-omega/weight-at-most-c under ~continuum-at-least-aleph-omega: false
example (branchAxiom1 : ¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum)) : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.DiscreteAlephOmega.Space) := by
  classical
  have h3 : DiscreteTopology TopologyByExample.DiscreteAlephOmega.Space := (by
  let X := TopologyByExample.DiscreteAlephOmega.Space
  exact (inferInstance))
  have h4 : (DiscreteTopology TopologyByExample.DiscreteAlephOmega.Space) → (TopologyByExample.ScatteredSpace TopologyByExample.DiscreteAlephOmega.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.DiscreteAlephOmega.Space
    intro h1
    let : DiscreteTopology TopologyByExample.DiscreteAlephOmega.Space := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace TopologyByExample.DiscreteAlephOmega.Space)
  have h2 : TopologyByExample.ScatteredSpace TopologyByExample.DiscreteAlephOmega.Space := propLogic0 (DiscreteTopology TopologyByExample.DiscreteAlephOmega.Space) (TopologyByExample.ScatteredSpace TopologyByExample.DiscreteAlephOmega.Space) h3 h4
  have h5 : ¬(Cardinal.mk TopologyByExample.DiscreteAlephOmega.Space ≤ Cardinal.continuum) := (TopologyByExample.DiscreteAlephOmega.not_le) branchAxiom1
  have h6 : (TopologyByExample.ScatteredSpace TopologyByExample.DiscreteAlephOmega.Space) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.DiscreteAlephOmega.Space) → (Cardinal.mk TopologyByExample.DiscreteAlephOmega.Space ≤ Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.DiscreteAlephOmega.Space
    intro h1 h2
    let : TopologyByExample.ScatteredSpace TopologyByExample.DiscreteAlephOmega.Space := h1
    let : TopologyByExample.WeightAtMostContinuum TopologyByExample.DiscreteAlephOmega.Space := h2
    exact («conditional_rule.scattered-weight-at-most-c-implies-cardinality-at-most-c» (X := X) : Cardinal.mk TopologyByExample.DiscreteAlephOmega.Space ≤ Cardinal.continuum)
  have h1 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.DiscreteAlephOmega.Space) := propLogic12 (Cardinal.mk TopologyByExample.DiscreteAlephOmega.Space ≤ Cardinal.continuum) (TopologyByExample.ScatteredSpace TopologyByExample.DiscreteAlephOmega.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.DiscreteAlephOmega.Space) h2 h5 h6
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of dispersion-tail-rudin-dowker/cardinality-at-most-c under continuum-at-least-aleph-omega: true
example (branchAxiom1 : Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) : Cardinal.mk TopologyByExample.DispersionTailRudinDowker ≤ Cardinal.continuum := by
  classical
  have h2 : Cardinal.mk TopologyByExample.DispersionTailRudinDowker = Cardinal.continuum := (TopologyByExample.DispersionCardinality.rudin_continuum) branchAxiom1
  have h3 : (Cardinal.mk TopologyByExample.DispersionTailRudinDowker = Cardinal.continuum) → (Cardinal.mk TopologyByExample.DispersionTailRudinDowker ≤ Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.DispersionTailRudinDowker
    intro h1
    exact («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := X) (h1 := h1) : Cardinal.mk TopologyByExample.DispersionTailRudinDowker ≤ Cardinal.continuum)
  have h1 : Cardinal.mk TopologyByExample.DispersionTailRudinDowker ≤ Cardinal.continuum := propLogic3 (Cardinal.mk TopologyByExample.DispersionTailRudinDowker ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.DispersionTailRudinDowker = Cardinal.continuum) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of dispersion-tail-rudin-dowker/cardinality-at-most-c under ~continuum-at-least-aleph-omega: false
example (branchAxiom1 : ¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum)) : ¬(Cardinal.mk TopologyByExample.DispersionTailRudinDowker ≤ Cardinal.continuum) := by
  classical
  have h2 : ¬(Cardinal.mk TopologyByExample.DispersionTailRudinDowker < Cardinal.continuum) := TopologyByExample.DispersionCardinality.rudin_not_lt_continuum
  have h3 : ¬(Cardinal.mk TopologyByExample.DispersionTailRudinDowker = Cardinal.continuum) := (TopologyByExample.DispersionCardinality.rudin_not_continuum) branchAxiom1
  have h4 : (Cardinal.mk TopologyByExample.DispersionTailRudinDowker ≤ Cardinal.continuum) → (¬(Cardinal.mk TopologyByExample.DispersionTailRudinDowker < Cardinal.continuum)) → (Cardinal.mk TopologyByExample.DispersionTailRudinDowker = Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.DispersionTailRudinDowker
    intro h1 h2
    exact («conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := X) (h1 := h1) (h2 := h2) : Cardinal.mk TopologyByExample.DispersionTailRudinDowker = Cardinal.continuum)
  have h1 : ¬(Cardinal.mk TopologyByExample.DispersionTailRudinDowker ≤ Cardinal.continuum) := propLogic13 (Cardinal.mk TopologyByExample.DispersionTailRudinDowker ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.DispersionTailRudinDowker = Cardinal.continuum) (Cardinal.mk TopologyByExample.DispersionTailRudinDowker < Cardinal.continuum) h2 h3 h4
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-initial-plus-naturals/cardinality-c under ch: true
example (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.FranklinRajagopalanInitial ⊕ ℕ) = Cardinal.continuum := by
  classical
  have h2 : Cardinal.mk TopologyByExample.FranklinRajagopalanInitial = Cardinal.continuum := (show (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.FranklinRajagopalanInitial = Cardinal.continuum) from TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalityRemainder.franklinRajagopalanInitial) branchAxiom1
  have h5 : Countable ℕ := inferInstance
  let : Countable ℕ := h5
  have h4 : Countable ℕ := (by
  let X := ℕ
  let h_countable := h5
  exact (inferInstance))
  have h6 : (Countable ℕ) → (Cardinal.mk ℕ < Cardinal.continuum) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : Countable ℕ := h1
    exact («conditional_rule.countable-implies-cardinality-less-than-c» (X := X) : Cardinal.mk ℕ < Cardinal.continuum)
  have h3 : Cardinal.mk ℕ < Cardinal.continuum := propLogic3 (Cardinal.mk ℕ < Cardinal.continuum) (Countable ℕ) h4 h6
  have h7 : (((Cardinal.mk TopologyByExample.FranklinRajagopalanInitial = Cardinal.continuum) → (Cardinal.mk ℕ < Cardinal.continuum) → (Cardinal.mk (TopologyByExample.FranklinRajagopalanInitial ⊕ ℕ) = Cardinal.continuum))) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalanInitial
    let Y : Type _ := ℕ
    exact («conditional_rule.sum-cardinality-c-left-smaller-other» (X := X) (Y := Y) : ((Cardinal.mk TopologyByExample.FranklinRajagopalanInitial = Cardinal.continuum) → (Cardinal.mk ℕ < Cardinal.continuum) → (Cardinal.mk (TopologyByExample.FranklinRajagopalanInitial ⊕ ℕ) = Cardinal.continuum)))
  have h1 : Cardinal.mk (TopologyByExample.FranklinRajagopalanInitial ⊕ ℕ) = Cardinal.continuum := propLogic14 (Cardinal.mk TopologyByExample.FranklinRajagopalanInitial = Cardinal.continuum) (Cardinal.mk (TopologyByExample.FranklinRajagopalanInitial ⊕ ℕ) = Cardinal.continuum) (Cardinal.mk ℕ < Cardinal.continuum) h2 h3 h7
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-initial-plus-naturals/cardinality-c under ~ch: false
example (branchAxiom1 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(Cardinal.mk (TopologyByExample.FranklinRajagopalanInitial ⊕ ℕ) = Cardinal.continuum) := by
  classical
  have h3 : Cardinal.mk TopologyByExample.FranklinRajagopalanInitial < Cardinal.continuum := (show (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.FranklinRajagopalanInitial < Cardinal.continuum) from TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalityRemainder.franklinRajagopalanInitial) branchAxiom1
  have h6 : Countable ℕ := inferInstance
  let : Countable ℕ := h6
  have h5 : Countable ℕ := (by
  let X := ℕ
  let h_countable := h6
  exact (inferInstance))
  have h7 : (Countable ℕ) → (Cardinal.mk ℕ < Cardinal.continuum) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : Countable ℕ := h1
    exact («conditional_rule.countable-implies-cardinality-less-than-c» (X := X) : Cardinal.mk ℕ < Cardinal.continuum)
  have h4 : Cardinal.mk ℕ < Cardinal.continuum := propLogic3 (Cardinal.mk ℕ < Cardinal.continuum) (Countable ℕ) h5 h7
  have h8 : ((Cardinal.mk (TopologyByExample.FranklinRajagopalanInitial ⊕ ℕ) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.FranklinRajagopalanInitial < Cardinal.continuum) ∧ (Cardinal.mk ℕ < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalanInitial
    let Y : Type _ := ℕ
    exact («conditional_rule.sum-cardinality-less-than-c» (X := X) (Y := Y) : (Cardinal.mk (TopologyByExample.FranklinRajagopalanInitial ⊕ ℕ) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.FranklinRajagopalanInitial < Cardinal.continuum) ∧ (Cardinal.mk ℕ < Cardinal.continuum))
  have h2 : Cardinal.mk (TopologyByExample.FranklinRajagopalanInitial ⊕ ℕ) < Cardinal.continuum := propLogic15 (Cardinal.mk TopologyByExample.FranklinRajagopalanInitial < Cardinal.continuum) (Cardinal.mk (TopologyByExample.FranklinRajagopalanInitial ⊕ ℕ) < Cardinal.continuum) (Cardinal.mk ℕ < Cardinal.continuum) h3 h4 h8
  have h9 : (Cardinal.mk (TopologyByExample.FranklinRajagopalanInitial ⊕ ℕ) = Cardinal.continuum) → (¬(Cardinal.mk (TopologyByExample.FranklinRajagopalanInitial ⊕ ℕ) < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalanInitial ⊕ ℕ
    intro h1
    exact («conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := X) (h1 := h1) : ¬(Cardinal.mk (TopologyByExample.FranklinRajagopalanInitial ⊕ ℕ) < Cardinal.continuum))
  have h1 : ¬(Cardinal.mk (TopologyByExample.FranklinRajagopalanInitial ⊕ ℕ) = Cardinal.continuum) := propLogic2 (Cardinal.mk (TopologyByExample.FranklinRajagopalanInitial ⊕ ℕ) = Cardinal.continuum) (Cardinal.mk (TopologyByExample.FranklinRajagopalanInitial ⊕ ℕ) < Cardinal.continuum) h2 h9
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-initial-plus-naturals/cardinality-less-than-c under ch: false
example (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(Cardinal.mk (TopologyByExample.FranklinRajagopalanInitial ⊕ ℕ) < Cardinal.continuum) := by
  classical
  have h2 : ¬(Cardinal.mk TopologyByExample.FranklinRajagopalanInitial < Cardinal.continuum) := (show (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.FranklinRajagopalanInitial < Cardinal.continuum)) from TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalityRemainder.franklinRajagopalanInitial) branchAxiom1
  have h3 : ((Cardinal.mk (TopologyByExample.FranklinRajagopalanInitial ⊕ ℕ) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.FranklinRajagopalanInitial < Cardinal.continuum) ∧ (Cardinal.mk ℕ < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalanInitial
    let Y : Type _ := ℕ
    exact («conditional_rule.sum-cardinality-less-than-c» (X := X) (Y := Y) : (Cardinal.mk (TopologyByExample.FranklinRajagopalanInitial ⊕ ℕ) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.FranklinRajagopalanInitial < Cardinal.continuum) ∧ (Cardinal.mk ℕ < Cardinal.continuum))
  have h1 : ¬(Cardinal.mk (TopologyByExample.FranklinRajagopalanInitial ⊕ ℕ) < Cardinal.continuum) := propLogic16 (Cardinal.mk TopologyByExample.FranklinRajagopalanInitial < Cardinal.continuum) (Cardinal.mk (TopologyByExample.FranklinRajagopalanInitial ⊕ ℕ) < Cardinal.continuum) (Cardinal.mk ℕ < Cardinal.continuum) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-initial-plus-naturals/cardinality-less-than-c under ~ch: true
example (branchAxiom1 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Cardinal.mk (TopologyByExample.FranklinRajagopalanInitial ⊕ ℕ) < Cardinal.continuum := by
  classical
  have h2 : Cardinal.mk TopologyByExample.FranklinRajagopalanInitial < Cardinal.continuum := (show (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.FranklinRajagopalanInitial < Cardinal.continuum) from TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalityRemainder.franklinRajagopalanInitial) branchAxiom1
  have h5 : Countable ℕ := inferInstance
  let : Countable ℕ := h5
  have h4 : Countable ℕ := (by
  let X := ℕ
  let h_countable := h5
  exact (inferInstance))
  have h6 : (Countable ℕ) → (Cardinal.mk ℕ < Cardinal.continuum) := by
    clear * -
    let X : Type _ := ℕ
    intro h1
    let : Countable ℕ := h1
    exact («conditional_rule.countable-implies-cardinality-less-than-c» (X := X) : Cardinal.mk ℕ < Cardinal.continuum)
  have h3 : Cardinal.mk ℕ < Cardinal.continuum := propLogic3 (Cardinal.mk ℕ < Cardinal.continuum) (Countable ℕ) h4 h6
  have h7 : ((Cardinal.mk (TopologyByExample.FranklinRajagopalanInitial ⊕ ℕ) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.FranklinRajagopalanInitial < Cardinal.continuum) ∧ (Cardinal.mk ℕ < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalanInitial
    let Y : Type _ := ℕ
    exact («conditional_rule.sum-cardinality-less-than-c» (X := X) (Y := Y) : (Cardinal.mk (TopologyByExample.FranklinRajagopalanInitial ⊕ ℕ) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.FranklinRajagopalanInitial < Cardinal.continuum) ∧ (Cardinal.mk ℕ < Cardinal.continuum))
  have h1 : Cardinal.mk (TopologyByExample.FranklinRajagopalanInitial ⊕ ℕ) < Cardinal.continuum := propLogic15 (Cardinal.mk TopologyByExample.FranklinRajagopalanInitial < Cardinal.continuum) (Cardinal.mk (TopologyByExample.FranklinRajagopalanInitial ⊕ ℕ) < Cardinal.continuum) (Cardinal.mk ℕ < Cardinal.continuum) h2 h3 h7
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-plus-compactification/countable-tightness under tower-number-aleph-one: true
example (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TopologyByExample.CountablyTightSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) := by
  classical
  have h2 : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinRajagopalan := (TopologyByExample.TailCleanup2MainClosures.franklinRajagopalan_countablyTightSpace_of_towerNumber_eq) branchAxiom1
  have h5 : FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.rationalSequenceCompactification_frechetUrysohn
  have h6 : (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)) → (SequentialSpace (OnePoint TopologyByExample.RationalSequence)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.RationalSequence
    intro h1
    let : FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence) := h1
    exact («conditional_rule.frechet-urysohn-implies-sequential» (X := X) : SequentialSpace (OnePoint TopologyByExample.RationalSequence))
  have h4 : SequentialSpace (OnePoint TopologyByExample.RationalSequence) := propLogic0 (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)) (SequentialSpace (OnePoint TopologyByExample.RationalSequence)) h5 h6
  have h7 : (SequentialSpace (OnePoint TopologyByExample.RationalSequence)) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.RationalSequence
    intro h1
    let : SequentialSpace (OnePoint TopologyByExample.RationalSequence) := h1
    exact («conditional_rule.sequential-implies-countable-tightness» (X := X) : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence))
  have h3 : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence) := propLogic3 (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence)) (SequentialSpace (OnePoint TopologyByExample.RationalSequence)) h4 h7
  have h8 : ((TopologyByExample.CountablyTightSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinRajagopalan) ∧ (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence))) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    let Y : Type _ := OnePoint TopologyByExample.RationalSequence
    exact («conditional_rule.sum-countable-tightness» (X := X) (Y := Y) : (TopologyByExample.CountablyTightSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinRajagopalan) ∧ (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence)))
  have h1 : TopologyByExample.CountablyTightSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) := propLogic17 (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence)) (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinRajagopalan) (TopologyByExample.CountablyTightSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) h2 h3 h8
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-plus-compactification/countable-tightness under ~tower-number-aleph-one: false
example (branchAxiom1 : ¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) := by
  classical
  have h2 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.FranklinRajagopalan) := (TopologyByExample.TailCleanup2MainClosures.franklinRajagopalan_not_countablyTightSpace_of_towerNumber_ne) branchAxiom1
  have h3 : ((TopologyByExample.CountablyTightSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinRajagopalan) ∧ (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence))) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    let Y : Type _ := OnePoint TopologyByExample.RationalSequence
    exact («conditional_rule.sum-countable-tightness» (X := X) (Y := Y) : (TopologyByExample.CountablyTightSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinRajagopalan) ∧ (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence)))
  have h1 : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) := propLogic18 (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence)) (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinRajagopalan) (TopologyByExample.CountablyTightSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-plus-compactification/frechet-urysohn under tower-number-aleph-one: true
example (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : FrechetUrysohnSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) := by
  classical
  have h2 : FrechetUrysohnSpace TopologyByExample.FranklinRajagopalan := (TopologyByExample.TailCleanup2MainClosures.franklinRajagopalan_frechetUrysohnSpace_of_towerNumber_eq) branchAxiom1
  have h3 : FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.rationalSequenceCompactification_frechetUrysohn
  have h4 : ((FrechetUrysohnSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) ↔ (FrechetUrysohnSpace TopologyByExample.FranklinRajagopalan) ∧ (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence))) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    let Y : Type _ := OnePoint TopologyByExample.RationalSequence
    exact («conditional_rule.sum-frechet-urysohn» (X := X) (Y := Y) : (FrechetUrysohnSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) ↔ (FrechetUrysohnSpace TopologyByExample.FranklinRajagopalan) ∧ (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)))
  have h1 : FrechetUrysohnSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) := propLogic17 (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)) (FrechetUrysohnSpace TopologyByExample.FranklinRajagopalan) (FrechetUrysohnSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) h2 h3 h4
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-plus-compactification/frechet-urysohn under ~tower-number-aleph-one: false
example (branchAxiom1 : ¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) : ¬(FrechetUrysohnSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) := by
  classical
  have h2 : ¬(FrechetUrysohnSpace TopologyByExample.FranklinRajagopalan) := (TopologyByExample.TailCleanup2MainClosures.franklinRajagopalan_not_frechetUrysohnSpace_of_towerNumber_ne) branchAxiom1
  have h3 : ((FrechetUrysohnSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) ↔ (FrechetUrysohnSpace TopologyByExample.FranklinRajagopalan) ∧ (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence))) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    let Y : Type _ := OnePoint TopologyByExample.RationalSequence
    exact («conditional_rule.sum-frechet-urysohn» (X := X) (Y := Y) : (FrechetUrysohnSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) ↔ (FrechetUrysohnSpace TopologyByExample.FranklinRajagopalan) ∧ (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)))
  have h1 : ¬(FrechetUrysohnSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) := propLogic18 (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)) (FrechetUrysohnSpace TopologyByExample.FranklinRajagopalan) (FrechetUrysohnSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-plus-compactification/sequential under tower-number-aleph-one: true
example (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : SequentialSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) := by
  classical
  have h2 : SequentialSpace TopologyByExample.FranklinRajagopalan := (TopologyByExample.TailCleanup2MainClosures.franklinRajagopalan_sequentialSpace_of_towerNumber_eq) branchAxiom1
  have h4 : FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.rationalSequenceCompactification_frechetUrysohn
  have h5 : (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)) → (SequentialSpace (OnePoint TopologyByExample.RationalSequence)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.RationalSequence
    intro h1
    let : FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence) := h1
    exact («conditional_rule.frechet-urysohn-implies-sequential» (X := X) : SequentialSpace (OnePoint TopologyByExample.RationalSequence))
  have h3 : SequentialSpace (OnePoint TopologyByExample.RationalSequence) := propLogic0 (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)) (SequentialSpace (OnePoint TopologyByExample.RationalSequence)) h4 h5
  have h6 : ((SequentialSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) ↔ (SequentialSpace TopologyByExample.FranklinRajagopalan) ∧ (SequentialSpace (OnePoint TopologyByExample.RationalSequence))) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    let Y : Type _ := OnePoint TopologyByExample.RationalSequence
    exact («conditional_rule.sum-sequential» (X := X) (Y := Y) : (SequentialSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) ↔ (SequentialSpace TopologyByExample.FranklinRajagopalan) ∧ (SequentialSpace (OnePoint TopologyByExample.RationalSequence)))
  have h1 : SequentialSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) := propLogic17 (SequentialSpace (OnePoint TopologyByExample.RationalSequence)) (SequentialSpace TopologyByExample.FranklinRajagopalan) (SequentialSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) h2 h3 h6
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-plus-compactification/sequential under ~tower-number-aleph-one: false
example (branchAxiom1 : ¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) : ¬(SequentialSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) := by
  classical
  have h2 : ¬(SequentialSpace TopologyByExample.FranklinRajagopalan) := (TopologyByExample.TailCleanup2MainClosures.franklinRajagopalan_not_sequentialSpace_of_towerNumber_ne) branchAxiom1
  have h3 : ((SequentialSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) ↔ (SequentialSpace TopologyByExample.FranklinRajagopalan) ∧ (SequentialSpace (OnePoint TopologyByExample.RationalSequence))) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    let Y : Type _ := OnePoint TopologyByExample.RationalSequence
    exact («conditional_rule.sum-sequential» (X := X) (Y := Y) : (SequentialSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) ↔ (SequentialSpace TopologyByExample.FranklinRajagopalan) ∧ (SequentialSpace (OnePoint TopologyByExample.RationalSequence)))
  have h1 : ¬(SequentialSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) := propLogic18 (SequentialSpace (OnePoint TopologyByExample.RationalSequence)) (SequentialSpace TopologyByExample.FranklinRajagopalan) (SequentialSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-power/countable-tightness under tower-number-aleph-one: true
example (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TopologyByExample.CountablyTightSpace (ℕ → TopologyByExample.FranklinRajagopalan) := by
  classical
  have h4 : FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan) := (TopologyByExample.FranklinRajagopalanPower.firstCountableTopology_of_towerNumber_eq) branchAxiom1
  have h5 : (FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)) → (FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) := by
    clear * -
    let X : Type _ := ℕ → TopologyByExample.FranklinRajagopalan
    intro h1
    let : FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan) := h1
    exact («conditional_rule.first-countable-implies-frechet-urysohn» (X := X) : FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan))
  have h3 : FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan) := propLogic0 (FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)) (FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) h4 h5
  have h6 : (FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan)) := by
    clear * -
    let X : Type _ := ℕ → TopologyByExample.FranklinRajagopalan
    intro h1
    let : FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan) := h1
    exact («conditional_rule.frechet-urysohn-implies-sequential» (X := X) : SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan))
  have h2 : SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan) := propLogic0 (FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) (SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan)) h3 h6
  have h7 : (SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (TopologyByExample.CountablyTightSpace (ℕ → TopologyByExample.FranklinRajagopalan)) := by
    clear * -
    let X : Type _ := ℕ → TopologyByExample.FranklinRajagopalan
    intro h1
    let : SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan) := h1
    exact («conditional_rule.sequential-implies-countable-tightness» (X := X) : TopologyByExample.CountablyTightSpace (ℕ → TopologyByExample.FranklinRajagopalan))
  have h1 : TopologyByExample.CountablyTightSpace (ℕ → TopologyByExample.FranklinRajagopalan) := propLogic3 (TopologyByExample.CountablyTightSpace (ℕ → TopologyByExample.FranklinRajagopalan)) (SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan)) h2 h7
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-power/countable-tightness under ~tower-number-aleph-one: false
example (branchAxiom1 : ¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) : ¬(TopologyByExample.CountablyTightSpace (ℕ → TopologyByExample.FranklinRajagopalan)) := by
  classical
  have h2 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.FranklinRajagopalan) := (TopologyByExample.TailCleanup2MainClosures.franklinRajagopalan_not_countablyTightSpace_of_towerNumber_ne) branchAxiom1
  have h3 : (((TopologyByExample.CountablyTightSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinRajagopalan))) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    exact («conditional_rule.countable-power-countable-tightness» (X := X) : ((TopologyByExample.CountablyTightSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinRajagopalan)))
  have h1 : ¬(TopologyByExample.CountablyTightSpace (ℕ → TopologyByExample.FranklinRajagopalan)) := propLogic19 (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinRajagopalan) (TopologyByExample.CountablyTightSpace (ℕ → TopologyByExample.FranklinRajagopalan)) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-power/frechet-urysohn under tower-number-aleph-one: true
example (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan) := by
  classical
  have h2 : FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan) := (TopologyByExample.FranklinRajagopalanPower.firstCountableTopology_of_towerNumber_eq) branchAxiom1
  have h3 : (FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)) → (FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) := by
    clear * -
    let X : Type _ := ℕ → TopologyByExample.FranklinRajagopalan
    intro h1
    let : FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan) := h1
    exact («conditional_rule.first-countable-implies-frechet-urysohn» (X := X) : FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan))
  have h1 : FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan) := propLogic0 (FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)) (FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-power/frechet-urysohn under ~tower-number-aleph-one: false
example (branchAxiom1 : ¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) : ¬(FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) := by
  classical
  have h2 : ¬(FrechetUrysohnSpace TopologyByExample.FranklinRajagopalan) := (TopologyByExample.TailCleanup2MainClosures.franklinRajagopalan_not_frechetUrysohnSpace_of_towerNumber_ne) branchAxiom1
  have h3 : (((FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (FrechetUrysohnSpace TopologyByExample.FranklinRajagopalan))) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    exact («conditional_rule.countable-power-frechet-urysohn» (X := X) : ((FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (FrechetUrysohnSpace TopologyByExample.FranklinRajagopalan)))
  have h1 : ¬(FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) := propLogic19 (FrechetUrysohnSpace TopologyByExample.FranklinRajagopalan) (FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-power/gdelta-points under tower-number-aleph-one: true
example (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ∀ x : (ℕ → TopologyByExample.FranklinRajagopalan), IsGδ ({x} : Set (ℕ → TopologyByExample.FranklinRajagopalan)) := by
  classical
  have h2 : FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan) := (TopologyByExample.FranklinRajagopalanPower.firstCountableTopology_of_towerNumber_eq) branchAxiom1
  have h5 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
  have h6 : (T2Space TopologyByExample.FranklinRajagopalan) → (T1Space TopologyByExample.FranklinRajagopalan) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    intro h1
    let : T2Space TopologyByExample.FranklinRajagopalan := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.FranklinRajagopalan)
  have h4 : T1Space TopologyByExample.FranklinRajagopalan := propLogic3 (T1Space TopologyByExample.FranklinRajagopalan) (T2Space TopologyByExample.FranklinRajagopalan) h5 h6
  have h7 : ((T1Space (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (T1Space TopologyByExample.FranklinRajagopalan)) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    exact («conditional_rule.countable-power-t1» (X := X) : (T1Space (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (T1Space TopologyByExample.FranklinRajagopalan))
  have h3 : T1Space (ℕ → TopologyByExample.FranklinRajagopalan) := propLogic20 (T1Space TopologyByExample.FranklinRajagopalan) (T1Space (ℕ → TopologyByExample.FranklinRajagopalan)) h4 h7
  have h8 : (FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)) → (T1Space (ℕ → TopologyByExample.FranklinRajagopalan)) → (∀ x : (ℕ → TopologyByExample.FranklinRajagopalan), IsGδ ({x} : Set (ℕ → TopologyByExample.FranklinRajagopalan))) := by
    clear * -
    let X : Type _ := ℕ → TopologyByExample.FranklinRajagopalan
    intro h1 h2
    let : FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan) := h1
    let : T1Space (ℕ → TopologyByExample.FranklinRajagopalan) := h2
    exact («conditional_rule.first-countable-t1-implies-gdelta-points» (X := X) : ∀ x : (ℕ → TopologyByExample.FranklinRajagopalan), IsGδ ({x} : Set (ℕ → TopologyByExample.FranklinRajagopalan)))
  have h1 : ∀ x : (ℕ → TopologyByExample.FranklinRajagopalan), IsGδ ({x} : Set (ℕ → TopologyByExample.FranklinRajagopalan)) := propLogic21 (FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)) (∀ x : (ℕ → TopologyByExample.FranklinRajagopalan), IsGδ ({x} : Set (ℕ → TopologyByExample.FranklinRajagopalan))) (T1Space (ℕ → TopologyByExample.FranklinRajagopalan)) h2 h3 h8
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-power/gdelta-points under ~tower-number-aleph-one: false
example (branchAxiom1 : ¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) : ¬(∀ x : (ℕ → TopologyByExample.FranklinRajagopalan), IsGδ ({x} : Set (ℕ → TopologyByExample.FranklinRajagopalan))) := by
  classical
  have h4 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
  have h5 : ((SeqCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (SeqCompactSpace TopologyByExample.FranklinRajagopalan)) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    exact («conditional_rule.countable-power-sequentially-compact» (X := X) : (SeqCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (SeqCompactSpace TopologyByExample.FranklinRajagopalan))
  have h3 : SeqCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan) := propLogic20 (SeqCompactSpace TopologyByExample.FranklinRajagopalan) (SeqCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) h4 h5
  have h6 : (SeqCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (CountablyCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) := by
    clear * -
    let X : Type _ := ℕ → TopologyByExample.FranklinRajagopalan
    intro h1
    let : SeqCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan) := h1
    exact («conditional_rule.sequentially-compact-implies-countably-compact» (X := X) : CountablyCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan))
  have h2 : CountablyCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan) := propLogic3 (CountablyCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) (SeqCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) h3 h6
  have h9 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
  have h10 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
  have h11 : (T2Space TopologyByExample.FranklinRajagopalan) → (WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan) → (RegularSpace TopologyByExample.FranklinRajagopalan) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    intro h1 h2
    let : T2Space TopologyByExample.FranklinRajagopalan := h1
    let : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := h2
    exact («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := X) : RegularSpace TopologyByExample.FranklinRajagopalan)
  have h8 : RegularSpace TopologyByExample.FranklinRajagopalan := propLogic22 (RegularSpace TopologyByExample.FranklinRajagopalan) (T2Space TopologyByExample.FranklinRajagopalan) (WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan) h9 h10 h11
  have h12 : ((RegularSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (RegularSpace TopologyByExample.FranklinRajagopalan)) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    exact («conditional_rule.countable-power-regular» (X := X) : (RegularSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (RegularSpace TopologyByExample.FranklinRajagopalan))
  have h7 : RegularSpace (ℕ → TopologyByExample.FranklinRajagopalan) := propLogic20 (RegularSpace TopologyByExample.FranklinRajagopalan) (RegularSpace (ℕ → TopologyByExample.FranklinRajagopalan)) h8 h12
  have h13 : ¬(FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)) := (TopologyByExample.FranklinRajagopalanPower.not_firstCountableTopology_of_towerNumber_ne) branchAxiom1
  have h14 : (CountablyCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (RegularSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (∀ x : (ℕ → TopologyByExample.FranklinRajagopalan), IsGδ ({x} : Set (ℕ → TopologyByExample.FranklinRajagopalan))) → (FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)) := by
    clear * -
    let X : Type _ := ℕ → TopologyByExample.FranklinRajagopalan
    intro h1 h2 h3
    let : CountablyCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan) := h1
    let : RegularSpace (ℕ → TopologyByExample.FranklinRajagopalan) := h2
    exact («conditional_rule.countably-compact-regular-gdelta-points-implies-first-countable» (X := X) (h3 := h3) : FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan))
  have h1 : ¬(∀ x : (ℕ → TopologyByExample.FranklinRajagopalan), IsGδ ({x} : Set (ℕ → TopologyByExample.FranklinRajagopalan))) := propLogic23 (CountablyCompactSpace (ℕ → TopologyByExample.FranklinRajagopalan)) (FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)) (∀ x : (ℕ → TopologyByExample.FranklinRajagopalan), IsGδ ({x} : Set (ℕ → TopologyByExample.FranklinRajagopalan))) (RegularSpace (ℕ → TopologyByExample.FranklinRajagopalan)) h2 h7 h13 h14
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-power/sequential under tower-number-aleph-one: true
example (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan) := by
  classical
  have h3 : FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan) := (TopologyByExample.FranklinRajagopalanPower.firstCountableTopology_of_towerNumber_eq) branchAxiom1
  have h4 : (FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)) → (FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) := by
    clear * -
    let X : Type _ := ℕ → TopologyByExample.FranklinRajagopalan
    intro h1
    let : FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan) := h1
    exact («conditional_rule.first-countable-implies-frechet-urysohn» (X := X) : FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan))
  have h2 : FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan) := propLogic0 (FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)) (FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) h3 h4
  have h5 : (FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan)) := by
    clear * -
    let X : Type _ := ℕ → TopologyByExample.FranklinRajagopalan
    intro h1
    let : FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan) := h1
    exact («conditional_rule.frechet-urysohn-implies-sequential» (X := X) : SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan))
  have h1 : SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan) := propLogic0 (FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) (SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan)) h2 h5
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-power/sequential under ~tower-number-aleph-one: false
example (branchAxiom1 : ¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) : ¬(SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan)) := by
  classical
  have h2 : ¬(SequentialSpace TopologyByExample.FranklinRajagopalan) := (TopologyByExample.TailCleanup2MainClosures.franklinRajagopalan_not_sequentialSpace_of_towerNumber_ne) branchAxiom1
  have h3 : (((SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (SequentialSpace TopologyByExample.FranklinRajagopalan))) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    exact («conditional_rule.countable-power-sequential» (X := X) : ((SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (SequentialSpace TopologyByExample.FranklinRajagopalan)))
  have h1 : ¬(SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan)) := propLogic19 (SequentialSpace TopologyByExample.FranklinRajagopalan) (SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan)) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-power/w-space under tower-number-aleph-one: true
example (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TopologyByExample.WSpace (ℕ → TopologyByExample.FranklinRajagopalan) := by
  classical
  have h2 : FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan) := (TopologyByExample.FranklinRajagopalanPower.firstCountableTopology_of_towerNumber_eq) branchAxiom1
  have h3 : (FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)) → (TopologyByExample.WSpace (ℕ → TopologyByExample.FranklinRajagopalan)) := by
    clear * -
    let X : Type _ := ℕ → TopologyByExample.FranklinRajagopalan
    intro h1
    let : FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan) := h1
    exact («conditional_rule.first-countable-implies-w-space» (X := X) : TopologyByExample.WSpace (ℕ → TopologyByExample.FranklinRajagopalan))
  have h1 : TopologyByExample.WSpace (ℕ → TopologyByExample.FranklinRajagopalan) := propLogic0 (FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)) (TopologyByExample.WSpace (ℕ → TopologyByExample.FranklinRajagopalan)) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-power/w-space under ~tower-number-aleph-one: false
example (branchAxiom1 : ¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) : ¬(TopologyByExample.WSpace (ℕ → TopologyByExample.FranklinRajagopalan)) := by
  classical
  have h3 : ¬(FrechetUrysohnSpace TopologyByExample.FranklinRajagopalan) := (TopologyByExample.TailCleanup2MainClosures.franklinRajagopalan_not_frechetUrysohnSpace_of_towerNumber_ne) branchAxiom1
  have h4 : (((FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (FrechetUrysohnSpace TopologyByExample.FranklinRajagopalan))) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    exact («conditional_rule.countable-power-frechet-urysohn» (X := X) : ((FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (FrechetUrysohnSpace TopologyByExample.FranklinRajagopalan)))
  have h2 : ¬(FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) := propLogic19 (FrechetUrysohnSpace TopologyByExample.FranklinRajagopalan) (FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) h3 h4
  have h5 : (TopologyByExample.WSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) := by
    clear * -
    let X : Type _ := ℕ → TopologyByExample.FranklinRajagopalan
    intro h1
    let : TopologyByExample.WSpace (ℕ → TopologyByExample.FranklinRajagopalan) := h1
    exact («conditional_rule.w-space-implies-frechet-urysohn» (X := X) : FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan))
  have h1 : ¬(TopologyByExample.WSpace (ℕ → TopologyByExample.FranklinRajagopalan)) := propLogic11 (FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) (TopologyByExample.WSpace (ℕ → TopologyByExample.FranklinRajagopalan)) h2 h5
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-power/weakly-first-countable under tower-number-aleph-one: true
example (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TopologyByExample.RadialMore.Weak (ℕ → TopologyByExample.FranklinRajagopalan) := by
  classical
  have h2 : FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan) := (TopologyByExample.FranklinRajagopalanPower.firstCountableTopology_of_towerNumber_eq) branchAxiom1
  have h3 : (FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)) → (TopologyByExample.RadialMore.Weak (ℕ → TopologyByExample.FranklinRajagopalan)) := by
    clear * -
    let X : Type _ := ℕ → TopologyByExample.FranklinRajagopalan
    intro h1
    let : FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan) := h1
    exact («conditional_rule.first-countable-implies-weakly-first-countable» (X := X) : TopologyByExample.RadialMore.Weak (ℕ → TopologyByExample.FranklinRajagopalan))
  have h1 : TopologyByExample.RadialMore.Weak (ℕ → TopologyByExample.FranklinRajagopalan) := propLogic0 (FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)) (TopologyByExample.RadialMore.Weak (ℕ → TopologyByExample.FranklinRajagopalan)) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-power/weakly-first-countable under ~tower-number-aleph-one: false
example (branchAxiom1 : ¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) : ¬(TopologyByExample.RadialMore.Weak (ℕ → TopologyByExample.FranklinRajagopalan)) := by
  classical
  have h3 : ¬(SequentialSpace TopologyByExample.FranklinRajagopalan) := (TopologyByExample.TailCleanup2MainClosures.franklinRajagopalan_not_sequentialSpace_of_towerNumber_ne) branchAxiom1
  have h4 : (((SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (SequentialSpace TopologyByExample.FranklinRajagopalan))) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    exact («conditional_rule.countable-power-sequential» (X := X) : ((SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (SequentialSpace TopologyByExample.FranklinRajagopalan)))
  have h2 : ¬(SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan)) := propLogic19 (SequentialSpace TopologyByExample.FranklinRajagopalan) (SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan)) h3 h4
  have h5 : (TopologyByExample.RadialMore.Weak (ℕ → TopologyByExample.FranklinRajagopalan)) → (SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan)) := by
    clear * -
    let X : Type _ := ℕ → TopologyByExample.FranklinRajagopalan
    intro h1
    let : TopologyByExample.RadialMore.Weak (ℕ → TopologyByExample.FranklinRajagopalan) := h1
    exact («conditional_rule.weakly-first-countable-implies-sequential» (X := X) : SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan))
  have h1 : ¬(TopologyByExample.RadialMore.Weak (ℕ → TopologyByExample.FranklinRajagopalan)) := propLogic11 (SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan)) (TopologyByExample.RadialMore.Weak (ℕ → TopologyByExample.FranklinRajagopalan)) h2 h5
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-power/well-based under tower-number-aleph-one: true
example (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TopologyByExample.RadialMore.WellBased (ℕ → TopologyByExample.FranklinRajagopalan) := by
  classical
  have h2 : FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan) := (TopologyByExample.FranklinRajagopalanPower.firstCountableTopology_of_towerNumber_eq) branchAxiom1
  have h3 : (FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)) → (TopologyByExample.RadialMore.WellBased (ℕ → TopologyByExample.FranklinRajagopalan)) := by
    clear * -
    let X : Type _ := ℕ → TopologyByExample.FranklinRajagopalan
    intro h1
    let : FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan) := h1
    exact («conditional_rule.first-countable-implies-well-based» (X := X) : TopologyByExample.RadialMore.WellBased (ℕ → TopologyByExample.FranklinRajagopalan))
  have h1 : TopologyByExample.RadialMore.WellBased (ℕ → TopologyByExample.FranklinRajagopalan) := propLogic0 (FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)) (TopologyByExample.RadialMore.WellBased (ℕ → TopologyByExample.FranklinRajagopalan)) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-power/well-based under ~tower-number-aleph-one: false
example (branchAxiom1 : ¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) : ¬(TopologyByExample.RadialMore.WellBased (ℕ → TopologyByExample.FranklinRajagopalan)) := by
  classical
  have h5 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
  have h6 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
  have h7 : (TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan) → (TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan) → (TopologyByExample.CountablePiWeight TopologyByExample.FranklinRajagopalan) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    intro h1 h2
    let : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := h2
    exact («conditional_rule.scattered-separable-implies-countable-pi-weight» (X := X) : TopologyByExample.CountablePiWeight TopologyByExample.FranklinRajagopalan)
  have h4 : TopologyByExample.CountablePiWeight TopologyByExample.FranklinRajagopalan := propLogic22 (TopologyByExample.CountablePiWeight TopologyByExample.FranklinRajagopalan) (TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan) (TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan) h5 h6 h7
  have h8 : (TopologyByExample.CountablePiWeight TopologyByExample.FranklinRajagopalan) → (TopologyByExample.CountablePiCharacter TopologyByExample.FranklinRajagopalan) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    intro h1
    let : TopologyByExample.CountablePiWeight TopologyByExample.FranklinRajagopalan := h1
    exact («conditional_rule.countable-pi-weight-implies-countable-pi-character» (X := X) : TopologyByExample.CountablePiCharacter TopologyByExample.FranklinRajagopalan)
  have h3 : TopologyByExample.CountablePiCharacter TopologyByExample.FranklinRajagopalan := propLogic3 (TopologyByExample.CountablePiCharacter TopologyByExample.FranklinRajagopalan) (TopologyByExample.CountablePiWeight TopologyByExample.FranklinRajagopalan) h4 h8
  have h9 : ((TopologyByExample.CountablePiCharacter (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (TopologyByExample.CountablePiCharacter TopologyByExample.FranklinRajagopalan)) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    exact («conditional_rule.countable-power-countable-pi-character» (X := X) : (TopologyByExample.CountablePiCharacter (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (TopologyByExample.CountablePiCharacter TopologyByExample.FranklinRajagopalan))
  have h2 : TopologyByExample.CountablePiCharacter (ℕ → TopologyByExample.FranklinRajagopalan) := propLogic20 (TopologyByExample.CountablePiCharacter TopologyByExample.FranklinRajagopalan) (TopologyByExample.CountablePiCharacter (ℕ → TopologyByExample.FranklinRajagopalan)) h3 h9
  have h12 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
  have h13 : (T2Space TopologyByExample.FranklinRajagopalan) → (T1Space TopologyByExample.FranklinRajagopalan) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    intro h1
    let : T2Space TopologyByExample.FranklinRajagopalan := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.FranklinRajagopalan)
  have h11 : T1Space TopologyByExample.FranklinRajagopalan := propLogic3 (T1Space TopologyByExample.FranklinRajagopalan) (T2Space TopologyByExample.FranklinRajagopalan) h12 h13
  have h14 : ((T1Space (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (T1Space TopologyByExample.FranklinRajagopalan)) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    exact («conditional_rule.countable-power-t1» (X := X) : (T1Space (ℕ → TopologyByExample.FranklinRajagopalan)) ↔ (T1Space TopologyByExample.FranklinRajagopalan))
  have h10 : T1Space (ℕ → TopologyByExample.FranklinRajagopalan) := propLogic20 (T1Space TopologyByExample.FranklinRajagopalan) (T1Space (ℕ → TopologyByExample.FranklinRajagopalan)) h11 h14
  have h15 : ¬(FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)) := (TopologyByExample.FranklinRajagopalanPower.not_firstCountableTopology_of_towerNumber_ne) branchAxiom1
  have h16 : (TopologyByExample.CountablePiCharacter (ℕ → TopologyByExample.FranklinRajagopalan)) → (TopologyByExample.RadialMore.WellBased (ℕ → TopologyByExample.FranklinRajagopalan)) → (T1Space (ℕ → TopologyByExample.FranklinRajagopalan)) → (FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)) := by
    clear * -
    let X : Type _ := ℕ → TopologyByExample.FranklinRajagopalan
    intro h1 h2 h3
    let : TopologyByExample.CountablePiCharacter (ℕ → TopologyByExample.FranklinRajagopalan) := h1
    let : TopologyByExample.RadialMore.WellBased (ℕ → TopologyByExample.FranklinRajagopalan) := h2
    let : T1Space (ℕ → TopologyByExample.FranklinRajagopalan) := h3
    exact («conditional_rule.countable-pi-character-well-based-t1-implies-first-countable» (X := X) : FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan))
  have h1 : ¬(TopologyByExample.RadialMore.WellBased (ℕ → TopologyByExample.FranklinRajagopalan)) := propLogic24 (TopologyByExample.CountablePiCharacter (ℕ → TopologyByExample.FranklinRajagopalan)) (FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)) (T1Space (ℕ → TopologyByExample.FranklinRajagopalan)) (TopologyByExample.RadialMore.WellBased (ℕ → TopologyByExample.FranklinRajagopalan)) h2 h10 h15 h16
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-power-plus-compactification/countable-tightness under tower-number-aleph-one: true
example (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TopologyByExample.CountablyTightSpace ((ℕ → TopologyByExample.FranklinRajagopalan) ⊕ OnePoint TopologyByExample.RationalSequence) := by
  classical
  have h5 : FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan) := (TopologyByExample.FranklinRajagopalanPower.firstCountableTopology_of_towerNumber_eq) branchAxiom1
  have h6 : (FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)) → (FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) := by
    clear * -
    let X : Type _ := ℕ → TopologyByExample.FranklinRajagopalan
    intro h1
    let : FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan) := h1
    exact («conditional_rule.first-countable-implies-frechet-urysohn» (X := X) : FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan))
  have h4 : FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan) := propLogic0 (FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)) (FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) h5 h6
  have h7 : (FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan)) := by
    clear * -
    let X : Type _ := ℕ → TopologyByExample.FranklinRajagopalan
    intro h1
    let : FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan) := h1
    exact («conditional_rule.frechet-urysohn-implies-sequential» (X := X) : SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan))
  have h3 : SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan) := propLogic0 (FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) (SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan)) h4 h7
  have h8 : (SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (TopologyByExample.CountablyTightSpace (ℕ → TopologyByExample.FranklinRajagopalan)) := by
    clear * -
    let X : Type _ := ℕ → TopologyByExample.FranklinRajagopalan
    intro h1
    let : SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan) := h1
    exact («conditional_rule.sequential-implies-countable-tightness» (X := X) : TopologyByExample.CountablyTightSpace (ℕ → TopologyByExample.FranklinRajagopalan))
  have h2 : TopologyByExample.CountablyTightSpace (ℕ → TopologyByExample.FranklinRajagopalan) := propLogic3 (TopologyByExample.CountablyTightSpace (ℕ → TopologyByExample.FranklinRajagopalan)) (SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan)) h3 h8
  have h11 : FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.rationalSequenceCompactification_frechetUrysohn
  have h12 : (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)) → (SequentialSpace (OnePoint TopologyByExample.RationalSequence)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.RationalSequence
    intro h1
    let : FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence) := h1
    exact («conditional_rule.frechet-urysohn-implies-sequential» (X := X) : SequentialSpace (OnePoint TopologyByExample.RationalSequence))
  have h10 : SequentialSpace (OnePoint TopologyByExample.RationalSequence) := propLogic0 (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)) (SequentialSpace (OnePoint TopologyByExample.RationalSequence)) h11 h12
  have h13 : (SequentialSpace (OnePoint TopologyByExample.RationalSequence)) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.RationalSequence
    intro h1
    let : SequentialSpace (OnePoint TopologyByExample.RationalSequence) := h1
    exact («conditional_rule.sequential-implies-countable-tightness» (X := X) : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence))
  have h9 : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence) := propLogic3 (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence)) (SequentialSpace (OnePoint TopologyByExample.RationalSequence)) h10 h13
  have h14 : ((TopologyByExample.CountablyTightSpace ((ℕ → TopologyByExample.FranklinRajagopalan) ⊕ OnePoint TopologyByExample.RationalSequence)) ↔ (TopologyByExample.CountablyTightSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ∧ (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence))) := by
    clear * -
    let X : Type _ := ℕ → TopologyByExample.FranklinRajagopalan
    let Y : Type _ := OnePoint TopologyByExample.RationalSequence
    exact («conditional_rule.sum-countable-tightness» (X := X) (Y := Y) : (TopologyByExample.CountablyTightSpace ((ℕ → TopologyByExample.FranklinRajagopalan) ⊕ OnePoint TopologyByExample.RationalSequence)) ↔ (TopologyByExample.CountablyTightSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ∧ (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence)))
  have h1 : TopologyByExample.CountablyTightSpace ((ℕ → TopologyByExample.FranklinRajagopalan) ⊕ OnePoint TopologyByExample.RationalSequence) := propLogic25 (TopologyByExample.CountablyTightSpace ((ℕ → TopologyByExample.FranklinRajagopalan) ⊕ OnePoint TopologyByExample.RationalSequence)) (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence)) (TopologyByExample.CountablyTightSpace (ℕ → TopologyByExample.FranklinRajagopalan)) h2 h9 h14
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-power-plus-compactification/countable-tightness under ~tower-number-aleph-one: false
example (branchAxiom1 : ¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) : ¬(TopologyByExample.CountablyTightSpace ((ℕ → TopologyByExample.FranklinRajagopalan) ⊕ OnePoint TopologyByExample.RationalSequence)) := by
  classical
  have h3 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.FranklinRajagopalan) := (TopologyByExample.TailCleanup2MainClosures.franklinRajagopalan_not_countablyTightSpace_of_towerNumber_ne) branchAxiom1
  have h4 : (((TopologyByExample.CountablyTightSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinRajagopalan))) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    exact («conditional_rule.countable-power-countable-tightness» (X := X) : ((TopologyByExample.CountablyTightSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinRajagopalan)))
  have h2 : ¬(TopologyByExample.CountablyTightSpace (ℕ → TopologyByExample.FranklinRajagopalan)) := propLogic19 (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinRajagopalan) (TopologyByExample.CountablyTightSpace (ℕ → TopologyByExample.FranklinRajagopalan)) h3 h4
  have h5 : ((TopologyByExample.CountablyTightSpace ((ℕ → TopologyByExample.FranklinRajagopalan) ⊕ OnePoint TopologyByExample.RationalSequence)) ↔ (TopologyByExample.CountablyTightSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ∧ (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence))) := by
    clear * -
    let X : Type _ := ℕ → TopologyByExample.FranklinRajagopalan
    let Y : Type _ := OnePoint TopologyByExample.RationalSequence
    exact («conditional_rule.sum-countable-tightness» (X := X) (Y := Y) : (TopologyByExample.CountablyTightSpace ((ℕ → TopologyByExample.FranklinRajagopalan) ⊕ OnePoint TopologyByExample.RationalSequence)) ↔ (TopologyByExample.CountablyTightSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ∧ (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence)))
  have h1 : ¬(TopologyByExample.CountablyTightSpace ((ℕ → TopologyByExample.FranklinRajagopalan) ⊕ OnePoint TopologyByExample.RationalSequence)) := propLogic26 (TopologyByExample.CountablyTightSpace ((ℕ → TopologyByExample.FranklinRajagopalan) ⊕ OnePoint TopologyByExample.RationalSequence)) (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence)) (TopologyByExample.CountablyTightSpace (ℕ → TopologyByExample.FranklinRajagopalan)) h2 h5
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-power-plus-compactification/frechet-urysohn under tower-number-aleph-one: true
example (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : FrechetUrysohnSpace ((ℕ → TopologyByExample.FranklinRajagopalan) ⊕ OnePoint TopologyByExample.RationalSequence) := by
  classical
  have h3 : FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan) := (TopologyByExample.FranklinRajagopalanPower.firstCountableTopology_of_towerNumber_eq) branchAxiom1
  have h4 : (FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)) → (FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) := by
    clear * -
    let X : Type _ := ℕ → TopologyByExample.FranklinRajagopalan
    intro h1
    let : FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan) := h1
    exact («conditional_rule.first-countable-implies-frechet-urysohn» (X := X) : FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan))
  have h2 : FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan) := propLogic0 (FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)) (FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) h3 h4
  have h5 : FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.rationalSequenceCompactification_frechetUrysohn
  have h6 : ((FrechetUrysohnSpace ((ℕ → TopologyByExample.FranklinRajagopalan) ⊕ OnePoint TopologyByExample.RationalSequence)) ↔ (FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ∧ (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence))) := by
    clear * -
    let X : Type _ := ℕ → TopologyByExample.FranklinRajagopalan
    let Y : Type _ := OnePoint TopologyByExample.RationalSequence
    exact («conditional_rule.sum-frechet-urysohn» (X := X) (Y := Y) : (FrechetUrysohnSpace ((ℕ → TopologyByExample.FranklinRajagopalan) ⊕ OnePoint TopologyByExample.RationalSequence)) ↔ (FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ∧ (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)))
  have h1 : FrechetUrysohnSpace ((ℕ → TopologyByExample.FranklinRajagopalan) ⊕ OnePoint TopologyByExample.RationalSequence) := propLogic25 (FrechetUrysohnSpace ((ℕ → TopologyByExample.FranklinRajagopalan) ⊕ OnePoint TopologyByExample.RationalSequence)) (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)) (FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) h2 h5 h6
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-power-plus-compactification/frechet-urysohn under ~tower-number-aleph-one: false
example (branchAxiom1 : ¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) : ¬(FrechetUrysohnSpace ((ℕ → TopologyByExample.FranklinRajagopalan) ⊕ OnePoint TopologyByExample.RationalSequence)) := by
  classical
  have h3 : ¬(FrechetUrysohnSpace TopologyByExample.FranklinRajagopalan) := (TopologyByExample.TailCleanup2MainClosures.franklinRajagopalan_not_frechetUrysohnSpace_of_towerNumber_ne) branchAxiom1
  have h4 : (((FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (FrechetUrysohnSpace TopologyByExample.FranklinRajagopalan))) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    exact («conditional_rule.countable-power-frechet-urysohn» (X := X) : ((FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (FrechetUrysohnSpace TopologyByExample.FranklinRajagopalan)))
  have h2 : ¬(FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) := propLogic19 (FrechetUrysohnSpace TopologyByExample.FranklinRajagopalan) (FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) h3 h4
  have h5 : ((FrechetUrysohnSpace ((ℕ → TopologyByExample.FranklinRajagopalan) ⊕ OnePoint TopologyByExample.RationalSequence)) ↔ (FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ∧ (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence))) := by
    clear * -
    let X : Type _ := ℕ → TopologyByExample.FranklinRajagopalan
    let Y : Type _ := OnePoint TopologyByExample.RationalSequence
    exact («conditional_rule.sum-frechet-urysohn» (X := X) (Y := Y) : (FrechetUrysohnSpace ((ℕ → TopologyByExample.FranklinRajagopalan) ⊕ OnePoint TopologyByExample.RationalSequence)) ↔ (FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ∧ (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)))
  have h1 : ¬(FrechetUrysohnSpace ((ℕ → TopologyByExample.FranklinRajagopalan) ⊕ OnePoint TopologyByExample.RationalSequence)) := propLogic26 (FrechetUrysohnSpace ((ℕ → TopologyByExample.FranklinRajagopalan) ⊕ OnePoint TopologyByExample.RationalSequence)) (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)) (FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) h2 h5
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-power-plus-compactification/sequential under tower-number-aleph-one: true
example (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : SequentialSpace ((ℕ → TopologyByExample.FranklinRajagopalan) ⊕ OnePoint TopologyByExample.RationalSequence) := by
  classical
  have h4 : FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan) := (TopologyByExample.FranklinRajagopalanPower.firstCountableTopology_of_towerNumber_eq) branchAxiom1
  have h5 : (FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)) → (FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) := by
    clear * -
    let X : Type _ := ℕ → TopologyByExample.FranklinRajagopalan
    intro h1
    let : FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan) := h1
    exact («conditional_rule.first-countable-implies-frechet-urysohn» (X := X) : FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan))
  have h3 : FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan) := propLogic0 (FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)) (FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) h4 h5
  have h6 : (FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan)) := by
    clear * -
    let X : Type _ := ℕ → TopologyByExample.FranklinRajagopalan
    intro h1
    let : FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan) := h1
    exact («conditional_rule.frechet-urysohn-implies-sequential» (X := X) : SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan))
  have h2 : SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan) := propLogic0 (FrechetUrysohnSpace (ℕ → TopologyByExample.FranklinRajagopalan)) (SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan)) h3 h6
  have h8 : FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.rationalSequenceCompactification_frechetUrysohn
  have h9 : (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)) → (SequentialSpace (OnePoint TopologyByExample.RationalSequence)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.RationalSequence
    intro h1
    let : FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence) := h1
    exact («conditional_rule.frechet-urysohn-implies-sequential» (X := X) : SequentialSpace (OnePoint TopologyByExample.RationalSequence))
  have h7 : SequentialSpace (OnePoint TopologyByExample.RationalSequence) := propLogic0 (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)) (SequentialSpace (OnePoint TopologyByExample.RationalSequence)) h8 h9
  have h10 : ((SequentialSpace ((ℕ → TopologyByExample.FranklinRajagopalan) ⊕ OnePoint TopologyByExample.RationalSequence)) ↔ (SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ∧ (SequentialSpace (OnePoint TopologyByExample.RationalSequence))) := by
    clear * -
    let X : Type _ := ℕ → TopologyByExample.FranklinRajagopalan
    let Y : Type _ := OnePoint TopologyByExample.RationalSequence
    exact («conditional_rule.sum-sequential» (X := X) (Y := Y) : (SequentialSpace ((ℕ → TopologyByExample.FranklinRajagopalan) ⊕ OnePoint TopologyByExample.RationalSequence)) ↔ (SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ∧ (SequentialSpace (OnePoint TopologyByExample.RationalSequence)))
  have h1 : SequentialSpace ((ℕ → TopologyByExample.FranklinRajagopalan) ⊕ OnePoint TopologyByExample.RationalSequence) := propLogic25 (SequentialSpace ((ℕ → TopologyByExample.FranklinRajagopalan) ⊕ OnePoint TopologyByExample.RationalSequence)) (SequentialSpace (OnePoint TopologyByExample.RationalSequence)) (SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan)) h2 h7 h10
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-power-plus-compactification/sequential under ~tower-number-aleph-one: false
example (branchAxiom1 : ¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) : ¬(SequentialSpace ((ℕ → TopologyByExample.FranklinRajagopalan) ⊕ OnePoint TopologyByExample.RationalSequence)) := by
  classical
  have h3 : ¬(SequentialSpace TopologyByExample.FranklinRajagopalan) := (TopologyByExample.TailCleanup2MainClosures.franklinRajagopalan_not_sequentialSpace_of_towerNumber_ne) branchAxiom1
  have h4 : (((SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (SequentialSpace TopologyByExample.FranklinRajagopalan))) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    exact («conditional_rule.countable-power-sequential» (X := X) : ((SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan)) → (SequentialSpace TopologyByExample.FranklinRajagopalan)))
  have h2 : ¬(SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan)) := propLogic19 (SequentialSpace TopologyByExample.FranklinRajagopalan) (SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan)) h3 h4
  have h5 : ((SequentialSpace ((ℕ → TopologyByExample.FranklinRajagopalan) ⊕ OnePoint TopologyByExample.RationalSequence)) ↔ (SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ∧ (SequentialSpace (OnePoint TopologyByExample.RationalSequence))) := by
    clear * -
    let X : Type _ := ℕ → TopologyByExample.FranklinRajagopalan
    let Y : Type _ := OnePoint TopologyByExample.RationalSequence
    exact («conditional_rule.sum-sequential» (X := X) (Y := Y) : (SequentialSpace ((ℕ → TopologyByExample.FranklinRajagopalan) ⊕ OnePoint TopologyByExample.RationalSequence)) ↔ (SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan)) ∧ (SequentialSpace (OnePoint TopologyByExample.RationalSequence)))
  have h1 : ¬(SequentialSpace ((ℕ → TopologyByExample.FranklinRajagopalan) ⊕ OnePoint TopologyByExample.RationalSequence)) := propLogic26 (SequentialSpace ((ℕ → TopologyByExample.FranklinRajagopalan) ⊕ OnePoint TopologyByExample.RationalSequence)) (SequentialSpace (OnePoint TopologyByExample.RationalSequence)) (SequentialSpace (ℕ → TopologyByExample.FranklinRajagopalan)) h2 h5
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-space/gdelta-points under tower-number-aleph-one: true
example (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : ∀ x : TopologyByExample.FranklinRajagopalan, IsGδ ({x} : Set TopologyByExample.FranklinRajagopalan) := by
  classical
  have h2 : FirstCountableTopology TopologyByExample.FranklinRajagopalan := (TopologyByExample.FranklinRajagopalan.firstCountableTopology_of_towerNumber_eq) branchAxiom1
  have h4 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
  have h5 : (T2Space TopologyByExample.FranklinRajagopalan) → (T1Space TopologyByExample.FranklinRajagopalan) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    intro h1
    let : T2Space TopologyByExample.FranklinRajagopalan := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.FranklinRajagopalan)
  have h3 : T1Space TopologyByExample.FranklinRajagopalan := propLogic3 (T1Space TopologyByExample.FranklinRajagopalan) (T2Space TopologyByExample.FranklinRajagopalan) h4 h5
  have h6 : (FirstCountableTopology TopologyByExample.FranklinRajagopalan) → (T1Space TopologyByExample.FranklinRajagopalan) → (∀ x : TopologyByExample.FranklinRajagopalan, IsGδ ({x} : Set TopologyByExample.FranklinRajagopalan)) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    intro h1 h2
    let : FirstCountableTopology TopologyByExample.FranklinRajagopalan := h1
    let : T1Space TopologyByExample.FranklinRajagopalan := h2
    exact («conditional_rule.first-countable-t1-implies-gdelta-points» (X := X) : ∀ x : TopologyByExample.FranklinRajagopalan, IsGδ ({x} : Set TopologyByExample.FranklinRajagopalan))
  have h1 : ∀ x : TopologyByExample.FranklinRajagopalan, IsGδ ({x} : Set TopologyByExample.FranklinRajagopalan) := propLogic21 (FirstCountableTopology TopologyByExample.FranklinRajagopalan) (∀ x : TopologyByExample.FranklinRajagopalan, IsGδ ({x} : Set TopologyByExample.FranklinRajagopalan)) (T1Space TopologyByExample.FranklinRajagopalan) h2 h3 h6
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-space/gdelta-points under ~tower-number-aleph-one: false
example (branchAxiom1 : ¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) : ¬(∀ x : TopologyByExample.FranklinRajagopalan, IsGδ ({x} : Set TopologyByExample.FranklinRajagopalan)) := by
  classical
  have h2 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
  have h3 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
  have h4 : ¬(FirstCountableTopology TopologyByExample.FranklinRajagopalan) := (TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_of_towerNumber_ne) branchAxiom1
  have h5 : (WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan) → (T2Space TopologyByExample.FranklinRajagopalan) → (∀ x : TopologyByExample.FranklinRajagopalan, IsGδ ({x} : Set TopologyByExample.FranklinRajagopalan)) → (FirstCountableTopology TopologyByExample.FranklinRajagopalan) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    intro h1 h2 h3
    let : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := h1
    let : T2Space TopologyByExample.FranklinRajagopalan := h2
    exact («conditional_rule.weakly-locally-compact-t2-gdelta-points-implies-first-countable» (X := X) (h3 := h3) : FirstCountableTopology TopologyByExample.FranklinRajagopalan)
  have h1 : ¬(∀ x : TopologyByExample.FranklinRajagopalan, IsGδ ({x} : Set TopologyByExample.FranklinRajagopalan)) := propLogic9 (FirstCountableTopology TopologyByExample.FranklinRajagopalan) (∀ x : TopologyByExample.FranklinRajagopalan, IsGδ ({x} : Set TopologyByExample.FranklinRajagopalan)) (T2Space TopologyByExample.FranklinRajagopalan) (WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan) h2 h3 h4 h5
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-space/w-space under tower-number-aleph-one: true
example (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TopologyByExample.WSpace TopologyByExample.FranklinRajagopalan := by
  classical
  have h2 : FirstCountableTopology TopologyByExample.FranklinRajagopalan := (TopologyByExample.FranklinRajagopalan.firstCountableTopology_of_towerNumber_eq) branchAxiom1
  have h3 : (FirstCountableTopology TopologyByExample.FranklinRajagopalan) → (TopologyByExample.WSpace TopologyByExample.FranklinRajagopalan) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    intro h1
    let : FirstCountableTopology TopologyByExample.FranklinRajagopalan := h1
    exact («conditional_rule.first-countable-implies-w-space» (X := X) : TopologyByExample.WSpace TopologyByExample.FranklinRajagopalan)
  have h1 : TopologyByExample.WSpace TopologyByExample.FranklinRajagopalan := propLogic0 (FirstCountableTopology TopologyByExample.FranklinRajagopalan) (TopologyByExample.WSpace TopologyByExample.FranklinRajagopalan) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-space/w-space under ~tower-number-aleph-one: false
example (branchAxiom1 : ¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) : ¬(TopologyByExample.WSpace TopologyByExample.FranklinRajagopalan) := by
  classical
  have h2 : ¬(FrechetUrysohnSpace TopologyByExample.FranklinRajagopalan) := (TopologyByExample.TailCleanup2MainClosures.franklinRajagopalan_not_frechetUrysohnSpace_of_towerNumber_ne) branchAxiom1
  have h3 : (TopologyByExample.WSpace TopologyByExample.FranklinRajagopalan) → (FrechetUrysohnSpace TopologyByExample.FranklinRajagopalan) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    intro h1
    let : TopologyByExample.WSpace TopologyByExample.FranklinRajagopalan := h1
    exact («conditional_rule.w-space-implies-frechet-urysohn» (X := X) : FrechetUrysohnSpace TopologyByExample.FranklinRajagopalan)
  have h1 : ¬(TopologyByExample.WSpace TopologyByExample.FranklinRajagopalan) := propLogic11 (FrechetUrysohnSpace TopologyByExample.FranklinRajagopalan) (TopologyByExample.WSpace TopologyByExample.FranklinRajagopalan) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-space/weakly-first-countable under tower-number-aleph-one: true
example (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TopologyByExample.RadialMore.Weak TopologyByExample.FranklinRajagopalan := by
  classical
  have h2 : FirstCountableTopology TopologyByExample.FranklinRajagopalan := (TopologyByExample.FranklinRajagopalan.firstCountableTopology_of_towerNumber_eq) branchAxiom1
  have h3 : (FirstCountableTopology TopologyByExample.FranklinRajagopalan) → (TopologyByExample.RadialMore.Weak TopologyByExample.FranklinRajagopalan) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    intro h1
    let : FirstCountableTopology TopologyByExample.FranklinRajagopalan := h1
    exact («conditional_rule.first-countable-implies-weakly-first-countable» (X := X) : TopologyByExample.RadialMore.Weak TopologyByExample.FranklinRajagopalan)
  have h1 : TopologyByExample.RadialMore.Weak TopologyByExample.FranklinRajagopalan := propLogic0 (FirstCountableTopology TopologyByExample.FranklinRajagopalan) (TopologyByExample.RadialMore.Weak TopologyByExample.FranklinRajagopalan) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-space/weakly-first-countable under ~tower-number-aleph-one: false
example (branchAxiom1 : ¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) : ¬(TopologyByExample.RadialMore.Weak TopologyByExample.FranklinRajagopalan) := by
  classical
  have h2 : ¬(SequentialSpace TopologyByExample.FranklinRajagopalan) := (TopologyByExample.TailCleanup2MainClosures.franklinRajagopalan_not_sequentialSpace_of_towerNumber_ne) branchAxiom1
  have h3 : (TopologyByExample.RadialMore.Weak TopologyByExample.FranklinRajagopalan) → (SequentialSpace TopologyByExample.FranklinRajagopalan) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    intro h1
    let : TopologyByExample.RadialMore.Weak TopologyByExample.FranklinRajagopalan := h1
    exact («conditional_rule.weakly-first-countable-implies-sequential» (X := X) : SequentialSpace TopologyByExample.FranklinRajagopalan)
  have h1 : ¬(TopologyByExample.RadialMore.Weak TopologyByExample.FranklinRajagopalan) := propLogic11 (SequentialSpace TopologyByExample.FranklinRajagopalan) (TopologyByExample.RadialMore.Weak TopologyByExample.FranklinRajagopalan) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-space/well-based under tower-number-aleph-one: true
example (branchAxiom1 : TopologyByExample.towerNumber = Cardinal.aleph 1) : TopologyByExample.RadialMore.WellBased TopologyByExample.FranklinRajagopalan := by
  classical
  have h2 : FirstCountableTopology TopologyByExample.FranklinRajagopalan := (TopologyByExample.FranklinRajagopalan.firstCountableTopology_of_towerNumber_eq) branchAxiom1
  have h3 : (FirstCountableTopology TopologyByExample.FranklinRajagopalan) → (TopologyByExample.RadialMore.WellBased TopologyByExample.FranklinRajagopalan) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    intro h1
    let : FirstCountableTopology TopologyByExample.FranklinRajagopalan := h1
    exact («conditional_rule.first-countable-implies-well-based» (X := X) : TopologyByExample.RadialMore.WellBased TopologyByExample.FranklinRajagopalan)
  have h1 : TopologyByExample.RadialMore.WellBased TopologyByExample.FranklinRajagopalan := propLogic0 (FirstCountableTopology TopologyByExample.FranklinRajagopalan) (TopologyByExample.RadialMore.WellBased TopologyByExample.FranklinRajagopalan) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of franklin-rajagopalan-space/well-based under ~tower-number-aleph-one: false
example (branchAxiom1 : ¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) : ¬(TopologyByExample.RadialMore.WellBased TopologyByExample.FranklinRajagopalan) := by
  classical
  have h4 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
  have h5 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
  have h6 : (TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan) → (TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan) → (TopologyByExample.CountablePiWeight TopologyByExample.FranklinRajagopalan) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    intro h1 h2
    let : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := h2
    exact («conditional_rule.scattered-separable-implies-countable-pi-weight» (X := X) : TopologyByExample.CountablePiWeight TopologyByExample.FranklinRajagopalan)
  have h3 : TopologyByExample.CountablePiWeight TopologyByExample.FranklinRajagopalan := propLogic22 (TopologyByExample.CountablePiWeight TopologyByExample.FranklinRajagopalan) (TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan) (TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan) h4 h5 h6
  have h7 : (TopologyByExample.CountablePiWeight TopologyByExample.FranklinRajagopalan) → (TopologyByExample.CountablePiCharacter TopologyByExample.FranklinRajagopalan) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    intro h1
    let : TopologyByExample.CountablePiWeight TopologyByExample.FranklinRajagopalan := h1
    exact («conditional_rule.countable-pi-weight-implies-countable-pi-character» (X := X) : TopologyByExample.CountablePiCharacter TopologyByExample.FranklinRajagopalan)
  have h2 : TopologyByExample.CountablePiCharacter TopologyByExample.FranklinRajagopalan := propLogic3 (TopologyByExample.CountablePiCharacter TopologyByExample.FranklinRajagopalan) (TopologyByExample.CountablePiWeight TopologyByExample.FranklinRajagopalan) h3 h7
  have h9 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
  have h10 : (T2Space TopologyByExample.FranklinRajagopalan) → (T1Space TopologyByExample.FranklinRajagopalan) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    intro h1
    let : T2Space TopologyByExample.FranklinRajagopalan := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.FranklinRajagopalan)
  have h8 : T1Space TopologyByExample.FranklinRajagopalan := propLogic3 (T1Space TopologyByExample.FranklinRajagopalan) (T2Space TopologyByExample.FranklinRajagopalan) h9 h10
  have h11 : ¬(FirstCountableTopology TopologyByExample.FranklinRajagopalan) := (TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_of_towerNumber_ne) branchAxiom1
  have h12 : (TopologyByExample.CountablePiCharacter TopologyByExample.FranklinRajagopalan) → (TopologyByExample.RadialMore.WellBased TopologyByExample.FranklinRajagopalan) → (T1Space TopologyByExample.FranklinRajagopalan) → (FirstCountableTopology TopologyByExample.FranklinRajagopalan) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinRajagopalan
    intro h1 h2 h3
    let : TopologyByExample.CountablePiCharacter TopologyByExample.FranklinRajagopalan := h1
    let : TopologyByExample.RadialMore.WellBased TopologyByExample.FranklinRajagopalan := h2
    let : T1Space TopologyByExample.FranklinRajagopalan := h3
    exact («conditional_rule.countable-pi-character-well-based-t1-implies-first-countable» (X := X) : FirstCountableTopology TopologyByExample.FranklinRajagopalan)
  have h1 : ¬(TopologyByExample.RadialMore.WellBased TopologyByExample.FranklinRajagopalan) := propLogic24 (TopologyByExample.CountablePiCharacter TopologyByExample.FranklinRajagopalan) (FirstCountableTopology TopologyByExample.FranklinRajagopalan) (T1Space TopologyByExample.FranklinRajagopalan) (TopologyByExample.RadialMore.WellBased TopologyByExample.FranklinRajagopalan) h2 h8 h11 h12
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of knaster-rudin-bouquet/cardinality-at-most-c under continuum-at-least-aleph-omega: true
example (branchAxiom1 : Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) : Cardinal.mk TopologyByExample.KnasterRudinBouquet ≤ Cardinal.continuum := by
  classical
  have h2 : Cardinal.mk TopologyByExample.KnasterRudinBouquet = Cardinal.continuum := (show (Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.KnasterRudinBouquet = Cardinal.continuum) from by rw [TopologyByExample.BouquetClassical.rudin_card]; exact TopologyByExample.RudinDowker.cardinalityContinuum_of_alephOmega_le) branchAxiom1
  have h3 : (Cardinal.mk TopologyByExample.KnasterRudinBouquet = Cardinal.continuum) → (Cardinal.mk TopologyByExample.KnasterRudinBouquet ≤ Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.KnasterRudinBouquet
    intro h1
    exact («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := X) (h1 := h1) : Cardinal.mk TopologyByExample.KnasterRudinBouquet ≤ Cardinal.continuum)
  have h1 : Cardinal.mk TopologyByExample.KnasterRudinBouquet ≤ Cardinal.continuum := propLogic3 (Cardinal.mk TopologyByExample.KnasterRudinBouquet ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.KnasterRudinBouquet = Cardinal.continuum) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of knaster-rudin-bouquet/cardinality-at-most-c under ~continuum-at-least-aleph-omega: false
example (branchAxiom1 : ¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum)) : ¬(Cardinal.mk TopologyByExample.KnasterRudinBouquet ≤ Cardinal.continuum) := by
  classical
  have h3 : ∃ s : Set TopologyByExample.KnasterRudinBouquet, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.KnasterDowkerBouquet.closed_discrete TopologyByExample.RudinDowker.continuum_le_cardinal
  have h4 : (Cardinal.mk TopologyByExample.KnasterRudinBouquet < Cardinal.continuum) → (¬(∃ s : Set TopologyByExample.KnasterRudinBouquet, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s)) := by
    clear * -
    let X : Type _ := TopologyByExample.KnasterRudinBouquet
    intro h1
    exact («conditional_rule.cardinality-less-than-c-implies-not-closed-discrete-continuum» (X := X) (h1 := h1) : ¬(∃ s : Set TopologyByExample.KnasterRudinBouquet, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s))
  have h2 : ¬(Cardinal.mk TopologyByExample.KnasterRudinBouquet < Cardinal.continuum) := propLogic2 (Cardinal.mk TopologyByExample.KnasterRudinBouquet < Cardinal.continuum) (∃ s : Set TopologyByExample.KnasterRudinBouquet, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) h3 h4
  have h5 : ¬(Cardinal.mk TopologyByExample.KnasterRudinBouquet = Cardinal.continuum) := (show (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.KnasterRudinBouquet = Cardinal.continuum)) from by rw [TopologyByExample.BouquetClassical.rudin_card]; exact TopologyByExample.RudinDowker.not_cardinalityContinuum_of_not_alephOmega_le) branchAxiom1
  have h6 : (Cardinal.mk TopologyByExample.KnasterRudinBouquet ≤ Cardinal.continuum) → (¬(Cardinal.mk TopologyByExample.KnasterRudinBouquet < Cardinal.continuum)) → (Cardinal.mk TopologyByExample.KnasterRudinBouquet = Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.KnasterRudinBouquet
    intro h1 h2
    exact («conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := X) (h1 := h1) (h2 := h2) : Cardinal.mk TopologyByExample.KnasterRudinBouquet = Cardinal.continuum)
  have h1 : ¬(Cardinal.mk TopologyByExample.KnasterRudinBouquet ≤ Cardinal.continuum) := propLogic13 (Cardinal.mk TopologyByExample.KnasterRudinBouquet ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.KnasterRudinBouquet = Cardinal.continuum) (Cardinal.mk TopologyByExample.KnasterRudinBouquet < Cardinal.continuum) h2 h5 h6
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of lexicographic-dowker-cone/cardinality-at-most-c under continuum-at-least-aleph-omega: true
example (branchAxiom1 : Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) : Cardinal.mk TopologyByExample.LexicographicDowkerCone ≤ Cardinal.continuum := by
  classical
  have h2 : Cardinal.mk TopologyByExample.LexicographicDowkerCone = Cardinal.continuum := (TopologyByExample.LexicographicDowkerCone.cardinalityContinuum_of_alephOmega_le) branchAxiom1
  have h3 : (Cardinal.mk TopologyByExample.LexicographicDowkerCone = Cardinal.continuum) → (Cardinal.mk TopologyByExample.LexicographicDowkerCone ≤ Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.LexicographicDowkerCone
    intro h1
    exact («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := X) (h1 := h1) : Cardinal.mk TopologyByExample.LexicographicDowkerCone ≤ Cardinal.continuum)
  have h1 : Cardinal.mk TopologyByExample.LexicographicDowkerCone ≤ Cardinal.continuum := propLogic3 (Cardinal.mk TopologyByExample.LexicographicDowkerCone ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.LexicographicDowkerCone = Cardinal.continuum) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of lexicographic-dowker-cone/cardinality-at-most-c under ~continuum-at-least-aleph-omega: false
example (branchAxiom1 : ¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum)) : ¬(Cardinal.mk TopologyByExample.LexicographicDowkerCone ≤ Cardinal.continuum) := by
  classical
  have h4 : (((PreconnectedSpace TopologyByExample.LexicographicDowkerCone))) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinDowker.Space
    exact («conditional_rule.pathless-cone-connected» (X := X) : ((PreconnectedSpace TopologyByExample.LexicographicDowkerCone)))
  have h3 : PreconnectedSpace TopologyByExample.LexicographicDowkerCone := propLogic27 (PreconnectedSpace TopologyByExample.LexicographicDowkerCone) h4
  have h8 : NormalSpace TopologyByExample.RudinDowker.Space := inferInstance
  have h11 : T2Space TopologyByExample.RudinDowker.Space := inferInstance
  have h12 : (T2Space TopologyByExample.RudinDowker.Space) → (T1Space TopologyByExample.RudinDowker.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinDowker.Space
    intro h1
    let : T2Space TopologyByExample.RudinDowker.Space := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.RudinDowker.Space)
  have h10 : T1Space TopologyByExample.RudinDowker.Space := propLogic3 (T1Space TopologyByExample.RudinDowker.Space) (T2Space TopologyByExample.RudinDowker.Space) h11 h12
  have h14 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_countablyParacompactSpace
  have h15 : (CountablyCompactSpace TopologyByExample.RudinDowker.Space) → (TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinDowker.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinDowker.Space
    intro h1
    let : CountablyCompactSpace TopologyByExample.RudinDowker.Space := h1
    exact («conditional_rule.countably-compact-implies-countably-paracompact» (X := X) : TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinDowker.Space)
  have h13 : ¬(CountablyCompactSpace TopologyByExample.RudinDowker.Space) := propLogic28 (CountablyCompactSpace TopologyByExample.RudinDowker.Space) (TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinDowker.Space) h14 h15
  have h16 : (T1Space TopologyByExample.RudinDowker.Space) → (∀ s : Set TopologyByExample.RudinDowker.Space, s.Infinite → ∃ x, AccPt x (𝓟 s)) → (CountablyCompactSpace TopologyByExample.RudinDowker.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinDowker.Space
    intro h1 h2
    let : T1Space TopologyByExample.RudinDowker.Space := h1
    exact («conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := X) (h2 := h2) : CountablyCompactSpace TopologyByExample.RudinDowker.Space)
  have h9 : ¬(∀ s : Set TopologyByExample.RudinDowker.Space, s.Infinite → ∃ x, AccPt x (𝓟 s)) := propLogic29 (CountablyCompactSpace TopologyByExample.RudinDowker.Space) (∀ s : Set TopologyByExample.RudinDowker.Space, s.Infinite → ∃ x, AccPt x (𝓟 s)) (T1Space TopologyByExample.RudinDowker.Space) h10 h13 h16
  have h17 : (NormalSpace TopologyByExample.RudinDowker.Space) → (TopologyByExample.PseudocompactSpace TopologyByExample.RudinDowker.Space) → (∀ s : Set TopologyByExample.RudinDowker.Space, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinDowker.Space
    intro h1 h2
    let : NormalSpace TopologyByExample.RudinDowker.Space := h1
    let : TopologyByExample.PseudocompactSpace TopologyByExample.RudinDowker.Space := h2
    exact («conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := X) : ∀ s : Set TopologyByExample.RudinDowker.Space, s.Infinite → ∃ x, AccPt x (𝓟 s))
  have h7 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RudinDowker.Space) := propLogic12 (∀ s : Set TopologyByExample.RudinDowker.Space, s.Infinite → ∃ x, AccPt x (𝓟 s)) (NormalSpace TopologyByExample.RudinDowker.Space) (TopologyByExample.PseudocompactSpace TopologyByExample.RudinDowker.Space) h8 h9 h17
  have h18 : (((TopologyByExample.PseudocompactSpace TopologyByExample.LexicographicDowkerCone) → (TopologyByExample.PseudocompactSpace TopologyByExample.RudinDowker.Space))) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinDowker.Space
    exact («conditional_rule.pathless-cone-pseudocompact-reflection» (X := X) : ((TopologyByExample.PseudocompactSpace TopologyByExample.LexicographicDowkerCone) → (TopologyByExample.PseudocompactSpace TopologyByExample.RudinDowker.Space)))
  have h6 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.LexicographicDowkerCone) := propLogic30 (TopologyByExample.PseudocompactSpace TopologyByExample.LexicographicDowkerCone) (TopologyByExample.PseudocompactSpace TopologyByExample.RudinDowker.Space) h7 h18
  have h19 : (TopologyByExample.StronglyConnectedSpace TopologyByExample.LexicographicDowkerCone) → (TopologyByExample.PseudocompactSpace TopologyByExample.LexicographicDowkerCone) := by
    clear * -
    let X : Type _ := TopologyByExample.LexicographicDowkerCone
    intro h1
    let : TopologyByExample.StronglyConnectedSpace TopologyByExample.LexicographicDowkerCone := h1
    exact («conditional_rule.strongly-connected-implies-pseudocompact» (X := X) : TopologyByExample.PseudocompactSpace TopologyByExample.LexicographicDowkerCone)
  have h5 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.LexicographicDowkerCone) := propLogic11 (TopologyByExample.PseudocompactSpace TopologyByExample.LexicographicDowkerCone) (TopologyByExample.StronglyConnectedSpace TopologyByExample.LexicographicDowkerCone) h6 h19
  have h20 : (PreconnectedSpace TopologyByExample.LexicographicDowkerCone) → (Cardinal.mk TopologyByExample.LexicographicDowkerCone < Cardinal.continuum) → (TopologyByExample.StronglyConnectedSpace TopologyByExample.LexicographicDowkerCone) := by
    clear * -
    let X : Type _ := TopologyByExample.LexicographicDowkerCone
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.LexicographicDowkerCone := h1
    exact («conditional_rule.connected-less-than-continuum-implies-strongly-connected» (X := X) (h2 := h2) : TopologyByExample.StronglyConnectedSpace TopologyByExample.LexicographicDowkerCone)
  have h2 : ¬(Cardinal.mk TopologyByExample.LexicographicDowkerCone < Cardinal.continuum) := propLogic31 (Cardinal.mk TopologyByExample.LexicographicDowkerCone < Cardinal.continuum) (PreconnectedSpace TopologyByExample.LexicographicDowkerCone) (TopologyByExample.StronglyConnectedSpace TopologyByExample.LexicographicDowkerCone) h3 h5 h20
  have h21 : ¬(Cardinal.mk TopologyByExample.LexicographicDowkerCone = Cardinal.continuum) := (TopologyByExample.LexicographicDowkerCone.not_cardinalityContinuum_of_not_alephOmega_le) branchAxiom1
  have h22 : (Cardinal.mk TopologyByExample.LexicographicDowkerCone ≤ Cardinal.continuum) → (¬(Cardinal.mk TopologyByExample.LexicographicDowkerCone < Cardinal.continuum)) → (Cardinal.mk TopologyByExample.LexicographicDowkerCone = Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.LexicographicDowkerCone
    intro h1 h2
    exact («conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := X) (h1 := h1) (h2 := h2) : Cardinal.mk TopologyByExample.LexicographicDowkerCone = Cardinal.continuum)
  have h1 : ¬(Cardinal.mk TopologyByExample.LexicographicDowkerCone ≤ Cardinal.continuum) := propLogic13 (Cardinal.mk TopologyByExample.LexicographicDowkerCone ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.LexicographicDowkerCone = Cardinal.continuum) (Cardinal.mk TopologyByExample.LexicographicDowkerCone < Cardinal.continuum) h2 h21 h22
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of lexicographic-integer-omega-one/cardinality-at-most-c under continuum-power-aleph-one: true
example (branchAxiom1 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne ≤ Cardinal.continuum := by
  classical
  have h2 : Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne = Cardinal.continuum := (TopologyByExample.CardinalArithmeticCases.lexicographic_continuum) branchAxiom1
  have h3 : (Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne = Cardinal.continuum) → (Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne ≤ Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.LexicographicIntegerOmegaOne
    intro h1
    exact («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := X) (h1 := h1) : Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne ≤ Cardinal.continuum)
  have h1 : Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne ≤ Cardinal.continuum := propLogic3 (Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne = Cardinal.continuum) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of lexicographic-integer-omega-one/cardinality-at-most-c under ~continuum-power-aleph-one: false
example (branchAxiom1 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne ≤ Cardinal.continuum) := by
  classical
  have h2 : ¬(Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne < Cardinal.continuum) := TopologyByExample.LexicographicIntegerOmegaOne.cardinality_not_less
  have h3 : ¬(Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne = Cardinal.continuum) := (TopologyByExample.CardinalArithmeticCases.lexicographic_not_continuum) branchAxiom1
  have h4 : (Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne ≤ Cardinal.continuum) → (¬(Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne < Cardinal.continuum)) → (Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne = Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.LexicographicIntegerOmegaOne
    intro h1 h2
    exact («conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := X) (h1 := h1) (h2 := h2) : Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne = Cardinal.continuum)
  have h1 : ¬(Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne ≤ Cardinal.continuum) := propLogic13 (Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne = Cardinal.continuum) (Cardinal.mk TopologyByExample.LexicographicIntegerOmegaOne < Cardinal.continuum) h2 h3 h4
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of omega-one-closed-extension/cardinality-c under ch: true
example (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) = Cardinal.continuum := by
  classical
  have h2 : Cardinal.mk TopologyByExample.OmegaOne = Cardinal.continuum := (show (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OmegaOne = Cardinal.continuum) from TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalities.omegaOne) branchAxiom1
  have h3 : ((Cardinal.mk (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) = Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.OmegaOne = Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    exact («conditional_rule.closed-extension-cardinality-c» (X := X) : (Cardinal.mk (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) = Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.OmegaOne = Cardinal.continuum))
  have h1 : Cardinal.mk (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) = Cardinal.continuum := propLogic4 (Cardinal.mk (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) = Cardinal.continuum) (Cardinal.mk TopologyByExample.OmegaOne = Cardinal.continuum) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of omega-one-closed-extension/cardinality-c under ~ch: false
example (branchAxiom1 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(Cardinal.mk (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) = Cardinal.continuum) := by
  classical
  have h2 : ¬(Cardinal.mk TopologyByExample.OmegaOne = Cardinal.continuum) := (show (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OmegaOne = Cardinal.continuum)) from TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.OrdinalCardinalities.omegaOne) branchAxiom1
  have h3 : ((Cardinal.mk (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) = Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.OmegaOne = Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    exact («conditional_rule.closed-extension-cardinality-c» (X := X) : (Cardinal.mk (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) = Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.OmegaOne = Cardinal.continuum))
  have h1 : ¬(Cardinal.mk (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) = Cardinal.continuum) := propLogic5 (Cardinal.mk (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) = Cardinal.continuum) (Cardinal.mk TopologyByExample.OmegaOne = Cardinal.continuum) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of omega-one-closed-extension/cardinality-less-than-c under ch: false
example (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(Cardinal.mk (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) < Cardinal.continuum) := by
  classical
  have h2 : ¬(Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum) := (show (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum)) from TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalities.omegaOne) branchAxiom1
  have h3 : ((Cardinal.mk (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    exact («conditional_rule.closed-extension-cardinality-less-than-c» (X := X) : (Cardinal.mk (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum))
  have h1 : ¬(Cardinal.mk (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) < Cardinal.continuum) := propLogic5 (Cardinal.mk (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) < Cardinal.continuum) (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of omega-one-closed-extension/cardinality-less-than-c under ~ch: true
example (branchAxiom1 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Cardinal.mk (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) < Cardinal.continuum := by
  classical
  have h2 : Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum := (show (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum) from TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalities.omegaOne) branchAxiom1
  have h3 : ((Cardinal.mk (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    exact («conditional_rule.closed-extension-cardinality-less-than-c» (X := X) : (Cardinal.mk (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum))
  have h1 : Cardinal.mk (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) < Cardinal.continuum := propLogic4 (Cardinal.mk (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) < Cardinal.continuum) (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of omega-one-plus-one/cardinality-c under ch: true
example (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (OnePoint TopologyByExample.OmegaOne) = Cardinal.continuum := by
  classical
  have h2 : Cardinal.mk TopologyByExample.OmegaOne = Cardinal.continuum := (show (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OmegaOne = Cardinal.continuum) from TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalities.omegaOne) branchAxiom1
  have h3 : (Cardinal.mk TopologyByExample.OmegaOne = Cardinal.continuum) → (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) = Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    exact («conditional_rule.one-point-compactification-cardinality-c» (X := X) (h1 := h1) : Cardinal.mk (OnePoint TopologyByExample.OmegaOne) = Cardinal.continuum)
  have h1 : Cardinal.mk (OnePoint TopologyByExample.OmegaOne) = Cardinal.continuum := propLogic3 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) = Cardinal.continuum) (Cardinal.mk TopologyByExample.OmegaOne = Cardinal.continuum) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of omega-one-plus-one/cardinality-c under ~ch: false
example (branchAxiom1 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(Cardinal.mk (OnePoint TopologyByExample.OmegaOne) = Cardinal.continuum) := by
  classical
  have h3 : Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum := (show (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum) from TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalities.omegaOne) branchAxiom1
  have h4 : ((Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    exact («conditional_rule.one-point-compactification-cardinality-less-than-c» (X := X) : (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum))
  have h2 : Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum := propLogic4 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum) h3 h4
  have h5 : (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) = Cardinal.continuum) → (¬(Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OmegaOne
    intro h1
    exact («conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := X) (h1 := h1) : ¬(Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum))
  have h1 : ¬(Cardinal.mk (OnePoint TopologyByExample.OmegaOne) = Cardinal.continuum) := propLogic2 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) = Cardinal.continuum) (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) h2 h5
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of omega-one-plus-one/cardinality-less-than-c under ch: false
example (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) := by
  classical
  have h2 : ¬(Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum) := (show (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum)) from TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalities.omegaOne) branchAxiom1
  have h3 : ((Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    exact («conditional_rule.one-point-compactification-cardinality-less-than-c» (X := X) : (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum))
  have h1 : ¬(Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) := propLogic5 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of omega-one-plus-one/cardinality-less-than-c under ~ch: true
example (branchAxiom1 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum := by
  classical
  have h2 : Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum := (show (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum) from TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalities.omegaOne) branchAxiom1
  have h3 : ((Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    exact («conditional_rule.one-point-compactification-cardinality-less-than-c» (X := X) : (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum))
  have h1 : Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum := propLogic4 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of omega-one-times-successor/cardinality-c under ch: true
example (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) = Cardinal.continuum := by
  classical
  have h2 : Cardinal.mk TopologyByExample.OmegaOne = Cardinal.continuum := (show (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OmegaOne = Cardinal.continuum) from TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalities.omegaOne) branchAxiom1
  have h4 : (Cardinal.mk TopologyByExample.OmegaOne = Cardinal.continuum) → (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) = Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    exact («conditional_rule.one-point-compactification-cardinality-c» (X := X) (h1 := h1) : Cardinal.mk (OnePoint TopologyByExample.OmegaOne) = Cardinal.continuum)
  have h3 : Cardinal.mk (OnePoint TopologyByExample.OmegaOne) = Cardinal.continuum := propLogic3 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) = Cardinal.continuum) (Cardinal.mk TopologyByExample.OmegaOne = Cardinal.continuum) h2 h4
  have h5 : (Cardinal.mk TopologyByExample.OmegaOne = Cardinal.continuum) → (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) = Cardinal.continuum) → (Cardinal.mk (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) = Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    let Y : Type _ := OnePoint TopologyByExample.OmegaOne
    intro h1 h2
    exact («conditional_rule.product-cardinality-c» (X := X) (Y := Y) (h1 := h1) (h2 := h2) : Cardinal.mk (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) = Cardinal.continuum)
  have h1 : Cardinal.mk (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) = Cardinal.continuum := propLogic10 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) = Cardinal.continuum) (Cardinal.mk TopologyByExample.OmegaOne = Cardinal.continuum) (Cardinal.mk (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) = Cardinal.continuum) h2 h3 h5
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of omega-one-times-successor/cardinality-c under ~ch: false
example (branchAxiom1 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(Cardinal.mk (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) = Cardinal.continuum) := by
  classical
  have h3 : Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum := (show (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum) from TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalities.omegaOne) branchAxiom1
  have h5 : ((Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    exact («conditional_rule.one-point-compactification-cardinality-less-than-c» (X := X) : (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum))
  have h4 : Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum := propLogic4 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum) h3 h5
  have h6 : (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum) → (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) → (Cardinal.mk (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    let Y : Type _ := OnePoint TopologyByExample.OmegaOne
    intro h1 h2
    exact («conditional_rule.product-cardinality-less-than-c» (X := X) (Y := Y) (h1 := h1) (h2 := h2) : Cardinal.mk (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum)
  have h2 : Cardinal.mk (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum := propLogic10 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum) (Cardinal.mk (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) h3 h4 h6
  have h7 : (Cardinal.mk (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) = Cardinal.continuum) → (¬(Cardinal.mk (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne
    intro h1
    exact («conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := X) (h1 := h1) : ¬(Cardinal.mk (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum))
  have h1 : ¬(Cardinal.mk (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) = Cardinal.continuum) := propLogic2 (Cardinal.mk (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) = Cardinal.continuum) (Cardinal.mk (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) h2 h7
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of omega-one-times-successor/cardinality-less-than-c under ch: false
example (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(Cardinal.mk (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) := by
  classical
  have h2 : ¬(Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum) := (show (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum)) from TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalities.omegaOne) branchAxiom1
  have h3 : Nonempty TopologyByExample.OmegaOne := inferInstance
  have h4 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  have h5 : ((Cardinal.mk (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum) ∧ (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum)) := by
    clear * - h3 h4
    let X : Type _ := TopologyByExample.OmegaOne
    let Y : Type _ := OnePoint TopologyByExample.OmegaOne
    let : Nonempty TopologyByExample.OmegaOne := h3
    let : Nonempty (OnePoint TopologyByExample.OmegaOne) := h4
    exact («conditional_rule.product-cardinality-less-than-c-reflects» (X := X) (Y := Y) : (Cardinal.mk (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum) ∧ (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum))
  have h1 : ¬(Cardinal.mk (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) := propLogic18 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum) (Cardinal.mk (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) h2 h5
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of omega-one-times-successor/cardinality-less-than-c under ~ch: true
example (branchAxiom1 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Cardinal.mk (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum := by
  classical
  have h2 : Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum := (show (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum) from TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalities.omegaOne) branchAxiom1
  have h4 : ((Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    exact («conditional_rule.one-point-compactification-cardinality-less-than-c» (X := X) : (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum))
  have h3 : Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum := propLogic4 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum) h2 h4
  have h5 : (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum) → (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) → (Cardinal.mk (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    let Y : Type _ := OnePoint TopologyByExample.OmegaOne
    intro h1 h2
    exact («conditional_rule.product-cardinality-less-than-c» (X := X) (Y := Y) (h1 := h1) (h2 := h2) : Cardinal.mk (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum)
  have h1 : Cardinal.mk (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum := propLogic10 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum) (Cardinal.mk (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) h2 h3 h5
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of opc-two-left-ray-omega-one/cardinality-c under ch: true
example (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (OnePoint (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay)) = Cardinal.continuum := by
  classical
  have h3 : Cardinal.mk TopologyByExample.LeftRay = Cardinal.continuum := (show (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.LeftRay = Cardinal.continuum) from TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalities.leftRay) branchAxiom1
  have h4 : (Cardinal.mk TopologyByExample.LeftRay = Cardinal.continuum) → (Cardinal.mk TopologyByExample.LeftRay = Cardinal.continuum) → (Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) = Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.LeftRay
    let Y : Type _ := TopologyByExample.LeftRay
    intro h1 h2
    exact («conditional_rule.sum-cardinality-c» (X := X) (Y := Y) (h1 := h1) (h2 := h2) : Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) = Cardinal.continuum)
  have h2 : Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) = Cardinal.continuum := propLogic32 (Cardinal.mk TopologyByExample.LeftRay = Cardinal.continuum) (Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) = Cardinal.continuum) h3 h3 h4
  have h5 : (Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) = Cardinal.continuum) → (Cardinal.mk (OnePoint (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay)) = Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay
    intro h1
    exact («conditional_rule.one-point-compactification-cardinality-c» (X := X) (h1 := h1) : Cardinal.mk (OnePoint (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay)) = Cardinal.continuum)
  have h1 : Cardinal.mk (OnePoint (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay)) = Cardinal.continuum := propLogic3 (Cardinal.mk (OnePoint (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay)) = Cardinal.continuum) (Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) = Cardinal.continuum) h2 h5
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of opc-two-left-ray-omega-one/cardinality-c under ~ch: false
example (branchAxiom1 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(Cardinal.mk (OnePoint (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay)) = Cardinal.continuum) := by
  classical
  have h4 : Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum := (show (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum) from TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalities.leftRay) branchAxiom1
  have h5 : ((Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.LeftRay
    let Y : Type _ := TopologyByExample.LeftRay
    exact («conditional_rule.sum-cardinality-less-than-c» (X := X) (Y := Y) : (Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum))
  have h3 : Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum := propLogic33 (Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum) (Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum) h4 h4 h5
  have h6 : ((Cardinal.mk (OnePoint (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay)) < Cardinal.continuum) ↔ (Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay
    exact («conditional_rule.one-point-compactification-cardinality-less-than-c» (X := X) : (Cardinal.mk (OnePoint (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay)) < Cardinal.continuum) ↔ (Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum))
  have h2 : Cardinal.mk (OnePoint (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay)) < Cardinal.continuum := propLogic4 (Cardinal.mk (OnePoint (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay)) < Cardinal.continuum) (Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum) h3 h6
  have h7 : (Cardinal.mk (OnePoint (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay)) = Cardinal.continuum) → (¬(Cardinal.mk (OnePoint (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay)) < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := OnePoint (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay)
    intro h1
    exact («conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := X) (h1 := h1) : ¬(Cardinal.mk (OnePoint (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay)) < Cardinal.continuum))
  have h1 : ¬(Cardinal.mk (OnePoint (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay)) = Cardinal.continuum) := propLogic2 (Cardinal.mk (OnePoint (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay)) = Cardinal.continuum) (Cardinal.mk (OnePoint (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay)) < Cardinal.continuum) h2 h7
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of opc-two-left-ray-omega-one/cardinality-less-than-c under ch: false
example (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(Cardinal.mk (OnePoint (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay)) < Cardinal.continuum) := by
  classical
  have h3 : ¬(Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum) := (show (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum)) from TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalities.leftRay) branchAxiom1
  have h4 : ((Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.LeftRay
    let Y : Type _ := TopologyByExample.LeftRay
    exact («conditional_rule.sum-cardinality-less-than-c» (X := X) (Y := Y) : (Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum))
  have h2 : ¬(Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum) := propLogic34 (Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum) (Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum) h3 h4
  have h5 : ((Cardinal.mk (OnePoint (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay)) < Cardinal.continuum) ↔ (Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay
    exact («conditional_rule.one-point-compactification-cardinality-less-than-c» (X := X) : (Cardinal.mk (OnePoint (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay)) < Cardinal.continuum) ↔ (Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum))
  have h1 : ¬(Cardinal.mk (OnePoint (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay)) < Cardinal.continuum) := propLogic5 (Cardinal.mk (OnePoint (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay)) < Cardinal.continuum) (Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum) h2 h5
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of opc-two-left-ray-omega-one/cardinality-less-than-c under ~ch: true
example (branchAxiom1 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Cardinal.mk (OnePoint (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay)) < Cardinal.continuum := by
  classical
  have h3 : Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum := (show (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum) from TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalities.leftRay) branchAxiom1
  have h4 : ((Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.LeftRay
    let Y : Type _ := TopologyByExample.LeftRay
    exact («conditional_rule.sum-cardinality-less-than-c» (X := X) (Y := Y) : (Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum))
  have h2 : Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum := propLogic33 (Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum) (Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum) h3 h3 h4
  have h5 : ((Cardinal.mk (OnePoint (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay)) < Cardinal.continuum) ↔ (Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay
    exact («conditional_rule.one-point-compactification-cardinality-less-than-c» (X := X) : (Cardinal.mk (OnePoint (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay)) < Cardinal.continuum) ↔ (Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum))
  have h1 : Cardinal.mk (OnePoint (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay)) < Cardinal.continuum := propLogic4 (Cardinal.mk (OnePoint (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay)) < Cardinal.continuum) (Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum) h2 h5
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of rudin-arc-space/cardinality-at-most-c under continuum-at-least-aleph-omega: true
example (branchAxiom1 : Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) : Cardinal.mk TopologyByExample.RudinArcSpace ≤ Cardinal.continuum := by
  classical
  have h2 : Cardinal.mk TopologyByExample.RudinArcSpace = Cardinal.continuum := (TopologyByExample.RudinArcSpace.cardinalityContinuum_of_alephOmega_le) branchAxiom1
  have h3 : (Cardinal.mk TopologyByExample.RudinArcSpace = Cardinal.continuum) → (Cardinal.mk TopologyByExample.RudinArcSpace ≤ Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinArcSpace
    intro h1
    exact («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := X) (h1 := h1) : Cardinal.mk TopologyByExample.RudinArcSpace ≤ Cardinal.continuum)
  have h1 : Cardinal.mk TopologyByExample.RudinArcSpace ≤ Cardinal.continuum := propLogic3 (Cardinal.mk TopologyByExample.RudinArcSpace ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.RudinArcSpace = Cardinal.continuum) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of rudin-arc-space/cardinality-at-most-c under ~continuum-at-least-aleph-omega: false
example (branchAxiom1 : ¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum)) : ¬(Cardinal.mk TopologyByExample.RudinArcSpace ≤ Cardinal.continuum) := by
  classical
  have h4 : T2Space TopologyByExample.RudinArcSpace := inferInstance
  have h5 : LocallyPathConnectedSpace TopologyByExample.RudinArcSpace := inferInstance
  have h6 : (T2Space TopologyByExample.RudinArcSpace) → (LocallyPathConnectedSpace TopologyByExample.RudinArcSpace) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RudinArcSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinArcSpace
    intro h1 h2
    let : T2Space TopologyByExample.RudinArcSpace := h1
    let : LocallyPathConnectedSpace TopologyByExample.RudinArcSpace := h2
    exact («conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := X) : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RudinArcSpace)
  have h3 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RudinArcSpace := propLogic35 (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RudinArcSpace) (LocallyPathConnectedSpace TopologyByExample.RudinArcSpace) (T2Space TopologyByExample.RudinArcSpace) h4 h5 h6
  have h9 : ¬(CompletelyNormalSpace TopologyByExample.RudinArcSpace) := TopologyByExample.RudinArcSpace.not_completelyNormalSpace
  have h10 : (∃ o : LinearOrder TopologyByExample.RudinArcSpace, @OrderTopology TopologyByExample.RudinArcSpace _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.RudinArcSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinArcSpace
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.RudinArcSpace)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.RudinArcSpace)
  have h8 : ¬(∃ o : LinearOrder TopologyByExample.RudinArcSpace, @OrderTopology TopologyByExample.RudinArcSpace _ o.toPreorder) := propLogic11 (CompletelyNormalSpace TopologyByExample.RudinArcSpace) (∃ o : LinearOrder TopologyByExample.RudinArcSpace, @OrderTopology TopologyByExample.RudinArcSpace _ o.toPreorder) h9 h10
  have h11 : (DiscreteTopology TopologyByExample.RudinArcSpace) → (∃ o : LinearOrder TopologyByExample.RudinArcSpace, @OrderTopology TopologyByExample.RudinArcSpace _ o.toPreorder) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinArcSpace
    intro h1
    let : DiscreteTopology TopologyByExample.RudinArcSpace := h1
    exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder TopologyByExample.RudinArcSpace, @OrderTopology TopologyByExample.RudinArcSpace _ o.toPreorder)
  have h7 : ¬(DiscreteTopology TopologyByExample.RudinArcSpace) := propLogic28 (DiscreteTopology TopologyByExample.RudinArcSpace) (∃ o : LinearOrder TopologyByExample.RudinArcSpace, @OrderTopology TopologyByExample.RudinArcSpace _ o.toPreorder) h8 h11
  have h12 : (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RudinArcSpace) → (Cardinal.mk TopologyByExample.RudinArcSpace < Cardinal.continuum) → (DiscreteTopology TopologyByExample.RudinArcSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinArcSpace
    intro h1 h2
    let : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RudinArcSpace := h1
    exact («conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology TopologyByExample.RudinArcSpace)
  have h2 : ¬(Cardinal.mk TopologyByExample.RudinArcSpace < Cardinal.continuum) := propLogic36 (Cardinal.mk TopologyByExample.RudinArcSpace < Cardinal.continuum) (DiscreteTopology TopologyByExample.RudinArcSpace) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RudinArcSpace) h3 h7 h12
  have h13 : ¬(Cardinal.mk TopologyByExample.RudinArcSpace = Cardinal.continuum) := (TopologyByExample.RudinArcSpace.not_cardinalityContinuum_of_not_alephOmega_le) branchAxiom1
  have h14 : (Cardinal.mk TopologyByExample.RudinArcSpace ≤ Cardinal.continuum) → (¬(Cardinal.mk TopologyByExample.RudinArcSpace < Cardinal.continuum)) → (Cardinal.mk TopologyByExample.RudinArcSpace = Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinArcSpace
    intro h1 h2
    exact («conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := X) (h1 := h1) (h2 := h2) : Cardinal.mk TopologyByExample.RudinArcSpace = Cardinal.continuum)
  have h1 : ¬(Cardinal.mk TopologyByExample.RudinArcSpace ≤ Cardinal.continuum) := propLogic13 (Cardinal.mk TopologyByExample.RudinArcSpace ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.RudinArcSpace = Cardinal.continuum) (Cardinal.mk TopologyByExample.RudinArcSpace < Cardinal.continuum) h2 h13 h14
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of rudin-bernstein-space/cardinality-at-most-c under continuum-at-least-aleph-omega: true
example (branchAxiom1 : Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) : Cardinal.mk TopologyByExample.RudinBernsteinSpace ≤ Cardinal.continuum := by
  classical
  have h2 : Cardinal.mk TopologyByExample.RudinBernsteinSpace = Cardinal.continuum := (TopologyByExample.RudinBernsteinSpace.cardinalityContinuum_of_alephOmega_le) branchAxiom1
  have h3 : (Cardinal.mk TopologyByExample.RudinBernsteinSpace = Cardinal.continuum) → (Cardinal.mk TopologyByExample.RudinBernsteinSpace ≤ Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinBernsteinSpace
    intro h1
    exact («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := X) (h1 := h1) : Cardinal.mk TopologyByExample.RudinBernsteinSpace ≤ Cardinal.continuum)
  have h1 : Cardinal.mk TopologyByExample.RudinBernsteinSpace ≤ Cardinal.continuum := propLogic3 (Cardinal.mk TopologyByExample.RudinBernsteinSpace ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.RudinBernsteinSpace = Cardinal.continuum) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of rudin-bernstein-space/cardinality-at-most-c under ~continuum-at-least-aleph-omega: false
example (branchAxiom1 : ¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum)) : ¬(Cardinal.mk TopologyByExample.RudinBernsteinSpace ≤ Cardinal.continuum) := by
  classical
  have h4 : NormalSpace TopologyByExample.RudinBernsteinSpace := inferInstance
  have h7 : T2Space TopologyByExample.RudinBernsteinSpace := inferInstance
  have h8 : (T2Space TopologyByExample.RudinBernsteinSpace) → (T1Space TopologyByExample.RudinBernsteinSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinBernsteinSpace
    intro h1
    let : T2Space TopologyByExample.RudinBernsteinSpace := h1
    exact («conditional_rule.t2-implies-t1» (X := X) : T1Space TopologyByExample.RudinBernsteinSpace)
  have h6 : T1Space TopologyByExample.RudinBernsteinSpace := propLogic3 (T1Space TopologyByExample.RudinBernsteinSpace) (T2Space TopologyByExample.RudinBernsteinSpace) h7 h8
  have h9 : (T1Space TopologyByExample.RudinBernsteinSpace) → (R0Space TopologyByExample.RudinBernsteinSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinBernsteinSpace
    intro h1
    let : T1Space TopologyByExample.RudinBernsteinSpace := h1
    exact («conditional_rule.t1-implies-r0» (X := X) : R0Space TopologyByExample.RudinBernsteinSpace)
  have h5 : R0Space TopologyByExample.RudinBernsteinSpace := propLogic3 (R0Space TopologyByExample.RudinBernsteinSpace) (T1Space TopologyByExample.RudinBernsteinSpace) h6 h9
  have h10 : (NormalSpace TopologyByExample.RudinBernsteinSpace) → (R0Space TopologyByExample.RudinBernsteinSpace) → (CompletelyRegularSpace TopologyByExample.RudinBernsteinSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinBernsteinSpace
    intro h1 h2
    let : NormalSpace TopologyByExample.RudinBernsteinSpace := h1
    let : R0Space TopologyByExample.RudinBernsteinSpace := h2
    exact («conditional_rule.normal-r0-implies-completely-regular» (X := X) : CompletelyRegularSpace TopologyByExample.RudinBernsteinSpace)
  have h3 : CompletelyRegularSpace TopologyByExample.RudinBernsteinSpace := propLogic22 (CompletelyRegularSpace TopologyByExample.RudinBernsteinSpace) (NormalSpace TopologyByExample.RudinBernsteinSpace) (R0Space TopologyByExample.RudinBernsteinSpace) h4 h5 h10
  have h12 : LocallyConnectedSpace TopologyByExample.RudinBernsteinSpace := inferInstance
  have h14 : ¬(CompletelyNormalSpace TopologyByExample.RudinBernsteinSpace) := TopologyByExample.RudinBernsteinSpace.not_completelyNormalSpace
  have h15 : (PerfectlyNormalSpace TopologyByExample.RudinBernsteinSpace) → (CompletelyNormalSpace TopologyByExample.RudinBernsteinSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinBernsteinSpace
    intro h1
    let : PerfectlyNormalSpace TopologyByExample.RudinBernsteinSpace := h1
    exact («conditional_rule.perfectly-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace TopologyByExample.RudinBernsteinSpace)
  have h13 : ¬(PerfectlyNormalSpace TopologyByExample.RudinBernsteinSpace) := propLogic11 (CompletelyNormalSpace TopologyByExample.RudinBernsteinSpace) (PerfectlyNormalSpace TopologyByExample.RudinBernsteinSpace) h14 h15
  have h16 : (LocallyConnectedSpace TopologyByExample.RudinBernsteinSpace) → (ZeroDimensionalSpace TopologyByExample.RudinBernsteinSpace) → (PerfectlyNormalSpace TopologyByExample.RudinBernsteinSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinBernsteinSpace
    intro h1 h2
    let : LocallyConnectedSpace TopologyByExample.RudinBernsteinSpace := h1
    let : ZeroDimensionalSpace TopologyByExample.RudinBernsteinSpace := h2
    exact («conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace TopologyByExample.RudinBernsteinSpace)
  have h11 : ¬(ZeroDimensionalSpace TopologyByExample.RudinBernsteinSpace) := propLogic37 (LocallyConnectedSpace TopologyByExample.RudinBernsteinSpace) (PerfectlyNormalSpace TopologyByExample.RudinBernsteinSpace) (ZeroDimensionalSpace TopologyByExample.RudinBernsteinSpace) h12 h13 h16
  have h17 : (CompletelyRegularSpace TopologyByExample.RudinBernsteinSpace) → (Cardinal.mk TopologyByExample.RudinBernsteinSpace < Cardinal.continuum) → (ZeroDimensionalSpace TopologyByExample.RudinBernsteinSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinBernsteinSpace
    intro h1 h2
    let : CompletelyRegularSpace TopologyByExample.RudinBernsteinSpace := h1
    exact («conditional_rule.completely-regular-less-than-continuum-implies-zero-dimensional» (X := X) (h2 := h2) : ZeroDimensionalSpace TopologyByExample.RudinBernsteinSpace)
  have h2 : ¬(Cardinal.mk TopologyByExample.RudinBernsteinSpace < Cardinal.continuum) := propLogic31 (Cardinal.mk TopologyByExample.RudinBernsteinSpace < Cardinal.continuum) (CompletelyRegularSpace TopologyByExample.RudinBernsteinSpace) (ZeroDimensionalSpace TopologyByExample.RudinBernsteinSpace) h3 h11 h17
  have h18 : ¬(Cardinal.mk TopologyByExample.RudinBernsteinSpace = Cardinal.continuum) := (TopologyByExample.RudinBernsteinSpace.not_cardinalityContinuum_of_not_alephOmega_le) branchAxiom1
  have h19 : (Cardinal.mk TopologyByExample.RudinBernsteinSpace ≤ Cardinal.continuum) → (¬(Cardinal.mk TopologyByExample.RudinBernsteinSpace < Cardinal.continuum)) → (Cardinal.mk TopologyByExample.RudinBernsteinSpace = Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinBernsteinSpace
    intro h1 h2
    exact («conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := X) (h1 := h1) (h2 := h2) : Cardinal.mk TopologyByExample.RudinBernsteinSpace = Cardinal.continuum)
  have h1 : ¬(Cardinal.mk TopologyByExample.RudinBernsteinSpace ≤ Cardinal.continuum) := propLogic13 (Cardinal.mk TopologyByExample.RudinBernsteinSpace ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.RudinBernsteinSpace = Cardinal.continuum) (Cardinal.mk TopologyByExample.RudinBernsteinSpace < Cardinal.continuum) h2 h18 h19
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of rudin-dowker-space/cardinality-at-most-c under continuum-at-least-aleph-omega: true
example (branchAxiom1 : Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) : Cardinal.mk TopologyByExample.RudinDowker.Space ≤ Cardinal.continuum := by
  classical
  have h2 : Cardinal.mk TopologyByExample.RudinDowker.Space = Cardinal.continuum := (TopologyByExample.RudinDowker.cardinalityContinuum_of_alephOmega_le) branchAxiom1
  have h3 : (Cardinal.mk TopologyByExample.RudinDowker.Space = Cardinal.continuum) → (Cardinal.mk TopologyByExample.RudinDowker.Space ≤ Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinDowker.Space
    intro h1
    exact («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := X) (h1 := h1) : Cardinal.mk TopologyByExample.RudinDowker.Space ≤ Cardinal.continuum)
  have h1 : Cardinal.mk TopologyByExample.RudinDowker.Space ≤ Cardinal.continuum := propLogic3 (Cardinal.mk TopologyByExample.RudinDowker.Space ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.RudinDowker.Space = Cardinal.continuum) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of rudin-dowker-space/cardinality-at-most-c under ~continuum-at-least-aleph-omega: false
example (branchAxiom1 : ¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum)) : ¬(Cardinal.mk TopologyByExample.RudinDowker.Space ≤ Cardinal.continuum) := by
  classical
  have h2 : ¬(Cardinal.mk TopologyByExample.RudinDowker.Space < Cardinal.continuum) := TopologyByExample.RudinDowker.not_cardinality_less_than_continuum
  have h3 : ¬(Cardinal.mk TopologyByExample.RudinDowker.Space = Cardinal.continuum) := (TopologyByExample.RudinDowker.not_cardinalityContinuum_of_not_alephOmega_le) branchAxiom1
  have h4 : (Cardinal.mk TopologyByExample.RudinDowker.Space ≤ Cardinal.continuum) → (¬(Cardinal.mk TopologyByExample.RudinDowker.Space < Cardinal.continuum)) → (Cardinal.mk TopologyByExample.RudinDowker.Space = Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinDowker.Space
    intro h1 h2
    exact («conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := X) (h1 := h1) (h2 := h2) : Cardinal.mk TopologyByExample.RudinDowker.Space = Cardinal.continuum)
  have h1 : ¬(Cardinal.mk TopologyByExample.RudinDowker.Space ≤ Cardinal.continuum) := propLogic13 (Cardinal.mk TopologyByExample.RudinDowker.Space ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.RudinDowker.Space = Cardinal.continuum) (Cardinal.mk TopologyByExample.RudinDowker.Space < Cardinal.continuum) h2 h3 h4
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of rudin-realcompactification/cardinality-at-most-c under continuum-at-least-aleph-omega: true
example (branchAxiom1 : Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) : Cardinal.mk TopologyByExample.RudinRealcompactification.Space ≤ Cardinal.continuum := by
  classical
  have h2 : Cardinal.mk TopologyByExample.RudinRealcompactification.Space = Cardinal.continuum := (TopologyByExample.RudinRealcompactification.cardinalityContinuum_of_alephOmega_le) branchAxiom1
  have h3 : (Cardinal.mk TopologyByExample.RudinRealcompactification.Space = Cardinal.continuum) → (Cardinal.mk TopologyByExample.RudinRealcompactification.Space ≤ Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinRealcompactification.Space
    intro h1
    exact («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := X) (h1 := h1) : Cardinal.mk TopologyByExample.RudinRealcompactification.Space ≤ Cardinal.continuum)
  have h1 : Cardinal.mk TopologyByExample.RudinRealcompactification.Space ≤ Cardinal.continuum := propLogic3 (Cardinal.mk TopologyByExample.RudinRealcompactification.Space ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.RudinRealcompactification.Space = Cardinal.continuum) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of rudin-realcompactification/cardinality-at-most-c under ~continuum-at-least-aleph-omega: false
example (branchAxiom1 : ¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum)) : ¬(Cardinal.mk TopologyByExample.RudinRealcompactification.Space ≤ Cardinal.continuum) := by
  classical
  have h2 : ¬(Cardinal.mk TopologyByExample.RudinRealcompactification.Space < Cardinal.continuum) := TopologyByExample.RudinRealcompactification.not_cardinality_less_than_continuum
  have h3 : ¬(Cardinal.mk TopologyByExample.RudinRealcompactification.Space = Cardinal.continuum) := (TopologyByExample.RudinRealcompactification.not_cardinalityContinuum_of_not_alephOmega_le) branchAxiom1
  have h4 : (Cardinal.mk TopologyByExample.RudinRealcompactification.Space ≤ Cardinal.continuum) → (¬(Cardinal.mk TopologyByExample.RudinRealcompactification.Space < Cardinal.continuum)) → (Cardinal.mk TopologyByExample.RudinRealcompactification.Space = Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinRealcompactification.Space
    intro h1 h2
    exact («conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := X) (h1 := h1) (h2 := h2) : Cardinal.mk TopologyByExample.RudinRealcompactification.Space = Cardinal.continuum)
  have h1 : ¬(Cardinal.mk TopologyByExample.RudinRealcompactification.Space ≤ Cardinal.continuum) := propLogic13 (Cardinal.mk TopologyByExample.RudinRealcompactification.Space ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.RudinRealcompactification.Space = Cardinal.continuum) (Cardinal.mk TopologyByExample.RudinRealcompactification.Space < Cardinal.continuum) h2 h3 h4
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of stationary-staircase/cardinality-c under ch: true
example (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk TopologyByExample.StationaryStaircase = Cardinal.continuum := by
  classical
  have h3 : Cardinal.mk TopologyByExample.StationaryStaircase = Cardinal.aleph 1 := TopologyByExample.StationaryStaircase.mk_eq_aleph_one
  have h4 : (Cardinal.mk TopologyByExample.StationaryStaircase = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.StationaryStaircase ≤ Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.StationaryStaircase
    intro h1
    exact («conditional_rule.cardinality-aleph-one-implies-cardinality-at-most-c» (X := X) (h1 := h1) : Cardinal.mk TopologyByExample.StationaryStaircase ≤ Cardinal.continuum)
  have h2 : Cardinal.mk TopologyByExample.StationaryStaircase ≤ Cardinal.continuum := propLogic0 (Cardinal.mk TopologyByExample.StationaryStaircase = Cardinal.aleph 1) (Cardinal.mk TopologyByExample.StationaryStaircase ≤ Cardinal.continuum) h3 h4
  have h5 : ¬(Cardinal.mk TopologyByExample.StationaryStaircase < Cardinal.continuum) := (show (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.StationaryStaircase < Cardinal.continuum)) from TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.StationaryStaircase.mk_eq_aleph_one) branchAxiom1
  have h6 : (Cardinal.mk TopologyByExample.StationaryStaircase ≤ Cardinal.continuum) → (¬(Cardinal.mk TopologyByExample.StationaryStaircase < Cardinal.continuum)) → (Cardinal.mk TopologyByExample.StationaryStaircase = Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.StationaryStaircase
    intro h1 h2
    exact («conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := X) (h1 := h1) (h2 := h2) : Cardinal.mk TopologyByExample.StationaryStaircase = Cardinal.continuum)
  have h1 : Cardinal.mk TopologyByExample.StationaryStaircase = Cardinal.continuum := propLogic1 (Cardinal.mk TopologyByExample.StationaryStaircase ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.StationaryStaircase = Cardinal.continuum) (Cardinal.mk TopologyByExample.StationaryStaircase < Cardinal.continuum) h2 h5 h6
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of stationary-staircase/cardinality-c under ~ch: false
example (branchAxiom1 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(Cardinal.mk TopologyByExample.StationaryStaircase = Cardinal.continuum) := by
  classical
  have h2 : Cardinal.mk TopologyByExample.StationaryStaircase < Cardinal.continuum := (TopologyByExample.StationaryStaircase.mk_lt_continuum) branchAxiom1
  have h3 : (Cardinal.mk TopologyByExample.StationaryStaircase = Cardinal.continuum) → (¬(Cardinal.mk TopologyByExample.StationaryStaircase < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.StationaryStaircase
    intro h1
    exact («conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := X) (h1 := h1) : ¬(Cardinal.mk TopologyByExample.StationaryStaircase < Cardinal.continuum))
  have h1 : ¬(Cardinal.mk TopologyByExample.StationaryStaircase = Cardinal.continuum) := propLogic2 (Cardinal.mk TopologyByExample.StationaryStaircase = Cardinal.continuum) (Cardinal.mk TopologyByExample.StationaryStaircase < Cardinal.continuum) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of two-left-ray-omega-one/cardinality-c under ch: true
example (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) = Cardinal.continuum := by
  classical
  have h2 : Cardinal.mk TopologyByExample.LeftRay = Cardinal.continuum := (show (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.LeftRay = Cardinal.continuum) from TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalities.leftRay) branchAxiom1
  have h3 : (Cardinal.mk TopologyByExample.LeftRay = Cardinal.continuum) → (Cardinal.mk TopologyByExample.LeftRay = Cardinal.continuum) → (Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) = Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.LeftRay
    let Y : Type _ := TopologyByExample.LeftRay
    intro h1 h2
    exact («conditional_rule.sum-cardinality-c» (X := X) (Y := Y) (h1 := h1) (h2 := h2) : Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) = Cardinal.continuum)
  have h1 : Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) = Cardinal.continuum := propLogic32 (Cardinal.mk TopologyByExample.LeftRay = Cardinal.continuum) (Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) = Cardinal.continuum) h2 h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of two-left-ray-omega-one/cardinality-c under ~ch: false
example (branchAxiom1 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) = Cardinal.continuum) := by
  classical
  have h3 : Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum := (show (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum) from TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalities.leftRay) branchAxiom1
  have h4 : ((Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.LeftRay
    let Y : Type _ := TopologyByExample.LeftRay
    exact («conditional_rule.sum-cardinality-less-than-c» (X := X) (Y := Y) : (Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum))
  have h2 : Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum := propLogic33 (Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum) (Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum) h3 h3 h4
  have h5 : (Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) = Cardinal.continuum) → (¬(Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay
    intro h1
    exact («conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := X) (h1 := h1) : ¬(Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum))
  have h1 : ¬(Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) = Cardinal.continuum) := propLogic2 (Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) = Cardinal.continuum) (Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum) h2 h5
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of two-left-ray-omega-one/cardinality-less-than-c under ch: false
example (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum) := by
  classical
  have h2 : ¬(Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum) := (show (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum)) from TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalities.leftRay) branchAxiom1
  have h3 : ((Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.LeftRay
    let Y : Type _ := TopologyByExample.LeftRay
    exact («conditional_rule.sum-cardinality-less-than-c» (X := X) (Y := Y) : (Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum))
  have h1 : ¬(Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum) := propLogic34 (Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum) (Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of two-left-ray-omega-one/cardinality-less-than-c under ~ch: true
example (branchAxiom1 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum := by
  classical
  have h2 : Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum := (show (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum) from TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalities.leftRay) branchAxiom1
  have h3 : ((Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.LeftRay
    let Y : Type _ := TopologyByExample.LeftRay
    exact («conditional_rule.sum-cardinality-less-than-c» (X := X) (Y := Y) : (Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum))
  have h1 : Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum := propLogic33 (Cardinal.mk TopologyByExample.LeftRay < Cardinal.continuum) (Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) < Cardinal.continuum) h2 h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of tychonoff-cube-omega-one/cardinality-c under continuum-power-aleph-one: true
example (branchAxiom1 : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : Cardinal.mk TopologyByExample.TychonoffCubeOmegaOne.Space = Cardinal.continuum := by
  classical
  have h2 : Cardinal.mk TopologyByExample.TychonoffCubeOmegaOne.Space ≤ Cardinal.continuum := (TopologyByExample.TychonoffCubeOmegaOne.cardinalityAtMostContinuum_of_two_pow_aleph_one) branchAxiom1
  have h5 : T2Space TopologyByExample.TychonoffCubeOmegaOne.Space := TopologyByExample.TychonoffCubeOmegaOne.t2Space
  have h6 : LocallyPathConnectedSpace TopologyByExample.TychonoffCubeOmegaOne.Space := TopologyByExample.MediumCluster10.tychonoffCubeOmegaOne_locallyPathConnectedSpace
  have h7 : (T2Space TopologyByExample.TychonoffCubeOmegaOne.Space) → (LocallyPathConnectedSpace TopologyByExample.TychonoffCubeOmegaOne.Space) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.TychonoffCubeOmegaOne.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.TychonoffCubeOmegaOne.Space
    intro h1 h2
    let : T2Space TopologyByExample.TychonoffCubeOmegaOne.Space := h1
    let : LocallyPathConnectedSpace TopologyByExample.TychonoffCubeOmegaOne.Space := h2
    exact («conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := X) : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.TychonoffCubeOmegaOne.Space)
  have h4 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.TychonoffCubeOmegaOne.Space := propLogic35 (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.TychonoffCubeOmegaOne.Space) (LocallyPathConnectedSpace TopologyByExample.TychonoffCubeOmegaOne.Space) (T2Space TopologyByExample.TychonoffCubeOmegaOne.Space) h5 h6 h7
  have h9 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.TychonoffCubeOmegaOne.Space) := TopologyByExample.TychonoffCubeOmegaOne.not_metrizableSpace
  have h10 : (DiscreteTopology TopologyByExample.TychonoffCubeOmegaOne.Space) → (TopologicalSpace.MetrizableSpace TopologyByExample.TychonoffCubeOmegaOne.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.TychonoffCubeOmegaOne.Space
    intro h1
    let : DiscreteTopology TopologyByExample.TychonoffCubeOmegaOne.Space := h1
    exact («conditional_rule.discrete-implies-metrizable» (X := X) : TopologicalSpace.MetrizableSpace TopologyByExample.TychonoffCubeOmegaOne.Space)
  have h8 : ¬(DiscreteTopology TopologyByExample.TychonoffCubeOmegaOne.Space) := propLogic28 (DiscreteTopology TopologyByExample.TychonoffCubeOmegaOne.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.TychonoffCubeOmegaOne.Space) h9 h10
  have h11 : (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.TychonoffCubeOmegaOne.Space) → (Cardinal.mk TopologyByExample.TychonoffCubeOmegaOne.Space < Cardinal.continuum) → (DiscreteTopology TopologyByExample.TychonoffCubeOmegaOne.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.TychonoffCubeOmegaOne.Space
    intro h1 h2
    let : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.TychonoffCubeOmegaOne.Space := h1
    exact («conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology TopologyByExample.TychonoffCubeOmegaOne.Space)
  have h3 : ¬(Cardinal.mk TopologyByExample.TychonoffCubeOmegaOne.Space < Cardinal.continuum) := propLogic36 (Cardinal.mk TopologyByExample.TychonoffCubeOmegaOne.Space < Cardinal.continuum) (DiscreteTopology TopologyByExample.TychonoffCubeOmegaOne.Space) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.TychonoffCubeOmegaOne.Space) h4 h8 h11
  have h12 : (Cardinal.mk TopologyByExample.TychonoffCubeOmegaOne.Space ≤ Cardinal.continuum) → (¬(Cardinal.mk TopologyByExample.TychonoffCubeOmegaOne.Space < Cardinal.continuum)) → (Cardinal.mk TopologyByExample.TychonoffCubeOmegaOne.Space = Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.TychonoffCubeOmegaOne.Space
    intro h1 h2
    exact («conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := X) (h1 := h1) (h2 := h2) : Cardinal.mk TopologyByExample.TychonoffCubeOmegaOne.Space = Cardinal.continuum)
  have h1 : Cardinal.mk TopologyByExample.TychonoffCubeOmegaOne.Space = Cardinal.continuum := propLogic1 (Cardinal.mk TopologyByExample.TychonoffCubeOmegaOne.Space ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.TychonoffCubeOmegaOne.Space = Cardinal.continuum) (Cardinal.mk TopologyByExample.TychonoffCubeOmegaOne.Space < Cardinal.continuum) h2 h3 h12
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of tychonoff-cube-omega-one/cardinality-c under ~continuum-power-aleph-one: false
example (branchAxiom1 : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) : ¬(Cardinal.mk TopologyByExample.TychonoffCubeOmegaOne.Space = Cardinal.continuum) := by
  classical
  have h2 : ¬(Cardinal.mk TopologyByExample.TychonoffCubeOmegaOne.Space ≤ Cardinal.continuum) := (TopologyByExample.TychonoffCubeOmegaOne.not_cardinalityAtMostContinuum_of_two_pow_aleph_one_ne) branchAxiom1
  have h3 : (Cardinal.mk TopologyByExample.TychonoffCubeOmegaOne.Space = Cardinal.continuum) → (Cardinal.mk TopologyByExample.TychonoffCubeOmegaOne.Space ≤ Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.TychonoffCubeOmegaOne.Space
    intro h1
    exact («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := X) (h1 := h1) : Cardinal.mk TopologyByExample.TychonoffCubeOmegaOne.Space ≤ Cardinal.continuum)
  have h1 : ¬(Cardinal.mk TopologyByExample.TychonoffCubeOmegaOne.Space = Cardinal.continuum) := propLogic11 (Cardinal.mk TopologyByExample.TychonoffCubeOmegaOne.Space ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.TychonoffCubeOmegaOne.Space = Cardinal.continuum) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of tychonoff-plank/cardinality-c under ch: true
example (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) = Cardinal.continuum := by
  classical
  have h3 : Cardinal.mk TopologyByExample.OmegaOne = Cardinal.continuum := (show (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OmegaOne = Cardinal.continuum) from TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalities.omegaOne) branchAxiom1
  have h4 : (Cardinal.mk TopologyByExample.OmegaOne = Cardinal.continuum) → (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) = Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    intro h1
    exact («conditional_rule.one-point-compactification-cardinality-c» (X := X) (h1 := h1) : Cardinal.mk (OnePoint TopologyByExample.OmegaOne) = Cardinal.continuum)
  have h2 : Cardinal.mk (OnePoint TopologyByExample.OmegaOne) = Cardinal.continuum := propLogic3 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) = Cardinal.continuum) (Cardinal.mk TopologyByExample.OmegaOne = Cardinal.continuum) h3 h4
  have h7 : Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := TopologyByExample.OrdinalSpace.countable_Iio_omega0_add_one
  have h6 : Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := (by
  let α := (Ordinal.omega0 + 1 : Ordinal.{0})
  let h_countable := h7
  exact (inferInstance))
  have h8 : (Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum) := by
    clear * -
    let X : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1
    let : Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h1
    exact («conditional_rule.countable-implies-cardinality-less-than-c» (X := X) : Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum)
  have h5 : Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum := propLogic3 (Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum) (Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) h6 h8
  have h10 : Ordinal.omega0 < ((Ordinal.omega0 + 1 : Ordinal.{0})) := TopologyByExample.OrdinalSpace.omega0_lt_omega0_add_one
  have h9 : Nonempty (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := (by
  let α := (Ordinal.omega0 + 1 : Ordinal.{0})
  let h_above_omega := h10
  exact (⟨⟨0, Ordinal.omega0_pos.trans h_above_omega⟩⟩))
  have h11 : (((Cardinal.mk (OnePoint TopologyByExample.OmegaOne) = Cardinal.continuum) → (Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum) → (Cardinal.mk (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) = Cardinal.continuum))) := by
    clear * - h9
    let X : Type _ := OnePoint TopologyByExample.OmegaOne
    let Y : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    let : Nonempty (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h9
    exact («conditional_rule.product-cardinality-c-left-smaller-other» (X := X) (Y := Y) : ((Cardinal.mk (OnePoint TopologyByExample.OmegaOne) = Cardinal.continuum) → (Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum) → (Cardinal.mk (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) = Cardinal.continuum)))
  have h1 : Cardinal.mk (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) = Cardinal.continuum := propLogic14 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) = Cardinal.continuum) (Cardinal.mk (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) = Cardinal.continuum) (Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum) h2 h5 h11
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of tychonoff-plank/cardinality-c under ~ch: false
example (branchAxiom1 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(Cardinal.mk (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) = Cardinal.continuum) := by
  classical
  have h4 : Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum := (show (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum) from TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalities.omegaOne) branchAxiom1
  have h5 : ((Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    exact («conditional_rule.one-point-compactification-cardinality-less-than-c» (X := X) : (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum))
  have h3 : Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum := propLogic4 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum) h4 h5
  have h8 : Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := TopologyByExample.OrdinalSpace.countable_Iio_omega0_add_one
  have h7 : Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := (by
  let α := (Ordinal.omega0 + 1 : Ordinal.{0})
  let h_countable := h8
  exact (inferInstance))
  have h9 : (Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum) := by
    clear * -
    let X : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1
    let : Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h1
    exact («conditional_rule.countable-implies-cardinality-less-than-c» (X := X) : Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum)
  have h6 : Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum := propLogic3 (Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum) (Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) h7 h9
  have h10 : (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) → (Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum) → (Cardinal.mk (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) < Cardinal.continuum) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OmegaOne
    let Y : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2
    exact («conditional_rule.product-cardinality-less-than-c» (X := X) (Y := Y) (h1 := h1) (h2 := h2) : Cardinal.mk (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) < Cardinal.continuum)
  have h2 : Cardinal.mk (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) < Cardinal.continuum := propLogic21 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) (Cardinal.mk (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) < Cardinal.continuum) (Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum) h3 h6 h10
  have h11 : (Cardinal.mk (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) = Cardinal.continuum) → (¬(Cardinal.mk (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})
    intro h1
    exact («conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := X) (h1 := h1) : ¬(Cardinal.mk (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) < Cardinal.continuum))
  have h1 : ¬(Cardinal.mk (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) = Cardinal.continuum) := propLogic2 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) = Cardinal.continuum) (Cardinal.mk (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) < Cardinal.continuum) h2 h11
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of tychonoff-plank/cardinality-less-than-c under ch: false
example (branchAxiom1 : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(Cardinal.mk (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) < Cardinal.continuum) := by
  classical
  have h3 : ¬(Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum) := (show (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum)) from TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalities.omegaOne) branchAxiom1
  have h4 : ((Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    exact («conditional_rule.one-point-compactification-cardinality-less-than-c» (X := X) : (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum))
  have h2 : ¬(Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) := propLogic5 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum) h3 h4
  have h5 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  have h7 : Ordinal.omega0 < ((Ordinal.omega0 + 1 : Ordinal.{0})) := TopologyByExample.OrdinalSpace.omega0_lt_omega0_add_one
  have h6 : Nonempty (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := (by
  let α := (Ordinal.omega0 + 1 : Ordinal.{0})
  let h_above_omega := h7
  exact (⟨⟨0, Ordinal.omega0_pos.trans h_above_omega⟩⟩))
  have h8 : ((Cardinal.mk (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) < Cardinal.continuum) ↔ (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) ∧ (Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum)) := by
    clear * - h5 h6
    let X : Type _ := OnePoint TopologyByExample.OmegaOne
    let Y : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    let : Nonempty (OnePoint TopologyByExample.OmegaOne) := h5
    let : Nonempty (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h6
    exact («conditional_rule.product-cardinality-less-than-c-reflects» (X := X) (Y := Y) : (Cardinal.mk (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) < Cardinal.continuum) ↔ (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) ∧ (Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum))
  have h1 : ¬(Cardinal.mk (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) < Cardinal.continuum) := propLogic16 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) (Cardinal.mk (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) < Cardinal.continuum) (Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum) h2 h8
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of tychonoff-plank/cardinality-less-than-c under ~ch: true
example (branchAxiom1 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Cardinal.mk (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) < Cardinal.continuum := by
  classical
  have h3 : Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum := (show (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum) from TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalities.omegaOne) branchAxiom1
  have h4 : ((Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum)) := by
    clear * -
    let X : Type _ := TopologyByExample.OmegaOne
    exact («conditional_rule.one-point-compactification-cardinality-less-than-c» (X := X) : (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum))
  have h2 : Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum := propLogic4 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) (Cardinal.mk TopologyByExample.OmegaOne < Cardinal.continuum) h3 h4
  have h7 : Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := TopologyByExample.OrdinalSpace.countable_Iio_omega0_add_one
  have h6 : Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := (by
  let α := (Ordinal.omega0 + 1 : Ordinal.{0})
  let h_countable := h7
  exact (inferInstance))
  have h8 : (Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) → (Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum) := by
    clear * -
    let X : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1
    let : Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) := h1
    exact («conditional_rule.countable-implies-cardinality-less-than-c» (X := X) : Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum)
  have h5 : Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum := propLogic3 (Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum) (Countable (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0})))) h6 h8
  have h9 : (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) → (Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum) → (Cardinal.mk (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) < Cardinal.continuum) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OmegaOne
    let Y : Type _ := Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))
    intro h1 h2
    exact («conditional_rule.product-cardinality-less-than-c» (X := X) (Y := Y) (h1 := h1) (h2 := h2) : Cardinal.mk (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) < Cardinal.continuum)
  have h1 : Cardinal.mk (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) < Cardinal.continuum := propLogic21 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) < Cardinal.continuum) (Cardinal.mk (OnePoint TopologyByExample.OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) < Cardinal.continuum) (Cardinal.mk (Set.Iio ((Ordinal.omega0 + 1 : Ordinal.{0}))) < Cardinal.continuum) h2 h5 h9
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of ultrafilter-corkscrew-tree-irregular-lattice-rudin/cardinality-at-most-c under continuum-at-least-aleph-omega: true
example (branchAxiom1 : Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) : Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin ≤ Cardinal.continuum := by
  classical
  have h2 : Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin = Cardinal.continuum := (TopologyByExample.CorkscrewMillerMainClosures.irregularLatticeRudinTree_continuum) branchAxiom1
  have h3 : (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin = Cardinal.continuum) → (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin ≤ Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin
    intro h1
    exact («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := X) (h1 := h1) : Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin ≤ Cardinal.continuum)
  have h1 : Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin ≤ Cardinal.continuum := propLogic3 (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin = Cardinal.continuum) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of ultrafilter-corkscrew-tree-irregular-lattice-rudin/cardinality-at-most-c under ~continuum-at-least-aleph-omega: false
example (branchAxiom1 : ¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum)) : ¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin ≤ Cardinal.continuum) := by
  classical
  have h2 : ¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin < Cardinal.continuum) := TopologyByExample.CorkscrewMillerMainClosures.irregularLatticeRudinTree_not_lt_continuum
  have h3 : ¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin = Cardinal.continuum) := (TopologyByExample.CorkscrewMillerMainClosures.irregularLatticeRudinTree_not_continuum) branchAxiom1
  have h4 : (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin ≤ Cardinal.continuum) → (¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin < Cardinal.continuum)) → (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin = Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin
    intro h1 h2
    exact («conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := X) (h1 := h1) (h2 := h2) : Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin = Cardinal.continuum)
  have h1 : ¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin ≤ Cardinal.continuum) := propLogic13 (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin = Cardinal.continuum) (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeIrregularLatticeRudin < Cardinal.continuum) h2 h3 h4
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of ultrafilter-corkscrew-tree-non-urysohn-rudin/cardinality-at-most-c under continuum-at-least-aleph-omega: true
example (branchAxiom1 : Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) : Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin ≤ Cardinal.continuum := by
  classical
  have h2 : Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin = Cardinal.continuum := (TopologyByExample.CorkscrewMillerMainClosures.nonUrysohnRudinTree_continuum) branchAxiom1
  have h3 : (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin = Cardinal.continuum) → (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin ≤ Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin
    intro h1
    exact («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := X) (h1 := h1) : Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin ≤ Cardinal.continuum)
  have h1 : Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin ≤ Cardinal.continuum := propLogic3 (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin = Cardinal.continuum) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of ultrafilter-corkscrew-tree-non-urysohn-rudin/cardinality-at-most-c under ~continuum-at-least-aleph-omega: false
example (branchAxiom1 : ¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum)) : ¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin ≤ Cardinal.continuum) := by
  classical
  have h2 : ¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin < Cardinal.continuum) := TopologyByExample.CorkscrewMillerMainClosures.nonUrysohnRudinTree_not_lt_continuum
  have h3 : ¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin = Cardinal.continuum) := (TopologyByExample.CorkscrewMillerMainClosures.nonUrysohnRudinTree_not_continuum) branchAxiom1
  have h4 : (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin ≤ Cardinal.continuum) → (¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin < Cardinal.continuum)) → (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin = Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin
    intro h1 h2
    exact («conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := X) (h1 := h1) (h2 := h2) : Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin = Cardinal.continuum)
  have h1 : ¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin ≤ Cardinal.continuum) := propLogic13 (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin = Cardinal.continuum) (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohnRudin < Cardinal.continuum) h2 h3 h4
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of ultrafilter-corkscrew-tree-rudin/cardinality-at-most-c under continuum-at-least-aleph-omega: true
example (branchAxiom1 : Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) : Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeRudin ≤ Cardinal.continuum := by
  classical
  have h2 : Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeRudin = Cardinal.continuum := (TopologyByExample.CorkscrewMillerMainClosures.rudinTree_continuum) branchAxiom1
  have h3 : (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeRudin = Cardinal.continuum) → (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeRudin ≤ Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.UltrafilterCorkscrewTreeRudin
    intro h1
    exact («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := X) (h1 := h1) : Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeRudin ≤ Cardinal.continuum)
  have h1 : Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeRudin ≤ Cardinal.continuum := propLogic3 (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeRudin ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeRudin = Cardinal.continuum) h2 h3
  exact h1

set_option maxHeartbeats 800000 in
-- Reconstructing deep conditional proof trees needs extra elaboration steps.
set_option linter.unusedTactic false in
-- Derived case of ultrafilter-corkscrew-tree-rudin/cardinality-at-most-c under ~continuum-at-least-aleph-omega: false
example (branchAxiom1 : ¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum)) : ¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeRudin ≤ Cardinal.continuum) := by
  classical
  have h2 : ¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeRudin < Cardinal.continuum) := TopologyByExample.CorkscrewMillerMainClosures.rudinTree_not_lt_continuum
  have h3 : ¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeRudin = Cardinal.continuum) := (TopologyByExample.CorkscrewMillerMainClosures.rudinTree_not_continuum) branchAxiom1
  have h4 : (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeRudin ≤ Cardinal.continuum) → (¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeRudin < Cardinal.continuum)) → (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeRudin = Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.UltrafilterCorkscrewTreeRudin
    intro h1 h2
    exact («conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := X) (h1 := h1) (h2 := h2) : Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeRudin = Cardinal.continuum)
  have h1 : ¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeRudin ≤ Cardinal.continuum) := propLogic13 (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeRudin ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeRudin = Cardinal.continuum) (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeRudin < Cardinal.continuum) h2 h3 h4
  exact h1


end TopologyByExample.Generated.ContentCheck.DerivedCases
