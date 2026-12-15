/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Prelude
public import TopologyByExample.Axioms.Diamond
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Cardinals.Bases
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Cardinals.CountableSpread
public import TopologyByExample.Cardinals.Sizes
public import TopologyByExample.Cardinals.StandardArens
public import TopologyByExample.Cardinals.StandardCountNoetherian
public import TopologyByExample.Cardinals.StandardExamples
public import TopologyByExample.Cardinals.StandardForkPower
public import TopologyByExample.Cardinals.StandardFortissimoExamples
public import TopologyByExample.Cardinals.StandardOrdinalExtra
public import TopologyByExample.Cardinals.StandardOrdinals
public import TopologyByExample.Cardinals.StandardQualitative
public import TopologyByExample.Cardinals.StandardSecondCountable
public import TopologyByExample.Cardinals.StandardStoneCofinite
public import TopologyByExample.Cardinals.StandardStoneHyper
public import TopologyByExample.Cardinals.StandardStoneSplit
public import TopologyByExample.ForbiddenTriples.GamesExamples
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Operators.CoreDuplicateTransfers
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
public import TopologyByExample.Spaces.AlexandroffPlank
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.BaloghSpaces
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CWGraphProducts
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWStar
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CWWildPaired
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CocountableAttachment
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ColumnLimitGrid
public import TopologyByExample.Spaces.ColumnLimitProfile
public import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
public import TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2
public import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedRadius
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DispersionCardinality
public import TopologyByExample.Spaces.DomainFullT4
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.DuncanSpaceHomeomorphisms
public import TopologyByExample.Spaces.Earring
public import TopologyByExample.Spaces.ExtensionCardinality
public import TopologyByExample.Spaces.FanCardinality
public import TopologyByExample.Spaces.ForkPower
public import TopologyByExample.Spaces.FortissimoCardinalities
public import TopologyByExample.Spaces.FortissimoTwoToC
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.GolombSpace
public import TopologyByExample.Spaces.HalfDisc
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.IndiscreteSums
public import TopologyByExample.Spaces.InjectiveMADCompact
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.KhalimskySequenceInterval
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LeftRayOmegaPlusOne
public import TopologyByExample.Spaces.LineWithDoubledRationals
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MengerNonSigmaCompactRealSet
public import TopologyByExample.Spaces.MisraPart01
public import TopologyByExample.Spaces.MisraPart02
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NoetherianMAD
public import TopologyByExample.Spaces.NonHausdorffBiconnectedAndDispersion
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOneDoubledLimits
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OscillatoryGraph
public import TopologyByExample.Spaces.OscillatoryHomeoFixed
public import TopologyByExample.Spaces.PuncturedFedorchuk
public import TopologyByExample.Spaces.RankExtension
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.ReverseNatExtensionBernstein
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidTreeWithApex
public import TopologyByExample.Spaces.RoyLattice
public import TopologyByExample.Spaces.ScatteredOmegaOneInterval
public import TopologyByExample.Spaces.SmallFedorchuk
public import TopologyByExample.Spaces.SplitOriginHewittCorkscrew
public import TopologyByExample.Spaces.StarMetrization
public import TopologyByExample.Spaces.T1NonLocallyConnectedBiconnected
public import TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.TsabanDSpace
public import TopologyByExample.Spaces.UltrafilterCofinite
public import TopologyByExample.Spaces.WheelAdditionalProperties
public import TopologyByExample.Theorems.AlexandroffCountablyMetacompact
public import TopologyByExample.Theorems.AlexandroffMetacompact
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.ArithmeticProgressionBiconnected
public import TopologyByExample.Theorems.BaloghCantorBouquetMainClosures
public import TopologyByExample.Theorems.BlockPermutations
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWPunctures
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CardinalArithmeticCases
public import TopologyByExample.Theorems.CardinalityAlephOne
public import TopologyByExample.Theorems.CardinalityBoundCoverage
public import TopologyByExample.Theorems.CardinalitySpaceCoverage
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactOrbitExamples
public import TopologyByExample.Theorems.CompactParacompactProfiles
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CompletelyNormalCoherent
public import TopologyByExample.Theorems.ConeIntegers
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CoordinateCardinalities
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CoverMorePara
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CozeroMore
public import TopologyByExample.Theorems.CpOmegaOnePlusOne.Metacompact
public import TopologyByExample.Theorems.CpOmegaOnePlusOne.NotLindelof
public import TopologyByExample.Theorems.CpOmegaOnePlusOne.NotRealcompact
public import TopologyByExample.Theorems.CpOmegaOnePlusOne.SigmaMetacompact
public import TopologyByExample.Theorems.CuratedHundredResolutions
public import TopologyByExample.Theorems.CutMore
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.DeletedDiscArcs
public import TopologyByExample.Theorems.DeletedRadiusMetacompact
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.DimensionOrigins
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtension
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionFedorchukMainClosures
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DispersionSetOnlyMainClosures
public import TopologyByExample.Theorems.DomainTheoryMainClosures
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DomainTheorySeedValues
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.DoubledCircleArcs
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.EarringArcs
public import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.EmbeddedArcs
public import TopologyByExample.Theorems.EndomorphismCuts
public import TopologyByExample.Theorems.EndomorphismSeries
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.EuclideanEmbedding
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FamilyMainClosures
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FixedFree
public import TopologyByExample.Theorems.FixedOrders
public import TopologyByExample.Theorems.FixedPlanes
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.GoSpaceAndStronglyParacompact
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HalfDiscArcs
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HereditarilyConnectedDispersion
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomogeneousMore
public import TopologyByExample.Theorems.HomogeneousMoreArithmetic
public import TopologyByExample.Theorems.HomotopyMore
public import TopologyByExample.Theorems.HomotopyMoreCross
public import TopologyByExample.Theorems.HomotopyMoreLocal
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.IsolatedMore
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.Lawrence.PressingDown
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LiphamSeedProfiles
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalMoreCompact
public import TopologyByExample.Theorems.LocalMoreMetric
public import TopologyByExample.Theorems.LocalMoreObstructions
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MediumCluster10MainClosures
public import TopologyByExample.Theorems.MediumCluster2MainClosures
public import TopologyByExample.Theorems.MediumCluster3MainClosures
public import TopologyByExample.Theorems.MediumCluster5MainClosures
public import TopologyByExample.Theorems.MediumCluster6MainClosures
public import TopologyByExample.Theorems.MediumCluster7MainClosures
public import TopologyByExample.Theorems.MediumCluster9MainClosures
public import TopologyByExample.Theorems.MengerIntervals
public import TopologyByExample.Theorems.MengerSquare
public import TopologyByExample.Theorems.MengerTree
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricOrbitCounts
public import TopologyByExample.Theorems.MiscMore
public import TopologyByExample.Theorems.MiscMoreOrder
public import TopologyByExample.Theorems.MiscMoreSub
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.MultipleLimits
public import TopologyByExample.Theorems.MultipleOriginArcs
public import TopologyByExample.Theorems.NetworkValues
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.NoetherianValues
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.OrderMore
public import TopologyByExample.Theorems.OrderMoreUpper
public import TopologyByExample.Theorems.OrderScott
public import TopologyByExample.Theorems.OrderedOrbitCounts
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.OrdinalRayArcs
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.ParaDirected
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.PositiveExtentExamples
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.RealCardinalities
public import TopologyByExample.Theorems.RealRayArcs
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.RegularOpenAlgebra
public import TopologyByExample.Theorems.RightOrderSourceRepresentatives
public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Theorems.RightRayArcs
public import TopologyByExample.Theorems.ScatteredGaps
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
public import TopologyByExample.Theorems.SpecializationPairs
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechConstruction
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.T1BiconnectedBingMainClosures
public import TopologyByExample.Theorems.TailCleanup2MainClosures
public import TopologyByExample.Theorems.TailCleanupMainClosures
public import TopologyByExample.Theorems.TightMore
public import TopologyByExample.Theorems.TriageBatch3Theorems
public import TopologyByExample.Theorems.TriageBatch6Theorems
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.UpperMetacompactness
public import TopologyByExample.Theorems.UpperPlaneMetacompactExamples
public import TopologyByExample.Theorems.WeightBounds
public import TopologyByExample.Theorems.WeightExamples
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets
public meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Machine check of canonical spaces, families, and values (shard 11)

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

namespace TopologyByExample.Generated.ContentCheck.Spaces11

/-! ## Spaces, families, asserted values, results, and side conditions -/

-- fort-spaces: Fort spaces
noncomputable example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] : TopologicalSpace (OnePoint X) := inferInstance
-- Implication in fort-spaces: uncountable implies infinite
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] : Infinite X :=
    inferInstance
-- Family value fort-spaces/almost-discrete: almost-discrete = true when infinite
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_infinite : Infinite X] :
    TopologyByExample.AlmostDiscreteSpace (OnePoint X) :=
    TopologyByExample.FortSpaces.almostDiscreteSpace
-- Family value fort-spaces/alpha-1: alpha-1 = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.Alpha.Space .one (OnePoint X) :=
    TopologyByExample.Alpha.fort
-- Family value fort-spaces/compact: compact = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    CompactSpace (OnePoint X) :=
    inferInstance
-- Family value fort-spaces/corson-compact: corson-compact = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.CorsonCompactSpace (OnePoint X) :=
    TopologyByExample.PointGames.fort
-- Family value fort-spaces/countable: countable = true when countable
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] :
    Countable (OnePoint X) :=
    TopologyByExample.FortSpaces.countable
-- Family value fort-spaces/first-countable: first-countable = true when countable
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] :
    FirstCountableTopology (OnePoint X) :=
    TopologyByExample.FortSpaces.firstCountableTopology
-- Family value fort-spaces/infinite: finite = false when infinite
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_infinite : Infinite X] :
    ¬(Finite (OnePoint X)) :=
    TopologyByExample.FortSpaces.not_finite
-- Family value fort-spaces/nonempty: nonempty = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    Nonempty (OnePoint X) :=
    inferInstance
-- Family value fort-spaces/not-cozero-complemented: cozero-complemented = false when uncountable
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(TopologyByExample.CozeroComplementedSpace (OnePoint X)) :=
    TopologyByExample.CozeroMore.fort
-- Family value fort-spaces/not-first-countable: first-countable = false when uncountable
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(FirstCountableTopology (OnePoint X)) :=
    TopologyByExample.FortSpaces.not_firstCountableTopology
-- Family value fort-spaces/not-locally-orderable: locally-orderable = false when uncountable
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(TopologyByExample.LocallyOrderableSpace (OnePoint X)) :=
    TopologyByExample.LocalOrder.fort
-- Family value fort-spaces/sequentially-compact: sequentially-compact = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    SeqCompactSpace (OnePoint X) :=
    TopologyByExample.FortSpaces.seqCompactSpace
-- Family value fort-spaces/strategically-rothberger: strategically-rothberger = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.CoverGames.Wins .point .one .history (OnePoint X) :=
    TopologyByExample.CoverGames.fort
-- Family value fort-spaces/t2: t2 = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    T2Space (OnePoint X) :=
    TopologyByExample.FortSpaces.t2Space
-- Family value fort-spaces/zero-dimensional: zero-dimensional = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    ZeroDimensionalSpace (OnePoint X) :=
    TopologyByExample.FortSpaces.zeroDimensionalSpace
-- Result fort-spaces/injective-sequences-converge: Injective sequences converge to $\infty$
noncomputable example := @TopologyByExample.FortSpaces.tendsto_infty_of_injective
assert_standard_axioms TopologyByExample.FortSpaces.tendsto_infty_of_injective
-- Result fort-spaces/omega-plus-one: The countably infinite Fort space is the ordinal space $\omega + 1$
noncomputable example := @TopologyByExample.FortSpaces.exists_homeomorph_Iio_omega0_add_one
assert_standard_axioms TopologyByExample.FortSpaces.exists_homeomorph_Iio_omega0_add_one
-- Result fort-spaces/convergent-sequence: The countably infinite Fort space is a convergent sequence with its limit
noncomputable example := @TopologyByExample.FortSpaces.exists_homeomorph_harmonicSet
assert_standard_axioms TopologyByExample.FortSpaces.exists_homeomorph_harmonicSet
-- fortissimo-spaces: Fortissimo spaces
noncomputable example (X : Type u) : TopologicalSpace (TopologyByExample.Fortissimo X) := inferInstance
-- Family value fortissimo-spaces/almost-discrete: almost-discrete = true when uncountable
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.AlmostDiscreteSpace (TopologyByExample.Fortissimo X) :=
    TopologyByExample.Fortissimo.almostDiscreteSpace
-- Family value fortissimo-spaces/anticompact: anticompact = true
example (X : Type u) :
    TopologyByExample.AnticompactSpace (TopologyByExample.Fortissimo X) :=
    TopologyByExample.Fortissimo.anticompactSpace
-- Family value fortissimo-spaces/countable-sets-closed: countable-sets-closed = true
example (X : Type u) :
    TopologyByExample.CountableSetsClosed (TopologyByExample.Fortissimo X) :=
    TopologyByExample.Fortissimo.countableSetsClosed
-- Family value fortissimo-spaces/lindelof: lindelof = true
example (X : Type u) :
    LindelofSpace (TopologyByExample.Fortissimo X) :=
    TopologyByExample.Fortissimo.lindelofSpace
-- Family value fortissimo-spaces/nonempty: nonempty = true
example (X : Type u) :
    Nonempty (TopologyByExample.Fortissimo X) :=
    inferInstance
-- Family value fortissimo-spaces/not-countable-tightness: countable-tightness = false when uncountable
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.Fortissimo X)) :=
    TopologyByExample.FamilyMainClosures.fortissimo_not_countablyTightSpace
-- Family value fortissimo-spaces/not-countable: countable = false when uncountable
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(Countable (TopologyByExample.Fortissimo X)) :=
    TopologyByExample.Fortissimo.not_countable
-- Family value fortissimo-spaces/not-extremally-disconnected: extremally-disconnected = false when uncountable
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(ExtremallyDisconnected (TopologyByExample.Fortissimo X)) :=
    TopologyByExample.Fortissimo.not_extremallyDisconnected
-- Family value fortissimo-spaces/p-space: p-space = true
example (X : Type u) :
    TopologyByExample.PSpace (TopologyByExample.Fortissimo X) :=
    TopologyByExample.Fortissimo.p_space
-- Family value fortissimo-spaces/radial: radial = true
example (X : Type u) :
    TopologyByExample.RadialSpace (TopologyByExample.Fortissimo X) :=
    TopologyByExample.Fortissimo.radial
-- Family value fortissimo-spaces/strategically-rothberger: strategically-rothberger = true
example (X : Type u) :
    TopologyByExample.CoverGames.Wins .point .one .history (TopologyByExample.Fortissimo X) :=
    TopologyByExample.CoverGames.fortissimo
-- Family value fortissimo-spaces/zero-dimensional: zero-dimensional = true
example (X : Type u) :
    ZeroDimensionalSpace (TopologyByExample.Fortissimo X) :=
    TopologyByExample.Fortissimo.zeroDimensionalSpace
-- Result fortissimo-spaces/countable-closed-discrete: Countable sets are closed and discrete
noncomputable example := @TopologyByExample.Fortissimo.isClosed_and_isDiscrete_of_countable
assert_standard_axioms TopologyByExample.Fortissimo.isClosed_and_isDiscrete_of_countable
-- Result fortissimo-spaces/compact-iff-finite: Compact sets are finite
noncomputable example := @TopologyByExample.Fortissimo.isCompact_iff_finite
assert_standard_axioms TopologyByExample.Fortissimo.isCompact_iff_finite
-- Result fortissimo-spaces/convergent-sequences: Convergent sequences are eventually constant
noncomputable example := @TopologyByExample.Fortissimo.tendsto_nhds_iff
assert_standard_axioms TopologyByExample.Fortissimo.tendsto_nhds_iff
-- Result fortissimo-spaces/countable-discrete: Countable sets give the discrete space
noncomputable example := @TopologyByExample.Fortissimo.discreteTopology
assert_standard_axioms TopologyByExample.Fortissimo.discreteTopology
-- right-order-topologies: Right order topologies
noncomputable example (X : Type u) [LinearOrder X] : TopologicalSpace (Topology.WithUpper X) := inferInstance
-- Implication in right-order-topologies: nontrivial implies nonempty
example (X : Type u) [LinearOrder X] [h_nontrivial : Nontrivial X] : Nonempty X :=
    inferInstance
-- Implication in right-order-topologies: countable implies countable-cofinal
example (X : Type u) [LinearOrder X] [h_countable : Countable X] : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, x ≤ y :=
    by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]
-- Implication in right-order-topologies: countable implies countable-coinitial
example (X : Type u) [LinearOrder X] [h_countable : Countable X] : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x :=
    by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]
-- Implication in right-order-topologies: countable implies countable-cofinal-below
example (X : Type u) [LinearOrder X] [h_countable : Countable X] : ∀ x : X, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z :=
    by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]
-- Implication in right-order-topologies: has-bot implies nonempty
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) : Nonempty X :=
    ⟨h_has_bot.choose⟩
-- Implication in right-order-topologies: has-top implies nonempty
example (X : Type u) [LinearOrder X] (h_has_top : ∃ x : X, IsTop x) : Nonempty X :=
    by solve_by_elim only [Nonempty.intro h_has_top.choose, TopologyByExample.RightOrderTopologies.countableBounded_of_isTop h_has_top]
-- Implication in right-order-topologies: has-top implies countable-bounded
example (X : Type u) [LinearOrder X] (h_has_top : ∃ x : X, IsTop x) : ∀ s : Set X, s.Countable → BddAbove s :=
    by solve_by_elim only [Nonempty.intro h_has_top.choose, TopologyByExample.RightOrderTopologies.countableBounded_of_isTop h_has_top]
-- Implication in right-order-topologies: reverse-well-ordered implies countable-cofinal-below
example (X : Type u) [LinearOrder X] [h_reverse_well_ordered : WellFoundedGT X] : ∀ x : X, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z :=
    TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_wellFoundedGT
-- Implication in right-order-topologies: embeds-in-reals implies countable-cofinal
example (X : Type u) [LinearOrder X] (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, x ≤ y :=
    by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]
-- Implication in right-order-topologies: embeds-in-reals implies countable-coinitial
example (X : Type u) [LinearOrder X] (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x :=
    by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]
-- Implication in right-order-topologies: countable-bounded implies nonempty
example (X : Type u) [LinearOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) : Nonempty X :=
    TopologyByExample.RightOrderTopologies.nonempty_of_countable_bddAbove h_countable_bounded
-- Family value right-order-topologies/artinian: artinian = true when reverse-well-ordered
example (X : Type u) [LinearOrder X] [h_reverse_well_ordered : WellFoundedGT X] :
    TopologyByExample.ArtinianSpace (Topology.WithUpper X) :=
    TopologyByExample.RightOrderTopologies.artinian
-- Family value right-order-topologies/coherent: coherent = true
example (X : Type u) [LinearOrder X] :
    TopologyByExample.CoherentSpace (Topology.WithUpper X) :=
    TopologyByExample.FamilyMainClosures.rightOrder_coherentSpace
-- Family value right-order-topologies/compact: compact = true when has-bot
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) :
    CompactSpace (Topology.WithUpper X) :=
    TopologyByExample.RightOrderTopologies.compactSpace h_has_bot
-- Family value right-order-topologies/countable: countable = true when countable
example (X : Type u) [LinearOrder X] [h_countable : Countable X] :
    Countable (Topology.WithUpper X) :=
    TopologyByExample.RightOrderTopologies.countable
-- Family value right-order-topologies/first-countable: first-countable = true when countable-cofinal-below
example (X : Type u) [LinearOrder X] (h_countable_cofinal_below : ∀ x : X, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z) :
    FirstCountableTopology (Topology.WithUpper X) :=
    TopologyByExample.RightOrderTopologies.firstCountableTopology h_countable_cofinal_below
-- Family value right-order-topologies/has-generic-point: has-generic-point = true when has-top
example (X : Type u) [LinearOrder X] (h_has_top : ∃ x : X, IsTop x) :
    TopologyByExample.HasGenericPoint (Topology.WithUpper X) :=
    TopologyByExample.RightOrderTopologies.hasGenericPoint h_has_top
-- Family value right-order-topologies/hereditarily-connected: hereditarily-connected = true
example (X : Type u) [LinearOrder X] :
    TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper X) :=
    TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace
-- Family value right-order-topologies/locally-compact: locally-compact = true
example (X : Type u) [LinearOrder X] :
    LocallyCompactSpace (Topology.WithUpper X) :=
    TopologyByExample.LocalMore.upper
-- Family value right-order-topologies/markov-rothberger: markov-rothberger = true when nonempty, countable-coinitial
example (X : Type u) [LinearOrder X] [h_nonempty : Nonempty X] (h_countable_coinitial : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x) :
    TopologyByExample.CoverGames.Wins .point .one .current (Topology.WithUpper X) :=
    TopologyByExample.CoverGames.upper h_countable_coinitial
-- Family value right-order-topologies/nonempty: nonempty = true when nonempty
example (X : Type u) [LinearOrder X] [h_nonempty : Nonempty X] :
    Nonempty (Topology.WithUpper X) :=
    inferInstance
-- Family value right-order-topologies/not-countably-compact: countably-compact = false when nonempty, no-bot, countable-coinitial
example (X : Type u) [LinearOrder X] [h_nonempty : Nonempty X] [h_no_bot : NoMinOrder X] (h_countable_coinitial : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x) :
    ¬(CountablyCompactSpace (Topology.WithUpper X)) :=
    TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial
-- Family value right-order-topologies/not-countably-metacompact: countably-metacompact = false when nonempty, no-bot, countable-coinitial
example (X : Type u) [LinearOrder X] [h_nonempty : Nonempty X] [h_no_bot : NoMinOrder X] (h_countable_coinitial : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x) :
    ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper X)) :=
    TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial
-- Family value right-order-topologies/not-has-countable-dispersion-set: has-countable-dispersion-set = false when no-top, countable-bounded
example (X : Type u) [LinearOrder X] [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) :
    ¬(TopologyByExample.HasCountableDispersionSet (Topology.WithUpper X)) :=
    TopologyByExample.FamilyMainClosures.rightOrder_not_hasCountableDispersionSet h_countable_bounded
-- Family value right-order-topologies/not-has-generic-point: has-generic-point = false when no-top
example (X : Type u) [LinearOrder X] [h_no_top : NoMaxOrder X] :
    ¬(TopologyByExample.HasGenericPoint (Topology.WithUpper X)) :=
    TopologyByExample.RightOrderTopologies.not_hasGenericPoint
-- Family value right-order-topologies/not-scattered: scattered = false when not-reverse-well-ordered
example (X : Type u) [LinearOrder X] (h_not_reverse_well_ordered : ¬WellFoundedGT X) :
    ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper X)) :=
    TopologyByExample.RightOrderTopologies.not_scatteredSpace h_not_reverse_well_ordered
-- Family value right-order-topologies/not-second-category: second-category = false when no-top, countable-cofinal
example (X : Type u) [LinearOrder X] [h_no_top : NoMaxOrder X] (h_countable_cofinal : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, x ≤ y) :
    ¬(¬ IsMeagre (Set.univ : Set (Topology.WithUpper X))) :=
    TopologyByExample.RightOrderTopologies.not_not_isMeagre_univ h_countable_cofinal
-- Family value right-order-topologies/not-separable: separable = false when no-top, countable-bounded
example (X : Type u) [LinearOrder X] [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) :
    ¬(TopologicalSpace.SeparableSpace (Topology.WithUpper X)) :=
    TopologyByExample.RightOrderTopologies.not_separableSpace h_countable_bounded
-- Family value right-order-topologies/not-subsingleton: subsingleton = false when nontrivial
example (X : Type u) [LinearOrder X] [h_nontrivial : Nontrivial X] :
    ¬(Subsingleton (Topology.WithUpper X)) :=
    TopologyByExample.RightOrderTopologies.not_subsingleton
-- Family value right-order-topologies/scattered: scattered = true when reverse-well-ordered
example (X : Type u) [LinearOrder X] [h_reverse_well_ordered : WellFoundedGT X] :
    TopologyByExample.ScatteredSpace (Topology.WithUpper X) :=
    TopologyByExample.RightOrderTopologies.scatteredSpace
-- Family value right-order-topologies/scott: scott = true
example (X : Type u) [LinearOrder X] :
    TopologyByExample.ScottTopologySpace (Topology.WithUpper X) :=
    TopologyByExample.RightOrderTopologies.scottTopologySpace
-- Family value right-order-topologies/second-category: second-category = true when countable-bounded
example (X : Type u) [LinearOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) :
    ¬ IsMeagre (Set.univ : Set (Topology.WithUpper X)) :=
    TopologyByExample.RightOrderTopologies.not_isMeagre_univ h_countable_bounded
-- Family value right-order-topologies/second-countable: second-countable = true when embeds-in-reals
example (X : Type u) [LinearOrder X] (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    SecondCountableTopology (Topology.WithUpper X) :=
    TopologyByExample.RightOrderTopologies.secondCountableTopology h_embeds_in_reals
-- Family value right-order-topologies/t0: t0 = true
example (X : Type u) [LinearOrder X] :
    T0Space (Topology.WithUpper X) :=
    inferInstance
-- Family value right-order-topologies/weakly-locally-compact: weakly-locally-compact = true
example (X : Type u) [LinearOrder X] :
    WeaklyLocallyCompactSpace (Topology.WithUpper X) :=
    TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace
-- Result right-order-topologies/open-sets-chain: The open sets form a chain
noncomputable example := @Topology.IsUpper.isChain_isOpen
assert_standard_axioms Topology.IsUpper.isChain_isOpen
-- Result right-order-topologies/open-upper-sets: Which upper sets are open
noncomputable example := @Topology.IsUpper.isOpen_iff_of_isUpperSet
assert_standard_axioms Topology.IsUpper.isOpen_iff_of_isUpperSet
-- Result right-order-topologies/closure-of-point: The closure of a point $x$ is $\{y : y \le x\}$
noncomputable example := @Topology.IsUpper.specializes_iff
assert_standard_axioms Topology.IsUpper.specializes_iff
-- Result right-order-topologies/open-sets-meet: Any two nonempty open sets meet
noncomputable example := @Topology.IsUpper.inter_nonempty_of_isOpen
assert_standard_axioms Topology.IsUpper.inter_nonempty_of_isOpen
-- Result right-order-topologies/maps-to-hausdorff-constant: Continuous maps into Hausdorff spaces are constant
noncomputable example := @Topology.IsUpper.eq_of_continuous
assert_standard_axioms Topology.IsUpper.eq_of_continuous
-- Result right-order-topologies/closed-rays-compact: Closed rays are compact
noncomputable example := @Topology.IsUpper.isCompact_Ici
assert_standard_axioms Topology.IsUpper.isCompact_Ici
-- Result right-order-topologies/compact-iff: Compact if and only if empty or with a least element
noncomputable example := @Topology.IsUpper.compactSpace_iff
assert_standard_axioms Topology.IsUpper.compactSpace_iff
-- Result right-order-topologies/countably-compact-iff: When the space is countably compact
noncomputable example := @Topology.IsUpper.countablyCompactSpace_iff
assert_standard_axioms Topology.IsUpper.countablyCompactSpace_iff
-- Result right-order-topologies/lindelof-iff: Lindelöf if and only if there is a countable coinitial subset
noncomputable example := @Topology.IsUpper.lindelofSpace_iff
assert_standard_axioms Topology.IsUpper.lindelofSpace_iff
-- Result right-order-topologies/first-countable-iff: When the space is first countable
noncomputable example := @Topology.IsUpper.firstCountableTopology_iff
assert_standard_axioms Topology.IsUpper.firstCountableTopology_iff
-- Result right-order-topologies/separable-iff: Separable if and only if there is a countable cofinal subset
noncomputable example := @Topology.IsUpper.separableSpace_iff
assert_standard_axioms Topology.IsUpper.separableSpace_iff
-- Result right-order-topologies/second-category-iff: Of second category if and only if countable sets are bounded
noncomputable example := @Topology.IsUpper.not_isMeagre_univ_iff
assert_standard_axioms Topology.IsUpper.not_isMeagre_univ_iff
-- Result right-order-topologies/scattered-iff: Scattered if and only if every nonempty subset has a greatest element
noncomputable example := @Topology.IsUpper.scatteredSpace_iff
assert_standard_axioms Topology.IsUpper.scatteredSpace_iff
-- alexandroff-duplicate-odd-even
noncomputable example : TopologicalSpace (TopologyByExample.AlexandroffDuplicate (ℕ × WithTopology Bool ⊤)) := inferInstance
-- Condition nonempty of alexandroff-duplicate-odd-even
public theorem cert5ef6707fb6e9e3ca : Nonempty (TopologyByExample.AlexandroffDuplicate (ℕ × WithTopology Bool ⊤)) :=
    TopologyByExample.AlexandroffDuplicate.nonempty
-- Condition nontrivial of alexandroff-duplicate-odd-even
public theorem cert4d70e54ad1bed9f0 : Nontrivial (TopologyByExample.AlexandroffDuplicate (ℕ × WithTopology Bool ⊤)) :=
    TopologyByExample.AlexandroffDuplicate.nontrivial
-- alexandroff-plank
noncomputable example : TopologicalSpace TopologyByExample.AlexandroffPlank := inferInstance
-- alexandroff-plank: baire = true
public theorem cert6cb98fad51b23b64 : BaireSpace TopologyByExample.AlexandroffPlank :=
    TopologyByExample.AlexandroffPlank.baireSpace
-- alexandroff-plank: cardinality-c = true
public theorem cert5434a2c71e2825d0 : Cardinal.mk TopologyByExample.AlexandroffPlank = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.alexandroffPlank
-- alexandroff-plank: connected = false
public theorem certf61f28dce451525a : ¬(PreconnectedSpace TopologyByExample.AlexandroffPlank) :=
    TopologyByExample.AlexandroffPlank.not_preconnectedSpace
-- alexandroff-plank: countable-chain-condition = false
public theorem cert562f66aae19ae74f : ¬(∀ S : Set (Set TopologyByExample.AlexandroffPlank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.AlexandroffPlank.not_countableChainCondition
-- alexandroff-plank: countable-extent = true
public theorem cert7cac853f6a083eeb : ∀ s : Set TopologyByExample.AlexandroffPlank, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.AlexandroffPlank.countableExtent
-- alexandroff-plank: countable-tightness = false
public theorem cert2cbe4f61d3b77dcb : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffPlank) :=
    TopologyByExample.TailCleanupMainClosures.alexandroffPlank_not_countablyTightSpace
-- alexandroff-plank: countably-metacompact = true
public theorem certfa2cba139f01745a : TopologyByExample.CountablyMetacompactSpace TopologyByExample.AlexandroffPlank :=
    TopologyByExample.AlexandroffPlank.countablyMetacompactSpace
-- alexandroff-plank: countably-paracompact = false
public theorem certbaba08811fd0eb97 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.AlexandroffPlank) :=
    TopologyByExample.AlexandroffPlank.not_countablyParacompactSpace
-- alexandroff-plank: first-countable = false
public theorem certefec717ea59b7bdd : ¬(FirstCountableTopology TopologyByExample.AlexandroffPlank) :=
    TopologyByExample.AlexandroffPlank.not_firstCountableTopology
-- alexandroff-plank: functionally-hausdorff = true
public theorem certa65e7cd4da7edb72 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.AlexandroffPlank :=
    TopologyByExample.AlexandroffPlank.functionallyHausdorffSpace
-- alexandroff-plank: has-countable-dispersion-set = false
public theorem certaf5b2fdb2b86b8ad : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.AlexandroffPlank) :=
    TopologyByExample.TailCleanupMainClosures.alexandroffPlank_not_hasCountableDispersionSet
-- alexandroff-plank: lindelof = false
public theorem certbc05f2caa6018722 : ¬(LindelofSpace TopologyByExample.AlexandroffPlank) :=
    TopologyByExample.AlexandroffPlank.not_lindelofSpace
-- alexandroff-plank: locally-connected = false
public theorem cert77ba1e71715d1be3 : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffPlank) :=
    TopologyByExample.AlexandroffPlank.not_locallyConnectedSpace
-- alexandroff-plank: metacompact = false
public theorem cert8fd75ebe02396be7 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.AlexandroffPlank) :=
    TopologyByExample.AlexandroffPlank.not_metacompactSpace
-- alexandroff-plank: pseudocompact = true
public theorem cert0ba491bfc8491664 : TopologyByExample.PseudocompactSpace TopologyByExample.AlexandroffPlank :=
    TopologyByExample.AlexandroffPlank.pseudocompactSpace
-- alexandroff-plank: regular = false
public theorem cert6d8cfae21b0f504e : ¬(RegularSpace TopologyByExample.AlexandroffPlank) :=
    TopologyByExample.AlexandroffPlank.not_regularSpace
-- alexandroff-plank: semilocally-simply-connected = true
public theorem cert45c3ae7c033a37d2 : TopologyByExample.LocalHomotopy.SemiSimple (TopologyByExample.AlexandroffPlank) :=
    TopologyByExample.HomotopyMore.plank
