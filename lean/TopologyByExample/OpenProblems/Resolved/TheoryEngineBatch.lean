/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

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
public import TopologyByExample.ForbiddenTriples.LocalChains
public import TopologyByExample.ForbiddenTriples.LocalCharts
public import TopologyByExample.ForbiddenTriples.LocalPaths
public import TopologyByExample.ForbiddenTriples.LocalSpheres
public import TopologyByExample.ForbiddenTriples.LocalTransitive
public import TopologyByExample.ForbiddenTriples.Separation
public import TopologyByExample.ForbiddenTriples.SeparationSequences
public import TopologyByExample.ForbiddenTriples.SeparationTransitive
public import TopologyByExample.ForbiddenTriples.SeparationUniform
public import TopologyByExample.Spaces.IntervalFan
public import TopologyByExample.Spaces.MarkedKernel
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.Resolved.DomainProfiles
public import TopologyByExample.OpenProblems.Resolved.DomainProfilesPart02
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedCWComplexes
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedCurated100Shard01
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedCurated100Shard02
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedCurated100Shard03
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedCurated100Shard04
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedCurated100Shard05
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedCurated100Shard06
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedCurated100Shard07
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedCurated100Shard08
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedCurated100Shard08Part02
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedDomains
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedHomeomorphisms
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedHomeomorphismsPart03
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedOtherProperties
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedOtherPropertiesPart02
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedOtherPropertiesPart03
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedPolish
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedPolishPart02
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedPolishPart03
public import TopologyByExample.OpenProblems.Resolved.HomeomorphismProfiles
public import TopologyByExample.OpenProblems.Resolved.HomeomorphismProfilesPart02
public import TopologyByExample.OpenProblems.Resolved.HomeomorphismProfilesPart03
public import TopologyByExample.OpenProblems.Resolved.HomeomorphismProfilesPart04
public import TopologyByExample.OpenProblems.Resolved.HomeomorphismProfilesPart05
public import TopologyByExample.OpenProblems.Resolved.HomeomorphismProfilesPart06
public import TopologyByExample.OpenProblems.Resolved.HomeomorphismProfilesPart07
public import TopologyByExample.OpenProblems.Resolved.HomeomorphismProfilesPart08
public import TopologyByExample.OpenProblems.Resolved.HomeomorphismProfilesPart09
public import TopologyByExample.OpenProblems.Resolved.HomeomorphismProfilesPart10
public import TopologyByExample.OpenProblems.Resolved.MultiCatalogue
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart02
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart03
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart04
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart05
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart06
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart07
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart08
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart09
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart10
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart11
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart12
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart13
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart14
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart15
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart19
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart20
public import TopologyByExample.OpenProblems.Resolved.ProfilesMulti
public import TopologyByExample.OpenProblems.Resolved.ProfilesMultiPart02
public import TopologyByExample.OpenProblems.Resolved.ProfilesMultiPart03
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CocountableRefinement
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.HedgehogCone
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SmythPowerdomain.Rat
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Slices.FiniteT0.Components
public import TopologyByExample.Slices.FiniteT0.HomologyBridge
public import TopologyByExample.Spaces.BaseLevels
public import TopologyByExample.Spaces.BlockTrees
public import TopologyByExample.Spaces.CocountableBouquet
public import TopologyByExample.Spaces.ColumnLimitProfile
public import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
public import TopologyByExample.Spaces.DoorPairs
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.OrbitPairs
public import TopologyByExample.Spaces.QuasicomponentPairs
public import TopologyByExample.Spaces.StarMetrization
public import TopologyByExample.Spaces.TwoEndedQuadrant
public import TopologyByExample.Spaces.UltraconnectedSupports
public import TopologyByExample.Theorems.AlexandrovBiconnectedCoherent
public import TopologyByExample.Theorems.AlexandrovCountablyParacompact
public import TopologyByExample.Theorems.AlexandrovDSpaceScattered
public import TopologyByExample.Theorems.AlexandrovLocallyArcConnected
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AntiSequential
public import TopologyByExample.Theorems.AnticompactCoherent
public import TopologyByExample.Theorems.AnticompactRadialPSpace
public import TopologyByExample.Theorems.ArcConnectedObstructions
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcJoining
public import TopologyByExample.Theorems.ArcScattered
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BelowMeasurable
public import TopologyByExample.Theorems.BetaPairs
public import TopologyByExample.Theorems.BiconnectedPCoherent
public import TopologyByExample.Theorems.BiconnectedSmallNormal
public import TopologyByExample.Theorems.BiconnectedT0
public import TopologyByExample.Theorems.BiconnectedWellFiltered
public import TopologyByExample.Theorems.BinaryCW
public import TopologyByExample.Theorems.BlockPermutations
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.BouquetClassical
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWMonotoneNormal
public import TopologyByExample.Theorems.CWNormal
public import TopologyByExample.Theorems.CWSubmetrizable
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CardinalityBounds
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.CccSigmaLocallyFiniteBase
public import TopologyByExample.Theorems.CdhOrbits
public import TopologyByExample.Theorems.ChaberCountablyCompact
public import TopologyByExample.Theorems.ChainBases
public import TopologyByExample.Theorems.ChartCardinality
public import TopologyByExample.Theorems.ChoquetPairs
public import TopologyByExample.Theorems.ClopenLocalHomogeneity
public import TopologyByExample.Theorems.ClosedCompactTests
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentBaire
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.CoherentTotallyDisconnected
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CollectionwisePairs
public import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactBiconnectedAndIndiscreteTransfers
public import TopologyByExample.Theorems.CompactBiconnectedObstructions
public import TopologyByExample.Theorems.CompactGroupCcc
public import TopologyByExample.Theorems.CompactHausdorffBatch4ZfcTheorems
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffHereditarilyParacompactTheorems
public import TopologyByExample.Theorems.CompactHausdorffParacompactOrderTheorems
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
public import TopologyByExample.Theorems.CompactHausdorffTransfers
public import TopologyByExample.Theorems.CompactOpenBasisChoquet
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactRadialSeqCompact
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CompatibleGroupSeparation
public import TopologyByExample.Theorems.CompleteLocallyConnected
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.CompletelyNormalCoherent
public import TopologyByExample.Theorems.CompletelyNormalDSpaceSober
public import TopologyByExample.Theorems.CompletelyNormalNoetherianRadial
public import TopologyByExample.Theorems.CompletelyRegularPseudocompactBaire
public import TopologyByExample.Theorems.ConeIntegers
public import TopologyByExample.Theorems.ConnectedUltranormal
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.Consolidated.AffineRotations
public import TopologyByExample.Theorems.Consolidated.CWFirstHomology
public import TopologyByExample.Theorems.Consolidated.CantorOrbit
public import TopologyByExample.Theorems.Consolidated.Dimension
public import TopologyByExample.Theorems.Consolidated.DoubleMidset
public import TopologyByExample.Theorems.Consolidated.FreeBoolean
public import TopologyByExample.Theorems.Consolidated.FreeGroups
public import TopologyByExample.Theorems.Consolidated.HomogeneousED
public import TopologyByExample.Theorems.Consolidated.OcaTrivial
public import TopologyByExample.Theorems.Consolidated.OkunevProduct
public import TopologyByExample.Theorems.Consolidated.ReflexiveRepresentability
public import TopologyByExample.Theorems.Consolidated.SobolewskiContinuum
public import TopologyByExample.Theorems.Consolidated.TbeOp0172
public import TopologyByExample.Theorems.Consolidated.TbeOp0221
public import TopologyByExample.Theorems.Consolidated.TbeOp0322
public import TopologyByExample.Theorems.Consolidated.TbeOp0838
public import TopologyByExample.Theorems.Consolidated.TbeOp0932
public import TopologyByExample.Theorems.Consolidated.TbeOp1003
public import TopologyByExample.Theorems.Consolidated.TbeOp3236
public import TopologyByExample.Theorems.Consolidated.TbeOp3311
public import TopologyByExample.Theorems.Consolidated.TbeOp4000
public import TopologyByExample.Theorems.Consolidated.TbeOp4204
public import TopologyByExample.Theorems.Consolidated.TreeLike
public import TopologyByExample.Theorems.Consolidated.TreeLikePart02
public import TopologyByExample.Theorems.Consolidated.WijsmanBaire
public import TopologyByExample.Theorems.ContractibleOrder
public import TopologyByExample.Theorems.CoreCompactNormal
public import TopologyByExample.Theorems.CoreCompactPSpaceLocallyConnected
public import TopologyByExample.Theorems.CountableBaireCoherence
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.CountableClopenCovers
public import TopologyByExample.Theorems.CountableClopens
public import TopologyByExample.Theorems.CountableCoherentDirected
public import TopologyByExample.Theorems.CountableCompactBasis
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.CountableExtent
public import TopologyByExample.Theorems.CountableScottSobriety
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CountableSpreadGDelta
public import TopologyByExample.Theorems.CountableT1Metacompact
public import TopologyByExample.Theorems.CountableWellFiltered
public import TopologyByExample.Theorems.CountablyCompactFullNormality
public import TopologyByExample.Theorems.CountablyCompactPSpace
public import TopologyByExample.Theorems.CountablyCompactPerfectlyNormalWeight
public import TopologyByExample.Theorems.CountablyCompactRegular
public import TopologyByExample.Theorems.CountablyCompactSeqCompact
public import TopologyByExample.Theorems.CountablyInfinite
public import TopologyByExample.Theorems.CountablyParacompactSubmetrizable
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CoverPairs
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CuratedHundredResolutions
public import TopologyByExample.Theorems.CuratedPruningPass1
public import TopologyByExample.Theorems.CuratedPruningPass2
public import TopologyByExample.Theorems.CuratedPruningPass3
public import TopologyByExample.Theorems.CutPointExamples
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.DSpaceNoConvergentSequence
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.DieudonneRealcompact
public import TopologyByExample.Theorems.DimensionPairs
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtension
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DiscreteKernels
public import TopologyByExample.Theorems.DispersionHomotopy
public import TopologyByExample.Theorems.DispersionLocallyConnectedObstructions
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DispersionSetWellFiltered
public import TopologyByExample.Theorems.DispersionT0
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryFrontierTheorems
public import TopologyByExample.Theorems.DomainTheoryLandmarks
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.DoubleUltrafilterWeakHausdorff
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.EmbeddedArcs
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExtremallyDisconnectedLocallyConnected
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FewMapsConsequences
public import TopologyByExample.Theorems.FewOrbitActions
public import TopologyByExample.Theorems.FewerThanContinuum
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FiniteDimensionalSobriety
public import TopologyByExample.Theorems.FiniteHomotopyExamples
public import TopologyByExample.Theorems.FiniteNeighbourhoods
public import TopologyByExample.Theorems.FirstCountableGroup
public import TopologyByExample.Theorems.FixedMore
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FrechetCWBaire
public import TopologyByExample.Theorems.FullNormalCountableParacompact
public import TopologyByExample.Theorems.FullNormalSeparable
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullParacompact
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GeneralTopologyDefinitions
public import TopologyByExample.Theorems.GenericPairs
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.GoSpaceMonotonicallyNormal
public import TopologyByExample.Theorems.GoodManifoldPairs
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HalfLineCharts
public import TopologyByExample.Theorems.HarvestedImplications
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HereditarilyLindelofPSpaceLocallyConnected
public import TopologyByExample.Theorems.HereditarilyParacompactSober
public import TopologyByExample.Theorems.HereditaryCovering
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomogeneousNoetherian
public import TopologyByExample.Theorems.HomologyPairs
public import TopologyByExample.Theorems.HyperconnectedSobriety
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.InseparableActions
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.K3Pairs
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.KCSquareLocal
public import TopologyByExample.Theorems.KCSquareSober
public import TopologyByExample.Theorems.KOmegaSeparation
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.Lawrence.PressingDown
public import TopologyByExample.Theorems.LindelofCharacterBound
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LiphamLocallyConnectedObstructions
public import TopologyByExample.Theorems.LocalArcCardinality
public import TopologyByExample.Theorems.LocalBaseBounds
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalOrderMonotone
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LocallyCompactGroup
public import TopologyByExample.Theorems.LocallyConnectedOrder
public import TopologyByExample.Theorems.LocallyConnectedZeroDimensional
public import TopologyByExample.Theorems.LocallyRelativelyCompactStronglyParacompact
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetacompactnessSigmaLocallyFiniteBase
public import TopologyByExample.Theorems.MonotoneCover
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.NagataSmirnov
public import TopologyByExample.Theorems.NetworkExtensions
public import TopologyByExample.Theorems.NetworkKernels
public import TopologyByExample.Theorems.NetworkPairs
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.NoetherianDispersion
public import TopologyByExample.Theorems.NoetherianGames
public import TopologyByExample.Theorems.NoetherianGroups
public import TopologyByExample.Theorems.NoetherianLocallyPathConnected
public import TopologyByExample.Theorems.NoetherianParacompact
public import TopologyByExample.Theorems.NoetherianSemiregular
public import TopologyByExample.Theorems.NoetherianValues
public import TopologyByExample.Theorems.NoetherianWellFiltered
public import TopologyByExample.Theorems.NormalCountablyMetacompact
public import TopologyByExample.Theorems.NormalDimension
public import TopologyByExample.Theorems.NotT1BiconnectedNoDispersion
public import TopologyByExample.Theorems.OmegaBounded
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OpenOrbitDomain
public import TopologyByExample.Theorems.OpenOrbitSeparation
public import TopologyByExample.Theorems.OpenProblemTheorems
public import TopologyByExample.Theorems.OrderConnectedIntervals
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.OrderPairs
public import TopologyByExample.Theorems.OrderSeqCompact
public import TopologyByExample.Theorems.OrderTopology
public import TopologyByExample.Theorems.OrderedBound
public import TopologyByExample.Theorems.OrderedOrbitCounts
public import TopologyByExample.Theorems.OrderedShrinking
public import TopologyByExample.Theorems.OrdinalExamples
public import TopologyByExample.Theorems.OrdinalPerfectNormality
public import TopologyByExample.Theorems.PSpaceAnticompact
public import TopologyByExample.Theorems.PSpaceParacompact
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesCompactness
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.PairDensity
public import TopologyByExample.Theorems.PairLoops
public import TopologyByExample.Theorems.PairVectors
public import TopologyByExample.Theorems.ParacompactSigmaLocallyFinite
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PathClasses
public import TopologyByExample.Theorems.PathDispersionUltraconnected
public import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.PathsWithoutSequences
public import TopologyByExample.Theorems.PerfectShrinking
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PointClosureGDelta
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PointStrategies
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesExclusionsV3
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PropertyCombinations
public import TopologyByExample.Theorems.ProximalCovers
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.PseudocompactCovers
public import TopologyByExample.Theorems.PunctiformActions
public import TopologyByExample.Theorems.QuasiSoberCompactOpenBasis
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RealcompactFibres
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.RegularOpenAlgebra
public import TopologyByExample.Theorems.SampleTrivialResolutions
public import TopologyByExample.Theorems.ScatteredActions
public import TopologyByExample.Theorems.ScatteredObstructions
public import TopologyByExample.Theorems.ScatteredStudyObstructions
public import TopologyByExample.Theorems.ScottKOneSpace
public import TopologyByExample.Theorems.ScottPairs
public import TopologyByExample.Theorems.SecondCountableSubmetrizable
public import TopologyByExample.Theorems.SemimetrizableProperties
public import TopologyByExample.Theorems.SeparableCompression
public import TopologyByExample.Theorems.SeparableHereditarilyParacompact
public import TopologyByExample.Theorems.SeparablePSpaceLocallyConnected
public import TopologyByExample.Theorems.SeparablePSpaceLocallyPathConnected
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SeparationPairs
public import TopologyByExample.Theorems.SeparationQuotient
public import TopologyByExample.Theorems.SeparationQuotientProduct
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
public import TopologyByExample.Theorems.SharpOrbits
public import TopologyByExample.Theorems.SigmaCompactMetacompact
public import TopologyByExample.Theorems.SigmaCompactSubmetrizable
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SigmaRelativelyCompact
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SizeThreeGapResolutions
public import TopologyByExample.Theorems.SizeTwoGapResolutions
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallCardinalities
public import TopologyByExample.Theorems.SmallCardinalityLargeWeight
public import TopologyByExample.Theorems.SmallCardinalityPathDisconnected
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SmallHomotopy
public import TopologyByExample.Theorems.SpecializationContractions
public import TopologyByExample.Theorems.SpreadNormal
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechConstruction
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.StrategicSelection
public import TopologyByExample.Theorems.StrategicSelectionGames
public import TopologyByExample.Theorems.StronglyConnectedCovering
public import TopologyByExample.Theorems.StronglyConnectedHomology
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SubmetrizableCccCard
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TelgarskyMenger
public import TopologyByExample.Theorems.TightP
public import TopologyByExample.Theorems.TightnessNetworkBounds
public import TopologyByExample.Theorems.TorsionOrbits
public import TopologyByExample.Theorems.TotallyPathDisconnectedHomotopy
public import TopologyByExample.Theorems.TriageBatch2Theorems
public import TopologyByExample.Theorems.TriageBatch3Theorems
public import TopologyByExample.Theorems.TriageBatch4Theorems
public import TopologyByExample.Theorems.TriageBatch5Theorems
public import TopologyByExample.Theorems.TriageBatch6Theorems
public import TopologyByExample.Theorems.TriageBatch7Theorems
public import TopologyByExample.Theorems.TriageBatch9Theorems
public import TopologyByExample.Theorems.TripleCW
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraHomotopy
public import TopologyByExample.Theorems.UltraconnectedFixedPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UltrametricPairs
public import TopologyByExample.Theorems.UltranormalAndRealcompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.UniqueSequentialPaths
public import TopologyByExample.Theorems.UniqueTranslations
public import TopologyByExample.Theorems.WGroupEmbeddings
public import TopologyByExample.Theorems.WeakConvergence
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.WeightBounds
public import TopologyByExample.Theorems.WellFilteredKC
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets

