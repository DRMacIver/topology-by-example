/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Prelude
public import TopologyByExample.Axioms.ProperForcingAxiom
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Cardinals.Qualitative
public import TopologyByExample.Cardinals.StandardQualitative
public import TopologyByExample.ForbiddenTriples.Cardinals
public import TopologyByExample.ForbiddenTriples.Games
public import TopologyByExample.ForbiddenTriples.GamesCompact
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions0
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions1
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions2
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions3
public import TopologyByExample.ForbiddenTriples.LocalCharts
public import TopologyByExample.ForbiddenTriples.LocalPaths
public import TopologyByExample.ForbiddenTriples.LocalSpheres
public import TopologyByExample.ForbiddenTriples.LocalTransitive
public import TopologyByExample.ForbiddenTriples.Orbits
public import TopologyByExample.ForbiddenTriples.Separation
public import TopologyByExample.ForbiddenTriples.SeparationSequences
public import TopologyByExample.ForbiddenTriples.SeparationTransitive
public import TopologyByExample.ForbiddenTriples.SeparationUniform
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Operators.CofiniteRefinement
public import TopologyByExample.Operators.CoherentRetract
public import TopologyByExample.Operators.CoreCardinalityTransfers
public import TopologyByExample.Operators.CoreDuplicateTransfers
public import TopologyByExample.Operators.CoreExtensionTransfers
public import TopologyByExample.Operators.CorePowerTransfers
public import TopologyByExample.Operators.CoreProductTransfers
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.DomainPowers
public import TopologyByExample.Operators.DuplicateTransfers
public import TopologyByExample.Operators.GapTransfers
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointBlowUp
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.UniqueSequentialLimitsPower
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Operators.WedgeBlowUpCovering
public import TopologyByExample.Operators.WedgeDomain
public import TopologyByExample.Spaces.AntipodalSequences
public import TopologyByExample.Spaces.BaseLevels
public import TopologyByExample.Spaces.BlockTrees
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CocountableCopies
public import TopologyByExample.Spaces.CofiniteSuspension
public import TopologyByExample.Spaces.CompactHausdorffBatch10NSVGammaN
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Spaces.CompactHausdorffBatch6SLSpaces
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.DoorPairs
public import TopologyByExample.Spaces.ErdosNormTopology
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.EulerComponents
public import TopologyByExample.Spaces.EvaluationGlue
public import TopologyByExample.Spaces.FewMapsLimits
public import TopologyByExample.Spaces.FiniteSupportCocountable
public import TopologyByExample.Spaces.FiniteSupportExtension
public import TopologyByExample.Spaces.FiniteSupportPaths
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.GoodDowker
public import TopologyByExample.Spaces.IntervalFan
public import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Spaces.LargeBlockTrees
public import TopologyByExample.Spaces.MarkedSupports
public import TopologyByExample.Spaces.MisraPart02
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OpenSpectrum
public import TopologyByExample.Spaces.OrbitPairs
public import TopologyByExample.Spaces.PointStar
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.PuncturedFanUltrafilterAttachment
public import TopologyByExample.Spaces.QuasicomponentPairs
public import TopologyByExample.Spaces.RationalsPower
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.RigidBouquetPlane
public import TopologyByExample.Spaces.SingularToronto
public import TopologyByExample.Spaces.StarHomotopy
public import TopologyByExample.Spaces.TwoPoleExtension
public import TopologyByExample.Spaces.UltraconnectedSupports
public import TopologyByExample.Theorems.AbelianCog
public import TopologyByExample.Theorems.AbelianOpenOrbits
public import TopologyByExample.Theorems.AbelianSummands
public import TopologyByExample.Theorems.AlmostDisjointnessPrinciples
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.AnticompactCoherent
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcJoining
public import TopologyByExample.Theorems.ArcLikeApproximation
public import TopologyByExample.Theorems.ArcLikeCharacterization
public import TopologyByExample.Theorems.ArcObstructions
public import TopologyByExample.Theorems.AttachedNormal
public import TopologyByExample.Theorems.BelowMeasurable
public import TopologyByExample.Theorems.BernsteinMeagreReservoir
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.BinaryHomology
public import TopologyByExample.Theorems.BlockWords
public import TopologyByExample.Theorems.BoundedMetrics
public import TopologyByExample.Theorems.BouquetClassical
public import TopologyByExample.Theorems.BrownMonotoneEngulfing
public import TopologyByExample.Theorems.CWCompact1D
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexOperators
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWGraphRank
public import TopologyByExample.Theorems.CWNormal
public import TopologyByExample.Theorems.CWTorus
public import TopologyByExample.Theorems.CWWeakDimension
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CardinalArithmeticCases
public import TopologyByExample.Theorems.CardinalityAlephOne
public import TopologyByExample.Theorems.CardinalityBounds
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CccSigmaLocallyFiniteBase
public import TopologyByExample.Theorems.CdhComponents
public import TopologyByExample.Theorems.CdhGerms
public import TopologyByExample.Theorems.CdhLocalConnectedness
public import TopologyByExample.Theorems.CdhStabilizers
public import TopologyByExample.Theorems.CellDimension
public import TopologyByExample.Theorems.ChaberCountablyCompact
public import TopologyByExample.Theorems.ChainBases
public import TopologyByExample.Theorems.ChartOrbits
public import TopologyByExample.Theorems.ClopenComposition
public import TopologyByExample.Theorems.ClopenLocalHomogeneity
public import TopologyByExample.Theorems.ClosedCoverTransfers
public import TopologyByExample.Theorems.ClosedExtensionObstructions
public import TopologyByExample.Theorems.ClosedExtensionSelectionGames
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.ClosuresMeet
public import TopologyByExample.Theorems.CofiniteConnected
public import TopologyByExample.Theorems.CofinitePairs
public import TopologyByExample.Theorems.CofiniteSymmetry
public import TopologyByExample.Theorems.CoherentTotallyDisconnected
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CollectionwisePairs
public import TopologyByExample.Theorems.CompactBiconnectedAndIndiscreteTransfers
public import TopologyByExample.Theorems.CompactCountablyCompact
public import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
public import TopologyByExample.Theorems.CompactHausdorffBatch4ZfcTheorems
public import TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems
public import TopologyByExample.Theorems.CompactHausdorffBatch9Exclusions
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffHereditarilyParacompactTheorems
public import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
public import TopologyByExample.Theorems.CompactHausdorffParacompactOrderTheorems
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
public import TopologyByExample.Theorems.CompactHausdorffTransfers
public import TopologyByExample.Theorems.CompactInterior
public import TopologyByExample.Theorems.CompactOpenBasisChoquet
public import TopologyByExample.Theorems.CompactOrbitCounts
public import TopologyByExample.Theorems.CompactParacompactTransfers
public import TopologyByExample.Theorems.CompactScatteredAndT1Biconnected
public import TopologyByExample.Theorems.CompactStrongTransitivity
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.CompletelyMetrizableScatteredCard
public import TopologyByExample.Theorems.CompletelyMetrizableUnion
public import TopologyByExample.Theorems.ComponentHomology
public import TopologyByExample.Theorems.Composants
public import TopologyByExample.Theorems.CompressedRealMetric
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.Consolidated.CWFirstHomology
public import TopologyByExample.Theorems.Consolidated.GeneralPart03
public import TopologyByExample.Theorems.ContinuumArcs
public import TopologyByExample.Theorems.ContractibleOrder
public import TopologyByExample.Theorems.CoreCompactPSpaceLocallyConnected
public import TopologyByExample.Theorems.CoreCompactTransfers
public import TopologyByExample.Theorems.CountableClopenEnvelopes
public import TopologyByExample.Theorems.CountableClosedMetacompactCover
public import TopologyByExample.Theorems.CountableCoherentDirected
public import TopologyByExample.Theorems.CountableDimensionExtensions
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.CountableExtent
public import TopologyByExample.Theorems.CountableExtentEmbeddings
public import TopologyByExample.Theorems.CountableExtentRemainders
public import TopologyByExample.Theorems.CountableScottSobriety
public import TopologyByExample.Theorems.CountableSharpAction
public import TopologyByExample.Theorems.CountableShrinkingRefinement
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CountableSpreadGDelta
public import TopologyByExample.Theorems.CountableT1Metacompact
public import TopologyByExample.Theorems.CountablyCompactSeqCompact
public import TopologyByExample.Theorems.CountablyInfinite
public import TopologyByExample.Theorems.CountablyMetacompactProducts
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CozeroTransfers
public import TopologyByExample.Theorems.CozeroWedge
public import TopologyByExample.Theorems.CuratedPruningPass1
public import TopologyByExample.Theorems.CuratedPruningPass3
public import TopologyByExample.Theorems.CutPointExamples
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.DendriteArcAttachments
public import TopologyByExample.Theorems.DendriteFiniteBoundaries
public import TopologyByExample.Theorems.DendritePlanarity
public import TopologyByExample.Theorems.Dendrites
public import TopologyByExample.Theorems.DenseCompleteGDelta
public import TopologyByExample.Theorems.DenseOpenRefinement
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.DieudonneRealcompact
public import TopologyByExample.Theorems.DimensionPairs
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteKernels
public import TopologyByExample.Theorems.DispersionCriteria
public import TopologyByExample.Theorems.DispersionHomotopy
public import TopologyByExample.Theorems.DispersionLocallyConnectedObstructions
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainProducts
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryFrontierTheorems
public import TopologyByExample.Theorems.DomainTheoryLandmarks
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.DoubleJonesMetacompact
public import TopologyByExample.Theorems.DoubleUltrafilterWeakHausdorff
public import TopologyByExample.Theorems.DowkerTransfers
public import TopologyByExample.Theorems.DuplicateCovering
public import TopologyByExample.Theorems.EmbeddedArcs
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.EuclideanEmbedding
public import TopologyByExample.Theorems.ExactCardinalityTransfers
public import TopologyByExample.Theorems.ExtensionAndConeMengerTransfers
public import TopologyByExample.Theorems.ExtensionBiconnected
public import TopologyByExample.Theorems.ExtensionDispersion
public import TopologyByExample.Theorems.ExtensionHSpace
public import TopologyByExample.Theorems.ExtensionTransfers
public import TopologyByExample.Theorems.ExtremallyDisconnectedLocallyConnected
public import TopologyByExample.Theorems.FactorTransfers
public import TopologyByExample.Theorems.FewMapsConsequences
public import TopologyByExample.Theorems.FiniteArcCovers
public import TopologyByExample.Theorems.FiniteCovers
public import TopologyByExample.Theorems.FiniteDimensionalSobriety
public import TopologyByExample.Theorems.FiniteHomotopyExamples
public import TopologyByExample.Theorems.FiniteNeighbourhoods
public import TopologyByExample.Theorems.FiniteOrbitsRank
public import TopologyByExample.Theorems.FiniteProducts
public import TopologyByExample.Theorems.FiniteSupportKernel
public import TopologyByExample.Theorems.FiniteZeroCover
public import TopologyByExample.Theorems.FixedMore
public import TopologyByExample.Theorems.FullNormalCountableParacompact
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.FunctionHomeoFixed
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GeneralTopologyDefinitions
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.GoSpaceMonotonicallyNormal
public import TopologyByExample.Theorems.GoodManifoldPairs
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HSpaceProducts
public import TopologyByExample.Theorems.HahnMazurkiewicz
public import TopologyByExample.Theorems.HalfLineCharts
public import TopologyByExample.Theorems.HarvestedImplications
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HemicompactKOmega
public import TopologyByExample.Theorems.HereditarilyConnectedDispersion
public import TopologyByExample.Theorems.HereditarilyParacompactSober
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomologyPairs
public import TopologyByExample.Theorems.InverseApproximationLimit
public import TopologyByExample.Theorems.K3Pairs
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.KCSquareSober
public import TopologyByExample.Theorems.KOmegaSeparation
public import TopologyByExample.Theorems.KannanLimits
public import TopologyByExample.Theorems.Katetov
public import TopologyByExample.Theorems.LocalBaseBounds
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalOrderCover
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LocallyCompactGroup
public import TopologyByExample.Theorems.LocallyConnectedOrder
public import TopologyByExample.Theorems.LocallyOneEuclideanConnected
public import TopologyByExample.Theorems.LocallyPseudometrizableBaire
public import TopologyByExample.Theorems.LongCycles
public import TopologyByExample.Theorems.LongLineMultiplication
public import TopologyByExample.Theorems.LongOrderArcs
public import TopologyByExample.Theorems.LongPowerHomotopy
public import TopologyByExample.Theorems.ManifoldDimension
public import TopologyByExample.Theorems.MeasurableExamples
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricOpenExtensionMetacompact
public import TopologyByExample.Theorems.MonotoneCover
public import TopologyByExample.Theorems.MonotoneMapsAndLimits
public import TopologyByExample.Theorems.MultipleOriginArcs
public import TopologyByExample.Theorems.NagataSmirnov
public import TopologyByExample.Theorems.NetworkPairs
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.NoetherianLocallyPathConnected
public import TopologyByExample.Theorems.NoetherianParacompact
public import TopologyByExample.Theorems.NoetherianWellFiltered
public import TopologyByExample.Theorems.NormalDimension
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenExtensionArcs
public import TopologyByExample.Theorems.OpenExtensionNetworkTransfers
public import TopologyByExample.Theorems.OpenOrbitDomain
public import TopologyByExample.Theorems.OpenOrbitSeparation
public import TopologyByExample.Theorems.OpenProblemTheorems
public import TopologyByExample.Theorems.OrderConnectedIntervals
public import TopologyByExample.Theorems.OrderEndpoints
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.OrderIntervals
public import TopologyByExample.Theorems.OrderJumps
public import TopologyByExample.Theorems.OrderTopology
public import TopologyByExample.Theorems.OrderedBound
public import TopologyByExample.Theorems.OrderedContraction
public import TopologyByExample.Theorems.OrderedDimension
public import TopologyByExample.Theorems.OrderedOrbitCounts
public import TopologyByExample.Theorems.OrderedShrinking
public import TopologyByExample.Theorems.OrdinalExamples
public import TopologyByExample.Theorems.OrdinalRayArcs
public import TopologyByExample.Theorems.PSpaceAnticompact
public import TopologyByExample.Theorems.PSpaceParacompact
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.PairDensity
public import TopologyByExample.Theorems.PairLoops
public import TopologyByExample.Theorems.PairVectors
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PathClasses
public import TopologyByExample.Theorems.PathlessCone
public import TopologyByExample.Theorems.PathlessConeConnected
public import TopologyByExample.Theorems.PathlessConeLocal
public import TopologyByExample.Theorems.PathlessConeTransfers
public import TopologyByExample.Theorems.PathlessDegreeZero
public import TopologyByExample.Theorems.PerfectCountableProducts
public import TopologyByExample.Theorems.PerfectMetacompact
public import TopologyByExample.Theorems.PerfectSecondCountableProduct
public import TopologyByExample.Theorems.PerfectlyNormalCompact
public import TopologyByExample.Theorems.PerfectlyNormalSigmaBasis
public import TopologyByExample.Theorems.PiAlexandrov
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PiCharacterTransfers
public import TopologyByExample.Theorems.PiCharts
public import TopologyByExample.Theorems.PiCharts4
public import TopologyByExample.Theorems.PiChoquetMetric
public import TopologyByExample.Theorems.PiClopens
public import TopologyByExample.Theorems.PiClosedPoints
public import TopologyByExample.Theorems.PiCollectionMore
public import TopologyByExample.Theorems.PiCompact
public import TopologyByExample.Theorems.PiCompactCuts
public import TopologyByExample.Theorems.PiCompactHL
public import TopologyByExample.Theorems.PiCount4
public import TopologyByExample.Theorems.PiCountable
public import TopologyByExample.Theorems.PiCut
public import TopologyByExample.Theorems.PiDoors
public import TopologyByExample.Theorems.PiFocal
public import TopologyByExample.Theorems.PiGeneric
public import TopologyByExample.Theorems.PiGroups
public import TopologyByExample.Theorems.PiHomotopy
public import TopologyByExample.Theorems.PiKSpaces
public import TopologyByExample.Theorems.PiLarge
public import TopologyByExample.Theorems.PiLimits
public import TopologyByExample.Theorems.PiLocal
public import TopologyByExample.Theorems.PiLocalOrder
public import TopologyByExample.Theorems.PiMenger
public import TopologyByExample.Theorems.PiMonotone
public import TopologyByExample.Theorems.PiMonotoneShrink
public import TopologyByExample.Theorems.PiMoreOrdered
public import TopologyByExample.Theorems.PiNagami
public import TopologyByExample.Theorems.PiNetworkMetric
public import TopologyByExample.Theorems.PiOmega
public import TopologyByExample.Theorems.PiOrder4
public import TopologyByExample.Theorems.PiOrdered
public import TopologyByExample.Theorems.PiOrdinals
public import TopologyByExample.Theorems.PiPartition
public import TopologyByExample.Theorems.PiPaths
public import TopologyByExample.Theorems.PiReal4
public import TopologyByExample.Theorems.PiRefinements
public import TopologyByExample.Theorems.PiShrinking
public import TopologyByExample.Theorems.PiStar
public import TopologyByExample.Theorems.PiUltra
public import TopologyByExample.Theorems.PiWellBased
public import TopologyByExample.Theorems.PlaneRectangle
public import TopologyByExample.Theorems.PlankDiscreteEdges
public import TopologyByExample.Theorems.PlankNotNormal
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PointTests
public import TopologyByExample.Theorems.PointwiseSeparation
public import TopologyByExample.Theorems.PolishCdhPunctiform
public import TopologyByExample.Theorems.PolishGraph
public import TopologyByExample.Theorems.PolishGroupDispersion
public import TopologyByExample.Theorems.PolishHomogeneousDispersion
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Theorems.PolishSpacesCompactDim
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
public import TopologyByExample.Theorems.PowerLowerBound
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.ProductTransfersExtra
public import TopologyByExample.Theorems.ProductWeakSeparationTransfers
public import TopologyByExample.Theorems.PropertyCombinations
public import TopologyByExample.Theorems.ProximalDiagonal
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.PunctiformActions
public import TopologyByExample.Theorems.QuasiSoberCompactOpenBasis
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.RadialSequentiallyDiscrete
public import TopologyByExample.Theorems.RealEmbeddings
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RearrangementNumber.Main
public import TopologyByExample.Theorems.RefinementSequences
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.RegularSigmaBasis
public import TopologyByExample.Theorems.RetractMetacompactness
public import TopologyByExample.Theorems.RigidRetraction
public import TopologyByExample.Theorems.ScatteredActions
public import TopologyByExample.Theorems.ScatteredAnticompact
public import TopologyByExample.Theorems.ScatteredMetricGDelta
public import TopologyByExample.Theorems.ScatteredObstructions
public import TopologyByExample.Theorems.ScottPairs
public import TopologyByExample.Theorems.SelectionCardinalResults
public import TopologyByExample.Theorems.SelectionPrinciples
public import TopologyByExample.Theorems.SeparableHereditarilyParacompact
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SeparationPairs
public import TopologyByExample.Theorems.SequentiallyDiscretePSpace
public import TopologyByExample.Theorems.SigmaCompactSubmetrizable
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SineCurveArcs
public import TopologyByExample.Theorems.SizeThreeGapResolutions
public import TopologyByExample.Theorems.SizeTwoGapResolutions
public import TopologyByExample.Theorems.SmallCardinalities
public import TopologyByExample.Theorems.SmallCardinalityPathDisconnected
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SmallHomotopy
public import TopologyByExample.Theorems.SpecializingArcEndpoints
public import TopologyByExample.Theorems.StoneCechClosedCopies
public import TopologyByExample.Theorems.StoneMetricProducts
public import TopologyByExample.Theorems.StronglyConnectedCovering
public import TopologyByExample.Theorems.StronglyConnectedHomology
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SumKSpaceReflections
public import TopologyByExample.Theorems.SumOpenPathComponents
public import TopologyByExample.Theorems.SuslinTreeCompletion
public import TopologyByExample.Theorems.T0BiconnectedNoDispersionObstructions
public import TopologyByExample.Theorems.TightnessNetworkBounds
public import TopologyByExample.Theorems.TorontoBeta
public import TopologyByExample.Theorems.TorontoTraces
public import TopologyByExample.Theorems.TotallyPathDisconnectedHomotopy
public import TopologyByExample.Theorems.Towers
public import TopologyByExample.Theorems.TriageBatch10Theorems
public import TopologyByExample.Theorems.TriageBatch11Theorems
public import TopologyByExample.Theorems.TriageBatch5Theorems
public import TopologyByExample.Theorems.TriageBatch6Theorems
public import TopologyByExample.Theorems.TripleCW
public import TopologyByExample.Theorems.TripleCuts
public import TopologyByExample.Theorems.UltraHomotopy
public import TopologyByExample.Theorems.UltraconnectedFixedPoints
public import TopologyByExample.Theorems.UltrametricPairs
public import TopologyByExample.Theorems.UltranormalAndRealcompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniformConeCovering
public import TopologyByExample.Theorems.UniformConeHereditarilyLindelofAndArcs
public import TopologyByExample.Theorems.UniformConeLocalProperties
public import TopologyByExample.Theorems.UniformConeMetacompact
public import TopologyByExample.Theorems.UniformConePaths
public import TopologyByExample.Theorems.UniformConeTightnessReflection
public import TopologyByExample.Theorems.UniformConeTransfers
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.VectorDowker
public import TopologyByExample.Theorems.WeakConvergence
public import TopologyByExample.Theorems.WeakConvergenceSum
public import TopologyByExample.Theorems.WeakSeparationPFA
public import TopologyByExample.Theorems.WeakSphere
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.WedgeHomotopyAndBaireTransfers
public import TopologyByExample.Theorems.WellOrder
public meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Machine check of canonical theorems (shard 03)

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

namespace TopologyByExample.Generated.ContentCheck.Theorems03

/-! ## Theorems and induced clauses with status `lean` -/

-- 2-markov-menger-implies-strategically-menger: 2-Markov Menger spaces are strategically Menger
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .two X) :
    TopologyByExample.CoverGames.Wins .point .fin .history X :=
    TopologyByExample.CoverGames.Wins.history h1
-- abelian-homeo-open-orbits-hfpp-implies-has-isolated-point: The homeomorphism fixed-point property forces an isolated point for abelian groups with open orbits
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] [TopologyByExample.OpenOrbitsSpace X] [TopologyByExample.HomeomorphismFixedPointProperty X] :
    TopologyByExample.HasIsolatedPoint X :=
    TopologyByExample.HomeoGroups.hasIsolatedPoint_of_abelian_openOrbits_hfpp
-- abelian-homeo-open-orbits-totally-disconnected-implies-discrete: Totally disconnected spaces with open orbits and abelian homeomorphism group are discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] [TopologyByExample.OpenOrbitsSpace X] [TotallyDisconnectedSpace X] :
    DiscreteTopology X :=
    TopologyByExample.HomeoGroups.discrete_of_abelian_openOrbits_totallyDisconnected
-- abelian-homeomorphism-group-strongly-2-homogeneous-implies-locally-simply-connected: A space that has an abelian homeomorphism group and is strongly 2-homogeneous is locally simply connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] [TopologyByExample.StronglyTwoHomogeneousSpace X] :
    TopologyByExample.LocalHomotopy.LocalSimple (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T074 _ _ inferInstance hn inferInstance)
-- acyclic-countable-sets-closed-implies-2-markov-menger: A space that is acyclic and has all countable subsets closed is 2-Markov Menger
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AcyclicSpace X] [TopologyByExample.CountableSetsClosed X] :
    TopologyByExample.CoverGames.Wins .point .fin .two X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T612 _ _ hn inferInstance inferInstance)
-- acyclic-countable-sets-closed-implies-lc-one: A space that is acyclic and has all countable subsets closed is $LC^1$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AcyclicSpace X] [TopologyByExample.CountableSetsClosed X] :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T159 _ _ inferInstance inferInstance hn)
-- acyclic-from-compact-subsets: Acyclicity from contractible subspaces containing compact sets
noncomputable example := @TopologyByExample.AcyclicSpace.of_compact_subsets
assert_standard_axioms TopologyByExample.AcyclicSpace.of_compact_subsets
-- acyclic-implies-finitely-generated-homology: Acyclic spaces have finitely generated homology
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AcyclicSpace X] :
    TopologyByExample.FinitelyGeneratedHomologySpace X :=
    TopologyByExample.CWComplexes.acyclic_finitelyGeneratedHomology
-- admits-group-structure-sigma-compact-weakly-locally-compact-implies-countable-chain-condition: σ-compact weakly locally compact topological groups satisfy the countable chain condition
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [SigmaCompactSpace X] [WeaklyLocallyCompactSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    by obtain ⟨g, hg⟩ := (inferInstance : TopologyByExample.AdmitsTopologicalGroupStructure X).out; exact fun S hSo hSdisj => TopologyByExample.countable_pairwiseDisjoint_open_of_sigmaCompact_locallyCompact_group S hSo hSdisj
-- aleph-space-menger-implies-not-cardinality-2-to-c: A space that is an $\aleph$-space and Menger does not have cardinality equal to $2^{\mathfrak c}$
example (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) (h2 : TopologyByExample.CoverGames.Wins .point .fin .sequence X) :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T284 _ _ h1 hn h2)
-- aleph-space-strategically-k-menger-implies-cardinality-less-than-2-to-c: A space that is an $\aleph$-space and strategically k-Menger has cardinality less than $2^{\mathfrak c}$
example (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) (h2 : TopologyByExample.CoverGames.Wins .compact .fin .history X) :
    Cardinal.mk X < 2 ^ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T117 _ _ h1 hn h2)
-- alexandroff-duplicate-abelian-homeomorphism-group: Commutativity of the homeomorphism group descends from the Alexandroff duplicate
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.AbelianHomeomorphismGroup X)) :=
    (TopologyByExample.HomeoGroups.duplicateExtension X).abelian
-- alexandroff-duplicate-compact-open-basis: Compact open bases and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (PrespectralSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (PrespectralSpace X) :=
    TopologyByExample.AlexandroffDuplicate.prespectralSpace_iff
-- alexandroff-duplicate-completely-metrizable: Complete metrizability passes from an Alexandroff duplicate to its space
example (X : Type u) [TopologicalSpace X] :
    ((TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.AlexandroffDuplicate X)) → (TopologicalSpace.IsCompletelyMetrizableSpace X)) :=
    TopologyByExample.AlexandroffDuplicate.isCompletelyMetrizableSpace_of_duplicate
-- alexandroff-duplicate-completely-regular: Complete regularity and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (CompletelyRegularSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (CompletelyRegularSpace X) :=
    TopologyByExample.AlexandroffDuplicate.completelyRegularSpace_iff
-- alexandroff-duplicate-connected: The Alexandroff duplicate of a nonempty space is disconnected
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((PreconnectedSpace (TopologyByExample.AlexandroffDuplicate X)) → False) :=
    TopologyByExample.AlexandroffDuplicate.not_preconnectedSpace
-- alexandroff-duplicate-countable-chain-condition: The countable chain condition on an Alexandroff duplicate forces countability
example (X : Type u) [TopologicalSpace X] :
    ((∀ S : Set (Set (TopologyByExample.AlexandroffDuplicate X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (Countable X)) :=
    fun h ↦ Classical.byContradiction (fun hn ↦ TopologyByExample.AlexandroffDuplicate.not_countableChainCondition hn h)
-- alexandroff-duplicate-countable-dimensional: Countable dimension of the Alexandroff duplicate
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableDimensionalSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.CountableDimensionalSpace X) :=
    TopologyByExample.AlexandroffDuplicate.countableDimensional_iff
-- alexandroff-duplicate-extremally-disconnected: Extremal disconnectedness passes from an Alexandroff duplicate to its space
example (X : Type u) [TopologicalSpace X] :
    ((ExtremallyDisconnected (TopologyByExample.AlexandroffDuplicate X)) → (ExtremallyDisconnected X)) :=
    TopologyByExample.AlexandroffDuplicate.extremallyDisconnected_of_duplicate
-- alexandroff-duplicate-finite-homeomorphism-group: Finiteness of the homeomorphism group descends from the Alexandroff duplicate
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.FiniteHomeomorphismGroup X)) :=
    (TopologyByExample.HomeoGroups.duplicateExtension X).finiteGroup
-- alexandroff-duplicate-finitely-many-orbits: Finite orbit counts pass to the Alexandroff duplicate
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FinitelyManyOrbitsSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.AlexandroffDuplicate X) :=
    TopologyByExample.AlexandroffDuplicate.finiteOrbits
-- alexandroff-duplicate-has-nontrivial-convergent-sequence: Nontrivial convergent sequences and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.HasNontrivialConvergentSequence X) :=
    TopologyByExample.AlexandroffDuplicate.hasNontrivialConvergentSequence_iff
-- alexandroff-duplicate-kc-square: KC square and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.KCSquare (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.KCSquare X) :=
    TopologyByExample.AlexandroffDuplicate.kcSquare_iff
-- alexandroff-duplicate-locally-path-connected: Local path connectedness passes from an Alexandroff duplicate to its space
example (X : Type u) [TopologicalSpace X] :
    ((LocallyPathConnectedSpace (TopologyByExample.AlexandroffDuplicate X)) → (LocallyPathConnectedSpace X)) :=
    TopologyByExample.AlexandroffDuplicate.locallyPathConnectedSpace_of_duplicate
-- alexandroff-duplicate-metacompact: Metacompactness and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.MetacompactSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.MetacompactSpace X) :=
    TopologyByExample.AlexandroffDuplicate.metacompactSpace_iff
-- alexandroff-duplicate-metrizable: Metrizability passes from an Alexandroff duplicate to its space
example (X : Type u) [TopologicalSpace X] :
    ((TopologicalSpace.MetrizableSpace (TopologyByExample.AlexandroffDuplicate X)) → (TopologicalSpace.MetrizableSpace X)) :=
    TopologyByExample.AlexandroffDuplicate.metrizableSpace_of_duplicate
-- alexandroff-duplicate-normal: Normality and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (NormalSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (NormalSpace X) :=
    TopologyByExample.AlexandroffDuplicate.normalSpace_iff
-- alexandroff-duplicate-omega-bounded: ω-boundedness and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (∀ s : Set (TopologyByExample.AlexandroffDuplicate X), s.Countable → IsCompact (closure s)) ↔ (∀ s : Set X, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.AlexandroffDuplicate.omegaBounded_iff
-- alexandroff-duplicate-regular: Regularity and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (RegularSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (RegularSpace X) :=
    TopologyByExample.AlexandroffDuplicate.regularSpace_iff
-- alexandroff-duplicate-scattered: Scatteredness and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ScatteredSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.ScatteredSpace X) :=
    TopologyByExample.AlexandroffDuplicate.scatteredSpace_iff
-- alexandroff-duplicate-sequentially-discrete: Sequential discreteness and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.SequentiallyDiscreteSpace X) :=
    TopologyByExample.AlexandroffDuplicate.sequentiallyDiscreteSpace_iff
-- alexandroff-duplicate-totally-disconnected: Total disconnectedness and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (TotallyDisconnectedSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TotallyDisconnectedSpace X) :=
    TopologyByExample.AlexandroffDuplicate.totallyDisconnectedSpace_iff
-- alexandroff-duplicate-unique-sequential-limits: Uniqueness of sequential limits and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.UniqueSequentialLimitsSpace X) :=
    TopologyByExample.AlexandroffDuplicate.uniqueSequentialLimitsSpace_iff
-- alexandrov-fundamental-group-generators: Generators of the fundamental group of an Alexandrov space
noncomputable example := @TopologyByExample.AlexandrovLoops.generate
assert_standard_axioms TopologyByExample.AlexandrovLoops.generate
-- alexandrov-implies-locally-contractible: Smallest open neighbourhoods are contractible
example (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    TopologyByExample.LocalHomotopy.local_of_alexandrov
-- alexandrov-t0-implies-t-d: Alexandrov T₀ spaces are $T_D$
example (X : Type u) [TopologicalSpace X] [T0Space X] [AlexandrovDiscrete X] :
    TopologyByExample.TDSpace X :=
    TopologyByExample.tdSpace_of_alexandrovDiscrete
-- almost-discrete-hereditarily-lindelof-implies-omega-menger: A space that is almost discrete and hereditarily Lindelöf is ω-Menger
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [HereditarilyLindelofSpace X] :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T476 _ _ inferInstance inferInstance hn)
-- almost-discrete-implies-completely-normal: Almost discrete spaces are completely normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    CompletelyNormalSpace X :=
    TopologyByExample.AlmostDiscreteSpace.completelyNormalSpace
-- almost-discrete-implies-connected-quasicomponents: Almost discrete spaces have connected quasicomponents
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.ConnectedQuasicomponents X :=
    TopologyByExample.AlmostDiscreteSpace.connectedQuasicomponents
-- almost-discrete-implies-door: Every almost discrete space is a door space
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.DoorSpace X :=
    TopologyByExample.DoorSpace.of_almostDiscrete
-- almost-discrete-implies-has-countable-dispersion-set: Almost discrete spaces have countable dispersion sets
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.HasCountableDispersionSet X :=
    TopologyByExample.AlmostDiscreteSpace.countableDispersion
-- almost-discrete-implies-trivial-first-homology: Almost discrete spaces have trivial first homology
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.TrivialFirstHomologySpace X :=
    TopologyByExample.AlmostDiscreteSpace.trivialFirst
-- almost-discrete-implies-ultraparacompact: Almost discrete spaces are ultraparacompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.UltraparacompactSpace X :=
    TopologyByExample.AlmostDiscreteSpace.ultraparacompact
-- almost-discrete-implies-van-douwen-d-space: Almost discrete spaces are D-spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.VanDouwenDSpace (X) :=
    TopologyByExample.AlmostDiscreteSpace.vanDouwen
-- almost-discrete-r0-implies-not-open-components: A space that is almost discrete and R₀ does not have open components
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [R0Space X] :
    ¬(TopologyByExample.LocalHomotopy.OpenComponents (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T199 _ _ inferInstance hn inferInstance)
-- almost-discrete-sigma-connected-implies-omega-menger: A space that is almost discrete and σ-connected is ω-Menger
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [TopologyByExample.RadialMore.SigmaConnected X] :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T548 _ _ inferInstance hn inferInstance)
-- almost-discrete-symmetrizable-implies-not-open-path-components: A space that is almost discrete and symmetrizable does not have open path components
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [TopologyByExample.Develop.Symmetrizable X] :
    ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T702 _ _ inferInstance hn inferInstance)
-- almost-discrete-t1-implies-monotonically-normal: Almost discrete $T_1$ spaces are monotonically normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [T1Space X] :
    TopologyByExample.MonotonicallyNormalSpace X :=
    TopologyByExample.AlmostDiscreteSpace.monotonicallyNormal
-- almost-discrete-trivial-fundamental-group: Fundamental groups of almost discrete spaces are trivial
noncomputable example := @TopologyByExample.AlmostDiscreteSpace.fundamental
assert_standard_axioms TopologyByExample.AlmostDiscreteSpace.fundamental
-- alpha-2-implies-alpha-3: $\alpha_{2}$ implies $\alpha_{3}$
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.Alpha.Space .two X) :
    TopologyByExample.Alpha.Space .three X :=
    TopologyByExample.Alpha.two_three h1
-- anticompact-implies-coherent: Anticompact spaces are coherent
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] :
    TopologyByExample.CoherentSpace X :=
    TopologyByExample.coherentSpace_of_anticompactSpace
-- anticompact-k1-space-implies-locally-finite: Anticompact $k_1$-spaces are locally finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [CompactlyCoherentSpace X] :
    TopologyByExample.LocallyFiniteSpace X :=
    TopologyByExample.AnticompactSpace.locallyFinite
-- anticompact-locally-hausdorff-implies-k1-hausdorff: A space that is anticompact and locally Hausdorff is $k_1$-Hausdorff
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [TopologyByExample.LocallyHausdorffSpace X] :
    TopologyByExample.CompactTests.KOneHausdorff X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T425 _ _ inferInstance hn inferInstance)
-- anticompact-markov-k-rothberger-implies-hereditarily-lindelof: A space that is anticompact and Markov k-Rothberger is hereditarily Lindelöf
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CoverGames.Wins .compact .one .current X) :
    HereditarilyLindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T628 _ _ inferInstance hn h2)
-- anticompact-omega-menger-implies-k-menger: A space that is anticompact and ω-Menger is k-Menger
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .fin .sequence X) :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k13_1 _ _ inferInstance h2 hn)
-- anticompact-sigma-compact-implies-countable: Anticompact σ-compact spaces are countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [SigmaCompactSpace X] :
    Countable X :=
    TopologyByExample.AnticompactSpace.countable
-- anticompact-strategically-rothberger-implies-strategically-k-rothberger: Anticompact strategically Rothberger spaces are strategically $k$-Rothberger
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    TopologyByExample.CoverGames.Wins .compact .one .history X :=
    TopologyByExample.CoverGames.strategicK_of_anticompact h2
-- anticompact-t1-implies-kc-space: T₁ anticompact spaces are KC spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [T1Space X] :
    TopologyByExample.KCSpace X :=
    TopologyByExample.kcSpace_of_anticompactSpace_of_t1Space
-- anticompact-t1-implies-punctiform: Anticompact T₁ spaces are punctiform
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [T1Space X] :
    TopologyByExample.PunctiformSpace X :=
    TopologyByExample.punctiform_of_anticompact_t1
-- approximate-inverse-limit-homeomorphism: Homeomorphisms from controlled approximate inverse sequences
noncomputable example := @TopologyByExample.InverseApproximation.ApproximateSystem.homeomorph
assert_standard_axioms TopologyByExample.InverseApproximation.ApproximateSystem.homeomorph
-- arc-connected-t2-implies-embedded-arc-connected: Arc connected Hausdorff spaces are connected by embedded arcs
example (X : Type u) [TopologicalSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] [T2Space X] :
    TopologyByExample.ArcConnectedSpace X :=
    TopologyByExample.EmbeddedArcs.of_arc
-- arc-connected-zero-dimensional-implies-locally-simply-connected: A space that is arc connected and zero-dimensional is locally simply connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] [ZeroDimensionalSpace X] :
    TopologyByExample.LocalHomotopy.LocalSimple (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T656 _ _ inferInstance hn inferInstance)
-- arc-like-fiber-diameter: Equivalent small-fibre conditions for arc-likeness
noncomputable example := @TopologyByExample.ArcLike.hasIntervalMaps_iff_fiber_diameter
assert_standard_axioms TopologyByExample.ArcLike.hasIntervalMaps_iff_fiber_diameter
-- artinian-hereditarily-collectionwise-normal-implies-ultranormal: A space that is Artinian and hereditarily collectionwise normal is ultranormal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] [TopologyByExample.HereditarilyCollectionwiseNormalSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T510 _ _ inferInstance inferInstance hn)
-- artinian-implies-compact-open-homeo-group: Artinian spaces have compact-open topological homeomorphism groups
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.ArtinianSpace.compactOpen
-- artinian-k-omega-1-space-implies-sigma-locally-compact: A space that is Artinian and a $k_{\omega,1}$-space is σ-locally compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T348 _ _ inferInstance h2 hn)
-- artinian-partition-topology-implies-compact: Artinian partition spaces are compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] [TopologyByExample.PartitionTopologySpace X] :
    CompactSpace X :=
    TopologyByExample.PartitionTopologySpace.compact_of_artinian
-- aspherical-finite-torsion-free-pi1-implies-trivial-first-homology: First homology of aspherical spaces with finite torsion-free fundamental groups
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AsphericalSpace X] [TopologyByExample.FiniteFundamentalGroupSpace X] [TopologyByExample.TorsionFreeFundamentalGroupSpace X] :
    TopologyByExample.TrivialFirstHomologySpace X :=
    TopologyByExample.ComponentHomology.trivialFirst
-- at-most-power-continuum-not-less-implies-equal: If $|X|\leq 2^{\mathfrak c}$ and $|X|\geq 2^{\mathfrak c}$, then $|X|=2^{\mathfrak c}$
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum) (h2 : ¬(Cardinal.mk X < 2 ^ Cardinal.continuum)) :
    Cardinal.mk X = 2 ^ Cardinal.continuum :=
    Classical.byContradiction (@TopologyByExample.ForbiddenTriples.c1_1 _ h1 h2)
-- attached-lines-connected: Attaching lines preserves connectedness
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] :
    PreconnectedSpace (TopologyByExample.AttachedLines X) :=
    TopologyByExample.AttachedLines.connected
-- attached-lines-countably-metacompact-reflection: Attaching lines reflects countable metacompactness
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.CountablyMetacompactSpace (TopologyByExample.AttachedLines X)) → (TopologyByExample.CountablyMetacompactSpace X)) :=
    fun h ↦ by let := h; exact TopologyByExample.AttachedLines.metacompact
-- attached-lines-density-at-most-c: Density bounds the number of attached lines
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.Cardinals.density (TopologyByExample.AttachedLines X) ≤ Cardinal.continuum) → (Cardinal.mk X ≤ Cardinal.continuum)) :=
    TopologyByExample.AttachedLines.smallDensity
-- attached-lines-finitely-generated-fundamental-group-reflection: Attaching lines reflects finitely generated fundamental groups
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.FinitelyGeneratedFundamentalGroupSpace (TopologyByExample.AttachedLines X)) → (TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X)) :=
    fun h ↦ by let := h; exact TopologyByExample.AttachedLines.fgPiOne
-- attached-lines-semilocally-simply-connected-reflection: The base of a space with attached lines inherits semilocal simple connectedness
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.LocalHomotopy.SemiSimple ((TopologyByExample.AttachedLines X))) → (TopologyByExample.LocalHomotopy.SemiSimple (X))) :=
    TopologyByExample.AttachedLines.semiSimple
-- attached-lines-torsion-free-fundamental-group-reflection: Attaching lines reflects torsion-free fundamental groups
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.TorsionFreeFundamentalGroupSpace (TopologyByExample.AttachedLines X)) → (TopologyByExample.TorsionFreeFundamentalGroupSpace X)) :=
    fun h ↦ by let := h; exact TopologyByExample.AttachedLines.torsionFreePiOne
-- attached-lines-trivial-first-homology-reflection: Attaching lines reflects trivial first homology
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.AttachedLines X)) → (TopologyByExample.TrivialFirstHomologySpace X)) :=
    TopologyByExample.AttachedLines.trivialFirst
-- attached-lines-well-filtered-reflection: The base of a space with attached lines inherits well-filteredness
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.WellFilteredSpace (TopologyByExample.AttachedLines X)) → (TopologyByExample.WellFilteredSpace X)) :=
    fun h ↦ by let := h; exact TopologyByExample.AttachedLines.wellFiltered
-- baire-continuous-surjection: A space mapping onto a Baire space so that nonempty open sets contain preimages of nonempty open sets is Baire
noncomputable example := @TopologyByExample.baireSpace_of_continuous_of_surjective
assert_standard_axioms TopologyByExample.baireSpace_of_continuous_of_surjective
-- baire-dense-open-subspace: A space with a dense open Baire subspace is a Baire space
noncomputable example := @TopologyByExample.baireSpace_of_isOpen_of_dense
assert_standard_axioms TopologyByExample.baireSpace_of_isOpen_of_dense
-- baire-hyperconnected-countable-dimensional-t0-nonempty-implies-hfpp: A common fixed point in Baire hyperconnected countable-dimensional T₀ spaces
example (X : Type u) [TopologicalSpace X] [BaireSpace X] [PreirreducibleSpace X] [TopologyByExample.CountableDimensionalSpace X] [T0Space X] [Nonempty X] :
    TopologyByExample.HomeomorphismFixedPointProperty X :=
    TopologyByExample.homeomorphismFixedPoint_of_baire_preirreducible_t0_countableDimensional
-- baire-nonempty-implies-second-category: A nonempty Baire space is of second category
example (X : Type u) [TopologicalSpace X] [BaireSpace X] [Nonempty X] :
    ¬ IsMeagre (Set.univ : Set X) :=
    TopologyByExample.not_isMeagre_univ_of_baireSpace
-- baire-not-second-category-implies-subsingleton: A Baire space that is not of second category has at most one point
example (X : Type u) [TopologicalSpace X] [BaireSpace X] (h2 : ¬(¬ IsMeagre (Set.univ : Set X))) :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_baireSpace_of_isMeagre_univ (not_not.mp h2)
-- basically-disconnected-hereditarily-realcompact-implies-countable-dimensional: A space that is basically disconnected and hereditarily realcompact is countable-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] [TopologyByExample.HereditarilyRealcompactSpace X] :
    TopologyByExample.CountableDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T866 _ _ inferInstance hn inferInstance)
-- basically-disconnected-k-omega-3-space-implies-totally-separated: A space that is basically disconnected and a $k_{\omega,3}$-space is totally separated
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TotallySeparatedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T057 _ _ inferInstance h2 hn)
-- basically-disconnected-normal-hausdorff-implies-countable-dimensional: A space that is basically disconnected and normal Hausdorff is countable-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : NormalSpace X ∧ T2Space X) :
    TopologyByExample.CountableDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T872 _ _ inferInstance hn h2)
-- biconnected-has-cut-point-implies-dispersion-point: A biconnected space with a cut point has a dispersion point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [TopologyByExample.HasCutPoint X] :
    TopologyByExample.HasDispersionPoint X :=
    TopologyByExample.BiconnectedSpace.hasDispersionPoint_of_hasCutPoint
-- biconnected-implies-abelian-fundamental-group: Biconnected spaces have abelian fundamental groups
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] :
    TopologyByExample.AbelianFundamentalGroupSpace X :=
    TopologyByExample.BiconnectedSpace.abelianFundamentalGroup
-- biconnected-implies-connected: Biconnected spaces are connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] :
    PreconnectedSpace X :=
    inferInstance
-- biconnected-k-omega-3-space-implies-countable-dimensional: A space that is biconnected and a $k_{\omega,3}$-space is countable-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.CountableDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T238 _ _ inferInstance hn h2)
-- biconnected-k-omega-3-space-implies-countable-homeomorphism-group: A space that is biconnected and a $k_{\omega,3}$-space has a countable homeomorphism group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.CountableHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T222 _ _ inferInstance hn h2)
-- biconnected-k-omega-3-space-implies-gdelta-points: A space that is biconnected and a $k_{\omega,3}$-space has $G_\delta$ points
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    ∀ x : X, IsGδ ({x} : Set X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T449 _ _ inferInstance hn h2)
-- biconnected-k-omega-3-space-implies-gdelta-space: A space that is biconnected and a $k_{\omega,3}$-space is a $G_\delta$ space
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.GDeltaSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T817 _ _ inferInstance hn h2)
-- biconnected-k-omega-3-space-implies-sequentially-discrete: A space that is biconnected and a $k_{\omega,3}$-space is sequentially discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T718 _ _ inferInstance h2 hn)
-- biconnected-k-omega-3-space-implies-strongly-kc: A space that is biconnected and a $k_{\omega,3}$-space is strongly KC
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.StronglyKCSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T431 _ _ inferInstance h2 hn)
-- biconnected-k-omega-3-space-implies-weakly-locally-compact: A space that is biconnected and a $k_{\omega,3}$-space is weakly locally compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    WeaklyLocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T297 _ _ inferInstance h2 hn)
-- biconnected-locally-euclidean-half-space-implies-path-connected: A space that is biconnected and locally a Euclidean half-space is path connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Variable true X) :
    TopologyByExample.PathPreconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T711 _ _ inferInstance h2 hn)
-- biconnected-locally-euclidean-implies-compact: A space that is biconnected and locally Euclidean is compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Variable false X) :
    CompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T675 _ _ inferInstance hn h2)
-- biconnected-locally-euclidean-implies-not-at-least-four-points: A space that is biconnected and locally Euclidean has fewer than four points
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Variable false X) :
    ¬(4 ≤ Cardinal.mk X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T216 _ _ hn inferInstance h2)
-- biconnected-locally-euclidean-implies-not-cardinality-2-to-c: A space that is biconnected and locally Euclidean does not have cardinality equal to $2^{\mathfrak c}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Variable false X) :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T822 _ _ inferInstance hn h2)
-- biconnected-locally-n-euclidean-implies-k-menger: A space that is biconnected and locally $n$-Euclidean is k-Menger
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Fixed false X) :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T829 _ _ inferInstance hn h2)
-- biconnected-locally-n-euclidean-implies-sigma-compact: A space that is biconnected and locally $n$-Euclidean is σ-compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Fixed false X) :
    SigmaCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T781 _ _ inferInstance h2 hn)
-- biconnected-not-t0-implies-omega-rothberger: A space that is biconnected and not T₀ is ω-Rothberger
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : ¬(T0Space X)) :
    TopologyByExample.CoverGames.Wins .omega .one .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T710 _ _ inferInstance hn h2)
-- biconnected-t2-implies-totally-path-disconnected: Hausdorff biconnected spaces are totally path disconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [T2Space X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.BiconnectedSpace.totallyPathDisconnectedSpace
-- biconnected-t2-locally-connected-implies-subsingleton: Locally connected Hausdorff biconnected spaces have at most one point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [T2Space X] [LocallyConnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.BiconnectedSpace.subsingleton_of_locallyConnectedSpace
-- biconnected-topological-manifold-with-boundary-implies-strongly-locally-homogeneous: A space that is biconnected and a topological manifold with boundary is strongly locally homogeneous
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Manifold true X) :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T662 _ _ inferInstance hn h2)
-- bihomogeneous-implies-homogeneous: Bihomogeneous spaces are homogeneous
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.PolishSpaces.bihomogeneous_homogeneous
-- binary-souslin-tree-line: A normal binary Souslin tree gives a complete Suslin line
noncomputable example := @TopologyByExample.SuslinLine.existsSuslinLine_of_binarySouslinTree
assert_standard_axioms TopologyByExample.SuslinLine.existsSuslinLine_of_binarySouslinTree
-- block-words-cozero: The isolated sequence in the word space has no cozero complement
noncomputable example := @TopologyByExample.BlockWords.Block.not_cozero
assert_standard_axioms TopologyByExample.BlockWords.Block.not_cozero
-- block-words-real-maps: Continuous real functions on the finite words
noncomputable example := @TopologyByExample.BlockWords.Block.same
assert_standard_axioms TopologyByExample.BlockWords.Block.same
-- block-words: A regular Hausdorff space of words from a block with two ends
noncomputable example := @TopologyByExample.BlockWords.Block.regular
assert_standard_axioms TopologyByExample.BlockWords.Block.regular
-- bounded-countable-sets-sequentially-compact-order: A first countable space with a linear order whose closed intervals are compact and whose countable sets are bounded is sequentially compact
noncomputable example := @TopologyByExample.seqCompactSpace_of_countable_bddAbove_bddBelow
assert_standard_axioms TopologyByExample.seqCompactSpace_of_countable_bddAbove_bddBelow
-- c-space-implies-locally-compact: $C$-spaces are locally compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.locallyCompactSpace_of_cSpace
-- c-space-implies-locally-connected: $C$-spaces are locally connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CSpace X] :
    LocallyConnectedSpace X :=
    TopologyByExample.SatF.locallyConnectedSpace_of_cSpace
-- c-space-t1-implies-van-douwen-d-space: A space that is a $C$-space and T₁ is a D-space in the sense of van Douwen
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CSpace X] [T1Space X] :
    TopologyByExample.VanDouwenDSpace (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T160 _ _ inferInstance inferInstance hn)
-- cardinality-at-most-c-implies-cardinality-at-most-2-to-c: Every space of cardinality at most $\mathfrak{c}$ has cardinality at most $2^{\mathfrak{c}}$
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ Cardinal.continuum) :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.cardinalityAtMostContinuum_le_two_to_c h1
-- cardinality-less-than-c-implies-strongly-zero-dimensional: Clopen separation below the continuum
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
    TopologyByExample.strong_zero_of_small h1
-- cardinality-less-than-c-weakly-contractible-implies-f-space: A space that has cardinality less than $\mathfrak{c}$ and is weakly contractible is an F-space
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.FSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T606 _ _ h1 hn h2)
-- ccc-hereditarily-paracompact-implies-countable-spread: Spaces with the countable chain condition and every subspace paracompact have countable spread
example (X : Type u) [TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [TopologyByExample.HereditarilyParacompactSpace X] :
    TopologyByExample.CountableSpread X :=
    TopologyByExample.SatG.ccc_hereditarilyParacompact_countableSpread h1
-- cdh-convergent-sequence-stabiliser: Fixing a convergent sequence in a disconnected second-countable CDH space without isolated points
noncomputable example := @TopologyByExample.HomeoGroups.mk_pointwiseStabilizer_convergent_of_disconnected
assert_standard_axioms TopologyByExample.HomeoGroups.mk_pointwiseStabilizer_convergent_of_disconnected
-- cdh-hausdorff-finite-stabiliser: Pointwise stabilisers of finite sets in separable Hausdorff CDH spaces
noncomputable example := @TopologyByExample.HomeoGroups.mk_pointwiseStabilizer
assert_standard_axioms TopologyByExample.HomeoGroups.mk_pointwiseStabilizer
-- cdh-nontrivial-components: Nontrivial connected components of second-countable countable dense homogeneous spaces
noncomputable example := @TopologyByExample.PolishSpaces.nontrivial_component_cdh
assert_standard_axioms TopologyByExample.PolishSpaces.nontrivial_component_cdh
-- cdh-zero-dimensional-stabiliser: Density determines pointwise stabiliser size in crowded zero-dimensional second-countable CDH spaces
noncomputable example := @TopologyByExample.HomeoGroups.mk_pointwiseStabilizer_zeroDimensional
assert_standard_axioms TopologyByExample.HomeoGroups.mk_pointwiseStabilizer_zeroDimensional
-- cech-complete-countable-k-network-implies-gdelta-diagonal: A space that is Čech complete and has a countable $k$-network has a $G_\delta$-diagonal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] [TopologyByExample.CountableKNetwork X] :
    IsGδ (Set.diagonal X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T787 _ _ inferInstance inferInstance hn)
-- cech-complete-countable-k-network-implies-semimetrizable: A space that is Čech complete and has a countable $k$-network is semimetrizable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] [TopologyByExample.CountableKNetwork X] :
    TopologyByExample.Develop.Semi X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T648 _ _ inferInstance inferInstance hn)
-- cech-complete-cover-criterion: The cover criterion for Čech completeness
noncomputable example := @TopologyByExample.cechComplete_iff_isGδ
assert_standard_axioms TopologyByExample.cechComplete_iff_isGδ
-- cech-complete-hemicompact-implies-weakly-locally-compact: Čech-complete hemicompact spaces are weakly locally compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] [TopologyByExample.CompactTests.Hemicompact X] :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.SatA.cech_hemicompact_weaklyLocallyCompact
-- cech-complete-implies-strongly-choquet: Čech-complete spaces are strongly Choquet
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.StronglyChoquetSpace.cech
-- cgwh-noetherian-implies-cardinality-at-most-c: A space that is CGWH and Noetherian has cardinality at most $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) [TopologicalSpace.NoetherianSpace X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T418 _ _ hn h1 inferInstance)
-- cgwh-noetherian-implies-locally-simply-connected: A space that is CGWH and Noetherian is locally simply connected
example (X : Type u) [TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) [TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.LocalHomotopy.LocalSimple (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T509 _ _ h1 hn inferInstance)
-- cgwh-noetherian-implies-torsion-homeomorphism-group: A space that is CGWH and Noetherian has a torsion homeomorphism group
example (X : Type u) [TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) [TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.TorsionHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T076 _ _ h1 inferInstance hn)
-- clopen-countable-shrinking-refinement: A countable shrinking cover on a clopen subset
noncomputable example := @TopologyByExample.clopen_countable_shrinking_refinement
assert_standard_axioms TopologyByExample.clopen_countable_shrinking_refinement
-- closed-discrete-continuum-implies-has-closed-point: Spaces with a closed discrete subset of cardinality $\mathfrak{c}$ have a closed point
example (X : Type u) [TopologicalSpace X] (h1 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :
    TopologyByExample.HasClosedPoint X :=
    TopologyByExample.SizeTwoGapResolutions.hasClosedPoint_of_closedDiscreteContinuum h1
-- closed-discrete-cover-radially-closed: Radial closedness from a countable closed discrete cover
noncomputable example := @TopologyByExample.chainClosed_of_countable_closed_cover
assert_standard_axioms TopologyByExample.chainClosed_of_countable_closed_cover
-- closed-discrete-edge-of-deleted-product: A closed discrete edge in a deleted product
noncomputable example := @TopologyByExample.isClosed_isDiscrete_deletedProduct_edge
assert_standard_axioms TopologyByExample.isClosed_isDiscrete_deletedProduct_edge
-- closed-extension-abelian-homeo: A closed extension has an abelian homeomorphism group iff the space does
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.AbelianHomeomorphismGroup X) :=
    TopologyByExample.HomeoGroups.closedExtension_abelian_iff
-- closed-extension-almost-discrete: Almost discrete closed extensions
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.AlmostDiscreteSpace (TopologyByExample.ClosedExtension X)) → (Subsingleton X)) ∧ ((Subsingleton X) → (TopologyByExample.AlmostDiscreteSpace (TopologyByExample.ClosedExtension X))) :=
    ⟨TopologyByExample.ClosedExtension.almost_iff.mp, TopologyByExample.ClosedExtension.almost_iff.mpr⟩
-- closed-extension-cardinality-at-most-2-to-c: A closed extension has cardinality at most $2^{\mathfrak{c}}$ iff the original space does
example (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk (TopologyByExample.ClosedExtension X) ≤ 2 ^ Cardinal.continuum) ↔ (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.CoreCardinalityTransfers.cardinalityAtMostTwoToContinuum_closedExtension_iff
-- closed-extension-cardinality-c: A closed extension has cardinality $\mathfrak{c}$ iff the original space does
example (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk (TopologyByExample.ClosedExtension X) = Cardinal.continuum) ↔ (Cardinal.mk X = Cardinal.continuum) :=
    TopologyByExample.CoreCardinalityTransfers.cardinalityContinuum_closedExtension_iff
-- closed-extension-cardinality-less-than-c: A closed extension has cardinality less than $\mathfrak{c}$ iff the original space does
example (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk (TopologyByExample.ClosedExtension X) < Cardinal.continuum) ↔ (Cardinal.mk X < Cardinal.continuum) :=
    TopologyByExample.CoreCardinalityTransfers.cardinalityLessThanContinuum_closedExtension_iff
-- closed-extension-closed-discrete-continuum-reflects: A closed extension reflects having a closed discrete set of size continuum
example (X : Type u) [TopologicalSpace X] :
    ((∃ s : Set (TopologyByExample.ClosedExtension X), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s)) :=
    TopologyByExample.closedExtension_closedDiscreteContinuum_reflects
-- closed-extension-coherent: A closed extension is coherent iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.CoherentSpace X) :=
    TopologyByExample.ClosedExtension.coherentSpace_iff
-- closed-extension-countable-extent-reflection: Countable extent and closed extensions
example (X : Type u) [TopologicalSpace X] :
    ((∀ s : Set (TopologyByExample.ClosedExtension X), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))) :=
    TopologyByExample.ClosedExtension.extent_reflect
-- closed-extension-countable-tightness-reflection: Countable tightness and closed extensions
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedExtension X)) → (TopologyByExample.CountablyTightSpace X)) :=
    fun _ ↦ TopologyByExample.ClosedExtension.tightness_reflect
-- closed-extension-countable: A closed extension is countable iff the space is
example (X : Type u) [TopologicalSpace X] :
    (Countable (TopologyByExample.ClosedExtension X)) ↔ (Countable X) :=
    TopologyByExample.ClosedExtension.countable_iff
-- closed-extension-discrete-compact-open-homeo-group: Closed extensions of discrete spaces have a compact-open topological homeomorphism group
example (X : Type u) [TopologicalSpace X] :
    ((DiscreteTopology X) → (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension X))) :=
    fun h ↦ let _ := h; TopologyByExample.HomeoGroups.closedExtension_compactOpenHomeoGroup_of_discrete
-- closed-extension-finite-dimensional-reflection: Closed extensions reflect finite covering dimension
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.FiniteDimensionalSpace (TopologyByExample.ClosedExtension X)) → (TopologyByExample.FiniteDimensionalSpace X)) :=
    fun h ↦ @TopologyByExample.ClosedExtension.finiteDimensionalBase _ _ h
-- closed-extension-h-space: Every closed extension admits an H-space structure
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.ClosedExtension X))) :=
    TopologyByExample.closedExtension_admitsHSpace
-- closed-extension-has-closed-point-reflects: Closed extensions of nonempty spaces reflect having a closed point
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension X)) → (TopologyByExample.HasClosedPoint X)) :=
    fun h ↦ (let _ := h; TopologyByExample.GapTransfers.hasClosedPoint_closedExtension_iff.1 h)
-- closed-extension-has-countable-dispersion-set: A closed extension preserves having a countable dispersion set
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasCountableDispersionSet X) → (TopologyByExample.HasCountableDispersionSet (TopologyByExample.ClosedExtension X))) :=
    TopologyByExample.closedExtension_hasCountableDispersionSet
-- closed-extension-has-nontrivial-convergent-sequence: A closed extension preserves having a nontrivial convergent sequence
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasNontrivialConvergentSequence X) → (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedExtension X))) :=
    TopologyByExample.closedExtension_hasNontrivialConvergentSequence
-- closed-extension-hereditarily-connected: A closed extension is hereditarily connected iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.HereditarilyConnectedSpace X) :=
    TopologyByExample.ClosedExtension.hereditarilyConnectedSpace_iff
-- closed-extension-hereditarily-lindelof: The hereditary Lindelöf property and closed extensions
example (X : Type u) [TopologicalSpace X] :
    (HereditarilyLindelofSpace (TopologyByExample.ClosedExtension X)) ↔ (HereditarilyLindelofSpace X) :=
    TopologyByExample.ClosedExtension.lindelof_transfer
-- closed-extension-hereditarily-separable: Hereditary separability and closed extensions
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.HereditarilySeparableSpace X) :=
    TopologyByExample.ClosedExtension.separable_transfer
-- closed-extension-limit-point-compact-reflection: Limit-point compactness and closed extensions
example (X : Type u) [TopologicalSpace X] :
    ((∀ s : Set (TopologyByExample.ClosedExtension X), s.Infinite → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s))) :=
    TopologyByExample.ClosedExtension.limitPoint_reflect
-- closed-extension-markov-rothberger: A closed extension is Markov Rothberger iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .point .one .current (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.CoverGames.Wins .point .one .current X) :=
    TopologyByExample.SatX3.wins_closedExtension_iff
-- closed-extension-menger: A closed extension is Menger iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .point .fin .sequence (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.CoverGames.Wins .point .fin .sequence X) :=
    TopologyByExample.SatX3.wins_closedExtension_iff
-- closed-extension-not-arc-connected: The closed extension of a nonempty space is not arc connected
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.ClosedExtension X)) → False) :=
    TopologyByExample.ClosedExtension.not_injectivelyPathConnectedSpace
-- closed-extension-not-regular: The closed extension of a nonempty space is not regular
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((RegularSpace (TopologyByExample.ClosedExtension X)) → False) :=
    TopologyByExample.ClosedExtension.not_regularSpace
-- closed-extension-not-zero-dimensional: The closed extension of a nonempty space is not zero-dimensional
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((ZeroDimensionalSpace (TopologyByExample.ClosedExtension X)) → False) :=
    TopologyByExample.ClosedExtension.not_zeroDimensionalSpace
-- closed-extension-path-connected: A closed extension is path connected
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension X))) :=
    inferInstance
-- closed-extension-rothberger: A closed extension is Rothberger iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .point .one .sequence (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.CoverGames.Wins .point .one .sequence X) :=
    TopologyByExample.SatX3.wins_closedExtension_iff
-- closed-extension-scott: Scott topology transfer for closed extensions
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension X)) → (TopologyByExample.ScottTopologySpace X)) ∧ ((TopologyByExample.ScottTopologySpace X) → (TopologyByExample.DSpace X) → (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension X))) :=
    ⟨fun h ↦ @TopologyByExample.ClosedExtension.scottTopologySpace_of_closedExtension X _ h, fun h₁ h₂ ↦ @TopologyByExample.ClosedExtension.scottTopologySpace_of_dSpace X _ h₁ h₂⟩
-- closed-extension-separable: A closed extension is separable
example (X : Type u) [TopologicalSpace X] :
    ((TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension X))) :=
    inferInstance
-- closed-extension-sigma-compact: A closed extension is σ-compact iff the space is
example (X : Type u) [TopologicalSpace X] :
    (SigmaCompactSpace (TopologyByExample.ClosedExtension X)) ↔ (SigmaCompactSpace X) :=
    TopologyByExample.ClosedExtension.sigmaCompactSpace_iff
-- closed-extension-sigma-locally-finite-base: A closed extension has a σ-locally finite base iff the space is second countable
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.ClosedExtension X)) → (SecondCountableTopology X)) ∧ ((SecondCountableTopology X) → (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.ClosedExtension X))) :=
    ⟨TopologyByExample.ClosedExtension.sigmaLocallyFiniteBase_iff.1, TopologyByExample.ClosedExtension.sigmaLocallyFiniteBase_iff.2⟩
-- closed-extension-strategically-menger: A closed extension is strategically Menger iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .point .fin .history (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.CoverGames.Wins .point .fin .history X) :=
    TopologyByExample.SatX3.wins_closedExtension_iff
-- closed-extension-submetacompact: A closed extension is submetacompact iff the space is compact
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.SubmetacompactSpace (TopologyByExample.ClosedExtension X)) → (CompactSpace X)) ∧ ((CompactSpace X) → (TopologyByExample.SubmetacompactSpace (TopologyByExample.ClosedExtension X))) :=
    ⟨TopologyByExample.SatV3.submetacompactSpace_iff.1, TopologyByExample.SatV3.submetacompactSpace_iff.2⟩
-- closed-extension-ultraconnected: A closed extension is ultraconnected iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.UltraconnectedSpace X) :=
    TopologyByExample.ClosedExtension.ultraconnectedSpace_iff
-- closed-gdelta-countable-products: Closed G-delta sets in countable products
noncomputable example := @TopologyByExample.isGδ_closed_pi_of_finite_initial_products
assert_standard_axioms TopologyByExample.isGδ_closed_pi_of_finite_initial_products
-- closed-gdelta-implies-countably-metacompact: Spaces whose closed sets are G-delta are countably metacompact
noncomputable example := @TopologyByExample.countablyMetacompactSpace_of_closed_gdelta
assert_standard_axioms TopologyByExample.countablyMetacompactSpace_of_closed_gdelta
-- closed-image-point-finite-neighbourhoods-metacompact: Closed images of spaces with point-finite neighbourhood assignments
noncomputable example := @TopologyByExample.metacompactSpace_of_closed_image_of_pointFinite_neighbourhoods
assert_standard_axioms TopologyByExample.metacompactSpace_of_closed_image_of_pointFinite_neighbourhoods
-- closed-subspace-fully-t4: Closed subspaces of fully T₄ spaces are fully T₄
noncomputable example := @TopologyByExample.fullyT4Space_of_isClosedEmbedding
assert_standard_axioms TopologyByExample.fullyT4Space_of_isClosedEmbedding
-- closed-subspace-k1: Compact coherence of closed subspaces
noncomputable example := @TopologyByExample.CompactTests.coherent_closed
assert_standard_axioms TopologyByExample.CompactTests.coherent_closed
-- closures-of-open-sets-meet: If the closures of any two nonempty open sets meet, the space is connected and is Urysohn only if it has at most one point
noncomputable example := @TopologyByExample.preconnectedSpace_and_not_t25_of_closure_inter_closure
assert_standard_axioms TopologyByExample.preconnectedSpace_and_not_t25_of_closure_inter_closure
-- cocountable-copies-acyclic: Acyclicity of cocountable copies
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.AcyclicSpace (TopologyByExample.CocountableCopies X)) → (TopologyByExample.AcyclicSpace X)) ∧ ((TopologyByExample.AcyclicSpace X) → (TopologyByExample.AcyclicSpace (TopologyByExample.CocountableCopies X))) :=
    ⟨TopologyByExample.CocountableCopies.acyclic_iff.mp, TopologyByExample.CocountableCopies.acyclic_iff.mpr⟩
-- cocountable-copies-rationally-acyclic: Rational acyclicity of cocountable copies
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.RationallyAcyclicSpace (TopologyByExample.CocountableCopies X)) → (TopologyByExample.RationallyAcyclicSpace X)) ∧ ((TopologyByExample.RationallyAcyclicSpace X) → (TopologyByExample.RationallyAcyclicSpace (TopologyByExample.CocountableCopies X))) :=
    ⟨TopologyByExample.CocountableCopies.rational_iff.mp, TopologyByExample.CocountableCopies.rational_iff.mpr⟩
-- cocountable-copies-trivial-first-homology: Triviality of first homology of cocountable copies
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.CocountableCopies X)) → (TopologyByExample.TrivialFirstHomologySpace X)) ∧ ((TopologyByExample.TrivialFirstHomologySpace X) → (TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.CocountableCopies X))) :=
    ⟨TopologyByExample.CocountableCopies.trivialFirst_iff.mp, TopologyByExample.CocountableCopies.trivialFirst_iff.mpr⟩
-- cofinite-closed-retracts-implies-finite: An infinite cofinite space has a nonclosed retract
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] [TopologyByExample.ClosedRetracts X] :
    Finite X :=
    TopologyByExample.HasCofiniteTopology.finite_of_closedRetracts
-- cofinite-implies-strongly-locally-homogeneous: Cofinite spaces are strongly locally homogeneous
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
    TopologyByExample.HasCofiniteTopology.stronglyLocal
-- cofinite-implies-symmetrizable: Every cofinite space is symmetrizable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] :
    TopologyByExample.Develop.Symmetrizable X :=
    TopologyByExample.HasCofiniteTopology.symmetrizable
-- cofinite-nonconstant-path-implies-weakly-contractible: A cofinite space with a nonconstant path is weakly contractible
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] (h2 : ¬(TopologyByExample.TotallyPathDisconnectedSpace X)) :
    TopologyByExample.LocalHomotopy.WeakContractible (X) :=
    TopologyByExample.HasCofiniteTopology.weakContractible h2
-- cofinite-path-relative-homotopy: Relative homotopies into cofinite spaces with a nonconstant path
noncomputable example := @TopologyByExample.HasCofiniteTopology.homotopicRel
assert_standard_axioms TopologyByExample.HasCofiniteTopology.homotopicRel
-- cofinite-point-connected: Connectedness of a cofinite-point extension
example (X : Type u) [TopologicalSpace X] :
    ((PreconnectedSpace X) → (Finite X) ∨ (PreconnectedSpace (TopologyByExample.CofinitePoint X))) ∧ ((T1Space X) → (TopologyByExample.HasIsolatedPoint X) ∨ (PreconnectedSpace (TopologyByExample.CofinitePoint X))) :=
    ⟨fun _ ↦ or_iff_not_imp_left.mpr (fun hn ↦ by have : Infinite X := ⟨hn⟩; exact TopologyByExample.CofinitePoint.preconnected), fun _ ↦ or_iff_not_imp_left.mpr TopologyByExample.CofinitePoint.preconnected_of_no_isolated⟩
-- cofinite-point-density-at-most-c: The cofinite-point extension has density at most continuum iff the space does
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Cardinals.density (TopologyByExample.CofinitePoint X) ≤ Cardinal.continuum) ↔ (TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) :=
    TopologyByExample.SmallDensity.cofinitePoint
-- cofinite-point-has-closed-point: The cofinite point is closed
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint (TopologyByExample.CofinitePoint X))) :=
    TopologyByExample.CofinitePoint.hasClosedPoint
-- cofinite-point-has-isolated-point: Isolated points in a cofinite-point extension
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasIsolatedPoint X) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.CofinitePoint X))) ∧ ((TopologyByExample.HasIsolatedPoint (TopologyByExample.CofinitePoint X)) → (Finite X) ∨ (TopologyByExample.HasIsolatedPoint X)) ∧ ((Finite X) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.CofinitePoint X))) :=
    ⟨fun _ ↦ TopologyByExample.CofinitePoint.isolated, fun h ↦ or_iff_not_imp_left.mpr (fun hn ↦ by have : Infinite X := ⟨hn⟩; exact TopologyByExample.CofinitePoint.reflectIsolated h), fun h ↦ TopologyByExample.CofinitePoint.isolatedPoint_of_finite h⟩
-- cofinite-point-hereditarily-separable: Hereditary separability of a cofinite-point extension
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.CofinitePoint X)) ↔ (TopologyByExample.HereditarilySeparableSpace X) :=
    TopologyByExample.CofinitePoint.hereditarilySeparable_iff
-- cofinite-point-k2-hausdorff: The cofinite-point extension of a T₁ anticompact space is $k_2$-Hausdorff
example (X : Type u) [TopologicalSpace X] :
    ((T1Space X) → (TopologyByExample.AnticompactSpace X) → (TopologyByExample.CompactTests.KTwoHausdorff (TopologyByExample.CofinitePoint X))) :=
    fun h1 h2 ↦ @TopologyByExample.SatX3.kTwoHausdorff_cofinitePoint X _ h1 h2
-- cofinite-point-open-extension-singleton-path-component: A singleton path component in a cofinite-point extension
noncomputable example := @TopologyByExample.EulerComponents.singleton_component
assert_standard_axioms TopologyByExample.EulerComponents.singleton_component
-- cofinite-point-radial: Radiality and cofinite-point extensions
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RadialSpace (TopologyByExample.CofinitePoint X)) ↔ (TopologyByExample.RadialSpace X) :=
    TopologyByExample.CofinitePoint.radial_iff
-- cofinite-point-separable: Separability of a cofinite-point extension
example (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace (TopologyByExample.CofinitePoint X)) ↔ (TopologicalSpace.SeparableSpace X) :=
    TopologyByExample.CofinitePoint.separable_iff
-- cofinite-point-sequential: Sequentiality of a cofinite-point extension
example (X : Type u) [TopologicalSpace X] :
    (SequentialSpace (TopologyByExample.CofinitePoint X)) ↔ (SequentialSpace X) :=
    TopologyByExample.CofinitePoint.sequential_iff
-- cofinite-point-t2: A cofinite-point extension is Hausdorff iff the space is discrete
example (X : Type u) [TopologicalSpace X] :
    ((T2Space (TopologyByExample.CofinitePoint X)) → (DiscreteTopology X)) ∧ ((DiscreteTopology X) → (T2Space (TopologyByExample.CofinitePoint X))) :=
    ⟨TopologyByExample.CofinitePoint.t2Space_iff.mp, TopologyByExample.CofinitePoint.t2Space_iff.mpr⟩
-- cofinite-point-weak-hausdorff-reflection: If a cofinite-point extension is weak Hausdorff, the space is discrete
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.WeakHausdorffSpace (TopologyByExample.CofinitePoint X)) → (DiscreteTopology X)) :=
    fun h ↦ @TopologyByExample.SatX3.discrete_of_weakHausdorff X _ h
-- cofinite-refinement-cardinality-at-most-2-to-c: Cofinite refinement and spaces with cardinality at most $2^{\mathfrak{c}}$
example (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk (TopologyByExample.CofiniteRefinement X) ≤ 2 ^ Cardinal.continuum) ↔ (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.CofiniteRefinement.cardinalityLePowerC_iff
-- cofinite-refinement-core-compact: Core compactness and cofinite refinement
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoreCompactSpace (TopologyByExample.CofiniteRefinement X)) ↔ (TopologyByExample.CoreCompactSpace X) :=
    TopologyByExample.CofiniteRefinement.coreCompactSpace_iff
-- cofinite-refinement-countable-tightness: Countable tightness and cofinite refinement
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountablyTightSpace (TopologyByExample.CofiniteRefinement X)) ↔ (TopologyByExample.CountablyTightSpace X) :=
    TopologyByExample.CofiniteRefinement.countablyTightSpace_iff
-- cofinite-refinement-frechet-urysohn: The Fréchet–Urysohn property and cofinite refinement
example (X : Type u) [TopologicalSpace X] :
    (FrechetUrysohnSpace (TopologyByExample.CofiniteRefinement X)) ↔ (FrechetUrysohnSpace X) :=
    TopologyByExample.CofiniteRefinement.frechetUrysohnSpace_iff
-- cofinite-refinement-has-nontrivial-convergent-sequence: Injective convergent sequences and cofinite refinement
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.CofiniteRefinement X)) ↔ (TopologyByExample.HasNontrivialConvergentSequence X) :=
    TopologyByExample.CofiniteRefinement.nontrivialConvergentSequence_iff
-- cofinite-refinement-homeomorphism-fixed-point-property: Homeomorphism fixed points and cofinite refinement
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CofiniteRefinement X)) → (TopologyByExample.HomeomorphismFixedPointProperty X)) :=
    TopologyByExample.CofiniteRefinement.reflectHomeomorphismFixedPointProperty
-- cofinite-refinement-scattered: Cofinite refinement preserves scatteredness
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.ScatteredSpace X) → (TopologyByExample.ScatteredSpace (TopologyByExample.CofiniteRefinement X))) :=
    TopologyByExample.CofiniteRefinement.scattered
-- cofinite-refinement-second-countable: Second countability of the cofinite refinement implies second countability of the space
example (X : Type u) [TopologicalSpace X] :
    ((SecondCountableTopology (TopologyByExample.CofiniteRefinement X)) → (SecondCountableTopology X)) :=
    TopologyByExample.CofiniteRefinement.reflectSecondCountableTopology
-- cofinite-refinement-separable: Separability of the cofinite refinement implies separability of the space
example (X : Type u) [TopologicalSpace X] :
    ((TopologicalSpace.SeparableSpace (TopologyByExample.CofiniteRefinement X)) → (TopologicalSpace.SeparableSpace X)) :=
    TopologyByExample.CofiniteRefinement.reflectSeparable
-- cofinite-refinement-sequentially-compact: Sequential compactness and cofinite refinement
example (X : Type u) [TopologicalSpace X] :
    (SeqCompactSpace (TopologyByExample.CofiniteRefinement X)) ↔ (SeqCompactSpace X) :=
    TopologyByExample.CofiniteRefinement.seqCompactSpace_iff
-- cofinite-refinement-subsingleton: Cofinite refinement and spaces with at most one point
example (X : Type u) [TopologicalSpace X] :
    (Subsingleton (TopologyByExample.CofiniteRefinement X)) ↔ (Subsingleton X) :=
    TopologyByExample.CofiniteRefinement.subsingleton_iff
-- cofinite-refinement-unique-sequential-limits: Cofinite refinement preserves uniqueness of sequential limits
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.UniqueSequentialLimitsSpace X) → (TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.CofiniteRefinement X))) :=
    TopologyByExample.CofiniteRefinement.uniqueSequentialLimits
-- cofinite-refinement-well-filtered: Well-filteredness of the cofinite refinement implies well-filteredness of the space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.WellFilteredSpace (TopologyByExample.CofiniteRefinement X)) → (TopologyByExample.WellFilteredSpace X)) :=
    TopologyByExample.CofiniteRefinement.reflectWellFilteredSpace
-- coherent-retract: Retracts of coherent spaces are coherent
noncomputable example := @TopologyByExample.coherentSpace_of_retract
assert_standard_axioms TopologyByExample.coherentSpace_of_retract
-- coherent-totally-disconnected-implies-unique-sequential-limits: Coherent, Totally disconnected implies Unique sequential limits
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CoherentSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.UniqueSequentialLimitsSpace X :=
    TopologyByExample.CoherentTotallyDisconnected.uniqueSequentialLimitsSpace
-- collectionwise-normal-developable-implies-sigma-locally-finite-base: Developable collectionwise normal spaces have a σ-locally finite base
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CollectionwiseNormalSpace X] [TopologyByExample.Develop.Developable X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
    TopologyByExample.SatK.sigmaLocallyFiniteBase_of_developable
-- collectionwise-normal-extremally-disconnected-implies-ultranormal: A space that is collectionwise normal and extremally disconnected is ultranormal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CollectionwiseNormalSpace X] [ExtremallyDisconnected X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T134 _ _ inferInstance inferInstance hn)
-- compact-connected-t2-slh-implies-strongly-2-homogeneous: Compact connected Hausdorff strongly locally homogeneous spaces are strongly 2-homogeneous
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] :
    TopologyByExample.StronglyTwoHomogeneousSpace X :=
    TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_of_compact
-- compact-hereditarily-lindelof-implies-sequentially-compact: Sequential compactness of compact hereditarily Lindelöf spaces
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [HereditarilyLindelofSpace X] :
    SeqCompactSpace X :=
    TopologyByExample.SequenceLimits.compactHL
-- compact-implies-paracompact: Compact spaces are paracompact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_compactSpace
-- compact-k1-hausdorff-implies-connected-quasicomponents: A space that is compact and $k_1$-Hausdorff has connected quasicomponents
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.ConnectedQuasicomponents X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T205 _ _ inferInstance hn inferInstance)
-- compact-k1-hausdorff-implies-semi-hausdorff: A space that is compact and $k_1$-Hausdorff is semi-Hausdorff
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.SemiHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T448 _ _ inferInstance inferInstance hn)
-- compact-k1-hausdorff-implies-strongly-choquet: A space that is compact and $k_1$-Hausdorff is strongly Choquet
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.StronglyChoquetSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T099 _ _ inferInstance inferInstance hn)
-- compact-metrizable-implies-eberlein-compact: Compact metrizable spaces are Eberlein compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.EberleinCompactSpace X :=
    TopologyByExample.CompactHausdorff.compact_metrizable_eberleinCompact
-- compact-open-basis-cosmic-implies-embeds-in-w-group: A space that has a basis of compact open sets and is cosmic embeds in a topological $W$-group
example (X : Type u) [TopologicalSpace X] [PrespectralSpace X] (h2 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) :
    TopologyByExample.EmbedsInWGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T329 _ _ inferInstance h2 hn)
-- compact-open-basis-implies-locally-compact: Spaces with a basis of compact open sets are locally compact
example (X : Type u) [TopologicalSpace X] [PrespectralSpace X] :
    LocallyCompactSpace X :=
    inferInstance
-- compact-open-basis-quasi-sober-implies-strongly-choquet: Quasi-sober spaces with a basis of compact open sets are strongly Choquet
example (X : Type u) [TopologicalSpace X] [PrespectralSpace X] [QuasiSober X] :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.SatM.stronglyChoquetSpace_of_prespectral_quasiSober
-- compact-partition-topology-implies-finitely-many-open-sets: Compact partition spaces have finitely many open sets
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.PartitionTopologySpace X] :
    Finite (TopologicalSpace.Opens X) :=
    TopologyByExample.PartitionTopologySpace.finite_opens
-- compact-perfectly-normal-product: A compact perfectly normal product with one countable base
noncomputable example := @TopologyByExample.SuslinCantorCone.perfectlyNormalSpace_prod
assert_standard_axioms TopologyByExample.SuslinCantorCone.perfectlyNormalSpace_prod
-- compact-small-fibers-uniform-control: Uniform control from small fibres on a compact domain
noncomputable example := @TopologyByExample.ArcLike.HasSmallFibers.exists_uniform_control
assert_standard_axioms TopologyByExample.ArcLike.HasSmallFibers.exists_uniform_control
-- compact-t0-implies-van-douwen-d-space: Compact T₀ spaces are D-spaces
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T0Space X] :
    TopologyByExample.VanDouwenDSpace (X) :=
    TopologyByExample.VanDouwenDSpace.of_compact_t0
-- compact-t1-implies-not-cut-point-space: No compact T₁ space is a cut-point space
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T1Space X] :
    ¬(TopologyByExample.CutPointSpace X) :=
    TopologyByExample.ForbiddenTriples.not_cutPointSpace_of_compact_t1
-- compact-t2-completely-normal-sequential-implies-frechet-urysohn: Compact Hausdorff completely normal sequential spaces are Fréchet–Urysohn
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [CompletelyNormalSpace X] [SequentialSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_completelyNormal_sequential_frechetUrysohn
-- compact-t2-countably-tight-ccc-implies-weight-at-most-c: Compact Hausdorff countably tight ccc spaces have weight at most continuum
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.CountablyTightSpace X] (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    TopologyByExample.WeightAtMostContinuum X :=
    TopologyByExample.CompactHausdorff.compact_t2_countablyTight_ccc_weightAtMostContinuum h4
-- compact-t2-hereditarily-paracompact-implies-frechet-urysohn: Compact Hausdorff hereditarily paracompact spaces are Fréchet–Urysohn
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HereditarilyParacompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn
-- compact-t2-hereditarily-paracompact-scattered-implies-eberlein-compact: Compact Hausdorff hereditarily paracompact scattered spaces are Eberlein compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HereditarilyParacompactSpace X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.EberleinCompactSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_scattered_eberlein
-- compact-t2-implies-compact-open-homeo-group: Compact Hausdorff spaces have a compact-open topological homeomorphism group
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.HomeoGroups.compact_t2_compactOpenHomeoGroup
-- compact-t2-scattered-implies-sequentially-compact: Scattered compact Hausdorff spaces are sequentially compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.ScatteredSpace X] :
    SeqCompactSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_scattered_seqCompact
-- compact-t2-sequentially-compact-ccc-implies-weight-at-most-c: Compact Hausdorff sequentially compact ccc spaces have weight at most continuum
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [SeqCompactSpace X] (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    TopologyByExample.WeightAtMostContinuum X :=
    TopologyByExample.CompactHausdorff.compact_t2_seqCompact_ccc_weightAtMostContinuum h4
-- compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh: Nonempty compact crowded zero-dimensional second-countable T1 spaces are countable dense homogeneous
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) [Nonempty X] :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    TopologyByExample.PolishSpaces.compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_countableDenseHomogeneous h5
-- compact-zero-dim-2nd-t1-no-iso-rigid-implies-discrete: Compact crowded zero-dimensional second-countable T1 rigid spaces are discrete
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) [TopologyByExample.RigidSpace X] :
    DiscreteTopology X :=
    TopologyByExample.PolishSpaces.compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_rigid_discrete h5
-- compatible-spike-tests: Compatible finite tests at spikes
noncomputable example := @TopologyByExample.MarkedSupports.compatible
assert_standard_axioms TopologyByExample.MarkedSupports.compatible
-- complete-linearly-orderable-countable-sets-closed-implies-lc-one: A space that is completely linearly orderable and has all countable subsets closed is $LC^1$
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder) [TopologyByExample.CountableSetsClosed X] :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T485 _ _ h1 inferInstance hn)
-- complete-linearly-orderable-implies-compact: Completely linearly orderable spaces are compact
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder) :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_exists_completeLinearOrder h1
-- completely-metrizable-countable-implies-scattered: Countable completely metrizable spaces are scattered
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [Countable X] :
    TopologyByExample.ScatteredSpace X :=
    TopologyByExample.PolishSpaces.completelyMetrizable_countable_scattered
-- completely-metrizable-implies-dieudonne-complete: Completely metrizable spaces are Dieudonné complete
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    TopologyByExample.DieudonneCompleteSpace X :=
    TopologyByExample.dieudonneComplete_of_completelyMetrizable
-- completely-metrizable-implies-metrizable: Completely metrizable spaces are metrizable
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.metrizableSpace_of_isCompletelyMetrizableSpace
-- completely-metrizable-not-scattered-implies-not-cardinality-less-than-c: Non-scattered completely metrizable spaces have cardinality at least the continuum
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] (h2 : ¬(TopologyByExample.ScatteredSpace X)) :
    ¬(Cardinal.mk X < Cardinal.continuum) :=
    not_lt.mpr (TopologyByExample.continuum_le_cardinal_of_completelyMetrizable_not_scattered h2)
-- completely-metrizable-ultraparacompact-implies-totally-disconnected: A space that is completely metrizable and ultraparacompact is totally disconnected
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TotallyDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T503 _ _ inferInstance hn inferInstance)
-- completely-normal-extremally-disconnected-implies-ultranormal: A space that is completely normal and extremally disconnected is ultranormal
example (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] [ExtremallyDisconnected X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T255 _ _ inferInstance inferInstance hn)
-- completely-normal-hausdorff-weakly-contractible-implies-arc-connected: A space that is completely normal Hausdorff and weakly contractible is arc connected
example (X : Type u) [TopologicalSpace X] (h1 : CompletelyNormalSpace X ∧ T2Space X) (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.InjectivelyPathConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T162 _ _ hn h1 h2)
-- completely-normal-strongly-connected-implies-ultranormal: A space that is completely normal and strongly connected is ultranormal
example (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T415 _ _ inferInstance inferInstance hn)
-- completely-regular-countable-chain-condition-implies-cozero-complemented: Completely regular spaces satisfying the countable chain condition are cozero complemented
example (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    TopologyByExample.CozeroComplementedSpace X :=
    TopologyByExample.completelyRegular_ccc_cozeroComplemented h2
-- completely-regular-k-omega-1-space-implies-shrinking: A space that is completely regular and a $k_{\omega,1}$-space is shrinking
example (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    TopologyByExample.ShrinkingSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T121 _ _ inferInstance h2 hn)
-- completely-regular-less-than-continuum-implies-zero-dimensional: Completely regular spaces smaller than the continuum are zero-dimensional
example (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    ZeroDimensionalSpace X :=
    TopologyByExample.PolishSpaces.zeroDimensional_of_completelyRegular_small h2
-- completely-regular-t0-implies-functionally-hausdorff: Completely regular T₀ spaces are functionally Hausdorff
example (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [T0Space X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    inferInstance
-- composants-countable-compact-union: Composants are countable unions of proper compact connected sets
noncomputable example := @TopologyByExample.composant_eq_iUnion
assert_standard_axioms TopologyByExample.composant_eq_iUnion
-- compressed-real-metric: An incomplete bounded metric with the usual real topology
noncomputable example := @TopologyByExample.CompressedRealMetric.metric_spec
assert_standard_axioms TopologyByExample.CompressedRealMetric.metric_spec
-- conditions-imply-completely-normal-hausdorff: A space that is completely normal and Hausdorff is completely normal Hausdorff
example (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] [T2Space X] :
    CompletelyNormalSpace X ∧ T2Space X :=
    TopologyByExample.PropertyCombinations.CompletelyNormalHausdorff.intro
-- conditions-imply-normal-hausdorff: A space that is normal and Hausdorff is normal Hausdorff
example (X : Type u) [TopologicalSpace X] [NormalSpace X] [T2Space X] :
    NormalSpace X ∧ T2Space X :=
    TopologyByExample.PropertyCombinations.NormalHausdorff.intro
-- conditions-imply-perfectly-normal-t1: A space that is perfectly normal and T₁ is perfectly normal T₁
example (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] [T1Space X] :
    PerfectlyNormalSpace X ∧ T1Space X :=
    TopologyByExample.PropertyCombinations.PerfectlyNormalT1.intro
-- connected-compact-homogeneous-embeddable-in-real-line-implies-subsingleton: Connected compact homogeneous subspaces of the real line have at most one point
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [CompactSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    Subsingleton X :=
    TopologyByExample.PolishSpaces.connected_compact_homogeneous_embeddableInRealLine_subsingleton
-- connected-compact-nonempty-embeddable-in-real-line-implies-fpp: Nonempty compact connected subspaces of the real line have the fixed-point property
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [CompactSpace X] [TopologyByExample.EmbeddableInRealLine X] [Nonempty X] :
    TopologyByExample.FixedPointProperty X :=
    TopologyByExample.PolishSpaces.connected_compact_nonempty_embeddableInRealLine_fixedPointProperty
-- connected-discrete-isolated-implies-dispersion-point: Connected discrete spaces with an isolated point have a dispersion point
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [DiscreteTopology X] [TopologyByExample.HasIsolatedPoint X] :
    TopologyByExample.HasDispersionPoint X :=
    TopologyByExample.PolishSpaces.connected_discrete_isolated_dispersionPoint
-- connected-linearly-orderable-separable-implies-embeddable-in-real-line: Every connected separable linearly orderable space embeds in the real line
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [TopologicalSpace.SeparableSpace X] :
    TopologyByExample.EmbeddableInRealLine X :=
    TopologyByExample.PolishSpaces.connected_linearlyOrderable_separable_embeddableInRealLine h2
-- connected-locally-compact-polish-cdh-implies-bihomogeneous: Connected locally compact countable dense homogeneous Polish spaces are bihomogeneous
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologicalSpace.SeparableSpace X] [PreconnectedSpace X] [LocallyCompactSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    TopologyByExample.BihomogeneousSpace X :=
    TopologyByExample.PolishSpaces.connected_locallyCompact_polish_cdh_bihomogeneous
-- connected-locally-connected-scattered-implies-strongly-connected: Connected locally connected scattered spaces are strongly connected
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [LocallyConnectedSpace X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_preconnectedSpace_locallyConnectedSpace_scatteredSpace
-- connected-sequentially-compact-orderable-fixed-points: Sequentially compact connected linearly orderable spaces with at least two points have the fixed-point property
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SeqCompactSpace X] (h3 : ¬(Subsingleton X)) (h4 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.FixedPointProperty X :=
    TopologyByExample.fixedPoint_of_linearlyOrderable h3 h4
-- connected-zero-dimensional-implies-indiscrete: Connected, zero-dimensional spaces are indiscrete
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [ZeroDimensionalSpace X] :
    IndiscreteTopology X :=
    TopologyByExample.indiscreteTopology_of_preconnectedSpace
-- contains-beta-nat-implies-not-hereditarily-lindelof: Spaces containing $\beta\mathbb{N}$ are not hereditarily Lindelöf
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(HereditarilyLindelofSpace X) :=
    TopologyByExample.SizeTwoGapResolutions.not_hereditarilyLindelofSpace_of_containsBetaNat
-- contains-beta-nat-implies-not-hereditarily-paracompact: No hereditarily paracompact space contains a copy of βℕ
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.HereditarilyParacompactSpace X) :=
    TopologyByExample.containsBetaNat_not_hereditarilyParacompact
-- contains-beta-nat-implies-not-scattered: Spaces containing $\beta\mathbb{N}$ are not scattered
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.ScatteredSpace X) :=
    TopologyByExample.SizeTwoGapResolutions.not_scatteredSpace_of_containsBetaNat
-- continuous-domain-characterisation: Characterisation of continuous domains as sober $C$-spaces
noncomputable example := @TopologyByExample.cSpace_dSpace_iff_continuousDcpo_scott
assert_standard_axioms TopologyByExample.cSpace_dSpace_iff_continuousDcpo_scott
-- continuous-image-compact: Continuous images of compact spaces are compact
noncomputable example := @Function.Surjective.compactSpace
assert_standard_axioms Function.Surjective.compactSpace
-- continuum-above-aleph-two-implies-not-continuum-aleph-two: If $\aleph_2<\mathfrak c$, then $\mathfrak c\ne\aleph_2$.
noncomputable example := @TopologyByExample.CardinalArithmeticCases.above_aleph_two_implies_not_eq
assert_standard_axioms TopologyByExample.CardinalArithmeticCases.above_aleph_two_implies_not_eq
-- continuum-space-ultraparacompact-implies-developable: A space that is a continuum and ultraparacompact is developable
example (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.Develop.Developable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T798 _ _ h1 hn inferInstance)
-- continuum-space-ultraparacompact-implies-subsingleton: A space that is a continuum and ultraparacompact has at most one point
example (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) [TopologyByExample.UltraparacompactSpace X] :
    Subsingleton X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T196 _ _ h1 hn inferInstance)
-- contractible-implies-rationally-acyclic: Contractible spaces are rationally acyclic
example (X : Type u) [TopologicalSpace X] [ContractibleSpace X] :
    TopologyByExample.RationallyAcyclicSpace X :=
    TopologyByExample.CWComplexes.contractible_rationallyAcyclic
-- contractible-implies-simply-connected: Contractible spaces are simply connected
example (X : Type u) [TopologicalSpace X] [ContractibleSpace X] :
    SimplyConnectedSpace X :=
    TopologyByExample.CWComplexes.contractible_simplyConnected
-- contractible-implies-weakly-locally-contractible: Contractible spaces are weakly locally contractible
example (X : Type u) [TopologicalSpace X] [ContractibleSpace X] :
    TopologyByExample.LocalHomotopy.WeakLocalContractible (X) :=
    TopologyByExample.LocalHomotopy.weak_of_contractible
-- contractible-linearly-orderable-implies-sigma-compact: Contractible linearly orderable spaces are σ-compact
example (X : Type u) [TopologicalSpace X] [ContractibleSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    SigmaCompactSpace X :=
    by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.sigmaCompactSpace_of_contractibleSpace_orderTopology
-- convex-set-path-connected: Two points of a convex set are joined by a path inside it
noncomputable example := @TopologyByExample.joinedIn_of_convex
assert_standard_axioms TopologyByExample.joinedIn_of_convex
-- corson-compact-implies-t2: Corson compact spaces are Hausdorff
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    T2Space X :=
    TopologyByExample.CompactHausdorff.corsonCompact_t2
-- corson-compact-ultraparacompact-implies-totally-separated: A space that is Corson compact and ultraparacompact is totally separated
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TotallySeparatedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T308 _ _ inferInstance hn inferInstance)
-- corson-compact-weakly-first-countable-implies-well-based: A space that is Corson compact and weakly first countable is well-based
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] [TopologyByExample.RadialMore.Weak X] :
    TopologyByExample.RadialMore.WellBased X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T095 _ _ inferInstance inferInstance hn)
-- cosmic-finite-cantor-bendixson-rank-implies-ultranormal: A space that is cosmic and has finite Cantor-Bendixson rank is ultranormal
example (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) [TopologyByExample.FiniteCantorBendixsonRankSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T650 _ _ h1 inferInstance hn)
-- cosmic-k-omega-3-space-implies-sequential: A space that is cosmic and a $k_{\omega,3}$-space is sequential
example (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) (h2 : TopologyByExample.CompactTests.KOmega true X) :
    SequentialSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T737 _ _ h1 h2 hn)
-- countable-arc-connected-implies-subsingleton: Countable arc connected spaces have at most one point
example (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.InjectivelyPathConnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_countable_of_injectivelyPathConnectedSpace
-- countable-baire-open-orbits-implies-alexandrov: Countable Baire spaces with open orbits are Alexandrov
example (X : Type u) [TopologicalSpace X] [Countable X] [BaireSpace X] [TopologyByExample.OpenOrbitsSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.alexandrov_of_countable_baire_openOrbits
-- countable-baire-open-orbits-implies-r0: Countable Baire spaces with open orbits are R₀
example (X : Type u) [TopologicalSpace X] [Countable X] [BaireSpace X] [TopologyByExample.OpenOrbitsSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_countable_baire_openOrbits
-- countable-chain-condition-implies-weakly-lindelof: The countable chain condition implies the weak Lindelöf property
example (X : Type u) [TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    TopologyByExample.WeaklyLindelofSpace X :=
    TopologyByExample.WeaklyLindelofSpace.of_ccc h1
-- countable-chain-condition-pseudometrizable-implies-k-lindelof: A space that satisfies the countable chain condition and is pseudometrizable is k-Lindelöf
example (X : Type u) [TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .compact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T052 _ _ h1 hn inferInstance)
-- countable-coherent-core-compact-d-space-implies-locally-compact: Countable coherent core-compact d-spaces are locally compact
example (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.CoherentSpace X] [TopologyByExample.CoreCompactSpace X] [TopologyByExample.DSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.CountableCoherentCore.locallyCompactSpace_of_dSpace
-- countable-core-compact-scott-d-space-implies-sober: Countable core-compact dcpos in the Scott topology are sober
example (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.CoreCompactSpace X] [TopologyByExample.ScottTopologySpace X] [TopologyByExample.DSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.CountableScott.soberSpace
-- countable-core-compact-scott-implies-locally-compact: Countable core-compact Scott spaces are locally compact
example (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.CoreCompactSpace X] [TopologyByExample.ScottTopologySpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.CountableScott.locallyCompactSpace
-- countable-cover-by-half-open-intervals: Countably many half-open intervals cover a second countable linear order
noncomputable example := @TopologyByExample.exists_countable_forall_mem_Ico
assert_standard_axioms TopologyByExample.exists_countable_forall_mem_Ico
-- countable-dense-interval-arc: A closed interval with a countable order-dense subset is an arc
noncomputable example := @TopologyByExample.nonempty_homeomorph_Icc_of_countable_dense
assert_standard_axioms TopologyByExample.nonempty_homeomorph_Icc_of_countable_dense
-- countable-dense-intervals-first-countable: A linearly ordered space whose closed intervals have countable order-dense subsets is first countable
noncomputable example := @TopologyByExample.firstCountableTopology_of_countable_dense
assert_standard_axioms TopologyByExample.firstCountableTopology_of_countable_dense
-- countable-dimensional-from-countable-cover: Countable covers by countable-dimensional subspaces
noncomputable example := @TopologyByExample.CountableDimensionalSpace.of_cover
assert_standard_axioms TopologyByExample.CountableDimensionalSpace.of_cover
-- countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional: Second countable completely normal countable-dimensional spaces are weakly infinite-dimensional
example (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] [CompletelyNormalSpace X] [TopologyByExample.CountableDimensionalSpace X] :
    TopologyByExample.WeaklyInfiniteDimensionalSpace X :=
    TopologyByExample.PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional
-- countable-discrete-implies-ordinal-space: Countable discrete spaces are ordinal spaces
example (X : Type u) [TopologicalSpace X] [Countable X] [DiscreteTopology X] :
    TopologyByExample.OrdinalTopologySpace X :=
    TopologyByExample.OrdinalTopologySpace.of_discrete
-- countable-endomorphisms-not-finite-implies-t0: A space that has countably many continuous self-maps and is not finite is T₀
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] (h2 : ¬(Finite X)) :
    T0Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.s2_1 _ _ inferInstance h2 hn)
-- countable-endomorphisms-not-t1-implies-noetherian: A space with countably many continuous self-maps is T₁ or Noetherian
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] (h2 : ¬(T1Space X)) :
    TopologicalSpace.NoetherianSpace X :=
    TopologyByExample.CountableEndomorphisms.noetherian h2
-- countable-endomorphisms-regular-implies-finite: Regular spaces with countably many self-maps
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] [RegularSpace X] :
    Finite X :=
    TopologyByExample.CountableEndomorphisms.regular
-- countable-endomorphisms-topological-manifold-implies-punctiform: A space that has countably many continuous self-maps and is a topological manifold is punctiform
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] (h2 : TopologyByExample.LocalModels.Manifold false X) :
    TopologyByExample.PunctiformSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T826 _ _ inferInstance hn h2)
-- countable-endomorphisms-topological-manifold-implies-ultranormal: A space that has countably many continuous self-maps and is a topological manifold is ultranormal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] (h2 : TopologyByExample.LocalModels.Manifold false X) :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T755 _ _ inferInstance h2 hn)
-- countable-extent-closed-subspace: Closed subspaces preserve countable extent
noncomputable example := @TopologyByExample.countableExtent_of_isClosedEmbedding
assert_standard_axioms TopologyByExample.countableExtent_of_isClosedEmbedding
-- countable-extent-t1-gdelta-space-implies-countable-spread: T₁ $G_\delta$ spaces of countable extent have countable spread
example (X : Type u) [TopologicalSpace X] (h1 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) [T1Space X] [TopologyByExample.GDeltaSpace X] :
    TopologyByExample.CountableSpread X :=
    TopologyByExample.GDeltaSpace.countableSpread h1
-- countable-functionally-hausdorff-implies-submetrizable: Countable functionally Hausdorff spaces are submetrizable
example (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.FunctionallyHausdorffSpace X] :
    TopologyByExample.SubmetrizableSpace X :=
    TopologyByExample.submetrizableSpace_of_countable_of_functionallyHausdorffSpace
-- countable-implies-countable-network: Countable spaces have a countable network
example (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.CountableNetwork X :=
    TopologyByExample.CountableNetwork.of_countable
-- countable-k-network-implies-sigma-locally-finite-k-network: A countable $k$-network is σ-locally finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableKNetwork X] :
    TopologyByExample.SigmaLocallyFiniteKNetwork X :=
    TopologyByExample.SigmaLocallyFiniteKNetwork.of_countable
-- countable-network-implies-hereditarily-separable: Spaces with a countable network are hereditarily separable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableNetwork X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.CountableNetwork.hereditarilySeparable
-- countable-not-discrete-not-cdh: Countable non-discrete spaces are not countable dense homogeneous
example (X : Type u) [TopologicalSpace X] [Countable X] (h2 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) :=
    TopologyByExample.HomeoGroups.countable_not_discrete_not_cdh h2
-- countable-path-images-obstruct-arcs: Countable path images obstruct arcs in nondiscrete spaces
noncomputable example := @TopologyByExample.not_injectivelyPathConnected_and_not_locally_of_countable_ranges
assert_standard_axioms TopologyByExample.not_injectivelyPathConnected_and_not_locally_of_countable_ranges
-- countable-pi-weight-implies-separable: Spaces of countable $\pi$-weight are separable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountablePiWeight X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CountablePiWeight.separable
-- countable-power-acyclic-reflects: Countable powers reflect acyclicity
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.AcyclicSpace (ℕ → X)) → (TopologyByExample.AcyclicSpace X)) :=
    TopologyByExample.CWComplexes.piNat_acyclic_reflect
-- countable-power-bihomogeneous: Countable power of a bihomogeneous space is bihomogeneous
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X] :
    TopologyByExample.BihomogeneousSpace (ℕ → X) :=
    TopologyByExample.PolishSpaces.piNat_bihomogeneous
-- countable-power-c-space: A countable power is a $C$-space iff its factor is a compact ultraconnected $C$-space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.CSpace (ℕ → X)) → (TopologyByExample.CSpace X)) ∧ ((TopologyByExample.CSpace (ℕ → X)) → (CompactSpace X)) ∧ ((TopologyByExample.CSpace (ℕ → X)) → (TopologyByExample.UltraconnectedSpace X)) ∧ ((TopologyByExample.CSpace X) → (CompactSpace X) → (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.CSpace (ℕ → X))) :=
    ⟨fun h ↦ (TopologyByExample.cSpace_countablePower_iff.mp h).1, fun h ↦ (TopologyByExample.cSpace_countablePower_iff.mp h).2.1, fun h ↦ (TopologyByExample.cSpace_countablePower_iff.mp h).2.2, fun h k l ↦ TopologyByExample.cSpace_countablePower_iff.mpr ⟨h, k, l⟩⟩
-- countable-power-cardinality-at-most-2-to-c-reflection: Bounds on cardinality for countable powers at $2^{\mathfrak{c}}$
example (X : Type u) [TopologicalSpace X] :
    ((Cardinal.mk (ℕ → X) ≤ 2 ^ Cardinal.continuum) → (Cardinal.mk X ≤ 2 ^ Cardinal.continuum)) :=
    TopologyByExample.Factors.Power.cardTwoC
-- countable-power-cardinality-less-than-c: A countable power has cardinality below the continuum iff the space has at most one point
example (X : Type u) [TopologicalSpace X] :
    ((Cardinal.mk (ℕ → X) < Cardinal.continuum) → (Subsingleton X)) ∧ ((Subsingleton X) → (Cardinal.mk (ℕ → X) < Cardinal.continuum)) :=
    ⟨TopologyByExample.cardinalityLessThanContinuum_pi_nat_iff.1, TopologyByExample.cardinalityLessThanContinuum_pi_nat_iff.2⟩
-- countable-power-connected: A countable power is connected iff the space is
example (X : Type u) [TopologicalSpace X] :
    (PreconnectedSpace (ℕ → X)) ↔ (PreconnectedSpace X) :=
    TopologyByExample.preconnectedSpace_pi_nat_iff
-- countable-power-countable-tightness-reflection: Countable tightness reflected by countable powers
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.CountablyTightSpace (ℕ → X)) → (TopologyByExample.CountablyTightSpace X)) :=
    fun _ ↦ TopologyByExample.Factors.Power.tightness
-- countable-power-countably-compact: If a countable power is countably compact, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((CountablyCompactSpace (ℕ → X)) → (CountablyCompactSpace X)) :=
    fun _ ↦ TopologyByExample.countablyCompactSpace_of_countablyCompactSpace_pi_nat
-- countable-power-density-at-most-c: A countable power has density at most continuum iff the space does
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Cardinals.density (ℕ → X) ≤ Cardinal.continuum) ↔ (TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) :=
    TopologyByExample.SmallDensity.countablePower
-- countable-power-discrete-ultrametrizable: Countable powers of discrete spaces are ultrametrizable
example (X : Type u) [TopologicalSpace X] :
    ((DiscreteTopology X) → (TopologyByExample.UltrametrizableSpace (ℕ → X))) :=
    fun h ↦ let _ := h; TopologyByExample.ultrametrizable_nat_power
-- countable-power-emb-cds-reflects: Countable powers reflect real-line embeddability and countable dispersion sets
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.EmbeddableInRealLine (ℕ → X)) → (TopologyByExample.EmbeddableInRealLine X)) ∧ ((TopologyByExample.HasCountableDispersionSet (ℕ → X)) → (TopologyByExample.HasCountableDispersionSet X)) :=
    ⟨fun h ↦ by let := h; exact TopologyByExample.PolishSpaces.piNat_embeddableInRealLine_of_piNat, fun h ↦ by let := h; exact TopologyByExample.PolishSpaces.piNat_hasCountableDispersionSet_of_piNat⟩
-- countable-power-extremally-disconnected: A countable power is extremally disconnected iff its factor is hyperconnected
example (X : Type u) [TopologicalSpace X] :
    ((ExtremallyDisconnected (ℕ → X)) → (PreirreducibleSpace X)) ∧ ((PreirreducibleSpace X) → (ExtremallyDisconnected (ℕ → X))) :=
    ⟨TopologyByExample.extremallyDisconnected_countablePower_iff.mp, TopologyByExample.extremallyDisconnected_countablePower_iff.mpr⟩
-- countable-power-f-space: A countable power is an F-space iff its factor is strongly connected
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.FSpace (ℕ → X)) → (TopologyByExample.StronglyConnectedSpace X)) :=
    TopologyByExample.stronglyConnected_of_fSpace_countablePower
-- countable-power-first-countable: A countable power is first countable iff the space is
example (X : Type u) [TopologicalSpace X] :
    (FirstCountableTopology (ℕ → X)) ↔ (FirstCountableTopology X) :=
    TopologyByExample.firstCountableTopology_pi_nat_iff
-- countable-power-frechet-urysohn-reflection: The Fréchet–Urysohn property reflected by countable powers
example (X : Type u) [TopologicalSpace X] :
    ((FrechetUrysohnSpace (ℕ → X)) → (FrechetUrysohnSpace X)) :=
    fun _ ↦ TopologyByExample.Factors.Power.frechet
-- countable-power-functionally-hausdorff: A countable power is functionally Hausdorff iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FunctionallyHausdorffSpace (ℕ → X)) ↔ (TopologyByExample.FunctionallyHausdorffSpace X) :=
    TopologyByExample.functionallyHausdorffSpace_pi_nat_iff
-- countable-power-hereditarily-lindelof-reflection: The hereditary Lindelöf property reflected by countable powers
example (X : Type u) [TopologicalSpace X] :
    ((HereditarilyLindelofSpace (ℕ → X)) → (HereditarilyLindelofSpace X)) :=
    fun _ ↦ TopologyByExample.Factors.Power.hereditaryLindelof
-- countable-power-indiscrete: When a countable power is a P-space or Noetherian
example (X : Type u) [TopologicalSpace X] :
    ((IndiscreteTopology X) → (IndiscreteTopology (ℕ → X))) ∧ ((TopologyByExample.PSpace (ℕ → X)) → (IndiscreteTopology X)) ∧ ((TopologicalSpace.NoetherianSpace (ℕ → X)) → (IndiscreteTopology X)) :=
    ⟨TopologyByExample.indiscrete_countablePower, TopologyByExample.indiscrete_of_pSpace_countablePower, TopologyByExample.indiscrete_of_noetherian_countablePower⟩
-- countable-power-kc-space: A countable power is KC iff the space has KC square
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.KCSpace (ℕ → X)) → (TopologyByExample.KCSquare X)) ∧ ((TopologyByExample.KCSquare X) → (TopologyByExample.KCSpace (ℕ → X))) :=
    ⟨TopologyByExample.CorePowerTransfers.kcSpace_pi_nat_iff_kcSquare.1, TopologyByExample.CorePowerTransfers.kcSpace_pi_nat_iff_kcSquare.2⟩
-- countable-power-lindelof: If a countable power is Lindelöf, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((LindelofSpace (ℕ → X)) → (LindelofSpace X)) :=
    fun _ ↦ TopologyByExample.lindelofSpace_of_lindelofSpace_pi_nat
-- countable-power-locally-simply-connected: Locally simply connected countable powers of simply connected spaces
example (X : Type u) [TopologicalSpace X] :
    ((SimplyConnectedSpace X) → (TopologyByExample.LocalHomotopy.LocalSimple (X)) → (TopologyByExample.LocalHomotopy.LocalSimple ((ℕ → X)))) :=
    fun h g ↦ @TopologyByExample.LocalHomotopy.localSimple_power X _ h g
-- countable-power-menger-implies-compact: A space with Menger countable power is compact
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.CoverGames.Wins .point .fin .sequence (ℕ → X)) → (CompactSpace X)) :=
    TopologyByExample.CoverGames.compact_of_power
-- countable-power-not-cds-of-not-td: Countable powers of non-totally-disconnected spaces lack countable dispersion sets
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasCountableDispersionSet (ℕ → X)) → (TotallyDisconnectedSpace X)) ∧ ((TopologyByExample.EmbeddableInRealLine (ℕ → X)) → (TotallyDisconnectedSpace X)) :=
    ⟨fun h ↦ Classical.byContradiction fun hntd ↦ TopologyByExample.PolishSpaces.piNat_not_hasCountableDispersionSet_of_not_totallyDisconnected hntd h, fun h ↦ Classical.byContradiction fun hntd ↦ TopologyByExample.PolishSpaces.piNat_not_embeddableInRealLine_of_not_totallyDisconnected hntd h⟩
-- countable-power-paracompact: If a countable power is paracompact, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((ParacompactSpace (ℕ → X)) → (ParacompactSpace X)) :=
    fun h ↦ @TopologyByExample.CorePowerTransfers.paracompactSpace_of_pi_nat X _ h
-- countable-power-r0: A countable power is R₀ iff the space is
example (X : Type u) [TopologicalSpace X] :
    (R0Space (ℕ → X)) ↔ (R0Space X) :=
    TopologyByExample.r0Space_pi_nat_iff
-- countable-power-scattered: A countable power is scattered iff the space has at most one point
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.ScatteredSpace (ℕ → X)) → (Subsingleton X)) ∧ ((Subsingleton X) → (TopologyByExample.ScatteredSpace (ℕ → X))) :=
    ⟨TopologyByExample.scatteredSpace_pi_nat_iff.1, TopologyByExample.scatteredSpace_pi_nat_iff.2⟩
-- countable-power-scott: The Scott topology on a countable power
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.ScottTopologySpace (ℕ → X)) → (TopologyByExample.ScottTopologySpace X)) ∧ ((TopologyByExample.ScottTopologySpace (ℕ → X)) → (TopologyByExample.UltraconnectedSpace X)) ∧ ((TopologyByExample.ScottTopologySpace X) → (FirstCountableTopology X) → (TopologyByExample.CSpace X) → (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.ScottTopologySpace (ℕ → X))) :=
    ⟨TopologyByExample.scott_of_countablePower, TopologyByExample.ultraconnected_of_scott_countablePower, TopologyByExample.scott_countablePower_of_firstCountable_cSpace⟩
-- countable-power-second-category: If a countable power is of second category, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((¬ IsMeagre (Set.univ : Set (ℕ → X))) → (¬ IsMeagre (Set.univ : Set X))) :=
    TopologyByExample.not_isMeagre_univ_of_pi_nat
-- countable-power-second-countable: A countable power is second countable iff the space is
example (X : Type u) [TopologicalSpace X] :
    (SecondCountableTopology (ℕ → X)) ↔ (SecondCountableTopology X) :=
    TopologyByExample.secondCountableTopology_pi_nat_iff
-- countable-power-separable: A countable power is separable iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace (ℕ → X)) ↔ (TopologicalSpace.SeparableSpace X) :=
    TopologyByExample.separableSpace_pi_nat_iff
-- countable-power-sequential-reflection: Sequentiality reflected by countable powers
example (X : Type u) [TopologicalSpace X] :
    ((SequentialSpace (ℕ → X)) → (SequentialSpace X)) :=
    fun _ ↦ TopologyByExample.Factors.Power.sequential
-- countable-power-sequential: If a countable power is sequential, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((SequentialSpace (ℕ → X)) → (SequentialSpace X)) :=
    fun h ↦ @TopologyByExample.CorePowerTransfers.sequentialSpace_of_pi_nat X _ h
-- countable-power-sigma-locally-finite-base-reflection: σ-locally finite bases reflected by countable powers
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.SigmaLocallyFiniteBase (ℕ → X)) → (TopologyByExample.SigmaLocallyFiniteBase X)) :=
    fun _ ↦ TopologyByExample.Factors.Power.sigmaBasis
-- countable-power-square-and-power: A countable power is homeomorphic to its square and to its own countable power
noncomputable example := @TopologyByExample.RationalsPower.nonempty_homeomorph_prod_and_pi
assert_standard_axioms TopologyByExample.RationalsPower.nonempty_homeomorph_prod_and_pi
-- countable-power-strongly-connected: A countable power is strongly connected iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.StronglyConnectedSpace (ℕ → X)) ↔ (TopologyByExample.StronglyConnectedSpace X) :=
    TopologyByExample.stronglyConnectedSpace_pi_nat_iff
-- countable-power-t2: A countable power is Hausdorff iff the space is
example (X : Type u) [TopologicalSpace X] :
    (T2Space (ℕ → X)) ↔ (T2Space X) :=
    TopologyByExample.t2Space_pi_nat_iff
-- countable-power-unique-sequential-limits: A countable power has unique sequential limits iff the space does
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UniqueSequentialLimitsSpace (ℕ → X)) ↔ (TopologyByExample.UniqueSequentialLimitsSpace X) :=
    TopologyByExample.uniqueSequentialLimitsSpace_pi_nat_iff
-- countable-power-urysohn: A countable power is Urysohn iff the space is
example (X : Type u) [TopologicalSpace X] :
    (T25Space (ℕ → X)) ↔ (T25Space X) :=
    TopologyByExample.t25Space_pi_nat_iff
-- countable-power-well-filtered: A countable power is well-filtered iff its base is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.WellFilteredSpace (ℕ → X)) ↔ (TopologyByExample.WellFilteredSpace X) :=
    TopologyByExample.wellFilteredSpace_countablePower_iff
-- countable-sets-closed-countably-compact-implies-finite: Countable compactness and closed countable sets force finiteness
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [CountablyCompactSpace X] :
    Finite X :=
    TopologyByExample.CountableSetsClosed.finite_space
-- countable-sets-closed-finitely-generated-homology-implies-countable-tightness: A space that has all countable subsets closed and has finitely generated total homology has countable tightness
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [TopologyByExample.FinitelyGeneratedHomologySpace X] :
    TopologyByExample.CountablyTightSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T594 _ _ inferInstance hn inferInstance)
-- countable-sets-closed-hereditarily-separable-implies-lindelof: A space that has all countable subsets closed and is hereditarily separable is Lindelöf
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [TopologyByExample.HereditarilySeparableSpace X] :
    LindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T716 _ _ inferInstance inferInstance hn)
-- countable-sets-closed-hereditarily-separable-implies-scattered: A space that has all countable subsets closed and is hereditarily separable is scattered
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologyByExample.ScatteredSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T301 _ _ inferInstance inferInstance hn)
-- countable-sets-closed-locally-path-connected-implies-locally-embedded-arc-connected: A space that has all countable subsets closed and is locally path connected is locally connected by embedded arcs
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [LocallyPathConnectedSpace X] :
    TopologyByExample.LocallyArcConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T583 _ _ inferInstance hn inferInstance)
-- countable-sets-closed-proximal-implies-well-based: A space that has all countable subsets closed and is proximal is well-based
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [TopologyByExample.ProximalSpace X] :
    TopologyByExample.RadialMore.WellBased X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T831 _ _ inferInstance inferInstance hn)
-- countable-sets-closed-sequentially-compact-implies-markov-menger: A space that has all countable subsets closed and is sequentially compact is Markov Menger
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [SeqCompactSpace X] :
    TopologyByExample.CoverGames.Wins .point .fin .current X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T488 _ _ inferInstance hn inferInstance)
-- countable-sets-closed-simply-connected-implies-h-space: A space that has all countable subsets closed and is simply connected admits an H-space structure
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [SimplyConnectedSpace X] :
    TopologyByExample.AdmitsHSpaceStructure X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T549 _ _ inferInstance hn inferInstance)
-- countable-sets-closed-weakly-contractible-implies-2-markov-menger: A space that has all countable subsets closed and is weakly contractible is 2-Markov Menger
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.CoverGames.Wins .point .fin .two X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T455 _ _ hn inferInstance h2)
-- countable-sets-closed-weakly-contractible-implies-finitely-many-open-sets: A space that has all countable subsets closed and is weakly contractible has finitely many open sets
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    Finite (TopologicalSpace.Opens X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T833 _ _ inferInstance hn h2)
-- countable-sets-closed-weakly-contractible-implies-limit-point-compact: A space that has all countable subsets closed and is weakly contractible is limit point compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T575 _ _ inferInstance hn h2)
-- countable-sets-closed-weakly-contractible-implies-sober: A space that has all countable subsets closed and is weakly contractible is sober
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.SoberSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T553 _ _ inferInstance hn h2)
-- countable-sets-closed-weakly-contractible-implies-well-based: A space that has all countable subsets closed and is weakly contractible is well-based
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.RadialMore.WellBased X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T832 _ _ inferInstance h2 hn)
-- countable-spread-locally-countable-implies-hereditarily-separable: Locally countable spaces of countable spread are hereditarily separable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSpread X] [TopologyByExample.LocallyCountableSpace X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.SatG.countableSpread_locallyCountable_hereditarilySeparable
-- countable-t1-implies-gdelta-diagonal: Countable T₁ spaces have a $G_\delta$-diagonal
example (X : Type u) [TopologicalSpace X] [Countable X] [T1Space X] :
    IsGδ (Set.diagonal X) :=
    TopologyByExample.gdeltaDiagonal_of_countable
-- countable-t1-implies-metacompact: Countable T₁ spaces are metacompact
example (X : Type u) [TopologicalSpace X] [Countable X] [T1Space X] :
    TopologyByExample.MetacompactSpace X :=
    TopologyByExample.metacompactSpace_of_countable_of_t1Space
-- countable-t1-second-category-implies-isolated-point: A countable T₁ space of second category has an isolated point
example (X : Type u) [TopologicalSpace X] [Countable X] [T1Space X] (h3 : ¬ IsMeagre (Set.univ : Set X)) :
    TopologyByExample.HasIsolatedPoint X :=
    TopologyByExample.hasIsolatedPoint_of_countable_of_not_isMeagre_univ h3
-- countable-tightness-t1-p-space-implies-discrete: Countably tight T₁ P-spaces are discrete
example (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.PSpace X] [TopologyByExample.CountablyTightSpace X] :
    DiscreteTopology X :=
    TopologyByExample.PSpace.discrete_of_countablyTight
-- countable-uniquely-homogeneous-implies-countable-homeo: Countable uniquely homogeneous spaces have countable homeomorphism groups
example (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.UniquelyHomogeneousSpace X] :
    TopologyByExample.CountableHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.countable_uniquelyHomogeneous_countableHomeo
-- countably-compact-dieudonne-complete-implies-compact: Countably compact Dieudonné complete spaces are compact
example (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.DieudonneCompleteSpace X] :
    CompactSpace X :=
    TopologyByExample.SatV2.compactSpace_of_countablyCompact_dieudonneComplete
-- countably-compact-dieudonne-complete-implies-k-menger: A space that is countably compact and Dieudonné complete is k-Menger
example (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.DieudonneCompleteSpace X] :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T336 _ _ inferInstance inferInstance hn)
-- countably-compact-implies-countably-paracompact: Countably compact spaces are countably paracompact
example (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
    inferInstance
-- countably-compact-omega-menger-implies-k-menger: A space that is countably compact and ω-Menger is k-Menger
example (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .fin .sequence X) :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T706 _ _ inferInstance hn h2)
-- countably-compact-part-lindelof-remainder-implies-countable-extent: A countably compact part with Lindelöf remainder gives countable extent
noncomputable example := @TopologyByExample.countableExtent_of_countablyCompact_of_lindelof_compl
assert_standard_axioms TopologyByExample.countableExtent_of_countablyCompact_of_lindelof_compl
-- countably-compact-perfectly-normal-implies-first-countable: Countably compact perfectly normal spaces are first countable
example (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
-- countably-compact-radial-implies-sequentially-compact: Countably compact, Radial implies Sequentially compact
example (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.RadialSpace X] :
    SeqCompactSpace X :=
    TopologyByExample.seqCompactSpace_of_countablyCompactSpace_of_radialSpace
-- countably-compact-regular-gdelta-points-implies-first-countable: Countably compact regular spaces with $G_\delta$ points are first countable
example (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [RegularSpace X] (h3 : ∀ x : X, IsGδ ({x} : Set X)) :
    FirstCountableTopology X :=
    TopologyByExample.firstCountable_of_countablyCompact_of_gdeltaPoints h3
-- countably-compact-set-plus-isolated-points-countably-paracompact: A countably compact set together with isolated points gives a countably paracompact space
noncomputable example := @TopologyByExample.countablyParacompactSpace_of_isCountablyCompact
assert_standard_axioms TopologyByExample.countablyParacompactSpace_of_isCountablyCompact
-- countably-compact-sigma-locally-finite-base-implies-second-countable: Countably compact spaces with a σ-locally finite base are second countable
example (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    SecondCountableTopology X :=
    TopologyByExample.secondCountableTopology_of_sigmaLocallyFiniteBase_of_countablyCompactSpace
-- countably-infinite-implies-infinite: Countably infinite spaces are infinite
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph0) :
    ¬(Finite X) :=
    TopologyByExample.not_finite_of_cardinalityAleph0 h1
-- countably-infinite-locally-hausdorff-implies-not-weakly-contractible: A space that is countably infinite and locally Hausdorff is not weakly contractible
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph0) [TopologyByExample.LocallyHausdorffSpace X] :
    ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T264 _ _ h1 inferInstance hn)
-- countably-metacompact-countable-closed-cover: Countable closed covers by countably metacompact subspaces
noncomputable example := @TopologyByExample.countablyMetacompactSpace_of_countable_closed_cover
assert_standard_axioms TopologyByExample.countablyMetacompactSpace_of_countable_closed_cover
-- countably-metacompact-open-envelopes-converse: Countable metacompactness from open envelopes
noncomputable example := @TopologyByExample.countablyMetacompactSpace_of_open_envelopes
assert_standard_axioms TopologyByExample.countablyMetacompactSpace_of_open_envelopes
-- countably-paracompact-decreasing-closed-sets: Decreasing closed sets with empty intersection in a countably paracompact space
noncomputable example := @TopologyByExample.CountablyParacompactSpace.exists_open_iInter_closure_eq_empty
assert_standard_axioms TopologyByExample.CountablyParacompactSpace.exists_open_iInter_closure_eq_empty
-- countably-paracompact-locally-finite-cover: A space covered by countably compact sets inside a locally finite family of open sets is countably paracompact
noncomputable example := @TopologyByExample.countablyParacompactSpace_of_locallyFinite
assert_standard_axioms TopologyByExample.countablyParacompactSpace_of_locallyFinite
-- covering-dimension-bounds-limits: Covering dimension bounds the number of limits of a sequence
noncomputable example := @TopologyByExample.limits_of_dimension
assert_standard_axioms TopologyByExample.limits_of_dimension
-- cut-point-space-implies-not-artinian: No cut-point space is Artinian
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CutPointSpace X] :
    ¬(TopologyByExample.ArtinianSpace X) :=
    TopologyByExample.CutPointSpace.not_artinian
-- cut-point-space-implies-not-compact: Cut-point spaces are noncompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CutPointSpace X] :
    ¬(CompactSpace X) :=
    TopologyByExample.ForbiddenTriples.not_compact_of_cutPointSpace
-- cw-abelian-aspherical-implies-torsion-free-homology: Torsion-free homology of compact connected aspherical CW-complexes with abelian fundamental group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [PreconnectedSpace X] [TopologyByExample.AsphericalSpace X] [TopologyByExample.AbelianFundamentalGroupSpace X] :
    TopologyByExample.TorsionFreeHomologySpace X :=
    TopologyByExample.CWComplexes.cw_abelian_aspherical_torsionFreeHomology
-- cw-compact-connected-dim1-abelian-implies-h-space: Finite connected graphs with abelian fundamental group admit H-space structures
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [PreconnectedSpace X] [TopologyByExample.DimAtMostOneSpace X] [TopologyByExample.AbelianFundamentalGroupSpace X] (h6 : ¬(Subsingleton X)) :
    TopologyByExample.AdmitsHSpaceStructure X :=
    TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_abelian_hSpace h6
-- cw-compact-connected-dim1-homogeneous-implies-not-simply-connected: Non-subsingleton homogeneous compact connected one-dimensional CW-complexes are not simply connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [CompactSpace X] [TopologyByExample.DimAtMostOneSpace X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(Subsingleton X)) :
    ¬(SimplyConnectedSpace X) :=
    TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_homogeneous_not_subsingleton_not_simplyConnected h6
-- cw-compact-connected-dim1-implies-aspherical: Compact connected one-dimensional CW-complexes are aspherical
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [CompactSpace X] [TopologyByExample.DimAtMostOneSpace X] :
    TopologyByExample.AsphericalSpace X :=
    TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_aspherical
-- cw-compact-connected-dim1-not-contractible-implies-not-fpp: Non-contractible compact connected one-dimensional CW-complexes lack the fixed-point property
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [CompactSpace X] [TopologyByExample.DimAtMostOneSpace X] (h5 : ¬(ContractibleSpace X)) (h6 : ¬(Subsingleton X)) :
    ¬(TopologyByExample.FixedPointProperty X) :=
    TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_not_contractible_not_fixedPointProperty h5 h6
-- cw-compact-connected-dim1-trivial-h1-implies-contractible: Compact connected one-dimensional CW-complexes with trivial first homology are contractible
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [CompactSpace X] [TopologyByExample.DimAtMostOneSpace X] [TopologyByExample.TrivialFirstHomologySpace X] (h6 : ¬(Subsingleton X)) :
    ContractibleSpace X :=
    TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_trivialH1_contractible h6
-- cw-complex-compact-connected-torsion-free-homology-fixed-point-property-implies-trivial-fi-61: CW-complex, Compact, Connected, Torsion-free homology, Fixed-point property implies Trivial first homology
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [PreconnectedSpace X] [TopologyByExample.TorsionFreeHomologySpace X] [TopologyByExample.FixedPointProperty X] :
    TopologyByExample.TrivialFirstHomologySpace X :=
    TopologyByExample.CWFirstHomology.trivial_firstHomology
-- cw-complex-compact-implies-locally-compact: Compact CW-complexes are locally compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.CWComplexes.cw_compact_locallyCompact
-- cw-complex-compact-implies-separable: Compact CW-complexes are separable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CWComplexes.cw_compact_separable
-- cw-complex-connected-finite-dimensional-not-subsingleton-implies-not-rigid: Non-subsingleton connected finite-dimensional CW-complexes are not rigid
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [TopologyByExample.FiniteDimensionalSpace X] (h4 : ¬(Subsingleton X)) :
    ¬(TopologyByExample.RigidSpace X) :=
    TopologyByExample.CWComplexes.cw_connected_finiteDimensional_not_subsingleton_not_rigid h4
-- cw-complex-connected-locally-compact-implies-separable: Connected locally compact CW-complexes are separable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [LocallyCompactSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CWComplexes.cw_connected_locallyCompact_separable
-- cw-complex-finite-dimensional-homogeneous-implies-strongly-locally-homogeneous: Finite-dimensional homogeneous CW-complexes are strongly locally homogeneous
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [TopologyByExample.FiniteDimensionalSpace X] [TopologyByExample.HomogeneousSpace X] :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
    TopologyByExample.CWComplexes.cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous
-- cw-complex-implies-locally-connected: CW-complexes are locally connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    LocallyConnectedSpace X :=
    TopologyByExample.CWComplexes.cw_locallyConnected
-- cw-complex-implies-perfectly-normal: CW-complexes are perfectly normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.CWComplexes.cw_perfectlyNormal
-- cw-complex-implies-t2: CW-complexes are Hausdorff
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    T2Space X :=
    TopologyByExample.CWComplexes.cw_t2
-- cw-complex-locally-compact-implies-compact-open-homeo-group: Locally compact CW-complexes have a compact-open topological homeomorphism group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [LocallyCompactSpace X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.CWComplexes.cw_locallyCompact_compactOpenHomeoGroup
-- cw-complex-omega-rothberger-implies-countable-dense-homogeneous: A space that is a CW-complex and ω-Rothberger is countable dense homogeneous
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T246 _ _ hn inferInstance h2)
-- cw-complex-omega-rothberger-implies-frechet-urysohn: A space that is a CW-complex and ω-Rothberger is Fréchet–Urysohn
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    FrechetUrysohnSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T569 _ _ inferInstance hn h2)
-- cw-complex-omega-rothberger-implies-homogeneous: A space that is a CW-complex and ω-Rothberger is homogeneous
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.HomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T441 _ _ inferInstance hn h2)
-- cw-complex-strategically-menger-implies-not-cardinality-2-to-c: A space that is a CW-complex and strategically Menger does not have cardinality equal to $2^{\mathfrak c}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .fin .history X) :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T454 _ _ hn inferInstance h2)
-- cw-complex-ultraparacompact-implies-developable: A space that is a CW-complex and ultraparacompact is developable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.Develop.Developable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T733 _ _ inferInstance hn inferInstance)
-- cw-connected-abelian-pi1-fg-homology-not-subsingleton-implies-fg-pi1: Connected CW-complexes with abelian fundamental group and finitely generated homology have finitely generated fundamental group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [TopologyByExample.AbelianFundamentalGroupSpace X] [TopologyByExample.FinitelyGeneratedHomologySpace X] (h5 : ¬(Subsingleton X)) :
    TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.cw_connected_abPi1_fgH_not_subsingleton_fgPi1 h5
-- cw-connected-abelian-pi1-trivial-h1-not-subsingleton-implies-simply-connected: Connected CW-complexes with abelian fundamental group and trivial first homology are simply connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [TopologyByExample.AbelianFundamentalGroupSpace X] [TopologyByExample.TrivialFirstHomologySpace X] (h5 : ¬(Subsingleton X)) :
    SimplyConnectedSpace X :=
    TopologyByExample.CWComplexes.cw_connected_abelianFundamentalGroup_trivialFirstHomology_not_subsingleton_simplyConnected h5
-- dendrite-finite-boundary-neighborhoods: Finite-boundary neighbourhoods in dendrites
noncomputable example := @TopologyByExample.DendriteTheory.exists_finite_boundary_neighborhood
assert_standard_axioms TopologyByExample.DendriteTheory.exists_finite_boundary_neighborhood
-- dendrite-subcontinua: Subcontinua of dendrites
noncomputable example := @TopologyByExample.DendriteSpace.subcontinuum
assert_standard_axioms TopologyByExample.DendriteSpace.subcontinuum
-- dendrites-plane-embedding: Every dendrite embeds in the plane
noncomputable example := @TopologyByExample.DendriteSpace.exists_plane_embedding
assert_standard_axioms TopologyByExample.DendriteSpace.exists_plane_embedding
-- dense-lindelof-subspace-implies-weakly-lindelof: A space with a dense Lindelöf subspace is weakly Lindelöf
noncomputable example := @TopologyByExample.WeaklyLindelofSpace.of_dense
assert_standard_axioms TopologyByExample.WeaklyLindelofSpace.of_dense
-- dense-open-refinement-not-semiregular: A boundary-point obstruction to semiregularity of a dense-open refinement
noncomputable example := @TopologyByExample.not_semiregularSpace_open_refinement
assert_standard_axioms TopologyByExample.not_semiregularSpace_open_refinement
-- dense-subspace-of-meagre-set: Dense subspaces contained in meagre sets
noncomputable example := @TopologyByExample.BernsteinMeagreReservoir.meagre_univ_of_dense_subset
assert_standard_axioms TopologyByExample.BernsteinMeagreReservoir.meagre_univ_of_dense_subset
-- developable-implies-first-countable: Developable spaces are first countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Developable X] :
    FirstCountableTopology X :=
    TopologyByExample.Develop.first
-- developable-implies-gdelta-space: Every developable space is a $G_\delta$ space
example (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Developable X] :
    TopologyByExample.GDeltaSpace X :=
    TopologyByExample.Develop.gDelta
-- diagonal-pseudo-intersection: A countable directed almost decreasing family of infinite subsets of ℕ has an infinite pseudo-intersection
noncomputable example := @TopologyByExample.exists_infinite_forall_almostSubset
assert_standard_axioms TopologyByExample.exists_infinite_forall_almostSubset
-- diamond-implies-binary-souslin-tree: Diamond implies a normal binary Souslin tree exists
noncomputable example := @TopologyByExample.SetTheory.existsBinarySouslinTree_of_diamond
assert_standard_axioms TopologyByExample.SetTheory.existsBinarySouslinTree_of_diamond
-- dieudonne-complete-pseudocompact-implies-collectionwise-normal: A space that is Dieudonné complete and pseudocompact is collectionwise normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DieudonneCompleteSpace X] [TopologyByExample.PseudocompactSpace X] :
    TopologyByExample.CollectionwiseNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T868 _ _ hn inferInstance inferInstance)
-- dieudonne-complete-pseudocompact-implies-compact: A space that is Dieudonné complete and pseudocompact is compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DieudonneCompleteSpace X] [TopologyByExample.PseudocompactSpace X] :
    CompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f9_1 _ _ inferInstance inferInstance hn)
-- dieudonne-complete-pseudocompact-implies-k-lindelof: A space that is Dieudonné complete and pseudocompact is k-Lindelöf
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DieudonneCompleteSpace X] [TopologyByExample.PseudocompactSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .compact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T728 _ _ inferInstance hn inferInstance)
-- discrete-implies-extremally-disconnected: Discrete spaces are extremally disconnected
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    ExtremallyDisconnected X :=
    inferInstance
-- discrete-implies-metrizable: Discrete spaces are metrizable
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologicalSpace.MetrizableSpace X :=
    inferInstance
-- discrete-implies-slh: Discrete spaces are strongly locally homogeneous
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
    TopologyByExample.HomeoGroups.discrete_slh
-- discrete-implies-toronto: Every discrete space is Toronto
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.TorontoSpace X :=
    TopologyByExample.TorontoSpace.of_discrete
-- discrete-implies-ultrametrizable: Discrete spaces are ultrametrizable
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.UltrametrizableSpace X :=
    TopologyByExample.ultrametrizable_of_discrete
-- discrete-implies-zero-dimensional: Discrete spaces are zero-dimensional
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    ZeroDimensionalSpace X :=
    inferInstance
-- discrete-lindelof-implies-k-menger: A space that is discrete and Lindelöf is k-Menger
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [LindelofSpace X] :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T585 _ _ inferInstance hn inferInstance)
-- discrete-not-cardinality-less-than-c-implies-closed-discrete-continuum: Discrete spaces of size at least continuum contain a closed discrete set of size continuum
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] (h2 : ¬(Cardinal.mk X < Cardinal.continuum)) :
    ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.closedDiscreteContinuum_of_large_discrete h2
-- dispersion-free-implies-not-has-dispersion-point: Dispersion-free spaces have no dispersion point
example (X : Type u) [TopologicalSpace X] (h1 : ¬ TopologyByExample.HasDispersionPoint X) :
    ¬(TopologyByExample.HasDispersionPoint X) :=
    ‹¬ TopologyByExample.HasDispersionPoint X›
-- dispersion-point-at-least-three-implies-has-cut-point: A dispersion point cuts a space with at least three points
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : 3 ≤ Cardinal.mk X) :
    TopologyByExample.HasCutPoint X :=
    TopologyByExample.HasDispersionPoint.hasCutPoint h2
-- dispersion-point-implies-countable-dispersion-set: A dispersion point gives a countable dispersion set
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.HasCountableDispersionSet X :=
    inferInstance
-- dispersion-point-locally-connected-implies-locally-path-connected: Locally connected spaces with a dispersion point are locally path connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] [LocallyConnectedSpace X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.locallyPathConnectedSpace_of_hasDispersionPoint_locallyConnected
-- dispersion-point-locally-connected-implies-path-connected: Locally connected spaces with a dispersion point are path connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] [LocallyConnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    TopologyByExample.pathConnectedSpace_of_hasDispersionPoint_locallyConnected
-- dispersion-point-totally-path-disconnected: A T₁ space that is totally disconnected after removing one point is totally path disconnected
noncomputable example := @TopologyByExample.totallyPathDisconnectedSpace_of_isTotallyDisconnected_compl
assert_standard_axioms TopologyByExample.totallyPathDisconnectedSpace_of_isTotallyDisconnected_compl
-- door-compact-finite-nonisolated: Compact subsets of a door space meet only finitely many nonisolated points
noncomputable example := @TopologyByExample.DoorSpace.finite_nonisolated
assert_standard_axioms TopologyByExample.DoorSpace.finite_nonisolated
-- door-compact-intersection: Intersections of compact subsets of a door space
noncomputable example := @TopologyByExample.DoorSpace.compact_inter
assert_standard_axioms TopologyByExample.DoorSpace.compact_inter
-- door-implies-aspherical: Door spaces are aspherical
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DoorSpace X] :
    TopologyByExample.AsphericalSpace X :=
    TopologyByExample.DoorSpace.aspherical
-- door-implies-finite-fundamental-group: Door spaces have finite fundamental groups
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DoorSpace X] :
    TopologyByExample.FiniteFundamentalGroupSpace X :=
    TopologyByExample.DoorSpace.finiteFundamentalGroup
-- door-not-anticompact-implies-almost-discrete: Door spaces that fail anticompactness are almost discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DoorSpace X] (h2 : ¬(TopologyByExample.AnticompactSpace X)) :
    TopologyByExample.AlmostDiscreteSpace X :=
    TopologyByExample.DoorSpace.almostDiscrete_of_not_anticompact h2
-- door-transpositions: Transposing points in a door space
noncomputable example := @TopologyByExample.DoorSpace.swap
assert_standard_axioms TopologyByExample.DoorSpace.swap
-- door-ultraconnected-not-subsingleton-implies-almost-discrete: Ultraconnected door spaces with at least two points are almost discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DoorSpace X] [TopologyByExample.UltraconnectedSpace X] (h3 : ¬(Subsingleton X)) :
    TopologyByExample.AlmostDiscreteSpace X :=
    TopologyByExample.DoorSpace.almostDiscrete_of_ultraconnected h3
-- dyadic-implies-ccc: Dyadic spaces satisfy the countable chain condition
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.CompactHausdorff.dyadic_ccc
-- dyadic-lc-implies-locally-arc-connected: A space that is dyadic and $LC$ is locally arc connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] (h2 : LocallyContractibleSpace (X)) :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T637 _ _ inferInstance h2 hn)
-- dyadic-ultraparacompact-implies-totally-separated: A space that is dyadic and ultraparacompact is totally separated
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TotallySeparatedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T322 _ _ inferInstance hn inferInstance)
-- eberlein-compact-weakly-contractible-implies-arc-connected: A space that is Eberlein compact and weakly contractible is arc connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EberleinCompactSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.InjectivelyPathConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T155 _ _ hn inferInstance h2)
-- embeddable-in-euclidean-space-implies-finite-dimensional: Subspaces of Euclidean spaces have finite covering dimension
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EuclideanEmbeddable X] :
    TopologyByExample.FiniteDimensionalSpace X :=
    TopologyByExample.EuclideanEmbeddable.finite_dimensional
-- embeddable-in-euclidean-space-implies-metrizable: Spaces embeddable in Euclidean space are metrizable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EuclideanEmbeddable X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.EuclideanEmbeddable.metrizable
-- embeddable-in-euclidean-space-ultraparacompact-implies-linearly-orderable: A space that is embeddable in Euclidean space and ultraparacompact is linearly orderable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EuclideanEmbeddable X] [TopologyByExample.UltraparacompactSpace X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T497 _ _ inferInstance hn inferInstance)
-- embeddable-in-real-line-implies-go-space: Subspaces of the real line are GO-spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    TopologyByExample.GeneralizedOrderedSpace X :=
    TopologyByExample.GeneralizedOrderedSpace.of_real_embedding
-- embeddable-in-real-line-implies-metrizable: Subspaces of the real line are metrizable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.embeddableInRealLine_metrizable
-- embeddable-in-real-line-not-punctiform-implies-not-rigid: Non-punctiform spaces embeddable in the real line are not rigid
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] (h2 : ¬(TopologyByExample.PunctiformSpace X)) :
    ¬(TopologyByExample.RigidSpace X) :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_not_punctiform_not_rigid h2
-- embeddable-in-real-line-nowhere-locally-compact-implies-strongly-zero-dimensional: A space that is embeddable in the real line and nowhere locally compact is strongly zero-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.NowhereLocallyCompactSpace X] :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T129 _ _ inferInstance inferInstance hn)
-- embeddable-in-real-line-nowhere-locally-compact-implies-zero-dimensional: Nowhere locally compact subspaces of the real line are zero-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.NowhereLocallyCompactSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_nowhereLocallyCompact_zeroDimensional
-- embeddable-in-real-line-tpd-implies-zero-dim: Totally path-disconnected subspaces of the real line are zero-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_totallyPathDisconnected_zeroDimensional
-- embedded-arc-connected-has-isolated-point-implies-omega-menger: A space that is connected by embedded arcs and has an isolated point is ω-Menger
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] [TopologyByExample.HasIsolatedPoint X] :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T093 _ _ inferInstance inferInstance hn)
-- embedded-arc-connected-implies-arc-connected: Spaces connected by embedded arcs are arc connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] :
    TopologyByExample.InjectivelyPathConnectedSpace X :=
    TopologyByExample.EmbeddedArcs.arc
-- embedded-arc-connected-ultraparacompact-implies-cozero-complemented: A space that is connected by embedded arcs and ultraparacompact is cozero complemented
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.CozeroComplementedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T516 _ _ hn inferInstance inferInstance)
-- embedded-arc-connected-ultraparacompact-implies-k1-space: A space that is connected by embedded arcs and ultraparacompact is a $k_1$-space
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] [TopologyByExample.UltraparacompactSpace X] :
    CompactlyCoherentSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T533 _ _ inferInstance hn inferInstance)
-- embeds-in-w-group-symmetrizable-implies-well-based: A space that embeds in a topological $W$-group and is symmetrizable is well-based
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbedsInWGroup X] [TopologyByExample.Develop.Symmetrizable X] :
    TopologyByExample.RadialMore.WellBased X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T551 _ _ inferInstance inferInstance hn)
-- empty-implies-locally-one-euclidean: The empty space is locally modelled on $\mathbb R$
example (X : Type u) [TopologicalSpace X] [IsEmpty X] :
    TopologyByExample.LocalModels.Charts X ℝ :=
    TopologyByExample.LocalModels.charts_empty
-- empty-implies-subsingleton: Empty spaces have at most one point
example (X : Type u) [TopologicalSpace X] [IsEmpty X] :
    Subsingleton X :=
    inferInstance
-- euclidean-strong-local-homogeneity: Strong local homogeneity of Euclidean space
noncomputable example := @TopologyByExample.LocalModels.euclidean_slh
assert_standard_axioms TopologyByExample.LocalModels.euclidean_slh
-- euler-characteristic-zero-hereditarily-connected-implies-omega-rothberger: A space that has vanishing Euler characteristic and is hereditarily connected is ω-Rothberger
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EulerCharacteristicZeroSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    TopologyByExample.CoverGames.Wins .omega .one .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T090 _ _ inferInstance inferInstance hn)
-- evaluation-points-noncompact: Evaluation points form a noncompact set
noncomputable example := @TopologyByExample.EvaluationGlue.ev_not_compact
assert_standard_axioms TopologyByExample.EvaluationGlue.ev_not_compact
-- existence-discrete-above-measurable: Discrete spaces of cardinality at least some measurable cardinal
noncomputable example := @TopologyByExample.BelowMeasurable.exists_discrete_iff
assert_standard_axioms TopologyByExample.BelowMeasurable.exists_discrete_iff
-- extremally-disconnected-implies-basically-disconnected: Extremally disconnected spaces are basically disconnected
example (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
    TopologyByExample.extremallyDisconnected_basicallyDisconnected
-- extremally-disconnected-sequentially-compact-implies-locally-connected: Extremally disconnected, Sequentially compact implies Locally connected
example (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] [SeqCompactSpace X] :
    LocallyConnectedSpace X :=
    TopologyByExample.locallyConnectedSpace_of_extremallyDisconnected_seqCompact
-- f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence: Completely regular Hausdorff F-spaces have no nontrivial convergent sequence
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FSpace X] [CompletelyRegularSpace X] [T2Space X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
    TopologyByExample.CompactHausdorff.fSpace_completelyRegular_t2_not_hasNontrivialConvergentSequence
-- f-space-cozero-complemented-implies-basically-disconnected: Cozero complemented F-spaces are basically disconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FSpace X] [TopologyByExample.CozeroComplementedSpace X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
    TopologyByExample.fSpace_cozeroComplemented_basicallyDisconnected
-- finite-arc-cover-puncture-components: Finite unions of arcs meet finitely many puncture components
noncomputable example := @TopologyByExample.DendriteTheory.HasFiniteArcCover.finite_componentTrace_image
assert_standard_axioms TopologyByExample.DendriteTheory.HasFiniteArcCover.finite_componentTrace_image
-- finite-cantor-bendixson-rank-implies-scattered: Spaces of finite Cantor-Bendixson rank are scattered
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteCantorBendixsonRankSpace X] :
    TopologyByExample.ScatteredSpace X :=
    TopologyByExample.scatteredSpace_of_finiteCantorBendixsonRankSpace
-- finite-cantor-bendixson-rank-k-omega-3-space-implies-ultranormal: A space that has finite Cantor-Bendixson rank and is a $k_{\omega,3}$-space is ultranormal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteCantorBendixsonRankSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T767 _ _ inferInstance h2 hn)
-- finite-cantor-bendixson-rank-sequentially-compact-implies-omega-lindelof: A space that has finite Cantor-Bendixson rank and is sequentially compact is ω-Lindelöf
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteCantorBendixsonRankSpace X] [SeqCompactSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T501 _ _ inferInstance hn inferInstance)
-- finite-generation-of-first-homology-from-fundamental-group: Finite generation of the first homology group from the fundamental group
noncomputable example := @TopologyByExample.moduleFinite_firstHomology_of_fg_pi1
assert_standard_axioms TopologyByExample.moduleFinite_firstHomology_of_fg_pi1
-- finite-implies-alexandrov: Finite spaces are Alexandrov
example (X : Type u) [TopologicalSpace X] [Finite X] :
    AlexandrovDiscrete X :=
    Finite.toAlexandrovDiscrete
-- finite-implies-finite-homeomorphism-group: Finite spaces have a finite homeomorphism group
example (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologyByExample.FiniteHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.finite_finiteHomeomorphismGroup
-- finite-implies-finitely-many-orbits: Finite spaces have finitely many homeomorphism orbits
example (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    TopologyByExample.HomeoGroups.finite_finitelyManyOrbits
-- finite-implies-locally-finite: Finite spaces are locally finite
example (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologyByExample.LocallyFiniteSpace X :=
    TopologyByExample.LocallyFiniteSpace.of_finite
-- finite-implies-not-has-nontrivial-convergent-sequence: Finite spaces have no nontrivial convergent sequence
example (X : Type u) [TopologicalSpace X] [Finite X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
    TopologyByExample.CompactHausdorff.finite_not_hasNontrivialConvergentSequence
-- finite-implies-second-countable: Finite spaces are second countable
example (X : Type u) [TopologicalSpace X] [Finite X] :
    SecondCountableTopology X :=
    inferInstance
-- finite-open-euclidean-embeddings: Euclidean embeddings from finite open covers
noncomputable example := @TopologyByExample.EuclideanEmbeddable.finite_open_cover
assert_standard_axioms TopologyByExample.EuclideanEmbeddable.finite_open_cover
-- finite-products-baire: Every product of finite spaces is a Baire space
noncomputable example := @TopologyByExample.baireSpace_pi_of_finite
assert_standard_axioms TopologyByExample.baireSpace_pi_of_finite
-- finite-products-coherent: Every product of finite spaces is coherent
noncomputable example := @TopologyByExample.coherentSpace_pi_of_finite
assert_standard_axioms TopologyByExample.coherentSpace_pi_of_finite
-- finite-support-extension-homology: The inclusion in a finite support extension is injective on homology under local contractibility conditions
noncomputable example := @TopologyByExample.FiniteSupportExtension.injective
assert_standard_axioms TopologyByExample.FiniteSupportExtension.injective
-- finite-support-extension-open-embedding: The original space is open in its finite support extension
noncomputable example := @TopologyByExample.FiniteSupportExtension.isOpenEmbedding_base
assert_standard_axioms TopologyByExample.FiniteSupportExtension.isOpenEmbedding_base
-- finite-support-extension-weakly-lindelof-discrete: The finite support extension of an uncountable discrete space is not weakly Lindelöf
example (X : Type u) [TopologicalSpace X] :
    ((DiscreteTopology X) → (TopologyByExample.WeaklyLindelofSpace (TopologyByExample.FiniteSupportExtension X)) → (Countable X)) :=
    fun hd hw ↦ by let := hd; by_contra hc; exact TopologyByExample.FiniteSupportExtension.not_weaklyLindelof hc hw
-- finite-support-kernel: A finite kernel for an uncountable family of finite sets
noncomputable example := @TopologyByExample.finiteSupportKernel
assert_standard_axioms TopologyByExample.finiteSupportKernel
-- finite-t0-homogeneous-implies-discrete: Finite T0 homogeneous spaces are discrete
example (X : Type u) [TopologicalSpace X] [Finite X] [T0Space X] [TopologyByExample.HomogeneousSpace X] :
    DiscreteTopology X :=
    TopologyByExample.HomeoGroups.finite_t0_homogeneous_discrete
-- finite-t0-implies-finite-cantor-bendixson-rank: Finite T₀ spaces have finite Cantor-Bendixson rank
example (X : Type u) [TopologicalSpace X] [Finite X] [T0Space X] :
    TopologyByExample.FiniteCantorBendixsonRankSpace X :=
    TopologyByExample.finiteCantorBendixsonRankSpace_of_finite_of_t0Space
-- finite-t0-implies-sober: Finite T₀ spaces are sober
example (X : Type u) [TopologicalSpace X] [Finite X] [T0Space X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.soberSpace_of_finite_of_t0Space
-- finite-torsion-free-pi1-implies-semilocally-simply-connected: Finite torsion-free fundamental groups give semilocal simple connectedness
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteFundamentalGroupSpace X] [TopologyByExample.TorsionFreeFundamentalGroupSpace X] :
    TopologyByExample.LocalHomotopy.SemiSimple (X) :=
    TopologyByExample.LocalHomotopy.semiSimple_of_finite_torsionFree
-- finite-zero-dimensional-cover: Finite covers by zero-dimensional subspaces
noncomputable example := @TopologyByExample.PolishSpaces.finiteDimensional_of_finite_zero_cover
assert_standard_axioms TopologyByExample.PolishSpaces.finiteDimensional_of_finite_zero_cover
-- finitely-many-open-sets-implies-countable-dimensional: Spaces with finitely many open sets are countable-dimensional
example (X : Type u) [TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) :
    TopologyByExample.CountableDimensionalSpace X :=
    TopologyByExample.FiniteOpens.countableDimensional h1
-- finitely-many-open-sets-implies-finitely-generated-fundamental-group: Spaces with finitely many open sets have finitely generated fundamental groups
example (X : Type u) [TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) :
    TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X :=
    TopologyByExample.FiniteOpens.fgFundamentalGroup h1
-- finitely-many-open-sets-implies-noetherian: Every space with finitely many open sets is Noetherian
example (X : Type u) [TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) :
    TopologicalSpace.NoetherianSpace X :=
    TopologyByExample.FiniteOpens.noetherian h1
-- first-countable-ccc-hausdorff-cardinality: First-countable ccc Hausdorff spaces have size at most the continuum
example (X : Type u) [TopologicalSpace X] [T2Space X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [FirstCountableTopology X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.HarvestedImplications.cardinal_le_continuum_of_ccc_firstCountable h2
-- first-countable-not-has-nontrivial-convergent-sequence-implies-alexandrov: Every first-countable space with no nontrivial convergent sequence is Alexandrov
example (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    AlexandrovDiscrete X :=
    TopologyByExample.firstCountable_not_hasNontrivialConvergentSequence_alexandrov h2
-- first-countable-unique-sequential-limits-implies-t2: First countable spaces with unique sequential limits are Hausdorff
example (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    T2Space X :=
    TopologyByExample.t2Space_of_firstCountableTopology_of_uniqueSequentialLimitsSpace
-- first-countable-weak-hausdorff-implies-semi-hausdorff: A space that is first countable and weak Hausdorff is semi-Hausdorff
example (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.WeakHausdorffSpace X] :
    TopologyByExample.SemiHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T258 _ _ inferInstance hn inferInstance)
-- first-countable-well-filtered-implies-quasi-sober: First countable, Well-filtered implies Quasi-sober
example (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.WellFilteredSpace X] :
    QuasiSober X :=
    TopologyByExample.OpenProblems.Solutions.TbeOp4890.quasiSober_of_firstCountable_of_wellFiltered
-- first-factor-embeds-in-product: A space embeds in its product with a space as a horizontal slice
noncomputable example := @isEmbedding_prodMkLeft
assert_standard_axioms isEmbedding_prodMkLeft
-- fixed-point-property-implies-hfpp: The fixed-point property implies the homeomorphism fixed-point property
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] :
    TopologyByExample.HomeomorphismFixedPointProperty X :=
    TopologyByExample.HomeoGroups.fixedPointProperty_hfpp
-- fixed-point-property-semilocally-contractible-implies-path-connected: A space that has the fixed-point property and is semilocally contractible is path connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] (h2 : TopologyByExample.LocalHomotopy.SemiContractible (X)) :
    TopologyByExample.PathPreconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T445 _ _ inferInstance hn h2)
-- fixed-point-property-topological-manifold-implies-compact: A space that has the fixed-point property and is a topological manifold is compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] (h2 : TopologyByExample.LocalModels.Manifold false X) :
    CompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T685 _ _ hn inferInstance h2)
-- fractional-bounded-metric: Fractional compression gives an equivalent bounded metric
noncomputable example := @TopologyByExample.BoundedMetrics.fractionMetric_spec
assert_standard_axioms TopologyByExample.BoundedMetrics.fractionMetric_spec
-- fully-normal-implies-fully-t4: Fully normal spaces are fully T₄
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.FullyT4Space X ∧ T1Space X) :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_fullyNormalSpace h1
-- fully-normal-implies-t1: Fully normal spaces are T₁
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.FullyT4Space X ∧ T1Space X) :
    T1Space X :=
    TopologyByExample.t1Space_of_fullyNormalSpace h1
-- fully-normal-ultraparacompact-implies-has-countable-dispersion-set: A space that is fully normal and ultraparacompact has a countable dispersion set
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.FullyT4Space X ∧ T1Space X) [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.HasCountableDispersionSet X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T732 _ _ h1 hn inferInstance)
-- fully-t4-implies-countably-paracompact: Fully T₄ spaces are countably paracompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] :
    TopologyByExample.CountablyParacompactSpace X :=
    TopologyByExample.FullyT4Space.countablyParacompactSpace
-- fully-t4-implies-strongly-collectionwise-normal: Fully T₄ spaces are strongly collectionwise normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] :
    TopologyByExample.StronglyCollectionwiseNormalSpace X :=
    TopologyByExample.strongCollectionwise_of_fullyT4
-- fully-t4-r0-implies-dieudonne-complete: Fully T₄ R₀ spaces are Dieudonné complete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] [R0Space X] :
    TopologyByExample.DieudonneCompleteSpace X :=
    TopologyByExample.SatC.dieudonneComplete_of_fullyT4_r0
-- fully-t4-strongly-connected-implies-ultranormal: A space that is fully T₄ and strongly connected is ultranormal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] [TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T152 _ _ inferInstance inferInstance hn)
-- functionally-hausdorff-f-space-implies-sequentially-discrete: A space that is functionally Hausdorff and an F-space is sequentially discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] [TopologyByExample.FSpace X] :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f1_1 _ _ inferInstance inferInstance hn)
-- gch-toronto-pairs: Pairs of points with equal closure labels in a Toronto space
noncomputable example := @TopologyByExample.TorontoBeta.pairs
assert_standard_axioms TopologyByExample.TorontoBeta.pairs
-- gch-toronto-uniform-traces: Under GCH, nonisolated points have the same closure traces
noncomputable example := @TopologyByExample.TorontoTraces.uniform_gch
assert_standard_axioms TopologyByExample.TorontoTraces.uniform_gch
-- gdelta-diagonal-t2-implies-strongly-kc: Hausdorff spaces with a $G_\delta$-diagonal are strongly KC
example (X : Type u) [TopologicalSpace X] (h1 : IsGδ (Set.diagonal X)) [T2Space X] :
    TopologyByExample.StronglyKCSpace X :=
    TopologyByExample.SatG.stronglyKC_of_gdelta_diagonal h1
-- gdelta-points-implies-t1: $G_\delta$ points imply the T₁ axiom
example (X : Type u) [TopologicalSpace X] (h1 : ∀ x : X, IsGδ ({x} : Set X)) :
    T1Space X :=
    TopologyByExample.t1Space_of_gdeltaPoints h1
-- gdelta-points-strategically-rothberger-implies-totally-path-disconnected: A space that has $G_\delta$ points and is strategically Rothberger is totally path disconnected
example (X : Type u) [TopologicalSpace X] (h1 : ∀ x : X, IsGδ ({x} : Set X)) (h2 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T686 _ _ h1 h2 hn)
-- gdelta-space-implies-countably-metacompact: Every $G_\delta$ space is countably metacompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.GDeltaSpace X] :
    TopologyByExample.CountablyMetacompactSpace X :=
    TopologyByExample.GDeltaSpace.countablyMetacompact
-- gdelta-space-implies-r0: Every $G_\delta$ space is R₀
example (X : Type u) [TopologicalSpace X] [TopologyByExample.GDeltaSpace X] :
    R0Space X :=
    TopologyByExample.GDeltaSpace.r0
-- gdelta-space-k-omega-1-space-implies-countable-spread: A space that is a $G_\delta$ space and a $k_{\omega,1}$-space has countable spread
example (X : Type u) [TopologicalSpace X] [TopologyByExample.GDeltaSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    TopologyByExample.CountableSpread X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T122 _ _ hn inferInstance h2)
-- go-space-avoidable-partitions: Partitions avoiding either of two colour classes
noncomputable example := @TopologyByExample.GeneralizedOrderedSpace.two_avoidable
assert_standard_axioms TopologyByExample.GeneralizedOrderedSpace.two_avoidable
-- go-space-compact-implies-linearly-orderable: Compact GO-spaces are linearly orderable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] [CompactSpace X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.GeneralizedOrderedSpace.orderable_of_compact
-- go-space-implies-dim-at-most-one: Every GO-space has dimension at most one
example (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] :
    TopologyByExample.DimAtMostOneSpace X :=
    TopologyByExample.GeneralizedOrderedSpace.dimAtMostOne
-- go-space-implies-monotonically-normal: Generalized ordered spaces are monotonically normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] :
    TopologyByExample.MonotonicallyNormalSpace X :=
    TopologyByExample.SatV2.monotonicallyNormal_of_generalizedOrdered
-- go-space-implies-shrinking: GO-spaces are shrinking
example (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] :
    TopologyByExample.ShrinkingSpace X :=
    TopologyByExample.OrderedShrinking.shrinking
-- go-space-implies-weakly-infinite-dimensional: Every GO-space is weakly infinite-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] :
    TopologyByExample.WeaklyInfiniteDimensionalSpace X :=
    TopologyByExample.GeneralizedOrderedSpace.weaklyInfiniteDimensional
-- go-space-k-omega-1-space-implies-paracompact: A space that is a GO-space and a $k_{\omega,1}$-space is paracompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    ParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T126 _ _ inferInstance h2 hn)
-- go-space-locally-finite-squares: Locally finite closed covers for diagonal neighbourhoods in GO-spaces
noncomputable example := @TopologyByExample.OrderedShrinking.squares
assert_standard_axioms TopologyByExample.OrderedShrinking.squares
-- go-space-separable-implies-hereditarily-separable: Separable generalized ordered spaces are hereditarily separable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] [TopologicalSpace.SeparableSpace X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.GeneralizedOrderedSpace.hereditarilySeparable
-- go-space-two-zero-dimensional-subspaces: Two zero-dimensional pieces of an ordered space
noncomputable example := @TopologyByExample.GeneralizedOrderedSpace.two_zero_dimensional
assert_standard_axioms TopologyByExample.GeneralizedOrderedSpace.two_zero_dimensional
-- good-ordinal-compact-bases: Compact clopen bases for Good’s ordinal space
noncomputable example := @TopologyByExample.GoodDowker.ordinal_compact_bases
assert_standard_axioms TopologyByExample.GoodDowker.ordinal_compact_bases
-- good-ordinal-dowker: Good’s ordinal Dowker space
noncomputable example := @TopologyByExample.GoodDowker.ordinal_properties
assert_standard_axioms TopologyByExample.GoodDowker.ordinal_properties
-- graph-plank-not-normal: A product is not normal when a map's graph cannot be separated from a horizontal line
noncomputable example := @TopologyByExample.not_normalSpace_prod_of_forall_exists_tendsto
assert_standard_axioms TopologyByExample.not_normalSpace_prod_of_forall_exists_tendsto
-- group-baire-nowhere-locally-compact-cds-implies-punctiform: Nowhere locally compact Hausdorff Baire groups with a countable dispersion set are punctiform
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [T2Space X] [BaireSpace X] [TopologyByExample.NowhereLocallyCompactSpace X] [TopologyByExample.HasCountableDispersionSet X] :
    TopologyByExample.PunctiformSpace X :=
    TopologyByExample.PolishSpaces.group_baire_nowhereLocallyCompact_cds_punctiform
-- group-countable-pi-character-implies-first-countable: Topological groups of countable π-character are first countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [TopologyByExample.CountablePiCharacter X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountable_of_group_piCharacter
-- has-cofinite-topology-implies-aspherical: Spaces with the cofinite topology are aspherical
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] :
    TopologyByExample.AsphericalSpace X :=
    TopologyByExample.HasCofiniteTopology.aspherical
-- has-cofinite-topology-implies-hereditarily-separable: Every space with the cofinite topology is hereditarily separable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.HasCofiniteTopology.hereditarilySeparable
-- has-cofinite-topology-implies-toronto: Every space with the cofinite topology is Toronto
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] :
    TopologyByExample.TorontoSpace X :=
    TopologyByExample.HasCofiniteTopology.toronto
-- has-cofinite-topology-not-finite-implies-hyperconnected: Every infinite space with the cofinite topology is hyperconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] (h2 : ¬(Finite X)) :
    PreirreducibleSpace X :=
    TopologyByExample.HasCofiniteTopology.hyperconnected h2
-- has-cofinite-topology-not-strongly-choquet-implies-not-open-path-components: A space that has the cofinite topology and is not strongly Choquet does not have open path components
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] (h2 : ¬(TopologyByExample.StronglyChoquetSpace X)) :
    ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T721 _ _ inferInstance hn h2)
-- has-cofinite-topology-ultraparacompact-implies-developable: A space that has the cofinite topology and is ultraparacompact is developable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.Develop.Developable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T818 _ _ hn inferInstance inferInstance)
-- has-cut-point-lc-implies-not-totally-path-disconnected: A space that has a cut point and is $LC$ is not totally path disconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCutPoint X] (h2 : LocallyContractibleSpace (X)) :
    ¬(TopologyByExample.TotallyPathDisconnectedSpace X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T386 _ _ inferInstance h2 hn)
-- has-cut-point-not-has-closed-point-implies-has-isolated-point: Cut points are closed or isolated
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCutPoint X] (h2 : ¬(TopologyByExample.HasClosedPoint X)) :
    TopologyByExample.HasIsolatedPoint X :=
    TopologyByExample.HasCutPoint.hasIsolatedPoint h2
-- has-dispersion-point-k-omega-3-space-implies-countably-compact: A space that has a dispersion point and is a $k_{\omega,3}$-space is countably compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    CountablyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T173 _ _ hn inferInstance h2)
-- has-dispersion-point-k-omega-3-space-implies-embedded-arc-connected: A space that has a dispersion point and is a $k_{\omega,3}$-space is connected by embedded arcs
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.ArcConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T821 _ _ hn inferInstance h2)
-- has-dispersion-point-k-omega-3-space-implies-fixed-point-property: A space that has a dispersion point and is a $k_{\omega,3}$-space has the fixed-point property
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.FixedPointProperty X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T280 _ _ hn inferInstance h2)
-- has-focal-point-implies-h-space: An H-space structure from a focal point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasFocalPoint X] :
    TopologyByExample.AdmitsHSpaceStructure X :=
    TopologyByExample.HasFocalPoint.hSpace
-- has-focal-point-k-omega-3-space-implies-lc: A space that has a focal point and is a $k_{\omega,3}$-space is $LC$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasFocalPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    LocallyContractibleSpace (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T777 _ _ inferInstance h2 hn)
-- has-focal-point-k-omega-3-space-implies-locally-simply-connected: A space that has a focal point and is a $k_{\omega,3}$-space is locally simply connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasFocalPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.LocalHomotopy.LocalSimple (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T811 _ _ inferInstance h2 hn)
-- has-focal-point-proximal-implies-lc: A space that has a focal point and is proximal is $LC$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasFocalPoint X] [TopologyByExample.ProximalSpace X] :
    LocallyContractibleSpace (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T139 _ _ inferInstance hn inferInstance)
-- has-generic-point-implies-contractible: Every space with a generic point is contractible
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] :
    ContractibleSpace X :=
    TopologyByExample.HasGenericPoint.contractible
-- has-generic-point-implies-locally-contractible: A generic point gives local contractibility
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    TopologyByExample.HasGenericPoint.localContractible
-- has-generic-point-omega-bounded-implies-omega-lindelof: A space that has a generic point and is ω-bounded is ω-Lindelöf
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] (h2 : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T646 _ _ inferInstance h2 hn)
-- has-generic-point-open-orbits-implies-omega-lindelof: A space that has a generic point and has open homeomorphism orbits is ω-Lindelöf
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] [TopologyByExample.OpenOrbitsSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T857 _ _ inferInstance hn inferInstance)
-- has-generic-point-r0-implies-indiscrete: Every R₀ space with a generic point is indiscrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] [R0Space X] :
    IndiscreteTopology X :=
    TopologyByExample.HasGenericPoint.indiscrete
-- has-isolated-point-implies-not-nowhere-locally-compact: Spaces with an isolated point are not nowhere locally compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasIsolatedPoint X] :
    ¬(TopologyByExample.NowhereLocallyCompactSpace X) :=
    TopologyByExample.PolishSpaces.hasIsolatedPoint_not_nowhereLocallyCompact
-- hemicompact-submetrizable-implies-countable-k-network: Hemicompact submetrizable spaces have a countable $k$-network
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.Hemicompact X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.CountableKNetwork X :=
    TopologyByExample.CountableKNetwork.of_hemicompact_submetrizable
-- hemicompact-zero-dimensional-implies-ultranormal: A space that is hemicompact and zero-dimensional is ultranormal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.Hemicompact X] [ZeroDimensionalSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T298 _ _ inferInstance hn inferInstance)
-- hereditarily-collectionwise-normal-hyperconnected-implies-locally-contractible: A space that is hereditarily collectionwise normal and hyperconnected is locally contractible
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyCollectionwiseNormalSpace X] [PreirreducibleSpace X] :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T346 _ _ inferInstance inferInstance hn)
-- hereditarily-collectionwise-normal-implies-completely-normal: Hereditarily collectionwise normal spaces are completely normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyCollectionwiseNormalSpace X] :
    CompletelyNormalSpace X :=
    TopologyByExample.completelyNormal_of_hereditaryCollectionwise
-- hereditarily-connected-biconnected-implies-finite: Hereditarily connected biconnected spaces are finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] [TopologyByExample.BiconnectedSpace X] :
    Finite X :=
    TopologyByExample.finite_of_hereditarilyConnected_biconnected
-- hereditarily-connected-implies-completely-normal: Hereditarily connected spaces are completely normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    CompletelyNormalSpace X :=
    TopologyByExample.HereditarilyConnectedSpace.completelyNormalSpace
-- hereditarily-connected-implies-locally-path-connected: Hereditarily connected spaces are locally path connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.HereditarilyConnectedSpace.locallyPathConnectedSpace
-- hereditarily-connected-implies-ultraconnected: Hereditarily connected spaces are ultraconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    TopologyByExample.UltraconnectedSpace X :=
    TopologyByExample.HereditarilyConnectedSpace.ultraconnectedSpace
-- hereditarily-lindelof-implies-countable-spread: Hereditarily Lindelöf spaces have countable spread
example (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] :
    TopologyByExample.CountableSpread X :=
    TopologyByExample.countableSpread_of_hereditarilyLindelof
-- hereditarily-lindelof-k-omega-3-space-implies-gdelta-space: A space that is hereditarily Lindelöf and a $k_{\omega,3}$-space is a $G_\delta$ space
example (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.GDeltaSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T311 _ _ hn inferInstance h2)
-- hereditarily-lindelof-no-nontrivial-convergent-sequence-implies-anticompact: Hereditarily Lindelöf spaces with no nontrivial convergent sequence are anticompact
example (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) [HereditarilyLindelofSpace X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.SatN.anticompactSpace_of_hereditarilyLindelofSpace h1
-- hereditarily-lindelof-ordinal-space-implies-omega-menger: A space that is hereditarily Lindelöf and an ordinal space is ω-Menger
example (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [TopologyByExample.OrdinalTopologySpace X] :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T103 _ _ inferInstance hn inferInstance)
-- hereditarily-lindelof-scattered-implies-countable: Hereditarily Lindelöf scattered spaces are countable
example (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [TopologyByExample.ScatteredSpace X] :
    Countable X :=
    TopologyByExample.ScatteredSpace.countable
-- hereditarily-metacompact-topology-plus-one-open-subset: Making one subset of a hereditarily metacompact space open
noncomputable example := @TopologyByExample.metacompactSpace_inf_generateFrom_singleton_of_hereditary
assert_standard_axioms TopologyByExample.metacompactSpace_inf_generateFrom_singleton_of_hereditary
-- hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal: Hereditarily paracompact normal T₁ spaces with the countable chain condition are perfectly normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyParacompactSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [NormalSpace X] [T1Space X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyParacompact_ccc_normal_t1_perfectlyNormal h2
-- hereditarily-paracompact-hyperconnected-implies-noetherian: Hereditarily paracompact hyperconnected spaces are Noetherian
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyParacompactSpace X] [PreirreducibleSpace X] :
    TopologicalSpace.NoetherianSpace X :=
    TopologyByExample.noetherianSpace_of_hereditarilyParacompactSpace_of_preirreducibleSpace
-- hereditarily-paracompact-t2-below-measurable-implies-hereditarily-realcompact: Hereditary paracompactness and realcompactness
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyParacompactSpace X] [T2Space X] [TopologyByExample.BelowMeasurable X] :
    TopologyByExample.HereditarilyRealcompactSpace X :=
    TopologyByExample.PiReal4.para_real
-- hereditarily-paracompact-unique-sequential-limits-implies-sober: Hereditarily paracompact, Unique sequential limits implies Sober
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyParacompactSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.HereditarilyParacompactSober.soberSpace
-- hereditarily-realcompact-implies-strongly-kc: Hereditarily realcompact spaces are strongly KC
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyRealcompactSpace X] :
    TopologyByExample.StronglyKCSpace X :=
    TopologyByExample.SatC.stronglyKC_of_hereditarilyRealcompact
-- hereditarily-realcompact-weakly-contractible-implies-arc-connected: A space that is hereditarily realcompact and weakly contractible is arc connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyRealcompactSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.InjectivelyPathConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T127 _ _ hn inferInstance h2)
-- hereditarily-separable-implies-countable-extent: Every hereditarily separable space has countable extent
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.SizeTwoGapResolutions.countableExtent_of_hereditarilySeparable
-- hereditarily-separable-implies-countable-spread: Hereditarily separable spaces have countable spread
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologyByExample.CountableSpread X :=
    TopologyByExample.countableSpread_of_hereditarilySeparable
-- homogeneous-baire-cds-not-punctiform-implies-locally-connected: Local connectedness in homogeneous Baire spaces with a countable dispersion set
example (X : Type u) [TopologicalSpace X] [T2Space X] [RegularSpace X] [SecondCountableTopology X] [BaireSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.HasCountableDispersionSet X] (h7 : ¬(TopologyByExample.PunctiformSpace X)) :
    LocallyConnectedSpace X :=
    TopologyByExample.PolishSpaces.locallyConnected_of_homogeneous_cds_not_punctiform h7
-- homogeneous-cdh-baire-not-punctiform-implies-locally-connected: Local connectedness in homogeneous countable dense homogeneous Baire spaces
example (X : Type u) [TopologicalSpace X] [T2Space X] [SecondCountableTopology X] [TopologyByExample.CountableDenseHomogeneousSpace X] [TopologyByExample.HomogeneousSpace X] [RegularSpace X] [BaireSpace X] (h7 : ¬(TopologyByExample.PunctiformSpace X)) :
    LocallyConnectedSpace X :=
    TopologyByExample.PolishSpaces.homogeneous_cdh_not_punctiform_locallyConnected h7
-- homogeneous-countable-homeo-implies-countable: Homogeneous spaces with a countable homeomorphism group are countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.CountableHomeomorphismGroup X] :
    Countable X :=
    TopologyByExample.HomeoGroups.homogeneous_countableHomeo_countable
-- homogeneous-finite-homeo-implies-finite: Homogeneous spaces with a finite homeomorphism group are finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.FiniteHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.homogeneous_finiteHomeo_finite
-- homogeneous-scattered-implies-discrete: Homogeneous scattered spaces are discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.ScatteredSpace X] :
    DiscreteTopology X :=
    TopologyByExample.PolishSpaces.homogeneous_scattered_discrete
-- homogeneous-van-douwen-d-space-implies-t1: A space that is homogeneous and a D-space in the sense of van Douwen is T₁
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] (h2 : TopologyByExample.VanDouwenDSpace (X)) :
    T1Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k12_2 _ _ inferInstance h2 hn)
-- homogeneous-zero-dimensional-nowhere-locally-compact-t2-implies-not-compact-open-homeo-group: Nonempty homogeneous zero-dimensional nowhere locally compact Hausdorff spaces lack a compact-open topological homeomorphism group
example (X : Type u) [TopologicalSpace X] [T2Space X] [ZeroDimensionalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.NowhereLocallyCompactSpace X] [Nonempty X] :
    ¬(TopologyByExample.CompactOpenHomeoGroup X) :=
    TopologyByExample.HomeoGroups.not_compactOpenHomeoGroup_of_homogeneous_zeroDimensional
-- hyperconnected-completely-normal-implies-hereditarily-connected: Completely normal hyperconnected spaces are hereditarily connected
example (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [CompletelyNormalSpace X] :
    TopologyByExample.HereditarilyConnectedSpace X :=
    TopologyByExample.hereditarilyConnectedSpace_of_preirreducibleSpace_of_completelyNormalSpace
-- hyperconnected-has-cut-point-implies-has-isolated-point: Cut points of hyperconnected spaces are isolated
example (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.HasCutPoint X] :
    TopologyByExample.HasIsolatedPoint X :=
    TopologyByExample.HasCutPoint.isolated_of_hyperconnected
-- hyperconnected-implies-extremally-disconnected: Hyperconnected spaces are extremally disconnected
example (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] :
    ExtremallyDisconnected X :=
    TopologyByExample.extremallyDisconnected_of_preirreducibleSpace
-- hyperconnected-implies-strongly-connected: Hyperconnected spaces are strongly connected
example (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    inferInstance
-- hyperconnected-isolated-point-implies-locally-path-connected: A hyperconnected space with an isolated point is locally path connected
example (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.HasIsolatedPoint X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.locallyPathConnectedSpace_of_preirreducibleSpace_of_hasIsolatedPoint
-- hyperconnected-k-omega-3-space-implies-locally-contractible: A space that is hyperconnected and a $k_{\omega,3}$-space is locally contractible
example (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T823 _ _ inferInstance h2 hn)
-- indiscrete-implies-hyperconnected: Indiscrete spaces are hyperconnected
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    PreirreducibleSpace X :=
    TopologyByExample.preirreducibleSpace_of_indiscreteTopology
-- indiscrete-implies-partition-topology: Indiscrete spaces have partition topologies
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    TopologyByExample.PartitionTopologySpace X :=
    TopologyByExample.PartitionTopologySpace.of_indiscrete
-- indiscrete-implies-strongly-locally-homogeneous: Every indiscrete space is strongly locally homogeneous
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
    TopologyByExample.indiscrete_stronglyLocallyHomogeneous
-- indiscrete-implies-toronto: Every indiscrete space is Toronto
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    TopologyByExample.TorontoSpace X :=
    TopologyByExample.TorontoSpace.of_indiscrete
-- indiscrete-loop-blowup-completely-normal: Indiscrete loop blow-ups and completely normal
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (CompletelyNormalSpace X) → (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (CompletelyNormalSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.completelyNormalSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.completelyNormalSpace_iff.mp h⟩
-- indiscrete-loop-blowup-connected: Indiscrete loop blow-ups and connected
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (PreconnectedSpace X) → (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (PreconnectedSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.preconnectedSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.preconnectedSpace_iff.mp h⟩
-- indiscrete-t0-implies-subsingleton: Indiscrete T₀ spaces have at most one point
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [T0Space X] :
    Subsingleton X :=
    subsingleton_iff_indiscreteTopology.2 inferInstance
-- indiscrete-tail-blowup-compact: Indiscrete tail blow-ups and compactness
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (CompactSpace X) → (CompactSpace (TopologyByExample.IndiscreteTailBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (CompactSpace (TopologyByExample.IndiscreteTailBlowUp X)) → (CompactSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.compactSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.compactSpace_iff.mp h⟩
-- indiscrete-tail-blowup-has-closed-point: Indiscrete tail blow-ups have a closed point
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp X))) :=
    TopologyByExample.IndiscreteTailBlowUp.hasClosedPoint
-- indiscrete-tail-blowup-path-connected: Indiscrete tail blow-ups and path connected
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.PathPreconnectedSpace X) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp X)) → (TopologyByExample.PathPreconnectedSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.pathPreconnectedSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.pathPreconnectedSpace_iff.mp h⟩
-- indiscrete-tail-blowup-second-countable: Indiscrete tail blow-ups and second countability
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (SecondCountableTopology X) → (SecondCountableTopology (TopologyByExample.IndiscreteTailBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (SecondCountableTopology (TopologyByExample.IndiscreteTailBlowUp X)) → (SecondCountableTopology X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.secondCountableTopology_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.secondCountableTopology_iff.mp h⟩
-- indiscrete-tail-blowup-sequentially-compact: Indiscrete tail blow-ups and sequential compactness
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (SeqCompactSpace X) → (SeqCompactSpace (TopologyByExample.IndiscreteTailBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (SeqCompactSpace (TopologyByExample.IndiscreteTailBlowUp X)) → (SeqCompactSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.seqCompactSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.seqCompactSpace_iff.mp h⟩
-- indiscrete-tail-blowup-sigma-compact: Indiscrete tail blow-ups and σ-compactness
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (SigmaCompactSpace X) → (SigmaCompactSpace (TopologyByExample.IndiscreteTailBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (SigmaCompactSpace (TopologyByExample.IndiscreteTailBlowUp X)) → (SigmaCompactSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.sigmaCompactSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.sigmaCompactSpace_iff.mp h⟩
-- infinite-toronto-implies-no-cut-point: Infinite Toronto spaces have no cut points
example (X : Type u) [TopologicalSpace X] (h1 : ¬(Finite X)) [TopologyByExample.TorontoSpace X] :
    ¬(TopologyByExample.HasCutPoint X) :=
    TopologyByExample.noCutPoint_of_infinite_toronto h1
-- intersecting-arc-connected-subspaces: The union of two intersecting arc connected subspaces of a Hausdorff space is arc connected
noncomputable example := @TopologyByExample.injectivelyPathConnectedSpace_union
assert_standard_axioms TopologyByExample.injectivelyPathConnectedSpace_union
-- interval-attachment-dendrites: Attaching an interval to a dendrite
noncomputable example := @TopologyByExample.DendriteTheory.ArcAttachment.dendriteSpace
assert_standard_axioms TopologyByExample.DendriteTheory.ArcAttachment.dendriteSpace
-- interval-endpoints-countable: Only countably many points outside a set end an interval inside it
noncomputable example := @TopologyByExample.countable_setOf_notMem_Ioo_subset_left
assert_standard_axioms TopologyByExample.countable_setOf_notMem_Ioo_subset_left
-- interval-fan-base: The base of an interval fan is closed
noncomputable example := @TopologyByExample.IntervalFan.closedEmbedding
assert_standard_axioms TopologyByExample.IntervalFan.closedEmbedding
-- interval-fan-countably-metacompact-reflection: Countable metacompactness passes from an interval fan to its base
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IntervalFan X)) → (TopologyByExample.CountablyMetacompactSpace X)) :=
    fun h ↦ by let := h; exact TopologyByExample.IntervalFan.base_countablyMetacompact
-- interval-fan-normal: Interval fans preserve normality
example (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    NormalSpace (TopologyByExample.IntervalFan X) :=
    TopologyByExample.IntervalFan.normal
-- interval-fan-t1: Interval fans preserve the closed-point axiom
example (X : Type u) [TopologicalSpace X] [T1Space X] :
    T1Space (TopologyByExample.IntervalFan X) :=
    TopologyByExample.IntervalFan.t1
-- isolated-point-implies-second-category: A space with an isolated point is of second category
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasIsolatedPoint X] :
    ¬ IsMeagre (Set.univ : Set X) :=
    TopologyByExample.not_isMeagre_univ_of_hasIsolatedPoint
-- jones-lemma: A separable space with a closed discrete set of cardinality at least the continuum is not normal
noncomputable example := @IsClosed.not_normal_of_continuum_le_mk
assert_standard_axioms IsClosed.not_normal_of_continuum_le_mk
-- jump-gives-clopen-sets: A jump in a linear order gives a clopen set
noncomputable example := @TopologyByExample.isClopen_Iic_of_covBy
assert_standard_axioms TopologyByExample.isClopen_Iic_of_covBy
-- jumps-totally-separated: A linear order with a jump between any two points is totally separated
noncomputable example := @TopologyByExample.totallySeparatedSpace_of_exists_covBy
assert_standard_axioms TopologyByExample.totallySeparatedSpace_of_exists_covBy
-- k-lindelof-implies-lindelof: A space that is k-Lindelöf is Lindelöf
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.CountableSubcover .compact X) :
    LindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k2_1 _ _ h1 hn)
-- k-lindelof-ordinal-space-implies-fully-t4: A space that is k-Lindelöf and an ordinal space is fully T₄
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.CountableSubcover .compact X) [TopologyByExample.OrdinalTopologySpace X] :
    TopologyByExample.FullyT4Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T558 _ _ hn h1 inferInstance)
-- k-menger-implies-k-lindelof: k-Menger spaces are k-Lindelöf
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .sequence X) :
    TopologyByExample.CoverGames.CountableSubcover .compact X :=
    TopologyByExample.CoverGames.Wins.countable h1
-- k-menger-locally-n-euclidean-half-space-implies-hemicompact: A space that is k-Menger and locally an $n$-dimensional Euclidean half-space is hemicompact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .sequence X) (h2 : TopologyByExample.LocalModels.Fixed true X) :
    TopologyByExample.CompactTests.Hemicompact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T680 _ _ hn h1 h2)
-- k-omega-1-space-implies-k1-space: Every $k_{\omega,1}$-space is a $k_1$-space
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) :
    CompactlyCoherentSpace X :=
    TopologyByExample.CompactTests.omega_one h1
-- k-omega-1-space-k1-hausdorff-implies-k-omega-3-space: Every $k_1$-Hausdorff $k_{\omega,1}$-space is a $k_{\omega,3}$-space
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.CompactTests.KOmega true X :=
    TopologyByExample.CompactTests.omega_strong h1
-- k-omega-1-space-kc-square-implies-semiregular: A space that is a $k_{\omega,1}$-space and has a KC square is semiregular
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.KCSquare X] :
    TopologyByExample.SemiregularSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T054 _ _ h1 inferInstance hn)
-- k-omega-1-space-kc-square-implies-shrinking: A space that is a $k_{\omega,1}$-space and has a KC square is shrinking
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.KCSquare X] :
    TopologyByExample.ShrinkingSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T764 _ _ h1 inferInstance hn)
-- k-omega-1-space-locally-countable-implies-not-cardinality-c: A space that is a $k_{\omega,1}$-space and locally countable does not have cardinality equal to $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.LocallyCountableSpace X] :
    ¬(Cardinal.mk X = Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T498 _ _ hn h1 inferInstance)
-- k-omega-1-space-regular-implies-strongly-paracompact: A space that is a $k_{\omega,1}$-space and regular is strongly paracompact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [RegularSpace X] :
    TopologyByExample.StronglyParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T723 _ _ h1 inferInstance hn)
-- k-omega-3-space-implies-k3-space: Every $k_{\omega,3}$-space is a $k_3$-space
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.CompactTests.KThree X :=
    TopologyByExample.CompactTests.omega_three h1
-- k-omega-3-space-locally-pseudometrizable-implies-not-cardinality-2-to-c: A space that is a $k_{\omega,3}$-space and locally pseudometrizable does not have cardinality equal to $2^{\mathfrak c}$
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [TopologyByExample.LocallyPseudoMetrizableSpace X] :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T871 _ _ hn h1 inferInstance)
-- k-omega-3-space-markov-rothberger-implies-hereditarily-paracompact: A space that is a $k_{\omega,3}$-space and Markov Rothberger is hereditarily paracompact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.HereditarilyParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T128 _ _ hn h1 h2)
-- k-omega-3-space-strategically-rothberger-implies-totally-path-disconnected: A space that is a $k_{\omega,3}$-space and strategically Rothberger is totally path disconnected
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) (h2 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T657 _ _ h1 h2 hn)
-- k-omega-3-space-ultraparacompact-implies-totally-path-disconnected: A space that is a $k_{\omega,3}$-space and ultraparacompact is totally path disconnected
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T847 _ _ h1 hn inferInstance)
-- k-omega-3-space-zero-set-f-space-implies-totally-path-disconnected: A space that is a $k_{\omega,3}$-space and an F-space in the zero-set sense is totally path disconnected
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [TopologyByExample.ZeroSetFSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T305 _ _ h1 hn inferInstance)
-- k1-space-kc-space-implies-closed-retracts: Retracts of compactly coherent KC-spaces are closed
example (X : Type u) [TopologicalSpace X] [CompactlyCoherentSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.ClosedRetracts X :=
    TopologyByExample.CompactTests.one_kc_closedRetracts
-- k2-space-locally-hausdorff-implies-k3-space: Locally Hausdorff $k_2$-spaces are $k_3$-spaces
example (X : Type u) [TopologicalSpace X] [CompactlyGeneratedSpace X] [TopologyByExample.LocallyHausdorffSpace X] :
    TopologyByExample.CompactTests.KThree X :=
    TopologyByExample.CompactTests.three_of_locallyHausdorff
-- kc-square-implies-k1-hausdorff: A space that has a KC square is $k_1$-Hausdorff
example (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSquare X] :
    TopologyByExample.CompactTests.KOneHausdorff X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.r7_2 _ _ inferInstance hn)
-- kc-square-locally-one-euclidean-implies-semiregular: A space that has a KC square and is locally 1-Euclidean is semiregular
example (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSquare X] (h2 : TopologyByExample.LocalModels.Charts X ℝ) :
    TopologyByExample.SemiregularSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T313 _ _ inferInstance h2 hn)
-- kc-square-paracompact-implies-sober: KC square, Paracompact implies Sober
example (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSquare X] [ParacompactSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.KCSquareSober.soberSpace_of_paracompactSpace
-- l2-coordinate-norm-convergence: Coordinate and norm convergence in real ℓ²
noncomputable example := @TopologyByExample.CompleteErdos.tendsto_of_coordinates_and_norm
assert_standard_axioms TopologyByExample.CompleteErdos.tendsto_of_coordinates_and_norm
-- large-block-trees: Uniquely homogeneous cut-point spaces of each uncountable size
noncomputable example := @TopologyByExample.LargeBlockTrees.tree_results
assert_standard_axioms TopologyByExample.LargeBlockTrees.tree_results
-- lc-noncompact-zero-dim-2nd-t1-no-iso-implies-not-rigid: Locally compact non-compact crowded zero-dimensional second-countable T1 spaces are not rigid
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] (h2 : ¬(CompactSpace X)) [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h6 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    ¬(TopologyByExample.RigidSpace X) :=
    TopologyByExample.PolishSpaces.locallyCompact_not_compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_not_rigid h2 h6
-- lc-one-implies-semilocally-simply-connected: $LC^1$ spaces are semilocally simply connected
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LCOne (X)) :
    TopologyByExample.LocalHomotopy.SemiSimple (X) :=
    TopologyByExample.LocalHomotopy.semiSimple_of_one h1
-- lc-totally-disconnected-implies-proximal: A space that is $LC$ and totally disconnected is proximal
example (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [TotallyDisconnectedSpace X] :
    TopologyByExample.ProximalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T636 _ _ h1 hn inferInstance)
-- lc-totally-path-disconnected-implies-metacompact: A space that is $LC$ and totally path disconnected is metacompact
example (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.MetacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T469 _ _ h1 hn inferInstance)
-- lc-totally-separated-implies-finite-dimensional: A space that is $LC$ and totally separated is finite-dimensional
example (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [TotallySeparatedSpace X] :
    TopologyByExample.FiniteDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T819 _ _ hn h1 inferInstance)
-- lc-zero-dimensional-implies-para-lindelof: A space that is $LC$ and zero-dimensional is para-Lindelöf
example (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.ParaLindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T080 _ _ h1 hn inferInstance)
-- lc-zero-dimensional-implies-sigma-locally-finite-k-network: A space that is $LC$ and zero-dimensional has a σ-locally finite $k$-network
example (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.SigmaLocallyFiniteKNetwork X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T146 _ _ h1 hn inferInstance)
-- lc-zero-dimensional-implies-strongly-collectionwise-normal: A space that is $LC$ and zero-dimensional is strongly collectionwise normal
example (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.StronglyCollectionwiseNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T136 _ _ h1 hn inferInstance)
-- lc-zero-dimensional-implies-zero-set-f-space: A space that is $LC$ and zero-dimensional is an F-space in the zero-set sense
example (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.ZeroSetFSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T467 _ _ h1 inferInstance hn)
-- lexicographic-product-complete: A lexicographic product of two complete linear orders is complete
noncomputable example := @TopologyByExample.ProdLex.exists_isLUB_and_exists_isGLB
assert_standard_axioms TopologyByExample.ProdLex.exists_isLUB_and_exists_isGLB
-- limit-point-compact-perfectly-normal-t1-implies-not-cardinality-2-to-c: A space that is limit point compact and perfectly normal T₁ does not have cardinality equal to $2^{\mathfrak c}$
example (X : Type u) [TopologicalSpace X] (h1 : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) (h2 : PerfectlyNormalSpace X ∧ T1Space X) :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T416 _ _ hn h1 h2)
-- lindelof-implies-countable-extent: Lindelöf spaces have countable extent
example (X : Type u) [TopologicalSpace X] [LindelofSpace X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.countableExtent_of_lindelofSpace
-- lindelof-implies-weakly-lindelof: Lindelöf spaces are weakly Lindelöf
example (X : Type u) [TopologicalSpace X] [LindelofSpace X] :
    TopologyByExample.WeaklyLindelofSpace X :=
    TopologyByExample.WeaklyLindelofSpace.of_lindelof
-- lindelof-perfectly-normal-implies-hereditarily-lindelof: Lindelöf perfectly normal spaces are hereditarily Lindelöf
example (X : Type u) [TopologicalSpace X] [LindelofSpace X] [PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
-- linearly-orderable-ccc-implies-hereditarily-lindelof: Linearly orderable spaces with the countable chain condition are hereditarily Lindelöf
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_linearlyOrderable_of_ccc h1 h2
-- linearly-orderable-connected-implies-locally-connected: Connected linearly orderable spaces are locally connected
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [PreconnectedSpace X] :
    LocallyConnectedSpace X :=
    TopologyByExample.locallyConnectedSpace_of_exists_linearOrder h1
-- linearly-orderable-connected-separable-implies-second-countable: Connected separable linearly orderable spaces are second countable
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologicalSpace.SeparableSpace X] (h3 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    SecondCountableTopology X :=
    TopologyByExample.secondCountableTopology_of_linearlyOrderable_of_preconnected_of_separable h3
-- linearly-orderable-countable-tightness-implies-first-countable: Every countably tight linearly orderable space is first countable
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [TopologyByExample.CountablyTightSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.CompactHausdorff.linearlyOrderable_countablyTight_firstCountable h1
-- linearly-orderable-first-category-implies-totally-separated: Linearly orderable spaces of the first category are totally separated
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (h2 : ¬(¬ IsMeagre (Set.univ : Set X))) :
    TotallySeparatedSpace X :=
    by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact TopologyByExample.totallySeparatedSpace_of_isMeagre_univ (not_not.1 h2)
-- linearly-orderable-implies-abelian-fundamental-group: Every linearly orderable space has abelian fundamental groups
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.AbelianFundamentalGroupSpace X :=
    TopologyByExample.linearlyOrderable_abelianFundamentalGroup h1
-- linearly-orderable-implies-go-space: Every linearly orderable space is a GO-space
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.GeneralizedOrderedSpace X :=
    TopologyByExample.generalizedOrdered_of_orderable h1
-- locally-compact-well-filtered-implies-baire: Locally compact well-filtered spaces are Baire
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [TopologyByExample.WellFilteredSpace X] :
    BaireSpace X :=
    TopologyByExample.baireSpace_of_locallyCompact_of_wellFiltered
-- locally-connected-completely-metrizable-totally-path-disconnected-implies-discrete: Locally connected completely metrizable totally path disconnected spaces are discrete
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [LocallyConnectedSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    DiscreteTopology X :=
    TopologyByExample.PolishSpaces.locallyConnected_completelyMetrizable_totallyPathDisconnected_discrete
-- locally-connected-embeddable-in-real-line-implies-locally-compact: Locally connected subspaces of the real line are locally compact
example (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    LocallyCompactSpace X :=
    TopologyByExample.PolishSpaces.locallyConnected_embeddableInRealLine_locallyCompact
-- locally-connected-implies-open-components: Locally connected spaces have open components
example (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] :
    TopologyByExample.LocalHomotopy.OpenComponents (X) :=
    TopologyByExample.LocalHomotopy.components_of_local
-- locally-connected-linearly-orderable-implies-locally-compact: Locally connected linearly orderable spaces are locally compact
example (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    LocallyCompactSpace X :=
    by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.locallyCompactSpace_of_locallyConnectedSpace_orderTopology
-- locally-connected-zero-dimensional-implies-sigma-locally-finite-base: Locally connected zero-dimensional spaces have a σ-locally finite base
example (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
    TopologyByExample.LocalBaseBounds.sigmaLocallyFiniteBase
-- locally-connected-zero-dimensional-lindelof-implies-second-countable: Locally connected zero-dimensional Lindelöf spaces are second countable
example (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] [LindelofSpace X] :
    SecondCountableTopology X :=
    TopologyByExample.HarvestedImplications.secondCountable_of_locallyConnected_zeroDimensional_lindelof
-- locally-countable-implies-countable-tightness: Locally countable spaces have countable tightness
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyCountableSpace X] :
    TopologyByExample.CountablyTightSpace X :=
    TopologyByExample.LocallyCountableSpace.countablyTightSpace
-- locally-countable-pseudoradial-implies-sequential: Well-ordered nets in countable neighbourhoods
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyCountableSpace X] [TopologyByExample.RadialMore.Pseudo X] :
    SequentialSpace X :=
    TopologyByExample.SequenceLimits.sequential
-- locally-embedded-arc-connected-implies-locally-arc-connected: Spaces locally connected by embedded arcs are locally arc connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyArcConnectedSpace X] :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X :=
    TopologyByExample.EmbeddedArcs.local_arc
-- locally-embedded-arc-connected-ultraparacompact-implies-hereditarily-paracompact: A space that is locally connected by embedded arcs and ultraparacompact is hereditarily paracompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyArcConnectedSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T269 _ _ hn inferInstance inferInstance)
-- locally-euclidean-half-space-implies-locally-contractible: A space that is locally a Euclidean half-space is locally contractible
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable true X) :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a11_1 _ _ h1 hn)
-- locally-euclidean-implies-locally-contractible: A space that is locally Euclidean is locally contractible
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable false X) :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a11_3 _ _ h1 hn)
-- locally-euclidean-implies-weakly-locally-compact: A space that is locally Euclidean is weakly locally compact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable false X) :
    WeaklyLocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a11_4 _ _ h1 hn)
-- locally-euclidean-second-countable-implies-sigma-compact: A space that is locally Euclidean and second countable is σ-compact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable false X) [SecondCountableTopology X] :
    SigmaCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T673 _ _ h1 inferInstance hn)
-- locally-euclidean-separable-implies-countable-pi-weight: A space that is locally Euclidean and separable has countable $\pi$-weight
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable false X) [TopologicalSpace.SeparableSpace X] :
    TopologyByExample.CountablePiWeight X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T682 _ _ hn h1 inferInstance)
-- locally-euclidean-spectral-implies-not-cardinality-2-to-c: A space that is locally Euclidean and spectral does not have cardinality equal to $2^{\mathfrak c}$
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable false X) [SpectralSpace X] :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T334 _ _ hn h1 inferInstance)
-- locally-euclidean-totally-disconnected-implies-submetacompact: A space that is locally Euclidean and totally disconnected is submetacompact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable false X) [TotallyDisconnectedSpace X] :
    TopologyByExample.SubmetacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T534 _ _ h1 hn inferInstance)
-- locally-finite-implies-countable-dimensional: Locally finite spaces are countable-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] :
    TopologyByExample.CountableDimensionalSpace X :=
    TopologyByExample.LocallyFiniteSpace.countableDimensional
-- locally-finite-implies-locally-countable: Locally finite spaces are locally countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] :
    TopologyByExample.LocallyCountableSpace X :=
    TopologyByExample.LocallyFiniteSpace.locally_countable
-- locally-finite-implies-quasi-sober: Locally finite spaces are quasi-sober
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] :
    QuasiSober X :=
    TopologyByExample.LocallyFiniteSpace.quasiSober
-- locally-finite-t0-implies-scattered: Locally finite $T_0$ spaces are scattered
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] [T0Space X] :
    TopologyByExample.ScatteredSpace X :=
    TopologyByExample.LocallyFiniteSpace.scattered
-- locally-half-line-implies-locally-compact: Spaces locally modelled on the half-line are locally compact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) :
    LocallyCompactSpace X :=
    TopologyByExample.LocalModels.half_compact h1
-- locally-half-line-implies-locally-orderable: Spaces locally modelled on the half-line are locally orderable
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) :
    TopologyByExample.LocallyOrderableSpace X :=
    TopologyByExample.LocallyOrderableSpace.halfLine h1
-- locally-half-line-t2-implies-functionally-hausdorff: A space that is locally a Euclidean half-line and Hausdorff is functionally Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) [T2Space X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T620 _ _ hn h1 inferInstance)
-- locally-hausdorff-locally-path-connected-implies-locally-embedded-arc-connected: Locally Hausdorff, locally path connected spaces are locally connected by embedded arcs
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyHausdorffSpace X] [LocallyPathConnectedSpace X] :
    TopologyByExample.LocallyArcConnectedSpace X :=
    TopologyByExample.EmbeddedArcs.of_local_hausdorff_path
-- locally-n-euclidean-connected-t2-implies-homogeneous: Connected Hausdorff spaces of fixed local Euclidean dimension are homogeneous
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) [PreconnectedSpace X] [T2Space X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.LocalModels.homogeneous h1
-- locally-n-euclidean-half-space-markov-rothberger-implies-hereditarily-paracompact: A space that is locally an $n$-dimensional Euclidean half-space and Markov Rothberger is hereditarily paracompact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.HereditarilyParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T592 _ _ hn h1 h2)
-- locally-n-euclidean-half-space-markov-rothberger-implies-k-rothberger: A space that is locally an $n$-dimensional Euclidean half-space and Markov Rothberger is k-Rothberger
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.CoverGames.Wins .compact .one .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T705 _ _ hn h1 h2)
-- locally-n-euclidean-half-space-ultraparacompact-implies-completely-regular: A space that is locally an $n$-dimensional Euclidean half-space and ultraparacompact is completely regular
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) [TopologyByExample.UltraparacompactSpace X] :
    CompletelyRegularSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T849 _ _ hn h1 inferInstance)
-- locally-n-euclidean-implies-locally-euclidean: A space that is locally n-Euclidean is locally Euclidean
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) :
    TopologyByExample.LocalModels.Variable false X :=
    TopologyByExample.LocalModels.Fixed.variable h1
-- locally-one-euclidean-implies-locally-connected: A locally 1-Euclidean space is locally connected
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X ℝ) :
    LocallyConnectedSpace X :=
    TopologyByExample.locallyConnectedSpace_of_charts h1
-- locally-one-euclidean-second-countable-implies-sigma-compact: A space that is locally 1-Euclidean and second countable is σ-compact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X ℝ) [SecondCountableTopology X] :
    SigmaCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T478 _ _ h1 inferInstance hn)
-- locally-orderable-gdelta-diagonal-implies-locally-metrizable: A $G_\delta$ diagonal metrizes orderable neighbourhoods
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyOrderableSpace X] (h2 : IsGδ (Set.diagonal X)) :
    TopologyByExample.LocallyMetrizableSpace X :=
    TopologyByExample.LocallyOrderableSpace.localMetricDiagonal h2
-- locally-orderable-implies-locally-hausdorff: Locally orderable spaces are locally Hausdorff
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyOrderableSpace X] :
    TopologyByExample.LocallyHausdorffSpace X :=
    TopologyByExample.LocallyOrderableSpace.locally_hausdorff
-- locally-orderable-locally-path-connected-not-has-isolated-point-implies-locally-half-line: Half-line charts in locally path connected locally orderable spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyOrderableSpace X] [LocallyPathConnectedSpace X] (h3 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)) :=
    TopologyByExample.LocallyOrderableSpace.pathHalfLine h3
-- locally-path-connected-abelian-fundamental-group-trivial-first-homology-implies-finite-fun-54: Locally path connected, Abelian fundamental group, Trivial first homology implies Finite fundamental group
example (X : Type u) [TopologicalSpace X] [LocallyPathConnectedSpace X] [TopologyByExample.AbelianFundamentalGroupSpace X] [TopologyByExample.TrivialFirstHomologySpace X] :
    TopologyByExample.FiniteFundamentalGroupSpace X :=
    TopologyByExample.FiniteT0.finiteFundamentalGroup_of_abelian_of_trivialFirstHomology
-- locally-path-connected-abelian-fundamental-group-trivial-first-homology-implies-torsion-fr-55: Locally path connected, Abelian fundamental group, Trivial first homology implies Torsion-free fundamental group
example (X : Type u) [TopologicalSpace X] [LocallyPathConnectedSpace X] [TopologyByExample.AbelianFundamentalGroupSpace X] [TopologyByExample.TrivialFirstHomologySpace X] :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X :=
    TopologyByExample.FiniteT0.torsionFreeFundamentalGroup_of_abelian_of_trivialFirstHomology
-- locally-path-connected-locally-hausdorff-implies-locally-embedded-arc-connected: Embedded arcs in small neighbourhoods
example (X : Type u) [TopologicalSpace X] [LocallyPathConnectedSpace X] [TopologyByExample.LocallyHausdorffSpace X] :
    TopologyByExample.LocallyArcConnectedSpace X :=
    TopologyByExample.local_embedded
-- locally-pseudometrizable-implies-r0: Locally pseudometrizable spaces are R₀
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyPseudoMetrizableSpace X] :
    R0Space X :=
    TopologyByExample.LocallyPseudoMetrizableSpace.r0
-- locally-pseudometrizable-t0-implies-locally-metrizable: Locally pseudometrizable T₀ spaces are locally metrizable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyPseudoMetrizableSpace X] [T0Space X] :
    TopologyByExample.LocallyMetrizableSpace X :=
    TopologyByExample.LocallyPseudoMetrizableSpace.locallyMetrizable
-- locally-relatively-compact-t0-not-empty-space-property-implies-has-closed-point: Nonempty locally relatively compact $T_0$ spaces have a closed point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyRelativelyCompactSpace X] [T0Space X] (h3 : ¬(IsEmpty X)) :
    TopologyByExample.HasClosedPoint X :=
    TopologyByExample.hasClosedPoint_of_locallyRelativelyCompact h3
-- locally-simply-connected-implies-lc-one: Locally simply connected spaces are $LC^1$
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LocalSimple (X)) :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    TopologyByExample.LocalHomotopy.one_of_simple h1
-- ma-aleph-one-compact-t2-hereditarily-separable-implies-perfectly-normal: Under $\mathsf{MA}(\aleph_1)$, hereditarily separable compact Hausdorff spaces are perfectly normal
noncomputable example := @TopologyByExample.CompactHausdorff.maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal
assert_standard_axioms TopologyByExample.CompactHausdorff.maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal
-- ma-aleph-one-compact-t2-perfectly-normal-implies-hereditarily-separable: Under $\mathsf{MA}(\aleph_1)$, perfectly normal compact Hausdorff spaces are hereditarily separable
noncomputable example := @TopologyByExample.CompactHausdorff.maAlephOne_compact_t2_perfectlyNormal_hereditarilySeparable
assert_standard_axioms TopologyByExample.CompactHausdorff.maAlephOne_compact_t2_perfectlyNormal_hereditarilySeparable
-- ma-aleph-one-linearly-orderable-ccc-implies-separable: Under $\mathsf{MA}(\aleph_1)$, ccc linearly orderable spaces are separable
noncomputable example := @TopologyByExample.CompactHausdorff.maAlephOne_compact_t2_linearlyOrderable_ccc_separable
assert_standard_axioms TopologyByExample.CompactHausdorff.maAlephOne_compact_t2_linearlyOrderable_ccc_separable
-- ma-sigma-centred-compact-t2-card-at-most-c-implies-sequentially-compact: Under $\mathsf{MA}(\sigma\text{-centred})$, compact Hausdorff spaces of cardinality at most continuum are sequentially compact
noncomputable example := @TopologyByExample.CompactHausdorff.maSigmaCentred_compact_t2_cardAtMostContinuum_seqCompact
assert_standard_axioms TopologyByExample.CompactHausdorff.maSigmaCentred_compact_t2_cardAtMostContinuum_seqCompact
-- markov-k-menger-moore-space-implies-locally-compact: A space that is Markov k-Menger and a Moore space is locally compact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .current X) [TopologyByExample.Develop.Moore X] :
    LocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T060 _ _ hn h1 inferInstance)
-- markov-k-menger-zero-dimensional-implies-strongly-collectionwise-normal: A space that is Markov k-Menger and zero-dimensional is strongly collectionwise normal
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .current X) [ZeroDimensionalSpace X] :
    TopologyByExample.StronglyCollectionwiseNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T602 _ _ h1 hn inferInstance)
-- markov-k-rothberger-implies-markov-k-menger: Markov k-Rothberger spaces are Markov k-Menger
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .current X) :
    TopologyByExample.CoverGames.Wins .compact .fin .current X :=
    TopologyByExample.CoverGames.Wins.finite h1
-- markov-menger-implies-sigma-relatively-compact: Markov Menger spaces are σ-relatively compact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .current X) :
    TopologyByExample.CoverGames.SigmaRelative X :=
    TopologyByExample.CoverGames.sigmaRelative_of_markov h1
-- markov-rothberger-implies-strategically-rothberger: Markov Rothberger spaces are strategically Rothberger
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.CoverGames.Wins .point .one .history X :=
    TopologyByExample.CoverGames.Wins.strategic h1
-- martins-axiom-aleph-one-implies-no-souslin-tree: Martin’s axiom at $\aleph_1$ excludes normal binary Souslin trees
noncomputable example := @TopologyByExample.SetTheory.not_existsBinarySouslinTree_of_maAlephOne
assert_standard_axioms TopologyByExample.SetTheory.not_existsBinarySouslinTree_of_maAlephOne
-- meta-lindelof-separable-implies-lindelof: Separable meta-Lindelöf spaces are Lindelöf
example (X : Type u) [TopologicalSpace X] [TopologyByExample.MetaLindelofSpace X] [TopologicalSpace.SeparableSpace X] :
    LindelofSpace X :=
    TopologyByExample.Refinements.lindelof_of_meta_separable
-- metacompact-collectionwise-normal-regular-implies-paracompact: The Michael–Nagami theorem
example (X : Type u) [TopologicalSpace X] [TopologyByExample.MetacompactSpace X] [TopologyByExample.CollectionwiseNormalSpace X] [RegularSpace X] :
    ParacompactSpace X :=
    TopologyByExample.Nagami.paracompact
-- metacompact-implies-countably-metacompact: Metacompact implies countably metacompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.MetacompactSpace X] :
    TopologyByExample.CountablyMetacompactSpace X :=
    inferInstance
-- metacompact-implies-meta-lindelof: Metacompact spaces are meta-Lindelöf
example (X : Type u) [TopologicalSpace X] [TopologyByExample.MetacompactSpace X] :
    TopologyByExample.MetaLindelofSpace X :=
    TopologyByExample.meta_of_metacompact
-- metric-products-normality-criterion: Stone's normality criterion for products of metrizable spaces
noncomputable example := @TopologyByExample.normalSpace_pi_iff_countable_noncompact
assert_standard_axioms TopologyByExample.normalSpace_pi_iff_countable_noncompact
-- metrizable-implies-developable: Metrizable spaces are developable
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.Develop.Developable X :=
    TopologyByExample.Develop.metric
-- metrizable-implies-locally-metrizable: Metrizable spaces are locally metrizable
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.LocallyMetrizableSpace X :=
    TopologyByExample.LocallyMetrizableSpace.of_metrizable
-- metrizable-implies-pseudometrizable: Metrizable spaces are pseudometrizable
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologicalSpace.PseudoMetrizableSpace X :=
    inferInstance
-- metrizable-strategically-menger-implies-sigma-compact: A space that is metrizable and strategically Menger is σ-compact
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .fin .history X) :
    SigmaCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T016 _ _ inferInstance hn h2)
-- metrizable-strategically-rothberger-implies-sigma-compact: A space that is metrizable and strategically Rothberger is σ-compact
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    SigmaCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T676 _ _ inferInstance hn h2)
-- metrizable-strategically-rothberger-implies-totally-path-disconnected: A space that is metrizable and strategically Rothberger is totally path disconnected
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T677 _ _ inferInstance h2 hn)
-- metrizable-strongly-choquet-implies-completely-metrizable: Complete metrizability from the strong Choquet game
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [TopologyByExample.StronglyChoquetSpace X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.StronglyChoquetSpace.completeMetric
-- metrizable-ultraparacompact-implies-ultrametrizable: Disjoint small covers give an ultrametric
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.UltrametrizableSpace X :=
    TopologyByExample.ultrametrizable_of_ultraparacompact
-- metrizable-weakly-locally-compact-implies-completely-metrizable: Weakly locally compact metrizable spaces are completely metrizable
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [WeaklyLocallyCompactSpace X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
-- misra-sparse-limit-disconnected: Disconnectedness of the sparse Misra attachment limit
noncomputable example := @TopologyByExample.MisraSparse.not_connectedSpace
assert_standard_axioms TopologyByExample.MisraSparse.not_connectedSpace
-- monotone-inverse-limit-projection-fibers: Connected fibres of monotone inverse-limit projections
noncomputable example := @TopologyByExample.SequentialInverseLimit.hasConnectedFibers_projection
assert_standard_axioms TopologyByExample.SequentialInverseLimit.hasConnectedFibers_projection
-- monotonically-normal-implies-countably-metacompact: Monotonically normal spaces are countably metacompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.MonotonicallyNormalSpace X] :
    TopologyByExample.CountablyMetacompactSpace X :=
    TopologyByExample.MonotonicallyNormalSpace.countablyMetacompact
-- monotonically-normal-implies-countably-paracompact: Monotone normality gives countable paracompactness
example (X : Type u) [TopologicalSpace X] [TopologyByExample.MonotonicallyNormalSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
    TopologyByExample.MonotoneCover.countablyParacompact
-- monotonically-normal-implies-shrinking: Monotonically normal spaces have the shrinking property
example (X : Type u) [TopologicalSpace X] [TopologyByExample.MonotonicallyNormalSpace X] :
    TopologyByExample.ShrinkingSpace X :=
    TopologyByExample.MonotoneCover.shrinking
-- monotonically-normal-implies-t1: Monotonically normal spaces are T₁
example (X : Type u) [TopologicalSpace X] [TopologyByExample.MonotonicallyNormalSpace X] :
    T1Space X :=
    TopologyByExample.t1_of_monotoneNormal
-- moore-space-implies-developable: Moore spaces are developable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Moore X] :
    TopologyByExample.Develop.Developable X :=
    TopologyByExample.Develop.developable
-- moore-space-omega-rothberger-implies-totally-path-disconnected: A space that is a Moore space and ω-Rothberger is totally path disconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Moore X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T507 _ _ inferInstance h2 hn)
-- morita-conjecture-mb: Morita's conjecture M(b)
noncomputable example := @TopologyByExample.OpenProblemTheorems.morita_M_b
assert_standard_axioms TopologyByExample.OpenProblemTheorems.morita_M_b
-- morita-conjecture-mc: Morita's conjecture M(c)
noncomputable example := @TopologyByExample.OpenProblemTheorems.morita_M_c
assert_standard_axioms TopologyByExample.OpenProblemTheorems.morita_M_c
-- multiplying-a-point-in-a-subspace-of-the-line-obstructs-arcs: Multiplying a point in a space with a continuous injection into the line obstructs arc connectedness
noncomputable example := @TopologyByExample.WithOrigins.not_injectivelyPathConnectedSpace
assert_standard_axioms TopologyByExample.WithOrigins.not_injectivelyPathConnectedSpace
-- noetherian-alexandrov-d-space-implies-finite: Noetherian Alexandrov $d$-spaces are finite
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [AlexandrovDiscrete X] [TopologyByExample.DSpace X] :
    Finite X :=
    TopologyByExample.finite_of_noetherian_of_alexandrov_of_dSpace
-- noetherian-implies-ccc: Every Noetherian space satisfies the countable chain condition
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.SizeTwoGapResolutions.countableChainCondition_of_noetherian
-- noetherian-implies-coherent: Noetherian spaces are coherent
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.CoherentSpace X :=
    TopologyByExample.coherentSpace_of_noetherianSpace
-- noetherian-quasi-sober-implies-separable: Noetherian quasi-sober spaces are separable
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [QuasiSober X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.noetherian_quasiSober_separable
-- noetherian-r1-implies-partition-topology: Noetherian $R_1$ spaces have partition topologies
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [R1Space X] :
    TopologyByExample.PartitionTopologySpace X :=
    TopologyByExample.PartitionTopologySpace.of_noetherian_r1
-- noetherian-sober-first-countable-implies-countable: Noetherian sober first-countable spaces are countable
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.SoberSpace X] [FirstCountableTopology X] :
    Countable X :=
    TopologyByExample.countable_of_noetherian_of_sober_of_firstCountable
-- noetherian-well-filtered-implies-locally-path-connected: Noetherian, Well-filtered implies Locally path connected
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.WellFilteredSpace X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.locallyPathConnectedSpace_of_noetherian_wellFiltered
-- noncompact-gluing-not-coherent: Noncompact identification obstructs coherence
noncomputable example := @TopologyByExample.EvaluationGlue.not_coherent
assert_standard_axioms TopologyByExample.EvaluationGlue.not_coherent
-- nonempty-path-connected-biconnected-implies-contractible: Nonempty path-connected biconnected spaces are contractible
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] [TopologyByExample.BiconnectedSpace X] [Nonempty X] :
    ContractibleSpace X :=
    TopologyByExample.BiconnectedSpace.contractible
-- nonempty-subsingleton-implies-admits-topological-group-structure: Every one-point space admits a topological group structure
example (X : Type u) [TopologicalSpace X] [Subsingleton X] [Nonempty X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.PolishSpaces.nonempty_subsingleton_admitsTopologicalGroupStructure
-- nonempty-subsingleton-implies-contractible: Every one-point space is contractible
example (X : Type u) [TopologicalSpace X] [Subsingleton X] [Nonempty X] :
    ContractibleSpace X :=
    TopologyByExample.PolishSpaces.nonempty_subsingleton_contractible
-- nonempty-subsingleton-implies-has-isolated-point: Every one-point space has an isolated point
example (X : Type u) [TopologicalSpace X] [Subsingleton X] [Nonempty X] :
    TopologyByExample.HasIsolatedPoint X :=
    TopologyByExample.PolishSpaces.nonempty_subsingleton_hasIsolatedPoint
-- nonempty-subsingleton-implies-real-tvs-topology: Every one-point space is a real topological vector space
example (X : Type u) [TopologicalSpace X] [Subsingleton X] (h2 : ¬(IsEmpty X)) :
    TopologyByExample.RealVectorTopologySpace X :=
    TopologyByExample.vectorTopology_of_singleton h2
-- nonempty-van-douwen-d-space-implies-has-closed-point: Every nonempty D-space has a closed point
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.VanDouwenDSpace (X)) (h2 : ¬(IsEmpty X)) :
    TopologyByExample.HasClosedPoint X :=
    Classical.byContradiction (@TopologyByExample.ForbiddenTriples.k12_3 _ _ h1 h2)
-- normal-f-space-implies-zero-set-f-space: Normal F-spaces are F-spaces in the zero-set sense
example (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.FSpace X] :
    TopologyByExample.ZeroSetFSpace X :=
    TopologyByExample.normal_fSpace_zeroSetF
-- normal-hausdorff-implies-t2: Every space that is normal Hausdorff is Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : NormalSpace X ∧ T2Space X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.NormalHausdorff.toT2 h1
-- normal-less-than-continuum-implies-dim-at-most-one: Normal spaces smaller than the continuum have dimension at most one
example (X : Type u) [TopologicalSpace X] [NormalSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    TopologyByExample.DimAtMostOneSpace X :=
    TopologyByExample.PolishSpaces.dimAtMostOne_of_normal_small h2
-- normal-real-tvs-implies-countably-paracompact: Normal real topological vector spaces are countably paracompact
example (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.RealVectorTopologySpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
    TopologyByExample.RealVectorTopologySpace.countably_paracompact
-- normal-strongly-zero-dimensional-implies-ultranormal: Normal strongly zero-dimensional spaces are ultranormal
example (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.StronglyZeroDimensionalSpace X] :
    TopologyByExample.UltranormalSpace X :=
    TopologyByExample.ultra_of_normal_strong
-- normality-countable-clopen-envelopes: Normality from countable clopen envelopes
noncomputable example := @TopologyByExample.normalSpace_of_countable_clopen_envelopes
assert_standard_axioms TopologyByExample.normalSpace_of_countable_clopen_envelopes
-- not-at-least-four-points-implies-dim-at-most-one: Spaces with at most three points have covering dimension at most one
example (X : Type u) [TopologicalSpace X] (h1 : ¬(4 ≤ Cardinal.mk X)) :
    TopologyByExample.DimAtMostOneSpace X :=
    TopologyByExample.SmallHomotopy.dimension h1
-- not-at-least-four-points-implies-torsion-free-fundamental-group: Spaces with at most three points have torsion-free fundamental groups
example (X : Type u) [TopologicalSpace X] (h1 : ¬(4 ≤ Cardinal.mk X)) :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X :=
    TopologyByExample.SmallHomotopy.torsionFree h1
-- not-at-least-four-points-zero-dimensional-implies-ultranormal: A space that has fewer than four points and is zero-dimensional is ultranormal
example (X : Type u) [TopologicalSpace X] (h1 : ¬(4 ≤ Cardinal.mk X)) [ZeroDimensionalSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T743 _ _ h1 hn inferInstance)
-- not-bihomogeneous-stonean-implies-not-weakly-locally-simply-connected: A space that is not bihomogeneous and is Stonean is not weakly locally simply connected
example (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.BihomogeneousSpace X)) (h2 : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) :
    ¬(TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T659 _ _ h1 h2 hn)
-- not-d-space-not-dispersion-free-implies-omega-menger: A space that is not a $d$-space and has a dispersion point is ω-Menger
example (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.DSpace X)) (h2 : ¬(¬ TopologyByExample.HasDispersionPoint X)) :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T228 _ _ h1 h2 hn)
-- not-dispersion-free-topological-manifold-with-boundary-implies-pseudocompact: A space that has a dispersion point and is a topological manifold with boundary is pseudocompact
example (X : Type u) [TopologicalSpace X] (h1 : ¬(¬ TopologyByExample.HasDispersionPoint X)) (h2 : TopologyByExample.LocalModels.Manifold true X) :
    TopologyByExample.PseudocompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T842 _ _ h1 hn h2)
-- not-h-space-hereditarily-connected-implies-strategically-k-menger: A space that does not admit an H-space structure and is hereditarily connected is strategically k-Menger
example (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.AdmitsHSpaceStructure X)) [TopologyByExample.HereditarilyConnectedSpace X] :
    TopologyByExample.CoverGames.Wins .compact .fin .history X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T226 _ _ h1 inferInstance hn)
-- not-has-closed-point-implies-collectionwise-hausdorff: Spaces without closed points are collectionwise Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.HasClosedPoint X)) :
    TopologyByExample.CollectionwiseHausdorffSpace X :=
    TopologyByExample.CollectionwiseHausdorffSpace.of_noClosedPoint h1
-- not-has-nontrivial-convergent-sequence-implies-alpha-1: Spaces without nontrivial convergent sequences have property $\alpha_{1}$
example (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.Alpha.Space .one X :=
    TopologyByExample.Alpha.of_no_sequence h1
-- not-strongly-connected-weakly-contractible-implies-at-least-three-points: A space that is not strongly connected and is weakly contractible has at least three points
example (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.StronglyConnectedSpace X)) (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    3 ≤ Cardinal.mk X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T210 _ _ hn h1 h2)
-- not-t1-biconnected-not-dispersion-locally-connected-implies-completely-normal: Non-T₁ biconnected locally connected spaces without a dispersion point are completely normal
example (X : Type u) [TopologicalSpace X] (h1 : ¬(T1Space X)) [TopologyByExample.BiconnectedSpace X] (h3 : ¬(TopologyByExample.HasDispersionPoint X)) [LocallyConnectedSpace X] :
    CompletelyNormalSpace X :=
    TopologyByExample.completelyNormalSpace_of_not_t1_biconnected_not_dispersion_locallyConnected h1 h3
-- not-two-pow-aleph-one-eq-c-compact-t2-card-at-most-c-implies-sequentially-compact: Under $2^{\aleph_1} > \mathfrak{c}$, compact Hausdorff spaces of cardinality at most continuum are sequentially compact
noncomputable example := @TopologyByExample.CompactHausdorff.not_two_pow_aleph_one_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
assert_standard_axioms TopologyByExample.CompactHausdorff.not_two_pow_aleph_one_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
-- not-two-pow-aleph-one-eq-c-compact-t2-ccc-completely-normal-implies-countably-tight: Under $2^{\aleph_1} > \mathfrak{c}$, completely normal ccc compact Hausdorff spaces are countably tight
noncomputable example := @TopologyByExample.CompactHausdorff.not_two_pow_aleph_one_eq_c_compact_t2_ccc_completelyNormal_countablyTight
assert_standard_axioms TopologyByExample.CompactHausdorff.not_two_pow_aleph_one_eq_c_compact_t2_ccc_completelyNormal_countablyTight
-- not-two-pow-aleph-one-eq-c-compact-t2-separable-completely-normal-implies-countably-tight: Under $2^{\aleph_1} > \mathfrak{c}$, separable completely normal compact Hausdorff spaces are countably tight
noncomputable example := @TopologyByExample.CompactHausdorff.compact_t2_separable_completelyNormal_countablyTight_of_not_two_pow_aleph_one_eq_continuum
assert_standard_axioms TopologyByExample.CompactHausdorff.compact_t2_separable_completelyNormal_countablyTight_of_not_two_pow_aleph_one_eq_continuum
-- oca-ma-refutes-nsv-tower: $\mathsf{OCA}$ and $\mathsf{MA}(\aleph_1)$ refute the existence of an NSV ccc tower
noncomputable example := @TopologyByExample.CompactHausdorff.oca_and_maAlephOne_implies_not_existsNSVTower
assert_standard_axioms TopologyByExample.CompactHausdorff.oca_and_maAlephOne_implies_not_existsNSVTower
-- omega-rothberger-ordinal-space-implies-fully-t4: A space that is ω-Rothberger and an ordinal space is fully T₄
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) [TopologyByExample.OrdinalTopologySpace X] :
    TopologyByExample.FullyT4Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T399 _ _ hn h1 inferInstance)
-- omega-rothberger-ordinal-space-implies-van-douwen-d-space: A space that is ω-Rothberger and an ordinal space is a D-space in the sense of van Douwen
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) [TopologyByExample.OrdinalTopologySpace X] :
    TopologyByExample.VanDouwenDSpace (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T235 _ _ h1 inferInstance hn)
-- omega-rothberger-sigma-connected-implies-strongly-connected: A space that is ω-Rothberger and σ-connected is strongly connected
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) [TopologyByExample.RadialMore.SigmaConnected X] :
    TopologyByExample.StronglyConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T225 _ _ h1 inferInstance hn)
-- omega-rothberger-topological-manifold-implies-scott: A space that is ω-Rothberger and a topological manifold has the Scott topology
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) (h2 : TopologyByExample.LocalModels.Manifold false X) :
    TopologyByExample.ScottTopologySpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T608 _ _ h1 hn h2)
-- omega-rothberger-topological-manifold-with-boundary-implies-c-space: A space that is ω-Rothberger and a topological manifold with boundary is a $C$-space
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) (h2 : TopologyByExample.LocalModels.Manifold true X) :
    TopologyByExample.CSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T629 _ _ hn h1 h2)
-- one-point-compactification-baire: One-point compactification preserves being a Baire space
example (X : Type u) [TopologicalSpace X] :
    ((BaireSpace X) → (BaireSpace (OnePoint X))) :=
    TopologyByExample.onePoint_baireSpace
-- one-point-compactification-cardinality-aleph-one: One-point compactification preserves cardinality $\aleph_1$
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph 1) :
    Cardinal.mk (OnePoint X) = Cardinal.aleph 1 :=
    TopologyByExample.CardinalityAlephOne.onePoint h1
-- one-point-compactification-cardinality-at-most-c: One-point compactification preserves and reflects cardinality at most continuum
example (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk (OnePoint X) ≤ Cardinal.continuum) ↔ (Cardinal.mk X ≤ Cardinal.continuum) :=
    TopologyByExample.CompactHausdorff.onePoint_cardinalityAtMostContinuum_iff
-- one-point-compactification-cardinality-less-than-c: One-point compactifications and cardinality less than $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk (OnePoint X) < Cardinal.continuum) ↔ (Cardinal.mk X < Cardinal.continuum) :=
    TopologyByExample.GapTransfers.cardinalityLessThanContinuum_onePoint_iff
-- one-point-compactification-compact: A one-point compactification is compact
example (X : Type u) [TopologicalSpace X] :
    ((CompactSpace (OnePoint X))) :=
    inferInstance
-- one-point-compactification-conditionally-complete-order: The one-point compactification of a conditionally complete linear order with a least element is the order with a greatest element added
noncomputable example := @TopologyByExample.exists_onePoint_homeomorph_withTop_of_conditionallyCompleteLinearOrderBot
assert_standard_axioms TopologyByExample.exists_onePoint_homeomorph_withTop_of_conditionallyCompleteLinearOrderBot
-- one-point-compactification-contains-beta-nat: One-point compactification preserves containing a copy of βℕ
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    TopologyByExample.ContainsBetaNat (OnePoint X) :=
    TopologyByExample.CompactHausdorff.onePoint_containsBetaNat_of_arg
-- one-point-compactification-extremally-disconnected: If a one-point compactification is extremally disconnected, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((ExtremallyDisconnected (OnePoint X)) → (ExtremallyDisconnected X)) :=
    fun _ ↦ TopologyByExample.extremallyDisconnected_of_onePoint
-- one-point-compactification-finite-cantor-bendixson-rank: Finite Cantor–Bendixson rank and the one-point compactification
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FiniteCantorBendixsonRankSpace (OnePoint X)) ↔ (TopologyByExample.FiniteCantorBendixsonRankSpace X) :=
    TopologyByExample.onePoint_finiteRank_iff
-- one-point-compactification-first-countable: If a one-point compactification is first countable, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((FirstCountableTopology (OnePoint X)) → (FirstCountableTopology X)) :=
    fun _ ↦ TopologyByExample.firstCountableTopology_of_onePoint
-- one-point-compactification-frechet-urysohn-reflection: One-point compactification reflects Fréchet–Urysohn
example (X : Type u) [TopologicalSpace X] :
    ((FrechetUrysohnSpace (OnePoint X)) → (FrechetUrysohnSpace X)) :=
    fun _ ↦ TopologyByExample.CompactHausdorff.onePoint_frechetUrysohn_reflection
-- one-point-compactification-has-nontrivial-convergent-sequence: One-point compactification preserves nontrivial convergent sequences
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasNontrivialConvergentSequence X] :
    TopologyByExample.HasNontrivialConvergentSequence (OnePoint X) :=
    TopologyByExample.CompactHausdorff.onePoint_hasNontrivialConvergentSequence_of_arg
-- one-point-compactification-locally-connected-criterion: The one-point compactification of a locally connected space is locally connected if the new point has connected neighbourhoods
noncomputable example := @TopologyByExample.locallyConnectedSpace_onePoint
assert_standard_axioms TopologyByExample.locallyConnectedSpace_onePoint
-- one-point-compactification-locally-connected: If a one-point compactification is locally connected, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((LocallyConnectedSpace (OnePoint X)) → (LocallyConnectedSpace X)) :=
    fun _ ↦ TopologyByExample.locallyConnectedSpace_of_onePoint
-- one-point-compactification-perfectly-normal: If a one-point compactification is perfectly normal, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((PerfectlyNormalSpace (OnePoint X)) → (PerfectlyNormalSpace X)) :=
    fun _ ↦ TopologyByExample.perfectlyNormalSpace_of_onePoint
-- one-point-compactification-regular-iff: The one-point compactification of a T₁ space is regular iff the space is Hausdorff and weakly locally compact
example (X : Type u) [TopologicalSpace X] :
    ((T1Space X) → (RegularSpace (OnePoint X)) → (T2Space X)) ∧ ((T1Space X) → (RegularSpace (OnePoint X)) → (WeaklyLocallyCompactSpace X)) ∧ ((T2Space X) → (WeaklyLocallyCompactSpace X) → (RegularSpace (OnePoint X))) :=
    ⟨fun _ h ↦ (TopologyByExample.regularSpace_onePoint_iff.1 h).1, fun _ h ↦ (TopologyByExample.regularSpace_onePoint_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.regularSpace_onePoint_iff.2 ⟨h₁, h₂⟩⟩
-- one-point-compactification-regular: If a one-point compactification is regular, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((RegularSpace (OnePoint X)) → (RegularSpace X)) :=
    fun _ ↦ TopologyByExample.regularSpace_of_onePoint
-- one-point-compactification-sequentially-compact: The one-point compactification of a sequentially compact space is sequentially compact
example (X : Type u) [TopologicalSpace X] [SeqCompactSpace X] :
    SeqCompactSpace (OnePoint X) :=
    TopologyByExample.seqCompactSpace_onePoint
-- one-point-compactification-torsion-homeomorphism-group: The torsion property of the homeomorphism group descends from the one-point compactification
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.TorsionHomeomorphismGroup (OnePoint X)) → (TopologyByExample.TorsionHomeomorphismGroup X)) :=
    (TopologyByExample.HomeoGroups.onePointExtension X).torsion
-- one-point-compactification-totally-separated: If a one-point compactification is totally separated, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((TotallySeparatedSpace (OnePoint X)) → (TotallySeparatedSpace X)) :=
    fun _ ↦ TopologyByExample.totallySeparatedSpace_of_onePoint
-- one-point-compactification-zero-dimensional-weakly-locally-compact: The one-point compactification of a zero-dimensional, weakly locally compact space is zero-dimensional
example (X : Type u) [TopologicalSpace X] :
    ((ZeroDimensionalSpace X) → (WeaklyLocallyCompactSpace X) → (ZeroDimensionalSpace (OnePoint X))) :=
    fun _ _ ↦ TopologyByExample.zeroDimensionalSpace_onePoint
-- open-cell-compact-engulfing: Compact engulfing in nested open cells
noncomputable example := @TopologyByExample.BrownMonotone.exists_engulfing
assert_standard_axioms TopologyByExample.BrownMonotone.exists_engulfing
-- open-components-implies-connected-quasicomponents: Spaces with open components have connected quasicomponents
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenComponents (X)) :
    TopologyByExample.ConnectedQuasicomponents X :=
    TopologyByExample.ConnectedQuasicomponents.of_openComponents h1
-- open-components-stone-space-implies-cardinality-at-most-2-to-c: A space that has open components and is a Stone space has cardinality at most $2^{\mathfrak{c}}$
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenComponents (X)) (h2 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T402 _ _ hn h1 h2)
-- open-components-stone-space-implies-torsion-homeomorphism-group: A space that has open components and is a Stone space has a torsion homeomorphism group
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenComponents (X)) (h2 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    TopologyByExample.TorsionHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T369 _ _ h1 h2 hn)
-- open-components-totally-separated-implies-locally-compact: A space that has open components and is totally separated is locally compact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenComponents (X)) [TotallySeparatedSpace X] :
    LocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T869 _ _ hn h1 inferInstance)
-- open-extension-biconnected-reflection: Biconnectedness descends from the open extension of a connected space
example (X : Type u) [TopologicalSpace X] :
    ((PreconnectedSpace X) → (TopologyByExample.BiconnectedSpace (TopologyByExample.OpenExtension X)) → (TopologyByExample.BiconnectedSpace X)) :=
    fun _ _ ↦ TopologyByExample.OpenExtension.biconnectedSpace_of_openExtension
-- open-extension-c-space: An open extension is $C$-space iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.CSpace X) :=
    TopologyByExample.OpenExtension.cSpace_iff
-- open-extension-cardinality-c: An open extension has cardinality $\mathfrak{c}$ iff the original space does
example (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk (TopologyByExample.OpenExtension X) = Cardinal.continuum) ↔ (Cardinal.mk X = Cardinal.continuum) :=
    TopologyByExample.CoreCardinalityTransfers.cardinalityContinuum_openExtension_iff
-- open-extension-completely-normal: An open extension is completely normal iff the space is
example (X : Type u) [TopologicalSpace X] :
    (CompletelyNormalSpace (TopologyByExample.OpenExtension X)) ↔ (CompletelyNormalSpace X) :=
    TopologyByExample.OpenExtension.completelyNormalSpace_iff
-- open-extension-connected: An open extension is connected
example (X : Type u) [TopologicalSpace X] :
    ((PreconnectedSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.preconnectedSpace
-- open-extension-contractible: Every open extension is contractible
example (X : Type u) [TopologicalSpace X] :
    ((ContractibleSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.GapTransfers.contractibleSpace_openExtension
-- open-extension-countable-dimensional: Countable dimension of the open extension
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableDimensionalSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.CountableDimensionalSpace X) :=
    TopologyByExample.OpenExtension.countableDimensional_iff
-- open-extension-countable-k-network: The open extension of a space with a countable k-network has a countable k-network
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableKNetwork X] :
    TopologyByExample.CountableKNetwork (TopologyByExample.OpenExtension X) :=
    TopologyByExample.SatX3.countableKNetwork_openExtension
-- open-extension-countable-pi-character: The open extension has countable π-character iff the space does
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountablePiCharacter (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.CountablePiCharacter X) :=
    TopologyByExample.CountablePiCharacter.openExtension
-- open-extension-countable-pi-weight: An open extension has countable π-weight iff the space does
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountablePiWeight (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.CountablePiWeight X) :=
    TopologyByExample.SatX3.countablePiWeight_openExtension_iff
-- open-extension-countable-tightness: Countable tightness and open extensions
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountablyTightSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.CountablyTightSpace X) :=
    TopologyByExample.OpenExtension.tightness_iff
-- open-extension-countable: An open extension is countable iff the space is
example (X : Type u) [TopologicalSpace X] :
    (Countable (TopologyByExample.OpenExtension X)) ↔ (Countable X) :=
    TopologyByExample.OpenExtension.countable_iff
-- open-extension-dispersion-point: The open extension has a dispersion point iff the space is totally disconnected
example (X : Type u) [TopologicalSpace X] :
    ((TotallyDisconnectedSpace X) → (TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension X))) ∧ ((TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension X)) → (TotallyDisconnectedSpace X)) :=
    ⟨TopologyByExample.OpenExtension.hasDispersionPoint_iff.mpr, TopologyByExample.OpenExtension.hasDispersionPoint_iff.mp⟩
-- open-extension-frechet-urysohn: The Fréchet–Urysohn property and open extensions
example (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    FrechetUrysohnSpace (TopologyByExample.OpenExtension X) :=
    TopologyByExample.OpenExtension.frechet
-- open-extension-has-focal-point: An open extension has a focal point
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasFocalPoint (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.hasFocalPoint
-- open-extension-hereditarily-paracompact-reflection: Hereditary paracompactness and open extensions
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.OpenExtension X)) → (TopologyByExample.HereditarilyParacompactSpace X)) :=
    fun _ ↦ TopologyByExample.OpenExtension.paracompact_reflect
-- open-extension-hereditarily-paracompact: An open extension preserves hereditary paracompactness
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HereditarilyParacompactSpace X) → (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.openExtension_hereditarilyParacompactSpace
-- open-extension-k2-space-reflection: Open extensions reflect compact generation
example (X : Type u) [TopologicalSpace X] :
    ((CompactlyGeneratedSpace (TopologyByExample.OpenExtension X)) → (CompactlyGeneratedSpace X)) :=
    fun h ↦ @TopologyByExample.OpenExtension.generatedBase _ _ h
-- open-extension-nonconstant-path-arc-connected: Arc connectedness with a nonconstant path passes to the open extension
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.InjectivelyPathConnectedSpace X) → (TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.OpenExtension X))) :=
    fun _ ↦ by
  by_cases h : TopologyByExample.TotallyPathDisconnectedSpace X
  · exact Or.inl h
  · exact Or.inr (TopologyByExample.OpenExtension.injectivelyPathConnectedSpace_of_not_totallyPathDisconnected h)
-- open-extension-not-closed-discrete-continuum: Open extensions have no closed discrete subset of cardinality $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] :
    ((∃ s : Set (TopologyByExample.OpenExtension X), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → False) :=
    TopologyByExample.GapTransfers.not_closedDiscreteContinuum_openExtension
-- open-extension-not-completely-metrizable: The open extension of a nonempty space is not completely metrizable
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_isCompletelyMetrizableSpace
-- open-extension-not-semiregular: The open extension of a nonempty hyperconnected space is not semiregular
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((PreirreducibleSpace X) → (TopologyByExample.SemiregularSpace (TopologyByExample.OpenExtension X)) → False) :=
    fun _ ↦ TopologyByExample.OpenExtension.not_semiregularSpace
-- open-extension-not-zero-dimensional: The open extension of a nonempty space is not zero-dimensional
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((ZeroDimensionalSpace (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_zeroDimensionalSpace
-- open-extension-paracompact: An open extension is paracompact
example (X : Type u) [TopologicalSpace X] :
    ((ParacompactSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.paracompactSpace
-- open-extension-path-connected: An open extension is path connected
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.pathPreconnectedSpace
-- open-extension-scattered: An open extension is scattered iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.ScatteredSpace X) :=
    TopologyByExample.OpenExtension.scatteredSpace_iff
-- open-extension-second-category: The open extension of a nonempty space is of second category iff the space is
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    (¬ IsMeagre (Set.univ : Set (TopologyByExample.OpenExtension X))) ↔ (¬ IsMeagre (Set.univ : Set X)) :=
    TopologyByExample.OpenExtension.not_isMeagre_univ_iff

example (X : Type u) [TopologicalSpace X] (h1 : ¬ IsMeagre (Set.univ : Set X)) :
    ¬ IsMeagre (Set.univ : Set (TopologyByExample.OpenExtension X)) :=
    TopologyByExample.OpenExtension.not_isMeagre_univ h1
-- open-extension-weakly-locally-compact: An open extension is weakly locally compact
example (X : Type u) [TopologicalSpace X] :
    ((WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.weaklyLocallyCompactSpace
-- open-orbits-abelian-compact-open-homeo-group-implies-r0: Open orbits and an abelian compact-open topological homeomorphism group imply R₀
example (X : Type u) [TopologicalSpace X] [TopologyByExample.OpenOrbitsSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] [TopologyByExample.CompactOpenHomeoGroup X] :
    R0Space X :=
    TopologyByExample.r0Space_of_openOrbits_abelian_compactOpenHomeoGroup
-- open-orbits-compact-implies-finitely-many-orbits: Compact spaces with open homeomorphism orbits have finitely many orbits
example (X : Type u) [TopologicalSpace X] [TopologyByExample.OpenOrbitsSpace X] [CompactSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    TopologyByExample.HomeoGroups.openOrbits_compact_finitelyManyOrbits
-- open-orbits-rigid-implies-subsingleton: Rigid spaces with open homeomorphism orbits have at most one point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.OpenOrbitsSpace X] [TopologyByExample.RigidSpace X] :
    Subsingleton X :=
    TopologyByExample.HomeoGroups.openOrbits_rigid_subsingleton
-- open-orbits-zero-dimensional-implies-strongly-locally-homogeneous: Zero-dimensional spaces with open homeomorphism orbits are strongly locally homogeneous
example (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] [TopologyByExample.OpenOrbitsSpace X] :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
    TopologyByExample.HomeoGroups.openOrbits_zeroDimensional_slh
-- open-path-components-connected-implies-path-connected: A space that has open path components and is connected is path connected
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [PreconnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a2_3 _ _ h1 inferInstance hn)
-- open-path-components-implies-open-components: Spaces with open path components have open components
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) :
    TopologyByExample.LocalHomotopy.OpenComponents (X) :=
    TopologyByExample.LocalHomotopy.components_of_paths h1
-- open-path-components-punctiform-implies-regular-hausdorff: A space that has open path components and is punctiform is regular Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TopologyByExample.PunctiformSpace X] :
    RegularSpace X ∧ T2Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T875 _ _ h1 inferInstance hn)
-- open-path-components-sequentially-discrete-implies-k1-hausdorff: A space that has open path components and is sequentially discrete is $k_1$-Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.CompactTests.KOneHausdorff X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T839 _ _ hn h1 inferInstance)
-- open-path-components-sequentially-discrete-implies-meta-lindelof: A space that has open path components and is sequentially discrete is meta-Lindelöf
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.MetaLindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T375 _ _ hn h1 inferInstance)
-- open-path-components-sequentially-discrete-implies-open-orbits: A space that has open path components and is sequentially discrete has open homeomorphism orbits
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.OpenOrbitsSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T428 _ _ hn h1 inferInstance)
-- open-path-components-sequentially-discrete-implies-strongly-choquet: A space that has open path components and is sequentially discrete is strongly Choquet
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.StronglyChoquetSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T555 _ _ h1 inferInstance hn)
-- open-path-components-sequentially-discrete-implies-weakly-locally-compact: A space that has open path components and is sequentially discrete is weakly locally compact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TopologyByExample.SequentiallyDiscreteSpace X] :
    WeaklyLocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T460 _ _ h1 inferInstance hn)
-- open-path-components-stone-space-implies-cozero-complemented: A space that has open path components and is a Stone space is cozero complemented
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) (h2 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    TopologyByExample.CozeroComplementedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T731 _ _ hn h1 h2)
-- open-path-components-totally-separated-implies-cozero-complemented: A space that has open path components and is totally separated is cozero complemented
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    TopologyByExample.CozeroComplementedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T184 _ _ hn h1 inferInstance)
-- open-path-components-totally-separated-implies-finite-dimensional: A space that has open path components and is totally separated is finite-dimensional
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    TopologyByExample.FiniteDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T557 _ _ hn h1 inferInstance)
-- open-path-components-totally-separated-implies-strongly-choquet: A space that has open path components and is totally separated is strongly Choquet
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    TopologyByExample.StronglyChoquetSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T231 _ _ h1 hn inferInstance)
-- open-path-components-totally-separated-implies-toronto: A space that has open path components and is totally separated is Toronto
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    TopologyByExample.TorontoSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T377 _ _ h1 hn inferInstance)
-- open-sets-meet-locally-connected: Hyperconnected spaces are locally connected
example (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] :
    LocallyConnectedSpace X :=
    TopologyByExample.locallyConnectedSpace_of_preirreducibleSpace
-- open-subsets-peano-continua-locally-arc-connected: Open subsets of Peano continua are locally arc connected
noncomputable example := @TopologyByExample.Peano.locallyInjectivelyPathConnectedSpace_open
assert_standard_axioms TopologyByExample.Peano.locallyInjectivelyPathConnectedSpace_open
-- ordered-basis-subgroup-cover: Subgroup covers in spaces with a basis of path-connected ordered sets
noncomputable example := @TopologyByExample.LocalOrderCover.subgroup_cover
assert_standard_axioms TopologyByExample.LocalOrderCover.subgroup_cover
-- ordered-charts-convex-intersections: Path-connected sets meet ordered charts in convex sets when first homology vanishes
noncomputable example := @TopologyByExample.OrderedContraction.chart_convex
assert_standard_axioms TopologyByExample.OrderedContraction.chart_convex
-- ordinal-space-density-at-most-c-implies-cardinality-at-most-c: A density bound on ordinal spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] (h2 : TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.OrdinalTopologySpace.cardinality_of_density h2
-- ordinal-space-fully-t4-implies-sigma-compact: Fully $T_4$ ordinal spaces are σ-compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] [TopologyByExample.FullyT4Space X] :
    SigmaCompactSpace X :=
    TopologyByExample.OrdinalTopologySpace.sigmaCompact
-- ordinal-space-hereditarily-realcompact-implies-countable: Hereditarily realcompact ordinal spaces are countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] [TopologyByExample.HereditarilyRealcompactSpace X] :
    Countable X :=
    TopologyByExample.OrdinalTopologySpace.countable_realcompact
-- ordinal-space-sequentially-discrete-implies-discrete: Sequentially discrete ordinal spaces are discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    DiscreteTopology X :=
    TopologyByExample.OrdinalTopologySpace.discrete
-- p-space-core-compact-implies-locally-connected: P-space, Core-compact implies Locally connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [TopologyByExample.CoreCompactSpace X] :
    LocallyConnectedSpace X :=
    TopologyByExample.CoreCompactPSpace.locallyConnectedSpace
-- p-space-implies-alpha-1: P-spaces have property $\alpha_1$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] :
    TopologyByExample.Alpha.Space .one X :=
    TopologyByExample.PSpace.alphaOne
-- p-space-locally-relatively-compact-implies-paracompact: P-space, Locally relatively compact implies Paracompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [TopologyByExample.LocallyRelativelyCompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.PSpaceParacompact.paracompactSpace
-- p-space-sequentially-compact-finite: Sequentially compact T1 P-spaces are finite
noncomputable example := @TopologyByExample.PSpace.finite_of_seqCompactSpace
assert_standard_axioms TopologyByExample.PSpace.finite_of_seqCompactSpace
-- p-space-sequentially-discrete: T1 P-spaces are sequentially discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [T1Space X] :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    TopologyByExample.PSpace.sequentiallyDiscreteSpace
-- p-space-t1-implies-anticompact: T₁ P-spaces are anticompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [T1Space X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.anticompactSpace_of_pSpace_of_t1Space
-- para-lindelof-weakly-lindelof-implies-lindelof: Weakly Lindelöf para-Lindelöf spaces are Lindelöf
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ParaLindelofSpace X] [TopologyByExample.WeaklyLindelofSpace X] :
    LindelofSpace X :=
    TopologyByExample.Refinements.lindelof_of_para_weak
-- paracompact-countable-chain-condition-implies-lindelof: Paracompact spaces satisfying the countable chain condition are Lindelöf
example (X : Type u) [TopologicalSpace X] [ParacompactSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_paracompactSpace_of_ccc h2
-- paracompact-countably-compact-implies-compact: Countably compact paracompact spaces are compact
example (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [CountablyCompactSpace X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_paracompactSpace_of_countablyCompactSpace
-- paracompact-implies-countably-paracompact: Paracompact spaces are countably paracompact
example (X : Type u) [TopologicalSpace X] [ParacompactSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
    inferInstance
-- paracompact-implies-para-lindelof: Paracompact spaces are para-Lindelöf
example (X : Type u) [TopologicalSpace X] [ParacompactSpace X] :
    TopologyByExample.ParaLindelofSpace X :=
    TopologyByExample.para_of_paracompact
-- paracompact-scattered-dispersion-point-implies-compact: Paracompact scattered spaces with a dispersion point are compact
example (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [TopologyByExample.ScatteredSpace X] [TopologyByExample.HasDispersionPoint X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_paracompactSpace_of_scatteredSpace_of_hasDispersionPoint
-- partition-topology-homogeneous-not-empty-space-property-implies-admits-topological-group-structure: A compatible group on a homogeneous partition space
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PartitionTopologySpace X] [TopologyByExample.HomogeneousSpace X] (h3 : ¬(IsEmpty X)) :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.group_of_partition h3
-- path-component-refinement-fundamental-group: Refining a path component preserves the fundamental group
noncomputable example := @TopologyByExample.LocalOrderCover.fundamental
assert_standard_axioms TopologyByExample.LocalOrderCover.fundamental
-- path-component-refinement-ordered-basis: An ordered basis for the refined path components of a locally orderable space
noncomputable example := @TopologyByExample.LocalOrderCover.orderedBasis_layer
assert_standard_axioms TopologyByExample.LocalOrderCover.orderedBasis_layer
-- path-connected-abelian-fundamental-group-trivial-first-homology-implies-simply-connected: Vanishing first homology detects simple connectivity for abelian fundamental groups
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] [TopologyByExample.AbelianFundamentalGroupSpace X] [TopologyByExample.TrivialFirstHomologySpace X] [Nonempty X] :
    SimplyConnectedSpace X :=
    TopologyByExample.simple_of_path_abelian_h1
-- path-connected-finite-torsion-free-pi1-implies-simply-connected: Nonempty path-connected spaces with finite torsion-free fundamental group are simply connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] [TopologyByExample.FiniteFundamentalGroupSpace X] [TopologyByExample.TorsionFreeFundamentalGroupSpace X] [Nonempty X] :
    SimplyConnectedSpace X :=
    TopologyByExample.CWComplexes.pathPreconnected_nonempty_finite_torsionFree_simplyConnected
-- path-connected-h-space-implies-abelian-fundamental-group: Path-connected H-spaces have abelian fundamental group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] [TopologyByExample.AdmitsHSpaceStructure X] :
    TopologyByExample.AbelianFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.pathPreconnected_admitsHSpaceStructure_abelianFundamentalGroup
-- path-connected-linearly-orderable-implies-first-countable: Path connected linearly orderable spaces are first countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    FirstCountableTopology X :=
    by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.firstCountableTopology_of_pathPreconnected_orderTopology
-- pathless-cone-compact: Uniform cones with lexicographic height and compactness
example (X : Type u) [TopologicalSpace X] :
    (CompactSpace (TopologyByExample.PathlessCone X)) ↔ (CompactSpace X) :=
    TopologyByExample.PathlessCone.compactSpace_iff
-- pathless-cone-countably-metacompact: Uniform cones with lexicographic height preserve countable metacompactness
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.CountablyMetacompactSpace X) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.PathlessCone X))) :=
    fun _ ↦ TopologyByExample.PathlessCone.countablyMetacompactSpace
-- pathless-cone-first-countable-reflection: First countability of a lexicographic cone passes to its original space
example (X : Type u) [TopologicalSpace X] :
    ((FirstCountableTopology (TopologyByExample.PathlessCone X)) → (FirstCountableTopology X)) :=
    fun h ↦ by let := h; exact TopologyByExample.PathlessCone.firstCountableTopology_of
-- pathless-cone-has-closed-point: Pathless cones have a closed point
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint (TopologyByExample.PathlessCone X))) :=
    TopologyByExample.hasClosedPoint_pathlessCone
-- pathless-cone-not-biconnected: Uniform lexicographic cones over nonempty Hausdorff spaces are not biconnected
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((T2Space X) → (TopologyByExample.BiconnectedSpace (TopologyByExample.PathlessCone X)) → False) :=
    fun h hb ↦ by let := h; exact TopologyByExample.PathlessCone.not_biconnectedSpace hb
-- pathless-cone-paths: Uniform cones with lexicographic height preserve total path disconnectedness
example (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PathlessCone X) :=
    inferInstance
-- pathless-cone-perfectly-normal-reflection: Perfectly normal uniform cones with lexicographic height have perfectly normal bases
example (X : Type u) [TopologicalSpace X] :
    ((PerfectlyNormalSpace (TopologyByExample.PathlessCone X)) → (PerfectlyNormalSpace X)) :=
    fun _ ↦ TopologyByExample.PathlessCone.perfectlyNormalSpace_of
-- pathless-cone-weakly-locally-compact-reflection: A weakly locally compact lexicographic cone has a compact original space
example (X : Type u) [TopologicalSpace X] :
    ((WeaklyLocallyCompactSpace (TopologyByExample.PathlessCone X)) → (CompactSpace X)) :=
    fun h ↦ by let := h; exact TopologyByExample.PathlessCone.compactSpace_of_weaklyLocallyCompactSpace
-- perfectly-normal-implies-cozero-complemented: Perfectly normal spaces are cozero complemented
example (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    TopologyByExample.CozeroComplementedSpace X :=
    TopologyByExample.perfectlyNormal_cozeroComplemented
-- pfa-tower-sequential: Countably tight locally compact Hausdorff spaces are sequential under PFA and the tower hypothesis
example (a1 : TopologyByExample.SetTheory.PFA) (a2 : TopologyByExample.towerNumber = Cardinal.continuum) (X : Type u) [TopologicalSpace X] [T2Space X] [LocallyCompactSpace X] [TopologyByExample.CountablyTightSpace X] :
    SequentialSpace X :=
    TopologyByExample.CompactHausdorff.sequential_of_pfa_tower_t2_weaklyLocallyCompact a1 a2
-- plane-obstructs-local-orderability: A continuous injection from the plane obstructs local orderability
noncomputable example := @TopologyByExample.LocallyOrderableSpace.not_of_plane
assert_standard_axioms TopologyByExample.LocallyOrderableSpace.not_of_plane
-- plane-open-separation-continuum: A continuum outside two disjoint plane opens
noncomputable example := @TopologyByExample.PlaneRectangle.exists_compact_connected_outside
assert_standard_axioms TopologyByExample.PlaneRectangle.exists_compact_connected_outside
-- point-star-acyclic: Acyclicity of a star of pointed copies
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.AcyclicSpace X) → (TopologyByExample.AcyclicSpace (TopologyByExample.PointStar X))) :=
    fun h ↦ by let := h; exact TopologyByExample.PointStar.acyclic
-- point-star-finitely-generated-homology-iff-acyclic: Finite generation on a star characterises acyclicity of a path connected branch
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.PathPreconnectedSpace X) → (TopologyByExample.FinitelyGeneratedHomologySpace (TopologyByExample.PointStar X)) → (TopologyByExample.AcyclicSpace X)) ∧ ((TopologyByExample.PathPreconnectedSpace X) → (TopologyByExample.AcyclicSpace X) → (TopologyByExample.FinitelyGeneratedHomologySpace (TopologyByExample.PointStar X))) :=
    ⟨fun hp ↦ by let := hp; exact TopologyByExample.PointStar.fg_iff.mp, fun hp ↦ by let := hp; exact TopologyByExample.PointStar.fg_iff.mpr⟩
-- point-star-trivial-first-homology: Trivial first homology of a star of pointed copies
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.TrivialFirstHomologySpace X) → (TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.PointStar X))) :=
    fun h ↦ by let := h; exact TopologyByExample.PointStar.trivialFirst
-- pointwise-function-space-functionally-hausdorff: The pointwise function space with a functionally Hausdorff target is functionally Hausdorff
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.FunctionallyHausdorffSpace Y) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.PointwiseFunctionSpace X Y))) :=
    TopologyByExample.PointwiseFunctionSpace.functionallyHausdorffSpace
-- pointwise-function-space-hfpp-reflects: The homeomorphism fixed-point property passes from a pointwise function space to its target
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.PointwiseFunctionSpace X Y)) → (TopologyByExample.HomeomorphismFixedPointProperty Y)) :=
    TopologyByExample.PointwiseFunctionSpace.reflectHFPP
-- pointwise-function-space-reflects-completely-regular: A completely regular pointwise function space on a nonempty domain has a completely regular target
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((CompletelyRegularSpace (TopologyByExample.PointwiseFunctionSpace X Y)) → (CompletelyRegularSpace Y)) :=
    TopologyByExample.PointwiseFunctionSpace.reflectCompletelyRegularSpace
-- pointwise-function-space-reflects-core-compact: A core-compact pointwise function space on a nonempty domain has a core-compact target
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((TopologyByExample.CoreCompactSpace (TopologyByExample.PointwiseFunctionSpace X Y)) → (TopologyByExample.CoreCompactSpace Y)) :=
    TopologyByExample.PointwiseFunctionSpace.reflectCoreCompactSpace
-- pointwise-function-space-t0: Pointwise function space into a $T_0$ space is $T_0$
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((T0Space Y) → (T0Space (TopologyByExample.PointwiseFunctionSpace X Y))) :=
    TopologyByExample.PointwiseFunctionSpace.t0Space
-- polish-cdh-cds-locally-connected-implies-locally-compact: Local compactness of locally connected Polish CDH spaces with a countable dispersion set
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] [TopologyByExample.HasCountableDispersionSet X] [LocallyConnectedSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.PolishSpaces.locallyCompact_of_polish_cdh_cds_locallyConnected
-- polish-cdh-cds-totally-path-disconnected-implies-punctiform: Punctiformity in totally path disconnected Polish CDH spaces with a countable dispersion set
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] [TopologyByExample.HasCountableDispersionSet X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.PunctiformSpace X :=
    TopologyByExample.PolishSpaces.punctiform_of_polish_cdh_cds_tpd
-- polish-implies-completely-metrizable: Every space that is Polish is completely metrizable
example (X : Type u) [TopologicalSpace X] (h1 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.PropertyCombinations.Polish.toCompletelyMetrizable h1
-- polish-implies-separable: Every space that is Polish is separable
example (X : Type u) [TopologicalSpace X] (h1 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.PropertyCombinations.Polish.toSeparable h1
-- polish-locally-compact-locally-connected-noncompact-implies-not-fpp: Noncompact locally compact locally connected Polish spaces lack the fixed-point property
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologicalSpace.SeparableSpace X] [LocallyCompactSpace X] [LocallyConnectedSpace X] (h5 : ¬(CompactSpace X)) :
    ¬(TopologyByExample.FixedPointProperty X) :=
    TopologyByExample.PolishSpaces.not_fixedPointProperty_of_locallyCompact_locallyConnected_noncompact h5
-- preconnected-between-closure: A set between a preconnected set and its closure is preconnected
noncomputable example := @IsPreconnected.subset_closure
assert_standard_axioms IsPreconnected.subset_closure
-- prime-open-filters-reflect-semilocally-simply-connected: Prime filters of open sets reflect semilocal simple connectivity on compact Hausdorff spaces
example (X : Type u) [TopologicalSpace X] :
    ((CompactSpace X) → (T2Space X) → (TopologyByExample.LocalHomotopy.SemiSimple ((TopologyByExample.OpenSpectrum X))) → (TopologyByExample.LocalHomotopy.SemiSimple (X))) :=
    @TopologyByExample.OpenSpectrum.semi X _
-- product-abelian-homeo-reflects: Product of nonempty spaces reflects abelian homeomorphism group
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.AbelianHomeomorphismGroup (X × Y)) → (TopologyByExample.AbelianHomeomorphismGroup X)) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (X × Y)) → (TopologyByExample.AbelianHomeomorphismGroup Y)) :=
    ⟨fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_abelian_reflects (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_abelian_reflects (X := X) (Y := Y)).2)⟩
-- product-acyclic-contractible-factor: Multiplying by a contractible space preserves and reflects acyclicity
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((ContractibleSpace Y) → (TopologyByExample.AcyclicSpace X) → (TopologyByExample.AcyclicSpace (X × Y))) ∧ ((ContractibleSpace Y) → (TopologyByExample.AcyclicSpace (X × Y)) → (TopologyByExample.AcyclicSpace X)) ∧ ((ContractibleSpace X) → (TopologyByExample.AcyclicSpace Y) → (TopologyByExample.AcyclicSpace (X × Y))) ∧ ((ContractibleSpace X) → (TopologyByExample.AcyclicSpace (X × Y)) → (TopologyByExample.AcyclicSpace Y)) :=
    ⟨fun hY hX ↦ (@TopologyByExample.CWComplexes.prod_acyclic_iff_of_contractible_right _ _ _ _ hY).mpr hX, fun hY hXY ↦ (@TopologyByExample.CWComplexes.prod_acyclic_iff_of_contractible_right _ _ _ _ hY).mp hXY, fun hX hY ↦ (@TopologyByExample.CWComplexes.prod_acyclic_iff_of_contractible_left _ _ _ _ hX).mpr hY, fun hX hXY ↦ (@TopologyByExample.CWComplexes.prod_acyclic_iff_of_contractible_left _ _ _ _ hX).mp hXY⟩
-- product-acyclic-reflects: Nonempty products reflect acyclicity
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.AcyclicSpace (X × Y)) → (TopologyByExample.AcyclicSpace X)) ∧ ((TopologyByExample.AcyclicSpace (X × Y)) → (TopologyByExample.AcyclicSpace Y)) :=
    TopologyByExample.CWComplexes.prod_acyclic_reflect
-- product-admits-topological-group-structure: A product of spaces admitting group structures admits a group structure
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.AdmitsTopologicalGroupStructure X] [TopologyByExample.AdmitsTopologicalGroupStructure Y] :
    TopologyByExample.AdmitsTopologicalGroupStructure (X × Y) :=
    TopologyByExample.PolishSpaces.prod_admitsTopologicalGroupStructure
-- product-alexandrov: A product of two nonempty spaces is Alexandrov iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (AlexandrovDiscrete (X × Y)) ↔ (AlexandrovDiscrete X) ∧ (AlexandrovDiscrete Y) :=
    TopologyByExample.alexandrovDiscrete_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [AlexandrovDiscrete X] [AlexandrovDiscrete Y] :
    AlexandrovDiscrete (X × Y) :=
    inferInstance
-- product-cardinality-c-left-smaller-other: A smaller nonempty factor preserves continuum cardinality in the product (left)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((Cardinal.mk X = Cardinal.continuum) → (Cardinal.mk Y < Cardinal.continuum) → (Cardinal.mk (X × Y) = Cardinal.continuum)) :=
    TopologyByExample.ExactCardinalityTransfers.prod_left_less
-- product-cardinality-less-than-c-reflects: Nonempty products reflect cardinality less than $\mathfrak{c}$
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (Cardinal.mk (X × Y) < Cardinal.continuum) ↔ (Cardinal.mk X < Cardinal.continuum) ∧ (Cardinal.mk Y < Cardinal.continuum) :=
    TopologyByExample.GapTransfers.cardinalityLessThanContinuum_prod_iff
-- product-compact-perfectly-normal-second-countable-first: Compact perfectly normal products with a second-countable first factor
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((CompactSpace X) → (T2Space X) → (PerfectlyNormalSpace X) → (CompactSpace Y) → (T2Space Y) → (PerfectlyNormalSpace Y) → (SecondCountableTopology X) → (PerfectlyNormalSpace (X × Y))) :=
    fun _ _ _ _ _ _ _ ↦ TopologyByExample.SuslinCantorCone.perfectlyNormalSpace_prod
-- product-completely-metrizable: A product of two nonempty spaces is completely metrizable iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologicalSpace.IsCompletelyMetrizableSpace (X × Y)) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace X) ∧ (TopologicalSpace.IsCompletelyMetrizableSpace Y) :=
    TopologyByExample.isCompletelyMetrizableSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace Y] :
    TopologicalSpace.IsCompletelyMetrizableSpace (X × Y) :=
    inferInstance
-- product-completely-regular: A product of two nonempty spaces is completely regular iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (CompletelyRegularSpace (X × Y)) ↔ (CompletelyRegularSpace X) ∧ (CompletelyRegularSpace Y) :=
    TopologyByExample.completelyRegularSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [CompletelyRegularSpace X] [CompletelyRegularSpace Y] :
    CompletelyRegularSpace (X × Y) :=
    inferInstance
-- product-connected-quasicomponents: Connected quasicomponents in products
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.ConnectedQuasicomponents (X × Y)) ↔ (TopologyByExample.ConnectedQuasicomponents X) ∧ (TopologyByExample.ConnectedQuasicomponents Y) :=
    TopologyByExample.ConnectedQuasicomponents.prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.ConnectedQuasicomponents X] [TopologyByExample.ConnectedQuasicomponents Y] :
    TopologyByExample.ConnectedQuasicomponents (X × Y) :=
    TopologyByExample.ConnectedQuasicomponents.prod
-- product-contains-beta-nat: A product of nonempty spaces contains a copy of βℕ if either factor does
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.ContainsBetaNat X) → (TopologyByExample.ContainsBetaNat (X × Y))) ∧ ((TopologyByExample.ContainsBetaNat Y) → (TopologyByExample.ContainsBetaNat (X × Y))) :=
    ⟨fun _ ↦ TopologyByExample.CompactHausdorff.containsBetaNat_prod_left, fun _ ↦ TopologyByExample.CompactHausdorff.containsBetaNat_prod_right⟩
-- product-countable-homeo-reflects: Product of nonempty spaces reflects countable homeomorphism group
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.CountableHomeomorphismGroup (X × Y)) → (TopologyByExample.CountableHomeomorphismGroup X)) ∧ ((TopologyByExample.CountableHomeomorphismGroup (X × Y)) → (TopologyByExample.CountableHomeomorphismGroup Y)) :=
    ⟨fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_countableHomeo_reflects (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_countableHomeo_reflects (X := X) (Y := Y)).2)⟩
-- product-countable: A product of two nonempty spaces is countable iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (Countable (X × Y)) ↔ (Countable X) ∧ (Countable Y) :=
    TopologyByExample.countable_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Countable X] [Countable Y] :
    Countable (X × Y) :=
    inferInstance
-- product-countably-compact-compact-factor: The product of a countably compact space and a compact space is countably compact
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((CountablyCompactSpace X) → (CompactSpace Y) → (CountablyCompactSpace (X × Y))) ∧ ((CompactSpace X) → (CountablyCompactSpace Y) → (CountablyCompactSpace (X × Y))) :=
    ⟨fun _ _ ↦ TopologyByExample.countablyCompactSpace_prod_of_compact_right, fun _ _ ↦ TopologyByExample.countablyCompactSpace_prod_of_compact_left⟩
-- product-countably-metacompact-second-factor: A countably metacompact product has a countably metacompact second factor if the first is nonempty
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((TopologyByExample.CountablyMetacompactSpace (X × Y)) → (TopologyByExample.CountablyMetacompactSpace Y)) :=
    TopologyByExample.countablyMetacompactSpace_of_prod_right
-- product-cozero-complemented-first-factor: Cozero complementation passes to the first factor if the second is nonempty and separable
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((TopologyByExample.CozeroComplementedSpace (X × Y)) → (TopologicalSpace.SeparableSpace Y) → (TopologyByExample.CozeroComplementedSpace X)) :=
    fun h _ ↦ TopologyByExample.CozeroComplementedSpace.fst h
-- product-density-at-most-c-first-factor: Density at most continuum passes to the first factor when the second is nonempty
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((TopologyByExample.Cardinals.density (X × Y) ≤ Cardinal.continuum) → (TopologyByExample.Cardinals.density X ≤ Cardinal.continuum)) :=
    TopologyByExample.SmallDensity.fst
-- product-density-at-most-c-second-factor: Density at most continuum passes to the second factor when the first is nonempty
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((TopologyByExample.Cardinals.density (X × Y) ≤ Cardinal.continuum) → (TopologyByExample.Cardinals.density Y ≤ Cardinal.continuum)) :=
    TopologyByExample.SmallDensity.snd
-- product-density-at-most-c: Density at most continuum is preserved by binary products
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) → (TopologyByExample.Cardinals.density Y ≤ Cardinal.continuum) → (TopologyByExample.Cardinals.density (X × Y) ≤ Cardinal.continuum)) :=
    TopologyByExample.SmallDensity.prod
-- product-dim-at-most-one-reflects: A nonempty product has dimension at most one only if both factors do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.DimAtMostOneSpace (X × Y)) → (TopologyByExample.DimAtMostOneSpace X)) ∧ ((TopologyByExample.DimAtMostOneSpace (X × Y)) → (TopologyByExample.DimAtMostOneSpace Y)) :=
    ⟨fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.prod_not_dimAtMostOne_of_left hX h, fun h ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_dimAtMostOne_of_right hY h⟩
-- product-dyadic: A product of two nonempty spaces is dyadic iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.DyadicSpace (X × Y)) ↔ (TopologyByExample.DyadicSpace X) ∧ (TopologyByExample.DyadicSpace Y) :=
    TopologyByExample.CompactHausdorff.dyadicSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.DyadicSpace X] [TopologyByExample.DyadicSpace Y] :
    TopologyByExample.DyadicSpace (X × Y) :=
    TopologyByExample.CompactHausdorff.dyadicSpace_prod
-- product-embeddable-in-euclidean-space: Products of two Euclidean subspaces embed in Euclidean space
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.EuclideanEmbeddable X) → (TopologyByExample.EuclideanEmbeddable Y) → (TopologyByExample.EuclideanEmbeddable (X × Y))) :=
    TopologyByExample.EuclideanEmbeddable.prod
-- product-first-countable-second-factor: If a product is first countable and its first factor is nonempty, its second factor is first countable
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((FirstCountableTopology (X × Y)) → (FirstCountableTopology Y)) :=
    fun _ ↦ TopologyByExample.firstCountableTopology_of_prod_right (X := X)
-- product-gdelta-diagonal-reflects: Products of nonempty spaces reflect a Gδ-diagonal
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((IsGδ (Set.diagonal (X × Y))) → (IsGδ (Set.diagonal X))) ∧ ((IsGδ (Set.diagonal (X × Y))) → (IsGδ (Set.diagonal Y))) :=
    ⟨fun h ↦ @TopologyByExample.SatX1.gdeltaDiagonal_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.SatX1.gdeltaDiagonal_of_prod_right X Y _ _ _ h⟩
-- product-has-closed-point: Products preserve having a closed point
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.HasClosedPoint X] [TopologyByExample.HasClosedPoint Y] :
    TopologyByExample.HasClosedPoint (X × Y) :=
    TopologyByExample.hasClosedPoint_prod
-- product-hereditarily-separable-second-countable: Product of a hereditarily separable space with a second-countable space is hereditarily separable
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HereditarilySeparableSpace X) → (SecondCountableTopology Y) → (TopologyByExample.HereditarilySeparableSpace (X × Y))) ∧ ((SecondCountableTopology X) → (TopologyByExample.HereditarilySeparableSpace Y) → (TopologyByExample.HereditarilySeparableSpace (X × Y))) :=
    ⟨fun _ _ ↦ TopologyByExample.CompactHausdorff.product_hereditarilySeparable_of_secondCountable_right, fun _ _ ↦ TopologyByExample.CompactHausdorff.product_hereditarilySeparable_of_secondCountable_left⟩
-- product-homogeneous: A product of homogeneous spaces is homogeneous
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.HomogeneousSpace Y] :
    TopologyByExample.HomogeneousSpace (X × Y) :=
    TopologyByExample.PolishSpaces.prod_homogeneous
-- product-indiscrete-countably-paracompact: A product with a nonempty indiscrete second factor is countably paracompact iff the first factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((IndiscreteTopology Y) → (TopologyByExample.CountablyParacompactSpace X) → (TopologyByExample.CountablyParacompactSpace (X × Y))) ∧ ((IndiscreteTopology Y) → (TopologyByExample.CountablyParacompactSpace (X × Y)) → (TopologyByExample.CountablyParacompactSpace X)) :=
    ⟨fun _ ↦ TopologyByExample.countablyParacompactSpace_prod_iff_of_indiscreteTopology.2, fun _ ↦ TopologyByExample.countablyParacompactSpace_prod_iff_of_indiscreteTopology.1⟩
-- product-indiscrete-left-completely-normal: A product with a nonempty indiscrete first factor is completely normal iff the second factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((IndiscreteTopology X) → (CompletelyNormalSpace Y) → (CompletelyNormalSpace (X × Y))) ∧ ((IndiscreteTopology X) → (CompletelyNormalSpace (X × Y)) → (CompletelyNormalSpace Y)) :=
    ⟨fun _ ↦ TopologyByExample.completelyNormalSpace_prod_iff_of_indiscreteTopology_left.2, fun _ ↦ TopologyByExample.completelyNormalSpace_prod_iff_of_indiscreteTopology_left.1⟩
-- product-indiscrete-locally-arc-connected-t1-connected: Products with an indiscrete first factor preserve local arc connectedness under T₁ connectedness
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial Y] :
    ((IndiscreteTopology X) → (T1Space Y) → (PreconnectedSpace Y) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace Y) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace (X × Y))) :=
    fun _ _ _ _ ↦ TopologyByExample.locallyInjectivelyPathConnectedSpace_indiscrete_prod_t1_preconnected
-- product-indiscrete-quasi-sober: A product with an indiscrete factor is quasi-sober if the other factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((IndiscreteTopology Y) → (QuasiSober X) → (QuasiSober (X × Y))) ∧ ((IndiscreteTopology X) → (QuasiSober Y) → (QuasiSober (X × Y))) :=
    ⟨fun _ _ ↦ TopologyByExample.SatX1.quasiSober_prod_of_indiscreteTopology, fun _ _ ↦ TopologyByExample.SatX1.quasiSober_prod_of_indiscreteTopology_left⟩
-- product-k2-hausdorff-reflects: Products of nonempty spaces reflect k₂-Hausdorff
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.CompactTests.KTwoHausdorff (X × Y)) → (TopologyByExample.CompactTests.KTwoHausdorff X)) ∧ ((TopologyByExample.CompactTests.KTwoHausdorff (X × Y)) → (TopologyByExample.CompactTests.KTwoHausdorff Y)) :=
    ⟨fun h ↦ @TopologyByExample.SatX1.kTwoHausdorff_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.SatX1.kTwoHausdorff_of_prod_right X Y _ _ _ h⟩
-- product-kc-square: A product of two nonempty spaces has a KC square iff both factors do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.KCSquare (X × Y)) ↔ (TopologyByExample.KCSquare X) ∧ (TopologyByExample.KCSquare Y) :=
    TopologyByExample.CoreProductTransfers.kcSquare_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.KCSquare X] [TopologyByExample.KCSquare Y] :
    TopologyByExample.KCSquare (X × Y) :=
    TopologyByExample.CoreProductTransfers.kcSquare_prod
-- product-lindelof-first-factor: If a product is Lindelöf and its second factor is nonempty, its first factor is Lindelöf
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((LindelofSpace (X × Y)) → (LindelofSpace X)) :=
    fun _ ↦ TopologyByExample.lindelofSpace_of_prod_left (Y := Y)
-- product-linearly-orderable-compact-factors: Products of nonempty compact spaces reflect linear orderability
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((CompactSpace X) → (∃ o : LinearOrder (X × Y), @OrderTopology (X × Y) _ o.toPreorder) → (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)) ∧ ((CompactSpace Y) → (∃ o : LinearOrder (X × Y), @OrderTopology (X × Y) _ o.toPreorder) → (∃ o : LinearOrder Y, @OrderTopology Y _ o.toPreorder)) :=
    ⟨fun h1 h ↦ by let := h1; exact TopologyByExample.CompactHausdorff.product_linearlyOrderable_left h, fun h2 h ↦ by let := h2; exact TopologyByExample.CompactHausdorff.product_linearlyOrderable_right h⟩
-- product-locally-pseudometrizable: Products of locally pseudometrizable spaces
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.LocallyPseudoMetrizableSpace (X × Y)) ↔ (TopologyByExample.LocallyPseudoMetrizableSpace X) ∧ (TopologyByExample.LocallyPseudoMetrizableSpace Y) :=
    TopologyByExample.LocallyPseudoMetrizableSpace.prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.LocallyPseudoMetrizableSpace X] [TopologyByExample.LocallyPseudoMetrizableSpace Y] :
    TopologyByExample.LocallyPseudoMetrizableSpace (X × Y) :=
    TopologyByExample.LocallyPseudoMetrizableSpace.prod
-- product-metacompact-second-factor: A metacompact product has a metacompact second factor if the first is nonempty
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((TopologyByExample.MetacompactSpace (X × Y)) → (TopologyByExample.MetacompactSpace Y)) :=
    TopologyByExample.metacompactSpace_of_prod_right
-- product-nontrivial-at-least-four-points: A product of two spaces with at least two points each has at least four points
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((Subsingleton X) ∨ (Subsingleton Y) ∨ (4 ≤ Cardinal.mk (X × Y))) :=
    TopologyByExample.SmallCardinalities.four_prod
-- product-normal-first-factor: If a product is normal and its second factor is nonempty, its first factor is normal
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((NormalSpace (X × Y)) → (NormalSpace X)) :=
    fun _ ↦ TopologyByExample.normalSpace_of_normalSpace_prod_left (Y := Y)
-- product-not-fixed-point-property-clauses: A product has the fixed-point property only if both factors do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.FixedPointProperty (X × Y)) → (TopologyByExample.FixedPointProperty X)) ∧ ((TopologyByExample.FixedPointProperty (X × Y)) → (TopologyByExample.FixedPointProperty Y)) :=
    ⟨fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.prod_not_fixedPointProperty_of_left hX h, fun h ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_fixedPointProperty_of_right hY h⟩
-- product-not-radial-non-countably-tight-convergent-sequence: Products of a non-countably-tight space with a T₁ space having a nontrivial convergent sequence are not radial
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((T1Space Y) → (TopologyByExample.HasNontrivialConvergentSequence Y) → (TopologyByExample.RadialSpace (X × Y)) → (TopologyByExample.CountablyTightSpace X)) ∧ ((T1Space X) → (TopologyByExample.HasNontrivialConvergentSequence X) → (TopologyByExample.RadialSpace (X × Y)) → (TopologyByExample.CountablyTightSpace Y)) :=
    ⟨fun h1 h2 h3 ↦ by_contra fun hct ↦ by let := h1; exact TopologyByExample.CompactHausdorff.product_not_radial_of_not_countablyTight_of_hasNontrivialConvergentSequence hct h2 h3, fun h1 h2 h3 ↦ by_contra fun hct ↦ by let := h1; exact TopologyByExample.CompactHausdorff.product_not_radial_of_not_countablyTight_of_hasNontrivialConvergentSequence hct h2 ((TopologyByExample.Homeomorph.radialSpace_iff (Homeomorph.prodComm X Y)).mp h3)⟩
-- product-not-tpd-not-embeddable-in-real-line: Product of two spaces with nonconstant paths does not embed in the real line
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.EmbeddableInRealLine (X × Y)) → (TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (TopologyByExample.TotallyPathDisconnectedSpace Y)) :=
    fun h ↦ (Classical.em (TopologyByExample.TotallyPathDisconnectedSpace X)).imp id fun hX ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_embeddableInRealLine_of_not_tpd hX hY h
-- product-p-space: Products of two P-spaces are P-spaces
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.PSpace X] [TopologyByExample.PSpace Y] :
    TopologyByExample.PSpace (X × Y) :=
    TopologyByExample.PSpace.prod
-- product-paracompact-first-factor: A paracompact product has a paracompact first factor if the second is nonempty
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((ParacompactSpace (X × Y)) → (ParacompactSpace X)) :=
    TopologyByExample.paracompactSpace_of_paracompactSpace_prod_left
-- product-path-connected: A product of two nonempty spaces is path connected iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.PathPreconnectedSpace (X × Y)) ↔ (TopologyByExample.PathPreconnectedSpace X) ∧ (TopologyByExample.PathPreconnectedSpace Y) :=
    TopologyByExample.pathPreconnectedSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.PathPreconnectedSpace X] [TopologyByExample.PathPreconnectedSpace Y] :
    TopologyByExample.PathPreconnectedSpace (X × Y) :=
    inferInstance
-- product-proximal: Products of two proximal spaces are proximal
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.ProximalSpace X) → (TopologyByExample.ProximalSpace Y) → (TopologyByExample.ProximalSpace (X × Y))) :=
    TopologyByExample.ProximalSpace.prod
-- product-pseudocompact-second-factor: If a product is pseudocompact and its first factor is nonempty, its second factor is pseudocompact
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((TopologyByExample.PseudocompactSpace (X × Y)) → (TopologyByExample.PseudocompactSpace Y)) :=
    fun _ ↦ TopologyByExample.pseudocompactSpace_of_prod_right (X := X)
-- product-radial-factors: Products of nonempty spaces reflect radiality
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.RadialSpace (X × Y)) → (TopologyByExample.RadialSpace X)) ∧ ((TopologyByExample.RadialSpace (X × Y)) → (TopologyByExample.RadialSpace Y)) :=
    ⟨fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.product_radial_left (Y := Y), fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.product_radial_right (X := X)⟩
-- product-realcompact: Products of two realcompact spaces are realcompact
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.RealcompactSpace X] [TopologyByExample.RealcompactSpace Y] :
    TopologyByExample.RealcompactSpace (X × Y) :=
    inferInstance
-- product-second-countable: A product of two second countable spaces is second countable
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [SecondCountableTopology X] [SecondCountableTopology Y] :
    SecondCountableTopology (X × Y) :=
    inferInstance
-- product-semimetrizable-reflects: Products of nonempty spaces reflect semimetrizability
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.Develop.Semi (X × Y)) → (TopologyByExample.Develop.Semi X)) ∧ ((TopologyByExample.Develop.Semi (X × Y)) → (TopologyByExample.Develop.Semi Y)) :=
    ⟨fun h ↦ @TopologyByExample.SatX1.semi_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.SatX1.semi_of_prod_right X Y _ _ _ h⟩
-- product-semimetrizable: A product of two semimetrizable spaces is semimetrizable
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.Develop.Semi X] [TopologyByExample.Develop.Semi Y] :
    TopologyByExample.Develop.Semi (X × Y) :=
    TopologyByExample.SatX1.semi_prod
-- product-semiregular-reflection: Semiregularity reflected by products
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.SemiregularSpace (X × Y)) → (TopologyByExample.SemiregularSpace X)) ∧ ((TopologyByExample.SemiregularSpace (X × Y)) → (TopologyByExample.SemiregularSpace Y)) :=
    ⟨fun _ ↦ (TopologyByExample.Factors.Product.semiregular (X := X) (Y := Y)).1, fun _ ↦ (TopologyByExample.Factors.Product.semiregular (X := X) (Y := Y)).2⟩
-- product-separable: A product of two separable spaces is separable
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace.SeparableSpace X] [TopologicalSpace.SeparableSpace Y] :
    TopologicalSpace.SeparableSpace (X × Y) :=
    inferInstance
-- product-sequential-factors: Product reflects sequentiality to nonempty factors
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((SequentialSpace (X × Y)) → (SequentialSpace X)) ∧ ((SequentialSpace (X × Y)) → (SequentialSpace Y)) :=
    ⟨fun _ ↦ TopologyByExample.CompactHausdorff.product_sequential_left (Y := Y), fun _ ↦ TopologyByExample.CompactHausdorff.product_sequential_right (X := X)⟩
-- product-sigma-locally-finite-network: Products preserve $\sigma$-locally finite networks
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.SigmaLocallyFiniteNetwork X] [TopologyByExample.SigmaLocallyFiniteNetwork Y] :
    TopologyByExample.SigmaLocallyFiniteNetwork (X × Y) :=
    TopologyByExample.NetworkPairs.prod
-- product-slh-discrete: Product of a discrete space with a strongly locally homogeneous space is strongly locally homogeneous
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((DiscreteTopology X) → (TopologyByExample.StronglyLocallyHomogeneousSpace Y) → (TopologyByExample.StronglyLocallyHomogeneousSpace (X × Y))) ∧ ((TopologyByExample.StronglyLocallyHomogeneousSpace X) → (DiscreteTopology Y) → (TopologyByExample.StronglyLocallyHomogeneousSpace (X × Y))) :=
    ⟨fun hd hs ↦ by let _ := hd; let _ := hs; exact TopologyByExample.HomeoGroups.prod_slh_of_discrete_left, fun hs hd ↦ by let _ := hs; let _ := hd; exact TopologyByExample.HomeoGroups.prod_slh_of_discrete_right⟩
-- product-strongly-connected: A product of two nonempty spaces is strongly connected iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.StronglyConnectedSpace (X × Y)) ↔ (TopologyByExample.StronglyConnectedSpace X) ∧ (TopologyByExample.StronglyConnectedSpace Y) :=
    TopologyByExample.stronglyConnectedSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.StronglyConnectedSpace X] [TopologyByExample.StronglyConnectedSpace Y] :
    TopologyByExample.StronglyConnectedSpace (X × Y) :=
    inferInstance
-- product-submetrizable: Submetrizability and products
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.SubmetrizableSpace (X × Y)) ↔ (TopologyByExample.SubmetrizableSpace X) ∧ (TopologyByExample.SubmetrizableSpace Y) :=
    TopologyByExample.Factors.Product.submetric_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.SubmetrizableSpace X] [TopologyByExample.SubmetrizableSpace Y] :
    TopologyByExample.SubmetrizableSpace (X × Y) :=
    TopologyByExample.Factors.Product.submetric
-- product-t1: A product of two nonempty spaces is T₁ iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (T1Space (X × Y)) ↔ (T1Space X) ∧ (T1Space Y) :=
    TopologyByExample.t1Space_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [T1Space X] [T1Space Y] :
    T1Space (X × Y) :=
    inferInstance
-- product-t2: A product of two nonempty spaces is Hausdorff iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (T2Space (X × Y)) ↔ (T2Space X) ∧ (T2Space Y) :=
    TopologyByExample.t2Space_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [T2Space X] [T2Space Y] :
    T2Space (X × Y) :=
    inferInstance
-- product-torsion-homeo-reflects: Product of nonempty spaces reflects torsion homeomorphism group
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.TorsionHomeomorphismGroup (X × Y)) → (TopologyByExample.TorsionHomeomorphismGroup X)) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (X × Y)) → (TopologyByExample.TorsionHomeomorphismGroup Y)) :=
    ⟨fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_torsion_reflects (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_torsion_reflects (X := X) (Y := Y)).2)⟩
-- product-totally-path-disconnected: A product of two nonempty spaces is totally path disconnected iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.TotallyPathDisconnectedSpace (X × Y)) ↔ (TopologyByExample.TotallyPathDisconnectedSpace X) ∧ (TopologyByExample.TotallyPathDisconnectedSpace Y) :=
    TopologyByExample.totallyPathDisconnectedSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.TotallyPathDisconnectedSpace X] [TopologyByExample.TotallyPathDisconnectedSpace Y] :
    TopologyByExample.TotallyPathDisconnectedSpace (X × Y) :=
    inferInstance
-- product-totally-separated: A product of two nonempty spaces is totally separated iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TotallySeparatedSpace (X × Y)) ↔ (TotallySeparatedSpace X) ∧ (TotallySeparatedSpace Y) :=
    TopologyByExample.totallySeparatedSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TotallySeparatedSpace X] [TotallySeparatedSpace Y] :
    TotallySeparatedSpace (X × Y) :=
    inferInstance
-- product-unique-sequential-limits: Unique sequential limits in products
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.UniqueSequentialLimitsSpace (X × Y)) ↔ (TopologyByExample.UniqueSequentialLimitsSpace X) ∧ (TopologyByExample.UniqueSequentialLimitsSpace Y) :=
    TopologyByExample.Factors.Product.unique_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.UniqueSequentialLimitsSpace X] [TopologyByExample.UniqueSequentialLimitsSpace Y] :
    TopologyByExample.UniqueSequentialLimitsSpace (X × Y) :=
    TopologyByExample.Factors.Product.unique
-- product-weakly-infinite-dimensional-reflects: A nonempty product is weakly infinite-dimensional only if both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.WeaklyInfiniteDimensionalSpace (X × Y)) → (TopologyByExample.WeaklyInfiniteDimensionalSpace X)) ∧ ((TopologyByExample.WeaklyInfiniteDimensionalSpace (X × Y)) → (TopologyByExample.WeaklyInfiniteDimensionalSpace Y)) :=
    ⟨fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.prod_not_weaklyInfiniteDimensional_of_left hX h, fun h ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_weaklyInfiniteDimensional_of_right hY h⟩
-- product-with-discrete-first-factor-completely-normal: A product with a nonempty discrete first factor is completely normal iff the second factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((DiscreteTopology X) → (CompletelyNormalSpace Y) → (CompletelyNormalSpace (X × Y))) ∧ ((DiscreteTopology X) → (CompletelyNormalSpace (X × Y)) → (CompletelyNormalSpace Y)) :=
    ⟨fun _ ↦ TopologyByExample.completelyNormalSpace_prod_iff_of_discreteTopology_left.2, fun _ ↦ TopologyByExample.completelyNormalSpace_prod_iff_of_discreteTopology_left.1⟩
-- product-with-discrete-second-factor-paracompact: A product with a nonempty discrete second factor is paracompact iff the first factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((DiscreteTopology Y) → (ParacompactSpace X) → (ParacompactSpace (X × Y))) ∧ ((DiscreteTopology Y) → (ParacompactSpace (X × Y)) → (ParacompactSpace X)) :=
    ⟨fun _ ↦ TopologyByExample.paracompactSpace_prod_iff_of_discreteTopology_right.2, fun _ ↦ TopologyByExample.paracompactSpace_prod_iff_of_discreteTopology_right.1⟩
-- product-with-discrete-second-factor-perfectly-normal: A product with a nonempty discrete second factor is perfectly normal iff the first factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((DiscreteTopology Y) → (PerfectlyNormalSpace X) → (PerfectlyNormalSpace (X × Y))) ∧ ((DiscreteTopology Y) → (PerfectlyNormalSpace (X × Y)) → (PerfectlyNormalSpace X)) :=
    ⟨fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_discreteTopology_right.2, fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_discreteTopology_right.1⟩
-- product-with-discrete-second-factor-semiregular: A product with a nonempty discrete second factor is semiregular iff the first factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((DiscreteTopology Y) → (TopologyByExample.SemiregularSpace X) → (TopologyByExample.SemiregularSpace (X × Y))) ∧ ((DiscreteTopology Y) → (TopologyByExample.SemiregularSpace (X × Y)) → (TopologyByExample.SemiregularSpace X)) :=
    ⟨fun _ ↦ TopologyByExample.semiregularSpace_prod_iff_of_discreteTopology_right.2, fun _ ↦ TopologyByExample.semiregularSpace_prod_iff_of_discreteTopology_right.1⟩
-- proximal-diagonal-cover: Locally finite covers for diagonal neighbourhoods in proximal spaces
noncomputable example := @TopologyByExample.ProximalSpace.diagonal_cover
assert_standard_axioms TopologyByExample.ProximalSpace.diagonal_cover
-- proximal-symmetrizable-implies-well-based: A space that is proximal and symmetrizable is well-based
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ProximalSpace X] [TopologyByExample.Develop.Symmetrizable X] :
    TopologyByExample.RadialMore.WellBased X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T391 _ _ inferInstance inferInstance hn)
-- proximal-t0-implies-strongly-kc: Proximal $T_0$ spaces are strongly KC
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ProximalSpace X] [T0Space X] :
    TopologyByExample.StronglyKCSpace X :=
    TopologyByExample.SatA.proximal_t0_stronglyKC
-- pseudocompact-open-orbits-implies-finitely-many-orbits: A space that is pseudocompact and has open homeomorphism orbits has finitely many homeomorphism orbits
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PseudocompactSpace X] [TopologyByExample.OpenOrbitsSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.s12_1 _ _ inferInstance inferInstance hn)
-- pseudometrizable-implies-developable: Every pseudometrizable space is developable
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.Develop.Developable X :=
    TopologyByExample.Develop.pseudometric
-- pseudometrizable-implies-locally-pseudometrizable: Pseudometrizable spaces are locally pseudometrizable
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.LocallyPseudoMetrizableSpace X :=
    TopologyByExample.LocallyPseudoMetrizableSpace.of_pseudoMetrizable
-- pseudometrizable-implies-proximal: Pseudometrizable spaces are proximal
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.ProximalSpace X :=
    TopologyByExample.ProximalSpace.of_pseudometrizable
-- pseudometrizable-implies-regular: Pseudometrizable spaces are regular
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    RegularSpace X :=
    inferInstance
-- pseudometrizable-k-menger-implies-hemicompact: A space that is pseudometrizable and k-Menger is hemicompact
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] (h2 : TopologyByExample.CoverGames.Wins .compact .fin .sequence X) :
    TopologyByExample.CompactTests.Hemicompact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k11_1 _ _ inferInstance h2 hn)
-- pseudometrizable-strategically-k-menger-implies-locally-compact: A space that is pseudometrizable and strategically k-Menger is locally compact
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] (h2 : TopologyByExample.CoverGames.Wins .compact .fin .history X) :
    LocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T854 _ _ hn inferInstance h2)
-- pseudometrizable-weakly-lindelof-implies-second-countable: A space that is pseudometrizable and weakly Lindelöf is second countable
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] [TopologyByExample.WeaklyLindelofSpace X] :
    SecondCountableTopology X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T085 _ _ inferInstance hn inferInstance)
-- pseudonormal-countable-extent-implies-collectionwise-hausdorff: Pseudonormal spaces of countable extent are collectionwise Hausdorff
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PseudonormalSpace X] (h2 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    TopologyByExample.CollectionwiseHausdorffSpace X :=
    TopologyByExample.CollectionwiseHausdorffSpace.of_pseudonormal h2
-- pseudoradial-sequentially-discrete-implies-countable-sets-closed: Countable subsets of pseudoradial sequentially discrete spaces are closed
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.Pseudo X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.CountableSetsClosed X :=
    TopologyByExample.countableSetsClosed_of_pseudo
-- punctiform-semilocally-contractible-implies-alpha-3: A space that is punctiform and semilocally contractible is $\alpha_{3}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.SemiContractible (X)) :
    TopologyByExample.Alpha.Space .three X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T065 _ _ hn inferInstance h2)
-- punctiform-semilocally-contractible-implies-coherent: A space that is punctiform and semilocally contractible is coherent
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.SemiContractible (X)) :
    TopologyByExample.CoherentSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T084 _ _ hn inferInstance h2)
-- punctiform-weakly-contractible-implies-abelian-homeomorphism-group: A space that is punctiform and weakly contractible has an abelian homeomorphism group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.AbelianHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T367 _ _ hn inferInstance h2)
-- punctiform-weakly-locally-contractible-implies-regular-hausdorff: A space that is punctiform and weakly locally contractible is regular Hausdorff
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    RegularSpace X ∧ T2Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T643 _ _ inferInstance hn h2)
-- punctiform-weakly-locally-simply-connected-implies-alpha-4: A space that is punctiform and weakly locally simply connected is $\alpha_{4}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.Alpha.Space .four X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T355 _ _ hn inferInstance h2)
-- punctiform-weakly-locally-simply-connected-implies-countably-paracompact: A space that is punctiform and weakly locally simply connected is countably paracompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.CountablyParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T420 _ _ hn inferInstance h2)
-- quasi-sober-alexandrov-noetherian-implies-finitely-many-open-sets: Quasi-sober Noetherian Alexandrov spaces have finitely many open sets
example (X : Type u) [TopologicalSpace X] [QuasiSober X] [AlexandrovDiscrete X] [TopologicalSpace.NoetherianSpace X] :
    Finite (TopologicalSpace.Opens X) :=
    TopologyByExample.finite_opens_of_quasiSober_alexandrov_noetherian
-- quasi-sober-hyperconnected-r0-implies-indiscrete: Quasi-sober hyperconnected $R_0$ spaces are indiscrete
example (X : Type u) [TopologicalSpace X] [QuasiSober X] [PreirreducibleSpace X] [R0Space X] :
    IndiscreteTopology X :=
    TopologyByExample.indiscrete_of_quasiSober_preirreducible_r0
-- r1-hereditarily-paracompact-implies-hereditarily-collectionwise-normal: Hereditarily paracompact $R_1$ spaces are hereditarily collectionwise normal
example (X : Type u) [TopologicalSpace X] [R1Space X] [TopologyByExample.HereditarilyParacompactSpace X] :
    TopologyByExample.HereditarilyCollectionwiseNormalSpace X :=
    TopologyByExample.hereditaryCollectionwise_of_r1_hereditaryParacompact
-- r1-implies-quasi-sober: Every $R_1$ space is quasi-sober
example (X : Type u) [TopologicalSpace X] [R1Space X] :
    QuasiSober X :=
    inferInstance
-- r1-paracompact-implies-fully-t4: Paracompact $R_1$ spaces are fully T₄
example (X : Type u) [TopologicalSpace X] [R1Space X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4_of_r1_paracompact
-- radial-compact-t2-implies-sequentially-compact: Radial compact Hausdorff spaces are sequentially compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialSpace X] [CompactSpace X] [T2Space X] :
    SeqCompactSpace X :=
    TopologyByExample.CompactHausdorff.radial_compact_t2_seqCompact
-- radial-countable-tightness-implies-frechet-urysohn: Countably tight radial spaces are Fréchet–Urysohn
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialSpace X] [TopologyByExample.CountablyTightSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.radial_countablyTight_frechetUrysohn
-- radial-sequentially-discrete-implies-countable-dense-homogeneous: Radial sequentially discrete spaces are countable dense homogeneous
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    TopologyByExample.radial_sequentiallyDiscrete_countableDenseHomogeneous
-- rationally-acyclic-implies-not-euler-characteristic-zero: Rationally acyclic spaces do not have Euler characteristic zero
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RationallyAcyclicSpace X] :
    ¬(TopologyByExample.EulerCharacteristicZeroSpace X) :=
    TopologyByExample.CWComplexes.rationallyAcyclic_not_eulerCharacteristicZero
-- rationally-acyclic-implies-path-connected: Rationally acyclic spaces are path connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RationallyAcyclicSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    TopologyByExample.SatH.pathPreconnected_of_rationallyAcyclic
-- real-embedded-continuum-is-arc: A nondegenerate continuum embedded in the line is an arc
noncomputable example := @TopologyByExample.exists_homeomorph_unitInterval_of_injective_real
assert_standard_axioms TopologyByExample.exists_homeomorph_unitInterval_of_injective_real
-- real-intervals-imply-local-arc-connectedness: Real intervals give local arc connectedness in the order topology
noncomputable example := @TopologyByExample.locallyInjectivelyPathConnectedSpace_of_intervals
assert_standard_axioms TopologyByExample.locallyInjectivelyPathConnectedSpace_of_intervals
-- real-tvs-topology-implies-contractible: Spaces with a real TVS topology are contractible
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RealVectorTopologySpace X] :
    ContractibleSpace X :=
    TopologyByExample.contractible_of_vector
-- realcompact-implies-dieudonne-complete: Realcompact spaces are Dieudonné complete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] :
    TopologyByExample.DieudonneCompleteSpace X :=
    TopologyByExample.dieudonneComplete_of_realcompact
-- realcompact-products: Arbitrary products of realcompact spaces are realcompact
noncomputable example := @TopologyByExample.RealcompactSpace.pi
assert_standard_axioms TopologyByExample.RealcompactSpace.pi
-- realcompact-sequentially-compact-implies-omega-lindelof: A space that is realcompact and sequentially compact is ω-Lindelöf
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] [SeqCompactSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T156 _ _ hn inferInstance inferInstance)
-- rearrangement-number-ge-non-meager: The rearrangement number is at least the uniformity of the meagre ideal
noncomputable example := @TopologyByExample.RearrangementNumber.nonM_le_rr
assert_standard_axioms TopologyByExample.RearrangementNumber.nonM_le_rr
-- regular-first-countable-sigma-locally-finite-k-network-implies-pseudometrizable: Pseudometrization by a locally finite sequence of network families
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [FirstCountableTopology X] [TopologyByExample.SigmaLocallyFiniteKNetwork X] :
    TopologicalSpace.PseudoMetrizableSpace X :=
    TopologyByExample.NetworkMetric.pseudo
-- regular-hausdorff-countable-k-network-implies-aleph-zero-space: Every regular Hausdorff space with a countable $k$-network is an $\aleph_0$-space
example (X : Type u) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) [TopologyByExample.CountableKNetwork X] :
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X :=
    TopologyByExample.Networks.AlephZero.intro h1
-- regular-k-omega-1-space-implies-hemicompact: Regular $k_{\omega,1}$-spaces are hemicompact
example (X : Type u) [TopologicalSpace X] [RegularSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    TopologyByExample.CompactTests.Hemicompact X :=
    TopologyByExample.SatA.regular_omega_hemicompact h2
-- regular-lindelof-implies-paracompact: Regular Lindelöf spaces are paracompact
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [LindelofSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_regularSpace_of_lindelofSpace
-- regular-lindelof-implies-strongly-paracompact: Regular Lindelöf spaces are strongly paracompact
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [LindelofSpace X] :
    TopologyByExample.StronglyParacompactSpace X :=
    TopologyByExample.SatV1.stronglyParacompactSpace_of_regular_lindelof
-- regular-markov-k-menger-implies-hemicompact: Regular Markov $k$-Menger spaces are hemicompact
example (X : Type u) [TopologicalSpace X] [RegularSpace X] (h2 : TopologyByExample.CoverGames.Wins .compact .fin .current X) :
    TopologyByExample.CompactTests.Hemicompact X :=
    TopologyByExample.CoverGames.hemi_of_regular_markovK h2
-- regular-path-connected-locally-arc-connected-implies-arc-connected: Regular path connected locally arc connected spaces are arc connected
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.PathPreconnectedSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] :
    TopologyByExample.InjectivelyPathConnectedSpace X :=
    TopologyByExample.injectivelyPathConnectedSpace_of_regular_pathPreconnected_locally
-- regular-scattered-torsion-homeo-implies-finite: Regular scattered spaces with a torsion homeomorphism group are finite
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.ScatteredSpace X] [TopologyByExample.TorsionHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.regular_scattered_torsion_finite
-- regular-sigma-locally-finite-base-implies-countably-paracompact: Regular spaces with a σ-locally finite base are countably paracompact
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    TopologyByExample.CountablyParacompactSpace X :=
    TopologyByExample.countablyParacompactSpace_of_regularSpace_of_sigmaLocallyFiniteBase
-- regular-t0-sigma-locally-finite-base-implies-metrizable: Nagata–Smirnov metrization theorem
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [T0Space X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.metrizableSpace_of_sigmaLocallyFiniteBase
-- regular-weakly-locally-compact-implies-baire: Weakly locally compact regular spaces are Baire spaces
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [WeaklyLocallyCompactSpace X] :
    BaireSpace X :=
    TopologyByExample.baireSpace_of_regularSpace_of_weaklyLocallyCompactSpace
-- retract-abelian-fundamental-group: Abelian fundamental groups pass to retracts
noncomputable example := @TopologyByExample.abelianFundamentalGroupSpace_of_retract
assert_standard_axioms TopologyByExample.abelianFundamentalGroupSpace_of_retract
-- retract-k1: Compact coherence of retracts
noncomputable example := @TopologyByExample.CompactTests.coherent_retract
assert_standard_axioms TopologyByExample.CompactTests.coherent_retract
-- retract-normal: A retract of a normal space is normal
noncomputable example := @TopologyByExample.normalSpace_of_leftInverse
assert_standard_axioms TopologyByExample.normalSpace_of_leftInverse
-- retract-strongly-zero-dimensional: Strong zero-dimensionality passes to retracts
noncomputable example := @TopologyByExample.StronglyZeroDimensionalSpace.of_retract
assert_standard_axioms TopologyByExample.StronglyZeroDimensionalSpace.of_retract
-- rigid-implies-finite-homeomorphism-group: Rigid spaces have a finite homeomorphism group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RigidSpace X] :
    TopologyByExample.FiniteHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.rigid_finiteHomeomorphismGroup
-- rigid-not-hfpp-implies-subsingleton: Rigid spaces failing the homeomorphism fixed-point property have at most one point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RigidSpace X] (h2 : ¬(TopologyByExample.HomeomorphismFixedPointProperty X)) :
    Subsingleton X :=
    TopologyByExample.HomeoGroups.rigid_not_hfpp_subsingleton h2
-- rigid-retraction: Every nonempty separable Hausdorff space is a closed retract of a rigid space
noncomputable example := @TopologyByExample.RigidRetraction.rigid_retraction
assert_standard_axioms TopologyByExample.RigidRetraction.rigid_retraction
-- rothberger-topological-manifold-with-boundary-implies-countable: A space that is Rothberger and a topological manifold with boundary is countable
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .sequence X) (h2 : TopologyByExample.LocalModels.Manifold true X) :
    Countable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T848 _ _ hn h1 h2)
-- same-closures-connected: A topology in which open sets have the same closures as in a connected topology is connected
noncomputable example := @TopologyByExample.preconnectedSpace_of_closure_eq
assert_standard_axioms TopologyByExample.preconnectedSpace_of_closure_eq
-- scattered-anticompact-implies-compact-open-homeo-group: Scattered anticompact spaces have a compact-open topological homeomorphism group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologyByExample.AnticompactSpace X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.HomeoGroups.scattered_anticompact_compactOpenHomeoGroup
-- scattered-finitely-many-orbits-implies-finite-cantor-bendixson-rank: Scattered spaces with finitely many orbits have finite Cantor–Bendixson rank
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologyByExample.FinitelyManyOrbitsSpace X] :
    TopologyByExample.FiniteCantorBendixsonRankSpace X :=
    TopologyByExample.finiteCantorBendixsonRankSpace_of_scattered_finitelyManyOrbits
-- scattered-open-orbits-implies-discrete: Scattered spaces with open homeomorphism orbits are discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologyByExample.OpenOrbitsSpace X] :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_scattered_openOrbits
-- scattered-second-countable-implies-sigma-compact: Second countable scattered spaces are σ-compact
example (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] [TopologyByExample.ScatteredSpace X] :
    SigmaCompactSpace X :=
    TopologyByExample.PolishSpaces.scattered_secondCountable_sigmaCompact
-- scattered-t1-implies-totally-disconnected: Scattered T₁ spaces are totally disconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [T1Space X] :
    TotallyDisconnectedSpace X :=
    inferInstance
-- scattered-t1-rigid-implies-discrete: Scattered T1 rigid spaces are discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [T1Space X] [TopologyByExample.RigidSpace X] :
    DiscreteTopology X :=
    TopologyByExample.PolishSpaces.scattered_t1_rigid_discrete
-- scattered-tightness-pi-character: Countable tightness gives countable $\pi$-character in scattered spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologyByExample.CountablyTightSpace X] :
    TopologyByExample.CountablePiCharacter X :=
    TopologyByExample.Cardinals.Standard.countablePiCharacter_of_scattered
-- scott-implies-basically-disconnected: Spaces with the Scott topology are basically disconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScottTopologySpace X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
    TopologyByExample.SatF.basicallyDisconnected_of_scott
-- scott-implies-locally-path-connected: The Scott topology is locally path connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScottTopologySpace X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.ScottTopologySpace.locallyPathConnected
-- scott-implies-open-components: Spaces with the Scott topology have open components
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScottTopologySpace X] :
    TopologyByExample.LocalHomotopy.OpenComponents (X) :=
    TopologyByExample.SatF.openComponents_of_scott
-- second-countable-countable-r0-implies-developable: A development from a countable list of basic neighbourhoods
example (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] [Countable X] [R0Space X] :
    TopologyByExample.Develop.Developable X :=
    TopologyByExample.developable_of_countable
-- second-countable-homogeneous-totally-separated-torsion-implies-countable: Second-countable homogeneous totally separated spaces with a torsion homeomorphism group are countable
example (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] [TopologyByExample.HomogeneousSpace X] [TotallySeparatedSpace X] [TopologyByExample.TorsionHomeomorphismGroup X] :
    Countable X :=
    TopologyByExample.HomeoGroups.LongCycles.countable_of_torsion
-- second-countable-implies-k-lindelof: A space that is second countable is k-Lindelöf
example (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologyByExample.CoverGames.CountableSubcover .compact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k4_1 _ _ inferInstance hn)
-- second-countable-implies-sigma-locally-finite-base: Second countable spaces have a σ-locally finite base
example (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
    inferInstance
-- second-countable-t0-cardinal-upper-bound: A cardinal upper bound from a countable base
noncomputable example := @TopologyByExample.cardinal_mk_le_continuum_of_secondCountable_t0
assert_standard_axioms TopologyByExample.cardinal_mk_le_continuum_of_secondCountable_t0
-- second-countable-t2-sigma-compact-implies-developable: Second-countable Hausdorff $\sigma$-compact spaces are developable
example (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] [T2Space X] [SigmaCompactSpace X] :
    TopologyByExample.Develop.Developable X :=
    TopologyByExample.Develop.sigma
-- second-countable-urysohn-gdelta-diagonal: Second-countable Urysohn spaces have a $G_\delta$-diagonal
noncomputable example := @TopologyByExample.AlmostDisjointnessPrinciples.isGδ_diagonal_of_secondCountable_urysohn
assert_standard_axioms TopologyByExample.AlmostDisjointnessPrinciples.isGδ_diagonal_of_secondCountable_urysohn
-- second-countable-weak-hausdorff-implies-r1: A space that is second countable and weak Hausdorff is R₁
example (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] [TopologyByExample.WeakHausdorffSpace X] :
    R1Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T332 _ _ hn inferInstance inferInstance)
-- second-countable-zero-dimensional-t1-implies-ultrametrizable: Second countable zero-dimensional T₁ spaces are ultrametrizable
example (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] [ZeroDimensionalSpace X] [T1Space X] :
    TopologyByExample.UltrametrizableSpace X :=
    TopologyByExample.UltrametrizableSpace.of_secondCountable_zeroDimensional
-- selection-critical-cardinals: Eight critical cardinals for open-cover selections
noncomputable example := @TopologyByExample.SelectionPrinciples.bounding_dominating_critical_cardinals
assert_standard_axioms TopologyByExample.SelectionPrinciples.bounding_dominating_critical_cardinals
-- selection-principles: Single, finite and finite-union selections
noncomputable example := @TopologyByExample.SelectionPrinciples.SOne.sFinite
assert_standard_axioms TopologyByExample.SelectionPrinciples.SOne.sFinite
-- semi-hausdorff-implies-t1: Semi-Hausdorff spaces are T₁
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SemiHausdorffSpace X] :
    T1Space X :=
    TopologyByExample.SemiHausdorffSpace.t1
-- semilocally-contractible-sequentially-discrete-implies-bihomogeneous: A space that is semilocally contractible and sequentially discrete is bihomogeneous
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.BihomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T438 _ _ hn h1 inferInstance)
-- semilocally-contractible-sequentially-discrete-implies-locally-relatively-compact: A space that is semilocally contractible and sequentially discrete is locally relatively compact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T333 _ _ hn h1 inferInstance)
-- semilocally-contractible-sigma-connected-implies-path-connected: A space that is semilocally contractible and σ-connected is path connected
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TopologyByExample.RadialMore.SigmaConnected X] :
    TopologyByExample.PathPreconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T388 _ _ hn h1 inferInstance)
-- semilocally-contractible-totally-disconnected-implies-regular-hausdorff: A space that is semilocally contractible and totally disconnected is regular Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TotallyDisconnectedSpace X] :
    RegularSpace X ∧ T2Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T491 _ _ hn h1 inferInstance)
-- semilocally-contractible-totally-separated-implies-finitely-many-orbits: A space that is semilocally contractible and totally separated has finitely many homeomorphism orbits
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TotallySeparatedSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T384 _ _ hn h1 inferInstance)
-- separable-hereditarily-paracompact-implies-hereditarily-lindelof: Separable, Hereditarily paracompact implies Hereditarily Lindelöf
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.HereditarilyParacompactSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_separable_of_hereditarilyParacompact
-- separable-large-discrete-subspace-not-completely-normal: A separable space with a discrete subspace of cardinality at least the continuum is not completely normal
noncomputable example := @TopologyByExample.not_completelyNormalSpace_of_continuum_le_mk
assert_standard_axioms TopologyByExample.not_completelyNormalSpace_of_continuum_le_mk
-- separable-regular-implies-weight-at-most-c: Separable regular spaces have weight at most $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [RegularSpace X] :
    TopologyByExample.WeightAtMostContinuum X :=
    TopologyByExample.CompactHausdorff.separable_regular_weightAtMostContinuum
-- separable-t2-implies-cardinality-at-most-2-to-c: Every separable Hausdorff space has cardinality at most $2^{\mathfrak{c}}$
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [T2Space X] :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.cardinalityAtMostTwoToContinuum_of_separable_t2
-- sequential-implies-k2-space: Sequential spaces are compactly generated
example (X : Type u) [TopologicalSpace X] [SequentialSpace X] :
    CompactlyGeneratedSpace X :=
    TopologyByExample.compactlyGenerated_of_sequential
-- sequentially-compact-implies-countably-compact: Sequentially compact spaces are countably compact
example (X : Type u) [TopologicalSpace X] [SeqCompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
-- sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence: Infinite sequentially compact spaces have a nontrivial convergent sequence
example (X : Type u) [TopologicalSpace X] [SeqCompactSpace X] (h2 : ¬(Finite X)) :
    TopologyByExample.HasNontrivialConvergentSequence X :=
    TopologyByExample.CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence h2
-- sequentially-discrete-frechet-urysohn-implies-discrete: Sequentially discrete Fréchet–Urysohn spaces are discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [FrechetUrysohnSpace X] :
    DiscreteTopology X :=
    TopologyByExample.SequentiallyDiscreteSpace.discreteTopology
-- sequentially-discrete-implies-not-has-nontrivial-convergent-sequence: Sequentially discrete spaces have no nontrivial convergent sequence
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
    TopologyByExample.CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence
-- sequentially-discrete-implies-unique-sequential-limits: Sequentially discrete spaces have unique sequential limits
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.UniqueSequentialLimitsSpace X :=
    TopologyByExample.uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace
-- sequentially-discrete-radial-implies-p-space: Radial sequentially discrete spaces are P-spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [TopologyByExample.RadialSpace X] :
    TopologyByExample.PSpace X :=
    TopologyByExample.SequentiallyDiscreteSpace.pSpace_of_radialSpace
-- sequentially-discrete-weakly-contractible-implies-countable-chain-condition: A space that is sequentially discrete and weakly contractible satisfies the countable chain condition
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T593 _ _ hn inferInstance h2)
-- sequentially-discrete-weakly-contractible-implies-k2-space: A space that is sequentially discrete and weakly contractible is compactly generated
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    CompactlyGeneratedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T529 _ _ hn inferInstance h2)
-- sequentially-discrete-weakly-contractible-implies-rigid: A space that is sequentially discrete and weakly contractible is rigid
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.RigidSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T111 _ _ hn inferInstance h2)
-- sequentially-discrete-weakly-contractible-implies-subparacompact: A space that is sequentially discrete and weakly contractible is subparacompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.SubparacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T364 _ _ inferInstance hn h2)
-- sequentially-discrete-weakly-locally-contractible-implies-developable: A space that is sequentially discrete and weakly locally contractible is developable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.Develop.Developable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T281 _ _ hn inferInstance h2)
-- sequentially-discrete-weakly-locally-simply-connected-implies-strongly-locally-homogeneous: A space that is sequentially discrete and weakly locally simply connected is strongly locally homogeneous
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T278 _ _ inferInstance hn h2)
-- sequentially-discrete-weakly-locally-simply-connected-implies-well-filtered: A space that is sequentially discrete and weakly locally simply connected is well-filtered
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.WellFilteredSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T195 _ _ inferInstance h2 hn)
-- shrinking-strongly-connected-implies-compact: Strongly connected shrinking spaces are compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ShrinkingSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    CompactSpace X :=
    TopologyByExample.SatM.compactSpace_of_shrinking_stronglyConnected
-- sigma-compact-implies-lindelof: σ-compact spaces are Lindelöf
example (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] :
    LindelofSpace X :=
    inferInstance
-- sigma-compact-implies-sigma-relatively-compact: σ-compact spaces are σ-relatively compact
example (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] :
    TopologyByExample.CoverGames.SigmaRelative X :=
    TopologyByExample.CoverGames.sigmaRelative_of_sigmaCompact
-- sigma-compact-kc-implies-metacompact: Every sigma-compact KC space is metacompact
example (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.MetacompactSpace X :=
    TopologyByExample.SizeThreeGapResolutions.metacompactSpace_of_sigmaCompact_kc
-- sigma-compact-kc-nowhere-locally-compact-implies-first-category: Meagreness of nowhere locally compact σ-compact KC spaces
example (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [TopologyByExample.KCSpace X] [TopologyByExample.NowhereLocallyCompactSpace X] :
    ¬(¬ IsMeagre (Set.univ : Set X)) :=
    not_not_intro TopologyByExample.meagre_of_sigmaCompact_kc_nowhere
-- sigma-compact-regular-t1-cds-implies-dim-at-most-one: Sigma-compact regular T1 spaces with a countable dispersion set have dimension at most one
example (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [RegularSpace X] [T1Space X] [TopologyByExample.HasCountableDispersionSet X] :
    TopologyByExample.DimAtMostOneSpace X :=
    TopologyByExample.PolishSpaces.sigmaCompact_regular_t1_hasCountableDispersionSet_dimAtMostOne
-- sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact: Sigma-compact second-countable Hausdorff Baire CDH spaces are locally compact
example (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [SecondCountableTopology X] [T2Space X] [BaireSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.PolishSpaces.sigmaCompact_secondCountable_t2_baire_cdh_locallyCompact
-- sigma-compact-second-countable-t2-cdh-implies-locally-compact: Sigma-compact second-countable Hausdorff CDH spaces are locally compact
example (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.OpenProblemTheorems.locallyCompactSpace_of_sigmaCompact_secondCountable_t2_cdh
-- sigma-compact-submetrizable-implies-hereditarily-separable: Σ-compact, Submetrizable implies Hereditarily separable
example (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.hereditarilySeparableSpace_of_sigmaCompactSpace_of_submetrizableSpace
-- sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable: Nowhere locally compact σ-compact Hausdorff Baire spaces admit no topological group structure
example (X : Type u) [TopologicalSpace X] [T2Space X] [BaireSpace X] [SigmaCompactSpace X] [TopologyByExample.NowhereLocallyCompactSpace X] :
    ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) :=
    TopologyByExample.PolishSpaces.sigmaCompact_t2_baire_nowhereLocallyCompact_not_admitsTopologicalGroupStructure
-- sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton: Nowhere locally compact σ-compact Hausdorff Baire spaces have at most one point
example (X : Type u) [TopologicalSpace X] [T2Space X] [BaireSpace X] [SigmaCompactSpace X] [TopologyByExample.NowhereLocallyCompactSpace X] :
    Subsingleton X :=
    TopologyByExample.PolishSpaces.sigmaCompact_t2_baire_nowhereLocallyCompact_subsingleton
-- sigma-connected-implies-connected: σ-connected spaces are connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.SigmaConnected X] :
    PreconnectedSpace X :=
    TopologyByExample.RadialMore.connected
-- sigma-connected-zero-dimensional-implies-omega-lindelof: A space that is σ-connected and zero-dimensional is ω-Lindelöf
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.SigmaConnected X] [ZeroDimensionalSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T094 _ _ hn inferInstance inferInstance)
-- sigma-locally-compact-implies-weakly-locally-compact: σ-locally compact spaces are weakly locally compact
example (X : Type u) [TopologicalSpace X] (h1 : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.weaklyLocallyCompactSpace_of_sigmaLocallyCompact h1
-- sigma-locally-finite-base-ultraconnected-implies-second-countable: Ultraconnected spaces with a σ-locally finite base are second countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] [TopologyByExample.UltraconnectedSpace X] :
    SecondCountableTopology X :=
    TopologyByExample.LocalBaseBounds.secondCountable
-- sigma-locally-finite-k-network-implies-sigma-locally-finite-network: A σ-locally finite $k$-network is a σ-locally finite network
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SigmaLocallyFiniteKNetwork X] :
    TopologyByExample.SigmaLocallyFiniteNetwork X :=
    TopologyByExample.SigmaLocallyFiniteKNetwork.network
-- sigma-space-implies-regular-hausdorff: σ-spaces are regular Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) :
    RegularSpace X ∧ T2Space X :=
    TopologyByExample.Networks.Sigma.regularHausdorff h1
-- sigma-space-implies-sigma-locally-finite-network: σ-spaces have a σ-locally finite network
example (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) :
    TopologyByExample.SigmaLocallyFiniteNetwork X :=
    TopologyByExample.Networks.Sigma.network h1
-- sigma-space-spectral-implies-metrizable: A space that is a σ-space and spectral is metrizable
example (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) [SpectralSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T023 _ _ hn h1 inferInstance)
-- simply-connected-implies-unique-path-class: Simply connected spaces have a unique path class for each pair of points
example (X : Type u) [TopologicalSpace X] [SimplyConnectedSpace X] :
    IsEmpty X ∨ SimplyConnectedSpace X :=
    TopologyByExample.uniquePathClass_of_simplyConnectedSpace
-- simultaneous-ultrafilter-separation: Simultaneous separation from images of a free ultrafilter
noncomputable example := @TopologyByExample.FewMapsLimits.simultaneous
assert_standard_axioms TopologyByExample.FewMapsLimits.simultaneous
-- small-nondiscrete-implies-has-focal-point: A nondiscrete space with at most two points has a focal point
example (X : Type u) [TopologicalSpace X] (h1 : ¬(3 ≤ Cardinal.mk X)) (h2 : ¬(DiscreteTopology X)) :
    TopologyByExample.HasFocalPoint X :=
    TopologyByExample.NetworkPairs.focal_small h1 h2
-- small-spaces-positive-homotopy: Positive homotopy groups of spaces with at most three points
noncomputable example := @TopologyByExample.SmallHomotopy.trivial
assert_standard_axioms TopologyByExample.SmallHomotopy.trivial
-- sober-implies-t0: Sober spaces are T₀
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SoberSpace X] :
    T0Space X :=
    inferInstance
-- specializing-arc-endpoints: Specializing the endpoints of an arc
noncomputable example := @TopologyByExample.arcJoined_of_specializing_endpoints
assert_standard_axioms TopologyByExample.arcJoined_of_specializing_endpoints
-- star-convex-implies-arc-connected: Star-convex sets are arc connected
noncomputable example := @TopologyByExample.injectivelyPathConnectedSpace_of_starConvex
assert_standard_axioms TopologyByExample.injectivelyPathConnectedSpace_of_starConvex
-- stone-cech-closed-not-extremally-disconnected: A closed subspace of βℕ that is not extremally disconnected
noncomputable example := @TopologyByExample.StoneCechNaturals.exists_closed_not_extremallyDisconnected
assert_standard_axioms TopologyByExample.StoneCechNaturals.exists_closed_not_extremallyDisconnected
-- strategically-menger-implies-menger: Strategically Menger spaces are Menger
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .history X) :
    TopologyByExample.CoverGames.Wins .point .fin .sequence X :=
    TopologyByExample.CoverGames.Wins.selection h1
-- strategically-menger-implies-omega-menger: Strategically Menger spaces are ω-Menger
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .history X) :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
    TopologyByExample.CoverGames.omegaMenger_of_strategic h1
-- strategically-rothberger-implies-omega-rothberger: Strategically Rothberger spaces are ω-Rothberger
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    TopologyByExample.CoverGames.Wins .omega .one .sequence X :=
    TopologyByExample.CoverGames.omegaRothberger_of_strategic h1
-- strongly-2-homogeneous-not-connected-implies-totally-separated: Disconnected strongly 2-homogeneous spaces are totally separated
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] (h2 : ¬(PreconnectedSpace X)) :
    TotallySeparatedSpace X :=
    TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_not_connected_totallySeparated h2
-- strongly-2-homogeneous-not-t1-implies-indiscrete: A space that is strongly 2-homogeneous and not T₁ is indiscrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] (h2 : ¬(T1Space X)) :
    IndiscreteTopology X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.s1_2 _ _ inferInstance h2 hn)
-- strongly-2-homogeneous-uniquely-homogeneous-t0-implies-discrete: Strongly 2-homogeneous uniquely homogeneous T0 spaces are discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] [T0Space X] :
    DiscreteTopology X :=
    TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_uniquelyHomogeneous_t0_discrete
-- strongly-connected-implies-basically-disconnected: Strongly connected spaces are basically disconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
    TopologyByExample.stronglyConnected_basicallyDisconnected
-- strongly-connected-implies-connected: Strongly connected spaces are connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    PreconnectedSpace X :=
    inferInstance
-- strongly-connected-implies-pseudocompact: Strongly connected spaces are pseudocompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.PseudocompactSpace X :=
    inferInstance
-- strongly-connected-topological-manifold-with-boundary-implies-countable: A space that is strongly connected and a topological manifold with boundary is countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] (h2 : TopologyByExample.LocalModels.Manifold true X) :
    Countable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T828 _ _ hn inferInstance h2)
-- strongly-connected-ultraparacompact-implies-not-closed-discrete-continuum: A space that is strongly connected and ultraparacompact has no closed discrete subset of cardinality $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] [TopologyByExample.UltraparacompactSpace X] :
    ¬(∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T063 _ _ hn inferInstance inferInstance)
-- strongly-locally-homogeneous-implies-connected-quasicomponents: Strongly locally homogeneous spaces have connected quasicomponents
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] :
    TopologyByExample.ConnectedQuasicomponents X :=
    TopologyByExample.StronglyLocallyHomogeneousSpace.connectedQuasicomponents
-- strongly-locally-homogeneous-totally-separated-implies-zero-dimensional: Totally separated strongly locally homogeneous spaces are zero-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] [TotallySeparatedSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.HomeoGroups.slh_totallySeparated_zeroDimensional
-- submetacompact-normal-implies-shrinking: Shrinking open covers in normal submetacompact spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetacompactSpace X] [NormalSpace X] :
    TopologyByExample.ShrinkingSpace X :=
    TopologyByExample.PiShrink.shrinking
-- submetrizable-below-measurable-tychonoff-space-implies-hereditarily-realcompact: Hereditary realcompactness from a coarser metric topology
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] [TopologyByExample.BelowMeasurable X] (h3 : CompletelyRegularSpace X ∧ T2Space X) :
    TopologyByExample.HereditarilyRealcompactSpace X :=
    TopologyByExample.PiReal4.submetric_real h3
-- submetrizable-countably-compact-implies-metrizable: Countably compact submetrizable spaces are metrizable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] [CountablyCompactSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.metrizableSpace_of_submetrizableSpace_of_countablyCompactSpace
-- submetrizable-implies-functionally-hausdorff: Submetrizable spaces are functionally Hausdorff
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    TopologyByExample.SubmetrizableSpace.functionallyHausdorffSpace
-- subsingleton-admits-group-implies-hfpp: Topological groups with at most one point have the homeomorphism fixed-point property
example (X : Type u) [TopologicalSpace X] [Subsingleton X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    TopologyByExample.HomeomorphismFixedPointProperty X :=
    TopologyByExample.HomeoGroups.subsingleton_admitsGroup_hfpp
-- subsingleton-implies-compact-open-homeo-group: Spaces with at most one point have a compact-open topological homeomorphism group
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.HomeoGroups.subsingleton_compactOpenHomeoGroup
-- subsingleton-implies-countable-homeomorphism-group: Spaces with at most one point have a countable homeomorphism group
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CountableHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.subsingleton_countableHomeomorphismGroup
-- subsingleton-implies-discrete: Spaces with at most one point are discrete
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    DiscreteTopology X :=
    inferInstance
-- subsingleton-implies-finite-homeomorphism-group: Spaces with at most one point have a finite homeomorphism group
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.FiniteHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.subsingleton_finiteHomeomorphismGroup
-- subsingleton-implies-finitely-many-orbits: Spaces with at most one point have finitely many homeomorphism orbits
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    TopologyByExample.HomeoGroups.subsingleton_finitelyManyOrbitsSpace
-- subsingleton-implies-indiscrete: Spaces with at most one point are indiscrete
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    IndiscreteTopology X :=
    inferInstance
-- subsingleton-implies-strongly-2-homogeneous: Spaces with at most one point are strongly 2-homogeneous
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.StronglyTwoHomogeneousSpace X :=
    TopologyByExample.HomeoGroups.subsingleton_stronglyTwoHomogeneousSpace
-- subsingleton-simply-connected-implies-contractible: Simply connected subsingleton spaces are contractible
example (X : Type u) [TopologicalSpace X] [Subsingleton X] [SimplyConnectedSpace X] :
    ContractibleSpace X :=
    TopologyByExample.CWComplexes.subsingleton_simplyConnected_contractible
-- subspace-completely-normal: Subspaces of completely normal spaces are completely normal
noncomputable example := @Topology.IsInducing.completelyNormalSpace
assert_standard_axioms Topology.IsInducing.completelyNormalSpace
-- subspace-urysohn: Subspaces of Urysohn spaces are Urysohn
noncomputable example := @Topology.IsEmbedding.t25Space
assert_standard_axioms Topology.IsEmbedding.t25Space
-- sum-abelian-summand-compact-open: Sums distinguished by commutativity preserve compact-open group continuity
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((PreconnectedSpace X) → (TopologyByExample.AbelianHomeomorphismGroup Y) → (TopologyByExample.CompactOpenHomeoGroup X) → (TopologyByExample.CompactOpenHomeoGroup Y) → (TopologyByExample.AbelianHomeomorphismGroup X) ∨ (TopologyByExample.CompactOpenHomeoGroup (X ⊕ Y))) :=
    fun hc ha h0 h1 ↦ Or.elim (Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)) Or.inl fun hn ↦ Or.inr (by let _ := hc; let _ := ha; let _ := h0; let _ := h1; exact TopologyByExample.HomeoGroups.sum_compactOpenHomeoGroup_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_nonabelian_abelian (X := X) (Y := Y) hn))
-- sum-abelian-summand-hfpp-left: Sums distinguished by commutativity inherit the homeomorphism fixed-point property from the left
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((PreconnectedSpace X) → (TopologyByExample.AbelianHomeomorphismGroup Y) → (TopologyByExample.HomeomorphismFixedPointProperty X) → (TopologyByExample.AbelianHomeomorphismGroup X) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (X ⊕ Y))) :=
    fun hc ha h0 ↦ Or.elim (Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)) Or.inl fun hn ↦ Or.inr (by let _ := hc; let _ := ha; let _ := h0; exact TopologyByExample.HomeoGroups.sum_hfpp_of_left_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_nonabelian_abelian (X := X) (Y := Y) hn))
-- sum-abelian-summand-not-homogeneous: Nonhomogeneity of sums distinguished by commutativity
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((PreconnectedSpace X) → (TopologyByExample.AbelianHomeomorphismGroup Y) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → (TopologyByExample.AbelianHomeomorphismGroup X)) :=
    fun hc ha h0 ↦ Classical.byContradiction fun hn ↦ by let _ := hc; let _ := ha; exact TopologyByExample.HomeoGroups.sum_not_homogeneous_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_nonabelian_abelian (X := X) (Y := Y) hn) h0
-- sum-abelian-summand-open-orbits-left: Sums distinguished by commutativity reflect open orbits to the left
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((PreconnectedSpace X) → (TopologyByExample.AbelianHomeomorphismGroup Y) → (TopologyByExample.OpenOrbitsSpace (X ⊕ Y)) → (TopologyByExample.AbelianHomeomorphismGroup X) ∨ (TopologyByExample.OpenOrbitsSpace X)) :=
    fun hc ha h0 ↦ Or.elim (Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)) Or.inl fun hn ↦ Or.inr (by let _ := hc; let _ := ha; let _ := h0; exact (TopologyByExample.HomeoGroups.sum_openOrbits_reflects_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_nonabelian_abelian (X := X) (Y := Y) hn)).1)
-- sum-abelian-summand-open-orbits-right: Sums distinguished by commutativity reflect open orbits to the right
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((PreconnectedSpace X) → (TopologyByExample.AbelianHomeomorphismGroup Y) → (TopologyByExample.OpenOrbitsSpace (X ⊕ Y)) → (TopologyByExample.AbelianHomeomorphismGroup X) ∨ (TopologyByExample.OpenOrbitsSpace Y)) :=
    fun hc ha h0 ↦ Or.elim (Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)) Or.inl fun hn ↦ Or.inr (by let _ := hc; let _ := ha; let _ := h0; exact (TopologyByExample.HomeoGroups.sum_openOrbits_reflects_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_nonabelian_abelian (X := X) (Y := Y) hn)).2)
-- sum-anticompact: Anticompactness and disjoint sums
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.AnticompactSpace (X ⊕ Y)) ↔ (TopologyByExample.AnticompactSpace X) ∧ (TopologyByExample.AnticompactSpace Y) :=
    (TopologyByExample.Factors.ClosedCover.sum (X := X) (Y := Y)).anti_iff
-- sum-cardinality-at-most-2-to-c: A disjoint sum has cardinality at most $2^{\mathfrak{c}}$ iff both summands do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (Cardinal.mk (X ⊕ Y) ≤ 2 ^ Cardinal.continuum) ↔ (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∧ (Cardinal.mk Y ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.CoreCardinalityTransfers.cardinalityAtMostTwoToContinuum_sum_iff
-- sum-cardinality-at-most-c: A disjoint sum has cardinality at most the continuum iff both summands do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (Cardinal.mk (X ⊕ Y) ≤ Cardinal.continuum) ↔ (Cardinal.mk X ≤ Cardinal.continuum) ∧ (Cardinal.mk Y ≤ Cardinal.continuum) :=
    TopologyByExample.CompactHausdorff.cardinalityAtMostContinuum_sum_iff
-- sum-cardinality-c-left-smaller-other: A smaller summand preserves continuum cardinality in the sum (left)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((Cardinal.mk X = Cardinal.continuum) → (Cardinal.mk Y < Cardinal.continuum) → (Cardinal.mk (X ⊕ Y) = Cardinal.continuum)) :=
    TopologyByExample.ExactCardinalityTransfers.sum_left_less
-- sum-cardinality-c-right-smaller-other: A smaller summand preserves continuum cardinality in the sum (right)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((Cardinal.mk X < Cardinal.continuum) → (Cardinal.mk Y = Cardinal.continuum) → (Cardinal.mk (X ⊕ Y) = Cardinal.continuum)) :=
    TopologyByExample.ExactCardinalityTransfers.sum_right_less
-- sum-cardinality-c: Finite sums preserve continuum cardinality
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (h1 : Cardinal.mk X = Cardinal.continuum) (h2 : Cardinal.mk Y = Cardinal.continuum) :
    Cardinal.mk (X ⊕ Y) = Cardinal.continuum :=
    TopologyByExample.ExactCardinalityTransfers.sum h1 h2
-- sum-closed-discrete-continuum: Disjoint sums and closed discrete subsets of cardinality $\mathfrak{c}$
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → (∃ s : Set (X ⊕ Y), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s)) ∧ ((∃ s : Set Y, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → (∃ s : Set (X ⊕ Y), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s)) ∧ ((∃ s : Set (X ⊕ Y), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) ∨ (∃ s : Set Y, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s)) :=
    ⟨fun h ↦ TopologyByExample.GapTransfers.closedDiscreteContinuum_sum_iff.2 (.inl h), fun h ↦ TopologyByExample.GapTransfers.closedDiscreteContinuum_sum_iff.2 (.inr h), fun h ↦ TopologyByExample.GapTransfers.closedDiscreteContinuum_sum_iff.1 h⟩
-- sum-collectionwise-hausdorff: A sum is collectionwise Hausdorff iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.CollectionwiseHausdorffSpace (X ⊕ Y)) ↔ (TopologyByExample.CollectionwiseHausdorffSpace X) ∧ (TopologyByExample.CollectionwiseHausdorffSpace Y) :=
    TopologyByExample.CollectionwiseHausdorffSpace.sum
-- sum-compact-open-basis: A disjoint sum is prespectral iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (PrespectralSpace (X ⊕ Y)) ↔ (PrespectralSpace X) ∧ (PrespectralSpace Y) :=
    TopologyByExample.prespectralSpace_sum_iff
-- sum-connected-td-symmetry: Symmetry properties of a disjoint sum of a nontrivial connected space and a totally disconnected space
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial X] [Nonempty Y] :
    ((TopologicalSpace.SeparableSpace X) → (TopologicalSpace.SeparableSpace Y) → (PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (TopologyByExample.CountableDenseHomogeneousSpace X)) ∧ ((TopologicalSpace.SeparableSpace X) → (TopologicalSpace.SeparableSpace Y) → (PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (TopologyByExample.CountableDenseHomogeneousSpace Y)) ∧ ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.RigidSpace X) → (TopologyByExample.RigidSpace Y) → (TopologyByExample.RigidSpace (X ⊕ Y))) ∧ ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → False) :=
    ⟨fun h1 h2 h3 h4 h5 ↦ by let := h1; let := h2; let := h3; let := h4; exact (TopologyByExample.PolishSpaces.sum_cdh_iff_of_connected_nontrivial_totallyDisconnected.1 h5).1, fun h1 h2 h3 h4 h5 ↦ by let := h1; let := h2; let := h3; let := h4; exact (TopologyByExample.PolishSpaces.sum_cdh_iff_of_connected_nontrivial_totallyDisconnected.1 h5).2, fun h1 h2 h3 h4 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.sum_rigid_iff_of_connected_nontrivial_totallyDisconnected.2 ⟨h3, h4⟩, fun h1 h2 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.sum_not_homogeneous_of_connected_nontrivial_totallyDisconnected⟩
-- sum-contains-beta-nat: A disjoint sum contains a copy of βℕ iff at least one summand does
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.ContainsBetaNat X) → (TopologyByExample.ContainsBetaNat (X ⊕ Y))) ∧ ((TopologyByExample.ContainsBetaNat Y) → (TopologyByExample.ContainsBetaNat (X ⊕ Y))) ∧ ((TopologyByExample.ContainsBetaNat (X ⊕ Y)) → (TopologyByExample.ContainsBetaNat X) ∨ (TopologyByExample.ContainsBetaNat Y)) :=
    ⟨fun h ↦ TopologyByExample.CompactHausdorff.containsBetaNat_sum_iff.2 (Or.inl h), fun h ↦ TopologyByExample.CompactHausdorff.containsBetaNat_sum_iff.2 (Or.inr h), fun h ↦ TopologyByExample.CompactHausdorff.containsBetaNat_sum_iff.1 h⟩
-- sum-core-compact: A disjoint sum is core-compact iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.CoreCompactSpace (X ⊕ Y)) ↔ (TopologyByExample.CoreCompactSpace X) ∧ (TopologyByExample.CoreCompactSpace Y) :=
    TopologyByExample.coreCompactSpace_sum_iff
-- sum-countable-tightness: A disjoint sum has countable tightness iff both summands do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.CountablyTightSpace (X ⊕ Y)) ↔ (TopologyByExample.CountablyTightSpace X) ∧ (TopologyByExample.CountablyTightSpace Y) :=
    TopologyByExample.CompactHausdorff.countablyTightSpace_sum_iff
-- sum-countably-paracompact: A disjoint sum is countably paracompact iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.CountablyParacompactSpace (X ⊕ Y)) ↔ (TopologyByExample.CountablyParacompactSpace X) ∧ (TopologyByExample.CountablyParacompactSpace Y) :=
    TopologyByExample.countablyParacompactSpace_sum_iff
-- sum-ctd-finitely-many-orbits-right: Invariant-summand sum reflects finitely many orbits to right summand (sum-ctd)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial X] [Nonempty Y] :
    ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.FinitelyManyOrbitsSpace (X ⊕ Y)) → (TopologyByExample.FinitelyManyOrbitsSpace Y)) :=
    fun hc htd h1 ↦ by let _ := hc; let _ := htd; let _ := h1; exact (TopologyByExample.HomeoGroups.sum_finitelyManyOrbits_reflects_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_nontrivial_totallyDisconnected (X := X) (Y := Y))).2
-- sum-ctd-hfpp-left: Invariant-summand sum inherits HFPP from left summand (sum-ctd)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial X] [Nonempty Y] :
    ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.HomeomorphismFixedPointProperty X) → (TopologyByExample.HomeomorphismFixedPointProperty (X ⊕ Y))) :=
    fun hc htd h1 ↦ by let _ := hc; let _ := htd; let _ := h1; exact TopologyByExample.HomeoGroups.sum_hfpp_of_left_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_nontrivial_totallyDisconnected (X := X) (Y := Y))
-- sum-ctd-open-orbits-left: Invariant-summand sum reflects open orbits to left summand (sum-ctd)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial X] [Nonempty Y] :
    ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.OpenOrbitsSpace (X ⊕ Y)) → (TopologyByExample.OpenOrbitsSpace X)) :=
    fun hc htd h1 ↦ by let _ := hc; let _ := htd; let _ := h1; exact (TopologyByExample.HomeoGroups.sum_openOrbits_reflects_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_nontrivial_totallyDisconnected (X := X) (Y := Y))).1
-- sum-dieudonne-complete: A sum is Dieudonné complete iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.DieudonneCompleteSpace (X ⊕ Y)) ↔ (TopologyByExample.DieudonneCompleteSpace X) ∧ (TopologyByExample.DieudonneCompleteSpace Y) :=
    TopologyByExample.dieudonneComplete_sum_iff
-- sum-dn-abelian-homeo: Invariant-summand sum preserves abelian homeomorphism group (sum-dn)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology X) → (TopologyByExample.AbelianHomeomorphismGroup X) → (TopologyByExample.AbelianHomeomorphismGroup Y) → (TopologyByExample.HasIsolatedPoint Y) ∨ (TopologyByExample.AbelianHomeomorphismGroup (X ⊕ Y))) :=
    fun hd h1 h2 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint Y)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_abelian_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_discrete_noIso (X := X) (Y := Y) hno))
-- sum-dn-not-homogeneous: Invariant-summand sum is not homogeneous (sum-dn)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology X) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → (TopologyByExample.HasIsolatedPoint Y)) :=
    fun hd hh ↦ Classical.byContradiction fun hno ↦ by let _ := hd; exact TopologyByExample.HomeoGroups.sum_not_homogeneous_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_discrete_noIso (X := X) (Y := Y) hno) hh
-- sum-dn-torsion-homeo: Invariant-summand sum preserves torsion homeomorphism group (sum-dn)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology X) → (TopologyByExample.TorsionHomeomorphismGroup X) → (TopologyByExample.TorsionHomeomorphismGroup Y) → (TopologyByExample.HasIsolatedPoint Y) ∨ (TopologyByExample.TorsionHomeomorphismGroup (X ⊕ Y))) :=
    fun hd h1 h2 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint Y)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_torsion_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_discrete_noIso (X := X) (Y := Y) hno))
-- sum-dyadic: A disjoint sum is dyadic iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.DyadicSpace (X ⊕ Y)) ↔ (TopologyByExample.DyadicSpace X) ∧ (TopologyByExample.DyadicSpace Y) :=
    TopologyByExample.CompactHausdorff.dyadicSpace_sum_iff
-- sum-extremally-disconnected: A disjoint sum is extremally disconnected iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (ExtremallyDisconnected (X ⊕ Y)) ↔ (ExtremallyDisconnected X) ∧ (ExtremallyDisconnected Y) :=
    TopologyByExample.extremallyDisconnected_sum_iff
-- sum-h-space: A disjoint sum admits an H-space structure iff at least one summand does
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.AdmitsHSpaceStructure (X ⊕ Y)) → (TopologyByExample.AdmitsHSpaceStructure X) ∨ (TopologyByExample.AdmitsHSpaceStructure Y)) ∧ ((TopologyByExample.AdmitsHSpaceStructure X) → (TopologyByExample.AdmitsHSpaceStructure (X ⊕ Y))) ∧ ((TopologyByExample.AdmitsHSpaceStructure Y) → (TopologyByExample.AdmitsHSpaceStructure (X ⊕ Y))) :=
    ⟨TopologyByExample.sum_admitsHSpaceStructure_iff.mp, fun h ↦ TopologyByExample.sum_admitsHSpaceStructure_iff.mpr (.inl h), fun h ↦ TopologyByExample.sum_admitsHSpaceStructure_iff.mpr (.inr h)⟩
-- sum-has-isolated-point-clauses: A disjoint sum has an isolated point iff at least one summand does
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasIsolatedPoint X) → (TopologyByExample.HasIsolatedPoint (X ⊕ Y))) ∧ ((TopologyByExample.HasIsolatedPoint Y) → (TopologyByExample.HasIsolatedPoint (X ⊕ Y))) ∧ ((TopologyByExample.HasIsolatedPoint (X ⊕ Y)) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.HasIsolatedPoint Y)) :=
    ⟨fun h ↦ TopologyByExample.PolishSpaces.sum_hasIsolatedPoint_iff.2 (Or.inl h), fun h ↦ TopologyByExample.PolishSpaces.sum_hasIsolatedPoint_iff.2 (Or.inr h), fun h ↦ TopologyByExample.PolishSpaces.sum_hasIsolatedPoint_iff.1 h⟩
-- sum-k-omega-1-space-reflects: A summand of a $k_{\omega,1}$-space sum is a $k_{\omega,1}$-space
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.CompactTests.KOmega false (X ⊕ Y)) → (TopologyByExample.CompactTests.KOmega false X)) ∧ ((TopologyByExample.CompactTests.KOmega false (X ⊕ Y)) → (TopologyByExample.CompactTests.KOmega false Y)) :=
    ⟨fun h ↦ @TopologyByExample.SatX2.kOmega_left_of_sum X Y _ _ h, fun h ↦ @TopologyByExample.SatX2.kOmega_right_of_sum X Y _ _ h⟩
-- sum-kc-space: A disjoint sum is KC iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.KCSpace (X ⊕ Y)) ↔ (TopologyByExample.KCSpace X) ∧ (TopologyByExample.KCSpace Y) :=
    TopologyByExample.kcSpace_sum_iff
-- sum-lc-nlc-not-homogeneous: Disjoint sum of nonempty locally compact and nowhere locally compact spaces is not homogeneous
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((LocallyCompactSpace X) → (TopologyByExample.NowhereLocallyCompactSpace Y) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → False) :=
    fun h1 h2 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.sum_not_homogeneous_of_locallyCompact_nowhereLocallyCompact
-- sum-lc-nlc-symmetry: Symmetry properties of a disjoint sum of a locally compact and a nowhere locally compact space
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologicalSpace.SeparableSpace X) → (TopologicalSpace.SeparableSpace Y) → (LocallyCompactSpace X) → (TopologyByExample.NowhereLocallyCompactSpace Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (TopologyByExample.CountableDenseHomogeneousSpace X)) ∧ ((TopologicalSpace.SeparableSpace X) → (TopologicalSpace.SeparableSpace Y) → (LocallyCompactSpace X) → (TopologyByExample.NowhereLocallyCompactSpace Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (TopologyByExample.CountableDenseHomogeneousSpace Y)) ∧ ((LocallyCompactSpace X) → (TopologyByExample.NowhereLocallyCompactSpace Y) → (TopologyByExample.RigidSpace X) → (TopologyByExample.RigidSpace Y) → (TopologyByExample.RigidSpace (X ⊕ Y))) :=
    ⟨fun h1 h2 h3 h4 h5 ↦ by let := h1; let := h2; let := h3; let := h4; exact (TopologyByExample.PolishSpaces.sum_cdh_iff_of_locallyCompact_nowhereLocallyCompact.1 h5).1, fun h1 h2 h3 h4 h5 ↦ by let := h1; let := h2; let := h3; let := h4; exact (TopologyByExample.PolishSpaces.sum_cdh_iff_of_locallyCompact_nowhereLocallyCompact.1 h5).2, fun h1 h2 h3 h4 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.sum_rigid_iff_of_locallyCompact_nowhereLocallyCompact.2 ⟨h3, h4⟩⟩
-- sum-locally-compact: A disjoint sum is locally compact iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (LocallyCompactSpace (X ⊕ Y)) ↔ (LocallyCompactSpace X) ∧ (LocallyCompactSpace Y) :=
    TopologyByExample.locallyCompactSpace_sum_iff
-- sum-locally-half-line: Local charts in $[0,\infty)$ on a disjoint sum
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.LocalModels.Charts (X ⊕ Y) (Set.Ici (0 : ℝ))) ↔ (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) ∧ (TopologyByExample.LocalModels.Charts Y (Set.Ici (0 : ℝ))) :=
    TopologyByExample.LocalModels.charts_sum_iff
-- sum-locally-one-euclidean: Local charts in $\mathbb R$ on a disjoint sum
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.LocalModels.Charts (X ⊕ Y) ℝ) ↔ (TopologyByExample.LocalModels.Charts X ℝ) ∧ (TopologyByExample.LocalModels.Charts Y ℝ) :=
    TopologyByExample.LocalModels.charts_sum_iff
-- sum-nd-hfpp-left: Invariant-summand sum inherits HFPP from left summand (sum-nd)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology Y) → (TopologyByExample.HomeomorphismFixedPointProperty X) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (X ⊕ Y))) :=
    fun hd h1 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint X)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; exact TopologyByExample.HomeoGroups.sum_hfpp_of_left_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_noIso_discrete (X := X) (Y := Y) hno))
-- sum-nd-not-homogeneous: Invariant-summand sum is not homogeneous (sum-nd)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology Y) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → (TopologyByExample.HasIsolatedPoint X)) :=
    fun hd hh ↦ Classical.byContradiction fun hno ↦ by let _ := hd; exact TopologyByExample.HomeoGroups.sum_not_homogeneous_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_noIso_discrete (X := X) (Y := Y) hno) hh
-- sum-nd-open-orbits-right: Invariant-summand sum reflects open orbits to right summand (sum-nd)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology Y) → (TopologyByExample.OpenOrbitsSpace (X ⊕ Y)) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.OpenOrbitsSpace Y)) :=
    fun hd h1 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint X)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; exact (TopologyByExample.HomeoGroups.sum_openOrbits_reflects_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_noIso_discrete (X := X) (Y := Y) hno)).2)
-- sum-nlc-lc-symmetry: Symmetry properties of a disjoint sum of a nowhere locally compact and a locally compact space
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologicalSpace.SeparableSpace X) → (TopologicalSpace.SeparableSpace Y) → (TopologyByExample.NowhereLocallyCompactSpace X) → (LocallyCompactSpace Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (TopologyByExample.CountableDenseHomogeneousSpace X)) ∧ ((TopologicalSpace.SeparableSpace X) → (TopologicalSpace.SeparableSpace Y) → (TopologyByExample.NowhereLocallyCompactSpace X) → (LocallyCompactSpace Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (TopologyByExample.CountableDenseHomogeneousSpace Y)) ∧ ((TopologyByExample.NowhereLocallyCompactSpace X) → (LocallyCompactSpace Y) → (TopologyByExample.RigidSpace X) → (TopologyByExample.RigidSpace Y) → (TopologyByExample.RigidSpace (X ⊕ Y))) :=
    ⟨fun h1 h2 h3 h4 h5 ↦ by let := h1; let := h2; let := h3; let := h4; exact (TopologyByExample.PolishSpaces.sum_cdh_iff_of_nowhereLocallyCompact_locallyCompact.1 h5).1, fun h1 h2 h3 h4 h5 ↦ by let := h1; let := h2; let := h3; let := h4; exact (TopologyByExample.PolishSpaces.sum_cdh_iff_of_nowhereLocallyCompact_locallyCompact.1 h5).2, fun h1 h2 h3 h4 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.sum_rigid_iff_of_nowhereLocallyCompact_locallyCompact.2 ⟨h3, h4⟩⟩
-- sum-not-path-connected: A disjoint sum of two nonempty spaces is not path connected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.PathPreconnectedSpace (X ⊕ Y)) → False) :=
    TopologyByExample.not_pathPreconnectedSpace_sum
-- sum-open-orbits: A disjoint sum has open orbits if and only if both summands do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.OpenOrbitsSpace (X ⊕ Y)) ↔ (TopologyByExample.OpenOrbitsSpace X) ∧ (TopologyByExample.OpenOrbitsSpace Y) :=
    TopologyByExample.OpenProblemTheorems.openOrbitsSpace_sum_iff
-- sum-p-space: Disjoint sums of two P-spaces are P-spaces
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.PSpace X] [TopologyByExample.PSpace Y] :
    TopologyByExample.PSpace (X ⊕ Y) :=
    TopologyByExample.PSpace.sum
-- sum-paracompact: A disjoint sum is paracompact iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (ParacompactSpace (X ⊕ Y)) ↔ (ParacompactSpace X) ∧ (ParacompactSpace Y) :=
    TopologyByExample.paracompactSpace_sum_iff
-- sum-pseudocompact: A disjoint sum is pseudocompact iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.PseudocompactSpace (X ⊕ Y)) ↔ (TopologyByExample.PseudocompactSpace X) ∧ (TopologyByExample.PseudocompactSpace Y) :=
    TopologyByExample.pseudocompactSpace_sum_iff
-- sum-punctiform: A disjoint sum is punctiform iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.PunctiformSpace (X ⊕ Y)) ↔ (TopologyByExample.PunctiformSpace X) ∧ (TopologyByExample.PunctiformSpace Y) :=
    TopologyByExample.PolishSpaces.sum_punctiform_iff
-- sum-r0: A disjoint sum is R₀ iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (R0Space (X ⊕ Y)) ↔ (R0Space X) ∧ (R0Space Y) :=
    TopologyByExample.r0Space_sum_iff
-- sum-scattered: A disjoint sum is scattered iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.ScatteredSpace (X ⊕ Y)) ↔ (TopologyByExample.ScatteredSpace X) ∧ (TopologyByExample.ScatteredSpace Y) :=
    TopologyByExample.scatteredSpace_sum_iff
-- sum-semiregular: A disjoint sum is semiregular iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.SemiregularSpace (X ⊕ Y)) ↔ (TopologyByExample.SemiregularSpace X) ∧ (TopologyByExample.SemiregularSpace Y) :=
    TopologyByExample.semiregularSpace_sum_iff
-- sum-sequential: Disjoint union is sequential iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (SequentialSpace (X ⊕ Y)) ↔ (SequentialSpace X) ∧ (SequentialSpace Y) :=
    TopologyByExample.CompactHausdorff.sum_sequential_iff
-- sum-sequentially-discrete: Sequential discreteness in disjoint sums
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.SequentiallyDiscreteSpace (X ⊕ Y)) ↔ (TopologyByExample.SequentiallyDiscreteSpace X) ∧ (TopologyByExample.SequentiallyDiscreteSpace Y) :=
    TopologyByExample.sequentiallyDiscreteSpace_sum_iff
-- sum-sigma-locally-finite-k-network-reflects: A summand of a sum with a $\sigma$-locally finite $k$-network has one
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.SigmaLocallyFiniteKNetwork (X ⊕ Y)) → (TopologyByExample.SigmaLocallyFiniteKNetwork X)) ∧ ((TopologyByExample.SigmaLocallyFiniteKNetwork (X ⊕ Y)) → (TopologyByExample.SigmaLocallyFiniteKNetwork Y)) :=
    ⟨fun h ↦ @TopologyByExample.SatX2.sigmaLocallyFiniteKNetwork_left_of_sum X Y _ _ h, fun h ↦ @TopologyByExample.SatX2.sigmaLocallyFiniteKNetwork_right_of_sum X Y _ _ h⟩
-- sum-totally-path-disconnected: A disjoint sum is totally path disconnected iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.TotallyPathDisconnectedSpace (X ⊕ Y)) ↔ (TopologyByExample.TotallyPathDisconnectedSpace X) ∧ (TopologyByExample.TotallyPathDisconnectedSpace Y) :=
    TopologyByExample.totallyPathDisconnectedSpace_sum_iff
-- sum-urysohn: A disjoint sum is Urysohn iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (T25Space (X ⊕ Y)) ↔ (T25Space X) ∧ (T25Space Y) :=
    TopologyByExample.t25Space_sum_iff
-- sum-weakly-infinite-dimensional: A disjoint sum is weakly infinite-dimensional iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.WeaklyInfiniteDimensionalSpace (X ⊕ Y)) ↔ (TopologyByExample.WeaklyInfiniteDimensionalSpace X) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace Y) :=
    TopologyByExample.PolishSpaces.sum_weaklyInfiniteDimensional_iff
-- sum-weakly-locally-compact: A disjoint sum is weakly locally compact iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (WeaklyLocallyCompactSpace (X ⊕ Y)) ↔ (WeaklyLocallyCompactSpace X) ∧ (WeaklyLocallyCompactSpace Y) :=
    TopologyByExample.weaklyLocallyCompactSpace_sum_iff
-- symmetrizable-countable-extent-implies-hereditarily-lindelof: Symmetrizable spaces of countable extent are hereditarily Lindelöf
example (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Symmetrizable X] (h2 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    HereditarilyLindelofSpace X :=
    TopologyByExample.Develop.hereditary_of_symm_extent h2
-- symmetrizable-implies-van-douwen-d-space: Symmetrizable spaces are D-spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Symmetrizable X] :
    TopologyByExample.VanDouwenDSpace (X) :=
    TopologyByExample.VanDouwenDSpace.of_symmetrizable
-- symmetrizable-implies-weakly-first-countable: Symmetrizable spaces are weakly first countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Symmetrizable X] :
    TopologyByExample.RadialMore.Weak X :=
    TopologyByExample.RadialMore.weak_symm
-- t1-dispersion-point-implies-totally-path-disconnected: T₁ spaces with a dispersion point are totally path disconnected
example (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.totallyPathDisconnectedSpace_of_t1Space_of_hasDispersionPoint
-- t1-first-countable-k-menger-implies-hemicompact: First-countable $T_1$ $k$-Menger spaces are hemicompact
example (X : Type u) [TopologicalSpace X] [T1Space X] [FirstCountableTopology X] (h3 : TopologyByExample.CoverGames.Wins .compact .fin .sequence X) :
    TopologyByExample.CompactTests.Hemicompact X :=
    TopologyByExample.CoverGames.hemi_of_first_kMenger h3
-- t1-implies-r0: T₁ spaces are R₀
example (X : Type u) [TopologicalSpace X] [T1Space X] :
    R0Space X :=
    TopologyByExample.r0Space_of_t1Space
-- t1-markov-rothberger-implies-countable: A space that is T₁ and Markov Rothberger is countable
example (X : Type u) [TopologicalSpace X] [T1Space X] (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    Countable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k10_1 _ _ inferInstance h2 hn)
-- t1-nonempty-implies-has-closed-point: Every nonempty T₁ space has a closed point
example (X : Type u) [TopologicalSpace X] [T1Space X] [Nonempty X] :
    TopologyByExample.HasClosedPoint X :=
    TopologyByExample.hasClosedPoint_of_t1Space
-- t1-well-filtered-coherent-first-countable-implies-kc: First-countable well-filtered coherent T₁ spaces are KC
example (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.WellFilteredSpace X] [TopologyByExample.CoherentSpace X] [FirstCountableTopology X] :
    TopologyByExample.KCSpace X :=
    TopologyByExample.HarvestedImplications.kc_of_t1_wellFiltered_coherent_firstCountable
-- t2-hereditarily-lindelof-implies-gdelta-points: Points of a hereditarily Lindelöf Hausdorff space are $G_\delta$
example (X : Type u) [TopologicalSpace X] [T2Space X] [HereditarilyLindelofSpace X] :
    ∀ x : X, IsGδ ({x} : Set X) :=
    TopologyByExample.Cardinals.gdelta_points_of_hereditarilyLindelof
-- t2-implies-closed-retracts: Hausdorff spaces have closed retracts
example (X : Type u) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.ClosedRetracts X :=
    TopologyByExample.closedRetracts_of_t2
-- t2-implies-r1: Hausdorff spaces are R₁
example (X : Type u) [TopologicalSpace X] [T2Space X] :
    R1Space X :=
    inferInstance
-- t2-sequential-implies-strongly-kc: Hausdorff sequential spaces are strongly KC
example (X : Type u) [TopologicalSpace X] [T2Space X] [SequentialSpace X] :
    TopologyByExample.StronglyKCSpace X :=
    TopologyByExample.SatA.t2_sequential_stronglyKC
-- t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional: Weakly locally compact, totally disconnected Hausdorff spaces are zero-dimensional
example (X : Type u) [TopologicalSpace X] [T2Space X] [TotallyDisconnectedSpace X] [WeaklyLocallyCompactSpace X] :
    ZeroDimensionalSpace X :=
    inferInstance
-- topological-manifold-implies-topological-manifold-with-boundary: Topological manifolds admit half-space charts
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold false X) :
    TopologyByExample.LocalModels.Manifold true X :=
    TopologyByExample.LocalModels.Manifold.withBoundary h1
-- topological-manifold-with-boundary-implies-second-countable: Topological manifolds with boundary are second countable
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold true X) :
    SecondCountableTopology X :=
    TopologyByExample.LocalModels.countable_base h1
-- topological-manifold-with-boundary-totally-disconnected-implies-discrete: A space that is a topological manifold with boundary and totally disconnected is discrete
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold true X) [TotallyDisconnectedSpace X] :
    DiscreteTopology X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.m1_2 _ _ h1 inferInstance hn)
-- totally-disconnected-implies-sober: Every totally disconnected space is sober
example (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.SizeTwoGapResolutions.soberSpace_of_totallyDisconnected
-- totally-disconnected-uniquely-homogeneous-implies-strategically-k-menger: A space that is totally disconnected and uniquely homogeneous is strategically k-Menger
example (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] :
    TopologyByExample.CoverGames.Wins .compact .fin .history X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T858 _ _ hn inferInstance inferInstance)
-- totally-disconnected-weakly-contractible-implies-alpha-1: A space that is totally disconnected and weakly contractible is $\alpha_{1}$
example (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.Alpha.Space .one X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T191 _ _ hn inferInstance h2)
-- totally-disconnected-weakly-contractible-implies-realcompact: A space that is totally disconnected and weakly contractible is realcompact
example (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.RealcompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T626 _ _ hn inferInstance h2)
-- totally-disconnected-weakly-contractible-implies-second-category: A space that is totally disconnected and weakly contractible is of second category
example (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ¬ IsMeagre (Set.univ : Set X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T734 _ _ hn inferInstance h2)
-- totally-disconnected-weakly-contractible-implies-weakly-lindelof: A space that is totally disconnected and weakly contractible is weakly Lindelöf
example (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.WeaklyLindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T380 _ _ inferInstance h2 hn)
-- totally-disconnected-weakly-locally-contractible-implies-alpha-1: A space that is totally disconnected and weakly locally contractible is $\alpha_{1}$
example (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.Alpha.Space .one X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T067 _ _ hn inferInstance h2)
-- totally-disconnected-weakly-locally-contractible-implies-meta-lindelof: A space that is totally disconnected and weakly locally contractible is meta-Lindelöf
example (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.MetaLindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T081 _ _ hn inferInstance h2)
-- totally-disconnected-weakly-locally-contractible-implies-submetacompact: A space that is totally disconnected and weakly locally contractible is submetacompact
example (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.SubmetacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T079 _ _ hn inferInstance h2)
-- totally-path-disconnected-implies-abelian-fundamental-group: Totally path disconnected spaces have abelian fundamental groups
example (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.AbelianFundamentalGroupSpace X :=
    TopologyByExample.TotallyPathDisconnectedSpace.abelianFundamentalGroupSpace
-- totally-path-disconnected-implies-torsion-free-fundamental-group: Totally path disconnected spaces have torsion-free fundamental groups
example (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X :=
    TopologyByExample.TotallyPathDisconnectedSpace.torsionFreeFundamentalGroupSpace
-- totally-path-disconnected-implies-torsion-free-homology: Totally path disconnected spaces have torsion-free homology
example (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.TorsionFreeHomologySpace X :=
    TopologyByExample.TotallyPathDisconnectedSpace.torsionFreeHomologySpace
-- totally-path-disconnected-locally-path-connected-implies-discrete: Totally path disconnected, locally path connected spaces are discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [LocallyPathConnectedSpace X] :
    DiscreteTopology X :=
    TopologyByExample.TotallyPathDisconnectedSpace.discreteTopology
-- totally-path-disconnected-open-path-components-implies-discrete: Totally path disconnected spaces with open path components are discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) :
    DiscreteTopology X :=
    TopologyByExample.SatX2.discreteTopology_of_openPathComponents h2
-- totally-path-disconnected-ultraparacompact-implies-k2-hausdorff: A space that is totally path disconnected and ultraparacompact is $k_2$-Hausdorff
example (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.CompactTests.KTwoHausdorff X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T274 _ _ hn inferInstance inferInstance)
-- totally-path-disconnected-weakly-contractible-implies-unique-sequential-limits: A space that is totally path disconnected and weakly contractible has unique sequential limits
example (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.UniqueSequentialLimitsSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T587 _ _ inferInstance hn h2)
-- totally-path-disconnected-weakly-locally-contractible-implies-countably-paracompact: A space that is totally path disconnected and weakly locally contractible is countably paracompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.CountablyParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T579 _ _ hn inferInstance h2)
-- totally-path-disconnected-weakly-locally-contractible-implies-k2-hausdorff: A space that is totally path disconnected and weakly locally contractible is $k_2$-Hausdorff
example (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.CompactTests.KTwoHausdorff X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T439 _ _ hn inferInstance h2)
-- totally-path-disconnected-weakly-locally-contractible-implies-kc-space: A space that is totally path disconnected and weakly locally contractible is KC
example (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.KCSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T444 _ _ hn inferInstance h2)
-- totally-path-disconnected-weakly-locally-contractible-implies-not-contains-beta-nat: A space that is totally path disconnected and weakly locally contractible does not contain a copy of $\beta\mathbb{N}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    ¬(TopologyByExample.ContainsBetaNat X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T526 _ _ hn inferInstance h2)
-- totally-path-disconnected-weakly-locally-contractible-implies-quasi-sober: A space that is totally path disconnected and weakly locally contractible is quasi-sober
example (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    QuasiSober X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T370 _ _ hn inferInstance h2)
-- totally-separated-implies-t2: Totally separated spaces are Hausdorff
example (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] :
    T2Space X :=
    inferInstance
-- totally-separated-weakly-contractible-implies-finitely-many-orbits: A space that is totally separated and weakly contractible has finitely many homeomorphism orbits
example (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T695 _ _ hn inferInstance h2)
-- tower-number-at-most-continuum: The tower number is at most the continuum
noncomputable example := @TopologyByExample.towerNumber_le_continuum
assert_standard_axioms TopologyByExample.towerNumber_le_continuum
-- trivial-positive-homotopy-implies-trivial-positive-homology: Vanishing of positive homology from vanishing of positive homotopy groups
noncomputable example := @TopologyByExample.ComponentHomology.vanishing
assert_standard_axioms TopologyByExample.ComponentHomology.vanishing
-- truncated-bounded-metric: Truncation gives an equivalent bounded metric
noncomputable example := @TopologyByExample.BoundedMetrics.cappedMetric_spec
assert_standard_axioms TopologyByExample.BoundedMetrics.cappedMetric_spec
-- two-level-group-cover: A regular covering of a two-level space
noncomputable example := @TopologyByExample.TwoTops.Cover.covering
assert_standard_axioms TopologyByExample.TwoTops.Cover.covering
-- two-level-group-quotient: Every group is a quotient of the fundamental group of a locally finite space
noncomputable example := @TopologyByExample.TwoTops.quotient
assert_standard_axioms TopologyByExample.TwoTops.quotient
-- two-pole-extension-compact: Two-pole extensions are compact
example (X : Type u) [TopologicalSpace X] :
    ((CompactSpace (TopologyByExample.TwoPoleExtension X))) :=
    TopologyByExample.TwoPoleExtension.compact
-- two-pole-extension-dim-at-most-one: Two-pole extensions have covering dimension at most one
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.DimAtMostOneSpace (TopologyByExample.TwoPoleExtension X))) :=
    TopologyByExample.TwoPoleExtension.dimension
-- two-pole-extension-homology: Two-pole extensions shift positive singular homology up one degree
noncomputable example := @TopologyByExample.TwoPoleExtension.shifted
assert_standard_axioms TopologyByExample.TwoPoleExtension.shifted
-- ultraconnected-has-closed-point-implies-has-focal-point: A closed point of an ultraconnected space is focal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.HasClosedPoint X] :
    TopologyByExample.HasFocalPoint X :=
    TopologyByExample.HasFocalPoint.of_ultraconnected_closed
-- ultraconnected-has-countable-dispersion-set-implies-sigma-compact: Ultraconnected, Has a countable dispersion set implies σ-compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.HasCountableDispersionSet X] :
    SigmaCompactSpace X :=
    TopologyByExample.UltraconnectedSpace.sigmaCompact_of_countableDispersion
-- ultraconnected-implies-dim-at-most-one: Ultraconnected spaces have dimension at most one
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    TopologyByExample.DimAtMostOneSpace X :=
    TopologyByExample.PolishSpaces.dimAtMostOne_of_ultraconnected
-- ultraconnected-implies-normal: Ultraconnected spaces are normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    NormalSpace X :=
    inferInstance
-- ultraconnected-implies-strongly-collectionwise-normal: Ultraconnected spaces are strongly collectionwise normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    TopologyByExample.StronglyCollectionwiseNormalSpace X :=
    TopologyByExample.SatV3.stronglyCollectionwiseNormalSpace_of_ultraconnected
-- ultrametrizable-implies-ultranormal: Ultrametrizable spaces are ultranormal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltrametrizableSpace X] :
    TopologyByExample.UltranormalSpace X :=
    TopologyByExample.ultranormal_of_ultrametrizable
-- ultranormal-implies-normal: Ultranormal spaces are normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltranormalSpace X] :
    NormalSpace X :=
    TopologyByExample.normal_of_ultranormal
-- ultranormal-implies-weakly-infinite-dimensional: Ultranormal spaces are weakly infinite-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltranormalSpace X] :
    TopologyByExample.WeaklyInfiniteDimensionalSpace X :=
    TopologyByExample.SatV3.weaklyInfiniteDimensional_of_ultranormal
-- ultraparacompact-connected-nonempty-implies-has-focal-point: Nonempty connected ultraparacompact spaces have a focal point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraparacompactSpace X] [PreconnectedSpace X] (h3 : ¬(IsEmpty X)) :
    TopologyByExample.HasFocalPoint X :=
    TopologyByExample.HasFocalPoint.of_ultraparacompact_connected h3
-- ultraparacompact-implies-semilocally-simply-connected: Ultraparacompact spaces are semilocally simply connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.LocalHomotopy.SemiSimple (X) :=
    TopologyByExample.UltraparacompactSpace.semiSimple
-- ultraparacompact-implies-torsion-free-fundamental-group: Ultraparacompact spaces have torsion-free fundamental groups
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X :=
    TopologyByExample.UltraparacompactSpace.torsionFreePiOne
-- unbounded-on-long-final-segments: Self-maps homotopic to the identity on long final segments
noncomputable example := @TopologyByExample.LongLineMultiplication.unbounded
assert_standard_axioms TopologyByExample.LongLineMultiplication.unbounded
-- uniform-cone-arc-connected: Uniform-height cones over Hausdorff spaces are arc connected
example (X : Type u) [TopologicalSpace X] :
    ((T2Space X) → (TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.UniformCone X))) :=
    fun h ↦ by let := h; exact TopologyByExample.UniformCone.injectivelyPathConnectedSpace
-- uniform-cone-corson-compact: Uniform-height cones and Corson compactness
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone X)) ↔ (TopologyByExample.CorsonCompactSpace X) :=
    TopologyByExample.CompactHausdorff.uniformCone_corsonCompact_iff
-- uniform-cone-countable-pi-character: The uniform-height cone has countable π-character iff its base does
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountablePiCharacter (TopologyByExample.UniformCone X)) ↔ (TopologyByExample.CountablePiCharacter X) :=
    TopologyByExample.CountablePiCharacter.uniformCone
-- uniform-cone-countable-tightness-reflection: Countable tightness of a uniform-height cone passes to the base
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone X)) → (TopologyByExample.CountablyTightSpace X)) :=
    fun h ↦ by let := h; exact TopologyByExample.SatV3.countablyTightSpace_of_uniformCone
-- uniform-cone-countable-tightness: Uniform-height cones over compact Hausdorff spaces and countable tightness
example (X : Type u) [TopologicalSpace X] :
    ((CompactSpace X) → (T2Space X) → (TopologyByExample.CountablyTightSpace X) → (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone X))) ∧ ((CompactSpace X) → (T2Space X) → (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone X)) → (TopologyByExample.CountablyTightSpace X)) :=
    ⟨fun h1 h2 h3 ↦ by let := h1; let := h2; exact (TopologyByExample.CompactHausdorff.uniformCone_countablyTight_iff).mpr h3, fun h1 h2 h3 ↦ by let := h1; let := h2; exact (TopologyByExample.CompactHausdorff.uniformCone_countablyTight_iff).mp h3⟩
-- uniform-cone-countably-metacompact: Uniform-height cones and countable metacompactness
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.CountablyMetacompactSpace X) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UniformCone X))) ∧ ((TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UniformCone X)) → (TopologyByExample.CountablyMetacompactSpace X)) :=
    ⟨fun _ ↦ TopologyByExample.UniformCone.countablyMetacompactSpace, fun _ ↦ TopologyByExample.UniformCone.countablyMetacompactSpace_of⟩
-- uniform-cone-dyadic: Uniform-height cones over dyadic compacta are dyadic
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] :
    TopologyByExample.DyadicSpace (TopologyByExample.UniformCone X) :=
    TopologyByExample.CompactHausdorff.uniformCone_dyadic
-- uniform-cone-first-countable: Uniform-height cones and first countability
example (X : Type u) [TopologicalSpace X] :
    (FirstCountableTopology (TopologyByExample.UniformCone X)) ↔ (FirstCountableTopology X) :=
    TopologyByExample.UniformCone.firstCountableTopology_iff
-- uniform-cone-hereditarily-lindelof: Uniform-height cones and hereditary Lindelöfness
example (X : Type u) [TopologicalSpace X] :
    (HereditarilyLindelofSpace (TopologyByExample.UniformCone X)) ↔ (HereditarilyLindelofSpace X) :=
    TopologyByExample.SatW1.uniformCone_hereditarilyLindelofSpace_iff
-- uniform-cone-lindelof: Uniform-height cones and the Lindelöf property
example (X : Type u) [TopologicalSpace X] :
    (LindelofSpace (TopologyByExample.UniformCone X)) ↔ (LindelofSpace X) :=
    TopologyByExample.UniformCone.lindelofSpace_iff
-- uniform-cone-locally-path-connected-reflection: Local path connectedness of a uniform-height cone passes to its original space
example (X : Type u) [TopologicalSpace X] :
    ((LocallyPathConnectedSpace (TopologyByExample.UniformCone X)) → (LocallyPathConnectedSpace X)) :=
    fun h ↦ by let := h; exact TopologyByExample.UniformCone.locallyPathConnectedSpace_of
-- uniform-cone-not-completely-normal: Uniform-height cones over non-perfectly-normal spaces are not completely normal
example (X : Type u) [TopologicalSpace X] :
    ((CompletelyNormalSpace (TopologyByExample.UniformCone X)) → (PerfectlyNormalSpace X)) :=
    fun hq ↦ by_contra fun hnp ↦ TopologyByExample.CompactHausdorff.uniformCone_not_completelyNormal_of_not_perfectlyNormal hnp hq
-- uniform-cone-not-linearly-orderable: Uniform-height cones over infinite spaces are not linearly orderable
example (X : Type u) [TopologicalSpace X] :
    ((∃ o : LinearOrder (TopologyByExample.UniformCone X), @OrderTopology (TopologyByExample.UniformCone X) _ o.toPreorder) → (Finite X)) :=
    fun hq ↦ by_contra fun hnp ↦ TopologyByExample.CompactHausdorff.uniformCone_not_linearlyOrderable_of_not_finite hnp hq
-- uniform-cone-not-zero-dimensional: Uniform-height cones over nonempty spaces are not zero-dimensional
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((ZeroDimensionalSpace (TopologyByExample.UniformCone X)) → False) :=
    TopologyByExample.CompactHausdorff.uniformCone_not_zeroDimensional
-- uniform-cone-second-countable: Uniform-height cones preserve second countability
example (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    SecondCountableTopology (TopologyByExample.UniformCone X) :=
    TopologyByExample.UniformCone.secondCountableTopology
-- uniform-cone-separable: Uniform-height cones and separability
example (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone X)) ↔ (TopologicalSpace.SeparableSpace X) :=
    TopologyByExample.UniformCone.separableSpace_iff
-- uniform-cone-sequentially-compact: Uniform-height cones and sequential compactness
example (X : Type u) [TopologicalSpace X] :
    (SeqCompactSpace (TopologyByExample.UniformCone X)) ↔ (SeqCompactSpace X) :=
    TopologyByExample.UniformCone.seqCompactSpace_iff
-- uniform-cone-sigma-compact: Uniform-height cones and σ-compactness
example (X : Type u) [TopologicalSpace X] :
    (SigmaCompactSpace (TopologyByExample.UniformCone X)) ↔ (SigmaCompactSpace X) :=
    TopologyByExample.UniformCone.sigmaCompactSpace_iff
-- uniform-cone-t0: Uniform-height cones and T₀
example (X : Type u) [TopologicalSpace X] :
    ((T0Space X) → (T0Space (TopologyByExample.UniformCone X))) ∧ ((T0Space (TopologyByExample.UniformCone X)) → (T0Space X)) :=
    ⟨fun _ ↦ TopologyByExample.UniformCone.t0Space, fun _ ↦ TopologyByExample.UniformCone.t0Space_of⟩
-- uniform-cone-t2: Uniform-height cones preserve the Hausdorff property
example (X : Type u) [TopologicalSpace X] [T2Space X] :
    T2Space (TopologyByExample.UniformCone X) :=
    inferInstance
-- uniform-cone-urysohn: Uniform-height cones and the Urysohn property
example (X : Type u) [TopologicalSpace X] :
    ((T25Space X) → (T25Space (TopologyByExample.UniformCone X))) ∧ ((T25Space (TopologyByExample.UniformCone X)) → (T25Space X)) :=
    ⟨fun _ ↦ TopologyByExample.UniformCone.t25Space, fun _ ↦ TopologyByExample.UniformCone.t25Space_of⟩
-- unique-sequential-limits-cardinality-less-than-c-implies-totally-path-disconnected: Spaces with unique sequential limits and fewer than continuum many points are totally path disconnected
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) [TopologyByExample.UniqueSequentialLimitsSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.SatH.totallyPathDisconnectedSpace_of_uniqueSequentialLimits_of_mk_lt_continuum h1
-- uniquely-homogeneous-implies-homogeneous: Uniquely homogeneous spaces are homogeneous
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.HomeoGroups.uniquelyHomogeneous_homogeneous
-- uniquely-homogeneous-semilocal: Semilocal simple connectivity descends from the uniquely homogeneous extension
noncomputable example := @TopologyByExample.RigidStarTree.semiSimple
assert_standard_axioms TopologyByExample.RigidStarTree.semiSimple
-- urysohns-lemma: Urysohn's lemma
noncomputable example := @exists_continuous_zero_one_of_isClosed
assert_standard_axioms exists_continuous_zero_one_of_isClosed
-- van-douwen-d-space-from-closed-subspace: Extending the D-space property across isolated points
noncomputable example := @TopologyByExample.VanDouwenDSpace.of_closed_subspace
assert_standard_axioms TopologyByExample.VanDouwenDSpace.of_closed_subspace
-- vector-local-coordinate: A continuous coordinate for short translations
noncomputable example := @TopologyByExample.RealVectorTopologySpace.local_coordinate
assert_standard_axioms TopologyByExample.RealVectorTopologySpace.local_coordinate
-- w-space-hemicompact-implies-weakly-locally-compact: Hemicompact $W$-spaces are weakly locally compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.WSpace X] [TopologyByExample.CompactTests.Hemicompact X] :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.SatA.wSpace_hemicompact_weaklyLocallyCompact
-- w-space-implies-alpha-1: Every $W$-space is $\alpha_1$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.WSpace X] :
    TopologyByExample.Alpha.Space .one X :=
    TopologyByExample.WSpace.alpha
-- weak-hausdorff-compact-hausdorff-image: Compact Hausdorff images in weak Hausdorff spaces
noncomputable example := @TopologyByExample.CompactTests.hausdorff_image
assert_standard_axioms TopologyByExample.CompactTests.hausdorff_image
-- weak-hausdorff-gluing: Doubling a weak Hausdorff space along a thin set
noncomputable example := @TopologyByExample.EvaluationGlue.glued_weak
assert_standard_axioms TopologyByExample.EvaluationGlue.glued_weak
-- weakly-contractible-implies-acyclic: Weakly contractible spaces are acyclic
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.AcyclicSpace X :=
    TopologyByExample.LocalHomotopy.acyclic_of_weak h1
-- weakly-contractible-implies-nonempty: Weakly contractible spaces are nonempty
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ¬(IsEmpty X) :=
    fun h ↦ @TopologyByExample.ForbiddenTriples.a12_2 _ _ h1 h
-- weakly-contractible-implies-not-empty-space-property: A space that is weakly contractible is nonempty
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ¬(IsEmpty X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.a12_2 _ _ h1 hn)
-- weakly-contractible-implies-unique-path-class: The first two spheres and path classes
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    IsEmpty X ∨ SimplyConnectedSpace X :=
    TopologyByExample.LocalHomotopy.unique_paths h1
-- weakly-contractible-zero-dimensional-implies-homogeneous: A space that is weakly contractible and zero-dimensional is homogeneous
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.HomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T276 _ _ hn h1 inferInstance)
-- weakly-contractible-zero-dimensional-implies-p-space: A space that is weakly contractible and zero-dimensional is a P-space
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.PSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T486 _ _ hn h1 inferInstance)
-- weakly-contractible-zero-dimensional-implies-weakly-first-countable: A space that is weakly contractible and zero-dimensional is weakly first countable
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.RadialMore.Weak X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T254 _ _ h1 hn inferInstance)
-- weakly-infinite-dimensional-closed-cover: Weak infinite dimension and countable closed covers
noncomputable example := @TopologyByExample.WeaklyInfiniteDimensionalSpace.of_closed_cover
assert_standard_axioms TopologyByExample.WeaklyInfiniteDimensionalSpace.of_closed_cover
-- weakly-lindelof-sigma-locally-finite-base-implies-second-countable: A weakly Lindelöf space with a σ-locally finite base is second countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.WeaklyLindelofSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    SecondCountableTopology X :=
    TopologyByExample.WeaklyLindelofSpace.second_countable
-- weakly-locally-compact-nowhere-locally-compact-implies-subsingleton: Weak local compactness and nowhere local compactness
example (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [TopologyByExample.NowhereLocallyCompactSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_weaklyLocallyCompact_nowhere
-- weakly-locally-compact-para-lindelof-connected-implies-lindelof: Connected para-Lindelöf spaces with compact neighbourhoods
example (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [TopologyByExample.ParaLindelofSpace X] [PreconnectedSpace X] :
    LindelofSpace X :=
    TopologyByExample.CompactHausdorff.lindelof_of_para_connected
-- weakly-locally-compact-product-cofinitely-compact: A weakly locally compact product of nonempty spaces has only finitely many non-compact factors
noncomputable example := @TopologyByExample.finite_setOf_not_compactSpace_of_weaklyLocallyCompactSpace_pi
assert_standard_axioms TopologyByExample.finite_setOf_not_compactSpace_of_weaklyLocallyCompactSpace_pi
-- weakly-locally-compact-t2-gdelta-points-implies-first-countable: Locally compact Hausdorff spaces with $G_\delta$ points are first countable
example (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [T2Space X] (h3 : ∀ x : X, IsGδ ({x} : Set X)) :
    FirstCountableTopology X :=
    TopologyByExample.firstCountable_of_weaklyLocallyCompact_of_gdeltaPoints h3
-- weakly-locally-contractible-implies-weakly-locally-simply-connected: Weakly locally contractible spaces are weakly locally simply connected
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.LocalHomotopy.WeakLocalSimple (X) :=
    TopologyByExample.LocalHomotopy.simple_of_weak h1
-- wedge-acyclic-reflects: A closed-point wedge reflects acyclicity to its summands
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.AcyclicSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.AcyclicSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.AcyclicSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.AcyclicSpace Y)) :=
    ⟨fun hX hY h ↦ by let := hX; let := hY; exact TopologyByExample.SatX2.Wedge.acyclic_left_of_wedge h, fun hX hY h ↦ by let := hX; let := hY; exact TopologyByExample.SatX2.Wedge.acyclic_right_of_wedge h⟩
-- wedge-baire: Closed-point wedge sum preserves being a Baire space
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((BaireSpace X) → (BaireSpace Y) → (BaireSpace (TopologyByExample.ClosedPointWedge X Y))) :=
    TopologyByExample.wedge_baireSpace
-- wedge-corson-compact: Closed-point wedges and Corson compactness
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CorsonCompactSpace X) → (TopologyByExample.CorsonCompactSpace Y) → (TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.CorsonCompactSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.CorsonCompactSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_corsonCompact_iff).mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_corsonCompact_iff).mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_corsonCompact_iff).mp h).2⟩
-- wedge-countable-extent: Closed-point wedge sum preserves countable extent
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set Y, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set (TopologyByExample.ClosedPointWedge X Y), ¬ s.Countable → ∃ x, AccPt x (𝓟 s))) :=
    TopologyByExample.wedge_countableExtent
-- wedge-countable-tightness: Closed-point wedges and countable tightness
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CountablyTightSpace X) → (TopologyByExample.CountablyTightSpace Y) → (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.CountablyTightSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.CountablyTightSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_countablyTight_iff).mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_countablyTight_iff).mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_countablyTight_iff).mp h).2⟩
-- wedge-countable: Countability and closed-point wedges
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (Countable X) → (Countable Y) → (Countable (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (Countable (TopologyByExample.ClosedPointWedge X Y)) → (Countable X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (Countable (TopologyByExample.ClosedPointWedge X Y)) → (Countable Y)) :=
    ⟨fun _ _ hx hy ↦ (TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).countable_iff.mpr ⟨hx,hy⟩, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).countable_iff.mp h).1, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).countable_iff.mp h).2⟩
-- wedge-cozero-isolated: A cozero complemented wedge with a hyperconnected summand
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (PerfectlyNormalSpace X) → (PreirreducibleSpace Y) → (Nontrivial Y) → (TopologyByExample.CozeroComplementedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.HasIsolatedPoint X)) :=
    fun hX hY hN hH hD h ↦ by let := hX; let := hY; let := hN; let := hH; let := hD; exact TopologyByExample.ClosedPointWedge.isolated_of_cozero h
-- wedge-d-space: A closed-point wedge is a $d$-space iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.DSpace X) → (TopologyByExample.DSpace Y) → (TopologyByExample.DSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.DSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.DSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.DSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.DSpace Y)) :=
    ⟨fun hX hY hx hy ↦ by let := hX; let := hY; exact TopologyByExample.ClosedPointWedge.dSpace_iff.mpr ⟨hx, hy⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.dSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.dSpace_iff.mp h).2⟩
-- wedge-dispersion-t1-t1: Closed-point wedges of T₁ and T₁ dispersion-point spaces have a dispersion point
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T1Space X) → (T1Space Y) → (TopologyByExample.HasDispersionPoint X) → (TopologyByExample.HasDispersionPoint Y) → (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge X Y))) :=
    fun hX hY h1 h2 hd1 hd2 ↦ by let := hX; let := hY; let := h1; let := h2; let := hd1; let := hd2; exact TopologyByExample.ClosedPointWedge.hasDispersionPoint_of_t1_t1
-- wedge-dispersion-ultra-ultra: Closed-point wedges of ultraconnected and ultraconnected dispersion-point spaces have a dispersion point
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.UltraconnectedSpace Y) → (TopologyByExample.HasDispersionPoint X) → (TopologyByExample.HasDispersionPoint Y) → (TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge X Y))) :=
    fun hX hY h1 h2 hd1 hd2 ↦ by let := hX; let := hY; let := h1; let := h2; let := hd1; let := hd2; exact TopologyByExample.ClosedPointWedge.hasDispersionPoint_of_ultraconnected_ultraconnected
-- wedge-embeddable-in-real-line-reflects: Closed-point wedges reflect embeddability in the real line
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.EmbeddableInRealLine (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.EmbeddableInRealLine X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.EmbeddableInRealLine (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.EmbeddableInRealLine Y)) :=
    ⟨fun hX hY h ↦ by let := hX; let := hY; let := h; exact TopologyByExample.PolishSpaces.wedge_embeddableInRealLine_left (Y := Y), fun hX hY h ↦ by let := hX; let := hY; let := h; exact TopologyByExample.PolishSpaces.wedge_embeddableInRealLine_right (X := X)⟩
-- wedge-frechet-urysohn: Closed-point wedges and the Fréchet–Urysohn property
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (FrechetUrysohnSpace X) → (FrechetUrysohnSpace Y) → (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge X Y)) → (FrechetUrysohnSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge X Y)) → (FrechetUrysohnSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_frechetUrysohn_iff).mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_frechetUrysohn_iff).mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_frechetUrysohn_iff).mp h).2⟩
-- wedge-functionally-hausdorff: Closed-point wedges and functionally Hausdorff
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.FunctionallyHausdorffSpace X) → (TopologyByExample.FunctionallyHausdorffSpace Y) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.FunctionallyHausdorffSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.FunctionallyHausdorffSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.functionallyHausdorffSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.functionallyHausdorffSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.functionallyHausdorffSpace_iff.mp h).2⟩
-- wedge-has-closed-point: Closed-point wedges have a closed point
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge X Y))) :=
    TopologyByExample.ClosedPointWedge.hasClosedPoint
-- wedge-hereditarily-separable: Closed-point wedges and hereditary separability
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.HereditarilySeparableSpace X) → (TopologyByExample.HereditarilySeparableSpace Y) → (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.HereditarilySeparableSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.HereditarilySeparableSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_hereditarilySeparable_iff).mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_hereditarilySeparable_iff).mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_hereditarilySeparable_iff).mp h).2⟩
-- wedge-no-closed-point: The wedge when a summand has no closed point
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) ∨ (Subsingleton (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint Y) ∨ (Subsingleton (TopologyByExample.ClosedPointWedge X Y))) :=
    ⟨or_iff_not_imp_left.mpr (fun h ↦ TopologyByExample.Factors.wedge_fallback (fun hxy ↦ h hxy.1)), or_iff_not_imp_left.mpr (fun h ↦ TopologyByExample.Factors.wedge_fallback (fun hxy ↦ h hxy.2))⟩
-- wedge-no-isolated-point: Closed-point wedges of crowded spaces have no isolated points
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.HasIsolatedPoint Y)) :=
    fun hX hY h ↦ by let := hX; let := hY; exact (Classical.em (TopologyByExample.HasIsolatedPoint X)).imp id fun h1 ↦ Classical.byContradiction fun h2 ↦ TopologyByExample.PolishSpaces.wedge_not_hasIsolatedPoint h1 h2 h
-- wedge-normal: Closed-point wedges and normal
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (NormalSpace X) → (NormalSpace Y) → (NormalSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (NormalSpace (TopologyByExample.ClosedPointWedge X Y)) → (NormalSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (NormalSpace (TopologyByExample.ClosedPointWedge X Y)) → (NormalSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.normalSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.normalSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.normalSpace_iff.mp h).2⟩
-- wedge-not-biconnected-left: Wedging a connected space without a dispersion point with a connected nontrivial space is not biconnected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (PreconnectedSpace X) → (PreconnectedSpace Y) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.HasDispersionPoint X)) :=
    fun hX hY hc1 hc2 hb ↦ by by_contra hnd; let := hX; let := hY; let := hc1; let := hc2; exact TopologyByExample.ClosedPointWedge.not_biconnectedSpace_of_not_hasDispersionPoint_left hnd hb
-- wedge-not-homogeneous-lc-nlc: Closed-point wedges mixing locally compact and nowhere locally compact summands are not homogeneous
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T2Space X) → (LocallyCompactSpace X) → (TopologyByExample.NowhereLocallyCompactSpace Y) → (TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedPointWedge X Y)) → False) :=
    fun hX hY ht2 hlc hnlc ↦ by let := hX; let := hY; let := ht2; let := hlc; let := hnlc; exact TopologyByExample.PolishSpaces.wedge_not_homogeneous_of_locallyCompact_nowhereLocallyCompact
-- wedge-not-nlc-lc-crowded: Closed-point wedges with a crowded locally compact Hausdorff summand are not nowhere locally compact
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T2Space X) → (LocallyCompactSpace X) → (TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.HasIsolatedPoint X)) :=
    fun hX hY ht2 hlc hnlc ↦ by let := hX; let := hY; let := ht2; let := hlc; exact Classical.byContradiction fun hno ↦ TopologyByExample.PolishSpaces.wedge_not_nowhereLocallyCompact_of_lc_crowded_left (Y := Y) hno hnlc
-- wedge-nowhere-locally-compact: Closed-point wedges of nowhere locally compact spaces
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.NowhereLocallyCompactSpace X) → (TopologyByExample.NowhereLocallyCompactSpace Y) → (TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.ClosedPointWedge X Y))) :=
    fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.PolishSpaces.wedge_nowhereLocallyCompact
-- wedge-punctiform: Closed-point wedges and punctiformity
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.PunctiformSpace X) → (TopologyByExample.PunctiformSpace Y) → (TopologyByExample.PunctiformSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.PunctiformSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.PunctiformSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.PunctiformSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.PunctiformSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.PolishSpaces.wedge_punctiform_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.PolishSpaces.wedge_punctiform_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.PolishSpaces.wedge_punctiform_iff.mp h).2⟩
-- wedge-sigma-compact: Closed-point wedges and σ-compactness
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SigmaCompactSpace X) → (SigmaCompactSpace Y) → (SigmaCompactSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SigmaCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (SigmaCompactSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SigmaCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (SigmaCompactSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.sigmaCompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.sigmaCompactSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.sigmaCompactSpace_iff.mp h).2⟩
-- wedge-sober: A closed-point wedge is sober iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.SoberSpace X) → (TopologyByExample.SoberSpace Y) → (TopologyByExample.SoberSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.SoberSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.SoberSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.SoberSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.SoberSpace Y)) :=
    ⟨fun hX hY hx hy ↦ by let := hX; let := hY; exact TopologyByExample.ClosedPointWedge.soberSpace_iff.mpr ⟨hx, hy⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.soberSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.soberSpace_iff.mp h).2⟩
-- wedge-strongly-connected: Closed-point wedges and strongly connected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.StronglyConnectedSpace X) → (TopologyByExample.StronglyConnectedSpace Y) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.StronglyConnectedSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.StronglyConnectedSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.stronglyConnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.stronglyConnectedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.stronglyConnectedSpace_iff.mp h).2⟩
-- wedge-t0: Closed-point wedges and T₀
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T0Space X) → (T0Space Y) → (T0Space (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T0Space (TopologyByExample.ClosedPointWedge X Y)) → (T0Space X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T0Space (TopologyByExample.ClosedPointWedge X Y)) → (T0Space Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.t0Space_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.t0Space_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.t0Space_iff.mp h).2⟩
-- wedge-t2: Closed-point wedges and Hausdorff
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T2Space X) → (T2Space Y) → (T2Space (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T2Space (TopologyByExample.ClosedPointWedge X Y)) → (T2Space X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T2Space (TopologyByExample.ClosedPointWedge X Y)) → (T2Space Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.t2Space_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.t2Space_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.t2Space_iff.mp h).2⟩
-- wedge-totally-disconnected: Closed-point wedges and totally disconnected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TotallyDisconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TotallyDisconnectedSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TotallyDisconnectedSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.totallyDisconnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.totallyDisconnectedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.totallyDisconnectedSpace_iff.mp h).2⟩
-- wedge-weakly-infinite-dimensional: Closed-point wedges and weak infinite-dimensionality
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.WeaklyInfiniteDimensionalSpace X) → (TopologyByExample.WeaklyInfiniteDimensionalSpace Y) → (TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.WeaklyInfiniteDimensionalSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.WeaklyInfiniteDimensionalSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.WeaklyInfiniteDimensionalSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.PolishSpaces.wedge_weaklyInfiniteDimensional_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.PolishSpaces.wedge_weaklyInfiniteDimensional_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.PolishSpaces.wedge_weaklyInfiniteDimensional_iff.mp h).2⟩
-- wedge-zero-dimensional: Closed-point wedges and zero-dimensional
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (ZeroDimensionalSpace X) → (ZeroDimensionalSpace Y) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge X Y)) → (ZeroDimensionalSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge X Y)) → (ZeroDimensionalSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.zeroDimensionalSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.zeroDimensionalSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.zeroDimensionalSpace_iff.mp h).2⟩
-- weight-at-most-c-implies-density-at-most-c: A space that has weight at most $\mathfrak{c}$ has density at most continuum
example (X : Type u) [TopologicalSpace X] [TopologyByExample.WeightAtMostContinuum X] :
    TopologyByExample.Cardinals.density X ≤ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.c2_1 _ _ inferInstance hn)
-- well-order-not-perfectly-normal: A well order in which countable sets are bounded is not perfectly normal
noncomputable example := @TopologyByExample.not_perfectlyNormalSpace_of_bddAbove_of_countable
assert_standard_axioms TopologyByExample.not_perfectlyNormalSpace_of_bddAbove_of_countable
-- zero-dimensional-implies-abelian-fundamental-group: Zero-dimensional spaces have abelian fundamental groups
example (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] :
    TopologyByExample.AbelianFundamentalGroupSpace X :=
    TopologyByExample.LocalHomotopy.abelian_of_zeroDimensional
-- zero-dimensional-implies-countable-dimensional: Zero-dimensional spaces are countable-dimensional
example (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] :
    TopologyByExample.CountableDimensionalSpace X :=
    TopologyByExample.PolishSpaces.zeroDimensional_countableDimensional
-- zero-dimensional-implies-finite-fundamental-group: Zero-dimensional spaces have finite fundamental groups
example (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] :
    TopologyByExample.FiniteFundamentalGroupSpace X :=
    TopologyByExample.LocalHomotopy.finite_of_zeroDimensional
-- zero-dimensional-implies-torsion-free-homology: Zero-dimensional spaces have torsion-free homology
example (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] :
    TopologyByExample.TorsionFreeHomologySpace X :=
    TopologyByExample.LocalHomotopy.torsionFreeHomology_of_zeroDimensional
-- zero-dimensional-pathless-kolmogorov-quotient: The Kolmogorov quotient of a zero-dimensional space is totally path disconnected
noncomputable example := @TopologyByExample.LocalHomotopy.pathlessQuotient
assert_standard_axioms TopologyByExample.LocalHomotopy.pathlessQuotient
-- zero-dimensional-polish-torsion-homeo-implies-finite: Zero-dimensional Polish spaces with a torsion homeomorphism group are finite
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [SecondCountableTopology X] [ZeroDimensionalSpace X] [TopologyByExample.TorsionHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.polish_zeroDim_torsion_finite
-- zero-dimensional-t0-implies-totally-separated: Zero-dimensional T₀ spaces are totally separated
example (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] [T0Space X] :
    TotallySeparatedSpace X :=
    inferInstance

end TopologyByExample.Generated.ContentCheck.Theorems03