-- alexandroff-plank: semiregular = true
public theorem certed47109a0627412c : TopologyByExample.SemiregularSpace TopologyByExample.AlexandroffPlank :=
    TopologyByExample.AlexandroffPlank.semiregularSpace
-- alexandroff-plank: totally-path-disconnected = false
public theorem cert201682d6ff8f9211 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.AlexandroffPlank) :=
    TopologyByExample.AlexandroffPlank.not_totallyPathDisconnectedSpace
-- alexandroff-plank: weight-at-most-c = true
public theorem certa9d6ed3782c0a3b9 : TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffPlank :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_alexandroffPlank.trans Cardinal.aleph_one_le_continuum)
-- alexandroff-plank: countable-pi-character = false
public theorem certc859df9521ac4d25 : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.AlexandroffPlank) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_alexandroffPlank))
-- alexandroff-plank: gdelta-points = false
public theorem certaf6fd88bfc37c980 : ¬(∀ x : TopologyByExample.AlexandroffPlank, IsGδ ({x} : Set TopologyByExample.AlexandroffPlank)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.pseudocharacter_alexandroffPlank)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- Result alexandroff-plank/not-separated: The corner cannot be separated from the bottom edge
noncomputable example := @TopologyByExample.AlexandroffPlank.not_separated
assert_standard_axioms TopologyByExample.AlexandroffPlank.not_separated
-- Result alexandroff-plank/pseudocompact-not-countably-compact: Pseudocompact but not countably compact
noncomputable example := @TopologyByExample.AlexandroffPlank.pseudocompactSpace_and_not_countablyCompactSpace
assert_standard_axioms TopologyByExample.AlexandroffPlank.pseudocompactSpace_and_not_countablyCompactSpace
-- Condition nonempty of alexandroff-plank
public theorem cert01a13650071f36b6 : Nonempty TopologyByExample.AlexandroffPlank :=
    inferInstance
-- arens-fort-space
noncomputable example : TopologicalSpace TopologyByExample.ArensFort := inferInstance
-- arens-fort-space: almost-discrete = true
public theorem certa6b02a4652266ed1 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.ArensFort :=
    TopologyByExample.HomeoGroups.arensFort_almostDiscrete
-- arens-fort-space: anticompact = true
public theorem cert7ffc386865eaf475 : TopologyByExample.AnticompactSpace TopologyByExample.ArensFort :=
    ⟨fun _ h ↦ TopologyByExample.ArensFort.finite_of_isCompact h⟩
-- arens-fort-space: countable = true
public theorem cert8f2e2a051f3acc88 : Countable TopologyByExample.ArensFort :=
    inferInstance
-- arens-fort-space: extremally-disconnected = false
public theorem cert73df52e334058bfb : ¬(ExtremallyDisconnected TopologyByExample.ArensFort) :=
    TopologyByExample.ArensFort.not_extremallyDisconnected
-- arens-fort-space: regular = true
public theorem certca3e7d98899c60d9 : RegularSpace TopologyByExample.ArensFort :=
    TopologyByExample.ArensFort.instRegularSpace
-- arens-fort-space: scattered = true
public theorem cert954662bb63ee54ce : TopologyByExample.ScatteredSpace TopologyByExample.ArensFort :=
    TopologyByExample.ArensFort.scatteredSpace
-- arens-fort-space: sequential = false
public theorem cert1021fdc28fdacc2f : ¬(SequentialSpace TopologyByExample.ArensFort) :=
    TopologyByExample.ArensFort.not_sequentialSpace
-- arens-fort-space: t2 = true
public theorem certd89ea91607a92a31 : T2Space TopologyByExample.ArensFort :=
    TopologyByExample.ArensFort.instT2Space
-- arens-fort-space: first-countable = false
public theorem cert687a65b9ec7d71f4 : ¬(FirstCountableTopology TopologyByExample.ArensFort) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_dominating) TopologyByExample.Cardinals.Standard.arensFort_character.ge))
-- Result arens-fort-space/sets-containing-p-closed: Every set containing $p$ is closed
noncomputable example := @TopologyByExample.ArensFort.isClosed_of_basePoint_mem
assert_standard_axioms TopologyByExample.ArensFort.isClosed_of_basePoint_mem
-- Result arens-fort-space/no-sequence-converges-to-p: No sequence of other points converges to $p$
noncomputable example := @TopologyByExample.ArensFort.not_tendsto_basePoint
assert_standard_axioms TopologyByExample.ArensFort.not_tendsto_basePoint
-- Result arens-fort-space/normal: The space is normal
noncomputable example := @TopologyByExample.ArensFort.instNormalSpace
assert_standard_axioms TopologyByExample.ArensFort.instNormalSpace
-- Condition nonempty of arens-fort-space
public theorem cert04c401b1722516d2 : Nonempty TopologyByExample.ArensFort :=
    inferInstance
-- balogh-bernstein-space
noncomputable example : TopologicalSpace TopologyByExample.Balogh.Bernstein := inferInstance
-- balogh-bernstein-space: cardinality-c = true
public theorem certc931d690a344ad84 : Cardinal.mk TopologyByExample.Balogh.Bernstein = Cardinal.continuum :=
    TopologyByExample.MainClosures.baloghBernstein_cardinal_eq
-- balogh-bernstein-space: completely-normal = true
public theorem cert4dbb65f7200c7697 : CompletelyNormalSpace TopologyByExample.Balogh.Bernstein :=
    inferInstance
-- balogh-bernstein-space: connected = true
public theorem cert48488664b058b0e9 : PreconnectedSpace TopologyByExample.Balogh.Bernstein :=
    inferInstance
-- balogh-bernstein-space: countable-chain-condition = false
public theorem certccd8f921f8f748d9 : ¬(∀ S : Set (Set TopologyByExample.Balogh.Bernstein), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MainClosures.baloghBernstein_not_ccc
-- balogh-bernstein-space: countably-metacompact = false
public theorem certac957c810af9043e : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Balogh.Bernstein) :=
    TopologyByExample.Balogh.not_countablyMetacompactBernstein
-- balogh-bernstein-space: has-countable-dispersion-set = false
public theorem cert9d806566176b12af : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.Balogh.Bernstein) :=
    TopologyByExample.MainClosures.baloghBernstein_not_hasCountableDispersionSet
-- balogh-bernstein-space: locally-connected = true
public theorem cert354d130d1b951eb4 : LocallyConnectedSpace TopologyByExample.Balogh.Bernstein :=
    inferInstance
-- balogh-bernstein-space: sequentially-discrete = false
public theorem certc220ef7a7ee265e0 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Balogh.Bernstein) :=
    TopologyByExample.MainClosures.baloghBernstein_not_sequentiallyDiscreteSpace
-- balogh-bernstein-space: t2 = true
public theorem cert24e83c2a4c5c816f : T2Space TopologyByExample.Balogh.Bernstein :=
    inferInstance
-- balogh-bernstein-space: totally-path-disconnected = true
public theorem certa22deecd4b3494d6 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Balogh.Bernstein :=
    inferInstance
-- Condition nonempty of balogh-bernstein-space
public theorem cert641fe15af4c98ff2 : Nonempty TopologyByExample.Balogh.Bernstein :=
    inferInstance
-- Condition nontrivial of balogh-bernstein-space
public theorem cert79e3ee8feb4cbb8c : Nontrivial TopologyByExample.Balogh.Bernstein :=
    inferInstance
-- circle-cross-sphere-paired-cylinders
noncomputable example : TopologicalSpace TopologyByExample.Wild.PTube := inferInstance
-- circle-cross-sphere-paired-cylinders: abelian-fundamental-group = true
public theorem certba3aa24579b8edc2 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PTube :=
    TopologyByExample.Wild.PTube.abelian
-- circle-cross-sphere-paired-cylinders: aspherical = false
public theorem cert9c4787547b723b44 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.PTube) :=
    TopologyByExample.Wild.PTube.asph
-- circle-cross-sphere-paired-cylinders: compact = true
public theorem certa65a3887ca705707 : CompactSpace TopologyByExample.Wild.PTube :=
    TopologyByExample.Wild.PTube.compact
-- circle-cross-sphere-paired-cylinders: connected = true
public theorem cert4ba7a8ac29c292b1 : PreconnectedSpace TopologyByExample.Wild.PTube :=
    TopologyByExample.Wild.PTube.connected
-- circle-cross-sphere-paired-cylinders: cw-complex = true
public theorem cert70b1eee79bc3d0c2 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PTube :=
    TopologyByExample.Wild.PTube.cw
-- circle-cross-sphere-paired-cylinders: euler-characteristic-zero = true
public theorem certcefad0950cc2a874 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PTube :=
    TopologyByExample.Wild.PTube.euler
-- circle-cross-sphere-paired-cylinders: finite-fundamental-group = false
public theorem certe9ee60deec332d62 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PTube) :=
    TopologyByExample.Wild.PTube.finite
-- circle-cross-sphere-paired-cylinders: finitely-many-orbits = false
public theorem cert7e8c22aed8e4eb95 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PTube) :=
    TopologyByExample.Wild.PTube.orbits
-- circle-cross-sphere-paired-cylinders: h-space = false
public theorem certd76686befb4f0c61 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PTube) :=
    TopologyByExample.Wild.PTube.hspace
-- circle-cross-sphere-paired-cylinders: homeomorphism-fixed-point-property = false
public theorem cert03abc1f88492f497 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PTube) :=
    TopologyByExample.Wild.PTube.hfpp
-- circle-cross-sphere-paired-cylinders: torsion-free-fundamental-group = true
public theorem certef6695747021d6cb : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PTube :=
    TopologyByExample.Wild.PTube.torsion
-- circle-cross-sphere-paired-cylinders: torsion-free-homology = true
public theorem cert1c2816b47177e3ab : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PTube :=
    TopologyByExample.Wild.PTube.hom
-- Condition nonempty of circle-cross-sphere-paired-cylinders
public theorem certc78af88b50a477f0 : Nonempty TopologyByExample.Wild.PTube :=
    inferInstance
-- circle-two-origins
noncomputable example : TopologicalSpace TopologyByExample.CircleTwoOrigins := inferInstance
-- circle-two-origins: arc-connected = true
public theorem cert2f904079f19b2d57 : TopologyByExample.ArcConnectedSpace TopologyByExample.CircleTwoOrigins :=
    TopologyByExample.WithOrigins.arcConnectedSpace_circle
-- circle-two-origins: baire = true
public theorem cert790045c0c68707f3 : BaireSpace TopologyByExample.CircleTwoOrigins :=
    TopologyByExample.CircleTwoOrigins.baireSpace
-- circle-two-origins: closed-retracts = false
public theorem cert84952f503eebfc71 : ¬(TopologyByExample.ClosedRetracts TopologyByExample.CircleTwoOrigins) :=
    TopologyByExample.WithOrigins.not_closedRetracts
-- circle-two-origins: coherent = false
public theorem cert7929131bc3230a48 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CircleTwoOrigins) :=
    TopologyByExample.DomainTheorySeedValues.circleTwoOrigins_not_coherentSpace
-- circle-two-origins: compact-open-basis = false
public theorem cert948494789d7154e4 : ¬(PrespectralSpace TopologyByExample.CircleTwoOrigins) :=
    TopologyByExample.DomainTheorySeedValues.circleTwoOrigins_not_prespectralSpace
-- circle-two-origins: compact = true
public theorem certef7edff17df6b523 : CompactSpace TopologyByExample.CircleTwoOrigins :=
    TopologyByExample.CircleTwoOrigins.compactSpace
-- circle-two-origins: countable-dimensional = true
public theorem certb6042c83a31d36d9 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CircleTwoOrigins :=
    TopologyByExample.CircleTwoOrigins.countableDimensional
-- circle-two-origins: cozero-complemented = true
public theorem cert4cf4ebfc25eb5180 : TopologyByExample.CozeroComplementedSpace TopologyByExample.CircleTwoOrigins :=
    TopologyByExample.CozeroMore.circle
-- circle-two-origins: developable = true
public theorem certc769311d623bb962 : TopologyByExample.Develop.Developable TopologyByExample.CircleTwoOrigins :=
    TopologyByExample.Develop.circle
-- circle-two-origins: embedded-arc-connected = false
public theorem certe1e88272678f0d99 : ¬(TopologyByExample.EmbeddedArcs.Connected TopologyByExample.CircleTwoOrigins) :=
    TopologyByExample.EmbeddedArcs.circle
-- circle-two-origins: finite-dimensional = true
public theorem cert25bf4d52de766be6 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CircleTwoOrigins :=
    TopologyByExample.CircleTwoOrigins.finiteDimensional
-- circle-two-origins: fixed-point-property = false
public theorem cert6e0ae0a6a1f67462 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CircleTwoOrigins) :=
    TopologyByExample.CircleTwoOrigins.not_fixedPointProperty
-- circle-two-origins: has-countable-dispersion-set = true
public theorem cert8d3ee13040952504 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CircleTwoOrigins :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.circleTwoOrigins_hasCountableDispersionSet
-- circle-two-origins: has-cut-point = false
public theorem certb10669e16eb995e4 : ¬(TopologyByExample.HasCutPoint TopologyByExample.CircleTwoOrigins) :=
    TopologyByExample.CutMore.circleTwo
-- circle-two-origins: hereditarily-paracompact = true
public theorem cert9ff30049807e543e : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CircleTwoOrigins :=
    TopologyByExample.CoverMore.circle
-- circle-two-origins: locally-arc-connected = true
public theorem cert14a5e84940118530 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CircleTwoOrigins :=
    TopologyByExample.WithOrigins.locallyArcConnectedSpace
-- circle-two-origins: locally-compact = true
public theorem cert84267e124a92b50c : LocallyCompactSpace TopologyByExample.CircleTwoOrigins :=
    TopologyByExample.DomainTheorySeedValues.circleTwoOrigins_locallyCompactSpace
-- circle-two-origins: locally-one-euclidean = true
public theorem certb5d15edd626abd51 : TopologyByExample.LocalModels.Charts TopologyByExample.CircleTwoOrigins ℝ :=
    TopologyByExample.LocalModels.circle_origins
-- circle-two-origins: second-countable = true
public theorem certdff952f8da25def0 : SecondCountableTopology TopologyByExample.CircleTwoOrigins :=
    TopologyByExample.CircleTwoOrigins.secondCountableTopology
-- circle-two-origins: semi-hausdorff = false
public theorem cert645863531c751f2b : ¬(TopologyByExample.SemiHausdorffSpace TopologyByExample.CircleTwoOrigins) :=
    TopologyByExample.CircleTwoOrigins.not_semiHausdorff
-- circle-two-origins: semiregular = false
public theorem certfbbe2cf688b48d59 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CircleTwoOrigins) :=
    TopologyByExample.CircleTwoOrigins.not_semiregularSpace
-- circle-two-origins: simply-connected = false
public theorem certe383e0a9ae880bb6 : ¬(SimplyConnectedSpace TopologyByExample.CircleTwoOrigins) :=
    TopologyByExample.HomotopyMore.doubleCircle
-- circle-two-origins: sober = true
public theorem cert7154b98e2dc5cd89 : TopologyByExample.SoberSpace TopologyByExample.CircleTwoOrigins :=
    TopologyByExample.DomainTheorySeedValues.circleTwoOrigins_soberSpace
-- circle-two-origins: strongly-connected = false
public theorem cert8f1ec1d33c315a5d : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.CircleTwoOrigins) :=
    TopologyByExample.CircleTwoOrigins.not_stronglyConnectedSpace
-- circle-two-origins: t1 = true
public theorem cert65bf48c6cc568ceb : T1Space TopologyByExample.CircleTwoOrigins :=
    TopologyByExample.CircleTwoOrigins.t1Space
-- Result circle-two-origins/neighbourhoods-of-origins-meet: Neighbourhoods of the two origins meet
noncomputable example := @TopologyByExample.CircleTwoOrigins.inter_nonempty_of_mem_nhds
assert_standard_axioms TopologyByExample.CircleTwoOrigins.inter_nonempty_of_mem_nhds
-- Result circle-two-origins/one-point-compactification: The one-point compactification of the line with two origins
noncomputable example := @TopologyByExample.CircleTwoOrigins.nonempty_homeomorph_onePoint
assert_standard_axioms TopologyByExample.CircleTwoOrigins.nonempty_homeomorph_onePoint
-- Condition nonempty of circle-two-origins
public theorem cert3ba46c8d40aaa6e4 : Nonempty TopologyByExample.CircleTwoOrigins :=
    inferInstance
-- cocountable-attachment-stone-cech-naturals
noncomputable example : TopologicalSpace TopologyByExample.CocountableAttachment.WithBeta := inferInstance
-- cocountable-attachment-stone-cech-naturals: contains-beta-nat = true
public theorem certa55d48cf5d7cba8d : TopologyByExample.ContainsBetaNat TopologyByExample.CocountableAttachment.WithBeta :=
    TopologyByExample.CocountableAttachment.WithBeta.containsBetaNat
-- cocountable-attachment-stone-cech-naturals: hyperconnected = true
public theorem cert1fd999b65b684614 : PreirreducibleSpace TopologyByExample.CocountableAttachment.WithBeta :=
    inferInstance
-- cocountable-attachment-stone-cech-naturals: kc-square = true
public theorem certe64476fa17450710 : TopologyByExample.KCSquare TopologyByExample.CocountableAttachment.WithBeta :=
    inferInstance
-- Condition nonempty of cocountable-attachment-stone-cech-naturals
public theorem certea9d4d4e047fb0de : Nonempty TopologyByExample.CocountableAttachment.WithBeta :=
    inferInstance
-- cofinite-point-ultrafilter-cofinite
noncomputable example : TopologicalSpace (TopologyByExample.CofinitePoint TopologyByExample.UltrafilterCofinite) := inferInstance
-- cofinite-point-ultrafilter-cofinite: coherent = true
public theorem cert48a43e1f974a819d : TopologyByExample.CoherentSpace (TopologyByExample.CofinitePoint TopologyByExample.UltrafilterCofinite) :=
    TopologyByExample.UltrafilterCofinite.extension_coherentSpace
-- cofinite-point-ultrafilter-cofinite: well-filtered = false
public theorem cert55fd88deda2cce6e : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.CofinitePoint TopologyByExample.UltrafilterCofinite)) :=
    TopologyByExample.UltrafilterCofinite.extension_not_wellFilteredSpace
-- cofinite-point-ultrafilter-cofinite: first-countable = false
public theorem certacdf2e059b848d51 : ¬(FirstCountableTopology (TopologyByExample.CofinitePoint TopologyByExample.UltrafilterCofinite)) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_hyperCharacter) TopologyByExample.Cardinals.Standard.extraUltraCofinite_character.ge))
-- cofinite-point-ultrafilter-cofinite: countable-pi-weight = true
public theorem certd09f65dc3fef269c : TopologyByExample.CountablePiWeight (TopologyByExample.CofinitePoint TopologyByExample.UltrafilterCofinite) :=
    TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.extraUltraCofinite_piWeight (TopologyByExample.Cardinals.aleph0_le_piWeight _))
-- Condition nonempty of cofinite-point-ultrafilter-cofinite
public theorem certe37d5ff798675d6c : Nonempty (TopologyByExample.CofinitePoint TopologyByExample.UltrafilterCofinite) :=
    inferInstance
-- Condition nontrivial of cofinite-point-ultrafilter-cofinite
public theorem cert91a7841532c56d1f : Nontrivial (TopologyByExample.CofinitePoint TopologyByExample.UltrafilterCofinite) :=
    inferInstance
-- compact-injective-mad
noncomputable example : TopologicalSpace TopologyByExample.InjectiveMAD.Compactification := inferInstance
-- compact-injective-mad: cardinality-c = true
public theorem cert5e625be49c066357 : Cardinal.mk TopologyByExample.InjectiveMAD.Compactification = Cardinal.continuum :=
    TopologyByExample.InjectiveMAD.cardinality_compactification
-- compact-injective-mad: compact = true
public theorem certe6f3b6209c5d557e : CompactSpace TopologyByExample.InjectiveMAD.Compactification :=
    TopologyByExample.InjectiveMAD.compactSpace
-- compact-injective-mad: connected = false
public theorem cert9e19c0b6f15a0e8e : ¬(PreconnectedSpace TopologyByExample.InjectiveMAD.Compactification) :=
    TopologyByExample.MediumCluster3MainClosures.injectiveMAD_not_preconnectedSpace
-- compact-injective-mad: countable-chain-condition = false
public theorem cert17d537a9b2324d29 : ¬(∀ S : Set (Set TopologyByExample.InjectiveMAD.Compactification), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster3MainClosures.injectiveMAD_not_ccc
-- compact-injective-mad: countable-tightness = true
public theorem certfef08466bdb95467 : TopologyByExample.CountablyTightSpace TopologyByExample.InjectiveMAD.Compactification :=
    TopologyByExample.InjectiveMAD.countablyTightSpace
-- compact-injective-mad: extremally-disconnected = false
public theorem cert510961906878501f : ¬(ExtremallyDisconnected TopologyByExample.InjectiveMAD.Compactification) :=
    TopologyByExample.MediumCluster3MainClosures.injectiveMAD_not_extremallyDisconnected
-- compact-injective-mad: kc-space = true
public theorem certc74b250ce3b7a5cc : TopologyByExample.KCSpace TopologyByExample.InjectiveMAD.Compactification :=
    TopologyByExample.InjectiveMAD.kcSpace
-- compact-injective-mad: locally-connected = false
public theorem cert057797814baa3fa0 : ¬(LocallyConnectedSpace TopologyByExample.InjectiveMAD.Compactification) :=
    TopologyByExample.MediumCluster3MainClosures.injectiveMAD_not_locallyConnectedSpace
-- compact-injective-mad: second-category = true
public theorem cert1dcb7dcbeaf96c3e : ¬ IsMeagre (Set.univ : Set TopologyByExample.InjectiveMAD.Compactification) :=
    TopologyByExample.MediumCluster3MainClosures.injectiveMAD_secondCategory
-- compact-injective-mad: sequential = false
public theorem certd5a1ec582d3de30c : ¬(SequentialSpace TopologyByExample.InjectiveMAD.Compactification) :=
    TopologyByExample.InjectiveMAD.not_sequentialSpace
-- compact-injective-mad: sequentially-compact = true
public theorem cert65fcb88c00794278 : SeqCompactSpace TopologyByExample.InjectiveMAD.Compactification :=
    TopologyByExample.MediumCluster3MainClosures.injectiveMAD_seqCompactSpace
-- compact-injective-mad: sequentially-discrete = false
public theorem cert7fe5088ac06fc109 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.InjectiveMAD.Compactification) :=
    TopologyByExample.InjectiveMAD.not_sequentiallyDiscreteSpace
-- compact-injective-mad: t2 = false
public theorem cert973bb42aae2346f6 : ¬(T2Space TopologyByExample.InjectiveMAD.Compactification) :=
    TopologyByExample.InjectiveMAD.not_t2Space
-- compact-injective-mad: totally-path-disconnected = true
public theorem cert7248a8d6a35ef6d7 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InjectiveMAD.Compactification :=
    TopologyByExample.MediumCluster3MainClosures.injectiveMAD_totallyPathDisconnectedSpace
-- connected-eberlein-comb
noncomputable example : TopologicalSpace TopologyByExample.ConnectedEberleinComb.Space := inferInstance
-- connected-eberlein-comb: compact = true
public theorem cert543872d377521d70 : CompactSpace TopologyByExample.ConnectedEberleinComb.Space :=
    TopologyByExample.ConnectedEberleinComb.compactSpace
-- connected-eberlein-comb: connected = true
public theorem cert53c27782baf58484 : PreconnectedSpace TopologyByExample.ConnectedEberleinComb.Space :=
    TopologyByExample.ConnectedEberleinComb.preconnectedSpace
-- connected-eberlein-comb: countable-chain-condition = false
public theorem certa2fb436a11ff54ca : ¬(∀ S : Set (Set TopologyByExample.ConnectedEberleinComb.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.ConnectedEberleinComb.not_countableChainCondition
-- connected-eberlein-comb: eberlein-compact = true
public theorem cert911b2af69590042a : TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedEberleinComb.Space :=
    TopologyByExample.ConnectedEberleinComb.eberleinCompactSpace
-- connected-eberlein-comb: first-countable = true
public theorem cert81764e0908c5a69d : FirstCountableTopology TopologyByExample.ConnectedEberleinComb.Space :=
    TopologyByExample.ConnectedEberleinComb.firstCountableTopology
-- connected-eberlein-comb: has-countable-dispersion-set = false
public theorem cert9b64c891d22036df : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.ConnectedEberleinComb.Space) :=
    TopologyByExample.MediumCluster10.connectedEberleinComb_not_hasCountableDispersionSet
-- connected-eberlein-comb: hereditarily-paracompact = true
public theorem cert3605e8d866fa0395 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedEberleinComb.Space :=
    TopologyByExample.ConnectedEberleinComb.hereditarilyParacompactSpace
-- connected-eberlein-comb: linearly-orderable = false
public theorem cert1507116a5a90ec8f : ¬(∃ o : LinearOrder TopologyByExample.ConnectedEberleinComb.Space, @OrderTopology TopologyByExample.ConnectedEberleinComb.Space _ o.toPreorder) :=
    TopologyByExample.ConnectedEberleinComb.not_linearlyOrderable
-- connected-eberlein-comb: locally-path-connected = true
public theorem certe7d61df8ca416497 : LocallyPathConnectedSpace TopologyByExample.ConnectedEberleinComb.Space :=
    TopologyByExample.MediumCluster10.connectedEberleinComb_locallyPathConnectedSpace
-- connected-eberlein-comb: t2 = true
public theorem certe6e1d3411422104d : T2Space TopologyByExample.ConnectedEberleinComb.Space :=
    TopologyByExample.ConnectedEberleinComb.t2Space
-- Condition nonempty of connected-eberlein-comb
public theorem certc7b023643c22e51e : Nonempty TopologyByExample.ConnectedEberleinComb.Space :=
    TopologyByExample.ConnectedEberleinComb.nonempty
-- Condition nontrivial of connected-eberlein-comb
public theorem certd34ae64522566a4e : Nontrivial TopologyByExample.ConnectedEberleinComb.Space :=
    TopologyByExample.ConnectedEberleinComb.nontrivial
-- countable-star
noncomputable example : TopologicalSpace TopologyByExample.CountableStar := inferInstance
-- countable-star: compact-open-homeo-group = true
public theorem certe7be7baf0f81e921 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.CountableStar :=
    TopologyByExample.CWStar.compactOpenHomeoGroup
-- countable-star: contractible = true
public theorem cert714b97aa52d49b64 : ContractibleSpace TopologyByExample.CountableStar :=
    TopologyByExample.CWStar.contractibleSpace
-- countable-star: cw-complex = true
public theorem certe1420a8e4a65d45e : TopologyByExample.CWComplexSpace TopologyByExample.CountableStar :=
    TopologyByExample.CWStar.cwComplexSpace
-- countable-star: dim-at-most-one = true
public theorem certfe989aa19664e0cb : TopologyByExample.DimAtMostOneSpace TopologyByExample.CountableStar :=
    TopologyByExample.CWStar.dimAtMostOneSpace
-- countable-star: finitely-many-orbits = true
public theorem certa5a91d4e2ab87e22 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CountableStar :=
    TopologyByExample.CWStar.finitelyManyOrbitsSpace
-- countable-star: fixed-point-property = true
public theorem certe60403ec89f81825 : TopologyByExample.FixedPointProperty TopologyByExample.CountableStar :=
    TopologyByExample.CWStar.fixedPointProperty
-- countable-star: frechet-urysohn = true
public theorem cert32a3dde358d8110b : FrechetUrysohnSpace TopologyByExample.CountableStar :=
    TopologyByExample.CWComplexes.star_frechet
-- countable-star: h-space = true
public theorem certab9fba1390c46200 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.CountableStar :=
    TopologyByExample.CWStar.admitsHSpaceStructure
-- countable-star: has-countable-dispersion-set = true
public theorem cert0ff7d701ca64a928 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CountableStar :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.countableStar_hasCountableDispersionSet
-- countable-star: locally-compact = false
public theorem certcb0ae9d0365e59cb : ¬(LocallyCompactSpace TopologyByExample.CountableStar) :=
    TopologyByExample.CWStar.not_locallyCompactSpace
-- countable-star: separable = true
public theorem cert267efebc53f0594c : TopologicalSpace.SeparableSpace TopologyByExample.CountableStar :=
    TopologyByExample.CWStar.separableSpace_countableStar
-- countable-star: subsingleton = false
public theorem cert4181b22ae603bc24 : ¬(Subsingleton TopologyByExample.CountableStar) :=
    TopologyByExample.CWStar.not_subsingleton
-- Condition nonempty of countable-star
public theorem cert5c98203fbcb32ea7 : Nonempty TopologyByExample.CountableStar :=
    TopologyByExample.CWStar.nonempty
-- cp-omega-one-plus-one
noncomputable example : TopologicalSpace (TopologyByExample.PointwiseFunctionSpace (OnePoint TopologyByExample.OmegaOne) ℝ) := inferInstance
-- cp-omega-one-plus-one: lindelof = false
public theorem certa9ca666479870903 : ¬(LindelofSpace (TopologyByExample.PointwiseFunctionSpace (OnePoint TopologyByExample.OmegaOne) ℝ)) :=
    TopologyByExample.CpOrdinal.not_lindelofSpace_pointwiseFunctionSpace
-- cp-omega-one-plus-one: metacompact = true
public theorem cert0edaa90733e150e2 : TopologyByExample.MetacompactSpace (TopologyByExample.PointwiseFunctionSpace (OnePoint TopologyByExample.OmegaOne) ℝ) :=
    TopologyByExample.CpOrdinal.metacompactSpace_pointwiseFunctionSpace
-- cp-omega-one-plus-one: realcompact = false
public theorem cert691ff9d4f3cf25a0 : ¬(TopologyByExample.RealcompactSpace (TopologyByExample.PointwiseFunctionSpace (OnePoint TopologyByExample.OmegaOne) ℝ)) :=
    TopologyByExample.CpOrdinal.not_realcompactSpace_pointwiseFunctionSpace
-- Result cp-omega-one-plus-one/hereditarily-sigma-metacompact: Every subspace is $\sigma$-metacompact
noncomputable example := @TopologyByExample.CpOrdinal.sigmaMetacompact_subset_pointwiseFunctionSpace
assert_standard_axioms TopologyByExample.CpOrdinal.sigmaMetacompact_subset_pointwiseFunctionSpace
-- deleted-radius
noncomputable example : TopologicalSpace TopologyByExample.DeletedRadius := inferInstance
-- deleted-radius: baire = true
public theorem cert99d921e5413cfc7a : BaireSpace TopologyByExample.DeletedRadius :=
    TopologyByExample.DeletedRadius.baireSpace
-- deleted-radius: cardinality-c = true
public theorem certc1cbfbb5bca7f663 : Cardinal.mk TopologyByExample.DeletedRadius = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.deletedRadius
-- deleted-radius: countable-network = false
public theorem cert5e815b9bc20f3ff2 : ¬(TopologyByExample.CountableNetwork TopologyByExample.DeletedRadius) :=
    TopologyByExample.DeletedRadius.not_countableNetwork
-- deleted-radius: first-countable = true
public theorem certad69ca01e384ed3c : FirstCountableTopology TopologyByExample.DeletedRadius :=
    TopologyByExample.DeletedRadius.firstCountableTopology
-- deleted-radius: fixed-point-property = false
public theorem certa38f9b6c39487227 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.DeletedRadius) :=
    TopologyByExample.DeletedRadius.not_fixedPointProperty
-- deleted-radius: gdelta-space = true
public theorem certb2701bd110b55adc : TopologyByExample.GDeltaSpace TopologyByExample.DeletedRadius :=
    TopologyByExample.DeletedRadius.gdeltaSpace
-- deleted-radius: has-countable-dispersion-set = false
public theorem cert71efa0960b7c06ce : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DeletedRadius) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.deletedRadius_not_hasCountableDispersionSet
-- deleted-radius: has-cut-point = false
public theorem cert44f50467634ff8ea : ¬(TopologyByExample.HasCutPoint TopologyByExample.DeletedRadius) :=
    TopologyByExample.CutMore.radius
-- deleted-radius: hereditarily-lindelof = true
public theorem cert0a78986bc6fba7d9 : HereditarilyLindelofSpace TopologyByExample.DeletedRadius :=
    TopologyByExample.DeletedRadius.hereditarilyLindelofSpace
-- deleted-radius: hereditarily-separable = true
public theorem cert5ae11d3364da0109 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DeletedRadius :=
    TopologyByExample.DeletedRadius.hereditarilySeparable
-- deleted-radius: homogeneous = true
public theorem certa6520b75f7aaf636 : TopologyByExample.HomogeneousSpace TopologyByExample.DeletedRadius :=
    TopologyByExample.DeletedDiscPlane.homogeneous
-- deleted-radius: locally-arc-connected = true
public theorem cert8923921c05ce134d : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DeletedRadius :=
    TopologyByExample.DeletedRadius.locallyArcConnectedSpace
