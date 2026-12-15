/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Prelude
public import TopologyByExample.Axioms.Diamond
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Cardinals.Bases
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Cardinals.Bridges
public import TopologyByExample.Cardinals.CountableExtent
public import TopologyByExample.Cardinals.CountableSpread
public import TopologyByExample.Cardinals.StandardLongLex
public import TopologyByExample.Cardinals.StandardMoreOrdinals
public import TopologyByExample.Cardinals.StandardOrdinalFan
public import TopologyByExample.Cardinals.StandardSimpleProducts
public import TopologyByExample.Cardinals.StandardStoneCofinality
public import TopologyByExample.Cardinals.StandardStoneHorizontal
public import TopologyByExample.Cardinals.StandardStoneUnbounded
public import TopologyByExample.Cardinals.StandardStoneUniform
public import TopologyByExample.Cardinals.StandardStoneValues
public import TopologyByExample.Cardinals.StandardTail
public import TopologyByExample.ForbiddenTriples.GamesExamples
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CoreDuplicateTransfers
public import TopologyByExample.Operators.CoreProductTransfers
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.DuplicateTransfers
public import TopologyByExample.Operators.HedgehogCone
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SmythPowerdomain.Rat
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BernsteinNiemytzkiCorkscrew
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWKleinProducts
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CWWildPaired
public import TopologyByExample.Spaces.CWWildProfiles
public import TopologyByExample.Spaces.ChenCore
public import TopologyByExample.Spaces.ChenDcpo
public import TopologyByExample.Spaces.ChenScott
public import TopologyByExample.Spaces.ChenTopology
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CodedCylinderSpace
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch6Efimov
public import TopologyByExample.Spaces.CompactHausdorffBatch7GruenhageNyikos
public import TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2
public import TopologyByExample.Spaces.CompactHausdorffBatch9Ivanov
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.CorkscrewDispersionTreeTwoLimitRudin
public import TopologyByExample.Spaces.CountableComplementExtension
public import TopologyByExample.Spaces.DeletedTychonoffCorkscrew
public import TopologyByExample.Spaces.DiamondScatteredInterval
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DispersionCardinality
public import TopologyByExample.Spaces.DomainFullT4
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.ExtensionCardinality
public import TopologyByExample.Spaces.FiniteSupportCocountable
public import TopologyByExample.Spaces.FiniteSupportExtension
public import TopologyByExample.Spaces.FiniteSupportFilters
public import TopologyByExample.Spaces.FiniteSupportPaths
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.HausdorffNormalCompactParacompactSpaces
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.IrrationalCoordinateArcs
public import TopologyByExample.Spaces.IrrationalCoordinateCategory
public import TopologyByExample.Spaces.IrrationalCoordinatePlane
public import TopologyByExample.Spaces.IrrationalCoordinateProperties
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LevelledHullCodedCylinder
public import TopologyByExample.Spaces.LexicographicSquare
public import TopologyByExample.Spaces.LiphamLocallyConnectedWitnesses
public import TopologyByExample.Spaces.LongLexicographicOrder
public import TopologyByExample.Spaces.LongLexicographicProduct
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.ParacompactCantorChains
public import TopologyByExample.Spaces.RationalIntervalsUpperSetSpace
public import TopologyByExample.Spaces.ReverseNatExtensionOmegaOne
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidTreeRefinement
public import TopologyByExample.Spaces.RudinBoxHomeomorphisms
public import TopologyByExample.Spaces.RudinPart01
public import TopologyByExample.Spaces.RudinPart02
public import TopologyByExample.Spaces.RudinPart03
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.ScaleDcpo
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.SorgenfreyPlane
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SplitOriginHewittBernsteinTPD
public import TopologyByExample.Spaces.StationaryGraphQuotients
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.VanMillPolBaire.Basic
public import TopologyByExample.Spaces.VaughanLocalCountability
public import TopologyByExample.Spaces.VaughanSpace
public import TopologyByExample.Spaces.WheelAdditionalProperties
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BaloghCantorBouquetMainClosures
public import TopologyByExample.Theorems.BelowMeasurable
public import TopologyByExample.Theorems.BiconnectedBridgeMainClosures
public import TopologyByExample.Theorems.BingSupport
public import TopologyByExample.Theorems.BlockPermutations
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.BouquetClassicalProfiles
public import TopologyByExample.Theorems.BridgeClassical
public import TopologyByExample.Theorems.BridgeClassicalProfiles
public import TopologyByExample.Theorems.BridgeTreeHomeoFixed
public import TopologyByExample.Theorems.BridgeTreeLiphamProfiles
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CardinalityAlephOne
public import TopologyByExample.Theorems.CardinalityBoundCoverage
public import TopologyByExample.Theorems.CardinalityOnlyMainClosures
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CompletelyNormalCoherent
public import TopologyByExample.Theorems.ConeIntegers
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CoordinateCardinalities
public import TopologyByExample.Theorems.CountableComplementExtensionBiconnected
public import TopologyByExample.Theorems.CountableComplementMetacompact
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CoverMore
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CozeroMore
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.DimensionOrigins
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtension
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionExamples
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DispersionSetOnlyMainClosures
public import TopologyByExample.Theorems.DomainTheoryMainClosures
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.EmbeddedDoubleLimits
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GeneralTopologyDefinitions
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomotopyMoreLocal
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IndiscreteCardinality
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.IsolatedMore
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.Lawrence.PressingDown
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalMoreThin
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MediumCluster10MainClosures
public import TopologyByExample.Theorems.MediumCluster1MainClosures
public import TopologyByExample.Theorems.MediumCluster2MainClosures
public import TopologyByExample.Theorems.MediumCluster3MainClosures
public import TopologyByExample.Theorems.MediumCluster6MainClosures
public import TopologyByExample.Theorems.MediumCluster7MainClosures
public import TopologyByExample.Theorems.MediumCluster9MainClosures
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.MultipleLimits
public import TopologyByExample.Theorems.NewHelperBaseMainClosures
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderMore
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.OrdinalCardinalityRemainder
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.ParaDirected
public import TopologyByExample.Theorems.ParaIsolated
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.RealLineIllustrations
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.ReciprocalSubsets
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.RegularOpenAlgebra
public import TopologyByExample.Theorems.ResidualContinuumCardinalities
public import TopologyByExample.Theorems.RightOrderOmegaOneTailBounded
public import TopologyByExample.Theorems.RightOrderOmegaOneTailClosures
public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Theorems.SeparatedActions
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SeparationQuotient
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallCardinalities
public import TopologyByExample.Theorems.SmallCardinalityLargeWeight
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SpaceProperties.SorgenfreyPowerBaire
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTightness
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechConstruction
public import TopologyByExample.Theorems.StoneCechHomeoFixed
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.T1BiconnectedBingMainClosures
public import TopologyByExample.Theorems.TailActions
public import TopologyByExample.Theorems.TailCleanup2MainClosures
public import TopologyByExample.Theorems.TailCleanupMainClosures
public import TopologyByExample.Theorems.TailCompactness
public import TopologyByExample.Theorems.TailHomeoFixed
public import TopologyByExample.Theorems.TightMore
public import TopologyByExample.Theorems.TowerCardinalityCases
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.WeightBounds
public import TopologyByExample.Theorems.WeightExamples
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets
public meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Machine check of canonical spaces, families, and values (shard 12)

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
-- Some shards contain only anonymous checks.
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

namespace TopologyByExample.Generated.ContentCheck.Spaces12

/-! ## Spaces, families, asserted values, results, and side conditions -/

-- alexandroff-duplicate-indiscrete-reals
noncomputable example : TopologicalSpace (TopologyByExample.AlexandroffDuplicate (WithTopology ℝ ⊤)) := inferInstance
-- alexandroff-duplicate-indiscrete-reals: first-countable = false
public theorem certcc1f79b484ccc568 : ¬(FirstCountableTopology (TopologyByExample.AlexandroffDuplicate (WithTopology ℝ ⊤))) :=
    TopologyByExample.AlexandroffDuplicate.not_firstCountableTopology_indiscreteReal
-- Condition nonempty of alexandroff-duplicate-indiscrete-reals
public theorem cert2f70215235dd53b9 : Nonempty (TopologyByExample.AlexandroffDuplicate (WithTopology ℝ ⊤)) :=
    TopologyByExample.AlexandroffDuplicate.nonempty
-- Condition nontrivial of alexandroff-duplicate-indiscrete-reals
public theorem cert69892b95cb9a00e2 : Nontrivial (TopologyByExample.AlexandroffDuplicate (WithTopology ℝ ⊤)) :=
    TopologyByExample.AlexandroffDuplicate.nontrivial
-- bernstein-niemytzki-corkscrew
noncomputable example : TopologicalSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Space := inferInstance
-- bernstein-niemytzki-corkscrew: connected = true
public theorem certb28c9a785dab8f43 : PreconnectedSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Space :=
    TopologyByExample.BernsteinNiemytzkiCorkscrew.preconnectedSpace
-- bernstein-niemytzki-corkscrew: countably-metacompact = true
public theorem cert070622017969ffda : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Space :=
    TopologyByExample.BernsteinNiemytzkiCorkscrew.countablyMetacompactSpace
-- bernstein-niemytzki-corkscrew: countably-paracompact = false
public theorem certcb22605951f8f592 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Space) :=
    TopologyByExample.MediumCluster1MainClosures.BernsteinNiemytzkiCorkscrew.not_countablyParacompactSpace
-- bernstein-niemytzki-corkscrew: first-countable = true
public theorem cert61da3ea09a99b995 : FirstCountableTopology TopologyByExample.BernsteinNiemytzkiCorkscrew.Space :=
    TopologyByExample.MediumCluster1MainClosures.BernsteinNiemytzkiCorkscrew.firstCountableTopology
-- bernstein-niemytzki-corkscrew: functionally-hausdorff = false
public theorem certf9de01331137c854 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Space) :=
    TopologyByExample.BernsteinNiemytzkiCorkscrew.not_functionallyHausdorffSpace
-- bernstein-niemytzki-corkscrew: has-countable-dispersion-set = false
public theorem certa29cef7a04587f28 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BernsteinNiemytzkiCorkscrew.Space) :=
    TopologyByExample.MediumCluster1MainClosures.BernsteinNiemytzkiCorkscrew.not_hasCountableDispersionSet
-- bernstein-niemytzki-corkscrew: locally-path-connected = true
public theorem cert37dc771d02017486 : LocallyPathConnectedSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Space :=
    TopologyByExample.BernsteinNiemytzkiCorkscrew.locallyPathConnectedSpace
-- bernstein-niemytzki-corkscrew: pseudocompact = false
public theorem cert54ba273eaf99f433 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Space) :=
    TopologyByExample.MediumCluster1MainClosures.BernsteinNiemytzkiCorkscrew.not_pseudocompactSpace
-- bernstein-niemytzki-corkscrew: regular = true
public theorem cert5201622491540ae0 : RegularSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Space :=
    inferInstance
-- bernstein-niemytzki-corkscrew: second-category = true
public theorem cert1a8c16c044038f6e : ¬ IsMeagre (Set.univ : Set TopologyByExample.BernsteinNiemytzkiCorkscrew.Space) :=
    TopologyByExample.MediumCluster1MainClosures.BernsteinNiemytzkiCorkscrew.secondCategory
-- bernstein-niemytzki-corkscrew: separable = true
public theorem cert5145bee6b5f18924 : TopologicalSpace.SeparableSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Space :=
    TopologyByExample.MediumCluster1MainClosures.BernsteinNiemytzkiCorkscrew.separableSpace
-- bernstein-niemytzki-corkscrew: strongly-connected = false
public theorem certd96b45c79842d9f6 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Space) :=
    TopologyByExample.BernsteinNiemytzkiCorkscrew.not_stronglyConnectedSpace
-- bernstein-niemytzki-corkscrew: t2 = true
public theorem cert20d0d04cc9eb29e6 : T2Space TopologyByExample.BernsteinNiemytzkiCorkscrew.Space :=
    inferInstance
-- Result bernstein-niemytzki-corkscrew/ideal-values: Continuous functions at the ends
noncomputable example := @TopologyByExample.BernsteinNiemytzkiCorkscrew.ideal_values_eq
assert_standard_axioms TopologyByExample.BernsteinNiemytzkiCorkscrew.ideal_values_eq
-- Condition nonempty of bernstein-niemytzki-corkscrew
public theorem cert3e292ffb165ea7ff : Nonempty TopologyByExample.BernsteinNiemytzkiCorkscrew.Space :=
    inferInstance
-- Condition nontrivial of bernstein-niemytzki-corkscrew
public theorem cert8773c98bcf2a7258 : Nontrivial TopologyByExample.BernsteinNiemytzkiCorkscrew.Space :=
    inferInstance
-- bing-h-bernstein-space
noncomputable example : TopologicalSpace TopologyByExample.BingHBernsteinSpace := inferInstance
-- bing-h-bernstein-space: cardinality-at-most-2-to-c = false
public theorem certf444c1853270c594 : ¬(Cardinal.mk TopologyByExample.BingHBernsteinSpace ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.BingHBernsteinSpace.not_cardinality_atMost
-- bing-h-bernstein-space: connected = true
public theorem cert5ed378584599bf03 : PreconnectedSpace TopologyByExample.BingHBernsteinSpace :=
    TopologyByExample.BingHBernsteinSpace.preconnectedSpace
-- bing-h-bernstein-space: countable-chain-condition = false
public theorem certe10323590bc6bf86 : ¬(∀ S : Set (Set TopologyByExample.BingHBernsteinSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.BingHBernsteinSpace.not_countableChainCondition
-- bing-h-bernstein-space: countable-tightness = false
public theorem certd3c61f8b3bf07e8b : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BingHBernsteinSpace) :=
    TopologyByExample.BingSupport.bernstein_not_tight
-- bing-h-bernstein-space: fully-t4 = false
public theorem certd404ded07673996d : ¬(TopologyByExample.FullyT4Space TopologyByExample.BingHBernsteinSpace) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.BingHBernsteinSpace.not_fullyT4Space
-- bing-h-bernstein-space: has-countable-dispersion-set = false
public theorem cert8fcebd856bb6d99f : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BingHBernsteinSpace) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.BingHBernsteinSpace.not_hasCountableDispersionSet
-- bing-h-bernstein-space: locally-connected = true
public theorem cert3a861c14eaa2f833 : LocallyConnectedSpace TopologyByExample.BingHBernsteinSpace :=
    TopologyByExample.BingHBernsteinSpace.locallyConnectedSpace
-- bing-h-bernstein-space: metacompact = false
public theorem cert91f8bbef894d3f32 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.BingHBernsteinSpace) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.BingHBernsteinSpace.not_metacompactSpace
-- bing-h-bernstein-space: paracompact = false
public theorem cert1a7e890c42a16e8a : ¬(ParacompactSpace TopologyByExample.BingHBernsteinSpace) :=
    TopologyByExample.BingHBernsteinSpace.not_paracompactSpace
-- bing-h-bernstein-space: perfectly-normal = true
public theorem certbb0d57156f63505c : PerfectlyNormalSpace TopologyByExample.BingHBernsteinSpace :=
    TopologyByExample.BingHBernsteinSpace.perfectlyNormalSpace
-- bing-h-bernstein-space: radial = false
public theorem cert7d07a99806735379 : ¬(TopologyByExample.RadialSpace TopologyByExample.BingHBernsteinSpace) :=
    TopologyByExample.BingSupport.bernstein_not_radial
-- bing-h-bernstein-space: second-category = false
public theorem certc5a4fc100b271a31 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BingHBernsteinSpace)) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.BingHBernsteinSpace.not_secondCategory
-- bing-h-bernstein-space: sequentially-discrete = false
public theorem cert8d39afb28be1660c : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BingHBernsteinSpace) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.BingHBernsteinSpace.not_sequentiallyDiscreteSpace
-- bing-h-bernstein-space: t2 = true
public theorem certd8bbc252393883cc : T2Space TopologyByExample.BingHBernsteinSpace :=
    TopologyByExample.BingHBernsteinSpace.t2Space
-- bing-h-bernstein-space: totally-path-disconnected = true
public theorem cert3217b840309de02a : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BingHBernsteinSpace :=
    TopologyByExample.BingHBernsteinSpace.totallyPathDisconnectedSpace
-- Condition nonempty of bing-h-bernstein-space
public theorem cert30939483cc6dece6 : Nonempty TopologyByExample.BingHBernsteinSpace :=
    inferInstance
-- Condition nontrivial of bing-h-bernstein-space
public theorem certd3ac3476f403f808 : Nontrivial TopologyByExample.BingHBernsteinSpace :=
    inferInstance
-- bridge-tree-deleted-corkscrew-balogh
noncomputable example : TopologicalSpace TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh := inferInstance
-- bridge-tree-deleted-corkscrew-balogh: biconnected = true
public theorem cert7f691f6d15c60bd0 : TopologyByExample.BiconnectedSpace TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh.biconnectedSpace
-- bridge-tree-deleted-corkscrew-balogh: cardinality-c = true
public theorem certb224b0e792c61ea3 : Cardinal.mk TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh = Cardinal.continuum :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh.treeCard
-- bridge-tree-deleted-corkscrew-balogh: closed-discrete-continuum = true
public theorem certb269e2c32a1d4d05 : ∃ s : Set TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.BiconnectedBridgeTree.closed_discrete
-- bridge-tree-deleted-corkscrew-balogh: completely-regular = false
public theorem certf3df0093c730f9b9 : ¬(CompletelyRegularSpace TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh) :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh.not_completelyRegularSpace
-- bridge-tree-deleted-corkscrew-balogh: countable-chain-condition = false
public theorem cert0c752b96b590c76e : ¬(∀ S : Set (Set TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BiconnectedBridgeTree.not_ccc
-- bridge-tree-deleted-corkscrew-balogh: countable-tightness = false
public theorem cert8c84a93646e9eddc : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh) :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh.not_tightness
-- bridge-tree-deleted-corkscrew-balogh: countably-metacompact = false
public theorem cert004f873e45e99fce : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh) :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh.not_countablyMetacompactSpace
-- bridge-tree-deleted-corkscrew-balogh: functionally-hausdorff = true
public theorem cert4c1a1f20693ae345 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh.functionallyHausdorffSpace
-- bridge-tree-deleted-corkscrew-balogh: has-countable-dispersion-set = true
public theorem certe9fd9a984102dc65 : TopologyByExample.HasCountableDispersionSet TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh.dispersion
-- bridge-tree-deleted-corkscrew-balogh: has-dispersion-point = false
public theorem cert069c056aefafbc39 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh) :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh.not_hasDispersionPoint
-- bridge-tree-deleted-corkscrew-balogh: has-nontrivial-convergent-sequence = true
public theorem cert11e4cde296a4152c : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh :=
    TopologyByExample.BiconnectedBridgeTree.has_sequence
-- bridge-tree-deleted-corkscrew-balogh: homeomorphism-fixed-point-property = true
public theorem certd2ad262f6a54683f : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh.homeomorphismFixedPointProperty
-- bridge-tree-deleted-corkscrew-balogh: pseudocompact = false
public theorem cert45f499fd3da2caa1 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh) :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh.not_pseudocompactSpace
-- bridge-tree-deleted-corkscrew-balogh: radial = false
public theorem certb611be1f04f27a5d : ¬(TopologyByExample.RadialSpace TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh) :=
    TopologyByExample.BiconnectedBridgeTree.not_radial
-- bridge-tree-deleted-corkscrew-balogh: regular = true
public theorem certf3b25989ef205e03 : RegularSpace TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh.regularSpace
-- bridge-tree-deleted-corkscrew-balogh: second-category = false
public theorem cert2c7132b338a4d5b1 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh)) :=
    fun h => h TopologyByExample.BiconnectedBridgeTree.meagre
-- bridge-tree-deleted-corkscrew-balogh: sequentially-discrete = false
public theorem cert8065b687d751c365 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh) :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh.not_sequentiallyDiscreteSpace
-- bridge-tree-deleted-corkscrew-balogh: t2 = true
public theorem cert510d88f308bde2c5 : T2Space TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh :=
    TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh.t2Space
-- Condition nonempty of bridge-tree-deleted-corkscrew-balogh
public theorem cert1df3dec70025bdf5 : Nonempty TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh :=
    inferInstance
-- Condition nontrivial of bridge-tree-deleted-corkscrew-balogh
public theorem certc466454dd88f064a : Nontrivial TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh :=
    inferInstance
-- bridge-tree-plank
noncomputable example : TopologicalSpace TopologyByExample.BridgeProfiles.Plank := inferInstance
-- bridge-tree-plank: baire = false
public theorem cert5b4dfe15eae171ac : ¬(BaireSpace TopologyByExample.BridgeProfiles.Plank) :=
    TopologyByExample.BridgeProfiles.Plank.not_baireSpace
-- bridge-tree-plank: biconnected = true
public theorem cert8000e54fc37ad73f : TopologyByExample.BiconnectedSpace TopologyByExample.BridgeProfiles.Plank :=
    TopologyByExample.BridgeProfiles.Plank.biconnectedSpace
-- bridge-tree-plank: cardinality-c = true
public theorem cert02e451161560bddd : Cardinal.mk TopologyByExample.BridgeProfiles.Plank = Cardinal.continuum :=
    TopologyByExample.BridgeProfiles.Plank.treeCard
-- bridge-tree-plank: closed-discrete-continuum = true
public theorem cert35282827e465982d : ∃ s : Set TopologyByExample.BridgeProfiles.Plank, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.BiconnectedBridgeTree.closed_discrete
-- bridge-tree-plank: completely-normal = false
public theorem certe29c2e65ef706fad : ¬(CompletelyNormalSpace TopologyByExample.BridgeProfiles.Plank) :=
    TopologyByExample.BridgeProfiles.Plank.not_completelyNormalSpace
-- bridge-tree-plank: countable-chain-condition = false
public theorem cert04a1279d4a6374de : ¬(∀ S : Set (Set TopologyByExample.BridgeProfiles.Plank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BiconnectedBridgeTree.not_ccc
-- bridge-tree-plank: countable-tightness = false
public theorem cert98984d2f786458fd : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BridgeProfiles.Plank) :=
    TopologyByExample.BridgeProfiles.Plank.not_tightness
-- bridge-tree-plank: countably-metacompact = true
public theorem certe38f643da2a339d9 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BridgeProfiles.Plank :=
    TopologyByExample.BridgeProfiles.Plank.countablyMetacompactSpace
-- bridge-tree-plank: first-countable = false
public theorem certcd48d72191312f43 : ¬(FirstCountableTopology TopologyByExample.BridgeProfiles.Plank) :=
    TopologyByExample.BridgeProfiles.Plank.not_firstCountableTopology
-- bridge-tree-plank: has-countable-dispersion-set = true
public theorem certcb229ac512263fdd : TopologyByExample.HasCountableDispersionSet TopologyByExample.BridgeProfiles.Plank :=
    TopologyByExample.BiconnectedBridgeTree.countable_dispersion
-- bridge-tree-plank: has-dispersion-point = false
public theorem certdcab4f15337534d3 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BridgeProfiles.Plank) :=
    TopologyByExample.BridgeProfiles.Plank.not_hasDispersionPoint
-- bridge-tree-plank: has-nontrivial-convergent-sequence = true
public theorem certbfae7047ffc39a42 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BridgeProfiles.Plank :=
    TopologyByExample.BiconnectedBridgeTree.has_sequence
-- bridge-tree-plank: homeomorphism-fixed-point-property = true
public theorem cert2cab4545fc065478 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.BridgeProfiles.Plank :=
    TopologyByExample.BiconnectedBridgeTree.homeomorphismFixedPointProperty
-- bridge-tree-plank: homogeneous = false
public theorem cert325ce0f241a514d9 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.BridgeProfiles.Plank) :=
    TopologyByExample.BridgeProfiles.Plank.not_homogeneousSpace
-- bridge-tree-plank: lindelof = false
public theorem cert3f1b1f51380d3772 : ¬(LindelofSpace TopologyByExample.BridgeProfiles.Plank) :=
    TopologyByExample.BridgeProfiles.Plank.not_lindelofSpace
-- bridge-tree-plank: normal = true
public theorem certea1a3cead8245bd9 : NormalSpace TopologyByExample.BridgeProfiles.Plank :=
    TopologyByExample.BridgeProfiles.Plank.normalSpace
-- bridge-tree-plank: paracompact = true
public theorem certca27d0459e7cb5b8 : ParacompactSpace TopologyByExample.BridgeProfiles.Plank :=
    TopologyByExample.BridgeProfiles.Plank.paracompactSpace
-- bridge-tree-plank: radial = false
public theorem certe3ed9d4c4c8c5308 : ¬(TopologyByExample.RadialSpace TopologyByExample.BridgeProfiles.Plank) :=
    TopologyByExample.BiconnectedBridgeTree.not_radial
-- bridge-tree-plank: second-category = false
public theorem cert9630ceade8e1588a : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BridgeProfiles.Plank)) :=
    fun h => h TopologyByExample.BiconnectedBridgeTree.meagre
-- bridge-tree-plank: separable = false
public theorem certa5df796f7ae407f2 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BridgeProfiles.Plank) :=
    TopologyByExample.BridgeProfiles.Plank.not_separableSpace
-- bridge-tree-plank: sequentially-discrete = false
public theorem certe35627a36eb2268d : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BridgeProfiles.Plank) :=
    TopologyByExample.BridgeProfiles.Plank.not_sequentiallyDiscreteSpace
-- bridge-tree-plank: t2 = true
public theorem certb9be11041814e8d4 : T2Space TopologyByExample.BridgeProfiles.Plank :=
    TopologyByExample.BridgeProfiles.Plank.t2Space
-- Condition nonempty of bridge-tree-plank
public theorem certc85033eb7dcb0cf5 : Nonempty TopologyByExample.BridgeProfiles.Plank :=
    inferInstance
-- Condition nontrivial of bridge-tree-plank
public theorem certc6768dc5cc8a7b5b : Nontrivial TopologyByExample.BridgeProfiles.Plank :=
    inferInstance
