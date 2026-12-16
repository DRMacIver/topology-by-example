/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Prelude
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Cardinals.StandardQualitative
public import TopologyByExample.ForbiddenTriples.Cardinals
public import TopologyByExample.ForbiddenTriples.Games
public import TopologyByExample.ForbiddenTriples.GamesCompact
public import TopologyByExample.ForbiddenTriples.GamesExamples
public import TopologyByExample.ForbiddenTriples.GamesFinite
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions0
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions1
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions2
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions3
public import TopologyByExample.ForbiddenTriples.LocalOrder
public import TopologyByExample.ForbiddenTriples.LocalPaths
public import TopologyByExample.ForbiddenTriples.Separation
public import TopologyByExample.ForbiddenTriples.SeparationExhaustion
public import TopologyByExample.ForbiddenTriples.SeparationRadial
public import TopologyByExample.ForbiddenTriples.SeparationTransitive
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Operators.CofiniteRefinement
public import TopologyByExample.Operators.CofiniteSober
public import TopologyByExample.Operators.CoherentRetract
public import TopologyByExample.Operators.CoreCardinalityTransfers
public import TopologyByExample.Operators.CoreDuplicateTransfers
public import TopologyByExample.Operators.CoreExtensionTransfers
public import TopologyByExample.Operators.CoreOnePointTransfers
public import TopologyByExample.Operators.CorePowerTransfers
public import TopologyByExample.Operators.CoreProductTransfers
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.DomainPowers
public import TopologyByExample.Operators.DuplicateSeparation
public import TopologyByExample.Operators.DuplicateTransfers
public import TopologyByExample.Operators.GapTransfers
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointBlowUp
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SmythPowerdomain.Rat
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Operators.WedgeBlowUpCovering
public import TopologyByExample.Spaces.AntipodalSequences
public import TopologyByExample.Spaces.ArcProducts
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BingPart01
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CocountableCopies
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
public import TopologyByExample.Spaces.CompactHausdorffBatch7Track1
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.CozeroStarTree
public import TopologyByExample.Spaces.DoorPairs
public import TopologyByExample.Spaces.EulerComponents
public import TopologyByExample.Spaces.EvaluationGlue
public import TopologyByExample.Spaces.FiniteSupportCocountable
public import TopologyByExample.Spaces.FiniteSupportExtension
public import TopologyByExample.Spaces.FiniteSupportPaths
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.GenericLuzinSelection
public import TopologyByExample.Spaces.HewittBands
public import TopologyByExample.Spaces.IntervalFan
public import TopologyByExample.Spaces.KannanBranches
public import TopologyByExample.Spaces.LargeBlockTrees
public import TopologyByExample.Spaces.OpenSpectrum
public import TopologyByExample.Spaces.PointStar
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.RigidCozero
public import TopologyByExample.Spaces.StarMetrization
public import TopologyByExample.Spaces.UltraHeights
public import TopologyByExample.Spaces.UltraconnectedSupports
public import TopologyByExample.Theorems.AbelianSummands
public import TopologyByExample.Theorems.AlexandrovBiconnectedCoherent
public import TopologyByExample.Theorems.AlexandrovDSpaceScattered
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AlmostDisjointFamily
public import TopologyByExample.Theorems.AlphaPairs
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.AntiSequential
public import TopologyByExample.Theorems.ArcConnectedObstructions
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcLikeApproximation
public import TopologyByExample.Theorems.ArcLikeCharacterization
public import TopologyByExample.Theorems.ArcScattered
public import TopologyByExample.Theorems.ArtinianHomology
public import TopologyByExample.Theorems.ArtinianLoops
public import TopologyByExample.Theorems.AttachedNormal
public import TopologyByExample.Theorems.BelowMeasurable
public import TopologyByExample.Theorems.BetaPairs
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.BiconnectedStrong
public import TopologyByExample.Theorems.BinaryHomology
public import TopologyByExample.Theorems.BinaryHomotopy
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.ButterflyNonextension
public import TopologyByExample.Theorems.CWAbelian
public import TopologyByExample.Theorems.CWAspherical
public import TopologyByExample.Theorems.CWCompact1D
public import TopologyByExample.Theorems.CWCompactTheorems
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexOperators
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWCoverEulerHSpace
public import TopologyByExample.Theorems.CWHopf
public import TopologyByExample.Theorems.CWNormal
public import TopologyByExample.Theorems.CWTorus
public import TopologyByExample.Theorems.CantorAvoidance
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CardinalArithmeticCases
public import TopologyByExample.Theorems.CardinalityAlephOne
public import TopologyByExample.Theorems.CardinalityBounds
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.CdhGerms
public import TopologyByExample.Theorems.CdhOrbits
public import TopologyByExample.Theorems.CdhStabilizers
public import TopologyByExample.Theorems.ChainFullNormality
public import TopologyByExample.Theorems.ChartCardinality
public import TopologyByExample.Theorems.ChoquetPairs
public import TopologyByExample.Theorems.ClopenHSpace
public import TopologyByExample.Theorems.ClosedCompactTests
public import TopologyByExample.Theorems.ClosedCoverTransfers
public import TopologyByExample.Theorems.ClosedDiscreteContinuum
public import TopologyByExample.Theorems.ClosedExtensionObstructions
public import TopologyByExample.Theorems.ClosedExtensionSelectionGames
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CofiniteConnected
public import TopologyByExample.Theorems.CollapseQuotient
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CollectionwisePairs
public import TopologyByExample.Theorems.CompactAbelian.PeterWeyl
public import TopologyByExample.Theorems.CompactAbelianAction
public import TopologyByExample.Theorems.CompactAbelianFinite
public import TopologyByExample.Theorems.CompactAvoidance
public import TopologyByExample.Theorems.CompactBiconnectedAndIndiscreteTransfers
public import TopologyByExample.Theorems.CompactBiconnectedObstructions
public import TopologyByExample.Theorems.CompactBihomogeneity
public import TopologyByExample.Theorems.CompactGroupCcc
public import TopologyByExample.Theorems.CompactHausdorffBatch14PFA
public import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
public import TopologyByExample.Theorems.CompactHausdorffBatch4ZfcTheorems
public import TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems
public import TopologyByExample.Theorems.CompactHausdorffBatch7Yakovlev
public import TopologyByExample.Theorems.CompactHausdorffBatch9Exclusions
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
public import TopologyByExample.Theorems.CompactHausdorffParacompactOrderTheorems
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactHausdorffTransfers
public import TopologyByExample.Theorems.CompactInterior
public import TopologyByExample.Theorems.CompactLimits
public import TopologyByExample.Theorems.CompactOpenHomeoProducts
public import TopologyByExample.Theorems.CompactOrbitCounts
public import TopologyByExample.Theorems.CompactParacompactTransfers
public import TopologyByExample.Theorems.CompactSupportBounds
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.CompleteLocallyConnected
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.CompletelyMetrizableUnion
public import TopologyByExample.Theorems.CompletelyNormalDSpaceSober
public import TopologyByExample.Theorems.Composants
public import TopologyByExample.Theorems.ConcentratedSelection
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.Consolidated.CWFirstHomology
public import TopologyByExample.Theorems.ContractibleOrder
public import TopologyByExample.Theorems.CoreCompactNormal
public import TopologyByExample.Theorems.CoreCompactPower
public import TopologyByExample.Theorems.CoreCompactTransfers
public import TopologyByExample.Theorems.CountableClopenComponents
public import TopologyByExample.Theorems.CountableClopens
public import TopologyByExample.Theorems.CountableDimensionObstructions
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.CountableExtent
public import TopologyByExample.Theorems.CountableExtentCover
public import TopologyByExample.Theorems.CountableExtentEmbeddings
public import TopologyByExample.Theorems.CountableOpenOrbits
public import TopologyByExample.Theorems.CountableRemainderMetacompact
public import TopologyByExample.Theorems.CountableScottSobriety
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CountableWellFiltered
public import TopologyByExample.Theorems.CountablyCompactRegular
public import TopologyByExample.Theorems.CountablyMetacompactProducts
public import TopologyByExample.Theorems.CoverBounds
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CozeroTransfers
public import TopologyByExample.Theorems.CozeroWedge
public import TopologyByExample.Theorems.CuratedPruningPass1
public import TopologyByExample.Theorems.CuratedPruningPass2
public import TopologyByExample.Theorems.CuratedPruningPass3
public import TopologyByExample.Theorems.CutMore
public import TopologyByExample.Theorems.CutPointExamples
public import TopologyByExample.Theorems.CutPointMaps
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.DendriteRetractions
public import TopologyByExample.Theorems.DenseCompleteGDelta
public import TopologyByExample.Theorems.DenseIntervalHomeomorphisms
public import TopologyByExample.Theorems.DenseOpenRefinement
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.Developments
public import TopologyByExample.Theorems.DimensionOrigins
public import TopologyByExample.Theorems.DimensionPairs
public import TopologyByExample.Theorems.DispersionHomotopy
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DispersionT0
public import TopologyByExample.Theorems.DomainProducts
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryFrontierTheorems
public import TopologyByExample.Theorems.DomainTheoryLandmarks
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerCompactProduct
public import TopologyByExample.Theorems.DowkerTransfers
public import TopologyByExample.Theorems.DuplicateCovering
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.EuclideanEmbedding
public import TopologyByExample.Theorems.ExactCardinalityTransfers
public import TopologyByExample.Theorems.ExtensionDispersion
public import TopologyByExample.Theorems.ExtensionHSpace
public import TopologyByExample.Theorems.ExtensionTransfers
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FactorTransfers
public import TopologyByExample.Theorems.FewMapsConsequences
public import TopologyByExample.Theorems.FiniteCovers
public import TopologyByExample.Theorems.FiniteDimensionalSobriety
public import TopologyByExample.Theorems.FiniteOrbitsRank
public import TopologyByExample.Theorems.FirstCountableGroup
public import TopologyByExample.Theorems.FirstLocalOrder
public import TopologyByExample.Theorems.FrechetCWBaire
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GeneralTopologyDefinitions
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.GoodManifoldPairs
public import TopologyByExample.Theorems.GreedyAverage
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HalfLineCharts
public import TopologyByExample.Theorems.HarvestedImplications
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HereditarilyConnectedDispersion
public import TopologyByExample.Theorems.HereditarilyDecomposableInverseLimits
public import TopologyByExample.Theorems.HereditarilyLindelofPSpaceLocallyConnected
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomogeneousNoetherian
public import TopologyByExample.Theorems.HomologyPairs
public import TopologyByExample.Theorems.HomotopyMoreCross
public import TopologyByExample.Theorems.HyperconnectedDispersion
public import TopologyByExample.Theorems.HyperconnectedMetacompact
public import TopologyByExample.Theorems.IndecomposableContinua
public import TopologyByExample.Theorems.IndecomposableInverseLimits
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IndiscreteFactorArcs
public import TopologyByExample.Theorems.InseparableActions
public import TopologyByExample.Theorems.IntervalPathExtension
public import TopologyByExample.Theorems.IsolatedComposition
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.KTwoHausdorffCompactOpenBasis
public import TopologyByExample.Theorems.Katetov
public import TopologyByExample.Theorems.KatetovSequence
public import TopologyByExample.Theorems.LexicographicSum
public import TopologyByExample.Theorems.LindelofCharacterBound
public import TopologyByExample.Theorems.LiphamLocallyConnectedObstructions
public import TopologyByExample.Theorems.LiphamObstructionsWave3
public import TopologyByExample.Theorems.LocalArcBasics
public import TopologyByExample.Theorems.LocalCharacter
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalOrderCover
public import TopologyByExample.Theorems.LocalOrderHomology
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LocalSeparation
public import TopologyByExample.Theorems.LocallyCompactCompression
public import TopologyByExample.Theorems.LocallyConnectedZeroDimensional
public import TopologyByExample.Theorems.LocallyRelativelyCompactStronglyParacompact
public import TopologyByExample.Theorems.LongPowerHomotopy
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MADLabelled
public import TopologyByExample.Theorems.ManifoldDimension
public import TopologyByExample.Theorems.MathiasAnalytic
public import TopologyByExample.Theorems.MeasurableExamples
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MoreCompressions
public import TopologyByExample.Theorems.MultipleOriginArcs
public import TopologyByExample.Theorems.NestedSubcontinua
public import TopologyByExample.Theorems.NetworkPairs
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.NoetherianAction
public import TopologyByExample.Theorems.NoetherianDispersion
public import TopologyByExample.Theorems.NoetherianGames
public import TopologyByExample.Theorems.NoetherianLocallyPathConnected
public import TopologyByExample.Theorems.NoetherianScott
public import TopologyByExample.Theorems.NoetherianValues
public import TopologyByExample.Theorems.NormalCountablyMetacompact
public import TopologyByExample.Theorems.NormalDimension
public import TopologyByExample.Theorems.NormalParacompactScattered
public import TopologyByExample.Theorems.NormalRealProduct
public import TopologyByExample.Theorems.NotT1BiconnectedNoDispersion
public import TopologyByExample.Theorems.OmegaBounded
public import TopologyByExample.Theorems.OnePointCompactification
public import TopologyByExample.Theorems.OnePointCompactlyGenerated
public import TopologyByExample.Theorems.OnePointCompletelyNormal
public import TopologyByExample.Theorems.OpenExtensionArcs
public import TopologyByExample.Theorems.OpenOrbitDomain
public import TopologyByExample.Theorems.OpenOrbitSeparation
public import TopologyByExample.Theorems.OpenProblemTheorems
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.OrderIntervals
public import TopologyByExample.Theorems.OrderRefinement
public import TopologyByExample.Theorems.OrderTopology
public import TopologyByExample.Theorems.OrderTopologyIllustrations
public import TopologyByExample.Theorems.OrderedContraction
public import TopologyByExample.Theorems.OrdinalExamples
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesCompactness
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.PairDensity
public import TopologyByExample.Theorems.PairLoops
public import TopologyByExample.Theorems.ParacompactRealcompactness
public import TopologyByExample.Theorems.ParacompactSigmaLocallyFinite
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.ParovicenkoCH
public import TopologyByExample.Theorems.PartitionTopology
public import TopologyByExample.Theorems.PathDispersion
public import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.PathlessCone
public import TopologyByExample.Theorems.PathlessConeDowker
public import TopologyByExample.Theorems.PathlessConeLocal
public import TopologyByExample.Theorems.PathlessConeTransfers
public import TopologyByExample.Theorems.PathlessHomology
public import TopologyByExample.Theorems.PerfectCountableProducts
public import TopologyByExample.Theorems.PerfectMetacompact
public import TopologyByExample.Theorems.PerfectSecondCountableProduct
public import TopologyByExample.Theorems.PerfectShrinking
public import TopologyByExample.Theorems.PerfectlyNormalSigmaBasis
public import TopologyByExample.Theorems.PiAlexandrov
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PiBounds
public import TopologyByExample.Theorems.PiCech
public import TopologyByExample.Theorems.PiChains
public import TopologyByExample.Theorems.PiCharacterTransfers
public import TopologyByExample.Theorems.PiCharts
public import TopologyByExample.Theorems.PiCharts4
public import TopologyByExample.Theorems.PiChoquet
public import TopologyByExample.Theorems.PiCofinite
public import TopologyByExample.Theorems.PiCollection
public import TopologyByExample.Theorems.PiCollectionMore
public import TopologyByExample.Theorems.PiCorson
public import TopologyByExample.Theorems.PiCut
public import TopologyByExample.Theorems.PiDevelopments
public import TopologyByExample.Theorems.PiDoors
public import TopologyByExample.Theorems.PiEmbed4
public import TopologyByExample.Theorems.PiFocal
public import TopologyByExample.Theorems.PiKSpaces
public import TopologyByExample.Theorems.PiLarge
public import TopologyByExample.Theorems.PiLimits
public import TopologyByExample.Theorems.PiLocal
public import TopologyByExample.Theorems.PiLocalOrder
public import TopologyByExample.Theorems.PiOrder4
public import TopologyByExample.Theorems.PiOrdered
public import TopologyByExample.Theorems.PiOrdinals
public import TopologyByExample.Theorems.PiPaths
public import TopologyByExample.Theorems.PiProx
public import TopologyByExample.Theorems.PiReal4
public import TopologyByExample.Theorems.PiRefinements
public import TopologyByExample.Theorems.PiSelection
public import TopologyByExample.Theorems.PiSeparation
public import TopologyByExample.Theorems.PiSmallConnected
public import TopologyByExample.Theorems.PiSmallNetworks
public import TopologyByExample.Theorems.PiToronto
public import TopologyByExample.Theorems.PiVectors
public import TopologyByExample.Theorems.PiWellBased
public import TopologyByExample.Theorems.PiWhitehead
public import TopologyByExample.Theorems.PlaneBaire
public import TopologyByExample.Theorems.PlaneClosedCover
public import TopologyByExample.Theorems.PointClosureGDelta
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PointStrategies
public import TopologyByExample.Theorems.PointTests
public import TopologyByExample.Theorems.PointwiseSeparation
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishCdhDispersion
public import TopologyByExample.Theorems.PolishGraph
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExclusionsV3
public import TopologyByExample.Theorems.PolishSpacesGlue
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.PolishSpacesOperators2
public import TopologyByExample.Theorems.PolishSpacesOrderDim
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
public import TopologyByExample.Theorems.PolishSpacesZeroDimChar
public import TopologyByExample.Theorems.PolishSpacesZeroDimClose
public import TopologyByExample.Theorems.PowerContinuum
public import TopologyByExample.Theorems.PowerDimensions
public import TopologyByExample.Theorems.PrespectralPower
public import TopologyByExample.Theorems.ProductWeakSeparationTransfers
public import TopologyByExample.Theorems.PropertyCombinations
public import TopologyByExample.Theorems.ProximalCovers
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.PunctiformActions
public import TopologyByExample.Theorems.PuncturedPlane
public import TopologyByExample.Theorems.QuasiSoberCompactOpenBasis
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.RadialTests
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.ReciprocalSubsets
public import TopologyByExample.Theorems.RefinementSequences
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.RigidStarTree
public import TopologyByExample.Theorems.SampleTrivialResolutions
public import TopologyByExample.Theorems.ScaleHurewicz
public import TopologyByExample.Theorems.ScatteredActions
public import TopologyByExample.Theorems.ScatteredMetricGDelta
public import TopologyByExample.Theorems.ScatteredStudyObstructions
public import TopologyByExample.Theorems.ScatteredZeroDimensional
public import TopologyByExample.Theorems.ScottKOneSpace
public import TopologyByExample.Theorems.SecondCountable
public import TopologyByExample.Theorems.SelectionBasic
public import TopologyByExample.Theorems.SelectionCardinalResults
public import TopologyByExample.Theorems.SemimetrizableProperties
public import TopologyByExample.Theorems.SeparableCompression
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SeparationPairs
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
public import TopologyByExample.Theorems.SequentiallyDiscretePSpace
public import TopologyByExample.Theorems.SigmaBasisProduct
public import TopologyByExample.Theorems.SigmaCompactSubmetrizable
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SineResolutionAtomic
public import TopologyByExample.Theorems.SinglePointUnique
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SizeThreeGapResolutions
public import TopologyByExample.Theorems.SizeTwoGapResolutions
public import TopologyByExample.Theorems.SmallCardinalities
public import TopologyByExample.Theorems.SmallCardinalityPathDisconnected
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SmallHomotopy
public import TopologyByExample.Theorems.SorgenfreyPerfectProducts
public import TopologyByExample.Theorems.SorgenfreyResidual
public import TopologyByExample.Theorems.SpecializationContractions
public import TopologyByExample.Theorems.SplitInverseSequenceDensity
public import TopologyByExample.Theorems.SpreadNormal
public import TopologyByExample.Theorems.StoneCechClosedCopies
public import TopologyByExample.Theorems.StoneCechConstruction
public import TopologyByExample.Theorems.StoneCechHomeoFixed
public import TopologyByExample.Theorems.StoneMetricProducts
public import TopologyByExample.Theorems.StonePower
public import TopologyByExample.Theorems.StronglyConnectedCovering
public import TopologyByExample.Theorems.StronglyConnectedHomology
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SumCountablyMetacompact
public import TopologyByExample.Theorems.SumDevelopable
public import TopologyByExample.Theorems.SumKSpaceReflections
public import TopologyByExample.Theorems.T0BiconnectedNoDispersionObstructions
public import TopologyByExample.Theorems.TightnessNetworkBounds
public import TopologyByExample.Theorems.TorontoPairs
public import TopologyByExample.Theorems.TorontoTraces
public import TopologyByExample.Theorems.TotallyPathDisconnectedHomotopy
public import TopologyByExample.Theorems.TowerCardinalityCases
public import TopologyByExample.Theorems.TriageBatch10Theorems
public import TopologyByExample.Theorems.TriageBatch2Theorems
public import TopologyByExample.Theorems.TriageBatch4Theorems
public import TopologyByExample.Theorems.TriageBatch6Theorems
public import TopologyByExample.Theorems.TripleCuts
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraHomotopy
public import TopologyByExample.Theorems.UltraOrder
public import TopologyByExample.Theorems.UltraconnectedArcProduct
public import TopologyByExample.Theorems.UltraconnectedFixedPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UltrametricPairs
public import TopologyByExample.Theorems.UltranormalAndRealcompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniformConeCategory
public import TopologyByExample.Theorems.UniformConeCompact
public import TopologyByExample.Theorems.UniformConeCovering
public import TopologyByExample.Theorems.UniformConeHereditarilyLindelofAndArcs
public import TopologyByExample.Theorems.UniformConeTransfers
public import TopologyByExample.Theorems.UniformSmallPaths
public import TopologyByExample.Theorems.UniqueArcs
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.UniqueTranslations
public import TopologyByExample.Theorems.VectorOrbits
public import TopologyByExample.Theorems.WGroupEmbeddings
public import TopologyByExample.Theorems.WeakOnePoint
public import TopologyByExample.Theorems.WeakPPoints
public import TopologyByExample.Theorems.WeakSphere
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.WedgeHomotopyAndBaireTransfers
public import TopologyByExample.Theorems.WellOrder
public meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Machine check of canonical theorems (shard 00)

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

namespace TopologyByExample.Generated.ContentCheck.Theorems00

/-! ## Theorems and induced clauses with status `lean` -/

-- 2-markov-menger-perfectly-normal-implies-sigma-compact: A space that is 2-Markov Menger and perfectly normal is σ-compact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .two X) [PerfectlyNormalSpace X] :
    SigmaCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T143 _ _ h1 inferInstance hn)
-- acyclic-countable-sets-closed-implies-homeomorphism-fixed-point-property: A space that is acyclic and has all countable subsets closed has the homeomorphism fixed-point property
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AcyclicSpace X] [TopologyByExample.CountableSetsClosed X] :
    TopologyByExample.HomeomorphismFixedPointProperty X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T242 _ _ inferInstance inferInstance hn)
-- acyclic-implies-rationally-acyclic: Acyclic spaces are rationally acyclic
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AcyclicSpace X] :
    TopologyByExample.RationallyAcyclicSpace X :=
    TopologyByExample.CWComplexes.acyclic_rationallyAcyclic
-- acyclic-implies-trivial-first-homology: Acyclic spaces have trivial first homology
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AcyclicSpace X] :
    TopologyByExample.TrivialFirstHomologySpace X :=
    TopologyByExample.CWComplexes.acyclic_trivialFirstHomology
-- admits-group-hfpp-implies-subsingleton: Topological groups with the homeomorphism fixed-point property have at most one point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [TopologyByExample.HomeomorphismFixedPointProperty X] :
    Subsingleton X :=
    TopologyByExample.HomeoGroups.admitsGroup_hfpp_subsingleton
-- admits-topological-group-structure-basically-disconnected-implies-zero-dimensional: A space that admits a topological group structure and is basically disconnected is zero-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [TopologyByExample.BasicallyDisconnectedSpace X] :
    ZeroDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T619 _ _ inferInstance inferInstance hn)
-- admits-topological-group-structure-implies-abelian-fundamental-group: Every space admitting a topological group structure has abelian fundamental groups
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    TopologyByExample.AbelianFundamentalGroupSpace X :=
    TopologyByExample.admitsTopologicalGroupStructure_abelianFundamentalGroup
-- admits-topological-group-structure-w-space-implies-embeds-in-w-group: Every groupable $W$-space embeds in a topological $W$-group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [TopologyByExample.WSpace X] :
    TopologyByExample.EmbedsInWGroup X :=
    TopologyByExample.EmbedsInWGroup.self
-- aleph-space-implies-regular-hausdorff: $\aleph$-spaces are regular Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) :
    RegularSpace X ∧ T2Space X :=
    TopologyByExample.Networks.Aleph.regularHausdorff h1
-- aleph-space-implies-sigma-locally-finite-k-network: $\aleph$-spaces have a σ-locally finite $k$-network
example (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) :
    TopologyByExample.SigmaLocallyFiniteKNetwork X :=
    TopologyByExample.Networks.Aleph.network h1
-- aleph-space-k-omega-3-space-implies-not-cardinality-2-to-c: A space that is an $\aleph$-space and a $k_{\omega,3}$-space does not have cardinality equal to $2^{\mathfrak c}$
example (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) (h2 : TopologyByExample.CompactTests.KOmega true X) :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T810 _ _ h1 hn h2)
-- aleph-space-omega-rothberger-implies-totally-path-disconnected: A space that is an $\aleph$-space and ω-Rothberger is totally path disconnected
example (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T499 _ _ h1 h2 hn)
-- aleph-space-weakly-contractible-implies-arc-connected: A space that is an $\aleph$-space and weakly contractible is arc connected
example (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.InjectivelyPathConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T649 _ _ h1 hn h2)
-- aleph-zero-space-locally-n-euclidean-half-space-implies-polish: A space that is an $\aleph_0$-space and locally an $n$-dimensional Euclidean half-space is Polish
example (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) (h2 : TopologyByExample.LocalModels.Fixed true X) :
    TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T760 _ _ h1 h2 hn)
-- alexandroff-duplicate-cardinality-less-than-c: Alexandroff duplicates and cardinality less than $\mathfrak c$
example (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk (TopologyByExample.AlexandroffDuplicate X) < Cardinal.continuum) ↔ (Cardinal.mk X < Cardinal.continuum) :=
    TopologyByExample.AlexandroffDuplicate.ltContinuum_iff
-- alexandroff-duplicate-coherent-implies-unique-sequential-limits: A T₁ space with coherent Alexandroff duplicate has unique sequential limits
example (X : Type u) [TopologicalSpace X] :
    ((T1Space X) → (TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.UniqueSequentialLimitsSpace X)) :=
    fun _ ↦ TopologyByExample.AlexandroffDuplicate.uniqueSequentialLimitsSpace_of_coherent
-- alexandroff-duplicate-coherent: Coherence of an Alexandroff duplicate implies coherence of the space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.CoherentSpace X)) :=
    TopologyByExample.AlexandroffDuplicate.reflectCoherentSpace
-- alexandroff-duplicate-countable-extent: Countable extent and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    ((∀ s : Set (TopologyByExample.AlexandroffDuplicate X), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))) ∧ ((T1Space X) → (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set (TopologyByExample.AlexandroffDuplicate X), ¬ s.Countable → ∃ x, AccPt x (𝓟 s))) :=
    ⟨TopologyByExample.AlexandroffDuplicate.countableExtent_reflect, fun _ ↦ TopologyByExample.AlexandroffDuplicate.countableExtent_preserve⟩
-- alexandroff-duplicate-countable-tightness: Countable tightness and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountablyTightSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.CountablyTightSpace X) :=
    TopologyByExample.AlexandroffDuplicate.tightness_iff
-- alexandroff-duplicate-countable: An Alexandroff duplicate is countable iff the space is
example (X : Type u) [TopologicalSpace X] :
    (Countable (TopologyByExample.AlexandroffDuplicate X)) ↔ (Countable X) :=
    TopologyByExample.AlexandroffDuplicate.countable_iff
-- alexandroff-duplicate-first-countable: First countability of an Alexandroff duplicate
example (X : Type u) [TopologicalSpace X] :
    ((FirstCountableTopology (TopologyByExample.AlexandroffDuplicate X)) → (FirstCountableTopology X)) ∧ ((T1Space X) → (FirstCountableTopology X) → (FirstCountableTopology (TopologyByExample.AlexandroffDuplicate X))) :=
    ⟨TopologyByExample.AlexandroffDuplicate.reflectFirstCountableTopology, fun _ _ ↦ TopologyByExample.AlexandroffDuplicate.firstCountableTopology⟩
-- alexandroff-duplicate-limit-point-compact: Limit point compactness of an Alexandroff duplicate
example (X : Type u) [TopologicalSpace X] :
    ((∀ s : Set (TopologyByExample.AlexandroffDuplicate X), s.Infinite → ∃ x, AccPt x (𝓟 s)) → (CountablyCompactSpace X)) ∧ ((CountablyCompactSpace X) → (∀ s : Set (TopologyByExample.AlexandroffDuplicate X), s.Infinite → ∃ x, AccPt x (𝓟 s))) :=
    ⟨TopologyByExample.AlexandroffDuplicate.limitPointCompact_iff.mp, TopologyByExample.AlexandroffDuplicate.limitPointCompact_iff.mpr⟩
-- alexandroff-duplicate-locally-connected: Local connectedness passes from an Alexandroff duplicate to its space
example (X : Type u) [TopologicalSpace X] :
    ((LocallyConnectedSpace (TopologyByExample.AlexandroffDuplicate X)) → (LocallyConnectedSpace X)) :=
    TopologyByExample.AlexandroffDuplicate.locallyConnectedSpace_of_duplicate
-- alexandroff-duplicate-locally-relatively-compact: Local relative compactness and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyRelativelyCompactSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.LocallyRelativelyCompactSpace X) :=
    TopologyByExample.AlexandroffDuplicate.locallyRelativelyCompactSpace_iff
-- alexandroff-duplicate-p-space-reflection: Alexandroff duplicates reflect the P-space property
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.PSpace (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.PSpace X)) :=
    fun _ ↦ TopologyByExample.AlexandroffDuplicate.pSpace_reflect
-- alexandroff-duplicate-sigma-compact: σ-compactness and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (SigmaCompactSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (SigmaCompactSpace X) :=
    TopologyByExample.AlexandroffDuplicate.sigmaCompactSpace_iff
-- alexandroff-duplicate-totally-separated: Total separation and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (TotallySeparatedSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TotallySeparatedSpace X) :=
    TopologyByExample.AlexandroffDuplicate.totallySeparatedSpace_iff
-- alexandroff-duplicate-ultraconnected: The Alexandroff duplicate of a nonempty space is not ultraconnected
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.UltraconnectedSpace (TopologyByExample.AlexandroffDuplicate X)) → False) :=
    TopologyByExample.AlexandroffDuplicate.not_ultraconnectedSpace
-- alexandrov-biconnected-implies-coherent: Alexandrov, Biconnected implies Coherent
example (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [TopologyByExample.BiconnectedSpace X] :
    TopologyByExample.CoherentSpace X :=
    TopologyByExample.AlexandrovBiconnectedCoherent.coherentSpace
-- alexandrov-connected-subparacompact-implies-ultraconnected: Connected subparacompact Alexandrov spaces are ultraconnected
example (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [PreconnectedSpace X] [TopologyByExample.SubparacompactSpace X] :
    TopologyByExample.UltraconnectedSpace X :=
    TopologyByExample.Refinements.ultraconnected_of_alexandrov_subpara
-- alexandrov-d-space-implies-scattered: Alexandrov, $d$-space implies Scattered
example (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [TopologyByExample.DSpace X] :
    TopologyByExample.ScatteredSpace X :=
    TopologyByExample.AlexandrovDSpace.scatteredSpace_of_alexandrov_dSpace
-- alexandrov-implies-locally-path-connected: Alexandrov spaces are locally path connected
example (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] :
    LocallyPathConnectedSpace X :=
    inferInstance
-- alexandrov-lindelof-implies-markov-rothberger: Lindelöf Alexandrov spaces are Markov Rothberger
example (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [LindelofSpace X] :
    TopologyByExample.CoverGames.Wins .point .one .current X :=
    TopologyByExample.CoverGames.markov_of_alexandrov_lindelof
-- alexandrov-r0-implies-partition-topology: Alexandrov R₀ spaces have partition topologies
example (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [R0Space X] :
    TopologyByExample.PartitionTopologySpace X :=
    TopologyByExample.PartitionTopologySpace.of_alexandrov_r0
-- alexandrov-r0-implies-zero-dimensional: Alexandrov R₀ spaces are zero-dimensional
example (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [R0Space X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensional_of_alexandrov_r0
-- alexandrov-t1-implies-discrete: Alexandrov T₁ spaces are discrete
example (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [T1Space X] :
    DiscreteTopology X :=
    inferInstance
-- alexandrov-ultraconnected-nonempty-implies-weakly-contractible: Nonempty ultraconnected Alexandrov spaces are weakly contractible
example (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [TopologyByExample.UltraconnectedSpace X] [Nonempty X] :
    TopologyByExample.LocalHomotopy.WeakContractible (X) :=
    TopologyByExample.LocalHomotopy.weak_of_ultraconnected
-- alexandrov-weakly-contractible-implies-pseudocompact: A space that is Alexandrov and weakly contractible is pseudocompact
example (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.PseudocompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T489 _ _ inferInstance hn h2)
-- algebraic-domain-characterisation: Characterisation of algebraic domains as sober $B$-spaces
noncomputable example := @TopologyByExample.bSpace_dSpace_iff_algebraicDcpo_scott
assert_standard_axioms TopologyByExample.bSpace_dSpace_iff_algebraicDcpo_scott
-- almost-discrete-density-bounds-size: Density bounds the size of an almost discrete space
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] (h2 : TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.mk_le_continuum_of_almostDiscrete h2
-- almost-discrete-implies-abelian-fundamental-group: Almost discrete spaces have abelian fundamental groups
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.AbelianFundamentalGroupSpace X :=
    TopologyByExample.AlmostDiscreteSpace.abelian
-- almost-discrete-implies-aspherical: Almost discrete spaces are aspherical
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.AsphericalSpace X :=
    TopologyByExample.AlmostDiscreteSpace.aspherical
-- almost-discrete-implies-finitely-many-orbits: Almost discrete spaces have finitely many homeomorphism orbits
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    TopologyByExample.HomeoGroups.finite_orbits_of_almostDiscrete
-- almost-discrete-implies-h-space: Almost discrete spaces admit H-space structures
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.AdmitsHSpaceStructure X :=
    TopologyByExample.AlmostDiscreteSpace.hSpace
-- almost-discrete-implies-hereditarily-paracompact: Every almost discrete space is hereditarily paracompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.SizeTwoGapResolutions.hereditarilyParacompactSpace_of_almostDiscrete
-- almost-discrete-implies-not-euler-characteristic-zero: An almost discrete space cannot have vanishing Euler characteristic
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    ¬(TopologyByExample.EulerCharacteristicZeroSpace X) :=
    TopologyByExample.AlmostDiscreteSpace.not_eulerZero
-- almost-discrete-implies-semilocally-simply-connected: Almost discrete spaces are semilocally simply connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.LocalHomotopy.SemiSimple (X) :=
    TopologyByExample.LocalHomotopy.semiSimple_of_almost
-- almost-discrete-implies-torsion-free-fundamental-group: Almost discrete spaces have torsion-free fundamental groups
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X :=
    TopologyByExample.AlmostDiscreteSpace.torsionFreePiOne
-- almost-discrete-implies-torsion-free-homology: Almost discrete spaces have torsion-free homology
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.TorsionFreeHomologySpace X :=
    TopologyByExample.AlmostDiscreteSpace.torsionFree
-- almost-discrete-not-semiregular-implies-extremally-disconnected: Almost discrete spaces that are not semiregular are extremally disconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] (h2 : ¬(TopologyByExample.SemiregularSpace X)) :
    ExtremallyDisconnected X :=
    TopologyByExample.extremallyDisconnected_of_almostDiscreteSpace_of_not_semiregularSpace h2
-- almost-discrete-symmetrizable-implies-radial: A space that is almost discrete and symmetrizable is radial
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [TopologyByExample.Develop.Symmetrizable X] :
    TopologyByExample.RadialSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T701 _ _ inferInstance hn inferInstance)
-- almost-discrete-symmetrizable-implies-submetrizable: A space that is almost discrete and symmetrizable is submetrizable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [TopologyByExample.Develop.Symmetrizable X] :
    TopologyByExample.SubmetrizableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T325 _ _ inferInstance hn inferInstance)
-- almost-discrete-symmetrizable-implies-w-space: A space that is almost discrete and symmetrizable is a $W$-space
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [TopologyByExample.Develop.Symmetrizable X] :
    TopologyByExample.WSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T113 _ _ inferInstance inferInstance hn)
-- alpha-1-implies-alpha-1-5: $\alpha_{1}$ implies $\alpha_{1.5}$
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.Alpha.Space .one X) :
    TopologyByExample.Alpha.Space .half X :=
    TopologyByExample.Alpha.one_half h1
-- alpha-properties-hereditary: The sequence amalgamation properties are hereditary
noncomputable example := @TopologyByExample.Alpha.of_embedding
assert_standard_axioms TopologyByExample.Alpha.of_embedding
-- anticompact-cocountable-neighbourhoods-strategically-k-rothberger: A winning strategy from cocountable neighbourhoods
noncomputable example := @TopologyByExample.ForbiddenTriples.strategic_k_of_cocountable
assert_standard_axioms TopologyByExample.ForbiddenTriples.strategic_k_of_cocountable
-- anticompact-countable-network-implies-countable-k-network: In an anticompact space a countable network is a countable $k$-network
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [TopologyByExample.CountableNetwork X] :
    TopologyByExample.CountableKNetwork X :=
    TopologyByExample.CountableKNetwork.of_anticompact
-- anticompact-implies-well-filtered: Every anticompact space is well-filtered
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.anticompact_wellFilteredSpace
-- anticompact-k-omega-1-space-implies-cardinality-less-than-2-to-c: A space that is anticompact and a $k_{\omega,1}$-space has cardinality less than $2^{\mathfrak c}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    Cardinal.mk X < 2 ^ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T413 _ _ inferInstance hn h2)
-- anticompact-k-omega-1-space-implies-countable-tightness: A space that is anticompact and a $k_{\omega,1}$-space has countable tightness
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    TopologyByExample.CountablyTightSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T405 _ _ inferInstance hn h2)
-- anticompact-k-omega-1-space-implies-sigma-locally-finite-k-network: A space that is anticompact and a $k_{\omega,1}$-space has a σ-locally finite $k$-network
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    TopologyByExample.SigmaLocallyFiniteKNetwork X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T458 _ _ inferInstance h2 hn)
-- anticompact-k-omega-1-space-implies-weight-at-most-c: A space that is anticompact and a $k_{\omega,1}$-space has weight at most $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    TopologyByExample.WeightAtMostContinuum X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T559 _ _ inferInstance h2 hn)
-- anticompact-k-rothberger-implies-omega-rothberger: A space that is anticompact and k-Rothberger is ω-Rothberger
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CoverGames.Wins .compact .one .sequence X) :
    TopologyByExample.CoverGames.Wins .omega .one .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k13_3 _ _ inferInstance h2 hn)
-- anticompact-k2-hausdorff-implies-k1-hausdorff: A space that is anticompact and $k_2$-Hausdorff is $k_1$-Hausdorff
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [TopologyByExample.CompactTests.KTwoHausdorff X] :
    TopologyByExample.CompactTests.KOneHausdorff X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T595 _ _ inferInstance hn inferInstance)
-- anticompact-omega-rothberger-implies-k-rothberger: A space that is anticompact and ω-Rothberger is k-Rothberger
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.CoverGames.Wins .compact .one .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k13_2 _ _ inferInstance h2 hn)
-- anticompact-sequentially-compact-implies-finite: Sequentially compact anticompact spaces are finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [SeqCompactSpace X] :
    Finite X :=
    TopologyByExample.finite_of_anticompactSpace_of_seqCompactSpace
-- anticompact-sequentially-discrete-implies-k1-hausdorff: A space that is anticompact and sequentially discrete is $k_1$-Hausdorff
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.CompactTests.KOneHausdorff X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T838 _ _ inferInstance hn inferInstance)
-- approximate-interval-factorization: Approximate factorization through fine interval maps
noncomputable example := @TopologyByExample.ArcLike.exists_approximate_interval_factor
assert_standard_axioms TopologyByExample.ArcLike.exists_approximate_interval_factor
-- arc-connected-countable-sets-closed-implies-abelian-homeomorphism-group: A space that is arc connected and has all countable subsets closed has an abelian homeomorphism group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] [TopologyByExample.CountableSetsClosed X] :
    TopologyByExample.AbelianHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T806 _ _ hn inferInstance inferInstance)
-- arc-connected-implies-path-connected: Arc connected spaces are path connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    inferInstance
-- arc-connected-rothberger-weak-hausdorff-implies-subsingleton: Arc-connected weak Hausdorff Rothberger spaces have at most one point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .one .sequence X) [TopologyByExample.WeakHausdorffSpace X] :
    Subsingleton X :=
    TopologyByExample.SatI.subsingleton_of_rothberger h2
-- arc-like-condition-nondegenerate-continuum: Fine onto interval maps produce a nondegenerate continuum
noncomputable example := @TopologyByExample.ArcLike.HasIntervalMaps.continuum
assert_standard_axioms TopologyByExample.ArcLike.HasIntervalMaps.continuum
-- arhangelskii-first-countable-compact-t2-cardinality: First-countable compact Hausdorff spaces have cardinality at most continuum
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [FirstCountableTopology X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.arhangelskii_firstCountable_compact_t2
-- artinian-almost-discrete-implies-finite: Every almost discrete Artinian space is finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    Finite X :=
    TopologyByExample.ArtinianSpace.finite_of_almostDiscrete
-- artinian-implies-alexandrov: Every Artinian space is Alexandrov
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.ArtinianSpace.alexandrov
-- artinian-implies-finite-dimensional: Artinian spaces are finite-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] :
    TopologyByExample.FiniteDimensionalSpace X :=
    TopologyByExample.ArtinianSpace.finiteDimensional
-- artinian-implies-finitely-generated-fundamental-group: Artinian spaces have finitely generated fundamental groups
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] :
    TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X :=
    TopologyByExample.ArtinianSpace.fgFundamentalGroup
-- artinian-subsets-have-finite-cofinal-sets: Subsets of Artinian spaces have finite cofinal sets
noncomputable example := @TopologyByExample.ArtinianSpace.finite_cofinal
assert_standard_axioms TopologyByExample.ArtinianSpace.finite_cofinal
-- artinian-zero-dimensional-implies-ultranormal: A space that is Artinian and zero-dimensional is ultranormal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] [ZeroDimensionalSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T853 _ _ inferInstance hn inferInstance)
-- attached-lines-contains-beta-nat: Attaching lines preserves copies of βℕ
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    TopologyByExample.ContainsBetaNat (TopologyByExample.AttachedLines X) :=
    TopologyByExample.AttachedLines.containsBetaNat
-- attached-lines-countable-dimensional-reflection: The base of a space with attached lines inherits countable dimensionality
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.CountableDimensionalSpace (TopologyByExample.AttachedLines X)) → (TopologyByExample.CountableDimensionalSpace X)) :=
    fun h ↦ by let := h; exact TopologyByExample.AttachedLines.countableDimensional
-- attached-lines-normal: Attaching lines preserves normality
example (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    NormalSpace (TopologyByExample.AttachedLines X) :=
    TopologyByExample.AttachedLines.normal
-- attached-lines-t1: Attaching lines preserves $T_1$
example (X : Type u) [TopologicalSpace X] [T1Space X] :
    T1Space (TopologyByExample.AttachedLines X) :=
    TopologyByExample.AttachedLines.t1
-- attached-lines-torsion-free-homology-reflection: Attaching lines reflects torsion-free homology
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.AttachedLines X)) → (TopologyByExample.TorsionFreeHomologySpace X)) :=
    TopologyByExample.AttachedLines.torsionFree
-- baire-dense-subspace: A space with a dense Baire subspace is a Baire space
noncomputable example := @TopologyByExample.baireSpace_of_dense
assert_standard_axioms TopologyByExample.baireSpace_of_dense
-- baire-hyperconnected-countable-dimensional-nonempty-implies-contractible: Nonempty Baire hyperconnected countable-dimensional spaces are contractible
example (X : Type u) [TopologicalSpace X] [BaireSpace X] [PreirreducibleSpace X] [TopologyByExample.CountableDimensionalSpace X] [Nonempty X] :
    ContractibleSpace X :=
    TopologyByExample.contractible_of_baire_preirreducible_countableDimensional
-- baire-hyperconnected-countable-dimensional-t1-implies-subsingleton: Baire hyperconnected countable-dimensional T₁ spaces have at most one point
example (X : Type u) [TopologicalSpace X] [BaireSpace X] [PreirreducibleSpace X] [TopologyByExample.CountableDimensionalSpace X] [T1Space X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_baire_preirreducible_t1_countableDimensional
-- baire-hyperconnected-countable-dimensional-td-nonempty-implies-isolated-point: An isolated point in Baire hyperconnected countable-dimensional $T_D$ spaces
example (X : Type u) [TopologicalSpace X] [BaireSpace X] [PreirreducibleSpace X] [TopologyByExample.CountableDimensionalSpace X] [TopologyByExample.TDSpace X] [Nonempty X] :
    TopologyByExample.HasIsolatedPoint X :=
    TopologyByExample.isolated_of_baire_preirreducible_td_countableDimensional
-- baire-hyperconnected-gdelta-points-implies-subsingleton: Hyperconnected Baire spaces with $G_\delta$ points have at most one point
example (X : Type u) [TopologicalSpace X] [BaireSpace X] [PreirreducibleSpace X] (h3 : ∀ x : X, IsGδ ({x} : Set X)) :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_baire_of_preirreducible_of_gdeltaPoints h3
-- basic-selection-implications: Implications between covering selections
noncomputable example := @TopologyByExample.SelectionPrinciples.basic_selection_implications
assert_standard_axioms TopologyByExample.SelectionPrinciples.basic_selection_implications
-- basically-disconnected-completely-normal-hausdorff-implies-countable-dimensional: A space that is basically disconnected and completely normal Hausdorff is countable-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : CompletelyNormalSpace X ∧ T2Space X) :
    TopologyByExample.CountableDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T316 _ _ inferInstance h2 hn)
-- basically-disconnected-dowker-implies-not-open-components: A space that is basically disconnected and a Dowker space does not have open components
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : TopologyByExample.DowkerSpace (X)) :
    ¬(TopologyByExample.LocalHomotopy.OpenComponents (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T518 _ _ inferInstance h2 hn)
-- basically-disconnected-implies-zero-set-f-space: Basically disconnected spaces are F-spaces in the zero-set sense
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] :
    TopologyByExample.ZeroSetFSpace X :=
    TopologyByExample.basicallyDisconnected_zeroSetF
-- basically-disconnected-k-omega-3-space-implies-dim-at-most-one: A space that is basically disconnected and a $k_{\omega,3}$-space has dimension at most one
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.DimAtMostOneSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T250 _ _ inferInstance hn h2)
-- basically-disconnected-normal-hausdorff-implies-punctiform: A space that is basically disconnected and normal Hausdorff is punctiform
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : NormalSpace X ∧ T2Space X) :
    TopologyByExample.PunctiformSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T632 _ _ inferInstance h2 hn)
-- basically-disconnected-perfectly-normal-implies-connected-quasicomponents: A space that is basically disconnected and perfectly normal has connected quasicomponents
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] [PerfectlyNormalSpace X] :
    TopologyByExample.ConnectedQuasicomponents X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T371 _ _ inferInstance hn inferInstance)
-- basically-disconnected-realcompact-implies-totally-separated: A space that is basically disconnected and realcompact is totally separated
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] [TopologyByExample.RealcompactSpace X] :
    TotallySeparatedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T309 _ _ inferInstance inferInstance hn)
-- biconnected-alexandrov-at-least-four-points-implies-has-dispersion-point: Dispersion points in biconnected Alexandrov spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [AlexandrovDiscrete X] (h3 : 4 ≤ Cardinal.mk X) :
    TopologyByExample.HasDispersionPoint X :=
    TopologyByExample.SmallCardinalities.alexandrov_dispersion h3
-- biconnected-arc-connected-implies-subsingleton: Arc-connected biconnected spaces have at most one point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.BiconnectedSpace.subsingleton_of_injectivelyPathConnectedSpace
-- biconnected-contractible-implies-strongly-zero-dimensional: A space that is biconnected and contractible is strongly zero-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [ContractibleSpace X] :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T319 _ _ inferInstance inferInstance hn)
-- biconnected-iff-at-most-three-in-hereditarily-connected-spaces: Biconnectedness in hereditarily connected spaces
noncomputable example := @TopologyByExample.biconnectedSpace_iff_finite_card_le_three
assert_standard_axioms TopologyByExample.biconnectedSpace_iff_finite_card_le_three
-- biconnected-implies-semilocally-simply-connected: Biconnected spaces are semilocally simply connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] :
    TopologyByExample.LocalHomotopy.SemiSimple (X) :=
    TopologyByExample.BiconnectedSpace.semiSimple
-- biconnected-k-omega-3-space-implies-abelian-homeomorphism-group: A space that is biconnected and a $k_{\omega,3}$-space has an abelian homeomorphism group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.AbelianHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T201 _ _ hn inferInstance h2)
-- biconnected-k-omega-3-space-implies-alpha-4: A space that is biconnected and a $k_{\omega,3}$-space is $\alpha_{4}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.Alpha.Space .four X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T188 _ _ hn inferInstance h2)
-- biconnected-k-omega-3-space-implies-countable-chain-condition: A space that is biconnected and a $k_{\omega,3}$-space satisfies the countable chain condition
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T270 _ _ inferInstance hn h2)
-- biconnected-k-omega-3-space-implies-hereditarily-collectionwise-normal: A space that is biconnected and a $k_{\omega,3}$-space is hereditarily collectionwise normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.HereditarilyCollectionwiseNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T763 _ _ inferInstance hn h2)
-- biconnected-locally-connected-implies-strongly-connected: Locally connected biconnected spaces are strongly connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [LocallyConnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_locallyConnectedSpace_of_biconnectedSpace
-- biconnected-locally-euclidean-implies-countable-pi-weight: A space that is biconnected and locally Euclidean has countable $\pi$-weight
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Variable false X) :
    TopologyByExample.CountablePiWeight X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T683 _ _ inferInstance hn h2)
-- biconnected-locally-euclidean-implies-omega-lindelof: A space that is biconnected and locally Euclidean is ω-Lindelöf
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Variable false X) :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T729 _ _ inferInstance h2 hn)
-- biconnected-locally-euclidean-implies-sigma-compact: A space that is biconnected and locally Euclidean is σ-compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Variable false X) :
    SigmaCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T674 _ _ inferInstance h2 hn)
-- biconnected-locally-euclidean-implies-sigma-relatively-compact: A space that is biconnected and locally Euclidean is σ-relatively compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Variable false X) :
    TopologyByExample.CoverGames.SigmaRelative X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T874 _ _ inferInstance h2 hn)
-- biconnected-locally-n-euclidean-implies-compact: A space that is biconnected and locally $n$-Euclidean is compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Fixed false X) :
    CompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T782 _ _ inferInstance hn h2)
-- biconnected-locally-n-euclidean-implies-finitely-many-open-sets: A space that is biconnected and locally $n$-Euclidean has finitely many open sets
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Fixed false X) :
    Finite (TopologicalSpace.Opens X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T861 _ _ inferInstance hn h2)
-- biconnected-not-dispersion-scattered-implies-finite: Dispersion-free biconnected scattered spaces are finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : ¬(TopologyByExample.HasDispersionPoint X)) [TopologyByExample.ScatteredSpace X] :
    Finite X :=
    TopologyByExample.finite_of_biconnectedSpace_of_not_hasDispersionPoint_of_scatteredSpace h2
-- biconnected-path-connected-implies-strongly-connected: Path-connected biconnected spaces are strongly connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_pathPreconnectedSpace_of_biconnectedSpace
-- biconnected-topological-manifold-with-boundary-implies-has-countable-dispersion-set: A space that is biconnected and a topological manifold with boundary has a countable dispersion set
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Manifold true X) :
    TopologyByExample.HasCountableDispersionSet X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T748 _ _ inferInstance hn h2)
-- biconnected-topological-manifold-with-boundary-implies-zero-set-f-space: A space that is biconnected and a topological manifold with boundary is an F-space in the zero-set sense
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Manifold true X) :
    TopologyByExample.ZeroSetFSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T660 _ _ inferInstance h2 hn)
-- biconnected-ultrametrizable-implies-not-cardinality-2-to-c: A space that is biconnected and ultrametrizable does not have cardinality equal to $2^{\mathfrak c}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [TopologyByExample.UltrametrizableSpace X] :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T726 _ _ inferInstance hn inferInstance)
-- biconnected-unique-sequential-limits-implies-totally-path-disconnected: Biconnected spaces with unique sequential limits are totally path disconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.totallyPathDisconnectedSpace_of_biconnectedSpace_of_uniqueSequentialLimitsSpace
-- bounded-closed-hausdorff-metric: Nonempty bounded closed subsets carry the Hausdorff metric
noncomputable example := @TopologyByExample.BoundedClosedHausdorff.dist_formula
assert_standard_axioms TopologyByExample.BoundedClosedHausdorff.dist_formula
-- bounded-countable-sets-omega-bounded: A linear order whose countable sets are bounded above is ω-bounded if its closed intervals are compact
noncomputable example := @TopologyByExample.omegaBounded_of_countable_bddAbove
assert_standard_axioms TopologyByExample.omegaBounded_of_countable_bddAbove
-- bounding-scale-hurewicz-powers: Finite powers of a bounding scale with finite sets
noncomputable example := @TopologyByExample.ScaleSets.hurewicz_finite_power
assert_standard_axioms TopologyByExample.ScaleSets.hurewicz_finite_power
-- butterfly-extension-obstruction: Butterfly wings obstruct extension from a dense image
noncomputable example := @TopologyByExample.exists_nonextension_of_butterfly
assert_standard_axioms TopologyByExample.exists_nonextension_of_butterfly
-- c-space-compact-open-basis-implies-b-space: C-spaces with a base of compact open sets are B-spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CSpace X] [PrespectralSpace X] :
    TopologyByExample.BSpace X :=
    TopologyByExample.bSpace_of_cSpace_of_prespectral_noT0
-- c-space-d-space-implies-scott: $C$-spaces that are $d$-spaces have the Scott topology
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CSpace X] [TopologyByExample.DSpace X] :
    TopologyByExample.ScottTopologySpace X :=
    TopologyByExample.scottTopologySpace_of_cSpace_of_dSpace
-- c-space-d-space-implies-sober: $C$-spaces that are $d$-spaces are sober
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CSpace X] [TopologyByExample.DSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.soberSpace_of_cSpace_of_dSpace
-- cardinality-aleph-one-implies-cardinality-at-most-c: A space of cardinality $\aleph_1$ has cardinality at most the continuum
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph 1) :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CardinalityAlephOne.atMostContinuum h1
-- cardinality-aleph-one-totally-disconnected-implies-not-topological-manifold-with-boundary: A space that has cardinality equal to $\aleph_1$ and is totally disconnected is not a topological manifold with boundary
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph 1) [TotallyDisconnectedSpace X] :
    ¬(TopologyByExample.LocalModels.Manifold true X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T663 _ _ h1 hn inferInstance)
-- cardinality-at-most-2-to-c-not-cardinality-less-than-2-to-c-implies-cardinality-2-to-c: A space that has cardinality at most $2^{\mathfrak{c}}$ and does not have cardinality less than $2^{\mathfrak c}$ has cardinality equal to $2^{\mathfrak c}$
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum) (h2 : ¬(Cardinal.mk X < 2 ^ Cardinal.continuum)) :
    Cardinal.mk X = 2 ^ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.c1_1 _ h1 h2 hn)
-- cardinality-at-most-c-implies-density-at-most-c: Spaces of cardinality at most continuum have density at most continuum
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ Cardinal.continuum) :
    TopologyByExample.Cardinals.density X ≤ Cardinal.continuum :=
    TopologyByExample.SmallDensity.of_card h1
-- cardinality-c-implies-cardinality-at-most-2-to-c: Every space of cardinality $\mathfrak{c}$ has cardinality at most $2^{\mathfrak{c}}$
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.continuum) :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.cardinalityContinuum_atMost h1
-- cardinality-less-than-c-implies-cardinality-at-most-2-to-c: Every space of cardinality less than the continuum has cardinality at most $2^{\mathfrak{c}}$
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.cardinalityLessThanContinuum_atMost h1
-- cauchy-completion-distance-limit: The completion distance is the limit of representative distances
noncomputable example := @TopologyByExample.CauchySequenceCompletion.distance_limit
assert_standard_axioms TopologyByExample.CauchySequenceCompletion.distance_limit
-- cauchy-sequence-completion: Cauchy sequences give a complete metric space with dense isometric embedding
noncomputable example := @TopologyByExample.CauchySequenceCompletion.completion_spec
assert_standard_axioms TopologyByExample.CauchySequenceCompletion.completion_spec
-- cdh-clopen-germs: Continuum many germs inside a clopen neighbourhood of a non-isolated point
noncomputable example := @TopologyByExample.HomeoGroups.mk_germsFixing_clopen
assert_standard_axioms TopologyByExample.HomeoGroups.mk_germsFixing_clopen
-- cdh-finite-stabiliser-germs: Continuum many germs survive finite pointwise constraints in second-countable CDH spaces
noncomputable example := @TopologyByExample.HomeoGroups.mk_germsFixing_finite
assert_standard_axioms TopologyByExample.HomeoGroups.mk_germsFixing_finite
-- cdh-rigid-separable-implies-subsingleton: Separable rigid countable dense homogeneous spaces have at most one point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] [TopologyByExample.RigidSpace X] [TopologicalSpace.SeparableSpace X] :
    Subsingleton X :=
    TopologyByExample.cdh_rigid_separable_subsingleton
-- cdh-second-countable-finite-stabiliser: Pointwise stabilisers of finite sets in second-countable CDH spaces
noncomputable example := @TopologyByExample.HomeoGroups.mk_pointwiseStabilizer_of_secondCountable
assert_standard_axioms TopologyByExample.HomeoGroups.mk_pointwiseStabilizer_of_secondCountable
-- cech-complete-countable-network-implies-symmetrizable: A space that is Čech complete and has a countable network is symmetrizable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] [TopologyByExample.CountableNetwork X] :
    TopologyByExample.Develop.Symmetrizable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T504 _ _ inferInstance inferInstance hn)
-- cech-complete-implies-k1-space: Compact subspaces detect closedness in Čech-complete spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] :
    CompactlyCoherentSpace X :=
    TopologyByExample.CechCompleteSpace.coherent
-- cech-complete-perfectly-normal-implies-first-countable: Perfectly normal Čech-complete spaces are first countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountable_of_cech_perfectlyNormal
-- cgwh-implies-kc-space: Compact subsets of CGWH spaces are closed
example (X : Type u) [TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) :
    TopologyByExample.KCSpace X :=
    TopologyByExample.CompactTests.cgwh_kc h1
-- cgwh-noetherian-implies-finitely-generated-homology: A space that is CGWH and Noetherian has finitely generated total homology
example (X : Type u) [TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) [TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.FinitelyGeneratedHomologySpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T437 _ _ h1 hn inferInstance)
-- ch-cardinality-c-implies-cardinality-aleph-one: Under CH every space of cardinality continuum has cardinality $\aleph_1$
example (a1 : Cardinal.continuum.{0} = Cardinal.aleph 1) (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.continuum) :
    Cardinal.mk X = Cardinal.aleph 1 :=
    TopologyByExample.ForbiddenTriples.aleph_one_of_ch _ a1 h1
-- ch-cardinality-less-than-c-implies-countable: Under CH, every space of cardinality less than continuum is countable
example (a1 : Cardinal.continuum.{0} = Cardinal.aleph 1) (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) :
    Countable X :=
    TopologyByExample.SizeThreeGapResolutions.countable_of_ch_cardinalityLessThanContinuum a1 h1
-- ch-implies-splitting-number-aleph-one: The continuum hypothesis implies $\mathfrak{s} = \aleph_1$
noncomputable example := @TopologyByExample.CardinalCharacteristics.splittingNumber_eq_aleph_one_of_ch
assert_standard_axioms TopologyByExample.CardinalCharacteristics.splittingNumber_eq_aleph_one_of_ch
-- ch-implies-tower-number-aleph-one: The continuum hypothesis implies $\mathfrak{t} = \aleph_1$
noncomputable example := @TopologyByExample.towerNumber_eq_aleph_one_of_continuum_eq
assert_standard_axioms TopologyByExample.towerNumber_eq_aleph_one_of_continuum_eq
-- ch-implies-tower-number-continuum: CH implies that the tower number equals continuum
noncomputable example := @TopologyByExample.TowerCardinalityCases.of_ch
assert_standard_axioms TopologyByExample.TowerCardinalityCases.of_ch
-- closed-discrete-countable-complement-implies-countably-metacompact: A closed discrete remainder with countable complement gives countable metacompactness
noncomputable example := @TopologyByExample.countablyMetacompactSpace_of_closed_discrete_countable_compl
assert_standard_axioms TopologyByExample.countablyMetacompactSpace_of_closed_discrete_countable_compl
-- closed-discrete-cover-clopen-separation: Clopen separation from countable closed discrete covers
noncomputable example := @TopologyByExample.exists_isClopen_separator_of_closed_discrete_cover
assert_standard_axioms TopologyByExample.exists_isClopen_separator_of_closed_discrete_cover
-- closed-discrete-cover-sigma-locally-finite-network: A countable closed discrete cover gives a σ-locally finite network
noncomputable example := @TopologyByExample.sigmaLocallyFiniteNetwork_of_closed_discrete
assert_standard_axioms TopologyByExample.sigmaLocallyFiniteNetwork_of_closed_discrete
-- closed-extension-alpha-4-reflects: Property $\alpha_4$ passes from a closed extension to the original space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.Alpha.Space .four (TopologyByExample.ClosedExtension X)) → (TopologyByExample.Alpha.Space .four X)) :=
    fun h ↦ let _ := h; TopologyByExample.Alpha.closed_ext
-- closed-extension-biconnected-reflection: Biconnectedness descends from the closed extension of a connected space
example (X : Type u) [TopologicalSpace X] :
    ((PreconnectedSpace X) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedExtension X)) → (TopologyByExample.BiconnectedSpace X)) :=
    fun _ _ ↦ TopologyByExample.ClosedExtension.biconnectedSpace_of_closedExtension
-- closed-extension-compact-open-basis: A closed extension is prespectral iff the space is
example (X : Type u) [TopologicalSpace X] :
    (PrespectralSpace (TopologyByExample.ClosedExtension X)) ↔ (PrespectralSpace X) :=
    TopologyByExample.ClosedExtension.prespectralSpace_iff
-- closed-extension-compact: A closed extension is compact iff the space is
example (X : Type u) [TopologicalSpace X] :
    (CompactSpace (TopologyByExample.ClosedExtension X)) ↔ (CompactSpace X) :=
    TopologyByExample.ClosedExtension.compactSpace_iff
-- closed-extension-contains-beta-nat: Closed extensions preserve containing $\beta\mathbb{N}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedExtension X) :=
    TopologyByExample.GapTransfers.containsBetaNat_closedExtension
-- closed-extension-contractible: Every closed extension is contractible
example (X : Type u) [TopologicalSpace X] :
    ((ContractibleSpace (TopologyByExample.ClosedExtension X))) :=
    TopologyByExample.GapTransfers.contractibleSpace_closedExtension
-- closed-extension-core-compact: A closed extension is core-compact iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.CoreCompactSpace X) :=
    TopologyByExample.ClosedExtension.coreCompactSpace_iff
-- closed-extension-countable-homeo: A closed extension has a countable homeomorphism group iff the space does
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.CountableHomeomorphismGroup X) :=
    TopologyByExample.HomeoGroups.closedExtension_countableHomeo_iff
-- closed-extension-countably-compact: A closed extension is countably compact iff the space is
example (X : Type u) [TopologicalSpace X] :
    (CountablyCompactSpace (TopologyByExample.ClosedExtension X)) ↔ (CountablyCompactSpace X) :=
    TopologyByExample.ClosedExtension.countablyCompactSpace_iff
-- closed-extension-disconnected-has-cut-point: The closed extension of a disconnected space has a cut point
example (X : Type u) [TopologicalSpace X] :
    ((PreconnectedSpace X) ∨ (TopologyByExample.HasCutPoint (TopologyByExample.ClosedExtension X))) :=
    Or.elim (Classical.em (PreconnectedSpace X)) Or.inl (fun h ↦ Or.inr (TopologyByExample.ClosedExtension.cut_of_disconnected h))
-- closed-extension-dispersion-point: The closed extension has a dispersion point iff the space is totally disconnected
example (X : Type u) [TopologicalSpace X] :
    ((TotallyDisconnectedSpace X) → (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedExtension X))) ∧ ((TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedExtension X)) → (TotallyDisconnectedSpace X)) :=
    ⟨TopologyByExample.ClosedExtension.hasDispersionPoint_iff.mpr, TopologyByExample.ClosedExtension.hasDispersionPoint_iff.mp⟩
-- closed-extension-finite: A closed extension is finite iff the space is
example (X : Type u) [TopologicalSpace X] :
    (Finite (TopologyByExample.ClosedExtension X)) ↔ (Finite X) :=
    TopologyByExample.ClosedExtension.finite_iff
-- closed-extension-finitely-many-orbits: A closed extension has finitely many orbits iff the space does
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace X) :=
    TopologyByExample.HomeoGroups.closedExtension_finitelyManyOrbits_iff
-- closed-extension-first-countable: A closed extension is first countable iff the space is
example (X : Type u) [TopologicalSpace X] :
    (FirstCountableTopology (TopologyByExample.ClosedExtension X)) ↔ (FirstCountableTopology X) :=
    TopologyByExample.ClosedExtension.firstCountableTopology_iff
-- closed-extension-frechet-urysohn: A closed extension preserves the Fréchet–Urysohn property
example (X : Type u) [TopologicalSpace X] :
    ((FrechetUrysohnSpace X) → (FrechetUrysohnSpace (TopologyByExample.ClosedExtension X))) :=
    TopologyByExample.closedExtension_frechetUrysohnSpace
-- closed-extension-has-countable-dispersion-set-reflection: Countable dispersion sets and closed extensions
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasCountableDispersionSet (TopologyByExample.ClosedExtension X)) → (TopologyByExample.HasCountableDispersionSet X)) :=
    TopologyByExample.ClosedExtension.dispersion_transfer
-- closed-extension-hyperconnected: A closed extension is hyperconnected
example (X : Type u) [TopologicalSpace X] :
    ((PreirreducibleSpace (TopologyByExample.ClosedExtension X))) :=
    TopologyByExample.ClosedExtension.instPreirreducibleSpace
-- closed-extension-isolated-point: A closed extension has an isolated point
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasIsolatedPoint (TopologyByExample.ClosedExtension X))) :=
    TopologyByExample.ClosedExtension.hasIsolatedPoint
-- closed-extension-markov-menger: A closed extension is Markov Menger iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .point .fin .current (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.CoverGames.Wins .point .fin .current X) :=
    TopologyByExample.SatX3.wins_closedExtension_iff
-- closed-extension-not-cdh: Closed extension of a nonempty space is not countable dense homogeneous
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension X)) → False) :=
    TopologyByExample.HomeoGroups.closedExtension_not_cdh
-- closed-extension-not-locally-arc-connected: The closed extension of a nonempty space is not locally arc connected
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.LocallyInjectivelyPathConnectedSpace (TopologyByExample.ClosedExtension X)) → False) :=
    TopologyByExample.ClosedExtension.not_locallyInjectivelyPathConnectedSpace
-- closed-extension-not-normal: The closed extension of a T₁ space with at least two points is not normal
example (X : Type u) [TopologicalSpace X] [Nontrivial X] :
    ((T1Space X) → (NormalSpace (TopologyByExample.ClosedExtension X)) → False) :=
    fun _ ↦ TopologyByExample.ClosedExtension.not_normalSpace
-- closed-extension-not-perfectly-normal: The closed extension of a nonempty space is not perfectly normal
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((PerfectlyNormalSpace (TopologyByExample.ClosedExtension X)) → False) :=
    TopologyByExample.ClosedExtension.not_perfectlyNormalSpace
-- closed-extension-not-r0: The closed extension of a nonempty space is not R₀
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((R0Space (TopologyByExample.ClosedExtension X)) → False) :=
    TopologyByExample.ClosedExtension.not_r0Space
-- closed-extension-not-sequentially-discrete: The closed extension of a nonempty space is not sequentially discrete
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.ClosedExtension X)) → False) :=
    TopologyByExample.ClosedExtension.not_sequentiallyDiscreteSpace
-- closed-extension-not-t1: The closed extension of a nonempty space is not T₁
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((T1Space (TopologyByExample.ClosedExtension X)) → False) :=
    TopologyByExample.ClosedExtension.not_t1Space
-- closed-extension-radial-reflection: Radiality and closed extensions
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.RadialSpace (TopologyByExample.ClosedExtension X)) → (TopologyByExample.RadialSpace X)) :=
    fun _ ↦ TopologyByExample.ClosedExtension.radial_reflect
-- closed-extension-scattered: A closed extension is scattered iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.ScatteredSpace X) :=
    TopologyByExample.ClosedExtension.scatteredSpace_iff
-- closed-extension-sequential: A closed extension preserves sequentiality
example (X : Type u) [TopologicalSpace X] :
    ((SequentialSpace X) → (SequentialSpace (TopologyByExample.ClosedExtension X))) :=
    TopologyByExample.closedExtension_sequentialSpace
-- closed-extension-t0: The closed extension is T₀ iff the space is
example (X : Type u) [TopologicalSpace X] :
    (T0Space (TopologyByExample.ClosedExtension X)) ↔ (T0Space X) :=
    TopologyByExample.ClosedExtension.t0Space_iff
-- closed-interval-subset-path-extension: Extending maps across interval gaps by small paths
noncomputable example := @TopologyByExample.Peano.IntervalClosedSet.exists_continuous_extension
assert_standard_axioms TopologyByExample.Peano.IntervalClosedSet.exists_continuous_extension
-- closed-order-refinement-regular: Closed order refinements preserve regularity
noncomputable example := @TopologyByExample.OrderRefinement.regularSpace
assert_standard_axioms TopologyByExample.OrderRefinement.regularSpace
-- closed-order-refinement-zero-dimensional: Closed order refinements preserve zero-dimensionality
noncomputable example := @TopologyByExample.OrderRefinement.zeroDimensionalSpace
assert_standard_axioms TopologyByExample.OrderRefinement.zeroDimensionalSpace
-- closed-retracts-implies-t1: Spaces with closed retracts are T₁
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ClosedRetracts X] :
    T1Space X :=
    TopologyByExample.t1_of_closedRetracts
-- closed-subspace-k-lindelof: Closed subspaces of k-Lindelöf spaces are k-Lindelöf
noncomputable example := @TopologyByExample.CoverGames.kLindelof_closed
assert_standard_axioms TopologyByExample.CoverGames.kLindelof_closed
-- closed-subspace-normal: Closed subspaces of normal spaces are normal
noncomputable example := @Topology.IsClosedEmbedding.normalSpace
assert_standard_axioms Topology.IsClosedEmbedding.normalSpace
-- closed-subspace-paracompact: Closed subspaces of paracompact spaces are paracompact
noncomputable example := @Topology.IsClosedEmbedding.paracompactSpace
assert_standard_axioms Topology.IsClosedEmbedding.paracompactSpace
-- closure-neighbourhood-regular-open: If the closure of every neighbourhood of $x$ is a neighbourhood of $y$, every regular open set containing $x$ contains $y$
noncomputable example := @TopologyByExample.closure_mem_nhds_consequences
assert_standard_axioms TopologyByExample.closure_mem_nhds_consequences
-- cocountable-copies-euler-characteristic-zero: Vanishing Euler characteristic of cocountable copies
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.CocountableCopies X)) → (TopologyByExample.EulerCharacteristicZeroSpace X)) ∧ ((TopologyByExample.EulerCharacteristicZeroSpace X) → (TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.CocountableCopies X))) :=
    ⟨TopologyByExample.CocountableCopies.euler_iff.mp, TopologyByExample.CocountableCopies.euler_iff.mpr⟩
-- cocountable-copies-fixed-point-property: Fixed points on cocountable copies of separable T₁ spaces
example (X : Type u) [TopologicalSpace X] :
    ((TopologicalSpace.SeparableSpace X) → (T1Space X) → (TopologyByExample.FixedPointProperty X) → (TopologyByExample.FixedPointProperty (TopologyByExample.CocountableCopies X))) :=
    fun hs ht hf ↦ by let := hs; let := ht; let := hf; exact TopologyByExample.CocountableCopies.fixedPoint
-- cocountable-copies-fundamental-groups: Fundamental groups of cocountable copies
noncomputable example := @TopologyByExample.CocountableCopies.fundamental
assert_standard_axioms TopologyByExample.CocountableCopies.fundamental
-- cocountable-copies-homology: Singular homology of cocountable copies
noncomputable example := @TopologyByExample.CocountableCopies.homology
assert_standard_axioms TopologyByExample.CocountableCopies.homology
-- cocountable-copies-path-connected: Path connectedness of cocountable copies
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.PathPreconnectedSpace (TopologyByExample.CocountableCopies X)) → (TopologyByExample.PathPreconnectedSpace X)) ∧ ((TopologyByExample.PathPreconnectedSpace X) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.CocountableCopies X))) :=
    ⟨TopologyByExample.CocountableCopies.pathConnected_iff.mp, TopologyByExample.CocountableCopies.pathConnected_iff.mpr⟩
-- cocountable-copies-torsion-free-fundamental-group: Torsion-freeness of fundamental groups of cocountable copies
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.TorsionFreeFundamentalGroupSpace (TopologyByExample.CocountableCopies X)) → (TopologyByExample.TorsionFreeFundamentalGroupSpace X)) ∧ ((TopologyByExample.TorsionFreeFundamentalGroupSpace X) → (TopologyByExample.TorsionFreeFundamentalGroupSpace (TopologyByExample.CocountableCopies X))) :=
    ⟨TopologyByExample.CocountableCopies.torsionFreeFundamental_iff.mp, TopologyByExample.CocountableCopies.torsionFreeFundamental_iff.mpr⟩
-- cofinite-point-baire: A cofinite-point extension is Baire iff the space is
example (X : Type u) [TopologicalSpace X] :
    (BaireSpace (TopologyByExample.CofinitePoint X)) ↔ (BaireSpace X) :=
    TopologyByExample.CofinitePoint.baireSpace_iff
-- cofinite-point-coherent-kc-implies-anticompact: A KC space with coherent cofinite-point extension is anticompact
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.KCSpace X) → (TopologyByExample.CoherentSpace (TopologyByExample.CofinitePoint X)) → (TopologyByExample.AnticompactSpace X)) :=
    fun _ ↦ TopologyByExample.CofinitePoint.anticompact_of_coherent
-- cofinite-point-compact: Every cofinite-point extension is compact
example (X : Type u) [TopologicalSpace X] :
    ((CompactSpace (TopologyByExample.CofinitePoint X))) :=
    TopologyByExample.CofinitePoint.compactSpace
-- cofinite-point-finite-cantor-bendixson-rank: Finite Cantor–Bendixson rank and cofinite-point extensions
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FiniteCantorBendixsonRankSpace (TopologyByExample.CofinitePoint X)) ↔ (TopologyByExample.FiniteCantorBendixsonRankSpace X) :=
    TopologyByExample.CofinitePoint.rank_transfer
-- cofinite-point-first-countable: First countability of a cofinite-point extension
example (X : Type u) [TopologicalSpace X] :
    ((FirstCountableTopology (TopologyByExample.CofinitePoint X)) → (FirstCountableTopology X)) ∧ ((T1Space X) → (FirstCountableTopology (TopologyByExample.CofinitePoint X)) → (Countable X)) ∧ ((Countable X) → (FirstCountableTopology X) → (FirstCountableTopology (TopologyByExample.CofinitePoint X))) :=
    ⟨TopologyByExample.CofinitePoint.reflectFirstCountable, fun _ _ ↦ TopologyByExample.CofinitePoint.countable_of_firstCountable, fun _ _ ↦ TopologyByExample.CofinitePoint.firstCountable⟩
-- cofinite-point-frechet-urysohn: The Fréchet–Urysohn property of a cofinite-point extension
example (X : Type u) [TopologicalSpace X] :
    (FrechetUrysohnSpace (TopologyByExample.CofinitePoint X)) ↔ (FrechetUrysohnSpace X) :=
    TopologyByExample.CofinitePoint.frechet_iff
-- cofinite-point-has-nontrivial-convergent-sequence: Convergence to the cofinite point
example (X : Type u) [TopologicalSpace X] :
    ((Finite X) ∨ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.CofinitePoint X))) :=
    or_iff_not_imp_left.mpr (fun hn ↦ by have : Infinite X := ⟨hn⟩; exact TopologyByExample.CofinitePoint.hasSequence)
-- cofinite-point-hereditarily-paracompact-reflection: Cofinite-point extensions reflect hereditary paracompactness
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.CofinitePoint X)) → (TopologyByExample.HereditarilyParacompactSpace X)) :=
    fun _ ↦ TopologyByExample.CofinitePoint.paracompact_reflect
-- cofinite-point-hyperconnected: Hyperconnectedness of a cofinite-point extension
example (X : Type u) [TopologicalSpace X] :
    ((PreirreducibleSpace (TopologyByExample.CofinitePoint X)) → (PreirreducibleSpace X)) ∧ ((PreirreducibleSpace X) → (Finite X) ∨ (PreirreducibleSpace (TopologyByExample.CofinitePoint X))) :=
    ⟨TopologyByExample.CofinitePoint.reflectHyperconnected, fun h ↦ or_iff_not_imp_left.mpr (fun hn ↦ by have : Infinite X := ⟨hn⟩; exact TopologyByExample.CofinitePoint.hyperconnected)⟩
-- cofinite-point-sober: A cofinite-point extension is sober iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SoberSpace (TopologyByExample.CofinitePoint X)) ↔ (TopologyByExample.SoberSpace X) :=
    TopologyByExample.CofinitePoint.soberSpace_iff
-- cofinite-point-weight-at-most-c-reflection: Cofinite-point extensions reflect weight at most the continuum
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.WeightAtMostContinuum (TopologyByExample.CofinitePoint X)) → (TopologyByExample.WeightAtMostContinuum X)) :=
    fun _ ↦ TopologyByExample.CofinitePoint.weight_reflect
-- cofinite-refinement-abelian-homeomorphism-group: Commutativity of the homeomorphism group of a cofinite refinement
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CofiniteRefinement X)) → (TopologyByExample.AbelianHomeomorphismGroup X)) :=
    TopologyByExample.CofiniteRefinement.reflectAbelianHomeomorphismGroup
-- cofinite-refinement-cardinality-less-than-c: Cofinite refinement and spaces with cardinality less than $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk (TopologyByExample.CofiniteRefinement X) < Cardinal.continuum) ↔ (Cardinal.mk X < Cardinal.continuum) :=
    TopologyByExample.CofiniteRefinement.cardinalityLtC_iff
-- cofinite-refinement-finite: Finiteness and cofinite refinement
example (X : Type u) [TopologicalSpace X] :
    (Finite (TopologyByExample.CofiniteRefinement X)) ↔ (Finite X) :=
    TopologyByExample.CofiniteRefinement.finite_iff
-- cofinite-refinement-finitely-many-orbits: Cofinite refinement preserves finiteness of the number of orbits
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FinitelyManyOrbitsSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CofiniteRefinement X) :=
    TopologyByExample.CofiniteRefinement.finitelyManyOrbitsSpace
-- cofinite-refinement-first-countable: First countability and cofinite refinement
example (X : Type u) [TopologicalSpace X] :
    ((FirstCountableTopology (TopologyByExample.CofiniteRefinement X)) → (FirstCountableTopology X)) ∧ ((Countable X) → (FirstCountableTopology X) → (FirstCountableTopology (TopologyByExample.CofiniteRefinement X))) :=
    ⟨TopologyByExample.CofiniteRefinement.reflectFirstCountableTopology, TopologyByExample.CofiniteRefinement.firstCountableTopology_of_countable⟩
-- cofinite-refinement-has-isolated-point: Cofinite refinement preserves isolated points
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasIsolatedPoint X) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.CofiniteRefinement X))) :=
    TopologyByExample.CofiniteRefinement.isolated
-- cofinite-refinement-hereditarily-separable: Hereditary separability of the cofinite refinement implies hereditary separability of the space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HereditarilySeparableSpace (TopologyByExample.CofiniteRefinement X)) → (TopologyByExample.HereditarilySeparableSpace X)) :=
    TopologyByExample.CofiniteRefinement.reflectHereditarilySeparable
-- cofinite-refinement-noetherian: Noetherian spaces and cofinite refinement
example (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.NoetherianSpace (TopologyByExample.CofiniteRefinement X)) ↔ (TopologicalSpace.NoetherianSpace X) :=
    TopologyByExample.CofiniteRefinement.noetherianSpace_iff
-- cofinite-refinement-open-orbits: Cofinite refinement preserves openness of orbits
example (X : Type u) [TopologicalSpace X] [TopologyByExample.OpenOrbitsSpace X] :
    TopologyByExample.OpenOrbitsSpace (TopologyByExample.CofiniteRefinement X) :=
    TopologyByExample.CofiniteRefinement.openOrbitsSpace
-- cofinite-refinement-radial: Radiality and cofinite refinement
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RadialSpace (TopologyByExample.CofiniteRefinement X)) ↔ (TopologyByExample.RadialSpace X) :=
    TopologyByExample.CofiniteRefinement.radialSpace_iff
-- cofinite-refinement-sigma-compact: σ-compactness and cofinite refinement
example (X : Type u) [TopologicalSpace X] :
    (SigmaCompactSpace (TopologyByExample.CofiniteRefinement X)) ↔ (SigmaCompactSpace X) :=
    TopologyByExample.CofiniteRefinement.sigmaCompactSpace_iff
-- cofinite-refinement-strongly-2-homogeneous: Cofinite refinement preserves strong 2-homogeneity
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] :
    TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.CofiniteRefinement X) :=
    TopologyByExample.CofiniteRefinement.stronglyTwoHomogeneousSpace
-- cofinite-refinement-strongly-connected: Strong connectedness of the cofinite refinement implies strong connectedness of the space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.StronglyConnectedSpace (TopologyByExample.CofiniteRefinement X)) → (TopologyByExample.StronglyConnectedSpace X)) :=
    TopologyByExample.CofiniteRefinement.reflectStronglyConnected
-- cofinite-refinement-t1: Every cofinite refinement is T₁
example (X : Type u) [TopologicalSpace X] :
    ((T1Space (TopologyByExample.CofiniteRefinement X))) :=
    inferInstance
-- cofinite-refinement-torsion-homeomorphism-group: Periodicity of the homeomorphism group of a cofinite refinement
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CofiniteRefinement X)) → (TopologyByExample.TorsionHomeomorphismGroup X)) :=
    TopologyByExample.CofiniteRefinement.reflectTorsionHomeomorphismGroup
-- collapse-not-first-countable: Collapsing a set containing an infinite closed discrete set of non-interior points destroys first countability
noncomputable example := @TopologyByExample.Collapse.not_firstCountableTopology
assert_standard_axioms TopologyByExample.Collapse.not_firstCountableTopology
-- collectionwise-hausdorff-locally-relatively-compact-alexandrov-t0-implies-normal: Normality of locally relatively compact collectionwise Hausdorff Alexandrov $T_0$ spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CollectionwiseHausdorffSpace X] [TopologyByExample.LocallyRelativelyCompactSpace X] [AlexandrovDiscrete X] [T0Space X] :
    NormalSpace X :=
    TopologyByExample.normal_of_collectionwise_alexandrov
-- collectionwise-normal-development-sigma-discrete-base: Sigma-discrete bases from collectionwise-normal developments
noncomputable example := @TopologyByExample.sigmaDiscreteBase_of_development
assert_standard_axioms TopologyByExample.sigmaDiscreteBase_of_development
-- collectionwise-normal-implies-collectionwise-hausdorff: Collectionwise normal spaces are collectionwise Hausdorff
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CollectionwiseNormalSpace X] :
    TopologyByExample.CollectionwiseHausdorffSpace X :=
    TopologyByExample.collectionwiseHausdorff_of_collectionwise
-- compact-abelian-characters-separate: Continuous characters separate the points of compact Hausdorff abelian groups
noncomputable example := @TopologyByExample.OpenProblems.Solutions.CompactAbelian.charsSeparate_of_compact
assert_standard_axioms TopologyByExample.OpenProblems.Solutions.CompactAbelian.charsSeparate_of_compact
-- compact-admits-group-implies-ccc: Compact topological groups satisfy the countable chain condition
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.compact_admitsGroup_implies_ccc
-- compact-clopen-union-separated: In a regular space, the union of a compact set and a clopen set can be separated from a disjoint closed set
noncomputable example := @TopologyByExample.separatedNhds_union_of_isCompact_of_isClopen
assert_standard_axioms TopologyByExample.separatedNhds_union_of_isCompact_of_isClopen
-- compact-connected-t2-implies-sigma-connected: Compact connected Hausdorff spaces are σ-connected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [T2Space X] :
    TopologyByExample.RadialMore.SigmaConnected X :=
    TopologyByExample.RadialMore.compact
-- compact-doubling: Doubling a compact space
noncomputable example := @TopologyByExample.EvaluationGlue.compact
assert_standard_axioms TopologyByExample.EvaluationGlue.compact
-- compact-ellis: Ellis's theorem for compact Hausdorff spaces with separately continuous group multiplication
noncomputable example := @TopologyByExample.HomeoGroups.isTopologicalGroup_of_compact_separatelyContinuousMul
assert_standard_axioms TopologyByExample.HomeoGroups.isTopologicalGroup_of_compact_separatelyContinuousMul
-- compact-embeddable-in-real-line-cdh-implies-td: Compact countable dense homogeneous subspaces of the real line are totally disconnected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    TotallyDisconnectedSpace X :=
    TopologyByExample.PolishSpaces.compact_embeddableInRealLine_cdh_totallyDisconnected
-- compact-first-countable-t1-implies-cardinality-at-most-c: Compact first-countable $T_1$ spaces have cardinality at most continuum
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [FirstCountableTopology X] [T1Space X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.OpenProblemTheorems.gryzlov_compact_firstCountable_t1_card_le_continuum
-- compact-hausdorff-countable-network-second-countable: A countable network suffices for compact Hausdorff spaces
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.CountableNetwork X] :
    SecondCountableTopology X :=
    TopologyByExample.Cardinals.Standard.secondCountable_of_compact
-- compact-hausdorff-implies-realcompact: Compact Hausdorff spaces are realcompact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    TopologyByExample.RealcompactSpace X :=
    TopologyByExample.RealcompactSpace.of_compactSpace
-- compact-implies-countably-compact: Compact spaces are countably compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
-- compact-implies-k-omega-1-space: Compact spaces are $k_{\omega,1}$-spaces
example (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    TopologyByExample.CompactTests.KOmega false X :=
    TopologyByExample.CompactTests.compact_omega
-- compact-implies-locally-relatively-compact: Compact spaces are locally relatively compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    inferInstance
-- compact-linearly-orderable-hereditarily-paracompact-implies-first-countable: Hereditarily paracompact compact linearly orderable spaces are first countable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [TopologyByExample.HereditarilyParacompactSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.CompactHausdorff.compact_linearlyOrderable_hereditarilyParacompact_firstCountable h2
-- compact-linearly-orderable-implies-complete-linearly-orderable: Nonempty compact linearly orderable spaces are completely linearly orderable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [Nonempty X] :
    ∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder :=
    TopologyByExample.exists_completeLinearOrder_of_compactSpace h2
-- compact-locally-connected-image: Hausdorff images of compact locally connected spaces are locally connected
noncomputable example := @TopologyByExample.locallyConnectedSpace_of_compact_surjective
assert_standard_axioms TopologyByExample.locallyConnectedSpace_of_compact_surjective
-- compact-locally-path-connected-small-paths: Uniformly small paths in compact locally path connected spaces
noncomputable example := @TopologyByExample.Peano.exists_uniform_small_path_family
assert_standard_axioms TopologyByExample.Peano.exists_uniform_small_path_family
-- compact-metric-continuum-not-biconnected: Nondegenerate compact metric continua are not biconnected
noncomputable example := @TopologyByExample.not_biconnected_of_compact_metric
assert_standard_axioms TopologyByExample.not_biconnected_of_compact_metric
-- compact-open-basis-k2-hausdorff-locally-hausdorff-implies-t2: Locally Hausdorff $k_2$-Hausdorff spaces with a basis of compact open sets are Hausdorff
example (X : Type u) [TopologicalSpace X] [PrespectralSpace X] [TopologyByExample.CompactTests.KTwoHausdorff X] [TopologyByExample.LocallyHausdorffSpace X] :
    T2Space X :=
    TopologyByExample.SatF.t2Space_of_k2h_locallyHausdorff_prespectral
-- compact-open-basis-scott-d-space-implies-sober: Dcpos with a compact open basis in their Scott topology are sober
example (X : Type u) [TopologicalSpace X] [PrespectralSpace X] [TopologyByExample.ScottTopologySpace X] [TopologyByExample.DSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.SecondScott.soberSpace_of_compactOpenBasis
-- compact-punctiform-implies-totally-disconnected: Compact punctiform spaces are totally disconnected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.PunctiformSpace X] :
    TotallyDisconnectedSpace X :=
    TopologyByExample.compact_punctiform_totallyDisconnected
-- compact-sober-coherent-compact-open-basis-implies-spectral: Compact sober coherent spaces with a compact open basis are spectral
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.SoberSpace X] [TopologyByExample.CoherentSpace X] [PrespectralSpace X] :
    SpectralSpace X :=
    TopologyByExample.Spectral.of_coherent
-- compact-subsets-concentrated: Compact subsets of concentrated sets are countable
noncomputable example := @TopologyByExample.ScaleSets.countable_compact_of_concentrated
assert_standard_axioms TopologyByExample.ScaleSets.countable_compact_of_concentrated
-- compact-subsets-inverse-limit-projections: Compact subsets of inverse limits are determined by projections
noncomputable example := @TopologyByExample.SequentialInverseLimit.mem_compact_iff_projections
assert_standard_axioms TopologyByExample.SequentialInverseLimit.mem_compact_iff_projections
-- compact-support-bounds: Compact families of infinite supports have bounded enumerations
noncomputable example := @TopologyByExample.ScaleSets.exists_bound_of_compact_disjoint_finiteSupport
assert_standard_axioms TopologyByExample.ScaleSets.exists_bound_of_compact_disjoint_finiteSupport
-- compact-t0-open-orbits-implies-t1: Compact T₀ spaces with open homeomorphism orbits are T₁
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T0Space X] [TopologyByExample.OpenOrbitsSpace X] :
    T1Space X :=
    TopologyByExample.t1Space_of_compact_t0_openOrbits
-- compact-t2-biconnected-implies-subsingleton: Compact Hausdorff biconnected spaces have at most one point
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.BiconnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_compactSpace_of_t2Space_of_biconnectedSpace
-- compact-t2-completely-normal-ccc-weight-at-most-c: Completely normal compact Hausdorff ccc spaces have weight at most continuum
noncomputable example := @TopologyByExample.CompactHausdorff.compact_t2_completelyNormal_ccc_weightAtMostContinuum
assert_standard_axioms TopologyByExample.CompactHausdorff.compact_t2_completelyNormal_ccc_weightAtMostContinuum
-- compact-t2-component-quasi-component: In a compact Hausdorff space the component of a point is the intersection of the clopen sets containing it
noncomputable example := @connectedComponent_eq_iInter_isClopen
assert_standard_axioms connectedComponent_eq_iInter_isClopen
-- compact-t2-homogeneous-abelian-homeo-implies-admits-topological-group-structure: Nonempty compact Hausdorff homogeneous spaces with abelian homeomorphism groups admit topological group structures
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] [Nonempty X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.HomeoGroups.compact_t2_homogeneous_abelian_admitsGroup
-- compact-t2-homogeneous-abelian-homeo-implies-finite: Compact Hausdorff homogeneous spaces with abelian homeomorphism groups are finite
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.compact_t2_homogeneous_abelian_finite
-- compact-t2-homogeneous-countable-homeo-implies-finite: Compact Hausdorff homogeneous spaces with a countable homeomorphism group are finite
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.CountableHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.compact_t2_homogeneous_countableHomeo_finite
-- compact-t2-homogeneous-slh-implies-bihomogeneous: Compact Hausdorff homogeneous strongly locally homogeneous spaces are bihomogeneous
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] :
    TopologyByExample.BihomogeneousSpace X :=
    TopologyByExample.HomeoGroups.bihomogeneous_of_compact_homogeneous_stronglyLocallyHomogeneous
-- compact-t2-metrizable-zero-dimensional-implies-linearly-orderable: Zero-dimensional compact metrizable spaces are linearly orderable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologicalSpace.MetrizableSpace X] [ZeroDimensionalSpace X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.CompactHausdorff.compact_t2_metrizable_zeroDimensional_linearlyOrderable
-- compact-t2-uniquely-homogeneous-admits-group-implies-discrete: Compact Hausdorff uniquely homogeneous spaces admitting a topological group structure are discrete
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.UniquelyHomogeneousSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    DiscreteTopology X :=
    TopologyByExample.HomeoGroups.compact_t2_uniquelyHomogeneous_admitsGroup_discrete
-- compact-ultraconnected-nonempty-implies-contractible: Nonempty compact ultraconnected spaces are contractible
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.UltraconnectedSpace X] [Nonempty X] :
    ContractibleSpace X :=
    TopologyByExample.SpecializationContractions.compact_ultraconnected_contractible
-- complete-linearly-orderable-countable-sets-closed-implies-has-countable-dispersion-set: A space that is completely linearly orderable and has all countable subsets closed has a countable dispersion set
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder) [TopologyByExample.CountableSetsClosed X] :
    TopologyByExample.HasCountableDispersionSet X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T771 _ _ h1 inferInstance hn)
-- completely-metrizable-implies-baire: Completely metrizable spaces are Baire spaces
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    BaireSpace X :=
    TopologyByExample.baireSpace_of_isCompletelyMetrizableSpace
-- completely-metrizable-locally-connected-implies-locally-path-connected: Completely metrizable locally connected spaces are locally path connected
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [LocallyConnectedSpace X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
-- completely-metrizable-strongly-locally-homogeneous-implies-cdh: Completely metrizable strongly locally homogeneous spaces are countable dense homogeneous
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    TopologyByExample.HarvestedImplications.cdh_of_completelyMetrizable_stronglyLocallyHomogeneous
-- completely-metrizable-union: A metrizable space that is the union of two completely metrizable subspaces is completely metrizable
noncomputable example := @TopologyByExample.isCompletelyMetrizableSpace_of_union_eq_univ
assert_standard_axioms TopologyByExample.isCompletelyMetrizableSpace_of_union_eq_univ
-- completely-normal-core-compact-implies-weakly-locally-compact: Completely normal core-compact spaces are weakly locally compact
example (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] [TopologyByExample.CoreCompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.SatQ.weaklyLocallyCompact_of_completelyNormal
-- completely-normal-countable-spread-implies-hereditarily-collectionwise-normal: Completely normal spaces of countable spread are hereditarily collectionwise normal
example (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] [TopologyByExample.CountableSpread X] :
    TopologyByExample.HereditarilyCollectionwiseNormalSpace X :=
    TopologyByExample.hereditaryCollectionwiseNormal_of_spread
-- completely-normal-d-space-implies-sober: Completely normal, $d$-space implies Sober
example (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] [TopologyByExample.DSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.CompletelyNormalDSpaceSober.soberSpace_of_completelyNormal_dSpace
-- completely-normal-hausdorff-cut-point-space-implies-not-basically-disconnected: A space that is completely normal Hausdorff and a cut-point space is not basically disconnected
example (X : Type u) [TopologicalSpace X] (h1 : CompletelyNormalSpace X ∧ T2Space X) [TopologyByExample.CutPointSpace X] :
    ¬(TopologyByExample.BasicallyDisconnectedSpace X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T544 _ _ hn h1 inferInstance)
-- completely-normal-implies-normal: Completely normal spaces are normal
example (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] :
    NormalSpace X :=
    inferInstance
-- completely-normal-locally-connected-scattered-implies-locally-path-connected: Completely normal locally connected scattered spaces are locally path connected
example (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] [LocallyConnectedSpace X] [TopologyByExample.ScatteredSpace X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.locallyPathConnectedSpace_of_completelyNormal_locallyConnected_scattered
-- completely-regular-f-space-ccc-implies-extremally-disconnected: Completely regular ccc F-spaces are extremally disconnected
example (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [TopologyByExample.FSpace X] (h3 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    ExtremallyDisconnected X :=
    TopologyByExample.CompactHausdorff.completelyRegular_fSpace_ccc_extremallyDisconnected h3
-- concentrated-gamma-selection: Gamma selections from concentration
noncomputable example := @TopologyByExample.ScaleSets.sOne_gamma_open_of_concentrated
assert_standard_axioms TopologyByExample.ScaleSets.sOne_gamma_open_of_concentrated
-- conditions-imply-continuum-space: A space that is compact, Hausdorff, and connected is a continuum
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [PreconnectedSpace X] :
    CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X :=
    TopologyByExample.PropertyCombinations.ContinuumSpace.intro
-- conditions-imply-regular-hausdorff: A space that is regular and Hausdorff is regular Hausdorff
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [T2Space X] :
    RegularSpace X ∧ T2Space X :=
    TopologyByExample.PropertyCombinations.RegularHausdorff.intro
-- connected-compact-totally-disconnected-cover: Connected spaces with compact totally disconnected covers
noncomputable example := @TopologyByExample.CompactAvoidance.subsingleton_of_preconnected_compact_cover
assert_standard_axioms TopologyByExample.CompactAvoidance.subsingleton_of_preconnected_compact_cover
-- connected-discrete-isolated-implies-contractible: Connected discrete spaces with an isolated point are contractible
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [DiscreteTopology X] [TopologyByExample.HasIsolatedPoint X] :
    ContractibleSpace X :=
    TopologyByExample.PolishSpaces.connected_discrete_isolated_contractible
-- connected-discrete-isolated-implies-fpp: Connected discrete spaces with an isolated point have the fixed-point property
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [DiscreteTopology X] [TopologyByExample.HasIsolatedPoint X] :
    TopologyByExample.FixedPointProperty X :=
    TopologyByExample.PolishSpaces.connected_discrete_isolated_fpp
-- connected-embeddable-in-real-line-implies-linearly-orderable: Connected subspaces of the real line are linearly orderable
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.PolishSpaces.connected_embeddableInRealLine_linearlyOrderable
-- connected-embeddable-in-real-line-implies-locally-compact: Connected subspaces of the real line are locally compact
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    LocallyCompactSpace X :=
    TopologyByExample.PolishSpaces.connected_embeddableInRealLine_locallyCompact
-- connected-linearly-orderable-has-cut-point: Nontrivial connected linearly orderable spaces have a cut point
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] (h2 : ¬(Subsingleton X)) (h3 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.HasCutPoint X :=
    TopologyByExample.hasCutPoint_of_linearlyOrderable h2 h3
-- connected-locally-compact-metrizable-implies-sigma-compact: Connected locally compact metrizable spaces are σ-compact
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [LocallyCompactSpace X] [TopologicalSpace.MetrizableSpace X] :
    SigmaCompactSpace X :=
    TopologyByExample.connected_locallyCompact_metrizable_sigmaCompact
-- connected-locally-compact-polish-cdh-implies-locally-connected: Connected locally compact countable dense homogeneous Polish spaces are locally connected
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologicalSpace.SeparableSpace X] [PreconnectedSpace X] [LocallyCompactSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    LocallyConnectedSpace X :=
    TopologyByExample.PolishSpaces.connected_locallyCompact_polish_cdh_locallyConnected
-- connected-not-at-least-three-points-not-empty-space-property-implies-has-dispersion-point: Dispersion points in spaces with at most two points
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] (h2 : ¬(3 ≤ Cardinal.mk X)) (h3 : ¬(IsEmpty X)) :
    TopologyByExample.HasDispersionPoint X :=
    TopologyByExample.SmallCardinalities.dispersion h2 h3
-- connected-order-necessary-conditions: Connected order topologies have no jumps or bounded gaps
noncomputable example := @TopologyByExample.BookOrderTopology.connected_order_conditions
assert_standard_axioms TopologyByExample.BookOrderTopology.connected_order_conditions
-- connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous: Every connected second-countable Baire countable-dense-homogeneous space is homogeneous
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [BaireSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.PolishSpaces.connected_secondCountable_baire_countableDenseHomogeneous_homogeneous
-- connected-strongly-paracompact-implies-lindelof: Connected strongly paracompact spaces are Lindelöf
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologyByExample.StronglyParacompactSpace X] :
    LindelofSpace X :=
    TopologyByExample.SatM.lindelofSpace_of_preconnected_stronglyParacompact
-- connected-t1-has-isolated-point-implies-subsingleton: A connected T₁ space with an isolated point has at most one point
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [T1Space X] [TopologyByExample.HasIsolatedPoint X] :
    Subsingleton X :=
    TopologyByExample.PolishSpaces.connected_t1_hasIsolatedPoint_subsingleton
-- connected-t1-slh-not-cut-point-space-implies-strongly-2-homogeneous: Strong two-homogeneity from a connected point complement
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [T1Space X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] (h4 : ¬(TopologyByExample.CutPointSpace X)) :
    TopologyByExample.StronglyTwoHomogeneousSpace X :=
    TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_of_not_cutPointSpace h4
-- connected-totally-disconnected-implies-subsingleton: Connected, totally disconnected spaces have at most one point
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TotallyDisconnectedSpace X] :
    Subsingleton X :=
    subsingleton_of_preconnected_totallyDisconnected
-- contains-beta-nat-implies-not-anticompact: Spaces containing $\beta\mathbb{N}$ are not anticompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.AnticompactSpace X) :=
    TopologyByExample.SizeTwoGapResolutions.not_anticompactSpace_of_containsBetaNat
-- contains-beta-nat-implies-not-completely-normal: Spaces containing a copy of $\beta\mathbb{N}$ are not completely normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal
-- contains-beta-nat-implies-not-noetherian: Spaces containing $\beta\mathbb{N}$ are not Noetherian
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologicalSpace.NoetherianSpace X) :=
    TopologyByExample.SizeTwoGapResolutions.not_noetherianSpace_of_containsBetaNat
-- contains-beta-nat-implies-not-strongly-kc: Strongly KC spaces omit $\beta\mathbb N$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.StronglyKCSpace X) :=
    TopologyByExample.ContainsBetaNat.not_stronglyKC
-- continuous-image-countably-compact: Continuous images of countably compact sets are countably compact
noncomputable example := @IsCountablyCompact.image
assert_standard_axioms IsCountablyCompact.image
-- continuous-image-lindelof: Continuous images of Lindelöf spaces are Lindelöf
noncomputable example := @LindelofSpace.of_continuous_surjective
assert_standard_axioms LindelofSpace.of_continuous_surjective
-- continuous-maps-into-hausdorff-biconnected-spaces: Continuous maps into Hausdorff biconnected spaces
noncomputable example := @TopologyByExample.BiconnectedSpace.eq_of_continuous
assert_standard_axioms TopologyByExample.BiconnectedSpace.eq_of_continuous
-- continuum-above-aleph-two-implies-not-ch: If $\aleph_2<\mathfrak c$, then CH fails.
noncomputable example := @TopologyByExample.CardinalArithmeticCases.above_aleph_two_implies_not_ch
assert_standard_axioms TopologyByExample.CardinalArithmeticCases.above_aleph_two_implies_not_ch
-- continuum-space-implies-compact: Every space that is a continuum is compact
example (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) :
    CompactSpace X :=
    TopologyByExample.PropertyCombinations.ContinuumSpace.toCompact h1
-- continuum-space-implies-connected: Every space that is a continuum is connected
example (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) :
    PreconnectedSpace X :=
    TopologyByExample.PropertyCombinations.ContinuumSpace.toConnected h1
-- continuum-space-sigma-space-implies-locally-pseudometrizable: A space that is a continuum and a σ-space is locally pseudometrizable
example (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) (h2 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) :
    TopologyByExample.LocallyPseudoMetrizableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T147 _ _ h1 hn h2)
-- contractible-countable-sets-closed-implies-abelian-homeomorphism-group: A space that is contractible and has all countable subsets closed has an abelian homeomorphism group
example (X : Type u) [TopologicalSpace X] [ContractibleSpace X] [TopologyByExample.CountableSetsClosed X] :
    TopologyByExample.AbelianHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T827 _ _ hn inferInstance inferInstance)
-- contractible-countable-sets-closed-implies-not-nondegenerate: A space that is contractible and has all countable subsets closed is degenerate
example (X : Type u) [TopologicalSpace X] [ContractibleSpace X] [TopologyByExample.CountableSetsClosed X] :
    ¬(Nontrivial X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T363 _ _ inferInstance inferInstance hn)
-- contractible-implies-path-connected: Contractible spaces are path connected
example (X : Type u) [TopologicalSpace X] [ContractibleSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    TopologyByExample.PolishSpaces.contractible_pathPreconnected
-- contractible-implies-weakly-contractible: Contractible spaces are weakly contractible
example (X : Type u) [TopologicalSpace X] [ContractibleSpace X] :
    TopologyByExample.LocalHomotopy.WeakContractible (X) :=
    TopologyByExample.LocalHomotopy.weakContractible_of_contractible
-- contractible-linearly-orderable-implies-second-countable: Contractible linearly orderable spaces are second countable
example (X : Type u) [TopologicalSpace X] [ContractibleSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    SecondCountableTopology X :=
    by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.secondCountableTopology_of_contractibleSpace_orderTopology
-- coordinate-lines-closed-cover-rectangle: Rectangles in countable closed covers
noncomputable example := @TopologyByExample.exists_rectangle_subset_closed_cover
assert_standard_axioms TopologyByExample.exists_rectangle_subset_closed_cover
-- core-compact-open-traces: Core compactness from traces of open sets
noncomputable example := @TopologyByExample.UltraHeights.core_of_reflects
assert_standard_axioms TopologyByExample.UltraHeights.core_of_reflects
-- core-compact-t1-p-space-implies-discrete: Core-compact T₁ P-spaces are discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [T1Space X] [TopologyByExample.CoreCompactSpace X] :
    DiscreteTopology X :=
    TopologyByExample.PSpace.discreteTopology_of_coreCompactSpace
-- corson-compact-implies-compact: Corson compact spaces are compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    CompactSpace X :=
    TopologyByExample.CompactHausdorff.corsonCompact_compact
-- corson-compact-implies-frechet-urysohn: Corson compact spaces are Fréchet–Urysohn
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.corsonCompact_frechetUrysohn
-- corson-compact-implies-proximal: Corson compact spaces are proximal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    TopologyByExample.ProximalSpace X :=
    TopologyByExample.PointGames.corson_proximal
-- cosmic-limit-point-compact-implies-semimetrizable: A space that is cosmic and limit point compact is semimetrizable
example (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) (h2 : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :
    TopologyByExample.Develop.Semi X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T118 _ _ h1 h2 hn)
-- countable-c-space-implies-second-countable: Countable $C$-spaces are second countable
example (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.CSpace X] :
    SecondCountableTopology X :=
    TopologyByExample.secondCountableTopology_of_countable_of_cSpace
-- countable-closed-refinement-countable-remainder: A countable closed refinement with a countable remainder
noncomputable example := @TopologyByExample.pointFinite_refinement_of_countable_closed_refinement_countable_remainder
assert_standard_axioms TopologyByExample.pointFinite_refinement_of_countable_closed_refinement_countable_remainder
-- countable-core-compact-scott-implies-second-countable: Countable core-compact Scott spaces are second countable
example (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.CoreCompactSpace X] [TopologyByExample.ScottTopologySpace X] :
    SecondCountableTopology X :=
    TopologyByExample.CountableScott.secondCountableTopology
-- countable-countably-compact-cover-implies-countable-extent: Countable covers by countably compact sets give countable extent
noncomputable example := @TopologyByExample.countableExtent_of_countable_countablyCompact_cover
assert_standard_axioms TopologyByExample.countableExtent_of_countable_countablyCompact_cover
-- countable-dense-interval-matching: Matching countable dense subsets of an interval
noncomputable example := @TopologyByExample.DendriteTheory.exists_interval_homeomorph_countable_dense
assert_standard_axioms TopologyByExample.DendriteTheory.exists_interval_homeomorph_countable_dense
-- countable-endomorphisms-infinite-implies-t0: An infinite space with countably many continuous self-maps is T₀
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] (h2 : ¬(Finite X)) :
    T0Space X :=
    by have : Infinite X := ⟨h2⟩; exact TopologyByExample.CountableEndomorphisms.t0_of_infinite
-- countable-extent-metrizable-implies-not-cardinality-2-to-c: A space that has countable extent and is metrizable does not have cardinality equal to $2^{\mathfrak c}$
example (X : Type u) [TopologicalSpace X] (h1 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) [TopologicalSpace.MetrizableSpace X] :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T520 _ _ hn h1 inferInstance)
-- countable-extent-normal-hausdorff-implies-collectionwise-normal: Normal Hausdorff spaces of countable extent are collectionwise normal
example (X : Type u) [TopologicalSpace X] (h1 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) (h2 : NormalSpace X ∧ T2Space X) :
    TopologyByExample.CollectionwiseNormalSpace X :=
    TopologyByExample.collectionwiseNormal_of_countableExtent h1 h2
-- countable-extent-van-douwen-d-space-implies-lindelof: A space that has countable extent and is a D-space in the sense of van Douwen is Lindelöf
example (X : Type u) [TopologicalSpace X] (h1 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) (h2 : TopologyByExample.VanDouwenDSpace (X)) :
    LindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k5_1 _ _ h1 h2 hn)
-- countable-homeo-open-orbits-implies-finitely-many-orbits: Open orbits of a countable homeomorphism group are finite in number
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableHomeomorphismGroup X] [TopologyByExample.OpenOrbitsSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    TopologyByExample.HomeoGroups.finitelyManyOrbits_of_countableHomeo_openOrbits
-- countable-homeo-open-orbits-totally-disconnected-implies-finite: Totally disconnected spaces with open orbits and countably many homeomorphisms are finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableHomeomorphismGroup X] [TopologyByExample.OpenOrbitsSpace X] [TotallyDisconnectedSpace X] :
    Finite X :=
    TopologyByExample.HomeoGroups.finite_of_countableHomeo_openOrbits_totallyDisconnected
-- countable-homeomorphism-group-open-orbits-implies-omega-lindelof: A space that has a countable homeomorphism group and has open homeomorphism orbits is ω-Lindelöf
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableHomeomorphismGroup X] [TopologyByExample.OpenOrbitsSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T545 _ _ inferInstance hn inferInstance)
-- countable-implies-locally-countable: Countable spaces are locally countable
example (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.LocallyCountableSpace X :=
    TopologyByExample.LocallyCountableSpace.of_countable
-- countable-implies-markov-rothberger: Countable spaces are Markov Rothberger
example (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.CoverGames.Wins .point .one .current X :=
    TopologyByExample.CoverGames.markov_of_countable
-- countable-k-network-implies-k-lindelof: A space with a countable $k$-network is $k$-Lindelöf
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableKNetwork X] :
    TopologyByExample.CoverGames.CountableSubcover .compact X :=
    TopologyByExample.NetworkPairs.kLindelof
-- countable-k-network-k-omega-3-space-implies-hereditarily-collectionwise-normal: A space that has a countable $k$-network and is a $k_{\omega,3}$-space is hereditarily collectionwise normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableKNetwork X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.HereditarilyCollectionwiseNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T115 _ _ inferInstance hn h2)
-- countable-k-network-linearly-orderable-implies-separable-compression: A space that has a countable $k$-network and is linearly orderable has a separable metrizable compression
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableKNetwork X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.SeparableCompression X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T166 _ _ inferInstance h2 hn)
-- countable-k-omega-3-space-implies-sequential: A space that is countable and a $k_{\omega,3}$-space is sequential
example (X : Type u) [TopologicalSpace X] [Countable X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    SequentialSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T670 _ _ inferInstance h2 hn)
-- countable-locally-compact-t2-implies-second-countable: Countable locally compact Hausdorff spaces are second countable
example (X : Type u) [TopologicalSpace X] [Countable X] [LocallyCompactSpace X] [T2Space X] :
    SecondCountableTopology X :=
    TopologyByExample.secondCountableTopology_of_countable_of_locallyCompact_of_t2
-- countable-network-implies-hereditarily-lindelof: Spaces with a countable network are hereditarily Lindelöf
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableNetwork X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.CountableNetwork.hereditarilyLindelof
-- countable-network-implies-sigma-locally-finite-network: A countable network is σ-locally finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableNetwork X] :
    TopologyByExample.SigmaLocallyFiniteNetwork X :=
    TopologyByExample.SigmaLocallyFiniteNetwork.of_countable
-- countable-nonisolated-image-implies-strongly-zero-dimensional: Clopen separation by a level cut
noncomputable example := @TopologyByExample.strong_of_countable_nonisolated_image
assert_standard_axioms TopologyByExample.strong_of_countable_nonisolated_image
-- countable-pi-character-separable-implies-countable-pi-weight: A space that has countable $\pi$-character and is separable has countable $\pi$-weight
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountablePiCharacter X] [TopologicalSpace.SeparableSpace X] :
    TopologyByExample.CountablePiWeight X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.c2_2 _ _ inferInstance inferInstance hn)
-- countable-pi-weight-implies-countable-pi-character: Countable $\pi$-weight implies countable $\pi$-character
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountablePiWeight X] :
    TopologyByExample.CountablePiCharacter X :=
    TopologyByExample.CountablePiWeight.character
-- countable-pi-weight-k-omega-3-space-implies-weight-at-most-c: A space that has countable $\pi$-weight and is a $k_{\omega,3}$-space has weight at most $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountablePiWeight X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.WeightAtMostContinuum X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T576 _ _ inferInstance h2 hn)
-- countable-power-biconnected: A countable power is biconnected iff the space has at most one point
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.BiconnectedSpace (ℕ → X)) → (Subsingleton X)) ∧ ((Subsingleton X) → (TopologyByExample.BiconnectedSpace (ℕ → X))) :=
    ⟨TopologyByExample.CorePowerTransfers.biconnectedSpace_pi_nat_iff.1, TopologyByExample.CorePowerTransfers.biconnectedSpace_pi_nat_iff.2⟩
-- countable-power-closed-arc-dimension: Dimension obstructions from paths in a Hausdorff space
example (X : Type u) [TopologicalSpace X] :
    ((T2Space X) → (TopologyByExample.FiniteDimensionalSpace (ℕ → X)) → (TopologyByExample.TotallyPathDisconnectedSpace X)) ∧ ((T2Space X) → (TopologyByExample.CountableDimensionalSpace (ℕ → X)) → (TopologyByExample.TotallyPathDisconnectedSpace X)) ∧ ((T2Space X) → (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → X)) → (TopologyByExample.TotallyPathDisconnectedSpace X)) :=
    ⟨fun _ h ↦ Classical.byContradiction fun hn ↦ (TopologyByExample.countablePower_dimensions_of_not_totallyPathDisconnected hn).1 h, fun _ h ↦ Classical.byContradiction fun hn ↦ (TopologyByExample.countablePower_dimensions_of_not_totallyPathDisconnected hn).2.1 h, fun _ h ↦ Classical.byContradiction fun hn ↦ (TopologyByExample.countablePower_dimensions_of_not_totallyPathDisconnected hn).2.2 h⟩
-- countable-power-closed-discrete-continuum: Countable powers with a closed point preserve closed discrete subsets of cardinality $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] :
    ((∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → (TopologyByExample.HasClosedPoint X) → (∃ s : Set (ℕ → X), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s)) :=
    fun h1 h2 ↦ (let _ := h2; TopologyByExample.GapTransfers.closedDiscreteContinuum_power h1)
-- countable-power-compact-open-basis: A countable power is prespectral iff the space is compact and prespectral
example (X : Type u) [TopologicalSpace X] :
    ((PrespectralSpace (ℕ → X)) → (PrespectralSpace X)) ∧ ((PrespectralSpace (ℕ → X)) → (CompactSpace X)) ∧ ((PrespectralSpace X) → (CompactSpace X) → (PrespectralSpace (ℕ → X))) :=
    ⟨fun h ↦ (TopologyByExample.prespectralSpace_pi_nat_iff.1 h).1, fun h ↦ (TopologyByExample.prespectralSpace_pi_nat_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.prespectralSpace_pi_nat_iff.2 ⟨h₁, h₂⟩⟩
-- countable-power-compact-open-homeo-group: The compact-open group property passes from the countable power of a Hausdorff space to the space
example (X : Type u) [TopologicalSpace X] :
    ((T2Space X) → (TopologyByExample.CompactOpenHomeoGroup (ℕ → X)) → (TopologyByExample.CompactOpenHomeoGroup X)) :=
    fun _ _ ↦ TopologyByExample.HomeoGroups.power_compactOpenHomeoGroup (ι := ℕ)
-- countable-power-compact: A countable power is compact iff the space is
example (X : Type u) [TopologicalSpace X] :
    (CompactSpace (ℕ → X)) ↔ (CompactSpace X) :=
    TopologyByExample.compactSpace_pi_nat_iff
-- countable-power-completely-regular: A countable power is completely regular iff the space is
example (X : Type u) [TopologicalSpace X] :
    (CompletelyRegularSpace (ℕ → X)) ↔ (CompletelyRegularSpace X) :=
    TopologyByExample.completelyRegularSpace_pi_nat_iff
-- countable-power-contractible: Countable powers and contractibility
example (X : Type u) [TopologicalSpace X] :
    (ContractibleSpace (ℕ → X)) ↔ (ContractibleSpace X) :=
    TopologyByExample.GapTransfers.contractibleSpace_power_iff
-- countable-power-core-compact: A countable power is core-compact iff the space is compact and core-compact
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.CoreCompactSpace (ℕ → X)) → (TopologyByExample.CoreCompactSpace X)) ∧ ((TopologyByExample.CoreCompactSpace (ℕ → X)) → (CompactSpace X)) ∧ ((TopologyByExample.CoreCompactSpace X) → (CompactSpace X) → (TopologyByExample.CoreCompactSpace (ℕ → X))) :=
    ⟨fun h ↦ (TopologyByExample.coreCompactSpace_pi_nat_iff.1 h).1, fun h ↦ (TopologyByExample.coreCompactSpace_pi_nat_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.coreCompactSpace_pi_nat_iff.2 ⟨h₁, h₂⟩⟩
-- countable-power-countable-pi-character: A countable power has countable π-character iff the space does
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountablePiCharacter (ℕ → X)) ↔ (TopologyByExample.CountablePiCharacter X) :=
    TopologyByExample.CountablePiCharacter.power
-- countable-power-countable-tightness-reflects: Countable powers reflect countable tightness
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.CountablyTightSpace (ℕ → X)) → (TopologyByExample.CountablyTightSpace X)) :=
    fun h ↦ (let _ := h; TopologyByExample.GapTransfers.countablyTightSpace_of_power)
-- countable-power-dyadic: Countable powers preserve dyadic compactness
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] :
    TopologyByExample.DyadicSpace (ℕ → X) :=
    TopologyByExample.CompactHausdorff.countablePower_dyadic
-- countable-power-finitely-generated-homology-reflects: Countable powers reflect finitely generated total homology
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.FinitelyGeneratedHomologySpace (ℕ → X)) → (TopologyByExample.FinitelyGeneratedHomologySpace X)) :=
    TopologyByExample.CWComplexes.piNat_finitelyGeneratedHomology_reflect
-- countable-power-fully-t4: If a countable power is fully T₄, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.FullyT4Space (ℕ → X)) → (TopologyByExample.FullyT4Space X)) :=
    fun h ↦ @TopologyByExample.CorePowerTransfers.fullyT4Space_of_pi_nat X _ h
-- countable-power-has-closed-point-reflection: Closed points reflected by countable powers
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint (ℕ → X)) → (TopologyByExample.HasClosedPoint X)) :=
    fun _ ↦ TopologyByExample.Factors.Power.closedPoint
-- countable-power-has-closed-point: Countable powers and having a closed point
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasClosedPoint (ℕ → X)) ↔ (TopologyByExample.HasClosedPoint X) :=
    TopologyByExample.GapTransfers.hasClosedPoint_power_iff
-- countable-power-has-dispersion-point: A countable power has a dispersion point iff the space is a one-point space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasDispersionPoint (ℕ → X)) → (TopologyByExample.HasDispersionPoint X)) ∧ ((TopologyByExample.HasDispersionPoint (ℕ → X)) → (Subsingleton X)) ∧ ((TopologyByExample.HasDispersionPoint X) → (Subsingleton X) → (TopologyByExample.HasDispersionPoint (ℕ → X))) :=
    ⟨fun h ↦ by obtain ⟨h1, h2⟩ := TopologyByExample.CorePowerTransfers.hasDispersionPoint_pi_nat_iff.1 h; exact TopologyByExample.HasDispersionPoint.of_subsingleton, fun h ↦ (TopologyByExample.CorePowerTransfers.hasDispersionPoint_pi_nat_iff.1 h).2, fun h1 h2 ↦ TopologyByExample.CorePowerTransfers.hasDispersionPoint_pi_nat_iff.2 ⟨let ⟨p, _⟩ := h1.exists_point; ⟨p⟩, h2⟩⟩
-- countable-power-has-nontrivial-convergent-sequence: Countable powers of nontrivial spaces have a nontrivial convergent sequence
example (X : Type u) [TopologicalSpace X] [Nontrivial X] :
    ((TopologyByExample.HasNontrivialConvergentSequence (ℕ → X))) :=
    TopologyByExample.CompactHausdorff.countablePower_hasNontrivialConvergentSequence
-- countable-power-hereditarily-connected-reflects: Countable powers reflect hereditary connectedness
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HereditarilyConnectedSpace (ℕ → X)) → (TopologyByExample.HereditarilyConnectedSpace X)) :=
    fun h ↦ (let _ := h; TopologyByExample.GapTransfers.hereditarilyConnectedSpace_of_power)
-- countable-power-hereditarily-separable-reflection: Hereditary separability reflected by countable powers
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HereditarilySeparableSpace (ℕ → X)) → (TopologyByExample.HereditarilySeparableSpace X)) :=
    fun _ ↦ TopologyByExample.Factors.Power.hereditarySeparable
-- countable-power-homeo-obstructions: Countable powers of spaces with at least two points have large non-abelian non-torsion homeomorphism groups
example (X : Type u) [TopologicalSpace X] [Nontrivial X] :
    ((TopologyByExample.CountableHomeomorphismGroup (ℕ → X)) → False) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (ℕ → X)) → False) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (ℕ → X)) → False) ∧ ((TopologyByExample.UniquelyHomogeneousSpace (ℕ → X)) → False) :=
    ⟨TopologyByExample.HomeoGroups.countablePower_not_countableHomeo, TopologyByExample.HomeoGroups.countablePower_not_torsion, TopologyByExample.HomeoGroups.countablePower_not_abelian, TopologyByExample.HomeoGroups.countablePower_not_uniquelyHomogeneous⟩
-- countable-power-homology-path-connected: Finite generation in degree zero of a countable power forces path connectedness
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.FinitelyGeneratedHomologySpace (ℕ → X)) → (TopologyByExample.PathPreconnectedSpace X)) ∧ ((TopologyByExample.EulerCharacteristicZeroSpace (ℕ → X)) → (TopologyByExample.PathPreconnectedSpace X)) :=
    ⟨TopologyByExample.CWComplexes.piNat_fgHomology_path, TopologyByExample.CWComplexes.piNat_euler_path⟩
-- countable-power-hyperconnected: A countable power is hyperconnected iff the space is
example (X : Type u) [TopologicalSpace X] :
    (PreirreducibleSpace (ℕ → X)) ↔ (PreirreducibleSpace X) :=
    TopologyByExample.preirreducibleSpace_pi_nat_iff
-- countable-power-inf-dim-reflects: Countable powers reflect countable and weak infinite-dimensionality
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.CountableDimensionalSpace (ℕ → X)) → (TopologyByExample.CountableDimensionalSpace X)) ∧ ((TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → X)) → (TopologyByExample.WeaklyInfiniteDimensionalSpace X)) :=
    ⟨fun h ↦ by let := h; exact TopologyByExample.PolishSpaces.piNat_countableDimensional_of_piNat, fun h ↦ by let := h; exact TopologyByExample.PolishSpaces.piNat_weaklyInfiniteDimensional_of_piNat⟩
-- countable-power-kc-space-reflection: The KC property reflected by countable powers
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.KCSpace (ℕ → X)) → (TopologyByExample.KCSpace X)) :=
    fun _ ↦ TopologyByExample.Factors.Power.kc
-- countable-power-metacompact: If a countable power is metacompact, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.MetacompactSpace (ℕ → X)) → (TopologyByExample.MetacompactSpace X)) :=
    fun h ↦ @TopologyByExample.CorePowerTransfers.metacompactSpace_of_pi_nat X _ h
-- countable-power-not-wid-of-not-tpd: Countable powers of non-totally-path-disconnected Hausdorff spaces are strongly infinite-dimensional
example (X : Type u) [TopologicalSpace X] :
    ((T2Space X) → (TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → X)) → (TopologyByExample.TotallyPathDisconnectedSpace X)) :=
    fun ht2 h ↦ by let := ht2; exact Classical.byContradiction fun hntpd ↦ TopologyByExample.PolishSpaces.piNat_not_weaklyInfiniteDimensional_of_not_totallyPathDisconnected hntpd h
-- countable-power-path-connected: A countable power is path connected iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PathPreconnectedSpace (ℕ → X)) ↔ (TopologyByExample.PathPreconnectedSpace X) :=
    TopologyByExample.pathPreconnectedSpace_pi_nat_iff
-- countable-power-polish-clauses: Nowhere local compactness and fixed-point failure of countable powers
example (X : Type u) [TopologicalSpace X] :
    ((CompactSpace X) ∨ (TopologyByExample.NowhereLocallyCompactSpace (ℕ → X))) ∧ ((TopologyByExample.FixedPointProperty (ℕ → X)) → (TopologyByExample.FixedPointProperty X)) :=
    ⟨(Classical.em (CompactSpace X)).imp id fun h ↦ TopologyByExample.PolishSpaces.piNat_nowhereLocallyCompact h, fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.piNat_not_fixedPointProperty hX h⟩
-- countable-power-pseudocompact: If a countable power is pseudocompact, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.PseudocompactSpace (ℕ → X)) → (TopologyByExample.PseudocompactSpace X)) :=
    fun _ ↦ TopologyByExample.pseudocompactSpace_of_pseudocompactSpace_pi_nat
-- countable-power-radial-reflection: Radiality reflected by countable powers
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.RadialSpace (ℕ → X)) → (TopologyByExample.RadialSpace X)) :=
    fun _ ↦ TopologyByExample.Factors.Power.radial
-- countable-power-reflects-coherent: Coherence of a countable power implies coherence of the factor
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.CoherentSpace (ℕ → X)) → (TopologyByExample.CoherentSpace X)) :=
    TopologyByExample.coherentSpace_of_countablePower
-- countable-power-scott-core-compact: The Scott topology on powers of compact ultraconnected core-compact spaces
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.ScottTopologySpace X) → (TopologyByExample.CoreCompactSpace X) → (CompactSpace X) → (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.ScottTopologySpace (ℕ → X))) :=
    TopologyByExample.scott_countablePower_of_coreCompact
-- countable-power-separable-compression: Countable powers of spaces with separable metrizable compressions have separable metrizable compressions
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.SeparableCompression X) → (TopologyByExample.SeparableCompression (ℕ → X))) :=
    TopologyByExample.SeparableCompression.power
-- countable-power-sigma-compact: A countable power is σ-compact iff the space is compact
example (X : Type u) [TopologicalSpace X] :
    ((SigmaCompactSpace (ℕ → X)) → (CompactSpace X)) ∧ ((CompactSpace X) → (SigmaCompactSpace (ℕ → X))) :=
    ⟨TopologyByExample.sigmaCompactSpace_pi_nat_iff.1, TopologyByExample.sigmaCompactSpace_pi_nat_iff.2⟩
-- countable-power-simply-connected: A countable power is simply connected iff the factor is
example (X : Type u) [TopologicalSpace X] :
    (SimplyConnectedSpace (ℕ → X)) ↔ (SimplyConnectedSpace X) :=
    TopologyByExample.CWComplexes.piNat_simplyConnected_iff
-- countable-power-t-d: A countable power is $T_D$ iff its factor is T₁
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.TDSpace (ℕ → X)) → (T1Space X)) ∧ ((T1Space X) → (TopologyByExample.TDSpace (ℕ → X))) :=
    ⟨TopologyByExample.tdSpace_countablePower_iff.mp, TopologyByExample.tdSpace_countablePower_iff.mpr⟩
-- countable-power-t0: A countable power is T₀ iff the space is
example (X : Type u) [TopologicalSpace X] :
    (T0Space (ℕ → X)) ↔ (T0Space X) :=
    TopologyByExample.t0Space_pi_nat_iff
-- countable-power-t1: A countable power is T₁ iff the space is
example (X : Type u) [TopologicalSpace X] :
    (T1Space (ℕ → X)) ↔ (T1Space X) :=
    TopologyByExample.t1Space_pi_nat_iff
-- countable-power-torsion-free-homology-reflects: Countable powers reflect torsion-free homology
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.TorsionFreeHomologySpace (ℕ → X)) → (TopologyByExample.TorsionFreeHomologySpace X)) :=
    TopologyByExample.CWComplexes.piNat_torsionFreeHomology_reflect
-- countable-power-totally-disconnected: A countable power is totally disconnected iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TotallyDisconnectedSpace (ℕ → X)) ↔ (TotallyDisconnectedSpace X) :=
    TopologyByExample.totallyDisconnectedSpace_pi_nat_iff
-- countable-power-totally-path-disconnected: A countable power is totally path disconnected iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.TotallyPathDisconnectedSpace (ℕ → X)) ↔ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
    TopologyByExample.totallyPathDisconnectedSpace_pi_nat_iff
-- countable-power-totally-separated: A countable power is totally separated iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TotallySeparatedSpace (ℕ → X)) ↔ (TotallySeparatedSpace X) :=
    TopologyByExample.totallySeparatedSpace_pi_nat_iff
-- countable-power-weakly-contractible: Countable powers and weak contractibility
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.WeakContractible ((ℕ → X))) ↔ (TopologyByExample.LocalHomotopy.WeakContractible (X)) :=
    TopologyByExample.LocalHomotopy.weakContractible_power
-- countable-power-weight-at-most-c-reflection: Weight at most $\mathfrak{c}$ reflected by countable powers
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.WeightAtMostContinuum (ℕ → X)) → (TopologyByExample.WeightAtMostContinuum X)) :=
    fun _ ↦ TopologyByExample.Factors.Power.weight
-- countable-power-weight-at-most-c: Countable powers preserve weight at most continuum
example (X : Type u) [TopologicalSpace X] [TopologyByExample.WeightAtMostContinuum X] :
    TopologyByExample.WeightAtMostContinuum (ℕ → X) :=
    TopologyByExample.CompactHausdorff.countablePower_weightAtMostContinuum
-- countable-r0-implies-gdelta-space: Countable R₀ spaces are $G_\delta$ spaces
example (X : Type u) [TopologicalSpace X] [Countable X] [R0Space X] :
    TopologyByExample.GDeltaSpace X :=
    TopologyByExample.GDeltaSpace.of_countable
-- countable-r0-not-indiscrete-implies-not-sigma-connected: A closed partition of a countable R₀ space
example (X : Type u) [TopologicalSpace X] [Countable X] [R0Space X] (h3 : ¬(IndiscreteTopology X)) :
    ¬(TopologyByExample.RadialMore.SigmaConnected X) :=
    TopologyByExample.not_sigma_of_countable h3
-- countable-rothberger: Countable spaces are Rothberger
noncomputable example := @TopologyByExample.SelectionPrinciples.rothberger_of_countable
assert_standard_axioms TopologyByExample.SelectionPrinciples.rothberger_of_countable
-- countable-sets-closed-dyadic-implies-finitely-many-open-sets: A space that has all countable subsets closed and is dyadic has finitely many open sets
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [TopologyByExample.DyadicSpace X] :
    Finite (TopologicalSpace.Opens X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T394 _ _ inferInstance inferInstance hn)
-- countable-sets-closed-hereditarily-separable-implies-lc-one: A space that has all countable subsets closed and is hereditarily separable is $LC^1$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T149 _ _ inferInstance inferInstance hn)
-- countable-sets-closed-implies-strongly-kc: Closedness of countable sets implies strong KC
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] :
    TopologyByExample.StronglyKCSpace X :=
    TopologyByExample.stronglyKC_of_countableSetsClosed
-- countable-sets-closed-rationally-acyclic-implies-h-space: A space that has all countable subsets closed and is rationally acyclic admits an H-space structure
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [TopologyByExample.RationallyAcyclicSpace X] :
    TopologyByExample.AdmitsHSpaceStructure X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T389 _ _ inferInstance hn inferInstance)
-- countable-sets-closed-weakly-contractible-implies-abelian-homeomorphism-group: A space that has all countable subsets closed and is weakly contractible has an abelian homeomorphism group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.AbelianHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T530 _ _ hn inferInstance h2)
-- countable-sets-closed-weakly-contractible-implies-countable-tightness: A space that has all countable subsets closed and is weakly contractible has countable tightness
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.CountablyTightSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T563 _ _ inferInstance hn h2)
-- countable-sets-closed-weakly-contractible-implies-finite-homeomorphism-group: A space that has all countable subsets closed and is weakly contractible has a finite homeomorphism group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.FiniteHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T403 _ _ inferInstance hn h2)
-- countable-sets-closed-weakly-contractible-implies-lc-one: A space that has all countable subsets closed and is weakly contractible is $LC^1$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T058 _ _ inferInstance hn h2)
-- countable-sigma-connected-t1-implies-subsingleton: Countable σ-connected T₁ spaces have at most one point
example (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.RadialMore.SigmaConnected X] [T1Space X] :
    Subsingleton X :=
    TopologyByExample.RadialMore.subsingleton_of_countable_sigmaConnected
-- countable-slicing-of-mad-family: A countable labelling of a maximal almost-disjoint family
noncomputable example := @TopologyByExample.MADSlicing.exists_globally_sliced_family
assert_standard_axioms TopologyByExample.MADSlicing.exists_globally_sliced_family
-- countable-sorgenfrey-power-closed-gdelta: Closed G-delta sets in the countable Sorgenfrey power
noncomputable example := @TopologyByExample.SorgenfreyPower.isGδ_closed_countable
assert_standard_axioms TopologyByExample.SorgenfreyPower.isGδ_closed_countable
-- countable-t1-implies-totally-path-disconnected: Countable T₁ spaces are totally path disconnected
example (X : Type u) [TopologicalSpace X] [Countable X] [T1Space X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    inferInstance
-- countable-t1-normal-implies-perfectly-normal: Countable normal T₁ spaces are perfectly normal
example (X : Type u) [TopologicalSpace X] [Countable X] [T1Space X] [NormalSpace X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.perfectlyNormalSpace_of_countable
-- countable-t2-baire-countable-homeo-implies-finite: Countable Hausdorff Baire spaces with a countable homeomorphism group are finite
example (X : Type u) [TopologicalSpace X] [Countable X] [T2Space X] [BaireSpace X] [TopologyByExample.CountableHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.countable_baire_countableHomeo_finite
-- countable-t2-baire-sequential-torsion-homeo-implies-finite: Countable sequential Hausdorff Baire spaces with a torsion homeomorphism group are finite
example (X : Type u) [TopologicalSpace X] [Countable X] [T2Space X] [BaireSpace X] [SequentialSpace X] [TopologyByExample.TorsionHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.countable_baire_sequential_torsion_finite
-- countable-t2-slh-countable-homeo-implies-finite: Countable Hausdorff strongly locally homogeneous spaces with countably many homeomorphisms are finite
example (X : Type u) [TopologicalSpace X] [Countable X] [T2Space X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] [TopologyByExample.CountableHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.finite_of_countable_slh_countableHomeo X
-- countable-unique-sequential-limits-implies-well-filtered: Countable, Unique sequential limits implies Well-filtered
example (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.wellFilteredSpace_of_countable
-- countable-well-filtered-locally-compact-implies-first-countable: Countable well-filtered locally compact spaces are first countable
example (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.WellFilteredSpace X] [LocallyCompactSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.OpenProblemTheorems.firstCountableTopology_of_countable_wellFiltered_locallyCompact
-- countably-compact-dieudonne-complete-implies-locally-relatively-compact: A space that is countably compact and Dieudonné complete is locally relatively compact
example (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.DieudonneCompleteSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T791 _ _ inferInstance inferInstance hn)
-- countably-compact-implies-pseudocompact: Countably compact spaces are pseudocompact
example (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] :
    TopologyByExample.PseudocompactSpace X :=
    inferInstance
-- countably-compact-partition-topology-implies-k-menger: A space that is countably compact and a partition space is k-Menger
example (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.PartitionTopologySpace X] :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T652 _ _ inferInstance hn inferInstance)
-- countably-compact-regular-implies-baire: Countably compact regular spaces are Baire spaces
example (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [RegularSpace X] :
    BaireSpace X :=
    TopologyByExample.baireSpace_of_countablyCompactSpace_of_regularSpace
-- countably-compact-set-point-disjoint-neighbourhoods: A countably compact set and a point with a countable neighbourhood base, separated from each point of the set, have disjoint neighbourhoods
noncomputable example := @IsCountablyCompact.disjoint_nhdsSet_nhds_of_forall_disjoint
assert_standard_axioms IsCountablyCompact.disjoint_nhdsSet_nhds_of_forall_disjoint
-- countably-infinite-weakly-contractible-implies-strongly-connected: A space that is countably infinite and weakly contractible is strongly connected
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph0) (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.StronglyConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T468 _ _ h1 hn h2)
-- countably-paracompact-implies-countably-metacompact: Countably paracompact implies countably metacompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountablyParacompactSpace X] :
    TopologyByExample.CountablyMetacompactSpace X :=
    inferInstance
-- countably-paracompact-sigma-locally-finite-base-implies-paracompact: Countably paracompact, Has a σ-locally finite base implies Paracompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountablyParacompactSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    ParacompactSpace X :=
    TopologyByExample.ParacompactSigmaLocallyFinite.paracompactSpace_of_sigmaLocallyFiniteBase
-- countably-paracompact-sigma-shrinking: From a regular σ-shrinking to a shrinking
noncomputable example := @TopologyByExample.shrinking_of_sigma
assert_standard_axioms TopologyByExample.shrinking_of_sigma
-- cozero-projection-separable: Projection along a nonempty separable factor preserves cozero sets
noncomputable example := @TopologyByExample.CozeroComplementedSpace.projection
assert_standard_axioms TopologyByExample.CozeroComplementedSpace.projection
-- crowded-punctiform-countable-homeo-implies-nowhere-locally-compact: Local compactness in crowded second-countable Hausdorff punctiform spaces with a countable homeomorphism group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] [T2Space X] [SecondCountableTopology X] [TopologyByExample.CountableHomeomorphismGroup X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    TopologyByExample.NowhereLocallyCompactSpace X :=
    TopologyByExample.HomeoGroups.punctiform_countableHomeo_nowhere h5
-- cut-point-space-fully-normal-implies-not-basically-disconnected: A space that is a cut-point space and fully normal is not basically disconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CutPointSpace X] (h2 : TopologyByExample.FullyT4Space X ∧ T1Space X) :
    ¬(TopologyByExample.BasicallyDisconnectedSpace X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T089 _ _ hn inferInstance h2)
-- cut-point-space-implies-d-space: Cut-point spaces are $d$-spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CutPointSpace X] :
    TopologyByExample.DSpace X :=
    TopologyByExample.CutPointSpace.dSpace
-- cut-point-space-implies-has-closed-point: Cut-point spaces have a closed point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CutPointSpace X] :
    TopologyByExample.HasClosedPoint X :=
    TopologyByExample.CutPointSpace.hasClosedPoint
-- cut-point-space-implies-t0: Cut-point spaces are T₀
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CutPointSpace X] :
    T0Space X :=
    TopologyByExample.ForbiddenTriples.t0Space_of_cutPointSpace
-- cut-point-space-perfectly-normal-implies-not-basically-disconnected: A space that is a cut-point space and perfectly normal is not basically disconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CutPointSpace X] [PerfectlyNormalSpace X] :
    ¬(TopologyByExample.BasicallyDisconnectedSpace X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T219 _ _ hn inferInstance inferInstance)
-- cut-point-space-semilocally-contractible-implies-path-connected: A space that is a cut-point space and semilocally contractible is path connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CutPointSpace X] (h2 : TopologyByExample.LocalHomotopy.SemiContractible (X)) :
    TopologyByExample.PathPreconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T830 _ _ inferInstance hn h2)
-- cw-abelian-aspherical-not-subsingleton-implies-h-space: H-space structure on compact connected aspherical CW-complexes with abelian fundamental group and at least two points
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [PreconnectedSpace X] [TopologyByExample.AsphericalSpace X] [TopologyByExample.AbelianFundamentalGroupSpace X] (h6 : ¬(Subsingleton X)) :
    TopologyByExample.AdmitsHSpaceStructure X :=
    TopologyByExample.CWComplexes.cw_abelian_aspherical_hSpace h6
-- cw-compact-connected-dim1-contractible-implies-fpp: Contractible compact connected one-dimensional CW-complexes have the fixed-point property
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [CompactSpace X] [TopologyByExample.DimAtMostOneSpace X] [ContractibleSpace X] :
    TopologyByExample.FixedPointProperty X :=
    TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_contractible_fixedPointProperty
-- cw-compact-connected-dim1-euler-zero-implies-not-simply-connected: Compact connected one-dimensional CW-complexes with vanishing Euler characteristic are not simply connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [CompactSpace X] [TopologyByExample.DimAtMostOneSpace X] [TopologyByExample.EulerCharacteristicZeroSpace X] :
    ¬(SimplyConnectedSpace X) :=
    TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_eulerZero_not_simplyConnected
-- cw-compact-connected-dim1-homogeneous-implies-group: Non-subsingleton homogeneous compact connected one-dimensional CW-complexes admit a topological group structure
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [CompactSpace X] [TopologyByExample.DimAtMostOneSpace X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(Subsingleton X)) :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_homogeneous_not_subsingleton_admitsGroup h6
-- cw-compact-connected-h-space-not-contractible-implies-euler-zero: Noncontractible compact connected CW H-spaces have Euler characteristic zero
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [PreconnectedSpace X] [TopologyByExample.AdmitsHSpaceStructure X] (h5 : ¬(ContractibleSpace X)) :
    TopologyByExample.EulerCharacteristicZeroSpace X :=
    TopologyByExample.CWComplexes.cw_compact_connected_hSpace_not_contractible_eulerZero h5
-- cw-compact-contractible-implies-h-space: Compact contractible CW-complexes admit an H-space structure
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [ContractibleSpace X] :
    TopologyByExample.AdmitsHSpaceStructure X :=
    TopologyByExample.CWComplexes.cw_compact_contractible_admitsHSpaceStructure
-- cw-compact-implies-finitely-generated-homology: Compact CW-complexes have finitely generated homology
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] :
    TopologyByExample.FinitelyGeneratedHomologySpace X :=
    TopologyByExample.CWComplexes.cw_compact_finitelyGeneratedHomology
-- cw-compact-rationally-acyclic-h-space-implies-simply-connected: Rationally acyclic compact CW H-spaces are simply connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [TopologyByExample.RationallyAcyclicSpace X] [TopologyByExample.AdmitsHSpaceStructure X] :
    SimplyConnectedSpace X :=
    TopologyByExample.CWComplexes.cw_rationallyAcyclic_hSpace_simplyConnected
-- cw-complex-compact-connected-abelian-fundamental-group-fixed-point-property-implies-finite-62: CW-complex, Compact, Connected, Abelian fundamental group, Fixed-point property implies Finite fundamental group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [PreconnectedSpace X] [TopologyByExample.AbelianFundamentalGroupSpace X] [TopologyByExample.FixedPointProperty X] :
    TopologyByExample.FiniteFundamentalGroupSpace X :=
    TopologyByExample.CWFirstHomology.finite_fundamentalGroup
-- cw-complex-connected-implies-path-connected: Connected CW-complexes are path connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    TopologyByExample.CWComplexes.cw_connected_pathPreconnected
-- cw-complex-connected-locally-compact-not-compact-implies-not-fixed-point-property: Non-compact connected locally compact CW-complexes fail the fixed-point property
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [LocallyCompactSpace X] (h4 : ¬(CompactSpace X)) :
    ¬(TopologyByExample.FixedPointProperty X) :=
    TopologyByExample.CWComplexes.cw_connected_locallyCompact_noncompact_not_fixedPointProperty h4
-- cw-complex-finite-dimensional-implies-baire: Finite-dimensional CW-complexes are Baire spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [TopologyByExample.FiniteDimensionalSpace X] :
    BaireSpace X :=
    TopologyByExample.CWComplexes.cw_finiteDimensional_baire
-- cw-complex-first-countable-implies-locally-compact: First-countable CW-complexes are locally compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [FirstCountableTopology X] :
    LocallyCompactSpace X :=
    TopologyByExample.CWComplexes.cw_firstCountable_locallyCompact
-- cw-complex-frechet-urysohn-implies-baire: CW-complex, Fréchet–Urysohn implies Baire
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [FrechetUrysohnSpace X] :
    BaireSpace X :=
    TopologyByExample.FrechetCWBaire.baireSpace
-- cw-complex-implies-locally-path-connected: CW-complexes are locally path connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.CWComplexes.cw_locallyPathConnected
-- cw-complex-implies-sequential: CW-complexes are sequential
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    SequentialSpace X :=
    TopologyByExample.CWComplexes.cw_sequential
-- cw-complex-ultraparacompact-implies-countable-dense-homogeneous: A space that is a CW-complex and ultraparacompact is countable dense homogeneous
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T112 _ _ hn inferInstance inferInstance)
-- cw-complex-ultraparacompact-implies-strongly-locally-homogeneous: A space that is a CW-complex and ultraparacompact is strongly locally homogeneous
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T598 _ _ inferInstance hn inferInstance)
-- cw-complex-weakly-contractible-implies-contractible: Weakly contractible CW complexes are contractible
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ContractibleSpace X :=
    TopologyByExample.WeakCW.contractible h2
-- cw-connected-abelian-pi1-torsion-free-homology-not-subsingleton-implies-torsion-free-pi1: Connected CW-complexes with abelian fundamental group and torsion-free homology have torsion-free fundamental group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [TopologyByExample.AbelianFundamentalGroupSpace X] [TopologyByExample.TorsionFreeHomologySpace X] (h5 : ¬(Subsingleton X)) :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.cw_connected_abPi1_tfH_not_subsingleton_tfPi1 h5
-- cw-connected-locally-compact-implies-completely-metrizable: Locally compact connected CW-complexes are Polish
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [LocallyCompactSpace X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    (TopologyByExample.CWComplexes.cw_connected_locallyCompact_polish (X := X)).1
-- cw-simply-connected-aspherical-implies-contractible: Simply connected aspherical CW-complexes are contractible
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [SimplyConnectedSpace X] [TopologyByExample.AsphericalSpace X] :
    ContractibleSpace X :=
    TopologyByExample.CWComplexes.cw_simplyConnected_aspherical_contractible
-- d-space-open-orbits-implies-t1: $d$-spaces with open homeomorphism orbits are T₁
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DSpace X] [TopologyByExample.OpenOrbitsSpace X] :
    T1Space X :=
    TopologyByExample.t1Space_of_dSpace_openOrbits
-- decreasing-compact-connected-intersection: Decreasing intersections of compact connected sets
noncomputable example := @TopologyByExample.CompactLimits.isConnected_iInter
assert_standard_axioms TopologyByExample.CompactLimits.isConnected_iInter
-- dendrite-first-point-map-fibers: First-point retractions have connected fibres
noncomputable example := @TopologyByExample.DendriteTheory.hasConnectedFibers_gateMap
assert_standard_axioms TopologyByExample.DendriteTheory.hasConnectedFibers_gateMap
-- dense-complete-order-connected: A densely ordered conditionally complete linear order is connected
noncomputable example := @ordered_connected_space
assert_standard_axioms ordered_connected_space
-- dense-complete-order-locally-connected: A densely ordered conditionally complete linear order is locally connected
noncomputable example := @TopologyByExample.locallyConnectedSpace_of_orderTopology
assert_standard_axioms TopologyByExample.locallyConnectedSpace_of_orderTopology
-- dense-completely-metrizable-gdelta: Dense completely metrizable subspaces are G-delta
noncomputable example := @TopologyByExample.isGδ_of_dense_of_completelyMetrizable
assert_standard_axioms TopologyByExample.isGδ_of_dense_of_completelyMetrizable
-- dense-gdelta-baire-subspace: A dense countable intersection of open sets in a Baire space is Baire
noncomputable example := @IsGδ.baireSpace_of_dense
assert_standard_axioms IsGδ.baireSpace_of_dense
-- dense-open-refinement-baire: Declaring a dense Baire subspace open preserves the Baire property
noncomputable example := @TopologyByExample.baireSpace_dense_refinement
assert_standard_axioms TopologyByExample.baireSpace_dense_refinement
-- developable-implies-subparacompact: Every developable space is subparacompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Developable X] :
    TopologyByExample.SubparacompactSpace X :=
    TopologyByExample.Develop.subparacompact
-- developable-t0-implies-gdelta-diagonal: Every developable $T_0$ space has a $G_\delta$-diagonal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Developable X] [T0Space X] :
    IsGδ (Set.diagonal X) :=
    TopologyByExample.Develop.diagonal
-- developable-t1-implies-semimetrizable: Developable $T_1$ spaces are semimetrizable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Developable X] [T1Space X] :
    TopologyByExample.Develop.Semi X :=
    TopologyByExample.Develop.semi
-- developable-weak-hausdorff-implies-r1: A space that is developable and weak Hausdorff is R₁
example (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Developable X] [TopologyByExample.WeakHausdorffSpace X] :
    R1Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T132 _ _ inferInstance hn inferInstance)
-- development-discrete-closed-refinements: Discrete closed refinements from a development
noncomputable example := @TopologyByExample.Development.exists_discrete_closed_refinement
assert_standard_axioms TopologyByExample.Development.exists_discrete_closed_refinement
-- dieudonne-complete-implies-completely-regular: Dieudonné complete spaces are completely regular
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DieudonneCompleteSpace X] :
    CompletelyRegularSpace X :=
    TopologyByExample.completelyRegular_of_dieudonneComplete
-- dieudonne-complete-strategically-k-rothberger-implies-collectionwise-normal: A space that is Dieudonné complete and strategically k-Rothberger is collectionwise normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DieudonneCompleteSpace X] (h2 : TopologyByExample.CoverGames.Wins .compact .one .history X) :
    TopologyByExample.CollectionwiseNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T867 _ _ hn inferInstance h2)
-- discrete-abelian-homeo-implies-finite: Discrete spaces with an abelian homeomorphism group are finite
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [TopologyByExample.AbelianHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.discrete_abelianHomeo_finite
-- discrete-cardinality-c-implies-realcompact: Discrete spaces of cardinality continuum are realcompact
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] (h2 : Cardinal.mk X = Cardinal.continuum) :
    TopologyByExample.RealcompactSpace X :=
    TopologyByExample.realcompactSpace_of_discreteTopology_of_mk_eq_continuum h2
-- discrete-countable-extent-implies-countable: Discrete spaces with countable extent are countable
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] (h2 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    Countable X :=
    TopologyByExample.countable_of_countableExtent h2
-- discrete-implies-linearly-orderable: Every discrete space is linearly orderable
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.discrete_linearlyOrderable
-- discrete-implies-locally-connected: Discrete spaces are locally connected
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    LocallyConnectedSpace X :=
    inferInstance
-- discrete-implies-partition-topology: Discrete spaces have partition topologies
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.PartitionTopologySpace X :=
    TopologyByExample.PartitionTopologySpace.of_discrete
-- discrete-implies-van-douwen-d-space: A space that is discrete is a D-space in the sense of van Douwen
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.VanDouwenDSpace (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k12_4 _ _ inferInstance hn)
-- discrete-implies-weakly-locally-compact: Discrete spaces are weakly locally compact
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
-- discrete-order-prescribed-ends: A discrete order with prescribed endpoints
noncomputable example := @TopologyByExample.UltraOrder.prescribed
assert_standard_axioms TopologyByExample.UltraOrder.prescribed
-- discrete-pseudocompact-implies-omega-lindelof: A space that is discrete and pseudocompact is ω-Lindelöf
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [TopologyByExample.PseudocompactSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T840 _ _ inferInstance hn inferInstance)
-- discrete-realcompact-implies-below-measurable: Discrete realcompact spaces lie below every measurable cardinal
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [TopologyByExample.RealcompactSpace X] :
    TopologyByExample.BelowMeasurable X :=
    TopologyByExample.belowMeasurable_of_discrete_of_realcompact
-- disjoint-sum-countably-metacompact: Disjoint sums of countably metacompact spaces
noncomputable example := @TopologyByExample.countablyMetacompactSpace_sigma
assert_standard_axioms TopologyByExample.countablyMetacompactSpace_sigma
-- dispersion-point-implies-biconnected: A dispersion point implies biconnectedness
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.BiconnectedSpace X :=
    inferInstance
-- dispersion-point-not-t0-implies-indiscrete: A space with a dispersion point that is not T₀ is indiscrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : ¬(T0Space X)) :
    IndiscreteTopology X :=
    TopologyByExample.indiscreteTopology_of_hasDispersionPoint_not_t0 h2
-- door-connected-not-almost-discrete-implies-hyperconnected: Connected door spaces that are not almost discrete are hyperconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DoorSpace X] [PreconnectedSpace X] (h3 : ¬(TopologyByExample.AlmostDiscreteSpace X)) :
    PreirreducibleSpace X :=
    TopologyByExample.DoorSpace.preirreducible_of_connected_not_almostDiscrete h3
-- door-implies-has-closed-point: Every nonempty door space has a closed point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DoorSpace X] [Nonempty X] :
    TopologyByExample.HasClosedPoint X :=
    TopologyByExample.DoorSpace.hasClosedPoint
-- door-implies-t-d: Door spaces are $T_D$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DoorSpace X] :
    TopologyByExample.TDSpace X :=
    TopologyByExample.DoorSpace.td
-- door-implies-t0: Every door space is T₀
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DoorSpace X] :
    T0Space X :=
    TopologyByExample.DoorSpace.t0
-- door-implies-torsion-free-fundamental-group: Door spaces have torsion-free fundamental groups
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DoorSpace X] :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X :=
    TopologyByExample.DoorSpace.torsionFreeFundamentalGroup
-- door-positive-homotopy-groups: Positive homotopy groups of door spaces vanish
noncomputable example := @TopologyByExample.DoorSpace.subsingleton_homotopyGroup
assert_standard_axioms TopologyByExample.DoorSpace.subsingleton_homotopyGroup
-- door-positive-singular-homology: Positive singular homology of door spaces vanishes
noncomputable example := @TopologyByExample.DoorSpace.subsingleton_singularHomology
assert_standard_axioms TopologyByExample.DoorSpace.subsingleton_singularHomology
-- dowker-implies-not-countably-paracompact: No Dowker space is countably paracompact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.DowkerSpace (X)) :
    ¬(TopologyByExample.CountablyParacompactSpace X) :=
    TopologyByExample.DowkerSpace.not_countablyParacompact h1
-- dowker-product-characterization: Dowker's characterization of countable paracompactness
noncomputable example := @TopologyByExample.countablyParacompactSpace_iff_normalSpace_prod_unitInterval
assert_standard_axioms TopologyByExample.countablyParacompactSpace_iff_normalSpace_prod_unitInterval
-- dyadic-implies-compact: Dyadic spaces are compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] :
    CompactSpace X :=
    TopologyByExample.CompactHausdorff.dyadic_compact
-- dyadic-weakly-contractible-implies-arc-connected: A space that is dyadic and weakly contractible is arc connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.InjectivelyPathConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T167 _ _ hn inferInstance h2)
-- embeddable-in-euclidean-space-implies-countable-dimensional: Subspaces of Euclidean spaces are countable-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EuclideanEmbeddable X] :
    TopologyByExample.CountableDimensionalSpace X :=
    TopologyByExample.EuclideanEmbeddable.countableDimensional
-- embeddable-in-euclidean-space-implies-second-countable: Spaces embeddable in Euclidean space are second countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EuclideanEmbeddable X] :
    SecondCountableTopology X :=
    TopologyByExample.EuclideanEmbeddable.second_countable
-- embeddable-in-euclidean-space-markov-rothberger-implies-ultranormal: A space that is embeddable in Euclidean space and Markov Rothberger is ultranormal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EuclideanEmbeddable X] (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T176 _ _ inferInstance h2 hn)
-- embeddable-in-real-line-homogeneous-not-td-implies-cdh: Homogeneous non-totally-disconnected subspaces of the real line are countable dense homogeneous
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.HomogeneousSpace X] (h3 : ¬(TotallyDisconnectedSpace X)) :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_homogeneous_not_totallyDisconnected_countableDenseHomogeneous h3
-- embeddable-in-real-line-homogeneous-not-td-implies-group: Homogeneous non-totally-disconnected subspaces of the real line admit a topological group structure
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.HomogeneousSpace X] (h3 : ¬(TotallyDisconnectedSpace X)) :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_homogeneous_not_totallyDisconnected_admitsTopologicalGroupStructure h3
-- embeddable-in-real-line-implies-dim-at-most-one: Every subspace of the real line has covering dimension at most one
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    TopologyByExample.DimAtMostOneSpace X :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_dimAtMostOne
-- embeddable-in-real-line-implies-second-countable: Spaces embeddable in the real line are second countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    SecondCountableTopology X :=
    TopologyByExample.embeddableInRealLine_secondCountable
-- embeddable-in-real-line-tpd-implies-td: Totally path-disconnected subspaces of the real line are totally disconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TotallyDisconnectedSpace X :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_totallyPathDisconnected_totallyDisconnected
-- embedded-arc-connected-ultraparacompact-implies-alpha-2: A space that is connected by embedded arcs and ultraparacompact is $\alpha_{2}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.Alpha.Space .two X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T190 _ _ hn inferInstance inferInstance)
-- embedded-arc-connected-ultraparacompact-implies-hereditarily-paracompact: A space that is connected by embedded arcs and ultraparacompact is hereditarily paracompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T434 _ _ inferInstance hn inferInstance)
-- embedded-arc-connected-ultraparacompact-implies-unique-path-class: A space that is connected by embedded arcs and ultraparacompact has a unique path class for each pair of points
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] [TopologyByExample.UltraparacompactSpace X] :
    IsEmpty X ∨ SimplyConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T457 _ _ inferInstance inferInstance hn)
-- embeds-in-w-group-implies-completely-regular: Subspaces of topological $W$-groups are completely regular
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbedsInWGroup X] :
    CompletelyRegularSpace X :=
    TopologyByExample.EmbedsInWGroup.completelyRegular
-- embeds-in-w-group-implies-w-space: Subspaces of topological $W$-groups are $W$-spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbedsInWGroup X] :
    TopologyByExample.WSpace X :=
    TopologyByExample.EmbedsInWGroup.wSpace
-- embeds-in-w-group-separable-implies-pseudometrizable: Separable subspaces of topological $W$-groups are pseudometrizable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbedsInWGroup X] [TopologicalSpace.SeparableSpace X] :
    TopologicalSpace.PseudoMetrizableSpace X :=
    TopologyByExample.SatD.embedsInWGroup_separable_pseudoMetrizable
-- empty-space-property-implies-locally-one-euclidean: The empty space is locally 1-Euclidean
example (X : Type u) [TopologicalSpace X] [IsEmpty X] :
    TopologyByExample.LocalModels.Charts X ℝ :=
    TopologyByExample.LocalModels.empty_charts
-- euler-characteristic-zero-finitely-many-path-components: Spaces with Euler characteristic zero have finitely many path components
noncomputable example := @TopologyByExample.EulerComponents.finite_components
assert_standard_axioms TopologyByExample.EulerComponents.finite_components
-- evaluation-points-compact-images: Compact Hausdorff images meet few evaluation points
noncomputable example := @TopologyByExample.EvaluationGlue.meets
assert_standard_axioms TopologyByExample.EvaluationGlue.meets
-- existence-above-measurable: Existence of a set carrying a free countably complete ultrafilter
noncomputable example := @TopologyByExample.BelowMeasurable.exists_not_below_iff
assert_standard_axioms TopologyByExample.BelowMeasurable.exists_not_below_iff
-- fan-obstructs-alpha-4: Convergent sequences whose diagonals avoid the limit obstruct $\alpha_{4}$
noncomputable example := @TopologyByExample.Alpha.not_four_of_fan
assert_standard_axioms TopologyByExample.Alpha.not_four_of_fan
-- figure-eight-sum-rationally-acyclic: Euler characteristic of a figure-eight plus a rationally acyclic space
noncomputable example := @TopologyByExample.PointStar.figureEight_sum
assert_standard_axioms TopologyByExample.PointStar.figureEight_sum
-- finite-cantor-bendixson-rank-implies-countable-dimensional: Spaces of finite Cantor–Bendixson rank are countable-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteCantorBendixsonRankSpace X] :
    TopologyByExample.CountableDimensionalSpace X :=
    TopologyByExample.countableDimensionalSpace_of_finiteCantorBendixsonRank
-- finite-cantor-bendixson-rank-k-omega-3-space-implies-totally-separated: A space that has finite Cantor-Bendixson rank and is a $k_{\omega,3}$-space is totally separated
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteCantorBendixsonRankSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TotallySeparatedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T177 _ _ inferInstance h2 hn)
-- finite-dimensional-t1-implies-sober: Finite-dimensional T₁ spaces are sober
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteDimensionalSpace X] [T1Space X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.soberSpace_of_t1_finiteDimensional
-- finite-generation-homology-open-union: Finite generation of total homology for a union of two open sets
noncomputable example := @TopologyByExample.FiniteOpens.fgHomology_union
assert_standard_axioms TopologyByExample.FiniteOpens.fgHomology_union
-- finite-homeo-finitely-many-orbits-implies-finite: Spaces with finite homeomorphism group and finitely many orbits are finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteHomeomorphismGroup X] [TopologyByExample.FinitelyManyOrbitsSpace X] :
    Finite X :=
    TopologyByExample.HomeoGroups.finiteHomeo_finitelyManyOrbits_finite
-- finite-homeo-implies-torsion-homeo: Finite homeomorphism group implies torsion homeomorphism group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteHomeomorphismGroup X] :
    TopologyByExample.TorsionHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.finiteHomeomorphismGroup_torsionHomeomorphismGroup
-- finite-homeo-t1-open-orbits-implies-discrete: T1 spaces with finite homeomorphism group and open orbits are discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteHomeomorphismGroup X] [T1Space X] [TopologyByExample.OpenOrbitsSpace X] :
    DiscreteTopology X :=
    TopologyByExample.HomeoGroups.finiteHomeo_t1_openOrbits_discrete
-- finite-homeomorphism-group-implies-compact-open-homeo-group: Spaces with a finite homeomorphism group have a compact-open topological homeomorphism group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteHomeomorphismGroup X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.finiteHomeomorphismGroup_compactOpenHomeoGroup
-- finite-implies-countable-endomorphisms: Finite spaces have at most countably many continuous self-maps
example (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologyByExample.CountableEndomorphisms X :=
    TopologyByExample.countableEndomorphisms_of_finite
-- finite-implies-countable: Finite spaces are countable
example (X : Type u) [TopologicalSpace X] [Finite X] :
    Countable X :=
    inferInstance
-- finite-implies-finitely-many-open-sets: Every finite space has finitely many open sets
example (X : Type u) [TopologicalSpace X] [Finite X] :
    Finite (TopologicalSpace.Opens X) :=
    TopologyByExample.FiniteOpens.of_finite
-- finite-implies-hereditarily-paracompact: Every finite space is hereditarily paracompact
example (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.finite_hereditarilyParacompactSpace
-- finite-nonisolated-implies-finitely-many-orbits: Finitely many nonisolated points suffice for finitely many orbits
noncomputable example := @TopologyByExample.HomeoGroups.finite_orbits_of_finite_exceptions
assert_standard_axioms TopologyByExample.HomeoGroups.finite_orbits_of_finite_exceptions
-- finite-sorgenfrey-powers-closed-gdelta: Closed G-delta sets in finite Sorgenfrey powers
noncomputable example := @TopologyByExample.SorgenfreyPower.isGδ_closed_fin
assert_standard_axioms TopologyByExample.SorgenfreyPower.isGδ_closed_fin
-- finite-support-extension-congruence: Homeomorphisms extend over finite support extensions
noncomputable example := @TopologyByExample.FiniteSupportExtension.congr
assert_standard_axioms TopologyByExample.FiniteSupportExtension.congr
-- finite-support-extension-ultraconnected: Finite support extensions are ultraconnected
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.UltraconnectedSpace (TopologyByExample.FiniteSupportExtension X))) :=
    TopologyByExample.FiniteSupportExtension.ultraconnected
-- finite-t0-implies-scattered: Finite T₀ spaces are scattered
example (X : Type u) [TopologicalSpace X] [Finite X] [T0Space X] :
    TopologyByExample.ScatteredSpace X :=
    inferInstance
-- finite-torsion-free-pi1-implies-abelian-fundamental-group: Finite torsion-free fundamental groups are abelian
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteFundamentalGroupSpace X] [TopologyByExample.TorsionFreeFundamentalGroupSpace X] :
    TopologyByExample.AbelianFundamentalGroupSpace X :=
    TopologyByExample.LocalHomotopy.abelian_of_finite_torsionFree
-- finitely-generated-homology-implies-open-components: Spaces with finitely generated homology have open components
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FinitelyGeneratedHomologySpace X] :
    TopologyByExample.LocalHomotopy.OpenComponents (X) :=
    TopologyByExample.SatH.openComponents_of_finitelyGeneratedHomology
-- finitely-many-open-sets-finite-kolmogorov-quotient: Finitely many open sets give a finite Kolmogorov quotient
noncomputable example := @TopologyByExample.FiniteOpens.finite_separation
assert_standard_axioms TopologyByExample.FiniteOpens.finite_separation
-- finitely-many-open-sets-implies-artinian: Every space with finitely many open sets is Artinian
example (X : Type u) [TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) :
    TopologyByExample.ArtinianSpace X :=
    TopologyByExample.FiniteOpens.artinian h1
-- finitely-many-open-sets-implies-finitely-generated-homology: Spaces with finitely many opens have finitely generated total homology
example (X : Type u) [TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) :
    TopologyByExample.FinitelyGeneratedHomologySpace X :=
    TopologyByExample.FiniteOpens.fgHomology h1
-- finitely-many-orbits-rigid-implies-strongly-zero-dimensional: A space that has finitely many homeomorphism orbits and is rigid is strongly zero-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FinitelyManyOrbitsSpace X] [TopologyByExample.RigidSpace X] :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T565 _ _ inferInstance inferInstance hn)
-- first-countable-hemicompact-implies-weakly-locally-compact: First countable hemicompact spaces are weakly locally compact
example (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.CompactTests.Hemicompact X] :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.CompactTests.first_hemi
-- first-countable-implies-countable-pi-character: First countable spaces have countable $\pi$-character
example (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] :
    TopologyByExample.CountablePiCharacter X :=
    TopologyByExample.CountablePiCharacter.of_first
-- first-countable-implies-frechet-urysohn: First countable spaces are Fréchet–Urysohn
example (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] :
    FrechetUrysohnSpace X :=
    inferInstance
-- first-countable-implies-w-space: First countable spaces are $W$-spaces
example (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] :
    TopologyByExample.WSpace X :=
    TopologyByExample.WSpace.of_first
-- first-countable-implies-well-based: First countable spaces are well-based
example (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] :
    TopologyByExample.RadialMore.WellBased X :=
    TopologyByExample.RadialMore.first
-- first-countable-p-space-implies-alexandrov: Every first-countable P-space is Alexandrov
example (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.PSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.firstCountable_pSpace_alexandrovDiscrete
-- first-countable-t2-slh-torsion-implies-finite: First-countable Hausdorff strongly locally homogeneous spaces with a torsion homeomorphism group are finite
example (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [T2Space X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] [TopologyByExample.TorsionHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.finite_of_firstCountable_slh_torsion
-- first-countable-zero-dimensional-t1-implies-h-space: Nonempty first-countable zero-dimensional T₁ spaces admit H-space structures
example (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [ZeroDimensionalSpace X] [T1Space X] [Nonempty X] :
    TopologyByExample.AdmitsHSpaceStructure X :=
    TopologyByExample.admitsHSpace_of_firstCountable_zeroDimensional
-- fixed-point-property-closed-specialization: Every point specialises to a closed point under the fixed-point property
noncomputable example := @TopologyByExample.FixedPointProperty.closed_specialization
assert_standard_axioms TopologyByExample.FixedPointProperty.closed_specialization
-- fixed-point-property-implies-t0: Every space with the fixed point property is T₀
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] :
    T0Space X :=
    TopologyByExample.fixedPointProperty_t0Space
-- fixed-point-property-topological-manifold-with-boundary-implies-compact: A space that has the fixed-point property and is a topological manifold with boundary is compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] (h2 : TopologyByExample.LocalModels.Manifold true X) :
    CompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T003 _ _ hn inferInstance h2)
-- frechet-urysohn-implies-sequential: Fréchet–Urysohn spaces are sequential
example (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    SequentialSpace X :=
    inferInstance
-- frechet-urysohn-symmetrizable-t2-implies-semimetrizable: Hausdorff symmetrizable Fréchet–Urysohn spaces are semimetrizable
example (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] [TopologyByExample.Develop.Symmetrizable X] [T2Space X] :
    TopologyByExample.Develop.Semi X :=
    TopologyByExample.SatD.frechet_t2_symmetrizable_semi
-- fully-t4-t1-implies-fully-normal: Fully T₄ T₁ spaces are fully normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] [T1Space X] :
    TopologyByExample.FullyT4Space X ∧ T1Space X :=
    TopologyByExample.fullyNormalSpace_of_fullyT4Space_of_t1Space
-- functionally-hausdorff-countable-network-implies-submetrizable: Countable networks and separating functions
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] [TopologyByExample.CountableNetwork X] :
    TopologyByExample.SubmetrizableSpace X :=
    TopologyByExample.submetrizable_of_network
-- g-delta-completely-metrizable: A G-delta subset of a completely metrizable space is completely metrizable
noncomputable example := @IsGδ.isCompletelyMetrizableSpace
assert_standard_axioms IsGδ.isCompletelyMetrizableSpace
-- gch-implies-ch: GCH implies CH
noncomputable example := @TopologyByExample.TorontoTraces.ch
assert_standard_axioms TopologyByExample.TorontoTraces.ch
-- gch-t2-toronto-implies-discrete: Under GCH, Hausdorff Toronto spaces are discrete
example (a1 : TopologyByExample.Cardinals.GCH.{u}) (X : Type u) [TopologicalSpace X] [T2Space X] [TopologyByExample.TorontoSpace X] :
    DiscreteTopology X :=
    TopologyByExample.TorontoTraces.discrete a1
-- gch-toronto-nonisolated-neighbourhoods: Under GCH, neighbourhoods of nonisolated points in a Toronto space meet
noncomputable example := @TopologyByExample.TorontoTraces.meet
assert_standard_axioms TopologyByExample.TorontoTraces.meet
-- gdelta-diagonal-ultraparacompact-implies-kc-space: A space that has a $G_\delta$-diagonal and is ultraparacompact is KC
example (X : Type u) [TopologicalSpace X] (h1 : IsGδ (Set.diagonal X)) [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.KCSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T279 _ _ h1 hn inferInstance)
-- gdelta-space-lindelof-implies-hereditarily-lindelof: Lindelöf $G_\delta$ spaces are hereditarily Lindelöf
example (X : Type u) [TopologicalSpace X] [TopologyByExample.GDeltaSpace X] [LindelofSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.GDeltaSpace.hereditarilyLindelof
-- gdelta-space-p-space-implies-partition-topology: Every $G_\delta$ P-space has a partition topology
example (X : Type u) [TopologicalSpace X] [TopologyByExample.GDeltaSpace X] [TopologyByExample.PSpace X] :
    TopologyByExample.PartitionTopologySpace X :=
    TopologyByExample.GDeltaSpace.partition
-- gdelta-space-t1-implies-gdelta-points: T₁ $G_\delta$ spaces have $G_\delta$ points
example (X : Type u) [TopologicalSpace X] [TopologyByExample.GDeltaSpace X] [T1Space X] :
    ∀ x : X, IsGδ ({x} : Set X) :=
    TopologyByExample.GDeltaSpace.points
-- generic-luzin-rothberger-powers: Rothberger finite powers of the generic Luzin set
noncomputable example := @TopologyByExample.GenericLuzinSpace.rothberger_finite_power
assert_standard_axioms TopologyByExample.GenericLuzinSpace.rothberger_finite_power
-- go-space-countable-chain-condition-implies-first-countable: GO-spaces with the countable chain condition are first countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    FirstCountableTopology X :=
    TopologyByExample.GeneralizedOrderedSpace.first_of_ccc h2
-- go-space-locally-path-connected-implies-locally-simply-connected: Locally path connected GO-spaces are locally simply connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] [LocallyPathConnectedSpace X] :
    TopologyByExample.LocalHomotopy.LocalSimple (X) :=
    TopologyByExample.LocalHomotopy.localSimple_of_go
-- greedy-running-average: Running averages of greedy zero-one sequences
noncomputable example := @TopologyByExample.GreedyAverage.tendsto_div
assert_standard_axioms TopologyByExample.GreedyAverage.tendsto_div
-- has-cofinite-topology-countable-pi-character-implies-countable: Local π-bases in cofinite spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] [TopologyByExample.CountablePiCharacter X] :
    Countable X :=
    TopologyByExample.HasCofiniteTopology.countable_of_pi
-- has-cofinite-topology-homeomorphism-fixed-point-property-implies-strongly-choquet: A space that has the cofinite topology and has the homeomorphism fixed-point property is strongly Choquet
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] [TopologyByExample.HomeomorphismFixedPointProperty X] :
    TopologyByExample.StronglyChoquetSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T720 _ _ inferInstance inferInstance hn)
-- has-cofinite-topology-implies-trivial-first-homology: Spaces with the cofinite topology have trivial first homology
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] :
    TopologyByExample.TrivialFirstHomologySpace X :=
    TopologyByExample.HasCofiniteTopology.trivialFirstHomology
-- has-cofinite-topology-implies-w-space: Cofinite spaces are $W$-spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] :
    TopologyByExample.WSpace X :=
    TopologyByExample.WSpace.cofinite
-- has-cofinite-topology-not-countable-implies-strongly-choquet: Uncountable cofinite spaces are strongly Choquet
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] (h2 : ¬(Countable X)) :
    TopologyByExample.StronglyChoquetSpace X :=
    @TopologyByExample.StronglyChoquetSpace.cofinite X _ ⟨h2⟩ inferInstance
-- has-cofinite-topology-not-finite-implies-not-closed-retracts: A nonclosed retract of an infinite cofinite space
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] (h2 : ¬(Finite X)) :
    ¬(TopologyByExample.ClosedRetracts X) :=
    TopologyByExample.HasCofiniteTopology.not_closed_retracts h2
-- has-cofinite-topology-ultraparacompact-implies-c-space: A space that has the cofinite topology and is ultraparacompact is a $C$-space
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.CSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T314 _ _ hn inferInstance inferInstance)
-- has-cut-point-pseudometrizable-implies-not-f-space: A space that has a cut point and is pseudometrizable is not an F-space
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCutPoint X] [TopologicalSpace.PseudoMetrizableSpace X] :
    ¬(TopologyByExample.FSpace X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T223 _ _ hn inferInstance inferInstance)
-- has-dispersion-point-at-least-three-points-implies-has-cut-point: Dispersion points in spaces of at least three points are cut points
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : 3 ≤ Cardinal.mk X) :
    TopologyByExample.HasCutPoint X :=
    TopologyByExample.HasDispersionPoint.hasCutPoint h2
-- has-dispersion-point-implies-well-filtered: Every space with a dispersion point is well-filtered
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.hasDispersionPoint_wellFilteredSpace
-- has-dispersion-point-k-omega-3-space-implies-cardinality-at-most-2-to-c: A space that has a dispersion point and is a $k_{\omega,3}$-space has cardinality at most $2^{\mathfrak{c}}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T107 _ _ hn inferInstance h2)
-- has-dispersion-point-k-omega-3-space-implies-not-contains-beta-nat: A space that has a dispersion point and is a $k_{\omega,3}$-space does not contain a copy of $\beta\mathbb{N}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    ¬(TopologyByExample.ContainsBetaNat X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T070 _ _ hn inferInstance h2)
-- has-dispersion-point-strongly-2-homogeneous-implies-lc-one: A space that has a dispersion point and is strongly 2-homogeneous is $LC^1$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] [TopologyByExample.StronglyTwoHomogeneousSpace X] :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T744 _ _ inferInstance hn inferInstance)
-- has-focal-point-implies-markov-rothberger: Spaces with a focal point are Markov Rothberger
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasFocalPoint X] :
    TopologyByExample.CoverGames.Wins .point .one .current X :=
    TopologyByExample.HasFocalPoint.markovRothberger
-- has-focal-point-implies-ultraconnected: Every space with a focal point is ultraconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasFocalPoint X] :
    TopologyByExample.UltraconnectedSpace X :=
    TopologyByExample.HasFocalPoint.ultraconnected
-- has-generic-point-implies-h-space: An H-space structure from a generic point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] :
    TopologyByExample.AdmitsHSpaceStructure X :=
    TopologyByExample.HasGenericPoint.hSpace
-- has-generic-point-not-has-focal-point-implies-not-subparacompact: A generic point in a subparacompact space forces a focal point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] (h2 : ¬(TopologyByExample.HasFocalPoint X)) :
    ¬(TopologyByExample.SubparacompactSpace X) :=
    TopologyByExample.Refinements.not_subpara_of_generic_no_focal h2
-- has-generic-point-sigma-locally-finite-base-implies-k-lindelof: A space that has a generic point and has a σ-locally finite base is k-Lindelöf
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    TopologyByExample.CoverGames.CountableSubcover .compact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T178 _ _ inferInstance hn inferInstance)
-- has-isolated-point-uniquely-homogeneous-implies-strategically-k-menger: A space that has an isolated point and is uniquely homogeneous is strategically k-Menger
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasIsolatedPoint X] [TopologyByExample.UniquelyHomogeneousSpace X] :
    TopologyByExample.CoverGames.Wins .compact .fin .history X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T547 _ _ inferInstance hn inferInstance)
-- hausdorff-path-connected-implies-arc-connected: Hausdorff path connected spaces are arc connected
example (X : Type u) [TopologicalSpace X] [T2Space X] [TopologyByExample.PathPreconnectedSpace X] :
    TopologyByExample.InjectivelyPathConnectedSpace X :=
    TopologyByExample.injectivelyPathConnectedSpace_of_t2_pathPreconnected
-- hereditarily-connected-compact-sober-cardinality-less-than-c-implies-spectral: Small compact sober hereditarily connected spaces are spectral
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] [CompactSpace X] [TopologyByExample.SoberSpace X] (h4 : Cardinal.mk X < Cardinal.continuum) :
    SpectralSpace X :=
    TopologyByExample.HereditarilyConnectedSpace.spectral_of_small h4
-- hereditarily-connected-fully-t4-implies-compact: Hereditarily connected and fully T₄ implies compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] [TopologyByExample.FullyT4Space X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_hereditarilyConnectedSpace_of_fullyT4Space
-- hereditarily-connected-implies-hereditarily-collectionwise-normal: Hereditarily connected spaces are hereditarily collectionwise normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    TopologyByExample.HereditarilyCollectionwiseNormalSpace X :=
    TopologyByExample.SatV3.hereditarilyCollectionwiseNormalSpace_of_hereditarilyConnected
-- hereditarily-connected-locally-finite-implies-countable: Locally finite hereditarily connected spaces are countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] [TopologyByExample.LocallyFiniteSpace X] :
    Countable X :=
    TopologyByExample.HereditarilyConnectedSpace.countable_of_locallyFinite
-- hereditarily-connected-not-separable-implies-strongly-choquet: Nonseparable hereditarily connected spaces are strongly Choquet
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] (h2 : ¬(TopologicalSpace.SeparableSpace X)) :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.StronglyChoquetSpace.chain h2
-- hereditarily-lindelof-p-space-implies-locally-connected: Hereditarily Lindelöf, P-space implies Locally connected
example (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [TopologyByExample.PSpace X] :
    LocallyConnectedSpace X :=
    TopologyByExample.locallyConnectedSpace_of_hereditarilyLindelof_pSpace
-- hereditarily-lindelof-regular-implies-hereditarily-paracompact: Regular hereditarily Lindelöf spaces are hereditarily paracompact
example (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [RegularSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact
-- hereditarily-lindelof-tychonoff-space-implies-hereditarily-realcompact: Hereditarily Lindelöf Tychonoff spaces are hereditarily realcompact
example (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] (h2 : CompletelyRegularSpace X ∧ T2Space X) :
    TopologyByExample.HereditarilyRealcompactSpace X :=
    TopologyByExample.hereditarilyRealcompact_of_lindelof h2
-- hereditary-monotone-inverse-limits: Hereditary decomposability in inverse limits
noncomputable example := @TopologyByExample.SequentialInverseLimit.hereditarilyDecomposableSpace
assert_standard_axioms TopologyByExample.SequentialInverseLimit.hereditarilyDecomposableSpace
-- hofmann-mislove-theorem: Hofmann–Mislove theorem
noncomputable example := @TopologyByExample.hofmannMisloveEquiv_subset_iff
assert_standard_axioms TopologyByExample.hofmannMisloveEquiv_subset_iff
-- homogeneous-abelian-homeo-implies-uniquely-homogeneous: Homogeneous spaces with an abelian homeomorphism group are uniquely homogeneous
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] :
    TopologyByExample.UniquelyHomogeneousSpace X :=
    TopologyByExample.HomeoGroups.homogeneous_abelian_uniquelyHomogeneous
-- homogeneous-abelian-homeomorphism-group-implies-uniquely-homogeneous: Every homogeneous space with an abelian homeomorphism group is uniquely homogeneous
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] :
    TopologyByExample.UniquelyHomogeneousSpace X :=
    TopologyByExample.SampleTrivialResolutions.uniquelyHomogeneous_of_homogeneous_abelianHomeo
-- homogeneous-has-cut-point-implies-cut-point-space: A homogeneous space with a cut point is a cut-point space
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.HasCutPoint X] :
    TopologyByExample.CutPointSpace X :=
    TopologyByExample.HasCutPoint.cutPointSpace
-- homogeneous-hfpp-implies-t0: Homogeneous spaces with the homeomorphism fixed-point property are T₀
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.HomeomorphismFixedPointProperty X] :
    T0Space X :=
    TopologyByExample.HomeoGroups.t0_of_homogeneous_hfpp
-- homogeneous-implies-finitely-many-orbits: Homogeneous spaces have finitely many homeomorphism orbits
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    TopologyByExample.HomeoGroups.homogeneous_finitelyManyOrbits
-- homogeneous-implies-open-orbits: Homogeneous spaces have open homeomorphism orbits
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] :
    TopologyByExample.OpenOrbitsSpace X :=
    TopologyByExample.HomeoGroups.homogeneous_openOrbits
-- homogeneous-noetherian-implies-extremally-disconnected: Homogeneous Noetherian spaces are extremally disconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologicalSpace.NoetherianSpace X] :
    ExtremallyDisconnected X :=
    TopologyByExample.homogeneous_noetherian_extremallyDisconnected
-- homogeneous-sigma-compact-t2-baire-implies-locally-compact: Homogeneous σ-compact Hausdorff Baire spaces are locally compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [SigmaCompactSpace X] [T2Space X] [BaireSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.PolishSpaces.homogeneous_sigmaCompact_t2_baire_locallyCompact
-- homology-injection-by-compact-subsets: Testing injectivity on homology by maps on compact subsets
noncomputable example := @TopologyByExample.CompactReturns.injective
assert_standard_axioms TopologyByExample.CompactReturns.injective
-- hyperconnected-finite-dimensional-implies-countable-extent: Finite-dimensional hyperconnected spaces have countable extent
example (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.FiniteDimensionalSpace X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.countableExtent_of_preirreducible_finiteDimensional
-- hyperconnected-has-countable-dispersion-set-implies-separable: Hyperconnected spaces with a countable dispersion set are separable
example (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.HasCountableDispersionSet X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.separable_of_preirreducible_hasCountableDispersionSet ‹_›
-- hyperconnected-implies-countable-chain-condition: Hyperconnected spaces satisfy the countable chain condition
example (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_preirreducibleSpace
-- hyperconnected-isolated-point-implies-contractible: Hyperconnected spaces with an isolated point are contractible
example (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.HasIsolatedPoint X] :
    ContractibleSpace X :=
    TopologyByExample.SpecializationContractions.hyperconnected_isolated_contractible
-- indecomposable-subcontinua-nowhere-dense: Proper subcontinua of indecomposable continua are nowhere dense
noncomputable example := @TopologyByExample.IndecomposableSpace.isNowhereDense
assert_standard_axioms TopologyByExample.IndecomposableSpace.isNowhereDense
-- indiscrete-connected: Indiscrete spaces are connected
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    PreconnectedSpace X :=
    TopologyByExample.IndiscreteTopology.preconnectedSpace
-- indiscrete-implies-path-connected: Indiscrete spaces are path connected
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    TopologyByExample.PathPreconnectedSpace X :=
    inferInstance
-- indiscrete-locally-arc-connected-implies-arc-connected: Indiscrete locally arc-connected spaces are arc connected
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] :
    TopologyByExample.InjectivelyPathConnectedSpace X :=
    TopologyByExample.injectivelyPathConnectedSpace_of_indiscrete_of_locallyInjectivelyPathConnectedSpace
-- indiscrete-loop-blowup-compact: Indiscrete loop blow-ups and compactness
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (CompactSpace X) → (CompactSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (CompactSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (CompactSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.compactSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.compactSpace_iff.mp h⟩
-- indiscrete-loop-blowup-not-locally-arc-connected: Indiscrete loop blow-ups are not locally arc connected
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → False) :=
    fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.not_locallyInjectivelyPathConnectedSpace h
-- indiscrete-loop-blowup-not-strongly-connected: Indiscrete loop blow-ups are not strongly connected
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → False) :=
    fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.not_stronglyConnectedSpace h
-- indiscrete-loop-blowup-not-t0: Indiscrete loop blow-ups are not T₀
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (T0Space (TopologyByExample.IndiscreteLoopBlowUp X)) → False) :=
    fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.not_t0Space h
-- indiscrete-loop-blowup-perfectly-normal: Indiscrete loop blow-ups and perfectly normal
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (PerfectlyNormalSpace X) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (PerfectlyNormalSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.perfectlyNormalSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.perfectlyNormalSpace_iff.mp h⟩
-- indiscrete-nonempty-implies-admits-topological-group-structure: Every nonempty indiscrete space admits a topological group structure
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [Nonempty X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.indiscrete_nonempty_admitsTopologicalGroupStructure
-- indiscrete-not-cardinality-less-than-c-implies-locally-arc-connected: Indiscrete spaces of size at least continuum are locally arc connected
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] (h2 : ¬(Cardinal.mk X < Cardinal.continuum)) :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X :=
    TopologyByExample.locallyArcConnectedSpace_of_large_indiscrete h2
-- indiscrete-not-t0: An indiscrete space with two points is not T₀
noncomputable example := @TopologyByExample.IndiscreteTopology.not_t0Space
assert_standard_axioms TopologyByExample.IndiscreteTopology.not_t0Space
-- indiscrete-perfectly-normal: Indiscrete spaces are perfectly normal
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.IndiscreteTopology.perfectlyNormalSpace
-- indiscrete-tail-blowup-connected: Indiscrete tail blow-ups and connected
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (PreconnectedSpace X) → (PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp X)) → (PreconnectedSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.preconnectedSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.preconnectedSpace_iff.mp h⟩
-- indiscrete-tail-blowup-countably-compact: Indiscrete tail blow-ups and countable compactness
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (CountablyCompactSpace X) → (CountablyCompactSpace (TopologyByExample.IndiscreteTailBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (CountablyCompactSpace (TopologyByExample.IndiscreteTailBlowUp X)) → (CountablyCompactSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.countablyCompactSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.countablyCompactSpace_iff.mp h⟩
-- indiscrete-tail-blowup-lindelof: Indiscrete tail blow-ups and the Lindelöf property
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (LindelofSpace X) → (LindelofSpace (TopologyByExample.IndiscreteTailBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (LindelofSpace (TopologyByExample.IndiscreteTailBlowUp X)) → (LindelofSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.lindelofSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.lindelofSpace_iff.mp h⟩
-- indiscrete-tail-blowup-locally-connected: Indiscrete tail blow-ups and locally connected
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (LocallyConnectedSpace X) → (LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp X)) → (LocallyConnectedSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.locallyConnectedSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.locallyConnectedSpace_iff.mp h⟩
-- indiscrete-tail-blowup-normal: Indiscrete tail blow-ups and normal
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (NormalSpace X) → (NormalSpace (TopologyByExample.IndiscreteTailBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (NormalSpace (TopologyByExample.IndiscreteTailBlowUp X)) → (NormalSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.normalSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.normalSpace_iff.mp h⟩
-- indiscrete-tail-blowup-not-strongly-connected: Indiscrete tail blow-ups are not strongly connected
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp X)) → False) :=
    fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.not_stronglyConnectedSpace h
-- indiscrete-tail-blowup-not-t0: Indiscrete tail blow-ups are not T₀
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (T0Space (TopologyByExample.IndiscreteTailBlowUp X)) → False) :=
    fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.not_t0Space h
-- indiscrete-tail-blowup-not-zero-dimensional: Indiscrete tail blow-ups are not zero-dimensional
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp X)) → False) :=
    fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.not_zeroDimensionalSpace h
-- indiscrete-tail-blowup-separable: Indiscrete tail blow-ups and separability
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologicalSpace.SeparableSpace X) → (TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteTailBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteTailBlowUp X)) → (TopologicalSpace.SeparableSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.separableSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.separableSpace_iff.mp h⟩
-- infinite-compatible-binary-specifications: Infinitely many bounded finite binary specifications have a common extension
noncomputable example := @TopologyByExample.BingExampleG.compatible_of_bounded
assert_standard_axioms TopologyByExample.BingExampleG.compatible_of_bounded
-- infinite-maximal-almost-disjoint-family: There exists an infinite maximal almost-disjoint family
noncomputable example := @TopologyByExample.exists_infinite_maximalAlmostDisjointFamily
assert_standard_axioms TopologyByExample.exists_infinite_maximalAlmostDisjointFamily
-- infinite-toronto-finitely-many-open-sets-implies-indiscrete: Infinite Toronto spaces with finitely many open sets are indiscrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.TorontoSpace X] (h2 : ¬(Finite X)) (h3 : Finite (TopologicalSpace.Opens X)) :
    IndiscreteTopology X :=
    by have : Infinite X := not_finite_iff_infinite.mp h2; exact TopologyByExample.TorontoSpace.indiscrete_of_finiteOpens h3
-- interval-fan-local-edge: Local behaviour of maps to an interval fan
noncomputable example := @TopologyByExample.IntervalFan.local_edge
assert_standard_axioms TopologyByExample.IntervalFan.local_edge
-- interval-fan-nullhomotopic: Contracting maps into an interval fan
noncomputable example := @TopologyByExample.IntervalFan.nullhomotopic
assert_standard_axioms TopologyByExample.IntervalFan.nullhomotopic
-- jones-lemma-completely-normal-separable: In a separable completely normal space every discrete subspace has at most continuum many subsets
noncomputable example := @TopologyByExample.two_pow_mk_le_continuum_of_completelyNormalSpace
assert_standard_axioms TopologyByExample.two_pow_mk_le_continuum_of_completelyNormalSpace
-- jones-lemma-implies-not-countably-paracompact: A separable space with a closed discrete subset of cardinality $\mathfrak{c}$ is not countably paracompact
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] (h2 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :
    ¬(TopologyByExample.CountablyParacompactSpace X) :=
    TopologyByExample.not_countablyParacompactSpace_of_exists_closed_discrete_continuum_le h2
-- jones-lemma-implies-not-normal: A separable space with a closed discrete subset of cardinality $\mathfrak{c}$ is not normal
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] (h2 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :
    ¬(NormalSpace X) :=
    TopologyByExample.not_normalSpace_of_exists_closed_discrete_continuum_le h2
-- k-lindelof-implies-omega-lindelof: $k$-Lindelöf spaces are $\omega$-Lindelöf
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.CountableSubcover .compact X) :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    TopologyByExample.CoverGames.omegaLindelof_of_k h1
-- k-menger-implies-omega-menger: A space that is k-Menger is ω-Menger
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .sequence X) :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k14_1 _ _ h1 hn)
-- k-menger-metrizable-implies-hemicompact: A space that is k-Menger and metrizable is hemicompact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .sequence X) [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.CompactTests.Hemicompact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T018 _ _ hn h1 inferInstance)
-- k-menger-tychonoff-space-implies-normal: A space that is k-Menger and Tychonoff is normal
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .sequence X) (h2 : CompletelyRegularSpace X ∧ T2Space X) :
    NormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T644 _ _ h1 hn h2)
-- k-menger-zero-dimensional-implies-normal: A space that is k-Menger and zero-dimensional is normal
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .sequence X) [ZeroDimensionalSpace X] :
    NormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T423 _ _ h1 hn inferInstance)
-- k-omega-1-space-implies-sigma-compact: $k_{\omega,1}$-spaces are $\sigma$-compact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) :
    SigmaCompactSpace X :=
    TopologyByExample.SatV3.sigmaCompactSpace_of_kOmega h1
-- k-omega-1-space-k1-hausdorff-implies-quasi-sober: A space that is a $k_{\omega,1}$-space and $k_1$-Hausdorff is quasi-sober
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.CompactTests.KOneHausdorff X] :
    QuasiSober X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T204 _ _ h1 inferInstance hn)
-- k-omega-1-space-regular-implies-pseudonormal: A space that is a $k_{\omega,1}$-space and regular is pseudonormal
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [RegularSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T260 _ _ h1 hn inferInstance)
-- k-omega-1-space-sigma-locally-finite-base-implies-countable-pi-weight: A space that is a $k_{\omega,1}$-space and has a σ-locally finite base has countable $\pi$-weight
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.SigmaLocallyFiniteBase X] :
    TopologyByExample.CountablePiWeight X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T417 _ _ hn h1 inferInstance)
-- k-omega-1-space-t1-implies-hemicompact: $T_1$ $k_{\omega,1}$-spaces are hemicompact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [T1Space X] :
    TopologyByExample.CompactTests.Hemicompact X :=
    TopologyByExample.CompactTests.omega_hemi h1
-- k-omega-1-space-zero-dimensional-implies-strongly-paracompact: A space that is a $k_{\omega,1}$-space and zero-dimensional is strongly paracompact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [ZeroDimensionalSpace X] :
    TopologyByExample.StronglyParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T645 _ _ h1 hn inferInstance)
-- k-omega-3-space-implies-k-omega-1-space: Every $k_{\omega,3}$-space is a $k_{\omega,1}$-space
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.CompactTests.KOmega false X :=
    TopologyByExample.CompactTests.omega_weaken h1
-- k-omega-3-space-implies-k1-hausdorff: Every $k_{\omega,3}$-space is $k_1$-Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.CompactTests.KOneHausdorff X :=
    TopologyByExample.CompactTests.omega_k1h h1
-- k-omega-3-space-implies-normal-hausdorff: A space that is a $k_{\omega,3}$-space is normal Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) :
    NormalSpace X ∧ T2Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f20_1 _ _ h1 hn)
-- k-omega-3-space-locally-path-connected-implies-locally-embedded-arc-connected: A space that is a $k_{\omega,3}$-space and locally path connected is locally connected by embedded arcs
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [LocallyPathConnectedSpace X] :
    TopologyByExample.LocallyArcConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T263 _ _ h1 hn inferInstance)
-- k-omega-3-space-markov-rothberger-implies-countable: A space that is a $k_{\omega,3}$-space and Markov Rothberger is countable
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    Countable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T698 _ _ hn h1 h2)
-- k-omega-3-space-noetherian-implies-locally-simply-connected: A space that is a $k_{\omega,3}$-space and Noetherian is locally simply connected
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.LocalHomotopy.LocalSimple (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T738 _ _ h1 hn inferInstance)
-- k-omega-3-space-rothberger-implies-totally-path-disconnected: A space that is a $k_{\omega,3}$-space and Rothberger is totally path disconnected
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) (h2 : TopologyByExample.CoverGames.Wins .point .one .sequence X) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T667 _ _ h1 h2 hn)
-- k-omega-3-space-separable-implies-cardinality-at-most-2-to-c: A space that is a $k_{\omega,3}$-space and separable has cardinality at most $2^{\mathfrak{c}}$
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [TopologicalSpace.SeparableSpace X] :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T240 _ _ hn h1 inferInstance)
-- k-rothberger-moore-space-implies-locally-compact: A space that is k-Rothberger and a Moore space is locally compact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .sequence X) [TopologyByExample.Develop.Moore X] :
    LocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T345 _ _ h1 hn inferInstance)
-- k-rothberger-zero-dimensional-implies-metacompact: A space that is k-Rothberger and zero-dimensional is metacompact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .sequence X) [ZeroDimensionalSpace X] :
    TopologyByExample.MetacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T624 _ _ h1 hn inferInstance)
-- k1-hausdorff-implies-k2-hausdorff: $k_1$-Hausdorff spaces are $k_2$-Hausdorff
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.CompactTests.KTwoHausdorff X :=
    TopologyByExample.CompactTests.k1h_k2h
-- k1-hausdorff-weakly-locally-compact-implies-locally-hausdorff: A space that is $k_1$-Hausdorff and weakly locally compact is locally Hausdorff
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.KOneHausdorff X] [WeaklyLocallyCompactSpace X] :
    TopologyByExample.LocallyHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f17_1 _ _ inferInstance inferInstance hn)
-- k1-space-k1-hausdorff-implies-k3-space: Every $k_1$-Hausdorff $k_1$-space is a $k_3$-space
example (X : Type u) [TopologicalSpace X] [CompactlyCoherentSpace X] [TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.CompactTests.KThree X :=
    TopologyByExample.CompactTests.one_three
-- k2-hausdorff-compact-open-basis-one-point-removed-hausdorff: A $k_2$-Hausdorff space with a basis of compact open sets and one point removed Hausdorff is Hausdorff
noncomputable example := @TopologyByExample.SatP.t2_of_kTwoHausdorff_prespectral
assert_standard_axioms TopologyByExample.SatP.t2_of_kTwoHausdorff_prespectral
-- k2-hausdorff-implies-unique-sequential-limits: $k_2$-Hausdorff spaces have unique sequential limits
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.KTwoHausdorff X] :
    TopologyByExample.UniqueSequentialLimitsSpace X :=
    TopologyByExample.CompactTests.k2h_us
-- k2-space-implies-k1-space: Every $k_2$-space is a $k_1$-space
example (X : Type u) [TopologicalSpace X] [CompactlyGeneratedSpace X] :
    CompactlyCoherentSpace X :=
    TopologyByExample.CompactTests.two_one
-- k2-space-kc-square-implies-closed-retracts: A space that is compactly generated and has a KC square has closed retracts
example (X : Type u) [TopologicalSpace X] [CompactlyGeneratedSpace X] [TopologyByExample.KCSquare X] :
    TopologyByExample.ClosedRetracts X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T050 _ _ hn inferInstance inferInstance)
-- k3-weak-hausdorff-implies-kc: Weak Hausdorff $k_3$-spaces are KC
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.KThree X] [TopologyByExample.WeakHausdorffSpace X] :
    TopologyByExample.KCSpace X :=
    TopologyByExample.kc_of_three_weak
-- katetov-theorem: Katětov's theorem on completely normal products
noncomputable example := @TopologyByExample.isGδ_of_completelyNormalSpace_prod
assert_standard_axioms TopologyByExample.isGδ_of_completelyNormalSpace_prod
-- kc-implies-coherent: KC spaces are coherent
example (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.CoherentSpace X :=
    TopologyByExample.coherentSpace_of_kcSpace
-- kc-space-hereditarily-lindelof-implies-strongly-kc: Hereditarily Lindelöf KC spaces are strongly KC
example (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSpace X] [HereditarilyLindelofSpace X] :
    TopologyByExample.StronglyKCSpace X :=
    TopologyByExample.stronglyKC_of_kc_hereditarilyLindelof
-- kc-square-locally-n-euclidean-half-space-implies-semiregular: A space that has a KC square and is locally an $n$-dimensional Euclidean half-space is semiregular
example (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSquare X] (h2 : TopologyByExample.LocalModels.Fixed true X) :
    TopologyByExample.SemiregularSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T182 _ _ inferInstance h2 hn)
-- kc-square-weakly-first-countable-implies-k3-space: A space that has a KC square and is weakly first countable is a $k_3$-space
example (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSquare X] [TopologyByExample.RadialMore.Weak X] :
    TopologyByExample.CompactTests.KThree X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T414 _ _ hn inferInstance inferInstance)
-- kolmogorov-quotient-homotopy-equivalence: A space is homotopy equivalent to its Kolmogorov quotient
noncomputable example := @TopologyByExample.LocalHomotopy.separationEquiv
assert_standard_axioms TopologyByExample.LocalHomotopy.separationEquiv
-- lc-noncompact-zero-dim-2nd-t1-no-iso-implies-cdh: Locally compact non-compact crowded zero-dimensional second-countable T1 spaces are CDH
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] (h2 : ¬(CompactSpace X)) [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h6 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    TopologyByExample.PolishSpaces.locallyCompact_not_compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_countableDenseHomogeneous h2 h6
-- lc-separable-compression-implies-locally-arc-connected: A space that is $LC$ and has a separable metrizable compression is locally arc connected
example (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [TopologyByExample.SeparableCompression X] :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T320 _ _ h1 hn inferInstance)
-- lc-totally-path-disconnected-implies-locally-metrizable: A space that is $LC$ and totally path disconnected is locally metrizable
example (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.LocallyMetrizableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T312 _ _ h1 hn inferInstance)
-- lc-totally-path-disconnected-implies-shrinking: A space that is $LC$ and totally path disconnected is shrinking
example (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.ShrinkingSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T581 _ _ h1 hn inferInstance)
-- lc-totally-path-disconnected-implies-sigma-locally-finite-k-network: A space that is $LC$ and totally path disconnected has a σ-locally finite $k$-network
example (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.SigmaLocallyFiniteKNetwork X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T295 _ _ h1 hn inferInstance)
-- lc-zero-dimensional-implies-locally-pseudometrizable: A space that is $LC$ and zero-dimensional is locally pseudometrizable
example (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.LocallyPseudoMetrizableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T296 _ _ h1 hn inferInstance)
-- lc-zero-dimensional-implies-proximal: A space that is $LC$ and zero-dimensional is proximal
example (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.ProximalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T321 _ _ h1 hn inferInstance)
-- lc-zero-dimensional-implies-shrinking: A space that is $LC$ and zero-dimensional is shrinking
example (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.ShrinkingSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T422 _ _ h1 hn inferInstance)
-- lexicographic-sum-conditionally-complete: Least upper bounds in a lexicographic sum
noncomputable example := @TopologyByExample.SumLex.exists_isLUB
assert_standard_axioms TopologyByExample.SumLex.exists_isLUB
-- lexicographic-sum-countable-dense: Countable order-dense sets in a lexicographic sum
noncomputable example := @TopologyByExample.SumLex.exists_countable_dense
assert_standard_axioms TopologyByExample.SumLex.exists_countable_dense
-- lindelof-character-cardinality: Cardinality bounded by Lindelöf degree and character
noncomputable example := @TopologyByExample.CardinalFunctions.cardinal_le_two_power_lindelofDegree_mul_character
assert_standard_axioms TopologyByExample.CardinalFunctions.cardinal_le_two_power_lindelofDegree_mul_character
-- lindelof-locally-relatively-compact-implies-strongly-paracompact: Locally relatively compact Lindelöf spaces are strongly paracompact
example (X : Type u) [TopologicalSpace X] [LindelofSpace X] [TopologyByExample.LocallyRelativelyCompactSpace X] :
    TopologyByExample.StronglyParacompactSpace X :=
    TopologyByExample.SatJ.stronglyParacompact_of_lindelof_lrc
-- lindelof-metrizable-implies-separable: Lindelöf metrizable spaces are separable
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [LindelofSpace X] :
    TopologicalSpace.SeparableSpace X :=
    inferInstance
-- linearly-orderable-extremally-disconnected-implies-discrete: Extremally disconnected linearly orderable spaces are discrete
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [ExtremallyDisconnected X] :
    DiscreteTopology X :=
    by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact TopologyByExample.discreteTopology_of_extremallyDisconnected_orderTopology
-- linearly-orderable-gdelta-diagonal-implies-metrizable: Ordered spaces with a $G_\delta$ diagonal are metrizable
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (h2 : IsGδ (Set.diagonal X)) :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.LocallyOrderableSpace.metricDiagonal h1 h2
-- linearly-orderable-implies-aspherical: Every linearly orderable space is aspherical
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.AsphericalSpace X :=
    TopologyByExample.linearlyOrderable_aspherical h1
-- linearly-orderable-implies-countably-paracompact: Linearly orderable spaces are countably paracompact
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.CountablyParacompactSpace X :=
    by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact TopologyByExample.OrderTopology.countablyParacompactSpace
-- linearly-orderable-implies-radial: Linearly orderable spaces are radial
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.CompactHausdorff.linearlyOrderable_radial h1
-- linearly-orderable-path-connected-implies-locally-path-connected: Path connected linearly orderable spaces are locally path connected
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [TopologyByExample.PathPreconnectedSpace X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.locallyPathConnectedSpace_of_exists_linearOrder h1
-- linearly-orderable-separable-implies-hereditarily-separable: Separable linearly orderable spaces are hereditarily separable
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [TopologicalSpace.SeparableSpace X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.CompactHausdorff.linearlyOrderable_separable_hereditarilySeparable h1
-- local-character-bases: Local character and open neighbourhood bases
noncomputable example := @TopologyByExample.CardinalFunctions.exists_open_localBase_cardinal_eq
assert_standard_axioms TopologyByExample.CardinalFunctions.exists_open_localBase_cardinal_eq
-- locally-arc-connected-linearly-orderable-implies-first-countable: Locally arc connected linearly orderable spaces are first countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    FirstCountableTopology X :=
    by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.firstCountableTopology_of_locallyInjectivelyPathConnected_orderTopology
-- locally-arc-connected-scattered-implies-discrete: Locally arc-connected scattered spaces are discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] [TopologyByExample.ScatteredSpace X] :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_locallyInjectivelyPathConnectedSpace_of_scatteredSpace
-- locally-compact-compression-first-countable: First countability from a locally compact compression
noncomputable example := @TopologyByExample.firstCountable_of_weaklyLocallyCompact_compression
assert_standard_axioms TopologyByExample.firstCountable_of_weaklyLocallyCompact_compression
-- locally-connected-totally-disconnected-implies-discrete: Locally connected, totally disconnected spaces are discrete
example (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [TotallyDisconnectedSpace X] :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_locallyConnectedSpace
-- locally-connected-zero-dimensional-implies-alexandrov: Locally connected, zero-dimensional spaces are Alexandrov
example (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.alexandrovDiscrete_of_locallyConnectedSpace
-- locally-connected-zero-dimensional-implies-paracompact: Locally connected zero-dimensional spaces are paracompact
example (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_locallyConnectedSpace_of_zeroDimensionalSpace
-- locally-connected-zero-dimensional-implies-perfectly-normal: Locally connected zero-dimensional spaces are perfectly normal
example (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.perfectlyNormalSpace_of_locallyConnected_zeroDimensional
-- locally-countable-countable-spread-implies-cardinality-at-most-c: Locally countable spaces of countable spread have at most 𝔠 points
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSpread X] [TopologyByExample.LocallyCountableSpace X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.SatN.mk_le_continuum_of_countableSpread
-- locally-countable-lindelof-implies-countable: Locally countable Lindelöf spaces are countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyCountableSpace X] [LindelofSpace X] :
    Countable X :=
    TopologyByExample.LocallyCountableSpace.countable
-- locally-countable-t1-implies-totally-path-disconnected: Paths in locally countable T₁ spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyCountableSpace X] [T1Space X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.no_paths_locally_countable
-- locally-embedded-arc-connected-ultraparacompact-implies-alpha-2: A space that is locally connected by embedded arcs and ultraparacompact is $\alpha_{2}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyArcConnectedSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.Alpha.Space .two X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T357 _ _ hn inferInstance inferInstance)
-- locally-embedded-arc-connected-ultraparacompact-implies-weakly-first-countable: A space that is locally connected by embedded arcs and ultraparacompact is weakly first countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyArcConnectedSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.RadialMore.Weak X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T573 _ _ inferInstance inferInstance hn)
-- locally-euclidean-half-space-connected-implies-locally-n-euclidean-half-space: Connected spaces with half-space charts have a common dimension
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable true X) [PreconnectedSpace X] :
    TopologyByExample.LocalModels.Fixed true X :=
    TopologyByExample.LocalModels.fixedConnectedBoundary h1
-- locally-euclidean-half-space-homogeneous-implies-locally-n-euclidean: A homogeneous space needs only one chart dimension
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable true X) [TopologyByExample.HomogeneousSpace X] :
    TopologyByExample.LocalModels.Fixed false X :=
    TopologyByExample.LocalModels.Variable.fixed_of_homogeneous h1
-- locally-euclidean-half-space-implies-locally-compact: Half-space charts give compact neighbourhood bases
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable true X) :
    LocallyCompactSpace X :=
    TopologyByExample.LocalModels.Variable.locally_compact h1
-- locally-euclidean-half-space-ultraparacompact-implies-totally-disconnected: A space that is locally a Euclidean half-space and ultraparacompact is totally disconnected
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable true X) [TopologyByExample.UltraparacompactSpace X] :
    TotallyDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T515 _ _ h1 hn inferInstance)
-- locally-euclidean-implies-locally-metrizable: Every space that is locally Euclidean is locally metrizable
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable false X) :
    TopologyByExample.LocallyMetrizableSpace X :=
    TopologyByExample.LocalModels.Variable.local_metric_space h1
-- locally-euclidean-polish-implies-sigma-relatively-compact: A space that is locally Euclidean and Polish is σ-relatively compact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable false X) (h2 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) :
    TopologyByExample.CoverGames.SigmaRelative X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T640 _ _ h1 h2 hn)
-- locally-euclidean-totally-disconnected-implies-coherent: A space that is locally Euclidean and totally disconnected is coherent
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable false X) [TotallyDisconnectedSpace X] :
    TopologyByExample.CoherentSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T539 _ _ hn h1 inferInstance)
-- locally-euclidean-totally-disconnected-implies-meta-lindelof: A space that is locally Euclidean and totally disconnected is meta-Lindelöf
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable false X) [TotallyDisconnectedSpace X] :
    TopologyByExample.MetaLindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T536 _ _ h1 hn inferInstance)
-- locally-finite-cut-sides: Locally finite sides in countable cut-point spaces
noncomputable example := @TopologyByExample.CutPointSpace.locally_finite_sides
assert_standard_axioms TopologyByExample.CutPointSpace.locally_finite_sides
-- locally-finite-implies-sigma-locally-finite-network: Locally finite spaces have a locally finite network
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] :
    TopologyByExample.SigmaLocallyFiniteNetwork X :=
    TopologyByExample.LocallyFiniteSpace.network
-- locally-finite-implies-strongly-choquet: Locally finite spaces are strongly Choquet
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.StronglyChoquetSpace.locally_finite
-- locally-finite-r0-implies-ultranormal: A space that is locally finite and R₀ is ultranormal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] [R0Space X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T528 _ _ inferInstance inferInstance hn)
-- locally-half-line-implies-locally-path-connected: Spaces locally modelled on the half-line are locally path connected
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) :
    LocallyPathConnectedSpace X :=
    TopologyByExample.LocalModels.half_path h1
-- locally-half-line-implies-not-has-isolated-point: Half-line charts exclude isolated points
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) :
    ¬(TopologyByExample.HasIsolatedPoint X) :=
    TopologyByExample.LocalModels.charts_no_isolated h1
-- locally-hausdorff-k2-space-implies-k3-space: Locally Hausdorff $k_2$-spaces are $k_3$-spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyHausdorffSpace X] [CompactlyGeneratedSpace X] :
    TopologyByExample.CompactTests.KThree X :=
    TopologyByExample.CompactTests.locallyHausdorff_two_three
-- locally-hausdorff-locally-compact-implies-k3-space: Locally Hausdorff locally compact spaces are $k_3$-spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyHausdorffSpace X] [LocallyCompactSpace X] :
    TopologyByExample.CompactTests.KThree X :=
    TopologyByExample.CompactTests.locallyHausdorff_three
-- locally-metrizable-implies-locally-pseudometrizable: Locally metrizable spaces are locally pseudometrizable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyMetrizableSpace X] :
    TopologyByExample.LocallyPseudoMetrizableSpace X :=
    TopologyByExample.LocallyPseudoMetrizableSpace.of_locallyMetrizable
-- locally-metrizable-omega-rothberger-implies-van-douwen-d-space: A space that is locally metrizable and ω-Rothberger is a D-space in the sense of van Douwen
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyMetrizableSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.VanDouwenDSpace (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T477 _ _ inferInstance h2 hn)
-- locally-n-euclidean-half-space-implies-locally-euclidean-half-space: A space that is locally an n-dimensional Euclidean half-space is locally a Euclidean half-space
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) :
    TopologyByExample.LocalModels.Variable true X :=
    TopologyByExample.LocalModels.Fixed.variable h1
-- locally-n-euclidean-half-space-markov-rothberger-implies-t2: A space that is locally an $n$-dimensional Euclidean half-space and Markov Rothberger is Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    T2Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T693 _ _ h1 h2 hn)
-- locally-n-euclidean-half-space-not-semiregular-implies-not-strongly-2-homogeneous: A space that is locally an $n$-dimensional Euclidean half-space and not semiregular is not strongly 2-homogeneous
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) (h2 : ¬(TopologyByExample.SemiregularSpace X)) :
    ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T691 _ _ h1 h2 hn)
-- locally-n-euclidean-half-space-not-t2-implies-not-strongly-2-homogeneous: A space that is locally an $n$-dimensional Euclidean half-space and not Hausdorff is not strongly 2-homogeneous
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) (h2 : ¬(T2Space X)) :
    ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T692 _ _ h1 hn h2)
-- locally-n-euclidean-half-space-omega-rothberger-implies-k-rothberger: A space that is locally an $n$-dimensional Euclidean half-space and ω-Rothberger is k-Rothberger
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.CoverGames.Wins .compact .one .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T704 _ _ hn h1 h2)
-- locally-n-euclidean-half-space-spectral-implies-hereditarily-paracompact: A space that is locally an $n$-dimensional Euclidean half-space and spectral is hereditarily paracompact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) [SpectralSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T688 _ _ hn h1 inferInstance)
-- locally-n-euclidean-half-space-spectral-implies-metrizable: A space that is locally an $n$-dimensional Euclidean half-space and spectral is metrizable
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) [SpectralSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T687 _ _ h1 hn inferInstance)
-- locally-n-euclidean-spectral-implies-finitely-many-open-sets: A space that is locally $n$-Euclidean and spectral has finitely many open sets
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) [SpectralSpace X] :
    Finite (TopologicalSpace.Opens X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T554 _ _ hn h1 inferInstance)
-- locally-n-euclidean-strategically-rothberger-implies-b-space: A space that is locally $n$-Euclidean and strategically Rothberger is a $B$-space
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) (h2 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    TopologyByExample.BSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T163 _ _ hn h1 h2)
-- locally-n-euclidean-t2-second-countable-implies-topological-manifold: A Hausdorff second-countable space that is locally n-Euclidean is a topological manifold
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) [T2Space X] [SecondCountableTopology X] :
    TopologyByExample.LocalModels.Manifold false X :=
    TopologyByExample.LocalModels.manifold h1
-- locally-n-euclidean-totally-disconnected-implies-collectionwise-normal: A space that is locally $n$-Euclidean and totally disconnected is collectionwise normal
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) [TotallyDisconnectedSpace X] :
    TopologyByExample.CollectionwiseNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T442 _ _ hn h1 inferInstance)
-- locally-n-euclidean-totally-disconnected-implies-developable: A space that is locally $n$-Euclidean and totally disconnected is developable
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) [TotallyDisconnectedSpace X] :
    TopologyByExample.Develop.Developable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T446 _ _ hn h1 inferInstance)
-- locally-n-euclidean-ultraparacompact-implies-developable: A space that is locally $n$-Euclidean and ultraparacompact is developable
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.Develop.Developable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T601 _ _ hn h1 inferInstance)
-- locally-n-euclidean-ultraparacompact-implies-kc-space: A space that is locally $n$-Euclidean and ultraparacompact is KC
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.KCSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T808 _ _ hn h1 inferInstance)
-- locally-n-euclidean-ultraparacompact-implies-totally-disconnected: A space that is locally $n$-Euclidean and ultraparacompact is totally disconnected
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) [TopologyByExample.UltraparacompactSpace X] :
    TotallyDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T852 _ _ h1 hn inferInstance)
-- locally-one-euclidean-implies-locally-half-line: Real charts give half-line charts
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X ℝ) :
    TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)) :=
    TopologyByExample.LocalModels.charts_ray h1
-- locally-one-euclidean-weak-hausdorff-implies-r1: A space that is locally 1-Euclidean and weak Hausdorff is R₁
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X ℝ) [TopologyByExample.WeakHausdorffSpace X] :
    R1Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T158 _ _ h1 hn inferInstance)
-- locally-orderable-implies-alpha-1: Locally orderable spaces have property $\alpha_1$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyOrderableSpace X] :
    TopologyByExample.Alpha.Space .one X :=
    TopologyByExample.LocallyOrderableSpace.alphaOne
-- locally-orderable-implies-aspherical: Locally orderable spaces are aspherical
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyOrderableSpace X] :
    TopologyByExample.AsphericalSpace X :=
    TopologyByExample.OrderedContraction.aspherical
-- locally-orderable-implies-radial: Locally orderable spaces are radial
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyOrderableSpace X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.LocallyOrderableSpace.radial
-- locally-orderable-implies-semilocally-simply-connected: Locally orderable spaces are semilocally simply connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyOrderableSpace X] :
    TopologyByExample.LocalHomotopy.SemiSimple (X) :=
    TopologyByExample.LocallyOrderableSpace.semi
-- locally-orderable-implies-torsion-free-fundamental-group: Locally orderable spaces have torsion-free fundamental groups
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyOrderableSpace X] :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X :=
    TopologyByExample.LocalOrderCover.torsionFree
-- locally-orderable-locally-connected-implies-locally-compact: Locally connected locally orderable spaces are locally compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyOrderableSpace X] [LocallyConnectedSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.LocallyOrderableSpace.localCompact
-- locally-orderable-locally-path-connected-implies-locally-contractible: A space that is locally orderable and locally path connected is locally contractible
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyOrderableSpace X] [LocallyPathConnectedSpace X] :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a5_1 _ _ inferInstance inferInstance hn)
-- locally-orderable-t2-paracompact-implies-completely-normal-hausdorff: Paracompact Hausdorff locally orderable spaces are completely normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyOrderableSpace X] [T2Space X] [ParacompactSpace X] :
    CompletelyNormalSpace X ∧ T2Space X :=
    TopologyByExample.LocallyOrderableSpace.completelyNormal
-- locally-path-connected-implies-locally-connected: Locally path connected spaces are locally connected
example (X : Type u) [TopologicalSpace X] [LocallyPathConnectedSpace X] :
    LocallyConnectedSpace X :=
    inferInstance
-- locally-pseudometrizable-implies-first-countable: Locally pseudometrizable spaces are first countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyPseudoMetrizableSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.LocallyPseudoMetrizableSpace.firstCountable
-- lower-set-compact-iff: A lower set topology is compact iff the preorder has a finite cofinal subset
noncomputable example := @Topology.IsLowerSet.compactSpace_iff
assert_standard_axioms Topology.IsLowerSet.compactSpace_iff
-- lower-set-irreducible: In a lower set topology on a downward directed preorder, any two nonempty open sets meet
noncomputable example := @Topology.IsLowerSet.irreducibleSpace
assert_standard_axioms Topology.IsLowerSet.irreducibleSpace
-- lower-set-sequentially-compact: A lower set topology in which every sequence is bounded above is sequentially compact
noncomputable example := @Topology.IsLowerSet.seqCompactSpace_of_bddAbove
assert_standard_axioms Topology.IsLowerSet.seqCompactSpace_of_bddAbove
-- ma-aleph-one-compact-t2-ccc-countably-tight-implies-separable: Under $\mathsf{MA}(\aleph_1)$, compact Hausdorff ccc countably tight spaces are separable
noncomputable example := @TopologyByExample.CompactHausdorff.maAlephOne_compact_t2_ccc_countablyTight_separable
assert_standard_axioms TopologyByExample.CompactHausdorff.maAlephOne_compact_t2_ccc_countablyTight_separable
-- ma-aleph-one-corson-compact-ccc-implies-metrizable: Under $\mathsf{MA}(\aleph_1)$, ccc Corson compacta are metrizable
noncomputable example := @TopologyByExample.CompactHausdorff.maAlephOne_corsonCompact_ccc_metrizable
assert_standard_axioms TopologyByExample.CompactHausdorff.maAlephOne_corsonCompact_ccc_metrizable
-- markov-k-menger-implies-markov-menger: Markov $k$-Menger spaces are Markov Menger
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .current X) :
    TopologyByExample.CoverGames.Wins .point .fin .current X :=
    TopologyByExample.CoverGames.markovMenger_of_markovK h1
-- markov-k-menger-pseudometrizable-implies-locally-compact: A space that is Markov k-Menger and pseudometrizable is locally compact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .current X) [TopologicalSpace.PseudoMetrizableSpace X] :
    LocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T287 _ _ hn h1 inferInstance)
-- markov-k-rothberger-implies-strategically-k-rothberger: Markov k-Rothberger spaces are strategically k-Rothberger
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .current X) :
    TopologyByExample.CoverGames.Wins .compact .one .history X :=
    TopologyByExample.CoverGames.Wins.strategic h1
-- markov-k-rothberger-t1-implies-van-douwen-d-space: A space that is Markov k-Rothberger and T₁ is a D-space in the sense of van Douwen
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .current X) [T1Space X] :
    TopologyByExample.VanDouwenDSpace (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T349 _ _ h1 inferInstance hn)
-- markov-k-rothberger-w-space-implies-k-omega-1-space: A space that is Markov k-Rothberger and a $W$-space is a $k_{\omega,1}$-space
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .current X) [TopologyByExample.WSpace X] :
    TopologyByExample.CompactTests.KOmega false X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T567 _ _ hn h1 inferInstance)
-- markov-rothberger-implies-omega-rothberger: Markov Rothberger spaces are $\omega$-Rothberger
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.CoverGames.Wins .omega .one .sequence X :=
    TopologyByExample.CoverGames.omega_of_markovRothberger h1
-- markov-rothberger-implies-sigma-compact: Markov Rothberger spaces are $\sigma$-compact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    SigmaCompactSpace X :=
    TopologyByExample.CoverGames.sigmaCompact_of_markovRothberger h1
-- mathias-analytic-partition: Mathias's analytic partition theorem
noncomputable example := @TopologyByExample.Mathias.analytic_or_coanalytic_homogeneous
assert_standard_axioms TopologyByExample.Mathias.analytic_or_coanalytic_homogeneous
-- metacompact-implies-submetacompact: Metacompact spaces are submetacompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.MetacompactSpace X] :
    TopologyByExample.SubmetacompactSpace X :=
    TopologyByExample.submeta_of_metacompact
-- metric-products-fully-t4-criterion: Full T₄ for products of metrizable spaces
noncomputable example := @TopologyByExample.fullyT4Space_pi_iff_countable_noncompact
assert_standard_axioms TopologyByExample.fullyT4Space_pi_iff_countable_noncompact
-- metrizable-implies-hereditarily-paracompact: Metrizable spaces are hereditarily paracompact
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.metrizable_hereditarilyParacompact
-- metrizable-implies-paracompact: Metrizable spaces are paracompact
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_pseudoMetrizableSpace
-- metrizable-realcompact-implies-below-measurable: Realcompact metrizable spaces have nonmeasurable cardinality
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [TopologyByExample.RealcompactSpace X] :
    TopologyByExample.BelowMeasurable X :=
    TopologyByExample.PiReal4.metric_small
-- monotonically-normal-implies-hereditarily-collectionwise-normal: Monotonically normal spaces are hereditarily collectionwise normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.MonotonicallyNormalSpace X] :
    TopologyByExample.HereditarilyCollectionwiseNormalSpace X :=
    TopologyByExample.hereditaryCollectionwise_of_monotoneNormal
-- moore-space-implies-regular-hausdorff: Moore spaces are regular Hausdorff
example (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Moore X] :
    RegularSpace X ∧ T2Space X :=
    TopologyByExample.Develop.regular
-- morita-conjecture-ma: Morita's conjecture M(a)
noncomputable example := @TopologyByExample.OpenProblemTheorems.morita_M_a
assert_standard_axioms TopologyByExample.OpenProblemTheorems.morita_M_a
-- multiplying-a-point-preserves-local-arc-connectedness: Multiplying a point preserves local arc connectedness
noncomputable example := @TopologyByExample.WithOrigins.locallyInjectivelyPathConnectedSpace
assert_standard_axioms TopologyByExample.WithOrigins.locallyInjectivelyPathConnectedSpace
-- nlc-zero-dim-polish-nonempty-implies-cdh: Nonempty nowhere locally compact zero-dimensional Polish spaces are countable dense homogeneous
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologicalSpace.SeparableSpace X] [ZeroDimensionalSpace X] [TopologyByExample.NowhereLocallyCompactSpace X] [Nonempty X] :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    TopologyByExample.PolishSpaces.nowhereLocallyCompact_zeroDimensional_polish_countableDenseHomogeneous
-- nlc-zero-dim-polish-rigid-implies-discrete: Nowhere locally compact zero-dimensional Polish rigid spaces are discrete
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologicalSpace.SeparableSpace X] [ZeroDimensionalSpace X] [TopologyByExample.NowhereLocallyCompactSpace X] [TopologyByExample.RigidSpace X] :
    DiscreteTopology X :=
    TopologyByExample.PolishSpaces.nowhereLocallyCompact_zeroDimensional_polish_rigid_discrete
-- no-circle-unique-arcs: Uniqueness of arcs without simple closed curves
noncomputable example := @TopologyByExample.NoSimpleClosedCurve.range_eq
assert_standard_axioms TopologyByExample.NoSimpleClosedCurve.range_eq
-- noetherian-biconnected-implies-finite: Biconnected Noetherian spaces are finite
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.BiconnectedSpace X] :
    Finite X :=
    TopologyByExample.BiconnectedSpace.finite_of_noetherianSpace
-- noetherian-connected-implies-strongly-connected: Connected Noetherian spaces are strongly connected
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [PreconnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.NoetherianValues.stronglyConnected
-- noetherian-implies-hereditarily-lindelof: Every Noetherian space is hereditarily Lindelöf
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.SizeTwoGapResolutions.hereditarilyLindelofSpace_of_noetherian
-- noetherian-implies-sequentially-compact: Noetherian spaces are sequentially compact
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    SeqCompactSpace X :=
    TopologyByExample.NoetherianValues.sequentiallyCompact
-- noetherian-implies-strategically-rothberger: Every Noetherian space is strategically Rothberger
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.CoverGames.Wins .point .one .history X :=
    TopologyByExample.CoverGames.noetherian_strategic
-- noetherian-quasi-sober-implies-locally-path-connected: Noetherian, Quasi-sober implies Locally path connected
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [QuasiSober X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.locallyPathConnectedSpace_of_noetherian_quasiSober
-- noetherian-second-countable-t0-implies-countable: Second countable Noetherian T₀ spaces are countable
example (X : Type u) [TopologicalSpace X] [T0Space X] [TopologicalSpace.NoetherianSpace X] [SecondCountableTopology X] :
    Countable X :=
    TopologyByExample.countable_of_noetherian_of_secondCountable_of_t0
-- noetherian-sober-t-d-implies-finite: Noetherian sober $T_D$ spaces are finite
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.SoberSpace X] [TopologyByExample.TDSpace X] :
    Finite X :=
    TopologyByExample.finite_of_noetherian_of_sober_of_tdSpace
-- noetherian-t1-uniquely-homogeneous-compact-open-homeo-group: The compact-open group of a uniquely homogeneous Noetherian T₁ space
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [T1Space X] [TopologyByExample.UniquelyHomogeneousSpace X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.compactOpen_of_noetherian_unique
-- nonempty-cech-complete-rothberger-implies-has-isolated-point: Isolated points in Čech-complete Rothberger spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .one .sequence X) (h3 : ¬(IsEmpty X)) :
    TopologyByExample.HasIsolatedPoint X :=
    TopologyByExample.CechCompleteSpace.isolated h2 h3
-- nonempty-door-implies-not-euler-characteristic-zero: Nonempty door spaces cannot have vanishing Euler characteristic
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DoorSpace X] [Nonempty X] :
    ¬(TopologyByExample.EulerCharacteristicZeroSpace X) :=
    TopologyByExample.DoorSpace.not_eulerCharacteristicZero
-- nonempty-subsingleton-implies-dispersion-point: The unique point of a one-point space is a dispersion point
example (X : Type u) [TopologicalSpace X] [Subsingleton X] [Nonempty X] :
    TopologyByExample.HasDispersionPoint X :=
    inferInstance
-- nonempty-ultraparacompact-implies-not-euler-characteristic-zero: Nonempty ultraparacompact spaces cannot have Euler characteristic zero
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraparacompactSpace X] [Nonempty X] :
    ¬(TopologyByExample.EulerCharacteristicZeroSpace X) :=
    TopologyByExample.UltraparacompactSpace.not_eulerZero
-- nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact: Compact neighbourhoods in nonempty spaces
example (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [Nonempty X] :
    ¬(TopologyByExample.NowhereLocallyCompactSpace X) :=
    TopologyByExample.not_nowhere_of_weaklyLocallyCompact
-- nonhorizontal-lines-no-cut-point: Continuous nonhorizontal lines prevent cut points
noncomputable example := @TopologyByExample.CutMore.lines
assert_standard_axioms TopologyByExample.CutMore.lines
-- nonmeagre-hyperconnected-countably-metacompact-implies-countably-compact: Nonmeagre hyperconnected countably metacompact spaces are countably compact
example (X : Type u) [TopologicalSpace X] (h1 : ¬ IsMeagre (Set.univ : Set X)) [PreirreducibleSpace X] [TopologyByExample.CountablyMetacompactSpace X] :
    CountablyCompactSpace X :=
    TopologyByExample.countablyCompactSpace_of_countablyMetacompact_of_nonmeagre h1
-- normal-countably-metacompact-implies-countably-paracompact: Normal countably metacompact spaces are countably paracompact
example (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.CountablyMetacompactSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
    TopologyByExample.countablyParacompactSpace_of_normal_countablyMetacompact
-- normal-countably-paracompact-real-product: Normal products with the real line
noncomputable example := @TopologyByExample.normalSpace_prod_real_of_countablyParacompactSpace
assert_standard_axioms TopologyByExample.normalSpace_prod_real_of_countablyParacompactSpace
-- normal-hausdorff-implies-normal: Every space that is normal Hausdorff is normal
example (X : Type u) [TopologicalSpace X] (h1 : NormalSpace X ∧ T2Space X) :
    NormalSpace X :=
    TopologyByExample.PropertyCombinations.NormalHausdorff.toNormal h1
-- normal-paracompact-connected-scattered-implies-strongly-connected: Normal paracompact connected scattered spaces are strongly connected
example (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] [PreconnectedSpace X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_normalSpace_of_paracompactSpace_of_scatteredSpace
-- normal-strongly-connected-implies-ultraconnected: Normal strongly connected spaces are ultraconnected
example (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.UltraconnectedSpace X :=
    TopologyByExample.ultraconnectedSpace_of_normalSpace_of_stronglyConnectedSpace
-- not-at-least-four-points-implies-aspherical: Spaces with at most three points are aspherical
example (X : Type u) [TopologicalSpace X] (h1 : ¬(4 ≤ Cardinal.mk X)) :
    TopologyByExample.AsphericalSpace X :=
    TopologyByExample.SmallHomotopy.aspherical h1
-- not-at-least-four-points-normal-implies-ultranormal: A space that has fewer than four points and is normal is ultranormal
example (X : Type u) [TopologicalSpace X] (h1 : ¬(4 ≤ Cardinal.mk X)) [NormalSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T087 _ _ h1 inferInstance hn)
-- not-bihomogeneous-stone-space-implies-not-open-components: A space that is not bihomogeneous and is a Stone space does not have open components
example (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.BihomogeneousSpace X)) (h2 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    ¬(TopologyByExample.LocalHomotopy.OpenComponents (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T131 _ _ h1 hn h2)
-- not-bihomogeneous-stonean-implies-not-semilocally-contractible: A space that is not bihomogeneous and is Stonean is not semilocally contractible
example (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.BihomogeneousSpace X)) (h2 : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) :
    ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T797 _ _ h1 hn h2)
-- not-cardinality-less-than-c-indiscrete-implies-real-tvs-topology: Vector structures on large indiscrete spaces
example (X : Type u) [TopologicalSpace X] (h1 : ¬(Cardinal.mk X < Cardinal.continuum)) [IndiscreteTopology X] :
    TopologyByExample.RealVectorTopologySpace X :=
    TopologyByExample.RealVectorTopologySpace.of_large h1
-- not-ch-below-measurable-topological-manifold-with-boundary-implies-not-cardinality-aleph-one: Under failure of CH, a space that has cardinality below every measurable cardinal and is a topological manifold with boundary does not have cardinality equal to $\aleph_1$
example (a1 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (X : Type u) [TopologicalSpace X] [TopologyByExample.BelowMeasurable X] (h2 : TopologyByExample.LocalModels.Manifold true X) :
    ¬(Cardinal.mk X = Cardinal.aleph 1) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T004 _ _ a1 inferInstance hn h2)
-- not-ch-cardinality-aleph-one-t2-implies-aspherical: Under failure of CH, a space that has cardinality equal to $\aleph_1$ and is Hausdorff is aspherical
example (a1 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph 1) [T2Space X] :
    TopologyByExample.AsphericalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T006 _ _ a1 hn h1 inferInstance)
-- not-ch-cardinality-aleph-one-t2-implies-finite-fundamental-group: Under failure of CH, a space that has cardinality equal to $\aleph_1$ and is Hausdorff has a finite fundamental group
example (a1 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph 1) [T2Space X] :
    TopologyByExample.FiniteFundamentalGroupSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T669 _ _ a1 h1 hn inferInstance)
-- not-ch-cardinality-aleph-one-t2-implies-finitely-generated-fundamental-group: Under failure of CH, a space that has cardinality equal to $\aleph_1$ and is Hausdorff has a finitely generated fundamental group
example (a1 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph 1) [T2Space X] :
    TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T007 _ _ a1 h1 hn inferInstance)
-- not-ch-cardinality-aleph-one-t2-implies-torsion-free-homology: Under failure of CH, a space that has cardinality equal to $\aleph_1$ and is Hausdorff has torsion-free homology
example (a1 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph 1) [T2Space X] :
    TopologyByExample.TorsionFreeHomologySpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T010 _ _ a1 h1 inferInstance hn)
-- not-ch-cardinality-aleph-one-t2-implies-totally-path-disconnected: Under failure of CH, a space that has cardinality equal to $\aleph_1$ and is Hausdorff is totally path disconnected
example (a1 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph 1) [T2Space X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T666 _ _ a1 h1 inferInstance hn)
-- not-dispersion-free-k-omega-3-space-implies-not-cardinality-2-to-c: A space that has a dispersion point and is a $k_{\omega,3}$-space does not have cardinality equal to $2^{\mathfrak c}$
example (X : Type u) [TopologicalSpace X] (h1 : ¬(¬ TopologyByExample.HasDispersionPoint X)) (h2 : TopologyByExample.CompactTests.KOmega true X) :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T658 _ _ hn h1 h2)
-- not-has-dispersion-point-implies-dispersion-free: Spaces without a dispersion point are dispersion-free
example (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.HasDispersionPoint X)) :
    ¬ TopologyByExample.HasDispersionPoint X :=
    ‹¬ TopologyByExample.HasDispersionPoint X›
-- not-has-nontrivial-convergent-sequence-sequentially-compact-implies-omega-lindelof: A space that has no nontrivial convergent sequence and is sequentially compact is ω-Lindelöf
example (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) [SeqCompactSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T144 _ _ h1 hn inferInstance)
-- not-subsingleton-implies-nondegenerate: Spaces without at most one point are nondegenerate
example (X : Type u) [TopologicalSpace X] (h1 : ¬(Subsingleton X)) :
    Nontrivial X :=
    not_subsingleton_iff_nontrivial.1 ‹¬ Subsingleton X›
-- not-t1-biconnected-not-dispersion-implies-finite: Non-T₁ dispersion-free biconnected spaces are finite
example (X : Type u) [TopologicalSpace X] (h1 : ¬(T1Space X)) [TopologyByExample.BiconnectedSpace X] (h3 : ¬(TopologyByExample.HasDispersionPoint X)) :
    Finite X :=
    TopologyByExample.finite_of_not_t1_biconnected_not_dispersion h1 h3
-- not-t1-biconnected-not-dispersion-path-connected-implies-completely-normal: Non-T₁ biconnected path-connected spaces without a dispersion point are completely normal
example (X : Type u) [TopologicalSpace X] (h1 : ¬(T1Space X)) [TopologyByExample.BiconnectedSpace X] (h3 : ¬(TopologyByExample.HasDispersionPoint X)) [TopologyByExample.PathPreconnectedSpace X] :
    CompletelyNormalSpace X :=
    TopologyByExample.completelyNormalSpace_of_not_t1_biconnected_not_dispersion_pathConnected h1 h3
-- not-two-pow-aleph-one-eq-c-corson-ccc-completely-normal-implies-hereditarily-paracompact: Under $2^{\aleph_1} > \mathfrak{c}$, completely normal ccc Corson compacta are hereditarily paracompact
noncomputable example := @TopologyByExample.CompactHausdorff.not_two_pow_aleph_one_eq_c_corson_ccc_completelyNormal_hereditarilyParacompact
assert_standard_axioms TopologyByExample.CompactHausdorff.not_two_pow_aleph_one_eq_c_corson_ccc_completelyNormal_hereditarilyParacompact
-- nowhere-locally-compact-separable-t2-cdh-cds-implies-punctiform: Countable dispersion sets in nowhere locally compact CDH spaces
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] [TopologyByExample.HasCountableDispersionSet X] [T2Space X] [TopologyByExample.NowhereLocallyCompactSpace X] :
    TopologyByExample.PunctiformSpace X :=
    TopologyByExample.PolishSpaces.punctiform_of_cdh_countableDispersionSet
-- omega-menger-implies-menger: Every $\omega$-Menger space is Menger
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .fin .sequence X) :
    TopologyByExample.CoverGames.Wins .point .fin .sequence X :=
    TopologyByExample.CoverGames.menger_of_omega h1
-- omega-rothberger-implies-omega-menger: ω-Rothberger spaces are ω-Menger
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
    TopologyByExample.CoverGames.Wins.finite h1
-- omega-rothberger-implies-rothberger: A space that is ω-Rothberger is Rothberger
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.CoverGames.Wins .point .one .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k13_4 _ _ h1 hn)
-- omega-rothberger-separable-compression-implies-totally-path-disconnected: A space that is ω-Rothberger and has a separable metrizable compression is totally path disconnected
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) [TopologyByExample.SeparableCompression X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T635 _ _ h1 inferInstance hn)
-- one-point-compactification-almost-discrete-t1-locally-hausdorff: The one-point compactification of an almost discrete T₁ space is locally Hausdorff
example (X : Type u) [TopologicalSpace X] :
    ((T1Space X) → (TopologyByExample.AlmostDiscreteSpace X) → (TopologyByExample.LocallyHausdorffSpace (OnePoint X))) :=
    TopologyByExample.LocallyHausdorffSpace.opc
-- one-point-compactification-completely-normal-of-t2: The one-point compactification of a completely normal, Hausdorff, weakly locally compact space is completely normal
example (X : Type u) [TopologicalSpace X] :
    ((CompletelyNormalSpace X) → (T2Space X) → (WeaklyLocallyCompactSpace X) → (CompletelyNormalSpace (OnePoint X))) :=
    fun _ _ _ ↦ TopologyByExample.completelyNormalSpace_onePoint
-- one-point-compactification-completely-regular-iff: The one-point compactification of a T₁ space is completely regular iff the space is Hausdorff and weakly locally compact
example (X : Type u) [TopologicalSpace X] :
    ((T1Space X) → (CompletelyRegularSpace (OnePoint X)) → (T2Space X)) ∧ ((T1Space X) → (CompletelyRegularSpace (OnePoint X)) → (WeaklyLocallyCompactSpace X)) ∧ ((T2Space X) → (WeaklyLocallyCompactSpace X) → (CompletelyRegularSpace (OnePoint X))) :=
    ⟨fun _ h ↦ (TopologyByExample.completelyRegularSpace_onePoint_iff.1 h).1, fun _ h ↦ (TopologyByExample.completelyRegularSpace_onePoint_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.completelyRegularSpace_onePoint_iff.2 ⟨h₁, h₂⟩⟩
-- one-point-compactification-completely-regular: If a one-point compactification is completely regular, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((CompletelyRegularSpace (OnePoint X)) → (CompletelyRegularSpace X)) :=
    fun _ ↦ TopologyByExample.completelyRegularSpace_of_onePoint
-- one-point-compactification-connected-criterion: A one-point compactification is connected iff the space has no nonempty compact clopen subset
noncomputable example := @TopologyByExample.preconnectedSpace_onePoint_iff
assert_standard_axioms TopologyByExample.preconnectedSpace_onePoint_iff
-- one-point-compactification-connected: The one-point compactification of a connected space that is not compact is connected
example (X : Type u) [TopologicalSpace X] :
    ((PreconnectedSpace X) → (CompactSpace X) ∨ (PreconnectedSpace (OnePoint X))) :=
    fun _ ↦ TopologyByExample.compactSpace_or_preconnectedSpace_onePoint
-- one-point-compactification-contains-beta-nat-reflects: One-point compactification reflects containing a copy of βℕ
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.ContainsBetaNat (OnePoint X)) → (TopologyByExample.ContainsBetaNat X)) :=
    TopologyByExample.onePoint_containsBetaNat_reflects
-- one-point-compactification-core-compact: Core-compactness and the one-point compactification
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.CoreCompactSpace (OnePoint X)) → (TopologyByExample.CoreCompactSpace X)) ∧ ((CompactSpace X) → (TopologyByExample.CoreCompactSpace X) → (TopologyByExample.CoreCompactSpace (OnePoint X))) ∧ ((TopologyByExample.KCSpace X) → (TopologyByExample.CoreCompactSpace X) → (TopologyByExample.CoreCompactSpace (OnePoint X))) :=
    ⟨TopologyByExample.coreCompactSpace_of_onePoint, fun _ _ ↦ TopologyByExample.coreCompactSpace_onePoint_of_compact, fun _ _ ↦ TopologyByExample.coreCompactSpace_onePoint_of_kc⟩
-- one-point-compactification-countable-dimensional: One-point compactifications and countable dimensionality
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.CountableDimensionalSpace X) → (TopologyByExample.CountableDimensionalSpace (OnePoint X))) ∧ ((TopologyByExample.CountableDimensionalSpace (OnePoint X)) → (TopologyByExample.CountableDimensionalSpace X)) :=
    ⟨fun h ↦ TopologyByExample.PolishSpaces.onePoint_countableDimensional_iff.mpr h, fun h ↦ TopologyByExample.PolishSpaces.onePoint_countableDimensional_iff.mp h⟩
-- one-point-compactification-countable-discrete-linearly-orderable: The one-point compactification of a countable discrete space is linearly orderable
example (X : Type u) [TopologicalSpace X] :
    ((Countable X) → (DiscreteTopology X) → (∃ o : LinearOrder (OnePoint X), @OrderTopology (OnePoint X) _ o.toPreorder)) :=
    fun _ _ ↦ TopologyByExample.CompactHausdorff.onePoint_countable_discrete_linearlyOrderable
-- one-point-compactification-countable-homeomorphism-group: Countability of the homeomorphism group descends from the one-point compactification
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.CountableHomeomorphismGroup (OnePoint X)) → (TopologyByExample.CountableHomeomorphismGroup X)) :=
    (TopologyByExample.HomeoGroups.onePointExtension X).countableGroup
-- one-point-compactification-countable-tightness-reflection: One-point compactification reflects countable tightness
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.CountablyTightSpace (OnePoint X)) → (TopologyByExample.CountablyTightSpace X)) :=
    fun _ ↦ TopologyByExample.CompactHausdorff.onePoint_countableTightness_reflection
-- one-point-compactification-density-at-most-c: The one-point compactification has density at most continuum iff the space does
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Cardinals.density (OnePoint X) ≤ Cardinal.continuum) ↔ (TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) :=
    TopologyByExample.SmallDensity.onePoint
-- one-point-compactification-domain-transfers: Sobriety, coherence, KC, local compactness, and Baireness of one-point compactifications
example (X : Type u) [TopologicalSpace X] :
    ((T2Space X) → (TopologyByExample.SoberSpace (OnePoint X))) ∧ ((T2Space X) → (TopologyByExample.WellFilteredSpace (OnePoint X))) ∧ ((T2Space X) → (TopologyByExample.CoherentSpace (OnePoint X))) ∧ ((T2Space X) → (FirstCountableTopology X) → (TopologyByExample.KCSpace (OnePoint X))) ∧ ((LocallyCompactSpace (OnePoint X)) → (LocallyCompactSpace X)) ∧ ((BaireSpace (OnePoint X)) → (BaireSpace X)) :=
    ⟨fun h ↦ @TopologyByExample.OnePoint.soberSpace_of_t2 X _ h, fun h ↦ @TopologyByExample.OnePoint.wellFilteredSpace_of_t2 X _ h, fun h ↦ @TopologyByExample.OnePoint.coherentSpace_of_t2 X _ h, fun h₁ h₂ ↦ @TopologyByExample.OnePoint.kcSpace_of_t2_of_firstCountable X _ h₁ h₂, fun h ↦ @TopologyByExample.OnePoint.locallyCompactSpace_of_onePoint X _ h, fun h ↦ @TopologyByExample.OnePoint.baireSpace_of_onePoint X _ h⟩
-- one-point-compactification-finite-dimensional: One-point compactifications preserve finite dimensionality
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteDimensionalSpace X] :
    TopologyByExample.FiniteDimensionalSpace (OnePoint X) :=
    TopologyByExample.onePoint_finiteDimensional_of_finiteDimensional
-- one-point-compactification-finite-homeomorphism-group: Finiteness of the homeomorphism group descends from the one-point compactification
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.FiniteHomeomorphismGroup (OnePoint X)) → (TopologyByExample.FiniteHomeomorphismGroup X)) :=
    (TopologyByExample.HomeoGroups.onePointExtension X).finiteGroup
-- one-point-compactification-finitely-many-orbits: Finite orbit counts pass to the one-point compactification
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FinitelyManyOrbitsSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace (OnePoint X) :=
    TopologyByExample.OnePointActions.finiteOrbits
-- one-point-compactification-first-countable-sequentially-compact: The one-point compactification of a first countable space is sequentially compact
example (X : Type u) [TopologicalSpace X] :
    ((FirstCountableTopology X) → (SeqCompactSpace (OnePoint X))) :=
    fun _ ↦ TopologyByExample.seqCompactSpace_onePoint_of_firstCountableTopology
-- one-point-compactification-has-countable-dispersion-set: If a one-point compactification has a countable dispersion set, so does the space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasCountableDispersionSet (OnePoint X)) → (TopologyByExample.HasCountableDispersionSet X)) :=
    fun _ ↦ TopologyByExample.CoreOnePointTransfers.hasCountableDispersionSet_of_onePoint
-- one-point-compactification-hereditarily-lindelof-reflects: One-point compactification reflects hereditary Lindelöfness
example (X : Type u) [TopologicalSpace X] :
    ((HereditarilyLindelofSpace (OnePoint X)) → (HereditarilyLindelofSpace X)) :=
    TopologyByExample.onePoint_hereditarilyLindelofSpace_reflects
-- one-point-compactification-hereditarily-paracompact: One-point compactification preserves and reflects hereditary paracompactness on weakly locally compact Hausdorff spaces
example (X : Type u) [TopologicalSpace X] :
    ((T2Space X) → (WeaklyLocallyCompactSpace X) → (TopologyByExample.HereditarilyParacompactSpace X) → (TopologyByExample.HereditarilyParacompactSpace (OnePoint X))) ∧ ((TopologyByExample.HereditarilyParacompactSpace (OnePoint X)) → (TopologyByExample.HereditarilyParacompactSpace X)) :=
    ⟨fun _ _ _ ↦ TopologyByExample.CompactHausdorff.onePoint_hereditarilyParacompact_of_locallyCompact_t2, fun _ ↦ TopologyByExample.CompactHausdorff.onePoint_hereditarilyParacompact_reflection⟩
-- one-point-compactification-hereditarily-separable: One-point compactification preserves and reflects hereditary separability
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilySeparableSpace (OnePoint X)) ↔ (TopologyByExample.HereditarilySeparableSpace X) :=
    TopologyByExample.CompactHausdorff.onePoint_hereditarilySeparable_iff
-- one-point-compactification-kc-implies-unique-sequential-limits: The one-point compactification of a KC space has unique sequential limits
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.KCSpace X) → (TopologyByExample.UniqueSequentialLimitsSpace (OnePoint X))) :=
    fun h ↦ @TopologyByExample.uniqueSequentialLimitsSpace_onePoint_of_kcSpace X _ h
-- one-point-compactification-kc-space-of-compactly-generated: The one-point compactification of a compactly generated KC space is KC
example (X : Type u) [TopologicalSpace X] :
    ((CompactlyGeneratedSpace X) → (TopologyByExample.KCSpace X) → (TopologyByExample.KCSpace (OnePoint X))) :=
    fun h k ↦ @TopologyByExample.kcSpace_onePoint_of_compactlyGeneratedSpace X _ h k
-- one-point-compactification-locally-arc-connected: If a one-point compactification is locally arc connected, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.LocallyInjectivelyPathConnectedSpace (OnePoint X)) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace X)) :=
    fun _ ↦ TopologyByExample.CoreOnePointTransfers.locallyInjectivelyPathConnectedSpace_of_onePoint
-- one-point-compactification-noetherian-reflects: One-point compactification reflects Noetherianity
example (X : Type u) [TopologicalSpace X] :
    ((TopologicalSpace.NoetherianSpace (OnePoint X)) → (TopologicalSpace.NoetherianSpace X)) :=
    TopologyByExample.onePoint_noetherianSpace_reflects
-- one-point-compactification-not-discrete: The one-point compactification of a non-compact space is not discrete
example (X : Type u) [TopologicalSpace X] :
    ((DiscreteTopology (OnePoint X)) → (CompactSpace X)) :=
    fun h ↦ by_contra fun hc ↦ TopologyByExample.not_discreteTopology_onePoint_of_not_compactSpace hc h
-- one-point-compactification-not-first-countable: One-point compactification of a non-Lindelöf T1 space is not first countable
example (X : Type u) [TopologicalSpace X] :
    ((T1Space X) → (FirstCountableTopology (OnePoint X)) → (LindelofSpace X)) :=
    fun _ hfc ↦ by_contra fun hnl ↦ TopologyByExample.CompactHausdorff.onePoint_not_firstCountable_of_not_lindelof hnl hfc
-- one-point-compactification-p-space-reflection: One-point compactifications reflect the P-space property
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.PSpace (OnePoint X)) → (TopologyByExample.PSpace X)) :=
    fun _ ↦ TopologyByExample.OnePointTransfers.pSpace_reflect
-- one-point-compactification-reflects-unique-sequential-limits: The one-point compactification reflects uniqueness of sequential limits
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.UniqueSequentialLimitsSpace (OnePoint X)) → (TopologyByExample.UniqueSequentialLimitsSpace X)) :=
    fun h ↦ @TopologyByExample.SinglePointUnique.opc X _ h
-- one-point-compactification-scattered: A one-point compactification is scattered iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ScatteredSpace (OnePoint X)) ↔ (TopologyByExample.ScatteredSpace X) :=
    TopologyByExample.scatteredSpace_onePoint_iff
-- one-point-compactification-sequential-reflection: One-point compactification reflects sequentiality
example (X : Type u) [TopologicalSpace X] :
    ((SequentialSpace (OnePoint X)) → (SequentialSpace X)) :=
    fun _ ↦ TopologyByExample.CompactHausdorff.onePoint_sequential_reflection
-- one-point-compactification-strongly-kc: Strong KC of a one-point compactification forces a countably compact space to be compact
example (X : Type u) [TopologicalSpace X] :
    ((CountablyCompactSpace X) → (TopologyByExample.StronglyKCSpace (OnePoint X)) → (CompactSpace X)) :=
    fun h k ↦ let _ := h; let _ := k; TopologyByExample.compact_of_stronglyKC_onePoint
-- one-point-compactification-t2: A one-point compactification is Hausdorff iff the space is Hausdorff and weakly locally compact
example (X : Type u) [TopologicalSpace X] :
    ((T2Space (OnePoint X)) → (T2Space X)) ∧ ((T2Space (OnePoint X)) → (WeaklyLocallyCompactSpace X)) ∧ ((T2Space X) → (WeaklyLocallyCompactSpace X) → (T2Space (OnePoint X))) :=
    ⟨fun h ↦ (TopologyByExample.t2Space_onePoint_iff.1 h).1, fun h ↦ (TopologyByExample.t2Space_onePoint_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.t2Space_onePoint_iff.2 ⟨h₁, h₂⟩⟩
-- one-point-compactification-totally-disconnected: If a one-point compactification is totally disconnected, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((TotallyDisconnectedSpace (OnePoint X)) → (TotallyDisconnectedSpace X)) :=
    fun _ ↦ TopologyByExample.totallyDisconnectedSpace_of_onePoint
-- one-point-compactification-unique-sequential-limits: If a one-point compactification has unique sequential limits, so does the space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.UniqueSequentialLimitsSpace (OnePoint X)) → (TopologyByExample.UniqueSequentialLimitsSpace X)) :=
    fun _ ↦ TopologyByExample.CoreOnePointTransfers.uniqueSequentialLimitsSpace_of_onePoint
-- one-point-compactification-weight-at-most-c: One-point compactification of a weakly locally compact Hausdorff space preserves and reflects weight at most continuum
example (X : Type u) [TopologicalSpace X] :
    ((WeaklyLocallyCompactSpace X) → (T2Space X) → (TopologyByExample.WeightAtMostContinuum X) → (TopologyByExample.WeightAtMostContinuum (OnePoint X))) ∧ ((WeaklyLocallyCompactSpace X) → (T2Space X) → (TopologyByExample.WeightAtMostContinuum (OnePoint X)) → (TopologyByExample.WeightAtMostContinuum X)) :=
    ⟨fun _ _ h ↦ TopologyByExample.CompactHausdorff.onePoint_weightAtMostContinuum_iff_of_locallyCompact_t2.2 h, fun _ _ h ↦ TopologyByExample.CompactHausdorff.onePoint_weightAtMostContinuum_iff_of_locallyCompact_t2.1 h⟩
-- one-point-compactification-zero-dimensional: If a one-point compactification is zero-dimensional, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((ZeroDimensionalSpace (OnePoint X)) → (ZeroDimensionalSpace X)) :=
    fun _ ↦ TopologyByExample.zeroDimensionalSpace_of_onePoint
-- open-components-stone-space-implies-cozero-complemented: A space that has open components and is a Stone space is cozero complemented
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenComponents (X)) (h2 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    TopologyByExample.CozeroComplementedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T061 _ _ hn h1 h2)
-- open-components-stone-space-implies-hereditarily-realcompact: A space that has open components and is a Stone space is hereditarily realcompact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenComponents (X)) (h2 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    TopologyByExample.HereditarilyRealcompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T268 _ _ hn h1 h2)
-- open-components-stone-space-implies-not-has-nontrivial-convergent-sequence: A space that has open components and is a Stone space has no nontrivial convergent sequence
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenComponents (X)) (h2 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T293 _ _ hn h1 h2)
-- open-components-totally-disconnected-implies-discrete: A space that has open components and is totally disconnected is discrete
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenComponents (X)) [TotallyDisconnectedSpace X] :
    DiscreteTopology X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a2_2 _ _ h1 inferInstance hn)
-- open-cover-torsion-free-homology: Torsion-free homology of an open union with vanishing positive homology on the overlap
noncomputable example := @TopologyByExample.LocalOrderHomology.union
assert_standard_axioms TopologyByExample.LocalOrderHomology.union
-- open-embedding-locally-arc-connected: Local arc connectedness is inherited along open embeddings
noncomputable example := @TopologyByExample.locallyInjectivelyPathConnectedSpace_of_isOpenEmbedding
assert_standard_axioms TopologyByExample.locallyInjectivelyPathConnectedSpace_of_isOpenEmbedding
-- open-extension-abelian-homeo: An open extension has an abelian homeomorphism group iff the space does
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.AbelianHomeomorphismGroup X) :=
    TopologyByExample.HomeoGroups.openExtension_abelian_iff
-- open-extension-alpha-4-reflects: Property $\alpha_4$ passes from an open extension to the original space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.Alpha.Space .four (TopologyByExample.OpenExtension X)) → (TopologyByExample.Alpha.Space .four X)) :=
    fun h ↦ let _ := h; TopologyByExample.Alpha.open_ext
-- open-extension-b-space: An open extension is $B$-space iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.BSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.BSpace X) :=
    TopologyByExample.OpenExtension.bSpace_iff
-- open-extension-cardinality-at-most-2-to-c: An open extension has cardinality at most $2^{\mathfrak{c}}$ iff the original space does
example (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk (TopologyByExample.OpenExtension X) ≤ 2 ^ Cardinal.continuum) ↔ (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.CoreCardinalityTransfers.cardinalityAtMostTwoToContinuum_openExtension_iff
-- open-extension-cardinality-less-than-c: An open extension has cardinality less than $\mathfrak{c}$ iff the original space does
example (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk (TopologyByExample.OpenExtension X) < Cardinal.continuum) ↔ (Cardinal.mk X < Cardinal.continuum) :=
    TopologyByExample.CoreCardinalityTransfers.cardinalityLessThanContinuum_openExtension_iff
-- open-extension-coherent: An open extension is coherent iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.CoherentSpace X) :=
    TopologyByExample.OpenExtension.coherentSpace_iff
-- open-extension-compact-open-homeo-group: Open extension preserves and reflects having a compact-open topological homeomorphism group
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.CompactOpenHomeoGroup X) :=
    TopologyByExample.HomeoGroups.openExtension_compactOpenHomeoGroup_iff
-- open-extension-countable-homeo: An open extension has a countable homeomorphism group iff the space does
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.CountableHomeomorphismGroup X) :=
    TopologyByExample.HomeoGroups.openExtension_countableHomeo_iff
-- open-extension-countably-paracompact: An open extension is countably paracompact
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.countablyParacompactSpace
-- open-extension-discrete-compact-open-homeo-group: Open extensions of discrete spaces have a compact-open topological homeomorphism group
example (X : Type u) [TopologicalSpace X] :
    ((DiscreteTopology X) → (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension X))) :=
    fun h ↦ let _ := h; TopologyByExample.HomeoGroups.openExtension_compactOpenHomeoGroup_of_discrete
-- open-extension-hereditarily-connected: An open extension is hereditarily connected iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.HereditarilyConnectedSpace X) :=
    TopologyByExample.OpenExtension.hereditarilyConnectedSpace_iff
-- open-extension-hereditarily-lindelof: The hereditary Lindelöf property and open extensions
example (X : Type u) [TopologicalSpace X] :
    (HereditarilyLindelofSpace (TopologyByExample.OpenExtension X)) ↔ (HereditarilyLindelofSpace X) :=
    TopologyByExample.OpenExtension.lindelof_transfer
-- open-extension-hereditarily-separable: Hereditary separability and open extensions
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.HereditarilySeparableSpace X) :=
    TopologyByExample.OpenExtension.separable_transfer
-- open-extension-limit-point-compact: An open extension is limit point compact
example (X : Type u) [TopologicalSpace X] :
    ((∀ s : Set (TopologyByExample.OpenExtension X), s.Infinite → ∃ x, AccPt x (𝓟 s))) :=
    TopologyByExample.OpenExtension.limitPointCompact
-- open-extension-lindelof: An open extension is Lindelöf
example (X : Type u) [TopologicalSpace X] :
    ((LindelofSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.lindelofSpace
-- open-extension-locally-arc-connected: Local arc connectedness of an open extension
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.LocallyInjectivelyPathConnectedSpace X) → (TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.OpenExtension X)) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace (TopologyByExample.OpenExtension X))) ∧ ((TopologyByExample.LocallyInjectivelyPathConnectedSpace (TopologyByExample.OpenExtension X)) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace X)) ∧ ((TopologyByExample.LocallyInjectivelyPathConnectedSpace (TopologyByExample.OpenExtension X)) → (TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.OpenExtension X))) :=
    ⟨fun hX hA ↦ TopologyByExample.OpenExtension.locallyInjectivelyPathConnectedSpace_iff.mpr ⟨hX, hA⟩,
 fun h ↦ (TopologyByExample.OpenExtension.locallyInjectivelyPathConnectedSpace_iff.mp h).1,
 fun h ↦ (TopologyByExample.OpenExtension.locallyInjectivelyPathConnectedSpace_iff.mp h).2⟩
-- open-extension-locally-compact: An open extension is locally compact iff the space is
example (X : Type u) [TopologicalSpace X] :
    (LocallyCompactSpace (TopologyByExample.OpenExtension X)) ↔ (LocallyCompactSpace X) :=
    TopologyByExample.OpenExtension.locallyCompactSpace_iff
-- open-extension-locally-connected: An open extension is locally connected iff the space is
example (X : Type u) [TopologicalSpace X] :
    (LocallyConnectedSpace (TopologyByExample.OpenExtension X)) ↔ (LocallyConnectedSpace X) :=
    TopologyByExample.OpenExtension.locallyConnectedSpace_iff
-- open-extension-normal: An open extension is normal
example (X : Type u) [TopologicalSpace X] :
    ((NormalSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.normalSpace
-- open-extension-not-cdh: Open extension of a nonempty separable space is not countable dense homogeneous
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TopologicalSpace.SeparableSpace X) → (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension X)) → False) :=
    fun hs h ↦ by let _ := hs; exact TopologyByExample.HomeoGroups.openExtension_not_cdh h
-- open-extension-not-indiscrete: The open extension of a nonempty space is not indiscrete
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((IndiscreteTopology (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_indiscreteTopology
-- open-extension-not-perfectly-normal: The open extension of a nonempty space is not perfectly normal
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((PerfectlyNormalSpace (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_perfectlyNormalSpace
-- open-extension-not-r0: The open extension of a nonempty space is not R₀
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((R0Space (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_r0Space
-- open-extension-not-t1: The open extension of a nonempty space is not T₁
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((T1Space (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_t1Space
-- open-extension-not-totally-separated: The open extension of a nonempty space is not totally separated
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TotallySeparatedSpace (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_totallySeparatedSpace
-- open-extension-not-urysohn: The open extension of a nonempty space is not Urysohn
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((T25Space (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_t25Space
-- open-extension-rigid: An open extension is rigid iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RigidSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.RigidSpace X) :=
    TopologyByExample.HomeoGroups.openExtension_rigid_iff
-- open-extension-scott: An open extension is Scott-topologised iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.ScottTopologySpace X) :=
    TopologyByExample.OpenExtension.scottTopologySpace_iff
-- open-extension-semiregular-subspace: If an open extension is semiregular, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.SemiregularSpace (TopologyByExample.OpenExtension X)) → (TopologyByExample.SemiregularSpace X)) :=
    fun _ ↦ TopologyByExample.OpenExtension.semiregularSpace_of_semiregularSpace
-- open-extension-sequential: Sequentiality and open extensions
example (X : Type u) [TopologicalSpace X] :
    (SequentialSpace (TopologyByExample.OpenExtension X)) ↔ (SequentialSpace X) :=
    TopologyByExample.OpenExtension.sequential_iff
-- open-extension-sequentially-compact: An open extension is sequentially compact
example (X : Type u) [TopologicalSpace X] :
    ((SeqCompactSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.seqCompactSpace
-- open-extension-t0: An open extension is T₀ iff the space is
example (X : Type u) [TopologicalSpace X] :
    (T0Space (TopologyByExample.OpenExtension X)) ↔ (T0Space X) :=
    TopologyByExample.OpenExtension.t0Space_iff
-- open-extension-torsion-homeo: An open extension has a torsion homeomorphism group iff the space does
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.TorsionHomeomorphismGroup X) :=
    TopologyByExample.HomeoGroups.openExtension_torsion_iff
-- open-extension-ultraconnected: An open extension is ultraconnected
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.instUltraconnectedSpace
-- open-extension-weight-at-most-c: Weight at most the continuum and open extensions
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.WeightAtMostContinuum (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.WeightAtMostContinuum X) :=
    TopologyByExample.OpenExtension.weight_iff
-- open-path-components-sequentially-discrete-implies-compact-open-homeo-group: A space that has open path components and is sequentially discrete has a compact-open topological homeomorphism group
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T542 _ _ hn h1 inferInstance)
-- open-path-components-sequentially-discrete-implies-developable: A space that has open path components and is sequentially discrete is developable
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.Develop.Developable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T809 _ _ hn h1 inferInstance)
-- open-path-components-sequentially-discrete-implies-toronto: A space that has open path components and is sequentially discrete is Toronto
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.TorontoSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T537 _ _ h1 inferInstance hn)
-- open-path-components-totally-path-disconnected-implies-discrete: Totally path disconnected spaces with open path components are discrete
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TopologyByExample.TotallyPathDisconnectedSpace X] :
    DiscreteTopology X :=
    Classical.byContradiction (@TopologyByExample.ForbiddenTriples.a2_1 _ _ h1 inferInstance)
-- open-path-components-totally-separated-implies-alpha-3: A space that has open path components and is totally separated is $\alpha_{3}$
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    TopologyByExample.Alpha.Space .three X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T189 _ _ hn h1 inferInstance)
-- open-path-components-totally-separated-implies-collectionwise-hausdorff: A space that has open path components and is totally separated is collectionwise Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    TopologyByExample.CollectionwiseHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T193 _ _ hn h1 inferInstance)
-- open-path-components-totally-separated-implies-not-dowker: A space that has open path components and is totally separated is not a Dowker space
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    ¬(TopologyByExample.DowkerSpace (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T185 _ _ hn h1 inferInstance)
-- open-path-components-totally-separated-implies-scott: A space that has open path components and is totally separated has the Scott topology
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    TopologyByExample.ScottTopologySpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T780 _ _ h1 hn inferInstance)
-- order-convex-components: Maximal convex subsets of a linearly ordered set
noncomputable example := @TopologyByExample.BookOrderTopology.convex_component_spec
assert_standard_axioms TopologyByExample.BookOrderTopology.convex_component_spec
-- ordinal-space-implies-scattered: Ordinal spaces are scattered
example (X : Type u) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] :
    TopologyByExample.ScatteredSpace X :=
    TopologyByExample.scattered_of_ordinal
-- ordinal-space-implies-shrinking: Ordinal spaces are shrinking
example (X : Type u) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] :
    TopologyByExample.ShrinkingSpace X :=
    TopologyByExample.OrdinalTopologySpace.shrinking
-- ordinal-space-implies-strongly-collectionwise-normal: Ordinal spaces are strongly collectionwise normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] :
    TopologyByExample.StronglyCollectionwiseNormalSpace X :=
    TopologyByExample.OrdinalTopologySpace.stronglyCollectionwise
-- ordinal-space-implies-ultranormal: Ordinal spaces are ultranormal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] :
    TopologyByExample.UltranormalSpace X :=
    TopologyByExample.OrdinalTopologySpace.ultranormal
-- ordinal-space-implies-weakly-locally-compact: Ordinal spaces are weakly locally compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.OrdinalTopologySpace.weak
-- ordinal-space-implies-well-based: Ordinal spaces are well-based
example (X : Type u) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] :
    TopologyByExample.RadialMore.WellBased X :=
    TopologyByExample.OrdinalTopologySpace.wellBased
-- ordinal-space-tail-cover: Open covers of tails in ordinal spaces
noncomputable example := @TopologyByExample.OrdinalTopologySpace.tail
assert_standard_axioms TopologyByExample.OrdinalTopologySpace.tail
-- p-space-countably-compact-finite: Countably compact T1 P-spaces are finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [T1Space X] [CountablyCompactSpace X] :
    Finite X :=
    TopologyByExample.PSpace.finite_of_countablyCompactSpace
-- p-space-implies-basically-disconnected: P-spaces are basically disconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
    TopologyByExample.pSpace_basicallyDisconnected
-- p-space-infinite-product-obstruction: Infinite products of nontrivial T1 spaces are not P-spaces
noncomputable example := @TopologyByExample.not_pSpace_pi_infinite
assert_standard_axioms TopologyByExample.not_pSpace_pi_infinite
-- p-space-lindelof-finite-products: Finite products of Lindelöf P-spaces are Lindelöf
noncomputable example := @TopologyByExample.PSpace.lindelofSpace_pi
assert_standard_axioms TopologyByExample.PSpace.lindelofSpace_pi
-- p-space-lindelof-regular: Hausdorff Lindelöf P-spaces are regular
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [T2Space X] [LindelofSpace X] :
    RegularSpace X :=
    TopologyByExample.PSpace.regularSpace_of_lindelofSpace
-- p-space-weakly-locally-compact-discrete: Weakly locally compact T1 P-spaces are discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [T1Space X] [WeaklyLocallyCompactSpace X] :
    DiscreteTopology X :=
    TopologyByExample.PSpace.discreteTopology_of_weaklyLocallyCompactSpace
-- para-lindelof-implies-meta-lindelof: Para-Lindelöf spaces are meta-Lindelöf
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ParaLindelofSpace X] :
    TopologyByExample.MetaLindelofSpace X :=
    TopologyByExample.meta_of_para
-- paracompact-hausdorff-below-measurable-implies-realcompact: Paracompact Hausdorff spaces below every measurable cardinal are realcompact
example (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] [TopologyByExample.BelowMeasurable X] :
    TopologyByExample.RealcompactSpace X :=
    TopologyByExample.realcompactSpace_of_paracompact_of_belowMeasurable inferInstance
-- paracompact-perfectly-normal-implies-hereditarily-paracompact: Paracompactness is hereditary in perfectly normal spaces
example (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [PerfectlyNormalSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.hereditarilyParacompact_of_paracompact_perfectlyNormal
-- parovicenko-characterization: Parovičenko's characterization under CH
noncomputable example := @TopologyByExample.ClopenPatterns.parovicenko_iff
assert_standard_axioms TopologyByExample.ClopenPatterns.parovicenko_iff
-- partition-topology-implies-pseudometrizable: Partition spaces are pseudometrizable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PartitionTopologySpace X] :
    TopologicalSpace.PseudoMetrizableSpace X :=
    TopologyByExample.PartitionTopologySpace.pseudoMetrizable
-- partition-topology-sum: A partition topology is the sum of its indiscrete blocks
noncomputable example := @TopologyByExample.PartitionTopology.blockHomeomorph
assert_standard_axioms TopologyByExample.PartitionTopology.blockHomeomorph
-- partition-topology-weakly-contractible-implies-weakly-lindelof: A space that is a partition space and weakly contractible is weakly Lindelöf
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PartitionTopologySpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.WeaklyLindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T803 _ _ inferInstance h2 hn)
-- path-connected-abelian-fundamental-group-torsion-free-homology-implies-torsion-free-fundamental-group: Torsion-free homology detects torsion-free abelian fundamental groups
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] [TopologyByExample.AbelianFundamentalGroupSpace X] [TopologyByExample.TorsionFreeHomologySpace X] :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X :=
    TopologyByExample.LocalOrderCover.torsionFree_of_abelian
-- path-connected-subspaces-of-biconnected-spaces: Path-connected subspaces of biconnected spaces
noncomputable example := @TopologyByExample.BiconnectedSpace.contractible_subspace
assert_standard_axioms TopologyByExample.BiconnectedSpace.contractible_subspace
-- path-connected-unique-sequential-limits-implies-arc-connected: Erasing loops with unique sequential limits
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    TopologyByExample.InjectivelyPathConnectedSpace X :=
    TopologyByExample.arc_of_us
-- path-connected-weak-hausdorff-implies-embedded-arc-connected: Embedded arcs in weak Hausdorff spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] [TopologyByExample.WeakHausdorffSpace X] :
    TopologyByExample.ArcConnectedSpace X :=
    TopologyByExample.embedded_of_weak
-- path-dispersion-not-locally-path-connected-implies-ultraconnected: Path-connected spaces with dispersion points and no local path connectedness are ultraconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] [TopologyByExample.HasDispersionPoint X] (h3 : ¬(LocallyPathConnectedSpace X)) :
    TopologyByExample.UltraconnectedSpace X :=
    TopologyByExample.ultraconnectedSpace_of_path_dispersion_not_locallyPathConnected h3
-- pathless-cone-cardinality: A lexicographic cone over a space of at least continuum cardinality has the cardinality of the space
noncomputable example := @TopologyByExample.PathlessCone.cardinal_eq_of_continuum_le
assert_standard_axioms TopologyByExample.PathlessCone.cardinal_eq_of_continuum_le
-- pathless-cone-completely-regular-reflection: Completely regular uniform cones with lexicographic height have completely regular bases
example (X : Type u) [TopologicalSpace X] :
    ((CompletelyRegularSpace (TopologyByExample.PathlessCone X)) → (CompletelyRegularSpace X)) :=
    fun _ ↦ TopologyByExample.PathlessCone.completelyRegularSpace_of
-- pathless-cone-completely-regular: Uniform cones with lexicographic height preserve complete regularity
example (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] :
    CompletelyRegularSpace (TopologyByExample.PathlessCone X) :=
    inferInstance
-- pathless-cone-countably-metacompact-reflection: Countable metacompactness of a lexicographic cone passes to its original space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.CountablyMetacompactSpace (TopologyByExample.PathlessCone X)) → (TopologyByExample.CountablyMetacompactSpace X)) :=
    fun h ↦ by let := h; exact TopologyByExample.PathlessCone.countablyMetacompactSpace_of
-- pathless-cone-isolated-point-second-category: A lexicographic cone over a space with an isolated point is of second category
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasIsolatedPoint X) → (¬ IsMeagre (Set.univ : Set (TopologyByExample.PathlessCone X)))) :=
    fun h ↦ by let := h; exact TopologyByExample.PathlessCone.not_isMeagre_univ_of_hasIsolatedPoint
-- pathless-cone-locally-connected: Uniform cones with lexicographic height preserve local connectedness
example (X : Type u) [TopologicalSpace X] :
    ((LocallyConnectedSpace X) → (LocallyConnectedSpace (TopologyByExample.PathlessCone X))) :=
    fun _ ↦ TopologyByExample.PathlessCone.locallyConnectedSpace
-- pathless-cone-normal-reflection: Normality of a lexicographic cone forces countable paracompactness of its original space
example (X : Type u) [TopologicalSpace X] :
    ((NormalSpace (TopologyByExample.PathlessCone X)) → (TopologyByExample.CountablyParacompactSpace X)) :=
    fun h ↦ by let := h; exact TopologyByExample.PathlessCone.countablyParacompactSpace_of_normalSpace
-- pathless-cone-regular: Uniform cones with lexicographic height and regularity
example (X : Type u) [TopologicalSpace X] :
    ((RegularSpace X) → (RegularSpace (TopologyByExample.PathlessCone X))) ∧ ((RegularSpace (TopologyByExample.PathlessCone X)) → (RegularSpace X)) :=
    ⟨fun _ ↦ TopologyByExample.PathlessCone.regularSpace, fun _ ↦ TopologyByExample.PathlessCone.regularSpace_of⟩
-- pathless-cone-t1: Uniform cones with lexicographic height and T₁
example (X : Type u) [TopologicalSpace X] :
    ((T1Space X) → (T1Space (TopologyByExample.PathlessCone X))) ∧ ((T1Space (TopologyByExample.PathlessCone X)) → (T1Space X)) :=
    ⟨fun _ ↦ TopologyByExample.PathlessCone.t1Space, fun _ ↦ TopologyByExample.PathlessCone.t1Space_of⟩
-- pathless-cone-t2-reflection: Hausdorff uniform cones with lexicographic height have Hausdorff bases
example (X : Type u) [TopologicalSpace X] :
    ((T2Space (TopologyByExample.PathlessCone X)) → (T2Space X)) :=
    fun _ ↦ TopologyByExample.PathlessCone.t2Space_of
-- pathless-cone-t2: Uniform cones with lexicographic height preserve the Hausdorff property
example (X : Type u) [TopologicalSpace X] [T2Space X] :
    T2Space (TopologyByExample.PathlessCone X) :=
    inferInstance
-- perfectly-normal-iff-normal-closed-g-delta: A space is perfectly normal iff it is normal and its closed sets are $G_\delta$ sets
noncomputable example := @TopologyByExample.perfectlyNormalSpace_iff
assert_standard_axioms TopologyByExample.perfectlyNormalSpace_iff
-- perfectly-normal-implies-countably-paracompact: Perfectly normal spaces are countably paracompact
example (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
    TopologyByExample.countablyParacompactSpace_of_perfectlyNormalSpace
-- perfectly-normal-not-anticompact-implies-has-nontrivial-convergent-sequence: Perfectly normal, not Anticompact implies Has a nontrivial convergent sequence
example (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] (h2 : ¬(TopologyByExample.AnticompactSpace X)) :
    TopologyByExample.HasNontrivialConvergentSequence X :=
    TopologyByExample.hasNontrivialConvergentSequence_of_not_anticompactSpace h2
-- perfectly-normal-t1-implies-gdelta-points: Perfectly normal T₁ spaces have $G_\delta$ points
example (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] [T1Space X] :
    ∀ x : X, IsGδ ({x} : Set X) :=
    TopologyByExample.gdeltaPoints_of_perfectlyNormal
-- perfectly-normal-t1-implies-t1: Every space that is perfectly normal T₁ is T₁
example (X : Type u) [TopologicalSpace X] (h1 : PerfectlyNormalSpace X ∧ T1Space X) :
    T1Space X :=
    TopologyByExample.PropertyCombinations.PerfectlyNormalT1.toT1 h1
-- perfectly-normal-t1-sigma-locally-compact-implies-not-cardinality-2-to-c: A space that is perfectly normal T₁ and σ-locally compact does not have cardinality equal to $2^{\mathfrak c}$
example (X : Type u) [TopologicalSpace X] (h1 : PerfectlyNormalSpace X ∧ T1Space X) (h2 : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T639 _ _ hn h1 h2)
-- perfectly-normal-t1-spectral-implies-not-cardinality-2-to-c: A space that is perfectly normal T₁ and spectral does not have cardinality equal to $2^{\mathfrak c}$
example (X : Type u) [TopologicalSpace X] (h1 : PerfectlyNormalSpace X ∧ T1Space X) [SpectralSpace X] :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T837 _ _ hn h1 inferInstance)
-- pfa-compact-t2-countably-tight-weight-at-most-c-implies-card-at-most-c: Under $\mathsf{PFA}$, countably tight compact Hausdorff spaces of weight at most $\mathfrak{c}$ have cardinality at most $\mathfrak{c}$
noncomputable example := @TopologyByExample.CompactHausdorff.pfa_compact_t2_countablyTight_weightAtMostContinuum_cardAtMostContinuum
assert_standard_axioms TopologyByExample.CompactHausdorff.pfa_compact_t2_countablyTight_weightAtMostContinuum_cardAtMostContinuum
-- plane-embedded-arcs: Embedded arcs in a product with the plane
noncomputable example := @TopologyByExample.EmbeddedArcs.plane
assert_standard_axioms TopologyByExample.EmbeddedArcs.plane
-- plane-horizontal-vertical-baire: A topology on the plane finer than the Euclidean one, in which horizontal and vertical lines are continuous, is Baire
noncomputable example := @TopologyByExample.baireSpace_of_continuous_horizontal_vertical
assert_standard_axioms TopologyByExample.baireSpace_of_continuous_horizontal_vertical
-- point-star-finite-generation: Finite generation of homology in a star forces vanishing on each branch
noncomputable example := @TopologyByExample.PointStar.trivial_of_finite
assert_standard_axioms TopologyByExample.PointStar.trivial_of_finite
-- point-star-retract: Every branch is a retract of the star
noncomputable example := @TopologyByExample.PointStar.leftInverse
assert_standard_axioms TopologyByExample.PointStar.leftInverse
-- point-star-vanishing: Vanishing of homology in a star of pointed copies
noncomputable example := @TopologyByExample.PointStar.vanish
assert_standard_axioms TopologyByExample.PointStar.vanish
-- pointwise-function-space-reflects-functionally-hausdorff: A functionally Hausdorff pointwise function space on a nonempty domain has a functionally Hausdorff target
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.PointwiseFunctionSpace X Y)) → (TopologyByExample.FunctionallyHausdorffSpace Y)) :=
    TopologyByExample.PointwiseFunctionSpace.reflectFunctionallyHausdorffSpace
-- pointwise-function-space-reflects-sober: A sober pointwise function space on a nonempty domain has a sober target
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((TopologyByExample.SoberSpace (TopologyByExample.PointwiseFunctionSpace X Y)) → (TopologyByExample.SoberSpace Y)) :=
    TopologyByExample.PointwiseFunctionSpace.reflectSoberSpace
-- pointwise-function-space-reflects-t0: A T₀ pointwise function space on a nonempty domain has a T₀ target
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((T0Space (TopologyByExample.PointwiseFunctionSpace X Y)) → (T0Space Y)) :=
    TopologyByExample.PointwiseFunctionSpace.reflectT0Space
-- pointwise-function-space-reflects-t2: A Hausdorff pointwise function space on a nonempty domain has a Hausdorff target
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((T2Space (TopologyByExample.PointwiseFunctionSpace X Y)) → (T2Space Y)) :=
    TopologyByExample.PointwiseFunctionSpace.reflectT2Space
-- pointwise-function-space-regular: Pointwise function space into a regular space is regular
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((RegularSpace Y) → (RegularSpace (TopologyByExample.PointwiseFunctionSpace X Y))) :=
    TopologyByExample.PointwiseFunctionSpace.regularSpace
-- pointwise-function-space-t1: Pointwise function space into a $T_1$ space is $T_1$
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((T1Space Y) → (T1Space (TopologyByExample.PointwiseFunctionSpace X Y))) :=
    TopologyByExample.PointwiseFunctionSpace.t1Space
-- polish-biconnected-implies-countable-dispersion-set: Polish biconnected spaces have countable dispersion sets
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.BiconnectedSpace X] :
    TopologyByExample.HasCountableDispersionSet X :=
    TopologyByExample.hasCountableDispersionSet_of_polishSpace_biconnected
-- polish-zero-dimensional-implies-ultranormal: A space that is Polish and zero-dimensional is ultranormal
example (X : Type u) [TopologicalSpace X] (h1 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) [ZeroDimensionalSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T340 _ _ h1 hn inferInstance)
-- prime-open-filters-reflect-abelian-fundamental-group: Prime filters of open sets reflect abelian fundamental groups on compact Hausdorff spaces
example (X : Type u) [TopologicalSpace X] :
    ((CompactSpace X) → (T2Space X) → (TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.OpenSpectrum X)) → (TopologyByExample.AbelianFundamentalGroupSpace X)) :=
    @TopologyByExample.OpenSpectrum.abelian X _
-- product-cardinality-2-to-c-right: A product of cardinality two to the continuum
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((Cardinal.mk X ≤ 2 ^ Cardinal.continuum) → (Cardinal.mk Y = 2 ^ Cardinal.continuum) → (Cardinal.mk (X × Y) = 2 ^ Cardinal.continuum)) :=
    fun h k ↦ TopologyByExample.powerContinuum_prod h k
-- product-cardinality-at-most-2-to-c-reflects: Nonempty products reflect cardinality at most $2^{\mathfrak{c}}$
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (Cardinal.mk (X × Y) ≤ 2 ^ Cardinal.continuum) ↔ (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∧ (Cardinal.mk Y ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.GapTransfers.cardinalityAtMostTwoToContinuum_prod_iff
-- product-cardinality-at-most-2-to-c: A product of two nonempty spaces has cardinality at most $2^{\mathfrak{c}}$ iff both factors do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (Cardinal.mk (X × Y) ≤ 2 ^ Cardinal.continuum) ↔ (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∧ (Cardinal.mk Y ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.CoreCardinalityTransfers.cardinalityAtMostTwoToContinuum_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (h1 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum) (h2 : Cardinal.mk Y ≤ 2 ^ Cardinal.continuum) :
    Cardinal.mk (X × Y) ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.CoreCardinalityTransfers.cardinalityAtMostTwoToContinuum_prod_univ h1 h2
-- product-cardinality-at-most-c: A product of two nonempty spaces has cardinality at most the continuum iff both factors do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (Cardinal.mk (X × Y) ≤ Cardinal.continuum) ↔ (Cardinal.mk X ≤ Cardinal.continuum) ∧ (Cardinal.mk Y ≤ Cardinal.continuum) :=
    TopologyByExample.CompactHausdorff.cardinalityAtMostContinuum_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (h1 : Cardinal.mk X ≤ Cardinal.continuum) (h2 : Cardinal.mk Y ≤ Cardinal.continuum) :
    Cardinal.mk (X × Y) ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.cardinalityAtMostContinuum_prod h1 h2
-- product-cardinality-c-right-smaller-other: A smaller nonempty factor preserves continuum cardinality in the product (right)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((Cardinal.mk X < Cardinal.continuum) → (Cardinal.mk Y = Cardinal.continuum) → (Cardinal.mk (X × Y) = Cardinal.continuum)) :=
    TopologyByExample.ExactCardinalityTransfers.prod_right_less
-- product-cardinality-c: Finite products preserve continuum cardinality
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (h1 : Cardinal.mk X = Cardinal.continuum) (h2 : Cardinal.mk Y = Cardinal.continuum) :
    Cardinal.mk (X × Y) = Cardinal.continuum :=
    TopologyByExample.ExactCardinalityTransfers.prod h1 h2
-- product-closed-discrete-continuum: Products with a closed point preserve closed discrete subsets of cardinality $\mathfrak{c}$
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → (TopologyByExample.HasClosedPoint Y) → (∃ s : Set (X × Y), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s)) ∧ ((TopologyByExample.HasClosedPoint X) → (∃ s : Set Y, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → (∃ s : Set (X × Y), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s)) :=
    ⟨fun h1 h2 ↦ (let _ := h2; TopologyByExample.GapTransfers.closedDiscreteContinuum_prod_left h1), fun h1 h2 ↦ (let _ := h1; TopologyByExample.GapTransfers.closedDiscreteContinuum_prod_right h2)⟩
-- product-compact-perfectly-normal-second-countable-second: Compact perfectly normal products with a second-countable second factor
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((CompactSpace X) → (T2Space X) → (PerfectlyNormalSpace X) → (CompactSpace Y) → (T2Space Y) → (PerfectlyNormalSpace Y) → (SecondCountableTopology Y) → (PerfectlyNormalSpace (X × Y))) :=
    fun _ _ _ _ _ _ _ ↦ TopologyByExample.perfectlyNormalSpace_prod_of_secondCountable_right
-- product-completely-normal-compact-t1-infinite: If a product with an infinite compact T₁ factor is completely normal, the other factor is perfectly normal
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((CompactSpace Y) → (T1Space Y) → (CompletelyNormalSpace (X × Y)) → (Finite Y) ∨ (PerfectlyNormalSpace X)) ∧ ((CompactSpace X) → (T1Space X) → (CompletelyNormalSpace (X × Y)) → (Finite X) ∨ (PerfectlyNormalSpace Y)) :=
    ⟨fun h1 h2 h3 ↦ by_cases Or.inl fun hinf ↦ Or.inr (by let := h1; let := h2; let := h3; exact TopologyByExample.CompactHausdorff.product_completelyNormal_compact_t1_infinite_perfectlyNormal hinf), fun h1 h2 h3 ↦ by_cases Or.inl fun hinf ↦ Or.inr (by let := h1; let := h2; let : CompletelyNormalSpace (Y × X) := (TopologyByExample.Homeomorph.completelyNormalSpace_iff (Homeomorph.prodComm X Y)).mp h3; exact TopologyByExample.CompactHausdorff.product_completelyNormal_compact_t1_infinite_perfectlyNormal hinf)⟩
-- product-completely-normal-second-factor: If a product is completely normal and its first factor is nonempty, its second factor is completely normal
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((CompletelyNormalSpace (X × Y)) → (CompletelyNormalSpace Y)) :=
    fun _ ↦ TopologyByExample.completelyNormalSpace_of_completelyNormalSpace_prod_right (X := X)
-- product-countable-chain-condition-first-factor: If a product satisfies the countable chain condition and its second factor is nonempty, its first factor satisfies it
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((∀ S : Set (Set (X × Y)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) :=
    TopologyByExample.ccc_of_ccc_prod_left
-- product-countable-chain-condition-second-factor: If a product satisfies the countable chain condition and its first factor is nonempty, its second factor satisfies it
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((∀ S : Set (Set (X × Y)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) :=
    TopologyByExample.ccc_of_ccc_prod_right
-- product-countable-dimensional-reflects: A nonempty product is countable-dimensional only if both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.CountableDimensionalSpace (X × Y)) → (TopologyByExample.CountableDimensionalSpace X)) ∧ ((TopologyByExample.CountableDimensionalSpace (X × Y)) → (TopologyByExample.CountableDimensionalSpace Y)) :=
    ⟨fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.prod_not_countableDimensional_of_left hX h, fun h ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_countableDimensional_of_right hY h⟩
-- product-countably-compact-first-factor: If a product is countably compact and its second factor is nonempty, its first factor is countably compact
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((CountablyCompactSpace (X × Y)) → (CountablyCompactSpace X)) :=
    fun _ ↦ TopologyByExample.countablyCompactSpace_of_prod_left (Y := Y)
-- product-countably-metacompact-compact-factor: Countable metacompactness with a compact factor
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.CountablyMetacompactSpace X) → (CompactSpace Y) → (TopologyByExample.CountablyMetacompactSpace (X × Y))) ∧ ((CompactSpace X) → (TopologyByExample.CountablyMetacompactSpace Y) → (TopologyByExample.CountablyMetacompactSpace (X × Y))) :=
    ⟨fun _ _ ↦ TopologyByExample.countablyMetacompactSpace_prod_compact, fun _ _ ↦ TopologyByExample.countablyMetacompactSpace_compact_prod⟩
-- product-countably-paracompact-second-factor: A countably paracompact product has a countably paracompact second factor if the first is nonempty
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((TopologyByExample.CountablyParacompactSpace (X × Y)) → (TopologyByExample.CountablyParacompactSpace Y)) :=
    TopologyByExample.countablyParacompactSpace_of_countablyParacompactSpace_prod_right
-- product-cozero-complemented-second-factor: Cozero complementation passes to the second factor if the first is nonempty and separable
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((TopologyByExample.CozeroComplementedSpace (X × Y)) → (TopologicalSpace.SeparableSpace X) → (TopologyByExample.CozeroComplementedSpace Y)) :=
    fun h _ ↦ TopologyByExample.CozeroComplementedSpace.snd h
-- product-dimension-discrete-or-compact-zd: Dimension of products with discrete or compact zero-dimensional factors
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((DiscreteTopology X) → (TopologyByExample.DimAtMostOneSpace Y) → (TopologyByExample.DimAtMostOneSpace (X × Y))) ∧ ((DiscreteTopology X) → (TopologyByExample.FiniteDimensionalSpace Y) → (TopologyByExample.FiniteDimensionalSpace (X × Y))) ∧ ((CompactSpace X) → (ZeroDimensionalSpace X) → (CompactSpace Y) → (TopologyByExample.DimAtMostOneSpace Y) → (TopologyByExample.DimAtMostOneSpace (X × Y))) ∧ ((CompactSpace X) → (ZeroDimensionalSpace X) → (CompactSpace Y) → (TopologyByExample.FiniteDimensionalSpace Y) → (TopologyByExample.FiniteDimensionalSpace (X × Y))) :=
    ⟨fun h1 h2 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.prod_dimAtMostOne_of_discrete, fun h1 h2 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.prod_finiteDimensional_of_discrete, fun h1 h2 h3 h4 ↦ by let := h1; let := h2; let := h3; let := h4; exact TopologyByExample.PolishSpaces.prod_dimAtMostOne_of_compact_zeroDimensional_compact, fun h1 h2 h3 h4 ↦ by let := h1; let := h2; let := h3; let := h4; exact TopologyByExample.PolishSpaces.prod_finiteDimensional_of_compact_zeroDimensional_compact⟩
-- product-discrete-first-factor: If a product is discrete and its second factor is nonempty, its first factor is discrete
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((DiscreteTopology (X × Y)) → (DiscreteTopology X)) :=
    fun _ ↦ TopologyByExample.discreteTopology_of_prod_left (Y := Y)
-- product-discrete-second-factor: If a product is discrete and its first factor is nonempty, its second factor is discrete
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((DiscreteTopology (X × Y)) → (DiscreteTopology Y)) :=
    fun _ ↦ TopologyByExample.discreteTopology_of_prod_right (X := X)
-- product-embeds-in-w-group: Products of two spaces embeddable in topological $W$-groups embed in topological $W$-groups
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.EmbedsInWGroup X) → (TopologyByExample.EmbedsInWGroup Y) → (TopologyByExample.EmbedsInWGroup (X × Y))) :=
    TopologyByExample.EmbedsInWGroup.prod
-- product-finite-fundamental-group: A product of nonempty spaces has finite fundamental group iff both factors do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.FiniteFundamentalGroupSpace (X × Y)) ↔ (TopologyByExample.FiniteFundamentalGroupSpace X) ∧ (TopologyByExample.FiniteFundamentalGroupSpace Y) :=
    TopologyByExample.CWComplexes.prod_finiteFundamentalGroup_iff
-- product-finite-homeo-reflects: Product of nonempty spaces reflects finite homeomorphism group
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.FiniteHomeomorphismGroup (X × Y)) → (TopologyByExample.FiniteHomeomorphismGroup X)) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (X × Y)) → (TopologyByExample.FiniteHomeomorphismGroup Y)) :=
    ⟨fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_finiteHomeo_reflects (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_finiteHomeo_reflects (X := X) (Y := Y)).2)⟩
-- product-finitely-many-orbits: A product of spaces with finitely many orbits has finitely many orbits
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.FinitelyManyOrbitsSpace X] [TopologyByExample.FinitelyManyOrbitsSpace Y] :
    TopologyByExample.FinitelyManyOrbitsSpace (X × Y) :=
    TopologyByExample.HomeoGroups.prod_finitelyManyOrbits
-- product-first-countable-not-completely-normal: A nondiscrete first-countable factor obstructs complete normality
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((T1Space Y) → (FirstCountableTopology Y) → (CompletelyNormalSpace (X × Y)) → (PerfectlyNormalSpace X) ∨ (DiscreteTopology Y)) ∧ ((T1Space X) → (FirstCountableTopology X) → (CompletelyNormalSpace (X × Y)) → (PerfectlyNormalSpace Y) ∨ (DiscreteTopology X)) :=
    ⟨fun _ _ h ↦ by
  by_contra! hbad
  exact TopologyByExample.not_completelyNormalSpace_prod_of_firstCountable hbad.1 hbad.2 h,
 fun _ _ h ↦ by
  by_contra! hbad
  exact TopologyByExample.not_completelyNormalSpace_prod_of_firstCountable_left hbad.1 hbad.2 h⟩
-- product-fully-t4-second-factor: A fully T₄ product with nonempty first factor has fully T₄ second factor
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((TopologyByExample.FullyT4Space (X × Y)) → (TopologyByExample.FullyT4Space Y)) :=
    fun _ ↦ TopologyByExample.fullyT4Space_of_prod_right (X := X)
-- product-gdelta-space-second-countable: Products of $G_\delta$ spaces with a second countable factor
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.GDeltaSpace X) → (TopologyByExample.GDeltaSpace Y) → (SecondCountableTopology Y) → (TopologyByExample.GDeltaSpace (X × Y))) ∧ ((TopologyByExample.GDeltaSpace X) → (TopologyByExample.GDeltaSpace Y) → (SecondCountableTopology X) → (TopologyByExample.GDeltaSpace (X × Y))) :=
    TopologyByExample.GDeltaSpace.product_second
-- product-h-space: A product admits an H-space structure iff both factors do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.AdmitsHSpaceStructure (X × Y)) ↔ (TopologyByExample.AdmitsHSpaceStructure X) ∧ (TopologyByExample.AdmitsHSpaceStructure Y) :=
    TopologyByExample.CWComplexes.prod_admitsHSpaceStructure_iff
-- product-has-countable-dispersion-set-factors: Products of nonempty spaces reflect having a countable dispersion set
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.HasCountableDispersionSet (X × Y)) → (TopologyByExample.HasCountableDispersionSet X)) ∧ ((TopologyByExample.HasCountableDispersionSet (X × Y)) → (TopologyByExample.HasCountableDispersionSet Y)) :=
    ⟨fun h ↦ @TopologyByExample.CoreProductTransfers.hasCountableDispersionSet_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.CoreProductTransfers.hasCountableDispersionSet_of_prod_right X Y _ _ _ h⟩
-- product-hereditarily-separable-factors: Products of nonempty spaces reflect hereditary separability
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.HereditarilySeparableSpace (X × Y)) → (TopologyByExample.HereditarilySeparableSpace X)) ∧ ((TopologyByExample.HereditarilySeparableSpace (X × Y)) → (TopologyByExample.HereditarilySeparableSpace Y)) :=
    ⟨fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.product_hereditarilySeparable_left (Y := Y), fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.product_hereditarilySeparable_right (X := X)⟩
-- product-hyperconnected: A product of two nonempty spaces is hyperconnected iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (PreirreducibleSpace (X × Y)) ↔ (PreirreducibleSpace X) ∧ (PreirreducibleSpace Y) :=
    TopologyByExample.preirreducibleSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [PreirreducibleSpace X] [PreirreducibleSpace Y] :
    PreirreducibleSpace (X × Y) :=
    inferInstance
-- product-indiscrete-completely-normal: A product with a nonempty indiscrete second factor is completely normal iff the first factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((IndiscreteTopology Y) → (CompletelyNormalSpace X) → (CompletelyNormalSpace (X × Y))) ∧ ((IndiscreteTopology Y) → (CompletelyNormalSpace (X × Y)) → (CompletelyNormalSpace X)) :=
    ⟨fun _ ↦ TopologyByExample.completelyNormalSpace_prod_iff_of_indiscreteTopology.2, fun _ ↦ TopologyByExample.completelyNormalSpace_prod_iff_of_indiscreteTopology.1⟩
-- product-indiscrete-factor-open-sets: The open sets of a product with an indiscrete second factor
noncomputable example := @TopologyByExample.isOpen_prod_iff_of_indiscreteTopology
assert_standard_axioms TopologyByExample.isOpen_prod_iff_of_indiscreteTopology
-- product-indiscrete-left-limit-point-compact: A product with an indiscrete first factor of at least two points is limit point compact
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((IndiscreteTopology X) → (Subsingleton X) ∨ (∀ s : Set (X × Y), s.Infinite → ∃ x, AccPt x (𝓟 s))) :=
    fun _ ↦ TopologyByExample.SatX1.subsingleton_or_limitPointCompact_prod_of_indiscreteTopology_left
-- product-indiscrete-left-paracompact: A product with a nonempty indiscrete first factor is paracompact iff the second factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((IndiscreteTopology X) → (ParacompactSpace Y) → (ParacompactSpace (X × Y))) ∧ ((IndiscreteTopology X) → (ParacompactSpace (X × Y)) → (ParacompactSpace Y)) :=
    ⟨fun _ ↦ TopologyByExample.paracompactSpace_prod_iff_of_indiscreteTopology_left.2, fun _ ↦ TopologyByExample.paracompactSpace_prod_iff_of_indiscreteTopology_left.1⟩
-- product-indiscrete-locally-arc-connected: Products with an indiscrete first factor preserve local arc connectedness under arc connectedness
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial Y] :
    ((TopologyByExample.InjectivelyPathConnectedSpace Y) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace Y) → (IndiscreteTopology X) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace (X × Y))) :=
    fun _ _ _ ↦ TopologyByExample.locallyInjectivelyPathConnectedSpace_indiscrete_prod_injectivelyPathConnected
-- product-indiscrete-paracompact: A product with a nonempty indiscrete second factor is paracompact iff the first factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((IndiscreteTopology Y) → (ParacompactSpace X) → (ParacompactSpace (X × Y))) ∧ ((IndiscreteTopology Y) → (ParacompactSpace (X × Y)) → (ParacompactSpace X)) :=
    ⟨fun _ ↦ TopologyByExample.paracompactSpace_prod_iff_of_indiscreteTopology.2, fun _ ↦ TopologyByExample.paracompactSpace_prod_iff_of_indiscreteTopology.1⟩
-- product-k2-hausdorff: A product of two k₂-Hausdorff spaces is k₂-Hausdorff
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.CompactTests.KTwoHausdorff X] [TopologyByExample.CompactTests.KTwoHausdorff Y] :
    TopologyByExample.CompactTests.KTwoHausdorff (X × Y) :=
    TopologyByExample.SatX1.kTwoHausdorff_prod
-- product-large-indiscrete-locally-path-connected: A large indiscrete space times a locally path connected space is locally arc connected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((LocallyPathConnectedSpace Y) → (IndiscreteTopology X) → (Cardinal.mk X < Cardinal.continuum) ∨ (TopologyByExample.LocallyInjectivelyPathConnectedSpace (X × Y))) :=
    fun _ _ ↦ by
  by_cases h : Cardinal.mk X < Cardinal.continuum
  · exact Or.inl h
  · exact Or.inr (TopologyByExample.locallyInjectivelyPathConnectedSpace_indiscrete_prod_of_not_small h)
-- product-locally-arc-connected-indiscrete: Products with an indiscrete second factor preserve local arc connectedness under arc connectedness
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial X] :
    ((TopologyByExample.InjectivelyPathConnectedSpace X) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace X) → (IndiscreteTopology Y) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace (X × Y))) :=
    fun _ _ _ ↦ TopologyByExample.locallyInjectivelyPathConnectedSpace_injectivelyPathConnected_prod_indiscrete
-- product-locally-arc-connected: The product of two locally arc connected spaces is locally arc connected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace Y] :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace (X × Y) :=
    inferInstance
-- product-locally-compact-factors: Products of nonempty spaces reflect local compactness
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((LocallyCompactSpace (X × Y)) → (LocallyCompactSpace X)) ∧ ((LocallyCompactSpace (X × Y)) → (LocallyCompactSpace Y)) :=
    ⟨fun h ↦ (TopologyByExample.locallyCompactSpace_prod_iff.1 h).1, fun h ↦ (TopologyByExample.locallyCompactSpace_prod_iff.1 h).2⟩
-- product-locally-compact: A product of two locally compact spaces is locally compact
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [LocallyCompactSpace X] [LocallyCompactSpace Y] :
    LocallyCompactSpace (X × Y) :=
    inferInstance
-- product-locally-connected: A product of two nonempty spaces is locally connected iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (LocallyConnectedSpace (X × Y)) ↔ (LocallyConnectedSpace X) ∧ (LocallyConnectedSpace Y) :=
    TopologyByExample.locallyConnectedSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [LocallyConnectedSpace X] [LocallyConnectedSpace Y] :
    LocallyConnectedSpace (X × Y) :=
    inferInstance
-- product-noetherian: A product of two nonempty spaces is Noetherian iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologicalSpace.NoetherianSpace (X × Y)) ↔ (TopologicalSpace.NoetherianSpace X) ∧ (TopologicalSpace.NoetherianSpace Y) :=
    TopologyByExample.noetherianSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace.NoetherianSpace X] [TopologicalSpace.NoetherianSpace Y] :
    TopologicalSpace.NoetherianSpace (X × Y) :=
    inferInstance
-- product-normal-second-factor: If a product is normal and its first factor is nonempty, its second factor is normal
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((NormalSpace (X × Y)) → (NormalSpace Y)) :=
    fun _ ↦ TopologyByExample.normalSpace_of_normalSpace_prod_right (X := X)
-- product-not-has-countable-dispersion-set-left: A product of an uncountable space with a non-totally-disconnected space has no countable dispersion set
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasCountableDispersionSet (X × Y)) → (Countable X) ∨ (TotallyDisconnectedSpace Y)) :=
    fun h ↦ Classical.byContradiction fun h' ↦ TopologyByExample.SizeThreeGapResolutions.not_hasCountableDispersionSet_prod_left (not_or.mp h').1 (not_or.mp h').2 h
-- product-not-linearly-orderable: Products of non-metrizable separable compacta with infinite countable compacta are not linearly orderable
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((CompactSpace X) → (T2Space X) → (TopologicalSpace.SeparableSpace X) → (CompactSpace Y) → (T2Space Y) → (Countable Y) → (∃ o : LinearOrder (X × Y), @OrderTopology (X × Y) _ o.toPreorder) → (TopologicalSpace.MetrizableSpace X) ∨ (Finite Y)) ∧ ((CompactSpace X) → (T2Space X) → (Countable X) → (CompactSpace Y) → (T2Space Y) → (TopologicalSpace.SeparableSpace Y) → (∃ o : LinearOrder (X × Y), @OrderTopology (X × Y) _ o.toPreorder) → (Finite X) ∨ (TopologicalSpace.MetrizableSpace Y)) :=
    ⟨fun h1 _ h3 h4 h5 h6 hlo ↦ Classical.byContradiction fun h ↦ @TopologyByExample.CompactHausdorff.product_not_linearlyOrderable_left _ _ _ _ h1 h3 (fun hm ↦ h (Or.inl hm)) h4 h5 h6 (fun hf ↦ h (Or.inr hf)) hlo, fun h1 h2 h3 h4 _ h6 hlo ↦ Classical.byContradiction fun h ↦ @TopologyByExample.CompactHausdorff.product_not_linearlyOrderable_right _ _ _ _ h1 h2 h3 (fun hf ↦ h (Or.inl hf)) h4 h6 (fun hm ↦ h (Or.inr hm)) hlo⟩
-- product-omega-bounded-iff: ω-boundedness and products
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (∀ s : Set (X × Y), s.Countable → IsCompact (closure s)) ↔ (∀ s : Set X, s.Countable → IsCompact (closure s)) ∧ (∀ s : Set Y, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.Factors.Product.omega_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (h1 : ∀ s : Set X, s.Countable → IsCompact (closure s)) (h2 : ∀ s : Set Y, s.Countable → IsCompact (closure s)) :
    ∀ s : Set (X × Y), s.Countable → IsCompact (closure s) :=
    TopologyByExample.Factors.Product.omegaBounded h1 h2
-- product-p-space-reflection: The P-space property reflected by products
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.PSpace (X × Y)) → (TopologyByExample.PSpace X)) ∧ ((TopologyByExample.PSpace (X × Y)) → (TopologyByExample.PSpace Y)) :=
    ⟨fun _ ↦ (TopologyByExample.Factors.Product.pSpace (X := X) (Y := Y)).1, fun _ ↦ (TopologyByExample.Factors.Product.pSpace (X := X) (Y := Y)).2⟩
-- product-perfectly-normal-first-factor: If a product is perfectly normal and its second factor is nonempty, its first factor is perfectly normal
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((PerfectlyNormalSpace (X × Y)) → (PerfectlyNormalSpace X)) :=
    fun _ ↦ TopologyByExample.perfectlyNormalSpace_of_perfectlyNormalSpace_prod_left (Y := Y)
-- product-pseudonormal-closed-point-reflects: A product reflects pseudonormality to a factor when the other factor has a closed point
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.PseudonormalSpace (X × Y)) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.PseudonormalSpace X)) ∧ ((TopologyByExample.PseudonormalSpace (X × Y)) → (TopologyByExample.HasClosedPoint X) → (TopologyByExample.PseudonormalSpace Y)) :=
    ⟨fun _ _ ↦ TopologyByExample.SatX1.pseudonormal_of_prod_left (X := X) (Y := Y), fun _ _ ↦ TopologyByExample.SatX1.pseudonormal_of_prod_right (X := X) (Y := Y)⟩
-- product-scattered: A product of two nonempty spaces is scattered iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.ScatteredSpace (X × Y)) ↔ (TopologyByExample.ScatteredSpace X) ∧ (TopologyByExample.ScatteredSpace Y) :=
    TopologyByExample.scatteredSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.ScatteredSpace X] [TopologyByExample.ScatteredSpace Y] :
    TopologyByExample.ScatteredSpace (X × Y) :=
    inferInstance
-- product-scott-transfers: Scott topology of products with a finite factor and reflection onto factors
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.ScottTopologySpace (X × Y)) → (TopologyByExample.ScottTopologySpace X)) ∧ ((TopologyByExample.ScottTopologySpace (X × Y)) → (TopologyByExample.ScottTopologySpace Y)) ∧ ((TopologyByExample.ScottTopologySpace X) → (Finite Y) → (TopologyByExample.ScottTopologySpace (X × Y))) ∧ ((Finite X) → (TopologyByExample.ScottTopologySpace Y) → (TopologyByExample.ScottTopologySpace (X × Y))) :=
    ⟨fun h ↦ @TopologyByExample.scottTopologySpace_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.scottTopologySpace_of_prod_right X Y _ _ _ h, fun h₁ h₂ ↦ @TopologyByExample.scottTopologySpace_prod_of_finite_right X Y _ _ h₁ h₂, fun h₁ h₂ ↦ @TopologyByExample.scottTopologySpace_prod_of_finite_left X Y _ _ h₁ h₂⟩
-- product-second-countable-first-factor: If a product is second countable and its second factor is nonempty, its first factor is second countable
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((SecondCountableTopology (X × Y)) → (SecondCountableTopology X)) :=
    fun _ ↦ TopologyByExample.secondCountableTopology_of_prod_left (Y := Y)
-- product-second-countable-second-factor: If a product is second countable and its first factor is nonempty, its second factor is second countable
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((SecondCountableTopology (X × Y)) → (SecondCountableTopology Y)) :=
    fun _ ↦ TopologyByExample.secondCountableTopology_of_prod_right (X := X)
-- product-semiregular: A product of two nonempty spaces is semiregular iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.SemiregularSpace (X × Y)) ↔ (TopologyByExample.SemiregularSpace X) ∧ (TopologyByExample.SemiregularSpace Y) :=
    TopologyByExample.CoreProductTransfers.semiregularSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.SemiregularSpace X] [TopologyByExample.SemiregularSpace Y] :
    TopologyByExample.SemiregularSpace (X × Y) :=
    inferInstance
-- product-separable-second-factor: If a product is separable and its first factor is nonempty, its second factor is separable
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((TopologicalSpace.SeparableSpace (X × Y)) → (TopologicalSpace.SeparableSpace Y)) :=
    fun _ ↦ TopologyByExample.separableSpace_of_prod_right (X := X)
-- product-sigma-compact: A product of two nonempty spaces is σ-compact iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (SigmaCompactSpace (X × Y)) ↔ (SigmaCompactSpace X) ∧ (SigmaCompactSpace Y) :=
    TopologyByExample.sigmaCompactSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [SigmaCompactSpace X] [SigmaCompactSpace Y] :
    SigmaCompactSpace (X × Y) :=
    inferInstance
-- product-sigma-locally-finite-base: A product of two nonempty spaces has a σ-locally finite base iff both factors do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.SigmaLocallyFiniteBase (X × Y)) ↔ (TopologyByExample.SigmaLocallyFiniteBase X) ∧ (TopologyByExample.SigmaLocallyFiniteBase Y) :=
    TopologyByExample.sigmaLocallyFiniteBase_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.SigmaLocallyFiniteBase X] [TopologyByExample.SigmaLocallyFiniteBase Y] :
    TopologyByExample.SigmaLocallyFiniteBase (X × Y) :=
    TopologyByExample.sigmaLocallyFiniteBase_prod
-- product-simply-connected: A product is simply connected iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (SimplyConnectedSpace (X × Y)) ↔ (SimplyConnectedSpace X) ∧ (SimplyConnectedSpace Y) :=
    TopologyByExample.CWComplexes.prod_simplyConnected_iff
-- product-trivial-first-homology-contractible-factor: Multiplying by a contractible space preserves and reflects trivial first homology
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((ContractibleSpace Y) → (TopologyByExample.TrivialFirstHomologySpace X) → (TopologyByExample.TrivialFirstHomologySpace (X × Y))) ∧ ((ContractibleSpace Y) → (TopologyByExample.TrivialFirstHomologySpace (X × Y)) → (TopologyByExample.TrivialFirstHomologySpace X)) ∧ ((ContractibleSpace X) → (TopologyByExample.TrivialFirstHomologySpace Y) → (TopologyByExample.TrivialFirstHomologySpace (X × Y))) ∧ ((ContractibleSpace X) → (TopologyByExample.TrivialFirstHomologySpace (X × Y)) → (TopologyByExample.TrivialFirstHomologySpace Y)) :=
    ⟨fun hY hX ↦ (@TopologyByExample.CWComplexes.prod_trivialFirstHomology_iff_of_contractible_right _ _ _ _ hY).mpr hX, fun hY hXY ↦ (@TopologyByExample.CWComplexes.prod_trivialFirstHomology_iff_of_contractible_right _ _ _ _ hY).mp hXY, fun hX hY ↦ (@TopologyByExample.CWComplexes.prod_trivialFirstHomology_iff_of_contractible_left _ _ _ _ hX).mpr hY, fun hX hXY ↦ (@TopologyByExample.CWComplexes.prod_trivialFirstHomology_iff_of_contractible_left _ _ _ _ hX).mp hXY⟩
-- product-ultraconnected-arc-connected: An ultraconnected factor preserves nontrivial arc connectedness
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.InjectivelyPathConnectedSpace Y) → (TopologyByExample.TotallyPathDisconnectedSpace Y) ∨ (TopologyByExample.InjectivelyPathConnectedSpace (X × Y))) :=
    fun _ _ ↦ by
  by_cases h : TopologyByExample.TotallyPathDisconnectedSpace Y
  · exact Or.inl h
  · exact Or.inr
      (TopologyByExample.injectivelyPathConnectedSpace_ultraconnected_prod_of_not_totallyPathDisconnected h)
-- product-weakly-locally-compact: A product of two nonempty spaces is weakly locally compact iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (WeaklyLocallyCompactSpace (X × Y)) ↔ (WeaklyLocallyCompactSpace X) ∧ (WeaklyLocallyCompactSpace Y) :=
    TopologyByExample.weaklyLocallyCompactSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [WeaklyLocallyCompactSpace X] [WeaklyLocallyCompactSpace Y] :
    WeaklyLocallyCompactSpace (X × Y) :=
    inferInstance
-- product-weight-at-most-c: A product of two nonempty spaces has weight at most the continuum iff both factors do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.WeightAtMostContinuum (X × Y)) ↔ (TopologyByExample.WeightAtMostContinuum X) ∧ (TopologyByExample.WeightAtMostContinuum Y) :=
    TopologyByExample.CompactHausdorff.weightAtMostContinuum_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.WeightAtMostContinuum X] [TopologyByExample.WeightAtMostContinuum Y] :
    TopologyByExample.WeightAtMostContinuum (X × Y) :=
    TopologyByExample.CompactHausdorff.weightAtMostContinuum_prod
-- product-well-filtered-transfers: Well-filteredness of products with a finite factor and reflection onto factors
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.WellFilteredSpace (X × Y)) → (TopologyByExample.WellFilteredSpace X)) ∧ ((TopologyByExample.WellFilteredSpace (X × Y)) → (TopologyByExample.WellFilteredSpace Y)) ∧ ((TopologyByExample.WellFilteredSpace X) → (Finite Y) → (TopologyByExample.WellFilteredSpace (X × Y))) ∧ ((Finite X) → (TopologyByExample.WellFilteredSpace Y) → (TopologyByExample.WellFilteredSpace (X × Y))) :=
    ⟨fun h ↦ @TopologyByExample.wellFilteredSpace_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.wellFilteredSpace_of_prod_right X Y _ _ _ h, fun h₁ h₂ ↦ @TopologyByExample.wellFilteredSpace_prod_of_finite_right X Y _ _ h₁ h₂, fun h₁ h₂ ↦ @TopologyByExample.wellFilteredSpace_prod_of_finite_left X Y _ _ h₁ h₂⟩
-- product-well-filtered: Products of well-filtered spaces are well-filtered
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.WellFilteredSpace X] [TopologyByExample.WellFilteredSpace Y] :
    TopologyByExample.WellFilteredSpace (X × Y) :=
    TopologyByExample.wellFilteredSpace_prod
-- product-with-discrete-first-factor-paracompact: A product with a nonempty discrete first factor is paracompact iff the second factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((DiscreteTopology X) → (ParacompactSpace Y) → (ParacompactSpace (X × Y))) ∧ ((DiscreteTopology X) → (ParacompactSpace (X × Y)) → (ParacompactSpace Y)) :=
    ⟨fun _ ↦ TopologyByExample.paracompactSpace_prod_iff_of_discreteTopology_left.2, fun _ ↦ TopologyByExample.paracompactSpace_prod_iff_of_discreteTopology_left.1⟩
-- product-with-discrete-second-factor-completely-normal: A product with a nonempty discrete second factor is completely normal iff the first factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((DiscreteTopology Y) → (CompletelyNormalSpace X) → (CompletelyNormalSpace (X × Y))) ∧ ((DiscreteTopology Y) → (CompletelyNormalSpace (X × Y)) → (CompletelyNormalSpace X)) :=
    ⟨fun _ ↦ TopologyByExample.completelyNormalSpace_prod_iff_of_discreteTopology_right.2, fun _ ↦ TopologyByExample.completelyNormalSpace_prod_iff_of_discreteTopology_right.1⟩
-- product-with-discrete-second-factor-countably-paracompact: A product with a nonempty discrete second factor is countably paracompact iff the first factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((DiscreteTopology Y) → (TopologyByExample.CountablyParacompactSpace X) → (TopologyByExample.CountablyParacompactSpace (X × Y))) ∧ ((DiscreteTopology Y) → (TopologyByExample.CountablyParacompactSpace (X × Y)) → (TopologyByExample.CountablyParacompactSpace X)) :=
    ⟨fun _ ↦ TopologyByExample.countablyParacompactSpace_prod_iff_of_discreteTopology_right.2, fun _ ↦ TopologyByExample.countablyParacompactSpace_prod_iff_of_discreteTopology_right.1⟩
-- product-with-discrete-second-factor-extremally-disconnected: A product with a nonempty discrete second factor is extremally disconnected iff the first factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((DiscreteTopology Y) → (ExtremallyDisconnected X) → (ExtremallyDisconnected (X × Y))) ∧ ((DiscreteTopology Y) → (ExtremallyDisconnected (X × Y)) → (ExtremallyDisconnected X)) :=
    ⟨fun _ ↦ TopologyByExample.extremallyDisconnected_prod_iff_of_discreteTopology_right.2, fun _ ↦ TopologyByExample.extremallyDisconnected_prod_iff_of_discreteTopology_right.1⟩
-- product-with-discrete-second-factor-normal: A product with a nonempty discrete second factor is normal iff the first factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((DiscreteTopology Y) → (NormalSpace X) → (NormalSpace (X × Y))) ∧ ((DiscreteTopology Y) → (NormalSpace (X × Y)) → (NormalSpace X)) :=
    ⟨fun _ ↦ TopologyByExample.normalSpace_prod_iff_of_discreteTopology_right.2, fun _ ↦ TopologyByExample.normalSpace_prod_iff_of_discreteTopology_right.1⟩
-- proximal-implies-countably-paracompact: Countable paracompactness from the proximal game
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ProximalSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
    TopologyByExample.ProximalSpace.countablyParacompact
-- pseudo-intersection-number-continuum-compact-t2-card-at-most-c-implies-sequentially-compact: Under $\mathfrak{p} = \mathfrak{c}$, compact Hausdorff spaces of cardinality at most continuum are sequentially compact
noncomputable example := @TopologyByExample.CompactHausdorff.pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
assert_standard_axioms TopologyByExample.CompactHausdorff.pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
-- pseudometrizable-implies-sigma-locally-finite-base: Pseudometrizable spaces have a σ-locally finite base
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
    TopologyByExample.sigmaLocallyFiniteBase_of_pseudoMetrizableSpace
-- pseudometrizable-strategically-k-rothberger-implies-sigma-relatively-compact: A space that is pseudometrizable and strategically k-Rothberger is σ-relatively compact
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] (h2 : TopologyByExample.CoverGames.Wins .compact .one .history X) :
    TopologyByExample.CoverGames.SigmaRelative X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T327 _ _ inferInstance hn h2)
-- pseudoradial-almost-discrete-implies-radial: A space that is pseudoradial and almost discrete is radial
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.Pseudo X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.RadialSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.r5_3 _ _ inferInstance inferInstance hn)
-- pseudoradial-countable-implies-sequential: A space that is pseudoradial and countable is sequential
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.Pseudo X] [Countable X] :
    SequentialSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.r5_2 _ _ inferInstance inferInstance hn)
-- pseudoradial-one-exception: Pseudoradiality with at most one nonisolated point
noncomputable example := @TopologyByExample.radial_of_single_exception
assert_standard_axioms TopologyByExample.radial_of_single_exception
-- pseudoradial-sequentially-discrete-implies-p-space: Countable unions of closed sets in sequentially discrete pseudoradial spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.Pseudo X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.PSpace X :=
    TopologyByExample.SequenceLimits.pspace
-- punctiform-semilocally-contractible-implies-countably-paracompact: A space that is punctiform and semilocally contractible is countably paracompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.SemiContractible (X)) :
    TopologyByExample.CountablyParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T259 _ _ hn inferInstance h2)
-- r0-has-isolated-point-connected-implies-subsingleton: A connected $R_0$ space with an isolated point is a singleton
example (X : Type u) [TopologicalSpace X] [R0Space X] [TopologyByExample.HasIsolatedPoint X] [PreconnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_r0_isolated_preconnected
-- r0-van-douwen-d-space-implies-t1: A space that is R₀ and a D-space in the sense of van Douwen is T₁
example (X : Type u) [TopologicalSpace X] [R0Space X] (h2 : TopologyByExample.VanDouwenDSpace (X)) :
    T1Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k12_1 _ _ inferInstance h2 hn)
-- r1-hyperconnected-implies-indiscrete: Hyperconnected $R_1$ spaces are indiscrete
example (X : Type u) [TopologicalSpace X] [R1Space X] [PreirreducibleSpace X] :
    IndiscreteTopology X :=
    TopologyByExample.indiscrete_of_r1_preirreducible
-- r1-ultraparacompact-implies-completely-regular: A space that is R₁ and ultraparacompact is completely regular
example (X : Type u) [TopologicalSpace X] [R1Space X] [TopologyByExample.UltraparacompactSpace X] :
    CompletelyRegularSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T633 _ _ hn inferInstance inferInstance)
-- rationality-patterns: Zero-dimensional subspaces from rationality patterns
noncomputable example := @TopologyByExample.EuclideanEmbeddable.patterns
assert_standard_axioms TopologyByExample.EuclideanEmbeddable.patterns
-- rationally-acyclic-abelian-fundamental-group-finitely-generated-fundamental-group-implies-57: Rationally acyclic, Abelian fundamental group, Finitely generated fundamental group implies Finite fundamental group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RationallyAcyclicSpace X] [TopologyByExample.AbelianFundamentalGroupSpace X] [TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X] :
    TopologyByExample.FiniteFundamentalGroupSpace X :=
    TopologyByExample.FiniteT0.finiteFundamentalGroup_of_rationallyAcyclic_of_abelian_of_fg
-- rationally-acyclic-fg-homology-abelian-pi1-implies-finite-pi1: Finiteness of the abelian fundamental group of a rationally acyclic space
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RationallyAcyclicSpace X] [TopologyByExample.FinitelyGeneratedHomologySpace X] [TopologyByExample.AbelianFundamentalGroupSpace X] :
    TopologyByExample.FiniteFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.rationallyAcyclic_fgHomology_abelian_finiteFundamentalGroup
-- real-tvs-topology-implies-locally-arc-connected: Local arcs in real vector spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RealVectorTopologySpace X] :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X :=
    TopologyByExample.RealVectorTopologySpace.local_arc
-- real-tvs-topology-implies-strongly-locally-homogeneous: Real topological vector spaces are strongly locally homogeneous
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RealVectorTopologySpace X] :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
    TopologyByExample.RealVectorTopologySpace.slh
-- realcompactification-evaluation-criterion: Identifying a realcompactification by real functions
noncomputable example := @TopologyByExample.HewittRealcompactification.homeomorph
assert_standard_axioms TopologyByExample.HewittRealcompactification.homeomorph
-- reciprocal-sequence-discrete: The positive reciprocal sequence is a discrete countable space
noncomputable example := @TopologyByExample.ReciprocalSubsets.reciprocalHomeomorph
assert_standard_axioms TopologyByExample.ReciprocalSubsets.reciprocalHomeomorph
-- regular-countable-chain-condition-gdelta-points-countable-pi-character-implies-cardinality-at-most-c: Cardinality of regular ccc spaces with countable $\pi$-character and $G_\delta$ points
example (X : Type u) [TopologicalSpace X] [RegularSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (h3 : ∀ x : X, IsGδ ({x} : Set X)) [TopologyByExample.CountablePiCharacter X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.PiBounds.piCharacter h2 h3
-- regular-countable-extent-implies-collectionwise-hausdorff: Regular spaces of countable extent are collectionwise Hausdorff
example (X : Type u) [TopologicalSpace X] [RegularSpace X] (h2 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    TopologyByExample.CollectionwiseHausdorffSpace X :=
    TopologyByExample.CollectionwiseHausdorffSpace.of_regular h2
-- regular-hausdorff-developable-implies-moore-space: Regular Hausdorff developable spaces are Moore spaces
example (X : Type u) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) [TopologyByExample.Develop.Developable X] :
    TopologyByExample.Develop.Moore X :=
    TopologyByExample.Develop.moore h1
-- regular-hausdorff-implies-t2: Every space that is regular Hausdorff is Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.RegularHausdorff.toT2 h1
-- regular-hausdorff-sigma-locally-finite-network-implies-sigma-space: Every regular Hausdorff space with a σ-locally finite network is a σ-space
example (X : Type u) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) [TopologyByExample.SigmaLocallyFiniteNetwork X] :
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X :=
    TopologyByExample.Networks.Sigma.intro h1
-- regular-implies-coherent: Every regular space is coherent
example (X : Type u) [TopologicalSpace X] [RegularSpace X] :
    TopologyByExample.CoherentSpace X :=
    TopologyByExample.SizeTwoGapResolutions.coherentSpace_of_regular
-- regular-locally-pseudometrizable-countable-closed-gdelta: Countable closed sets in regular locally pseudometrizable spaces are $G_\delta$
noncomputable example := @TopologyByExample.isGδ_of_countable_closed_locallyPseudoMetrizable
assert_standard_axioms TopologyByExample.isGδ_of_countable_closed_locallyPseudoMetrizable
-- regular-markov-menger-implies-sigma-compact: A space that is regular and Markov Menger is σ-compact
example (X : Type u) [TopologicalSpace X] [RegularSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .fin .current X) :
    SigmaCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k7_1 _ _ inferInstance h2 hn)
-- regular-scattered-extend-permutations: Permuting an infinite set of isolated points in a regular scattered space
noncomputable example := @TopologyByExample.HomeoGroups.extend_permutations_of_regular_scattered
assert_standard_axioms TopologyByExample.HomeoGroups.extend_permutations_of_regular_scattered
-- regular-sigma-locally-finite-base-implies-paracompact: Every regular space with a sigma-locally finite base is paracompact
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    ParacompactSpace X :=
    TopologyByExample.SizeThreeGapResolutions.paracompactSpace_of_regular_sigmaLocallyFiniteBase
-- regular-sigma-locally-finite-network-implies-subparacompact: A regular space with a $\sigma$-locally finite network is subparacompact
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.SigmaLocallyFiniteNetwork X] :
    TopologyByExample.SubparacompactSpace X :=
    TopologyByExample.NetworkPairs.subpara_network
-- regular-t0-countable-network-implies-separable-compression: A space that is regular and is T₀ and has a countable network has a separable metrizable compression
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [T0Space X] [TopologyByExample.CountableNetwork X] :
    TopologyByExample.SeparableCompression X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.c7_1 _ _ inferInstance inferInstance inferInstance hn)
-- retained-stage-union-dense: Retained stages are dense in a split inverse limit
noncomputable example := @TopologyByExample.SequentialInverseLimit.dense_retainedStage_union
assert_standard_axioms TopologyByExample.SequentialInverseLimit.dense_retainedStage_union
-- rigid-cylinder-block: A rigid hyperconnected extension of a cylinder
noncomputable example := @TopologyByExample.RigidStarTree.block
assert_standard_axioms TopologyByExample.RigidStarTree.block
-- rigid-extension-cozero-isolated: Cozero complementation in the rigid extension forces an isolated point
noncomputable example := @TopologyByExample.RigidRetraction.isolated_of_cozero
assert_standard_axioms TopologyByExample.RigidRetraction.isolated_of_cozero
-- rigid-implies-t0: Every rigid space is T₀
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RigidSpace X] :
    T0Space X :=
    TopologyByExample.rigid_t0Space
-- rigid-stars-without-cut-points: Trees of rigid stars without cut points
noncomputable example := @TopologyByExample.RigidStarTree.noCutUnique
assert_standard_axioms TopologyByExample.RigidStarTree.noCutUnique
-- rothberger-topological-manifold-with-boundary-implies-c-space: A space that is Rothberger and a topological manifold with boundary is a $C$-space
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .sequence X) (h2 : TopologyByExample.LocalModels.Manifold true X) :
    TopologyByExample.CSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T479 _ _ hn h1 h2)
-- rothberger-weak-hausdorff-implies-totally-path-disconnected: Paths in weak Hausdorff Rothberger spaces
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .sequence X) [TopologyByExample.WeakHausdorffSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.no_paths_rothberger h1
-- scattered-ccc-implies-separable: Scattered spaces with the countable chain condition are separable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.scattered_ccc_separable h2
-- scattered-implies-baire: Scattered spaces are Baire
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    BaireSpace X :=
    TopologyByExample.baireSpace_of_scatteredSpace
-- scattered-implies-strongly-choquet: A rank strategy for scattered spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.StronglyChoquetSpace.scattered
-- scattered-metric-closed-discrete-cover: Scattered metric spaces have countable closed discrete covers
noncomputable example := @TopologyByExample.exists_closed_discrete_cover_of_scatteredSpace
assert_standard_axioms TopologyByExample.exists_closed_discrete_cover_of_scatteredSpace
-- scattered-metrizable-implies-zero-dimensional: Scattered metrizable spaces are zero-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologicalSpace.MetrizableSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensionalSpace_of_scatteredSpace_of_metrizableSpace
-- scattered-no-isolated-implies-not-fpp: Scattered spaces without isolated points lack the fixed-point property
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    ¬(TopologyByExample.FixedPointProperty X) :=
    TopologyByExample.PolishSpaces.scattered_no_isolated_not_fixedPointProperty h2
-- scattered-no-isolated-implies-not-group: Scattered spaces without isolated points admit no topological group structure
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) :=
    TopologyByExample.PolishSpaces.scattered_no_isolated_not_admitsTopologicalGroupStructure h2
-- scattered-no-isolated-implies-nowhere-locally-compact: Scattered spaces without isolated points are nowhere locally compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    TopologyByExample.NowhereLocallyCompactSpace X :=
    TopologyByExample.PolishSpaces.scattered_no_isolated_nowhereLocallyCompact h2
-- scattered-regular-frechet-urysohn-compact-open-homeo-group-implies-weakly-locally-compact: Regular scattered Fréchet–Urysohn spaces with a compact-open topological homeomorphism group are weakly locally compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [RegularSpace X] [FrechetUrysohnSpace X] [TopologyByExample.CompactOpenHomeoGroup X] :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.HomeoGroups.weaklyLocallyCompactSpace_of_scattered_compactOpenHomeoGroup
-- scattered-second-countable-implies-countable: Second countable scattered spaces are countable
example (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] [TopologyByExample.ScatteredSpace X] :
    Countable X :=
    TopologyByExample.PolishSpaces.scattered_secondCountable_countable
-- scott-implies-k1-space: Scott-topologised spaces are $k_1$-spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScottTopologySpace X] :
    CompactlyCoherentSpace X :=
    TopologyByExample.SatM.compactlyCoherentSpace_of_scott
-- second-countable-generated-topology: The topology generated by two second countable topologies is second countable
noncomputable example := @TopologyByExample.secondCountableTopology_inf
assert_standard_axioms TopologyByExample.secondCountableTopology_inf
-- second-countable-implies-hereditarily-lindelof: Second countable spaces are hereditarily Lindelöf
example (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    HereditarilyLindelofSpace X :=
    inferInstance
-- second-countable-t0-not-smaller-than-continuum-implies-cardinality-c: Every second countable T₀ space whose cardinality is not less than the continuum has cardinality equal to the continuum
example (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] [T0Space X] (h3 : ¬(Cardinal.mk X < Cardinal.continuum)) :
    Cardinal.mk X = Cardinal.continuum :=
    TopologyByExample.cardinalityContinuum_of_secondCountable_t0_not_less h3
-- second-factor-embeds-in-product: A space embeds in its product with a space as a vertical slice
noncomputable example := @isEmbedding_prodMkRight
assert_standard_axioms isEmbedding_prodMkRight
-- semilocally-contractible-sequentially-discrete-implies-go-space: A space that is semilocally contractible and sequentially discrete is a GO-space
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.GeneralizedOrderedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T590 _ _ hn h1 inferInstance)
-- semilocally-contractible-sequentially-discrete-implies-strongly-locally-homogeneous: A space that is semilocally contractible and sequentially discrete is strongly locally homogeneous
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T443 _ _ h1 inferInstance hn)
-- semilocally-contractible-stone-space-implies-hereditarily-realcompact: A space that is semilocally contractible and a Stone space is hereditarily realcompact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) (h2 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    TopologyByExample.HereditarilyRealcompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T433 _ _ hn h1 h2)
-- semilocally-contractible-stone-space-implies-torsion-homeomorphism-group: A space that is semilocally contractible and a Stone space has a torsion homeomorphism group
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) (h2 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    TopologyByExample.TorsionHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T531 _ _ h1 h2 hn)
-- semilocally-contractible-totally-disconnected-implies-compact-open-homeo-group: A space that is semilocally contractible and totally disconnected has a compact-open topological homeomorphism group
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TotallyDisconnectedSpace X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T850 _ _ hn h1 inferInstance)
-- semimetrizable-implies-gdelta-space: Closed sets of a semimetrizable space are $G_\delta$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Semi X] :
    TopologyByExample.GDeltaSpace X :=
    TopologyByExample.SatD.semi_gdeltaSpace
-- separable-cdh-countable-homeo-implies-countable: Separable countable dense homogeneous spaces with countable homeomorphism group are countable
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] [TopologyByExample.CountableHomeomorphismGroup X] :
    Countable X :=
    TopologyByExample.HomeoGroups.separable_cdh_countableHomeo_countable
-- separable-cdh-uniquely-homogeneous-implies-discrete: Separable uniquely homogeneous countable dense homogeneous spaces are discrete
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] :
    DiscreteTopology X :=
    TopologyByExample.HomeoGroups.separable_cdh_uniquelyHomogeneous_discrete
-- separable-compression-implies-cardinality-at-most-c: Spaces with a separable metrizable compression have cardinality at most $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SeparableCompression X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.SeparableCompression.cardinality
-- separable-hyperconnected-cdh-implies-homogeneous: Separable hyperconnected countable dense homogeneous spaces are homogeneous
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [PreirreducibleSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.homogeneousSpace_of_separable_preirreducible_cdh
-- separable-locally-connected-t1-nondegenerate-biconnected-implies-has-countable-dispersion-set: Separable locally connected nondegenerate T1 biconnected spaces have a countable dispersion set
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [LocallyConnectedSpace X] [T1Space X] [Nontrivial X] [TopologyByExample.BiconnectedSpace X] :
    TopologyByExample.HasCountableDispersionSet X :=
    TopologyByExample.hasCountableDispersionSet_of_separable_locallyConnected_t1_biconnected
-- separable-support-singular-homology: Singular homology classes have separable support
noncomputable example := @TopologyByExample.CocountableCopies.separable_support
assert_standard_axioms TopologyByExample.CocountableCopies.separable_support
-- separated-crossing-paths: Paths across a separated overlap
noncomputable example := @TopologyByExample.HomotopyMore.obstruct
assert_standard_axioms TopologyByExample.HomotopyMore.obstruct
-- separation-common-support: A common support for the separating ultrafilters
noncomputable example := @TopologyByExample.LargeBlockTrees.supported
assert_standard_axioms TopologyByExample.LargeBlockTrees.supported
-- sequential-countably-compact-implies-sequentially-compact: Sequential countably compact spaces are sequentially compact
example (X : Type u) [TopologicalSpace X] [SequentialSpace X] [CountablyCompactSpace X] :
    SeqCompactSpace X :=
    inferInstance
-- sequential-implies-pseudoradial: Sequential spaces are pseudoradial
example (X : Type u) [TopologicalSpace X] [SequentialSpace X] :
    TopologyByExample.RadialMore.Pseudo X :=
    TopologyByExample.RadialMore.pseudo_seq
-- sequential-inverse-limit-compact: Compactness of sequential inverse limits
noncomputable example := @TopologyByExample.SequentialInverseLimit.isCompact_carrier
assert_standard_axioms TopologyByExample.SequentialInverseLimit.isCompact_carrier
-- sequential-inverse-limit-connected: Connectedness of sequential inverse limits
noncomputable example := @TopologyByExample.SequentialInverseLimit.isConnected_carrier
assert_standard_axioms TopologyByExample.SequentialInverseLimit.isConnected_carrier
-- sequential-inverse-limit-cylinder-basis: A cylinder basis for sequential inverse limits
noncomputable example := @TopologyByExample.SequentialInverseLimit.isTopologicalBasis_cylinders
assert_standard_axioms TopologyByExample.SequentialInverseLimit.isTopologicalBasis_cylinders
-- sequential-unique-sequential-limits-implies-closed-retracts: Sequential spaces with unique sequential limits have closed retracts
example (X : Type u) [TopologicalSpace X] [SequentialSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    TopologyByExample.ClosedRetracts X :=
    TopologyByExample.sequential_us_closedRetracts
-- sequential-unique-sequential-limits-implies-strongly-kc: Countably compact subsets of sequential spaces with unique limits
example (X : Type u) [TopologicalSpace X] [SequentialSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    TopologyByExample.StronglyKCSpace X :=
    TopologyByExample.SequenceLimits.stronglyKC
-- sequentially-discrete-gdelta-space-implies-anticompact: Sequentially discrete spaces whose closed sets are G-delta are anticompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [TopologyByExample.GDeltaSpace X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.SequentiallyDiscreteSpace.anticompactSpace_of_gdeltaSpace
-- sequentially-discrete-linearly-orderable-implies-p-space: Sequentially discrete linearly orderable spaces are P-spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.PSpace X :=
    by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.SequentiallyDiscreteSpace.pSpace_of_orderTopology
-- sequentially-discrete-submetrizable-implies-anticompact: Submetrizable sequentially discrete spaces are anticompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.SequentiallyDiscreteSpace.anticompactSpace_of_submetrizableSpace
-- sequentially-discrete-weakly-contractible-implies-countably-metacompact: A space that is sequentially discrete and weakly contractible is countably metacompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.CountablyMetacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T571 _ _ hn inferInstance h2)
-- sequentially-discrete-weakly-contractible-implies-locally-connected: A space that is sequentially discrete and weakly contractible is locally connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    LocallyConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T233 _ _ hn inferInstance h2)
-- sequentially-discrete-weakly-locally-simply-connected-implies-bihomogeneous: A space that is sequentially discrete and weakly locally simply connected is bihomogeneous
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.BihomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T273 _ _ hn inferInstance h2)
-- sequentially-discrete-weakly-locally-simply-connected-implies-paracompact: A space that is sequentially discrete and weakly locally simply connected is paracompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    ParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T466 _ _ hn inferInstance h2)
-- shrinking-hyperconnected-implies-ultraparacompact: Hyperconnected shrinking spaces are ultraparacompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ShrinkingSpace X] [PreirreducibleSpace X] :
    TopologyByExample.UltraparacompactSpace X :=
    TopologyByExample.HasFocalPoint.ultra_of_shrinking_hyperconnected
-- shrinking-implies-normal: Shrinking spaces are normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ShrinkingSpace X] :
    NormalSpace X :=
    TopologyByExample.normal_of_shrinking
-- sigma-compact-baire-punctiform-abelian-homeo-implies-finite: Second-countable Hausdorff σ-compact punctiform Baire spaces with an abelian homeomorphism group are finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] [T2Space X] [SecondCountableTopology X] [BaireSpace X] [SigmaCompactSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.baire_punctiform_abelian_finite
-- sigma-compact-submetrizable-implies-countable-tightness: Σ-compact, Submetrizable implies Countable tightness
example (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.CountablyTightSpace X :=
    TopologyByExample.countablyTightSpace_of_sigmaCompactSpace_of_submetrizableSpace
-- sigma-compact-t2-baire-nowhere-locally-compact-implies-not-has-dispersion-point: Nowhere locally compact σ-compact Hausdorff Baire spaces have no dispersion point
example (X : Type u) [TopologicalSpace X] [T2Space X] [BaireSpace X] [SigmaCompactSpace X] [TopologyByExample.NowhereLocallyCompactSpace X] :
    ¬(TopologyByExample.HasDispersionPoint X) :=
    TopologyByExample.PolishSpaces.sigmaCompact_t2_baire_nowhereLocallyCompact_not_hasDispersionPoint
-- sigma-relatively-compact-implies-markov-menger: σ-relatively compact spaces are Markov Menger
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CoverGames.SigmaRelative X] :
    TopologyByExample.CoverGames.Wins .point .fin .current X :=
    TopologyByExample.CoverGames.markov_of_sigmaRelative
-- sigma-space-strategically-menger-implies-not-cardinality-2-to-c: A space that is a σ-space and strategically Menger does not have cardinality equal to $2^{\mathfrak c}$
example (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) (h2 : TopologyByExample.CoverGames.Wins .point .fin .history X) :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T291 _ _ hn h1 h2)
-- simply-connected-implies-finitely-generated-fundamental-group: Simply connected spaces have finitely generated fundamental group
example (X : Type u) [TopologicalSpace X] [SimplyConnectedSpace X] :
    TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.simplyConnected_finitelyGeneratedFundamentalGroup
-- simply-connected-implies-torsion-free-fundamental-group: Simply connected spaces have torsion-free fundamental group
example (X : Type u) [TopologicalSpace X] [SimplyConnectedSpace X] :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.simplyConnected_torsionFreeFundamentalGroup
-- simply-connected-implies-trivial-first-homology: Simply connected spaces have trivial first homology
example (X : Type u) [TopologicalSpace X] [SimplyConnectedSpace X] :
    TopologyByExample.TrivialFirstHomologySpace X :=
    TopologyByExample.simplyConnected_trivialFirstHomology
-- sine-resolution-atomicity: Subcontinua crossing a sine fibre contain the fibre
noncomputable example := @TopologyByExample.SineInsertion.fiber_subset_of_crossing
assert_standard_axioms TopologyByExample.SineInsertion.fiber_subset_of_crossing
-- slh-implies-open-orbits: Strongly locally homogeneous spaces have open homeomorphism orbits
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] :
    TopologyByExample.OpenOrbitsSpace X :=
    TopologyByExample.HomeoGroups.slh_openOrbits
-- small-cardinal-selection: Selection bounds for small spaces
noncomputable example := @TopologyByExample.SelectionPrinciples.small_selection_bounds
assert_standard_axioms TopologyByExample.SelectionPrinciples.small_selection_bounds
-- smyth-powerdomain-coherent: The Smyth powerdomain of a Hausdorff space is coherent
example (X : Type u) [TopologicalSpace X] :
    ((T2Space X) → (TopologyByExample.CoherentSpace (TopologyByExample.SmythPowerdomain X))) :=
    TopologyByExample.SmythPowerdomain.coherentSpace_of_t2
-- sober-core-compact-implies-locally-compact: Sober core-compact spaces are locally compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SoberSpace X] [TopologyByExample.CoreCompactSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.locallyCompactSpace_of_sober_of_coreCompact
-- sober-hyperconnected-implies-baire: Sober hyperconnected spaces are Baire
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SoberSpace X] [PreirreducibleSpace X] :
    BaireSpace X :=
    TopologyByExample.SpecializationContractions.sober_hyperconnected_baire
-- stone-cech-evaluation-compactification: The evaluation construction of the Stone–Čech compactification
noncomputable example := @TopologyByExample.StoneCechConstruction.evaluation_compactification
assert_standard_axioms TopologyByExample.StoneCechConstruction.evaluation_compactification
-- stone-cech-no-convergent-injective-sequence: No injective sequence converges in βℕ
noncomputable example := @TopologyByExample.StoneCechNaturals.not_injective_of_tendsto
assert_standard_axioms TopologyByExample.StoneCechNaturals.not_injective_of_tendsto
-- stone-space-implies-compact: Every space that is a Stone space is compact
example (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    CompactSpace X :=
    TopologyByExample.PropertyCombinations.StoneSpace.toCompact h1
-- stone-space-implies-totally-disconnected: Every space that is a Stone space is totally disconnected
example (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    TotallyDisconnectedSpace X :=
    TopologyByExample.PropertyCombinations.StoneSpace.toTotallyDisconnected h1
-- strategically-k-rothberger-implies-k-rothberger: Strategically k-Rothberger spaces are k-Rothberger
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .history X) :
    TopologyByExample.CoverGames.Wins .compact .one .sequence X :=
    TopologyByExample.CoverGames.Wins.selection h1
-- strategically-rothberger-product-countable: Products of strategically Rothberger spaces with countable spaces are strategically Rothberger
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.CoverGames.Wins .point .one .history X) → (Countable Y) → (TopologyByExample.CoverGames.Wins .point .one .history (X × Y))) :=
    TopologyByExample.CoverGames.prod_countable
-- strictly-increasing-continuous-embedding: A continuous strictly increasing map between linearly ordered spaces is an embedding
noncomputable example := @TopologyByExample.isInducing_of_strictMono_of_continuous
assert_standard_axioms TopologyByExample.isInducing_of_strictMono_of_continuous
-- strongly-2-homogeneous-implies-bihomogeneous: Strongly 2-homogeneous spaces are bihomogeneous
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] :
    TopologyByExample.BihomogeneousSpace X :=
    TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_bihomogeneous
-- strongly-2-homogeneous-not-t-d-implies-lc-one: A space that is strongly 2-homogeneous and not $T_D$ is $LC^1$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] (h2 : ¬(TopologyByExample.TDSpace X)) :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T088 _ _ hn inferInstance h2)
-- strongly-2-homogeneous-not-t2-implies-hyperconnected: A space that is strongly 2-homogeneous and not Hausdorff is hyperconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] (h2 : ¬(T2Space X)) :
    PreirreducibleSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.s1_1 _ _ inferInstance h2 hn)
-- strongly-2-homogeneous-uniquely-homogeneous-implies-finite: Every strongly 2-homogeneous, uniquely homogeneous space is finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] :
    Finite X :=
    TopologyByExample.SampleTrivialResolutions.finite_of_stronglyTwoHomogeneous_uniquelyHomogeneous
-- strongly-choquet-implies-baire: Strongly Choquet spaces are Baire
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyChoquetSpace X] :
    BaireSpace X :=
    TopologyByExample.StronglyChoquetSpace.baire
-- strongly-collectionwise-normal-implies-collectionwise-normal: Strongly collectionwise normal spaces are collectionwise normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyCollectionwiseNormalSpace X] :
    TopologyByExample.CollectionwiseNormalSpace X :=
    TopologyByExample.collectionwise_of_strongCollectionwise
-- strongly-connected-topological-manifold-implies-punctiform: A space that is strongly connected and a topological manifold is punctiform
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] (h2 : TopologyByExample.LocalModels.Manifold false X) :
    TopologyByExample.PunctiformSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T825 _ _ hn inferInstance h2)
-- strongly-connected-topological-manifold-with-boundary-implies-not-at-least-three-points: A space that is strongly connected and a topological manifold with boundary has fewer than three points
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] (h2 : TopologyByExample.LocalModels.Manifold true X) :
    ¬(3 ≤ Cardinal.mk X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T376 _ _ hn inferInstance h2)
-- strongly-connected-ultraparacompact-implies-finitely-generated-homology: A space that is strongly connected and ultraparacompact has finitely generated total homology
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.FinitelyGeneratedHomologySpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T130 _ _ hn inferInstance inferInstance)
-- strongly-connected-ultraparacompact-implies-k1-space: A space that is strongly connected and ultraparacompact is a $k_1$-space
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] [TopologyByExample.UltraparacompactSpace X] :
    CompactlyCoherentSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T372 _ _ hn inferInstance inferInstance)
-- strongly-kc-implies-kc-space: Strongly KC spaces are KC
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyKCSpace X] :
    TopologyByExample.KCSpace X :=
    TopologyByExample.kc_of_stronglyKC
-- strongly-kc-power-countable-index: A strongly KC power of a nontrivial space has countable index set
noncomputable example := @TopologyByExample.countable_index_of_stronglyKC_power
assert_standard_axioms TopologyByExample.countable_index_of_stronglyKC_power
-- strongly-locally-homogeneous-from-open-cover: Strong local homogeneity from an open cover
noncomputable example := @TopologyByExample.StronglyLocallyHomogeneousSpace.of_open_cover
assert_standard_axioms TopologyByExample.StronglyLocallyHomogeneousSpace.of_open_cover
-- strongly-zero-dimensional-from-interval-omission: Clopen separators from omitted real values
noncomputable example := @TopologyByExample.StronglyZeroDimensionalSpace.of_interval_omission
assert_standard_axioms TopologyByExample.StronglyZeroDimensionalSpace.of_interval_omission
-- submetacompact-implies-countably-metacompact: Submetacompact spaces are countably metacompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetacompactSpace X] :
    TopologyByExample.CountablyMetacompactSpace X :=
    TopologyByExample.Refinements.countablyMetacompact_of_submeta
-- submetrizable-completely-regular-cardinality-at-most-2-to-c-implies-realcompact: Completely regular submetrizable spaces of cardinality at most $2^{\mathfrak{c}}$ are realcompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] [CompletelyRegularSpace X] (h3 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :
    TopologyByExample.RealcompactSpace X :=
    TopologyByExample.realcompactSpace_of_submetrizableSpace_of_completelyRegularSpace_of_mk_le_two_pow_continuum h3
-- submetrizable-implies-gdelta-diagonal: Submetrizable spaces have a $G_\delta$-diagonal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] :
    IsGδ (Set.diagonal X) :=
    TopologyByExample.gdeltaDiagonal_of_submetrizable
-- submetrizable-separable-implies-separable-compression: Separable submetrizable spaces have a separable metrizable compression
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] [TopologicalSpace.SeparableSpace X] :
    TopologyByExample.SeparableCompression X :=
    TopologyByExample.SeparableCompression.of_separable
-- submetrizable-tychonoff-space-implies-dieudonne-complete: A coarser metric topology gives Dieudonné completeness
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] (h2 : CompletelyRegularSpace X ∧ T2Space X) :
    TopologyByExample.DieudonneCompleteSpace X :=
    TopologyByExample.PiReal4.submetric_dieudonne h2
-- subparacompact-has-cofinite-topology-implies-countable: Subparacompact spaces with the cofinite topology are countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] [TopologyByExample.SubparacompactSpace X] :
    Countable X :=
    TopologyByExample.NetworkPairs.countable_cofinite
-- subparacompact-implies-submetacompact: Subparacompact spaces are submetacompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SubparacompactSpace X] :
    TopologyByExample.SubmetacompactSpace X :=
    TopologyByExample.submeta_of_subpara
-- subsingleton-hfpp-implies-admits-group: Spaces with at most one point and the homeomorphism fixed-point property admit a topological group structure
example (X : Type u) [TopologicalSpace X] [Subsingleton X] [TopologyByExample.HomeomorphismFixedPointProperty X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.HomeoGroups.subsingleton_hfpp_admitsGroup
-- subsingleton-implies-abelian-fundamental-group: Subsingleton spaces have abelian fundamental group
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.AbelianFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.subsingleton_abelianFundamentalGroup
-- subsingleton-implies-arc-connected: Spaces with at most one point are arc connected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.InjectivelyPathConnectedSpace X :=
    inferInstance
-- subsingleton-implies-finite-fundamental-group: Subsingleton spaces have finite fundamental group
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.FiniteFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.subsingleton_finiteFundamentalGroup
-- subsingleton-implies-finitely-generated-homology: Subsingleton spaces have finitely generated homology
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.FinitelyGeneratedHomologySpace X :=
    TopologyByExample.CWComplexes.subsingleton_finitelyGeneratedHomology
-- subsingleton-implies-torsion-free-fundamental-group: Subsingleton spaces have torsion-free fundamental group
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.subsingleton_torsionFreeFundamentalGroup
-- subsingleton-implies-uniquely-homogeneous: Spaces with at most one point are uniquely homogeneous
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.UniquelyHomogeneousSpace X :=
    TopologyByExample.HomeoGroups.subsingleton_uniquelyHomogeneousSpace
-- subsingleton-rationally-acyclic-implies-contractible: Rationally acyclic subsingleton spaces are contractible
example (X : Type u) [TopologicalSpace X] [Subsingleton X] [TopologyByExample.RationallyAcyclicSpace X] :
    ContractibleSpace X :=
    TopologyByExample.CWComplexes.subsingleton_rationallyAcyclic_contractible
-- subsingleton-weakly-contractible-implies-second-category: A space that has at most one point and is weakly contractible is of second category
example (X : Type u) [TopologicalSpace X] [Subsingleton X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ¬ IsMeagre (Set.univ : Set X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T072 _ _ hn inferInstance h2)
-- subspace-perfectly-normal: Subspaces of perfectly normal spaces are perfectly normal
noncomputable example := @Topology.IsInducing.perfectlyNormalSpace
assert_standard_axioms Topology.IsInducing.perfectlyNormalSpace
-- subspace-second-countable: Subspaces of second countable spaces are second countable
noncomputable example := @TopologicalSpace.Subtype.secondCountableTopology
assert_standard_axioms TopologicalSpace.Subtype.secondCountableTopology
-- subspace-t1: Subspaces of T₁ spaces are T₁
noncomputable example := @Topology.IsEmbedding.t1Space
assert_standard_axioms Topology.IsEmbedding.t1Space
-- subspace-t2: Subspaces of Hausdorff spaces are Hausdorff
noncomputable example := @Topology.IsEmbedding.t2Space
assert_standard_axioms Topology.IsEmbedding.t2Space
-- successor-isolated: In a linear order without a greatest element, successors are isolated
noncomputable example := @TopologyByExample.isOpen_singleton_succ
assert_standard_axioms TopologyByExample.isOpen_singleton_succ
-- sum-abelian-homeo-reflects: Disjoint sum reflects having a abelian homeomorphism group
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.AbelianHomeomorphismGroup (X ⊕ Y)) → (TopologyByExample.AbelianHomeomorphismGroup X)) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (X ⊕ Y)) → (TopologyByExample.AbelianHomeomorphismGroup Y)) :=
    ⟨fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.sum_abelian_reflects (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.sum_abelian_reflects (X := X) (Y := Y)).2)⟩
-- sum-abelian-summand-finitely-many-orbits-left: Sums distinguished by commutativity reflect finitely many orbits to the left
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((PreconnectedSpace X) → (TopologyByExample.AbelianHomeomorphismGroup Y) → (TopologyByExample.FinitelyManyOrbitsSpace (X ⊕ Y)) → (TopologyByExample.AbelianHomeomorphismGroup X) ∨ (TopologyByExample.FinitelyManyOrbitsSpace X)) :=
    fun hc ha h0 ↦ Or.elim (Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)) Or.inl fun hn ↦ Or.inr (by let _ := hc; let _ := ha; let _ := h0; exact (TopologyByExample.HomeoGroups.sum_finitelyManyOrbits_reflects_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_nonabelian_abelian (X := X) (Y := Y) hn)).1)
-- sum-abelian-summand-invariance: Distinguishing summands by commutativity of their homeomorphism groups
noncomputable example := @TopologyByExample.HomeoGroups.sum_preserves_inl_of_nonabelian_abelian
assert_standard_axioms TopologyByExample.HomeoGroups.sum_preserves_inl_of_nonabelian_abelian
-- sum-abelian-summand-torsion-homeo: Sums distinguished by commutativity preserve torsion homeomorphism groups
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((PreconnectedSpace X) → (TopologyByExample.AbelianHomeomorphismGroup Y) → (TopologyByExample.TorsionHomeomorphismGroup X) → (TopologyByExample.TorsionHomeomorphismGroup Y) → (TopologyByExample.AbelianHomeomorphismGroup X) ∨ (TopologyByExample.TorsionHomeomorphismGroup (X ⊕ Y))) :=
    fun hc ha h0 h1 ↦ Or.elim (Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)) Or.inl fun hn ↦ Or.inr (by let _ := hc; let _ := ha; let _ := h0; let _ := h1; exact TopologyByExample.HomeoGroups.sum_torsion_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_nonabelian_abelian (X := X) (Y := Y) hn))
-- sum-cardinality-at-most-2-to-c-reflection: Bounds on cardinality for disjoint sums at $2^{\mathfrak{c}}$
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((Cardinal.mk (X ⊕ Y) ≤ 2 ^ Cardinal.continuum) → (Cardinal.mk X ≤ 2 ^ Cardinal.continuum)) ∧ ((Cardinal.mk (X ⊕ Y) ≤ 2 ^ Cardinal.continuum) → (Cardinal.mk Y ≤ 2 ^ Cardinal.continuum)) :=
    ⟨fun h ↦ (TopologyByExample.Factors.sum_cardTwoC h).1, fun h ↦ (TopologyByExample.Factors.sum_cardTwoC h).2⟩
-- sum-cardinality-less-than-c: Disjoint sums and cardinality less than $\mathfrak{c}$
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (Cardinal.mk (X ⊕ Y) < Cardinal.continuum) ↔ (Cardinal.mk X < Cardinal.continuum) ∧ (Cardinal.mk Y < Cardinal.continuum) :=
    TopologyByExample.GapTransfers.cardinalityLessThanContinuum_sum_iff
-- sum-corson-compact: A disjoint sum is Corson compact iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.CorsonCompactSpace (X ⊕ Y)) ↔ (TopologyByExample.CorsonCompactSpace X) ∧ (TopologyByExample.CorsonCompactSpace Y) :=
    TopologyByExample.CompactHausdorff.corsonCompactSpace_sum_iff
-- sum-countable-dense-homogeneous: A disjoint sum of countable dense homogeneous spaces is CDH
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.CountableDenseHomogeneousSpace X] [TopologyByExample.CountableDenseHomogeneousSpace Y] :
    TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y) :=
    TopologyByExample.PolishSpaces.sum_countableDenseHomogeneous
-- sum-countable-homeo-reflects: Disjoint sum reflects having a countable homeomorphism group
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.CountableHomeomorphismGroup (X ⊕ Y)) → (TopologyByExample.CountableHomeomorphismGroup X)) ∧ ((TopologyByExample.CountableHomeomorphismGroup (X ⊕ Y)) → (TopologyByExample.CountableHomeomorphismGroup Y)) :=
    ⟨fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.sum_countableHomeo_reflects (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.sum_countableHomeo_reflects (X := X) (Y := Y)).2)⟩
-- sum-countably-metacompact: A disjoint sum is countably metacompact iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.CountablyMetacompactSpace (X ⊕ Y)) ↔ (TopologyByExample.CountablyMetacompactSpace X) ∧ (TopologyByExample.CountablyMetacompactSpace Y) :=
    TopologyByExample.countablyMetacompactSpace_sum_iff
-- sum-crowded-discrete-symmetry: Symmetry properties of a disjoint sum of a crowded and a discrete space
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologicalSpace.SeparableSpace X) → (TopologicalSpace.SeparableSpace Y) → (DiscreteTopology Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.CountableDenseHomogeneousSpace X)) ∧ ((TopologicalSpace.SeparableSpace X) → (TopologicalSpace.SeparableSpace Y) → (DiscreteTopology Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.CountableDenseHomogeneousSpace Y)) ∧ ((DiscreteTopology Y) → (TopologyByExample.RigidSpace X) → (TopologyByExample.RigidSpace Y) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.RigidSpace (X ⊕ Y))) :=
    ⟨fun h1 h2 h3 h4 ↦ by let := h1; let := h2; let := h3; exact (Classical.em (TopologyByExample.HasIsolatedPoint X)).imp id fun hX ↦ ((TopologyByExample.PolishSpaces.sum_cdh_iff_of_noIsolatedPoint_discrete hX).1 h4).1, fun h1 h2 h3 h4 ↦ by let := h1; let := h2; let := h3; exact (Classical.em (TopologyByExample.HasIsolatedPoint X)).imp id fun hX ↦ ((TopologyByExample.PolishSpaces.sum_cdh_iff_of_noIsolatedPoint_discrete hX).1 h4).2, fun h1 h2 h3 ↦ by let := h1; exact (Classical.em (TopologyByExample.HasIsolatedPoint X)).imp id fun hX ↦ ((TopologyByExample.PolishSpaces.sum_rigid_iff_of_noIsolatedPoint_discrete hX).2 ⟨h2, h3⟩)⟩
-- sum-ctd-finite-homeo: Invariant-summand sum preserves finite homeomorphism group (sum-ctd)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial X] [Nonempty Y] :
    ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.FiniteHomeomorphismGroup X) → (TopologyByExample.FiniteHomeomorphismGroup Y) → (TopologyByExample.FiniteHomeomorphismGroup (X ⊕ Y))) :=
    fun hc htd h1 h2 ↦ by let _ := hc; let _ := htd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_finiteHomeo_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_nontrivial_totallyDisconnected (X := X) (Y := Y))
-- sum-ctd-finitely-many-orbits-left: Invariant-summand sum reflects finitely many orbits to left summand (sum-ctd)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial X] [Nonempty Y] :
    ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.FinitelyManyOrbitsSpace (X ⊕ Y)) → (TopologyByExample.FinitelyManyOrbitsSpace X)) :=
    fun hc htd h1 ↦ by let _ := hc; let _ := htd; let _ := h1; exact (TopologyByExample.HomeoGroups.sum_finitelyManyOrbits_reflects_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_nontrivial_totallyDisconnected (X := X) (Y := Y))).1
-- sum-ctd-not-homogeneous: Invariant-summand sum is not homogeneous (sum-ctd)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial X] [Nonempty Y] :
    ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → False) :=
    fun hc htd ↦ by let _ := hc; let _ := htd; have _ : Nonempty X := inferInstance; exact TopologyByExample.HomeoGroups.sum_not_homogeneous_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_nontrivial_totallyDisconnected (X := X) (Y := Y))
-- sum-ctd-torsion-homeo: Invariant-summand sum preserves torsion homeomorphism group (sum-ctd)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial X] [Nonempty Y] :
    ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.TorsionHomeomorphismGroup X) → (TopologyByExample.TorsionHomeomorphismGroup Y) → (TopologyByExample.TorsionHomeomorphismGroup (X ⊕ Y))) :=
    fun hc htd h1 h2 ↦ by let _ := hc; let _ := htd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_torsion_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_nontrivial_totallyDisconnected (X := X) (Y := Y))
-- sum-developable: A disjoint sum is developable iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.Develop.Developable (X ⊕ Y)) ↔ (TopologyByExample.Develop.Developable X) ∧ (TopologyByExample.Develop.Developable Y) :=
    TopologyByExample.SatX2.developable_sum_iff
-- sum-dn-hfpp-left: Invariant-summand sum inherits HFPP from left summand (sum-dn)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology X) → (TopologyByExample.HomeomorphismFixedPointProperty X) → (TopologyByExample.HasIsolatedPoint Y) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (X ⊕ Y))) :=
    fun hd h1 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint Y)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; exact TopologyByExample.HomeoGroups.sum_hfpp_of_left_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_discrete_noIso (X := X) (Y := Y) hno))
-- sum-dn-open-orbits-right: Invariant-summand sum reflects open orbits to right summand (sum-dn)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology X) → (TopologyByExample.OpenOrbitsSpace (X ⊕ Y)) → (TopologyByExample.HasIsolatedPoint Y) ∨ (TopologyByExample.OpenOrbitsSpace Y)) :=
    fun hd h1 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint Y)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; exact (TopologyByExample.HomeoGroups.sum_openOrbits_reflects_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_discrete_noIso (X := X) (Y := Y) hno)).2)
-- sum-dn-rigid: Invariant-summand sum preserves rigid (sum-dn)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology X) → (TopologyByExample.RigidSpace X) → (TopologyByExample.RigidSpace Y) → (TopologyByExample.HasIsolatedPoint Y) ∨ (TopologyByExample.RigidSpace (X ⊕ Y))) :=
    fun hd h1 h2 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint Y)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_rigid_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_discrete_noIso (X := X) (Y := Y) hno))
-- sum-embeddable-in-real-line: A disjoint sum embeds in the real line iff both summands do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.EmbeddableInRealLine (X ⊕ Y)) ↔ (TopologyByExample.EmbeddableInRealLine X) ∧ (TopologyByExample.EmbeddableInRealLine Y) :=
    TopologyByExample.PolishSpaces.sum_embeddableInRealLine_iff
-- sum-euler-characteristic-zero: Vanishing Euler characteristic for disjoint sums
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.EulerCharacteristicZeroSpace X) → (TopologyByExample.EulerCharacteristicZeroSpace Y) → (TopologyByExample.EulerCharacteristicZeroSpace (X ⊕ Y))) ∧ ((TopologyByExample.EulerCharacteristicZeroSpace (X ⊕ Y)) → (TopologyByExample.EulerCharacteristicZeroSpace Y) → (TopologyByExample.EulerCharacteristicZeroSpace X)) ∧ ((TopologyByExample.EulerCharacteristicZeroSpace (X ⊕ Y)) → (TopologyByExample.EulerCharacteristicZeroSpace X) → (TopologyByExample.EulerCharacteristicZeroSpace Y)) :=
    ⟨TopologyByExample.CWComplexes.sum_eulerZero, TopologyByExample.CWComplexes.sum_eulerZero_left, TopologyByExample.CWComplexes.sum_eulerZero_right⟩
-- sum-finite-cantor-bendixson-rank: Finite Cantor–Bendixson rank and disjoint sums
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.FiniteCantorBendixsonRankSpace (X ⊕ Y)) ↔ (TopologyByExample.FiniteCantorBendixsonRankSpace X) ∧ (TopologyByExample.FiniteCantorBendixsonRankSpace Y) :=
    (TopologyByExample.Factors.ClosedCover.sum (X := X) (Y := Y)).rank_iff
-- sum-first-countable: A disjoint sum is first countable iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (FirstCountableTopology (X ⊕ Y)) ↔ (FirstCountableTopology X) ∧ (FirstCountableTopology Y) :=
    TopologyByExample.firstCountableTopology_sum_iff
-- sum-frechet-urysohn: Disjoint sums and the Fréchet–Urysohn property
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (FrechetUrysohnSpace (X ⊕ Y)) ↔ (FrechetUrysohnSpace X) ∧ (FrechetUrysohnSpace Y) :=
    TopologyByExample.CompactHausdorff.sum_frechetUrysohn_iff
-- sum-has-closed-point-reflects: Disjoint sums reflect having a closed point
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint (X ⊕ Y)) → (TopologyByExample.HasClosedPoint X) ∨ (TopologyByExample.HasClosedPoint Y)) :=
    fun h ↦ (let _ := h; TopologyByExample.GapTransfers.hasClosedPoint_sum_iff.1 h)
-- sum-hereditarily-paracompact: A disjoint sum is hereditarily paracompact iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.HereditarilyParacompactSpace (X ⊕ Y)) ↔ (TopologyByExample.HereditarilyParacompactSpace X) ∧ (TopologyByExample.HereditarilyParacompactSpace Y) :=
    TopologyByExample.CompactHausdorff.hereditarilyParacompactSpace_sum_iff
-- sum-hyperconnected-summands: If a disjoint sum is hyperconnected, so are both summands
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((PreirreducibleSpace (X ⊕ Y)) → (PreirreducibleSpace X)) ∧ ((PreirreducibleSpace (X ⊕ Y)) → (PreirreducibleSpace Y)) :=
    ⟨fun _ ↦ TopologyByExample.preirreducibleSpace_of_sum_left (Y := Y), fun _ ↦ TopologyByExample.preirreducibleSpace_of_sum_right (X := X)⟩
-- sum-k1-space-reflects: A summand of a $k_1$-space sum is a $k_1$-space
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((CompactlyCoherentSpace (X ⊕ Y)) → (CompactlyCoherentSpace X)) ∧ ((CompactlyCoherentSpace (X ⊕ Y)) → (CompactlyCoherentSpace Y)) :=
    ⟨fun h ↦ @TopologyByExample.SatX2.compactlyCoherent_left_of_sum X Y _ _ h, fun h ↦ @TopologyByExample.SatX2.compactlyCoherent_right_of_sum X Y _ _ h⟩
-- sum-linearly-orderable-compact: Disjoint sums of compact spaces and linear orderability
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((CompactSpace X) → (CompactSpace Y) → (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → (∃ o : LinearOrder Y, @OrderTopology Y _ o.toPreorder) → (∃ o : LinearOrder (X ⊕ Y), @OrderTopology (X ⊕ Y) _ o.toPreorder)) ∧ ((CompactSpace X) → (CompactSpace Y) → (∃ o : LinearOrder (X ⊕ Y), @OrderTopology (X ⊕ Y) _ o.toPreorder) → (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)) ∧ ((CompactSpace X) → (CompactSpace Y) → (∃ o : LinearOrder (X ⊕ Y), @OrderTopology (X ⊕ Y) _ o.toPreorder) → (∃ o : LinearOrder Y, @OrderTopology Y _ o.toPreorder)) :=
    ⟨fun h1 h2 hX hY ↦ by let := h1; let := h2; exact (TopologyByExample.CompactHausdorff.sum_linearlyOrderable_iff_of_compact).mpr ⟨hX, hY⟩, fun h1 h2 h ↦ by let := h1; let := h2; exact ((TopologyByExample.CompactHausdorff.sum_linearlyOrderable_iff_of_compact).mp h).1, fun h1 h2 h ↦ by let := h1; let := h2; exact ((TopologyByExample.CompactHausdorff.sum_linearlyOrderable_iff_of_compact).mp h).2⟩
-- sum-locally-euclidean-half-space: A sum of two spaces that are locally a Euclidean half-space is locally a Euclidean half-space
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.LocalModels.Variable true X) → (TopologyByExample.LocalModels.Variable true Y) → (TopologyByExample.LocalModels.Variable true (X ⊕ Y))) :=
    TopologyByExample.LocalModels.sum
-- sum-locally-euclidean: A sum of two spaces that are locally Euclidean is locally Euclidean
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.LocalModels.Variable false X) → (TopologyByExample.LocalModels.Variable false Y) → (TopologyByExample.LocalModels.Variable false (X ⊕ Y))) :=
    TopologyByExample.LocalModels.sum
-- sum-locally-path-connected: A disjoint sum is locally path connected iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (LocallyPathConnectedSpace (X ⊕ Y)) ↔ (LocallyPathConnectedSpace X) ∧ (LocallyPathConnectedSpace Y) :=
    TopologyByExample.locallyPathConnectedSpace_sum_iff
-- sum-locally-relatively-compact: A disjoint sum is locally relatively compact iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.LocallyRelativelyCompactSpace (X ⊕ Y)) ↔ (TopologyByExample.LocallyRelativelyCompactSpace X) ∧ (TopologyByExample.LocallyRelativelyCompactSpace Y) :=
    TopologyByExample.locallyRelativelyCompactSpace_sum_iff
-- sum-moore-space: A disjoint sum is a Moore space iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.Develop.Moore (X ⊕ Y)) ↔ (TopologyByExample.Develop.Moore X) ∧ (TopologyByExample.Develop.Moore Y) :=
    TopologyByExample.SatX2.moore_sum_iff
-- sum-nd-compact-open: Invariant-summand sum preserves compact-open topological homeomorphism group (sum-nd)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology Y) → (TopologyByExample.CompactOpenHomeoGroup X) → (TopologyByExample.CompactOpenHomeoGroup Y) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.CompactOpenHomeoGroup (X ⊕ Y))) :=
    fun hd h1 h2 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint X)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_compactOpenHomeoGroup_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_noIso_discrete (X := X) (Y := Y) hno))
-- sum-nd-finitely-many-orbits-left: Invariant-summand sum reflects finitely many orbits to left summand (sum-nd)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology Y) → (TopologyByExample.FinitelyManyOrbitsSpace (X ⊕ Y)) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.FinitelyManyOrbitsSpace X)) :=
    fun hd h1 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint X)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; exact (TopologyByExample.HomeoGroups.sum_finitelyManyOrbits_reflects_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_noIso_discrete (X := X) (Y := Y) hno)).1)
-- sum-nd-rigid: Invariant-summand sum preserves rigid (sum-nd)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology Y) → (TopologyByExample.RigidSpace X) → (TopologyByExample.RigidSpace Y) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.RigidSpace (X ⊕ Y))) :=
    fun hd h1 h2 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint X)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_rigid_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_noIso_discrete (X := X) (Y := Y) hno))
-- sum-nlc-lc-not-homogeneous: Disjoint sum of nonempty nowhere locally compact and locally compact spaces is not homogeneous
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.NowhereLocallyCompactSpace X) → (LocallyCompactSpace Y) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → False) :=
    fun h1 h2 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.sum_not_homogeneous_of_nowhereLocallyCompact_locallyCompact
-- sum-nontrivial-at-least-four-points: A sum of two spaces with at least two points each has at least four points
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((Subsingleton X) ∨ (Subsingleton Y) ∨ (4 ≤ Cardinal.mk (X ⊕ Y))) :=
    TopologyByExample.SmallCardinalities.four_sum
-- sum-normal: A disjoint sum is normal iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (NormalSpace (X ⊕ Y)) ↔ (NormalSpace X) ∧ (NormalSpace Y) :=
    TopologyByExample.normalSpace_sum_iff
-- sum-not-cdh-scattered-not-discrete: Disjoint sums with a non-discrete scattered summand are not countable dense homogeneous
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((SecondCountableTopology X) → (SecondCountableTopology Y) → (TopologyByExample.ScatteredSpace X) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (DiscreteTopology X)) ∧ ((SecondCountableTopology X) → (SecondCountableTopology Y) → (TopologyByExample.ScatteredSpace Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (DiscreteTopology Y)) :=
    ⟨fun h1 h2 hsc hcdh ↦ by let := h1; let := h2; let := hsc; exact Classical.byContradiction fun hnd ↦ TopologyByExample.PolishSpaces.sum_not_cdh_of_scattered_not_discrete_left (X := X) (Y := Y) hnd hcdh, fun h1 h2 hsc hcdh ↦ by let := h1; let := h2; let := hsc; exact Classical.byContradiction fun hnd ↦ TopologyByExample.PolishSpaces.sum_not_cdh_of_scattered_not_discrete_right (X := X) (Y := Y) hnd hcdh⟩
-- sum-not-connected: A disjoint sum of two nonempty spaces is not connected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((PreconnectedSpace (X ⊕ Y)) → False) :=
    TopologyByExample.not_preconnectedSpace_sum
-- sum-not-strongly-connected: A disjoint sum of two nonempty spaces is not strongly connected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.StronglyConnectedSpace (X ⊕ Y)) → False) :=
    TopologyByExample.not_stronglyConnectedSpace_sum
-- sum-perfectly-normal: A disjoint sum is perfectly normal iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (PerfectlyNormalSpace (X ⊕ Y)) ↔ (PerfectlyNormalSpace X) ∧ (PerfectlyNormalSpace Y) :=
    TopologyByExample.perfectlyNormalSpace_sum_iff
-- sum-regular: A disjoint sum is regular iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (RegularSpace (X ⊕ Y)) ↔ (RegularSpace X) ∧ (RegularSpace Y) :=
    TopologyByExample.regularSpace_sum_iff
-- sum-second-category: A disjoint sum is of second category iff some summand is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((¬ IsMeagre (Set.univ : Set (X ⊕ Y))) → (¬ IsMeagre (Set.univ : Set X)) ∨ (¬ IsMeagre (Set.univ : Set Y))) ∧ ((¬ IsMeagre (Set.univ : Set X)) → (¬ IsMeagre (Set.univ : Set (X ⊕ Y)))) ∧ ((¬ IsMeagre (Set.univ : Set Y)) → (¬ IsMeagre (Set.univ : Set (X ⊕ Y)))) :=
    ⟨fun h ↦ TopologyByExample.not_isMeagre_univ_sum_iff.1 h, fun h ↦ TopologyByExample.not_isMeagre_univ_sum_iff.2 (Or.inl h), fun h ↦ TopologyByExample.not_isMeagre_univ_sum_iff.2 (Or.inr h)⟩
-- sum-separable: A disjoint sum is separable iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologicalSpace.SeparableSpace (X ⊕ Y)) ↔ (TopologicalSpace.SeparableSpace X) ∧ (TopologicalSpace.SeparableSpace Y) :=
    TopologicalSpace.separableSpace_sum_iff
-- sum-strongly-kc: A sum is strongly KC iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.StronglyKCSpace (X ⊕ Y)) ↔ (TopologyByExample.StronglyKCSpace X) ∧ (TopologyByExample.StronglyKCSpace Y) :=
    TopologyByExample.stronglyKC_sum_iff
-- sum-submetrizable: Submetrizability and disjoint sums
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.SubmetrizableSpace (X ⊕ Y)) ↔ (TopologyByExample.SubmetrizableSpace X) ∧ (TopologyByExample.SubmetrizableSpace Y) :=
    TopologyByExample.Factors.sum_submetric_iff
-- sum-t-d: A disjoint sum is $T_D$ iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.TDSpace (X ⊕ Y)) ↔ (TopologyByExample.TDSpace X) ∧ (TopologyByExample.TDSpace Y) :=
    TopologyByExample.tdSpace_sum_iff
-- sum-torsion-free-homology: A disjoint sum has torsion-free homology iff both summands do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.TorsionFreeHomologySpace (X ⊕ Y)) ↔ (TopologyByExample.TorsionFreeHomologySpace X) ∧ (TopologyByExample.TorsionFreeHomologySpace Y) :=
    TopologyByExample.CWComplexes.sum_torsionFreeHomology_iff
-- sum-trivial-first-homology: A disjoint sum has trivial first homology iff both summands do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.TrivialFirstHomologySpace (X ⊕ Y)) ↔ (TopologyByExample.TrivialFirstHomologySpace X) ∧ (TopologyByExample.TrivialFirstHomologySpace Y) :=
    TopologyByExample.CWComplexes.sum_trivialFirstHomology_iff
-- sum-unique-sequential-limits: Unique sequential limits in disjoint sums
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.UniqueSequentialLimitsSpace (X ⊕ Y)) ↔ (TopologyByExample.UniqueSequentialLimitsSpace X) ∧ (TopologyByExample.UniqueSequentialLimitsSpace Y) :=
    (TopologyByExample.Factors.ClosedCover.sum (X := X) (Y := Y)).unique_iff
-- sum-well-filtered: A disjoint sum is well-filtered iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.WellFilteredSpace (X ⊕ Y)) ↔ (TopologyByExample.WellFilteredSpace X) ∧ (TopologyByExample.WellFilteredSpace Y) :=
    TopologyByExample.wellFilteredSpace_sum_iff
-- sum-zero-dimensional: A disjoint sum is zero-dimensional iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (ZeroDimensionalSpace (X ⊕ Y)) ↔ (ZeroDimensionalSpace X) ∧ (ZeroDimensionalSpace Y) :=
    TopologyByExample.zeroDimensionalSpace_sum_iff
-- t-d-implies-t0: $T_D$ spaces are T₀
example (X : Type u) [TopologicalSpace X] [TopologyByExample.TDSpace X] :
    T0Space X :=
    TopologyByExample.t0Space_of_tdSpace
-- t0-below-measurable-dieudonne-complete-implies-realcompact: Dieudonné completeness below measurable cardinals
example (X : Type u) [TopologicalSpace X] [T0Space X] [TopologyByExample.BelowMeasurable X] [TopologyByExample.DieudonneCompleteSpace X] :
    TopologyByExample.RealcompactSpace X :=
    TopologyByExample.PiReal4.real_of_complete
-- t0-countable-dimensional-hereditarily-connected-implies-countable: Countable-dimensional hereditarily connected T₀ spaces are countable
example (X : Type u) [TopologicalSpace X] [T0Space X] [TopologyByExample.CountableDimensionalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    Countable X :=
    TopologyByExample.countable_of_countableDimensional_hereditarilyConnected
-- t0-has-dispersion-point-implies-has-closed-point: Every T0 space with a dispersion point has a closed point
example (X : Type u) [TopologicalSpace X] [T0Space X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.HasClosedPoint X :=
    TopologyByExample.SampleTrivialResolutions.hasClosedPoint_of_t0_hasDispersionPoint
-- t0-has-dispersion-point-implies-sober: Every T₀ space with a dispersion point is sober
example (X : Type u) [TopologicalSpace X] [T0Space X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.t0_hasDispersionPoint_soberSpace
-- t1-implies-d-space: T₁ spaces are $d$-spaces
example (X : Type u) [TopologicalSpace X] [T1Space X] :
    TopologyByExample.DSpace X :=
    TopologyByExample.dSpace_of_t1Space
-- t1-implies-t-d: T₁ spaces are $T_D$
example (X : Type u) [TopologicalSpace X] [T1Space X] :
    TopologyByExample.TDSpace X :=
    TopologyByExample.tdSpace_of_t1Space
-- t1-isolated-implies-h-space: A T₁ space with an isolated point admits an H-space structure
example (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.HasIsolatedPoint X] :
    TopologyByExample.AdmitsHSpaceStructure X :=
    TopologyByExample.admitsHSpace_of_t1_isolated
-- t1-sigma-locally-finite-network-implies-van-douwen-d-space: T₁ spaces with σ-locally finite networks are D-spaces
example (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.SigmaLocallyFiniteNetwork X] :
    TopologyByExample.VanDouwenDSpace (X) :=
    TopologyByExample.vanDouwen_of_t1_sigmaLocallyFiniteNetwork
-- t1-weakly-first-countable-frechet-urysohn-unique-sequential-limits-implies-first-countable: A space that is T₁ and is weakly first countable and is Fréchet–Urysohn and has unique sequential limits is first countable
example (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.RadialMore.Weak X] [FrechetUrysohnSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    FirstCountableTopology X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.r3_1 _ _ inferInstance inferInstance inferInstance inferInstance hn)
-- t1-well-filtered-coherent-locally-compact-implies-t2: Locally compact coherent well-filtered T₁ spaces are Hausdorff
example (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.WellFilteredSpace X] [TopologyByExample.CoherentSpace X] [LocallyCompactSpace X] :
    T2Space X :=
    TopologyByExample.t2Space_of_t1_of_wellFiltered_of_coherent_of_locallyCompact
-- t2-compact-embeds-in-w-group-implies-corson-compact: Compact Hausdorff subspaces of topological W-groups
example (X : Type u) [TopologicalSpace X] [T2Space X] [CompactSpace X] [TopologyByExample.EmbedsInWGroup X] :
    TopologyByExample.CorsonCompactSpace X :=
    TopologyByExample.CorsonGames.group
-- t2-compact-proximal-implies-corson-compact: Compact Hausdorff proximal spaces are Corson compact
example (X : Type u) [TopologicalSpace X] [T2Space X] [CompactSpace X] [TopologyByExample.ProximalSpace X] :
    TopologyByExample.CorsonCompactSpace X :=
    TopologyByExample.CorsonGames.proximal
-- t2-first-countable-density-at-most-c-implies-cardinality-at-most-c: A space that is Hausdorff and is first countable and has density at most continuum has cardinality at most $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] [T2Space X] [FirstCountableTopology X] (h3 : TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) :
    Cardinal.mk X ≤ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.c13_1 _ _ inferInstance inferInstance h3 hn)
-- t2-implies-kc: Hausdorff spaces are KC
example (X : Type u) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.KCSpace X :=
    TopologyByExample.kcSpace_of_t2Space
-- t2-implies-locally-hausdorff: Hausdorff spaces are locally Hausdorff
example (X : Type u) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.LocallyHausdorffSpace X :=
    TopologyByExample.LocallyHausdorffSpace.of_t2
-- t2-implies-sober: Hausdorff spaces are sober
example (X : Type u) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.soberSpace_of_t2Space
-- t2-implies-t1: Hausdorff spaces are T₁
example (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
-- t2-rothberger-implies-totally-path-disconnected: A space that is Hausdorff and Rothberger is totally path disconnected
example (X : Type u) [TopologicalSpace X] [T2Space X] (h2 : TopologyByExample.CoverGames.Wins .point .one .sequence X) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a6_2 _ _ inferInstance h2 hn)
-- t2-weakly-locally-compact-implies-regular: Weakly locally compact Hausdorff spaces are regular
example (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance
-- topological-manifold-implies-embeddable-in-euclidean-space: Euclidean embeddings of topological manifolds
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold false X) :
    TopologyByExample.EuclideanEmbeddable X :=
    TopologyByExample.LocalModels.Manifold.euclideanEmbeddable h1
-- topological-manifold-implies-second-countable: Topological manifolds are second countable
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold false X) :
    SecondCountableTopology X :=
    TopologyByExample.LocalModels.countable_base h1
-- topological-manifold-ultrametrizable-implies-scott: A space that is a topological manifold and ultrametrizable has the Scott topology
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold false X) [TopologyByExample.UltrametrizableSpace X] :
    TopologyByExample.ScottTopologySpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T452 _ _ hn h1 inferInstance)
-- toronto-closed-discrete-continuum-cardinality-c-implies-discrete: Toronto spaces of size $\mathfrak c$ with a closed discrete subset of size $\mathfrak c$ are discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.TorontoSpace X] (h2 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) (h3 : Cardinal.mk X = Cardinal.continuum) :
    DiscreteTopology X :=
    TopologyByExample.TorontoSpace.discrete_of_continuum h2 h3
-- toronto-not-finite-implies-not-has-cut-point: Infinite Toronto spaces have no cut point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.TorontoSpace X] (h2 : ¬(Finite X)) :
    ¬(TopologyByExample.HasCutPoint X) :=
    TopologyByExample.TorontoSpace.no_cut_point h2
-- toronto-uniform-traces: Uniform closure traces in a Toronto space
noncomputable example := @TopologyByExample.TorontoTraces.uniform
assert_standard_axioms TopologyByExample.TorontoTraces.uniform
-- totally-disconnected-implies-countable-dispersion-set: Totally disconnected spaces have countable dispersion sets
example (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.HasCountableDispersionSet X :=
    inferInstance
-- totally-disconnected-implies-has-countable-dispersion-set: Totally disconnected spaces have a countable dispersion set
example (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.HasCountableDispersionSet X :=
    TopologyByExample.PolishSpaces.totallyDisconnected_hasCountableDispersionSet
-- totally-disconnected-implies-punctiform: Totally disconnected spaces are punctiform
example (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.PunctiformSpace X :=
    TopologyByExample.PolishSpaces.totallyDisconnected_punctiform
-- totally-disconnected-weakly-contractible-implies-baire: A space that is totally disconnected and weakly contractible is a Baire space
example (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    BaireSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T396 _ _ hn inferInstance h2)
-- totally-disconnected-weakly-contractible-implies-countably-metacompact: A space that is totally disconnected and weakly contractible is countably metacompact
example (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.CountablyMetacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T412 _ _ hn inferInstance h2)
-- totally-disconnected-weakly-contractible-implies-not-closed-discrete-continuum: A space that is totally disconnected and weakly contractible has no closed discrete subset of cardinality $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ¬(∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T353 _ _ hn inferInstance h2)
-- totally-disconnected-weakly-locally-contractible-implies-go-space: A space that is totally disconnected and weakly locally contractible is a GO-space
example (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.GeneralizedOrderedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T267 _ _ hn inferInstance h2)
-- totally-disconnected-weakly-locally-contractible-implies-strongly-kc: A space that is totally disconnected and weakly locally contractible is strongly KC
example (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.StronglyKCSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T125 _ _ hn inferInstance h2)
-- totally-disconnected-weakly-locally-contractible-implies-tychonoff-space: A space that is totally disconnected and weakly locally contractible is Tychonoff
example (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    CompletelyRegularSpace X ∧ T2Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T171 _ _ inferInstance hn h2)
-- totally-path-disconnected-implies-finite-fundamental-group: Totally path disconnected spaces have finite fundamental groups
example (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.FiniteFundamentalGroupSpace X :=
    TopologyByExample.TotallyPathDisconnectedSpace.finiteFundamentalGroupSpace
-- totally-path-disconnected-implies-semilocally-simply-connected: Totally path disconnected spaces are semilocally simply connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.LocalHomotopy.SemiSimple (X) :=
    TopologyByExample.LocalHomotopy.semiSimple_of_disconnected
-- totally-path-disconnected-implies-trivial-first-homology: Totally path disconnected spaces have trivial first homology
example (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.TrivialFirstHomologySpace X :=
    TopologyByExample.TotallyPathDisconnectedSpace.trivialFirstHomologySpace
-- totally-path-disconnected-weakly-locally-contractible-implies-alpha-3: A space that is totally path disconnected and weakly locally contractible is $\alpha_{3}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.Alpha.Space .three X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T522 _ _ hn inferInstance h2)
-- totally-separated-implies-functionally-hausdorff: Totally separated spaces are functionally Hausdorff
example (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    inferInstance
-- totally-separated-weakly-locally-simply-connected-implies-pseudonormal: A space that is totally separated and weakly locally simply connected is pseudonormal
example (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.PseudonormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T580 _ _ hn inferInstance h2)
-- tower-length-initial-ordinal: The least ordinal that indexes a tower is the initial ordinal of the tower number
noncomputable example := @TopologyByExample.ord_towerNumber
assert_standard_axioms TopologyByExample.ord_towerNumber
-- two-level-cover-path-connected: The two-level covering space is path connected
noncomputable example := @TopologyByExample.TwoTops.Cover.pathConnected
assert_standard_axioms TopologyByExample.TwoTops.Cover.pathConnected
-- tychonoff-implies-t2: Every space that is Tychonoff is Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : CompletelyRegularSpace X ∧ T2Space X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.Tychonoff.toT2 h1
-- tychonoff: Tychonoff's theorem
noncomputable example := @isCompact_univ_pi
assert_standard_axioms isCompact_univ_pi
-- ultraconnected-closed-point-d-space-implies-fixed-point-property: Ultraconnected $d$-spaces with a closed point have the fixed-point property
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.HasClosedPoint X] [TopologyByExample.DSpace X] :
    TopologyByExample.FixedPointProperty X :=
    TopologyByExample.SpecializationContractions.ultraconnected_closedPoint_fixedPoint
-- ultraconnected-closed-point-implies-h-space: Ultraconnected spaces with a closed point admit H-space structures
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.HasClosedPoint X] :
    TopologyByExample.AdmitsHSpaceStructure X :=
    TopologyByExample.ultraconnected_hasClosedPoint_admitsHSpace
-- ultraconnected-countably-compact-implies-sequentially-compact: Ultraconnected, Countably compact implies Sequentially compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [CountablyCompactSpace X] :
    SeqCompactSpace X :=
    TopologyByExample.UltraconnectedSpace.seqCompact_of_countablyCompact
-- ultraconnected-metacompact-implies-compact: Ultraconnected metacompact spaces are compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.MetacompactSpace X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_ultraconnectedSpace_of_metacompactSpace
-- ultrafilter-space-free-involution: The Stone–Čech compactification of an infinite discrete space admits a fixed-point-free involution
noncomputable example := @TopologyByExample.HomeoGroups.ultrafilter_exists_free_involution
assert_standard_axioms TopologyByExample.HomeoGroups.ultrafilter_exists_free_involution
-- ultrametrizable-implies-go-space: Ultrametrizable spaces are GO-spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltrametrizableSpace X] :
    TopologyByExample.GeneralizedOrderedSpace X :=
    TopologyByExample.UltrametrizableSpace.generalizedOrdered
-- ultranormal-implies-connected-quasicomponents: Ultranormal spaces have connected quasicomponents
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltranormalSpace X] :
    TopologyByExample.ConnectedQuasicomponents X :=
    TopologyByExample.UltranormalSpace.connectedQuasicomponents
-- ultranormal-implies-dim-at-most-one: Ultranormal spaces have covering dimension at most one
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltranormalSpace X] :
    TopologyByExample.DimAtMostOneSpace X :=
    TopologyByExample.dimAtMostOne_of_ultranormal
-- ultraparacompact-clopen-neighbourhood: Clopen neighbourhoods of components in ultraparacompact spaces
noncomputable example := @TopologyByExample.UltraparacompactSpace.clopen_component
assert_standard_axioms TopologyByExample.UltraparacompactSpace.clopen_component
-- ultraparacompact-implies-aspherical: Ultraparacompact spaces are aspherical
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.AsphericalSpace X :=
    TopologyByExample.UltraparacompactSpace.aspherical
-- ultraparacompact-implies-connected-quasicomponents: Ultraparacompact spaces have connected quasicomponents
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.ConnectedQuasicomponents X :=
    TopologyByExample.UltraparacompactSpace.connectedQuasicomponents
-- ultraparacompact-implies-finite-fundamental-group: Ultraparacompact spaces have finite fundamental groups
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.FiniteFundamentalGroupSpace X :=
    TopologyByExample.UltraparacompactSpace.finitePiOne
-- ultraparacompact-implies-strongly-paracompact: Ultraparacompact spaces are strongly paracompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.StronglyParacompactSpace X :=
    TopologyByExample.strong_of_ultra
-- ultraparacompact-implies-torsion-free-homology: Ultraparacompact spaces have torsion-free homology
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.TorsionFreeHomologySpace X :=
    TopologyByExample.UltraparacompactSpace.torsionFree
-- ultraparacompact-least-points: Every component of an ultraparacompact space has a least point
noncomputable example := @TopologyByExample.UltraparacompactSpace.least
assert_standard_axioms TopologyByExample.UltraparacompactSpace.least
-- ultraparacompact-trivial-fundamental-group: Ultraparacompact spaces have trivial fundamental groups
noncomputable example := @TopologyByExample.UltraparacompactSpace.fundamental
assert_standard_axioms TopologyByExample.UltraparacompactSpace.fundamental
-- ultraparacompact-unique-sequential-limits-implies-urysohn: A space that is ultraparacompact and has unique sequential limits is Urysohn
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraparacompactSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    T25Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T123 _ _ inferInstance inferInstance hn)
-- uncountable-closed-discrete-obstructs-countable-extent: Uncountable closed discrete subspaces obstruct countable extent
noncomputable example := @TopologyByExample.not_countableExtent_of_uncountable_closed_discrete
assert_standard_axioms TopologyByExample.not_countableExtent_of_uncountable_closed_discrete
-- uncountable-discrete-natural-power-not-normal: Uncountable powers of the discrete naturals are not normal
noncomputable example := @TopologyByExample.StoneProduct.not_normalSpace
assert_standard_axioms TopologyByExample.StoneProduct.not_normalSpace
-- uniform-cone-compact: Uniform-height cones over nonempty compact spaces are compact
example (X : Type u) [TopologicalSpace X] [Nonempty X] [CompactSpace X] :
    CompactSpace (TopologyByExample.UniformCone X) :=
    TopologyByExample.UniformCone.compactSpace
-- uniform-cone-cozero-complemented: Cozero complementation passes from a uniform-height cone to its base
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.CozeroComplementedSpace (TopologyByExample.UniformCone X)) → (TopologyByExample.CozeroComplementedSpace X)) :=
    TopologyByExample.UniformCone.cozero_base
-- uniform-cone-embedded-arc-connected: Uniform-height cones and connectedness by embedded arcs
example (X : Type u) [TopologicalSpace X] :
    ((T1Space X) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.UniformCone X))) ∧ ((TopologyByExample.ArcConnectedSpace (TopologyByExample.UniformCone X)) → (T1Space X)) :=
    ⟨fun h ↦ TopologyByExample.SatW1.uniformCone_embeddedArcs_connected_iff.mpr h, fun h ↦ TopologyByExample.SatW1.uniformCone_embeddedArcs_connected_iff.mp h⟩
-- uniform-cone-frechet-urysohn-reflection: Uniform-height cones reflect the Fréchet–Urysohn property
example (X : Type u) [TopologicalSpace X] :
    ((FrechetUrysohnSpace (TopologyByExample.UniformCone X)) → (FrechetUrysohnSpace X)) :=
    fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.uniformCone_frechetUrysohn_mp
-- uniform-cone-functionally-hausdorff: Uniform-height cones and functional Hausdorffness
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.FunctionallyHausdorffSpace X) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.UniformCone X))) ∧ ((TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.UniformCone X)) → (TopologyByExample.FunctionallyHausdorffSpace X)) :=
    ⟨fun _ ↦ TopologyByExample.UniformCone.functionallyHausdorffSpace, fun _ ↦ TopologyByExample.UniformCone.functionallyHausdorffSpace_of⟩
-- uniform-cone-has-closed-point: Uniform-height cones have a closed point
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone X))) :=
    TopologyByExample.hasClosedPoint_uniformCone
-- uniform-cone-has-nontrivial-convergent-sequence: Uniform-height cones over nonempty spaces have a nontrivial convergent sequence
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone X))) :=
    TopologyByExample.CompactHausdorff.uniformCone_hasNontrivialConvergentSequence
-- uniform-cone-hereditarily-separable: Uniform-height cone is hereditarily separable iff the base is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone X)) ↔ (TopologyByExample.HereditarilySeparableSpace X) :=
    TopologyByExample.CompactHausdorff.uniformCone_hereditarilySeparable_iff
-- uniform-cone-normal-countably-paracompact: Uniform-height cones over normal countably paracompact spaces are normal
example (X : Type u) [TopologicalSpace X] :
    ((NormalSpace X) → (TopologyByExample.CountablyParacompactSpace X) → (NormalSpace (TopologyByExample.UniformCone X))) :=
    fun _ _ ↦ TopologyByExample.UniformCone.normalSpace_of_countablyParacompactSpace
-- uniform-cone-not-scattered: Uniform-height cones over nonempty spaces are not scattered
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone X)) → False) :=
    TopologyByExample.CompactHausdorff.uniformCone_not_scattered
-- uniform-cone-not-strongly-connected: Uniform-height cones over nonempty spaces are not strongly connected
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.StronglyConnectedSpace (TopologyByExample.UniformCone X)) → False) :=
    TopologyByExample.UniformCone.not_stronglyConnectedSpace
-- uniform-cone-paracompact: Uniform-height cones and paracompactness
example (X : Type u) [TopologicalSpace X] :
    (ParacompactSpace (TopologyByExample.UniformCone X)) ↔ (ParacompactSpace X) :=
    TopologyByExample.UniformCone.paracompactSpace_iff
-- uniform-cone-perfectly-normal-reflection: Perfectly normal uniform-height cones have perfectly normal bases
example (X : Type u) [TopologicalSpace X] :
    ((PerfectlyNormalSpace (TopologyByExample.UniformCone X)) → (PerfectlyNormalSpace X)) :=
    fun _ ↦ TopologyByExample.UniformCone.perfectlyNormalSpace_of
-- uniform-cone-perfectly-normal: Uniform-height cones and perfect normality
example (X : Type u) [TopologicalSpace X] :
    (PerfectlyNormalSpace (TopologyByExample.UniformCone X)) ↔ (PerfectlyNormalSpace X) :=
    TopologyByExample.UniformCone.perfectlyNormalSpace_iff
-- uniform-cone-pseudocompact: Uniform-height cone preserves pseudocompactness
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.PseudocompactSpace X) → (TopologyByExample.PseudocompactSpace (TopologyByExample.UniformCone X))) :=
    TopologyByExample.uniformCone_pseudocompactSpace
-- uniform-cone-regular-reflection: Regular uniform-height cones have regular bases
example (X : Type u) [TopologicalSpace X] :
    ((RegularSpace (TopologyByExample.UniformCone X)) → (RegularSpace X)) :=
    fun _ ↦ TopologyByExample.UniformCone.regularSpace_of
-- uniform-cone-t1: Uniform-height cones and T₁
example (X : Type u) [TopologicalSpace X] :
    ((T1Space X) → (T1Space (TopologyByExample.UniformCone X))) ∧ ((T1Space (TopologyByExample.UniformCone X)) → (T1Space X)) :=
    ⟨fun _ ↦ TopologyByExample.UniformCone.t1Space, fun _ ↦ TopologyByExample.UniformCone.t1Space_of⟩
-- uniquely-homogeneous-admits-group-implies-compact-open-homeo-group: Compact-open topology on a sharply transitive group of translations
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.compactOpenHomeoGroup_of_unique_group
-- van-douwen-d-space-not-empty-space-property-implies-has-closed-point: A space that is a D-space in the sense of van Douwen and nonempty has a closed point
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.VanDouwenDSpace (X)) (h2 : ¬(IsEmpty X)) :
    TopologyByExample.HasClosedPoint X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k12_3 _ _ h1 h2 hn)
-- vanishing-on-two-open-sets-meeting-in-a-point: Vanishing homology on two open sets meeting in one point
noncomputable example := @TopologyByExample.PointStar.union_vanish
assert_standard_axioms TopologyByExample.PointStar.union_vanish
-- vector-directional-regularization: Regularising a scalar function along a line
noncomputable example := @TopologyByExample.RealVectorTopologySpace.regularize
assert_standard_axioms TopologyByExample.RealVectorTopologySpace.regularize
-- w-space-implies-frechet-urysohn: Every $W$-space is Fréchet–Urysohn
example (X : Type u) [TopologicalSpace X] [TopologyByExample.WSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.WSpace.frechet
-- weak-hausdorff-cardinality-less-than-c-implies-totally-path-disconnected: Weak Hausdorff spaces with fewer than continuum many points are totally path disconnected
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) [TopologyByExample.WeakHausdorffSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.SatH.totallyPathDisconnectedSpace_of_weakHausdorff_of_mk_lt_continuum h1
-- weak-hausdorff-powers: Powers of weak Hausdorff spaces
noncomputable example := @TopologyByExample.EvaluationGlue.power
assert_standard_axioms TopologyByExample.EvaluationGlue.power
-- weak-p-not-p-existence: A weak P-point which is not a P-point
noncomputable example := @TopologyByExample.SpecialPoints.exists_weakPPoint_not_pPoint
assert_standard_axioms TopologyByExample.SpecialPoints.exists_weakPPoint_not_pPoint
-- weakly-contractible-implies-aspherical: Weakly contractible spaces are aspherical
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.AsphericalSpace X :=
    TopologyByExample.LocalHomotopy.aspherical_of_weak h1
-- weakly-contractible-zero-dimensional-implies-countably-metacompact: A space that is weakly contractible and zero-dimensional is countably metacompact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.CountablyMetacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T252 _ _ hn h1 inferInstance)
-- weakly-contractible-zero-dimensional-implies-locally-simply-connected: A space that is weakly contractible and zero-dimensional is locally simply connected
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.LocalHomotopy.LocalSimple (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T878 _ _ hn h1 inferInstance)
-- weakly-contractible-zero-dimensional-implies-normal: A space that is weakly contractible and zero-dimensional is normal
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    NormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T262 _ _ hn h1 inferInstance)
-- weakly-contractible-zero-dimensional-implies-weakly-lindelof: A space that is weakly contractible and zero-dimensional is weakly Lindelöf
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.WeaklyLindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T214 _ _ h1 hn inferInstance)
-- weakly-first-countable-implies-sequential: Weakly first countable spaces are sequential
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.Weak X] :
    SequentialSpace X :=
    TopologyByExample.RadialMore.sequential
-- weakly-infinite-dimensional-implies-normal: Weakly infinite-dimensional spaces are normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.WeaklyInfiniteDimensionalSpace X] :
    NormalSpace X :=
    TopologyByExample.PolishSpaces.normalSpace_of_weaklyInfiniteDimensional
-- weakly-locally-simply-connected-implies-semilocally-simply-connected: Weakly locally simply connected spaces are semilocally simply connected
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.LocalHomotopy.SemiSimple (X) :=
    TopologyByExample.LocalHomotopy.semiSimple_of_weak h1
-- wedge-alexandrov: Alexandrov spaces and closed-point wedges
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (AlexandrovDiscrete X) → (AlexandrovDiscrete Y) → (AlexandrovDiscrete (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (AlexandrovDiscrete (TopologyByExample.ClosedPointWedge X Y)) → (AlexandrovDiscrete X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (AlexandrovDiscrete (TopologyByExample.ClosedPointWedge X Y)) → (AlexandrovDiscrete Y)) :=
    ⟨fun _ _ hx hy ↦ (TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).alexandrov_iff.mpr ⟨hx,hy⟩, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).alexandrov_iff.mp h).1, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).alexandrov_iff.mp h).2⟩
-- wedge-baire-reflects-left: A Baire closed-point wedge has a Baire left summand when the left summand has no isolated point
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (BaireSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.HasIsolatedPoint X) ∨ (BaireSpace X)) :=
    fun hX hY h ↦ by let := hX; let := hY; exact (Classical.em (TopologyByExample.HasIsolatedPoint X)).imp id fun hi ↦ TopologyByExample.SatX2.Wedge.baireSpace_left_of_wedge hi h
-- wedge-cardinality-at-most-c: Closed-point wedges and cardinality at most continuum
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (Cardinal.mk X ≤ Cardinal.continuum) → (Cardinal.mk Y ≤ Cardinal.continuum) → (Cardinal.mk (TopologyByExample.ClosedPointWedge X Y) ≤ Cardinal.continuum)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (Cardinal.mk (TopologyByExample.ClosedPointWedge X Y) ≤ Cardinal.continuum) → (Cardinal.mk X ≤ Cardinal.continuum)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (Cardinal.mk (TopologyByExample.ClosedPointWedge X Y) ≤ Cardinal.continuum) → (Cardinal.mk Y ≤ Cardinal.continuum)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_cardinalityAtMostContinuum_iff).mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_cardinalityAtMostContinuum_iff).mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_cardinalityAtMostContinuum_iff).mp h).2⟩
-- wedge-cardinality-less-than-c-reflects: Closed-point wedges reflect cardinality less than $\mathfrak{c}$
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (Cardinal.mk (TopologyByExample.ClosedPointWedge X Y) < Cardinal.continuum) → (Cardinal.mk X < Cardinal.continuum)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (Cardinal.mk (TopologyByExample.ClosedPointWedge X Y) < Cardinal.continuum) → (Cardinal.mk Y < Cardinal.continuum)) :=
    ⟨fun h1 h2 h ↦ (let _ := h1; let _ := h2; (TopologyByExample.GapTransfers.cardinalityLessThanContinuum_of_wedge h).1), fun h1 h2 h ↦ (let _ := h1; let _ := h2; (TopologyByExample.GapTransfers.cardinalityLessThanContinuum_of_wedge h).2)⟩
-- wedge-completely-normal: Closed-point wedges and completely normal
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (CompletelyNormalSpace X) → (CompletelyNormalSpace Y) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge X Y)) → (CompletelyNormalSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge X Y)) → (CompletelyNormalSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.completelyNormalSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.completelyNormalSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.completelyNormalSpace_iff.mp h).2⟩
-- wedge-completely-regular: Closed-point wedges and completely regular
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (CompletelyRegularSpace X) → (CompletelyRegularSpace Y) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge X Y)) → (CompletelyRegularSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge X Y)) → (CompletelyRegularSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.completelyRegularSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.completelyRegularSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.completelyRegularSpace_iff.mp h).2⟩
-- wedge-connected: Closed-point wedges and connected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (PreconnectedSpace X) → (PreconnectedSpace Y) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (PreconnectedSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (PreconnectedSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.preconnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.preconnectedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.preconnectedSpace_iff.mp h).2⟩
-- wedge-contractible-reflects: Closed-point wedges reflect contractibility
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (ContractibleSpace (TopologyByExample.ClosedPointWedge X Y)) → (ContractibleSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (ContractibleSpace (TopologyByExample.ClosedPointWedge X Y)) → (ContractibleSpace Y)) :=
    ⟨fun hX hY h ↦ by let := hX; let := hY; let := h; exact TopologyByExample.PolishSpaces.wedge_contractible_left (Y := Y), fun hX hY h ↦ by let := hX; let := hY; let := h; exact TopologyByExample.PolishSpaces.wedge_contractible_right (X := X)⟩
-- wedge-countable-extent-reflection: Countable extent reflected by closed-point wedges
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (∀ s : Set (TopologyByExample.ClosedPointWedge X Y), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (∀ s : Set (TopologyByExample.ClosedPointWedge X Y), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set Y, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))) :=
    ⟨fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).extent h).1, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).extent h).2⟩
-- wedge-dispersion-t1-ultra: Closed-point wedges of T₁ and ultraconnected dispersion-point spaces have a dispersion point
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T1Space X) → (TopologyByExample.UltraconnectedSpace Y) → (TopologyByExample.HasDispersionPoint X) → (TopologyByExample.HasDispersionPoint Y) → (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge X Y))) :=
    fun hX hY h1 h2 hd1 hd2 ↦ by let := hX; let := hY; let := h1; let := h2; let := hd1; let := hd2; exact TopologyByExample.ClosedPointWedge.hasDispersionPoint_of_t1_ultraconnected
-- wedge-dispersion-ultra-t1: Closed-point wedges of ultraconnected and T₁ dispersion-point spaces have a dispersion point
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.UltraconnectedSpace X) → (T1Space Y) → (TopologyByExample.HasDispersionPoint X) → (TopologyByExample.HasDispersionPoint Y) → (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge X Y))) :=
    fun hX hY h1 h2 hd1 hd2 ↦ by let := hX; let := hY; let := h1; let := h2; let := hd1; let := hd2; exact TopologyByExample.ClosedPointWedge.hasDispersionPoint_of_ultraconnected_t1
-- wedge-dyadic: Closed-point wedges of dyadic compacta are dyadic
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.DyadicSpace X) → (TopologyByExample.DyadicSpace Y) → (TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge X Y))) :=
    fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.CompactHausdorff.wedge_dyadic
-- wedge-f-space-reflection: Closed-point wedges reflect the F-space property
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.FSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.FSpace Y)) :=
    ⟨fun hX hY h ↦ by let := hX; let := hY; let := h; exact TopologyByExample.CompactHausdorff.wedge_fSpace_left (Y := Y), fun hX hY h ↦ by let := hX; let := hY; let := h; exact TopologyByExample.CompactHausdorff.wedge_fSpace_right (X := X)⟩
-- wedge-first-countable: Closed-point wedges and first countability
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (FirstCountableTopology X) → (FirstCountableTopology Y) → (FirstCountableTopology (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (FirstCountableTopology (TopologyByExample.ClosedPointWedge X Y)) → (FirstCountableTopology X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (FirstCountableTopology (TopologyByExample.ClosedPointWedge X Y)) → (FirstCountableTopology Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.firstCountableTopology_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.firstCountableTopology_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.firstCountableTopology_iff.mp h).2⟩
-- wedge-has-nontrivial-convergent-sequence: Closed-point wedges and having a nontrivial convergent sequence
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.HasNontrivialConvergentSequence X) → (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.HasNontrivialConvergentSequence Y) → (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.HasNontrivialConvergentSequence X) ∨ (TopologyByExample.HasNontrivialConvergentSequence Y)) :=
    ⟨fun hX hY h1 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_hasNontrivialConvergentSequence_iff).mpr (Or.inl h1), fun hX hY h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_hasNontrivialConvergentSequence_iff).mpr (Or.inr h2), fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_hasNontrivialConvergentSequence_iff).mp h⟩
-- wedge-locally-connected: Closed-point wedges and locally connected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (LocallyConnectedSpace X) → (LocallyConnectedSpace Y) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (LocallyConnectedSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (LocallyConnectedSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.locallyConnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.locallyConnectedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.locallyConnectedSpace_iff.mp h).2⟩
-- wedge-not-homogeneous-lc-crowded-nlc: Closed-point wedges mixing a crowded locally compact Hausdorff summand with a nowhere locally compact summand are not homogeneous
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T2Space X) → (LocallyCompactSpace X) → (TopologyByExample.NowhereLocallyCompactSpace Y) → (TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.HasIsolatedPoint X)) :=
    fun hX hY ht2 hlc hnlc hhom ↦ by let := hX; let := hY; let := ht2; let := hlc; let := hnlc; exact Classical.byContradiction fun hno ↦ TopologyByExample.PolishSpaces.wedge_not_homogeneous_of_lc_crowded_nlc hno hhom
-- wedge-p-space: The P-space property and closed-point wedges
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.PSpace X) → (TopologyByExample.PSpace Y) → (TopologyByExample.PSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.PSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.PSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.PSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.PSpace Y)) :=
    ⟨fun _ _ hx hy ↦ (TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).pSpace_iff.mpr ⟨hx,hy⟩, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).pSpace_iff.mp h).1, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).pSpace_iff.mp h).2⟩
-- wedge-path-connected: Closed-point wedges and path connected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.PathPreconnectedSpace X) → (TopologyByExample.PathPreconnectedSpace Y) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.PathPreconnectedSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.PathPreconnectedSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.pathPreconnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.pathPreconnectedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.pathPreconnectedSpace_iff.mp h).2⟩
-- wedge-scattered: Closed-point wedges and scattered
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.ScatteredSpace X) → (TopologyByExample.ScatteredSpace Y) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.ScatteredSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.ScatteredSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.scatteredSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.scatteredSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.scatteredSpace_iff.mp h).2⟩
-- wedge-totally-separated: Closed-point wedges and totally separated
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TotallySeparatedSpace X) → (TotallySeparatedSpace Y) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TotallySeparatedSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TotallySeparatedSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.totallySeparatedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.totallySeparatedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.totallySeparatedSpace_iff.mp h).2⟩
-- wedge-ultraconnected-contractible: A closed-point wedge with an ultraconnected right summand is contractible if the left summand is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.UltraconnectedSpace Y) → (ContractibleSpace X) → (ContractibleSpace (TopologyByExample.ClosedPointWedge X Y))) :=
    fun hX hY hU hC ↦ by let := hX; let := hY; let := hU; let := hC; exact TopologyByExample.SatX2.Wedge.contractible_wedge_of_ultraconnected
-- wedge-ultraconnected-left-has-isolated-point: A closed-point wedge with a nontrivial ultraconnected left summand that has an isolated point has an isolated point
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.HasIsolatedPoint X) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.ClosedPointWedge X Y))) :=
    fun hX hY hU hI ↦ by let := hX; let := hY; let := hU; exact TopologyByExample.SatX2.Wedge.hasIsolatedPoint_wedge_of_ultraconnected_left hI
-- wedge-unique-sequential-limits: Unique sequential limits in closed-point wedges
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.UniqueSequentialLimitsSpace X) → (TopologyByExample.UniqueSequentialLimitsSpace Y) → (TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.UniqueSequentialLimitsSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.UniqueSequentialLimitsSpace Y)) :=
    ⟨fun _ _ hx hy ↦ (TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).unique_iff.mpr ⟨hx,hy⟩, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).unique_iff.mp h).1, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).unique_iff.mp h).2⟩
-- weight-at-most-c-t0-implies-cardinality-at-most-2-to-c: T₀ spaces of weight at most $\mathfrak{c}$ have cardinality at most $2^{\mathfrak{c}}$
example (X : Type u) [TopologicalSpace X] [T0Space X] [TopologyByExample.WeightAtMostContinuum X] :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum
-- well-based-implies-alpha-1: Well-based spaces have property $\alpha_1$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.WellBased X] :
    TopologyByExample.Alpha.Space .one X :=
    TopologyByExample.RadialMore.WellBased.alphaOne
-- well-based-implies-radial: Well-based spaces are radial
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.WellBased X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.RadialMore.radial
-- well-filtered-t0-implies-d-space: Well-filtered T₀ spaces are $d$-spaces
example (X : Type u) [TopologicalSpace X] [T0Space X] [TopologyByExample.WellFilteredSpace X] :
    TopologyByExample.DSpace X :=
    TopologyByExample.dSpace_of_wellFilteredSpace
-- well-founded-order-closed-rays-open-scattered: A space ordered so that every nonempty set has a minimal element and closed initial rays are open is scattered
noncomputable example := @TopologyByExample.scatteredSpace_of_wellFoundedLT_of_isOpen_Iic
assert_standard_axioms TopologyByExample.scatteredSpace_of_wellFoundedLT_of_isOpen_Iic
-- well-order-totally-separated: A well-ordered set with its order topology is totally separated
noncomputable example := @TopologyByExample.totallySeparatedSpace_of_wellFoundedLT
assert_standard_axioms TopologyByExample.totallySeparatedSpace_of_wellFoundedLT
-- yakovlev-corson-compact-hereditarily-meta-lindelof: Corson compact spaces are hereditarily meta-Lindelöf (Yakovlev’s theorem)
noncomputable example := @TopologyByExample.CompactHausdorff.corsonCompact_hereditarilyMetaLindelof
assert_standard_axioms TopologyByExample.CompactHausdorff.corsonCompact_hereditarilyMetaLindelof
-- zero-dimensional-implies-connected-quasicomponents: Zero-dimensional spaces have connected quasicomponents
example (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] :
    TopologyByExample.ConnectedQuasicomponents X :=
    TopologyByExample.ConnectedQuasicomponents.of_zeroDimensional
-- zero-dimensional-lindelof-implies-dim-at-most-one: Lindelöf zero-dimensional spaces have dimension at most one
example (X : Type u) [TopologicalSpace X] [LindelofSpace X] [ZeroDimensionalSpace X] :
    TopologyByExample.DimAtMostOneSpace X :=
    TopologyByExample.PolishSpaces.zeroDimensional_lindelof_dimAtMostOne
-- zero-dimensional-locally-compact-implies-compact-open-basis: Zero-dimensional locally compact spaces have a basis of compact open sets
example (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] [LocallyCompactSpace X] :
    PrespectralSpace X :=
    TopologyByExample.prespectralSpace_of_zeroDimensional_of_locallyCompact

end TopologyByExample.Generated.ContentCheck.Theorems00