/-!
# Theory-engine resolutions of open problems

Resolutions of 76 open problems derived directly by the theory engine
from the consolidated library and newly merged pull requests.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

set_option linter.style.longLine false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.TheoryEngineBatch

open Filter Topology

namespace Discovery.Proof21
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] [T0Space X] :
    TotallySeparatedSpace X :=
    inferInstance
theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.SoberSpace X] :
    T0Space X :=
    inferInstance
theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.soberSpace_of_t2Space
theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] :
    T2Space X :=
    inferInstance
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.AnticompactSpace X) (h1 : TopologyByExample.RealcompactSpace X) (h2 : ¬(TotallySeparatedSpace X)) :
    (TopologyByExample.AnticompactSpace X) ∧
    (TopologyByExample.RealcompactSpace X) ∧
    (¬(ZeroDimensionalSpace X)) := by
  have h3 : T2Space X := (@deriveProfileRule3 X t h1)
  have h4 : TopologyByExample.SoberSpace X := (@deriveProfileRule2 X t h3)
  have h5 : T0Space X := (@deriveProfileRule1 X t h4)
  have h6 : ¬(ZeroDimensionalSpace X) := (fun hx ↦ h2 (@deriveProfileRule0 X t hx h5))
  exact ⟨h0, h1, h6⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10057 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp10056.curated100Frontier10056
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof21
namespace Discovery.Proof22
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
    TopologyByExample.not_hasNontrivialConvergentSequence_of_anticompactSpace
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.AnticompactSpace X) (h1 : Cardinal.mk X = Cardinal.continuum) (h2 : TopologyByExample.HereditarilySeparableSpace X) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (TopologyByExample.HereditarilySeparableSpace X) ∧
    (¬(TopologyByExample.HasNontrivialConvergentSequence X)) := by
  have h3 : ¬(TopologyByExample.HasNontrivialConvergentSequence X) := (@deriveProfileRule0 X t h0)
  exact ⟨h1, h2, h3⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10072 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp9512.curated100Frontier9512
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof22
namespace Discovery.Proof23
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
    TopologyByExample.CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.ContainsBetaNat X) (h1 : TopologyByExample.HomogeneousSpace X) (h2 : TopologyByExample.SequentiallyDiscreteSpace X) :
    (TopologyByExample.ContainsBetaNat X) ∧
    (TopologyByExample.HomogeneousSpace X) ∧
    (¬(TopologyByExample.HasNontrivialConvergentSequence X)) := by
  have h3 : ¬(TopologyByExample.HasNontrivialConvergentSequence X) := (@deriveProfileRule0 X t h2)
  exact ⟨h0, h1, h3⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10076 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.SplitExtensions.op10303
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof23
namespace Discovery.Proof24
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.MetacompactSpace X] :
    TopologyByExample.CountablyMetacompactSpace X :=
    inferInstance
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.HereditarilySeparableSpace X) (h1 : TopologyByExample.SequentiallyDiscreteSpace X) (h2 : ¬(TopologyByExample.CountablyMetacompactSpace X)) :
    (TopologyByExample.HereditarilySeparableSpace X) ∧
    (TopologyByExample.SequentiallyDiscreteSpace X) ∧
    (¬(TopologyByExample.MetacompactSpace X)) := by
  have h3 : ¬(TopologyByExample.MetacompactSpace X) := (fun hx ↦ h2 (@deriveProfileRule0 X t hx))
  exact ⟨h0, h1, h3⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10097 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp10252.curated100Frontier10252
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof24
namespace Discovery.Proof25
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
    TopologyByExample.CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.HereditarilySeparableSpace X) (h1 : TopologyByExample.SequentiallyDiscreteSpace X) (h2 : ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)) :
    (TopologyByExample.HereditarilySeparableSpace X) ∧
    (¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)) ∧
    (¬(TopologyByExample.HasNontrivialConvergentSequence X)) := by
  have h3 : ¬(TopologyByExample.HasNontrivialConvergentSequence X) := (@deriveProfileRule0 X t h1)
  exact ⟨h0, h2, h3⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10125 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp8713.curated100Frontier8713
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof25
namespace Discovery.Proof26
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.CompactHausdorff.frechetUrysohn_radial
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.FixedPointProperty X) (h1 : PerfectlyNormalSpace X) (h2 : ¬(TopologyByExample.RadialSpace X)) :
    (TopologyByExample.FixedPointProperty X) ∧
    (PerfectlyNormalSpace X) ∧
    (¬(FrechetUrysohnSpace X)) := by
  have h3 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h2 (@deriveProfileRule0 X t hx))
  exact ⟨h0, h1, h3⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10217 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp10671.curated100Frontier10671
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof26
namespace Discovery.Proof27
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
    TopologyByExample.CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.LocallyRelativelyCompactSpace X) (h1 : TopologyByExample.SequentiallyDiscreteSpace X) (h2 : ¬(BaireSpace X)) :
    (TopologyByExample.LocallyRelativelyCompactSpace X) ∧
    (¬(BaireSpace X)) ∧
    (¬(TopologyByExample.HasNontrivialConvergentSequence X)) := by
  have h3 : ¬(TopologyByExample.HasNontrivialConvergentSequence X) := (@deriveProfileRule0 X t h1)
  exact ⟨h0, h2, h3⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10363 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp10357.curated100Frontier10357
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof27
namespace Discovery.Proof28
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.CompactHausdorff.frechetUrysohn_radial
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.HomogeneousSpace X) (h1 : TopologicalSpace.NoetherianSpace X) (h2 : ¬(TopologyByExample.RadialSpace X)) :
    (TopologyByExample.HomogeneousSpace X) ∧
    (TopologicalSpace.NoetherianSpace X) ∧
    (¬(FrechetUrysohnSpace X)) := by
  have h3 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h2 (@deriveProfileRule0 X t hx))
  exact ⟨h0, h1, h3⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10387 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp10329.curated100Frontier10329
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof28
namespace Discovery.Proof29
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.BiconnectedSpace X :=
    inferInstance
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.HasDispersionPoint X) (h1 : TopologyByExample.SemiregularSpace X) (h2 : ¬(TopologyByExample.CoherentSpace X)) :
    (TopologyByExample.BiconnectedSpace X) ∧
    (TopologyByExample.SemiregularSpace X) ∧
    (¬(TopologyByExample.CoherentSpace X)) := by
  have h3 : TopologyByExample.BiconnectedSpace X := (@deriveProfileRule0 X t h0)
  exact ⟨h3, h1, h2⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10401 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp10173.curated100Frontier10173
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof29
namespace Discovery.Proof30
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.BiconnectedSpace X :=
    inferInstance
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.HasDispersionPoint X) (h1 : TopologyByExample.LocallyRelativelyCompactSpace X) (h2 : ¬(TopologyByExample.CountablyParacompactSpace X)) :
    (TopologyByExample.BiconnectedSpace X) ∧
    (TopologyByExample.LocallyRelativelyCompactSpace X) ∧
    (¬(TopologyByExample.CountablyParacompactSpace X)) := by
  have h3 : TopologyByExample.BiconnectedSpace X := (@deriveProfileRule0 X t h0)
  exact ⟨h3, h1, h2⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10402 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp9939.curated100Frontier9939
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof30
namespace Discovery.Proof31
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] (h1 : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) :
    SigmaCompactSpace X :=
    TopologyByExample.sigmaCompactSpace_of_sigmaLocallyCompact h1
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.HasDispersionPoint X) (h1 : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) (h2 : ¬(TopologyByExample.PseudocompactSpace X)) :
    (TopologyByExample.HasDispersionPoint X) ∧
    (SigmaCompactSpace X) ∧
    (¬(TopologyByExample.PseudocompactSpace X)) := by
  have h3 : SigmaCompactSpace X := (@deriveProfileRule0 X t h1)
  exact ⟨h0, h3, h2⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10406 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp9409.curated100Frontier9409
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof31
namespace Discovery.Proof32
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [TopologyByExample.GDeltaSpace X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.SequentiallyDiscreteSpace.anticompactSpace_of_gdeltaSpace
theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    TopologyByExample.GDeltaSpace X :=
    TopologyByExample.GDeltaSpace.of_perfectlyNormal
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : PerfectlyNormalSpace X) (h1 : TopologyByExample.SequentiallyDiscreteSpace X) (h2 : ¬(TopologyByExample.MetacompactSpace X)) :
    (TopologyByExample.AnticompactSpace X) ∧
    (PerfectlyNormalSpace X) ∧
    (¬(TopologyByExample.MetacompactSpace X)) := by
  have h3 : TopologyByExample.GDeltaSpace X := (@deriveProfileRule1 X t h0)
  have h4 : TopologyByExample.AnticompactSpace X := (@deriveProfileRule0 X t h1 h3)
  exact ⟨h4, h0, h2⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10514 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp10179.curated100Frontier10179
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof32
namespace Discovery.Proof33
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] :
    LocallyPathConnectedSpace X :=
    inferInstance
theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [LocallyPathConnectedSpace X] :
    LocallyConnectedSpace X :=
    inferInstance
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.InjectivelyPathConnectedSpace X) (h1 : TopologyByExample.PSpace X) (h2 : ¬(LocallyConnectedSpace X)) :
    (TopologyByExample.InjectivelyPathConnectedSpace X) ∧
    (TopologyByExample.PSpace X) ∧
    (¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace X)) := by
  have h3 : ¬(LocallyPathConnectedSpace X) := (fun hx ↦ h2 (@deriveProfileRule1 X t hx))
  have h4 : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace X) := (fun hx ↦ h3 (@deriveProfileRule0 X t hx))
  exact ⟨h0, h1, h4⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10555 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp10726.curated100Frontier10726
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof33
namespace Discovery.Proof34
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.limitPointCompact_of_countablyCompactSpace
theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [SeqCompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.RigidSpace X) (h1 : SeqCompactSpace X) (h2 : ¬(WeaklyLocallyCompactSpace X)) :
    (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) ∧
    (TopologyByExample.RigidSpace X) ∧
    (¬(WeaklyLocallyCompactSpace X)) := by
  have h3 : CountablyCompactSpace X := (@deriveProfileRule1 X t h1)
  have h4 : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) := (@deriveProfileRule0 X t h3)
  exact ⟨h4, h0, h2⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10602 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp10765.curated100Frontier10765
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof34
namespace Discovery.Proof35
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] :
    TopologyByExample.CoreCompactSpace X :=
    TopologyByExample.coreCompactSpace_of_locallyCompactSpace
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum) (h1 : LocallyCompactSpace X) (h2 : ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (TopologyByExample.CoreCompactSpace X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  have h3 : TopologyByExample.CoreCompactSpace X := (@deriveProfileRule0 X t h1)
  exact ⟨h0, h3, h2⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10729 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp10828.curated100Frontier10828
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof35
namespace Discovery.Proof36
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
    TopologyByExample.CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : PerfectlyNormalSpace X) (h1 : TopologyByExample.SequentiallyDiscreteSpace X) (h2 : ¬(TopologyByExample.MetacompactSpace X)) :
    (PerfectlyNormalSpace X) ∧
    (¬(TopologyByExample.HasNontrivialConvergentSequence X)) ∧
    (¬(TopologyByExample.MetacompactSpace X)) := by
  have h3 : ¬(TopologyByExample.HasNontrivialConvergentSequence X) := (@deriveProfileRule0 X t h1)
  exact ⟨h0, h3, h2⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10805 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp10179.curated100Frontier10179
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof36
namespace Discovery.Proof37
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [SeqCompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.RigidSpace X) (h1 : SeqCompactSpace X) (h2 : ¬(WeaklyLocallyCompactSpace X)) :
    (CountablyCompactSpace X) ∧
    (TopologyByExample.RigidSpace X) ∧
    (¬(WeaklyLocallyCompactSpace X)) := by
  have h3 : CountablyCompactSpace X := (@deriveProfileRule0 X t h1)
  exact ⟨h3, h0, h2⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10840 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp10765.curated100Frontier10765
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof37
namespace Discovery.Proof38
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.SequentiallyDiscreteSpace.totallyPathDisconnectedSpace
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.FixedPointProperty X) (h1 : TopologyByExample.SequentiallyDiscreteSpace X) (h2 : ¬(TopologyByExample.CoherentSpace X)) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.TotallyPathDisconnectedSpace X) ∧
    (¬(TopologyByExample.CoherentSpace X)) := by
  have h3 : TopologyByExample.TotallyPathDisconnectedSpace X := (@deriveProfileRule0 X t h1)
  exact ⟨h0, h3, h2⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10882 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.SplitFan.op9007
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof38
namespace Discovery.Proof39
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] :
    LocallyPathConnectedSpace X :=
    inferInstance
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.InjectivelyPathConnectedSpace X) (h1 : TopologicalSpace.NoetherianSpace X) (h2 : ¬(LocallyPathConnectedSpace X)) :
    (TopologyByExample.InjectivelyPathConnectedSpace X) ∧
    (TopologicalSpace.NoetherianSpace X) ∧
    (¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace X)) := by
  have h3 : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace X) := (fun hx ↦ h2 (@deriveProfileRule0 X t hx))
  exact ⟨h0, h1, h3⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10938 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp10939.curated100Frontier10939
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof39
namespace Discovery.Proof40
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.SequentiallyDiscreteSpace.totallyPathDisconnectedSpace
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.ContainsBetaNat X) (h1 : TopologyByExample.FixedPointProperty X) (h2 : TopologyByExample.SequentiallyDiscreteSpace X) :
    (TopologyByExample.ContainsBetaNat X) ∧
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.TotallyPathDisconnectedSpace X) := by
  have h3 : TopologyByExample.TotallyPathDisconnectedSpace X := (@deriveProfileRule0 X t h2)
  exact ⟨h0, h1, h3⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10963 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.SplitFan.op9487
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof40
namespace Discovery.Proof41
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    T1Space X :=
    inferInstance
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.FixedPointProperty X) (h1 : TopologyByExample.TotallyPathDisconnectedSpace X) (h2 : ¬(TopologyByExample.UniqueSequentialLimitsSpace X)) :
    (TopologyByExample.FixedPointProperty X) ∧
    (T1Space X) ∧
    (¬(TopologyByExample.UniqueSequentialLimitsSpace X)) := by
  have h3 : T1Space X := (@deriveProfileRule0 X t h1)
  exact ⟨h0, h3, h2⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10991 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp10992.curated100Frontier10992
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof41
namespace Discovery.Proof42
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] (h0 : CountablyCompactSpace X) (h1 : TopologyByExample.PSpace X) :
    SeqCompactSpace X := @TopologyByExample.seqCompactSpace_of_countablyCompact_pSpace X _ h0 h1

theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CountablyCompactSpace X) (h1 : TopologyByExample.PSpace X) (h2 : ¬(WeaklyLocallyCompactSpace X)) :
    (TopologyByExample.PSpace X) ∧
    (SeqCompactSpace X) ∧
    (¬(WeaklyLocallyCompactSpace X)) := by
  have h3 : SeqCompactSpace X := (@deriveProfileRule0 X t h0 h1)
  exact ⟨h1, h3, h2⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11011 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp10979.curated100Frontier10979
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof42
namespace Discovery.Proof43
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.PolishSpaces.bihomogeneous_homogeneous
theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    TopologyByExample.BihomogeneousSpace X :=
    TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : TopologyByExample.CWComplexSpace X) (h2 : ¬(TopologyByExample.CountableDenseHomogeneousSpace X)) :
    (TopologyByExample.CWComplexSpace X) ∧
    (TopologyByExample.HomogeneousSpace X) ∧
    (¬(TopologyByExample.CountableDenseHomogeneousSpace X)) := by
  have h3 : TopologyByExample.BihomogeneousSpace X := (@deriveProfileRule1 X t h0)
  have h4 : TopologyByExample.HomogeneousSpace X := (@deriveProfileRule0 X t h3)
  exact ⟨h1, h4, h2⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11046 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp10915.curated100Frontier10915
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof43
namespace Discovery.Proof44
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] (h0 : TopologyByExample.KCSpace X) (h1 : TopologyByExample.LocallyInjectivelyPathConnectedSpace X) :
    TopologyByExample.LocallyArcConnectedSpace X := @TopologyByExample.LocallyArcConnectedSpace.of_kcSpace X _ h0 h1

theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] (h0 : TopologyByExample.UniqueSequentialLimitsSpace X) (h1 : LocallyPathConnectedSpace X) :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X := @TopologyByExample.locallyInjectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace X _ h0 h1

theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.UniqueSequentialLimitsSpace X :=
    TopologyByExample.uniqueSequentialLimitsSpace_of_kcSpace
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.KCSpace X) (h1 : LocallyPathConnectedSpace X) (h2 : ¬(TopologyByExample.SoberSpace X)) :
    (TopologyByExample.LocallyArcConnectedSpace X) ∧
    (TopologyByExample.UniqueSequentialLimitsSpace X) ∧
    (¬(TopologyByExample.SoberSpace X)) := by
  have h3 : TopologyByExample.UniqueSequentialLimitsSpace X := (@deriveProfileRule2 X t h0)
  have h4 : TopologyByExample.LocallyInjectivelyPathConnectedSpace X := (@deriveProfileRule1 X t h3 h1)
  have h5 : TopologyByExample.LocallyArcConnectedSpace X := (@deriveProfileRule0 X t h0 h4)
  exact ⟨h5, h3, h2⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11229 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp10102.curated100Frontier10102
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof44
namespace Discovery.Proof45
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] :
    CompletelyRegularSpace X :=
    inferInstance
theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] [T0Space X] :
    TotallySeparatedSpace X :=
    inferInstance
theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [TopologyByExample.SoberSpace X] :
    T0Space X :=
    inferInstance
theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.soberSpace_of_t2Space
theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] :
    T2Space X :=
    inferInstance
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.AnticompactSpace X) (h1 : TopologyByExample.RealcompactSpace X) (h2 : ¬(TotallySeparatedSpace X)) :
    (TopologyByExample.AnticompactSpace X) ∧
    (CompletelyRegularSpace X) ∧
    (¬(ZeroDimensionalSpace X)) := by
  have h3 : CompletelyRegularSpace X := (@deriveProfileRule0 X t h1)
  have h4 : T2Space X := (@deriveProfileRule4 X t h1)
  have h5 : TopologyByExample.SoberSpace X := (@deriveProfileRule3 X t h4)
  have h6 : T0Space X := (@deriveProfileRule2 X t h5)
  have h7 : ¬(ZeroDimensionalSpace X) := (fun hx ↦ h2 (@deriveProfileRule1 X t hx h6))
  exact ⟨h0, h3, h7⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7878 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp10056.curated100Frontier10056
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof45
namespace Discovery.Proof46
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
    inferInstance
theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] :
    CompletelyRegularSpace X :=
    inferInstance
theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] [T0Space X] :
    TotallySeparatedSpace X :=
    inferInstance
theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [TopologyByExample.SoberSpace X] :
    T0Space X :=
    inferInstance
theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.soberSpace_of_t2Space
theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] :
    T2Space X :=
    inferInstance
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.AnticompactSpace X) (h1 : TopologyByExample.RealcompactSpace X) (h2 : ¬(TotallySeparatedSpace X)) :
    (TopologyByExample.AnticompactSpace X) ∧
    (RegularSpace X) ∧
    (¬(ZeroDimensionalSpace X)) := by
  have h3 : CompletelyRegularSpace X := (@deriveProfileRule1 X t h1)
  have h4 : RegularSpace X := (@deriveProfileRule0 X t h3)
  have h5 : T2Space X := (@deriveProfileRule5 X t h1)
  have h6 : TopologyByExample.SoberSpace X := (@deriveProfileRule4 X t h5)
  have h7 : T0Space X := (@deriveProfileRule3 X t h6)
  have h8 : ¬(ZeroDimensionalSpace X) := (fun hx ↦ h2 (@deriveProfileRule2 X t hx h7))
  exact ⟨h0, h4, h8⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8011 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp10056.curated100Frontier10056
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof46
namespace Discovery.Proof47
@[nolint unusedArguments]
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ Cardinal.continuum) (h2 : ¬(Cardinal.mk X < Cardinal.continuum)) :
    Cardinal.mk X = Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.cardinalityContinuum_of_le_of_not_lt h1 h2
theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [TopologyByExample.SubmetrizableSpace X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.cardinal_le_continuum_of_ccc_submetrizable h1
theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_separableSpace
theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologicalSpace.SeparableSpace X)) :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    TopologyByExample.not_separable_countableDenseHomogeneous h1
theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    TopologyByExample.SubmetrizableSpace X :=
    TopologyByExample.cw_submetrizable
theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_locallyInjectivelyPathConnectedSpace_of_cardinalityLessThanContinuum h2
theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [T2Space X] [LocallyPathConnectedSpace X] :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X :=
    TopologyByExample.locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected
theorem deriveProfileRule7 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    T2Space X :=
    TopologyByExample.CWComplexes.cw_t2
theorem deriveProfileRule8 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.CWComplexes.cw_locallyPathConnected
theorem deriveProfileRule9 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    TopologyByExample.PolishSpaces.countableDenseHomogeneous_of_discrete
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.CWComplexSpace X) (h1 : TopologyByExample.RigidSpace X) (h2 : ¬(TopologyByExample.CountableDenseHomogeneousSpace X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (TopologyByExample.CWComplexSpace X) ∧
    (TopologyByExample.RigidSpace X) := by
  have h3 : TopologicalSpace.SeparableSpace X := Classical.byContradiction (fun hx ↦ h2 (@deriveProfileRule3 X t hx))
  have h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := (@deriveProfileRule2 X t h3)
  have h5 : TopologyByExample.SubmetrizableSpace X := (@deriveProfileRule4 X t h0)
  have h6 : Cardinal.mk X ≤ Cardinal.continuum := (@deriveProfileRule1 X t h4 h5)
  have h7 : T2Space X := (@deriveProfileRule7 X t h0)
  have h8 : LocallyPathConnectedSpace X := (@deriveProfileRule8 X t h0)
  have h9 : TopologyByExample.LocallyInjectivelyPathConnectedSpace X := (@deriveProfileRule6 X t h7 h8)
  have h10 : ¬(DiscreteTopology X) := (fun hx ↦ h2 (@deriveProfileRule9 X t hx))
  have h11 : ¬(Cardinal.mk X < Cardinal.continuum) := (fun hx ↦ h10 (@deriveProfileRule5 X t h9 hx))
  have h12 : Cardinal.mk X = Cardinal.continuum := (@deriveProfileRule0 X t h6 h11)
  exact ⟨h12, h0, h1⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8143 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp8500.curated100Frontier8500
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof47
namespace Discovery.Proof48
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] [T1Space X] :
    TopologyByExample.FullyT4Space X ∧ T1Space X :=
    TopologyByExample.fullyNormalSpace_of_fullyT4Space_of_t1Space
theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace
theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [RegularSpace X] :
    NormalSpace X :=
    TopologyByExample.normalSpace_of_paracompactSpace_of_regularSpace
theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_pseudoMetrizableSpace
theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    RegularSpace X :=
    inferInstance
theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [TopologyByExample.MonotonicallyNormalSpace X] :
    T1Space X :=
    TopologyByExample.t1_of_monotoneNormal
theorem deriveProfileRule6 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.MonotonicallyNormalSpace X :=
    TopologyByExample.monotoneNormal_of_metrizable
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.HasDispersionPoint X) (h1 : TopologicalSpace.MetrizableSpace X) (h2 : ¬(¬ IsMeagre (Set.univ : Set X))) :
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    (TopologyByExample.HasDispersionPoint X) ∧
    (¬(¬ IsMeagre (Set.univ : Set X))) := by
  have h3 : ParacompactSpace X := (@deriveProfileRule3 X t h1)
  have h4 : RegularSpace X := (@deriveProfileRule4 X t h1)
  have h5 : NormalSpace X := (@deriveProfileRule2 X t h3 h4)
  have h6 : TopologyByExample.FullyT4Space X := (@deriveProfileRule1 X t h5 h3)
  have h7 : TopologyByExample.MonotonicallyNormalSpace X := (@deriveProfileRule6 X t h1)
  have h8 : T1Space X := (@deriveProfileRule5 X t h7)
  have h9 : TopologyByExample.FullyT4Space X ∧ T1Space X := (@deriveProfileRule0 X t h6 h8)
  exact ⟨h9, h0, h2⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8265 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp8004.curated100Frontier8004
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof48
namespace Discovery.Proof49
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] :
    T25Space X :=
    inferInstance
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : HereditarilyLindelofSpace X) (h1 : TotallySeparatedSpace X) (h2 : ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (HereditarilyLindelofSpace X) ∧
    (T25Space X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  have h3 : T25Space X := (@deriveProfileRule0 X t h1)
  exact ⟨h0, h3, h2⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8458 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp8744.curated100Frontier8744
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof49
namespace Discovery.Proof50
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    inferInstance
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : HereditarilyLindelofSpace X) (h1 : TotallySeparatedSpace X) (h2 : ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (TopologyByExample.FunctionallyHausdorffSpace X) ∧
    (HereditarilyLindelofSpace X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  have h3 : TopologyByExample.FunctionallyHausdorffSpace X := (@deriveProfileRule0 X t h1)
  exact ⟨h3, h0, h2⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8652 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp8744.curated100Frontier8744
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof50
namespace Discovery.Proof51
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.BiconnectedSpace X :=
    inferInstance
theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] :
    LindelofSpace X :=
    inferInstance
theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [TopologyByExample.LocallyRelativelyCompactSpace X] :
    TopologyByExample.StronglyParacompactSpace X :=
    TopologyByExample.SatJ.stronglyParacompact_of_lindelof_lrc
theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyParacompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompact_of_strong
theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
    inferInstance
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.HasDispersionPoint X) (h1 : TopologyByExample.LocallyRelativelyCompactSpace X) (h2 : ¬(TopologyByExample.CountablyParacompactSpace X)) :
    (TopologyByExample.BiconnectedSpace X) ∧
    (TopologyByExample.LocallyRelativelyCompactSpace X) ∧
    (¬(SigmaCompactSpace X)) := by
  have h3 : TopologyByExample.BiconnectedSpace X := (@deriveProfileRule0 X t h0)
  have h4 : ¬(ParacompactSpace X) := (fun hx ↦ h2 (@deriveProfileRule4 X t hx))
  have h5 : ¬(TopologyByExample.StronglyParacompactSpace X) := (fun hx ↦ h4 (@deriveProfileRule3 X t hx))
  have h6 : ¬(LindelofSpace X) := (fun hx ↦ h5 (@deriveProfileRule2 X t hx h1))
  have h7 : ¬(SigmaCompactSpace X) := (fun hx ↦ h6 (@deriveProfileRule1 X t hx))
  exact ⟨h3, h1, h7⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8677 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp9939.curated100Frontier9939
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof51
namespace Discovery.Proof52
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] :
    LindelofSpace X :=
    inferInstance
theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [TopologyByExample.LocallyRelativelyCompactSpace X] :
    TopologyByExample.StronglyParacompactSpace X :=
    TopologyByExample.SatJ.stronglyParacompact_of_lindelof_lrc
theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyParacompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompact_of_strong
theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
    inferInstance
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.HasDispersionPoint X) (h1 : TopologyByExample.LocallyRelativelyCompactSpace X) (h2 : ¬(TopologyByExample.CountablyParacompactSpace X)) :
    (TopologyByExample.HasDispersionPoint X) ∧
    (TopologyByExample.LocallyRelativelyCompactSpace X) ∧
    (¬(SigmaCompactSpace X)) := by
  have h3 : ¬(ParacompactSpace X) := (fun hx ↦ h2 (@deriveProfileRule3 X t hx))
  have h4 : ¬(TopologyByExample.StronglyParacompactSpace X) := (fun hx ↦ h3 (@deriveProfileRule2 X t hx))
  have h5 : ¬(LindelofSpace X) := (fun hx ↦ h4 (@deriveProfileRule1 X t hx h1))
  have h6 : ¬(SigmaCompactSpace X) := (fun hx ↦ h5 (@deriveProfileRule0 X t hx))
  exact ⟨h0, h1, h6⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8681 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp9939.curated100Frontier9939
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof52
namespace Discovery.Proof53
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.AnticompactSpace X) :=
    TopologyByExample.SizeTwoGapResolutions.not_anticompactSpace_of_containsBetaNat
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : TopologyByExample.AnticompactSpace X) (h2 : ¬(TopologyByExample.CountablyMetacompactSpace X)) :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
    (¬(TopologyByExample.ContainsBetaNat X)) ∧
    (¬(TopologyByExample.CountablyMetacompactSpace X)) := by
  have h3 : ¬(TopologyByExample.ContainsBetaNat X) := (fun hx ↦ (@deriveProfileRule0 X t hx) h1)
  exact ⟨h0, h3, h2⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8735 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.AgyProfilesPGroup.op9509
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof53
namespace Discovery.Proof54
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.BiconnectedSpace X :=
    inferInstance
theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] (h1 : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.weaklyLocallyCompactSpace_of_sigmaLocallyCompact h1
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.HasDispersionPoint X) (h1 : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) (h2 : ¬(TopologyByExample.PseudocompactSpace X)) :
    (TopologyByExample.BiconnectedSpace X) ∧
    (WeaklyLocallyCompactSpace X) ∧
    (¬(TopologyByExample.PseudocompactSpace X)) := by
  have h3 : TopologyByExample.BiconnectedSpace X := (@deriveProfileRule0 X t h0)
  have h4 : WeaklyLocallyCompactSpace X := (@deriveProfileRule1 X t h1)
  exact ⟨h3, h4, h2⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8871 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp9409.curated100Frontier9409
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof54
namespace Discovery.Proof55
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [SigmaCompactSpace X] :
    Countable X :=
    TopologyByExample.AnticompactSpace.countable
@[nolint unusedArguments]
theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [Countable X] :
    Cardinal.mk X < Cardinal.continuum :=
    TopologyByExample.countable_cardinalityLessThanContinuum
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.AnticompactSpace X) (h1 : TopologyByExample.HereditarilySeparableSpace X) (h2 : ¬(Cardinal.mk X < Cardinal.continuum)) :
    (TopologyByExample.AnticompactSpace X) ∧
    (TopologyByExample.HereditarilySeparableSpace X) ∧
    (¬(SigmaCompactSpace X)) := by
  have h3 : ¬(Countable X) := (fun hx ↦ h2 (@deriveProfileRule1 X t hx))
  have h4 : ¬(SigmaCompactSpace X) := (fun hx ↦ h3 (@deriveProfileRule0 X t h0 hx))
  exact ⟨h0, h1, h4⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8905 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp9296.curated100Frontier9296
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof55
namespace Discovery.Proof56
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.CompactHausdorff.frechetUrysohn_radial
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.CountableDenseHomogeneousSpace X) (h1 : TopologicalSpace.SeparableSpace X) (h2 : ¬(TopologyByExample.RadialSpace X)) :
    (TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (¬(FrechetUrysohnSpace X)) := by
  have h3 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h2 (@deriveProfileRule0 X t hx))
  exact ⟨h0, h1, h3⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8913 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp9394.curated100Frontier9394
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof56
namespace Discovery.Proof57
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] (h0 : TopologyByExample.KCSpace X) (h1 : TopologyByExample.LocallyInjectivelyPathConnectedSpace X) :
    TopologyByExample.LocallyArcConnectedSpace X := @TopologyByExample.LocallyArcConnectedSpace.of_kcSpace X _ h0 h1

theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] (h0 : TopologyByExample.UniqueSequentialLimitsSpace X) (h1 : LocallyPathConnectedSpace X) :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X := @TopologyByExample.locallyInjectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace X _ h0 h1

theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.UniqueSequentialLimitsSpace X :=
    TopologyByExample.uniqueSequentialLimitsSpace_of_kcSpace
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.KCSpace X) (h1 : LocallyPathConnectedSpace X) (h2 : ¬(TopologyByExample.KCSquare X)) :
    (TopologyByExample.KCSpace X) ∧
    (TopologyByExample.LocallyArcConnectedSpace X) ∧
    (¬(TopologyByExample.KCSquare X)) := by
  have h3 : TopologyByExample.UniqueSequentialLimitsSpace X := (@deriveProfileRule2 X t h0)
  have h4 : TopologyByExample.LocallyInjectivelyPathConnectedSpace X := (@deriveProfileRule1 X t h3 h1)
  have h5 : TopologyByExample.LocallyArcConnectedSpace X := (@deriveProfileRule0 X t h0 h4)
  exact ⟨h0, h5, h2⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8918 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp9474.curated100Frontier9474
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof57
namespace Discovery.Proof58
theorem deriveProfileRule0 (X : Type) [TopologicalSpace X] (h0 : TopologyByExample.KCSquare X) (h1 : LocallyPathConnectedSpace X) :
    TopologyByExample.LocallyArcConnectedSpace X := Classical.byContradiction (fun hx ↦ TopologyByExample.OpenProblems.Solutions.TbeOp6683.op9421 ⟨X, inferInstance, h0, h1, hx⟩)

theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.KCSquare X) (h1 : LocallyPathConnectedSpace X) (h2 : ¬(T2Space X)) :
    (TopologyByExample.KCSquare X) ∧
    (TopologyByExample.LocallyArcConnectedSpace X) ∧
    (¬(T2Space X)) := by
  have h3 : TopologyByExample.LocallyArcConnectedSpace X := (@deriveProfileRule0 X t h0 h1)
  exact ⟨h0, h3, h2⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8952 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp8963.curated100Frontier8963
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof58
namespace Discovery.Proof59
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    SeqCompactSpace X :=
    TopologyByExample.NoetherianValues.sequentiallyCompact
theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.CompactHausdorff.frechetUrysohn_radial
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.HomogeneousSpace X) (h1 : TopologicalSpace.NoetherianSpace X) (h2 : ¬(TopologyByExample.RadialSpace X)) :
    (TopologyByExample.HomogeneousSpace X) ∧
    (SeqCompactSpace X) ∧
    (¬(FrechetUrysohnSpace X)) := by
  have h3 : SeqCompactSpace X := (@deriveProfileRule0 X t h1)
  have h4 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h2 (@deriveProfileRule1 X t hx))
  exact ⟨h0, h3, h4⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9027 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp10329.curated100Frontier10329
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof59
namespace Discovery.Proof60
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] :
    T25Space X :=
    inferInstance
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : SeqCompactSpace X) (h1 : TotallySeparatedSpace X) (h2 : ¬(BaireSpace X)) :
    (SeqCompactSpace X) ∧
    (T25Space X) ∧
    (¬(BaireSpace X)) := by
  have h3 : T25Space X := (@deriveProfileRule0 X t h1)
  exact ⟨h0, h3, h2⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9106 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp8520.curated100Frontier8520
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof60
namespace Discovery.Proof61
@[nolint unusedArguments]
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.cardinalityLessThanContinuum_atMost h1
theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
    TopologyByExample.CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.HereditarilySeparableSpace X) (h1 : TopologyByExample.SequentiallyDiscreteSpace X) (h2 : ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)) :
    (TopologyByExample.HereditarilySeparableSpace X) ∧
    (¬(Cardinal.mk X < Cardinal.continuum)) ∧
    (¬(TopologyByExample.HasNontrivialConvergentSequence X)) := by
  have h3 : ¬(Cardinal.mk X < Cardinal.continuum) := (fun hx ↦ h2 (@deriveProfileRule0 X t hx))
  have h4 : ¬(TopologyByExample.HasNontrivialConvergentSequence X) := (@deriveProfileRule1 X t h1)
  exact ⟨h0, h3, h4⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9108 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp8713.curated100Frontier8713
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof61
namespace Discovery.Proof62
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] (h1 : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.weaklyLocallyCompactSpace_of_sigmaLocallyCompact h1
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.HasDispersionPoint X) (h1 : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) (h2 : ¬(TopologyByExample.PseudocompactSpace X)) :
    (TopologyByExample.HasDispersionPoint X) ∧
    (WeaklyLocallyCompactSpace X) ∧
    (¬(TopologyByExample.PseudocompactSpace X)) := by
  have h3 : WeaklyLocallyCompactSpace X := (@deriveProfileRule0 X t h1)
  exact ⟨h0, h3, h2⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9173 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp9409.curated100Frontier9409
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof62
namespace Discovery.Proof63
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.SequentiallyDiscreteSpace.totallyPathDisconnectedSpace
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.HereditarilySeparableSpace X) (h1 : TopologyByExample.SequentiallyDiscreteSpace X) (h2 : ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)) :
    (TopologyByExample.HereditarilySeparableSpace X) ∧
    (TopologyByExample.TotallyPathDisconnectedSpace X) ∧
    (¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)) := by
  have h3 : TopologyByExample.TotallyPathDisconnectedSpace X := (@deriveProfileRule0 X t h1)
  exact ⟨h0, h3, h2⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9309 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp8713.curated100Frontier8713
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof63
namespace Discovery.Proof64
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] :
    TotallyDisconnectedSpace X :=
    inferInstance
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : HereditarilyLindelofSpace X) (h1 : TotallySeparatedSpace X) (h2 : ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (HereditarilyLindelofSpace X) ∧
    (TotallyDisconnectedSpace X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  have h3 : TotallyDisconnectedSpace X := (@deriveProfileRule0 X t h1)
  exact ⟨h0, h3, h2⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9335 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp8744.curated100Frontier8744
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof64
namespace Discovery.Proof65
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.BiconnectedSpace X :=
    inferInstance
theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
    inferInstance
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.HasDispersionPoint X) (h1 : TopologyByExample.LocallyRelativelyCompactSpace X) (h2 : ¬(TopologyByExample.CountablyParacompactSpace X)) :
    (TopologyByExample.BiconnectedSpace X) ∧
    (TopologyByExample.LocallyRelativelyCompactSpace X) ∧
    (¬(ParacompactSpace X)) := by
  have h3 : TopologyByExample.BiconnectedSpace X := (@deriveProfileRule0 X t h0)
  have h4 : ¬(ParacompactSpace X) := (fun hx ↦ h2 (@deriveProfileRule1 X t hx))
  exact ⟨h3, h1, h4⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9375 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp9939.curated100Frontier9939
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof65
namespace Discovery.Proof66
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] :
    T2Space X :=
    inferInstance
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : SeqCompactSpace X) (h1 : TotallySeparatedSpace X) (h2 : ¬(BaireSpace X)) :
    (SeqCompactSpace X) ∧
    (T2Space X) ∧
    (¬(BaireSpace X)) := by
  have h3 : T2Space X := (@deriveProfileRule0 X t h1)
  exact ⟨h0, h3, h2⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9437 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp8520.curated100Frontier8520
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof66
namespace Discovery.Proof67
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    SeqCompactSpace X :=
    TopologyByExample.NoetherianValues.sequentiallyCompact
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.HomogeneousSpace X) (h1 : TopologicalSpace.NoetherianSpace X) (h2 : ¬(TopologyByExample.RadialSpace X)) :
    (TopologyByExample.HomogeneousSpace X) ∧
    (SeqCompactSpace X) ∧
    (¬(TopologyByExample.RadialSpace X)) := by
  have h3 : SeqCompactSpace X := (@deriveProfileRule0 X t h1)
  exact ⟨h0, h3, h2⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9562 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp10329.curated100Frontier10329
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof67
namespace Discovery.Proof68
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] (h0 : TopologyByExample.KCSpace X) (h1 : TopologyByExample.LocallyInjectivelyPathConnectedSpace X) :
    TopologyByExample.LocallyArcConnectedSpace X := @TopologyByExample.LocallyArcConnectedSpace.of_kcSpace X _ h0 h1

theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] (h0 : TopologyByExample.UniqueSequentialLimitsSpace X) (h1 : LocallyPathConnectedSpace X) :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X := @TopologyByExample.locallyInjectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace X _ h0 h1

theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.UniqueSequentialLimitsSpace X :=
    TopologyByExample.uniqueSequentialLimitsSpace_of_kcSpace
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.KCSpace X) (h1 : LocallyPathConnectedSpace X) (h2 : ¬(TopologyByExample.SoberSpace X)) :
    (TopologyByExample.KCSpace X) ∧
    (TopologyByExample.LocallyArcConnectedSpace X) ∧
    (¬(TopologyByExample.SoberSpace X)) := by
  have h3 : TopologyByExample.UniqueSequentialLimitsSpace X := (@deriveProfileRule2 X t h0)
  have h4 : TopologyByExample.LocallyInjectivelyPathConnectedSpace X := (@deriveProfileRule1 X t h3 h1)
  have h5 : TopologyByExample.LocallyArcConnectedSpace X := (@deriveProfileRule0 X t h0 h4)
  exact ⟨h0, h5, h2⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9565 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp10102.curated100Frontier10102
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof68
namespace Discovery.Proof69
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] :
    LindelofSpace X :=
    inferInstance
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.HereditarilySeparableSpace X) (h1 : TopologyByExample.SequentiallyDiscreteSpace X) (h2 : ¬(LindelofSpace X)) :
    (TopologyByExample.HereditarilySeparableSpace X) ∧
    (TopologyByExample.SequentiallyDiscreteSpace X) ∧
    (¬(HereditarilyLindelofSpace X)) := by
  have h3 : ¬(HereditarilyLindelofSpace X) := (fun hx ↦ h2 (@deriveProfileRule0 X t hx))
  exact ⟨h0, h1, h3⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9594 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp8726.curated100Frontier8726
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof69
namespace Discovery.Proof70
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
    TopologyByExample.CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence
theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] :
    LindelofSpace X :=
    inferInstance
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.HereditarilySeparableSpace X) (h1 : TopologyByExample.SequentiallyDiscreteSpace X) (h2 : ¬(LindelofSpace X)) :
    (TopologyByExample.HereditarilySeparableSpace X) ∧
    (¬(TopologyByExample.HasNontrivialConvergentSequence X)) ∧
    (¬(HereditarilyLindelofSpace X)) := by
  have h3 : ¬(TopologyByExample.HasNontrivialConvergentSequence X) := (@deriveProfileRule0 X t h1)
  have h4 : ¬(HereditarilyLindelofSpace X) := (fun hx ↦ h2 (@deriveProfileRule1 X t hx))
  exact ⟨h0, h3, h4⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9665 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp8726.curated100Frontier8726
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof70
namespace Discovery.Proof71
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : TopologyByExample.HomogeneousSpace X) (h2 : ¬(LocallyCompactSpace X)) :
    (TopologyByExample.HomogeneousSpace X) ∧
    (WeaklyLocallyCompactSpace X) ∧
    (¬(LocallyCompactSpace X)) := by
  have h3 : WeaklyLocallyCompactSpace X := (@deriveProfileRule0 X t h0)
  exact ⟨h1, h3, h2⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9799 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp10011.curated100Frontier10011
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof71
namespace Discovery.Proof72
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.wellFilteredSpace_of_kcSpace
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.FixedPointProperty X) (h1 : TopologyByExample.HomogeneousSpace X) (h2 : ¬(TopologyByExample.WellFilteredSpace X)) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.HomogeneousSpace X) ∧
    (¬(TopologyByExample.KCSpace X)) := by
  have h3 : ¬(TopologyByExample.KCSpace X) := (fun hx ↦ h2 (@deriveProfileRule0 X t hx))
  exact ⟨h0, h1, h3⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9851 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.CocompactOrders.op10481
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof72
namespace Discovery.Proof73
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [RegularSpace X] :
    TopologyByExample.SemiregularSpace X :=
    inferInstance
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.HomogeneousSpace X) (h1 : TotallySeparatedSpace X) (h2 : ¬(TopologyByExample.SemiregularSpace X)) :
    (TopologyByExample.HomogeneousSpace X) ∧
    (TotallySeparatedSpace X) ∧
    (¬(RegularSpace X)) := by
  have h3 : ¬(RegularSpace X) := (fun hx ↦ h2 (@deriveProfileRule0 X t hx))
  exact ⟨h0, h1, h3⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9865 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp9800.curated100Frontier9800
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof73
namespace Discovery.Proof74
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.KCSquare X :=
    TopologyByExample.kcSquare_of_t2Space
theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] :
    T2Space X :=
    inferInstance
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : SeqCompactSpace X) (h1 : TotallySeparatedSpace X) (h2 : ¬(BaireSpace X)) :
    (TopologyByExample.KCSquare X) ∧
    (SeqCompactSpace X) ∧
    (¬(BaireSpace X)) := by
  have h3 : T2Space X := (@deriveProfileRule1 X t h1)
  have h4 : TopologyByExample.KCSquare X := (@deriveProfileRule0 X t h3)
  exact ⟨h4, h0, h2⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9915 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp8520.curated100Frontier8520
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof74
namespace Discovery.Proof75
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.BiconnectedSpace X :=
    inferInstance
theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] (h1 : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) :
    SigmaCompactSpace X :=
    TopologyByExample.sigmaCompactSpace_of_sigmaLocallyCompact h1
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.HasDispersionPoint X) (h1 : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) (h2 : ¬(TopologyByExample.PseudocompactSpace X)) :
    (TopologyByExample.BiconnectedSpace X) ∧
    (SigmaCompactSpace X) ∧
    (¬(TopologyByExample.PseudocompactSpace X)) := by
  have h3 : TopologyByExample.BiconnectedSpace X := (@deriveProfileRule0 X t h0)
  have h4 : SigmaCompactSpace X := (@deriveProfileRule1 X t h1)
  exact ⟨h3, h4, h2⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9929 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp9409.curated100Frontier9409
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof75
namespace Discovery.Proof76
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.BiconnectedSpace X :=
    inferInstance
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.HasDispersionPoint X) (h1 : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) (h2 : ¬(TopologyByExample.PseudocompactSpace X)) :
    (TopologyByExample.BiconnectedSpace X) ∧
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    (¬(TopologyByExample.PseudocompactSpace X)) := by
  have h3 : TopologyByExample.BiconnectedSpace X := (@deriveProfileRule0 X t h0)
  exact ⟨h3, h1, h2⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9944 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp9409.curated100Frontier9409
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof76
namespace Discovery.Proof77
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
    inferInstance
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.HasDispersionPoint X) (h1 : TopologyByExample.LocallyRelativelyCompactSpace X) (h2 : ¬(TopologyByExample.CountablyParacompactSpace X)) :
    (TopologyByExample.HasDispersionPoint X) ∧
    (TopologyByExample.LocallyRelativelyCompactSpace X) ∧
    (¬(ParacompactSpace X)) := by
  have h3 : ¬(ParacompactSpace X) := (fun hx ↦ h2 (@deriveProfileRule0 X t hx))
  exact ⟨h0, h1, h3⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9952 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.TbeOp9939.curated100Frontier9939
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof77
namespace Discovery.Proof78
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSquare X] :
    TopologyByExample.KCSpace X :=
    TopologyByExample.kcSpace_of_kcSquare
theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.wellFilteredSpace_of_kcSpace
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.FixedPointProperty X) (h1 : TopologyByExample.HomogeneousSpace X) (h2 : ¬(TopologyByExample.WellFilteredSpace X)) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.HomogeneousSpace X) ∧
    (¬(TopologyByExample.KCSquare X)) := by
  have h3 : ¬(TopologyByExample.KCSpace X) := (fun hx ↦ h2 (@deriveProfileRule1 X t hx))
  have h4 : ¬(TopologyByExample.KCSquare X) := (fun hx ↦ h3 (@deriveProfileRule0 X t hx))
  exact ⟨h0, h1, h4⟩

theorem result : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9975 := by
  obtain ⟨X, t, a0, a1, a2⟩ := TopologyByExample.OpenProblems.Solutions.CocompactOrders.op10481
  exact ⟨X, t, deriveProfile X a0 a1 a2⟩


end Discovery.Proof78
namespace Discovery.Proof0
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] (h0 : TopologyByExample.HereditarilyParacompactSpace X) (h1 : TopologyByExample.UniqueSequentialLimitsSpace X) :
    TopologyByExample.SoberSpace X := @TopologyByExample.HereditarilyParacompactSober.soberSpace X _ h0 h1

theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.SoberSpace X] :
    QuasiSober X :=
    inferInstance
theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [QuasiSober X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.SatF.wellFilteredSpace_of_quasiSober
theorem deriveProfile (X : Type u) [t : TopologicalSpace X] (h0 : TopologyByExample.UniqueSequentialLimitsSpace X) (h1 : ¬(TopologyByExample.WellFilteredSpace X)) :
    (¬(TopologyByExample.HereditarilyParacompactSpace X)) := by
  have h2 : ¬(QuasiSober X) := (fun hx ↦ h1 (@deriveProfileRule2 X t hx))
  have h3 : ¬(TopologyByExample.SoberSpace X) := (fun hx ↦ h2 (@deriveProfileRule1 X t hx))
  have h4 : ¬(TopologyByExample.HereditarilyParacompactSpace X) := (fun hx ↦ h3 (@deriveProfileRule0 X t hx h0))
  exact h4


end Discovery.Proof0
namespace Discovery.Proof1
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] (h0 : TopologyByExample.PSpace X) (h1 : TopologyByExample.LocallyRelativelyCompactSpace X) :
    ParacompactSpace X := @TopologyByExample.PSpaceParacompact.paracompactSpace X _ h0 h1

theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] :
    TopologyByExample.MetacompactSpace X :=
    inferInstance
theorem deriveProfile (X : Type u) [t : TopologicalSpace X] (h0 : ¬(TopologyByExample.MetacompactSpace X)) (h1 : TopologyByExample.PSpace X) :
    (¬(TopologyByExample.LocallyRelativelyCompactSpace X)) := by
  have h2 : ¬(ParacompactSpace X) := (fun hx ↦ h0 (@deriveProfileRule1 X t hx))
  have h3 : ¬(TopologyByExample.LocallyRelativelyCompactSpace X) := (fun hx ↦ h2 (@deriveProfileRule0 X t h1 hx))
  exact h3


end Discovery.Proof1
namespace Discovery.Proof2
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [TopologyByExample.WellFilteredSpace X] :
    BaireSpace X :=
    TopologyByExample.baireSpace_of_locallyCompact_of_wellFiltered
theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.WellFilteredSpace X] [TopologyByExample.CoreCompactSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.locallyCompactSpace_of_wellFiltered_of_coreCompact
theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.BiconnectedSpace.wellFilteredSpace
theorem deriveProfile (X : Type u) [t : TopologicalSpace X] (h0 : TopologyByExample.BiconnectedSpace X) (h1 : TopologyByExample.CoreCompactSpace X) :
    (BaireSpace X) := by
  have h2 : TopologyByExample.WellFilteredSpace X := (@deriveProfileRule2 X t h0)
  have h3 : LocallyCompactSpace X := (@deriveProfileRule1 X t h2 h1)
  have h4 : BaireSpace X := (@deriveProfileRule0 X t h3 h2)
  exact h4


end Discovery.Proof2
namespace Discovery.Proof3
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
    inferInstance
theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] (h0 : TopologyByExample.PSpace X) (h1 : TopologyByExample.LocallyRelativelyCompactSpace X) :
    ParacompactSpace X := @TopologyByExample.PSpaceParacompact.paracompactSpace X _ h0 h1

theorem deriveProfile (X : Type u) [t : TopologicalSpace X] (h0 : TopologyByExample.LocallyRelativelyCompactSpace X) (h1 : TopologyByExample.PSpace X) :
    (TopologyByExample.CountablyParacompactSpace X) := by
  have h2 : ParacompactSpace X := (@deriveProfileRule1 X t h1 h0)
  have h3 : TopologyByExample.CountablyParacompactSpace X := (@deriveProfileRule0 X t h2)
  exact h3


end Discovery.Proof3
namespace Discovery.Proof4
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.BiconnectedSpace.wellFilteredSpace
theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.WellFilteredSpace X] [TopologyByExample.CoreCompactSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.locallyCompactSpace_of_wellFiltered_of_coreCompact
theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.weaklyLocallyCompactSpace_of_locallyCompactSpace
theorem deriveProfile (X : Type u) [t : TopologicalSpace X] (h0 : TopologyByExample.CoreCompactSpace X) (h1 : ¬(WeaklyLocallyCompactSpace X)) :
    (¬(TopologyByExample.BiconnectedSpace X)) := by
  have h2 : ¬(LocallyCompactSpace X) := (fun hx ↦ h1 (@deriveProfileRule2 X t hx))
  have h3 : ¬(TopologyByExample.WellFilteredSpace X) := (fun hx ↦ h2 (@deriveProfileRule1 X t hx h0))
  have h4 : ¬(TopologyByExample.BiconnectedSpace X) := (fun hx ↦ h3 (@deriveProfileRule0 X t hx))
  exact h4


end Discovery.Proof4
namespace Discovery.Proof5
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] [TopologyByExample.CoreCompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.SatQ.weaklyLocallyCompact_of_completelyNormal
theorem deriveProfile (X : Type u) [t : TopologicalSpace X] (h0 : TopologyByExample.CoreCompactSpace X) (h1 : ¬(WeaklyLocallyCompactSpace X)) :
    (¬(CompletelyNormalSpace X)) := by
  have h2 : ¬(CompletelyNormalSpace X) := (fun hx ↦ h1 (@deriveProfileRule0 X t hx h0))
  exact h2


end Discovery.Proof5
namespace Discovery.Proof6
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] (h0 : T0Space X) (h1 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.DSpace X := @TopologyByExample.dSpace_of_not_hasNontrivialConvergentSequence X _ h0 h1

theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] :
    T0Space X :=
    TopologyByExample.fixedPointProperty_t0Space
theorem deriveProfile (X : Type u) [t : TopologicalSpace X] (h0 : TopologyByExample.FixedPointProperty X) (h1 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    (TopologyByExample.DSpace X) := by
  have h2 : T0Space X := (@deriveProfileRule1 X t h0)
  have h3 : TopologyByExample.DSpace X := (@deriveProfileRule0 X t h2 h1)
  exact h3


end Discovery.Proof6
namespace Discovery.Proof7
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.BiconnectedSpace.wellFilteredSpace
theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.WellFilteredSpace X] [TopologyByExample.CoreCompactSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.locallyCompactSpace_of_wellFiltered_of_coreCompact
theorem deriveProfile (X : Type u) [t : TopologicalSpace X] (h0 : TopologyByExample.CoreCompactSpace X) (h1 : ¬(LocallyCompactSpace X)) :
    (¬(TopologyByExample.BiconnectedSpace X)) := by
  have h2 : ¬(TopologyByExample.WellFilteredSpace X) := (fun hx ↦ h1 (@deriveProfileRule1 X t hx h0))
  have h3 : ¬(TopologyByExample.BiconnectedSpace X) := (fun hx ↦ h2 (@deriveProfileRule0 X t hx))
  exact h3


end Discovery.Proof7
namespace Discovery.Proof8
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    TopologyByExample.SizeThreeGapResolutions.locallyRelativelyCompactSpace_of_weaklyLocallyCompact_kc
theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] (h1 : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.weaklyLocallyCompactSpace_of_sigmaLocallyCompact h1
theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [TopologyByExample.LocallyRelativelyCompactSpace X] :
    TopologyByExample.StronglyParacompactSpace X :=
    TopologyByExample.SatJ.stronglyParacompact_of_lindelof_lrc
theorem deriveProfileRule3 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] :
    LindelofSpace X :=
    inferInstance
theorem deriveProfileRule4 (X : Type u) [TopologicalSpace X] (h1 : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) :
    SigmaCompactSpace X :=
    TopologyByExample.sigmaCompactSpace_of_sigmaLocallyCompact h1
theorem deriveProfileRule5 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyParacompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompact_of_strong
theorem deriveProfile (X : Type u) [t : TopologicalSpace X] (h0 : ¬(ParacompactSpace X)) (h1 : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) :
    (¬(TopologyByExample.KCSpace X)) := by
  have h2 : WeaklyLocallyCompactSpace X := (@deriveProfileRule1 X t h1)
  have h3 : SigmaCompactSpace X := (@deriveProfileRule4 X t h1)
  have h4 : LindelofSpace X := (@deriveProfileRule3 X t h3)
  have h5 : ¬(TopologyByExample.StronglyParacompactSpace X) := (fun hx ↦ h0 (@deriveProfileRule5 X t hx))
  have h6 : ¬(TopologyByExample.LocallyRelativelyCompactSpace X) := (fun hx ↦ h5 (@deriveProfileRule2 X t h4 hx))
  have h7 : ¬(TopologyByExample.KCSpace X) := (fun hx ↦ h6 (@deriveProfileRule0 X t h2 hx))
  exact h7