-- cantor-two-origins
noncomputable example : TopologicalSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
-- cantor-two-origins: c-space = false
public theorem cert94462d0f60c83959 : ¬(TopologyByExample.CSpace TopologyByExample.CantorTwoOriginsSpace) :=
    TopologyByExample.CantorTwoOriginsSpace.not_cSpace
-- cantor-two-origins: cardinality-c = true
public theorem cert1ca9ff77b6156a06 : Cardinal.mk TopologyByExample.CantorTwoOriginsSpace = Cardinal.continuum :=
    TopologyByExample.cantorTwoOriginsSpace_cardinality_c
-- cantor-two-origins: coherent = false
public theorem cert9484fabd4ef69935 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CantorTwoOriginsSpace) :=
    TopologyByExample.CantorTwoOriginsSpace.not_coherentSpace
-- cantor-two-origins: compact-open-basis = true
public theorem cert5cbe44634f898958 : PrespectralSpace TopologyByExample.CantorTwoOriginsSpace :=
    inferInstance
-- cantor-two-origins: compact = true
public theorem certbaeb115c9ae009e1 : CompactSpace TopologyByExample.CantorTwoOriginsSpace :=
    inferInstance
-- cantor-two-origins: countable-dimensional = true
public theorem certd2627e3d025418d0 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CantorTwoOriginsSpace :=
    TopologyByExample.CantorTwoOriginsSpace.countableDimensional
-- cantor-two-origins: countable = false
public theorem certead4de6f58dbabc7 : ¬(Countable TopologyByExample.CantorTwoOriginsSpace) :=
    TopologyByExample.CantorTwoOriginsSpace.not_countable
-- cantor-two-origins: dim-at-most-one = true
public theorem cert1b5e4b3a9e013ab7 : TopologyByExample.DimAtMostOneSpace TopologyByExample.CantorTwoOriginsSpace :=
    TopologyByExample.CantorTwoOriginsSpace.dimAtMostOne
-- cantor-two-origins: extremally-disconnected = false
public theorem certc1b7a85591646764 : ¬(ExtremallyDisconnected TopologyByExample.CantorTwoOriginsSpace) :=
    TopologyByExample.cantorTwoOriginsSpace_not_extremallyDisconnected
-- cantor-two-origins: noetherian = false
public theorem cert9eff0cf4de6c1dbf : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CantorTwoOriginsSpace) :=
    TopologyByExample.CantorTwoOriginsSpace.not_noetherianSpace
-- cantor-two-origins: scott = false
public theorem cert00f44b689f44e125 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CantorTwoOriginsSpace) :=
    TopologyByExample.CantorTwoOriginsSpace.not_scottTopologySpace
-- cantor-two-origins: second-countable = true
public theorem certedb9be2a1d873844 : SecondCountableTopology TopologyByExample.CantorTwoOriginsSpace :=
    inferInstance
-- cantor-two-origins: semiregular = false
public theorem certa2d31baaafa695d4 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CantorTwoOriginsSpace) :=
    TopologyByExample.cantorTwoOriginsSpace_not_semiregularSpace
-- cantor-two-origins: sober = true
public theorem cert629ea78fc91beb37 : TopologyByExample.SoberSpace TopologyByExample.CantorTwoOriginsSpace :=
    inferInstance
-- cantor-two-origins: t1 = true
public theorem cert13f02ef4f9113708 : T1Space TopologyByExample.CantorTwoOriginsSpace :=
    inferInstance
-- cantor-two-origins: totally-disconnected = true
public theorem cert22c7c9f41bb7606b : TotallyDisconnectedSpace TopologyByExample.CantorTwoOriginsSpace :=
    TopologyByExample.cantorTwoOriginsSpace_totallyDisconnectedSpace
-- cantor-two-origins: zero-dimensional = false
public theorem cert09d084024956e354 : ¬(ZeroDimensionalSpace TopologyByExample.CantorTwoOriginsSpace) :=
    TopologyByExample.CantorTwoOriginsSpace.not_zeroDimensionalSpace
-- Condition nonempty of cantor-two-origins
public theorem cert09e9685db3620ac0 : Nonempty TopologyByExample.CantorTwoOriginsSpace :=
    inferInstance
-- chen-dcpo
noncomputable example : TopologicalSpace TopologyByExample.ChenDcpo := inferInstance
-- chen-dcpo: baire = false
public theorem certb3c172a8760a2a62 : ¬(BaireSpace TopologyByExample.ChenDcpo) :=
    TopologyByExample.ChenDcpo.not_baireSpace
-- chen-dcpo: cardinality-c = true
public theorem cert3ba3651e9186ed71 : Cardinal.mk TopologyByExample.ChenDcpo = Cardinal.continuum :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.chenDcpo_card_eq
-- chen-dcpo: compact = true
public theorem cert651fa11990216a58 : CompactSpace TopologyByExample.ChenDcpo :=
    inferInstance
-- chen-dcpo: completely-normal = false
public theorem cert0ee5942e97a34da1 : ¬(CompletelyNormalSpace TopologyByExample.ChenDcpo) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.chenDcpo_not_completelyNormalSpace
-- chen-dcpo: core-compact = true
public theorem cert09a16687c812b1fb : TopologyByExample.CoreCompactSpace TopologyByExample.ChenDcpo :=
    inferInstance
-- chen-dcpo: d-space = true
public theorem cert93a4d3fb77ea8098 : TopologyByExample.DSpace TopologyByExample.ChenDcpo :=
    inferInstance
-- chen-dcpo: has-countable-dispersion-set = false
public theorem cert9cc17f533f005f48 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.ChenDcpo) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.chenDcpo_not_hasCountableDispersionSet
-- chen-dcpo: hyperconnected = true
public theorem cert791cfa2bff1d45c2 : PreirreducibleSpace TopologyByExample.ChenDcpo :=
    inferInstance
-- chen-dcpo: scott = true
public theorem cert5666b8277736fbab : TopologyByExample.ScottTopologySpace TopologyByExample.ChenDcpo :=
    inferInstance
-- chen-dcpo: second-countable = true
public theorem cert490b36ba02d77709 : SecondCountableTopology TopologyByExample.ChenDcpo :=
    inferInstance
-- chen-dcpo: sober = false
public theorem cert1f17f4eea37b6162 : ¬(TopologyByExample.SoberSpace TopologyByExample.ChenDcpo) :=
    TopologyByExample.ChenDcpo.not_soberSpace
-- chen-dcpo: ultraconnected = true
public theorem cert7b593e3a93995b51 : TopologyByExample.UltraconnectedSpace TopologyByExample.ChenDcpo :=
    TopologyByExample.ChenDcpo.ultraconnectedSpace
-- Condition nonempty of chen-dcpo
public theorem cert1e12c805f44edfb0 : Nonempty TopologyByExample.ChenDcpo :=
    inferInstance
-- circle-cross-real-projective-plane-paired-cylinders
noncomputable example : TopologicalSpace TopologyByExample.Wild.PTubeP := inferInstance
-- circle-cross-real-projective-plane-paired-cylinders: abelian-fundamental-group = true
public theorem certf55c69643975a1ff : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PTubeP :=
    TopologyByExample.Wild.PTubeP.abelian
-- circle-cross-real-projective-plane-paired-cylinders: aspherical = false
public theorem cert2f261f6627b102fb : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.PTubeP) :=
    TopologyByExample.Wild.PTubeP.asph
-- circle-cross-real-projective-plane-paired-cylinders: compact = true
public theorem cert57f34af5854bc403 : CompactSpace TopologyByExample.Wild.PTubeP :=
    TopologyByExample.Wild.PTubeP.compact
-- circle-cross-real-projective-plane-paired-cylinders: connected = true
public theorem cert28383bd64dc5efef : PreconnectedSpace TopologyByExample.Wild.PTubeP :=
    TopologyByExample.Wild.PTubeP.connected
-- circle-cross-real-projective-plane-paired-cylinders: cw-complex = true
public theorem certb56de8e4983d01c1 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PTubeP :=
    TopologyByExample.Wild.PTubeP.cw
-- circle-cross-real-projective-plane-paired-cylinders: euler-characteristic-zero = true
public theorem cert21bd4954d65dfea4 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PTubeP :=
    TopologyByExample.Wild.PTubeP.euler
-- circle-cross-real-projective-plane-paired-cylinders: finite-fundamental-group = false
public theorem cert37f35a58af821d07 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PTubeP) :=
    TopologyByExample.Wild.PTubeP.finite
-- circle-cross-real-projective-plane-paired-cylinders: finitely-many-orbits = false
public theorem cert35385e6ae4e22f5f : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PTubeP) :=
    TopologyByExample.Wild.PTubeP.orbits
-- circle-cross-real-projective-plane-paired-cylinders: h-space = false
public theorem certf2ab29c0a8770145 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PTubeP) :=
    TopologyByExample.Wild.PTubeP.hspace
-- circle-cross-real-projective-plane-paired-cylinders: homeomorphism-fixed-point-property = false
public theorem cert57febaf97ec72e27 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PTubeP) :=
    TopologyByExample.Wild.PTubeP.hfpp
-- circle-cross-real-projective-plane-paired-cylinders: torsion-free-fundamental-group = false
public theorem cert131359b26010c871 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PTubeP) :=
    TopologyByExample.Wild.PTubeP.torsion
-- Condition nonempty of circle-cross-real-projective-plane-paired-cylinders
public theorem certc6986a46282cc9c8 : Nonempty TopologyByExample.Wild.PTubeP :=
    inferInstance
-- circle-cross-tailed-figure-eight
noncomputable example : TopologicalSpace (Circle × TopologyByExample.TailedFigureEight) := inferInstance
-- circle-cross-tailed-figure-eight: dim-at-most-one = false
public theorem certf7fe70ac4027a228 : ¬(TopologyByExample.DimAtMostOneSpace (Circle × TopologyByExample.TailedFigureEight)) :=
    TopologyByExample.TailedFigureEight.circle_not_dimAtMostOne
-- circle-cross-tailed-figure-eight: euler-characteristic-zero = true
public theorem cert81e90d32ed06f0c5 : TopologyByExample.EulerCharacteristicZeroSpace (Circle × TopologyByExample.TailedFigureEight) :=
    TopologyByExample.TailedFigureEight.circle_eulerCharacteristicZero
-- circle-cross-tailed-figure-eight: homogeneous = false
public theorem cert7ed2043a437842c6 : ¬(TopologyByExample.HomogeneousSpace (Circle × TopologyByExample.TailedFigureEight)) :=
    TopologyByExample.TailedFigureEight.circle_not_homogeneous
-- circle-cross-tailed-figure-eight: torsion-free-homology = true
public theorem cert092ab1ad82a594f5 : TopologyByExample.TorsionFreeHomologySpace (Circle × TopologyByExample.TailedFigureEight) :=
    TopologyByExample.TailedFigureEight.circle_torsionFreeHomology
-- circle-cross-tailed-figure-eight: trivial-first-homology = false
public theorem cert858ecd16529deaf8 : ¬(TopologyByExample.TrivialFirstHomologySpace (Circle × TopologyByExample.TailedFigureEight)) :=
    TopologyByExample.TailedFigureEight.circle_not_trivialFirstHomology
-- circle-cross-three-sphere-paired-cylinders
noncomputable example : TopologicalSpace TopologyByExample.Wild.PTube3 := inferInstance
-- circle-cross-three-sphere-paired-cylinders: aspherical = false
public theorem certebd1af94dbd3e0b0 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.PTube3) :=
    TopologyByExample.Wild.PTube3.asph
-- circle-cross-three-sphere-paired-cylinders: compact = true
public theorem certf4f29058eb56c695 : CompactSpace TopologyByExample.Wild.PTube3 :=
    TopologyByExample.Wild.PTube3.compact
-- circle-cross-three-sphere-paired-cylinders: connected = true
public theorem cert849b698b35d3fdae : PreconnectedSpace TopologyByExample.Wild.PTube3 :=
    TopologyByExample.Wild.PTube3.connected
-- circle-cross-three-sphere-paired-cylinders: cw-complex = true
public theorem certe5663ae36275b49c : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PTube3 :=
    TopologyByExample.Wild.PTube3.cw
-- circle-cross-three-sphere-paired-cylinders: euler-characteristic-zero = true
public theorem certe679e50f951757f2 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PTube3 :=
    TopologyByExample.Wild.PTube3.euler
-- circle-cross-three-sphere-paired-cylinders: finite-fundamental-group = false
public theorem certe92c25744d74bbb3 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PTube3) :=
    TopologyByExample.Wild.PTube3.finite
-- circle-cross-three-sphere-paired-cylinders: finitely-many-orbits = false
public theorem cert3329b8e36a4da62f : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PTube3) :=
    TopologyByExample.Wild.PTube3.orbits
-- circle-cross-three-sphere-paired-cylinders: h-space = true
public theorem certf3391497c9c4cf37 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PTube3 :=
    TopologyByExample.Wild.PTube3.hspace
-- circle-cross-three-sphere-paired-cylinders: homeomorphism-fixed-point-property = false
public theorem cert8daa6655369ce78a : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PTube3) :=
    TopologyByExample.Wild.PTube3.hfpp
-- circle-cross-three-sphere-paired-cylinders: torsion-free-fundamental-group = true
public theorem cert01bd02411bc9d4d5 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PTube3 :=
    TopologyByExample.Wild.PTube3.torsion
-- circle-cross-three-sphere-paired-cylinders: torsion-free-homology = true
public theorem cert9aab5a5ee9972e4c : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PTube3 :=
    TopologyByExample.Wild.PTube3.hom
-- Condition nonempty of circle-cross-three-sphere-paired-cylinders
public theorem cert66f1678d73ce507d : Nonempty TopologyByExample.Wild.PTube3 :=
    inferInstance
-- closed-square
noncomputable example : TopologicalSpace (unitInterval × unitInterval) := inferInstance
-- closed-square: dim-at-most-one = false
public theorem certb34e9c4dfd672195 : ¬(TopologyByExample.DimAtMostOneSpace (unitInterval × unitInterval)) :=
    TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_unitInterval_sq
-- closed-square: finitely-many-orbits = true
public theorem certeb35b958733a574b : TopologyByExample.FinitelyManyOrbitsSpace (unitInterval × unitInterval) :=
    TopologyByExample.unitInterval_sq_finitelyManyOrbits
-- closed-square: fixed-point-property = true
public theorem cert3060431032560113 : TopologyByExample.FixedPointProperty (unitInterval × unitInterval) :=
    TopologyByExample.unitInterval_sq_fixedPointProperty
-- closed-square: homogeneous = false
public theorem certf117f14875c113c1 : ¬(TopologyByExample.HomogeneousSpace (unitInterval × unitInterval)) :=
    TopologyByExample.unitInterval_sq_not_homogeneous
-- coded-cylinder-space
noncomputable example : TopologicalSpace TopologyByExample.CodedCylinderSpace.Point := inferInstance
-- coded-cylinder-space: biconnected = false
public theorem certe5d54d593a6c29f6 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CodedCylinderSpace.Point) :=
    TopologyByExample.MediumCluster10.codedCylinderSpace_not_biconnectedSpace
-- coded-cylinder-space: connected = true
public theorem cert685b9e1def5ce90e : PreconnectedSpace TopologyByExample.CodedCylinderSpace.Point :=
    inferInstance
-- coded-cylinder-space: core-compact = true
public theorem cert4ddc6c2d5c22fb3c : TopologyByExample.CoreCompactSpace TopologyByExample.CodedCylinderSpace.Point :=
    inferInstance
-- coded-cylinder-space: countable = true
public theorem cert63f9f246cdf3292a : Countable TopologyByExample.CodedCylinderSpace.Point :=
    inferInstance
-- coded-cylinder-space: countably-paracompact = false
public theorem cert774762e5bd16823c : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.CodedCylinderSpace.Point) :=
    TopologyByExample.MediumCluster10.codedCylinderSpace_not_countablyParacompactSpace
-- coded-cylinder-space: hyperconnected = false
public theorem cert836944d274c8ce64 : ¬(PreirreducibleSpace TopologyByExample.CodedCylinderSpace.Point) :=
    TopologyByExample.CodedCylinderSpace.not_preirreducibleSpace
-- coded-cylinder-space: nowhere-locally-compact = false
public theorem certdcdf5622b5602f3e : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CodedCylinderSpace.Point) :=
    TopologyByExample.CodedCylinderSpace.not_nowhereLocallyCompactSpace
-- coded-cylinder-space: paracompact = false
public theorem cert671f4082f28516cd : ¬(ParacompactSpace TopologyByExample.CodedCylinderSpace.Point) :=
    TopologyByExample.CodedCylinderSpace.not_paracompactSpace
-- coded-cylinder-space: second-countable = true
public theorem certa6e23a2145b6a490 : SecondCountableTopology TopologyByExample.CodedCylinderSpace.Point :=
    inferInstance
-- coded-cylinder-space: semiregular = false
public theorem cert6465b5d3951fe344 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CodedCylinderSpace.Point) :=
    TopologyByExample.MediumCluster10.codedCylinderSpace_not_semiregularSpace
-- coded-cylinder-space: t1 = true
public theorem cert1d21c26bd9b7673d : T1Space TopologyByExample.CodedCylinderSpace.Point :=
    inferInstance
-- coded-cylinder-space: weakly-locally-compact = false
public theorem certff17ae633c52c9d8 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CodedCylinderSpace.Point) :=
    TopologyByExample.CodedCylinderSpace.not_weaklyLocallyCompactSpace
-- Result coded-cylinder-space/deep-words: Neighbourhoods along a path
noncomputable example := @TopologyByExample.CodedCylinderSpace.deep_in_nhds
assert_standard_axioms TopologyByExample.CodedCylinderSpace.deep_in_nhds
-- Result coded-cylinder-space/noncompact-intersection: A noncompact intersection of compact sets
noncomputable example := @TopologyByExample.CodedCylinderSpace.noncompact_intersection
assert_standard_axioms TopologyByExample.CodedCylinderSpace.noncompact_intersection
-- Condition nonempty of coded-cylinder-space
public theorem cert507f84ce763df595 : Nonempty TopologyByExample.CodedCylinderSpace.Point :=
    inferInstance
-- Condition nontrivial of coded-cylinder-space
public theorem cert7974e7bf1be7ef6c : Nontrivial TopologyByExample.CodedCylinderSpace.Point :=
    inferInstance
-- compact-uniform-ultrafilter-omega1
noncomputable example : TopologicalSpace TopologyByExample.CompactUniformUltrafilterOmegaOne := inferInstance
-- compact-uniform-ultrafilter-omega1: baire = false
public theorem cert9a35d98beeb473af : ¬(BaireSpace TopologyByExample.CompactUniformUltrafilterOmegaOne) :=
    TopologyByExample.CompactUniformUltrafilterOmegaOne.not_baireSpace
-- compact-uniform-ultrafilter-omega1: biconnected = true
public theorem cert240b8f3c5a2bf3a3 : TopologyByExample.BiconnectedSpace TopologyByExample.CompactUniformUltrafilterOmegaOne :=
    TopologyByExample.CompactUniformUltrafilterOmegaOne.biconnectedSpace
-- compact-uniform-ultrafilter-omega1: compact = true
public theorem cert51a40d31d47bf573 : CompactSpace TopologyByExample.CompactUniformUltrafilterOmegaOne :=
    TopologyByExample.CompactUniformUltrafilterOmegaOne.compactSpace
-- compact-uniform-ultrafilter-omega1: has-countable-dispersion-set = false
public theorem cert624525f159ff22d1 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactUniformUltrafilterOmegaOne) :=
    TopologyByExample.CompactUniformUltrafilterOmegaOne.not_hasCountableDispersionSet
-- compact-uniform-ultrafilter-omega1: has-dispersion-point = false
public theorem certbf9f2ed0d718369a : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CompactUniformUltrafilterOmegaOne) :=
    TopologyByExample.CompactUniformUltrafilterOmegaOne.not_hasDispersionPoint
-- compact-uniform-ultrafilter-omega1: homogeneous = false
public theorem cert1077bd94cb069578 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CompactUniformUltrafilterOmegaOne) :=
    TopologyByExample.CompactUniformUltrafilterOmegaOne.not_homogeneousSpace
-- compact-uniform-ultrafilter-omega1: locally-connected = true
public theorem certa5bbc86a6724d8a2 : LocallyConnectedSpace TopologyByExample.CompactUniformUltrafilterOmegaOne :=
    TopologyByExample.CompactUniformUltrafilterOmegaOne.locallyConnectedSpace
-- compact-uniform-ultrafilter-omega1: separable = false
public theorem certf9410a33cdace06a : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CompactUniformUltrafilterOmegaOne) :=
    TopologyByExample.CompactUniformUltrafilterOmegaOne.not_separableSpace
-- compact-uniform-ultrafilter-omega1: t1 = true
public theorem cert1df611362a4552ff : T1Space TopologyByExample.CompactUniformUltrafilterOmegaOne :=
    TopologyByExample.CompactUniformUltrafilterOmegaOne.t1Space
-- compact-uniform-ultrafilter-omega1: t2 = false
public theorem cert2fbf7b70b81df570 : ¬(T2Space TopologyByExample.CompactUniformUltrafilterOmegaOne) :=
    TopologyByExample.CompactUniformUltrafilterOmegaOne.not_t2Space
-- compact-uniform-ultrafilter-omega1: gdelta-points = false
public theorem cert875fbf99e5fd9c59 : ¬(∀ x : TopologyByExample.CompactUniformUltrafilterOmegaOne, IsGδ ({x} : Set TopologyByExample.CompactUniformUltrafilterOmegaOne)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.compactUniform_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- compact-uniform-ultrafilter-omega1: countable-spread = false
public theorem certa8f647eaae1403bc : ¬(TopologyByExample.CountableSpread TopologyByExample.CompactUniformUltrafilterOmegaOne) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.compactUniform_spread))
-- compact-uniform-ultrafilter-omega1: countable-tightness = false
public theorem cert2a5951766e8aa863 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CompactUniformUltrafilterOmegaOne) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.compactUniform_tightness))
-- compact-uniform-ultrafilter-omega1: cardinality-aleph-one = true
public theorem certe09069be5416404e : Cardinal.mk TopologyByExample.CompactUniformUltrafilterOmegaOne = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.compactUniform_size
-- compact-uniform-ultrafilter-omega1: countable-pi-character = false
public theorem cert1ece13ea3768af3a : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.CompactUniformUltrafilterOmegaOne) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_trans Cardinal.aleph0_lt_aleph_one (lt_of_lt_of_le (Cardinal.aleph_lt_aleph.mpr (show (1 : Ordinal) < 2 by norm_num)) TopologyByExample.Cardinals.Standard.aleph_two_le_uniformCharacter)) TopologyByExample.Cardinals.Standard.compactUniform_piCharacter))
-- Condition nonempty of compact-uniform-ultrafilter-omega1
public theorem certd3604c3ec4f31e07 : Nonempty TopologyByExample.CompactUniformUltrafilterOmegaOne :=
    inferInstance
-- Condition nontrivial of compact-uniform-ultrafilter-omega1
public theorem certd055ca3c7afb6de0 : Nontrivial TopologyByExample.CompactUniformUltrafilterOmegaOne :=
    TopologyByExample.CompactUniformUltrafilterOmegaOne.nontrivial
-- concentric-circles
noncomputable example : TopologicalSpace TopologyByExample.ConcentricCircles := inferInstance
-- concentric-circles: cardinality-c = true
public theorem cert34f9c64a69d6fa82 : Cardinal.mk TopologyByExample.ConcentricCircles = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.concentricCircles
-- concentric-circles: compact = true
public theorem cert8b9fb77f11b34401 : CompactSpace TopologyByExample.ConcentricCircles :=
    TopologyByExample.ConcentricCircles.compactSpace
-- concentric-circles: completely-normal = true
public theorem cert3ba561dd68987c2f : CompletelyNormalSpace TopologyByExample.ConcentricCircles :=
    TopologyByExample.ConcentricCircles.completelyNormalSpace
-- concentric-circles: connected = false
public theorem cert8933ff19827da90e : ¬(PreconnectedSpace TopologyByExample.ConcentricCircles) :=
    TopologyByExample.ConcentricCircles.not_preconnectedSpace
-- concentric-circles: countable-chain-condition = false
public theorem cert13f123021163b72b : ¬(∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.ConcentricCircles.not_countableChainCondition
-- concentric-circles: eberlein-compact = true
public theorem cert22f9285256d35c1c : TopologyByExample.EberleinCompactSpace TopologyByExample.ConcentricCircles :=
    TopologyByExample.CompactHausdorff.concentricCircles_eberleinCompact
-- concentric-circles: first-countable = true
public theorem certeebeaa14d40ddfbd : FirstCountableTopology TopologyByExample.ConcentricCircles :=
    TopologyByExample.ConcentricCircles.firstCountableTopology
-- concentric-circles: has-isolated-point = true
public theorem cert954152fc7d3f74b6 : TopologyByExample.HasIsolatedPoint TopologyByExample.ConcentricCircles :=
    TopologyByExample.IsolatedMore.circles
-- concentric-circles: hereditarily-paracompact = true
public theorem cert27fcd3b4d7cd4ca7 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConcentricCircles :=
    TopologyByExample.CompactHausdorff.concentricCircles_hereditarilyParacompact
-- concentric-circles: linearly-orderable = false
public theorem cert5be7633321837603 : ¬(∃ o : LinearOrder TopologyByExample.ConcentricCircles, @OrderTopology TopologyByExample.ConcentricCircles _ o.toPreorder) :=
    TopologyByExample.CompactHausdorff.concentricCircles_not_linearlyOrderable
-- concentric-circles: locally-connected = false
public theorem certb0da38621223d277 : ¬(LocallyConnectedSpace TopologyByExample.ConcentricCircles) :=
    TopologyByExample.ConcentricCircles.not_locallyConnectedSpace
-- concentric-circles: locally-orderable = false
public theorem cert57dfe3a3067a4239 : ¬(TopologyByExample.LocallyOrderableSpace TopologyByExample.ConcentricCircles) :=
    TopologyByExample.LocalMore.concentric
-- concentric-circles: semilocally-simply-connected = true
public theorem cert60a92341e2b98330 : TopologyByExample.LocalHomotopy.SemiSimple (TopologyByExample.ConcentricCircles) :=
    TopologyByExample.HomotopyMore.concentric
-- concentric-circles: t2 = true
public theorem cert4377059b4253f390 : T2Space TopologyByExample.ConcentricCircles :=
    TopologyByExample.ConcentricCircles.t2Space
-- concentric-circles: totally-path-disconnected = false
public theorem cert0d614bd4fd8807e8 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConcentricCircles) :=
    TopologyByExample.ConcentricCircles.not_totallyPathDisconnectedSpace