-- deleted-radius: locally-metrizable = false
public theorem certadde80382621aa5c : ¬(TopologyByExample.LocallyMetrizableSpace TopologyByExample.DeletedRadius) :=
    TopologyByExample.LocalMore.radius
-- deleted-radius: menger = false
public theorem cert6bbde6ba61f8ae98 : ¬(TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.DeletedRadius) :=
    TopologyByExample.MengerMore.deleted
-- deleted-radius: metacompact = true
public theorem certbf42d63f4d123f27 : TopologyByExample.MetacompactSpace TopologyByExample.DeletedRadius :=
    TopologyByExample.DeletedRadius.metacompactSpace
-- deleted-radius: omega-lindelof = false
public theorem certa54adf49be40f486 : ¬(TopologyByExample.CoverGames.CountableSubcover .omega TopologyByExample.DeletedRadius) :=
    TopologyByExample.MengerMore.deleted_omega
-- deleted-radius: path-connected = true
public theorem certfcde8190fdec35e2 : TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedRadius :=
    TopologyByExample.DeletedRadius.pathPreconnectedSpace
-- deleted-radius: pseudocompact = false
public theorem cert1f747a61e8141298 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.DeletedRadius) :=
    TopologyByExample.DeletedRadius.not_pseudocompactSpace
-- deleted-radius: second-countable = false
public theorem cert537b2dc0801476ea : ¬(SecondCountableTopology TopologyByExample.DeletedRadius) :=
    TopologyByExample.DeletedRadius.not_secondCountableTopology
-- deleted-radius: semimetrizable = false
public theorem cert8593f461a1fa27ff : ¬(TopologyByExample.Develop.Semi TopologyByExample.DeletedRadius) :=
    TopologyByExample.Develop.radius
-- deleted-radius: semiregular = false
public theorem certfd54e704852bfe10 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DeletedRadius) :=
    TopologyByExample.DeletedRadius.not_semiregularSpace
-- deleted-radius: separable = true
public theorem cert85d0db6c91a1b7fd : TopologicalSpace.SeparableSpace TopologyByExample.DeletedRadius :=
    TopologyByExample.DeletedRadius.separableSpace
-- deleted-radius: sigma-compact = false
public theorem certd9d5e76d51c8f2e9 : ¬(SigmaCompactSpace TopologyByExample.DeletedRadius) :=
    TopologyByExample.DeletedRadius.not_sigmaCompactSpace
-- deleted-radius: strongly-choquet = true
public theorem cert8bc6717b4b682260 : TopologyByExample.StronglyChoquetSpace TopologyByExample.DeletedRadius :=
    TopologyByExample.StronglyChoquetSpace.deletedRadius
-- deleted-radius: submetrizable = true
public theorem cert399621c55d904196 : TopologyByExample.SubmetrizableSpace TopologyByExample.DeletedRadius :=
    TopologyByExample.DeletedRadius.submetrizableSpace
-- Result deleted-radius/finer-than-euclidean: The topology is finer than the Euclidean topology
noncomputable example := @TopologyByExample.DeletedRadius.continuous_toPlane
assert_standard_axioms TopologyByExample.DeletedRadius.continuous_toPlane
-- Result deleted-radius/non-horizontal-lines: Lines that are not horizontal are continuous
noncomputable example := @TopologyByExample.DeletedRadius.continuous_line
assert_standard_axioms TopologyByExample.DeletedRadius.continuous_line
-- Result deleted-radius/compact-empty-interior: Compact sets have empty interior
noncomputable example := @TopologyByExample.DeletedRadius.interior_eq_empty_of_isCompact
assert_standard_axioms TopologyByExample.DeletedRadius.interior_eq_empty_of_isCompact
-- Condition nonempty of deleted-radius
public theorem certf82be4844cb05360 : Nonempty TopologyByExample.DeletedRadius :=
    inferInstance
-- dispersion-tail-nat
noncomputable example : TopologicalSpace TopologyByExample.DispersionTailNat := inferInstance
-- dispersion-tail-nat: coherent = false
public theorem cert5315aa582cfbdbe4 : ¬(TopologyByExample.CoherentSpace TopologyByExample.DispersionTailNat) :=
    TopologyByExample.DispersionFedorchukMainClosures.DispersionTailNatClosures.not_coherentSpace
-- dispersion-tail-nat: countable = true
public theorem cert72cc0fbb4ae9b1c6 : Countable TopologyByExample.DispersionTailNat :=
    TopologyByExample.DispersionCardinality.tailNat_countable
-- dispersion-tail-nat: countably-metacompact = true
public theorem cert7478661a91b1fb7a : TopologyByExample.CountablyMetacompactSpace TopologyByExample.DispersionTailNat :=
    TopologyByExample.DispersionTailNat.countablyMetacompactSpace
-- dispersion-tail-nat: has-closed-point = true
public theorem cert94757cd64719da21 : TopologyByExample.HasClosedPoint TopologyByExample.DispersionTailNat :=
    TopologyByExample.DispersionTailNat.hasClosedPoint
-- dispersion-tail-nat: has-dispersion-point = true
public theorem cert88f7b64d90d2e0e8 : TopologyByExample.HasDispersionPoint TopologyByExample.DispersionTailNat :=
    TopologyByExample.DispersionTailNat.hasDispersionPoint
-- dispersion-tail-nat: limit-point-compact = false
public theorem certdda2145ed070980d : ¬(∀ s : Set TopologyByExample.DispersionTailNat, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.DispersionFedorchukMainClosures.DispersionTailNatClosures.not_limitPointCompact
-- dispersion-tail-nat: locally-compact = true
public theorem certcbdd2a03f99252b8 : LocallyCompactSpace TopologyByExample.DispersionTailNat :=
    TopologyByExample.DispersionFedorchukMainClosures.DispersionTailNatClosures.locallyCompactSpace
-- dispersion-tail-nat: locally-relatively-compact = false
public theorem cert4fa1e08aaa633011 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.DispersionTailNat) :=
    TopologyByExample.DispersionFedorchukMainClosures.DispersionTailNatClosures.not_locallyRelativelyCompactSpace
-- dispersion-tail-nat: paracompact = false
public theorem cert481dd46fcd5c9e2b : ¬(ParacompactSpace TopologyByExample.DispersionTailNat) :=
    TopologyByExample.DispersionTailNat.not_paracompactSpace
-- dispersion-tail-nat: path-connected = false
public theorem cert686beb947de202ab : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DispersionTailNat) :=
    TopologyByExample.DispersionTailNat.not_pathPreconnectedSpace
-- dispersion-tail-nat: scattered = true
public theorem certbec5ad571413cc26 : TopologyByExample.ScatteredSpace TopologyByExample.DispersionTailNat :=
    TopologyByExample.DispersionTailNat.scatteredSpace
-- dispersion-tail-nat: semiregular = false
public theorem certfe31aceff54325fe : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DispersionTailNat) :=
    TopologyByExample.DispersionFedorchukMainClosures.DispersionTailNatClosures.not_semiregularSpace
-- Condition nonempty of dispersion-tail-nat
public theorem certf4e34bc904676e0e : Nonempty TopologyByExample.DispersionTailNat :=
    inferInstance
-- Condition nontrivial of dispersion-tail-nat
public theorem cert90312f0b95134d2e : Nontrivial TopologyByExample.DispersionTailNat :=
    inferInstance
-- double-small-fedorchuk
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.DoubleSmallFedorchuk.Space required_pos_diamond) := inferInstance
-- double-small-fedorchuk: anticompact = true
public theorem cert8553812f3e1fcfdf (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.AnticompactSpace (TopologyByExample.DoubleSmallFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.DoubleSmallFedorchuk.anticompactSpace required_pos_diamond
-- double-small-fedorchuk: cardinality-c = true
public theorem cert4441830618ff7455 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.DoubleSmallFedorchuk.Space required_pos_diamond) = Cardinal.continuum :=
    TopologyByExample.DispersionFedorchukMainClosures.DoubleSmallFedorchukClosures.cardinality_c required_pos_diamond
-- double-small-fedorchuk: countable-tightness = true
public theorem cert8df083412e7218dd (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.DoubleSmallFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.DoubleSmallFedorchuk.countablyTightSpace required_pos_diamond
-- double-small-fedorchuk: countably-compact = true
public theorem cert9db5023ed891411d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.DoubleSmallFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.DoubleSmallFedorchuk.countablyCompactSpace required_pos_diamond
-- double-small-fedorchuk: extremally-disconnected = false
public theorem cert950873a78428388e (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (TopologyByExample.DoubleSmallFedorchuk.Space required_pos_diamond)) :=
    TopologyByExample.DispersionFedorchukMainClosures.DoubleSmallFedorchukClosures.not_extremallyDisconnected required_pos_diamond
-- double-small-fedorchuk: finite = false
public theorem certe62c9f2b69ddcc5e (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.DoubleSmallFedorchuk.Space required_pos_diamond)) :=
    TopologyByExample.DoubleSmallFedorchuk.not_finite required_pos_diamond
-- double-small-fedorchuk: scattered = false
public theorem cert724581e6a5b85dc2 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.DoubleSmallFedorchuk.Space required_pos_diamond)) :=
    TopologyByExample.DispersionFedorchukMainClosures.DoubleSmallFedorchukClosures.not_scatteredSpace required_pos_diamond
-- double-small-fedorchuk: second-category = true
public theorem certf8acd99a370e3c96 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬ IsMeagre (Set.univ : Set (TopologyByExample.DoubleSmallFedorchuk.Space required_pos_diamond)) :=
    TopologyByExample.DispersionFedorchukMainClosures.DoubleSmallFedorchukClosures.secondCategory required_pos_diamond
-- double-small-fedorchuk: semiregular = false
public theorem cert3537d8cd6fb20a26 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SemiregularSpace (TopologyByExample.DoubleSmallFedorchuk.Space required_pos_diamond)) :=
    TopologyByExample.DispersionFedorchukMainClosures.DoubleSmallFedorchukClosures.not_semiregularSpace required_pos_diamond
-- double-small-fedorchuk: separable = true
public theorem cert45f4feb63a38b888 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.DoubleSmallFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.DispersionFedorchukMainClosures.DoubleSmallFedorchukClosures.separableSpace required_pos_diamond
-- double-small-fedorchuk: t1 = true
public theorem cert20d546c54f1d351f (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.DoubleSmallFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.DoubleSmallFedorchuk.t1Space required_pos_diamond
-- double-small-fedorchuk: t2 = false
public theorem certf54e0d7d9c6d0f23 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.DoubleSmallFedorchuk.Space required_pos_diamond)) :=
    TopologyByExample.DoubleSmallFedorchuk.not_t2Space required_pos_diamond
-- double-small-fedorchuk: totally-disconnected = true
public theorem cert95b6274ffdad3f2a (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace (TopologyByExample.DoubleSmallFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.DispersionFedorchukMainClosures.DoubleSmallFedorchukClosures.totallyDisconnectedSpace required_pos_diamond
-- double-ultrafilter
noncomputable example : TopologicalSpace TopologyByExample.DoubleUltrafilter.Space := inferInstance
-- double-ultrafilter: cardinality-at-most-2-to-c = true
public theorem cert759d8648359f20ae : Cardinal.mk TopologyByExample.DoubleUltrafilter.Space ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.doubleUltrafilter_card_le
-- double-ultrafilter: coherent = false
public theorem certee2a42095dd9c6fa : ¬(TopologyByExample.CoherentSpace TopologyByExample.DoubleUltrafilter.Space) :=
    TopologyByExample.DoubleUltrafilter.not_coherentSpace
-- double-ultrafilter: compact-open-basis = true
public theorem cert02978a2e94288a43 : PrespectralSpace TopologyByExample.DoubleUltrafilter.Space :=
    TopologyByExample.SatV1.doubleUltrafilter_prespectralSpace
-- double-ultrafilter: compact = true
public theorem cert9c2c01094b8950dd : CompactSpace TopologyByExample.DoubleUltrafilter.Space :=
    TopologyByExample.DoubleUltrafilter.compactSpace
-- double-ultrafilter: contains-beta-nat = true
public theorem cert8956312578057196 : TopologyByExample.ContainsBetaNat TopologyByExample.DoubleUltrafilter.Space :=
    TopologyByExample.DoubleUltrafilter.containsBetaNat
-- double-ultrafilter: extremally-disconnected = true
public theorem cert599374e0dc54638b : ExtremallyDisconnected TopologyByExample.DoubleUltrafilter.Space :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.doubleUltrafilter_extremallyDisconnected
-- double-ultrafilter: k2-hausdorff = false
public theorem cert0d0cbd4f051dc4e7 : ¬(TopologyByExample.CompactTests.KTwoHausdorff TopologyByExample.DoubleUltrafilter.Space) :=
    TopologyByExample.SatV1.doubleUltrafilter_not_kTwoHausdorff
-- double-ultrafilter: locally-compact = true
public theorem cert0261586f8eeb5a41 : LocallyCompactSpace TopologyByExample.DoubleUltrafilter.Space :=
    TopologyByExample.DoubleUltrafilter.locallyCompactSpace
-- double-ultrafilter: second-category = true
public theorem cert68cd240c6913bb9e : ¬ IsMeagre (Set.univ : Set TopologyByExample.DoubleUltrafilter.Space) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.doubleUltrafilter_secondCategory
-- double-ultrafilter: separable = true
public theorem cert949547991306d57a : TopologicalSpace.SeparableSpace TopologyByExample.DoubleUltrafilter.Space :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.doubleUltrafilter_separableSpace
-- double-ultrafilter: sequentially-discrete = true
public theorem certeb81433b80116927 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleUltrafilter.Space :=
    TopologyByExample.DoubleUltrafilter.sequentiallyDiscreteSpace
-- double-ultrafilter: t1 = true
public theorem cert024f6d169f937491 : T1Space TopologyByExample.DoubleUltrafilter.Space :=
    TopologyByExample.DoubleUltrafilter.t1Space
-- double-ultrafilter: totally-disconnected = true
public theorem cert882ad14f70dc2ca1 : TotallyDisconnectedSpace TopologyByExample.DoubleUltrafilter.Space :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.doubleUltrafilter_totallyDisconnectedSpace
-- double-ultrafilter: weak-hausdorff = false
public theorem cert14448f94b9aacc7c : ¬(TopologyByExample.WeakHausdorffSpace TopologyByExample.DoubleUltrafilter.Space) :=
    TopologyByExample.SatV1.doubleUltrafilter_not_weakHausdorffSpace
-- double-ultrafilter: gdelta-points = false
public theorem cert16f01e2b2ed99f5d : ¬(∀ x : TopologyByExample.DoubleUltrafilter.Space, IsGδ ({x} : Set TopologyByExample.DoubleUltrafilter.Space)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.doubleUltra_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- double-ultrafilter: countable-spread = false
public theorem cert4cc669ab870ae645 : ¬(TopologyByExample.CountableSpread TopologyByExample.DoubleUltrafilter.Space) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.doubleUltra_spread))
-- double-ultrafilter: countable-tightness = false
public theorem certbeacba12121cd36a : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.DoubleUltrafilter.Space) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.doubleUltra_tightness))
-- double-ultrafilter: countable-pi-weight = true
public theorem certe8f95f08ca043b6e : TopologyByExample.CountablePiWeight TopologyByExample.DoubleUltrafilter.Space :=
    TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.doubleUltra_piWeight (TopologyByExample.Cardinals.aleph0_le_piWeight _))
-- double-ultrafilter: cardinality-2-to-c = true
public theorem cert6d99298c630c41c2 : Cardinal.mk TopologyByExample.DoubleUltrafilter.Space = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.doubleUltra_size
-- double-ultrafilter: weight-at-most-c = true
public theorem cert05200d17d8d474be : TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleUltrafilter.Space :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.doubleUltra_weight)
-- duncan-space
noncomputable example : TopologicalSpace TopologyByExample.DuncanSpace := inferInstance
-- duncan-space: cardinality-c = true
public theorem cert4e7090871eb0943c : Cardinal.mk TopologyByExample.DuncanSpace = Cardinal.continuum :=
    TopologyByExample.DuncanSpace.cardinalityContinuum
-- duncan-space: compact-open-homeo-group = false
public theorem certafbda2919147ca76 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.DuncanSpace) :=
    TopologyByExample.DuncanSpace.not_compactOpenHomeoGroup
-- duncan-space: embeddable-in-euclidean-space = true
public theorem cert7f8c1cef7ff43fdd : TopologyByExample.EuclideanEmbeddable TopologyByExample.DuncanSpace :=
    TopologyByExample.EuclideanEmbeddable.duncan
-- duncan-space: has-isolated-point = false
public theorem certd31369e6f19086a1 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DuncanSpace) :=
    TopologyByExample.DuncanSpace.not_hasIsolatedPoint
-- duncan-space: menger = false
public theorem certeec68562fb6d92fb : ¬(TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.DuncanSpace) :=
    TopologyByExample.MengerMore.duncan
-- duncan-space: metrizable = true
public theorem certe2d5b0f811b5b4f4 : TopologicalSpace.MetrizableSpace TopologyByExample.DuncanSpace :=
    inferInstance
-- duncan-space: second-category = false
public theorem cert1616431ae298b4c6 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.DuncanSpace)) :=
    TopologyByExample.DuncanSpace.not_not_isMeagre_univ
-- duncan-space: second-countable = true
public theorem certb11a081e6811b105 : SecondCountableTopology TopologyByExample.DuncanSpace :=
    inferInstance
-- duncan-space: sigma-compact = false
public theorem certe8254c79323095e7 : ¬(SigmaCompactSpace TopologyByExample.DuncanSpace) :=
    TopologyByExample.DuncanSpace.not_sigmaCompactSpace
-- duncan-space: totally-separated = true
public theorem cert4eb6d0c60d1177a4 : TotallySeparatedSpace TopologyByExample.DuncanSpace :=
    inferInstance
-- duncan-space: weakly-locally-compact = false
public theorem certb0c028e86fe9758d : ¬(WeaklyLocallyCompactSpace TopologyByExample.DuncanSpace) :=
    TopologyByExample.DuncanSpace.not_weaklyLocallyCompactSpace
-- duncan-space: zero-dimensional = false
public theorem cert8b0608f646629c58 : ¬(ZeroDimensionalSpace TopologyByExample.DuncanSpace) :=
    TopologyByExample.DuncanSpace.not_zeroDimensionalSpace
-- Result duncan-space/clopen-density-one: Nonempty clopen sets contain a point of density one
noncomputable example := @TopologyByExample.DuncanSpace.exists_density_eq_one_of_isClopen
assert_standard_axioms TopologyByExample.DuncanSpace.exists_density_eq_one_of_isClopen
-- Result duncan-space/finite-changes: Finite changes preserve density
noncomputable example := @TopologyByExample.DuncanSpace.density_of_agree_above
assert_standard_axioms TopologyByExample.DuncanSpace.density_of_agree_above
-- Result duncan-space/metric-identification: The density graph and the metric topology
noncomputable example := @TopologyByExample.DuncanSpace.nhds_hasBasis_sourceDistance
assert_standard_axioms TopologyByExample.DuncanSpace.nhds_hasBasis_sourceDistance
-- Result duncan-space/quadratic-density-zero: Quadratic growth gives density zero
noncomputable example := @TopologyByExample.DuncanSpace.density_zero_of_quadratic
assert_standard_axioms TopologyByExample.DuncanSpace.density_zero_of_quadratic
-- Condition nonempty of duncan-space
public theorem cert1fe05eba46b4b8a3 : Nonempty TopologyByExample.DuncanSpace :=
    inferInstance
-- Condition nontrivial of duncan-space
public theorem cert455086884d260c13 : Nontrivial TopologyByExample.DuncanSpace :=
    inferInstance
-- efimov-non-tight-ord-prod-zd
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.EfimovNonTightOrdProdZd.Space required_pos_diamond) := inferInstance
-- efimov-non-tight-ord-prod-zd: cardinality-at-most-c = false
public theorem certbd92d4d111bafbed (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.EfimovNonTightOrdProdZd.Space required_pos_diamond) ≤ Cardinal.continuum) :=
    TopologyByExample.EfimovNonTightOrdProdZd.not_cardinalityAtMostContinuum
-- efimov-non-tight-ord-prod-zd: compact = true
public theorem cert5326e64cb5e55a40 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.EfimovNonTightOrdProdZd.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdProdZd.compactSpace
-- efimov-non-tight-ord-prod-zd: completely-normal = false
public theorem cert3a2b01cc441617d5 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.EfimovNonTightOrdProdZd.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdProdZd.not_completelyNormalSpace
-- efimov-non-tight-ord-prod-zd: contains-beta-nat = false
public theorem cert2cf8b2aa74b27cd7 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.EfimovNonTightOrdProdZd.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdProdZd.not_containsBetaNat
-- efimov-non-tight-ord-prod-zd: countable-chain-condition = false
public theorem certc92fedabc6a5d088 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.EfimovNonTightOrdProdZd.Space required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.EfimovNonTightOrdProdZd.not_ccc
-- efimov-non-tight-ord-prod-zd: countable-tightness = false
public theorem certfa13a4dfbf52d259 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.EfimovNonTightOrdProdZd.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdProdZd.not_countablyTightSpace
-- efimov-non-tight-ord-prod-zd: has-nontrivial-convergent-sequence = false
public theorem certb85d98f0c1b1746b (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.EfimovNonTightOrdProdZd.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdProdZd.not_hasNontrivialConvergentSequence
-- efimov-non-tight-ord-prod-zd: t2 = true
public theorem certab4cb1bbcde31ef0 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.EfimovNonTightOrdProdZd.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdProdZd.t2Space
-- efimov-non-tight-ord-prod-zd: weight-at-most-c = true
public theorem cert13bfb9474288c8a1 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.EfimovNonTightOrdProdZd.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdProdZd.weightAtMostContinuum
-- efimov-non-tight-ord-prod-zd: zero-dimensional = true
public theorem cert8b972783fb38efbc (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.EfimovNonTightOrdProdZd.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdProdZd.zeroDimensionalSpace
-- Condition nonempty of efimov-non-tight-ord-prod-zd
public theorem cert93ebfcbc65077ce7 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.EfimovNonTightOrdProdZd.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdProdZd.nonempty
-- Condition nontrivial of efimov-non-tight-ord-prod-zd
public theorem cert9f7569169335bf1b (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.EfimovNonTightOrdProdZd.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdProdZd.nontrivial
-- fedorchuk-stalk-dup-part
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.FedorchukStalkDupPart.Space required_pos_diamond) := inferInstance
-- fedorchuk-stalk-dup-part: cardinality-at-most-c = false
public theorem cert3876296dbeee7f1a (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.FedorchukStalkDupPart.Space required_pos_diamond) ≤ Cardinal.continuum) :=
    TopologyByExample.FedorchukStalkDupPart.not_cardinalityAtMostContinuum
-- fedorchuk-stalk-dup-part: compact = true
public theorem certb905c6eaf4e182af (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.FedorchukStalkDupPart.Space required_pos_diamond) :=
    TopologyByExample.FedorchukStalkDupPart.compactSpace
-- fedorchuk-stalk-dup-part: completely-normal = true
public theorem cert84683b0b9ccbeb4e (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.FedorchukStalkDupPart.Space required_pos_diamond) :=
    TopologyByExample.FedorchukStalkDupPart.completelyNormalSpace
-- fedorchuk-stalk-dup-part: connected = true
public theorem cert1644f6153fc5c394 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.FedorchukStalkDupPart.Space required_pos_diamond) :=
    TopologyByExample.FedorchukStalkDupPart.preconnectedSpace
-- fedorchuk-stalk-dup-part: contains-beta-nat = false
public theorem certbb60d257b92d779c (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.FedorchukStalkDupPart.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukStalkDupPart.not_containsBetaNat
-- fedorchuk-stalk-dup-part: countable-chain-condition = false
public theorem cert23b5e67a4dc1e45d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.FedorchukStalkDupPart.Space required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.FedorchukStalkDupPart.not_ccc
-- fedorchuk-stalk-dup-part: countable-tightness = true
public theorem certb6a53464c4c298ed (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.FedorchukStalkDupPart.Space required_pos_diamond) :=
    TopologyByExample.FedorchukStalkDupPart.countablyTightSpace
-- fedorchuk-stalk-dup-part: has-countable-dispersion-set = false
public theorem certf5f94ef473381e15 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.FedorchukStalkDupPart.Space required_pos_diamond)) :=
    TopologyByExample.MediumCluster6MainClosures.fedorchukStalkDupPart_not_hasCountableDispersionSet required_pos_diamond
-- fedorchuk-stalk-dup-part: has-nontrivial-convergent-sequence = false
public theorem cert3f1d0ff714826c73 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.FedorchukStalkDupPart.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukStalkDupPart.not_hasNontrivialConvergentSequence
-- fedorchuk-stalk-dup-part: t2 = true
public theorem cert47373261d52e6817 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.FedorchukStalkDupPart.Space required_pos_diamond) :=
    TopologyByExample.FedorchukStalkDupPart.t2Space
-- fedorchuk-stalk-dup-part: weight-at-most-c = true
public theorem certe21bbc4b54454ead (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.FedorchukStalkDupPart.Space required_pos_diamond) :=
    TopologyByExample.FedorchukStalkDupPart.weightAtMostContinuum
-- Condition nonempty of fedorchuk-stalk-dup-part
public theorem certb1ad204efe8b48b3 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.FedorchukStalkDupPart.Space required_pos_diamond) :=
    TopologyByExample.FedorchukStalkDupPart.nonempty
-- Condition nontrivial of fedorchuk-stalk-dup-part
public theorem cert747cabfa32ca0579 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.FedorchukStalkDupPart.Space required_pos_diamond) :=
    TopologyByExample.FedorchukStalkDupPart.nontrivial
-- figure-eight-cross-rp3
noncomputable example : TopologicalSpace (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace) := inferInstance
-- figure-eight-cross-rp3: euler-characteristic-zero = true
public theorem certac4dfbbbdc9fd205 : TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace) :=
    TopologyByExample.GraphProducts.RealProjectiveThreeSpace.euler
-- figure-eight-cross-rp3: homogeneous = false
public theorem cert35c2e2145050d631 : ¬(TopologyByExample.HomogeneousSpace (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace)) :=
    TopologyByExample.GraphProducts.RealProjectiveThreeSpace.nonhomogeneous
-- figure-eight-cross-rp3: torsion-free-homology = false
public theorem certc21fcbb048076bec : ¬(TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace)) :=
    TopologyByExample.GraphProducts.RealProjectiveThreeSpace.homology
-- figure-eight-cross-rp3: trivial-first-homology = false
public theorem certadc97eb011a1e2fc : ¬(TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.FigureEight × TopologyByExample.RealProjectiveThreeSpace)) :=
    TopologyByExample.GraphProducts.RealProjectiveThreeSpace.firstHomology
-- fork-power
noncomputable example : TopologicalSpace TopologyByExample.ForkPower := inferInstance
-- fork-power: anticompact = true
public theorem cert200ad2b9b0bf6f60 : TopologyByExample.AnticompactSpace TopologyByExample.ForkPower :=
    inferInstance
-- fork-power: contractible = true
public theorem cert05f374fd5a3eea5d : ContractibleSpace TopologyByExample.ForkPower :=
    inferInstance
-- fork-power: countable-chain-condition = false
public theorem certfba3a411ffaa6ea1 : ¬(∀ S : Set (Set TopologyByExample.ForkPower), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.ForkPower.not_ccc
-- fork-power: locally-path-connected = true
public theorem certc800bf9bb9037ac0 : LocallyPathConnectedSpace TopologyByExample.ForkPower :=
    inferInstance
-- fork-power: p-space = true
public theorem cert36b4cf2513e3ac3f : TopologyByExample.PSpace TopologyByExample.ForkPower :=
    inferInstance
-- fork-power: second-category = false
public theorem cert84f2a30569a71d07 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.ForkPower)) :=
    fun h => h TopologyByExample.ForkPower.meagre
-- fork-power: countable-pi-character = false
public theorem cert264a2cd5ec472d26 : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.ForkPower) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.Fork.piCharacter_lower))
-- fork-power: weight-at-most-c = true
public theorem cert85bd261d989c276e : TopologyByExample.WeightAtMostContinuum TopologyByExample.ForkPower :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.Fork.weight_bound.trans Cardinal.aleph_one_le_continuum)
-- fork-power: lindelof = true
public theorem certc9bd0b9effceff09 : LindelofSpace TopologyByExample.ForkPower :=
    TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.Fork.lindelof (TopologyByExample.Cardinals.aleph0_le_lindelofDegree _))
-- fork-power: cardinality-aleph-one = true
public theorem cert8c1422a790f395e4 : Cardinal.mk TopologyByExample.ForkPower = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.Fork.size_eq
-- Condition nonempty of fork-power
public theorem cert9d5c709e7ab11de1 : Nonempty TopologyByExample.ForkPower :=
    inferInstance
-- fort-uncountable
noncomputable example : TopologicalSpace (OnePoint (WithDiscreteTopology ℝ)) := inferInstance
-- member fort-uncountable of fort-spaces: hypothesis uncountable; witness X := WithDiscreteTopology ℝ
noncomputable example : TopologicalSpace (WithDiscreteTopology ℝ) := inferInstance
noncomputable example : DiscreteTopology (WithDiscreteTopology ℝ) := inferInstance
example : Uncountable (WithDiscreteTopology ℝ) :=
    ⟨TopologyByExample.DiscreteReals.not_countable⟩
-- fort-uncountable: almost-discrete = true, from fort-spaces/almost-discrete, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    TopologyByExample.AlmostDiscreteSpace (OnePoint X) := by
  have h_infinite : Infinite X := inferInstance
  exact TopologyByExample.FortSpaces.almostDiscreteSpace
-- fort-uncountable: alpha-1 = true, from fort-spaces/alpha-1, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    TopologyByExample.Alpha.Space .one (OnePoint X) := by
  exact TopologyByExample.Alpha.fort
-- fort-uncountable: compact = true, from fort-spaces/compact, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    CompactSpace (OnePoint X) := by
  exact inferInstance
-- fort-uncountable: corson-compact = true, from fort-spaces/corson-compact, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    TopologyByExample.CorsonCompactSpace (OnePoint X) := by
  exact TopologyByExample.PointGames.fort
-- fort-uncountable: finite = false, from fort-spaces/infinite, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(Finite (OnePoint X)) := by
  have h_infinite : Infinite X := inferInstance
  exact TopologyByExample.FortSpaces.not_finite
-- fort-uncountable: nonempty = true, from fort-spaces/nonempty, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    Nonempty (OnePoint X) := by
  exact inferInstance
-- fort-uncountable: cozero-complemented = false, from fort-spaces/not-cozero-complemented, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(TopologyByExample.CozeroComplementedSpace (OnePoint X)) := by
  exact TopologyByExample.CozeroMore.fort
-- fort-uncountable: first-countable = false, from fort-spaces/not-first-countable, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(FirstCountableTopology (OnePoint X)) := by
  exact TopologyByExample.FortSpaces.not_firstCountableTopology
-- fort-uncountable: locally-orderable = false, from fort-spaces/not-locally-orderable, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(TopologyByExample.LocallyOrderableSpace (OnePoint X)) := by
  exact TopologyByExample.LocalOrder.fort
-- fort-uncountable: sequentially-compact = true, from fort-spaces/sequentially-compact, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    SeqCompactSpace (OnePoint X) := by
  exact TopologyByExample.FortSpaces.seqCompactSpace
-- fort-uncountable: strategically-rothberger = true, from fort-spaces/strategically-rothberger, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    TopologyByExample.CoverGames.Wins .point .one .history (OnePoint X) := by
  exact TopologyByExample.CoverGames.fort
-- fort-uncountable: t2 = true, from fort-spaces/t2, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    T2Space (OnePoint X) := by
  exact TopologyByExample.FortSpaces.t2Space
-- fort-uncountable: zero-dimensional = true, from fort-spaces/zero-dimensional, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ZeroDimensionalSpace (OnePoint X) := by
  exact TopologyByExample.FortSpaces.zeroDimensionalSpace
-- fort-uncountable: cardinality-c = true
public theorem cert05bc502ce92b018d : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) = Cardinal.continuum :=
    TopologyByExample.RealCardinalities.option TopologyByExample.RealCardinalities.withTopology_real
-- fort-uncountable: eberlein-compact = true
public theorem cert68d58cc9d7aed2da : TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
    TopologyByExample.CompactHausdorff.fort_eberleinCompact
-- fort-uncountable: hereditarily-paracompact = true
public theorem cert00a4495b8eae6c19 : TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
    TopologyByExample.CompactHausdorff.fort_hereditarilyParacompact
-- fort-uncountable: countable-pi-character = true
public theorem cert93ca76c4cba92c44 : TopologyByExample.CountablePiCharacter (OnePoint (WithDiscreteTopology ℝ)) :=
    TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mp (TopologyByExample.Cardinals.Standard.fort_piCharacter)
-- fortissimo-aleph-one
noncomputable example : TopologicalSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := inferInstance
-- member fortissimo-aleph-one of fortissimo-spaces: hypothesis uncountable; witness X := TopologyByExample.FortissimoCardinalities.AlephOne
example : Uncountable TopologyByExample.FortissimoCardinalities.AlephOne :=
    TopologyByExample.FortissimoCardinalities.alephOne_uncountable
