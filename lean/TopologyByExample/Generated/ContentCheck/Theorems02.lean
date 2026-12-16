/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Prelude
public import TopologyByExample.Axioms.Diamond
public import TopologyByExample.Axioms.ProperForcingAxiom
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Cardinals.Qualitative
public import TopologyByExample.ForbiddenTriples.Cardinals
public import TopologyByExample.ForbiddenTriples.Games
public import TopologyByExample.ForbiddenTriples.GamesCompact
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions0
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions1
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions2
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions3
public import TopologyByExample.ForbiddenTriples.LocalChains
public import TopologyByExample.ForbiddenTriples.LocalCharts
public import TopologyByExample.ForbiddenTriples.LocalPaths
public import TopologyByExample.ForbiddenTriples.Separation
public import TopologyByExample.ForbiddenTriples.SeparationRadial
public import TopologyByExample.ForbiddenTriples.SeparationTransitive
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Operators.CofiniteRefinement
public import TopologyByExample.Operators.CoherentRetract
public import TopologyByExample.Operators.CoreCardinalityTransfers
public import TopologyByExample.Operators.CoreDuplicateTransfers
public import TopologyByExample.Operators.CoreExtensionTransfers
public import TopologyByExample.Operators.CoreOnePointTransfers
public import TopologyByExample.Operators.CorePowerTransfers
public import TopologyByExample.Operators.CoreProductTransfers
public import TopologyByExample.Operators.CoreSumTransfers
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.DomainPowers
public import TopologyByExample.Operators.DuplicateKC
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
public import TopologyByExample.Operators.SmythPowerdomain.Countable
public import TopologyByExample.Operators.SmythPowerdomain.Scott
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Operators.WedgeBlowUpCovering
public import TopologyByExample.Operators.WedgeDomain
public import TopologyByExample.Spaces.AlephWords
public import TopologyByExample.Spaces.ArcProducts
public import TopologyByExample.Spaces.BlockTrees
public import TopologyByExample.Spaces.CocountableBouquet
public import TopologyByExample.Spaces.CocountableCopies
public import TopologyByExample.Spaces.CofiniteSigns
public import TopologyByExample.Spaces.CofiniteSuspension
public import TopologyByExample.Spaces.ColumnLimitProfile
public import TopologyByExample.Spaces.CompactHausdorffBatch13SuslinNSV
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.CozeroStarTree
public import TopologyByExample.Spaces.CutChain
public import TopologyByExample.Spaces.DoorPairs
public import TopologyByExample.Spaces.ErdosMonotone
public import TopologyByExample.Spaces.ErdosNonSigmaCompact
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.EulerComponents
public import TopologyByExample.Spaces.FiniteSupportCocountable
public import TopologyByExample.Spaces.FiniteSupportExtension
public import TopologyByExample.Spaces.FiniteSupportPaths
public import TopologyByExample.Spaces.FivePresentation
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.FourteenRealSubsets
public import TopologyByExample.Spaces.GoodDowker
public import TopologyByExample.Spaces.IncidenceChain
public import TopologyByExample.Spaces.IntervalFan
public import TopologyByExample.Spaces.LambdaCompactHulls
public import TopologyByExample.Spaces.LambdaMetacompactness
public import TopologyByExample.Spaces.LambdaPseudocompact
public import TopologyByExample.Spaces.LambdaRemainder
public import TopologyByExample.Spaces.LargeBlockTrees
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenSpectrum
public import TopologyByExample.Spaces.OrbitPairs
public import TopologyByExample.Spaces.PointStar
public import TopologyByExample.Spaces.RadialCubes
public import TopologyByExample.Spaces.StarHomotopy
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.TodorcevicStrongS
public import TopologyByExample.Spaces.TwoPoleExtension
public import TopologyByExample.Spaces.UltraHeights
public import TopologyByExample.Spaces.UltraconnectedSupports
public import TopologyByExample.Spaces.VanMill.General
public import TopologyByExample.Theorems.AbelianMinimal
public import TopologyByExample.Theorems.AbelianOrbitFinite
public import TopologyByExample.Theorems.AbelianSummands
public import TopologyByExample.Theorems.AlexandrovLocallyArcConnected
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AlmostDisjointnessPrinciples
public import TopologyByExample.Theorems.AlphaPairs
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.AntiSequential
public import TopologyByExample.Theorems.AnticompactRadialPSpace
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcIndiscreteProduct
public import TopologyByExample.Theorems.ArcLikePlanarity
public import TopologyByExample.Theorems.ArcObstructions
public import TopologyByExample.Theorems.ArcScattered
public import TopologyByExample.Theorems.ArtinianHomology
public import TopologyByExample.Theorems.AuxiliaryStudyTheorems
public import TopologyByExample.Theorems.BaloghCatalogue
public import TopologyByExample.Theorems.BelowMeasurable
public import TopologyByExample.Theorems.BetaPairs
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.BiconnectedSmallNormal
public import TopologyByExample.Theorems.BiconnectedStrong
public import TopologyByExample.Theorems.BiconnectedT0
public import TopologyByExample.Theorems.BinaryCW
public import TopologyByExample.Theorems.BinaryHomology
public import TopologyByExample.Theorems.BinaryHomotopy
public import TopologyByExample.Theorems.BingMetrization
public import TopologyByExample.Theorems.BlockWords
public import TopologyByExample.Theorems.BoxCozero
public import TopologyByExample.Theorems.CSpaceContraction
public import TopologyByExample.Theorems.CWCompact1D
public import TopologyByExample.Theorems.CWCompactTheorems
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexOperators
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWGraphRank
public import TopologyByExample.Theorems.CWHopf
public import TopologyByExample.Theorems.CWNormal
public import TopologyByExample.Theorems.CWSubmetrizable
public import TopologyByExample.Theorems.CWTorus
public import TopologyByExample.Theorems.CWWeakDimension
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CardinalArithmeticCases
public import TopologyByExample.Theorems.CardinalityAlephOne
public import TopologyByExample.Theorems.CardinalityBounds
public import TopologyByExample.Theorems.CascadeCountablyCompact
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CdhOrbits
public import TopologyByExample.Theorems.CechPospisil
public import TopologyByExample.Theorems.CellDimension
public import TopologyByExample.Theorems.ChaberCountablyCompact
public import TopologyByExample.Theorems.ChainBases
public import TopologyByExample.Theorems.ChartCardinality
public import TopologyByExample.Theorems.ChartOrbits
public import TopologyByExample.Theorems.ChoquetPairs
public import TopologyByExample.Theorems.ClopenExamples
public import TopologyByExample.Theorems.ClopenFixedOrbit
public import TopologyByExample.Theorems.ClopenHomeoGroup
public import TopologyByExample.Theorems.ClosedCompactTests
public import TopologyByExample.Theorems.ClosedCountablyCompactCover
public import TopologyByExample.Theorems.ClosedCoverTransfers
public import TopologyByExample.Theorems.ClosedDiscreteContinuum
public import TopologyByExample.Theorems.ClosedExtensionSelectionGames
public import TopologyByExample.Theorems.ClosedPPointCopies
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.ClosureCardinality
public import TopologyByExample.Theorems.CofiniteConnected
public import TopologyByExample.Theorems.CofinitePairs
public import TopologyByExample.Theorems.CoherentFirstLocal
public import TopologyByExample.Theorems.CollapseQuotient
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CollectionwisePairs
public import TopologyByExample.Theorems.CompactBiconnectedAndIndiscreteTransfers
public import TopologyByExample.Theorems.CompactBiconnectedObstructions
public import TopologyByExample.Theorems.CompactHausdorffBatch13WatsonFleissner
public import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
public import TopologyByExample.Theorems.CompactHausdorffBatch4ZfcTheorems
public import TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
public import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
public import TopologyByExample.Theorems.CompactHausdorffTransfers
public import TopologyByExample.Theorems.CompactLocalInfiniteOrder
public import TopologyByExample.Theorems.CompactOpenHomeoProducts
public import TopologyByExample.Theorems.CompactOrbitCounts
public import TopologyByExample.Theorems.CompactParacompactTransfers
public import TopologyByExample.Theorems.CompactScatteredAndT1Biconnected
public import TopologyByExample.Theorems.CompactSupportBounds
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.ComplementEscape
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.CompletelyMetrizableUnion
public import TopologyByExample.Theorems.CompletelyNormalCoherent
public import TopologyByExample.Theorems.CompletelyRegularPseudocompactBaire
public import TopologyByExample.Theorems.Composants
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.Consolidated.AsphericalCW
public import TopologyByExample.Theorems.ContinuousMapSecondCountable
public import TopologyByExample.Theorems.ConvexLocalArcs
public import TopologyByExample.Theorems.CoreCompactNormal
public import TopologyByExample.Theorems.CoreCompactTransfers
public import TopologyByExample.Theorems.CorkscrewTreeHomeoFixed
public import TopologyByExample.Theorems.CountableBaireCoherence
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.CountableClopens
public import TopologyByExample.Theorems.CountableDimension
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.CountableExtentSum
public import TopologyByExample.Theorems.CountableOpenOrbits
public import TopologyByExample.Theorems.CountableRemainderMetacompact
public import TopologyByExample.Theorems.CountableScottSobriety
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CountableSpreadGDelta
public import TopologyByExample.Theorems.CountablyCompactFullNormality
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CoverPairs
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CuratedHundredResolutions
public import TopologyByExample.Theorems.CuratedPruningPass1
public import TopologyByExample.Theorems.CuratedPruningPass2
public import TopologyByExample.Theorems.CuratedPruningPass3
public import TopologyByExample.Theorems.CutMore
public import TopologyByExample.Theorems.CutPointExamples
public import TopologyByExample.Theorems.CutPointMaps
public import TopologyByExample.Theorems.CutPointProduct
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.DeletedProduct
public import TopologyByExample.Theorems.DendriteTreeRepresentation
public import TopologyByExample.Theorems.DendriteUniversality
public import TopologyByExample.Theorems.Dendrites
public import TopologyByExample.Theorems.DenseCompleteGDelta
public import TopologyByExample.Theorems.DenseOpenRefinement
public import TopologyByExample.Theorems.DenseSubspaces
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.DimensionOrigins
public import TopologyByExample.Theorems.DimensionPairs
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteKernels
public import TopologyByExample.Theorems.DiscreteNaturalsPower
public import TopologyByExample.Theorems.DispersionHomeoFixed
public import TopologyByExample.Theorems.DispersionHomotopy
public import TopologyByExample.Theorems.DispersionLocallyConnectedObstructions
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryFrontierTheorems
public import TopologyByExample.Theorems.DomainTheoryLandmarks
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.DoorDimension
public import TopologyByExample.Theorems.DoubleUltrafilterWeakHausdorff
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerCompactProduct
public import TopologyByExample.Theorems.DowkerProduct
public import TopologyByExample.Theorems.DowkerTransfers
public import TopologyByExample.Theorems.DuplicateCovering
public import TopologyByExample.Theorems.EmbeddedArcs
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.EuclideanEmbedding
public import TopologyByExample.Theorems.ExactCardinalityTransfers
public import TopologyByExample.Theorems.ExtensionHSpace
public import TopologyByExample.Theorems.ExtensionTransfers
public import TopologyByExample.Theorems.FactorTransfers
public import TopologyByExample.Theorems.FewMapsConsequences
public import TopologyByExample.Theorems.FewOrbitActions
public import TopologyByExample.Theorems.FinalTopologyArcs
public import TopologyByExample.Theorems.FiniteDimensionalSobriety
public import TopologyByExample.Theorems.FiniteNeighbourhoods
public import TopologyByExample.Theorems.FirstCountableGroup
public import TopologyByExample.Theorems.FixedPointProduct
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullParacompact
public import TopologyByExample.Theorems.FunctionHomeoFixed
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GeneralTopologyDefinitions
public import TopologyByExample.Theorems.GenericPairs
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.GoSpaceMonotonicallyNormal
public import TopologyByExample.Theorems.GoodManifoldPairs
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.GroupPowerCharts
public import TopologyByExample.Theorems.HahnMazurkiewicz
public import TopologyByExample.Theorems.HalfLineCharts
public import TopologyByExample.Theorems.HarvestedImplications
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HereditarilyDecomposable
public import TopologyByExample.Theorems.HereditarilyUnicoherentSubcontinua
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomologyPairs
public import TopologyByExample.Theorems.HyperconnectedDimension
public import TopologyByExample.Theorems.IndecomposableContinua
public import TopologyByExample.Theorems.IndiscreteFactorArcs
public import TopologyByExample.Theorems.IsolatedPointHomeoGroups
public import TopologyByExample.Theorems.K3Pairs
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.KCSquareLocal
public import TopologyByExample.Theorems.Katetov
public import TopologyByExample.Theorems.LiphamLocallyConnectedObstructions
public import TopologyByExample.Theorems.LocalArcBasics
public import TopologyByExample.Theorems.LocalArcCardinality
public import TopologyByExample.Theorems.LocalBaseBounds
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalInversion
public import TopologyByExample.Theorems.LocalMoreObstructions
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalOrderCover
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LocallyCompactGroup
public import TopologyByExample.Theorems.LocallyPseudometrizableBaire
public import TopologyByExample.Theorems.LongPowerHomotopy
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.ManifoldDimension
public import TopologyByExample.Theorems.MeasurableExamples
public import TopologyByExample.Theorems.MengerNotHurewicz
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetacompactnessSigmaLocallyFiniteBase
public import TopologyByExample.Theorems.MetricSigmaBasis
public import TopologyByExample.Theorems.MonotoneCover
public import TopologyByExample.Theorems.MonotoneMapsAndLimits
public import TopologyByExample.Theorems.NagataSmirnov
public import TopologyByExample.Theorems.NestedSubcontinua
public import TopologyByExample.Theorems.NetworkKernels
public import TopologyByExample.Theorems.NetworkPairs
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.NoetherianGames
public import TopologyByExample.Theorems.NoetherianGroups
public import TopologyByExample.Theorems.NoetherianParacompact
public import TopologyByExample.Theorems.NoetherianSemiregular
public import TopologyByExample.Theorems.NoetherianValues
public import TopologyByExample.Theorems.NyikosPower
public import TopologyByExample.Theorems.OmegaBounded
public import TopologyByExample.Theorems.OnePointCompactification
public import TopologyByExample.Theorems.OnePointCompactificationKC
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenExtensionArcObstruction
public import TopologyByExample.Theorems.OpenExtensionArcs
public import TopologyByExample.Theorems.OpenPartCompactMetacompact
public import TopologyByExample.Theorems.OpenPartMetacompact
public import TopologyByExample.Theorems.OpenProblemTheorems
public import TopologyByExample.Theorems.OrdConnectedCofinal
public import TopologyByExample.Theorems.OrderConnectedIntervals
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.OrderIntervals
public import TopologyByExample.Theorems.OrderMoreCozero
public import TopologyByExample.Theorems.OrderPairs
public import TopologyByExample.Theorems.OrderRefinement
public import TopologyByExample.Theorems.OrderScott
public import TopologyByExample.Theorems.OrderSeqCompact
public import TopologyByExample.Theorems.OrderTopology
public import TopologyByExample.Theorems.OrderTopologyIllustrations
public import TopologyByExample.Theorems.OrderedDimension
public import TopologyByExample.Theorems.OrderedOrbitCounts
public import TopologyByExample.Theorems.OrdinalClosure
public import TopologyByExample.Theorems.OrdinalExamples
public import TopologyByExample.Theorems.OrdinalPerfectNormality
public import TopologyByExample.Theorems.PPointHomogeneity
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesCompactness
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.PairDensity
public import TopologyByExample.Theorems.PairLoops
public import TopologyByExample.Theorems.ParaClosures
public import TopologyByExample.Theorems.ParaDirected
public import TopologyByExample.Theorems.ParaIsolated
public import TopologyByExample.Theorems.ParaOrigins
public import TopologyByExample.Theorems.ParacompactScattered
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PartitionTopology
public import TopologyByExample.Theorems.PathClasses
public import TopologyByExample.Theorems.PathDispersionUltraconnected
public import TopologyByExample.Theorems.PathlessCone
public import TopologyByExample.Theorems.PathlessConeLocal
public import TopologyByExample.Theorems.PathlessConeTransfers
public import TopologyByExample.Theorems.PathlessDegreeZero
public import TopologyByExample.Theorems.PathsWithoutSequences
public import TopologyByExample.Theorems.PerfectCountableProducts
public import TopologyByExample.Theorems.PerfectSecondCountableProduct
public import TopologyByExample.Theorems.PerfectlyNormalSigmaBasis
public import TopologyByExample.Theorems.PiAlexandrov
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PiBounds
public import TopologyByExample.Theorems.PiCWLocal
public import TopologyByExample.Theorems.PiChains
public import TopologyByExample.Theorems.PiCharacter
public import TopologyByExample.Theorems.PiCharacterTransfers
public import TopologyByExample.Theorems.PiCharts
public import TopologyByExample.Theorems.PiCharts4
public import TopologyByExample.Theorems.PiChoquet
public import TopologyByExample.Theorems.PiClopens
public import TopologyByExample.Theorems.PiClosedPoints
public import TopologyByExample.Theorems.PiCollection
public import TopologyByExample.Theorems.PiCollectionMore
public import TopologyByExample.Theorems.PiCompact
public import TopologyByExample.Theorems.PiCompact4
public import TopologyByExample.Theorems.PiCompactF
public import TopologyByExample.Theorems.PiCount4
public import TopologyByExample.Theorems.PiCountable
public import TopologyByExample.Theorems.PiCut
public import TopologyByExample.Theorems.PiDevelopments
public import TopologyByExample.Theorems.PiDoors
public import TopologyByExample.Theorems.PiFocal
public import TopologyByExample.Theorems.PiFundamental
public import TopologyByExample.Theorems.PiGeneric
public import TopologyByExample.Theorems.PiKSpaces
public import TopologyByExample.Theorems.PiLocal
public import TopologyByExample.Theorems.PiLocalCharts
public import TopologyByExample.Theorems.PiLocalOrder
public import TopologyByExample.Theorems.PiOrder4
public import TopologyByExample.Theorems.PiOrderTree
public import TopologyByExample.Theorems.PiOrdered
public import TopologyByExample.Theorems.PiOrdinalCozero
public import TopologyByExample.Theorems.PiOrdinals
public import TopologyByExample.Theorems.PiPaths
public import TopologyByExample.Theorems.PiReal4
public import TopologyByExample.Theorems.PiRefinements
public import TopologyByExample.Theorems.PiSelection
public import TopologyByExample.Theorems.PiSmirnov
public import TopologyByExample.Theorems.PiStar
public import TopologyByExample.Theorems.PiToronto
public import TopologyByExample.Theorems.PiUltra
public import TopologyByExample.Theorems.PiVectors
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PointStrategies
public import TopologyByExample.Theorems.PointTests
public import TopologyByExample.Theorems.PointwiseHSpace
public import TopologyByExample.Theorems.PointwiseSeparation
public import TopologyByExample.Theorems.PolishGraph
public import TopologyByExample.Theorems.PolishLineCompact
public import TopologyByExample.Theorems.PolishLineSums
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Theorems.PolishSpacesCompactDim
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesDimDecomp
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.PolishSpacesOperators2
public import TopologyByExample.Theorems.PolishSpacesOrderDim
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
public import TopologyByExample.Theorems.PolishSpacesZeroDimChar
public import TopologyByExample.Theorems.PolishSpacesZeroDimClose
public import TopologyByExample.Theorems.PowerGroups
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.ProductIndiscreteCollectionwise
public import TopologyByExample.Theorems.ProductTransfersExtra
public import TopologyByExample.Theorems.PropertyCombinations
public import TopologyByExample.Theorems.ProximalCovers
public import TopologyByExample.Theorems.ProximalDiagonal
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.PseudocompactCovers
public import TopologyByExample.Theorems.PunctiformActions
public import TopologyByExample.Theorems.QuasiSoberCompactOpenBasis
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.RealLineBiconnectedObstruction
public import TopologyByExample.Theorems.RealLineIllustrations
public import TopologyByExample.Theorems.RealUltrafilters
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RealcompactFibres
public import TopologyByExample.Theorems.RefinementSequences
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.RetractMetacompactness
public import TopologyByExample.Theorems.RightOrderOmegaOneTailBounded
public import TopologyByExample.Theorems.RigidStarTree
public import TopologyByExample.Theorems.SampleTrivialResolutions
public import TopologyByExample.Theorems.ScaleRealExamples
public import TopologyByExample.Theorems.ScatteredActions
public import TopologyByExample.Theorems.ScatteredMetricGDelta
public import TopologyByExample.Theorems.ScatteredStudyObstructions
public import TopologyByExample.Theorems.ScottCompleteLattice
public import TopologyByExample.Theorems.SecondScottSobriety
public import TopologyByExample.Theorems.SelectionCardinalResults
public import TopologyByExample.Theorems.SelectionCovers
public import TopologyByExample.Theorems.SemimetrizableProperties
public import TopologyByExample.Theorems.SeparableCompression
public import TopologyByExample.Theorems.SeparablePSpaceLocallyConnected
public import TopologyByExample.Theorems.SeparablePSpaceLocallyPathConnected
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SeparationPairs
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
public import TopologyByExample.Theorems.SharpOrbits
public import TopologyByExample.Theorems.SierpinskiContinuum
public import TopologyByExample.Theorems.SigmaCompactMetacompact
public import TopologyByExample.Theorems.SigmaCompactSubmetrizable
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SigmaRelativelyCompact
public import TopologyByExample.Theorems.SineResolutionAtomic
public import TopologyByExample.Theorems.SinglePointUnique
public import TopologyByExample.Theorems.SizeThreeGapResolutions
public import TopologyByExample.Theorems.SizeTwoGapResolutions
public import TopologyByExample.Theorems.SmallCardinalities
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SmallHomotopy
public import TopologyByExample.Theorems.SmallTranslations
public import TopologyByExample.Theorems.SpecializationContractions
public import TopologyByExample.Theorems.SpecializationPairs
public import TopologyByExample.Theorems.SpectralPairs
public import TopologyByExample.Theorems.StoneCechButterflyCH
public import TopologyByExample.Theorems.StoneCechConstruction
public import TopologyByExample.Theorems.StoneCechUniversal
public import TopologyByExample.Theorems.StoneFactors
public import TopologyByExample.Theorems.StoneMetricProducts
public import TopologyByExample.Theorems.StrategicSelectionGames
public import TopologyByExample.Theorems.StrongZeroPairs
public import TopologyByExample.Theorems.StronglyConnectedCovering
public import TopologyByExample.Theorems.StronglyConnectedHomology
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SubmetrizableCccCard
public import TopologyByExample.Theorems.SumOpenPathComponents
public import TopologyByExample.Theorems.SumWeakSeparationTransfers
public import TopologyByExample.Theorems.T0BiconnectedNoDispersionObstructions
public import TopologyByExample.Theorems.T1BiconnectedTPD
public import TopologyByExample.Theorems.TelgarskyMenger
public import TopologyByExample.Theorems.TightP
public import TopologyByExample.Theorems.TightnessNetworkBounds
public import TopologyByExample.Theorems.TorontoBeta
public import TopologyByExample.Theorems.TorontoPairs
public import TopologyByExample.Theorems.TorontoTraces
public import TopologyByExample.Theorems.TotallySeparatedInversion
public import TopologyByExample.Theorems.Towers
public import TopologyByExample.Theorems.TriageBatch10Theorems
public import TopologyByExample.Theorems.TriageBatch2Theorems
public import TopologyByExample.Theorems.TriageBatch3Theorems
public import TopologyByExample.Theorems.TriageBatch4Theorems
public import TopologyByExample.Theorems.TriageBatch5Theorems
public import TopologyByExample.Theorems.TriageBatch6Theorems
public import TopologyByExample.Theorems.TriageBatch7Theorems
public import TopologyByExample.Theorems.TriageBatch9Theorems
public import TopologyByExample.Theorems.UltraHomotopy
public import TopologyByExample.Theorems.UltraconnectedArcProduct
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniformConeCovering
public import TopologyByExample.Theorems.UniformConeLocalProperties
public import TopologyByExample.Theorems.UniformConeTransfers
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.UniqueSequentialPaths
public import TopologyByExample.Theorems.WeakConvergence
public import TopologyByExample.Theorems.WeakSeparationPFA
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.WedgeAbelian
public import TopologyByExample.Theorems.WedgeHomotopyAndBaireTransfers
public import TopologyByExample.Theorems.WedgeRigid
public import TopologyByExample.Theorems.WeightBounds
public import TopologyByExample.Theorems.WeightExamples
public import TopologyByExample.Theorems.WellFilteredKC
public import TopologyByExample.Theorems.WellOrder
public meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Machine check of canonical theorems (shard 02)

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

namespace TopologyByExample.Generated.ContentCheck.Theorems02

/-! ## Theorems and induced clauses with status `lean` -/

-- acyclic-implies-torsion-free-homology: Acyclic spaces have torsion-free homology
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AcyclicSpace X] :
    TopologyByExample.TorsionFreeHomologySpace X :=
    TopologyByExample.CWComplexes.acyclic_torsionFreeHomology
-- acyclic-simply-connected-implies-aspherical: Acyclic simply connected spaces are aspherical
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AcyclicSpace X] [SimplyConnectedSpace X] :
    TopologyByExample.AsphericalSpace X :=
    TopologyByExample.asphericalSpace_of_acyclic_simplyConnected
-- admits-group-structure-weakly-locally-compact-implies-paracompact: Weakly locally compact topological groups are paracompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [WeaklyLocallyCompactSpace X] :
    ParacompactSpace X :=
    by obtain ⟨g, hg⟩ := (inferInstance : TopologyByExample.AdmitsTopologicalGroupStructure X).out; exact TopologyByExample.paracompactSpace_of_weaklyLocallyCompactSpace_of_isTopologicalGroup (G := X)
-- admits-topological-group-structure-fixed-point-property-implies-subsingleton: Topological groups with the fixed-point property have at most one point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [TopologyByExample.FixedPointProperty X] :
    Subsingleton X :=
    TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_fixedPointProperty_subsingleton
-- admits-topological-group-structure-implies-bihomogeneous: Spaces admitting a topological group structure are bihomogeneous
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    TopologyByExample.BihomogeneousSpace X :=
    TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous
-- admits-topological-group-structure-k-omega-1-space-implies-strongly-paracompact: A space that admits a topological group structure and is a $k_{\omega,1}$-space is strongly paracompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    TopologyByExample.StronglyParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T464 _ _ inferInstance h2 hn)
-- adp-equals-dp: The almost disjointness principle cardinal $\mathfrak{adp}$ equals $\mathfrak{dp}$
noncomputable example := @TopologyByExample.AlmostDisjointnessPrinciples.adp_eq_dp
assert_standard_axioms TopologyByExample.AlmostDisjointnessPrinciples.adp_eq_dp
-- aleph-space-k-omega-3-space-implies-cardinality-less-than-2-to-c: A space that is an $\aleph$-space and a $k_{\omega,3}$-space has cardinality less than $2^{\mathfrak c}$
example (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) (h2 : TopologyByExample.CompactTests.KOmega true X) :
    Cardinal.mk X < 2 ^ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T765 _ _ h1 hn h2)
-- aleph-zero-space-implies-regular-hausdorff: $\aleph_0$-spaces are regular Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) :
    RegularSpace X ∧ T2Space X :=
    TopologyByExample.Networks.AlephZero.regularHausdorff h1
-- aleph-zero-space-scattered-implies-strongly-zero-dimensional: A space that is an $\aleph_0$-space and scattered is strongly zero-dimensional
example (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T505 _ _ h1 inferInstance hn)
-- alexandroff-duplicate-cardinality-at-most-2-to-c: Alexandroff duplicates and cardinality at most $2^{\mathfrak c}$
example (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk (TopologyByExample.AlexandroffDuplicate X) ≤ 2 ^ Cardinal.continuum) ↔ (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.AlexandroffDuplicate.lePowerContinuum_iff
-- alexandroff-duplicate-cardinality-at-most-c: Alexandroff duplicates and cardinality at most $\mathfrak c$
example (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk (TopologyByExample.AlexandroffDuplicate X) ≤ Cardinal.continuum) ↔ (Cardinal.mk X ≤ Cardinal.continuum) :=
    TopologyByExample.AlexandroffDuplicate.leContinuum_iff
-- alexandroff-duplicate-cardinality-c: Alexandroff duplicates and cardinality equal to $\mathfrak c$
example (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk (TopologyByExample.AlexandroffDuplicate X) = Cardinal.continuum) ↔ (Cardinal.mk X = Cardinal.continuum) :=
    TopologyByExample.AlexandroffDuplicate.eqContinuum_iff
-- alexandroff-duplicate-completely-normal: Complete normality and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (CompletelyNormalSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (CompletelyNormalSpace X) :=
    TopologyByExample.AlexandroffDuplicate.completelyNormalSpace_iff
-- alexandroff-duplicate-core-compact: An Alexandroff duplicate is core-compact iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.CoreCompactSpace X) :=
    TopologyByExample.AlexandroffDuplicate.coreCompactSpace_iff
-- alexandroff-duplicate-countable-homeomorphism-group: Countability of the homeomorphism group descends from the Alexandroff duplicate
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.CountableHomeomorphismGroup X)) :=
    (TopologyByExample.HomeoGroups.duplicateExtension X).countableGroup
-- alexandroff-duplicate-countably-compact: Countable compactness and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (CountablyCompactSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (CountablyCompactSpace X) :=
    TopologyByExample.AlexandroffDuplicate.countablyCompactSpace_iff
-- alexandroff-duplicate-countably-paracompact: Countable paracompactness and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountablyParacompactSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.CountablyParacompactSpace X) :=
    TopologyByExample.AlexandroffDuplicate.countablyParacompactSpace_iff
-- alexandroff-duplicate-discrete: Discreteness and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (DiscreteTopology (TopologyByExample.AlexandroffDuplicate X)) ↔ (DiscreteTopology X) :=
    TopologyByExample.AlexandroffDuplicate.discreteTopology_iff
-- alexandroff-duplicate-finite-cantor-bendixson-rank: Finite Cantor–Bendixson rank and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FiniteCantorBendixsonRankSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.FiniteCantorBendixsonRankSpace X) :=
    TopologyByExample.AlexandroffDuplicate.finiteCantorBendixsonRankSpace_iff
-- alexandroff-duplicate-finite: Finiteness and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (Finite (TopologyByExample.AlexandroffDuplicate X)) ↔ (Finite X) :=
    TopologyByExample.AlexandroffDuplicate.finite_iff
-- alexandroff-duplicate-frechet-urysohn: The Fréchet–Urysohn property and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (FrechetUrysohnSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (FrechetUrysohnSpace X) :=
    TopologyByExample.AlexandroffDuplicate.frechetUrysohnSpace_iff
-- alexandroff-duplicate-fully-normal: Full normality passes from an Alexandroff duplicate to its space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.FullyT4Space (TopologyByExample.AlexandroffDuplicate X) ∧ T1Space (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.FullyT4Space X ∧ T1Space X)) :=
    TopologyByExample.AlexandroffDuplicate.fullyNormalSpace_of_duplicate
-- alexandroff-duplicate-fully-t4: Full T₄ passes from an Alexandroff duplicate to its space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.FullyT4Space (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.FullyT4Space X)) :=
    TopologyByExample.AlexandroffDuplicate.fullyT4Space_of_duplicate
-- alexandroff-duplicate-has-closed-point: A nonempty Alexandroff duplicate has a closed point
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.HasClosedPoint (TopologyByExample.AlexandroffDuplicate X))) :=
    TopologyByExample.AlexandroffDuplicate.hasClosedPoint
-- alexandroff-duplicate-has-isolated-point: A nonempty Alexandroff duplicate has an isolated point
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.HasIsolatedPoint (TopologyByExample.AlexandroffDuplicate X))) :=
    TopologyByExample.AlexandroffDuplicate.hasIsolatedPoint
-- alexandroff-duplicate-hereditarily-paracompact-reflection: Alexandroff duplicates reflect hereditary paracompactness
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.HereditarilyParacompactSpace X)) :=
    fun _ ↦ TopologyByExample.AlexandroffDuplicate.paracompact_reflect
-- alexandroff-duplicate-open-orbits: An Alexandroff duplicate of a T₁ space with open orbits has discrete base
example (X : Type u) [TopologicalSpace X] :
    ((T1Space X) → (TopologyByExample.OpenOrbitsSpace (TopologyByExample.AlexandroffDuplicate X)) → (DiscreteTopology X)) :=
    TopologyByExample.AlexandroffDuplicate.discrete_of_openOrbits
-- alexandroff-duplicate-paracompact: Paracompactness and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (ParacompactSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (ParacompactSpace X) :=
    TopologyByExample.AlexandroffDuplicate.paracompactSpace_iff
-- alexandroff-duplicate-perfectly-normal: Perfect normality passes from an Alexandroff duplicate to its space
example (X : Type u) [TopologicalSpace X] :
    ((PerfectlyNormalSpace (TopologyByExample.AlexandroffDuplicate X)) → (PerfectlyNormalSpace X)) :=
    TopologyByExample.AlexandroffDuplicate.perfectlyNormalSpace_of_duplicate
-- alexandroff-duplicate-reflects-sober: Sobriety passes from an Alexandroff duplicate to its base
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.SoberSpace X)) :=
    TopologyByExample.AlexandroffDuplicate.reflectSoberSpace
-- alexandroff-duplicate-rigid: Rigidity descends from the Alexandroff duplicate
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.RigidSpace (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.RigidSpace X)) :=
    (TopologyByExample.HomeoGroups.duplicateExtension X).rigid
-- alexandroff-duplicate-sequentially-compact: Sequential compactness and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (SeqCompactSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (SeqCompactSpace X) :=
    TopologyByExample.AlexandroffDuplicate.seqCompactSpace_iff
-- alexandroff-duplicate-sigma-locally-finite-base: Having a $\sigma$-locally finite base passes from an Alexandroff duplicate to its space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.SigmaLocallyFiniteBase X)) :=
    TopologyByExample.AlexandroffDuplicate.sigmaLocallyFiniteBase_of_duplicate
-- alexandroff-duplicate-t0: An Alexandroff duplicate is T₀ iff the space is
example (X : Type u) [TopologicalSpace X] :
    (T0Space (TopologyByExample.AlexandroffDuplicate X)) ↔ (T0Space X) :=
    TopologyByExample.AlexandroffDuplicate.t0Space_iff
-- alexandroff-duplicate-torsion-homeomorphism-group: The torsion property of the homeomorphism group descends from the Alexandroff duplicate
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.TorsionHomeomorphismGroup X)) :=
    (TopologyByExample.HomeoGroups.duplicateExtension X).torsion
-- alexandroff-duplicate-well-filtered: An Alexandroff duplicate is well-filtered iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.WellFilteredSpace X) :=
    TopologyByExample.AlexandroffDuplicate.wellFilteredSpace_iff
-- alexandroff-duplicate-zero-dimensional: Zero-dimensionality and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (ZeroDimensionalSpace X) :=
    TopologyByExample.AlexandroffDuplicate.zeroDimensionalSpace_iff
-- alexandrov-arc-connected-implies-locally-arc-connected: Alexandrov, Arc connected implies Locally arc connected
example (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [TopologyByExample.InjectivelyPathConnectedSpace X] :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X :=
    TopologyByExample.locallyInjectivelyPathConnectedSpace_of_alexandrovDiscrete
-- alexandrov-comparable-orbits: The compact-open topology on homeomorphisms of an Alexandrov space
noncomputable example := @TopologyByExample.compactOpen_of_comparable_orbits
assert_standard_axioms TopologyByExample.compactOpen_of_comparable_orbits
-- alexandrov-implies-first-countable: Alexandrov spaces are first countable
example (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] :
    FirstCountableTopology X :=
    inferInstance
-- alexandrov-implies-p-space: Every Alexandrov space is a P-space
example (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] :
    TopologyByExample.PSpace X :=
    TopologyByExample.alexandrov_pSpace
-- alexandrov-k-lindelof-implies-markov-menger: A space that is Alexandrov and k-Lindelöf is Markov Menger
example (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] (h2 : TopologyByExample.CoverGames.CountableSubcover .compact X) :
    TopologyByExample.CoverGames.Wins .point .fin .current X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T642 _ _ inferInstance h2 hn)
-- alexandrov-quasi-sober-implies-scott: Quasi-sober Alexandrov spaces have the Scott topology
example (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [QuasiSober X] :
    TopologyByExample.ScottTopologySpace X :=
    TopologyByExample.scott_of_alexandrov_quasiSober
-- alexandrov-ultraconnected-nullhomotopy: Compact-domain maps into nonempty ultraconnected Alexandrov spaces are nullhomotopic
noncomputable example := @TopologyByExample.LocalHomotopy.nullhomotopic_ultraconnected
assert_standard_axioms TopologyByExample.LocalHomotopy.nullhomotopic_ultraconnected
-- almost-discrete-biconnected-implies-omega-menger: A space that is almost discrete and biconnected is ω-Menger
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [TopologyByExample.BiconnectedSpace X] :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T758 _ _ inferInstance inferInstance hn)
-- almost-discrete-compact-implies-spectral: Compact almost discrete spaces are spectral
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [CompactSpace X] :
    SpectralSpace X :=
    TopologyByExample.AlmostDiscreteSpace.spectral
-- almost-discrete-connected-implies-has-dispersion-point: Connected almost discrete spaces have a dispersion point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [PreconnectedSpace X] :
    TopologyByExample.HasDispersionPoint X :=
    TopologyByExample.AlmostDiscreteSpace.dispersion
-- almost-discrete-countable-chain-condition-implies-countable: Almost discrete spaces satisfying the countable chain condition are countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    Countable X :=
    TopologyByExample.AlmostDiscreteSpace.countable h2
-- almost-discrete-homotopy-equivalence: The homotopy type of an almost discrete space
noncomputable example := @TopologyByExample.AlmostDiscreteSpace.homotopyEquiv
assert_standard_axioms TopologyByExample.AlmostDiscreteSpace.homotopyEquiv
-- almost-discrete-hyperconnected-implies-locally-contractible: A space that is almost discrete and hyperconnected is locally contractible
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [PreirreducibleSpace X] :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T508 _ _ inferInstance inferInstance hn)
-- almost-discrete-implies-finite-fundamental-group: Almost discrete spaces have finite fundamental groups
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.FiniteFundamentalGroupSpace X :=
    TopologyByExample.AlmostDiscreteSpace.finitePiOne
-- almost-discrete-implies-hereditarily-collectionwise-normal: Almost discrete spaces are hereditarily collectionwise normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.HereditarilyCollectionwiseNormalSpace X :=
    TopologyByExample.hereditaryCollectionwise_of_almostDiscrete
-- almost-discrete-implies-hfpp: Almost discrete spaces have the homeomorphism fixed-point property
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.HomeomorphismFixedPointProperty X :=
    TopologyByExample.almostDiscrete_hfpp
-- almost-discrete-not-semiregular-implies-locally-finite: Almost discrete spaces that fail semiregularity are locally finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] (h2 : ¬(TopologyByExample.SemiregularSpace X)) :
    TopologyByExample.LocallyFiniteSpace X :=
    TopologyByExample.AlmostDiscreteSpace.locallyFinite_of_not_semiregular h2
-- almost-discrete-symmetrizable-implies-monotonically-normal: A space that is almost discrete and symmetrizable is monotonically normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [TopologyByExample.Develop.Symmetrizable X] :
    TopologyByExample.MonotonicallyNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T306 _ _ inferInstance hn inferInstance)
-- almost-discrete-symmetrizable-implies-perfectly-normal: A space that is almost discrete and symmetrizable is perfectly normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [TopologyByExample.Develop.Symmetrizable X] :
    PerfectlyNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T053 _ _ inferInstance hn inferInstance)
-- almost-discrete-t1-implies-zero-dimensional: Almost discrete T₁ spaces are zero-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [T1Space X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensional_of_almostDiscrete
-- alpha-1-5-implies-alpha-2: $\alpha_{1.5}$ implies $\alpha_{2}$
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.Alpha.Space .half X) :
    TopologyByExample.Alpha.Space .two X :=
    TopologyByExample.Alpha.half_two h1
-- anticompact-arc-connected-implies-subsingleton: Every anticompact arc-connected space is a subsingleton
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.anticompact_injectivelyPathConnected_subsingleton
-- anticompact-countable-implies-hemicompact: Countable anticompact spaces are hemicompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [Countable X] :
    TopologyByExample.CompactTests.Hemicompact X :=
    TopologyByExample.AnticompactSpace.hemicompact
-- anticompact-gdelta-points-implies-k1-hausdorff: A space that is anticompact and has $G_\delta$ points is $k_1$-Hausdorff
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : ∀ x : X, IsGδ ({x} : Set X)) :
    TopologyByExample.CompactTests.KOneHausdorff X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T604 _ _ inferInstance h2 hn)
-- anticompact-implies-no-injective-convergent-sequence: Anticompact spaces have no nontrivial convergent sequence
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
    TopologyByExample.not_hasNontrivialConvergentSequence_of_anticompactSpace
-- anticompact-k1-implies-alexandrov: Anticompact k₁-spaces are Alexandrov
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [CompactlyCoherentSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.alexandrov_of_anticompact_k1
-- anticompact-locally-arc-connected-implies-discrete: Every anticompact locally arc connected space is discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] :
    DiscreteTopology X :=
    TopologyByExample.SizeThreeGapResolutions.discreteTopology_of_anticompact_locallyInjectivelyPathConnected
-- anticompact-markov-menger-implies-markov-k-menger: Anticompact Markov Menger spaces are Markov $k$-Menger
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .fin .current X) :
    TopologyByExample.CoverGames.Wins .compact .fin .current X :=
    TopologyByExample.CoverGames.markovK_of_anticompact h2
-- anticompact-radial-implies-p-space: Anticompact, Radial implies P-space
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [TopologyByExample.RadialSpace X] :
    TopologyByExample.PSpace X :=
    TopologyByExample.AnticompactSpace.pSpace_of_radialSpace
-- anticompact-sigma-relatively-compact-implies-markov-k-menger: Anticompact $\sigma$-relatively compact spaces are Markov $k$-Menger
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [TopologyByExample.CoverGames.SigmaRelative X] :
    TopologyByExample.CoverGames.Wins .compact .fin .current X :=
    TopologyByExample.CoverGames.markovK_of_anticompact_relative
-- anticompact-t1-weakly-locally-compact-implies-discrete: Weakly locally compact T₁ anticompact spaces are discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [T1Space X] [WeaklyLocallyCompactSpace X] :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_anticompactSpace_of_t1Space_of_weaklyLocallyCompactSpace
-- anticompact-topological-manifold-with-boundary-implies-omega-rothberger: A space that is anticompact and a topological manifold with boundary is ω-Rothberger
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.LocalModels.Manifold true X) :
    TopologyByExample.CoverGames.Wins .omega .one .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T708 _ _ inferInstance hn h2)
-- anticompact-weakly-locally-compact-implies-alexandrov: Weakly locally compact anticompact spaces are Alexandrov
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [WeaklyLocallyCompactSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.alexandrovDiscrete_of_anticompactSpace_of_weaklyLocallyCompactSpace
-- arc-connected-less-than-continuum-implies-subsingleton: Arc-connected spaces smaller than continuum have at most one point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_injectivelyPathConnectedSpace_of_cardinalityLessThanContinuum h2
-- arc-connected-no-nontrivial-convergent-sequence-implies-subsingleton: Every arc-connected space with no nontrivial convergent sequence is a subsingleton
example (X : Type u) [TopologicalSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    Subsingleton X :=
    TopologyByExample.injectivelyPathConnected_not_hasNontrivialConvergentSequence_subsingleton h2
-- arc-connected-scattered-implies-subsingleton: Arc-connected scattered spaces have at most one point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] [TopologyByExample.ScatteredSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_injectivelyPathConnectedSpace_of_scatteredSpace
-- arc-like-continua-planar: Arc-like continua are planar
noncomputable example := @TopologyByExample.ArcLike.HasIntervalMaps.exists_plane_embedding
assert_standard_axioms TopologyByExample.ArcLike.HasIntervalMaps.exists_plane_embedding
-- artinian-has-dispersion-point-implies-finite: Artinian spaces with a dispersion point are finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] [TopologyByExample.HasDispersionPoint X] :
    Finite X :=
    TopologyByExample.ArtinianSpace.finite_of_dispersion
-- artinian-implies-pseudocompact: Artinian spaces are pseudocompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] :
    TopologyByExample.PseudocompactSpace X :=
    TopologyByExample.ArtinianSpace.pseudocompact
-- artinian-t0-implies-scattered: Every Artinian T₀ space is scattered
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] [T0Space X] :
    TopologyByExample.ScatteredSpace X :=
    TopologyByExample.ArtinianSpace.scattered
-- attached-lines-abelian-fundamental-group-reflection: Attaching lines reflects abelian fundamental groups
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.AttachedLines X)) → (TopologyByExample.AbelianFundamentalGroupSpace X)) :=
    fun h ↦ by let := h; exact TopologyByExample.AttachedLines.abelian
-- attached-lines-alpha-4-reflects: Property $\alpha_4$ passes from a space with attached lines to the original space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.Alpha.Space .four (TopologyByExample.AttachedLines X)) → (TopologyByExample.Alpha.Space .four X)) :=
    fun h ↦ let _ := h; TopologyByExample.Alpha.lines
-- attached-lines-cardinality-at-most-2-to-c: A cardinality bound for the base of a space with attached lines
example (X : Type u) [TopologicalSpace X] :
    ((Cardinal.mk (TopologyByExample.AttachedLines X) ≤ 2 ^ Cardinal.continuum) → (Cardinal.mk X ≤ 2 ^ Cardinal.continuum)) :=
    TopologyByExample.AttachedLines.cardinal
-- attached-lines-congruence: Homeomorphisms extend over attached lines
noncomputable example := @TopologyByExample.AttachedLines.congr
assert_standard_axioms TopologyByExample.AttachedLines.congr
-- attached-lines-cut-point-space: Attaching lines to a nonempty connected T₁ space makes every point a cut point
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((PreconnectedSpace X) → (T1Space X) → (TopologyByExample.CutPointSpace (TopologyByExample.AttachedLines X))) :=
    fun h k ↦ by let := h; let := k; exact TopologyByExample.AttachedLines.cutPointSpace
-- attached-lines-dim-at-most-one-reflection: Attaching lines reflects covering dimension at most one
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.DimAtMostOneSpace (TopologyByExample.AttachedLines X)) → (TopologyByExample.DimAtMostOneSpace X)) :=
    fun h ↦ by let := h; exact TopologyByExample.AttachedLines.dimAtMostOne
-- attached-lines-finite-dimensional-reflection: The base of a space with attached lines inherits finite dimensionality
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.FiniteDimensionalSpace (TopologyByExample.AttachedLines X)) → (TopologyByExample.FiniteDimensionalSpace X)) :=
    fun h ↦ by let := h; exact TopologyByExample.AttachedLines.finiteDimensional
-- attached-lines-homotopy-equivalence: Attaching lines preserves homotopy type
noncomputable example := @TopologyByExample.AttachedLines.homotopyEquiv
assert_standard_axioms TopologyByExample.AttachedLines.homotopyEquiv
-- attached-lines-path-connected: Attaching lines preserves path connectedness
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace (TopologyByExample.AttachedLines X) :=
    TopologyByExample.AttachedLines.pathConnected
-- attached-lines-t2: Attaching lines preserves Hausdorffness
example (X : Type u) [TopologicalSpace X] [T2Space X] :
    T2Space (TopologyByExample.AttachedLines X) :=
    TopologyByExample.AttachedLines.t2
-- baire-hyperconnected-countable-dimensional-dense-singleton: Dense singletons in Baire hyperconnected countable-dimensional spaces
noncomputable example := @TopologyByExample.exists_dense_singleton_of_baire_preirreducible_countableDimensional
assert_standard_axioms TopologyByExample.exists_dense_singleton_of_baire_preirreducible_countableDimensional
-- basically-disconnected-completely-normal-hausdorff-implies-connected-quasicomponents: A space that is basically disconnected and completely normal Hausdorff has connected quasicomponents
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : CompletelyNormalSpace X ∧ T2Space X) :
    TopologyByExample.ConnectedQuasicomponents X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T480 _ _ inferInstance h2 hn)
-- basically-disconnected-connected-implies-strongly-connected: Connected basically disconnected spaces are strongly connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] [PreconnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.SatH.stronglyConnected_of_basicallyDisconnected
-- basically-disconnected-continuum-space-implies-countable-dimensional: A space that is basically disconnected and a continuum is countable-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) :
    TopologyByExample.CountableDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T785 _ _ inferInstance h2 hn)
-- basically-disconnected-continuum-space-implies-locally-pseudometrizable: A space that is basically disconnected and a continuum is locally pseudometrizable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) :
    TopologyByExample.LocallyPseudoMetrizableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T784 _ _ inferInstance h2 hn)
-- basically-disconnected-dowker-implies-totally-separated: A space that is basically disconnected and a Dowker space is totally separated
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : TopologyByExample.DowkerSpace (X)) :
    TotallySeparatedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T062 _ _ inferInstance h2 hn)
-- basically-disconnected-fully-normal-implies-connected-quasicomponents: A space that is basically disconnected and fully normal has connected quasicomponents
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : TopologyByExample.FullyT4Space X ∧ T1Space X) :
    TopologyByExample.ConnectedQuasicomponents X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T078 _ _ inferInstance hn h2)
-- basically-disconnected-fully-normal-implies-countable-dimensional: A space that is basically disconnected and fully normal is countable-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : TopologyByExample.FullyT4Space X ∧ T1Space X) :
    TopologyByExample.CountableDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T475 _ _ inferInstance hn h2)
-- basically-disconnected-hereditarily-realcompact-implies-zero-dimensional: A space that is basically disconnected and hereditarily realcompact is zero-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] [TopologyByExample.HereditarilyRealcompactSpace X] :
    ZeroDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T591 _ _ inferInstance inferInstance hn)
-- basically-disconnected-implies-cozero-complemented: Basically disconnected spaces are cozero complemented
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] :
    TopologyByExample.CozeroComplementedSpace X :=
    TopologyByExample.basicallyDisconnected_cozeroComplemented
-- basically-disconnected-implies-strongly-zero-dimensional: A space that is basically disconnected is strongly zero-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f2_1 _ _ inferInstance hn)
-- biconnected-continuous-images-real-functions: Real functions on images of locally connected spaces in biconnected spaces
noncomputable example := @TopologyByExample.BiconnectedSpace.eq_comp_of_continuous
assert_standard_axioms TopologyByExample.BiconnectedSpace.eq_comp_of_continuous
-- biconnected-implies-aspherical: Biconnected spaces are aspherical
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] :
    TopologyByExample.AsphericalSpace X :=
    TopologyByExample.BiconnectedSpace.aspherical
-- biconnected-implies-torsion-free-homology: Biconnected spaces have torsion-free homology
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] :
    TopologyByExample.TorsionFreeHomologySpace X :=
    TopologyByExample.BiconnectedSpace.torsionFreeHomology
-- biconnected-implies-trivial-first-homology: Biconnected spaces have trivial first homology
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] :
    TopologyByExample.TrivialFirstHomologySpace X :=
    TopologyByExample.BiconnectedSpace.trivialFirstHomology
-- biconnected-k-omega-3-space-implies-cardinality-less-than-2-to-c: A space that is biconnected and a $k_{\omega,3}$-space has cardinality less than $2^{\mathfrak c}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    Cardinal.mk X < 2 ^ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T253 _ _ inferInstance hn h2)
-- biconnected-k-omega-3-space-implies-compact: A space that is biconnected and a $k_{\omega,3}$-space is compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    CompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T668 _ _ inferInstance hn h2)
-- biconnected-k-omega-3-space-implies-countable-dense-homogeneous: A space that is biconnected and a $k_{\omega,3}$-space is countable dense homogeneous
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T408 _ _ inferInstance hn h2)
-- biconnected-k-omega-3-space-implies-finite-dimensional: A space that is biconnected and a $k_{\omega,3}$-space is finite-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.FiniteDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T234 _ _ inferInstance hn h2)
-- biconnected-k-omega-3-space-implies-lc: A space that is biconnected and a $k_{\omega,3}$-space is $LC$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    LocallyContractibleSpace (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T778 _ _ inferInstance h2 hn)
-- biconnected-k-omega-3-space-implies-locally-orderable: A space that is biconnected and a $k_{\omega,3}$-space is locally orderable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.LocallyOrderableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T462 _ _ inferInstance h2 hn)
-- biconnected-k-omega-3-space-implies-locally-simply-connected: A space that is biconnected and a $k_{\omega,3}$-space is locally simply connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.LocalHomotopy.LocalSimple (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T739 _ _ inferInstance h2 hn)
-- biconnected-k-omega-3-space-implies-toronto: A space that is biconnected and a $k_{\omega,3}$-space is Toronto
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.TorontoSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T211 _ _ inferInstance h2 hn)
-- biconnected-k-omega-3-space-implies-torsion-homeomorphism-group: A space that is biconnected and a $k_{\omega,3}$-space has a torsion homeomorphism group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.TorsionHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T203 _ _ inferInstance h2 hn)
-- biconnected-locally-arc-connected-implies-discrete: Locally arc-connected biconnected spaces are discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] :
    DiscreteTopology X :=
    TopologyByExample.BiconnectedSpace.discreteTopology_of_locallyInjectivelyPathConnectedSpace
-- biconnected-locally-euclidean-half-space-implies-compact: A space that is biconnected and locally a Euclidean half-space is compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Variable true X) :
    CompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T712 _ _ inferInstance hn h2)
-- biconnected-locally-euclidean-implies-sigma-locally-compact: A space that is biconnected and locally Euclidean is σ-locally compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Variable false X) :
    SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T740 _ _ inferInstance h2 hn)
-- biconnected-locally-n-euclidean-implies-k-omega-1-space: A space that is biconnected and locally $n$-Euclidean is a $k_{\omega,1}$-space
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Fixed false X) :
    TopologyByExample.CompactTests.KOmega false X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T864 _ _ inferInstance hn h2)
-- biconnected-not-quasi-sober-implies-not-weakly-contractible: A space that is biconnected and not quasi-sober is not weakly contractible
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : ¬(QuasiSober X)) :
    ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T532 _ _ inferInstance h2 hn)
-- biconnected-not-t0-implies-completely-normal: Biconnected spaces that are not T₀ are completely normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : ¬(T0Space X)) :
    CompletelyNormalSpace X :=
    TopologyByExample.completelyNormalSpace_of_biconnected_not_t0 h2
-- biconnected-not-t0-three-point-bound: Biconnected spaces that are not T₀ have at most three points
noncomputable example := @TopologyByExample.BiconnectedSpace.exists_three_cover_of_not_t0
assert_standard_axioms TopologyByExample.BiconnectedSpace.exists_three_cover_of_not_t0
-- biconnected-positive-singular-homology: Positive singular homology of biconnected spaces vanishes
noncomputable example := @TopologyByExample.BiconnectedSpace.subsingleton_singularHomology
assert_standard_axioms TopologyByExample.BiconnectedSpace.subsingleton_singularHomology
-- biconnected-scattered-implies-strongly-connected: Biconnected scattered spaces are strongly connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_biconnectedSpace_of_scatteredSpace
-- biconnected-t2-implies-punctiform: Hausdorff biconnected spaces are punctiform
example (X : Type u) [TopologicalSpace X] [T2Space X] [TopologyByExample.BiconnectedSpace X] :
    TopologyByExample.PunctiformSpace X :=
    TopologyByExample.PolishSpaces.biconnected_t2_punctiform
-- biconnected-ultraconnected-implies-omega-lindelof: A space that is biconnected and ultraconnected is ω-Lindelöf
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [TopologyByExample.UltraconnectedSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T056 _ _ inferInstance hn inferInstance)
-- biconnected-weakly-contractible-implies-zero-set-f-space: A space that is biconnected and weakly contractible is an F-space in the zero-set sense
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.ZeroSetFSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T622 _ _ inferInstance h2 hn)
-- bihomogeneous-abelian-homeo-implies-torsion-homeo: Bihomogeneous spaces with an abelian homeomorphism group have a torsion homeomorphism group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] :
    TopologyByExample.TorsionHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.bihomogeneous_abelian_torsion
-- bihomogeneous-implies-r0: Bihomogeneous spaces are R₀
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X] :
    R0Space X :=
    TopologyByExample.BihomogeneousSpace.r0
-- bing-collectionwise-normal-moore-metrization: Bing’s collectionwise-normal Moore-space theorem
noncomputable example := @TopologyByExample.metrizableSpace_of_collectionwiseNormal_development
assert_standard_axioms TopologyByExample.metrizableSpace_of_collectionwiseNormal_development
-- block-words-k-network: A k-network for the space of words
noncomputable example := @TopologyByExample.BlockWords.Block.k_network
assert_standard_axioms TopologyByExample.BlockWords.Block.k_network
-- block-words-moore: A development for the space of words
noncomputable example := @TopologyByExample.BlockWords.Block.moore
assert_standard_axioms TopologyByExample.BlockWords.Block.moore
-- bounding-dominating-splitting-numbers: The bounding, dominating and splitting numbers
noncomputable example := @TopologyByExample.CardinalCharacteristics.bounding_dominating_splitting_bounds
assert_standard_axioms TopologyByExample.CardinalCharacteristics.bounding_dominating_splitting_bounds
-- bounding-scale-concentration: Concentration of a bounding scale
noncomputable example := @TopologyByExample.ScaleSets.concentrated_withFiniteSupport
assert_standard_axioms TopologyByExample.ScaleSets.concentrated_withFiniteSupport
-- branching-dendrite-universality: A universality criterion for dendrites
noncomputable example := @TopologyByExample.DendriteSpace.exists_embedding_into_branching
assert_standard_axioms TopologyByExample.DendriteSpace.exists_embedding_into_branching
-- c-space-implies-basically-disconnected: $C$-spaces are basically disconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CSpace X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
    TopologyByExample.SatF.basicallyDisconnected_of_cSpace
-- c-space-implies-locally-contractible: $C$-spaces are locally contractible
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CSpace X] :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    TopologyByExample.LocalHomotopy.local_of_cSpace
-- c-space-implies-open-path-components: $C$-spaces have open path components
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CSpace X] :
    TopologyByExample.LocalHomotopy.OpenPathComponents (X) :=
    TopologyByExample.SatM.openPathComponents_of_cSpace
-- cardinality-2-to-c-implies-cardinality-at-most-2-to-c: A space that has cardinality equal to $2^{\mathfrak c}$ has cardinality at most $2^{\mathfrak{c}}$
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = 2 ^ Cardinal.continuum) :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.c1_2 _ h1 hn)
-- cardinality-2-to-c-implies-not-cardinality-less-than-2-to-c: A space that has cardinality equal to $2^{\mathfrak c}$ does not have cardinality less than $2^{\mathfrak c}$
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = 2 ^ Cardinal.continuum) :
    ¬(Cardinal.mk X < 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.c1_3 _ h1 hn)
-- cardinality-aleph-one-implies-uncountable: A space of cardinality $\aleph_1$ is uncountable
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph 1) :
    ¬(Countable X) :=
    TopologyByExample.CardinalityAlephOne.not_countable h1
-- cardinality-at-most-2-to-c-implies-below-measurable: Spaces of cardinality at most $2^{\mathfrak c}$ lie below every measurable cardinal
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :
    TopologyByExample.BelowMeasurable X :=
    TopologyByExample.BelowMeasurable.two_continuum h1
-- cardinality-at-most-c-not-less-implies-cardinality-c: Every space of cardinality at most $\mathfrak{c}$ and not smaller than $\mathfrak{c}$ has cardinality $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ Cardinal.continuum) (h2 : ¬(Cardinal.mk X < Cardinal.continuum)) :
    Cardinal.mk X = Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.cardinalityContinuum_of_le_of_not_lt h1 h2
-- cardinality-c-implies-not-cardinality-less-than-c: A space of cardinality $\mathfrak{c}$ does not have cardinality less than $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.continuum) :
    ¬(Cardinal.mk X < Cardinal.continuum) :=
    TopologyByExample.cardinalityContinuum_not_less h1
-- cardinality-less-than-2-to-c-implies-cardinality-at-most-2-to-c: A space that has cardinality less than $2^{\mathfrak c}$ has cardinality at most $2^{\mathfrak{c}}$
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X < 2 ^ Cardinal.continuum) :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.c1_4 _ h1 hn)
-- cardinality-less-than-c-implies-not-closed-discrete-continuum: Spaces of cardinality less than $\mathfrak{c}$ have no closed discrete subset of cardinality $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) :
    ¬(∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :=
    TopologyByExample.SizeTwoGapResolutions.not_closedDiscreteContinuum_of_cardinalityLessThanContinuum h1
-- cardinality-less-than-c-k-omega-3-space-implies-totally-disconnected: A space that has cardinality less than $\mathfrak{c}$ and is a $k_{\omega,3}$-space is totally disconnected
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TotallyDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T286 _ _ h1 h2 hn)
-- cardinality-less-than-c-weakly-contractible-implies-pseudocompact: A space that has cardinality less than $\mathfrak{c}$ and is weakly contractible is pseudocompact
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.PseudocompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T451 _ _ h1 hn h2)
-- ccc-dense-subspace: Dense subspaces inherit the countable chain condition
noncomputable example := @TopologyByExample.ccc_of_isDenseInducing
assert_standard_axioms TopologyByExample.ccc_of_isDenseInducing
-- ccc-hereditarily-collectionwise-normal-implies-countable-spread: Hereditarily collectionwise normal spaces with the countable chain condition have countable spread
example (X : Type u) [TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [TopologyByExample.HereditarilyCollectionwiseNormalSpace X] :
    TopologyByExample.CountableSpread X :=
    TopologyByExample.SatM.countableSpread_of_ccc_hereditarilyCollectionwiseNormal h1
-- cdh-countable-open-discrete: Countable open subspaces of second-countable countable dense homogeneous spaces are discrete
noncomputable example := @TopologyByExample.CdhOrbits.discrete_of_countable_open
assert_standard_axioms TopologyByExample.CdhOrbits.discrete_of_countable_open
-- cdh-orbit-decomposition: Orbit decomposition of second-countable countable dense homogeneous spaces
noncomputable example := @TopologyByExample.CdhOrbits.decomposition
assert_standard_axioms TopologyByExample.CdhOrbits.decomposition
-- cech-complete-countable-network-implies-gdelta-diagonal: A space that is Čech complete and has a countable network has a $G_\delta$-diagonal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] [TopologyByExample.CountableNetwork X] :
    IsGδ (Set.diagonal X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T343 _ _ inferInstance inferInstance hn)
-- cech-complete-countable-network-implies-monotonically-normal: A space that is Čech complete and has a countable network is monotonically normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] [TopologyByExample.CountableNetwork X] :
    TopologyByExample.MonotonicallyNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T154 _ _ inferInstance inferInstance hn)
-- cech-complete-implies-k3-space: Čech-complete spaces are $k_3$-spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] :
    TopologyByExample.CompactTests.KThree X :=
    TopologyByExample.CompactTests.three_of_cech
-- cech-complete-paracompact-submetrizable-implies-metrizable: Paracompact submetrizable Čech-complete spaces are metrizable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] [ParacompactSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.metrizable_of_cech_paracompact_submetrizable
-- cech-pospisil: The Čech–Pospíšil lower-character theorem
noncomputable example := @TopologyByExample.CardinalFunctions.two_power_le_cardinal_of_le_localCharacter
assert_standard_axioms TopologyByExample.CardinalFunctions.two_power_le_cardinal_of_le_localCharacter
-- cgwh-noetherian-implies-countable-homeomorphism-group: A space that is CGWH and Noetherian has a countable homeomorphism group
example (X : Type u) [TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) [TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.CountableHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T091 _ _ h1 hn inferInstance)
-- cgwh-noetherian-implies-door: A space that is CGWH and Noetherian is a door space
example (X : Type u) [TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) [TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.DoorSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T289 _ _ h1 hn inferInstance)
-- cgwh-noetherian-implies-locally-arc-connected: A space that is CGWH and Noetherian is locally arc connected
example (X : Type u) [TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) [TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T148 _ _ h1 hn inferInstance)
-- ch-cardinality-aleph-one-implies-cardinality-c: Under CH a space of size $\aleph_1$ has cardinality continuum
example (a1 : Cardinal.continuum.{0} = Cardinal.aleph 1) (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph 1) :
    Cardinal.mk X = Cardinal.continuum :=
    TopologyByExample.Cardinals.mk_eq_continuum_of_ch a1 h1
-- ch-closed-p-point-copy: A closed remainder copy making a prescribed point a P-point
noncomputable example := @TopologyByExample.StoneCechRemainder.exists_closed_pPoint_copy
assert_standard_axioms TopologyByExample.StoneCechRemainder.exists_closed_pPoint_copy
-- ch-implies-bounding-number-aleph-one: The continuum hypothesis implies $\mathfrak b=\aleph_1$
noncomputable example := @TopologyByExample.TodorcevicStrongS.boundingNumber_eq_aleph_one_of_ch
assert_standard_axioms TopologyByExample.TodorcevicStrongS.boundingNumber_eq_aleph_one_of_ch
-- ch-p-point-homogeneity: P-point homogeneity under CH
noncomputable example := @TopologyByExample.StoneCechRemainder.exists_homeomorph_pPoints
assert_standard_axioms TopologyByExample.StoneCechRemainder.exists_homeomorph_pPoints
-- ch-separable-scattered-completely-normal-implies-hereditarily-separable: Under CH, separable scattered completely normal spaces are hereditarily separable
noncomputable example := @TopologyByExample.CompactHausdorff.ch_separable_scattered_completelyNormal_hereditarilySeparable
assert_standard_axioms TopologyByExample.CompactHausdorff.ch_separable_scattered_completelyNormal_hereditarilySeparable
-- character-small-closure-witness: Small subsets witnessing closure
noncomputable example := @TopologyByExample.CardinalFunctions.exists_small_closure_witness
assert_standard_axioms TopologyByExample.CardinalFunctions.exists_small_closure_witness
-- clopen-subspace-compact-open-homeo-group: The compact-open group property passes to clopen subspaces
noncomputable example := @TopologyByExample.HomeoGroups.compactOpenHomeoGroup_of_isClopen
assert_standard_axioms TopologyByExample.HomeoGroups.compactOpenHomeoGroup_of_isClopen
-- closed-countably-compact-cover: Closed countably compact covers give countable metacompactness
noncomputable example := @TopologyByExample.countablyMetacompactSpace_of_closed_countablyCompact_cover
assert_standard_axioms TopologyByExample.countablyMetacompactSpace_of_closed_countablyCompact_cover
-- closed-discrete-continuum-implies-not-countable-extent: A space with a closed discrete subset of cardinality $\mathfrak{c}$ does not have countable extent
example (X : Type u) [TopologicalSpace X] (h1 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :
    ¬(∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.not_countableExtent_of_exists_closed_discrete_continuum_le h1
-- closed-discrete-isolated-not-pseudocompact: A space with an infinite closed set of isolated points is not pseudocompact
noncomputable example := @TopologyByExample.not_pseudocompactSpace_of_isClosed_of_isOpen_singleton
assert_standard_axioms TopologyByExample.not_pseudocompactSpace_of_isClosed_of_isOpen_singleton
-- closed-extension-alexandrov-reflection: Closed extensions reflect Alexandrovness
example (X : Type u) [TopologicalSpace X] :
    ((AlexandrovDiscrete (TopologyByExample.ClosedExtension X)) → (AlexandrovDiscrete X)) :=
    fun h ↦ TopologyByExample.ClosedExtension.alexandrovDiscrete_iff.1 h
-- closed-extension-alexandrov: The closed extension of an Alexandrov space is Alexandrov
example (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] :
    AlexandrovDiscrete (TopologyByExample.ClosedExtension X) :=
    TopologyByExample.ClosedExtension.instAlexandrovDiscrete
-- closed-extension-baire: Every closed extension is Baire
example (X : Type u) [TopologicalSpace X] :
    ((BaireSpace (TopologyByExample.ClosedExtension X))) :=
    TopologyByExample.ClosedExtension.baireSpace
-- closed-extension-closed-subspace: A space is a closed subspace of its closed extension
noncomputable example := @TopologyByExample.ClosedExtension.isClosedEmbedding_some
assert_standard_axioms TopologyByExample.ClosedExtension.isClosedEmbedding_some
-- closed-extension-compact-open-homeo-group: Closed extension preserves and reflects having a compact-open topological homeomorphism group
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.CompactOpenHomeoGroup X) :=
    TopologyByExample.HomeoGroups.closedExtension_compactOpenHomeoGroup_iff
-- closed-extension-countable-extent: A closed extension preserves countable extent
example (X : Type u) [TopologicalSpace X] :
    ((∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set (TopologyByExample.ClosedExtension X), ¬ s.Countable → ∃ x, AccPt x (𝓟 s))) :=
    TopologyByExample.closedExtension_countableExtent
-- closed-extension-countable-tightness: Closed extensions and countable tightness
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.CountablyTightSpace X) :=
    TopologyByExample.GapTransfers.countablyTightSpace_closedExtension_iff
-- closed-extension-countably-paracompact: A closed extension is countably paracompact iff the space is countably compact
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.CountablyParacompactSpace (TopologyByExample.ClosedExtension X)) → (CountablyCompactSpace X)) ∧ ((CountablyCompactSpace X) → (TopologyByExample.CountablyParacompactSpace (TopologyByExample.ClosedExtension X))) :=
    ⟨TopologyByExample.ClosedExtension.countablyParacompactSpace_iff.1, TopologyByExample.ClosedExtension.countablyParacompactSpace_iff.2⟩
-- closed-extension-finite-cantor-bendixson-rank: Finite Cantor–Bendixson rank and closed extensions
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FiniteCantorBendixsonRankSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.FiniteCantorBendixsonRankSpace X) :=
    TopologyByExample.ClosedExtension.rank_transfer
-- closed-extension-fixed-point-property: Fixed points of continuous self-maps of closed extensions
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.FixedPointProperty X) → (TopologyByExample.FixedPointProperty (TopologyByExample.ClosedExtension X))) ∧ ((T1Space X) → (TopologyByExample.FixedPointProperty (TopologyByExample.ClosedExtension X))) :=
    ⟨fun h ↦ TopologyByExample.ClosedExtension.fixed_of_fpp_or_t1 (Or.inl h), fun h ↦ TopologyByExample.ClosedExtension.fixed_of_fpp_or_t1 (Or.inr h)⟩
-- closed-extension-frechet-urysohn-reflection: The Fréchet–Urysohn property and closed extensions
example (X : Type u) [TopologicalSpace X] :
    ((FrechetUrysohnSpace (TopologyByExample.ClosedExtension X)) → (FrechetUrysohnSpace X)) :=
    fun _ ↦ TopologyByExample.ClosedExtension.frechet_reflect
-- closed-extension-has-closed-point: Closed extensions preserve having a closed point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasClosedPoint X] :
    TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension X) :=
    TopologyByExample.hasClosedPoint_closedExtension
-- closed-extension-has-generic-point: A closed extension has a generic point
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasGenericPoint (TopologyByExample.ClosedExtension X))) :=
    TopologyByExample.ClosedExtension.hasGenericPoint
-- closed-extension-k1-space-reflection: Closed extensions reflect compact coherence
example (X : Type u) [TopologicalSpace X] :
    ((CompactlyCoherentSpace (TopologyByExample.ClosedExtension X)) → (CompactlyCoherentSpace X)) :=
    fun h ↦ @TopologyByExample.ClosedExtension.coherentBase _ _ h
-- closed-extension-lindelof: A closed extension is Lindelöf iff the space is
example (X : Type u) [TopologicalSpace X] :
    (LindelofSpace (TopologyByExample.ClosedExtension X)) ↔ (LindelofSpace X) :=
    TopologyByExample.ClosedExtension.lindelofSpace_iff
-- closed-extension-locally-path-connected: A closed extension is locally path connected
example (X : Type u) [TopologicalSpace X] :
    ((LocallyPathConnectedSpace (TopologyByExample.ClosedExtension X))) :=
    inferInstance
-- closed-extension-metacompact: A closed extension is metacompact iff the space is compact
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.MetacompactSpace (TopologyByExample.ClosedExtension X)) → (CompactSpace X)) ∧ ((CompactSpace X) → (TopologyByExample.MetacompactSpace (TopologyByExample.ClosedExtension X))) :=
    ⟨TopologyByExample.ClosedExtension.metacompactSpace_iff.1, TopologyByExample.ClosedExtension.metacompactSpace_iff.2⟩
-- closed-extension-noetherian: A closed extension is Noetherian iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologicalSpace.NoetherianSpace X) :=
    TopologyByExample.ClosedExtension.noetherianSpace_iff
-- closed-extension-not-almost-discrete: Closed extensions of nontrivial spaces are not almost discrete
example (X : Type u) [TopologicalSpace X] [Nontrivial X] :
    ((TopologyByExample.AlmostDiscreteSpace (TopologyByExample.ClosedExtension X)) → False) :=
    TopologyByExample.GapTransfers.not_almostDiscreteSpace_closedExtension
-- closed-extension-not-open-orbits: Closed extensions of nonempty spaces do not have open orbits
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension X)) → False) ∧ ((TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension X)) → False) :=
    ⟨TopologyByExample.HomeoGroups.closedExtension_not_openOrbits, TopologyByExample.HomeoGroups.closedExtension_not_homogeneous⟩
-- closed-extension-not-totally-separated: The closed extension of a nonempty space is not totally separated
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TotallySeparatedSpace (TopologyByExample.ClosedExtension X)) → False) :=
    TopologyByExample.ClosedExtension.not_totallySeparatedSpace
-- closed-extension-p-space: The P-space property and closed extensions
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.PSpace X) :=
    TopologyByExample.ClosedExtension.pSpace_iff
-- closed-extension-paracompact: A closed extension is paracompact iff the space is compact
example (X : Type u) [TopologicalSpace X] :
    ((ParacompactSpace (TopologyByExample.ClosedExtension X)) → (CompactSpace X)) ∧ ((CompactSpace X) → (ParacompactSpace (TopologyByExample.ClosedExtension X))) :=
    ⟨TopologyByExample.ClosedExtension.paracompactSpace_iff.1, TopologyByExample.ClosedExtension.paracompactSpace_iff.2⟩
-- closed-extension-rigid: A closed extension is rigid iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.RigidSpace X) :=
    TopologyByExample.HomeoGroups.closedExtension_rigid_iff
-- closed-extension-second-countable: A closed extension is second countable iff the space is
example (X : Type u) [TopologicalSpace X] :
    (SecondCountableTopology (TopologyByExample.ClosedExtension X)) ↔ (SecondCountableTopology X) :=
    TopologyByExample.ClosedExtension.secondCountableTopology_iff
-- closed-extension-sequentially-compact: A closed extension is sequentially compact iff the space is
example (X : Type u) [TopologicalSpace X] :
    (SeqCompactSpace (TopologyByExample.ClosedExtension X)) ↔ (SeqCompactSpace X) :=
    TopologyByExample.ClosedExtension.seqCompactSpace_iff
-- closed-extension-sigma-relatively-compact: A closed extension is σ-relatively compact iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.SigmaRelative (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.CoverGames.SigmaRelative X) :=
    TopologyByExample.SatX3.sigmaRelative_closedExtension_iff
-- closed-extension-small-cardinalities: Three and four points in a closed extension
example (X : Type u) [TopologicalSpace X] :
    ((Subsingleton X) ∨ (3 ≤ Cardinal.mk (TopologyByExample.ClosedExtension X))) ∧ ((4 ≤ Cardinal.mk (TopologyByExample.ClosedExtension X)) → (3 ≤ Cardinal.mk X)) ∧ ((3 ≤ Cardinal.mk X) → (4 ≤ Cardinal.mk (TopologyByExample.ClosedExtension X))) :=
    TopologyByExample.SmallCardinalities.extension (X := X)
-- closed-extension-sober: A closed extension is sober iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.SoberSpace X) :=
    TopologyByExample.ClosedExtension.soberSpace_iff
-- closed-extension-t-d: A closed extension is $T_D$ iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.TDSpace X) :=
    TopologyByExample.ClosedExtension.tdSpace_iff
-- closed-extension-weight-at-most-c: Weight at most the continuum and closed extensions
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.WeightAtMostContinuum X) :=
    TopologyByExample.ClosedExtension.weight_iff
-- closed-extension-well-filtered: A closed extension is well-filtered iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.WellFilteredSpace X) :=
    TopologyByExample.ClosedExtension.wellFilteredSpace_iff
-- closed-monotone-map-connected-preimages: Connected preimages under closed maps
noncomputable example := @TopologyByExample.isPreconnected_preimage_of_connectedFibers
assert_standard_axioms TopologyByExample.isPreconnected_preimage_of_connectedFibers
-- closed-subspace-dieudonne-complete: Closed subspaces of Dieudonné complete spaces are Dieudonné complete
noncomputable example := @TopologyByExample.DieudonneCompleteSpace.of_closedEmbedding
assert_standard_axioms TopologyByExample.DieudonneCompleteSpace.of_closedEmbedding
-- closed-subspace-van-douwen-d-space: Closed subspaces of D-spaces are D-spaces
noncomputable example := @TopologyByExample.VanDouwenDSpace.of_closedEmbedding
assert_standard_axioms TopologyByExample.VanDouwenDSpace.of_closedEmbedding
-- cocountable-copies-abelian-fundamental-group: Commutativity of fundamental groups of cocountable copies
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.CocountableCopies X)) → (TopologyByExample.AbelianFundamentalGroupSpace X)) ∧ ((TopologyByExample.AbelianFundamentalGroupSpace X) → (TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.CocountableCopies X))) :=
    ⟨TopologyByExample.CocountableCopies.abelian_iff.mp, TopologyByExample.CocountableCopies.abelian_iff.mpr⟩
-- cocountable-copies-congruence: Homeomorphisms extend to cocountable copies
noncomputable example := @TopologyByExample.CocountableCopies.congr
assert_standard_axioms TopologyByExample.CocountableCopies.congr
-- cocountable-copies-finitely-generated-fundamental-group: Finite generation of fundamental groups of cocountable copies
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.FinitelyGeneratedFundamentalGroupSpace (TopologyByExample.CocountableCopies X)) → (TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X)) ∧ ((TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X) → (TopologyByExample.FinitelyGeneratedFundamentalGroupSpace (TopologyByExample.CocountableCopies X))) :=
    ⟨TopologyByExample.CocountableCopies.fgFundamental_iff.mp, TopologyByExample.CocountableCopies.fgFundamental_iff.mpr⟩
-- cofinite-implies-omega-rothberger: Cofinite spaces are ω-Rothberger
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] :
    TopologyByExample.CoverGames.Wins .omega .one .sequence X :=
    TopologyByExample.HasCofiniteTopology.omegaRothberger
-- cofinite-point-core-compact: A cofinite-point extension is core-compact iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoreCompactSpace (TopologyByExample.CofinitePoint X)) ↔ (TopologyByExample.CoreCompactSpace X) :=
    TopologyByExample.CofinitePoint.coreCompactSpace_iff
-- cofinite-point-countable-dimensional: Countable dimension of the cofinite-point extension
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableDimensionalSpace (TopologyByExample.CofinitePoint X)) ↔ (TopologyByExample.CountableDimensionalSpace X) :=
    TopologyByExample.CofinitePoint.countableDimensional_iff
-- cofinite-point-countable-pi-character: The cofinite-point extension has countable π-character iff the space does
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountablePiCharacter (TopologyByExample.CofinitePoint X)) ↔ (TopologyByExample.CountablePiCharacter X) :=
    TopologyByExample.CountablePiCharacter.cofinitePoint
-- cofinite-point-countable-tightness: Countable tightness of a cofinite-point extension
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountablyTightSpace (TopologyByExample.CofinitePoint X)) ↔ (TopologyByExample.CountablyTightSpace X) :=
    TopologyByExample.CofinitePoint.tight_iff
-- cofinite-point-finite-dimensional: Cofinite-point extensions preserve finite dimensionality
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteDimensionalSpace X] :
    TopologyByExample.FiniteDimensionalSpace (TopologyByExample.CofinitePoint X) :=
    TopologyByExample.CofinitePoint.finiteDimensional
-- cofinite-point-finite: A cofinite-point extension is finite iff the space is
example (X : Type u) [TopologicalSpace X] :
    (Finite (TopologyByExample.CofinitePoint X)) ↔ (Finite X) :=
    TopologyByExample.CofinitePoint.finite_iff
-- cofinite-point-locally-compact: A cofinite-point extension is locally compact iff the space is
example (X : Type u) [TopologicalSpace X] :
    (LocallyCompactSpace (TopologyByExample.CofinitePoint X)) ↔ (LocallyCompactSpace X) :=
    TopologyByExample.CofinitePoint.locallyCompactSpace_iff
-- cofinite-point-noetherian: The Noetherian property and cofinite-point extensions
example (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.NoetherianSpace (TopologyByExample.CofinitePoint X)) ↔ (TopologicalSpace.NoetherianSpace X) :=
    TopologyByExample.CofinitePoint.noetherian_transfer
-- cofinite-point-open-extension-nonopen-path-component: A nonopen path component after two successive extensions
noncomputable example := @TopologyByExample.EulerComponents.not_open_paths
assert_standard_axioms TopologyByExample.EulerComponents.not_open_paths
-- cofinite-point-t1: A cofinite-point extension is T₁ iff the space is
example (X : Type u) [TopologicalSpace X] :
    (T1Space (TopologyByExample.CofinitePoint X)) ↔ (T1Space X) :=
    TopologyByExample.CofinitePoint.t1Space_iff
-- cofinite-point-unique-sequential-limits: Unique sequential limits in a cofinite-point extension
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.CofinitePoint X)) → (TopologyByExample.SequentiallyDiscreteSpace X)) ∧ ((TopologyByExample.SequentiallyDiscreteSpace X) → (TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.CofinitePoint X))) :=
    ⟨TopologyByExample.SinglePointUnique.cofinitePoint_iff.mp, TopologyByExample.SinglePointUnique.cofinitePoint_iff.mpr⟩
-- cofinite-refinement-anticompact: Anticompactness and cofinite refinement
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AnticompactSpace (TopologyByExample.CofiniteRefinement X)) ↔ (TopologyByExample.AnticompactSpace X) :=
    TopologyByExample.CofiniteRefinement.anticompactSpace_iff
-- cofinite-refinement-cardinality-c: Cofinite refinement and spaces with cardinality equal to $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk (TopologyByExample.CofiniteRefinement X) = Cardinal.continuum) ↔ (Cardinal.mk X = Cardinal.continuum) :=
    TopologyByExample.CofiniteRefinement.cardinalityC_iff
-- cofinite-refinement-coherent: Coherence of the cofinite refinement implies coherence of the space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.CoherentSpace (TopologyByExample.CofiniteRefinement X)) → (TopologyByExample.CoherentSpace X)) :=
    TopologyByExample.CofiniteRefinement.coherentSpace_of_refinement
-- cofinite-refinement-compact-open-basis: Compact open bases and cofinite refinement
example (X : Type u) [TopologicalSpace X] :
    (PrespectralSpace (TopologyByExample.CofiniteRefinement X)) ↔ (PrespectralSpace X) :=
    TopologyByExample.CofiniteRefinement.prespectralSpace_iff
-- cofinite-refinement-countable-homeomorphism-group: Countability of the homeomorphism group of a cofinite refinement
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CofiniteRefinement X)) → (TopologyByExample.CountableHomeomorphismGroup X)) :=
    TopologyByExample.CofiniteRefinement.reflectCountableHomeomorphismGroup
-- cofinite-refinement-countably-compact: Countable compactness and cofinite refinement
example (X : Type u) [TopologicalSpace X] :
    (CountablyCompactSpace (TopologyByExample.CofiniteRefinement X)) ↔ (CountablyCompactSpace X) :=
    TopologyByExample.CofiniteRefinement.countablyCompactSpace_iff
-- cofinite-refinement-finite-cantor-bendixson-rank: Cofinite refinement preserves finiteness of Cantor–Bendixson rank
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.FiniteCantorBendixsonRankSpace X) → (TopologyByExample.FiniteCantorBendixsonRankSpace (TopologyByExample.CofiniteRefinement X))) :=
    TopologyByExample.CofiniteRefinement.finiteRank
-- cofinite-refinement-finite-homeomorphism-group: Finiteness of the homeomorphism group of a cofinite refinement
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CofiniteRefinement X)) → (TopologyByExample.FiniteHomeomorphismGroup X)) :=
    TopologyByExample.CofiniteRefinement.reflectFiniteHomeomorphismGroup
-- cofinite-refinement-has-countable-dispersion-set: Cofinite refinement preserves countable dispersion sets
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasCountableDispersionSet X) → (TopologyByExample.HasCountableDispersionSet (TopologyByExample.CofiniteRefinement X))) :=
    TopologyByExample.CofiniteRefinement.countableDispersion
-- cofinite-refinement-homogeneous: Cofinite refinement preserves homogeneity
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace (TopologyByExample.CofiniteRefinement X) :=
    TopologyByExample.CofiniteRefinement.homogeneousSpace
-- cofinite-refinement-lindelof: Lindelöf subsets and cofinite refinement
example (X : Type u) [TopologicalSpace X] :
    (LindelofSpace (TopologyByExample.CofiniteRefinement X)) ↔ (LindelofSpace X) :=
    TopologyByExample.CofiniteRefinement.lindelofSpace_iff
-- cofinite-refinement-pseudocompact: Pseudocompactness of the cofinite refinement implies pseudocompactness of the space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.PseudocompactSpace (TopologyByExample.CofiniteRefinement X)) → (TopologyByExample.PseudocompactSpace X)) :=
    TopologyByExample.CofiniteRefinement.reflectPseudocompact
-- cofinite-refinement-weakly-locally-compact: Weak local compactness and cofinite refinement
example (X : Type u) [TopologicalSpace X] :
    (WeaklyLocallyCompactSpace (TopologyByExample.CofiniteRefinement X)) ↔ (WeaklyLocallyCompactSpace X) :=
    TopologyByExample.CofiniteRefinement.weaklyLocallyCompactSpace_iff
-- collapse-baire: Collapsing a closed set with empty interior in a Baire space gives a Baire space
noncomputable example := @TopologyByExample.Collapse.baireSpace
assert_standard_axioms TopologyByExample.Collapse.baireSpace
-- collapse-closed-metrizable: Collapsing a closed subset of a metrizable space gives a T₁, perfectly normal, paracompact space
noncomputable example := @TopologyByExample.Collapse.metrizable_collapse
assert_standard_axioms TopologyByExample.Collapse.metrizable_collapse
-- collectionwise-hausdorff-countable-chain-condition-implies-countable-extent: Collectionwise Hausdorff spaces with the countable chain condition have countable extent
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CollectionwiseHausdorffSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.countableExtent_of_collectionwiseHausdorff h2
-- collectionwise-normal-implies-normal: Collectionwise normal spaces are normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CollectionwiseNormalSpace X] :
    NormalSpace X :=
    inferInstance
-- compact-coherent-compact-open-basis-implies-connected-quasicomponents: Connected quasicomponents from compact open neighbourhoods
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.CoherentSpace X] [PrespectralSpace X] :
    TopologyByExample.ConnectedQuasicomponents X :=
    TopologyByExample.ConnectedQuasicomponents.of_coherent
-- compact-cw-complex-aspherical-implies-torsion-free-fundamental-group: Compact, CW-complex, Aspherical implies Torsion-free fundamental group
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.CWComplexSpace X] [TopologyByExample.AsphericalSpace X] :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X :=
    TopologyByExample.AsphericalCW.torsionFree
-- compact-embeddable-in-real-line-cdh-implies-zero-dim: Compact countable dense homogeneous subspaces of the real line are zero-dimensional
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.PolishSpaces.compact_embeddableInRealLine_cdh_zeroDimensional
-- compact-embeddable-in-real-line-implies-linearly-orderable: Compact subspaces of the real line are linearly orderable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.PolishSpaces.compact_embeddableInRealLine_linearlyOrderable
-- compact-homogeneous-hfpp-implies-connected: Compact homogeneous spaces with the homeomorphism fixed-point property are connected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.HomeomorphismFixedPointProperty X] [TopologyByExample.HomogeneousSpace X] :
    PreconnectedSpace X :=
    TopologyByExample.HomeoGroups.preconnectedSpace_of_compact_homogeneous_homeomorphismFixedPointProperty
-- compact-implies-omega-bounded: Compact spaces are ω-bounded
example (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ∀ s : Set X, s.Countable → IsCompact (closure s) :=
    fun _ _ ↦ isClosed_closure.isCompact
-- compact-kc-space-implies-closed-retracts: Compact KC spaces have closed retracts
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.ClosedRetracts X :=
    TopologyByExample.compact_kc_closedRetracts
-- compact-kc-square-implies-t2: A compact space with a KC square is Hausdorff
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.KCSquare X] :
    T2Space X :=
    TopologyByExample.t2Space_of_compactSpace_of_kcSquare
-- compact-kc-toronto-implies-finite: Compact KC Toronto spaces are finite
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.KCSpace X] [TopologyByExample.TorontoSpace X] :
    Finite X :=
    TopologyByExample.TorontoSpace.finite_of_compact_kc
-- compact-metric-no-separated-sequence: Compact metric sets contain no infinite uniformly separated sequence
noncomputable example := @TopologyByExample.CompleteErdos.no_compact_separated_sequence
assert_standard_axioms TopologyByExample.CompleteErdos.no_compact_separated_sequence
-- compact-metrizable-abelian-dense-orbits: Dense orbits of an abelian homeomorphism group on a compact metrizable space
noncomputable example := @TopologyByExample.HomeoGroups.homogeneous_of_dense_orbits
assert_standard_axioms TopologyByExample.HomeoGroups.homogeneous_of_dense_orbits
-- compact-metrizable-abelian-torsion-finitely-many-orbits-implies-finite: Compact metrizable spaces with finitely many orbits and abelian torsion homeomorphism group are finite
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologicalSpace.MetrizableSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] [TopologyByExample.TorsionHomeomorphismGroup X] [TopologyByExample.FinitelyManyOrbitsSpace X] :
    Finite X :=
    TopologyByExample.HomeoGroups.finite_of_compact_metrizable_abelian_torsion_finiteOrbits
-- compact-metrizable-implies-dyadic: Compact metrizable spaces are dyadic
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.DyadicSpace X :=
    TopologyByExample.CompactHausdorff.compact_metrizable_dyadic
-- compact-metrizable-slh-torsion-implies-finite: Compact metrizable strongly locally homogeneous spaces with a torsion homeomorphism group are finite
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologicalSpace.MetrizableSpace X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] [TopologyByExample.TorsionHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.finite_of_compact_metrizable_slh_torsion
-- compact-monotone-images-indecomposable: Compact monotone images of indecomposable spaces
noncomputable example := @TopologyByExample.IndecomposableSpace.of_surjective_monotone
assert_standard_axioms TopologyByExample.IndecomposableSpace.of_surjective_monotone
-- compact-normal-biconnected-implies-strongly-connected: Compact normal biconnected spaces are strongly connected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [NormalSpace X] [TopologyByExample.BiconnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_compactSpace_of_normalSpace_of_biconnectedSpace
-- compact-scattered-implies-sequentially-compact: Compact scattered spaces are sequentially compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.ScatteredSpace X] :
    SeqCompactSpace X :=
    TopologyByExample.OpenProblemTheorems.seqCompactSpace_of_compact_scattered
-- compact-set-plus-isolated-points-paracompact: A compact set together with isolated points gives a paracompact space
noncomputable example := @TopologyByExample.paracompactSpace_of_compact_and_isolated
assert_standard_axioms TopologyByExample.paracompactSpace_of_compact_and_isolated
-- compact-support-singular-homology: Compact support for singular homology classes
noncomputable example := @TopologyByExample.compact_support_singularHomology
assert_standard_axioms TopologyByExample.compact_support_singularHomology
-- compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c: Compact Hausdorff Fréchet–Urysohn ccc spaces have cardinality at most continuum
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [FrechetUrysohnSpace X] (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.compact_t2_frechetUrysohn_ccc_cardAtMostContinuum h4
-- compact-t2-implies-connected-quasicomponents: Compact Hausdorff spaces have connected quasicomponents
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    TopologyByExample.ConnectedQuasicomponents X :=
    TopologyByExample.ConnectedQuasicomponents.of_compact
-- compact-t2-radial-ccc-implies-cardinality-at-most-c: Compact Hausdorff radial ccc spaces have cardinality at most continuum
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.RadialSpace X] (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.compact_t2_radial_ccc_cardAtMostContinuum h4
-- compact-t2-zero-set-f-space-not-finite-implies-not-cardinality-less-than-2-to-c: Ultrafilters give a lower bound on cardinality
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.ZeroSetFSpace X] (h4 : ¬(Finite X)) :
    ¬(Cardinal.mk X < 2 ^ Cardinal.continuum) :=
    TopologyByExample.ZeroSetFSpace.large h4
-- compact-t2-zero-set-f-space-not-finite-implies-not-hereditarily-realcompact: Novák’s obstruction to hereditary realcompactness
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.ZeroSetFSpace X] (h4 : ¬(Finite X)) :
    ¬(TopologyByExample.HereditarilyRealcompactSpace X) :=
    TopologyByExample.ZeroSetFSpace.not_hereditarilyRealcompact h4
-- compact-t2-zero-set-f-space-not-finite-implies-not-homogeneous: Weak P-points obstruct homogeneity
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.ZeroSetFSpace X] (h4 : ¬(Finite X)) :
    ¬(TopologyByExample.HomogeneousSpace X) :=
    TopologyByExample.ZeroSetFSpace.not_homogeneous h4
-- compact-ultraconnected-implies-has-focal-point: Every nonempty compact ultraconnected space has a focal point
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.UltraconnectedSpace X] [Nonempty X] :
    TopologyByExample.HasFocalPoint X :=
    TopologyByExample.HasFocalPoint.of_compact
-- compact-zero-dim-2nd-t1-no-iso-nonempty-implies-group: Nonempty compact crowded zero-dimensional second-countable T1 spaces admit a group structure
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) [Nonempty X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.PolishSpaces.compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_admitsTopologicalGroupStructure h5
-- complementary-enumeration-escape: Two complementary enumerations escaping a bound
noncomputable example := @TopologyByExample.ScaleSets.exists_complement_escape
assert_standard_axioms TopologyByExample.ScaleSets.exists_complement_escape
-- complete-lattice-scott-compact-coherent-well-filtered: Scott spaces of complete lattices are compact, coherent and well-filtered
noncomputable example := @TopologyByExample.ScottCompleteLattice.compact_coherent_wellFiltered
assert_standard_axioms TopologyByExample.ScottCompleteLattice.compact_coherent_wellFiltered
-- complete-linearly-orderable-countable-sets-closed-implies-has-isolated-point: A space that is completely linearly orderable and has all countable subsets closed has an isolated point
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder) [TopologyByExample.CountableSetsClosed X] :
    TopologyByExample.HasIsolatedPoint X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T224 _ _ h1 inferInstance hn)
-- complete-linearly-orderable-implies-not-locally-one-euclidean: A complete linear order cannot be locally 1-Euclidean
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder) :
    ¬(TopologyByExample.LocalModels.Charts X ℝ) :=
    TopologyByExample.completeLinearOrder_not_line h1
-- complete-linearly-orderable-sigma-locally-finite-network-implies-has-countable-dispersion-set: A space that is completely linearly orderable and has a σ-locally finite network has a countable dispersion set
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder) [TopologyByExample.SigmaLocallyFiniteNetwork X] :
    TopologyByExample.HasCountableDispersionSet X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T124 _ _ h1 hn inferInstance)
-- complete-linearly-orderable-ultraparacompact-implies-compact-open-basis: A space that is completely linearly orderable and ultraparacompact has a basis of compact open sets
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder) [TopologyByExample.UltraparacompactSpace X] :
    PrespectralSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T634 _ _ hn h1 inferInstance)
-- completely-metrizable-density-at-most-c-implies-not-cardinality-2-to-c: A space that is completely metrizable and has density at most continuum does not have cardinality equal to $2^{\mathfrak c}$
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] (h2 : TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T051 _ _ hn inferInstance h2)
-- completely-metrizable-subspace-g-delta: A completely metrizable subspace of a metrizable space is a $G_\delta$ set
noncomputable example := @TopologyByExample.isGδ_range_of_isEmbedding
assert_standard_axioms TopologyByExample.isGδ_range_of_isEmbedding
-- completely-normal-finitely-many-open-sets-implies-ultranormal: A space that is completely normal and has finitely many open sets is ultranormal
example (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] (h2 : Finite (TopologicalSpace.Opens X)) :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T098 _ _ inferInstance h2 hn)
-- completely-normal-hereditarily-paracompact-implies-hereditarily-collectionwise-normal: Completely normal hereditarily paracompact spaces are hereditarily collectionwise normal
example (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] [TopologyByExample.HereditarilyParacompactSpace X] :
    TopologyByExample.HereditarilyCollectionwiseNormalSpace X :=
    TopologyByExample.hereditaryCollectionwise_of_completelyNormal_hereditaryParacompact
-- completely-regular-implies-regular: Completely regular spaces are regular
example (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
    inferInstance
-- completely-regular-k-omega-1-space-implies-countably-metacompact: A space that is completely regular and a $k_{\omega,1}$-space is countably metacompact
example (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    TopologyByExample.CountablyMetacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T116 _ _ inferInstance hn h2)
-- completely-regular-pseudocompact-implies-baire: Completely regular, Pseudocompact implies Baire
example (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [TopologyByExample.PseudocompactSpace X] :
    BaireSpace X :=
    TopologyByExample.PseudocompactSpace.baireSpace_of_completelyRegular
-- completely-regular-t0-lindelof-implies-realcompact: Tychonoff Lindelöf spaces are realcompact
example (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [T0Space X] [LindelofSpace X] :
    TopologyByExample.RealcompactSpace X :=
    TopologyByExample.realcompactSpace_of_lindelofSpace
-- composants-dense: Composants of continua are dense
noncomputable example := @TopologyByExample.dense_composant
assert_standard_axioms TopologyByExample.dense_composant
-- conditions-imply-polish: A space that is separable and completely metrizable is Polish
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.PropertyCombinations.Polish.intro
-- conditions-imply-stone-space: A space that is compact, Hausdorff, and totally disconnected is a Stone space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TotallyDisconnectedSpace X] :
    CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X :=
    TopologyByExample.PropertyCombinations.StoneSpace.intro
-- conditions-imply-tychonoff: A space that is completely regular and Hausdorff is Tychonoff
example (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [T2Space X] :
    CompletelyRegularSpace X ∧ T2Space X :=
    TopologyByExample.PropertyCombinations.Tychonoff.intro
-- connected-complete-linearly-orderable-implies-fixed-point-property: Connected completely linearly orderable spaces have the fixed-point property
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] (h2 : ∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder) :
    TopologyByExample.FixedPointProperty X :=
    TopologyByExample.fixedPointProperty_of_connected_completeLinearlyOrderable h2
-- connected-countable-implies-strongly-connected: Countable connected spaces are strongly connected
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [Countable X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_preconnectedSpace_of_countable
-- connected-discrete-isolated-implies-group: Connected discrete spaces with an isolated point admit a topological group structure
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [DiscreteTopology X] [TopologyByExample.HasIsolatedPoint X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.PolishSpaces.connected_discrete_isolated_group
-- connected-door-implies-biconnected: Connected door spaces are biconnected
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologyByExample.DoorSpace X] :
    TopologyByExample.BiconnectedSpace X :=
    TopologyByExample.biconnected_of_connected_door
-- connected-embeddable-in-real-line-implies-locally-connected: Connected subspaces of the real line are locally connected
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    LocallyConnectedSpace X :=
    TopologyByExample.PolishSpaces.connected_embeddableInRealLine_locallyConnected
-- connected-implies-open-components: Connected spaces have open components
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] :
    TopologyByExample.LocalHomotopy.OpenComponents (X) :=
    TopologyByExample.LocalHomotopy.components_of_connected
-- connected-locally-path-connected-implies-path-connected: Connected, locally path connected spaces are path connected
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [LocallyPathConnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    TopologyByExample.pathPreconnectedSpace_of_locallyPathConnectedSpace
-- connected-nonempty-embeddable-in-real-line-implies-contractible: Nonempty connected subspaces of the real line are contractible
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologyByExample.EmbeddableInRealLine X] [Nonempty X] :
    ContractibleSpace X :=
    TopologyByExample.PolishSpaces.connected_nonempty_embeddableInRealLine_contractible
-- connected-omega-rothberger-implies-pseudocompact: A space that is connected and ω-Rothberger is pseudocompact
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.PseudocompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T550 _ _ inferInstance h2 hn)
-- connected-strongly-zero-dimensional-implies-strongly-connected: Strong connectedness from clopen separation
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologyByExample.StronglyZeroDimensionalSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnected_of_strong_zero
-- connected-totally-disconnected-implies-discrete: Connected, totally disconnected spaces are discrete
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TotallyDisconnectedSpace X] :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_preconnectedSpace
-- connected-ultranormal-implies-ultraconnected: Ultraconnectedness from ultranormality
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologyByExample.UltranormalSpace X] :
    TopologyByExample.UltraconnectedSpace X :=
    TopologyByExample.ultraconnected_of_ultranormal
-- contains-beta-nat-implies-not-countable-spread: A copy of $\beta\mathbb N$ precludes countable spread
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.CountableSpread X) :=
    TopologyByExample.ContainsBetaNat.not_spread
-- contains-beta-nat-implies-not-door: Door spaces omit $\beta\mathbb N$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.DoorSpace X) :=
    TopologyByExample.ContainsBetaNat.not_door
-- contains-beta-nat-implies-not-gdelta-points: An embedded $\beta\mathbb N$ has a point that is not a $G_\delta$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(∀ x : X, IsGδ ({x} : Set X)) :=
    TopologyByExample.ContainsBetaNat.not_points
-- contains-beta-nat-implies-not-gdelta-space: $G_\delta$ spaces omit $\beta\mathbb N$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.GDeltaSpace X) :=
    TopologyByExample.ContainsBetaNat.not_gdelta
-- contains-beta-nat-implies-not-locally-countable: Locally countable spaces omit $\beta\mathbb N$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.LocallyCountableSpace X) :=
    TopologyByExample.ContainsBetaNat.not_locallyCountable
-- contains-beta-nat-implies-not-p-space: No P-space contains a copy of βℕ
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.PSpace X) :=
    TopologyByExample.containsBetaNat_not_pSpace
-- contains-beta-nat-implies-not-radial: No radial space contains a copy of βℕ
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.RadialSpace X) :=
    TopologyByExample.containsBetaNat_not_radialSpace
-- contains-beta-nat-implies-not-sigma-locally-finite-network: A $\sigma$-locally finite network excludes $\beta\mathbb N$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.SigmaLocallyFiniteNetwork X) :=
    TopologyByExample.ContainsBetaNat.not_network
-- contains-beta-nat-implies-not-submetrizable: Spaces containing $\beta\mathbb{N}$ are not submetrizable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.SubmetrizableSpace X) :=
    TopologyByExample.SizeTwoGapResolutions.not_submetrizableSpace_of_containsBetaNat
-- contains-beta-nat-t2-implies-not-sequentially-compact: Hausdorff spaces containing a copy of $\beta\mathbb{N}$ are not sequentially compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] [T2Space X] :
    ¬(SeqCompactSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_t2_not_seqCompact
-- continuous-image-separable: Continuous images of separable spaces are separable
noncomputable example := @DenseRange.separableSpace
assert_standard_axioms DenseRange.separableSpace
-- continuous-injection-of-reals-obstructs-biconnectedness: A continuous injection of the real line obstructs biconnectedness
noncomputable example := @TopologyByExample.not_biconnected_of_continuous_injective_real
assert_standard_axioms TopologyByExample.not_biconnected_of_continuous_injective_real
-- continuous-map-second-countable-separable: Countability of spaces of continuous maps
noncomputable example := @TopologyByExample.continuousMap_secondCountable_separable
assert_standard_axioms TopologyByExample.continuousMap_secondCountable_separable
-- continuum-aleph-two-implies-not-ch: If $\mathfrak c=\aleph_2$, then CH fails.
noncomputable example := @TopologyByExample.CardinalArithmeticCases.aleph_two_implies_not_ch
assert_standard_axioms TopologyByExample.CardinalArithmeticCases.aleph_two_implies_not_ch
-- continuum-space-implies-t2: Every space that is a continuum is Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.ContinuumSpace.toT2 h1
-- contractible-implies-acyclic: Contractible spaces are acyclic
example (X : Type u) [TopologicalSpace X] [ContractibleSpace X] :
    TopologyByExample.AcyclicSpace X :=
    TopologyByExample.CWComplexes.contractible_acyclic
-- core-compact-hereditarily-paracompact-implies-locally-compact: Core-compact hereditarily paracompact spaces are locally compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CoreCompactSpace X] [TopologyByExample.HereditarilyParacompactSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.SatQ.locallyCompact_of_hereditarilyParacompact
-- core-compact-paracompact-implies-locally-relatively-compact: Core-compact paracompact spaces are locally relatively compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CoreCompactSpace X] [ParacompactSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    TopologyByExample.SatQ.locallyRelativelyCompact_of_paracompact
-- core-compact-shrinking-implies-locally-relatively-compact: Core-compact shrinking spaces are locally relatively compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CoreCompactSpace X] [TopologyByExample.ShrinkingSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    TopologyByExample.SatQ.locallyRelativelyCompact_of_shrinking
-- corson-compact-implies-embeds-in-w-group: Corson compact spaces embed in topological $W$-groups
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    TopologyByExample.EmbedsInWGroup X :=
    TopologyByExample.PointGames.corson_group
-- corson-compact-weight-at-most-c-implies-cardinality-at-most-c: Corson compacta of weight at most continuum have cardinality at most continuum
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] [TopologyByExample.WeightAtMostContinuum X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.corsonCompact_weightAtMostContinuum_cardAtMostContinuum
-- cosmic-implies-regular-hausdorff: Cosmic spaces are regular Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) :
    RegularSpace X ∧ T2Space X :=
    TopologyByExample.Networks.Cosmic.regularHausdorff h1
-- cosmic-k3-space-implies-sequential: A space that is cosmic and a $k_3$-space is sequential
example (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) [TopologyByExample.CompactTests.KThree X] :
    SequentialSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T075 _ _ h1 inferInstance hn)
-- cosmic-limit-point-compact-implies-embeds-in-w-group: A space that is cosmic and limit point compact embeds in a topological $W$-group
example (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) (h2 : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :
    TopologyByExample.EmbedsInWGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T170 _ _ h1 hn h2)
-- countable-baire-t1-abelian-homeo-implies-finite: Countable Baire T₁ spaces with an abelian homeomorphism group are finite
example (X : Type u) [TopologicalSpace X] [Countable X] [BaireSpace X] [T1Space X] [TopologyByExample.AbelianHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.countable_baire_t1_abelian_finite
-- countable-baire-t1-finite-homeo-implies-finite: Countable Baire T₁ spaces with a finite homeomorphism group are finite
example (X : Type u) [TopologicalSpace X] [Countable X] [BaireSpace X] [T1Space X] [TopologyByExample.FiniteHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.countable_baire_t1_finiteHomeo_finite
-- countable-chain-condition-discrete-implies-countable: Discrete spaces satisfying the countable chain condition are countable
example (X : Type u) [TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [DiscreteTopology X] :
    Countable X :=
    TopologyByExample.countable_of_ccc_of_discreteTopology h1
-- countable-chain-condition-submetrizable-implies-cardinality-at-most-c: Submetrizable spaces with the countable chain condition have cardinality at most the continuum
example (X : Type u) [TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [TopologyByExample.SubmetrizableSpace X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.cardinal_le_continuum_of_ccc_submetrizable h1
-- countable-closed-refinement-discrete-remainder: A countable closed refinement with a closed discrete remainder
noncomputable example := @TopologyByExample.pointFinite_refinement_of_countable_closed_refinement_discrete_remainder
assert_standard_axioms TopologyByExample.pointFinite_refinement_of_countable_closed_refinement_discrete_remainder
-- countable-completely-regular-implies-zero-dimensional: Countable completely regular spaces are zero-dimensional
example (X : Type u) [TopologicalSpace X] [Countable X] [CompletelyRegularSpace X] :
    ZeroDimensionalSpace X :=
    inferInstance
-- countable-dense-intervals-path-connected: A conditionally complete linearly ordered space whose closed intervals have countable order-dense subsets is path connected
noncomputable example := @TopologyByExample.pathPreconnectedSpace_of_countable_dense
assert_standard_axioms TopologyByExample.pathPreconnectedSpace_of_countable_dense
-- countable-discrete-implies-topological-manifold: Countable discrete spaces are topological manifolds
example (X : Type u) [TopologicalSpace X] [Countable X] [DiscreteTopology X] :
    TopologyByExample.LocalModels.Manifold false X :=
    TopologyByExample.LocalModels.discrete_manifold
-- countable-endomorphisms-alexandrov-implies-finite: Alexandrov spaces with countably many self-maps
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] [AlexandrovDiscrete X] :
    Finite X :=
    TopologyByExample.CountableEndomorphisms.alexandrov
-- countable-endomorphisms-implies-metacompact: A space with countably many continuous self-maps is metacompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] :
    TopologyByExample.MetacompactSpace X :=
    TopologyByExample.CountableEndomorphisms.metacompact
-- countable-endomorphisms-k-omega-3-space-implies-hereditarily-collectionwise-normal: A space that has countably many continuous self-maps and is a $k_{\omega,3}$-space is hereditarily collectionwise normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.HereditarilyCollectionwiseNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T251 _ _ inferInstance hn h2)
-- countable-endomorphisms-locally-euclidean-implies-finite: A space that has countably many continuous self-maps and is locally Euclidean is finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] (h2 : TopologyByExample.LocalModels.Variable false X) :
    Finite X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T392 _ _ inferInstance hn h2)
-- countable-endomorphisms-topological-manifold-implies-compact: A space that has countably many continuous self-maps and is a topological manifold is compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] (h2 : TopologyByExample.LocalModels.Manifold false X) :
    CompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T714 _ _ hn inferInstance h2)
-- countable-first-countable-implies-second-countable: Countable first countable spaces are second countable
example (X : Type u) [TopologicalSpace X] [Countable X] [FirstCountableTopology X] :
    SecondCountableTopology X :=
    inferInstance
-- countable-first-countable-scott-implies-locally-compact: Countable first-countable Scott spaces are locally compact
example (X : Type u) [TopologicalSpace X] [Countable X] [FirstCountableTopology X] [TopologyByExample.ScottTopologySpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.CountableScott.locallyCompactSpace_of_firstCountable
-- countable-first-countable-t1-implies-developable: Countable first-countable $T_1$ spaces are developable
example (X : Type u) [TopologicalSpace X] [Countable X] [FirstCountableTopology X] [T1Space X] :
    TopologyByExample.Develop.Developable X :=
    TopologyByExample.Develop.countable
-- countable-homeo-alexandrov-r0-implies-finite: Alexandrov R₀ spaces with countable homeomorphism group are finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableHomeomorphismGroup X] [AlexandrovDiscrete X] [R0Space X] :
    Finite X :=
    TopologyByExample.HomeoGroups.finite_of_countableHomeo_alexandrov_r0
-- countable-implies-cardinality-less-than-c: Every countable space has cardinality less than the continuum
example (X : Type u) [TopologicalSpace X] [Countable X] :
    Cardinal.mk X < Cardinal.continuum :=
    TopologyByExample.countable_cardinalityLessThanContinuum
-- countable-implies-countable-dimensional: Countable spaces are countable-dimensional
example (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.CountableDimensionalSpace X :=
    TopologyByExample.countableDimensionalSpace_of_countable
-- countable-implies-hereditarily-lindelof: Countable spaces are hereditarily Lindelöf
example (X : Type u) [TopologicalSpace X] [Countable X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_countable
-- countable-implies-hereditarily-separable: Countable spaces are hereditarily separable
example (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.CompactHausdorff.countable_hereditarilySeparable
-- countable-implies-omega-rothberger: A space that is countable is ω-Rothberger
example (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.CoverGames.Wins .omega .one .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k3_1 _ _ inferInstance hn)
-- countable-implies-weight-at-most-c: Countable spaces have weight at most $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.WeightAtMostContinuum X :=
    TopologyByExample.countable_weightAtMostContinuum
-- countable-k-network-implies-countable-network: A countable $k$-network is a countable network
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableKNetwork X] :
    TopologyByExample.CountableNetwork X :=
    TopologyByExample.CountableKNetwork.network
-- countable-locally-compact-t2-implies-zero-dimensional: Countable locally compact Hausdorff spaces are zero-dimensional
example (X : Type u) [TopologicalSpace X] [Countable X] [LocallyCompactSpace X] [T2Space X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensionalSpace_of_countable_of_locallyCompact_of_t2
-- countable-network-implies-omega-lindelof: A space with a countable network is $\omega$-Lindelöf
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableNetwork X] :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    TopologyByExample.NetworkPairs.omegaLindelof
-- countable-network-implies-weight-at-most-c: A countable network bounds the weight by $\mathfrak c$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableNetwork X] :
    TopologyByExample.WeightAtMostContinuum X :=
    TopologyByExample.CountableNetwork.weightAtMostContinuum
-- countable-network-t0-implies-cardinality-at-most-c: A space that has a countable network and is T₀ has cardinality at most $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableNetwork X] [T0Space X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.c10_1 _ _ inferInstance inferInstance hn)
-- countable-network-totally-disconnected-implies-cardinality-at-most-c: A space that has a countable network and is totally disconnected has cardinality at most $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableNetwork X] [TotallyDisconnectedSpace X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T700 _ _ hn inferInstance inferInstance)
-- countable-open-euclidean-embeddings: Euclidean embeddings from countable open covers of bounded dimension
noncomputable example := @TopologyByExample.EuclideanEmbeddable.countable_cover
assert_standard_axioms TopologyByExample.EuclideanEmbeddable.countable_cover
-- countable-p-space-implies-alexandrov: Countable P-spaces are Alexandrov-discrete
example (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.PSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.PSpace.alexandrovDiscrete_of_countable
-- countable-pi-character-countable-sets-closed-implies-discrete: Countable π-character and closed countable sets imply discreteness
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountablePiCharacter X] [TopologyByExample.CountableSetsClosed X] :
    DiscreteTopology X :=
    TopologyByExample.CountablePiCharacter.discrete
-- countable-pi-character-well-based-t1-implies-first-countable: Well-based T₁ spaces of countable π-character are first countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountablePiCharacter X] [TopologyByExample.RadialMore.WellBased X] [T1Space X] :
    FirstCountableTopology X :=
    TopologyByExample.CountablePiCharacter.first_of_wellBased
-- countable-power-abelian-fundamental-group: A countable power has abelian fundamental group iff the factor does
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AbelianFundamentalGroupSpace (ℕ → X)) ↔ (TopologyByExample.AbelianFundamentalGroupSpace X) :=
    TopologyByExample.CWComplexes.piNat_abelianFundamentalGroup_iff
-- countable-power-admits-compatible-group: Countable powers preserve compatible topological group structures
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.AdmitsTopologicalGroupStructure X) → (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → X))) :=
    TopologyByExample.admitsTopologicalGroupStructure_power (ι := ℕ)
-- countable-power-arc-connected-locally-arc-connected: Countable powers of arc-connected locally arc-connected spaces are locally arc connected
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.InjectivelyPathConnectedSpace X) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace X) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace (ℕ → X))) :=
    fun h₁ h₂ ↦ @TopologyByExample.locallyInjectivelyPathConnectedSpace_pi ℕ (fun _ ↦ X) (fun _ ↦ inferInstance) (fun _ ↦ h₁) (fun _ ↦ h₂)
-- countable-power-arc-connected: Countable powers of arc connected spaces are arc connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] :
    TopologyByExample.InjectivelyPathConnectedSpace (ℕ → X) :=
    inferInstance
-- countable-power-aspherical: A countable power is aspherical iff the factor is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AsphericalSpace (ℕ → X)) ↔ (TopologyByExample.AsphericalSpace X) :=
    TopologyByExample.CWComplexes.piNat_aspherical_iff
-- countable-power-baire-reflection: The Baire property reflected by countable powers
example (X : Type u) [TopologicalSpace X] :
    ((BaireSpace (ℕ → X)) → (BaireSpace X)) :=
    fun _ ↦ TopologyByExample.Factors.Power.baire
-- countable-power-cardinality-at-most-2-to-c: A countable power has cardinality at most $2^{\mathfrak{c}}$ iff the original space does
example (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk (ℕ → X) ≤ 2 ^ Cardinal.continuum) ↔ (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.CoreCardinalityTransfers.cardinalityAtMostTwoToContinuum_power_iff
-- countable-power-cardinality-at-most-c-reflection: Bounds on cardinality for countable powers at $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] :
    ((Cardinal.mk (ℕ → X) ≤ Cardinal.continuum) → (Cardinal.mk X ≤ Cardinal.continuum)) :=
    TopologyByExample.Factors.Power.cardC
-- countable-power-cardinality-at-most-c: Countable powers preserve cardinality at most continuum
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ Cardinal.continuum) :
    Cardinal.mk (ℕ → X) ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.countablePower_cardinalityAtMostContinuum h1
-- countable-power-completely-metrizable: A countable power is completely metrizable iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → X)) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace X) :=
    TopologyByExample.isCompletelyMetrizableSpace_pi_nat_iff
-- countable-power-completely-normal: If a countable power is completely normal, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((CompletelyNormalSpace (ℕ → X)) → (CompletelyNormalSpace X)) :=
    fun _ ↦ TopologyByExample.completelyNormalSpace_of_completelyNormalSpace_pi_nat
-- countable-power-contains-beta-nat: Countable powers preserve containing a copy of βℕ
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    TopologyByExample.ContainsBetaNat (ℕ → X) :=
    TopologyByExample.CompactHausdorff.countablePower_containsBetaNat
-- countable-power-contractible-reflection: Contractibility reflected by countable powers
example (X : Type u) [TopologicalSpace X] :
    ((ContractibleSpace (ℕ → X)) → (ContractibleSpace X)) :=
    fun _ ↦ TopologyByExample.Factors.Power.contractible
-- countable-power-corson-compact: Countable powers preserve Corson compactness
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    TopologyByExample.CorsonCompactSpace (ℕ → X) :=
    TopologyByExample.CompactHausdorff.countablePower_corsonCompact
-- countable-power-countable-tightness: If a countable power has countable tightness, so does the space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.CountablyTightSpace (ℕ → X)) → (TopologyByExample.CountablyTightSpace X)) :=
    fun h ↦ @TopologyByExample.CorePowerTransfers.countablyTightSpace_of_pi_nat X _ h
-- countable-power-d-space: A countable power is a $d$-space iff its factor is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.DSpace (ℕ → X)) ↔ (TopologyByExample.DSpace X) :=
    TopologyByExample.dSpace_countablePower_iff
-- countable-power-diagonal-embedding: A space embeds in its countable power as the constant sequences
noncomputable example := @TopologyByExample.isEmbedding_const_pi_nat
assert_standard_axioms TopologyByExample.isEmbedding_const_pi_nat
-- countable-power-eberlein-compact: Countable powers preserve Eberlein compactness
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EberleinCompactSpace X] :
    TopologyByExample.EberleinCompactSpace (ℕ → X) :=
    TopologyByExample.CompactHausdorff.countablePower_eberleinCompact
-- countable-power-fully-normal: If a countable power is fully normal, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.FullyT4Space (ℕ → X) ∧ T1Space (ℕ → X)) → (TopologyByExample.FullyT4Space X ∧ T1Space X)) :=
    TopologyByExample.CorePowerTransfers.fullyNormal_of_pi_nat
-- countable-power-hfpp-reflects: The homeomorphism fixed-point property passes from a countable power to its factor
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HomeomorphismFixedPointProperty (ℕ → X)) → (TopologyByExample.HomeomorphismFixedPointProperty X)) :=
    TopologyByExample.power_hfpp_reflects (ι := ℕ)
-- countable-power-homogeneous: Countable power of a homogeneous space is homogeneous
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace (ℕ → X) :=
    TopologyByExample.PolishSpaces.piNat_homogeneous
-- countable-power-kc-square: A countable power has KC square iff the space does
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.KCSquare (ℕ → X)) ↔ (TopologyByExample.KCSquare X) :=
    TopologyByExample.CorePowerTransfers.kcSquare_pi_nat_iff
-- countable-power-limit-point-compact: If a countable power is limit-point compact, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((∀ s : Set (ℕ → X), s.Infinite → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s))) :=
    TopologyByExample.CorePowerTransfers.limitPointCompact_of_pi_nat
-- countable-power-locally-euclidean-group-slh: Strong local homogeneity of countable powers of locally Euclidean groups
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.AdmitsTopologicalGroupStructure X) → (TopologyByExample.PathPreconnectedSpace X) → (TopologyByExample.LocalModels.Variable false X) → (TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → X))) :=
    TopologyByExample.GroupPowerCharts.slh (ι := ℕ)
-- countable-power-locally-path-connected: A countable power is locally path connected iff the space is locally path connected and path connected
example (X : Type u) [TopologicalSpace X] :
    ((LocallyPathConnectedSpace (ℕ → X)) → (LocallyPathConnectedSpace X)) ∧ ((LocallyPathConnectedSpace (ℕ → X)) → (TopologyByExample.PathPreconnectedSpace X)) ∧ ((LocallyPathConnectedSpace X) → (TopologyByExample.PathPreconnectedSpace X) → (LocallyPathConnectedSpace (ℕ → X))) :=
    ⟨fun h ↦ (TopologyByExample.locallyPathConnectedSpace_pi_nat_iff.1 h).1, fun h ↦ (TopologyByExample.locallyPathConnectedSpace_pi_nat_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.locallyPathConnectedSpace_pi_nat_iff.2 ⟨h₁, h₂⟩⟩
-- countable-power-metrizable: A countable power is metrizable iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.MetrizableSpace (ℕ → X)) ↔ (TopologicalSpace.MetrizableSpace X) :=
    TopologyByExample.metrizableSpace_pi_nat_iff
-- countable-power-nontrivial-clauses: Countable powers of nontrivial spaces are crowded and not rigid
example (X : Type u) [TopologicalSpace X] [Nontrivial X] :
    ((TopologyByExample.HasIsolatedPoint (ℕ → X)) → False) ∧ ((TopologyByExample.RigidSpace (ℕ → X)) → False) :=
    ⟨TopologyByExample.PolishSpaces.piNat_not_hasIsolatedPoint, TopologyByExample.PolishSpaces.piNat_not_rigid⟩
-- countable-power-normal: If a countable power is normal, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((NormalSpace (ℕ → X)) → (NormalSpace X)) :=
    fun _ ↦ TopologyByExample.normalSpace_of_normalSpace_pi_nat
-- countable-power-nyikos-example: The countable power of a separable, first countable, countably compact, noncompact Hausdorff space is again one, and is not weakly locally compact
noncomputable example := @TopologyByExample.nyikos_pi_nat
assert_standard_axioms TopologyByExample.nyikos_pi_nat
-- countable-power-omega-bounded-reflection: ω-boundedness reflected by countable powers
example (X : Type u) [TopologicalSpace X] :
    ((∀ s : Set (ℕ → X), s.Countable → IsCompact (closure s)) → (∀ s : Set X, s.Countable → IsCompact (closure s))) :=
    TopologyByExample.Factors.Power.omegaBounded
-- countable-power-path-fg-simply-connected: Finite generation in the countable power of a path-connected space forces simple connectedness
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.PathPreconnectedSpace X) → (TopologyByExample.FinitelyGeneratedFundamentalGroupSpace (ℕ → X)) → (SimplyConnectedSpace X)) :=
    TopologyByExample.CWComplexes.piNat_fg_simplyConnected
-- countable-power-perfectly-normal: If a countable power is perfectly normal, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((PerfectlyNormalSpace (ℕ → X)) → (PerfectlyNormalSpace X)) :=
    fun _ ↦ TopologyByExample.perfectlyNormalSpace_of_perfectlyNormalSpace_pi_nat
-- countable-power-punctiform-reflection: Punctiform spaces reflected by countable powers
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.PunctiformSpace (ℕ → X)) → (TopologyByExample.PunctiformSpace X)) :=
    fun _ ↦ TopologyByExample.Factors.Power.punctiform
-- countable-power-rationally-acyclic-reflects: Countable powers reflect rational acyclicity
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.RationallyAcyclicSpace (ℕ → X)) → (TopologyByExample.RationallyAcyclicSpace X)) :=
    TopologyByExample.CWComplexes.piNat_rationallyAcyclic_reflect
-- countable-power-realcompact: Countable powers of realcompact spaces are realcompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] :
    TopologyByExample.RealcompactSpace (ℕ → X) :=
    inferInstance
-- countable-power-regular: A countable power is regular iff the space is
example (X : Type u) [TopologicalSpace X] :
    (RegularSpace (ℕ → X)) ↔ (RegularSpace X) :=
    TopologyByExample.regularSpace_pi_nat_iff
-- countable-power-semilocally-contractible: Semilocal contractibility of countable powers
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.LocalHomotopy.SemiContractible ((ℕ → X))) → (ContractibleSpace X)) ∧ ((ContractibleSpace X) → (TopologyByExample.LocalHomotopy.SemiContractible ((ℕ → X)))) :=
    ⟨fun h ↦ TopologyByExample.LocalHomotopy.semiContractible_power.mp h, fun h ↦ TopologyByExample.LocalHomotopy.semiContractible_power.mpr h⟩
-- countable-power-semilocally-simply-connected: Semilocally simply connected countable powers
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.LocalHomotopy.SemiSimple ((ℕ → X))) → (TopologyByExample.FiniteFundamentalGroupSpace X)) ∧ ((TopologyByExample.LocalHomotopy.SemiSimple ((ℕ → X))) → (TopologyByExample.TorsionFreeFundamentalGroupSpace X)) ∧ ((TopologyByExample.FiniteFundamentalGroupSpace X) → (TopologyByExample.TorsionFreeFundamentalGroupSpace X) → (TopologyByExample.LocalHomotopy.SemiSimple ((ℕ → X)))) :=
    ⟨fun h ↦ (TopologyByExample.LocalHomotopy.semiSimple_piNat_iff.mp h).1, fun h ↦ (TopologyByExample.LocalHomotopy.semiSimple_piNat_iff.mp h).2, fun h g ↦ TopologyByExample.LocalHomotopy.semiSimple_piNat_iff.mpr ⟨h, g⟩⟩
-- countable-power-semiregular-reflection: Semiregularity reflected by countable powers
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.SemiregularSpace (ℕ → X)) → (TopologyByExample.SemiregularSpace X)) :=
    fun _ ↦ TopologyByExample.Factors.Power.semiregular
-- countable-power-semiregular: A countable power is semiregular iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SemiregularSpace (ℕ → X)) ↔ (TopologyByExample.SemiregularSpace X) :=
    TopologyByExample.CorePowerTransfers.semiregularSpace_pi_nat_iff
-- countable-power-sequentially-compact: A countable power is sequentially compact iff the space is
example (X : Type u) [TopologicalSpace X] :
    (SeqCompactSpace (ℕ → X)) ↔ (SeqCompactSpace X) :=
    TopologyByExample.seqCompactSpace_pi_nat_iff
-- countable-power-sigma-locally-finite-base: A countable power has a σ-locally finite base iff the space does
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SigmaLocallyFiniteBase (ℕ → X)) ↔ (TopologyByExample.SigmaLocallyFiniteBase X) :=
    TopologyByExample.CorePowerTransfers.sigmaLocallyFiniteBase_pi_nat_iff
-- countable-power-ultraconnected: A countable power is ultraconnected iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltraconnectedSpace (ℕ → X)) ↔ (TopologyByExample.UltraconnectedSpace X) :=
    TopologyByExample.ultraconnectedSpace_pi_nat_iff
-- countable-power-weakly-locally-compact: A countable power is weakly locally compact iff the space is compact
example (X : Type u) [TopologicalSpace X] :
    ((WeaklyLocallyCompactSpace (ℕ → X)) → (CompactSpace X)) ∧ ((CompactSpace X) → (WeaklyLocallyCompactSpace (ℕ → X))) :=
    ⟨TopologyByExample.weaklyLocallyCompactSpace_pi_nat_iff.1, TopologyByExample.weaklyLocallyCompactSpace_pi_nat_iff.2⟩
-- countable-predicate-catalogues: Countably many representatives for finite families of predicates
noncomputable example := @TopologyByExample.Balogh.exists_rawCatalogue
assert_standard_axioms TopologyByExample.Balogh.exists_rawCatalogue
-- countable-product-sequentially-compact: Countable products of sequentially compact spaces are sequentially compact
noncomputable example := @TopologyByExample.seqCompactSpace_pi
assert_standard_axioms TopologyByExample.seqCompactSpace_pi
-- countable-r0-implies-subparacompact: Countable $R_0$ spaces are subparacompact
example (X : Type u) [TopologicalSpace X] [Countable X] [R0Space X] :
    TopologyByExample.SubparacompactSpace X :=
    TopologyByExample.Refinements.subpara_of_countable_r0
-- countable-sets-closed-countable-pi-character-implies-discrete: Spaces of countable π-character in which countable sets are closed are discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [TopologyByExample.CountablePiCharacter X] :
    DiscreteTopology X :=
    TopologyByExample.CountableSetsClosed.discreteTopology_of_countablePiCharacter
-- countable-sets-closed-implies-anticompact: Closedness of countable sets implies anticompactness
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.CountableSetsClosed.anticompact
-- countable-sets-closed-implies-sequentially-discrete: A space that has all countable subsets closed is sequentially discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.r6_1 _ _ inferInstance hn)
-- countable-sets-closed-locally-path-connected-implies-lc-one: A space that has all countable subsets closed and is locally path connected is $LC^1$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [LocallyPathConnectedSpace X] :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T424 _ _ inferInstance hn inferInstance)
-- countable-sets-closed-locally-path-connected-implies-locally-contractible: A space that has all countable subsets closed and is locally path connected is locally contractible
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [LocallyPathConnectedSpace X] :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T689 _ _ inferInstance hn inferInstance)
-- countable-sets-closed-not-discrete-implies-not-euler-characteristic-zero: A space that has all countable subsets closed and is not discrete does not have vanishing Euler characteristic
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] (h2 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.EulerCharacteristicZeroSpace X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T220 _ _ inferInstance h2 hn)
-- countable-sets-closed-rationally-acyclic-implies-strongly-connected: A space that has all countable subsets closed and is rationally acyclic is strongly connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [TopologyByExample.RationallyAcyclicSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T315 _ _ inferInstance inferInstance hn)
-- countable-sets-closed-sequentially-compact-implies-finite-homeomorphism-group: A space that has all countable subsets closed and is sequentially compact has a finite homeomorphism group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [SeqCompactSpace X] :
    TopologyByExample.FiniteHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T562 _ _ inferInstance hn inferInstance)
-- countable-sets-closed-unique-path-class-implies-not-closed-discrete-continuum: A space that has all countable subsets closed and has a unique path class for each pair of points has no closed discrete subset of cardinality $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] (h2 : IsEmpty X ∨ SimplyConnectedSpace X) :
    ¬(∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T519 _ _ hn inferInstance h2)
-- countable-sets-closed-weakly-contractible-implies-w-space: A space that has all countable subsets closed and is weakly contractible is a $W$-space
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.WSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T836 _ _ inferInstance hn h2)
-- countable-sober-locally-compact-coherent-implies-second-countable: Countable sober locally compact coherent spaces are second countable
example (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.SoberSpace X] [LocallyCompactSpace X] [TopologyByExample.CoherentSpace X] :
    SecondCountableTopology X :=
    TopologyByExample.countable_sober_locallyCompact_coherent_secondCountable
-- countable-spread-implies-countable-extent: Countable spread implies countable extent
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSpread X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.countableExtent_of_countableSpread
-- countable-spread-sigma-locally-finite-network-implies-hereditarily-separable: Spaces of countable spread with a $\sigma$-locally finite network are hereditarily separable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSpread X] [TopologyByExample.SigmaLocallyFiniteNetwork X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.SatG.countableSpread_sigmaLocallyFiniteNetwork_hereditarilySeparable
-- countable-t1-baire-coherent-compact-open-basis-implies-t2: Hausdorff separation in countable coherent Baire spaces with compact open bases
example (X : Type u) [TopologicalSpace X] [Countable X] [T1Space X] [BaireSpace X] [TopologyByExample.CoherentSpace X] [PrespectralSpace X] :
    T2Space X :=
    TopologyByExample.CountableCoherentCore.t2Space_of_baire
-- countable-t1-paths-constant: In a countable T₁ space only equal points are joined by a path
noncomputable example := @Joined.eq_of_countable
assert_standard_axioms Joined.eq_of_countable
-- countable-t2-toronto-implies-discrete: Countable Hausdorff Toronto spaces are discrete
example (X : Type u) [TopologicalSpace X] [Countable X] [T2Space X] [TopologyByExample.TorontoSpace X] :
    DiscreteTopology X :=
    TopologyByExample.TorontoSpace.discrete_of_countable
-- countable-tightness-p-space-implies-alexandrov: Countably tight P-spaces are Alexandrov
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountablyTightSpace X] [TopologyByExample.PSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.PSpace.alexandrovDiscrete_of_countablyTightSpace
-- countable-well-filtered-locally-compact-implies-compact-open-basis: Countable well-filtered locally compact spaces have a base of compact open sets
example (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.WellFilteredSpace X] [LocallyCompactSpace X] :
    PrespectralSpace X :=
    TopologyByExample.prespectralSpace_of_countable_of_wellFiltered_of_locallyCompact
-- countably-compact-fully-t4-implies-compact: Countably compact and fully T₄ implies compact
example (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.FullyT4Space X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_countablyCompactSpace_of_fullyT4Space
-- countably-compact-implies-limit-point-compact: Countably compact spaces are limit point compact
example (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.limitPointCompact_of_countablyCompactSpace
-- countably-compact-meta-lindelof-implies-compact: Countably compact meta-Lindelöf spaces are compact
example (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.MetaLindelofSpace X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_meta
-- countably-compact-omega-rothberger-implies-hemicompact: A space that is countably compact and ω-Rothberger is hemicompact
example (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.CompactTests.Hemicompact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T617 _ _ inferInstance hn h2)
-- countably-compact-t2-implies-collectionwise-hausdorff: Countably compact Hausdorff spaces are collectionwise Hausdorff
example (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [T2Space X] :
    TopologyByExample.CollectionwiseHausdorffSpace X :=
    TopologyByExample.collectionwiseHausdorff_of_countablyCompact
-- countably-metacompact-sigma-locally-finite-base-implies-metacompact: Countably metacompact, Has a σ-locally finite base implies Metacompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountablyMetacompactSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    TopologyByExample.MetacompactSpace X :=
    TopologyByExample.metacompactSpace_of_countablyMetacompactSpace_of_sigmaLocallyFiniteBase
-- countably-paracompact-closed-sequence-criterion: Ishikawa's closed-sequence criterion for countable paracompactness
noncomputable example := @TopologyByExample.countablyParacompactSpace_iff_exists_open_iInter_closure_eq_empty
assert_standard_axioms TopologyByExample.countablyParacompactSpace_iff_exists_open_iInter_closure_eq_empty
-- countably-paracompact-hyperconnected-implies-countably-compact: Countably paracompact hyperconnected spaces are countably compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountablyParacompactSpace X] [PreirreducibleSpace X] :
    CountablyCompactSpace X :=
    TopologyByExample.countablyCompactSpace_of_countablyParacompactSpace_of_preirreducibleSpace
-- cozero-exterior-closed-image: Images of exteriors of cozero sets under closed maps to P-spaces
noncomputable example := @TopologyByExample.CozeroComplementedSpace.closed_exterior
assert_standard_axioms TopologyByExample.CozeroComplementedSpace.closed_exterior
-- cut-point-space-implies-has-cut-point: Cut-point spaces have a cut point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CutPointSpace X] :
    TopologyByExample.HasCutPoint X :=
    TopologyByExample.CutPointSpace.hasCutPoint
-- cut-point-space-implies-t-d: Cut-point spaces are $T_D$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CutPointSpace X] :
    TopologyByExample.TDSpace X :=
    TopologyByExample.CutPointSpace.td
-- cut-point-space-totally-path-disconnected-implies-not-semilocally-contractible: A space that is a cut-point space and totally path disconnected is not semilocally contractible
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CutPointSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T383 _ _ inferInstance hn inferInstance)
-- cw-abelian-aspherical-not-contractible-implies-euler-zero: Vanishing Euler characteristic for noncontractible compact connected aspherical CW-complexes with abelian fundamental group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [PreconnectedSpace X] [TopologyByExample.AsphericalSpace X] [TopologyByExample.AbelianFundamentalGroupSpace X] (h6 : ¬(ContractibleSpace X)) :
    TopologyByExample.EulerCharacteristicZeroSpace X :=
    TopologyByExample.CWComplexes.cw_abelian_aspherical_eulerZero h6
-- cw-compact-connected-dim1-abelian-not-contractible-implies-euler-zero: Euler characteristic of a noncontractible finite connected graph with abelian fundamental group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [PreconnectedSpace X] [TopologyByExample.DimAtMostOneSpace X] [TopologyByExample.AbelianFundamentalGroupSpace X] (h6 : ¬(ContractibleSpace X)) :
    TopologyByExample.EulerCharacteristicZeroSpace X :=
    TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_abelian_eulerZero h6
-- cw-compact-connected-dim1-euler-zero-implies-abelian-pi1: Compact connected one-dimensional CW-complexes with vanishing Euler characteristic have abelian fundamental group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [CompactSpace X] [TopologyByExample.DimAtMostOneSpace X] [TopologyByExample.EulerCharacteristicZeroSpace X] :
    TopologyByExample.AbelianFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_eulerZero_abelianPi1
-- cw-compact-connected-dim1-implies-torsion-free-pi1: Compact connected one-dimensional CW-complexes have torsion-free fundamental group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [CompactSpace X] [TopologyByExample.DimAtMostOneSpace X] :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_torsionFreeFundamentalGroup
-- cw-compact-dim1-implies-finitely-many-orbits: Compact one-dimensional CW-complexes have finitely many orbits
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [TopologyByExample.DimAtMostOneSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    TopologyByExample.CWComplexes.cw_compact_dimAtMostOne_finitelyManyOrbits
-- cw-compact-implies-finitely-generated-pi1: Compact CW-complexes have finitely generated fundamental group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] :
    TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.cw_compact_finitelyGeneratedFundamentalGroup
-- cw-complex-closed-euclidean-layers: Closed sums of compact Euclidean subspaces covering a CW-complex
noncomputable example := @TopologyByExample.CWComplexes.closed_layer_cover
assert_standard_axioms TopologyByExample.CWComplexes.closed_layer_cover
-- cw-complex-compact-implies-metrizable: Compact CW-complexes are metrizable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.CWComplexes.cw_compact_metrizable
-- cw-complex-finite-dimensional-homogeneous-implies-locally-compact: Finite-dimensional homogeneous CW-complexes are locally compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [TopologyByExample.FiniteDimensionalSpace X] [TopologyByExample.HomogeneousSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.CWComplexes.cw_finiteDimensional_homogeneous_locallyCompact
-- cw-complex-implies-countable-dimensional: CW-complexes are countable-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    TopologyByExample.CountableDimensionalSpace X :=
    TopologyByExample.CWComplexes.countableDimensional
-- cw-complex-implies-locally-contractible: Contractible neighbourhoods in CW complexes
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    TopologyByExample.CWComplexes.Local.localContractible
-- cw-complex-implies-paracompact: CW-complexes are paracompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    ParacompactSpace X :=
    TopologyByExample.CWComplexes.cw_paracompact
-- cw-complex-implies-sigma-locally-finite-network: CW-complexes have $\sigma$-locally finite networks
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    TopologyByExample.SigmaLocallyFiniteNetwork X :=
    TopologyByExample.CWComplexes.sigmaLocallyFiniteNetwork
-- cw-complex-implies-submetrizable: CW complexes are submetrizable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    TopologyByExample.SubmetrizableSpace X :=
    TopologyByExample.cw_submetrizable
-- cw-complex-implies-weakly-infinite-dimensional: CW-complexes are weakly infinite-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    TopologyByExample.WeaklyInfiniteDimensionalSpace X :=
    TopologyByExample.CWComplexes.weaklyInfiniteDimensional
-- cw-complex-ultraparacompact-implies-homogeneous: A space that is a CW-complex and ultraparacompact is homogeneous
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.HomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T596 _ _ inferInstance hn inferInstance)
-- day-kelly-exponentiability: Day–Kelly exponentiability theorem
noncomputable example := @TopologyByExample.coreCompactSpace_iff_exponentiable_sierpinski
assert_standard_axioms TopologyByExample.coreCompactSpace_iff_exponentiable_sierpinski
-- de-la-vega-compact-t2-homogeneous-countably-tight-cardinality: De la Vega's theorem on compact homogeneous spaces of countable tightness
noncomputable example := @TopologyByExample.OpenProblemTheorems.deLaVega_compact_t2_homogeneous_countablyTight_card_le_continuum
assert_standard_axioms TopologyByExample.OpenProblemTheorems.deLaVega_compact_t2_homogeneous_countablyTight_card_le_continuum
-- deleted-product-not-normal: A product with one point removed that is neither normal nor countably paracompact
noncomputable example := @TopologyByExample.not_normalSpace_and_not_countablyParacompactSpace_compl_singleton_prod
assert_standard_axioms TopologyByExample.not_normalSpace_and_not_countablyParacompactSpace_compl_singleton_prod
-- dendrite-finite-tree-inverse-limit: Dendrites as inverse limits of finite arc hulls
noncomputable example := @TopologyByExample.DendriteTheory.exists_finiteTree_inverseLimit_homeomorph
assert_standard_axioms TopologyByExample.DendriteTheory.exists_finiteTree_inverseLimit_homeomorph
-- dendrite-hereditary-unicoherence: Dendrites and hereditary unicoherence
noncomputable example := @TopologyByExample.hereditarilyUnicoherentSpace_iff_noSimpleClosedCurve
assert_standard_axioms TopologyByExample.hereditarilyUnicoherentSpace_iff_noSimpleClosedCurve
-- dense-isolated-not-sigma-compact-not-compact-open-homeo-group: Dense isolated points without σ-compactness obstruct continuity of inversion
noncomputable example := @TopologyByExample.HomeoGroups.not_compactOpenHomeoGroup_of_dense_isolated_not_sigmaCompact
assert_standard_axioms TopologyByExample.HomeoGroups.not_compactOpenHomeoGroup_of_dense_isolated_not_sigmaCompact
-- dense-neighbourhoods-continuous-maps-constant: If every neighbourhood of a point is dense, every continuous map to a Hausdorff space is constant
noncomputable example := @TopologyByExample.apply_eq_of_forall_mem_nhds_dense
assert_standard_axioms TopologyByExample.apply_eq_of_forall_mem_nhds_dense
-- dense-open-refinement-clopen: Declaring a dense set open preserves the clopen sets
noncomputable example := @TopologyByExample.isClopen_dense_refinement_iff
assert_standard_axioms TopologyByExample.isClopen_dense_refinement_iff
-- dense-point-baire: A space with a point whose closure is the whole space is a Baire space
noncomputable example := @TopologyByExample.baireSpace_of_forall_specializes
assert_standard_axioms TopologyByExample.baireSpace_of_forall_specializes
-- dense-point-locally-path-connected: A space with a point whose closure is the whole space is locally path connected
noncomputable example := @TopologyByExample.locallyPathConnectedSpace_of_forall_specializes
assert_standard_axioms TopologyByExample.locallyPathConnectedSpace_of_forall_specializes
-- dense-point-path-connected: A space with a point whose closure is the whole space is path connected
noncomputable example := @TopologyByExample.pathPreconnectedSpace_of_forall_specializes
assert_standard_axioms TopologyByExample.pathPreconnectedSpace_of_forall_specializes
-- density-at-most-c-ultrametrizable-implies-weight-at-most-c: A space that has density at most continuum and is ultrametrizable has weight at most $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) [TopologyByExample.UltrametrizableSpace X] :
    TopologyByExample.WeightAtMostContinuum X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T236 _ _ h1 inferInstance hn)
-- developable-implies-r0: Every developable space is $R_0$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Developable X] :
    R0Space X :=
    TopologyByExample.Develop.r0
-- developable-implies-sigma-locally-finite-network: Every developable space has a $\sigma$-locally finite network
example (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Developable X] :
    TopologyByExample.SigmaLocallyFiniteNetwork X :=
    TopologyByExample.Develop.network
-- diamond-implies-ch: Diamond implies the continuum hypothesis
noncomputable example := @TopologyByExample.OrdinalCombinatorics.Diamond.continuum_hypothesis
assert_standard_axioms TopologyByExample.OrdinalCombinatorics.Diamond.continuum_hypothesis
-- diamond-stat-corson-completely-normal-hereditarily-paracompact: Under $\diamondsuit_{\mathrm{stat}}$, completely normal Corson compacta are hereditarily paracompact
noncomputable example := @TopologyByExample.CompactHausdorff.diamondStat_corsonCompact_completelyNormal_hereditarilyParacompact
assert_standard_axioms TopologyByExample.CompactHausdorff.diamondStat_corsonCompact_completelyNormal_hereditarilyParacompact
-- dieudonne-complete-omega-bounded-implies-compact: A space that is Dieudonné complete and ω-bounded is compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DieudonneCompleteSpace X] (h2 : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    CompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T796 _ _ hn inferInstance h2)
-- dieudonne-complete-pseudocompact-implies-locally-relatively-compact: A space that is Dieudonné complete and pseudocompact is locally relatively compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DieudonneCompleteSpace X] [TopologyByExample.PseudocompactSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T792 _ _ inferInstance hn inferInstance)
-- dieudonne-complete-pseudocompact-implies-omega-bounded: A space that is Dieudonné complete and pseudocompact is ω-bounded
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DieudonneCompleteSpace X] [TopologyByExample.PseudocompactSpace X] :
    ∀ s : Set X, s.Countable → IsCompact (closure s) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T793 _ _ inferInstance hn inferInstance)
-- discrete-compact-implies-finite: Compact discrete spaces are finite
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [CompactSpace X] :
    Finite X :=
    finite_of_compact_of_discrete
-- discrete-implies-compact-open-homeo-group: Discrete spaces have a compact-open topological homeomorphism group
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.HomeoGroups.discrete_compactOpenHomeoGroup
-- discrete-implies-countable-dense-homogeneous: Discrete spaces are countable dense homogeneous
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    TopologyByExample.PolishSpaces.countableDenseHomogeneous_of_discrete
-- discrete-implies-door: Every discrete space is a door space
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.DoorSpace X :=
    TopologyByExample.DoorSpace.of_discrete
-- discrete-implies-finite-cantor-bendixson-rank: Discrete spaces have finite Cantor-Bendixson rank
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.FiniteCantorBendixsonRankSpace X :=
    TopologyByExample.finiteCantorBendixsonRankSpace_of_discreteTopology
-- discrete-implies-locally-finite: Discrete spaces are locally finite
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.LocallyFiniteSpace X :=
    TopologyByExample.LocallyFiniteSpace.of_discrete
-- discrete-implies-p-space: Discrete spaces are P-spaces
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.PSpace X :=
    TopologyByExample.DiscreteTopology.pSpace
-- discrete-implies-sigma-locally-finite-base: Discrete spaces have a σ-locally finite base
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
    inferInstance
-- discrete-implies-strongly-2-homogeneous: Discrete spaces are strongly 2-homogeneous
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.StronglyTwoHomogeneousSpace X :=
    TopologyByExample.HomeoGroups.discrete_stronglyTwoHomogeneous
-- discrete-indiscrete-implies-subsingleton: Spaces that are both discrete and indiscrete have at most one point
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [IndiscreteTopology X] :
    Subsingleton X :=
    subsingleton_iff_discrete_and_indiscrete.2 ⟨inferInstance, inferInstance⟩
-- discrete-naturals-power-baire: Every power of the discrete naturals is Baire
noncomputable example := @TopologyByExample.DiscreteNaturalsPower.baireSpace
assert_standard_axioms TopologyByExample.DiscreteNaturalsPower.baireSpace
-- discrete-nonempty-implies-admits-topological-group-structure: Every nonempty discrete space admits a topological group structure
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [Nonempty X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.discrete_nonempty_admitsTopologicalGroupStructure
-- discrete-uniquely-homogeneous-implies-abelian-homeo: Uniquely homogeneous discrete spaces have an abelian homeomorphism group
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [TopologyByExample.UniquelyHomogeneousSpace X] :
    TopologyByExample.AbelianHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.discrete_uniquelyHomogeneous_abelian
-- discrete-uniquely-homogeneous-implies-finite: Uniquely homogeneous discrete spaces are finite
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [TopologyByExample.UniquelyHomogeneousSpace X] :
    Finite X :=
    TopologyByExample.HomeoGroups.discrete_uniquelyHomogeneous_finite
-- disjoint-specialization-pairs-obstruct-biconnectedness: Disjoint pairs of comparable points obstruct biconnectedness
noncomputable example := @TopologyByExample.not_biconnected_of_specialization_pairs
assert_standard_axioms TopologyByExample.not_biconnected_of_specialization_pairs
-- disjoint-stone-cech-hulls: Disjoint closed sets have disjoint compactification hulls
noncomputable example := @TopologyByExample.disjoint_stoneCech_hulls
assert_standard_axioms TopologyByExample.disjoint_stoneCech_hulls
-- dispersion-point-locally-connected-implies-strongly-connected: Locally connected spaces with a dispersion point are strongly connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] [LocallyConnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_hasDispersionPoint_locallyConnected
-- distinct-large-representatives: Distinct representatives of large sets
noncomputable example := @TopologyByExample.UltraHeights.representatives
assert_standard_axioms TopologyByExample.UltraHeights.representatives
-- door-collectionwise-hausdorff-not-discrete-implies-almost-discrete: Nondiscrete collectionwise Hausdorff door spaces are almost discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DoorSpace X] [TopologyByExample.CollectionwiseHausdorffSpace X] (h3 : ¬(DiscreteTopology X)) :
    TopologyByExample.AlmostDiscreteSpace X :=
    TopologyByExample.CollectionwiseHausdorffSpace.almostDiscrete h3
-- door-implies-finitely-many-orbits: Door spaces have at most three homeomorphism orbits
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DoorSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    TopologyByExample.DoorSpace.finite_orbits
-- door-implies-strongly-zero-dimensional: Every door space is strongly zero-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DoorSpace X] :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
    TopologyByExample.DoorSpace.stronglyZeroDimensional
-- door-implies-trivial-first-homology: Door spaces have trivial first homology
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DoorSpace X] :
    TopologyByExample.TrivialFirstHomologySpace X :=
    TopologyByExample.DoorSpace.trivialFirstHomology
-- dyadic-completely-normal-implies-metrizable: Completely normal dyadic compacta are metrizable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] [CompletelyNormalSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.CompactHausdorff.dyadic_completelyNormal_metrizable
-- dyadic-implies-t2: Dyadic spaces are Hausdorff
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] :
    T2Space X :=
    TopologyByExample.CompactHausdorff.dyadic_t2
-- dyadic-scattered-implies-countable: Scattered dyadic compacta are countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] [TopologyByExample.ScatteredSpace X] :
    Countable X :=
    TopologyByExample.CompactHausdorff.dyadic_scattered_countable
-- dyadic-weight-at-most-c-implies-separable: Dyadic spaces of weight at most $\mathfrak{c}$ are separable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] [TopologyByExample.WeightAtMostContinuum X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.dyadic_weightAtMostContinuum_separable
-- eberlein-compact-implies-corson-compact: Eberlein compact spaces are Corson compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EberleinCompactSpace X] :
    TopologyByExample.CorsonCompactSpace X :=
    TopologyByExample.CompactHausdorff.eberleinCompact_corsonCompact
-- eberlein-compact-omega-rothberger-implies-totally-path-disconnected: A space that is Eberlein compact and ω-Rothberger is totally path disconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EberleinCompactSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T471 _ _ inferInstance h2 hn)
-- embeddable-in-euclidean-space-locally-euclidean-implies-sigma-locally-compact: A space that is embeddable in Euclidean space and locally Euclidean is σ-locally compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EuclideanEmbeddable X] (h2 : TopologyByExample.LocalModels.Variable false X) :
    SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T647 _ _ inferInstance h2 hn)
-- embeddable-in-euclidean-space-ultraparacompact-implies-totally-separated: A space that is embeddable in Euclidean space and ultraparacompact is totally separated
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EuclideanEmbeddable X] [TopologyByExample.UltraparacompactSpace X] :
    TotallySeparatedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T338 _ _ inferInstance hn inferInstance)
-- embeddable-in-real-line-homogeneous-not-td-implies-linearly-orderable: Homogeneous non-totally-disconnected subspaces of the real line are linearly orderable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.HomogeneousSpace X] (h3 : ¬(TotallyDisconnectedSpace X)) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_homogeneous_not_totallyDisconnected_linearlyOrderable h3
-- embeddable-in-real-line-homogeneous-not-td-implies-locally-connected: Homogeneous non-totally-disconnected subspaces of the real line are locally connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.HomogeneousSpace X] (h3 : ¬(TotallyDisconnectedSpace X)) :
    LocallyConnectedSpace X :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_homogeneous_not_totallyDisconnected_locallyConnected h3
-- embeddable-in-real-line-implies-embeddable-in-euclidean-space: Spaces embeddable in the real line embed in Euclidean space
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    TopologyByExample.EuclideanEmbeddable X :=
    TopologyByExample.EuclideanEmbeddable.of_real_line
-- embeddable-in-real-line-real-tvs-topology-implies-k-menger: A space that is embeddable in the real line and has a real TVS topology is k-Menger
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.RealVectorTopologySpace X] :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T378 _ _ inferInstance hn inferInstance)
-- embeddable-in-real-line-scattered-implies-strongly-zero-dimensional: A space that is embeddable in the real line and scattered is strongly zero-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T773 _ _ inferInstance inferInstance hn)
-- embedded-arc-connected-implies-t1: Spaces connected by embedded arcs are $T_1$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] :
    T1Space X :=
    TopologyByExample.EmbeddedArcs.t1
-- embedded-arc-connected-ultraparacompact-implies-finite-homeomorphism-group: A space that is connected by embedded arcs and ultraparacompact has a finite homeomorphism group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.FiniteHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T241 _ _ inferInstance hn inferInstance)
-- embedded-arc-connected-ultraparacompact-implies-finitely-generated-homology: A space that is connected by embedded arcs and ultraparacompact has finitely generated total homology
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.FinitelyGeneratedHomologySpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T272 _ _ inferInstance hn inferInstance)
-- embedded-arc-connected-ultraparacompact-implies-locally-connected: A space that is connected by embedded arcs and ultraparacompact is locally connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] [TopologyByExample.UltraparacompactSpace X] :
    LocallyConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T556 _ _ inferInstance hn inferInstance)
-- embedded-arc-connected-ultraparacompact-implies-not-closed-discrete-continuum: A space that is connected by embedded arcs and ultraparacompact has no closed discrete subset of cardinality $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] [TopologyByExample.UltraparacompactSpace X] :
    ¬(∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T186 _ _ hn inferInstance inferInstance)
-- embedded-arc-connected-ultraparacompact-implies-radial: A space that is connected by embedded arcs and ultraparacompact is radial
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.RadialSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T543 _ _ inferInstance hn inferInstance)
-- embedded-arc-connected-ultraparacompact-implies-tychonoff-space: A space that is connected by embedded arcs and ultraparacompact is Tychonoff
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] [TopologyByExample.UltraparacompactSpace X] :
    CompletelyRegularSpace X ∧ T2Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T331 _ _ inferInstance hn inferInstance)
-- embedded-arc-connected-ultraparacompact-implies-ultraconnected: A space that is connected by embedded arcs and ultraparacompact is ultraconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.UltraconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T851 _ _ inferInstance hn inferInstance)
-- entourage-locally-finite-cover: Locally finite covers with small closures
noncomputable example := @TopologyByExample.ProximalSpace.small_cover
assert_standard_axioms TopologyByExample.ProximalSpace.small_cover
-- euler-characteristic-zero-implies-open-components: Spaces with Euler characteristic zero have open components
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EulerCharacteristicZeroSpace X] :
    TopologyByExample.LocalHomotopy.OpenComponents (X) :=
    TopologyByExample.EulerComponents.openComponents
-- existence-door-not-countable-dimensional: Existence of a door space that is not countable-dimensional
noncomputable example := @TopologyByExample.DoorSpace.exists_not_countableDimensional_iff
assert_standard_axioms TopologyByExample.DoorSpace.exists_not_countableDimensional_iff
-- existence-eberlein-not-hereditarily-realcompact: An Eberlein compact space with a discrete subspace of measurable size
noncomputable example := @TopologyByExample.BelowMeasurable.exists_eberlein_not_hereditary
assert_standard_axioms TopologyByExample.BelowMeasurable.exists_eberlein_not_hereditary
-- existence-indiscrete-above-measurable: Indiscrete spaces of cardinality at least some measurable cardinal
noncomputable example := @TopologyByExample.BelowMeasurable.exists_indiscrete_iff
assert_standard_axioms TopologyByExample.BelowMeasurable.exists_indiscrete_iff
-- extremally-disconnected-connected-implies-hyperconnected: Connected extremally disconnected spaces are hyperconnected
example (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] [PreconnectedSpace X] :
    PreirreducibleSpace X :=
    TopologyByExample.preirreducibleSpace_of_extremallyDisconnected_of_preconnectedSpace
-- extremally-disconnected-dense-subspace: Dense subspaces inherit extremal disconnectedness
noncomputable example := @TopologyByExample.extremallyDisconnected_of_isDenseInducing
assert_standard_axioms TopologyByExample.extremallyDisconnected_of_isDenseInducing
-- extremally-disconnected-locally-hausdorff-implies-sequentially-discrete: Convergence in locally Hausdorff extremally disconnected spaces
example (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] [TopologyByExample.LocallyHausdorffSpace X] :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    TopologyByExample.seq_of_local_ed
-- extremally-disconnected-normal-hausdorff-implies-ultranormal: A space that is extremally disconnected and normal Hausdorff is ultranormal
example (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] (h2 : NormalSpace X ∧ T2Space X) :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T164 _ _ inferInstance h2 hn)
-- extremally-disconnected-shrinking-implies-ultranormal: A space that is extremally disconnected and shrinking is ultranormal
example (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] [TopologyByExample.ShrinkingSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T261 _ _ inferInstance inferInstance hn)
-- extremally-disconnected-t2-implies-totally-separated: Extremally disconnected Hausdorff spaces are totally separated
example (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] [T2Space X] :
    TotallySeparatedSpace X :=
    TopologyByExample.ExtremallyDisconnected.totallySeparatedSpace
-- extremally-disconnected-weakly-infinite-dimensional-implies-ultranormal: A space that is extremally disconnected and weakly infinite-dimensional is ultranormal
example (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] [TopologyByExample.WeaklyInfiniteDimensionalSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T110 _ _ inferInstance hn inferInstance)
-- f-space-path-connected-implies-strongly-connected: Path-connected F-spaces are strongly connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.SatH.stronglyConnected_of_fSpace
-- f-space-perfectly-normal-t1-implies-has-countable-dispersion-set: A space that is an F-space and perfectly normal T₁ has a countable dispersion set
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FSpace X] (h2 : PerfectlyNormalSpace X ∧ T1Space X) :
    TopologyByExample.HasCountableDispersionSet X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T326 _ _ inferInstance hn h2)
-- f-space-topological-manifold-with-boundary-implies-has-countable-dispersion-set: A space that is an F-space and a topological manifold with boundary has a countable dispersion set
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FSpace X] (h2 : TopologyByExample.LocalModels.Manifold true X) :
    TopologyByExample.HasCountableDispersionSet X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T747 _ _ inferInstance hn h2)
-- finite-cantor-bendixson-rank-countable-extent-implies-lindelof: Countable extent implies the Lindelöf property in finite Cantor–Bendixson rank
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteCantorBendixsonRankSpace X] (h2 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_finiteRank_countableExtent h2
-- finite-cantor-bendixson-rank-implies-van-douwen-d-space: Finite Cantor–Bendixson rank implies the D-space property
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteCantorBendixsonRankSpace X] :
    TopologyByExample.VanDouwenDSpace (X) :=
    TopologyByExample.VanDouwenDSpace.of_finite_rank
-- finite-cantor-bendixson-rank-weakly-contractible-implies-strongly-connected: A space that has finite Cantor-Bendixson rank and is weakly contractible is strongly connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteCantorBendixsonRankSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.StronglyConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T341 _ _ inferInstance hn h2)
-- finite-dimensional-second-countable-regular-implies-countable-dimensional: Finite-dimensional second-countable regular spaces are countable-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteDimensionalSpace X] [SecondCountableTopology X] [RegularSpace X] :
    TopologyByExample.CountableDimensionalSpace X :=
    TopologyByExample.PolishSpaces.finiteDimensional_secondCountable_regular_countableDimensional
-- finite-fundamental-group-implies-finitely-generated-fundamental-group: Finite fundamental group implies finitely generated fundamental group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteFundamentalGroupSpace X] :
    TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.finiteFundamentalGroup_finitelyGeneratedFundamentalGroup
-- finite-homeo-implies-countable-homeo: Finite homeomorphism group implies countable homeomorphism group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteHomeomorphismGroup X] :
    TopologyByExample.CountableHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.finiteHomeomorphismGroup_countableHomeomorphismGroup
-- finite-implies-anticompact: Finite spaces are anticompact
example (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.AnticompactSpace.of_finite
-- finite-implies-baire: Every finite space is a Baire space
example (X : Type u) [TopologicalSpace X] [Finite X] :
    BaireSpace X :=
    TopologyByExample.SizeTwoGapResolutions.baireSpace_of_finite
-- finite-implies-compact: Finite spaces are compact
example (X : Type u) [TopologicalSpace X] [Finite X] :
    CompactSpace X :=
    Finite.compactSpace
-- finite-implies-f-space: Every finite space is an F-space
example (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologyByExample.FSpace X :=
    TopologyByExample.finite_fSpace
-- finite-implies-well-filtered: Every finite space is well-filtered
example (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.finite_wellFilteredSpace
-- finite-set-collapse-by-homotopy: Moving a finite set to a basepoint by homotopy
noncomputable example := @TopologyByExample.FiniteSupportExtension.collapse
assert_standard_axioms TopologyByExample.FiniteSupportExtension.collapse
-- finite-support-extension-trivial-first-homology: Finite support extensions reflect trivial first homology for normal T₁ path connected LC spaces
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((T1Space X) → (NormalSpace X) → (TopologyByExample.PathPreconnectedSpace X) → (LocallyContractibleSpace (X)) → (TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.FiniteSupportExtension X)) → (TopologyByExample.TrivialFirstHomologySpace X)) :=
    fun ht hn hp ↦ by let := ht; let := hn; let := hp; exact TopologyByExample.FiniteSupportExtension.trivialFirst
-- finite-t1-implies-linearly-orderable: Every finite T₁ space is linearly orderable
example (X : Type u) [TopologicalSpace X] [Finite X] [T1Space X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.CompactHausdorff.finite_t1_linearlyOrderable
-- finitely-many-open-sets-implies-alexandrov: Spaces with finitely many open sets are Alexandrov
example (X : Type u) [TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) :
    AlexandrovDiscrete X :=
    TopologyByExample.FiniteOpens.alexandrovDiscrete h1
-- finitely-many-open-sets-implies-finitely-many-orbits: Finitely many open sets give finitely many homeomorphism orbits
example (X : Type u) [TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    TopologyByExample.FiniteOpens.orbits h1
-- finitely-many-open-sets-implies-markov-rothberger: Spaces with finitely many open sets are Markov Rothberger
example (X : Type u) [TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) :
    TopologyByExample.CoverGames.Wins .point .one .current X :=
    TopologyByExample.FiniteOpens.markov h1
-- finitely-many-open-sets-implies-second-countable: Every space with finitely many open sets is second countable
example (X : Type u) [TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) :
    SecondCountableTopology X :=
    TopologyByExample.FiniteOpens.secondCountable h1
-- finitely-many-open-sets-t0-implies-finite: Every T₀ space with finitely many open sets is finite
example (X : Type u) [TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) [T0Space X] :
    Finite X :=
    TopologyByExample.FiniteOpens.finite h1
-- finitely-many-orbits-rigid-implies-k-menger: A space that has finitely many homeomorphism orbits and is rigid is k-Menger
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FinitelyManyOrbitsSpace X] [TopologyByExample.RigidSpace X] :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T834 _ _ inferInstance hn inferInstance)
-- finitely-many-orbits-rigid-implies-not-cardinality-2-to-c: A space that has finitely many homeomorphism orbits and is rigid does not have cardinality equal to $2^{\mathfrak c}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FinitelyManyOrbitsSpace X] [TopologyByExample.RigidSpace X] :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T407 _ _ hn inferInstance inferInstance)
-- first-countable-admits-group-structure-implies-pseudometrizable: First countable topological groups are pseudometrizable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [FirstCountableTopology X] :
    TopologicalSpace.PseudoMetrizableSpace X :=
    by obtain ⟨g, hg⟩ := (inferInstance : TopologyByExample.AdmitsTopologicalGroupStructure X).out; exact TopologyByExample.pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable (G := X)
-- first-countable-cardinality-at-most-c-implies-weight-at-most-c: First-countable spaces of cardinality at most $\mathfrak{c}$ have weight at most $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] (h2 : Cardinal.mk X ≤ Cardinal.continuum) :
    TopologyByExample.WeightAtMostContinuum X :=
    TopologyByExample.firstCountable_cardAtMostContinuum_weightAtMostContinuum h2
-- first-countable-coherent-core-compact-d-space-implies-locally-compact: First-countable coherent core-compact d-spaces are locally compact
example (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.CoherentSpace X] [TopologyByExample.CoreCompactSpace X] [TopologyByExample.DSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.CoherentFirstLocal.locallyCompactSpace_of_dSpace
-- first-countable-implies-alpha-1: First countable spaces have property $\alpha_{1}$
example (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] :
    TopologyByExample.Alpha.Space .one X :=
    TopologyByExample.Alpha.firstCountable
-- first-countable-implies-weakly-first-countable: First countable spaces are weakly first countable
example (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] :
    TopologyByExample.RadialMore.Weak X :=
    TopologyByExample.RadialMore.weak_first
-- first-countable-linear-order-criterion: A criterion for first countability of linearly ordered spaces
noncomputable example := @TopologyByExample.firstCountableTopology_of_countable_cofinal
assert_standard_axioms TopologyByExample.firstCountableTopology_of_countable_cofinal
-- first-countable-not-has-nontrivial-convergent-sequence-implies-anticompact: Every first-countable space with no nontrivial convergent sequence is anticompact
example (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.firstCountable_not_hasNontrivialConvergentSequence_anticompact h2
-- first-countable-order-connected-subset: Order-connected subsets inherit the criterion for first countability
noncomputable example := @TopologyByExample.OrdConnected.firstCountableTopology
assert_standard_axioms TopologyByExample.OrdConnected.firstCountableTopology
-- first-countable-t0-admits-group-implies-metrizable: First-countable T₀ spaces admitting a topological group structure are metrizable
example (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [T0Space X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.firstCountable_t0_admitsGroup_metrizable
-- first-countable-t1-implies-gdelta-points: First-countable T₁ spaces have $G_\delta$ points
example (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [T1Space X] :
    ∀ x : X, IsGδ ({x} : Set X) :=
    TopologyByExample.gdeltaPoints_of_firstCountable
-- first-countable-t1-well-filtered-coherent-implies-kc: Compact sets are closed in first-countable well-filtered coherent T₁ spaces
example (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.WellFilteredSpace X] [TopologyByExample.CoherentSpace X] [FirstCountableTopology X] :
    TopologyByExample.KCSpace X :=
    TopologyByExample.OpenProblems.Solutions.TbeOp5145.kcSpace_of_t1_wellFiltered_coherent_firstCountable
-- first-countable-totally-separated-group-torsion-implies-finite: First-countable totally separated topological groups with a torsion homeomorphism group are finite
example (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [TotallySeparatedSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [TopologyByExample.TorsionHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.finite_of_admitsTopologicalGroupStructure_firstCountable_totallySeparated_torsion
-- fixed-point-property-embeddable-in-real-line-implies-compact: Subspaces of the real line with the fixed-point property are compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] [TopologyByExample.EmbeddableInRealLine X] :
    CompactSpace X :=
    TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact
-- fixed-point-property-omega-rothberger-implies-pseudocompact: A space that has the fixed-point property and is ω-Rothberger is pseudocompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.PseudocompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T860 _ _ inferInstance h2 hn)
-- fixed-point-property-omega-rothberger-implies-strongly-connected: A space that has the fixed-point property and is ω-Rothberger is strongly connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.StronglyConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T600 _ _ inferInstance h2 hn)
-- fixed-point-property-singleton-closure-chains: Chains of singleton closures in spaces with the fixed-point property
noncomputable example := @TopologyByExample.FixedPointProperty.chain
assert_standard_axioms TopologyByExample.FixedPointProperty.chain
-- fourteen-closure-complement-sets: A real subset with fourteen distinct closure–complement sets
noncomputable example := @TopologyByExample.FourteenRealSubsets.card_reachable
assert_standard_axioms TopologyByExample.FourteenRealSubsets.card_reachable
-- fully-t4-implies-collectionwise-normal: Full T₄ implies collectionwise normality
noncomputable example := @TopologyByExample.FullyT4Space.disjoint_open_expansion
assert_standard_axioms TopologyByExample.FullyT4Space.disjoint_open_expansion
-- fully-t4-implies-normal: Fully T₄ spaces are normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] :
    NormalSpace X :=
    inferInstance
-- fully-t4-implies-paracompact: Fully T₄ spaces are paracompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] :
    ParacompactSpace X :=
    TopologyByExample.FullyT4Space.paracompactSpace
-- fully-t4-implies-subparacompact: Fully $T_4$ spaces are subparacompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] :
    TopologyByExample.SubparacompactSpace X :=
    TopologyByExample.Refinements.subpara_of_fully_t4
-- functionally-hausdorff-implies-urysohn: Functionally Hausdorff spaces are Urysohn
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] :
    T25Space X :=
    inferInstance
-- gamma-and-omega-covers: Gamma covers and omega covers
noncomputable example := @TopologyByExample.SelectionPrinciples.IsGammaCover.isOmegaCover
assert_standard_axioms TopologyByExample.SelectionPrinciples.IsGammaCover.isOmegaCover
-- gch-toronto-implies-strongly-zero-dimensional: Under GCH, Toronto spaces are strongly zero-dimensional
example (a1 : TopologyByExample.Cardinals.GCH.{u}) (X : Type u) [TopologicalSpace X] [TopologyByExample.TorontoSpace X] :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
    TopologyByExample.TorontoTraces.strong a1
-- gch-toronto-no-closed-beta-nat: Under GCH, Toronto spaces contain no closed copy of βℕ
noncomputable example := @TopologyByExample.TorontoBeta.no_closed
assert_standard_axioms TopologyByExample.TorontoBeta.no_closed
-- gch-toronto-small-traces: Under GCH, few closure labels occur over small subsets of a Toronto space
noncomputable example := @TopologyByExample.TorontoBeta.few
assert_standard_axioms TopologyByExample.TorontoBeta.few
-- gdelta-diagonal-k2-space-implies-sequential: Compactly generated spaces with a $G_\delta$-diagonal are sequential
example (X : Type u) [TopologicalSpace X] (h1 : IsGδ (Set.diagonal X)) [CompactlyGeneratedSpace X] :
    SequentialSpace X :=
    TopologyByExample.SatG.sequentialSpace_of_compactlyGenerated_gdelta_diagonal h1
-- gdelta-points-countable-spread-implies-cardinality-at-most-c: Countable spread and $G_\delta$ points bound cardinality
example (X : Type u) [TopologicalSpace X] (h1 : ∀ x : X, IsGδ ({x} : Set X)) [TopologyByExample.CountableSpread X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.PiBounds.spread h1
-- go-space-connected-implies-linearly-orderable: Connected GO-spaces are linearly orderable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] [PreconnectedSpace X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.GeneralizedOrderedSpace.orderable_of_connected
-- go-space-countably-compact-implies-sequentially-compact: Countably compact GO-spaces are sequentially compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] [CountablyCompactSpace X] :
    SeqCompactSpace X :=
    TopologyByExample.GeneralizedOrderedSpace.sequentiallyCompact
-- go-space-extremally-disconnected-implies-discrete: Extremally disconnected GO-spaces are discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] [ExtremallyDisconnected X] :
    DiscreteTopology X :=
    TopologyByExample.GeneralizedOrderedSpace.discrete_of_extremallyDisconnected
-- go-space-implies-alpha-1: GO-spaces have property $\alpha_1$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] :
    TopologyByExample.Alpha.Space .one X :=
    TopologyByExample.GeneralizedOrderedSpace.alphaOne
-- go-space-implies-aspherical: GO-spaces are aspherical
example (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] :
    TopologyByExample.AsphericalSpace X :=
    TopologyByExample.LocalHomotopy.aspherical_of_go
-- go-space-implies-countable-dimensional: Every GO-space is countable-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] :
    TopologyByExample.CountableDimensionalSpace X :=
    TopologyByExample.GeneralizedOrderedSpace.countableDimensional
-- go-space-implies-countably-metacompact: Every GO-space is countably metacompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] :
    TopologyByExample.CountablyMetacompactSpace X :=
    TopologyByExample.countablyMetacompact_go
-- go-space-implies-radial: GO-spaces are radial
example (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.GeneralizedOrderedSpace.radial
-- go-space-implies-strongly-collectionwise-normal: Generalized ordered spaces are strongly collectionwise normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] :
    TopologyByExample.StronglyCollectionwiseNormalSpace X :=
    TopologyByExample.LocallyOrderableSpace.strongCollectionwise
-- go-space-locally-connected-implies-weakly-locally-compact: Locally connected generalized ordered spaces are weakly locally compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] [LocallyConnectedSpace X] :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.LocallyOrderableSpace.weak
-- good-ordinal-initial-stages: Countable metrizable initial stages of Good’s space
noncomputable example := @TopologyByExample.GoodDowker.ordinal_initial_segments
assert_standard_axioms TopologyByExample.GoodDowker.ordinal_initial_segments
-- group-powers-strongly-locally-homogeneous: Strong local homogeneity of powers of locally Euclidean groups
noncomputable example := @TopologyByExample.GroupPowerCharts.slh
assert_standard_axioms TopologyByExample.GroupPowerCharts.slh
-- hahn-mazurkiewicz: Hahn–Mazurkiewicz theorem
noncomputable example := @TopologyByExample.Peano.hahn_mazurkiewicz
assert_standard_axioms TopologyByExample.Peano.hahn_mazurkiewicz
-- has-cofinite-topology-implies-homogeneous: Every space with the cofinite topology is homogeneous
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.HasCofiniteTopology.homogeneous
-- has-cofinite-topology-implies-t1: Every space with the cofinite topology is T₁
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] :
    T1Space X :=
    TopologyByExample.HasCofiniteTopology.t1
-- has-cofinite-topology-subparacompact-implies-countable: Subparacompact spaces with the cofinite topology are countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] [TopologyByExample.SubparacompactSpace X] :
    Countable X :=
    TopologyByExample.Refinements.countable_of_cofinite_subpara
-- has-cut-point-implies-at-least-three-points: A space with a cut point has at least three points
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCutPoint X] :
    3 ≤ Cardinal.mk X :=
    TopologyByExample.SmallCardinalities.three_of_hasCutPoint
-- has-cut-point-implies-connected: Spaces with a cut point are connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCutPoint X] :
    PreconnectedSpace X :=
    inferInstance
-- has-cut-point-perfectly-normal-t1-implies-not-f-space: A space that has a cut point and is perfectly normal T₁ is not an F-space
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCutPoint X] (h2 : PerfectlyNormalSpace X ∧ T1Space X) :
    ¬(TopologyByExample.FSpace X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T092 _ _ hn inferInstance h2)
-- has-dispersion-point-implies-not-cut-point-space: A space with a dispersion point cannot be a cut-point space
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] :
    ¬(TopologyByExample.CutPointSpace X) :=
    TopologyByExample.HasDispersionPoint.not_cutPointSpace
-- has-dispersion-point-k-omega-3-space-implies-countable-spread: A space that has a dispersion point and is a $k_{\omega,3}$-space has countable spread
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.CountableSpread X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T586 _ _ hn inferInstance h2)
-- has-dispersion-point-k-omega-3-space-implies-dim-at-most-one: A space that has a dispersion point and is a $k_{\omega,3}$-space has dimension at most one
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.DimAtMostOneSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T114 _ _ hn inferInstance h2)
-- has-dispersion-point-k-omega-3-space-implies-lc-one: A space that has a dispersion point and is a $k_{\omega,3}$-space is $LC^1$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T745 _ _ inferInstance h2 hn)
-- has-dispersion-point-k-omega-3-space-implies-second-category: A space that has a dispersion point and is a $k_{\omega,3}$-space is of second category
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    ¬ IsMeagre (Set.univ : Set X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T807 _ _ inferInstance h2 hn)
-- has-dispersion-point-lc-implies-second-category: A space that has a dispersion point and is $LC$ is of second category
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : LocallyContractibleSpace (X)) :
    ¬ IsMeagre (Set.univ : Set X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T248 _ _ inferInstance h2 hn)
-- has-dispersion-point-strongly-2-homogeneous-implies-locally-simply-connected: A space that has a dispersion point and is strongly 2-homogeneous is locally simply connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] [TopologyByExample.StronglyTwoHomogeneousSpace X] :
    TopologyByExample.LocalHomotopy.LocalSimple (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T735 _ _ inferInstance hn inferInstance)
-- has-focal-point-homogeneous-implies-indiscrete: Every homogeneous space with a focal point is indiscrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasFocalPoint X] [TopologyByExample.HomogeneousSpace X] :
    IndiscreteTopology X :=
    TopologyByExample.HasFocalPoint.indiscrete_of_homogeneous
-- has-focal-point-implies-ultraparacompact: Spaces with a focal point are ultraparacompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasFocalPoint X] :
    TopologyByExample.UltraparacompactSpace X :=
    TopologyByExample.HasFocalPoint.ultraparacompact
-- has-generic-point-implies-locally-path-connected: Every space with a generic point is locally path connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.HasGenericPoint.locally_path_connected
-- has-generic-point-implies-separable: Every space with a generic point is separable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.HasGenericPoint.separable
-- has-generic-point-implies-strongly-choquet: Spaces with a generic point are strongly Choquet
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.StronglyChoquetSpace.generic
-- has-generic-point-omega-bounded-implies-k-lindelof: A space that has a generic point and is ω-bounded is k-Lindelöf
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] (h2 : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    TopologyByExample.CoverGames.CountableSubcover .compact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T342 _ _ inferInstance hn h2)
-- has-generic-point-subparacompact-implies-ultraconnected: A subparacompact space with a generic point is ultraconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] [TopologyByExample.SubparacompactSpace X] :
    TopologyByExample.UltraconnectedSpace X :=
    TopologyByExample.ultraconnected_of_generic_subpara
-- has-generic-point-t0-alexandrov-implies-has-isolated-point: Generic points in Alexandrov $T_0$ spaces are isolated
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] [T0Space X] [AlexandrovDiscrete X] :
    TopologyByExample.HasIsolatedPoint X :=
    TopologyByExample.HasGenericPoint.isolated_of_t0_alexandrov
-- has-generic-point-ultraparacompact-implies-ultraconnected: A space that has a generic point and is ultraparacompact is ultraconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.UltraconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T502 _ _ inferInstance hn inferInstance)
-- hausdorff-alexandroff: Hausdorff–Alexandroff theorem
noncomputable example := @TopologyByExample.Peano.exists_cantor_surjection
assert_standard_axioms TopologyByExample.Peano.exists_cantor_surjection
-- hemicompact-implies-sigma-compact: Hemicompact spaces are $\sigma$-compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.Hemicompact X] :
    SigmaCompactSpace X :=
    TopologyByExample.CompactTests.hemi_sigma
-- hereditarily-connected-implies-locally-contractible: A space that is hereditarily connected is locally contractible
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a8_3 _ _ inferInstance hn)
-- hereditarily-connected-implies-well-based: Hereditarily connected spaces are well-based
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    TopologyByExample.RadialMore.WellBased X :=
    TopologyByExample.HereditarilyConnectedSpace.wellBased
-- hereditarily-connected-locally-countable-not-countable-implies-cardinality-aleph-one: Uncountable locally countable hereditarily connected spaces have size $\aleph_1$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] [TopologyByExample.LocallyCountableSpace X] (h3 : ¬(Countable X)) :
    Cardinal.mk X = Cardinal.aleph 1 :=
    TopologyByExample.HereditarilyConnectedSpace.alephOne_of_locallyCountable h3
-- hereditarily-lindelof-implies-countable-chain-condition: Hereditarily Lindelöf spaces satisfy the countable chain condition
example (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_hereditarilyLindelofSpace
-- hereditarily-lindelof-implies-lindelof: Hereditarily Lindelöf spaces are Lindelöf
example (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] :
    LindelofSpace X :=
    inferInstance
-- hereditarily-paracompact-hausdorff-below-measurable-implies-hereditarily-realcompact: Hereditary paracompactness and the measurable cardinal bound
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyParacompactSpace X] [T2Space X] [TopologyByExample.BelowMeasurable X] :
    TopologyByExample.HereditarilyRealcompactSpace X :=
    TopologyByExample.hereditaryRealcompact_of_paracompact_below
-- hereditarily-paracompact-implies-paracompact: Hereditarily paracompact spaces are paracompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyParacompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyParacompact_paracompact
-- hereditarily-paracompact-t2-implies-completely-normal: Hereditarily paracompact Hausdorff spaces are completely normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyParacompactSpace X] [T2Space X] :
    CompletelyNormalSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyParacompact_t2_completelyNormal
-- hereditarily-paracompact-t2-implies-hereditarily-collectionwise-normal: Hereditarily paracompact Hausdorff spaces are hereditarily collectionwise normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyParacompactSpace X] [T2Space X] :
    TopologyByExample.HereditarilyCollectionwiseNormalSpace X :=
    TopologyByExample.hereditaryCollectionwise_of_hereditarilyParacompact
-- hereditarily-realcompact-countably-compact-subspaces: Countably compact subspaces of hereditarily realcompact spaces are compact
noncomputable example := @TopologyByExample.not_hereditaryRealcompact_of_embedding
assert_standard_axioms TopologyByExample.not_hereditaryRealcompact_of_embedding
-- hereditarily-realcompact-implies-realcompact: Hereditarily realcompact spaces are realcompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyRealcompactSpace X] :
    TopologyByExample.RealcompactSpace X :=
    TopologyByExample.realcompact_of_hereditary
-- hereditarily-separable-implies-separable: Hereditarily separable spaces are separable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_separable
-- hereditarily-separable-van-douwen-d-space-implies-lindelof: A space that is hereditarily separable and a D-space in the sense of van Douwen is Lindelöf
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] (h2 : TopologyByExample.VanDouwenDSpace (X)) :
    LindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T715 _ _ inferInstance hn h2)
-- hereditarily-unicoherent-subcontinua-locally-connected: Local connectedness of hereditarily unicoherent subcontinua
noncomputable example := @TopologyByExample.HereditarilyUnicoherentSpace.locallyConnectedSpace_subtype
assert_standard_axioms TopologyByExample.HereditarilyUnicoherentSpace.locallyConnectedSpace_subtype
-- homogeneous-has-closed-point-implies-t1: A space that is homogeneous and has a closed point is T₁
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.HasClosedPoint X] :
    T1Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.s7_1 _ _ inferInstance inferInstance hn)
-- homogeneous-has-isolated-point-implies-discrete: Homogeneous spaces with an isolated point are discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.HasIsolatedPoint X] :
    DiscreteTopology X :=
    TopologyByExample.PolishSpaces.homogeneous_hasIsolatedPoint_discrete
-- homogeneous-lindelof-locally-hausdorff-baire-implies-t2: Hausdorffness from homogeneity and the Baire property
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [LindelofSpace X] [TopologyByExample.LocallyHausdorffSpace X] [BaireSpace X] :
    T2Space X :=
    TopologyByExample.LocalCharts.hausdorff
-- homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact: Homogeneous spaces that are not weakly locally compact are nowhere locally compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] (h2 : ¬(WeaklyLocallyCompactSpace X)) :
    TopologyByExample.NowhereLocallyCompactSpace X :=
    TopologyByExample.homogeneous_not_weaklyLocallyCompact_nowhereLocallyCompact h2
-- homogeneous-rigid-implies-subsingleton: Homogeneous rigid spaces have at most one point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.RigidSpace X] :
    Subsingleton X :=
    TopologyByExample.PolishSpaces.homogeneous_rigid_subsingleton
-- homogeneous-totally-separated-countable-homeo-implies-finite: Homogeneous totally separated spaces with countably many homeomorphisms are finite
example (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.CountableHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.finite_of_totallySeparated_countableHomeo
-- homology-splitting-for-path-components: A union of path components gives a direct summand in singular homology
noncomputable example := @TopologyByExample.ComponentInclusion.split_of_components
assert_standard_axioms TopologyByExample.ComponentInclusion.split_of_components
-- hurewicz-finite-power-real-example: A nonsigma compact Hurewicz set in every finite power
noncomputable example := @TopologyByExample.ScaleSets.exists_real_hurewicz_finite_powers_not_sigmaCompact
assert_standard_axioms TopologyByExample.ScaleSets.exists_real_hurewicz_finite_powers_not_sigmaCompact
-- hyperconnected-block-tree: Trees of hyperconnected blocks are cut-point spaces
noncomputable example := @TopologyByExample.BlockTrees.cut
assert_standard_axioms TopologyByExample.BlockTrees.cut
-- hyperconnected-isolated-point-implies-baire: Hyperconnected spaces with an isolated point are Baire
example (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.HasIsolatedPoint X] :
    BaireSpace X :=
    TopologyByExample.SpecializationContractions.hyperconnected_isolated_baire
-- hyperconnected-isolated-point-implies-path-connected: A hyperconnected space with an isolated point is path connected
example (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.HasIsolatedPoint X] :
    TopologyByExample.PathPreconnectedSpace X :=
    TopologyByExample.pathPreconnectedSpace_of_preirreducibleSpace_of_hasIsolatedPoint
-- hyperconnected-second-category-implies-baire: Hyperconnected spaces of second category are Baire
example (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] (h2 : ¬ IsMeagre (Set.univ : Set X)) :
    BaireSpace X :=
    TopologyByExample.baireSpace_of_preirreducible_not_meagre h2
-- hyperconnected-semilocally-contractible-implies-path-connected: A space that is hyperconnected and semilocally contractible is path connected
example (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] (h2 : TopologyByExample.LocalHomotopy.SemiContractible (X)) :
    TopologyByExample.PathPreconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T654 _ _ inferInstance hn h2)
-- hyperconnected-t1-finite-dimensional-implies-finite: Finite-dimensional hyperconnected T₁ spaces are finite
example (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [T1Space X] [TopologyByExample.FiniteDimensionalSpace X] :
    Finite X :=
    TopologyByExample.finite_of_preirreducible_t1_finiteDimensional
-- hyperconnected-t2-implies-subsingleton: A hyperconnected Hausdorff space has at most one point
example (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [T2Space X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_preirreducibleSpace_of_t2Space
-- indecomposable-composants-disjoint: Intersecting composants of an indecomposable continuum coincide
noncomputable example := @TopologyByExample.IndecomposableSpace.composant_eq_of_inter_nonempty
assert_standard_axioms TopologyByExample.IndecomposableSpace.composant_eq_of_inter_nonempty
-- indecomposable-not-locally-connected: Nondegenerate indecomposable continua are not locally connected
noncomputable example := @TopologyByExample.IndecomposableSpace.not_locallyConnectedSpace
assert_standard_axioms TopologyByExample.IndecomposableSpace.not_locallyConnectedSpace
-- independent-collapses: Collapsing locally finite families independently
noncomputable example := @TopologyByExample.CutPointSpace.collapse_subfamilies
assert_standard_axioms TopologyByExample.CutPointSpace.collapse_subfamilies
-- indiscrete-implies-finitely-many-open-sets: Every indiscrete space has finitely many open sets
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    Finite (TopologicalSpace.Opens X) :=
    TopologyByExample.FiniteOpens.of_indiscrete
-- indiscrete-implies-locally-path-connected: Indiscrete spaces are locally path connected
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    LocallyPathConnectedSpace X :=
    inferInstance
-- indiscrete-implies-noetherian: Every indiscrete space is Noetherian
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    TopologicalSpace.NoetherianSpace X :=
    TopologyByExample.indiscrete_noetherianSpace
-- indiscrete-implies-ultraconnected: Indiscrete spaces are ultraconnected
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    TopologyByExample.UltraconnectedSpace X :=
    inferInstance
-- indiscrete-loop-blowup-arc-connected: Indiscrete loop blow-ups and arc connectedness
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.InjectivelyPathConnectedSpace X) → (TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (TopologyByExample.InjectivelyPathConnectedSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.injectivelyPathConnectedSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.injectivelyPathConnectedSpace_iff.mp h⟩
-- indiscrete-loop-blowup-has-closed-point: Indiscrete loop blow-ups have a closed point
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp X))) :=
    TopologyByExample.IndiscreteLoopBlowUp.hasClosedPoint
-- indiscrete-loop-blowup-lindelof: Indiscrete loop blow-ups and the Lindelöf property
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (LindelofSpace X) → (LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (LindelofSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.lindelofSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.lindelofSpace_iff.mp h⟩
-- indiscrete-loop-blowup-locally-path-connected: Indiscrete loop blow-ups and locally path connected
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (LocallyPathConnectedSpace X) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (LocallyPathConnectedSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.locallyPathConnectedSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.locallyPathConnectedSpace_iff.mp h⟩
-- indiscrete-loop-blowup-not-biconnected: Indiscrete loop blow-ups are not biconnected
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → False) :=
    fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.not_biconnectedSpace h
-- indiscrete-loop-blowup-second-countable: Indiscrete loop blow-ups and second countability
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (SecondCountableTopology X) → (SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp X)) → (SecondCountableTopology X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.secondCountableTopology_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.secondCountableTopology_iff.mp h⟩
-- indiscrete-loop-blowup-weakly-locally-compact: Indiscrete loop blow-ups and weak local compactness
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (WeaklyLocallyCompactSpace X) → (WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (WeaklyLocallyCompactSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.weaklyLocallyCompactSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.weaklyLocallyCompactSpace_iff.mp h⟩
-- indiscrete-nontrivial-implies-not-has-closed-point: An indiscrete space with at least two points has no closed point
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] (h2 : ¬(Subsingleton X)) :
    ¬(TopologyByExample.HasClosedPoint X) :=
    TopologyByExample.indiscrete_not_subsingleton_not_hasClosedPoint h2
-- indiscrete-tail-blowup-completely-normal: Indiscrete tail blow-ups and completely normal
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (CompletelyNormalSpace X) → (CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp X)) → (CompletelyNormalSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.completelyNormalSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.completelyNormalSpace_iff.mp h⟩
-- indiscrete-tail-blowup-locally-path-connected: Indiscrete tail blow-ups and locally path connected
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (LocallyPathConnectedSpace X) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp X)) → (LocallyPathConnectedSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.locallyPathConnectedSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.locallyPathConnectedSpace_iff.mp h⟩
-- indiscrete-tail-blowup-not-biconnected: Indiscrete tail blow-ups are not biconnected
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteTailBlowUp X)) → False) :=
    fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.not_biconnectedSpace h
-- indiscrete-tail-blowup-not-hyperconnected: Indiscrete tail blow-ups are not hyperconnected
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (PreirreducibleSpace (TopologyByExample.IndiscreteTailBlowUp X)) → False) :=
    fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.not_preirreducibleSpace h
-- indiscrete-tail-blowup-not-locally-arc-connected: Indiscrete tail blow-ups are not locally arc connected
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp X)) → False) :=
    fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.not_locallyInjectivelyPathConnectedSpace h
-- indiscrete-tail-blowup-not-totally-path-disconnected: Indiscrete tail blow-ups are not totally path disconnected
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp X)) → False) :=
    fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.not_totallyPathDisconnectedSpace h
-- indiscrete-tail-blowup-perfectly-normal: Indiscrete tail blow-ups and perfectly normal
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (PerfectlyNormalSpace X) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp X)) → (PerfectlyNormalSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.perfectlyNormalSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.perfectlyNormalSpace_iff.mp h⟩
-- indiscrete-tail-blowup-regular: Indiscrete tail blow-ups and regular
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (RegularSpace X) → (RegularSpace (TopologyByExample.IndiscreteTailBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (RegularSpace (TopologyByExample.IndiscreteTailBlowUp X)) → (RegularSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.regularSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.regularSpace_iff.mp h⟩
-- infinitely-many-path-components-in-overlap: Infinitely many path components in an overlap obstruct finite generation of first homology
noncomputable example := @TopologyByExample.not_moduleFinite_firstHomology_of_infinite_inter
assert_standard_axioms TopologyByExample.not_moduleFinite_firstHomology_of_infinite_inter
-- injective-continuous-scattered: A space mapping injectively and continuously into a scattered space is scattered
noncomputable example := @TopologyByExample.ScatteredSpace.of_injective
assert_standard_axioms TopologyByExample.ScatteredSpace.of_injective
-- intersecting-closures-no-cut-point: Intersecting closures prevent cut points in Hausdorff spaces
noncomputable example := @TopologyByExample.CutMore.meeting
assert_standard_axioms TopologyByExample.CutMore.meeting
-- interval-fan-path-connected: Every interval fan is path connected
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.PathPreconnectedSpace (TopologyByExample.IntervalFan X))) :=
    ⟨TopologyByExample.IntervalFan.pathConnected.joined⟩
-- interval-fan-projection: Projecting maps into an interval fan onto one interval
noncomputable example := @TopologyByExample.IntervalFan.project_cont
assert_standard_axioms TopologyByExample.IntervalFan.project_cont
-- interval-fan-weakly-contractible: Weak contractibility of interval fans over totally path disconnected spaces
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.TotallyPathDisconnectedSpace X) → (TopologyByExample.LocalHomotopy.WeakContractible ((TopologyByExample.IntervalFan X)))) :=
    fun h ↦ by let := h; exact TopologyByExample.IntervalFan.weaklyContractible
-- isolated-or-cocountable-weight: Weight bound from cocountable neighbourhoods at non-isolated points
noncomputable example := @TopologyByExample.weightAtMostContinuum_of_isolated_or_cocountable
assert_standard_axioms TopologyByExample.weightAtMostContinuum_of_isolated_or_cocountable
-- isolated-sequence-not-basically-disconnected: A convergent sequence of distinct isolated points prevents basic disconnectedness
noncomputable example := @TopologyByExample.not_basic_of_isolated
assert_standard_axioms TopologyByExample.not_basic_of_isolated
-- iterated-fractional-metrics: Iterating fractional compression of a metric
noncomputable example := @TopologyByExample.BookIllustrations.iterated_metrics
assert_standard_axioms TopologyByExample.BookIllustrations.iterated_metrics
-- jones-lemma-completely-normal: Jones's lemma for completely normal spaces
noncomputable example := @TopologyByExample.two_pow_mk_le_two_pow_mk_dense_of_completelyNormalSpace
assert_standard_axioms TopologyByExample.two_pow_mk_le_two_pow_mk_dense_of_completelyNormalSpace
-- jones-lemma-countably-paracompact: A separable space with a closed discrete subspace of size continuum is not countably paracompact
noncomputable example := @IsClosed.not_countablyParacompactSpace_of_continuum_le_mk
assert_standard_axioms IsClosed.not_countablyParacompactSpace_of_continuum_le_mk
-- k-cascade-group-finite-powers-countably-compact: Finite powers of $k$-cascade countably compact Hausdorff topological groups are countably compact
noncomputable example := @TopologyByExample.CascadeCountablyCompact.countablyCompactSpace_fin_pow_of_kCascade
assert_standard_axioms TopologyByExample.CascadeCountablyCompact.countablyCompactSpace_fin_pow_of_kCascade
-- k-omega-1-space-implies-hemicompact: Every $k_{\omega,1}$-space is hemicompact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) :
    TopologyByExample.CompactTests.Hemicompact X :=
    TopologyByExample.CompactTests.omega_hemi_of_arbitrary h1
-- k-omega-1-space-k1-hausdorff-implies-closed-retracts: A space that is a $k_{\omega,1}$-space and $k_1$-Hausdorff has closed retracts
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.ClosedRetracts X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T699 _ _ hn h1 inferInstance)
-- k-omega-1-space-k1-hausdorff-implies-locally-hausdorff: A space that is a $k_{\omega,1}$-space and $k_1$-Hausdorff is locally Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.LocallyHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T722 _ _ h1 inferInstance hn)
-- k-omega-1-space-k1-hausdorff-implies-semi-hausdorff: A space that is a $k_{\omega,1}$-space and $k_1$-Hausdorff is semi-Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.SemiHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T756 _ _ h1 inferInstance hn)
-- k-omega-1-space-kc-square-implies-closed-retracts: A space that is a $k_{\omega,1}$-space and has a KC square has closed retracts
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.KCSquare X] :
    TopologyByExample.ClosedRetracts X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T725 _ _ hn h1 inferInstance)
-- k-omega-1-space-kc-square-implies-k3-space: A space that is a $k_{\omega,1}$-space and has a KC square is a $k_3$-space
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.KCSquare X] :
    TopologyByExample.CompactTests.KThree X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T202 _ _ h1 hn inferInstance)
-- k-omega-1-space-kc-square-implies-paracompact: A space that is a $k_{\omega,1}$-space and has a KC square is paracompact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.KCSquare X] :
    ParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T768 _ _ h1 inferInstance hn)
-- k-omega-1-space-kc-square-implies-quasi-sober: A space that is a $k_{\omega,1}$-space and has a KC square is quasi-sober
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.KCSquare X] :
    QuasiSober X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T077 _ _ h1 inferInstance hn)
-- k-omega-1-space-locally-finite-implies-cardinality-at-most-c: A space that is a $k_{\omega,1}$-space and locally finite has cardinality at most $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.LocallyFiniteSpace X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T257 _ _ hn h1 inferInstance)
-- k-omega-1-space-locally-finite-implies-countable-pi-weight: A space that is a $k_{\omega,1}$-space and locally finite has countable $\pi$-weight
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.LocallyFiniteSpace X] :
    TopologyByExample.CountablePiWeight X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T256 _ _ hn h1 inferInstance)
-- k-omega-1-space-pseudometrizable-implies-hereditarily-separable: A space that is a $k_{\omega,1}$-space and pseudometrizable is hereditarily separable
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T463 _ _ hn h1 inferInstance)
-- k-omega-1-space-submetrizable-implies-pseudonormal: A space that is a $k_{\omega,1}$-space and submetrizable is pseudonormal
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T120 _ _ h1 hn inferInstance)
-- k-omega-1-space-t2-implies-functionally-hausdorff: A space that is a $k_{\omega,1}$-space and Hausdorff is functionally Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [T2Space X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T310 _ _ hn h1 inferInstance)
-- k-omega-1-space-totally-separated-implies-subparacompact: A space that is a $k_{\omega,1}$-space and totally separated is subparacompact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TotallySeparatedSpace X] :
    TopologyByExample.SubparacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T527 _ _ h1 hn inferInstance)
-- k-omega-1-space-zero-dimensional-implies-subparacompact: A space that is a $k_{\omega,1}$-space and zero-dimensional is subparacompact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [ZeroDimensionalSpace X] :
    TopologyByExample.SubparacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T073 _ _ h1 hn inferInstance)
-- k-omega-1-space-zero-dimensional-implies-weakly-infinite-dimensional: A space that is a $k_{\omega,1}$-space and zero-dimensional is weakly infinite-dimensional
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [ZeroDimensionalSpace X] :
    TopologyByExample.WeaklyInfiniteDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T406 _ _ h1 hn inferInstance)
-- k-omega-3-space-markov-rothberger-implies-ultranormal: A space that is a $k_{\omega,3}$-space and Markov Rothberger is ultranormal
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T794 _ _ h1 h2 hn)
-- k-omega-3-space-metrizable-implies-not-cardinality-2-to-c: A space that is a $k_{\omega,3}$-space and metrizable does not have cardinality equal to $2^{\mathfrak c}$
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [TopologicalSpace.MetrizableSpace X] :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T855 _ _ hn h1 inferInstance)
-- k-omega-3-space-not-totally-separated-implies-not-door: A space that is a $k_{\omega,3}$-space and not totally separated is not a door space
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) (h2 : ¬(TotallySeparatedSpace X)) :
    ¬(TopologyByExample.DoorSpace X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T142 _ _ hn h1 h2)
-- k-omega-3-space-pseudocompact-implies-omega-bounded: A space that is a $k_{\omega,3}$-space and pseudocompact is ω-bounded
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [TopologyByExample.PseudocompactSpace X] :
    ∀ s : Set X, s.Countable → IsCompact (closure s) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T175 _ _ h1 hn inferInstance)
-- k-omega-3-space-sequentially-compact-implies-compact-open-homeo-group: A space that is a $k_{\omega,3}$-space and sequentially compact has a compact-open topological homeomorphism group
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [SeqCompactSpace X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T862 _ _ hn h1 inferInstance)
-- k-omega-3-space-sigma-locally-finite-network-implies-not-cardinality-2-to-c: A space that is a $k_{\omega,3}$-space and has a σ-locally finite network does not have cardinality equal to $2^{\mathfrak c}$
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [TopologyByExample.SigmaLocallyFiniteNetwork X] :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T610 _ _ hn h1 inferInstance)
-- k-omega-3-space-strongly-zero-dimensional-implies-dim-at-most-one: A space that is a $k_{\omega,3}$-space and strongly zero-dimensional has dimension at most one
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [TopologyByExample.StronglyZeroDimensionalSpace X] :
    TopologyByExample.DimAtMostOneSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T570 _ _ hn h1 inferInstance)
-- k-omega-3-space-totally-separated-implies-finite-dimensional: A space that is a $k_{\omega,3}$-space and totally separated is finite-dimensional
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [TotallySeparatedSpace X] :
    TopologyByExample.FiniteDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T398 _ _ hn h1 inferInstance)
-- k-rothberger-zero-dimensional-implies-strongly-collectionwise-normal: A space that is k-Rothberger and zero-dimensional is strongly collectionwise normal
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .sequence X) [ZeroDimensionalSpace X] :
    TopologyByExample.StronglyCollectionwiseNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T447 _ _ h1 hn inferInstance)
-- k1-space-anticompact-t1-implies-discrete: Anticompact $T_1$ $k_1$-spaces are discrete
example (X : Type u) [TopologicalSpace X] [CompactlyCoherentSpace X] [TopologyByExample.AnticompactSpace X] [T1Space X] :
    DiscreteTopology X :=
    TopologyByExample.CompactTests.anticompact_discrete
-- k1-space-hemicompact-implies-k-omega-1-space: Hemicompact $k_1$-spaces are $k_{\omega,1}$-spaces
example (X : Type u) [TopologicalSpace X] [CompactlyCoherentSpace X] [TopologyByExample.CompactTests.Hemicompact X] :
    TopologyByExample.CompactTests.KOmega false X :=
    TopologyByExample.CompactTests.one_hemi_omega
-- k1-space-kc-square-implies-cgwh: A space that is a $k_1$-space and has a KC square is CGWH
example (X : Type u) [TopologicalSpace X] [CompactlyCoherentSpace X] [TopologyByExample.KCSquare X] :
    CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T206 _ _ hn inferInstance inferInstance)
-- k2-space-k2-hausdorff-implies-cgwh: Compactly generated $k_2$-Hausdorff spaces are CGWH
example (X : Type u) [TopologicalSpace X] [CompactlyGeneratedSpace X] [TopologyByExample.CompactTests.KTwoHausdorff X] :
    CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X :=
    TopologyByExample.CompactTests.two_k2h_cgwh
-- k2-space-strongly-kc-implies-closed-retracts: A space that is compactly generated and strongly KC has closed retracts
example (X : Type u) [TopologicalSpace X] [CompactlyGeneratedSpace X] [TopologyByExample.StronglyKCSpace X] :
    TopologyByExample.ClosedRetracts X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T200 _ _ hn inferInstance inferInstance)
-- k2-space-weak-hausdorff-implies-cgwh: Compactly generated weak Hausdorff spaces are CGWH
example (X : Type u) [TopologicalSpace X] [CompactlyGeneratedSpace X] [TopologyByExample.WeakHausdorffSpace X] :
    CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X :=
    TopologyByExample.cgwh_of_compactlyGenerated_weakHausdorff
-- k3-space-implies-t1: Every $k_3$-space is $T_1$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.KThree X] :
    T1Space X :=
    TopologyByExample.CompactTests.three_t1
-- katetov-product-not-completely-normal: The product of a space that is not perfectly normal with a space with a nontrivial convergent sequence is not completely normal
noncomputable example := @TopologyByExample.not_completelyNormalSpace_prod
assert_standard_axioms TopologyByExample.not_completelyNormalSpace_prod
-- kc-compact-open-basis-implies-zero-dimensional: KC spaces with a basis of compact open sets are zero-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSpace X] [PrespectralSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensionalSpace_of_kcSpace_of_prespectral
-- kc-implies-unique-sequential-limits: KC spaces have unique sequential limits
example (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.UniqueSequentialLimitsSpace X :=
    TopologyByExample.uniqueSequentialLimitsSpace_of_kcSpace
-- kc-space-implies-weak-hausdorff: KC spaces are weak Hausdorff
example (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.WeakHausdorffSpace X :=
    TopologyByExample.weakHausdorff_of_kc
-- l2-monotone-bounded-convergence: Monotone bounded convergence in real ℓ²
noncomputable example := @TopologyByExample.CompleteErdos.exists_limit_of_monotone_bounded
assert_standard_axioms TopologyByExample.CompleteErdos.exists_limit_of_monotone_bounded
-- lc-linearly-orderable-implies-locally-arc-connected: A space that is $LC$ and linearly orderable is locally arc connected
example (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T335 _ _ h1 h2 hn)
-- lc-monotonically-normal-implies-locally-arc-connected: A space that is $LC$ and monotonically normal is locally arc connected
example (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [TopologyByExample.MonotonicallyNormalSpace X] :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T470 _ _ h1 hn inferInstance)
-- lc-moore-space-implies-locally-arc-connected: A space that is $LC$ and a Moore space is locally arc connected
example (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [TopologyByExample.Develop.Moore X] :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T653 _ _ h1 hn inferInstance)
-- lc-noncompact-zero-dim-2nd-t1-no-iso-implies-group: Locally compact non-compact crowded zero-dimensional second-countable T1 spaces admit a group structure
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] (h2 : ¬(CompactSpace X)) [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h6 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.PolishSpaces.locallyCompact_not_compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_admitsTopologicalGroupStructure h2 h6
-- lc-one-implies-locally-path-connected: $LC^1$ spaces are locally path connected
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LCOne (X)) :
    LocallyPathConnectedSpace X :=
    TopologyByExample.LocalHomotopy.local_of_one h1
-- lc-totally-disconnected-implies-submetrizable: A space that is $LC$ and totally disconnected is submetrizable
example (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [TotallyDisconnectedSpace X] :
    TopologyByExample.SubmetrizableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T638 _ _ h1 hn inferInstance)
-- lc-totally-path-disconnected-implies-locally-countable: A space that is $LC$ and totally path disconnected is locally countable
example (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.LocallyCountableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T339 _ _ h1 hn inferInstance)
-- lc-totally-path-disconnected-implies-para-lindelof: A space that is $LC$ and totally path disconnected is para-Lindelöf
example (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.ParaLindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T535 _ _ h1 hn inferInstance)
-- lc-totally-separated-implies-b-space: A space that is $LC$ and totally separated is a $B$-space
example (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [TotallySeparatedSpace X] :
    TopologyByExample.BSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T317 _ _ hn h1 inferInstance)
-- lc-zero-dimensional-implies-baire: A space that is $LC$ and zero-dimensional is a Baire space
example (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [ZeroDimensionalSpace X] :
    BaireSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T100 _ _ hn h1 inferInstance)
-- lexicographic-product-first-countable: A lexicographic product of densely ordered first countable linear orders, the second with least and greatest elements, is first countable
noncomputable example := @TopologyByExample.ProdLex.firstCountableTopology
assert_standard_axioms TopologyByExample.ProdLex.firstCountableTopology
-- limit-point-compact-implies-countable-extent: Limit point compact spaces have countable extent
example (X : Type u) [TopologicalSpace X] (h1 : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.countableExtent_of_limitPointCompact h1
-- lindelof-countably-paracompact-implies-paracompact: Countably paracompact Lindelöf spaces are paracompact
example (X : Type u) [TopologicalSpace X] [LindelofSpace X] [TopologyByExample.CountablyParacompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace
-- lindelof-implies-para-lindelof: Lindelöf spaces are para-Lindelöf
example (X : Type u) [TopologicalSpace X] [LindelofSpace X] :
    TopologyByExample.ParaLindelofSpace X :=
    TopologyByExample.para_of_lindelof
-- lindelof-separable-locally-metrizable-implies-second-countable: Lindelöf separable locally metrizable spaces are second countable
example (X : Type u) [TopologicalSpace X] [LindelofSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.LocallyMetrizableSpace X] :
    SecondCountableTopology X :=
    TopologyByExample.LocalMore.second_of_local
-- lindelof-weakly-locally-compact-implies-sigma-compact: Weakly locally compact Lindelöf spaces are σ-compact
example (X : Type u) [TopologicalSpace X] [LindelofSpace X] [WeaklyLocallyCompactSpace X] :
    SigmaCompactSpace X :=
    TopologyByExample.sigmaCompactSpace_of_lindelofSpace_of_weaklyLocallyCompactSpace
-- linearly-orderable-countably-compact-implies-sequentially-compact: Countably compact linearly orderable spaces are sequentially compact
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [CountablyCompactSpace X] :
    SeqCompactSpace X :=
    TopologyByExample.seqCompactSpace_of_exists_linearOrder h1
-- linearly-orderable-implies-completely-normal: Linearly orderable spaces are completely normal
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    CompletelyNormalSpace X :=
    by obtain ⟨o, h⟩ := h1; exact @OrderTopology.completelyNormalSpace X o _ h
-- linearly-orderable-implies-countably-metacompact: Linearly orderable spaces are countably metacompact
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.CountablyMetacompactSpace X :=
    by obtain ⟨o, h⟩ := h1; exact @TopologyByExample.OrderTopology.countablyMetacompactSpace X _ o h
-- linearly-orderable-implies-locally-orderable: Linearly orderable spaces are locally orderable
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.LocallyOrderableSpace X :=
    TopologyByExample.LocallyOrderableSpace.of_orderable h1
-- linearly-orderable-implies-t2: Linearly orderable spaces are Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    T2Space X :=
    TopologyByExample.t2Space_of_exists_linearOrder h1
-- linearly-orderable-implies-torsion-free-fundamental-group: Every linearly orderable space has torsion-free fundamental groups
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X :=
    TopologyByExample.linearlyOrderable_torsionFreeFundamentalGroup h1
-- linearly-orderable-perfectly-normal-implies-first-countable: Perfectly normal linearly orderable spaces are first countable
example (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    FirstCountableTopology X :=
    TopologyByExample.firstCountable_of_linearlyOrderable_perfectlyNormal h2
-- linearly-orderable-rigid-implies-totally-path-disconnected: Rigid linearly orderable spaces are totally path disconnected
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [TopologyByExample.RigidSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact TopologyByExample.totallyPathDisconnectedSpace_of_rigidSpace
-- locally-arc-connected-zero-dimensional-implies-ultranormal: A space that is locally arc connected and zero-dimensional is ultranormal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] [ZeroDimensionalSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T299 _ _ inferInstance hn inferInstance)
-- locally-compact-implies-core-compact: Locally compact spaces are core-compact
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] :
    TopologyByExample.CoreCompactSpace X :=
    TopologyByExample.coreCompactSpace_of_locallyCompactSpace
-- locally-compact-locally-connected-locally-hausdorff-implies-compact-open-homeo-group: Compact-open inversion under local Hausdorffness
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [LocallyConnectedSpace X] [TopologyByExample.LocallyHausdorffSpace X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.compactOpen_of_locallyHausdorff
-- locally-compact-locally-hausdorff-implies-strongly-choquet: A compact neighbourhood strategy in locally Hausdorff spaces
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [TopologyByExample.LocallyHausdorffSpace X] :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.StronglyChoquetSpace.local_hausdorff
-- locally-compact-t2-punctiform-implies-totally-disconnected: Locally compact Hausdorff punctiform spaces are totally disconnected
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [T2Space X] [TopologyByExample.PunctiformSpace X] :
    TotallyDisconnectedSpace X :=
    TopologyByExample.PolishSpaces.locallyCompact_t2_punctiform_totallyDisconnected
-- locally-connected-nested-subcontinua-degenerate: Local connectedness and nested subcontinua
noncomputable example := @TopologyByExample.HasNestedSubcontinua.subsingleton_of_locallyConnected
assert_standard_axioms TopologyByExample.HasNestedSubcontinua.subsingleton_of_locallyConnected
-- locally-connected-zero-dimensional-implies-extremally-disconnected: Locally connected zero-dimensional spaces are extremally disconnected
example (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] :
    ExtremallyDisconnected X :=
    TopologyByExample.LocalBaseBounds.extremallyDisconnected
-- locally-connected-zero-dimensional-separable-implies-second-countable: Locally connected zero-dimensional separable spaces are second countable
example (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] [TopologicalSpace.SeparableSpace X] :
    SecondCountableTopology X :=
    TopologyByExample.HarvestedImplications.secondCountable_of_locallyConnected_zeroDimensional_separable
-- locally-contractible-implies-lc: Locally contractible spaces are $LC$
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LocalContractible (X)) :
    LocallyContractibleSpace (X) :=
    TopologyByExample.LocalHomotopy.lc_of_local h1
-- locally-contractible-implies-locally-simply-connected: Locally contractible spaces are locally simply connected
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LocalContractible (X)) :
    TopologyByExample.LocalHomotopy.LocalSimple (X) :=
    TopologyByExample.LocalHomotopy.simple_of_local h1
-- locally-contractible-implies-weakly-locally-contractible: Locally contractible spaces are weakly locally contractible
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LocalContractible (X)) :
    TopologyByExample.LocalHomotopy.WeakLocalContractible (X) :=
    TopologyByExample.LocalHomotopy.weak_of_local h1
-- locally-countable-first-countable-regular-t2-implies-locally-metrizable: Locally countable first countable regular Hausdorff spaces are locally metrizable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyCountableSpace X] [FirstCountableTopology X] [RegularSpace X] [T2Space X] :
    TopologyByExample.LocallyMetrizableSpace X :=
    TopologyByExample.LocallyMetrizableSpace.of_locally_countable
-- locally-countable-locally-metrizable-implies-locally-orderable: Locally countable locally metrizable spaces are locally orderable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyCountableSpace X] [TopologyByExample.LocallyMetrizableSpace X] :
    TopologyByExample.LocallyOrderableSpace X :=
    TopologyByExample.LocallyOrderableSpace.of_countable_metrizable
-- locally-countable-no-nontrivial-convergent-sequence-implies-anticompact: Locally countable spaces with no nontrivial convergent sequence are anticompact
example (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) [TopologyByExample.LocallyCountableSpace X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.SatN.anticompactSpace_of_locallyCountableSpace h1
-- locally-countable-p-space-implies-alexandrov: Locally countable P-spaces are Alexandrov
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyCountableSpace X] [TopologyByExample.PSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.LocallyCountableSpace.alexandrovDiscrete
-- locally-countable-paracompact-implies-sigma-locally-finite-network: Locally countable paracompact spaces have a σ-locally finite network
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyCountableSpace X] [ParacompactSpace X] :
    TopologyByExample.SigmaLocallyFiniteNetwork X :=
    TopologyByExample.SatN.sigmaLocallyFiniteNetwork_of_paracompactSpace
-- locally-embedded-arc-connected-implies-t1: Spaces locally connected by embedded arcs are $T_1$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyArcConnectedSpace X] :
    T1Space X :=
    TopologyByExample.EmbeddedArcs.local_t1
-- locally-embedded-arc-connected-ultraparacompact-implies-radial: A space that is locally connected by embedded arcs and ultraparacompact is radial
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyArcConnectedSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.RadialSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T382 _ _ inferInstance hn inferInstance)
-- locally-embedded-arc-connected-ultraparacompact-implies-urysohn: A space that is locally connected by embedded arcs and ultraparacompact is Urysohn
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyArcConnectedSpace X] [TopologyByExample.UltraparacompactSpace X] :
    T25Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T174 _ _ inferInstance inferInstance hn)
-- locally-euclidean-connected-implies-locally-n-euclidean: Connected locally Euclidean spaces have a common dimension
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable false X) [PreconnectedSpace X] :
    TopologyByExample.LocalModels.Fixed false X :=
    TopologyByExample.LocalModels.fixedConnected h1
-- locally-euclidean-half-space-lindelof-implies-countable-dimensional: Lindelöf spaces with Euclidean half-space charts are countable-dimensional
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable true X) [LindelofSpace X] :
    TopologyByExample.CountableDimensionalSpace X :=
    TopologyByExample.LocalModels.countableDimensional_of_half h1
-- locally-euclidean-implies-locally-euclidean-half-space: Euclidean charts give half-space charts
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable false X) :
    TopologyByExample.LocalModels.Variable true X :=
    TopologyByExample.LocalModels.Variable.withBoundary h1
-- locally-euclidean-sigma-relatively-compact-implies-sigma-locally-compact: A space that is locally Euclidean and σ-relatively compact is σ-locally compact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable false X) [TopologyByExample.CoverGames.SigmaRelative X] :
    SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T487 _ _ h1 hn inferInstance)
-- locally-finite-implies-alexandrov: Locally finite spaces are Alexandrov
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.LocallyFiniteSpace.alexandrov
-- locally-finite-implies-anticompact: Locally finite spaces are anticompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.LocallyFiniteSpace.anticompact
-- locally-finite-implies-sigma-locally-finite-k-network: Locally finite spaces have a locally finite k-network
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] :
    TopologyByExample.SigmaLocallyFiniteKNetwork X :=
    TopologyByExample.LocallyFiniteSpace.sigmaK
-- locally-half-line-markov-menger-implies-sigma-compact: A space that is locally a Euclidean half-line and Markov Menger is σ-compact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h2 : TopologyByExample.CoverGames.Wins .point .fin .current X) :
    SigmaCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T303 _ _ h1 h2 hn)
-- locally-hausdorff-implies-quasi-sober: Locally Hausdorff spaces are quasi-sober
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyHausdorffSpace X] :
    QuasiSober X :=
    TopologyByExample.LocallyHausdorffSpace.quasiSober
-- locally-injective-final-locally-arc-connected: Local arc connectedness for final topologies given by locally injective maps
noncomputable example := @TopologyByExample.locallyInjectivelyPathConnectedSpace_of_final
assert_standard_axioms TopologyByExample.locallyInjectivelyPathConnectedSpace_of_final
-- locally-metrizable-implies-first-countable: Locally metrizable spaces are first countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyMetrizableSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.LocallyMetrizableSpace.first_countable
-- locally-n-euclidean-half-space-markov-rothberger-implies-polish: A space that is locally an $n$-dimensional Euclidean half-space and Markov Rothberger is Polish
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T761 _ _ h1 h2 hn)
-- locally-n-euclidean-half-space-markov-rothberger-implies-second-countable: A space that is locally an $n$-dimensional Euclidean half-space and Markov Rothberger is second countable
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    SecondCountableTopology X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T742 _ _ h1 h2 hn)
-- locally-n-euclidean-half-space-markov-rothberger-implies-semiregular: A space that is locally an $n$-dimensional Euclidean half-space and Markov Rothberger is semiregular
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.SemiregularSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T514 _ _ h1 h2 hn)
-- locally-n-euclidean-half-space-ultraparacompact-implies-totally-separated: A space that is locally an $n$-dimensional Euclidean half-space and ultraparacompact is totally separated
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) [TopologyByExample.UltraparacompactSpace X] :
    TotallySeparatedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T350 _ _ h1 hn inferInstance)
-- locally-n-euclidean-implies-locally-n-euclidean-half-space: Euclidean charts give half-space charts in the same dimension
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) :
    TopologyByExample.LocalModels.Fixed true X :=
    TopologyByExample.LocalModels.Fixed.withBoundary h1
-- locally-n-euclidean-markov-k-rothberger-implies-k-omega-1-space: A space that is locally $n$-Euclidean and Markov k-Rothberger is a $k_{\omega,1}$-space
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) (h2 : TopologyByExample.CoverGames.Wins .compact .one .current X) :
    TopologyByExample.CompactTests.KOmega false X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T863 _ _ hn h1 h2)
-- locally-n-euclidean-scattered-implies-b-space: A space that is locally $n$-Euclidean and scattered is a $B$-space
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.BSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T481 _ _ hn h1 inferInstance)
-- locally-n-euclidean-strategically-rothberger-implies-totally-path-disconnected: A space that is locally $n$-Euclidean and strategically Rothberger is totally path disconnected
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) (h2 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T788 _ _ h1 h2 hn)
-- locally-one-euclidean-implies-locally-n-euclidean: Locally 1-Euclidean spaces are locally n-Euclidean
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X ℝ) :
    TopologyByExample.LocalModels.Fixed false X :=
    TopologyByExample.LocalModels.real_fixed h1
-- locally-one-euclidean-menger-implies-sigma-compact: A space that is locally 1-Euclidean and Menger is σ-compact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X ℝ) (h2 : TopologyByExample.CoverGames.Wins .point .fin .sequence X) :
    SigmaCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T605 _ _ h1 h2 hn)
-- locally-orderable-regular-connected-implies-locally-connected: Connected regular locally orderable spaces are locally connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyOrderableSpace X] [RegularSpace X] [PreconnectedSpace X] :
    LocallyConnectedSpace X :=
    TopologyByExample.LocallyOrderableSpace.connectedLocal
-- locally-path-connected-charts: Charts in a locally path connected space give local path connectedness
noncomputable example := @TopologyByExample.LocalModels.Charts.locally_path_connected
assert_standard_axioms TopologyByExample.LocalModels.Charts.locally_path_connected
-- locally-path-connected-implies-open-path-components: Locally path connected spaces have open path components
example (X : Type u) [TopologicalSpace X] [LocallyPathConnectedSpace X] :
    TopologyByExample.LocalHomotopy.OpenPathComponents (X) :=
    TopologyByExample.LocalHomotopy.paths_of_local
-- locally-pseudometrizable-implies-quasi-sober: Quasi-sobriety from local pseudometrizability
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyPseudoMetrizableSpace X] :
    QuasiSober X :=
    TopologyByExample.quasiSober_of_local_pseudo
-- locally-pseudometrizable-p-space-implies-ultranormal: A space that is locally pseudometrizable and a P-space is ultranormal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyPseudoMetrizableSpace X] [TopologyByExample.PSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T844 _ _ inferInstance inferInstance hn)
-- locally-pseudometrizable-r1-paracompact-implies-pseudometrizable: Pseudometrization from local pseudometrics
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyPseudoMetrizableSpace X] [R1Space X] [ParacompactSpace X] :
    TopologicalSpace.PseudoMetrizableSpace X :=
    TopologyByExample.Smirnov.pseudo
-- locally-pseudometrizable-weakly-locally-compact-implies-baire: Weakly locally compact locally pseudometrizable spaces are Baire spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyPseudoMetrizableSpace X] [WeaklyLocallyCompactSpace X] :
    BaireSpace X :=
    TopologyByExample.SatK.baireSpace_of_locallyPseudoMetrizable
-- locally-relatively-compact-ultraconnected-implies-compact: Every locally relatively compact ultraconnected space is compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyRelativelyCompactSpace X] [TopologyByExample.UltraconnectedSpace X] :
    CompactSpace X :=
    TopologyByExample.SizeThreeGapResolutions.compactSpace_of_locallyRelativelyCompact_ultraconnected
-- lower-set-completely-normal: A lower set topology on a linear order is completely normal
noncomputable example := @Topology.IsLowerSet.completelyNormalSpace
assert_standard_axioms Topology.IsLowerSet.completelyNormalSpace
-- lower-set-normal: A lower set topology on an upward directed preorder is normal
noncomputable example := @Topology.IsLowerSet.normalSpace
assert_standard_axioms Topology.IsLowerSet.normalSpace
-- markov-k-menger-implies-strategically-k-menger: Markov k-Menger spaces are strategically k-Menger
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .current X) :
    TopologyByExample.CoverGames.Wins .compact .fin .history X :=
    TopologyByExample.CoverGames.Wins.strategic h1
-- markov-k-rothberger-implies-hemicompact: A space that is Markov k-Rothberger is hemicompact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .current X) :
    TopologyByExample.CompactTests.Hemicompact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k1_2 _ _ h1 hn)
-- markov-menger-implies-2-markov-menger: Markov Menger spaces are 2-Markov Menger
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .current X) :
    TopologyByExample.CoverGames.Wins .point .fin .two X :=
    TopologyByExample.CoverGames.Wins.two h1
-- markov-rothberger-point-targets: Point targets for the Rothberger game
noncomputable example := @TopologyByExample.CoverGames.pointTargets
assert_standard_axioms TopologyByExample.CoverGames.pointTargets
-- menger-not-hurewicz-real-example: A Menger non-Hurewicz real set of size d
noncomputable example := @TopologyByExample.ScaleSets.exists_real_menger_not_hurewicz_cardinal_d
assert_standard_axioms TopologyByExample.ScaleSets.exists_real_menger_not_hurewicz_cardinal_d
-- menger-submetrizable-implies-not-cardinality-2-to-c: A space that is Menger and submetrizable does not have cardinality equal to $2^{\mathfrak c}$
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .sequence X) [TopologyByExample.SubmetrizableSpace X] :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T450 _ _ hn h1 inferInstance)
-- menger-totally-separated-implies-van-douwen-d-space: A space that is Menger and totally separated is a D-space in the sense of van Douwen
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .sequence X) [TotallySeparatedSpace X] :
    TopologyByExample.VanDouwenDSpace (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T678 _ _ h1 inferInstance hn)
-- metacompact-countably-compact-implies-compact: Metacompact countably compact spaces are compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.MetacompactSpace X] [CountablyCompactSpace X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_metacompactSpace_of_countablyCompactSpace
-- metric-products-paracompactness-criterion: Paracompactness of products of metrizable spaces
noncomputable example := @TopologyByExample.paracompactSpace_pi_iff_countable_noncompact
assert_standard_axioms TopologyByExample.paracompactSpace_pi_iff_countable_noncompact
-- metrizable-implies-first-countable: Metrizable spaces are first countable
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    FirstCountableTopology X :=
    inferInstance
-- metrizable-implies-monotonically-normal: Metrizable spaces are monotonically normal
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.MonotonicallyNormalSpace X :=
    TopologyByExample.monotoneNormal_of_metrizable
-- metrizable-implies-perfectly-normal: Metrizable spaces are perfectly normal
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    PerfectlyNormalSpace X :=
    inferInstance
-- metrizable-implies-regular: Metrizable spaces are regular
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    RegularSpace X :=
    inferInstance
-- metrizable-implies-sigma-locally-finite-base: Metrizable spaces have sigma-locally finite bases
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
    TopologyByExample.sigmaLocallyFiniteBase_of_metrizableSpace
-- monotonically-normal-closed-shrinking: Closed shrinkings of increasing open covers in monotonically normal spaces
noncomputable example := @TopologyByExample.MonotonicallyNormalSpace.closed_shrinking
assert_standard_axioms TopologyByExample.MonotonicallyNormalSpace.closed_shrinking
-- monotonically-normal-omega-rothberger-implies-fully-t4: A space that is monotonically normal and ω-Rothberger is fully T₄
example (X : Type u) [TopologicalSpace X] [TopologyByExample.MonotonicallyNormalSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.FullyT4Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T804 _ _ hn inferInstance h2)
-- monotonically-normal-omega-rothberger-implies-totally-path-disconnected: A space that is monotonically normal and ω-Rothberger is totally path disconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.MonotonicallyNormalSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T625 _ _ inferInstance h2 hn)
-- nested-subcontinua-paths-constant: Nested subcontinua force paths to be constant
noncomputable example := @TopologyByExample.HasNestedSubcontinua.totallyPathDisconnectedSpace
assert_standard_axioms TopologyByExample.HasNestedSubcontinua.totallyPathDisconnectedSpace
-- no-circle-connected-sets-contain-arcs: Connected subsets contain their endpoint arcs
noncomputable example := @TopologyByExample.NoSimpleClosedCurve.arc_subset_of_isPreconnected
assert_standard_axioms TopologyByExample.NoSimpleClosedCurve.arc_subset_of_isPreconnected
-- no-closed-point-implies-collectionwise-hausdorff: Spaces without closed points are collectionwise Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.HasClosedPoint X)) :
    TopologyByExample.CollectionwiseHausdorffSpace X :=
    TopologyByExample.collectionwiseHausdorff_of_no_closed_point h1
-- no-closed-point-implies-limit-point-compact: Spaces without closed points are limit point compact
example (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.HasClosedPoint X)) :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.limitPointCompact_of_no_closedPoint h1
-- noetherian-countable-k-network-implies-second-countable: Noetherian spaces with a countable $k$-network are second countable
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.CountableKNetwork X] :
    SecondCountableTopology X :=
    TopologyByExample.secondCountable_of_noetherian_network
-- noetherian-d-space-first-countable-implies-countable: First-countable Noetherian $d$-spaces are countable
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.DSpace X] [FirstCountableTopology X] :
    Countable X :=
    TopologyByExample.HarvestedImplications.countable_of_noetherian_dSpace_firstCountable
-- noetherian-has-generic-point-t0-implies-fixed-point-property: Noetherian $T_0$ spaces with a generic point have the fixed point property
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.HasGenericPoint X] [T0Space X] :
    TopologyByExample.FixedPointProperty X :=
    TopologyByExample.fixedPoint_of_noetherian_generic
-- noetherian-implies-basically-disconnected: Noetherian spaces are basically disconnected
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
    TopologyByExample.basicallyDisconnected_noetherian
-- noetherian-implies-compact-open-basis: Noetherian spaces have a basis of compact open sets
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    PrespectralSpace X :=
    inferInstance
-- noetherian-implies-compact-open-homeo-group: The compact-open homeomorphism group of a Noetherian space
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.compactOpen_of_noetherian
-- noetherian-implies-hereditarily-paracompact: Noetherian spaces are hereditarily paracompact
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.hereditarilyParacompactSpace_of_noetherianSpace
-- noetherian-implies-omega-rothberger: Every Noetherian space is ω-Rothberger
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.CoverGames.Wins .omega .one .sequence X :=
    TopologyByExample.CoverGames.noetherian_omega
-- noetherian-semiregular-implies-finitely-many-open-sets: Noetherian semiregular spaces have finitely many open sets
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.SemiregularSpace X] :
    Finite (TopologicalSpace.Opens X) :=
    TopologicalSpace.NoetherianSpace.finite_opens_of_semiregularSpace
-- noetherian-unique-sequential-limits-implies-finite: Noetherian spaces with unique sequential limits are finite
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    Finite X :=
    TopologyByExample.NoetherianValues.finite
-- nonempty-subsingleton-implies-fixed-point-property: Every one-point space has the fixed-point property
example (X : Type u) [TopologicalSpace X] [Subsingleton X] [Nonempty X] :
    TopologyByExample.FixedPointProperty X :=
    TopologyByExample.PolishSpaces.nonempty_subsingleton_fixedPointProperty
-- nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero: Nonempty totally path disconnected spaces cannot have vanishing Euler characteristic
example (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [Nonempty X] :
    ¬(TopologyByExample.EulerCharacteristicZeroSpace X) :=
    TopologyByExample.TotallyPathDisconnectedSpace.not_eulerCharacteristicZeroSpace
-- nonempty-unique-path-class-implies-simply-connected: A nonempty space with a unique path class for each pair of points is simply connected
example (X : Type u) [TopologicalSpace X] (h1 : IsEmpty X ∨ SimplyConnectedSpace X) (h2 : ¬(IsEmpty X)) :
    SimplyConnectedSpace X :=
    TopologyByExample.simplyConnectedSpace_of_uniquePathClass h1 h2
-- nonempty-zero-dimensional-implies-not-euler-characteristic-zero: Nonempty zero-dimensional spaces cannot have vanishing Euler characteristic
example (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] [Nonempty X] :
    ¬(TopologyByExample.EulerCharacteristicZeroSpace X) :=
    TopologyByExample.LocalHomotopy.noEulerZero_of_zeroDimensional
-- normal-gdelta-space-implies-perfectly-normal: Normal $G_\delta$ spaces are perfectly normal
example (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.GDeltaSpace X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.GDeltaSpace.perfectlyNormal
-- normal-hausdorff-not-countably-paracompact-implies-dowker: Every normal Hausdorff space failing countable paracompactness is a Dowker space
example (X : Type u) [TopologicalSpace X] (h1 : NormalSpace X ∧ T2Space X) (h2 : ¬(TopologyByExample.CountablyParacompactSpace X)) :
    TopologyByExample.DowkerSpace (X) :=
    TopologyByExample.DowkerSpace.of_normal h1 h2
-- normal-hausdorff-p-space-implies-ultranormal: A space that is normal Hausdorff and a P-space is ultranormal
example (X : Type u) [TopologicalSpace X] (h1 : NormalSpace X ∧ T2Space X) [TopologyByExample.PSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T318 _ _ h1 inferInstance hn)
-- normal-hausdorff-submetacompact-below-measurable-implies-realcompact: Realcompactness from normality and submetacompactness
example (X : Type u) [TopologicalSpace X] (h1 : NormalSpace X ∧ T2Space X) [TopologyByExample.SubmetacompactSpace X] [TopologyByExample.BelowMeasurable X] :
    TopologyByExample.RealcompactSpace X :=
    TopologyByExample.PiReal4.real_of_submeta h1
-- normal-paracompact-implies-shrinking: Normal paracompact spaces are shrinking
example (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.ShrinkingSpace X :=
    TopologyByExample.shrinking_of_normal_paracompact
-- normal-paracompact-implies-subparacompact: Normal paracompact spaces are subparacompact
example (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.SubparacompactSpace X :=
    TopologyByExample.NetworkPairs.subpara_normal
-- normal-product-convergent-sequence: A convergent sequence in a normal product forces countable paracompactness
noncomputable example := @TopologyByExample.countablyParacompactSpace_of_normalSpace_prod_of_tendsto
assert_standard_axioms TopologyByExample.countablyParacompactSpace_of_normalSpace_prod_of_tendsto
-- normal-products-countably-compact-factors: The countable compactness obstruction for normal products
noncomputable example := @TopologyByExample.countable_non_countablyCompact_factors_of_normal_pi
assert_standard_axioms TopologyByExample.countable_non_countablyCompact_factors_of_normal_pi
-- normal-strongly-connected-implies-ultranormal: Normal strongly connected spaces are ultranormal
example (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.UltranormalSpace X :=
    TopologyByExample.SatM.ultranormalSpace_of_normal_stronglyConnected
-- not-at-least-three-points-implies-collectionwise-hausdorff: Spaces with at most two points are collectionwise Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : ¬(3 ≤ Cardinal.mk X)) :
    TopologyByExample.CollectionwiseHausdorffSpace X :=
    TopologyByExample.CollectionwiseHausdorffSpace.of_small h1
-- not-cardinality-c-topological-manifold-with-boundary-implies-strongly-locally-homogeneous: A space that does not have cardinality equal to $\mathfrak{c}$ and is a topological manifold with boundary is strongly locally homogeneous
example (X : Type u) [TopologicalSpace X] (h1 : ¬(Cardinal.mk X = Cardinal.continuum)) (h2 : TopologyByExample.LocalModels.Manifold true X) :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T002 _ _ h1 hn h2)
-- not-ch-cardinality-aleph-one-regular-hausdorff-implies-finite-fundamental-group: Under failure of CH, a space that has cardinality equal to $\aleph_1$ and is regular Hausdorff has a finite fundamental group
example (a1 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph 1) (h2 : RegularSpace X ∧ T2Space X) :
    TopologyByExample.FiniteFundamentalGroupSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T012 _ _ a1 h1 hn h2)
-- not-ch-cardinality-aleph-one-t2-implies-torsion-free-fundamental-group: Under failure of CH, a space that has cardinality equal to $\aleph_1$ and is Hausdorff has a torsion-free fundamental group
example (a1 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph 1) [T2Space X] :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T009 _ _ a1 h1 inferInstance hn)
-- not-ch-cardinality-aleph-one-t2-implies-trivial-first-homology: Under failure of CH, a space that has cardinality equal to $\aleph_1$ and is Hausdorff has trivial first homology
example (a1 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph 1) [T2Space X] :
    TopologyByExample.TrivialFirstHomologySpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T011 _ _ a1 h1 inferInstance hn)
-- not-d-space-not-dispersion-free-implies-locally-contractible: A space that is not a $d$-space and has a dispersion point is locally contractible
example (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.DSpace X)) (h2 : ¬(¬ TopologyByExample.HasDispersionPoint X)) :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T096 _ _ h1 h2 hn)
-- not-dispersion-free-k-omega-3-space-implies-locally-contractible: A space that has a dispersion point and is a $k_{\omega,3}$-space is locally contractible
example (X : Type u) [TopologicalSpace X] (h1 : ¬(¬ TopologyByExample.HasDispersionPoint X)) (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T753 _ _ h1 h2 hn)
-- not-has-closed-point-implies-limit-point-compact: Spaces without closed points are limit point compact
example (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.HasClosedPoint X)) :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.limitPointCompact_of_no_closed_point h1
-- not-has-closed-point-van-douwen-d-space-implies-lc-one: A space that has no closed point and is a D-space in the sense of van Douwen is $LC^1$
example (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.HasClosedPoint X)) (h2 : TopologyByExample.VanDouwenDSpace (X)) :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T696 _ _ h1 hn h2)
-- not-has-nontrivial-convergent-sequence-sequentially-compact-implies-k-menger: A space that has no nontrivial convergent sequence and is sequentially compact is k-Menger
example (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) [SeqCompactSpace X] :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T613 _ _ h1 hn inferInstance)
-- not-omega-rothberger-uniquely-homogeneous-implies-t0: A space that is not ω-Rothberger and is uniquely homogeneous is T₀
example (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X)) [TopologyByExample.UniquelyHomogeneousSpace X] :
    T0Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T324 _ _ h1 hn inferInstance)
-- not-separable-implies-countable-dense-homogeneous: Non-separable spaces are vacuously countable dense homogeneous
example (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologicalSpace.SeparableSpace X)) :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    TopologyByExample.not_separable_countableDenseHomogeneous h1
-- not-t1-biconnected-not-dispersion-implies-has-generic-point: Non-T₁ biconnected spaces without a dispersion point have a generic point
example (X : Type u) [TopologicalSpace X] (h1 : ¬(T1Space X)) [TopologyByExample.BiconnectedSpace X] (h3 : ¬(TopologyByExample.HasDispersionPoint X)) :
    TopologyByExample.HasGenericPoint X :=
    TopologyByExample.BiconnectedSpace.generic_of_not_t1_of_not_dispersion h1 h3
-- not-t1-biconnected-not-dispersion-locally-connected-implies-finite: Non-T₁ biconnected locally connected spaces without a dispersion point are finite
example (X : Type u) [TopologicalSpace X] (h1 : ¬(T1Space X)) [TopologyByExample.BiconnectedSpace X] (h3 : ¬(TopologyByExample.HasDispersionPoint X)) [LocallyConnectedSpace X] :
    Finite X :=
    TopologyByExample.finite_of_not_t1_biconnected_not_dispersion_locallyConnected h1 h3
-- not-t1-biconnected-not-dispersion-path-connected-implies-finite: Non-T₁ biconnected path-connected spaces without a dispersion point are finite
example (X : Type u) [TopologicalSpace X] (h1 : ¬(T1Space X)) [TopologyByExample.BiconnectedSpace X] (h3 : ¬(TopologyByExample.HasDispersionPoint X)) [TopologyByExample.PathPreconnectedSpace X] :
    Finite X :=
    TopologyByExample.finite_of_not_t1_biconnected_not_dispersion_pathConnected h1 h3
-- omega-bounded-implies-countably-compact: ω-bounded spaces are countably compact
example (X : Type u) [TopologicalSpace X] (h1 : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    CountablyCompactSpace X :=
    TopologyByExample.countablyCompactSpace_of_omegaBounded h1
-- omega-bounded-sigma-locally-finite-base-implies-k-lindelof: A space that is ω-bounded and has a σ-locally finite base is k-Lindelöf
example (X : Type u) [TopologicalSpace X] (h1 : ∀ s : Set X, s.Countable → IsCompact (closure s)) [TopologyByExample.SigmaLocallyFiniteBase X] :
    TopologyByExample.CoverGames.CountableSubcover .compact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T337 _ _ hn h1 inferInstance)
-- omega-menger-implies-omega-lindelof: ω-Menger spaces are ω-Lindelöf
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .fin .sequence X) :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    TopologyByExample.CoverGames.Wins.countable h1
-- one-point-compactification-abelian-homeomorphism-group: Commutativity of the homeomorphism group descends from the one-point compactification
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.AbelianHomeomorphismGroup (OnePoint X)) → (TopologyByExample.AbelianHomeomorphismGroup X)) :=
    (TopologyByExample.HomeoGroups.onePointExtension X).abelian
-- one-point-compactification-almost-discrete: The one-point compactification of an infinite discrete space is almost discrete
example (X : Type u) [TopologicalSpace X] :
    ((DiscreteTopology X) → (Finite X) ∨ (TopologyByExample.AlmostDiscreteSpace (OnePoint X))) :=
    fun hd ↦ or_iff_not_imp_left.mpr (TopologyByExample.OnePointActions.almostDiscrete hd)
-- one-point-compactification-alpha-4-reflects: One-point compactification reflects $\alpha_{4}$
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.Alpha.Space .four (OnePoint X)) → (TopologyByExample.Alpha.Space .four X)) :=
    fun h ↦ let _ := h; TopologyByExample.Alpha.onePoint
-- one-point-compactification-cardinality-2-to-c: One-point compactification preserves cardinality $2^{\mathfrak c}$
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = 2 ^ Cardinal.continuum) :
    Cardinal.mk (OnePoint X) = 2 ^ Cardinal.continuum :=
    TopologyByExample.onePoint_power_continuum h1
-- one-point-compactification-completely-normal: If a one-point compactification is completely normal, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((CompletelyNormalSpace (OnePoint X)) → (CompletelyNormalSpace X)) :=
    fun _ ↦ TopologyByExample.completelyNormalSpace_of_onePoint
-- one-point-compactification-countable-pi-character: Countable π-character passes from a one-point compactification to the space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.CountablePiCharacter (OnePoint X)) → (TopologyByExample.CountablePiCharacter X)) :=
    TopologyByExample.CountablePiCharacter.onePoint
-- one-point-compactification-countable-pi-weight: One-point compactification preserves countable $\pi$-weight
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.CountablePiWeight X) → (TopologyByExample.CountablePiWeight (OnePoint X))) :=
    TopologyByExample.CountablePiWeight.opc
-- one-point-compactification-k2-hausdorff: The one-point compactification of a Hausdorff space is $k_2$-Hausdorff
example (X : Type u) [TopologicalSpace X] :
    ((T2Space X) → (TopologyByExample.CompactTests.KTwoHausdorff (OnePoint X))) :=
    fun h ↦ @TopologyByExample.SatL.kTwoHausdorff_onePoint X _ h
-- one-point-compactification-locally-path-connected: If a one-point compactification is locally path connected, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((LocallyPathConnectedSpace (OnePoint X)) → (LocallyPathConnectedSpace X)) :=
    fun _ ↦ TopologyByExample.locallyPathConnectedSpace_of_onePoint
-- one-point-compactification-noetherian: The Noetherian property and one-point compactifications
example (X : Type u) [TopologicalSpace X] :
    ((TopologicalSpace.NoetherianSpace X) → (TopologicalSpace.NoetherianSpace (OnePoint X))) :=
    TopologyByExample.OnePointTransfers.noetherian_transfer
-- one-point-compactification-not-completely-normal: The one-point compactification of a space that is not normal is not completely normal
example (X : Type u) [TopologicalSpace X] :
    ((CompletelyNormalSpace (OnePoint X)) → (NormalSpace X)) :=
    fun h ↦ by_contra fun hn ↦ TopologyByExample.not_completelyNormalSpace_onePoint hn h
-- one-point-compactification-ordinal-space: One-point compactification preserves ordinal spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] :
    TopologyByExample.OrdinalTopologySpace (OnePoint X) :=
    TopologyByExample.OrdinalTopologySpace.onePoint inferInstance
-- one-point-compactification-punctiform-and-emb: One-point compactifications reflect punctiformity and real-line embeddability
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.PunctiformSpace (OnePoint X)) → (TopologyByExample.PunctiformSpace X)) ∧ ((TopologyByExample.EmbeddableInRealLine (OnePoint X)) → (TopologyByExample.EmbeddableInRealLine X)) :=
    ⟨fun h ↦ by let := h; exact TopologyByExample.PolishSpaces.onePoint_punctiform_of_onePoint, fun h ↦ by let := h; exact TopologyByExample.PolishSpaces.onePoint_embeddableInRealLine_of_onePoint⟩
-- one-point-compactification-radial-reflection: One-point compactification reflects radiality
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.RadialSpace (OnePoint X)) → (TopologyByExample.RadialSpace X)) :=
    fun _ ↦ TopologyByExample.CompactHausdorff.onePoint_radial_reflection
-- one-point-compactification-rigid: Rigidity descends from the one-point compactification
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.RigidSpace (OnePoint X)) → (TopologyByExample.RigidSpace X)) :=
    (TopologyByExample.HomeoGroups.onePointExtension X).rigid
-- one-point-compactification-second-countable: If a one-point compactification is second countable, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((SecondCountableTopology (OnePoint X)) → (SecondCountableTopology X)) :=
    fun _ ↦ TopologyByExample.secondCountableTopology_of_onePoint
-- one-point-compactification-separable: A one-point compactification is separable iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace (OnePoint X)) ↔ (TopologicalSpace.SeparableSpace X) :=
    TopologyByExample.separableSpace_onePoint_iff
-- one-point-compactification-sigma-compact-criterion: A T₁ space is σ-compact if the new point of its one-point compactification has a countable neighbourhood base
noncomputable example := @TopologyByExample.sigmaCompactSpace_of_isCountablyGenerated_nhds_infty
assert_standard_axioms TopologyByExample.sigmaCompactSpace_of_isCountablyGenerated_nhds_infty
-- one-point-compactification-t0: A one-point compactification is T₀ iff the space is
example (X : Type u) [TopologicalSpace X] :
    (T0Space (OnePoint X)) ↔ (T0Space X) :=
    TopologyByExample.t0Space_onePoint_iff
-- one-point-compactification-t1: A one-point compactification is T₁ iff the space is
example (X : Type u) [TopologicalSpace X] :
    (T1Space (OnePoint X)) ↔ (T1Space X) :=
    TopologyByExample.t1Space_onePoint_iff
-- one-point-compactification-totally-path-disconnected: A one-point compactification is totally path disconnected iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.TotallyPathDisconnectedSpace (OnePoint X)) ↔ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
    TopologyByExample.CoreOnePointTransfers.totallyPathDisconnectedSpace_onePoint_iff
-- one-point-compactification-weakly-infinite-dimensional: One-point compactifications preserve weak infinite-dimensionality
example (X : Type u) [TopologicalSpace X] :
    ((T2Space X) → (WeaklyLocallyCompactSpace X) → (TopologyByExample.WeaklyInfiniteDimensionalSpace X) → (TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint X))) :=
    fun ht2 hlc hwid ↦ by let := ht2; let := hlc; let := hwid; exact TopologyByExample.PolishSpaces.onePoint_weaklyInfiniteDimensional
-- one-point-compactification-well-order: The one-point compactification of a well-ordered space is the order with a greatest element added
noncomputable example := @TopologyByExample.exists_onePoint_homeomorph_withTop_of_wellFoundedLT
assert_standard_axioms TopologyByExample.exists_onePoint_homeomorph_withTop_of_wellFoundedLT
-- open-components-totally-separated-implies-not-dowker: A space that has open components and is totally separated is not a Dowker space
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenComponents (X)) [TotallySeparatedSpace X] :
    ¬(TopologyByExample.DowkerSpace (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T870 _ _ hn h1 inferInstance)
-- open-countably-metacompact-countably-compact-complement: An open countably metacompact part with countably compact complement
noncomputable example := @TopologyByExample.countablyMetacompactSpace_of_open_of_countablyCompact_compl
assert_standard_axioms TopologyByExample.countablyMetacompactSpace_of_open_of_countablyCompact_compl
-- open-extension-almost-discrete: Almost discrete open extensions
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension X)) → (DiscreteTopology X)) ∧ ((DiscreteTopology X) → (TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension X))) :=
    ⟨TopologyByExample.OpenExtension.almost_iff.mp, TopologyByExample.OpenExtension.almost_iff.mpr⟩
-- open-extension-arc-connected: The open extension of a nontrivial arc connected space is arc connected
example (X : Type u) [TopologicalSpace X] [Nontrivial X] :
    ((TopologyByExample.InjectivelyPathConnectedSpace X) → (TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.OpenExtension X))) :=
    fun _ ↦ TopologyByExample.OpenExtension.injectivelyPathConnectedSpace
-- open-extension-baire: An open extension is Baire iff the space is
example (X : Type u) [TopologicalSpace X] :
    (BaireSpace (TopologyByExample.OpenExtension X)) ↔ (BaireSpace X) :=
    TopologyByExample.OpenExtension.baireSpace_iff
-- open-extension-contains-beta-nat: An open extension preserves containing a copy of βℕ
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.ContainsBetaNat X) → (TopologyByExample.ContainsBetaNat (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.openExtension_containsBetaNat
-- open-extension-core-compact: An open extension is core-compact iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.CoreCompactSpace X) :=
    TopologyByExample.OpenExtension.coreCompactSpace_iff
-- open-extension-countably-compact: An open extension is countably compact
example (X : Type u) [TopologicalSpace X] :
    ((CountablyCompactSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.countablyCompactSpace
-- open-extension-d-space: An open extension is $d$-space iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.DSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.DSpace X) :=
    TopologyByExample.OpenExtension.dSpace_iff
-- open-extension-finite-cantor-bendixson-rank: Finite Cantor–Bendixson rank and open extensions
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FiniteCantorBendixsonRankSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.FiniteCantorBendixsonRankSpace X) :=
    TopologyByExample.OpenExtension.rank_transfer
-- open-extension-finite-homeo: An open extension has a finite homeomorphism group iff the space does
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.FiniteHomeomorphismGroup X) :=
    TopologyByExample.HomeoGroups.openExtension_finiteHomeo_iff
-- open-extension-first-countable: An open extension is first countable iff the space is
example (X : Type u) [TopologicalSpace X] :
    (FirstCountableTopology (TopologyByExample.OpenExtension X)) ↔ (FirstCountableTopology X) :=
    TopologyByExample.OpenExtension.firstCountableTopology_iff
-- open-extension-fixed-point-property: Fixed points of continuous self-maps of open extensions
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] :
    TopologyByExample.FixedPointProperty (TopologyByExample.OpenExtension X) :=
    TopologyByExample.OpenExtension.fixed_of_fpp
-- open-extension-h-space: Every open extension admits an H-space structure
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.openExtension_admitsHSpace
-- open-extension-has-isolated-point: Isolated points and open extensions
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    (TopologyByExample.HasIsolatedPoint (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.HasIsolatedPoint X) :=
    TopologyByExample.OpenExtension.isolated_iff
-- open-extension-hyperconnected: An open extension is hyperconnected iff the space is
example (X : Type u) [TopologicalSpace X] :
    (PreirreducibleSpace (TopologyByExample.OpenExtension X)) ↔ (PreirreducibleSpace X) :=
    TopologyByExample.OpenExtension.preirreducibleSpace_iff
-- open-extension-locally-relatively-compact: An open extension is locally relatively compact
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.LocallyRelativelyCompactSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.locallyRelativelyCompactSpace
-- open-extension-noetherian: An open extension is Noetherian iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension X)) ↔ (TopologicalSpace.NoetherianSpace X) :=
    TopologyByExample.OpenExtension.noetherianSpace_iff
-- open-extension-not-arc-connected-of-totally-path-disconnected: The open extension of a totally path-disconnected space is not arc connected
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.TotallyPathDisconnectedSpace X) → (TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.OpenExtension X)) → False) :=
    fun _ ↦ TopologyByExample.OpenExtension.not_injectivelyPathConnectedSpace_of_totallyPathDisconnectedSpace
-- open-extension-not-completely-regular: The open extension of a nonempty space is not completely regular
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((CompletelyRegularSpace (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_completelyRegularSpace
-- open-extension-not-open-orbits: Open extensions of nonempty spaces do not have open orbits
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension X)) → False) ∧ ((TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension X)) → False) :=
    ⟨TopologyByExample.HomeoGroups.openExtension_not_openOrbits, TopologyByExample.HomeoGroups.openExtension_not_homogeneous⟩
-- open-extension-not-t2: The open extension of a nonempty space is not Hausdorff
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((T2Space (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_t2Space
-- open-extension-p-space: The P-space property and open extensions
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.PSpace X) :=
    TopologyByExample.OpenExtension.pSpace_iff
-- open-extension-radial: Radiality and open extensions
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RadialSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.RadialSpace X) :=
    TopologyByExample.OpenExtension.radial_iff
-- open-extension-sigma-compact: An open extension is σ-compact
example (X : Type u) [TopologicalSpace X] :
    ((SigmaCompactSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.sigmaCompactSpace
-- open-extension-sigma-locally-compact: An open extension is σ-locally compact
example (X : Type u) [TopologicalSpace X] :
    ((SigmaCompactSpace (TopologyByExample.OpenExtension X) ∧ WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.sigmaCompactSpace_and_weaklyLocallyCompactSpace
-- open-extension-sigma-locally-finite-base: An open extension has a σ-locally finite base iff the space is second countable
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.OpenExtension X)) → (SecondCountableTopology X)) ∧ ((SecondCountableTopology X) → (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.OpenExtension X))) :=
    ⟨TopologyByExample.OpenExtension.sigmaLocallyFiniteBase_iff.1, TopologyByExample.OpenExtension.sigmaLocallyFiniteBase_iff.2⟩
-- open-extension-strongly-connected: An open extension is strongly connected
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.stronglyConnectedSpace
-- open-metacompact-compact-complement: An open metacompact part with compact complement
noncomputable example := @TopologyByExample.metacompactSpace_of_open_of_compact_compl
assert_standard_axioms TopologyByExample.metacompactSpace_of_open_of_compact_compl
-- open-orbits-connected-implies-homogeneous: Connected spaces with open homeomorphism orbits are homogeneous
example (X : Type u) [TopologicalSpace X] [TopologyByExample.OpenOrbitsSpace X] [PreconnectedSpace X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.HomeoGroups.openOrbits_connected_homogeneous
-- open-orbits-weakly-contractible-implies-finitely-many-orbits: A space that has open homeomorphism orbits and is weakly contractible has finitely many homeomorphism orbits
example (X : Type u) [TopologicalSpace X] [TopologyByExample.OpenOrbitsSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T694 _ _ hn inferInstance h2)
-- open-path-components-sequentially-discrete-implies-not-dowker: A space that has open path components and is sequentially discrete is not a Dowker space
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TopologyByExample.SequentiallyDiscreteSpace X] :
    ¬(TopologyByExample.DowkerSpace (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T352 _ _ hn h1 inferInstance)
-- open-path-components-totally-path-disconnected-implies-alpha-3: A space that has open path components and is totally path disconnected is $\alpha_{3}$
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.Alpha.Space .three X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T776 _ _ hn h1 inferInstance)
-- open-path-components-totally-separated-implies-compact-open-homeo-group: A space that has open path components and is totally separated has a compact-open topological homeomorphism group
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T215 _ _ hn h1 inferInstance)
-- open-path-components-totally-separated-implies-countable-dense-homogeneous: A space that has open path components and is totally separated is countable dense homogeneous
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T566 _ _ hn h1 inferInstance)
-- open-path-components-totally-separated-implies-finitely-many-orbits: A space that has open path components and is totally separated has finitely many homeomorphism orbits
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T221 _ _ hn h1 inferInstance)
-- open-path-components-totally-separated-implies-not-almost-discrete: A space that has open path components and is totally separated is not almost discrete
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    ¬(TopologyByExample.AlmostDiscreteSpace X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T703 _ _ hn h1 inferInstance)
-- open-path-components-totally-separated-implies-regular-hausdorff: A space that has open path components and is totally separated is regular Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    RegularSpace X ∧ T2Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T330 _ _ h1 hn inferInstance)
-- open-path-components-totally-separated-implies-van-douwen-d-space: A space that has open path components and is totally separated is a D-space in the sense of van Douwen
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    TopologyByExample.VanDouwenDSpace (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T679 _ _ h1 inferInstance hn)
-- open-sequentially-closed-set-traps-paths: A path cannot leave an open sequentially closed set
noncomputable example := @TopologyByExample.Joined.mem_of_isOpen_of_isSeqClosed
assert_standard_axioms TopologyByExample.Joined.mem_of_isOpen_of_isSeqClosed
-- open-subspace-countable-chain-condition: Open subspaces of spaces with the countable chain condition satisfy it
noncomputable example := @TopologyByExample.ccc_of_isOpenEmbedding
assert_standard_axioms TopologyByExample.ccc_of_isOpenEmbedding
-- open-subspace-k2: Compact generation of open subspaces
noncomputable example := @TopologyByExample.CompactTests.generated_open
assert_standard_axioms TopologyByExample.CompactTests.generated_open
-- order-interior-point-disconnects: Deleting a point between two others disconnects an ordered space
noncomputable example := @TopologyByExample.BookOrderTopology.not_isPreconnected_punctured
assert_standard_axioms TopologyByExample.BookOrderTopology.not_isPreconnected_punctured
-- order-one-on-disjoint-closed-family: An open refinement of order one on a disjoint closed family
noncomputable example := @TopologyByExample.NetworkPairs.isolate
assert_standard_axioms TopologyByExample.NetworkPairs.isolate
-- order-refinement-character: Local character under order refinement
noncomputable example := @TopologyByExample.OrderRefinement.localCharacter_le
assert_standard_axioms TopologyByExample.OrderRefinement.localCharacter_le
-- ordinal-space-gdelta-space-implies-countable: Ordinal $G_\delta$-spaces are countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] [TopologyByExample.GDeltaSpace X] :
    Countable X :=
    TopologyByExample.OrdinalTopologySpace.countable_gdelta
-- ordinal-space-implies-compact-open-basis: Ordinal spaces have a basis of compact open sets
example (X : Type u) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] :
    PrespectralSpace X :=
    TopologyByExample.OrdinalTopologySpace.compactOpenBasis
-- ordinal-space-implies-cozero-complemented: Exteriors of cozero sets in ordinal spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] :
    TopologyByExample.CozeroComplementedSpace X :=
    TopologyByExample.OrdinalTopologySpace.cozeroComplemented
-- ordinal-space-toronto-implies-discrete: Toronto ordinal spaces are discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] [TopologyByExample.TorontoSpace X] :
    DiscreteTopology X :=
    TopologyByExample.TorontoSpace.discrete_of_ordinal
-- p-eq-c-implies-tower-number-continuum: $\mathfrak{p} = \mathfrak{c}$ implies $\mathfrak{t} = \mathfrak{c}$
noncomputable example := @TopologyByExample.CardinalCharacteristics.towerNumber_eq_continuum_of_p_eq_c
assert_standard_axioms TopologyByExample.CardinalCharacteristics.towerNumber_eq_continuum_of_p_eq_c
-- p-space-connected-strongly-connected: Connected P-spaces are strongly connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [PreconnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.PSpace.stronglyConnectedSpace
-- p-space-countable-discrete: Countable T1 P-spaces are discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [Countable X] [T1Space X] :
    DiscreteTopology X :=
    TopologyByExample.PSpace.discreteTopology_of_countable
-- p-space-disjoint-unions: Disjoint unions of P-spaces are P-spaces
noncomputable example := @TopologyByExample.PSpace.sigma
assert_standard_axioms TopologyByExample.PSpace.sigma
-- p-space-finite-products: Finite products of P-spaces are P-spaces
noncomputable example := @TopologyByExample.PSpace.pi
assert_standard_axioms TopologyByExample.PSpace.pi
-- p-space-functionally-hausdorff-totally-separated: Functionally Hausdorff P-spaces are totally separated
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] :
    TotallySeparatedSpace X :=
    TopologyByExample.PSpace.totallySeparatedSpace
-- p-space-lindelof-normal: Hausdorff Lindelöf P-spaces are normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [T2Space X] [LindelofSpace X] :
    NormalSpace X :=
    TopologyByExample.PSpace.normalSpace_of_lindelofSpace
-- p-space-lindelof-subsets-closed: Lindelöf subsets of Hausdorff P-spaces are closed
noncomputable example := @TopologyByExample.PSpace.isClosed_of_isLindelof
assert_standard_axioms TopologyByExample.PSpace.isClosed_of_isLindelof
-- p-space-separable-implies-locally-connected: P-space, Separable implies Locally connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [TopologicalSpace.SeparableSpace X] :
    LocallyConnectedSpace X :=
    TopologyByExample.SeparablePSpaceLocallyConnected.locallyConnectedSpace_of_pSpace_of_separable
-- p-space-separable-implies-locally-path-connected: P-space, Separable implies Locally path connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [TopologicalSpace.SeparableSpace X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.locallyPathConnectedSpace_of_pSpace_separable
-- p-space-subspace: Subspaces of P-spaces are P-spaces
noncomputable example := @TopologyByExample.PSpace.subtype
assert_standard_axioms TopologyByExample.PSpace.subtype
-- para-lindelof-prod-discrete-right: A product with a discrete second factor preserves para-Lindelöf spaces
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.ParaLindelofSpace X) → (DiscreteTopology Y) → (TopologyByExample.ParaLindelofSpace (X × Y))) :=
    fun h h' ↦ by let := h; let := h'; exact TopologyByExample.para_prod
-- paracompact-compact-parameter: Paracompactness from a compact parameter space
noncomputable example := @TopologyByExample.paracompact_of_compact_parameter
assert_standard_axioms TopologyByExample.paracompact_of_compact_parameter
-- paracompact-hyperconnected-implies-compact: Paracompact hyperconnected spaces are compact
example (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [PreirreducibleSpace X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_paracompact_hyperconnected
-- paracompact-implies-metacompact: Paracompact implies metacompact
example (X : Type u) [TopologicalSpace X] [ParacompactSpace X] :
    TopologyByExample.MetacompactSpace X :=
    inferInstance
-- paracompact-point-closures-compact: Point closures in paracompact spaces are compact
noncomputable example := @TopologyByExample.compact_point_closure_of_paracompact
assert_standard_axioms TopologyByExample.compact_point_closure_of_paracompact
-- paracompact-regular-implies-normal: Paracompact regular spaces are normal
example (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [RegularSpace X] :
    NormalSpace X :=
    TopologyByExample.normalSpace_of_paracompactSpace_of_regularSpace
-- paracompact-t2-implies-normal: Paracompact Hausdorff spaces are normal
example (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] :
    NormalSpace X :=
    TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space
-- paracompact-t2-scattered-implies-ultranormal: Clopen separation in paracompact scattered Hausdorff spaces
example (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.UltranormalSpace X :=
    TopologyByExample.ultra_of_scattered
-- paracompact-t2-scattered-implies-zero-dimensional: Paracompact Hausdorff scattered spaces are zero-dimensional
example (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] [TopologyByExample.ScatteredSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensionalSpace_of_paracompactSpace_of_t2Space_of_scatteredSpace
-- paracompact-ultranormal-implies-ultraparacompact: Disjoint refinements from clopen separators
example (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [TopologyByExample.UltranormalSpace X] :
    TopologyByExample.UltraparacompactSpace X :=
    TopologyByExample.ultraparacompact_of_ultranormal
-- paracompact-weakly-locally-compact-implies-strongly-paracompact: Paracompact weakly locally compact spaces are strongly paracompact
example (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [WeaklyLocallyCompactSpace X] :
    TopologyByExample.StronglyParacompactSpace X :=
    TopologyByExample.strong_of_paracompact
-- partition-topology-implies-alexandrov: Partition spaces are Alexandrov
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PartitionTopologySpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.PartitionTopologySpace.alexandrov
-- partition-topology-implies-compact-open-homeo-group: Partition spaces have compact-open topological homeomorphism groups
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PartitionTopologySpace X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.PartitionTopologySpace.compactOpen
-- partition-topology-open-sets: Open sets in a partition topology are the saturated sets
noncomputable example := @TopologyByExample.PartitionTopology.isOpen_quotient_iff
assert_standard_axioms TopologyByExample.PartitionTopology.isOpen_quotient_iff
-- path-component-refinement: Refining a path component by opening local path components
noncomputable example := @TopologyByExample.LocalOrderCover.continuous_iff
assert_standard_axioms TopologyByExample.LocalOrderCover.continuous_iff
-- path-connected-not-has-nontrivial-convergent-sequence-implies-strongly-connected: Path connected, not Has a nontrivial convergent sequence implies Strongly connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence h2
-- path-dispersion-not-hyperconnected-implies-ultraconnected: Path-connected spaces with dispersion points that are not hyperconnected are ultraconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] [TopologyByExample.HasDispersionPoint X] (h3 : ¬(PreirreducibleSpace X)) :
    TopologyByExample.UltraconnectedSpace X :=
    TopologyByExample.ultraconnectedSpace_of_path_dispersion_not_preirreducible h3
-- pathless-cone-functionally-hausdorff: Uniform cones with lexicographic height and functional Hausdorffness
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.FunctionallyHausdorffSpace X) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.PathlessCone X))) ∧ ((TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.PathlessCone X)) → (TopologyByExample.FunctionallyHausdorffSpace X)) :=
    ⟨fun _ ↦ TopologyByExample.PathlessCone.functionallyHausdorffSpace, fun _ ↦ TopologyByExample.PathlessCone.functionallyHausdorffSpace_of⟩
-- pathless-cone-not-countable-chain-condition: A lexicographic cone over a nonempty space fails the countable chain condition
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((∀ S : Set (Set (TopologyByExample.PathlessCone X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → False) :=
    TopologyByExample.PathlessCone.not_countableChainCondition
-- pathless-cone-paracompact: Uniform cones with lexicographic height and paracompactness
example (X : Type u) [TopologicalSpace X] :
    (ParacompactSpace (TopologyByExample.PathlessCone X)) ↔ (ParacompactSpace X) :=
    TopologyByExample.PathlessCone.paracompactSpace_iff
-- pathless-cone-pseudocompact-reflection: Pseudocompactness of a lexicographic cone passes to its original space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.PseudocompactSpace (TopologyByExample.PathlessCone X)) → (TopologyByExample.PseudocompactSpace X)) :=
    fun h ↦ by let := h; exact TopologyByExample.PathlessCone.pseudocompactSpace_of
-- peano-continua-arc-connected: Peano continua are arc connected
noncomputable example := @TopologyByExample.Peano.injectivelyPathConnectedSpace
assert_standard_axioms TopologyByExample.Peano.injectivelyPathConnectedSpace
-- perfect-complete-metric-cantor-injection: Cantor injection into a perfect complete metric set
noncomputable example := @Perfect.exists_nat_bool_injection
assert_standard_axioms Perfect.exists_nat_bool_injection
-- perfectly-normal-implies-completely-normal: Perfectly normal spaces are completely normal
example (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
    inferInstance
-- perfectly-normal-implies-gdelta-space: Perfectly normal spaces are $G_\delta$ spaces
example (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    TopologyByExample.GDeltaSpace X :=
    TopologyByExample.GDeltaSpace.of_perfectlyNormal
-- perfectly-normal-implies-r0: Perfectly normal spaces are R₀
example (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_perfectlyNormalSpace
-- perfectly-normal-t1-implies-perfectly-normal: Every space that is perfectly normal T₁ is perfectly normal
example (X : Type u) [TopologicalSpace X] (h1 : PerfectlyNormalSpace X ∧ T1Space X) :
    PerfectlyNormalSpace X :=
    TopologyByExample.PropertyCombinations.PerfectlyNormalT1.toPerfectlyNormal h1
-- pfa-implies-ma-aleph-one: The Proper Forcing Axiom implies Martin’s axiom at $\aleph_1$
noncomputable example := @TopologyByExample.SetTheory.martinsAxiomKappa_alephOne_of_pfa
assert_standard_axioms TopologyByExample.SetTheory.martinsAxiomKappa_alephOne_of_pfa
-- pfa-tower-anticompact: Countable tightness and sequential discreteness with KC square under PFA and the tower hypothesis
example (a1 : TopologyByExample.SetTheory.PFA) (a2 : TopologyByExample.towerNumber = Cardinal.continuum) (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSquare X] [TopologyByExample.CountablyTightSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.CompactHausdorff.anticompact_of_pfa_tower_kcSquare a1 a2
-- plane-local-embedded-arcs: Local embedded arcs in a product with the plane
noncomputable example := @TopologyByExample.EmbeddedArcs.local_plane
assert_standard_axioms TopologyByExample.EmbeddedArcs.local_plane
-- point-finite-generated-topology-alexandrov: A topology generated by a point-finite family is Alexandrov
noncomputable example := @TopologyByExample.alexandrovDiscrete_generateFrom
assert_standard_axioms TopologyByExample.alexandrovDiscrete_generateFrom
-- point-in-every-closure-hyperconnected: A space with a point whose closure is the whole space is hyperconnected
noncomputable example := @TopologyByExample.preirreducibleSpace_of_forall_specializes
assert_standard_axioms TopologyByExample.preirreducibleSpace_of_forall_specializes
-- point-star-congruence: Homeomorphisms of stars of pointed copies
noncomputable example := @TopologyByExample.PointStar.congr
assert_standard_axioms TopologyByExample.PointStar.congr
-- point-star-finitely-generated-homology: Finitely generated total homology on a star forces trivial first homology on each branch
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.FinitelyGeneratedHomologySpace (TopologyByExample.PointStar X)) → (TopologyByExample.TrivialFirstHomologySpace X)) :=
    TopologyByExample.PointStar.trivial_of_fg
-- point-star-fixed-point-property: Fixed points on the star of pointed copies
example (X : Type u) [TopologicalSpace X] :
    ((T1Space X) → (TopologyByExample.FixedPointProperty X) → (TopologyByExample.FixedPointProperty (TopologyByExample.PointStar X))) :=
    fun ht hf ↦ by let := ht; let := hf; exact TopologyByExample.PointStar.fixedPoint
-- point-star-fundamental-group-at-hub: Finite generation at the hub forces trivial fundamental groups on the branches
noncomputable example := @TopologyByExample.PointStar.subsingleton_of_fg_hub
assert_standard_axioms TopologyByExample.PointStar.subsingleton_of_fg_hub
-- point-star-fundamental-group-triviality: Finite generation on a star forces trivial fundamental groups on the original space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.FinitelyGeneratedFundamentalGroupSpace (TopologyByExample.PointStar X)) → (TopologyByExample.FiniteFundamentalGroupSpace X)) ∧ ((TopologyByExample.FinitelyGeneratedFundamentalGroupSpace (TopologyByExample.PointStar X)) → (TopologyByExample.TorsionFreeFundamentalGroupSpace X)) ∧ ((TopologyByExample.FinitelyGeneratedFundamentalGroupSpace (TopologyByExample.PointStar X)) → (TopologyByExample.AbelianFundamentalGroupSpace X)) :=
    ⟨TopologyByExample.PointStar.finite_of_fg, TopologyByExample.PointStar.torsionFree_of_fg, TopologyByExample.PointStar.abelian_of_fg⟩
-- point-star-path-connected: Path connectedness of a star of pointed copies
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.PathPreconnectedSpace X) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.PointStar X))) :=
    fun h ↦ by let := h; exact ⟨TopologyByExample.PointStar.pathConnected.joined⟩
-- point-star-rationally-acyclic: Rational acyclicity of a star of pointed copies
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.RationallyAcyclicSpace X) → (TopologyByExample.RationallyAcyclicSpace (TopologyByExample.PointStar X))) :=
    fun h ↦ by let := h; exact TopologyByExample.PointStar.rational
-- pointwise-function-space-h-space: Pointwise function spaces inherit H-space structures from the codomain
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.AdmitsHSpaceStructure Y) → (TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.PointwiseFunctionSpace X Y))) :=
    TopologyByExample.PointwiseFunctionSpace.admitsHSpaceStructure
-- pointwise-function-space-reflects-urysohn: A Urysohn pointwise function space on a nonempty domain has a Urysohn target
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((T25Space (TopologyByExample.PointwiseFunctionSpace X Y)) → (T25Space Y)) :=
    TopologyByExample.PointwiseFunctionSpace.reflectT25Space
-- pointwise-function-space-t2: Pointwise function space into a Hausdorff space is Hausdorff
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((T2Space Y) → (T2Space (TopologyByExample.PointwiseFunctionSpace X Y))) :=
    TopologyByExample.PointwiseFunctionSpace.t2Space
-- polish-ultraparacompact-implies-totally-separated: A space that is Polish and ultraparacompact is totally separated
example (X : Type u) [TopologicalSpace X] (h1 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) [TopologyByExample.UltraparacompactSpace X] :
    TotallySeparatedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T500 _ _ h1 hn inferInstance)
-- preconnected-subset-clopen: A preconnected set meeting a clopen set lies in it
noncomputable example := @IsPreconnected.subset_isClopen
assert_standard_axioms IsPreconnected.subset_isClopen
-- prime-open-filters-reflect-strongly-zero-dimensional: Prime filters of open sets reflect strong zero-dimensionality on compact Hausdorff spaces
example (X : Type u) [TopologicalSpace X] :
    ((CompactSpace X) → (T2Space X) → (TopologyByExample.StronglyZeroDimensionalSpace (TopologyByExample.OpenSpectrum X)) → (TopologyByExample.StronglyZeroDimensionalSpace X)) :=
    @TopologyByExample.OpenSpectrum.stronglyZero X _
-- prime-open-filters-retraction: Compact Hausdorff spaces are retracts of spectral spaces
noncomputable example := @TopologyByExample.OpenSpectrum.retraction
assert_standard_axioms TopologyByExample.OpenSpectrum.retraction
-- prime-open-filters-spectral: The space of prime filters of open sets is spectral
example (X : Type u) [TopologicalSpace X] :
    ((SpectralSpace (TopologyByExample.OpenSpectrum X))) :=
    TopologyByExample.OpenSpectrum.spectral
-- product-abelian-fundamental-group: A product of nonempty spaces has abelian fundamental group iff both factors do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.AbelianFundamentalGroupSpace (X × Y)) ↔ (TopologyByExample.AbelianFundamentalGroupSpace X) ∧ (TopologyByExample.AbelianFundamentalGroupSpace Y) :=
    TopologyByExample.CWComplexes.prod_abelianFundamentalGroup_iff
-- product-alpha-4-reflects: $\alpha_{4}$ passes from a nonempty product to both factors
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.Alpha.Space .four (X × Y)) → (TopologyByExample.Alpha.Space .four X)) ∧ ((TopologyByExample.Alpha.Space .four (X × Y)) → (TopologyByExample.Alpha.Space .four Y)) :=
    ⟨fun h ↦ let _ := h; (TopologyByExample.Alpha.factors (Y := Y)).1, fun h ↦ let _ := h; (TopologyByExample.Alpha.factors (X := X)).2⟩
-- product-anticompact: Anticompactness and products
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.AnticompactSpace (X × Y)) ↔ (TopologyByExample.AnticompactSpace X) ∧ (TopologyByExample.AnticompactSpace Y) :=
    TopologyByExample.Factors.Product.anti_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.AnticompactSpace X] [TopologyByExample.AnticompactSpace Y] :
    TopologyByExample.AnticompactSpace (X × Y) :=
    TopologyByExample.Factors.Product.anti
-- product-arc-connected-indiscrete: A nontrivial arc connected space times an indiscrete space is arc connected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial X] :
    ((TopologyByExample.InjectivelyPathConnectedSpace X) → (IndiscreteTopology Y) → (TopologyByExample.InjectivelyPathConnectedSpace (X × Y))) :=
    fun _ _ ↦ TopologyByExample.injectivelyPathConnectedSpace_prod_indiscrete
-- product-arc-connected-ultraconnected: Nontrivial arc connectedness is preserved by an ultraconnected second factor
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.UltraconnectedSpace Y) → (TopologyByExample.InjectivelyPathConnectedSpace X) → (TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (TopologyByExample.InjectivelyPathConnectedSpace (X × Y))) :=
    fun _ _ ↦ by
  by_cases h : TopologyByExample.TotallyPathDisconnectedSpace X
  · exact Or.inl h
  · exact Or.inr
      (TopologyByExample.injectivelyPathConnectedSpace_prod_ultraconnected_of_not_totallyPathDisconnected h)
-- product-arc-connected: The product of two arc connected spaces is arc connected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.InjectivelyPathConnectedSpace X] [TopologyByExample.InjectivelyPathConnectedSpace Y] :
    TopologyByExample.InjectivelyPathConnectedSpace (X × Y) :=
    inferInstance
-- product-aspherical: A product of nonempty spaces is aspherical iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.AsphericalSpace (X × Y)) ↔ (TopologyByExample.AsphericalSpace X) ∧ (TopologyByExample.AsphericalSpace Y) :=
    TopologyByExample.CWComplexes.prod_aspherical_iff
-- product-biconnected-factors: Products of nonempty spaces reflect biconnectedness
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.BiconnectedSpace (X × Y)) → (TopologyByExample.BiconnectedSpace X)) ∧ ((TopologyByExample.BiconnectedSpace (X × Y)) → (TopologyByExample.BiconnectedSpace Y)) :=
    ⟨fun h ↦ @TopologyByExample.CoreProductTransfers.biconnectedSpace_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.CoreProductTransfers.biconnectedSpace_of_prod_right X Y _ _ _ h⟩
-- product-c-space: A product of two nonempty spaces is $C$-space iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.CSpace (X × Y)) ↔ (TopologyByExample.CSpace X) ∧ (TopologyByExample.CSpace Y) :=
    TopologyByExample.cSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.CSpace X] [TopologyByExample.CSpace Y] :
    TopologyByExample.CSpace (X × Y) :=
    inferInstance
-- product-cardinality-aleph-one-countable: A nonempty countable second factor preserves cardinality $\aleph_1$
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((Cardinal.mk X = Cardinal.aleph 1) → (Countable Y) → (IsEmpty Y) ∨ (Cardinal.mk (X × Y) = Cardinal.aleph 1)) :=
    TopologyByExample.CardinalityAlephOne.prod_countable
-- product-cardinality-aleph-one: A product of two spaces of cardinality $\aleph_1$ has cardinality $\aleph_1$
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (h1 : Cardinal.mk X = Cardinal.aleph 1) (h2 : Cardinal.mk Y = Cardinal.aleph 1) :
    Cardinal.mk (X × Y) = Cardinal.aleph 1 :=
    TopologyByExample.CardinalityAlephOne.prod h1 h2
-- product-cardinality-at-most-2-to-c-reflection: Bounds on cardinality for products at $2^{\mathfrak{c}}$
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((Cardinal.mk (X × Y) ≤ 2 ^ Cardinal.continuum) → (Cardinal.mk X ≤ 2 ^ Cardinal.continuum)) ∧ ((Cardinal.mk (X × Y) ≤ 2 ^ Cardinal.continuum) → (Cardinal.mk Y ≤ 2 ^ Cardinal.continuum)) :=
    ⟨fun h ↦ (TopologyByExample.Factors.Product.cardTwoC h).1, fun h ↦ (TopologyByExample.Factors.Product.cardTwoC h).2⟩
-- product-cardinality-less-than-c: Finite products preserve cardinality smaller than continuum
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (h1 : Cardinal.mk X < Cardinal.continuum) (h2 : Cardinal.mk Y < Cardinal.continuum) :
    Cardinal.mk (X × Y) < Cardinal.continuum :=
    TopologyByExample.ExactCardinalityTransfers.prod_less h1 h2
-- product-cds-polish-clauses: Countable dispersion sets in products
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((BaireSpace X) → (T1Space X) → (TopologyByExample.HasCountableDispersionSet (X × Y)) → (TopologyByExample.HasIsolatedPoint X) ∨ (TotallyDisconnectedSpace Y)) ∧ ((BaireSpace Y) → (T1Space Y) → (TopologyByExample.HasCountableDispersionSet (X × Y)) → (TotallyDisconnectedSpace X) ∨ (TopologyByExample.HasIsolatedPoint Y)) ∧ ((Countable X) → (TotallyDisconnectedSpace X) → (TopologyByExample.HasCountableDispersionSet Y) → (TopologyByExample.HasCountableDispersionSet (X × Y))) ∧ ((TopologyByExample.HasCountableDispersionSet X) → (Countable Y) → (TotallyDisconnectedSpace Y) → (TopologyByExample.HasCountableDispersionSet (X × Y))) :=
    ⟨fun h1 h2 h3 ↦ by let := h1; let := h2; exact (Classical.em (TopologyByExample.HasIsolatedPoint X)).imp id fun hX ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_hasCountableDispersionSet_of_baire_noIsolatedPoint_not_td hX hY h3, fun h1 h2 h3 ↦ by let := h1; let := h2; exact (Classical.em (TotallyDisconnectedSpace X)).imp id fun hX ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_hasCountableDispersionSet_of_not_td_baire_noIsolatedPoint hX hY h3, fun h1 h2 h3 ↦ by let := h1; let := h2; let := h3; exact TopologyByExample.PolishSpaces.prod_hasCountableDispersionSet_of_countable_td_cds, fun h1 h2 h3 ↦ by let := h1; let := h2; let := h3; exact TopologyByExample.PolishSpaces.prod_hasCountableDispersionSet_of_cds_countable_td⟩
-- product-coherence-sequences: Coherence and sequences in a product with a Hausdorff factor
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((T1Space X) → (T2Space Y) → (TopologyByExample.HasNontrivialConvergentSequence Y) → (TopologyByExample.CoherentSpace (X × Y)) → (TopologyByExample.UniqueSequentialLimitsSpace X)) ∧ ((T2Space X) → (TopologyByExample.HasNontrivialConvergentSequence X) → (T1Space Y) → (TopologyByExample.CoherentSpace (X × Y)) → (TopologyByExample.UniqueSequentialLimitsSpace Y)) :=
    ⟨fun h₁ h₂ h₃ h₄ ↦ @TopologyByExample.EmbeddedArcs.coherent_us X Y _ _ h₁ h₂ h₃ h₄, fun h₁ h₂ h₃ h₄ ↦ @TopologyByExample.EmbeddedArcs.coherent_us_right X Y _ _ h₁ h₂ h₃ h₄⟩
-- product-compact-open-homeo-group-second-factor: The compact-open group property passes to the second factor of a Hausdorff product with nonempty first factor
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((T2Space X) → (T2Space Y) → (TopologyByExample.CompactOpenHomeoGroup (X × Y)) → (TopologyByExample.CompactOpenHomeoGroup Y)) :=
    fun _ _ _ ↦ TopologyByExample.HomeoGroups.prod_compactOpenHomeoGroup_right (X := X)
-- product-compact: A product of two nonempty spaces is compact iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (CompactSpace (X × Y)) ↔ (CompactSpace X) ∧ (CompactSpace Y) :=
    TopologyByExample.compactSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X] [CompactSpace Y] :
    CompactSpace (X × Y) :=
    inferInstance
-- product-corson-compact: A product of two nonempty spaces is Corson compact iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.CorsonCompactSpace (X × Y)) ↔ (TopologyByExample.CorsonCompactSpace X) ∧ (TopologyByExample.CorsonCompactSpace Y) :=
    TopologyByExample.CompactHausdorff.corsonCompactSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.CorsonCompactSpace X] [TopologyByExample.CorsonCompactSpace Y] :
    TopologyByExample.CorsonCompactSpace (X × Y) :=
    TopologyByExample.CompactHausdorff.corsonCompactSpace_prod
-- product-countable-dimensional-preserves: A product of countable-dimensional spaces is countable-dimensional
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.CountableDimensionalSpace X] [TopologyByExample.CountableDimensionalSpace Y] :
    TopologyByExample.CountableDimensionalSpace (X × Y) :=
    TopologyByExample.PolishSpaces.prod_countableDimensional
-- product-countable-tightness-compact-t2: Products with a compact Hausdorff countably tight factor have countable tightness
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((CompactSpace X) → (T2Space X) → (TopologyByExample.CountablyTightSpace X) → (TopologyByExample.CountablyTightSpace Y) → (TopologyByExample.CountablyTightSpace (X × Y))) ∧ ((CompactSpace Y) → (T2Space Y) → (TopologyByExample.CountablyTightSpace X) → (TopologyByExample.CountablyTightSpace Y) → (TopologyByExample.CountablyTightSpace (X × Y))) :=
    ⟨fun h1 h2 h3 h4 ↦ by let := h1; let := h2; let := h3; let := h4; exact TopologyByExample.CompactHausdorff.product_countablyTight_of_compact_t2, fun h1 h2 h3 h4 ↦ by let := h1; let := h2; let := h3; let := h4; exact (TopologyByExample.Homeomorph.countablyTightSpace_iff (Homeomorph.prodComm X Y)).mpr TopologyByExample.CompactHausdorff.product_countablyTight_of_compact_t2⟩
-- product-countably-metacompact-first-factor: A countably metacompact product has a countably metacompact first factor if the second is nonempty
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((TopologyByExample.CountablyMetacompactSpace (X × Y)) → (TopologyByExample.CountablyMetacompactSpace X)) :=
    TopologyByExample.countablyMetacompactSpace_of_prod_left
-- product-countably-paracompact-first-factor: A countably paracompact product has a countably paracompact first factor if the second is nonempty
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((TopologyByExample.CountablyParacompactSpace (X × Y)) → (TopologyByExample.CountablyParacompactSpace X)) :=
    TopologyByExample.countablyParacompactSpace_of_countablyParacompactSpace_prod_left
-- product-d-space: A product of two nonempty spaces is $d$-space iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.DSpace (X × Y)) ↔ (TopologyByExample.DSpace X) ∧ (TopologyByExample.DSpace Y) :=
    TopologyByExample.dSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.DSpace X] [TopologyByExample.DSpace Y] :
    TopologyByExample.DSpace (X × Y) :=
    inferInstance
-- product-discrete: A product of two discrete spaces is discrete
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [DiscreteTopology X] [DiscreteTopology Y] :
    DiscreteTopology (X × Y) :=
    inferInstance
-- product-eberlein-compact: A product of two nonempty spaces is Eberlein compact iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.EberleinCompactSpace (X × Y)) ↔ (TopologyByExample.EberleinCompactSpace X) ∧ (TopologyByExample.EberleinCompactSpace Y) :=
    TopologyByExample.CompactHausdorff.eberleinCompactSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.EberleinCompactSpace X] [TopologyByExample.EberleinCompactSpace Y] :
    TopologyByExample.EberleinCompactSpace (X × Y) :=
    TopologyByExample.CompactHausdorff.eberleinCompactSpace_prod
-- product-euler-characteristic-zero-contractible-factor: Multiplying by a contractible space preserves and reflects Euler characteristic zero
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((ContractibleSpace Y) → (TopologyByExample.EulerCharacteristicZeroSpace X) → (TopologyByExample.EulerCharacteristicZeroSpace (X × Y))) ∧ ((ContractibleSpace Y) → (TopologyByExample.EulerCharacteristicZeroSpace (X × Y)) → (TopologyByExample.EulerCharacteristicZeroSpace X)) ∧ ((ContractibleSpace X) → (TopologyByExample.EulerCharacteristicZeroSpace Y) → (TopologyByExample.EulerCharacteristicZeroSpace (X × Y))) ∧ ((ContractibleSpace X) → (TopologyByExample.EulerCharacteristicZeroSpace (X × Y)) → (TopologyByExample.EulerCharacteristicZeroSpace Y)) :=
    ⟨fun hY hX ↦ (@TopologyByExample.CWComplexes.prod_eulerCharacteristicZero_iff_of_contractible_right _ _ _ _ hY).mpr hX, fun hY hXY ↦ (@TopologyByExample.CWComplexes.prod_eulerCharacteristicZero_iff_of_contractible_right _ _ _ _ hY).mp hXY, fun hX hY ↦ (@TopologyByExample.CWComplexes.prod_eulerCharacteristicZero_iff_of_contractible_left _ _ _ _ hX).mpr hY, fun hX hXY ↦ (@TopologyByExample.CWComplexes.prod_eulerCharacteristicZero_iff_of_contractible_left _ _ _ _ hX).mp hXY⟩
-- product-extremally-disconnected-second-factor: If a product is extremally disconnected and its first factor is nonempty, its second factor is extremally disconnected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((ExtremallyDisconnected (X × Y)) → (ExtremallyDisconnected Y)) :=
    fun _ ↦ TopologyByExample.extremallyDisconnected_of_prod_right (X := X)
-- product-f-space-factors: Products of nonempty spaces reflect the F-space property
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.FSpace (X × Y)) → (TopologyByExample.FSpace X)) ∧ ((TopologyByExample.FSpace (X × Y)) → (TopologyByExample.FSpace Y)) :=
    ⟨fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.product_fSpace_left (Y := Y), fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.product_fSpace_right (X := X)⟩
-- product-finite-cantor-bendixson-rank: Finite Cantor–Bendixson rank of a product
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.FiniteCantorBendixsonRankSpace (X × Y)) ↔ (TopologyByExample.FiniteCantorBendixsonRankSpace X) ∧ (TopologyByExample.FiniteCantorBendixsonRankSpace Y) :=
    TopologyByExample.product_finiteRank_iff
-- product-finite: A product of two nonempty spaces is finite iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (Finite (X × Y)) ↔ (Finite X) ∧ (Finite Y) :=
    TopologyByExample.finite_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Finite X] [Finite Y] :
    Finite (X × Y) :=
    inferInstance
-- product-first-countable-first-factor: If a product is first countable and its second factor is nonempty, its first factor is first countable
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((FirstCountableTopology (X × Y)) → (FirstCountableTopology X)) :=
    fun _ ↦ TopologyByExample.firstCountableTopology_of_prod_left (Y := Y)
-- product-first-countable: A product of two first countable spaces is first countable
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [FirstCountableTopology X] [FirstCountableTopology Y] :
    FirstCountableTopology (X × Y) :=
    inferInstance
-- product-functionally-hausdorff: A product of two nonempty spaces is functionally Hausdorff iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.FunctionallyHausdorffSpace (X × Y)) ↔ (TopologyByExample.FunctionallyHausdorffSpace X) ∧ (TopologyByExample.FunctionallyHausdorffSpace Y) :=
    TopologyByExample.functionallyHausdorffSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.FunctionallyHausdorffSpace X] [TopologyByExample.FunctionallyHausdorffSpace Y] :
    TopologyByExample.FunctionallyHausdorffSpace (X × Y) :=
    inferInstance
-- product-gdelta-space-reflects: Factors of nonempty $G_\delta$ products
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.GDeltaSpace (X × Y)) → (TopologyByExample.GDeltaSpace X)) ∧ ((TopologyByExample.GDeltaSpace (X × Y)) → (TopologyByExample.GDeltaSpace Y)) :=
    ⟨fun h ↦ let _ := h; (TopologyByExample.GDeltaSpace.factors (Y := Y)).1, fun h ↦ let _ := h; (TopologyByExample.GDeltaSpace.factors (X := X)).2⟩
-- product-has-closed-point-reflection: Closed points reflected by products
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint (X × Y)) → (TopologyByExample.HasClosedPoint X)) ∧ ((TopologyByExample.HasClosedPoint (X × Y)) → (TopologyByExample.HasClosedPoint Y)) :=
    ⟨fun _ ↦ (TopologyByExample.Factors.Product.closedPoint (X := X) (Y := Y)).1, fun _ ↦ (TopologyByExample.Factors.Product.closedPoint (X := X) (Y := Y)).2⟩
-- product-has-countable-dispersion-set-reflection: Countable dispersion sets reflected by products
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.HasCountableDispersionSet (X × Y)) → (TopologyByExample.HasCountableDispersionSet X)) ∧ ((TopologyByExample.HasCountableDispersionSet (X × Y)) → (TopologyByExample.HasCountableDispersionSet Y)) :=
    ⟨fun _ ↦ (TopologyByExample.Factors.Product.dispersionSet (X := X) (Y := Y)).1, fun _ ↦ (TopologyByExample.Factors.Product.dispersionSet (X := X) (Y := Y)).2⟩
-- product-has-cut-point-subsingleton-factor: A product with a cut point has a one-point factor
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasCutPoint (X × Y)) → (Subsingleton X) ∨ (Subsingleton Y)) :=
    TopologyByExample.subsingleton_factor_of_hasCutPoint
-- product-has-dispersion-point-factors: Products reflect having a dispersion point
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasDispersionPoint (X × Y)) → (TopologyByExample.HasDispersionPoint X)) ∧ ((TopologyByExample.HasDispersionPoint (X × Y)) → (TopologyByExample.HasDispersionPoint Y)) :=
    ⟨fun h ↦ @TopologyByExample.CoreProductTransfers.hasDispersionPoint_of_prod_left X Y _ _ h, fun h ↦ @TopologyByExample.CoreProductTransfers.hasDispersionPoint_of_prod_right X Y _ _ h⟩
-- product-has-focal-point: A product has a focal point iff both factors do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.HasFocalPoint (X × Y)) ↔ (TopologyByExample.HasFocalPoint X) ∧ (TopologyByExample.HasFocalPoint Y) :=
    TopologyByExample.HasFocalPoint.prod_iff
-- product-has-isolated-point: A product has an isolated point iff both factors do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.HasIsolatedPoint (X × Y)) ↔ (TopologyByExample.HasIsolatedPoint X) ∧ (TopologyByExample.HasIsolatedPoint Y) :=
    TopologyByExample.PolishSpaces.prod_hasIsolatedPoint_iff
-- product-has-nontrivial-convergent-sequence: A product of nonempty spaces has a nontrivial convergent sequence iff at least one factor does
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.HasNontrivialConvergentSequence X) → (TopologyByExample.HasNontrivialConvergentSequence (X × Y))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence Y) → (TopologyByExample.HasNontrivialConvergentSequence (X × Y))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (X × Y)) → (TopologyByExample.HasNontrivialConvergentSequence X) ∨ (TopologyByExample.HasNontrivialConvergentSequence Y)) :=
    ⟨fun h ↦ TopologyByExample.CompactHausdorff.hasNontrivialConvergentSequence_prod_iff.2 (Or.inl h), fun h ↦ TopologyByExample.CompactHausdorff.hasNontrivialConvergentSequence_prod_iff.2 (Or.inr h), fun h ↦ TopologyByExample.CompactHausdorff.hasNontrivialConvergentSequence_prod_iff.1 h⟩
-- product-hereditarily-connected-reflects: Nonempty products reflect hereditary connectedness
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.HereditarilyConnectedSpace (X × Y)) → (TopologyByExample.HereditarilyConnectedSpace X)) ∧ ((TopologyByExample.HereditarilyConnectedSpace (X × Y)) → (TopologyByExample.HereditarilyConnectedSpace Y)) :=
    ⟨fun h ↦ (let _ := h; (TopologyByExample.GapTransfers.hereditarilyConnectedSpace_of_prod (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.GapTransfers.hereditarilyConnectedSpace_of_prod (X := X) (Y := Y)).2)⟩
-- product-indiscrete-collectionwise-hausdorff: A product with an indiscrete second factor of at least two points is collectionwise Hausdorff
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((IndiscreteTopology Y) → (Subsingleton Y) ∨ (TopologyByExample.CollectionwiseHausdorffSpace (X × Y))) :=
    fun _ ↦ or_iff_not_imp_left.2 fun h ↦ TopologyByExample.collectionwiseHausdorffSpace_prod_of_indiscreteTopology h
-- product-indiscrete-left-normal: A product with a nonempty indiscrete first factor is normal iff the second factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((IndiscreteTopology X) → (NormalSpace Y) → (NormalSpace (X × Y))) ∧ ((IndiscreteTopology X) → (NormalSpace (X × Y)) → (NormalSpace Y)) :=
    ⟨fun _ ↦ TopologyByExample.normalSpace_prod_iff_of_indiscreteTopology_left.2, fun _ ↦ TopologyByExample.normalSpace_prod_iff_of_indiscreteTopology_left.1⟩
-- product-indiscrete-left-perfectly-normal: A product with a nonempty indiscrete first factor is perfectly normal iff the second factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((IndiscreteTopology X) → (PerfectlyNormalSpace Y) → (PerfectlyNormalSpace (X × Y))) ∧ ((IndiscreteTopology X) → (PerfectlyNormalSpace (X × Y)) → (PerfectlyNormalSpace Y)) :=
    ⟨fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_indiscreteTopology_left.2, fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_indiscreteTopology_left.1⟩
-- product-indiscrete-perfectly-normal: A product with a nonempty indiscrete second factor is perfectly normal iff the first factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((IndiscreteTopology Y) → (PerfectlyNormalSpace X) → (PerfectlyNormalSpace (X × Y))) ∧ ((IndiscreteTopology Y) → (PerfectlyNormalSpace (X × Y)) → (PerfectlyNormalSpace X)) :=
    ⟨fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_indiscreteTopology.2, fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_indiscreteTopology.1⟩
-- product-indiscrete-second-category: A product of a space of second category with a nonempty indiscrete space is of second category
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((IndiscreteTopology Y) → (¬ IsMeagre (Set.univ : Set X)) → (¬ IsMeagre (Set.univ : Set (X × Y)))) :=
    fun _ ↦ TopologyByExample.not_isMeagre_univ_prod_iff_of_indiscreteTopology.2
-- product-k1-space-reflection: Compact coherence passes to nonempty factors
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((CompactlyCoherentSpace (X × Y)) → (CompactlyCoherentSpace X)) ∧ ((CompactlyCoherentSpace (X × Y)) → (CompactlyCoherentSpace Y)) :=
    ⟨fun h ↦ (TopologyByExample.CompactTests.coherent_factors h).1, fun h ↦ (TopologyByExample.CompactTests.coherent_factors h).2⟩
-- product-lindelof-compact-factor: The product of a Lindelöf space and a compact space is Lindelöf
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((LindelofSpace X) → (CompactSpace Y) → (LindelofSpace (X × Y))) ∧ ((CompactSpace X) → (LindelofSpace Y) → (LindelofSpace (X × Y))) :=
    ⟨fun _ _ ↦ TopologyByExample.lindelofSpace_prod_of_compactSpace, fun _ _ ↦ TopologyByExample.lindelofSpace_prod_of_compactSpace_left⟩
-- product-locally-arc-connected-t1-connected-indiscrete: Products with an indiscrete second factor preserve local arc connectedness under T₁ connectedness
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial X] :
    ((T1Space X) → (PreconnectedSpace X) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace X) → (IndiscreteTopology Y) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace (X × Y))) :=
    fun _ _ _ _ ↦ TopologyByExample.locallyInjectivelyPathConnectedSpace_t1_preconnected_prod_indiscrete
-- product-locally-relatively-compact: A product of two nonempty spaces is locally relatively compact iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.LocallyRelativelyCompactSpace (X × Y)) ↔ (TopologyByExample.LocallyRelativelyCompactSpace X) ∧ (TopologyByExample.LocallyRelativelyCompactSpace Y) :=
    TopologyByExample.locallyRelativelyCompactSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.LocallyRelativelyCompactSpace X] [TopologyByExample.LocallyRelativelyCompactSpace Y] :
    TopologyByExample.LocallyRelativelyCompactSpace (X × Y) :=
    inferInstance
-- product-menger-compact: The product of a Menger space and a compact space is Menger
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.CoverGames.Wins .point .fin .sequence X) → (CompactSpace Y) → (TopologyByExample.CoverGames.Wins .point .fin .sequence (X × Y))) :=
    fun h1 h2 ↦ @TopologyByExample.SatX3.wins_prod_compact X Y _ _ h2 h1
-- product-metacompact-first-factor: A metacompact product has a metacompact first factor if the second is nonempty
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((TopologyByExample.MetacompactSpace (X × Y)) → (TopologyByExample.MetacompactSpace X)) :=
    TopologyByExample.metacompactSpace_of_prod_left
-- product-metrizable: A product of two nonempty spaces is metrizable iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologicalSpace.MetrizableSpace (X × Y)) ↔ (TopologicalSpace.MetrizableSpace X) ∧ (TopologicalSpace.MetrizableSpace Y) :=
    TopologyByExample.metrizableSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace.MetrizableSpace X] [TopologicalSpace.MetrizableSpace Y] :
    TopologicalSpace.MetrizableSpace (X × Y) :=
    inferInstance
-- product-normal-compact-regular-second-countable: Normality of products with a compact regular second-countable factor
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((NormalSpace X) → (TopologyByExample.CountablyParacompactSpace X) → (CompactSpace Y) → (RegularSpace Y) → (SecondCountableTopology Y) → (NormalSpace (X × Y))) ∧ ((CompactSpace X) → (RegularSpace X) → (SecondCountableTopology X) → (NormalSpace Y) → (TopologyByExample.CountablyParacompactSpace Y) → (NormalSpace (X × Y))) :=
    ⟨fun _ _ _ _ _ ↦ TopologyByExample.normalSpace_prod_of_countablyParacompactSpace, fun _ _ _ _ _ ↦ TopologyByExample.normalSpace_prod_of_compact_regular_secondCountable_left⟩
-- product-not-uniquely-homogeneous: Products reflect unique homogeneity from homogeneous factors
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.HomogeneousSpace X) → (TopologyByExample.UniquelyHomogeneousSpace (X × Y)) → (TopologyByExample.UniquelyHomogeneousSpace X)) ∧ ((TopologyByExample.HomogeneousSpace Y) → (TopologyByExample.UniquelyHomogeneousSpace (X × Y)) → (TopologyByExample.UniquelyHomogeneousSpace Y)) :=
    ⟨fun hh hr ↦ Classical.byContradiction fun hnu ↦ by let _ := hh; exact TopologyByExample.HomeoGroups.prod_not_uniquelyHomogeneous_left (Y := Y) hnu hr, fun hh hr ↦ Classical.byContradiction fun hnu ↦ by let _ := hh; exact TopologyByExample.HomeoGroups.prod_not_uniquelyHomogeneous_right (X := X) hnu hr⟩
-- product-nowhere-locally-compact-clauses: Nowhere local compactness of a product
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.NowhereLocallyCompactSpace X) → (TopologyByExample.NowhereLocallyCompactSpace (X × Y))) ∧ ((TopologyByExample.NowhereLocallyCompactSpace Y) → (TopologyByExample.NowhereLocallyCompactSpace (X × Y))) ∧ ((TopologyByExample.NowhereLocallyCompactSpace (X × Y)) → (TopologyByExample.NowhereLocallyCompactSpace X) ∨ (TopologyByExample.NowhereLocallyCompactSpace Y)) :=
    ⟨fun h ↦ by let := h; exact TopologyByExample.PolishSpaces.prod_nowhereLocallyCompact_of_left, fun h ↦ by let := h; exact TopologyByExample.PolishSpaces.prod_nowhereLocallyCompact_of_right, fun h ↦ (Classical.em (TopologyByExample.NowhereLocallyCompactSpace X)).imp id fun hX ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_nowhereLocallyCompact_of_not hX hY h⟩
-- product-of-two-line-charts: The product of two locally 1-Euclidean spaces is locally 2-Euclidean
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.LocalModels.Charts X ℝ) → (TopologyByExample.LocalModels.Charts Y ℝ) → (TopologyByExample.LocalModels.Fixed false (X × Y))) :=
    TopologyByExample.LocalModels.prod_line
-- product-open-path-components: Open path components in a nonempty product
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.LocalHomotopy.OpenPathComponents ((X × Y))) ↔ (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∧ (TopologyByExample.LocalHomotopy.OpenPathComponents (Y)) :=
    TopologyByExample.EulerComponents.paths_product_iff
-- product-paracompact-compact: The product of a paracompact space and a compact space is paracompact
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((ParacompactSpace X) → (CompactSpace Y) → (ParacompactSpace (X × Y))) :=
    fun _ _ ↦ TopologyByExample.paracompactSpace_prod_of_compactSpace
-- product-partition-topology: The product of two partition spaces has a partition topology
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.PartitionTopologySpace X] [TopologyByExample.PartitionTopologySpace Y] :
    TopologyByExample.PartitionTopologySpace (X × Y) :=
    TopologyByExample.PartitionTopologySpace.prod
-- product-path-connected-large-indiscrete: A path connected space times a large indiscrete space is arc connected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.PathPreconnectedSpace X) → (IndiscreteTopology Y) → (Cardinal.mk Y < Cardinal.continuum) ∨ (TopologyByExample.InjectivelyPathConnectedSpace (X × Y))) :=
    fun _ _ ↦ by
  by_cases h : Cardinal.mk Y < Cardinal.continuum
  · exact Or.inl h
  · exact Or.inr (TopologyByExample.injectivelyPathConnectedSpace_prod_indiscrete_of_not_small h)
-- product-perfectly-normal-second-factor: If a product is perfectly normal and its first factor is nonempty, its second factor is perfectly normal
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((PerfectlyNormalSpace (X × Y)) → (PerfectlyNormalSpace Y)) :=
    fun _ ↦ TopologyByExample.perfectlyNormalSpace_of_perfectlyNormalSpace_prod_right (X := X)
-- product-punctiform-preserves: A product of punctiform spaces is punctiform
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.PunctiformSpace X] [TopologyByExample.PunctiformSpace Y] :
    TopologyByExample.PunctiformSpace (X × Y) :=
    TopologyByExample.PolishSpaces.prod_punctiform
-- product-rationally-acyclic-contractible-factor: Multiplying by a contractible space preserves and reflects rational acyclicity
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((ContractibleSpace Y) → (TopologyByExample.RationallyAcyclicSpace X) → (TopologyByExample.RationallyAcyclicSpace (X × Y))) ∧ ((ContractibleSpace Y) → (TopologyByExample.RationallyAcyclicSpace (X × Y)) → (TopologyByExample.RationallyAcyclicSpace X)) ∧ ((ContractibleSpace X) → (TopologyByExample.RationallyAcyclicSpace Y) → (TopologyByExample.RationallyAcyclicSpace (X × Y))) ∧ ((ContractibleSpace X) → (TopologyByExample.RationallyAcyclicSpace (X × Y)) → (TopologyByExample.RationallyAcyclicSpace Y)) :=
    ⟨fun hY hX ↦ (@TopologyByExample.CWComplexes.prod_rationallyAcyclic_iff_of_contractible_right _ _ _ _ hY).mpr hX, fun hY hXY ↦ (@TopologyByExample.CWComplexes.prod_rationallyAcyclic_iff_of_contractible_right _ _ _ _ hY).mp hXY, fun hX hY ↦ (@TopologyByExample.CWComplexes.prod_rationallyAcyclic_iff_of_contractible_left _ _ _ _ hX).mpr hY, fun hX hXY ↦ (@TopologyByExample.CWComplexes.prod_rationallyAcyclic_iff_of_contractible_left _ _ _ _ hX).mp hXY⟩
-- product-real-tvs-topology: Products of spaces with real TVS topologies have real TVS topologies
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.RealVectorTopologySpace X] [TopologyByExample.RealVectorTopologySpace Y] :
    TopologyByExample.RealVectorTopologySpace (X × Y) :=
    TopologyByExample.vector_prod
-- product-regular: A product of two nonempty spaces is regular iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (RegularSpace (X × Y)) ↔ (RegularSpace X) ∧ (RegularSpace Y) :=
    TopologyByExample.regularSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [RegularSpace X] [RegularSpace Y] :
    RegularSpace (X × Y) :=
    inferInstance
-- product-second-category-factors: If a product is of second category, so are both factors
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((¬ IsMeagre (Set.univ : Set (X × Y))) → (¬ IsMeagre (Set.univ : Set X))) ∧ ((¬ IsMeagre (Set.univ : Set (X × Y))) → (¬ IsMeagre (Set.univ : Set Y))) :=
    ⟨TopologyByExample.not_isMeagre_univ_of_prod_left, TopologyByExample.not_isMeagre_univ_of_prod_right⟩
-- product-separable-first-factor: If a product is separable and its second factor is nonempty, its first factor is separable
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((TopologicalSpace.SeparableSpace (X × Y)) → (TopologicalSpace.SeparableSpace X)) :=
    fun _ ↦ TopologyByExample.separableSpace_of_prod_left (Y := Y)
-- product-sequentially-compact: A product of two nonempty spaces is sequentially compact iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (SeqCompactSpace (X × Y)) ↔ (SeqCompactSpace X) ∧ (SeqCompactSpace Y) :=
    TopologyByExample.CoreProductTransfers.seqCompactSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [SeqCompactSpace X] [SeqCompactSpace Y] :
    SeqCompactSpace (X × Y) :=
    TopologyByExample.instSeqCompactSpaceProd
-- product-strongly-choquet: Products of two strongly Choquet spaces are strongly Choquet
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.StronglyChoquetSpace X) → (TopologyByExample.StronglyChoquetSpace Y) → (TopologyByExample.StronglyChoquetSpace (X × Y))) :=
    TopologyByExample.StronglyChoquetSpace.prod
-- product-t-d: A product of two nonempty spaces is $T_D$ iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.TDSpace (X × Y)) ↔ (TopologyByExample.TDSpace X) ∧ (TopologyByExample.TDSpace Y) :=
    TopologyByExample.tdSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.TDSpace X] [TopologyByExample.TDSpace Y] :
    TopologyByExample.TDSpace (X × Y) :=
    inferInstance
-- product-td-connected-symmetry: Non-homogeneity and non-CDH of products of totally disconnected and connected non-homogeneous spaces
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TotallyDisconnectedSpace X) → (PreconnectedSpace Y) → (TopologyByExample.HomogeneousSpace (X × Y)) → (TopologyByExample.HomogeneousSpace Y)) ∧ ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.HomogeneousSpace (X × Y)) → (TopologyByExample.HomogeneousSpace X)) ∧ ((TotallyDisconnectedSpace X) → (TopologicalSpace.SeparableSpace X) → (PreconnectedSpace Y) → (SecondCountableTopology Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X × Y)) → (TopologyByExample.HomogeneousSpace Y)) ∧ ((PreconnectedSpace X) → (SecondCountableTopology X) → (TotallyDisconnectedSpace Y) → (TopologicalSpace.SeparableSpace Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X × Y)) → (TopologyByExample.HomogeneousSpace X)) :=
    ⟨fun h1 h2 h3 ↦ by let := h1; let := h2; exact by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_homogeneous_of_td_connected_not_homogeneous hY h3, fun h1 h2 h3 ↦ by let := h1; let := h2; exact by_contra fun hX ↦ TopologyByExample.PolishSpaces.prod_not_homogeneous_of_connected_not_homogeneous_td hX h3, fun h1 h2 h3 h4 h5 ↦ by let := h1; let := h2; let := h3; let := h4; exact by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_cdh_of_td_connected_not_homogeneous hY h5, fun h1 h2 h3 h4 h5 ↦ by let := h1; let := h2; let := h3; let := h4; exact by_contra fun hX ↦ TopologyByExample.PolishSpaces.prod_not_cdh_of_connected_not_homogeneous_td hX h5⟩
-- product-torsion-free-fundamental-group: A product of nonempty spaces has torsion-free fundamental group iff both factors do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.TorsionFreeFundamentalGroupSpace (X × Y)) ↔ (TopologyByExample.TorsionFreeFundamentalGroupSpace X) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace Y) :=
    TopologyByExample.CWComplexes.prod_torsionFreeFundamentalGroup_iff
-- product-torsion-free-homology-contractible-factor: Multiplying by a contractible space preserves and reflects torsion-free homology
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((ContractibleSpace Y) → (TopologyByExample.TorsionFreeHomologySpace X) → (TopologyByExample.TorsionFreeHomologySpace (X × Y))) ∧ ((ContractibleSpace Y) → (TopologyByExample.TorsionFreeHomologySpace (X × Y)) → (TopologyByExample.TorsionFreeHomologySpace X)) ∧ ((ContractibleSpace X) → (TopologyByExample.TorsionFreeHomologySpace Y) → (TopologyByExample.TorsionFreeHomologySpace (X × Y))) ∧ ((ContractibleSpace X) → (TopologyByExample.TorsionFreeHomologySpace (X × Y)) → (TopologyByExample.TorsionFreeHomologySpace Y)) :=
    ⟨fun hY hX ↦ (@TopologyByExample.CWComplexes.prod_torsionFreeHomology_iff_of_contractible_right _ _ _ _ hY).mpr hX, fun hY hXY ↦ (@TopologyByExample.CWComplexes.prod_torsionFreeHomology_iff_of_contractible_right _ _ _ _ hY).mp hXY, fun hX hY ↦ (@TopologyByExample.CWComplexes.prod_torsionFreeHomology_iff_of_contractible_left _ _ _ _ hX).mpr hY, fun hX hXY ↦ (@TopologyByExample.CWComplexes.prod_torsionFreeHomology_iff_of_contractible_left _ _ _ _ hX).mp hXY⟩
-- product-torsion-free-homology-reflects: Nonempty products reflect torsion-free homology
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.TorsionFreeHomologySpace (X × Y)) → (TopologyByExample.TorsionFreeHomologySpace X)) ∧ ((TopologyByExample.TorsionFreeHomologySpace (X × Y)) → (TopologyByExample.TorsionFreeHomologySpace Y)) :=
    TopologyByExample.CWComplexes.prod_torsionFreeHomology_reflect
-- product-totally-disconnected: A product of two nonempty spaces is totally disconnected iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TotallyDisconnectedSpace (X × Y)) ↔ (TotallyDisconnectedSpace X) ∧ (TotallyDisconnectedSpace Y) :=
    TopologyByExample.totallyDisconnectedSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TotallyDisconnectedSpace X] [TotallyDisconnectedSpace Y] :
    TotallyDisconnectedSpace (X × Y) :=
    inferInstance
-- product-ultraconnected: A product of two nonempty spaces is ultraconnected iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.UltraconnectedSpace (X × Y)) ↔ (TopologyByExample.UltraconnectedSpace X) ∧ (TopologyByExample.UltraconnectedSpace Y) :=
    TopologyByExample.ultraconnectedSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.UltraconnectedSpace Y] :
    TopologyByExample.UltraconnectedSpace (X × Y) :=
    inferInstance
-- product-w-space: Products of two $W$-spaces are $W$-spaces
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.WSpace X) → (TopologyByExample.WSpace Y) → (TopologyByExample.WSpace (X × Y))) :=
    TopologyByExample.WSpace.prod
-- product-weak-hausdorff: Products of two weak Hausdorff spaces are weak Hausdorff
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.WeakHausdorffSpace X] [TopologyByExample.WeakHausdorffSpace Y] :
    TopologyByExample.WeakHausdorffSpace (X × Y) :=
    TopologyByExample.weakHausdorff_prod
-- product-with-discrete-first-factor-countably-paracompact: A product with a nonempty discrete first factor is countably paracompact iff the second factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((DiscreteTopology X) → (TopologyByExample.CountablyParacompactSpace Y) → (TopologyByExample.CountablyParacompactSpace (X × Y))) ∧ ((DiscreteTopology X) → (TopologyByExample.CountablyParacompactSpace (X × Y)) → (TopologyByExample.CountablyParacompactSpace Y)) :=
    ⟨fun _ ↦ TopologyByExample.countablyParacompactSpace_prod_iff_of_discreteTopology_left.2, fun _ ↦ TopologyByExample.countablyParacompactSpace_prod_iff_of_discreteTopology_left.1⟩
-- product-with-discrete-first-factor-perfectly-normal: A product with a nonempty discrete first factor is perfectly normal iff the second factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((DiscreteTopology X) → (PerfectlyNormalSpace Y) → (PerfectlyNormalSpace (X × Y))) ∧ ((DiscreteTopology X) → (PerfectlyNormalSpace (X × Y)) → (PerfectlyNormalSpace Y)) :=
    ⟨fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_discreteTopology_left.2, fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_discreteTopology_left.1⟩
-- product-zero-dimensional: A product of two nonempty spaces is zero-dimensional iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (ZeroDimensionalSpace (X × Y)) ↔ (ZeroDimensionalSpace X) ∧ (ZeroDimensionalSpace Y) :=
    TopologyByExample.zeroDimensionalSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] :
    ZeroDimensionalSpace (X × Y) :=
    inferInstance
-- products-of-simply-connected-spaces: Products of simply connected spaces are simply connected
noncomputable example := @TopologyByExample.LocalHomotopy.simplyConnected_pi
assert_standard_axioms TopologyByExample.LocalHomotopy.simplyConnected_pi
-- proximal-implies-completely-regular: Proximal spaces are completely regular
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ProximalSpace X] :
    CompletelyRegularSpace X :=
    TopologyByExample.ProximalSpace.completelyRegular
-- proximal-implies-strongly-collectionwise-normal: Proximal spaces are strongly collectionwise normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ProximalSpace X] :
    TopologyByExample.StronglyCollectionwiseNormalSpace X :=
    TopologyByExample.ProximalSpace.stronglyCollectionwiseNormal
-- proximal-implies-w-space: Proximal spaces are $W$-spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ProximalSpace X] :
    TopologyByExample.WSpace X :=
    TopologyByExample.ProximalSpace.wSpace
-- pseudocompact-countably-paracompact-countably-compact: Completely regular, pseudocompact, countably paracompact spaces are countably compact
example (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [TopologyByExample.PseudocompactSpace X] [TopologyByExample.CountablyParacompactSpace X] :
    CountablyCompactSpace X :=
    TopologyByExample.countablyCompactSpace_of_pseudocompact_of_countablyParacompact
-- pseudocompact-pseudometrizable-implies-k-lindelof: A space that is pseudocompact and pseudometrizable is k-Lindelöf
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PseudocompactSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .compact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T727 _ _ hn inferInstance inferInstance)
-- pseudocompact-topological-manifold-implies-compact: A space that is pseudocompact and a topological manifold is compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PseudocompactSpace X] (h2 : TopologyByExample.LocalModels.Manifold false X) :
    CompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T684 _ _ hn inferInstance h2)
-- pseudometrizable-strategically-k-menger-implies-baire: A space that is pseudometrizable and strategically k-Menger is a Baire space
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] (h2 : TopologyByExample.CoverGames.Wins .compact .fin .history X) :
    BaireSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T512 _ _ hn inferInstance h2)
-- pseudometrizable-strategically-k-rothberger-implies-locally-relatively-compact: A space that is pseudometrizable and strategically k-Rothberger is locally relatively compact
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] (h2 : TopologyByExample.CoverGames.Wins .compact .one .history X) :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T172 _ _ hn inferInstance h2)
-- pseudometrizable-strategically-rothberger-implies-sigma-relatively-compact: A space that is pseudometrizable and strategically Rothberger is σ-relatively compact
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    TopologyByExample.CoverGames.SigmaRelative X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T169 _ _ inferInstance hn h2)
-- pseudometrizable-t0-implies-metrizable: Pseudometrizable T₀ spaces are metrizable
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] [T0Space X] :
    TopologicalSpace.MetrizableSpace X :=
    inferInstance
-- pseudonormal-countable-implies-normal: Countable pseudonormal spaces are normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PseudonormalSpace X] [Countable X] :
    NormalSpace X :=
    TopologyByExample.PseudonormalSpace.normal
-- pseudoradial-gdelta-points-implies-sequential: A space that is pseudoradial and has $G_\delta$ points is sequential
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.Pseudo X] (h2 : ∀ x : X, IsGδ ({x} : Set X)) :
    SequentialSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.r5_1 _ _ inferInstance h2 hn)
-- punctiform-implies-totally-path-disconnected: Punctiform spaces are totally path disconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.PolishSpaces.punctiform_totallyPathDisconnected
-- punctiform-semilocally-contractible-implies-collectionwise-hausdorff: A space that is punctiform and semilocally contractible is collectionwise Hausdorff
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.SemiContractible (X)) :
    TopologyByExample.CollectionwiseHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T069 _ _ hn inferInstance h2)
-- punctiform-weakly-contractible-implies-countable-homeomorphism-group: A space that is punctiform and weakly contractible has a countable homeomorphism group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.CountableHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T385 _ _ hn inferInstance h2)
-- punctiform-weakly-contractible-implies-not-countably-infinite: A space that is punctiform and weakly contractible is not countably infinite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ¬(Cardinal.mk X = Cardinal.aleph0) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T623 _ _ hn inferInstance h2)
-- quasi-sober-hyperconnected-implies-has-generic-point: Every nonempty quasi-sober hyperconnected space has a generic point
example (X : Type u) [TopologicalSpace X] [QuasiSober X] [PreirreducibleSpace X] [Nonempty X] :
    TopologyByExample.HasGenericPoint X :=
    TopologyByExample.HasGenericPoint.of_quasi_sober
-- quasi-sober-implies-well-filtered: Quasi-sober spaces are well-filtered
example (X : Type u) [TopologicalSpace X] [QuasiSober X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.SatF.wellFilteredSpace_of_quasiSober
-- r1-compact-countable-tightness-implies-countable-pi-character: Countable tightness and π-character in compact R₁ spaces
example (X : Type u) [TopologicalSpace X] [R1Space X] [CompactSpace X] [TopologyByExample.CountablyTightSpace X] :
    TopologyByExample.CountablePiCharacter X :=
    TopologyByExample.pi_of_compact_r1
-- r1-implies-coherent: R₁ spaces are coherent
example (X : Type u) [TopologicalSpace X] [R1Space X] :
    TopologyByExample.CoherentSpace X :=
    TopologyByExample.R1Space.coherentSpace
-- r1-implies-r0: R₁ spaces are R₀
example (X : Type u) [TopologicalSpace X] [R1Space X] :
    R0Space X :=
    inferInstance
-- r1-t0-implies-t2: R₁ spaces satisfying the T₀ axiom are Hausdorff
example (X : Type u) [TopologicalSpace X] [R1Space X] [T0Space X] :
    T2Space X :=
    TopologyByExample.t2_of_r1_t0
-- real-tvs-topology-implies-admits-topological-group-structure: A real TVS topology admits a topological group structure
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RealVectorTopologySpace X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.group_of_vector
-- real-tvs-topology-implies-arc-connected: Spaces with a real TVS topology are arc connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RealVectorTopologySpace X] :
    TopologyByExample.InjectivelyPathConnectedSpace X :=
    TopologyByExample.injectivelyPathConnected_of_vector
-- real-tvs-topology-implies-locally-contractible: Contractible neighbourhoods in real vector spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RealVectorTopologySpace X] :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    TopologyByExample.RealVectorTopologySpace.local_contractible
-- real-ultrafilter-criterion: An ultrafilter criterion for realcompactness
noncomputable example := @TopologyByExample.RealcompactSpace.of_real_ultrafilters
assert_standard_axioms TopologyByExample.RealcompactSpace.of_real_ultrafilters
-- realcompact-closed-subspaces: Closed subspaces of realcompact spaces are realcompact
noncomputable example := @TopologyByExample.IsClosed.realcompactSpace
assert_standard_axioms TopologyByExample.IsClosed.realcompactSpace
-- realcompact-countable-fibres: Countable fibres over a realcompact metrizable space
noncomputable example := @TopologyByExample.hereditaryRealcompact_of_countable_fibres
assert_standard_axioms TopologyByExample.hereditaryRealcompact_of_countable_fibres
-- realcompact-implies-completely-regular: Realcompact spaces are completely regular
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] :
    CompletelyRegularSpace X :=
    inferInstance
-- regular-gdelta-points-implies-strongly-kc: Regular spaces with $G_\delta$ points are strongly KC
example (X : Type u) [TopologicalSpace X] [RegularSpace X] (h2 : ∀ x : X, IsGδ ({x} : Set X)) :
    TopologyByExample.StronglyKCSpace X :=
    TopologyByExample.stronglyKC_of_regular_gdeltaPoints h2
-- regular-gdelta-space-strategically-menger-implies-sigma-compact: Regular strategically Menger spaces in which closed sets are $G_\delta$ are $\sigma$-compact
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.GDeltaSpace X] (h3 : TopologyByExample.CoverGames.Wins .point .fin .history X) :
    SigmaCompactSpace X :=
    TopologyByExample.SatE.sigmaCompact_of_strategicallyMenger h3
-- regular-hereditarily-lindelof-strategically-menger-implies-sigma-compact: A space that is regular and is hereditarily Lindelöf and is strategically Menger is σ-compact
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [HereditarilyLindelofSpace X] (h3 : TopologyByExample.CoverGames.Wins .point .fin .history X) :
    SigmaCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k8_1 _ _ inferInstance inferInstance h3 hn)
-- regular-implies-semiregular: Regular spaces are semiregular
example (X : Type u) [TopologicalSpace X] [RegularSpace X] :
    TopologyByExample.SemiregularSpace X :=
    inferInstance
-- regular-locally-euclidean-implies-strongly-locally-homogeneous: Regular locally Euclidean spaces are strongly locally homogeneous
example (X : Type u) [TopologicalSpace X] [RegularSpace X] (h2 : TopologyByExample.LocalModels.Variable false X) :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
    TopologyByExample.LocalModels.slh h2
-- regular-normal-sigma-locally-finite-base-implies-perfectly-normal: Regular normal spaces with a σ-locally finite base are perfectly normal
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [NormalSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.perfectlyNormalSpace_of_regularSpace_of_normalSpace_of_sigmaLocallyFiniteBase
-- regular-p-space-implies-pseudonormal: Regular P-spaces are pseudonormal
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.PSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_regular_pSpace
-- regular-sigma-locally-finite-base-implies-pseudometrizable: Regular spaces with a σ-locally finite base are pseudometrizable
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    TopologicalSpace.PseudoMetrizableSpace X :=
    TopologyByExample.pseudoMetrizableSpace_of_sigmaLocallyFiniteBase
-- regular-sigma-relatively-compact-implies-sigma-compact: Regular σ-relatively compact spaces are σ-compact
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.CoverGames.SigmaRelative X] :
    SigmaCompactSpace X :=
    TopologyByExample.SatE.regular_sigmaRelative_sigmaCompact
-- regular-t2-sigma-locally-finite-network-implies-gdelta-diagonal: A regular Hausdorff space with a $\sigma$-locally finite network has a $G_\delta$ diagonal
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [T2Space X] [TopologyByExample.SigmaLocallyFiniteNetwork X] :
    IsGδ (Set.diagonal X) :=
    TopologyByExample.NetworkPairs.diagonal
-- retract-countably-metacompact: Retracts of countably metacompact spaces are countably metacompact
noncomputable example := @TopologyByExample.countablyMetacompactSpace_of_retract
assert_standard_axioms TopologyByExample.countablyMetacompactSpace_of_retract
-- retract-covering-dimension: Covering dimension does not increase on retracts
noncomputable example := @TopologyByExample.CoveringDimLe.of_retract
assert_standard_axioms TopologyByExample.CoveringDimLe.of_retract
-- retract-torsion-free-fundamental-group: Torsion-free fundamental groups pass to retracts
noncomputable example := @TopologyByExample.torsionFreeFundamentalGroupSpace_of_retract
assert_standard_axioms TopologyByExample.torsionFreeFundamentalGroupSpace_of_retract
-- right-order-tail-not-omega-bounded: A right-order tail extension is never ω-bounded
noncomputable example := @TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
assert_standard_axioms TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- rigid-implies-compact-open-homeo-group: Rigid spaces have a compact-open topological homeomorphism group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RigidSpace X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.HomeoGroups.rigid_compactOpenHomeoGroup
-- rothberger-implies-strongly-zero-dimensional: Rothberger spaces are strongly zero-dimensional
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .sequence X) :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
    TopologyByExample.StronglyZeroDimensionalSpace.of_rothberger h1
-- rothberger-topological-manifold-implies-cardinality-less-than-c: A space that is Rothberger and a topological manifold has cardinality less than $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .sequence X) (h2 : TopologyByExample.LocalModels.Manifold false X) :
    Cardinal.mk X < Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T140 _ _ hn h1 h2)
-- scattered-no-isolated-implies-not-dispersion-point: Scattered spaces without isolated points have no dispersion point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    ¬(TopologyByExample.HasDispersionPoint X) :=
    TopologyByExample.PolishSpaces.scattered_no_isolated_not_hasDispersionPoint h2
-- scattered-second-countable-cdh-implies-discrete: Second countable scattered countable dense homogeneous spaces are discrete
example (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] [TopologyByExample.ScatteredSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    DiscreteTopology X :=
    TopologyByExample.PolishSpaces.scattered_secondCountable_cdh_discrete
-- scattered-t0-implies-sober: Scattered T₀ spaces are sober
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [T0Space X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.soberSpace_of_scatteredSpace
-- scattered-t1-abelian-homeo-implies-finite: Scattered T₁ spaces with an abelian homeomorphism group are finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [T1Space X] [TopologyByExample.AbelianHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.scattered_t1_abelian_finite
-- scattered-t1-rigid-implies-subsingleton: Scattered T₁ rigid spaces have at most one point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [T1Space X] [TopologyByExample.RigidSpace X] :
    Subsingleton X :=
    TopologyByExample.PolishSpaces.scattered_t1_rigid_subsingleton
-- schreier-cascade-group-countable-power-countably-compact: Countable powers of Schreier-cascade countably compact Hausdorff topological groups are countably compact
noncomputable example := @TopologyByExample.CascadeCountablyCompact.countablyCompactSpace_nat_pow_of_schreierCascade
assert_standard_axioms TopologyByExample.CascadeCountablyCompact.countablyCompactSpace_nat_pow_of_schreierCascade
-- second-countable-implies-countable-pi-weight: Second countable spaces have countable $\pi$-weight
example (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologyByExample.CountablePiWeight X :=
    TopologyByExample.CountablePiWeight.of_second
-- second-countable-implies-hereditarily-separable: Second countable spaces are hereditarily separable
example (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.CompactHausdorff.secondCountable_hereditarilySeparable
-- second-countable-implies-lindelof: Second countable spaces are Lindelöf
example (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    LindelofSpace X :=
    inferInstance
-- second-countable-implies-separable: Second countable spaces are separable
example (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologicalSpace.SeparableSpace X :=
    inferInstance
-- second-countable-locally-compact-scott-d-space-implies-sober: Second countable locally compact dcpos in the Scott topology are sober
example (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] [LocallyCompactSpace X] [TopologyByExample.ScottTopologySpace X] [TopologyByExample.DSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.SecondScott.soberSpace
-- second-countable-t0-implies-cardinality-at-most-2-to-c: Every second countable T₀ space has cardinality at most $2^{\mathfrak{c}}$
example (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] [T0Space X] :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.cardinalityAtMostTwoToContinuum_of_secondCountable_t0
-- selection-continuous-images: Continuous-image characterisations of Hurewicz and Menger spaces
noncomputable example := @TopologyByExample.SelectionPrinciples.continuous_image_characterisations
assert_standard_axioms TopologyByExample.SelectionPrinciples.continuous_image_characterisations
-- semi-hausdorff-not-subsingleton-implies-not-hyperconnected: A semi-Hausdorff space with at least two points cannot be hyperconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SemiHausdorffSpace X] (h2 : ¬(Subsingleton X)) :
    ¬(PreirreducibleSpace X) :=
    TopologyByExample.SemiHausdorffSpace.not_hyperconnected h2
-- semilocally-contractible-implies-open-path-components: A space that is semilocally contractible has open path components
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) :
    TopologyByExample.LocalHomotopy.OpenPathComponents (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a2_4 _ _ h1 hn)
-- semilocally-contractible-stone-space-implies-not-has-nontrivial-convergent-sequence: A space that is semilocally contractible and a Stone space has no nontrivial convergent sequence
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) (h2 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T456 _ _ hn h1 h2)
-- semilocally-contractible-stonean-implies-artinian: A space that is semilocally contractible and Stonean is Artinian
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) (h2 : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) :
    TopologyByExample.ArtinianSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T180 _ _ hn h1 h2)
-- semilocally-contractible-totally-path-disconnected-implies-semi-hausdorff: A space that is semilocally contractible and totally path disconnected is semi-Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.SemiHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T603 _ _ hn h1 inferInstance)
-- semilocally-contractible-totally-path-disconnected-implies-unique-sequential-limits: A space that is semilocally contractible and totally path disconnected has unique sequential limits
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.UniqueSequentialLimitsSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T430 _ _ h1 inferInstance hn)
-- semilocally-contractible-totally-separated-implies-alpha-1-5: A space that is semilocally contractible and totally separated is $\alpha_{1.5}$
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TotallySeparatedSpace X] :
    TopologyByExample.Alpha.Space .half X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T358 _ _ hn h1 inferInstance)
-- semilocally-contractible-totally-separated-implies-pseudonormal: A space that is semilocally contractible and totally separated is pseudonormal
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TotallySeparatedSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T421 _ _ hn h1 inferInstance)
-- semilocally-contractible-totally-separated-implies-strongly-choquet: A space that is semilocally contractible and totally separated is strongly Choquet
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TotallySeparatedSpace X] :
    TopologyByExample.StronglyChoquetSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T395 _ _ h1 hn inferInstance)
-- semimetrizable-implies-first-countable: Semimetrizable spaces are first countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Semi X] :
    FirstCountableTopology X :=
    TopologyByExample.Develop.semi_first
-- semimetrizable-implies-subparacompact: Semimetrizable spaces are subparacompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Semi X] :
    TopologyByExample.SubparacompactSpace X :=
    TopologyByExample.SatV2.subparacompact_of_semi
-- semimetrizable-spectral-implies-not-cardinality-2-to-c: A space that is semimetrizable and spectral does not have cardinality equal to $2^{\mathfrak c}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Semi X] [SpectralSpace X] :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T494 _ _ hn inferInstance inferInstance)
-- semimetrizable-ultraparacompact-implies-sober: A space that is semimetrizable and ultraparacompact is sober
example (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Semi X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.SoberSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T393 _ _ inferInstance hn inferInstance)
-- separable-cdh-implies-t0: Separable countable dense homogeneous spaces are T₀
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    T0Space X :=
    TopologyByExample.separable_cdh_t0Space
-- separable-compression-weakly-contractible-implies-arc-connected: A space that has a separable metrizable compression and is weakly contractible is arc connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SeparableCompression X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.InjectivelyPathConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T484 _ _ hn inferInstance h2)
-- separable-countable-pi-character-implies-countable-pi-weight: Countable $\pi$-character on a separable space gives countable $\pi$-weight
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.CountablePiCharacter X] :
    TopologyByExample.CountablePiWeight X :=
    TopologyByExample.Cardinals.countablePiWeight_of_separable
-- separable-countable-sets-closed-implies-countable: A separable space in which countable sets are closed is countable
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.CountableSetsClosed X] :
    Countable X :=
    TopologyByExample.CountableSetsClosed.countable
-- separable-implies-countable-chain-condition: Separable spaces satisfy the countable chain condition
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_separableSpace
-- separable-implies-density-at-most-c: Separable spaces have density at most continuum
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    TopologyByExample.Cardinals.density X ≤ Cardinal.continuum :=
    TopologyByExample.SmallDensity.of_separable
-- separable-locally-connected-lindelof-homogeneous-t1-nondegenerate-biconnected-implies-not-cdh: Separable locally connected Lindelof homogeneous nondegenerate T1 biconnected spaces are not countable dense homogeneous
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [LocallyConnectedSpace X] [LindelofSpace X] [TopologyByExample.HomogeneousSpace X] [T1Space X] [Nontrivial X] [TopologyByExample.BiconnectedSpace X] :
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) :=
    TopologyByExample.not_cdh_of_separable_locallyConnected_lindelof_homogeneous_t1_biconnected
-- separable-metacompact-implies-lindelof: Separable and Metacompact implies lindelof
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.MetacompactSpace X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_metacompactSpace
-- separable-t1-cdh-torsion-implies-discrete: Separable T1 countable dense homogeneous spaces with torsion homeomorphism group are discrete
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [T1Space X] [TopologyByExample.CountableDenseHomogeneousSpace X] [TopologyByExample.TorsionHomeomorphismGroup X] :
    DiscreteTopology X :=
    TopologyByExample.HomeoGroups.separable_t1_cdh_torsion_discrete
-- sequential-implies-countable-tightness: Sequential spaces have countable tightness
example (X : Type u) [TopologicalSpace X] [SequentialSpace X] :
    TopologyByExample.CountablyTightSpace X :=
    TopologyByExample.CompactHausdorff.sequential_countablyTight
-- sequential-inverse-limit-nonempty: Nonemptiness of sequential inverse limits
noncomputable example := @TopologyByExample.SequentialInverseLimit.nonempty_carrier
assert_standard_axioms TopologyByExample.SequentialInverseLimit.nonempty_carrier
-- sequential-sequentially-discrete-implies-discrete: Sequentially discrete sequential spaces are discrete
example (X : Type u) [TopologicalSpace X] [SequentialSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_sequentialSpace_of_sequentiallyDiscreteSpace
-- sequential-unique-sequential-limits-density-at-most-c-implies-cardinality-at-most-c: Sequential spaces with unique limits and small density
example (X : Type u) [TopologicalSpace X] [SequentialSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] (h3 : TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.PiBounds.sequential h3
-- sequential-unique-sequential-limits-implies-kc: Sequential spaces with unique sequential limits are KC
example (X : Type u) [TopologicalSpace X] [SequentialSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    TopologyByExample.KCSpace X :=
    TopologyByExample.kcSpace_of_sequentialSpace_uniqueSequentialLimitsSpace
-- sequentially-discrete-hereditarily-lindelof-implies-anticompact: Hereditarily Lindelöf sequentially discrete spaces are anticompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [HereditarilyLindelofSpace X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.SequentiallyDiscreteSpace.anticompactSpace_of_hereditarilyLindelofSpace
-- sequentially-discrete-implies-totally-path-disconnected: Sequentially discrete spaces are totally path disconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.SequentiallyDiscreteSpace.totallyPathDisconnectedSpace
-- sequentially-discrete-scattered-implies-anticompact: Scattered sequentially discrete spaces are anticompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.SequentiallyDiscreteSpace.anticompactSpace_of_scatteredSpace
-- sequentially-discrete-weakly-contractible-implies-continuum-space: A space that is sequentially discrete and weakly contractible is a continuum
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T845 _ _ hn inferInstance h2)
-- sequentially-discrete-weakly-locally-simply-connected-implies-core-compact: A space that is sequentially discrete and weakly locally simply connected is core-compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.CoreCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T239 _ _ hn inferInstance h2)
-- shrinking-implies-countably-paracompact: Shrinking spaces are countably paracompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ShrinkingSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
    TopologyByExample.countably_paracompact_of_shrinking
-- sierpinski-powers-pseudoradial: Powers of the Sierpiński space are pseudoradial
noncomputable example := @TopologyByExample.pseudo_sierpinski_power
assert_standard_axioms TopologyByExample.pseudo_sierpinski_power
-- sierpinski-theorem: Sierpiński's theorem on countable partitions of continua
noncomputable example := @IsPreconnected.subsingleton_setOf_inter_nonempty
assert_standard_axioms IsPreconnected.subsingleton_setOf_inter_nonempty
-- sigma-centred-nsv-implies-nsv: Every $\sigma$-centred NSV tower is an NSV ccc tower
noncomputable example := @TopologyByExample.OrdinalCombinatorics.existsNSVTower_of_existsSigmaCentredNSVTower
assert_standard_axioms TopologyByExample.OrdinalCombinatorics.existsNSVTower_of_existsSigmaCentredNSVTower
-- sigma-compact-baire-punctiform-torsion-homeo-implies-finite: Second-countable Hausdorff σ-compact punctiform Baire spaces with a torsion homeomorphism group are finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] [T2Space X] [SecondCountableTopology X] [BaireSpace X] [SigmaCompactSpace X] [TopologyByExample.TorsionHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.baire_punctiform_torsion_finite
-- sigma-compact-product-cofinitely-compact: A σ-compact product of nonempty spaces has only finitely many non-compact factors
noncomputable example := @TopologyByExample.finite_setOf_not_compactSpace_of_sigmaCompactSpace_pi
assert_standard_axioms TopologyByExample.finite_setOf_not_compactSpace_of_sigmaCompactSpace_pi
-- sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible: Nowhere locally compact σ-compact Hausdorff Baire spaces are not contractible
example (X : Type u) [TopologicalSpace X] [T2Space X] [BaireSpace X] [SigmaCompactSpace X] [TopologyByExample.NowhereLocallyCompactSpace X] :
    ¬(ContractibleSpace X) :=
    TopologyByExample.PolishSpaces.sigmaCompact_t2_baire_nowhereLocallyCompact_not_contractible
-- sigma-compact-t2-implies-metacompact: Hausdorff sigma-compact spaces are metacompact
example (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [T2Space X] :
    TopologyByExample.MetacompactSpace X :=
    TopologyByExample.metacompactSpace_of_sigmaCompactSpace_of_t2Space
-- sigma-compact-t2-normal-biconnected-implies-subsingleton: σ-compact normal Hausdorff biconnected spaces have at most one point
example (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [T2Space X] [NormalSpace X] [TopologyByExample.BiconnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_sigmaCompactSpace_of_t2Space_of_normalSpace_of_biconnectedSpace
-- sigma-locally-finite-base-implies-sigma-locally-finite-k-network: A σ-locally finite base is a σ-locally finite $k$-network
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    TopologyByExample.SigmaLocallyFiniteKNetwork X :=
    TopologyByExample.SigmaLocallyFiniteKNetwork.of_basis
-- sigma-locally-finite-network-lindelof-implies-countable-network: A σ-locally finite network in a Lindelöf space is countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SigmaLocallyFiniteNetwork X] [LindelofSpace X] :
    TopologyByExample.CountableNetwork X :=
    TopologyByExample.SigmaLocallyFiniteNetwork.countable_of_lindelof
-- sigma-locally-finite-network-no-nontrivial-convergent-sequence-implies-anticompact: Spaces with a σ-locally finite network and no nontrivial convergent sequence are anticompact
example (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) [TopologyByExample.SigmaLocallyFiniteNetwork X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.SatN.anticompactSpace_of_sigmaLocallyFiniteNetwork h1
-- sigma-relatively-compact-implies-omega-menger: $\sigma$-relatively compact spaces are $\omega$-Menger
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CoverGames.SigmaRelative X] :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
    TopologyByExample.CoverGames.omega_of_sigmaRelative
-- simplexwise-inverse-homology-isomorphism: A continuous bijection whose inverse is continuous on singular simplices preserves homology
noncomputable example := @TopologyByExample.EulerComponents.homology_iso
assert_standard_axioms TopologyByExample.EulerComponents.homology_iso
-- simply-connected-implies-abelian-fundamental-group: Simply connected spaces have abelian fundamental group
example (X : Type u) [TopologicalSpace X] [SimplyConnectedSpace X] :
    TopologyByExample.AbelianFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.simplyConnected_abelianFundamentalGroup
-- simply-connected-implies-connected: Simply connected spaces are connected
example (X : Type u) [TopologicalSpace X] [SimplyConnectedSpace X] :
    PreconnectedSpace X :=
    TopologyByExample.CWComplexes.simplyConnected_connected
-- simply-connected-implies-path-connected: Simply connected spaces are path connected
example (X : Type u) [TopologicalSpace X] [SimplyConnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    TopologyByExample.CWComplexes.simplyConnected_pathPreconnected
-- simply-connected-implies-weakly-locally-simply-connected: Simply connected spaces are weakly locally simply connected
example (X : Type u) [TopologicalSpace X] [SimplyConnectedSpace X] :
    TopologyByExample.LocalHomotopy.WeakLocalSimple (X) :=
    TopologyByExample.LocalHomotopy.weak_of_simple
-- sine-resolution-path-obstruction: Paths cannot leave an inserted sine interval
noncomputable example := @TopologyByExample.SineInsertion.projection_eq_of_joined
assert_standard_axioms TopologyByExample.SineInsertion.projection_eq_of_joined
-- slh-t1-connected-not-tpd-implies-path-connected: Connected T1 strongly locally homogeneous spaces with nonconstant paths are path connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] [T1Space X] [PreconnectedSpace X] (h4 : ¬(TopologyByExample.TotallyPathDisconnectedSpace X)) :
    TopologyByExample.PathPreconnectedSpace X :=
    TopologyByExample.HomeoGroups.slh_t1_connected_not_totallyPathDisconnected_pathPreconnected h4
-- smyth-powerdomain-compact: Compactness of the Smyth powerdomain
example (X : Type u) [TopologicalSpace X] :
    (CompactSpace (TopologyByExample.SmythPowerdomain X)) ↔ (CompactSpace X) :=
    TopologyByExample.SmythPowerdomain.compactSpace_iff
-- smyth-powerdomain-scott: The Smyth powerdomain of a metrizable space is a Scott space
example (X : Type u) [TopologicalSpace X] :
    ((TopologicalSpace.MetrizableSpace X) → (TopologyByExample.ScottTopologySpace (TopologyByExample.SmythPowerdomain X))) :=
    TopologyByExample.SmythPowerdomain.scottTopologySpace
-- smyth-powerdomain-second-countable: The Smyth powerdomain of a second-countable space is second countable
example (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    SecondCountableTopology (TopologyByExample.SmythPowerdomain X) :=
    TopologyByExample.SmythPowerdomain.secondCountableTopology
-- sober-alexandrov-implies-scattered: Sober Alexandrov spaces are scattered
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SoberSpace X] [AlexandrovDiscrete X] :
    TopologyByExample.ScatteredSpace X :=
    TopologyByExample.scattered_of_sober_alexandrov
-- sober-hyperconnected-nonempty-implies-contractible: Nonempty sober hyperconnected spaces are contractible
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SoberSpace X] [PreirreducibleSpace X] [Nonempty X] :
    ContractibleSpace X :=
    TopologyByExample.SpecializationContractions.sober_hyperconnected_contractible
-- sober-hyperconnected-nonempty-implies-h-space: Nonempty sober hyperconnected spaces admit H-space structures
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SoberSpace X] [PreirreducibleSpace X] [Nonempty X] :
    TopologyByExample.AdmitsHSpaceStructure X :=
    TopologyByExample.sober_preirreducible_admitsHSpace
-- sober-implies-quasi-sober: Sober spaces are quasi-sober
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SoberSpace X] :
    QuasiSober X :=
    inferInstance
-- sober-implies-well-filtered: Sober spaces are well-filtered
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SoberSpace X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.wellFilteredSpace_of_soberSpace
-- spectral-implies-compact-open-basis: Spectral spaces have a basis of compact open sets
example (X : Type u) [TopologicalSpace X] [SpectralSpace X] :
    PrespectralSpace X :=
    TopologyByExample.Spectral.prespectral
-- spectral-implies-k2-space: Spectral spaces are compactly generated
example (X : Type u) [TopologicalSpace X] [SpectralSpace X] :
    CompactlyGeneratedSpace X :=
    TopologyByExample.Spectral.k2
-- spectral-implies-sober: Spectral spaces are sober
example (X : Type u) [TopologicalSpace X] [SpectralSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.Spectral.sober
-- star-tree-cozero-obstruction: An obstruction to cozero complementation in a tree of stars
noncomputable example := @TopologyByExample.RigidStarTree.not_cozero
assert_standard_axioms TopologyByExample.RigidStarTree.not_cozero
-- stone-cech-butterfly-under-ch: Butterfly wings in the Stone–Čech remainder under CH
noncomputable example := @TopologyByExample.StoneCechRemainder.exists_butterfly_of_ch
assert_standard_axioms TopologyByExample.StoneCechRemainder.exists_butterfly_of_ch
-- stone-cech-compactification-unique: Uniqueness of the Stone–Čech compactification
noncomputable example := @TopologyByExample.StoneCechConstruction.existsUnique_homeomorph
assert_standard_axioms TopologyByExample.StoneCechConstruction.existsUnique_homeomorph
-- stone-cech-evaluation-extension: The universal extension property of the evaluation compactification
noncomputable example := @TopologyByExample.StoneCechConstruction.existsUnique_extension
assert_standard_axioms TopologyByExample.StoneCechConstruction.existsUnique_extension
-- stone-space-implies-spectral: Stone spaces are spectral
example (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    SpectralSpace X :=
    TopologyByExample.Spectral.of_stone h1
-- stonean-implies-compact: Every space that is Stonean is compact
example (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) :
    CompactSpace X :=
    TopologyByExample.PropertyCombinations.Stonean.toCompact h1
-- stonean-weakly-locally-simply-connected-implies-finite: A space that is Stonean and weakly locally simply connected is finite
example (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) (h2 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    Finite X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T001 _ _ hn h1 h2)
-- strategically-k-menger-implies-k-menger: Strategically k-Menger spaces are k-Menger
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .history X) :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    TopologyByExample.CoverGames.Wins.selection h1
-- strategically-k-menger-implies-strategically-menger: Strategically $k$-Menger spaces are strategically Menger
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .history X) :
    TopologyByExample.CoverGames.Wins .point .fin .history X :=
    TopologyByExample.CoverGames.Wins.point_finite h1
-- strategically-rothberger-gdelta-points-implies-countable: Strategically Rothberger spaces with Gδ points are countable
example (X : Type u) [TopologicalSpace X] (h1 : ∀ x : X, IsGδ ({x} : Set X)) (h2 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    Countable X :=
    TopologyByExample.SatE.countable_of_strategicallyRothberger_gdeltaPoints h1 h2
-- strategically-rothberger-implies-rothberger: Strategically Rothberger spaces are Rothberger
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    TopologyByExample.CoverGames.Wins .point .one .sequence X :=
    TopologyByExample.CoverGames.Wins.selection h1
-- strongly-2-homogeneous-abelian-t0-implies-discrete: Strongly 2-homogeneous T0 spaces with an abelian homeomorphism group are discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] [T0Space X] :
    DiscreteTopology X :=
    TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_abelian_t0_discrete
-- strongly-2-homogeneous-van-douwen-d-space-implies-t1: A space that is strongly 2-homogeneous and a D-space in the sense of van Douwen is T₁
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] (h2 : TopologyByExample.VanDouwenDSpace (X)) :
    T1Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T724 _ _ inferInstance hn h2)
-- strongly-connected-functionally-hausdorff-implies-subsingleton: A strongly connected, functionally Hausdorff space has at most one point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_stronglyConnectedSpace_of_functionallyHausdorffSpace
-- strongly-connected-implies-f-space: Every strongly connected space is an F-space
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.FSpace X :=
    TopologyByExample.stronglyConnected_fSpace
-- strongly-connected-topological-manifold-implies-subsingleton: A space that is strongly connected and a topological manifold has at most one point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] (h2 : TopologyByExample.LocalModels.Manifold false X) :
    Subsingleton X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T362 _ _ inferInstance hn h2)
-- strongly-connected-ultraparacompact-implies-unique-path-class: A space that is strongly connected and ultraparacompact has a unique path class for each pair of points
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] [TopologyByExample.UltraparacompactSpace X] :
    IsEmpty X ∨ SimplyConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T294 _ _ inferInstance inferInstance hn)
-- strongly-connected-ultraparacompact-implies-weakly-locally-compact: A space that is strongly connected and ultraparacompact is weakly locally compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] [TopologyByExample.UltraparacompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T616 _ _ inferInstance inferInstance hn)
-- strongly-paracompact-implies-paracompact: Strongly paracompact spaces are paracompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyParacompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompact_of_strong
-- submetrizable-lindelof-implies-separable-compression: Lindelöf submetrizable spaces have a separable metrizable compression
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] [LindelofSpace X] :
    TopologyByExample.SeparableCompression X :=
    TopologyByExample.SeparableCompression.of_lindelof
-- subsingleton-hfpp-implies-contractible: Subsingleton spaces with the homeomorphism fixed-point property are contractible
example (X : Type u) [TopologicalSpace X] [Subsingleton X] [TopologyByExample.HomeomorphismFixedPointProperty X] :
    ContractibleSpace X :=
    TopologyByExample.CWComplexes.subsingleton_hfpp_contractible
-- subsingleton-implies-abelian-homeomorphism-group: Spaces with at most one point have an abelian homeomorphism group
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.AbelianHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.subsingleton_abelianHomeomorphismGroup
-- subsingleton-implies-aspherical: Subsingleton spaces are aspherical
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.AsphericalSpace X :=
    TopologyByExample.CWComplexes.subsingleton_aspherical
-- subsingleton-implies-biconnected: Spaces with at most one point are biconnected
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.BiconnectedSpace X :=
    inferInstance
-- subsingleton-implies-finite: Spaces with at most one point are finite
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    Finite X :=
    inferInstance
-- subsingleton-implies-open-orbits: Spaces with at most one point have open homeomorphism orbits
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.OpenOrbitsSpace X :=
    TopologyByExample.HomeoGroups.subsingleton_openOrbitsSpace
-- subsingleton-implies-rigid: Every subsingleton space is rigid
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.RigidSpace X :=
    TopologyByExample.subsingleton_rigidSpace
-- subsingleton-implies-torsion-free-homology: Subsingleton spaces have torsion-free homology
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.TorsionFreeHomologySpace X :=
    TopologyByExample.CWComplexes.subsingleton_torsionFreeHomology
-- subsingleton-not-contractible-implies-euler-characteristic-zero: Non-contractible subsingleton spaces have Euler characteristic zero
example (X : Type u) [TopologicalSpace X] [Subsingleton X] (h2 : ¬(ContractibleSpace X)) :
    TopologyByExample.EulerCharacteristicZeroSpace X :=
    TopologyByExample.CWComplexes.subsingleton_not_contractible_eulerCharacteristicZero h2
-- subsingleton-not-empty-space-property-implies-real-tvs-topology: The one-point vector space
example (X : Type u) [TopologicalSpace X] [Subsingleton X] (h2 : ¬(IsEmpty X)) :
    TopologyByExample.RealVectorTopologySpace X :=
    TopologyByExample.RealVectorTopologySpace.of_singleton h2
-- subspace-completely-regular: Subspaces of completely regular spaces are completely regular
noncomputable example := @Topology.IsInducing.completelyRegularSpace
assert_standard_axioms Topology.IsInducing.completelyRegularSpace
-- subspace-regular: Subspaces of regular spaces are regular
noncomputable example := @Topology.IsInducing.regularSpace
assert_standard_axioms Topology.IsInducing.regularSpace
-- sum-abelian-summand-finite-homeo: Sums distinguished by commutativity preserve finite homeomorphism groups
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((PreconnectedSpace X) → (TopologyByExample.AbelianHomeomorphismGroup Y) → (TopologyByExample.FiniteHomeomorphismGroup X) → (TopologyByExample.FiniteHomeomorphismGroup Y) → (TopologyByExample.AbelianHomeomorphismGroup X) ∨ (TopologyByExample.FiniteHomeomorphismGroup (X ⊕ Y))) :=
    fun hc ha h0 h1 ↦ Or.elim (Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)) Or.inl fun hn ↦ Or.inr (by let _ := hc; let _ := ha; let _ := h0; let _ := h1; exact TopologyByExample.HomeoGroups.sum_finiteHomeo_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_nonabelian_abelian (X := X) (Y := Y) hn))
-- sum-abelian-summand-finitely-many-orbits-right: Sums distinguished by commutativity reflect finitely many orbits to the right
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((PreconnectedSpace X) → (TopologyByExample.AbelianHomeomorphismGroup Y) → (TopologyByExample.FinitelyManyOrbitsSpace (X ⊕ Y)) → (TopologyByExample.AbelianHomeomorphismGroup X) ∨ (TopologyByExample.FinitelyManyOrbitsSpace Y)) :=
    fun hc ha h0 ↦ Or.elim (Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)) Or.inl fun hn ↦ Or.inr (by let _ := hc; let _ := ha; let _ := h0; exact (TopologyByExample.HomeoGroups.sum_finitelyManyOrbits_reflects_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_nonabelian_abelian (X := X) (Y := Y) hn)).2)
-- sum-alexandrov: A disjoint sum is Alexandrov iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (AlexandrovDiscrete (X ⊕ Y)) ↔ (AlexandrovDiscrete X) ∧ (AlexandrovDiscrete Y) :=
    TopologyByExample.alexandrovDiscrete_sum_iff
-- sum-aspherical: A disjoint sum is aspherical iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.AsphericalSpace (X ⊕ Y)) ↔ (TopologyByExample.AsphericalSpace X) ∧ (TopologyByExample.AsphericalSpace Y) :=
    TopologyByExample.CWComplexes.sum_aspherical_iff
-- sum-b-space: A disjoint sum is $B$-space iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.BSpace (X ⊕ Y)) ↔ (TopologyByExample.BSpace X) ∧ (TopologyByExample.BSpace Y) :=
    TopologyByExample.bSpace_sum_iff
-- sum-baire: A disjoint sum is Baire iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (BaireSpace (X ⊕ Y)) ↔ (BaireSpace X) ∧ (BaireSpace Y) :=
    TopologyByExample.baireSpace_sum_iff
-- sum-c-space: A disjoint sum is $C$-space iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.CSpace (X ⊕ Y)) ↔ (TopologyByExample.CSpace X) ∧ (TopologyByExample.CSpace Y) :=
    TopologyByExample.cSpace_sum_iff
-- sum-compact-open-homeo-group-reflects: Disjoint sum reflects having a compact-open topological homeomorphism group
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.CompactOpenHomeoGroup (X ⊕ Y)) → (TopologyByExample.CompactOpenHomeoGroup X)) ∧ ((TopologyByExample.CompactOpenHomeoGroup (X ⊕ Y)) → (TopologyByExample.CompactOpenHomeoGroup Y)) :=
    ⟨fun h ↦ (let _ := h; TopologyByExample.sum_compactOpenHomeoGroup_reflects_left (X := X) (Y := Y)), fun h ↦ (let _ := h; TopologyByExample.sum_compactOpenHomeoGroup_reflects_right (X := X) (Y := Y))⟩
-- sum-completely-normal: A disjoint sum is completely normal iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (CompletelyNormalSpace (X ⊕ Y)) ↔ (CompletelyNormalSpace X) ∧ (CompletelyNormalSpace Y) :=
    TopologyByExample.completelyNormalSpace_sum_iff
-- sum-completely-regular: A disjoint sum is completely regular iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (CompletelyRegularSpace (X ⊕ Y)) ↔ (CompletelyRegularSpace X) ∧ (CompletelyRegularSpace Y) :=
    TopologyByExample.completelyRegularSpace_sum_iff
-- sum-connected-homogeneous-compact-not-linearly-orderable: Adding a compact summand to a connected homogeneous noncompact space prevents orderability
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((PreconnectedSpace X) → (TopologyByExample.HomogeneousSpace X) → (CompactSpace Y) → (∃ o : LinearOrder (X ⊕ Y), @OrderTopology (X ⊕ Y) _ o.toPreorder) → (CompactSpace X)) :=
    fun hc hh hk ho ↦ Classical.byContradiction fun hn ↦ by let _ := hc; let _ := hh; let _ := hk; exact TopologyByExample.PolishSpaces.homogeneousSumCompact_not_linearlyOrderable hn ho
-- sum-countable-chain-condition: A disjoint sum satisfies the countable chain condition iff both summands do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (∀ S : Set (Set (X ⊕ Y)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.ccc_sum_iff
-- sum-countable-dimensional: A disjoint sum is countable-dimensional iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.CountableDimensionalSpace (X ⊕ Y)) ↔ (TopologyByExample.CountableDimensionalSpace X) ∧ (TopologyByExample.CountableDimensionalSpace Y) :=
    TopologyByExample.PolishSpaces.sum_countableDimensional_iff
-- sum-countable-extent: A disjoint sum has countable extent iff both summands do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (∀ s : Set (X ⊕ Y), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) ↔ (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) ∧ (∀ s : Set Y, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.countableExtent_sum_iff
-- sum-countable-pi-character: A sum has countable π-character iff both summands do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.CountablePiCharacter (X ⊕ Y)) ↔ (TopologyByExample.CountablePiCharacter X) ∧ (TopologyByExample.CountablePiCharacter Y) :=
    TopologyByExample.CountablePiCharacter.sum
-- sum-ctd-abelian-homeo: Invariant-summand sum preserves abelian homeomorphism group (sum-ctd)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial X] [Nonempty Y] :
    ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.AbelianHomeomorphismGroup X) → (TopologyByExample.AbelianHomeomorphismGroup Y) → (TopologyByExample.AbelianHomeomorphismGroup (X ⊕ Y))) :=
    fun hc htd h1 h2 ↦ by let _ := hc; let _ := htd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_abelian_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_nontrivial_totallyDisconnected (X := X) (Y := Y))
-- sum-ctd-countable-homeo: Invariant-summand sum preserves countable homeomorphism group (sum-ctd)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial X] [Nonempty Y] :
    ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.CountableHomeomorphismGroup X) → (TopologyByExample.CountableHomeomorphismGroup Y) → (TopologyByExample.CountableHomeomorphismGroup (X ⊕ Y))) :=
    fun hc htd h1 h2 ↦ by let _ := hc; let _ := htd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_countableHomeo_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_nontrivial_totallyDisconnected (X := X) (Y := Y))
-- sum-ctd-open-orbits-right: Invariant-summand sum reflects open orbits to right summand (sum-ctd)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial X] [Nonempty Y] :
    ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.OpenOrbitsSpace (X ⊕ Y)) → (TopologyByExample.OpenOrbitsSpace Y)) :=
    fun hc htd h1 ↦ by let _ := hc; let _ := htd; let _ := h1; exact (TopologyByExample.HomeoGroups.sum_openOrbits_reflects_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_nontrivial_totallyDisconnected (X := X) (Y := Y))).2
-- sum-ctd-rigid: Invariant-summand sum preserves rigid (sum-ctd)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial X] [Nonempty Y] :
    ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.RigidSpace X) → (TopologyByExample.RigidSpace Y) → (TopologyByExample.RigidSpace (X ⊕ Y))) :=
    fun hc htd h1 h2 ↦ by let _ := hc; let _ := htd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_rigid_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_nontrivial_totallyDisconnected (X := X) (Y := Y))
-- sum-cw-complex: A disjoint sum is a CW-complex iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.CWComplexSpace (X ⊕ Y)) ↔ (TopologyByExample.CWComplexSpace X) ∧ (TopologyByExample.CWComplexSpace Y) :=
    TopologyByExample.CWComplexes.sum_cwComplexSpace_iff
-- sum-d-space: A disjoint sum is $d$-space iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.DSpace (X ⊕ Y)) ↔ (TopologyByExample.DSpace X) ∧ (TopologyByExample.DSpace Y) :=
    TopologyByExample.dSpace_sum_iff
-- sum-dn-countable-homeo: Invariant-summand sum preserves countable homeomorphism group (sum-dn)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology X) → (TopologyByExample.CountableHomeomorphismGroup X) → (TopologyByExample.CountableHomeomorphismGroup Y) → (TopologyByExample.HasIsolatedPoint Y) ∨ (TopologyByExample.CountableHomeomorphismGroup (X ⊕ Y))) :=
    fun hd h1 h2 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint Y)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_countableHomeo_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_discrete_noIso (X := X) (Y := Y) hno))
-- sum-dn-finite-homeo: Invariant-summand sum preserves finite homeomorphism group (sum-dn)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology X) → (TopologyByExample.FiniteHomeomorphismGroup X) → (TopologyByExample.FiniteHomeomorphismGroup Y) → (TopologyByExample.HasIsolatedPoint Y) ∨ (TopologyByExample.FiniteHomeomorphismGroup (X ⊕ Y))) :=
    fun hd h1 h2 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint Y)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_finiteHomeo_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_discrete_noIso (X := X) (Y := Y) hno))
-- sum-dn-hfpp-right: Invariant-summand sum inherits HFPP from right summand (sum-dn)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology X) → (TopologyByExample.HomeomorphismFixedPointProperty Y) → (TopologyByExample.HasIsolatedPoint Y) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (X ⊕ Y))) :=
    fun hd h1 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint Y)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; exact TopologyByExample.HomeoGroups.sum_hfpp_of_right_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_discrete_noIso (X := X) (Y := Y) hno))
-- sum-finite-homeo-reflects: Disjoint sum reflects having a finite homeomorphism group
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.FiniteHomeomorphismGroup (X ⊕ Y)) → (TopologyByExample.FiniteHomeomorphismGroup X)) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (X ⊕ Y)) → (TopologyByExample.FiniteHomeomorphismGroup Y)) :=
    ⟨fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.sum_finiteHomeo_reflects (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.sum_finiteHomeo_reflects (X := X) (Y := Y)).2)⟩
-- sum-finite: Disjoint sums and finiteness
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (Finite (X ⊕ Y)) ↔ (Finite X) ∧ (Finite Y) :=
    TopologyByExample.CompactHausdorff.sum_finite_iff
-- sum-fully-t4-summands: A disjoint sum is fully $T_4$ iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.FullyT4Space (X ⊕ Y)) ↔ (TopologyByExample.FullyT4Space X) ∧ (TopologyByExample.FullyT4Space Y) :=
    TopologyByExample.CoreSumTransfers.fullyT4Space_sum_iff
-- sum-functionally-hausdorff: A disjoint sum is functionally Hausdorff iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.FunctionallyHausdorffSpace (X ⊕ Y)) ↔ (TopologyByExample.FunctionallyHausdorffSpace X) ∧ (TopologyByExample.FunctionallyHausdorffSpace Y) :=
    TopologyByExample.functionallyHausdorffSpace_sum_iff
-- sum-has-closed-point: Disjoint sums preserve having a closed point
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint (X ⊕ Y))) ∧ ((TopologyByExample.HasClosedPoint Y) → (TopologyByExample.HasClosedPoint (X ⊕ Y))) :=
    ⟨fun h ↦ by let := h; exact TopologyByExample.hasClosedPoint_sum_left, fun h ↦ by let := h; exact TopologyByExample.hasClosedPoint_sum_right⟩
-- sum-has-nontrivial-convergent-sequence: A disjoint sum has a nontrivial convergent sequence iff at least one summand does
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasNontrivialConvergentSequence X) → (TopologyByExample.HasNontrivialConvergentSequence (X ⊕ Y))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence Y) → (TopologyByExample.HasNontrivialConvergentSequence (X ⊕ Y))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (X ⊕ Y)) → (TopologyByExample.HasNontrivialConvergentSequence X) ∨ (TopologyByExample.HasNontrivialConvergentSequence Y)) :=
    ⟨fun h ↦ TopologyByExample.CompactHausdorff.hasNontrivialConvergentSequence_sum_iff.2 (Or.inl h), fun h ↦ TopologyByExample.CompactHausdorff.hasNontrivialConvergentSequence_sum_iff.2 (Or.inr h), fun h ↦ TopologyByExample.CompactHausdorff.hasNontrivialConvergentSequence_sum_iff.1 h⟩
-- sum-hereditarily-lindelof: A disjoint sum is hereditarily Lindelöf iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (HereditarilyLindelofSpace (X ⊕ Y)) ↔ (HereditarilyLindelofSpace X) ∧ (HereditarilyLindelofSpace Y) :=
    TopologyByExample.hereditarilyLindelofSpace_sum_iff
-- sum-hfpp-reflects: Disjoint sum reflects the homeomorphism fixed-point property to at least one summand
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HomeomorphismFixedPointProperty (X ⊕ Y)) → (TopologyByExample.HomeomorphismFixedPointProperty X) ∨ (TopologyByExample.HomeomorphismFixedPointProperty Y)) :=
    fun h ↦ Or.elim (Classical.em (TopologyByExample.HomeomorphismFixedPointProperty X)) Or.inl fun h1 ↦ Or.elim (Classical.em (TopologyByExample.HomeomorphismFixedPointProperty Y)) Or.inr fun h2 ↦ False.elim (TopologyByExample.HomeoGroups.sum_not_hfpp_of_both h1 h2 h)
-- sum-k2-hausdorff: A disjoint sum is $k_2$-Hausdorff iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.CompactTests.KTwoHausdorff (X ⊕ Y)) ↔ (TopologyByExample.CompactTests.KTwoHausdorff X) ∧ (TopologyByExample.CompactTests.KTwoHausdorff Y) :=
    TopologyByExample.SatX2.kTwoHausdorff_sum_iff
-- sum-lindelof: A disjoint sum is Lindelöf iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (LindelofSpace (X ⊕ Y)) ↔ (LindelofSpace X) ∧ (LindelofSpace Y) :=
    TopologyByExample.lindelofSpace_sum_iff
-- sum-linearly-orderable-noncompact: Disjoint sums of noncompact linearly orderable spaces
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → (∃ o : LinearOrder Y, @OrderTopology Y _ o.toPreorder) → (CompactSpace X) ∨ (CompactSpace Y) ∨ (∃ o : LinearOrder (X ⊕ Y), @OrderTopology (X ⊕ Y) _ o.toPreorder)) :=
    fun hX hY ↦ or_iff_not_imp_left.mpr fun hnX ↦ or_iff_not_imp_left.mpr fun hnY ↦ TopologyByExample.PolishSpaces.sum_linearlyOrderable_of_noncompact hnX hnY hX hY
-- sum-locally-arc-connected: A disjoint sum is locally arc connected iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.LocallyInjectivelyPathConnectedSpace (X ⊕ Y)) ↔ (TopologyByExample.LocallyInjectivelyPathConnectedSpace X) ∧ (TopologyByExample.LocallyInjectivelyPathConnectedSpace Y) :=
    TopologyByExample.locallyInjectivelyPathConnectedSpace_sum_iff
-- sum-locally-connected-mismatch-not-homogeneous: Disjoint sum of a locally connected and a non-locally-connected space is not homogeneous
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((LocallyConnectedSpace X) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → (LocallyConnectedSpace Y)) ∧ ((LocallyConnectedSpace Y) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → (LocallyConnectedSpace X)) :=
    ⟨fun h1 h2 ↦ by let := h1; exact by_contra fun hY ↦ TopologyByExample.PolishSpaces.sum_not_homogeneous_of_locallyConnected_not_locallyConnected hY h2, fun h1 h2 ↦ by let := h1; exact by_contra fun hX ↦ TopologyByExample.PolishSpaces.sum_not_homogeneous_of_not_locallyConnected_locallyConnected hX h2⟩
-- sum-locally-connected: A disjoint sum is locally connected iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (LocallyConnectedSpace (X ⊕ Y)) ↔ (LocallyConnectedSpace X) ∧ (LocallyConnectedSpace Y) :=
    TopologyByExample.locallyConnectedSpace_sum_iff
-- sum-metacompact: A disjoint sum is metacompact iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.MetacompactSpace (X ⊕ Y)) ↔ (TopologyByExample.MetacompactSpace X) ∧ (TopologyByExample.MetacompactSpace Y) :=
    TopologyByExample.metacompactSpace_sum_iff
-- sum-metrizable: A disjoint sum is metrizable iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologicalSpace.MetrizableSpace (X ⊕ Y)) ↔ (TopologicalSpace.MetrizableSpace X) ∧ (TopologicalSpace.MetrizableSpace Y) :=
    TopologyByExample.metrizableSpace_sum_iff
-- sum-mismatch-not-homogeneous: Disjoint sum with mismatched local compactness or total disconnectedness is not homogeneous
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((LocallyCompactSpace X) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → (LocallyCompactSpace Y)) ∧ ((LocallyCompactSpace Y) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → (LocallyCompactSpace X)) ∧ ((TotallyDisconnectedSpace X) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → (TotallyDisconnectedSpace Y)) ∧ ((TotallyDisconnectedSpace Y) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → (TotallyDisconnectedSpace X)) :=
    ⟨fun h1 h2 ↦ by let := h1; exact by_contra fun hY ↦ TopologyByExample.PolishSpaces.sum_not_homogeneous_of_locallyCompact_not_locallyCompact hY h2, fun h1 h2 ↦ by let := h1; exact by_contra fun hX ↦ TopologyByExample.PolishSpaces.sum_not_homogeneous_of_not_locallyCompact_locallyCompact hX h2, fun h1 h2 ↦ by let := h1; exact by_contra fun hY ↦ TopologyByExample.PolishSpaces.sum_not_homogeneous_of_totallyDisconnected_not_totallyDisconnected hY h2, fun h1 h2 ↦ by let := h1; exact by_contra fun hX ↦ TopologyByExample.PolishSpaces.sum_not_homogeneous_of_not_totallyDisconnected_totallyDisconnected hX h2⟩
-- sum-nd-finitely-many-orbits-right: Invariant-summand sum reflects finitely many orbits to right summand (sum-nd)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology Y) → (TopologyByExample.FinitelyManyOrbitsSpace (X ⊕ Y)) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.FinitelyManyOrbitsSpace Y)) :=
    fun hd h1 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint X)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; exact (TopologyByExample.HomeoGroups.sum_finitelyManyOrbits_reflects_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_noIso_discrete (X := X) (Y := Y) hno)).2)
-- sum-nd-hfpp-right: Invariant-summand sum inherits HFPP from right summand (sum-nd)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology Y) → (TopologyByExample.HomeomorphismFixedPointProperty Y) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (X ⊕ Y))) :=
    fun hd h1 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint X)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; exact TopologyByExample.HomeoGroups.sum_hfpp_of_right_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_noIso_discrete (X := X) (Y := Y) hno))
-- sum-nd-open-orbits-left: Invariant-summand sum reflects open orbits to left summand (sum-nd)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology Y) → (TopologyByExample.OpenOrbitsSpace (X ⊕ Y)) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.OpenOrbitsSpace X)) :=
    fun hd h1 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint X)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; exact (TopologyByExample.HomeoGroups.sum_openOrbits_reflects_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_noIso_discrete (X := X) (Y := Y) hno)).1)
-- sum-nd-torsion-homeo: Invariant-summand sum preserves torsion homeomorphism group (sum-nd)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology Y) → (TopologyByExample.TorsionHomeomorphismGroup X) → (TopologyByExample.TorsionHomeomorphismGroup Y) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.TorsionHomeomorphismGroup (X ⊕ Y))) :=
    fun hd h1 h2 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint X)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_torsion_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_noIso_discrete (X := X) (Y := Y) hno))
-- sum-noetherian: A disjoint sum is Noetherian iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologicalSpace.NoetherianSpace (X ⊕ Y)) ↔ (TopologicalSpace.NoetherianSpace X) ∧ (TopologicalSpace.NoetherianSpace Y) :=
    TopologyByExample.noetherianSpace_sum_iff
-- sum-not-rigid-clauses: A disjoint sum is rigid only if both summands are rigid
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.RigidSpace (X ⊕ Y)) → (TopologyByExample.RigidSpace X)) ∧ ((TopologyByExample.RigidSpace (X ⊕ Y)) → (TopologyByExample.RigidSpace Y)) :=
    ⟨fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.sum_not_rigid_of_left hX h, fun h ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.sum_not_rigid_of_right hY h⟩
-- sum-not-ultraconnected: A disjoint sum of two nonempty spaces is not ultraconnected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.UltraconnectedSpace (X ⊕ Y)) → False) :=
    TopologyByExample.not_ultraconnectedSpace_sum
-- sum-omega-bounded: ω-boundedness and disjoint sums
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (∀ s : Set (X ⊕ Y), s.Countable → IsCompact (closure s)) ↔ (∀ s : Set X, s.Countable → IsCompact (closure s)) ∧ (∀ s : Set Y, s.Countable → IsCompact (closure s)) :=
    (TopologyByExample.Factors.ClosedCover.sum (X := X) (Y := Y)).omega_iff
-- sum-open-path-components: A disjoint sum has open path components iff both summands do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.LocalHomotopy.OpenPathComponents ((X ⊕ Y))) ↔ (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∧ (TopologyByExample.LocalHomotopy.OpenPathComponents (Y)) :=
    TopologyByExample.SatX2.openPathComponents_sum_iff
-- sum-partition-topology: The disjoint sum of two partition spaces has a partition topology
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.PartitionTopologySpace X] [TopologyByExample.PartitionTopologySpace Y] :
    TopologyByExample.PartitionTopologySpace (X ⊕ Y) :=
    TopologyByExample.PartitionTopologySpace.sum
-- sum-scott: A disjoint sum is Scott-topologised iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.ScottTopologySpace (X ⊕ Y)) ↔ (TopologyByExample.ScottTopologySpace X) ∧ (TopologyByExample.ScottTopologySpace Y) :=
    TopologyByExample.scottTopologySpace_sum_iff
-- sum-second-countable: A disjoint sum is second countable iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (SecondCountableTopology (X ⊕ Y)) ↔ (SecondCountableTopology X) ∧ (SecondCountableTopology Y) :=
    TopologyByExample.secondCountableTopology_sum_iff
-- sum-semilocally-simply-connected: A disjoint sum is semilocally simply connected iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.LocalHomotopy.SemiSimple ((X ⊕ Y))) ↔ (TopologyByExample.LocalHomotopy.SemiSimple (X)) ∧ (TopologyByExample.LocalHomotopy.SemiSimple (Y)) :=
    TopologyByExample.LocalHomotopy.sum_semiSimple_iff
-- sum-sigma-compact: A disjoint sum is σ-compact iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (SigmaCompactSpace (X ⊕ Y)) ↔ (SigmaCompactSpace X) ∧ (SigmaCompactSpace Y) :=
    TopologyByExample.sigmaCompactSpace_sum_iff
-- sum-sober: A disjoint sum is sober iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.SoberSpace (X ⊕ Y)) ↔ (TopologyByExample.SoberSpace X) ∧ (TopologyByExample.SoberSpace Y) :=
    TopologyByExample.soberSpace_sum_iff
-- sum-strongly-connected-summands: If a disjoint sum is strongly connected, so are both summands
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.StronglyConnectedSpace (X ⊕ Y)) → (TopologyByExample.StronglyConnectedSpace X)) ∧ ((TopologyByExample.StronglyConnectedSpace (X ⊕ Y)) → (TopologyByExample.StronglyConnectedSpace Y)) :=
    ⟨fun _ ↦ TopologyByExample.stronglyConnectedSpace_of_sum_left (Y := Y), fun _ ↦ TopologyByExample.stronglyConnectedSpace_of_sum_right (X := X)⟩
-- sum-t0: A disjoint sum is T₀ iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (T0Space (X ⊕ Y)) ↔ (T0Space X) ∧ (T0Space Y) :=
    TopologyByExample.t0Space_sum_iff
-- sum-t1: A disjoint sum is T₁ iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (T1Space (X ⊕ Y)) ↔ (T1Space X) ∧ (T1Space Y) :=
    TopologyByExample.t1Space_sum_iff
-- sum-t2: A disjoint sum is Hausdorff iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (T2Space (X ⊕ Y)) ↔ (T2Space X) ∧ (T2Space Y) :=
    TopologyByExample.t2Space_sum_iff
-- sum-td-connected-symmetry: Symmetry properties of a disjoint sum of a totally disconnected and a nontrivial connected space
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nontrivial Y] :
    ((TopologicalSpace.SeparableSpace X) → (TopologicalSpace.SeparableSpace Y) → (TotallyDisconnectedSpace X) → (PreconnectedSpace Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (TopologyByExample.CountableDenseHomogeneousSpace X)) ∧ ((TopologicalSpace.SeparableSpace X) → (TopologicalSpace.SeparableSpace Y) → (TotallyDisconnectedSpace X) → (PreconnectedSpace Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (TopologyByExample.CountableDenseHomogeneousSpace Y)) ∧ ((TotallyDisconnectedSpace X) → (PreconnectedSpace Y) → (TopologyByExample.RigidSpace X) → (TopologyByExample.RigidSpace Y) → (TopologyByExample.RigidSpace (X ⊕ Y))) ∧ ((TotallyDisconnectedSpace X) → (PreconnectedSpace Y) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → False) :=
    ⟨fun h1 h2 h3 h4 h5 ↦ by let := h1; let := h2; let := h3; let := h4; exact (TopologyByExample.PolishSpaces.sum_cdh_iff_of_totallyDisconnected_connected_nontrivial.1 h5).1, fun h1 h2 h3 h4 h5 ↦ by let := h1; let := h2; let := h3; let := h4; exact (TopologyByExample.PolishSpaces.sum_cdh_iff_of_totallyDisconnected_connected_nontrivial.1 h5).2, fun h1 h2 h3 h4 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.sum_rigid_iff_of_totallyDisconnected_connected_nontrivial.2 ⟨h3, h4⟩, fun h1 h2 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.sum_not_homogeneous_of_totallyDisconnected_connected_nontrivial⟩
-- sum-torsion-free-fundamental-group: A disjoint sum has a torsion-free fundamental group iff both summands do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.TorsionFreeFundamentalGroupSpace (X ⊕ Y)) ↔ (TopologyByExample.TorsionFreeFundamentalGroupSpace X) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace Y) :=
    TopologyByExample.CWComplexes.sum_torsionFreeFundamentalGroup_iff
-- sum-torsion-homeo-reflects: Disjoint sum reflects having a torsion homeomorphism group
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.TorsionHomeomorphismGroup (X ⊕ Y)) → (TopologyByExample.TorsionHomeomorphismGroup X)) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (X ⊕ Y)) → (TopologyByExample.TorsionHomeomorphismGroup Y)) :=
    ⟨fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.sum_torsion_reflects (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.sum_torsion_reflects (X := X) (Y := Y)).2)⟩
-- sum-totally-separated: A disjoint sum is totally separated iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TotallySeparatedSpace (X ⊕ Y)) ↔ (TotallySeparatedSpace X) ∧ (TotallySeparatedSpace Y) :=
    TopologyByExample.totallySeparatedSpace_sum_iff
-- sum-weak-hausdorff: A disjoint sum is weak Hausdorff iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.WeakHausdorffSpace (X ⊕ Y)) ↔ (TopologyByExample.WeakHausdorffSpace X) ∧ (TopologyByExample.WeakHausdorffSpace Y) :=
    TopologyByExample.SatX2.weakHausdorff_sum_iff
-- sum-weight-at-most-c: A disjoint sum has weight at most the continuum iff both summands do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.WeightAtMostContinuum (X ⊕ Y)) ↔ (TopologyByExample.WeightAtMostContinuum X) ∧ (TopologyByExample.WeightAtMostContinuum Y) :=
    TopologyByExample.CompactHausdorff.weightAtMostContinuum_sum_iff
-- t-d-c-space-implies-alexandrov: $T_D$ $C$-spaces are Alexandrov
example (X : Type u) [TopologicalSpace X] [TopologyByExample.TDSpace X] [TopologyByExample.CSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.alexandrovDiscrete_of_tdSpace_of_cSpace
-- t-d-scott-implies-alexandrov: $T_D$ spaces with the Scott topology are Alexandrov
example (X : Type u) [TopologicalSpace X] [TopologyByExample.TDSpace X] [TopologyByExample.ScottTopologySpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.alexandrovDiscrete_of_tdSpace_of_scott
-- t0-bihomogeneous-implies-t1: T₀ bihomogeneous spaces are T₁
example (X : Type u) [TopologicalSpace X] [T0Space X] [TopologyByExample.BihomogeneousSpace X] :
    T1Space X :=
    TopologyByExample.t0_bihomogeneous_t1
-- t0-normal-dispersion-point-locally-connected-implies-completely-normal: T₀ normal locally connected spaces with a dispersion point are completely normal
example (X : Type u) [TopologicalSpace X] [T0Space X] [NormalSpace X] [TopologyByExample.HasDispersionPoint X] [LocallyConnectedSpace X] :
    CompletelyNormalSpace X :=
    TopologyByExample.completelyNormalSpace_of_t0_normal_hasDispersionPoint_locallyConnected
-- t0-normal-dispersion-point-locally-connected-implies-scattered: T₀ normal locally connected spaces with a dispersion point are scattered
example (X : Type u) [TopologicalSpace X] [T0Space X] [NormalSpace X] [TopologyByExample.HasDispersionPoint X] [LocallyConnectedSpace X] :
    TopologyByExample.ScatteredSpace X :=
    TopologyByExample.scatteredSpace_of_t0_normal_hasDispersionPoint_locallyConnected
-- t0-regular-implies-urysohn: Regular T₀ spaces are Urysohn
example (X : Type u) [TopologicalSpace X] [T0Space X] [RegularSpace X] :
    T25Space X :=
    TopologyByExample.t25Space_of_t0Space_of_regularSpace
-- t1-biconnected-implies-totally-path-disconnected: T₁ biconnected spaces are totally path disconnected
example (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.BiconnectedSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.totallyPathDisconnectedSpace_of_t1Space_of_biconnectedSpace
-- t1-countable-sets-closed-countable-tightness-implies-discrete: A space that is T₁ and has all countable subsets closed and has countable tightness is discrete
example (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.CountableSetsClosed X] [TopologyByExample.CountablyTightSpace X] :
    DiscreteTopology X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f14_1 _ _ inferInstance inferInstance inferInstance hn)
-- t1-dispersion-implies-hfpp: Every homeomorphism of a T₁ space with a dispersion point has a fixed point
example (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.HomeomorphismFixedPointProperty X :=
    TopologyByExample.hasDispersionPoint_hfpp
-- t1-locally-connected-biconnected-implies-hyperconnected: T₁ locally connected biconnected spaces are hyperconnected
example (X : Type u) [TopologicalSpace X] [T1Space X] [LocallyConnectedSpace X] [TopologyByExample.BiconnectedSpace X] :
    PreirreducibleSpace X :=
    TopologyByExample.preirreducibleSpace_of_t1Space_of_locallyConnectedSpace_of_biconnectedSpace
-- t1-p-space-scattered-implies-compact-open-homeo-group: The compact-open topology on the homeomorphism group of a scattered T₁ P-space
example (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.PSpace X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.HarvestedImplications.compactOpenHomeoGroup_of_t1_pSpace_scattered
-- t1-pseudonormal-implies-regular: Pseudonormal T₁ spaces are regular
example (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular
-- t1-semiregular-implies-semi-hausdorff: Semiregular T₁ spaces are semi-Hausdorff
example (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.SemiregularSpace X] :
    TopologyByExample.SemiHausdorffSpace X :=
    TopologyByExample.SemiHausdorffSpace.of_semiregular
-- t2-extremally-disconnected-p-space-below-measurable-implies-discrete: Extremally disconnected Hausdorff $P$-spaces below measurable cardinals
example (X : Type u) [TopologicalSpace X] [T2Space X] [ExtremallyDisconnected X] [TopologyByExample.PSpace X] [TopologyByExample.BelowMeasurable X] :
    DiscreteTopology X :=
    TopologyByExample.PiReal4.extremal_discrete
-- t2-implies-k1-hausdorff: Hausdorff spaces are $k_1$-Hausdorff
example (X : Type u) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.CompactTests.KOneHausdorff X :=
    TopologyByExample.CompactTests.t2_k1h
-- t2-locally-countable-implies-totally-path-disconnected: A space that is Hausdorff and locally countable is totally path disconnected
example (X : Type u) [TopologicalSpace X] [T2Space X] [TopologyByExample.LocallyCountableSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a6_1 _ _ inferInstance inferInstance hn)
-- t2-radial-separable-implies-cardinality-at-most-c: Hausdorff radial separable spaces have cardinality at most continuum
example (X : Type u) [TopologicalSpace X] [T2Space X] [TopologyByExample.RadialSpace X] [TopologicalSpace.SeparableSpace X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.t2_radial_separable_cardAtMostContinuum
-- tenth-power-presentation-relation: A tenth power relation from a pair of group relations
noncomputable example := @TopologyByExample.FivePresentation.tenth
assert_standard_axioms TopologyByExample.FivePresentation.tenth
-- topological-manifold-compact-not-subsingleton-implies-not-contractible: A compact manifold with at least two points is not contractible
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold false X) [CompactSpace X] (h3 : ¬(Subsingleton X)) :
    ¬(ContractibleSpace X) :=
    TopologyByExample.LocalModels.Manifold.not_contractible h1 h3
-- topological-manifold-implies-locally-n-euclidean: Topological manifolds are locally n-Euclidean
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold false X) :
    TopologyByExample.LocalModels.Fixed false X :=
    TopologyByExample.LocalModels.dimension h1
-- topological-manifold-ultraparacompact-implies-embeddable-in-real-line: A space that is a topological manifold and ultraparacompact is embeddable in the real line
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold false X) [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.EmbeddableInRealLine X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T655 _ _ hn h1 inferInstance)
-- topological-manifold-with-boundary-implies-locally-n-euclidean-half-space: Topological manifolds with boundary are locally an n-dimensional Euclidean half-space
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold true X) :
    TopologyByExample.LocalModels.Fixed true X :=
    TopologyByExample.LocalModels.dimension h1
-- topological-manifold-with-boundary-totally-disconnected-implies-countable: A space that is a topological manifold with boundary and totally disconnected is countable
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold true X) [TotallyDisconnectedSpace X] :
    Countable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.m1_1 _ _ h1 inferInstance hn)
-- toronto-closed-beta-nat: From a copy of βℕ to a closed copy in a Toronto space
noncomputable example := @TopologyByExample.TorontoBeta.closed_copy
assert_standard_axioms TopologyByExample.TorontoBeta.closed_copy
-- toronto-not-countable-spread-cardinality-aleph-one-implies-discrete: Toronto spaces of size $\aleph_1$ with uncountable spread are discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.TorontoSpace X] (h2 : ¬(TopologyByExample.CountableSpread X)) (h3 : Cardinal.mk X = Cardinal.aleph 1) :
    DiscreteTopology X :=
    TopologyByExample.TorontoSpace.discrete_of_uncountable_spread h2 h3
-- toronto-small-closed: Proper closed subsets of Toronto spaces without isolated points
noncomputable example := @TopologyByExample.TorontoBeta.small_closed
assert_standard_axioms TopologyByExample.TorontoBeta.small_closed
-- torsion-free-homology-for-path-components: Torsion-free homology passes to unions of path components
noncomputable example := @TopologyByExample.ComponentInclusion.torsionFree_of_components
assert_standard_axioms TopologyByExample.ComponentInclusion.torsionFree_of_components
-- totally-disconnected-implies-t1: Totally disconnected spaces are T₁
example (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    T1Space X :=
    inferInstance
-- totally-disconnected-weakly-contractible-implies-arc-connected: A space that is totally disconnected and weakly contractible is arc connected
example (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.InjectivelyPathConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T772 _ _ hn inferInstance h2)
-- totally-disconnected-weakly-contractible-implies-cardinality-at-most-c: A space that is totally disconnected and weakly contractible has cardinality at most $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    Cardinal.mk X ≤ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T577 _ _ hn inferInstance h2)
-- totally-disconnected-weakly-contractible-implies-collectionwise-normal: A space that is totally disconnected and weakly contractible is collectionwise normal
example (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.CollectionwiseNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T277 _ _ hn inferInstance h2)
-- totally-disconnected-weakly-contractible-implies-countable-tightness: A space that is totally disconnected and weakly contractible has countable tightness
example (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.CountablyTightSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T243 _ _ hn inferInstance h2)
-- totally-disconnected-weakly-contractible-implies-go-space: A space that is totally disconnected and weakly contractible is a GO-space
example (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.GeneralizedOrderedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T432 _ _ hn inferInstance h2)
-- totally-disconnected-weakly-contractible-implies-strongly-kc: A space that is totally disconnected and weakly contractible is strongly KC
example (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.StronglyKCSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T589 _ _ hn inferInstance h2)
-- totally-disconnected-weakly-locally-contractible-implies-countable-tightness: A space that is totally disconnected and weakly locally contractible has countable tightness
example (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.CountablyTightSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T109 _ _ hn inferInstance h2)
-- totally-path-disconnected-finitely-generated-homology-implies-finite: Totally path disconnected spaces with finitely generated total homology are finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [TopologyByExample.FinitelyGeneratedHomologySpace X] :
    Finite X :=
    TopologyByExample.TotallyPathDisconnectedSpace.finite_of_finitelyGeneratedHomology
-- totally-separated-homogeneous-compact-open-homeo-group-implies-locally-compact: Homogeneous totally separated spaces with a compact-open topological homeomorphism group are locally compact
example (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.CompactOpenHomeoGroup X] :
    LocallyCompactSpace X :=
    TopologyByExample.HomeoGroups.locallyCompact_of_totallySeparated_homogeneous_compactOpenHomeoGroup
-- totally-separated-implies-connected-quasicomponents: Totally separated spaces have connected quasicomponents
example (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] :
    TopologyByExample.ConnectedQuasicomponents X :=
    TopologyByExample.ConnectedQuasicomponents.of_totallySeparated
-- totally-separated-implies-totally-disconnected: Totally separated spaces are totally disconnected
example (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] :
    TotallyDisconnectedSpace X :=
    inferInstance
-- totally-separated-weakly-locally-simply-connected-implies-alpha-1-5: A space that is totally separated and weakly locally simply connected is $\alpha_{1.5}$
example (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.Alpha.Space .half X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T524 _ _ hn inferInstance h2)
-- tower-countable-sets-bounded: Every countable set of indices of a tower is bounded
noncomputable example := @TopologyByExample.IsTower.exists_forall_lt_of_countable
assert_standard_axioms TopologyByExample.IsTower.exists_forall_lt_of_countable
-- tower-number-continuum-compact-t2-card-at-most-c-implies-sequentially-compact: Under $\mathfrak{t} = \mathfrak{c}$, compact Hausdorff spaces of cardinality at most continuum are sequentially compact
noncomputable example := @TopologyByExample.CompactHausdorff.towerNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
assert_standard_axioms TopologyByExample.CompactHausdorff.towerNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
-- tower-number-le-splitting-number: The tower number is at most the splitting number
noncomputable example := @TopologyByExample.CardinalCharacteristics.towerNumber_le_splittingNumber
assert_standard_axioms TopologyByExample.CardinalCharacteristics.towerNumber_le_splittingNumber
-- tower-number-uncountable: The tower number is uncountable
noncomputable example := @TopologyByExample.aleph_one_le_towerNumber
assert_standard_axioms TopologyByExample.aleph_one_le_towerNumber
-- two-pole-extension-congruence: Homeomorphisms extend to two-pole extensions
noncomputable example := @TopologyByExample.TwoPoleExtension.congr
assert_standard_axioms TopologyByExample.TwoPoleExtension.congr
-- two-pole-extension-open-embedding: The original space is open in its two-pole extension
noncomputable example := @TopologyByExample.TwoPoleExtension.openEmbedding
assert_standard_axioms TopologyByExample.TwoPoleExtension.openEmbedding
-- two-pole-extension-pair-subcover: Open covers of a two-pole extension have subcovers of size at most two
noncomputable example := @TopologyByExample.TwoPoleExtension.pair_subcover
assert_standard_axioms TopologyByExample.TwoPoleExtension.pair_subcover
-- two-pole-extension-path-connected: The two-pole extension of a nonempty space is path connected
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.PathPreconnectedSpace (TopologyByExample.TwoPoleExtension X))) :=
    TopologyByExample.TwoPoleExtension.pathConnected
-- ultraconnected-has-closed-point-implies-compact: Ultraconnected spaces with a closed point are compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.HasClosedPoint X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_ultraconnectedSpace_of_hasClosedPoint
-- ultraconnected-has-cut-point-implies-has-closed-point: Cut points of ultraconnected spaces are closed
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.HasCutPoint X] :
    TopologyByExample.HasClosedPoint X :=
    TopologyByExample.HasCutPoint.closed_of_ultraconnected
-- ultraconnected-implies-path-connected: Ultraconnected spaces are path connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    inferInstance
-- ultraconnected-locally-arc-connected-implies-arc-connected: Ultraconnected locally arc connected spaces are arc connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] :
    TopologyByExample.InjectivelyPathConnectedSpace X :=
    TopologyByExample.injectivelyPathConnectedSpace_of_ultraconnected_locally
-- ultraconnected-r0-implies-indiscrete: Ultraconnected R₀ spaces are indiscrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [R0Space X] :
    IndiscreteTopology X :=
    TopologyByExample.indiscreteTopology_of_ultraconnectedSpace_of_r0Space
-- ultrafilter-corkscrew-tree-homeomorphism-fixed-point-property: Fixed points of homeomorphisms of ultrafilter corkscrew trees
noncomputable example := @TopologyByExample.UltrafilterCorkscrewTree.homeomorphismFixedPointProperty
assert_standard_axioms TopologyByExample.UltrafilterCorkscrewTree.homeomorphismFixedPointProperty
-- ultrafilter-space-extremally-disconnected: The space of ultrafilters on a set is extremally disconnected
noncomputable example := @TopologyByExample.extremallyDisconnected_ultrafilter
assert_standard_axioms TopologyByExample.extremallyDisconnected_ultrafilter
-- ultrafilter-space-not-scattered: The space of ultrafilters on an infinite set is not scattered
noncomputable example := @TopologyByExample.not_scatteredSpace_ultrafilter
assert_standard_axioms TopologyByExample.not_scatteredSpace_ultrafilter
-- ultraparacompact-component-equivalence: An ultraparacompact space has the homotopy type of its component space
noncomputable example := @TopologyByExample.UltraparacompactSpace.homotopyEquiv
assert_standard_axioms TopologyByExample.UltraparacompactSpace.homotopyEquiv
-- ultraparacompact-connected-t1-implies-subsingleton: Connected T₁ ultraparacompact spaces have at most one point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraparacompactSpace X] [PreconnectedSpace X] [T1Space X] :
    Subsingleton X :=
    TopologyByExample.SatV1.subsingleton_of_ultraparacompact_preconnected
-- ultraparacompact-finitely-generated-homology: Finite generation of homology for ultraparacompact spaces
noncomputable example := @TopologyByExample.UltraparacompactSpace.fg_iff
assert_standard_axioms TopologyByExample.UltraparacompactSpace.fg_iff
-- ultraparacompact-implies-subparacompact: Ultraparacompact spaces are subparacompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.SubparacompactSpace X :=
    TopologyByExample.subpara_of_ultra
-- ultraparacompact-implies-trivial-first-homology: Ultraparacompact spaces have trivial first homology
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.TrivialFirstHomologySpace X :=
    TopologyByExample.UltraparacompactSpace.trivialFirst
-- ultraparacompact-implies-ultranormal: A space that is ultraparacompact is ultranormal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f7_1 _ _ inferInstance hn)
-- ultraparacompact-metrizable-implies-linearly-orderable: Ultraparacompact metrizable spaces are linearly orderable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraparacompactSpace X] [TopologicalSpace.MetrizableSpace X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.OrderedPartition.orderable
-- ultraparacompact-positive-homology: Positive homology of ultraparacompact spaces vanishes
noncomputable example := @TopologyByExample.UltraparacompactSpace.positiveHomology
assert_standard_axioms TopologyByExample.UltraparacompactSpace.positiveHomology
-- ultraparacompact-prod-discrete-left: A product with a discrete first factor preserves ultraparacompact spaces
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((DiscreteTopology X) → (TopologyByExample.UltraparacompactSpace Y) → (TopologyByExample.UltraparacompactSpace (X × Y))) :=
    fun h h' ↦ by let := h; let := h'; exact TopologyByExample.ultra_prod_left
-- ultraparacompact-prod-discrete-right: A product with a discrete second factor preserves ultraparacompact spaces
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.UltraparacompactSpace X) → (DiscreteTopology Y) → (TopologyByExample.UltraparacompactSpace (X × Y))) :=
    fun h h' ↦ by let := h; let := h'; exact TopologyByExample.ultra_prod
-- ultraparacompact-weak-hausdorff-implies-sober: A space that is ultraparacompact and weak Hausdorff is sober
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraparacompactSpace X] [TopologyByExample.WeakHausdorffSpace X] :
    TopologyByExample.SoberSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T229 _ _ hn inferInstance inferInstance)
-- uncountable-free-set: Uncountable free sets for finite set mappings
noncomputable example := @TopologyByExample.IncidenceChain.free_set
assert_standard_axioms TopologyByExample.IncidenceChain.free_set
-- uncountable-hyperconnected-block: Rigidity of the uncountable hyperconnected block
noncomputable example := @TopologyByExample.LargeBlockTrees.classify_block
assert_standard_axioms TopologyByExample.LargeBlockTrees.classify_block
-- uniform-cone-arc-connected-unconditional: Uniform-height cones are arc connected
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.UniformCone X))) :=
    TopologyByExample.UniformCone.injectivelyPathConnectedSpace_any
-- uniform-cone-cardinality-at-most-2-to-c: Uniform cones and cardinality at most $2^{\mathfrak{c}}$
example (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk (TopologyByExample.UniformCone X) ≤ 2 ^ Cardinal.continuum) ↔ (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.GapTransfers.cardinalityAtMostTwoToContinuum_uniformCone_iff
-- uniform-cone-closed-discrete-continuum: Uniform cones preserve closed discrete subsets of cardinality $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] (h1 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :
    ∃ s : Set (TopologyByExample.UniformCone X), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.GapTransfers.closedDiscreteContinuum_uniformCone h1
-- uniform-cone-completely-metrizable-reflection: Complete metrizability of a uniform-height cone passes to its original space
example (X : Type u) [TopologicalSpace X] :
    ((TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.UniformCone X)) → (TopologicalSpace.IsCompletelyMetrizableSpace X)) :=
    fun h ↦ by let := h; exact TopologyByExample.UniformCone.isCompletelyMetrizableSpace_of
-- uniform-cone-completely-normal-reflection: Completely normal uniform-height cones have completely normal bases
example (X : Type u) [TopologicalSpace X] :
    ((CompletelyNormalSpace (TopologyByExample.UniformCone X)) → (CompletelyNormalSpace X)) :=
    fun _ ↦ TopologyByExample.UniformCone.completelyNormalSpace_of
-- uniform-cone-completely-regular: Uniform-height cones and complete regularity
example (X : Type u) [TopologicalSpace X] :
    ((CompletelyRegularSpace X) → (CompletelyRegularSpace (TopologyByExample.UniformCone X))) ∧ ((CompletelyRegularSpace (TopologyByExample.UniformCone X)) → (CompletelyRegularSpace X)) :=
    ⟨fun _ ↦ TopologyByExample.UniformCone.completelyRegularSpace, fun _ ↦ TopologyByExample.UniformCone.completelyRegularSpace_of⟩
-- uniform-cone-contains-beta-nat: Uniform-height cones and containing a copy of βℕ
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone X)) ↔ (TopologyByExample.ContainsBetaNat X) :=
    TopologyByExample.CompactHausdorff.uniformCone_containsBetaNat_iff
-- uniform-cone-contractible: Every uniform cone is contractible
example (X : Type u) [TopologicalSpace X] :
    ((ContractibleSpace (TopologyByExample.UniformCone X))) :=
    TopologyByExample.GapTransfers.contractibleSpace_uniformCone
-- uniform-cone-countable-chain-condition: Uniform-height cones and the countable chain condition
example (X : Type u) [TopologicalSpace X] :
    (∀ S : Set (Set (TopologyByExample.UniformCone X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.CompactHausdorff.uniformCone_ccc_iff
-- uniform-cone-countably-compact: Uniform-height cones and countable compactness
example (X : Type u) [TopologicalSpace X] :
    (CountablyCompactSpace (TopologyByExample.UniformCone X)) ↔ (CountablyCompactSpace X) :=
    TopologyByExample.UniformCone.countablyCompactSpace_iff
-- uniform-cone-density-at-most-c: The uniform-height cone has density at most continuum iff its base does
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Cardinals.density (TopologyByExample.UniformCone X) ≤ Cardinal.continuum) ↔ (TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) :=
    TopologyByExample.SmallDensity.uniformCone
-- uniform-cone-locally-arc-connected: Uniform-height cones preserve local arc connectedness
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.LocallyInjectivelyPathConnectedSpace X) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace (TopologyByExample.UniformCone X))) :=
    fun _ ↦ TopologyByExample.UniformCone.locallyInjectivelyPathConnectedSpace
-- uniform-cone-locally-connected: Uniform-height cones preserve local connectedness
example (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] :
    LocallyConnectedSpace (TopologyByExample.UniformCone X) :=
    TopologyByExample.UniformCone.locallyConnectedSpace
-- uniform-cone-locally-path-connected: Uniform-height cones preserve local path connectedness
example (X : Type u) [TopologicalSpace X] :
    ((LocallyPathConnectedSpace X) → (LocallyPathConnectedSpace (TopologyByExample.UniformCone X))) :=
    fun _ ↦ TopologyByExample.UniformCone.locallyPathConnectedSpace
-- uniform-cone-normal-reflection: Normal uniform-height cones have normal bases
example (X : Type u) [TopologicalSpace X] :
    ((NormalSpace (TopologyByExample.UniformCone X)) → (NormalSpace X)) :=
    fun _ ↦ TopologyByExample.UniformCone.normalSpace_of
-- uniform-cone-not-biconnected: Uniform-height cones over nonempty spaces are not biconnected
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.BiconnectedSpace (TopologyByExample.UniformCone X)) → False) :=
    TopologyByExample.UniformCone.not_biconnectedSpace
-- uniform-cone-second-countable-reflection: Second countability of a uniform-height cone passes to its original space
example (X : Type u) [TopologicalSpace X] :
    ((SecondCountableTopology (TopologyByExample.UniformCone X)) → (SecondCountableTopology X)) :=
    fun _ ↦ TopologyByExample.UniformCone.secondCountableTopology_of_uniformCone
-- uniform-cone-sequential: Uniform-height cones and sequentiality
example (X : Type u) [TopologicalSpace X] :
    (SequentialSpace (TopologyByExample.UniformCone X)) ↔ (SequentialSpace X) :=
    TopologyByExample.CompactHausdorff.uniformCone_sequential_iff
-- uniform-cone-t2-reflection: Hausdorff uniform-height cones have Hausdorff bases
example (X : Type u) [TopologicalSpace X] :
    ((T2Space (TopologyByExample.UniformCone X)) → (T2Space X)) :=
    fun _ ↦ TopologyByExample.UniformCone.t2Space_of
-- uniform-cone-weakly-locally-compact: Uniform-height cones are weakly locally compact if and only if the original space is compact
example (X : Type u) [TopologicalSpace X] :
    ((CompactSpace X) → (WeaklyLocallyCompactSpace (TopologyByExample.UniformCone X))) ∧ ((WeaklyLocallyCompactSpace (TopologyByExample.UniformCone X)) → (CompactSpace X)) :=
    ⟨TopologyByExample.UniformCone.weaklyLocallyCompactSpace_iff.mpr, TopologyByExample.UniformCone.weaklyLocallyCompactSpace_iff.mp⟩
-- unique-sequential-limits-path-connected-implies-arc-connected: Unique sequential limits, Path connected implies Arc connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    TopologyByExample.InjectivelyPathConnectedSpace X :=
    TopologyByExample.injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace
-- uniquely-homogeneous-aspherical: Asphericity descends from the uniquely homogeneous extension
noncomputable example := @TopologyByExample.RigidStarTree.aspherical
assert_standard_axioms TopologyByExample.RigidStarTree.aspherical
-- uniquely-homogeneous-extension: An embedding in a uniquely homogeneous space preserving maps from connected metric domains
noncomputable example := @TopologyByExample.RigidStarTree.extension
assert_standard_axioms TopologyByExample.RigidStarTree.extension
-- uniquely-homogeneous-fundamental-group: Fundamental groups in the uniquely homogeneous extension
noncomputable example := @TopologyByExample.RigidStarTree.fundamental_split
assert_standard_axioms TopologyByExample.RigidStarTree.fundamental_split
-- uniquely-homogeneous-hfpp-implies-subsingleton: Uniquely homogeneous spaces with the homeomorphism fixed-point property have at most one point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] [TopologyByExample.HomeomorphismFixedPointProperty X] :
    Subsingleton X :=
    TopologyByExample.HomeoGroups.uniquelyHomogeneous_hfpp_subsingleton
-- uniquely-homogeneous-homeomorphism-fpp-implies-finite: Every uniquely homogeneous space with the homeomorphism fixed-point property is finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] [TopologyByExample.HomeomorphismFixedPointProperty X] :
    Finite X :=
    TopologyByExample.SampleTrivialResolutions.finite_of_uniquelyHomogeneous_homeomorphismFixedPointProperty
-- uniquely-homogeneous-not-connected-implies-discrete: Disconnected uniquely homogeneous spaces are discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] (h2 : ¬(PreconnectedSpace X)) :
    DiscreteTopology X :=
    TopologyByExample.HomeoGroups.uniquelyHomogeneous_disconnected_discrete h2
-- van-mill-translation-subgroup: Van Mill’s translation subgroup theorem
noncomputable example := @TopologyByExample.VanMill.exists_translation_subgroup_of_manyJoins
assert_standard_axioms TopologyByExample.VanMill.exists_translation_subgroup_of_manyJoins
-- vector-space-no-cut-point: Real topological vector spaces of dimension at least two have no cut point
noncomputable example := @TopologyByExample.CutMore.vector
assert_standard_axioms TopologyByExample.CutMore.vector
-- w-space-locally-countable-implies-first-countable: Locally countable $W$-spaces are first countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.WSpace X] [TopologyByExample.LocallyCountableSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.WSpace.of_locally_countable
-- w-space-t2-countable-spread-implies-gdelta-points: Hausdorff $W$-spaces with countable spread have $G_\delta$ points
example (X : Type u) [TopologicalSpace X] [TopologyByExample.WSpace X] [T2Space X] [TopologyByExample.CountableSpread X] :
    ∀ x : X, IsGδ ({x} : Set X) :=
    TopologyByExample.WSpace.gdelta_of_spread
-- weak-hausdorff-contains-beta-nat-implies-not-pseudoradial: A pseudoradial weak Hausdorff space cannot contain $\beta\mathbb N$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.WeakHausdorffSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.RadialMore.Pseudo X) :=
    TopologyByExample.not_pseudo_of_beta
-- weakly-contractible-from-compact-subsets: Weak contractibility from contractions on compact sets
noncomputable example := @TopologyByExample.LocalHomotopy.weakContractible_of_compact_subsets
assert_standard_axioms TopologyByExample.LocalHomotopy.weakContractible_of_compact_subsets
-- weakly-contractible-zero-dimensional-implies-baire: A space that is weakly contractible and zero-dimensional is a Baire space
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    BaireSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T232 _ _ hn h1 inferInstance)
-- weakly-contractible-zero-dimensional-implies-countable-extent: A space that is weakly contractible and zero-dimensional has countable extent
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T354 _ _ hn h1 inferInstance)
-- weakly-contractible-zero-dimensional-implies-sigma-locally-finite-base: A space that is weakly contractible and zero-dimensional has a σ-locally finite base
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T757 _ _ hn h1 inferInstance)
-- weakly-lindelof-paracompact-implies-lindelof: Weakly Lindelöf paracompact spaces are Lindelöf
example (X : Type u) [TopologicalSpace X] [TopologyByExample.WeaklyLindelofSpace X] [ParacompactSpace X] :
    LindelofSpace X :=
    TopologyByExample.WeaklyLindelofSpace.lindelof
-- weakly-locally-compact-implies-k1-space: Weakly locally compact spaces are $k_1$-spaces
example (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] :
    CompactlyCoherentSpace X :=
    inferInstance
-- weakly-locally-compact-kc-implies-locally-relatively-compact: Every weakly locally compact KC space is locally relatively compact
example (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    TopologyByExample.SizeThreeGapResolutions.locallyRelativelyCompactSpace_of_weaklyLocallyCompact_kc
-- weakly-locally-compact-kc-square-implies-t2: Weakly locally compact, KC square implies Hausdorff
example (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [TopologyByExample.KCSquare X] :
    T2Space X :=
    TopologyByExample.t2Space_of_weaklyLocallyCompactSpace_of_kcSquare
-- weakly-locally-compact-para-lindelof-regular-implies-strongly-paracompact: Star-finite refinements from compact neighbourhoods
example (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [TopologyByExample.ParaLindelofSpace X] [RegularSpace X] :
    TopologyByExample.StronglyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.strong_of_para_regular
-- weakly-locally-compact-perfectly-normal-implies-first-countable: Weakly locally compact perfectly normal spaces are first countable
example (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_weaklyLocallyCompactSpace_of_perfectlyNormalSpace
-- weakly-locally-compact-r1-gdelta-space-implies-first-countable: Countable bases from compact neighbourhoods and closed Gδ sets
example (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [R1Space X] [TopologyByExample.GDeltaSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.first_of_weak_r1_gdelta
-- weakly-locally-compact-r1-implies-completely-regular: Complete regularity from compact neighbourhoods
example (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [R1Space X] :
    CompletelyRegularSpace X :=
    TopologyByExample.completelyRegular_of_weak_r1
-- weakly-locally-compact-r1-implies-strongly-choquet: Weakly locally compact R₁ spaces are strongly Choquet
example (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [R1Space X] :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.StronglyChoquetSpace.weak
-- weakly-locally-compact-sigma-compact-implies-hemicompact: Weakly locally compact $\sigma$-compact spaces are hemicompact
example (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [SigmaCompactSpace X] :
    TopologyByExample.CompactTests.Hemicompact X :=
    TopologyByExample.CompactTests.weak_sigma_hemi
-- weakly-locally-compact-t2-biconnected-implies-subsingleton: Weakly locally compact Hausdorff biconnected spaces have at most one point
example (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [T2Space X] [TopologyByExample.BiconnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_weaklyLocallyCompactSpace_of_t2Space_of_biconnectedSpace
-- weakly-locally-compact-t2-cardinality-at-most-c-implies-weight-at-most-c: Locally compact Hausdorff spaces of cardinality at most $\mathfrak{c}$ have weight at most $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [T2Space X] (h3 : Cardinal.mk X ≤ Cardinal.continuum) :
    TopologyByExample.WeightAtMostContinuum X :=
    TopologyByExample.weaklyLocallyCompact_t2_cardAtMostContinuum_weightAtMostContinuum h3
-- weakly-locally-compact-t2-implies-cech-complete: Weakly locally compact Hausdorff spaces are Čech complete
example (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [T2Space X] :
    TopologyByExample.CechCompleteSpace X :=
    TopologyByExample.CechCompleteSpace.of_weaklyLocallyCompact
-- weakly-locally-simply-connected-implies-open-path-components: Weakly locally simply connected spaces have open path components
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.LocalHomotopy.OpenPathComponents (X) :=
    TopologyByExample.LocalHomotopy.paths_of_weak h1
-- wedge-abelian-reflects: A closed-point wedge passes commutativity of fundamental groups to its summands
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.AbelianFundamentalGroupSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.AbelianFundamentalGroupSpace Y)) :=
    ⟨fun hX hY h ↦ by let := hX; let := hY; let := h; exact TopologyByExample.SatX2.Wedge.abelian_left_of_wedge (X := X) (Y := Y), fun hX hY h ↦ by let := hX; let := hY; let := h; exact TopologyByExample.SatX2.Wedge.abelian_right_of_wedge (X := X) (Y := Y)⟩
-- wedge-anticompact: Anticompactness and closed-point wedges
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.AnticompactSpace X) → (TopologyByExample.AnticompactSpace Y) → (TopologyByExample.AnticompactSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.AnticompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.AnticompactSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.AnticompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.AnticompactSpace Y)) :=
    ⟨fun _ _ hx hy ↦ (TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).anti_iff.mpr ⟨hx,hy⟩, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).anti_iff.mp h).1, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).anti_iff.mp h).2⟩
-- wedge-aspherical-reflects: A closed-point wedge reflects asphericity to its summands
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.AsphericalSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.AsphericalSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.AsphericalSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.AsphericalSpace Y)) :=
    ⟨fun hX hY h ↦ by let := hX; let := hY; let := h; exact TopologyByExample.SatX2.Wedge.aspherical_left_of_wedge (X := X) (Y := Y), fun hX hY h ↦ by let := hX; let := hY; let := h; exact TopologyByExample.SatX2.Wedge.aspherical_right_of_wedge (X := X) (Y := Y)⟩
-- wedge-cardinality-less-than-c: Closed-point wedges preserve cardinality less than $\mathfrak{c}$
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (h1 : Cardinal.mk X < Cardinal.continuum) (h2 : Cardinal.mk Y < Cardinal.continuum) :
    Cardinal.mk (TopologyByExample.ClosedPointWedge X Y) < Cardinal.continuum :=
    TopologyByExample.GapTransfers.cardinalityLessThanContinuum_wedge h1 h2
-- wedge-closed-discrete-continuum: Closed-point wedges preserve closed discrete subsets of cardinality $\mathfrak{c}$
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → (∃ s : Set (TopologyByExample.ClosedPointWedge X Y), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (∃ s : Set Y, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → (∃ s : Set (TopologyByExample.ClosedPointWedge X Y), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s)) :=
    ⟨fun h1 h2 h ↦ (let _ := h1; let _ := h2; TopologyByExample.GapTransfers.closedDiscreteContinuum_wedge_left h), fun h1 h2 h ↦ (let _ := h1; let _ := h2; TopologyByExample.GapTransfers.closedDiscreteContinuum_wedge_right h)⟩
-- wedge-coherent: The closed-point wedge of coherent spaces is coherent
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CoherentSpace X) → (TopologyByExample.CoherentSpace Y) → (TopologyByExample.CoherentSpace (TopologyByExample.ClosedPointWedge X Y))) :=
    fun hX hY hx hy ↦ by let := hX; let := hY; let := hx; let := hy; exact TopologyByExample.ClosedPointWedge.coherentSpace
-- wedge-core-compact: A closed-point wedge is core-compact iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CoreCompactSpace X) → (TopologyByExample.CoreCompactSpace Y) → (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.CoreCompactSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.CoreCompactSpace Y)) :=
    ⟨fun hX hY hx hy ↦ by let := hX; let := hY; exact TopologyByExample.ClosedPointWedge.coreCompactSpace_iff.mpr ⟨hx, hy⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.coreCompactSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.coreCompactSpace_iff.mp h).2⟩
-- wedge-countable-chain-condition: Closed-point wedges and the countable chain condition
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (TopologyByExample.ClosedPointWedge X Y)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (∀ S : Set (Set (TopologyByExample.ClosedPointWedge X Y)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (∀ S : Set (Set (TopologyByExample.ClosedPointWedge X Y)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_ccc_iff).mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_ccc_iff).mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_ccc_iff).mp h).2⟩
-- wedge-countably-compact: Closed-point wedges and countable compactness
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (CountablyCompactSpace X) → (CountablyCompactSpace Y) → (CountablyCompactSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (CountablyCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (CountablyCompactSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (CountablyCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (CountablyCompactSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.countablyCompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.countablyCompactSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.countablyCompactSpace_iff.mp h).2⟩
-- wedge-countably-metacompact: Closed-point wedges and countably metacompact
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CountablyMetacompactSpace X) → (TopologyByExample.CountablyMetacompactSpace Y) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.CountablyMetacompactSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.CountablyMetacompactSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.countablyMetacompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.countablyMetacompactSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.countablyMetacompactSpace_iff.mp h).2⟩
-- wedge-discrete: Closed-point wedges and discrete
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (DiscreteTopology X) → (DiscreteTopology Y) → (DiscreteTopology (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (DiscreteTopology (TopologyByExample.ClosedPointWedge X Y)) → (DiscreteTopology X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (DiscreteTopology (TopologyByExample.ClosedPointWedge X Y)) → (DiscreteTopology Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.discreteTopology_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.discreteTopology_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.discreteTopology_iff.mp h).2⟩
-- wedge-eberlein-compact: Closed-point wedges and Eberlein compactness
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.EberleinCompactSpace X) → (TopologyByExample.EberleinCompactSpace Y) → (TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.EberleinCompactSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.EberleinCompactSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_eberleinCompact_iff).mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_eberleinCompact_iff).mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_eberleinCompact_iff).mp h).2⟩
-- wedge-finite-cantor-bendixson-rank: Finite Cantor–Bendixson rank and closed-point wedges
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.FiniteCantorBendixsonRankSpace X) → (TopologyByExample.FiniteCantorBendixsonRankSpace Y) → (TopologyByExample.FiniteCantorBendixsonRankSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.FiniteCantorBendixsonRankSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.FiniteCantorBendixsonRankSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.FiniteCantorBendixsonRankSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.FiniteCantorBendixsonRankSpace Y)) :=
    ⟨fun _ _ hx hy ↦ (TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).rank_iff.mpr ⟨hx,hy⟩, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).rank_iff.mp h).1, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).rank_iff.mp h).2⟩
-- wedge-finite-dimensional: Closed-point wedges and finite dimensionality
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.FiniteDimensionalSpace X) → (TopologyByExample.FiniteDimensionalSpace Y) → (TopologyByExample.FiniteDimensionalSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.FiniteDimensionalSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.FiniteDimensionalSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.FiniteDimensionalSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.FiniteDimensionalSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.PolishSpaces.wedge_finiteDimensional_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.PolishSpaces.wedge_finiteDimensional_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.PolishSpaces.wedge_finiteDimensional_iff.mp h).2⟩
-- wedge-kc-space: The KC property and closed-point wedges
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.KCSpace X) → (TopologyByExample.KCSpace Y) → (TopologyByExample.KCSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.KCSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.KCSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.KCSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.KCSpace Y)) :=
    ⟨fun _ _ hx hy ↦ (TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).kc_iff.mpr ⟨hx,hy⟩, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).kc_iff.mp h).1, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).kc_iff.mp h).2⟩
-- wedge-lindelof: Closed-point wedges and the Lindelöf property
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (LindelofSpace X) → (LindelofSpace Y) → (LindelofSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (LindelofSpace (TopologyByExample.ClosedPointWedge X Y)) → (LindelofSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (LindelofSpace (TopologyByExample.ClosedPointWedge X Y)) → (LindelofSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.lindelofSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.lindelofSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.lindelofSpace_iff.mp h).2⟩
-- wedge-locally-arc-connected: Closed-point wedges and locally arc connected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace X) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace Y) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.locallyInjectivelyPathConnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.locallyInjectivelyPathConnectedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.locallyInjectivelyPathConnectedSpace_iff.mp h).2⟩
-- wedge-noetherian: Noetherian spaces and closed-point wedges
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologicalSpace.NoetherianSpace X) → (TopologicalSpace.NoetherianSpace Y) → (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologicalSpace.NoetherianSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologicalSpace.NoetherianSpace Y)) :=
    ⟨fun _ _ hx hy ↦ (TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).noetherian_iff.mpr ⟨hx,hy⟩, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).noetherian_iff.mp h).1, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).noetherian_iff.mp h).2⟩
-- wedge-not-biconnected-right: Wedging a connected nontrivial space with a connected space without a dispersion point is not biconnected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (PreconnectedSpace X) → (PreconnectedSpace Y) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.HasDispersionPoint Y)) :=
    fun hX hY hc1 hc2 hb ↦ by by_contra hnd; let := hX; let := hY; let := hc1; let := hc2; exact TopologyByExample.ClosedPointWedge.not_biconnectedSpace_of_not_hasDispersionPoint_right hnd hb
-- wedge-not-cdh-lc-crowded-nlc: Closed-point wedges mixing a crowded locally compact Hausdorff summand with a nowhere locally compact summand are not countable dense homogeneous
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T2Space X) → (SecondCountableTopology (TopologyByExample.ClosedPointWedge X Y)) → (LocallyCompactSpace X) → (TopologyByExample.NowhereLocallyCompactSpace Y) → (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.HasIsolatedPoint X)) :=
    fun hX hY ht2 hsc hlc hnlc hcdh ↦ by let := hX; let := hY; let := ht2; let := hsc; let := hlc; let := hnlc; exact Classical.byContradiction fun hno ↦ TopologyByExample.PolishSpaces.wedge_not_cdh_of_lc_crowded_nlc hno hcdh
-- wedge-not-homogeneous-nlc-lc: Closed-point wedges mixing nowhere locally compact and locally compact summands are not homogeneous
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.NowhereLocallyCompactSpace X) → (T2Space Y) → (LocallyCompactSpace Y) → (TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedPointWedge X Y)) → False) :=
    fun hX hY hnlc ht2 hlc ↦ by let := hX; let := hY; let := hnlc; let := ht2; let := hlc; exact TopologyByExample.PolishSpaces.wedge_not_homogeneous_of_nowhereLocallyCompact_locallyCompact
-- wedge-not-homogeneous-td-conn: Closed-point wedges mixing totally disconnected and connected nontrivial summands are not homogeneous
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial X] [Nontrivial Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TotallyDisconnectedSpace X) → (PreconnectedSpace Y) → (TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedPointWedge X Y)) → False) :=
    fun hX hY htd hc ↦ by let := hX; let := hY; let := htd; let := hc; exact TopologyByExample.PolishSpaces.wedge_not_homogeneous_of_totallyDisconnected_connected
-- wedge-not-hyperconnected: Closed-point wedges of spaces with at least two points are not hyperconnected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial X] [Nontrivial Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (PreirreducibleSpace (TopologyByExample.ClosedPointWedge X Y)) → False) :=
    fun hX hY h ↦ by let := hX; let := hY; exact TopologyByExample.ClosedPointWedge.not_preirreducibleSpace h
-- wedge-not-nowhere-locally-compact-right: Closed-point wedges with a nontrivial locally compact Hausdorff right summand are not nowhere locally compact
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T2Space Y) → (LocallyCompactSpace Y) → (TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → False) :=
    fun hX hY ht2 hlc ↦ by let := hX; let := hY; let := ht2; let := hlc; exact TopologyByExample.PolishSpaces.wedge_not_nowhereLocallyCompact_of_locallyCompact_right
-- wedge-not-nowhere-locally-compact: Closed-point wedges with a nontrivial locally compact Hausdorff summand are not nowhere locally compact
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T2Space X) → (LocallyCompactSpace X) → (TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → False) :=
    fun hX hY ht2 hlc ↦ by let := hX; let := hY; let := ht2; let := hlc; exact TopologyByExample.PolishSpaces.wedge_not_nowhereLocallyCompact_of_locallyCompact_left
-- wedge-radial: Closed-point wedges and radiality
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.RadialSpace X) → (TopologyByExample.RadialSpace Y) → (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.RadialSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.RadialSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_radial_iff).mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_radial_iff).mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_radial_iff).mp h).2⟩
-- wedge-reflects-coherent: Coherence passes from a closed-point wedge to its summands
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CoherentSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.CoherentSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CoherentSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.CoherentSpace Y)) :=
    ⟨fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.reflectCoherent h).1,
 fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.reflectCoherent h).2⟩
-- wedge-sequential: Closed-point wedge is sequential iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SequentialSpace X) → (SequentialSpace Y) → (SequentialSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SequentialSpace (TopologyByExample.ClosedPointWedge X Y)) → (SequentialSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SequentialSpace (TopologyByExample.ClosedPointWedge X Y)) → (SequentialSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_sequential_iff).mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_sequential_iff).mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_sequential_iff).mp h).2⟩
-- wedge-sequentially-compact: Closed-point wedges and sequential compactness
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SeqCompactSpace X) → (SeqCompactSpace Y) → (SeqCompactSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SeqCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (SeqCompactSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SeqCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (SeqCompactSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.seqCompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.seqCompactSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.seqCompactSpace_iff.mp h).2⟩
-- wedge-t1: Closed-point wedges and T₁
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T1Space X) → (T1Space Y) → (T1Space (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T1Space (TopologyByExample.ClosedPointWedge X Y)) → (T1Space X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T1Space (TopologyByExample.ClosedPointWedge X Y)) → (T1Space Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.t1Space_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.t1Space_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.t1Space_iff.mp h).2⟩
-- wedge-ultraconnected-simply-connected: A closed-point wedge with an ultraconnected right summand is simply connected iff the left summand is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.UltraconnectedSpace Y) → (SimplyConnectedSpace X) → (SimplyConnectedSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.UltraconnectedSpace Y) → (SimplyConnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (SimplyConnectedSpace X)) :=
    ⟨fun hX hY hU hS ↦ by let := hX; let := hY; let := hU; let := hS; exact TopologyByExample.SatX2.Wedge.simplyConnected_wedge_of_ultraconnected, fun hX hY hU h ↦ by let := hX; let := hY; let := hU; let := h; exact TopologyByExample.SatX2.Wedge.simplyConnected_left_of_wedge (X := X) (Y := Y)⟩
-- wedge-ultraconnected: Closed-point wedges and ultraconnected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.UltraconnectedSpace Y) → (TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.UltraconnectedSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.UltraconnectedSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.ultraconnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.ultraconnectedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.ultraconnectedSpace_iff.mp h).2⟩
-- wedge-uniquely-homogeneous-rigid: Marking a point of a uniquely homogeneous space by a rigid wedge
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T1Space X) → (TopologyByExample.UniquelyHomogeneousSpace X) → (TopologyByExample.UltraconnectedSpace Y) → (Nontrivial Y) → (TopologyByExample.RigidSpace Y) → (TopologyByExample.RigidSpace (TopologyByExample.ClosedPointWedge X Y))) :=
    fun hX hY hT hU hC hN hR ↦ by let := hX; let := hY; let := hT; let := hU; let := hC; let := hN; let := hR; exact TopologyByExample.ClosedPointWedge.rigid_of_unique
-- wedge-urysohn: Closed-point wedges and Urysohn
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T25Space X) → (T25Space Y) → (T25Space (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T25Space (TopologyByExample.ClosedPointWedge X Y)) → (T25Space X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T25Space (TopologyByExample.ClosedPointWedge X Y)) → (T25Space Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.t25Space_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.t25Space_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.t25Space_iff.mp h).2⟩
-- wedge-weight-at-most-c: Closed-point wedges and weight at most continuum
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.WeightAtMostContinuum X) → (TopologyByExample.WeightAtMostContinuum Y) → (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.WeightAtMostContinuum X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.WeightAtMostContinuum Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_weightAtMostContinuum_iff).mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_weightAtMostContinuum_iff).mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_weightAtMostContinuum_iff).mp h).2⟩
-- well-based-countable-first-countable-product-pseudoradial: Products of well-based spaces with countable first countable spaces are pseudoradial
noncomputable example := @TopologyByExample.RadialMore.plank
assert_standard_axioms TopologyByExample.RadialMore.plank
-- well-based-countable-tightness-implies-first-countable: Well-based spaces of countable tightness are first countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.WellBased X] [TopologyByExample.CountablyTightSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.RadialMore.tight
-- well-based-gdelta-points-implies-first-countable: Well-based spaces with $G_\delta$ points are first countable
example (X : Type u) [TopologicalSpace X] (h1 : ∀ x : X, IsGδ ({x} : Set X)) [TopologyByExample.RadialMore.WellBased X] :
    FirstCountableTopology X :=
    TopologyByExample.SatD.wellBased_gdeltaPoints_firstCountable h1
-- well-filtered-core-compact-t0-implies-sober: Well-filtered core-compact T₀ spaces are sober
example (X : Type u) [TopologicalSpace X] [T0Space X] [TopologyByExample.WellFilteredSpace X] [TopologyByExample.CoreCompactSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.soberSpace_of_wellFiltered_of_coreCompact
-- well-filtered-finite-nonisolated-compacts: Well-filteredness from finite intersections with the nonisolated points
noncomputable example := @TopologyByExample.wellFiltered_of_finite_nonisolated_compacts
assert_standard_axioms TopologyByExample.wellFiltered_of_finite_nonisolated_compacts
-- well-filtered-locally-compact-t0-implies-sober: Locally compact well-filtered T₀ spaces are sober
example (X : Type u) [TopologicalSpace X] [T0Space X] [TopologyByExample.WellFilteredSpace X] [LocallyCompactSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.soberSpace_of_wellFiltered_of_locallyCompact
-- well-order-closed-rays-open-scattered: A well-ordered space whose closed initial rays are open is scattered
noncomputable example := @TopologyByExample.scatteredSpace_of_isOpen_Iic
assert_standard_axioms TopologyByExample.scatteredSpace_of_isOpen_Iic
-- well-order-conditionally-complete: Every bounded subset of a well-ordered set has a least upper bound
noncomputable example := @TopologyByExample.exists_isLUB_and_exists_isGLB_of_wellFoundedLT
assert_standard_axioms TopologyByExample.exists_isLUB_and_exists_isGLB_of_wellFoundedLT
-- zero-dimensional-chart-cover: Combining covers by zero-dimensional subspaces
noncomputable example := @TopologyByExample.EuclideanEmbeddable.combine
assert_standard_axioms TopologyByExample.EuclideanEmbeddable.combine
-- zero-dimensional-disjoint-neighbourhoods: Disjoint open refinements near a zero-dimensional subspace
noncomputable example := @TopologyByExample.EuclideanEmbeddable.disjoint_cover
assert_standard_axioms TopologyByExample.EuclideanEmbeddable.disjoint_cover
-- zero-dimensional-implies-torsion-free-fundamental-group: Zero-dimensional spaces have torsion-free fundamental groups
example (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X :=
    TopologyByExample.LocalHomotopy.torsionFree_of_zeroDimensional
-- zero-dimensional-lindelof-implies-ultraparacompact: Zero-dimensional Lindelöf spaces are ultraparacompact
example (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] [LindelofSpace X] :
    TopologyByExample.UltraparacompactSpace X :=
    TopologyByExample.ultra_of_zero_lindelof
-- zero-dimensional-polish-abelian-homeo-implies-finite: Zero-dimensional Polish spaces with an abelian homeomorphism group are finite
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [SecondCountableTopology X] [ZeroDimensionalSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.polish_zeroDim_abelian_finite
-- zero-dimensional-second-countable-t1-implies-embeddable-in-real-line: Zero-dimensional second-countable T1 spaces embed in the real line
example (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] :
    TopologyByExample.EmbeddableInRealLine X :=
    TopologyByExample.PolishSpaces.zeroDimensional_secondCountable_t1_embeddableInRealLine
-- zero-dimensional-t2-few-orbits-countable-homeo-implies-finite: Zero-dimensional Hausdorff spaces with few orbits and countably many homeomorphisms are finite
example (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] [T2Space X] [TopologyByExample.FinitelyManyOrbitsSpace X] [TopologyByExample.CountableHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.finite_of_zeroDimensional_fewOrbits

end TopologyByExample.Generated.ContentCheck.Theorems02