-- Result concentric-circles/neighbourhoods: Neighbourhoods
noncomputable example := @TopologyByExample.AlexandroffDuplicate.isOpen_singleton_outer_and_mem_nhds_inner_iff
assert_standard_axioms TopologyByExample.AlexandroffDuplicate.isOpen_singleton_outer_and_mem_nhds_inner_iff
-- Result concentric-circles/inner-circle: The inner circle
noncomputable example := @TopologyByExample.AlexandroffDuplicate.continuous_inner
assert_standard_axioms TopologyByExample.AlexandroffDuplicate.continuous_inner
-- Condition nonempty of concentric-circles
public theorem certa567a45d5add6415 : Nonempty TopologyByExample.ConcentricCircles :=
    inferInstance
-- corkscrew-dispersion-tree-two-limit-rudin
noncomputable example : TopologicalSpace TopologyByExample.S1ClusterCT1NonT2NonCM := inferInstance
-- corkscrew-dispersion-tree-two-limit-rudin: cardinality-less-than-c = false
public theorem cert1db056a1bd2be99a : ¬(Cardinal.mk TopologyByExample.S1ClusterCT1NonT2NonCM < Cardinal.continuum) :=
    TopologyByExample.MediumCluster3MainClosures.cdtTwoLimitRudin_not_cardinality_lt_continuum
-- corkscrew-dispersion-tree-two-limit-rudin: coherent = false
public theorem cert935feb7cd378011c : ¬(TopologyByExample.CoherentSpace TopologyByExample.S1ClusterCT1NonT2NonCM) :=
    TopologyByExample.MediumCluster3MainClosures.cdtTwoLimitRudin_not_coherentSpace
-- corkscrew-dispersion-tree-two-limit-rudin: countable-chain-condition = false
public theorem certc9cbd3d4a23eed61 : ¬(∀ S : Set (Set TopologyByExample.S1ClusterCT1NonT2NonCM), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster3MainClosures.cdtTwoLimitRudin_not_ccc
-- corkscrew-dispersion-tree-two-limit-rudin: countable-tightness = false
public theorem certcaea153f5bd3650c : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.S1ClusterCT1NonT2NonCM) :=
    TopologyByExample.MediumCluster3MainClosures.cdtTwoLimitRudin_not_countablyTightSpace
-- corkscrew-dispersion-tree-two-limit-rudin: countably-metacompact = false
public theorem cert52b9364b062762d1 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.S1ClusterCT1NonT2NonCM) :=
    TopologyByExample.S1ClusterCT1NonT2NonCM.not_countablyMetacompactSpace
-- corkscrew-dispersion-tree-two-limit-rudin: has-dispersion-point = true
public theorem cert5ca6446b926145b7 : TopologyByExample.HasDispersionPoint TopologyByExample.S1ClusterCT1NonT2NonCM :=
    TopologyByExample.S1ClusterCT1NonT2NonCM.hasDispersionPoint
-- corkscrew-dispersion-tree-two-limit-rudin: lindelof = false
public theorem cert250dc3ccd0909aad : ¬(LindelofSpace TopologyByExample.S1ClusterCT1NonT2NonCM) :=
    TopologyByExample.MediumCluster3MainClosures.cdtTwoLimitRudin_not_lindelofSpace
-- corkscrew-dispersion-tree-two-limit-rudin: strongly-connected = true
public theorem cert48505b8f281a2c48 : TopologyByExample.StronglyConnectedSpace TopologyByExample.S1ClusterCT1NonT2NonCM :=
    TopologyByExample.S1ClusterCT1NonT2NonCM.stronglyConnectedSpace
-- corkscrew-dispersion-tree-two-limit-rudin: subsingleton = false
public theorem cert965826e699025b07 : ¬(Subsingleton TopologyByExample.S1ClusterCT1NonT2NonCM) :=
    TopologyByExample.S1ClusterCT1NonT2NonCM.not_subsingleton
-- corkscrew-dispersion-tree-two-limit-rudin: t1 = true
public theorem cert62a92ea806b599c1 : T1Space TopologyByExample.S1ClusterCT1NonT2NonCM :=
    TopologyByExample.S1ClusterCT1NonT2NonCM.t1Space
-- corkscrew-dispersion-tree-two-limit-rudin: t2 = false
public theorem cert812e9478d71babb4 : ¬(T2Space TopologyByExample.S1ClusterCT1NonT2NonCM) :=
    TopologyByExample.S1ClusterCT1NonT2NonCM.not_t2Space
-- corkscrew-dispersion-tree-two-limit-rudin: unique-sequential-limits = false
public theorem cert18572ac6ceff65d5 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.S1ClusterCT1NonT2NonCM) :=
    TopologyByExample.EmbeddedDoubleLimits.corkscrew
-- corkscrew-dispersion-tree-two-limit-rudin: weakly-locally-compact = false
public theorem cert8211d3a294656249 : ¬(WeaklyLocallyCompactSpace TopologyByExample.S1ClusterCT1NonT2NonCM) :=
    TopologyByExample.MediumCluster3MainClosures.cdtTwoLimitRudin_not_weaklyLocallyCompactSpace
-- Condition nonempty of corkscrew-dispersion-tree-two-limit-rudin
public theorem cert5cc929156706cc67 : Nonempty TopologyByExample.S1ClusterCT1NonT2NonCM :=
    inferInstance
-- Condition nontrivial of corkscrew-dispersion-tree-two-limit-rudin
public theorem cert00d38432cdb3284e : Nontrivial TopologyByExample.S1ClusterCT1NonT2NonCM :=
    TopologyByExample.S1ClusterCT1NonT2NonCM.nontrivial
-- countable-complement-extension
noncomputable example : TopologicalSpace TopologyByExample.CountableComplementExtension := inferInstance
-- countable-complement-extension: anticompact = true
public theorem cert4792710d6d2a1900 : TopologyByExample.AnticompactSpace TopologyByExample.CountableComplementExtension :=
    TopologyByExample.CountableComplementExtension.anticompactSpace
-- countable-complement-extension: baire = true
public theorem certf33a73fc89c3f2b3 : BaireSpace TopologyByExample.CountableComplementExtension :=
    TopologyByExample.CountableComplementExtension.baireSpace
-- countable-complement-extension: biconnected = false
public theorem cert5d16b5ad6f655a63 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CountableComplementExtension) :=
    TopologyByExample.CountableComplementExtension.not_biconnected
-- countable-complement-extension: cardinality-c = true
public theorem certc072041398a674f5 : Cardinal.mk TopologyByExample.CountableComplementExtension = Cardinal.continuum :=
    Cardinal.mk_real
-- countable-complement-extension: connected = true
public theorem cert5ece6e544b4a59b8 : PreconnectedSpace TopologyByExample.CountableComplementExtension :=
    TopologyByExample.CountableComplementExtension.preconnectedSpace
-- countable-complement-extension: countable-chain-condition = true
public theorem cert1c93e24cc4abb352 : ∀ S : Set (Set TopologyByExample.CountableComplementExtension), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.CountableComplementExtension.countableChainCondition
-- countable-complement-extension: countable-sets-closed = true
public theorem cert381e62afbe2d3325 : TopologyByExample.CountableSetsClosed TopologyByExample.CountableComplementExtension :=
    TopologyByExample.CountableComplementExtension.countableSetsClosed
-- countable-complement-extension: countable-tightness = false
public theorem cert9ce74fe031cfd25d : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CountableComplementExtension) :=
    TopologyByExample.TailCleanupMainClosures.countableComplementExtension_not_countablyTightSpace
-- countable-complement-extension: countably-metacompact = false
public theorem cert8679bd37b247c6cb : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.CountableComplementExtension) :=
    TopologyByExample.CountableComplementExtension.not_countablyMetacompactSpace
-- countable-complement-extension: has-countable-dispersion-set = true
public theorem certf0569a8ae09db5ae : TopologyByExample.HasCountableDispersionSet TopologyByExample.CountableComplementExtension :=
    TopologyByExample.TailCleanupMainClosures.countableComplementExtension_hasCountableDispersionSet
-- countable-complement-extension: lindelof = true
public theorem cert976c4c98ac71b442 : LindelofSpace TopologyByExample.CountableComplementExtension :=
    TopologyByExample.CountableComplementExtension.lindelofSpace
-- countable-complement-extension: locally-connected = false
public theorem cert3f596e04573251be : ¬(LocallyConnectedSpace TopologyByExample.CountableComplementExtension) :=
    TopologyByExample.CountableComplementExtension.not_locallyConnectedSpace
-- countable-complement-extension: pseudocompact = false
public theorem cert8a7674c3a7436ed7 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.CountableComplementExtension) :=
    TopologyByExample.CountableComplementExtension.not_pseudocompactSpace
-- countable-complement-extension: semiregular = false
public theorem cert2ece2eae2ad1ffa3 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CountableComplementExtension) :=
    TopologyByExample.CountableComplementExtension.not_semiregularSpace
-- countable-complement-extension: separable = false
public theorem certf50a1ec4094d7e68 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CountableComplementExtension) :=
    TopologyByExample.CountableComplementExtension.not_separableSpace
-- countable-complement-extension: submetrizable = true
public theorem certa873c42ce18d3466 : TopologyByExample.SubmetrizableSpace TopologyByExample.CountableComplementExtension :=
    TopologyByExample.CountableComplementExtension.submetrizableSpace
-- countable-complement-extension: weight-at-most-c = true
public theorem cert4797c996a87f98a0 : TopologyByExample.WeightAtMostContinuum TopologyByExample.CountableComplementExtension :=
    TopologyByExample.CountableComplementExtension.weightAtMostContinuum
-- Result countable-complement-extension/open-sets: The open sets are the sets $U \setminus C$
noncomputable example := @TopologyByExample.CountableComplementExtension.isOpen_iff
assert_standard_axioms TopologyByExample.CountableComplementExtension.isOpen_iff
-- Result countable-complement-extension/meagre-sets: The meagre sets are the Euclidean meagre sets
noncomputable example := @TopologyByExample.CountableComplementExtension.isMeagre_iff
assert_standard_axioms TopologyByExample.CountableComplementExtension.isMeagre_iff
-- Condition nonempty of countable-complement-extension
public theorem cert18177047f6c81535 : Nonempty TopologyByExample.CountableComplementExtension :=
    inferInstance
-- countable-power-sorgenfrey-line
noncomputable example : TopologicalSpace (ℕ → TopologyByExample.SorgenfreyLine) := inferInstance
-- countable-power-sorgenfrey-line: baire = true
public theorem certea88925bb25588e6 : BaireSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
    TopologyByExample.SpaceProperties.SorgenfreyPowerBaire.baireSpace
-- countable-power-sorgenfrey-line: closed-discrete-continuum = true
public theorem cert9c0b659608bb3220 : ∃ s : Set (ℕ → TopologyByExample.SorgenfreyLine), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.SorgenfreyLine.closedDiscrete_countablePower
-- countable-power-sorgenfrey-line: countably-paracompact = false
public theorem certe06eb50dfc99b0b6 : ¬(TopologyByExample.CountablyParacompactSpace (ℕ → TopologyByExample.SorgenfreyLine)) :=
    TopologyByExample.OpenProblemSpaceProperties.countablePower_sorgenfreyLine_not_countablyParacompact
-- countable-power-sorgenfrey-line: gdelta-space = true
public theorem certbe80105123de0c18 : TopologyByExample.GDeltaSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
    TopologyByExample.SorgenfreyLine.gdeltaSpace_countable
-- Condition nonempty of countable-power-sorgenfrey-line
public theorem cert833b31e766e9f318 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) :=
    inferInstance
-- deleted-tychonoff-corkscrew
noncomputable example : TopologicalSpace TopologyByExample.DeletedTychonoffCorkscrew.Space := inferInstance
-- deleted-tychonoff-corkscrew: cardinality-aleph-one = true
public theorem cert88bc9397df84ea84 : Cardinal.mk TopologyByExample.DeletedTychonoffCorkscrew.Space = Cardinal.aleph 1 :=
    TopologyByExample.DeletedTychonoffCorkscrew.cardinality
-- deleted-tychonoff-corkscrew: cardinality-at-most-2-to-c = true
public theorem certe7604e9807689254 : Cardinal.mk TopologyByExample.DeletedTychonoffCorkscrew.Space ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OrdinalCardinalities.atMost TopologyByExample.DeletedTychonoffCorkscrew.cardinality
-- deleted-tychonoff-corkscrew: cardinality-at-most-c = true
public theorem certc81e038018f26c44 : Cardinal.mk TopologyByExample.DeletedTychonoffCorkscrew.Space ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.DeletedTychonoffCorkscrew.cardinality
-- Case 1 of deleted-tychonoff-corkscrew/cardinality-c: ch → cardinality-c = true
public theorem cert5fab017db62f0dfb : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.DeletedTychonoffCorkscrew.Space = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.DeletedTychonoffCorkscrew.cardinality
-- Case 2 of deleted-tychonoff-corkscrew/cardinality-c: ~ch → cardinality-c = false
public theorem cert383f1f04081ae476 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.DeletedTychonoffCorkscrew.Space = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.DeletedTychonoffCorkscrew.cardinality
-- Case 1 of deleted-tychonoff-corkscrew/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem cert636cb8539fa37ba7 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.DeletedTychonoffCorkscrew.Space < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.DeletedTychonoffCorkscrew.cardinality
-- Case 2 of deleted-tychonoff-corkscrew/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem cert5b44ea87a4b97968 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.DeletedTychonoffCorkscrew.Space < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.DeletedTychonoffCorkscrew.cardinality
-- deleted-tychonoff-corkscrew: completely-regular = false
public theorem certe2b7dd7342d54ba8 : ¬(CompletelyRegularSpace TopologyByExample.DeletedTychonoffCorkscrew.Space) :=
    TopologyByExample.DeletedTychonoffCorkscrew.not_completelyRegularSpace
-- deleted-tychonoff-corkscrew: countable-chain-condition = false
public theorem cert51b9d9b04d185822 : ¬(∀ S : Set (Set TopologyByExample.DeletedTychonoffCorkscrew.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.DeletedTychonoffCorkscrew.not_countableChainCondition
-- deleted-tychonoff-corkscrew: countable-dimensional = true
public theorem certc1c3008db9d54f95 : TopologyByExample.CountableDimensionalSpace TopologyByExample.DeletedTychonoffCorkscrew.Space :=
    TopologyByExample.BouquetClassical.deleted_cork_dim
-- deleted-tychonoff-corkscrew: countable-tightness = false
public theorem cert81a8ed06ba970768 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.DeletedTychonoffCorkscrew.Space) :=
    TopologyByExample.TailCleanupMainClosures.deletedTychonoffCorkscrew_not_countablyTightSpace
-- deleted-tychonoff-corkscrew: countably-metacompact = true
public theorem cert9ed970f6b1bedc66 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.DeletedTychonoffCorkscrew.Space :=
    TopologyByExample.DeletedTychonoffCorkscrew.countablyMetacompactSpace
-- deleted-tychonoff-corkscrew: countably-paracompact = false
public theorem cert136de802d43a55fa : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DeletedTychonoffCorkscrew.Space) :=
    TopologyByExample.DeletedTychonoffCorkscrew.not_countablyParacompactSpace
-- deleted-tychonoff-corkscrew: first-countable = false
public theorem certd6f745e5049ea6ed : ¬(FirstCountableTopology TopologyByExample.DeletedTychonoffCorkscrew.Space) :=
    TopologyByExample.DeletedTychonoffCorkscrew.not_firstCountableTopology
-- deleted-tychonoff-corkscrew: metacompact = false
public theorem cert5d96f1e4a2eb8ed5 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.DeletedTychonoffCorkscrew.Space) :=
    TopologyByExample.DeletedTychonoffCorkscrew.not_metacompactSpace
-- deleted-tychonoff-corkscrew: pseudocompact = false
public theorem cert4bd404971a6ee95d : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.DeletedTychonoffCorkscrew.Space) :=
    TopologyByExample.DeletedTychonoffCorkscrew.not_pseudocompactSpace
-- deleted-tychonoff-corkscrew: regular = true
public theorem cert8b05dfc7bf113f5e : RegularSpace TopologyByExample.DeletedTychonoffCorkscrew.Space :=
    inferInstance
-- deleted-tychonoff-corkscrew: scattered = true
public theorem certb2f16c552d527898 : TopologyByExample.ScatteredSpace TopologyByExample.DeletedTychonoffCorkscrew.Space :=
    TopologyByExample.DeletedTychonoffCorkscrew.scatteredSpace
-- deleted-tychonoff-corkscrew: sequentially-discrete = false
public theorem certf977ac159d743867 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DeletedTychonoffCorkscrew.Space) :=
    TopologyByExample.TailCleanupMainClosures.deletedTychonoffCorkscrew_not_sequentiallyDiscreteSpace
-- deleted-tychonoff-corkscrew: strongly-kc = false
public theorem cert139d939b94879367 : ¬(TopologyByExample.StronglyKCSpace TopologyByExample.DeletedTychonoffCorkscrew.Space) :=
    TopologyByExample.DeletedTychonoffCorkscrew.not_stronglyKC
-- deleted-tychonoff-corkscrew: totally-separated = true
public theorem certbd50949f09866c0f : TotallySeparatedSpace TopologyByExample.DeletedTychonoffCorkscrew.Space :=
    TopologyByExample.DeletedTychonoffCorkscrew.totallySeparatedSpace
-- deleted-tychonoff-corkscrew: well-based = true
public theorem certaad53cf5316f9b43 : TopologyByExample.RadialMore.WellBased TopologyByExample.DeletedTychonoffCorkscrew.Space :=
    TopologyByExample.RadialMore.deletedCork
-- Result deleted-tychonoff-corkscrew/closed-plank: The closed plank quadrants
noncomputable example := @TopologyByExample.DeletedTychonoffCorkscrew.closedEmbedding_chart
assert_standard_axioms TopologyByExample.DeletedTychonoffCorkscrew.closedEmbedding_chart
-- Result deleted-tychonoff-corkscrew/compact-neighbourhoods: Compact neighbourhoods of ordinary points
noncomputable example := @TopologyByExample.DeletedTychonoffCorkscrew.exists_compact_mem_nhds_chart
assert_standard_axioms TopologyByExample.DeletedTychonoffCorkscrew.exists_compact_mem_nhds_chart
-- Result deleted-tychonoff-corkscrew/cardinality: Cardinality
noncomputable example := @TopologyByExample.DeletedTychonoffCorkscrew.cardinality
assert_standard_axioms TopologyByExample.DeletedTychonoffCorkscrew.cardinality
-- Condition nonempty of deleted-tychonoff-corkscrew
public theorem cert97ad0dce85f703ce : Nonempty TopologyByExample.DeletedTychonoffCorkscrew.Space :=
    inferInstance
-- Condition nontrivial of deleted-tychonoff-corkscrew
public theorem cert925da7099ed21dc4 : Nontrivial TopologyByExample.DeletedTychonoffCorkscrew.Space :=
    inferInstance
-- diamond-scattered-interval-quotient
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS required_pos_diamond) := inferInstance
-- diamond-scattered-interval-quotient: perfectly-normal = true
public theorem certa8e80325a8e8c00e (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PerfectlyNormalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS required_pos_diamond) :=
    inferInstance
-- diamond-scattered-interval-quotient: scattered = true
public theorem cert70bc09a1209ac029 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS required_pos_diamond) :=
    inferInstance
-- diamond-scattered-interval-quotient: separable = true
public theorem cert77cddf5edfa2c582 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS required_pos_diamond) :=
    TopologyByExample.MediumCluster1MainClosures.DiamondScatteredClosures.spaceTS_separableSpace required_pos_diamond
-- diamond-scattered-interval-quotient: sequentially-compact = true
public theorem cert0e370a67557bcbd9 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS required_pos_diamond) :=
    TopologyByExample.MediumCluster1MainClosures.DiamondScatteredClosures.spaceTS_seqCompactSpace required_pos_diamond
-- diamond-scattered-interval-quotient: t2 = true
public theorem certe729b45c0561a915 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS required_pos_diamond) :=
    inferInstance
-- diamond-scattered-interval-quotient: totally-separated = true
public theorem cert704efd85f8822518 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallySeparatedSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS required_pos_diamond) :=
    inferInstance
-- diamond-scattered-interval-quotient: zero-dimensional = false
public theorem certfd106e71a8a9c21d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS required_pos_diamond)) :=
    TopologyByExample.Conj3ScatteredNormalZD.SpaceTS.not_zeroDimensionalSpace required_pos_diamond
-- Condition nonempty of diamond-scattered-interval-quotient
public theorem cert80f8088bf93ad9d9 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS required_pos_diamond) :=
    inferInstance
-- Condition nontrivial of diamond-scattered-interval-quotient
public theorem cert80337c77457f4da4 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.Conj3ScatteredNormalZD.SpaceTS required_pos_diamond) :=
    inferInstance
-- dispersion-cantor-chain
noncomputable example : TopologicalSpace TopologyByExample.DispersionCantorChain := inferInstance
-- dispersion-cantor-chain: cardinality-c = true
public theorem cert099db764db0b23be : Cardinal.mk TopologyByExample.DispersionCantorChain = Cardinal.continuum :=
    TopologyByExample.DispersionCardinality.dispersionCantor_card
-- dispersion-cantor-chain: coherent = false
public theorem certdbaeca6124ab10c8 : ¬(TopologyByExample.CoherentSpace TopologyByExample.DispersionCantorChain) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.DispersionCantorChain.not_coherentSpace
-- dispersion-cantor-chain: compact = false
public theorem cert34624db57694e050 : ¬(CompactSpace TopologyByExample.DispersionCantorChain) :=
    TopologyByExample.DispersionCantorChain.not_compactSpace
-- dispersion-cantor-chain: first-countable = false
public theorem cert23ef760dfadf0be1 : ¬(FirstCountableTopology TopologyByExample.DispersionCantorChain) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.DispersionCantorChain.not_firstCountableTopology
-- dispersion-cantor-chain: frechet-urysohn = true
public theorem cert4b9c63288dce4654 : FrechetUrysohnSpace TopologyByExample.DispersionCantorChain :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.DispersionCantorChain.frechetUrysohnSpace
-- dispersion-cantor-chain: has-dispersion-point = true
public theorem certf77617f2cbf5cade : TopologyByExample.HasDispersionPoint TopologyByExample.DispersionCantorChain :=
    TopologyByExample.DispersionCantorChain.hasDispersionPoint
-- dispersion-cantor-chain: locally-compact = true
public theorem certed0735d829aee36d : LocallyCompactSpace TopologyByExample.DispersionCantorChain :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.DispersionCantorChain.locallyCompactSpace
-- dispersion-cantor-chain: locally-relatively-compact = true
public theorem cert98bd95e51abeec0e : TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.DispersionCantorChain :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.DispersionCantorChain.locallyRelativelyCompactSpace
-- dispersion-cantor-chain: paracompact = true
public theorem cert54ac6c33420f5c29 : ParacompactSpace TopologyByExample.DispersionCantorChain :=
    TopologyByExample.DispersionCantorChain.paracompactSpace
-- dispersion-cantor-chain: second-category = true
public theorem certc5e2a4b09818acd9 : ¬ IsMeagre (Set.univ : Set TopologyByExample.DispersionCantorChain) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.DispersionCantorChain.secondCategory
-- dispersion-cantor-chain: semiregular = false
public theorem certd3069a1fe044da2c : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DispersionCantorChain) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.DispersionCantorChain.not_semiregularSpace
-- dispersion-cantor-chain: separable = true
public theorem cert428139179c586624 : TopologicalSpace.SeparableSpace TopologyByExample.DispersionCantorChain :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.DispersionCantorChain.separableSpace
-- dispersion-cantor-chain: strongly-connected = true
public theorem cert02a795c6935dde08 : TopologyByExample.StronglyConnectedSpace TopologyByExample.DispersionCantorChain :=
    TopologyByExample.DispersionCantorChain.stronglyConnectedSpace
-- dispersion-cantor-chain: t1 = true
public theorem cert5165b65b79bd346f : T1Space TopologyByExample.DispersionCantorChain :=
    TopologyByExample.DispersionCantorChain.t1Space
-- dispersion-cantor-chain: unique-sequential-limits = false
public theorem certab146e2eb1e19053 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DispersionCantorChain) :=
    TopologyByExample.MultipleLimits.dispersion
-- Condition nonempty of dispersion-cantor-chain
public theorem cert5f5daa6b4378bee5 : Nonempty TopologyByExample.DispersionCantorChain :=
    inferInstance
-- Condition nontrivial of dispersion-cantor-chain
public theorem cert033322538fcd69d0 : Nontrivial TopologyByExample.DispersionCantorChain :=
    inferInstance
-- double-pointed-cocountable
noncomputable example : TopologicalSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := inferInstance
-- double-pointed-cocountable: anticompact = true
public theorem cert202e7aac9ffaa3a1 : TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) :=
    TopologyByExample.CocountableReal.double_anticompact
-- double-pointed-cocountable: hereditarily-lindelof = true
public theorem certd14bc382db67ba62 : HereditarilyLindelofSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) :=
    TopologyByExample.CoverMore.doubled
-- double-pointed-cocountable: p-space = true
public theorem cert7b5a67d3896216f7 : TopologyByExample.PSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) :=
    TopologyByExample.CocountableReal.double_p_space
-- double-pointed-cocountable: pseudonormal = false
public theorem cert9d90317fbf8a42fa : ¬(TopologyByExample.PseudonormalSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
    TopologyByExample.CocountableTopology.double_not_pseudonormal
-- double-pointed-cocountable: radial = true
public theorem cert37c0c09505574d4f : TopologyByExample.RadialSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) :=
    TopologyByExample.CocountableReal.double_radial