-- fortissimo-aleph-one: almost-discrete = true, from fortissimo-spaces/almost-discrete, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.AlmostDiscreteSpace (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.almostDiscreteSpace
-- fortissimo-aleph-one: anticompact = true, from fortissimo-spaces/anticompact, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.AnticompactSpace (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.anticompactSpace
-- fortissimo-aleph-one: countable-sets-closed = true, from fortissimo-spaces/countable-sets-closed, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.CountableSetsClosed (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.countableSetsClosed
-- fortissimo-aleph-one: lindelof = true, from fortissimo-spaces/lindelof, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    LindelofSpace (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.lindelofSpace
-- fortissimo-aleph-one: nonempty = true, from fortissimo-spaces/nonempty, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    Nonempty (TopologyByExample.Fortissimo X) := by
  exact inferInstance
-- fortissimo-aleph-one: countable-tightness = false, from fortissimo-spaces/not-countable-tightness, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.Fortissimo X)) := by
  exact TopologyByExample.FamilyMainClosures.fortissimo_not_countablyTightSpace
-- fortissimo-aleph-one: countable = false, from fortissimo-spaces/not-countable, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(Countable (TopologyByExample.Fortissimo X)) := by
  exact TopologyByExample.Fortissimo.not_countable
-- fortissimo-aleph-one: extremally-disconnected = false, from fortissimo-spaces/not-extremally-disconnected, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(ExtremallyDisconnected (TopologyByExample.Fortissimo X)) := by
  exact TopologyByExample.Fortissimo.not_extremallyDisconnected
-- fortissimo-aleph-one: p-space = true, from fortissimo-spaces/p-space, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.PSpace (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.p_space
-- fortissimo-aleph-one: radial = true, from fortissimo-spaces/radial, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.RadialSpace (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.radial
-- fortissimo-aleph-one: strategically-rothberger = true, from fortissimo-spaces/strategically-rothberger, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.CoverGames.Wins .point .one .history (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.CoverGames.fortissimo
-- fortissimo-aleph-one: zero-dimensional = true, from fortissimo-spaces/zero-dimensional, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    ZeroDimensionalSpace (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.zeroDimensionalSpace
-- fortissimo-aleph-one: 2-markov-menger = true
public theorem cert7434e152e9d3e93e : TopologyByExample.CoverGames.Wins .point .fin .two (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) :=
    TopologyByExample.Fortissimo.twoMarkov
-- fortissimo-aleph-one: cardinality-aleph-one = true
public theorem cert0003876f410cbda4 : Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) = Cardinal.aleph 1 :=
    TopologyByExample.FortissimoCardinalities.alephOne_cardinal
-- fortissimo-aleph-one: cardinality-at-most-2-to-c = true
public theorem certcca6565f3928572c : Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.FortissimoCardinalities.alephOne_atMost
-- fortissimo-aleph-one: cardinality-at-most-c = true
public theorem certb68e232a33af9fff : Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.FortissimoCardinalities.alephOne_cardinal
-- Case 1 of fortissimo-aleph-one/cardinality-c: ch → cardinality-c = true
public theorem certe4069a4c0f66425b : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) = Cardinal.continuum) :=
    TopologyByExample.FortissimoCardinalities.alephOne_continuum_of_ch
-- Case 2 of fortissimo-aleph-one/cardinality-c: ~ch → cardinality-c = false
public theorem cert3e6ac946f01f4bd1 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) = Cardinal.continuum)) :=
    TopologyByExample.FortissimoCardinalities.alephOne_not_continuum_of_not_ch
-- Case 1 of fortissimo-aleph-one/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem cert6dc42d119fcaf25b : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) < Cardinal.continuum)) :=
    TopologyByExample.FortissimoCardinalities.alephOne_not_less_of_ch
-- Case 2 of fortissimo-aleph-one/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem cert86c150b4af29b05d : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) < Cardinal.continuum) :=
    TopologyByExample.FortissimoCardinalities.alephOne_less_of_not_ch
-- fortissimo-aleph-one: linearly-orderable = true
public theorem cert168f478a77d052d7 : ∃ o : LinearOrder (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne), @OrderTopology (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) _ o.toPreorder :=
    TopologyByExample.BlockOrders.fortissimo
-- fortissimo-aleph-one: strategically-k-rothberger = true
public theorem cert618340abdd9bb86a : TopologyByExample.CoverGames.Wins .compact .one .history (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) :=
    TopologyByExample.ForbiddenTriples.fortissimo_strategic_k
-- fortissimo-aleph-one: weight-at-most-c = true
public theorem certc76069a2f183b0c9 : TopologyByExample.WeightAtMostContinuum (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) :=
    TopologyByExample.Fortissimo.weightAtMostContinuum (TopologyByExample.FortissimoCardinalities.alephOne_cardinal.trans_le Cardinal.aleph_one_le_continuum)
-- fortissimo-aleph-one: well-based = true
public theorem cert2003b011379b07d4 : TopologyByExample.RadialMore.WellBased (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) :=
    TopologyByExample.RadialMore.fort
-- fortissimo-aleph-one: countable-pi-character = false
public theorem cert0bf7b4dde844e9ac : ¬(TopologyByExample.CountablePiCharacter (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.fortissimo_one_piCharacter.ge))
-- Result fortissimo-aleph-one/cardinality: Cardinality
noncomputable example := @TopologyByExample.FortissimoCardinalities.alephOne_cardinal
assert_standard_axioms TopologyByExample.FortissimoCardinalities.alephOne_cardinal
-- fortissimo-aleph-two
noncomputable example : TopologicalSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephTwo) := inferInstance
-- member fortissimo-aleph-two of fortissimo-spaces: hypothesis uncountable; witness X := TopologyByExample.FortissimoCardinalities.AlephTwo
example : Uncountable TopologyByExample.FortissimoCardinalities.AlephTwo :=
    TopologyByExample.FortissimoCardinalities.alephTwo_uncountable
-- fortissimo-aleph-two: almost-discrete = true, from fortissimo-spaces/almost-discrete, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.AlmostDiscreteSpace (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.almostDiscreteSpace
-- fortissimo-aleph-two: anticompact = true, from fortissimo-spaces/anticompact, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.AnticompactSpace (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.anticompactSpace
-- fortissimo-aleph-two: countable-sets-closed = true, from fortissimo-spaces/countable-sets-closed, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.CountableSetsClosed (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.countableSetsClosed
-- fortissimo-aleph-two: lindelof = true, from fortissimo-spaces/lindelof, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    LindelofSpace (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.lindelofSpace
-- fortissimo-aleph-two: nonempty = true, from fortissimo-spaces/nonempty, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    Nonempty (TopologyByExample.Fortissimo X) := by
  exact inferInstance
-- fortissimo-aleph-two: countable-tightness = false, from fortissimo-spaces/not-countable-tightness, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.Fortissimo X)) := by
  exact TopologyByExample.FamilyMainClosures.fortissimo_not_countablyTightSpace
-- fortissimo-aleph-two: countable = false, from fortissimo-spaces/not-countable, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(Countable (TopologyByExample.Fortissimo X)) := by
  exact TopologyByExample.Fortissimo.not_countable
-- fortissimo-aleph-two: extremally-disconnected = false, from fortissimo-spaces/not-extremally-disconnected, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(ExtremallyDisconnected (TopologyByExample.Fortissimo X)) := by
  exact TopologyByExample.Fortissimo.not_extremallyDisconnected
-- fortissimo-aleph-two: p-space = true, from fortissimo-spaces/p-space, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.PSpace (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.p_space
-- fortissimo-aleph-two: radial = true, from fortissimo-spaces/radial, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.RadialSpace (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.radial
-- fortissimo-aleph-two: strategically-rothberger = true, from fortissimo-spaces/strategically-rothberger, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.CoverGames.Wins .point .one .history (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.CoverGames.fortissimo
-- fortissimo-aleph-two: zero-dimensional = true, from fortissimo-spaces/zero-dimensional, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    ZeroDimensionalSpace (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.zeroDimensionalSpace
-- fortissimo-aleph-two: cardinality-aleph-one = false
public theorem cert171ac43b80dbb6da : ¬(Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephTwo) = Cardinal.aleph 1) :=
    TopologyByExample.CardinalityAlephOne.ne_of_alephTwo TopologyByExample.FortissimoCardinalities.alephTwo_cardinal
-- fortissimo-aleph-two: cardinality-at-most-2-to-c = true
public theorem certbae6af6eeb7632f7 : Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephTwo) ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.FortissimoCardinalities.alephTwo_atMost
-- Case 1 of fortissimo-aleph-two/cardinality-c: continuum-aleph-two → cardinality-c = true
public theorem certfc9c6aa917338fb2 : (Cardinal.continuum.{0} = Cardinal.aleph 2) → (Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephTwo) = Cardinal.continuum) :=
    TopologyByExample.CardinalArithmeticCases.fortissimo_continuum
-- Case 2 of fortissimo-aleph-two/cardinality-c: ~continuum-aleph-two → cardinality-c = false
public theorem certff98b9b8a09a8599 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 2)) → (¬(Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephTwo) = Cardinal.continuum)) :=
    TopologyByExample.CardinalArithmeticCases.fortissimo_not_continuum
-- Case 1 of fortissimo-aleph-two/cardinality-less-than-c: continuum-above-aleph-two → cardinality-less-than-c = true
public theorem cert9e03b20a513f6574 : ((Cardinal.aleph 2 : Cardinal.{0}) < Cardinal.continuum) → (Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephTwo) < Cardinal.continuum) :=
    TopologyByExample.CardinalArithmeticCases.fortissimo_less
-- Case 2 of fortissimo-aleph-two/cardinality-less-than-c: ~continuum-above-aleph-two → cardinality-less-than-c = false
public theorem certa58650841af7c911 : (¬((Cardinal.aleph 2 : Cardinal.{0}) < Cardinal.continuum)) → (¬(Cardinal.mk (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephTwo) < Cardinal.continuum)) :=
    TopologyByExample.CardinalArithmeticCases.fortissimo_not_less
-- fortissimo-aleph-two: go-space = false
public theorem certd992a0ee638a5b9d : ¬(TopologyByExample.GeneralizedOrderedSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephTwo)) :=
    TopologyByExample.FortissimoCardinalities.not_generalizedOrdered
-- fortissimo-aleph-two: locally-orderable = false
public theorem cert1294365a08fff205 : ¬(TopologyByExample.LocallyOrderableSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephTwo)) :=
    TopologyByExample.LocalMore.fortissimo
-- fortissimo-aleph-two: well-based = false
public theorem certc5b348fc185cd2e1 : ¬(TopologyByExample.RadialMore.WellBased (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephTwo)) :=
    TopologyByExample.RadialMore.fortTwo
-- fortissimo-aleph-two: countable-pi-character = false
public theorem certb658685e99593f69 : ¬(TopologyByExample.CountablePiCharacter (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephTwo)) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.fortissimo_two_piCharacter.ge))
-- Result fortissimo-aleph-two/cardinality: Cardinality
noncomputable example := @TopologyByExample.FortissimoCardinalities.alephTwo_cardinal
assert_standard_axioms TopologyByExample.FortissimoCardinalities.alephTwo_cardinal
-- Result fortissimo-aleph-two/continuum-cardinality: When the cardinality is continuum
noncomputable example := @TopologyByExample.FortissimoCardinalities.alephTwo_continuum_iff
assert_standard_axioms TopologyByExample.FortissimoCardinalities.alephTwo_continuum_iff
-- Result fortissimo-aleph-two/less-than-continuum: When the cardinality is less than continuum
noncomputable example := @TopologyByExample.FortissimoCardinalities.alephTwo_less_iff
assert_standard_axioms TopologyByExample.FortissimoCardinalities.alephTwo_less_iff
-- fortissimo-two-to-c
noncomputable example : TopologicalSpace (TopologyByExample.Fortissimo (Set ℝ)) := inferInstance
-- member fortissimo-two-to-c of fortissimo-spaces: hypothesis uncountable; witness X := Set ℝ
example : Uncountable (Set ℝ) :=
    TopologyByExample.FortissimoTwoToC.uncountable
-- fortissimo-two-to-c: almost-discrete = true, from fortissimo-spaces/almost-discrete, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.AlmostDiscreteSpace (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.almostDiscreteSpace
-- fortissimo-two-to-c: anticompact = true, from fortissimo-spaces/anticompact, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.AnticompactSpace (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.anticompactSpace
-- fortissimo-two-to-c: countable-sets-closed = true, from fortissimo-spaces/countable-sets-closed, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.CountableSetsClosed (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.countableSetsClosed
-- fortissimo-two-to-c: lindelof = true, from fortissimo-spaces/lindelof, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    LindelofSpace (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.lindelofSpace
-- fortissimo-two-to-c: nonempty = true, from fortissimo-spaces/nonempty, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    Nonempty (TopologyByExample.Fortissimo X) := by
  exact inferInstance
-- fortissimo-two-to-c: countable-tightness = false, from fortissimo-spaces/not-countable-tightness, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.Fortissimo X)) := by
  exact TopologyByExample.FamilyMainClosures.fortissimo_not_countablyTightSpace
-- fortissimo-two-to-c: countable = false, from fortissimo-spaces/not-countable, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(Countable (TopologyByExample.Fortissimo X)) := by
  exact TopologyByExample.Fortissimo.not_countable
-- fortissimo-two-to-c: extremally-disconnected = false, from fortissimo-spaces/not-extremally-disconnected, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(ExtremallyDisconnected (TopologyByExample.Fortissimo X)) := by
  exact TopologyByExample.Fortissimo.not_extremallyDisconnected
-- fortissimo-two-to-c: p-space = true, from fortissimo-spaces/p-space, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.PSpace (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.p_space
-- fortissimo-two-to-c: radial = true, from fortissimo-spaces/radial, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.RadialSpace (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.radial
-- fortissimo-two-to-c: strategically-rothberger = true, from fortissimo-spaces/strategically-rothberger, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.CoverGames.Wins .point .one .history (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.CoverGames.fortissimo
-- fortissimo-two-to-c: zero-dimensional = true, from fortissimo-spaces/zero-dimensional, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    ZeroDimensionalSpace (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.zeroDimensionalSpace
-- fortissimo-two-to-c: cardinality-at-most-2-to-c = true
public theorem cert055b51087040e398 : Cardinal.mk (TopologyByExample.Fortissimo (Set ℝ)) ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.FortissimoTwoToC.atMost
-- fortissimo-two-to-c: cardinality-c = false
public theorem cert4b9ec82f3c8adb5c : ¬(Cardinal.mk (TopologyByExample.Fortissimo (Set ℝ)) = Cardinal.continuum) :=
    TopologyByExample.FortissimoTwoToC.not_continuum
-- fortissimo-two-to-c: cardinality-less-than-c = false
public theorem certf574aea8d266dbe5 : ¬(Cardinal.mk (TopologyByExample.Fortissimo (Set ℝ)) < Cardinal.continuum) :=
    TopologyByExample.FortissimoTwoToC.not_less
-- fortissimo-two-to-c: countable-pi-character = false
public theorem cert4f1eb36c204f7a6f : ¬(TopologyByExample.CountablePiCharacter (TopologyByExample.Fortissimo (Set ℝ))) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.fortissimo_power_piCharacter.ge))
-- fortissimo-two-to-c: cardinality-2-to-c = true
public theorem cert22397cabb641c969 : Cardinal.mk (TopologyByExample.Fortissimo (Set ℝ)) = 2 ^ Cardinal.continuum :=
    TopologyByExample.FortissimoTwoToC.cardinal
-- Result fortissimo-two-to-c/cardinality: Cardinality
noncomputable example := @TopologyByExample.FortissimoTwoToC.cardinal
assert_standard_axioms TopologyByExample.FortissimoTwoToC.cardinal
-- fortissimo-uncountable
noncomputable example : TopologicalSpace (TopologyByExample.Fortissimo ℝ) := inferInstance
-- member fortissimo-uncountable of fortissimo-spaces: hypothesis uncountable; witness X := ℝ
example : Uncountable ℝ :=
    inferInstance
-- fortissimo-uncountable: almost-discrete = true, from fortissimo-spaces/almost-discrete, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.AlmostDiscreteSpace (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.almostDiscreteSpace
-- fortissimo-uncountable: anticompact = true, from fortissimo-spaces/anticompact, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.AnticompactSpace (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.anticompactSpace
-- fortissimo-uncountable: countable-sets-closed = true, from fortissimo-spaces/countable-sets-closed, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.CountableSetsClosed (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.countableSetsClosed
-- fortissimo-uncountable: lindelof = true, from fortissimo-spaces/lindelof, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    LindelofSpace (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.lindelofSpace
-- fortissimo-uncountable: nonempty = true, from fortissimo-spaces/nonempty, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    Nonempty (TopologyByExample.Fortissimo X) := by
  exact inferInstance
-- fortissimo-uncountable: countable-tightness = false, from fortissimo-spaces/not-countable-tightness, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.Fortissimo X)) := by
  exact TopologyByExample.FamilyMainClosures.fortissimo_not_countablyTightSpace
-- fortissimo-uncountable: countable = false, from fortissimo-spaces/not-countable, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(Countable (TopologyByExample.Fortissimo X)) := by
  exact TopologyByExample.Fortissimo.not_countable
-- fortissimo-uncountable: extremally-disconnected = false, from fortissimo-spaces/not-extremally-disconnected, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(ExtremallyDisconnected (TopologyByExample.Fortissimo X)) := by
  exact TopologyByExample.Fortissimo.not_extremallyDisconnected
-- fortissimo-uncountable: p-space = true, from fortissimo-spaces/p-space, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.PSpace (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.p_space
-- fortissimo-uncountable: radial = true, from fortissimo-spaces/radial, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.RadialSpace (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.radial
-- fortissimo-uncountable: strategically-rothberger = true, from fortissimo-spaces/strategically-rothberger, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    TopologyByExample.CoverGames.Wins .point .one .history (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.CoverGames.fortissimo
-- fortissimo-uncountable: zero-dimensional = true, from fortissimo-spaces/zero-dimensional, for every parameter of the hypothesis
example (X : Type u) [h_uncountable : Uncountable X] :
    ZeroDimensionalSpace (TopologyByExample.Fortissimo X) := by
  exact TopologyByExample.Fortissimo.zeroDimensionalSpace
-- fortissimo-uncountable: cardinality-c = true
public theorem cert9562e59ba8bcbfde : Cardinal.mk (TopologyByExample.Fortissimo ℝ) = Cardinal.continuum :=
    TopologyByExample.RealCardinalities.option Cardinal.mk_real
-- fortissimo-uncountable: weight-at-most-c = true
public theorem cert7f73f0d0141ba500 : TopologyByExample.WeightAtMostContinuum (TopologyByExample.Fortissimo ℝ) :=
    TopologyByExample.Fortissimo.weightAtMostContinuum (by change Cardinal.mk (Option ℝ) ≤ Cardinal.continuum; rw [Cardinal.mk_option, Cardinal.mk_real, Cardinal.add_eq_left Cardinal.aleph0_le_continuum (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum)])
-- fortissimo-uncountable: countable-pi-character = false
public theorem certb515a74d90175cd8 : ¬(TopologyByExample.CountablePiCharacter (TopologyByExample.Fortissimo ℝ)) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.fortissimo_real_piCharacter.ge))
-- golomb-space
noncomputable example : TopologicalSpace TopologyByExample.GolombSpace := inferInstance
-- golomb-space: biconnected = false
public theorem cert9088d646679c3337 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.GolombSpace) :=
    TopologyByExample.GolombSpace.not_biconnected
-- golomb-space: connected = true
public theorem cert7a763429a7d5e186 : PreconnectedSpace TopologyByExample.GolombSpace :=
    inferInstance
-- golomb-space: countable-endomorphisms = false
public theorem certcf0370b619000e3a : ¬(TopologyByExample.CountableEndomorphisms TopologyByExample.GolombSpace) :=
    TopologyByExample.MoreEndomorphisms.golomb
-- golomb-space: countable = true
public theorem cert6f405934f70cdc82 : Countable TopologyByExample.GolombSpace :=
    inferInstance
-- golomb-space: first-countable = true
public theorem certa41226a858c642a8 : FirstCountableTopology TopologyByExample.GolombSpace :=
    inferInstance
-- golomb-space: fixed-point-property = false
public theorem certf1b17273e6309214 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.GolombSpace) :=
    TopologyByExample.ArithProgSpace.not_fixedPointProperty
-- golomb-space: has-cut-point = false
public theorem cert106c3f6528ed2bba : ¬(TopologyByExample.HasCutPoint TopologyByExample.GolombSpace) :=
    TopologyByExample.CutMore.golomb
-- golomb-space: has-isolated-point = false
public theorem cert2fb9f608d2a94158 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.GolombSpace) :=
    TopologyByExample.GolombSpace.not_hasIsolatedPoint
-- golomb-space: homogeneous = false
public theorem cert102fb332fb85be26 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.GolombSpace) :=
    TopologyByExample.GolombSpace.not_homogeneous
-- golomb-space: locally-connected = false
public theorem cert65bcf523fd8242bf : ¬(LocallyConnectedSpace TopologyByExample.GolombSpace) :=
    TopologyByExample.GolombSpace.not_locallyConnectedSpace
-- golomb-space: locally-metrizable = false
public theorem cert14a6c061d0ca79a8 : ¬(TopologyByExample.LocallyMetrizableSpace TopologyByExample.GolombSpace) :=
    TopologyByExample.LocalMore.golomb
-- golomb-space: semiregular = true
public theorem cert150fd3c164371369 : TopologyByExample.SemiregularSpace TopologyByExample.GolombSpace :=
    TopologyByExample.GolombSpace.instSemiregularSpace
-- golomb-space: t2 = true
public theorem cert6498a99cd596b393 : T2Space TopologyByExample.GolombSpace :=
    inferInstance
-- golomb-space: urysohn = false
public theorem certbfb6681df78ad7a1 : ¬(T25Space TopologyByExample.GolombSpace) :=
    TopologyByExample.GolombSpace.not_t25Space
-- Result golomb-space/multiples-in-closure: The closure of a progression contains the multiples of its modulus
noncomputable example := @TopologyByExample.GolombSpace.mem_closure_prog_of_dvd
assert_standard_axioms TopologyByExample.GolombSpace.mem_closure_prog_of_dvd
-- Result golomb-space/closures-meet: The closures of any two nonempty open sets meet
noncomputable example := @TopologyByExample.GolombSpace.closure_inter_closure_nonempty
assert_standard_axioms TopologyByExample.GolombSpace.closure_inter_closure_nonempty
-- Result golomb-space/regular-open-progressions: Basic progressions whose modulus is not $2$ modulo $4$ are regular open
noncomputable example := @TopologyByExample.GolombSpace.isRegularOpen_prog
assert_standard_axioms TopologyByExample.GolombSpace.isRegularOpen_prog
-- Result golomb-space/odd-connected-sets: Every connected set of odd numbers has at most one point
noncomputable example := @TopologyByExample.GolombSpace.subsingleton_of_isPreconnected
assert_standard_axioms TopologyByExample.GolombSpace.subsingleton_of_isPreconnected
-- Result golomb-space/sets-meeting-all-progressions: A set meeting every residue class is connected
noncomputable example := @TopologyByExample.ArithProgSpace.isPreconnected_of_meets_progressions
assert_standard_axioms TopologyByExample.ArithProgSpace.isPreconnected_of_meets_progressions
-- Condition nonempty of golomb-space
public theorem cert8086a6b21bc88f5b : Nonempty TopologyByExample.GolombSpace :=
    inferInstance
-- half-disc
noncomputable example : TopologicalSpace TopologyByExample.HalfDisc := inferInstance
-- half-disc: baire = true
public theorem certa4f85450e5e9032b : BaireSpace TopologyByExample.HalfDisc :=
    TopologyByExample.HalfDisc.baireSpace
-- half-disc: cardinality-c = true
public theorem cert47dbb7085d653412 : Cardinal.mk TopologyByExample.HalfDisc = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.halfDisc
-- half-disc: closed-discrete-continuum = true
public theorem cert7dd8fe2c8f9e44d2 : ∃ s : Set TopologyByExample.HalfDisc, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.HalfDisc.exists_closed_discrete_continuum_le
-- half-disc: countably-metacompact = true
public theorem certd91e96e179020323 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HalfDisc :=
    TopologyByExample.HalfDisc.countablyMetacompactSpace
-- half-disc: first-countable = true
public theorem cert53ac87bdb5ef1bdd : FirstCountableTopology TopologyByExample.HalfDisc :=
    TopologyByExample.HalfDisc.firstCountableTopology
-- half-disc: has-countable-dispersion-set = false
public theorem cert5b3fb119d317c233 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HalfDisc) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.halfDisc_not_hasCountableDispersionSet
-- half-disc: locally-arc-connected = true
public theorem certbd9ccd4d1a800539 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HalfDisc :=
    TopologyByExample.HalfDisc.locallyArcConnectedSpace
-- half-disc: locally-metrizable = true
public theorem cert507e642ceee31a0c : TopologyByExample.LocallyMetrizableSpace TopologyByExample.HalfDisc :=
    TopologyByExample.LocalMore.half_disc
-- half-disc: path-connected = true
public theorem certb42772821fb7e820 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HalfDisc :=
    TopologyByExample.HalfDisc.pathPreconnectedSpace
-- half-disc: pseudocompact = false
public theorem cert48cef43e41d323e4 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.HalfDisc) :=
    TopologyByExample.HalfDisc.not_pseudocompactSpace
-- half-disc: semiregular = false
public theorem cert52b840995844d392 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.HalfDisc) :=
    TopologyByExample.HalfDisc.not_semiregularSpace
-- half-disc: separable = true
public theorem cert3e052602439a4b2e : TopologicalSpace.SeparableSpace TopologyByExample.HalfDisc :=
    TopologyByExample.HalfDisc.separableSpace
-- half-disc: submetrizable = true
public theorem cert5e6ac04aa551ff2c : TopologyByExample.SubmetrizableSpace TopologyByExample.HalfDisc :=
    TopologyByExample.HalfDisc.submetrizableSpace
-- Result half-disc/finer-than-euclidean: The topology is finer than the Euclidean topology
noncomputable example := @TopologyByExample.HalfDisc.continuous_toPlane
assert_standard_axioms TopologyByExample.HalfDisc.continuous_toPlane
-- Result half-disc/open-half-plane-euclidean: The open half-plane is an open Euclidean subspace
noncomputable example := @TopologyByExample.HalfDisc.isOpenEmbedding_ofUpper
assert_standard_axioms TopologyByExample.HalfDisc.isOpenEmbedding_ofUpper
-- Result half-disc/axis-closed-discrete: The axis is closed, discrete, of cardinality continuum
noncomputable example := @TopologyByExample.HalfDisc.isClosed_discreteTopology_mk_axis
assert_standard_axioms TopologyByExample.HalfDisc.isClosed_discreteTopology_mk_axis
-- Condition nonempty of half-disc
public theorem certfea66e3230023099 : Nonempty TopologyByExample.HalfDisc :=
    inferInstance
-- hawaiian-earring
noncomputable example : TopologicalSpace TopologyByExample.HawaiianEarring := inferInstance
-- hawaiian-earring: compact = true
public theorem certac6d45490439e32f : CompactSpace TopologyByExample.HawaiianEarring :=
    TopologyByExample.HawaiianEarring.instCompactSpace
-- hawaiian-earring: contractible = false
public theorem certe4a69c2e1a383d63 : ¬(ContractibleSpace TopologyByExample.HawaiianEarring) :=
    TopologyByExample.PolishSpaces.hawaiianEarring_not_contractible
-- hawaiian-earring: cw-complex = false
public theorem cert22160d7bb76a27b7 : ¬(TopologyByExample.CWComplexSpace TopologyByExample.HawaiianEarring) :=
    TopologyByExample.CWComplexes.hawaiianEarring_not_cw
-- hawaiian-earring: embeddable-in-euclidean-space = true
public theorem cert6282045efa2a3a86 : TopologyByExample.EuclideanEmbeddable TopologyByExample.HawaiianEarring :=
    TopologyByExample.EuclideanEmbeddable.planar
-- hawaiian-earring: embeddable-in-real-line = false
public theorem certd354480f91a2044a : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HawaiianEarring) :=
    TopologyByExample.PolishSpaces.hawaiianEarring_not_embeddableInRealLine
-- hawaiian-earring: finite = false
public theorem cert49d4d5236507afad : ¬(Finite TopologyByExample.HawaiianEarring) :=
    TopologyByExample.HawaiianEarring.not_finite
-- hawaiian-earring: finitely-many-orbits = true
public theorem certf6f7f7fd4bc1ce07 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.HawaiianEarring :=
    TopologyByExample.HomeoGroups.earring_finitelyManyOrbits
-- hawaiian-earring: fixed-point-property = false
public theorem cert6b01961a20d61b36 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.HawaiianEarring) :=
    TopologyByExample.PolishSpaces.hawaiianEarring_not_fixedPointProperty
-- hawaiian-earring: has-countable-dispersion-set = true
public theorem certc011b556e0535260 : TopologyByExample.HasCountableDispersionSet TopologyByExample.HawaiianEarring :=
    TopologyByExample.PolishSpaces.hawaiianEarring_hasCountableDispersionSet
-- hawaiian-earring: has-cut-point = true
public theorem certced541227bea0c9b : TopologyByExample.HasCutPoint TopologyByExample.HawaiianEarring :=
    TopologyByExample.CutMore.earring
-- hawaiian-earring: homogeneous = false
public theorem cert9ea6bd4f5203fbda : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.HawaiianEarring) :=
    TopologyByExample.PolishSpaces.hawaiianEarring_not_homogeneous
-- hawaiian-earring: linearly-orderable = false
public theorem cert1366bb98fb6f384d : ¬(∃ o : LinearOrder TopologyByExample.HawaiianEarring, @OrderTopology TopologyByExample.HawaiianEarring _ o.toPreorder) :=
    TopologyByExample.CompactHausdorff.hawaiianEarring_not_linearlyOrderable
-- hawaiian-earring: locally-arc-connected = true
public theorem cert1f050bb1ddfa7dbc : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HawaiianEarring :=
    TopologyByExample.HawaiianEarring.locallyArcConnectedSpace
-- hawaiian-earring: metrizable = true
public theorem certfd06231a24329e2f : TopologicalSpace.MetrizableSpace TopologyByExample.HawaiianEarring :=
    TopologyByExample.HawaiianEarring.metrizableSpace
-- hawaiian-earring: path-connected = true
public theorem certbd5352bcba6ddbc8 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HawaiianEarring :=
    TopologyByExample.HawaiianEarring.pathPreconnectedSpace
-- hawaiian-earring: rigid = false
public theorem cert4e18c62ed7e9aec0 : ¬(TopologyByExample.RigidSpace TopologyByExample.HawaiianEarring) :=
    TopologyByExample.PolishSpaces.hawaiianEarring_not_rigid
-- hawaiian-earring: semilocally-simply-connected = false
public theorem certf733b48ba7a859ed : ¬(TopologyByExample.LocalHomotopy.SemiSimple (TopologyByExample.HawaiianEarring)) :=
    TopologyByExample.HomotopyMore.earring
-- Result hawaiian-earring/circles-converge: The circles converge to the origin
noncomputable example := @TopologyByExample.Earring.eventually_circle_subset
assert_standard_axioms TopologyByExample.Earring.eventually_circle_subset
-- Result hawaiian-earring/inversion: Inversion straightens the circles
noncomputable example := @TopologyByExample.Earring.inversion_fst
assert_standard_axioms TopologyByExample.Earring.inversion_fst
-- Condition nonempty of hawaiian-earring
public theorem cert939e764457f76ed7 : Nonempty TopologyByExample.HawaiianEarring :=
    inferInstance
-- helly-mod-double-arrow
noncomputable example : TopologicalSpace TopologyByExample.HellyModDoubleArrow.Space := inferInstance
-- helly-mod-double-arrow: cardinality-at-most-c = true
public theorem cert91edee12d9783c77 : Cardinal.mk TopologyByExample.HellyModDoubleArrow.Space ≤ Cardinal.continuum :=
    TopologyByExample.HellyModDoubleArrow.cardinalityAtMostContinuum
-- helly-mod-double-arrow: compact = true
public theorem cert4e46e614ca685253 : CompactSpace TopologyByExample.HellyModDoubleArrow.Space :=
    TopologyByExample.HellyModDoubleArrow.compactSpace
-- helly-mod-double-arrow: completely-normal = false
public theorem certbb32a6d6a9d2adbf : ¬(CompletelyNormalSpace TopologyByExample.HellyModDoubleArrow.Space) :=
    TopologyByExample.HellyModDoubleArrow.not_completelyNormalSpace
-- helly-mod-double-arrow: connected = true
public theorem certab353a02737ce9ef : PreconnectedSpace TopologyByExample.HellyModDoubleArrow.Space :=
    TopologyByExample.HellyModDoubleArrow.preconnectedSpace
-- helly-mod-double-arrow: first-countable = false
public theorem cert17884036ed797415 : ¬(FirstCountableTopology TopologyByExample.HellyModDoubleArrow.Space) :=
    TopologyByExample.HellyModDoubleArrow.not_firstCountableTopology