end Discovery.Proof8
namespace Discovery.Proof9
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] (h0 : TopologyByExample.HereditarilyParacompactSpace X) (h1 : TopologyByExample.SequentiallyDiscreteSpace X) :
    TopologyByExample.SoberSpace X := @TopologyByExample.OpenProblems.Solutions.TbeOp8564.soberSpace X _ h0 h1

theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.SoberSpace X] :
    QuasiSober X :=
    inferInstance
theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [QuasiSober X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.SatF.wellFilteredSpace_of_quasiSober
theorem deriveProfile (X : Type u) [t : TopologicalSpace X] (h0 : TopologyByExample.SequentiallyDiscreteSpace X) (h1 : ¬(TopologyByExample.WellFilteredSpace X)) :
    (¬(TopologyByExample.HereditarilyParacompactSpace X)) := by
  have h2 : ¬(QuasiSober X) := (fun hx ↦ h1 (@deriveProfileRule2 X t hx))
  have h3 : ¬(TopologyByExample.SoberSpace X) := (fun hx ↦ h2 (@deriveProfileRule1 X t hx))
  have h4 : ¬(TopologyByExample.HereditarilyParacompactSpace X) := (fun hx ↦ h3 (@deriveProfileRule0 X t hx h0))
  exact h4


end Discovery.Proof9
namespace Discovery.Proof10
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] (h0 : TopologicalSpace.SeparableSpace X) (h1 : TopologyByExample.CountableDenseHomogeneousSpace X) :
    T1Space X := @TopologyByExample.OpenProblems.Solutions.CdhSeparation.t1_of_separable_cdh X _ h0 h1

theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [T1Space X] :
    TopologyByExample.DSpace X :=
    TopologyByExample.dSpace_of_t1Space
theorem deriveProfile (X : Type u) [t : TopologicalSpace X] (h0 : ¬(TopologyByExample.DSpace X)) (h1 : TopologicalSpace.SeparableSpace X) :
    (¬(TopologyByExample.CountableDenseHomogeneousSpace X)) := by
  have h2 : ¬(T1Space X) := (fun hx ↦ h0 (@deriveProfileRule1 X t hx))
  have h3 : ¬(TopologyByExample.CountableDenseHomogeneousSpace X) := (fun hx ↦ h2 (@deriveProfileRule0 X t h1 hx))
  exact h3


end Discovery.Proof10
namespace Discovery.Proof11
theorem deriveProfileRule0 (X : Type) [TopologicalSpace X] (h0 : TopologyByExample.HereditarilyParacompactSpace X) (h1 : ¬(TopologyByExample.CoherentSpace X)) :
    TopologyByExample.HasNontrivialConvergentSequence X := Classical.byContradiction (fun hx ↦ TopologyByExample.OpenProblems.Solutions.TbeOp10041.not_curated100Frontier10041 ⟨X, inferInstance, h0, h1, hx⟩)

theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
    TopologyByExample.CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.HereditarilyParacompactSpace X) (h1 : TopologyByExample.SequentiallyDiscreteSpace X) :
    (TopologyByExample.CoherentSpace X) := by
  have h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X) := (@deriveProfileRule1 X t h1)
  have h3 : TopologyByExample.CoherentSpace X := Classical.byContradiction (fun hx ↦ h2 (@deriveProfileRule0 X t h0 hx))
  exact h3


end Discovery.Proof11
namespace Discovery.Proof12
theorem deriveProfileRule0 (X : Type) [TopologicalSpace X] (h0 : TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.HereditarilyParacompactSpace X := Classical.byContradiction (fun hx ↦ TopologyByExample.OpenProblems.Solutions.TbeOp9897.not_curated100Frontier9897 ⟨X, inferInstance, h0, h1, hx⟩)

theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyParacompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyParacompact_paracompact
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (h1 : ¬(ParacompactSpace X)) :
    (¬(TopologyByExample.AdmitsTopologicalGroupStructure X)) := by
  have h2 : ¬(TopologyByExample.HereditarilyParacompactSpace X) := (fun hx ↦ h1 (@deriveProfileRule1 X t hx))
  have h3 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) := (fun hx ↦ h2 (@deriveProfileRule0 X t hx h0))
  exact h3


end Discovery.Proof12
namespace Discovery.Proof13
theorem deriveProfileRule0 (X : Type) [TopologicalSpace X] (h0 : TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.HereditarilyParacompactSpace X := Classical.byContradiction (fun hx ↦ TopologyByExample.OpenProblems.Solutions.TbeOp9897.not_curated100Frontier9897 ⟨X, inferInstance, h0, h1, hx⟩)

theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyParacompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyParacompact_paracompact
theorem deriveProfileRule2 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] :
    TopologyByExample.MetacompactSpace X :=
    inferInstance
theorem deriveProfile (X : Type) [t : TopologicalSpace X] (h0 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (h1 : ¬(TopologyByExample.MetacompactSpace X)) :
    (¬(TopologyByExample.AdmitsTopologicalGroupStructure X)) := by
  have h2 : ¬(ParacompactSpace X) := (fun hx ↦ h1 (@deriveProfileRule2 X t hx))
  have h3 : ¬(TopologyByExample.HereditarilyParacompactSpace X) := (fun hx ↦ h2 (@deriveProfileRule1 X t hx))
  have h4 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) := (fun hx ↦ h3 (@deriveProfileRule0 X t hx h0))
  exact h4


end Discovery.Proof13
namespace Discovery.Proof14
theorem deriveProfileRule0 (X : Type u) [TopologicalSpace X] (h0 : TopologyByExample.UniqueSequentialLimitsSpace X) (h1 : TopologyByExample.HasCountableDispersionSet X) :
    TopologyByExample.WellFilteredSpace X := @TopologyByExample.DispersionSetWellFiltered.wellFilteredSpace X _ h0 h1

theorem deriveProfileRule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.UniqueSequentialLimitsSpace X :=
    TopologyByExample.uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace
theorem deriveProfile (X : Type u) [t : TopologicalSpace X] (h0 : TopologyByExample.SequentiallyDiscreteSpace X) (h1 : ¬(TopologyByExample.WellFilteredSpace X)) :
    (¬(TopologyByExample.HasCountableDispersionSet X)) := by
  have h2 : TopologyByExample.UniqueSequentialLimitsSpace X := (@deriveProfileRule1 X t h0)
  have h3 : ¬(TopologyByExample.HasCountableDispersionSet X) := (fun hx ↦ h1 (@deriveProfileRule0 X t h2 hx))
  exact h3


end Discovery.Proof14
namespace NamedProof_11220
theorem existsWitness141 :
    ∃ (X : Type) (_t : TopologicalSpace X),
      (TopologyByExample.ArcConnectedSpace X) ∧
      (TopologyByExample.SemiregularSpace X) ∧
      (¬(TopologyByExample.CoherentSpace X)) := by
  refine ⟨TopologyByExample.TwoEndedQuadrant, inferInstance,
    TopologyByExample.TwoEndedQuadrant.embeddedArcConnected,
    TopologyByExample.TwoEndedQuadrant.semiregularSpace, fun hcoh ↦ ?_⟩
  have h1 : TopologyByExample.ArcConnectedSpace TopologyByExample.TwoEndedQuadrant :=
    TopologyByExample.TwoEndedQuadrant.embeddedArcConnected
  have h2 : T1Space TopologyByExample.TwoEndedQuadrant := TopologyByExample.EmbeddedArcs.t1
  have h3 : TopologyByExample.SoberSpace TopologyByExample.TwoEndedQuadrant :=
    TopologyByExample.TwoEndedQuadrant.soberSpace
  have h4 : TopologyByExample.WellFilteredSpace TopologyByExample.TwoEndedQuadrant :=
    TopologyByExample.wellFilteredSpace_of_soberSpace
  have h5 : FirstCountableTopology TopologyByExample.TwoEndedQuadrant :=
    TopologyByExample.TwoEndedQuadrant.firstCountableTopology
  have h6 : TopologyByExample.KCSpace TopologyByExample.TwoEndedQuadrant :=
    TopologyByExample.OpenProblems.Solutions.TbeOp5145.kcSpace_of_t1_wellFiltered_coherent_firstCountable
  have h7 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.TwoEndedQuadrant :=
    TopologyByExample.uniqueSequentialLimitsSpace_of_kcSpace
  exact TopologyByExample.TwoEndedQuadrant.not_uniqueSequentialLimitsSpace h7
end NamedProof_11220
namespace NamedProof_11233
private theorem intervalFan_markedBalogh_arc :
    TopologyByExample.ArcConnectedSpace
      (TopologyByExample.IntervalFan TopologyByExample.MarkedBalogh.Space) := by
  have : NormalSpace TopologyByExample.MarkedBalogh.Space := inferInstance
  have : T1Space TopologyByExample.MarkedBalogh.Space := inferInstance
  have : T1Space (TopologyByExample.IntervalFan TopologyByExample.MarkedBalogh.Space) :=
    TopologyByExample.IntervalFan.t1
  have : NormalSpace (TopologyByExample.IntervalFan TopologyByExample.MarkedBalogh.Space) :=
    TopologyByExample.IntervalFan.normal
  have : T2Space (TopologyByExample.IntervalFan TopologyByExample.MarkedBalogh.Space) :=
    inferInstance
  have : PathConnectedSpace (TopologyByExample.IntervalFan TopologyByExample.MarkedBalogh.Space) :=
    TopologyByExample.IntervalFan.pathConnected
  have : TopologyByExample.InjectivelyPathConnectedSpace
      (TopologyByExample.IntervalFan TopologyByExample.MarkedBalogh.Space) :=
    TopologyByExample.injectivelyPathConnectedSpace_of_t2_pathPreconnected
  exact TopologyByExample.ArcConnectedSpace.of_injectivelyPathConnectedSpace

private theorem intervalFan_markedBalogh_fpp :
    TopologyByExample.FixedPointProperty
      (TopologyByExample.IntervalFan TopologyByExample.MarkedBalogh.Space) := by
  have : T1Space TopologyByExample.MarkedBalogh.Space := inferInstance
  have : ZeroDimensionalSpace TopologyByExample.MarkedBalogh.Space := inferInstance
  have : TotallySeparatedSpace TopologyByExample.MarkedBalogh.Space := inferInstance
  have : TotallyDisconnectedSpace TopologyByExample.MarkedBalogh.Space := inferInstance
  have : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MarkedBalogh.Space :=
    inferInstance
  exact TopologyByExample.IntervalFan.fixedPointProperty

private theorem intervalFan_markedBalogh_not_cm :
    ¬ TopologyByExample.CountablyMetacompactSpace
      (TopologyByExample.IntervalFan TopologyByExample.MarkedBalogh.Space) := fun _ ↦
  TopologyByExample.MarkedBalogh.not_countablyMetacompact
    (TopologyByExample.IntervalFan.base_countablyMetacompact)

theorem existsWitness142 :
    ∃ (X : Type) (_t : TopologicalSpace X),
      (TopologyByExample.ArcConnectedSpace X) ∧
      (TopologyByExample.FixedPointProperty X) ∧
      (¬(TopologyByExample.CountablyMetacompactSpace X)) :=
  ⟨TopologyByExample.IntervalFan TopologyByExample.MarkedBalogh.Space, inferInstance,
    intervalFan_markedBalogh_arc, intervalFan_markedBalogh_fpp, intervalFan_markedBalogh_not_cm⟩
end NamedProof_11233
namespace NamedProof_11234
theorem existsWitness143 :
    ∃ (X : Type) (_t : TopologicalSpace X),
      (TopologyByExample.ArcConnectedSpace X) ∧
      (TopologyByExample.FixedPointProperty X) ∧
      (¬(TopologyByExample.CountablyParacompactSpace X)) :=
  ⟨TopologyByExample.IntervalFan TopologyByExample.MarkedBalogh.Space, inferInstance,
    NamedProof_11233.intervalFan_markedBalogh_arc,
    NamedProof_11233.intervalFan_markedBalogh_fpp,
    fun _ ↦ NamedProof_11233.intervalFan_markedBalogh_not_cm inferInstance⟩
end NamedProof_11234

/-- TBE-OP-10057: proved via theory engine from `TBE-OP-10056`. -/
theorem op10057 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10057 :=
  Discovery.Proof21.result

/-- TBE-OP-10072: proved via theory engine from `TBE-OP-9512`. -/
theorem op10072 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10072 :=
  Discovery.Proof22.result

/-- TBE-OP-10076: proved via theory engine from `TBE-OP-10303`. -/
theorem op10076 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10076 :=
  Discovery.Proof23.result