-- double-pointed-cocountable: semilocally-simply-connected = true
public theorem cert22df7b0f372fcc83 : TopologyByExample.LocalHomotopy.SemiSimple ((TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
    TopologyByExample.HomotopyMore.cocountable
-- double-pointed-cocountable: sigma-relatively-compact = false
public theorem certf7d9a99aaf79c8bf : ¬(TopologyByExample.CoverGames.SigmaRelative (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
    TopologyByExample.CoverGames.not_sigma_double
-- efimov-non-tight-ord-ad-cone
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.EfimovNonTightOrdADCone.Space required_pos_diamond) := inferInstance
-- efimov-non-tight-ord-ad-cone: compact = true
public theorem cert6d14dc806accb4ef (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.EfimovNonTightOrdADCone.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdADCone.compactSpace
-- efimov-non-tight-ord-ad-cone: completely-normal = false
public theorem cert27248447c40450f4 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.EfimovNonTightOrdADCone.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdADCone.not_completelyNormalSpace
-- efimov-non-tight-ord-ad-cone: connected = true
public theorem cert526382e33dab1e7c (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.EfimovNonTightOrdADCone.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdADCone.preconnectedSpace
-- efimov-non-tight-ord-ad-cone: contains-beta-nat = false
public theorem cert0e2ce86c562512f8 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.EfimovNonTightOrdADCone.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdADCone.not_containsBetaNat
-- efimov-non-tight-ord-ad-cone: countable-chain-condition = false
public theorem cert84bc11dc03a9561b (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.EfimovNonTightOrdADCone.Space required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.EfimovNonTightOrdADCone.not_ccc
-- efimov-non-tight-ord-ad-cone: countable-tightness = false
public theorem certed4b5125d8ef5331 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.EfimovNonTightOrdADCone.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdADCone.not_countablyTightSpace
-- efimov-non-tight-ord-ad-cone: has-countable-dispersion-set = false
public theorem certfffb721c6dea9efc (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.EfimovNonTightOrdADCone.Space required_pos_diamond)) :=
    TopologyByExample.MediumCluster6MainClosures.efimovNonTightOrdADCone_not_hasCountableDispersionSet required_pos_diamond
-- efimov-non-tight-ord-ad-cone: has-nontrivial-convergent-sequence = false
public theorem certb375db6922cd88cf (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.EfimovNonTightOrdADCone.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdADCone.not_hasNontrivialConvergentSequence
-- efimov-non-tight-ord-ad-cone: t2 = true
public theorem cert8304fbf568817d7a (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.EfimovNonTightOrdADCone.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdADCone.t2Space
-- efimov-non-tight-ord-ad-cone: weight-at-most-c = false
public theorem cert71fbfabc45537785 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.EfimovNonTightOrdADCone.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdADCone.not_weightAtMostContinuum
-- Condition nonempty of efimov-non-tight-ord-ad-cone
public theorem certa2a9f7b688b2f020 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.EfimovNonTightOrdADCone.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdADCone.nonempty
-- Condition nontrivial of efimov-non-tight-ord-ad-cone
public theorem certc7097d9863808f27 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.EfimovNonTightOrdADCone.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdADCone.nontrivial
-- fedorchuk-partial-duplicate
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.FedorchukPartialDuplicate.Space required_pos_diamond) := inferInstance
-- fedorchuk-partial-duplicate: cardinality-at-most-c = false
public theorem cert60cfdb667350cf8d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.FedorchukPartialDuplicate.Space required_pos_diamond) ≤ Cardinal.continuum) :=
    TopologyByExample.FedorchukPartialDuplicate.not_cardinalityAtMostContinuum
-- fedorchuk-partial-duplicate: compact = true
public theorem cert2e0afcad15eba068 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.FedorchukPartialDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukPartialDuplicate.compactSpace
-- fedorchuk-partial-duplicate: completely-normal = true
public theorem cert7ff1872a61e6860a (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.FedorchukPartialDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukPartialDuplicate.completelyNormalSpace
-- fedorchuk-partial-duplicate: connected = false
public theorem cert68517a94a59583ca (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace (TopologyByExample.FedorchukPartialDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukPartialDuplicate.not_preconnectedSpace
-- fedorchuk-partial-duplicate: countable-chain-condition = false
public theorem cert68bdbf2c5429fd44 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.FedorchukPartialDuplicate.Space required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.FedorchukPartialDuplicate.not_ccc
-- fedorchuk-partial-duplicate: countable-tightness = true
public theorem certd8d3cd4cd16c03c3 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.FedorchukPartialDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukPartialDuplicate.countablyTightSpace
-- fedorchuk-partial-duplicate: has-nontrivial-convergent-sequence = false
public theorem cert1e01365a2ffe090f (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.FedorchukPartialDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukPartialDuplicate.not_hasNontrivialConvergentSequence
-- fedorchuk-partial-duplicate: t2 = true
public theorem cert934362b8871a148e (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.FedorchukPartialDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukPartialDuplicate.t2Space
-- fedorchuk-partial-duplicate: weight-at-most-c = true
public theorem cert98498fa0d0713947 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.FedorchukPartialDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukPartialDuplicate.weightAtMostContinuum
-- fedorchuk-partial-duplicate: zero-dimensional = true
public theorem certb56e0830224f2e35 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.FedorchukPartialDuplicate.Space required_pos_diamond) :=
    TopologyByExample.FedorchukPartialDuplicate.zeroDimensionalSpace
-- Condition nonempty of fedorchuk-partial-duplicate
public theorem certbe72983382024ad9 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.FedorchukPartialDuplicate.Space required_pos_diamond) :=
    inferInstance
-- Condition nontrivial of fedorchuk-partial-duplicate
public theorem cert511586d2949e4928 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.FedorchukPartialDuplicate.Space required_pos_diamond) :=
    inferInstance
-- fedorchuk-stalk-dup-full
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.FedorchukStalkDupFull.Space required_pos_diamond) := inferInstance
-- fedorchuk-stalk-dup-full: compact = true
public theorem cert33991ad0beb8ea9c (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.FedorchukStalkDupFull.Space required_pos_diamond) :=
    TopologyByExample.FedorchukStalkDupFull.compactSpace
-- fedorchuk-stalk-dup-full: completely-normal = true
public theorem cert87dd2275a60c6fd9 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.FedorchukStalkDupFull.Space required_pos_diamond) :=
    TopologyByExample.FedorchukStalkDupFull.completelyNormalSpace
-- fedorchuk-stalk-dup-full: connected = true
public theorem cert955c7a7ac1219918 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.FedorchukStalkDupFull.Space required_pos_diamond) :=
    TopologyByExample.FedorchukStalkDupFull.preconnectedSpace
-- fedorchuk-stalk-dup-full: contains-beta-nat = false
public theorem certc95d361f27b758c0 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.FedorchukStalkDupFull.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukStalkDupFull.not_containsBetaNat
-- fedorchuk-stalk-dup-full: countable-chain-condition = false
public theorem certf7c780dc452c462f (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.FedorchukStalkDupFull.Space required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.FedorchukStalkDupFull.not_ccc
-- fedorchuk-stalk-dup-full: countable-tightness = true
public theorem cert0b71a0481d7eaf0a (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.FedorchukStalkDupFull.Space required_pos_diamond) :=
    TopologyByExample.FedorchukStalkDupFull.countablyTightSpace
-- fedorchuk-stalk-dup-full: has-countable-dispersion-set = false
public theorem cert47c6ff546753466a (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.FedorchukStalkDupFull.Space required_pos_diamond)) :=
    TopologyByExample.MediumCluster6MainClosures.fedorchukStalkDupFull_not_hasCountableDispersionSet required_pos_diamond
-- fedorchuk-stalk-dup-full: has-nontrivial-convergent-sequence = false
public theorem cert32acacca04ce6910 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.FedorchukStalkDupFull.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukStalkDupFull.not_hasNontrivialConvergentSequence
-- fedorchuk-stalk-dup-full: t2 = true
public theorem cert63bfde3014fedf9e (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.FedorchukStalkDupFull.Space required_pos_diamond) :=
    TopologyByExample.FedorchukStalkDupFull.t2Space
-- fedorchuk-stalk-dup-full: weight-at-most-c = false
public theorem cert02e6a073cfe4a722 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.FedorchukStalkDupFull.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukStalkDupFull.not_weightAtMostContinuum
-- Condition nonempty of fedorchuk-stalk-dup-full
public theorem cert7da05c5cfba19bdb (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.FedorchukStalkDupFull.Space required_pos_diamond) :=
    TopologyByExample.FedorchukStalkDupFull.nonempty
-- Condition nontrivial of fedorchuk-stalk-dup-full
public theorem cert5253a0efaab6f382 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.FedorchukStalkDupFull.Space required_pos_diamond) :=
    TopologyByExample.FedorchukStalkDupFull.nontrivial
-- figure-eight
noncomputable example : TopologicalSpace TopologyByExample.FigureEight := inferInstance
-- figure-eight: abelian-fundamental-group = false
public theorem cert4326b5d7a939d36c : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.FigureEight) :=
    TopologyByExample.FigureEight.not_abelianFundamentalGroupSpace
-- figure-eight: aspherical = true
public theorem cert3069505860a6dd25 : TopologyByExample.AsphericalSpace TopologyByExample.FigureEight :=
    TopologyByExample.FigureEight.asphericalSpace
-- figure-eight: compact = true
public theorem cert136f34337e03020e : CompactSpace TopologyByExample.FigureEight :=
    TopologyByExample.FigureEight.compactSpace
-- figure-eight: cw-complex = true
public theorem cert64871646ffd7a07a : TopologyByExample.CWComplexSpace TopologyByExample.FigureEight :=
    TopologyByExample.FigureEight.cwComplexSpace
-- figure-eight: dim-at-most-one = true
public theorem cert3592aeb457f3426a : TopologyByExample.DimAtMostOneSpace TopologyByExample.FigureEight :=
    TopologyByExample.FigureEight.dimAtMostOneSpace
-- figure-eight: euler-characteristic-zero = false
public theorem cert83d0e5f183be74a8 : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.FigureEight) :=
    TopologyByExample.FigureEight.not_eulerCharacteristicZeroSpace
-- figure-eight: finite-fundamental-group = false
public theorem certc1715bbd3525d6c9 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.FigureEight) :=
    TopologyByExample.FigureEight.not_finiteFundamentalGroupSpace
-- figure-eight: finitely-generated-fundamental-group = true
public theorem cert8dd2a2ea5025be89 : TopologyByExample.FinitelyGeneratedFundamentalGroupSpace TopologyByExample.FigureEight :=
    TopologyByExample.FigureEight.finitelyGeneratedFundamentalGroupSpace
-- figure-eight: finitely-generated-homology = true
public theorem cert2c84aac6f6ddac73 : TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.FigureEight :=
    TopologyByExample.FigureEight.finitelyGeneratedHomologySpace
-- figure-eight: finitely-many-orbits = true
public theorem certcef8e48c29224634 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FigureEight :=
    TopologyByExample.FigureEight.finitelyManyOrbitsSpace
-- figure-eight: fixed-point-property = false
public theorem cert83cd15dce6f220e5 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.FigureEight) :=
    TopologyByExample.FigureEight.not_fixedPointProperty
-- figure-eight: has-countable-dispersion-set = true
public theorem cert9698e5a4f0d9656b : TopologyByExample.HasCountableDispersionSet TopologyByExample.FigureEight :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.figureEight_hasCountableDispersionSet
-- figure-eight: homeomorphism-fixed-point-property = true
public theorem cert9ac49b74a9ee6079 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FigureEight :=
    TopologyByExample.FigureEight.homeomorphismFixedPointProperty
-- figure-eight: homogeneous = false
public theorem certc20694543e36ed59 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.FigureEight) :=
    TopologyByExample.FigureEight.not_homogeneousSpace
-- figure-eight: path-connected = true
public theorem cert7cc76bc0bedd1189 : TopologyByExample.PathPreconnectedSpace TopologyByExample.FigureEight :=
    inferInstance
-- figure-eight: rationally-acyclic = false
public theorem cert95845f87925802f3 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.FigureEight) :=
    TopologyByExample.FigureEight.not_rationallyAcyclicSpace
-- figure-eight: torsion-free-fundamental-group = true
public theorem cert5948ef8a476300c4 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.FigureEight :=
    TopologyByExample.FigureEight.torsionFreeFundamentalGroupSpace
-- figure-eight: torsion-free-homology = true
public theorem certb51d1585ec2c9d24 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.FigureEight :=
    TopologyByExample.FigureEight.torsionFreeHomologySpace
-- figure-eight: trivial-first-homology = false
public theorem certb746c927ba357d98 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.FigureEight) :=
    TopologyByExample.FigureEight.not_trivialFirstHomologySpace
-- Condition nonempty of figure-eight
public theorem certf2d0fb6ffabb1d88 : Nonempty TopologyByExample.FigureEight :=
    inferInstance
-- finite-support-extension-crowded-ultrafilter
noncomputable example : TopologicalSpace TopologyByExample.FiniteSupportExtension.CrowdedFilter := inferInstance
-- finite-support-extension-crowded-ultrafilter: anticompact = true
public theorem cert1b259071630eda81 : TopologyByExample.AnticompactSpace TopologyByExample.FiniteSupportExtension.CrowdedFilter :=
    TopologyByExample.FiniteSupportExtension.CrowdedFilter.anticompactSpace
-- finite-support-extension-crowded-ultrafilter: baire = false
public theorem cert0f706db9f63e16b6 : ¬(BaireSpace TopologyByExample.FiniteSupportExtension.CrowdedFilter) :=
    TopologyByExample.FiniteSupportExtension.CrowdedFilter.not_baireSpace
-- finite-support-extension-crowded-ultrafilter: countable = true
public theorem certd3936cfd28338dab : Countable TopologyByExample.FiniteSupportExtension.CrowdedFilter :=
    inferInstance
-- finite-support-extension-crowded-ultrafilter: ultraconnected = true
public theorem certcbc3e18aead3d6a2 : TopologyByExample.UltraconnectedSpace TopologyByExample.FiniteSupportExtension.CrowdedFilter :=
    inferInstance
-- Condition nonempty of finite-support-extension-crowded-ultrafilter
public theorem certad2bfaecfee4f7a5 : Nonempty TopologyByExample.FiniteSupportExtension.CrowdedFilter :=
    inferInstance
-- Condition nontrivial of finite-support-extension-crowded-ultrafilter
public theorem certa423fbf2b0511535 : Nontrivial TopologyByExample.FiniteSupportExtension.CrowdedFilter :=
    ⟨⟨TopologyByExample.FiniteSupportExtension.vertex ∅, TopologyByExample.FiniteSupportExtension.vertex {(TopologyByExample.UltrafilterTopology.equivNat _).symm 0}, by simp⟩⟩
-- franklin-rajagopalan-space
noncomputable example : TopologicalSpace TopologyByExample.FranklinRajagopalan := inferInstance
-- franklin-rajagopalan-space: cardinality-at-most-c = true
public theorem certe9bce64b92ee2c72 : Cardinal.mk TopologyByExample.FranklinRajagopalan ≤ Cardinal.continuum :=
    TopologyByExample.franklinRajagopalan_cardinalityAtMostContinuum
-- Case 1 of franklin-rajagopalan-space/cardinality-c: tower-number-continuum → cardinality-c = true
public theorem certbe57762336d4ecb4 : (TopologyByExample.towerNumber = Cardinal.continuum) → (Cardinal.mk TopologyByExample.FranklinRajagopalan = Cardinal.continuum) :=
    TopologyByExample.TowerCardinalityCases.continuum TopologyByExample.ResidualContinuumCardinalities.franklinRajagopalan_cardinal
-- Case 2 of franklin-rajagopalan-space/cardinality-c: ~tower-number-continuum → cardinality-c = false
public theorem certe7b5c7fe5f8cc72c : (¬(TopologyByExample.towerNumber = Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.FranklinRajagopalan = Cardinal.continuum)) :=
    TopologyByExample.TowerCardinalityCases.not_continuum TopologyByExample.ResidualContinuumCardinalities.franklinRajagopalan_cardinal
-- Case 1 of franklin-rajagopalan-space/cardinality-less-than-c: tower-number-continuum → cardinality-less-than-c = false
public theorem cert5f97afaccfe41326 : (TopologyByExample.towerNumber = Cardinal.continuum) → (¬(Cardinal.mk TopologyByExample.FranklinRajagopalan < Cardinal.continuum)) :=
    TopologyByExample.TowerCardinalityCases.not_less TopologyByExample.ResidualContinuumCardinalities.franklinRajagopalan_cardinal
-- Case 2 of franklin-rajagopalan-space/cardinality-less-than-c: ~tower-number-continuum → cardinality-less-than-c = true
public theorem certfd586f05dcdadd5d : (¬(TopologyByExample.towerNumber = Cardinal.continuum)) → (Cardinal.mk TopologyByExample.FranklinRajagopalan < Cardinal.continuum) :=
    TopologyByExample.TowerCardinalityCases.less TopologyByExample.ResidualContinuumCardinalities.franklinRajagopalan_cardinal
-- franklin-rajagopalan-space: compact = false
public theorem cert3c08b6f358b092b3 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) :=
    TopologyByExample.FranklinRajagopalan.not_compactSpace
-- Case 1 of franklin-rajagopalan-space/countable-tightness: tower-number-aleph-one → countable-tightness = true
public theorem cert2ce1812a34249d53 : (TopologyByExample.towerNumber = Cardinal.aleph 1) → (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinRajagopalan) :=
    TopologyByExample.TailCleanup2MainClosures.franklinRajagopalan_countablyTightSpace_of_towerNumber_eq
-- Case 2 of franklin-rajagopalan-space/countable-tightness: ~tower-number-aleph-one → countable-tightness = false
public theorem certf19dbf2913a78b20 : (¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) → (¬(TopologyByExample.CountablyTightSpace TopologyByExample.FranklinRajagopalan)) :=
    TopologyByExample.TailCleanup2MainClosures.franklinRajagopalan_not_countablyTightSpace_of_towerNumber_ne
-- Case 1 of franklin-rajagopalan-space/first-countable: tower-number-aleph-one → first-countable = true
public theorem certa234e400026685a9 : (TopologyByExample.towerNumber = Cardinal.aleph 1) → (FirstCountableTopology TopologyByExample.FranklinRajagopalan) :=
    TopologyByExample.FranklinRajagopalan.firstCountableTopology_of_towerNumber_eq
-- Case 2 of franklin-rajagopalan-space/first-countable: ~tower-number-aleph-one → first-countable = false
public theorem cert95c6efc8d6cea16f : (¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) → (¬(FirstCountableTopology TopologyByExample.FranklinRajagopalan)) :=
    TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_of_towerNumber_ne
-- Case 1 of franklin-rajagopalan-space/frechet-urysohn: tower-number-aleph-one → frechet-urysohn = true
public theorem cert33b1064b561bdfe2 : (TopologyByExample.towerNumber = Cardinal.aleph 1) → (FrechetUrysohnSpace TopologyByExample.FranklinRajagopalan) :=
    TopologyByExample.TailCleanup2MainClosures.franklinRajagopalan_frechetUrysohnSpace_of_towerNumber_eq
-- Case 2 of franklin-rajagopalan-space/frechet-urysohn: ~tower-number-aleph-one → frechet-urysohn = false
public theorem certaea76e9c465d7242 : (¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) → (¬(FrechetUrysohnSpace TopologyByExample.FranklinRajagopalan)) :=
    TopologyByExample.TailCleanup2MainClosures.franklinRajagopalan_not_frechetUrysohnSpace_of_towerNumber_ne
-- franklin-rajagopalan-space: hereditarily-separable = false
public theorem certb20619f8b69fd491 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) :=
    TopologyByExample.franklinRajagopalan_not_hereditarilySeparable
-- franklin-rajagopalan-space: normal = true
public theorem certf11872468a35892c : NormalSpace TopologyByExample.FranklinRajagopalan :=
    TopologyByExample.FranklinRajagopalan.instNormalSpace
-- franklin-rajagopalan-space: perfectly-normal = false
public theorem cert1b40fb2060e8842d : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) :=
    TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
-- franklin-rajagopalan-space: scattered = true
public theorem cert2dc38e4cf1175a8f : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan :=
    TopologyByExample.FranklinRajagopalan.instScatteredSpace
-- franklin-rajagopalan-space: separable = true
public theorem cert1b94a3d21307e9ab : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan :=
    TopologyByExample.FranklinRajagopalan.instSeparableSpace
-- Case 1 of franklin-rajagopalan-space/sequential: tower-number-aleph-one → sequential = true
public theorem cert3dc4ce1580ef7fb1 : (TopologyByExample.towerNumber = Cardinal.aleph 1) → (SequentialSpace TopologyByExample.FranklinRajagopalan) :=
    TopologyByExample.TailCleanup2MainClosures.franklinRajagopalan_sequentialSpace_of_towerNumber_eq
-- Case 2 of franklin-rajagopalan-space/sequential: ~tower-number-aleph-one → sequential = false
public theorem certe17164b453042d92 : (¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) → (¬(SequentialSpace TopologyByExample.FranklinRajagopalan)) :=
    TopologyByExample.TailCleanup2MainClosures.franklinRajagopalan_not_sequentialSpace_of_towerNumber_ne
-- franklin-rajagopalan-space: sequentially-compact = true
public theorem certbc4ca70b35306b11 : SeqCompactSpace TopologyByExample.FranklinRajagopalan :=
    TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
-- franklin-rajagopalan-space: t2 = true
public theorem certed3defeb29464797 : T2Space TopologyByExample.FranklinRajagopalan :=
    TopologyByExample.FranklinRajagopalan.instT2Space
-- franklin-rajagopalan-space: totally-separated = true
public theorem cert5273fc0fe9f35fa4 : TotallySeparatedSpace TopologyByExample.FranklinRajagopalan :=
    TopologyByExample.FranklinRajagopalan.instTotallySeparatedSpace
-- franklin-rajagopalan-space: weakly-locally-compact = true
public theorem cert15194510e5c10cb7 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan :=
    TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
-- franklin-rajagopalan-space: weight-at-most-c = true
public theorem cert64c2bd01784a7d37 : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinRajagopalan :=
    TopologyByExample.franklinRajagopalan_weightAtMostContinuum
-- Result franklin-rajagopalan-space/naturals-open-dense-discrete: The natural numbers are open, dense and discrete
noncomputable example := @TopologyByExample.FranklinRajagopalan.isOpen_dense_isDiscrete_range_nat
assert_standard_axioms TopologyByExample.FranklinRajagopalan.isOpen_dense_isDiscrete_range_nat
-- Result franklin-rajagopalan-space/basic-sets-compact-clopen: The basic sets are compact, open and closed
noncomputable example := @TopologyByExample.FranklinRajagopalan.isCompact_and_isClopen_basic
assert_standard_axioms TopologyByExample.FranklinRajagopalan.isCompact_and_isClopen_basic
-- Result franklin-rajagopalan-space/locally-compact: Locally compact
noncomputable example := @TopologyByExample.FranklinRajagopalan.instLocallyCompactSpace
assert_standard_axioms TopologyByExample.FranklinRajagopalan.instLocallyCompactSpace
-- Result franklin-rajagopalan-space/indices-closed-copy-of-ordinal: The indices form a closed copy of the ordinal
noncomputable example := @TopologyByExample.FranklinRajagopalan.isClosedEmbedding_index
assert_standard_axioms TopologyByExample.FranklinRajagopalan.isClosedEmbedding_index
-- Result franklin-rajagopalan-space/countable-sets-of-indices-compact-closure: Countable sets of indices have compact closure
noncomputable example := @TopologyByExample.FranklinRajagopalan.isCompact_closure_image_index
assert_standard_axioms TopologyByExample.FranklinRajagopalan.isCompact_closure_image_index
-- Result franklin-rajagopalan-space/closed-sets-bounded-indices-compact: Closed sets with bounded indices are compact
noncomputable example := @TopologyByExample.FranklinRajagopalan.isCompact_of_isClosed_of_forall_le
assert_standard_axioms TopologyByExample.FranklinRajagopalan.isCompact_of_isClosed_of_forall_le
-- Result franklin-rajagopalan-space/disjoint-closed-sets-one-bounded: Of two disjoint closed sets, one has bounded indices
noncomputable example := @TopologyByExample.FranklinRajagopalan.exists_forall_le_of_disjoint
assert_standard_axioms TopologyByExample.FranklinRajagopalan.exists_forall_le_of_disjoint
-- Result franklin-rajagopalan-space/successor-indices-discrete: The successor indices form a discrete subspace
noncomputable example := @TopologyByExample.FranklinRajagopalan.discreteTopology_range_index_succ
assert_standard_axioms TopologyByExample.FranklinRajagopalan.discreteTopology_range_index_succ
-- Result franklin-rajagopalan-space/cardinality: Cardinality
noncomputable example := @TopologyByExample.ResidualContinuumCardinalities.franklinRajagopalan_cardinal
assert_standard_axioms TopologyByExample.ResidualContinuumCardinalities.franklinRajagopalan_cardinal
-- Result franklin-rajagopalan-space/complete-normality-bound: If the space is completely normal, then $2^{\mathfrak{t}} \le \mathfrak{c}$
noncomputable example := @TopologyByExample.FranklinRajagopalan.two_pow_towerNumber_le_continuum
assert_standard_axioms TopologyByExample.FranklinRajagopalan.two_pow_towerNumber_le_continuum
-- Result franklin-rajagopalan-space/compact-sets-bounded-indices: Compact sets have bounded indices
noncomputable example := @TopologyByExample.FranklinRajagopalan.exists_forall_le_of_isCompact
assert_standard_axioms TopologyByExample.FranklinRajagopalan.exists_forall_le_of_isCompact
-- Result franklin-rajagopalan-space/coordinates-avoiding-compact-set: Coordinates outside a compact set lie in one basic set
noncomputable example := @TopologyByExample.FranklinRajagopalan.exists_isCompact_forall_exists_mem_basic
assert_standard_axioms TopologyByExample.FranklinRajagopalan.exists_isCompact_forall_exists_mem_basic
-- Condition nonempty of franklin-rajagopalan-space
public theorem cert2875b9a2ab65cb08 : Nonempty TopologyByExample.FranklinRajagopalan :=
    inferInstance