-- helly-mod-double-arrow: frechet-urysohn = true
public theorem certc73061fdff354466 : FrechetUrysohnSpace TopologyByExample.HellyModDoubleArrow.Space :=
    TopologyByExample.HellyModDoubleArrow.frechetUrysohnSpace
-- helly-mod-double-arrow: has-countable-dispersion-set = false
public theorem certff5cd57daef4c859 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HellyModDoubleArrow.Space) :=
    TopologyByExample.MediumCluster3MainClosures.hellyModDoubleArrow_not_hasCountableDispersionSet
-- helly-mod-double-arrow: hereditarily-separable = false
public theorem cert504bcedf1b9d2ea2 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.HellyModDoubleArrow.Space) :=
    TopologyByExample.HellyModDoubleArrow.not_hereditarilySeparableSpace
-- helly-mod-double-arrow: locally-path-connected = true
public theorem cert5b1fa2ca0003e666 : LocallyPathConnectedSpace TopologyByExample.HellyModDoubleArrow.Space :=
    TopologyByExample.MediumCluster3MainClosures.hellyModDoubleArrow_locallyPathConnectedSpace
-- helly-mod-double-arrow: separable = true
public theorem certb5413d5e93275ede : TopologicalSpace.SeparableSpace TopologyByExample.HellyModDoubleArrow.Space :=
    TopologyByExample.HellyModDoubleArrow.separableSpace
-- helly-mod-double-arrow: t2 = true
public theorem cert4e9ff0bdd5037421 : T2Space TopologyByExample.HellyModDoubleArrow.Space :=
    TopologyByExample.HellyModDoubleArrow.t2Space
-- helly-mod-double-arrow: weight-at-most-c = true
public theorem certf2ed10b88bfa4a84 : TopologyByExample.WeightAtMostContinuum TopologyByExample.HellyModDoubleArrow.Space :=
    TopologyByExample.HellyModDoubleArrow.weightAtMostContinuum
-- Condition nonempty of helly-mod-double-arrow
public theorem certbbd1d809c66f1e77 : Nonempty TopologyByExample.HellyModDoubleArrow.Space :=
    TopologyByExample.HellyModDoubleArrow.nonempty
-- Condition nontrivial of helly-mod-double-arrow
public theorem certdace3d9d2aaa4043 : Nontrivial TopologyByExample.HellyModDoubleArrow.Space :=
    TopologyByExample.HellyModDoubleArrow.nontrivial
-- johnstone-dcpo
noncomputable example : TopologicalSpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
-- johnstone-dcpo: baire = false
public theorem cert7b65757a0231cd51 : ¬(BaireSpace TopologyByExample.JohnstoneDcpoSpace) :=
    TopologyByExample.johnstoneDcpo_not_baireSpace
-- johnstone-dcpo: coherent = true
public theorem cert0437fc66828e95f0 : TopologyByExample.CoherentSpace TopologyByExample.JohnstoneDcpoSpace :=
    TopologyByExample.johnstoneDcpo_coherentSpace
-- johnstone-dcpo: compact = false
public theorem cert725d1cdc3833795c : ¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace) :=
    TopologyByExample.JohnstoneDcpoSpace.not_compactSpace
-- johnstone-dcpo: core-compact = false
public theorem cert132af619d157dd53 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.JohnstoneDcpoSpace) :=
    TopologyByExample.JohnstoneDcpoSpace.not_coreCompactSpace
-- johnstone-dcpo: countable = true
public theorem cert7816a7ba9dddd9ba : Countable TopologyByExample.JohnstoneDcpoSpace :=
    inferInstance
-- johnstone-dcpo: countably-metacompact = false
public theorem cert30e125be88727a94 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.JohnstoneDcpoSpace) :=
    TopologyByExample.johnstoneDcpoSpace_not_countablyMetacompactSpace
-- johnstone-dcpo: d-space = true
public theorem cert071fd147102550f9 : TopologyByExample.DSpace TopologyByExample.JohnstoneDcpoSpace :=
    inferInstance
-- johnstone-dcpo: finite = false
public theorem cert8384a2751e39a075 : ¬(Finite TopologyByExample.JohnstoneDcpoSpace) :=
    TopologyByExample.JohnstoneDcpoSpace.not_finite
-- johnstone-dcpo: first-countable = false
public theorem cert43377ea8747955df : ¬(FirstCountableTopology TopologyByExample.JohnstoneDcpoSpace) :=
    TopologyByExample.JohnstoneDcpoSpace.not_firstCountableTopology
-- johnstone-dcpo: frechet-urysohn = false
public theorem cert35903fbafbd7d3b3 : ¬(FrechetUrysohnSpace TopologyByExample.JohnstoneDcpoSpace) :=
    TopologyByExample.johnstoneDcpoSpace_not_frechetUrysohnSpace
-- johnstone-dcpo: has-dispersion-point = false
public theorem cert39471277ca5fa030 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.JohnstoneDcpoSpace) :=
    TopologyByExample.johnstoneDcpoSpace_not_hasDispersionPoint
-- johnstone-dcpo: hyperconnected = true
public theorem certa507ceb020f3b594 : PreirreducibleSpace TopologyByExample.JohnstoneDcpoSpace :=
    TopologyByExample.JohnstoneDcpoSpace.preirreducibleSpace
-- johnstone-dcpo: limit-point-compact = false
public theorem certe4f8e2624fa2301c : ¬(∀ s : Set TopologyByExample.JohnstoneDcpoSpace, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.johnstoneDcpoSpace_not_limitPointCompact
-- johnstone-dcpo: locally-path-connected = true
public theorem cert691f51f42b118ab5 : LocallyPathConnectedSpace TopologyByExample.JohnstoneDcpoSpace :=
    TopologyByExample.johnstoneDcpoSpace_locallyPathConnectedSpace
-- johnstone-dcpo: scott = true
public theorem certec8e78ba2096bfe6 : TopologyByExample.ScottTopologySpace TopologyByExample.JohnstoneDcpoSpace :=
    inferInstance
-- johnstone-dcpo: t-d = false
public theorem cert51c75f6f50a4502d : ¬(TopologyByExample.TDSpace TopologyByExample.JohnstoneDcpoSpace) :=
    TopologyByExample.JohnstoneDcpoSpace.not_tdSpace
-- johnstone-dcpo: t0 = true
public theorem certfa689096410ca975 : T0Space TopologyByExample.JohnstoneDcpoSpace :=
    inferInstance
-- johnstone-dcpo: weakly-locally-compact = false
public theorem cert9d484d8491ff6db7 : ¬(WeaklyLocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace) :=
    TopologyByExample.johnstoneDcpoSpace_not_weaklyLocallyCompactSpace
-- johnstone-dcpo: well-filtered = false
public theorem certe0d86a9cbe5547d5 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.JohnstoneDcpoSpace) :=
    TopologyByExample.JohnstoneDcpoSpace.not_wellFilteredSpace
-- Condition nonempty of johnstone-dcpo
public theorem cert3f0c3a2c6444e838 : Nonempty TopologyByExample.JohnstoneDcpoSpace :=
    inferInstance
-- khalimsky-line
noncomputable example : TopologicalSpace TopologyByExample.KhalimskyLine := inferInstance
-- khalimsky-line: alexandrov = true
public theorem cert9667e399fac2b95d : AlexandrovDiscrete TopologyByExample.KhalimskyLine :=
    inferInstance
-- khalimsky-line: anticompact = true
public theorem cert0dbf8d7f1c33e83e : TopologyByExample.AnticompactSpace TopologyByExample.KhalimskyLine :=
    TopologyByExample.TailCleanupMainClosures.khalimskyLine_anticompactSpace
-- khalimsky-line: biconnected = false
public theorem cert5dabb6594228451e : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) :=
    TopologyByExample.KhalimskyLine.not_biconnected
-- khalimsky-line: coherent = true
public theorem cert0114aca949a6b72c : TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine :=
    TopologyByExample.DomainTheorySeedValues.khalimskyLine_coherentSpace
-- khalimsky-line: connected = true
public theorem certbab2eb3e738d8178 : PreconnectedSpace TopologyByExample.KhalimskyLine :=
    TopologyByExample.KhalimskyLine.preconnectedSpace
-- khalimsky-line: contractible = true
public theorem cert7daedca0ceded7a6 : ContractibleSpace TopologyByExample.KhalimskyLine :=
    TopologyByExample.HomotopyMore.khalimsky
-- khalimsky-line: countable = true
public theorem certe191a100341e5e93 : Countable TopologyByExample.KhalimskyLine :=
    inferInstance
-- khalimsky-line: cut-point-space = true
public theorem cert9cda1d096435470a : TopologyByExample.CutPointSpace TopologyByExample.KhalimskyLine :=
    TopologyByExample.CutMore.khalimsky
-- khalimsky-line: d-space = true
public theorem cert07a8e04a1bc26d58 : TopologyByExample.DSpace TopologyByExample.KhalimskyLine :=
    TopologyByExample.DomainTheorySeedValues.khalimskyLine_dSpace
-- khalimsky-line: fixed-point-property = false
public theorem cert7f491489ed730ac7 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.KhalimskyLine) :=
    TopologyByExample.KhalimskyLine.not_fixedPointProperty
-- khalimsky-line: has-closed-point = true
public theorem cert148686acc3dc7da2 : TopologyByExample.HasClosedPoint TopologyByExample.KhalimskyLine :=
    TopologyByExample.KhalimskyLine.hasClosedPoint
-- khalimsky-line: limit-point-compact = false
public theorem certfeab9436d7da704e : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.KhalimskyLine.not_limitPointCompact
-- khalimsky-line: locally-finite = true
public theorem cert1cea1db38d7d3031 : TopologyByExample.LocallyFiniteSpace TopologyByExample.KhalimskyLine :=
    TopologyByExample.KhalimskyLine.locallyFinite
-- khalimsky-line: locally-relatively-compact = true
public theorem cert246cda3c6576c33e : TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.KhalimskyLine :=
    TopologyByExample.KhalimskyLine.locallyRelativelyCompactSpace
-- khalimsky-line: paracompact = true
public theorem cert391235f4b0ebb8b0 : ParacompactSpace TopologyByExample.KhalimskyLine :=
    TopologyByExample.KhalimskyLine.paracompactSpace
-- khalimsky-line: scattered = true
public theorem certf5909043767aac4e : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine :=
    TopologyByExample.KhalimskyLine.scatteredSpace
-- khalimsky-line: semiregular = true
public theorem cert3be4368cc34e1a60 : TopologyByExample.SemiregularSpace TopologyByExample.KhalimskyLine :=
    TopologyByExample.KhalimskyLine.semiregularSpace
-- Result khalimsky-line/cut-points: Every point is a cut point
noncomputable example := @TopologyByExample.KhalimskyLine.not_isPreconnected_compl_singleton
assert_standard_axioms TopologyByExample.KhalimskyLine.not_isPreconnected_compl_singleton
-- Condition nonempty of khalimsky-line
public theorem certaa7fc216a58a7d7d : Nonempty TopologyByExample.KhalimskyLine :=
    inferInstance
-- khalimsky-sequence-interval
noncomputable example : TopologicalSpace TopologyByExample.KhalimskySequenceInterval := inferInstance
-- khalimsky-sequence-interval: cardinality-c = true
public theorem certddd2817f26325f22 : Cardinal.mk TopologyByExample.KhalimskySequenceInterval = Cardinal.continuum :=
    TopologyByExample.MediumCluster5MainClosures.KhalimskySequenceIntervalClosures.mk_eq_continuum
-- khalimsky-sequence-interval: coherent = true
public theorem certf1dbb7cabeea64df : TopologyByExample.CoherentSpace TopologyByExample.KhalimskySequenceInterval :=
    TopologyByExample.MediumCluster5MainClosures.KhalimskySequenceIntervalClosures.coherentSpace
-- khalimsky-sequence-interval: connected = true
public theorem certfeab54b0e59cece5 : PreconnectedSpace TopologyByExample.KhalimskySequenceInterval :=
    TopologyByExample.KhalimskySequenceInterval.preconnectedSpace
-- khalimsky-sequence-interval: frechet-urysohn = false
public theorem certc9655e877a15e350 : ¬(FrechetUrysohnSpace TopologyByExample.KhalimskySequenceInterval) :=
    TopologyByExample.MediumCluster5MainClosures.KhalimskySequenceIntervalClosures.not_frechetUrysohnSpace
-- khalimsky-sequence-interval: has-countable-dispersion-set = false
public theorem cert4c3b62869d1fa8a2 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.KhalimskySequenceInterval) :=
    TopologyByExample.MediumCluster5MainClosures.KhalimskySequenceIntervalClosures.not_hasCountableDispersionSet
-- khalimsky-sequence-interval: limit-point-compact = false
public theorem cert867fc51b37874605 : ¬(∀ s : Set TopologyByExample.KhalimskySequenceInterval, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.MediumCluster5MainClosures.KhalimskySequenceIntervalClosures.not_limitPointCompact
-- khalimsky-sequence-interval: lindelof = false
public theorem cert63de99e59f77220d : ¬(LindelofSpace TopologyByExample.KhalimskySequenceInterval) :=
    TopologyByExample.MediumCluster5MainClosures.KhalimskySequenceIntervalClosures.not_lindelofSpace
-- khalimsky-sequence-interval: paracompact = true
public theorem cert49224fc6afd8d44d : ParacompactSpace TopologyByExample.KhalimskySequenceInterval :=
    TopologyByExample.KhalimskySequenceInterval.paracompactSpace
-- khalimsky-sequence-interval: pseudocompact = true
public theorem cert710ec17039dd4fc8 : TopologyByExample.PseudocompactSpace TopologyByExample.KhalimskySequenceInterval :=
    TopologyByExample.MediumCluster5MainClosures.KhalimskySequenceIntervalClosures.pseudocompactSpace
-- khalimsky-sequence-interval: scattered = true
public theorem certe1979390a6301490 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskySequenceInterval :=
    TopologyByExample.KhalimskySequenceInterval.scatteredSpace
-- khalimsky-sequence-interval: semiregular = true
public theorem certe989aab6f9edc1e0 : TopologyByExample.SemiregularSpace TopologyByExample.KhalimskySequenceInterval :=
    TopologyByExample.MediumCluster5MainClosures.KhalimskySequenceIntervalClosures.semiregularSpace
-- khalimsky-sequence-interval: sequential = true
public theorem certf03de035330d9641 : SequentialSpace TopologyByExample.KhalimskySequenceInterval :=
    TopologyByExample.MediumCluster5MainClosures.KhalimskySequenceIntervalClosures.sequentialSpace
-- khalimsky-sequence-interval: strongly-connected = false
public theorem certbcd2eeea5b78e812 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskySequenceInterval) :=
    TopologyByExample.KhalimskySequenceInterval.not_stronglyConnectedSpace
-- khalimsky-sequence-interval: weakly-locally-compact = false
public theorem cert29d049fa3fd353a3 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KhalimskySequenceInterval) :=
    TopologyByExample.MediumCluster5MainClosures.KhalimskySequenceIntervalClosures.not_weaklyLocallyCompactSpace
-- Condition nonempty of khalimsky-sequence-interval
public theorem certd3594959d827e0b4 : Nonempty TopologyByExample.KhalimskySequenceInterval :=
    inferInstance
-- Condition nontrivial of khalimsky-sequence-interval
public theorem cert0f0e47aca50e298c : Nontrivial TopologyByExample.KhalimskySequenceInterval :=
    inferInstance
-- left-ray-omega-plus-one
noncomputable example : TopologicalSpace (Topology.WithUpper ((WithTop ℕ)ᵒᵈ)) := inferInstance
-- member left-ray-omega-plus-one of right-order-topologies: hypothesis countable, has-bot, has-top, reverse-well-ordered, nontrivial; witness X := (WithTop ℕ)ᵒᵈ
noncomputable example : LinearOrder ((WithTop ℕ)ᵒᵈ) := inferInstance
example : Countable ((WithTop ℕ)ᵒᵈ) :=
    inferInstanceAs (Countable (WithTop ℕ))
example : ∃ x : ((WithTop ℕ)ᵒᵈ), IsBot x :=
    ⟨⊥, isBot_bot⟩
example : ∃ x : ((WithTop ℕ)ᵒᵈ), IsTop x :=
    ⟨⊤, isTop_top⟩
example : WellFoundedGT ((WithTop ℕ)ᵒᵈ) :=
    inferInstance
example : Nontrivial ((WithTop ℕ)ᵒᵈ) :=
    inferInstanceAs (Nontrivial (WithTop ℕ))
-- left-ray-omega-plus-one: artinian = true, from right-order-topologies/artinian, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.ArtinianSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.artinian
-- left-ray-omega-plus-one: coherent = true, from right-order-topologies/coherent, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.CoherentSpace (Topology.WithUpper X) := by
  exact TopologyByExample.FamilyMainClosures.rightOrder_coherentSpace
-- left-ray-omega-plus-one: compact = true, from right-order-topologies/compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    CompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.compactSpace h_has_bot
-- left-ray-omega-plus-one: countable = true, from right-order-topologies/countable, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    Countable (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.countable
-- left-ray-omega-plus-one: first-countable = true, from right-order-topologies/first-countable, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    FirstCountableTopology (Topology.WithUpper X) := by
  have h_countable_cofinal_below : ∀ x : X, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z := by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]
  exact TopologyByExample.RightOrderTopologies.firstCountableTopology h_countable_cofinal_below
-- left-ray-omega-plus-one: has-generic-point = true, from right-order-topologies/has-generic-point, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.HasGenericPoint (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.hasGenericPoint h_has_top
-- left-ray-omega-plus-one: hereditarily-connected = true, from right-order-topologies/hereditarily-connected, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace
-- left-ray-omega-plus-one: locally-compact = true, from right-order-topologies/locally-compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    LocallyCompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.LocalMore.upper
-- left-ray-omega-plus-one: markov-rothberger = true, from right-order-topologies/markov-rothberger, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.CoverGames.Wins .point .one .current (Topology.WithUpper X) := by
  have h_nonempty : Nonempty X := ⟨h_has_bot.choose⟩
  have h_countable_coinitial : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]
  exact TopologyByExample.CoverGames.upper h_countable_coinitial
-- left-ray-omega-plus-one: nonempty = true, from right-order-topologies/nonempty, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    Nonempty (Topology.WithUpper X) := by
  have h_nonempty : Nonempty X := ⟨h_has_bot.choose⟩
  exact inferInstance
-- left-ray-omega-plus-one: subsingleton = false, from right-order-topologies/not-subsingleton, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    ¬(Subsingleton (Topology.WithUpper X)) := by
  exact TopologyByExample.RightOrderTopologies.not_subsingleton
-- left-ray-omega-plus-one: scattered = true, from right-order-topologies/scattered, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.ScatteredSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.scatteredSpace
-- left-ray-omega-plus-one: scott = true, from right-order-topologies/scott, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.ScottTopologySpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.scottTopologySpace
-- left-ray-omega-plus-one: second-category = true, from right-order-topologies/second-category, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    ¬ IsMeagre (Set.univ : Set (Topology.WithUpper X)) := by
  have h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s := by solve_by_elim only [Nonempty.intro h_has_top.choose, TopologyByExample.RightOrderTopologies.countableBounded_of_isTop h_has_top]
  exact TopologyByExample.RightOrderTopologies.not_isMeagre_univ h_countable_bounded
-- left-ray-omega-plus-one: t0 = true, from right-order-topologies/t0, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    T0Space (Topology.WithUpper X) := by
  exact inferInstance
-- left-ray-omega-plus-one: weakly-locally-compact = true, from right-order-topologies/weakly-locally-compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    WeaklyLocallyCompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace
-- left-ray-omega-plus-one: finite = false
public theorem cert6c1f323abe1f512f : ¬(Finite (Topology.WithUpper ((WithTop ℕ)ᵒᵈ))) :=
    TopologyByExample.LeftRayOmegaPlusOne.not_finite
-- line-with-doubled-rationals
noncomputable example : TopologicalSpace TopologyByExample.LineWithDoubledRationals := inferInstance
-- line-with-doubled-rationals: collectionwise-hausdorff = false
public theorem certdf8c8cd58088c0ed : ¬(TopologyByExample.CollectionwiseHausdorffSpace TopologyByExample.LineWithDoubledRationals) :=
    TopologyByExample.LineWithDoubledRationals.not_collectionwiseHausdorffSpace
-- line-with-doubled-rationals: countably-metacompact = false
public theorem cert7fba78c85463f4b7 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.LineWithDoubledRationals) :=
    TopologyByExample.LineWithDoubledRationals.not_countablyMetacompactSpace
-- line-with-doubled-rationals: hemicompact = true
public theorem certa2b4811f1fbdfbcd : TopologyByExample.CompactTests.Hemicompact TopologyByExample.LineWithDoubledRationals :=
    TopologyByExample.LineWithDoubledRationals.hemicompact
-- line-with-doubled-rationals: locally-compact = true
public theorem certfaad56cd121f96ca : LocallyCompactSpace TopologyByExample.LineWithDoubledRationals :=
    TopologyByExample.LineWithDoubledRationals.locallyCompactSpace
-- line-with-doubled-rationals: locally-one-euclidean = true
public theorem cert139e35b52e00e925 : TopologyByExample.LocalModels.Charts TopologyByExample.LineWithDoubledRationals ℝ :=
    TopologyByExample.LineWithDoubledRationals.charts
-- line-with-doubled-rationals: locally-relatively-compact = false
public theorem cert50921eb678229929 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.LineWithDoubledRationals) :=
    TopologyByExample.LineWithDoubledRationals.not_locallyRelativelyCompactSpace
-- line-with-doubled-rationals: second-countable = true
public theorem cert7ad5ebb5cc6c3fac : SecondCountableTopology TopologyByExample.LineWithDoubledRationals :=
    TopologyByExample.LineWithDoubledRationals.secondCountableTopology
-- line-with-doubled-rationals: symmetrizable = false
public theorem certafe7ffbc03772362 : ¬(TopologyByExample.Develop.Symmetrizable TopologyByExample.LineWithDoubledRationals) :=
    TopologyByExample.LineWithDoubledRationals.not_symmetrizable
-- line-with-doubled-rationals: t2 = false
public theorem certfabe3093e66bf29e : ¬(T2Space TopologyByExample.LineWithDoubledRationals) :=
    TopologyByExample.LineWithDoubledRationals.not_t2Space
-- line-with-doubled-rationals: cardinality-c = true
public theorem cert5e9500a08f361799 : Cardinal.mk TopologyByExample.LineWithDoubledRationals = Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.mk_doubledRationals
-- Condition nonempty of line-with-doubled-rationals
public theorem cert6d0fd56412dae25d : Nonempty TopologyByExample.LineWithDoubledRationals :=
    inferInstance
-- menger-non-sigma-compact-real-set-size-d
noncomputable example : TopologicalSpace TopologyByExample.SatSEMengerSet.MengerSetSpace := inferInstance
-- menger-non-sigma-compact-real-set-size-d: cardinality-at-most-c = true
public theorem cert87724b37445deb8d : Cardinal.mk TopologyByExample.SatSEMengerSet.MengerSetSpace ≤ Cardinal.continuum :=
    TopologyByExample.SatSEMengerSet.cardinal_le_continuum
-- menger-non-sigma-compact-real-set-size-d: menger = true
public theorem cert36de89ec04426c6b : TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.SatSEMengerSet.MengerSetSpace :=
    TopologyByExample.SatSEMengerSet.menger
-- menger-non-sigma-compact-real-set-size-d: metrizable = true
public theorem cert7b49109cca8db9c6 : TopologicalSpace.MetrizableSpace TopologyByExample.SatSEMengerSet.MengerSetSpace :=
    TopologyByExample.SatSEMengerSet.metrizableSpace
-- menger-non-sigma-compact-real-set-size-d: sigma-compact = false
public theorem certbc33bc4993517597 : ¬(SigmaCompactSpace TopologyByExample.SatSEMengerSet.MengerSetSpace) :=
    TopologyByExample.SatSEMengerSet.not_sigmaCompact
-- Condition nonempty of menger-non-sigma-compact-real-set-size-d
public theorem cert2f962c57149f82a6 : Nonempty TopologyByExample.SatSEMengerSet.MengerSetSpace :=
    inferInstance
-- misra-all-pairs-limit
noncomputable example : TopologicalSpace TopologyByExample.MisraAllPairs.Limit := inferInstance
-- misra-all-pairs-limit: biconnected = false
public theorem certb50d829b0f1b6192 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.MisraAllPairs.Limit) :=
    TopologyByExample.MisraAllPairs.not_biconnectedSpace
-- misra-all-pairs-limit: cardinality-at-most-2-to-c = true
public theorem cert2c2debcef4a8fba7 : Cardinal.mk TopologyByExample.MisraAllPairs.Limit ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OrdinalCardinalities.atMost TopologyByExample.MisraAllPairs.cardinality_limit
-- misra-all-pairs-limit: cardinality-at-most-c = true
public theorem certe34c2a91d057744b : Cardinal.mk TopologyByExample.MisraAllPairs.Limit ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.MisraAllPairs.cardinality_limit
-- Case 1 of misra-all-pairs-limit/cardinality-c: ch → cardinality-c = true
public theorem cert31f33392532292e3 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.MisraAllPairs.Limit = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.MisraAllPairs.cardinality_limit
-- Case 2 of misra-all-pairs-limit/cardinality-c: ~ch → cardinality-c = false
public theorem cert44b11612a0c8cf74 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.MisraAllPairs.Limit = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.MisraAllPairs.cardinality_limit
-- Case 1 of misra-all-pairs-limit/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem cert2450e4620c3c779f : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.MisraAllPairs.Limit < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.MisraAllPairs.cardinality_limit
-- Case 2 of misra-all-pairs-limit/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem cert645de0ba16825f1e : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.MisraAllPairs.Limit < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.MisraAllPairs.cardinality_limit
-- misra-all-pairs-limit: connected = true
public theorem cert38e64080277d3929 : PreconnectedSpace TopologyByExample.MisraAllPairs.Limit :=
    inferInstance
-- misra-all-pairs-limit: countable-chain-condition = false
public theorem certb3b7b89537a5ad78 : ¬(∀ S : Set (Set TopologyByExample.MisraAllPairs.Limit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MisraAllPairs.not_countableChainCondition
-- misra-all-pairs-limit: countably-paracompact = false
public theorem cert43b7d8291c3483db : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MisraAllPairs.Limit) :=
    TopologyByExample.MisraAllPairs.not_countablyParacompactSpace
-- misra-all-pairs-limit: locally-connected = false
public theorem cert74e47108de049552 : ¬(LocallyConnectedSpace TopologyByExample.MisraAllPairs.Limit) :=
    TopologyByExample.MisraAllPairs.not_locallyConnectedSpace
-- misra-all-pairs-limit: metacompact = true
public theorem cert9b2fa3cd80569be2 : TopologyByExample.MetacompactSpace TopologyByExample.MisraAllPairs.Limit :=
    inferInstance
-- misra-all-pairs-limit: p-space = true
public theorem cert6a46655b3e44d5a7 : TopologyByExample.PSpace TopologyByExample.MisraAllPairs.Limit :=
    inferInstance
-- misra-all-pairs-limit: second-category = false
public theorem cert3802a6785e26fac9 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.MisraAllPairs.Limit)) :=
    not_not_intro TopologyByExample.MisraAllPairs.isMeagre_univ
-- misra-all-pairs-limit: semiregular = true
public theorem cert8355cec9a8939377 : TopologyByExample.SemiregularSpace TopologyByExample.MisraAllPairs.Limit :=
    inferInstance
-- misra-all-pairs-limit: t2 = true
public theorem cert2b15057ed678a69d : T2Space TopologyByExample.MisraAllPairs.Limit :=
    inferInstance
-- misra-all-pairs-limit: urysohn = false
public theorem cert47cf658616f93105 : ¬(T25Space TopologyByExample.MisraAllPairs.Limit) :=
    TopologyByExample.MisraAllPairs.not_t25Space
-- Result misra-all-pairs-limit/cardinality: Cardinality
noncomputable example := @TopologyByExample.MisraAllPairs.cardinality_limit
assert_standard_axioms TopologyByExample.MisraAllPairs.cardinality_limit
-- Result misra-all-pairs-limit/closed-stages: Closed finite-stage embeddings
noncomputable example := @TopologyByExample.MisraAllPairs.isClosedEmbedding_toLimit
assert_standard_axioms TopologyByExample.MisraAllPairs.isClosedEmbedding_toLimit
-- Result misra-all-pairs-limit/connected-colour-classes: Two connected colour classes
noncomputable example := @TopologyByExample.MisraAllPairs.isConnected_colour_fibre
assert_standard_axioms TopologyByExample.MisraAllPairs.isConnected_colour_fibre
-- Result misra-all-pairs-limit/nowhere-dense-stages: Nowhere dense finite stages
noncomputable example := @TopologyByExample.MisraAllPairs.isNowhereDense_range_toLimit
assert_standard_axioms TopologyByExample.MisraAllPairs.isNowhereDense_range_toLimit
-- Result misra-all-pairs-limit/point-finite-extensions: Point-finite families extend to the limit
noncomputable example := @TopologyByExample.MisraAllPairs.finite_limitSet_support
assert_standard_axioms TopologyByExample.MisraAllPairs.finite_limitSet_support
-- Result misra-all-pairs-limit/regular-open-refinements: Regular open refinements with prescribed finite-stage trace
noncomputable example := @TopologyByExample.MisraAllPairs.exists_regularOpen_refinement
assert_standard_axioms TopologyByExample.MisraAllPairs.exists_regularOpen_refinement
-- Condition nonempty of misra-all-pairs-limit
public theorem certec938c05e8af2b33 : Nonempty TopologyByExample.MisraAllPairs.Limit :=
    inferInstance
-- noetherian-mad
noncomputable example : TopologicalSpace TopologyByExample.NoetherianMAD.Space := inferInstance
-- noetherian-mad: biconnected = false
public theorem certc847096366c3cc02 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.NoetherianMAD.Space) :=
    TopologyByExample.MediumCluster10.noetherianMAD_not_biconnectedSpace
-- noetherian-mad: countable = true
public theorem cert042e715fba4bb006 : Countable TopologyByExample.NoetherianMAD.Space :=
    TopologyByExample.NoetherianMAD.countable
-- noetherian-mad: hyperconnected = true
public theorem cert9dbfb37263ebad98 : PreirreducibleSpace TopologyByExample.NoetherianMAD.Space :=
    TopologyByExample.MediumCluster10.noetherianMAD_preirreducibleSpace
-- noetherian-mad: noetherian = true
public theorem certc93e70604cfc7aee : TopologicalSpace.NoetherianSpace TopologyByExample.NoetherianMAD.Space :=
    TopologyByExample.NoetherianMAD.noetherianSpace
-- noetherian-mad: sequential = false
public theorem cert39ae017c8bc4895c : ¬(SequentialSpace TopologyByExample.NoetherianMAD.Space) :=
    TopologyByExample.NoetherianMAD.not_sequentialSpace
-- noetherian-mad: t1 = true
public theorem cert25cbf8a8cfa2cbbd : T1Space TopologyByExample.NoetherianMAD.Space :=
    TopologyByExample.NoetherianMAD.t1Space
-- noetherian-mad: unique-sequential-limits = false
public theorem cert10c5e301b931b254 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.NoetherianMAD.Space) :=
    TopologyByExample.MediumCluster10.noetherianMAD_not_uniqueSequentialLimitsSpace
-- noetherian-mad: countable-pi-weight = false
public theorem certafb0abc4a72a05ec : ¬(TopologyByExample.CountablePiWeight TopologyByExample.NoetherianMAD.Space) :=
    mt TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.noetherianMAD_piWeight))
-- omega-one-doubled-limits
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneDoubledLimits := inferInstance
-- omega-one-doubled-limits: collectionwise-hausdorff = false
public theorem certf848a14d6e65b9ee : ¬(TopologyByExample.CollectionwiseHausdorffSpace TopologyByExample.OmegaOneDoubledLimits) :=
    TopologyByExample.OmegaOneDoubledLimits.not_collectionwiseHausdorffSpace
-- omega-one-doubled-limits: countably-metacompact = false
public theorem certe70007e98ae22b55 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOneDoubledLimits) :=
    TopologyByExample.OmegaOneDoubledLimits.not_countablyMetacompactSpace
-- omega-one-doubled-limits: finitely-many-orbits = false
public theorem certef66c19cc9ce5657 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneDoubledLimits) :=
    TopologyByExample.OmegaOneDoubledLimits.not_finitelyManyOrbitsSpace
-- omega-one-doubled-limits: locally-countable = true
public theorem cert4fea5fa3c8abcaf1 : TopologyByExample.LocallyCountableSpace TopologyByExample.OmegaOneDoubledLimits :=
    TopologyByExample.OmegaOneDoubledLimits.locallyCountableSpace
-- omega-one-doubled-limits: locally-metrizable = true
public theorem cert847664e406594cac : TopologyByExample.LocallyMetrizableSpace TopologyByExample.OmegaOneDoubledLimits :=
    TopologyByExample.OmegaOneDoubledLimits.locallyMetrizableSpace
