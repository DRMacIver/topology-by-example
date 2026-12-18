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
public import TopologyByExample.Cardinals.Qualitative
public import TopologyByExample.Cardinals.StandardQualitative
public import TopologyByExample.ForbiddenTriples.Cardinals
public import TopologyByExample.ForbiddenTriples.Games
public import TopologyByExample.ForbiddenTriples.GamesCompact
public import TopologyByExample.ForbiddenTriples.GamesMenger
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions0
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions1
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions2
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions3
public import TopologyByExample.ForbiddenTriples.LocalChains
public import TopologyByExample.ForbiddenTriples.LocalCharts
public import TopologyByExample.ForbiddenTriples.LocalPaths
public import TopologyByExample.ForbiddenTriples.LocalSpheres
public import TopologyByExample.ForbiddenTriples.LocalTransitive
public import TopologyByExample.ForbiddenTriples.Orbits
public import TopologyByExample.ForbiddenTriples.Separation
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Operators.CofiniteRefinement
public import TopologyByExample.Operators.CofiniteSober
public import TopologyByExample.Operators.CoreCardinalityTransfers
public import TopologyByExample.Operators.CoreDuplicateTransfers
public import TopologyByExample.Operators.CoreExtensionTransfers
public import TopologyByExample.Operators.CoreOnePointTransfers
public import TopologyByExample.Operators.CorePowerTransfers
public import TopologyByExample.Operators.CoreSumTransfers
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.DomainPowers
public import TopologyByExample.Operators.DuplicateKC
public import TopologyByExample.Operators.DuplicateTransfers
public import TopologyByExample.Operators.GapTransfers
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointBlowUp
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SmythPowerdomain.Sober
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Operators.WedgeBlowUpCovering
public import TopologyByExample.Operators.WedgeDomain
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ColumnLimitProfile
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Spaces.CompactHausdorffBatch7ChCorsonVariants
public import TopologyByExample.Spaces.CompactHausdorffBatch7ScatteredRadial
public import TopologyByExample.Spaces.CompactHausdorffBatch7Track1
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.ContinuumCubeProducts
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.MisraPart01
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.PsiPseudocompact
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RudinBoxHomeomorphisms
public import TopologyByExample.Spaces.RudinPart01
public import TopologyByExample.Spaces.RudinPart02
public import TopologyByExample.Spaces.RudinPart03
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.StarMetrization
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.TodorcevicStrongS
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Theorems.AbelianSummands
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AlmostDisjointFamily
public import TopologyByExample.Theorems.AlmostDisjointnessPrinciples
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.AntiSequential
public import TopologyByExample.Theorems.ArcConnectedObstructions
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcExampleCoverage
public import TopologyByExample.Theorems.ArcIndiscreteProduct
public import TopologyByExample.Theorems.ArcJoining
public import TopologyByExample.Theorems.ArcLikeCharacterization
public import TopologyByExample.Theorems.ArcLikePlaneCharts
public import TopologyByExample.Theorems.BanachCategory
public import TopologyByExample.Theorems.BernsteinMeagreReservoir
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.BiconnectedProducts
public import TopologyByExample.Theorems.BiconnectedT0
public import TopologyByExample.Theorems.BiconnectedWellFiltered
public import TopologyByExample.Theorems.BinaryCW
public import TopologyByExample.Theorems.BinaryHomology
public import TopologyByExample.Theorems.BinaryHomotopy
public import TopologyByExample.Theorems.BingMetrization
public import TopologyByExample.Theorems.BoundingScale
public import TopologyByExample.Theorems.BridgeTreeHomeoFixed
public import TopologyByExample.Theorems.BrownMonotoneUnion
public import TopologyByExample.Theorems.CHPunctureNonnormal
public import TopologyByExample.Theorems.CWCompact1D
public import TopologyByExample.Theorems.CWCompactTheorems
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexOperators
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWLefschetz
public import TopologyByExample.Theorems.CWTorsion
public import TopologyByExample.Theorems.CWTorus
public import TopologyByExample.Theorems.CWWhiteheadContractible
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CardinalArithmeticCases
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CccSigmaLocallyFiniteBase
public import TopologyByExample.Theorems.CdhComponents
public import TopologyByExample.Theorems.CdhLocalConnectedness
public import TopologyByExample.Theorems.CdhOrbits
public import TopologyByExample.Theorems.CdhStabilizers
public import TopologyByExample.Theorems.ChaberCountablyCompact
public import TopologyByExample.Theorems.ClopenComposition
public import TopologyByExample.Theorems.ClopenExamples
public import TopologyByExample.Theorems.ClopenLocalization
public import TopologyByExample.Theorems.ClosedCoverTransfers
public import TopologyByExample.Theorems.ClosedDiscreteNaturals
public import TopologyByExample.Theorems.ClosedExtensionObstructions
public import TopologyByExample.Theorems.ClosedExtensionSelectionGames
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.ClosureCardinality
public import TopologyByExample.Theorems.CofiniteConnected
public import TopologyByExample.Theorems.CoherentBaire
public import TopologyByExample.Theorems.CollapseParovicenko
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactBiconnectedAndIndiscreteTransfers
public import TopologyByExample.Theorems.CompactCountablyCompact
public import TopologyByExample.Theorems.CompactHausdorffBatch13NSVOCA
public import TopologyByExample.Theorems.CompactHausdorffBatch13WatsonFleissner
public import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
public import TopologyByExample.Theorems.CompactHausdorffBatch4ZfcTheorems
public import TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems
public import TopologyByExample.Theorems.CompactHausdorffBatch9Exclusions
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
public import TopologyByExample.Theorems.CompactHausdorffParacompactOrderTheorems
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
public import TopologyByExample.Theorems.CompactHausdorffTransfers
public import TopologyByExample.Theorems.CompactOpenHomeoProducts
public import TopologyByExample.Theorems.CompactOpenTranslates
public import TopologyByExample.Theorems.CompactOrbitCounts
public import TopologyByExample.Theorems.CompactParacompactTransfers
public import TopologyByExample.Theorems.CompactScatteredAndT1Biconnected
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CompactUniqueEffros
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CompatibleGroupSeparation
public import TopologyByExample.Theorems.ComplementTopologyDispersion
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.CompletelyMetrizableUnion
public import TopologyByExample.Theorems.CompletelyNormalCoherent
public import TopologyByExample.Theorems.CompletelyNormalConnectedScattered
public import TopologyByExample.Theorems.Composants
public import TopologyByExample.Theorems.ConnectedCardinality
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.ContinuumwiseDenseSets
public import TopologyByExample.Theorems.ContractibleOrder
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.CountableClopenCovers
public import TopologyByExample.Theorems.CountableCompactBasis
public import TopologyByExample.Theorems.CountableCompactHausdorff
public import TopologyByExample.Theorems.CountableDimensionExtensions
public import TopologyByExample.Theorems.CountableDimensionObstructions
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.CountableLocalOrder
public import TopologyByExample.Theorems.CountableScottSobriety
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CountablyCompactRegular
public import TopologyByExample.Theorems.CountablyInfinite
public import TopologyByExample.Theorems.CountablyMetacompactDecreasing
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CuratedPruningPass1
public import TopologyByExample.Theorems.CuratedPruningPass3
public import TopologyByExample.Theorems.CutMore
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.DeletedAlmostDiscreteMetacompact
public import TopologyByExample.Theorems.DendriteFiniteTrees
public import TopologyByExample.Theorems.DendriteRetractions
public import TopologyByExample.Theorems.Dendrites
public import TopologyByExample.Theorems.DenseCompleteGDelta
public import TopologyByExample.Theorems.DenseTraceBiconnected
public import TopologyByExample.Theorems.DenseTranslates
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.DiamondEnumerations
public import TopologyByExample.Theorems.DiamondLadders
public import TopologyByExample.Theorems.DieudonneRealcompact
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteNaturalsPower
public import TopologyByExample.Theorems.DiscreteOpenRefinements
public import TopologyByExample.Theorems.DispersionLocallyConnectedObstructions
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainProducts
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryFrontierTheorems
public import TopologyByExample.Theorems.DomainTheoryLandmarks
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DominatingScale
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.DuplicateCovering
public import TopologyByExample.Theorems.EmbeddedArcs
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.ExactCardinalityTransfers
public import TopologyByExample.Theorems.ExistingCharacterisations
public import TopologyByExample.Theorems.ExtensionTransfers
public import TopologyByExample.Theorems.ExtremallyDisconnectedDense
public import TopologyByExample.Theorems.FactorTransfers
public import TopologyByExample.Theorems.FewerThanContinuum
public import TopologyByExample.Theorems.FiniteDimensionalSobriety
public import TopologyByExample.Theorems.FinitePowerSelection
public import TopologyByExample.Theorems.FixedPointProperty
public import TopologyByExample.Theorems.FrechetProductMetric
public import TopologyByExample.Theorems.FullNormalSeparable
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GammaSelections
public import TopologyByExample.Theorems.GeneralTopologyDefinitions
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.GoSpaceAndStronglyParacompact
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HSpaceProducts
public import TopologyByExample.Theorems.HarvestedImplications
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HereditarilyConnectedDispersion
public import TopologyByExample.Theorems.HereditaryUnicoherence
public import TopologyByExample.Theorems.HewittSequential
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HurewiczSquare.Main
public import TopologyByExample.Theorems.HyperconnectedSobriety
public import TopologyByExample.Theorems.IndecomposableInverseLimits
public import TopologyByExample.Theorems.IndiscreteFactorArcs
public import TopologyByExample.Theorems.InfiniteComponentBoundaryOrder
public import TopologyByExample.Theorems.InseparableActions
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.KOmegaSeparation
public import TopologyByExample.Theorems.Katetov
public import TopologyByExample.Theorems.KatetovSequence
public import TopologyByExample.Theorems.LindelofCharacterBound
public import TopologyByExample.Theorems.LiphamLocallyConnectedObstructions
public import TopologyByExample.Theorems.LiphamObstructionsWave2
public import TopologyByExample.Theorems.LiphamObstructionsWave3
public import TopologyByExample.Theorems.LocalArcCardinality
public import TopologyByExample.Theorems.LocalCountabilityObstructions
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LocallyCompactRemainderMetacompact
public import TopologyByExample.Theorems.LocallyConnectedOrder
public import TopologyByExample.Theorems.LocallyPseudometrizableBaire
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricOpenExtensionMetacompact
public import TopologyByExample.Theorems.MonotoneMapsAndLimits
public import TopologyByExample.Theorems.MoreCompressions
public import TopologyByExample.Theorems.NaturalsPowerMetacompact
public import TopologyByExample.Theorems.NetworkExtensions
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.NoetherianCountability
public import TopologyByExample.Theorems.NoetherianDispersion
public import TopologyByExample.Theorems.NoetherianSemiregular
public import TopologyByExample.Theorems.NoetherianValues
public import TopologyByExample.Theorems.NoetherianWellFiltered
public import TopologyByExample.Theorems.NormalArcObstruction
public import TopologyByExample.Theorems.NormalDimension
public import TopologyByExample.Theorems.NormalRealProduct
public import TopologyByExample.Theorems.NotT1BiconnectedNoDispersion
public import TopologyByExample.Theorems.OmegaBounded
public import TopologyByExample.Theorems.OnePointCompactification
public import TopologyByExample.Theorems.OnePointCompactificationRealTvsArcs
public import TopologyByExample.Theorems.OnePointDispersion
public import TopologyByExample.Theorems.OpenProblemTheorems
public import TopologyByExample.Theorems.OpenRefinementMetacompact
public import TopologyByExample.Theorems.OrderConnectedIntervals
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.OrderHSpace
public import TopologyByExample.Theorems.OrderIntervals
public import TopologyByExample.Theorems.OrderTopology
public import TopologyByExample.Theorems.OrderedOrbitCounts
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.ParaDirected
public import TopologyByExample.Theorems.ParaIsolated
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PathClasses
public import TopologyByExample.Theorems.PathDispersion
public import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.PathlessCone
public import TopologyByExample.Theorems.PathlessConeConnected
public import TopologyByExample.Theorems.PathlessConeTransfers
public import TopologyByExample.Theorems.PathlessDegreeZero
public import TopologyByExample.Theorems.PerfectCountableProducts
public import TopologyByExample.Theorems.PerfectSecondCountableProduct
public import TopologyByExample.Theorems.PerfectlyNormalCompact
public import TopologyByExample.Theorems.PerfectlyNormalSigmaBasis
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PlaneClosedCover
public import TopologyByExample.Theorems.PlankNotNormal
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PointwiseSeparation
public import TopologyByExample.Theorems.PolishGraph
public import TopologyByExample.Theorems.PolishHomogeneousCut
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Theorems.PolishSpacesCompactDim
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.PolishSpacesOperators2
public import TopologyByExample.Theorems.PolishSpacesOrderDim
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
public import TopologyByExample.Theorems.PolishSpacesZeroDimChar
public import TopologyByExample.Theorems.PowerContinuum
public import TopologyByExample.Theorems.PrespectralPower
public import TopologyByExample.Theorems.ProductWeakSeparationTransfers
public import TopologyByExample.Theorems.PropertyCombinations
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.PseudocompactCovers
public import TopologyByExample.Theorems.PseudocompactProduct
public import TopologyByExample.Theorems.PunctiformActions
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RefinementSequence
public import TopologyByExample.Theorems.RefinementSequences
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.RetractMetacompactness
public import TopologyByExample.Theorems.SampleTrivialResolutions
public import TopologyByExample.Theorems.ScatteredActions
public import TopologyByExample.Theorems.ScatteredGaps
public import TopologyByExample.Theorems.ScatteredMetricGDelta
public import TopologyByExample.Theorems.ScatteredObstructions
public import TopologyByExample.Theorems.ScatteredStudyObstructions
public import TopologyByExample.Theorems.ScottCompleteLattice
public import TopologyByExample.Theorems.ScottProductCore
public import TopologyByExample.Theorems.SelectiveDiagonal
public import TopologyByExample.Theorems.SelectivePoints
public import TopologyByExample.Theorems.SemimetrizableProperties
public import TopologyByExample.Theorems.SeparableCompression
public import TopologyByExample.Theorems.SeparatedActions
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SeparationQuotient
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SharpOrbits
public import TopologyByExample.Theorems.SigmaCompactZeroDimensional
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteNormal
public import TopologyByExample.Theorems.SigmaRelativelyCompact
public import TopologyByExample.Theorems.SizeThreeGapResolutions
public import TopologyByExample.Theorems.SizeTwoGapResolutions
public import TopologyByExample.Theorems.SmallCardinalities
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SmallFiberEmbeddings
public import TopologyByExample.Theorems.SmallPropertySets
public import TopologyByExample.Theorems.SpecialLuzinProduct
public import TopologyByExample.Theorems.SpecialPoints
public import TopologyByExample.Theorems.StoneCechClosedCopies
public import TopologyByExample.Theorems.StoneCechZeroSetPresentation
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SumCollectionwiseNormal
public import TopologyByExample.Theorems.SumKSpaceReflections
public import TopologyByExample.Theorems.TailHomeoFixed
public import TopologyByExample.Theorems.TargetSpaceClosures
public import TopologyByExample.Theorems.TightP
public import TopologyByExample.Theorems.TodorcevicPart02
public import TopologyByExample.Theorems.TorsionLocalOrbits
public import TopologyByExample.Theorems.TorsionOrbits
public import TopologyByExample.Theorems.TotallyPathDisconnectedHomotopy
public import TopologyByExample.Theorems.Towers
public import TopologyByExample.Theorems.TriageBatch10Theorems
public import TopologyByExample.Theorems.TriageBatch11Theorems
public import TopologyByExample.Theorems.TriageBatch2Theorems
public import TopologyByExample.Theorems.TriageBatch3Theorems
public import TopologyByExample.Theorems.TriageBatch5Theorems
public import TopologyByExample.Theorems.TriageBatch6Theorems
public import TopologyByExample.Theorems.TriageBatch9Theorems
public import TopologyByExample.Theorems.TripleCW
public import TopologyByExample.Theorems.TripleCuts
public import TopologyByExample.Theorems.TripleSpheres
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.TwoOmegaSum
public import TopologyByExample.Theorems.UltraconnectedBiconnected
public import TopologyByExample.Theorems.UltraconnectedDispersion
public import TopologyByExample.Theorems.UltranormalAndRealcompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniformConeCompact
public import TopologyByExample.Theorems.UniformConeCovering
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.WeakSeparationSum
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.WedgeHomotopyAndBaireTransfers
public import TopologyByExample.Theorems.ZeroDimAndScatteredChar
public meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Machine check of canonical theorems (shard 01)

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

namespace TopologyByExample.Generated.ContentCheck.Theorems01

/-! ## Theorems with status `lean` -/

-- 2-markov-menger-locally-n-euclidean-implies-sigma-compact: A space that is 2-Markov Menger and locally $n$-Euclidean is σ-compact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .two X) (h2 : TopologyByExample.LocalModels.Fixed false X) :
    SigmaCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T292 _ _ h1 h2 hn)
-- acyclic-countable-sets-closed-implies-not-nowhere-locally-compact: A space that is acyclic and has all countable subsets closed is not nowhere locally compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AcyclicSpace X] [TopologyByExample.CountableSetsClosed X] :
    ¬(TopologyByExample.NowhereLocallyCompactSpace X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T271 _ _ inferInstance inferInstance hn)
-- acyclic-countable-sets-closed-implies-second-category: A space that is acyclic and has all countable subsets closed is of second category
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AcyclicSpace X] [TopologyByExample.CountableSetsClosed X] :
    ¬ IsMeagre (Set.univ : Set X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T410 _ _ inferInstance inferInstance hn)
-- acyclic-implies-connected: Acyclic spaces are connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AcyclicSpace X] :
    PreconnectedSpace X :=
    TopologyByExample.CWComplexes.acyclic_connected
-- admits-group-implies-completely-regular: Topological groups are completely regular
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    CompletelyRegularSpace X :=
    TopologyByExample.completelyRegularSpace_of_admitsGroup
-- admits-group-implies-h-space: Topological groups are H-spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    TopologyByExample.AdmitsHSpaceStructure X :=
    TopologyByExample.CWComplexes.admitsTopologicalGroupStructure_admitsHSpaceStructure
-- admits-topological-group-structure-alexandrov-implies-ultranormal: A space that admits a topological group structure and is Alexandrov is ultranormal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [AlexandrovDiscrete X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T150 _ _ inferInstance inferInstance hn)
-- admits-topological-group-structure-countable-implies-ultranormal: A space that admits a topological group structure and is countable is ultranormal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [Countable X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T302 _ _ inferInstance inferInstance hn)
-- adp2-equals-ap: The asymmetric almost disjointness principle cardinal $\mathfrak{adp}_2$ equals $\mathfrak{ap}$
noncomputable example := @TopologyByExample.AlmostDisjointnessPrinciples.adp2_eq_ap
assert_standard_axioms TopologyByExample.AlmostDisjointnessPrinciples.adp2_eq_ap
-- aleph-zero-space-cech-complete-implies-embeds-in-w-group: A space that is an $\aleph_0$-space and Čech complete embeds in a topological $W$-group
example (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) [TopologyByExample.CechCompleteSpace X] :
    TopologyByExample.EmbedsInWGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T651 _ _ h1 inferInstance hn)
-- aleph-zero-space-core-compact-implies-polish: A space that is an $\aleph_0$-space and core-compact is Polish
example (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) [TopologyByExample.CoreCompactSpace X] :
    TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T106 _ _ h1 inferInstance hn)
-- aleph-zero-space-implies-countable-k-network: $\aleph_0$-spaces have a countable $k$-network
example (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) :
    TopologyByExample.CountableKNetwork X :=
    TopologyByExample.Networks.AlephZero.network h1
-- aleph-zero-space-lc-implies-locally-arc-connected: A space that is an $\aleph_0$-space and $LC$ is locally arc connected
example (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) (h2 : LocallyContractibleSpace (X)) :
    TopologyByExample.LocallyArcConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T344 _ _ h1 h2 hn)
-- alexandroff-duplicate-anticompact: Anticompactness and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AnticompactSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.AnticompactSpace X) :=
    TopologyByExample.AlexandroffDuplicate.anticompactSpace_iff
-- alexandroff-duplicate-baire: Every Alexandroff duplicate is Baire
example (X : Type u) [TopologicalSpace X] :
    ((BaireSpace (TopologyByExample.AlexandroffDuplicate X))) :=
    TopologyByExample.AlexandroffDuplicate.baireSpace
-- alexandroff-duplicate-compact: An Alexandroff duplicate is compact iff the space is
example (X : Type u) [TopologicalSpace X] :
    (CompactSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (CompactSpace X) :=
    TopologyByExample.AlexandroffDuplicate.compactSpace_iff
-- alexandroff-duplicate-countably-metacompact: Countable metacompactness and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.CountablyMetacompactSpace X) :=
    TopologyByExample.AlexandroffDuplicate.countablyMetacompactSpace_iff
-- alexandroff-duplicate-functionally-hausdorff: Functional Hausdorffness and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.FunctionallyHausdorffSpace X) :=
    TopologyByExample.AlexandroffDuplicate.functionallyHausdorffSpace_iff
-- alexandroff-duplicate-has-countable-dispersion-set: Countable dispersion sets and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasCountableDispersionSet (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.HasCountableDispersionSet X) :=
    TopologyByExample.AlexandroffDuplicate.dispersion_iff
-- alexandroff-duplicate-homeomorphism-fixed-point-property: Fixed points of homeomorphisms of an Alexandroff duplicate
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.HomeomorphismFixedPointProperty X)) :=
    TopologyByExample.AlexandroffDuplicate.reflectHFPP
-- alexandroff-duplicate-kc-space: The KC property and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.KCSpace X) :=
    TopologyByExample.AlexandroffDuplicate.kcSpace_iff
-- alexandroff-duplicate-lindelof: The Lindelöf property and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (LindelofSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (LindelofSpace X) :=
    TopologyByExample.AlexandroffDuplicate.lindelofSpace_iff
-- alexandroff-duplicate-locally-arc-connected: Local arc connectedness passes from an Alexandroff duplicate to its space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.LocallyArcConnectedSpace X)) :=
    TopologyByExample.AlexandroffDuplicate.locallyArcConnectedSpace_of_duplicate
-- alexandroff-duplicate-locally-compact: An Alexandroff duplicate is locally compact iff the space is
example (X : Type u) [TopologicalSpace X] :
    (LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (LocallyCompactSpace X) :=
    TopologyByExample.AlexandroffDuplicate.locallyCompactSpace_iff
-- alexandroff-duplicate-pseudocompact: Pseudocompactness of an Alexandroff duplicate
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.PseudocompactSpace (TopologyByExample.AlexandroffDuplicate X)) → (CountablyCompactSpace X)) ∧ ((CountablyCompactSpace X) → (TopologyByExample.PseudocompactSpace (TopologyByExample.AlexandroffDuplicate X))) :=
    ⟨TopologyByExample.AlexandroffDuplicate.pseudocompactSpace_iff.mp, TopologyByExample.AlexandroffDuplicate.pseudocompactSpace_iff.mpr⟩
-- alexandroff-duplicate-radial: Radiality and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RadialSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.RadialSpace X) :=
    TopologyByExample.AlexandroffDuplicate.radial_iff
-- alexandroff-duplicate-semiregular: Semiregularity passes to an Alexandroff duplicate
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.SemiregularSpace X) → (TopologyByExample.SemiregularSpace (TopologyByExample.AlexandroffDuplicate X))) :=
    TopologyByExample.AlexandroffDuplicate.semiregularSpace_of_base
-- alexandroff-duplicate-sequential: Sequentiality and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (SequentialSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (SequentialSpace X) :=
    TopologyByExample.AlexandroffDuplicate.sequentialSpace_iff
-- alexandroff-duplicate-t1: An Alexandroff duplicate is T₁ iff the space is
example (X : Type u) [TopologicalSpace X] :
    (T1Space (TopologyByExample.AlexandroffDuplicate X)) ↔ (T1Space X) :=
    TopologyByExample.AlexandroffDuplicate.t1Space_iff
-- alexandroff-duplicate-t2: An Alexandroff duplicate is Hausdorff iff the space is
example (X : Type u) [TopologicalSpace X] :
    (T2Space (TopologyByExample.AlexandroffDuplicate X)) ↔ (T2Space X) :=
    TopologyByExample.AlexandroffDuplicate.t2Space_iff
-- alexandroff-duplicate-totally-path-disconnected: Total path disconnectedness and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
    TopologyByExample.AlexandroffDuplicate.totallyPathDisconnectedSpace_iff
-- alexandroff-duplicate-urysohn: Urysohn separation and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (T25Space (TopologyByExample.AlexandroffDuplicate X)) ↔ (T25Space X) :=
    TopologyByExample.AlexandroffDuplicate.t25Space_iff
-- alexandroff-duplicate-weakly-locally-compact: Weak local compactness and Alexandroff duplicates
example (X : Type u) [TopologicalSpace X] :
    (WeaklyLocallyCompactSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (WeaklyLocallyCompactSpace X) :=
    TopologyByExample.AlexandroffDuplicate.weaklyLocallyCompactSpace_iff
-- alexandroff-duplicate-weight-at-most-c-reflection: Alexandroff duplicates reflect weight at most the continuum
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.WeightAtMostContinuum (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.WeightAtMostContinuum X)) :=
    fun _ ↦ TopologyByExample.AlexandroffDuplicate.weight_reflect
-- alexandroff-urysohn-cantor-times-rationals-characterisation: Alexandroff–Urysohn characterisation of the Cantor set times the rationals
example (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [TopologyByExample.NowhereLocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] [TopologyByExample.HomogeneousSpace X] (h7 : ¬(Countable X)) :
    Nonempty (X ≃ₜ ((ℕ → Bool) × ℚ)) :=
    TopologyByExample.Characterisations.alexandroff_urysohn_cantorSet_prod_rat (X := X) h7
assert_standard_axioms TopologyByExample.Characterisations.alexandroff_urysohn_cantorSet_prod_rat
-- alexandrov-dieudonne-complete-implies-ultranormal: A space that is Alexandrov and Dieudonné complete is ultranormal
example (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [TopologyByExample.DieudonneCompleteSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T328 _ _ inferInstance inferInstance hn)
-- alexandrov-implies-b-space: Alexandrov spaces are $B$-spaces
example (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] :
    TopologyByExample.BSpace X :=
    TopologyByExample.bSpace_of_alexandrovDiscrete
-- alexandrov-implies-locally-compact: Alexandrov spaces are locally compact
example (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] :
    LocallyCompactSpace X :=
    inferInstance
-- almost-discrete-implies-not-discrete: Almost discrete spaces are not discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    ¬(DiscreteTopology X) :=
    TopologyByExample.AlmostDiscreteSpace.not_discreteTopology
-- almost-discrete-implies-not-open-orbits: Almost discrete spaces do not have open homeomorphism orbits
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    ¬(TopologyByExample.OpenOrbitsSpace X) :=
    TopologyByExample.almostDiscrete_not_openOrbits
-- almost-discrete-implies-scattered: Every almost discrete space is scattered
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.ScatteredSpace X :=
    TopologyByExample.SampleTrivialResolutions.scattered_of_almostDiscrete
-- almost-discrete-implies-strongly-choquet: Almost discrete spaces are strongly Choquet
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.StronglyChoquetSpace.almost_discrete
-- almost-discrete-r0-implies-not-semilocally-contractible: A space that is almost discrete and R₀ is not semilocally contractible
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [R0Space X] :
    ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T365 _ _ inferInstance inferInstance hn)
-- almost-discrete-sequentially-discrete-implies-not-semilocally-contractible: A space that is almost discrete and sequentially discrete is not semilocally contractible
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T800 _ _ inferInstance hn inferInstance)
-- almost-discrete-t1-implies-strongly-kc: Almost discrete T₁ spaces are strongly KC
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [T1Space X] :
    TopologyByExample.StronglyKCSpace X :=
    TopologyByExample.stronglyKC_of_almostDiscrete_t1
-- almost-disjoint-maximal-extension: Every almost-disjoint family extends to a maximal one
noncomputable example := @TopologyByExample.IsAlmostDisjointFamily.exists_maximal_extension
assert_standard_axioms TopologyByExample.IsAlmostDisjointFamily.exists_maximal_extension
-- alpha-3-implies-alpha-4: $\alpha_{3}$ implies $\alpha_{4}$
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.Alpha.Space .three X) :
    TopologyByExample.Alpha.Space .four X :=
    TopologyByExample.Alpha.three_four h1
-- alternating-reciprocals-ordinal: The alternating reciprocal subset is homeomorphic to the ordinal space below omega times two
noncomputable example := @TopologyByExample.TwoOmegaSum.alternatingHomeomorph
assert_standard_axioms TopologyByExample.TwoOmegaSum.alternatingHomeomorph
-- anticompact-arc-connected-implies-discrete: Every anticompact arc connected space is discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [TopologyByExample.ArcConnectedSpace X] :
    DiscreteTopology X :=
    TopologyByExample.SizeThreeGapResolutions.discreteTopology_of_anticompact_arcConnected
-- anticompact-compact-implies-finite: Anticompact compact spaces are finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [CompactSpace X] :
    Finite X :=
    TopologyByExample.AnticompactSpace.finite
-- anticompact-k-omega-1-space-implies-countable-spread: A space that is anticompact and a $k_{\omega,1}$-space has countable spread
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    TopologyByExample.CountableSpread X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T427 _ _ inferInstance hn h2)
-- anticompact-k-omega-1-space-implies-not-cardinality-c: A space that is anticompact and a $k_{\omega,1}$-space does not have cardinality equal to $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    ¬(Cardinal.mk X = Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T440 _ _ inferInstance hn h2)
-- anticompact-k-omega-1-space-implies-separable: A space that is anticompact and a $k_{\omega,1}$-space is separable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    TopologicalSpace.SeparableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T429 _ _ inferInstance h2 hn)
-- anticompact-locally-pseudometrizable-implies-ultranormal: A space that is anticompact and locally pseudometrizable is ultranormal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [TopologyByExample.LocallyPseudoMetrizableSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T459 _ _ inferInstance inferInstance hn)
-- anticompact-markov-k-rothberger-implies-separable: A space that is anticompact and Markov k-Rothberger is separable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CoverGames.Wins .compact .one .current X) :
    TopologicalSpace.SeparableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T513 _ _ inferInstance h2 hn)
-- anticompact-sigma-locally-finite-network-implies-sigma-locally-finite-k-network: In an anticompact space a σ-locally finite network is a σ-locally finite $k$-network
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [TopologyByExample.SigmaLocallyFiniteNetwork X] :
    TopologyByExample.SigmaLocallyFiniteKNetwork X :=
    TopologyByExample.SigmaLocallyFiniteKNetwork.of_anticompact
-- anticompact-t1-implies-kc-square: Anticompact T₁ spaces have KC squares
example (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.AnticompactSpace X] :
    TopologyByExample.KCSquare X :=
    TopologyByExample.kcSquare_of_t1Space_of_anticompactSpace
-- anticompact-t1-implies-sequentially-discrete: Anticompact T₁ spaces are sequentially discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [T1Space X] :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    TopologyByExample.AnticompactSpace.sequentiallyDiscreteSpace
-- arc-connected-countable-sets-closed-implies-indiscrete: A space that is arc connected and has all countable subsets closed is indiscrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] [TopologyByExample.CountableSetsClosed X] :
    IndiscreteTopology X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T237 _ _ inferInstance inferInstance hn)
-- arc-connected-locally-countable-implies-subsingleton: Arc-connected locally countable spaces have at most one point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] [TopologyByExample.LocallyCountableSpace X] :
    Subsingleton X :=
    TopologyByExample.SatI.subsingleton_of_locallyCountable
-- arc-like-inverse-limit-characterization: Arc-like continua as inverse limits of arcs
noncomputable example := @TopologyByExample.ArcLike.hasIntervalMaps_iff_onto_inverse_limit
assert_standard_axioms TopologyByExample.ArcLike.hasIntervalMaps_iff_onto_inverse_limit
-- artinian-implies-hereditarily-separable: Every Artinian space is hereditarily separable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.ArtinianSpace.hereditarilySeparable
-- artinian-implies-limit-point-compact: Every Artinian space is limit point compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.ArtinianSpace.limitPointCompact
-- artinian-t1-implies-finite: Every Artinian T₁ space is finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] [T1Space X] :
    Finite X :=
    TopologyByExample.ArtinianSpace.finite
-- at-least-four-points-implies-at-least-three-points: Four distinct points suffice for three
example (X : Type u) [TopologicalSpace X] (h1 : 4 ≤ Cardinal.mk X) :
    3 ≤ Cardinal.mk X :=
    TopologyByExample.SmallCardinalities.three_of_four h1
-- at-least-three-points-implies-nontrivial: A space with at least three points has at least two
example (X : Type u) [TopologicalSpace X] (h1 : 3 ≤ Cardinal.mk X) :
    ¬(Subsingleton X) :=
    TopologyByExample.SmallCardinalities.not_subsingleton h1
-- at-most-c-implies-less-than-2-to-c: A set of size at most continuum is smaller than the power set of the real line
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ Cardinal.continuum) :
    Cardinal.mk X < 2 ^ Cardinal.continuum :=
    TopologyByExample.ltPowerContinuum_of_le_continuum h1
-- b-space-implies-c-space: $B$-spaces are $C$-spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BSpace X] :
    TopologyByExample.CSpace X :=
    TopologyByExample.cSpace_of_bSpace
-- b-space-implies-compact-open-basis: $B$-spaces have a basis of compact open sets
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BSpace X] :
    PrespectralSpace X :=
    TopologyByExample.prespectralSpace_of_bSpace
-- baire-dense-interior-metacompactness: A Baire obstruction from dense interiors of traces
noncomputable example := @TopologyByExample.not_countablyMetacompactSpace_of_dense_interiors
assert_standard_axioms TopologyByExample.not_countablyMetacompactSpace_of_dense_interiors
-- baire-finer-topology: A finer topology whose nonempty open sets contain nonempty open sets of a Baire topology is Baire
noncomputable example := @TopologyByExample.baireSpace_of_le
assert_standard_axioms TopologyByExample.baireSpace_of_le
-- baire-hyperconnected-countable-dimensional-implies-separable: Baire hyperconnected countable-dimensional spaces are separable
example (X : Type u) [TopologicalSpace X] [BaireSpace X] [PreirreducibleSpace X] [TopologyByExample.CountableDimensionalSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.separable_of_baire_preirreducible_countableDimensional
-- baire-locally-countable-t1-implies-isolated-point: Nonempty locally countable Baire T₁ spaces have an isolated point
example (X : Type u) [TopologicalSpace X] [T1Space X] [BaireSpace X] [TopologyByExample.LocallyCountableSpace X] [Nonempty X] :
    TopologyByExample.HasIsolatedPoint X :=
    TopologyByExample.isolated_of_baire_locallyCountable
-- basically-disconnected-completely-regular-implies-zero-dimensional: Completely regular basically disconnected spaces are zero-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] [CompletelyRegularSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.SatC.zeroDimensional_of_basicallyDisconnected
-- basically-disconnected-fully-normal-implies-has-countable-dispersion-set: A space that is basically disconnected and fully normal has a countable dispersion set
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : TopologyByExample.FullyT4Space X ∧ T1Space X) :
    TopologyByExample.HasCountableDispersionSet X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T627 _ _ inferInstance h2 hn)
-- basically-disconnected-k-omega-3-space-implies-countable-dimensional: A space that is basically disconnected and a $k_{\omega,3}$-space is countable-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.CountableDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T105 _ _ inferInstance hn h2)
-- basically-disconnected-k-omega-3-space-implies-totally-disconnected: A space that is basically disconnected and a $k_{\omega,3}$-space is totally disconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TotallyDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T812 _ _ inferInstance h2 hn)
-- basically-disconnected-realcompact-implies-countable-dimensional: A space that is basically disconnected and realcompact is countable-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] [TopologyByExample.RealcompactSpace X] :
    TopologyByExample.CountableDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T473 _ _ inferInstance hn inferInstance)
-- biconnected-hereditarily-connected-implies-omega-rothberger: A space that is biconnected and hereditarily connected is ω-Rothberger
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    TopologyByExample.CoverGames.Wins .omega .one .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T746 _ _ inferInstance inferInstance hn)
-- biconnected-implies-well-filtered: Biconnected spaces are well-filtered
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.BiconnectedSpace.wellFilteredSpace
-- biconnected-k-omega-3-space-implies-locally-contractible: A space that is biconnected and a $k_{\omega,3}$-space is locally contractible
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T754 _ _ inferInstance h2 hn)
-- biconnected-k-omega-3-space-implies-not-cardinality-2-to-c: A space that is biconnected and a $k_{\omega,3}$-space does not have cardinality equal to $2^{\mathfrak c}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T671 _ _ inferInstance hn h2)
-- biconnected-k-omega-3-space-implies-not-cardinality-c: A space that is biconnected and a $k_{\omega,3}$-space does not have cardinality equal to $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    ¬(Cardinal.mk X = Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T275 _ _ inferInstance hn h2)
-- biconnected-k-omega-3-space-implies-separable-compression: A space that is biconnected and a $k_{\omega,3}$-space has a separable metrizable compression
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.SeparableCompression X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T790 _ _ inferInstance h2 hn)
-- biconnected-locally-euclidean-implies-omega-menger: A space that is biconnected and locally Euclidean is ω-Menger
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Variable false X) :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T759 _ _ inferInstance h2 hn)
-- biconnected-not-dispersion-scattered-implies-locally-connected: Dispersion-free biconnected scattered spaces are locally connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : ¬(TopologyByExample.HasDispersionPoint X)) [TopologyByExample.ScatteredSpace X] :
    LocallyConnectedSpace X :=
    TopologyByExample.locallyConnectedSpace_of_biconnectedSpace_of_not_hasDispersionPoint_of_scatteredSpace h2
-- biconnected-not-t0-implies-finite: Biconnected spaces that are not T₀ are finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : ¬(T0Space X)) :
    Finite X :=
    TopologyByExample.BiconnectedSpace.finite_of_not_t0 h2
-- biconnected-product-has-subsingleton-factor: A biconnected product has a factor with at most one point
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.BiconnectedSpace (X × Y)) → (Subsingleton X) ∨ (Subsingleton Y)) :=
    fun _ ↦ TopologyByExample.subsingleton_or_subsingleton_of_biconnected_prod
-- biconnected-topological-manifold-with-boundary-implies-compact: A space that is biconnected and a topological manifold with boundary is compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Manifold true X) :
    CompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T661 _ _ inferInstance hn h2)
-- biconnected-topological-manifold-with-boundary-implies-countable: A space that is biconnected and a topological manifold with boundary is countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Manifold true X) :
    Countable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T665 _ _ inferInstance hn h2)
-- biconnected-topological-manifold-with-boundary-implies-omega-rothberger: A space that is biconnected and a topological manifold with boundary is ω-Rothberger
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Manifold true X) :
    TopologyByExample.CoverGames.Wins .omega .one .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T709 _ _ inferInstance hn h2)
-- biconnected-topological-manifold-with-boundary-implies-strongly-zero-dimensional: A space that is biconnected and a topological manifold with boundary is strongly zero-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Manifold true X) :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T820 _ _ inferInstance hn h2)
-- biconnected-weakly-contractible-implies-weakly-lindelof: A space that is biconnected and weakly contractible is weakly Lindelöf
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.WeaklyLindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T540 _ _ inferInstance h2 hn)
-- bing-sigma-discrete-metrization: Bing’s sigma-discrete basis criterion
noncomputable example := @TopologyByExample.metrizableSpace_iff_sigmaDiscreteBase
assert_standard_axioms TopologyByExample.metrizableSpace_iff_sigmaDiscreteBase
-- bounding-number-bounds: Bounds for the bounding number
noncomputable example := @TopologyByExample.TodorcevicStrongS.boundingNumber_bounds
assert_standard_axioms TopologyByExample.TodorcevicStrongS.boundingNumber_bounds
-- bounding-number-regular: Regularity of the bounding number
noncomputable example := @TopologyByExample.CardinalCharacteristics.isRegular_boundingNumber
assert_standard_axioms TopologyByExample.CardinalCharacteristics.isRegular_boundingNumber
-- bounding-scales: Unbounded increasing scales
noncomputable example := @TopologyByExample.CardinalCharacteristics.exists_bounding_scale
assert_standard_axioms TopologyByExample.CardinalCharacteristics.exists_bounding_scale
-- bridge-tree-homeomorphism-fixed-point-property: Fixed points of homeomorphisms of ultrafilter bridge trees
noncomputable example := @TopologyByExample.BiconnectedBridgeTree.homeomorphismFixedPointProperty
assert_standard_axioms TopologyByExample.BiconnectedBridgeTree.homeomorphismFixedPointProperty
-- brown-monotone-union: Brown's monotone union theorem
noncomputable example := @TopologyByExample.BrownMonotone.nonempty_homeomorph_of_open_exhaustion
assert_standard_axioms TopologyByExample.BrownMonotone.nonempty_homeomorph_of_open_exhaustion
-- cardinality-at-most-2-to-c-not-less-implies-cardinality-2-to-c: Equality in the cardinality bound $2^{\mathfrak c}$
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum) (h2 : ¬(Cardinal.mk X < 2 ^ Cardinal.continuum)) :
    Cardinal.mk X = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.power_eq_of_le_not_lt h1 h2
-- cardinality-c-implies-cardinality-at-most-c: Every space of cardinality $\mathfrak{c}$ has cardinality at most $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.continuum) :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.cardinalityContinuum_le h1
-- cardinality-less-than-c-implies-cardinality-at-most-c: Every space of cardinality smaller than $\mathfrak{c}$ has cardinality at most $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.cardinalityLessThanContinuum_le h1
-- cdh-countable-stabilizer: A countable point stabiliser forces countability in a separable countable dense homogeneous space
noncomputable example := @TopologyByExample.HomeoGroups.countable_of_countable_stabilizer
assert_standard_axioms TopologyByExample.HomeoGroups.countable_of_countable_stabilizer
-- cdh-finite-stabiliser-lower-bound: A lower bound on pointwise stabilisers of finite sets in separable CDH spaces
noncomputable example := @TopologyByExample.HomeoGroups.power_aleph0_le_pointwiseStabilizer
assert_standard_axioms TopologyByExample.HomeoGroups.power_aleph0_le_pointwiseStabilizer
-- cech-complete-implies-tychonoff-space: Čech-complete spaces are Tychonoff
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] :
    CompletelyRegularSpace X ∧ T2Space X :=
    TopologyByExample.tychonoff_of_cech
-- cech-complete-markov-rothberger-implies-embeds-in-w-group: A space that is Čech complete and Markov Rothberger embeds in a topological $W$-group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.EmbedsInWGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T876 _ _ inferInstance hn h2)
-- cech-complete-markov-rothberger-implies-finite-dimensional: A space that is Čech complete and Markov Rothberger is finite-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.FiniteDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T877 _ _ inferInstance hn h2)
-- cgwh-implies-k2-space: CGWH spaces are compactly generated
example (X : Type u) [TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) :
    CompactlyGeneratedSpace X :=
    TopologyByExample.compactlyGenerated_of_cgwh h1
-- cgwh-implies-weak-hausdorff: CGWH spaces are weak Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) :
    TopologyByExample.WeakHausdorffSpace X :=
    TopologyByExample.weakHausdorff_of_cgwh h1
-- cgwh-noetherian-implies-well-based: A space that is CGWH and Noetherian is well-based
example (X : Type u) [TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) [TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.RadialMore.WellBased X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T227 _ _ h1 inferInstance hn)
-- cgwh-ultraparacompact-implies-functionally-hausdorff: A space that is CGWH and ultraparacompact is functionally Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T474 _ _ h1 hn inferInstance)
-- cgwh-ultraparacompact-implies-totally-path-disconnected: A space that is CGWH and ultraparacompact is totally path disconnected
example (X : Type u) [TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T846 _ _ h1 hn inferInstance)
-- ch-compact-t2-card-at-most-c-implies-sequentially-compact: Under CH, compact Hausdorff spaces of cardinality at most continuum are sequentially compact
noncomputable example := @TopologyByExample.CompactHausdorff.ch_compact_t2_cardAtMostContinuum_sequentiallyCompact
assert_standard_axioms TopologyByExample.CompactHausdorff.ch_compact_t2_cardAtMostContinuum_sequentiallyCompact
-- ch-compact-t2-extremally-disconnected-weight-at-most-c-implies-ccc: Under CH, compact extremally disconnected spaces of weight at most continuum satisfy ccc
noncomputable example := @TopologyByExample.CompactHausdorff.ch_compact_t2_extremallyDisconnected_weightAtMostContinuum_ccc
assert_standard_axioms TopologyByExample.CompactHausdorff.ch_compact_t2_extremallyDisconnected_weightAtMostContinuum_ccc
-- ch-compact-t2-separable-completely-normal-implies-countably-tight: Under CH, separable completely normal compact Hausdorff spaces are countably tight
noncomputable example := @TopologyByExample.CompactHausdorff.ch_compact_t2_separable_completelyNormal_countablyTight
assert_standard_axioms TopologyByExample.CompactHausdorff.ch_compact_t2_separable_completelyNormal_countablyTight
-- ch-hurewicz-set-menger-square-not-hurewicz: Under CH, a Hurewicz set of reals whose square is Menger but not Hurewicz
noncomputable example := @TopologyByExample.HurewiczSquare.exists_hurewicz_set_menger_square_not_hurewicz
assert_standard_axioms TopologyByExample.HurewiczSquare.exists_hurewicz_set_menger_square_not_hurewicz
-- ch-p-set-collapse: Collapsing a nowhere dense P-set of the remainder
noncomputable example := @TopologyByExample.ClosedSetCollapse.exists_homeomorph_remainder
assert_standard_axioms TopologyByExample.ClosedSetCollapse.exists_homeomorph_remainder
-- ch-puncture-nonnormality: Every punctured remainder is nonnormal under CH
noncomputable example := @TopologyByExample.StoneCechRemainder.not_normalSpace_puncture_of_ch
assert_standard_axioms TopologyByExample.StoneCechRemainder.not_normalSpace_puncture_of_ch
-- ch-rothberger-real-non-menger-square: Under CH a Rothberger set of reals can have a non-Menger square
noncomputable example := @TopologyByExample.ForbiddenTriples.special_luzin_real_counter
assert_standard_axioms TopologyByExample.ForbiddenTriples.special_luzin_real_counter
-- closed-discrete-locally-compact-complement-implies-countably-metacompact: A locally compact second countable open part with closed discrete remainder gives countable metacompactness
noncomputable example := @TopologyByExample.countablyMetacompactSpace_of_closed_discrete_locallyCompact_compl
assert_standard_axioms TopologyByExample.countablyMetacompactSpace_of_closed_discrete_locallyCompact_compl
-- closed-extension-2-markov-menger: A closed extension is 2-Markov Menger iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .point .fin .two (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.CoverGames.Wins .point .fin .two X) :=
    TopologyByExample.SatX3.wins_closedExtension_iff
-- closed-extension-anticompact: Anticompactness and closed extensions
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AnticompactSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.AnticompactSpace X) :=
    TopologyByExample.ClosedExtension.anticompact_iff
-- closed-extension-b-space: A closed extension is $B$-space iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.BSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.BSpace X) :=
    TopologyByExample.ClosedExtension.bSpace_iff
-- closed-extension-c-space: A closed extension is $C$-space iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.CSpace X) :=
    TopologyByExample.ClosedExtension.cSpace_iff
-- closed-extension-closed-discrete-continuum: Closed extensions preserve closed discrete subsets of cardinality $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] (h1 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :
    ∃ s : Set (TopologyByExample.ClosedExtension X), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.GapTransfers.closedDiscreteContinuum_closedExtension h1
-- closed-extension-contains-beta-nat-reflects: A closed extension reflects containing a copy of βℕ
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedExtension X)) → (TopologyByExample.ContainsBetaNat X)) :=
    TopologyByExample.closedExtension_containsBetaNat_reflects
-- closed-extension-countable-dimensional: Countable dimension of the closed extension
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableDimensionalSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.CountableDimensionalSpace X) :=
    TopologyByExample.ClosedExtension.countableDimensional_iff
-- closed-extension-countably-metacompact: A closed extension is countably metacompact iff the space is countably compact
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedExtension X)) → (CountablyCompactSpace X)) ∧ ((CountablyCompactSpace X) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedExtension X))) :=
    ⟨TopologyByExample.ClosedExtension.countablyMetacompactSpace_iff.1, TopologyByExample.ClosedExtension.countablyMetacompactSpace_iff.2⟩
-- closed-extension-d-space: A closed extension is $d$-space iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.DSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.DSpace X) :=
    TopologyByExample.ClosedExtension.dSpace_iff
-- closed-extension-finite-homeo: A closed extension has a finite homeomorphism group iff the space does
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.FiniteHomeomorphismGroup X) :=
    TopologyByExample.HomeoGroups.closedExtension_finiteHomeo_iff
-- closed-extension-has-nontrivial-convergent-sequence-reflection: Injective convergent sequences and closed extensions
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedExtension X)) → (TopologyByExample.HasNontrivialConvergentSequence X)) :=
    fun _ ↦ TopologyByExample.ClosedExtension.sequence_reflect
-- closed-extension-hfpp: Every closed extension has the homeomorphism fixed-point property
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension X))) :=
    TopologyByExample.HomeoGroups.closedExtension_hfpp
-- closed-extension-limit-point-compact: A closed extension preserves limit-point compactness
example (X : Type u) [TopologicalSpace X] :
    ((∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set (TopologyByExample.ClosedExtension X), s.Infinite → ∃ x, AccPt x (𝓟 s))) :=
    TopologyByExample.closedExtension_limitPointCompact
-- closed-extension-locally-compact: A closed extension is locally compact iff the space is
example (X : Type u) [TopologicalSpace X] :
    (LocallyCompactSpace (TopologyByExample.ClosedExtension X)) ↔ (LocallyCompactSpace X) :=
    TopologyByExample.ClosedExtension.locallyCompactSpace_iff
-- closed-extension-nonconstant-path-not-arc-connected: A nonconstant path in a space obstructs arc connectedness of its closed extension
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension X)) → (TopologyByExample.TotallyPathDisconnectedSpace X)) :=
    fun h ↦ by
  by_contra hX
  exact TopologyByExample.ClosedExtension.not_arcConnectedSpace_of_not_totallyPathDisconnected hX h
-- closed-extension-nonconstant-path-not-locally-arc-connected: A nonconstant path in a space obstructs local arc connectedness of its closed extension
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedExtension X)) → (TopologyByExample.TotallyPathDisconnectedSpace X)) :=
    fun h ↦ by
  by_contra hX
  exact TopologyByExample.ClosedExtension.not_locallyArcConnectedSpace_of_not_totallyPathDisconnected hX h
-- closed-extension-not-kc-space: The closed extension of a nonempty space is not KC
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.KCSpace (TopologyByExample.ClosedExtension X)) → False) :=
    TopologyByExample.ClosedExtension.not_kcSpace
-- closed-extension-not-t2: The closed extension of a nonempty space is not Hausdorff
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((T2Space (TopologyByExample.ClosedExtension X)) → False) :=
    TopologyByExample.ClosedExtension.not_t2Space
-- closed-extension-not-totally-disconnected: The closed extension of a nonempty space is not totally disconnected
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TotallyDisconnectedSpace (TopologyByExample.ClosedExtension X)) → False) :=
    TopologyByExample.ClosedExtension.not_totallyDisconnectedSpace
-- closed-extension-point-dense: The new point of a closed extension is dense
noncomputable example := @TopologyByExample.ClosedExtension.dense_singleton_point
assert_standard_axioms TopologyByExample.ClosedExtension.dense_singleton_point
-- closed-extension-radial: A closed extension preserves radiality
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.RadialSpace X) → (TopologyByExample.RadialSpace (TopologyByExample.ClosedExtension X))) :=
    TopologyByExample.closedExtension_radialSpace
-- closed-extension-sequential-reflection: Sequentiality and closed extensions
example (X : Type u) [TopologicalSpace X] :
    ((SequentialSpace (TopologyByExample.ClosedExtension X)) → (SequentialSpace X)) :=
    fun _ ↦ TopologyByExample.ClosedExtension.sequential_reflect
-- closed-extension-strategically-rothberger: A closed extension is strategically Rothberger iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .point .one .history (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.CoverGames.Wins .point .one .history X) :=
    TopologyByExample.SatX3.wins_closedExtension_iff
-- closed-extension-torsion-homeo: A closed extension has a torsion homeomorphism group iff the space does
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.TorsionHomeomorphismGroup X) :=
    TopologyByExample.HomeoGroups.closedExtension_torsion_iff
-- closed-extension-weakly-locally-compact: A closed extension is weakly locally compact iff the space is
example (X : Type u) [TopologicalSpace X] :
    (WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension X)) ↔ (WeaklyLocallyCompactSpace X) :=
    TopologyByExample.ClosedExtension.weaklyLocallyCompactSpace_iff
-- closed-gdelta-product-second-countable: Closed G-delta sets in a product with a second countable factor
noncomputable example := @TopologyByExample.isGδ_closed_prod_of_secondCountable_right
assert_standard_axioms TopologyByExample.isGδ_closed_prod_of_secondCountable_right
-- closed-not-g-delta-not-perfectly-normal: A space with a closed set that is not a $G_\delta$ set is not perfectly normal
noncomputable example := @TopologyByExample.not_perfectlyNormalSpace_of_isClosed
assert_standard_axioms TopologyByExample.not_perfectlyNormalSpace_of_isClosed
-- closed-ordinal-embeds-continuum-cube: The closed first uncountable ordinal embeds in the continuum cube
noncomputable example := @TopologyByExample.ContinuumCubeProducts.exists_isClosedEmbedding_ordinal
assert_standard_axioms TopologyByExample.ContinuumCubeProducts.exists_isClosedEmbedding_ordinal
-- closed-retracts-ultraparacompact-implies-tychonoff-space: A space that has closed retracts and is ultraparacompact is Tychonoff
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ClosedRetracts X] [TopologyByExample.UltraparacompactSpace X] :
    CompletelyRegularSpace X ∧ T2Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T492 _ _ inferInstance hn inferInstance)
-- closed-subspace-countably-metacompact: Closed subspaces of countably metacompact spaces are countably metacompact
noncomputable example := @Topology.IsClosedEmbedding.countablyMetacompactSpace
assert_standard_axioms Topology.IsClosedEmbedding.countablyMetacompactSpace
-- closed-subspace-countably-paracompact: Closed subspaces of countably paracompact spaces are countably paracompact
noncomputable example := @Topology.IsClosedEmbedding.countablyParacompactSpace
assert_standard_axioms Topology.IsClosedEmbedding.countablyParacompactSpace
-- closure-cardinality-character: Closure cardinality from local character
noncomputable example := @TopologyByExample.CardinalFunctions.cardinal_closure_le_power
assert_standard_axioms TopologyByExample.CardinalFunctions.cardinal_closure_le_power
-- cofinite-point-coherent: Coherence of a cofinite-point extension implies coherence of the space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.CoherentSpace (TopologyByExample.CofinitePoint X)) → (TopologyByExample.CoherentSpace X)) :=
    TopologyByExample.CofinitePoint.reflectCoherentSpace
-- cofinite-point-compact-open-basis: Compact open bases and cofinite-point extensions
example (X : Type u) [TopologicalSpace X] :
    (PrespectralSpace (TopologyByExample.CofinitePoint X)) ↔ (PrespectralSpace X) :=
    TopologyByExample.CofinitePoint.prespectralSpace_iff
-- cofinite-point-countable-chain-condition: The countable chain condition of a cofinite-point extension
example (X : Type u) [TopologicalSpace X] :
    (∀ S : Set (Set (TopologyByExample.CofinitePoint X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.CofinitePoint.ccc_iff
-- cofinite-point-countable: A cofinite-point extension is countable iff the space is
example (X : Type u) [TopologicalSpace X] :
    (Countable (TopologyByExample.CofinitePoint X)) ↔ (Countable X) :=
    TopologyByExample.CofinitePoint.countable_iff
-- cofinite-point-has-countable-dispersion-set: Countable dispersion sets and cofinite-point extensions
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasCountableDispersionSet (TopologyByExample.CofinitePoint X)) ↔ (TopologyByExample.HasCountableDispersionSet X) :=
    TopologyByExample.CofinitePoint.dispersion_transfer
-- cofinite-point-hereditarily-lindelof: Hereditary Lindelöfness of a cofinite-point extension
example (X : Type u) [TopologicalSpace X] :
    (HereditarilyLindelofSpace (TopologyByExample.CofinitePoint X)) ↔ (HereditarilyLindelofSpace X) :=
    TopologyByExample.CofinitePoint.hereditarilyLindelof_iff
-- cofinite-point-kc: A cofinite-point extension is KC iff the space is discrete
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.KCSpace (TopologyByExample.CofinitePoint X)) → (DiscreteTopology X)) ∧ ((DiscreteTopology X) → (TopologyByExample.KCSpace (TopologyByExample.CofinitePoint X))) :=
    ⟨TopologyByExample.CofinitePoint.kcSpace_iff.mp, TopologyByExample.CofinitePoint.kcSpace_iff.mpr⟩
-- cofinite-point-p-space-reflection: Cofinite-point extensions reflect the P-space property
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.PSpace (TopologyByExample.CofinitePoint X)) → (TopologyByExample.PSpace X)) :=
    fun _ ↦ TopologyByExample.CofinitePoint.pSpace_reflect
-- cofinite-point-sequentially-compact: Every cofinite-point extension is sequentially compact
example (X : Type u) [TopologicalSpace X] :
    ((SeqCompactSpace (TopologyByExample.CofinitePoint X))) :=
    TopologyByExample.CofinitePoint.sequentiallyCompact
-- cofinite-point-strongly-connected: Connected cofinite-point extensions are strongly connected
example (X : Type u) [TopologicalSpace X] :
    ((PreconnectedSpace (TopologyByExample.CofinitePoint X)) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.CofinitePoint X))) :=
    fun _ ↦ TopologyByExample.CofinitePoint.stronglyConnected
-- cofinite-point-t0: A cofinite-point extension is T₀ iff the space is
example (X : Type u) [TopologicalSpace X] :
    (T0Space (TopologyByExample.CofinitePoint X)) ↔ (T0Space X) :=
    TopologyByExample.CofinitePoint.t0Space_iff
-- cofinite-refinement-bihomogeneous: Cofinite refinement preserves bihomogeneity
example (X : Type u) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X] :
    TopologyByExample.BihomogeneousSpace (TopologyByExample.CofiniteRefinement X) :=
    TopologyByExample.CofiniteRefinement.bihomogeneousSpace
-- cofinite-refinement-cardinality-at-most-c: Cofinite refinement and spaces with cardinality at most $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk (TopologyByExample.CofiniteRefinement X) ≤ Cardinal.continuum) ↔ (Cardinal.mk X ≤ Cardinal.continuum) :=
    TopologyByExample.CofiniteRefinement.cardinalityLeC_iff
-- cofinite-refinement-compact: The cofinite refinement preserves exactly the compact sets
example (X : Type u) [TopologicalSpace X] :
    (CompactSpace (TopologyByExample.CofiniteRefinement X)) ↔ (CompactSpace X) :=
    TopologyByExample.CofiniteRefinement.compactSpace_iff
-- cofinite-refinement-connected: Connectedness of the cofinite refinement implies connectedness of the space
example (X : Type u) [TopologicalSpace X] :
    ((PreconnectedSpace (TopologyByExample.CofiniteRefinement X)) → (PreconnectedSpace X)) :=
    TopologyByExample.CofiniteRefinement.reflectConnected
-- cofinite-refinement-countable-chain-condition: The countable chain condition of the cofinite refinement implies the countable chain condition of the space
example (X : Type u) [TopologicalSpace X] :
    ((∀ S : Set (Set (TopologyByExample.CofiniteRefinement X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) :=
    TopologyByExample.CofiniteRefinement.reflectCcc
-- cofinite-refinement-countable: Countability and cofinite refinement
example (X : Type u) [TopologicalSpace X] :
    (Countable (TopologyByExample.CofiniteRefinement X)) ↔ (Countable X) :=
    TopologyByExample.CofiniteRefinement.countable_iff
-- cofinite-refinement-hereditarily-lindelof: Hereditary Lindelöfness and cofinite refinement
example (X : Type u) [TopologicalSpace X] :
    (HereditarilyLindelofSpace (TopologyByExample.CofiniteRefinement X)) ↔ (HereditarilyLindelofSpace X) :=
    TopologyByExample.CofiniteRefinement.hereditarilyLindelofSpace_iff
-- cofinite-refinement-hyperconnected: Hyperconnectedness of the cofinite refinement implies hyperconnectedness of the space
example (X : Type u) [TopologicalSpace X] :
    ((PreirreducibleSpace (TopologyByExample.CofiniteRefinement X)) → (PreirreducibleSpace X)) :=
    TopologyByExample.CofiniteRefinement.reflectHyperconnected
-- cofinite-refinement-locally-compact: Local compactness and cofinite refinement
example (X : Type u) [TopologicalSpace X] :
    (LocallyCompactSpace (TopologyByExample.CofiniteRefinement X)) ↔ (LocallyCompactSpace X) :=
    TopologyByExample.CofiniteRefinement.locallyCompactSpace_iff
-- cofinite-refinement-omega-bounded: Cofinite refinement preserves ω-boundedness
example (X : Type u) [TopologicalSpace X] :
    ((∀ s : Set X, s.Countable → IsCompact (closure s)) → (∀ s : Set (TopologyByExample.CofiniteRefinement X), s.Countable → IsCompact (closure s))) :=
    TopologyByExample.CofiniteRefinement.omegaBounded
-- cofinite-refinement-rigid: Rigidity of the cofinite refinement implies rigidity of the space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.RigidSpace (TopologyByExample.CofiniteRefinement X)) → (TopologyByExample.RigidSpace X)) :=
    TopologyByExample.CofiniteRefinement.reflectRigidSpace
-- cofinite-refinement-sequential: Sequentiality and cofinite refinement
example (X : Type u) [TopologicalSpace X] :
    (SequentialSpace (TopologyByExample.CofiniteRefinement X)) ↔ (SequentialSpace X) :=
    TopologyByExample.CofiniteRefinement.sequentialSpace_iff
-- cofinite-refinement-sequentially-discrete: Cofinite refinement preserves sequential discreteness
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.SequentiallyDiscreteSpace X) → (TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CofiniteRefinement X))) :=
    TopologyByExample.CofiniteRefinement.sequentiallyDiscrete
-- collectionwise-normal-discrete-open-expansions: Discrete open expansions in collectionwise-normal spaces
noncomputable example := @TopologyByExample.CollectionwiseNormalSpace.discrete_open_expansion
assert_standard_axioms TopologyByExample.CollectionwiseNormalSpace.discrete_open_expansion
-- collectionwise-normal-not-fully-t4: Collectionwise normality does not imply full T₄
noncomputable example := @TopologyByExample.RudinDowker.collectionwiseNormal_not_fullyT4
assert_standard_axioms TopologyByExample.RudinDowker.collectionwiseNormal_not_fullyT4
-- collectionwise-normal-t1-developable-implies-metrizable: Collectionwise normal T₁ spaces with a development are metrizable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CollectionwiseNormalSpace X] [T1Space X] [TopologyByExample.Develop.Developable X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.metrizable_of_collectionwise_developable
-- compact-connected-scattered-implies-strongly-connected: Compact connected scattered spaces are strongly connected
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_compactSpace_of_scatteredSpace
-- compact-connected-separable-lots-nontrivial-characterisation: Nontrivial compact connected separable linearly orderable spaces
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [TopologicalSpace.SeparableSpace X] (h4 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (h5 : ¬(Subsingleton X)) :
    Nonempty (X ≃ₜ unitInterval) :=
    TopologyByExample.Characterisations.compact_connected_separable_lots_nontrivial (X := X) h4 h5
assert_standard_axioms TopologyByExample.Characterisations.compact_connected_separable_lots_nontrivial
-- compact-countable-implies-sequentially-compact: Countable compact spaces are sequentially compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [Countable X] :
    SeqCompactSpace X :=
    TopologyByExample.seqCompactSpace_of_compactSpace_of_countable
-- compact-homogeneous-implies-no-cut-point: Compact homogeneous spaces have no cut points
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.HomogeneousSpace X] :
    ¬(TopologyByExample.HasCutPoint X) :=
    TopologyByExample.ForbiddenTriples.noCutPoint_of_compact_homogeneous
-- compact-implies-sigma-compact: Compact spaces are σ-compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    SigmaCompactSpace X :=
    inferInstance
-- compact-implies-weakly-locally-compact: Compact spaces are weakly locally compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
-- compact-linearly-orderable-first-countable-implies-hereditarily-paracompact: First-countable compact linearly orderable spaces are hereditarily paracompact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [FirstCountableTopology X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.compact_linearlyOrderable_firstCountable_hereditarilyParacompact h2
-- compact-metrizable-uniquely-homogeneous-implies-discrete: Compact metrizable uniquely homogeneous spaces are discrete
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologicalSpace.MetrizableSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] :
    DiscreteTopology X :=
    TopologyByExample.HomeoGroups.compact_metrizable_uniquelyHomogeneous_discrete
-- compact-open-basis-cosmic-implies-locally-orderable: A space that has a basis of compact open sets and is cosmic is locally orderable
example (X : Type u) [TopologicalSpace X] [PrespectralSpace X] (h2 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) :
    TopologyByExample.LocallyOrderableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T300 _ _ inferInstance h2 hn)
-- compact-open-basis-cosmic-implies-semimetrizable: A space that has a basis of compact open sets and is cosmic is semimetrizable
example (X : Type u) [TopologicalSpace X] [PrespectralSpace X] (h2 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) :
    TopologyByExample.Develop.Semi X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T165 _ _ inferInstance h2 hn)
-- compact-open-basis-cosmic-implies-ultranormal: A space that has a basis of compact open sets and is cosmic is ultranormal
example (X : Type u) [TopologicalSpace X] [PrespectralSpace X] (h2 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T766 _ _ inferInstance h2 hn)
-- compact-open-basis-regular-implies-zero-dimensional: Every regular space with a basis of compact open sets is zero-dimensional
example (X : Type u) [TopologicalSpace X] [PrespectralSpace X] [RegularSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.SampleTrivialResolutions.zeroDimensional_of_prespectral_regular
-- compact-perfectly-normal-image: Hausdorff continuous images of compact perfectly normal spaces
noncomputable example := @TopologyByExample.SuslinCantorCone.perfectlyNormalSpace_image
assert_standard_axioms TopologyByExample.SuslinCantorCone.perfectlyNormalSpace_image
-- compact-preimage-point-neighbourhoods: Neighbourhoods of the only preimage of a point under a map from a compact space
noncomputable example := @TopologyByExample.nhds_eq_comap_of_preimage_singleton
assert_standard_axioms TopologyByExample.nhds_eq_comap_of_preimage_singleton
-- compact-t0-nonempty-implies-has-closed-point: Every nonempty compact T₀ space has a closed point
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T0Space X] [Nonempty X] :
    TopologyByExample.HasClosedPoint X :=
    TopologyByExample.hasClosedPoint_of_compactSpace_t0Space
-- compact-t2-cardinality-at-most-c-implies-weight-at-most-c: Compact Hausdorff spaces of cardinality at most $\mathfrak{c}$ have weight at most $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] (h3 : Cardinal.mk X ≤ Cardinal.continuum) :
    TopologyByExample.WeightAtMostContinuum X :=
    TopologyByExample.CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight h3
-- compact-t2-ccc-not-contains-beta-nat-implies-weight-at-most-c: Compact Hausdorff ccc spaces without a copy of beta-N have weight at most continuum
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] (h3 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (h4 : ¬(TopologyByExample.ContainsBetaNat X)) :
    TopologyByExample.WeightAtMostContinuum X :=
    TopologyByExample.CompactHausdorff.compact_t2_ccc_not_containsBetaNat_weightAtMostContinuum h3 h4
-- compact-t2-countable-finite-cb-rank-implies-finitely-many-orbits: Countable compact Hausdorff spaces of finite Cantor-Bendixson rank have finitely many orbits
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [Countable X] [TopologyByExample.FiniteCantorBendixsonRankSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    TopologyByExample.CountableCompactHausdorff.finitelyManyOrbits_of_compact_t2_countable_finiteCBRank
-- compact-t2-countable-implies-ordinal-space: Countable compact Hausdorff spaces are ordinal spaces
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [Countable X] :
    TopologyByExample.OrdinalTopologySpace X :=
    TopologyByExample.CountableCompactHausdorff.ordinalTopologySpace_of_compact_t2_countable
-- compact-t2-countable-implies-scattered: Countable compact Hausdorff spaces are scattered
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [Countable X] :
    TopologyByExample.ScatteredSpace X :=
    TopologyByExample.CompactHausdorff.compact_t2_countable_scattered
-- compact-t2-implies-normal: Compact Hausdorff spaces are normal
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
    inferInstance
-- compact-t2-scattered-first-countable-implies-countable: First countable scattered compact Hausdorff spaces are countable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.ScatteredSpace X] [FirstCountableTopology X] :
    Countable X :=
    TopologyByExample.CompactHausdorff.compact_t2_scattered_firstCountable_countable
-- compact-ultraconnected-implies-sequentially-compact: Compact ultraconnected spaces are sequentially compact
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.UltraconnectedSpace X] :
    SeqCompactSpace X :=
    TopologyByExample.seqCompactSpace_of_compactSpace_of_ultraconnectedSpace
-- complete-linearly-orderable-countable-sets-closed-implies-compact-open-basis: A space that is completely linearly orderable and has all countable subsets closed has a basis of compact open sets
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder) [TopologyByExample.CountableSetsClosed X] :
    PrespectralSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T873 _ _ hn h1 inferInstance)
-- complete-linearly-orderable-implies-h-space: Completely linearly orderable spaces admit H-space structures
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.AdmitsHSpaceStructure X :=
    TopologyByExample.completeLinearlyOrderable_admitsHSpace h1
-- complete-linearly-orderable-implies-linearly-orderable: Completely linearly orderable spaces are linearly orderable
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, @OrderTopology X _ o.toPreorder) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.exists_linearOrder_of_exists_completeLinearOrder h1
-- completely-metrizable-density-at-most-c-implies-weight-at-most-c: A space that is completely metrizable and has density at most continuum has weight at most $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] (h2 : TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) :
    TopologyByExample.WeightAtMostContinuum X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T104 _ _ inferInstance h2 hn)
-- completely-metrizable-implies-cech-complete: Completely metrizable spaces are Čech complete
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    TopologyByExample.CechCompleteSpace X :=
    TopologyByExample.CechCompleteSpace.of_completelyMetrizable
-- completely-normal-connected-scattered-implies-strongly-connected: Completely normal connected scattered spaces are strongly connected
example (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] [PreconnectedSpace X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_completelyNormalSpace_preconnectedSpace_scatteredSpace
-- completely-normal-hausdorff-implies-completely-normal: Every space that is completely normal Hausdorff is completely normal
example (X : Type u) [TopologicalSpace X] (h1 : CompletelyNormalSpace X ∧ T2Space X) :
    CompletelyNormalSpace X :=
    TopologyByExample.PropertyCombinations.CompletelyNormalHausdorff.toCompletelyNormal h1
-- completely-normal-hausdorff-implies-t2: Every space that is completely normal Hausdorff is Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : CompletelyNormalSpace X ∧ T2Space X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.CompletelyNormalHausdorff.toT2 h1
-- completely-normal-implies-coherent: Completely normal spaces are coherent
example (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] :
    TopologyByExample.CoherentSpace X :=
    TopologyByExample.CompletelyNormalSpace.coherentSpace
-- completely-regular-strongly-zero-dimensional-implies-zero-dimensional: Completely regular strongly zero-dimensional spaces are zero-dimensional
example (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [TopologyByExample.StronglyZeroDimensionalSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensional_of_completelyRegular_strong
-- conditionally-complete-order-compact-intervals: Closed intervals of a conditionally complete linear order are compact
noncomputable example := @ConditionallyCompleteLinearOrder.toCompactIccSpace
assert_standard_axioms ConditionallyCompleteLinearOrder.toCompactIccSpace
-- conditions-imply-stonean: A space that is compact, Hausdorff, and extremally disconnected is Stonean
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [ExtremallyDisconnected X] :
    CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X :=
    TopologyByExample.PropertyCombinations.Stonean.intro
-- connected-go-space-nontrivial-implies-has-cut-point: Nontrivial connected GO-spaces have a cut point
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] (h2 : ¬(Subsingleton X)) [TopologyByExample.GeneralizedOrderedSpace X] :
    TopologyByExample.HasCutPoint X :=
    TopologyByExample.SatV1.hasCutPoint_of_generalizedOrdered h2
-- connected-less-than-continuum-implies-strongly-connected: Connected spaces smaller than continuum are strongly connected
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_preconnectedSpace_of_cardinalityLessThanContinuum h2
-- connected-linearly-orderable-implies-locally-compact: Connected linearly orderable spaces are locally compact
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    LocallyCompactSpace X :=
    by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.locallyCompactSpace_of_preconnectedSpace_orderTopology
-- connected-locally-arc-connected-hausdorff-implies-arc-connected: Connected locally arc connected Hausdorff spaces are arc connected
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologyByExample.LocallyArcConnectedSpace X] [T2Space X] :
    TopologyByExample.ArcConnectedSpace X :=
    TopologyByExample.arcConnectedSpace_of_preconnected_locallyArcConnected
-- connected-locally-euclidean-half-space-implies-path-connected: A space that is connected and locally a Euclidean half-space is path connected
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] (h2 : TopologyByExample.LocalModels.Variable true X) :
    TopologyByExample.PathPreconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T183 _ _ inferInstance h2 hn)
-- connected-nonempty-linearly-orderable-separable-implies-contractible: Every nonempty connected separable linearly orderable space is contractible
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [TopologicalSpace.SeparableSpace X] [Nonempty X] :
    ContractibleSpace X :=
    TopologyByExample.PolishSpaces.connected_nonempty_linearlyOrderable_separable_contractible h2
-- connected-rothberger-implies-strongly-connected: Connected Rothberger spaces are strongly connected
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .one .sequence X) :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.CoverGames.strongly_connected h2
-- connected-separable-lots-characterisation: Connected separable linearly orderable spaces
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologicalSpace.SeparableSpace X] (h3 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    Nonempty (X ≃ₜ Empty) ∨ Nonempty (X ≃ₜ Unit) ∨ Nonempty (X ≃ₜ unitInterval) ∨ Nonempty (X ≃ₜ (Set.Ico (0 : ℝ) 1)) ∨ Nonempty (X ≃ₜ ℝ) :=
    TopologyByExample.Characterisations.connected_separable_lots (X := X) h3
assert_standard_axioms TopologyByExample.Characterisations.connected_separable_lots
-- connected-t2-punctiform-not-nlc-implies-subsingleton: Connected Hausdorff punctiform spaces that are not nowhere locally compact have at most one point
example (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [T2Space X] [TopologyByExample.PunctiformSpace X] (h4 : ¬(TopologyByExample.NowhereLocallyCompactSpace X)) :
    Subsingleton X :=
    TopologyByExample.PolishSpaces.connected_t2_punctiform_not_nowhereLocallyCompact_subsingleton h4
-- contains-beta-nat-implies-not-cardinality-at-most-c: Spaces containing a copy of $\beta\mathbb{N}$ do not have cardinality at most $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(Cardinal.mk X ≤ Cardinal.continuum) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_cardinalityAtMostContinuum
-- contains-beta-nat-implies-not-countable-tightness: Spaces containing a copy of $\beta\mathbb{N}$ do not have countable tightness
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.CountablyTightSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_countablyTight
-- continuous-image-countable-chain-condition: Continuous images of spaces with the countable chain condition satisfy it
noncomputable example := @TopologyByExample.ccc_of_continuous_surjective
assert_standard_axioms TopologyByExample.ccc_of_continuous_surjective
-- continuous-map-normal-criterion: A space mapping continuously into a normal space so that disjoint closed sets have images with disjoint closures is normal
noncomputable example := @Continuous.normalSpace_of_disjoint_closure_image
assert_standard_axioms Continuous.normalSpace_of_disjoint_closure_image
-- continuum-power-aleph-one-implies-not-ch: If $2^{\aleph_1}=\mathfrak c$, then CH fails.
noncomputable example := @TopologyByExample.CardinalArithmeticCases.power_aleph_one_implies_not_ch
assert_standard_axioms TopologyByExample.CardinalArithmeticCases.power_aleph_one_implies_not_ch
-- continuum-space-locally-pseudometrizable-implies-not-cardinality-2-to-c: A space that is a continuum and locally pseudometrizable does not have cardinality equal to $2^{\mathfrak c}$
example (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) [TopologyByExample.LocallyPseudoMetrizableSpace X] :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T615 _ _ hn h1 inferInstance)
-- contractible-implies-aspherical: Contractible spaces are aspherical
example (X : Type u) [TopologicalSpace X] [ContractibleSpace X] :
    TopologyByExample.AsphericalSpace X :=
    TopologyByExample.CWComplexes.contractible_aspherical
-- contractible-linearly-orderable-implies-completely-metrizable: Contractible linearly orderable spaces are completely metrizable
example (X : Type u) [TopologicalSpace X] [ContractibleSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.isCompletelyMetrizableSpace_of_contractibleSpace_orderTopology
-- core-compact-lindelof-implies-sigma-relatively-compact: Lindelöf core-compact spaces are σ-relatively compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CoreCompactSpace X] [LindelofSpace X] :
    TopologyByExample.CoverGames.SigmaRelative X :=
    TopologyByExample.SatE.coreCompact_lindelof_sigmaRelative
-- corson-compact-connected-linearly-orderable-implies-separable: Connected linearly orderable Corson compact spaces are separable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] [PreconnectedSpace X] (h3 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.corsonCompact_preconnected_linearlyOrderable_separable h3
-- corson-compact-linearly-orderable-implies-metrizable: Linearly orderable Corson compacta are metrizable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.CompactHausdorff.corsonCompact_linearlyOrderable_metrizable h2
-- corson-compact-markov-rothberger-implies-finite-dimensional: A space that is Corson compact and Markov Rothberger is finite-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.FiniteDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T752 _ _ inferInstance hn h2)
-- corson-compact-markov-rothberger-implies-well-based: A space that is Corson compact and Markov Rothberger is well-based
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.RadialMore.WellBased X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T751 _ _ inferInstance h2 hn)
-- corson-compact-scattered-implies-eberlein-compact: Scattered Corson compacta are Eberlein compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.EberleinCompactSpace X :=
    TopologyByExample.CompactHausdorff.corsonCompact_scattered_eberleinCompact
-- corson-compact-separable-implies-metrizable: Separable Corson compact spaces are metrizable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] [TopologicalSpace.SeparableSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.CompactHausdorff.corsonCompact_separable_metrizable
-- corson-compact-weakly-contractible-implies-continuum-space: A space that is Corson compact and weakly contractible is a continuum
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T472 _ _ hn inferInstance h2)
-- cosmic-implies-countable-network: Cosmic spaces have a countable network
example (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) :
    TopologyByExample.CountableNetwork X :=
    TopologyByExample.Networks.Cosmic.network h1
-- countable-c-space-d-space-implies-b-space: Countable continuous domains are algebraic
example (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.CSpace X] [TopologyByExample.DSpace X] :
    TopologyByExample.BSpace X :=
    TopologyByExample.bSpace_of_countable_of_cSpace_of_dSpace
-- countable-chain-condition-sigma-locally-finite-base-implies-second-countable: A σ-locally finite base in a space with the countable chain condition is countable
example (X : Type u) [TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [TopologyByExample.SigmaLocallyFiniteBase X] :
    SecondCountableTopology X :=
    TopologyByExample.secondCountableTopology_of_sigmaLocallyFiniteBase_of_ccc h1
-- countable-coherent-core-compact-d-space-implies-compact-open-basis: Countable coherent core-compact d-spaces have a basis of compact open sets
example (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.CoherentSpace X] [TopologyByExample.CoreCompactSpace X] [TopologyByExample.DSpace X] :
    PrespectralSpace X :=
    TopologyByExample.CountableCoherentCore.prespectralSpace_of_dSpace
-- countable-complement-open-sets-obstruct-biconnectedness: Countable complements of open sets obstruct biconnectedness on an uncountable space
noncomputable example := @TopologyByExample.not_biconnected_of_countable_complements
assert_standard_axioms TopologyByExample.not_biconnected_of_countable_complements
-- countable-endomorphisms-implies-countable-homeomorphism-group: Countably many continuous self-maps give a countable homeomorphism group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] :
    TopologyByExample.CountableHomeomorphismGroup X :=
    TopologyByExample.countableHomeos_of_countableEndomorphisms
-- countable-endomorphisms-implies-countable: A space with countably many continuous self-maps is countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] :
    Countable X :=
    TopologyByExample.countable_of_countableEndomorphisms
-- countable-endomorphisms-locally-euclidean-half-space-implies-finite: A space that has countably many continuous self-maps and is locally a Euclidean half-space is finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] (h2 : TopologyByExample.LocalModels.Variable true X) :
    Finite X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T552 _ _ inferInstance hn h2)
-- countable-endomorphisms-normal-hausdorff-implies-ultranormal: A space that has countably many continuous self-maps and is normal Hausdorff is ultranormal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] (h2 : NormalSpace X ∧ T2Space X) :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T482 _ _ inferInstance h2 hn)
-- countable-endomorphisms-not-t0-implies-compact: A space that has countably many continuous self-maps and is not T₀ is compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] (h2 : ¬(T0Space X)) :
    CompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T713 _ _ hn inferInstance h2)
-- countable-endomorphisms-topological-manifold-implies-embeddable-in-real-line: A space that has countably many continuous self-maps and is a topological manifold is embeddable in the real line
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] (h2 : TopologyByExample.LocalModels.Manifold false X) :
    TopologyByExample.EmbeddableInRealLine X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T779 _ _ inferInstance hn h2)
-- countable-homeo-finitely-many-orbits-implies-countable: Spaces with countable homeomorphism group and finitely many orbits are countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableHomeomorphismGroup X] [TopologyByExample.FinitelyManyOrbitsSpace X] :
    Countable X :=
    TopologyByExample.HomeoGroups.countableHomeo_finitelyManyOrbits_countable
-- countable-homeomorphism-group-homogeneous-hfpp-implies-connected: Homogeneous spaces with countable homeomorphism group and the homeomorphism fixed-point property are connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.CountableHomeomorphismGroup X] [TopologyByExample.HomeomorphismFixedPointProperty X] :
    PreconnectedSpace X :=
    TopologyByExample.HomeoGroups.connected_of_countableHomeo_homogeneous_hfpp
-- countable-implies-countable-dispersion-set: Countable spaces have countable dispersion sets
example (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.HasCountableDispersionSet X :=
    inferInstance
-- countable-implies-lindelof: Countable spaces are Lindelöf
example (X : Type u) [TopologicalSpace X] [Countable X] :
    LindelofSpace X :=
    inferInstance
-- countable-implies-separable: Countable spaces are separable
example (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologicalSpace.SeparableSpace X :=
    inferInstance
-- countable-implies-sigma-compact: Countable spaces are σ-compact
example (X : Type u) [TopologicalSpace X] [Countable X] :
    SigmaCompactSpace X :=
    TopologyByExample.sigmaCompactSpace_of_countable
-- countable-infinite-implies-countably-infinite: Infinite countable spaces are countably infinite
example (X : Type u) [TopologicalSpace X] [Countable X] (h2 : ¬(Finite X)) :
    Cardinal.mk X = Cardinal.aleph0 :=
    TopologyByExample.cardinalityAleph0_of_countable_not_finite h2
-- countable-initial-segments-first-countable: Linear orders with successors and countable initial segments are first countable
noncomputable example := @TopologyByExample.firstCountableTopology_of_countable_Iio
assert_standard_axioms TopologyByExample.firstCountableTopology_of_countable_Iio
-- countable-k-network-k-omega-3-space-implies-gdelta-diagonal: A space that has a countable $k$-network and is a $k_{\omega,3}$-space has a $G_\delta$-diagonal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableKNetwork X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    IsGδ (Set.diagonal X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T137 _ _ inferInstance hn h2)
-- countable-k-network-k-omega-3-space-implies-separable-compression: A space that has a countable $k$-network and is a $k_{\omega,3}$-space has a separable metrizable compression
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableKNetwork X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.SeparableCompression X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T789 _ _ inferInstance h2 hn)
-- countable-linear-cover-continuumwise-dense: Countable linear covers give continuumwise-dense sets
noncomputable example := @TopologyByExample.CountableLinearCover.exists_countable_meets_subcontinua
assert_standard_axioms TopologyByExample.CountableLinearCover.exists_countable_meets_subcontinua
-- countable-network-linearly-orderable-implies-gdelta-diagonal: A space that has a countable network and is linearly orderable has a $G_\delta$-diagonal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableNetwork X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    IsGδ (Set.diagonal X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T495 _ _ inferInstance hn h2)
-- countable-power-b-space: A countable power is a $B$-space iff its factor is a compact ultraconnected $B$-space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.BSpace (ℕ → X)) → (TopologyByExample.BSpace X)) ∧ ((TopologyByExample.BSpace (ℕ → X)) → (CompactSpace X)) ∧ ((TopologyByExample.BSpace (ℕ → X)) → (TopologyByExample.UltraconnectedSpace X)) ∧ ((TopologyByExample.BSpace X) → (CompactSpace X) → (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.BSpace (ℕ → X))) :=
    ⟨fun h ↦ (TopologyByExample.bSpace_countablePower_iff.mp h).1, fun h ↦ (TopologyByExample.bSpace_countablePower_iff.mp h).2.1, fun h ↦ (TopologyByExample.bSpace_countablePower_iff.mp h).2.2, fun h k l ↦ TopologyByExample.bSpace_countablePower_iff.mpr ⟨h, k, l⟩⟩
-- countable-power-cardinality-c: Countable powers preserve continuum cardinality
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.continuum) :
    Cardinal.mk (ℕ → X) = Cardinal.continuum :=
    TopologyByExample.PowerCardinalities.power h1
-- countable-power-countable-chain-condition: If a countable power satisfies the countable chain condition, so does the space
example (X : Type u) [TopologicalSpace X] :
    ((∀ S : Set (Set (ℕ → X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) :=
    TopologyByExample.ccc_of_ccc_pi_nat
-- countable-power-countably-metacompact: If a countable power is countably metacompact, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.CountablyMetacompactSpace (ℕ → X)) → (TopologyByExample.CountablyMetacompactSpace X)) :=
    fun h ↦ @TopologyByExample.CorePowerTransfers.countablyMetacompactSpace_of_pi_nat X _ h
-- countable-power-countably-paracompact: If a countable power is countably paracompact, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.CountablyParacompactSpace (ℕ → X)) → (TopologyByExample.CountablyParacompactSpace X)) :=
    fun h ↦ @TopologyByExample.CorePowerTransfers.countablyParacompactSpace_of_pi_nat X _ h
-- countable-power-dim-reflects: Countable powers reflect covering dimension bounds
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.DimAtMostOneSpace (ℕ → X)) → (TopologyByExample.DimAtMostOneSpace X)) ∧ ((TopologyByExample.FiniteDimensionalSpace (ℕ → X)) → (TopologyByExample.FiniteDimensionalSpace X)) :=
    ⟨fun h ↦ by let := h; exact TopologyByExample.PolishSpaces.piNat_dimAtMostOne_of_piNat, fun h ↦ by let := h; exact TopologyByExample.PolishSpaces.piNat_finiteDimensional_of_piNat⟩
-- countable-power-discrete: A countable power is discrete iff the space has at most one point
example (X : Type u) [TopologicalSpace X] :
    ((DiscreteTopology (ℕ → X)) → (Subsingleton X)) ∧ ((Subsingleton X) → (DiscreteTopology (ℕ → X))) :=
    ⟨TopologyByExample.discreteTopology_pi_nat_iff.1, TopologyByExample.discreteTopology_pi_nat_iff.2⟩
-- countable-power-fg-trivial: Finite generation of fundamental groups of a countable power forces triviality
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.FinitelyGeneratedFundamentalGroupSpace (ℕ → X)) → (TopologyByExample.FiniteFundamentalGroupSpace X)) ∧ ((TopologyByExample.FinitelyGeneratedFundamentalGroupSpace (ℕ → X)) → (TopologyByExample.AbelianFundamentalGroupSpace X)) ∧ ((TopologyByExample.FinitelyGeneratedFundamentalGroupSpace (ℕ → X)) → (TopologyByExample.TorsionFreeFundamentalGroupSpace X)) ∧ ((TopologyByExample.FinitelyGeneratedFundamentalGroupSpace (ℕ → X)) → (TopologyByExample.FiniteFundamentalGroupSpace (ℕ → X))) :=
    ⟨fun h ↦ (TopologyByExample.CWComplexes.piNat_fg_trivial h).1, fun h ↦ (TopologyByExample.CWComplexes.piNat_fg_trivial h).2.1, fun h ↦ (TopologyByExample.CWComplexes.piNat_fg_trivial h).2.2.1, fun h ↦ (TopologyByExample.CWComplexes.piNat_fg_trivial h).2.2.2⟩
-- countable-power-frechet-urysohn: If a countable power is Fréchet–Urysohn, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((FrechetUrysohnSpace (ℕ → X)) → (FrechetUrysohnSpace X)) :=
    fun h ↦ @TopologyByExample.CorePowerTransfers.frechetUrysohnSpace_of_pi_nat X _ h
-- countable-power-group: Countable power of a space admitting a group structure admits a group structure
example (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → X) :=
    TopologyByExample.PolishSpaces.piNat_admitsTopologicalGroupStructure
-- countable-power-h-space: A countable power admits an H-space structure iff the space does
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AdmitsHSpaceStructure (ℕ → X)) ↔ (TopologyByExample.AdmitsHSpaceStructure X) :=
    TopologyByExample.countablePower_admitsHSpaceStructure_iff
-- countable-power-hereditarily-paracompact-reflection: Hereditary paracompactness reflected by countable powers
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HereditarilyParacompactSpace (ℕ → X)) → (TopologyByExample.HereditarilyParacompactSpace X)) :=
    fun _ ↦ TopologyByExample.Factors.Power.hereditaryParacompact
-- countable-power-locally-compact: A countable power is locally compact iff the space is compact and locally compact
example (X : Type u) [TopologicalSpace X] :
    ((LocallyCompactSpace (ℕ → X)) → (LocallyCompactSpace X)) ∧ ((LocallyCompactSpace (ℕ → X)) → (CompactSpace X)) ∧ ((LocallyCompactSpace X) → (CompactSpace X) → (LocallyCompactSpace (ℕ → X))) :=
    ⟨fun h ↦ (TopologyByExample.locallyCompactSpace_pi_nat_iff.1 h).1, fun h ↦ (TopologyByExample.locallyCompactSpace_pi_nat_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.locallyCompactSpace_pi_nat_iff.2 ⟨h₁, h₂⟩⟩
-- countable-power-locally-connected: A countable power is locally connected iff the space is locally connected and connected
example (X : Type u) [TopologicalSpace X] :
    ((LocallyConnectedSpace (ℕ → X)) → (LocallyConnectedSpace X)) ∧ ((LocallyConnectedSpace (ℕ → X)) → (PreconnectedSpace X)) ∧ ((LocallyConnectedSpace X) → (PreconnectedSpace X) → (LocallyConnectedSpace (ℕ → X))) :=
    ⟨fun h ↦ (TopologyByExample.locallyConnectedSpace_pi_nat_iff.1 h).1, fun h ↦ (TopologyByExample.locallyConnectedSpace_pi_nat_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.locallyConnectedSpace_pi_nat_iff.2 ⟨h₁, h₂⟩⟩
-- countable-power-not-almost-discrete: Countable powers of nontrivial spaces are not almost discrete
example (X : Type u) [TopologicalSpace X] [Nontrivial X] :
    ((TopologyByExample.AlmostDiscreteSpace (ℕ → X)) → False) :=
    TopologyByExample.GapTransfers.not_almostDiscreteSpace_power
-- countable-power-omega-bounded: A countable power of an ω-bounded space is ω-bounded
example (X : Type u) [TopologicalSpace X] (h1 : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    ∀ s : Set (ℕ → X), s.Countable → IsCompact (closure s) :=
    TopologyByExample.omegaBounded_pi_nat h1
-- countable-power-punctiform: Countable power of a punctiform space is punctiform
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] :
    TopologyByExample.PunctiformSpace (ℕ → X) :=
    TopologyByExample.PolishSpaces.piNat_punctiform
-- countable-power-sober: A countable power is sober iff its base is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SoberSpace (ℕ → X)) ↔ (TopologyByExample.SoberSpace X) :=
    TopologyByExample.soberSpace_countablePower_iff
-- countable-power-submetrizable: Submetrizability and countable powers
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SubmetrizableSpace (ℕ → X)) ↔ (TopologyByExample.SubmetrizableSpace X) :=
    TopologyByExample.Factors.Power.submetrizable_iff
-- countable-power-torsion-free-fundamental-group: A countable power has torsion-free fundamental group iff the factor does
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.TorsionFreeFundamentalGroupSpace (ℕ → X)) ↔ (TopologyByExample.TorsionFreeFundamentalGroupSpace X) :=
    TopologyByExample.CWComplexes.piNat_torsionFreeFundamentalGroup_iff
-- countable-power-trivial-first-homology-reflects: Countable powers reflect trivial first homology
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.TrivialFirstHomologySpace (ℕ → X)) → (TopologyByExample.TrivialFirstHomologySpace X)) :=
    TopologyByExample.CWComplexes.piNat_trivialFirstHomology_reflect
-- countable-power-weight-at-most-c-reflects: Countable powers reflect weight at most $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.WeightAtMostContinuum (ℕ → X)) → (TopologyByExample.WeightAtMostContinuum X)) :=
    fun h ↦ (let _ := h; TopologyByExample.GapTransfers.weightAtMostContinuum_of_power)
-- countable-power-zero-dimensional: A countable power is zero-dimensional iff the space is
example (X : Type u) [TopologicalSpace X] :
    (ZeroDimensionalSpace (ℕ → X)) ↔ (ZeroDimensionalSpace X) :=
    TopologyByExample.zeroDimensionalSpace_pi_nat_iff
-- countable-scott-finite-approximation: Finite approximation inside a countable Scott-open set
noncomputable example := @TopologyByExample.CountableScott.finite_approximation
assert_standard_axioms TopologyByExample.CountableScott.finite_approximation
-- countable-scott-implies-sequential: Countable Scott spaces are sequential
example (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.ScottTopologySpace X] :
    SequentialSpace X :=
    TopologyByExample.ScottCompleteLattice.sequential_of_countable_scott
-- countable-sets-closed-finitely-generated-homology-implies-strategically-menger: A space that has all countable subsets closed and has finitely generated total homology is strategically Menger
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [TopologyByExample.FinitelyGeneratedHomologySpace X] :
    TopologyByExample.CoverGames.Wins .point .fin .history X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T611 _ _ inferInstance inferInstance hn)
-- countable-sets-closed-frechet-urysohn-implies-lc-one: A space that has all countable subsets closed and is Fréchet–Urysohn is $LC^1$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [FrechetUrysohnSpace X] :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T059 _ _ inferInstance inferInstance hn)
-- countable-sets-closed-frechet-urysohn-implies-scattered: A space that has all countable subsets closed and is Fréchet–Urysohn is scattered
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [FrechetUrysohnSpace X] :
    TopologyByExample.ScatteredSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T249 _ _ inferInstance inferInstance hn)
-- countable-sets-closed-not-has-closed-point-implies-lc-one: A space that has all countable subsets closed and has no closed point is $LC^1$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] (h2 : ¬(TopologyByExample.HasClosedPoint X)) :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T697 _ _ inferInstance h2 hn)
-- countable-sets-closed-rationally-acyclic-implies-door: A space that has all countable subsets closed and is rationally acyclic is a door space
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [TopologyByExample.RationallyAcyclicSpace X] :
    TopologyByExample.DoorSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T630 _ _ inferInstance hn inferInstance)
-- countable-sets-closed-sequential-implies-w-space: A space that has all countable subsets closed and is sequential is a $W$-space
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [SequentialSpace X] :
    TopologyByExample.WSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T409 _ _ inferInstance inferInstance hn)
-- countable-sets-closed-sequentially-compact-implies-normal: A space that has all countable subsets closed and is sequentially compact is normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [SeqCompactSpace X] :
    NormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T582 _ _ inferInstance hn inferInstance)
-- countable-sets-closed-sequentially-compact-implies-omega-lindelof: A space that has all countable subsets closed and is sequentially compact is ω-Lindelöf
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [SeqCompactSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T783 _ _ inferInstance hn inferInstance)
-- countable-sets-closed-simply-connected-implies-homeomorphism-fixed-point-property: A space that has all countable subsets closed and is simply connected has the homeomorphism fixed-point property
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [SimplyConnectedSpace X] :
    TopologyByExample.HomeomorphismFixedPointProperty X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T404 _ _ inferInstance hn inferInstance)
-- countable-sets-closed-simply-connected-implies-not-nowhere-locally-compact: A space that has all countable subsets closed and is simply connected is not nowhere locally compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [SimplyConnectedSpace X] :
    ¬(TopologyByExample.NowhereLocallyCompactSpace X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T436 _ _ inferInstance hn inferInstance)
-- countable-sets-closed-simply-connected-implies-second-category: A space that has all countable subsets closed and is simply connected is of second category
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [SimplyConnectedSpace X] :
    ¬ IsMeagre (Set.univ : Set X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T568 _ _ inferInstance hn inferInstance)
-- countable-sets-closed-unique-path-class-implies-lc-one: A space that has all countable subsets closed and has a unique path class for each pair of points is $LC^1$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] (h2 : IsEmpty X ∨ SimplyConnectedSpace X) :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T145 _ _ inferInstance hn h2)
-- countable-sets-closed-weakly-contractible-implies-door: A space that has all countable subsets closed and is weakly contractible is a door space
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.DoorSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T609 _ _ inferInstance hn h2)
-- countable-spread-implies-countable-chain-condition: Countable spread implies the countable chain condition
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSpread X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.ccc_of_countableSpread
-- countable-t1-noetherian-baire-implies-finite: Countable T₁ Noetherian Baire spaces are finite
example (X : Type u) [TopologicalSpace X] [Countable X] [T1Space X] [TopologicalSpace.NoetherianSpace X] [BaireSpace X] :
    Finite X :=
    TopologyByExample.finite_of_countable_of_t1_of_noetherian_of_baire
-- countable-t2-slh-torsion-implies-finite: Countable Hausdorff strongly locally homogeneous spaces with a torsion homeomorphism group are finite
example (X : Type u) [TopologicalSpace X] [Countable X] [T2Space X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] [TopologyByExample.TorsionHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.finite_of_countable_slh_torsion X
-- countable-zero-dimensional-implies-ultranormal: A space that is countable and zero-dimensional is ultranormal
example (X : Type u) [TopologicalSpace X] [Countable X] [ZeroDimensionalSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T786 _ _ inferInstance hn inferInstance)
-- countably-compact-gdelta-diagonal-implies-compact: Countably compact spaces with a $G_\delta$-diagonal are compact
example (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] (h2 : IsGδ (Set.diagonal X)) :
    CompactSpace X :=
    TopologyByExample.SatG.compact_of_countablyCompact_gdelta_diagonal h2
-- countably-compact-sigma-locally-finite-network-implies-countable-network: A σ-locally finite network in a countably compact space is countable
example (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.SigmaLocallyFiniteNetwork X] :
    TopologyByExample.CountableNetwork X :=
    TopologyByExample.SigmaLocallyFiniteNetwork.countable_of_countablyCompact
-- countably-compact-strategically-k-rothberger-implies-locally-relatively-compact: A space that is countably compact and strategically k-Rothberger is locally relatively compact
example (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] (h2 : TopologyByExample.CoverGames.Wins .compact .one .history X) :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T496 _ _ inferInstance hn h2)
-- countably-compact-submetacompact-implies-compact: Countably compact submetacompact spaces are compact
example (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.SubmetacompactSpace X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_submeta
-- countably-infinite-implies-countable: Countably infinite spaces are countable
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph0) :
    Countable X :=
    TopologyByExample.countable_of_cardinalityAleph0 h1
-- countably-infinite-kc-space-implies-not-weakly-contractible: A space that is countably infinite and KC is not weakly contractible
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph0) [TopologyByExample.KCSpace X] :
    ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T135 _ _ h1 inferInstance hn)
-- countably-metacompact-decreasing-closed-sets: Open supersets of decreasing closed sets in countably metacompact spaces
noncomputable example := @TopologyByExample.exists_open_supersets_of_countablyMetacompactSpace
assert_standard_axioms TopologyByExample.exists_open_supersets_of_countablyMetacompactSpace
-- countably-paracompact-k-omega-1-space-implies-paracompact: A space that is countably paracompact and a $k_{\omega,1}$-space is paracompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CountablyParacompactSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    ParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T119 _ _ inferInstance h2 hn)
-- crowded-punctiform-abelian-homeo-implies-nowhere-locally-compact: Local compactness in crowded second-countable Hausdorff punctiform spaces with an abelian homeomorphism group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] [T2Space X] [SecondCountableTopology X] [TopologyByExample.AbelianHomeomorphismGroup X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    TopologyByExample.NowhereLocallyCompactSpace X :=
    TopologyByExample.HomeoGroups.punctiform_abelian_nowhere h5
-- crowded-punctiform-torsion-homeo-implies-nowhere-locally-compact: Local compactness in crowded second-countable Hausdorff punctiform spaces with a torsion homeomorphism group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] [T2Space X] [SecondCountableTopology X] [TopologyByExample.TorsionHomeomorphismGroup X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    TopologyByExample.NowhereLocallyCompactSpace X :=
    TopologyByExample.HomeoGroups.punctiform_torsion_nowhere h5
-- cw-abelian-aspherical-torus: The torus homotopy type of a compact aspherical CW-complex with abelian fundamental group
noncomputable example := @TopologyByExample.CWComplexes.cw_abelian_aspherical_torus
assert_standard_axioms TopologyByExample.CWComplexes.cw_abelian_aspherical_torus
-- cw-compact-connected-aspherical-implies-torsion-free-pi1: Compact connected aspherical CW-complexes have torsion-free fundamental group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [PreconnectedSpace X] [TopologyByExample.AsphericalSpace X] :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.cw_compact_connected_aspherical_torsionFree
-- cw-compact-connected-dim1-homogeneous-implies-euler-zero: Non-subsingleton homogeneous compact connected one-dimensional CW-complexes have vanishing Euler characteristic
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [CompactSpace X] [TopologyByExample.DimAtMostOneSpace X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(Subsingleton X)) :
    TopologyByExample.EulerCharacteristicZeroSpace X :=
    TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_homogeneous_not_subsingleton_eulerZero h6
-- cw-compact-dim1-implies-torsion-free-homology: Compact one-dimensional CW-complexes have torsion-free homology
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [TopologyByExample.DimAtMostOneSpace X] :
    TopologyByExample.TorsionFreeHomologySpace X :=
    TopologyByExample.CWComplexes.cw_compact_dimAtMostOne_torsionFreeHomology
-- cw-compact-rationally-acyclic-implies-fixed-point-property: Rationally acyclic compact CW-complexes have the fixed-point property
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [TopologyByExample.RationallyAcyclicSpace X] :
    TopologyByExample.FixedPointProperty X :=
    TopologyByExample.CWComplexes.cw_compact_rationallyAcyclic_fixedPointProperty
-- cw-compact-simply-connected-aspherical-implies-contractible: Compact simply connected aspherical CW-complexes are contractible
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [SimplyConnectedSpace X] [TopologyByExample.AsphericalSpace X] :
    ContractibleSpace X :=
    TopologyByExample.CWComplexes.cw_compact_simplyConnected_aspherical_contractible
-- cw-complex-compact-implies-finite-dimensional: Compact CW-complexes are finite-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] :
    TopologyByExample.FiniteDimensionalSpace X :=
    TopologyByExample.CWComplexes.cw_compact_finiteDimensional
-- cw-complex-countable-extent-implies-countable-k-network: CW-complexes of countable extent have a countable $k$-network
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] (h2 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    TopologyByExample.CountableKNetwork X :=
    TopologyByExample.CWComplexes.cw_countableExtent_countableKNetwork h2
-- cw-complex-countable-extent-implies-separable: CW-complexes of countable extent are separable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] (h2 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CWComplexes.cw_countableExtent_separable h2
-- cw-complex-omega-rothberger-implies-alpha-1-5: A space that is a CW-complex and ω-Rothberger is $\alpha_{1.5}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.Alpha.Space .half X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T192 _ _ hn inferInstance h2)
-- cw-complex-omega-rothberger-implies-hemicompact: A space that is a CW-complex and ω-Rothberger is hemicompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.CompactTests.Hemicompact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T461 _ _ inferInstance hn h2)
-- cw-complex-separable-implies-sigma-compact: Separable CW-complexes are σ-compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [TopologicalSpace.SeparableSpace X] :
    SigmaCompactSpace X :=
    TopologyByExample.CWComplexes.cw_separable_sigmaCompact
-- cw-complex-sigma-compact-implies-hemicompact: $\sigma$-compact CW-complexes are hemicompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [SigmaCompactSpace X] :
    TopologyByExample.CompactTests.Hemicompact X :=
    TopologyByExample.CWComplexes.cw_sigmaCompact_hemicompact
-- cw-complex-ultraparacompact-implies-alpha-1-5: A space that is a CW-complex and ultraparacompact is $\alpha_{1.5}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.Alpha.Space .half X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T068 _ _ hn inferInstance inferInstance)
-- cw-connected-finite-pi1-torsion-free-homology-not-subsingleton-implies-trivial-h1: Connected CW-complexes with finite fundamental group and torsion-free homology have trivial first homology
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [TopologyByExample.FiniteFundamentalGroupSpace X] [TopologyByExample.TorsionFreeHomologySpace X] (h5 : ¬(Subsingleton X)) :
    TopologyByExample.TrivialFirstHomologySpace X :=
    TopologyByExample.CWComplexes.cw_connected_finiteFundamentalGroup_torsionFreeHomology_not_subsingleton_trivialFirstHomology h5
-- cw-connected-finite-torsion-free-not-subsingleton-implies-simply-connected: Non-subsingleton connected CW-complexes with finite torsion-free fundamental group are simply connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [TopologyByExample.FiniteFundamentalGroupSpace X] [TopologyByExample.TorsionFreeFundamentalGroupSpace X] (h5 : ¬(Subsingleton X)) :
    SimplyConnectedSpace X :=
    TopologyByExample.CWComplexes.cw_connected_finite_torsionFree_not_subsingleton_simplyConnected h5
-- d-space-implies-t0: $d$-spaces are T₀
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DSpace X] :
    T0Space X :=
    TopologyByExample.t0Space_of_dSpace
-- deleted-product-isolated-coordinates-metacompact: Deleted products of spaces with at most one nonisolated point are metacompact
noncomputable example := @TopologyByExample.metacompactSpace_deleted_prod_of_isolated
assert_standard_axioms TopologyByExample.metacompactSpace_deleted_prod_of_isolated
-- dendrite-first-point-map-continuous: Continuity of first-point retractions
noncomputable example := @TopologyByExample.DendriteTheory.continuous_gateMap
assert_standard_axioms TopologyByExample.DendriteTheory.continuous_gateMap
-- dense-neighbourhoods-not-semiregular: If every neighbourhood of a point is dense and one is not the whole space, the space is not semiregular
noncomputable example := @TopologyByExample.not_semiregularSpace_of_forall_mem_nhds_dense
assert_standard_axioms TopologyByExample.not_semiregularSpace_of_forall_mem_nhds_dense
-- dense-subspace-extremally-disconnected: A dense subspace of an extremally disconnected space is extremally disconnected
noncomputable example := @TopologyByExample.ExtremallyDisconnected.of_dense
assert_standard_axioms TopologyByExample.ExtremallyDisconnected.of_dense
-- dense-subspace-no-cut-point: A connected dense subspace without cut points
noncomputable example := @TopologyByExample.CutMore.dense
assert_standard_axioms TopologyByExample.CutMore.dense
-- dense-traces-preserve-connected-open-intervals: Connected open intervals in refinements of the Euclidean topology
noncomputable example := @TopologyByExample.RealExtension.DenseTrace.isPreconnected_preimage_of_isOpen
assert_standard_axioms TopologyByExample.RealExtension.DenseTrace.isPreconnected_preimage_of_isOpen
-- density-at-most-c-ultrametrizable-implies-not-cardinality-2-to-c: A space that has density at most continuum and is ultrametrizable does not have cardinality equal to $2^{\mathfrak c}$
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) [TopologyByExample.UltrametrizableSpace X] :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T517 _ _ hn h1 inferInstance)
-- diamond-delayed-strip-enumeration: A delayed enumeration of countable ordinal-strip subsets
noncomputable example := @TopologyByExample.OrdinalCombinatorics.Diamond.stripEnumeration
assert_standard_axioms TopologyByExample.OrdinalCombinatorics.Diamond.stripEnumeration
-- diamond-guessing-ladders: Diamond gives a whole-ladder guessing system
noncomputable example := @TopologyByExample.OrdinalCombinatorics.Diamond.guessing_ladders
assert_standard_axioms TopologyByExample.OrdinalCombinatorics.Diamond.guessing_ladders
-- diamond-stat-eberlein-completely-normal-hereditarily-paracompact: Under $\diamondsuit_{\mathrm{stat}}$, completely normal Eberlein compacta are hereditarily paracompact
noncomputable example := @TopologyByExample.CompactHausdorff.diamondStat_eberleinCompact_completelyNormal_hereditarilyParacompact
assert_standard_axioms TopologyByExample.CompactHausdorff.diamondStat_eberleinCompact_completelyNormal_hereditarilyParacompact
-- dieudonne-complete-has-focal-point-implies-locally-simply-connected: A space that is Dieudonné complete and has a focal point is locally simply connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DieudonneCompleteSpace X] [TopologyByExample.HasFocalPoint X] :
    TopologyByExample.LocalHomotopy.LocalSimple (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T285 _ _ inferInstance inferInstance hn)
-- dieudonne-complete-omega-bounded-implies-omega-lindelof: A space that is Dieudonné complete and ω-bounded is ω-Lindelöf
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DieudonneCompleteSpace X] (h2 : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T795 _ _ inferInstance h2 hn)
-- dieudonne-complete-pseudocompact-implies-k-menger: A space that is Dieudonné complete and pseudocompact is k-Menger
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DieudonneCompleteSpace X] [TopologyByExample.PseudocompactSpace X] :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T707 _ _ inferInstance hn inferInstance)
-- dieudonne-complete-pseudocompact-implies-omega-lindelof: A space that is Dieudonné complete and pseudocompact is ω-Lindelöf
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DieudonneCompleteSpace X] [TopologyByExample.PseudocompactSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T841 _ _ inferInstance hn inferInstance)
-- dim-at-most-one-implies-finite-dimensional: Spaces of dimension at most one are finite-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DimAtMostOneSpace X] :
    TopologyByExample.FiniteDimensionalSpace X :=
    TopologyByExample.PolishSpaces.dimAtMostOne_finiteDimensional
-- discrete-cardinality-at-most-c-implies-separable-compression: Discrete spaces of cardinality at most $\mathfrak c$ have a separable metrizable compression
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] (h2 : Cardinal.mk X ≤ Cardinal.continuum) :
    TopologyByExample.SeparableCompression X :=
    TopologyByExample.SeparableCompression.discrete h2
-- discrete-connected-implies-subsingleton: Discrete connected spaces have at most one point
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [PreconnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_discreteTopology_of_preconnectedSpace
-- discrete-countable-homeo-implies-finite: Discrete spaces with a countable homeomorphism group are finite
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [TopologyByExample.CountableHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.discrete_countableHomeo_finite
-- discrete-finite-implies-has-cofinite-topology: Every finite discrete space has the cofinite topology
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [Finite X] :
    TopologyByExample.HasCofiniteTopology X :=
    TopologyByExample.HasCofiniteTopology.of_finite_discrete
-- discrete-ge-three-implies-not-uniquely-homogeneous: Discrete spaces of at least three points are not uniquely homogeneous
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] (h2 : 3 ≤ Cardinal.mk X) :
    ¬(TopologyByExample.UniquelyHomogeneousSpace X) :=
    TopologyByExample.SmallPropertySets.not_uniquelyHomogeneous_of_discrete_ge_three h2
-- discrete-hfpp-implies-subsingleton: Discrete spaces with the homeomorphism fixed-point property have at most one point
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [TopologyByExample.HomeomorphismFixedPointProperty X] :
    Subsingleton X :=
    TopologyByExample.HomeoGroups.discrete_hfpp_subsingleton
-- discrete-implies-completely-metrizable: Discrete spaces are completely metrizable
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.isCompletelyMetrizableSpace_of_discreteTopology
-- discrete-implies-cw-complex: Every discrete space is a CW-complex
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.CWComplexSpace X :=
    TopologyByExample.CWComplexes.discrete_cwComplexSpace
-- discrete-implies-fully-t4: Discrete spaces are fully T₄
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.FullyT4Space X :=
    inferInstance
-- discrete-implies-locally-arc-connected: Discrete spaces are locally arc connected
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.LocallyArcConnectedSpace X :=
    inferInstance
-- discrete-implies-locally-n-euclidean-half-space: Discrete spaces are locally n-Euclidean half-space
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.LocalModels.Fixed true X :=
    TopologyByExample.LocalModels.fixed_of_discrete
-- discrete-implies-locally-n-euclidean: Discrete spaces are locally n-Euclidean
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.LocalModels.Fixed false X :=
    TopologyByExample.LocalModels.fixed_of_discrete
-- discrete-implies-scattered: Discrete spaces are scattered
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.ScatteredSpace X :=
    inferInstance
-- discrete-lindelof-implies-omega-lindelof: A space that is discrete and Lindelöf is ω-Lindelöf
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [LindelofSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T426 _ _ inferInstance inferInstance hn)
-- discrete-naturals-power-ccc: Every power of the discrete naturals satisfies the countable chain condition
noncomputable example := @TopologyByExample.DiscreteNaturalsPower.countableChainCondition
assert_standard_axioms TopologyByExample.DiscreteNaturalsPower.countableChainCondition
-- discrete-not-card-lt-c-implies-closed-discrete-continuum: Discrete spaces of cardinality at least the continuum have a closed discrete subset of size continuum
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] (h2 : ¬(Cardinal.mk X < Cardinal.continuum)) :
    ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.SmallPropertySets.closedDiscreteContinuum_of_discrete_not_lt_continuum h2
-- discrete-torsion-homeo-implies-finite: Discrete spaces with a torsion homeomorphism group are finite
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [TopologyByExample.TorsionHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.discrete_torsionHomeo_finite
-- disjoint-connected-subsets-of-biconnected: Disjoint connected subsets of a biconnected space
noncomputable example := @TopologyByExample.BiconnectedSpace.subsingleton_or_subsingleton
assert_standard_axioms TopologyByExample.BiconnectedSpace.subsingleton_or_subsingleton
-- dispersion-point-iff-one-or-two-in-hereditarily-connected-spaces: Dispersion points in hereditarily connected spaces
noncomputable example := @TopologyByExample.hasDispersionPoint_iff_finite_card_le_two
assert_standard_axioms TopologyByExample.hasDispersionPoint_iff_finite_card_le_two
-- dominating-scales: Dominating scales
noncomputable example := @TopologyByExample.CardinalCharacteristics.exists_dominating_scale
assert_standard_axioms TopologyByExample.CardinalCharacteristics.exists_dominating_scale
-- door-t2-not-discrete-implies-almost-discrete: Every nondiscrete Hausdorff door space is almost discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DoorSpace X] [T2Space X] (h3 : ¬(DiscreteTopology X)) :
    TopologyByExample.AlmostDiscreteSpace X :=
    TopologyByExample.DoorSpace.almostDiscrete h3
-- dowker-implies-normal-hausdorff: Every Dowker space is normal Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.DowkerSpace (X)) :
    NormalSpace X ∧ T2Space X :=
    TopologyByExample.DowkerSpace.normal h1
-- dyadic-countable-tightness-implies-metrizable: Countably tight dyadic compacta are metrizable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] [TopologyByExample.CountablyTightSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.CompactHausdorff.dyadic_countableTightness_metrizable
-- dyadic-first-countable-implies-metrizable: Every first-countable dyadic space is metrizable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] [FirstCountableTopology X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.CompactHausdorff.dyadic_firstCountable_metrizable
-- dyadic-infinite-implies-has-nontrivial-convergent-sequence: Every infinite dyadic space has a nontrivial convergent sequence
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] (h2 : ¬(Finite X)) :
    TopologyByExample.HasNontrivialConvergentSequence X :=
    TopologyByExample.CompactHausdorff.dyadic_infinite_hasNontrivialConvergentSequence h2
-- dyadic-not-weight-at-most-c-implies-contains-beta-nat: Dyadic compacta of weight exceeding continuum contain a copy of βℕ
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] (h2 : ¬(TopologyByExample.WeightAtMostContinuum X)) :
    TopologyByExample.ContainsBetaNat X :=
    TopologyByExample.CompactHausdorff.dyadic_not_weightAtMostContinuum_containsBetaNat h2
-- dyadic-radial-implies-metrizable: Radial dyadic compacta are metrizable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] [TopologyByExample.RadialSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.CompactHausdorff.dyadic_radial_metrizable
-- eberlein-compact-ccc-implies-metrizable: Eberlein compact spaces with the countable chain condition are metrizable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EberleinCompactSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.CompactHausdorff.eberleinCompact_ccc_metrizable h2
-- eberlein-compact-lc-implies-locally-arc-connected: A space that is Eberlein compact and $LC$ is locally arc connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EberleinCompactSpace X] (h2 : LocallyContractibleSpace (X)) :
    TopologyByExample.LocallyArcConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T307 _ _ inferInstance h2 hn)
-- embeddable-in-real-line-homogeneous-not-td-implies-locally-compact: Homogeneous non-totally-disconnected subspaces of the real line are locally compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.HomogeneousSpace X] (h3 : ¬(TotallyDisconnectedSpace X)) :
    LocallyCompactSpace X :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_homogeneous_not_totallyDisconnected_locallyCompact h3
-- embeddable-in-real-line-homogeneous-not-td-implies-not-compact: Homogeneous non-totally-disconnected subspaces of the real line are not compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.HomogeneousSpace X] (h3 : ¬(TotallyDisconnectedSpace X)) :
    ¬(CompactSpace X) :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_homogeneous_not_totallyDisconnected_not_compact h3
-- embeddable-in-real-line-implies-countable-dimensional: Spaces embeddable in the real line are countable-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    TopologyByExample.CountableDimensionalSpace X :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_countableDimensional
-- embeddable-in-real-line-implies-has-countable-dispersion-set: Spaces embeddable in the real line have a countable dispersion set
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    TopologyByExample.HasCountableDispersionSet X :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_hasCountableDispersionSet
-- embeddable-in-real-line-punctiform-implies-zero-dimensional: Punctiform spaces embeddable in the real line are zero-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.PunctiformSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_punctiform_zeroDimensional
-- embedded-arc-connected-has-isolated-point-implies-markov-k-menger: A space that is connected by embedded arcs and has an isolated point is Markov k-Menger
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddedArcs.Connected X] [TopologyByExample.HasIsolatedPoint X] :
    TopologyByExample.CoverGames.Wins .compact .fin .current X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T387 _ _ inferInstance inferInstance hn)
-- embedded-arc-connected-ultraparacompact-implies-omega-menger: A space that is connected by embedded arcs and ultraparacompact is ω-Menger
example (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddedArcs.Connected X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T749 _ _ inferInstance hn inferInstance)
-- empty-implies-unique-path-class: Empty spaces have a unique path class for each pair of points
example (X : Type u) [TopologicalSpace X] [IsEmpty X] :
    IsEmpty X ∨ SimplyConnectedSpace X :=
    TopologyByExample.uniquePathClass_of_isEmpty
-- empty-space-implies-topological-manifold: The empty space is a topological manifold
example (X : Type u) [TopologicalSpace X] [IsEmpty X] :
    TopologyByExample.LocalModels.Manifold false X :=
    TopologyByExample.LocalModels.manifold_of_isEmpty
-- extremally-disconnected-implies-f-space: Extremally disconnected spaces are F-spaces
example (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] :
    TopologyByExample.FSpace X :=
    TopologyByExample.CompactHausdorff.extremallyDisconnected_fSpace
-- extremally-disconnected-semiregular-implies-zero-dimensional: Extremally disconnected semiregular spaces are zero-dimensional
example (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] [TopologyByExample.SemiregularSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensionalSpace_of_extremallyDisconnected_of_semiregularSpace
-- extremally-disconnected-t2-implies-sequentially-discrete: Extremally disconnected Hausdorff spaces are sequentially discrete
example (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] [T2Space X] :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    TopologyByExample.SequentiallyDiscreteSpace.of_extremallyDisconnected
-- extremally-disconnected-weakly-contractible-implies-countable-chain-condition: A space that is extremally disconnected and weakly contractible satisfies the countable chain condition
example (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T435 _ _ hn inferInstance h2)
-- extremally-disconnected-weakly-contractible-implies-locally-connected: A space that is extremally disconnected and weakly contractible is locally connected
example (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    LocallyConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T397 _ _ inferInstance hn h2)
-- f-space-compact-t2-infinite-implies-contains-beta-nat: Infinite compact Hausdorff F-spaces contain a copy of $\beta\mathbb{N}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FSpace X] [CompactSpace X] [T2Space X] (h4 : ¬(Finite X)) :
    TopologyByExample.ContainsBetaNat X :=
    TopologyByExample.CompactHausdorff.fSpace_compact_t2_infinite_containsBetaNat h4
-- f-space-k-omega-3-space-implies-sequentially-discrete: A space that is an F-space and a $k_{\omega,3}$-space is sequentially discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T717 _ _ inferInstance h2 hn)
-- finite-arc-hull-approximation: Finite arc hulls approximate a dendrite uniformly
noncomputable example := @TopologyByExample.DendriteTheory.exists_finiteTreeRetraction_close
assert_standard_axioms TopologyByExample.DendriteTheory.exists_finiteTreeRetraction_close
-- finite-complement-open-sets-obstruct-biconnectedness: Finite complements of open sets obstruct biconnectedness
noncomputable example := @TopologyByExample.not_biconnected_of_finite_complements
assert_standard_axioms TopologyByExample.not_biconnected_of_finite_complements
-- finite-homeomorphism-group-partition-topology-implies-k-menger: A space that has a finite homeomorphism group and is a partition space is k-Menger
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteHomeomorphismGroup X] [TopologyByExample.PartitionTopologySpace X] :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T762 _ _ inferInstance hn inferInstance)
-- finite-homeomorphism-group-partition-topology-implies-not-cardinality-2-to-c: A space that has a finite homeomorphism group and is a partition space does not have cardinality equal to $2^{\mathfrak c}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteHomeomorphismGroup X] [TopologyByExample.PartitionTopologySpace X] :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T108 _ _ hn inferInstance inferInstance)
-- finite-implies-compact-open-homeo-group: Finite spaces have a compact-open topological homeomorphism group
example (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.finite_compactOpenHomeoGroup
-- finite-implies-noetherian: Finite spaces are Noetherian
example (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologicalSpace.NoetherianSpace X :=
    inferInstance
-- finite-implies-scott: Every finite space has the Scott topology
example (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologyByExample.ScottTopologySpace X :=
    TopologyByExample.finite_scottTopologySpace
-- finite-implies-toronto: Every finite space is Toronto
example (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologyByExample.TorontoSpace X :=
    TopologyByExample.TorontoSpace.of_finite
-- finite-t2-implies-dyadic: Finite Hausdorff spaces are dyadic
example (X : Type u) [TopologicalSpace X] [Finite X] [T2Space X] :
    TopologyByExample.DyadicSpace X :=
    TopologyByExample.CompactHausdorff.finite_t2_dyadic
-- finite-t2-implies-eberlein-compact: Finite Hausdorff spaces are Eberlein compact
example (X : Type u) [TopologicalSpace X] [Finite X] [T2Space X] :
    TopologyByExample.EberleinCompactSpace X :=
    TopologyByExample.CompactHausdorff.finite_t2_eberleinCompact
-- finite-totally-path-disconnected-implies-finitely-generated-homology: Finite totally path disconnected spaces have finitely generated total homology
example (X : Type u) [TopologicalSpace X] [Finite X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.FinitelyGeneratedHomologySpace X :=
    TopologyByExample.TotallyPathDisconnectedSpace.finitelyGeneratedHomologySpace
-- finitely-many-open-sets-implies-baire: Spaces with finitely many open sets are Baire
example (X : Type u) [TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) :
    BaireSpace X :=
    TopologyByExample.FiniteOpens.baireSpace h1
-- finitely-many-orbits-rigid-implies-finite: Rigid spaces with finitely many homeomorphism orbits are finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FinitelyManyOrbitsSpace X] [TopologyByExample.RigidSpace X] :
    Finite X :=
    TopologyByExample.HomeoGroups.finitelyManyOrbits_rigid_finite
-- first-countable-criterion-regular: A regular space whose point closures are $G_\delta$ sets and whose points have countably compact neighbourhoods is first countable
noncomputable example := @TopologyByExample.firstCountableTopology_of_regularSpace_of_isGδ_closure
assert_standard_axioms TopologyByExample.firstCountableTopology_of_regularSpace_of_isGδ_closure
-- first-countable-lindelof-cardinality: First-countable Lindelöf Hausdorff spaces have size at most continuum
example (X : Type u) [TopologicalSpace X] [T2Space X] [FirstCountableTopology X] [LindelofSpace X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CardinalFunctions.cardinal_le_continuum_of_firstCountable_lindelof
-- first-countable-locally-connected-t1-biconnected-implies-subsingleton: First-countable locally connected T1 biconnected spaces have at most one point
example (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [LocallyConnectedSpace X] [T1Space X] [TopologyByExample.BiconnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_firstCountable_locallyConnected_t1_biconnected
-- first-countable-p-space-implies-locally-compact: Every first-countable P-space is locally compact
example (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.PSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.firstCountable_pSpace_locallyCompactSpace
-- first-countable-regular-k-menger-implies-weakly-locally-compact: First-countable regular $k$-Menger spaces are weakly locally compact
example (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [RegularSpace X] (h3 : TopologyByExample.CoverGames.Wins .compact .fin .sequence X) :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.ForbiddenTriples.weaklyLocallyCompact_of_kMenger _ h3
-- first-countable-t2-countably-compact-implies-regular: First countable, countably compact Hausdorff spaces are regular
example (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [T2Space X] [CountablyCompactSpace X] :
    RegularSpace X :=
    TopologyByExample.regularSpace_of_firstCountableTopology_of_countablyCompactSpace
-- first-countable-weak-hausdorff-implies-closed-retracts: A space that is first countable and weak Hausdorff has closed retracts
example (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.WeakHausdorffSpace X] :
    TopologyByExample.ClosedRetracts X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T419 _ _ hn inferInstance inferInstance)
-- first-countable-weak-hausdorff-implies-k3-space: A space that is first countable and weak Hausdorff is a $k_3$-space
example (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.WeakHausdorffSpace X] :
    TopologyByExample.CompactTests.KThree X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T578 _ _ inferInstance hn inferInstance)
-- first-countable-weak-hausdorff-implies-sober: A space that is first countable and weak Hausdorff is sober
example (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.WeakHausdorffSpace X] :
    TopologyByExample.SoberSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T097 _ _ inferInstance hn inferInstance)
-- first-countable-well-filtered-t0-implies-sober: First-countable well-filtered $T_0$ spaces are sober
example (X : Type u) [TopologicalSpace X] [T0Space X] [FirstCountableTopology X] [TopologyByExample.WellFilteredSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.OpenProblemTheorems.soberSpace_of_firstCountable_of_wellFiltered
-- fixed-point-property-implies-connected: Spaces with the fixed-point property are connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] :
    PreconnectedSpace X :=
    TopologyByExample.PolishSpaces.fixedPointProperty_preconnected
-- fixed-point-property-topological-manifold-with-boundary-implies-pseudocompact: A space that has the fixed-point property and is a topological manifold with boundary is pseudocompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] (h2 : TopologyByExample.LocalModels.Manifold true X) :
    TopologyByExample.PseudocompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T843 _ _ inferInstance hn h2)
-- frechet-urysohn-implies-radial: Fréchet–Urysohn spaces are radial
example (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.CompactHausdorff.frechetUrysohn_radial
-- frechet-urysohn-kc-square-implies-k3-space: A space that is Fréchet–Urysohn and has a KC square is a $k_3$-space
example (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] [TopologyByExample.KCSquare X] :
    TopologyByExample.CompactTests.KThree X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T368 _ _ inferInstance hn inferInstance)
-- frechet-weighted-product-metric: The Fréchet weighted metric induces the countable product topology
noncomputable example := @TopologyByExample.FrechetProductMetric.metric_spec
assert_standard_axioms TopologyByExample.FrechetProductMetric.metric_spec
-- functionally-hausdorff-cardinality-less-than-c-implies-totally-separated: Functionally Hausdorff spaces of cardinality less than the continuum are totally separated
example (X : Type u) [TopologicalSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    TotallySeparatedSpace X :=
    TopologyByExample.totallySeparatedSpace_of_mk_lt_continuum h2
-- gdelta-diagonal-implies-gdelta-points: A $G_\delta$-diagonal gives $G_\delta$ points
example (X : Type u) [TopologicalSpace X] (h1 : IsGδ (Set.diagonal X)) :
    ∀ x : X, IsGδ ({x} : Set X) :=
    TopologyByExample.gdeltaPoints_of_gdeltaDiagonal h1
-- gdelta-space-k-omega-1-space-implies-metacompact: A space that is a $G_\delta$ space and a $k_{\omega,1}$-space is metacompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.GDeltaSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    TopologyByExample.MetacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T283 _ _ inferInstance h2 hn)
-- gdelta-space-k-rothberger-implies-metacompact: A space that is a $G_\delta$ space and k-Rothberger is metacompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.GDeltaSpace X] (h2 : TopologyByExample.CoverGames.Wins .compact .one .sequence X) :
    TopologyByExample.MetacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T770 _ _ inferInstance h2 hn)
-- gdelta-space-ultraparacompact-implies-completely-normal: A space that is a $G_\delta$ space and ultraparacompact is completely normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.GDeltaSpace X] [TopologyByExample.UltraparacompactSpace X] :
    CompletelyNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T574 _ _ hn inferInstance inferInstance)
-- go-space-implies-t2: Every GO-space is Hausdorff
example (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] :
    T2Space X :=
    TopologyByExample.t2_of_go
-- has-cofinite-topology-implies-noetherian: Every space with the cofinite topology is Noetherian
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] :
    TopologicalSpace.NoetherianSpace X :=
    TopologyByExample.HasCofiniteTopology.noetherian
-- has-dispersion-point-implies-has-countable-dispersion-set: Spaces with a dispersion point have a countable dispersion set
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.HasCountableDispersionSet X :=
    TopologyByExample.PolishSpaces.hasDispersionPoint_hasCountableDispersionSet
-- has-dispersion-point-k-omega-3-space-implies-alpha-2: A space that has a dispersion point and is a $k_{\omega,3}$-space is $\alpha_{2}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.Alpha.Space .two X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T066 _ _ hn inferInstance h2)
-- has-dispersion-point-k-omega-3-space-implies-compact-open-homeo-group: A space that has a dispersion point and is a $k_{\omega,3}$-space has a compact-open topological homeomorphism group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.CompactOpenHomeoGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T086 _ _ hn inferInstance h2)
-- has-dispersion-point-k-omega-3-space-implies-locally-simply-connected: A space that has a dispersion point and is a $k_{\omega,3}$-space is locally simply connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.LocalHomotopy.LocalSimple (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T736 _ _ inferInstance h2 hn)
-- has-focal-point-implies-compact: Every space with a focal point is compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasFocalPoint X] :
    CompactSpace X :=
    TopologyByExample.HasFocalPoint.compact
-- has-focal-point-implies-contractible: Every space with a focal point is contractible
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasFocalPoint X] :
    ContractibleSpace X :=
    TopologyByExample.HasFocalPoint.contractible
-- has-generic-point-homogeneous-implies-indiscrete: Every homogeneous space with a generic point is indiscrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] [TopologyByExample.HomogeneousSpace X] :
    IndiscreteTopology X :=
    TopologyByExample.HasGenericPoint.indiscrete_of_homogeneous
-- has-generic-point-implies-hyperconnected: Every space with a generic point is hyperconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] :
    PreirreducibleSpace X :=
    TopologyByExample.HasGenericPoint.hyperconnected
-- hausdorff-locally-path-connected-implies-locally-arc-connected: Hausdorff locally path connected spaces are locally arc connected
example (X : Type u) [TopologicalSpace X] [T2Space X] [LocallyPathConnectedSpace X] :
    TopologyByExample.LocallyArcConnectedSpace X :=
    TopologyByExample.locallyArcConnectedSpace_of_t2_locallyPathConnected
-- hausdorff-path-contains-arc: A Hausdorff path contains an arc between its endpoints
noncomputable example := @TopologyByExample.PathLoopErasure.path_contains_injective
assert_standard_axioms TopologyByExample.PathLoopErasure.path_contains_injective
-- hemicompact-implies-markov-k-rothberger: A space that is hemicompact is Markov k-Rothberger
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.Hemicompact X] :
    TopologyByExample.CoverGames.Wins .compact .one .current X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k1_1 _ _ inferInstance hn)
-- hereditarily-collectionwise-normal-implies-collectionwise-normal: Hereditarily collectionwise normal spaces are collectionwise normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyCollectionwiseNormalSpace X] :
    TopologyByExample.CollectionwiseNormalSpace X :=
    TopologyByExample.collectionwise_of_hereditary
-- hereditarily-connected-implies-countable-spread: Hereditarily connected spaces have countable spread
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    TopologyByExample.CountableSpread X :=
    TopologyByExample.countableSpread_of_hereditarilyConnected
-- hereditarily-connected-implies-hyperconnected: Hereditarily connected spaces are hyperconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    PreirreducibleSpace X :=
    TopologyByExample.HereditarilyConnectedSpace.preirreducibleSpace
-- hereditarily-connected-implies-no-cut-point: Hereditarily connected spaces have no cut point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    ¬(TopologyByExample.HasCutPoint X) :=
    TopologyByExample.HereditarilyConnectedSpace.not_hasCutPoint
-- hereditarily-connected-not-empty-space-property-implies-contractible: A space that is hereditarily connected and nonempty is contractible
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] (h2 : ¬(IsEmpty X)) :
    ContractibleSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a8_1 _ _ inferInstance h2 hn)
-- hereditarily-connected-not-empty-space-property-implies-h-space: A space that is hereditarily connected and nonempty admits an H-space structure
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] (h2 : ¬(IsEmpty X)) :
    TopologyByExample.AdmitsHSpaceStructure X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a8_2 _ _ inferInstance h2 hn)
-- hereditarily-connected-simply-connected-implies-h-space: A space that is hereditarily connected and simply connected admits an H-space structure
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] [SimplyConnectedSpace X] :
    TopologyByExample.AdmitsHSpaceStructure X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T672 _ _ hn inferInstance inferInstance)
-- hereditarily-separable-implies-countable-tightness: Hereditarily separable spaces have countable tightness
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologyByExample.CountablyTightSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_countablyTight
-- hereditary-unicoherence-inverse-limits: Hereditary unicoherence of inverse limits
noncomputable example := @TopologyByExample.SequentialInverseLimit.hereditarilyUnicoherentSpace
assert_standard_axioms TopologyByExample.SequentialInverseLimit.hereditarilyUnicoherentSpace
-- homeomorphism-fixed-point-property-has-cofinite-topology-implies-not-nondegenerate: A space that has the homeomorphism fixed-point property and has the cofinite topology is degenerate
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HomeomorphismFixedPointProperty X] [TopologyByExample.HasCofiniteTopology X] :
    ¬(Nontrivial X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.s11_1 _ _ inferInstance inferInstance hn)
-- homogeneous-has-dispersion-point-t1-implies-subsingleton: Homogeneous T₁ spaces with a dispersion point have at most one point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.HasDispersionPoint X] [T1Space X] :
    Subsingleton X :=
    TopologyByExample.PolishSpaces.homogeneous_hasDispersionPoint_t1_subsingleton
-- homogeneous-not-t0-countable-homeo-implies-finite: Homogeneous spaces with countably many homeomorphisms that fail T₀ are finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] (h2 : ¬(T0Space X)) [TopologyByExample.CountableHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.finite_of_homogeneous_not_t0_countableHomeo h2
-- homogeneous-second-category-implies-baire: Homogeneous spaces of the second category are Baire
example (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] (h2 : ¬ IsMeagre (Set.univ : Set X)) :
    BaireSpace X :=
    TopologyByExample.homogeneous_not_isMeagre_univ_baireSpace h2
-- homogeneous-totally-separated-implies-strongly-2-homogeneous: Homogeneous totally separated spaces are strongly 2-homogeneous
example (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] [TopologyByExample.HomogeneousSpace X] :
    TopologyByExample.StronglyTwoHomogeneousSpace X :=
    TopologyByExample.stronglyTwoHomogeneous_of_totallySeparated
-- hyperconnected-has-isolated-point-implies-has-generic-point: Hyperconnected spaces with an isolated point have a generic point
example (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.HasIsolatedPoint X] :
    TopologyByExample.HasGenericPoint X :=
    TopologyByExample.HasGenericPoint.of_isolated
-- hyperconnected-isolated-point-implies-separable: A hyperconnected space with an isolated point is separable
example (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.HasIsolatedPoint X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.separableSpace_of_preirreducibleSpace_of_hasIsolatedPoint
-- hyperconnected-locally-relatively-compact-implies-compact: Hyperconnected locally relatively compact spaces are compact
example (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.LocallyRelativelyCompactSpace X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_preirreducibleSpace_of_locallyRelativelyCompactSpace
-- hyperconnected-not-has-focal-point-has-closed-point-implies-not-pseudonormal: A hyperconnected space with a closed point but no focal point cannot be pseudonormal
example (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] (h2 : ¬(TopologyByExample.HasFocalPoint X)) [TopologyByExample.HasClosedPoint X] :
    ¬(TopologyByExample.PseudonormalSpace X) :=
    TopologyByExample.PseudonormalSpace.not_of_hyperconnected h2
-- hyperconnected-regular-implies-indiscrete: Hyperconnected regular spaces are indiscrete
example (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [RegularSpace X] :
    IndiscreteTopology X :=
    TopologyByExample.indiscreteTopology_of_preirreducibleSpace_of_regularSpace
-- hyperconnected-semiregular-implies-indiscrete: Hyperconnected semiregular spaces are indiscrete
example (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.SemiregularSpace X] :
    IndiscreteTopology X :=
    TopologyByExample.indiscreteTopology_of_preirreducibleSpace_of_semiregularSpace
-- hyperconnected-t1-sober-implies-subsingleton: A hyperconnected sober T₁ space has at most one point
example (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [T1Space X] [TopologyByExample.SoberSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_hyperconnected_t1_sober
-- indecomposable-composants-proper: Composants of metric indecomposable continua are proper
noncomputable example := @TopologyByExample.IndecomposableSpace.composant_ne_univ
assert_standard_axioms TopologyByExample.IndecomposableSpace.composant_ne_univ
-- indecomposable-inverse-limit-criterion: An indecomposability criterion for inverse limits
noncomputable example := @TopologyByExample.SequentialInverseLimit.indecomposableSpace
assert_standard_axioms TopologyByExample.SequentialInverseLimit.indecomposableSpace
-- indecomposable-not-path-connected: Nondegenerate metric indecomposable continua are not path connected
noncomputable example := @TopologyByExample.IndecomposableSpace.not_pathPreconnectedSpace
assert_standard_axioms TopologyByExample.IndecomposableSpace.not_pathPreconnectedSpace
-- indiscrete-arc-connected-implies-locally-arc-connected: Indiscrete arc-connected spaces are locally arc connected
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [TopologyByExample.ArcConnectedSpace X] :
    TopologyByExample.LocallyArcConnectedSpace X :=
    TopologyByExample.ArcExampleCoverage.indiscrete_local_general
-- indiscrete-implies-compact: Indiscrete spaces are compact
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    CompactSpace X :=
    inferInstance
-- indiscrete-implies-second-countable: Indiscrete spaces are second countable
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    SecondCountableTopology X :=
    inferInstance
-- indiscrete-implies-sequentially-compact: Indiscrete spaces are sequentially compact
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    SeqCompactSpace X :=
    inferInstance
-- indiscrete-implies-strongly-2-homogeneous: Every indiscrete space is strongly 2-homogeneous
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    TopologyByExample.StronglyTwoHomogeneousSpace X :=
    TopologyByExample.indiscrete_stronglyTwoHomogeneous
-- indiscrete-implies-zero-dimensional: Indiscrete spaces are zero-dimensional
example (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    ZeroDimensionalSpace X :=
    inferInstance
-- indiscrete-loop-blowup-completely-regular: Indiscrete loop blow-ups and completely regular
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (CompletelyRegularSpace X) → (CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (CompletelyRegularSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.completelyRegularSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.completelyRegularSpace_iff.mp h⟩
-- indiscrete-loop-blowup-countably-compact: Indiscrete loop blow-ups and countable compactness
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (CountablyCompactSpace X) → (CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (CountablyCompactSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.countablyCompactSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.countablyCompactSpace_iff.mp h⟩
-- indiscrete-loop-blowup-countably-metacompact: Indiscrete loop blow-ups and countably metacompact
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.CountablyMetacompactSpace X) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (TopologyByExample.CountablyMetacompactSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.countablyMetacompactSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.countablyMetacompactSpace_iff.mp h⟩
-- indiscrete-loop-blowup-first-countable: Indiscrete loop blow-ups and first countability
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (FirstCountableTopology X) → (FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp X)) → (FirstCountableTopology X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.firstCountableTopology_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.firstCountableTopology_iff.mp h⟩
-- indiscrete-loop-blowup-locally-connected: Indiscrete loop blow-ups and locally connected
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (LocallyConnectedSpace X) → (LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (LocallyConnectedSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.locallyConnectedSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.locallyConnectedSpace_iff.mp h⟩
-- indiscrete-loop-blowup-normal: Indiscrete loop blow-ups and normal
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (NormalSpace X) → (NormalSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (NormalSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (NormalSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.normalSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.normalSpace_iff.mp h⟩
-- indiscrete-loop-blowup-not-hyperconnected: Indiscrete loop blow-ups are not hyperconnected
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (PreirreducibleSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → False) :=
    fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.not_preirreducibleSpace h
-- indiscrete-loop-blowup-not-totally-path-disconnected: Indiscrete loop blow-ups are not totally path disconnected
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → False) :=
    fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.not_totallyPathDisconnectedSpace h
-- indiscrete-loop-blowup-not-zero-dimensional: Indiscrete loop blow-ups are not zero-dimensional
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → False) :=
    fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.not_zeroDimensionalSpace h
-- indiscrete-loop-blowup-paracompact: Indiscrete loop blow-ups and paracompactness
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (ParacompactSpace X) → (ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (ParacompactSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.paracompactSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.paracompactSpace_iff.mp h⟩
-- indiscrete-loop-blowup-path-connected: Indiscrete loop blow-ups and path connected
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.PathPreconnectedSpace X) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (TopologyByExample.PathPreconnectedSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.pathPreconnectedSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.pathPreconnectedSpace_iff.mp h⟩
-- indiscrete-loop-blowup-regular: Indiscrete loop blow-ups and regular
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (RegularSpace X) → (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (RegularSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.regularSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.regularSpace_iff.mp h⟩
-- indiscrete-loop-blowup-separable: Indiscrete loop blow-ups and separability
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologicalSpace.SeparableSpace X) → (TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (TopologicalSpace.SeparableSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.separableSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.separableSpace_iff.mp h⟩
-- indiscrete-loop-blowup-sequentially-compact: Indiscrete loop blow-ups and sequential compactness
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (SeqCompactSpace X) → (SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (SeqCompactSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.seqCompactSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.seqCompactSpace_iff.mp h⟩
-- indiscrete-loop-blowup-sigma-compact: Indiscrete loop blow-ups and σ-compactness
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (SigmaCompactSpace X) → (SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (SigmaCompactSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.sigmaCompactSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.sigmaCompactSpace_iff.mp h⟩
-- indiscrete-tail-blowup-completely-regular: Indiscrete tail blow-ups and completely regular
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (CompletelyRegularSpace X) → (CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp X)) → (CompletelyRegularSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.completelyRegularSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.completelyRegularSpace_iff.mp h⟩
-- indiscrete-tail-blowup-countably-metacompact: Indiscrete tail blow-ups and countably metacompact
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.CountablyMetacompactSpace X) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteTailBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteTailBlowUp X)) → (TopologyByExample.CountablyMetacompactSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.countablyMetacompactSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.countablyMetacompactSpace_iff.mp h⟩
-- indiscrete-tail-blowup-first-countable: Indiscrete tail blow-ups and first countability
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (FirstCountableTopology X) → (FirstCountableTopology (TopologyByExample.IndiscreteTailBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (FirstCountableTopology (TopologyByExample.IndiscreteTailBlowUp X)) → (FirstCountableTopology X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.firstCountableTopology_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.firstCountableTopology_iff.mp h⟩
-- indiscrete-tail-blowup-not-arc-connected: Indiscrete tail blow-ups are not arc connected
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp X)) → False) :=
    fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.not_arcConnectedSpace h
-- indiscrete-tail-blowup-paracompact: Indiscrete tail blow-ups and paracompactness
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (ParacompactSpace X) → (ParacompactSpace (TopologyByExample.IndiscreteTailBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (ParacompactSpace (TopologyByExample.IndiscreteTailBlowUp X)) → (ParacompactSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.paracompactSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.paracompactSpace_iff.mp h⟩
-- indiscrete-tail-blowup-weakly-locally-compact: Indiscrete tail blow-ups and weak local compactness
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (WeaklyLocallyCompactSpace X) → (WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteTailBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteTailBlowUp X)) → (WeaklyLocallyCompactSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.weaklyLocallyCompactSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.weaklyLocallyCompactSpace_iff.mp h⟩
-- infinite-components-boundary-lower-bounds: Infinitely many components force unbounded finite boundary sizes
noncomputable example := @TopologyByExample.DendriteTheory.infinite_components_unbounded_boundaries
assert_standard_axioms TopologyByExample.DendriteTheory.infinite_components_unbounded_boundaries
-- infinite-hausdorff-disjoint-open-sequence: Disjoint infinite open sets in an infinite Hausdorff space
noncomputable example := @exists_seq_infinite_isOpen_pairwise_disjoint
assert_standard_axioms exists_seq_infinite_isOpen_pairwise_disjoint
-- infinite-implies-at-least-four-points: Infinite spaces have at least four points
example (X : Type u) [TopologicalSpace X] (h1 : ¬(Finite X)) :
    4 ≤ Cardinal.mk X :=
    TopologyByExample.SmallCardinalities.four_of_not_finite h1
-- joining-arcs-in-hausdorff-spaces: Joining arcs in Hausdorff spaces
noncomputable example := @TopologyByExample.ArcJoined.trans
assert_standard_axioms TopologyByExample.ArcJoined.trans
-- k-lindelof-sequentially-compact-implies-markov-menger: A space that is k-Lindelöf and sequentially compact is Markov Menger
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.CountableSubcover .compact X) [SeqCompactSpace X] :
    TopologyByExample.CoverGames.Wins .point .fin .current X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T641 _ _ h1 hn inferInstance)
-- k-omega-1-space-kc-square-implies-cgwh: A space that is a $k_{\omega,1}$-space and has a KC square is CGWH
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.KCSquare X] :
    CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T801 _ _ hn h1 inferInstance)
-- k-omega-1-space-kc-square-implies-functionally-hausdorff: A space that is a $k_{\omega,1}$-space and has a KC square is functionally Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.KCSquare X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T816 _ _ hn h1 inferInstance)
-- k-omega-1-space-locally-countable-implies-cardinality-less-than-2-to-c: A space that is a $k_{\omega,1}$-space and locally countable has cardinality less than $2^{\mathfrak c}$
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.LocallyCountableSpace X] :
    Cardinal.mk X < 2 ^ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T572 _ _ hn h1 inferInstance)
-- k-omega-1-space-locally-finite-implies-countable-spread: A space that is a $k_{\omega,1}$-space and locally finite has countable spread
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.LocallyFiniteSpace X] :
    TopologyByExample.CountableSpread X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T179 _ _ hn h1 inferInstance)
-- k-omega-1-space-locally-finite-implies-sigma-locally-compact: A space that is a $k_{\omega,1}$-space and locally finite is σ-locally compact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.LocallyFiniteSpace X] :
    SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T824 _ _ h1 inferInstance hn)
-- k-omega-1-space-locally-pseudometrizable-implies-baire: Locally pseudometrizable $k_{\omega,1}$-spaces are Baire spaces
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.LocallyPseudoMetrizableSpace X] :
    BaireSpace X :=
    TopologyByExample.SatK.baireSpace_of_kOmega h1
-- k-omega-1-space-totally-separated-implies-pseudonormal: A space that is a $k_{\omega,1}$-space and totally separated is pseudonormal
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TotallySeparatedSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T769 _ _ h1 hn inferInstance)
-- k-omega-1-space-zero-dimensional-implies-ultranormal: A space that is a $k_{\omega,1}$-space and zero-dimensional is ultranormal
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [ZeroDimensionalSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T055 _ _ h1 hn inferInstance)
-- k-omega-3-space-implies-normal: Every $k_{\omega,3}$-space is normal
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) :
    NormalSpace X :=
    TopologyByExample.SatA.omega_normal h1
-- k-omega-3-space-implies-t2: Every $k_{\omega,3}$-space is Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) :
    T2Space X :=
    TopologyByExample.SatA.omega_t2 h1
-- k-omega-3-space-markov-rothberger-implies-finite-dimensional: A space that is a $k_{\omega,3}$-space and Markov Rothberger is finite-dimensional
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.FiniteDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T102 _ _ hn h1 h2)
-- k-omega-3-space-omega-rothberger-implies-totally-path-disconnected: A space that is a $k_{\omega,3}$-space and ω-Rothberger is totally path disconnected
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T805 _ _ h1 h2 hn)
-- k-omega-3-space-scattered-implies-dim-at-most-one: A space that is a $k_{\omega,3}$-space and scattered has dimension at most one
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.DimAtMostOneSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T411 _ _ hn h1 inferInstance)
-- k-omega-3-space-scattered-implies-strongly-zero-dimensional: A space that is a $k_{\omega,3}$-space and scattered is strongly zero-dimensional
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T774 _ _ h1 inferInstance hn)
-- k-omega-3-space-sequentially-compact-implies-core-compact: A space that is a $k_{\omega,3}$-space and sequentially compact is core-compact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [SeqCompactSpace X] :
    TopologyByExample.CoreCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T560 _ _ hn h1 inferInstance)
-- k-omega-3-space-sigma-locally-finite-network-implies-sequential: A space that is a $k_{\omega,3}$-space and has a σ-locally finite network is sequential
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [TopologyByExample.SigmaLocallyFiniteNetwork X] :
    SequentialSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T290 _ _ h1 hn inferInstance)
-- k-omega-3-space-sigma-locally-finite-network-implies-weight-at-most-c: A space that is a $k_{\omega,3}$-space and has a σ-locally finite network has weight at most $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [TopologyByExample.SigmaLocallyFiniteNetwork X] :
    TopologyByExample.WeightAtMostContinuum X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T400 _ _ h1 inferInstance hn)
-- k-omega-3-space-sigma-space-implies-not-cardinality-2-to-c: A space that is a $k_{\omega,3}$-space and a σ-space does not have cardinality equal to $2^{\mathfrak c}$
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) (h2 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T813 _ _ hn h1 h2)
-- k-omega-3-space-simply-connected-implies-embedded-arc-connected: A space that is a $k_{\omega,3}$-space and simply connected is connected by embedded arcs
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [SimplyConnectedSpace X] :
    TopologyByExample.EmbeddedArcs.Connected X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T323 _ _ hn h1 inferInstance)
-- k-omega-3-space-ultraparacompact-implies-totally-separated: A space that is a $k_{\omega,3}$-space and ultraparacompact is totally separated
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [TopologyByExample.UltraparacompactSpace X] :
    TotallySeparatedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T815 _ _ h1 hn inferInstance)
-- k-omega-3-space-zero-set-f-space-implies-alpha-4: A space that is a $k_{\omega,3}$-space and an F-space in the zero-set sense is $\alpha_{4}$
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [TopologyByExample.ZeroSetFSpace X] :
    TopologyByExample.Alpha.Space .four X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T064 _ _ hn h1 inferInstance)
-- k-rothberger-implies-k-menger: k-Rothberger spaces are k-Menger
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .sequence X) :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    TopologyByExample.CoverGames.Wins.finite h1
-- k1-hausdorff-implies-kc-space: $k_1$-Hausdorff spaces are KC
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.KCSpace X :=
    TopologyByExample.CompactTests.k1h_kc
-- k1-hausdorff-implies-kc-square: A space that is $k_1$-Hausdorff has a KC square
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.KCSquare X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.r7_1 _ _ inferInstance hn)
-- k1-hausdorff-k1-space-implies-closed-retracts: A space that is $k_1$-Hausdorff and a $k_1$-space has closed retracts
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.KOneHausdorff X] [CompactlyCoherentSpace X] :
    TopologyByExample.ClosedRetracts X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f18_1 _ _ inferInstance inferInstance hn)
-- k1-space-submetrizable-implies-sequential: Submetrizable $k_1$-spaces are sequential
example (X : Type u) [TopologicalSpace X] [CompactlyCoherentSpace X] [TopologyByExample.SubmetrizableSpace X] :
    SequentialSpace X :=
    TopologyByExample.CompactTests.one_submetric_seq
-- k2-hausdorff-k2-space-implies-closed-retracts: A space that is $k_2$-Hausdorff and compactly generated has closed retracts
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.KTwoHausdorff X] [CompactlyGeneratedSpace X] :
    TopologyByExample.ClosedRetracts X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f19_1 _ _ inferInstance inferInstance hn)
-- k3-space-implies-k2-space: Every $k_3$-space is a $k_2$-space
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.KThree X] :
    CompactlyGeneratedSpace X :=
    TopologyByExample.CompactTests.three_two
-- kc-implies-well-filtered: KC spaces are well-filtered
example (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.wellFilteredSpace_of_kcSpace
-- kc-square-implies-kc: A space with a KC square is KC
example (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSquare X] :
    TopologyByExample.KCSpace X :=
    TopologyByExample.kcSpace_of_kcSquare
-- kleene-fixed-point-d-space: Kleene fixed-point theorem on $d$-spaces
noncomputable example := @TopologyByExample.kleene_leastFixedPoint
assert_standard_axioms TopologyByExample.kleene_leastFixedPoint
-- kolmogorov-quotient-normal: A space is normal if and only if its Kolmogorov quotient is
noncomputable example := @SeparationQuotient.normalSpace_iff
assert_standard_axioms SeparationQuotient.normalSpace_iff
-- large-continuum-implies-large-power-continuum: $\aleph_\omega\leq\mathfrak c$ implies $\aleph_\omega\leq2^{\mathfrak c}$
noncomputable example := @TopologyByExample.alephOmega_le_power_continuum_of_le_continuum
assert_standard_axioms TopologyByExample.alephOmega_le_power_continuum_of_le_continuum
-- lc-implies-lc-one: A space that is $LC$ is $LC^1$
example (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a5_3 _ _ h1 hn)
-- lc-implies-locally-path-connected: A space that is $LC$ is locally path connected
example (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) :
    LocallyPathConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a5_2 _ _ h1 hn)
-- lc-implies-semilocally-contractible: $LC$ spaces are semilocally contractible
example (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) :
    TopologyByExample.LocalHomotopy.SemiContractible (X) :=
    TopologyByExample.LocalHomotopy.semi_of_lc h1
-- lc-totally-disconnected-implies-paracompact: A space that is $LC$ and totally disconnected is paracompact
example (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [TotallyDisconnectedSpace X] :
    ParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T621 _ _ h1 hn inferInstance)
-- lc-totally-path-disconnected-implies-locally-arc-connected: A space that is $LC$ and totally path disconnected is locally arc connected
example (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.LocallyArcConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T814 _ _ h1 hn inferInstance)
-- lc-totally-path-disconnected-implies-strongly-collectionwise-normal: A space that is $LC$ and totally path disconnected is strongly collectionwise normal
example (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.StronglyCollectionwiseNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T282 _ _ h1 hn inferInstance)
-- lc-totally-path-disconnected-implies-weakly-infinite-dimensional: A space that is $LC$ and totally path disconnected is weakly infinite-dimensional
example (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.WeaklyInfiniteDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T564 _ _ h1 inferInstance hn)
-- lc-zero-dimensional-implies-embeds-in-w-group: A space that is $LC$ and zero-dimensional embeds in a topological $W$-group
example (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.EmbedsInWGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T490 _ _ hn h1 inferInstance)
-- lc-zero-dimensional-implies-metacompact: A space that is $LC$ and zero-dimensional is metacompact
example (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.MetacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T153 _ _ h1 hn inferInstance)
-- lc-zero-dimensional-implies-weakly-infinite-dimensional: A space that is $LC$ and zero-dimensional is weakly infinite-dimensional
example (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.WeaklyInfiniteDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T244 _ _ h1 hn inferInstance)
-- lindelof-countably-compact-implies-compact: Countably compact Lindelöf spaces are compact
example (X : Type u) [TopologicalSpace X] [LindelofSpace X] [CountablyCompactSpace X] :
    CompactSpace X :=
    LindelofSpace.compactSpace
-- lindelof-countably-metacompact-implies-metacompact: Lindelöf and Countably metacompact implies metacompact
example (X : Type u) [TopologicalSpace X] [LindelofSpace X] [TopologyByExample.CountablyMetacompactSpace X] :
    TopologyByExample.MetacompactSpace X :=
    TopologyByExample.metacompactSpace_of_lindelofSpace_of_countablyMetacompactSpace
-- linearly-orderable-ccc-implies-first-countable: Linearly orderable spaces with the countable chain condition are first countable
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_linearlyOrderable_of_ccc h1 h2
-- linearly-orderable-totally-disconnected-implies-totally-separated: Totally disconnected linearly orderable spaces are totally separated
example (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [TotallyDisconnectedSpace X] :
    TotallySeparatedSpace X :=
    by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact TopologyByExample.totallySeparatedSpace_of_orderTopology
-- locally-arc-connected-implies-locally-path-connected: Locally arc connected spaces are locally path connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyArcConnectedSpace X] :
    LocallyPathConnectedSpace X :=
    inferInstance
-- locally-arc-connected-less-than-continuum-implies-discrete: Locally arc-connected spaces smaller than continuum are discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyArcConnectedSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_locallyArcConnectedSpace_of_cardinalityLessThanContinuum h2
-- locally-arc-connected-t2-implies-locally-embedded-arc-connected: Locally arc connected Hausdorff spaces are locally connected by embedded arcs
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyArcConnectedSpace X] [T2Space X] :
    TopologyByExample.EmbeddedArcs.Local X :=
    TopologyByExample.EmbeddedArcs.of_local_arc
-- locally-compact-homogeneous-cdh-implies-bihomogeneous: Bihomogeneity of locally compact second-countable Hausdorff homogeneous countable dense homogeneous spaces
example (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] [TopologyByExample.CountableDenseHomogeneousSpace X] [TopologyByExample.HomogeneousSpace X] [T2Space X] [LocallyCompactSpace X] :
    TopologyByExample.BihomogeneousSpace X :=
    TopologyByExample.PolishSpaces.homogeneous_cdh_bihomogeneous
-- locally-compact-implies-weakly-locally-compact: Locally compact spaces are weakly locally compact
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.weaklyLocallyCompactSpace_of_locallyCompactSpace
-- locally-compact-locally-connected-t2-implies-compact-open-homeo-group: Locally compact locally connected Hausdorff spaces have a compact-open topological homeomorphism group
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [LocallyConnectedSpace X] [T2Space X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.HomeoGroups.locallyCompact_locallyConnected_t2_compactOpenHomeoGroup
-- locally-compact-zero-dim-second-countable-t2-homogeneous-not-discrete-characterisation: Non-discrete locally compact zero-dimensional second-countable Hausdorff homogeneous spaces
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [TopologyByExample.HomogeneousSpace X] (h6 : ¬(DiscreteTopology X)) :
    Nonempty (X ≃ₜ (ℕ → Bool)) ∨ Nonempty (X ≃ₜ ((ℕ → Bool) × ℕ)) :=
    TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete (X := X) h6
assert_standard_axioms TopologyByExample.Characterisations.locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete
-- locally-compact-zero-dimensional-group-torsion-implies-compact: Locally compact zero-dimensional topological groups with a torsion homeomorphism group are compact
example (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [TopologyByExample.TorsionHomeomorphismGroup X] :
    CompactSpace X :=
    TopologyByExample.HomeoGroups.compactSpace_of_admitsTopologicalGroupStructure_locallyCompact_zeroDimensional_torsion
-- locally-connected-embeddable-in-real-line-cdh-no-iso-implies-homogeneous: Crowded locally connected countable dense homogeneous subspaces of the real line are homogeneous
example (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.CountableDenseHomogeneousSpace X] (h4 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.PolishSpaces.locallyConnected_embeddableInRealLine_cdh_noIsolatedPoint_homogeneous h4
-- locally-connected-has-countable-dispersion-set-t1-nondegenerate-biconnected-implies-separable: Locally connected nondegenerate T1 biconnected spaces with a countable dispersion set are separable
example (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [TopologyByExample.HasCountableDispersionSet X] [T1Space X] [Nontrivial X] [TopologyByExample.BiconnectedSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.separableSpace_of_locallyConnected_hasCountableDispersionSet_t1_biconnected
-- locally-connected-zero-dimensional-implies-locally-path-connected: Locally connected, zero-dimensional spaces are locally path connected
example (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.locallyPathConnectedSpace_of_locallyConnectedSpace_of_zeroDimensionalSpace
-- locally-countable-t1-implies-gdelta-points: Locally countable T₁ spaces have $G_\delta$ points
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyCountableSpace X] [T1Space X] :
    ∀ x : X, IsGδ ({x} : Set X) :=
    TopologyByExample.gdeltaPoints_of_locallyCountable
-- locally-euclidean-half-space-implies-locally-metrizable: Every space that is locally a Euclidean half-space is locally metrizable
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable true X) :
    TopologyByExample.LocallyMetrizableSpace X :=
    TopologyByExample.LocalModels.Variable.local_metric_space h1
-- locally-euclidean-half-space-implies-weakly-locally-compact: A space that is locally a Euclidean half-space is weakly locally compact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable true X) :
    WeaklyLocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a11_2 _ _ h1 hn)
-- locally-euclidean-half-space-real-tvs-topology-implies-sigma-locally-compact: A space that is locally a Euclidean half-space and has a real TVS topology is σ-locally compact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable true X) [TopologyByExample.RealVectorTopologySpace X] :
    SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T212 _ _ h1 inferInstance hn)
-- locally-euclidean-half-space-scattered-implies-b-space: A space that is locally a Euclidean half-space and scattered is a $B$-space
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable true X) [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.BSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T631 _ _ hn h1 inferInstance)
-- locally-euclidean-real-tvs-topology-implies-sigma-locally-compact: A space that is locally Euclidean and has a real TVS topology is σ-locally compact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable false X) [TopologyByExample.RealVectorTopologySpace X] :
    SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T083 _ _ h1 inferInstance hn)
-- locally-finite-weakly-infinite-dimensional-implies-ultranormal: A space that is locally finite and weakly infinite-dimensional is ultranormal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] [TopologyByExample.WeaklyInfiniteDimensionalSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T856 _ _ inferInstance hn inferInstance)
-- locally-half-line-implies-locally-n-euclidean-half-space: A space locally modelled on the half-line has half-space charts of fixed dimension
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) :
    TopologyByExample.LocalModels.Fixed true X :=
    TopologyByExample.LocalModels.half_fixed h1
-- locally-half-line-second-countable-implies-sigma-compact: A space that is locally a Euclidean half-line and second countable is σ-compact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) [SecondCountableTopology X] :
    SigmaCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T465 _ _ h1 inferInstance hn)
-- locally-half-line-weak-hausdorff-implies-r1: A space that is locally a Euclidean half-line and weak Hausdorff is R₁
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) [TopologyByExample.WeakHausdorffSpace X] :
    R1Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T151 _ _ h1 hn inferInstance)
-- locally-hausdorff-implies-t1: Locally Hausdorff spaces are T₁
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyHausdorffSpace X] :
    T1Space X :=
    TopologyByExample.LocallyHausdorffSpace.t1
-- locally-metrizable-implies-locally-hausdorff: Locally metrizable spaces are locally Hausdorff
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyMetrizableSpace X] :
    TopologyByExample.LocallyHausdorffSpace X :=
    TopologyByExample.LocallyMetrizableSpace.locally_hausdorff
-- locally-metrizable-ultraparacompact-implies-urysohn: A space that is locally metrizable and ultraparacompact is Urysohn
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyMetrizableSpace X] [TopologyByExample.UltraparacompactSpace X] :
    T25Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T157 _ _ inferInstance inferInstance hn)
-- locally-n-euclidean-half-space-markov-rothberger-implies-hemicompact: A space that is locally an $n$-dimensional Euclidean half-space and Markov Rothberger is hemicompact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.CompactTests.Hemicompact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T681 _ _ hn h1 h2)
-- locally-n-euclidean-half-space-t2-second-countable-implies-topological-manifold-with-boundary: A Hausdorff second-countable space that is locally an n-dimensional Euclidean half-space is a topological manifold with boundary
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) [T2Space X] [SecondCountableTopology X] :
    TopologyByExample.LocalModels.Manifold true X :=
    TopologyByExample.LocalModels.manifold h1
-- locally-n-euclidean-real-tvs-topology-implies-k-menger: A space that is locally $n$-Euclidean and has a real TVS topology is k-Menger
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) [TopologyByExample.RealVectorTopologySpace X] :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T538 _ _ hn h1 inferInstance)
-- locally-n-euclidean-ultraparacompact-implies-completely-normal: A space that is locally $n$-Euclidean and ultraparacompact is completely normal
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) [TopologyByExample.UltraparacompactSpace X] :
    CompletelyNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T865 _ _ hn h1 inferInstance)
-- locally-one-euclidean-implies-not-has-isolated-point: Locally 1-Euclidean spaces have no isolated points
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X ℝ) :
    ¬(TopologyByExample.HasIsolatedPoint X) :=
    TopologyByExample.SatV3.not_hasIsolatedPoint_of_charts h1
-- locally-one-euclidean-weak-hausdorff-implies-semiregular: A space that is locally 1-Euclidean and weak Hausdorff is semiregular
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X ℝ) [TopologyByExample.WeakHausdorffSpace X] :
    TopologyByExample.SemiregularSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T775 _ _ h1 hn inferInstance)
-- locally-orderable-ultraparacompact-implies-kc-space: A space that is locally orderable and ultraparacompact is KC
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyOrderableSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.KCSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T599 _ _ hn inferInstance inferInstance)
-- locally-relatively-compact-implies-weakly-locally-compact: Locally relatively compact spaces are weakly locally compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyRelativelyCompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
-- locally-simply-connected-implies-weakly-locally-simply-connected: Locally simply connected spaces are weakly locally simply connected
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LocalSimple (X)) :
    TopologyByExample.LocalHomotopy.WeakLocalSimple (X) :=
    TopologyByExample.LocalHomotopy.weak_of_localSimple h1
-- lower-set-lindelof-iff: A lower set topology is Lindelöf iff the preorder has a countable cofinal subset
noncomputable example := @Topology.IsLowerSet.lindelofSpace_iff
assert_standard_axioms Topology.IsLowerSet.lindelofSpace_iff
-- mad-psi-pseudocompact: Maximal almost-disjoint family spaces are pseudocompact
noncomputable example := @TopologyByExample.PsiSpace.pseudocompactSpace
assert_standard_axioms TopologyByExample.PsiSpace.pseudocompactSpace
-- markov-k-menger-moore-space-implies-strongly-collectionwise-normal: A space that is Markov k-Menger and a Moore space is strongly collectionwise normal
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .current X) [TopologyByExample.Develop.Moore X] :
    TopologyByExample.StronglyCollectionwiseNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T730 _ _ h1 inferInstance hn)
-- markov-k-menger-pseudometrizable-implies-hereditarily-separable: A space that is Markov k-Menger and pseudometrizable is hereditarily separable
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .current X) [TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T618 _ _ hn h1 inferInstance)
-- markov-k-rothberger-regular-implies-strongly-paracompact: A space that is Markov k-Rothberger and regular is strongly paracompact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .current X) [RegularSpace X] :
    TopologyByExample.StronglyParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T181 _ _ h1 inferInstance hn)
-- markov-rothberger-implies-markov-menger: Markov Rothberger spaces are Markov Menger
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.CoverGames.Wins .point .fin .current X :=
    TopologyByExample.CoverGames.Wins.finite h1
-- markov-rothberger-pseudometrizable-implies-second-countable: A space that is Markov Rothberger and pseudometrizable is second countable
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .current X) [TopologicalSpace.PseudoMetrizableSpace X] :
    SecondCountableTopology X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T741 _ _ h1 inferInstance hn)
-- martins-axiom-sigma-centred-implies-p-eq-c: Martin’s axiom for $\sigma$-centred posets implies $\mathfrak{p} = \mathfrak{c}$
noncomputable example := @TopologyByExample.SetTheory.pseudoIntersectionNumber_eq_continuum_of_maSigmaCentred
assert_standard_axioms TopologyByExample.SetTheory.pseudoIntersectionNumber_eq_continuum_of_maSigmaCentred
-- mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable: Countable compact Hausdorff spaces are linearly orderable
example (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [Countable X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.CompactHausdorff.mazurkiewicz_sierpinski_countable_compact_t2
-- meagre-hausdorff-group-is-shift-meagre: A meagre Hausdorff group with continuous right translations is a product of a nowhere dense set and a countable set
noncomputable example := @TopologyByExample.DenseTranslates.exists_isNowhereDense_countable_mul_eq
assert_standard_axioms TopologyByExample.DenseTranslates.exists_isNowhereDense_countable_mul_eq
-- meagre-plane-continuum-intersections: A meagre plane set meeting every continuum
noncomputable example := @TopologyByExample.BernsteinMeagreReservoir.reservoir_properties
assert_standard_axioms TopologyByExample.BernsteinMeagreReservoir.reservoir_properties
-- menger-implies-lindelof: Menger spaces are Lindelöf
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .sequence X) :
    LindelofSpace X :=
    TopologyByExample.CoverGames.menger_lindelof h1
-- metacompact-refinement-on-open-part: Refining the topology on an open metacompact part
noncomputable example := @TopologyByExample.metacompactSpace_of_refinement_on_open_part
assert_standard_axioms TopologyByExample.metacompactSpace_of_refinement_on_open_part
-- metric-topology-plus-one-open-subset-metacompact: Making one subset of a metrizable space open preserves metacompactness
noncomputable example := @TopologyByExample.metacompactSpace_inf_generateFrom_singleton
assert_standard_axioms TopologyByExample.metacompactSpace_inf_generateFrom_singleton
-- metrizable-implies-submetrizable: Metrizable spaces are submetrizable
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.SubmetrizableSpace X :=
    TopologyByExample.SubmetrizableSpace.of_metrizableSpace
-- metrizable-implies-t2: Metrizable spaces are Hausdorff
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    T2Space X :=
    inferInstance
-- metrizable-sequentially-compact-implies-compact: Sequentially compact metrizable spaces are compact
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [SeqCompactSpace X] :
    CompactSpace X :=
    letI := TopologicalSpace.pseudoMetrizableSpaceUniformity X; haveI := TopologicalSpace.pseudoMetrizableSpaceUniformity_countably_generated X; compactSpace_iff_seqCompactSpace.mpr inferInstance
-- misra-e0-apex-identification: Continuous maps identify the apices of Misra's two-sheet space
noncomputable example := @TopologyByExample.MisraE0.apply_apex_eq
assert_standard_axioms TopologyByExample.MisraE0.apply_apex_eq
-- monotone-inverse-limit-dendrites: Monotone inverse limits of dendrites
noncomputable example := @TopologyByExample.SequentialInverseLimit.dendriteSpace
assert_standard_axioms TopologyByExample.SequentialInverseLimit.dendriteSpace
-- monotone-inverse-limit-locally-connected: Local connectedness of monotone inverse limits
noncomputable example := @TopologyByExample.SequentialInverseLimit.locallyConnectedSpace_of_monotone
assert_standard_axioms TopologyByExample.SequentialInverseLimit.locallyConnectedSpace_of_monotone
-- nested-dendrite-retractions: First-point retractions onto nested targets commute
noncomputable example := @TopologyByExample.DendriteTheory.gateMap_comp_of_subset
assert_standard_axioms TopologyByExample.DendriteTheory.gateMap_comp_of_subset
-- nlc-zero-dim-polish-nonempty-implies-group: Nonempty nowhere locally compact zero-dimensional Polish spaces admit a group structure
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologicalSpace.SeparableSpace X] [ZeroDimensionalSpace X] [TopologyByExample.NowhereLocallyCompactSpace X] [Nonempty X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.PolishSpaces.nowhereLocallyCompact_zeroDimensional_polish_admitsTopologicalGroupStructure
-- no-greatest-element-not-compact: A linearly ordered space without a greatest element is not compact
noncomputable example := @TopologyByExample.not_compactSpace_of_noMaxOrder
assert_standard_axioms TopologyByExample.not_compactSpace_of_noMaxOrder
-- noetherian-c-space-t0-implies-b-space: Noetherian T₀ $C$-spaces are $B$-spaces
example (X : Type u) [TopologicalSpace X] [T0Space X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.CSpace X] :
    TopologyByExample.BSpace X :=
    TopologyByExample.bSpace_of_noetherian_of_cSpace
-- noetherian-first-countable-d-space-implies-countable: First countable Noetherian $d$-spaces are countable
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.DSpace X] [FirstCountableTopology X] :
    Countable X :=
    TopologyByExample.OpenProblems.Solutions.TbeOp5147.countable_of_noetherian_of_dSpace_of_firstCountable
-- noetherian-has-countable-dispersion-set-implies-countable: Noetherian spaces with a countable dispersion set are countable
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.HasCountableDispersionSet X] :
    Countable X :=
    TopologyByExample.HasCountableDispersionSet.countable_of_noetherianSpace
-- noetherian-implies-compact: Noetherian spaces are compact
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    CompactSpace X :=
    inferInstance
-- noetherian-implies-locally-connected: Every Noetherian space is locally connected
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    LocallyConnectedSpace X :=
    TopologyByExample.SizeTwoGapResolutions.locallyConnectedSpace_of_noetherian
-- noetherian-kc-implies-finite: Noetherian KC spaces are finite
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.KCSpace X] :
    Finite X :=
    TopologyByExample.finite_of_noetherian_of_kcSpace
-- noetherian-scattered-implies-finite: Scattered Noetherian spaces are finite
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.ScatteredSpace X] :
    Finite X :=
    TopologyByExample.NoetherianValues.finite_of_scattered
-- noetherian-t-d-d-space-first-countable-implies-countable: Noetherian $T_D$ d-spaces that are first-countable are countable
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.TDSpace X] [TopologyByExample.DSpace X] [FirstCountableTopology X] :
    Countable X :=
    TopologyByExample.countable_of_noetherian_of_tdSpace_of_dSpace_of_firstCountable
-- noetherian-well-filtered-implies-quasi-sober: Noetherian well-filtered spaces are quasi-sober
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.WellFilteredSpace X] :
    QuasiSober X :=
    TopologyByExample.noetherian_wellFiltered_quasiSober
-- non-countably-compact-t1-closed-discrete-naturals: Closed discrete naturals in a non-countably-compact T₁ space
noncomputable example := @TopologyByExample.exists_isClosedEmbedding_nat_of_not_countablyCompact
assert_standard_axioms TopologyByExample.exists_isClosedEmbedding_nat_of_not_countablyCompact
-- non-normal-subspace-not-completely-normal: A space with a subspace that is not normal is not completely normal
noncomputable example := @TopologyByExample.not_completelyNormalSpace_of_isInducing
assert_standard_axioms TopologyByExample.not_completelyNormalSpace_of_isInducing
-- nondegenerate-implies-not-subsingleton: Nondegenerate spaces do not have at most one point
example (X : Type u) [TopologicalSpace X] [Nontrivial X] :
    ¬(Subsingleton X) :=
    not_subsingleton_iff_nontrivial.2 inferInstance
-- nondiscrete-frechet-urysohn-nontrivial-sequence: A nondiscrete Fréchet–Urysohn space has a nontrivial convergent sequence
noncomputable example := @TopologyByExample.exists_tendsto_ne_of_not_discreteTopology
assert_standard_axioms TopologyByExample.exists_tendsto_ne_of_not_discreteTopology
-- normal-closed-zero-dimensional-cover: Countable closed covers by Lindelöf zero-dimensional spaces
noncomputable example := @TopologyByExample.PolishSpaces.weaklyInfiniteDimensional_of_closed_cover
assert_standard_axioms TopologyByExample.PolishSpaces.weaklyInfiniteDimensional_of_closed_cover
-- normal-connected-locally-arc-connected-implies-arc-connected: Normal connected locally arc-connected spaces are arc connected
example (X : Type u) [TopologicalSpace X] [NormalSpace X] [PreconnectedSpace X] [TopologyByExample.LocallyArcConnectedSpace X] :
    TopologyByExample.ArcConnectedSpace X :=
    TopologyByExample.arcConnectedSpace_of_normal_preconnected_locallyArcConnected
-- normal-finite-dimensional-implies-weakly-infinite-dimensional: Normal finite-dimensional spaces are weakly infinite-dimensional
example (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.FiniteDimensionalSpace X] :
    TopologyByExample.WeaklyInfiniteDimensionalSpace X :=
    TopologyByExample.PolishSpaces.weaklyInfiniteDimensional_of_normal_finiteDimensional
-- normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional: Normal Hausdorff sigma-compact totally disconnected spaces are zero-dimensional
example (X : Type u) [TopologicalSpace X] [NormalSpace X] [T2Space X] [SigmaCompactSpace X] [TotallyDisconnectedSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.SigmaCompactSeparation.zeroDimensionalSpace_of_sigmaCompactSpace
-- normal-implies-pseudonormal: Normal spaces are pseudonormal
example (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal
-- normal-locally-finite-closed-cover: Normality from a locally finite closed cover
noncomputable example := @TopologyByExample.normalSpace_of_locallyFinite_closed_cover
assert_standard_axioms TopologyByExample.normalSpace_of_locallyFinite_closed_cover
-- normal-p-space-implies-dim-at-most-one: Normal P-spaces have dimension at most one
example (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.PSpace X] :
    TopologyByExample.DimAtMostOneSpace X :=
    TopologyByExample.PolishSpaces.dimAtMostOne_of_normal_pSpace
-- normal-paracompact-implies-fully-t4: Normal paracompact spaces are fully T₄
example (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace
-- normal-pseudocompact-implies-limit-point-compact: Normal pseudocompact spaces are limit point compact
example (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.PseudocompactSpace X] :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.limitPointCompact_of_normalSpace_of_pseudocompactSpace
-- normal-r0-implies-completely-regular: Normal R₀ spaces are completely regular
example (X : Type u) [TopologicalSpace X] [NormalSpace X] [R0Space X] :
    CompletelyRegularSpace X :=
    inferInstance
-- not-abelian-homeomorphism-group-countable-sets-closed-implies-not-euler-characteristic-zero: A space that does not have an abelian homeomorphism group and has all countable subsets closed does not have vanishing Euler characteristic
example (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.AbelianHomeomorphismGroup X)) [TopologyByExample.CountableSetsClosed X] :
    ¬(TopologyByExample.EulerCharacteristicZeroSpace X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T802 _ _ h1 inferInstance hn)
-- not-ch-cardinality-aleph-one-implies-cardinality-less-than-c: Under failure of CH, a space that has cardinality equal to $\aleph_1$ has cardinality less than $\mathfrak{c}$
example (a1 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph 1) :
    Cardinal.mk X < Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.m3_1 _ a1 h1 hn)
-- not-ch-cardinality-aleph-one-t2-implies-abelian-fundamental-group: Under failure of CH, a space that has cardinality equal to $\aleph_1$ and is Hausdorff has an abelian fundamental group
example (a1 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph 1) [T2Space X] :
    TopologyByExample.AbelianFundamentalGroupSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T005 _ _ a1 hn h1 inferInstance)
-- not-ch-cardinality-aleph-one-t2-implies-semilocally-simply-connected: Under failure of CH, a space that has cardinality equal to $\aleph_1$ and is Hausdorff is semilocally simply connected
example (a1 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph 1) [T2Space X] :
    TopologyByExample.LocalHomotopy.SemiSimple (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T008 _ _ a1 h1 hn inferInstance)
-- not-ch-topological-manifold-with-boundary-implies-not-cardinality-aleph-one: Under failure of CH, a space that is a topological manifold with boundary does not have cardinality equal to $\aleph_1$
example (a1 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold true X) :
    ¬(Cardinal.mk X = Cardinal.aleph 1) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.m2_1 _ _ a1 h1 hn)
-- not-completely-regular-ultraparacompact-implies-not-strongly-2-homogeneous: A space that is not completely regular and is ultraparacompact is not strongly 2-homogeneous
example (X : Type u) [TopologicalSpace X] (h1 : ¬(CompletelyRegularSpace X)) [TopologyByExample.UltraparacompactSpace X] :
    ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T483 _ _ h1 hn inferInstance)
-- not-connected-uniquely-homogeneous-implies-omega-rothberger: A space that is not connected and is uniquely homogeneous is ω-Rothberger
example (X : Type u) [TopologicalSpace X] (h1 : ¬(PreconnectedSpace X)) [TopologyByExample.UniquelyHomogeneousSpace X] :
    TopologyByExample.CoverGames.Wins .omega .one .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T390 _ _ h1 hn inferInstance)
-- not-dispersion-free-weakly-contractible-implies-pseudocompact: A space that has a dispersion point and is weakly contractible is pseudocompact
example (X : Type u) [TopologicalSpace X] (h1 : ¬(¬ TopologyByExample.HasDispersionPoint X)) (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.PseudocompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T511 _ _ h1 hn h2)
-- not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete: T₁ spaces with no nontrivial convergent sequence are sequentially discrete
example (X : Type u) [TopologicalSpace X] [T1Space X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    TopologyByExample.CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete h2
-- not-locally-compact-embeddable-in-real-line-cdh-polish-implies-linearly-orderable: Non-locally-compact countable dense homogeneous Polish subspaces of the real line are linearly orderable
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.CountableDenseHomogeneousSpace X] (h4 : ¬(LocallyCompactSpace X)) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.PolishSpaces.not_locallyCompact_embeddableInRealLine_cdh_polish_linearlyOrderable h4
-- not-t1-biconnected-not-dispersion-implies-completely-normal: Non-T₁ dispersion-free biconnected spaces are completely normal
example (X : Type u) [TopologicalSpace X] (h1 : ¬(T1Space X)) [TopologyByExample.BiconnectedSpace X] (h3 : ¬(TopologyByExample.HasDispersionPoint X)) :
    CompletelyNormalSpace X :=
    TopologyByExample.completelyNormalSpace_of_not_t1_biconnected_not_dispersion h1 h3
-- not-two-pow-aleph-one-eq-c-corson-ccc-completely-normal-implies-perfectly-normal: Under $2^{\aleph_1} > \mathfrak{c}$, completely normal ccc Corson compacta are perfectly normal
noncomputable example := @TopologyByExample.CompactHausdorff.not_two_pow_aleph_one_eq_c_corson_ccc_completelyNormal_perfectlyNormal
assert_standard_axioms TopologyByExample.CompactHausdorff.not_two_pow_aleph_one_eq_c_corson_ccc_completelyNormal_perfectlyNormal
-- not-two-pow-aleph-one-eq-c-separable-scattered-completely-normal-implies-hereditarily-separable: Under $2^{\aleph_1} > \mathfrak{c}$, separable scattered completely normal spaces are hereditarily separable
noncomputable example := @TopologyByExample.CompactHausdorff.separable_scattered_completelyNormal_hereditarilySeparable_of_not_two_pow_aleph_one_eq_c
assert_standard_axioms TopologyByExample.CompactHausdorff.separable_scattered_completelyNormal_hereditarilySeparable_of_not_two_pow_aleph_one_eq_c
-- oca-compact-t2-separable-completely-normal-countably-tight: Under $\mathsf{OCA}$, separable completely normal compact Hausdorff spaces are countably tight
noncomputable example := @TopologyByExample.CompactHausdorff.oca_compact_t2_separable_completelyNormal_countablyTight
assert_standard_axioms TopologyByExample.CompactHausdorff.oca_compact_t2_separable_completelyNormal_countablyTight
-- omega-lindelof-implies-lindelof: A space that is ω-Lindelöf is Lindelöf
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.CountableSubcover .omega X) :
    LindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k2_2 _ _ h1 hn)
-- omega-rothberger-rationally-acyclic-implies-strongly-connected: A space that is ω-Rothberger and rationally acyclic is strongly connected
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) [TopologyByExample.RationallyAcyclicSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T161 _ _ h1 inferInstance hn)
-- omega-selection-finite-powers: Omega selection and Rothberger finite powers
noncomputable example := @TopologyByExample.SelectionPrinciples.rothberger_finite_power_of_sOne_omega_omega
assert_standard_axioms TopologyByExample.SelectionPrinciples.rothberger_finite_power_of_sOne_omega_omega
-- one-non-isolated-point-scattered: A space in which every point but one is isolated is scattered
noncomputable example := @TopologyByExample.scatteredSpace_of_forall_ne_isOpen_singleton
assert_standard_axioms TopologyByExample.scatteredSpace_of_forall_ne_isOpen_singleton
-- one-point-compactification-cardinality-at-most-2-to-c: A one-point compactification has cardinality at most $2^{\mathfrak{c}}$ iff the original space does
example (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk (OnePoint X) ≤ 2 ^ Cardinal.continuum) ↔ (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.CoreCardinalityTransfers.cardinalityAtMostTwoToContinuum_onePoint_iff
-- one-point-compactification-cardinality-c: A one-point compactification preserves continuum cardinality
example (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.continuum) :
    Cardinal.mk (OnePoint X) = Cardinal.continuum :=
    TopologyByExample.ExactCardinalityTransfers.onePoint h1
-- one-point-compactification-countable-chain-condition: A one-point compactification satisfies the countable chain condition iff the space does
example (X : Type u) [TopologicalSpace X] :
    (∀ S : Set (Set (OnePoint X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.ccc_onePoint_iff
-- one-point-compactification-countable: A one-point compactification is countable iff the space is
example (X : Type u) [TopologicalSpace X] :
    (Countable (OnePoint X)) ↔ (Countable X) :=
    TopologyByExample.countable_onePoint_iff
-- one-point-compactification-dim-at-most-one: One-point compactifications preserve covering dimension at most one
example (X : Type u) [TopologicalSpace X] :
    ((T2Space X) → (WeaklyLocallyCompactSpace X) → (TopologyByExample.DimAtMostOneSpace X) → (TopologyByExample.DimAtMostOneSpace (OnePoint X))) :=
    fun ht2 hlc hdim ↦ by let := ht2; let := hlc; let := hdim; exact TopologyByExample.PolishSpaces.onePoint_dimAtMostOne
-- one-point-compactification-dispersion-point: A connected one-point compactification of a totally disconnected space has a dispersion point
example (X : Type u) [TopologicalSpace X] :
    ((PreconnectedSpace (OnePoint X)) → (TotallyDisconnectedSpace X) → (TopologyByExample.HasDispersionPoint (OnePoint X))) :=
    fun _ _ ↦ TopologyByExample.hasDispersionPoint_onePoint
-- one-point-compactification-finite: A one-point compactification is finite iff the space is
example (X : Type u) [TopologicalSpace X] :
    (Finite (OnePoint X)) ↔ (Finite X) :=
    TopologyByExample.OnePoint.finite_iff
-- one-point-compactification-first-countable-orbits: A failure of first countability fixes the point at infinity
example (X : Type u) [TopologicalSpace X] :
    ((FirstCountableTopology X) → (FirstCountableTopology (OnePoint X)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (OnePoint X))) ∧ ((FirstCountableTopology X) → (TopologyByExample.OpenOrbitsSpace (OnePoint X)) → (FirstCountableTopology (OnePoint X))) :=
    ⟨fun _ ↦ or_iff_not_imp_left.mpr TopologyByExample.onePoint_hfpp, fun _ h ↦ by_contra fun hn ↦ TopologyByExample.onePoint_not_openOrbits hn h⟩
-- one-point-compactification-has-closed-point: One-point compactification preserves having a closed point
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint (OnePoint X))) :=
    TopologyByExample.onePoint_hasClosedPoint
-- one-point-compactification-has-countable-dispersion-set-reflection: Countable dispersion sets and one-point compactifications
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasCountableDispersionSet (OnePoint X)) → (TopologyByExample.HasCountableDispersionSet X)) :=
    TopologyByExample.OnePointTransfers.dispersion_transfer
-- one-point-compactification-hereditarily-lindelof: The hereditary Lindelöf property and one-point compactifications
example (X : Type u) [TopologicalSpace X] :
    ((HereditarilyLindelofSpace X) → (HereditarilyLindelofSpace (OnePoint X))) :=
    TopologyByExample.OnePointTransfers.lindelof_transfer
-- one-point-compactification-hyperconnected: If a one-point compactification is hyperconnected, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((PreirreducibleSpace (OnePoint X)) → (PreirreducibleSpace X)) :=
    fun _ ↦ TopologyByExample.CoreOnePointTransfers.preirreducibleSpace_of_onePoint
-- one-point-compactification-kc-space: If a one-point compactification is KC, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.KCSpace (OnePoint X)) → (TopologyByExample.KCSpace X)) :=
    fun _ ↦ TopologyByExample.CoreOnePointTransfers.kcSpace_of_onePoint
-- one-point-compactification-normal: The one-point compactification of a T₁ space is normal iff the space is Hausdorff and weakly locally compact
example (X : Type u) [TopologicalSpace X] :
    ((T1Space X) → (NormalSpace (OnePoint X)) → (T2Space X)) ∧ ((T1Space X) → (NormalSpace (OnePoint X)) → (WeaklyLocallyCompactSpace X)) ∧ ((T2Space X) → (WeaklyLocallyCompactSpace X) → (NormalSpace (OnePoint X))) :=
    ⟨fun _ h ↦ (TopologyByExample.normalSpace_onePoint_iff.1 h).1, fun _ h ↦ (TopologyByExample.normalSpace_onePoint_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.normalSpace_onePoint_iff.2 ⟨h₁, h₂⟩⟩
-- one-point-compactification-not-hereditarily-paracompact: The one-point compactification of a non-paracompact space is not hereditarily paracompact
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HereditarilyParacompactSpace (OnePoint X)) → (ParacompactSpace X)) :=
    fun hHP ↦ Classical.byContradiction fun hP ↦ TopologyByExample.CompactHausdorff.onePoint_not_hereditarilyParacompact_of_not_paracompact hP hHP
-- one-point-compactification-polish-clauses: Polish properties of one-point compactifications
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.NowhereLocallyCompactSpace (OnePoint X)) → False) ∧ ((TopologyByExample.HasCountableDispersionSet X) → (TopologyByExample.HasCountableDispersionSet (OnePoint X))) ∧ ((TopologyByExample.CountableDimensionalSpace X) → (TopologyByExample.CountableDimensionalSpace (OnePoint X))) ∧ ((DiscreteTopology X) → (Countable X) → (TopologyByExample.EmbeddableInRealLine (OnePoint X))) :=
    ⟨TopologyByExample.PolishSpaces.onePoint_not_nowhereLocallyCompact, fun h ↦ by let := h; exact TopologyByExample.PolishSpaces.onePoint_hasCountableDispersionSet, fun h ↦ by let := h; exact TopologyByExample.PolishSpaces.onePoint_countableDimensional, fun h1 h2 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.onePoint_embeddableInRealLine_of_discrete_countable⟩
-- one-point-compactification-real-tvs-locally-embedded-arc-connected: One-point compactification of a non-locally-compact Hausdorff real TVS is locally connected by embedded arcs
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.RealVectorTopologySpace X) → (T2Space X) → (LocallyCompactSpace X) ∨ (TopologyByExample.EmbeddedArcs.Local (OnePoint X))) :=
    fun h1 h2 ↦ by let := h1; let := h2; exact or_iff_not_imp_left.mpr TopologyByExample.SatW1.locallyEmbeddedArcConnected_onePoint_of_realVectorTopologySpace
-- one-point-compactification-reflects-coherent: A coherent one-point compactification has a coherent base space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.CoherentSpace (OnePoint X)) → (TopologyByExample.CoherentSpace X)) :=
    TopologyByExample.coherentSpace_of_onePoint
-- one-point-compactification-second-category: One-point compactification preserves being of second category
example (X : Type u) [TopologicalSpace X] :
    ((¬ IsMeagre (Set.univ : Set X)) → (¬ IsMeagre (Set.univ : Set (OnePoint X)))) :=
    TopologyByExample.CoreOnePointTransfers.secondCategory_onePoint
-- one-point-compactification-semiregular: If a one-point compactification is semiregular, so is the space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.SemiregularSpace (OnePoint X)) → (TopologyByExample.SemiregularSpace X)) :=
    fun _ ↦ TopologyByExample.CoreOnePointTransfers.semiregularSpace_of_onePoint
-- one-point-compactification-sequential-kc: The one-point compactification of a sequential KC space is KC
example (X : Type u) [TopologicalSpace X] :
    ((SequentialSpace X) → (TopologyByExample.KCSpace X) → (TopologyByExample.KCSpace (OnePoint X))) :=
    fun h k ↦ @TopologyByExample.kcSpace_onePoint_of_sequential X _ h k
-- one-point-compactification-urysohn: A one-point compactification is Urysohn iff the space is Hausdorff and weakly locally compact
example (X : Type u) [TopologicalSpace X] :
    ((T25Space (OnePoint X)) → (T2Space X)) ∧ ((T25Space (OnePoint X)) → (WeaklyLocallyCompactSpace X)) ∧ ((T2Space X) → (WeaklyLocallyCompactSpace X) → (T25Space (OnePoint X))) :=
    ⟨fun h ↦ (TopologyByExample.t25Space_onePoint_iff.1 h).1, fun h ↦ (TopologyByExample.t25Space_onePoint_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.t25Space_onePoint_iff.2 ⟨h₁, h₂⟩⟩
-- one-point-compactification-weight-at-most-c-reflection: One-point compactifications reflect weight at most the continuum
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.WeightAtMostContinuum (OnePoint X)) → (TopologyByExample.WeightAtMostContinuum X)) :=
    fun _ ↦ TopologyByExample.OnePointTransfers.weight_reflect
-- open-components-stone-space-implies-toronto: A space that has open components and is a Stone space is Toronto
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenComponents (X)) (h2 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    TopologyByExample.TorontoSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T082 _ _ h1 h2 hn)
-- open-components-ultrametrizable-implies-locally-compact: A space that has open components and is ultrametrizable is locally compact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenComponents (X)) [TopologyByExample.UltrametrizableSpace X] :
    LocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T607 _ _ hn h1 inferInstance)
-- open-extension-alexandrov: An open extension is Alexandrov iff the space is
example (X : Type u) [TopologicalSpace X] :
    (AlexandrovDiscrete (TopologyByExample.OpenExtension X)) ↔ (AlexandrovDiscrete X) :=
    TopologyByExample.OpenExtension.alexandrovDiscrete_iff
-- open-extension-compact-open-basis: An open extension is prespectral iff the space is
example (X : Type u) [TopologicalSpace X] :
    (PrespectralSpace (TopologyByExample.OpenExtension X)) ↔ (PrespectralSpace X) :=
    TopologyByExample.OpenExtension.prespectralSpace_iff
-- open-extension-compact: An open extension is compact
example (X : Type u) [TopologicalSpace X] :
    ((CompactSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.instCompactSpace
-- open-extension-countable-chain-condition: An open extension satisfies the countable chain condition iff the space does
example (X : Type u) [TopologicalSpace X] :
    (∀ S : Set (Set (TopologyByExample.OpenExtension X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.OpenExtension.countableChainCondition_iff
-- open-extension-extremally-disconnected: An open extension is extremally disconnected iff the space is hyperconnected
example (X : Type u) [TopologicalSpace X] :
    ((ExtremallyDisconnected (TopologyByExample.OpenExtension X)) → (PreirreducibleSpace X)) ∧ ((PreirreducibleSpace X) → (ExtremallyDisconnected (TopologyByExample.OpenExtension X))) :=
    ⟨TopologyByExample.OpenExtension.extremallyDisconnected_iff.1, TopologyByExample.OpenExtension.extremallyDisconnected_iff.2⟩
-- open-extension-finite: An open extension is finite iff the space is
example (X : Type u) [TopologicalSpace X] :
    (Finite (TopologyByExample.OpenExtension X)) ↔ (Finite X) :=
    TopologyByExample.OpenExtension.finite_iff
-- open-extension-finitely-many-orbits: An open extension has finitely many orbits iff the space does
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace X) :=
    TopologyByExample.HomeoGroups.openExtension_finitelyManyOrbits_iff
-- open-extension-frechet-urysohn-reflects: An open extension reflects the Fréchet–Urysohn property
example (X : Type u) [TopologicalSpace X] :
    ((FrechetUrysohnSpace (TopologyByExample.OpenExtension X)) → (FrechetUrysohnSpace X)) :=
    TopologyByExample.openExtension_frechetUrysohn_reflects
-- open-extension-has-closed-point: Open extensions have a closed point
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.hasClosedPoint_openExtension
-- open-extension-has-countable-dispersion-set: Countable dispersion sets and open extensions
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasCountableDispersionSet (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.HasCountableDispersionSet X) :=
    TopologyByExample.OpenExtension.dispersion_transfer
-- open-extension-hfpp: Every open extension has the homeomorphism fixed-point property
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.HomeoGroups.openExtension_hfpp
-- open-extension-locally-path-connected: An open extension is locally path connected iff the space is
example (X : Type u) [TopologicalSpace X] :
    (LocallyPathConnectedSpace (TopologyByExample.OpenExtension X)) ↔ (LocallyPathConnectedSpace X) :=
    TopologyByExample.OpenExtension.locallyPathConnectedSpace_iff
-- open-extension-not-discrete: The open extension of a nonempty space is not discrete
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((DiscreteTopology (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_discreteTopology
-- open-extension-not-functionally-hausdorff: The open extension of a nonempty space is not functionally Hausdorff
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_functionallyHausdorffSpace
-- open-extension-not-kc-space: The open extension of a nonempty space is not KC
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.KCSpace (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_kcSpace
-- open-extension-not-metrizable: The open extension of a nonempty space is not metrizable
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_metrizableSpace
-- open-extension-not-regular: The open extension of a nonempty space is not regular
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((RegularSpace (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_regularSpace
-- open-extension-not-sequentially-discrete: The open extension of a nonempty space is not sequentially discrete
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_sequentiallyDiscreteSpace
-- open-extension-not-totally-disconnected: The open extension of a nonempty space is not totally disconnected
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TotallyDisconnectedSpace (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_totallyDisconnectedSpace
-- open-extension-not-totally-path-disconnected: The open extension of a nonempty space is not totally path disconnected
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_totallyPathDisconnectedSpace
-- open-extension-open-subspace: A space is an open subspace of its open extension
noncomputable example := @TopologyByExample.OpenExtension.isOpenEmbedding_some
assert_standard_axioms TopologyByExample.OpenExtension.isOpenEmbedding_some
-- open-extension-pseudocompact: An open extension is pseudocompact
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.PseudocompactSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.pseudocompactSpace
-- open-extension-second-countable: An open extension is second countable iff the space is
example (X : Type u) [TopologicalSpace X] :
    (SecondCountableTopology (TopologyByExample.OpenExtension X)) ↔ (SecondCountableTopology X) :=
    TopologyByExample.OpenExtension.secondCountableTopology_iff
-- open-extension-semiregular: The open extension of a regular space that is not hyperconnected is semiregular
example (X : Type u) [TopologicalSpace X] :
    ((RegularSpace X) → (PreirreducibleSpace X) ∨ (TopologyByExample.SemiregularSpace (TopologyByExample.OpenExtension X))) :=
    fun _ ↦ or_iff_not_imp_left.2 TopologyByExample.OpenExtension.semiregularSpace_of_not_preirreducibleSpace
-- open-extension-separable: An open extension is separable iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension X)) ↔ (TopologicalSpace.SeparableSpace X) :=
    TopologyByExample.OpenExtension.separableSpace_iff
-- open-extension-small-cardinalities: Three and four points in an open extension
example (X : Type u) [TopologicalSpace X] :
    ((Subsingleton X) ∨ (3 ≤ Cardinal.mk (TopologyByExample.OpenExtension X))) ∧ ((4 ≤ Cardinal.mk (TopologyByExample.OpenExtension X)) → (3 ≤ Cardinal.mk X)) ∧ ((3 ≤ Cardinal.mk X) → (4 ≤ Cardinal.mk (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.SmallCardinalities.extension (X := X)
-- open-extension-sober: An open extension is sober iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.SoberSpace X) :=
    TopologyByExample.OpenExtension.soberSpace_iff
-- open-extension-t-d: An open extension is $T_D$ iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.TDSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.TDSpace X) :=
    TopologyByExample.OpenExtension.tdSpace_iff
-- open-extension-t1-fixed-point-property: The open extension of a T₁ space has the fixed-point property
example (X : Type u) [TopologicalSpace X] :
    ((T1Space X) → (TopologyByExample.FixedPointProperty (TopologyByExample.OpenExtension X))) :=
    fun h ↦ let _ := h; TopologyByExample.OpenExtension.fixedPointProperty
-- open-extension-well-filtered: An open extension is well-filtered iff the space is
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.WellFilteredSpace X) :=
    TopologyByExample.OpenExtension.wellFilteredSpace_iff
-- open-image-weakly-locally-compact: Weak local compactness passes to open continuous images
noncomputable example := @IsOpenQuotientMap.weaklyLocallyCompactSpace
assert_standard_axioms IsOpenQuotientMap.weaklyLocallyCompactSpace
-- open-orbits-clopen-localisation: Localising a homeomorphism to a clopen neighbourhood
noncomputable example := @TopologyByExample.HomeoGroups.localize_clopen
assert_standard_axioms TopologyByExample.HomeoGroups.localize_clopen
-- open-orbits-torsion-implies-r0: Open orbits and a torsion homeomorphism group imply R₀
example (X : Type u) [TopologicalSpace X] [TopologyByExample.OpenOrbitsSpace X] [TopologyByExample.TorsionHomeomorphismGroup X] :
    R0Space X :=
    TopologyByExample.r0Space_of_openOrbits_torsion
-- open-path-components-sequentially-discrete-implies-collectionwise-hausdorff: A space that has open path components and is sequentially discrete is collectionwise Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.CollectionwiseHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T359 _ _ hn h1 inferInstance)
-- open-path-components-sequentially-discrete-implies-cozero-complemented: A space that has open path components and is sequentially discrete is cozero complemented
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.CozeroComplementedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T351 _ _ hn h1 inferInstance)
-- open-path-components-sequentially-discrete-implies-submetacompact: A space that has open path components and is sequentially discrete is submetacompact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.SubmetacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T373 _ _ h1 inferInstance hn)
-- open-path-components-totally-separated-implies-open-orbits: A space that has open path components and is totally separated has open homeomorphism orbits
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    TopologyByExample.OpenOrbitsSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T265 _ _ hn h1 inferInstance)
-- open-path-components-totally-separated-implies-pseudoradial: A space that has open path components and is totally separated is pseudoradial
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    TopologyByExample.RadialMore.Pseudo X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T541 _ _ h1 hn inferInstance)
-- open-path-components-ultrametrizable-implies-scott: A space that has open path components and is ultrametrizable has the Scott topology
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TopologyByExample.UltrametrizableSpace X] :
    TopologyByExample.ScottTopologySpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T141 _ _ h1 hn inferInstance)
-- orbit-obstruction-compact-open-homeo-group: An orbit escaping compact sets obstructs continuity of composition
noncomputable example := @TopologyByExample.HomeoGroups.not_compactOpenHomeoGroup_of_escaping_orbit
assert_standard_axioms TopologyByExample.HomeoGroups.not_compactOpenHomeoGroup_of_escaping_orbit
-- ordered-countable-bounded-not-weakly-lindelof: An order without a greatest element in which countable sets are bounded above
noncomputable example := @TopologyByExample.WeaklyLindelofSpace.not_of_bounded
assert_standard_axioms TopologyByExample.WeaklyLindelofSpace.not_of_bounded
-- ordinal-space-implies-linearly-orderable: Every ordinal space is linearly orderable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.orderable_of_ordinal
-- p-point-weak-p-point: P-points are weak P-points
noncomputable example := @TopologyByExample.SpecialPoints.IsPPoint.isWeakPPoint
assert_standard_axioms TopologyByExample.SpecialPoints.IsPPoint.isWeakPPoint
-- p-space-countable-closed: Countable subsets of T1 P-spaces are closed
noncomputable example := @TopologyByExample.PSpace.isClosed_of_countable
assert_standard_axioms TopologyByExample.PSpace.isClosed_of_countable
-- p-space-first-countable-discrete: First-countable T1 P-spaces are discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [FirstCountableTopology X] [T1Space X] :
    DiscreteTopology X :=
    TopologyByExample.PSpace.discreteTopology
-- p-space-gdelta-points-implies-discrete: P-spaces with $G_\delta$ points are discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] (h2 : ∀ x : X, IsGδ ({x} : Set X)) :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_pSpace_of_gdeltaPoints h2
-- p-space-lindelof-product: A Lindelöf P-space times a Lindelöf space is Lindelöf
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.PSpace X) → (LindelofSpace X) → (LindelofSpace Y) → (LindelofSpace (X × Y))) :=
    fun _ _ _ ↦ TopologyByExample.PSpace.lindelofSpace_prod
-- p-space-neighbourhood-intersections: P-spaces and countable intersections of neighbourhoods
noncomputable example := @TopologyByExample.pSpace_iff_countableInterFilter_nhds
assert_standard_axioms TopologyByExample.pSpace_iff_countableInterFilter_nhds
-- p-space-open-fibres: Continuous maps from P-spaces have open fibres in first-countable T1 targets
noncomputable example := @TopologyByExample.PSpace.isOpen_fiber
assert_standard_axioms TopologyByExample.PSpace.isOpen_fiber
-- p-space-quotient: Quotient images of P-spaces are P-spaces
noncomputable example := @TopologyByExample.PSpace.of_isQuotientMap
assert_standard_axioms TopologyByExample.PSpace.of_isQuotientMap
-- p-space-regular-zero-dimensional: Regular P-spaces are zero-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [RegularSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.PSpace.zeroDimensionalSpace
-- p-space-totally-path-disconnected-implies-k2-hausdorff: A space that is a P-space and totally path disconnected is $k_2$-Hausdorff
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.CompactTests.KTwoHausdorff X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T133 _ _ hn inferInstance inferInstance)
-- paracompact-dense-compact-subset: Paracompact spaces with dense compact subsets are compact
noncomputable example := @TopologyByExample.compactSpace_of_dense_compact
assert_standard_axioms TopologyByExample.compactSpace_of_dense_compact
-- paracompact-t2-implies-dieudonne-complete: Paracompact Hausdorff spaces are Dieudonné complete
example (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] :
    TopologyByExample.DieudonneCompleteSpace X :=
    TopologyByExample.SatC.dieudonneComplete_of_paracompact_t2
-- partition-topology-rigid-implies-k-menger: A space that is a partition space and rigid is k-Menger
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PartitionTopologySpace X] [TopologyByExample.RigidSpace X] :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T835 _ _ hn inferInstance inferInstance)
-- partition-topology-weakly-contractible-implies-bihomogeneous: A space that is a partition space and weakly contractible is bihomogeneous
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PartitionTopologySpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.BihomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T506 _ _ hn inferInstance h2)
-- partition-topology-weakly-contractible-implies-finitely-many-open-sets: A space that is a partition space and weakly contractible has finitely many open sets
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PartitionTopologySpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    Finite (TopologicalSpace.Opens X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T230 _ _ hn inferInstance h2)
-- patch-topology-stably-compact: Patch topology of a stably compact space is compact Hausdorff
noncomputable example := @TopologyByExample.patchTopology_compact_t2
assert_standard_axioms TopologyByExample.patchTopology_compact_t2
-- path-connected-dispersion-point-dichotomy: Neighbourhood dichotomy at a dispersion point
noncomputable example := @TopologyByExample.dispersion_specialization_dichotomy
assert_standard_axioms TopologyByExample.dispersion_specialization_dichotomy
-- path-connected-implies-connected: Path connected spaces are connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    PreconnectedSpace X :=
    inferInstance
-- path-connected-implies-open-path-components: Path connected spaces have open path components
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    TopologyByExample.LocalHomotopy.OpenPathComponents (X) :=
    TopologyByExample.LocalHomotopy.paths_of_connected
-- path-connected-implies-sigma-connected: Path connected spaces are σ-connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    TopologyByExample.RadialMore.SigmaConnected X :=
    TopologyByExample.RadialMore.path
-- path-connected-scattered-implies-strongly-connected: Path-connected scattered spaces are strongly connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_pathPreconnectedSpace_scatteredSpace
-- pathless-cone-completely-normal-reflection: Completely normal uniform cones with lexicographic height have completely normal bases
example (X : Type u) [TopologicalSpace X] :
    ((CompletelyNormalSpace (TopologyByExample.PathlessCone X)) → (CompletelyNormalSpace X)) :=
    fun _ ↦ TopologyByExample.PathlessCone.completelyNormalSpace_of
-- pathless-cone-connected: Uniform cones with lexicographic height are connected
example (X : Type u) [TopologicalSpace X] :
    ((PreconnectedSpace (TopologyByExample.PathlessCone X))) :=
    inferInstance
-- pathless-cone-locally-connected-reflection: Local connectedness of a lexicographic cone passes to its original space
example (X : Type u) [TopologicalSpace X] :
    ((LocallyConnectedSpace (TopologyByExample.PathlessCone X)) → (LocallyConnectedSpace X)) :=
    fun h ↦ by let := h; exact TopologyByExample.PathlessCone.locallyConnectedSpace_of
-- pathless-cone-t0: Uniform cones with lexicographic height and T₀
example (X : Type u) [TopologicalSpace X] :
    ((T0Space X) → (T0Space (TopologyByExample.PathlessCone X))) ∧ ((T0Space (TopologyByExample.PathlessCone X)) → (T0Space X)) :=
    ⟨fun _ ↦ TopologyByExample.PathlessCone.t0Space, fun _ ↦ TopologyByExample.PathlessCone.t0Space_of⟩
-- pathless-cone-urysohn: Uniform cones with lexicographic height and the Urysohn property
example (X : Type u) [TopologicalSpace X] :
    ((T25Space X) → (T25Space (TopologyByExample.PathlessCone X))) ∧ ((T25Space (TopologyByExample.PathlessCone X)) → (T25Space X)) :=
    ⟨fun _ ↦ TopologyByExample.PathlessCone.t25Space, fun _ ↦ TopologyByExample.PathlessCone.t25Space_of⟩
-- plane-chart-interval-approximation: Approximation of interval maps by ambient plane charts
noncomputable example := @TopologyByExample.ArcLike.exists_approximating_plane_chart
assert_standard_axioms TopologyByExample.ArcLike.exists_approximating_plane_chart
-- plane-dense-closed-sequence-not-countably-metacompact: Dense closed sequences obstruct countable metacompactness in plane topologies
noncomputable example := @TopologyByExample.not_countablyMetacompactSpace_of_plane_dense_closed_sets
assert_standard_axioms TopologyByExample.not_countablyMetacompactSpace_of_plane_dense_closed_sets
-- pointwise-function-space-completely-regular: Pointwise function space into a completely regular space is completely regular
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((CompletelyRegularSpace Y) → (CompletelyRegularSpace (TopologyByExample.PointwiseFunctionSpace X Y))) :=
    TopologyByExample.PointwiseFunctionSpace.completelyRegularSpace
-- pointwise-function-space-reflects-regular: A regular pointwise function space on a nonempty domain has a regular target
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((RegularSpace (TopologyByExample.PointwiseFunctionSpace X Y)) → (RegularSpace Y)) :=
    TopologyByExample.PointwiseFunctionSpace.reflectRegularSpace
-- pointwise-function-space-reflects-t1: A T₁ pointwise function space on a nonempty domain has a T₁ target
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((T1Space (TopologyByExample.PointwiseFunctionSpace X Y)) → (T1Space Y)) :=
    TopologyByExample.PointwiseFunctionSpace.reflectT1Space
-- pointwise-function-space-reflects-well-filtered: A well-filtered pointwise function space on a nonempty domain has a well-filtered target
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((TopologyByExample.WellFilteredSpace (TopologyByExample.PointwiseFunctionSpace X Y)) → (TopologyByExample.WellFilteredSpace Y)) :=
    TopologyByExample.PointwiseFunctionSpace.reflectWellFilteredSpace
-- pointwise-function-space-urysohn: The pointwise function space with a Urysohn target is Urysohn
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((T25Space Y) → (T25Space (TopologyByExample.PointwiseFunctionSpace X Y))) :=
    TopologyByExample.PointwiseFunctionSpace.t25Space
-- polish-cdh-totally-path-disconnected-implies-punctiform: Totally path disconnected countable dense homogeneous Polish spaces are punctiform
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.PunctiformSpace X :=
    TopologyByExample.PolishSpaces.punctiform_of_polish_cdh_tpd
-- polish-homogeneous-cds-locally-connected-implies-locally-compact: Local compactness from homogeneity, local connectedness and a countable dispersion set
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologicalSpace.SeparableSpace X] [LocallyConnectedSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.HasCountableDispersionSet X] :
    LocallyCompactSpace X :=
    TopologyByExample.PolishSpaces.locallyCompact_of_homogeneous_locallyConnected_cds
-- product-b-space: A product of two nonempty spaces is $B$-space iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.BSpace (X × Y)) ↔ (TopologyByExample.BSpace X) ∧ (TopologyByExample.BSpace Y) :=
    TopologyByExample.bSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.BSpace X] [TopologyByExample.BSpace Y] :
    TopologyByExample.BSpace (X × Y) :=
    inferInstance
-- product-baire-transfers: Baireness of products and reflection onto factors
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((BaireSpace (X × Y)) → (BaireSpace X)) ∧ ((BaireSpace (X × Y)) → (BaireSpace Y)) ∧ ((BaireSpace X) → (Finite Y) → (BaireSpace (X × Y))) ∧ ((Finite X) → (BaireSpace Y) → (BaireSpace (X × Y))) ∧ ((BaireSpace X) → (LocallyCompactSpace Y) → (TopologyByExample.WellFilteredSpace Y) → (BaireSpace (X × Y))) :=
    ⟨fun h ↦ @TopologyByExample.baireSpace_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.baireSpace_of_prod_right X Y _ _ _ h, fun h₁ h₂ ↦ @TopologyByExample.baireSpace_prod_of_finite_right X Y _ _ h₁ h₂, fun h₁ h₂ ↦ @TopologyByExample.baireSpace_prod_of_finite_left X Y _ _ h₁ h₂, fun h₁ h₂ h₃ ↦ @TopologyByExample.baireSpace_prod_of_locallyCompact_wellFiltered X Y _ _ h₁ h₂ h₃⟩
-- product-bihomogeneous: A product of bihomogeneous spaces is bihomogeneous
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.BihomogeneousSpace X] [TopologyByExample.BihomogeneousSpace Y] :
    TopologyByExample.BihomogeneousSpace (X × Y) :=
    TopologyByExample.PolishSpaces.prod_bihomogeneous
-- product-cech-complete: Products of Čech-complete spaces
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.CechCompleteSpace (X × Y)) ↔ (TopologyByExample.CechCompleteSpace X) ∧ (TopologyByExample.CechCompleteSpace Y) :=
    TopologyByExample.CechCompleteSpace.prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.CechCompleteSpace X] [TopologyByExample.CechCompleteSpace Y] :
    TopologyByExample.CechCompleteSpace (X × Y) :=
    TopologyByExample.CechCompleteSpace.prod
-- product-coherent-transfers: Coherence of products with a finite factor and reflection onto factors
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.CoherentSpace (X × Y)) → (TopologyByExample.CoherentSpace X)) ∧ ((TopologyByExample.CoherentSpace (X × Y)) → (TopologyByExample.CoherentSpace Y)) ∧ ((TopologyByExample.CoherentSpace X) → (Finite Y) → (TopologyByExample.CoherentSpace (X × Y))) ∧ ((Finite X) → (TopologyByExample.CoherentSpace Y) → (TopologyByExample.CoherentSpace (X × Y))) :=
    ⟨fun h ↦ @TopologyByExample.coherentSpace_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.coherentSpace_of_prod_right X Y _ _ _ h, fun h₁ h₂ ↦ @TopologyByExample.coherentSpace_prod_of_finite_right X Y _ _ h₁ h₂, fun h₁ h₂ ↦ @TopologyByExample.coherentSpace_prod_of_finite_left X Y _ _ h₁ h₂⟩
-- product-compact-open-basis: A product of two nonempty spaces is prespectral iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (PrespectralSpace (X × Y)) ↔ (PrespectralSpace X) ∧ (PrespectralSpace Y) :=
    TopologyByExample.prespectralSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [PrespectralSpace X] [PrespectralSpace Y] :
    PrespectralSpace (X × Y) :=
    inferInstance
-- product-compact-open-homeo-group-first-factor: The compact-open group property passes to the first factor of a Hausdorff product with nonempty second factor
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((T2Space X) → (T2Space Y) → (TopologyByExample.CompactOpenHomeoGroup (X × Y)) → (TopologyByExample.CompactOpenHomeoGroup X)) :=
    fun _ _ _ ↦ TopologyByExample.HomeoGroups.prod_compactOpenHomeoGroup_left (Y := Y)
-- product-compact-paracompact: The product of a compact space and a paracompact space is paracompact
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((CompactSpace X) → (ParacompactSpace Y) → (ParacompactSpace (X × Y))) :=
    fun _ _ ↦ TopologyByExample.paracompactSpace_prod_of_compactSpace_left
-- product-completely-normal-first-factor: If a product is completely normal and its second factor is nonempty, its first factor is completely normal
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((CompletelyNormalSpace (X × Y)) → (CompletelyNormalSpace X)) :=
    fun _ ↦ TopologyByExample.completelyNormalSpace_of_completelyNormalSpace_prod_left (Y := Y)
-- product-connected: A product of two nonempty spaces is connected iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (PreconnectedSpace (X × Y)) ↔ (PreconnectedSpace X) ∧ (PreconnectedSpace Y) :=
    TopologyByExample.preconnectedSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [PreconnectedSpace X] [PreconnectedSpace Y] :
    PreconnectedSpace (X × Y) :=
    inferInstance
-- product-contractible: A product is contractible iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (ContractibleSpace (X × Y)) ↔ (ContractibleSpace X) ∧ (ContractibleSpace Y) :=
    TopologyByExample.PolishSpaces.prod_contractible_iff
-- product-core-compact: A product of two nonempty spaces is core-compact iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.CoreCompactSpace (X × Y)) ↔ (TopologyByExample.CoreCompactSpace X) ∧ (TopologyByExample.CoreCompactSpace Y) :=
    TopologyByExample.coreCompactSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.CoreCompactSpace X] [TopologyByExample.CoreCompactSpace Y] :
    TopologyByExample.CoreCompactSpace (X × Y) :=
    inferInstance
-- product-countable-pi-weight: Countable $\pi$-weight is preserved by binary products
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.CountablePiWeight X) → (TopologyByExample.CountablePiWeight Y) → (TopologyByExample.CountablePiWeight (X × Y))) :=
    TopologyByExample.CountablePiWeight.prod
-- product-countable-tightness-factors: Products of nonempty spaces reflect countable tightness
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.CountablyTightSpace (X × Y)) → (TopologyByExample.CountablyTightSpace X)) ∧ ((TopologyByExample.CountablyTightSpace (X × Y)) → (TopologyByExample.CountablyTightSpace Y)) :=
    ⟨fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.product_countablyTight_left (Y := Y), fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.product_countablyTight_right (X := X)⟩
-- product-countably-compact-second-factor: If a product is countably compact and its first factor is nonempty, its second factor is countably compact
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((CountablyCompactSpace (X × Y)) → (CountablyCompactSpace Y)) :=
    fun _ ↦ TopologyByExample.countablyCompactSpace_of_prod_right (X := X)
-- product-cw-complex-locally-compact: The product of two CW-complexes with a locally compact factor is a CW-complex
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.CWComplexSpace X) → (TopologyByExample.CWComplexSpace Y) → (LocallyCompactSpace X) → (TopologyByExample.CWComplexSpace (X × Y))) ∧ ((TopologyByExample.CWComplexSpace X) → (TopologyByExample.CWComplexSpace Y) → (LocallyCompactSpace Y) → (TopologyByExample.CWComplexSpace (X × Y))) :=
    ⟨fun hX hY hLC ↦ @TopologyByExample.CWComplexes.prod_cwComplex_of_locallyCompact_left _ _ _ _ hX hY hLC, fun hX hY hLC ↦ @TopologyByExample.CWComplexes.prod_cwComplex_of_locallyCompact_right _ _ _ _ hX hY hLC⟩
-- product-discrete-cdh: Product of a discrete space and a countable dense homogeneous space is CDH
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((DiscreteTopology X) → (TopologyByExample.CountableDenseHomogeneousSpace Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X × Y))) ∧ ((TopologyByExample.CountableDenseHomogeneousSpace X) → (DiscreteTopology Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X × Y))) :=
    ⟨fun h1 h2 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.prod_cdh_of_discrete_cdh, fun h1 h2 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.prod_cdh_of_cdh_discrete⟩
-- product-embeddable-in-real-line-reflects: A nonempty product embeds in the real line only if both factors do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.EmbeddableInRealLine (X × Y)) → (TopologyByExample.EmbeddableInRealLine X)) ∧ ((TopologyByExample.EmbeddableInRealLine (X × Y)) → (TopologyByExample.EmbeddableInRealLine Y)) :=
    ⟨fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.prod_not_embeddableInRealLine_of_left hX h, fun h ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_embeddableInRealLine_of_right hY h⟩
-- product-extremally-disconnected-first-factor: If a product is extremally disconnected and its second factor is nonempty, its first factor is extremally disconnected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((ExtremallyDisconnected (X × Y)) → (ExtremallyDisconnected X)) :=
    fun _ ↦ TopologyByExample.extremallyDisconnected_of_prod_left (Y := Y)
-- product-finite-dimensional-reflects: A nonempty product is finite-dimensional only if both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.FiniteDimensionalSpace (X × Y)) → (TopologyByExample.FiniteDimensionalSpace X)) ∧ ((TopologyByExample.FiniteDimensionalSpace (X × Y)) → (TopologyByExample.FiniteDimensionalSpace Y)) :=
    ⟨fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.prod_not_finiteDimensional_of_left hX h, fun h ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_finiteDimensional_of_right hY h⟩
-- product-finitely-generated-fundamental-group: A product of nonempty spaces has finitely generated fundamental group iff both factors do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.FinitelyGeneratedFundamentalGroupSpace (X × Y)) ↔ (TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X) ∧ (TopologyByExample.FinitelyGeneratedFundamentalGroupSpace Y) :=
    TopologyByExample.CWComplexes.prod_finitelyGeneratedFundamentalGroup_iff
-- product-finitely-generated-homology-contractible-factor: Multiplying by a contractible space preserves and reflects finitely generated homology
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((ContractibleSpace Y) → (TopologyByExample.FinitelyGeneratedHomologySpace X) → (TopologyByExample.FinitelyGeneratedHomologySpace (X × Y))) ∧ ((ContractibleSpace Y) → (TopologyByExample.FinitelyGeneratedHomologySpace (X × Y)) → (TopologyByExample.FinitelyGeneratedHomologySpace X)) ∧ ((ContractibleSpace X) → (TopologyByExample.FinitelyGeneratedHomologySpace Y) → (TopologyByExample.FinitelyGeneratedHomologySpace (X × Y))) ∧ ((ContractibleSpace X) → (TopologyByExample.FinitelyGeneratedHomologySpace (X × Y)) → (TopologyByExample.FinitelyGeneratedHomologySpace Y)) :=
    ⟨fun hY hX ↦ (@TopologyByExample.CWComplexes.prod_finitelyGeneratedHomology_iff_of_contractible_right _ _ _ _ hY).mpr hX, fun hY hXY ↦ (@TopologyByExample.CWComplexes.prod_finitelyGeneratedHomology_iff_of_contractible_right _ _ _ _ hY).mp hXY, fun hX hY ↦ (@TopologyByExample.CWComplexes.prod_finitelyGeneratedHomology_iff_of_contractible_left _ _ _ _ hX).mpr hY, fun hX hXY ↦ (@TopologyByExample.CWComplexes.prod_finitelyGeneratedHomology_iff_of_contractible_left _ _ _ _ hX).mp hXY⟩
-- product-finitely-generated-homology-reflects: Nonempty products reflect finitely generated total homology
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.FinitelyGeneratedHomologySpace (X × Y)) → (TopologyByExample.FinitelyGeneratedHomologySpace X)) ∧ ((TopologyByExample.FinitelyGeneratedHomologySpace (X × Y)) → (TopologyByExample.FinitelyGeneratedHomologySpace Y)) :=
    TopologyByExample.CWComplexes.prod_finitelyGeneratedHomology_reflect
-- product-frechet-urysohn-not-completely-normal: A nondiscrete Fréchet–Urysohn factor obstructs complete normality
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((T1Space Y) → (FrechetUrysohnSpace Y) → (CompletelyNormalSpace (X × Y)) → (PerfectlyNormalSpace X) ∨ (DiscreteTopology Y)) ∧ ((T1Space X) → (FrechetUrysohnSpace X) → (CompletelyNormalSpace (X × Y)) → (PerfectlyNormalSpace Y) ∨ (DiscreteTopology X)) :=
    ⟨fun _ _ h ↦ by
  by_contra! hbad
  exact TopologyByExample.not_completelyNormalSpace_prod_of_frechetUrysohn hbad.1 hbad.2 h,
 fun _ _ h ↦ by
  by_contra! hbad
  exact TopologyByExample.not_completelyNormalSpace_prod_of_frechetUrysohn_left hbad.1 hbad.2 h⟩
-- product-fully-t4-first-factor: A fully T₄ product with nonempty second factor has fully T₄ first factor
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((TopologyByExample.FullyT4Space (X × Y)) → (TopologyByExample.FullyT4Space X)) :=
    fun _ ↦ TopologyByExample.fullyT4Space_of_prod_left (Y := Y)
-- product-has-closed-point-reflects: Products reflect having a closed point
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint (X × Y)) → (TopologyByExample.HasClosedPoint X)) ∧ ((TopologyByExample.HasClosedPoint (X × Y)) → (TopologyByExample.HasClosedPoint Y)) :=
    ⟨fun h ↦ (let _ := h; (TopologyByExample.GapTransfers.hasClosedPoint_prod_iff.1 h).1), fun h ↦ (let _ := h; (TopologyByExample.GapTransfers.hasClosedPoint_prod_iff.1 h).2)⟩
-- product-has-generic-point: A product has a generic point iff both factors do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.HasGenericPoint (X × Y)) ↔ (TopologyByExample.HasGenericPoint X) ∧ (TopologyByExample.HasGenericPoint Y) :=
    TopologyByExample.HasGenericPoint.prod_iff
-- product-hereditarily-lindelof-reflection: The hereditary Lindelöf property reflected by products
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((HereditarilyLindelofSpace (X × Y)) → (HereditarilyLindelofSpace X)) ∧ ((HereditarilyLindelofSpace (X × Y)) → (HereditarilyLindelofSpace Y)) :=
    ⟨fun _ ↦ (TopologyByExample.Factors.Product.lindelof (X := X) (Y := Y)).1, fun _ ↦ (TopologyByExample.Factors.Product.lindelof (X := X) (Y := Y)).2⟩
-- product-hereditarily-paracompact-factors: Products of nonempty spaces reflect hereditary paracompactness
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.HereditarilyParacompactSpace (X × Y)) → (TopologyByExample.HereditarilyParacompactSpace X)) ∧ ((TopologyByExample.HereditarilyParacompactSpace (X × Y)) → (TopologyByExample.HereditarilyParacompactSpace Y)) :=
    ⟨fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.product_hereditarilyParacompact_left (Y := Y), fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.product_hereditarilyParacompact_right (X := X)⟩
-- product-hereditarily-realcompact-factors: Factors of a nonempty hereditarily realcompact product are hereditarily realcompact
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.HereditarilyRealcompactSpace (X × Y)) → (TopologyByExample.HereditarilyRealcompactSpace X)) ∧ ((TopologyByExample.HereditarilyRealcompactSpace (X × Y)) → (TopologyByExample.HereditarilyRealcompactSpace Y)) :=
    ⟨fun h ↦ (@TopologyByExample.hereditaryRealcompact_factors X Y _ _ _ _ h).1, fun h ↦ (@TopologyByExample.hereditaryRealcompact_factors X Y _ _ _ _ h).2⟩
-- product-hfpp-reflects: Product of nonempty spaces reflects homeomorphism fixed-point property
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.HomeomorphismFixedPointProperty (X × Y)) → (TopologyByExample.HomeomorphismFixedPointProperty X)) ∧ ((TopologyByExample.HomeomorphismFixedPointProperty (X × Y)) → (TopologyByExample.HomeomorphismFixedPointProperty Y)) :=
    ⟨fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_hfpp_reflects (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.prod_hfpp_reflects (X := X) (Y := Y)).2)⟩
-- product-indiscrete-arc-connected: An indiscrete space times a nontrivial arc connected space is arc connected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial Y] :
    ((TopologyByExample.ArcConnectedSpace Y) → (IndiscreteTopology X) → (TopologyByExample.ArcConnectedSpace (X × Y))) :=
    fun _ _ ↦ TopologyByExample.arcConnectedSpace_indiscrete_prod
-- product-indiscrete-extremally-disconnected: A product with a nonempty indiscrete second factor is extremally disconnected iff the first factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((IndiscreteTopology Y) → (ExtremallyDisconnected X) → (ExtremallyDisconnected (X × Y))) ∧ ((IndiscreteTopology Y) → (ExtremallyDisconnected (X × Y)) → (ExtremallyDisconnected X)) :=
    ⟨fun _ ↦ TopologyByExample.extremallyDisconnected_prod_iff_of_indiscreteTopology.2, fun _ ↦ TopologyByExample.extremallyDisconnected_prod_iff_of_indiscreteTopology.1⟩
-- product-indiscrete-limit-point-compact: A product with an indiscrete second factor of at least two points is limit point compact
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((IndiscreteTopology Y) → (Subsingleton Y) ∨ (∀ s : Set (X × Y), s.Infinite → ∃ x, AccPt x (𝓟 s))) :=
    fun _ ↦ TopologyByExample.subsingleton_or_limitPointCompact_prod_of_indiscreteTopology
-- product-indiscrete-lindelof: A product with a nonempty indiscrete second factor is Lindelöf iff the first factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((IndiscreteTopology Y) → (LindelofSpace X) → (LindelofSpace (X × Y))) ∧ ((IndiscreteTopology Y) → (LindelofSpace (X × Y)) → (LindelofSpace X)) :=
    ⟨fun _ ↦ TopologyByExample.lindelofSpace_prod_iff_of_indiscreteTopology.2, fun _ ↦ TopologyByExample.lindelofSpace_prod_iff_of_indiscreteTopology.1⟩
-- product-indiscrete-normal: A product with a nonempty indiscrete second factor is normal iff the first factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((IndiscreteTopology Y) → (NormalSpace X) → (NormalSpace (X × Y))) ∧ ((IndiscreteTopology Y) → (NormalSpace (X × Y)) → (NormalSpace X)) :=
    ⟨fun _ ↦ TopologyByExample.normalSpace_prod_iff_of_indiscreteTopology.2, fun _ ↦ TopologyByExample.normalSpace_prod_iff_of_indiscreteTopology.1⟩
-- product-indiscrete-uncountable-pseudonormal: A product with an uncountable indiscrete factor is pseudonormal
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((IndiscreteTopology Y) → (Countable Y) ∨ (TopologyByExample.PseudonormalSpace (X × Y))) ∧ ((IndiscreteTopology X) → (Countable X) ∨ (TopologyByExample.PseudonormalSpace (X × Y))) :=
    ⟨fun _ ↦ TopologyByExample.SatX1.countable_or_pseudonormal_prod_of_indiscrete, fun _ ↦ TopologyByExample.SatX1.countable_or_pseudonormal_prod_of_indiscrete_left⟩
-- product-kc-space-factors: Products of nonempty spaces reflect KC
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.KCSpace (X × Y)) → (TopologyByExample.KCSpace X)) ∧ ((TopologyByExample.KCSpace (X × Y)) → (TopologyByExample.KCSpace Y)) :=
    ⟨fun h ↦ @TopologyByExample.kcSpace_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.kcSpace_of_prod_right X Y _ _ _ h⟩
-- product-large-indiscrete-path-connected: A large indiscrete space times a path connected space is arc connected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.PathPreconnectedSpace Y) → (IndiscreteTopology X) → (Cardinal.mk X < Cardinal.continuum) ∨ (TopologyByExample.ArcConnectedSpace (X × Y))) :=
    fun _ _ ↦ by
  by_cases h : Cardinal.mk X < Cardinal.continuum
  · exact Or.inl h
  · exact Or.inr (TopologyByExample.arcConnectedSpace_indiscrete_prod_of_not_small h)
-- product-lindelof-second-factor: If a product is Lindelöf and its first factor is nonempty, its second factor is Lindelöf
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((LindelofSpace (X × Y)) → (LindelofSpace Y)) :=
    fun _ ↦ TopologyByExample.lindelofSpace_of_prod_right (X := X)
-- product-line-and-half-line-charts: The product of a locally 1-Euclidean space and a space locally modelled on the half-line has two-dimensional half-space charts
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.LocalModels.Charts X ℝ) → (TopologyByExample.LocalModels.Charts Y (Set.Ici (0 : ℝ))) → (TopologyByExample.LocalModels.Fixed true (X × Y))) :=
    TopologyByExample.LocalModels.prod_half
-- product-locally-countable: A product of two nonempty spaces is locally countable iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.LocallyCountableSpace (X × Y)) ↔ (TopologyByExample.LocallyCountableSpace X) ∧ (TopologyByExample.LocallyCountableSpace Y) :=
    TopologyByExample.LocallyCountableSpace.prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.LocallyCountableSpace X] [TopologyByExample.LocallyCountableSpace Y] :
    TopologyByExample.LocallyCountableSpace (X × Y) :=
    TopologyByExample.LocallyCountableSpace.prod
-- product-locally-finite: A product of two nonempty spaces is locally finite iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.LocallyFiniteSpace (X × Y)) ↔ (TopologyByExample.LocallyFiniteSpace X) ∧ (TopologyByExample.LocallyFiniteSpace Y) :=
    TopologyByExample.LocallyFiniteSpace.prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.LocallyFiniteSpace X] [TopologyByExample.LocallyFiniteSpace Y] :
    TopologyByExample.LocallyFiniteSpace (X × Y) :=
    TopologyByExample.LocallyFiniteSpace.prod
-- product-locally-hausdorff: A product of two nonempty spaces is locally Hausdorff iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.LocallyHausdorffSpace (X × Y)) ↔ (TopologyByExample.LocallyHausdorffSpace X) ∧ (TopologyByExample.LocallyHausdorffSpace Y) :=
    TopologyByExample.LocallyHausdorffSpace.prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.LocallyHausdorffSpace X] [TopologyByExample.LocallyHausdorffSpace Y] :
    TopologyByExample.LocallyHausdorffSpace (X × Y) :=
    TopologyByExample.LocallyHausdorffSpace.prod
-- product-locally-metrizable: A product of two nonempty spaces is locally metrizable iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.LocallyMetrizableSpace (X × Y)) ↔ (TopologyByExample.LocallyMetrizableSpace X) ∧ (TopologyByExample.LocallyMetrizableSpace Y) :=
    TopologyByExample.LocallyMetrizableSpace.prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.LocallyMetrizableSpace X] [TopologyByExample.LocallyMetrizableSpace Y] :
    TopologyByExample.LocallyMetrizableSpace (X × Y) :=
    TopologyByExample.LocallyMetrizableSpace.prod
-- product-locally-path-connected-large-indiscrete: A locally path connected space times a large indiscrete space is locally arc connected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((LocallyPathConnectedSpace X) → (IndiscreteTopology Y) → (Cardinal.mk Y < Cardinal.continuum) ∨ (TopologyByExample.LocallyArcConnectedSpace (X × Y))) :=
    fun _ _ ↦ by
  by_cases h : Cardinal.mk Y < Cardinal.continuum
  · exact Or.inl h
  · exact Or.inr (TopologyByExample.locallyArcConnectedSpace_prod_indiscrete_of_not_small h)
-- product-locally-path-connected: A product of two nonempty spaces is locally path connected iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (LocallyPathConnectedSpace (X × Y)) ↔ (LocallyPathConnectedSpace X) ∧ (LocallyPathConnectedSpace Y) :=
    TopologyByExample.locallyPathConnectedSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [LocallyPathConnectedSpace X] [LocallyPathConnectedSpace Y] :
    LocallyPathConnectedSpace (X × Y) :=
    inferInstance
-- product-not-almost-discrete-left: Products of non-discrete spaces with nontrivial spaces are not almost discrete
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial Y] :
    ((TopologyByExample.AlmostDiscreteSpace (X × Y)) → (DiscreteTopology X)) :=
    fun h ↦ by by_contra h'; exact TopologyByExample.GapTransfers.not_almostDiscreteSpace_prod_left h' h
-- product-not-almost-discrete-right: Products of nontrivial spaces with non-discrete spaces are not almost discrete
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial X] :
    ((TopologyByExample.AlmostDiscreteSpace (X × Y)) → (DiscreteTopology Y)) :=
    fun h ↦ by by_contra h'; exact TopologyByExample.GapTransfers.not_almostDiscreteSpace_prod_right h' h
-- product-not-has-countable-dispersion-set-right: A product of a non-totally-disconnected space with an uncountable space has no countable dispersion set
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasCountableDispersionSet (X × Y)) → (TotallyDisconnectedSpace X) ∨ (Countable Y)) :=
    fun h ↦ Classical.byContradiction fun h' ↦ TopologyByExample.SizeThreeGapResolutions.not_hasCountableDispersionSet_prod_right (not_or.mp h').1 (not_or.mp h').2 h
-- product-omega-bounded: Products of ω-bounded spaces are ω-bounded
noncomputable example := @TopologyByExample.omegaBounded_pi
assert_standard_axioms TopologyByExample.omegaBounded_pi
-- product-open-orbits: A product of spaces with open orbits has open orbits
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.OpenOrbitsSpace X] [TopologyByExample.OpenOrbitsSpace Y] :
    TopologyByExample.OpenOrbitsSpace (X × Y) :=
    TopologyByExample.HomeoGroups.prod_openOrbits
-- product-paracompact-second-factor: A paracompact product has a paracompact second factor if the first is nonempty
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((ParacompactSpace (X × Y)) → (ParacompactSpace Y)) :=
    TopologyByExample.paracompactSpace_of_paracompactSpace_prod_right
-- product-pseudocompact-compact-factor: The product of a pseudocompact space and a compact space is pseudocompact
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.PseudocompactSpace X) → (CompactSpace Y) → (TopologyByExample.PseudocompactSpace (X × Y))) ∧ ((CompactSpace X) → (TopologyByExample.PseudocompactSpace Y) → (TopologyByExample.PseudocompactSpace (X × Y))) :=
    ⟨fun _ _ ↦ TopologyByExample.PseudocompactSpace.prod_of_compactSpace, fun _ _ ↦ TopologyByExample.PseudocompactSpace.prod_of_compactSpace_left⟩
-- product-pseudocompact-first-factor: If a product is pseudocompact and its second factor is nonempty, its first factor is pseudocompact
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((TopologyByExample.PseudocompactSpace (X × Y)) → (TopologyByExample.PseudocompactSpace X)) :=
    fun _ ↦ TopologyByExample.pseudocompactSpace_of_prod_left (Y := Y)
-- product-pseudometrizable: Products of pseudometrizable spaces
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologicalSpace.PseudoMetrizableSpace (X × Y)) ↔ (TopologicalSpace.PseudoMetrizableSpace X) ∧ (TopologicalSpace.PseudoMetrizableSpace Y) :=
    TopologyByExample.pseudoMetrizable_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace.PseudoMetrizableSpace X] [TopologicalSpace.PseudoMetrizableSpace Y] :
    TopologicalSpace.PseudoMetrizableSpace (X × Y) :=
    inferInstance
-- product-pseudonormal-countable-factor-reflects: A product reflects pseudonormality to a factor when the other factor is countable and nonempty
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.PseudonormalSpace (X × Y)) → (Countable Y) → (TopologyByExample.PseudonormalSpace X)) ∧ ((TopologyByExample.PseudonormalSpace (X × Y)) → (Countable X) → (TopologyByExample.PseudonormalSpace Y)) :=
    ⟨fun _ _ ↦ TopologyByExample.SatX1.pseudonormal_of_prod_left_of_countable (X := X) (Y := Y), fun _ _ ↦ TopologyByExample.SatX1.pseudonormal_of_prod_right_of_countable (X := X) (Y := Y)⟩
-- product-punctiform-reflects: A nonempty product is punctiform only if both factors are punctiform
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.PunctiformSpace (X × Y)) → (TopologyByExample.PunctiformSpace X)) ∧ ((TopologyByExample.PunctiformSpace (X × Y)) → (TopologyByExample.PunctiformSpace Y)) :=
    ⟨fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.prod_not_punctiform_of_left hX h, fun h ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_punctiform_of_right hY h⟩
-- product-r0: A product of two nonempty spaces is R₀ iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (R0Space (X × Y)) ↔ (R0Space X) ∧ (R0Space Y) :=
    TopologyByExample.r0Space_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [R0Space X] [R0Space Y] :
    R0Space (X × Y) :=
    inferInstance
-- product-r1: Products of R₁ spaces
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (R1Space (X × Y)) ↔ (R1Space X) ∧ (R1Space Y) :=
    TopologyByExample.r1_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [R1Space X] [R1Space Y] :
    R1Space (X × Y) :=
    inferInstance
-- product-rationally-acyclic-reflects: Nonempty products reflect rational acyclicity
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.RationallyAcyclicSpace (X × Y)) → (TopologyByExample.RationallyAcyclicSpace X)) ∧ ((TopologyByExample.RationallyAcyclicSpace (X × Y)) → (TopologyByExample.RationallyAcyclicSpace Y)) :=
    TopologyByExample.CWComplexes.prod_rationallyAcyclic_reflect
-- product-rigid-reflects: A nonempty product is rigid only if both factors are rigid
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.RigidSpace (X × Y)) → (TopologyByExample.RigidSpace X)) ∧ ((TopologyByExample.RigidSpace (X × Y)) → (TopologyByExample.RigidSpace Y)) :=
    ⟨fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.prod_not_rigid_of_left hX h, fun h ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_rigid_of_right hY h⟩
-- product-scott-core-compact: Products of Scott spaces with a core-compact factor
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.ScottTopologySpace X) → (TopologyByExample.ScottTopologySpace Y) → (TopologyByExample.CoreCompactSpace X) → (TopologyByExample.ScottTopologySpace (X × Y))) ∧ ((TopologyByExample.ScottTopologySpace X) → (TopologyByExample.ScottTopologySpace Y) → (TopologyByExample.CoreCompactSpace Y) → (TopologyByExample.ScottTopologySpace (X × Y))) :=
    ⟨fun h k l ↦ @TopologyByExample.scott_prod_of_coreCompact_left X Y _ _ h k l, fun h k l ↦ @TopologyByExample.scott_prod_of_coreCompact_right X Y _ _ h k l⟩
-- product-separable-compression: Binary products of spaces with separable metrizable compressions have separable metrizable compressions
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.SeparableCompression X) → (TopologyByExample.SeparableCompression Y) → (TopologyByExample.SeparableCompression (X × Y))) :=
    TopologyByExample.SeparableCompression.prod
-- product-sequential-compact-t2-first-countable: Product of a sequential space with a compact Hausdorff first-countable space is sequential
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((SequentialSpace X) → (CompactSpace Y) → (T2Space Y) → (FirstCountableTopology Y) → (SequentialSpace (X × Y))) ∧ ((CompactSpace X) → (T2Space X) → (FirstCountableTopology X) → (SequentialSpace Y) → (SequentialSpace (X × Y))) :=
    ⟨fun _ _ _ _ ↦ TopologyByExample.CompactHausdorff.product_sequential_of_compact_t2_firstCountable_right, fun _ _ _ _ ↦ TopologyByExample.CompactHausdorff.product_sequential_of_compact_t2_firstCountable_left⟩
-- product-sequentially-compact-reflection: Sequential compactness reflected by products
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((SeqCompactSpace (X × Y)) → (SeqCompactSpace X)) ∧ ((SeqCompactSpace (X × Y)) → (SeqCompactSpace Y)) :=
    ⟨fun _ ↦ (TopologyByExample.Factors.Product.seq (X := X) (Y := Y)).1, fun _ ↦ (TopologyByExample.Factors.Product.seq (X := X) (Y := Y)).2⟩
-- product-sigma-connected: The product of two σ-connected spaces is σ-connected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.RadialMore.SigmaConnected X] [TopologyByExample.RadialMore.SigmaConnected Y] :
    TopologyByExample.RadialMore.SigmaConnected (X × Y) :=
    TopologyByExample.RadialMore.prod
-- product-sigma-locally-finite-k-network-reflects: Products of nonempty spaces reflect σ-locally finite k-networks
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.SigmaLocallyFiniteKNetwork (X × Y)) → (TopologyByExample.SigmaLocallyFiniteKNetwork X)) ∧ ((TopologyByExample.SigmaLocallyFiniteKNetwork (X × Y)) → (TopologyByExample.SigmaLocallyFiniteKNetwork Y)) :=
    ⟨fun h ↦ @TopologyByExample.SatX1.sigmaLocallyFiniteKNetwork_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.SatX1.sigmaLocallyFiniteKNetwork_of_prod_right X Y _ _ _ h⟩
-- product-sober: A product of two nonempty spaces is sober iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.SoberSpace (X × Y)) ↔ (TopologyByExample.SoberSpace X) ∧ (TopologyByExample.SoberSpace Y) :=
    TopologyByExample.soberSpace_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.SoberSpace X] [TopologyByExample.SoberSpace Y] :
    TopologyByExample.SoberSpace (X × Y) :=
    inferInstance
-- product-strongly-kc-reflects: Strong KC passes from a nonempty product to both factors
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.StronglyKCSpace (X × Y)) → (TopologyByExample.StronglyKCSpace X)) ∧ ((TopologyByExample.StronglyKCSpace (X × Y)) → (TopologyByExample.StronglyKCSpace Y)) :=
    ⟨fun h ↦ let _ := h; (TopologyByExample.stronglyKC_factors (Y := Y)).1, fun h ↦ let _ := h; (TopologyByExample.stronglyKC_factors (X := X)).2⟩
-- product-t0: A product of two nonempty spaces is T₀ iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (T0Space (X × Y)) ↔ (T0Space X) ∧ (T0Space Y) :=
    TopologyByExample.t0Space_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [T0Space X] [T0Space Y] :
    T0Space (X × Y) :=
    inferInstance
-- product-trivial-first-homology-reflects: Nonempty products reflect trivial first homology
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.TrivialFirstHomologySpace (X × Y)) → (TopologyByExample.TrivialFirstHomologySpace X)) ∧ ((TopologyByExample.TrivialFirstHomologySpace (X × Y)) → (TopologyByExample.TrivialFirstHomologySpace Y)) :=
    TopologyByExample.CWComplexes.prod_trivialFirstHomology_reflect
-- product-urysohn: A product of two nonempty spaces is Urysohn iff both factors are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (T25Space (X × Y)) ↔ (T25Space X) ∧ (T25Space Y) :=
    TopologyByExample.t25Space_prod_iff

example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [T25Space X] [T25Space Y] :
    T25Space (X × Y) :=
    inferInstance
-- product-weak-hausdorff-reflects: Products of nonempty spaces reflect weak Hausdorff
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.WeakHausdorffSpace (X × Y)) → (TopologyByExample.WeakHausdorffSpace X)) ∧ ((TopologyByExample.WeakHausdorffSpace (X × Y)) → (TopologyByExample.WeakHausdorffSpace Y)) :=
    ⟨fun h ↦ @TopologyByExample.SatX1.weakHausdorff_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.SatX1.weakHausdorff_of_prod_right X Y _ _ _ h⟩
-- product-with-discrete-first-factor-extremally-disconnected: A product with a nonempty discrete first factor is extremally disconnected iff the second factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((DiscreteTopology X) → (ExtremallyDisconnected Y) → (ExtremallyDisconnected (X × Y))) ∧ ((DiscreteTopology X) → (ExtremallyDisconnected (X × Y)) → (ExtremallyDisconnected Y)) :=
    ⟨fun _ ↦ TopologyByExample.extremallyDisconnected_prod_iff_of_discreteTopology_left.2, fun _ ↦ TopologyByExample.extremallyDisconnected_prod_iff_of_discreteTopology_left.1⟩
-- product-with-discrete-first-factor-normal: A product with a nonempty discrete first factor is normal iff the second factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((DiscreteTopology X) → (NormalSpace Y) → (NormalSpace (X × Y))) ∧ ((DiscreteTopology X) → (NormalSpace (X × Y)) → (NormalSpace Y)) :=
    ⟨fun _ ↦ TopologyByExample.normalSpace_prod_iff_of_discreteTopology_left.2, fun _ ↦ TopologyByExample.normalSpace_prod_iff_of_discreteTopology_left.1⟩
-- product-with-discrete-first-factor-semiregular: A product with a nonempty discrete first factor is semiregular iff the second factor is
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((DiscreteTopology X) → (TopologyByExample.SemiregularSpace Y) → (TopologyByExample.SemiregularSpace (X × Y))) ∧ ((DiscreteTopology X) → (TopologyByExample.SemiregularSpace (X × Y)) → (TopologyByExample.SemiregularSpace Y)) :=
    ⟨fun _ ↦ TopologyByExample.semiregularSpace_prod_iff_of_discreteTopology_left.2, fun _ ↦ TopologyByExample.semiregularSpace_prod_iff_of_discreteTopology_left.1⟩
-- proper-countably-compact-preimage: Proper inverse images preserve countable compactness
noncomputable example := @TopologyByExample.isCountablyCompact_preimage_of_isProperMap
assert_standard_axioms TopologyByExample.isCountablyCompact_preimage_of_isProperMap
-- proximal-separable-implies-second-countable: Separable proximal spaces are second countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ProximalSpace X] [TopologicalSpace.SeparableSpace X] :
    SecondCountableTopology X :=
    TopologyByExample.ProximalSpace.second_countable
-- pseudocompact-locally-finite-open: Locally finite open families in pseudocompact spaces
noncomputable example := @TopologyByExample.finite_nonempty_locallyFinite_open
assert_standard_axioms TopologyByExample.finite_nonempty_locallyFinite_open
-- pseudometrizable-implies-embeds-in-w-group: Every pseudometrizable space embeds in a topological $W$-group
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.EmbedsInWGroup X :=
    TopologyByExample.PointGames.pseudometrizable_group
-- pseudometrizable-implies-hereditarily-paracompact: A space that is pseudometrizable is hereditarily paracompact
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f11_3 _ _ inferInstance hn)
-- pseudometrizable-implies-paracompact: Pseudometrizable spaces are paracompact
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_pseudoMetrizableSpace
-- pseudometrizable-implies-perfectly-normal: A space that is pseudometrizable is perfectly normal
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    PerfectlyNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f11_1 _ _ inferInstance hn)
-- punctiform-semilocally-contractible-implies-locally-hausdorff: A space that is punctiform and semilocally contractible is locally Hausdorff
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.SemiContractible (X)) :
    TopologyByExample.LocallyHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T584 _ _ hn inferInstance h2)
-- punctiform-weakly-contractible-implies-alpha-3: A space that is punctiform and weakly contractible is $\alpha_{3}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.Alpha.Space .three X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T356 _ _ hn inferInstance h2)
-- punctiform-weakly-contractible-implies-coherent: A space that is punctiform and weakly contractible is coherent
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.CoherentSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T379 _ _ hn inferInstance h2)
-- punctiform-weakly-contractible-implies-not-contains-beta-nat: A space that is punctiform and weakly contractible does not contain a copy of $\beta\mathbb{N}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ¬(TopologyByExample.ContainsBetaNat X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T360 _ _ hn inferInstance h2)
-- punctiform-weakly-locally-simply-connected-implies-coherent: A space that is punctiform and weakly locally simply connected is coherent
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.CoherentSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T213 _ _ hn inferInstance h2)
-- punctiform-weakly-locally-simply-connected-implies-collectionwise-hausdorff: A space that is punctiform and weakly locally simply connected is collectionwise Hausdorff
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.CollectionwiseHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T525 _ _ hn inferInstance h2)
-- quasi-sober-t0-implies-sober: Quasi-sober T₀ spaces are sober
example (X : Type u) [TopologicalSpace X] [QuasiSober X] [T0Space X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.sober_of_quasiSober
-- r0-t0-implies-t1: R₀ T₀ spaces are T₁
example (X : Type u) [TopologicalSpace X] [R0Space X] [T0Space X] :
    T1Space X :=
    inferInstance
-- radial-implies-pseudoradial: Radial spaces are pseudoradial
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialSpace X] :
    TopologyByExample.RadialMore.Pseudo X :=
    TopologyByExample.RadialMore.pseudo_radial
-- rationally-acyclic-implies-connected: Rationally acyclic spaces are connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RationallyAcyclicSpace X] :
    PreconnectedSpace X :=
    TopologyByExample.CWComplexes.rationallyAcyclic_connected
-- rationally-acyclic-torsion-free-homology-implies-acyclic: Rationally acyclic spaces with torsion-free homology are acyclic
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RationallyAcyclicSpace X] [TopologyByExample.TorsionFreeHomologySpace X] :
    TopologyByExample.AcyclicSpace X :=
    TopologyByExample.CWComplexes.rationallyAcyclic_torsionFreeHomology_acyclic
-- real-refinement-dense-codense-open-set: A refinement of the real line with an open set that is dense and codense is not σ-compact and has only constant paths
noncomputable example := @TopologyByExample.not_sigmaCompactSpace_and_totallyPathDisconnectedSpace
assert_standard_axioms TopologyByExample.not_sigmaCompactSpace_and_totallyPathDisconnectedSpace
-- realcompact-evaluation-criterion: Realcompactness and the evaluation embedding
noncomputable example := @TopologyByExample.realcompactSpace_iff_exists_closedEmbedding
assert_standard_axioms TopologyByExample.realcompactSpace_iff_exists_closedEmbedding
-- realcompact-implies-hausdorff: Realcompact spaces are Hausdorff
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] :
    T2Space X :=
    inferInstance
-- realcompact-pseudocompact-implies-compact: Pseudocompact realcompact spaces are compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] [TopologyByExample.PseudocompactSpace X] :
    CompactSpace X :=
    TopologyByExample.RealcompactSpace.compactSpace
-- refinement-sequence-set: A convergent countable set with dense complement
noncomputable example := @TopologyByExample.exists_refinement_sequence_set
assert_standard_axioms TopologyByExample.exists_refinement_sequence_set
-- regular-hausdorff-countable-network-implies-cosmic: Every regular Hausdorff space with a countable network is cosmic
example (X : Type u) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) [TopologyByExample.CountableNetwork X] :
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X :=
    TopologyByExample.Networks.Cosmic.intro h1
-- regular-hausdorff-implies-regular: Every space that is regular Hausdorff is regular
example (X : Type u) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) :
    RegularSpace X :=
    TopologyByExample.PropertyCombinations.RegularHausdorff.toRegular h1
-- regular-hausdorff-sigma-locally-finite-k-network-implies-aleph-space: Every regular Hausdorff space with a σ-locally finite $k$-network is an $\aleph$-space
example (X : Type u) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) [TopologyByExample.SigmaLocallyFiniteKNetwork X] :
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X :=
    TopologyByExample.Networks.Aleph.intro h1
-- regular-hereditarily-lindelof-implies-perfectly-normal: Regular hereditarily Lindelöf spaces are perfectly normal
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [HereditarilyLindelofSpace X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
-- regular-implies-r0: Regular spaces are R₀
example (X : Type u) [TopologicalSpace X] [RegularSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_regularSpace
-- regular-implies-r1: Regular spaces are R₁
example (X : Type u) [TopologicalSpace X] [RegularSpace X] :
    R1Space X :=
    inferInstance
-- regular-implies-well-filtered: Every regular space is well-filtered
example (X : Type u) [TopologicalSpace X] [RegularSpace X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.regular_wellFilteredSpace
-- regular-lindelof-implies-normal: Regular Lindelöf spaces are normal
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [LindelofSpace X] :
    NormalSpace X :=
    inferInstance
-- regular-normal-finite-cantor-bendixson-rank-implies-zero-dimensional: Regular normal spaces of finite Cantor-Bendixson rank are zero dimensional
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [NormalSpace X] [TopologyByExample.FiniteCantorBendixsonRankSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensionalSpace_of_regularSpace_of_normalSpace_of_finiteCBRank
-- regular-scattered-countable-homeo-implies-finite: Regular scattered spaces with a countable homeomorphism group are finite
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.ScatteredSpace X] [TopologyByExample.CountableHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.regular_scattered_countableHomeo_finite
-- regular-sigma-locally-finite-base-implies-normal: Regular spaces with sigma-locally finite bases are normal
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    NormalSpace X :=
    TopologyByExample.normalSpace_of_sigmaLocallyFiniteBase
-- regular-sigma-locally-finite-network-implies-gdelta-space: Regular spaces with a $\sigma$-locally finite network are $G_\delta$ spaces
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.SigmaLocallyFiniteNetwork X] :
    TopologyByExample.GDeltaSpace X :=
    TopologyByExample.GDeltaSpace.of_network
-- regular-strategically-k-rothberger-implies-collectionwise-normal: A space that is regular and strategically k-Rothberger is collectionwise normal
example (X : Type u) [TopologicalSpace X] [RegularSpace X] (h2 : TopologyByExample.CoverGames.Wins .compact .one .history X) :
    TopologyByExample.CollectionwiseNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T597 _ _ hn inferInstance h2)
-- regular-t2-second-countable-implies-metrizable: Regular Hausdorff second countable spaces are metrizable
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [T2Space X] [SecondCountableTopology X] :
    TopologicalSpace.MetrizableSpace X :=
    inferInstance
-- regular-weakly-locally-compact-implies-completely-regular: Regular weakly locally compact spaces are completely regular
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [WeaklyLocallyCompactSpace X] :
    CompletelyRegularSpace X :=
    TopologyByExample.completelyRegularSpace_of_regularSpace_of_weaklyLocallyCompactSpace
-- regular-weakly-locally-compact-implies-locally-compact: Weakly locally compact regular spaces are locally compact
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [WeaklyLocallyCompactSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.locallyCompactSpace_of_regularSpace_of_weaklyLocallyCompactSpace
-- regular-weakly-locally-compact-implies-locally-relatively-compact: Weakly locally compact regular spaces are locally relatively compact
example (X : Type u) [TopologicalSpace X] [RegularSpace X] [WeaklyLocallyCompactSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    TopologyByExample.LocallyRelativelyCompactSpace.of_weaklyLocallyCompactSpace_of_regularSpace
-- retract-fully-t4: Continuous retracts of fully T₄ spaces are fully T₄
noncomputable example := @TopologyByExample.fullyT4Space_of_retract
assert_standard_axioms TopologyByExample.fullyT4Space_of_retract
-- retract-metacompact: Retracts of metacompact spaces are metacompact
noncomputable example := @TopologyByExample.metacompactSpace_of_retract
assert_standard_axioms TopologyByExample.metacompactSpace_of_retract
-- right-order-tail-homeomorphism-fixed-point-property: Right-order tail extensions have the homeomorphism fixed-point property
noncomputable example := @TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
assert_standard_axioms TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- rigid-implies-abelian-homeomorphism-group: Rigid spaces have an abelian homeomorphism group
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RigidSpace X] :
    TopologyByExample.AbelianHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.rigid_abelianHomeomorphismGroup
-- rigid-not-hfpp-implies-not-admits-group: Rigid spaces failing the homeomorphism fixed-point property do not admit a topological group structure
example (X : Type u) [TopologicalSpace X] [TopologyByExample.RigidSpace X] (h2 : ¬(TopologyByExample.HomeomorphismFixedPointProperty X)) :
    ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) :=
    TopologyByExample.HomeoGroups.rigid_not_hfpp_not_admitsGroup h2
-- rothberger-implies-menger: Rothberger spaces are Menger
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .sequence X) :
    TopologyByExample.CoverGames.Wins .point .fin .sequence X :=
    TopologyByExample.CoverGames.Wins.finite h1
-- rothberger-topological-manifold-implies-embeddable-in-real-line: A space that is Rothberger and a topological manifold is embeddable in the real line
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .sequence X) (h2 : TopologyByExample.LocalModels.Manifold false X) :
    TopologyByExample.EmbeddableInRealLine X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T347 _ _ hn h1 h2)
-- scattered-countable-spread-hereditarily-separable: Countable spread gives hereditary separability in scattered spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologyByExample.CountableSpread X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.Cardinals.Standard.hereditarilySeparable_of_scattered
-- scattered-implies-t-d: Scattered spaces are $T_D$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.TDSpace X :=
    TopologyByExample.ScatteredGaps.td
-- scattered-implies-t0: Scattered spaces are T₀
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    T0Space X :=
    inferInstance
-- scattered-locally-compact-second-countable-t2-implies-ordinal-space: Scattered locally compact second-countable Hausdorff spaces are ordinal spaces
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [LocallyCompactSpace X] [SecondCountableTopology X] [T2Space X] :
    TopologyByExample.OrdinalTopologySpace X :=
    TopologyByExample.Characterisations.ordinalTopologySpace_of_scattered_locallyCompact_secondCountable_t2
-- scattered-metric-subspaces-g-delta: Scattered subspaces of metric spaces are G-delta sets
noncomputable example := @TopologyByExample.isGδ_of_scatteredSpace
assert_standard_axioms TopologyByExample.isGδ_of_scatteredSpace
-- scattered-metrizable-implies-completely-metrizable: Scattered metrizable spaces are completely metrizable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.isCompletelyMetrizableSpace_of_scatteredSpace
-- scattered-metrizable-implies-ultranormal: Scattered metrizable spaces are ultranormal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.UltranormalSpace X :=
    TopologyByExample.Characterisations.ultranormalSpace_of_scattered_metrizable
-- scattered-no-isolated-implies-not-contractible: Scattered spaces without isolated points are not contractible
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    ¬(ContractibleSpace X) :=
    TopologyByExample.PolishSpaces.scattered_no_isolated_not_contractible h2
-- scattered-no-isolated-point-implies-subsingleton: A scattered space with no isolated point has at most one point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_scatteredSpace_of_not_hasIsolatedPoint h2
-- scattered-separable-implies-countable-pi-weight: Separable scattered spaces have countable $\pi$-weight
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologicalSpace.SeparableSpace X] :
    TopologyByExample.CountablePiWeight X :=
    TopologyByExample.CountablePiWeight.of_scattered
-- scattered-simply-connected-implies-strongly-zero-dimensional: A space that is scattered and simply connected is strongly zero-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [SimplyConnectedSpace X] :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T168 _ _ inferInstance inferInstance hn)
-- scattered-t1-finite-homeo-implies-finite: Scattered T₁ spaces with a finite homeomorphism group are finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [T1Space X] [TopologyByExample.FiniteHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.scattered_t1_finiteHomeo_finite
-- scattered-weight-at-most-c-implies-cardinality-at-most-c: Scattered spaces of weight at most continuum have cardinality at most continuum
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologyByExample.WeightAtMostContinuum X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.scattered_weightAtMostContinuum_cardAtMostContinuum
-- second-countable-cdh-implies-open-orbits: Second-countable countable dense homogeneous spaces have open orbits
example (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    TopologyByExample.OpenOrbitsSpace X :=
    TopologyByExample.OpenProblemTheorems.openOrbitsSpace_of_secondCountable_cdh
-- second-countable-implies-countable-k-network: A countable base is a countable $k$-network
example (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologyByExample.CountableKNetwork X :=
    TopologyByExample.CountableKNetwork.of_secondCountable
-- second-countable-implies-first-countable: Second countable spaces are first countable
example (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    FirstCountableTopology X :=
    inferInstance
-- second-countable-implies-weight-at-most-c: Second countable spaces have weight at most $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologyByExample.WeightAtMostContinuum X :=
    TopologyByExample.CompactHausdorff.secondCountable_weightAtMostContinuum
-- second-countable-linearly-orderable-implies-embeddable-in-real-line: Second-countable linearly orderable spaces embed in the real line
example (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.EmbeddableInRealLine X :=
    TopologyByExample.PolishSpaces.secondCountable_linearlyOrderable_embeddableInRealLine h2
-- second-countable-t0-implies-cardinality-at-most-c: Second countable T₀ spaces have cardinality at most $\mathfrak{c}$
example (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] [T0Space X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.secondCountable_t0_cardinalityAtMostContinuum
-- selective-ultrafilter-finite-partitions: Selectivity and finite partition properties
noncomputable example := @TopologyByExample.UltrafilterProperties.isSelective_iff_finiteRamsey
assert_standard_axioms TopologyByExample.UltrafilterProperties.isSelective_iff_finiteRamsey
-- selective-ultrafilter-p-point: Selective ultrafilters are P-points of the remainder
noncomputable example := @TopologyByExample.UltrafilterProperties.IsSelective.isPPoint
assert_standard_axioms TopologyByExample.UltrafilterProperties.IsSelective.isPPoint
-- semi-hausdorff-ultraparacompact-implies-urysohn: A space that is semi-Hausdorff and ultraparacompact is Urysohn
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SemiHausdorffSpace X] [TopologyByExample.UltraparacompactSpace X] :
    T25Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T138 _ _ inferInstance inferInstance hn)
-- semilocally-contractible-sequentially-discrete-implies-fully-t4: A space that is semilocally contractible and sequentially discrete is fully T₄
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.FullyT4Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T304 _ _ hn h1 inferInstance)
-- semilocally-contractible-stone-space-implies-cardinality-at-most-2-to-c: A space that is semilocally contractible and a Stone space has cardinality at most $2^{\mathfrak{c}}$
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) (h2 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T561 _ _ hn h1 h2)
-- semilocally-contractible-totally-disconnected-implies-alpha-2: A space that is semilocally contractible and totally disconnected is $\alpha_{2}$
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TotallyDisconnectedSpace X] :
    TopologyByExample.Alpha.Space .two X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T523 _ _ hn h1 inferInstance)
-- semilocally-contractible-totally-path-disconnected-implies-alpha-4: A space that is semilocally contractible and totally path disconnected is $\alpha_{4}$
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.Alpha.Space .four X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T521 _ _ hn h1 inferInstance)
-- semilocally-contractible-totally-path-disconnected-implies-well-filtered: A space that is semilocally contractible and totally path disconnected is well-filtered
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.WellFilteredSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T361 _ _ h1 inferInstance hn)
-- semilocally-contractible-totally-separated-implies-compact-open-homeo-group: A space that is semilocally contractible and totally separated has a compact-open topological homeomorphism group
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TotallySeparatedSpace X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T381 _ _ hn h1 inferInstance)
-- semilocally-contractible-ultrametrizable-implies-scott: A space that is semilocally contractible and ultrametrizable has the Scott topology
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [TopologyByExample.UltrametrizableSpace X] :
    TopologyByExample.ScottTopologySpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T288 _ _ hn h1 inferInstance)
-- semimetrizable-collectionwise-normal-implies-paracompact: Collectionwise normal semimetrizable spaces are paracompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.CollectionwiseNormalSpace X] [TopologyByExample.Develop.Semi X] :
    ParacompactSpace X :=
    TopologyByExample.SatD.semi_collectionwiseNormal_paracompact
-- semimetrizable-implies-symmetrizable: Semimetrizable spaces are symmetrizable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Semi X] :
    TopologyByExample.Develop.Symmetrizable X :=
    TopologyByExample.Develop.symm
-- semimetrizable-normal-implies-perfectly-normal: Normal semimetrizable spaces are perfectly normal
example (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.Develop.Semi X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.SatD.semi_normal_perfectlyNormal
-- semimetrizable-ultraparacompact-implies-has-countable-dispersion-set: A space that is semimetrizable and ultraparacompact has a countable dispersion set
example (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Semi X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.HasCountableDispersionSet X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T588 _ _ hn inferInstance inferInstance)
-- separable-cdh-abelian-implies-countable: Separable countable dense homogeneous spaces with abelian homeomorphism group are countable
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] :
    Countable X :=
    TopologyByExample.HomeoGroups.separable_cdh_abelian_countable
-- separable-compression-implies-submetrizable: Spaces with a separable metrizable compression are submetrizable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SeparableCompression X] :
    TopologyByExample.SubmetrizableSpace X :=
    TopologyByExample.SeparableCompression.submetrizable
-- separable-fully-t4-implies-lindelof: Separable fully T₄ spaces are Lindelöf
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.FullyT4Space X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_fullyT4Space
-- separable-locally-connected-lindelof-homogeneous-t1-nondegenerate-biconnected-implies-sigma-compact: Separable locally connected Lindelof homogeneous nondegenerate T1 biconnected spaces are sigma-compact
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [LocallyConnectedSpace X] [LindelofSpace X] [TopologyByExample.HomogeneousSpace X] [T1Space X] [Nontrivial X] [TopologyByExample.BiconnectedSpace X] :
    SigmaCompactSpace X :=
    TopologyByExample.sigmaCompactSpace_of_separable_locallyConnected_lindelof_homogeneous_t1_biconnected
-- separable-locally-connected-lindelof-t1-nondegenerate-biconnected-implies-not-cdh: Separable locally connected Lindelof nondegenerate T1 biconnected spaces are not countable dense homogeneous
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [LocallyConnectedSpace X] [LindelofSpace X] [T1Space X] [Nontrivial X] [TopologyByExample.BiconnectedSpace X] :
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) :=
    TopologyByExample.not_cdh_of_separable_locallyConnected_lindelof_t1_biconnected
-- separable-locally-connected-t1-nondegenerate-biconnected-cdh-implies-homogeneous: Separable locally connected nondegenerate T1 biconnected countable dense homogeneous spaces are homogeneous
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [LocallyConnectedSpace X] [T1Space X] [Nontrivial X] [TopologyByExample.BiconnectedSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.homogeneousSpace_of_separable_locallyConnected_t1_biconnected_cdh
-- separable-locally-connected-t1-nondegenerate-biconnected-implies-not-baire: Separable locally connected nondegenerate T1 biconnected spaces are not Baire
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [LocallyConnectedSpace X] [T1Space X] [Nontrivial X] [TopologyByExample.BiconnectedSpace X] :
    ¬(BaireSpace X) :=
    TopologyByExample.not_baireSpace_of_separable_locallyConnected_t1_biconnected
-- separable-metrizable-implies-second-countable: Separable metrizable spaces are second countable
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [TopologicalSpace.SeparableSpace X] :
    SecondCountableTopology X :=
    letI := TopologicalSpace.pseudoMetrizableSpaceUniformity X; haveI := TopologicalSpace.pseudoMetrizableSpaceUniformity_countably_generated X; UniformSpace.secondCountable_of_separable X
-- separable-omega-bounded-implies-compact: Separable ω-bounded spaces are compact
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] (h2 : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_separableSpace_of_omegaBounded h2
-- sequential-inverse-limit-projections: Surjective projections of an inverse limit
noncomputable example := @TopologyByExample.SequentialInverseLimit.surjective_projection
assert_standard_axioms TopologyByExample.SequentialInverseLimit.surjective_projection
-- sequential-no-injective-convergent-sequence-implies-alexandrov: Sequential spaces without nontrivial convergent sequences are Alexandrov
example (X : Type u) [TopologicalSpace X] [SequentialSpace X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    AlexandrovDiscrete X :=
    TopologyByExample.alexandrovDiscrete_of_sequentialSpace_of_not_hasNontrivialConvergentSequence h2
-- sequentially-discrete-sequentially-compact-implies-finite: Sequentially discrete, sequentially compact spaces are finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [SeqCompactSpace X] :
    Finite X :=
    TopologyByExample.SequentiallyDiscreteSpace.finite
-- sequentially-discrete-weakly-contractible-implies-core-compact: A space that is sequentially discrete and weakly contractible is core-compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.CoreCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T401 _ _ hn inferInstance h2)
-- sequentially-discrete-weakly-contractible-implies-countable-extent: A space that is sequentially discrete and weakly contractible has countable extent
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T187 _ _ hn inferInstance h2)
-- sequentially-discrete-weakly-contractible-implies-door: A space that is sequentially discrete and weakly contractible is a door space
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.DoorSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T453 _ _ hn inferInstance h2)
-- sequentially-discrete-weakly-contractible-implies-not-contains-beta-nat: A space that is sequentially discrete and weakly contractible does not contain a copy of $\beta\mathbb{N}$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ¬(TopologyByExample.ContainsBetaNat X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T194 _ _ hn inferInstance h2)
-- sequentially-discrete-weakly-contractible-implies-para-lindelof: A space that is sequentially discrete and weakly contractible is para-Lindelöf
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.ParaLindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T374 _ _ hn inferInstance h2)
-- sequentially-discrete-weakly-contractible-implies-sigma-locally-finite-k-network: A space that is sequentially discrete and weakly contractible has a σ-locally finite $k$-network
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.SigmaLocallyFiniteKNetwork X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T614 _ _ inferInstance hn h2)
-- sequentially-discrete-weakly-contractible-implies-well-filtered: A space that is sequentially discrete and weakly contractible is well-filtered
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.WellFilteredSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T071 _ _ inferInstance h2 hn)
-- sequentially-discrete-weakly-locally-simply-connected-implies-locally-relatively-compact: A space that is sequentially discrete and weakly locally simply connected is locally relatively compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T493 _ _ hn inferInstance h2)
-- sierpinski-rationals-characterisation: Sierpiński's characterisation of the rational numbers
example (X : Type u) [TopologicalSpace X] [Countable X] [TopologicalSpace.MetrizableSpace X] (h3 : ¬(TopologyByExample.HasIsolatedPoint X)) (h4 : ¬(IsEmpty X)) :
    Nonempty (X ≃ₜ ℚ) :=
    TopologyByExample.Characterisations.sierpinski_rationals (X := X) h3 h4
assert_standard_axioms TopologyByExample.Characterisations.sierpinski_rationals
-- sigma-compact-baire-punctiform-countable-homeo-implies-finite: Second-countable Hausdorff σ-compact punctiform Baire spaces with a countable homeomorphism group are finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] [T2Space X] [SecondCountableTopology X] [BaireSpace X] [SigmaCompactSpace X] [TopologyByExample.CountableHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.baire_punctiform_countableHomeo_finite
-- sigma-compact-hurewicz: Sigma compact spaces are Hurewicz
noncomputable example := @TopologyByExample.SelectionPrinciples.hurewicz_of_sigmaCompact
assert_standard_axioms TopologyByExample.SelectionPrinciples.hurewicz_of_sigmaCompact
-- sigma-compact-implies-omega-menger: σ-compact spaces are ω-Menger
example (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
    TopologyByExample.TargetSpaceClosures.omegaMenger_of_sigmaCompact
-- sigma-compact-regular-t1-punctiform-implies-zero-dimensional: Sigma-compact regular T1 punctiform spaces are zero-dimensional
example (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [RegularSpace X] [T1Space X] [TopologyByExample.PunctiformSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.PolishSpaces.sigmaCompact_regular_t1_punctiform_zeroDimensional
-- sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property: Nowhere locally compact σ-compact Hausdorff Baire spaces lack the fixed-point property
example (X : Type u) [TopologicalSpace X] [T2Space X] [BaireSpace X] [SigmaCompactSpace X] [TopologyByExample.NowhereLocallyCompactSpace X] :
    ¬(TopologyByExample.FixedPointProperty X) :=
    TopologyByExample.PolishSpaces.sigmaCompact_t2_baire_nowhereLocallyCompact_not_fixedPointProperty
-- sigma-compact-weakly-locally-compact-implies-sigma-locally-compact: σ-compact weakly locally compact spaces are σ-locally compact
example (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [WeaklyLocallyCompactSpace X] :
    SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X :=
    TopologyByExample.sigmaLocallyCompact_of_sigmaCompactSpace_of_weaklyLocallyCompactSpace
-- sigma-locally-compact-implies-sigma-compact: σ-locally compact spaces are σ-compact
example (X : Type u) [TopologicalSpace X] (h1 : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) :
    SigmaCompactSpace X :=
    TopologyByExample.sigmaCompactSpace_of_sigmaLocallyCompact h1
-- sigma-locally-finite-base-implies-first-countable: A σ-locally finite base implies first countability
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    FirstCountableTopology X :=
    inferInstance
-- sigma-locally-finite-k-network-lindelof-implies-countable-k-network: A σ-locally finite $k$-network in a Lindelöf space is countable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SigmaLocallyFiniteKNetwork X] [LindelofSpace X] :
    TopologyByExample.CountableKNetwork X :=
    TopologyByExample.SigmaLocallyFiniteKNetwork.countable_of_lindelof
-- simply-connected-aspherical-implies-weakly-contractible: Simply connected aspherical spaces are weakly contractible
example (X : Type u) [TopologicalSpace X] [SimplyConnectedSpace X] [TopologyByExample.AsphericalSpace X] :
    TopologyByExample.LocalHomotopy.WeakContractible (X) :=
    TopologyByExample.ForbiddenTriples.weakContractible_of_simplyConnected_aspherical
-- simply-connected-implies-finite-fundamental-group: Simply connected spaces have finite fundamental group
example (X : Type u) [TopologicalSpace X] [SimplyConnectedSpace X] :
    TopologyByExample.FiniteFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.simplyConnected_finiteFundamentalGroup
-- simply-connected-implies-nonempty: Simply connected spaces are nonempty
example (X : Type u) [TopologicalSpace X] [SimplyConnectedSpace X] :
    ¬(IsEmpty X) :=
    TopologyByExample.not_isEmpty_of_simplyConnectedSpace
-- slh-abelian-t0-implies-discrete: Strongly locally homogeneous T0 spaces with an abelian homeomorphism group are discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] [T0Space X] :
    DiscreteTopology X :=
    TopologyByExample.HomeoGroups.slh_abelian_t0_discrete
-- slh-uniquely-homogeneous-t0-implies-discrete: Strongly locally homogeneous uniquely homogeneous T0 spaces are discrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] [T0Space X] :
    DiscreteTopology X :=
    TopologyByExample.HomeoGroups.slh_uniquelyHomogeneous_t0_discrete
-- small-fiber-embedding-criterion: Embeddings from small-fibre approximations
noncomputable example := @TopologyByExample.SmallFiberEmbeddings.exists_embedding
assert_standard_axioms TopologyByExample.SmallFiberEmbeddings.exists_embedding
-- smyth-powerdomain-sober: The Smyth powerdomain of a regular Hausdorff space is sober
example (X : Type u) [TopologicalSpace X] :
    ((T2Space X) → (RegularSpace X) → (TopologyByExample.SoberSpace (TopologyByExample.SmythPowerdomain X))) :=
    TopologyByExample.SmythPowerdomain.soberSpace
-- smyth-powerdomain-t0: The Smyth powerdomain of any space is $T_0$
example (X : Type u) [TopologicalSpace X] :
    ((T0Space (TopologyByExample.SmythPowerdomain X))) :=
    TopologyByExample.SmythPowerdomain.t0Space
-- smyth-powerdomain-ultraconnected: The Smyth powerdomain is ultraconnected
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.UltraconnectedSpace (TopologyByExample.SmythPowerdomain X))) :=
    TopologyByExample.SmythPowerdomain.ultraconnectedSpace
-- sneider-compact-t2-gdelta-diagonal-metrizable: Compact Hausdorff spaces with a G-delta diagonal are metrizable (Šneider’s theorem)
noncomputable example := @TopologyByExample.CompactHausdorff.compact_t2_gDelta_diagonal_metrizable
assert_standard_axioms TopologyByExample.CompactHausdorff.compact_t2_gDelta_diagonal_metrizable
-- spectral-implies-coherent: Spectral spaces are coherent
example (X : Type u) [TopologicalSpace X] [SpectralSpace X] :
    TopologyByExample.CoherentSpace X :=
    TopologyByExample.Spectral.coherent
-- spectral-implies-compact: Spectral spaces are compact
example (X : Type u) [TopologicalSpace X] [SpectralSpace X] :
    CompactSpace X :=
    TopologyByExample.Spectral.compact
-- stone-cech-infinite-closed-copy: Infinite closed subsets of βℕ contain βℕ
noncomputable example := @TopologyByExample.StoneCechNaturals.exists_closedEmbedding_of_infinite_isClosed
assert_standard_axioms TopologyByExample.StoneCechNaturals.exists_closedEmbedding_of_infinite_isClosed
-- stone-cech-zero-set-compactification: The zero-set construction of the Stone–Čech compactification
noncomputable example := @TopologyByExample.ZeroSets.ZUltrafilter.zeroSet_compactification
assert_standard_axioms TopologyByExample.ZeroSets.ZUltrafilter.zeroSet_compactification
-- stone-cech-zero-set-extension: Extension from the zero-set compactification
noncomputable example := @TopologyByExample.ZeroSets.ZUltrafilter.existsUnique_extension_described
assert_standard_axioms TopologyByExample.ZeroSets.ZUltrafilter.existsUnique_extension_described
-- stone-space-implies-t2: Every space that is a Stone space is Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.StoneSpace.toT2 h1
-- stonean-implies-extremally-disconnected: Every space that is Stonean is extremally disconnected
example (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) :
    ExtremallyDisconnected X :=
    TopologyByExample.PropertyCombinations.Stonean.toExtremallyDisconnected h1
-- stonean-implies-t2: Every space that is Stonean is Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.Stonean.toT2 h1
-- strategically-k-rothberger-implies-strategically-k-menger: Strategically k-Rothberger spaces are strategically k-Menger
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .history X) :
    TopologyByExample.CoverGames.Wins .compact .fin .history X :=
    TopologyByExample.CoverGames.Wins.finite h1
-- strategically-rothberger-implies-strategically-menger: Strategically Rothberger spaces are strategically Menger
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    TopologyByExample.CoverGames.Wins .point .fin .history X :=
    TopologyByExample.CoverGames.Wins.finite h1
-- strong-s-refinement-of-real-sets: A strong S-space refinement of every aleph-one real set
noncomputable example := @TopologyByExample.TodorcevicStrongS.exists_strong_refinement_real
assert_standard_axioms TopologyByExample.TodorcevicStrongS.exists_strong_refinement_real
-- strongly-2-homogeneous-not-path-connected-implies-totally-path-disconnected: Non-path-connected strongly 2-homogeneous spaces are totally path disconnected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] (h2 : ¬(TopologyByExample.PathPreconnectedSpace X)) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_not_pathPreconnected_totallyPathDisconnected h2
-- strongly-2-homogeneous-not-t-d-implies-markov-k-menger: A space that is strongly 2-homogeneous and not $T_D$ is Markov k-Menger
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] (h2 : ¬(TopologyByExample.TDSpace X)) :
    TopologyByExample.CoverGames.Wins .compact .fin .current X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T218 _ _ hn inferInstance h2)
-- strongly-2-homogeneous-not-t1-implies-not-has-closed-point: A space that is strongly 2-homogeneous and not T₁ has no closed point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] (h2 : ¬(T1Space X)) :
    ¬(TopologyByExample.HasClosedPoint X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T719 _ _ hn inferInstance h2)
-- strongly-2-homogeneous-not-t1-implies-semiregular: A space that is strongly 2-homogeneous and not T₁ is semiregular
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] (h2 : ¬(T1Space X)) :
    TopologyByExample.SemiregularSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T690 _ _ hn inferInstance h2)
-- strongly-connected-completely-regular-implies-indiscrete: Strongly connected completely regular spaces are indiscrete
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] [CompletelyRegularSpace X] :
    IndiscreteTopology X :=
    TopologyByExample.indiscreteTopology_of_stronglyConnectedSpace_of_completelyRegularSpace
-- strongly-locally-homogeneous-uniquely-homogeneous-implies-finite: Every strongly locally homogeneous, uniquely homogeneous space is finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] :
    Finite X :=
    TopologyByExample.SampleTrivialResolutions.finite_of_stronglyLocallyHomogeneous_uniquelyHomogeneous
-- submetrizable-completely-regular-cardinality-at-most-2-to-c-implies-hereditarily-realcompact: Completely regular submetrizable spaces of cardinality at most $2^{\mathfrak{c}}$ are hereditarily realcompact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] [CompletelyRegularSpace X] (h3 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :
    TopologyByExample.HereditarilyRealcompactSpace X :=
    TopologyByExample.SatV3.hereditarilyRealcompactSpace_of_submetrizable h3
-- submetrizable-implies-strongly-kc: Submetrizable spaces are strongly KC
example (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.StronglyKCSpace X :=
    TopologyByExample.stronglyKC_of_submetrizable
-- subsingleton-acyclic-implies-contractible: Acyclic subsingleton spaces are contractible
example (X : Type u) [TopologicalSpace X] [Subsingleton X] [TopologyByExample.AcyclicSpace X] :
    ContractibleSpace X :=
    TopologyByExample.CWComplexes.subsingleton_acyclic_contractible
-- subsingleton-characterisation: A space with at most one point is the empty space or the one-point space
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    Nonempty (X ≃ₜ Empty) ∨ Nonempty (X ≃ₜ Unit) :=
    TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X)
assert_standard_axioms TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton
-- subsingleton-h-space-implies-contractible: Subsingleton H-spaces are contractible
example (X : Type u) [TopologicalSpace X] [Subsingleton X] [TopologyByExample.AdmitsHSpaceStructure X] :
    ContractibleSpace X :=
    TopologyByExample.CWComplexes.subsingleton_admitsHSpaceStructure_contractible
-- subsingleton-implies-strongly-locally-homogeneous: Spaces with at most one point are strongly locally homogeneous
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
    TopologyByExample.HomeoGroups.subsingleton_stronglyLocallyHomogeneousSpace
-- subsingleton-implies-torsion-homeomorphism-group: Spaces with at most one point have a torsion homeomorphism group
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.TorsionHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.subsingleton_torsionHomeomorphismGroup
-- subsingleton-implies-trivial-first-homology: Subsingleton spaces have trivial first homology
example (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.TrivialFirstHomologySpace X :=
    TopologyByExample.CWComplexes.subsingleton_trivialFirstHomology
-- subspace-first-countable: Subspaces of first countable spaces are first countable
noncomputable example := @TopologicalSpace.Subtype.firstCountableTopology
assert_standard_axioms TopologicalSpace.Subtype.firstCountableTopology
-- subspace-metrizable: Subspaces of metrizable spaces are metrizable
noncomputable example := @Topology.IsEmbedding.metrizableSpace
assert_standard_axioms Topology.IsEmbedding.metrizableSpace
-- subspace-r0: Subspaces of R₀ spaces are R₀
noncomputable example := @Topology.IsInducing.r0Space
assert_standard_axioms Topology.IsInducing.r0Space
-- subspace-t0: Subspaces of T₀ spaces are T₀
noncomputable example := @Topology.IsEmbedding.t0Space
assert_standard_axioms Topology.IsEmbedding.t0Space
-- successor-order-zero-dimensional: Clopen bases for orders with successors
noncomputable example := @TopologyByExample.zeroDimensional_of_succOrder
assert_standard_axioms TopologyByExample.zeroDimensional_of_succOrder
-- sum-abelian-fundamental-group: A disjoint sum has an abelian fundamental group iff both summands do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.AbelianFundamentalGroupSpace (X ⊕ Y)) ↔ (TopologyByExample.AbelianFundamentalGroupSpace X) ∧ (TopologyByExample.AbelianFundamentalGroupSpace Y) :=
    TopologyByExample.CWComplexes.sum_abelianFundamentalGroup_iff
-- sum-abelian-summand-countable-homeo: Sums distinguished by commutativity preserve countable homeomorphism groups
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((PreconnectedSpace X) → (TopologyByExample.AbelianHomeomorphismGroup Y) → (TopologyByExample.CountableHomeomorphismGroup X) → (TopologyByExample.CountableHomeomorphismGroup Y) → (TopologyByExample.AbelianHomeomorphismGroup X) ∨ (TopologyByExample.CountableHomeomorphismGroup (X ⊕ Y))) :=
    fun hc ha h0 h1 ↦ Or.elim (Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)) Or.inl fun hn ↦ Or.inr (by let _ := hc; let _ := ha; let _ := h0; let _ := h1; exact TopologyByExample.HomeoGroups.sum_countableHomeo_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_nonabelian_abelian (X := X) (Y := Y) hn))
-- sum-abelian-summand-hfpp-right: Sums distinguished by commutativity inherit the homeomorphism fixed-point property from the right
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((PreconnectedSpace X) → (TopologyByExample.AbelianHomeomorphismGroup Y) → (TopologyByExample.HomeomorphismFixedPointProperty Y) → (TopologyByExample.AbelianHomeomorphismGroup X) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (X ⊕ Y))) :=
    fun hc ha h0 ↦ Or.elim (Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)) Or.inl fun hn ↦ Or.inr (by let _ := hc; let _ := ha; let _ := h0; exact TopologyByExample.HomeoGroups.sum_hfpp_of_right_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_nonabelian_abelian (X := X) (Y := Y) hn))
-- sum-almost-discrete: Disjoint sums and almost discrete spaces
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.AlmostDiscreteSpace X) → (DiscreteTopology Y) → (TopologyByExample.AlmostDiscreteSpace (X ⊕ Y))) ∧ ((DiscreteTopology X) → (TopologyByExample.AlmostDiscreteSpace Y) → (TopologyByExample.AlmostDiscreteSpace (X ⊕ Y))) ∧ ((TopologyByExample.AlmostDiscreteSpace (X ⊕ Y)) → (TopologyByExample.AlmostDiscreteSpace X) ∨ (DiscreteTopology X)) ∧ ((TopologyByExample.AlmostDiscreteSpace (X ⊕ Y)) → (TopologyByExample.AlmostDiscreteSpace Y) ∨ (DiscreteTopology Y)) ∧ ((TopologyByExample.AlmostDiscreteSpace (X ⊕ Y)) → (TopologyByExample.AlmostDiscreteSpace X) → (TopologyByExample.AlmostDiscreteSpace Y) → False) ∧ ((TopologyByExample.AlmostDiscreteSpace (X ⊕ Y)) → (DiscreteTopology X) → (DiscreteTopology Y) → False) :=
    ⟨fun h1 h2 ↦ (let _ := h1; let _ := h2; TopologyByExample.GapTransfers.almostDiscreteSpace_sum_of_left), fun h1 h2 ↦ (let _ := h1; let _ := h2; TopologyByExample.GapTransfers.almostDiscreteSpace_sum_of_right), fun h ↦ (TopologyByExample.GapTransfers.almostDiscreteSpace_sum_iff.1 h).imp And.left And.left, fun h ↦ (TopologyByExample.GapTransfers.almostDiscreteSpace_sum_iff.1 h).elim (fun x ↦ Or.inr x.2) (fun x ↦ Or.inl x.2), fun h h1 h2 ↦ (TopologyByExample.GapTransfers.almostDiscreteSpace_sum_iff.1 h).elim (fun x ↦ let _ := x.2; let ⟨p, hp, _⟩ := h2.exists_not_isOpen_singleton; hp (isOpen_discrete {p})) (fun x ↦ let _ := x.1; let ⟨p, hp, _⟩ := h1.exists_not_isOpen_singleton; hp (isOpen_discrete {p})), fun h h1 h2 ↦ (TopologyByExample.GapTransfers.almostDiscreteSpace_sum_iff.1 h).elim (fun x ↦ let _ := h1; let ⟨p, hp, _⟩ := x.1.exists_not_isOpen_singleton; hp (isOpen_discrete {p})) (fun x ↦ let _ := h2; let ⟨p, hp, _⟩ := x.2.exists_not_isOpen_singleton; hp (isOpen_discrete {p}))⟩
-- sum-coherent: A disjoint sum is coherent iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.CoherentSpace (X ⊕ Y)) ↔ (TopologyByExample.CoherentSpace X) ∧ (TopologyByExample.CoherentSpace Y) :=
    TopologyByExample.coherentSpace_sum_iff
-- sum-compact: A disjoint sum is compact iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (CompactSpace (X ⊕ Y)) ↔ (CompactSpace X) ∧ (CompactSpace Y) :=
    TopologyByExample.compactSpace_sum_iff
-- sum-completely-metrizable: A disjoint sum is completely metrizable iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologicalSpace.IsCompletelyMetrizableSpace (X ⊕ Y)) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace X) ∧ (TopologicalSpace.IsCompletelyMetrizableSpace Y) :=
    TopologyByExample.isCompletelyMetrizableSpace_sum_iff
-- sum-countable-cdh-discrete: Countable summands of second-countable countable dense homogeneous spaces are discrete
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((SecondCountableTopology X) → (SecondCountableTopology Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (Countable X) → (DiscreteTopology X)) ∧ ((SecondCountableTopology X) → (SecondCountableTopology Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (Countable Y) → (DiscreteTopology Y)) :=
    ⟨fun _ _ _ ↦ (TopologyByExample.CdhOrbits.sum_discrete (Y := X) (Z := Y)).1, fun _ _ _ ↦ (TopologyByExample.CdhOrbits.sum_discrete (Y := X) (Z := Y)).2⟩
-- sum-countable: A disjoint sum is countable iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (Countable (X ⊕ Y)) ↔ (Countable X) ∧ (Countable Y) :=
    TopologyByExample.countable_sum_iff
-- sum-countably-compact: A disjoint sum is countably compact iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (CountablyCompactSpace (X ⊕ Y)) ↔ (CountablyCompactSpace X) ∧ (CountablyCompactSpace Y) :=
    TopologyByExample.countablyCompactSpace_sum_iff
-- sum-ctd-compact-open: Invariant-summand sum preserves compact-open topological homeomorphism group (sum-ctd)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial X] [Nonempty Y] :
    ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.CompactOpenHomeoGroup X) → (TopologyByExample.CompactOpenHomeoGroup Y) → (TopologyByExample.CompactOpenHomeoGroup (X ⊕ Y))) :=
    fun hc htd h1 h2 ↦ by let _ := hc; let _ := htd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_compactOpenHomeoGroup_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_nontrivial_totallyDisconnected (X := X) (Y := Y))
-- sum-ctd-hfpp-right: Invariant-summand sum inherits HFPP from right summand (sum-ctd)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial X] [Nonempty Y] :
    ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.HomeomorphismFixedPointProperty Y) → (TopologyByExample.HomeomorphismFixedPointProperty (X ⊕ Y))) :=
    fun hc htd h1 ↦ by let _ := hc; let _ := htd; let _ := h1; exact TopologyByExample.HomeoGroups.sum_hfpp_of_right_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_nontrivial_totallyDisconnected (X := X) (Y := Y))
-- sum-dim-at-most-one: A disjoint sum has dimension at most one iff both summands do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.DimAtMostOneSpace (X ⊕ Y)) ↔ (TopologyByExample.DimAtMostOneSpace X) ∧ (TopologyByExample.DimAtMostOneSpace Y) :=
    TopologyByExample.PolishSpaces.sum_dimAtMostOne_iff
-- sum-discrete-crowded-symmetry: Symmetry properties of a disjoint sum of a discrete and a crowded space
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologicalSpace.SeparableSpace X) → (TopologicalSpace.SeparableSpace Y) → (DiscreteTopology X) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (TopologyByExample.HasIsolatedPoint Y) ∨ (TopologyByExample.CountableDenseHomogeneousSpace X)) ∧ ((TopologicalSpace.SeparableSpace X) → (TopologicalSpace.SeparableSpace Y) → (DiscreteTopology X) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (TopologyByExample.HasIsolatedPoint Y) ∨ (TopologyByExample.CountableDenseHomogeneousSpace Y)) ∧ ((DiscreteTopology X) → (TopologyByExample.RigidSpace X) → (TopologyByExample.RigidSpace Y) → (TopologyByExample.HasIsolatedPoint Y) ∨ (TopologyByExample.RigidSpace (X ⊕ Y))) ∧ ((TopologyByExample.HasIsolatedPoint X) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → (DiscreteTopology Y)) ∧ ((TopologyByExample.HasIsolatedPoint Y) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → (DiscreteTopology X)) :=
    ⟨fun h1 h2 h3 h4 ↦ by let := h1; let := h2; let := h3; exact (Classical.em (TopologyByExample.HasIsolatedPoint Y)).imp id fun hY ↦ ((TopologyByExample.PolishSpaces.sum_cdh_iff_of_discrete_noIsolatedPoint hY).1 h4).1, fun h1 h2 h3 h4 ↦ by let := h1; let := h2; let := h3; exact (Classical.em (TopologyByExample.HasIsolatedPoint Y)).imp id fun hY ↦ ((TopologyByExample.PolishSpaces.sum_cdh_iff_of_discrete_noIsolatedPoint hY).1 h4).2, fun h1 h2 h3 ↦ by let := h1; exact (Classical.em (TopologyByExample.HasIsolatedPoint Y)).imp id fun hY ↦ ((TopologyByExample.PolishSpaces.sum_rigid_iff_of_discrete_noIsolatedPoint hY).2 ⟨h2, h3⟩), fun h1 h2 ↦ by let := h1; exact by_contra fun hY ↦ TopologyByExample.PolishSpaces.sum_not_homogeneous_of_hasIsolatedPoint_not_discrete hY h2, fun h1 h2 ↦ by let := h1; exact by_contra fun hX ↦ TopologyByExample.PolishSpaces.sum_not_homogeneous_of_not_discrete_hasIsolatedPoint hX h2⟩
-- sum-discrete: A disjoint sum is discrete iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (DiscreteTopology (X ⊕ Y)) ↔ (DiscreteTopology X) ∧ (DiscreteTopology Y) :=
    TopologyByExample.discreteTopology_sum_iff
-- sum-dn-compact-open: Invariant-summand sum preserves compact-open topological homeomorphism group (sum-dn)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology X) → (TopologyByExample.CompactOpenHomeoGroup X) → (TopologyByExample.CompactOpenHomeoGroup Y) → (TopologyByExample.HasIsolatedPoint Y) ∨ (TopologyByExample.CompactOpenHomeoGroup (X ⊕ Y))) :=
    fun hd h1 h2 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint Y)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_compactOpenHomeoGroup_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_discrete_noIso (X := X) (Y := Y) hno))
-- sum-dn-finitely-many-orbits-left: Invariant-summand sum reflects finitely many orbits to left summand (sum-dn)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology X) → (TopologyByExample.FinitelyManyOrbitsSpace (X ⊕ Y)) → (TopologyByExample.HasIsolatedPoint Y) ∨ (TopologyByExample.FinitelyManyOrbitsSpace X)) :=
    fun hd h1 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint Y)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; exact (TopologyByExample.HomeoGroups.sum_finitelyManyOrbits_reflects_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_discrete_noIso (X := X) (Y := Y) hno)).1)
-- sum-dn-finitely-many-orbits-right: Invariant-summand sum reflects finitely many orbits to right summand (sum-dn)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology X) → (TopologyByExample.FinitelyManyOrbitsSpace (X ⊕ Y)) → (TopologyByExample.HasIsolatedPoint Y) ∨ (TopologyByExample.FinitelyManyOrbitsSpace Y)) :=
    fun hd h1 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint Y)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; exact (TopologyByExample.HomeoGroups.sum_finitelyManyOrbits_reflects_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_discrete_noIso (X := X) (Y := Y) hno)).2)
-- sum-dn-open-orbits-left: Invariant-summand sum reflects open orbits to left summand (sum-dn)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology X) → (TopologyByExample.OpenOrbitsSpace (X ⊕ Y)) → (TopologyByExample.HasIsolatedPoint Y) ∨ (TopologyByExample.OpenOrbitsSpace X)) :=
    fun hd h1 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint Y)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; exact (TopologyByExample.HomeoGroups.sum_openOrbits_reflects_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_discrete_noIso (X := X) (Y := Y) hno)).1)
-- sum-eberlein-compact: A disjoint sum is Eberlein compact iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.EberleinCompactSpace (X ⊕ Y)) ↔ (TopologyByExample.EberleinCompactSpace X) ∧ (TopologyByExample.EberleinCompactSpace Y) :=
    TopologyByExample.CompactHausdorff.eberleinCompactSpace_sum_iff
-- sum-f-space: A disjoint sum is an F-space iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.FSpace (X ⊕ Y)) ↔ (TopologyByExample.FSpace X) ∧ (TopologyByExample.FSpace Y) :=
    TopologyByExample.CompactHausdorff.fSpace_sum_iff
-- sum-finite-dimensional: A disjoint sum is finite-dimensional iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.FiniteDimensionalSpace (X ⊕ Y)) ↔ (TopologyByExample.FiniteDimensionalSpace X) ∧ (TopologyByExample.FiniteDimensionalSpace Y) :=
    TopologyByExample.PolishSpaces.sum_finiteDimensional_iff
-- sum-finite-fundamental-group: A disjoint sum has a finite fundamental group iff both summands do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.FiniteFundamentalGroupSpace (X ⊕ Y)) ↔ (TopologyByExample.FiniteFundamentalGroupSpace X) ∧ (TopologyByExample.FiniteFundamentalGroupSpace Y) :=
    TopologyByExample.CWComplexes.sum_finiteFundamentalGroup_iff
-- sum-finitely-generated-fundamental-group: A disjoint sum has a finitely generated fundamental group iff both summands do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.FinitelyGeneratedFundamentalGroupSpace (X ⊕ Y)) ↔ (TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X) ∧ (TopologyByExample.FinitelyGeneratedFundamentalGroupSpace Y) :=
    TopologyByExample.CWComplexes.sum_finitelyGeneratedFundamentalGroup_iff
-- sum-finitely-generated-homology: A disjoint sum has finitely generated total homology iff both summands do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.FinitelyGeneratedHomologySpace (X ⊕ Y)) ↔ (TopologyByExample.FinitelyGeneratedHomologySpace X) ∧ (TopologyByExample.FinitelyGeneratedHomologySpace Y) :=
    TopologyByExample.CWComplexes.sum_finitelyGeneratedHomology_iff
-- sum-finitely-many-orbits: A disjoint sum of spaces with finitely many orbits has finitely many orbits
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.FinitelyManyOrbitsSpace X] [TopologyByExample.FinitelyManyOrbitsSpace Y] :
    TopologyByExample.FinitelyManyOrbitsSpace (X ⊕ Y) :=
    TopologyByExample.HomeoGroups.sum_finitelyManyOrbits
-- sum-has-countable-dispersion-set: A disjoint sum has a countable dispersion set iff both summands do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.HasCountableDispersionSet (X ⊕ Y)) ↔ (TopologyByExample.HasCountableDispersionSet X) ∧ (TopologyByExample.HasCountableDispersionSet Y) :=
    TopologyByExample.PolishSpaces.sum_hasCountableDispersionSet_iff
-- sum-hereditarily-collectionwise-normal: A disjoint sum is hereditarily collectionwise normal iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.HereditarilyCollectionwiseNormalSpace (X ⊕ Y)) ↔ (TopologyByExample.HereditarilyCollectionwiseNormalSpace X) ∧ (TopologyByExample.HereditarilyCollectionwiseNormalSpace Y) :=
    TopologyByExample.SatX2.hereditarilyCollectionwiseNormal_sum_iff
-- sum-hereditarily-separable: A disjoint sum is hereditarily separable iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.HereditarilySeparableSpace (X ⊕ Y)) ↔ (TopologyByExample.HereditarilySeparableSpace X) ∧ (TopologyByExample.HereditarilySeparableSpace Y) :=
    TopologyByExample.CompactHausdorff.hereditarilySeparableSpace_sum_iff
-- sum-kc-square: The KC square property in disjoint sums
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.KCSquare (X ⊕ Y)) ↔ (TopologyByExample.KCSquare X) ∧ (TopologyByExample.KCSquare Y) :=
    TopologyByExample.kcSquare_sum_iff
-- sum-limit-point-compact: A disjoint sum is limit point compact iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (∀ s : Set (X ⊕ Y), s.Infinite → ∃ x, AccPt x (𝓟 s)) ↔ (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) ∧ (∀ s : Set Y, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.limitPointCompact_sum_iff
-- sum-locally-orderable-reflects: A summand of a locally orderable sum is locally orderable
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.LocallyOrderableSpace (X ⊕ Y)) → (TopologyByExample.LocallyOrderableSpace X)) ∧ ((TopologyByExample.LocallyOrderableSpace (X ⊕ Y)) → (TopologyByExample.LocallyOrderableSpace Y)) :=
    ⟨fun h ↦ @TopologyByExample.SatX2.locallyOrderable_left_of_sum X Y _ _ h, fun h ↦ @TopologyByExample.SatX2.locallyOrderable_right_of_sum X Y _ _ h⟩
-- sum-locally-orderable: Disjoint sums of two locally orderable spaces are locally orderable
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.LocallyOrderableSpace X] [TopologyByExample.LocallyOrderableSpace Y] :
    TopologyByExample.LocallyOrderableSpace (X ⊕ Y) :=
    TopologyByExample.LocallyOrderableSpace.sum
-- sum-nd-abelian-homeo: Invariant-summand sum preserves abelian homeomorphism group (sum-nd)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology Y) → (TopologyByExample.AbelianHomeomorphismGroup X) → (TopologyByExample.AbelianHomeomorphismGroup Y) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.AbelianHomeomorphismGroup (X ⊕ Y))) :=
    fun hd h1 h2 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint X)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_abelian_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_noIso_discrete (X := X) (Y := Y) hno))
-- sum-nd-countable-homeo: Invariant-summand sum preserves countable homeomorphism group (sum-nd)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology Y) → (TopologyByExample.CountableHomeomorphismGroup X) → (TopologyByExample.CountableHomeomorphismGroup Y) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.CountableHomeomorphismGroup (X ⊕ Y))) :=
    fun hd h1 h2 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint X)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_countableHomeo_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_noIso_discrete (X := X) (Y := Y) hno))
-- sum-nd-finite-homeo: Invariant-summand sum preserves finite homeomorphism group (sum-nd)
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((DiscreteTopology Y) → (TopologyByExample.FiniteHomeomorphismGroup X) → (TopologyByExample.FiniteHomeomorphismGroup Y) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.FiniteHomeomorphismGroup (X ⊕ Y))) :=
    fun hd h1 h2 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint X)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_finiteHomeo_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_noIso_discrete (X := X) (Y := Y) hno))
-- sum-not-hereditarily-connected: Disjoint sums of nonempty spaces are not hereditarily connected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.HereditarilyConnectedSpace (X ⊕ Y)) → False) :=
    TopologyByExample.GapTransfers.not_hereditarilyConnectedSpace_sum
-- sum-not-hyperconnected: A disjoint sum of two nonempty spaces is not hyperconnected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((PreirreducibleSpace (X ⊕ Y)) → False) :=
    TopologyByExample.not_preirreducibleSpace_sum
-- sum-nowhere-locally-compact: A disjoint sum is nowhere locally compact iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.NowhereLocallyCompactSpace (X ⊕ Y)) ↔ (TopologyByExample.NowhereLocallyCompactSpace X) ∧ (TopologyByExample.NowhereLocallyCompactSpace Y) :=
    TopologyByExample.PolishSpaces.sum_nowhereLocallyCompact_iff
-- sum-p-space-reflects: Disjoint sum reflects being a P-space
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.PSpace (X ⊕ Y)) → (TopologyByExample.PSpace X)) ∧ ((TopologyByExample.PSpace (X ⊕ Y)) → (TopologyByExample.PSpace Y)) :=
    ⟨fun h ↦ TopologyByExample.sum_pSpace_reflects_left (X := X) (Y := Y) h, fun h ↦ TopologyByExample.sum_pSpace_reflects_right (X := X) (Y := Y) h⟩
-- sum-radial: A disjoint sum is radial iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.RadialSpace (X ⊕ Y)) ↔ (TopologyByExample.RadialSpace X) ∧ (TopologyByExample.RadialSpace Y) :=
    TopologyByExample.CompactHausdorff.radialSpace_sum_iff
-- sum-realcompact: A disjoint sum is realcompact iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.RealcompactSpace (X ⊕ Y)) ↔ (TopologyByExample.RealcompactSpace X) ∧ (TopologyByExample.RealcompactSpace Y) :=
    TopologyByExample.realcompactSpace_sum_iff
-- sum-sequentially-compact: A disjoint sum is sequentially compact iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (SeqCompactSpace (X ⊕ Y)) ↔ (SeqCompactSpace X) ∧ (SeqCompactSpace Y) :=
    TopologyByExample.seqCompactSpace_sum_iff
-- sum-sigma-locally-finite-base: A disjoint sum has a $\sigma$-locally finite base iff both summands do
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.SigmaLocallyFiniteBase (X ⊕ Y)) ↔ (TopologyByExample.SigmaLocallyFiniteBase X) ∧ (TopologyByExample.SigmaLocallyFiniteBase Y) :=
    TopologyByExample.CoreSumTransfers.sigmaLocallyFiniteBase_sum_iff
-- sum-strongly-locally-homogeneous: Strong local homogeneity in disjoint sums
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.StronglyLocallyHomogeneousSpace (X ⊕ Y)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Y) :=
    TopologyByExample.HomeoGroups.sum_slh_iff
-- sum-totally-disconnected: A disjoint sum is totally disconnected iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    (TotallyDisconnectedSpace (X ⊕ Y)) ↔ (TotallyDisconnectedSpace X) ∧ (TotallyDisconnectedSpace Y) :=
    TopologyByExample.totallyDisconnectedSpace_sum_iff
-- sum-ultraconnected-summands: If a disjoint sum is ultraconnected, so are both summands
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.UltraconnectedSpace (X ⊕ Y)) → (TopologyByExample.UltraconnectedSpace X)) ∧ ((TopologyByExample.UltraconnectedSpace (X ⊕ Y)) → (TopologyByExample.UltraconnectedSpace Y)) :=
    ⟨fun _ ↦ TopologyByExample.ultraconnectedSpace_of_sum_left (Y := Y), fun _ ↦ TopologyByExample.ultraconnectedSpace_of_sum_right (X := X)⟩
-- symmetrizable-implies-t1: Symmetrizable spaces are $T_1$
example (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Symmetrizable X] :
    T1Space X :=
    TopologyByExample.Develop.t1
-- t0-admits-group-implies-t2: T0 topological groups are Hausdorff
example (X : Type u) [TopologicalSpace X] [T0Space X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    T2Space X :=
    TopologyByExample.HomeoGroups.t0_admitsGroup_t2
-- t0-alexandrov-second-countable-implies-countable: Second countable Alexandrov T₀ spaces are countable
example (X : Type u) [TopologicalSpace X] [T0Space X] [AlexandrovDiscrete X] [SecondCountableTopology X] :
    Countable X :=
    TopologyByExample.countable_of_alexandrovDiscrete_of_secondCountableTopology
-- t0-countable-dimensional-noetherian-implies-countable: Countable-dimensional Noetherian T₀ spaces are countable
example (X : Type u) [TopologicalSpace X] [T0Space X] [TopologyByExample.CountableDimensionalSpace X] [TopologicalSpace.NoetherianSpace X] :
    Countable X :=
    TopologyByExample.countable_of_countableDimensional_noetherian
-- t0-normal-dispersion-point-locally-connected-implies-countably-metacompact: T₀ normal locally connected spaces with a dispersion point are countably metacompact
example (X : Type u) [TopologicalSpace X] [T0Space X] [NormalSpace X] [TopologyByExample.HasDispersionPoint X] [LocallyConnectedSpace X] :
    TopologyByExample.CountablyMetacompactSpace X :=
    TopologyByExample.countablyMetacompactSpace_of_t0_normal_hasDispersionPoint_locallyConnected
-- t1-first-countable-almost-discrete-implies-completely-metrizable: First countable almost discrete T₁ spaces are completely metrizable
example (X : Type u) [TopologicalSpace X] [T1Space X] [FirstCountableTopology X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.isCompletelyMetrizableSpace_of_almostDiscreteSpace
-- t1-first-countable-coherent-baire-implies-t2: Coherent first-countable Baire T₁ spaces are Hausdorff
example (X : Type u) [TopologicalSpace X] [T1Space X] [FirstCountableTopology X] [TopologyByExample.CoherentSpace X] [BaireSpace X] :
    T2Space X :=
    TopologyByExample.t2Space_of_t1_firstCountable_coherent_baire
-- t1-implies-t0: T₁ spaces are T₀
example (X : Type u) [TopologicalSpace X] [T1Space X] :
    T0Space X :=
    inferInstance
-- t1-limit-point-compact-implies-countably-compact: Limit point compact T₁ spaces are countably compact
example (X : Type u) [TopologicalSpace X] [T1Space X] (h2 : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :
    CountablyCompactSpace X :=
    TopologyByExample.countablyCompactSpace_of_limitPointCompact h2
-- t1-menger-implies-van-douwen-d-space: A space that is T₁ and Menger is a D-space in the sense of van Douwen
example (X : Type u) [TopologicalSpace X] [T1Space X] (h2 : TopologyByExample.CoverGames.Wins .point .fin .sequence X) :
    TopologyByExample.VanDouwenDSpace (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k6_1 _ _ inferInstance h2 hn)
-- t1-p-space-implies-countable-dense-homogeneous: T₁ P-spaces are countable dense homogeneous
example (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.PSpace X] :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    TopologyByExample.PSpace.countableDenseHomogeneousSpace_of_t1Space
-- t1-p-space-implies-countable-sets-closed: Countable subsets of T₁ P-spaces are closed
example (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.PSpace X] :
    TopologyByExample.CountableSetsClosed X :=
    TopologyByExample.countableSetsClosed_of_t1_pSpace
-- t1-scattered-implies-sober: Scattered T₁ spaces are sober
example (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.HarvestedImplications.sober_of_t1_scattered
-- t1-slh-torsion-implies-finitely-many-orbits: Strongly locally homogeneous T₁ spaces with a torsion homeomorphism group have finitely many orbits
example (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] [TopologyByExample.TorsionHomeomorphismGroup X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    TopologyByExample.HomeoGroups.finitelyManyOrbits_of_slh_torsion
-- t2-cardinality-less-than-c-implies-totally-path-disconnected: Hausdorff spaces of cardinality less than the continuum are totally path disconnected
example (X : Type u) [TopologicalSpace X] [T2Space X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.totallyPathDisconnectedSpace_of_mk_lt_continuum h2
-- t2-implies-kc-square: Hausdorff spaces have KC squares
example (X : Type u) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.KCSquare X :=
    TopologyByExample.kcSquare_of_t2Space
-- t2-implies-semi-hausdorff: Hausdorff spaces are semi-Hausdorff
example (X : Type u) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.SemiHausdorffSpace X :=
    TopologyByExample.SemiHausdorffSpace.of_t2
-- t2-sequential-weight-at-most-c-implies-cardinality-at-most-c: Hausdorff sequential spaces of weight at most continuum have cardinality at most continuum
example (X : Type u) [TopologicalSpace X] [T2Space X] [SequentialSpace X] [TopologyByExample.WeightAtMostContinuum X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.t2_sequential_weightAtMostContinuum_cardAtMostContinuum
-- topological-manifold-implies-t2: Topological manifolds are Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold false X) :
    T2Space X :=
    TopologyByExample.LocalModels.hausdorff h1
-- topological-manifold-with-boundary-implies-t2: Topological manifolds with boundary are Hausdorff
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold true X) :
    T2Space X :=
    TopologyByExample.LocalModels.hausdorff h1
-- toronto-almost-discrete-implies-finite: Every almost discrete Toronto space is finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.TorontoSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    Finite X :=
    TopologyByExample.TorontoSpace.finite_of_almostDiscrete
-- totally-disconnected-connected-quasicomponents-implies-totally-separated: Totally disconnected spaces with connected quasicomponents are totally separated
example (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] [TopologyByExample.ConnectedQuasicomponents X] :
    TotallySeparatedSpace X :=
    TopologyByExample.ConnectedQuasicomponents.totallySeparated
-- totally-disconnected-implies-totally-path-disconnected: Totally disconnected spaces are totally path disconnected
example (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    inferInstance
-- totally-disconnected-weakly-contractible-implies-k2-space: A space that is totally disconnected and weakly contractible is compactly generated
example (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    CompactlyGeneratedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T366 _ _ hn inferInstance h2)
-- totally-disconnected-weakly-contractible-implies-meta-lindelof: A space that is totally disconnected and weakly contractible is meta-Lindelöf
example (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.MetaLindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T209 _ _ hn inferInstance h2)
-- totally-disconnected-weakly-contractible-implies-rigid: A space that is totally disconnected and weakly contractible is rigid
example (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.RigidSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T245 _ _ hn inferInstance h2)
-- totally-disconnected-weakly-contractible-implies-strategically-k-menger: A space that is totally disconnected and weakly contractible is strategically k-Menger
example (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.CoverGames.Wins .compact .fin .history X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T859 _ _ hn inferInstance h2)
-- totally-disconnected-weakly-contractible-implies-submetacompact: A space that is totally disconnected and weakly contractible is submetacompact
example (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.SubmetacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T207 _ _ hn inferInstance h2)
-- totally-disconnected-weakly-locally-contractible-implies-radial: A space that is totally disconnected and weakly locally contractible is radial
example (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.RadialSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T217 _ _ hn inferInstance h2)
-- totally-path-disconnected-implies-aspherical: Totally path disconnected spaces are aspherical
example (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.AsphericalSpace X :=
    TopologyByExample.TotallyPathDisconnectedSpace.asphericalSpace
-- totally-path-disconnected-implies-t1: Totally path disconnected spaces are T₁
example (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    T1Space X :=
    inferInstance
-- totally-path-disconnected-path-connected-implies-subsingleton: A totally path disconnected, path connected space has at most one point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.TotallyPathDisconnectedSpace.subsingleton
-- totally-path-disconnected-weakly-contractible-implies-not-has-cut-point: A space that is totally path disconnected and weakly contractible has no cut point
example (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ¬(TopologyByExample.HasCutPoint X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T546 _ _ hn inferInstance h2)
-- totally-separated-implies-urysohn: Totally separated spaces are Urysohn
example (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] :
    T25Space X :=
    inferInstance
-- totally-separated-weakly-contractible-implies-finite-dimensional: A space that is totally separated and weakly contractible is finite-dimensional
example (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.FiniteDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T799 _ _ hn inferInstance h2)
-- totally-separated-weakly-contractible-implies-not-nondegenerate: A space that is totally separated and weakly contractible is degenerate
example (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ¬(Nontrivial X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T197 _ _ hn inferInstance h2)
-- tower-number-regular: The tower number is a regular cardinal
noncomputable example := @TopologyByExample.isRegular_towerNumber
assert_standard_axioms TopologyByExample.isRegular_towerNumber
-- towers-exist: Towers exist
noncomputable example := @TopologyByExample.exists_isTower_toType
assert_standard_axioms TopologyByExample.exists_isTower_toType
-- twin-points: Points with the same punctured neighbourhoods
noncomputable example := @TopologyByExample.closure_mem_nhds_of_nhdsNE_eq
assert_standard_axioms TopologyByExample.closure_mem_nhds_of_nhdsNE_eq
-- tychonoff-implies-completely-regular: Every space that is Tychonoff is completely regular
example (X : Type u) [TopologicalSpace X] (h1 : CompletelyRegularSpace X ∧ T2Space X) :
    CompletelyRegularSpace X :=
    TopologyByExample.PropertyCombinations.Tychonoff.toCompletelyRegular h1
-- ultraconnected-biconnected-not-dispersion-implies-completely-normal: Ultraconnected biconnected spaces without a dispersion point are completely normal
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.BiconnectedSpace X] (h3 : ¬(TopologyByExample.HasDispersionPoint X)) :
    CompletelyNormalSpace X :=
    TopologyByExample.completelyNormalSpace_of_ultraconnected_biconnected_not_dispersion h3
-- ultraconnected-biconnected-not-dispersion-implies-finite: Ultraconnected biconnected spaces without a dispersion point are finite
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.BiconnectedSpace X] (h3 : ¬(TopologyByExample.HasDispersionPoint X)) :
    Finite X :=
    TopologyByExample.finite_of_ultraconnected_biconnected_not_dispersion h3
-- ultraconnected-countably-metacompact-implies-countably-compact: Ultraconnected countably metacompact spaces are countably compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.CountablyMetacompactSpace X] :
    CountablyCompactSpace X :=
    TopologyByExample.countablyCompactSpace_of_ultraconnectedSpace_of_countablyMetacompactSpace
-- ultraconnected-dispersion-implies-compact: Ultraconnected spaces with dispersion points are compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.HasDispersionPoint X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_ultraconnectedSpace_of_hasDispersionPoint
-- ultraconnected-implies-limit-point-compact: Ultraconnected spaces are limit point compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.limitPointCompact_of_ultraconnectedSpace
-- ultraconnected-implies-strongly-connected: Ultraconnected spaces are strongly connected
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    inferInstance
-- ultrametrizable-implies-metrizable: Ultrametrizable spaces are metrizable
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltrametrizableSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.metrizable_of_ultrametrizable
-- ultranormal-implies-strongly-zero-dimensional: Ultranormal spaces are strongly zero-dimensional
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltranormalSpace X] :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
    TopologyByExample.strong_of_ultranormal
-- ultraparacompact-unique-sequential-limits-implies-has-countable-dispersion-set: A space that is ultraparacompact and has unique sequential limits has a countable dispersion set
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraparacompactSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    TopologyByExample.HasCountableDispersionSet X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T266 _ _ hn inferInstance inferInstance)
-- uncountable-naturals-power-not-countably-metacompact: Uncountable powers of the discrete naturals are not countably metacompact
noncomputable example := @TopologyByExample.NaturalsPowerMetacompact.not_countablyMetacompactSpace_of_embedding
assert_standard_axioms TopologyByExample.NaturalsPowerMetacompact.not_countablyMetacompactSpace_of_embedding
-- uniform-cone-cardinality-at-most-c: Uniform-height cones and cardinality at most continuum
example (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk (TopologyByExample.UniformCone X) ≤ Cardinal.continuum) ↔ (Cardinal.mk X ≤ Cardinal.continuum) :=
    TopologyByExample.CompactHausdorff.uniformCone_cardinalityAtMostContinuum_iff
-- uniform-cone-compact-reflection: Compactness of a uniform-height cone passes to its original space
example (X : Type u) [TopologicalSpace X] :
    ((CompactSpace (TopologyByExample.UniformCone X)) → (CompactSpace X)) :=
    fun h ↦ TopologyByExample.UniformCone.compactSpace_iff.mp h
-- uniform-cone-dyadic-reflection: Dyadicity of a uniform-height cone passes to its underlying space
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.DyadicSpace (TopologyByExample.UniformCone X)) → (TopologyByExample.DyadicSpace X)) :=
    fun _ ↦ TopologyByExample.CompactHausdorff.dyadic_of_uniformCone_dyadic
-- uniform-cone-eberlein-compact: Uniform-height cones and Eberlein compactness
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone X)) ↔ (TopologyByExample.EberleinCompactSpace X) :=
    TopologyByExample.CompactHausdorff.uniformCone_eberleinCompact_iff
-- uniform-cone-locally-connected-reflection: Local connectedness of a uniform-height cone passes to its original space
example (X : Type u) [TopologicalSpace X] :
    ((LocallyConnectedSpace (TopologyByExample.UniformCone X)) → (LocallyConnectedSpace X)) :=
    fun _ ↦ TopologyByExample.UniformCone.locallyConnectedSpace_of
-- uniform-cone-menger: The uniform-height cone over a Menger space is Menger
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .sequence X) :
    TopologyByExample.CoverGames.Wins .point .fin .sequence (TopologyByExample.UniformCone X) :=
    TopologyByExample.SatX3.wins_uniformCone h1
-- uniform-cone-metrizable-reflection: Metrizability of a uniform-height cone passes to its original space
example (X : Type u) [TopologicalSpace X] :
    ((TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone X)) → (TopologicalSpace.MetrizableSpace X)) :=
    fun _ ↦ TopologyByExample.UniformCone.metrizableSpace_of
-- uniform-cone-not-f-space: Uniform-height cones over nonempty spaces are not F-spaces
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.FSpace (TopologyByExample.UniformCone X)) → False) :=
    TopologyByExample.CompactHausdorff.uniformCone_not_fSpace
-- uniform-cone-not-radial-non-countably-tight: Uniform-height cones over non-countably-tight spaces are not radial
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.RadialSpace (TopologyByExample.UniformCone X)) → (TopologyByExample.CountablyTightSpace X)) :=
    fun hq ↦ by_contra fun hnp ↦ TopologyByExample.CompactHausdorff.uniformCone_not_radial_of_not_countablyTight hnp hq
-- uniform-cone-path-connected: Uniform-height cones are path connected
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone X))) :=
    inferInstance
-- uniform-cone-perfectly-normal-compact: Compact perfectly normal Hausdorff spaces have perfectly normal uniform-height cones
example (X : Type u) [TopologicalSpace X] [Nonempty X] :
    ((CompactSpace X) → (T2Space X) → (PerfectlyNormalSpace X) → (PerfectlyNormalSpace (TopologyByExample.UniformCone X))) :=
    fun _ _ _ ↦ TopologyByExample.UniformCone.perfectlyNormalSpace
-- uniform-cone-polish-clauses: Contractibility and non-rigidity of uniform-height cones
example (X : Type u) [TopologicalSpace X] :
    ((ContractibleSpace (TopologyByExample.UniformCone X))) ∧ ((TopologyByExample.RigidSpace (TopologyByExample.UniformCone X)) → (TopologyByExample.RigidSpace X)) :=
    ⟨TopologyByExample.PolishSpaces.uniformCone_contractible, fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.uniformCone_not_rigid hX h⟩
-- uniform-cone-radial-reflection: Uniform-height cones reflect radiality
example (X : Type u) [TopologicalSpace X] :
    ((TopologyByExample.RadialSpace (TopologyByExample.UniformCone X)) → (TopologyByExample.RadialSpace X)) :=
    fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.uniformCone_radial_mp
-- uniform-cone-regular: Uniform-height cones preserve regularity
example (X : Type u) [TopologicalSpace X] [RegularSpace X] :
    RegularSpace (TopologyByExample.UniformCone X) :=
    inferInstance
-- uniform-cone-weight-at-most-c: Uniform-height cones and weight at most continuum
example (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone X)) ↔ (TopologyByExample.WeightAtMostContinuum X) :=
    TopologyByExample.CompactHausdorff.uniformCone_weightAtMostContinuum_iff
-- union-sequentially-compact: A union of two sequentially compact sets is sequentially compact
noncomputable example := @IsSeqCompact.union
assert_standard_axioms IsSeqCompact.union
-- unique-path-class-implies-path-connected: A space with a unique path class for each pair of points is path connected
example (X : Type u) [TopologicalSpace X] (h1 : IsEmpty X ∨ SimplyConnectedSpace X) :
    TopologyByExample.PathPreconnectedSpace X :=
    TopologyByExample.pathPreconnectedSpace_of_uniquePathClass h1
-- unique-sequential-limits-implies-t1: Spaces with unique sequential limits are T₁
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    T1Space X :=
    TopologyByExample.t1Space_of_uniqueSequentialLimitsSpace
-- uniquely-homogeneous-bihomogeneous-implies-abelian-homeo: Uniquely homogeneous bihomogeneous spaces have abelian homeomorphism groups
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] [TopologyByExample.BihomogeneousSpace X] :
    TopologyByExample.AbelianHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.uniquelyHomogeneous_bihomogeneous_abelian
-- uniquely-homogeneous-not-t0-implies-not-at-least-three-points: A space that is uniquely homogeneous and not T₀ has fewer than three points
example (X : Type u) [TopologicalSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] (h2 : ¬(T0Space X)) :
    ¬(3 ≤ Cardinal.mk X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.s2_2 _ _ inferInstance h2 hn)
-- urysohn-implies-t2: Urysohn spaces are Hausdorff
example (X : Type u) [TopologicalSpace X] [T25Space X] :
    T2Space X :=
    inferInstance
-- weak-hausdorff-implies-k2-hausdorff: A space that is weak Hausdorff is $k_2$-Hausdorff
example (X : Type u) [TopologicalSpace X] [TopologyByExample.WeakHausdorffSpace X] :
    TopologyByExample.CompactTests.KTwoHausdorff X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f15_1 _ _ inferInstance hn)
-- weak-hausdorff-implies-t1: Weak Hausdorff spaces are T₁
example (X : Type u) [TopologicalSpace X] [TopologyByExample.WeakHausdorffSpace X] :
    T1Space X :=
    TopologyByExample.t1_of_weakHausdorff
-- weakly-contractible-implies-path-connected: A space that is weakly contractible is path connected
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.PathPreconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a12_1 _ _ h1 hn)
-- weakly-contractible-zero-dimensional-implies-omega-lindelof: A space that is weakly contractible and zero-dimensional is ω-Lindelöf
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T750 _ _ hn h1 inferInstance)
-- weakly-contractible-zero-dimensional-implies-para-lindelof: A space that is weakly contractible and zero-dimensional is para-Lindelöf
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.ParaLindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T208 _ _ hn h1 inferInstance)
-- weakly-contractible-zero-dimensional-implies-subparacompact: A space that is weakly contractible and zero-dimensional is subparacompact
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.SubparacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T198 _ _ hn h1 inferInstance)
-- weakly-contractible-zero-dimensional-implies-w-space: A space that is weakly contractible and zero-dimensional is a $W$-space
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.WSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T247 _ _ hn h1 inferInstance)
-- weakly-lindelof-locally-finite-countable: Locally finite families of nonempty open sets in weakly Lindelöf spaces are countable
noncomputable example := @TopologyByExample.WeaklyLindelofSpace.countable_nonempty
assert_standard_axioms TopologyByExample.WeaklyLindelofSpace.countable_nonempty
-- weakly-lindelof-product-factors: The factors of a nonempty weakly Lindelöf product are weakly Lindelöf
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.WeaklyLindelofSpace (X × Y)) → (TopologyByExample.WeaklyLindelofSpace X)) ∧ ((TopologyByExample.WeaklyLindelofSpace (X × Y)) → (TopologyByExample.WeaklyLindelofSpace Y)) :=
    TopologyByExample.WeaklyLindelofSpace.factors
-- weakly-locally-compact-t2-implies-k2-space: Locally compact Hausdorff spaces are compactly generated
example (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [T2Space X] :
    CompactlyGeneratedSpace X :=
    TopologyByExample.compactlyGenerated_of_weaklyLocallyCompact_t2
-- weakly-locally-contractible-implies-semilocally-contractible: Weakly locally contractible spaces are semilocally contractible
example (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.LocalHomotopy.SemiContractible (X) :=
    TopologyByExample.LocalHomotopy.semi_of_weak h1
-- wedge-arc-connected: Closed-point wedges and arc connected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.ArcConnectedSpace X) → (TopologyByExample.ArcConnectedSpace Y) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.ArcConnectedSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.ArcConnectedSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.arcConnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.arcConnectedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.arcConnectedSpace_iff.mp h).2⟩
-- wedge-cardinality-at-most-2-to-c-reflects: Closed-point wedges reflect cardinality at most $2^{\mathfrak{c}}$
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (Cardinal.mk (TopologyByExample.ClosedPointWedge X Y) ≤ 2 ^ Cardinal.continuum) → (Cardinal.mk X ≤ 2 ^ Cardinal.continuum)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (Cardinal.mk (TopologyByExample.ClosedPointWedge X Y) ≤ 2 ^ Cardinal.continuum) → (Cardinal.mk Y ≤ 2 ^ Cardinal.continuum)) :=
    ⟨fun h1 h2 h ↦ (let _ := h1; let _ := h2; (TopologyByExample.GapTransfers.cardinalityAtMostTwoToContinuum_of_wedge h).1), fun h1 h2 h ↦ (let _ := h1; let _ := h2; (TopologyByExample.GapTransfers.cardinalityAtMostTwoToContinuum_of_wedge h).2)⟩
-- wedge-cardinality-at-most-2-to-c: Closed-point wedges preserve cardinality at most $2^{\mathfrak{c}}$
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (h1 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum) (h2 : Cardinal.mk Y ≤ 2 ^ Cardinal.continuum) :
    Cardinal.mk (TopologyByExample.ClosedPointWedge X Y) ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.GapTransfers.cardinalityAtMostTwoToContinuum_wedge h1 h2
-- wedge-closed-discrete-continuum-reflects: Closed-point wedge sum reflects having a closed discrete set of size continuum
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((∃ s : Set (TopologyByExample.ClosedPointWedge X Y), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) ∨ (∃ s : Set Y, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s)) :=
    TopologyByExample.wedge_closedDiscreteContinuum_reflects
-- wedge-compact: Closed-point wedges and compactness
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (CompactSpace X) → (CompactSpace Y) → (CompactSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (CompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (CompactSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (CompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (CompactSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.compactSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.compactSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.compactSpace_iff.mp h).2⟩
-- wedge-completely-metrizable: Closed-point wedges and completely metrizable
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologicalSpace.IsCompletelyMetrizableSpace X) → (TopologicalSpace.IsCompletelyMetrizableSpace Y) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologicalSpace.IsCompletelyMetrizableSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologicalSpace.IsCompletelyMetrizableSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.isCompletelyMetrizableSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.isCompletelyMetrizableSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.isCompletelyMetrizableSpace_iff.mp h).2⟩
-- wedge-contains-beta-nat: Closed-point wedges and containing a copy of βℕ
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.ContainsBetaNat X) → (TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.ContainsBetaNat Y) → (TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.ContainsBetaNat X) ∨ (TopologyByExample.ContainsBetaNat Y)) :=
    ⟨fun hX hY h1 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_containsBetaNat_iff).mpr (Or.inl h1), fun hX hY h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_containsBetaNat_iff).mpr (Or.inr h2), fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_containsBetaNat_iff).mp h⟩
-- wedge-countable-dimensional: Closed-point wedges and countable dimensionality
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CountableDimensionalSpace X) → (TopologyByExample.CountableDimensionalSpace Y) → (TopologyByExample.CountableDimensionalSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CountableDimensionalSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.CountableDimensionalSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CountableDimensionalSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.CountableDimensionalSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.PolishSpaces.wedge_countableDimensional_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.PolishSpaces.wedge_countableDimensional_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.PolishSpaces.wedge_countableDimensional_iff.mp h).2⟩
-- wedge-dim-at-most-one: Closed-point wedges and covering dimension at most one
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.DimAtMostOneSpace X) → (TopologyByExample.DimAtMostOneSpace Y) → (TopologyByExample.DimAtMostOneSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.DimAtMostOneSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.DimAtMostOneSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.DimAtMostOneSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.DimAtMostOneSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.PolishSpaces.wedge_dimAtMostOne_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.PolishSpaces.wedge_dimAtMostOne_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.PolishSpaces.wedge_dimAtMostOne_iff.mp h).2⟩
-- wedge-fixed-point-property: Closed-point wedges and the fixed-point property
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.FixedPointProperty X) → (TopologyByExample.FixedPointProperty Y) → (TopologyByExample.FixedPointProperty (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.FixedPointProperty (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.FixedPointProperty X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.FixedPointProperty (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.FixedPointProperty Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.PolishSpaces.wedge_fixedPointProperty_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.PolishSpaces.wedge_fixedPointProperty_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.PolishSpaces.wedge_fixedPointProperty_iff.mp h).2⟩
-- wedge-has-countable-dispersion-set: Closed-point wedges and countable dispersion sets
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.HasCountableDispersionSet X) → (TopologyByExample.HasCountableDispersionSet Y) → (TopologyByExample.HasCountableDispersionSet (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.HasCountableDispersionSet (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.HasCountableDispersionSet X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.HasCountableDispersionSet (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.HasCountableDispersionSet Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.PolishSpaces.wedge_hasCountableDispersionSet_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.PolishSpaces.wedge_hasCountableDispersionSet_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.PolishSpaces.wedge_hasCountableDispersionSet_iff.mp h).2⟩
-- wedge-hereditarily-lindelof: The hereditary Lindelöf property and closed-point wedges
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (HereditarilyLindelofSpace X) → (HereditarilyLindelofSpace Y) → (HereditarilyLindelofSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (HereditarilyLindelofSpace (TopologyByExample.ClosedPointWedge X Y)) → (HereditarilyLindelofSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (HereditarilyLindelofSpace (TopologyByExample.ClosedPointWedge X Y)) → (HereditarilyLindelofSpace Y)) :=
    ⟨fun _ _ hx hy ↦ (TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).hereditaryLindelof_iff.mpr ⟨hx,hy⟩, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).hereditaryLindelof_iff.mp h).1, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).hereditaryLindelof_iff.mp h).2⟩
-- wedge-hereditarily-paracompact: Closed-point wedges and hereditary paracompactness
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.HereditarilyParacompactSpace X) → (TopologyByExample.HereditarilyParacompactSpace Y) → (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.HereditarilyParacompactSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.HereditarilyParacompactSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_hereditarilyParacompact_iff).mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_hereditarilyParacompact_iff).mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_hereditarilyParacompact_iff).mp h).2⟩
-- wedge-limit-point-compact: Limit point compactness and closed-point wedges
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set Y, s.Infinite → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set (TopologyByExample.ClosedPointWedge X Y), s.Infinite → ∃ x, AccPt x (𝓟 s))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (∀ s : Set (TopologyByExample.ClosedPointWedge X Y), s.Infinite → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (∀ s : Set (TopologyByExample.ClosedPointWedge X Y), s.Infinite → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set Y, s.Infinite → ∃ x, AccPt x (𝓟 s))) :=
    ⟨fun _ _ hx hy ↦ (TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).limitPoint_iff.mpr ⟨hx,hy⟩, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).limitPoint_iff.mp h).1, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).limitPoint_iff.mp h).2⟩
-- wedge-locally-compact: Local compactness and closed-point wedges
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (LocallyCompactSpace X) → (LocallyCompactSpace Y) → (LocallyCompactSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (LocallyCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (LocallyCompactSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (LocallyCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (LocallyCompactSpace Y)) :=
    ⟨fun _ _ hx hy ↦ (TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).locallyCompact_iff.mpr ⟨hx,hy⟩, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).locallyCompact_iff.mp h).1, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).locallyCompact_iff.mp h).2⟩
-- wedge-locally-path-connected: Closed-point wedges and locally path connected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (LocallyPathConnectedSpace X) → (LocallyPathConnectedSpace Y) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (LocallyPathConnectedSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (LocallyPathConnectedSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.locallyPathConnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.locallyPathConnectedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.locallyPathConnectedSpace_iff.mp h).2⟩
-- wedge-locally-relatively-compact: Local relative compactness and closed-point wedges
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.LocallyRelativelyCompactSpace X) → (TopologyByExample.LocallyRelativelyCompactSpace Y) → (TopologyByExample.LocallyRelativelyCompactSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.LocallyRelativelyCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.LocallyRelativelyCompactSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.LocallyRelativelyCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.LocallyRelativelyCompactSpace Y)) :=
    ⟨fun _ _ hx hy ↦ (TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).locallyRelativelyCompact_iff.mpr ⟨hx,hy⟩, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).locallyRelativelyCompact_iff.mp h).1, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).locallyRelativelyCompact_iff.mp h).2⟩
-- wedge-metrizable: Closed-point wedges and metrizable
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologicalSpace.MetrizableSpace X) → (TopologicalSpace.MetrizableSpace Y) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologicalSpace.MetrizableSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologicalSpace.MetrizableSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.metrizableSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.metrizableSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.metrizableSpace_iff.mp h).2⟩
-- wedge-not-homogeneous-conn-td: Closed-point wedges mixing connected and totally disconnected nontrivial summands are not homogeneous
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial X] [Nontrivial Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedPointWedge X Y)) → False) :=
    fun hX hY hc htd ↦ by let := hX; let := hY; let := hc; let := htd; exact TopologyByExample.PolishSpaces.wedge_not_homogeneous_of_connected_totallyDisconnected
-- wedge-omega-bounded: ω-boundedness and closed-point wedges
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (∀ s : Set X, s.Countable → IsCompact (closure s)) → (∀ s : Set Y, s.Countable → IsCompact (closure s)) → (∀ s : Set (TopologyByExample.ClosedPointWedge X Y), s.Countable → IsCompact (closure s))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (∀ s : Set (TopologyByExample.ClosedPointWedge X Y), s.Countable → IsCompact (closure s)) → (∀ s : Set X, s.Countable → IsCompact (closure s))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (∀ s : Set (TopologyByExample.ClosedPointWedge X Y), s.Countable → IsCompact (closure s)) → (∀ s : Set Y, s.Countable → IsCompact (closure s))) :=
    ⟨fun _ _ hx hy ↦ (TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).omega_iff.mpr ⟨hx,hy⟩, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).omega_iff.mp h).1, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).omega_iff.mp h).2⟩
-- wedge-paracompact: Closed-point wedges and paracompactness
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (ParacompactSpace X) → (ParacompactSpace Y) → (ParacompactSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (ParacompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (ParacompactSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (ParacompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (ParacompactSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.paracompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.paracompactSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.paracompactSpace_iff.mp h).2⟩
-- wedge-perfectly-normal: Closed-point wedges and perfectly normal
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (PerfectlyNormalSpace X) → (PerfectlyNormalSpace Y) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge X Y)) → (PerfectlyNormalSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge X Y)) → (PerfectlyNormalSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.perfectlyNormalSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.perfectlyNormalSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.perfectlyNormalSpace_iff.mp h).2⟩
-- wedge-regular: Closed-point wedges and regular
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (RegularSpace X) → (RegularSpace Y) → (RegularSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (RegularSpace (TopologyByExample.ClosedPointWedge X Y)) → (RegularSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (RegularSpace (TopologyByExample.ClosedPointWedge X Y)) → (RegularSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.regularSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.regularSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.regularSpace_iff.mp h).2⟩
-- wedge-second-countable: Closed-point wedges and second countability
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SecondCountableTopology X) → (SecondCountableTopology Y) → (SecondCountableTopology (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SecondCountableTopology (TopologyByExample.ClosedPointWedge X Y)) → (SecondCountableTopology X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SecondCountableTopology (TopologyByExample.ClosedPointWedge X Y)) → (SecondCountableTopology Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.secondCountableTopology_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.secondCountableTopology_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.secondCountableTopology_iff.mp h).2⟩
-- wedge-separable: Closed-point wedges and separability
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologicalSpace.SeparableSpace X) → (TopologicalSpace.SeparableSpace Y) → (TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologicalSpace.SeparableSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologicalSpace.SeparableSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.separableSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.separableSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.separableSpace_iff.mp h).2⟩
-- wedge-t-d: The $T_D$ property and closed-point wedges
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.TDSpace X) → (TopologyByExample.TDSpace Y) → (TopologyByExample.TDSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.TDSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.TDSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.TDSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.TDSpace Y)) :=
    ⟨fun _ _ hx hy ↦ (TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).td_iff.mpr ⟨hx,hy⟩, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).td_iff.mp h).1, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).td_iff.mp h).2⟩
-- wedge-totally-path-disconnected: Closed-point wedges and totally path disconnected
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.TotallyPathDisconnectedSpace X) → (TopologyByExample.TotallyPathDisconnectedSpace Y) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.TotallyPathDisconnectedSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.TotallyPathDisconnectedSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.totallyPathDisconnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.totallyPathDisconnectedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.totallyPathDisconnectedSpace_iff.mp h).2⟩
-- wedge-ultraconnected-right-has-isolated-point: A closed-point wedge with a nontrivial ultraconnected right summand that has an isolated point has an isolated point
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.UltraconnectedSpace Y) → (TopologyByExample.HasIsolatedPoint Y) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.ClosedPointWedge X Y))) :=
    fun hX hY hU hI ↦ by let := hX; let := hY; let := hU; exact TopologyByExample.SatX2.Wedge.hasIsolatedPoint_wedge_of_ultraconnected hI
-- wedge-weakly-locally-compact: Closed-point wedges and weak local compactness
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (WeaklyLocallyCompactSpace X) → (WeaklyLocallyCompactSpace Y) → (WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (WeaklyLocallyCompactSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (WeaklyLocallyCompactSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.weaklyLocallyCompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.weaklyLocallyCompactSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.weaklyLocallyCompactSpace_iff.mp h).2⟩
-- wedge-well-filtered: A closed-point wedge is well-filtered iff both summands are
example (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.WellFilteredSpace X) → (TopologyByExample.WellFilteredSpace Y) → (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.WellFilteredSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.WellFilteredSpace Y)) :=
    ⟨fun hX hY hx hy ↦ by let := hX; let := hY; exact TopologyByExample.ClosedPointWedge.wellFilteredSpace_iff.mpr ⟨hx, hy⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.wellFilteredSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.wellFilteredSpace_iff.mp h).2⟩
-- well-filtered-core-compact-implies-locally-compact: Well-filtered core-compact spaces are locally compact
example (X : Type u) [TopologicalSpace X] [TopologyByExample.WellFilteredSpace X] [TopologyByExample.CoreCompactSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.locallyCompactSpace_of_wellFiltered_of_coreCompact
-- well-order-plank-not-normal: The product of a well order in which countable sets are bounded with its one-point extension is not normal
noncomputable example := @TopologyByExample.not_normalSpace_prod_withTop
assert_standard_axioms TopologyByExample.not_normalSpace_prod_withTop
-- zero-dim-polish-rigid-implies-discrete: Rigid zero-dimensional Polish spaces are discrete
example (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [SecondCountableTopology X] [TopologyByExample.RigidSpace X] :
    DiscreteTopology X :=
    TopologyByExample.PolishSpaces.zeroDimensional_polish_rigid_discrete
-- zero-dimensional-implies-completely-regular: Zero-dimensional spaces are completely regular
example (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] :
    CompletelyRegularSpace X :=
    inferInstance
-- zero-dimensional-polish-countable-homeo-implies-finite: Zero-dimensional Polish spaces with a countable homeomorphism group are finite
example (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [SecondCountableTopology X] [ZeroDimensionalSpace X] [TopologyByExample.CountableHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.polish_zeroDim_countableHomeo_finite
-- zero-dimensional-second-countable-t1-implies-linearly-orderable: Zero-dimensional second-countable T1 spaces are linearly orderable
example (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.PolishSpaces.zeroDimensional_secondCountable_t1_linearlyOrderable
-- zero-set-f-space-implies-f-space: Separation by disjoint zero sets implies disjoint closures
example (X : Type u) [TopologicalSpace X] [TopologyByExample.ZeroSetFSpace X] :
    TopologyByExample.FSpace X :=
    TopologyByExample.zeroSetF_fSpace

end TopologyByExample.Generated.ContentCheck.Theorems01