-- Condition nontrivial of franklin-rajagopalan-space
public theorem certb01b0e8369b6690d : Nontrivial TopologyByExample.FranklinRajagopalan :=
    by nontrivial_of_literal TopologyByExample.FranklinRajagopalan.not_compactSpace
-- gruenhage-nyikos-non-zd
noncomputable example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : TopologicalSpace (TopologyByExample.GruenhageNyikosNonZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) := inferInstance
-- gruenhage-nyikos-non-zd: cardinality-at-most-c = true
public theorem certa7c286363ea6be74 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Cardinal.mk (TopologyByExample.GruenhageNyikosNonZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) ≤ Cardinal.continuum :=
    TopologyByExample.GruenhageNyikosNonZd.cardinalityAtMostContinuum
-- gruenhage-nyikos-non-zd: compact = true
public theorem cert32780a51244e5c02 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : CompactSpace (TopologyByExample.GruenhageNyikosNonZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.GruenhageNyikosNonZd.instCompactSpace
-- gruenhage-nyikos-non-zd: completely-normal = true
public theorem cert7b002414551fdbef (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : CompletelyNormalSpace (TopologyByExample.GruenhageNyikosNonZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.GruenhageNyikosNonZd.instCompletelyNormalSpace
-- gruenhage-nyikos-non-zd: connected = false
public theorem certc48cc2552f241d6d (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(PreconnectedSpace (TopologyByExample.GruenhageNyikosNonZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch)) :=
    TopologyByExample.GruenhageNyikosNonZd.not_preconnectedSpace
-- gruenhage-nyikos-non-zd: first-countable = true
public theorem cert449435d3fe0e8c41 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : FirstCountableTopology (TopologyByExample.GruenhageNyikosNonZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.GruenhageNyikosNonZd.instFirstCountableTopology
-- gruenhage-nyikos-non-zd: hereditarily-paracompact = false
public theorem cert4d28b58e32b93547 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.GruenhageNyikosNonZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch)) :=
    TopologyByExample.GruenhageNyikosNonZd.not_hereditarilyParacompactSpace
-- gruenhage-nyikos-non-zd: hereditarily-separable = false
public theorem cert302ec2f387696f22 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.GruenhageNyikosNonZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch)) :=
    TopologyByExample.GruenhageNyikosNonZd.not_hereditarilySeparableSpace
-- gruenhage-nyikos-non-zd: separable = true
public theorem cert96cfa163db25cc99 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : TopologicalSpace.SeparableSpace (TopologyByExample.GruenhageNyikosNonZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.GruenhageNyikosNonZd.instSeparableSpace
-- gruenhage-nyikos-non-zd: t2 = true
public theorem certad4af012d832b030 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : T2Space (TopologyByExample.GruenhageNyikosNonZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.GruenhageNyikosNonZd.instT2Space
-- gruenhage-nyikos-non-zd: zero-dimensional = false
public theorem certbe2a2902ab893c94 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(ZeroDimensionalSpace (TopologyByExample.GruenhageNyikosNonZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch)) :=
    TopologyByExample.GruenhageNyikosNonZd.not_zeroDimensionalSpace
-- Condition nonempty of gruenhage-nyikos-non-zd
public theorem cert2f6018cf71809cf1 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Nonempty (TopologyByExample.GruenhageNyikosNonZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.GruenhageNyikosNonZd.nonempty
-- Condition nontrivial of gruenhage-nyikos-non-zd
public theorem cert6c44f6d7a9f3a3f5 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Nontrivial (TopologyByExample.GruenhageNyikosNonZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.GruenhageNyikosNonZd.nontrivial
-- irrational-coordinate-plane
noncomputable example : TopologicalSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
-- irrational-coordinate-plane: arc-connected = true
public theorem certfad8f4ebf6c4061c : TopologyByExample.ArcConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
    inferInstance
-- irrational-coordinate-plane: cardinality-c = true
public theorem certaa65a64fe175ce26 : Cardinal.mk TopologyByExample.IrrationalCoordinatePlane = Cardinal.continuum :=
    TopologyByExample.IrrationalCoordinatePlane.cardinalityContinuum
-- irrational-coordinate-plane: completely-metrizable = true
public theorem cert98c3df5896b40431 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IrrationalCoordinatePlane :=
    inferInstance
-- irrational-coordinate-plane: contractible = false
public theorem cert5270b6a4ced585fb : ¬(ContractibleSpace TopologyByExample.IrrationalCoordinatePlane) :=
    TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_contractible
-- irrational-coordinate-plane: countable-dimensional = true
public theorem cert5ce7d88c0cd777fc : TopologyByExample.CountableDimensionalSpace TopologyByExample.IrrationalCoordinatePlane :=
    TopologyByExample.PolishSpaces.irrationalCoordinatePlane_countableDimensional
-- irrational-coordinate-plane: embeddable-in-real-line = false
public theorem certb599974952a8ca52 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.IrrationalCoordinatePlane) :=
    TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_embeddableInRealLine
-- irrational-coordinate-plane: fixed-point-property = false
public theorem cert5a6a9db4873c5abd : ¬(TopologyByExample.FixedPointProperty TopologyByExample.IrrationalCoordinatePlane) :=
    TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_fixedPointProperty
-- irrational-coordinate-plane: has-countable-dispersion-set = false
public theorem cert76ac8210ecf6415e : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.IrrationalCoordinatePlane) :=
    TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_hasCountableDispersionSet
-- irrational-coordinate-plane: locally-arc-connected = true
public theorem cert5f42bc2d780ad580 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
    inferInstance
-- irrational-coordinate-plane: nowhere-locally-compact = true
public theorem cert66fd747a4aeb34fe : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane :=
    TopologyByExample.PolishSpaces.irrationalCoordinatePlane_nowhereLocallyCompact
-- irrational-coordinate-plane: rigid = false
public theorem certcc8bdc575ff1419f : ¬(TopologyByExample.RigidSpace TopologyByExample.IrrationalCoordinatePlane) :=
    TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_rigid
-- irrational-coordinate-plane: second-countable = true
public theorem certdbcd233cca634566 : SecondCountableTopology TopologyByExample.IrrationalCoordinatePlane :=
    inferInstance
-- irrational-coordinate-plane: sigma-compact = false
public theorem cert88e9201c685f0427 : ¬(SigmaCompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
    TopologyByExample.IrrationalCoordinatePlane.not_sigmaCompactSpace
-- irrational-coordinate-plane: weakly-locally-compact = false
public theorem cert95d82a4311ccaa16 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
    TopologyByExample.IrrationalCoordinatePlane.not_weaklyLocallyCompactSpace
-- Result irrational-coordinate-plane/compact-interiors: Compact subsets have empty interior
noncomputable example := @TopologyByExample.IrrationalCoordinatePlane.interior_compact_eq_empty
assert_standard_axioms TopologyByExample.IrrationalCoordinatePlane.interior_compact_eq_empty
-- Condition nonempty of irrational-coordinate-plane
public theorem certd31cc29139536b66 : Nonempty TopologyByExample.IrrationalCoordinatePlane :=
    inferInstance
-- Condition nontrivial of irrational-coordinate-plane
public theorem certe5e2613b62204285 : Nontrivial TopologyByExample.IrrationalCoordinatePlane :=
    inferInstance
-- ivanov-zd-square
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.IvanovZdSquare.Space required_pos_diamond) := inferInstance
-- ivanov-zd-square: cardinality-at-most-c = false
public theorem cert19dcd11370c420e8 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.IvanovZdSquare.Space required_pos_diamond) ≤ Cardinal.continuum) :=
    TopologyByExample.IvanovZdSquare.not_cardinalityAtMostContinuum
-- ivanov-zd-square: compact = true
public theorem certad0246350a18e443 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.IvanovZdSquare.Space required_pos_diamond) :=
    TopologyByExample.IvanovZdSquare.compactSpace
-- ivanov-zd-square: completely-normal = false
public theorem cert10d4422a380de95b (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.IvanovZdSquare.Space required_pos_diamond)) :=
    TopologyByExample.IvanovZdSquare.not_completelyNormalSpace
-- ivanov-zd-square: contains-beta-nat = false
public theorem cert01391f02af293f1d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.IvanovZdSquare.Space required_pos_diamond)) :=
    TopologyByExample.IvanovZdSquare.not_containsBetaNat
-- ivanov-zd-square: countable-tightness = true
public theorem certc172a064d3a6dfdd (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.IvanovZdSquare.Space required_pos_diamond) :=
    TopologyByExample.IvanovZdSquare.countablyTightSpace
-- ivanov-zd-square: has-nontrivial-convergent-sequence = false
public theorem certb7760fa299054b04 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.IvanovZdSquare.Space required_pos_diamond)) :=
    TopologyByExample.IvanovZdSquare.not_hasNontrivialConvergentSequence
-- ivanov-zd-square: hereditarily-separable = true
public theorem cert542b6504ce811f79 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.IvanovZdSquare.Space required_pos_diamond) :=
    TopologyByExample.IvanovZdSquare.hereditarilySeparableSpace
-- ivanov-zd-square: separable = true
public theorem certec98217a53533516 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.IvanovZdSquare.Space required_pos_diamond) :=
    TopologyByExample.IvanovZdSquare.separableSpace
-- ivanov-zd-square: t2 = true
public theorem certaf1ff19373655489 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.IvanovZdSquare.Space required_pos_diamond) :=
    TopologyByExample.IvanovZdSquare.t2Space
-- ivanov-zd-square: weight-at-most-c = true
public theorem cert53c292b2f3aff228 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.IvanovZdSquare.Space required_pos_diamond) :=
    TopologyByExample.IvanovZdSquare.weightAtMostContinuum
-- ivanov-zd-square: zero-dimensional = true
public theorem cert2343693f230ee6d4 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.IvanovZdSquare.Space required_pos_diamond) :=
    TopologyByExample.IvanovZdSquare.zeroDimensionalSpace
-- Condition nonempty of ivanov-zd-square
public theorem certb569b1fb57ac51a4 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.IvanovZdSquare.Space required_pos_diamond) :=
    TopologyByExample.IvanovZdSquare.nonempty
-- Condition nontrivial of ivanov-zd-square
public theorem certb335ba9cf2c65e8e (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.IvanovZdSquare.Space required_pos_diamond) :=
    TopologyByExample.IvanovZdSquare.nontrivial
-- klein-bottle-cross-sphere-stick
noncomputable example : TopologicalSpace TopologyByExample.KleinProducts.Sphere.Stick := inferInstance
-- klein-bottle-cross-sphere-stick: abelian-fundamental-group = false
public theorem cert3c592f5b1a1923d3 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.KleinProducts.Sphere.Stick) :=
    TopologyByExample.KleinProducts.Sphere.nonabelian
-- klein-bottle-cross-sphere-stick: aspherical = false
public theorem cert4aa9caaf30dfb5c7 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.KleinProducts.Sphere.Stick) :=
    TopologyByExample.KleinProducts.Sphere.asph
-- klein-bottle-cross-sphere-stick: compact = true
public theorem certd9ac95888e273afe : CompactSpace TopologyByExample.KleinProducts.Sphere.Stick :=
    TopologyByExample.KleinProducts.Sphere.compact
-- klein-bottle-cross-sphere-stick: connected = true
public theorem certc627ad85e2aeed0c : PreconnectedSpace TopologyByExample.KleinProducts.Sphere.Stick :=
    TopologyByExample.KleinProducts.Sphere.connected
-- klein-bottle-cross-sphere-stick: cw-complex = true
public theorem cert539ce6928ec3e8e2 : TopologyByExample.CWComplexSpace TopologyByExample.KleinProducts.Sphere.Stick :=
    TopologyByExample.KleinProducts.Sphere.cw
-- klein-bottle-cross-sphere-stick: euler-characteristic-zero = true
public theorem cert373047a3136115aa : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.KleinProducts.Sphere.Stick :=
    TopologyByExample.KleinProducts.Sphere.stickEuler
-- klein-bottle-cross-sphere-stick: finitely-many-orbits = true
public theorem cert2f93e03a9bdbff9a : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.KleinProducts.Sphere.Stick :=
    TopologyByExample.KleinProducts.Sphere.orbits
-- klein-bottle-cross-sphere-stick: fixed-point-property = false
public theorem certa0d081bfedaedd4f : ¬(TopologyByExample.FixedPointProperty TopologyByExample.KleinProducts.Sphere.Stick) :=
    TopologyByExample.KleinProducts.Sphere.noFpp
-- klein-bottle-cross-sphere-stick: homeomorphism-fixed-point-property = true
public theorem cert11b72a43a852141a : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.KleinProducts.Sphere.Stick :=
    TopologyByExample.KleinProducts.Sphere.hfpp
-- klein-bottle-cross-sphere-stick: homogeneous = false
public theorem certb37b13643d55ffe4 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.KleinProducts.Sphere.Stick) :=
    TopologyByExample.KleinProducts.Sphere.nonhomogeneous
-- klein-bottle-cross-sphere-stick: torsion-free-fundamental-group = true
public theorem cert550411d6bd2eb1a7 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.KleinProducts.Sphere.Stick :=
    TopologyByExample.KleinProducts.Sphere.torsionFree
-- klein-bottle-cross-sphere-stick: torsion-free-homology = false
public theorem certbceeffc713e7f9d3 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.KleinProducts.Sphere.Stick) :=
    TopologyByExample.KleinProducts.Sphere.stickHomology
-- klein-bottle-cross-sphere-stick: trivial-first-homology = false
public theorem certe830606e78e8f63e : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.KleinProducts.Sphere.Stick) :=
    TopologyByExample.KleinProducts.Sphere.stickFirst
-- Condition nonempty of klein-bottle-cross-sphere-stick
public theorem certfd4bb1c11b9ab7fa : Nonempty TopologyByExample.KleinProducts.Sphere.Stick :=
    inferInstance
-- levelled-finite-set-hull-coded-cylinder
noncomputable example : TopologicalSpace TopologyByExample.SatSQ.LevelledHullCodedCylinder := inferInstance
-- levelled-finite-set-hull-coded-cylinder: core-compact = true
public theorem cert6b213caa160e4dd0 : TopologyByExample.CoreCompactSpace TopologyByExample.SatSQ.LevelledHullCodedCylinder :=
    inferInstance
-- levelled-finite-set-hull-coded-cylinder: hyperconnected = false
public theorem cert08997b5924398341 : ¬(PreirreducibleSpace TopologyByExample.SatSQ.LevelledHullCodedCylinder) :=
    TopologyByExample.SatSQ.LevelledHullCodedCylinder.not_preirreducibleSpace
-- levelled-finite-set-hull-coded-cylinder: t0 = true
public theorem cert656e6b289f721cb2 : T0Space TopologyByExample.SatSQ.LevelledHullCodedCylinder :=
    inferInstance
-- levelled-finite-set-hull-coded-cylinder: ultraconnected = true
public theorem certa12a50b101775ae0 : TopologyByExample.UltraconnectedSpace TopologyByExample.SatSQ.LevelledHullCodedCylinder :=
    inferInstance
-- levelled-finite-set-hull-coded-cylinder: weakly-locally-compact = false
public theorem cert471fb3034c5c1929 : ¬(WeaklyLocallyCompactSpace TopologyByExample.SatSQ.LevelledHullCodedCylinder) :=
    TopologyByExample.SatSQ.LevelledHullCodedCylinder.not_weaklyLocallyCompactSpace
-- Condition nonempty of levelled-finite-set-hull-coded-cylinder
public theorem certa5f70ff8cb7e6442 : Nonempty TopologyByExample.SatSQ.LevelledHullCodedCylinder :=
    inferInstance
-- lexicographic-interval-cantor
noncomputable example : TopologicalSpace TopologyByExample.LexicographicIntervalCantor.Space := inferInstance
-- lexicographic-interval-cantor: cardinality-c = true
public theorem certa37027af0f5c3dff : Cardinal.mk TopologyByExample.LexicographicIntervalCantor.Space = Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.lexicographicIntervalCantor_cardinalityContinuum
-- lexicographic-interval-cantor: compact = true
public theorem cert6c60fde79d4a83d0 : CompactSpace TopologyByExample.LexicographicIntervalCantor.Space :=
    TopologyByExample.LexicographicIntervalCantor.compactSpace
-- lexicographic-interval-cantor: connected = false
public theorem certdb2c1cb4b45ea4b0 : ¬(PreconnectedSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
    TopologyByExample.LexicographicIntervalCantor.not_preconnectedSpace
-- lexicographic-interval-cantor: countable-chain-condition = false
public theorem cert5bf142f38476b5f0 : ¬(∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.LexicographicIntervalCantor.not_countableChainCondition
-- lexicographic-interval-cantor: first-countable = true
public theorem cert772d25fdff68d135 : FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space :=
    TopologyByExample.LexicographicIntervalCantor.firstCountableTopology
-- lexicographic-interval-cantor: has-nontrivial-convergent-sequence = true
public theorem cert2887f6f33ffdf90f : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space :=
    TopologyByExample.LexicographicIntervalCantor.hasNontrivialConvergentSequence
-- lexicographic-interval-cantor: linearly-orderable = true
public theorem cert3a3a908d83831b43 : ∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder :=
    TopologyByExample.LexicographicIntervalCantor.linearlyOrderable
-- lexicographic-interval-cantor: scattered = false
public theorem certc88aec919dd0503c : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
    TopologyByExample.LexicographicIntervalCantor.not_scatteredSpace
-- lexicographic-interval-cantor: t2 = true
public theorem cert15f4e749f7a46b39 : T2Space TopologyByExample.LexicographicIntervalCantor.Space :=
    TopologyByExample.LexicographicIntervalCantor.t2Space
-- lexicographic-interval-cantor: weight-at-most-c = true
public theorem cert120613e367ab07f8 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicIntervalCantor.Space :=
    TopologyByExample.LexicographicIntervalCantor.weightAtMostContinuum
-- lexicographic-interval-cantor: zero-dimensional = true
public theorem certb8574480ff041ffc : ZeroDimensionalSpace TopologyByExample.LexicographicIntervalCantor.Space :=
    TopologyByExample.LexicographicIntervalCantor.zeroDimensionalSpace
-- Condition nonempty of lexicographic-interval-cantor
public theorem certa656246ce58d1ddc : Nonempty TopologyByExample.LexicographicIntervalCantor.Space :=
    TopologyByExample.LexicographicIntervalCantor.nonempty
-- Condition nontrivial of lexicographic-interval-cantor
public theorem certa9bf82c06a05bc93 : Nontrivial TopologyByExample.LexicographicIntervalCantor.Space :=
    TopologyByExample.LexicographicIntervalCantor.nontrivial
-- lexicographic-square
noncomputable example : TopologicalSpace TopologyByExample.LexicographicSquare := inferInstance
-- lexicographic-square: cardinality-c = true
public theorem certed9eb1eb434dd405 : Cardinal.mk TopologyByExample.LexicographicSquare = Cardinal.continuum :=
    TopologyByExample.CardinalityBoundCoverage.lexicographicSquare
-- lexicographic-square: complete-linearly-orderable = true
public theorem certca526e197690233d : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare :=
    TopologyByExample.LexicographicSquare.exists_completeLinearOrder_orderTopology
-- lexicographic-square: connected = true
public theorem cert12bbbddb55e056b8 : PreconnectedSpace TopologyByExample.LexicographicSquare :=
    TopologyByExample.LexicographicSquare.instConnectedSpace.toPreconnectedSpace
-- lexicographic-square: countable-chain-condition = false
public theorem cert8a7ef13c91acc135 : ¬(∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.LexicographicSquare.not_countableChainCondition
-- lexicographic-square: cozero-complemented = false
public theorem certb8d3154cea124b6f : ¬(TopologyByExample.CozeroComplementedSpace TopologyByExample.LexicographicSquare) :=
    TopologyByExample.CozeroMore.not_lex_square
-- lexicographic-square: first-countable = true
public theorem cert59e7015ea510598d : FirstCountableTopology TopologyByExample.LexicographicSquare :=
    TopologyByExample.LexicographicSquare.instFirstCountableTopology
-- lexicographic-square: has-countable-dispersion-set = false
public theorem cert5ab618017317c95b : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.LexicographicSquare) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.lexicographicSquare_not_hasCountableDispersionSet
-- lexicographic-square: locally-connected = true
public theorem cert9a552f6d8328054d : LocallyConnectedSpace TopologyByExample.LexicographicSquare :=
    TopologyByExample.LexicographicSquare.instLocallyConnectedSpace
-- lexicographic-square: path-connected = false
public theorem cert5a7d67eca31c3b1e : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicSquare) :=
    TopologyByExample.LexicographicSquare.not_pathPreconnectedSpace
-- lexicographic-square: proximal = false
public theorem cert3f9b5c66a20b5f4f : ¬(TopologyByExample.ProximalSpace TopologyByExample.LexicographicSquare) :=
    TopologyByExample.ProximalSpace.not_lex_square
-- lexicographic-square: totally-path-disconnected = false
public theorem cert998eb2683754d979 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicSquare) :=
    TopologyByExample.LexicographicSquare.not_totallyPathDisconnectedSpace
-- Result lexicographic-square/joined-iff-same-first-coordinate: Paths stay in vertical segments
noncomputable example := @TopologyByExample.LexicographicSquare.joined_iff
assert_standard_axioms TopologyByExample.LexicographicSquare.joined_iff
-- Condition nonempty of lexicographic-square
public theorem certfe4adb9df68396fc : Nonempty TopologyByExample.LexicographicSquare :=
    inferInstance
-- lindelof-uniform-ultrafilter-omega1
noncomputable example : TopologicalSpace TopologyByExample.LindelofUniformUltrafilterOmegaOne := inferInstance
-- lindelof-uniform-ultrafilter-omega1: baire = false
public theorem certd934f2d474648db1 : ¬(BaireSpace TopologyByExample.LindelofUniformUltrafilterOmegaOne) :=
    TopologyByExample.LindelofUniformUltrafilterOmegaOne.not_baireSpace
-- lindelof-uniform-ultrafilter-omega1: biconnected = true
public theorem cert9049c3d7637e4b80 : TopologyByExample.BiconnectedSpace TopologyByExample.LindelofUniformUltrafilterOmegaOne :=
    TopologyByExample.LindelofUniformUltrafilterOmegaOne.biconnectedSpace
-- lindelof-uniform-ultrafilter-omega1: has-countable-dispersion-set = false
public theorem certaeb980ad24250419 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.LindelofUniformUltrafilterOmegaOne) :=
    TopologyByExample.LindelofUniformUltrafilterOmegaOne.not_hasCountableDispersionSet
-- lindelof-uniform-ultrafilter-omega1: has-dispersion-point = false
public theorem certf6e3f6e5d8d01186 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.LindelofUniformUltrafilterOmegaOne) :=
    TopologyByExample.LindelofUniformUltrafilterOmegaOne.not_hasDispersionPoint
-- lindelof-uniform-ultrafilter-omega1: homogeneous = false
public theorem certec23a8362c192deb : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.LindelofUniformUltrafilterOmegaOne) :=
    TopologyByExample.LindelofUniformUltrafilterOmegaOne.not_homogeneousSpace
-- lindelof-uniform-ultrafilter-omega1: lindelof = true
public theorem cert3662c435ca41796f : LindelofSpace TopologyByExample.LindelofUniformUltrafilterOmegaOne :=
    TopologyByExample.LindelofUniformUltrafilterOmegaOne.lindelofSpace
-- lindelof-uniform-ultrafilter-omega1: locally-connected = true
public theorem certd18ae68ae2593375 : LocallyConnectedSpace TopologyByExample.LindelofUniformUltrafilterOmegaOne :=
    TopologyByExample.LindelofUniformUltrafilterOmegaOne.locallyConnectedSpace
-- lindelof-uniform-ultrafilter-omega1: separable = false
public theorem cert5c25273d3bb8fac4 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LindelofUniformUltrafilterOmegaOne) :=
    TopologyByExample.LindelofUniformUltrafilterOmegaOne.not_separableSpace
-- lindelof-uniform-ultrafilter-omega1: sigma-compact = false
public theorem certf115e9bc3a971969 : ¬(SigmaCompactSpace TopologyByExample.LindelofUniformUltrafilterOmegaOne) :=
    TopologyByExample.LindelofUniformUltrafilterOmegaOne.not_sigmaCompactSpace
-- lindelof-uniform-ultrafilter-omega1: t1 = true
public theorem certc8702cf1da783278 : T1Space TopologyByExample.LindelofUniformUltrafilterOmegaOne :=
    TopologyByExample.LindelofUniformUltrafilterOmegaOne.t1Space
-- lindelof-uniform-ultrafilter-omega1: t2 = false
public theorem certf7f079426c4f6467 : ¬(T2Space TopologyByExample.LindelofUniformUltrafilterOmegaOne) :=
    TopologyByExample.LindelofUniformUltrafilterOmegaOne.not_t2Space
-- lindelof-uniform-ultrafilter-omega1: gdelta-points = false
public theorem cert2414e0d1480d59ae : ¬(∀ x : TopologyByExample.LindelofUniformUltrafilterOmegaOne, IsGδ ({x} : Set TopologyByExample.LindelofUniformUltrafilterOmegaOne)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.lindelofUniform_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- lindelof-uniform-ultrafilter-omega1: countable-spread = false
public theorem cert1ee22c76b2d68e42 : ¬(TopologyByExample.CountableSpread TopologyByExample.LindelofUniformUltrafilterOmegaOne) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.lindelofUniform_spread))
-- lindelof-uniform-ultrafilter-omega1: countable-tightness = false
public theorem certbd899f2bb4b84964 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.LindelofUniformUltrafilterOmegaOne) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.lindelofUniform_tightness))
-- lindelof-uniform-ultrafilter-omega1: cardinality-aleph-one = true
public theorem certda627b1f72f4f7d1 : Cardinal.mk TopologyByExample.LindelofUniformUltrafilterOmegaOne = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.lindelofUniform_size
-- lindelof-uniform-ultrafilter-omega1: countable-pi-character = false
public theorem cert73e098e49db953f1 : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.LindelofUniformUltrafilterOmegaOne) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_trans Cardinal.aleph0_lt_aleph_one (lt_of_lt_of_le (Cardinal.aleph_lt_aleph.mpr (show (1 : Ordinal) < 2 by norm_num)) TopologyByExample.Cardinals.Standard.aleph_two_le_uniformCharacter)) TopologyByExample.Cardinals.Standard.lindelofUniform_piCharacter))
-- Condition nonempty of lindelof-uniform-ultrafilter-omega1
public theorem cert49b48a456812c897 : Nonempty TopologyByExample.LindelofUniformUltrafilterOmegaOne :=
    inferInstance