-- omega-one-doubled-limits: scattered = true
public theorem certefabc2aca47ad8a8 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneDoubledLimits :=
    TopologyByExample.OmegaOneDoubledLimits.scatteredSpace
-- omega-one-doubled-limits: t2 = false
public theorem cert023b11c2fb6540ac : ¬(T2Space TopologyByExample.OmegaOneDoubledLimits) :=
    TopologyByExample.OmegaOneDoubledLimits.not_t2Space
-- Condition nonempty of omega-one-doubled-limits
public theorem cert54cfaa72ab7cafb5 : Nonempty TopologyByExample.OmegaOneDoubledLimits :=
    inferInstance
-- Condition nontrivial of omega-one-doubled-limits
public theorem cert6bad25fd8b28ad71 : Nontrivial TopologyByExample.OmegaOneDoubledLimits :=
    inferInstance
-- omega-one-two-copies-alexandrov
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace := inferInstance
-- omega-one-two-copies-alexandrov: alexandrov = true
public theorem cert0da567f5a26b4672 : AlexandrovDiscrete TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
    TopologyByExample.OmegaOneTwoCopiesAlexSpace.instAlexandrovDiscrete
-- omega-one-two-copies-alexandrov: arc-connected = false
public theorem cert5c3c4346109cc69a : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
    TopologyByExample.omegaOneTwoCopiesAlexSpace_not_arcConnectedSpace
-- omega-one-two-copies-alexandrov: baire = true
public theorem cert74feed5c0aa3df8f : BaireSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
    TopologyByExample.OmegaOneTwoCopiesAlexSpace.instBaireSpace
-- omega-one-two-copies-alexandrov: cardinality-at-most-2-to-c = true
public theorem cert7109f855770993d2 : Cardinal.mk TopologyByExample.OmegaOneTwoCopiesAlexSpace ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.omegaOneTwoCopiesAlexSpace_cardinality_at_most
-- Case 1 of omega-one-two-copies-alexandrov/cardinality-c: ch → cardinality-c = true
public theorem cert6cd11d7b92fe2111 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OmegaOneTwoCopiesAlexSpace = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.omegaOneTwoCopiesAlexSpace_mk
-- Case 2 of omega-one-two-copies-alexandrov/cardinality-c: ~ch → cardinality-c = false
public theorem cert693dd1ef3cc21fd6 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OmegaOneTwoCopiesAlexSpace = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.omegaOneTwoCopiesAlexSpace_mk
-- Case 1 of omega-one-two-copies-alexandrov/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem cert383fdff6908bf831 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OmegaOneTwoCopiesAlexSpace < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.omegaOneTwoCopiesAlexSpace_mk
-- Case 2 of omega-one-two-copies-alexandrov/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem cert156374dff1dfb618 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OmegaOneTwoCopiesAlexSpace < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.omegaOneTwoCopiesAlexSpace_mk
-- omega-one-two-copies-alexandrov: countable = false
public theorem cert816e40b22eb555b0 : ¬(Countable TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
    TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_countable
-- omega-one-two-copies-alexandrov: d-space = false
public theorem cert48eb5cf4e28feaa3 : ¬(TopologyByExample.DSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
    TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_dSpace
-- omega-one-two-copies-alexandrov: finite = false
public theorem certa51d548c3927a719 : ¬(Finite TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
    TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_finite
-- omega-one-two-copies-alexandrov: has-countable-dispersion-set = false
public theorem certfd1e1445baa72974 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
    TopologyByExample.omegaOneTwoCopiesAlexSpace_not_hasCountableDispersionSet
-- omega-one-two-copies-alexandrov: hyperconnected = true
public theorem cert07deb7fb8de7db6b : PreirreducibleSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
    TopologyByExample.OmegaOneTwoCopiesAlexSpace.preirreducibleSpace
-- omega-one-two-copies-alexandrov: locally-arc-connected = false
public theorem certb13ebcca72ff6cae : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
    TopologyByExample.omegaOneTwoCopiesAlexSpace_not_locallyArcConnectedSpace
-- omega-one-two-copies-alexandrov: noetherian = true
public theorem cert9ef271407584c36e : TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
    TopologyByExample.OmegaOneTwoCopiesAlexSpace.instNoetherianSpace
-- omega-one-two-copies-alexandrov: normal = false
public theorem certfe30ec509aaa8c8e : ¬(NormalSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
    TopologyByExample.omegaOneTwoCopiesAlexSpace_not_normalSpace
-- omega-one-two-copies-alexandrov: scott = true
public theorem cert7deee06e933820f0 : TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
    TopologyByExample.OmegaOneTwoCopiesAlexSpace.instScottTopologySpace
-- omega-one-two-copies-alexandrov: separable = false
public theorem certaf17bbd0dc6708cd : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
    TopologyByExample.omegaOneTwoCopiesAlexSpace_not_separableSpace
-- omega-one-two-copies-alexandrov: t0 = true
public theorem cert0f8ce83d8ccd78ba : T0Space TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
    TopologyByExample.OmegaOneTwoCopiesAlexSpace.instT0Space
-- omega-one-two-copies-alexandrov: t1 = false
public theorem cert3acdd55f9ee9982c : ¬(T1Space TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
    TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_t1Space
-- omega-one-two-copies-alexandrov: ultraconnected = false
public theorem cert9ee497a4bda96562 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
    TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_ultraconnectedSpace
-- omega-one-two-copies-alexandrov: cardinality-aleph-one = true
public theorem cert4f2266b4d94ccdc3 : Cardinal.mk TopologyByExample.OmegaOneTwoCopiesAlexSpace = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_twoCopiesAlex
-- Condition nonempty of omega-one-two-copies-alexandrov
public theorem cert30b4f88649ff6e47 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
    inferInstance
-- opc-column-limit-grid
noncomputable example : TopologicalSpace (OnePoint TopologyByExample.ColumnLimitGrid) := inferInstance
-- opc-column-limit-grid: core-compact = false
public theorem cert88564009b39430b3 : ¬(TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.ColumnLimitGrid)) :=
    TopologyByExample.ColumnLimitGrid.not_coreCompactSpace_onePoint
-- opc-column-limit-grid: first-countable = false
public theorem certe554c5243022b29f : ¬(FirstCountableTopology (OnePoint TopologyByExample.ColumnLimitGrid)) :=
    TopologyByExample.ColumnLimitGrid.not_firstCountableTopology_onePoint
-- Condition nonempty of opc-column-limit-grid
public theorem cert40403bee84c01e94 : Nonempty (OnePoint TopologyByExample.ColumnLimitGrid) :=
    inferInstance
-- Condition nontrivial of opc-column-limit-grid
public theorem cert1838b7b549aa4440 : Nontrivial (OnePoint TopologyByExample.ColumnLimitGrid) :=
    TopologyByExample.ColumnLimitGrid.nontrivial_onePoint
-- oscillatory-punctiform-graph
noncomputable example : TopologicalSpace TopologyByExample.OscillatoryGraph.Space := inferInstance
-- oscillatory-punctiform-graph: biconnected = false
public theorem cert717baf5c67c48bf6 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OscillatoryGraph.Space) :=
    TopologyByExample.OscillatoryGraph.not_biconnectedSpace
-- oscillatory-punctiform-graph: completely-metrizable = true
public theorem cert6b545196fa6e897f : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OscillatoryGraph.Space :=
    inferInstance
-- oscillatory-punctiform-graph: connected = true
public theorem cert83e7a653fdd0fb07 : PreconnectedSpace TopologyByExample.OscillatoryGraph.Space :=
    inferInstance
-- oscillatory-punctiform-graph: has-countable-dispersion-set = true
public theorem certc4db0bd9e0e5c2bc : TopologyByExample.HasCountableDispersionSet TopologyByExample.OscillatoryGraph.Space :=
    inferInstance
-- oscillatory-punctiform-graph: homeomorphism-fixed-point-property = false
public theorem cert0bc2bc010e91eb78 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OscillatoryGraph.Space) :=
    TopologyByExample.OscillatoryGraph.not_homeomorphismFixedPointProperty
-- oscillatory-punctiform-graph: pseudocompact = false
public theorem certe6c84cbca7e8672d : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.OscillatoryGraph.Space) :=
    TopologyByExample.OscillatoryGraph.not_pseudocompactSpace
-- oscillatory-punctiform-graph: second-countable = true
public theorem cert3059a6c10b6a5419 : SecondCountableTopology TopologyByExample.OscillatoryGraph.Space :=
    inferInstance
-- oscillatory-punctiform-graph: sigma-compact = false
public theorem certc093d8ba1ea115d8 : ¬(SigmaCompactSpace TopologyByExample.OscillatoryGraph.Space) :=
    TopologyByExample.TailCleanup2MainClosures.oscillatoryGraph_not_sigmaCompactSpace
-- oscillatory-punctiform-graph: totally-path-disconnected = true
public theorem cert7a2025c8eddb87ac : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OscillatoryGraph.Space :=
    inferInstance
-- Result oscillatory-punctiform-graph/projection: A continuous bijection onto the real line
noncomputable example := @TopologyByExample.OscillatoryGraph.continuous_bijective_projection
assert_standard_axioms TopologyByExample.OscillatoryGraph.continuous_bijective_projection
-- Result oscillatory-punctiform-graph/continuity-points: Continuity points of the oscillatory sum
noncomputable example := @TopologyByExample.OscillatoryGraph.continuousAt_oscillation_iff
assert_standard_axioms TopologyByExample.OscillatoryGraph.continuousAt_oscillation_iff
-- Result oscillatory-punctiform-graph/compact-subsets: Compact subsets are totally disconnected
noncomputable example := @TopologyByExample.OscillatoryGraph.isTotallyDisconnected_of_isCompact
assert_standard_axioms TopologyByExample.OscillatoryGraph.isTotallyDisconnected_of_isCompact
-- Result oscillatory-punctiform-graph/cut-points: Every point is a cut point
noncomputable example := @TopologyByExample.OscillatoryGraph.not_isPreconnected_compl_singleton
assert_standard_axioms TopologyByExample.OscillatoryGraph.not_isPreconnected_compl_singleton
-- Result oscillatory-punctiform-graph/interval-portions: Graph portions over open intervals are connected
noncomputable example := @TopologyByExample.OscillatoryGraph.isPreconnected_preimage_projection
assert_standard_axioms TopologyByExample.OscillatoryGraph.isPreconnected_preimage_projection
-- Result oscillatory-punctiform-graph/bilateral-approach: Bilateral approach to every graph point
noncomputable example := @TopologyByExample.OscillatoryGraph.bilateral_approach
assert_standard_axioms TopologyByExample.OscillatoryGraph.bilateral_approach
-- Condition nonempty of oscillatory-punctiform-graph
public theorem cert2959a1f09773c278 : Nonempty TopologyByExample.OscillatoryGraph.Space :=
    inferInstance
-- Condition nontrivial of oscillatory-punctiform-graph
public theorem certcae12115f4478fe2 : Nontrivial TopologyByExample.OscillatoryGraph.Space :=
    inferInstance
-- punctured-fedorchuk
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.PuncturedFedorchuk.Space required_pos_diamond) := inferInstance
-- punctured-fedorchuk: cardinality-c = false
public theorem cert43cbdc432dfba42d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.PuncturedFedorchuk.Space required_pos_diamond) = Cardinal.continuum) :=
    TopologyByExample.PuncturedFedorchuk.not_cardinality_continuum required_pos_diamond
-- punctured-fedorchuk: cardinality-less-than-c = false
public theorem certb8d389541d10a2b1 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.PuncturedFedorchuk.Space required_pos_diamond) < Cardinal.continuum) :=
    TopologyByExample.PuncturedFedorchuk.not_cardinality_less_than_continuum required_pos_diamond
-- punctured-fedorchuk: compact = false
public theorem cert0034272907df66f5 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace (TopologyByExample.PuncturedFedorchuk.Space required_pos_diamond)) :=
    TopologyByExample.PuncturedFedorchuk.not_compactSpace required_pos_diamond
-- punctured-fedorchuk: completely-normal = true
public theorem cert50e282173d8cf189 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.PuncturedFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.PuncturedFedorchuk.completelyNormalSpace required_pos_diamond
-- punctured-fedorchuk: countable-tightness = true
public theorem cert258a7b534f46960a (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.PuncturedFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.PuncturedFedorchuk.countablyTightSpace required_pos_diamond
-- punctured-fedorchuk: countably-compact = true
public theorem cert6521f2130ad63bc9 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.PuncturedFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.PuncturedFedorchuk.countablyCompactSpace required_pos_diamond
-- punctured-fedorchuk: extremally-disconnected = false
public theorem cert9bf68ebfbf404872 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (TopologyByExample.PuncturedFedorchuk.Space required_pos_diamond)) :=
    TopologyByExample.PuncturedFedorchuk.not_extremallyDisconnected required_pos_diamond
-- punctured-fedorchuk: locally-compact = true
public theorem certdbd4f7bace53d54f (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyCompactSpace (TopologyByExample.PuncturedFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.PuncturedFedorchuk.locallyCompactSpace required_pos_diamond
-- punctured-fedorchuk: separable = true
public theorem cert7d45195ef790fea4 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.PuncturedFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.PuncturedFedorchuk.separableSpace required_pos_diamond
-- punctured-fedorchuk: sequentially-discrete = true
public theorem cert83e65d97662f38d8 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.PuncturedFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.PuncturedFedorchuk.sequentiallyDiscreteSpace required_pos_diamond
-- punctured-fedorchuk: t2 = true
public theorem cert9feab769886114b0 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.PuncturedFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.PuncturedFedorchuk.t2Space required_pos_diamond
-- punctured-fedorchuk: zero-dimensional = true
public theorem certc399e694913acebc (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.PuncturedFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.PuncturedFedorchuk.zeroDimensionalSpace required_pos_diamond
-- rank-extension
noncomputable example : TopologicalSpace TopologyByExample.RankExtension := inferInstance
-- rank-extension: cardinality-at-most-2-to-c = true
public theorem cert8312c460cd6880e4 : Cardinal.mk TopologyByExample.RankExtension ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.MediumCluster3MainClosures.rankExtension_cardinality_le_two_pow_c
-- rank-extension: cardinality-at-most-c = true
public theorem cert70b04218afac8244 : Cardinal.mk TopologyByExample.RankExtension ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.RankExtension.cardinality
-- Case 1 of rank-extension/cardinality-c: ch → cardinality-c = true
public theorem cert2d53e13e967a2e07 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.RankExtension = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.RankExtension.cardinality
-- Case 2 of rank-extension/cardinality-c: ~ch → cardinality-c = false
public theorem certeb2d3bfc3f51c971 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.RankExtension = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.RankExtension.cardinality
-- Case 1 of rank-extension/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem certddb48eb90f3ef222 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.RankExtension < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.RankExtension.cardinality
-- Case 2 of rank-extension/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem cert35240d1726578d6e : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.RankExtension < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.RankExtension.cardinality
-- rank-extension: coherent = false
public theorem cert0e5154d0c6546525 : ¬(TopologyByExample.CoherentSpace TopologyByExample.RankExtension) :=
    TopologyByExample.RankExtension.not_coherentSpace
-- rank-extension: compact = true
public theorem cert7d3bd3fb05830338 : CompactSpace TopologyByExample.RankExtension :=
    TopologyByExample.RankExtension.compactSpace
-- rank-extension: countable-chain-condition = false
public theorem cert7c85a99ff3d15e12 : ¬(∀ S : Set (Set TopologyByExample.RankExtension), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.RankExtension.not_ccc
-- rank-extension: countable-tightness = true
public theorem cert76fc082bc63651e2 : TopologyByExample.CountablyTightSpace TopologyByExample.RankExtension :=
    TopologyByExample.RankExtension.countablyTightSpace
-- rank-extension: extremally-disconnected = false
public theorem cert05beb038521c2f7d : ¬(ExtremallyDisconnected TopologyByExample.RankExtension) :=
    TopologyByExample.MediumCluster3MainClosures.rankExtension_not_extremallyDisconnected
-- rank-extension: finite-cantor-bendixson-rank = false
public theorem certc20bbc04c91fb38a : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.RankExtension) :=
    TopologyByExample.RankExtension.not_finiteRank
-- rank-extension: locally-compact = false
public theorem cert6d9ee24c78c98739 : ¬(LocallyCompactSpace TopologyByExample.RankExtension) :=
    TopologyByExample.RankExtension.not_locallyCompactSpace
-- rank-extension: scattered = true
public theorem cert97017d967e4a446b : TopologyByExample.ScatteredSpace TopologyByExample.RankExtension :=
    TopologyByExample.ScatteredGaps.rank
-- rank-extension: semiregular = false
public theorem cert806997e481063fa9 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RankExtension) :=
    TopologyByExample.MediumCluster3MainClosures.rankExtension_not_semiregularSpace
-- rank-extension: unique-sequential-limits = true
public theorem certe0640dbdf89ed367 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.RankExtension :=
    TopologyByExample.RankExtension.uniqueSequentialLimitsSpace
-- reverse-nat-extension-bernstein
noncomputable example : TopologicalSpace TopologyByExample.ReverseNatExtensionBernstein := inferInstance
-- reverse-nat-extension-bernstein: arc-connected = false
public theorem cert55feac1def607fda : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.ReverseNatExtensionBernstein) :=
    TopologyByExample.ReverseNatExtensionBernstein.not_arcConnectedSpace
-- reverse-nat-extension-bernstein: biconnected = false
public theorem cert368486097c351b45 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ReverseNatExtensionBernstein) :=
    TopologyByExample.ReverseNatExtensionBernstein.not_biconnectedSpace
-- reverse-nat-extension-bernstein: cardinality-c = true
public theorem cert6a886baa7de850bb : Cardinal.mk TopologyByExample.ReverseNatExtensionBernstein = Cardinal.continuum :=
    TopologyByExample.ExtensionCardinality.reverse_bernstein
-- reverse-nat-extension-bernstein: coherent = true
public theorem cert0ed6db428d2f1d58 : TopologyByExample.CoherentSpace TopologyByExample.ReverseNatExtensionBernstein :=
    TopologyByExample.MediumCluster7MainClosures.ReverseNatExtensionBernstein.coherentSpace
-- reverse-nat-extension-bernstein: completely-normal = true
public theorem cert260fa86a4fdb2650 : CompletelyNormalSpace TopologyByExample.ReverseNatExtensionBernstein :=
    TopologyByExample.ReverseNatExtensionBernstein.completelyNormalSpace
-- reverse-nat-extension-bernstein: countably-metacompact = false
public theorem cert34aed71071706d56 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.ReverseNatExtensionBernstein) :=
    TopologyByExample.ReverseNatExtensionBernstein.not_countablyMetacompactSpace
-- reverse-nat-extension-bernstein: has-countable-dispersion-set = false
public theorem certec1d96178caac751 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.ReverseNatExtensionBernstein) :=
    TopologyByExample.MediumCluster7MainClosures.ReverseNatExtensionBernstein.not_hasCountableDispersionSet
-- reverse-nat-extension-bernstein: locally-compact = false
public theorem cert4ec3f5b9e987de1b : ¬(LocallyCompactSpace TopologyByExample.ReverseNatExtensionBernstein) :=
    TopologyByExample.MediumCluster7MainClosures.ReverseNatExtensionBernstein.not_locallyCompactSpace
-- reverse-nat-extension-bernstein: locally-connected = true
public theorem cert9d9a573070759e7c : LocallyConnectedSpace TopologyByExample.ReverseNatExtensionBernstein :=
    TopologyByExample.ReverseNatExtensionBernstein.locallyConnectedSpace
-- reverse-nat-extension-bernstein: locally-path-connected = false
public theorem cert5b4b733b3a7416e7 : ¬(LocallyPathConnectedSpace TopologyByExample.ReverseNatExtensionBernstein) :=
    TopologyByExample.ReverseNatExtensionBernstein.not_locallyPathConnectedSpace
-- reverse-nat-extension-bernstein: locally-relatively-compact = false
public theorem cert33a14c7024f92c25 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.ReverseNatExtensionBernstein) :=
    TopologyByExample.MediumCluster7MainClosures.ReverseNatExtensionBernstein.not_locallyRelativelyCompactSpace
-- reverse-nat-extension-bernstein: scattered = false
public theorem cert8d74f90f6969b6e0 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ReverseNatExtensionBernstein) :=
    TopologyByExample.ReverseNatExtensionBernstein.not_scatteredSpace
-- reverse-nat-extension-bernstein: second-category = false
public theorem cert65135527bc096f93 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.ReverseNatExtensionBernstein)) :=
    TopologyByExample.MediumCluster7MainClosures.ReverseNatExtensionBernstein.not_secondCategory
-- reverse-nat-extension-bernstein: second-countable = true
public theorem cert86f2ef3f09f8e60e : SecondCountableTopology TopologyByExample.ReverseNatExtensionBernstein :=
    TopologyByExample.MediumCluster7MainClosures.ReverseNatExtensionBernstein.secondCountableTopology
-- reverse-nat-extension-bernstein: semiregular = false
public theorem cert25f69edaa11a3516 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.ReverseNatExtensionBernstein) :=
    TopologyByExample.MediumCluster7MainClosures.ReverseNatExtensionBernstein.not_semiregularSpace
-- reverse-nat-extension-bernstein: t0 = true
public theorem cert15b837e1da34fcf7 : T0Space TopologyByExample.ReverseNatExtensionBernstein :=
    TopologyByExample.ReverseNatExtensionBernstein.t0Space
-- reverse-nat-extension-bernstein: ultraconnected = true
public theorem cert40c540f28adcf6a6 : TopologyByExample.UltraconnectedSpace TopologyByExample.ReverseNatExtensionBernstein :=
    TopologyByExample.ReverseNatExtensionBernstein.ultraconnectedSpace
-- reverse-nat-extension-bernstein: weakly-locally-compact = true
public theorem cert324314daa0dabd5a : WeaklyLocallyCompactSpace TopologyByExample.ReverseNatExtensionBernstein :=
    TopologyByExample.MediumCluster7MainClosures.ReverseNatExtensionBernstein.weaklyLocallyCompactSpace
-- Condition nonempty of reverse-nat-extension-bernstein
public theorem cert44da11bae74ac491 : Nonempty TopologyByExample.ReverseNatExtensionBernstein :=
    TopologyByExample.ReverseNatExtensionBernstein.nonempty
-- Condition nontrivial of reverse-nat-extension-bernstein
public theorem cert1f0a51dd34ae0c38 : Nontrivial TopologyByExample.ReverseNatExtensionBernstein :=
    TopologyByExample.ReverseNatExtensionBernstein.nontrivial
-- right-order-bounded-real
noncomputable example : TopologicalSpace (Topology.WithUpper (WithTop ℕ)) := inferInstance
-- member right-order-bounded-real of right-order-topologies: hypothesis has-bot, has-top, not-reverse-well-ordered, embeds-in-reals; witness X := WithTop ℕ
noncomputable example : LinearOrder (WithTop ℕ) := inferInstance
example : ∃ x : (WithTop ℕ), IsBot x :=
    ⟨⊥, isBot_bot⟩
example : ∃ x : (WithTop ℕ), IsTop x :=
    ⟨⊤, isTop_top⟩
example : ¬WellFoundedGT (WithTop ℕ) :=
    TopologyByExample.RightOrderTopologies.withTopNat_not_wellFoundedGT
example : ∃ f : (WithTop ℕ) → ℝ, StrictMono f :=
    TopologyByExample.RightOrderTopologies.withTopNat_exists_strictMono
-- right-order-bounded-real: coherent = true, from right-order-topologies/coherent, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    TopologyByExample.CoherentSpace (Topology.WithUpper X) := by
  exact TopologyByExample.FamilyMainClosures.rightOrder_coherentSpace
-- right-order-bounded-real: compact = true, from right-order-topologies/compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    CompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.compactSpace h_has_bot
-- right-order-bounded-real: has-generic-point = true, from right-order-topologies/has-generic-point, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    TopologyByExample.HasGenericPoint (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.hasGenericPoint h_has_top
-- right-order-bounded-real: hereditarily-connected = true, from right-order-topologies/hereditarily-connected, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace
-- right-order-bounded-real: locally-compact = true, from right-order-topologies/locally-compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    LocallyCompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.LocalMore.upper
-- right-order-bounded-real: markov-rothberger = true, from right-order-topologies/markov-rothberger, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    TopologyByExample.CoverGames.Wins .point .one .current (Topology.WithUpper X) := by
  have h_nonempty : Nonempty X := ⟨h_has_bot.choose⟩
  have h_countable_coinitial : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]
  exact TopologyByExample.CoverGames.upper h_countable_coinitial
-- right-order-bounded-real: nonempty = true, from right-order-topologies/nonempty, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    Nonempty (Topology.WithUpper X) := by
  have h_nonempty : Nonempty X := ⟨h_has_bot.choose⟩
  exact inferInstance
-- right-order-bounded-real: scattered = false, from right-order-topologies/not-scattered, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper X)) := by
  exact TopologyByExample.RightOrderTopologies.not_scatteredSpace h_not_reverse_well_ordered
-- right-order-bounded-real: scott = true, from right-order-topologies/scott, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    TopologyByExample.ScottTopologySpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.scottTopologySpace
-- right-order-bounded-real: second-category = true, from right-order-topologies/second-category, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    ¬ IsMeagre (Set.univ : Set (Topology.WithUpper X)) := by
  have h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s := by solve_by_elim only [Nonempty.intro h_has_top.choose, TopologyByExample.RightOrderTopologies.countableBounded_of_isTop h_has_top]
  exact TopologyByExample.RightOrderTopologies.not_isMeagre_univ h_countable_bounded
-- right-order-bounded-real: second-countable = true, from right-order-topologies/second-countable, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    SecondCountableTopology (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.secondCountableTopology h_embeds_in_reals
-- right-order-bounded-real: t0 = true, from right-order-topologies/t0, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    T0Space (Topology.WithUpper X) := by
  exact inferInstance
-- right-order-bounded-real: weakly-locally-compact = true, from right-order-topologies/weakly-locally-compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    WeaklyLocallyCompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace
-- right-order-bounded-real: countable = true
public theorem certe6e942cb047257a7 : Countable (Topology.WithUpper (WithTop ℕ)) :=
    TopologyByExample.CardinalitySpaceCoverage.rightOrderBounded_countable
-- right-order-bounded-real: has-isolated-point = false
public theorem certbc6cb36c402197c1 : ¬(TopologyByExample.HasIsolatedPoint (Topology.WithUpper (WithTop ℕ))) :=
    TopologyByExample.IsolatedMore.omega
-- right-order-bounded-real: noetherian = true
public theorem certc3ecf9c436390c21 : TopologicalSpace.NoetherianSpace (Topology.WithUpper (WithTop ℕ)) :=
    TopologyByExample.NoetherianValues.upper (WithTop ℕ)
-- right-order-bounded-real: sober = true
public theorem certd93f7e9b7218400a : TopologyByExample.SoberSpace (Topology.WithUpper (WithTop ℕ)) :=
    TopologyByExample.RightOrderSourceRepresentatives.bounded_sober
-- right-order-naturals
noncomputable example : TopologicalSpace (Topology.WithUpper ℕ) := inferInstance
-- member right-order-naturals of right-order-topologies: hypothesis countable, has-bot, no-top, nontrivial; witness X := ℕ
noncomputable example : LinearOrder ℕ := inferInstance
example : Countable ℕ :=
    inferInstance
example : ∃ x : ℕ, IsBot x :=
    ⟨⊥, isBot_bot⟩
example : NoMaxOrder ℕ :=
    inferInstance
example : Nontrivial ℕ :=
    inferInstance
-- right-order-naturals: coherent = true, from right-order-topologies/coherent, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.CoherentSpace (Topology.WithUpper X) := by
  exact TopologyByExample.FamilyMainClosures.rightOrder_coherentSpace
-- right-order-naturals: compact = true, from right-order-topologies/compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] [h_nontrivial : Nontrivial X] :
    CompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.compactSpace h_has_bot
-- right-order-naturals: countable = true, from right-order-topologies/countable, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] [h_nontrivial : Nontrivial X] :
    Countable (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.countable
-- right-order-naturals: first-countable = true, from right-order-topologies/first-countable, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] [h_nontrivial : Nontrivial X] :
    FirstCountableTopology (Topology.WithUpper X) := by
  have h_countable_cofinal_below : ∀ x : X, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z := by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]
  exact TopologyByExample.RightOrderTopologies.firstCountableTopology h_countable_cofinal_below
-- right-order-naturals: hereditarily-connected = true, from right-order-topologies/hereditarily-connected, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace
-- right-order-naturals: locally-compact = true, from right-order-topologies/locally-compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] [h_nontrivial : Nontrivial X] :
    LocallyCompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.LocalMore.upper
-- right-order-naturals: markov-rothberger = true, from right-order-topologies/markov-rothberger, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.CoverGames.Wins .point .one .current (Topology.WithUpper X) := by
  have h_nonempty : Nonempty X := ⟨h_has_bot.choose⟩
  have h_countable_coinitial : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]
  exact TopologyByExample.CoverGames.upper h_countable_coinitial
-- right-order-naturals: nonempty = true, from right-order-topologies/nonempty, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] [h_nontrivial : Nontrivial X] :
    Nonempty (Topology.WithUpper X) := by
  have h_nonempty : Nonempty X := ⟨h_has_bot.choose⟩
  exact inferInstance
-- right-order-naturals: has-generic-point = false, from right-order-topologies/not-has-generic-point, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] [h_nontrivial : Nontrivial X] :
    ¬(TopologyByExample.HasGenericPoint (Topology.WithUpper X)) := by
  exact TopologyByExample.RightOrderTopologies.not_hasGenericPoint
-- right-order-naturals: second-category = false, from right-order-topologies/not-second-category, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] [h_nontrivial : Nontrivial X] :
    ¬(¬ IsMeagre (Set.univ : Set (Topology.WithUpper X))) := by
  have h_countable_cofinal : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, x ≤ y := by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]
  exact TopologyByExample.RightOrderTopologies.not_not_isMeagre_univ h_countable_cofinal
-- right-order-naturals: subsingleton = false, from right-order-topologies/not-subsingleton, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] [h_nontrivial : Nontrivial X] :
    ¬(Subsingleton (Topology.WithUpper X)) := by
  exact TopologyByExample.RightOrderTopologies.not_subsingleton
-- right-order-naturals: scott = true, from right-order-topologies/scott, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.ScottTopologySpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.scottTopologySpace
-- right-order-naturals: t0 = true, from right-order-topologies/t0, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] [h_nontrivial : Nontrivial X] :
    T0Space (Topology.WithUpper X) := by
  exact inferInstance
-- right-order-naturals: weakly-locally-compact = true, from right-order-topologies/weakly-locally-compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] [h_nontrivial : Nontrivial X] :
    WeaklyLocallyCompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace
-- right-order-naturals: alexandrov = true
public theorem certc2eb1f77727fa27b : AlexandrovDiscrete (Topology.WithUpper ℕ) :=
    TopologyByExample.RightOrderSourceRepresentatives.naturals_alexandrov
-- right-order-naturals: countable-dense-homogeneous = false
public theorem cert47e66888104e9f43 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕ)) :=
    TopologyByExample.HomeoGroups.rightOrderNat_not_cdh
-- right-order-naturals: fixed-point-property = false
public theorem certd258d5591a3ffa1b : ¬(TopologyByExample.FixedPointProperty (Topology.WithUpper ℕ)) :=
    TopologyByExample.FixedOrders.naturals
-- right-order-naturals: noetherian = true
public theorem certb44fe432c5916c6d : TopologicalSpace.NoetherianSpace (Topology.WithUpper ℕ) :=
    TopologyByExample.NoetherianValues.upper ℕ
-- right-order-naturals: rigid = true
public theorem certc7496c633bb856f2 : TopologyByExample.RigidSpace (Topology.WithUpper ℕ) :=
    TopologyByExample.HomeoGroups.rightOrderNat_rigid
-- right-order-naturals: toronto = true
public theorem certf4867ca58ca97a96 : TopologyByExample.TorontoSpace (Topology.WithUpper ℕ) :=
    TopologyByExample.RightOrderTopologies.nat_toronto
-- right-order-omega-one
noncomputable example : TopologicalSpace (Topology.WithUpper TopologyByExample.OmegaOne) := inferInstance
-- member right-order-omega-one of right-order-topologies: hypothesis has-bot, no-top, countable-bounded, countable-cofinal-below; witness X := TopologyByExample.OmegaOne
noncomputable example : LinearOrder TopologyByExample.OmegaOne := inferInstance
example : ∃ x : TopologyByExample.OmegaOne, IsBot x :=
    ⟨⊥, isBot_bot⟩
example : NoMaxOrder TopologyByExample.OmegaOne :=
    inferInstance
example : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s :=
    fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
example : ∀ x : TopologyByExample.OmegaOne, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z :=
    TopologyByExample.RightOrderTopologies.omegaOne_countableCofinalBelow