/-- TBE-OP-10097: proved via theory engine from `TBE-OP-10252`. -/
theorem op10097 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10097 :=
  Discovery.Proof24.result

/-- TBE-OP-10125: proved via theory engine from `TBE-OP-8713`. -/
theorem op10125 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10125 :=
  Discovery.Proof25.result

/-- TBE-OP-10217: proved via theory engine from `TBE-OP-10671`. -/
theorem op10217 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10217 :=
  Discovery.Proof26.result

/-- TBE-OP-10363: proved via theory engine from `TBE-OP-10357`. -/
theorem op10363 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10363 :=
  Discovery.Proof27.result

/-- TBE-OP-10387: proved via theory engine from `TBE-OP-10329`. -/
theorem op10387 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10387 :=
  Discovery.Proof28.result

/-- TBE-OP-10401: proved via theory engine from `TBE-OP-10173`. -/
theorem op10401 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10401 :=
  Discovery.Proof29.result

/-- TBE-OP-10402: proved via theory engine from `TBE-OP-9939`. -/
theorem op10402 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10402 :=
  Discovery.Proof30.result

/-- TBE-OP-10406: proved via theory engine from `TBE-OP-9409`. -/
theorem op10406 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10406 :=
  Discovery.Proof31.result

/-- TBE-OP-10514: proved via theory engine from `TBE-OP-10179`. -/
theorem op10514 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10514 :=
  Discovery.Proof32.result

/-- TBE-OP-10555: proved via theory engine from `TBE-OP-10726`. -/
theorem op10555 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10555 :=
  Discovery.Proof33.result

/-- TBE-OP-10602: proved via theory engine from `TBE-OP-10765`. -/
theorem op10602 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10602 :=
  Discovery.Proof34.result

/-- TBE-OP-10729: proved via theory engine from `TBE-OP-10828`. -/
theorem op10729 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10729 :=
  Discovery.Proof35.result

/-- TBE-OP-10805: proved via theory engine from `TBE-OP-10179`. -/
theorem op10805 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10805 :=
  Discovery.Proof36.result

/-- TBE-OP-10840: proved via theory engine from `TBE-OP-10765`. -/
theorem op10840 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10840 :=
  Discovery.Proof37.result

/-- TBE-OP-10882: proved via theory engine from `TBE-OP-9007`. -/
theorem op10882 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10882 :=
  Discovery.Proof38.result

/-- TBE-OP-10938: proved via theory engine from `TBE-OP-10939`. -/
theorem op10938 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10938 :=
  Discovery.Proof39.result

/-- TBE-OP-10963: proved via theory engine from `TBE-OP-9487`. -/
theorem op10963 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10963 :=
  Discovery.Proof40.result

/-- TBE-OP-10991: proved via theory engine from `TBE-OP-10992`. -/
theorem op10991 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10991 :=
  Discovery.Proof41.result

/-- TBE-OP-11011: proved via theory engine from `TBE-OP-10979`. -/
theorem op11011 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11011 :=
  Discovery.Proof42.result

/-- TBE-OP-11046: proved via theory engine from `TBE-OP-10915`. -/
theorem op11046 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11046 :=
  Discovery.Proof43.result

/-- TBE-OP-11229: proved via theory engine from `TBE-OP-10102`. -/
theorem op11229 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11229 :=
  Discovery.Proof44.result

/-- TBE-OP-7878: proved via theory engine from `TBE-OP-10056`. -/
theorem op7878 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7878 :=
  Discovery.Proof45.result

/-- TBE-OP-8011: proved via theory engine from `TBE-OP-10056`. -/
theorem op8011 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8011 :=
  Discovery.Proof46.result

/-- TBE-OP-8143: proved via theory engine from `TBE-OP-8500`. -/
theorem op8143 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8143 :=
  Discovery.Proof47.result

/-- TBE-OP-8265: proved via theory engine from `TBE-OP-8004`. -/
theorem op8265 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8265 :=
  Discovery.Proof48.result

/-- TBE-OP-8458: proved via theory engine from `TBE-OP-8744`. -/
theorem op8458 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8458 :=
  Discovery.Proof49.result

/-- TBE-OP-8652: proved via theory engine from `TBE-OP-8744`. -/
theorem op8652 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8652 :=
  Discovery.Proof50.result

/-- TBE-OP-8677: proved via theory engine from `TBE-OP-9939`. -/
theorem op8677 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8677 :=
  Discovery.Proof51.result

/-- TBE-OP-8681: proved via theory engine from `TBE-OP-9939`. -/
theorem op8681 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8681 :=
  Discovery.Proof52.result

/-- TBE-OP-8735: proved via theory engine from `TBE-OP-9509`. -/
theorem op8735 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8735 :=
  Discovery.Proof53.result

/-- TBE-OP-8871: proved via theory engine from `TBE-OP-9409`. -/
theorem op8871 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8871 :=
  Discovery.Proof54.result

/-- TBE-OP-8905: proved via theory engine from `TBE-OP-9296`. -/
theorem op8905 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8905 :=
  Discovery.Proof55.result

/-- TBE-OP-8913: proved via theory engine from `TBE-OP-9394`. -/
theorem op8913 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8913 :=
  Discovery.Proof56.result

/-- TBE-OP-8918: proved via theory engine from `TBE-OP-9474`. -/
theorem op8918 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8918 :=
  Discovery.Proof57.result

/-- TBE-OP-8952: proved via theory engine from `TBE-OP-8963`. -/
theorem op8952 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8952 :=
  Discovery.Proof58.result

/-- TBE-OP-9027: proved via theory engine from `TBE-OP-10329`. -/
theorem op9027 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9027 :=
  Discovery.Proof59.result

/-- TBE-OP-9106: proved via theory engine from `TBE-OP-8520`. -/
theorem op9106 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9106 :=
  Discovery.Proof60.result

/-- TBE-OP-9108: proved via theory engine from `TBE-OP-8713`. -/
theorem op9108 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9108 :=
  Discovery.Proof61.result

/-- TBE-OP-9173: proved via theory engine from `TBE-OP-9409`. -/
theorem op9173 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9173 :=
  Discovery.Proof62.result

/-- TBE-OP-9309: proved via theory engine from `TBE-OP-8713`. -/
theorem op9309 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9309 :=
  Discovery.Proof63.result

/-- TBE-OP-9335: proved via theory engine from `TBE-OP-8744`. -/
theorem op9335 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9335 :=
  Discovery.Proof64.result

/-- TBE-OP-9375: proved via theory engine from `TBE-OP-9939`. -/
theorem op9375 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9375 :=
  Discovery.Proof65.result

/-- TBE-OP-9437: proved via theory engine from `TBE-OP-8520`. -/
theorem op9437 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9437 :=
  Discovery.Proof66.result

/-- TBE-OP-9562: proved via theory engine from `TBE-OP-10329`. -/
theorem op9562 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9562 :=
  Discovery.Proof67.result

/-- TBE-OP-9565: proved via theory engine from `TBE-OP-10102`. -/
theorem op9565 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9565 :=
  Discovery.Proof68.result

/-- TBE-OP-9594: proved via theory engine from `TBE-OP-8726`. -/
theorem op9594 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9594 :=
  Discovery.Proof69.result

/-- TBE-OP-9665: proved via theory engine from `TBE-OP-8726`. -/
theorem op9665 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9665 :=
  Discovery.Proof70.result

/-- TBE-OP-9799: proved via theory engine from `TBE-OP-10011`. -/
theorem op9799 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9799 :=
  Discovery.Proof71.result

/-- TBE-OP-9851: proved via theory engine from `TBE-OP-10481`. -/
theorem op9851 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9851 :=
  Discovery.Proof72.result

/-- TBE-OP-9865: proved via theory engine from `TBE-OP-9800`. -/
theorem op9865 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9865 :=
  Discovery.Proof73.result

/-- TBE-OP-9915: proved via theory engine from `TBE-OP-8520`. -/
theorem op9915 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9915 :=
  Discovery.Proof74.result

/-- TBE-OP-9929: proved via theory engine from `TBE-OP-9409`. -/
theorem op9929 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9929 :=
  Discovery.Proof75.result

/-- TBE-OP-9944: proved via theory engine from `TBE-OP-9409`. -/
theorem op9944 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9944 :=
  Discovery.Proof76.result

/-- TBE-OP-9952: proved via theory engine from `TBE-OP-9939`. -/
theorem op9952 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9952 :=
  Discovery.Proof77.result

/-- TBE-OP-9975: proved via theory engine from `TBE-OP-10481`. -/
theorem op9975 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9975 :=
  Discovery.Proof78.result

/-- TBE-OP-10326: disproved via theory engine exclusion. -/
theorem op10326 : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10326 := by
  rintro ⟨X, t, h⟩
  have hcontra := @Discovery.Proof0.deriveProfile X t
  tauto

/-- TBE-OP-10677: disproved via theory engine exclusion. -/
theorem op10677 : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10677 := by
  rintro ⟨X, t, h⟩
  have hcontra := @Discovery.Proof1.deriveProfile X t
  tauto

/-- TBE-OP-10682: disproved via theory engine exclusion. -/
theorem op10682 : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10682 := by
  rintro ⟨X, t, h⟩
  have hcontra := @Discovery.Proof2.deriveProfile X t
  tauto

/-- TBE-OP-10709: disproved via theory engine exclusion. -/
theorem op10709 : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10709 := by
  rintro ⟨X, t, h⟩
  have hcontra := @Discovery.Proof3.deriveProfile X t
  tauto

/-- TBE-OP-10727: disproved via theory engine exclusion. -/
theorem op10727 : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10727 := by
  rintro ⟨X, t, h⟩
  have hcontra := @Discovery.Proof4.deriveProfile X t
  tauto

/-- TBE-OP-10738: disproved via theory engine exclusion. -/
theorem op10738 : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10738 := by
  rintro ⟨X, t, h⟩
  have hcontra := @Discovery.Proof5.deriveProfile X t
  tauto

/-- TBE-OP-10802: disproved via theory engine exclusion. -/
theorem op10802 : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10802 := by
  rintro ⟨X, t, h⟩
  have hcontra := @Discovery.Proof6.deriveProfile X t
  tauto

/-- TBE-OP-10824: disproved via theory engine exclusion. -/
theorem op10824 : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10824 := by
  rintro ⟨X, t, h⟩
  have hcontra := @Discovery.Proof7.deriveProfile X t
  tauto

/-- TBE-OP-8074: disproved via theory engine exclusion. -/
theorem op8074 : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8074 := by
  rintro ⟨X, t, h⟩
  have hcontra := @Discovery.Proof8.deriveProfile X t
  tauto

/-- TBE-OP-8086: disproved via theory engine exclusion. -/
theorem op8086 : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8086 := by
  rintro ⟨X, t, h⟩
  have hcontra := @Discovery.Proof9.deriveProfile X t
  tauto

/-- TBE-OP-8188: disproved via theory engine exclusion. -/
theorem op8188 : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8188 := by
  rintro ⟨X, t, h⟩
  have hcontra := @Discovery.Proof10.deriveProfile X t
  tauto

/-- TBE-OP-8283: disproved via theory engine exclusion. -/
theorem op8283 : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8283 := by
  rintro ⟨X, t, h⟩
  have hcontra := @Discovery.Proof11.deriveProfile X t
  tauto

/-- TBE-OP-8586: disproved via theory engine exclusion. -/
theorem op8586 : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8586 := by
  rintro ⟨X, t, h⟩
  have hcontra := @Discovery.Proof12.deriveProfile X t
  tauto

/-- TBE-OP-8969: disproved via theory engine exclusion. -/
theorem op8969 : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8969 := by
  rintro ⟨X, t, h⟩
  have hcontra := @Discovery.Proof13.deriveProfile X t
  tauto

/-- TBE-OP-9122: disproved via theory engine exclusion. -/
theorem op9122 : ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9122 := by
  rintro ⟨X, t, h⟩
  have hcontra := @Discovery.Proof14.deriveProfile X t
  tauto

/-- TBE-OP-11220: proved via named space `two-ended-quadrant`. -/
theorem op11220 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11220 :=
  NamedProof_11220.existsWitness141

/-- TBE-OP-11233: proved via named space `interval-fan-marked-balogh`. -/
theorem op11233 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11233 :=
  NamedProof_11233.existsWitness142

/-- TBE-OP-11234: proved via named space `interval-fan-marked-balogh`. -/
theorem op11234 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11234 :=
  NamedProof_11234.existsWitness143


end TopologyByExample.OpenProblems.Resolved.TheoryEngineBatch