-- Condition nontrivial of lindelof-uniform-ultrafilter-omega1
public theorem certf6d3b66f4fe83386 : Nontrivial TopologyByExample.LindelofUniformUltrafilterOmegaOne :=
    TopologyByExample.LindelofUniformUltrafilterOmegaOne.nontrivial
-- long-lexicographic-product
noncomputable example : TopologicalSpace TopologyByExample.LongLexicographicProduct := inferInstance
-- long-lexicographic-product: biconnected = false
public theorem cert0830a105dd5878ce : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LongLexicographicProduct) :=
    TopologyByExample.LongLexicographicProduct.not_biconnectedSpace
-- long-lexicographic-product: cardinality-c = true
public theorem cert5ed8c7cc8ef627ee : Cardinal.mk TopologyByExample.LongLexicographicProduct = Cardinal.continuum :=
    TopologyByExample.LongLexicographicProduct.cardinality_continuum
-- long-lexicographic-product: completely-regular = true
public theorem certcad567fc61e998a7 : CompletelyRegularSpace TopologyByExample.LongLexicographicProduct :=
    inferInstance
-- long-lexicographic-product: connected = true
public theorem cert30e108f6d71fbba1 : PreconnectedSpace TopologyByExample.LongLexicographicProduct :=
    inferInstance
-- long-lexicographic-product: countable-chain-condition = false
public theorem cert57886099aa7641f2 : ¬(∀ S : Set (Set TopologyByExample.LongLexicographicProduct), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.LongLexicographicProduct.not_countableChainCondition
-- long-lexicographic-product: countable-tightness = false
public theorem certca3e46975c365f75 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.LongLexicographicProduct) :=
    TopologyByExample.TailCleanupMainClosures.longLexicographicProduct_not_countablyTightSpace
-- long-lexicographic-product: first-countable = false
public theorem cert87c59ffb23b81585 : ¬(FirstCountableTopology TopologyByExample.LongLexicographicProduct) :=
    TopologyByExample.LongLexicographicProduct.not_firstCountableTopology
-- long-lexicographic-product: has-countable-dispersion-set = false
public theorem cert09072568419fa07c : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.LongLexicographicProduct) :=
    TopologyByExample.TailCleanupMainClosures.longLexicographicProduct_not_hasCountableDispersionSet
-- long-lexicographic-product: locally-connected = true
public theorem certb7e07ce72106c0b0 : LocallyConnectedSpace TopologyByExample.LongLexicographicProduct :=
    inferInstance
-- long-lexicographic-product: normal = false
public theorem cert5c5a7348c5ed0a03 : ¬(NormalSpace TopologyByExample.LongLexicographicProduct) :=
    TopologyByExample.LongLexicographicProduct.not_normalSpace
-- long-lexicographic-product: omega-bounded = true
public theorem cert44b6a06ec7cec10f : ∀ s : Set TopologyByExample.LongLexicographicProduct, s.Countable → IsCompact (closure s) :=
    TopologyByExample.LongLexicographicProduct.omegaBounded
-- long-lexicographic-product: sequentially-compact = true
public theorem cert73f4a9481558c9d7 : SeqCompactSpace TopologyByExample.LongLexicographicProduct :=
    TopologyByExample.LongLexicographicProduct.instSeqCompactSpace
-- long-lexicographic-product: totally-path-disconnected = true
public theorem cert5c097021d9232558 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongLexicographicProduct :=
    inferInstance
-- long-lexicographic-product: weakly-locally-compact = true
public theorem cert6979161898c9e024 : WeaklyLocallyCompactSpace TopologyByExample.LongLexicographicProduct :=
    TopologyByExample.LongLexicographicProduct.instWeaklyLocallyCompactSpace
-- long-lexicographic-product: countable-pi-character = false
public theorem cert6e49e2284bb1b239 : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.LongLexicographicProduct) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_longLexProduct))
-- Result long-lexicographic-product/conditionally-complete: Bounded sets have least upper bounds
noncomputable example := @TopologyByExample.LongLexicographicRay.exists_isLUB
assert_standard_axioms TopologyByExample.LongLexicographicRay.exists_isLUB
-- Condition nonempty of long-lexicographic-product
public theorem certa18413b6d4c4c8e0 : Nonempty TopologyByExample.LongLexicographicProduct :=
    inferInstance
-- Condition nontrivial of long-lexicographic-product
public theorem cert89f8eacdabbca586 : Nontrivial TopologyByExample.LongLexicographicProduct :=
    inferInstance
-- miller-diamond-sum-attachment
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.S2MillerRefinements.MillerDiamondSum required_pos_diamond) := inferInstance
-- miller-diamond-sum-attachment: biconnected = true
public theorem cert3cc36032a726db9b (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerDiamondSum required_pos_diamond) :=
    TopologyByExample.S2MillerRefinements.MillerDiamondSum.biconnectedSpace required_pos_diamond
-- miller-diamond-sum-attachment: cardinality-c = true
public theorem cert56766a38912ffaec (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.S2MillerRefinements.MillerDiamondSum required_pos_diamond) = Cardinal.continuum :=
    TopologyByExample.MainClosures.millerDiamondSum_cardinal_eq required_pos_diamond
-- miller-diamond-sum-attachment: completely-normal = true
public theorem cert02792a144dbdffea (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.S2MillerRefinements.MillerDiamondSum required_pos_diamond) :=
    TopologyByExample.S2MillerRefinements.MillerDiamondSum.completelyNormalSpace required_pos_diamond
-- miller-diamond-sum-attachment: countably-metacompact = true
public theorem cert809d6fc8b9c3f705 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.S2MillerRefinements.MillerDiamondSum required_pos_diamond) :=
    TopologyByExample.S2MillerRefinements.MillerDiamondSum.countablyMetacompactSpace required_pos_diamond
-- miller-diamond-sum-attachment: first-countable = false
public theorem cert5de94fc9c3019e4b (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.S2MillerRefinements.MillerDiamondSum required_pos_diamond)) :=
    TopologyByExample.MainClosures.millerDiamondSum_not_firstCountableTopology required_pos_diamond
-- miller-diamond-sum-attachment: has-countable-dispersion-set = true
public theorem cert701db4d2617be084 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.S2MillerRefinements.MillerDiamondSum required_pos_diamond) :=
    TopologyByExample.MainClosures.millerDiamondSum_hasCountableDispersionSet required_pos_diamond
-- miller-diamond-sum-attachment: has-dispersion-point = false
public theorem cert9028cb94513e0706 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.S2MillerRefinements.MillerDiamondSum required_pos_diamond)) :=
    TopologyByExample.S2MillerRefinements.MillerDiamondSum.not_hasDispersionPoint required_pos_diamond
-- miller-diamond-sum-attachment: paracompact = false
public theorem cert312ed9e8412b2d15 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ParacompactSpace (TopologyByExample.S2MillerRefinements.MillerDiamondSum required_pos_diamond)) :=
    TopologyByExample.S2MillerRefinements.MillerDiamondSum.not_paracompactSpace required_pos_diamond
-- miller-diamond-sum-attachment: perfectly-normal = false
public theorem cert4c6d43db20b16e76 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.S2MillerRefinements.MillerDiamondSum required_pos_diamond)) :=
    TopologyByExample.S2MillerRefinements.MillerDiamondSum.not_perfectlyNormalSpace required_pos_diamond
-- miller-diamond-sum-attachment: pseudocompact = false
public theorem cert48bc97ef9e2779a9 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.S2MillerRefinements.MillerDiamondSum required_pos_diamond)) :=
    TopologyByExample.MainClosures.millerDiamondSum_not_pseudocompactSpace required_pos_diamond
-- miller-diamond-sum-attachment: separable = true
public theorem certf0cc4fb83b12943c (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.S2MillerRefinements.MillerDiamondSum required_pos_diamond) :=
    TopologyByExample.MainClosures.millerDiamondSum_separableSpace required_pos_diamond
-- miller-diamond-sum-attachment: sequentially-discrete = false
public theorem cert9b8b1d705794a27d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.S2MillerRefinements.MillerDiamondSum required_pos_diamond)) :=
    TopologyByExample.MainClosures.millerDiamondSum_not_sequentiallyDiscreteSpace required_pos_diamond
-- Condition nonempty of miller-diamond-sum-attachment
public theorem cert5c8fe6d5481c90f1 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.S2MillerRefinements.MillerDiamondSum required_pos_diamond) :=
    TopologyByExample.S2MillerRefinements.MillerDiamondSum.nonempty required_pos_diamond
-- Condition nontrivial of miller-diamond-sum-attachment
public theorem certafe0e3243bc7afa7 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.S2MillerRefinements.MillerDiamondSum required_pos_diamond) :=
    TopologyByExample.S2MillerRefinements.MillerDiamondSum.nontrivial required_pos_diamond
-- nat-top-scott
noncomputable example : TopologicalSpace TopologyByExample.NatTopScottSpace := inferInstance
-- nat-top-scott: b-space = true
public theorem certda82f7e077583aa3 : TopologyByExample.BSpace TopologyByExample.NatTopScottSpace :=
    inferInstance
-- nat-top-scott: completely-normal = true
public theorem certacd114a1d946426f : CompletelyNormalSpace TopologyByExample.NatTopScottSpace :=
    TopologyByExample.natTopScottSpace_completelyNormalSpace
-- nat-top-scott: countable = true
public theorem cert759e85144b213427 : Countable TopologyByExample.NatTopScottSpace :=
    inferInstance
-- nat-top-scott: d-space = true
public theorem cert5928d289cd917910 : TopologyByExample.DSpace TopologyByExample.NatTopScottSpace :=
    inferInstance
-- nat-top-scott: finite = false
public theorem cert78da4925e21e72b3 : ¬(Finite TopologyByExample.NatTopScottSpace) :=
    TopologyByExample.NatTopScottSpace.not_finite
-- nat-top-scott: hyperconnected = true
public theorem cert44088695968a5b89 : PreirreducibleSpace TopologyByExample.NatTopScottSpace :=
    TopologyByExample.NatTopScottSpace.preirreducibleSpace
-- nat-top-scott: noetherian = true
public theorem cert4486b433fd9e41ae : TopologicalSpace.NoetherianSpace TopologyByExample.NatTopScottSpace :=
    inferInstance
-- nat-top-scott: scattered = false
public theorem certcccb27ffbda173a2 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.NatTopScottSpace) :=
    TopologyByExample.natTopScottSpace_not_scatteredSpace
-- nat-top-scott: t-d = false
public theorem cert7eced6466197a478 : ¬(TopologyByExample.TDSpace TopologyByExample.NatTopScottSpace) :=
    TopologyByExample.NatTopScottSpace.not_tdSpace
-- nat-top-scott: t0 = true
public theorem cert4bee99a4439a1195 : T0Space TopologyByExample.NatTopScottSpace :=
    inferInstance
-- nat-top-scott: ultraconnected = true
public theorem cert2a6f30e8ffb53c5e : TopologyByExample.UltraconnectedSpace TopologyByExample.NatTopScottSpace :=
    TopologyByExample.NatTopScottSpace.ultraconnectedSpace
-- Condition nonempty of nat-top-scott
public theorem certeaf83c452488b22a : Nonempty TopologyByExample.NatTopScottSpace :=
    inferInstance
-- non-homogeneous-uniform-ultrafilter-omega1
noncomputable example : TopologicalSpace TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne := inferInstance
-- non-homogeneous-uniform-ultrafilter-omega1: baire = false
public theorem cert93ddcf98e022bb8a : ¬(BaireSpace TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne) :=
    TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne.not_baireSpace
-- non-homogeneous-uniform-ultrafilter-omega1: biconnected = true
public theorem cert3ff521214183556a : TopologyByExample.BiconnectedSpace TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne :=
    TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne.biconnectedSpace
-- non-homogeneous-uniform-ultrafilter-omega1: has-countable-dispersion-set = false
public theorem cert309fc0e9d443d563 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne) :=
    TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne.not_hasCountableDispersionSet
-- non-homogeneous-uniform-ultrafilter-omega1: has-dispersion-point = false
public theorem certe2e5a1293e88663b : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne) :=
    TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne.not_hasDispersionPoint
-- non-homogeneous-uniform-ultrafilter-omega1: homogeneous = false
public theorem certf475aa582e7884ba : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne) :=
    TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne.not_homogeneousSpace
-- non-homogeneous-uniform-ultrafilter-omega1: lindelof = false
public theorem certa7dc104cbdc58f47 : ¬(LindelofSpace TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne) :=
    TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne.not_lindelofSpace
-- non-homogeneous-uniform-ultrafilter-omega1: locally-connected = true
public theorem cert40509d4af3e5cb01 : LocallyConnectedSpace TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne :=
    TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne.locallyConnectedSpace
-- non-homogeneous-uniform-ultrafilter-omega1: separable = false
public theorem cert6574e57ee81043d4 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne) :=
    TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne.not_separableSpace
-- non-homogeneous-uniform-ultrafilter-omega1: t1 = true
public theorem cert7e533e95e3e1d580 : T1Space TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne :=
    TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne.t1Space
-- non-homogeneous-uniform-ultrafilter-omega1: t2 = false
public theorem certabee2d22d82b72bd : ¬(T2Space TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne) :=
    TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne.not_t2Space
-- non-homogeneous-uniform-ultrafilter-omega1: countable-extent = false
public theorem cert099dde925c4bf408 : ¬(∀ s : Set TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.nonHomogeneousUniform_extent))
-- non-homogeneous-uniform-ultrafilter-omega1: gdelta-points = false
public theorem certfd8cefe286de7891 : ¬(∀ x : TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne, IsGδ ({x} : Set TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.nonHomogeneousUniform_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- non-homogeneous-uniform-ultrafilter-omega1: countable-spread = false
public theorem certf1dfcf31df20924e : ¬(TopologyByExample.CountableSpread TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.nonHomogeneousUniform_spread))
-- non-homogeneous-uniform-ultrafilter-omega1: countable-tightness = false
public theorem certaff335b3713c41e0 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.nonHomogeneousUniform_tightness))
-- non-homogeneous-uniform-ultrafilter-omega1: cardinality-aleph-one = true
public theorem certe1b5465d1e37a582 : Cardinal.mk TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.nonHomogeneousUniform_size
-- non-homogeneous-uniform-ultrafilter-omega1: countable-pi-character = false
public theorem cert2064c390021705d3 : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_trans Cardinal.aleph0_lt_aleph_one (lt_of_lt_of_le (Cardinal.aleph_lt_aleph.mpr (show (1 : Ordinal) < 2 by norm_num)) TopologyByExample.Cardinals.Standard.aleph_two_le_uniformCharacter)) TopologyByExample.Cardinals.Standard.nonHomogeneousUniform_piCharacter))
-- Condition nonempty of non-homogeneous-uniform-ultrafilter-omega1
public theorem certfeaca1c6d6b966c7 : Nonempty TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne :=
    inferInstance
-- Condition nontrivial of non-homogeneous-uniform-ultrafilter-omega1
public theorem cert4f414cfc96e2b767 : Nontrivial TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne :=
    TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne.nontrivial
-- omega-one-tail-rationals-indiscrete
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailRationalsIndiscrete := inferInstance
-- omega-one-tail-rationals-indiscrete: arc-connected = false
public theorem cert871b7e0211e69f33 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOneTailRationalsIndiscrete) :=
    TopologyByExample.OmegaOneTailRationalsIndiscrete.not_arcConnectedSpace
-- omega-one-tail-rationals-indiscrete: biconnected = false
public theorem cert9ef4bfa47be90380 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailRationalsIndiscrete) :=
    TopologyByExample.OmegaOneTailRationalsIndiscrete.not_biconnectedSpace
-- omega-one-tail-rationals-indiscrete: cardinality-at-most-2-to-c = true
public theorem cert5cbb52cdd6ea605f : Cardinal.mk TopologyByExample.OmegaOneTailRationalsIndiscrete ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.RationalsIndiscrete.card_at_most_2_to_c
-- Case 1 of omega-one-tail-rationals-indiscrete/cardinality-c: ch → cardinality-c = true
public theorem cert87356e83a269a9b5 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OmegaOneTailRationalsIndiscrete = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.RightOrderOmegaOneTailClosures.RationalsIndiscrete.cardinal_aleph_one
-- Case 2 of omega-one-tail-rationals-indiscrete/cardinality-c: ~ch → cardinality-c = false
public theorem certd668860179d829c9 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OmegaOneTailRationalsIndiscrete = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.RightOrderOmegaOneTailClosures.RationalsIndiscrete.cardinal_aleph_one
-- Case 1 of omega-one-tail-rationals-indiscrete/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem certff710a620d0aa10d : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OmegaOneTailRationalsIndiscrete < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.RightOrderOmegaOneTailClosures.RationalsIndiscrete.cardinal_aleph_one
-- Case 2 of omega-one-tail-rationals-indiscrete/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem certb4a0b18b376d7568 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OmegaOneTailRationalsIndiscrete < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.RightOrderOmegaOneTailClosures.RationalsIndiscrete.cardinal_aleph_one
-- omega-one-tail-rationals-indiscrete: coherent = true
public theorem cert7d34e88bbd87e3c6 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailRationalsIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTailClosures.RationalsIndiscrete.coherent
-- omega-one-tail-rationals-indiscrete: compact = false
public theorem certf3e092e076dda274 : ¬(CompactSpace TopologyByExample.OmegaOneTailRationalsIndiscrete) :=
    TopologyByExample.OmegaOneTailRationalsIndiscrete.not_compactSpace
-- omega-one-tail-rationals-indiscrete: completely-normal = true
public theorem cert5169f212ab81d7b3 : CompletelyNormalSpace TopologyByExample.OmegaOneTailRationalsIndiscrete :=
    TopologyByExample.OmegaOneTailRationalsIndiscrete.completelyNormalSpace
-- omega-one-tail-rationals-indiscrete: contractible = true
public theorem certbbb005fdde399938 : ContractibleSpace TopologyByExample.OmegaOneTailRationalsIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-rationals-indiscrete: countably-compact = true
public theorem cert5a78a376033770de : CountablyCompactSpace TopologyByExample.OmegaOneTailRationalsIndiscrete :=
    TopologyByExample.OmegaOneTailRationalsIndiscrete.countablyCompactSpace
-- omega-one-tail-rationals-indiscrete: finitely-many-orbits = false
public theorem certb8949d989e3893fe : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailRationalsIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-rationals-indiscrete: first-countable = true
public theorem cert28e9fa4a6aca2971 : FirstCountableTopology TopologyByExample.OmegaOneTailRationalsIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTailClosures.RationalsIndiscrete.firstCountable
-- omega-one-tail-rationals-indiscrete: h-space = true
public theorem certdd8d9cf9b482f16f : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailRationalsIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-rationals-indiscrete: has-countable-dispersion-set = false
public theorem cert3a0350d61bdb730d : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailRationalsIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-rationals-indiscrete: homeomorphism-fixed-point-property = true
public theorem cert18762238d6105f6f : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailRationalsIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-rationals-indiscrete: locally-compact = false
public theorem cert09e8ed00000ef3d1 : ¬(LocallyCompactSpace TopologyByExample.OmegaOneTailRationalsIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.RationalsIndiscrete.not_locallyCompact
-- omega-one-tail-rationals-indiscrete: locally-connected = false
public theorem certa162c4d84d6d8382 : ¬(LocallyConnectedSpace TopologyByExample.OmegaOneTailRationalsIndiscrete) :=
    TopologyByExample.OmegaOneTailRationalsIndiscrete.not_locallyConnectedSpace
-- omega-one-tail-rationals-indiscrete: locally-relatively-compact = false
public theorem cert223217c19ad574df : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailRationalsIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-rationals-indiscrete: omega-bounded = false
public theorem certe851eadb2bdf9d26 : ¬(∀ s : Set TopologyByExample.OmegaOneTailRationalsIndiscrete, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-rationals-indiscrete: regular = false
public theorem cert1042696474c4fec7 : ¬(RegularSpace TopologyByExample.OmegaOneTailRationalsIndiscrete) :=
    TopologyByExample.OmegaOneTailRationalsIndiscrete.not_regularSpace
-- omega-one-tail-rationals-indiscrete: second-category = false
public theorem cert57c0b71346ba7f2e : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailRationalsIndiscrete)) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.RationalsIndiscrete.not_secondCategory
-- omega-one-tail-rationals-indiscrete: semiregular = false
public theorem certca7656c07b78a27d : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailRationalsIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-rationals-indiscrete: separable = true
public theorem certe680990ebfb12db6 : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailRationalsIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTailClosures.RationalsIndiscrete.separable
-- omega-one-tail-rationals-indiscrete: sequentially-compact = true
public theorem cert03028f7ddf66cd27 : SeqCompactSpace TopologyByExample.OmegaOneTailRationalsIndiscrete :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-rationals-indiscrete: t0 = false
public theorem certd7e0b183f1d25cea : ¬(T0Space TopologyByExample.OmegaOneTailRationalsIndiscrete) :=
    TopologyByExample.OmegaOneTailRationalsIndiscrete.not_t0Space
-- omega-one-tail-rationals-indiscrete: ultraconnected = true
public theorem cert57e15f131c919ee4 : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailRationalsIndiscrete :=
    TopologyByExample.OmegaOneTailRationalsIndiscrete.ultraconnectedSpace
-- omega-one-tail-rationals-indiscrete: weakly-locally-compact = true
public theorem cert6adca72ebe73e973 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailRationalsIndiscrete :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-rationals-indiscrete: cardinality-aleph-one = true
public theorem cert75c856e071166726 : Cardinal.mk TopologyByExample.OmegaOneTailRationalsIndiscrete = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_tail_countable
-- omega-one-tail-rationals-indiscrete: hereditarily-separable = true
public theorem cert1675c7f9d3f0bfb3 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOneTailRationalsIndiscrete :=
    TopologyByExample.Cardinals.hereditaryDensity_countable_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_countable (TopologyByExample.Cardinals.aleph0_le_hereditaryDensity _))
-- Condition nonempty of omega-one-tail-rationals-indiscrete
public theorem cert9c6bc3ced778ddf0 : Nonempty TopologyByExample.OmegaOneTailRationalsIndiscrete :=
    TopologyByExample.OmegaOneTailRationalsIndiscrete.nonempty
-- Condition nontrivial of omega-one-tail-rationals-indiscrete
public theorem cert7b34b20b813b9568 : Nontrivial TopologyByExample.OmegaOneTailRationalsIndiscrete :=
    TopologyByExample.OmegaOneTailRationalsIndiscrete.nontrivial
-- power-nat-scott
noncomputable example : TopologicalSpace TopologyByExample.PowerNatScottSpace := inferInstance
-- power-nat-scott: b-space = true
public theorem certde463a4b20fb5c4f : TopologyByExample.BSpace TopologyByExample.PowerNatScottSpace :=
    inferInstance
-- power-nat-scott: coherent = true
public theorem certd973ad7f6963b17f : TopologyByExample.CoherentSpace TopologyByExample.PowerNatScottSpace :=
    inferInstance
-- power-nat-scott: compact = true
public theorem cert6e5c3a4d0950d75e : CompactSpace TopologyByExample.PowerNatScottSpace :=
    inferInstance
-- power-nat-scott: completely-normal = false
public theorem cert1dd8dfa47ea95e0b : ¬(CompletelyNormalSpace TopologyByExample.PowerNatScottSpace) :=
    TopologyByExample.powerNatScottSpace_not_completelyNormalSpace
-- power-nat-scott: countable = false
public theorem cert0f1390bf2421fbf8 : ¬(Countable TopologyByExample.PowerNatScottSpace) :=
    TopologyByExample.PowerNatScottSpace.not_countable
-- power-nat-scott: d-space = true
public theorem certab6010ede250acc5 : TopologyByExample.DSpace TopologyByExample.PowerNatScottSpace :=
    inferInstance
-- power-nat-scott: fully-t4 = true
public theorem cert2744ad5582fa5958 : TopologyByExample.FullyT4Space TopologyByExample.PowerNatScottSpace :=
    TopologyByExample.powerNatScottSpace_fullyT4Space
-- power-nat-scott: has-countable-dispersion-set = false
public theorem certef920f58bd06c050 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PowerNatScottSpace) :=
    TopologyByExample.powerNatScottSpace_not_hasCountableDispersionSet
-- power-nat-scott: hyperconnected = true
public theorem cert7293186f662ca601 : PreirreducibleSpace TopologyByExample.PowerNatScottSpace :=
    TopologyByExample.PowerNatScottSpace.preirreducibleSpace
-- power-nat-scott: locally-arc-connected = true
public theorem certcb6b3122bea3869a : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.PowerNatScottSpace :=
    TopologyByExample.powerNatScottSpace_locallyArcConnectedSpace
-- power-nat-scott: noetherian = false
public theorem cert7d44636a5da72b04 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.PowerNatScottSpace) :=
    TopologyByExample.PowerNatScottSpace.not_noetherianSpace
-- power-nat-scott: second-countable = true
public theorem cert042eab527ae75b20 : SecondCountableTopology TopologyByExample.PowerNatScottSpace :=
    inferInstance
-- power-nat-scott: t-d = false
public theorem cert04abf55a37936079 : ¬(TopologyByExample.TDSpace TopologyByExample.PowerNatScottSpace) :=
    TopologyByExample.PowerNatScottSpace.not_tdSpace