-- right-order-omega-one: coherent = true, from right-order-topologies/coherent, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) (h_countable_cofinal_below : ∀ x : X, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z) :
    TopologyByExample.CoherentSpace (Topology.WithUpper X) := by
  exact TopologyByExample.FamilyMainClosures.rightOrder_coherentSpace
-- right-order-omega-one: compact = true, from right-order-topologies/compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) (h_countable_cofinal_below : ∀ x : X, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z) :
    CompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.compactSpace h_has_bot
-- right-order-omega-one: first-countable = true, from right-order-topologies/first-countable, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) (h_countable_cofinal_below : ∀ x : X, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z) :
    FirstCountableTopology (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.firstCountableTopology h_countable_cofinal_below
-- right-order-omega-one: hereditarily-connected = true, from right-order-topologies/hereditarily-connected, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) (h_countable_cofinal_below : ∀ x : X, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z) :
    TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace
-- right-order-omega-one: locally-compact = true, from right-order-topologies/locally-compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) (h_countable_cofinal_below : ∀ x : X, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z) :
    LocallyCompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.LocalMore.upper
-- right-order-omega-one: nonempty = true, from right-order-topologies/nonempty, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) (h_countable_cofinal_below : ∀ x : X, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z) :
    Nonempty (Topology.WithUpper X) := by
  have h_nonempty : Nonempty X := ⟨h_has_bot.choose⟩
  exact inferInstance
-- right-order-omega-one: has-countable-dispersion-set = false, from right-order-topologies/not-has-countable-dispersion-set, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) (h_countable_cofinal_below : ∀ x : X, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z) :
    ¬(TopologyByExample.HasCountableDispersionSet (Topology.WithUpper X)) := by
  exact TopologyByExample.FamilyMainClosures.rightOrder_not_hasCountableDispersionSet h_countable_bounded
-- right-order-omega-one: has-generic-point = false, from right-order-topologies/not-has-generic-point, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) (h_countable_cofinal_below : ∀ x : X, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z) :
    ¬(TopologyByExample.HasGenericPoint (Topology.WithUpper X)) := by
  exact TopologyByExample.RightOrderTopologies.not_hasGenericPoint
-- right-order-omega-one: separable = false, from right-order-topologies/not-separable, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) (h_countable_cofinal_below : ∀ x : X, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z) :
    ¬(TopologicalSpace.SeparableSpace (Topology.WithUpper X)) := by
  exact TopologyByExample.RightOrderTopologies.not_separableSpace h_countable_bounded
-- right-order-omega-one: scott = true, from right-order-topologies/scott, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) (h_countable_cofinal_below : ∀ x : X, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z) :
    TopologyByExample.ScottTopologySpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.scottTopologySpace
-- right-order-omega-one: second-category = true, from right-order-topologies/second-category, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) (h_countable_cofinal_below : ∀ x : X, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z) :
    ¬ IsMeagre (Set.univ : Set (Topology.WithUpper X)) := by
  exact TopologyByExample.RightOrderTopologies.not_isMeagre_univ h_countable_bounded
-- right-order-omega-one: t0 = true, from right-order-topologies/t0, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) (h_countable_cofinal_below : ∀ x : X, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z) :
    T0Space (Topology.WithUpper X) := by
  exact inferInstance
-- right-order-omega-one: weakly-locally-compact = true, from right-order-topologies/weakly-locally-compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) [h_no_top : NoMaxOrder X] (h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s) (h_countable_cofinal_below : ∀ x : X, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z) :
    WeaklyLocallyCompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace
-- right-order-omega-one: alexandrov = false
public theorem cert29f35b5722257999 : ¬(AlexandrovDiscrete (Topology.WithUpper TopologyByExample.OmegaOne)) :=
    TopologyByExample.RightOrderSourceRepresentatives.omega_not_alexandrov
-- right-order-omega-one: arc-connected = false
public theorem certb589217b407a2b51 : ¬(TopologyByExample.ArcConnectedSpace (Topology.WithUpper TopologyByExample.OmegaOne)) :=
    TopologyByExample.OrdinalRayArcs.right.1
-- right-order-omega-one: cardinality-aleph-one = true
public theorem cert34e4678eb2691dd1 : Cardinal.mk (Topology.WithUpper TopologyByExample.OmegaOne) = Cardinal.aleph 1 :=
    TopologyByExample.OrdinalCardinalities.rightOrder
-- right-order-omega-one: cardinality-at-most-2-to-c = true
public theorem cert624fd5755db4014e : Cardinal.mk (Topology.WithUpper TopologyByExample.OmegaOne) ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.CardinalityBoundCoverage.rightOrderOmegaOne
-- right-order-omega-one: cardinality-at-most-c = true
public theorem cert0d9275a3be49cba9 : Cardinal.mk (Topology.WithUpper TopologyByExample.OmegaOne) ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.OrdinalCardinalities.rightOrder
-- Case 1 of right-order-omega-one/cardinality-c: ch → cardinality-c = true
public theorem cert8f768ede94b81b75 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk (Topology.WithUpper TopologyByExample.OmegaOne) = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalities.rightOrder
-- Case 2 of right-order-omega-one/cardinality-c: ~ch → cardinality-c = false
public theorem cert9404c0a2bd9112e9 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk (Topology.WithUpper TopologyByExample.OmegaOne) = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.OrdinalCardinalities.rightOrder
-- Case 1 of right-order-omega-one/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem certa25c524efd9bbc47 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk (Topology.WithUpper TopologyByExample.OmegaOne) < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalities.rightOrder
-- Case 2 of right-order-omega-one/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem certea18d89f7f3dfe14 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk (Topology.WithUpper TopologyByExample.OmegaOne) < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalities.rightOrder
-- right-order-omega-one: fixed-point-property = true
public theorem cert2a58f3558ba8c725 : TopologyByExample.FixedPointProperty (Topology.WithUpper TopologyByExample.OmegaOne) :=
    TopologyByExample.FixedOrders.ordinal
-- right-order-omega-one: locally-arc-connected = false
public theorem certb6cb0b9f041f5ac6 : ¬(TopologyByExample.LocallyArcConnectedSpace (Topology.WithUpper TopologyByExample.OmegaOne)) :=
    TopologyByExample.OrdinalRayArcs.right.2
-- right-order-omega-one: noetherian = true
public theorem certa752dc34c076075a : TopologicalSpace.NoetherianSpace (Topology.WithUpper TopologyByExample.OmegaOne) :=
    TopologyByExample.NoetherianValues.upper TopologyByExample.OmegaOne
-- right-order-omega-one: rigid = true
public theorem certe2132a8268346b0a : TopologyByExample.RigidSpace (Topology.WithUpper TopologyByExample.OmegaOne) :=
    TopologyByExample.rightOrderOmegaOne_rigidSpace
-- right-order-omega-one: toronto = false
public theorem cert67b0e0ffe3f62f08 : ¬(TopologyByExample.TorontoSpace (Topology.WithUpper TopologyByExample.OmegaOne)) :=
    TopologyByExample.RightOrderTopologies.omegaOne_not_toronto
-- Result right-order-omega-one/cardinality: Cardinality
noncomputable example := @TopologyByExample.OrdinalCardinalities.rightOrder
assert_standard_axioms TopologyByExample.OrdinalCardinalities.rightOrder
-- right-order-omega-plus-one-plus-reverse-omega
noncomputable example : TopologicalSpace (Topology.WithUpper TopologyByExample.RightOrderSourceRepresentatives.JoinedOrder) := inferInstance
-- member right-order-omega-plus-one-plus-reverse-omega of right-order-topologies: hypothesis has-bot, has-top, not-reverse-well-ordered, embeds-in-reals; witness X := TopologyByExample.RightOrderSourceRepresentatives.JoinedOrder
noncomputable example : LinearOrder TopologyByExample.RightOrderSourceRepresentatives.JoinedOrder := inferInstance
example : ∃ x : TopologyByExample.RightOrderSourceRepresentatives.JoinedOrder, IsBot x :=
    ⟨⊥, isBot_bot⟩
example : ∃ x : TopologyByExample.RightOrderSourceRepresentatives.JoinedOrder, IsTop x :=
    ⟨⊤, isTop_top⟩
example : ¬WellFoundedGT TopologyByExample.RightOrderSourceRepresentatives.JoinedOrder :=
    TopologyByExample.RightOrderSourceRepresentatives.joined_not_wellFoundedGT
example : ∃ f : TopologyByExample.RightOrderSourceRepresentatives.JoinedOrder → ℝ, StrictMono f :=
    TopologyByExample.RightOrderSourceRepresentatives.joined_embeds_real
-- right-order-omega-plus-one-plus-reverse-omega: coherent = true, from right-order-topologies/coherent, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    TopologyByExample.CoherentSpace (Topology.WithUpper X) := by
  exact TopologyByExample.FamilyMainClosures.rightOrder_coherentSpace
-- right-order-omega-plus-one-plus-reverse-omega: compact = true, from right-order-topologies/compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    CompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.compactSpace h_has_bot
-- right-order-omega-plus-one-plus-reverse-omega: has-generic-point = true, from right-order-topologies/has-generic-point, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    TopologyByExample.HasGenericPoint (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.hasGenericPoint h_has_top
-- right-order-omega-plus-one-plus-reverse-omega: hereditarily-connected = true, from right-order-topologies/hereditarily-connected, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace
-- right-order-omega-plus-one-plus-reverse-omega: locally-compact = true, from right-order-topologies/locally-compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    LocallyCompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.LocalMore.upper
-- right-order-omega-plus-one-plus-reverse-omega: markov-rothberger = true, from right-order-topologies/markov-rothberger, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    TopologyByExample.CoverGames.Wins .point .one .current (Topology.WithUpper X) := by
  have h_nonempty : Nonempty X := ⟨h_has_bot.choose⟩
  have h_countable_coinitial : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]
  exact TopologyByExample.CoverGames.upper h_countable_coinitial
-- right-order-omega-plus-one-plus-reverse-omega: nonempty = true, from right-order-topologies/nonempty, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    Nonempty (Topology.WithUpper X) := by
  have h_nonempty : Nonempty X := ⟨h_has_bot.choose⟩
  exact inferInstance
-- right-order-omega-plus-one-plus-reverse-omega: scattered = false, from right-order-topologies/not-scattered, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper X)) := by
  exact TopologyByExample.RightOrderTopologies.not_scatteredSpace h_not_reverse_well_ordered
-- right-order-omega-plus-one-plus-reverse-omega: scott = true, from right-order-topologies/scott, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    TopologyByExample.ScottTopologySpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.scottTopologySpace
-- right-order-omega-plus-one-plus-reverse-omega: second-category = true, from right-order-topologies/second-category, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    ¬ IsMeagre (Set.univ : Set (Topology.WithUpper X)) := by
  have h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s := by solve_by_elim only [Nonempty.intro h_has_top.choose, TopologyByExample.RightOrderTopologies.countableBounded_of_isTop h_has_top]
  exact TopologyByExample.RightOrderTopologies.not_isMeagre_univ h_countable_bounded
-- right-order-omega-plus-one-plus-reverse-omega: second-countable = true, from right-order-topologies/second-countable, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    SecondCountableTopology (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.secondCountableTopology h_embeds_in_reals
-- right-order-omega-plus-one-plus-reverse-omega: t0 = true, from right-order-topologies/t0, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    T0Space (Topology.WithUpper X) := by
  exact inferInstance
-- right-order-omega-plus-one-plus-reverse-omega: weakly-locally-compact = true, from right-order-topologies/weakly-locally-compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    WeaklyLocallyCompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace
-- right-order-omega-plus-one-plus-reverse-omega: alexandrov = false
public theorem certa0d306089d846046 : ¬(AlexandrovDiscrete (Topology.WithUpper TopologyByExample.RightOrderSourceRepresentatives.JoinedOrder)) :=
    TopologyByExample.RightOrderSourceRepresentatives.joined_not_alexandrov
-- right-order-omega-plus-one-plus-reverse-omega: countable = true
public theorem certc6733c000ef6d4f3 : Countable (Topology.WithUpper TopologyByExample.RightOrderSourceRepresentatives.JoinedOrder) :=
    TopologyByExample.RightOrderSourceRepresentatives.joined_countable
-- right-order-omega-plus-one-plus-reverse-omega: fixed-point-property = true
public theorem certf62541a0bcefbe2d : TopologyByExample.FixedPointProperty (Topology.WithUpper TopologyByExample.RightOrderSourceRepresentatives.JoinedOrder) :=
    TopologyByExample.FixedOrders.joined
-- right-order-omega-plus-one-plus-reverse-omega: has-isolated-point = true
public theorem cert61f79c054b066911 : TopologyByExample.HasIsolatedPoint (Topology.WithUpper TopologyByExample.RightOrderSourceRepresentatives.JoinedOrder) :=
    TopologyByExample.IsolatedMore.joined
-- right-order-omega-plus-one-plus-reverse-omega: noetherian = false
public theorem cert990d9630242256d6 : ¬(TopologicalSpace.NoetherianSpace (Topology.WithUpper TopologyByExample.RightOrderSourceRepresentatives.JoinedOrder)) :=
    TopologyByExample.NoetherianValues.joined
-- right-order-omega-plus-one-plus-reverse-omega: sober = true
public theorem cert2bb1f1b1904b39f9 : TopologyByExample.SoberSpace (Topology.WithUpper TopologyByExample.RightOrderSourceRepresentatives.JoinedOrder) :=
    TopologyByExample.RightOrderSourceRepresentatives.joined_sober
-- right-order-rational-unit-interval
noncomputable example : TopologicalSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) := inferInstance
-- member right-order-rational-unit-interval of right-order-topologies: hypothesis has-bot, has-top, not-reverse-well-ordered, embeds-in-reals; witness X := Icc (0 : ℚ) 1
noncomputable example : LinearOrder (Icc (0 : ℚ) 1) := inferInstance
example : ∃ x : (Icc (0 : ℚ) 1), IsBot x :=
    ⟨⊥, isBot_bot⟩
example : ∃ x : (Icc (0 : ℚ) 1), IsTop x :=
    ⟨⊤, isTop_top⟩
example : ¬WellFoundedGT (Icc (0 : ℚ) 1) :=
    TopologyByExample.RightOrderSourceRepresentatives.interval_not_wellFoundedGT ℚ
example : ∃ f : (Icc (0 : ℚ) 1) → ℝ, StrictMono f :=
    TopologyByExample.RightOrderSourceRepresentatives.countable_embeds_real _
-- right-order-rational-unit-interval: coherent = true, from right-order-topologies/coherent, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    TopologyByExample.CoherentSpace (Topology.WithUpper X) := by
  exact TopologyByExample.FamilyMainClosures.rightOrder_coherentSpace
-- right-order-rational-unit-interval: compact = true, from right-order-topologies/compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    CompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.compactSpace h_has_bot
-- right-order-rational-unit-interval: has-generic-point = true, from right-order-topologies/has-generic-point, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    TopologyByExample.HasGenericPoint (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.hasGenericPoint h_has_top
-- right-order-rational-unit-interval: hereditarily-connected = true, from right-order-topologies/hereditarily-connected, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace
-- right-order-rational-unit-interval: locally-compact = true, from right-order-topologies/locally-compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    LocallyCompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.LocalMore.upper
-- right-order-rational-unit-interval: markov-rothberger = true, from right-order-topologies/markov-rothberger, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    TopologyByExample.CoverGames.Wins .point .one .current (Topology.WithUpper X) := by
  have h_nonempty : Nonempty X := ⟨h_has_bot.choose⟩
  have h_countable_coinitial : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]
  exact TopologyByExample.CoverGames.upper h_countable_coinitial
-- right-order-rational-unit-interval: nonempty = true, from right-order-topologies/nonempty, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    Nonempty (Topology.WithUpper X) := by
  have h_nonempty : Nonempty X := ⟨h_has_bot.choose⟩
  exact inferInstance
-- right-order-rational-unit-interval: scattered = false, from right-order-topologies/not-scattered, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper X)) := by
  exact TopologyByExample.RightOrderTopologies.not_scatteredSpace h_not_reverse_well_ordered
-- right-order-rational-unit-interval: scott = true, from right-order-topologies/scott, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    TopologyByExample.ScottTopologySpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.scottTopologySpace
-- right-order-rational-unit-interval: second-category = true, from right-order-topologies/second-category, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    ¬ IsMeagre (Set.univ : Set (Topology.WithUpper X)) := by
  have h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s := by solve_by_elim only [Nonempty.intro h_has_top.choose, TopologyByExample.RightOrderTopologies.countableBounded_of_isTop h_has_top]
  exact TopologyByExample.RightOrderTopologies.not_isMeagre_univ h_countable_bounded
-- right-order-rational-unit-interval: second-countable = true, from right-order-topologies/second-countable, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    SecondCountableTopology (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.secondCountableTopology h_embeds_in_reals
-- right-order-rational-unit-interval: t0 = true, from right-order-topologies/t0, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    T0Space (Topology.WithUpper X) := by
  exact inferInstance
-- right-order-rational-unit-interval: weakly-locally-compact = true, from right-order-topologies/weakly-locally-compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    WeaklyLocallyCompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace
-- right-order-rational-unit-interval: c-space = true
public theorem certbbaf63597ca6a34b : TopologyByExample.CSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
    TopologyByExample.rightOrderRationalUnitInterval_cSpace
-- right-order-rational-unit-interval: compact-open-basis = false
public theorem certfbaecbcc231c3151 : ¬(PrespectralSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
    TopologyByExample.rightOrderRationalUnitInterval_not_prespectralSpace
-- right-order-rational-unit-interval: countable-endomorphisms = false
public theorem certe14ccbf729a7b26c : ¬(TopologyByExample.CountableEndomorphisms (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
    TopologyByExample.MoreEndomorphisms.right_interval
-- right-order-rational-unit-interval: countable = true
public theorem cert4edaf830fb394a93 : Countable (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
    TopologyByExample.RightOrderSourceRepresentatives.rational_interval_countable
-- right-order-rational-unit-interval: fixed-point-property = false
public theorem cert997ca6c0714a1803 : ¬(TopologyByExample.FixedPointProperty (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
    TopologyByExample.FixedOrders.rightRational
-- right-order-rational-unit-interval: has-isolated-point = false
public theorem cert35d9fdfce6d78d92 : ¬(TopologyByExample.HasIsolatedPoint (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
    TopologyByExample.IsolatedMore.rat
-- right-order-reals
noncomputable example : TopologicalSpace (Topology.WithUpper ℝ) := inferInstance
-- member right-order-reals of right-order-topologies: hypothesis no-bot, no-top, embeds-in-reals, nontrivial; witness X := ℝ
noncomputable example : LinearOrder ℝ := inferInstance
example : NoMinOrder ℝ :=
    inferInstance
example : NoMaxOrder ℝ :=
    inferInstance
example : ∃ f : ℝ → ℝ, StrictMono f :=
    ⟨id, strictMono_id⟩
example : Nontrivial ℝ :=
    inferInstance
-- right-order-reals: coherent = true, from right-order-topologies/coherent, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_no_bot : NoMinOrder X] [h_no_top : NoMaxOrder X] (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) [h_nontrivial : Nontrivial X] :
    TopologyByExample.CoherentSpace (Topology.WithUpper X) := by
  exact TopologyByExample.FamilyMainClosures.rightOrder_coherentSpace
-- right-order-reals: hereditarily-connected = true, from right-order-topologies/hereditarily-connected, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_no_bot : NoMinOrder X] [h_no_top : NoMaxOrder X] (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) [h_nontrivial : Nontrivial X] :
    TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace
-- right-order-reals: locally-compact = true, from right-order-topologies/locally-compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_no_bot : NoMinOrder X] [h_no_top : NoMaxOrder X] (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) [h_nontrivial : Nontrivial X] :
    LocallyCompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.LocalMore.upper
-- right-order-reals: markov-rothberger = true, from right-order-topologies/markov-rothberger, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_no_bot : NoMinOrder X] [h_no_top : NoMaxOrder X] (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) [h_nontrivial : Nontrivial X] :
    TopologyByExample.CoverGames.Wins .point .one .current (Topology.WithUpper X) := by
  have h_nonempty : Nonempty X := inferInstance
  have h_countable_coinitial : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]
  exact TopologyByExample.CoverGames.upper h_countable_coinitial
-- right-order-reals: nonempty = true, from right-order-topologies/nonempty, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_no_bot : NoMinOrder X] [h_no_top : NoMaxOrder X] (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) [h_nontrivial : Nontrivial X] :
    Nonempty (Topology.WithUpper X) := by
  have h_nonempty : Nonempty X := inferInstance
  exact inferInstance
-- right-order-reals: countably-compact = false, from right-order-topologies/not-countably-compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_no_bot : NoMinOrder X] [h_no_top : NoMaxOrder X] (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) [h_nontrivial : Nontrivial X] :
    ¬(CountablyCompactSpace (Topology.WithUpper X)) := by
  have h_nonempty : Nonempty X := inferInstance
  have h_countable_coinitial : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]
  exact TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial
-- right-order-reals: countably-metacompact = false, from right-order-topologies/not-countably-metacompact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_no_bot : NoMinOrder X] [h_no_top : NoMaxOrder X] (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) [h_nontrivial : Nontrivial X] :
    ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper X)) := by
  have h_nonempty : Nonempty X := inferInstance
  have h_countable_coinitial : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]
  exact TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial
-- right-order-reals: has-generic-point = false, from right-order-topologies/not-has-generic-point, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_no_bot : NoMinOrder X] [h_no_top : NoMaxOrder X] (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) [h_nontrivial : Nontrivial X] :
    ¬(TopologyByExample.HasGenericPoint (Topology.WithUpper X)) := by
  exact TopologyByExample.RightOrderTopologies.not_hasGenericPoint
-- right-order-reals: second-category = false, from right-order-topologies/not-second-category, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_no_bot : NoMinOrder X] [h_no_top : NoMaxOrder X] (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) [h_nontrivial : Nontrivial X] :
    ¬(¬ IsMeagre (Set.univ : Set (Topology.WithUpper X))) := by
  have h_countable_cofinal : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, x ≤ y := by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]
  exact TopologyByExample.RightOrderTopologies.not_not_isMeagre_univ h_countable_cofinal
-- right-order-reals: subsingleton = false, from right-order-topologies/not-subsingleton, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_no_bot : NoMinOrder X] [h_no_top : NoMaxOrder X] (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) [h_nontrivial : Nontrivial X] :
    ¬(Subsingleton (Topology.WithUpper X)) := by
  exact TopologyByExample.RightOrderTopologies.not_subsingleton
-- right-order-reals: scott = true, from right-order-topologies/scott, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_no_bot : NoMinOrder X] [h_no_top : NoMaxOrder X] (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) [h_nontrivial : Nontrivial X] :
    TopologyByExample.ScottTopologySpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.scottTopologySpace
-- right-order-reals: second-countable = true, from right-order-topologies/second-countable, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_no_bot : NoMinOrder X] [h_no_top : NoMaxOrder X] (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) [h_nontrivial : Nontrivial X] :
    SecondCountableTopology (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.secondCountableTopology h_embeds_in_reals
-- right-order-reals: t0 = true, from right-order-topologies/t0, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_no_bot : NoMinOrder X] [h_no_top : NoMaxOrder X] (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) [h_nontrivial : Nontrivial X] :
    T0Space (Topology.WithUpper X) := by
  exact inferInstance
-- right-order-reals: weakly-locally-compact = true, from right-order-topologies/weakly-locally-compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_no_bot : NoMinOrder X] [h_no_top : NoMaxOrder X] (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) [h_nontrivial : Nontrivial X] :
    WeaklyLocallyCompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace
-- right-order-reals: arc-connected = true
public theorem certd8d9bcc3661b59f4 : TopologyByExample.ArcConnectedSpace (Topology.WithUpper ℝ) :=
    TopologyByExample.RightRayArcs.arc
-- right-order-reals: bihomogeneous = false
public theorem certb5518b7c3d6cbc43 : ¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℝ)) :=
    TopologyByExample.HomeoGroups.rightOrderReal_not_bihomogeneous
-- right-order-reals: cardinality-c = true
public theorem cert0cb3b77f25fbee5b : Cardinal.mk (Topology.WithUpper ℝ) = Cardinal.continuum :=
    Cardinal.mk_real
-- right-order-reals: compact-open-homeo-group = false
public theorem certe46bb7b629136bd2 : ¬(TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℝ)) :=
    TopologyByExample.HomeoGroups.rightOrderReal_not_compactOpenHomeoGroup
-- right-order-reals: countable-dense-homogeneous = false
public theorem cert2fdf81401bd6c0ad : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℝ)) :=
    TopologyByExample.HomeoGroups.rightOrderReal_not_cdh
-- right-order-reals: countable = false
public theorem certae6b74e43216aff6 : ¬(Countable (Topology.WithUpper ℝ)) :=
    TopologyByExample.CardinalitySpaceCoverage.rightOrderReals_not_countable
-- right-order-reals: has-countable-dispersion-set = false
public theorem cert9a2d5ec0c021a8d3 : ¬(TopologyByExample.HasCountableDispersionSet (Topology.WithUpper ℝ)) :=
    TopologyByExample.FamilyMainClosures.rightOrderReals_not_hasCountableDispersionSet
-- right-order-reals: homeomorphism-fixed-point-property = false
public theorem certa4cdf46f28d0838a : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℝ)) :=
    TopologyByExample.HomeoGroups.rightOrderReal_not_hfpp
-- right-order-reals: locally-arc-connected = true
public theorem certcbe76c0db3cd9dab : TopologyByExample.LocallyArcConnectedSpace (Topology.WithUpper ℝ) :=
    TopologyByExample.RightRayArcs.local_arc
-- right-order-reals: strongly-locally-homogeneous = true
public theorem certd761ddabbab4f98f : TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℝ) :=
    TopologyByExample.HomeoGroups.rightOrderReal_slh
-- right-order-reals: torsion-homeomorphism-group = false
public theorem cert7e70cf15a48595f1 : ¬(TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℝ)) :=
    TopologyByExample.HomeoGroups.rightOrderReal_not_torsion
-- right-order-reverse-naturals
noncomputable example : TopologicalSpace (Topology.WithUpper ℕᵒᵈ) := inferInstance
-- member right-order-reverse-naturals of right-order-topologies: hypothesis countable, no-bot, reverse-well-ordered, nontrivial; witness X := ℕᵒᵈ
noncomputable example : LinearOrder ℕᵒᵈ := inferInstance
example : Countable ℕᵒᵈ :=
    inferInstanceAs (Countable ℕ)
example : NoMinOrder ℕᵒᵈ :=
    inferInstance
example : WellFoundedGT ℕᵒᵈ :=
    inferInstance
example : Nontrivial ℕᵒᵈ :=
    inferInstanceAs (Nontrivial ℕ)
-- right-order-reverse-naturals: artinian = true, from right-order-topologies/artinian, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] [h_no_bot : NoMinOrder X] [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.ArtinianSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.artinian
-- right-order-reverse-naturals: coherent = true, from right-order-topologies/coherent, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] [h_no_bot : NoMinOrder X] [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.CoherentSpace (Topology.WithUpper X) := by
  exact TopologyByExample.FamilyMainClosures.rightOrder_coherentSpace
-- right-order-reverse-naturals: countable = true, from right-order-topologies/countable, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] [h_no_bot : NoMinOrder X] [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    Countable (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.countable
-- right-order-reverse-naturals: first-countable = true, from right-order-topologies/first-countable, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] [h_no_bot : NoMinOrder X] [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    FirstCountableTopology (Topology.WithUpper X) := by
  have h_countable_cofinal_below : ∀ x : X, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z := by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]
  exact TopologyByExample.RightOrderTopologies.firstCountableTopology h_countable_cofinal_below
-- right-order-reverse-naturals: hereditarily-connected = true, from right-order-topologies/hereditarily-connected, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] [h_no_bot : NoMinOrder X] [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace
-- right-order-reverse-naturals: locally-compact = true, from right-order-topologies/locally-compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] [h_no_bot : NoMinOrder X] [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    LocallyCompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.LocalMore.upper
-- right-order-reverse-naturals: markov-rothberger = true, from right-order-topologies/markov-rothberger, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] [h_no_bot : NoMinOrder X] [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.CoverGames.Wins .point .one .current (Topology.WithUpper X) := by
  have h_nonempty : Nonempty X := inferInstance
  have h_countable_coinitial : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]
  exact TopologyByExample.CoverGames.upper h_countable_coinitial
-- right-order-reverse-naturals: nonempty = true, from right-order-topologies/nonempty, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] [h_no_bot : NoMinOrder X] [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    Nonempty (Topology.WithUpper X) := by
  have h_nonempty : Nonempty X := inferInstance
  exact inferInstance
-- right-order-reverse-naturals: countably-compact = false, from right-order-topologies/not-countably-compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] [h_no_bot : NoMinOrder X] [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    ¬(CountablyCompactSpace (Topology.WithUpper X)) := by
  have h_nonempty : Nonempty X := inferInstance
  have h_countable_coinitial : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]
  exact TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial
-- right-order-reverse-naturals: countably-metacompact = false, from right-order-topologies/not-countably-metacompact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] [h_no_bot : NoMinOrder X] [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper X)) := by
  have h_nonempty : Nonempty X := inferInstance
  have h_countable_coinitial : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]
  exact TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial
-- right-order-reverse-naturals: subsingleton = false, from right-order-topologies/not-subsingleton, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] [h_no_bot : NoMinOrder X] [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    ¬(Subsingleton (Topology.WithUpper X)) := by
  exact TopologyByExample.RightOrderTopologies.not_subsingleton
-- right-order-reverse-naturals: scattered = true, from right-order-topologies/scattered, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] [h_no_bot : NoMinOrder X] [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.ScatteredSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.scatteredSpace
-- right-order-reverse-naturals: scott = true, from right-order-topologies/scott, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] [h_no_bot : NoMinOrder X] [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.ScottTopologySpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.scottTopologySpace
-- right-order-reverse-naturals: t0 = true, from right-order-topologies/t0, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] [h_no_bot : NoMinOrder X] [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    T0Space (Topology.WithUpper X) := by
  exact inferInstance
-- right-order-reverse-naturals: weakly-locally-compact = true, from right-order-topologies/weakly-locally-compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] [h_no_bot : NoMinOrder X] [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    WeaklyLocallyCompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace
-- right-order-reverse-naturals: anticompact = true
public theorem certd2b8ae815d5204b0 : TopologyByExample.AnticompactSpace (Topology.WithUpper ℕᵒᵈ) :=
    TopologyByExample.FamilyMainClosures.rightOrderReverseNaturals_anticompactSpace
-- right-order-reverse-naturals: fixed-point-property = false
public theorem certdae7084703c583b4 : ¬(TopologyByExample.FixedPointProperty (Topology.WithUpper ℕᵒᵈ)) :=
    TopologyByExample.FixedOrders.reverseNaturals
-- right-order-reverse-naturals: locally-finite = true
public theorem certd0ddb7303a1810ea : TopologyByExample.LocallyFiniteSpace (Topology.WithUpper ℕᵒᵈ) :=
    TopologyByExample.LocallyFiniteSpace.reverse_naturals
-- right-order-reverse-naturals: rigid = true
public theorem certf6fa6224aafb3426 : TopologyByExample.RigidSpace (Topology.WithUpper ℕᵒᵈ) :=
    TopologyByExample.HomeoGroups.rightOrderRevNat_rigid
-- right-order-reverse-naturals: toronto = true
public theorem certa1da049787191c9e : TopologyByExample.TorontoSpace (Topology.WithUpper ℕᵒᵈ) :=
    TopologyByExample.RightOrderTopologies.reverseNat_toronto
-- right-order-reverse-well-ordered
noncomputable example : TopologicalSpace (Topology.WithUpper (Fin 3)) := inferInstance
-- member right-order-reverse-well-ordered of right-order-topologies: hypothesis countable, has-bot, reverse-well-ordered, nontrivial; witness X := Fin 3
noncomputable example : LinearOrder (Fin 3) := inferInstance
example : Countable (Fin 3) :=
    inferInstance
example : ∃ x : (Fin 3), IsBot x :=
    ⟨⊥, isBot_bot⟩
example : WellFoundedGT (Fin 3) :=
    inferInstance
example : Nontrivial (Fin 3) :=
    inferInstance
-- right-order-reverse-well-ordered: artinian = true, from right-order-topologies/artinian, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.ArtinianSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.artinian
-- right-order-reverse-well-ordered: coherent = true, from right-order-topologies/coherent, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.CoherentSpace (Topology.WithUpper X) := by
  exact TopologyByExample.FamilyMainClosures.rightOrder_coherentSpace
-- right-order-reverse-well-ordered: compact = true, from right-order-topologies/compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    CompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.compactSpace h_has_bot
-- right-order-reverse-well-ordered: countable = true, from right-order-topologies/countable, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    Countable (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.countable
-- right-order-reverse-well-ordered: first-countable = true, from right-order-topologies/first-countable, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    FirstCountableTopology (Topology.WithUpper X) := by
  have h_countable_cofinal_below : ∀ x : X, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z := by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]
  exact TopologyByExample.RightOrderTopologies.firstCountableTopology h_countable_cofinal_below
-- right-order-reverse-well-ordered: hereditarily-connected = true, from right-order-topologies/hereditarily-connected, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace
-- right-order-reverse-well-ordered: locally-compact = true, from right-order-topologies/locally-compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    LocallyCompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.LocalMore.upper
-- right-order-reverse-well-ordered: markov-rothberger = true, from right-order-topologies/markov-rothberger, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.CoverGames.Wins .point .one .current (Topology.WithUpper X) := by
  have h_nonempty : Nonempty X := ⟨h_has_bot.choose⟩
  have h_countable_coinitial : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]
  exact TopologyByExample.CoverGames.upper h_countable_coinitial
