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
public import TopologyByExample.Spaces.ColumnLimitProfile
public import TopologyByExample.Spaces.CompactHausdorffBatch13SuslinNSV
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.ErdosMonotone
public import TopologyByExample.Spaces.ErdosNonSigmaCompact
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.FourteenRealSubsets
public import TopologyByExample.Spaces.GoodDowker
public import TopologyByExample.Spaces.LambdaCompactHulls
public import TopologyByExample.Spaces.LambdaMetacompactness
public import TopologyByExample.Spaces.LambdaPseudocompact
public import TopologyByExample.Spaces.LambdaRemainder
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.TodorcevicStrongS
public import TopologyByExample.Spaces.VanMill.General
public import TopologyByExample.Theorems.AbelianMinimal
public import TopologyByExample.Theorems.AbelianOrbitFinite
public import TopologyByExample.Theorems.AbelianSummands
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AlmostDisjointnessPrinciples
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.AntiSequential
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcIndiscreteProduct
public import TopologyByExample.Theorems.ArcLikePlanarity
public import TopologyByExample.Theorems.ArcObstructions
public import TopologyByExample.Theorems.ArcScattered
public import TopologyByExample.Theorems.AuxiliaryStudyTheorems
public import TopologyByExample.Theorems.BelowMeasurable
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.BiconnectedSmallNormal
public import TopologyByExample.Theorems.BiconnectedStrong
public import TopologyByExample.Theorems.BiconnectedT0
public import TopologyByExample.Theorems.BinaryCW
public import TopologyByExample.Theorems.BinaryHomology
public import TopologyByExample.Theorems.BinaryHomotopy
public import TopologyByExample.Theorems.BingMetrization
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
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CardinalArithmeticCases
public import TopologyByExample.Theorems.CardinalityAlephOne
public import TopologyByExample.Theorems.CardinalityBounds
public import TopologyByExample.Theorems.CascadeCountablyCompact
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CdhOrbits
public import TopologyByExample.Theorems.CechPospisil
public import TopologyByExample.Theorems.ChaberCountablyCompact
public import TopologyByExample.Theorems.ChartCardinality
public import TopologyByExample.Theorems.ClopenExamples
public import TopologyByExample.Theorems.ClopenFixedOrbit
public import TopologyByExample.Theorems.ClopenHomeoGroup
public import TopologyByExample.Theorems.ClosedCountablyCompactCover
public import TopologyByExample.Theorems.ClosedCoverTransfers
public import TopologyByExample.Theorems.ClosedDiscreteContinuum
public import TopologyByExample.Theorems.ClosedExtensionSelectionGames
public import TopologyByExample.Theorems.ClosedPPointCopies
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.ClosureCardinality
public import TopologyByExample.Theorems.CofiniteConnected
public import TopologyByExample.Theorems.CoherentFirstLocal
public import TopologyByExample.Theorems.CollapseQuotient
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CollectionwiseNormal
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
public import TopologyByExample.Theorems.Composants
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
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
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CuratedHundredResolutions
public import TopologyByExample.Theorems.CuratedPruningPass1
public import TopologyByExample.Theorems.CuratedPruningPass2
public import TopologyByExample.Theorems.CuratedPruningPass3
public import TopologyByExample.Theorems.CutMore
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
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteNaturalsPower
public import TopologyByExample.Theorems.DispersionHomeoFixed
public import TopologyByExample.Theorems.DispersionLocallyConnectedObstructions
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryFrontierTheorems
public import TopologyByExample.Theorems.DomainTheoryLandmarks
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.DoubleUltrafilterWeakHausdorff
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerCompactProduct
public import TopologyByExample.Theorems.DowkerProduct
public import TopologyByExample.Theorems.DuplicateCovering
public import TopologyByExample.Theorems.EmbeddedArcs
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.EuclideanEmbedding
public import TopologyByExample.Theorems.ExactCardinalityTransfers
public import TopologyByExample.Theorems.ExtensionHSpace
public import TopologyByExample.Theorems.ExtensionTransfers
public import TopologyByExample.Theorems.FactorTransfers
public import TopologyByExample.Theorems.FewOrbitActions
public import TopologyByExample.Theorems.FinalTopologyArcs
public import TopologyByExample.Theorems.FiniteDimensionalSobriety
public import TopologyByExample.Theorems.FirstCountableGroup
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullParacompact
public import TopologyByExample.Theorems.FunctionHomeoFixed
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GeneralTopologyDefinitions
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.GoSpaceMonotonicallyNormal
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HahnMazurkiewicz
public import TopologyByExample.Theorems.HarvestedImplications
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HereditarilyDecomposable
public import TopologyByExample.Theorems.HereditarilyUnicoherentSubcontinua
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HyperconnectedDimension
public import TopologyByExample.Theorems.IndecomposableContinua
public import TopologyByExample.Theorems.IndiscreteFactorArcs
public import TopologyByExample.Theorems.IsolatedPointHomeoGroups
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.Katetov
public import TopologyByExample.Theorems.LiphamLocallyConnectedObstructions
public import TopologyByExample.Theorems.LocalArcBasics
public import TopologyByExample.Theorems.LocalArcCardinality
public import TopologyByExample.Theorems.LocalBaseBounds
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalMoreObstructions
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LocallyCompactGroup
public import TopologyByExample.Theorems.LocallyPseudometrizableBaire
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MengerNotHurewicz
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricSigmaBasis
public import TopologyByExample.Theorems.MonotoneMapsAndLimits
public import TopologyByExample.Theorems.NagataSmirnov
public import TopologyByExample.Theorems.NestedSubcontinua
public import TopologyByExample.Theorems.Networks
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
public import TopologyByExample.Theorems.OrderRefinement
public import TopologyByExample.Theorems.OrderScott
public import TopologyByExample.Theorems.OrderSeqCompact
public import TopologyByExample.Theorems.OrderTopology
public import TopologyByExample.Theorems.OrderTopologyIllustrations
public import TopologyByExample.Theorems.OrderedOrbitCounts
public import TopologyByExample.Theorems.OrdinalPerfectNormality
public import TopologyByExample.Theorems.PPointHomogeneity
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesCompactness
public import TopologyByExample.Theorems.PSpacesPermanence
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
public import TopologyByExample.Theorems.PerfectCountableProducts
public import TopologyByExample.Theorems.PerfectSecondCountableProduct
public import TopologyByExample.Theorems.PerfectlyNormalSigmaBasis
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PointGames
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
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.PseudocompactCovers
public import TopologyByExample.Theorems.PunctiformActions
public import TopologyByExample.Theorems.QuasiSoberCompactOpenBasis
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.RealLineBiconnectedObstruction
public import TopologyByExample.Theorems.RealLineIllustrations
public import TopologyByExample.Theorems.RealUltrafilters
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RefinementSequences
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.RetractMetacompactness
public import TopologyByExample.Theorems.RightOrderOmegaOneTailBounded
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
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
public import TopologyByExample.Theorems.SharpOrbits
public import TopologyByExample.Theorems.SierpinskiContinuum
public import TopologyByExample.Theorems.SigmaCompactMetacompact
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SigmaRelativelyCompact
public import TopologyByExample.Theorems.SineResolutionAtomic
public import TopologyByExample.Theorems.SinglePointUnique
public import TopologyByExample.Theorems.SizeThreeGapResolutions
public import TopologyByExample.Theorems.SizeTwoGapResolutions
public import TopologyByExample.Theorems.SmallCardinalities
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SmallTranslations
public import TopologyByExample.Theorems.SpecializationContractions
public import TopologyByExample.Theorems.SpecializationPairs
public import TopologyByExample.Theorems.StoneCechButterflyCH
public import TopologyByExample.Theorems.StoneCechConstruction
public import TopologyByExample.Theorems.StoneCechUniversal
public import TopologyByExample.Theorems.StoneFactors
public import TopologyByExample.Theorems.StoneMetricProducts
public import TopologyByExample.Theorems.StrategicSelectionGames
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
public import TopologyByExample.Theorems.UltraconnectedArcProduct
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniformConeCovering
public import TopologyByExample.Theorems.UniformConeLocalProperties
public import TopologyByExample.Theorems.UniformConeTransfers
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.WeakConvergence
public import TopologyByExample.Theorems.WeakSeparationPFA
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.WedgeHomotopyAndBaireTransfers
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

namespace TopologyByExample.Generated.ContentCheck.Theorems02

/-! ## Theorems and induced clauses with status `lean` -/

-- acyclic-implies-torsion-free-homology: Acyclic spaces have torsion-free homology
public theorem cert281337283fbe770e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AcyclicSpace X] :
    TopologyByExample.TorsionFreeHomologySpace X :=
    TopologyByExample.CWComplexes.acyclic_torsionFreeHomology
-- acyclic-simply-connected-implies-aspherical: Acyclic simply connected spaces are aspherical
public theorem cert8df7d864bce692fe (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AcyclicSpace X] [_inst2 : SimplyConnectedSpace X] :
    TopologyByExample.AsphericalSpace X :=
    TopologyByExample.asphericalSpace_of_acyclic_simplyConnected
-- admits-group-structure-weakly-locally-compact-implies-paracompact: Weakly locally compact topological groups are paracompact
public theorem certa83931da6d8f861b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AdmitsTopologicalGroupStructure X] [_inst2 : WeaklyLocallyCompactSpace X] :
    ParacompactSpace X :=
    by obtain ⟨g, hg⟩ := (inferInstance : TopologyByExample.AdmitsTopologicalGroupStructure X).out; exact TopologyByExample.paracompactSpace_of_weaklyLocallyCompactSpace_of_isTopologicalGroup (G := X)
-- admits-topological-group-structure-fixed-point-property-implies-subsingleton: Topological groups with the fixed-point property have at most one point
public theorem certc047cbf1af9b9d5a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AdmitsTopologicalGroupStructure X] [_inst2 : TopologyByExample.FixedPointProperty X] :
    Subsingleton X :=
    TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_fixedPointProperty_subsingleton
-- admits-topological-group-structure-implies-bihomogeneous: Spaces admitting a topological group structure are bihomogeneous
public theorem certcb917345815d617a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AdmitsTopologicalGroupStructure X] :
    TopologyByExample.BihomogeneousSpace X :=
    TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous
-- admits-topological-group-structure-k-omega-1-space-implies-strongly-paracompact: A space that admits a topological group structure and is a $k_{\omega,1}$-space is strongly paracompact
public theorem cert11c7724a464a353d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AdmitsTopologicalGroupStructure X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    TopologyByExample.StronglyParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T464 _ _ inferInstance h2 hn)
-- adp-equals-dp: The almost disjointness principle cardinal $\mathfrak{adp}$ equals $\mathfrak{dp}$
noncomputable example := @TopologyByExample.AlmostDisjointnessPrinciples.adp_eq_dp
assert_standard_axioms TopologyByExample.AlmostDisjointnessPrinciples.adp_eq_dp
-- aleph-space-k-omega-3-space-implies-cardinality-less-than-2-to-c: A space that is an $\aleph$-space and a $k_{\omega,3}$-space has cardinality less than $2^{\mathfrak c}$
public theorem certfebdb91763c25c2c (X : Type u) [_inst0 : TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) (h2 : TopologyByExample.CompactTests.KOmega true X) :
    Cardinal.mk X < 2 ^ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T765 _ _ h1 hn h2)
-- aleph-zero-space-implies-regular-hausdorff: $\aleph_0$-spaces are regular Hausdorff
public theorem cert6aa45b5cb11eb142 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) :
    RegularSpace X ∧ T2Space X :=
    TopologyByExample.Networks.AlephZero.regularHausdorff h1
-- aleph-zero-space-scattered-implies-strongly-zero-dimensional: A space that is an $\aleph_0$-space and scattered is strongly zero-dimensional
public theorem cert688bb142c6238969 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) [_inst1 : TopologyByExample.ScatteredSpace X] :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T505 _ _ h1 inferInstance hn)
-- alexandroff-duplicate-cardinality-at-most-2-to-c: Alexandroff duplicates and cardinality at most $2^{\mathfrak c}$
public theorem cert8094ca11b8c32c4c (X : Type u) [_inst0 : TopologicalSpace X] :
    (Cardinal.mk (TopologyByExample.AlexandroffDuplicate X) ≤ 2 ^ Cardinal.continuum) ↔ (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.AlexandroffDuplicate.lePowerContinuum_iff
-- alexandroff-duplicate-cardinality-at-most-c: Alexandroff duplicates and cardinality at most $\mathfrak c$
public theorem cert9cdc01021ae78b98 (X : Type u) [_inst0 : TopologicalSpace X] :
    (Cardinal.mk (TopologyByExample.AlexandroffDuplicate X) ≤ Cardinal.continuum) ↔ (Cardinal.mk X ≤ Cardinal.continuum) :=
    TopologyByExample.AlexandroffDuplicate.leContinuum_iff
-- alexandroff-duplicate-cardinality-c: Alexandroff duplicates and cardinality equal to $\mathfrak c$
public theorem cert7f291c6a4a2b4b66 (X : Type u) [_inst0 : TopologicalSpace X] :
    (Cardinal.mk (TopologyByExample.AlexandroffDuplicate X) = Cardinal.continuum) ↔ (Cardinal.mk X = Cardinal.continuum) :=
    TopologyByExample.AlexandroffDuplicate.eqContinuum_iff
-- alexandroff-duplicate-completely-normal: Complete normality and Alexandroff duplicates
public theorem certc5416aca0dbd6c62 (X : Type u) [_inst0 : TopologicalSpace X] :
    (CompletelyNormalSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (CompletelyNormalSpace X) :=
    TopologyByExample.AlexandroffDuplicate.completelyNormalSpace_iff
-- alexandroff-duplicate-core-compact: An Alexandroff duplicate is core-compact iff the space is
public theorem cert0950b46af0e2ffb3 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.CoreCompactSpace X) :=
    TopologyByExample.AlexandroffDuplicate.coreCompactSpace_iff
-- alexandroff-duplicate-countable-homeomorphism-group: Countability of the homeomorphism group descends from the Alexandroff duplicate
public theorem cert6fc037cbc563a876 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.CountableHomeomorphismGroup X)) :=
    (TopologyByExample.HomeoGroups.duplicateExtension X).countableGroup
-- alexandroff-duplicate-countably-compact: Countable compactness and Alexandroff duplicates
public theorem cert2b2090c41cef412a (X : Type u) [_inst0 : TopologicalSpace X] :
    (CountablyCompactSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (CountablyCompactSpace X) :=
    TopologyByExample.AlexandroffDuplicate.countablyCompactSpace_iff
-- alexandroff-duplicate-countably-paracompact: Countable paracompactness and Alexandroff duplicates
public theorem cert19a42fdb9d5275ef (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.CountablyParacompactSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.CountablyParacompactSpace X) :=
    TopologyByExample.AlexandroffDuplicate.countablyParacompactSpace_iff
-- alexandroff-duplicate-discrete: Discreteness and Alexandroff duplicates
public theorem cert139e4cc149c2f129 (X : Type u) [_inst0 : TopologicalSpace X] :
    (DiscreteTopology (TopologyByExample.AlexandroffDuplicate X)) ↔ (DiscreteTopology X) :=
    TopologyByExample.AlexandroffDuplicate.discreteTopology_iff
-- alexandroff-duplicate-finite-cantor-bendixson-rank: Finite Cantor–Bendixson rank and Alexandroff duplicates
public theorem cert2a9501d4f442d0fe (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.FiniteCantorBendixsonRankSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.FiniteCantorBendixsonRankSpace X) :=
    TopologyByExample.AlexandroffDuplicate.finiteCantorBendixsonRankSpace_iff
-- alexandroff-duplicate-finite: Finiteness and Alexandroff duplicates
public theorem cert4b7f26b8f3b7c2fe (X : Type u) [_inst0 : TopologicalSpace X] :
    (Finite (TopologyByExample.AlexandroffDuplicate X)) ↔ (Finite X) :=
    TopologyByExample.AlexandroffDuplicate.finite_iff
-- alexandroff-duplicate-frechet-urysohn: The Fréchet–Urysohn property and Alexandroff duplicates
public theorem cert6100b6c3d92c010a (X : Type u) [_inst0 : TopologicalSpace X] :
    (FrechetUrysohnSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (FrechetUrysohnSpace X) :=
    TopologyByExample.AlexandroffDuplicate.frechetUrysohnSpace_iff
-- alexandroff-duplicate-fully-normal: Full normality passes from an Alexandroff duplicate to its space
public theorem cert37eaa33d87d998d2 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.FullyT4Space (TopologyByExample.AlexandroffDuplicate X) ∧ T1Space (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.FullyT4Space X ∧ T1Space X)) :=
    TopologyByExample.AlexandroffDuplicate.fullyNormalSpace_of_duplicate
-- alexandroff-duplicate-fully-t4: Full T₄ passes from an Alexandroff duplicate to its space
public theorem certa04fe61dec17fd64 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.FullyT4Space (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.FullyT4Space X)) :=
    TopologyByExample.AlexandroffDuplicate.fullyT4Space_of_duplicate
-- alexandroff-duplicate-has-closed-point: A nonempty Alexandroff duplicate has a closed point
public theorem cert3d8e36591d6d5b48 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Nonempty X] :
    ((TopologyByExample.HasClosedPoint (TopologyByExample.AlexandroffDuplicate X))) :=
    TopologyByExample.AlexandroffDuplicate.hasClosedPoint
-- alexandroff-duplicate-has-isolated-point: A nonempty Alexandroff duplicate has an isolated point
public theorem cert9739c64c174b47b6 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Nonempty X] :
    ((TopologyByExample.HasIsolatedPoint (TopologyByExample.AlexandroffDuplicate X))) :=
    TopologyByExample.AlexandroffDuplicate.hasIsolatedPoint
-- alexandroff-duplicate-hereditarily-paracompact-reflection: Alexandroff duplicates reflect hereditary paracompactness
public theorem cert68a8a07962ca7c69 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.HereditarilyParacompactSpace X)) :=
    fun _ ↦ TopologyByExample.AlexandroffDuplicate.paracompact_reflect
-- alexandroff-duplicate-open-orbits: An Alexandroff duplicate of a T₁ space with open orbits has discrete base
public theorem certa441c051090834c9 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((T1Space X) → (TopologyByExample.OpenOrbitsSpace (TopologyByExample.AlexandroffDuplicate X)) → (DiscreteTopology X)) :=
    TopologyByExample.AlexandroffDuplicate.discrete_of_openOrbits
-- alexandroff-duplicate-paracompact: Paracompactness and Alexandroff duplicates
public theorem cert30f57809037ca439 (X : Type u) [_inst0 : TopologicalSpace X] :
    (ParacompactSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (ParacompactSpace X) :=
    TopologyByExample.AlexandroffDuplicate.paracompactSpace_iff
-- alexandroff-duplicate-perfectly-normal: Perfect normality passes from an Alexandroff duplicate to its space
public theorem certb50a117a17330150 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((PerfectlyNormalSpace (TopologyByExample.AlexandroffDuplicate X)) → (PerfectlyNormalSpace X)) :=
    TopologyByExample.AlexandroffDuplicate.perfectlyNormalSpace_of_duplicate
-- alexandroff-duplicate-reflects-sober: Sobriety passes from an Alexandroff duplicate to its base
public theorem certa22731a6b9856739 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.SoberSpace X)) :=
    TopologyByExample.AlexandroffDuplicate.reflectSoberSpace
-- alexandroff-duplicate-rigid: Rigidity descends from the Alexandroff duplicate
public theorem certebb7f32d05b5fa34 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.RigidSpace (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.RigidSpace X)) :=
    (TopologyByExample.HomeoGroups.duplicateExtension X).rigid
-- alexandroff-duplicate-sequentially-compact: Sequential compactness and Alexandroff duplicates
public theorem cert578365ead4442010 (X : Type u) [_inst0 : TopologicalSpace X] :
    (SeqCompactSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (SeqCompactSpace X) :=
    TopologyByExample.AlexandroffDuplicate.seqCompactSpace_iff
-- alexandroff-duplicate-sigma-locally-finite-base: Having a $\sigma$-locally finite base passes from an Alexandroff duplicate to its space
public theorem cert30c72dc5f531863e (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.SigmaLocallyFiniteBase X)) :=
    TopologyByExample.AlexandroffDuplicate.sigmaLocallyFiniteBase_of_duplicate
-- alexandroff-duplicate-t0: An Alexandroff duplicate is T₀ iff the space is
public theorem cert3dc35284f738ee8c (X : Type u) [_inst0 : TopologicalSpace X] :
    (T0Space (TopologyByExample.AlexandroffDuplicate X)) ↔ (T0Space X) :=
    TopologyByExample.AlexandroffDuplicate.t0Space_iff
-- alexandroff-duplicate-torsion-homeomorphism-group: The torsion property of the homeomorphism group descends from the Alexandroff duplicate
public theorem cert6112775178624c61 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.TorsionHomeomorphismGroup X)) :=
    (TopologyByExample.HomeoGroups.duplicateExtension X).torsion
-- alexandroff-duplicate-well-filtered: An Alexandroff duplicate is well-filtered iff the space is
public theorem cert8c9a0f4b2fc6e78e (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.WellFilteredSpace X) :=
    TopologyByExample.AlexandroffDuplicate.wellFilteredSpace_iff
-- alexandroff-duplicate-zero-dimensional: Zero-dimensionality and Alexandroff duplicates
public theorem cert6a701865ed254c69 (X : Type u) [_inst0 : TopologicalSpace X] :
    (ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (ZeroDimensionalSpace X) :=
    TopologyByExample.AlexandroffDuplicate.zeroDimensionalSpace_iff
-- alexandrov-implies-first-countable: Alexandrov spaces are first countable
public theorem cert89fbffee92dabfeb (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : AlexandrovDiscrete X] :
    FirstCountableTopology X :=
    inferInstance
-- alexandrov-implies-p-space: Every Alexandrov space is a P-space
public theorem cert0a26619d4b01db48 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : AlexandrovDiscrete X] :
    TopologyByExample.PSpace X :=
    TopologyByExample.alexandrov_pSpace
-- alexandrov-k-lindelof-implies-markov-menger: A space that is Alexandrov and k-Lindelöf is Markov Menger
public theorem cert36e42a0c7beed2f1 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : AlexandrovDiscrete X] (h2 : TopologyByExample.CoverGames.CountableSubcover .compact X) :
    TopologyByExample.CoverGames.Wins .point .fin .current X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T642 _ _ inferInstance h2 hn)
-- almost-discrete-biconnected-implies-omega-menger: A space that is almost discrete and biconnected is ω-Menger
public theorem certf0d0e1fb54afdde7 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AlmostDiscreteSpace X] [_inst2 : TopologyByExample.BiconnectedSpace X] :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T758 _ _ inferInstance inferInstance hn)
-- almost-discrete-countable-chain-condition-implies-countable: Almost discrete spaces satisfying the countable chain condition are countable
public theorem cert82974fb78dc6aa53 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AlmostDiscreteSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    Countable X :=
    TopologyByExample.AlmostDiscreteSpace.countable h2
-- almost-discrete-hyperconnected-implies-locally-contractible: A space that is almost discrete and hyperconnected is locally contractible
public theorem cert48e7f517fdd0ead4 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AlmostDiscreteSpace X] [_inst2 : PreirreducibleSpace X] :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T508 _ _ inferInstance inferInstance hn)
-- almost-discrete-implies-hfpp: Almost discrete spaces have the homeomorphism fixed-point property
public theorem cert72d6a3af2123c604 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.HomeomorphismFixedPointProperty X :=
    TopologyByExample.almostDiscrete_hfpp
-- almost-discrete-symmetrizable-implies-monotonically-normal: A space that is almost discrete and symmetrizable is monotonically normal
public theorem cert9c6d0e22aa86f927 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AlmostDiscreteSpace X] [_inst2 : TopologyByExample.Develop.Symmetrizable X] :
    TopologyByExample.MonotonicallyNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T306 _ _ inferInstance hn inferInstance)
-- almost-discrete-symmetrizable-implies-perfectly-normal: A space that is almost discrete and symmetrizable is perfectly normal
public theorem certbbf8286e23103aa7 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AlmostDiscreteSpace X] [_inst2 : TopologyByExample.Develop.Symmetrizable X] :
    PerfectlyNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T053 _ _ inferInstance hn inferInstance)
-- almost-discrete-t1-implies-zero-dimensional: Almost discrete T₁ spaces are zero-dimensional
public theorem cert6b74f5cdc9a672ff (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AlmostDiscreteSpace X] [_inst2 : T1Space X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensional_of_almostDiscrete
-- alpha-1-5-implies-alpha-2: $\alpha_{1.5}$ implies $\alpha_{2}$
public theorem cert59a755d275457dc3 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.Alpha.Space .half X) :
    TopologyByExample.Alpha.Space .two X :=
    TopologyByExample.Alpha.half_two h1
-- anticompact-arc-connected-implies-subsingleton: Every anticompact arc-connected space is a subsingleton
public theorem certb98e9bc356c36c47 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AnticompactSpace X] [_inst2 : TopologyByExample.ArcConnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.anticompact_arcConnected_subsingleton
-- anticompact-gdelta-points-implies-k1-hausdorff: A space that is anticompact and has $G_\delta$ points is $k_1$-Hausdorff
public theorem certa4a4c5904eb6aeba (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AnticompactSpace X] (h2 : ∀ x : X, IsGδ ({x} : Set X)) :
    TopologyByExample.CompactTests.KOneHausdorff X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T604 _ _ inferInstance h2 hn)
-- anticompact-implies-no-injective-convergent-sequence: Anticompact spaces have no nontrivial convergent sequence
public theorem cert310c8d9a79f0ab6e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AnticompactSpace X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
    TopologyByExample.not_hasNontrivialConvergentSequence_of_anticompactSpace
-- anticompact-locally-arc-connected-implies-discrete: Every anticompact locally arc connected space is discrete
public theorem cert363afd52ae07a0ba (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AnticompactSpace X] [_inst2 : TopologyByExample.LocallyArcConnectedSpace X] :
    DiscreteTopology X :=
    TopologyByExample.SizeThreeGapResolutions.discreteTopology_of_anticompact_locallyArcConnected
-- anticompact-t1-weakly-locally-compact-implies-discrete: Weakly locally compact T₁ anticompact spaces are discrete
public theorem cert68a7992f99c0ce31 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AnticompactSpace X] [_inst2 : T1Space X] [_inst3 : WeaklyLocallyCompactSpace X] :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_anticompactSpace_of_t1Space_of_weaklyLocallyCompactSpace
-- anticompact-topological-manifold-with-boundary-implies-omega-rothberger: A space that is anticompact and a topological manifold with boundary is ω-Rothberger
public theorem certc38700c42b6b30f7 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.LocalModels.Manifold true X) :
    TopologyByExample.CoverGames.Wins .omega .one .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T708 _ _ inferInstance hn h2)
-- anticompact-weakly-locally-compact-implies-alexandrov: Weakly locally compact anticompact spaces are Alexandrov
public theorem cert8c769906b8eec658 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AnticompactSpace X] [_inst2 : WeaklyLocallyCompactSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.alexandrovDiscrete_of_anticompactSpace_of_weaklyLocallyCompactSpace
-- arc-connected-less-than-continuum-implies-subsingleton: Arc-connected spaces smaller than continuum have at most one point
public theorem certc71296ef1e2d8b6d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.ArcConnectedSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_arcConnectedSpace_of_cardinalityLessThanContinuum h2
-- arc-connected-no-nontrivial-convergent-sequence-implies-subsingleton: Every arc-connected space with no nontrivial convergent sequence is a subsingleton
public theorem certa09115e9585b4e69 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.ArcConnectedSpace X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    Subsingleton X :=
    TopologyByExample.arcConnected_not_hasNontrivialConvergentSequence_subsingleton h2
-- arc-connected-scattered-implies-subsingleton: Arc-connected scattered spaces have at most one point
public theorem certe7e5c768483be33c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.ArcConnectedSpace X] [_inst2 : TopologyByExample.ScatteredSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_arcConnectedSpace_of_scatteredSpace
-- arc-like-continua-planar: Arc-like continua are planar
noncomputable example := @TopologyByExample.ArcLike.HasIntervalMaps.exists_plane_embedding
assert_standard_axioms TopologyByExample.ArcLike.HasIntervalMaps.exists_plane_embedding
-- artinian-t0-implies-scattered: Every Artinian T₀ space is scattered
public theorem certa521b9040976a34e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.ArtinianSpace X] [_inst2 : T0Space X] :
    TopologyByExample.ScatteredSpace X :=
    TopologyByExample.ArtinianSpace.scattered
-- baire-hyperconnected-countable-dimensional-dense-singleton: Dense singletons in Baire hyperconnected countable-dimensional spaces
noncomputable example := @TopologyByExample.exists_dense_singleton_of_baire_preirreducible_countableDimensional
assert_standard_axioms TopologyByExample.exists_dense_singleton_of_baire_preirreducible_countableDimensional
-- basically-disconnected-completely-normal-hausdorff-implies-connected-quasicomponents: A space that is basically disconnected and completely normal Hausdorff has connected quasicomponents
public theorem cert6bf4fdb988908bce (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BasicallyDisconnectedSpace X] (h2 : CompletelyNormalSpace X ∧ T2Space X) :
    TopologyByExample.ConnectedQuasicomponents X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T480 _ _ inferInstance h2 hn)
-- basically-disconnected-connected-implies-strongly-connected: Connected basically disconnected spaces are strongly connected
public theorem cert2173c9594cbbc131 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BasicallyDisconnectedSpace X] [_inst2 : PreconnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.SatH.stronglyConnected_of_basicallyDisconnected
-- basically-disconnected-continuum-space-implies-countable-dimensional: A space that is basically disconnected and a continuum is countable-dimensional
public theorem cert7c9a0dc7fdb8332f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BasicallyDisconnectedSpace X] (h2 : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) :
    TopologyByExample.CountableDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T785 _ _ inferInstance h2 hn)
-- basically-disconnected-continuum-space-implies-locally-pseudometrizable: A space that is basically disconnected and a continuum is locally pseudometrizable
public theorem cert749bd6d2fa1925ad (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BasicallyDisconnectedSpace X] (h2 : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) :
    TopologyByExample.LocallyPseudoMetrizableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T784 _ _ inferInstance h2 hn)
-- basically-disconnected-dowker-implies-totally-separated: A space that is basically disconnected and a Dowker space is totally separated
public theorem certbc4e2427268b28d1 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BasicallyDisconnectedSpace X] (h2 : TopologyByExample.DowkerSpace (X)) :
    TotallySeparatedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T062 _ _ inferInstance h2 hn)
-- basically-disconnected-fully-normal-implies-connected-quasicomponents: A space that is basically disconnected and fully normal has connected quasicomponents
public theorem cert460a7374b2032890 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BasicallyDisconnectedSpace X] (h2 : TopologyByExample.FullyT4Space X ∧ T1Space X) :
    TopologyByExample.ConnectedQuasicomponents X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T078 _ _ inferInstance hn h2)
-- basically-disconnected-fully-normal-implies-countable-dimensional: A space that is basically disconnected and fully normal is countable-dimensional
public theorem certd870432ca2808618 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BasicallyDisconnectedSpace X] (h2 : TopologyByExample.FullyT4Space X ∧ T1Space X) :
    TopologyByExample.CountableDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T475 _ _ inferInstance hn h2)
-- basically-disconnected-hereditarily-realcompact-implies-zero-dimensional: A space that is basically disconnected and hereditarily realcompact is zero-dimensional
public theorem certc6e134b3f4382d1c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BasicallyDisconnectedSpace X] [_inst2 : TopologyByExample.HereditarilyRealcompactSpace X] :
    ZeroDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T591 _ _ inferInstance inferInstance hn)
-- basically-disconnected-implies-cozero-complemented: Basically disconnected spaces are cozero complemented
public theorem cert2ae28ccf228a040b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BasicallyDisconnectedSpace X] :
    TopologyByExample.CozeroComplementedSpace X :=
    TopologyByExample.basicallyDisconnected_cozeroComplemented
-- basically-disconnected-implies-strongly-zero-dimensional: A space that is basically disconnected is strongly zero-dimensional
public theorem cert3a9c365526777e31 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BasicallyDisconnectedSpace X] :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f2_1 _ _ inferInstance hn)
-- biconnected-continuous-images-real-functions: Real functions on images of locally connected spaces in biconnected spaces
noncomputable example := @TopologyByExample.BiconnectedSpace.eq_comp_of_continuous
assert_standard_axioms TopologyByExample.BiconnectedSpace.eq_comp_of_continuous
-- biconnected-k-omega-3-space-implies-cardinality-less-than-2-to-c: A space that is biconnected and a $k_{\omega,3}$-space has cardinality less than $2^{\mathfrak c}$
public theorem cert475735fb1740019f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    Cardinal.mk X < 2 ^ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T253 _ _ inferInstance hn h2)
-- biconnected-k-omega-3-space-implies-compact: A space that is biconnected and a $k_{\omega,3}$-space is compact
public theorem cert0a4e97094e7720ec (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    CompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T668 _ _ inferInstance hn h2)
-- biconnected-k-omega-3-space-implies-countable-dense-homogeneous: A space that is biconnected and a $k_{\omega,3}$-space is countable dense homogeneous
public theorem cert659c46e66682ca86 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T408 _ _ inferInstance hn h2)
-- biconnected-k-omega-3-space-implies-finite-dimensional: A space that is biconnected and a $k_{\omega,3}$-space is finite-dimensional
public theorem cert4b170e6f81ea4d2a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.FiniteDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T234 _ _ inferInstance hn h2)
-- biconnected-k-omega-3-space-implies-lc: A space that is biconnected and a $k_{\omega,3}$-space is $LC$
public theorem certfa347270dc68b752 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    LocallyContractibleSpace (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T778 _ _ inferInstance h2 hn)
-- biconnected-k-omega-3-space-implies-locally-orderable: A space that is biconnected and a $k_{\omega,3}$-space is locally orderable
public theorem cert75886827c1d1e67d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.LocallyOrderableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T462 _ _ inferInstance h2 hn)
-- biconnected-k-omega-3-space-implies-locally-simply-connected: A space that is biconnected and a $k_{\omega,3}$-space is locally simply connected
public theorem cert0802e9e48324e052 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.LocalHomotopy.LocalSimple (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T739 _ _ inferInstance h2 hn)
-- biconnected-k-omega-3-space-implies-toronto: A space that is biconnected and a $k_{\omega,3}$-space is Toronto
public theorem certed7c24ef83ac5d96 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.TorontoSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T211 _ _ inferInstance h2 hn)
-- biconnected-k-omega-3-space-implies-torsion-homeomorphism-group: A space that is biconnected and a $k_{\omega,3}$-space has a torsion homeomorphism group
public theorem cert060b697b6dae381e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.TorsionHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T203 _ _ inferInstance h2 hn)
-- biconnected-locally-arc-connected-implies-discrete: Locally arc-connected biconnected spaces are discrete
public theorem cert385d9c0e091812d1 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] [_inst2 : TopologyByExample.LocallyArcConnectedSpace X] :
    DiscreteTopology X :=
    TopologyByExample.BiconnectedSpace.discreteTopology_of_locallyArcConnectedSpace
-- biconnected-locally-euclidean-half-space-implies-compact: A space that is biconnected and locally a Euclidean half-space is compact
public theorem cert969bf5d86ef851ed (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Variable true X) :
    CompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T712 _ _ inferInstance hn h2)
-- biconnected-locally-euclidean-implies-sigma-locally-compact: A space that is biconnected and locally Euclidean is σ-locally compact
public theorem certc6d87f2675d4e08a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Variable false X) :
    SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T740 _ _ inferInstance h2 hn)
-- biconnected-locally-n-euclidean-implies-k-omega-1-space: A space that is biconnected and locally $n$-Euclidean is a $k_{\omega,1}$-space
public theorem cert0b4d78c6b3877b2a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalModels.Fixed false X) :
    TopologyByExample.CompactTests.KOmega false X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T864 _ _ inferInstance hn h2)
-- biconnected-not-quasi-sober-implies-not-weakly-contractible: A space that is biconnected and not quasi-sober is not weakly contractible
public theorem certe9fe15d902d65ad0 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] (h2 : ¬(QuasiSober X)) :
    ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T532 _ _ inferInstance h2 hn)
-- biconnected-not-t0-implies-completely-normal: Biconnected spaces that are not T₀ are completely normal
public theorem cert6a5dcdf6eb8f8124 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] (h2 : ¬(T0Space X)) :
    CompletelyNormalSpace X :=
    TopologyByExample.completelyNormalSpace_of_biconnected_not_t0 h2
-- biconnected-not-t0-three-point-bound: Biconnected spaces that are not T₀ have at most three points
noncomputable example := @TopologyByExample.BiconnectedSpace.exists_three_cover_of_not_t0
assert_standard_axioms TopologyByExample.BiconnectedSpace.exists_three_cover_of_not_t0
-- biconnected-scattered-implies-strongly-connected: Biconnected scattered spaces are strongly connected
public theorem certfaa5fb4d58f85ee5 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] [_inst2 : TopologyByExample.ScatteredSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_biconnectedSpace_of_scatteredSpace
-- biconnected-t2-implies-punctiform: Hausdorff biconnected spaces are punctiform
public theorem cert153ca11aa5bc0a6d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T2Space X] [_inst2 : TopologyByExample.BiconnectedSpace X] :
    TopologyByExample.PunctiformSpace X :=
    TopologyByExample.PolishSpaces.biconnected_t2_punctiform
-- biconnected-ultraconnected-implies-omega-lindelof: A space that is biconnected and ultraconnected is ω-Lindelöf
public theorem cert5a532778c50a6eb6 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] [_inst2 : TopologyByExample.UltraconnectedSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T056 _ _ inferInstance hn inferInstance)
-- biconnected-weakly-contractible-implies-zero-set-f-space: A space that is biconnected and weakly contractible is an F-space in the zero-set sense
public theorem certcdba2b69192026a9 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.ZeroSetFSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T622 _ _ inferInstance h2 hn)
-- bihomogeneous-abelian-homeo-implies-torsion-homeo: Bihomogeneous spaces with an abelian homeomorphism group have a torsion homeomorphism group
public theorem cert2ff1ac4d2cb3f46b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.BihomogeneousSpace X] [_inst2 : TopologyByExample.AbelianHomeomorphismGroup X] :
    TopologyByExample.TorsionHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.bihomogeneous_abelian_torsion
-- bing-collectionwise-normal-moore-metrization: Bing’s collectionwise-normal Moore-space theorem
noncomputable example := @TopologyByExample.metrizableSpace_of_collectionwiseNormal_development
assert_standard_axioms TopologyByExample.metrizableSpace_of_collectionwiseNormal_development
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
public theorem cert8b5fef4b843f78dd (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CSpace X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
    TopologyByExample.SatF.basicallyDisconnected_of_cSpace
-- c-space-implies-open-path-components: $C$-spaces have open path components
public theorem certa55abefdbd5b56cf (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CSpace X] :
    TopologyByExample.LocalHomotopy.OpenPathComponents (X) :=
    TopologyByExample.SatM.openPathComponents_of_cSpace
-- cardinality-2-to-c-implies-cardinality-at-most-2-to-c: A space that has cardinality equal to $2^{\mathfrak c}$ has cardinality at most $2^{\mathfrak{c}}$
public theorem cert7a47483aadf0f240 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : Cardinal.mk X = 2 ^ Cardinal.continuum) :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.c1_2 _ h1 hn)
-- cardinality-2-to-c-implies-not-cardinality-less-than-2-to-c: A space that has cardinality equal to $2^{\mathfrak c}$ does not have cardinality less than $2^{\mathfrak c}$
public theorem cert644b7fcbe131b60d (X : Type u) [_inst0 : TopologicalSpace X] (h1 : Cardinal.mk X = 2 ^ Cardinal.continuum) :
    ¬(Cardinal.mk X < 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.c1_3 _ h1 hn)
-- cardinality-aleph-one-implies-uncountable: A space of cardinality $\aleph_1$ is uncountable
public theorem cert91011e007c75d0a2 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph 1) :
    ¬(Countable X) :=
    TopologyByExample.CardinalityAlephOne.not_countable h1
-- cardinality-at-most-2-to-c-implies-below-measurable: Spaces of cardinality at most $2^{\mathfrak c}$ lie below every measurable cardinal
public theorem cert693cac3853eefd8b (X : Type u) [_inst0 : TopologicalSpace X] (h1 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :
    TopologyByExample.BelowMeasurable X :=
    TopologyByExample.BelowMeasurable.two_continuum h1
-- cardinality-at-most-c-not-less-implies-cardinality-c: Every space of cardinality at most $\mathfrak{c}$ and not smaller than $\mathfrak{c}$ has cardinality $\mathfrak{c}$
public theorem cert434649ea3cc9a725 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : Cardinal.mk X ≤ Cardinal.continuum) (h2 : ¬(Cardinal.mk X < Cardinal.continuum)) :
    Cardinal.mk X = Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.cardinalityContinuum_of_le_of_not_lt h1 h2
-- cardinality-c-implies-not-cardinality-less-than-c: A space of cardinality $\mathfrak{c}$ does not have cardinality less than $\mathfrak{c}$
public theorem cert7d40ffe51adfb916 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.continuum) :
    ¬(Cardinal.mk X < Cardinal.continuum) :=
    TopologyByExample.cardinalityContinuum_not_less h1
-- cardinality-less-than-2-to-c-implies-cardinality-at-most-2-to-c: A space that has cardinality less than $2^{\mathfrak c}$ has cardinality at most $2^{\mathfrak{c}}$
public theorem certc1fbe5a9a81709e8 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : Cardinal.mk X < 2 ^ Cardinal.continuum) :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.c1_4 _ h1 hn)
-- cardinality-less-than-c-implies-not-closed-discrete-continuum: Spaces of cardinality less than $\mathfrak{c}$ have no closed discrete subset of cardinality $\mathfrak{c}$
public theorem certd3700685f68f3ab4 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) :
    ¬(∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :=
    TopologyByExample.SizeTwoGapResolutions.not_closedDiscreteContinuum_of_cardinalityLessThanContinuum h1
-- cardinality-less-than-c-k-omega-3-space-implies-totally-disconnected: A space that has cardinality less than $\mathfrak{c}$ and is a $k_{\omega,3}$-space is totally disconnected
public theorem cert379320a50699dfb2 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TotallyDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T286 _ _ h1 h2 hn)
-- cardinality-less-than-c-weakly-contractible-implies-pseudocompact: A space that has cardinality less than $\mathfrak{c}$ and is weakly contractible is pseudocompact
public theorem cert402cdf33854217cf (X : Type u) [_inst0 : TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.PseudocompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T451 _ _ h1 hn h2)
-- ccc-dense-subspace: Dense subspaces inherit the countable chain condition
noncomputable example := @TopologyByExample.ccc_of_isDenseInducing
assert_standard_axioms TopologyByExample.ccc_of_isDenseInducing
-- ccc-hereditarily-collectionwise-normal-implies-countable-spread: Hereditarily collectionwise normal spaces with the countable chain condition have countable spread
public theorem certf2f1e1a3722fdfad (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [_inst1 : TopologyByExample.HereditarilyCollectionwiseNormalSpace X] :
    TopologyByExample.CountableSpread X :=
    TopologyByExample.SatM.countableSpread_of_ccc_hereditarilyCollectionwiseNormal h1
-- cdh-countable-open-discrete: Countable open subspaces of second-countable countable dense homogeneous spaces are discrete
noncomputable example := @TopologyByExample.CdhOrbits.discrete_of_countable_open
assert_standard_axioms TopologyByExample.CdhOrbits.discrete_of_countable_open
-- cdh-orbit-decomposition: Orbit decomposition of second-countable countable dense homogeneous spaces
noncomputable example := @TopologyByExample.CdhOrbits.decomposition
assert_standard_axioms TopologyByExample.CdhOrbits.decomposition
-- cech-complete-countable-network-implies-gdelta-diagonal: A space that is Čech complete and has a countable network has a $G_\delta$-diagonal
public theorem cert6534b531f485bfbc (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CechCompleteSpace X] [_inst2 : TopologyByExample.CountableNetwork X] :
    IsGδ (Set.diagonal X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T343 _ _ inferInstance inferInstance hn)
-- cech-complete-countable-network-implies-monotonically-normal: A space that is Čech complete and has a countable network is monotonically normal
public theorem cert4457730ca8595153 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CechCompleteSpace X] [_inst2 : TopologyByExample.CountableNetwork X] :
    TopologyByExample.MonotonicallyNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T154 _ _ inferInstance inferInstance hn)
-- cech-complete-paracompact-submetrizable-implies-metrizable: Paracompact submetrizable Čech-complete spaces are metrizable
public theorem cert360919d8543bb914 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CechCompleteSpace X] [_inst2 : ParacompactSpace X] [_inst3 : TopologyByExample.SubmetrizableSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.metrizable_of_cech_paracompact_submetrizable
-- cech-pospisil: The Čech–Pospíšil lower-character theorem
noncomputable example := @TopologyByExample.CardinalFunctions.two_power_le_cardinal_of_le_localCharacter
assert_standard_axioms TopologyByExample.CardinalFunctions.two_power_le_cardinal_of_le_localCharacter
-- cgwh-noetherian-implies-countable-homeomorphism-group: A space that is CGWH and Noetherian has a countable homeomorphism group
public theorem cert35eed2545decd4bd (X : Type u) [_inst0 : TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) [_inst1 : TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.CountableHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T091 _ _ h1 hn inferInstance)
-- cgwh-noetherian-implies-door: A space that is CGWH and Noetherian is a door space
public theorem cert1f8434c344aa22ec (X : Type u) [_inst0 : TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) [_inst1 : TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.DoorSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T289 _ _ h1 hn inferInstance)
-- cgwh-noetherian-implies-locally-arc-connected: A space that is CGWH and Noetherian is locally arc connected
public theorem cert75cf964431b18d7b (X : Type u) [_inst0 : TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) [_inst1 : TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.LocallyArcConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T148 _ _ h1 hn inferInstance)
-- ch-cardinality-aleph-one-implies-cardinality-c: Under CH a space of size $\aleph_1$ has cardinality continuum
public theorem cert6edfeffaf6a627a6 (a1 : Cardinal.continuum.{0} = Cardinal.aleph 1) (X : Type u) [_inst0 : TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph 1) :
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
public theorem cert1dd4525ce7c4eee2 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :
    ¬(∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.not_countableExtent_of_exists_closed_discrete_continuum_le h1
-- closed-discrete-isolated-not-pseudocompact: A space with an infinite closed set of isolated points is not pseudocompact
noncomputable example := @TopologyByExample.not_pseudocompactSpace_of_isClosed_of_isOpen_singleton
assert_standard_axioms TopologyByExample.not_pseudocompactSpace_of_isClosed_of_isOpen_singleton
-- closed-extension-alexandrov-reflection: Closed extensions reflect Alexandrovness
public theorem certe580263bd456c7a5 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((AlexandrovDiscrete (TopologyByExample.ClosedExtension X)) → (AlexandrovDiscrete X)) :=
    fun h ↦ TopologyByExample.ClosedExtension.alexandrovDiscrete_iff.1 h
-- closed-extension-alexandrov: The closed extension of an Alexandrov space is Alexandrov
public theorem cert095b11ba4d3a1496 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : AlexandrovDiscrete X] :
    AlexandrovDiscrete (TopologyByExample.ClosedExtension X) :=
    TopologyByExample.ClosedExtension.instAlexandrovDiscrete
-- closed-extension-baire: Every closed extension is Baire
public theorem certcec7d4635093743f (X : Type u) [_inst0 : TopologicalSpace X] :
    ((BaireSpace (TopologyByExample.ClosedExtension X))) :=
    TopologyByExample.ClosedExtension.baireSpace
-- closed-extension-closed-subspace: A space is a closed subspace of its closed extension
noncomputable example := @TopologyByExample.ClosedExtension.isClosedEmbedding_some
assert_standard_axioms TopologyByExample.ClosedExtension.isClosedEmbedding_some
-- closed-extension-compact-open-homeo-group: Closed extension preserves and reflects having a compact-open topological homeomorphism group
public theorem cert0f48bf315f638834 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.CompactOpenHomeoGroup X) :=
    TopologyByExample.HomeoGroups.closedExtension_compactOpenHomeoGroup_iff
-- closed-extension-countable-extent: A closed extension preserves countable extent
public theorem cert87f95bcb5a21c4d9 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set (TopologyByExample.ClosedExtension X), ¬ s.Countable → ∃ x, AccPt x (𝓟 s))) :=
    TopologyByExample.closedExtension_countableExtent
-- closed-extension-countable-tightness: Closed extensions and countable tightness
public theorem certdb85836db8e3272f (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.CountablyTightSpace X) :=
    TopologyByExample.GapTransfers.countablyTightSpace_closedExtension_iff
-- closed-extension-countably-paracompact: A closed extension is countably paracompact iff the space is countably compact
public theorem cert833bff3431e2afaa (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.CountablyParacompactSpace (TopologyByExample.ClosedExtension X)) → (CountablyCompactSpace X)) ∧ ((CountablyCompactSpace X) → (TopologyByExample.CountablyParacompactSpace (TopologyByExample.ClosedExtension X))) :=
    ⟨TopologyByExample.ClosedExtension.countablyParacompactSpace_iff.1, TopologyByExample.ClosedExtension.countablyParacompactSpace_iff.2⟩
-- closed-extension-finite-cantor-bendixson-rank: Finite Cantor–Bendixson rank and closed extensions
public theorem certabeb5cbabf047eab (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.FiniteCantorBendixsonRankSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.FiniteCantorBendixsonRankSpace X) :=
    TopologyByExample.ClosedExtension.rank_transfer
-- closed-extension-fixed-point-property: Fixed points of continuous self-maps of closed extensions
public theorem certebe38df67f0d3e3a (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.FixedPointProperty X) → (TopologyByExample.FixedPointProperty (TopologyByExample.ClosedExtension X))) ∧ ((T1Space X) → (TopologyByExample.FixedPointProperty (TopologyByExample.ClosedExtension X))) :=
    ⟨fun h ↦ TopologyByExample.ClosedExtension.fixed_of_fpp_or_t1 (Or.inl h), fun h ↦ TopologyByExample.ClosedExtension.fixed_of_fpp_or_t1 (Or.inr h)⟩
-- closed-extension-frechet-urysohn-reflection: The Fréchet–Urysohn property and closed extensions
public theorem cert1e0deb825241a960 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((FrechetUrysohnSpace (TopologyByExample.ClosedExtension X)) → (FrechetUrysohnSpace X)) :=
    fun _ ↦ TopologyByExample.ClosedExtension.frechet_reflect
-- closed-extension-has-closed-point: Closed extensions preserve having a closed point
public theorem certa418e67695309f0e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasClosedPoint X] :
    TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension X) :=
    TopologyByExample.hasClosedPoint_closedExtension
-- closed-extension-has-generic-point: A closed extension has a generic point
public theorem cert113810d3d64de976 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HasGenericPoint (TopologyByExample.ClosedExtension X))) :=
    TopologyByExample.ClosedExtension.hasGenericPoint
-- closed-extension-lindelof: A closed extension is Lindelöf iff the space is
public theorem cert2aabb52f5192e069 (X : Type u) [_inst0 : TopologicalSpace X] :
    (LindelofSpace (TopologyByExample.ClosedExtension X)) ↔ (LindelofSpace X) :=
    TopologyByExample.ClosedExtension.lindelofSpace_iff
-- closed-extension-locally-path-connected: A closed extension is locally path connected
public theorem cert293df6a8f14bd259 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((LocallyPathConnectedSpace (TopologyByExample.ClosedExtension X))) :=
    inferInstance
-- closed-extension-metacompact: A closed extension is metacompact iff the space is compact
public theorem certc15f4ab538e590ae (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.MetacompactSpace (TopologyByExample.ClosedExtension X)) → (CompactSpace X)) ∧ ((CompactSpace X) → (TopologyByExample.MetacompactSpace (TopologyByExample.ClosedExtension X))) :=
    ⟨TopologyByExample.ClosedExtension.metacompactSpace_iff.1, TopologyByExample.ClosedExtension.metacompactSpace_iff.2⟩
-- closed-extension-noetherian: A closed extension is Noetherian iff the space is
public theorem cert32d5607c75a393cb (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologicalSpace.NoetherianSpace X) :=
    TopologyByExample.ClosedExtension.noetherianSpace_iff
-- closed-extension-not-almost-discrete: Closed extensions of nontrivial spaces are not almost discrete
public theorem certde4b48148be2a44a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Nontrivial X] :
    ((TopologyByExample.AlmostDiscreteSpace (TopologyByExample.ClosedExtension X)) → False) :=
    TopologyByExample.GapTransfers.not_almostDiscreteSpace_closedExtension
-- closed-extension-not-open-orbits: Closed extensions of nonempty spaces do not have open orbits
public theorem cert82d49870302fbf2f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Nonempty X] :
    ((TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension X)) → False) ∧ ((TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension X)) → False) :=
    ⟨TopologyByExample.HomeoGroups.closedExtension_not_openOrbits, TopologyByExample.HomeoGroups.closedExtension_not_homogeneous⟩
-- closed-extension-not-totally-separated: The closed extension of a nonempty space is not totally separated
public theorem cert2fa8297a3a56470e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Nonempty X] :
    ((TotallySeparatedSpace (TopologyByExample.ClosedExtension X)) → False) :=
    TopologyByExample.ClosedExtension.not_totallySeparatedSpace
-- closed-extension-p-space: The P-space property and closed extensions
public theorem cert5e55f8557bcb417e (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.PSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.PSpace X) :=
    TopologyByExample.ClosedExtension.pSpace_iff
-- closed-extension-paracompact: A closed extension is paracompact iff the space is compact
public theorem certce89463ad00951cf (X : Type u) [_inst0 : TopologicalSpace X] :
    ((ParacompactSpace (TopologyByExample.ClosedExtension X)) → (CompactSpace X)) ∧ ((CompactSpace X) → (ParacompactSpace (TopologyByExample.ClosedExtension X))) :=
    ⟨TopologyByExample.ClosedExtension.paracompactSpace_iff.1, TopologyByExample.ClosedExtension.paracompactSpace_iff.2⟩
-- closed-extension-rigid: A closed extension is rigid iff the space is
public theorem certed750c545fd86246 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.RigidSpace X) :=
    TopologyByExample.HomeoGroups.closedExtension_rigid_iff
-- closed-extension-second-countable: A closed extension is second countable iff the space is
public theorem cert0384e7fce5463d77 (X : Type u) [_inst0 : TopologicalSpace X] :
    (SecondCountableTopology (TopologyByExample.ClosedExtension X)) ↔ (SecondCountableTopology X) :=
    TopologyByExample.ClosedExtension.secondCountableTopology_iff
-- closed-extension-sequentially-compact: A closed extension is sequentially compact iff the space is
public theorem cert4cde4b320c51d7eb (X : Type u) [_inst0 : TopologicalSpace X] :
    (SeqCompactSpace (TopologyByExample.ClosedExtension X)) ↔ (SeqCompactSpace X) :=
    TopologyByExample.ClosedExtension.seqCompactSpace_iff
-- closed-extension-sigma-relatively-compact: A closed extension is σ-relatively compact iff the space is
public theorem certe400b0541504e324 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.CoverGames.SigmaRelative (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.CoverGames.SigmaRelative X) :=
    TopologyByExample.SatX3.sigmaRelative_closedExtension_iff
-- closed-extension-small-cardinalities: Three and four points in a closed extension
public theorem certc0963d3f62051a12 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((Subsingleton X) ∨ (3 ≤ Cardinal.mk (TopologyByExample.ClosedExtension X))) ∧ ((4 ≤ Cardinal.mk (TopologyByExample.ClosedExtension X)) → (3 ≤ Cardinal.mk X)) ∧ ((3 ≤ Cardinal.mk X) → (4 ≤ Cardinal.mk (TopologyByExample.ClosedExtension X))) :=
    TopologyByExample.SmallCardinalities.extension (X := X)
-- closed-extension-sober: A closed extension is sober iff the space is
public theorem certd3a68fe0b3c40f43 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.SoberSpace X) :=
    TopologyByExample.ClosedExtension.soberSpace_iff
-- closed-extension-t-d: A closed extension is $T_D$ iff the space is
public theorem cert376b87ed3f5d0a61 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.TDSpace X) :=
    TopologyByExample.ClosedExtension.tdSpace_iff
-- closed-extension-weight-at-most-c: Weight at most the continuum and closed extensions
public theorem cert96eb3d27e8aa18af (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.WeightAtMostContinuum X) :=
    TopologyByExample.ClosedExtension.weight_iff
-- closed-extension-well-filtered: A closed extension is well-filtered iff the space is
public theorem cert5e9ff52789a0db2e (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.WellFilteredSpace X) :=
    TopologyByExample.ClosedExtension.wellFilteredSpace_iff
-- closed-monotone-map-connected-preimages: Connected preimages under closed maps
noncomputable example := @TopologyByExample.isPreconnected_preimage_of_connectedFibers
assert_standard_axioms TopologyByExample.isPreconnected_preimage_of_connectedFibers
-- cofinite-point-core-compact: A cofinite-point extension is core-compact iff the space is
public theorem cert90ac43c56709aeb0 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.CoreCompactSpace (TopologyByExample.CofinitePoint X)) ↔ (TopologyByExample.CoreCompactSpace X) :=
    TopologyByExample.CofinitePoint.coreCompactSpace_iff
-- cofinite-point-countable-dimensional: Countable dimension of the cofinite-point extension
public theorem cert826679213c2a1d8d (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.CountableDimensionalSpace (TopologyByExample.CofinitePoint X)) ↔ (TopologyByExample.CountableDimensionalSpace X) :=
    TopologyByExample.CofinitePoint.countableDimensional_iff
-- cofinite-point-countable-tightness: Countable tightness of a cofinite-point extension
public theorem certc2bc4afa01483d5f (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.CountablyTightSpace (TopologyByExample.CofinitePoint X)) ↔ (TopologyByExample.CountablyTightSpace X) :=
    TopologyByExample.CofinitePoint.tight_iff
-- cofinite-point-finite-dimensional: Cofinite-point extensions preserve finite dimensionality
public theorem cert3251f666b957565e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.FiniteDimensionalSpace X] :
    TopologyByExample.FiniteDimensionalSpace (TopologyByExample.CofinitePoint X) :=
    TopologyByExample.CofinitePoint.finiteDimensional
-- cofinite-point-finite: A cofinite-point extension is finite iff the space is
public theorem cert9288ab1435721d0d (X : Type u) [_inst0 : TopologicalSpace X] :
    (Finite (TopologyByExample.CofinitePoint X)) ↔ (Finite X) :=
    TopologyByExample.CofinitePoint.finite_iff
-- cofinite-point-locally-compact: A cofinite-point extension is locally compact iff the space is
public theorem certac1b2257aa667d73 (X : Type u) [_inst0 : TopologicalSpace X] :
    (LocallyCompactSpace (TopologyByExample.CofinitePoint X)) ↔ (LocallyCompactSpace X) :=
    TopologyByExample.CofinitePoint.locallyCompactSpace_iff
-- cofinite-point-noetherian: The Noetherian property and cofinite-point extensions
public theorem cert604093fb1424c14a (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologicalSpace.NoetherianSpace (TopologyByExample.CofinitePoint X)) ↔ (TopologicalSpace.NoetherianSpace X) :=
    TopologyByExample.CofinitePoint.noetherian_transfer
-- cofinite-point-t1: A cofinite-point extension is T₁ iff the space is
public theorem certa7c6ba13af049c69 (X : Type u) [_inst0 : TopologicalSpace X] :
    (T1Space (TopologyByExample.CofinitePoint X)) ↔ (T1Space X) :=
    TopologyByExample.CofinitePoint.t1Space_iff
-- cofinite-point-unique-sequential-limits: Unique sequential limits in a cofinite-point extension
public theorem certef3a9d62930391c8 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.CofinitePoint X)) → (TopologyByExample.SequentiallyDiscreteSpace X)) ∧ ((TopologyByExample.SequentiallyDiscreteSpace X) → (TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.CofinitePoint X))) :=
    ⟨TopologyByExample.SinglePointUnique.cofinitePoint_iff.mp, TopologyByExample.SinglePointUnique.cofinitePoint_iff.mpr⟩
-- cofinite-refinement-anticompact: Anticompactness and cofinite refinement
public theorem cert4979844e66e6d5d0 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.AnticompactSpace (TopologyByExample.CofiniteRefinement X)) ↔ (TopologyByExample.AnticompactSpace X) :=
    TopologyByExample.CofiniteRefinement.anticompactSpace_iff
-- cofinite-refinement-cardinality-c: Cofinite refinement and spaces with cardinality equal to $\mathfrak{c}$
public theorem certabc2abdd1f22a27d (X : Type u) [_inst0 : TopologicalSpace X] :
    (Cardinal.mk (TopologyByExample.CofiniteRefinement X) = Cardinal.continuum) ↔ (Cardinal.mk X = Cardinal.continuum) :=
    TopologyByExample.CofiniteRefinement.cardinalityC_iff
-- cofinite-refinement-coherent: Coherence of the cofinite refinement implies coherence of the space
public theorem cert26ab274e27782500 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.CoherentSpace (TopologyByExample.CofiniteRefinement X)) → (TopologyByExample.CoherentSpace X)) :=
    TopologyByExample.CofiniteRefinement.coherentSpace_of_refinement
-- cofinite-refinement-compact-open-basis: Compact open bases and cofinite refinement
public theorem cert57804a23c685c8b0 (X : Type u) [_inst0 : TopologicalSpace X] :
    (PrespectralSpace (TopologyByExample.CofiniteRefinement X)) ↔ (PrespectralSpace X) :=
    TopologyByExample.CofiniteRefinement.prespectralSpace_iff
-- cofinite-refinement-countable-homeomorphism-group: Countability of the homeomorphism group of a cofinite refinement
public theorem certe383099f4e06b1dc (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CofiniteRefinement X)) → (TopologyByExample.CountableHomeomorphismGroup X)) :=
    TopologyByExample.CofiniteRefinement.reflectCountableHomeomorphismGroup
-- cofinite-refinement-countably-compact: Countable compactness and cofinite refinement
public theorem cert821678831df64b93 (X : Type u) [_inst0 : TopologicalSpace X] :
    (CountablyCompactSpace (TopologyByExample.CofiniteRefinement X)) ↔ (CountablyCompactSpace X) :=
    TopologyByExample.CofiniteRefinement.countablyCompactSpace_iff
-- cofinite-refinement-finite-cantor-bendixson-rank: Cofinite refinement preserves finiteness of Cantor–Bendixson rank
public theorem certc47d38a78d3da03e (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.FiniteCantorBendixsonRankSpace X) → (TopologyByExample.FiniteCantorBendixsonRankSpace (TopologyByExample.CofiniteRefinement X))) :=
    TopologyByExample.CofiniteRefinement.finiteRank
-- cofinite-refinement-finite-homeomorphism-group: Finiteness of the homeomorphism group of a cofinite refinement
public theorem certb4866546d54d61c8 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CofiniteRefinement X)) → (TopologyByExample.FiniteHomeomorphismGroup X)) :=
    TopologyByExample.CofiniteRefinement.reflectFiniteHomeomorphismGroup
-- cofinite-refinement-has-countable-dispersion-set: Cofinite refinement preserves countable dispersion sets
public theorem certfdc1eca8439dfa39 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HasCountableDispersionSet X) → (TopologyByExample.HasCountableDispersionSet (TopologyByExample.CofiniteRefinement X))) :=
    TopologyByExample.CofiniteRefinement.countableDispersion
-- cofinite-refinement-homogeneous: Cofinite refinement preserves homogeneity
public theorem certf994e3d2484376b5 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace (TopologyByExample.CofiniteRefinement X) :=
    TopologyByExample.CofiniteRefinement.homogeneousSpace
-- cofinite-refinement-lindelof: Lindelöf subsets and cofinite refinement
public theorem cert0da94a7c5594b384 (X : Type u) [_inst0 : TopologicalSpace X] :
    (LindelofSpace (TopologyByExample.CofiniteRefinement X)) ↔ (LindelofSpace X) :=
    TopologyByExample.CofiniteRefinement.lindelofSpace_iff
-- cofinite-refinement-pseudocompact: Pseudocompactness of the cofinite refinement implies pseudocompactness of the space
public theorem certe01570afef710abe (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.PseudocompactSpace (TopologyByExample.CofiniteRefinement X)) → (TopologyByExample.PseudocompactSpace X)) :=
    TopologyByExample.CofiniteRefinement.reflectPseudocompact
-- cofinite-refinement-weakly-locally-compact: Weak local compactness and cofinite refinement
public theorem cert9495865edb4bd054 (X : Type u) [_inst0 : TopologicalSpace X] :
    (WeaklyLocallyCompactSpace (TopologyByExample.CofiniteRefinement X)) ↔ (WeaklyLocallyCompactSpace X) :=
    TopologyByExample.CofiniteRefinement.weaklyLocallyCompactSpace_iff
-- collapse-baire: Collapsing a closed set with empty interior in a Baire space gives a Baire space
noncomputable example := @TopologyByExample.Collapse.baireSpace
assert_standard_axioms TopologyByExample.Collapse.baireSpace
-- collapse-closed-metrizable: Collapsing a closed subset of a metrizable space gives a T₁, perfectly normal, paracompact space
noncomputable example := @TopologyByExample.Collapse.metrizable_collapse
assert_standard_axioms TopologyByExample.Collapse.metrizable_collapse
-- collectionwise-hausdorff-countable-chain-condition-implies-countable-extent: Collectionwise Hausdorff spaces with the countable chain condition have countable extent
public theorem cert597afba158decc45 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CollectionwiseHausdorffSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.countableExtent_of_collectionwiseHausdorff h2
-- collectionwise-normal-implies-normal: Collectionwise normal spaces are normal
public theorem certe3e05d16d83ac6bb (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CollectionwiseNormalSpace X] :
    NormalSpace X :=
    inferInstance
-- compact-embeddable-in-real-line-cdh-implies-zero-dim: Compact countable dense homogeneous subspaces of the real line are zero-dimensional
public theorem certd8b39145d7f52d68 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactSpace X] [_inst2 : TopologyByExample.EmbeddableInRealLine X] [_inst3 : TopologyByExample.CountableDenseHomogeneousSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.PolishSpaces.compact_embeddableInRealLine_cdh_zeroDimensional
-- compact-embeddable-in-real-line-implies-linearly-orderable: Compact subspaces of the real line are linearly orderable
public theorem certbe904548faa2d1ca (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactSpace X] [_inst2 : TopologyByExample.EmbeddableInRealLine X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.PolishSpaces.compact_embeddableInRealLine_linearlyOrderable
-- compact-homogeneous-hfpp-implies-connected: Compact homogeneous spaces with the homeomorphism fixed-point property are connected
public theorem cert668023408bd2e9b2 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactSpace X] [_inst2 : TopologyByExample.HomeomorphismFixedPointProperty X] [_inst3 : TopologyByExample.HomogeneousSpace X] :
    PreconnectedSpace X :=
    TopologyByExample.HomeoGroups.preconnectedSpace_of_compact_homogeneous_homeomorphismFixedPointProperty
-- compact-implies-omega-bounded: Compact spaces are ω-bounded
public theorem certda3d46959c7e36b9 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactSpace X] :
    ∀ s : Set X, s.Countable → IsCompact (closure s) :=
    fun _ _ ↦ isClosed_closure.isCompact
-- compact-kc-space-implies-closed-retracts: Compact KC spaces have closed retracts
public theorem certbb17fc6f4b3d2ec9 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactSpace X] [_inst2 : TopologyByExample.KCSpace X] :
    TopologyByExample.ClosedRetracts X :=
    TopologyByExample.compact_kc_closedRetracts
-- compact-kc-square-implies-t2: A compact space with a KC square is Hausdorff
public theorem certbc02fc88077a329b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactSpace X] [_inst2 : TopologyByExample.KCSquare X] :
    T2Space X :=
    TopologyByExample.t2Space_of_compactSpace_of_kcSquare
-- compact-metric-no-separated-sequence: Compact metric sets contain no infinite uniformly separated sequence
noncomputable example := @TopologyByExample.CompleteErdos.no_compact_separated_sequence
assert_standard_axioms TopologyByExample.CompleteErdos.no_compact_separated_sequence
-- compact-metrizable-abelian-dense-orbits: Dense orbits of an abelian homeomorphism group on a compact metrizable space
noncomputable example := @TopologyByExample.HomeoGroups.homogeneous_of_dense_orbits
assert_standard_axioms TopologyByExample.HomeoGroups.homogeneous_of_dense_orbits
-- compact-metrizable-abelian-torsion-finitely-many-orbits-implies-finite: Compact metrizable spaces with finitely many orbits and abelian torsion homeomorphism group are finite
public theorem certfc869333905f54e7 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactSpace X] [_inst2 : TopologicalSpace.MetrizableSpace X] [_inst3 : TopologyByExample.AbelianHomeomorphismGroup X] [_inst4 : TopologyByExample.TorsionHomeomorphismGroup X] [_inst5 : TopologyByExample.FinitelyManyOrbitsSpace X] :
    Finite X :=
    TopologyByExample.HomeoGroups.finite_of_compact_metrizable_abelian_torsion_finiteOrbits
-- compact-metrizable-implies-dyadic: Compact metrizable spaces are dyadic
public theorem certfd79ec6cf88bb968 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactSpace X] [_inst2 : TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.DyadicSpace X :=
    TopologyByExample.CompactHausdorff.compact_metrizable_dyadic
-- compact-metrizable-slh-torsion-implies-finite: Compact metrizable strongly locally homogeneous spaces with a torsion homeomorphism group are finite
public theorem certfc1e767821999baf (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactSpace X] [_inst2 : TopologicalSpace.MetrizableSpace X] [_inst3 : TopologyByExample.StronglyLocallyHomogeneousSpace X] [_inst4 : TopologyByExample.TorsionHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.finite_of_compact_metrizable_slh_torsion
-- compact-monotone-images-indecomposable: Compact monotone images of indecomposable spaces
noncomputable example := @TopologyByExample.IndecomposableSpace.of_surjective_monotone
assert_standard_axioms TopologyByExample.IndecomposableSpace.of_surjective_monotone
-- compact-normal-biconnected-implies-strongly-connected: Compact normal biconnected spaces are strongly connected
public theorem cert82974595d1651b1c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactSpace X] [_inst2 : NormalSpace X] [_inst3 : TopologyByExample.BiconnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_compactSpace_of_normalSpace_of_biconnectedSpace
-- compact-scattered-implies-sequentially-compact: Compact scattered spaces are sequentially compact
public theorem cert7c65a4c07f0d7737 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactSpace X] [_inst2 : TopologyByExample.ScatteredSpace X] :
    SeqCompactSpace X :=
    TopologyByExample.OpenProblemTheorems.seqCompactSpace_of_compact_scattered
-- compact-set-plus-isolated-points-paracompact: A compact set together with isolated points gives a paracompact space
noncomputable example := @TopologyByExample.paracompactSpace_of_compact_and_isolated
assert_standard_axioms TopologyByExample.paracompactSpace_of_compact_and_isolated
-- compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c: Compact Hausdorff Fréchet–Urysohn ccc spaces have cardinality at most continuum
public theorem cert5a35024bcc2d1827 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactSpace X] [_inst2 : T2Space X] [_inst3 : FrechetUrysohnSpace X] (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.compact_t2_frechetUrysohn_ccc_cardAtMostContinuum h4
-- compact-t2-implies-connected-quasicomponents: Compact Hausdorff spaces have connected quasicomponents
public theorem cert0fe02fbcf0f6971d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactSpace X] [_inst2 : T2Space X] :
    TopologyByExample.ConnectedQuasicomponents X :=
    TopologyByExample.ConnectedQuasicomponents.of_compact
-- compact-t2-radial-ccc-implies-cardinality-at-most-c: Compact Hausdorff radial ccc spaces have cardinality at most continuum
public theorem certab89bbc803c1b34b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactSpace X] [_inst2 : T2Space X] [_inst3 : TopologyByExample.RadialSpace X] (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.compact_t2_radial_ccc_cardAtMostContinuum h4
-- compact-ultraconnected-implies-has-focal-point: Every nonempty compact ultraconnected space has a focal point
public theorem cert14327ab654152818 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactSpace X] [_inst2 : TopologyByExample.UltraconnectedSpace X] [_inst3 : Nonempty X] :
    TopologyByExample.HasFocalPoint X :=
    TopologyByExample.HasFocalPoint.of_compact
-- compact-zero-dim-2nd-t1-no-iso-nonempty-implies-group: Nonempty compact crowded zero-dimensional second-countable T1 spaces admit a group structure
public theorem certe83289401aa659f2 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactSpace X] [_inst2 : ZeroDimensionalSpace X] [_inst3 : SecondCountableTopology X] [_inst4 : T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) [_inst5 : Nonempty X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.PolishSpaces.compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_admitsTopologicalGroupStructure h5
-- complementary-enumeration-escape: Two complementary enumerations escaping a bound
noncomputable example := @TopologyByExample.ScaleSets.exists_complement_escape
assert_standard_axioms TopologyByExample.ScaleSets.exists_complement_escape
-- complete-lattice-scott-compact-coherent-well-filtered: Scott spaces of complete lattices are compact, coherent and well-filtered
noncomputable example := @TopologyByExample.ScottCompleteLattice.compact_coherent_wellFiltered
assert_standard_axioms TopologyByExample.ScottCompleteLattice.compact_coherent_wellFiltered
-- complete-linearly-orderable-countable-sets-closed-implies-has-isolated-point: A space that is completely linearly orderable and has all countable subsets closed has an isolated point
public theorem certa1c5f49bb784b640 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, letI := o; OrderTopology X) [_inst1 : TopologyByExample.CountableSetsClosed X] :
    TopologyByExample.HasIsolatedPoint X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T224 _ _ h1 inferInstance hn)
-- complete-linearly-orderable-sigma-locally-finite-network-implies-has-countable-dispersion-set: A space that is completely linearly orderable and has a σ-locally finite network has a countable dispersion set
public theorem cert6401a66ba5c64c4a (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, letI := o; OrderTopology X) [_inst1 : TopologyByExample.SigmaLocallyFiniteNetwork X] :
    TopologyByExample.HasCountableDispersionSet X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T124 _ _ h1 hn inferInstance)
-- complete-linearly-orderable-ultraparacompact-implies-compact-open-basis: A space that is completely linearly orderable and ultraparacompact has a basis of compact open sets
public theorem certf1a5169827f78f24 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, letI := o; OrderTopology X) [_inst1 : TopologyByExample.UltraparacompactSpace X] :
    PrespectralSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T634 _ _ hn h1 inferInstance)
-- completely-metrizable-density-at-most-c-implies-not-cardinality-2-to-c: A space that is completely metrizable and has density at most continuum does not have cardinality equal to $2^{\mathfrak c}$
public theorem cert5108e8b0a3e80dd1 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.IsCompletelyMetrizableSpace X] (h2 : TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T051 _ _ hn inferInstance h2)
-- completely-metrizable-subspace-g-delta: A completely metrizable subspace of a metrizable space is a $G_\delta$ set
noncomputable example := @TopologyByExample.isGδ_range_of_isEmbedding
assert_standard_axioms TopologyByExample.isGδ_range_of_isEmbedding
-- completely-normal-finitely-many-open-sets-implies-ultranormal: A space that is completely normal and has finitely many open sets is ultranormal
public theorem certafd4173e4d827540 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompletelyNormalSpace X] (h2 : Finite (TopologicalSpace.Opens X)) :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T098 _ _ inferInstance h2 hn)
-- completely-regular-implies-regular: Completely regular spaces are regular
public theorem certc149ff30aa521389 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompletelyRegularSpace X] :
    RegularSpace X :=
    inferInstance
-- completely-regular-k-omega-1-space-implies-countably-metacompact: A space that is completely regular and a $k_{\omega,1}$-space is countably metacompact
public theorem certe06f0ade13643ea1 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompletelyRegularSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    TopologyByExample.CountablyMetacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T116 _ _ inferInstance hn h2)
-- completely-regular-t0-lindelof-implies-realcompact: Tychonoff Lindelöf spaces are realcompact
public theorem cert15a88f6b12a5b02a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompletelyRegularSpace X] [_inst2 : T0Space X] [_inst3 : LindelofSpace X] :
    TopologyByExample.RealcompactSpace X :=
    TopologyByExample.realcompactSpace_of_lindelofSpace
-- composants-dense: Composants of continua are dense
noncomputable example := @TopologyByExample.dense_composant
assert_standard_axioms TopologyByExample.dense_composant
-- conditions-imply-polish: A space that is separable and completely metrizable is Polish
public theorem cert3e9ae65dc8505640 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.SeparableSpace X] [_inst2 : TopologicalSpace.IsCompletelyMetrizableSpace X] :
    TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.PropertyCombinations.Polish.intro
-- conditions-imply-stone-space: A space that is compact, Hausdorff, and totally disconnected is a Stone space
public theorem cert5110f9e1d7c55d6c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactSpace X] [_inst2 : T2Space X] [_inst3 : TotallyDisconnectedSpace X] :
    CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X :=
    TopologyByExample.PropertyCombinations.StoneSpace.intro
-- conditions-imply-tychonoff: A space that is completely regular and Hausdorff is Tychonoff
public theorem cert32d4808955a4d2b6 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompletelyRegularSpace X] [_inst2 : T2Space X] :
    CompletelyRegularSpace X ∧ T2Space X :=
    TopologyByExample.PropertyCombinations.Tychonoff.intro
-- connected-complete-linearly-orderable-implies-fixed-point-property: Connected completely linearly orderable spaces have the fixed-point property
public theorem cert0eec453abe50c3f8 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PreconnectedSpace X] (h2 : ∃ o : CompleteLinearOrder X, letI := o; OrderTopology X) :
    TopologyByExample.FixedPointProperty X :=
    TopologyByExample.fixedPointProperty_of_connected_completeLinearlyOrderable h2
-- connected-countable-implies-strongly-connected: Countable connected spaces are strongly connected
public theorem cert7713b93f82f950dc (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PreconnectedSpace X] [_inst2 : Countable X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_preconnectedSpace_of_countable
-- connected-discrete-isolated-implies-group: Connected discrete spaces with an isolated point admit a topological group structure
public theorem cert7cd79ddfe1a4d29f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PreconnectedSpace X] [_inst2 : DiscreteTopology X] [_inst3 : TopologyByExample.HasIsolatedPoint X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.PolishSpaces.connected_discrete_isolated_group
-- connected-embeddable-in-real-line-implies-locally-connected: Connected subspaces of the real line are locally connected
public theorem cert2a5a42deb88f33ee (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PreconnectedSpace X] [_inst2 : TopologyByExample.EmbeddableInRealLine X] :
    LocallyConnectedSpace X :=
    TopologyByExample.PolishSpaces.connected_embeddableInRealLine_locallyConnected
-- connected-implies-open-components: Connected spaces have open components
public theorem certd887cc69dacdcfcc (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PreconnectedSpace X] :
    TopologyByExample.LocalHomotopy.OpenComponents (X) :=
    TopologyByExample.LocalHomotopy.components_of_connected
-- connected-locally-path-connected-implies-path-connected: Connected, locally path connected spaces are path connected
public theorem certd7ed1201f304d091 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PreconnectedSpace X] [_inst2 : LocallyPathConnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    TopologyByExample.pathPreconnectedSpace_of_locallyPathConnectedSpace
-- connected-nonempty-embeddable-in-real-line-implies-contractible: Nonempty connected subspaces of the real line are contractible
public theorem certa8b2ec7231bac395 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PreconnectedSpace X] [_inst2 : TopologyByExample.EmbeddableInRealLine X] [_inst3 : Nonempty X] :
    ContractibleSpace X :=
    TopologyByExample.PolishSpaces.connected_nonempty_embeddableInRealLine_contractible
-- connected-omega-rothberger-implies-pseudocompact: A space that is connected and ω-Rothberger is pseudocompact
public theorem cert18d25ff82c2930d1 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PreconnectedSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.PseudocompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T550 _ _ inferInstance h2 hn)
-- connected-totally-disconnected-implies-discrete: Connected, totally disconnected spaces are discrete
public theorem certa258449e2d83ae0c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PreconnectedSpace X] [_inst2 : TotallyDisconnectedSpace X] :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_preconnectedSpace
-- contains-beta-nat-implies-not-p-space: No P-space contains a copy of βℕ
public theorem certbe30a50e93581544 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.PSpace X) :=
    TopologyByExample.containsBetaNat_not_pSpace
-- contains-beta-nat-implies-not-radial: No radial space contains a copy of βℕ
public theorem certfe829fa1ed68c9a6 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.RadialSpace X) :=
    TopologyByExample.containsBetaNat_not_radialSpace
-- contains-beta-nat-implies-not-submetrizable: Spaces containing $\beta\mathbb{N}$ are not submetrizable
public theorem certc981e52119b0b012 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.SubmetrizableSpace X) :=
    TopologyByExample.SizeTwoGapResolutions.not_submetrizableSpace_of_containsBetaNat
-- contains-beta-nat-t2-implies-not-sequentially-compact: Hausdorff spaces containing a copy of $\beta\mathbb{N}$ are not sequentially compact
public theorem cert7d09b99ed4b27a64 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.ContainsBetaNat X] [_inst2 : T2Space X] :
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
public theorem certbc7bde8be4feb343 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.ContinuumSpace.toT2 h1
-- contractible-implies-acyclic: Contractible spaces are acyclic
public theorem cert576e872afeaaa1ee (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : ContractibleSpace X] :
    TopologyByExample.AcyclicSpace X :=
    TopologyByExample.CWComplexes.contractible_acyclic
-- core-compact-hereditarily-paracompact-implies-locally-compact: Core-compact hereditarily paracompact spaces are locally compact
public theorem certe0839a9ae27f5110 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CoreCompactSpace X] [_inst2 : TopologyByExample.HereditarilyParacompactSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.SatQ.locallyCompact_of_hereditarilyParacompact
-- core-compact-paracompact-implies-locally-relatively-compact: Core-compact paracompact spaces are locally relatively compact
public theorem certd87a4ed2a38e8d5d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CoreCompactSpace X] [_inst2 : ParacompactSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    TopologyByExample.SatQ.locallyRelativelyCompact_of_paracompact
-- core-compact-shrinking-implies-locally-relatively-compact: Core-compact shrinking spaces are locally relatively compact
public theorem cert72f2a858c82e55dc (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CoreCompactSpace X] [_inst2 : TopologyByExample.ShrinkingSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    TopologyByExample.SatQ.locallyRelativelyCompact_of_shrinking
-- corson-compact-implies-embeds-in-w-group: Corson compact spaces embed in topological $W$-groups
public theorem cert0f3023f975a19604 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CorsonCompactSpace X] :
    TopologyByExample.EmbedsInWGroup X :=
    TopologyByExample.PointGames.corson_group
-- corson-compact-weight-at-most-c-implies-cardinality-at-most-c: Corson compacta of weight at most continuum have cardinality at most continuum
public theorem cert422ac1121637c747 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CorsonCompactSpace X] [_inst2 : TopologyByExample.WeightAtMostContinuum X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.corsonCompact_weightAtMostContinuum_cardAtMostContinuum
-- cosmic-implies-regular-hausdorff: Cosmic spaces are regular Hausdorff
public theorem cert10d1f3610a569f66 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) :
    RegularSpace X ∧ T2Space X :=
    TopologyByExample.Networks.Cosmic.regularHausdorff h1
-- cosmic-k3-space-implies-sequential: A space that is cosmic and a $k_3$-space is sequential
public theorem certcade82105f71fffe (X : Type u) [_inst0 : TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) [_inst1 : TopologyByExample.CompactTests.KThree X] :
    SequentialSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T075 _ _ h1 inferInstance hn)
-- cosmic-limit-point-compact-implies-embeds-in-w-group: A space that is cosmic and limit point compact embeds in a topological $W$-group
public theorem cert1a20d1c28f665b3e (X : Type u) [_inst0 : TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) (h2 : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :
    TopologyByExample.EmbedsInWGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T170 _ _ h1 hn h2)
-- countable-baire-t1-abelian-homeo-implies-finite: Countable Baire T₁ spaces with an abelian homeomorphism group are finite
public theorem cert19b79b33bb15260d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Countable X] [_inst2 : BaireSpace X] [_inst3 : T1Space X] [_inst4 : TopologyByExample.AbelianHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.countable_baire_t1_abelian_finite
-- countable-baire-t1-finite-homeo-implies-finite: Countable Baire T₁ spaces with a finite homeomorphism group are finite
public theorem cert8d736f41a6f3e247 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Countable X] [_inst2 : BaireSpace X] [_inst3 : T1Space X] [_inst4 : TopologyByExample.FiniteHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.countable_baire_t1_finiteHomeo_finite
-- countable-chain-condition-discrete-implies-countable: Discrete spaces satisfying the countable chain condition are countable
public theorem cert90c6a0daf26721cd (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [_inst1 : DiscreteTopology X] :
    Countable X :=
    TopologyByExample.countable_of_ccc_of_discreteTopology h1
-- countable-chain-condition-submetrizable-implies-cardinality-at-most-c: Submetrizable spaces with the countable chain condition have cardinality at most the continuum
public theorem cert838e28d1289a1584 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [_inst1 : TopologyByExample.SubmetrizableSpace X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.cardinal_le_continuum_of_ccc_submetrizable h1
-- countable-closed-refinement-discrete-remainder: A countable closed refinement with a closed discrete remainder
noncomputable example := @TopologyByExample.pointFinite_refinement_of_countable_closed_refinement_discrete_remainder
assert_standard_axioms TopologyByExample.pointFinite_refinement_of_countable_closed_refinement_discrete_remainder
-- countable-completely-regular-implies-zero-dimensional: Countable completely regular spaces are zero-dimensional
public theorem certffa5ec3b49e36490 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Countable X] [_inst2 : CompletelyRegularSpace X] :
    ZeroDimensionalSpace X :=
    inferInstance
-- countable-dense-intervals-path-connected: A conditionally complete linearly ordered space whose closed intervals have countable order-dense subsets is path connected
noncomputable example := @TopologyByExample.pathPreconnectedSpace_of_countable_dense
assert_standard_axioms TopologyByExample.pathPreconnectedSpace_of_countable_dense
-- countable-endomorphisms-k-omega-3-space-implies-hereditarily-collectionwise-normal: A space that has countably many continuous self-maps and is a $k_{\omega,3}$-space is hereditarily collectionwise normal
public theorem cert9e6ba4a9e99f5382 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountableEndomorphisms X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.HereditarilyCollectionwiseNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T251 _ _ inferInstance hn h2)
-- countable-endomorphisms-locally-euclidean-implies-finite: A space that has countably many continuous self-maps and is locally Euclidean is finite
public theorem cert96063f78ebefa781 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountableEndomorphisms X] (h2 : TopologyByExample.LocalModels.Variable false X) :
    Finite X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T392 _ _ inferInstance hn h2)
-- countable-endomorphisms-topological-manifold-implies-compact: A space that has countably many continuous self-maps and is a topological manifold is compact
public theorem cert04fec2c87437ddc0 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountableEndomorphisms X] (h2 : TopologyByExample.LocalModels.Manifold false X) :
    CompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T714 _ _ hn inferInstance h2)
-- countable-first-countable-implies-second-countable: Countable first countable spaces are second countable
public theorem cert5180d059d9dabc87 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Countable X] [_inst2 : FirstCountableTopology X] :
    SecondCountableTopology X :=
    inferInstance
-- countable-first-countable-scott-implies-locally-compact: Countable first-countable Scott spaces are locally compact
public theorem cert649112cdc3e62bae (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Countable X] [_inst2 : FirstCountableTopology X] [_inst3 : TopologyByExample.ScottTopologySpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.CountableScott.locallyCompactSpace_of_firstCountable
-- countable-first-countable-t1-implies-developable: Countable first-countable $T_1$ spaces are developable
public theorem cert02e65134485d000f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Countable X] [_inst2 : FirstCountableTopology X] [_inst3 : T1Space X] :
    TopologyByExample.Develop.Developable X :=
    TopologyByExample.Develop.countable
-- countable-homeo-alexandrov-r0-implies-finite: Alexandrov R₀ spaces with countable homeomorphism group are finite
public theorem cert1b4cd48a9f7d5cca (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountableHomeomorphismGroup X] [_inst2 : AlexandrovDiscrete X] [_inst3 : R0Space X] :
    Finite X :=
    TopologyByExample.HomeoGroups.finite_of_countableHomeo_alexandrov_r0
-- countable-implies-cardinality-less-than-c: Every countable space has cardinality less than the continuum
public theorem cert86b6dd5b82612490 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Countable X] :
    Cardinal.mk X < Cardinal.continuum :=
    TopologyByExample.countable_cardinalityLessThanContinuum
-- countable-implies-countable-dimensional: Countable spaces are countable-dimensional
public theorem certaa246db12cd7ffab (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Countable X] :
    TopologyByExample.CountableDimensionalSpace X :=
    TopologyByExample.countableDimensionalSpace_of_countable
-- countable-implies-hereditarily-lindelof: Countable spaces are hereditarily Lindelöf
public theorem certa13927f010fe3ecc (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Countable X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_countable
-- countable-implies-hereditarily-separable: Countable spaces are hereditarily separable
public theorem certede73656a7a56d45 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Countable X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.CompactHausdorff.countable_hereditarilySeparable
-- countable-implies-omega-rothberger: A space that is countable is ω-Rothberger
public theorem certdef95b95126fd7d5 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Countable X] :
    TopologyByExample.CoverGames.Wins .omega .one .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k3_1 _ _ inferInstance hn)
-- countable-implies-weight-at-most-c: Countable spaces have weight at most $\mathfrak{c}$
public theorem cert2d5a0b93fda06b01 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Countable X] :
    TopologyByExample.WeightAtMostContinuum X :=
    TopologyByExample.countable_weightAtMostContinuum
-- countable-k-network-implies-countable-network: A countable $k$-network is a countable network
public theorem certf22f9b572bc6269e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountableKNetwork X] :
    TopologyByExample.CountableNetwork X :=
    TopologyByExample.CountableKNetwork.network
-- countable-locally-compact-t2-implies-zero-dimensional: Countable locally compact Hausdorff spaces are zero-dimensional
public theorem cert14e28694e6ace4f8 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Countable X] [_inst2 : LocallyCompactSpace X] [_inst3 : T2Space X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensionalSpace_of_countable_of_locallyCompact_of_t2
-- countable-network-t0-implies-cardinality-at-most-c: A space that has a countable network and is T₀ has cardinality at most $\mathfrak{c}$
public theorem cert9de8d9e8b6715279 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountableNetwork X] [_inst2 : T0Space X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.c10_1 _ _ inferInstance inferInstance hn)
-- countable-network-totally-disconnected-implies-cardinality-at-most-c: A space that has a countable network and is totally disconnected has cardinality at most $\mathfrak{c}$
public theorem cert2ca82610c25524e7 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountableNetwork X] [_inst2 : TotallyDisconnectedSpace X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T700 _ _ hn inferInstance inferInstance)
-- countable-p-space-implies-alexandrov: Countable P-spaces are Alexandrov-discrete
public theorem certecdaff0d4edcf66c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Countable X] [_inst2 : TopologyByExample.PSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.PSpace.alexandrovDiscrete_of_countable
-- countable-power-abelian-fundamental-group: A countable power has abelian fundamental group iff the factor does
public theorem certa49844c4fd89e5c1 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.AbelianFundamentalGroupSpace (ℕ → X)) ↔ (TopologyByExample.AbelianFundamentalGroupSpace X) :=
    TopologyByExample.CWComplexes.piNat_abelianFundamentalGroup_iff
-- countable-power-admits-compatible-group: Countable powers preserve compatible topological group structures
public theorem cert5cfaa6f22bb0979f (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.AdmitsTopologicalGroupStructure X) → (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → X))) :=
    TopologyByExample.admitsTopologicalGroupStructure_power (ι := ℕ)
-- countable-power-arc-connected-locally-arc-connected: Countable powers of arc-connected locally arc-connected spaces are locally arc connected
public theorem cert571db3a5eaaab053 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.ArcConnectedSpace X) → (TopologyByExample.LocallyArcConnectedSpace X) → (TopologyByExample.LocallyArcConnectedSpace (ℕ → X))) :=
    fun h₁ h₂ ↦ @TopologyByExample.locallyArcConnectedSpace_pi ℕ (fun _ ↦ X) (fun _ ↦ inferInstance) (fun _ ↦ h₁) (fun _ ↦ h₂)
-- countable-power-arc-connected: Countable powers of arc connected spaces are arc connected
public theorem cert5bdbe1ef001c7670 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.ArcConnectedSpace X] :
    TopologyByExample.ArcConnectedSpace (ℕ → X) :=
    inferInstance
-- countable-power-aspherical: A countable power is aspherical iff the factor is
public theorem cert0a0e558c5d46e2a5 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.AsphericalSpace (ℕ → X)) ↔ (TopologyByExample.AsphericalSpace X) :=
    TopologyByExample.CWComplexes.piNat_aspherical_iff
-- countable-power-baire-reflection: The Baire property reflected by countable powers
public theorem cert5a49856305208acc (X : Type u) [_inst0 : TopologicalSpace X] :
    ((BaireSpace (ℕ → X)) → (BaireSpace X)) :=
    fun _ ↦ TopologyByExample.Factors.Power.baire
-- countable-power-cardinality-at-most-2-to-c: A countable power has cardinality at most $2^{\mathfrak{c}}$ iff the original space does
public theorem cert06bff45e99916af1 (X : Type u) [_inst0 : TopologicalSpace X] :
    (Cardinal.mk (ℕ → X) ≤ 2 ^ Cardinal.continuum) ↔ (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.CoreCardinalityTransfers.cardinalityAtMostTwoToContinuum_power_iff
-- countable-power-cardinality-at-most-c-reflection: Bounds on cardinality for countable powers at $\mathfrak{c}$
public theorem cert61721012df6f594b (X : Type u) [_inst0 : TopologicalSpace X] :
    ((Cardinal.mk (ℕ → X) ≤ Cardinal.continuum) → (Cardinal.mk X ≤ Cardinal.continuum)) :=
    TopologyByExample.Factors.Power.cardC
-- countable-power-cardinality-at-most-c: Countable powers preserve cardinality at most continuum
public theorem cert9d795dead8e5628c (X : Type u) [_inst0 : TopologicalSpace X] (h1 : Cardinal.mk X ≤ Cardinal.continuum) :
    Cardinal.mk (ℕ → X) ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.countablePower_cardinalityAtMostContinuum h1
-- countable-power-completely-metrizable: A countable power is completely metrizable iff the space is
public theorem cert892af32f679c8be7 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → X)) ↔ (TopologicalSpace.IsCompletelyMetrizableSpace X) :=
    TopologyByExample.isCompletelyMetrizableSpace_pi_nat_iff
-- countable-power-completely-normal: If a countable power is completely normal, so is the space
public theorem cert15f54576b4045bf8 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((CompletelyNormalSpace (ℕ → X)) → (CompletelyNormalSpace X)) :=
    fun _ ↦ TopologyByExample.completelyNormalSpace_of_completelyNormalSpace_pi_nat
-- countable-power-contains-beta-nat: Countable powers preserve containing a copy of βℕ
public theorem cert4e825c0447e6f511 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.ContainsBetaNat X] :
    TopologyByExample.ContainsBetaNat (ℕ → X) :=
    TopologyByExample.CompactHausdorff.countablePower_containsBetaNat
-- countable-power-contractible-reflection: Contractibility reflected by countable powers
public theorem cert796e147087349497 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((ContractibleSpace (ℕ → X)) → (ContractibleSpace X)) :=
    fun _ ↦ TopologyByExample.Factors.Power.contractible
-- countable-power-corson-compact: Countable powers preserve Corson compactness
public theorem certfdc08b0ac3b422bb (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CorsonCompactSpace X] :
    TopologyByExample.CorsonCompactSpace (ℕ → X) :=
    TopologyByExample.CompactHausdorff.countablePower_corsonCompact
-- countable-power-countable-tightness: If a countable power has countable tightness, so does the space
public theorem cert2c12285a5654d44b (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.CountablyTightSpace (ℕ → X)) → (TopologyByExample.CountablyTightSpace X)) :=
    fun h ↦ @TopologyByExample.CorePowerTransfers.countablyTightSpace_of_pi_nat X _ h
-- countable-power-d-space: A countable power is a $d$-space iff its factor is
public theorem cert19f52d2ac3320fda (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.DSpace (ℕ → X)) ↔ (TopologyByExample.DSpace X) :=
    TopologyByExample.dSpace_countablePower_iff
-- countable-power-diagonal-embedding: A space embeds in its countable power as the constant sequences
noncomputable example := @TopologyByExample.isEmbedding_const_pi_nat
assert_standard_axioms TopologyByExample.isEmbedding_const_pi_nat
-- countable-power-eberlein-compact: Countable powers preserve Eberlein compactness
public theorem certda4e12a965003ce3 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EberleinCompactSpace X] :
    TopologyByExample.EberleinCompactSpace (ℕ → X) :=
    TopologyByExample.CompactHausdorff.countablePower_eberleinCompact
-- countable-power-fully-normal: If a countable power is fully normal, so is the space
public theorem certe18b7b1ad4d8df47 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.FullyT4Space (ℕ → X) ∧ T1Space (ℕ → X)) → (TopologyByExample.FullyT4Space X ∧ T1Space X)) :=
    TopologyByExample.CorePowerTransfers.fullyNormal_of_pi_nat
-- countable-power-hfpp-reflects: The homeomorphism fixed-point property passes from a countable power to its factor
public theorem cert7ed12a4c5b2f69ee (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HomeomorphismFixedPointProperty (ℕ → X)) → (TopologyByExample.HomeomorphismFixedPointProperty X)) :=
    TopologyByExample.power_hfpp_reflects (ι := ℕ)
-- countable-power-homogeneous: Countable power of a homogeneous space is homogeneous
public theorem certd4f5fb624c6445f1 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace (ℕ → X) :=
    TopologyByExample.PolishSpaces.piNat_homogeneous
-- countable-power-kc-square: A countable power has KC square iff the space does
public theorem certaed3cf7b895625b6 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.KCSquare (ℕ → X)) ↔ (TopologyByExample.KCSquare X) :=
    TopologyByExample.CorePowerTransfers.kcSquare_pi_nat_iff
-- countable-power-limit-point-compact: If a countable power is limit-point compact, so is the space
public theorem cert7e0dcef3f5662df7 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((∀ s : Set (ℕ → X), s.Infinite → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s))) :=
    TopologyByExample.CorePowerTransfers.limitPointCompact_of_pi_nat
-- countable-power-locally-path-connected: A countable power is locally path connected iff the space is locally path connected and path connected
public theorem certb6ce5abd0e1cf916 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((LocallyPathConnectedSpace (ℕ → X)) → (LocallyPathConnectedSpace X)) ∧ ((LocallyPathConnectedSpace (ℕ → X)) → (TopologyByExample.PathPreconnectedSpace X)) ∧ ((LocallyPathConnectedSpace X) → (TopologyByExample.PathPreconnectedSpace X) → (LocallyPathConnectedSpace (ℕ → X))) :=
    ⟨fun h ↦ (TopologyByExample.locallyPathConnectedSpace_pi_nat_iff.1 h).1, fun h ↦ (TopologyByExample.locallyPathConnectedSpace_pi_nat_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.locallyPathConnectedSpace_pi_nat_iff.2 ⟨h₁, h₂⟩⟩
-- countable-power-metrizable: A countable power is metrizable iff the space is
public theorem cert61f4cddd1eb8ecb7 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologicalSpace.MetrizableSpace (ℕ → X)) ↔ (TopologicalSpace.MetrizableSpace X) :=
    TopologyByExample.metrizableSpace_pi_nat_iff
-- countable-power-nontrivial-clauses: Countable powers of nontrivial spaces are crowded and not rigid
public theorem cert57421b8fe7789245 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Nontrivial X] :
    ((TopologyByExample.HasIsolatedPoint (ℕ → X)) → False) ∧ ((TopologyByExample.RigidSpace (ℕ → X)) → False) :=
    ⟨TopologyByExample.PolishSpaces.piNat_not_hasIsolatedPoint, TopologyByExample.PolishSpaces.piNat_not_rigid⟩
-- countable-power-normal: If a countable power is normal, so is the space
public theorem cert1ec9be4b58077258 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((NormalSpace (ℕ → X)) → (NormalSpace X)) :=
    fun _ ↦ TopologyByExample.normalSpace_of_normalSpace_pi_nat
-- countable-power-nyikos-example: The countable power of a separable, first countable, countably compact, noncompact Hausdorff space is again one, and is not weakly locally compact
noncomputable example := @TopologyByExample.nyikos_pi_nat
assert_standard_axioms TopologyByExample.nyikos_pi_nat
-- countable-power-omega-bounded-reflection: ω-boundedness reflected by countable powers
public theorem cert30eeb9c83955a8cb (X : Type u) [_inst0 : TopologicalSpace X] :
    ((∀ s : Set (ℕ → X), s.Countable → IsCompact (closure s)) → (∀ s : Set X, s.Countable → IsCompact (closure s))) :=
    TopologyByExample.Factors.Power.omegaBounded
-- countable-power-path-fg-simply-connected: Finite generation in the countable power of a path-connected space forces simple connectedness
public theorem certba88a257ff58549b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Nonempty X] :
    ((TopologyByExample.PathPreconnectedSpace X) → (TopologyByExample.FinitelyGeneratedFundamentalGroupSpace (ℕ → X)) → (SimplyConnectedSpace X)) :=
    TopologyByExample.CWComplexes.piNat_fg_simplyConnected
-- countable-power-perfectly-normal: If a countable power is perfectly normal, so is the space
public theorem cert90f186d33355b4bd (X : Type u) [_inst0 : TopologicalSpace X] :
    ((PerfectlyNormalSpace (ℕ → X)) → (PerfectlyNormalSpace X)) :=
    fun _ ↦ TopologyByExample.perfectlyNormalSpace_of_perfectlyNormalSpace_pi_nat
-- countable-power-punctiform-reflection: Punctiform spaces reflected by countable powers
public theorem cert8ff1afd2e1e4c80e (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.PunctiformSpace (ℕ → X)) → (TopologyByExample.PunctiformSpace X)) :=
    fun _ ↦ TopologyByExample.Factors.Power.punctiform
-- countable-power-rationally-acyclic-reflects: Countable powers reflect rational acyclicity
public theorem certcb541d0bb3e709f7 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.RationallyAcyclicSpace (ℕ → X)) → (TopologyByExample.RationallyAcyclicSpace X)) :=
    TopologyByExample.CWComplexes.piNat_rationallyAcyclic_reflect
-- countable-power-realcompact: Countable powers of realcompact spaces are realcompact
public theorem certa0dfc9e2f09068b6 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.RealcompactSpace X] :
    TopologyByExample.RealcompactSpace (ℕ → X) :=
    inferInstance
-- countable-power-regular: A countable power is regular iff the space is
public theorem certbc0336da5a094c43 (X : Type u) [_inst0 : TopologicalSpace X] :
    (RegularSpace (ℕ → X)) ↔ (RegularSpace X) :=
    TopologyByExample.regularSpace_pi_nat_iff
-- countable-power-semiregular-reflection: Semiregularity reflected by countable powers
public theorem certf7de7458fad06adc (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.SemiregularSpace (ℕ → X)) → (TopologyByExample.SemiregularSpace X)) :=
    fun _ ↦ TopologyByExample.Factors.Power.semiregular
-- countable-power-semiregular: A countable power is semiregular iff the space is
public theorem certd512185766e701af (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.SemiregularSpace (ℕ → X)) ↔ (TopologyByExample.SemiregularSpace X) :=
    TopologyByExample.CorePowerTransfers.semiregularSpace_pi_nat_iff
-- countable-power-sequentially-compact: A countable power is sequentially compact iff the space is
public theorem cert3486d88ee114ae1e (X : Type u) [_inst0 : TopologicalSpace X] :
    (SeqCompactSpace (ℕ → X)) ↔ (SeqCompactSpace X) :=
    TopologyByExample.seqCompactSpace_pi_nat_iff
-- countable-power-sigma-locally-finite-base: A countable power has a σ-locally finite base iff the space does
public theorem cert8691d15756555e81 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.SigmaLocallyFiniteBase (ℕ → X)) ↔ (TopologyByExample.SigmaLocallyFiniteBase X) :=
    TopologyByExample.CorePowerTransfers.sigmaLocallyFiniteBase_pi_nat_iff
-- countable-power-ultraconnected: A countable power is ultraconnected iff the space is
public theorem certd4005e958190e3b6 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.UltraconnectedSpace (ℕ → X)) ↔ (TopologyByExample.UltraconnectedSpace X) :=
    TopologyByExample.ultraconnectedSpace_pi_nat_iff
-- countable-power-weakly-locally-compact: A countable power is weakly locally compact iff the space is compact
public theorem certdec1367edfc9a1e3 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((WeaklyLocallyCompactSpace (ℕ → X)) → (CompactSpace X)) ∧ ((CompactSpace X) → (WeaklyLocallyCompactSpace (ℕ → X))) :=
    ⟨TopologyByExample.weaklyLocallyCompactSpace_pi_nat_iff.1, TopologyByExample.weaklyLocallyCompactSpace_pi_nat_iff.2⟩
-- countable-product-sequentially-compact: Countable products of sequentially compact spaces are sequentially compact
noncomputable example := @TopologyByExample.seqCompactSpace_pi
assert_standard_axioms TopologyByExample.seqCompactSpace_pi
-- countable-sets-closed-implies-sequentially-discrete: A space that has all countable subsets closed is sequentially discrete
public theorem certd1b8aca880c4c981 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountableSetsClosed X] :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.r6_1 _ _ inferInstance hn)
-- countable-sets-closed-locally-path-connected-implies-lc-one: A space that has all countable subsets closed and is locally path connected is $LC^1$
public theorem cert034e9c2149275d6e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountableSetsClosed X] [_inst2 : LocallyPathConnectedSpace X] :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T424 _ _ inferInstance hn inferInstance)
-- countable-sets-closed-locally-path-connected-implies-locally-contractible: A space that has all countable subsets closed and is locally path connected is locally contractible
public theorem certb437743fc265e4d5 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountableSetsClosed X] [_inst2 : LocallyPathConnectedSpace X] :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T689 _ _ inferInstance hn inferInstance)
-- countable-sets-closed-not-discrete-implies-not-euler-characteristic-zero: A space that has all countable subsets closed and is not discrete does not have vanishing Euler characteristic
public theorem certb1bc35d647f90098 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountableSetsClosed X] (h2 : ¬(DiscreteTopology X)) :
    ¬(TopologyByExample.EulerCharacteristicZeroSpace X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T220 _ _ inferInstance h2 hn)
-- countable-sets-closed-rationally-acyclic-implies-strongly-connected: A space that has all countable subsets closed and is rationally acyclic is strongly connected
public theorem cert35dc1bd0636c4409 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountableSetsClosed X] [_inst2 : TopologyByExample.RationallyAcyclicSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T315 _ _ inferInstance inferInstance hn)
-- countable-sets-closed-sequentially-compact-implies-finite-homeomorphism-group: A space that has all countable subsets closed and is sequentially compact has a finite homeomorphism group
public theorem cert0fb625a19d670390 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountableSetsClosed X] [_inst2 : SeqCompactSpace X] :
    TopologyByExample.FiniteHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T562 _ _ inferInstance hn inferInstance)
-- countable-sets-closed-unique-path-class-implies-not-closed-discrete-continuum: A space that has all countable subsets closed and has a unique path class for each pair of points has no closed discrete subset of cardinality $\mathfrak{c}$
public theorem certc0dadb045a6b8fdc (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountableSetsClosed X] (h2 : IsEmpty X ∨ SimplyConnectedSpace X) :
    ¬(∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T519 _ _ hn inferInstance h2)
-- countable-sets-closed-weakly-contractible-implies-w-space: A space that has all countable subsets closed and is weakly contractible is a $W$-space
public theorem cert420714b1586a5849 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountableSetsClosed X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.WSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T836 _ _ inferInstance hn h2)
-- countable-sober-locally-compact-coherent-implies-second-countable: Countable sober locally compact coherent spaces are second countable
public theorem cert9568196372e05b3c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Countable X] [_inst2 : TopologyByExample.SoberSpace X] [_inst3 : LocallyCompactSpace X] [_inst4 : TopologyByExample.CoherentSpace X] :
    SecondCountableTopology X :=
    TopologyByExample.countable_sober_locallyCompact_coherent_secondCountable
-- countable-spread-implies-countable-extent: Countable spread implies countable extent
public theorem certeeca7d91804e12ad (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountableSpread X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.countableExtent_of_countableSpread
-- countable-spread-sigma-locally-finite-network-implies-hereditarily-separable: Spaces of countable spread with a $\sigma$-locally finite network are hereditarily separable
public theorem cert6c411013fa06604e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountableSpread X] [_inst2 : TopologyByExample.SigmaLocallyFiniteNetwork X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.SatG.countableSpread_sigmaLocallyFiniteNetwork_hereditarilySeparable
-- countable-t1-baire-coherent-compact-open-basis-implies-t2: Hausdorff separation in countable coherent Baire spaces with compact open bases
public theorem cert65ed2a735acb3d5c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Countable X] [_inst2 : T1Space X] [_inst3 : BaireSpace X] [_inst4 : TopologyByExample.CoherentSpace X] [_inst5 : PrespectralSpace X] :
    T2Space X :=
    TopologyByExample.CountableCoherentCore.t2Space_of_baire
-- countable-t1-paths-constant: In a countable T₁ space only equal points are joined by a path
noncomputable example := @Joined.eq_of_countable
assert_standard_axioms Joined.eq_of_countable
-- countable-tightness-p-space-implies-alexandrov: Countably tight P-spaces are Alexandrov
public theorem certd6142e54be32356d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountablyTightSpace X] [_inst2 : TopologyByExample.PSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.PSpace.alexandrovDiscrete_of_countablyTightSpace
-- countable-well-filtered-locally-compact-implies-compact-open-basis: Countable well-filtered locally compact spaces have a base of compact open sets
public theorem cert5766f2a5babf8399 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Countable X] [_inst2 : TopologyByExample.WellFilteredSpace X] [_inst3 : LocallyCompactSpace X] :
    PrespectralSpace X :=
    TopologyByExample.prespectralSpace_of_countable_of_wellFiltered_of_locallyCompact
-- countably-compact-fully-t4-implies-compact: Countably compact and fully T₄ implies compact
public theorem certc5e2c47127c723f2 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CountablyCompactSpace X] [_inst2 : TopologyByExample.FullyT4Space X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_countablyCompactSpace_of_fullyT4Space
-- countably-compact-implies-limit-point-compact: Countably compact spaces are limit point compact
public theorem cert0d0050ed32e5132f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CountablyCompactSpace X] :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.limitPointCompact_of_countablyCompactSpace
-- countably-compact-meta-lindelof-implies-compact: Countably compact meta-Lindelöf spaces are compact
public theorem certed36cb7c26735c0a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CountablyCompactSpace X] [_inst2 : TopologyByExample.MetaLindelofSpace X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_meta
-- countably-compact-omega-rothberger-implies-hemicompact: A space that is countably compact and ω-Rothberger is hemicompact
public theorem cert2e51dad50604ca09 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CountablyCompactSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.CompactTests.Hemicompact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T617 _ _ inferInstance hn h2)
-- countably-paracompact-closed-sequence-criterion: Ishikawa's closed-sequence criterion for countable paracompactness
noncomputable example := @TopologyByExample.countablyParacompactSpace_iff_exists_open_iInter_closure_eq_empty
assert_standard_axioms TopologyByExample.countablyParacompactSpace_iff_exists_open_iInter_closure_eq_empty
-- countably-paracompact-hyperconnected-implies-countably-compact: Countably paracompact hyperconnected spaces are countably compact
public theorem cert992aec918ce3ba4a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CountablyParacompactSpace X] [_inst2 : PreirreducibleSpace X] :
    CountablyCompactSpace X :=
    TopologyByExample.countablyCompactSpace_of_countablyParacompactSpace_of_preirreducibleSpace
-- cut-point-space-implies-has-cut-point: Cut-point spaces have a cut point
public theorem cert88d3a2c630de91a8 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CutPointSpace X] :
    TopologyByExample.HasCutPoint X :=
    TopologyByExample.CutPointSpace.hasCutPoint
-- cut-point-space-totally-path-disconnected-implies-not-semilocally-contractible: A space that is a cut-point space and totally path disconnected is not semilocally contractible
public theorem cert832ce3c2a52eaf34 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CutPointSpace X] [_inst2 : TopologyByExample.TotallyPathDisconnectedSpace X] :
    ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T383 _ _ inferInstance hn inferInstance)
-- cw-abelian-aspherical-not-contractible-implies-euler-zero: Vanishing Euler characteristic for noncontractible compact connected aspherical CW-complexes with abelian fundamental group
public theorem cert09dd9140e9b44ee4 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CWComplexSpace X] [_inst2 : CompactSpace X] [_inst3 : PreconnectedSpace X] [_inst4 : TopologyByExample.AsphericalSpace X] [_inst5 : TopologyByExample.AbelianFundamentalGroupSpace X] (h6 : ¬(ContractibleSpace X)) :
    TopologyByExample.EulerCharacteristicZeroSpace X :=
    TopologyByExample.CWComplexes.cw_abelian_aspherical_eulerZero h6
-- cw-compact-connected-dim1-abelian-not-contractible-implies-euler-zero: Euler characteristic of a noncontractible finite connected graph with abelian fundamental group
public theorem certe2ee56bbdc605cc0 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CWComplexSpace X] [_inst2 : CompactSpace X] [_inst3 : PreconnectedSpace X] [_inst4 : TopologyByExample.DimAtMostOneSpace X] [_inst5 : TopologyByExample.AbelianFundamentalGroupSpace X] (h6 : ¬(ContractibleSpace X)) :
    TopologyByExample.EulerCharacteristicZeroSpace X :=
    TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_abelian_eulerZero h6
-- cw-compact-connected-dim1-euler-zero-implies-abelian-pi1: Compact connected one-dimensional CW-complexes with vanishing Euler characteristic have abelian fundamental group
public theorem cert53075b62fdf4c5ac (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CWComplexSpace X] [_inst2 : PreconnectedSpace X] [_inst3 : CompactSpace X] [_inst4 : TopologyByExample.DimAtMostOneSpace X] [_inst5 : TopologyByExample.EulerCharacteristicZeroSpace X] :
    TopologyByExample.AbelianFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_eulerZero_abelianPi1
-- cw-compact-connected-dim1-implies-torsion-free-pi1: Compact connected one-dimensional CW-complexes have torsion-free fundamental group
public theorem certf31d56d333833b2b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CWComplexSpace X] [_inst2 : PreconnectedSpace X] [_inst3 : CompactSpace X] [_inst4 : TopologyByExample.DimAtMostOneSpace X] :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_torsionFreeFundamentalGroup
-- cw-compact-dim1-implies-finitely-many-orbits: Compact one-dimensional CW-complexes have finitely many orbits
public theorem certc4828284485372da (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CWComplexSpace X] [_inst2 : CompactSpace X] [_inst3 : TopologyByExample.DimAtMostOneSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    TopologyByExample.CWComplexes.cw_compact_dimAtMostOne_finitelyManyOrbits
-- cw-compact-implies-finitely-generated-pi1: Compact CW-complexes have finitely generated fundamental group
public theorem cert14e039a6781223db (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CWComplexSpace X] [_inst2 : CompactSpace X] :
    TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.cw_compact_finitelyGeneratedFundamentalGroup
-- cw-complex-compact-implies-metrizable: Compact CW-complexes are metrizable
public theorem certf4a683f07acff917 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CWComplexSpace X] [_inst2 : CompactSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.CWComplexes.cw_compact_metrizable
-- cw-complex-finite-dimensional-homogeneous-implies-locally-compact: Finite-dimensional homogeneous CW-complexes are locally compact
public theorem cert2daa61918c48fa13 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CWComplexSpace X] [_inst2 : TopologyByExample.FiniteDimensionalSpace X] [_inst3 : TopologyByExample.HomogeneousSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.CWComplexes.cw_finiteDimensional_homogeneous_locallyCompact
-- cw-complex-implies-paracompact: CW-complexes are paracompact
public theorem cert06abc6a29bf6f813 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CWComplexSpace X] :
    ParacompactSpace X :=
    TopologyByExample.CWComplexes.cw_paracompact
-- cw-complex-implies-submetrizable: CW complexes are submetrizable
public theorem certde48c2c977829fcb (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CWComplexSpace X] :
    TopologyByExample.SubmetrizableSpace X :=
    TopologyByExample.cw_submetrizable
-- cw-complex-ultraparacompact-implies-homogeneous: A space that is a CW-complex and ultraparacompact is homogeneous
public theorem certccec4523062440ce (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CWComplexSpace X] [_inst2 : TopologyByExample.UltraparacompactSpace X] :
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
public theorem cert76e223e348ded49b (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) [_inst1 : TopologyByExample.UltrametrizableSpace X] :
    TopologyByExample.WeightAtMostContinuum X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T236 _ _ h1 inferInstance hn)
-- diamond-implies-ch: Diamond implies the continuum hypothesis
noncomputable example := @TopologyByExample.OrdinalCombinatorics.Diamond.continuum_hypothesis
assert_standard_axioms TopologyByExample.OrdinalCombinatorics.Diamond.continuum_hypothesis
-- diamond-stat-corson-completely-normal-hereditarily-paracompact: Under $\diamondsuit_{\mathrm{stat}}$, completely normal Corson compacta are hereditarily paracompact
noncomputable example := @TopologyByExample.CompactHausdorff.diamondStat_corsonCompact_completelyNormal_hereditarilyParacompact
assert_standard_axioms TopologyByExample.CompactHausdorff.diamondStat_corsonCompact_completelyNormal_hereditarilyParacompact
-- dieudonne-complete-omega-bounded-implies-compact: A space that is Dieudonné complete and ω-bounded is compact
public theorem certd7f428d8485af251 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.DieudonneCompleteSpace X] (h2 : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    CompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T796 _ _ hn inferInstance h2)
-- dieudonne-complete-pseudocompact-implies-locally-relatively-compact: A space that is Dieudonné complete and pseudocompact is locally relatively compact
public theorem cert57bc95af6f228c26 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.DieudonneCompleteSpace X] [_inst2 : TopologyByExample.PseudocompactSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T792 _ _ inferInstance hn inferInstance)
-- dieudonne-complete-pseudocompact-implies-omega-bounded: A space that is Dieudonné complete and pseudocompact is ω-bounded
public theorem certa6d8cd376903e83f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.DieudonneCompleteSpace X] [_inst2 : TopologyByExample.PseudocompactSpace X] :
    ∀ s : Set X, s.Countable → IsCompact (closure s) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T793 _ _ inferInstance hn inferInstance)
-- discrete-compact-implies-finite: Compact discrete spaces are finite
public theorem certe8ea71dc3059e05a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : DiscreteTopology X] [_inst2 : CompactSpace X] :
    Finite X :=
    finite_of_compact_of_discrete
-- discrete-implies-compact-open-homeo-group: Discrete spaces have a compact-open topological homeomorphism group
public theorem certb1312ffdf24f52df (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : DiscreteTopology X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.HomeoGroups.discrete_compactOpenHomeoGroup
-- discrete-implies-countable-dense-homogeneous: Discrete spaces are countable dense homogeneous
public theorem cert0c21bc3f795e9de9 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : DiscreteTopology X] :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    TopologyByExample.PolishSpaces.countableDenseHomogeneous_of_discrete
-- discrete-implies-door: Every discrete space is a door space
public theorem cert49a59c8ca37a4e47 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : DiscreteTopology X] :
    TopologyByExample.DoorSpace X :=
    TopologyByExample.DoorSpace.of_discrete
-- discrete-implies-finite-cantor-bendixson-rank: Discrete spaces have finite Cantor-Bendixson rank
public theorem certf7401f6f68c5cb04 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : DiscreteTopology X] :
    TopologyByExample.FiniteCantorBendixsonRankSpace X :=
    TopologyByExample.finiteCantorBendixsonRankSpace_of_discreteTopology
-- discrete-implies-locally-finite: Discrete spaces are locally finite
public theorem cert1bd4e764670216f1 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : DiscreteTopology X] :
    TopologyByExample.LocallyFiniteSpace X :=
    TopologyByExample.LocallyFiniteSpace.of_discrete
-- discrete-implies-p-space: Discrete spaces are P-spaces
public theorem cert26b0232a41859c96 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : DiscreteTopology X] :
    TopologyByExample.PSpace X :=
    TopologyByExample.DiscreteTopology.pSpace
-- discrete-implies-sigma-locally-finite-base: Discrete spaces have a σ-locally finite base
public theorem cert11d91cbeae5f6483 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : DiscreteTopology X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
    inferInstance
-- discrete-implies-strongly-2-homogeneous: Discrete spaces are strongly 2-homogeneous
public theorem cert67cf6bb2cb5af62b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : DiscreteTopology X] :
    TopologyByExample.StronglyTwoHomogeneousSpace X :=
    TopologyByExample.HomeoGroups.discrete_stronglyTwoHomogeneous
-- discrete-indiscrete-implies-subsingleton: Spaces that are both discrete and indiscrete have at most one point
public theorem cert24dce2f55e779e7f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : DiscreteTopology X] [_inst2 : IndiscreteTopology X] :
    Subsingleton X :=
    subsingleton_iff_discrete_and_indiscrete.2 ⟨inferInstance, inferInstance⟩
-- discrete-naturals-power-baire: Every power of the discrete naturals is Baire
noncomputable example := @TopologyByExample.DiscreteNaturalsPower.baireSpace
assert_standard_axioms TopologyByExample.DiscreteNaturalsPower.baireSpace
-- discrete-nonempty-implies-admits-topological-group-structure: Every nonempty discrete space admits a topological group structure
public theorem cert038669f8475c694a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : DiscreteTopology X] [_inst2 : Nonempty X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.discrete_nonempty_admitsTopologicalGroupStructure
-- discrete-uniquely-homogeneous-implies-abelian-homeo: Uniquely homogeneous discrete spaces have an abelian homeomorphism group
public theorem cert4ba44af5cb3d084c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : DiscreteTopology X] [_inst2 : TopologyByExample.UniquelyHomogeneousSpace X] :
    TopologyByExample.AbelianHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.discrete_uniquelyHomogeneous_abelian
-- discrete-uniquely-homogeneous-implies-finite: Uniquely homogeneous discrete spaces are finite
public theorem cert9f314647f5b513a9 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : DiscreteTopology X] [_inst2 : TopologyByExample.UniquelyHomogeneousSpace X] :
    Finite X :=
    TopologyByExample.HomeoGroups.discrete_uniquelyHomogeneous_finite
-- disjoint-specialization-pairs-obstruct-biconnectedness: Disjoint pairs of comparable points obstruct biconnectedness
noncomputable example := @TopologyByExample.not_biconnected_of_specialization_pairs
assert_standard_axioms TopologyByExample.not_biconnected_of_specialization_pairs
-- disjoint-stone-cech-hulls: Disjoint closed sets have disjoint compactification hulls
noncomputable example := @TopologyByExample.disjoint_stoneCech_hulls
assert_standard_axioms TopologyByExample.disjoint_stoneCech_hulls
-- dispersion-point-locally-connected-implies-strongly-connected: Locally connected spaces with a dispersion point are strongly connected
public theorem cert4ef0ac29581a04c9 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasDispersionPoint X] [_inst2 : LocallyConnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_hasDispersionPoint_locallyConnected
-- dyadic-completely-normal-implies-metrizable: Completely normal dyadic compacta are metrizable
public theorem cert5644a5bb881d05af (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.DyadicSpace X] [_inst2 : CompletelyNormalSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.CompactHausdorff.dyadic_completelyNormal_metrizable
-- dyadic-implies-t2: Dyadic spaces are Hausdorff
public theorem certa12b41730726e894 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.DyadicSpace X] :
    T2Space X :=
    TopologyByExample.CompactHausdorff.dyadic_t2
-- dyadic-scattered-implies-countable: Scattered dyadic compacta are countable
public theorem cert5ce96539c934b2c6 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.DyadicSpace X] [_inst2 : TopologyByExample.ScatteredSpace X] :
    Countable X :=
    TopologyByExample.CompactHausdorff.dyadic_scattered_countable
-- dyadic-weight-at-most-c-implies-separable: Dyadic spaces of weight at most $\mathfrak{c}$ are separable
public theorem cert38ce6c60d97a150c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.DyadicSpace X] [_inst2 : TopologyByExample.WeightAtMostContinuum X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.dyadic_weightAtMostContinuum_separable
-- eberlein-compact-implies-corson-compact: Eberlein compact spaces are Corson compact
public theorem cert3d710c193efb70da (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EberleinCompactSpace X] :
    TopologyByExample.CorsonCompactSpace X :=
    TopologyByExample.CompactHausdorff.eberleinCompact_corsonCompact
-- eberlein-compact-omega-rothberger-implies-totally-path-disconnected: A space that is Eberlein compact and ω-Rothberger is totally path disconnected
public theorem certac80f4f5b2f5fc53 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EberleinCompactSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T471 _ _ inferInstance h2 hn)
-- embeddable-in-euclidean-space-locally-euclidean-implies-sigma-locally-compact: A space that is embeddable in Euclidean space and locally Euclidean is σ-locally compact
public theorem cert179943b646340593 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EuclideanEmbeddable X] (h2 : TopologyByExample.LocalModels.Variable false X) :
    SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T647 _ _ inferInstance h2 hn)
-- embeddable-in-euclidean-space-ultraparacompact-implies-totally-separated: A space that is embeddable in Euclidean space and ultraparacompact is totally separated
public theorem cert893433a428148696 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EuclideanEmbeddable X] [_inst2 : TopologyByExample.UltraparacompactSpace X] :
    TotallySeparatedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T338 _ _ inferInstance hn inferInstance)
-- embeddable-in-real-line-homogeneous-not-td-implies-linearly-orderable: Homogeneous non-totally-disconnected subspaces of the real line are linearly orderable
public theorem cert17e05012c8829e70 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EmbeddableInRealLine X] [_inst2 : TopologyByExample.HomogeneousSpace X] (h3 : ¬(TotallyDisconnectedSpace X)) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_homogeneous_not_totallyDisconnected_linearlyOrderable h3
-- embeddable-in-real-line-homogeneous-not-td-implies-locally-connected: Homogeneous non-totally-disconnected subspaces of the real line are locally connected
public theorem cert37f0d0d554b0e416 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EmbeddableInRealLine X] [_inst2 : TopologyByExample.HomogeneousSpace X] (h3 : ¬(TotallyDisconnectedSpace X)) :
    LocallyConnectedSpace X :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_homogeneous_not_totallyDisconnected_locallyConnected h3
-- embeddable-in-real-line-implies-embeddable-in-euclidean-space: Spaces embeddable in the real line embed in Euclidean space
public theorem cert57058251ee149d01 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EmbeddableInRealLine X] :
    TopologyByExample.EuclideanEmbeddable X :=
    TopologyByExample.EuclideanEmbeddable.of_real_line
-- embeddable-in-real-line-real-tvs-topology-implies-k-menger: A space that is embeddable in the real line and has a real TVS topology is k-Menger
public theorem cert07dcbb6eb5a05841 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EmbeddableInRealLine X] [_inst2 : TopologyByExample.RealVectorTopologySpace X] :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T378 _ _ inferInstance hn inferInstance)
-- embeddable-in-real-line-scattered-implies-strongly-zero-dimensional: A space that is embeddable in the real line and scattered is strongly zero-dimensional
public theorem cert0dab638230b90116 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EmbeddableInRealLine X] [_inst2 : TopologyByExample.ScatteredSpace X] :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T773 _ _ inferInstance inferInstance hn)
-- embedded-arc-connected-implies-t1: Spaces connected by embedded arcs are $T_1$
public theorem cert8044e3417e4d6cba (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EmbeddedArcs.Connected X] :
    T1Space X :=
    TopologyByExample.EmbeddedArcs.t1
-- embedded-arc-connected-ultraparacompact-implies-finite-homeomorphism-group: A space that is connected by embedded arcs and ultraparacompact has a finite homeomorphism group
public theorem certb9e4598211c3ed72 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EmbeddedArcs.Connected X] [_inst2 : TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.FiniteHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T241 _ _ inferInstance hn inferInstance)
-- embedded-arc-connected-ultraparacompact-implies-finitely-generated-homology: A space that is connected by embedded arcs and ultraparacompact has finitely generated total homology
public theorem certb0fb2185abd93e58 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EmbeddedArcs.Connected X] [_inst2 : TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.FinitelyGeneratedHomologySpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T272 _ _ inferInstance hn inferInstance)
-- embedded-arc-connected-ultraparacompact-implies-locally-connected: A space that is connected by embedded arcs and ultraparacompact is locally connected
public theorem cert4aa69efa798c9f1e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EmbeddedArcs.Connected X] [_inst2 : TopologyByExample.UltraparacompactSpace X] :
    LocallyConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T556 _ _ inferInstance hn inferInstance)
-- embedded-arc-connected-ultraparacompact-implies-not-closed-discrete-continuum: A space that is connected by embedded arcs and ultraparacompact has no closed discrete subset of cardinality $\mathfrak{c}$
public theorem certa55c59734c2a6b55 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EmbeddedArcs.Connected X] [_inst2 : TopologyByExample.UltraparacompactSpace X] :
    ¬(∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T186 _ _ hn inferInstance inferInstance)
-- embedded-arc-connected-ultraparacompact-implies-radial: A space that is connected by embedded arcs and ultraparacompact is radial
public theorem certc6e2e7b6d0daf8b7 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EmbeddedArcs.Connected X] [_inst2 : TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.RadialSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T543 _ _ inferInstance hn inferInstance)
-- embedded-arc-connected-ultraparacompact-implies-tychonoff-space: A space that is connected by embedded arcs and ultraparacompact is Tychonoff
public theorem certb0dad1e3683f843a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EmbeddedArcs.Connected X] [_inst2 : TopologyByExample.UltraparacompactSpace X] :
    CompletelyRegularSpace X ∧ T2Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T331 _ _ inferInstance hn inferInstance)
-- embedded-arc-connected-ultraparacompact-implies-ultraconnected: A space that is connected by embedded arcs and ultraparacompact is ultraconnected
public theorem certec37ff71944834d7 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EmbeddedArcs.Connected X] [_inst2 : TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.UltraconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T851 _ _ inferInstance hn inferInstance)
-- extremally-disconnected-connected-implies-hyperconnected: Connected extremally disconnected spaces are hyperconnected
public theorem certb2e7f492f1c920fa (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : ExtremallyDisconnected X] [_inst2 : PreconnectedSpace X] :
    PreirreducibleSpace X :=
    TopologyByExample.preirreducibleSpace_of_extremallyDisconnected_of_preconnectedSpace
-- extremally-disconnected-dense-subspace: Dense subspaces inherit extremal disconnectedness
noncomputable example := @TopologyByExample.extremallyDisconnected_of_isDenseInducing
assert_standard_axioms TopologyByExample.extremallyDisconnected_of_isDenseInducing
-- extremally-disconnected-normal-hausdorff-implies-ultranormal: A space that is extremally disconnected and normal Hausdorff is ultranormal
public theorem certc3eec94284fa890b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : ExtremallyDisconnected X] (h2 : NormalSpace X ∧ T2Space X) :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T164 _ _ inferInstance h2 hn)
-- extremally-disconnected-shrinking-implies-ultranormal: A space that is extremally disconnected and shrinking is ultranormal
public theorem cert12b68dc0c110b5d1 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : ExtremallyDisconnected X] [_inst2 : TopologyByExample.ShrinkingSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T261 _ _ inferInstance inferInstance hn)
-- extremally-disconnected-t2-implies-totally-separated: Extremally disconnected Hausdorff spaces are totally separated
public theorem certa8713951551bedd3 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : ExtremallyDisconnected X] [_inst2 : T2Space X] :
    TotallySeparatedSpace X :=
    TopologyByExample.ExtremallyDisconnected.totallySeparatedSpace
-- extremally-disconnected-weakly-infinite-dimensional-implies-ultranormal: A space that is extremally disconnected and weakly infinite-dimensional is ultranormal
public theorem cert0c22ae2fc80d04a6 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : ExtremallyDisconnected X] [_inst2 : TopologyByExample.WeaklyInfiniteDimensionalSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T110 _ _ inferInstance hn inferInstance)
-- f-space-path-connected-implies-strongly-connected: Path-connected F-spaces are strongly connected
public theorem certca8b7f48716989a1 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.FSpace X] [_inst2 : TopologyByExample.PathPreconnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.SatH.stronglyConnected_of_fSpace
-- f-space-perfectly-normal-t1-implies-has-countable-dispersion-set: A space that is an F-space and perfectly normal T₁ has a countable dispersion set
public theorem certae2b5169a60bb24b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.FSpace X] (h2 : PerfectlyNormalSpace X ∧ T1Space X) :
    TopologyByExample.HasCountableDispersionSet X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T326 _ _ inferInstance hn h2)
-- f-space-topological-manifold-with-boundary-implies-has-countable-dispersion-set: A space that is an F-space and a topological manifold with boundary has a countable dispersion set
public theorem certc846b1b2c29987f1 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.FSpace X] (h2 : TopologyByExample.LocalModels.Manifold true X) :
    TopologyByExample.HasCountableDispersionSet X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T747 _ _ inferInstance hn h2)
-- finite-cantor-bendixson-rank-countable-extent-implies-lindelof: Countable extent implies the Lindelöf property in finite Cantor–Bendixson rank
public theorem cert402c06d9b8820f27 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.FiniteCantorBendixsonRankSpace X] (h2 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_finiteRank_countableExtent h2
-- finite-cantor-bendixson-rank-weakly-contractible-implies-strongly-connected: A space that has finite Cantor-Bendixson rank and is weakly contractible is strongly connected
public theorem cert892f5f59999be000 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.FiniteCantorBendixsonRankSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.StronglyConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T341 _ _ inferInstance hn h2)
-- finite-dimensional-second-countable-regular-implies-countable-dimensional: Finite-dimensional second-countable regular spaces are countable-dimensional
public theorem certba6b413e9b03198d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.FiniteDimensionalSpace X] [_inst2 : SecondCountableTopology X] [_inst3 : RegularSpace X] :
    TopologyByExample.CountableDimensionalSpace X :=
    TopologyByExample.PolishSpaces.finiteDimensional_secondCountable_regular_countableDimensional
-- finite-fundamental-group-implies-finitely-generated-fundamental-group: Finite fundamental group implies finitely generated fundamental group
public theorem certd075c3fa6bdee75d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.FiniteFundamentalGroupSpace X] :
    TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.finiteFundamentalGroup_finitelyGeneratedFundamentalGroup
-- finite-homeo-implies-countable-homeo: Finite homeomorphism group implies countable homeomorphism group
public theorem certfa658db08dca6e4a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.FiniteHomeomorphismGroup X] :
    TopologyByExample.CountableHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.finiteHomeomorphismGroup_countableHomeomorphismGroup
-- finite-implies-anticompact: Finite spaces are anticompact
public theorem certcbc8fa2351b04c8f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Finite X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.AnticompactSpace.of_finite
-- finite-implies-baire: Every finite space is a Baire space
public theorem certdabf01d54e77bfce (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Finite X] :
    BaireSpace X :=
    TopologyByExample.SizeTwoGapResolutions.baireSpace_of_finite
-- finite-implies-compact: Finite spaces are compact
public theorem cert7d8ef37dc47747d7 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Finite X] :
    CompactSpace X :=
    Finite.compactSpace
-- finite-implies-f-space: Every finite space is an F-space
public theorem certeeb1005a34f044d3 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Finite X] :
    TopologyByExample.FSpace X :=
    TopologyByExample.finite_fSpace
-- finite-implies-well-filtered: Every finite space is well-filtered
public theorem cert24cf39b2a2f0c953 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Finite X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.finite_wellFilteredSpace
-- finite-t1-implies-linearly-orderable: Every finite T₁ space is linearly orderable
public theorem cert5cf902a0a883e989 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Finite X] [_inst2 : T1Space X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.CompactHausdorff.finite_t1_linearlyOrderable
-- finitely-many-open-sets-implies-alexandrov: Spaces with finitely many open sets are Alexandrov
public theorem cert54b114ff14c17f2b (X : Type u) [_inst0 : TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) :
    AlexandrovDiscrete X :=
    TopologyByExample.FiniteOpens.alexandrovDiscrete h1
-- finitely-many-open-sets-implies-second-countable: Every space with finitely many open sets is second countable
public theorem certdd9b6768b770be03 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) :
    SecondCountableTopology X :=
    TopologyByExample.FiniteOpens.secondCountable h1
-- finitely-many-open-sets-t0-implies-finite: Every T₀ space with finitely many open sets is finite
public theorem cert17929800af130fab (X : Type u) [_inst0 : TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) [_inst1 : T0Space X] :
    Finite X :=
    TopologyByExample.FiniteOpens.finite h1
-- finitely-many-orbits-rigid-implies-k-menger: A space that has finitely many homeomorphism orbits and is rigid is k-Menger
public theorem certa4fbca744581262d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.FinitelyManyOrbitsSpace X] [_inst2 : TopologyByExample.RigidSpace X] :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T834 _ _ inferInstance hn inferInstance)
-- finitely-many-orbits-rigid-implies-not-cardinality-2-to-c: A space that has finitely many homeomorphism orbits and is rigid does not have cardinality equal to $2^{\mathfrak c}$
public theorem cert6d2cf2665bcfd657 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.FinitelyManyOrbitsSpace X] [_inst2 : TopologyByExample.RigidSpace X] :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T407 _ _ hn inferInstance inferInstance)
-- first-countable-admits-group-structure-implies-pseudometrizable: First countable topological groups are pseudometrizable
public theorem cert2de5db5298b2489f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.AdmitsTopologicalGroupStructure X] [_inst2 : FirstCountableTopology X] :
    TopologicalSpace.PseudoMetrizableSpace X :=
    by obtain ⟨g, hg⟩ := (inferInstance : TopologyByExample.AdmitsTopologicalGroupStructure X).out; exact TopologyByExample.pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable (G := X)
-- first-countable-cardinality-at-most-c-implies-weight-at-most-c: First-countable spaces of cardinality at most $\mathfrak{c}$ have weight at most $\mathfrak{c}$
public theorem certccf42af7aaa4791b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : FirstCountableTopology X] (h2 : Cardinal.mk X ≤ Cardinal.continuum) :
    TopologyByExample.WeightAtMostContinuum X :=
    TopologyByExample.firstCountable_cardAtMostContinuum_weightAtMostContinuum h2
-- first-countable-coherent-core-compact-d-space-implies-locally-compact: First-countable coherent core-compact d-spaces are locally compact
public theorem cert905234aab77af529 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : FirstCountableTopology X] [_inst2 : TopologyByExample.CoherentSpace X] [_inst3 : TopologyByExample.CoreCompactSpace X] [_inst4 : TopologyByExample.DSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.CoherentFirstLocal.locallyCompactSpace_of_dSpace
-- first-countable-implies-alpha-1: First countable spaces have property $\alpha_{1}$
public theorem cert9e7149634ca9fa62 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : FirstCountableTopology X] :
    TopologyByExample.Alpha.Space .one X :=
    TopologyByExample.Alpha.firstCountable
-- first-countable-implies-weakly-first-countable: First countable spaces are weakly first countable
public theorem certdc5ecade8d17199f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : FirstCountableTopology X] :
    TopologyByExample.RadialMore.Weak X :=
    TopologyByExample.RadialMore.weak_first
-- first-countable-linear-order-criterion: A criterion for first countability of linearly ordered spaces
noncomputable example := @TopologyByExample.firstCountableTopology_of_countable_cofinal
assert_standard_axioms TopologyByExample.firstCountableTopology_of_countable_cofinal
-- first-countable-not-has-nontrivial-convergent-sequence-implies-anticompact: Every first-countable space with no nontrivial convergent sequence is anticompact
public theorem cert973a0b983605b90e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : FirstCountableTopology X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.firstCountable_not_hasNontrivialConvergentSequence_anticompact h2
-- first-countable-order-connected-subset: Order-connected subsets inherit the criterion for first countability
noncomputable example := @TopologyByExample.OrdConnected.firstCountableTopology
assert_standard_axioms TopologyByExample.OrdConnected.firstCountableTopology
-- first-countable-t0-admits-group-implies-metrizable: First-countable T₀ spaces admitting a topological group structure are metrizable
public theorem certcf7b9e257e6b58bc (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : FirstCountableTopology X] [_inst2 : T0Space X] [_inst3 : TopologyByExample.AdmitsTopologicalGroupStructure X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.firstCountable_t0_admitsGroup_metrizable
-- first-countable-t1-implies-gdelta-points: First-countable T₁ spaces have $G_\delta$ points
public theorem certbd5b56fe8082519a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : FirstCountableTopology X] [_inst2 : T1Space X] :
    ∀ x : X, IsGδ ({x} : Set X) :=
    TopologyByExample.gdeltaPoints_of_firstCountable
-- first-countable-t1-well-filtered-coherent-implies-kc: Compact sets are closed in first-countable well-filtered coherent T₁ spaces
public theorem certad79a7fd06f7588a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T1Space X] [_inst2 : TopologyByExample.WellFilteredSpace X] [_inst3 : TopologyByExample.CoherentSpace X] [_inst4 : FirstCountableTopology X] :
    TopologyByExample.KCSpace X :=
    TopologyByExample.OpenProblems.Solutions.TbeOp5145.kcSpace_of_t1_wellFiltered_coherent_firstCountable
-- first-countable-totally-separated-group-torsion-implies-finite: First-countable totally separated topological groups with a torsion homeomorphism group are finite
public theorem certf821105d5bbedd67 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : FirstCountableTopology X] [_inst2 : TotallySeparatedSpace X] [_inst3 : TopologyByExample.AdmitsTopologicalGroupStructure X] [_inst4 : TopologyByExample.TorsionHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.finite_of_admitsTopologicalGroupStructure_firstCountable_totallySeparated_torsion
-- fixed-point-property-embeddable-in-real-line-implies-compact: Subspaces of the real line with the fixed-point property are compact
public theorem cert340a58e4d2d031ab (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.FixedPointProperty X] [_inst2 : TopologyByExample.EmbeddableInRealLine X] :
    CompactSpace X :=
    TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact
-- fixed-point-property-omega-rothberger-implies-pseudocompact: A space that has the fixed-point property and is ω-Rothberger is pseudocompact
public theorem cert4eddac1b1bb59725 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.FixedPointProperty X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.PseudocompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T860 _ _ inferInstance h2 hn)
-- fixed-point-property-omega-rothberger-implies-strongly-connected: A space that has the fixed-point property and is ω-Rothberger is strongly connected
public theorem cert172e4a8ac7f10fa2 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.FixedPointProperty X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.StronglyConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T600 _ _ inferInstance h2 hn)
-- fourteen-closure-complement-sets: A real subset with fourteen distinct closure–complement sets
noncomputable example := @TopologyByExample.FourteenRealSubsets.card_reachable
assert_standard_axioms TopologyByExample.FourteenRealSubsets.card_reachable
-- fully-t4-implies-collectionwise-normal: Full T₄ implies collectionwise normality
noncomputable example := @TopologyByExample.FullyT4Space.disjoint_open_expansion
assert_standard_axioms TopologyByExample.FullyT4Space.disjoint_open_expansion
-- fully-t4-implies-normal: Fully T₄ spaces are normal
public theorem cert7ff80eb27c5c3d20 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.FullyT4Space X] :
    NormalSpace X :=
    inferInstance
-- fully-t4-implies-paracompact: Fully T₄ spaces are paracompact
public theorem cert1d82c61c6a46b5c8 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.FullyT4Space X] :
    ParacompactSpace X :=
    TopologyByExample.FullyT4Space.paracompactSpace
-- functionally-hausdorff-implies-urysohn: Functionally Hausdorff spaces are Urysohn
public theorem cert5fd22123b8342913 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.FunctionallyHausdorffSpace X] :
    T25Space X :=
    inferInstance
-- gamma-and-omega-covers: Gamma covers and omega covers
noncomputable example := @TopologyByExample.SelectionPrinciples.IsGammaCover.isOmegaCover
assert_standard_axioms TopologyByExample.SelectionPrinciples.IsGammaCover.isOmegaCover
-- gdelta-diagonal-k2-space-implies-sequential: Compactly generated spaces with a $G_\delta$-diagonal are sequential
public theorem certaad0ee5c4ff595b0 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : IsGδ (Set.diagonal X)) [_inst1 : CompactlyGeneratedSpace X] :
    SequentialSpace X :=
    TopologyByExample.SatG.sequentialSpace_of_compactlyGenerated_gdelta_diagonal h1
-- good-ordinal-initial-stages: Countable metrizable initial stages of Good’s space
noncomputable example := @TopologyByExample.GoodDowker.ordinal_initial_segments
assert_standard_axioms TopologyByExample.GoodDowker.ordinal_initial_segments
-- hahn-mazurkiewicz: Hahn–Mazurkiewicz theorem
noncomputable example := @TopologyByExample.Peano.hahn_mazurkiewicz
assert_standard_axioms TopologyByExample.Peano.hahn_mazurkiewicz
-- has-cofinite-topology-implies-homogeneous: Every space with the cofinite topology is homogeneous
public theorem certa64041850cd6cdc8 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasCofiniteTopology X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.HasCofiniteTopology.homogeneous
-- has-cofinite-topology-implies-t1: Every space with the cofinite topology is T₁
public theorem certae1a86e9b203c7f5 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasCofiniteTopology X] :
    T1Space X :=
    TopologyByExample.HasCofiniteTopology.t1
-- has-cut-point-implies-at-least-three-points: A space with a cut point has at least three points
public theorem certc30ce665d16888dd (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasCutPoint X] :
    3 ≤ Cardinal.mk X :=
    TopologyByExample.SmallCardinalities.three_of_hasCutPoint
-- has-cut-point-implies-connected: Spaces with a cut point are connected
public theorem certfc533704c483cc55 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasCutPoint X] :
    PreconnectedSpace X :=
    inferInstance
-- has-cut-point-perfectly-normal-t1-implies-not-f-space: A space that has a cut point and is perfectly normal T₁ is not an F-space
public theorem cert1ca3142e41370873 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasCutPoint X] (h2 : PerfectlyNormalSpace X ∧ T1Space X) :
    ¬(TopologyByExample.FSpace X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T092 _ _ hn inferInstance h2)
-- has-dispersion-point-k-omega-3-space-implies-countable-spread: A space that has a dispersion point and is a $k_{\omega,3}$-space has countable spread
public theorem cert0fa9799144e4560e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasDispersionPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.CountableSpread X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T586 _ _ hn inferInstance h2)
-- has-dispersion-point-k-omega-3-space-implies-dim-at-most-one: A space that has a dispersion point and is a $k_{\omega,3}$-space has dimension at most one
public theorem certdb2129bba0a17bf0 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasDispersionPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.DimAtMostOneSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T114 _ _ hn inferInstance h2)
-- has-dispersion-point-k-omega-3-space-implies-lc-one: A space that has a dispersion point and is a $k_{\omega,3}$-space is $LC^1$
public theorem cert5fab184119d7ce70 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasDispersionPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T745 _ _ inferInstance h2 hn)
-- has-dispersion-point-k-omega-3-space-implies-second-category: A space that has a dispersion point and is a $k_{\omega,3}$-space is of second category
public theorem cert0a170b3a2ffb1cf8 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasDispersionPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    ¬ IsMeagre (Set.univ : Set X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T807 _ _ inferInstance h2 hn)
-- has-dispersion-point-lc-implies-second-category: A space that has a dispersion point and is $LC$ is of second category
public theorem cert798791fdb05901b6 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasDispersionPoint X] (h2 : LocallyContractibleSpace (X)) :
    ¬ IsMeagre (Set.univ : Set X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T248 _ _ inferInstance h2 hn)
-- has-dispersion-point-strongly-2-homogeneous-implies-locally-simply-connected: A space that has a dispersion point and is strongly 2-homogeneous is locally simply connected
public theorem certd560bb37346f4df0 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasDispersionPoint X] [_inst2 : TopologyByExample.StronglyTwoHomogeneousSpace X] :
    TopologyByExample.LocalHomotopy.LocalSimple (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T735 _ _ inferInstance hn inferInstance)
-- has-focal-point-homogeneous-implies-indiscrete: Every homogeneous space with a focal point is indiscrete
public theorem cert8ba853e4946370f7 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasFocalPoint X] [_inst2 : TopologyByExample.HomogeneousSpace X] :
    IndiscreteTopology X :=
    TopologyByExample.HasFocalPoint.indiscrete_of_homogeneous
-- has-generic-point-implies-locally-path-connected: Every space with a generic point is locally path connected
public theorem cert1711b5fecf36a89e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasGenericPoint X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.HasGenericPoint.locally_path_connected
-- has-generic-point-implies-separable: Every space with a generic point is separable
public theorem certe965d2c34da66124 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasGenericPoint X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.HasGenericPoint.separable
-- has-generic-point-implies-strongly-choquet: Spaces with a generic point are strongly Choquet
public theorem cert903536c51af63058 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasGenericPoint X] :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.StronglyChoquetSpace.generic
-- has-generic-point-omega-bounded-implies-k-lindelof: A space that has a generic point and is ω-bounded is k-Lindelöf
public theorem certd7ae9533203893c5 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasGenericPoint X] (h2 : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    TopologyByExample.CoverGames.CountableSubcover .compact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T342 _ _ inferInstance hn h2)
-- has-generic-point-ultraparacompact-implies-ultraconnected: A space that has a generic point and is ultraparacompact is ultraconnected
public theorem cert16b4f7506a417628 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HasGenericPoint X] [_inst2 : TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.UltraconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T502 _ _ inferInstance hn inferInstance)
-- hausdorff-alexandroff: Hausdorff–Alexandroff theorem
noncomputable example := @TopologyByExample.Peano.exists_cantor_surjection
assert_standard_axioms TopologyByExample.Peano.exists_cantor_surjection
-- hemicompact-implies-sigma-compact: Hemicompact spaces are $\sigma$-compact
public theorem certcfb2251fa2dc2a0d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.CompactTests.Hemicompact X] :
    SigmaCompactSpace X :=
    TopologyByExample.CompactTests.hemi_sigma
-- hereditarily-connected-implies-locally-contractible: A space that is hereditarily connected is locally contractible
public theorem cert60685d57d10d8a33 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HereditarilyConnectedSpace X] :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a8_3 _ _ inferInstance hn)
-- hereditarily-lindelof-implies-countable-chain-condition: Hereditarily Lindelöf spaces satisfy the countable chain condition
public theorem cert919b6db2128e9a2d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : HereditarilyLindelofSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_hereditarilyLindelofSpace
-- hereditarily-lindelof-implies-lindelof: Hereditarily Lindelöf spaces are Lindelöf
public theorem certb4ff1c4dc5747634 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : HereditarilyLindelofSpace X] :
    LindelofSpace X :=
    inferInstance
-- hereditarily-paracompact-implies-paracompact: Hereditarily paracompact spaces are paracompact
public theorem cert1cdda9eca10b5c96 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HereditarilyParacompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyParacompact_paracompact
-- hereditarily-paracompact-t2-implies-completely-normal: Hereditarily paracompact Hausdorff spaces are completely normal
public theorem certbf7e21fdfe22c198 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HereditarilyParacompactSpace X] [_inst2 : T2Space X] :
    CompletelyNormalSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyParacompact_t2_completelyNormal
-- hereditarily-paracompact-t2-implies-hereditarily-collectionwise-normal: Hereditarily paracompact Hausdorff spaces are hereditarily collectionwise normal
public theorem certf1b397b868d675cb (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HereditarilyParacompactSpace X] [_inst2 : T2Space X] :
    TopologyByExample.HereditarilyCollectionwiseNormalSpace X :=
    TopologyByExample.hereditaryCollectionwise_of_hereditarilyParacompact
-- hereditarily-realcompact-countably-compact-subspaces: Countably compact subspaces of hereditarily realcompact spaces are compact
noncomputable example := @TopologyByExample.not_hereditaryRealcompact_of_embedding
assert_standard_axioms TopologyByExample.not_hereditaryRealcompact_of_embedding
-- hereditarily-realcompact-implies-realcompact: Hereditarily realcompact spaces are realcompact
public theorem cert4d87192e414d14ce (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HereditarilyRealcompactSpace X] :
    TopologyByExample.RealcompactSpace X :=
    TopologyByExample.realcompact_of_hereditary
-- hereditarily-separable-implies-separable: Hereditarily separable spaces are separable
public theorem certe263466fa7d45fa8 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HereditarilySeparableSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_separable
-- hereditarily-separable-van-douwen-d-space-implies-lindelof: A space that is hereditarily separable and a D-space in the sense of van Douwen is Lindelöf
public theorem cert5cdedf413e984f2a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HereditarilySeparableSpace X] (h2 : TopologyByExample.VanDouwenDSpace (X)) :
    LindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T715 _ _ inferInstance hn h2)
-- hereditarily-unicoherent-subcontinua-locally-connected: Local connectedness of hereditarily unicoherent subcontinua
noncomputable example := @TopologyByExample.HereditarilyUnicoherentSpace.locallyConnectedSpace_subtype
assert_standard_axioms TopologyByExample.HereditarilyUnicoherentSpace.locallyConnectedSpace_subtype
-- homogeneous-has-closed-point-implies-t1: A space that is homogeneous and has a closed point is T₁
public theorem certa4be01aa237642e0 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HomogeneousSpace X] [_inst2 : TopologyByExample.HasClosedPoint X] :
    T1Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.s7_1 _ _ inferInstance inferInstance hn)
-- homogeneous-has-isolated-point-implies-discrete: Homogeneous spaces with an isolated point are discrete
public theorem cert260b204a135f5122 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HomogeneousSpace X] [_inst2 : TopologyByExample.HasIsolatedPoint X] :
    DiscreteTopology X :=
    TopologyByExample.PolishSpaces.homogeneous_hasIsolatedPoint_discrete
-- homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact: Homogeneous spaces that are not weakly locally compact are nowhere locally compact
public theorem certda78a3bac4ea496c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HomogeneousSpace X] (h2 : ¬(WeaklyLocallyCompactSpace X)) :
    TopologyByExample.NowhereLocallyCompactSpace X :=
    TopologyByExample.homogeneous_not_weaklyLocallyCompact_nowhereLocallyCompact h2
-- homogeneous-rigid-implies-subsingleton: Homogeneous rigid spaces have at most one point
public theorem cert5e55b1b1bf8111fd (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.HomogeneousSpace X] [_inst2 : TopologyByExample.RigidSpace X] :
    Subsingleton X :=
    TopologyByExample.PolishSpaces.homogeneous_rigid_subsingleton
-- homogeneous-totally-separated-countable-homeo-implies-finite: Homogeneous totally separated spaces with countably many homeomorphisms are finite
public theorem certea0d13563e62d20e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TotallySeparatedSpace X] [_inst2 : TopologyByExample.HomogeneousSpace X] [_inst3 : TopologyByExample.CountableHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.finite_of_totallySeparated_countableHomeo
-- hurewicz-finite-power-real-example: A nonsigma compact Hurewicz set in every finite power
noncomputable example := @TopologyByExample.ScaleSets.exists_real_hurewicz_finite_powers_not_sigmaCompact
assert_standard_axioms TopologyByExample.ScaleSets.exists_real_hurewicz_finite_powers_not_sigmaCompact
-- hyperconnected-isolated-point-implies-baire: Hyperconnected spaces with an isolated point are Baire
public theorem cert3fca9ce8d0b2999e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PreirreducibleSpace X] [_inst2 : TopologyByExample.HasIsolatedPoint X] :
    BaireSpace X :=
    TopologyByExample.SpecializationContractions.hyperconnected_isolated_baire
-- hyperconnected-isolated-point-implies-path-connected: A hyperconnected space with an isolated point is path connected
public theorem cert322f5f830f06dd90 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PreirreducibleSpace X] [_inst2 : TopologyByExample.HasIsolatedPoint X] :
    TopologyByExample.PathPreconnectedSpace X :=
    TopologyByExample.pathPreconnectedSpace_of_preirreducibleSpace_of_hasIsolatedPoint
-- hyperconnected-second-category-implies-baire: Hyperconnected spaces of second category are Baire
public theorem certf14b016db812865d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PreirreducibleSpace X] (h2 : ¬ IsMeagre (Set.univ : Set X)) :
    BaireSpace X :=
    TopologyByExample.baireSpace_of_preirreducible_not_meagre h2
-- hyperconnected-semilocally-contractible-implies-path-connected: A space that is hyperconnected and semilocally contractible is path connected
public theorem certc32026f20d4b9496 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PreirreducibleSpace X] (h2 : TopologyByExample.LocalHomotopy.SemiContractible (X)) :
    TopologyByExample.PathPreconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T654 _ _ inferInstance hn h2)
-- hyperconnected-t1-finite-dimensional-implies-finite: Finite-dimensional hyperconnected T₁ spaces are finite
public theorem cert850618e7021209f0 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PreirreducibleSpace X] [_inst2 : T1Space X] [_inst3 : TopologyByExample.FiniteDimensionalSpace X] :
    Finite X :=
    TopologyByExample.finite_of_preirreducible_t1_finiteDimensional
-- hyperconnected-t2-implies-subsingleton: A hyperconnected Hausdorff space has at most one point
public theorem cert6459648b2cd1cb43 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PreirreducibleSpace X] [_inst2 : T2Space X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_preirreducibleSpace_of_t2Space
-- indecomposable-composants-disjoint: Intersecting composants of an indecomposable continuum coincide
noncomputable example := @TopologyByExample.IndecomposableSpace.composant_eq_of_inter_nonempty
assert_standard_axioms TopologyByExample.IndecomposableSpace.composant_eq_of_inter_nonempty
-- indecomposable-not-locally-connected: Nondegenerate indecomposable continua are not locally connected
noncomputable example := @TopologyByExample.IndecomposableSpace.not_locallyConnectedSpace
assert_standard_axioms TopologyByExample.IndecomposableSpace.not_locallyConnectedSpace
-- indiscrete-implies-finitely-many-open-sets: Every indiscrete space has finitely many open sets
public theorem certa26520bbe9460afa (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : IndiscreteTopology X] :
    Finite (TopologicalSpace.Opens X) :=
    TopologyByExample.FiniteOpens.of_indiscrete
-- indiscrete-implies-locally-path-connected: Indiscrete spaces are locally path connected
public theorem cert607f71e4693990bd (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : IndiscreteTopology X] :
    LocallyPathConnectedSpace X :=
    inferInstance
-- indiscrete-implies-noetherian: Every indiscrete space is Noetherian
public theorem cert298abbaa45b2713b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : IndiscreteTopology X] :
    TopologicalSpace.NoetherianSpace X :=
    TopologyByExample.indiscrete_noetherianSpace
-- indiscrete-implies-ultraconnected: Indiscrete spaces are ultraconnected
public theorem cert9d3ec890158c46a6 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : IndiscreteTopology X] :
    TopologyByExample.UltraconnectedSpace X :=
    inferInstance
-- indiscrete-loop-blowup-arc-connected: Indiscrete loop blow-ups and arc connectedness
public theorem certef352f9d4907e934 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.ArcConnectedSpace X) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (TopologyByExample.ArcConnectedSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.arcConnectedSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.arcConnectedSpace_iff.mp h⟩
-- indiscrete-loop-blowup-has-closed-point: Indiscrete loop blow-ups have a closed point
public theorem cert5683ebb6718f9a2f (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp X))) :=
    TopologyByExample.IndiscreteLoopBlowUp.hasClosedPoint
-- indiscrete-loop-blowup-lindelof: Indiscrete loop blow-ups and the Lindelöf property
public theorem certdb09bad35f0c54eb (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (LindelofSpace X) → (LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (LindelofSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.lindelofSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.lindelofSpace_iff.mp h⟩
-- indiscrete-loop-blowup-locally-path-connected: Indiscrete loop blow-ups and locally path connected
public theorem cert8f57dfd3c13c395c (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (LocallyPathConnectedSpace X) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (LocallyPathConnectedSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.locallyPathConnectedSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.locallyPathConnectedSpace_iff.mp h⟩
-- indiscrete-loop-blowup-not-biconnected: Indiscrete loop blow-ups are not biconnected
public theorem cert0fb26fd30de8cfdf (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → False) :=
    fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.not_biconnectedSpace h
-- indiscrete-loop-blowup-second-countable: Indiscrete loop blow-ups and second countability
public theorem cert9725f78754112f1a (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (SecondCountableTopology X) → (SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp X)) → (SecondCountableTopology X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.secondCountableTopology_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.secondCountableTopology_iff.mp h⟩
-- indiscrete-loop-blowup-weakly-locally-compact: Indiscrete loop blow-ups and weak local compactness
public theorem cert8ec3743ac806bf7a (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (WeaklyLocallyCompactSpace X) → (WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (WeaklyLocallyCompactSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.weaklyLocallyCompactSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.weaklyLocallyCompactSpace_iff.mp h⟩
-- indiscrete-nontrivial-implies-not-has-closed-point: An indiscrete space with at least two points has no closed point
public theorem certdb716e2d6982cb6c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : IndiscreteTopology X] (h2 : ¬(Subsingleton X)) :
    ¬(TopologyByExample.HasClosedPoint X) :=
    TopologyByExample.indiscrete_not_subsingleton_not_hasClosedPoint h2
-- indiscrete-tail-blowup-completely-normal: Indiscrete tail blow-ups and completely normal
public theorem certe2277bb9d899f952 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (CompletelyNormalSpace X) → (CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp X)) → (CompletelyNormalSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.completelyNormalSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.completelyNormalSpace_iff.mp h⟩
-- indiscrete-tail-blowup-locally-path-connected: Indiscrete tail blow-ups and locally path connected
public theorem cert5c530abada806afd (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (LocallyPathConnectedSpace X) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp X)) → (LocallyPathConnectedSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.locallyPathConnectedSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.locallyPathConnectedSpace_iff.mp h⟩
-- indiscrete-tail-blowup-not-biconnected: Indiscrete tail blow-ups are not biconnected
public theorem certa72098846e0fadd7 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteTailBlowUp X)) → False) :=
    fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.not_biconnectedSpace h
-- indiscrete-tail-blowup-not-hyperconnected: Indiscrete tail blow-ups are not hyperconnected
public theorem cert35a48c7badf1bc7d (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (PreirreducibleSpace (TopologyByExample.IndiscreteTailBlowUp X)) → False) :=
    fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.not_preirreducibleSpace h
-- indiscrete-tail-blowup-not-locally-arc-connected: Indiscrete tail blow-ups are not locally arc connected
public theorem certba450bf1318fa71d (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp X)) → False) :=
    fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.not_locallyArcConnectedSpace h
-- indiscrete-tail-blowup-not-totally-path-disconnected: Indiscrete tail blow-ups are not totally path disconnected
public theorem certd0291b7457fd8752 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp X)) → False) :=
    fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.not_totallyPathDisconnectedSpace h
-- indiscrete-tail-blowup-perfectly-normal: Indiscrete tail blow-ups and perfectly normal
public theorem cert50f554fecb2fdb17 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (PerfectlyNormalSpace X) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp X)) → (PerfectlyNormalSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.perfectlyNormalSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.perfectlyNormalSpace_iff.mp h⟩
-- indiscrete-tail-blowup-regular: Indiscrete tail blow-ups and regular
public theorem cert6a2c9a7e10b6182b (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (RegularSpace X) → (RegularSpace (TopologyByExample.IndiscreteTailBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (RegularSpace (TopologyByExample.IndiscreteTailBlowUp X)) → (RegularSpace X)) :=
    ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.regularSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.regularSpace_iff.mp h⟩
-- injective-continuous-scattered: A space mapping injectively and continuously into a scattered space is scattered
noncomputable example := @TopologyByExample.ScatteredSpace.of_injective
assert_standard_axioms TopologyByExample.ScatteredSpace.of_injective
-- intersecting-closures-no-cut-point: Intersecting closures prevent cut points in Hausdorff spaces
noncomputable example := @TopologyByExample.CutMore.meeting
assert_standard_axioms TopologyByExample.CutMore.meeting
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
-- k-omega-1-space-k1-hausdorff-implies-closed-retracts: A space that is a $k_{\omega,1}$-space and $k_1$-Hausdorff has closed retracts
public theorem certae50021a50538183 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [_inst1 : TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.ClosedRetracts X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T699 _ _ hn h1 inferInstance)
-- k-omega-1-space-k1-hausdorff-implies-locally-hausdorff: A space that is a $k_{\omega,1}$-space and $k_1$-Hausdorff is locally Hausdorff
public theorem cert17737c5d5844237b (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [_inst1 : TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.LocallyHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T722 _ _ h1 inferInstance hn)
-- k-omega-1-space-k1-hausdorff-implies-semi-hausdorff: A space that is a $k_{\omega,1}$-space and $k_1$-Hausdorff is semi-Hausdorff
public theorem cert7586a263e0ca95e4 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [_inst1 : TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.SemiHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T756 _ _ h1 inferInstance hn)
-- k-omega-1-space-kc-square-implies-closed-retracts: A space that is a $k_{\omega,1}$-space and has a KC square has closed retracts
public theorem certb929c6169ef31ea8 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [_inst1 : TopologyByExample.KCSquare X] :
    TopologyByExample.ClosedRetracts X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T725 _ _ hn h1 inferInstance)
-- k-omega-1-space-kc-square-implies-k3-space: A space that is a $k_{\omega,1}$-space and has a KC square is a $k_3$-space
public theorem cert323b53be188b423f (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [_inst1 : TopologyByExample.KCSquare X] :
    TopologyByExample.CompactTests.KThree X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T202 _ _ h1 hn inferInstance)
-- k-omega-1-space-kc-square-implies-paracompact: A space that is a $k_{\omega,1}$-space and has a KC square is paracompact
public theorem cert3824feb89b962cb7 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [_inst1 : TopologyByExample.KCSquare X] :
    ParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T768 _ _ h1 inferInstance hn)
-- k-omega-1-space-kc-square-implies-quasi-sober: A space that is a $k_{\omega,1}$-space and has a KC square is quasi-sober
public theorem cert94cf8a154f42b136 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [_inst1 : TopologyByExample.KCSquare X] :
    QuasiSober X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T077 _ _ h1 inferInstance hn)
-- k-omega-1-space-locally-finite-implies-cardinality-at-most-c: A space that is a $k_{\omega,1}$-space and locally finite has cardinality at most $\mathfrak{c}$
public theorem cert17907c3fcbbcccd4 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [_inst1 : TopologyByExample.LocallyFiniteSpace X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T257 _ _ hn h1 inferInstance)
-- k-omega-1-space-locally-finite-implies-countable-pi-weight: A space that is a $k_{\omega,1}$-space and locally finite has countable $\pi$-weight
public theorem cert0dd7fd38be0bf99c (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [_inst1 : TopologyByExample.LocallyFiniteSpace X] :
    TopologyByExample.CountablePiWeight X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T256 _ _ hn h1 inferInstance)
-- k-omega-1-space-pseudometrizable-implies-hereditarily-separable: A space that is a $k_{\omega,1}$-space and pseudometrizable is hereditarily separable
public theorem certe3a673d532677da9 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [_inst1 : TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T463 _ _ hn h1 inferInstance)
-- k-omega-1-space-submetrizable-implies-pseudonormal: A space that is a $k_{\omega,1}$-space and submetrizable is pseudonormal
public theorem certda4ce4187bac1356 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [_inst1 : TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T120 _ _ h1 hn inferInstance)
-- k-omega-1-space-t2-implies-functionally-hausdorff: A space that is a $k_{\omega,1}$-space and Hausdorff is functionally Hausdorff
public theorem cert2841387f8a466b6c (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [_inst1 : T2Space X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T310 _ _ hn h1 inferInstance)
-- k-omega-1-space-totally-separated-implies-subparacompact: A space that is a $k_{\omega,1}$-space and totally separated is subparacompact
public theorem cert2a51a43328619ff3 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [_inst1 : TotallySeparatedSpace X] :
    TopologyByExample.SubparacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T527 _ _ h1 hn inferInstance)
-- k-omega-1-space-zero-dimensional-implies-subparacompact: A space that is a $k_{\omega,1}$-space and zero-dimensional is subparacompact
public theorem cert92b134242a001fd2 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [_inst1 : ZeroDimensionalSpace X] :
    TopologyByExample.SubparacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T073 _ _ h1 hn inferInstance)
-- k-omega-1-space-zero-dimensional-implies-weakly-infinite-dimensional: A space that is a $k_{\omega,1}$-space and zero-dimensional is weakly infinite-dimensional
public theorem certd414c42115446afa (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [_inst1 : ZeroDimensionalSpace X] :
    TopologyByExample.WeaklyInfiniteDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T406 _ _ h1 hn inferInstance)
-- k-omega-3-space-markov-rothberger-implies-ultranormal: A space that is a $k_{\omega,3}$-space and Markov Rothberger is ultranormal
public theorem certc52215a6edfdf4e0 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T794 _ _ h1 h2 hn)
-- k-omega-3-space-metrizable-implies-not-cardinality-2-to-c: A space that is a $k_{\omega,3}$-space and metrizable does not have cardinality equal to $2^{\mathfrak c}$
public theorem cert94aa66587a5e259e (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [_inst1 : TopologicalSpace.MetrizableSpace X] :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T855 _ _ hn h1 inferInstance)
-- k-omega-3-space-not-totally-separated-implies-not-door: A space that is a $k_{\omega,3}$-space and not totally separated is not a door space
public theorem cert0d138c0787d566d7 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) (h2 : ¬(TotallySeparatedSpace X)) :
    ¬(TopologyByExample.DoorSpace X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T142 _ _ hn h1 h2)
-- k-omega-3-space-pseudocompact-implies-omega-bounded: A space that is a $k_{\omega,3}$-space and pseudocompact is ω-bounded
public theorem cert33f6863782641f9a (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [_inst1 : TopologyByExample.PseudocompactSpace X] :
    ∀ s : Set X, s.Countable → IsCompact (closure s) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T175 _ _ h1 hn inferInstance)
-- k-omega-3-space-sequentially-compact-implies-compact-open-homeo-group: A space that is a $k_{\omega,3}$-space and sequentially compact has a compact-open topological homeomorphism group
public theorem cert68ca14cb50925f1d (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [_inst1 : SeqCompactSpace X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T862 _ _ hn h1 inferInstance)
-- k-omega-3-space-sigma-locally-finite-network-implies-not-cardinality-2-to-c: A space that is a $k_{\omega,3}$-space and has a σ-locally finite network does not have cardinality equal to $2^{\mathfrak c}$
public theorem cert7af238fcbd8abec2 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [_inst1 : TopologyByExample.SigmaLocallyFiniteNetwork X] :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T610 _ _ hn h1 inferInstance)
-- k-omega-3-space-strongly-zero-dimensional-implies-dim-at-most-one: A space that is a $k_{\omega,3}$-space and strongly zero-dimensional has dimension at most one
public theorem cert03ff47e7996043ee (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [_inst1 : TopologyByExample.StronglyZeroDimensionalSpace X] :
    TopologyByExample.DimAtMostOneSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T570 _ _ hn h1 inferInstance)
-- k-omega-3-space-totally-separated-implies-finite-dimensional: A space that is a $k_{\omega,3}$-space and totally separated is finite-dimensional
public theorem cert53483a605961aa89 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [_inst1 : TotallySeparatedSpace X] :
    TopologyByExample.FiniteDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T398 _ _ hn h1 inferInstance)
-- k-rothberger-zero-dimensional-implies-strongly-collectionwise-normal: A space that is k-Rothberger and zero-dimensional is strongly collectionwise normal
public theorem certdac40bee0063e9ae (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .sequence X) [_inst1 : ZeroDimensionalSpace X] :
    TopologyByExample.StronglyCollectionwiseNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T447 _ _ h1 hn inferInstance)
-- k1-space-anticompact-t1-implies-discrete: Anticompact $T_1$ $k_1$-spaces are discrete
public theorem cert48f50c8a7e1e69e7 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactlyCoherentSpace X] [_inst2 : TopologyByExample.AnticompactSpace X] [_inst3 : T1Space X] :
    DiscreteTopology X :=
    TopologyByExample.CompactTests.anticompact_discrete
-- k1-space-hemicompact-implies-k-omega-1-space: Hemicompact $k_1$-spaces are $k_{\omega,1}$-spaces
public theorem certcedace68499d4e90 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactlyCoherentSpace X] [_inst2 : TopologyByExample.CompactTests.Hemicompact X] :
    TopologyByExample.CompactTests.KOmega false X :=
    TopologyByExample.CompactTests.one_hemi_omega
-- k1-space-kc-square-implies-cgwh: A space that is a $k_1$-space and has a KC square is CGWH
public theorem certc8d59a56164c4c21 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactlyCoherentSpace X] [_inst2 : TopologyByExample.KCSquare X] :
    CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T206 _ _ hn inferInstance inferInstance)
-- k2-space-strongly-kc-implies-closed-retracts: A space that is compactly generated and strongly KC has closed retracts
public theorem cert7bbca79103bdf847 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactlyGeneratedSpace X] [_inst2 : TopologyByExample.StronglyKCSpace X] :
    TopologyByExample.ClosedRetracts X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T200 _ _ hn inferInstance inferInstance)
-- k2-space-weak-hausdorff-implies-cgwh: Compactly generated weak Hausdorff spaces are CGWH
public theorem cert099a38ab4758c8e8 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompactlyGeneratedSpace X] [_inst2 : TopologyByExample.WeakHausdorffSpace X] :
    CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X :=
    TopologyByExample.cgwh_of_compactlyGenerated_weakHausdorff
-- katetov-product-not-completely-normal: The product of a space that is not perfectly normal with a space with a nontrivial convergent sequence is not completely normal
noncomputable example := @TopologyByExample.not_completelyNormalSpace_prod
assert_standard_axioms TopologyByExample.not_completelyNormalSpace_prod
-- kc-compact-open-basis-implies-zero-dimensional: KC spaces with a basis of compact open sets are zero-dimensional
public theorem cert08b1c976f62cd297 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.KCSpace X] [_inst2 : PrespectralSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensionalSpace_of_kcSpace_of_prespectral
-- kc-implies-unique-sequential-limits: KC spaces have unique sequential limits
public theorem certdf2769d9359fff19 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.KCSpace X] :
    TopologyByExample.UniqueSequentialLimitsSpace X :=
    TopologyByExample.uniqueSequentialLimitsSpace_of_kcSpace
-- kc-space-implies-weak-hausdorff: KC spaces are weak Hausdorff
public theorem cert2e084f9d212ca761 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.KCSpace X] :
    TopologyByExample.WeakHausdorffSpace X :=
    TopologyByExample.weakHausdorff_of_kc
-- l2-monotone-bounded-convergence: Monotone bounded convergence in real ℓ²
noncomputable example := @TopologyByExample.CompleteErdos.exists_limit_of_monotone_bounded
assert_standard_axioms TopologyByExample.CompleteErdos.exists_limit_of_monotone_bounded
-- lc-linearly-orderable-implies-locally-arc-connected: A space that is $LC$ and linearly orderable is locally arc connected
public theorem cert9170137a68f9882f (X : Type u) [_inst0 : TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.LocallyArcConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T335 _ _ h1 h2 hn)
-- lc-monotonically-normal-implies-locally-arc-connected: A space that is $LC$ and monotonically normal is locally arc connected
public theorem certe2ae0967c7091412 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [_inst1 : TopologyByExample.MonotonicallyNormalSpace X] :
    TopologyByExample.LocallyArcConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T470 _ _ h1 hn inferInstance)
-- lc-moore-space-implies-locally-arc-connected: A space that is $LC$ and a Moore space is locally arc connected
public theorem cert9c44cc87b5158aeb (X : Type u) [_inst0 : TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [_inst1 : TopologyByExample.Develop.Moore X] :
    TopologyByExample.LocallyArcConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T653 _ _ h1 hn inferInstance)
-- lc-noncompact-zero-dim-2nd-t1-no-iso-implies-group: Locally compact non-compact crowded zero-dimensional second-countable T1 spaces admit a group structure
public theorem certe1bd61a86fc6c096 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : LocallyCompactSpace X] (h2 : ¬(CompactSpace X)) [_inst2 : ZeroDimensionalSpace X] [_inst3 : SecondCountableTopology X] [_inst4 : T1Space X] (h6 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.PolishSpaces.locallyCompact_not_compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_admitsTopologicalGroupStructure h2 h6
-- lc-one-implies-locally-path-connected: $LC^1$ spaces are locally path connected
public theorem cert8efcbf2c85b3da83 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LCOne (X)) :
    LocallyPathConnectedSpace X :=
    TopologyByExample.LocalHomotopy.local_of_one h1
-- lc-totally-disconnected-implies-submetrizable: A space that is $LC$ and totally disconnected is submetrizable
public theorem cert1329f3947e8c57be (X : Type u) [_inst0 : TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [_inst1 : TotallyDisconnectedSpace X] :
    TopologyByExample.SubmetrizableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T638 _ _ h1 hn inferInstance)
-- lc-totally-path-disconnected-implies-locally-countable: A space that is $LC$ and totally path disconnected is locally countable
public theorem cert3a5350cbcd09932b (X : Type u) [_inst0 : TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [_inst1 : TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.LocallyCountableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T339 _ _ h1 hn inferInstance)
-- lc-totally-path-disconnected-implies-para-lindelof: A space that is $LC$ and totally path disconnected is para-Lindelöf
public theorem cert8d962079fd047928 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [_inst1 : TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.ParaLindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T535 _ _ h1 hn inferInstance)
-- lc-totally-separated-implies-b-space: A space that is $LC$ and totally separated is a $B$-space
public theorem cert24ebfe8002349291 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [_inst1 : TotallySeparatedSpace X] :
    TopologyByExample.BSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T317 _ _ hn h1 inferInstance)
-- lc-zero-dimensional-implies-baire: A space that is $LC$ and zero-dimensional is a Baire space
public theorem cert583a710c3ece6aef (X : Type u) [_inst0 : TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [_inst1 : ZeroDimensionalSpace X] :
    BaireSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T100 _ _ hn h1 inferInstance)
-- lexicographic-product-first-countable: A lexicographic product of densely ordered first countable linear orders, the second with least and greatest elements, is first countable
noncomputable example := @TopologyByExample.ProdLex.firstCountableTopology
assert_standard_axioms TopologyByExample.ProdLex.firstCountableTopology
-- limit-point-compact-implies-countable-extent: Limit point compact spaces have countable extent
public theorem certa4977bfe2b29e69a (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.countableExtent_of_limitPointCompact h1
-- lindelof-countably-paracompact-implies-paracompact: Countably paracompact Lindelöf spaces are paracompact
public theorem cert759e14dd2db0c1a9 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : LindelofSpace X] [_inst2 : TopologyByExample.CountablyParacompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace
-- lindelof-implies-para-lindelof: Lindelöf spaces are para-Lindelöf
public theorem cert688947f06574b959 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : LindelofSpace X] :
    TopologyByExample.ParaLindelofSpace X :=
    TopologyByExample.para_of_lindelof
-- lindelof-separable-locally-metrizable-implies-second-countable: Lindelöf separable locally metrizable spaces are second countable
public theorem cert4e0b076c331b0e37 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : LindelofSpace X] [_inst2 : TopologicalSpace.SeparableSpace X] [_inst3 : TopologyByExample.LocallyMetrizableSpace X] :
    SecondCountableTopology X :=
    TopologyByExample.LocalMore.second_of_local
-- lindelof-weakly-locally-compact-implies-sigma-compact: Weakly locally compact Lindelöf spaces are σ-compact
public theorem certcc05c6b844762467 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : LindelofSpace X] [_inst2 : WeaklyLocallyCompactSpace X] :
    SigmaCompactSpace X :=
    TopologyByExample.sigmaCompactSpace_of_lindelofSpace_of_weaklyLocallyCompactSpace
-- linearly-orderable-countably-compact-implies-sequentially-compact: Countably compact linearly orderable spaces are sequentially compact
public theorem certf0d59b82381e9a17 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [_inst1 : CountablyCompactSpace X] :
    SeqCompactSpace X :=
    TopologyByExample.seqCompactSpace_of_exists_linearOrder h1
-- linearly-orderable-implies-completely-normal: Linearly orderable spaces are completely normal
public theorem cert540505e25d1f6527 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    CompletelyNormalSpace X :=
    by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact OrderTopology.completelyNormalSpace
-- linearly-orderable-implies-countably-metacompact: Linearly orderable spaces are countably metacompact
public theorem cert7c9af52877c21d68 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.CountablyMetacompactSpace X :=
    by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact TopologyByExample.OrderTopology.countablyMetacompactSpace
-- linearly-orderable-implies-locally-orderable: Linearly orderable spaces are locally orderable
public theorem certf2f4d95d1ef5f068 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.LocallyOrderableSpace X :=
    TopologyByExample.LocallyOrderableSpace.of_orderable h1
-- linearly-orderable-implies-t2: Linearly orderable spaces are Hausdorff
public theorem cert76bd82f0cb12707d (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    T2Space X :=
    TopologyByExample.t2Space_of_exists_linearOrder h1
-- linearly-orderable-implies-torsion-free-fundamental-group: Every linearly orderable space has torsion-free fundamental groups
public theorem cert189d3c1d3d8b6350 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X :=
    TopologyByExample.linearlyOrderable_torsionFreeFundamentalGroup h1
-- linearly-orderable-perfectly-normal-implies-first-countable: Perfectly normal linearly orderable spaces are first countable
public theorem cert1e826a5811832900 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PerfectlyNormalSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    FirstCountableTopology X :=
    TopologyByExample.firstCountable_of_linearlyOrderable_perfectlyNormal h2
-- linearly-orderable-rigid-implies-totally-path-disconnected: Rigid linearly orderable spaces are totally path disconnected
public theorem cert23c9f8f1d6be9670 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [_inst1 : TopologyByExample.RigidSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact TopologyByExample.totallyPathDisconnectedSpace_of_rigidSpace
-- locally-arc-connected-zero-dimensional-implies-ultranormal: A space that is locally arc connected and zero-dimensional is ultranormal
public theorem cert714b10655b55bfee (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.LocallyArcConnectedSpace X] [_inst2 : ZeroDimensionalSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T299 _ _ inferInstance hn inferInstance)
-- locally-compact-implies-core-compact: Locally compact spaces are core-compact
public theorem cert0b88a9522f8288b2 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : LocallyCompactSpace X] :
    TopologyByExample.CoreCompactSpace X :=
    TopologyByExample.coreCompactSpace_of_locallyCompactSpace
-- locally-compact-t2-punctiform-implies-totally-disconnected: Locally compact Hausdorff punctiform spaces are totally disconnected
public theorem cert185438649d794153 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : LocallyCompactSpace X] [_inst2 : T2Space X] [_inst3 : TopologyByExample.PunctiformSpace X] :
    TotallyDisconnectedSpace X :=
    TopologyByExample.PolishSpaces.locallyCompact_t2_punctiform_totallyDisconnected
-- locally-connected-nested-subcontinua-degenerate: Local connectedness and nested subcontinua
noncomputable example := @TopologyByExample.HasNestedSubcontinua.subsingleton_of_locallyConnected
assert_standard_axioms TopologyByExample.HasNestedSubcontinua.subsingleton_of_locallyConnected
-- locally-connected-zero-dimensional-implies-extremally-disconnected: Locally connected zero-dimensional spaces are extremally disconnected
public theorem cert9e1b82d0bfac143c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : LocallyConnectedSpace X] [_inst2 : ZeroDimensionalSpace X] :
    ExtremallyDisconnected X :=
    TopologyByExample.LocalBaseBounds.extremallyDisconnected
-- locally-connected-zero-dimensional-separable-implies-second-countable: Locally connected zero-dimensional separable spaces are second countable
public theorem certea118169241bd07a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : LocallyConnectedSpace X] [_inst2 : ZeroDimensionalSpace X] [_inst3 : TopologicalSpace.SeparableSpace X] :
    SecondCountableTopology X :=
    TopologyByExample.HarvestedImplications.secondCountable_of_locallyConnected_zeroDimensional_separable
-- locally-contractible-implies-lc: Locally contractible spaces are $LC$
public theorem cert4e01b6940d5621d2 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LocalContractible (X)) :
    LocallyContractibleSpace (X) :=
    TopologyByExample.LocalHomotopy.lc_of_local h1
-- locally-contractible-implies-locally-simply-connected: Locally contractible spaces are locally simply connected
public theorem cert3f3df75cd596e393 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LocalContractible (X)) :
    TopologyByExample.LocalHomotopy.LocalSimple (X) :=
    TopologyByExample.LocalHomotopy.simple_of_local h1
-- locally-contractible-implies-weakly-locally-contractible: Locally contractible spaces are weakly locally contractible
public theorem cert85cd87381d60e013 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LocalContractible (X)) :
    TopologyByExample.LocalHomotopy.WeakLocalContractible (X) :=
    TopologyByExample.LocalHomotopy.weak_of_local h1
-- locally-countable-first-countable-regular-t2-implies-locally-metrizable: Locally countable first countable regular Hausdorff spaces are locally metrizable
public theorem cert5f628f8ebe8156fc (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.LocallyCountableSpace X] [_inst2 : FirstCountableTopology X] [_inst3 : RegularSpace X] [_inst4 : T2Space X] :
    TopologyByExample.LocallyMetrizableSpace X :=
    TopologyByExample.LocallyMetrizableSpace.of_locally_countable
-- locally-countable-locally-metrizable-implies-locally-orderable: Locally countable locally metrizable spaces are locally orderable
public theorem cert99590d739ae713d5 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.LocallyCountableSpace X] [_inst2 : TopologyByExample.LocallyMetrizableSpace X] :
    TopologyByExample.LocallyOrderableSpace X :=
    TopologyByExample.LocallyOrderableSpace.of_countable_metrizable
-- locally-countable-no-nontrivial-convergent-sequence-implies-anticompact: Locally countable spaces with no nontrivial convergent sequence are anticompact
public theorem cert9e85d499fe9113b4 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) [_inst1 : TopologyByExample.LocallyCountableSpace X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.SatN.anticompactSpace_of_locallyCountableSpace h1
-- locally-countable-paracompact-implies-sigma-locally-finite-network: Locally countable paracompact spaces have a σ-locally finite network
public theorem certe7a3e2920746d000 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.LocallyCountableSpace X] [_inst2 : ParacompactSpace X] :
    TopologyByExample.SigmaLocallyFiniteNetwork X :=
    TopologyByExample.SatN.sigmaLocallyFiniteNetwork_of_paracompactSpace
-- locally-embedded-arc-connected-implies-t1: Spaces locally connected by embedded arcs are $T_1$
public theorem cert89e025420e1c1dd7 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EmbeddedArcs.Local X] :
    T1Space X :=
    TopologyByExample.EmbeddedArcs.local_t1
-- locally-embedded-arc-connected-ultraparacompact-implies-radial: A space that is locally connected by embedded arcs and ultraparacompact is radial
public theorem cert5341f890ffa15430 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EmbeddedArcs.Local X] [_inst2 : TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.RadialSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T382 _ _ inferInstance hn inferInstance)
-- locally-embedded-arc-connected-ultraparacompact-implies-urysohn: A space that is locally connected by embedded arcs and ultraparacompact is Urysohn
public theorem certc23cc3b0cedbb35b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.EmbeddedArcs.Local X] [_inst2 : TopologyByExample.UltraparacompactSpace X] :
    T25Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T174 _ _ inferInstance inferInstance hn)
-- locally-euclidean-sigma-relatively-compact-implies-sigma-locally-compact: A space that is locally Euclidean and σ-relatively compact is σ-locally compact
public theorem cert3d5aefb1b9310dca (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable false X) [_inst1 : TopologyByExample.CoverGames.SigmaRelative X] :
    SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T487 _ _ h1 hn inferInstance)
-- locally-finite-implies-alexandrov: Locally finite spaces are Alexandrov
public theorem cert69d7786dd4d21697 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.LocallyFiniteSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.LocallyFiniteSpace.alexandrov
-- locally-half-line-markov-menger-implies-sigma-compact: A space that is locally a Euclidean half-line and Markov Menger is σ-compact
public theorem cert9ea2eb25db68191f (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) (h2 : TopologyByExample.CoverGames.Wins .point .fin .current X) :
    SigmaCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T303 _ _ h1 h2 hn)
-- locally-hausdorff-implies-quasi-sober: Locally Hausdorff spaces are quasi-sober
public theorem certef7e58a72a96c223 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.LocallyHausdorffSpace X] :
    QuasiSober X :=
    TopologyByExample.LocallyHausdorffSpace.quasiSober
-- locally-injective-final-locally-arc-connected: Local arc connectedness for final topologies given by locally injective maps
noncomputable example := @TopologyByExample.locallyArcConnectedSpace_of_final
assert_standard_axioms TopologyByExample.locallyArcConnectedSpace_of_final
-- locally-metrizable-implies-first-countable: Locally metrizable spaces are first countable
public theorem cert61bbc5ae104ec25c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.LocallyMetrizableSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.LocallyMetrizableSpace.first_countable
-- locally-n-euclidean-half-space-markov-rothberger-implies-polish: A space that is locally an $n$-dimensional Euclidean half-space and Markov Rothberger is Polish
public theorem cert49260b611934171c (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T761 _ _ h1 h2 hn)
-- locally-n-euclidean-half-space-markov-rothberger-implies-second-countable: A space that is locally an $n$-dimensional Euclidean half-space and Markov Rothberger is second countable
public theorem cert57c1f09f5a2c475d (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    SecondCountableTopology X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T742 _ _ h1 h2 hn)
-- locally-n-euclidean-half-space-markov-rothberger-implies-semiregular: A space that is locally an $n$-dimensional Euclidean half-space and Markov Rothberger is semiregular
public theorem certa3dac30d4781fa99 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.SemiregularSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T514 _ _ h1 h2 hn)
-- locally-n-euclidean-half-space-ultraparacompact-implies-totally-separated: A space that is locally an $n$-dimensional Euclidean half-space and ultraparacompact is totally separated
public theorem cert19b455cf79852b17 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) [_inst1 : TopologyByExample.UltraparacompactSpace X] :
    TotallySeparatedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T350 _ _ h1 hn inferInstance)
-- locally-n-euclidean-markov-k-rothberger-implies-k-omega-1-space: A space that is locally $n$-Euclidean and Markov k-Rothberger is a $k_{\omega,1}$-space
public theorem certd5b609dd1d49f16d (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) (h2 : TopologyByExample.CoverGames.Wins .compact .one .current X) :
    TopologyByExample.CompactTests.KOmega false X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T863 _ _ hn h1 h2)
-- locally-n-euclidean-scattered-implies-b-space: A space that is locally $n$-Euclidean and scattered is a $B$-space
public theorem cert45d1f105943f438d (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) [_inst1 : TopologyByExample.ScatteredSpace X] :
    TopologyByExample.BSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T481 _ _ hn h1 inferInstance)
-- locally-n-euclidean-strategically-rothberger-implies-totally-path-disconnected: A space that is locally $n$-Euclidean and strategically Rothberger is totally path disconnected
public theorem cert7c307a3c30e72017 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) (h2 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T788 _ _ h1 h2 hn)
-- locally-one-euclidean-implies-locally-n-euclidean: Locally 1-Euclidean spaces are locally n-Euclidean
public theorem cert53e4f56a651ea1e1 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X ℝ) :
    TopologyByExample.LocalModels.Fixed false X :=
    TopologyByExample.LocalModels.real_fixed h1
-- locally-one-euclidean-menger-implies-sigma-compact: A space that is locally 1-Euclidean and Menger is σ-compact
public theorem cert6efcb819ec5c2297 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X ℝ) (h2 : TopologyByExample.CoverGames.Wins .point .fin .sequence X) :
    SigmaCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T605 _ _ h1 h2 hn)
-- locally-path-connected-implies-open-path-components: Locally path connected spaces have open path components
public theorem cert52651768aa633fa1 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : LocallyPathConnectedSpace X] :
    TopologyByExample.LocalHomotopy.OpenPathComponents (X) :=
    TopologyByExample.LocalHomotopy.paths_of_local
-- locally-pseudometrizable-p-space-implies-ultranormal: A space that is locally pseudometrizable and a P-space is ultranormal
public theorem certd8e0b33b86f075f1 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.LocallyPseudoMetrizableSpace X] [_inst2 : TopologyByExample.PSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T844 _ _ inferInstance inferInstance hn)
-- locally-pseudometrizable-weakly-locally-compact-implies-baire: Weakly locally compact locally pseudometrizable spaces are Baire spaces
public theorem cert0a506f9910502209 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.LocallyPseudoMetrizableSpace X] [_inst2 : WeaklyLocallyCompactSpace X] :
    BaireSpace X :=
    TopologyByExample.SatK.baireSpace_of_locallyPseudoMetrizable
-- locally-relatively-compact-ultraconnected-implies-compact: Every locally relatively compact ultraconnected space is compact
public theorem cert49410c13858d61ef (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.LocallyRelativelyCompactSpace X] [_inst2 : TopologyByExample.UltraconnectedSpace X] :
    CompactSpace X :=
    TopologyByExample.SizeThreeGapResolutions.compactSpace_of_locallyRelativelyCompact_ultraconnected
-- lower-set-completely-normal: A lower set topology on a linear order is completely normal
noncomputable example := @Topology.IsLowerSet.completelyNormalSpace
assert_standard_axioms Topology.IsLowerSet.completelyNormalSpace
-- lower-set-normal: A lower set topology on an upward directed preorder is normal
noncomputable example := @Topology.IsLowerSet.normalSpace
assert_standard_axioms Topology.IsLowerSet.normalSpace
-- markov-k-menger-implies-strategically-k-menger: Markov k-Menger spaces are strategically k-Menger
public theorem cert22e4dca3511125ef (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .current X) :
    TopologyByExample.CoverGames.Wins .compact .fin .history X :=
    TopologyByExample.CoverGames.Wins.strategic h1
-- markov-k-rothberger-implies-hemicompact: A space that is Markov k-Rothberger is hemicompact
public theorem cert06385619aad3fb7d (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .current X) :
    TopologyByExample.CompactTests.Hemicompact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k1_2 _ _ h1 hn)
-- markov-menger-implies-2-markov-menger: Markov Menger spaces are 2-Markov Menger
public theorem cert32a267bed1664a30 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .current X) :
    TopologyByExample.CoverGames.Wins .point .fin .two X :=
    TopologyByExample.CoverGames.Wins.two h1
-- menger-not-hurewicz-real-example: A Menger non-Hurewicz real set of size d
noncomputable example := @TopologyByExample.ScaleSets.exists_real_menger_not_hurewicz_cardinal_d
assert_standard_axioms TopologyByExample.ScaleSets.exists_real_menger_not_hurewicz_cardinal_d
-- menger-submetrizable-implies-not-cardinality-2-to-c: A space that is Menger and submetrizable does not have cardinality equal to $2^{\mathfrak c}$
public theorem cert4b8b08ce49737f54 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .sequence X) [_inst1 : TopologyByExample.SubmetrizableSpace X] :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T450 _ _ hn h1 inferInstance)
-- menger-totally-separated-implies-van-douwen-d-space: A space that is Menger and totally separated is a D-space in the sense of van Douwen
public theorem cert21562db7425bd89d (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .sequence X) [_inst1 : TotallySeparatedSpace X] :
    TopologyByExample.VanDouwenDSpace (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T678 _ _ h1 inferInstance hn)
-- metacompact-countably-compact-implies-compact: Metacompact countably compact spaces are compact
public theorem certc3aee5e4ed06cabc (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.MetacompactSpace X] [_inst2 : CountablyCompactSpace X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_metacompactSpace_of_countablyCompactSpace
-- metric-products-paracompactness-criterion: Paracompactness of products of metrizable spaces
noncomputable example := @TopologyByExample.paracompactSpace_pi_iff_countable_noncompact
assert_standard_axioms TopologyByExample.paracompactSpace_pi_iff_countable_noncompact
-- metrizable-implies-first-countable: Metrizable spaces are first countable
public theorem cert116b9a1e38d6c9b3 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.MetrizableSpace X] :
    FirstCountableTopology X :=
    inferInstance
-- metrizable-implies-monotonically-normal: Metrizable spaces are monotonically normal
public theorem certeefb49217b7f71b7 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.MonotonicallyNormalSpace X :=
    TopologyByExample.monotoneNormal_of_metrizable
-- metrizable-implies-perfectly-normal: Metrizable spaces are perfectly normal
public theorem certce7eedf014c92b27 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.MetrizableSpace X] :
    PerfectlyNormalSpace X :=
    inferInstance
-- metrizable-implies-regular: Metrizable spaces are regular
public theorem certd0ec8ef8b35a8039 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.MetrizableSpace X] :
    RegularSpace X :=
    inferInstance
-- metrizable-implies-sigma-locally-finite-base: Metrizable spaces have sigma-locally finite bases
public theorem certa178e4cffe0546b5 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
    TopologyByExample.sigmaLocallyFiniteBase_of_metrizableSpace
-- monotonically-normal-omega-rothberger-implies-fully-t4: A space that is monotonically normal and ω-Rothberger is fully T₄
public theorem certc86725c243a72cc1 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.MonotonicallyNormalSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.FullyT4Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T804 _ _ hn inferInstance h2)
-- monotonically-normal-omega-rothberger-implies-totally-path-disconnected: A space that is monotonically normal and ω-Rothberger is totally path disconnected
public theorem cert9c88aedae8906ba3 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.MonotonicallyNormalSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T625 _ _ inferInstance h2 hn)
-- nested-subcontinua-paths-constant: Nested subcontinua force paths to be constant
noncomputable example := @TopologyByExample.HasNestedSubcontinua.totallyPathDisconnectedSpace
assert_standard_axioms TopologyByExample.HasNestedSubcontinua.totallyPathDisconnectedSpace
-- no-circle-connected-sets-contain-arcs: Connected subsets contain their endpoint arcs
noncomputable example := @TopologyByExample.NoSimpleClosedCurve.arc_subset_of_isPreconnected
assert_standard_axioms TopologyByExample.NoSimpleClosedCurve.arc_subset_of_isPreconnected
-- noetherian-d-space-first-countable-implies-countable: First-countable Noetherian $d$-spaces are countable
public theorem cert107911079f0444cd (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.NoetherianSpace X] [_inst2 : TopologyByExample.DSpace X] [_inst3 : FirstCountableTopology X] :
    Countable X :=
    TopologyByExample.HarvestedImplications.countable_of_noetherian_dSpace_firstCountable
-- noetherian-implies-compact-open-basis: Noetherian spaces have a basis of compact open sets
public theorem cert6e2ecac7b3e7d718 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.NoetherianSpace X] :
    PrespectralSpace X :=
    inferInstance
-- noetherian-implies-hereditarily-paracompact: Noetherian spaces are hereditarily paracompact
public theorem cert507f814f0aa00a8b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.hereditarilyParacompactSpace_of_noetherianSpace
-- noetherian-semiregular-implies-finitely-many-open-sets: Noetherian semiregular spaces have finitely many open sets
public theorem cert7a878509a2a5efe0 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.NoetherianSpace X] [_inst2 : TopologyByExample.SemiregularSpace X] :
    Finite (TopologicalSpace.Opens X) :=
    TopologicalSpace.NoetherianSpace.finite_opens_of_semiregularSpace
-- noetherian-unique-sequential-limits-implies-finite: Noetherian spaces with unique sequential limits are finite
public theorem cert300733fb451bace0 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.NoetherianSpace X] [_inst2 : TopologyByExample.UniqueSequentialLimitsSpace X] :
    Finite X :=
    TopologyByExample.NoetherianValues.finite
-- nonempty-subsingleton-implies-fixed-point-property: Every one-point space has the fixed-point property
public theorem cert91cdd9097db641b1 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Subsingleton X] [_inst2 : Nonempty X] :
    TopologyByExample.FixedPointProperty X :=
    TopologyByExample.PolishSpaces.nonempty_subsingleton_fixedPointProperty
-- nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero: Nonempty totally path disconnected spaces cannot have vanishing Euler characteristic
public theorem certf0ad87fa0464e2bd (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.TotallyPathDisconnectedSpace X] [_inst2 : Nonempty X] :
    ¬(TopologyByExample.EulerCharacteristicZeroSpace X) :=
    TopologyByExample.TotallyPathDisconnectedSpace.not_eulerCharacteristicZeroSpace
-- nonempty-unique-path-class-implies-simply-connected: A nonempty space with a unique path class for each pair of points is simply connected
public theorem certadb5d4a4b1bfb95a (X : Type u) [_inst0 : TopologicalSpace X] (h1 : IsEmpty X ∨ SimplyConnectedSpace X) (h2 : ¬(IsEmpty X)) :
    SimplyConnectedSpace X :=
    TopologyByExample.simplyConnectedSpace_of_uniquePathClass h1 h2
-- normal-gdelta-space-implies-perfectly-normal: Normal $G_\delta$ spaces are perfectly normal
public theorem certcd5b2f38d3fd480b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : NormalSpace X] [_inst2 : TopologyByExample.GDeltaSpace X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.GDeltaSpace.perfectlyNormal
-- normal-hausdorff-not-countably-paracompact-implies-dowker: Every normal Hausdorff space failing countable paracompactness is a Dowker space
public theorem cert8137f5f9f81e1c39 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : NormalSpace X ∧ T2Space X) (h2 : ¬(TopologyByExample.CountablyParacompactSpace X)) :
    TopologyByExample.DowkerSpace (X) :=
    TopologyByExample.DowkerSpace.of_normal h1 h2
-- normal-hausdorff-p-space-implies-ultranormal: A space that is normal Hausdorff and a P-space is ultranormal
public theorem certe4b70a1be603a195 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : NormalSpace X ∧ T2Space X) [_inst1 : TopologyByExample.PSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T318 _ _ h1 inferInstance hn)
-- normal-paracompact-implies-shrinking: Normal paracompact spaces are shrinking
public theorem certc4ae23381fa77451 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : NormalSpace X] [_inst2 : ParacompactSpace X] :
    TopologyByExample.ShrinkingSpace X :=
    TopologyByExample.shrinking_of_normal_paracompact
-- normal-product-convergent-sequence: A convergent sequence in a normal product forces countable paracompactness
noncomputable example := @TopologyByExample.countablyParacompactSpace_of_normalSpace_prod_of_tendsto
assert_standard_axioms TopologyByExample.countablyParacompactSpace_of_normalSpace_prod_of_tendsto
-- normal-products-countably-compact-factors: The countable compactness obstruction for normal products
noncomputable example := @TopologyByExample.countable_non_countablyCompact_factors_of_normal_pi
assert_standard_axioms TopologyByExample.countable_non_countablyCompact_factors_of_normal_pi
-- normal-strongly-connected-implies-ultranormal: Normal strongly connected spaces are ultranormal
public theorem cert2df8b9f838f4774b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : NormalSpace X] [_inst2 : TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.UltranormalSpace X :=
    TopologyByExample.SatM.ultranormalSpace_of_normal_stronglyConnected
-- not-cardinality-c-topological-manifold-with-boundary-implies-strongly-locally-homogeneous: A space that does not have cardinality equal to $\mathfrak{c}$ and is a topological manifold with boundary is strongly locally homogeneous
public theorem certefa4183961992b93 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ¬(Cardinal.mk X = Cardinal.continuum)) (h2 : TopologyByExample.LocalModels.Manifold true X) :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T002 _ _ h1 hn h2)
-- not-ch-cardinality-aleph-one-regular-hausdorff-implies-finite-fundamental-group: Under failure of CH, a space that has cardinality equal to $\aleph_1$ and is regular Hausdorff has a finite fundamental group
public theorem cert7d82aeb9105de0d9 (a1 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (X : Type u) [_inst0 : TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph 1) (h2 : RegularSpace X ∧ T2Space X) :
    TopologyByExample.FiniteFundamentalGroupSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T012 _ _ a1 h1 hn h2)
-- not-ch-cardinality-aleph-one-t2-implies-torsion-free-fundamental-group: Under failure of CH, a space that has cardinality equal to $\aleph_1$ and is Hausdorff has a torsion-free fundamental group
public theorem certf3cecad1498d3a77 (a1 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (X : Type u) [_inst0 : TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph 1) [_inst1 : T2Space X] :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T009 _ _ a1 h1 inferInstance hn)
-- not-ch-cardinality-aleph-one-t2-implies-trivial-first-homology: Under failure of CH, a space that has cardinality equal to $\aleph_1$ and is Hausdorff has trivial first homology
public theorem cert5173583fb9b54f35 (a1 : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) (X : Type u) [_inst0 : TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph 1) [_inst1 : T2Space X] :
    TopologyByExample.TrivialFirstHomologySpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T011 _ _ a1 h1 inferInstance hn)
-- not-d-space-not-dispersion-free-implies-locally-contractible: A space that is not a $d$-space and has a dispersion point is locally contractible
public theorem cert6d8e424308f0a9d2 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ¬(TopologyByExample.DSpace X)) (h2 : ¬(¬ TopologyByExample.HasDispersionPoint X)) :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T096 _ _ h1 h2 hn)
-- not-dispersion-free-k-omega-3-space-implies-locally-contractible: A space that has a dispersion point and is a $k_{\omega,3}$-space is locally contractible
public theorem cert75ce1a592a5e85f1 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ¬(¬ TopologyByExample.HasDispersionPoint X)) (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T753 _ _ h1 h2 hn)
-- not-has-closed-point-van-douwen-d-space-implies-lc-one: A space that has no closed point and is a D-space in the sense of van Douwen is $LC^1$
public theorem certe80260b54bb13071 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ¬(TopologyByExample.HasClosedPoint X)) (h2 : TopologyByExample.VanDouwenDSpace (X)) :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T696 _ _ h1 hn h2)
-- not-has-nontrivial-convergent-sequence-sequentially-compact-implies-k-menger: A space that has no nontrivial convergent sequence and is sequentially compact is k-Menger
public theorem cert70fc2a77d045d3a5 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) [_inst1 : SeqCompactSpace X] :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T613 _ _ h1 hn inferInstance)
-- not-omega-rothberger-uniquely-homogeneous-implies-t0: A space that is not ω-Rothberger and is uniquely homogeneous is T₀
public theorem cert7b2a3f7c6323580e (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X)) [_inst1 : TopologyByExample.UniquelyHomogeneousSpace X] :
    T0Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T324 _ _ h1 hn inferInstance)
-- not-separable-implies-countable-dense-homogeneous: Non-separable spaces are vacuously countable dense homogeneous
public theorem cert99bcf813b5349ec9 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ¬(TopologicalSpace.SeparableSpace X)) :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    TopologyByExample.not_separable_countableDenseHomogeneous h1
-- not-t1-biconnected-not-dispersion-locally-connected-implies-finite: Non-T₁ biconnected locally connected spaces without a dispersion point are finite
public theorem cert5ea92dcd678b9b92 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ¬(T1Space X)) [_inst1 : TopologyByExample.BiconnectedSpace X] (h3 : ¬(TopologyByExample.HasDispersionPoint X)) [_inst2 : LocallyConnectedSpace X] :
    Finite X :=
    TopologyByExample.finite_of_not_t1_biconnected_not_dispersion_locallyConnected h1 h3
-- not-t1-biconnected-not-dispersion-path-connected-implies-finite: Non-T₁ biconnected path-connected spaces without a dispersion point are finite
public theorem certbc5a27f631616aa8 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ¬(T1Space X)) [_inst1 : TopologyByExample.BiconnectedSpace X] (h3 : ¬(TopologyByExample.HasDispersionPoint X)) [_inst2 : TopologyByExample.PathPreconnectedSpace X] :
    Finite X :=
    TopologyByExample.finite_of_not_t1_biconnected_not_dispersion_pathConnected h1 h3
-- omega-bounded-implies-countably-compact: ω-bounded spaces are countably compact
public theorem cert129c9d1b783a0613 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    CountablyCompactSpace X :=
    TopologyByExample.countablyCompactSpace_of_omegaBounded h1
-- omega-bounded-sigma-locally-finite-base-implies-k-lindelof: A space that is ω-bounded and has a σ-locally finite base is k-Lindelöf
public theorem cert3a73c1493fc206bd (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ∀ s : Set X, s.Countable → IsCompact (closure s)) [_inst1 : TopologyByExample.SigmaLocallyFiniteBase X] :
    TopologyByExample.CoverGames.CountableSubcover .compact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T337 _ _ hn h1 inferInstance)
-- omega-menger-implies-omega-lindelof: ω-Menger spaces are ω-Lindelöf
public theorem cert97bcac0ca88e8c3e (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .fin .sequence X) :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    TopologyByExample.CoverGames.Wins.countable h1
-- one-point-compactification-abelian-homeomorphism-group: Commutativity of the homeomorphism group descends from the one-point compactification
public theorem cert56ad69f0f0ec0dca (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.AbelianHomeomorphismGroup (OnePoint X)) → (TopologyByExample.AbelianHomeomorphismGroup X)) :=
    (TopologyByExample.HomeoGroups.onePointExtension X).abelian
-- one-point-compactification-almost-discrete: The one-point compactification of an infinite discrete space is almost discrete
public theorem cert195a46de664bb17d (X : Type u) [_inst0 : TopologicalSpace X] :
    ((DiscreteTopology X) → (Finite X) ∨ (TopologyByExample.AlmostDiscreteSpace (OnePoint X))) :=
    fun hd ↦ or_iff_not_imp_left.mpr (TopologyByExample.OnePointActions.almostDiscrete hd)
-- one-point-compactification-alpha-4-reflects: One-point compactification reflects $\alpha_{4}$
public theorem certe407c5827d34117d (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.Alpha.Space .four (OnePoint X)) → (TopologyByExample.Alpha.Space .four X)) :=
    fun h ↦ let _ := h; TopologyByExample.Alpha.onePoint
-- one-point-compactification-completely-normal: If a one-point compactification is completely normal, so is the space
public theorem certb9e6084b65c1dde8 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((CompletelyNormalSpace (OnePoint X)) → (CompletelyNormalSpace X)) :=
    fun _ ↦ TopologyByExample.completelyNormalSpace_of_onePoint
-- one-point-compactification-countable-pi-weight: One-point compactification preserves countable $\pi$-weight
public theorem certf35c2f4042875864 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.CountablePiWeight X) → (TopologyByExample.CountablePiWeight (OnePoint X))) :=
    TopologyByExample.CountablePiWeight.opc
-- one-point-compactification-k2-hausdorff: The one-point compactification of a Hausdorff space is $k_2$-Hausdorff
public theorem cert25286bbc18e49129 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((T2Space X) → (TopologyByExample.CompactTests.KTwoHausdorff (OnePoint X))) :=
    fun h ↦ @TopologyByExample.SatL.kTwoHausdorff_onePoint X _ h
-- one-point-compactification-locally-path-connected: If a one-point compactification is locally path connected, so is the space
public theorem cert91c77f5c64f60a66 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((LocallyPathConnectedSpace (OnePoint X)) → (LocallyPathConnectedSpace X)) :=
    fun _ ↦ TopologyByExample.locallyPathConnectedSpace_of_onePoint
-- one-point-compactification-noetherian: The Noetherian property and one-point compactifications
public theorem cert03175a6be665ed6d (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologicalSpace.NoetherianSpace X) → (TopologicalSpace.NoetherianSpace (OnePoint X))) :=
    TopologyByExample.OnePointTransfers.noetherian_transfer
-- one-point-compactification-not-completely-normal: The one-point compactification of a space that is not normal is not completely normal
public theorem cert15bdaf9f3e3bf002 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((CompletelyNormalSpace (OnePoint X)) → (NormalSpace X)) :=
    fun h ↦ by_contra fun hn ↦ TopologyByExample.not_completelyNormalSpace_onePoint hn h
-- one-point-compactification-punctiform-and-emb: One-point compactifications reflect punctiformity and real-line embeddability
public theorem certd946d0a57040f95b (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.PunctiformSpace (OnePoint X)) → (TopologyByExample.PunctiformSpace X)) ∧ ((TopologyByExample.EmbeddableInRealLine (OnePoint X)) → (TopologyByExample.EmbeddableInRealLine X)) :=
    ⟨fun h ↦ by let := h; exact TopologyByExample.PolishSpaces.onePoint_punctiform_of_onePoint, fun h ↦ by let := h; exact TopologyByExample.PolishSpaces.onePoint_embeddableInRealLine_of_onePoint⟩
-- one-point-compactification-radial-reflection: One-point compactification reflects radiality
public theorem cert5fa95f7f6da281c3 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.RadialSpace (OnePoint X)) → (TopologyByExample.RadialSpace X)) :=
    fun _ ↦ TopologyByExample.CompactHausdorff.onePoint_radial_reflection
-- one-point-compactification-rigid: Rigidity descends from the one-point compactification
public theorem cert036617c0518fae57 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.RigidSpace (OnePoint X)) → (TopologyByExample.RigidSpace X)) :=
    (TopologyByExample.HomeoGroups.onePointExtension X).rigid
-- one-point-compactification-second-countable: If a one-point compactification is second countable, so is the space
public theorem cert7385267882cd0c3a (X : Type u) [_inst0 : TopologicalSpace X] :
    ((SecondCountableTopology (OnePoint X)) → (SecondCountableTopology X)) :=
    fun _ ↦ TopologyByExample.secondCountableTopology_of_onePoint
-- one-point-compactification-separable: A one-point compactification is separable iff the space is
public theorem cert09fe68bf620b6967 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace (OnePoint X)) ↔ (TopologicalSpace.SeparableSpace X) :=
    TopologyByExample.separableSpace_onePoint_iff
-- one-point-compactification-sigma-compact-criterion: A T₁ space is σ-compact if the new point of its one-point compactification has a countable neighbourhood base
noncomputable example := @TopologyByExample.sigmaCompactSpace_of_isCountablyGenerated_nhds_infty
assert_standard_axioms TopologyByExample.sigmaCompactSpace_of_isCountablyGenerated_nhds_infty
-- one-point-compactification-t0: A one-point compactification is T₀ iff the space is
public theorem cert6db93e45defb46da (X : Type u) [_inst0 : TopologicalSpace X] :
    (T0Space (OnePoint X)) ↔ (T0Space X) :=
    TopologyByExample.t0Space_onePoint_iff
-- one-point-compactification-t1: A one-point compactification is T₁ iff the space is
public theorem certa03a874ad2984750 (X : Type u) [_inst0 : TopologicalSpace X] :
    (T1Space (OnePoint X)) ↔ (T1Space X) :=
    TopologyByExample.t1Space_onePoint_iff
-- one-point-compactification-totally-path-disconnected: A one-point compactification is totally path disconnected iff the space is
public theorem cert43df88089f6e0a32 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.TotallyPathDisconnectedSpace (OnePoint X)) ↔ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
    TopologyByExample.CoreOnePointTransfers.totallyPathDisconnectedSpace_onePoint_iff
-- one-point-compactification-weakly-infinite-dimensional: One-point compactifications preserve weak infinite-dimensionality
public theorem cert2d52655702244b10 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((T2Space X) → (WeaklyLocallyCompactSpace X) → (TopologyByExample.WeaklyInfiniteDimensionalSpace X) → (TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint X))) :=
    fun ht2 hlc hwid ↦ by let := ht2; let := hlc; let := hwid; exact TopologyByExample.PolishSpaces.onePoint_weaklyInfiniteDimensional
-- one-point-compactification-well-order: The one-point compactification of a well-ordered space is the order with a greatest element added
noncomputable example := @TopologyByExample.exists_onePoint_homeomorph_withTop_of_wellFoundedLT
assert_standard_axioms TopologyByExample.exists_onePoint_homeomorph_withTop_of_wellFoundedLT
-- open-components-totally-separated-implies-not-dowker: A space that has open components and is totally separated is not a Dowker space
public theorem cert419d1b2ea941daea (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenComponents (X)) [_inst1 : TotallySeparatedSpace X] :
    ¬(TopologyByExample.DowkerSpace (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T870 _ _ hn h1 inferInstance)
-- open-countably-metacompact-countably-compact-complement: An open countably metacompact part with countably compact complement
noncomputable example := @TopologyByExample.countablyMetacompactSpace_of_open_of_countablyCompact_compl
assert_standard_axioms TopologyByExample.countablyMetacompactSpace_of_open_of_countablyCompact_compl
-- open-extension-almost-discrete: Almost discrete open extensions
public theorem cert78abd57f5e5b7721 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Nonempty X] :
    ((TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension X)) → (DiscreteTopology X)) ∧ ((DiscreteTopology X) → (TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension X))) :=
    ⟨TopologyByExample.OpenExtension.almost_iff.mp, TopologyByExample.OpenExtension.almost_iff.mpr⟩
-- open-extension-arc-connected: The open extension of a nontrivial arc connected space is arc connected
public theorem cert8ab6f836b5e6c77c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Nontrivial X] :
    ((TopologyByExample.ArcConnectedSpace X) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension X))) :=
    fun _ ↦ TopologyByExample.OpenExtension.arcConnectedSpace
-- open-extension-baire: An open extension is Baire iff the space is
public theorem certe3fa3db29cd81b2f (X : Type u) [_inst0 : TopologicalSpace X] :
    (BaireSpace (TopologyByExample.OpenExtension X)) ↔ (BaireSpace X) :=
    TopologyByExample.OpenExtension.baireSpace_iff
-- open-extension-contains-beta-nat: An open extension preserves containing a copy of βℕ
public theorem cert4fd93dd8081bc122 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.ContainsBetaNat X) → (TopologyByExample.ContainsBetaNat (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.openExtension_containsBetaNat
-- open-extension-core-compact: An open extension is core-compact iff the space is
public theorem cert6c39cecef3d5310f (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.CoreCompactSpace X) :=
    TopologyByExample.OpenExtension.coreCompactSpace_iff
-- open-extension-countably-compact: An open extension is countably compact
public theorem certc6440fffd770c201 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((CountablyCompactSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.countablyCompactSpace
-- open-extension-d-space: An open extension is $d$-space iff the space is
public theorem certbbe9ecc886a3d559 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.DSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.DSpace X) :=
    TopologyByExample.OpenExtension.dSpace_iff
-- open-extension-finite-cantor-bendixson-rank: Finite Cantor–Bendixson rank and open extensions
public theorem certef4162cba3c6101e (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.FiniteCantorBendixsonRankSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.FiniteCantorBendixsonRankSpace X) :=
    TopologyByExample.OpenExtension.rank_transfer
-- open-extension-finite-homeo: An open extension has a finite homeomorphism group iff the space does
public theorem cert489330305fbe7ede (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.FiniteHomeomorphismGroup X) :=
    TopologyByExample.HomeoGroups.openExtension_finiteHomeo_iff
-- open-extension-first-countable: An open extension is first countable iff the space is
public theorem cert9a0d1356c479d6ed (X : Type u) [_inst0 : TopologicalSpace X] :
    (FirstCountableTopology (TopologyByExample.OpenExtension X)) ↔ (FirstCountableTopology X) :=
    TopologyByExample.OpenExtension.firstCountableTopology_iff
-- open-extension-fixed-point-property: Fixed points of continuous self-maps of open extensions
public theorem cert29b36b89a5a4e62d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.FixedPointProperty X] :
    TopologyByExample.FixedPointProperty (TopologyByExample.OpenExtension X) :=
    TopologyByExample.OpenExtension.fixed_of_fpp
-- open-extension-h-space: Every open extension admits an H-space structure
public theorem cert59b1de308a47b1a5 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.openExtension_admitsHSpace
-- open-extension-has-isolated-point: Isolated points and open extensions
public theorem cert4e8684169304c36f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Nonempty X] :
    (TopologyByExample.HasIsolatedPoint (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.HasIsolatedPoint X) :=
    TopologyByExample.OpenExtension.isolated_iff
-- open-extension-hyperconnected: An open extension is hyperconnected iff the space is
public theorem cert52a1ad13c9dfc711 (X : Type u) [_inst0 : TopologicalSpace X] :
    (PreirreducibleSpace (TopologyByExample.OpenExtension X)) ↔ (PreirreducibleSpace X) :=
    TopologyByExample.OpenExtension.preirreducibleSpace_iff
-- open-extension-locally-relatively-compact: An open extension is locally relatively compact
public theorem certd99e3e50d203497b (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.LocallyRelativelyCompactSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.locallyRelativelyCompactSpace
-- open-extension-noetherian: An open extension is Noetherian iff the space is
public theorem certa9debeec93cd6d22 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension X)) ↔ (TopologicalSpace.NoetherianSpace X) :=
    TopologyByExample.OpenExtension.noetherianSpace_iff
-- open-extension-not-arc-connected-of-totally-path-disconnected: The open extension of a totally path-disconnected space is not arc connected
public theorem cert9528f70a0fff53f5 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Nonempty X] :
    ((TopologyByExample.TotallyPathDisconnectedSpace X) → (TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension X)) → False) :=
    fun _ ↦ TopologyByExample.OpenExtension.not_arcConnectedSpace_of_totallyPathDisconnectedSpace
-- open-extension-not-completely-regular: The open extension of a nonempty space is not completely regular
public theorem certa5252af0330b93db (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Nonempty X] :
    ((CompletelyRegularSpace (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_completelyRegularSpace
-- open-extension-not-open-orbits: Open extensions of nonempty spaces do not have open orbits
public theorem certf2d4a08f72b115f8 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Nonempty X] :
    ((TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension X)) → False) ∧ ((TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension X)) → False) :=
    ⟨TopologyByExample.HomeoGroups.openExtension_not_openOrbits, TopologyByExample.HomeoGroups.openExtension_not_homogeneous⟩
-- open-extension-not-t2: The open extension of a nonempty space is not Hausdorff
public theorem cert611078081553eb5f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Nonempty X] :
    ((T2Space (TopologyByExample.OpenExtension X)) → False) :=
    TopologyByExample.OpenExtension.not_t2Space
-- open-extension-p-space: The P-space property and open extensions
public theorem cert1b2661c605c98b09 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.PSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.PSpace X) :=
    TopologyByExample.OpenExtension.pSpace_iff
-- open-extension-radial: Radiality and open extensions
public theorem cert5ca1dbbeb921c7eb (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.RadialSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.RadialSpace X) :=
    TopologyByExample.OpenExtension.radial_iff
-- open-extension-sigma-compact: An open extension is σ-compact
public theorem cert52af9de186b38320 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((SigmaCompactSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.sigmaCompactSpace
-- open-extension-sigma-locally-compact: An open extension is σ-locally compact
public theorem cert36df10c4c6613b6c (X : Type u) [_inst0 : TopologicalSpace X] :
    ((SigmaCompactSpace (TopologyByExample.OpenExtension X) ∧ WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.sigmaCompactSpace_and_weaklyLocallyCompactSpace
-- open-extension-sigma-locally-finite-base: An open extension has a σ-locally finite base iff the space is second countable
public theorem cert997bc6f56269903a (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.OpenExtension X)) → (SecondCountableTopology X)) ∧ ((SecondCountableTopology X) → (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.OpenExtension X))) :=
    ⟨TopologyByExample.OpenExtension.sigmaLocallyFiniteBase_iff.1, TopologyByExample.OpenExtension.sigmaLocallyFiniteBase_iff.2⟩
-- open-extension-strongly-connected: An open extension is strongly connected
public theorem certca5f2a46615cf12e (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension X))) :=
    TopologyByExample.OpenExtension.stronglyConnectedSpace
-- open-metacompact-compact-complement: An open metacompact part with compact complement
noncomputable example := @TopologyByExample.metacompactSpace_of_open_of_compact_compl
assert_standard_axioms TopologyByExample.metacompactSpace_of_open_of_compact_compl
-- open-orbits-connected-implies-homogeneous: Connected spaces with open homeomorphism orbits are homogeneous
public theorem cert651d08c030821459 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.OpenOrbitsSpace X] [_inst2 : PreconnectedSpace X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.HomeoGroups.openOrbits_connected_homogeneous
-- open-orbits-weakly-contractible-implies-finitely-many-orbits: A space that has open homeomorphism orbits and is weakly contractible has finitely many homeomorphism orbits
public theorem certf16c8a76335198f3 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.OpenOrbitsSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T694 _ _ hn inferInstance h2)
-- open-path-components-sequentially-discrete-implies-not-dowker: A space that has open path components and is sequentially discrete is not a Dowker space
public theorem cert96aa692e058ba8b5 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [_inst1 : TopologyByExample.SequentiallyDiscreteSpace X] :
    ¬(TopologyByExample.DowkerSpace (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T352 _ _ hn h1 inferInstance)
-- open-path-components-totally-path-disconnected-implies-alpha-3: A space that has open path components and is totally path disconnected is $\alpha_{3}$
public theorem certca34523e460558b1 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [_inst1 : TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.Alpha.Space .three X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T776 _ _ hn h1 inferInstance)
-- open-path-components-totally-separated-implies-compact-open-homeo-group: A space that has open path components and is totally separated has a compact-open topological homeomorphism group
public theorem cert8fa51565d6e7024f (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [_inst1 : TotallySeparatedSpace X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T215 _ _ hn h1 inferInstance)
-- open-path-components-totally-separated-implies-countable-dense-homogeneous: A space that has open path components and is totally separated is countable dense homogeneous
public theorem certee29d2eb10aaf545 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [_inst1 : TotallySeparatedSpace X] :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T566 _ _ hn h1 inferInstance)
-- open-path-components-totally-separated-implies-finitely-many-orbits: A space that has open path components and is totally separated has finitely many homeomorphism orbits
public theorem certd1c9979cb753e59b (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [_inst1 : TotallySeparatedSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T221 _ _ hn h1 inferInstance)
-- open-path-components-totally-separated-implies-not-almost-discrete: A space that has open path components and is totally separated is not almost discrete
public theorem certf9d6f36070458d89 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [_inst1 : TotallySeparatedSpace X] :
    ¬(TopologyByExample.AlmostDiscreteSpace X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T703 _ _ hn h1 inferInstance)
-- open-path-components-totally-separated-implies-regular-hausdorff: A space that has open path components and is totally separated is regular Hausdorff
public theorem certd2e6857e830d0b2e (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [_inst1 : TotallySeparatedSpace X] :
    RegularSpace X ∧ T2Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T330 _ _ h1 hn inferInstance)
-- open-path-components-totally-separated-implies-van-douwen-d-space: A space that has open path components and is totally separated is a D-space in the sense of van Douwen
public theorem certab3a981e4595692d (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [_inst1 : TotallySeparatedSpace X] :
    TopologyByExample.VanDouwenDSpace (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T679 _ _ h1 inferInstance hn)
-- open-sequentially-closed-set-traps-paths: A path cannot leave an open sequentially closed set
noncomputable example := @TopologyByExample.Joined.mem_of_isOpen_of_isSeqClosed
assert_standard_axioms TopologyByExample.Joined.mem_of_isOpen_of_isSeqClosed
-- open-subspace-countable-chain-condition: Open subspaces of spaces with the countable chain condition satisfy it
noncomputable example := @TopologyByExample.ccc_of_isOpenEmbedding
assert_standard_axioms TopologyByExample.ccc_of_isOpenEmbedding
-- order-interior-point-disconnects: Deleting a point between two others disconnects an ordered space
noncomputable example := @TopologyByExample.BookOrderTopology.not_isPreconnected_punctured
assert_standard_axioms TopologyByExample.BookOrderTopology.not_isPreconnected_punctured
-- order-refinement-character: Local character under order refinement
noncomputable example := @TopologyByExample.OrderRefinement.localCharacter_le
assert_standard_axioms TopologyByExample.OrderRefinement.localCharacter_le
-- p-eq-c-implies-tower-number-continuum: $\mathfrak{p} = \mathfrak{c}$ implies $\mathfrak{t} = \mathfrak{c}$
noncomputable example := @TopologyByExample.CardinalCharacteristics.towerNumber_eq_continuum_of_p_eq_c
assert_standard_axioms TopologyByExample.CardinalCharacteristics.towerNumber_eq_continuum_of_p_eq_c
-- p-space-connected-strongly-connected: Connected P-spaces are strongly connected
public theorem cert8feace28f25d2ce3 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.PSpace X] [_inst2 : PreconnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.PSpace.stronglyConnectedSpace
-- p-space-countable-discrete: Countable T1 P-spaces are discrete
public theorem cert67452f921e5df2b2 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.PSpace X] [_inst2 : Countable X] [_inst3 : T1Space X] :
    DiscreteTopology X :=
    TopologyByExample.PSpace.discreteTopology_of_countable
-- p-space-disjoint-unions: Disjoint unions of P-spaces are P-spaces
noncomputable example := @TopologyByExample.PSpace.sigma
assert_standard_axioms TopologyByExample.PSpace.sigma
-- p-space-finite-products: Finite products of P-spaces are P-spaces
noncomputable example := @TopologyByExample.PSpace.pi
assert_standard_axioms TopologyByExample.PSpace.pi
-- p-space-functionally-hausdorff-totally-separated: Functionally Hausdorff P-spaces are totally separated
public theorem cert8d51c89f38311a11 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.PSpace X] [_inst2 : TopologyByExample.FunctionallyHausdorffSpace X] :
    TotallySeparatedSpace X :=
    TopologyByExample.PSpace.totallySeparatedSpace
-- p-space-lindelof-normal: Hausdorff Lindelöf P-spaces are normal
public theorem cert14908307199104a7 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.PSpace X] [_inst2 : T2Space X] [_inst3 : LindelofSpace X] :
    NormalSpace X :=
    TopologyByExample.PSpace.normalSpace_of_lindelofSpace
-- p-space-lindelof-subsets-closed: Lindelöf subsets of Hausdorff P-spaces are closed
noncomputable example := @TopologyByExample.PSpace.isClosed_of_isLindelof
assert_standard_axioms TopologyByExample.PSpace.isClosed_of_isLindelof
-- p-space-subspace: Subspaces of P-spaces are P-spaces
noncomputable example := @TopologyByExample.PSpace.subtype
assert_standard_axioms TopologyByExample.PSpace.subtype
-- para-lindelof-prod-discrete-right: A product with a discrete second factor preserves para-Lindelöf spaces
public theorem cert1b6c1bbff94c44d5 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.ParaLindelofSpace X) → (DiscreteTopology Y) → (TopologyByExample.ParaLindelofSpace (X × Y))) :=
    fun h h' ↦ by let := h; let := h'; exact TopologyByExample.para_prod
-- paracompact-compact-parameter: Paracompactness from a compact parameter space
noncomputable example := @TopologyByExample.paracompact_of_compact_parameter
assert_standard_axioms TopologyByExample.paracompact_of_compact_parameter
-- paracompact-hyperconnected-implies-compact: Paracompact hyperconnected spaces are compact
public theorem cert9d22d3a8c8bc5e54 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : ParacompactSpace X] [_inst2 : PreirreducibleSpace X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_paracompact_hyperconnected
-- paracompact-implies-metacompact: Paracompact implies metacompact
public theorem certc211f9d947e169e4 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : ParacompactSpace X] :
    TopologyByExample.MetacompactSpace X :=
    inferInstance
-- paracompact-point-closures-compact: Point closures in paracompact spaces are compact
noncomputable example := @TopologyByExample.compact_point_closure_of_paracompact
assert_standard_axioms TopologyByExample.compact_point_closure_of_paracompact
-- paracompact-regular-implies-normal: Paracompact regular spaces are normal
public theorem certd1c36c5a043b1432 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : ParacompactSpace X] [_inst2 : RegularSpace X] :
    NormalSpace X :=
    TopologyByExample.normalSpace_of_paracompactSpace_of_regularSpace
-- paracompact-t2-implies-normal: Paracompact Hausdorff spaces are normal
public theorem cert5c656ba24d9adccf (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : ParacompactSpace X] [_inst2 : T2Space X] :
    NormalSpace X :=
    TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space
-- paracompact-t2-scattered-implies-zero-dimensional: Paracompact Hausdorff scattered spaces are zero-dimensional
public theorem cert6c92083821506e0d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : ParacompactSpace X] [_inst2 : T2Space X] [_inst3 : TopologyByExample.ScatteredSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensionalSpace_of_paracompactSpace_of_t2Space_of_scatteredSpace
-- paracompact-weakly-locally-compact-implies-strongly-paracompact: Paracompact weakly locally compact spaces are strongly paracompact
public theorem cert673ebf4c4a9a8518 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : ParacompactSpace X] [_inst2 : WeaklyLocallyCompactSpace X] :
    TopologyByExample.StronglyParacompactSpace X :=
    TopologyByExample.strong_of_paracompact
-- partition-topology-implies-alexandrov: Partition spaces are Alexandrov
public theorem cert5943ac5cc8e65026 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.PartitionTopologySpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.PartitionTopologySpace.alexandrov
-- partition-topology-open-sets: Open sets in a partition topology are the saturated sets
noncomputable example := @TopologyByExample.PartitionTopology.isOpen_quotient_iff
assert_standard_axioms TopologyByExample.PartitionTopology.isOpen_quotient_iff
-- path-dispersion-not-hyperconnected-implies-ultraconnected: Path-connected spaces with dispersion points that are not hyperconnected are ultraconnected
public theorem certf3366daa6675669c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.PathPreconnectedSpace X] [_inst2 : TopologyByExample.HasDispersionPoint X] (h3 : ¬(PreirreducibleSpace X)) :
    TopologyByExample.UltraconnectedSpace X :=
    TopologyByExample.ultraconnectedSpace_of_path_dispersion_not_preirreducible h3
-- pathless-cone-functionally-hausdorff: Uniform cones with lexicographic height and functional Hausdorffness
public theorem certdbb6832a55575ff3 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.FunctionallyHausdorffSpace X) → (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.PathlessCone X))) ∧ ((TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.PathlessCone X)) → (TopologyByExample.FunctionallyHausdorffSpace X)) :=
    ⟨fun _ ↦ TopologyByExample.PathlessCone.functionallyHausdorffSpace, fun _ ↦ TopologyByExample.PathlessCone.functionallyHausdorffSpace_of⟩
-- pathless-cone-not-countable-chain-condition: A lexicographic cone over a nonempty space fails the countable chain condition
public theorem cert04679951bc752506 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Nonempty X] :
    ((∀ S : Set (Set (TopologyByExample.PathlessCone X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → False) :=
    TopologyByExample.PathlessCone.not_countableChainCondition
-- pathless-cone-paracompact: Uniform cones with lexicographic height and paracompactness
public theorem certfaf2f6592a474a68 (X : Type u) [_inst0 : TopologicalSpace X] :
    (ParacompactSpace (TopologyByExample.PathlessCone X)) ↔ (ParacompactSpace X) :=
    TopologyByExample.PathlessCone.paracompactSpace_iff
-- pathless-cone-pseudocompact-reflection: Pseudocompactness of a lexicographic cone passes to its original space
public theorem cert4fe1b76d05e86b44 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.PseudocompactSpace (TopologyByExample.PathlessCone X)) → (TopologyByExample.PseudocompactSpace X)) :=
    fun h ↦ by let := h; exact TopologyByExample.PathlessCone.pseudocompactSpace_of
-- peano-continua-arc-connected: Peano continua are arc connected
noncomputable example := @TopologyByExample.Peano.arcConnectedSpace
assert_standard_axioms TopologyByExample.Peano.arcConnectedSpace
-- perfect-complete-metric-cantor-injection: Cantor injection into a perfect complete metric set
noncomputable example := @Perfect.exists_nat_bool_injection
assert_standard_axioms Perfect.exists_nat_bool_injection
-- perfectly-normal-implies-completely-normal: Perfectly normal spaces are completely normal
public theorem certd15746385a1fbec7 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
    inferInstance
-- perfectly-normal-implies-gdelta-space: Perfectly normal spaces are $G_\delta$ spaces
public theorem cert9bd5cefa555270a1 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PerfectlyNormalSpace X] :
    TopologyByExample.GDeltaSpace X :=
    TopologyByExample.GDeltaSpace.of_perfectlyNormal
-- perfectly-normal-implies-r0: Perfectly normal spaces are R₀
public theorem cert6f39695f59a3a901 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : PerfectlyNormalSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_perfectlyNormalSpace
-- perfectly-normal-t1-implies-perfectly-normal: Every space that is perfectly normal T₁ is perfectly normal
public theorem certae3a609dcbf8b960 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : PerfectlyNormalSpace X ∧ T1Space X) :
    PerfectlyNormalSpace X :=
    TopologyByExample.PropertyCombinations.PerfectlyNormalT1.toPerfectlyNormal h1
-- pfa-implies-ma-aleph-one: The Proper Forcing Axiom implies Martin’s axiom at $\aleph_1$
noncomputable example := @TopologyByExample.SetTheory.martinsAxiomKappa_alephOne_of_pfa
assert_standard_axioms TopologyByExample.SetTheory.martinsAxiomKappa_alephOne_of_pfa
-- pfa-tower-anticompact: Countable tightness and sequential discreteness with KC square under PFA and the tower hypothesis
public theorem cert9c9fff24081be02a (a1 : TopologyByExample.SetTheory.PFA) (a2 : TopologyByExample.towerNumber = Cardinal.continuum) (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.KCSquare X] [_inst2 : TopologyByExample.CountablyTightSpace X] [_inst3 : TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.CompactHausdorff.anticompact_of_pfa_tower_kcSquare a1 a2
-- point-finite-generated-topology-alexandrov: A topology generated by a point-finite family is Alexandrov
noncomputable example := @TopologyByExample.alexandrovDiscrete_generateFrom
assert_standard_axioms TopologyByExample.alexandrovDiscrete_generateFrom
-- point-in-every-closure-hyperconnected: A space with a point whose closure is the whole space is hyperconnected
noncomputable example := @TopologyByExample.preirreducibleSpace_of_forall_specializes
assert_standard_axioms TopologyByExample.preirreducibleSpace_of_forall_specializes
-- pointwise-function-space-h-space: Pointwise function spaces inherit H-space structures from the codomain
public theorem cert7ff5998866cf1e71 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.AdmitsHSpaceStructure Y) → (TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.PointwiseFunctionSpace X Y))) :=
    TopologyByExample.PointwiseFunctionSpace.admitsHSpaceStructure
-- pointwise-function-space-reflects-urysohn: A Urysohn pointwise function space on a nonempty domain has a Urysohn target
public theorem certfb574dc2deea3cd3 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] :
    ((T25Space (TopologyByExample.PointwiseFunctionSpace X Y)) → (T25Space Y)) :=
    TopologyByExample.PointwiseFunctionSpace.reflectT25Space
-- pointwise-function-space-t2: Pointwise function space into a Hausdorff space is Hausdorff
public theorem cert7f18e8c01972edd0 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((T2Space Y) → (T2Space (TopologyByExample.PointwiseFunctionSpace X Y))) :=
    TopologyByExample.PointwiseFunctionSpace.t2Space
-- polish-ultraparacompact-implies-totally-separated: A space that is Polish and ultraparacompact is totally separated
public theorem cert721bfa2d279fb0eb (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) [_inst1 : TopologyByExample.UltraparacompactSpace X] :
    TotallySeparatedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T500 _ _ h1 hn inferInstance)
-- preconnected-subset-clopen: A preconnected set meeting a clopen set lies in it
noncomputable example := @IsPreconnected.subset_isClopen
assert_standard_axioms IsPreconnected.subset_isClopen
-- product-abelian-fundamental-group: A product of nonempty spaces has abelian fundamental group iff both factors do
public theorem cert091e19b0b4240256 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (TopologyByExample.AbelianFundamentalGroupSpace (X × Y)) ↔ (TopologyByExample.AbelianFundamentalGroupSpace X) ∧ (TopologyByExample.AbelianFundamentalGroupSpace Y) :=
    TopologyByExample.CWComplexes.prod_abelianFundamentalGroup_iff
-- product-alpha-4-reflects: $\alpha_{4}$ passes from a nonempty product to both factors
public theorem cert72a428977ba61716 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((TopologyByExample.Alpha.Space .four (X × Y)) → (TopologyByExample.Alpha.Space .four X)) ∧ ((TopologyByExample.Alpha.Space .four (X × Y)) → (TopologyByExample.Alpha.Space .four Y)) :=
    ⟨fun h ↦ let _ := h; (TopologyByExample.Alpha.factors (Y := Y)).1, fun h ↦ let _ := h; (TopologyByExample.Alpha.factors (X := X)).2⟩
-- product-anticompact: Anticompactness and products
public theorem cert84712a5285680b3e (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (TopologyByExample.AnticompactSpace (X × Y)) ↔ (TopologyByExample.AnticompactSpace X) ∧ (TopologyByExample.AnticompactSpace Y) :=
    TopologyByExample.Factors.Product.anti_iff

public theorem cert0ba3d57bba6be511 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TopologyByExample.AnticompactSpace X] [_inst3 : TopologyByExample.AnticompactSpace Y] :
    TopologyByExample.AnticompactSpace (X × Y) :=
    TopologyByExample.Factors.Product.anti
-- product-arc-connected-indiscrete: A nontrivial arc connected space times an indiscrete space is arc connected
public theorem certced5de9a89be3286 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nontrivial X] :
    ((TopologyByExample.ArcConnectedSpace X) → (IndiscreteTopology Y) → (TopologyByExample.ArcConnectedSpace (X × Y))) :=
    fun _ _ ↦ TopologyByExample.arcConnectedSpace_prod_indiscrete
-- product-arc-connected-ultraconnected: Nontrivial arc connectedness is preserved by an ultraconnected second factor
public theorem certef24c1e891fcff9c (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.UltraconnectedSpace Y) → (TopologyByExample.ArcConnectedSpace X) → (TopologyByExample.TotallyPathDisconnectedSpace X) ∨ (TopologyByExample.ArcConnectedSpace (X × Y))) :=
    fun _ _ ↦ by
  by_cases h : TopologyByExample.TotallyPathDisconnectedSpace X
  · exact Or.inl h
  · exact Or.inr
      (TopologyByExample.arcConnectedSpace_prod_ultraconnected_of_not_totallyPathDisconnected h)
-- product-arc-connected: The product of two arc connected spaces is arc connected
public theorem cert2fb7accf448cec39 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TopologyByExample.ArcConnectedSpace X] [_inst3 : TopologyByExample.ArcConnectedSpace Y] :
    TopologyByExample.ArcConnectedSpace (X × Y) :=
    inferInstance
-- product-aspherical: A product of nonempty spaces is aspherical iff both factors are
public theorem certec6d54e1c120777a (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (TopologyByExample.AsphericalSpace (X × Y)) ↔ (TopologyByExample.AsphericalSpace X) ∧ (TopologyByExample.AsphericalSpace Y) :=
    TopologyByExample.CWComplexes.prod_aspherical_iff
-- product-biconnected-factors: Products of nonempty spaces reflect biconnectedness
public theorem certab5badc73ed84c06 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((TopologyByExample.BiconnectedSpace (X × Y)) → (TopologyByExample.BiconnectedSpace X)) ∧ ((TopologyByExample.BiconnectedSpace (X × Y)) → (TopologyByExample.BiconnectedSpace Y)) :=
    ⟨fun h ↦ @TopologyByExample.CoreProductTransfers.biconnectedSpace_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.CoreProductTransfers.biconnectedSpace_of_prod_right X Y _ _ _ h⟩
-- product-c-space: A product of two nonempty spaces is $C$-space iff both factors are
public theorem cert4b53c41e66fd52db (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (TopologyByExample.CSpace (X × Y)) ↔ (TopologyByExample.CSpace X) ∧ (TopologyByExample.CSpace Y) :=
    TopologyByExample.cSpace_prod_iff

public theorem cert4a94de17cd608733 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TopologyByExample.CSpace X] [_inst3 : TopologyByExample.CSpace Y] :
    TopologyByExample.CSpace (X × Y) :=
    inferInstance
-- product-cardinality-aleph-one-countable: A nonempty countable second factor preserves cardinality $\aleph_1$
public theorem cert7488994b2a04fd33 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((Cardinal.mk X = Cardinal.aleph 1) → (Countable Y) → (IsEmpty Y) ∨ (Cardinal.mk (X × Y) = Cardinal.aleph 1)) :=
    TopologyByExample.CardinalityAlephOne.prod_countable
-- product-cardinality-aleph-one: A product of two spaces of cardinality $\aleph_1$ has cardinality $\aleph_1$
public theorem certd745fb7a3aae2f64 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] (h1 : Cardinal.mk X = Cardinal.aleph 1) (h2 : Cardinal.mk Y = Cardinal.aleph 1) :
    Cardinal.mk (X × Y) = Cardinal.aleph 1 :=
    TopologyByExample.CardinalityAlephOne.prod h1 h2
-- product-cardinality-at-most-2-to-c-reflection: Bounds on cardinality for products at $2^{\mathfrak{c}}$
public theorem cert9bd032b95f75f03e (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((Cardinal.mk (X × Y) ≤ 2 ^ Cardinal.continuum) → (Cardinal.mk X ≤ 2 ^ Cardinal.continuum)) ∧ ((Cardinal.mk (X × Y) ≤ 2 ^ Cardinal.continuum) → (Cardinal.mk Y ≤ 2 ^ Cardinal.continuum)) :=
    ⟨fun h ↦ (TopologyByExample.Factors.Product.cardTwoC h).1, fun h ↦ (TopologyByExample.Factors.Product.cardTwoC h).2⟩
-- product-cardinality-less-than-c: Finite products preserve cardinality smaller than continuum
public theorem cert2b7540366cf07b04 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] (h1 : Cardinal.mk X < Cardinal.continuum) (h2 : Cardinal.mk Y < Cardinal.continuum) :
    Cardinal.mk (X × Y) < Cardinal.continuum :=
    TopologyByExample.ExactCardinalityTransfers.prod_less h1 h2
-- product-cds-polish-clauses: Countable dispersion sets in products
public theorem cert498e35022dda726c (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((BaireSpace X) → (T1Space X) → (TopologyByExample.HasCountableDispersionSet (X × Y)) → (TopologyByExample.HasIsolatedPoint X) ∨ (TotallyDisconnectedSpace Y)) ∧ ((BaireSpace Y) → (T1Space Y) → (TopologyByExample.HasCountableDispersionSet (X × Y)) → (TotallyDisconnectedSpace X) ∨ (TopologyByExample.HasIsolatedPoint Y)) ∧ ((Countable X) → (TotallyDisconnectedSpace X) → (TopologyByExample.HasCountableDispersionSet Y) → (TopologyByExample.HasCountableDispersionSet (X × Y))) ∧ ((TopologyByExample.HasCountableDispersionSet X) → (Countable Y) → (TotallyDisconnectedSpace Y) → (TopologyByExample.HasCountableDispersionSet (X × Y))) :=
    ⟨fun h1 h2 h3 ↦ by let := h1; let := h2; exact (Classical.em (TopologyByExample.HasIsolatedPoint X)).imp id fun hX ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_hasCountableDispersionSet_of_baire_noIsolatedPoint_not_td hX hY h3, fun h1 h2 h3 ↦ by let := h1; let := h2; exact (Classical.em (TotallyDisconnectedSpace X)).imp id fun hX ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_hasCountableDispersionSet_of_not_td_baire_noIsolatedPoint hX hY h3, fun h1 h2 h3 ↦ by let := h1; let := h2; let := h3; exact TopologyByExample.PolishSpaces.prod_hasCountableDispersionSet_of_countable_td_cds, fun h1 h2 h3 ↦ by let := h1; let := h2; let := h3; exact TopologyByExample.PolishSpaces.prod_hasCountableDispersionSet_of_cds_countable_td⟩
-- product-compact-open-homeo-group-second-factor: The compact-open group property passes to the second factor of a Hausdorff product with nonempty first factor
public theorem cert3cd48ed2478429f5 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] :
    ((T2Space X) → (T2Space Y) → (TopologyByExample.CompactOpenHomeoGroup (X × Y)) → (TopologyByExample.CompactOpenHomeoGroup Y)) :=
    fun _ _ _ ↦ TopologyByExample.HomeoGroups.prod_compactOpenHomeoGroup_right (X := X)
-- product-compact: A product of two nonempty spaces is compact iff both factors are
public theorem cert646ccfe6cb419006 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (CompactSpace (X × Y)) ↔ (CompactSpace X) ∧ (CompactSpace Y) :=
    TopologyByExample.compactSpace_prod_iff

public theorem cert9eb70a6039ca825f (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : CompactSpace X] [_inst3 : CompactSpace Y] :
    CompactSpace (X × Y) :=
    inferInstance
-- product-corson-compact: A product of two nonempty spaces is Corson compact iff both factors are
public theorem cert5686a2527d02a5c8 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (TopologyByExample.CorsonCompactSpace (X × Y)) ↔ (TopologyByExample.CorsonCompactSpace X) ∧ (TopologyByExample.CorsonCompactSpace Y) :=
    TopologyByExample.CompactHausdorff.corsonCompactSpace_prod_iff

public theorem cert0689d0be0ae9d441 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TopologyByExample.CorsonCompactSpace X] [_inst3 : TopologyByExample.CorsonCompactSpace Y] :
    TopologyByExample.CorsonCompactSpace (X × Y) :=
    TopologyByExample.CompactHausdorff.corsonCompactSpace_prod
-- product-countable-dimensional-preserves: A product of countable-dimensional spaces is countable-dimensional
public theorem cert14a92cfd660fdbfb (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TopologyByExample.CountableDimensionalSpace X] [_inst3 : TopologyByExample.CountableDimensionalSpace Y] :
    TopologyByExample.CountableDimensionalSpace (X × Y) :=
    TopologyByExample.PolishSpaces.prod_countableDimensional
-- product-countable-tightness-compact-t2: Products with a compact Hausdorff countably tight factor have countable tightness
public theorem cert06f767a44521a28f (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((CompactSpace X) → (T2Space X) → (TopologyByExample.CountablyTightSpace X) → (TopologyByExample.CountablyTightSpace Y) → (TopologyByExample.CountablyTightSpace (X × Y))) ∧ ((CompactSpace Y) → (T2Space Y) → (TopologyByExample.CountablyTightSpace X) → (TopologyByExample.CountablyTightSpace Y) → (TopologyByExample.CountablyTightSpace (X × Y))) :=
    ⟨fun h1 h2 h3 h4 ↦ by let := h1; let := h2; let := h3; let := h4; exact TopologyByExample.CompactHausdorff.product_countablyTight_of_compact_t2, fun h1 h2 h3 h4 ↦ by let := h1; let := h2; let := h3; let := h4; exact (TopologyByExample.Homeomorph.countablyTightSpace_iff (Homeomorph.prodComm X Y)).mpr TopologyByExample.CompactHausdorff.product_countablyTight_of_compact_t2⟩
-- product-countably-metacompact-first-factor: A countably metacompact product has a countably metacompact first factor if the second is nonempty
public theorem cert218dc06ec171817f (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty Y] :
    ((TopologyByExample.CountablyMetacompactSpace (X × Y)) → (TopologyByExample.CountablyMetacompactSpace X)) :=
    TopologyByExample.countablyMetacompactSpace_of_prod_left
-- product-countably-paracompact-first-factor: A countably paracompact product has a countably paracompact first factor if the second is nonempty
public theorem cert924a777f702131c6 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty Y] :
    ((TopologyByExample.CountablyParacompactSpace (X × Y)) → (TopologyByExample.CountablyParacompactSpace X)) :=
    TopologyByExample.countablyParacompactSpace_of_countablyParacompactSpace_prod_left
-- product-d-space: A product of two nonempty spaces is $d$-space iff both factors are
public theorem certd60489c53cae2649 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (TopologyByExample.DSpace (X × Y)) ↔ (TopologyByExample.DSpace X) ∧ (TopologyByExample.DSpace Y) :=
    TopologyByExample.dSpace_prod_iff

public theorem cert85ed7bdfcf10cdcc (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TopologyByExample.DSpace X] [_inst3 : TopologyByExample.DSpace Y] :
    TopologyByExample.DSpace (X × Y) :=
    inferInstance
-- product-discrete: A product of two discrete spaces is discrete
public theorem cert410bac70a110f87a (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : DiscreteTopology X] [_inst3 : DiscreteTopology Y] :
    DiscreteTopology (X × Y) :=
    inferInstance
-- product-eberlein-compact: A product of two nonempty spaces is Eberlein compact iff both factors are
public theorem certbb0f4f91ba6c39a0 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (TopologyByExample.EberleinCompactSpace (X × Y)) ↔ (TopologyByExample.EberleinCompactSpace X) ∧ (TopologyByExample.EberleinCompactSpace Y) :=
    TopologyByExample.CompactHausdorff.eberleinCompactSpace_prod_iff

public theorem cert980923f22a4315f3 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TopologyByExample.EberleinCompactSpace X] [_inst3 : TopologyByExample.EberleinCompactSpace Y] :
    TopologyByExample.EberleinCompactSpace (X × Y) :=
    TopologyByExample.CompactHausdorff.eberleinCompactSpace_prod
-- product-euler-characteristic-zero-contractible-factor: Multiplying by a contractible space preserves and reflects Euler characteristic zero
public theorem cert74c9cfc76cc0c194 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((ContractibleSpace Y) → (TopologyByExample.EulerCharacteristicZeroSpace X) → (TopologyByExample.EulerCharacteristicZeroSpace (X × Y))) ∧ ((ContractibleSpace Y) → (TopologyByExample.EulerCharacteristicZeroSpace (X × Y)) → (TopologyByExample.EulerCharacteristicZeroSpace X)) ∧ ((ContractibleSpace X) → (TopologyByExample.EulerCharacteristicZeroSpace Y) → (TopologyByExample.EulerCharacteristicZeroSpace (X × Y))) ∧ ((ContractibleSpace X) → (TopologyByExample.EulerCharacteristicZeroSpace (X × Y)) → (TopologyByExample.EulerCharacteristicZeroSpace Y)) :=
    ⟨fun hY hX ↦ (@TopologyByExample.CWComplexes.prod_eulerCharacteristicZero_iff_of_contractible_right _ _ _ _ hY).mpr hX, fun hY hXY ↦ (@TopologyByExample.CWComplexes.prod_eulerCharacteristicZero_iff_of_contractible_right _ _ _ _ hY).mp hXY, fun hX hY ↦ (@TopologyByExample.CWComplexes.prod_eulerCharacteristicZero_iff_of_contractible_left _ _ _ _ hX).mpr hY, fun hX hXY ↦ (@TopologyByExample.CWComplexes.prod_eulerCharacteristicZero_iff_of_contractible_left _ _ _ _ hX).mp hXY⟩
-- product-extremally-disconnected-second-factor: If a product is extremally disconnected and its first factor is nonempty, its second factor is extremally disconnected
public theorem cert535f33bcb28a52ba (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] :
    ((ExtremallyDisconnected (X × Y)) → (ExtremallyDisconnected Y)) :=
    fun _ ↦ TopologyByExample.extremallyDisconnected_of_prod_right (X := X)
-- product-f-space-factors: Products of nonempty spaces reflect the F-space property
public theorem cert9cf538c0aa94e60d (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((TopologyByExample.FSpace (X × Y)) → (TopologyByExample.FSpace X)) ∧ ((TopologyByExample.FSpace (X × Y)) → (TopologyByExample.FSpace Y)) :=
    ⟨fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.product_fSpace_left (Y := Y), fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.product_fSpace_right (X := X)⟩
-- product-finite-cantor-bendixson-rank: Finite Cantor–Bendixson rank of a product
public theorem cert8c7fc2ea9ce2bab9 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (TopologyByExample.FiniteCantorBendixsonRankSpace (X × Y)) ↔ (TopologyByExample.FiniteCantorBendixsonRankSpace X) ∧ (TopologyByExample.FiniteCantorBendixsonRankSpace Y) :=
    TopologyByExample.product_finiteRank_iff
-- product-finite: A product of two nonempty spaces is finite iff both factors are
public theorem certf586c0e6efc01668 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (Finite (X × Y)) ↔ (Finite X) ∧ (Finite Y) :=
    TopologyByExample.finite_prod_iff

public theorem cert39e4997a18d4951d (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Finite X] [_inst3 : Finite Y] :
    Finite (X × Y) :=
    inferInstance
-- product-first-countable-first-factor: If a product is first countable and its second factor is nonempty, its first factor is first countable
public theorem certc12357064c8440fb (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty Y] :
    ((FirstCountableTopology (X × Y)) → (FirstCountableTopology X)) :=
    fun _ ↦ TopologyByExample.firstCountableTopology_of_prod_left (Y := Y)
-- product-first-countable: A product of two first countable spaces is first countable
public theorem certaa4ca9cd02fb3dff (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : FirstCountableTopology X] [_inst3 : FirstCountableTopology Y] :
    FirstCountableTopology (X × Y) :=
    inferInstance
-- product-functionally-hausdorff: A product of two nonempty spaces is functionally Hausdorff iff both factors are
public theorem certe3c6b01d566a1dd4 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (TopologyByExample.FunctionallyHausdorffSpace (X × Y)) ↔ (TopologyByExample.FunctionallyHausdorffSpace X) ∧ (TopologyByExample.FunctionallyHausdorffSpace Y) :=
    TopologyByExample.functionallyHausdorffSpace_prod_iff

public theorem cert3392a2d47cb1a54c (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TopologyByExample.FunctionallyHausdorffSpace X] [_inst3 : TopologyByExample.FunctionallyHausdorffSpace Y] :
    TopologyByExample.FunctionallyHausdorffSpace (X × Y) :=
    inferInstance
-- product-gdelta-space-reflects: Factors of nonempty $G_\delta$ products
public theorem cert82c72cca0f1b8de8 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((TopologyByExample.GDeltaSpace (X × Y)) → (TopologyByExample.GDeltaSpace X)) ∧ ((TopologyByExample.GDeltaSpace (X × Y)) → (TopologyByExample.GDeltaSpace Y)) :=
    ⟨fun h ↦ let _ := h; (TopologyByExample.GDeltaSpace.factors (Y := Y)).1, fun h ↦ let _ := h; (TopologyByExample.GDeltaSpace.factors (X := X)).2⟩
-- product-has-closed-point-reflection: Closed points reflected by products
public theorem certa45144400b18952d (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint (X × Y)) → (TopologyByExample.HasClosedPoint X)) ∧ ((TopologyByExample.HasClosedPoint (X × Y)) → (TopologyByExample.HasClosedPoint Y)) :=
    ⟨fun _ ↦ (TopologyByExample.Factors.Product.closedPoint (X := X) (Y := Y)).1, fun _ ↦ (TopologyByExample.Factors.Product.closedPoint (X := X) (Y := Y)).2⟩
-- product-has-countable-dispersion-set-reflection: Countable dispersion sets reflected by products
public theorem certda130f06796f22a7 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((TopologyByExample.HasCountableDispersionSet (X × Y)) → (TopologyByExample.HasCountableDispersionSet X)) ∧ ((TopologyByExample.HasCountableDispersionSet (X × Y)) → (TopologyByExample.HasCountableDispersionSet Y)) :=
    ⟨fun _ ↦ (TopologyByExample.Factors.Product.dispersionSet (X := X) (Y := Y)).1, fun _ ↦ (TopologyByExample.Factors.Product.dispersionSet (X := X) (Y := Y)).2⟩
-- product-has-cut-point-subsingleton-factor: A product with a cut point has a one-point factor
public theorem cert8ef8a0480c8ce1e2 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasCutPoint (X × Y)) → (Subsingleton X) ∨ (Subsingleton Y)) :=
    TopologyByExample.subsingleton_factor_of_hasCutPoint
-- product-has-dispersion-point-factors: Products reflect having a dispersion point
public theorem cert00a4dd7803944353 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasDispersionPoint (X × Y)) → (TopologyByExample.HasDispersionPoint X)) ∧ ((TopologyByExample.HasDispersionPoint (X × Y)) → (TopologyByExample.HasDispersionPoint Y)) :=
    ⟨fun h ↦ @TopologyByExample.CoreProductTransfers.hasDispersionPoint_of_prod_left X Y _ _ h, fun h ↦ @TopologyByExample.CoreProductTransfers.hasDispersionPoint_of_prod_right X Y _ _ h⟩
-- product-has-focal-point: A product has a focal point iff both factors do
public theorem cert88f7f33eee7ed46b (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (TopologyByExample.HasFocalPoint (X × Y)) ↔ (TopologyByExample.HasFocalPoint X) ∧ (TopologyByExample.HasFocalPoint Y) :=
    TopologyByExample.HasFocalPoint.prod_iff
-- product-has-isolated-point: A product has an isolated point iff both factors do
public theorem cert9fa675b9100beeac (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (TopologyByExample.HasIsolatedPoint (X × Y)) ↔ (TopologyByExample.HasIsolatedPoint X) ∧ (TopologyByExample.HasIsolatedPoint Y) :=
    TopologyByExample.PolishSpaces.prod_hasIsolatedPoint_iff
-- product-has-nontrivial-convergent-sequence: A product of nonempty spaces has a nontrivial convergent sequence iff at least one factor does
public theorem cert4d18d415c2a7d0d5 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((TopologyByExample.HasNontrivialConvergentSequence X) → (TopologyByExample.HasNontrivialConvergentSequence (X × Y))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence Y) → (TopologyByExample.HasNontrivialConvergentSequence (X × Y))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (X × Y)) → (TopologyByExample.HasNontrivialConvergentSequence X) ∨ (TopologyByExample.HasNontrivialConvergentSequence Y)) :=
    ⟨fun h ↦ TopologyByExample.CompactHausdorff.hasNontrivialConvergentSequence_prod_iff.2 (Or.inl h), fun h ↦ TopologyByExample.CompactHausdorff.hasNontrivialConvergentSequence_prod_iff.2 (Or.inr h), fun h ↦ TopologyByExample.CompactHausdorff.hasNontrivialConvergentSequence_prod_iff.1 h⟩
-- product-hereditarily-connected-reflects: Nonempty products reflect hereditary connectedness
public theorem certab578a5ce1aec5c1 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((TopologyByExample.HereditarilyConnectedSpace (X × Y)) → (TopologyByExample.HereditarilyConnectedSpace X)) ∧ ((TopologyByExample.HereditarilyConnectedSpace (X × Y)) → (TopologyByExample.HereditarilyConnectedSpace Y)) :=
    ⟨fun h ↦ (let _ := h; (TopologyByExample.GapTransfers.hereditarilyConnectedSpace_of_prod (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.GapTransfers.hereditarilyConnectedSpace_of_prod (X := X) (Y := Y)).2)⟩
-- product-indiscrete-collectionwise-hausdorff: A product with an indiscrete second factor of at least two points is collectionwise Hausdorff
public theorem cert49b981a2e2d3bd10 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((IndiscreteTopology Y) → (Subsingleton Y) ∨ (TopologyByExample.CollectionwiseHausdorffSpace (X × Y))) :=
    fun _ ↦ or_iff_not_imp_left.2 fun h ↦ TopologyByExample.collectionwiseHausdorffSpace_prod_of_indiscreteTopology h
-- product-indiscrete-left-normal: A product with a nonempty indiscrete first factor is normal iff the second factor is
public theorem cert376bf042faadab4e (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] :
    ((IndiscreteTopology X) → (NormalSpace Y) → (NormalSpace (X × Y))) ∧ ((IndiscreteTopology X) → (NormalSpace (X × Y)) → (NormalSpace Y)) :=
    ⟨fun _ ↦ TopologyByExample.normalSpace_prod_iff_of_indiscreteTopology_left.2, fun _ ↦ TopologyByExample.normalSpace_prod_iff_of_indiscreteTopology_left.1⟩
-- product-indiscrete-left-perfectly-normal: A product with a nonempty indiscrete first factor is perfectly normal iff the second factor is
public theorem cert3be8475a744317dc (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] :
    ((IndiscreteTopology X) → (PerfectlyNormalSpace Y) → (PerfectlyNormalSpace (X × Y))) ∧ ((IndiscreteTopology X) → (PerfectlyNormalSpace (X × Y)) → (PerfectlyNormalSpace Y)) :=
    ⟨fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_indiscreteTopology_left.2, fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_indiscreteTopology_left.1⟩
-- product-indiscrete-perfectly-normal: A product with a nonempty indiscrete second factor is perfectly normal iff the first factor is
public theorem cert8003819fbd55b932 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty Y] :
    ((IndiscreteTopology Y) → (PerfectlyNormalSpace X) → (PerfectlyNormalSpace (X × Y))) ∧ ((IndiscreteTopology Y) → (PerfectlyNormalSpace (X × Y)) → (PerfectlyNormalSpace X)) :=
    ⟨fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_indiscreteTopology.2, fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_indiscreteTopology.1⟩
-- product-indiscrete-second-category: A product of a space of second category with a nonempty indiscrete space is of second category
public theorem cert4b71687fbf1aaebf (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty Y] :
    ((IndiscreteTopology Y) → (¬ IsMeagre (Set.univ : Set X)) → (¬ IsMeagre (Set.univ : Set (X × Y)))) :=
    fun _ ↦ TopologyByExample.not_isMeagre_univ_prod_iff_of_indiscreteTopology.2
-- product-lindelof-compact-factor: The product of a Lindelöf space and a compact space is Lindelöf
public theorem certc4d6e3bbf48ab70b (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((LindelofSpace X) → (CompactSpace Y) → (LindelofSpace (X × Y))) ∧ ((CompactSpace X) → (LindelofSpace Y) → (LindelofSpace (X × Y))) :=
    ⟨fun _ _ ↦ TopologyByExample.lindelofSpace_prod_of_compactSpace, fun _ _ ↦ TopologyByExample.lindelofSpace_prod_of_compactSpace_left⟩
-- product-locally-arc-connected-t1-connected-indiscrete: Products with an indiscrete second factor preserve local arc connectedness under T₁ connectedness
public theorem cert9baed54521ad06ef (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nontrivial X] :
    ((T1Space X) → (PreconnectedSpace X) → (TopologyByExample.LocallyArcConnectedSpace X) → (IndiscreteTopology Y) → (TopologyByExample.LocallyArcConnectedSpace (X × Y))) :=
    fun _ _ _ _ ↦ TopologyByExample.locallyArcConnectedSpace_t1_preconnected_prod_indiscrete
-- product-locally-relatively-compact: A product of two nonempty spaces is locally relatively compact iff both factors are
public theorem cert607a74c897eb97ff (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (TopologyByExample.LocallyRelativelyCompactSpace (X × Y)) ↔ (TopologyByExample.LocallyRelativelyCompactSpace X) ∧ (TopologyByExample.LocallyRelativelyCompactSpace Y) :=
    TopologyByExample.locallyRelativelyCompactSpace_prod_iff

public theorem cert23e9a79de7475245 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TopologyByExample.LocallyRelativelyCompactSpace X] [_inst3 : TopologyByExample.LocallyRelativelyCompactSpace Y] :
    TopologyByExample.LocallyRelativelyCompactSpace (X × Y) :=
    inferInstance
-- product-menger-compact: The product of a Menger space and a compact space is Menger
public theorem cert1dde336aad613a1b (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.CoverGames.Wins .point .fin .sequence X) → (CompactSpace Y) → (TopologyByExample.CoverGames.Wins .point .fin .sequence (X × Y))) :=
    fun h1 h2 ↦ @TopologyByExample.SatX3.wins_prod_compact X Y _ _ h2 h1
-- product-metacompact-first-factor: A metacompact product has a metacompact first factor if the second is nonempty
public theorem cert5e59e7a5b5e62325 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty Y] :
    ((TopologyByExample.MetacompactSpace (X × Y)) → (TopologyByExample.MetacompactSpace X)) :=
    TopologyByExample.metacompactSpace_of_prod_left
-- product-metrizable: A product of two nonempty spaces is metrizable iff both factors are
public theorem cert973d61af4bcff07f (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (TopologicalSpace.MetrizableSpace (X × Y)) ↔ (TopologicalSpace.MetrizableSpace X) ∧ (TopologicalSpace.MetrizableSpace Y) :=
    TopologyByExample.metrizableSpace_prod_iff

public theorem cert9c9b6edd942bd72d (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TopologicalSpace.MetrizableSpace X] [_inst3 : TopologicalSpace.MetrizableSpace Y] :
    TopologicalSpace.MetrizableSpace (X × Y) :=
    inferInstance
-- product-normal-compact-regular-second-countable: Normality of products with a compact regular second-countable factor
public theorem cert9754accca6a1c3c9 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((NormalSpace X) → (TopologyByExample.CountablyParacompactSpace X) → (CompactSpace Y) → (RegularSpace Y) → (SecondCountableTopology Y) → (NormalSpace (X × Y))) ∧ ((CompactSpace X) → (RegularSpace X) → (SecondCountableTopology X) → (NormalSpace Y) → (TopologyByExample.CountablyParacompactSpace Y) → (NormalSpace (X × Y))) :=
    ⟨fun _ _ _ _ _ ↦ TopologyByExample.normalSpace_prod_of_countablyParacompactSpace, fun _ _ _ _ _ ↦ TopologyByExample.normalSpace_prod_of_compact_regular_secondCountable_left⟩
-- product-not-uniquely-homogeneous: Products reflect unique homogeneity from homogeneous factors
public theorem cert35c82abcfe6afbda (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((TopologyByExample.HomogeneousSpace X) → (TopologyByExample.UniquelyHomogeneousSpace (X × Y)) → (TopologyByExample.UniquelyHomogeneousSpace X)) ∧ ((TopologyByExample.HomogeneousSpace Y) → (TopologyByExample.UniquelyHomogeneousSpace (X × Y)) → (TopologyByExample.UniquelyHomogeneousSpace Y)) :=
    ⟨fun hh hr ↦ Classical.byContradiction fun hnu ↦ by let _ := hh; exact TopologyByExample.HomeoGroups.prod_not_uniquelyHomogeneous_left (Y := Y) hnu hr, fun hh hr ↦ Classical.byContradiction fun hnu ↦ by let _ := hh; exact TopologyByExample.HomeoGroups.prod_not_uniquelyHomogeneous_right (X := X) hnu hr⟩
-- product-nowhere-locally-compact-clauses: Nowhere local compactness of a product
public theorem certc3a959c39ca16639 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.NowhereLocallyCompactSpace X) → (TopologyByExample.NowhereLocallyCompactSpace (X × Y))) ∧ ((TopologyByExample.NowhereLocallyCompactSpace Y) → (TopologyByExample.NowhereLocallyCompactSpace (X × Y))) ∧ ((TopologyByExample.NowhereLocallyCompactSpace (X × Y)) → (TopologyByExample.NowhereLocallyCompactSpace X) ∨ (TopologyByExample.NowhereLocallyCompactSpace Y)) :=
    ⟨fun h ↦ by let := h; exact TopologyByExample.PolishSpaces.prod_nowhereLocallyCompact_of_left, fun h ↦ by let := h; exact TopologyByExample.PolishSpaces.prod_nowhereLocallyCompact_of_right, fun h ↦ (Classical.em (TopologyByExample.NowhereLocallyCompactSpace X)).imp id fun hX ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_nowhereLocallyCompact_of_not hX hY h⟩
-- product-of-two-line-charts: The product of two locally 1-Euclidean spaces is locally 2-Euclidean
public theorem cert2fad37b9ac7cc0b4 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.LocalModels.Charts X ℝ) → (TopologyByExample.LocalModels.Charts Y ℝ) → (TopologyByExample.LocalModels.Fixed false (X × Y))) :=
    TopologyByExample.LocalModels.prod_line
-- product-paracompact-compact: The product of a paracompact space and a compact space is paracompact
public theorem cert2cdd025f84f31e8f (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((ParacompactSpace X) → (CompactSpace Y) → (ParacompactSpace (X × Y))) :=
    fun _ _ ↦ TopologyByExample.paracompactSpace_prod_of_compactSpace
-- product-partition-topology: The product of two partition spaces has a partition topology
public theorem cert362efd3c6ec6548b (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TopologyByExample.PartitionTopologySpace X] [_inst3 : TopologyByExample.PartitionTopologySpace Y] :
    TopologyByExample.PartitionTopologySpace (X × Y) :=
    TopologyByExample.PartitionTopologySpace.prod
-- product-path-connected-large-indiscrete: A path connected space times a large indiscrete space is arc connected
public theorem cert2a8ee595876b3c7a (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.PathPreconnectedSpace X) → (IndiscreteTopology Y) → (Cardinal.mk Y < Cardinal.continuum) ∨ (TopologyByExample.ArcConnectedSpace (X × Y))) :=
    fun _ _ ↦ by
  by_cases h : Cardinal.mk Y < Cardinal.continuum
  · exact Or.inl h
  · exact Or.inr (TopologyByExample.arcConnectedSpace_prod_indiscrete_of_not_small h)
-- product-perfectly-normal-second-factor: If a product is perfectly normal and its first factor is nonempty, its second factor is perfectly normal
public theorem cert4b2bb5e7365b1add (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] :
    ((PerfectlyNormalSpace (X × Y)) → (PerfectlyNormalSpace Y)) :=
    fun _ ↦ TopologyByExample.perfectlyNormalSpace_of_perfectlyNormalSpace_prod_right (X := X)
-- product-punctiform-preserves: A product of punctiform spaces is punctiform
public theorem certc1bbd4b6d6912c25 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TopologyByExample.PunctiformSpace X] [_inst3 : TopologyByExample.PunctiformSpace Y] :
    TopologyByExample.PunctiformSpace (X × Y) :=
    TopologyByExample.PolishSpaces.prod_punctiform
-- product-rationally-acyclic-contractible-factor: Multiplying by a contractible space preserves and reflects rational acyclicity
public theorem cert516985f110270e30 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((ContractibleSpace Y) → (TopologyByExample.RationallyAcyclicSpace X) → (TopologyByExample.RationallyAcyclicSpace (X × Y))) ∧ ((ContractibleSpace Y) → (TopologyByExample.RationallyAcyclicSpace (X × Y)) → (TopologyByExample.RationallyAcyclicSpace X)) ∧ ((ContractibleSpace X) → (TopologyByExample.RationallyAcyclicSpace Y) → (TopologyByExample.RationallyAcyclicSpace (X × Y))) ∧ ((ContractibleSpace X) → (TopologyByExample.RationallyAcyclicSpace (X × Y)) → (TopologyByExample.RationallyAcyclicSpace Y)) :=
    ⟨fun hY hX ↦ (@TopologyByExample.CWComplexes.prod_rationallyAcyclic_iff_of_contractible_right _ _ _ _ hY).mpr hX, fun hY hXY ↦ (@TopologyByExample.CWComplexes.prod_rationallyAcyclic_iff_of_contractible_right _ _ _ _ hY).mp hXY, fun hX hY ↦ (@TopologyByExample.CWComplexes.prod_rationallyAcyclic_iff_of_contractible_left _ _ _ _ hX).mpr hY, fun hX hXY ↦ (@TopologyByExample.CWComplexes.prod_rationallyAcyclic_iff_of_contractible_left _ _ _ _ hX).mp hXY⟩
-- product-real-tvs-topology: Products of spaces with real TVS topologies have real TVS topologies
public theorem cert6f6ed9e8aed2c5ce (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TopologyByExample.RealVectorTopologySpace X] [_inst3 : TopologyByExample.RealVectorTopologySpace Y] :
    TopologyByExample.RealVectorTopologySpace (X × Y) :=
    TopologyByExample.vector_prod
-- product-regular: A product of two nonempty spaces is regular iff both factors are
public theorem certa16c43b0d12e3e73 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (RegularSpace (X × Y)) ↔ (RegularSpace X) ∧ (RegularSpace Y) :=
    TopologyByExample.regularSpace_prod_iff

public theorem cert2862bf1a95addd10 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : RegularSpace X] [_inst3 : RegularSpace Y] :
    RegularSpace (X × Y) :=
    inferInstance
-- product-second-category-factors: If a product is of second category, so are both factors
public theorem certbaa5ffbafbd97846 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((¬ IsMeagre (Set.univ : Set (X × Y))) → (¬ IsMeagre (Set.univ : Set X))) ∧ ((¬ IsMeagre (Set.univ : Set (X × Y))) → (¬ IsMeagre (Set.univ : Set Y))) :=
    ⟨TopologyByExample.not_isMeagre_univ_of_prod_left, TopologyByExample.not_isMeagre_univ_of_prod_right⟩
-- product-separable-first-factor: If a product is separable and its second factor is nonempty, its first factor is separable
public theorem certbf2c60dac0f99582 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty Y] :
    ((TopologicalSpace.SeparableSpace (X × Y)) → (TopologicalSpace.SeparableSpace X)) :=
    fun _ ↦ TopologyByExample.separableSpace_of_prod_left (Y := Y)
-- product-sequentially-compact: A product of two nonempty spaces is sequentially compact iff both factors are
public theorem certbc86d0ce256f81bd (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (SeqCompactSpace (X × Y)) ↔ (SeqCompactSpace X) ∧ (SeqCompactSpace Y) :=
    TopologyByExample.CoreProductTransfers.seqCompactSpace_prod_iff

public theorem cert81050f84e7e96223 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : SeqCompactSpace X] [_inst3 : SeqCompactSpace Y] :
    SeqCompactSpace (X × Y) :=
    TopologyByExample.instSeqCompactSpaceProd
-- product-strongly-choquet: Products of two strongly Choquet spaces are strongly Choquet
public theorem certd2f4144056fbee52 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.StronglyChoquetSpace X) → (TopologyByExample.StronglyChoquetSpace Y) → (TopologyByExample.StronglyChoquetSpace (X × Y))) :=
    TopologyByExample.StronglyChoquetSpace.prod
-- product-t-d: A product of two nonempty spaces is $T_D$ iff both factors are
public theorem cert7165a8413c0c7e8e (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (TopologyByExample.TDSpace (X × Y)) ↔ (TopologyByExample.TDSpace X) ∧ (TopologyByExample.TDSpace Y) :=
    TopologyByExample.tdSpace_prod_iff

public theorem certe0a45b456a5474ea (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TopologyByExample.TDSpace X] [_inst3 : TopologyByExample.TDSpace Y] :
    TopologyByExample.TDSpace (X × Y) :=
    inferInstance
-- product-td-connected-symmetry: Non-homogeneity and non-CDH of products of totally disconnected and connected non-homogeneous spaces
public theorem certb8cbb3e2f3e49b28 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((TotallyDisconnectedSpace X) → (PreconnectedSpace Y) → (TopologyByExample.HomogeneousSpace (X × Y)) → (TopologyByExample.HomogeneousSpace Y)) ∧ ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.HomogeneousSpace (X × Y)) → (TopologyByExample.HomogeneousSpace X)) ∧ ((TotallyDisconnectedSpace X) → (TopologicalSpace.SeparableSpace X) → (PreconnectedSpace Y) → (SecondCountableTopology Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X × Y)) → (TopologyByExample.HomogeneousSpace Y)) ∧ ((PreconnectedSpace X) → (SecondCountableTopology X) → (TotallyDisconnectedSpace Y) → (TopologicalSpace.SeparableSpace Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X × Y)) → (TopologyByExample.HomogeneousSpace X)) :=
    ⟨fun h1 h2 h3 ↦ by let := h1; let := h2; exact by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_homogeneous_of_td_connected_not_homogeneous hY h3, fun h1 h2 h3 ↦ by let := h1; let := h2; exact by_contra fun hX ↦ TopologyByExample.PolishSpaces.prod_not_homogeneous_of_connected_not_homogeneous_td hX h3, fun h1 h2 h3 h4 h5 ↦ by let := h1; let := h2; let := h3; let := h4; exact by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_cdh_of_td_connected_not_homogeneous hY h5, fun h1 h2 h3 h4 h5 ↦ by let := h1; let := h2; let := h3; let := h4; exact by_contra fun hX ↦ TopologyByExample.PolishSpaces.prod_not_cdh_of_connected_not_homogeneous_td hX h5⟩
-- product-torsion-free-fundamental-group: A product of nonempty spaces has torsion-free fundamental group iff both factors do
public theorem certedd94f85bdebb670 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (TopologyByExample.TorsionFreeFundamentalGroupSpace (X × Y)) ↔ (TopologyByExample.TorsionFreeFundamentalGroupSpace X) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace Y) :=
    TopologyByExample.CWComplexes.prod_torsionFreeFundamentalGroup_iff
-- product-torsion-free-homology-contractible-factor: Multiplying by a contractible space preserves and reflects torsion-free homology
public theorem certb92d69b36f6bcc55 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((ContractibleSpace Y) → (TopologyByExample.TorsionFreeHomologySpace X) → (TopologyByExample.TorsionFreeHomologySpace (X × Y))) ∧ ((ContractibleSpace Y) → (TopologyByExample.TorsionFreeHomologySpace (X × Y)) → (TopologyByExample.TorsionFreeHomologySpace X)) ∧ ((ContractibleSpace X) → (TopologyByExample.TorsionFreeHomologySpace Y) → (TopologyByExample.TorsionFreeHomologySpace (X × Y))) ∧ ((ContractibleSpace X) → (TopologyByExample.TorsionFreeHomologySpace (X × Y)) → (TopologyByExample.TorsionFreeHomologySpace Y)) :=
    ⟨fun hY hX ↦ (@TopologyByExample.CWComplexes.prod_torsionFreeHomology_iff_of_contractible_right _ _ _ _ hY).mpr hX, fun hY hXY ↦ (@TopologyByExample.CWComplexes.prod_torsionFreeHomology_iff_of_contractible_right _ _ _ _ hY).mp hXY, fun hX hY ↦ (@TopologyByExample.CWComplexes.prod_torsionFreeHomology_iff_of_contractible_left _ _ _ _ hX).mpr hY, fun hX hXY ↦ (@TopologyByExample.CWComplexes.prod_torsionFreeHomology_iff_of_contractible_left _ _ _ _ hX).mp hXY⟩
-- product-torsion-free-homology-reflects: Nonempty products reflect torsion-free homology
public theorem cert046fa6338d11856f (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((TopologyByExample.TorsionFreeHomologySpace (X × Y)) → (TopologyByExample.TorsionFreeHomologySpace X)) ∧ ((TopologyByExample.TorsionFreeHomologySpace (X × Y)) → (TopologyByExample.TorsionFreeHomologySpace Y)) :=
    TopologyByExample.CWComplexes.prod_torsionFreeHomology_reflect
-- product-totally-disconnected: A product of two nonempty spaces is totally disconnected iff both factors are
public theorem certd066e492fa7139c1 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (TotallyDisconnectedSpace (X × Y)) ↔ (TotallyDisconnectedSpace X) ∧ (TotallyDisconnectedSpace Y) :=
    TopologyByExample.totallyDisconnectedSpace_prod_iff

public theorem cert4f2c4f32509a1d57 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TotallyDisconnectedSpace X] [_inst3 : TotallyDisconnectedSpace Y] :
    TotallyDisconnectedSpace (X × Y) :=
    inferInstance
-- product-ultraconnected: A product of two nonempty spaces is ultraconnected iff both factors are
public theorem cert6a45f9d2f9168cb2 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (TopologyByExample.UltraconnectedSpace (X × Y)) ↔ (TopologyByExample.UltraconnectedSpace X) ∧ (TopologyByExample.UltraconnectedSpace Y) :=
    TopologyByExample.ultraconnectedSpace_prod_iff

public theorem cert8f046c932564de7e (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TopologyByExample.UltraconnectedSpace X] [_inst3 : TopologyByExample.UltraconnectedSpace Y] :
    TopologyByExample.UltraconnectedSpace (X × Y) :=
    inferInstance
-- product-w-space: Products of two $W$-spaces are $W$-spaces
public theorem cert233b733d8914dc60 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.WSpace X) → (TopologyByExample.WSpace Y) → (TopologyByExample.WSpace (X × Y))) :=
    TopologyByExample.WSpace.prod
-- product-weak-hausdorff: Products of two weak Hausdorff spaces are weak Hausdorff
public theorem cert740495fc6c8f69cd (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TopologyByExample.WeakHausdorffSpace X] [_inst3 : TopologyByExample.WeakHausdorffSpace Y] :
    TopologyByExample.WeakHausdorffSpace (X × Y) :=
    TopologyByExample.weakHausdorff_prod
-- product-with-discrete-first-factor-countably-paracompact: A product with a nonempty discrete first factor is countably paracompact iff the second factor is
public theorem cert7b340e4f77e92752 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] :
    ((DiscreteTopology X) → (TopologyByExample.CountablyParacompactSpace Y) → (TopologyByExample.CountablyParacompactSpace (X × Y))) ∧ ((DiscreteTopology X) → (TopologyByExample.CountablyParacompactSpace (X × Y)) → (TopologyByExample.CountablyParacompactSpace Y)) :=
    ⟨fun _ ↦ TopologyByExample.countablyParacompactSpace_prod_iff_of_discreteTopology_left.2, fun _ ↦ TopologyByExample.countablyParacompactSpace_prod_iff_of_discreteTopology_left.1⟩
-- product-with-discrete-first-factor-perfectly-normal: A product with a nonempty discrete first factor is perfectly normal iff the second factor is
public theorem cert965b5e14fff1175c (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] :
    ((DiscreteTopology X) → (PerfectlyNormalSpace Y) → (PerfectlyNormalSpace (X × Y))) ∧ ((DiscreteTopology X) → (PerfectlyNormalSpace (X × Y)) → (PerfectlyNormalSpace Y)) :=
    ⟨fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_discreteTopology_left.2, fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_discreteTopology_left.1⟩
-- product-zero-dimensional: A product of two nonempty spaces is zero-dimensional iff both factors are
public theorem cert0dbabb5a59835156 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    (ZeroDimensionalSpace (X × Y)) ↔ (ZeroDimensionalSpace X) ∧ (ZeroDimensionalSpace Y) :=
    TopologyByExample.zeroDimensionalSpace_prod_iff

public theorem cert64660f86dd2f0699 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : ZeroDimensionalSpace X] [_inst3 : ZeroDimensionalSpace Y] :
    ZeroDimensionalSpace (X × Y) :=
    inferInstance
-- proximal-implies-completely-regular: Proximal spaces are completely regular
public theorem certbef92acb4b5d0f36 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.ProximalSpace X] :
    CompletelyRegularSpace X :=
    TopologyByExample.ProximalSpace.completelyRegular
-- proximal-implies-w-space: Proximal spaces are $W$-spaces
public theorem cert364707ffef40f780 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.ProximalSpace X] :
    TopologyByExample.WSpace X :=
    TopologyByExample.ProximalSpace.wSpace
-- pseudocompact-countably-paracompact-countably-compact: Completely regular, pseudocompact, countably paracompact spaces are countably compact
public theorem cert2408b896e5b1dfe5 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : CompletelyRegularSpace X] [_inst2 : TopologyByExample.PseudocompactSpace X] [_inst3 : TopologyByExample.CountablyParacompactSpace X] :
    CountablyCompactSpace X :=
    TopologyByExample.countablyCompactSpace_of_pseudocompact_of_countablyParacompact
-- pseudocompact-pseudometrizable-implies-k-lindelof: A space that is pseudocompact and pseudometrizable is k-Lindelöf
public theorem certa3c4c5c97098587d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.PseudocompactSpace X] [_inst2 : TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .compact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T727 _ _ hn inferInstance inferInstance)
-- pseudocompact-topological-manifold-implies-compact: A space that is pseudocompact and a topological manifold is compact
public theorem cert9ac1124e2f48add5 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.PseudocompactSpace X] (h2 : TopologyByExample.LocalModels.Manifold false X) :
    CompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T684 _ _ hn inferInstance h2)
-- pseudometrizable-strategically-k-menger-implies-baire: A space that is pseudometrizable and strategically k-Menger is a Baire space
public theorem certba0b7bc0e94bb489 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.PseudoMetrizableSpace X] (h2 : TopologyByExample.CoverGames.Wins .compact .fin .history X) :
    BaireSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T512 _ _ hn inferInstance h2)
-- pseudometrizable-strategically-k-rothberger-implies-locally-relatively-compact: A space that is pseudometrizable and strategically k-Rothberger is locally relatively compact
public theorem certf9cdfdf37a0c8ad6 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.PseudoMetrizableSpace X] (h2 : TopologyByExample.CoverGames.Wins .compact .one .history X) :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T172 _ _ hn inferInstance h2)
-- pseudometrizable-strategically-rothberger-implies-sigma-relatively-compact: A space that is pseudometrizable and strategically Rothberger is σ-relatively compact
public theorem certb8735c1f6f4d3cb2 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.PseudoMetrizableSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    TopologyByExample.CoverGames.SigmaRelative X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T169 _ _ inferInstance hn h2)
-- pseudometrizable-t0-implies-metrizable: Pseudometrizable T₀ spaces are metrizable
public theorem cert94b9f8f386a96535 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.PseudoMetrizableSpace X] [_inst2 : T0Space X] :
    TopologicalSpace.MetrizableSpace X :=
    inferInstance
-- pseudonormal-countable-implies-normal: Countable pseudonormal spaces are normal
public theorem certf422e644b33ad611 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.PseudonormalSpace X] [_inst2 : Countable X] :
    NormalSpace X :=
    TopologyByExample.PseudonormalSpace.normal
-- pseudoradial-gdelta-points-implies-sequential: A space that is pseudoradial and has $G_\delta$ points is sequential
public theorem cert6457cdd2577f568a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.RadialMore.Pseudo X] (h2 : ∀ x : X, IsGδ ({x} : Set X)) :
    SequentialSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.r5_1 _ _ inferInstance h2 hn)
-- punctiform-implies-totally-path-disconnected: Punctiform spaces are totally path disconnected
public theorem cert44bd1a3371b1e30a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.PunctiformSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.PolishSpaces.punctiform_totallyPathDisconnected
-- punctiform-semilocally-contractible-implies-collectionwise-hausdorff: A space that is punctiform and semilocally contractible is collectionwise Hausdorff
public theorem certc479d41630296b86 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.SemiContractible (X)) :
    TopologyByExample.CollectionwiseHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T069 _ _ hn inferInstance h2)
-- punctiform-weakly-contractible-implies-countable-homeomorphism-group: A space that is punctiform and weakly contractible has a countable homeomorphism group
public theorem certb8172e7277056346 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.CountableHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T385 _ _ hn inferInstance h2)
-- punctiform-weakly-contractible-implies-not-countably-infinite: A space that is punctiform and weakly contractible is not countably infinite
public theorem certe87f98132b6197dc (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.PunctiformSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ¬(Cardinal.mk X = Cardinal.aleph0) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T623 _ _ hn inferInstance h2)
-- quasi-sober-hyperconnected-implies-has-generic-point: Every nonempty quasi-sober hyperconnected space has a generic point
public theorem certfbac8a5351ccb360 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : QuasiSober X] [_inst2 : PreirreducibleSpace X] [_inst3 : Nonempty X] :
    TopologyByExample.HasGenericPoint X :=
    TopologyByExample.HasGenericPoint.of_quasi_sober
-- quasi-sober-implies-well-filtered: Quasi-sober spaces are well-filtered
public theorem cert5da7ffbeb94c659b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : QuasiSober X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.SatF.wellFilteredSpace_of_quasiSober
-- r1-implies-coherent: R₁ spaces are coherent
public theorem cert92c193354d86c617 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : R1Space X] :
    TopologyByExample.CoherentSpace X :=
    TopologyByExample.R1Space.coherentSpace
-- r1-implies-r0: R₁ spaces are R₀
public theorem certfcb960b5765a10db (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : R1Space X] :
    R0Space X :=
    inferInstance
-- r1-t0-implies-t2: R₁ spaces satisfying the T₀ axiom are Hausdorff
public theorem cert0d39ad652c155d6a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : R1Space X] [_inst2 : T0Space X] :
    T2Space X :=
    TopologyByExample.t2_of_r1_t0
-- real-tvs-topology-implies-admits-topological-group-structure: A real TVS topology admits a topological group structure
public theorem cert192aee861836b4e9 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.RealVectorTopologySpace X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.group_of_vector
-- real-tvs-topology-implies-arc-connected: Spaces with a real TVS topology are arc connected
public theorem certf3b85ecbcf1a06c3 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.RealVectorTopologySpace X] :
    TopologyByExample.ArcConnectedSpace X :=
    TopologyByExample.arcConnected_of_vector
-- real-ultrafilter-criterion: An ultrafilter criterion for realcompactness
noncomputable example := @TopologyByExample.RealcompactSpace.of_real_ultrafilters
assert_standard_axioms TopologyByExample.RealcompactSpace.of_real_ultrafilters
-- realcompact-closed-subspaces: Closed subspaces of realcompact spaces are realcompact
noncomputable example := @TopologyByExample.IsClosed.realcompactSpace
assert_standard_axioms TopologyByExample.IsClosed.realcompactSpace
-- realcompact-implies-completely-regular: Realcompact spaces are completely regular
public theorem cert71722ef59cdd9733 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.RealcompactSpace X] :
    CompletelyRegularSpace X :=
    inferInstance
-- regular-gdelta-space-strategically-menger-implies-sigma-compact: Regular strategically Menger spaces in which closed sets are $G_\delta$ are $\sigma$-compact
public theorem cert94c44782e9f700d1 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : RegularSpace X] [_inst2 : TopologyByExample.GDeltaSpace X] (h3 : TopologyByExample.CoverGames.Wins .point .fin .history X) :
    SigmaCompactSpace X :=
    TopologyByExample.SatE.sigmaCompact_of_strategicallyMenger h3
-- regular-hereditarily-lindelof-strategically-menger-implies-sigma-compact: A space that is regular and is hereditarily Lindelöf and is strategically Menger is σ-compact
public theorem cert9984966ad65ad3de (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : RegularSpace X] [_inst2 : HereditarilyLindelofSpace X] (h3 : TopologyByExample.CoverGames.Wins .point .fin .history X) :
    SigmaCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k8_1 _ _ inferInstance inferInstance h3 hn)
-- regular-implies-semiregular: Regular spaces are semiregular
public theorem cert38bd674568569662 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : RegularSpace X] :
    TopologyByExample.SemiregularSpace X :=
    inferInstance
-- regular-normal-sigma-locally-finite-base-implies-perfectly-normal: Regular normal spaces with a σ-locally finite base are perfectly normal
public theorem certff0bab8c2b1ae620 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : RegularSpace X] [_inst2 : NormalSpace X] [_inst3 : TopologyByExample.SigmaLocallyFiniteBase X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.perfectlyNormalSpace_of_regularSpace_of_normalSpace_of_sigmaLocallyFiniteBase
-- regular-p-space-implies-pseudonormal: Regular P-spaces are pseudonormal
public theorem cert06ab1f76d40b41a1 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : RegularSpace X] [_inst2 : TopologyByExample.PSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_regular_pSpace
-- regular-sigma-locally-finite-base-implies-pseudometrizable: Regular spaces with a σ-locally finite base are pseudometrizable
public theorem cert398f25358415ee08 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : RegularSpace X] [_inst2 : TopologyByExample.SigmaLocallyFiniteBase X] :
    TopologicalSpace.PseudoMetrizableSpace X :=
    TopologyByExample.pseudoMetrizableSpace_of_sigmaLocallyFiniteBase
-- regular-sigma-relatively-compact-implies-sigma-compact: Regular σ-relatively compact spaces are σ-compact
public theorem cert79b0f04cd78bd96e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : RegularSpace X] [_inst2 : TopologyByExample.CoverGames.SigmaRelative X] :
    SigmaCompactSpace X :=
    TopologyByExample.SatE.regular_sigmaRelative_sigmaCompact
-- retract-countably-metacompact: Retracts of countably metacompact spaces are countably metacompact
noncomputable example := @TopologyByExample.countablyMetacompactSpace_of_retract
assert_standard_axioms TopologyByExample.countablyMetacompactSpace_of_retract
-- right-order-tail-not-omega-bounded: A right-order tail extension is never ω-bounded
noncomputable example := @TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
assert_standard_axioms TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- rigid-implies-compact-open-homeo-group: Rigid spaces have a compact-open topological homeomorphism group
public theorem cert1df3aa17b0d098f1 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.RigidSpace X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.HomeoGroups.rigid_compactOpenHomeoGroup
-- rothberger-topological-manifold-implies-cardinality-less-than-c: A space that is Rothberger and a topological manifold has cardinality less than $\mathfrak{c}$
public theorem cert094e40ce026aac5e (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .sequence X) (h2 : TopologyByExample.LocalModels.Manifold false X) :
    Cardinal.mk X < Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T140 _ _ hn h1 h2)
-- scattered-no-isolated-implies-not-dispersion-point: Scattered spaces without isolated points have no dispersion point
public theorem cert3c4887ea751cbc6a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.ScatteredSpace X] (h2 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    ¬(TopologyByExample.HasDispersionPoint X) :=
    TopologyByExample.PolishSpaces.scattered_no_isolated_not_hasDispersionPoint h2
-- scattered-second-countable-cdh-implies-discrete: Second countable scattered countable dense homogeneous spaces are discrete
public theorem cert19d38057c16d1ef3 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SecondCountableTopology X] [_inst2 : TopologyByExample.ScatteredSpace X] [_inst3 : TopologyByExample.CountableDenseHomogeneousSpace X] :
    DiscreteTopology X :=
    TopologyByExample.PolishSpaces.scattered_secondCountable_cdh_discrete
-- scattered-t0-implies-sober: Scattered T₀ spaces are sober
public theorem certb74d5247c6ed198b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.ScatteredSpace X] [_inst2 : T0Space X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.soberSpace_of_scatteredSpace
-- scattered-t1-abelian-homeo-implies-finite: Scattered T₁ spaces with an abelian homeomorphism group are finite
public theorem cert399fca710a5abe12 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.ScatteredSpace X] [_inst2 : T1Space X] [_inst3 : TopologyByExample.AbelianHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.scattered_t1_abelian_finite
-- scattered-t1-rigid-implies-subsingleton: Scattered T₁ rigid spaces have at most one point
public theorem certd308a1789ccd0a2b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.ScatteredSpace X] [_inst2 : T1Space X] [_inst3 : TopologyByExample.RigidSpace X] :
    Subsingleton X :=
    TopologyByExample.PolishSpaces.scattered_t1_rigid_subsingleton
-- schreier-cascade-group-countable-power-countably-compact: Countable powers of Schreier-cascade countably compact Hausdorff topological groups are countably compact
noncomputable example := @TopologyByExample.CascadeCountablyCompact.countablyCompactSpace_nat_pow_of_schreierCascade
assert_standard_axioms TopologyByExample.CascadeCountablyCompact.countablyCompactSpace_nat_pow_of_schreierCascade
-- second-countable-implies-countable-pi-weight: Second countable spaces have countable $\pi$-weight
public theorem cert946cb1ae3caf5e12 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SecondCountableTopology X] :
    TopologyByExample.CountablePiWeight X :=
    TopologyByExample.CountablePiWeight.of_second
-- second-countable-implies-hereditarily-separable: Second countable spaces are hereditarily separable
public theorem certe809c6118a5d12e6 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SecondCountableTopology X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.CompactHausdorff.secondCountable_hereditarilySeparable
-- second-countable-implies-lindelof: Second countable spaces are Lindelöf
public theorem certa298c1d896244cc8 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SecondCountableTopology X] :
    LindelofSpace X :=
    inferInstance
-- second-countable-implies-separable: Second countable spaces are separable
public theorem cert4f602d34cfc45aa8 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SecondCountableTopology X] :
    TopologicalSpace.SeparableSpace X :=
    inferInstance
-- second-countable-locally-compact-scott-d-space-implies-sober: Second countable locally compact dcpos in the Scott topology are sober
public theorem certcdcb222802dbf41c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SecondCountableTopology X] [_inst2 : LocallyCompactSpace X] [_inst3 : TopologyByExample.ScottTopologySpace X] [_inst4 : TopologyByExample.DSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.SecondScott.soberSpace
-- second-countable-t0-implies-cardinality-at-most-2-to-c: Every second countable T₀ space has cardinality at most $2^{\mathfrak{c}}$
public theorem cert9cfe83e39c53713e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SecondCountableTopology X] [_inst2 : T0Space X] :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.cardinalityAtMostTwoToContinuum_of_secondCountable_t0
-- selection-continuous-images: Continuous-image characterisations of Hurewicz and Menger spaces
noncomputable example := @TopologyByExample.SelectionPrinciples.continuous_image_characterisations
assert_standard_axioms TopologyByExample.SelectionPrinciples.continuous_image_characterisations
-- semi-hausdorff-not-subsingleton-implies-not-hyperconnected: A semi-Hausdorff space with at least two points cannot be hyperconnected
public theorem cert693736ed10be9365 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.SemiHausdorffSpace X] (h2 : ¬(Subsingleton X)) :
    ¬(PreirreducibleSpace X) :=
    TopologyByExample.SemiHausdorffSpace.not_hyperconnected h2
-- semilocally-contractible-implies-open-path-components: A space that is semilocally contractible has open path components
public theorem certe2945addc6f4e843 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) :
    TopologyByExample.LocalHomotopy.OpenPathComponents (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a2_4 _ _ h1 hn)
-- semilocally-contractible-stone-space-implies-not-has-nontrivial-convergent-sequence: A space that is semilocally contractible and a Stone space has no nontrivial convergent sequence
public theorem certe2a3cb44bc9e805d (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) (h2 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T456 _ _ hn h1 h2)
-- semilocally-contractible-stonean-implies-artinian: A space that is semilocally contractible and Stonean is Artinian
public theorem cert6166857bdf213f39 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) (h2 : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) :
    TopologyByExample.ArtinianSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T180 _ _ hn h1 h2)
-- semilocally-contractible-totally-path-disconnected-implies-semi-hausdorff: A space that is semilocally contractible and totally path disconnected is semi-Hausdorff
public theorem cert6b794b15035e64ee (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [_inst1 : TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.SemiHausdorffSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T603 _ _ hn h1 inferInstance)
-- semilocally-contractible-totally-path-disconnected-implies-unique-sequential-limits: A space that is semilocally contractible and totally path disconnected has unique sequential limits
public theorem certf22e5225b9d56735 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [_inst1 : TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.UniqueSequentialLimitsSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T430 _ _ h1 inferInstance hn)
-- semilocally-contractible-totally-separated-implies-alpha-1-5: A space that is semilocally contractible and totally separated is $\alpha_{1.5}$
public theorem certf069631e1754dae6 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [_inst1 : TotallySeparatedSpace X] :
    TopologyByExample.Alpha.Space .half X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T358 _ _ hn h1 inferInstance)
-- semilocally-contractible-totally-separated-implies-pseudonormal: A space that is semilocally contractible and totally separated is pseudonormal
public theorem certfb21ebe5817a1171 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [_inst1 : TotallySeparatedSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T421 _ _ hn h1 inferInstance)
-- semilocally-contractible-totally-separated-implies-strongly-choquet: A space that is semilocally contractible and totally separated is strongly Choquet
public theorem cert0382e2d92772545b (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) [_inst1 : TotallySeparatedSpace X] :
    TopologyByExample.StronglyChoquetSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T395 _ _ h1 hn inferInstance)
-- semimetrizable-implies-first-countable: Semimetrizable spaces are first countable
public theorem cert2e560b279a94b704 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.Develop.Semi X] :
    FirstCountableTopology X :=
    TopologyByExample.Develop.semi_first
-- semimetrizable-implies-subparacompact: Semimetrizable spaces are subparacompact
public theorem certecb8cb814add0143 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.Develop.Semi X] :
    TopologyByExample.SubparacompactSpace X :=
    TopologyByExample.SatV2.subparacompact_of_semi
-- semimetrizable-spectral-implies-not-cardinality-2-to-c: A space that is semimetrizable and spectral does not have cardinality equal to $2^{\mathfrak c}$
public theorem cert000c33575a086fee (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.Develop.Semi X] [_inst2 : SpectralSpace X] :
    ¬(Cardinal.mk X = 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T494 _ _ hn inferInstance inferInstance)
-- semimetrizable-ultraparacompact-implies-sober: A space that is semimetrizable and ultraparacompact is sober
public theorem cert7e89d3679d3fd5b3 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.Develop.Semi X] [_inst2 : TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.SoberSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T393 _ _ inferInstance hn inferInstance)
-- separable-cdh-implies-t0: Separable countable dense homogeneous spaces are T₀
public theorem certe26bb24e38c1351d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.SeparableSpace X] [_inst2 : TopologyByExample.CountableDenseHomogeneousSpace X] :
    T0Space X :=
    TopologyByExample.separable_cdh_t0Space
-- separable-compression-weakly-contractible-implies-arc-connected: A space that has a separable metrizable compression and is weakly contractible is arc connected
public theorem cert270360fe7a4e0fe7 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.SeparableCompression X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.ArcConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T484 _ _ hn inferInstance h2)
-- separable-countable-pi-character-implies-countable-pi-weight: Countable $\pi$-character on a separable space gives countable $\pi$-weight
public theorem cert48bdeceb26627749 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.SeparableSpace X] [_inst2 : TopologyByExample.CountablePiCharacter X] :
    TopologyByExample.CountablePiWeight X :=
    TopologyByExample.Cardinals.countablePiWeight_of_separable
-- separable-implies-countable-chain-condition: Separable spaces satisfy the countable chain condition
public theorem cert04b2e09ce2d0ffd2 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_separableSpace
-- separable-implies-density-at-most-c: Separable spaces have density at most continuum
public theorem cert879a0c3cd1b19613 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.SeparableSpace X] :
    TopologyByExample.Cardinals.density X ≤ Cardinal.continuum :=
    TopologyByExample.SmallDensity.of_separable
-- separable-locally-connected-lindelof-homogeneous-t1-nondegenerate-biconnected-implies-not-cdh: Separable locally connected Lindelof homogeneous nondegenerate T1 biconnected spaces are not countable dense homogeneous
public theorem cert245000503b22f01e (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.SeparableSpace X] [_inst2 : LocallyConnectedSpace X] [_inst3 : LindelofSpace X] [_inst4 : TopologyByExample.HomogeneousSpace X] [_inst5 : T1Space X] [_inst6 : Nontrivial X] [_inst7 : TopologyByExample.BiconnectedSpace X] :
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) :=
    TopologyByExample.not_cdh_of_separable_locallyConnected_lindelof_homogeneous_t1_biconnected
-- separable-metacompact-implies-lindelof: Separable and Metacompact implies lindelof
public theorem cert85946fe74fc5de40 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.SeparableSpace X] [_inst2 : TopologyByExample.MetacompactSpace X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_metacompactSpace
-- separable-t1-cdh-torsion-implies-discrete: Separable T1 countable dense homogeneous spaces with torsion homeomorphism group are discrete
public theorem certcff6f2e3f6570cd0 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.SeparableSpace X] [_inst2 : T1Space X] [_inst3 : TopologyByExample.CountableDenseHomogeneousSpace X] [_inst4 : TopologyByExample.TorsionHomeomorphismGroup X] :
    DiscreteTopology X :=
    TopologyByExample.HomeoGroups.separable_t1_cdh_torsion_discrete
-- sequential-implies-countable-tightness: Sequential spaces have countable tightness
public theorem certdc6b98e1cd3c8128 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SequentialSpace X] :
    TopologyByExample.CountablyTightSpace X :=
    TopologyByExample.CompactHausdorff.sequential_countablyTight
-- sequential-inverse-limit-nonempty: Nonemptiness of sequential inverse limits
noncomputable example := @TopologyByExample.SequentialInverseLimit.nonempty_carrier
assert_standard_axioms TopologyByExample.SequentialInverseLimit.nonempty_carrier
-- sequential-sequentially-discrete-implies-discrete: Sequentially discrete sequential spaces are discrete
public theorem cert7b031a18d08e436c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SequentialSpace X] [_inst2 : TopologyByExample.SequentiallyDiscreteSpace X] :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_sequentialSpace_of_sequentiallyDiscreteSpace
-- sequential-unique-sequential-limits-implies-kc: Sequential spaces with unique sequential limits are KC
public theorem certa4bb8c1f338e6041 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SequentialSpace X] [_inst2 : TopologyByExample.UniqueSequentialLimitsSpace X] :
    TopologyByExample.KCSpace X :=
    TopologyByExample.kcSpace_of_sequentialSpace_uniqueSequentialLimitsSpace
-- sequentially-discrete-hereditarily-lindelof-implies-anticompact: Hereditarily Lindelöf sequentially discrete spaces are anticompact
public theorem cert128831c39ac1d3fe (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.SequentiallyDiscreteSpace X] [_inst2 : HereditarilyLindelofSpace X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.SequentiallyDiscreteSpace.anticompactSpace_of_hereditarilyLindelofSpace
-- sequentially-discrete-implies-totally-path-disconnected: Sequentially discrete spaces are totally path disconnected
public theorem cert90797d17b9e55476 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.SequentiallyDiscreteSpace.totallyPathDisconnectedSpace
-- sequentially-discrete-scattered-implies-anticompact: Scattered sequentially discrete spaces are anticompact
public theorem certbdb59cdb0b73e4ae (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.SequentiallyDiscreteSpace X] [_inst2 : TopologyByExample.ScatteredSpace X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.SequentiallyDiscreteSpace.anticompactSpace_of_scatteredSpace
-- sequentially-discrete-weakly-contractible-implies-continuum-space: A space that is sequentially discrete and weakly contractible is a continuum
public theorem cert17bf4bcf0ea3bab1 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T845 _ _ hn inferInstance h2)
-- sequentially-discrete-weakly-locally-simply-connected-implies-core-compact: A space that is sequentially discrete and weakly locally simply connected is core-compact
public theorem certab56754ae755669f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.CoreCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T239 _ _ hn inferInstance h2)
-- sierpinski-theorem: Sierpiński's theorem on countable partitions of continua
noncomputable example := @IsPreconnected.subsingleton_setOf_inter_nonempty
assert_standard_axioms IsPreconnected.subsingleton_setOf_inter_nonempty
-- sigma-centred-nsv-implies-nsv: Every $\sigma$-centred NSV tower is an NSV ccc tower
noncomputable example := @TopologyByExample.OrdinalCombinatorics.existsNSVTower_of_existsSigmaCentredNSVTower
assert_standard_axioms TopologyByExample.OrdinalCombinatorics.existsNSVTower_of_existsSigmaCentredNSVTower
-- sigma-compact-baire-punctiform-torsion-homeo-implies-finite: Second-countable Hausdorff σ-compact punctiform Baire spaces with a torsion homeomorphism group are finite
public theorem cert271d1763295f4f90 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.PunctiformSpace X] [_inst2 : T2Space X] [_inst3 : SecondCountableTopology X] [_inst4 : BaireSpace X] [_inst5 : SigmaCompactSpace X] [_inst6 : TopologyByExample.TorsionHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.baire_punctiform_torsion_finite
-- sigma-compact-product-cofinitely-compact: A σ-compact product of nonempty spaces has only finitely many non-compact factors
noncomputable example := @TopologyByExample.finite_setOf_not_compactSpace_of_sigmaCompactSpace_pi
assert_standard_axioms TopologyByExample.finite_setOf_not_compactSpace_of_sigmaCompactSpace_pi
-- sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible: Nowhere locally compact σ-compact Hausdorff Baire spaces are not contractible
public theorem cert6f13e7d1b4b2add4 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T2Space X] [_inst2 : BaireSpace X] [_inst3 : SigmaCompactSpace X] [_inst4 : TopologyByExample.NowhereLocallyCompactSpace X] :
    ¬(ContractibleSpace X) :=
    TopologyByExample.PolishSpaces.sigmaCompact_t2_baire_nowhereLocallyCompact_not_contractible
-- sigma-compact-t2-implies-metacompact: Hausdorff sigma-compact spaces are metacompact
public theorem cert49d81b5441ca7580 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SigmaCompactSpace X] [_inst2 : T2Space X] :
    TopologyByExample.MetacompactSpace X :=
    TopologyByExample.metacompactSpace_of_sigmaCompactSpace_of_t2Space
-- sigma-compact-t2-normal-biconnected-implies-subsingleton: σ-compact normal Hausdorff biconnected spaces have at most one point
public theorem cert0f00233e969c7dda (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SigmaCompactSpace X] [_inst2 : T2Space X] [_inst3 : NormalSpace X] [_inst4 : TopologyByExample.BiconnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_sigmaCompactSpace_of_t2Space_of_normalSpace_of_biconnectedSpace
-- sigma-locally-finite-base-implies-sigma-locally-finite-k-network: A σ-locally finite base is a σ-locally finite $k$-network
public theorem cert6b0719c08934980f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.SigmaLocallyFiniteBase X] :
    TopologyByExample.SigmaLocallyFiniteKNetwork X :=
    TopologyByExample.SigmaLocallyFiniteKNetwork.of_basis
-- sigma-locally-finite-network-lindelof-implies-countable-network: A σ-locally finite network in a Lindelöf space is countable
public theorem certe2a501b99fc6a4fc (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.SigmaLocallyFiniteNetwork X] [_inst2 : LindelofSpace X] :
    TopologyByExample.CountableNetwork X :=
    TopologyByExample.SigmaLocallyFiniteNetwork.countable_of_lindelof
-- sigma-locally-finite-network-no-nontrivial-convergent-sequence-implies-anticompact: Spaces with a σ-locally finite network and no nontrivial convergent sequence are anticompact
public theorem certb7a48a36b737b054 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) [_inst1 : TopologyByExample.SigmaLocallyFiniteNetwork X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.SatN.anticompactSpace_of_sigmaLocallyFiniteNetwork h1
-- simply-connected-implies-abelian-fundamental-group: Simply connected spaces have abelian fundamental group
public theorem certb92e266fcb2c7db8 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SimplyConnectedSpace X] :
    TopologyByExample.AbelianFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.simplyConnected_abelianFundamentalGroup
-- simply-connected-implies-connected: Simply connected spaces are connected
public theorem cert88fa517caaf876a3 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SimplyConnectedSpace X] :
    PreconnectedSpace X :=
    TopologyByExample.CWComplexes.simplyConnected_connected
-- simply-connected-implies-path-connected: Simply connected spaces are path connected
public theorem certf237292605107efa (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SimplyConnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    TopologyByExample.CWComplexes.simplyConnected_pathPreconnected
-- simply-connected-implies-weakly-locally-simply-connected: Simply connected spaces are weakly locally simply connected
public theorem cert67c081df98d3f3d6 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SimplyConnectedSpace X] :
    TopologyByExample.LocalHomotopy.WeakLocalSimple (X) :=
    TopologyByExample.LocalHomotopy.weak_of_simple
-- sine-resolution-path-obstruction: Paths cannot leave an inserted sine interval
noncomputable example := @TopologyByExample.SineInsertion.projection_eq_of_joined
assert_standard_axioms TopologyByExample.SineInsertion.projection_eq_of_joined
-- slh-t1-connected-not-tpd-implies-path-connected: Connected T1 strongly locally homogeneous spaces with nonconstant paths are path connected
public theorem certe1ff9003013c79d0 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.StronglyLocallyHomogeneousSpace X] [_inst2 : T1Space X] [_inst3 : PreconnectedSpace X] (h4 : ¬(TopologyByExample.TotallyPathDisconnectedSpace X)) :
    TopologyByExample.PathPreconnectedSpace X :=
    TopologyByExample.HomeoGroups.slh_t1_connected_not_totallyPathDisconnected_pathPreconnected h4
-- smyth-powerdomain-compact: Compactness of the Smyth powerdomain
public theorem certad72fadd9d320394 (X : Type u) [_inst0 : TopologicalSpace X] :
    (CompactSpace (TopologyByExample.SmythPowerdomain X)) ↔ (CompactSpace X) :=
    TopologyByExample.SmythPowerdomain.compactSpace_iff
-- smyth-powerdomain-scott: The Smyth powerdomain of a metrizable space is a Scott space
public theorem cert352105b3f09ea968 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologicalSpace.MetrizableSpace X) → (TopologyByExample.ScottTopologySpace (TopologyByExample.SmythPowerdomain X))) :=
    TopologyByExample.SmythPowerdomain.scottTopologySpace
-- smyth-powerdomain-second-countable: The Smyth powerdomain of a second-countable space is second countable
public theorem cert6a79bd33b451dec6 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SecondCountableTopology X] :
    SecondCountableTopology (TopologyByExample.SmythPowerdomain X) :=
    TopologyByExample.SmythPowerdomain.secondCountableTopology
-- sober-hyperconnected-nonempty-implies-contractible: Nonempty sober hyperconnected spaces are contractible
public theorem cert38654956c46ae73a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.SoberSpace X] [_inst2 : PreirreducibleSpace X] [_inst3 : Nonempty X] :
    ContractibleSpace X :=
    TopologyByExample.SpecializationContractions.sober_hyperconnected_contractible
-- sober-hyperconnected-nonempty-implies-h-space: Nonempty sober hyperconnected spaces admit H-space structures
public theorem cert6e9d1481429f7213 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.SoberSpace X] [_inst2 : PreirreducibleSpace X] [_inst3 : Nonempty X] :
    TopologyByExample.AdmitsHSpaceStructure X :=
    TopologyByExample.sober_preirreducible_admitsHSpace
-- sober-implies-quasi-sober: Sober spaces are quasi-sober
public theorem cert970c932af3ad5770 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.SoberSpace X] :
    QuasiSober X :=
    inferInstance
-- sober-implies-well-filtered: Sober spaces are well-filtered
public theorem certc63114b59b2d1bda (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.SoberSpace X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.wellFilteredSpace_of_soberSpace
-- spectral-implies-compact-open-basis: Spectral spaces have a basis of compact open sets
public theorem cert7832874b0cf3ef3c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SpectralSpace X] :
    PrespectralSpace X :=
    TopologyByExample.Spectral.prespectral
-- spectral-implies-sober: Spectral spaces are sober
public theorem certcaab6911c0a45973 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : SpectralSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.Spectral.sober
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
public theorem certdb869e9008a71211 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    SpectralSpace X :=
    TopologyByExample.Spectral.of_stone h1
-- stonean-implies-compact: Every space that is Stonean is compact
public theorem cert28dd5c3af52e4843 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) :
    CompactSpace X :=
    TopologyByExample.PropertyCombinations.Stonean.toCompact h1
-- stonean-weakly-locally-simply-connected-implies-finite: A space that is Stonean and weakly locally simply connected is finite
public theorem certf5af00e79fcf1f87 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) (h2 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    Finite X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T001 _ _ hn h1 h2)
-- strategically-k-menger-implies-k-menger: Strategically k-Menger spaces are k-Menger
public theorem cert0a395ce4fd7fd417 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .history X) :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    TopologyByExample.CoverGames.Wins.selection h1
-- strategically-rothberger-gdelta-points-implies-countable: Strategically Rothberger spaces with Gδ points are countable
public theorem cert0f399261eee5c872 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ∀ x : X, IsGδ ({x} : Set X)) (h2 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    Countable X :=
    TopologyByExample.SatE.countable_of_strategicallyRothberger_gdeltaPoints h1 h2
-- strategically-rothberger-implies-rothberger: Strategically Rothberger spaces are Rothberger
public theorem cert505db8ef4b051b42 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    TopologyByExample.CoverGames.Wins .point .one .sequence X :=
    TopologyByExample.CoverGames.Wins.selection h1
-- strongly-2-homogeneous-abelian-t0-implies-discrete: Strongly 2-homogeneous T0 spaces with an abelian homeomorphism group are discrete
public theorem cert32fec1bfff5f6b4f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.StronglyTwoHomogeneousSpace X] [_inst2 : TopologyByExample.AbelianHomeomorphismGroup X] [_inst3 : T0Space X] :
    DiscreteTopology X :=
    TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_abelian_t0_discrete
-- strongly-2-homogeneous-van-douwen-d-space-implies-t1: A space that is strongly 2-homogeneous and a D-space in the sense of van Douwen is T₁
public theorem cert3cfcfd598ecc8a1c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.StronglyTwoHomogeneousSpace X] (h2 : TopologyByExample.VanDouwenDSpace (X)) :
    T1Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T724 _ _ inferInstance hn h2)
-- strongly-connected-functionally-hausdorff-implies-subsingleton: A strongly connected, functionally Hausdorff space has at most one point
public theorem certbc85af5473a16021 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.StronglyConnectedSpace X] [_inst2 : TopologyByExample.FunctionallyHausdorffSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_stronglyConnectedSpace_of_functionallyHausdorffSpace
-- strongly-connected-implies-f-space: Every strongly connected space is an F-space
public theorem certe58eef7ad2d27b76 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.FSpace X :=
    TopologyByExample.stronglyConnected_fSpace
-- strongly-connected-topological-manifold-implies-subsingleton: A space that is strongly connected and a topological manifold has at most one point
public theorem cert6978e4dea78d3aa2 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.StronglyConnectedSpace X] (h2 : TopologyByExample.LocalModels.Manifold false X) :
    Subsingleton X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T362 _ _ inferInstance hn h2)
-- strongly-connected-ultraparacompact-implies-unique-path-class: A space that is strongly connected and ultraparacompact has a unique path class for each pair of points
public theorem cert8caeeebd6d29443a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.StronglyConnectedSpace X] [_inst2 : TopologyByExample.UltraparacompactSpace X] :
    IsEmpty X ∨ SimplyConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T294 _ _ inferInstance inferInstance hn)
-- strongly-connected-ultraparacompact-implies-weakly-locally-compact: A space that is strongly connected and ultraparacompact is weakly locally compact
public theorem cert40c7faf9d4a7dc39 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.StronglyConnectedSpace X] [_inst2 : TopologyByExample.UltraparacompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T616 _ _ inferInstance inferInstance hn)
-- strongly-paracompact-implies-paracompact: Strongly paracompact spaces are paracompact
public theorem cert516f8c38109e519c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.StronglyParacompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompact_of_strong
-- submetrizable-lindelof-implies-separable-compression: Lindelöf submetrizable spaces have a separable metrizable compression
public theorem certbae257fd89dac36b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.SubmetrizableSpace X] [_inst2 : LindelofSpace X] :
    TopologyByExample.SeparableCompression X :=
    TopologyByExample.SeparableCompression.of_lindelof
-- subsingleton-hfpp-implies-contractible: Subsingleton spaces with the homeomorphism fixed-point property are contractible
public theorem cert39108c3818b048fb (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Subsingleton X] [_inst2 : TopologyByExample.HomeomorphismFixedPointProperty X] :
    ContractibleSpace X :=
    TopologyByExample.CWComplexes.subsingleton_hfpp_contractible
-- subsingleton-implies-abelian-homeomorphism-group: Spaces with at most one point have an abelian homeomorphism group
public theorem cert4c79427806f54d9c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Subsingleton X] :
    TopologyByExample.AbelianHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.subsingleton_abelianHomeomorphismGroup
-- subsingleton-implies-aspherical: Subsingleton spaces are aspherical
public theorem cert6df9dc2db1e0fbac (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Subsingleton X] :
    TopologyByExample.AsphericalSpace X :=
    TopologyByExample.CWComplexes.subsingleton_aspherical
-- subsingleton-implies-biconnected: Spaces with at most one point are biconnected
public theorem certd6662825a1bc11c6 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Subsingleton X] :
    TopologyByExample.BiconnectedSpace X :=
    inferInstance
-- subsingleton-implies-finite: Spaces with at most one point are finite
public theorem certb1596dc548ca6624 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Subsingleton X] :
    Finite X :=
    inferInstance
-- subsingleton-implies-open-orbits: Spaces with at most one point have open homeomorphism orbits
public theorem certf1d69056ceb912a0 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Subsingleton X] :
    TopologyByExample.OpenOrbitsSpace X :=
    TopologyByExample.HomeoGroups.subsingleton_openOrbitsSpace
-- subsingleton-implies-rigid: Every subsingleton space is rigid
public theorem cert420b7a2302e24bcf (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Subsingleton X] :
    TopologyByExample.RigidSpace X :=
    TopologyByExample.subsingleton_rigidSpace
-- subsingleton-implies-torsion-free-homology: Subsingleton spaces have torsion-free homology
public theorem certd6c59fa47ca55da1 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Subsingleton X] :
    TopologyByExample.TorsionFreeHomologySpace X :=
    TopologyByExample.CWComplexes.subsingleton_torsionFreeHomology
-- subsingleton-not-contractible-implies-euler-characteristic-zero: Non-contractible subsingleton spaces have Euler characteristic zero
public theorem certa567b8c8f3c5c261 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Subsingleton X] (h2 : ¬(ContractibleSpace X)) :
    TopologyByExample.EulerCharacteristicZeroSpace X :=
    TopologyByExample.CWComplexes.subsingleton_not_contractible_eulerCharacteristicZero h2
-- subspace-completely-regular: Subspaces of completely regular spaces are completely regular
noncomputable example := @Topology.IsInducing.completelyRegularSpace
assert_standard_axioms Topology.IsInducing.completelyRegularSpace
-- subspace-regular: Subspaces of regular spaces are regular
noncomputable example := @Topology.IsInducing.regularSpace
assert_standard_axioms Topology.IsInducing.regularSpace
-- sum-abelian-summand-finite-homeo: Sums distinguished by commutativity preserve finite homeomorphism groups
public theorem cert1ba0e109f658d364 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((PreconnectedSpace X) → (TopologyByExample.AbelianHomeomorphismGroup Y) → (TopologyByExample.FiniteHomeomorphismGroup X) → (TopologyByExample.FiniteHomeomorphismGroup Y) → (TopologyByExample.AbelianHomeomorphismGroup X) ∨ (TopologyByExample.FiniteHomeomorphismGroup (X ⊕ Y))) :=
    fun hc ha h0 h1 ↦ Or.elim (Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)) Or.inl fun hn ↦ Or.inr (by let _ := hc; let _ := ha; let _ := h0; let _ := h1; exact TopologyByExample.HomeoGroups.sum_finiteHomeo_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_nonabelian_abelian (X := X) (Y := Y) hn))
-- sum-abelian-summand-finitely-many-orbits-right: Sums distinguished by commutativity reflect finitely many orbits to the right
public theorem cert43059a90a354180d (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((PreconnectedSpace X) → (TopologyByExample.AbelianHomeomorphismGroup Y) → (TopologyByExample.FinitelyManyOrbitsSpace (X ⊕ Y)) → (TopologyByExample.AbelianHomeomorphismGroup X) ∨ (TopologyByExample.FinitelyManyOrbitsSpace Y)) :=
    fun hc ha h0 ↦ Or.elim (Classical.em (TopologyByExample.AbelianHomeomorphismGroup X)) Or.inl fun hn ↦ Or.inr (by let _ := hc; let _ := ha; let _ := h0; exact (TopologyByExample.HomeoGroups.sum_finitelyManyOrbits_reflects_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_nonabelian_abelian (X := X) (Y := Y) hn)).2)
-- sum-alexandrov: A disjoint sum is Alexandrov iff both summands are
public theorem cert2d5179d5a55725af (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (AlexandrovDiscrete (X ⊕ Y)) ↔ (AlexandrovDiscrete X) ∧ (AlexandrovDiscrete Y) :=
    TopologyByExample.alexandrovDiscrete_sum_iff
-- sum-aspherical: A disjoint sum is aspherical iff both summands are
public theorem cert42ea80672f69ac74 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (TopologyByExample.AsphericalSpace (X ⊕ Y)) ↔ (TopologyByExample.AsphericalSpace X) ∧ (TopologyByExample.AsphericalSpace Y) :=
    TopologyByExample.CWComplexes.sum_aspherical_iff
-- sum-b-space: A disjoint sum is $B$-space iff both summands are
public theorem certf5f1d48adad624c3 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (TopologyByExample.BSpace (X ⊕ Y)) ↔ (TopologyByExample.BSpace X) ∧ (TopologyByExample.BSpace Y) :=
    TopologyByExample.bSpace_sum_iff
-- sum-baire: A disjoint sum is Baire iff both summands are
public theorem certbb7cb8fc7d051dfa (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (BaireSpace (X ⊕ Y)) ↔ (BaireSpace X) ∧ (BaireSpace Y) :=
    TopologyByExample.baireSpace_sum_iff
-- sum-c-space: A disjoint sum is $C$-space iff both summands are
public theorem certe4aa802484ce64de (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (TopologyByExample.CSpace (X ⊕ Y)) ↔ (TopologyByExample.CSpace X) ∧ (TopologyByExample.CSpace Y) :=
    TopologyByExample.cSpace_sum_iff
-- sum-compact-open-homeo-group-reflects: Disjoint sum reflects having a compact-open topological homeomorphism group
public theorem certc1580db848a8d112 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.CompactOpenHomeoGroup (X ⊕ Y)) → (TopologyByExample.CompactOpenHomeoGroup X)) ∧ ((TopologyByExample.CompactOpenHomeoGroup (X ⊕ Y)) → (TopologyByExample.CompactOpenHomeoGroup Y)) :=
    ⟨fun h ↦ (let _ := h; TopologyByExample.sum_compactOpenHomeoGroup_reflects_left (X := X) (Y := Y)), fun h ↦ (let _ := h; TopologyByExample.sum_compactOpenHomeoGroup_reflects_right (X := X) (Y := Y))⟩
-- sum-completely-normal: A disjoint sum is completely normal iff both summands are
public theorem certfb432785b454b648 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (CompletelyNormalSpace (X ⊕ Y)) ↔ (CompletelyNormalSpace X) ∧ (CompletelyNormalSpace Y) :=
    TopologyByExample.completelyNormalSpace_sum_iff
-- sum-completely-regular: A disjoint sum is completely regular iff both summands are
public theorem cert998bb3dd1e5b6703 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (CompletelyRegularSpace (X ⊕ Y)) ↔ (CompletelyRegularSpace X) ∧ (CompletelyRegularSpace Y) :=
    TopologyByExample.completelyRegularSpace_sum_iff
-- sum-connected-homogeneous-compact-not-linearly-orderable: Adding a compact summand to a connected homogeneous noncompact space prevents orderability
public theorem certbbec7136d0fa9671 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty Y] :
    ((PreconnectedSpace X) → (TopologyByExample.HomogeneousSpace X) → (CompactSpace Y) → (∃ o : LinearOrder (X ⊕ Y), @OrderTopology (X ⊕ Y) _ o.toPreorder) → (CompactSpace X)) :=
    fun hc hh hk ho ↦ Classical.byContradiction fun hn ↦ by let _ := hc; let _ := hh; let _ := hk; exact TopologyByExample.PolishSpaces.homogeneousSumCompact_not_linearlyOrderable hn ho
-- sum-countable-chain-condition: A disjoint sum satisfies the countable chain condition iff both summands do
public theorem cert98c73a575330f500 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (∀ S : Set (Set (X ⊕ Y)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.ccc_sum_iff
-- sum-countable-dimensional: A disjoint sum is countable-dimensional iff both summands are
public theorem cert38f2b987e635fd42 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (TopologyByExample.CountableDimensionalSpace (X ⊕ Y)) ↔ (TopologyByExample.CountableDimensionalSpace X) ∧ (TopologyByExample.CountableDimensionalSpace Y) :=
    TopologyByExample.PolishSpaces.sum_countableDimensional_iff
-- sum-countable-extent: A disjoint sum has countable extent iff both summands do
public theorem cert09983fa73c8d6221 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (∀ s : Set (X ⊕ Y), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) ↔ (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) ∧ (∀ s : Set Y, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.countableExtent_sum_iff
-- sum-ctd-abelian-homeo: Invariant-summand sum preserves abelian homeomorphism group (sum-ctd)
public theorem certa73b7f10212b0463 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nontrivial X] [_inst3 : Nonempty Y] :
    ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.AbelianHomeomorphismGroup X) → (TopologyByExample.AbelianHomeomorphismGroup Y) → (TopologyByExample.AbelianHomeomorphismGroup (X ⊕ Y))) :=
    fun hc htd h1 h2 ↦ by let _ := hc; let _ := htd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_abelian_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_nontrivial_totallyDisconnected (X := X) (Y := Y))
-- sum-ctd-countable-homeo: Invariant-summand sum preserves countable homeomorphism group (sum-ctd)
public theorem cert5d975f794c5dec35 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nontrivial X] [_inst3 : Nonempty Y] :
    ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.CountableHomeomorphismGroup X) → (TopologyByExample.CountableHomeomorphismGroup Y) → (TopologyByExample.CountableHomeomorphismGroup (X ⊕ Y))) :=
    fun hc htd h1 h2 ↦ by let _ := hc; let _ := htd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_countableHomeo_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_nontrivial_totallyDisconnected (X := X) (Y := Y))
-- sum-ctd-open-orbits-right: Invariant-summand sum reflects open orbits to right summand (sum-ctd)
public theorem cert57d3d3a33b3f6ade (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nontrivial X] [_inst3 : Nonempty Y] :
    ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.OpenOrbitsSpace (X ⊕ Y)) → (TopologyByExample.OpenOrbitsSpace Y)) :=
    fun hc htd h1 ↦ by let _ := hc; let _ := htd; let _ := h1; exact (TopologyByExample.HomeoGroups.sum_openOrbits_reflects_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_nontrivial_totallyDisconnected (X := X) (Y := Y))).2
-- sum-ctd-rigid: Invariant-summand sum preserves rigid (sum-ctd)
public theorem cert4ae785fd9d0cedcb (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nontrivial X] [_inst3 : Nonempty Y] :
    ((PreconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TopologyByExample.RigidSpace X) → (TopologyByExample.RigidSpace Y) → (TopologyByExample.RigidSpace (X ⊕ Y))) :=
    fun hc htd h1 h2 ↦ by let _ := hc; let _ := htd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_rigid_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_nontrivial_totallyDisconnected (X := X) (Y := Y))
-- sum-cw-complex: A disjoint sum is a CW-complex iff both summands are
public theorem cert28a917bceb92d2ba (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (TopologyByExample.CWComplexSpace (X ⊕ Y)) ↔ (TopologyByExample.CWComplexSpace X) ∧ (TopologyByExample.CWComplexSpace Y) :=
    TopologyByExample.CWComplexes.sum_cwComplexSpace_iff
-- sum-d-space: A disjoint sum is $d$-space iff both summands are
public theorem cert2e1bc73893fc1bc0 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (TopologyByExample.DSpace (X ⊕ Y)) ↔ (TopologyByExample.DSpace X) ∧ (TopologyByExample.DSpace Y) :=
    TopologyByExample.dSpace_sum_iff
-- sum-dn-countable-homeo: Invariant-summand sum preserves countable homeomorphism group (sum-dn)
public theorem cert51ecab9216527683 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((DiscreteTopology X) → (TopologyByExample.CountableHomeomorphismGroup X) → (TopologyByExample.CountableHomeomorphismGroup Y) → (TopologyByExample.HasIsolatedPoint Y) ∨ (TopologyByExample.CountableHomeomorphismGroup (X ⊕ Y))) :=
    fun hd h1 h2 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint Y)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_countableHomeo_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_discrete_noIso (X := X) (Y := Y) hno))
-- sum-dn-finite-homeo: Invariant-summand sum preserves finite homeomorphism group (sum-dn)
public theorem certf4e911d1d90ea856 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((DiscreteTopology X) → (TopologyByExample.FiniteHomeomorphismGroup X) → (TopologyByExample.FiniteHomeomorphismGroup Y) → (TopologyByExample.HasIsolatedPoint Y) ∨ (TopologyByExample.FiniteHomeomorphismGroup (X ⊕ Y))) :=
    fun hd h1 h2 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint Y)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_finiteHomeo_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_discrete_noIso (X := X) (Y := Y) hno))
-- sum-dn-hfpp-right: Invariant-summand sum inherits HFPP from right summand (sum-dn)
public theorem cert84ef38b5dd93f4f1 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((DiscreteTopology X) → (TopologyByExample.HomeomorphismFixedPointProperty Y) → (TopologyByExample.HasIsolatedPoint Y) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (X ⊕ Y))) :=
    fun hd h1 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint Y)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; exact TopologyByExample.HomeoGroups.sum_hfpp_of_right_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_discrete_noIso (X := X) (Y := Y) hno))
-- sum-finite-homeo-reflects: Disjoint sum reflects having a finite homeomorphism group
public theorem certdd8991ca22205e28 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.FiniteHomeomorphismGroup (X ⊕ Y)) → (TopologyByExample.FiniteHomeomorphismGroup X)) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (X ⊕ Y)) → (TopologyByExample.FiniteHomeomorphismGroup Y)) :=
    ⟨fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.sum_finiteHomeo_reflects (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.sum_finiteHomeo_reflects (X := X) (Y := Y)).2)⟩
-- sum-finite: Disjoint sums and finiteness
public theorem cert926de81de43ed9bf (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (Finite (X ⊕ Y)) ↔ (Finite X) ∧ (Finite Y) :=
    TopologyByExample.CompactHausdorff.sum_finite_iff
-- sum-fully-t4-summands: A disjoint sum is fully $T_4$ iff both summands are
public theorem certae4395907768a3bc (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (TopologyByExample.FullyT4Space (X ⊕ Y)) ↔ (TopologyByExample.FullyT4Space X) ∧ (TopologyByExample.FullyT4Space Y) :=
    TopologyByExample.CoreSumTransfers.fullyT4Space_sum_iff
-- sum-functionally-hausdorff: A disjoint sum is functionally Hausdorff iff both summands are
public theorem cert34ee8974bd9427d7 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (TopologyByExample.FunctionallyHausdorffSpace (X ⊕ Y)) ↔ (TopologyByExample.FunctionallyHausdorffSpace X) ∧ (TopologyByExample.FunctionallyHausdorffSpace Y) :=
    TopologyByExample.functionallyHausdorffSpace_sum_iff
-- sum-has-closed-point: Disjoint sums preserve having a closed point
public theorem certc6d4ab8df35f5725 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint (X ⊕ Y))) ∧ ((TopologyByExample.HasClosedPoint Y) → (TopologyByExample.HasClosedPoint (X ⊕ Y))) :=
    ⟨fun h ↦ by let := h; exact TopologyByExample.hasClosedPoint_sum_left, fun h ↦ by let := h; exact TopologyByExample.hasClosedPoint_sum_right⟩
-- sum-has-nontrivial-convergent-sequence: A disjoint sum has a nontrivial convergent sequence iff at least one summand does
public theorem cert015e323b299801c4 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasNontrivialConvergentSequence X) → (TopologyByExample.HasNontrivialConvergentSequence (X ⊕ Y))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence Y) → (TopologyByExample.HasNontrivialConvergentSequence (X ⊕ Y))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (X ⊕ Y)) → (TopologyByExample.HasNontrivialConvergentSequence X) ∨ (TopologyByExample.HasNontrivialConvergentSequence Y)) :=
    ⟨fun h ↦ TopologyByExample.CompactHausdorff.hasNontrivialConvergentSequence_sum_iff.2 (Or.inl h), fun h ↦ TopologyByExample.CompactHausdorff.hasNontrivialConvergentSequence_sum_iff.2 (Or.inr h), fun h ↦ TopologyByExample.CompactHausdorff.hasNontrivialConvergentSequence_sum_iff.1 h⟩
-- sum-hereditarily-lindelof: A disjoint sum is hereditarily Lindelöf iff both summands are
public theorem certf60ab6f6cbc2ecc3 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (HereditarilyLindelofSpace (X ⊕ Y)) ↔ (HereditarilyLindelofSpace X) ∧ (HereditarilyLindelofSpace Y) :=
    TopologyByExample.hereditarilyLindelofSpace_sum_iff
-- sum-hfpp-reflects: Disjoint sum reflects the homeomorphism fixed-point property to at least one summand
public theorem cert76d1e13dc5d76306 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HomeomorphismFixedPointProperty (X ⊕ Y)) → (TopologyByExample.HomeomorphismFixedPointProperty X) ∨ (TopologyByExample.HomeomorphismFixedPointProperty Y)) :=
    fun h ↦ Or.elim (Classical.em (TopologyByExample.HomeomorphismFixedPointProperty X)) Or.inl fun h1 ↦ Or.elim (Classical.em (TopologyByExample.HomeomorphismFixedPointProperty Y)) Or.inr fun h2 ↦ False.elim (TopologyByExample.HomeoGroups.sum_not_hfpp_of_both h1 h2 h)
-- sum-k2-hausdorff: A disjoint sum is $k_2$-Hausdorff iff both summands are
public theorem cert9940c3e6bba332b5 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (TopologyByExample.CompactTests.KTwoHausdorff (X ⊕ Y)) ↔ (TopologyByExample.CompactTests.KTwoHausdorff X) ∧ (TopologyByExample.CompactTests.KTwoHausdorff Y) :=
    TopologyByExample.SatX2.kTwoHausdorff_sum_iff
-- sum-lindelof: A disjoint sum is Lindelöf iff both summands are
public theorem certdc09015ebb9e8250 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (LindelofSpace (X ⊕ Y)) ↔ (LindelofSpace X) ∧ (LindelofSpace Y) :=
    TopologyByExample.lindelofSpace_sum_iff
-- sum-linearly-orderable-noncompact: Disjoint sums of noncompact linearly orderable spaces
public theorem certfac28f89ffc9dfce (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → (∃ o : LinearOrder Y, @OrderTopology Y _ o.toPreorder) → (CompactSpace X) ∨ (CompactSpace Y) ∨ (∃ o : LinearOrder (X ⊕ Y), @OrderTopology (X ⊕ Y) _ o.toPreorder)) :=
    fun hX hY ↦ or_iff_not_imp_left.mpr fun hnX ↦ or_iff_not_imp_left.mpr fun hnY ↦ TopologyByExample.PolishSpaces.sum_linearlyOrderable_of_noncompact hnX hnY hX hY
-- sum-locally-arc-connected: A disjoint sum is locally arc connected iff both summands are
public theorem certef78f794ee597d1b (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (TopologyByExample.LocallyArcConnectedSpace (X ⊕ Y)) ↔ (TopologyByExample.LocallyArcConnectedSpace X) ∧ (TopologyByExample.LocallyArcConnectedSpace Y) :=
    TopologyByExample.locallyArcConnectedSpace_sum_iff
-- sum-locally-connected-mismatch-not-homogeneous: Disjoint sum of a locally connected and a non-locally-connected space is not homogeneous
public theorem cert1d535f80781ff0a1 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((LocallyConnectedSpace X) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → (LocallyConnectedSpace Y)) ∧ ((LocallyConnectedSpace Y) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → (LocallyConnectedSpace X)) :=
    ⟨fun h1 h2 ↦ by let := h1; exact by_contra fun hY ↦ TopologyByExample.PolishSpaces.sum_not_homogeneous_of_locallyConnected_not_locallyConnected hY h2, fun h1 h2 ↦ by let := h1; exact by_contra fun hX ↦ TopologyByExample.PolishSpaces.sum_not_homogeneous_of_not_locallyConnected_locallyConnected hX h2⟩
-- sum-locally-connected: A disjoint sum is locally connected iff both summands are
public theorem cert5fac730b3d377fd8 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (LocallyConnectedSpace (X ⊕ Y)) ↔ (LocallyConnectedSpace X) ∧ (LocallyConnectedSpace Y) :=
    TopologyByExample.locallyConnectedSpace_sum_iff
-- sum-metacompact: A disjoint sum is metacompact iff both summands are
public theorem cert2944d0e027a2d482 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (TopologyByExample.MetacompactSpace (X ⊕ Y)) ↔ (TopologyByExample.MetacompactSpace X) ∧ (TopologyByExample.MetacompactSpace Y) :=
    TopologyByExample.metacompactSpace_sum_iff
-- sum-metrizable: A disjoint sum is metrizable iff both summands are
public theorem certe37f7a68d91abe3a (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (TopologicalSpace.MetrizableSpace (X ⊕ Y)) ↔ (TopologicalSpace.MetrizableSpace X) ∧ (TopologicalSpace.MetrizableSpace Y) :=
    TopologyByExample.metrizableSpace_sum_iff
-- sum-mismatch-not-homogeneous: Disjoint sum with mismatched local compactness or total disconnectedness is not homogeneous
public theorem certa4af79c2204ff2d4 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((LocallyCompactSpace X) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → (LocallyCompactSpace Y)) ∧ ((LocallyCompactSpace Y) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → (LocallyCompactSpace X)) ∧ ((TotallyDisconnectedSpace X) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → (TotallyDisconnectedSpace Y)) ∧ ((TotallyDisconnectedSpace Y) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → (TotallyDisconnectedSpace X)) :=
    ⟨fun h1 h2 ↦ by let := h1; exact by_contra fun hY ↦ TopologyByExample.PolishSpaces.sum_not_homogeneous_of_locallyCompact_not_locallyCompact hY h2, fun h1 h2 ↦ by let := h1; exact by_contra fun hX ↦ TopologyByExample.PolishSpaces.sum_not_homogeneous_of_not_locallyCompact_locallyCompact hX h2, fun h1 h2 ↦ by let := h1; exact by_contra fun hY ↦ TopologyByExample.PolishSpaces.sum_not_homogeneous_of_totallyDisconnected_not_totallyDisconnected hY h2, fun h1 h2 ↦ by let := h1; exact by_contra fun hX ↦ TopologyByExample.PolishSpaces.sum_not_homogeneous_of_not_totallyDisconnected_totallyDisconnected hX h2⟩
-- sum-nd-finitely-many-orbits-right: Invariant-summand sum reflects finitely many orbits to right summand (sum-nd)
public theorem cert893ce85cd9d25215 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((DiscreteTopology Y) → (TopologyByExample.FinitelyManyOrbitsSpace (X ⊕ Y)) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.FinitelyManyOrbitsSpace Y)) :=
    fun hd h1 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint X)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; exact (TopologyByExample.HomeoGroups.sum_finitelyManyOrbits_reflects_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_noIso_discrete (X := X) (Y := Y) hno)).2)
-- sum-nd-hfpp-right: Invariant-summand sum inherits HFPP from right summand (sum-nd)
public theorem certb45a5e2af21a0c18 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((DiscreteTopology Y) → (TopologyByExample.HomeomorphismFixedPointProperty Y) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (X ⊕ Y))) :=
    fun hd h1 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint X)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; exact TopologyByExample.HomeoGroups.sum_hfpp_of_right_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_noIso_discrete (X := X) (Y := Y) hno))
-- sum-nd-open-orbits-left: Invariant-summand sum reflects open orbits to left summand (sum-nd)
public theorem certecbec7691ae44212 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((DiscreteTopology Y) → (TopologyByExample.OpenOrbitsSpace (X ⊕ Y)) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.OpenOrbitsSpace X)) :=
    fun hd h1 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint X)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; exact (TopologyByExample.HomeoGroups.sum_openOrbits_reflects_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_noIso_discrete (X := X) (Y := Y) hno)).1)
-- sum-nd-torsion-homeo: Invariant-summand sum preserves torsion homeomorphism group (sum-nd)
public theorem certd25c9f21abd1f3ae (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((DiscreteTopology Y) → (TopologyByExample.TorsionHomeomorphismGroup X) → (TopologyByExample.TorsionHomeomorphismGroup Y) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.TorsionHomeomorphismGroup (X ⊕ Y))) :=
    fun hd h1 h2 ↦ Or.elim (Classical.em (TopologyByExample.HasIsolatedPoint X)) Or.inl fun hno ↦ Or.inr (by let _ := hd; let _ := h1; let _ := h2; exact TopologyByExample.HomeoGroups.sum_torsion_of_inv (TopologyByExample.HomeoGroups.sum_preserves_inl_of_noIso_discrete (X := X) (Y := Y) hno))
-- sum-noetherian: A disjoint sum is Noetherian iff both summands are
public theorem cert1377161a6728d480 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (TopologicalSpace.NoetherianSpace (X ⊕ Y)) ↔ (TopologicalSpace.NoetherianSpace X) ∧ (TopologicalSpace.NoetherianSpace Y) :=
    TopologyByExample.noetherianSpace_sum_iff
-- sum-not-rigid-clauses: A disjoint sum is rigid only if both summands are rigid
public theorem cert6795de1b277d1e17 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.RigidSpace (X ⊕ Y)) → (TopologyByExample.RigidSpace X)) ∧ ((TopologyByExample.RigidSpace (X ⊕ Y)) → (TopologyByExample.RigidSpace Y)) :=
    ⟨fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.sum_not_rigid_of_left hX h, fun h ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.sum_not_rigid_of_right hY h⟩
-- sum-not-ultraconnected: A disjoint sum of two nonempty spaces is not ultraconnected
public theorem certf59bf7b639f9590e (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nonempty Y] :
    ((TopologyByExample.UltraconnectedSpace (X ⊕ Y)) → False) :=
    TopologyByExample.not_ultraconnectedSpace_sum
-- sum-omega-bounded: ω-boundedness and disjoint sums
public theorem certfa229afdc5d39107 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (∀ s : Set (X ⊕ Y), s.Countable → IsCompact (closure s)) ↔ (∀ s : Set X, s.Countable → IsCompact (closure s)) ∧ (∀ s : Set Y, s.Countable → IsCompact (closure s)) :=
    (TopologyByExample.Factors.ClosedCover.sum (X := X) (Y := Y)).omega_iff
-- sum-open-path-components: A disjoint sum has open path components iff both summands do
public theorem cert63482f337d31a6dc (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (TopologyByExample.LocalHomotopy.OpenPathComponents ((X ⊕ Y))) ↔ (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∧ (TopologyByExample.LocalHomotopy.OpenPathComponents (Y)) :=
    TopologyByExample.SatX2.openPathComponents_sum_iff
-- sum-partition-topology: The disjoint sum of two partition spaces has a partition topology
public theorem cert01b6a26e1e1a56db (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : TopologyByExample.PartitionTopologySpace X] [_inst3 : TopologyByExample.PartitionTopologySpace Y] :
    TopologyByExample.PartitionTopologySpace (X ⊕ Y) :=
    TopologyByExample.PartitionTopologySpace.sum
-- sum-scott: A disjoint sum is Scott-topologised iff both summands are
public theorem certd0f5df7957dbc42e (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (TopologyByExample.ScottTopologySpace (X ⊕ Y)) ↔ (TopologyByExample.ScottTopologySpace X) ∧ (TopologyByExample.ScottTopologySpace Y) :=
    TopologyByExample.scottTopologySpace_sum_iff
-- sum-second-countable: A disjoint sum is second countable iff both summands are
public theorem cert14a613ff078658f0 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (SecondCountableTopology (X ⊕ Y)) ↔ (SecondCountableTopology X) ∧ (SecondCountableTopology Y) :=
    TopologyByExample.secondCountableTopology_sum_iff
-- sum-sigma-compact: A disjoint sum is σ-compact iff both summands are
public theorem certd62b7a9575aee371 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (SigmaCompactSpace (X ⊕ Y)) ↔ (SigmaCompactSpace X) ∧ (SigmaCompactSpace Y) :=
    TopologyByExample.sigmaCompactSpace_sum_iff
-- sum-sober: A disjoint sum is sober iff both summands are
public theorem certe597519d8b96cae4 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (TopologyByExample.SoberSpace (X ⊕ Y)) ↔ (TopologyByExample.SoberSpace X) ∧ (TopologyByExample.SoberSpace Y) :=
    TopologyByExample.soberSpace_sum_iff
-- sum-strongly-connected-summands: If a disjoint sum is strongly connected, so are both summands
public theorem certdfda2e827c883b66 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.StronglyConnectedSpace (X ⊕ Y)) → (TopologyByExample.StronglyConnectedSpace X)) ∧ ((TopologyByExample.StronglyConnectedSpace (X ⊕ Y)) → (TopologyByExample.StronglyConnectedSpace Y)) :=
    ⟨fun _ ↦ TopologyByExample.stronglyConnectedSpace_of_sum_left (Y := Y), fun _ ↦ TopologyByExample.stronglyConnectedSpace_of_sum_right (X := X)⟩
-- sum-t0: A disjoint sum is T₀ iff both summands are
public theorem cert7f19e5be46d3e403 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (T0Space (X ⊕ Y)) ↔ (T0Space X) ∧ (T0Space Y) :=
    TopologyByExample.t0Space_sum_iff
-- sum-t1: A disjoint sum is T₁ iff both summands are
public theorem certac3292c79a2153cd (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (T1Space (X ⊕ Y)) ↔ (T1Space X) ∧ (T1Space Y) :=
    TopologyByExample.t1Space_sum_iff
-- sum-t2: A disjoint sum is Hausdorff iff both summands are
public theorem cert8f54806ca9fe1f14 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (T2Space (X ⊕ Y)) ↔ (T2Space X) ∧ (T2Space Y) :=
    TopologyByExample.t2Space_sum_iff
-- sum-td-connected-symmetry: Symmetry properties of a disjoint sum of a totally disconnected and a nontrivial connected space
public theorem certbe9fcfc7e97dcefd (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nonempty X] [_inst3 : Nontrivial Y] :
    ((TopologicalSpace.SeparableSpace X) → (TopologicalSpace.SeparableSpace Y) → (TotallyDisconnectedSpace X) → (PreconnectedSpace Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (TopologyByExample.CountableDenseHomogeneousSpace X)) ∧ ((TopologicalSpace.SeparableSpace X) → (TopologicalSpace.SeparableSpace Y) → (TotallyDisconnectedSpace X) → (PreconnectedSpace Y) → (TopologyByExample.CountableDenseHomogeneousSpace (X ⊕ Y)) → (TopologyByExample.CountableDenseHomogeneousSpace Y)) ∧ ((TotallyDisconnectedSpace X) → (PreconnectedSpace Y) → (TopologyByExample.RigidSpace X) → (TopologyByExample.RigidSpace Y) → (TopologyByExample.RigidSpace (X ⊕ Y))) ∧ ((TotallyDisconnectedSpace X) → (PreconnectedSpace Y) → (TopologyByExample.HomogeneousSpace (X ⊕ Y)) → False) :=
    ⟨fun h1 h2 h3 h4 h5 ↦ by let := h1; let := h2; let := h3; let := h4; exact (TopologyByExample.PolishSpaces.sum_cdh_iff_of_totallyDisconnected_connected_nontrivial.1 h5).1, fun h1 h2 h3 h4 h5 ↦ by let := h1; let := h2; let := h3; let := h4; exact (TopologyByExample.PolishSpaces.sum_cdh_iff_of_totallyDisconnected_connected_nontrivial.1 h5).2, fun h1 h2 h3 h4 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.sum_rigid_iff_of_totallyDisconnected_connected_nontrivial.2 ⟨h3, h4⟩, fun h1 h2 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.sum_not_homogeneous_of_totallyDisconnected_connected_nontrivial⟩
-- sum-torsion-free-fundamental-group: A disjoint sum has a torsion-free fundamental group iff both summands do
public theorem cert4cf49d9ceb748673 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (TopologyByExample.TorsionFreeFundamentalGroupSpace (X ⊕ Y)) ↔ (TopologyByExample.TorsionFreeFundamentalGroupSpace X) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace Y) :=
    TopologyByExample.CWComplexes.sum_torsionFreeFundamentalGroup_iff
-- sum-torsion-homeo-reflects: Disjoint sum reflects having a torsion homeomorphism group
public theorem cert0793e7f8c010ceaf (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.TorsionHomeomorphismGroup (X ⊕ Y)) → (TopologyByExample.TorsionHomeomorphismGroup X)) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (X ⊕ Y)) → (TopologyByExample.TorsionHomeomorphismGroup Y)) :=
    ⟨fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.sum_torsion_reflects (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.sum_torsion_reflects (X := X) (Y := Y)).2)⟩
-- sum-totally-separated: A disjoint sum is totally separated iff both summands are
public theorem cert2c6d1ff74d547a7e (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (TotallySeparatedSpace (X ⊕ Y)) ↔ (TotallySeparatedSpace X) ∧ (TotallySeparatedSpace Y) :=
    TopologyByExample.totallySeparatedSpace_sum_iff
-- sum-weak-hausdorff: A disjoint sum is weak Hausdorff iff both summands are
public theorem cert7a38bdc12ca0026b (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (TopologyByExample.WeakHausdorffSpace (X ⊕ Y)) ↔ (TopologyByExample.WeakHausdorffSpace X) ∧ (TopologyByExample.WeakHausdorffSpace Y) :=
    TopologyByExample.SatX2.weakHausdorff_sum_iff
-- sum-weight-at-most-c: A disjoint sum has weight at most the continuum iff both summands do
public theorem certdb07a8ba8c0fe17b (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    (TopologyByExample.WeightAtMostContinuum (X ⊕ Y)) ↔ (TopologyByExample.WeightAtMostContinuum X) ∧ (TopologyByExample.WeightAtMostContinuum Y) :=
    TopologyByExample.CompactHausdorff.weightAtMostContinuum_sum_iff
-- t-d-c-space-implies-alexandrov: $T_D$ $C$-spaces are Alexandrov
public theorem cert58e974655b6b30ac (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.TDSpace X] [_inst2 : TopologyByExample.CSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.alexandrovDiscrete_of_tdSpace_of_cSpace
-- t-d-scott-implies-alexandrov: $T_D$ spaces with the Scott topology are Alexandrov
public theorem cert26a4655acea7146a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.TDSpace X] [_inst2 : TopologyByExample.ScottTopologySpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.alexandrovDiscrete_of_tdSpace_of_scott
-- t0-bihomogeneous-implies-t1: T₀ bihomogeneous spaces are T₁
public theorem certea806646f50bce1a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T0Space X] [_inst2 : TopologyByExample.BihomogeneousSpace X] :
    T1Space X :=
    TopologyByExample.t0_bihomogeneous_t1
-- t0-normal-dispersion-point-locally-connected-implies-completely-normal: T₀ normal locally connected spaces with a dispersion point are completely normal
public theorem certfe16f25a17de2a35 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T0Space X] [_inst2 : NormalSpace X] [_inst3 : TopologyByExample.HasDispersionPoint X] [_inst4 : LocallyConnectedSpace X] :
    CompletelyNormalSpace X :=
    TopologyByExample.completelyNormalSpace_of_t0_normal_hasDispersionPoint_locallyConnected
-- t0-normal-dispersion-point-locally-connected-implies-scattered: T₀ normal locally connected spaces with a dispersion point are scattered
public theorem cert41a60b530a826ece (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T0Space X] [_inst2 : NormalSpace X] [_inst3 : TopologyByExample.HasDispersionPoint X] [_inst4 : LocallyConnectedSpace X] :
    TopologyByExample.ScatteredSpace X :=
    TopologyByExample.scatteredSpace_of_t0_normal_hasDispersionPoint_locallyConnected
-- t0-regular-implies-urysohn: Regular T₀ spaces are Urysohn
public theorem cert5633dc1d703d97d0 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T0Space X] [_inst2 : RegularSpace X] :
    T25Space X :=
    TopologyByExample.t25Space_of_t0Space_of_regularSpace
-- t1-biconnected-implies-totally-path-disconnected: T₁ biconnected spaces are totally path disconnected
public theorem cert4e770d8d28a0e900 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T1Space X] [_inst2 : TopologyByExample.BiconnectedSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.totallyPathDisconnectedSpace_of_t1Space_of_biconnectedSpace
-- t1-countable-sets-closed-countable-tightness-implies-discrete: A space that is T₁ and has all countable subsets closed and has countable tightness is discrete
public theorem cert8ca24965a244b372 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T1Space X] [_inst2 : TopologyByExample.CountableSetsClosed X] [_inst3 : TopologyByExample.CountablyTightSpace X] :
    DiscreteTopology X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f14_1 _ _ inferInstance inferInstance inferInstance hn)
-- t1-dispersion-implies-hfpp: Every homeomorphism of a T₁ space with a dispersion point has a fixed point
public theorem cert6ed672c96219cc81 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T1Space X] [_inst2 : TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.HomeomorphismFixedPointProperty X :=
    TopologyByExample.hasDispersionPoint_hfpp
-- t1-locally-connected-biconnected-implies-hyperconnected: T₁ locally connected biconnected spaces are hyperconnected
public theorem cert60c4079bc4f76da1 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T1Space X] [_inst2 : LocallyConnectedSpace X] [_inst3 : TopologyByExample.BiconnectedSpace X] :
    PreirreducibleSpace X :=
    TopologyByExample.preirreducibleSpace_of_t1Space_of_locallyConnectedSpace_of_biconnectedSpace
-- t1-p-space-scattered-implies-compact-open-homeo-group: The compact-open topology on the homeomorphism group of a scattered T₁ P-space
public theorem cert85731a1ea46b2686 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T1Space X] [_inst2 : TopologyByExample.PSpace X] [_inst3 : TopologyByExample.ScatteredSpace X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.HarvestedImplications.compactOpenHomeoGroup_of_t1_pSpace_scattered
-- t1-pseudonormal-implies-regular: Pseudonormal T₁ spaces are regular
public theorem cert8161b776b4da8170 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T1Space X] [_inst2 : TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular
-- t1-semiregular-implies-semi-hausdorff: Semiregular T₁ spaces are semi-Hausdorff
public theorem certe9ad91ff8e15c2db (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T1Space X] [_inst2 : TopologyByExample.SemiregularSpace X] :
    TopologyByExample.SemiHausdorffSpace X :=
    TopologyByExample.SemiHausdorffSpace.of_semiregular
-- t2-implies-k1-hausdorff: Hausdorff spaces are $k_1$-Hausdorff
public theorem cert442f550a106001c7 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T2Space X] :
    TopologyByExample.CompactTests.KOneHausdorff X :=
    TopologyByExample.CompactTests.t2_k1h
-- t2-locally-countable-implies-totally-path-disconnected: A space that is Hausdorff and locally countable is totally path disconnected
public theorem certcf5713fef2c0e234 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T2Space X] [_inst2 : TopologyByExample.LocallyCountableSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a6_1 _ _ inferInstance inferInstance hn)
-- t2-radial-separable-implies-cardinality-at-most-c: Hausdorff radial separable spaces have cardinality at most continuum
public theorem certc7ca38bda975cba0 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T2Space X] [_inst2 : TopologyByExample.RadialSpace X] [_inst3 : TopologicalSpace.SeparableSpace X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.t2_radial_separable_cardAtMostContinuum
-- topological-manifold-implies-locally-n-euclidean: Topological manifolds are locally n-Euclidean
public theorem cert3c5fd231ad4f5529 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold false X) :
    TopologyByExample.LocalModels.Fixed false X :=
    TopologyByExample.LocalModels.dimension h1
-- topological-manifold-ultraparacompact-implies-embeddable-in-real-line: A space that is a topological manifold and ultraparacompact is embeddable in the real line
public theorem cert8bd66d852fbf1091 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold false X) [_inst1 : TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.EmbeddableInRealLine X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T655 _ _ hn h1 inferInstance)
-- topological-manifold-with-boundary-implies-locally-n-euclidean-half-space: Topological manifolds with boundary are locally an n-dimensional Euclidean half-space
public theorem certb42544f7bb4d4e23 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold true X) :
    TopologyByExample.LocalModels.Fixed true X :=
    TopologyByExample.LocalModels.dimension h1
-- topological-manifold-with-boundary-totally-disconnected-implies-countable: A space that is a topological manifold with boundary and totally disconnected is countable
public theorem certfdaaa0b461bcaabc (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold true X) [_inst1 : TotallyDisconnectedSpace X] :
    Countable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.m1_1 _ _ h1 inferInstance hn)
-- totally-disconnected-implies-t1: Totally disconnected spaces are T₁
public theorem cert26e25d5ffdba7dca (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TotallyDisconnectedSpace X] :
    T1Space X :=
    inferInstance
-- totally-disconnected-weakly-contractible-implies-arc-connected: A space that is totally disconnected and weakly contractible is arc connected
public theorem certe21bd130479a46e4 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.ArcConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T772 _ _ hn inferInstance h2)
-- totally-disconnected-weakly-contractible-implies-cardinality-at-most-c: A space that is totally disconnected and weakly contractible has cardinality at most $\mathfrak{c}$
public theorem cert7d7d532e65e8204d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    Cardinal.mk X ≤ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T577 _ _ hn inferInstance h2)
-- totally-disconnected-weakly-contractible-implies-collectionwise-normal: A space that is totally disconnected and weakly contractible is collectionwise normal
public theorem certcaf18e60b62df34c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.CollectionwiseNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T277 _ _ hn inferInstance h2)
-- totally-disconnected-weakly-contractible-implies-countable-tightness: A space that is totally disconnected and weakly contractible has countable tightness
public theorem cert381ddbb12195ca89 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.CountablyTightSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T243 _ _ hn inferInstance h2)
-- totally-disconnected-weakly-contractible-implies-go-space: A space that is totally disconnected and weakly contractible is a GO-space
public theorem cert00cfe42d7b6001a0 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.GeneralizedOrderedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T432 _ _ hn inferInstance h2)
-- totally-disconnected-weakly-contractible-implies-strongly-kc: A space that is totally disconnected and weakly contractible is strongly KC
public theorem cert1f88e498bbdc8e5f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.StronglyKCSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T589 _ _ hn inferInstance h2)
-- totally-disconnected-weakly-locally-contractible-implies-countable-tightness: A space that is totally disconnected and weakly locally contractible has countable tightness
public theorem certf95008c12d758b05 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.CountablyTightSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T109 _ _ hn inferInstance h2)
-- totally-path-disconnected-finitely-generated-homology-implies-finite: Totally path disconnected spaces with finitely generated total homology are finite
public theorem certaaf322919f756500 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.TotallyPathDisconnectedSpace X] [_inst2 : TopologyByExample.FinitelyGeneratedHomologySpace X] :
    Finite X :=
    TopologyByExample.TotallyPathDisconnectedSpace.finite_of_finitelyGeneratedHomology
-- totally-separated-homogeneous-compact-open-homeo-group-implies-locally-compact: Homogeneous totally separated spaces with a compact-open topological homeomorphism group are locally compact
public theorem cert3ffd125657a4daee (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TotallySeparatedSpace X] [_inst2 : TopologyByExample.HomogeneousSpace X] [_inst3 : TopologyByExample.CompactOpenHomeoGroup X] :
    LocallyCompactSpace X :=
    TopologyByExample.HomeoGroups.locallyCompact_of_totallySeparated_homogeneous_compactOpenHomeoGroup
-- totally-separated-implies-connected-quasicomponents: Totally separated spaces have connected quasicomponents
public theorem cert60129a646c65f4b0 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TotallySeparatedSpace X] :
    TopologyByExample.ConnectedQuasicomponents X :=
    TopologyByExample.ConnectedQuasicomponents.of_totallySeparated
-- totally-separated-implies-totally-disconnected: Totally separated spaces are totally disconnected
public theorem certd9ddc587f989b061 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TotallySeparatedSpace X] :
    TotallyDisconnectedSpace X :=
    inferInstance
-- totally-separated-weakly-locally-simply-connected-implies-alpha-1-5: A space that is totally separated and weakly locally simply connected is $\alpha_{1.5}$
public theorem certf6948c009586814f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TotallySeparatedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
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
-- ultraconnected-has-closed-point-implies-compact: Ultraconnected spaces with a closed point are compact
public theorem cert0ae2f407829c83bc (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.UltraconnectedSpace X] [_inst2 : TopologyByExample.HasClosedPoint X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_ultraconnectedSpace_of_hasClosedPoint
-- ultraconnected-implies-path-connected: Ultraconnected spaces are path connected
public theorem cert2ea8e513b31d2e27 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.UltraconnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    inferInstance
-- ultraconnected-locally-arc-connected-implies-arc-connected: Ultraconnected locally arc connected spaces are arc connected
public theorem cert0e68ee57aefbe50f (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.UltraconnectedSpace X] [_inst2 : TopologyByExample.LocallyArcConnectedSpace X] :
    TopologyByExample.ArcConnectedSpace X :=
    TopologyByExample.arcConnectedSpace_of_ultraconnected_locallyArcConnected
-- ultraconnected-r0-implies-indiscrete: Ultraconnected R₀ spaces are indiscrete
public theorem certc6d0f10e176aa201 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.UltraconnectedSpace X] [_inst2 : R0Space X] :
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
-- ultraparacompact-connected-t1-implies-subsingleton: Connected T₁ ultraparacompact spaces have at most one point
public theorem cert1179a8f80ae50a5c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.UltraparacompactSpace X] [_inst2 : PreconnectedSpace X] [_inst3 : T1Space X] :
    Subsingleton X :=
    TopologyByExample.SatV1.subsingleton_of_ultraparacompact_preconnected
-- ultraparacompact-implies-subparacompact: Ultraparacompact spaces are subparacompact
public theorem cert3959929aba1cdf7b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.SubparacompactSpace X :=
    TopologyByExample.subpara_of_ultra
-- ultraparacompact-implies-ultranormal: A space that is ultraparacompact is ultranormal
public theorem cert840199433cc99888 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f7_1 _ _ inferInstance hn)
-- ultraparacompact-prod-discrete-left: A product with a discrete first factor preserves ultraparacompact spaces
public theorem cert45d71e56555330e0 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((DiscreteTopology X) → (TopologyByExample.UltraparacompactSpace Y) → (TopologyByExample.UltraparacompactSpace (X × Y))) :=
    fun h h' ↦ by let := h; let := h'; exact TopologyByExample.ultra_prod_left
-- ultraparacompact-prod-discrete-right: A product with a discrete second factor preserves ultraparacompact spaces
public theorem cert57e5e497d663da0d (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.UltraparacompactSpace X) → (DiscreteTopology Y) → (TopologyByExample.UltraparacompactSpace (X × Y))) :=
    fun h h' ↦ by let := h; let := h'; exact TopologyByExample.ultra_prod
-- ultraparacompact-weak-hausdorff-implies-sober: A space that is ultraparacompact and weak Hausdorff is sober
public theorem certe4bd134f7ab972bc (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.UltraparacompactSpace X] [_inst2 : TopologyByExample.WeakHausdorffSpace X] :
    TopologyByExample.SoberSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T229 _ _ hn inferInstance inferInstance)
-- uniform-cone-arc-connected-unconditional: Uniform-height cones are arc connected
public theorem certfa44a4ebcabff7a7 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.ArcConnectedSpace (TopologyByExample.UniformCone X))) :=
    TopologyByExample.UniformCone.arcConnectedSpace_any
-- uniform-cone-cardinality-at-most-2-to-c: Uniform cones and cardinality at most $2^{\mathfrak{c}}$
public theorem cert85cebdaffa39d7c3 (X : Type u) [_inst0 : TopologicalSpace X] :
    (Cardinal.mk (TopologyByExample.UniformCone X) ≤ 2 ^ Cardinal.continuum) ↔ (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.GapTransfers.cardinalityAtMostTwoToContinuum_uniformCone_iff
-- uniform-cone-closed-discrete-continuum: Uniform cones preserve closed discrete subsets of cardinality $\mathfrak{c}$
public theorem cert590ee7e863d8e7f8 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :
    ∃ s : Set (TopologyByExample.UniformCone X), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.GapTransfers.closedDiscreteContinuum_uniformCone h1
-- uniform-cone-completely-metrizable-reflection: Complete metrizability of a uniform-height cone passes to its original space
public theorem certca63bcb1ae2849a2 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.UniformCone X)) → (TopologicalSpace.IsCompletelyMetrizableSpace X)) :=
    fun h ↦ by let := h; exact TopologyByExample.UniformCone.isCompletelyMetrizableSpace_of
-- uniform-cone-completely-normal-reflection: Completely normal uniform-height cones have completely normal bases
public theorem cert64ce63629c3d8869 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((CompletelyNormalSpace (TopologyByExample.UniformCone X)) → (CompletelyNormalSpace X)) :=
    fun _ ↦ TopologyByExample.UniformCone.completelyNormalSpace_of
-- uniform-cone-completely-regular: Uniform-height cones and complete regularity
public theorem cert286e0e12f03d2111 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((CompletelyRegularSpace X) → (CompletelyRegularSpace (TopologyByExample.UniformCone X))) ∧ ((CompletelyRegularSpace (TopologyByExample.UniformCone X)) → (CompletelyRegularSpace X)) :=
    ⟨fun _ ↦ TopologyByExample.UniformCone.completelyRegularSpace, fun _ ↦ TopologyByExample.UniformCone.completelyRegularSpace_of⟩
-- uniform-cone-contains-beta-nat: Uniform-height cones and containing a copy of βℕ
public theorem cert708e1b25006c85d2 (X : Type u) [_inst0 : TopologicalSpace X] :
    (TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone X)) ↔ (TopologyByExample.ContainsBetaNat X) :=
    TopologyByExample.CompactHausdorff.uniformCone_containsBetaNat_iff
-- uniform-cone-contractible: Every uniform cone is contractible
public theorem cert05101424c10f8506 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((ContractibleSpace (TopologyByExample.UniformCone X))) :=
    TopologyByExample.GapTransfers.contractibleSpace_uniformCone
-- uniform-cone-countable-chain-condition: Uniform-height cones and the countable chain condition
public theorem cert0b9c3faa2288d045 (X : Type u) [_inst0 : TopologicalSpace X] :
    (∀ S : Set (Set (TopologyByExample.UniformCone X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.CompactHausdorff.uniformCone_ccc_iff
-- uniform-cone-countably-compact: Uniform-height cones and countable compactness
public theorem certe6a6263956ba8e00 (X : Type u) [_inst0 : TopologicalSpace X] :
    (CountablyCompactSpace (TopologyByExample.UniformCone X)) ↔ (CountablyCompactSpace X) :=
    TopologyByExample.UniformCone.countablyCompactSpace_iff
-- uniform-cone-locally-arc-connected: Uniform-height cones preserve local arc connectedness
public theorem certd58dadb4bb328bbc (X : Type u) [_inst0 : TopologicalSpace X] :
    ((TopologyByExample.LocallyArcConnectedSpace X) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.UniformCone X))) :=
    fun _ ↦ TopologyByExample.UniformCone.locallyArcConnectedSpace
-- uniform-cone-locally-connected: Uniform-height cones preserve local connectedness
public theorem certbba63f686091b168 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : LocallyConnectedSpace X] :
    LocallyConnectedSpace (TopologyByExample.UniformCone X) :=
    TopologyByExample.UniformCone.locallyConnectedSpace
-- uniform-cone-locally-path-connected: Uniform-height cones preserve local path connectedness
public theorem cert196c37ffdd20ad9f (X : Type u) [_inst0 : TopologicalSpace X] :
    ((LocallyPathConnectedSpace X) → (LocallyPathConnectedSpace (TopologyByExample.UniformCone X))) :=
    fun _ ↦ TopologyByExample.UniformCone.locallyPathConnectedSpace
-- uniform-cone-normal-reflection: Normal uniform-height cones have normal bases
public theorem cert9a93909838ec4a6f (X : Type u) [_inst0 : TopologicalSpace X] :
    ((NormalSpace (TopologyByExample.UniformCone X)) → (NormalSpace X)) :=
    fun _ ↦ TopologyByExample.UniformCone.normalSpace_of
-- uniform-cone-not-biconnected: Uniform-height cones over nonempty spaces are not biconnected
public theorem cert0aaee47e5777808d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : Nonempty X] :
    ((TopologyByExample.BiconnectedSpace (TopologyByExample.UniformCone X)) → False) :=
    TopologyByExample.UniformCone.not_biconnectedSpace
-- uniform-cone-second-countable-reflection: Second countability of a uniform-height cone passes to its original space
public theorem cert8052971eedd18c1d (X : Type u) [_inst0 : TopologicalSpace X] :
    ((SecondCountableTopology (TopologyByExample.UniformCone X)) → (SecondCountableTopology X)) :=
    fun _ ↦ TopologyByExample.UniformCone.secondCountableTopology_of_uniformCone
-- uniform-cone-sequential: Uniform-height cones and sequentiality
public theorem cert7908617d730b0693 (X : Type u) [_inst0 : TopologicalSpace X] :
    (SequentialSpace (TopologyByExample.UniformCone X)) ↔ (SequentialSpace X) :=
    TopologyByExample.CompactHausdorff.uniformCone_sequential_iff
-- uniform-cone-t2-reflection: Hausdorff uniform-height cones have Hausdorff bases
public theorem cert0085bf5f733492a6 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((T2Space (TopologyByExample.UniformCone X)) → (T2Space X)) :=
    fun _ ↦ TopologyByExample.UniformCone.t2Space_of
-- uniform-cone-weakly-locally-compact: Uniform-height cones are weakly locally compact if and only if the original space is compact
public theorem certce252fdd36ad3317 (X : Type u) [_inst0 : TopologicalSpace X] :
    ((CompactSpace X) → (WeaklyLocallyCompactSpace (TopologyByExample.UniformCone X))) ∧ ((WeaklyLocallyCompactSpace (TopologyByExample.UniformCone X)) → (CompactSpace X)) :=
    ⟨TopologyByExample.UniformCone.weaklyLocallyCompactSpace_iff.mpr, TopologyByExample.UniformCone.weaklyLocallyCompactSpace_iff.mp⟩
-- uniquely-homogeneous-hfpp-implies-subsingleton: Uniquely homogeneous spaces with the homeomorphism fixed-point property have at most one point
public theorem certcffdf0f0a2b41aa4 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.UniquelyHomogeneousSpace X] [_inst2 : TopologyByExample.HomeomorphismFixedPointProperty X] :
    Subsingleton X :=
    TopologyByExample.HomeoGroups.uniquelyHomogeneous_hfpp_subsingleton
-- uniquely-homogeneous-homeomorphism-fpp-implies-finite: Every uniquely homogeneous space with the homeomorphism fixed-point property is finite
public theorem cert6be0178feea8bbac (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.UniquelyHomogeneousSpace X] [_inst2 : TopologyByExample.HomeomorphismFixedPointProperty X] :
    Finite X :=
    TopologyByExample.SampleTrivialResolutions.finite_of_uniquelyHomogeneous_homeomorphismFixedPointProperty
-- uniquely-homogeneous-not-connected-implies-discrete: Disconnected uniquely homogeneous spaces are discrete
public theorem cert5323b80d01a588fc (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.UniquelyHomogeneousSpace X] (h2 : ¬(PreconnectedSpace X)) :
    DiscreteTopology X :=
    TopologyByExample.HomeoGroups.uniquelyHomogeneous_disconnected_discrete h2
-- van-mill-translation-subgroup: Van Mill’s translation subgroup theorem
noncomputable example := @TopologyByExample.VanMill.exists_translation_subgroup_of_manyJoins
assert_standard_axioms TopologyByExample.VanMill.exists_translation_subgroup_of_manyJoins
-- vector-space-no-cut-point: Real topological vector spaces of dimension at least two have no cut point
noncomputable example := @TopologyByExample.CutMore.vector
assert_standard_axioms TopologyByExample.CutMore.vector
-- w-space-locally-countable-implies-first-countable: Locally countable $W$-spaces are first countable
public theorem certdfa2c6d824b40960 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.WSpace X] [_inst2 : TopologyByExample.LocallyCountableSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.WSpace.of_locally_countable
-- weakly-contractible-zero-dimensional-implies-baire: A space that is weakly contractible and zero-dimensional is a Baire space
public theorem cert33e84dc400804c2f (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [_inst1 : ZeroDimensionalSpace X] :
    BaireSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T232 _ _ hn h1 inferInstance)
-- weakly-contractible-zero-dimensional-implies-countable-extent: A space that is weakly contractible and zero-dimensional has countable extent
public theorem cert5b775ebd95429fd5 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [_inst1 : ZeroDimensionalSpace X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T354 _ _ hn h1 inferInstance)
-- weakly-contractible-zero-dimensional-implies-sigma-locally-finite-base: A space that is weakly contractible and zero-dimensional has a σ-locally finite base
public theorem certae60e89e729ad12e (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [_inst1 : ZeroDimensionalSpace X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T757 _ _ hn h1 inferInstance)
-- weakly-lindelof-paracompact-implies-lindelof: Weakly Lindelöf paracompact spaces are Lindelöf
public theorem cert8d69953f0247c966 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.WeaklyLindelofSpace X] [_inst2 : ParacompactSpace X] :
    LindelofSpace X :=
    TopologyByExample.WeaklyLindelofSpace.lindelof
-- weakly-locally-compact-kc-implies-locally-relatively-compact: Every weakly locally compact KC space is locally relatively compact
public theorem cert1b28750e1e0a4791 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : WeaklyLocallyCompactSpace X] [_inst2 : TopologyByExample.KCSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    TopologyByExample.SizeThreeGapResolutions.locallyRelativelyCompactSpace_of_weaklyLocallyCompact_kc
-- weakly-locally-compact-perfectly-normal-implies-first-countable: Weakly locally compact perfectly normal spaces are first countable
public theorem cert33bd1c57bed54426 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : WeaklyLocallyCompactSpace X] [_inst2 : PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_weaklyLocallyCompactSpace_of_perfectlyNormalSpace
-- weakly-locally-compact-r1-implies-strongly-choquet: Weakly locally compact R₁ spaces are strongly Choquet
public theorem certd68e3f0737ad10a1 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : WeaklyLocallyCompactSpace X] [_inst2 : R1Space X] :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.StronglyChoquetSpace.weak
-- weakly-locally-compact-sigma-compact-implies-hemicompact: Weakly locally compact $\sigma$-compact spaces are hemicompact
public theorem cert9bbac4532424f44b (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : WeaklyLocallyCompactSpace X] [_inst2 : SigmaCompactSpace X] :
    TopologyByExample.CompactTests.Hemicompact X :=
    TopologyByExample.CompactTests.weak_sigma_hemi
-- weakly-locally-compact-t2-biconnected-implies-subsingleton: Weakly locally compact Hausdorff biconnected spaces have at most one point
public theorem cert98def5aecba6e21d (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : WeaklyLocallyCompactSpace X] [_inst2 : T2Space X] [_inst3 : TopologyByExample.BiconnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_weaklyLocallyCompactSpace_of_t2Space_of_biconnectedSpace
-- weakly-locally-compact-t2-cardinality-at-most-c-implies-weight-at-most-c: Locally compact Hausdorff spaces of cardinality at most $\mathfrak{c}$ have weight at most $\mathfrak{c}$
public theorem certf3eda3d77d1ee9dd (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : WeaklyLocallyCompactSpace X] [_inst2 : T2Space X] (h3 : Cardinal.mk X ≤ Cardinal.continuum) :
    TopologyByExample.WeightAtMostContinuum X :=
    TopologyByExample.weaklyLocallyCompact_t2_cardAtMostContinuum_weightAtMostContinuum h3
-- weakly-locally-compact-t2-implies-cech-complete: Weakly locally compact Hausdorff spaces are Čech complete
public theorem certcc3133d7eec03c3c (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : WeaklyLocallyCompactSpace X] [_inst2 : T2Space X] :
    TopologyByExample.CechCompleteSpace X :=
    TopologyByExample.CechCompleteSpace.of_weaklyLocallyCompact
-- weakly-locally-simply-connected-implies-open-path-components: Weakly locally simply connected spaces have open path components
public theorem cert10a63371b5a77cff (X : Type u) [_inst0 : TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.LocalHomotopy.OpenPathComponents (X) :=
    TopologyByExample.LocalHomotopy.paths_of_weak h1
-- wedge-anticompact: Anticompactness and closed-point wedges
public theorem cert383974d97857269f (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.AnticompactSpace X) → (TopologyByExample.AnticompactSpace Y) → (TopologyByExample.AnticompactSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.AnticompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.AnticompactSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.AnticompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.AnticompactSpace Y)) :=
    ⟨fun _ _ hx hy ↦ (TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).anti_iff.mpr ⟨hx,hy⟩, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).anti_iff.mp h).1, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).anti_iff.mp h).2⟩
-- wedge-aspherical-reflects: A closed-point wedge reflects asphericity to its summands
public theorem cert3e42fa356fb080db (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.AsphericalSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.AsphericalSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.AsphericalSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.AsphericalSpace Y)) :=
    ⟨fun hX hY h ↦ by let := hX; let := hY; let := h; exact TopologyByExample.SatX2.Wedge.aspherical_left_of_wedge (X := X) (Y := Y), fun hX hY h ↦ by let := hX; let := hY; let := h; exact TopologyByExample.SatX2.Wedge.aspherical_right_of_wedge (X := X) (Y := Y)⟩
-- wedge-cardinality-less-than-c: Closed-point wedges preserve cardinality less than $\mathfrak{c}$
public theorem cert7d4eca60b4fcdf79 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] (h1 : Cardinal.mk X < Cardinal.continuum) (h2 : Cardinal.mk Y < Cardinal.continuum) :
    Cardinal.mk (TopologyByExample.ClosedPointWedge X Y) < Cardinal.continuum :=
    TopologyByExample.GapTransfers.cardinalityLessThanContinuum_wedge h1 h2
-- wedge-closed-discrete-continuum: Closed-point wedges preserve closed discrete subsets of cardinality $\mathfrak{c}$
public theorem cert35c285c358e854ae (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → (∃ s : Set (TopologyByExample.ClosedPointWedge X Y), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (∃ s : Set Y, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → (∃ s : Set (TopologyByExample.ClosedPointWedge X Y), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s)) :=
    ⟨fun h1 h2 h ↦ (let _ := h1; let _ := h2; TopologyByExample.GapTransfers.closedDiscreteContinuum_wedge_left h), fun h1 h2 h ↦ (let _ := h1; let _ := h2; TopologyByExample.GapTransfers.closedDiscreteContinuum_wedge_right h)⟩
-- wedge-coherent: The closed-point wedge of coherent spaces is coherent
public theorem cert907e260a8e306cb6 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CoherentSpace X) → (TopologyByExample.CoherentSpace Y) → (TopologyByExample.CoherentSpace (TopologyByExample.ClosedPointWedge X Y))) :=
    fun hX hY hx hy ↦ by let := hX; let := hY; let := hx; let := hy; exact TopologyByExample.ClosedPointWedge.coherentSpace
-- wedge-core-compact: A closed-point wedge is core-compact iff both summands are
public theorem cert7bba5bf9e05d3926 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CoreCompactSpace X) → (TopologyByExample.CoreCompactSpace Y) → (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.CoreCompactSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.CoreCompactSpace Y)) :=
    ⟨fun hX hY hx hy ↦ by let := hX; let := hY; exact TopologyByExample.ClosedPointWedge.coreCompactSpace_iff.mpr ⟨hx, hy⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.coreCompactSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.coreCompactSpace_iff.mp h).2⟩
-- wedge-countable-chain-condition: Closed-point wedges and the countable chain condition
public theorem cert64353ad816bfc15b (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (TopologyByExample.ClosedPointWedge X Y)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (∀ S : Set (Set (TopologyByExample.ClosedPointWedge X Y)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (∀ S : Set (Set (TopologyByExample.ClosedPointWedge X Y)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_ccc_iff).mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_ccc_iff).mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_ccc_iff).mp h).2⟩
-- wedge-countably-compact: Closed-point wedges and countable compactness
public theorem certc65db3dd1bf2b65a (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (CountablyCompactSpace X) → (CountablyCompactSpace Y) → (CountablyCompactSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (CountablyCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (CountablyCompactSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (CountablyCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (CountablyCompactSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.countablyCompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.countablyCompactSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.countablyCompactSpace_iff.mp h).2⟩
-- wedge-countably-metacompact: Closed-point wedges and countably metacompact
public theorem cert0e2ef0738f1499e9 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CountablyMetacompactSpace X) → (TopologyByExample.CountablyMetacompactSpace Y) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.CountablyMetacompactSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.CountablyMetacompactSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.countablyMetacompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.countablyMetacompactSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.countablyMetacompactSpace_iff.mp h).2⟩
-- wedge-discrete: Closed-point wedges and discrete
public theorem certb96719cdb5702a16 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (DiscreteTopology X) → (DiscreteTopology Y) → (DiscreteTopology (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (DiscreteTopology (TopologyByExample.ClosedPointWedge X Y)) → (DiscreteTopology X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (DiscreteTopology (TopologyByExample.ClosedPointWedge X Y)) → (DiscreteTopology Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.discreteTopology_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.discreteTopology_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.discreteTopology_iff.mp h).2⟩
-- wedge-eberlein-compact: Closed-point wedges and Eberlein compactness
public theorem cert6595195ae54d482a (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.EberleinCompactSpace X) → (TopologyByExample.EberleinCompactSpace Y) → (TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.EberleinCompactSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.EberleinCompactSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_eberleinCompact_iff).mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_eberleinCompact_iff).mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_eberleinCompact_iff).mp h).2⟩
-- wedge-finite-cantor-bendixson-rank: Finite Cantor–Bendixson rank and closed-point wedges
public theorem cert158913288a4db2be (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.FiniteCantorBendixsonRankSpace X) → (TopologyByExample.FiniteCantorBendixsonRankSpace Y) → (TopologyByExample.FiniteCantorBendixsonRankSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.FiniteCantorBendixsonRankSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.FiniteCantorBendixsonRankSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.FiniteCantorBendixsonRankSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.FiniteCantorBendixsonRankSpace Y)) :=
    ⟨fun _ _ hx hy ↦ (TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).rank_iff.mpr ⟨hx,hy⟩, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).rank_iff.mp h).1, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).rank_iff.mp h).2⟩
-- wedge-finite-dimensional: Closed-point wedges and finite dimensionality
public theorem cert313816baa0151ef7 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.FiniteDimensionalSpace X) → (TopologyByExample.FiniteDimensionalSpace Y) → (TopologyByExample.FiniteDimensionalSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.FiniteDimensionalSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.FiniteDimensionalSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.FiniteDimensionalSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.FiniteDimensionalSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.PolishSpaces.wedge_finiteDimensional_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.PolishSpaces.wedge_finiteDimensional_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.PolishSpaces.wedge_finiteDimensional_iff.mp h).2⟩
-- wedge-kc-space: The KC property and closed-point wedges
public theorem cert95105072f04d4378 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.KCSpace X) → (TopologyByExample.KCSpace Y) → (TopologyByExample.KCSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.KCSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.KCSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.KCSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.KCSpace Y)) :=
    ⟨fun _ _ hx hy ↦ (TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).kc_iff.mpr ⟨hx,hy⟩, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).kc_iff.mp h).1, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).kc_iff.mp h).2⟩
-- wedge-lindelof: Closed-point wedges and the Lindelöf property
public theorem certa9ee4d74c7748116 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (LindelofSpace X) → (LindelofSpace Y) → (LindelofSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (LindelofSpace (TopologyByExample.ClosedPointWedge X Y)) → (LindelofSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (LindelofSpace (TopologyByExample.ClosedPointWedge X Y)) → (LindelofSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.lindelofSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.lindelofSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.lindelofSpace_iff.mp h).2⟩
-- wedge-locally-arc-connected: Closed-point wedges and locally arc connected
public theorem certcb654b795f7d1a3f (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.LocallyArcConnectedSpace X) → (TopologyByExample.LocallyArcConnectedSpace Y) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.LocallyArcConnectedSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.LocallyArcConnectedSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.locallyArcConnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.locallyArcConnectedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.locallyArcConnectedSpace_iff.mp h).2⟩
-- wedge-noetherian: Noetherian spaces and closed-point wedges
public theorem certcfa229be381ef7ba (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologicalSpace.NoetherianSpace X) → (TopologicalSpace.NoetherianSpace Y) → (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologicalSpace.NoetherianSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologicalSpace.NoetherianSpace Y)) :=
    ⟨fun _ _ hx hy ↦ (TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).noetherian_iff.mpr ⟨hx,hy⟩, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).noetherian_iff.mp h).1, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).noetherian_iff.mp h).2⟩
-- wedge-not-biconnected-right: Wedging a connected nontrivial space with a connected space without a dispersion point is not biconnected
public theorem cert147cb47d398439a0 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nontrivial X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (PreconnectedSpace X) → (PreconnectedSpace Y) → (TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.HasDispersionPoint Y)) :=
    fun hX hY hc1 hc2 hb ↦ by by_contra hnd; let := hX; let := hY; let := hc1; let := hc2; exact TopologyByExample.ClosedPointWedge.not_biconnectedSpace_of_not_hasDispersionPoint_right hnd hb
-- wedge-not-cdh-lc-crowded-nlc: Closed-point wedges mixing a crowded locally compact Hausdorff summand with a nowhere locally compact summand are not countable dense homogeneous
public theorem certa2eb6fc7f6cdf442 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T2Space X) → (SecondCountableTopology (TopologyByExample.ClosedPointWedge X Y)) → (LocallyCompactSpace X) → (TopologyByExample.NowhereLocallyCompactSpace Y) → (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.HasIsolatedPoint X)) :=
    fun hX hY ht2 hsc hlc hnlc hcdh ↦ by let := hX; let := hY; let := ht2; let := hsc; let := hlc; let := hnlc; exact Classical.byContradiction fun hno ↦ TopologyByExample.PolishSpaces.wedge_not_cdh_of_lc_crowded_nlc hno hcdh
-- wedge-not-homogeneous-nlc-lc: Closed-point wedges mixing nowhere locally compact and locally compact summands are not homogeneous
public theorem certd501622811436853 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nontrivial Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.NowhereLocallyCompactSpace X) → (T2Space Y) → (LocallyCompactSpace Y) → (TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedPointWedge X Y)) → False) :=
    fun hX hY hnlc ht2 hlc ↦ by let := hX; let := hY; let := hnlc; let := ht2; let := hlc; exact TopologyByExample.PolishSpaces.wedge_not_homogeneous_of_nowhereLocallyCompact_locallyCompact
-- wedge-not-homogeneous-td-conn: Closed-point wedges mixing totally disconnected and connected nontrivial summands are not homogeneous
public theorem cert16f3436c43e9f498 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nontrivial X] [_inst3 : Nontrivial Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TotallyDisconnectedSpace X) → (PreconnectedSpace Y) → (TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedPointWedge X Y)) → False) :=
    fun hX hY htd hc ↦ by let := hX; let := hY; let := htd; let := hc; exact TopologyByExample.PolishSpaces.wedge_not_homogeneous_of_totallyDisconnected_connected
-- wedge-not-hyperconnected: Closed-point wedges of spaces with at least two points are not hyperconnected
public theorem certfce5a90b4f342bb3 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nontrivial X] [_inst3 : Nontrivial Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (PreirreducibleSpace (TopologyByExample.ClosedPointWedge X Y)) → False) :=
    fun hX hY h ↦ by let := hX; let := hY; exact TopologyByExample.ClosedPointWedge.not_preirreducibleSpace h
-- wedge-not-nowhere-locally-compact-right: Closed-point wedges with a nontrivial locally compact Hausdorff right summand are not nowhere locally compact
public theorem cert1a9ce0fe75dc6c34 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nontrivial Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T2Space Y) → (LocallyCompactSpace Y) → (TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → False) :=
    fun hX hY ht2 hlc ↦ by let := hX; let := hY; let := ht2; let := hlc; exact TopologyByExample.PolishSpaces.wedge_not_nowhereLocallyCompact_of_locallyCompact_right
-- wedge-not-nowhere-locally-compact: Closed-point wedges with a nontrivial locally compact Hausdorff summand are not nowhere locally compact
public theorem certa145098e272ba180 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] [_inst2 : Nontrivial X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T2Space X) → (LocallyCompactSpace X) → (TopologyByExample.NowhereLocallyCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → False) :=
    fun hX hY ht2 hlc ↦ by let := hX; let := hY; let := ht2; let := hlc; exact TopologyByExample.PolishSpaces.wedge_not_nowhereLocallyCompact_of_locallyCompact_left
-- wedge-radial: Closed-point wedges and radiality
public theorem certc2608de0ef7a8611 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.RadialSpace X) → (TopologyByExample.RadialSpace Y) → (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.RadialSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.RadialSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_radial_iff).mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_radial_iff).mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_radial_iff).mp h).2⟩
-- wedge-reflects-coherent: Coherence passes from a closed-point wedge to its summands
public theorem cert5afa82efb51ae3bb (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CoherentSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.CoherentSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CoherentSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.CoherentSpace Y)) :=
    ⟨fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.reflectCoherent h).1,
 fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.reflectCoherent h).2⟩
-- wedge-sequential: Closed-point wedge is sequential iff both summands are
public theorem certccc944d5b77189d9 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SequentialSpace X) → (SequentialSpace Y) → (SequentialSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SequentialSpace (TopologyByExample.ClosedPointWedge X Y)) → (SequentialSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SequentialSpace (TopologyByExample.ClosedPointWedge X Y)) → (SequentialSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_sequential_iff).mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_sequential_iff).mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_sequential_iff).mp h).2⟩
-- wedge-sequentially-compact: Closed-point wedges and sequential compactness
public theorem certe04e51a38d210cac (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SeqCompactSpace X) → (SeqCompactSpace Y) → (SeqCompactSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SeqCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (SeqCompactSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SeqCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (SeqCompactSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.seqCompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.seqCompactSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.seqCompactSpace_iff.mp h).2⟩
-- wedge-t1: Closed-point wedges and T₁
public theorem cert19c6aba2c2b0df1a (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T1Space X) → (T1Space Y) → (T1Space (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T1Space (TopologyByExample.ClosedPointWedge X Y)) → (T1Space X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T1Space (TopologyByExample.ClosedPointWedge X Y)) → (T1Space Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.t1Space_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.t1Space_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.t1Space_iff.mp h).2⟩
-- wedge-ultraconnected-simply-connected: A closed-point wedge with an ultraconnected right summand is simply connected iff the left summand is
public theorem certb18d054aa8317045 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.UltraconnectedSpace Y) → (SimplyConnectedSpace X) → (SimplyConnectedSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.UltraconnectedSpace Y) → (SimplyConnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (SimplyConnectedSpace X)) :=
    ⟨fun hX hY hU hS ↦ by let := hX; let := hY; let := hU; let := hS; exact TopologyByExample.SatX2.Wedge.simplyConnected_wedge_of_ultraconnected, fun hX hY hU h ↦ by let := hX; let := hY; let := hU; let := h; exact TopologyByExample.SatX2.Wedge.simplyConnected_left_of_wedge (X := X) (Y := Y)⟩
-- wedge-ultraconnected: Closed-point wedges and ultraconnected
public theorem cert9fb1e6eaaf34301e (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.UltraconnectedSpace Y) → (TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.UltraconnectedSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.UltraconnectedSpace Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.ultraconnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.ultraconnectedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.ultraconnectedSpace_iff.mp h).2⟩
-- wedge-urysohn: Closed-point wedges and Urysohn
public theorem certdb6e9cde8ffa809f (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T25Space X) → (T25Space Y) → (T25Space (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T25Space (TopologyByExample.ClosedPointWedge X Y)) → (T25Space X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T25Space (TopologyByExample.ClosedPointWedge X Y)) → (T25Space Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.t25Space_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.t25Space_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.t25Space_iff.mp h).2⟩
-- wedge-weight-at-most-c: Closed-point wedges and weight at most continuum
public theorem cert5fc13340005f0627 (X Y : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.WeightAtMostContinuum X) → (TopologyByExample.WeightAtMostContinuum Y) → (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.WeightAtMostContinuum X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.WeightAtMostContinuum Y)) :=
    ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_weightAtMostContinuum_iff).mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_weightAtMostContinuum_iff).mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_weightAtMostContinuum_iff).mp h).2⟩
-- well-based-countable-first-countable-product-pseudoradial: Products of well-based spaces with countable first countable spaces are pseudoradial
noncomputable example := @TopologyByExample.RadialMore.plank
assert_standard_axioms TopologyByExample.RadialMore.plank
-- well-based-countable-tightness-implies-first-countable: Well-based spaces of countable tightness are first countable
public theorem cert6d3d88b4e04bfde4 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologyByExample.RadialMore.WellBased X] [_inst2 : TopologyByExample.CountablyTightSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.RadialMore.tight
-- well-based-gdelta-points-implies-first-countable: Well-based spaces with $G_\delta$ points are first countable
public theorem certb5f8905916cb4b93 (X : Type u) [_inst0 : TopologicalSpace X] (h1 : ∀ x : X, IsGδ ({x} : Set X)) [_inst1 : TopologyByExample.RadialMore.WellBased X] :
    FirstCountableTopology X :=
    TopologyByExample.SatD.wellBased_gdeltaPoints_firstCountable h1
-- well-filtered-core-compact-t0-implies-sober: Well-filtered core-compact T₀ spaces are sober
public theorem cert6e10bdebadaf1c71 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T0Space X] [_inst2 : TopologyByExample.WellFilteredSpace X] [_inst3 : TopologyByExample.CoreCompactSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.soberSpace_of_wellFiltered_of_coreCompact
-- well-filtered-locally-compact-t0-implies-sober: Locally compact well-filtered T₀ spaces are sober
public theorem certfd1e69dba73d36e6 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : T0Space X] [_inst2 : TopologyByExample.WellFilteredSpace X] [_inst3 : LocallyCompactSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.soberSpace_of_wellFiltered_of_locallyCompact
-- well-order-closed-rays-open-scattered: A well-ordered space whose closed initial rays are open is scattered
noncomputable example := @TopologyByExample.scatteredSpace_of_isOpen_Iic
assert_standard_axioms TopologyByExample.scatteredSpace_of_isOpen_Iic
-- well-order-conditionally-complete: Every bounded subset of a well-ordered set has a least upper bound
noncomputable example := @TopologyByExample.exists_isLUB_and_exists_isGLB_of_wellFoundedLT
assert_standard_axioms TopologyByExample.exists_isLUB_and_exists_isGLB_of_wellFoundedLT
-- zero-dimensional-lindelof-implies-ultraparacompact: Zero-dimensional Lindelöf spaces are ultraparacompact
public theorem cert9b376ff2a7999145 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : ZeroDimensionalSpace X] [_inst2 : LindelofSpace X] :
    TopologyByExample.UltraparacompactSpace X :=
    TopologyByExample.ultra_of_zero_lindelof
-- zero-dimensional-polish-abelian-homeo-implies-finite: Zero-dimensional Polish spaces with an abelian homeomorphism group are finite
public theorem cert431a4614e992fb9a (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : TopologicalSpace.IsCompletelyMetrizableSpace X] [_inst2 : SecondCountableTopology X] [_inst3 : ZeroDimensionalSpace X] [_inst4 : TopologyByExample.AbelianHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.polish_zeroDim_abelian_finite
-- zero-dimensional-second-countable-t1-implies-embeddable-in-real-line: Zero-dimensional second-countable T1 spaces embed in the real line
public theorem certebb04071b479e2ee (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : ZeroDimensionalSpace X] [_inst2 : SecondCountableTopology X] [_inst3 : T1Space X] :
    TopologyByExample.EmbeddableInRealLine X :=
    TopologyByExample.PolishSpaces.zeroDimensional_secondCountable_t1_embeddableInRealLine
-- zero-dimensional-t2-few-orbits-countable-homeo-implies-finite: Zero-dimensional Hausdorff spaces with few orbits and countably many homeomorphisms are finite
public theorem cert3b7210a288251772 (X : Type u) [_inst0 : TopologicalSpace X] [_inst1 : ZeroDimensionalSpace X] [_inst2 : T2Space X] [_inst3 : TopologyByExample.FinitelyManyOrbitsSpace X] [_inst4 : TopologyByExample.CountableHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.finite_of_zeroDimensional_fewOrbits

end TopologyByExample.Generated.ContentCheck.Theorems02