-- power-nat-scott: t0 = true
public theorem cert72e78846fbaa6705 : T0Space TopologyByExample.PowerNatScottSpace :=
    inferInstance
-- power-nat-scott: ultraconnected = true
public theorem certb9983fcc54d2d094 : TopologyByExample.UltraconnectedSpace TopologyByExample.PowerNatScottSpace :=
    TopologyByExample.PowerNatScottSpace.ultraconnectedSpace
-- Condition nonempty of power-nat-scott
public theorem certa7cb901840fadfb8 : Nonempty TopologyByExample.PowerNatScottSpace :=
    inferInstance
-- rational-intervals-upper-set-space
noncomputable example : TopologicalSpace TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.Interval := inferInstance
-- rational-intervals-upper-set-space: anticompact = false
public theorem certdec6a9bd526182fb : ¬(TopologyByExample.AnticompactSpace TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.Interval) :=
    TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.not_anticompactSpace
-- rational-intervals-upper-set-space: biconnected = false
public theorem cert67eac323fab65e56 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.Interval) :=
    TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.not_biconnectedSpace
-- rational-intervals-upper-set-space: coherent = true
public theorem cert557c7acb55c18f63 : TopologyByExample.CoherentSpace TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.Interval :=
    TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.coherentSpace
-- rational-intervals-upper-set-space: compact-open-homeo-group = true
public theorem certdc011d42ca451d04 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.Interval :=
    TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.compact_open
-- rational-intervals-upper-set-space: countable = true
public theorem cert734dbfea0747bde7 : Countable TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.Interval :=
    TopologyByExample.ExtensionCardinality.rational_intervals
-- rational-intervals-upper-set-space: countably-metacompact = false
public theorem cert2600db611988e8d3 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.Interval) :=
    TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.not_countablyMetacompactSpace
-- rational-intervals-upper-set-space: homogeneous = true
public theorem cert160055f2b8dd7cc6 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.Interval :=
    TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.homogeneous
-- rational-intervals-upper-set-space: hyperconnected = true
public theorem cert74b4a5b0834c9f88 : PreirreducibleSpace TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.Interval :=
    TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.preirreducibleSpace
-- rational-intervals-upper-set-space: limit-point-compact = true
public theorem certf54e41d37dfb62f5 : ∀ s : Set TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.Interval, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.limitPointCompact
-- rational-intervals-upper-set-space: locally-compact = true
public theorem cert229b270b6b7054f9 : LocallyCompactSpace TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.Interval :=
    TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.locallyCompactSpace
-- rational-intervals-upper-set-space: locally-path-connected = true
public theorem cert1f147c1b79edaafe : LocallyPathConnectedSpace TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.Interval :=
    TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.locallyPathConnectedSpace
-- rational-intervals-upper-set-space: normal = false
public theorem certf9912fc262ba937b : ¬(NormalSpace TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.Interval) :=
    TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.not_normalSpace
-- rational-intervals-upper-set-space: second-countable = true
public theorem certb209a1acff0caa5c : SecondCountableTopology TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.Interval :=
    TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.secondCountableTopology
-- rational-intervals-upper-set-space: t0 = true
public theorem cert5369188001fedfbd : T0Space TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.Interval :=
    TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.t0Space
-- rational-intervals-upper-set-space: t1 = false
public theorem cert594551096dc3f945 : ¬(T1Space TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.Interval) :=
    TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.nonT1
-- real-projective-plane-oscillating-wedge
noncomputable example : TopologicalSpace TopologyByExample.Wild.WRP2 := inferInstance
-- real-projective-plane-oscillating-wedge: abelian-fundamental-group = true
public theorem cert31893f6f479de56c : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WRP2 :=
    TopologyByExample.Wild.WRP2.abelian
-- real-projective-plane-oscillating-wedge: compact = true
public theorem cert0881e77ebe51c8d8 : CompactSpace TopologyByExample.Wild.WRP2 :=
    TopologyByExample.Wild.WRP2.compact
-- real-projective-plane-oscillating-wedge: connected = true
public theorem cert11b1959a24302d1f : PreconnectedSpace TopologyByExample.Wild.WRP2 :=
    TopologyByExample.Wild.WRP2.connected
-- real-projective-plane-oscillating-wedge: cw-complex = true
public theorem cert0a2c5bfab91531a7 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WRP2 :=
    TopologyByExample.Wild.WRP2.cw
-- real-projective-plane-oscillating-wedge: finite-fundamental-group = true
public theorem cert4faa6720010187ef : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WRP2 :=
    TopologyByExample.Wild.WRP2.finite
-- real-projective-plane-oscillating-wedge: finitely-many-orbits = false
public theorem cert22097250650f3cf9 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WRP2) :=
    TopologyByExample.Wild.WRP2.orbits
-- real-projective-plane-oscillating-wedge: h-space = false
public theorem cert358a9e18b8364d7c : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WRP2) :=
    TopologyByExample.Wild.WRP2.hspace
-- real-projective-plane-oscillating-wedge: rationally-acyclic = true
public theorem certdb6fc7200ad48e4d : TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WRP2 :=
    TopologyByExample.Wild.WRP2.rat
-- real-projective-plane-oscillating-wedge: simply-connected = false
public theorem cert8a605a11e28b91c3 : ¬(SimplyConnectedSpace TopologyByExample.Wild.WRP2) :=
    TopologyByExample.Wild.WRP2.simply
-- Condition nonempty of real-projective-plane-oscillating-wedge
public theorem cert74e9c9d46fc0294a : Nonempty TopologyByExample.Wild.WRP2 :=
    inferInstance
-- reciprocal-sequence-and-interval
noncomputable example : TopologicalSpace (ℕ ⊕ unitInterval) := inferInstance
-- reciprocal-sequence-and-interval: linearly-orderable = true
public theorem certd2151c0d7bc9cee9 : ∃ o : LinearOrder (ℕ ⊕ unitInterval), @OrderTopology (ℕ ⊕ unitInterval) _ o.toPreorder :=
    TopologyByExample.PolishSpaces.reciprocalSeqAndInterval_linearlyOrderable
-- Result reciprocal-sequence-and-interval/accumulation: Infinite accumulation without condensation
noncomputable example := @TopologyByExample.BookIllustrations.reciprocal_accumulation
assert_standard_axioms TopologyByExample.BookIllustrations.reciprocal_accumulation
-- Result reciprocal-sequence-and-interval/separated-sum: The reciprocal sequence and distant interval form a topological sum
noncomputable example := @TopologyByExample.ReciprocalSubsets.intervalUnionHomeomorph
assert_standard_axioms TopologyByExample.ReciprocalSubsets.intervalUnionHomeomorph
-- refined-rigid-tree
noncomputable example : TopologicalSpace TopologyByExample.RigidTreeRefinement.X := inferInstance
-- refined-rigid-tree: countable = true
public theorem cert5f17224442135513 : Countable TopologyByExample.RigidTreeRefinement.X :=
    TopologyByExample.RigidTreeRefinement.countableX
-- refined-rigid-tree: extremally-disconnected = true
public theorem cert28c2481ba124897f : ExtremallyDisconnected TopologyByExample.RigidTreeRefinement.X :=
    TopologyByExample.RigidTreeRefinement.extremallyDisconnected
-- refined-rigid-tree: has-isolated-point = false
public theorem cert0e3c8141d674ae2a : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidTreeRefinement.X) :=
    TopologyByExample.RigidTreeRefinement.not_hasIsolatedPoint
-- refined-rigid-tree: rigid = true
public theorem certe4a11105345b3a47 : TopologyByExample.RigidSpace TopologyByExample.RigidTreeRefinement.X :=
    TopologyByExample.RigidTreeRefinement.rigid
-- refined-rigid-tree: semiregular = false
public theorem cert0b4df61679135ecc : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RigidTreeRefinement.X) :=
    TopologyByExample.RigidTreeRefinement.not_semiregular
-- refined-rigid-tree: totally-separated = true
public theorem certf26cbf3d92dc7e8b : TotallySeparatedSpace TopologyByExample.RigidTreeRefinement.X :=
    TopologyByExample.RigidTreeRefinement.totallySeparated
-- Condition nonempty of refined-rigid-tree
public theorem cert846ef0a76ceead27 : Nonempty TopologyByExample.RigidTreeRefinement.X :=
    inferInstance
-- Condition nontrivial of refined-rigid-tree
public theorem cert055cbee5430163c9 : Nontrivial TopologyByExample.RigidTreeRefinement.X :=
    inferInstance
-- reverse-nat-extension-omega-one
noncomputable example : TopologicalSpace TopologyByExample.ReverseNatExtensionOmegaOne := inferInstance
-- reverse-nat-extension-omega-one: biconnected = false
public theorem cert6eb4c5852fc57c14 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ReverseNatExtensionOmegaOne) :=
    TopologyByExample.ReverseNatExtensionOmegaOne.not_biconnectedSpace
-- reverse-nat-extension-omega-one: cardinality-at-most-2-to-c = true
public theorem cert5452db0f9ce9c55a : Cardinal.mk TopologyByExample.ReverseNatExtensionOmegaOne ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.MediumCluster6MainClosures.reverseNatExtensionOmegaOne_card_le
-- reverse-nat-extension-omega-one: coherent = true
public theorem cert10261efb18b08549 : TopologyByExample.CoherentSpace TopologyByExample.ReverseNatExtensionOmegaOne :=
    TopologyByExample.MediumCluster6MainClosures.reverseNatExtensionOmegaOne_coherentSpace
-- reverse-nat-extension-omega-one: completely-normal = true
public theorem certb5b5a6c8464c432c : CompletelyNormalSpace TopologyByExample.ReverseNatExtensionOmegaOne :=
    TopologyByExample.ReverseNatExtensionOmegaOne.completelyNormalSpace
-- reverse-nat-extension-omega-one: countable-chain-condition = false
public theorem certba599e22377ceb89 : ¬(∀ S : Set (Set TopologyByExample.ReverseNatExtensionOmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster6MainClosures.reverseNatExtensionOmegaOne_not_ccc
-- reverse-nat-extension-omega-one: countable = false
public theorem cert0aaa6472574a07b4 : ¬(Countable TopologyByExample.ReverseNatExtensionOmegaOne) :=
    TopologyByExample.ExtensionCardinality.reverse_ordinal
-- reverse-nat-extension-omega-one: countably-metacompact = false
public theorem cert31ab4574a333468d : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.ReverseNatExtensionOmegaOne) :=
    TopologyByExample.ReverseNatExtensionOmegaOne.not_countablyMetacompactSpace
-- reverse-nat-extension-omega-one: first-countable = true
public theorem cert7fe91e04cfc4e087 : FirstCountableTopology TopologyByExample.ReverseNatExtensionOmegaOne :=
    TopologyByExample.MediumCluster6MainClosures.reverseNatExtensionOmegaOne_firstCountableTopology
-- reverse-nat-extension-omega-one: has-countable-dispersion-set = true
public theorem certb831f147077cf477 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ReverseNatExtensionOmegaOne :=
    TopologyByExample.MediumCluster6MainClosures.reverseNatExtensionOmegaOne_hasCountableDispersionSet
-- reverse-nat-extension-omega-one: locally-compact = true
public theorem cert6a0f16fa6b08a981 : LocallyCompactSpace TopologyByExample.ReverseNatExtensionOmegaOne :=
    TopologyByExample.MediumCluster6MainClosures.reverseNatExtensionOmegaOne_locallyCompactSpace
-- reverse-nat-extension-omega-one: locally-connected = false
public theorem certd9a1efc8a1041b40 : ¬(LocallyConnectedSpace TopologyByExample.ReverseNatExtensionOmegaOne) :=
    TopologyByExample.ReverseNatExtensionOmegaOne.not_locallyConnectedSpace
-- reverse-nat-extension-omega-one: locally-relatively-compact = false
public theorem certd281efc7bffcb9c5 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.ReverseNatExtensionOmegaOne) :=
    TopologyByExample.MediumCluster6MainClosures.reverseNatExtensionOmegaOne_not_locallyRelativelyCompactSpace
-- reverse-nat-extension-omega-one: scattered = true
public theorem certd3d80f8450bc1801 : TopologyByExample.ScatteredSpace TopologyByExample.ReverseNatExtensionOmegaOne :=
    TopologyByExample.ReverseNatExtensionOmegaOne.scatteredSpace
-- reverse-nat-extension-omega-one: semiregular = false
public theorem cert89ec29a89b251aa0 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.ReverseNatExtensionOmegaOne) :=
    TopologyByExample.MediumCluster6MainClosures.reverseNatExtensionOmegaOne_not_semiregularSpace
-- reverse-nat-extension-omega-one: sigma-compact = true
public theorem cert0c8faaa4205e208b : SigmaCompactSpace TopologyByExample.ReverseNatExtensionOmegaOne :=
    TopologyByExample.MediumCluster6MainClosures.reverseNatExtensionOmegaOne_sigmaCompactSpace
-- reverse-nat-extension-omega-one: sigma-locally-finite-base = false
public theorem cert637405af1b97d218 : ¬(TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ReverseNatExtensionOmegaOne) :=
    TopologyByExample.MediumCluster6MainClosures.reverseNatExtensionOmegaOne_not_sigmaLocallyFiniteBase
-- reverse-nat-extension-omega-one: ultraconnected = true
public theorem certc2879880dba04e0c : TopologyByExample.UltraconnectedSpace TopologyByExample.ReverseNatExtensionOmegaOne :=
    TopologyByExample.ReverseNatExtensionOmegaOne.ultraconnectedSpace
-- reverse-nat-extension-omega-one: cardinality-aleph-one = true
public theorem cert4b334a4d1d04817c : Cardinal.mk TopologyByExample.ReverseNatExtensionOmegaOne = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_reverseNatOrdinal
-- Condition nonempty of reverse-nat-extension-omega-one
public theorem cert6b5ad3d576d30e3f : Nonempty TopologyByExample.ReverseNatExtensionOmegaOne :=
    TopologyByExample.ReverseNatExtensionOmegaOne.nonempty
-- Condition nontrivial of reverse-nat-extension-omega-one
public theorem cert37a364f13ed911ec : Nontrivial TopologyByExample.ReverseNatExtensionOmegaOne :=
    TopologyByExample.ReverseNatExtensionOmegaOne.nontrivial
-- right-order-reals-times-discrete-reals
noncomputable example : TopologicalSpace (Topology.WithUpper ℝ × WithDiscreteTopology ℝ) := inferInstance
-- right-order-reals-times-discrete-reals: hereditarily-collectionwise-normal = true
public theorem certce44a6b7210ac9b4 : TopologyByExample.HereditarilyCollectionwiseNormalSpace (Topology.WithUpper ℝ × WithDiscreteTopology ℝ) :=
    TopologyByExample.RightOrderRealsTimesDiscreteReals.hereditaryCollectionwise
-- right-order-reals-times-discrete-reals: limit-point-compact = true
public theorem cert4c4962591e05136f : ∀ s : Set (Topology.WithUpper ℝ × WithDiscreteTopology ℝ), s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.RightOrderRealsTimesDiscreteReals.limitPointCompact
-- right-order-reals-times-discrete-reals: semilocally-simply-connected = true
public theorem certef225c682cecb821 : TopologyByExample.LocalHomotopy.SemiSimple ((Topology.WithUpper ℝ × WithDiscreteTopology ℝ)) :=
    TopologyByExample.HomotopyMore.rightProduct
-- right-order-reals-times-discrete-reals: strongly-collectionwise-normal = true
public theorem cert261d29320f3450bc : TopologyByExample.StronglyCollectionwiseNormalSpace (Topology.WithUpper ℝ × WithDiscreteTopology ℝ) :=
    TopologyByExample.RightOrderRealsTimesDiscreteReals.stronglyCollectionwise
-- right-order-reals-times-discrete-reals: countable-chain-condition = false
public theorem cert1196ed6178f30751 : ¬(∀ S : Set (Set (Topology.WithUpper ℝ × WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    mt TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.cellularity_upper_discReal))
-- right-order-reals-times-discrete-reals: lindelof = false
public theorem cert867075cb1126302e : ¬(LindelofSpace (Topology.WithUpper ℝ × WithDiscreteTopology ℝ)) :=
    mt TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.lindelofDegree_upper_discReal))
-- rudin-dowker-space
noncomputable example : TopologicalSpace TopologyByExample.RudinDowker.Space := inferInstance
-- rudin-dowker-space: below-measurable = true
public theorem certd21473d68f8b95fe : TopologyByExample.BelowMeasurable TopologyByExample.RudinDowker.Space :=
    TopologyByExample.BelowMeasurable.rudin
-- rudin-dowker-space: cardinality-aleph-one = false
public theorem cert3eda3779e8b2ef64 : ¬(Cardinal.mk TopologyByExample.RudinDowker.Space = Cardinal.aleph 1) :=
    TopologyByExample.CardinalityAlephOne.ne_of_sequences TopologyByExample.RudinDowker.cardinality
-- Case 1 of rudin-dowker-space/cardinality-at-most-2-to-c: power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = true
public theorem certbe063d5b77b3701e : (Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum) → (Cardinal.mk TopologyByExample.RudinDowker.Space ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.RudinDowker.cardinalityAtMostPowerContinuum_of_alephOmega_le
-- Case 2 of rudin-dowker-space/cardinality-at-most-2-to-c: ~power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = false
public theorem cert361c05b482b2778e : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.RudinDowker.Space ≤ 2 ^ Cardinal.continuum)) :=
    TopologyByExample.RudinDowker.not_cardinalityAtMostPowerContinuum_of_not_alephOmega_le
-- Case 1 of rudin-dowker-space/cardinality-c: continuum-at-least-aleph-omega → cardinality-c = true
public theorem certa476495ba389040c : (Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.RudinDowker.Space = Cardinal.continuum) :=
    TopologyByExample.RudinDowker.cardinalityContinuum_of_alephOmega_le
-- Case 2 of rudin-dowker-space/cardinality-c: ~continuum-at-least-aleph-omega → cardinality-c = false
public theorem cert8654a21ddb861baf : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.RudinDowker.Space = Cardinal.continuum)) :=
    TopologyByExample.RudinDowker.not_cardinalityContinuum_of_not_alephOmega_le
-- rudin-dowker-space: cardinality-less-than-c = false
public theorem certa4009c42ed5b54e6 : ¬(Cardinal.mk TopologyByExample.RudinDowker.Space < Cardinal.continuum) :=
    TopologyByExample.RudinDowker.not_cardinality_less_than_continuum
-- rudin-dowker-space: compact-open-homeo-group = false
public theorem cert52c2e1ed2cc888ec : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RudinDowker.Space) :=
    TopologyByExample.RudinDowker.not_compactOpenHomeoGroup
-- rudin-dowker-space: completely-normal = false
public theorem cert6dea6e2fdbd97fd9 : ¬(CompletelyNormalSpace TopologyByExample.RudinDowker.Space) :=
    TopologyByExample.RudinDowker.not_completelyNormalSpace
-- rudin-dowker-space: countable-chain-condition = false
public theorem certfc399f3b3abd697a : ¬(∀ S : Set (Set TopologyByExample.RudinDowker.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.RudinDowker.not_countableChainCondition
-- rudin-dowker-space: countable-tightness = false
public theorem cert893f2bb83aa269ac : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.RudinDowker.Space) :=
    TopologyByExample.RudinDowker.not_countablyTightSpace
-- rudin-dowker-space: countably-paracompact = false
public theorem cert56b100d986722fc1 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinDowker.Space) :=
    TopologyByExample.RudinDowker.not_countablyParacompactSpace
-- rudin-dowker-space: extremally-disconnected = false
public theorem certdc31faff408bacab : ¬(ExtremallyDisconnected TopologyByExample.RudinDowker.Space) :=
    TopologyByExample.RudinDowker.not_extremallyDisconnected
-- rudin-dowker-space: has-isolated-point = true
public theorem cert73aebf207d3d9d93 : TopologyByExample.HasIsolatedPoint TopologyByExample.RudinDowker.Space :=
    inferInstance
-- rudin-dowker-space: normal = true
public theorem certd44246ad024e673d : NormalSpace TopologyByExample.RudinDowker.Space :=
    inferInstance
-- rudin-dowker-space: p-space = true
public theorem cert0c7b0f10a14d9134 : TopologyByExample.PSpace TopologyByExample.RudinDowker.Space :=
    inferInstance
-- rudin-dowker-space: realcompact = false
public theorem cert1ddbb66efcd0db22 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.RudinDowker.Space) :=
    TopologyByExample.RudinRealcompactification.not_realcompactSpace_original
-- rudin-dowker-space: scattered = false
public theorem certf8f39f5e70c86c07 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RudinDowker.Space) :=
    TopologyByExample.RudinDowker.not_scatteredSpace
-- rudin-dowker-space: strongly-collectionwise-normal = true
public theorem cert90993afaab6b28ce : TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.RudinDowker.Space :=
    TopologyByExample.RudinDowker.strongCollectionwise
-- rudin-dowker-space: t2 = true
public theorem cert73395e959fe6c1c5 : T2Space TopologyByExample.RudinDowker.Space :=
    inferInstance
-- Result rudin-dowker-space/cardinal-comparisons: Comparisons with the continuum
noncomputable example := @TopologyByExample.RudinDowker.cardinal_eq_continuum_iff
assert_standard_axioms TopologyByExample.RudinDowker.cardinal_eq_continuum_iff
-- Result rudin-dowker-space/cardinality: Cardinality $\aleph_\omega^{\aleph_0}$
noncomputable example := @TopologyByExample.RudinDowker.cardinality
assert_standard_axioms TopologyByExample.RudinDowker.cardinality
-- Result rudin-dowker-space/closed-tail-obstruction: The decreasing closed-tail obstruction
noncomputable example := @TopologyByExample.RudinDowker.closed_tail_obstruction
assert_standard_axioms TopologyByExample.RudinDowker.closed_tail_obstruction
-- Result rudin-dowker-space/collectionwise-normality: Disjoint neighbourhoods for every discrete family
noncomputable example := @TopologyByExample.RudinDowker.collectionwise_normal
assert_standard_axioms TopologyByExample.RudinDowker.collectionwise_normal
-- Result rudin-dowker-space/cone-separation: Cones avoiding a locally avoidable relation
noncomputable example := @TopologyByExample.RudinDowker.exists_pair_free_cone
assert_standard_axioms TopologyByExample.RudinDowker.exists_pair_free_cone
-- Result rudin-dowker-space/interval-product: The interval product is not normal
noncomputable example := @TopologyByExample.RudinDowker.not_normalSpace_prod_unitInterval
assert_standard_axioms TopologyByExample.RudinDowker.not_normalSpace_prod_unitInterval
-- Result rudin-dowker-space/power-continuum-comparison: Comparison with the power set of the continuum
noncomputable example := @TopologyByExample.RudinDowker.cardinal_le_two_power_continuum_iff
assert_standard_axioms TopologyByExample.RudinDowker.cardinal_le_two_power_continuum_iff
-- Condition nonempty of rudin-dowker-space
public theorem cert777217c06e151a2e : Nonempty TopologyByExample.RudinDowker.Space :=
    inferInstance
-- Condition nontrivial of rudin-dowker-space
public theorem certa42bd11c6a52bd27 : Nontrivial TopologyByExample.RudinDowker.Space :=
    inferInstance
-- scale-dcpo
noncomputable example : TopologicalSpace TopologyByExample.ScaleDcpo := inferInstance
-- scale-dcpo: baire = false
public theorem cert613bbca1815735de : ¬(BaireSpace TopologyByExample.ScaleDcpo) :=
    TopologyByExample.ScaleDcpo.not_baireSpace
-- scale-dcpo: coherent = false
public theorem cert9350ebf539ff3f69 : ¬(TopologyByExample.CoherentSpace TopologyByExample.ScaleDcpo) :=
    TopologyByExample.ScaleDcpo.not_coherentSpace
-- scale-dcpo: compact = false
public theorem certfacc7a69c0b1e28b : ¬(CompactSpace TopologyByExample.ScaleDcpo) :=
    TopologyByExample.ScaleDcpo.not_compactSpace
-- scale-dcpo: core-compact = false
public theorem certd6b5340a5952a5ca : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.ScaleDcpo) :=
    TopologyByExample.ScaleDcpo.not_coreCompactSpace
-- scale-dcpo: countable = false
public theorem cert8b893a2c60732396 : ¬(Countable TopologyByExample.ScaleDcpo) :=
    TopologyByExample.ScaleDcpo.not_countable
-- scale-dcpo: d-space = true
public theorem cert69a2506e20b29155 : TopologyByExample.DSpace TopologyByExample.ScaleDcpo :=
    inferInstance
-- scale-dcpo: has-dispersion-point = false
public theorem certe3a58aac0f3f2cee : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ScaleDcpo) :=
    TopologyByExample.MediumCluster7MainClosures.ScaleDcpo.not_hasDispersionPoint
-- scale-dcpo: hyperconnected = true
public theorem cert42e0b58bb1374361 : PreirreducibleSpace TopologyByExample.ScaleDcpo :=
    inferInstance
-- scale-dcpo: scott = true
public theorem cert41c7ec43983c02ef : TopologyByExample.ScottTopologySpace TopologyByExample.ScaleDcpo :=
    inferInstance
-- scale-dcpo: second-countable = true
public theorem cert33e8b5f079d3d9df : SecondCountableTopology TopologyByExample.ScaleDcpo :=
    inferInstance
-- scale-dcpo: sober = false
public theorem certb9cb0bf4dd46c1e8 : ¬(TopologyByExample.SoberSpace TopologyByExample.ScaleDcpo) :=
    TopologyByExample.ScaleDcpo.not_soberSpace
-- Condition nonempty of scale-dcpo
public theorem certc22e02da3d4c054e : Nonempty TopologyByExample.ScaleDcpo :=
    inferInstance
-- sierpinski-space
noncomputable example : TopologicalSpace Prop := inferInstance
-- sierpinski-space: almost-discrete = true
public theorem cert88ad6806288d7dda : TopologyByExample.AlmostDiscreteSpace Prop :=
    TopologyByExample.sierpinski_almost