-- right-order-reverse-well-ordered: nonempty = true, from right-order-topologies/nonempty, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    Nonempty (Topology.WithUpper X) := by
  have h_nonempty : Nonempty X := ⟨h_has_bot.choose⟩
  exact inferInstance
-- right-order-reverse-well-ordered: subsingleton = false, from right-order-topologies/not-subsingleton, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    ¬(Subsingleton (Topology.WithUpper X)) := by
  exact TopologyByExample.RightOrderTopologies.not_subsingleton
-- right-order-reverse-well-ordered: scattered = true, from right-order-topologies/scattered, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.ScatteredSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.scatteredSpace
-- right-order-reverse-well-ordered: scott = true, from right-order-topologies/scott, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.ScottTopologySpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.scottTopologySpace
-- right-order-reverse-well-ordered: t0 = true, from right-order-topologies/t0, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    T0Space (Topology.WithUpper X) := by
  exact inferInstance
-- right-order-reverse-well-ordered: weakly-locally-compact = true, from right-order-topologies/weakly-locally-compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] [h_countable : Countable X] (h_has_bot : ∃ x : X, IsBot x) [h_reverse_well_ordered : WellFoundedGT X] [h_nontrivial : Nontrivial X] :
    WeaklyLocallyCompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace
-- right-order-reverse-well-ordered: at-least-four-points = false
public theorem certe8491546c2316862 : ¬(4 ≤ Cardinal.mk (Topology.WithUpper (Fin 3))) :=
    TopologyByExample.SmallCardinalities.not_four (TopologyByExample.SmallCardinalities.fin_three)
-- right-order-reverse-well-ordered: at-least-three-points = true
public theorem certd8b9a39166d9bc44 : 3 ≤ Cardinal.mk (Topology.WithUpper (Fin 3)) :=
    (TopologyByExample.SmallCardinalities.fin_three).ge
-- right-order-reverse-well-ordered: biconnected = true
public theorem certda7cc426122683c4 : TopologyByExample.BiconnectedSpace (Topology.WithUpper (Fin 3)) :=
    TopologyByExample.three_point_chain_biconnected
-- right-order-reverse-well-ordered: door = false
public theorem certacf11a9f05792bef : ¬(TopologyByExample.DoorSpace (Topology.WithUpper (Fin 3))) :=
    TopologyByExample.RightOrderTopologies.three_not_door
-- right-order-reverse-well-ordered: has-dispersion-point = false
public theorem cert1658b38f272a5690 : ¬(TopologyByExample.HasDispersionPoint (Topology.WithUpper (Fin 3))) :=
    TopologyByExample.three_point_chain_not_hasDispersionPoint
-- right-order-unit-interval
noncomputable example : TopologicalSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := inferInstance
-- member right-order-unit-interval of right-order-topologies: hypothesis has-bot, has-top, not-reverse-well-ordered, embeds-in-reals; witness X := Icc (0 : ℝ) 1
noncomputable example : LinearOrder (Icc (0 : ℝ) 1) := inferInstance
example : ∃ x : (Icc (0 : ℝ) 1), IsBot x :=
    ⟨⊥, isBot_bot⟩
example : ∃ x : (Icc (0 : ℝ) 1), IsTop x :=
    ⟨⊤, isTop_top⟩
example : ¬WellFoundedGT (Icc (0 : ℝ) 1) :=
    TopologyByExample.RightOrderSourceRepresentatives.interval_not_wellFoundedGT ℝ
example : ∃ f : (Icc (0 : ℝ) 1) → ℝ, StrictMono f :=
    ⟨Subtype.val, fun _ _ h => h⟩
-- right-order-unit-interval: coherent = true, from right-order-topologies/coherent, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    TopologyByExample.CoherentSpace (Topology.WithUpper X) := by
  exact TopologyByExample.FamilyMainClosures.rightOrder_coherentSpace
-- right-order-unit-interval: compact = true, from right-order-topologies/compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    CompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.compactSpace h_has_bot
-- right-order-unit-interval: has-generic-point = true, from right-order-topologies/has-generic-point, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    TopologyByExample.HasGenericPoint (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.hasGenericPoint h_has_top
-- right-order-unit-interval: hereditarily-connected = true, from right-order-topologies/hereditarily-connected, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace
-- right-order-unit-interval: locally-compact = true, from right-order-topologies/locally-compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    LocallyCompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.LocalMore.upper
-- right-order-unit-interval: markov-rothberger = true, from right-order-topologies/markov-rothberger, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    TopologyByExample.CoverGames.Wins .point .one .current (Topology.WithUpper X) := by
  have h_nonempty : Nonempty X := ⟨h_has_bot.choose⟩
  have h_countable_coinitial : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]
  exact TopologyByExample.CoverGames.upper h_countable_coinitial
-- right-order-unit-interval: nonempty = true, from right-order-topologies/nonempty, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    Nonempty (Topology.WithUpper X) := by
  have h_nonempty : Nonempty X := ⟨h_has_bot.choose⟩
  exact inferInstance
-- right-order-unit-interval: scattered = false, from right-order-topologies/not-scattered, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper X)) := by
  exact TopologyByExample.RightOrderTopologies.not_scatteredSpace h_not_reverse_well_ordered
-- right-order-unit-interval: scott = true, from right-order-topologies/scott, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    TopologyByExample.ScottTopologySpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.scottTopologySpace
-- right-order-unit-interval: second-category = true, from right-order-topologies/second-category, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    ¬ IsMeagre (Set.univ : Set (Topology.WithUpper X)) := by
  have h_countable_bounded : ∀ s : Set X, s.Countable → BddAbove s := by solve_by_elim only [Nonempty.intro h_has_top.choose, TopologyByExample.RightOrderTopologies.countableBounded_of_isTop h_has_top]
  exact TopologyByExample.RightOrderTopologies.not_isMeagre_univ h_countable_bounded
-- right-order-unit-interval: second-countable = true, from right-order-topologies/second-countable, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    SecondCountableTopology (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.secondCountableTopology h_embeds_in_reals
-- right-order-unit-interval: t0 = true, from right-order-topologies/t0, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    T0Space (Topology.WithUpper X) := by
  exact inferInstance
-- right-order-unit-interval: weakly-locally-compact = true, from right-order-topologies/weakly-locally-compact, for every parameter of the hypothesis
example (X : Type u) [LinearOrder X] (h_has_bot : ∃ x : X, IsBot x) (h_has_top : ∃ x : X, IsTop x) (h_not_reverse_well_ordered : ¬WellFoundedGT X) (h_embeds_in_reals : ∃ f : X → ℝ, StrictMono f) :
    WeaklyLocallyCompactSpace (Topology.WithUpper X) := by
  exact TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace
-- right-order-unit-interval: arc-connected = true
public theorem cert1b251ad1f6169234 : TopologyByExample.ArcConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) :=
    TopologyByExample.RealRayArcs.arcConnectedSpace (X := Set.Icc (0 : ℝ) 1)
-- right-order-unit-interval: cardinality-c = true
public theorem certa47de2dfe67861d3 : Cardinal.mk (Topology.WithUpper (Icc (0 : ℝ) 1)) = Cardinal.continuum :=
    TopologyByExample.RightOrderSourceRepresentatives.interval_cardinality
-- right-order-unit-interval: fixed-point-property = true
public theorem certfe6eb5b7c07fdb6a : TopologyByExample.FixedPointProperty (Topology.WithUpper (Icc (0 : ℝ) 1)) :=
    TopologyByExample.FixedOrders.unit
-- right-order-unit-interval: has-countable-dispersion-set = false
public theorem certe005269949d37725 : ¬(TopologyByExample.HasCountableDispersionSet (Topology.WithUpper (Icc (0 : ℝ) 1))) :=
    TopologyByExample.FamilyMainClosures.rightOrderUnitInterval_not_hasCountableDispersionSet
-- right-order-unit-interval: has-isolated-point = false
public theorem certf66db9d2ca2837de : ¬(TopologyByExample.HasIsolatedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) :=
    TopologyByExample.IsolatedMore.unit
-- right-order-unit-interval: locally-arc-connected = true
public theorem cert2b6bbf0209fed580 : TopologyByExample.LocallyArcConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) :=
    TopologyByExample.RealRayArcs.locallyArcConnectedSpace (X := Set.Icc (0 : ℝ) 1)
-- right-order-unit-interval: sober = true
public theorem certef83705b110a968a : TopologyByExample.SoberSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) :=
    TopologyByExample.RightOrderSourceRepresentatives.interval_sober
-- right-order-unit-interval: spectral = false
public theorem cert47651f5b61fce287 : ¬(SpectralSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) :=
    TopologyByExample.RightOrderTopologies.not_spectral
-- rigid-square
noncomputable example : TopologicalSpace TopologyByExample.RigidSquare := inferInstance
-- rigid-square: compact = true
public theorem certb5a882ca67a2da6f : CompactSpace TopologyByExample.RigidSquare :=
    TopologyByExample.RigidSquare.compactSpace
-- rigid-square: contractible = true
public theorem cert67e4c032a4525a2a : ContractibleSpace TopologyByExample.RigidSquare :=
    TopologyByExample.RigidSquare.contractibleSpace
-- rigid-square: dim-at-most-one = false
public theorem certaadfdf28ec1a73ef : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidSquare) :=
    TopologyByExample.RigidSquare.not_dimAtMostOneSpace
-- rigid-square: finite-dimensional = true
public theorem cert8dfc22a0ddf1a7ca : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidSquare :=
    TopologyByExample.RigidSquare.finiteDimensionalSpace
-- rigid-square: fixed-point-property = true
public theorem certd181fddd9158bb8f : TopologyByExample.FixedPointProperty TopologyByExample.RigidSquare :=
    TopologyByExample.RigidSquare.fixedPointProperty
-- rigid-square: has-countable-dispersion-set = false
public theorem certc57d10cf296a5ad9 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidSquare) :=
    TopologyByExample.RigidSquare.not_hasCountableDispersionSet
-- rigid-square: locally-connected = true
public theorem certb1f179dfa7a892cc : LocallyConnectedSpace TopologyByExample.RigidSquare :=
    TopologyByExample.RigidSquare.locallyConnectedSpace
-- rigid-square: metrizable = true
public theorem cert646b6bbd1a5aeb6c : TopologicalSpace.MetrizableSpace TopologyByExample.RigidSquare :=
    TopologyByExample.RigidSquare.metrizableSpace
-- rigid-square: rigid = true
public theorem certc9842d8fa3f9dcf3 : TopologyByExample.RigidSpace TopologyByExample.RigidSquare :=
    TopologyByExample.RigidSquare.rigidSpace
-- Condition nonempty of rigid-square
public theorem cert9e940874c71fc0be : Nonempty TopologyByExample.RigidSquare :=
    @Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial
-- Condition nontrivial of rigid-square
public theorem certc29ddae04f877043 : Nontrivial TopologyByExample.RigidSquare :=
    TopologyByExample.RigidSquare.nontrivial
-- rigid-tree-layer-with-apex
noncomputable example : TopologicalSpace TopologyByExample.RigidTreeExtensions.SplitTree := inferInstance
-- rigid-tree-layer-with-apex: has-dispersion-point = true
public theorem cert35f5918fbe0941de : TopologyByExample.HasDispersionPoint TopologyByExample.RigidTreeExtensions.SplitTree :=
    inferInstance
-- rigid-tree-layer-with-apex: normal = false
public theorem cert40ccf85d04c77ca2 : ¬(NormalSpace TopologyByExample.RigidTreeExtensions.SplitTree) :=
    TopologyByExample.RigidTreeExtensions.SplitTree.not_normal
-- rigid-tree-layer-with-apex: path-connected = false
public theorem certd73bc9f8ee9cf48d : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidTreeExtensions.SplitTree) :=
    TopologyByExample.RigidTreeExtensions.SplitTree.not_pathConnected
-- rigid-tree-layer-with-apex: rigid = true
public theorem cert17ce3cc7f22e7543 : TopologyByExample.RigidSpace TopologyByExample.RigidTreeExtensions.SplitTree :=
    inferInstance
-- Condition nonempty of rigid-tree-layer-with-apex
public theorem cert1d36001072af5bea : Nonempty TopologyByExample.RigidTreeExtensions.SplitTree :=
    inferInstance
-- roy-lattice-space
noncomputable example : TopologicalSpace TopologyByExample.RoyLattice.Space := inferInstance
-- roy-lattice-space: countable = true
public theorem certfbb19e9071b36751 : Countable TopologyByExample.RoyLattice.Space :=
    inferInstance
-- roy-lattice-space: first-countable = true
public theorem certf6f2f3a02cc12845 : FirstCountableTopology TopologyByExample.RoyLattice.Space :=
    inferInstance
-- roy-lattice-space: has-dispersion-point = true
public theorem cert2f143d7afe422a8a : TopologyByExample.HasDispersionPoint TopologyByExample.RoyLattice.Space :=
    TopologyByExample.RoyLattice.hasDispersionPoint
-- roy-lattice-space: has-isolated-point = false
public theorem certda3c24fc3b4c9387 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RoyLattice.Space) :=
    TopologyByExample.RoyLattice.not_hasIsolatedPoint
-- roy-lattice-space: semiregular = false
public theorem certcafe14b8ebf32aae : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RoyLattice.Space) :=
    TopologyByExample.RoyLattice.not_semiregular
-- roy-lattice-space: urysohn = true
public theorem certc164dd8e6b52b6b4 : T25Space TopologyByExample.RoyLattice.Space :=
    inferInstance
-- Condition nonempty of roy-lattice-space
public theorem certdfce2a8f8912a6cc : Nonempty TopologyByExample.RoyLattice.Space :=
    inferInstance
-- Condition nontrivial of roy-lattice-space
public theorem cert103a089eb429b8f6 : Nontrivial TopologyByExample.RoyLattice.Space :=
    inferInstance
-- scattered-omega-one-double-top
noncomputable example : TopologicalSpace TopologyByExample.ScatteredOmegaOneDoubleTop := inferInstance
-- scattered-omega-one-double-top: biconnected = false
public theorem cert732d8da6186f478b : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ScatteredOmegaOneDoubleTop) :=
    TopologyByExample.ScatteredOmegaOneDoubleTop.not_biconnectedSpace
-- scattered-omega-one-double-top: cardinality-c = true
public theorem cert57b7961a9531dcd8 : Cardinal.mk TopologyByExample.ScatteredOmegaOneDoubleTop = Cardinal.continuum :=
    TopologyByExample.ScatteredOmegaOneDoubleTop.cardinality_continuum
-- scattered-omega-one-double-top: coherent = false
public theorem cert4c2fbfb7b550ed90 : ¬(TopologyByExample.CoherentSpace TopologyByExample.ScatteredOmegaOneDoubleTop) :=
    TopologyByExample.ScatteredOmegaOneDoubleTop.not_coherentSpace
-- scattered-omega-one-double-top: compact = false
public theorem cert7d168afdb33948cb : ¬(CompactSpace TopologyByExample.ScatteredOmegaOneDoubleTop) :=
    TopologyByExample.CompactParacompactProfiles.scatteredOmegaOneDoubleTop_not_compactSpace
-- scattered-omega-one-double-top: connected = true
public theorem certc1873d728847d4c2 : PreconnectedSpace TopologyByExample.ScatteredOmegaOneDoubleTop :=
    TopologyByExample.ScatteredOmegaOneDoubleTop.preconnectedSpace
-- scattered-omega-one-double-top: countable-chain-condition = false
public theorem cert29e867ced98c124d : ¬(∀ S : Set (Set TopologyByExample.ScatteredOmegaOneDoubleTop), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.ScatteredOmegaOneDoubleTop.not_ccc
-- scattered-omega-one-double-top: countably-compact = true
public theorem cert09e709500faaf981 : CountablyCompactSpace TopologyByExample.ScatteredOmegaOneDoubleTop :=
    TopologyByExample.ScatteredOmegaOneDoubleTop.countablyCompactSpace
-- scattered-omega-one-double-top: finite-cantor-bendixson-rank = false
public theorem certa58aecc55fee058e : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.ScatteredOmegaOneDoubleTop) :=
    TopologyByExample.ScatteredOmegaOneDoubleTop.not_finiteRank
-- scattered-omega-one-double-top: first-countable = true
public theorem certde8957da0feee754 : FirstCountableTopology TopologyByExample.ScatteredOmegaOneDoubleTop :=
    TopologyByExample.ScatteredOmegaOneDoubleTop.firstCountableTopology
-- scattered-omega-one-double-top: has-countable-dispersion-set = false
public theorem cert0c79278ae4f46d23 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.ScatteredOmegaOneDoubleTop) :=
    TopologyByExample.ScatteredOmegaOneDoubleTop.not_hasCountableDispersionSet
-- scattered-omega-one-double-top: normal = false
public theorem certe5b7c3d83abfccfa : ¬(NormalSpace TopologyByExample.ScatteredOmegaOneDoubleTop) :=
    TopologyByExample.ScatteredOmegaOneDoubleTop.not_normalSpace
-- scattered-omega-one-double-top: scattered = true
public theorem cert4ef9489c23cdbc77 : TopologyByExample.ScatteredSpace TopologyByExample.ScatteredOmegaOneDoubleTop :=
    TopologyByExample.ScatteredOmegaOneDoubleTop.scatteredSpace
-- scattered-omega-one-double-top: semiregular = false
public theorem cert2315e820e7c96640 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.ScatteredOmegaOneDoubleTop) :=
    TopologyByExample.ScatteredOmegaOneDoubleTop.not_semiregularSpace
-- scattered-omega-one-double-top: strongly-connected = false
public theorem certc7e06581175a6ea5 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ScatteredOmegaOneDoubleTop) :=
    TopologyByExample.ScatteredOmegaOneDoubleTop.not_stronglyConnectedSpace
-- scattered-omega-one-double-top: weakly-locally-compact = false
public theorem certd0b60ace41253d5c : ¬(WeaklyLocallyCompactSpace TopologyByExample.ScatteredOmegaOneDoubleTop) :=
    TopologyByExample.ScatteredOmegaOneDoubleTop.not_weaklyLocallyCompactSpace
-- Condition nonempty of scattered-omega-one-double-top
public theorem cert7ee3d1201f53c703 : Nonempty TopologyByExample.ScatteredOmegaOneDoubleTop :=
    inferInstance
-- Condition nontrivial of scattered-omega-one-double-top
public theorem cert9c9c4c4a6d6888ec : Nontrivial TopologyByExample.ScatteredOmegaOneDoubleTop :=
    inferInstance
-- split-origin-hewitt-corkscrew
noncomputable example : TopologicalSpace TopologyByExample.SplitOriginHewittCorkscrew.Space := inferInstance
-- split-origin-hewitt-corkscrew: cardinality-c = true
public theorem cert86c971d360b01851 : Cardinal.mk TopologyByExample.SplitOriginHewittCorkscrew.Space = Cardinal.continuum :=
    TopologyByExample.MediumCluster6MainClosures.splitCork_card
-- split-origin-hewitt-corkscrew: countable-chain-condition = false
public theorem cert13412319802df84a : ¬(∀ S : Set (Set TopologyByExample.SplitOriginHewittCorkscrew.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster6MainClosures.splitCork_not_ccc
-- split-origin-hewitt-corkscrew: countably-metacompact = true
public theorem cert50c0d826915997bb : TopologyByExample.CountablyMetacompactSpace TopologyByExample.SplitOriginHewittCorkscrew.Space :=
    TopologyByExample.SplitOriginHewittCorkscrew.countablyMetacompactSpace
-- split-origin-hewitt-corkscrew: countably-paracompact = false
public theorem certb10c12fb7185647f : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.SplitOriginHewittCorkscrew.Space) :=
    TopologyByExample.MediumCluster6MainClosures.splitCork_not_countablyParacompactSpace
-- split-origin-hewitt-corkscrew: frechet-urysohn = false
public theorem cert1559fda05b7b9c2d : ¬(FrechetUrysohnSpace TopologyByExample.SplitOriginHewittCorkscrew.Space) :=
    TopologyByExample.MediumCluster6MainClosures.splitCork_not_frechetUrysohnSpace
-- split-origin-hewitt-corkscrew: has-countable-dispersion-set = false
public theorem cert8e01763e1722aa95 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.SplitOriginHewittCorkscrew.Space) :=
    TopologyByExample.MediumCluster6MainClosures.splitCork_not_hasCountableDispersionSet
-- split-origin-hewitt-corkscrew: locally-path-connected = true
public theorem cert439e3c1bfc4e918a : LocallyPathConnectedSpace TopologyByExample.SplitOriginHewittCorkscrew.Space :=
    TopologyByExample.SplitOriginHewittCorkscrew.locallyPathConnectedSpace
-- split-origin-hewitt-corkscrew: metacompact = false
public theorem certc2a52fe4659e27d9 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.SplitOriginHewittCorkscrew.Space) :=
    TopologyByExample.MediumCluster6MainClosures.splitCork_not_metacompactSpace
-- split-origin-hewitt-corkscrew: second-category = false
public theorem cert3bba86d4933b58b7 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.SplitOriginHewittCorkscrew.Space)) :=
    TopologyByExample.MediumCluster6MainClosures.splitCork_not_secondCategory
-- split-origin-hewitt-corkscrew: semiregular = true
public theorem cert186a6e6871dcfa68 : TopologyByExample.SemiregularSpace TopologyByExample.SplitOriginHewittCorkscrew.Space :=
    TopologyByExample.MediumCluster6MainClosures.splitCork_semiregularSpace
-- split-origin-hewitt-corkscrew: sequential = true
public theorem certb56d5c3da7ffb2c4 : SequentialSpace TopologyByExample.SplitOriginHewittCorkscrew.Space :=
    TopologyByExample.MediumCluster6MainClosures.splitCork_sequentialSpace
-- split-origin-hewitt-corkscrew: strongly-connected = true
public theorem cert149d3fcaafe77057 : TopologyByExample.StronglyConnectedSpace TopologyByExample.SplitOriginHewittCorkscrew.Space :=
    TopologyByExample.SplitOriginHewittCorkscrew.stronglyConnectedSpace
-- split-origin-hewitt-corkscrew: t2 = true
public theorem certa1d0dee11271b541 : T2Space TopologyByExample.SplitOriginHewittCorkscrew.Space :=
    TopologyByExample.SplitOriginHewittCorkscrew.t2Space
-- split-origin-hewitt-corkscrew: urysohn = false
public theorem certaa374a32a87c5d44 : ¬(T25Space TopologyByExample.SplitOriginHewittCorkscrew.Space) :=
    TopologyByExample.SplitOriginHewittCorkscrew.not_urysohnSpace
-- Condition nonempty of split-origin-hewitt-corkscrew
public theorem certa95f34d4122d5c0d : Nonempty TopologyByExample.SplitOriginHewittCorkscrew.Space :=
    inferInstance
-- Condition nontrivial of split-origin-hewitt-corkscrew
public theorem certe1b6b7be41740962 : Nontrivial TopologyByExample.SplitOriginHewittCorkscrew.Space :=
    inferInstance
-- t2-torsion-non-compact-open-double
noncomputable example : TopologicalSpace TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.DoublePoint := inferInstance
-- t2-torsion-non-compact-open-double: compact-open-homeo-group = false
public theorem cert7659217055ecd163 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.DoublePoint) :=
    TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.double_not_compactOpenHomeoGroup
-- t2-torsion-non-compact-open-double: homeomorphism-fixed-point-property = false
public theorem cert8e1d4c08f191ce54 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.DoublePoint) :=
    TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.double_not_hfpp
-- t2-torsion-non-compact-open-double: t2 = true
public theorem cert434ba26ba48c4423 : T2Space TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.DoublePoint :=
    TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.double_t2Space
-- t2-torsion-non-compact-open-double: torsion-homeomorphism-group = true
public theorem cert6617bfeda21118a4 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.DoublePoint :=
    TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.double_torsionHomeomorphismGroup
-- Condition nonempty of t2-torsion-non-compact-open-double
public theorem cert3fa14f52847acc41 : Nonempty TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.DoublePoint :=
    inferInstance
-- Condition nontrivial of t2-torsion-non-compact-open-double
public theorem cert7e0fd7f3995aa896 : Nontrivial TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.DoublePoint :=
    inferInstance
-- torus
noncomputable example : TopologicalSpace (Circle × Circle) := inferInstance
-- torus: admits-topological-group-structure = true
public theorem cert938ff529a0019f11 : TopologyByExample.AdmitsTopologicalGroupStructure (Circle × Circle) :=
    TopologyByExample.PolishSpaces.torus_admitsTopologicalGroupStructure
-- torus: contractible = false
public theorem certb7a53f180d133f57 : ¬(ContractibleSpace (Circle × Circle)) :=
    TopologyByExample.PolishSpaces.torus_not_contractible
-- torus: countable-dense-homogeneous = true
public theorem cert421ff1e191358375 : TopologyByExample.CountableDenseHomogeneousSpace (Circle × Circle) :=
    TopologyByExample.PolishSpaces.torus_countableDenseHomogeneous
-- torus: dim-at-most-one = false
public theorem cert0c4baaa17ed91c1f : ¬(TopologyByExample.DimAtMostOneSpace (Circle × Circle)) :=
    TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_torus
-- torus: embeddable-in-real-line = false
public theorem certf2c50ff8ef6ebc2b : ¬(TopologyByExample.EmbeddableInRealLine (Circle × Circle)) :=
    TopologyByExample.PolishSpaces.torus_not_embeddableInRealLine
-- torus: euler-characteristic-zero = true
public theorem cert6e90967e869ea2e0 : TopologyByExample.EulerCharacteristicZeroSpace (Circle × Circle) :=
    TopologyByExample.CWManifolds.torus_eulerCharacteristicZero
-- torus: finite-dimensional = true
public theorem certa343052cf8f64096 : TopologyByExample.FiniteDimensionalSpace (Circle × Circle) :=
    TopologyByExample.PolishSpaces.torus_finiteDimensional
-- torus: finitely-generated-homology = true
public theorem cert7e8f9c57c57bbb4c : TopologyByExample.FinitelyGeneratedHomologySpace (Circle × Circle) :=
    TopologyByExample.CWManifolds.torus_finitelyGeneratedHomology
-- torus: has-countable-dispersion-set = false
public theorem certbccb08da57b22374 : ¬(TopologyByExample.HasCountableDispersionSet (Circle × Circle)) :=
    TopologyByExample.PolishSpaces.torus_not_hasCountableDispersionSet
-- torus: locally-orderable = false
public theorem cert252180cbb4e6fcab : ¬(TopologyByExample.LocallyOrderableSpace (Circle × Circle)) :=
    TopologyByExample.LocalOrder.torus
-- torus: torsion-free-homology = true
public theorem cert7f6beacef9c09019 : TopologyByExample.TorsionFreeHomologySpace (Circle × Circle) :=
    TopologyByExample.CWManifolds.torus_torsionFreeHomology
-- torus: trivial-first-homology = false
public theorem cert11020704ae7ce894 : ¬(TopologyByExample.TrivialFirstHomologySpace (Circle × Circle)) :=
    TopologyByExample.CWManifolds.torus_not_trivialFirstHomology
-- Result torus/compact-group: A compact commutative group
noncomputable example := @TopologyByExample.Torus.compactSpace_isTopologicalGroup_comm
assert_standard_axioms TopologyByExample.Torus.compactSpace_isTopologicalGroup_comm
-- two-indiscrete-pairs
noncomputable example : TopologicalSpace (WithTopology Bool ⊤ ⊕ WithTopology Bool ⊤) := inferInstance
-- two-indiscrete-pairs: countable = true
public theorem cert40c2d648e9fe86a1 : Countable (WithTopology Bool ⊤ ⊕ WithTopology Bool ⊤) :=
    inferInstance
-- two-indiscrete-pairs: homogeneous = true
public theorem cert18f94114204bd2bb : TopologyByExample.HomogeneousSpace (WithTopology Bool ⊤ ⊕ WithTopology Bool ⊤) :=
    @TopologyByExample.PolishSpaces.sum_homogeneous_of_homogeneous_self _ _ (@TopologyByExample.PolishSpaces.bihomogeneous_homogeneous _ _ (@TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_bihomogeneous _ _ TopologyByExample.indiscrete_stronglyTwoHomogeneous))
-- two-indiscrete-pairs: at-least-four-points = true
public theorem cert2903aed1292c0ce3 : 4 ≤ Cardinal.mk (WithTopology Bool ⊤ ⊕ WithTopology Bool ⊤) :=
    by rw [TopologyByExample.Cardinals.Sizes.twoIndiscretePairs]
-- Result two-indiscrete-pairs/kolmogorov-quotient: The Kolmogorov quotient is discrete
noncomputable example := @TopologyByExample.IndiscreteSums.discreteTopology_separationQuotient_pairSum
assert_standard_axioms TopologyByExample.IndiscreteSums.discreteTopology_separationQuotient_pairSum
-- ultrafilter-doubled-rationals
noncomputable example : TopologicalSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRationals := inferInstance
-- ultrafilter-doubled-rationals: biconnected = true
public theorem cert3bda7d29ae52a086 : TopologyByExample.BiconnectedSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRationals :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRationals.biconnectedSpace
-- ultrafilter-doubled-rationals: coherent = false
public theorem cert983a96084229b83d : ¬(TopologyByExample.CoherentSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRationals) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterDoubledRationals.not_coherentSpace
-- ultrafilter-doubled-rationals: countable = true
public theorem certfa64569e4dda8045 : Countable TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRationals :=
    TopologyByExample.DispersionCardinality.doubledRationals_countable
-- ultrafilter-doubled-rationals: countably-metacompact = true
public theorem cert8923f9cfcc2fff7d : TopologyByExample.CountablyMetacompactSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRationals :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRationals.countablyMetacompactSpace
-- ultrafilter-doubled-rationals: first-countable = false
public theorem certc8ff64fd3f9d50b6 : ¬(FirstCountableTopology TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRationals) :=
    TopologyByExample.LiphamSpaces.ultrafilterDoubledRationals_not_firstCountable
-- ultrafilter-doubled-rationals: has-dispersion-point = false
public theorem cert4b4aabea73094dcd : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRationals) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRationals.not_hasDispersionPoint
-- ultrafilter-doubled-rationals: homogeneous = false
public theorem cert5c43fbc8da1c8342 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRationals) :=
    TopologyByExample.LiphamSpaces.ultrafilterDoubledRationals_not_homogeneous
-- ultrafilter-doubled-rationals: locally-connected = false
public theorem cert8cb062f27fab0e73 : ¬(LocallyConnectedSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRationals) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRationals.not_locallyConnectedSpace
-- ultrafilter-doubled-rationals: paracompact = false
public theorem certca4b7249c6c78de3 : ¬(ParacompactSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRationals) :=
    TopologyByExample.CompactParacompactProfiles.ultrafilterDoubledRationals_not_paracompactSpace
-- ultrafilter-doubled-rationals: semiregular = false
public theorem cert5d4adee4768e617b : ¬(TopologyByExample.SemiregularSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRationals) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterDoubledRationals.not_semiregularSpace
-- ultrafilter-doubled-rationals: sequential = false
public theorem certbd644ebeea8cee8f : ¬(SequentialSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRationals) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterDoubledRationals.not_sequentialSpace
-- ultrafilter-doubled-rationals: strongly-connected = true
public theorem certf66aefad7ff435ae : TopologyByExample.StronglyConnectedSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRationals :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRationals.stronglyConnectedSpace
-- ultrafilter-doubled-rationals: t1 = true
public theorem certb4d32364944e5486 : T1Space TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRationals :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRationals.t1Space
-- ultrafilter-doubled-rationals: t2 = false
public theorem certd580b28fb602bbc0 : ¬(T2Space TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRationals) :=
    TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRationals.not_t2Space
-- ultrafilter-doubled-rationals: unique-sequential-limits = false
public theorem cert735e9f48f2027354 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRationals) :=
    TopologyByExample.MultipleLimits.rationals
-- ultrafilter-doubled-rationals: weakly-locally-compact = false
public theorem cert7302ec5e70cea362 : ¬(WeaklyLocallyCompactSpace TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRationals) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterDoubledRationals.not_weaklyLocallyCompactSpace
-- Condition nonempty of ultrafilter-doubled-rationals
public theorem certbe32cbc50b416886 : Nonempty TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRationals :=
    inferInstance
-- Condition nontrivial of ultrafilter-doubled-rationals
public theorem cert1029cd4245154faa : Nontrivial TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRationals :=
    inferInstance

end TopologyByExample.Generated.ContentCheck.Spaces11