-- sierpinski-space: at-least-three-points = false
public theorem cert4671b774833bd905 : ¬(3 ≤ Cardinal.mk Prop) :=
    TopologyByExample.SmallCardinalities.not_three Cardinal.mk_Prop
-- sierpinski-space: completely-normal = true
public theorem certa8010ff7a6b768b2 : CompletelyNormalSpace Prop :=
    inferInstance
-- sierpinski-space: finite = true
public theorem cert9fbdabb154211cac : Finite Prop :=
    inferInstance
-- sierpinski-space: has-dispersion-point = true
public theorem cert12e7f9df1b1a0991 : TopologyByExample.HasDispersionPoint Prop :=
    TopologyByExample.DispersionExamples.sierpinski_dispersion
-- sierpinski-space: hyperconnected = true
public theorem certfbfca44e44d397dc : PreirreducibleSpace Prop :=
    TopologyByExample.Sierpinski.preirreducibleSpace
-- sierpinski-space: locally-path-connected = true
public theorem cert003d87b115ee53f7 : LocallyPathConnectedSpace Prop :=
    TopologyByExample.Sierpinski.locallyPathConnectedSpace
-- sierpinski-space: path-connected = true
public theorem cert81c951d806bd9592 : TopologyByExample.PathPreconnectedSpace Prop :=
    TopologyByExample.Sierpinski.pathPreconnectedSpace
-- sierpinski-space: rigid = true
public theorem cert1d79f936a4e546e0 : TopologyByExample.RigidSpace Prop :=
    TopologyByExample.HomeoGroups.sierpinski_rigid
-- sierpinski-space: t0 = true
public theorem cert38778ee6f4ae64c2 : T0Space Prop :=
    inferInstance
-- sierpinski-space: t1 = false
public theorem cert8d840cc9e41b764b : ¬(T1Space Prop) :=
    TopologyByExample.Sierpinski.not_t1Space
-- sierpinski-space: ultraparacompact = true
public theorem cert92dbaf522943e940 : TopologyByExample.UltraparacompactSpace Prop :=
    TopologyByExample.sierpinski_ultra
-- sierpinski-space: van-douwen-d-space = true
public theorem cert5b9f45176b3441ca : TopologyByExample.VanDouwenDSpace (Prop) :=
    TopologyByExample.ForbiddenTriples.sierpinski_d
-- Result sierpinski-space/classifies-open-sets: Continuous maps to Sierpiński space are open sets
noncomputable example := @continuous_Prop
assert_standard_axioms continuous_Prop
-- Condition nonempty of sierpinski-space
public theorem cert0cf362a3f944b84b : Nonempty Prop :=
    inferInstance
-- Condition nontrivial of sierpinski-space
public theorem certaf4e539792b32480 : Nontrivial Prop :=
    inferInstance
-- sphere-oscillating-wedge
noncomputable example : TopologicalSpace TopologyByExample.Wild.WSphere := inferInstance
-- sphere-oscillating-wedge: compact = true
public theorem cert5cafd78fde0db119 : CompactSpace TopologyByExample.Wild.WSphere :=
    TopologyByExample.Wild.WSphere.compact
-- sphere-oscillating-wedge: connected = true
public theorem cert9bb665635a7ff2e6 : PreconnectedSpace TopologyByExample.Wild.WSphere :=
    TopologyByExample.Wild.WSphere.connected
-- sphere-oscillating-wedge: cw-complex = true
public theorem cert237ee8792aab52f5 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WSphere :=
    TopologyByExample.Wild.WSphere.cw
-- sphere-oscillating-wedge: euler-characteristic-zero = false
public theorem cert5fe12ddd1dfae3db : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WSphere) :=
    TopologyByExample.Wild.WSphere.euler
-- sphere-oscillating-wedge: finitely-many-orbits = false
public theorem cert381c9d47e94377f2 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WSphere) :=
    TopologyByExample.Wild.WSphere.orbits
-- sphere-oscillating-wedge: fixed-point-property = false
public theorem cert4c7de385e25ff034 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WSphere) :=
    TopologyByExample.Wild.WSphere.fpp
-- sphere-oscillating-wedge: h-space = false
public theorem cert242c9653d40f357d : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WSphere) :=
    TopologyByExample.Wild.WSphere.hspace
-- sphere-oscillating-wedge: homeomorphism-fixed-point-property = true
public theorem cert44a2d77bf8a88248 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WSphere :=
    TopologyByExample.Wild.WSphere.hfpp
-- sphere-oscillating-wedge: rationally-acyclic = false
public theorem certa0806d8615a961f5 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WSphere) :=
    TopologyByExample.Wild.WSphere.rat
-- sphere-oscillating-wedge: simply-connected = true
public theorem cert5b842f0585880c33 : SimplyConnectedSpace TopologyByExample.Wild.WSphere :=
    TopologyByExample.Wild.WSphere.simply
-- sphere-oscillating-wedge: torsion-free-homology = true
public theorem certe0667f3df9f1208b : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WSphere :=
    TopologyByExample.Wild.WSphere.hom
-- Condition nonempty of sphere-oscillating-wedge
public theorem certf015041cb3667e55 : Nonempty TopologyByExample.Wild.WSphere :=
    inferInstance
-- split-origin-hewitt-bernstein-tpd
noncomputable example : TopologicalSpace TopologyByExample.SplitOriginHewittBernsteinTPD.Space := inferInstance
-- split-origin-hewitt-bernstein-tpd: cardinality-c = true
public theorem cert6965206a376206dc : Cardinal.mk TopologyByExample.SplitOriginHewittBernsteinTPD.Space = Cardinal.continuum :=
    TopologyByExample.ExtensionCardinality.split
-- split-origin-hewitt-bernstein-tpd: countable-chain-condition = false
public theorem cert6411807374766033 : ¬(∀ S : Set (Set TopologyByExample.SplitOriginHewittBernsteinTPD.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster6MainClosures.splitTPD_not_ccc
-- split-origin-hewitt-bernstein-tpd: countably-metacompact = true
public theorem cert61a5161b40ae1bbd : TopologyByExample.CountablyMetacompactSpace TopologyByExample.SplitOriginHewittBernsteinTPD.Space :=
    TopologyByExample.SplitOriginHewittBernsteinTPD.countablyMetacompactSpace
-- split-origin-hewitt-bernstein-tpd: countably-paracompact = false
public theorem certfaa551760a473693 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.SplitOriginHewittBernsteinTPD.Space) :=
    TopologyByExample.MediumCluster6MainClosures.splitTPD_not_countablyParacompactSpace
-- split-origin-hewitt-bernstein-tpd: frechet-urysohn = false
public theorem cert746c3776945911cd : ¬(FrechetUrysohnSpace TopologyByExample.SplitOriginHewittBernsteinTPD.Space) :=
    TopologyByExample.MediumCluster6MainClosures.splitTPD_not_frechetUrysohnSpace
-- split-origin-hewitt-bernstein-tpd: has-countable-dispersion-set = false
public theorem certf3d52e2482d7924a : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.SplitOriginHewittBernsteinTPD.Space) :=
    TopologyByExample.MediumCluster6MainClosures.splitTPD_not_hasCountableDispersionSet
-- split-origin-hewitt-bernstein-tpd: locally-connected = true
public theorem certe299dcd900f885d0 : LocallyConnectedSpace TopologyByExample.SplitOriginHewittBernsteinTPD.Space :=
    TopologyByExample.SplitOriginHewittBernsteinTPD.locallyConnectedSpace
-- split-origin-hewitt-bernstein-tpd: metacompact = false
public theorem certe74d83aec49a665e : ¬(TopologyByExample.MetacompactSpace TopologyByExample.SplitOriginHewittBernsteinTPD.Space) :=
    TopologyByExample.MediumCluster6MainClosures.splitTPD_not_metacompactSpace
-- split-origin-hewitt-bernstein-tpd: second-category = false
public theorem cert9e7fa10d8c3f932a : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.SplitOriginHewittBernsteinTPD.Space)) :=
    TopologyByExample.MediumCluster6MainClosures.splitTPD_not_secondCategory
-- split-origin-hewitt-bernstein-tpd: semiregular = true
public theorem cert973d1e9986462769 : TopologyByExample.SemiregularSpace TopologyByExample.SplitOriginHewittBernsteinTPD.Space :=
    TopologyByExample.MediumCluster6MainClosures.splitTPD_semiregularSpace
-- split-origin-hewitt-bernstein-tpd: sequential = true
public theorem certdc7ff86ca47abc2f : SequentialSpace TopologyByExample.SplitOriginHewittBernsteinTPD.Space :=
    TopologyByExample.MediumCluster6MainClosures.splitTPD_sequentialSpace
-- split-origin-hewitt-bernstein-tpd: strongly-connected = true
public theorem cert3d20375a3359fe87 : TopologyByExample.StronglyConnectedSpace TopologyByExample.SplitOriginHewittBernsteinTPD.Space :=
    TopologyByExample.SplitOriginHewittBernsteinTPD.stronglyConnectedSpace
-- split-origin-hewitt-bernstein-tpd: t2 = true
public theorem certf886e16004080889 : T2Space TopologyByExample.SplitOriginHewittBernsteinTPD.Space :=
    TopologyByExample.SplitOriginHewittBernsteinTPD.t2Space
-- split-origin-hewitt-bernstein-tpd: totally-path-disconnected = true
public theorem certa5170e159642e922 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SplitOriginHewittBernsteinTPD.Space :=
    TopologyByExample.SplitOriginHewittBernsteinTPD.totallyPathDisconnectedSpace
-- split-origin-hewitt-bernstein-tpd: urysohn = false
public theorem cert1027cec82f7c4342 : ¬(T25Space TopologyByExample.SplitOriginHewittBernsteinTPD.Space) :=
    TopologyByExample.SplitOriginHewittBernsteinTPD.not_urysohnSpace
-- Condition nonempty of split-origin-hewitt-bernstein-tpd
public theorem cert14e7497578f3d377 : Nonempty TopologyByExample.SplitOriginHewittBernsteinTPD.Space :=
    inferInstance
-- Condition nontrivial of split-origin-hewitt-bernstein-tpd
public theorem certb754f5c0d17133bc : Nontrivial TopologyByExample.SplitOriginHewittBernsteinTPD.Space :=
    inferInstance
-- stationary-graph-single-quotient
noncomputable example : TopologicalSpace TopologyByExample.StationaryGraph.SpaceTS := inferInstance
-- stationary-graph-single-quotient: cardinality-c = false
public theorem cert2e26a64338e7a79b : ¬(Cardinal.mk TopologyByExample.StationaryGraph.SpaceTS = Cardinal.continuum) :=
    TopologyByExample.MediumCluster1MainClosures.StationaryGraphClosures.spaceTS_not_card_c
-- stationary-graph-single-quotient: countable-tightness = false
public theorem certa8deb91538a3724a : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.StationaryGraph.SpaceTS) :=
    TopologyByExample.StationaryGraph.SpaceTS.not_countablyTightSpace
-- stationary-graph-single-quotient: countably-metacompact = true
public theorem cert557a88da64d1e2f9 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.StationaryGraph.SpaceTS :=
    inferInstance
-- stationary-graph-single-quotient: normal = true
public theorem certa90a92ee2da8025f : NormalSpace TopologyByExample.StationaryGraph.SpaceTS :=
    inferInstance
-- stationary-graph-single-quotient: perfectly-normal = false
public theorem cert2ddf9c8cae8939c6 : ¬(PerfectlyNormalSpace TopologyByExample.StationaryGraph.SpaceTS) :=
    TopologyByExample.StationaryGraph.SpaceTS.not_perfectlyNormalSpace
-- stationary-graph-single-quotient: scattered = true
public theorem cert0b1dff6aa20fc0ab : TopologyByExample.ScatteredSpace TopologyByExample.StationaryGraph.SpaceTS :=
    inferInstance
-- stationary-graph-single-quotient: t2 = true
public theorem certdbc6d2f2ef9961d2 : T2Space TopologyByExample.StationaryGraph.SpaceTS :=
    inferInstance
-- stationary-graph-single-quotient: totally-separated = true
public theorem cert582435a584e797e0 : TotallySeparatedSpace TopologyByExample.StationaryGraph.SpaceTS :=
    inferInstance
-- stationary-graph-single-quotient: zero-dimensional = false
public theorem certa20cdf75150a9689 : ¬(ZeroDimensionalSpace TopologyByExample.StationaryGraph.SpaceTS) :=
    TopologyByExample.StationaryGraph.SpaceTS.not_zeroDimensionalSpace
-- Condition nonempty of stationary-graph-single-quotient
public theorem cert3b3e68ce3e921352 : Nonempty TopologyByExample.StationaryGraph.SpaceTS :=
    inferInstance
-- Condition nontrivial of stationary-graph-single-quotient
public theorem certcbafd0adbf8772ff : Nontrivial TopologyByExample.StationaryGraph.SpaceTS :=
    inferInstance
-- stone-cech-remainder
noncomputable example : TopologicalSpace TopologyByExample.StoneCechRemainder := inferInstance
-- stone-cech-remainder: cardinality-at-most-2-to-c = true
public theorem cert15d1b19739d7c75f : Cardinal.mk TopologyByExample.StoneCechRemainder ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.StoneCechRemainder.cardinality_le
-- stone-cech-remainder: cardinality-c = false
public theorem certce29a21e137ae1b5 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder = Cardinal.continuum) :=
    TopologyByExample.StoneCechRemainder.not_cardinality_continuum
-- stone-cech-remainder: cardinality-less-than-c = false
public theorem certc318386f1a1378c4 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder < Cardinal.continuum) :=
    TopologyByExample.StoneCechRemainder.not_cardinality_less_than_continuum
-- stone-cech-remainder: compact = true
public theorem cert355dd943496fd48f : CompactSpace TopologyByExample.StoneCechRemainder :=
    inferInstance
-- stone-cech-remainder: completely-normal = false
public theorem cert2605522c04ff34d1 : ¬(CompletelyNormalSpace TopologyByExample.StoneCechRemainder) :=
    TopologyByExample.StoneCechRemainder.not_completelyNormalSpace
-- stone-cech-remainder: countable-chain-condition = false
public theorem certa1362e966b41b2e8 : ¬(∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.StoneCechRemainder.not_countableChainCondition
-- stone-cech-remainder: extremally-disconnected = false
public theorem cert3655aa42e526320a : ¬(ExtremallyDisconnected TopologyByExample.StoneCechRemainder) :=
    TopologyByExample.StoneCechRemainder.not_extremallyDisconnected
-- stone-cech-remainder: f-space = true
public theorem certb35b9abf704ea59e : TopologyByExample.FSpace TopologyByExample.StoneCechRemainder :=
    TopologyByExample.CompactHausdorff.stoneCechRemainder_fSpace
-- stone-cech-remainder: homeomorphism-fixed-point-property = false
public theorem certfc587c1351566113 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.StoneCechRemainder) :=
    TopologyByExample.HomeoGroups.stoneCechRemainder_not_homeomorphismFixedPointProperty
-- stone-cech-remainder: scattered = false
public theorem cert6a1c2544f84851fe : ¬(TopologyByExample.ScatteredSpace TopologyByExample.StoneCechRemainder) :=
    TopologyByExample.StoneCechRemainder.not_scatteredSpace
-- stone-cech-remainder: sequentially-compact = false
public theorem cert328eb49519beefc8 : ¬(SeqCompactSpace TopologyByExample.StoneCechRemainder) :=
    TopologyByExample.StoneCechRemainder.not_seqCompactSpace
-- stone-cech-remainder: sequentially-discrete = true
public theorem cert3dc5a2830346d71e : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechRemainder :=
    inferInstance
-- stone-cech-remainder: t2 = true
public theorem cert63a8c8cccf5767eb : T2Space TopologyByExample.StoneCechRemainder :=
    inferInstance
-- stone-cech-remainder: weight-at-most-c = true
public theorem cert0a6dc299fe7d172f : TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechRemainder :=
    TopologyByExample.CompactHausdorff.stoneCechRemainder_weightAtMostContinuum
-- stone-cech-remainder: zero-dimensional = true
public theorem cert52cee2f8386f081f : ZeroDimensionalSpace TopologyByExample.StoneCechRemainder :=
    inferInstance
-- stone-cech-remainder: countable-tightness = false
public theorem cert7829878ce8434133 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechRemainder) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.remainder_tightness))
-- stone-cech-remainder: countable-pi-character = false
public theorem cert0bcb5afcf18317d5 : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.StoneCechRemainder) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_cofContinuum) TopologyByExample.Cardinals.Standard.remainder_piCharacter))
-- stone-cech-remainder: cardinality-2-to-c = true
public theorem cert4e6f4b99274e4a6b : Cardinal.mk TopologyByExample.StoneCechRemainder = 2 ^ Cardinal.continuum :=
    TopologyByExample.StoneCechRemainder.cardinality
-- Result stone-cech-remainder/cardinality: Cardinality of the remainder
noncomputable example := @TopologyByExample.StoneCechRemainder.cardinality
assert_standard_axioms TopologyByExample.StoneCechRemainder.cardinality
-- Result stone-cech-remainder/clopen-inclusion: Inclusion of basic clopen subsets
noncomputable example := @TopologyByExample.StoneCechRemainder.basic_subset_iff
assert_standard_axioms TopologyByExample.StoneCechRemainder.basic_subset_iff
-- Result stone-cech-remainder/clopen-subsets: Clopen subsets of the remainder
noncomputable example := @TopologyByExample.StoneCechRemainder.exists_basic_eq_of_isClopen
assert_standard_axioms TopologyByExample.StoneCechRemainder.exists_basic_eq_of_isClopen
-- Result stone-cech-remainder/compactification-copy: A closed copy of the compactification
noncomputable example := @TopologyByExample.StoneCechRemainder.isClosedEmbedding_betaEmbedding
assert_standard_axioms TopologyByExample.StoneCechRemainder.isClosedEmbedding_betaEmbedding
-- Condition nonempty of stone-cech-remainder
public theorem cert63957d9e7ec25723 : Nonempty TopologyByExample.StoneCechRemainder :=
    inferInstance
-- two-left-ray-omega-one
noncomputable example : TopologicalSpace (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) := inferInstance
-- two-left-ray-omega-one: cardinality-aleph-one = true
public theorem cert4ef21fe845ff9b08 : Cardinal.mk (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_twoLeftRays
-- Condition nonempty of two-left-ray-omega-one
public theorem certcc6acac7f652f385 : Nonempty (TopologyByExample.LeftRay ⊕ TopologyByExample.LeftRay) :=
    inferInstance
-- van-mill-pol-stationary-factor
noncomputable example : TopologicalSpace (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationary) := inferInstance
-- van-mill-pol-stationary-factor: baire = true
public theorem certf0a36b126c09d07b : BaireSpace (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationary) :=
    TopologyByExample.CoreProductTransfers.vanMillPolStationaryFactor_baire
-- van-mill-pol-stationary-factor: cardinality-c = true
public theorem certac0349890625b0cf : Cardinal.mk (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationary) = Cardinal.continuum :=
    TopologyByExample.NewHelperBaseMainClosures.vanMillPolStationary_cardinality_c
-- van-mill-pol-stationary-factor: completely-metrizable = false
public theorem cert96c68bed2d42ccef : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationary)) :=
    TopologyByExample.NewHelperBaseMainClosures.vanMillPolStationary_not_completelyMetrizable
-- van-mill-pol-stationary-factor: countable-chain-condition = false
public theorem certe0d1abebd4e5c7f5 : ¬(∀ S : Set (Set (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationary)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.NewHelperBaseMainClosures.vanMillPolStationary_not_ccc
-- van-mill-pol-stationary-factor: metrizable = true
public theorem certdfc4881d38caec9b : TopologicalSpace.MetrizableSpace (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationary) :=
    TopologyByExample.NewHelperBaseMainClosures.vanMillPolStationary_metrizable
-- van-mill-pol-stationary-factor: zero-dimensional = true
public theorem certad823e22ac56c0bd : ZeroDimensionalSpace (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationary) :=
    TopologyByExample.NewHelperBaseMainClosures.vanMillPolStationary_zeroDimensional
-- Condition nonempty of van-mill-pol-stationary-factor
public theorem cert3b3b146c22e9e5aa : Nonempty (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationary) :=
    TopologyByExample.CoreProductTransfers.vanMillPolStationaryFactor_nonempty
-- vaughan-space
noncomputable example : TopologicalSpace TopologyByExample.VaughanSpace := inferInstance
-- vaughan-space: cardinality-at-most-2-to-c = true
public theorem certb4e0729983a31cd0 : Cardinal.mk TopologyByExample.VaughanSpace ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OrdinalCardinalities.atMost TopologyByExample.OrdinalCardinalityRemainder.vaughan
-- vaughan-space: cardinality-at-most-c = true
public theorem certb9c094f7a15c06b0 : Cardinal.mk TopologyByExample.VaughanSpace ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.OrdinalCardinalityRemainder.vaughan
-- Case 1 of vaughan-space/cardinality-c: ch → cardinality-c = true
public theorem certbb5a37b2e99cd040 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.VaughanSpace = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalityRemainder.vaughan
-- Case 2 of vaughan-space/cardinality-c: ~ch → cardinality-c = false
public theorem cert46b8b8cc5a1b375f : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.VaughanSpace = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.OrdinalCardinalityRemainder.vaughan
-- Case 1 of vaughan-space/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem cert8e571e3091c61ab4 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.VaughanSpace < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalityRemainder.vaughan
-- Case 2 of vaughan-space/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem cert5b088cfafa0d574e : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.VaughanSpace < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalityRemainder.vaughan
-- vaughan-space: countable-chain-condition = false
public theorem certd0dcc0fcfa5303bf : ¬(∀ S : Set (Set TopologyByExample.VaughanSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.VaughanSpace.not_countableChainCondition
-- vaughan-space: first-countable = true
public theorem cert1ef5b06fa8742d85 : FirstCountableTopology TopologyByExample.VaughanSpace :=
    TopologyByExample.VaughanSpace.instFirstCountableTopology
-- vaughan-space: normal = false
public theorem cert37e2d50fe110c20a : ¬(NormalSpace TopologyByExample.VaughanSpace) :=
    TopologyByExample.VaughanSpace.not_normalSpace
-- vaughan-space: omega-bounded = true
public theorem cert6092f7d278fd92f0 : ∀ s : Set TopologyByExample.VaughanSpace, s.Countable → IsCompact (closure s) :=
    fun _ hs ↦ TopologyByExample.VaughanSpace.isCompact_closure_of_countable hs
-- vaughan-space: scattered = true
public theorem cert37e53c8520926661 : TopologyByExample.ScatteredSpace TopologyByExample.VaughanSpace :=
    TopologyByExample.VaughanSpace.instScatteredSpace
-- vaughan-space: t0 = true
public theorem cert1f540ebcd62b1fe0 : T0Space TopologyByExample.VaughanSpace :=
    TopologyByExample.VaughanSpace.instT0Space
-- vaughan-space: weakly-locally-compact = true
public theorem certe541bac6e0c5e48a : WeaklyLocallyCompactSpace TopologyByExample.VaughanSpace :=
    TopologyByExample.VaughanSpace.instWeaklyLocallyCompactSpace
-- vaughan-space: zero-dimensional = true
public theorem cert3c13a5c6a74949b0 : ZeroDimensionalSpace TopologyByExample.VaughanSpace :=
    TopologyByExample.VaughanSpace.instZeroDimensionalSpace
-- vaughan-space: cardinality-aleph-one = true
public theorem cert118a9102e0d083b3 : Cardinal.mk TopologyByExample.VaughanSpace = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_vaughan
-- Result vaughan-space/colour-locally-constant: The colouring at $l$ is locally constant
noncomputable example := @TopologyByExample.VaughanSpace.exists_colour_eq
assert_standard_axioms TopologyByExample.VaughanSpace.exists_colour_eq
-- Result vaughan-space/neighbourhood-base: The basic neighbourhoods form a neighbourhood base
noncomputable example := @TopologyByExample.VaughanSpace.hasBasis_nhds
assert_standard_axioms TopologyByExample.VaughanSpace.hasBasis_nhds
-- Result vaughan-space/basic-neighbourhoods-clopen: The basic neighbourhoods are open and closed
noncomputable example := @TopologyByExample.VaughanSpace.isClopen_basic
assert_standard_axioms TopologyByExample.VaughanSpace.isClopen_basic
-- Result vaughan-space/initial-parts-compact: The points of rank at most $\alpha$ form a compact set
noncomputable example := @TopologyByExample.VaughanSpace.isCompact_setOf_rank_le
assert_standard_axioms TopologyByExample.VaughanSpace.isCompact_setOf_rank_le
-- Result vaughan-space/h-and-k-closed: The sets $H$ and $K$ are closed
noncomputable example := @TopologyByExample.VaughanSpace.isClosed_setOf_isExtra
assert_standard_axioms TopologyByExample.VaughanSpace.isClosed_setOf_isExtra
-- Result vaughan-space/open-sets-contain-columns: An open set containing $H$ or $K$ contains uncountably many columns from some height on
noncomputable example := @TopologyByExample.VaughanSpace.exists_not_bddAbove_of_isOpen
assert_standard_axioms TopologyByExample.VaughanSpace.exists_not_bddAbove_of_isOpen
-- Result vaughan-space/cardinality: Cardinality
noncomputable example := @TopologyByExample.OrdinalCardinalityRemainder.vaughan
assert_standard_axioms TopologyByExample.OrdinalCardinalityRemainder.vaughan
-- Result vaughan-space/countable-compact-neighbourhoods: Countable compact open neighbourhoods
noncomputable example := @TopologyByExample.VaughanSpace.exists_countable_compact_open_nhds
assert_standard_axioms TopologyByExample.VaughanSpace.exists_countable_compact_open_nhds
-- Condition nonempty of vaughan-space
public theorem cert48710225944186aa : Nonempty TopologyByExample.VaughanSpace :=
    ⟨TopologyByExample.VaughanSpace.pt ⊥ 0⟩

end TopologyByExample.Generated.ContentCheck.Spaces12
